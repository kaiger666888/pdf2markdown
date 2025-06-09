• Added new BswM Actions for

quest and

Software

• Editorial Changes

• Editorial Changes

• Editorial Changes

• Editorial Changes

• Setting

5

1 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

BswMIdsMTransmissionStateChangRe-

BswMIdsMBlockStateChangeRequest

• Added BswM support for Service Discovery Control for Application

• Added new action to set firewall state

• Removal of obsolete event request BswMWdgMRequestPartitionReset

• Adding new mode request for SoAd (BswM\_SoAd\_SoConModeChg)

BswM\_WdgM\_RequestPartitionReset and its configuration to obsolete

**Document Title** Specification of Basic Software

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 313

Mode Manager

BswMNmStateChangeNotification and BswMSwitchAckNotification; Added new

• Added support for Ethernet switch port

action BswMEthIfStartAllPorts

• Removed support for pretended

• Added configuration options for

BswM\_EcuM\_CurrentState and BswM\_EcuM\_RequestedState

• Removal of obsolete APIs:

• Editorial Changes

shutdown (e.g.

Det error codes

vectors no longer used

published

• Changes to

Start/Stop

5

2 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

• Editorial changes

• Reinstated the EcuM<->BswM APIs: BswM\_EcuM\_CurrentState and BswM\_EcuM\_RequestedState

• Introduced action list priority parameter

enabling/disabling SdServiceGroups

• Changed Document Status from Final to

• Reworked handling of EcuM API for

• Removed dependency to EcuM-fixed

• Rework of BswM-Com interaction for Pdu group switching and deadline

BswM\_ModeType, BswM\_UserType and

monitoring control. BswM-internal group

BswMEcuMGoDownHaltPoll)

BswM\_NvM\_CurrentJobMode,

• BswMNmIfCarWakeUpIndication reclassified as event request port

• Added new dedicated actions for Rte

• Added new notifications

group switching

networking

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

• Added some actions/indications to allow for more BswM interaction with following

• Waiting functionality added using the BswMTimer mode request source

• Some mode requests are now modeled using BswMEventRequestPort, instead

BSW Modules: EthIf, EcuM

of BswMModeRequestPort

• Editorial changes, increased

changes to configuration containers/parameters

interfaces

mode values:

requirement traceability and minor

• Improved specification of service

• Additional functional requirements for BswMPduGroupSwitch action

• Added BswMNmIfCarWakeUpIndication as a new BswMModeRequestSource

• New API and configuration containers to support EcuM Fixed for Multi Core

• Addition of new container for defining

BswMCompuScaleModeValue

invoking FrSM\_AllSlots

Deadline Monitoring

5

3 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

• New Action BswMFrSMAllSlots for

• New requirements for: Action list execution (SWS\_BswM\_00223) and

(SWS\_BswM\_00224,00225)

• Deprecated some spec. elements (marked with "obsolete"), editorial changes, increased requirement traceability and minor changes to configuration containers/parameters

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

• Removal of several unnecessary parameter range checks in APIs

included header files

• Editorial changes

• Editorial changes

Vehicles and J1939

assigned to the SchM

BswMModeRequestPort

action which API to call

RTE on slave cores

checks added

• J1939 fix: added missing action, missing

• Corrections in Figures 1, 2, 3, 5 and 6

• Removal of several requirements from Pretended Networking chapter

• Addition of new configuration parameters to several Sd related Bswm Actions

• Addition of new BswM Mode Request:

BswMCanSMIcomIndication

• Addition of new BswM Action: BswMRteModeRequest

• Extended to support Pretended Networking mode handling

• Extended to support Heavy Duty

• Support of Mode Machine Instances

• Include of user defined header files

• Possibility to provide an initial value for a

• Include file BswMUserCallout.h added. This user defined header file contains declarations of the call out functions.

• Requirement that the BswM module shall perform inter module version

• Information added for each configurable

• Functions BswM\_TriggerSlaveRTEStop and BswM\_TriggerStartUpPhase2

added to control the start and stop of the

4

AUTOSAR Release Management

AUTOSAR Release Management

Administration

Administration

Administration

5

4 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

2014-03-31 4.1.3

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2009-12-18 4.0.1 AUTOSAR

4

Administration • Initial release

5 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

2010-02-02 3.1.4 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

6 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-12-0) 13

[2 Acronyms and abbreviations](#page-13-0) 14

[3 Related documentation](#page-14-0) 15

[4 Constraints and assumptions](#page-15-0) 16

[5 Dependencies to other modules](#page-16-0) 17

[6 Requirements Tracing](#page-20-0) 21

[7 Functional specification](#page-24-0) 25

7 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

[7.1 Mode Arbitration](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.1.1 Arbitration Rules](#page-24-2) . . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.1.2 Mode Conditions and Logical Expressions.](#page-25-0) . . . . . . . . . . 26 [7.1.3 Requirements of Mode Arbitration](#page-26-0) . . . . . . . . . . . . . . . 27 [7.1.3.1 Immediate and Deferred Operation](#page-28-0) . . . . . . . . . . 29 [7.1.4 Arbitration Behavior after Initialization](#page-30-0) . . . . . . . . . . . . . 31 [7.2 Mode Control](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [7.2.1 Mode Processing Cycle](#page-32-0) . . . . . . . . . . . . . . . . . . . . . 33 [7.2.2 Requirements on Mode Control](#page-34-0) . . . . . . . . . . . . . . . . 35

[3.1 Input documents & related standards and norms](#page-14-1) . . . . . . . . . . . . 15 [3.2 Related specification](#page-14-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15

[4.1 Limitations](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [4.2 Applicability to car domains](#page-15-2) . . . . . . . . . . . . . . . . . . . . . . . . 16

[5.1 RTE](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [5.2 EcuM - Flex](#page-16-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [5.3 ComM](#page-16-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [5.4 COM](#page-16-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [5.5 PduR](#page-16-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [5.6 CanSM](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [5.7 LinSM](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [5.8 LinTp](#page-17-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [5.9 FrSM](#page-17-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [5.10 EthSM](#page-17-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [5.11 DCM](#page-17-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [5.12 J1939Dcm](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [5.13 J1939Nm](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [5.14 J1939Rm](#page-18-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [5.15 NM Interface](#page-18-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [5.16 NvM](#page-18-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [5.17 OS](#page-18-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [5.18 Sd](#page-18-6) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [5.19 File structure](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20

**Contents**

[7.2.3 Triggered and Conditional action lists](#page-37-0) . . . . . . . . . . . . . 38 [7.2.4 Available Actions](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . . . . 39 [7.2.5 Behavior of Mode Control after Initialization](#page-38-1) . . . . . . . . . . 39 [7.3 Waiting Functionality](#page-39-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 40 [7.4 Multi Partition Support](#page-40-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 41 [7.5 Error classification](#page-41-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [7.5.1 Development Errors](#page-41-1) . . . . . . . . . . . . . . . . . . . . . . . 42 [7.5.2 Runtime Errors](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 43 [7.5.3 Production Errors](#page-42-1) . . . . . . . . . . . . . . . . . . . . . . . . 43 [7.5.4 Extended Production Errors](#page-43-0) . . . . . . . . . . . . . . . . . . . 44 [7.6 BswM Interfaces and Ports](#page-43-1) . . . . . . . . . . . . . . . . . . . . . . . . . 44 [7.6.1 Mode Request Ports](#page-46-0) . . . . . . . . . . . . . . . . . . . . . . . 47 [7.6.2 Mode Switch Ports](#page-46-1) . . . . . . . . . . . . . . . . . . . . . . . . 47 [7.6.3 Notifications of Mode Switches](#page-46-2) . . . . . . . . . . . . . . . . . 47 [7.6.4 Component Type and Internal Behavior](#page-47-0) . . . . . . . . . . . . 48 [7.7 Ethernet switch port group switching](#page-48-0) . . . . . . . . . . . . . . . . . . . 49 [7.8 Service Discovery Control](#page-48-1) . . . . . . . . . . . . . . . . . . . . . . . . . 49 [7.8.1 General](#page-48-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 49 [7.8.2 Client Service/Event Subscription Request](#page-49-0) . . . . . . . . . . 50 [7.8.3 Client Service/Event Subscription state notification](#page-53-0) . . . . . . 54 [7.8.4 Server Service Offer Request](#page-55-0) . . . . . . . . . . . . . . . . . 56 [7.8.5 Server Service/Event Subscription State Notification](#page-57-0) . . . . . 58 [7.8.6 Connecting ports at configuration time](#page-59-0) . . . . . . . . . . . . . 60

[8 API specification](#page-60-0) 61

8 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

[8.1 Imported types](#page-60-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 61 [8.2 Type definitions](#page-61-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 62 [8.2.1 BswM\\_ConfigType](#page-61-1) . . . . . . . . . . . . . . . . . . . . . . . . 62 [8.2.2 BswM\\_ModeType](#page-62-0) . . . . . . . . . . . . . . . . . . . . . . . . 63 [8.2.3 BswM\\_UserType](#page-62-1) . . . . . . . . . . . . . . . . . . . . . . . . . 63 [8.3 Function definitions](#page-63-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 64 [8.3.1 BswM\\_BswMPartitionRestarted](#page-63-1) . . . . . . . . . . . . . . . . 64 [8.3.2 BswM\\_CanSM\\_CurrentState](#page-64-0) . . . . . . . . . . . . . . . . . . 65 [8.3.3 BswM\\_ComM\\_CurrentMode](#page-65-0) . . . . . . . . . . . . . . . . . . 66 [8.3.4 BswM\\_ComM\\_CurrentPNCMode](#page-66-0) . . . . . . . . . . . . . . . 67 [8.3.5 BswM\\_ComM\\_InitiateReset](#page-67-0) . . . . . . . . . . . . . . . . . . 68 [8.3.6 BswM\\_Dcm\\_ApplicationUpdated](#page-67-1) . . . . . . . . . . . . . . . . 68 [8.3.7 BswM\\_Dcm\\_CommunicationMode\\_CurrentState](#page-68-0) . . . . . . . 69 [8.3.8 BswM\\_Deinit](#page-69-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 70 [8.3.9 BswM\\_EcuM\\_CurrentState](#page-70-0) . . . . . . . . . . . . . . . . . . . 71 [8.3.10 BswM\\_EcuM\\_CurrentWakeup](#page-71-0) . . . . . . . . . . . . . . . . . 72 [8.3.11 BswM\\_EcuM\\_RequestedState](#page-72-0) . . . . . . . . . . . . . . . . . 73 [8.3.12 BswM\\_EthIf\\_PortGroupLinkStateChg](#page-73-0) . . . . . . . . . . . . . 74 [8.3.13 BswM\\_EthSM\\_CurrentState](#page-74-0) . . . . . . . . . . . . . . . . . . 75 [8.3.14 BswM\\_FrSM\\_CurrentState](#page-75-0) . . . . . . . . . . . . . . . . . . . 76 [8.3.15 BswM\\_GetVersionInfo](#page-76-0) . . . . . . . . . . . . . . . . . . . . . . 77

[8.3.16 BswM\\_Init](#page-76-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 77 [8.3.17 BswM\\_J1939DcmBroadcastStatus](#page-77-0) . . . . . . . . . . . . . . . 78 [8.3.18 BswM\\_J1939Nm\\_StateChangeNotification](#page-78-0) . . . . . . . . . . 79 [8.3.19 BswM\\_LinSM\\_CurrentSchedule](#page-79-0) . . . . . . . . . . . . . . . . 80 [8.3.20 BswM\\_LinSM\\_CurrentState](#page-80-0) . . . . . . . . . . . . . . . . . . 81 [8.3.21 BswM\\_LinTp\\_RequestMode](#page-81-0) . . . . . . . . . . . . . . . . . . 82 [8.3.22 BswM\\_Nm\\_CarWakeUpIndication](#page-82-0) . . . . . . . . . . . . . . . 83 [8.3.23 BswM\\_Nm\\_StateChangeNotification](#page-82-1) . . . . . . . . . . . . . . 83 [8.3.24 BswM\\_NvM\\_CurrentBlockMode](#page-83-0) . . . . . . . . . . . . . . . . 84 [8.3.25 BswM\\_NvM\\_CurrentJobMode](#page-84-0) . . . . . . . . . . . . . . . . . 85 [8.3.26 BswM\\_RequestMode](#page-85-0) . . . . . . . . . . . . . . . . . . . . . . 86 [8.3.27 BswM\\_Sd\\_ClientServiceCurrentState](#page-86-0) . . . . . . . . . . . . . 87 [8.3.28 BswM\\_Sd\\_ConsumedEventGroupCurrentState](#page-87-0) . . . . . . . . 88 [8.3.29 BswM\\_Sd\\_EventHandlerCurrentState](#page-88-0) . . . . . . . . . . . . . 89 [8.3.30 BswM\\_SoAd\\_SoConModeChg](#page-89-0) . . . . . . . . . . . . . . . . . 90 [8.4 Call-back notifications](#page-89-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 90 [8.5 Scheduled functions](#page-89-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 90 [8.5.1 BswM\\_MainFunction](#page-90-0) . . . . . . . . . . . . . . . . . . . . . . 91 [8.6 Expected Interfaces](#page-90-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 91 [8.6.1 Mandatory Interfaces](#page-90-2) . . . . . . . . . . . . . . . . . . . . . . 91 [8.6.2 Optional Interfaces](#page-91-0) . . . . . . . . . . . . . . . . . . . . . . . . 92 [8.7 Service Interfaces](#page-93-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 94 [8.7.1 Scope of this Chapter](#page-93-1) . . . . . . . . . . . . . . . . . . . . . . 94 [8.7.2 Ports](#page-94-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 95 [8.7.2.1 BswM\\_modeNotificationPort](#page-94-1) . . . . . . . . . . . . . . 95 [8.7.2.2 BswM\\_modeRequestPort](#page-94-2) . . . . . . . . . . . . . . . 95 [8.7.2.3 BswM\\_modeSwitchPort](#page-95-0) . . . . . . . . . . . . . . . . 96 [8.7.2.4 S/R Port BswM\\_ClientServiceRequest](#page-95-1) . . . . . . . . 96 [8.7.2.5 S/R Port BswM\\_ServerServiceRequest](#page-96-0) . . . . . . . 97 [8.7.2.6 Mode Switch Port BswM\\_ClientServiceSubscriptionState](#page-96-1) 97 [8.7.2.7 Mode Switch Port BswM\\_ServerServiceSubscriptionState](#page-97-0) 98

[8.7.3 Mode Declaration Groups](#page-97-1) . . . . . . . . . . . . . . . . . . . . 98

[8.7.4 ModeSwitchInterfaces](#page-98-1) . . . . . . . . . . . . . . . . . . . . . . 99 [8.7.4.1 ModeSwitchInterface ClientServiceSubscriptionState](#page-98-2) 99 [8.7.4.2 ModeSwitchInterface ServerServiceSubscriptionState](#page-99-0) 100 [8.7.5 S/R Interfaces](#page-99-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 100 [8.7.5.1 S/R interface ClientServiceRequest](#page-99-2) . . . . . . . . . . 100 [8.7.5.2 S/R interface ServerServiceRequest](#page-100-0) . . . . . . . . . 101 [8.7.6 ENUMs](#page-100-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 101 [8.7.6.1 BswM\\_ClientModeRequestEnum](#page-100-2) . . . . . . . . . . . 101 [8.7.6.2 BswM\\_OfferModeEnum](#page-101-0) . . . . . . . . . . . . . . . . 102

[8.8 API to Request Port Mappings](#page-101-1) . . . . . . . . . . . . . . . . . . . . . . . 102

9 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

[MDG\\_ClientServiceSubscriptionState](#page-97-2) . . . . . . . . 98

[MDG\\_ServerServiceSubscriptionState](#page-98-0) . . . . . . . . 99

[8.7.3.1 ModeDeclarationGroup](#page-97-2)

[8.7.3.2 ModeDeclarationGroup](#page-98-0)

[9 Sequence diagrams](#page-103-0) 104

[10 Configuration specification](#page-105-0) 106

10 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

[9.1 Deferred operation of BswM](#page-103-1) . . . . . . . . . . . . . . . . . . . . . . . . 104 [9.2 Immediate operation of BswM](#page-104-0) . . . . . . . . . . . . . . . . . . . . . . . 105

[10.1 How to read this chapter](#page-105-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 106 [10.2 Containers and configuration parameters](#page-105-2) . . . . . . . . . . . . . . . . . 106 [10.2.1 BswM](#page-105-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 106 [10.2.2 BswMConfig](#page-106-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 107 [10.2.3 BswMArbitration](#page-107-0) . . . . . . . . . . . . . . . . . . . . . . . . . 108 [10.2.4 BswMLogicalExpression](#page-108-0) . . . . . . . . . . . . . . . . . . . . 109 [10.2.5 BswMModeCondition](#page-111-0) . . . . . . . . . . . . . . . . . . . . . . 112 [10.2.6 BswMConditionValue](#page-113-0) . . . . . . . . . . . . . . . . . . . . . . 114 [10.2.7 BswMBswMode](#page-113-1) . . . . . . . . . . . . . . . . . . . . . . . . . 114 [10.2.8 BswMModeDeclaration](#page-114-0) . . . . . . . . . . . . . . . . . . . . . 115 [10.2.9 BswMEventRequestPort](#page-115-0) . . . . . . . . . . . . . . . . . . . . 116 [10.2.10 BswMModeRequestPort](#page-116-0) . . . . . . . . . . . . . . . . . . . . . 117 [10.2.11 BswMModeInitValue](#page-118-0) . . . . . . . . . . . . . . . . . . . . . . . 119 [10.2.12 BswMCompuScaleModeValue](#page-119-0) . . . . . . . . . . . . . . . . . 120 [10.2.13 BswMEventRequestSource](#page-120-0) . . . . . . . . . . . . . . . . . . . 121 [10.2.14 BswMModeRequestSource](#page-121-0) . . . . . . . . . . . . . . . . . . . 122 [10.2.15 BswMBswModeNotification](#page-122-0) . . . . . . . . . . . . . . . . . . . 123 [10.2.16 BswMCanSMIndication](#page-123-0) . . . . . . . . . . . . . . . . . . . . . 124 [10.2.17 BswMComMIndication](#page-124-0) . . . . . . . . . . . . . . . . . . . . . . 125 [10.2.18 BswMComMInitiateReset](#page-125-0) . . . . . . . . . . . . . . . . . . . . 126 [10.2.19 BswMComMPncRequest](#page-125-1) . . . . . . . . . . . . . . . . . . . . 126 [10.2.20 BswMDcmApplicationUpdatedIndication](#page-126-0) . . . . . . . . . . . . 127 [10.2.21 BswMDcmComModeRequest](#page-126-1) . . . . . . . . . . . . . . . . . . 127 [10.2.22 BswMEcuMIndication](#page-127-0) . . . . . . . . . . . . . . . . . . . . . . 128 [10.2.23 BswMEcuMRUNRequestIndication](#page-128-0) . . . . . . . . . . . . . . . 129 [10.2.24 BswMEcuMWakeupSource](#page-128-1) . . . . . . . . . . . . . . . . . . . 129 [10.2.25 BswMEthIfPortGroupLinkStateChg](#page-129-0) . . . . . . . . . . . . . . . 130 [10.2.26 BswMEthSMIndication](#page-130-0) . . . . . . . . . . . . . . . . . . . . . 131 [10.2.27 BswMFrSMIndication](#page-131-0) . . . . . . . . . . . . . . . . . . . . . . 132 [10.2.28 BswMGenericRequest](#page-132-0) . . . . . . . . . . . . . . . . . . . . . . 133 [10.2.29 BswMJ1939DcmBroadcastStatus](#page-133-0) . . . . . . . . . . . . . . . 134 [10.2.30 BswMJ1939NmIndication](#page-134-0) . . . . . . . . . . . . . . . . . . . . 135 [10.2.31 BswMLinSMIndication](#page-135-0) . . . . . . . . . . . . . . . . . . . . . . 136 [10.2.32 BswMLinScheduleIndication](#page-136-0) . . . . . . . . . . . . . . . . . . 137 [10.2.33 BswMLinTpModeRequest](#page-137-0) . . . . . . . . . . . . . . . . . . . . 138 [10.2.34 BswMModeSwitchErrorEvent](#page-138-0) . . . . . . . . . . . . . . . . . . 139 [10.2.35 BswMNmCarWakeUpIndication](#page-139-0) . . . . . . . . . . . . . . . . 140 [10.2.36 BswMNmStateChangeNotification](#page-139-1) . . . . . . . . . . . . . . . 140 [10.2.37 BswMNvMJobModeIndication](#page-140-0) . . . . . . . . . . . . . . . . . 141 [10.2.38 BswMNvMRequest](#page-141-0) . . . . . . . . . . . . . . . . . . . . . . . 142 [10.2.39 BswMPartitionRestarted](#page-142-0) . . . . . . . . . . . . . . . . . . . . . 143

[10.2.40 BswMSdClientServiceCurrentState](#page-142-1) . . . . . . . . . . . . . . 143 [10.2.41 BswMSdConsumedEventGroupCurrentState](#page-143-0) . . . . . . . . . 144 [10.2.42 BswMSdEventHandlerCurrentState](#page-144-0) . . . . . . . . . . . . . . 145 [10.2.43 BswMSoAdSoConModeChg](#page-145-0) . . . . . . . . . . . . . . . . . . 146 [10.2.44 BswMSwcModeNotification](#page-146-0) . . . . . . . . . . . . . . . . . . . 147 [10.2.45 BswMSwcModeRequest](#page-147-0) . . . . . . . . . . . . . . . . . . . . 148 [10.2.46 BswMSwitchAckNotification](#page-147-1) . . . . . . . . . . . . . . . . . . . 148 [10.2.47 BswMTimer](#page-149-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 150 [10.2.48 BswMRule](#page-149-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 150 [10.2.49 BswMDataTypeMappingSets](#page-152-0) . . . . . . . . . . . . . . . . . . 153 [10.2.50 BswMModeControl](#page-153-0) . . . . . . . . . . . . . . . . . . . . . . . 154 [10.2.51 BswMAction](#page-154-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 155 [10.2.52 BswMAvailableActions](#page-154-1) . . . . . . . . . . . . . . . . . . . . . . 155 [10.2.53 BswMClearEventRequest](#page-157-0) . . . . . . . . . . . . . . . . . . . . 158 [10.2.54 BswMComMAllowCom](#page-157-1) . . . . . . . . . . . . . . . . . . . . . 158 [10.2.55 BswMComMModeLimitation](#page-159-0) . . . . . . . . . . . . . . . . . . 160 [10.2.56 BswMComMModeSwitch](#page-160-0) . . . . . . . . . . . . . . . . . . . . 161 [10.2.57 BswMCoreHaltMode](#page-161-0) . . . . . . . . . . . . . . . . . . . . . . . 162 [10.2.58 BswMDeadlineMonitoringControl](#page-163-0) . . . . . . . . . . . . . . . . 164 [10.2.59 BswMEcuMDriverInitListBswM](#page-164-0) . . . . . . . . . . . . . . . . . 165 [10.2.60 BswMEcuMGoDownHaltPoll](#page-165-0) . . . . . . . . . . . . . . . . . . 166 [10.2.61 BswMEcuMSelectShutdownTarget](#page-166-0) . . . . . . . . . . . . . . . 167 [10.2.62 BswMEcuMStateSwitch](#page-168-0) . . . . . . . . . . . . . . . . . . . . . 169 [10.2.63 BswMEthIfStartAllPorts](#page-169-0) . . . . . . . . . . . . . . . . . . . . . 170 [10.2.64 BswMEthIfSwitchPortGroupRequestMode](#page-170-0) . . . . . . . . . . . 171 [10.2.65 BswMFrSMAllSlots](#page-171-0) . . . . . . . . . . . . . . . . . . . . . . . 172 [10.2.66 BswMIdsMBlockStateChangeRequest](#page-172-0) . . . . . . . . . . . . . 173 [10.2.67 BswMIdsMTransmissionStateChangeRequest](#page-173-0) . . . . . . . . 174 [10.2.68 BswMJ1939DcmStateSwitch](#page-174-0) . . . . . . . . . . . . . . . . . . 175 [10.2.69 BswMJ1939RmStateSwitch](#page-176-0) . . . . . . . . . . . . . . . . . . . 177 [10.2.70 BswMLinScheduleSwitch](#page-178-0) . . . . . . . . . . . . . . . . . . . . 179 [10.2.71 BswMNMControl](#page-179-0) . . . . . . . . . . . . . . . . . . . . . . . . . 180 [10.2.72 BswMPduGroupSwitch](#page-180-0) . . . . . . . . . . . . . . . . . . . . . 181 [10.2.73 BswMPduRouterControl](#page-183-0) . . . . . . . . . . . . . . . . . . . . . 184 [10.2.74 BswMRteModeRequest](#page-185-0) . . . . . . . . . . . . . . . . . . . . . 186 [10.2.75 BswMRteStart](#page-186-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 187 [10.2.76 BswMRteStop](#page-186-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 187 [10.2.77 BswMRteSwitch](#page-187-0) . . . . . . . . . . . . . . . . . . . . . . . . . 188 [10.2.78 BswMSchMSwitch](#page-188-0) . . . . . . . . . . . . . . . . . . . . . . . . 189 [10.2.79 BswMSdClientServiceModeRequest](#page-189-0) . . . . . . . . . . . . . . 190 [10.2.80 BswMSdConsumedEventGroupModeRequest](#page-190-0) . . . . . . . . 191 [10.2.81 BswMSdServerServiceModeRequest](#page-191-0) . . . . . . . . . . . . . 192 [10.2.82 BswMSdServiceGroupSwitch](#page-193-0) . . . . . . . . . . . . . . . . . . 194 [10.2.83 BswMSetFirewallState](#page-194-0) . . . . . . . . . . . . . . . . . . . . . . 195 [10.2.84 BswMSwitchIPduMode](#page-195-0) . . . . . . . . . . . . . . . . . . . . . 196 [10.2.85 BswMTimerControl](#page-197-0) . . . . . . . . . . . . . . . . . . . . . . . 198

11 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

[10.2.86 BswMTriggerIPduSend](#page-198-0) . . . . . . . . . . . . . . . . . . . . . 199 [10.2.87 BswMUserCallout](#page-199-0) . . . . . . . . . . . . . . . . . . . . . . . . 200 [10.2.88 BswMActionList](#page-200-0) . . . . . . . . . . . . . . . . . . . . . . . . . 201 [10.2.89 BswMActionListItem](#page-201-0) . . . . . . . . . . . . . . . . . . . . . . . 202 [10.2.90 BswMRteModeRequestPort](#page-204-0) . . . . . . . . . . . . . . . . . . . 205 [10.2.91 BswMSwitchPort](#page-205-0) . . . . . . . . . . . . . . . . . . . . . . . . . 206 [10.2.92 BswMGeneral](#page-207-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 208 [10.2.93 BswMUserIncludeFiles](#page-215-0) . . . . . . . . . . . . . . . . . . . . . 216 [10.3 Published Information](#page-216-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 217

[A Not applicable requirements](#page-217-0) 218

[B Change history of AUTOSAR traceable items](#page-218-0) 219

12 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

[lease R23-11](#page-218-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 219 [B.1.1 Added Specification Items in R23-11](#page-218-2) . . . . . . . . . . . . . . 219 [B.1.2 Changed Specification Items in R23-11](#page-219-0) . . . . . . . . . . . . 220 [B.1.3 Deleted Specification Items in R23-11](#page-219-1) . . . . . . . . . . . . . 220 [B.1.4 Added Constraints in R23-11](#page-220-0) . . . . . . . . . . . . . . . . . . 221 [B.1.5 Changed Constraints in R23-11](#page-220-1) . . . . . . . . . . . . . . . . 221 [B.1.6 Deleted Constraints in R23-11](#page-220-2) . . . . . . . . . . . . . . . . . 221 [B.1.7 Added Specification Items in R24-11](#page-220-3) . . . . . . . . . . . . . . 221 [B.1.8 Changed Specification Items in R24-11](#page-221-0) . . . . . . . . . . . . 222 [B.1.9 Deleted Specification Items in R24-11](#page-223-0) . . . . . . . . . . . . . 224 [B.1.10 Added Constraints in R24-11](#page-223-1) . . . . . . . . . . . . . . . . . . 224 [B.1.11 Changed Constraints in R24-11](#page-223-2) . . . . . . . . . . . . . . . . 224 [B.1.12 Deleted Constraints in R24-11](#page-223-3) . . . . . . . . . . . . . . . . . 224

[B.1 Traceable item history of this document according to AUTOSAR Re-](#page-218-1)

<span id="page-12-0"></span>**1 Introduction and functional overview**

Basic Software module BSW Mode Manager (BswM).

This specification specifies the functionality, API and the configuration of the AUTOSAR

The BSW Mode Manager is the module that implements the part of the Vehicle Mode Management and Application Mode Management concept that resides in the BSW. Its responsibility is to arbitrate mode requests from application layer SW-Cs or other BSW modules based on simple rules, and perform actions based on the arbitration result.

13 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

<span id="page-13-0"></span>**2 Acronyms and abbreviations**

BSWMD Basic Software Module Description

SWCD Software Component Description

**Table 2.1: Table of acronyms and abbreviations**

14 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

Dem Diagnostic Event Manager Det Default Error Tracer ECU Electronic Control Unit RTE Real Time Environment SWC / SW-C Software Component

**Abbreviation / Acronym Description** BSW Basic Software BswM BSW Mode Manager

CDD Complex Driver

<span id="page-14-0"></span>**3 Related documentation**

<span id="page-14-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-14-3"></span>[1] General Specification of Basic Software Modules

AUTOSAR\_CP\_EXP\_ModeManagementGuide

<span id="page-14-5"></span>[3] General Requirements on Basic Software Modules

AUTOSAR\_CP\_TPS\_SoftwareComponentTemplate

in the auxillary document: Guide to Mode Management [\[2\]](#page-14-4)

AUTOSAR provides a General Specification on Basic Software modules (see [\[1\]](#page-14-3)),

Thus, the specification [\[1\]](#page-14-3) shall be considered as additional and required specification

Information regarding the configuration and usage of the BSW Mode Manager is found

15 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

AUTOSAR\_CP\_SWS\_BSWGeneral

AUTOSAR\_CP\_RS\_BSWGeneral

<span id="page-14-6"></span>[4] Requirements on Mode Management

AUTOSAR\_CP\_RS\_ModeManagement

<span id="page-14-4"></span>[2] Guide to Mode Management

<span id="page-14-7"></span>[5] Specification of RTE Software AUTOSAR\_CP\_SWS\_RTE

<span id="page-14-8"></span>[6] Software Component Template

<span id="page-14-2"></span>**3.2 Related specification**

for BSW Mode Manager.

which is also valid for BSW Mode Manager.

<span id="page-15-0"></span>**4 Constraints and assumptions**

<span id="page-15-2"></span>**4.2 Applicability to car domains**

The BSW Mode Manager is applicable to all car domains.

Maximum one instance of the BSW Mode Manager may be used within a partition.

16 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

<span id="page-15-1"></span>**4.1 Limitations**

<span id="page-16-0"></span>**5 Dependencies to other modules**

cations are also propagated to the SW-Cs via the RTE.

modes based on the RUN Request Protocol.

on the needs of each ECU.

<span id="page-16-1"></span>**5.1 RTE**

<span id="page-16-2"></span>**5.2 EcuM - Flex**

<span id="page-16-3"></span>**5.3 ComM**

<span id="page-16-4"></span>**5.4 COM**

<span id="page-16-5"></span>**5.5 PduR**

propagation to the SW-Cs.

corresponding initialization values.

BswM can also trigger transmission of an I-PDU.

The BSW Mode Manager has interfaces to many of the BSW Modules in the AUTOSAR architecture. The majority of these interfaces are however optional and are used based

The dependencies listed in this chapter are intended to give an overview of some possible interactions between the BswM and other modules. The interactions and modules

The BswM receives mode requests from the SW-Cs via the RTE. Mode Switch Notifi-

EcuM Flex can indicate the state of its wakeup sources to BswM. When ECU Mode Handling is used, BswM can set the state of EcuM - Flex and receives status of certain

Mode Switch Indications originating from the ComM go through the BswM for further

The BswM can request communication modes at the ComM by means of ComMUsers.

The handling of I-PDU Groups in COM is performed by the BswM. As a part of I-PDU group start/stop, it is possible to have the included signal values reset to their

BswM handles the enabling and disabling of deadline monitoring of signals in COM.

The BswM can enable and disable routing groups of I-PDUs in the PDU router.

17 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

listed herein should not be considered an exhaustive list of all possibilities.

Mode Switch Indications originating from the CanSM go through the BswM for further

BswM coordinates switching of LIN Schedule Tables in the LinSM with starting and

Mode Switch Indications originating from the LinSM go through the BswM for further

The LIN Transport Protocol that is a part of LinIf requests modes from BswM to make

Mode Switch Indications originating from the FrSM go through the BswM for further

The usage of "Single Slot Mode" on FlexRay is controlled by the FrSM by request of BswM. The send capability of the FlexRay stack can be controlled by the BswM via

Mode Switch Indications originating from the EthSM go through the BswM for further

The DCM performs mode requests to the BswM based on the diagnostic requests it

Example: DCM can request "Disable Normal Communication". During this mode BswM

18 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

sure that the correct LIN Schedule Table is active during LinTp operation.

<span id="page-17-0"></span>**5.6 CanSM**

<span id="page-17-1"></span>**5.7 LinSM**

<span id="page-17-2"></span>**5.8 LinTp**

<span id="page-17-3"></span>**5.9 FrSM**

<span id="page-17-4"></span>**5.10 EthSM**

<span id="page-17-5"></span>**5.11 DCM**

receives.

propagation to the SW-Cs.

propagation to the SW-Cs.

propagation to the SW-Cs.

propagation to the SW-Cs.

stopping of the corresponding I-PDU groups in COM.

FrSM by calling the API FrSM\_SetEcuPassive.

will turn off the corresponding I-PDU groups and NM PDUs.

The J1939Dcm reports communication state changes to the BswM for further propagation to the SW-Cs. BswM changes states of J1939Dcm via J1939Dcm\_SetState.

The J1939Nm provides a state indication via [BswM\\_J1939Nm\\_StateChangeNoti-](#page-78-1)

BswM will use the Nm\_EnableCommunication and Nm\_DisableCommunication

Example: In "Disable Normal Communication" mode, the BswM needs to disable NM

The NvM module reports the state of its blocks to the BswM via "integration code" registered as NvM callbacks. BswM has actions causing the NvM to read and write all

The BswM receives status indications from Sd via several exported APIs (see chapter [8.3](#page-63-0) for examples). These status indications from Sd can be configured as [BswMMod-](#page-121-1)

19 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

The Nm uses [BswM\\_Nm\\_CarWakeUpIndication](#page-82-2) to indicate a CarWakeup.

The features of OS that are required by BswM, are implementation specific.

BswM changes states of J1939Rm via J1939Rm\_SetState.

to control the NM communication based on the current mode.

communication on the corresponding NM channel.

blocks during startup and shutdown.

<span id="page-18-0"></span>**5.12 J1939Dcm**

<span id="page-18-1"></span>**5.13 J1939Nm**

<span id="page-18-2"></span>**5.14 J1939Rm**

<span id="page-18-3"></span>**5.15 NM Interface**

<span id="page-18-4"></span>**5.16 NvM**

<span id="page-18-5"></span>**5.17 OS**

<span id="page-18-6"></span>**5.18 Sd**

[eRequestSource](#page-121-1)s.

[fication](#page-78-1).

The BswM may use interfaces in AUTOSAR BSW modules that are not explicitly de-

20 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

<span id="page-19-0"></span>**5.19 File structure**

fined within this specification.

[\[SWS\\_BswM\\_00002\]](#page-76-3) [\[SWS\\_BswM\\_00043\]](#page-77-1) [\[SWS\\_BswM\\_00044\]](#page-77-2) [\[SWS\\_BswM\\_00261\]](#page-39-1)

[\[SWS\\_BswM\\_00240\]](#page-42-2) [\[SWS\\_BswM\\_00242\]](#page-110-0) [\[SWS\\_BswM\\_00243\]](#page-110-1) [\[SWS\\_BswM\\_00256\]](#page-113-2)

[\[SWS\\_BswM\\_00001\]](#page-60-2) [\[SWS\\_BswM\\_00237\]](#page-60-3)

[\[SWS\\_BswM\\_00045\]](#page-77-3) [\[SWS\\_BswM\\_00089\]](#page-85-1) [\[SWS\\_BswM\\_00090\]](#page-85-2) [\[SWS\\_BswM\\_00091\]](#page-65-1) [\[SWS\\_BswM\\_00093\]](#page-69-1) [\[SWS\\_BswM\\_00095\]](#page-64-1) [\[SWS\\_BswM\\_00097\]](#page-74-1) [\[SWS\\_BswM\\_00099\]](#page-75-1) [\[SWS\\_BswM\\_00101\]](#page-80-1) [\[SWS\\_BswM\\_00103\]](#page-70-1) [\[SWS\\_BswM\\_00110\]](#page-83-1) [\[SWS\\_BswM\\_00113\]](#page-81-1) [\[SWS\\_BswM\\_00133\]](#page-71-1) [\[SWS\\_BswM\\_00150\]](#page-66-1) [\[SWS\\_BswM\\_00154\]](#page-84-1) [\[SWS\\_BswM\\_00206\]](#page-86-1) [\[SWS\\_BswM\\_00209\]](#page-87-1) [\[SWS\\_BswM\\_00212\]](#page-88-1) [\[SWS\\_BswM\\_00228\]](#page-72-1) [\[SWS\\_BswM\\_00229\]](#page-72-2)

[\[SWS\\_BswM\\_00119\]](#page-69-2) [\[SWS\\_BswM\\_00120\]](#page-69-3)

[\[SWS\\_BswM\\_00007\]](#page-90-3) [\[SWS\\_BswM\\_00008\]](#page-91-1)

[\[SWS\\_BswM\\_00002\]](#page-76-3) [\[SWS\\_BswM\\_00042\]](#page-62-2)

[\[SWS\\_BswM\\_00003\]](#page-76-2)

[\[SWS\\_BswM\\_00279\]](#page-215-1)

[\[SWS\\_BswM\\_00268\]](#page-73-1)

[\[SWS\\_BswM\\_00002\]](#page-76-3)

[\[SWS\\_BswM\\_00002\]](#page-76-3)

[\[SWS\\_BswM\\_00213\]](#page-61-3)

[\[SWS\\_BswM\\_00002\]](#page-76-3)

The following tables reference the requirements specified in [\[3\]](#page-14-5) and [\[4\]](#page-14-6) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific

requirement this means that this requirement is not fulfilled by this document.

**Requirement Description Satisfied by**

able to initialize variables and hardware in a separate initialization

Modules shall only import the necessary information

<span id="page-20-5"></span>**[SRS\_BSW\_00305]** Data types naming convention [\[SWS\\_BswM\\_00041\]](#page-61-2)

Modules shall check passed API

implemented by AUTOSAR Basic Software Modules shall be void

specifications shall specify at least in the description which other modules

<span id="page-20-2"></span>**[SRS\_BSW\_00385]** List possible error notifications [\[SWS\\_BswM\\_00230\]](#page-41-2)

5

21 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

post-build configuration

parameters for validity

version and identification information

Modules shall provide configuration rules and constraints to enable

<span id="page-20-0"></span>**6 Requirements Tracing**

<span id="page-20-9"></span>**[SRS\_BSW\_00003]** All software modules shall provide

<span id="page-20-1"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall be

function

plausibility checks

<span id="page-20-3"></span>**[SRS\_BSW\_00167]** All AUTOSAR Basic Software

<span id="page-20-4"></span>**[SRS\_BSW\_00301]** All AUTOSAR Basic Software

<span id="page-20-7"></span>**[SRS\_BSW\_00323]** All AUTOSAR Basic Software

<span id="page-20-8"></span>**[SRS\_BSW\_00336]** Basic SW module shall be able to shutdown

<span id="page-20-12"></span>**[SRS\_BSW\_00358]** The return type of init() functions

<span id="page-20-13"></span>**[SRS\_BSW\_00384]** The Basic Software Module

<span id="page-20-6"></span>**[SRS\_BSW\_00404]** BSW Modules shall support

<span id="page-20-10"></span>**[SRS\_BSW\_00344]** BSW Modules shall support link-time configuration

they require

<span id="page-20-11"></span>**[SRS\_BSW\_00405]** BSW Modules shall support multiple configuration sets

[\[SWS\\_BswM\\_00079\]](#page-68-1) [\[SWS\\_BswM\\_00080\]](#page-64-2) [\[SWS\\_BswM\\_00081\]](#page-74-2) [\[SWS\\_BswM\\_00082\]](#page-75-2) [\[SWS\\_BswM\\_00083\]](#page-80-2) [\[SWS\\_BswM\\_00084\]](#page-70-2) [\[SWS\\_BswM\\_00086\]](#page-79-1) [\[SWS\\_BswM\\_00109\]](#page-83-2) [\[SWS\\_BswM\\_00112\]](#page-81-2) [\[SWS\\_BswM\\_00132\]](#page-71-2) [\[SWS\\_BswM\\_00149\]](#page-66-2) [\[SWS\\_BswM\\_00153\]](#page-84-2) [\[SWS\\_BswM\\_00159\]](#page-68-2) [\[SWS\\_BswM\\_00205\]](#page-86-2) [\[SWS\\_BswM\\_00208\]](#page-87-2) [\[SWS\\_BswM\\_00211\]](#page-88-2) [\[SWS\\_BswM\\_00227\]](#page-72-3) [\[SWS\\_BswM\\_00266\]](#page-94-3)

[\[SWS\\_BswM\\_00213\]](#page-61-3) [\[SWS\\_BswM\\_00214\]](#page-62-3)

[\[SWS\\_BswM\\_00010\]](#page-27-0) [\[SWS\\_BswM\\_00012\]](#page-27-1) [\[SWS\\_BswM\\_00015\]](#page-35-0) [\[SWS\\_BswM\\_00016\]](#page-34-1) [\[SWS\\_BswM\\_00062\]](#page-35-1) [\[SWS\\_BswM\\_00067\]](#page-35-2) [\[SWS\\_BswM\\_00223\]](#page-36-0) [\[SWS\\_BswM\\_00252\]](#page-26-1) [\[SWS\\_BswM\\_00253\]](#page-26-2) [\[SWS\\_BswM\\_00256\]](#page-113-2)

[\[SWS\\_BswM\\_00017\]](#page-35-3) [\[SWS\\_BswM\\_00018\]](#page-35-4) [\[SWS\\_BswM\\_00019\]](#page-35-5) [\[SWS\\_BswM\\_00037\]](#page-35-6) [\[SWS\\_BswM\\_00054\]](#page-38-3) [\[SWS\\_BswM\\_00055\]](#page-38-4) [\[SWS\\_BswM\\_00062\]](#page-35-1) [\[SWS\\_BswM\\_00067\]](#page-35-2) [\[SWS\\_BswM\\_00147\]](#page-28-1) [\[SWS\\_BswM\\_00223\]](#page-36-0) [\[SWS\\_BswM\\_00271\]](#page-186-2) [\[SWS\\_BswM\\_00272\]](#page-187-1)

[\[SWS\\_BswM\\_00046\]](#page-85-4) [\[SWS\\_BswM\\_00064\]](#page-30-1) [\[SWS\\_BswM\\_00201\]](#page-94-4) [\[SWS\\_BswM\\_00203\]](#page-31-1) [\[SWS\\_BswM\\_00236\]](#page-147-2) [\[SWS\\_BswM\\_00284\]](#page-148-0)

[\[SWS\\_BswM\\_00267\]](#page-73-2)

[\[SWS\\_BswM\\_00003\]](#page-76-2)

[\[SWS\\_BswM\\_00002\]](#page-76-3)

[\[SWS\\_BswM\\_00053\]](#page-90-4)

[\[SWS\\_BswM\\_00216\]](#page-62-4)

[\[SWS\\_BswM\\_00118\]](#page-77-4)

[\[SWS\\_BswM\\_00038\]](#page-38-2)

[\[SWS\\_BswM\\_00038\]](#page-38-2)

[\[SWS\\_BswM\\_00273\]](#page-182-0)

4

<span id="page-21-7"></span>**[SRS\_BSW\_00406]** API handling in uninitialized state [\[SWS\\_BswM\\_00077\]](#page-85-3) [\[SWS\\_BswM\\_00078\]](#page-65-2)

<span id="page-21-5"></span>**[SRS\_BSW\_00452]** Classification of runtime errors [\[SWS\\_BswM\\_00238\]](#page-42-3) [\[SWS\\_BswM\\_00239\]](#page-42-4)

**Requirement Description Satisfied by**

function to read out the version information of a dedicated module

configuration structure as single

template shall provide means to model the defined trigger conditions

of schedulable objects

called by BswM or EcuM

Communication'

supported

configurable

The BSW Mode Manager shall support the 'disable normal

A configurable Set of Mode dependent enabled and concomitant disabled IPDU groups shall be

Configurable Sets of Mode dependent enabled I-PDU Groups

The rules of the mode arbitration shall be pre-compile and post-build

The lists of mode transition specific actions shall be pre-compile and post-build configurable

The BSW Mode Manager shall provide an Interface to allow Mode

5

22 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

Requests of SW-C's

shall be supported

<span id="page-21-8"></span>**[SRS\_BSW\_00407]** Each BSW module shall provide a

<span id="page-21-9"></span>**[SRS\_BSW\_00414]** Init functions shall have a pointer to a

parameter

<span id="page-21-6"></span>**[SRS\_BSW\_00441]** Naming convention for type, macro and function

<span id="page-21-10"></span>**[SRS\_BSW\_00467]** The init / deinit services shall only be

<span id="page-21-4"></span>**[SRS\_ModeMgm\_-**

<span id="page-21-3"></span>**[SRS\_ModeMgm\_-**

<span id="page-21-12"></span>**[SRS\_ModeMgm\_-**

<span id="page-21-0"></span>**[SRS\_ModeMgm\_-**

<span id="page-21-1"></span>**[SRS\_ModeMgm\_-**

<span id="page-21-2"></span>**[SRS\_ModeMgm\_-**

**09174]**

**09175]**

**09176]**

**09177]**

**09178]**

**09179]**

<span id="page-21-11"></span>**[SRS\_BSW\_00425]** The BSW module description

implementation

[\[SWS\\_BswM\\_00009\]](#page-27-2) [\[SWS\\_BswM\\_00011\]](#page-37-1) [\[SWS\\_BswM\\_00013\]](#page-28-2) [\[SWS\\_BswM\\_00014\]](#page-29-0) [\[SWS\\_BswM\\_00023\]](#page-37-2) [\[SWS\\_BswM\\_00035\]](#page-27-3) [\[SWS\\_BswM\\_00059\]](#page-29-1) [\[SWS\\_BswM\\_00060\]](#page-29-2) [\[SWS\\_BswM\\_00061\]](#page-28-3) [\[SWS\\_BswM\\_00064\]](#page-30-1) [\[SWS\\_BswM\\_00066\]](#page-39-2) [\[SWS\\_BswM\\_00068\]](#page-29-3) [\[SWS\\_BswM\\_00069\]](#page-30-2) [\[SWS\\_BswM\\_00075\]](#page-90-5) [\[SWS\\_BswM\\_00115\]](#page-37-3) [\[SWS\\_BswM\\_00116\]](#page-37-4) [\[SWS\\_BswM\\_00117\]](#page-27-4) [\[SWS\\_BswM\\_00189\]](#page-28-4) [\[SWS\\_BswM\\_00200\]](#page-94-5) [\[SWS\\_BswM\\_00203\]](#page-31-1) [\[SWS\\_BswM\\_00220\]](#page-40-1) [\[SWS\\_BswM\\_00241\]](#page-31-2) [\[SWS\\_BswM\\_00244\]](#page-110-2) [\[SWS\\_BswM\\_00245\]](#page-110-3) [\[SWS\\_BswM\\_00246\]](#page-110-4) [\[SWS\\_BswM\\_00247\]](#page-110-5) [\[SWS\\_BswM\\_00248\]](#page-111-1) [\[SWS\\_BswM\\_00252\]](#page-26-1) [\[SWS\\_BswM\\_00253\]](#page-26-2) [\[SWS\\_BswM\\_00254\]](#page-26-3) [\[SWS\\_BswM\\_00255\]](#page-26-4) [\[SWS\\_BswM\\_00257\]](#page-29-4) [\[SWS\\_BswM\\_00258\]](#page-29-5) [\[SWS\\_BswM\\_00262\]](#page-39-3) [\[SWS\\_BswM\\_00263\]](#page-40-2) [\[SWS\\_BswM\\_00264\]](#page-40-3) [\[SWS\\_BswM\\_00265\]](#page-40-4) [\[SWS\\_BswM\\_00269\]](#page-165-1) [\[SWS\\_BswM\\_00278\]](#page-27-5) [\[SWS\\_BswM\\_00280\]](#page-194-1) [\[SWS\\_BswM\\_00281\]](#page-30-3) [\[SWS\\_BswM\\_00282\]](#page-30-4)

[\[SWS\\_BswM\\_00286\]](#page-170-1)

[\[SWS\\_BswM\\_00259\]](#page-138-1)

[\[SWS\\_BswM\\_00251\]](#page-31-3)

[\[SWS\\_BswM\\_00038\]](#page-38-2)

[\[SWS\\_BswM\\_91005\]](#page-89-3)

[\[SWS\\_BswM\\_00277\]](#page-36-4)

[\[SWS\\_BswM\\_00148\]](#page-66-3)

[\[SWS\\_BswM\\_00038\]](#page-38-2) [\[SWS\\_BswM\\_00202\]](#page-95-2)

[\[SWS\\_BswM\\_00046\]](#page-85-4) [\[SWS\\_BswM\\_00047\]](#page-65-3) [\[SWS\\_BswM\\_00048\]](#page-68-3) [\[SWS\\_BswM\\_00049\]](#page-64-3) [\[SWS\\_BswM\\_00050\]](#page-74-3) [\[SWS\\_BswM\\_00051\]](#page-75-3) [\[SWS\\_BswM\\_00052\]](#page-80-3) [\[SWS\\_BswM\\_00058\]](#page-79-2) [\[SWS\\_BswM\\_00064\]](#page-30-1) [\[SWS\\_BswM\\_00104\]](#page-83-3) [\[SWS\\_BswM\\_00131\]](#page-71-3) [\[SWS\\_BswM\\_00148\]](#page-66-3) [\[SWS\\_BswM\\_00152\]](#page-84-3) [\[SWS\\_BswM\\_00156\]](#page-81-3) [\[SWS\\_BswM\\_00158\]](#page-67-2) [\[SWS\\_BswM\\_00165\]](#page-77-5) [\[SWS\\_BswM\\_00193\]](#page-63-2) [\[SWS\\_BswM\\_00194\]](#page-78-2) [\[SWS\\_BswM\\_00203\]](#page-31-1) [\[SWS\\_BswM\\_00204\]](#page-86-3) [\[SWS\\_BswM\\_00207\]](#page-87-3) [\[SWS\\_BswM\\_00210\]](#page-88-3) [\[SWS\\_BswM\\_00214\]](#page-62-3) [\[SWS\\_BswM\\_00216\]](#page-62-4) [\[SWS\\_BswM\\_00217\]](#page-67-3) [\[SWS\\_BswM\\_00235\]](#page-82-3) [\[SWS\\_BswM\\_00249\]](#page-78-3) [\[SWS\\_BswM\\_00250\]](#page-133-1) [\[SWS\\_BswM\\_00283\]](#page-101-2) [\[SWS\\_BswM\\_00285\]](#page-148-1) [\[SWS\\_BswM\\_91001\]](#page-73-3) [\[SWS\\_BswM\\_91002\]](#page-82-4) [\[SWS\\_BswM\\_91003\]](#page-70-3) [\[SWS\\_BswM\\_91004\]](#page-72-4)

[\[SWS\\_BswM\\_00039\]](#page-38-5) [\[SWS\\_BswM\\_00040\]](#page-38-6)

[\[SWS\\_BswM\\_00011\]](#page-37-1) [\[SWS\\_BswM\\_00023\]](#page-37-2) [\[SWS\\_BswM\\_00066\]](#page-39-2) [\[SWS\\_BswM\\_00260\]](#page-36-1) [\[SWS\\_BswM\\_00275\]](#page-36-2) [\[SWS\\_BswM\\_00276\]](#page-36-3)

4

**Requirement Description Satisfied by**

The BSW Mode Manager shall evaluate the current mode requests

The BSW Mode Manager shall propagate a performed mode change

Configurable Mode Activation initiated Reset of Signals to Initial Values shall be supported

The mode manager shall be able to use a COM interface to activate, respectively deactivate, I-PDU groups

The mode manager shall be able to make generic, configured callouts of void functions to other BSW modules

All actions shall only be performed on

ComM shall notify BswM of any PNC communication state change

5

23 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

mode change

The BSW Mode Manager shall provide an Interface to allow Mode Requests of BSW Modules

to all local SW-Cs

<span id="page-22-0"></span>**[SRS\_ModeMgm\_-**

<span id="page-22-4"></span>**[SRS\_ModeMgm\_-**

<span id="page-22-2"></span>**[SRS\_ModeMgm\_-**

<span id="page-22-5"></span>**[SRS\_ModeMgm\_-**

<span id="page-22-1"></span>**[SRS\_ModeMgm\_-**

<span id="page-22-6"></span>**[SRS\_ModeMgm\_-**

<span id="page-22-3"></span>**[SRS\_ModeMgm\_-**

<span id="page-22-7"></span>**[SRS\_ModeMgm\_-**

**09229]**

**09230]**

**09240]**

**09182]**

**09183]**

**09184]**

**09228]**

**09180]**

[\[SWS\\_BSWM\\_91006\]](#page-100-3) [\[SWS\\_BSWM\\_91007\]](#page-95-3) [\[SWS\\_BSWM\\_91008\]](#page-101-3) [\[SWS\\_BSWM\\_91009\]](#page-100-4) [\[SWS\\_BSWM\\_91010\]](#page-99-3) [\[SWS\\_BSWM\\_91011\]](#page-96-2) [\[SWS\\_BSWM\\_91012\]](#page-97-3) [\[SWS\\_BSWM\\_91013\]](#page-99-4) [\[SWS\\_BSWM\\_91014\]](#page-98-3) [\[SWS\\_BSWM\\_91015\]](#page-96-3) [\[SWS\\_BSWM\\_91016\]](#page-98-4) [\[SWS\\_BSWM\\_91018\]](#page-97-4) [\[SWS\\_BswM\\_00287\]](#page-50-0) [\[SWS\\_BswM\\_00288\]](#page-50-1) [\[SWS\\_BswM\\_00289\]](#page-51-0) [\[SWS\\_BswM\\_00290\]](#page-51-1) [\[SWS\\_BswM\\_00291\]](#page-51-2) [\[SWS\\_BswM\\_00292\]](#page-51-3) [\[SWS\\_BswM\\_00293\]](#page-51-4) [\[SWS\\_BswM\\_00294\]](#page-52-0) [\[SWS\\_BswM\\_00295\]](#page-52-1) [\[SWS\\_BswM\\_00296\]](#page-52-2) [\[SWS\\_BswM\\_00297\]](#page-52-3) [\[SWS\\_BswM\\_00298\]](#page-53-1) [\[SWS\\_BswM\\_00299\]](#page-53-2) [\[SWS\\_BswM\\_00300\]](#page-53-3) [\[SWS\\_BswM\\_00301\]](#page-54-0) [\[SWS\\_BswM\\_00302\]](#page-54-1) [\[SWS\\_BswM\\_00303\]](#page-54-2) [\[SWS\\_BswM\\_00304\]](#page-54-3) [\[SWS\\_BswM\\_00305\]](#page-55-1) [\[SWS\\_BswM\\_00306\]](#page-55-2) [\[SWS\\_BswM\\_00307\]](#page-55-3) [\[SWS\\_BswM\\_00308\]](#page-56-0) [\[SWS\\_BswM\\_00309\]](#page-56-1) [\[SWS\\_BswM\\_00310\]](#page-56-2) [\[SWS\\_BswM\\_00311\]](#page-56-3) [\[SWS\\_BswM\\_00312\]](#page-57-1) [\[SWS\\_BswM\\_00313\]](#page-57-2) [\[SWS\\_BswM\\_00314\]](#page-57-3) [\[SWS\\_BswM\\_00315\]](#page-58-0) [\[SWS\\_BswM\\_00316\]](#page-58-1) [\[SWS\\_BswM\\_00317\]](#page-58-2) [\[SWS\\_BswM\\_00318\]](#page-58-3)

[\[SWS\\_BswM\\_00274\]](#page-164-1)

[\[SWS\\_BswM\\_00320\]](#page-41-3)

[\[SWS\\_BswM\\_00319\]](#page-59-1)

4

**Table 6.1: Requirements Tracing**

24 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

**Requirement Description Satisfied by**

CommUsers

BswM shall be able to request communication modes for existing

<span id="page-23-2"></span>**[SRS\_ModeMgm\_-**

<span id="page-23-0"></span>**[SRS\_ModeMgm\_-**

<span id="page-23-1"></span>**[SRS\_ModeMgm\_-**

**09241]**

**09255]**

**09281]**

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

25 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

details should be treated as explanatory text and not as requirements.

<span id="page-24-0"></span>**7 Functional specification**

tasks: Mode Arbitration and Mode Control.

taining mode switch operations of other BSW modules.

havior is completely defined by its configuration.

encoded configuration at run time.

<span id="page-24-1"></span>**7.1 Mode Arbitration**

<span id="page-24-2"></span>**7.1.1 Arbitration Rules**

expected to have a low runtime impact.

module.

document.

List.

<span id="page-25-0"></span>**7.1.2 Mode Conditions and Logical Expressions.**

[10.2.](#page-105-2)

The logical expression that comprises a mode arbitration rule can use different operators such as AND, OR, XOR, NOT and NAND. Each term in the expression corresponds to a mode request condition. If the mode condition references a [BswMModeRequest-](#page-116-1)[Port](#page-116-1), the condition will verify if a requested or indicated mode is EQUAL or NOT\_ EQUAL to a certain mode. If the condition references a [BswMEventRequestPort](#page-115-1), the condition will verify if the request port is SET or CLEAR. [BswMEventRequest-](#page-115-1)[Port](#page-115-1) events requests differ from mode requests in that the requester sends no requested mode/value to the BswM and as such, there is no mode condition for the BswM to evaluate. Rather, there is only the reception of the event for the BswM to evaluate. When the requester sends/calls the event, then the [BswMEventRequestPort](#page-115-1) will be in a SET state. The BswM can then later place the [BswMEventRequestPort](#page-115-1) into a CLEAR state by executing a [BswMClearEventRequest](#page-157-2) action. An example rule with two conditions is shown in Figure [7.1.](#page-25-1) The rules and the set of available logical operations are defined as a part of the ECU configuration described in chapter

<span id="page-25-1"></span>**Figure 7.1: Pseudocode representation of an example rule with two conditions.**

26 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

<span id="page-26-1"></span>**[SWS\_BswM\_00252]**

<span id="page-26-2"></span>**[SWS\_BswM\_00253]**

<span id="page-26-3"></span>**[SWS\_BswM\_00254]**

<span id="page-26-4"></span>**[SWS\_BswM\_00255]**

c

c

*Upstream requirements:* [SRS\\_ModeMgm\\_09180,](#page-22-0) [SRS\\_ModeMgm\\_09177](#page-21-0)

*Upstream requirements:* [SRS\\_ModeMgm\\_09180,](#page-22-0) [SRS\\_ModeMgm\\_09177](#page-21-0)

CLEARED and references a [BswMEventRequestPort](#page-115-1):

SET and references a [BswMEventRequestPort](#page-115-1):

[tion](#page-111-2) shall evaluate to TRUE

[dition](#page-111-2) shall evaluate to FALSE

[tion](#page-111-2) shall evaluate to FALSE

[dition](#page-111-2) shall evaluate to TRUE

*Upstream requirements:* [SRS\\_ModeMgm\\_09180](#page-22-0)

*Upstream requirements:* [SRS\\_ModeMgm\\_09180](#page-22-0)

<span id="page-26-0"></span>**7.1.3 Requirements of Mode Arbitration**

[Port](#page-115-1) shall be placed in a SET state.c

dWhen a [BswMModeCondition](#page-111-2) has [BswMConditionType](#page-112-0) = BSWM\_EVENT\_IS\_

• if the [BswMEventRequestPort](#page-115-1) is in a SET state, then the [BswMModeCondi-](#page-111-2)

• if the [BswMEventRequestPort](#page-115-1) is in a CLEAR state, then the [BswMModeCon-](#page-111-2)

dWhen a [BswMModeCondition](#page-111-2) has [BswMConditionType](#page-112-0) = BSWM\_EVENT\_IS\_

• if the [BswMEventRequestPort](#page-115-1) is in a SET state, then the [BswMModeCondi-](#page-111-2)

• if the [BswMEventRequestPort](#page-115-1) is in a CLEAR state, then the [BswMModeCon-](#page-111-2)

dWhen the BswM receives an event on a configured [BswMEventRequestPort](#page-115-1) (e.g. [BswM\\_ComM\\_InitiateReset](#page-67-4) is called by the ComM), the [BswMEventRequest-](#page-115-1)

dWhen a [BswMClearEventRequest](#page-157-2) action is executed on a [BswMEventRequest-](#page-115-1)

As mentioned above, the BswM accepts mode requests and mode indications as input for the mode arbitration. Mode requests normally originate from the application SW-Cs but may also originate from other BSW modules such as the DCM. Mode indications are always issued by other BSW modules, such as the different bus specific State

27 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

[Port](#page-115-1), the [BswMEventRequestPort](#page-115-1) shall be placed in a CLEAR state.c

Managers and the EcuM. In this document, the generic term mode arbitration request

dThe BswM shall perform mode arbitration based on incoming mode requests.c

dThe BswM shall perform mode arbitration based on incoming mode indications.c

dThe BswM shall perform mode arbitration based on event requests as well as the

Note: All mode arbitration requests (requests and indications) are handled in the same way by the BswM. They are configured by selection of the corresponding mode condi-

dThe mode arbitration rules shall be configurable using the module configuration pa-

dBswM is not allowed to use results of previous arbitration rule evaluations as input for

Note: Requirement [\[SWS\\_BswM\\_00117\]](#page-27-4) exists to prohibit using the results of rule evaluations as the input to other rule evaluations. It is largely satisfied by the existing structure of the BswM Configuration containers, because the configurable inputs for

28 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

tion type in the [BswMModeRequestSource](#page-121-1) configuration container.

dThe BswM shall perform mode arbitration using configured rules.c

logical expressions excludes the results of previous rule evaluations.

corresponds either to a mode indication or to a mode request.

*Upstream requirements:* [SRS\\_ModeMgm\\_09180](#page-22-0)

*Upstream requirements:* [SRS\\_ModeMgm\\_09180](#page-22-0)

*Upstream requirements:* [SRS\\_ModeMgm\\_09180](#page-22-0)

*Upstream requirements:* [SRS\\_ModeMgm\\_09177](#page-21-0)

*Upstream requirements:* [SRS\\_ModeMgm\\_09177](#page-21-0)

*Upstream requirements:* [SRS\\_ModeMgm\\_09180](#page-22-0)

<span id="page-27-2"></span>**[SWS\_BswM\_00009]**

<span id="page-27-3"></span>**[SWS\_BswM\_00035]**

<span id="page-27-5"></span>**[SWS\_BswM\_00278]**

<span id="page-27-0"></span>**[SWS\_BswM\_00010]**

<span id="page-27-1"></span>**[SWS\_BswM\_00012]**

<span id="page-27-4"></span>**[SWS\_BswM\_00117]**

the logical expressions.c

rameters.c

clearing of event requests.c

<span id="page-28-1"></span>**[SWS\_BswM\_00147]**

<span id="page-28-4"></span>**[SWS\_BswM\_00189]**

tions.c

*Upstream requirements:* [SRS\\_ModeMgm\\_09178](#page-21-1)

*Upstream requirements:* [SRS\\_ModeMgm\\_09180](#page-22-0)

<span id="page-28-0"></span>**7.1.3.1 Immediate and Deferred Operation**

(cyclically) to the main function of the BswM.

usage of system functions in interrupt context apply.

*Upstream requirements:* [SRS\\_ModeMgm\\_09180](#page-22-0)

*Upstream requirements:* [SRS\\_ModeMgm\\_09180](#page-22-0)

system performance or consistency.

diagrams in section [9.1](#page-103-1) and [9.2.](#page-104-0)

<span id="page-28-3"></span>**[SWS\_BswM\_00061]**

arbitration requests.c

<span id="page-28-2"></span>**[SWS\_BswM\_00013]**

BSWM\_IMMEDIATE.c

only in the context of an action list.c

dThe action(s) invoked as a result of evaluating a BswM arbitration rule may be called

dThe BswM shall perform mode arbitration based on incoming mode switch notifica-

There are two different ways to schedule the processing of the mode arbitration. It is either done immediately within the context of a mode request/indication, or deferred

An 'immediate' request is executed in the context of the caller. It is the responsibility of the system integrator to ensure that execution of the action list does not jeopardize

Especially, if the caller runs (or may run) in interrupt context, the restrictions concerning

The difference between immediate and deferred operation is shown in the sequence

dA mode arbitration rule may contain any combination of immediate and deferred mode

dIt shall be possible to configure the BswM to execute the mode arbitration immediately upon a mode arbitration request. This is configured by setting the [BswMRequestPro](#page-117-0)[cessing](#page-117-0) configuration parameter (within the [BswMModeRequestPort](#page-116-1) container) to

29 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

<span id="page-29-1"></span>**[SWS\_BswM\_00059]**

<span id="page-29-0"></span>**[SWS\_BswM\_00014]**

<span id="page-29-4"></span>**[SWS\_BswM\_00257]**

BSWM\_IMMEDIATE.c

<span id="page-29-5"></span>**[SWS\_BswM\_00258]**

BSWM\_DEFERRED.c

<span id="page-29-2"></span>**[SWS\_BswM\_00060]**

<span id="page-29-3"></span>**[SWS\_BswM\_00068]**

DEFERRED.c

*Upstream requirements:* [SRS\\_ModeMgm\\_09180](#page-22-0)

*Upstream requirements:* [SRS\\_ModeMgm\\_09180](#page-22-0)

*Upstream requirements:* [SRS\\_ModeMgm\\_09180](#page-22-0)

*Upstream requirements:* [SRS\\_ModeMgm\\_09180](#page-22-0)

*Upstream requirements:* [SRS\\_ModeMgm\\_09180](#page-22-0)

*Upstream requirements:* [SRS\\_ModeMgm\\_09180](#page-22-0)

execution of the main function of BswM.c

dOnly the mode arbitration rules that use a specific immediate mode condition shall be evaluated by the BswM within the context of that specific mode request/indication.c

dIt shall (also) be possible to defer the mode arbitration until the execution of the main function of the BswM. This is configured by setting the [BswMRequestProcessing](#page-117-0) configuration parameter (within the [BswMModeRequestPort](#page-116-1) container) to BSWM\_

dIt shall be possible to configure the BswM to execute the mode arbitration immediately when an event is set. This is configured by setting the [BswMEventRequestPro](#page-116-2)[cessing](#page-116-2) configuration parameter (within the [BswMEventRequestPort](#page-115-1) container) to

dIt shall (also) be possible to defer the mode arbitration until the execution of the main function of the BswM. This is configured by setting the [BswMEventRequestPro](#page-116-2)[cessing](#page-116-2) configuration parameter (within the [BswMEventRequestPort](#page-115-1) container) to

dAll rules that use at least one deferred mode condition shall be evaluated during every

dBswM shall postpone mode arbitration requests received during the processing of its main function until it is finished. Any such postponed IMMEDIATE requests shall be processed directly before the BswM main function exits. Any such postponed DE-FERRED requests shall be processed in the next subsequent BswM main function.c

30 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

<span id="page-30-2"></span>**[SWS\_BswM\_00069]**

BswM main function.c

<span id="page-30-3"></span>**[SWS\_BswM\_00281]**

<span id="page-30-4"></span>**[SWS\_BswM\_00282]**

request port is triggered.c

<span id="page-30-1"></span>**[SWS\_BswM\_00064]**

*Upstream requirements:* [SRS\\_ModeMgm\\_09180](#page-22-0)

*Upstream requirements:* [SRS\\_ModeMgm\\_09180](#page-22-0)

*Upstream requirements:* [SRS\\_ModeMgm\\_09180](#page-22-0)

<span id="page-30-0"></span>**7.1.4 Arbitration Behavior after Initialization**

for each [BswMModeRequestPort](#page-116-1) in the configuration.

[09180](#page-22-0)

request has been updated for the first time.c

dBswM shall postpone mode arbitration requests received during the processing of an IMMEDIATE request until it is finished. Any such postponed IMMEDIATE requests shall be processed directly after the processing of the original IMMEDIATE request. Any such postponed DEFERRED requests shall be processed in the next subsequent

The BswM implementation can choose to use protection mechanisms (e.g. Exclusive Area) in order to guarantee that the execution of actions or of the BswM main function

Terminology clarification for port "updating": Any mode request port has an associated

dBswM shall update the value of an IMMEDIATE mode request port directly before the arbitration actually takes place and not when the mode request port is triggered.c

dBswM shall update the value of a DEFERRED mode request port when the mode

The behavior of the mode arbitration of BswM after initialization is controlled by the configuration container [BswMModeInitValue](#page-118-1). This parameter may be configured once

*Upstream requirements:* [SRS\\_ModeMgm\\_09179,](#page-21-2) [SRS\\_ModeMgm\\_09228,](#page-22-1) [SRS\\_ModeMgm\\_-](#page-22-0)

dIf the container [BswMModeInitValue](#page-118-1) does not exist or the ModeRequest does not already have an initial value, the BswM shall treat the corresponding mode condition as undefined and not use it for mode arbitration until the corresponding mode arbitration

31 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

does not get interrupted by any other task (for example a higher-priority task).

value\state. Updating a port would mean changing its value\state.

<span id="page-31-2"></span>**[SWS\_BswM\_00241]**

<span id="page-31-1"></span>**[SWS\_BswM\_00203]**

<span id="page-31-3"></span>**[SWS\_BswM\_00251]**

<span id="page-31-0"></span>**7.2 Mode Control**

a CLEAR state.c

[7.2.4.](#page-38-0)

within its logical expressions.c

*Upstream requirements:* [SRS\\_ModeMgm\\_09180](#page-22-0)

by the configuration container [BswMModeInitValue](#page-118-1).

[09180](#page-22-0)

*Upstream requirements:* [SRS\\_ModeMgm\\_09183](#page-22-2)

The actions in an Action List can be of three types:

dBswM shall only arbitrate rules that do not contain any undefined mode conditions

The initial value of each [BswMModeRequestPort](#page-116-1) after initialization may be controlled

*Upstream requirements:* [SRS\\_ModeMgm\\_09179,](#page-21-2) [SRS\\_ModeMgm\\_09228,](#page-22-1) [SRS\\_ModeMgm\\_-](#page-22-0)

dIn case [BswMModeInitValue](#page-118-1) is defined the BswM shall initialize the corresponding [BswMModeRequestSource](#page-121-1) with either the [BswMBswModeInitValue](#page-118-2) or the [BswM-](#page-119-1)[CompuScaleModeValue](#page-119-1) while the BswM is initialized. The BswM shall reject configurations which contain both a [BswMBswModeInitValue](#page-118-2) and a [BswMCompuScale-](#page-119-1)[ModeValue](#page-119-1) for a single [BswMModeInitValue](#page-118-1). This initialization value shall be used for the arbitration rule until the corresponding mode arbitration request has been updated e.g. each call of [BswM\\_RequestMode](#page-85-5) shall update the GenericRequest mode.c

Note: the Rte and SchM modes always have an intial value (see [SRS\_Rte\_00116])

dUpon initialization of the BswM, all [BswMEventRequestPort](#page-115-1)s shall be initialized to

The Mode Control part of BswM performs all required actions based on the results of the mode arbitration. This is done using Action Lists. An Action List is an ordered list

1. Calls to other BSW modules or the RTE. A set of pre-defined actions are listed in

3. Mode arbitration rules. These rules will be evaluated when the corresponding

32 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

of actions that the BswM executes when triggered by the Mode Arbitration.

action list is executed. In this way, a hierarchy of rules is obtained.

2. Links to other action lists to be included in the execution.

The BswM is not required to store or react on any BSW module specific return values on its performed actions. Due to this, the different state managers in the BSW indicate

However, if an error (E\_NOT\_OK) is returned, the BswM can issue a Det Runtime Error

<span id="page-32-1"></span>**Figure 7.2: Example showing two action lists**

As shown in Figure [7.2,](#page-32-1) the BswM may contain multiple Action Lists, and a single Action List can hold multiple actions. To reduce the overall number of action lists, it shall be possible to cascade them. An element of an action list can either be a concrete action or a reference to another action list, or as stated above, a rule to be executed by the mode arbitration. There shall be a flag connected to every action list entry that states its type (action/reference/rule). There shall be no difference between the way a list with concrete actions and the way a list with references or even a mixed list, is activated.

1. The Mode Requester SW-C requests mode A through its Sender Port. The RTE distributes the request and the BswM receives it through its Receiver Port.

33 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

Figure [7.3](#page-34-2) shows the minimal processing cycle for a Mode Request:

their current state to the BswM to be used as input for the mode arbitration.

and/or cancel the currently executing action list.

<span id="page-32-0"></span>**7.2.1 Mode Processing Cycle**

2. The BswM evaluates its rules either as a result of a received mode arbitration

3. The corresponding Action List is executed according to the selected execution

4. When executing the Action List, the BswM may issue one or several calls to the RTE Switch API [\[5\]](#page-14-7) as actions to inform the affected SW-Cs about the arbitration result. Any SW-C, especially the mode requester can register to receive the mode

Note that the mode requester can only receive the mode switch indications from the local BswM; this is true also for requests that originate from a different ECU

34 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

request, or cyclically during the execution of the BswM main function.

method (see section "Triggered and Conditional action lists").

switch indications.

that is made by a local proxy SW-C.

<span id="page-34-2"></span>**Figure 7.3: Mode Processing Cycle**

dThe BswM shall perform mode control by means of action lists that are executed as a

35 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

<span id="page-34-0"></span>**7.2.2 Requirements on Mode Control**

*Upstream requirements:* [SRS\\_ModeMgm\\_09177](#page-21-0)

result of rule evaluation in the mode arbitration.c

<span id="page-34-1"></span>**[SWS\_BswM\_00016]**

<span id="page-35-0"></span>**[SWS\_BswM\_00015]**

<span id="page-35-3"></span>**[SWS\_BswM\_00017]**

<span id="page-35-4"></span>**[SWS\_BswM\_00018]**

<span id="page-35-5"></span>**[SWS\_BswM\_00019]**

<span id="page-35-2"></span>**[SWS\_BswM\_00067]**

<span id="page-35-6"></span>**[SWS\_BswM\_00037]**

<span id="page-35-1"></span>**[SWS\_BswM\_00062]**

to execute the original action list.c

ner.c

execution.c

*Upstream requirements:* [SRS\\_ModeMgm\\_09177](#page-21-0)

*Upstream requirements:* [SRS\\_ModeMgm\\_09178](#page-21-1)

*Upstream requirements:* [SRS\\_ModeMgm\\_09178](#page-21-1)

*Upstream requirements:* [SRS\\_ModeMgm\\_09178](#page-21-1)

*Upstream requirements:* [SRS\\_ModeMgm\\_09178](#page-21-1)

and not be deferred to the main function execution.

within the scope of the execution of the current action list.c

*Upstream requirements:* [SRS\\_ModeMgm\\_09177,](#page-21-0) [SRS\\_ModeMgm\\_09178](#page-21-1)

the action list structure may contain up to seven (7) hierarchic levels.

ator tools possible. The limit must be checked by the generator tool.c

*Upstream requirements:* [SRS\\_ModeMgm\\_09177,](#page-21-0) [SRS\\_ModeMgm\\_09178](#page-21-1)

lists based on if the rule evaluates to True or False.c

dFor each rule of the mode arbitration, BswM shall be able to execute different action

dAn action list comprises a set of actions that BswM shall execute in an ordered man-

dAn action list may contain links to other action lists that BswM shall include in the

dAn action list may also include links to mode arbitration rules that BswM shall evaluate

dIf a rule is included in an action list as specified in [\[SWS\\_BswM\\_00019\]](#page-35-5), any action list execution resulting from that evaluation shall be executed by BswM before it continues

dIf cascaded action lists are used (i.e. using references to other rules or action lists)

Note: The purpose of this limit is to make testing of BswM implementations and gener-

dAction lists associated with rules evaluated in the context of the mode arbitration request shall be executed by BswM immediately when triggered by the mode arbitration,

36 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

Rationale: This allows very short latencies on mode requests when necessary.c

<span id="page-36-0"></span>**[SWS\_BswM\_00223]**

<span id="page-36-2"></span>**[SWS\_BswM\_00275]**

execution is arbitrary.c

<span id="page-36-3"></span>**[SWS\_BswM\_00276]**

<span id="page-36-4"></span>**[SWS\_BswM\_00277]**

[tionListItemIndex](#page-202-1)es.c

<span id="page-36-1"></span>**[SWS\_BswM\_00260]**

[ListItemIndex](#page-202-1).c

level action lists.c

*Upstream requirements:* [SRS\\_ModeMgm\\_09230](#page-22-3)

*Upstream requirements:* [SRS\\_ModeMgm\\_09230](#page-22-3)

*Upstream requirements:* [SRS\\_ModeMgm\\_09230](#page-22-3)

*Upstream requirements:* [SRS\\_ModeMgm\\_09230](#page-22-3)

[BswMActionListPriority](#page-201-1) equal to 0.c

*Upstream requirements:* [SRS\\_ModeMgm\\_09177,](#page-21-0) [SRS\\_ModeMgm\\_09178](#page-21-1)

result in a single trigger to execute the action list during mode control.c

order within the parent action list is user-defined and should be respected.

dIf a top-level action list is triggered by multiple rules during mode arbitration, this shall

A top-level action list is an action list which is directly executed by a top-level rule (i.e. a rule which is not nested within an action list), and which is not nested within another action list. [\[SWS\\_BswM\\_00223\]](#page-36-0) only applies to top-level action lists. [\[SWS\\_BswM\\_00223\]](#page-36-0) does not apply to nested rules and nested action lists, since their

dIf more than one top-level Action List is to be executed during Mode Control, the order of execution shall start with the highest BswMActionListPriority and continue to the lowest. In cases where [BswMActionListPriority](#page-201-1) are the same, the order of

dThe [BswMActionListPriority](#page-201-1) shall be ignored for action lists which are not top-

dAn Action List with no [BswMActionListPriority](#page-201-1) shall be interpreted as having a

<span id="page-36-5"></span>**[SWS\_BswM\_CONSTR\_00001]** dThe BswM shall reject configurations where a [BswMActionList](#page-200-1) contains [BswMActionListItem](#page-202-0)s with same-valued [BswMAc-](#page-202-1)

dWhen executing a [BswMActionList](#page-200-1): the BswM shall start with the [BswMAction-](#page-202-0)[ListItem](#page-202-0) that has the lowest-valued [BswMActionListItemIndex](#page-202-1). Subsequent [BswMActionListItem](#page-202-0)s shall be executed in increasing order of their [BswMAction-](#page-202-1)

Within an action list, the configured [BswMActionListItemIndex](#page-202-1)es do not necessarily need to be contiguous or zero-based. The BswM will start execution of the action

37 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

list item with the lowest index, and continue to the one with the highest. If the indexes

Because the action list is an ordered list, it is not allowed to configure [BswMAction-](#page-202-1)

There are two ways that an action list may be executed based on evaluation of rules. Either it is executed every time the rule is evaluated with the corresponding result, or only when the evaluation result has changed from the previous evaluation. The execution method for an action list is configured using the [BswMActionListExecution](#page-201-2)

However, for a nested action list which is not directly referenced by rules, the [BswMAc](#page-201-2)[tionListExecution](#page-201-2) parameter (e.g. BSWM\_CONDITION or BSWM\_TRIGGER) has no meaning, and will have no effect on the way that the nested action list is executed. Such a nested action list (i.e. not directly referenced by rules) is accordingly

dIf a True action list is configured for triggered execution, the BswM shall only execute

dIf a False action list is configured for triggered execution the BswM shall only execute

dIf a True action list is configured for conditional execution, the BswM shall execute it

dIf a False action list is configured for conditional execution, the BswM shall execute it

38 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

it when the evaluation of the corresponding rule changes from False to True.c

it when the evaluation of the corresponding rule changes from True to False.c

have "gaps" (i.e. are not contiguous), these gaps will simply be ignored.

[ListItemIndex](#page-202-1)es of the same value within the context of an action list.

<span id="page-37-0"></span>**7.2.3 Triggered and Conditional action lists**

parameter (within the [BswMActionList](#page-200-1) container).

executed whenever its parent action list is executed.

*Upstream requirements:* [SRS\\_ModeMgm\\_09180](#page-22-0)

*Upstream requirements:* [SRS\\_ModeMgm\\_09180](#page-22-0)

every time the corresponding rule is evaluated to True.c

every time the corresponding rule is evaluated to False.c

*Upstream requirements:* [SRS\\_ModeMgm\\_09180,](#page-22-0) [SRS\\_ModeMgm\\_09230](#page-22-3)

*Upstream requirements:* [SRS\\_ModeMgm\\_09180,](#page-22-0) [SRS\\_ModeMgm\\_09230](#page-22-3)

<span id="page-37-1"></span>**[SWS\_BswM\_00011]**

<span id="page-37-2"></span>**[SWS\_BswM\_00023]**

<span id="page-37-3"></span>**[SWS\_BswM\_00115]**

<span id="page-37-4"></span>**[SWS\_BswM\_00116]**

<span id="page-38-4"></span>**[SWS\_BswM\_00055]**

<span id="page-38-0"></span>**7.2.4 Available Actions**

<span id="page-38-2"></span>**[SWS\_BswM\_00038]**

<span id="page-38-5"></span>**[SWS\_BswM\_00039]**

<span id="page-38-6"></span>**[SWS\_BswM\_00040]**

<span id="page-38-3"></span>**[SWS\_BswM\_00054]**

list execution after initialization.

tainer [BswMAvailableActions](#page-154-2).c

*Upstream requirements:* [SRS\\_ModeMgm\\_09229](#page-22-6)

*Upstream requirements:* [SRS\\_ModeMgm\\_09229](#page-22-6)

*Upstream requirements:* [SRS\\_ModeMgm\\_09178](#page-21-1)

dThe BswM shall be able to call user defined functions.c

<span id="page-38-1"></span>**7.2.5 Behavior of Mode Control after Initialization**

*Upstream requirements:* [SRS\\_ModeMgm\\_09178](#page-21-1)

dThe BswM shall abort the execution of an action list if an action returns E\_NOT\_OK and the corresponding [BswMAbortOnFail](#page-202-2) configuration parameter is set to "true".c

The set of actions that are available to use in an action list is predefined. The reason for this is to ease ECU configuration and generation of BswM configuration code.

*Upstream requirements:* [SRS\\_ModeMgm\\_09175,](#page-21-3) [SRS\\_ModeMgm\\_09174,](#page-21-4) [SRS\\_ModeMgm\\_-](#page-22-4)

dBswM shall be able to execute the predefined actions defined by configuration con-

dThe BswM shall be able to call any function in the AUTOSAR BSW even though it is

dThe parameters of the user defined functions, and their values, shall be defined at

The behavior of the Mode Control after initialization of the BswM is configured by the [BswMRuleInitState](#page-150-0) parameter (within the [BswMRule](#page-149-2) container). It defines the "previous evaluation result" to be used when deciding on what action list to execute after the first evaluation of a rule after initialization. The configuration parameter [BswMAc](#page-201-2)[tionListExecution](#page-201-2) (within the [BswMActionList](#page-200-1) container) also affects the action

39 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

ECU configuration time using the [BswMUserCallout](#page-199-1) configuration container.c

not among the standardized actions defined in [BswMAvailableActions](#page-154-2).c

[09182,](#page-22-4) [SRS\\_ModeMgm\\_09184](#page-22-5)

<span id="page-39-2"></span>**[SWS\_BswM\_00066] The BswM shall act according to what is stated in this table when a rule is evaluated for the first time after initialization. Note: The "true" and**

**BswMRuleInitState BswMActionListExecution Rule evaluated to true Rule evaluated to false** [BSWM\\_UNDEFINED](#page-150-1) [BSWM\\_TRIGGER](#page-201-3) Execute "true" action list Execute "false" action list [BSWM\\_TRUE](#page-150-2) [BSWM\\_TRIGGER](#page-201-3) Do nothing Execute "false" action list

[BSWM\\_FALSE](#page-150-3) [BSWM\\_TRIGGER](#page-201-3) Execute "true" action list Do nothing [BSWM\\_UNDEFINED](#page-150-1) [BSWM\\_CONDITION](#page-201-4) Execute "true" action list Execute "false" action list [BSWM\\_TRUE](#page-150-2) [BSWM\\_CONDITION](#page-201-4) Execute "true" action list Execute "false" action list [BSWM\\_FALSE](#page-150-3) [BSWM\\_CONDITION](#page-201-4) Execute "true" action list Execute "false" action list

Sometimes it is necessary to delay specific actions or wait for further mode controls.

A Timer consists always of a [BswMTimer](#page-149-3) as [BswMModeRequestSource](#page-121-1) and corresponding actions (see [BswMTimerControl](#page-197-1)) controlling this [BswMTimer](#page-149-3) i.e. the timer can only be controlled in the context of the action [BswMTimerControl](#page-197-1) -> [BswMMod](#page-121-1)[eRequestSource](#page-121-1)/[BswMTimer](#page-149-3). The value of the [BswMTimer](#page-149-3) (e.g. BSWM\_TIMER\_ STOPPED, BSWM\_TIMER\_STARTED, BSWM\_TIMER\_EXPIRED) can be evaluated by other rules configured in the BswM, in order to trigger action lists. There is no

dEach [BswMTimer](#page-149-3) shall be stopped (BSWM\_TIMER\_STOPPED) during initialization.c

dThe action [BswMTimerAction](#page-197-2) BSWM\_TIMER\_START shall reload the referenced [BswMTimer](#page-149-3) (via [BswMTimerRef](#page-198-1)) with the corresponding timer value (refer Bsw

Note: The timer can only reload by the [BswMTimerAction](#page-197-2) action (no automatic reload

40 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

MTimerValue) and change the mode of the timer to BSWM\_TIMER\_STARTED.c

**"false" action lists are optional for each rule.**

<span id="page-39-0"></span>**7.3 Waiting Functionality**

<span id="page-39-1"></span>**[SWS\_BswM\_00261]**

<span id="page-39-3"></span>**[SWS\_BswM\_00262]**

possible).

For this reason a Timer handling was added to the BswM.

external interface to control or manipulate the timer.

*Upstream requirements:* [SRS\\_BSW\\_00101](#page-20-1)

*Upstream requirements:* [SRS\\_ModeMgm\\_09180](#page-22-0)

d

c

*Upstream requirements:* [SRS\\_ModeMgm\\_09180,](#page-22-0) [SRS\\_ModeMgm\\_09230](#page-22-3)

<span id="page-40-2"></span>**[SWS\_BswM\_00263]**

<span id="page-40-3"></span>**[SWS\_BswM\_00264]**

<span id="page-40-4"></span>**[SWS\_BswM\_00265]**

TIMER\_STOPPED.c

<span id="page-40-1"></span>**[SWS\_BswM\_00220]**

ing the BswM main function.c

<span id="page-40-0"></span>**7.4 Multi Partition Support**

[Function](#page-90-6).

*Upstream requirements:* [SRS\\_ModeMgm\\_09180](#page-22-0)

*Upstream requirements:* [SRS\\_ModeMgm\\_09180](#page-22-0)

*Upstream requirements:* [SRS\\_ModeMgm\\_09180](#page-22-0)

*Upstream requirements:* [SRS\\_ModeMgm\\_09180](#page-22-0)

be arbitrated in the same [BswM\\_MainFunction](#page-90-6) cycle.c

dEach [BswMTimer](#page-149-3) in mode BSWM\_TIMER\_STARTED shall decrement the timer during the [BswM\\_MainFunction](#page-90-6) (by the cycle time of the [BswM\\_MainFunction](#page-90-6)).c

Note: The [BswMTimer](#page-149-3) resolution is a multiple of the [BswM\\_MainFunction](#page-90-6) cycle. Also, the accuracy of the [BswMTimer](#page-149-3) depends on the accuracy of the [BswM\\_Main-](#page-90-6)

dIn case a [BswMTimer](#page-149-3) which is in mode BSWM\_TIMER\_STARTED expires, its mode shall be changed to BSWM\_TIMER\_EXPIRED, and then the [BswMTimer](#page-149-3) mode shall

dThe action [BswMTimerAction](#page-197-2) BSWM\_TIMER\_STOP shall stop the referenced [BswMTimer](#page-149-3) (via [BswMTimerRef](#page-198-1)) immediately and change its' mode to BSWM\_

dThe [BswMRequestProcessing](#page-117-0) (e.g. IMMEDIATE, DEFERRED) configuration associated with a [BswMTimer](#page-149-3) shall be ignored by the BswM. The BswM shall treat the processing of a [BswMTimer](#page-149-3) always as DEFERRED; the [BswMTimer](#page-149-3) is arbitrated dur-

Note: A [BswMTimer](#page-149-3) in mode BSWM\_TIMER\_EXPIRED will not automatically be set to BSWM\_TIMER\_STOPPED by the BswM. An action will need to be configured by the user in order to transition the [BswMTimer](#page-149-3) from BSWM\_TIMER\_EXPIRED into another mode. If there is no action configured to transition the [BswMTimer](#page-149-3) out of mode BSWM\_TIMER\_EXPIRED, then the [BswMTimer](#page-149-3) will continue to be arbitrated

For multiple BswM instances, each BswM instance will generate its own separate service component description based on its own config set. The integrator will need to

41 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

as BSWM\_TIMER\_EXPIRED in the following BswM main function cycles.

allocate these separate service components to the corresponding partition.

<span id="page-41-3"></span>**[SWS\_BswM\_00320] Partition Local Action Lists**

dBswM is present in each partition with a partition specific configuration (separate instance of [BswMConfig](#page-106-1) per partition). The contained action lists are executed partition

Section 7.2 "Error Handling" of the document "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, the following section specifies particular errors arranged in

<span id="page-41-2"></span>**[SWS\_BswM\_00230] Definiton of development errors in module BswM**

*Type of error Related error code Error value* A service was called prior to initialization BSWM\_E\_UNINIT 0x01 A parameter was invalid (unspecific) BSWM\_E\_PARAM\_INVALID 0x03 A requesting user was out of range BSWM\_E\_REQ\_USER\_OUT\_OF\_RANGE 0x04 A requested mode was out of range BSWM\_E\_REQ\_MODE\_OUT\_OF\_RANGE 0x05 The provided configuration is inconsistent BSWM\_E\_PARAM\_CONFIG 0x06 Null Pointer Violation BSWM\_E\_PARAM\_POINTER 0x07 Invalid configuration set selection BSWM\_E\_INIT\_FAILED 0x08

42 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

*Upstream requirements:* [SRS\\_ModeMgm\\_09255](#page-23-0)

<span id="page-41-0"></span>**7.5 Error classification**

the respective subsections below

*Upstream requirements:* [SRS\\_BSW\\_00385](#page-20-2)

<span id="page-41-1"></span>**7.5.1 Development Errors**

locally.c

BSW modules.

d

c

<span id="page-42-0"></span>**7.5.2 Runtime Errors**

<span id="page-42-4"></span>**[SWS\_BswM\_00239]**

d

c

[rorId](#page-203-0).c

Types.

<span id="page-42-2"></span>**[SWS\_BswM\_00240]**

Runtime Error Types table.c

<span id="page-42-1"></span>**7.5.3 Production Errors**

There are no production errors.

*Upstream requirements:* [SRS\\_BSW\\_00452](#page-21-5)

*Upstream requirements:* [SRS\\_BSW\\_00452](#page-21-5)

*Upstream requirements:* [SRS\\_BSW\\_00167](#page-20-3)

<span id="page-42-3"></span>**[SWS\_BswM\_00238] Definiton of runtime errors in module BswM**

*Type of error Related error code Error value* An action returned E\_NOT\_OK BSWM\_E\_ACTION\_FAILED 0x80..0xFF (as

dIf [BswMReportFailRuntimeErrorId](#page-203-0) is configured for a [BswMActionListItem](#page-202-0), then the BswM shall report a BSWM\_E\_ACTION\_FAILED Runtime Error to Det if the action returns E\_NOT\_OK. The ErrorId reported in the BSWM\_E\_ACTION\_FAILED Runtime Error is given by the value configured in [BswMReportFailRuntimeEr-](#page-203-0)

Since the calling context of the action depends on the configuration (e.g. DEFERRED or IMMEDIATE), the ApiId reported in the BSWM\_E\_ACTION\_FAILED Runtime Error

The BSWM\_E\_ACTION\_FAILED Runtime Error represents a range of ErrorId values. The range of values is restricted to the values given in the table for Runtime Error

dThe BswM shall reject configurations where a [BswMReportFailRuntimeErrorId](#page-203-0) does not lie within the range of values given for BSWM\_E\_ACTION\_FAILED in the

43 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

is not defined in this specification and may be implementation specific.

AUTOSAR CP R24-11

configured in BswMReportFail RuntimeErrorId)

<span id="page-43-0"></span>**7.5.4 Extended Production Errors**

There are no extended production errors.

<span id="page-43-1"></span>**7.6 BswM Interfaces and Ports**

Group).

of Mode Switch Ports.

other:

};

This chapter specifies the AUTOSAR Interfaces and Ports that are provided by the Basic Software Mode Manager. Note that ports on both sides of the RTE are required: The SW-C description of the Basic Software Mode Manager services will define the ports below the RTE. Each AUTOSAR SW-C, which uses the services, must contain service ports in its own SW-C description. These ports are typed with the same interfaces and have to be connected to the ports of the Basic Software Mode Manager, so

SW-Cs request modes from the BSW Mode Manager. To that end, they provide a Sender Port that has a special Sender/Receiver Interface (Mode Request Interface) with one data element. The corresponding Receiver Port at the BSW Mode Manager is described in Chapter [7.6.1.](#page-46-0) The data element's type has the same values as the Mode Declarations in the Mode Declaration Group of the corresponding mode (since the ImplementationDataType of the data element is mapped to the ModeDeclaration

The same SW-C that requests a mode may also be a mode user because it may also need to know the arbitration result of the BSW Mode Manager. The SW-C has a Mode Switch Port, which is a R-Port with a Mode Switch Interface with one data element. This data element's type is then the Mode Declaration Group itself. In addition, other SW-Cs that do not request modes, but depend on them, have such a Mode Switch Port. See Chapter [7.6.3](#page-46-2) for a detailed description of the interface to mode users. Note that the BSW Mode Manager also needs a Mode Switch R-Port if it needs to know the

Mode Notifications are dispatched by the RTE when a Mode Manager switches the corresponding mode. To do that, the BSW Mode Manager has a Provided type Mode Switch Port that the SW-Cs can connect to. See Chapter [7.6.2](#page-46-1) for a detailed description

In the context of the requesting SW-C, a Mode Request Port (Sender/Receiver) is defined. The configuration of BSW Mode Manager references this port definition. Let us assume that the SW-C defines an Application Mode AppModeType, a corresponding AppModeRequestType and an AppModeTypeMap that maps the two types to each

44 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

that the RTE can generate the appropriate IDs and the required symbols.

current mode in addition to the requested one in its decisions.

{ APP\_MODE\_A, APP\_MODE\_B, APP\_MODE\_C }

ModeDeclarationGroup AppModeType {

initialMode = APP\_MODE\_A;

ImplementationDataType AppModeRequestType {

implementationDataType = AppModeRequestType;

may connect to multiple BSW Mode Managers even on remote ECUs.

In the context of the SW-C, two Interfaces are defined: the AppModeRequestInterface of Sender/Receiver type where the SW-C is sender, and the AppModeInterface of Mode Switch type where the SW-C can have P-Ports and R-Ports depending

Figure [7.4](#page-44-0) shows how the ports of the application SW-Cs connect to the service ports of the BSW Mode Manager. The Application Mode Manager SW-C has a Mode Request Port and a Mode Switch R-port (named modeNotificationPort to distinguish it from the Mode Switch P-ports). The first port is to request changes in its application mode, the latter to receive notifications when the BswM has performed the mode change. The Mode Request Port of the Application Mode Manager (modeRequest Port0) connects to the corresponding Mode Request Port of the BSW Mode Manager. Since this is normal Sender/Receiver communication, the Application Mode Manager

<span id="page-44-0"></span>**Figure 7.4: Connections between Application Mode Manager, Application Parts and the**

In order to switch the application mode, the BSW Mode Manager has a Mode Switch

45 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

Port (modeSwitchPort\_{Name}) that is implemented by the local RTE.

ModeRequestTypeMap AppModeTypeMap {

modeGroup = AppModeType;

lowerLimit = 0; upperLimit = 2;

};

};

upon the usage:

**BSW Mode Manager**

When the RTE performs the mode switch, it informs all connected entities (BSW Modules or SW-Cs) that are connected via Mode Switch R-Ports to the providing port. The following example presents the Application Mode Manager, the other mode-dependent Application Part and the BSW Mode Manager itself (Note that it's named modeNotificationPort\_{Name} but the port type is Mode Switch Port). All of these connec-

<span id="page-45-0"></span>**Figure 7.5: Connections between SW-C based Application Mode Manager, Application**

Figure [7.5](#page-45-0) shows that SW-C based Application Mode Managers (as used in AUTOSAR R3.1 and earlier) switch the application mode directly and do not request it from the BSW Mode Manager. Therefore, they directly connect a Mode Switch Port to the local RTE. This implies that the application mode needs to be local to that ECU and that no arbitration in the BSW Mode Manager is possible. Nevertheless, the BSW Mode Manager may use the current application mode as an input for its rules because it can have a Mode Switch R-Port (named modeNotificationPort0 in the figure) for this

Note: To configure the BswM, knowledge of what mode request ports and ECU resources are needed/available for a specific ECU is needed. Therefore, the SW-C de-

Note that the pseudocode presented in this chapter is not exact, but provides a hint of

46 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

scription of the BswM can only be completed during ECU configuration time.

From now on, all following interface definitions are interpreted to be in:

ARPackage AUTOSAR\_BswM/BswModuleDescription

how the corresponding model elements need to be defined.

tions are also local.

**Parts and the BSW Mode Manager**

application mode.

The BSW Mode Manager must declare a Receiver Port with the interface defined in

To read the currently requested mode, the BSW Mode Manager implementation must

As with Mode Requests, the BSW Mode Manager only references the mode switch interfaces defined in the context of the corresponding SW-C Description in its Provide Ports for mode switches. For the above example the declaration for a mode switch is:

The configuration parameter [BswMModeSwitchInterfaceRef](#page-206-0) references this Mode

To switch the currently active mode, the BSW Mode Manager implementation must

Rte\_Switch\_modeSwitchPort\_{ModConName}\_{SwitchName}\_current

SchM\_Switch\_modeSwitchPort\_{ModConName}\_{SwitchName}\_current

In addition to mode requests, the currently active modes can also be used as inputs to mode arbitration. For Application and Vehicle Modes, the BSW Mode Manager needs to register as a mode user. It then receives notifications about changed modes via a Mode Switch Port. For the above example the declaration for a mode notification is:

Note: In order to make it easier to distinguish between a RequirePort and ProvidePort of the ModeSwitchPort type, the RequirePorts are named mode notification port for the

47 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

RequirePort AppModeInterface modeNotificationPort\_{Arb

ProvidePort AppModeInterface modeSwitchPort\_{ModConName}

insert one of the following calls into its actions list:

<span id="page-46-2"></span>**7.6.3 Notifications of Mode Switches**

Rte\_Read\_modeRequestPort\_{ArbName}\_{ReqName}\_requestedMode( &

RequirePort AppModeRequestInterface modeRequest-

<span id="page-46-0"></span>**7.6.1 Mode Request Ports**

Port\_{ArbName}\_{ReqName};

the context of the SW-C:

<variable> );

\_{SwitchName};

Switch interface.

Mode( <new\_mode> );

Mode( <new\_mode> );

following example.

Name}\_{ModeName};

<span id="page-46-1"></span>**7.6.2 Mode Switch Ports**

call:

To read the currently active mode, the BSW Mode Manager implementation must call

Rte\_Mode\_modeNotificationPort\_{ArbName}\_{ModeName}\_currentMode(

In case the enhanced Rte\_Mode or SchM\_Mode is configured, the BSW Mode Man-

Rte\_Mode\_modeNotificationPort\_{ArbName}\_{ModeName}\_currentMode(

The BSW Mode Manager is a Service Component that serves Mode Requests local to the ECU. The ServiceComponentType for the BSW Mode Manager declares all of the

The internal behavior depends on the parameter [BswMRequestProcessing](#page-117-0) for the corresponding Mode Request Port. For BSWM\_DEFERRED, the RTE must not perform any special actions, as the BSWM Mode Manager reads the request cyclically in its [BswM\\_MainFunction](#page-90-6). By contrast, for BSWM\_IMMEDIATE the RTE must trigger mode arbitration immediately. Therefore, the BSW Mode Manager needs to register a trigger function that triggers mode arbitration. For the above example, an immediate processing of the mode request would need the following declaration in the Internal

48 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

SchM\_Mode\_modeNotificationPort\_{ArbName}\_{ModeName}\_current

SchM\_Mode\_modeNotificationPort\_{ArbName}\_{ModeName}\_current

ager implementation must call one of the following functions:

&<variable>, &<previousmode>, &<nextmode> );

<span id="page-47-0"></span>**7.6.4 Component Type and Internal Behavior**

above-mentioned ports, and some Internal Behavior.

ServiceComponentType BswM {

Behavior of the BSW Mode Manager:

RunnableEntity ModeArbitrationRunnable { symbol = <mode\_arbitration\_function>;

canBeInvokedConcurrently = TRUE;

DataReceiveEvent AppModeRequestEvent {

port = modeRequestPort0;

InternalBehavior {

...

};

};

};

...

Mode( &<variable>, &<previosmode>, &<nextmode> );

one of the following functions:

Mode( &<variable> );

&<variable> );

dataElement = requestedMode;

within this document since it is user specific.

<span id="page-48-1"></span>**7.8 Service Discovery Control**

<span id="page-48-2"></span>**7.8.1 General**

<span id="page-48-0"></span>**7.7 Ethernet switch port group switching**

};

startOnEvent = ModeArbitrationRunnable;

ComponentType instead of the normal ServiceComponentType.

PortGroups are contradicting and error handling needs to be initiated.

BswM configuration regarding Ethernet switch port group switching.

Note: To deal with Mode Requests that originate from other ECUs, another kind of service component is needed. On the VFB level it looks like one global Service Component, but actually it is instantiated as one Service Component that resides above the RTE for each ECU. To support that, the SW-C Template offers the ServiceProxy

The specification of the Mode Management Service Proxy Component is not described

The current version of the SWS BswM supports Ethernet switch port group switching. Based on the current requested PNC, BswM maps the PNC request to a configured Eth IfSwitchPortGroup and calls EthIf\_SwitchPortGroupRequestMode.The BswM is indicated by the EthIf, if the accumulated link state has changed. The accumulated link state could be used to inform an application. This could be used to cover error scenarios where the requested and the current accumulated link state of EthIfSwitch

The AUTOSAR\_EXP\_ModemanagementGuide document contains guidelines for the

Besides the generic means for requesting and querying modes, the BswM provides a

**Figure 7.6: BswM interface for Service Discovery by ASWCs**

49 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

standardized interface to control Service Discovery by Applicative SWCs.

Based on the input from SWC description and ECUC a configuration shall be generated

Input for the generation are the ports with RoleBasedDataAssignment of ServerServiceOffer, ServerEventSubscriptionStatus, ClientEventSubscription and Clien-

See chapter 13.6.5 Service Oriented Use Cases in [\[6\]](#page-14-8) for details on how to model

3. Create Rules and ActionLists to implement the desired behavior provided by

4. Create the BswMModeRequestSources for the notifications from Service Discov-

6. Create the BswM side of the provided ModeSwitch ports for indications towards

7. Connect the ports between BswM Service SWC and Applications SWCs based

Naming patterns are used to facilitate the mapping of the ports between BswM and SWCs. They are designed in a way that a matching of (parts of the) names can be applied. By using the names of the SWCs ports where possible, a decoupling of the interface is achieved, keeping the SWCs agnostic from underlying communication de-

A software-component that implements the client functionality acts as a mode requester and exposes a PPortPrototype typed by a SenderReceiverInterface. By this means, the software-component can send mode requests towards the BswM in order

50 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

5. Create the BswM side of the required S/R ports serving as input for the rules

2. Analyze the ECUC to deduce the related entities in Service Discovery

tEventSubscriptionStatus together with their RepresentedPortGroups.

Following steps, fulfilled by configuration tools are neccessary:

1. Analyze SWC descriptions to find the affected ports

on the well-defined naming schema

<span id="page-49-0"></span>**7.8.2 Client Service/Event Subscription Request**

to subscribe and stop subscribe of dedicated events and methods.

as described in the following chapters.

neccessary ports and relations.

BswM

SWCs

tails.

ery Module(s)

<span id="page-50-2"></span>**Figure 7.7: Chain of involved Entities building up an Event Subscription Request**

Figure [7.7](#page-50-2) shows the chain that builds up an event subscription request in case (Some-IP) Service Discovery is used. The elements in gray color are configured elements. The corresponding request port (SWC\_P1\_Req) can be deduced by evaluating the portgroup reference which references the application events (here Ev1). The relation between application events to the corresponding SD Events (here Ev1 in Eventgroup

dFor each event(-group) of a service instance affected by a request port according to TPS\_SWCT\_03504 *Software-component acts as a client and subscribe to events and methods* a [BswMRule](#page-149-2) shall be created. The shortname of this Rule shall be the shortname of the targeted event(-group) of the service instance prefixed by ESR\_.c

Note: SomeIP Service Discovery does only support event groups. Therefore, in case

dFor each service instance affected by a request port according to TPS\_SWCT\_03504 a [BswMRule](#page-149-2) shall be created. The shortname of this Rule shall be the shortname of

Note: Service Request rule collects all request ports targetting one service instance.

51 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

This way a Client Service will be requested if any event or method is requested.

1) is available by means of the Ecu Configuration.

*Upstream requirements:* [SRS\\_ModeMgm\\_09281](#page-23-1)

*Status:* DRAFT

*Status:* DRAFT

<span id="page-50-0"></span>**[SWS\_BswM\_00287] Event Subscription Rule Creation**

SomeIP is used, this rule may cover more than one event.

<span id="page-50-1"></span>**[SWS\_BswM\_00288] Service Request Rule Creation**

*Upstream requirements:* [SRS\\_ModeMgm\\_09281](#page-23-1)

the targeted service instance prefixed by SRR\_.c

<span id="page-51-0"></span>**[SWS\_BswM\_00289] Client Subscription SenderReceiver Interface**

dThe SenderReceiverInterface shall look as as defined in [\[SWS\\_BSWM\\_91010\]](#page-99-3)

Note: The {PortName} is sufficient to match the corresponding request ports.

Where {RuleName} is the name of the corresponding rule and {PortName} is the short-

Note: The same interface is used for both requesting events and requesting the client

dFor each request port according to TPS\_SWCT\_03504 an RPortPrototype according

dAll request Ports [\[SWS\\_BswM\\_00290\]](#page-51-1) belonging to the same event(-group) shall

dAll request Ports [\[SWS\\_BswM\\_00290\]](#page-51-1) belonging to the same service shall serve as

Note: It can be deduced from EcuC which ports belong to the same requestable entity

dThe Event Subscription Rule as of [\[SWS\\_BswM\\_00287\]](#page-50-0) shall be created in the fol-

52 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

serve as input for the Event Subscription Rule as in [\[SWS\\_BswM\\_00287\]](#page-50-0).c

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

BswMRuleInitState = FALSE.

lowing way:

service.

*Upstream requirements:* [SRS\\_ModeMgm\\_09281](#page-23-1)

<span id="page-51-1"></span>**[SWS\_BswM\_00290] Client Subscription RPort**

<span id="page-51-2"></span>**[SWS\_BswM\_00291] Input for Event Subscription Rule**

<span id="page-51-3"></span>**[SWS\_BswM\_00292] Input for Service Request Rule**

input for the Service Request Rule as in [\[SWS\\_BswM\\_00288\]](#page-50-1).c

(e.g. eventgroup and/or client service in case of SomeIP-SD).

<span id="page-51-4"></span>**[SWS\_BswM\_00293] Content of Event Subscription rule**

*Upstream requirements:* [SRS\\_ModeMgm\\_09281](#page-23-1)

to [\[SWS\\_BSWM\\_91007\]](#page-95-3) shall be created.c

*Upstream requirements:* [SRS\\_ModeMgm\\_09281](#page-23-1)

*Upstream requirements:* [SRS\\_ModeMgm\\_09281](#page-23-1)

*Upstream requirements:* [SRS\\_ModeMgm\\_09281](#page-23-1)

name of the corresponding SWC Port.c

The rule shall evaluate to TRUE if at least one associated request port [\[SWS\\_BswM\\_00291\]](#page-51-2) evaluates to REQUEST\_SERVICE. If all request ports evaluate

dThe Service Request Rule as of [\[SWS\\_BswM\\_00288\]](#page-50-1) shall be created in the following

The rule shall evaluate to TRUE if at least one associated request port [\[SWS\\_BswM\\_00291\]](#page-51-2) evaluates to REQUEST\_SERVICE. If all request ports evaluate

dAn Action List shall be created that requests the client service of the corresponding

This Action List shall be the TRUE Action List of the rule as of [\[SWS\\_BswM\\_00294\]](#page-52-0).c

dAn Action List shall be created that releases the request of the client service contain-

This Action List shall be the FALSE Action List of the rule as of [\[SWS\\_BswM\\_00294\]](#page-52-0).c

dThe Event Subscription TRUE ActionLists [\[SWS\\_BswM\\_00298\]](#page-53-1) of a Client Service shall always be executed after the Client Service Request TRUE ActionList

53 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

• In case (SomeIP-) Service Discovery is used SD\_CLIENT\_SERVICE\_RELEASED shall be requested

• In case (SomeIP-) Service Discovery is used SD\_CLIENT\_SERVICE\_REQUESTED shall be requested via

to RELEASE\_SERVICE the rule shall evaluate to FALSE.c

to RELEASE\_SERVICE the rule shall evaluate to FALSE.c

Sd\_ClientServiceSetState() from the SD module.

Sd\_ClientServiceSetState() from the SD module.

<span id="page-52-3"></span>**[SWS\_BswM\_00297] Order of ActionList Execution**

*Upstream requirements:* [SRS\\_ModeMgm\\_09281](#page-23-1)

[\[SWS\\_BswM\\_00295\]](#page-52-1) of that Client Service.c

<span id="page-52-2"></span>**[SWS\_BswM\_00296] Client Service Request FALSE ActionList**

<span id="page-52-1"></span>**[SWS\_BswM\_00295] Client Service Request TRUE ActionList**

*Status:* DRAFT

BswMRuleInitState = FALSE.

*Status:* DRAFT

*Status:* DRAFT

ing the corresponding events.

*Status:* DRAFT

events/methods.

way:

*Upstream requirements:* [SRS\\_ModeMgm\\_09281](#page-23-1)

*Upstream requirements:* [SRS\\_ModeMgm\\_09281](#page-23-1)

*Upstream requirements:* [SRS\\_ModeMgm\\_09281](#page-23-1)

<span id="page-52-0"></span>**[SWS\_BswM\_00294] Content of Client Service request rule**

Note to [\[SWS\\_BswM\\_00297\]](#page-52-3): If an Eventgroup is requested before its Client Service is requested, Service Discovery will not request it. On the other hand releasing a Client

dAn Action List shall be created that requests the subscription of the corresponding

This Action List shall be the TRUE Action List of the rule as of [\[SWS\\_BswM\\_00293\]](#page-51-4).c

dAn Action List shall be created that requests the unsubscription of the corresponding

This Action List shall be the FALSE Action List of the rule as of [\[SWS\\_BswM\\_00293\]](#page-51-4).c

A software-component that acts as a client and is interested in the subscription status for the events and methods exposes an RPortPrototype typed by a ModeSwitch-Interface. By this means the software-component can be notified by the BswM whether

<span id="page-53-3"></span>**[SWS\_BswM\_00300] Mode Switch Interface ClientServiceSubscriptionState**

Where {RuleName} shall be the of the corresponding rule [\[SWS\\_BswM\\_00301\]](#page-54-0) and {SwcName\_PortName} shall be the shortName of the SWC and PortName of the cor-

54 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

dThe Mode Switch Interface shall look as defined in [\[SWS\\_BSWM\\_91016\]](#page-98-4),

• In case (SomeIP-) Service Discovery is used SD\_CONSUMED\_EVENTGROUP\_RELEASED shall be requested

• In case (SomeIP-) Service Discovery is used SD\_CONSUMED\_EVENTGROUP\_REQUESTED shall be requested via

Service implicitly leads to releasing all associated Eventgroups.

<span id="page-53-1"></span>**[SWS\_BswM\_00298] Event Subscription TRUE ActionList**

Sd\_ConsumedEventGroupSetState() from the SD module.

Sd\_ConsumedEventGroupSetState() from the SD module.

<span id="page-53-0"></span>**7.8.3 Client Service/Event Subscription state notification**

<span id="page-53-2"></span>**[SWS\_BswM\_00299] Event Subscription FALSE ActionList**

*Status:* DRAFT

*Status:* DRAFT

a subscription is in place.

responding SWC Port.

*Status:* DRAFT

*Upstream requirements:* [SRS\\_ModeMgm\\_09281](#page-23-1)

The initial mode shall be RELEASE\_SERVICE.c

events.

events.

*Upstream requirements:* [SRS\\_ModeMgm\\_09281](#page-23-1)

*Upstream requirements:* [SRS\\_ModeMgm\\_09281](#page-23-1)

Note: The same Interface is used for both notifying event subscriptions and/or indicat-

dFor each portgroup being referenced by any RPortPrototype according to TPS\_SWCT\_03505 *Software-component receives notification on client event and method subscription status changes* a [BswMRule](#page-149-2) shall be created. The shortname

<span id="page-54-1"></span>**[SWS\_BswM\_00302] BswMModeRequestSource BswMSdConsumedEventGroup**

dFor each Consumed Eventgroup affected by a Service Availability Notification Rule [\[SWS\\_BswM\\_00301\]](#page-54-0) a BswMModeRequest-Source.BswMSdConsumedEventGroupCurrentState shall be created that serves

<span id="page-54-2"></span>**[SWS\_BswM\_00303] BswMModeRequestSource BswMSdClientServiceCur-**

dFor each Client Service affected by a Service Availability Notification Rule [\[SWS\\_BswM\\_00301\]](#page-54-0) a BswMModeRequest-Source.BswMSdClientServiceCurrentState shall be created that serves as input

dFor each portgroup being referenced by any RPortPrototype according to

The rule shall evaluate to TRUE if all associated mode request sources [\[SWS\\_BswM\\_00303\]](#page-54-2) evaluate to SD\_CLIENT\_SERVICE\_AVAILABLE and all associated mode request sources [\[SWS\\_BswM\\_00302\]](#page-54-1) evaluate to SD\_CONSUMED\_EVENTGROUP\_AVAILABLE. Otherwise the rule shall evalu-

55 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

<span id="page-54-3"></span>**[SWS\_BswM\_00304] Client Event Subscription notification rule**

TPS\_SWCT\_03505 one [BswMRule](#page-149-2) shall be created in the following way:

ing availability of the client service, depending on whether events are affected.

<span id="page-54-0"></span>**[SWS\_BswM\_00301] Service Availability Notification Rule creation**

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

BswMRuleInitState = FALSE.

**CurrentState**

**rentState**

for that rule.c

ate to FALSE.c

as input for that rule.c

*Upstream requirements:* [SRS\\_ModeMgm\\_09281](#page-23-1)

shall be SANR\_{shortName of the PortGroup}.c

*Upstream requirements:* [SRS\\_ModeMgm\\_09281](#page-23-1)

*Upstream requirements:* [SRS\\_ModeMgm\\_09281](#page-23-1)

*Upstream requirements:* [SRS\\_ModeMgm\\_09281](#page-23-1)

Note: Highest wins, only if all Events and all Services associated to a port group are

dFor each portgroup being referenced by any RPortPrototype according to TPS\_SWCT\_03505 a PPortPrototype according to [\[SWS\\_BSWM\\_91015\]](#page-96-3) shall be cre-

dAn Action List shall be created that performs the notification of the corresponding SWCs by setting the current mode of Client Subscription Notification PPort [\[SWS\\_BswM\\_00305\]](#page-55-1) to REQUEST\_SERVICE. This Action List shall be the TRUE Ac-

dAn Action List shall be created that performs the notification of the corresponding SWCs by setting the current mode of Client Subscription Notification PPort

This Action List shall be the FALSE Action List of the rule as of [\[SWS\\_BswM\\_00304\]](#page-54-3).c

Note: In a typical scenario 1 event in 1 client service (or only client service in case of a method) will be affected. However, since it is possible to group an arbitrary number of events, methods and even different service (instances) [\[SWS\\_BswM\\_00304\]](#page-54-3) leads to

A software-component that implements the server functionality acts as a mode requester and exposes a PPortPrototype typed by a SenderReceiverInterface. By this means, the software-component can send mode requests towards the BswM in order to offer and stop offer that service instance. On the side of the BswM, a RPortPrototype typed by the same SenderReceiver-Interface is used to requests for mode switches.

Unlike the client use cases, the server service offer is only allowed by one port, that

56 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

means that per instance of a service only one single port is supported.

available, the availability of that portgroup is given.

*Upstream requirements:* [SRS\\_ModeMgm\\_09281](#page-23-1)

*Upstream requirements:* [SRS\\_ModeMgm\\_09281](#page-23-1)

tion List of the rule as of [\[SWS\\_BswM\\_00304\]](#page-54-3).c

*Upstream requirements:* [SRS\\_ModeMgm\\_09281](#page-23-1)

[\[SWS\\_BswM\\_00305\]](#page-55-1) to RELEASE\_SERVICE.

<span id="page-55-0"></span>**7.8.4 Server Service Offer Request**

an indication only if all of them are available and subscribed.

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

ated.c

<span id="page-55-1"></span>**[SWS\_BswM\_00305] Client Subscription Notification PPort**

<span id="page-55-2"></span>**[SWS\_BswM\_00306] Client Service availability TRUE action list**

<span id="page-55-3"></span>**[SWS\_BswM\_00307] Client Service availability FALSE action list**

<span id="page-56-4"></span>**[SWS\_BswM\_CONSTR\_00007] Unique port for offering a service instance**

<span id="page-56-0"></span>**[SWS\_BswM\_00308] Sender Receiver Interface ServerServiceRequest**

dThe SenderReceiverInterface shall look as defined in [\[SWS\\_BSWM\\_91009\]](#page-100-4)

Note: The {PortName} is sufficient to match the corresponding request ports.

dPer instance of a service only one port according to TPS\_SWCT\_03502 is allowed.c

Where {RuleName} is the name of the corresponding rule and {PortName} is the short-

dFor each service instance affected by a request port according to TPS\_SWCT\_03502 a [BswMRule](#page-149-2) shall be created. The shortname of this Rule shall be the shortname of

dFor each request port according to TPS\_SWCT\_03502 an RPortPrototype according

dThe request Port [\[SWS\\_BswM\\_00301\]](#page-54-0) belonging to the same service instance shall

Note: Due to [\[SWS\\_BswM\\_CONSTR\\_00007\]](#page-56-4) only one request port per rule will be

Note: It can be deduced from EcuC which port belong to the same service instance.

57 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

created.

*Upstream requirements:* [SRS\\_ModeMgm\\_09281](#page-23-1)

name of the corresponding SWC Port of the Server SWC.c

<span id="page-56-1"></span>**[SWS\_BswM\_00309] Service Offer Rule Creation**

<span id="page-56-2"></span>**[SWS\_BswM\_00310] Service Offer Port Creation**

*Upstream requirements:* [SRS\\_ModeMgm\\_09281](#page-23-1)

*Upstream requirements:* [SRS\\_ModeMgm\\_09281](#page-23-1)

to [\[SWS\\_BSWM\\_91009\]](#page-100-4) shall be created.c

<span id="page-56-3"></span>**[SWS\_BswM\_00311] Service Offer Rule Input**

serve as input for the rule as in [\[SWS\\_BswM\\_00309\]](#page-56-1).c

*Upstream requirements:* [SRS\\_ModeMgm\\_09281](#page-23-1)

the targeted service prefixed by SOR\_.c

<span id="page-57-1"></span>**[SWS\_BswM\_00312] Service Offer rule**

*Upstream requirements:* [SRS\\_ModeMgm\\_09281](#page-23-1)

FER\_SERVICE the rule shall evaluate to FALSE.c

*Upstream requirements:* [SRS\\_ModeMgm\\_09281](#page-23-1)

*Upstream requirements:* [SRS\\_ModeMgm\\_09281](#page-23-1)

<span id="page-57-2"></span>**[SWS\_BswM\_00313] Service Offer TRUE ActionList**

Sd\_ServerServiceSetState() from the SD module.

<span id="page-57-0"></span>**7.8.5 Server Service/Event Subscription State Notification**

<span id="page-57-3"></span>**[SWS\_BswM\_00314] Service Offer FALSE ActionList**

dThe Service Offer Rule as of [\[SWS\\_BswM\\_00309\]](#page-56-1) shall be created in the following

The rule shall evaluate to TRUE if all associated request ports [\[SWS\\_BswM\\_00311\]](#page-56-3) evaluate to OFFER\_SERVICE. If at least one request port evaluate to STOPOF-

dAn Action List shall be created that requests the service offer of the corresponding

This Action List shall be the TRUE Action List of the rule as of [\[SWS\\_BswM\\_00312\]](#page-57-1).c

dAn Action List shall be created that requests the stop offer of the corresponding ser-

This Action List shall be the FALSE Action List of the rule as of [\[SWS\\_BswM\\_00312\]](#page-57-1).c

A server instance sending events or field notifications might not need to produce and

In order to notify the server instance whether there is at least one subscriber interested in the server's events a ModeSwitchInterface is available to receive the subscription

58 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

send those events if there are no subscriptions for that server instance events.

shall be requested Sd\_ServerServiceSetState() from the SD module.

• In case (SomeIP-) Service Discovery is used SD\_SERVER\_SERVICE\_DOWN

• In case (SomeIP-) Service Discovery is used SD\_SERVER\_SERVICE\_AVAILABLE shall be requested via

*Status:* DRAFT

BswMRuleInitState = FALSE.

*Status:* DRAFT

*Status:* DRAFT

service instance.

vice instance.

notifications.

way:

A software-component that acts as a server and is interested in the subscription status for the service instance events exposes an RPortPrototype typed by a ModeSwitch-Interface. By this means, the software-component can be notified by the BswM on

Where {RuleName} shall be the of the corresponding rule [\[SWS\\_BswM\\_00316\]](#page-58-1) and {SwcName\_PortName} shall be the shortName of the SWC and PortName of the cor-

dFor each portgroup being referenced by any RPortPrototype according to TPS\_SWCT\_03503 *Software-component receives notification on server event subscription status changes* a [BswMRule](#page-149-2) shall be created. The shortname shall be

dFor each notification port according to TPS\_SWCT\_03503 an PPortPrototype accord-

<span id="page-58-3"></span>**[SWS\_BswM\_00318] BswMModeRequestSource BswMSdEventHandlerCur-**

dFor each Event(-group) affected by a Server Event Subscription Notification Rule [\[SWS\\_BswM\\_00316\]](#page-58-1) a BswMModeRequest-Source.BswMSdEventHandlerCurrentState shall be created that serves as input

59 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

<span id="page-58-0"></span>**[SWS\_BswM\_00315] MSIF ServerServiceSubscriptionState**

<span id="page-58-2"></span>**[SWS\_BswM\_00317] Server Subscription Notification PPort**

dThe Mode Switch Interface shall look as defined in [\[SWS\\_BSWM\\_91013\]](#page-99-4)

<span id="page-58-1"></span>**[SWS\_BswM\_00316] Server Event Subscription Notification Rule creation**

subscription changes.

responding SWC Port.

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

**rentState**

for that rule.c

*Upstream requirements:* [SRS\\_ModeMgm\\_09281](#page-23-1)

The initial mode shall be RELEASE\_SERVICE.c

*Upstream requirements:* [SRS\\_ModeMgm\\_09281](#page-23-1)

SESNR\_{shortName of the PortGroup}.c

*Upstream requirements:* [SRS\\_ModeMgm\\_09281](#page-23-1)

ing to [\[SWS\\_BSWM\\_91012\]](#page-97-3) shall be created.c

*Upstream requirements:* [SRS\\_ModeMgm\\_09281](#page-23-1)

<span id="page-59-1"></span>**[SWS\_BswM\_00319] Client Service availability notification rule content**

dIf at least one BswMModeRequestSource [\[SWS\\_BswM\\_00318\]](#page-58-3) belonging to a Server Event Subscription Notification Rule [\[SWS\\_BswM\\_00316\]](#page-58-1) indicate SD\_EVENT\_HANDLER\_REQUESTED the corresponding ModeSwitchInterface [\[SWS\\_BswM\\_00317\]](#page-58-2) shall have the current mode REQUEST\_SERVICE. Otherwise it

The definition of the actual type of the interfaces and especially the given naming convention facilitate the connection of ports. That means that a tooling can analyze them and automatically connect the ports based on their name. The neccessary attributes for doing so are provided at design time of the SWC-Description via ServiceDepen-

• SenderReceiverInterfaces having RoleBasedDataAssignment set to Clien-

• ModeSwitchInterfaces having RoleBasedDataAssignment set to ClientEventSub-

• SenderReceiverInterfaces having RoleBasedDataAssignment set to ServerSer-

• ModeSwitchInterfaces having RoleBasedDataAssignment set to ClientEventSub-

60 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

*Status:* DRAFT

dency's.

*Upstream requirements:* [SRS\\_ModeMgm\\_09281](#page-23-1)

shall have the current mode RELEASE\_SERVICE.c

<span id="page-59-0"></span>**7.8.6 Connecting ports at configuration time**

This is true for ports with the following properties:

tEventSubscription

scriptionStatus

scriptionStatus

viceOffer

<span id="page-60-0"></span>**8 API specification**

*Upstream requirements:* [SRS\\_BSW\\_00301](#page-20-4)

*Upstream requirements:* [SRS\\_BSW\\_00301](#page-20-4)

*Module Header File Imported Type*

CanSM CanSM.h CanSM\_BswMCurrentStateType

Com Com.h Com\_IpduGroupIdType

dThe BSW Mode Manager shall use only the imported types which are listed in SWS\_

<span id="page-60-2"></span>**[SWS\_BswM\_00001] Definition of imported datatypes of module BswM**

ComM.h ComM\_InitStatusType ComM.h ComM\_PncModeType Rte\_ComM\_Type.h ComM\_InhibitionStatusType

Rte\_ComM\_Type.h ComM\_ModeType

ComStack\_Types.h PduIdType

Dcm Dcm.h Dcm\_CommunicationModeType

EthIf EthIf.h EthIf\_SwitchPortGroupIdxType EthSM EthSM.h EthSM\_NetworkModeStateType

EthTrcv Eth\_GeneralTypes.h EthTrcv\_LinkStateType FrSM FrSM.h FrSM\_BswM\_StateType IdsM IdsM\_Filters\_Types.h IdsM\_Filters\_BlockStateType J1939Dcm J1939Dcm.h J1939Dcm\_StateType J1939Rm J1939Rm.h J1939Rm\_StateType LinIf LinIf.h LinIf\_SchHandleType

LinSM LinSM.h LinSM\_ModeType Nm NmStack\_types.h Nm\_StateType

Eth Eth\_GeneralTypes.h Eth\_ModeType

Rte\_ComM\_Type.h ComM\_UserHandleType ComStack\_Types.h NetworkHandleType ComStack\_Types.h PNCHandleType

EcuM.h EcuM\_RunStatusType EcuM.h EcuM\_StateType

Rte\_EcuM\_Type.h EcuM\_UserType

LinIf.h LinTp\_Mode

5

61 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

EcuM.h EcuM\_WakeupSourceType EcuM.h EcuM\_WakeupStatusType

<span id="page-60-1"></span>**8.1 Imported types**

<span id="page-60-3"></span>**[SWS\_BswM\_00237]**

BswM\_00001.c

d

ComM

Comtype

EcuM

4

Sd.h Sd\_ClientServiceCurrentStateType

Sd.h Sd\_EventHandlerCurrentStateType

dThe following Data Types shall be used for the functions defined in this specification.c

*Comment* The contents of this structure depends on the configuration variant.

5

62 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

<span id="page-61-3"></span>**[SWS\_BswM\_00213] Definition of datatype BswM\_ConfigType**

*Upstream requirements:* [SRS\\_BSW\\_00404,](#page-20-6) [SRS\\_BSW\\_00441](#page-21-6)

*Type* –

Sd.h Sd\_ConsumedEventGroupCurrentStateType

NvM.h NvM\_MultiBlockRequestType

Rte\_NvM\_Type.h NvM\_RequestResultType

Sd.h Sd\_ServiceGroupIdType

SoAd.h SoAd\_SoConModeType

Std\_Types.h Std\_VersionInfoType

Rte\_NvM\_Type.h NvM\_BlockIdType

Os.h CoreIdType Os.h IdleModeType

Os.h StatusType

*Module Header File Imported Type*

SoAd SoAd.h SoAd\_SoConIdType

Std Std\_Types.h Std\_ReturnType

NvM

Os

Sd

c

d

*Elements*

<span id="page-61-0"></span>**8.2 Type definitions**

<span id="page-61-1"></span>**8.2.1 BswM\_ConfigType**

*Name* BswM\_ConfigType

<span id="page-61-4"></span>-

*Kind* Structure

*Upstream requirements:* [SRS\\_BSW\\_00305](#page-20-5)

<span id="page-61-2"></span>**[SWS\_BswM\_00041]**

4 *Description* This structure contains all post-build configurable parameters of the BSW Mode Manager. A

dThe structure [BswM\\_ConfigType](#page-61-4) shall contain all post-build configurable parameters of the BSW Mode Manager. The exact content of this structure depends on the

<span id="page-62-3"></span>**[SWS\_BswM\_00214] Definition of datatype BswM\_ModeType** *Upstream requirements:* [SRS\\_ModeMgm\\_09228,](#page-22-1) [SRS\\_BSW\\_00441](#page-21-6)

*Range* 0-65535 – – *Description* This type identifies the modes that can be requested by BswM Users.

<span id="page-62-4"></span>**[SWS\_BswM\_00216] Definition of datatype BswM\_UserType** *Upstream requirements:* [SRS\\_ModeMgm\\_09228,](#page-22-1) [SRS\\_BSW\\_00441](#page-21-6)

<span id="page-62-5"></span>5

63 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

configuration.

*Upstream requirements:* [SRS\\_BSW\\_00404](#page-20-6)

*Available via* BswM.h

<span id="page-62-2"></span>**[SWS\_BswM\_00042]**

selected configuration variantc

<span id="page-62-6"></span>*Name* BswM\_ModeType

*Kind* Type *Derived from* uint16

*Available via* BswM.h

<span id="page-62-1"></span>**8.2.3 BswM\_UserType**

*Name* BswM\_UserType

*Kind* Type *Derived from* uint16

<span id="page-62-0"></span>**8.2.2 BswM\_ModeType**

c

d

c

d

pointer to this structure is passed to the BSW Mode Manager initialization function for

4

<span id="page-63-2"></span>**[SWS\_BswM\_00193] Definition of API function BswM\_BswMPartitionRestarted**

*Description* Function called by Restart Task if the partition containing the BswM has been restarted.

64 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

*Range* 0-65535 – –

*Available via* BswM.h

*Service ID [hex]* 0x1e

*Available via* BswM.h

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

<span id="page-63-0"></span>**8.3 Function definitions**

<span id="page-63-1"></span>**8.3.1 BswM\_BswMPartitionRestarted**

*Upstream requirements:* [SRS\\_ModeMgm\\_09228](#page-22-1)

*Service Name* BswM\_BswMPartitionRestarted

*Syntax* void BswM\_BswMPartitionRestarted ( void )

c

d

c

*Description* This type identifies a BswM User that makes mode requests to the BswM.

<span id="page-64-0"></span>**8.3.2 BswM\_CanSM\_CurrentState**

d

c

*Upstream requirements:* [SRS\\_ModeMgm\\_09228](#page-22-1)

*Syntax* void BswM\_CanSM\_CurrentState (

*Description* Function called by CanSM to indicate its current state.

*Service Name* BswM\_CanSM\_CurrentState

)

*Service ID [hex]* 0x05

*Parameters (inout)* None *Parameters (out)* None *Return value* None

<span id="page-64-2"></span>**[SWS\_BswM\_00080]**

BSWM\_E\_UNINIT.c

<span id="page-64-1"></span>**[SWS\_BswM\_00095]**

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* BswM\_CanSM.h

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-21-7)

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-20-7)

BSWM\_E\_REQ\_MODE\_OUT\_OF\_RANGE.c

<span id="page-64-3"></span>**[SWS\_BswM\_00049] Definition of API function BswM\_CanSM\_CurrentState**

CanSM\_BswMCurrentStateType CurrentState

*Parameters (in)* Network The CAN channel that the indicated state corresponds to.

CurrentState The current state of the CAN channel.

dIf the [BswMDevErrorDetect](#page-209-0) switch is enabled, the routine shall check if the BSW Mode Manager is initialized. In case of an error, the BswM shall ignore the state indication and report the error to the Default Error Tracer with the error code

dIf the [BswMDevErrorDetect](#page-209-0) switch is enabled, the parameter CurrentState shall be checked for being in the allowed range. In case of an error, the BswM shall ignore the state indication and report the error to the Default Error Tracer with the value

65 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

NetworkHandleType Network,

<span id="page-65-0"></span>**8.3.3 BswM\_ComM\_CurrentMode**

d

c

*Upstream requirements:* [SRS\\_ModeMgm\\_09228](#page-22-1)

*Syntax* void BswM\_ComM\_CurrentMode (

*Service Name* BswM\_ComM\_CurrentMode

)

*Service ID [hex]* 0x0e

*Parameters (inout)* None *Parameters (out)* None *Return value* None

<span id="page-65-2"></span>**[SWS\_BswM\_00078]**

BSWM\_E\_UNINIT.c

<span id="page-65-1"></span>**[SWS\_BswM\_00091]**

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* BswM\_ComM.h

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-21-7)

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-20-7)

BSWM\_E\_REQ\_MODE\_OUT\_OF\_RANGE.c

<span id="page-65-3"></span>**[SWS\_BswM\_00047] Definition of API function BswM\_ComM\_CurrentMode**

Network The ComM communication channel that the indicated state

RequestedMode The current state of the ComM communication channel

corresponds to.

*Description* Function called by ComM to indicate the current communication mode of a ComM channel.

dIf the [BswMDevErrorDetect](#page-209-0) switch is enabled, the routine shall check if the BSW Mode Manager is initialized. In case of an error, the BswM shall ignore the mode request and report the error to the Default Error Tracer with the error code

dIf the [BswMDevErrorDetect](#page-209-0) switch is enabled, the parameter RequestedMode shall be checked for being in the allowed range. In case of an error, the BswM shall ignore the mode request and report the error to the Default Error Tracer with the value

66 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

NetworkHandleType Network, ComM\_ModeType RequestedMode

<span id="page-66-0"></span>**8.3.4 BswM\_ComM\_CurrentPNCMode**

*Service Name* BswM\_ComM\_CurrentPNCMode

)

*Service ID [hex]* 0x15

*Parameters (inout)* None *Parameters (out)* None *Return value* None

<span id="page-66-2"></span>**[SWS\_BswM\_00149]**

BSWM\_E\_UNINIT.c

<span id="page-66-1"></span>**[SWS\_BswM\_00150]**

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* BswM\_ComM.h

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-21-7)

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-20-7)

BSWM\_E\_REQ\_MODE\_OUT\_OF\_RANGE.c

*Syntax* void BswM\_ComM\_CurrentPNCMode (

d

c

<span id="page-66-3"></span>**[SWS\_BswM\_00148] Definition of API function BswM\_ComM\_CurrentPNCMode**

*Parameters (in)* PNC The handle of the PNC for which the current state is reported. CurrentPncMode The current mode of the PNC.

dIf the [BswMDevErrorDetect](#page-209-0) switch is enabled, the routine shall check if the BSW Mode Manager is initialized. In case of an error, the BswM shall ignore the mode request and report the error to the Default Error Tracer with the error code

dIf the [BswMDevErrorDetect](#page-209-0) switch is enabled, the parameter CurrentPncMode shall be checked for being in the allowed range. In case of an error, the BswM shall ignore the mode request and report the error to the Default Error Tracer with the value

67 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

*Upstream requirements:* [SRS\\_ModeMgm\\_09228,](#page-22-1) [SRS\\_ModeMgm\\_09240](#page-22-7)

PNCHandleType PNC,

ComM\_PncModeType CurrentPncMode

*Description* Function is called by ComM to indicate the current mode of the PNC.

<span id="page-67-0"></span>**8.3.5 BswM\_ComM\_InitiateReset**

d

c

d

c

*Upstream requirements:* [SRS\\_ModeMgm\\_09228](#page-22-1)

*Syntax* void BswM\_ComM\_InitiateReset ( void )

*Description* Function is called by ComM to signal a shutdown.

<span id="page-67-4"></span>*Service Name* BswM\_ComM\_InitiateReset

*Service ID [hex]* 0x22

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* BswM\_ComM.h

<span id="page-67-1"></span>**8.3.6 BswM\_Dcm\_ApplicationUpdated**

*Upstream requirements:* [SRS\\_ModeMgm\\_09228](#page-22-1)

*Service Name* BswM\_Dcm\_ApplicationUpdated

*Service ID [hex]* 0x14

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* BswM\_Dcm.h

*Syntax* void BswM\_Dcm\_ApplicationUpdated ( void )

<span id="page-67-3"></span>**[SWS\_BswM\_00217] Definition of API function BswM\_ComM\_InitiateReset**

<span id="page-67-2"></span>**[SWS\_BswM\_00158] Definition of API function BswM\_Dcm\_ApplicationUpdated**

*Description* This function is called by the DCM in order to report an updated application.

68 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

dIf the [BswMDevErrorDetect](#page-209-0) switch is enabled, the routine shall check if the BSW Mode Manager is initialized. In case of an error, the BswM shall ignore the mode request and report the error to the Default Error Tracer with the error code

<span id="page-68-3"></span>**[SWS\_BswM\_00048] Definition of API function BswM\_Dcm\_Communication**

Dcm\_CommunicationModeType RequestedMode

*Description* Function called by DCM to inform the BswM about the current state of the communication

The behavior of this function shall be configured using the configuration container [BswMDcmComModeRequest](#page-126-2), wherein the configuration parameter [BswMDcmComM-](#page-127-1)

dIf the [BswMDevErrorDetect](#page-209-0) switch is enabled, the routine shall check if the BSW Mode Manager is initialized. In case of an error, the BswM shall ignore the mode request and report the error to the Default Error Tracer with the error code

69 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

[ChannelRef](#page-127-1) correlates to the argument Network of this function.

Network The communication channel that the diagnostic mode corresponds to.

RequestedMode The requested diagnostic communication mode.

<span id="page-68-2"></span>**[SWS\_BswM\_00159]**

BSWM\_E\_UNINIT.c

**Mode\_CurrentState**

*Service ID [hex]* 0x06

*Parameters (inout)* None *Parameters (out)* None *Return value* None

<span id="page-68-1"></span>**[SWS\_BswM\_00079]**

BSWM\_E\_UNINIT.c

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* BswM\_Dcm.h

d

c

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-21-7)

*Upstream requirements:* [SRS\\_ModeMgm\\_09228](#page-22-1)

)

mode.

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-21-7)

*Service Name* BswM\_Dcm\_CommunicationMode\_CurrentState

*Syntax* void BswM\_Dcm\_CommunicationMode\_CurrentState ( NetworkHandleType Network,

<span id="page-68-0"></span>**8.3.7 BswM\_Dcm\_CommunicationMode\_CurrentState**

dIf the [BswMDevErrorDetect](#page-209-0) switch is enabled, the parameter RequestedMode shall be checked for being in the allowed range. In case of an error, the BswM shall ignore the mode request and report the error to the Default Error Tracer with the value

CDD Implementation Hint: All AUTOSAR BSW modules that may trigger transmission of PDUs provide an API to enable/disable it. To e.g. disable the whole communication in a corresponding diagnostic request, it makes sense if CDD modules (which use communication protocols) provides such an API as well. These functions may be called

dAfter a call of [BswM\\_Deinit](#page-69-4) no mode processing shall be performed by BswM even

70 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

if any mode requests are made or the BswM main function is called.c

<span id="page-69-1"></span>**[SWS\_BswM\_00093]**

<span id="page-69-0"></span>**8.3.8 BswM\_Deinit**

d

c

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-20-7)

*Upstream requirements:* [SRS\\_BSW\\_00336](#page-20-8)

*Syntax* void BswM\_Deinit (

<span id="page-69-4"></span>void )

*Description* Deinitializes the BSW Mode Manager.

*Upstream requirements:* [SRS\\_BSW\\_00336](#page-20-8)

*Service Name* BswM\_Deinit

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x04

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* BswM.h

<span id="page-69-3"></span>**[SWS\_BswM\_00120]**

BSWM\_E\_REQ\_MODE\_OUT\_OF\_RANGE.c

in the configured action list which is linked to this function.

<span id="page-69-2"></span>**[SWS\_BswM\_00119] Definition of API function BswM\_Deinit**

<span id="page-70-0"></span>**8.3.9 BswM\_EcuM\_CurrentState**

d

c

*Upstream requirements:* [SRS\\_ModeMgm\\_09228](#page-22-1)

*Syntax* void BswM\_EcuM\_CurrentState (

*Service Name* BswM\_EcuM\_CurrentState

*Service ID [hex]* 0x28

*Parameters (inout)* None *Parameters (out)* None *Return value* None

<span id="page-70-2"></span>**[SWS\_BswM\_00084]**

BSWM\_E\_UNINIT.c

<span id="page-70-1"></span>**[SWS\_BswM\_00103]**

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* BswM\_EcuM.h

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-21-7)

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-20-7)

BSWM\_E\_REQ\_MODE\_OUT\_OF\_RANGE.c

)

<span id="page-70-3"></span>**[SWS\_BswM\_91003] Definition of API function BswM\_EcuM\_CurrentState**

EcuM\_StateType CurrentState

*Parameters (in)* CurrentState The requested ECU Operation Mode

*Description* Function called EcuM to indicate the current ECU Operation Mode.

dIf the [BswMDevErrorDetect](#page-209-0) switch is enabled, the routine shall check if the BSW Mode Manager is initialized. In case of an error, the BswM shall ignore the mode request and report the error to the Default Error Tracer with the error code

dIf the [BswMDevErrorDetect](#page-209-0) switch is enabled, the parameter CurrentState shall be checked for being in the allowed range. In case of an error, the BswM shall ignore the mode request and report the error to the Default Error Tracer with the value

71 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

<span id="page-71-0"></span>**8.3.10 BswM\_EcuM\_CurrentWakeup**

d

c

*Upstream requirements:* [SRS\\_ModeMgm\\_09228](#page-22-1)

*Service Name* BswM\_EcuM\_CurrentWakeup

)

*Service ID [hex]* 0x10

*Parameters (inout)* None *Parameters (out)* None *Return value* None

<span id="page-71-2"></span>**[SWS\_BswM\_00132]**

BSWM\_E\_UNINIT.c

<span id="page-71-1"></span>**[SWS\_BswM\_00133]**

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* BswM\_EcuM.h

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-21-7)

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-20-7)

BSWM\_E\_REQ\_MODE\_OUT\_OF\_RANGE.c

*Syntax* void BswM\_EcuM\_CurrentWakeup (

<span id="page-71-3"></span>**[SWS\_BswM\_00131] Definition of API function BswM\_EcuM\_CurrentWakeup**

state The new state of the wakeup source(s)

dIf the [BswMDevErrorDetect](#page-209-0) switch is enabled, the routine shall check if the BSW Mode Manager is initialized. In case of an error, the BswM shall ignore the mode request and report the error to the Default Error Tracer with the error code

dIf the [BswMDevErrorDetect](#page-209-0) switch is enabled, the parameter state shall be checked for being in the allowed range. In case of an error, the BswM shall ignore the mode request and report the error to the Default Error Tracer with the value

72 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

EcuM\_WakeupSourceType source, EcuM\_WakeupStatusType state

*Parameters (in)* source Wakeup source(s) that changed state.

*Description* Function called by EcuM to indicate the current state of a wakeup source.

<span id="page-72-0"></span>**8.3.11 BswM\_EcuM\_RequestedState**

d

c

*Upstream requirements:* [SRS\\_ModeMgm\\_09228](#page-22-1)

*Service Name* BswM\_EcuM\_RequestedState

)

*Service ID [hex]* 0x29

*Parameters (inout)* None *Parameters (out)* None *Return value* None

<span id="page-72-3"></span>**[SWS\_BswM\_00227]**

BSWM\_E\_UNINIT.c

<span id="page-72-1"></span>**[SWS\_BswM\_00228]**

<span id="page-72-2"></span>**[SWS\_BswM\_00229]**

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* BswM\_EcuM.h

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-21-7)

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-20-7)

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-20-7)

BSWM\_E\_REQ\_MODE\_OUT\_OF\_RANGE.c

BSWM\_E\_REQ\_MODE\_OUT\_OF\_RANGE.c

*Syntax* void BswM\_EcuM\_RequestedState (

EcuM\_StateType State,

*Parameters (in)* State The requested state by EcuM

EcuM\_RunStatusType CurrentState

*Description* Function called by EcuM notify about current Status of the Run Request Protocol.

<span id="page-72-4"></span>**[SWS\_BswM\_91004] Definition of API function BswM\_EcuM\_RequestedState**

CurrentState Result of the Run Request Protocol

dIf the [BswMDevErrorDetect](#page-209-0) switch is enabled, the routine shall check if the BSW Mode Manager is initialized. In case of an error, the BswM shall ignore the mode request and report the error to the Default Error Tracer with the error code

dIf the [BswMDevErrorDetect](#page-209-0) switch is enabled, the parameter State shall be checked for being in the allowed range. In case of an error, the BswM shall ignore the mode request and report the error to the Default Error Tracer with the value

dIf the [BswMDevErrorDetect](#page-209-0) switch is enabled, the parameter CurrentStatus shall be checked for being in the allowed range. In case of an error, the BswM shall ignore the mode request and report the error to the Default Error Tracer with the value

73 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

<span id="page-73-0"></span>**8.3.12 BswM\_EthIf\_PortGroupLinkStateChg**

*Upstream requirements:* [SRS\\_ModeMgm\\_09228](#page-22-1)

*Service Name* BswM\_EthIf\_PortGroupLinkStateChg

)

*Service ID [hex]* 0x26

*Parameters (inout)* None *Parameters (out)* None *Return value* None

<span id="page-73-2"></span>**[SWS\_BswM\_00267]**

<span id="page-73-1"></span>**[SWS\_BswM\_00268]**

*Available via* BswM\_EthIf.h

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-21-7)

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-20-7)

Default Error Tracer with the error code BSWM\_E\_UNINIT.c

Tracer with the value BSWM\_E\_REQ\_MODE\_OUT\_OF\_RANGE.c

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* void BswM\_EthIf\_PortGroupLinkStateChg (

**Chg**

d

c

<span id="page-73-3"></span>**[SWS\_BswM\_91001] Definition of API function BswM\_EthIf\_PortGroupLinkState**

<span id="page-73-4"></span>EthIf\_SwitchPortGroupIdxType PortGroupIdx, EthTrcv\_LinkStateType PortGroupState

*Parameters (in)* PortGroupIdx The port group index in the context of the Ethernet Interface

*Description* Function called by EthIf to indicate the link state change of a certain Ethernet switch port group.

dIf the [BswMDevErrorDetect](#page-209-0) switch is enabled, the [BswM\\_EthIf\\_PortGrou](#page-73-4)[pLinkStateChg](#page-73-4) routine shall check if the BSW Mode Manager is initialized. In case the BswM is not initialized, the BswM shall ignore the mode request and report to the

dIf the [BswMDevErrorDetect](#page-209-0) switch is enabled, the [BswM\\_EthIf\\_PortGrou](#page-73-4)[pLinkStateChg](#page-73-4) parameters shall be checked for being in the allowed range. In case of an error, the BswM shall ignore the mode request and report to the Default Error

74 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

PortGroupState The state of the port group. State is derived from the physical link

Port group has link up.

of the Ethernet Transceiver: ETHTRCV\_LINK\_STATE\_DOWN == Port group has link down. ETHTRCV\_LINK\_STATE\_ACTIVE ==

<span id="page-74-0"></span>**8.3.13 BswM\_EthSM\_CurrentState**

d

c

*Upstream requirements:* [SRS\\_ModeMgm\\_09228](#page-22-1)

*Syntax* void BswM\_EthSM\_CurrentState (

*Description* Function called by EthSM to indicate its current state.

*Service Name* BswM\_EthSM\_CurrentState

)

*Service ID [hex]* 0x0d

*Parameters (inout)* None *Parameters (out)* None *Return value* None

<span id="page-74-2"></span>**[SWS\_BswM\_00081]**

BSWM\_E\_UNINIT.c

<span id="page-74-1"></span>**[SWS\_BswM\_00097]**

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* BswM\_EthSM.h

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-21-7)

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-20-7)

BSWM\_E\_REQ\_MODE\_OUT\_OF\_RANGE.c

<span id="page-74-3"></span>**[SWS\_BswM\_00050] Definition of API function BswM\_EthSM\_CurrentState**

EthSM\_NetworkModeStateType CurrentState

*Parameters (in)* Network The Ethernet channel that the indicated state corresponds to.

dIf the [BswMDevErrorDetect](#page-209-0) switch is enabled, the routine shall check if the BSW Mode Manager is initialized. In case of an error, the BswM shall ignore the state indication and report the error to the Default Error Tracer with the error code

dIf the [BswMDevErrorDetect](#page-209-0) switch is enabled, the parameter CurrentState shall be checked for being in the allowed range. In case of an error, the BswM shall ignore the state indication and report the error to the Default Error Tracer with the value

75 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

CurrentState The current state of the Ethernet channel.

NetworkHandleType Network,

<span id="page-75-0"></span>**8.3.14 BswM\_FrSM\_CurrentState**

d

c

*Upstream requirements:* [SRS\\_ModeMgm\\_09228](#page-22-1)

*Syntax* void BswM\_FrSM\_CurrentState (

*Description* Function called by FrSM to indicate its current state.

*Service Name* BswM\_FrSM\_CurrentState

)

*Service ID [hex]* 0x0c

*Parameters (inout)* None *Parameters (out)* None *Return value* None

<span id="page-75-2"></span>**[SWS\_BswM\_00082]**

BSWM\_E\_UNINIT.c

<span id="page-75-1"></span>**[SWS\_BswM\_00099]**

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* BswM\_FrSM.h

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-21-7)

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-20-7)

BSWM\_E\_REQ\_MODE\_OUT\_OF\_RANGE.c

<span id="page-75-3"></span>**[SWS\_BswM\_00051] Definition of API function BswM\_FrSM\_CurrentState**

*Parameters (in)* Network The FlexRay cluster that the indicated state corresponds to.

CurrentState The corrent state of the FlexRay cluster.

dIf the [BswMDevErrorDetect](#page-209-0) switch is enabled, the routine shall check if the BSW Mode Manager is initialized. In case of an error, the BswM shall ignore the state indication and report the error to the Default Error Tracer with the error code

dIf the [BswMDevErrorDetect](#page-209-0) switch is enabled, the parameter CurrentState shall be checked for being in the allowed range. In case of an error, the BswM shall ignore the state indication and report the error to the Default Error Tracer with the value

76 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

NetworkHandleType Network, FrSM\_BswM\_StateType CurrentState

<span id="page-76-0"></span>**8.3.15 BswM\_GetVersionInfo**

*Service Name* BswM\_GetVersionInfo

*Service ID [hex]* 0x01

*Return value* None

*Available via* BswM.h

*Service Name* BswM\_Init

*Sync/Async* Synchronous

*Service ID [hex]* 0x00

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* BswM.h

*Syntax* void BswM\_Init (

*Reentrancy* Conditionally Reentrant

)

*Description* Initializes the BSW Mode Manager.

<span id="page-76-1"></span>**8.3.16 BswM\_Init**

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Syntax* void BswM\_GetVersionInfo (

*Description* Returns the version information of this module.

<span id="page-76-3"></span>**[SWS\_BswM\_00002] Definition of API function BswM\_Init**

)

d

c

d

c

<span id="page-76-2"></span>**[SWS\_BswM\_00003] Definition of API function BswM\_GetVersionInfo**

Std\_VersionInfoType\* VersionInfo

*Parameters (out)* VersionInfo Pointer to where to store the version information of the module.

*Upstream requirements:* [SRS\\_BSW\\_00344,](#page-20-10) [SRS\\_BSW\\_00404,](#page-20-6) [SRS\\_BSW\\_00405,](#page-20-11) [SRS\\_BSW\\_-](#page-20-1) [00101,](#page-20-1) [SRS\\_BSW\\_00358,](#page-20-12) [SRS\\_BSW\\_00414](#page-21-9)

77 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

<span id="page-76-4"></span>[const BswM\\_ConfigType](#page-61-4) \* ConfigPtr

*Parameters (in)* ConfigPtr Pointer to post-build configuration data

*Upstream requirements:* [SRS\\_BSW\\_00407,](#page-21-8) [SRS\\_BSW\\_00003](#page-20-9)

The Reentrancy for the [BswM\\_Init](#page-76-4) API is set to "Conditionally reentrant" for support of implementations where the BswM is instantiated in multiple partitions (e.g. in single

dThis routine initializes the BSW Mode Manager. After execution of this routine the

dThis routine shall initialize all module global variables of the BSW Mode Manager.c

dBswM\_Init shall only require the OS and the SchM to be initialized before it can be

dIf the [BswMDevErrorDetect](#page-209-0) switch is enabled, the contents of the given configuration set shall be checked for being within the allowed boundaries. If an error is detected the initialization of the BSW Mode Manager shall not be executed and the error shall be reported to the Default Error Tracer with the value BSWM\_E\_PARAM\_CONFIG.c

<span id="page-77-5"></span>**[SWS\_BswM\_00165] Definition of API function BswM\_J1939DcmBroadcastSta-**

<span id="page-77-6"></span>5

78 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

core systems using multiple BSW partitions OR in multi-core systems.

BSW Mode Manager is ready to arbitrate incoming mode requests.c

<span id="page-77-1"></span>**[SWS\_BswM\_00043]**

<span id="page-77-2"></span>**[SWS\_BswM\_00044]**

<span id="page-77-4"></span>**[SWS\_BswM\_00118]**

<span id="page-77-3"></span>**[SWS\_BswM\_00045]**

called.c

**tus**

d

*Upstream requirements:* [SRS\\_BSW\\_00101](#page-20-1)

*Upstream requirements:* [SRS\\_BSW\\_00101](#page-20-1)

*Upstream requirements:* [SRS\\_BSW\\_00467](#page-21-10)

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-20-7)

<span id="page-77-0"></span>**8.3.17 BswM\_J1939DcmBroadcastStatus**

*Upstream requirements:* [SRS\\_ModeMgm\\_09228](#page-22-1)

*Service Name* BswM\_J1939DcmBroadcastStatus

)

*Service ID [hex]* 0x1b

*Sync/Async* Synchronous

*Syntax* void BswM\_J1939DcmBroadcastStatus (

uint16 NetworkMask

position within this mask corresponds to the ComMChannel.Com MChannelId for the communication channel (so ComMChannelID 0 is represented by bit 0). The meaning for each bit is: 1: Network enabled, 0: Network disabled. Note: only the first 16 communication channel IDs can be supported by this API.

4

*Description* This API tells the BswM the desired communication status of the available networks. The status will typically be activated via COM I-PDU group switches.

dThe [BswM\\_J1939DcmBroadcastStatus](#page-77-6) parameter NetworkMask is a bitmask where the bit position corresponds to the ComMChannel.ComMChannelId which is referenced by the [BswMJ1939DcmBroadcastStatus](#page-133-2).[BswMJ1939DcmChannelRef](#page-133-3) parameter. For rule processing, the BswM shall use the value in NetworkMask of the bit (0 or 1) which lies in the position configured by the referenced ComMChannel.

<span id="page-78-2"></span>**[SWS\_BswM\_00194] Definition of API function BswM\_J1939Nm\_StateChange**

Network Identification of the J1939 channel Node Identification of the J1939 node

NmState Current (new) state of the J1939 node 5

79 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

*Parameters (in)* NetworkMask Mask containing one bit for each available network. The bit

*Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None *Return value* None

<span id="page-78-3"></span>**[SWS\_BswM\_00249]**

ComMChannelId.c

**Notification**

*Parameters (in)*

d

c

*Available via* BswM\_J1939Dcm.h

*Upstream requirements:* [SRS\\_ModeMgm\\_09228](#page-22-1)

<span id="page-78-0"></span>**8.3.18 BswM\_J1939Nm\_StateChangeNotification**

*Upstream requirements:* [SRS\\_ModeMgm\\_09228](#page-22-1)

)

*Service ID [hex]* 0x18

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* BswM\_J1939Nm\_StateChangeNotification

*Syntax* void BswM\_J1939Nm\_StateChangeNotification (

Nm\_StateType NmState

uint8 Node,

<span id="page-78-1"></span>NetworkHandleType Network,

4

<span id="page-79-2"></span>**[SWS\_BswM\_00058] Definition of API function BswM\_LinSM\_CurrentSchedule**

*Description* Notification of current J1939Nm state after state changes.

*Parameters (inout)* None *Parameters (out)* None *Return value* None

c

d

c

*Available via* BswM\_J1939Nm.h

<span id="page-79-0"></span>**8.3.19 BswM\_LinSM\_CurrentSchedule**

*Upstream requirements:* [SRS\\_ModeMgm\\_09228](#page-22-1)

*Service Name* BswM\_LinSM\_CurrentSchedule

)

channel.

*Service ID [hex]* 0x0a

*Parameters (inout)* None *Parameters (out)* None *Return value* None

<span id="page-79-1"></span>**[SWS\_BswM\_00086]**

BSWM\_E\_UNINIT.c

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* BswM\_LinSM.h

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-21-7)

*Syntax* void BswM\_LinSM\_CurrentSchedule (

NetworkHandleType Network,

LinIf\_SchHandleType CurrentSchedule

*Parameters (in)* Network The LIN channel that the schedule table switch have occurred on.

*Description* Function called by LinSM to indicate the currently active schedule table for a specific LIN

dIf the [BswMDevErrorDetect](#page-209-0) switch is enabled, the routine shall check if the BSW Mode Manager is initialized. In case of an error the BswM shall ignore the schedule indication and report the error to the Default Error Tracer with the error code

80 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

CurrentSchedule The currently active schedule table of the LIN channel.

<span id="page-80-0"></span>**8.3.20 BswM\_LinSM\_CurrentState**

d

c

*Upstream requirements:* [SRS\\_ModeMgm\\_09228](#page-22-1)

*Syntax* void BswM\_LinSM\_CurrentState (

*Description* Function called by LinSM to indicate its current state.

*Service Name* BswM\_LinSM\_CurrentState

)

*Service ID [hex]* 0x09

*Parameters (inout)* None *Parameters (out)* None *Return value* None

<span id="page-80-2"></span>**[SWS\_BswM\_00083]**

BSWM\_E\_UNINIT.c

<span id="page-80-1"></span>**[SWS\_BswM\_00101]**

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* BswM\_LinSM.h

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-21-7)

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-20-7)

BSWM\_E\_REQ\_MODE\_OUT\_OF\_RANGE.c

<span id="page-80-3"></span>**[SWS\_BswM\_00052] Definition of API function BswM\_LinSM\_CurrentState**

*Parameters (in)* Network The LIN channel that the indicated state corresponds to.

CurrentState The current state of the LIN channel.

dIf the [BswMDevErrorDetect](#page-209-0) switch is enabled, the routine shall check if the BSW Mode Manager is initialized. In case of an error, the BswM shall ignore the state indication and report the error to the Default Error Tracer with the error code

dIf the [BswMDevErrorDetect](#page-209-0) switch is enabled, the parameter CurrentState shall be checked for being in the allowed range. In case of an error, the BswM shall ignore the state indication and report the error to the Default Error Tracer with the value

81 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

NetworkHandleType Network, LinSM\_ModeType CurrentState

<span id="page-81-0"></span>**8.3.21 BswM\_LinTp\_RequestMode**

d

c

*Upstream requirements:* [SRS\\_ModeMgm\\_09228](#page-22-1)

*Syntax* void BswM\_LinTp\_RequestMode (

*Service Name* BswM\_LinTp\_RequestMode

)

*Service ID [hex]* 0x0b

*Parameters (inout)* None *Parameters (out)* None *Return value* None

<span id="page-81-2"></span>**[SWS\_BswM\_00112]**

BSWM\_E\_UNINIT.c

<span id="page-81-1"></span>**[SWS\_BswM\_00113]**

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* BswM\_LinTp.h

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-21-7)

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-20-7)

value BSWM\_E\_REQ\_MODE\_OUT\_OF\_RANGE.c

<span id="page-81-3"></span>**[SWS\_BswM\_00156] Definition of API function BswM\_LinTp\_RequestMode**

*Parameters (in)* Network The LIN channel that the LinTp mode request relates to. LinTpRequestedMode The requested LIN TP mode.

*Description* Function called by LinTP to request a mode for the corresponding LIN channel. The LinTp\_ Mode correlates to the LIN schedule table that should be used.

dIf the [BswMDevErrorDetect](#page-209-0) switch is enabled, the routine shall check if the BSW Mode Manager is initialized. In case of an error, the BswM shall ignore the mode request and report the error to the Default Error Tracer with the error code

dIf the [BswMDevErrorDetect](#page-209-0) switch is enabled, the parameter LinTpRequested-Mode shall be checked for being in the allowed range. In case of an error the BswM shall ignore the mode request and report the error, to the Default Error Tracer with the

82 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

NetworkHandleType Network, LinTp\_Mode LinTpRequestedMode

<span id="page-82-0"></span>**8.3.22 BswM\_Nm\_CarWakeUpIndication**

*Upstream requirements:* [SRS\\_ModeMgm\\_09228](#page-22-1)

*Service Name* BswM\_Nm\_CarWakeUpIndication

)

*Service ID [hex]* 0x24

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* BswM\_Nm.h

*Syntax* void BswM\_Nm\_CarWakeUpIndication (

*Description* Function called by Nm to indicate a CarWakeup.

<span id="page-82-1"></span>**8.3.23 BswM\_Nm\_StateChangeNotification**

*Upstream requirements:* [SRS\\_ModeMgm\\_09228](#page-22-1)

*Service Name* BswM\_Nm\_StateChangeNotification

)

*Service ID [hex]* 0x27

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* void BswM\_Nm\_StateChangeNotification (

*Description* Notification of current Nm state after state changes.

NetworkHandleType Network, Nm\_StateType currentState

*Parameters (in)* Network Identification of the Nm-channel

<span id="page-82-2"></span>NetworkHandleType Network

*Parameters (in)* Network Identification of the Nm-Channel

d

c

**tion**

d

<span id="page-82-3"></span>**[SWS\_BswM\_00235] Definition of API function BswM\_Nm\_CarWakeUpIndication**

<span id="page-82-4"></span>**[SWS\_BswM\_91002] Definition of API function BswM\_Nm\_StateChangeNotifica-**

currentState Current (new) state of the Nm-channel

5

83 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

4

<span id="page-83-3"></span>**[SWS\_BswM\_00104] Definition of API function BswM\_NvM\_CurrentBlockMode**

NvM\_RequestResultType CurrentBlockMode

*Parameters (in)* Block The Block that the new NvM Mode corresponds to.

*Description* Function called by NvM to indicate the current block mode of an NvM block.

CurrentBlockMode The current block mode of the NvM block.

dIf the [BswMDevErrorDetect](#page-209-0) switch is enabled, the routine shall check if the BSW Mode Manager is initialized. In case of an error, the BswM shall ignore the block mode indication and report the error to the Default Error Tracer with the error code

dIf the [BswMDevErrorDetect](#page-209-0) switch is enabled, the parameter CurrentBlockMode shall be checked for being in the allowed range. In case of an error, the BswM shall ignore the block mode indication and report the error to the Default Error Tracer with

84 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

*Available via* BswM\_Nm.h

<span id="page-83-0"></span>**8.3.24 BswM\_NvM\_CurrentBlockMode**

*Upstream requirements:* [SRS\\_ModeMgm\\_09228](#page-22-1)

*Service Name* BswM\_NvM\_CurrentBlockMode

)

*Service ID [hex]* 0x16

*Parameters (inout)* None *Parameters (out)* None *Return value* None

<span id="page-83-2"></span>**[SWS\_BswM\_00109]**

BSWM\_E\_UNINIT.c

<span id="page-83-1"></span>**[SWS\_BswM\_00110]**

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* BswM\_NvM.h

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-21-7)

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-20-7)

the value BSWM\_E\_REQ\_MODE\_OUT\_OF\_RANGE.c

*Syntax* void BswM\_NvM\_CurrentBlockMode (

NvM\_BlockIdType Block,

c

d

c

<span id="page-84-0"></span>**8.3.25 BswM\_NvM\_CurrentJobMode**

d

c

*Upstream requirements:* [SRS\\_ModeMgm\\_09228](#page-22-1)

*Service Name* BswM\_NvM\_CurrentJobMode

)

*Service ID [hex]* 0x17

*Parameters (inout)* None *Parameters (out)* None *Return value* None

<span id="page-84-2"></span>**[SWS\_BswM\_00153]**

BSWM\_E\_UNINIT.c

<span id="page-84-1"></span>**[SWS\_BswM\_00154]**

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* BswM\_NvM.h

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-21-7)

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-20-7)

value BSWM\_E\_REQ\_MODE\_OUT\_OF\_RANGE.c

*Syntax* void BswM\_NvM\_CurrentJobMode (

<span id="page-84-3"></span>**[SWS\_BswM\_00152] Definition of API function BswM\_NvM\_CurrentJobMode**

NvM\_MultiBlockRequestType MultiBlockRequest,

NvM\_RequestResultType CurrentJobMode

*Parameters (in)* MultiBlockRequest Indicates which multi block service this callback refers to.

*Description* Function called by NvM to inform the BswM about the current state of a multi block job.

dIf the [BswMDevErrorDetect](#page-209-0) switch is enabled, the routine shall check if the BSW Mode Manager is initialized. In case of an error, the BswM shall ignore the job mode indication and report the error to the Default Error Tracer with the error code

dIf the [BswMDevErrorDetect](#page-209-0) switch is enabled, the parameter MultiBlockRequest shall be checked for being in the allowed range. In case of an error, the BswM shall ignore the job mode indication and report the error to the Default Error Tracer with the

85 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

BlockRequest

CurrentJobMode Current state of the multi block job indicated by parameter Multi

<span id="page-85-0"></span>**8.3.26 BswM\_RequestMode**

*Service Name* BswM\_RequestMode

*Service ID [hex]* 0x02

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* BswM.h

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-21-7)

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-20-7)

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-20-7)

BSWM\_E\_REQ\_MODE\_OUT\_OF\_RANGE.c

BSWM\_E\_REQ\_USER\_OUT\_OF\_RANGE.c

<span id="page-85-3"></span>**[SWS\_BswM\_00077]**

BSWM\_E\_UNINIT.c

<span id="page-85-1"></span>**[SWS\_BswM\_00089]**

<span id="page-85-2"></span>**[SWS\_BswM\_00090]**

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* void BswM\_RequestMode (

)

d

c

<span id="page-85-4"></span>**[SWS\_BswM\_00046] Definition of API function BswM\_RequestMode**

<span id="page-85-5"></span>[BswM\\_UserType](#page-62-5) requesting\_user, [BswM\\_ModeType](#page-62-6) requested\_mode

requested\_mode The requested mode.

that does not have a specific mode request interface.

*Description* Generic function call to request modes. This function shall only be used by other BSW modules

dIf the [BswMDevErrorDetect](#page-209-0) switch is enabled, the routine shall check if the BSW Mode Manager is initialized. In case of an error, the BswM shall ignore the mode request and report the error to the Default Error Tracer with the error code

dIf the [BswMDevErrorDetect](#page-209-0) switch is enabled, the parameter requested\_mode shall be checked for being in the allowed range. In case of an error, the BswM shall ignore the mode request and report the error to the Default Error Tracer with the value

dIf the [BswMDevErrorDetect](#page-209-0) switch is enabled, the parameter requesting\_user shall be checked for being in the allowed range. In case of an error, the BswM shall ignore the mode request and report the error to the Default Error Tracer with the value

86 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

*Upstream requirements:* [SRS\\_ModeMgm\\_09179,](#page-21-2) [SRS\\_ModeMgm\\_09228](#page-22-1)

*Parameters (in)* requesting\_user The user that requests the mode

<span id="page-86-0"></span>**8.3.27 BswM\_Sd\_ClientServiceCurrentState**

*Upstream requirements:* [SRS\\_ModeMgm\\_09228](#page-22-1)

*Service Name* BswM\_Sd\_ClientServiceCurrentState

)

down).

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-21-7)

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-20-7)

BSWM\_E\_REQ\_MODE\_OUT\_OF\_RANGE.c

*Service ID [hex]* 0x1f

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* BswM\_Sd.h

<span id="page-86-2"></span>**[SWS\_BswM\_00205]**

BSWM\_E\_UNINIT.c

<span id="page-86-1"></span>**[SWS\_BswM\_00206]**

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* void BswM\_Sd\_ClientServiceCurrentState (

uint16 SdClientServiceHandleId,

*Parameters (in)* SdClientServiceHandleId HandleId to identify the ClientService

**State**

d

c

<span id="page-86-3"></span>**[SWS\_BswM\_00204] Definition of API function BswM\_Sd\_ClientServiceCurrent**

Sd\_ClientServiceCurrentStateType CurrentClientState

CurrentClientState Current state of the ClientService

*Description* Function called by Service Discovery to indicate current state of the Client Service (available/

dIf the [BswMDevErrorDetect](#page-209-0) switch is enabled, the routine shall check if the BSW Mode Manager is initialized. In case of an error, the BswM shall ignore the mode request and report the error to the Default Error Tracer with the error code

dIf the [BswMDevErrorDetect](#page-209-0) switch is enabled, the parameter CurrentClientState shall be checked for being in the allowed range. In case of an error the BswM shall ignore the mode request and report the error, to the Default Error Tracer with the value

87 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

<span id="page-87-0"></span>**8.3.28 BswM\_Sd\_ConsumedEventGroupCurrentState**

*Upstream requirements:* [SRS\\_ModeMgm\\_09228](#page-22-1)

)

HandleId

State

*Service Name* BswM\_Sd\_ConsumedEventGroupCurrentState

*Syntax* void BswM\_Sd\_ConsumedEventGroupCurrentState (

SdConsumedEventGroup

ConsumedEventGroup

(available/down).

**GroupCurrentState**

*Service ID [hex]* 0x21

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* BswM\_Sd.h

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-21-7)

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-20-7)

with the value BSWM\_E\_REQ\_MODE\_OUT\_OF\_RANGE.c

<span id="page-87-2"></span>**[SWS\_BswM\_00208]**

BSWM\_E\_UNINIT.c

<span id="page-87-1"></span>**[SWS\_BswM\_00209]**

*Sync/Async* Synchronous *Reentrancy* Reentrant

d

c

<span id="page-87-3"></span>**[SWS\_BswM\_00207] Definition of API function BswM\_Sd\_ConsumedEvent**

Sd\_ConsumedEventGroupCurrentStateType ConsumedEventGroupState

Status of the Consumed Eventgroup

uint16 SdConsumedEventGroupHandleId,

*Parameters (in)* HandleId to identify the Consumed Eventgroup

*Description* Function called by Service Discovery to indicate current status of the Consumed Eventgroup

dIf the [BswMDevErrorDetect](#page-209-0) switch is enabled, the routine shall check if the BSW Mode Manager is initialized. In case of an error, the BswM shall ignore the mode request and report the error to the Default Error Tracer with the error code

dIf the [BswMDevErrorDetect](#page-209-0) switch is enabled, the parameter ConsumedEvent-GroupState shall be checked for being in the allowed range. In case of an error the BswM shall ignore the mode request and report the error, to the Default Error Tracer

88 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

<span id="page-88-0"></span>**8.3.29 BswM\_Sd\_EventHandlerCurrentState**

*Upstream requirements:* [SRS\\_ModeMgm\\_09228](#page-22-1)

*Service Name* BswM\_Sd\_EventHandlerCurrentState

released).

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-21-7)

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-20-7)

BSWM\_E\_REQ\_MODE\_OUT\_OF\_RANGE.c

)

*Service ID [hex]* 0x20

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* BswM\_Sd.h

<span id="page-88-2"></span>**[SWS\_BswM\_00211]**

BSWM\_E\_UNINIT.c

<span id="page-88-1"></span>**[SWS\_BswM\_00212]**

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* void BswM\_Sd\_EventHandlerCurrentState (

uint16 SdEventHandlerHandleId,

EventHandlerStatus Status of the EventHandler

*Description* Function called by Service Discovery to indicate current status of the EventHandler (requested/

dIf the [BswMDevErrorDetect](#page-209-0) switch is enabled, the routine shall check if the BSW Mode Manager is initialized. In case of an error, the BswM shall ignore the mode request and report the error to the Default Error Tracer with the error code

dIf the [BswMDevErrorDetect](#page-209-0) switch is enabled, the parameter EventHandlerStatus shall be checked for being in the allowed range. In case of an error the BswM shall ignore the mode request and report the error, to the Default Error Tracer with the value

89 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

*Parameters (in)* SdEventHandlerHandleId HandleId to identify the EventHandler

**State**

d

c

<span id="page-88-3"></span>**[SWS\_BswM\_00210] Definition of API function BswM\_Sd\_EventHandlerCurrent**

Sd\_EventHandlerCurrentStateType EventHandlerStatus

<span id="page-89-0"></span>**8.3.30 BswM\_SoAd\_SoConModeChg**

*Upstream requirements:* [SRS\\_ModeMgm\\_09228](#page-22-1)

*Service Name* BswM\_SoAd\_SoConModeChg

)

*Service ID [hex]* 0x2a

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous

*Available via* BswM\_SoAd.h

<span id="page-89-1"></span>**8.4 Call-back notifications**

<span id="page-89-2"></span>**8.5 Scheduled functions**

There are no call-back notifications in the BswM.

*Syntax* void BswM\_SoAd\_SoConModeChg (

SoAd\_SoConIdType SoConId, SoAd\_SoConModeType State

*Reentrancy* Reentrant for different SoConIds. Non reentrant for the same SoConId.

*Description* Function called by SoAd to notify state changes of a socket connection.

*Parameters (in)* SoConId The socket connection index.

d

c

<span id="page-89-3"></span>**[SWS\_BswM\_91005] Definition of API function BswM\_SoAd\_SoConModeChg**

State The state of the SoAd socket connection.

These functions are directly called by Basic Software Scheduler. The following functions shall have no return value and no parameter. All functions shall be non-reentrant.

90 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

<span id="page-90-4"></span>**[SWS\_BswM\_00053] Definition of scheduled function BswM\_MainFunction**

dThe [BswM\\_MainFunction](#page-90-6) shall perform evaluation of all rules that uses at least one mode request with configuration parameter [BswMRequestProcessing](#page-117-0) set to

This chapter defines all interfaces that are required to fulfill the core functionality of the

<span id="page-90-3"></span>**[SWS\_BswM\_00007] Definition of mandatory interfaces required by module Bsw**

91 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

In this chapter all external interfaces required from other modules are listed.

<span id="page-90-0"></span>**8.5.1 BswM\_MainFunction**

d

c

*Upstream requirements:* [SRS\\_BSW\\_00425](#page-21-11)

*Syntax* void BswM\_MainFunction ( void )

*Upstream requirements:* [SRS\\_ModeMgm\\_09180](#page-22-0)

*Description* Main function of the BswM

*Available via* SchM\_BswM.h

BSWM\_DEFERRED as input.c

<span id="page-90-1"></span>**8.6 Expected Interfaces**

<span id="page-90-2"></span>**8.6.1 Mandatory Interfaces**

There are no mandatory interfaces.

*Upstream requirements:* [SRS\\_BSW\\_00384](#page-20-13)

*API Function Header File Description*

module.

**M**

d

c

<span id="page-90-6"></span>*Service Name* BswM\_MainFunction

*Service ID [hex]* 0x03

<span id="page-90-5"></span>**[SWS\_BswM\_00075]**

I-PDUs within the given I-PDU group.

I-PDUs within the given I-PDU group.

signal groups have to be (re-)initialized.

I-PDU, the call will have no effect.

Bus State Managers to get the current

IpduGroupStop().

Mode(...))

module

cyclic I-PDUs will be sent out cyclically after the call of Com\_IpduGroupStart(). If Initialize is true all I-PDUs of the I-PDU group shall be (re-)initialized before the I-PDU group is started. That is they shall behave like after a start-up of COM, for example the old\_value of the filter objects and shadow buffers of

cyclic I-PDUs will be stopped after the call of Com\_

transmission mode of the I-PDU referenced by Pdu Id to Mode. In case the transmission mode changes, the new mode shall immediately be effective (see SWS\_Com\_00239). In case the requested transmission mode was already active for this

ComM shall use the corresponding interfaces of the

Communication Mode of the network. (Call to Bus State Manager API: <Bus>SM \_GetCurrentCom

Communication Mode of the corresponding user.

Communication Mode of the corresponding user.

Communication Manager. After a call to ComM\_De Init() ComM should have status COMM\_UNINIT, and a new call to ComM\_Init needed to make sure Com M restart internal state machines to defailt values.

According to [\[SWS\\_BswM\\_00039\]](#page-38-5), the BswM can call any function in the AUTOSAR BSW. The following table contains a list of specific functions which may be useful in

<span id="page-91-1"></span>**[SWS\_BswM\_00008] Definition of optional interfaces requested by module Bsw**

Com\_DisableReceptionDM Com.h Disables the reception deadline monitoring for the

Com\_EnableReceptionDM Com.h Enables the reception deadline monitoring for the

Com\_IpduGroupStart Com.h Starts a preconfigured I-PDU group. For example,

Com\_IpduGroupStop Com.h Stops a preconfigured I-PDU group. For example,

Com\_SwitchIpduTxMode Com.h The service Com\_SwitchIpduTxMode sets the

ComM\_GetCurrentComMode ComM.h Function to query the current Communication Mode.

ComM\_GetInhibitionStatus ComM.h Returns the inhibition status of a ComM channel.

ComM\_GetStatus ComM.h Returns the initialization status of the AUTOSAR

ComM\_GetVersionInfo ComM.h This function returns the version information of this

5

92 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

ComM\_GetMaxComMode ComM.h Function to query the maximum allowed

ComM\_GetRequestedComMode ComM.h Function to query the currently requested

<span id="page-91-0"></span>**8.6.2 Optional Interfaces**

**M**

d

implementing BswM functionality.

*Upstream requirements:* [SRS\\_BSW\\_00384](#page-20-13)

*API Function Header File Description*

all channels)

Note:

changing from COMM\_NO\_COMMUNICATION to a higher Communication Mode. (See also ComM\_ LimitECUToNoComMode, same functionality but for

channels) for changing from COMM\_NO\_ COMMUNICATION to a higher Communication Mode. (See also ComM\_LimitChannelToNoCom Mode, same functionality but for a specific channels)

COMM\_FULL\_COMMUNICATION user requests.

The following modes are no vaild user requests, since they are used as internal modes:

• COMM\_SILENT\_COMMUNICATION (this mode is used for synchronization at shutdown) • COMM\_FULL\_COMMUNICATION\_WITH\_ WAKEUP\_REQUEST (this mode is used internally within the ComM channel statemachine to trigger the lower layers to request a wakeup on the network if the used hardware support such a feature. (e.g. Ethernet hardware which is

for the corresponding channel.

compatible with OA TC10).

• COMM\_NO\_COMMUNICATION • COMM\_FULL\_COMMUNICATION. The communication request could also be released due to a ComM communication inhibition

COMMUNICATION request Counter.

chapter 10.2.2)

Manager.

Switch.

The following modes are valid user requests:

action which is performed during idle time of the OS (e.g. if no Task/ISR is active). It can be used to implement energy savings. The real idle modes are hardware dependent and not standardized. The default idle mode on each core is IDLE\_NO\_HALT.

initializations to be called by the BSW Mode

a sleep mode, Reset or OFF depending on the

previously selected shutdown target.

Ports to ETH\_MODE\_ACTIVE

4

ComM\_LimitChannelToNoComMode ComM.h Changes the inhibition status for the channel for

ComM\_LimitECUToNoComMode ComM.h Changes the inhibition status for the ECU (=all

ComM\_ReadInhibitCounter ComM.h This function returns the amount of rejected

ComM\_RequestComMode ComM.h Requesting of a Communication Mode by a user.

ComM\_ResetInhibitCounter ComM.h This function resets the Inhibited COMM\_FULL\_

ComM\_SetECUGroupClassification ComM.h Changes the ECU Group Classification status (see

ControlIdle Os.h This API allows the caller to select the idle mode

EcuM\_GoDownHaltPoll EcuM.h Instructs the ECU State Manager module to go into

EcuM\_SetState EcuM.h Function called by BswM to notify about State

EthIf\_StartAllPorts EthIf.h Request to set all configured and affected EthSwt

5

93 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

Det\_ReportError Det.h Service to report development errors. EcuM\_AL\_DriverInitBswM\_<x> EcuM.h This callback shall provide BSW module

ComM\_PreventWakeUp ComM.h Changes the inhibition status COMM\_NO\_WAKEUP

*API Function Header File Description*

the port group.

ECU state changes. **Tags:** atp.Status=draft

offline or online.

indicate ECU state changes.

changed on one LIN network.

configured as CAN).

configured as CAN).

requested yet.

OnlyMode.

shall be forwarded to EthSwt by calling EthSwt\_Set SwitchPortMode for all EthSwtPorts referenced by

clusters of the ECU to a receive only mode.

offline (only Request for AC supported) or online.

purpose <Bus>Nm\_DisableCommunication shall be called in case NmBusType is not set to NM\_ BUSNM\_LOCALNM (e.g. CanNm\_Disable Communication function is called if channel is

purpose <Bus>Nm\_EnableCommunication shall be called in case NmBusType is not set to NM\_ BUSNM\_LOCALNM. (e.g. CanNm\_Enable Communication function is called if channel is

example, OfferService entries will be sent out after the call of Sd\_ServiceGroupStart() for all Server Servives of a SdServiceGroup, which are not

example, StopOfferService entries will be sent out after the call of Sd\_ServiceGroupStop() for all ServerServices of a SdServiceGroup, which are not

requested by another SdServiceGroup.

4

EthIf\_SwitchPortGroupRequestMode EthIf.h Request a mode for the EthIfSwtPortGroup. The call

FrSM\_AllSlots FrSM.h This API function can be used to leave the KeySlot

FrSM\_SetEcuPassive FrSM.h This API function can be used to set all FlexRay

Fw\_SetFirewallState (draft) Fw.h This function is invoked by the BswM to indicate

IdsM\_BswM\_StateChanged IdsM\_BswM.h This callback function is invoked by the BswM to

J1939Dcm\_SetState J1939Dcm.h Changes the communication state of J1939Dcm to

J1939Rm\_SetState J1939Rm.h Changes the communication state of J1939Rm to

LinSM\_ScheduleRequest LinSM.h The upper layer requests a schedule table to be

Nm\_DisableCommunication Nm.h Disables the NM PDU transmission ability. For that

Nm\_EnableCommunication Nm.h Enables the NM PDU transmission ability. For that

Sd\_ServiceGroupStart Sd.h Starts a preconfigured SdServiceGroup. For

Sd\_ServiceGroupStop Sd.h Stops a preconfigured SdServiceGroup. For

This chapter defines the AUTOSAR Interfaces of the Basic Software Mode Manager Service (BswM). The definitions in this section are interpreted to be in ARPackage

94 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

c

<span id="page-93-0"></span>**8.7 Service Interfaces**

<span id="page-93-1"></span>**8.7.1 Scope of this Chapter**

AUTOSAR/Services/BswM.

*API Function Header File Description*

<span id="page-94-5"></span>**[SWS\_BswM\_00200] Definition of Port modeNotificationPort\_{ArbName}\_{Mode**

*Interface-Ref* {ecuc(BswM/BswMConfig/BswMArbitration/BswMModeRequestPort/BswMModeRequestSource/

dIf the [BswMDevErrorDetect](#page-209-0) switch is enabled, BswM\_modeNotificationPort shall check if the BSW Mode Manager is initialized. In case of an error, the BswM shall ignore the notification and report the error to the Default Error Tracer with the error

<span id="page-94-4"></span>**[SWS\_BswM\_00201] Definition of Port modeRequestPort\_{ArbName}\_{Req**

*Interface-Ref* {ecuc(BswM/BswMConfig/BswMArbitration/BswMModeRequestPort.BswMModeRequest

95 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

*Variation* ArbName = {ecuc(BswM/BswMConfig/BswMArbitration.SHORT-NAME)}

Source.BswMSwcModeRequest.BswMSwcModeRequestVariableDataPrototypeRef)}.parent

ReqName = {ecuc(BswM/BswMConfig/BswMArbitration/BswMModeRequestPort.SHORT-NAME)}

RequestSource/BswMSwcModeNotification.SHORT-NAME)}

*Variation* ArbName = {ecuc(BswM/BswMConfig/BswMArbitration.SHORT-NAME)}

BswMSwcModeNotification.BswMSwcModeNotificationModeDeclarationGroupPrototype

ModeName = {ecuc(BswM/BswMConfig/BswMArbitration/BswMModeRequestPort/BswMMode

<span id="page-94-0"></span>**8.7.2 Ports**

d

c

d

c

<span id="page-94-1"></span>**8.7.2.1 BswM\_modeNotificationPort**

**Name} required by module BswM**

*Kind* RequiredPort

*Description* –

<span id="page-94-3"></span>**[SWS\_BswM\_00266]**

code BSWM\_E\_UNINITc

*Upstream requirements:* [SRS\\_ModeMgm\\_09180](#page-22-0)

Ref)}.parent

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-21-7)

<span id="page-94-2"></span>**8.7.2.2 BswM\_modeRequestPort**

**Name} required by module BswM**

*Kind* RequiredPort

*Description* –

*Upstream requirements:* [SRS\\_ModeMgm\\_09179](#page-21-2)

*Name* modeRequestPort\_{ArbName}\_{ReqName}

*Name* modeNotificationPort\_{ArbName}\_{ModeName}

<span id="page-95-2"></span>**[SWS\_BswM\_00202] Definition of Port modeSwitchPort\_{ModCon**

*Interface-Ref* {ecuc(BswM/BswMConfig/BswMModeControl/BswMSwitchPort.BswMModeSwitchInterfaceRef)}

*Variation* {ecuc(BswM/BswMConfig/BswMModeControl/BswMSwitchPort.BswMModeSwitchInterfaceRef} !=

<span id="page-95-3"></span>**[SWS\_BSWM\_91007] Definition of Port ClientServiceRequest\_{ArbName}\_{Port**

*Kind* RequiredPort *Interface* [ClientServiceRequest\\_{ArbName}\\_{PortName}](#page-99-5)

96 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

ModConName = {ecuc(BswM/BswMConfig/BswMModeControl.SHORT-NAME)}

SwitchName = {ecuc(BswM/BswMConfig/BswMModeControl/BswMSwitchPort.SHORT-NAME)}

<span id="page-95-0"></span>**8.7.2.3 BswM\_modeSwitchPort**

*Kind* ProvidedPort

*Description* –

*Variation* –

d

c

d

c

**Name}\_{SwitchName} provided by module BswM**

*Name* modeSwitchPort\_{ModConName}\_{SwitchName}

<span id="page-95-1"></span>**8.7.2.4 S/R Port BswM\_ClientServiceRequest**

*Upstream requirements:* [SRS\\_ModeMgm\\_09281](#page-23-1)

*Description* RPort as stated in SWS\_BswM\_00290

*Name* ClientServiceRequest\_{ArbName}\_{PortName} (draft)

**Tags:** atp.Status=draft

*Upstream requirements:* [SRS\\_ModeMgm\\_09182](#page-22-4)

NULL

**Name} required by module BswM** *Status:* DRAFT

<span id="page-96-0"></span>**8.7.2.5 S/R Port BswM\_ServerServiceRequest**

*Name* ServerServiceRequest\_{ArbName}\_{PortName}

**Name} required by module BswM**

*Variation* –

d

c

d

c

*Upstream requirements:* [SRS\\_ModeMgm\\_09281](#page-23-1)

*Description* RPort as stated in SWS\_BswM\_00310

*Upstream requirements:* [SRS\\_ModeMgm\\_09281](#page-23-1)

and Port *Variation* {RuleName} {SwcName\_PortName}

<span id="page-96-2"></span>**[SWS\_BSWM\_91011] Definition of Port ServerServiceRequest\_{ArbName}\_{Port**

*Kind* RequiredPort *Interface* [ServerServiceRequest\\_{ArbName}\\_{PortName}](#page-100-5)

<span id="page-96-3"></span>**[SWS\_BSWM\_91015] Definition of Port ClientServiceSubscriptionState\_{Rule**

*Description* Mode Switch Port indicating the subscription state to the client service offered by the given SWC

97 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

<span id="page-96-1"></span>**8.7.2.6 Mode Switch Port BswM\_ClientServiceSubscriptionState**

**Name}\_{SwcName\_PortName} provided by module BswM**

*Name* ClientServiceSubscriptionState\_{RuleName}\_{SwcName\_PortName} *Kind* ProvidedPort *Interface* [ClientServiceSubscriptionState](#page-98-5)

<span id="page-97-0"></span>**8.7.2.7 Mode Switch Port BswM\_ServerServiceSubscriptionState**

**Name}\_{SwcName\_PortName} provided by module BswM**

*Name* ServerServiceSubscriptionState\_{RuleName}\_{SwcName\_PortName} *Kind* ProvidedPort *Interface* [ServerServiceSubscriptionState](#page-99-6)

*Upstream requirements:* [SRS\\_ModeMgm\\_09281](#page-23-1)

and Port *Variation* {RuleName} {SwcName\_PortName}

*Upstream requirements:* [SRS\\_ModeMgm\\_09281](#page-23-1)

*Kind* ModeDeclarationGroup *Category* ALPHABETIC\_ORDER *Initial mode* [RELEASE\\_SERVICE](#page-97-5)

*On transition value* –

*Description* –

*Name* MDG\_ClientServiceSubscriptionState

*Modes* RELEASE\_SERVICE –

<span id="page-97-1"></span>**8.7.3 Mode Declaration Groups**

**SubscriptionState**

d

c

d

c

<span id="page-97-3"></span>**[SWS\_BSWM\_91012] Definition of Port ServerServiceSubscriptionState\_{Rule**

*Description* Mode Switch Port indicating the subscription state to the server service offered by the given SWC

<span id="page-97-2"></span>**8.7.3.1 ModeDeclarationGroup MDG\_ClientServiceSubscriptionState**

<span id="page-97-4"></span>**[SWS\_BSWM\_91018] Definition of ModeDeclarationGroup MDG\_ClientService**

<span id="page-97-6"></span><span id="page-97-5"></span>REQUEST\_SERVICE –

98 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

<span id="page-98-0"></span>**8.7.3.2 ModeDeclarationGroup MDG\_ServerServiceSubscriptionState**

**SubscriptionState**

d

c

**tionState**

d

c

*Upstream requirements:* [SRS\\_ModeMgm\\_09281](#page-23-1)

*Kind* ModeDeclarationGroup *Category* ALPHABETIC\_ORDER *Initial mode* [RELEASE\\_SERVICE](#page-98-6)

*On transition value* –

*Description* –

<span id="page-98-1"></span>**8.7.4 ModeSwitchInterfaces**

*IsService* true *Variation* –

*Upstream requirements:* [SRS\\_ModeMgm\\_09281](#page-23-1)

<span id="page-98-5"></span>*Name* ClientServiceSubscriptionState

*Comment* mode MDG\_ClientServiceSubscriptionState appMode

*Name* MDG\_ServerServiceSubscriptionState

*Modes* RELEASE\_SERVICE –

<span id="page-98-2"></span>**8.7.4.1 ModeSwitchInterface ClientServiceSubscriptionState**

<span id="page-98-4"></span>**[SWS\_BSWM\_91016] Definition of ModeSwitchInterface ClientServiceSubscrip-**

*ModeGroup* MDG\_ClientServiceSubscriptionState [MDG\\_ClientServiceSubscriptionState](#page-97-6)

99 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

<span id="page-98-3"></span>**[SWS\_BSWM\_91014] Definition of ModeDeclarationGroup MDG\_ServerService**

<span id="page-98-7"></span><span id="page-98-6"></span>REQUEST\_SERVICE –

<span id="page-99-0"></span>**8.7.4.2 ModeSwitchInterface ServerServiceSubscriptionState**

*Upstream requirements:* [SRS\\_ModeMgm\\_09281](#page-23-1)

<span id="page-99-6"></span>*Name* ServerServiceSubscriptionState

<span id="page-99-2"></span>**8.7.5.1 S/R interface ClientServiceRequest**

*Upstream requirements:* [SRS\\_ModeMgm\\_09281](#page-23-1)

*Variation* {ArbName}\_{PortName}

*Name* ClientServiceRequest\_{ArbName}\_{PortName} (draft) *Comment* Interface for requesting a Service / Subcription to an Event **Tags:** atp.Status=draft

<span id="page-99-5"></span>ClientServiceSetStateRequest

*Variation* –

*Type* [BswM\\_ClientModeRequestEnum](#page-100-6)

100 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

*IsService* true *Variation* –

<span id="page-99-1"></span>**8.7.5 S/R Interfaces**

**quest\_{ArbName}\_{PortName}** *Status:* DRAFT

*IsService* true

*Data Elements*

*Comment* mode MDG\_ServerServiceSubscriptionState appMode

**tionState**

d

c

d

c

<span id="page-99-4"></span>**[SWS\_BSWM\_91013] Definition of ModeSwitchInterface ServerServiceSubscrip-**

*ModeGroup* MDG\_ServerServiceSubscriptionState [MDG\\_ServerServiceSubscriptionState](#page-98-7)

<span id="page-99-3"></span>**[SWS\_BSWM\_91010] Definition of SenderReceiverInterface ClientServiceRe-**

<span id="page-100-0"></span>**8.7.5.2 S/R interface ServerServiceRequest**

*Upstream requirements:* [SRS\\_ModeMgm\\_09281](#page-23-1)

*Comment* Interface for offering a service

<span id="page-100-2"></span>**8.7.6.1 BswM\_ClientModeRequestEnum**

*Upstream requirements:* [SRS\\_ModeMgm\\_09281](#page-23-1)

*Name* BswM\_ClientModeRequestEnum (draft)

**Tags:** atp.Status=draft

*Variation* {ArbName}\_{PortName}

*Name* ServerServiceRequest\_{ArbName}\_{PortName} (draft)

<span id="page-100-5"></span>**Tags:** atp.Status=draft

*Variation* –

ServerServiceSetStateRequest

*Type* [BswM\\_OfferModeEnum](#page-101-4)

**quest\_{ArbName}\_{PortName}** *Status:* DRAFT

*IsService* true

*Data Elements*

<span id="page-100-1"></span>**8.7.6 ENUMs**

**RequestEnum**

*Status:* DRAFT

*Kind* Enumeration

*Variation* – *Available via* BswM.h

d

c

d

c

<span id="page-100-4"></span>**[SWS\_BSWM\_91009] Definition of SenderReceiverInterface ServerServiceRe-**

<span id="page-100-3"></span>**[SWS\_BSWM\_91006] Definition of ImplementationDataType BswM\_ClientMode**

101 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

<span id="page-100-6"></span>REQUEST\_SERVICE 0x01 Service/Subscription requested/active

*Range* RELEASE\_SERVICE 0x00 Service/Subscription released

*Description* Enumeration for requesting subscription as well as querying the subscription state

<span id="page-101-3"></span>**[SWS\_BSWM\_91008] Definition of ImplementationDataType BswM\_OfferMode**

<span id="page-101-4"></span>OFFER\_SERVICE 0x01 Service shall be offered

<span id="page-101-2"></span>**[SWS\_BswM\_00283] API to Request Port Mappings: This table describes which request port shall be triggered when an API is called. In addition, it describes**

**API Request Port API / Config-parameter pairs**

BswM\_CanSM\_CurrentState BswMCanSMIndication Network / BswMCanSMChan-

BswM\_ComM\_CurrentMode BswMComMIndication Network / BswMComMChannel-

Indication -

Mode\_CurrentState BswMDcmComModeRequest Network / BswMDcmComM

BswM\_EcuM\_CurrentWakeup BswMEcuMWakeupSource source / BswMEcuMWakeupSr-

BswMEthIfPortGroupLinkState-

102 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

BswM\_ComM\_CurrentPNCMode BswMComMPncRequest PNC / BswMComMPncRef

nelRef

ChannelRef

ProtocolPort

SwitchPortGroupRef

State / BswMEcuMRUNRequest

PortGroupIdx / BswMEthIf

cRef

Ref

**which configuration parameter(s) correspond to which API parameter(s)**

BswM\_BswMPartitionRestarted BswMPartitionRestarted -

BswM\_ComM\_InitiateReset BswMComMInitiateReset -

BswM\_EcuM\_CurrentState BswMEcuMIndication -

Chg

BswM\_EcuM\_RequestedState BswMEcuMRUNRequestIndication

BswM\_Dcm\_ApplicationUpdated BswMDcmApplicationUpdated

*Range* STOPOFFER\_SERVICE 0x00 Service shall not be offered

<span id="page-101-0"></span>**8.7.6.2 BswM\_OfferModeEnum**

*Status:* DRAFT

*Kind* Enumeration

*Variation* – *Available via* BswM.h

*Upstream requirements:* [SRS\\_ModeMgm\\_09281](#page-23-1)

*Name* BswM\_OfferModeEnum (draft)

*Description* Enumeration for offering a service

<span id="page-101-1"></span>**8.8 API to Request Port Mappings**

*Upstream requirements:* [SRS\\_ModeMgm\\_09228](#page-22-1)

BswM\_Dcm\_Communication-

BswM\_EthIf\_PortGroupLink

StateChg

**Tags:** atp.Status=draft

**Enum**

d

c

d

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

DcmChannelRef

**API Request Port API / Config-parameter pairs** BswM\_EthSM\_CurrentState BswMEthSMIndication Network / BswMEthSMChannel-

BswM\_FrSM\_CurrentState BswMFrSMIndication Network / BswMFrSMChannel-

BswM\_LinSM\_CurrentSchedule BswMLinScheduleIndication Network / BswMLinSMChannel

BswM\_LinSM\_CurrentState BswMLinSMIndication Network / BswMLinSMChannel

BswM\_LinTp\_RequestMode BswMLinTpModeRequest Network / BswMLinTpChannel

BswMNmStateChangeNotifica-

BswM\_RequestMode BswMGenericRequest requesting\_user / BswMMode

BswMSdClientServiceCurrent

BswMSdConsumedEventGroup

BswMSdEventHandlerCurrent

103 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

BswM\_NvM\_CurrentBlockMode BswMNvMRequest Block / BswMNvMBlockRef BswM\_NvM\_CurrentJobMode BswMNvMJobModeIndication MultiBlockRequest / BswMNvm

BswMJ1939DcmBroadcast

Status

tion BswMNmCarWakeUpIndication -

State

State

CurrentState

Notification BswMJ1939NmIndication

BswM\_J1939DcmBroadcast

BswM\_J1939Nm\_StateChange

BswM\_Nm\_CarWakeUpIndica-

BswM\_Nm\_StateChangeNotifi-

BswM\_Sd\_ClientServiceCur-

BswM\_Sd\_ConsumedEvent

BswM\_Sd\_EventHandlerCur-

GroupCurrentState

Status

cation

rentState

rentState

c

AUTOSAR CP R24-11

NetworkMask / BswMJ1939

Network / BswMJ1939NmChannelRef, Node / BswMJ1939Nm

SdClientServiceHandleId / BswMSdClientMethodsRef

SdConsumedEventGroupHandleId / BswMSdConsumedEvent

SdEventHandlerHandleId / BswMSdEventHandlerRef

«module» BswM

BSW Task (OS task or cyclic call)

Rte\_Read\_<p>\_<o>(Rte\_Instance, void) :Std\_ReturnType

**Figure 9.1: Deferred operation of BswM**

104 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

Rte\_Switch\_<p>\_<o>(Std\_ReturnType, Rte\_Instance,

BswM\_MainFunction()

<span id="page-103-0"></span>**9 Sequence diagrams**

Rte\_Write\_<p>\_<o>(Std\_ReturnType, Rte\_Instance, void)

Rte\_Feedback\_<p>\_<o>()

«SW-C» SWC

<span id="page-103-1"></span>**9.1 Deferred operation of BswM**

«module» Rte

loop cyclic task of BswM

Rte\_ModeType\_<M>)

AUTOSAR CP R24-11

ModeArbitration() BswActions()

«module» BSW Modules

ModeArbitration()

BSW\_Actions()

«module» BswM

During immediate operation the request from the SWC (data receive event) triggers the mode arbitration

runnable in the BswM.

**Figure 9.2: Immediate operation of BswM**

105 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

ModeArbitrationRunnable()

Rte\_Switch\_<p>\_<o>(Std\_ReturnType, Rte\_Instance,

<span id="page-104-0"></span>**9.2 Immediate operation of BswM**

«module» Rte

Rte\_ModeType\_<M>)

«SW-C» SWC

Rte\_Instance, void)

Rte\_Write\_<p>\_<o>(Std\_ReturnType,

AUTOSAR CP R24-11

«module» BSW Modules

<span id="page-105-0"></span>**10 Configuration specification**

BSW Mode Manager.

SWS\_BSWGeneral.

respective type.

<span id="page-105-3"></span>**10.2.1 BswM**

<span id="page-105-4"></span>**Module Name** BswM

**Post-Build Variant Support** true

<span id="page-105-1"></span>**10.1 How to read this chapter**

<span id="page-105-2"></span>**10.2 Containers and configuration parameters**

**[ECUC\_BswM\_01063] Definition of EcucModuleDef BswM** d

**Description** Configuration of the BswM (Basic SW Mode Manager) module.

**Supported Config Variants** VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

106 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

of the parameters describe Chapter [7](#page-24-0) and Chapter [8.](#page-60-0)

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-105-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-105-2) specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in

The following chapters summarize all configuration parameters. The detailed meanings

Note for implementers: For some [BswMModeRequestSource](#page-121-1)s and [BswMAvail](#page-154-2)[ableActions](#page-154-2), a naming convention is used to map certain configuration parameter enumeration values with the underlying function parameter value used in the implementation. In this naming convention, the configuration parameter enumeration label is the same as the mapped function parameter enumeration label, but prefixed with "BSWM\_". For example: the [BswMEthIfSwitchPortGroupRequestMode](#page-170-2) value BSWM\_ETH\_MODE\_ACTIVE corresponds to the value of ETH\_MODE\_ACTIVE of the

Chapter [10.3](#page-216-0) specifies published information of the module BSW Mode Manager.

intend to leave Chapter [10.1](#page-105-1) in the specification to guarantee comprehension.

containers of the AUTOSAR BswM module. This container exists

parameters related to the mode arbitration functionality of the

<span id="page-106-2"></span>parameters related to the mode control functionality of the BswM.

**Included Containers**

<span id="page-106-0"></span>**10.2.2 BswMConfig**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

**Container Name** BswMConfig **Parent Container** [BswM](#page-105-4)

**Parameter Name** BswMPartitionRef **Parent Container** [BswMConfig](#page-106-1)

**Type** Reference to EcucPartition

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

c

**Container Name Multiplicity Scope / Dependency**

[BswMConfig](#page-106-1) 1..\* This container contains the configuration parameters and sub

[BswMGeneral](#page-207-1) 1 General configuration parameters of the Basic SW Mode

once per partition.

Manager.

**[ECUC\_BswM\_00895] Definition of EcucParamConfContainerDef BswMConfig** d

<span id="page-106-1"></span>AUTOSAR BswM module. This container exists once per partition.

**Description** This container contains the configuration parameters and sub containers of the

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

[BswMPartitionRef](#page-106-2) 0..1 [\[ECUC\\_BswM\\_00984\]](#page-106-3)

[BswMDataTypeMappingSets](#page-152-1) 0..1 Collection of references to DataTypeMappingSet.

[BswMArbitration](#page-107-1) 1 This container includes all configuration sub-containers and

[BswMModeControl](#page-153-1) 1 This container includes all configuration sub-containers and

<span id="page-106-3"></span>**[ECUC\_BswM\_00984] Definition of EcucReferenceDef BswMPartitionRef** d

5

107 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

**Description** This references the partition the BswM shall run inside.

**Multiplicity Configuration Class Pre-compile time** X All Variants

BswM.

<span id="page-107-1"></span>sent to the BswM. Basic Software Modules may send these events to the BswM by calling the corresponding BswM C-API

used for the mode arbitration. The logical expressions are built of a set of arguments and a logical operator. Each argument can either be a mode condition or a sub-expression to allow definition of more complex logical expressions. There may be an unlimited number of arguments in each logical expression. Note that the

(for example: BswM\_ComM\_InitiateReset()).

order of evaluation of the expressions is not defined.

used either by itself to form a rule or as a part of a logical

that is used to requests or indicate modes from/to the BswM. These interfaces are implemented as ports or as ordinary C-functions based upon if the request is made by an SW-C or a BSW module. There are different types of mode requests: 1. Mode requests from the SW-C:s 2. Mode Requests from other BSW modules such as the DCM. 3. State/mode indications from the RTE or other BSW modules such as the bus specific State

Note that the BswM treats all request and indications in the exact

4

**[ECUC\_BswM\_00801] Definition of EcucParamConfContainerDef BswMArbitra-**

**Description** This container includes all configuration sub-containers and parameters related to the mode arbitration functionality of the BswM.

[BswMEventRequestPort](#page-115-1) 0..\* Each instance of this container defines an event which can be

[BswMLogicalExpression](#page-108-1) 0..\* This container describes the logical expressions that can be

[BswMModeCondition](#page-111-2) 0..\* This container describes the BswM mode conditions that can be

expression. [BswMModeRequestPort](#page-116-1) 0..\* Each instance of this container defines a mode request interface

Managers.

same way. 5

108 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Link time** –

**Post-build time** –

**Value Configuration Class**

<span id="page-107-0"></span>**10.2.3 BswMArbitration**

**Configuration Parameters**

**No Included Parameters**

**Included Containers**

c

**tion** d

**Scope / Dependency** scope: local

**Container Name** BswMArbitration **Parent Container** [BswMConfig](#page-106-1)

**Container Name Multiplicity Scope / Dependency**

rule. The rule either consists of a simple mode condition or a more complex logical expression. This container also references the action lists that shall be invoked when the rule is evaluated to

4

[BswMRule](#page-149-2) 0..\* Each instance of this container describes a BswM arbitration

True or False.

**[ECUC\_BswM\_00808] Definition of EcucParamConfContainerDef BswMLogical**

<span id="page-108-1"></span>arbitration. The logical expressions are built of a set of arguments and a logical operator. Each argument can either be a mode condition or a sub-expression to allow definition of more complex logical expressions. There may be an unlimited number of arguments in each logical expression. Note that the order of evaluation of the

**Pre-compile time** X VARIANT-PRE-COMPILE,

VARIANT-LINK-TIME, VARIANT-POST-BUILD

**Description** This container describes the logical expressions that can be used for the mode

**Link time** –

**Post-build time** –

[BswMLogicalOperator](#page-109-0) 0..1 [\[ECUC\\_BswM\\_00814\]](#page-109-1) [BswMArgumentRef](#page-109-2) 1..\* [\[ECUC\\_BswM\\_00820\]](#page-109-3)

109 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

expressions is not defined.

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

**Included Containers**

**Expression** d

<span id="page-108-0"></span>**10.2.4 BswMLogicalExpression**

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Container Name** BswMLogicalExpression **Parent Container** [BswMArbitration](#page-107-1)

c

VARIANT-POST-BUILD

VARIANT-POST-BUILD

VARIANT-POST-BUILD

VARIANT-POST-BUILD

<span id="page-109-1"></span>**[ECUC\_BswM\_00814] Definition of EcucEnumerationParamDef BswMLogicalOp-**

**Description** This parameter specifies the logical operator to be used in the logical expression. If the

BSWM\_AND – BSWM\_NAND – BSWM\_NOT – BSWM\_OR –

BSWM\_XOR –

**Post-build time** –

**Post-build time** –

**Description** This is a choice reference either to a mode condition or a sub-expression.

**Type** Choice reference to [ [BswMLogicalExpression,](#page-108-1) [BswMModeCondition](#page-111-2) ]

**Post-build time** – **Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

110 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

<span id="page-109-3"></span>**[ECUC\_BswM\_00820] Definition of EcucChoiceReferenceDef BswMArgument**

Operator equals BSWM\_NOT only one operand is supported.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Link time** X VARIANT-LINK-TIME,

<span id="page-109-0"></span>logical operator is set to something other than BSWM\_NOT, and the expression only

consists of a single condition, then this parameter will have no effect.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

<span id="page-109-2"></span>In case the BswMLogicalExpression.BswMLogicalOperator equals BSWM\_NAND only two operands are supported. In case the BswMLogicalExpression.BswMLogical

**erator** d

**Range**

c

**Ref** d

**Parameter Name** BswMLogicalOperator **Parent Container** [BswMLogicalExpression](#page-108-1)

**Type** EcucEnumerationParamDef

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** BswMArgumentRef **Parent Container** [BswMLogicalExpression](#page-108-1)

**Multiplicity** 1..\*

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Multiplicity Configuration Class**

**Value Configuration Class**

4

dThe BswM shall reject configurations where a [BswMLogicalExpression](#page-108-1) has a [BswMLogicalOperator](#page-109-0) equal to BSWM\_NAND and its number of [BswMArgumen-](#page-109-2)

dThe BswM shall reject configurations where a [BswMLogicalExpression](#page-108-1) has a [BswMLogicalOperator](#page-109-0) equal to BSWM\_NOT and its number of [BswMArgumen-](#page-109-2)

dThe BswM shall implement BSWM\_XOR to evaluate to TRUE if an odd number of its arguments is TRUE, and evaluate to FALSE if an even number of its arguments is

dThe BswM shall implement BSWM\_AND to evaluate to TRUE if all of its arguments

dThe BswM shall implement BSWM\_NAND to evaluate to FALSE if all of its arguments

dThe BswM shall implement BSWM\_OR to evaluate to FALSE if all of its arguments

111 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

are TRUE, and evaluate to FALSE if at least one of its arguments is FALSE.c

are TRUE, and evaluate to TRUE if at least one of its arguments is FALSE.c

are FALSE, and evaluate to TRUE if at least one of its arguments is TRUE.c

**Post-build time** –

**Scope / Dependency** scope: local

*Upstream requirements:* [SRS\\_BSW\\_00167](#page-20-3)

*Upstream requirements:* [SRS\\_BSW\\_00167](#page-20-3)

*Upstream requirements:* [SRS\\_ModeMgm\\_09180](#page-22-0)

*Upstream requirements:* [SRS\\_ModeMgm\\_09180](#page-22-0)

*Upstream requirements:* [SRS\\_ModeMgm\\_09180](#page-22-0)

*Upstream requirements:* [SRS\\_ModeMgm\\_09180](#page-22-0)

<span id="page-110-0"></span>**[SWS\_BswM\_00242]**

[tRef](#page-109-2)s is not two.c

[tRef](#page-109-2)s is not one.c

TRUE.c

<span id="page-110-2"></span>**[SWS\_BswM\_00244]**

<span id="page-110-3"></span>**[SWS\_BswM\_00245]**

<span id="page-110-4"></span>**[SWS\_BswM\_00246]**

<span id="page-110-5"></span>**[SWS\_BswM\_00247]**

<span id="page-110-1"></span>**[SWS\_BswM\_00243]**

c

<span id="page-111-1"></span>**[SWS\_BswM\_00248]**

**Condition** d

<span id="page-111-0"></span>**10.2.5 BswMModeCondition**

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

*Upstream requirements:* [SRS\\_ModeMgm\\_09180](#page-22-0)

**Container Name** BswMModeCondition **Parent Container** [BswMArbitration](#page-107-1)

TRUE, and evaluate to TRUE if its argument is FALSE.c

dThe BswM shall implement BSWM\_NOT to evaluate to FALSE if its argument is

**[ECUC\_BswM\_00807] Definition of EcucParamConfContainerDef BswMMode**

**Description** This container describes the BswM mode conditions that can be used either by itself to form a rule or as a part of a logical expression.

**Link time** –

**Post-build time** –

[BswMConditionType](#page-112-0) 1 [\[ECUC\\_BswM\\_00815\]](#page-112-1) [BswMConditionMode](#page-112-2) 1 [\[ECUC\\_BswM\\_00821\]](#page-112-3)

[BswMConditionValue](#page-113-3) 0..1 This container holds the parameters and references necessary

112 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

compared to.

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

<span id="page-111-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE,

VARIANT-LINK-TIME, VARIANT-POST-BUILD

to identify the mode type and the value that the mode request is

VARIANT-POST-BUILD

VARIANT-POST-BUILD

<span id="page-112-1"></span>**[ECUC\_BswM\_00815] Definition of EcucEnumerationParamDef BswMCondition**

**Description** This parameter specifies what kind of comparison that is made for the evaluation of the

MConditionValue for equality or not-equality.

BSWM\_EQUALS – BSWM\_EQUALS\_NOT – BSWM\_EVENT\_IS\_CLEARED –

BSWM\_EVENT\_IS\_SET –

**Post-build time** –

<span id="page-112-3"></span>**[ECUC\_BswM\_00821] Definition of EcucChoiceReferenceDef BswMCondition**

**Description** This parameter references either a mode request port or an event request port.

**Type** Choice reference to [ [BswMEventRequestPort,](#page-115-1) [BswMModeRequestPort](#page-116-1) ]

**Post-build time** –

113 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

For BSWM\_EQUALS and BSWM\_EQUALS\_NOT, the BswMModeRequestPort port referenced by BswMConditionMode is compared with the value configured in Bsw

For BSWM\_EVENT\_IS\_SET and BSWM\_EVENT\_IS\_CLEARED, the BswMEvent RequestPort port referenced by BswMConditionMode is checked for being set or

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

<span id="page-112-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

<span id="page-112-0"></span>mode condition.

cleared (not-set).

**Type** d

**Range**

c

c

**Mode** d

**Parameter Name** BswMConditionType **Parent Container** [BswMModeCondition](#page-111-2)

**Type** EcucEnumerationParamDef

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** BswMConditionMode **Parent Container** [BswMModeCondition](#page-111-2)

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

indication interface the mode is defined by a mode declaration. The mode declarations are defined in the SW-C Template and hence a foreign reference to the corresponding Mode

<span id="page-113-2"></span>**[SWS\_BswM\_00256] Configuration constraint for mode request comparisons**

dThe BswM shall reject configurations where [BswMConditionType](#page-112-0) BSWM\_EQUALS or BSWM\_EQUALS\_NOT are configured in conjunction with a [BswMEventRe](#page-115-1)[questPort](#page-115-1) port referenced by the [BswMConditionMode](#page-112-2). The BswM shall reject configurations where [BswMConditionType](#page-112-0) BSWM\_EVENT\_IS\_SET or BSWM\_EVENT\_IS\_CLEARED are configured in conjunction with a [BswMMod-](#page-116-1)

**[ECUC\_BswM\_00816] Definition of EcucChoiceContainerDef BswMCondition**

**Description** This container holds the parameters and references necessary to identify the mode

[BswMBswMode](#page-113-4) 0..1 This container defines the value of a mode in the BSW.

[BswMCompuScaleModeValue](#page-119-1) 0..1 This container contains parameters used to define a mode value. [BswMModeDeclaration](#page-114-1) 0..1 When the mode corresponds to a mode request or mode

**[ECUC\_BswM\_00869] Definition of EcucParamConfContainerDef BswMBsw**

114 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

**Description** This container defines the value of a mode in the BSW.

<span id="page-113-4"></span>Declaration is used.

<span id="page-113-3"></span>type and the value that the mode request is compared to.

*Upstream requirements:* [SRS\\_BSW\\_00167,](#page-20-3) [SRS\\_ModeMgm\\_09177](#page-21-0)

[eRequestPort](#page-116-1) port referenced by the [BswMConditionMode](#page-112-2).c

**and event request checking**

<span id="page-113-0"></span>**10.2.6 BswMConditionValue**

**Choice Container Name** BswMConditionValue **Parent Container** [BswMModeCondition](#page-111-2)

**Container Name Multiplicity Scope / Dependency**

**Value** d

**No Included Parameters**

<span id="page-113-1"></span>**10.2.7 BswMBswMode**

**Configuration Parameters**

**Container Name** BswMBswMode **Parent Container** [BswMConditionValue](#page-113-3)

**Container Choices**

c

**Mode** d

**Included Parameters**

**No Included Containers**

c

c

**Mode** d

**Parameter Name Multiplicity ECUC ID**

**Parameter Name** BswMBswRequestedMode

**Parent Container** [BswMBswMode](#page-113-4)

**Type** EcucStringParamDef

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

<span id="page-114-0"></span>**10.2.8 BswMModeDeclaration**

**Container Name** BswMModeDeclaration **Parent Container** [BswMConditionValue](#page-113-3)

used.

**Parameter Name Multiplicity ECUC ID**

[BswMModeValueRef](#page-115-2) 1 [\[ECUC\\_BswM\\_00864\]](#page-115-3)

**Value Configuration Class**

**Declaration** d

**Configuration Parameters**

**Included Parameters**

[BswMBswRequestedMode](#page-114-2) 1 [\[ECUC\\_BswM\\_00866\]](#page-114-3)

<span id="page-114-3"></span>**[ECUC\_BswM\_00866] Definition of EcucStringParamDef BswMBswRequested**

**Description** This parameter contains the symbolic name (as a string) of a certain mode/state that can be requested/indicated by the BSW modules.

<span id="page-114-2"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**[ECUC\_BswM\_00868] Definition of EcucParamConfContainerDef BswMMode**

**Description** When the mode corresponds to a mode request or mode indication interface the mode

115 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

<span id="page-114-1"></span>is defined by a mode declaration. The mode declarations are defined in the SW-C Template and hence a foreign reference to the corresponding Mode Declaration is

VARIANT-POST-BUILD

VARIANT-LINK-TIME, VARIANT-POST-BUILD

<span id="page-115-3"></span>**[ECUC\_BswM\_00864] Definition of EcucForeignReferenceDef BswMModeValue**

<span id="page-115-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Description** This is a foreign reference to the Mode Declaration used for the mode requests corresponding to this condition.

**Post-build time** –

**[ECUC\_BswM\_01052] Definition of EcucParamConfContainerDef BswMEventRe-**

**Description** Each instance of this container defines an event which can be sent to the BswM. Basic

**Link time** –

**Post-build time** –

[BswMEventRequestProcessing](#page-116-2) 1 [\[ECUC\\_BswM\\_01056\]](#page-116-3)

116 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

**Parameter Name Multiplicity ECUC ID**

BswM C-API (for example: BswM\_ComM\_InitiateReset()).

<span id="page-115-1"></span>Software Modules may send these events to the BswM by calling the corresponding

**Pre-compile time** X VARIANT-PRE-COMPILE,

**No Included Containers**

**Parameter Name** BswMModeValueRef **Parent Container** [BswMModeDeclaration](#page-114-1)

**Type** Foreign reference to MODE-DECLARATION

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-115-0"></span>**10.2.9 BswMEventRequestPort**

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**Container Name** BswMEventRequestPort **Parent Container** [BswMArbitration](#page-107-1)

c

c

**questPort** d

**Ref** d

The sender of the event can be another BSW Module, such as

VARIANT-POST-BUILD

**Included Containers**

**questProcessing** d

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-116-0"></span>**10.2.10 BswMModeRequestPort**

**Post-Build Variant Multiplicity** false

**Container Name** BswMModeRequestPort **Parent Container** [BswMArbitration](#page-107-1)

Managers.

**Value Configuration Class**

c

c

**questPort** d

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** BswMEventRequestProcessing **Parent Container** [BswMEventRequestPort](#page-115-1)

**Type** EcucEnumerationParamDef

**Range** BSWM\_DEFERRED –

[BswMEventRequestSource](#page-120-1) 1 This choice container specifies the source of the event request.

<span id="page-116-2"></span>ComM.

<span id="page-116-3"></span>**[ECUC\_BswM\_01056] Definition of EcucEnumerationParamDef BswMEventRe-**

immediately when an event request is received or if it shall be deferred to the

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

<span id="page-116-1"></span>requests or indicate modes from/to the BswM. These interfaces are implemented as ports or as ordinary C-functions based upon if the request is made by an SW-C or a BSW module. There are different types of mode requests: 1. Mode requests from the SW-C:s 2. Mode Requests from other BSW modules such as the DCM. 3. State/mode indications from the RTE or other BSW modules such as the bus specific State

Note that the BswM treats all request and indications in the exact same way.

**Description** This parameter defines if the processing of the mode arbitration shall be done

processing of the main function of BswM.

BSWM\_IMMEDIATE –

**Post-build time** –

**[ECUC\_BswM\_00805] Definition of EcucParamConfContainerDef BswMModeRe-**

5

117 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

**Description** Each instance of this container defines a mode request interface that is used to

VARIANT-LINK-TIME, VARIANT-POST-BUILD

M for the corresponding mode request after initialization. The initial mode value is defined by configuring either BswMBsw ModeInitValue or BswMCompuScaleModeValue. This container

or state/mode indication. The requester of a mode can be both SW-C:s and other BSW Modules, such as the bus specific State

VARIANT-POST-BUILD

<span id="page-117-0"></span>immediately when a mode request is received or if it shall be deferred to the processing

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

4

[BswMModeInitValue](#page-118-1) 0..1 This container defines the initial mode value that is used by Bsw

is optional. [BswMModeRequestSource](#page-121-1) 1 This choice container specifies the source of the mode request

Managers.

<span id="page-117-1"></span>**[ECUC\_BswM\_00822] Definition of EcucEnumerationParamDef BswMRequest**

**Description** This parameter defines if the processing of the mode arbitration shall be done

BSWM\_IMMEDIATE –

**Post-build time** –

118 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

of the main function of BswM.

**Link time** –

**Post-build time** –

[BswMRequestProcessing](#page-117-0) 1 [\[ECUC\\_BswM\\_00822\]](#page-117-1)

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** BswMRequestProcessing **Parent Container** [BswMModeRequestPort](#page-116-1)

**Type** EcucEnumerationParamDef

**Range** BSWM\_DEFERRED –

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

c

**Processing** d

**Pre-compile time** X VARIANT-PRE-COMPILE,

**[ECUC\_BswM\_00928] Definition of EcucParamConfContainerDef BswMModeInit**

**Description** This container defines the initial mode value that is used by BswM for the corresponding

[BswMCompuScaleModeValue](#page-119-1) 0..1 This container contains parameters used to define a mode value.

<span id="page-118-3"></span>**[ECUC\_BswM\_00932] Definition of EcucStringParamDef BswMBswModeInit**

<span id="page-118-2"></span>corresponding mode request after initialization.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Description** This parameter defines the initial mode value that is used by BswM for the

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

119 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** BswMBswModeInitValue **Parent Container** [BswMModeInitValue](#page-118-1)

**Type** EcucStringParamDef

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Value Configuration Class**

[BswMBswModeInitValue](#page-118-2) 0..1 [\[ECUC\\_BswM\\_00932\]](#page-118-3)

<span id="page-118-1"></span>mode request after initialization. The initial mode value is defined by configuring either BswMBswModeInitValue or BswMCompuScaleModeValue. This container is optional.

<span id="page-118-0"></span>**10.2.11 BswMModeInitValue**

**Container Name** BswMModeInitValue **Parent Container** [BswMModeRequestPort](#page-116-1)

**Value** d

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

c

**Value** d

**[ECUC\_BswM\_01039] Definition of EcucParamConfContainerDef BswMCompu**

<span id="page-119-3"></span>**[ECUC\_BswM\_01041] Definition of EcucStringParamDef BswMCompuConstText**

**Description** The value of this parameter shall match the VT member of a CompuConst defined

**Link time** –

**Post-build time** –

**Description** This is a foreign reference to the CompuMethod used for mode requests.

<span id="page-119-5"></span>**[ECUC\_BswM\_01040] Definition of EcucForeignReferenceDef BswMCompu**

<span id="page-119-4"></span>5

120 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

<span id="page-119-2"></span>within the referenced CompuMethod (BswMCompuMethodRef). The interval value of

the corresponding CompuScale shall be used as the mode request value.

**Pre-compile time** X All Variants

<span id="page-119-0"></span>**10.2.12 BswMCompuScaleModeValue**

<span id="page-119-1"></span>**Container Name** BswMCompuScaleModeValue

**Parameter Name** BswMCompuConstText **Parent Container** [BswMCompuScaleModeValue](#page-119-1)

**Type** EcucStringParamDef

**Scope / Dependency** scope: local

**Parameter Name** BswMCompuMethodRef **Parent Container** [BswMCompuScaleModeValue](#page-119-1)

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Value** false

**Value Configuration Class**

**Parent Container** [BswMConditionValue,](#page-113-3) [BswMModeInitValue](#page-118-1)

**Description** This container contains parameters used to define a mode value.

[BswMCompuConstText](#page-119-2) 1 [\[ECUC\\_BswM\\_01041\]](#page-119-3) [BswMCompuMethodRef](#page-119-4) 1 [\[ECUC\\_BswM\\_01040\]](#page-119-5)

**Parameter Name Multiplicity ECUC ID**

**ScaleModeValue** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

d

c

**MethodRef** d

4

<span id="page-120-2"></span>**[SWS\_BswM\_CONSTR\_00002]** dThe value of CompuMethod.category referenced by

**[ECUC\_BswM\_01053] Definition of EcucChoiceContainerDef BswMEventRe-**

**Description** This choice container specifies the source of the event request. The sender of the event can be another BSW Module, such as ComM.

[BswMComMInitiateReset](#page-125-2) 0..1 This is an indication from the ComM to signal a shutdown.

[BswMNmCarWakeUpIndication](#page-139-2) 0..1 This is an indication of a CarWakeup from the Nm.

[BswMModeSwitchErrorEvent](#page-138-2) 0..1 This is a notification that an error occurred because the partition

[BswMPartitionRestarted](#page-142-2) 0..1 This is a notification that an error occured because the partition

[BswMSwitchAckNotification](#page-148-2) 0..1 This is a notification that a mode transition has been completed.

121 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

the particular partition.

0..1 This is a request to update application data from the DCM. This

<span id="page-120-1"></span>container does not contain any parameters since there are no further configuration needed for this type of request.

containing mode users of the referenced PPort was restarted by the RTE. Because the Mode Machine Instance holding the current mode can reside on that terminated partition, the Mode Manager has to be informed about the loss of this partition.

containing the BswM was restarted by the RTE. The Mode Users may lie in another (still running) partition. So the BswM has to be informed that the start of its partition is no normal startup but a restart of a single partition. This information can be used inside the Rules. This notification has to be used by the Restart Task of

**Link time** –

**Post-build time** –

the foreign reference of [BswMCompuMethodRef](#page-119-4) shall be TEXTTABLE.c

**Pre-compile time** X All Variants

**Multiplicity** 1

**Value Configuration Class**

**questSource** d

**No Included Parameters**

[BswMDcmApplicationUpdated](#page-126-3)

**Container Choices**

[Indication](#page-126-3)

c

c

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-120-0"></span>**10.2.13 BswMEventRequestSource**

**Choice Container Name** BswMEventRequestSource **Parent Container** [BswMEventRequestPort](#page-115-1)

**Container Name Multiplicity Scope / Dependency**

**Type** Foreign reference to COMPU-METHOD

**[ECUC\_BswM\_00856] Definition of EcucChoiceContainerDef BswMModeRe-**

<span id="page-121-1"></span>indication. The requester of a mode can be both SW-C:s and other BSW Modules,

channel in the Communication Manager.

Communication Manager.

Manager wakeup source.

resource managers).

triggered via DM13.

management module.

for a specific LIN Interface.

interface switch port group has changed.

the list of standardized mode requesters (i.e. the different

corresponds to a call of the BswM\_LinTp\_RequestMode API.

Network Cluster in the Communication Manager.

State Manager. This container does not contain any parameters since there are no further configuration needed for this type of

**Description** This choice container specifies the source of the mode request or state/mode

such as the bus specific State Managers.

[BswMBswModeNotification](#page-122-1) 0..1 This is a mode request source emanating from another BSW Module.

[BswMComMIndication](#page-124-1) 0..1 This is an indication of the current communication mode of a

[BswMComMPncRequest](#page-125-3) 0..1 This is a request of the current communication mode of a Partial

[BswMEcuMIndication](#page-127-2) 0..1 This is a notification of the current operation mode of the ECU

[BswMEcuMWakeupSource](#page-129-1) 0..1 This is a notification of the current state of an ECU State

[BswMEthIfPortGroupLinkStateChg](#page-129-2) 0..1 This is an indication from the EthIf if the link state of a Ethernet

[BswMEthSMIndication](#page-130-1) 0..1 This is an indication of the current state of the Ethernet State Manager.

[BswMFrSMIndication](#page-131-1) 0..1 This is an indication of the current state of the FlexRay State Manager. [BswMGenericRequest](#page-132-1) 0..1 This mode request originates from a requester that is not among

[BswMJ1939DcmBroadcastStatus](#page-133-2) 0..1 This is a notification of the desired broadcast status per network,

Manager. [BswMLinScheduleIndication](#page-136-1) 0..1 This is an indication of the currently active LIN Schedule Table

5

122 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

[BswMJ1939NmIndication](#page-134-1) 0..1 This is an indication of the current state of the J1939 network

[BswMLinSMIndication](#page-135-1) 0..1 This is an indication of the current state of the LIN State

[BswMLinTpModeRequest](#page-137-1) 0..1 This is a LinTp mode request from the LinIf. This port

request. [BswMEcuMRUNRequestIndication](#page-128-2) 0..1 This is an indication of the current State of the RUN Request Protocol.

Manager.

[BswMCanSMIndication](#page-123-1) 0..1 This is an indication of the current state of the CAN State

[BswMDcmComModeRequest](#page-126-2) 0..1 The source of the mode request is the Diagnostic

<span id="page-121-0"></span>**10.2.14 BswMModeRequestSource**

**Choice Container Name** BswMModeRequestSource **Parent Container** [BswMModeRequestPort](#page-116-1)

**Container Name Multiplicity Scope / Dependency**

**questSource** d

**No Included Parameters**

**Container Choices**

identified via BswMNvmService. Possible values for this indication are the possible values of NvM\_RequestResultType.

status of the specified block. Possible Values are: NvM\_Request ResultType NVM\_REQ\_OK NVM\_REQ\_NOT\_OK NVM\_REQ\_ PENDING NVM\_REQ\_INTEGRITY\_FAILED NVM\_REQ\_ BLOCK\_SKIPPED NVM\_REQ\_NV\_INVALIDATED NVM\_REQ\_ CANCELED NVM\_REQ\_REDUNDANCY\_FAILED NVM\_REQ\_

mode request port can be in one of three modes (depending on

• BSWM\_TIMER\_STARTED (The timer has been started by an

• BSWM\_TIMER\_STOPPED (intial) (The timer has been

<span id="page-122-1"></span>• BSWM\_TIMER\_EXPIRED (The timer has expired)

4

changed.

RESTORED\_FROM\_ROM

the Client Service (available/down).

Handler (requested/released).

Handler (requested/released).

the state of the timer):

stopped by an action)

0..1 Used by Service Discovery to indicate current status of the Event

[BswMNmStateChangeNotification](#page-139-3) 0..1 This is a notification from the Nm module that its state has

[BswMNvMJobModeIndication](#page-140-1) 0..1 Indicates the current status of the multiblock job. The job is

[BswMNvMRequest](#page-141-1) 0..1 Via this Mode Request Source the NvM indicates the current

[BswMSdClientServiceCurrentState](#page-143-1) 0..1 Used by Service Discovery module to indicate current state of

[BswMSdEventHandlerCurrentState](#page-144-1) 0..1 Used by Service Discovery to indicate current status of the Event

[BswMSwcModeNotification](#page-146-1) 0..1 This is a mode switch notification associated with a RTE switch interface.

[BswMTimer](#page-149-3) 0..1 This is a timer which can be used for time dependent rules. This

action)

**[ECUC\_BswM\_00926] Definition of EcucParamConfContainerDef BswMBsw**

123 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

**Description** This is a mode request source emanating from another BSW Module.

[BswMBswModeDeclarationGroupPrototypeRef](#page-123-2) 1 [\[ECUC\\_BswM\\_00927\]](#page-123-3)

**Parameter Name Multiplicity ECUC ID**

[BswMSoAdSoConModeChg](#page-145-1) 0..1 This is an indication of the current state of the SoAd.

[BswMSwcModeRequest](#page-147-3) 0..1 The source of the mode request is a SW Component.

**Container Name Multiplicity Scope / Dependency**

**Container Choices**

[BswMSdConsumedEventGroup](#page-143-2)

<span id="page-122-0"></span>**10.2.15 BswMBswModeNotification**

**Container Name** BswMBswModeNotification **Parent Container** [BswMModeRequestSource](#page-121-1)

**ModeNotification** d

**Configuration Parameters**

**Included Parameters**

[CurrentState](#page-143-2)

c

<span id="page-123-2"></span>VARIANT-POST-BUILD

<span id="page-123-3"></span>**[ECUC\_BswM\_00927] Definition of EcucForeignReferenceDef BswMBswMode**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**No Included Containers**

**DeclarationGroupPrototypeRef** d

**Multiplicity** 1

**Value Configuration Class**

**SMIndication** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-123-0"></span>**10.2.16 BswMCanSMIndication**

**Container Name** BswMCanSMIndication **Parent Container** [BswMModeRequestSource](#page-121-1)

**Parent Container** [BswMBswModeNotification](#page-122-1)

**Parameter Name** BswMBswModeDeclarationGroupPrototypeRef

**Description** This is a foreign reference to the Mode Declaration Group Prototype.

**Type** Foreign reference to MODE-DECLARATION-GROUP-PROTOTYPE

<span id="page-123-1"></span>**Post-build time** –

**[ECUC\_BswM\_00857] Definition of EcucParamConfContainerDef BswMCan**

124 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

**Description** This is an indication of the current state of the CAN State Manager.

[BswMCanSMChannelRef](#page-124-2) 1 [\[ECUC\\_BswM\\_00870\]](#page-124-3)

**Parameter Name Multiplicity ECUC ID**

c

c

VARIANT-POST-BUILD

<span id="page-124-3"></span>**[ECUC\_BswM\_00870] Definition of EcucReferenceDef BswMCanSMChannelRef**

**Description** This is a reference to the CAN channel handle that the mode request corresponds to.

**Post-build time** –

**[ECUC\_BswM\_00880] Definition of EcucParamConfContainerDef BswMCom**

<span id="page-124-5"></span>**[ECUC\_BswM\_00883] Definition of EcucReferenceDef BswMComMChannelRef** d

**Description** This is a reference to the Communication Manager channel handle that the indication

<span id="page-124-4"></span>5

125 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

**Description** This is an indication of the current communication mode of a channel in the

[BswMComMChannelRef](#page-124-4) 1 [\[ECUC\\_BswM\\_00883\]](#page-124-5)

<span id="page-124-1"></span>Communication Manager.

**Parameter Name Multiplicity ECUC ID**

corresponds to.

**Type** Symbolic name reference to ComMChannel

<span id="page-124-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Parameter Name** BswMCanSMChannelRef **Parent Container** [BswMCanSMIndication](#page-123-1)

**Type** Symbolic name reference to ComMChannel

**Multiplicity** 1

**Value Configuration Class**

**MIndication** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-124-0"></span>**10.2.17 BswMComMIndication**

**Container Name** BswMComMIndication **Parent Container** [BswMModeRequestSource](#page-121-1)

**Parameter Name** BswMComMChannelRef **Parent Container** [BswMComMIndication](#page-124-1)

**Multiplicity** 1

**Post-Build Variant Value** false

d

c

VARIANT-POST-BUILD

4

**[ECUC\_BswM\_01014] Definition of EcucParamConfContainerDef BswMCom**

**[ECUC\_BswM\_00922] Definition of EcucParamConfContainerDef BswMCom**

**Description** This is a request of the current communication mode of a Partial Network Cluster in the

126 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

<span id="page-125-3"></span>Communication Manager.

[BswMComMPncRef](#page-126-4) 1 [\[ECUC\\_BswM\\_00924\]](#page-126-5)

**Parameter Name Multiplicity ECUC ID**

<span id="page-125-2"></span>**Post-build time** –

**Value Configuration Class**

**MInitiateReset** d

**Configuration Parameters**

**No Included Parameters**

**No Included Containers**

**MPncRequest** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

c

**Scope / Dependency** scope: local

<span id="page-125-0"></span>**10.2.18 BswMComMInitiateReset**

<span id="page-125-1"></span>**10.2.19 BswMComMPncRequest**

**Container Name** BswMComMPncRequest **Parent Container** [BswMModeRequestSource](#page-121-1)

**Container Name** BswMComMInitiateReset **Parent Container** [BswMEventRequestSource](#page-120-1)

**Description** This is an indication from the ComM to signal a shutdown.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

VARIANT-POST-BUILD

<span id="page-126-5"></span>**[ECUC\_BswM\_00924] Definition of EcucReferenceDef BswMComMPncRef** d

**Description** This is a reference to the Communication Manager PNC handle of the Partial Network Cluster that the request corresponds to.

**Post-build time** –

**[ECUC\_BswM\_00925] Definition of EcucParamConfContainerDef BswMDcmAp-**

**Description** This is a request to update application data from the DCM. This container does not

**[ECUC\_BswM\_00863] Definition of EcucParamConfContainerDef BswMDcmCom**

127 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

**Description** The source of the mode request is the Diagnostic Communication Manager.

<span id="page-126-4"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

<span id="page-126-3"></span>contain any parameters since there are no further configuration needed for this type of

**Parameter Name** BswMComMPncRef **Parent Container** [BswMComMPncRequest](#page-125-3)

**Type** Symbolic name reference to ComMPnc

<span id="page-126-0"></span>**10.2.20 BswMDcmApplicationUpdatedIndication**

**Container Name** BswMDcmApplicationUpdatedIndication

request.

**Parent Container** [BswMEventRequestSource](#page-120-1)

<span id="page-126-1"></span>**10.2.21 BswMDcmComModeRequest**

<span id="page-126-2"></span>**Container Name** BswMDcmComModeRequest **Parent Container** [BswMModeRequestSource](#page-121-1)

**Multiplicity** 1

**Value Configuration Class**

c

**Post-Build Variant Value** false

**plicationUpdatedIndication** d

**Configuration Parameters**

**No Included Parameters**

**No Included Containers**

**ModeRequest** d

**Configuration Parameters**

c

**Scope / Dependency** scope: local

VARIANT-POST-BUILD

**Included Parameters**

**No Included Containers**

**Multiplicity** 1

**Value Configuration Class**

**MIndication** d

**Configuration Parameters**

**No Included Parameters**

**No Included Containers**

c

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-127-0"></span>**10.2.22 BswMEcuMIndication**

**Container Name** BswMEcuMIndication **Parent Container** [BswMModeRequestSource](#page-121-1)

c

c

**Ref** d

**Parameter Name Multiplicity ECUC ID**

<span id="page-127-1"></span>corresponds to.

**Type** Symbolic name reference to ComMChannel

**Parameter Name** BswMDcmComMChannelRef **Parent Container** [BswMDcmComModeRequest](#page-126-2)

[BswMDcmComMChannelRef](#page-127-1) 1 [\[ECUC\\_BswM\\_00969\]](#page-127-3)

<span id="page-127-3"></span>**[ECUC\_BswM\_00969] Definition of EcucReferenceDef BswMDcmComMChannel**

**Description** This is a reference from DcmModeRequest to the ComM channel that the indication

**Post-build time** –

**[ECUC\_BswM\_01085] Definition of EcucParamConfContainerDef BswMEcu**

**Description** This is a notification of the current operation mode of the ECU State Manager. This

128 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

needed for this type of request.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

<span id="page-127-2"></span>container does not contain any parameters since there are no further configuration

<span id="page-128-0"></span>**10.2.23 BswMEcuMRUNRequestIndication**

<span id="page-128-2"></span>**Container Name** BswMEcuMRUNRequestIndication **Parent Container** [BswMModeRequestSource](#page-121-1)

**Parameter Name** BswMEcuMRUNRequestProtocolPort **Parent Container** [BswMEcuMRUNRequestIndication](#page-128-2)

RUN

**Type** EcucEnumerationParamDef

**MRUNRequestIndication** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**RequestProtocolPort** d

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-128-1"></span>**10.2.24 BswMEcuMWakeupSource**

**Value Configuration Class**

**MWakeupSource** d

c

c

**[ECUC\_BswM\_01086] Definition of EcucParamConfContainerDef BswMEcu**

<span id="page-128-4"></span>**[ECUC\_BswM\_01087] Definition of EcucEnumerationParamDef BswMEcuMRUN-**

BSWM\_ECUM\_STATE\_RUN Port for RUN State of EcuM.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

<span id="page-128-3"></span>VARIANT-POST-BUILD

**Description** This is an indication of the current State of the RUN Request Protocol.

[BswMEcuMRUNRequestProtocolPort](#page-128-3) 1 [\[ECUC\\_BswM\\_01087\]](#page-128-4)

**Parameter Name Multiplicity ECUC ID**

**Description** Identifies the EcuM State which is related to the mode request.

BSWM\_ECUM\_STATE\_POST\_

**Range** Port for POST\_RUN State of EcuM.

**Post-build time** –

**[ECUC\_BswM\_00904] Definition of EcucParamConfContainerDef BswMEcu**

129 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

<span id="page-129-1"></span>**Container Name** BswMEcuMWakeupSource **Parent Container** [BswMModeRequestSource](#page-121-1)

**Parameter Name** BswMEcuMWakeupSrcRef **Parent Container** [BswMEcuMWakeupSource](#page-129-1)

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Multiplicity** 1

**Value Configuration Class**

**GroupLinkStateChg** d

**Configuration Parameters**

**Included Parameters**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-129-0"></span>**10.2.25 BswMEthIfPortGroupLinkStateChg**

**Container Name** BswMEthIfPortGroupLinkStateChg **Parent Container** [BswMModeRequestSource](#page-121-1)

c

c

**Ref** d

**Description** This is a notification of the current state of an ECU State Manager wakeup source.

<span id="page-129-4"></span>**[ECUC\_BswM\_00905] Definition of EcucReferenceDef BswMEcuMWakeupSrc**

**Description** This is a reference to the ECU State Manager Wakeup Source that the indication

**Post-build time** –

**[ECUC\_BswM\_01066] Definition of EcucParamConfContainerDef BswMEthIfPort**

**Description** This is an indication from the EthIf if the link state of a Ethernet interface switch port

130 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

<span id="page-129-2"></span>group has changed.

**Parameter Name Multiplicity ECUC ID**

[BswMEthIfSwitchPortGroupRef](#page-130-2) 1 [\[ECUC\\_BswM\\_01067\]](#page-130-3)

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

VARIANT-POST-BUILD

**Parameter Name Multiplicity ECUC ID**

<span id="page-129-3"></span>corresponds to.

**Type** Symbolic name reference to EcuMWakeupSource

[BswMEcuMWakeupSrcRef](#page-129-3) 1 [\[ECUC\\_BswM\\_00905\]](#page-129-4)

VARIANT-POST-BUILD

<span id="page-130-3"></span>**[ECUC\_BswM\_01067] Definition of EcucReferenceDef BswMEthIfSwitchPort**

**Description** This is a reference to the Ethernet Interface Switch Port Group that the indication

<span id="page-130-1"></span>**Post-build time** –

**[ECUC\_BswM\_00860] Definition of EcucParamConfContainerDef BswMEth**

131 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

**Description** This is an indication of the current state of the Ethernet State Manager.

[BswMEthSMChannelRef](#page-131-2) 1 [\[ECUC\\_BswM\\_00873\]](#page-131-3)

**Parameter Name Multiplicity ECUC ID**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**No Included Containers**

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

<span id="page-130-0"></span>**10.2.26 BswMEthSMIndication**

**Container Name** BswMEthSMIndication **Parent Container** [BswMModeRequestSource](#page-121-1)

**Value Configuration Class**

**SMIndication** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Parameter Name** BswMEthIfSwitchPortGroupRef **Parent Container** [BswMEthIfPortGroupLinkStateChg](#page-129-2)

<span id="page-130-2"></span>corresponds to.

**Type** Symbolic name reference to EthIfSwitchPortGroup

**GroupRef** d

c

c

VARIANT-POST-BUILD

<span id="page-131-3"></span>**[ECUC\_BswM\_00873] Definition of EcucReferenceDef BswMEthSMChannelRef** d

**Description** This is a reference to the Ethernet channel handle that the mode request corresponds

<span id="page-131-1"></span>**Post-build time** –

**[ECUC\_BswM\_00858] Definition of EcucParamConfContainerDef BswMFr**

**Description** This is an indication of the current state of the FlexRay State Manager.

[BswMFrSMChannelRef](#page-131-4) 1 [\[ECUC\\_BswM\\_00872\]](#page-131-5)

<span id="page-131-5"></span>**[ECUC\_BswM\_00872] Definition of EcucReferenceDef BswMFrSMChannelRef** d

**Description** This is a reference to the FlexRay Cluster handle that the mode request corresponds to.

<span id="page-131-4"></span>5

132 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

**Parameter Name Multiplicity ECUC ID**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Parameter Name** BswMEthSMChannelRef **Parent Container** [BswMEthSMIndication](#page-130-1)

**Multiplicity** 1

**Value Configuration Class**

**SMIndication** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-131-0"></span>**10.2.27 BswMFrSMIndication**

**Container Name** BswMFrSMIndication **Parent Container** [BswMModeRequestSource](#page-121-1)

**Parameter Name** BswMFrSMChannelRef **Parent Container** [BswMFrSMIndication](#page-131-1)

**Type** Symbolic name reference to ComMChannel

**Multiplicity** 1

**Post-Build Variant Value** false

<span id="page-131-2"></span>to.

**Type** Symbolic name reference to ComMChannel

VARIANT-POST-BUILD

4

**[ECUC\_BswM\_00861] Definition of EcucParamConfContainerDef BswMGeneric**

<span id="page-132-3"></span>**[ECUC\_BswM\_00874] Definition of EcucIntegerParamDef BswMModeRequester**

**Description** This parameters identifies the different users of the generic mode request interface.

<span id="page-132-2"></span>**Pre-compile time** X All Variants

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

133 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

**Description** This mode request originates from a requester that is not among the list of

[BswMModeRequesterId](#page-132-2) 1 [\[ECUC\\_BswM\\_00874\]](#page-132-3)

**Parameter Name Multiplicity ECUC ID**

**Post-build time** –

**Scope / Dependency** scope: local

<span id="page-132-0"></span>**10.2.28 BswMGenericRequest**

**Container Name** BswMGenericRequest **Parent Container** [BswMModeRequestSource](#page-121-1)

**Parameter Name** BswMModeRequesterId **Parent Container** [BswMGenericRequest](#page-132-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

c

**Request** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Id** d

c

**Link time** X VARIANT-LINK-TIME,

<span id="page-132-1"></span>standardized mode requesters (i.e. the different resource managers).

<span id="page-133-0"></span>**10.2.29 BswMJ1939DcmBroadcastStatus**

<span id="page-133-2"></span>**Container Name** BswMJ1939DcmBroadcastStatus **Parent Container** [BswMModeRequestSource](#page-121-1)

**Parameter Name** BswMJ1939DcmChannelRef **Parent Container** [BswMJ1939DcmBroadcastStatus](#page-133-2)

**Type** Symbolic name reference to ComMChannel

**Parameter Name Multiplicity ECUC ID**

[BswMJ1939DcmChannelRef](#page-133-3) 1 [\[ECUC\\_BswM\\_00988\]](#page-133-4)

**MJ1939DcmBroadcastStatus** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Multiplicity** 1

**Value Configuration Class**

<span id="page-133-1"></span>**[SWS\_BswM\_00250]**

rameter is greater than 15.c

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

*Upstream requirements:* [SRS\\_ModeMgm\\_09228](#page-22-1)

c

c

**Ref** d

**[ECUC\_BswM\_00985] Definition of EcucParamConfContainerDef Bsw**

**Description** This is a notification of the desired broadcast status per network, triggered via DM13.

<span id="page-133-4"></span>**[ECUC\_BswM\_00988] Definition of EcucReferenceDef BswMJ1939DcmChannel**

**Description** Reference to the communication channel which is affected by this mode request.

**Post-build time** –

dSince NetworkMask (in the [BswM\\_J1939DcmBroadcastStatus](#page-77-6) API) is 16 bits wide, the BswM shall reject configurations where the ComMChannel.ComMChannelId referenced by a [BswMJ1939DcmBroadcastStatus](#page-133-2).[BswMJ1939DcmChannelRef](#page-133-3) pa-

134 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

<span id="page-133-3"></span>VARIANT-POST-BUILD

**[ECUC\_BswM\_00966] Definition of EcucParamConfContainerDef BswMJ1939Nm**

**Description** This is an indication of the current state of the J1939 network management module.

<span id="page-134-3"></span>**[ECUC\_BswM\_00967] Definition of EcucReferenceDef BswMJ1939NmChannel**

**Description** This is a reference to the J1939Nm channel handle that the mode request corresponds

**Post-build time** –

**Description** This is a reference to the node that the mode request corresponds to.

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-134-5"></span>**[ECUC\_BswM\_00997] Definition of EcucReferenceDef BswMJ1939NmNodeRef** d

<span id="page-134-4"></span>5

135 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

VARIANT-POST-BUILD

**Parameter Name Multiplicity ECUC ID**

[BswMJ1939NmChannelRef](#page-134-2) 1 [\[ECUC\\_BswM\\_00967\]](#page-134-3) [BswMJ1939NmNodeRef](#page-134-4) 1 [\[ECUC\\_BswM\\_00997\]](#page-134-5)

<span id="page-134-0"></span>**10.2.30 BswMJ1939NmIndication**

<span id="page-134-1"></span>**Container Name** BswMJ1939NmIndication **Parent Container** [BswMModeRequestSource](#page-121-1)

**Parameter Name** BswMJ1939NmChannelRef **Parent Container** [BswMJ1939NmIndication](#page-134-1)

<span id="page-134-2"></span>to.

**Type** Symbolic name reference to ComMChannel

**Type** Symbolic name reference to J1939NmNode

**Indication** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Multiplicity** 1

**Multiplicity** 1

**Post-Build Variant Value** false

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** BswMJ1939NmNodeRef **Parent Container** [BswMJ1939NmIndication](#page-134-1)

c

c

**Ref** d

VARIANT-POST-BUILD

4

**[ECUC\_BswM\_00859] Definition of EcucParamConfContainerDef BswMLin**

<span id="page-135-3"></span>**[ECUC\_BswM\_00871] Definition of EcucReferenceDef BswMLinSMChannelRef** d

**Description** This is a reference to the LIN channel handle that the mode request corresponds to.

**Post-build time** –

136 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

<span id="page-135-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

VARIANT-POST-BUILD

**Description** This is an indication of the current state of the LIN State Manager.

[BswMLinSMChannelRef](#page-135-2) 1 [\[ECUC\\_BswM\\_00871\]](#page-135-3)

**Parameter Name Multiplicity ECUC ID**

<span id="page-135-1"></span>**Post-build time** –

**Scope / Dependency** scope: local

<span id="page-135-0"></span>**10.2.31 BswMLinSMIndication**

**Container Name** BswMLinSMIndication **Parent Container** [BswMModeRequestSource](#page-121-1)

**Parameter Name** BswMLinSMChannelRef **Parent Container** [BswMLinSMIndication](#page-135-1)

**Type** Symbolic name reference to ComMChannel

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SMIndication** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

c

**Link time** X VARIANT-LINK-TIME,

**[ECUC\_BswM\_00885] Definition of EcucParamConfContainerDef BswMLin**

**Description** This is an indication of the currently active LIN Schedule Table for a specific LIN

<span id="page-136-3"></span>**[ECUC\_BswM\_00886] Definition of EcucReferenceDef BswMLinScheduleRef** d

<span id="page-136-5"></span>**[ECUC\_BswM\_01028] Definition of EcucReferenceDef BswMLinSMChannelRef** d

**Description** This is a reference to the LIN channel handle that the mode request corresponds to.

5

137 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-136-4"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Description** This is a reference to the LIN Schedule Table handle that the mode request

<span id="page-136-2"></span>corresponds to.

**Type** Symbolic name reference to LinSMSchedule

**Type** Symbolic name reference to ComMChannel

<span id="page-136-0"></span>**10.2.32 BswMLinScheduleIndication**

**Container Name** BswMLinScheduleIndication **Parent Container** [BswMModeRequestSource](#page-121-1)

**Parameter Name** BswMLinScheduleRef **Parent Container** [BswMLinScheduleIndication](#page-136-1)

**Multiplicity** 1

**Post-Build Variant Value** true

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**Scope / Dependency** scope: local

**Parameter Name** BswMLinSMChannelRef **Parent Container** [BswMLinScheduleIndication](#page-136-1)

**Value Configuration Class**

<span id="page-136-1"></span>Interface.

**Parameter Name Multiplicity ECUC ID**

[BswMLinScheduleRef](#page-136-2) 1 [\[ECUC\\_BswM\\_00886\]](#page-136-3) [BswMLinSMChannelRef](#page-136-4) 1 [\[ECUC\\_BswM\\_01028\]](#page-136-5)

**ScheduleIndication** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

4

**[ECUC\_BswM\_00914] Definition of EcucParamConfContainerDef BswMLinTp**

**Description** This is a LinTp mode request from the LinIf. This port corresponds to a call of the Bsw

<span id="page-137-3"></span>**[ECUC\_BswM\_00915] Definition of EcucReferenceDef BswMLinTpChannelRef** d

**Description** This is a reference to the LIN Interface Channel that the mode request corresponds to.

**Post-build time** –

138 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

<span id="page-137-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

VARIANT-POST-BUILD

<span id="page-137-1"></span>M\_LinTp\_RequestMode API.

[BswMLinTpChannelRef](#page-137-2) 1 [\[ECUC\\_BswM\\_00915\]](#page-137-3)

**Parameter Name Multiplicity ECUC ID**

**Scope / Dependency** scope: local

<span id="page-137-0"></span>**10.2.33 BswMLinTpModeRequest**

**Container Name** BswMLinTpModeRequest **Parent Container** [BswMModeRequestSource](#page-121-1)

**Parameter Name** BswMLinTpChannelRef **Parent Container** [BswMLinTpModeRequest](#page-137-1)

**Type** Symbolic name reference to ComMChannel

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

c

**ModeRequest** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

**[ECUC\_BswM\_00990] Definition of EcucParamConfContainerDef BswMMode**

**Description** This is a notification that an error occurred because the partition containing mode users

<span id="page-138-4"></span>**[ECUC\_BswM\_01030] Definition of EcucReferenceDef BswMRteSwitchPortRef** d

**Post-build time** –

d[BswMModeSwitchErrorEvent](#page-138-2) specifies a SwcModeManagerErrorEvent, which the BswM shall create in its SWCD. The ModeDeclarationGroupPrototype which is referenced by the SwcModeManagerErrorEvent.modeGroup shall correspond to the one used by the ModeSwitchInterface which is referenced by the [BswMSwitchPort](#page-205-1) that is configured by the [BswMRteSwitchPortRef](#page-138-3) in [BswMModeSwitchErrorEvent](#page-138-2). The BswM shall create an associated runnable which will arbitrate the SwcModeManager-

139 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

<span id="page-138-3"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

VARIANT-POST-BUILD

**Parameter Name Multiplicity ECUC ID**

[BswMRteSwitchPortRef](#page-138-3) 1 [\[ECUC\\_BswM\\_01030\]](#page-138-4)

Manager has to be informed about the loss of this partition.

<span id="page-138-2"></span>of the referenced PPort was restarted by the RTE. Because the Mode Machine Instance holding the current mode can reside on that terminated partition, the Mode

<span id="page-138-0"></span>**10.2.34 BswMModeSwitchErrorEvent**

**Container Name** BswMModeSwitchErrorEvent **Parent Container** [BswMEventRequestSource](#page-120-1)

**Parameter Name** BswMRteSwitchPortRef **Parent Container** [BswMModeSwitchErrorEvent](#page-138-2)

**Type** Reference to [BswMSwitchPort](#page-205-1)

*Upstream requirements:* [SRS\\_ModeMgm\\_09182](#page-22-4)

**Multiplicity** 1

**Value Configuration Class**

<span id="page-138-1"></span>**[SWS\_BswM\_00259]**

ErrorEvent.c

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Description** This is a reference to the BswMSwitchPort.

**SwitchErrorEvent** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

<span id="page-139-0"></span>**10.2.35 BswMNmCarWakeUpIndication**

<span id="page-139-2"></span>**Container Name** BswMNmCarWakeUpIndication **Parent Container** [BswMEventRequestSource](#page-120-1)

**Parameter Name** BswMNmChannelRef

**Multiplicity** 1

**Value Configuration Class**

**ChangeNotification** d

**Configuration Parameters**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-139-1"></span>**10.2.36 BswMNmStateChangeNotification**

**Container Name** BswMNmStateChangeNotification **Parent Container** [BswMModeRequestSource](#page-121-1)

**Parent Container** [BswMNmCarWakeUpIndication](#page-139-2)

**Type** Symbolic name reference to ComMChannel

**Description** This is an indication of a CarWakeup from the Nm.

**Parameter Name Multiplicity ECUC ID**

[BswMNmChannelRef](#page-139-4) 1 [\[ECUC\\_BswM\\_01049\]](#page-139-5)

<span id="page-139-5"></span>**[ECUC\_BswM\_01049] Definition of EcucReferenceDef BswMNmChannelRef** d

<span id="page-139-4"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

<span id="page-139-3"></span>VARIANT-POST-BUILD

**Description** This is a reference to the channel handle that the indication corresponds to.

**Post-build time** –

**[ECUC\_BswM\_01081] Definition of EcucParamConfContainerDef BswMNmState**

140 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

**Description** This is a notification from the Nm module that its state has changed.

**WakeUpIndication** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

**[ECUC\_BswM\_01075] Definition of EcucParamConfContainerDef BswMNmCar**

VARIANT-POST-BUILD

**Included Parameters**

**No Included Containers**

**Parameter Name** BswMNmChannelRef

**Multiplicity** 1

**Value Configuration Class**

**ModeIndication** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-140-0"></span>**10.2.37 BswMNvMJobModeIndication**

**Container Name** BswMNvMJobModeIndication **Parent Container** [BswMModeRequestSource](#page-121-1)

ResultType.

**Parameter Name Multiplicity ECUC ID**

[BswMNvmService](#page-141-2) 1 [\[ECUC\\_BswM\\_00957\]](#page-141-3)

**Parent Container** [BswMNmStateChangeNotification](#page-139-3)

**Type** Symbolic name reference to ComMChannel

c

c

**Parameter Name Multiplicity ECUC ID**

[BswMNmChannelRef](#page-140-2) 1 [\[ECUC\\_BswM\\_01082\]](#page-140-3)

<span id="page-140-3"></span>**[ECUC\_BswM\_01082] Definition of EcucReferenceDef BswMNmChannelRef** d

**Description** This is a reference to the channel handle that this notification corresponds to.

**Post-build time** –

**[ECUC\_BswM\_00956] Definition of EcucParamConfContainerDef BswMNvMJob**

**Description** Indicates the current status of the multiblock job. The job is identified via BswMNvm

141 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

<span id="page-140-1"></span>Service. Possible values for this indication are the possible values of NvM\_Request

<span id="page-140-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

<span id="page-141-2"></span>NvmCancelWriteAll corresponds to multi block service NvM\_Cancel WriteAll NvmFirstInitAll corresponds to multi block service NvM\_FirstInit All NvmReadAll corresponds to multi block service NvM\_ReadAll NvmValidateAll corresponds to multi block service NvM\_Validate All

NvmWriteAll corresponds to multi block service NvM\_WriteAll

<span id="page-141-1"></span>block. Possible Values are: NvM\_RequestResultType NVM\_REQ\_OK NVM\_REQ\_ NOT\_OK NVM\_REQ\_PENDING NVM\_REQ\_INTEGRITY\_FAILED NVM\_REQ\_ BLOCK\_SKIPPED NVM\_REQ\_NV\_INVALIDATED NVM\_REQ\_CANCELED NVM\_

REQ\_REDUNDANCY\_FAILED NVM\_REQ\_RESTORED\_FROM\_ROM

VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Post-build time** –

**[ECUC\_BswM\_00890] Definition of EcucParamConfContainerDef BswMNvMRe-**

**Description** Via this Mode Request Source the NvM indicates the current status of the specified

142 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

**Parameter Name Multiplicity ECUC ID**

[BswMNvMBlockRef](#page-142-3) 1 [\[ECUC\\_BswM\\_00891\]](#page-142-4)

<span id="page-141-3"></span>**[ECUC\_BswM\_00957] Definition of EcucEnumerationParamDef BswMNvmSer-**

**vice** d

**Range**

c

**quest** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Parameter Name** BswMNvmService

**Multiplicity** 1

**Post-Build Variant Value** false

<span id="page-141-0"></span>**10.2.38 BswMNvMRequest**

**Container Name** BswMNvMRequest

**Parent Container** [BswMModeRequestSource](#page-121-1)

**Scope / Dependency** scope: local

**Value Configuration Class**

**Parent Container** [BswMNvMJobModeIndication](#page-140-1)

**Type** EcucEnumerationParamDef

**Description** Identifies the Nvm job which is related to the mode request.

VARIANT-POST-BUILD

<span id="page-142-4"></span>**[ECUC\_BswM\_00891] Definition of EcucReferenceDef BswMNvMBlockRef** d

**Description** This is a reference to the NvM Block Descriptor that the request corresponds to.

**Post-build time** –

**[ECUC\_BswM\_00989] Definition of EcucParamConfContainerDef BswMPartition**

**Description** This is a notification that an error occured because the partition containing the BswM

**[ECUC\_BswM\_01011] Definition of EcucParamConfContainerDef BswMSdClient**

143 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

<span id="page-142-2"></span>was restarted by the RTE. The Mode Users may lie in another (still running) partition. So the BswM has to be informed that the start of its partition is no normal startup but a restart of a single partition. This information can be used inside the Rules. This notification has to be used by the Restart Task of the particular partition.

<span id="page-142-3"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Type** Symbolic name reference to NvMBlockDescriptor

**Parameter Name** BswMNvMBlockRef **Parent Container** [BswMNvMRequest](#page-141-1)

**Multiplicity** 1

**Value Configuration Class**

c

**Restarted** d

**Configuration Parameters**

**No Included Parameters**

**No Included Containers**

**ServiceCurrentState** d

c

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-142-0"></span>**10.2.39 BswMPartitionRestarted**

**Container Name** BswMPartitionRestarted **Parent Container** [BswMEventRequestSource](#page-120-1)

<span id="page-142-1"></span>**10.2.40 BswMSdClientServiceCurrentState**

**Container Name** BswMSdClientServiceCurrentState **Parent Container** [BswMModeRequestSource](#page-121-1)

**Parameter Name** BswMSdClientMethodsRef

**Multiplicity** 1

**Value Configuration Class**

**Configuration Parameters**

**Included Parameters**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**sumedEventGroupCurrentState** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

**Ref** d

<span id="page-143-1"></span>(available/down).

**Parameter Name Multiplicity ECUC ID**

[BswMSdClientMethodsRef](#page-143-3) 1 [\[ECUC\\_BswM\\_01009\]](#page-143-4)

**Parent Container** [BswMSdClientServiceCurrentState,](#page-143-1) [BswMSdClientServiceModeRequest](#page-189-1)

**Post-build time** –

**[ECUC\_BswM\_01012] Definition of EcucParamConfContainerDef BswMSdCon-**

**Description** Used by Service Discovery to indicate current status of the EventHandler (requested/

144 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

**Description** This is a reference to a client service in the Sd module.

**Type** Symbolic name reference to SdClientService

<span id="page-143-0"></span>**10.2.41 BswMSdConsumedEventGroupCurrentState**

**Container Name** BswMSdConsumedEventGroupCurrentState

<span id="page-143-2"></span>released).

**Parameter Name Multiplicity ECUC ID**

[BswMSdConsumedEventGroupRef](#page-144-2) 1 [\[ECUC\\_BswM\\_01010\]](#page-144-3)

**Parent Container** [BswMModeRequestSource](#page-121-1)

**Description** Used by Service Discovery module to indicate current state of the Client Service

<span id="page-143-4"></span>**[ECUC\_BswM\_01009] Definition of EcucReferenceDef BswMSdClientMethods**

<span id="page-143-3"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

VARIANT-POST-BUILD

VARIANT-POST-BUILD

<span id="page-144-3"></span>**[ECUC\_BswM\_01010] Definition of EcucReferenceDef BswMSdConsumedEvent**

**Parent Container** [BswMSdConsumedEventGroupCurrentState,](#page-143-2) [BswMSdConsumedEventGroupMode](#page-190-1)

**Description** This is a reference to an eventGroup that is defined within a client service in the Sd

**Post-build time** –

**[ECUC\_BswM\_01013] Definition of EcucParamConfContainerDef BswMSdEvent**

**Description** Used by Service Discovery to indicate current status of the EventHandler (requested/

145 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Parameter Name** BswMSdConsumedEventGroupRef

<span id="page-144-2"></span>[Request](#page-190-1)

module.

**Type** Symbolic name reference to SdConsumedEventGroup

**No Included Containers**

**Multiplicity** 1

**Value Configuration Class**

**HandlerCurrentState** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-144-0"></span>**10.2.42 BswMSdEventHandlerCurrentState**

**Container Name** BswMSdEventHandlerCurrentState **Parent Container** [BswMModeRequestSource](#page-121-1)

<span id="page-144-1"></span>released).

**Parameter Name Multiplicity ECUC ID**

[BswMSdEventHandlerRef](#page-145-2) 1 [\[ECUC\\_BswM\\_01008\]](#page-145-3)

**GroupRef** d

c

c

<span id="page-145-1"></span>VARIANT-POST-BUILD

<span id="page-145-3"></span>**[ECUC\_BswM\_01008] Definition of EcucReferenceDef BswMSdEventHandlerRef**

**Description** This is a reference to an event handler that is defined within a server service in the Sd

**Post-build time** –

**[ECUC\_BswM\_01091] Definition of EcucParamConfContainerDef BswMSoAdSo**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Parameter Name** BswMSdEventHandlerRef

**Multiplicity** 1

**Value Configuration Class**

**ConModeChg** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-145-0"></span>**10.2.43 BswMSoAdSoConModeChg**

**Post-Build Variant Multiplicity** false

**Container Name** BswMSoAdSoConModeChg **Parent Container** [BswMModeRequestSource](#page-121-1)

**Parameter Name** BswMSoAdSocketIdRef **Parent Container** [BswMSoAdSoConModeChg](#page-145-1)

**Multiplicity** 1

**Description** This is an indication of the current state of the SoAd.

**Parameter Name Multiplicity ECUC ID**

**Type** Symbolic name reference to SoAdSocketConnection

[BswMSoAdSocketIdRef](#page-145-4) 1 [\[ECUC\\_BswM\\_01092\]](#page-145-5)

<span id="page-145-5"></span>**[ECUC\_BswM\_01092] Definition of EcucReferenceDef BswMSoAdSocketIdRef** d

**Description** This is a reference to the SoAd socket ID handle that the mode request corresponds to.

<span id="page-145-4"></span>5

146 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

**Parent Container** [BswMSdEventHandlerCurrentState](#page-144-1)

<span id="page-145-2"></span>module.

**Type** Symbolic name reference to SdEventHandler

d

c

VARIANT-POST-BUILD

<span id="page-146-1"></span>1 [\[ECUC\\_BswM\\_00893\]](#page-146-3)

4

**[ECUC\_BswM\_00892] Definition of EcucParamConfContainerDef BswMSwc**

<span id="page-146-3"></span>**[ECUC\_BswM\_00893] Definition of EcucForeignReferenceDef BswMSwcMode**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

<span id="page-146-2"></span>VARIANT-POST-BUILD

**Description** This is a mode switch notification associated with a RTE switch interface.

**Parameter Name Multiplicity ECUC ID**

**Parameter Name** BswMSwcModeNotificationModeDeclarationGroupPrototypeRef

**Description** This is a foreign reference to the ModeDeclarationGroupPrototype.

**Type** Foreign reference to MODE-DECLARATION-GROUP-PROTOTYPE

**Post-build time** –

147 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

**NotificationModeDeclarationGroupPrototypeRef** d

**Parent Container** [BswMSwcModeNotification](#page-146-1)

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Post-build time** –

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-146-0"></span>**10.2.44 BswMSwcModeNotification**

[BswMSwcModeNotificationModeDeclarationGroup](#page-146-2)

**Container Name** BswMSwcModeNotification **Parent Container** [BswMModeRequestSource](#page-121-1)

**Value Configuration Class**

**ModeNotification** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

[PrototypeRef](#page-146-2)

c

c

c

**[ECUC\_BswM\_00862] Definition of EcucParamConfContainerDef BswMSwc**

<span id="page-147-5"></span>**[ECUC\_BswM\_01046] Definition of EcucForeignReferenceDef BswMSwcMode**

dThe BswM shall only accept configurations where the VariableDataPrototype, which is referenced by a [BswMSwcModeRequest](#page-147-3), belongs to a SenderReceiverInterface.c

**[ECUC\_BswM\_01083] Definition of EcucParamConfContainerDef BswMSwitch**

148 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

<span id="page-147-4"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-147-0"></span>**10.2.45 BswMSwcModeRequest**

<span id="page-147-3"></span>**Container Name** BswMSwcModeRequest **Parent Container** [BswMModeRequestSource](#page-121-1)

**RequestVariableDataPrototypeRef** d

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

<span id="page-147-2"></span>**[SWS\_BswM\_00236]**

**AckNotification** d

**Parent Container** [BswMSwcModeRequest](#page-147-3)

*Upstream requirements:* [SRS\\_ModeMgm\\_09179](#page-21-2)

<span id="page-147-1"></span>**10.2.46 BswMSwitchAckNotification**

**Description** The source of the mode request is a SW Component.

**Parameter Name Multiplicity ECUC ID**

**Parameter Name** BswMSwcModeRequestVariableDataPrototypeRef

**Description** This is a reference to the VariableDataPrototype.

**Type** Foreign reference to VARIABLE-DATA-PROTOTYPE

[BswMSwcModeRequestVariableDataPrototypeRef](#page-147-4) 1 [\[ECUC\\_BswM\\_01046\]](#page-147-5)

**ModeRequest** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

<span id="page-148-2"></span>**Container Name** BswMSwitchAckNotification **Parent Container** [BswMEventRequestSource](#page-120-1)

**Parameter Name** BswMSwitchPortRef **Parent Container** [BswMSwitchAckNotification](#page-148-2)

**Type** Reference to [BswMSwitchPort](#page-205-1)

*Upstream requirements:* [SRS\\_ModeMgm\\_09179](#page-21-2)

*Upstream requirements:* [SRS\\_ModeMgm\\_09228](#page-22-1)

arbitrate the BswModeSwitchedAckEvent.c

**Multiplicity** 1

**Value Configuration Class**

<span id="page-148-0"></span>**[SWS\_BswM\_00284]**

<span id="page-148-1"></span>**[SWS\_BswM\_00285]**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

**Description** This is a notification that a mode transition has been completed.

[BswMSwitchPortRef](#page-148-3) 1 [\[ECUC\\_BswM\\_01084\]](#page-148-4)

<span id="page-148-4"></span>**[ECUC\_BswM\_01084] Definition of EcucReferenceDef BswMSwitchPortRef** d

**Post-build time** –

dFor [BswMSwitchAckNotification](#page-148-2), if the referenced [BswMSwitchPort](#page-205-1) is configured with [BswMModeSwitchInterfaceRef](#page-206-0) without a [BswMSchMModeDeclara](#page-206-1)[tionGroupRef](#page-206-1): This specifies a ModeSwitchedAckEvent, which the BswM shall create in its SWCD. The BswM shall create an associated runnable; the C definition of this

dFor [BswMSwitchAckNotification](#page-148-2), if the referenced [BswMSwitchPort](#page-205-1) is configured with [BswMSchMModeDeclarationGroupRef](#page-206-1): This specifies a BswModeSwitchedAckEvent, which the BswM shall create in its BSWMD. The BswM shall create an associated runnable; the C definition of this runnable/schedulable entity shall

149 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

runnable/schedulable entity shall arbitrate the ModeSwitchedAckEvent.c

<span id="page-148-3"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

VARIANT-POST-BUILD

**Parameter Name Multiplicity ECUC ID**

**Description** References the switch port which will receive the notification.

**[ECUC\_BswM\_01058] Definition of EcucParamConfContainerDef BswMTimer** d

**Description** This is a timer which can be used for time dependent rules. This mode request port can

• BSWM\_TIMER\_EXPIRED (The timer has expired)

**[ECUC\_BswM\_00806] Definition of EcucParamConfContainerDef BswMRule** d

**Description** Each instance of this container describes a BswM arbitration rule. The rule either

evaluated to True or False.

**Parameter Name Multiplicity ECUC ID**

[BswMNestedExecutionOnly](#page-150-4) 1 [\[ECUC\\_BswM\\_00935\]](#page-150-5) [BswMRuleInitState](#page-150-0) 1 [\[ECUC\\_BswM\\_00888\]](#page-150-6) [BswMRuleExpressionRef](#page-151-0) 1 [\[ECUC\\_BswM\\_00819\]](#page-151-1) [BswMRuleFalseActionList](#page-151-2) 0..1 [\[ECUC\\_BswM\\_00818\]](#page-151-3) [BswMRuleTrueActionList](#page-151-4) 0..1 [\[ECUC\\_BswM\\_00817\]](#page-151-5)

150 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

<span id="page-149-3"></span>be in one of three modes (depending on the state of the timer):

• BSWM\_TIMER\_STOPPED (intial) (The timer has been stopped by an action)

<span id="page-149-2"></span>consists of a simple mode condition or a more complex logical expression. This container also references the action lists that shall be invoked when the rule is

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

• BSWM\_TIMER\_STARTED (The timer has been started by an action)

<span id="page-149-0"></span>**10.2.47 BswMTimer**

**Configuration Parameters**

**No Included Parameters**

**No Included Containers**

<span id="page-149-1"></span>**10.2.48 BswMRule**

**Container Name** BswMRule **Parent Container** [BswMArbitration](#page-107-1)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

**Container Name** BswMTimer

**Parent Container** [BswMModeRequestSource](#page-121-1)

VARIANT-POST-BUILD

VARIANT-POST-BUILD

<span id="page-150-5"></span>**[ECUC\_BswM\_00935] Definition of EcucBooleanParamDef BswMNestedExecu-**

**Description** This parameter defines for its related Rule if the Rule is an Independent rule or a

**Post-build time** –

<span id="page-150-6"></span>**[ECUC\_BswM\_00888] Definition of EcucEnumerationParamDef BswMRuleInit**

**Description** This parameter is a part of the reset/initialization behavior of BswM. Action lists are

as changed at the first evaluation of the rule after initialization.

initialization of the BswM.

the rule is evaluated to false.

the rule is evaluated to true.

<span id="page-150-3"></span><span id="page-150-2"></span>BSWM\_FALSE – BSWM\_TRUE –

<span id="page-150-1"></span>BSWM\_UNDEFINED –

**Post-build time** –

151 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

false: an Independent rule, i.e. to be evaluated each time applicable (both as

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

standalone Rule driven by its own BswMModeRequestSource and when referenced by

true: a Subordinated rule, to be evaluated ONLY as a result of being referenced in one

<span id="page-150-0"></span>executed when the result of a rule evaluation have changed since the last evaluation. This parameter defines the "previous evaluation result" of a rule to be used after

If this parameter is set to BSWM\_UNDEFINED, the evaluation result is always treated

If this parameter is set to BSWM\_TRUE, the evaluation result is treated as changed if

If this parameter is set to BSWM\_FALSE, the evaluation result is treated as changed if

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

<span id="page-150-4"></span>Subordinate rule;

another Rule).

or more Action Lists.

**tionOnly** d

**Parameter Name** BswMNestedExecutionOnly

**Type** EcucBooleanParamDef

**Parent Container** [BswMRule](#page-149-2)

**Multiplicity** 1

**Value Configuration Class**

c

**State** d

**Range**

c

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** BswMRuleInitState **Parent Container** [BswMRule](#page-149-2)

**Type** EcucEnumerationParamDef

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

VARIANT-POST-BUILD

<span id="page-151-1"></span>**[ECUC\_BswM\_00819] Definition of EcucReferenceDef BswMRuleExpressionRef**

<span id="page-151-0"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Description** This is a reference to the logical expression that is evaluated for each rule.

**Post-build time** –

<span id="page-151-3"></span>**[ECUC\_BswM\_00818] Definition of EcucReferenceDef BswMRuleFalseActionList**

**Description** This is a reference to the action list that shall be executed when the rule is evaluated to

<span id="page-151-5"></span>**[ECUC\_BswM\_00817] Definition of EcucReferenceDef BswMRuleTrueActionList**

**Description** This is a reference to the action list that shall be executed when the rule is evaluated to

<span id="page-151-4"></span>5

152 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

**Parameter Name** BswMRuleExpressionRef

**Type** Reference to [BswMLogicalExpression](#page-108-1)

**Parent Container** [BswMRule](#page-149-2)

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [BswMRule](#page-149-2)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [BswMRule](#page-149-2)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true

**Parameter Name** BswMRuleTrueActionList

**Type** Reference to [BswMActionList](#page-200-1)

True

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** BswMRuleFalseActionList

**Type** Reference to [BswMActionList](#page-200-1)

<span id="page-151-2"></span>False

d

c

d

c

d

4

**[ECUC\_BswM\_00936] Definition of EcucParamConfContainerDef BswMDataType**

<span id="page-152-3"></span>**[ECUC\_BswM\_00937] Definition of EcucForeignReferenceDef BswMDataType**

**Post-build time** –

5

153 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

<span id="page-152-2"></span>VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-152-1"></span>**Post-build time** X VARIANT-POST-BUILD

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

<span id="page-152-0"></span>**10.2.49 BswMDataTypeMappingSets**

**Parent Container** [BswMConfig](#page-106-1)

**Container Name** BswMDataTypeMappingSets

**Parameter Name** BswMDataTypeMappingSetRef **Parent Container** [BswMDataTypeMappingSets](#page-152-1) **Description** Reference to DataTypeMappingSet.

**Type** Foreign reference to DATA-TYPE-MAPPING-SET

**Description** Collection of references to DataTypeMappingSet.

**Parameter Name Multiplicity ECUC ID**

[BswMDataTypeMappingSetRef](#page-152-2) 1..\* [\[ECUC\\_BswM\\_00937\]](#page-152-3)

**Multiplicity Configuration Class**

**Value Configuration Class**

**MappingSets** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**MappingSetRef** d

**Multiplicity** 1..\*

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

c

c

VARIANT-POST-BUILD

4

**[ECUC\_BswM\_00802] Definition of EcucParamConfContainerDef BswMMode**

**Description** This container includes all configuration sub-containers and parameters related to the mode control functionality of the BswM.

[BswMAction](#page-154-3) 0..\* Each container of this type defines an action. These actions can

[BswMRteModeRequestPort](#page-204-1) 0..\* This container defines a mode request port which the BswM may

[BswMSwitchPort](#page-205-1) 0..\* Represents an output mode-switch port to be generated by the

154 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

[BswMActionList](#page-200-1) 0..\* Each instance of this container defines an action list that is

<span id="page-153-1"></span>be part of one or several action lists.

also include other action lists.

its service description.

invoked based on the BswM Rules. An action list contains a list of numbered action items to be processed. An action list can

utilize to send a mode request to a SW-C which is acting as a mode-manager. If this container is referenced by a BswMRte ModeRequest, the BswM shall create a corresponding PPort in

BswM. If BswMModeSwitchInterfaceRef is configured then a PPortPrototype is generated in the SWCD. If BswMSchMMode DeclarationGroupRef is configured then a ModeDeclaration GroupPrototype is generated in the ProvidedModeGroups of the BSWMD. If both BswMModeSwitchInterfaceRef and BswMSch MModeDeclarationGroupRef are configured then an SwcBsw SynchronizedModeGroupPrototype is also generated in the BSWMD (see Chapter 6.11 of the BSW Module Description Template SWS and EXP ModemanagementGuide)..

**Post-build time** –

**Value Configuration Class**

c

**Control** d

**Configuration Parameters**

**No Included Parameters**

**Included Containers**

c

**Scope / Dependency** scope: local

<span id="page-153-0"></span>**10.2.50 BswMModeControl**

**Container Name** BswMModeControl **Parent Container** [BswMConfig](#page-106-1)

**Container Name Multiplicity Scope / Dependency**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

VARIANT-LINK-TIME, VARIANT-POST-BUILD

<span id="page-154-2"></span>which will be cleared (i.e. set to CLEAR state) when this action is

to block communication for a ComM Channel. ComM\_ CommunicationAllowed is called when this action is configured.

**[ECUC\_BswM\_00810] Definition of EcucParamConfContainerDef BswMAction** d

**Description** Each container of this type defines an action. These actions can be part of one or

**Link time** –

**Post-build time** –

[BswMAvailableActions](#page-154-2) 1 Choice container including the available actions to be used in the action lists.

<span id="page-154-4"></span>**[ECUC\_BswM\_00826] Definition of EcucChoiceContainerDef BswMAvailableAc-**

[BswMClearEventRequest](#page-157-2) 0..1 This container contains a reference to a BswMEventRequestPort

5

155 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

executed. [BswMComMAllowCom](#page-158-0) 0..1 This container includes all parameters for the action to allow or

**Description** Choice container including the available actions to be used in the action lists.

**Pre-compile time** X VARIANT-PRE-COMPILE,

<span id="page-154-3"></span>several action lists.

**Container Name Multiplicity Scope / Dependency**

**Container Name Multiplicity Scope / Dependency**

<span id="page-154-0"></span>**10.2.51 BswMAction**

**Container Name** BswMAction **Parent Container** [BswMModeControl](#page-153-1)

**Post-Build Variant Multiplicity** false

<span id="page-154-1"></span>**10.2.52 BswMAvailableActions**

**Choice Container Name** BswMAvailableActions

**Parent Container** [BswMAction](#page-154-3)

**Multiplicity Configuration Class**

**Configuration Parameters**

**No Included Parameters**

**Included Containers**

c

**tions** d

**No Included Parameters**

**Container Choices**

communication mode for a ComM Channel. ComM\_Limit ChannelToNoComMode is called when this action is configured.

Mode is called when this action is configured.

BswM and thus to start all affected EthSwtPorts.

The EthIf\_SwitchPortGroupRequestMode API is called when this

an exit from Flexray KeySlotOnlyMode. FrSM\_AllSlots is called

The IdsM\_BswM\_StateChanged API is called when this action is

J1939 Diagnostic Communication Managers network state for a J1939 node. J1939Dcm\_SetState is called when this action is

J1939 Request Managers network state for a J1939 node. J1939Rm\_SetState is called when this action is configured.

schedule table. LinSM\_ScheduleRequest is called when this

The configuration for the "network" parameter can be accessed via the reference LinSMComMNetworkHandleRef contained in the parent container LinSMChannel of the container referenced

disabling of Network Management communication. Disabling of NM communication can be requested by DCM. Nm\_Enable Communication or Nm\_DisableCommunication is called when

0..1 This container includes all parameters related to requesting a mode for the EthIfSwtPortGroup.

0..1 This container includes all parameters related to switching the

0..1 This container defines the action to switch the transmission state

activation state of core Halt.

communication mode for a ComM User. ComM\_RequestCom

disabling of deadline monitoring for one or several PDUs in

4

[BswMComMModeLimitation](#page-159-1) 0..1 This container includes all parameters related to a limitation of

[BswMComMModeSwitch](#page-160-1) 0..1 This container includes all parameters related to a switch of

[BswMCoreHaltMode](#page-162-0) 0..1 This container includes all parameters related to a switch of the

[BswMDeadlineMonitoringControl](#page-163-1) 0..1 This container includes all parameters related to enabling and

[BswMEcuMGoDownHaltPoll](#page-166-1) 0..1 This container defines the action to trigger the EcuM\_GoDown

[BswMEcuMStateSwitch](#page-168-1) 0..1 This container defines the action to switch a State of the ECU

[BswMEthIfStartAllPorts](#page-169-1) 0..1 This container defines the action to call EthIf\_StartAllPorts from

[BswMFrSMAllSlots](#page-171-1) 0..1 This container includes all parameter(s) for the action to request

executed.

of the IdsM

configured.

action is configured.

by BswMLinScheduleRef.

this action is configured.

[BswMJ1939DcmStateSwitch](#page-174-1) 0..1 This container includes all parameters related to a switch of the

[BswMJ1939RmStateSwitch](#page-176-1) 0..1 This container includes all parameters related to a switch of the

[BswMLinScheduleSwitch](#page-178-1) 0..1 This container includes all parameters related to a switch of LIN

[BswMNMControl](#page-179-1) 0..1 This container includes all parameters related to enabling and

5

156 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

[BswMEcuMSelectShutdownTarget](#page-166-2) 0..1 This container defines the shutdown target.

COM. [BswMEcuMDriverInitListBswM](#page-165-2) 0..1 This container defines the action to trigger an EcuM driver

initialization list.

State Manager.

action is executed.

when this action is executed.

Block State of the IdsM.

**Tags:** atp.Status=draft

HaltPoll from BswM.

**Container Name Multiplicity Scope / Dependency**

**Container Choices**

[BswMEthIfSwitchPortGroup](#page-170-2)

[BswMIdsMBlockStateChange](#page-172-1)

[BswMIdsMTransmissionState](#page-173-1)

[ChangeRequest](#page-173-1)

[RequestMode](#page-170-2)

[Request](#page-172-1)

disabling of routing of Routing Path Groups in the PDU Router. PduR\_EnableRouting or PduR\_DisableRouting is called when

to a SW-C which is acting as a mode-manager. RTE\_Write is

provides to the SW-C that need to be notified about the mode switch. RTE\_Switch is called when this action is configured.

provides to the SW-C that need to be notified about the mode switch. SchM\_Switch is called when this action is configured.

an client service of Sd. Sd\_ClientServiceSetState is called when

a consumed EventGroup of Sd. Sd\_ConsumedEventGroupSet

a server service of Sd. Sd\_ServerServiceSetState is called

The BswM will call Fw\_SetFirewallState() when this action is

the transmission mode an I-PDU to be sent by COM. Com\_ SwitchIpduTxMode is called when this action is configured.

an I-PDU to be sent by COM. Com\_TriggerIPDUSend is called

4

[BswMPduGroupSwitch](#page-181-0) 0..1 This container includes references to the PDU groups that shall

[BswMPduRouterControl](#page-183-1) 0..1 This container includes all parameters related to enabling and

[BswMRteModeRequest](#page-185-1) 0..1 This container defines a mode request that the BswM may send

[BswMRteStart](#page-186-3) 0..1 This container defines the action to call the Rte\_Start from Bsw M. [BswMRteStop](#page-186-4) 0..1 This container defines the action to call the Rte\_Stop from Bsw M. [BswMRteSwitch](#page-187-2) 0..1 This container defines a mode switch indication that the BswM

[BswMSchMSwitch](#page-188-1) 0..1 This container defines a mode switch indication that the BswM

[BswMSdServiceGroupSwitch](#page-193-1) 0..1 This container includes references to the SdServiceGroups that

[BswMSetFirewallState](#page-195-1) 0..1 This container includes parameters for switching the state of the Firewall.

[BswMSwitchIPduMode](#page-195-2) 0..1 This container includes all parameters related to the selection of

[BswMTimerControl](#page-197-1) 0..1 This container includes all parameters for the action to start or to stop a timer. [BswMTriggerIPduSend](#page-198-2) 0..1 This container includes all parameters related to the triggering of

[BswMUserCallout](#page-199-1) 0..1 This container includes all details needed for a user defined

157 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

function call.

executed.

**Tags:** atp.Status=draft

be enabled and disabled.

this action is configured.

this action is configured.

when this action is configured.

shall be enabled and disabled.

when this action is configured.

called when this action is configured.

0..1 This container includes all parameters related to the selection of

0..1 This container includes all parameters related to the selection of

0..1 This container includes all parameters related to the selection of

State is called when this action is configured.

**Container Name Multiplicity Scope / Dependency**

**Container Choices**

[BswMSdClientServiceMode](#page-189-1)

[BswMSdConsumedEventGroup](#page-190-1)

[BswMSdServerServiceMode](#page-191-1)

[Request](#page-189-1)

[Request](#page-191-1)

c

[ModeRequest](#page-190-1)

**[ECUC\_BswM\_01054] Definition of EcucParamConfContainerDef BswMClear**

**Description** This container contains a reference to a BswMEventRequestPort which will be cleared (i.e. set to CLEAR state) when this action is executed.

<span id="page-157-4"></span>**[ECUC\_BswM\_01055] Definition of EcucReferenceDef BswMClearEventRequest**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

<span id="page-157-3"></span>VARIANT-POST-BUILD

**Description** This parameter references the BswMEventRequestPort which will be cleared.

**Post-build time** –

**[ECUC\_BswM\_00909] Definition of EcucParamConfContainerDef BswMComMAl-**

158 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

**Parameter Name Multiplicity ECUC ID**

[BswMClearEventRequestPortRef](#page-157-3) 1 [\[ECUC\\_BswM\\_01055\]](#page-157-4)

<span id="page-157-0"></span>**10.2.53 BswMClearEventRequest**

<span id="page-157-2"></span>**Container Name** BswMClearEventRequest **Parent Container** [BswMAvailableActions](#page-154-2)

**Parameter Name** BswMClearEventRequestPortRef **Parent Container** [BswMClearEventRequest](#page-157-2)

**Type** Reference to [BswMEventRequestPort](#page-115-1)

**EventRequest** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-157-1"></span>**10.2.54 BswMComMAllowCom**

c

c

**lowCom** d

**PortRef** d

**Container Name** BswMComMAllowCom **Parent Container** [BswMAvailableActions](#page-154-2)

**Parameter Name** BswMComAllowed **Parent Container** [BswMComMAllowCom](#page-158-0)

**Type** EcucBooleanParamDef

**Parameter Name** BswMComMAllowChannelRef **Parent Container** [BswMComMAllowCom](#page-158-0)

<span id="page-158-3"></span>blocked.

**Type** Symbolic name reference to ComMChannel

CommunicationAllowed().

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

**nelRef** d

configured.

**Parameter Name Multiplicity ECUC ID**

[BswMComAllowed](#page-158-1) 1 [\[ECUC\\_BswM\\_00918\]](#page-158-2) [BswMComMAllowChannelRef](#page-158-3) 1 [\[ECUC\\_BswM\\_00912\]](#page-158-4)

**Description** This container includes all parameters for the action to allow or to block communication

<span id="page-158-2"></span>**[ECUC\_BswM\_00918] Definition of EcucBooleanParamDef BswMComAllowed** d

**Description** The parameter BswMComMAllowChannelRef refers to a channel which will allow or

**Post-build time** –

<span id="page-158-4"></span>**[ECUC\_BswM\_00912] Definition of EcucReferenceDef BswMComMAllowChan-**

**Description** This is a reference to the ComM Channel for which communication shall be allowed or

5

159 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

CommunicationAllowed().

<span id="page-158-1"></span>block communication using the function ComM\_CommunicationAllowed(). This parameter corresponds to the parameter "Allowed" of the function ComM\_

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

This reference corresponds to the parameter "Channel" of the function ComM\_

VARIANT-POST-BUILD

<span id="page-158-0"></span>for a ComM Channel. ComM\_CommunicationAllowed is called when this action is

VARIANT-POST-BUILD

4

**[ECUC\_BswM\_00908] Definition of EcucParamConfContainerDef BswMCom**

**Description** This container includes all parameters related to a limitation of communication mode

<span id="page-159-3"></span>**[ECUC\_BswM\_00910] Definition of EcucBooleanParamDef BswMComMLimit**

**Description** The function ComM\_LimitChannelToNoComMode() takes in this boolean parameter to limit the channel's com mode to no-com mode.

5

160 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

ChannelToNoComMode.

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-159-1"></span>for a ComM Channel. ComM\_LimitChannelToNoComMode is called when this action is

<span id="page-159-2"></span>This parameter corresponds to the parameter "Status" of the function ComM\_Limit

VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME,

**Post-build time** –

**Value Configuration Class**

**MModeLimitation** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Mode** d

c

**Scope / Dependency** scope: local

<span id="page-159-0"></span>**10.2.55 BswMComMModeLimitation**

**Container Name** BswMComMModeLimitation **Parent Container** [BswMAvailableActions](#page-154-2)

**Parameter Name** BswMComMLimitMode **Parent Container** [BswMComMModeLimitation](#page-159-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

configured.

**Parameter Name Multiplicity ECUC ID**

[BswMComMLimitMode](#page-159-2) 1 [\[ECUC\\_BswM\\_00910\]](#page-159-3) [BswMComMLimitChannelRef](#page-160-2) 1 [\[ECUC\\_BswM\\_00911\]](#page-160-3)

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

4

<span id="page-160-3"></span>**[ECUC\_BswM\_00911] Definition of EcucReferenceDef BswMComMLimitChannel**

**Description** This is a reference to the ComM channel for which the communication mode should be

**Post-build time** –

**[ECUC\_BswM\_00831] Definition of EcucParamConfContainerDef BswMCom**

**Description** This container includes all parameters related to a switch of communication mode for a

161 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

**Parameter Name Multiplicity ECUC ID**

[BswMComMRequestedMode](#page-161-1) 1 [\[ECUC\\_BswM\\_00840\]](#page-161-2) [BswMComMUserRef](#page-161-3) 1 [\[ECUC\\_BswM\\_00841\]](#page-161-4)

<span id="page-160-1"></span>ComM User. ComM\_RequestComMode is called when this action is configured.

This reference corresponds to the parameter "Channel" of the function ComM\_Limit

VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Post-build time** –

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**MModeSwitch** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-160-0"></span>**10.2.56 BswMComMModeSwitch**

**Container Name** BswMComMModeSwitch **Parent Container** [BswMAvailableActions](#page-154-2)

**Parameter Name** BswMComMLimitChannelRef **Parent Container** [BswMComMModeLimitation](#page-159-1)

<span id="page-160-2"></span>limited.

**Type** Symbolic name reference to ComMChannel

ChannelToNoComMode.

c

c

**Ref** d

VARIANT-POST-BUILD

VARIANT-POST-BUILD

<span id="page-161-2"></span>**[ECUC\_BswM\_00840] Definition of EcucEnumerationParamDef BswMComMRe-**

<span id="page-161-1"></span>This parameter corresponds to the parameter "ComMode" of the function ComM\_

–

<span id="page-161-3"></span>This reference corresponds to the parameter "User" of the function ComM\_Request

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Description** This parameter specifies if the requested communication mode.

RequestComMode.

BSWM\_COMM\_FULL\_ COMMUNICATION

BSWM\_COMM\_NO\_ COMMUNICATION

**Post-build time** –

<span id="page-161-4"></span>**[ECUC\_BswM\_00841] Definition of EcucReferenceDef BswMComMUserRef** d

**Description** This is a reference to the ComM User that is associated to the Communication channel for which the communication mode should be requested.

**Post-build time** –

**[ECUC\_BswM\_00970] Definition of EcucParamConfContainerDef BswMCoreHalt**

162 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

**questedMode** d

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** BswMComMUserRef **Parent Container** [BswMComMModeSwitch](#page-160-1)

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-161-0"></span>**10.2.57 BswMCoreHaltMode**

ComMode.

**Type** Symbolic name reference to ComMUser

**Value Configuration Class**

c

c

**Mode** d

**Parameter Name** BswMComMRequestedMode **Parent Container** [BswMComMModeSwitch](#page-160-1)

**Type** EcucEnumerationParamDef

**Range** –

**Container Name** BswMCoreHaltMode **Parent Container** [BswMAvailableActions](#page-154-2)

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**tionState** d

c

c

<span id="page-162-0"></span>Halt.

**Parameter Name** BswMCoreHaltActivationState

**Parent Container** [BswMCoreHaltMode](#page-162-0)

**Type** EcucStringParamDef

**Scope / Dependency** scope: local

**Parameter Name** BswMTargetCoreRef **Parent Container** [BswMCoreHaltMode](#page-162-0)

**Type** Reference to EcucCoreDefinition

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**Value Configuration Class**

**Parameter Name Multiplicity ECUC ID**

[BswMCoreHaltActivationState](#page-162-1) 1 [\[ECUC\\_BswM\\_00972\]](#page-162-2) [BswMTargetCoreRef](#page-162-3) 1 [\[ECUC\\_BswM\\_00971\]](#page-162-4)

**Description** This container includes all parameters related to a switch of the activation state of core

<span id="page-162-2"></span>**[ECUC\_BswM\_00972] Definition of EcucStringParamDef BswMCoreHaltActiva-**

**Description** Different possibilities are offered depending on the OS implementation and the CPU

**Pre-compile time** X All Variants

and subsequently different names.

**Link time** –

**Post-build time** –

<span id="page-162-4"></span>**[ECUC\_BswM\_00971] Definition of EcucReferenceDef BswMTargetCoreRef** d

**Description** This is a reference to the core on which the Core Halt process must be influenced.

**Post-build time** –

5

163 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

<span id="page-162-3"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

VARIANT-POST-BUILD

<span id="page-162-1"></span>HW. The HALT modes addressed by this parameter are defined as names (strings) in the OS implementation. Different implementation may implement different HALT modes

<span id="page-163-1"></span>4

**[ECUC\_BswM\_00830] Definition of EcucParamConfContainerDef BswMDeadline**

**Description** This container includes all parameters related to enabling and disabling of deadline monitoring for one or several PDUs in COM.

<span id="page-163-3"></span>**[ECUC\_BswM\_00852] Definition of EcucReferenceDef BswMDisabledDMPdu**

**Description** This is a reference to a PDU Group for which the Deadline Monitoring should be

Com\_DisableReceptionDM.

<span id="page-163-2"></span>disabled. This reference corresponds to the parameter "IpduGroupId" of the function

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

164 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

**Parameter Name Multiplicity ECUC ID**

[BswMDisabledDMPduGroupRef](#page-163-2) 0..\* [\[ECUC\\_BswM\\_00852\]](#page-163-3) [BswMEnabledDMPduGroupRef](#page-164-2) 0..\* [\[ECUC\\_BswM\\_00851\]](#page-164-3)

**Scope / Dependency** scope: local

**MonitoringControl** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**GroupRef** d

c

c

<span id="page-163-0"></span>**10.2.58 BswMDeadlineMonitoringControl**

**Container Name** BswMDeadlineMonitoringControl

**Parameter Name** BswMDisabledDMPduGroupRef **Parent Container** [BswMDeadlineMonitoringControl](#page-163-1)

**Type** Symbolic name reference to ComIPduGroup

**Parent Container** [BswMAvailableActions](#page-154-2)

c

<span id="page-164-2"></span>enabled. This reference corresponds to the parameter "IpduGroupId" of the function

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**[SWS\_BswM\_CONSTR\_00003]** dThe BswM shall reject configurations where a [BswMDeadlineMonitoringControl](#page-163-1) container has a [BswMDisabledDMP](#page-163-2)[duGroupRef](#page-163-2) and a [BswMEnabledDMPduGroupRef](#page-164-2) which reference the same PDU

dWhen a [BswMDeadlineMonitoringControl](#page-163-1) action is executed, the BswM shall call Com\_EnableReceptionDM for each [BswMEnabledDMPduGroupRef](#page-164-2), and call Com\_DisableReceptionDM for each [BswMDisabledDMPduGroupRef](#page-163-2). The order-

Note: If a strict ordering of the calls to Com\_EnableReceptionDM, or Com\_- DisableReceptionDM is required, then this can be achieved by configuring individual actions ([BswMDeadlineMonitoringControl](#page-163-1), each with just a single

**[ECUC\_BswM\_01064] Definition of EcucParamConfContainerDef BswMEcu**

165 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

<span id="page-164-3"></span>**[ECUC\_BswM\_00851] Definition of EcucReferenceDef BswMEnabledDMPdu**

**Description** This is a reference to a PDU Group for which the Deadline Monitoring should be

Com\_EnableReceptionDM.

**GroupRef** d

**Parameter Name** BswMEnabledDMPduGroupRef **Parent Container** [BswMDeadlineMonitoringControl](#page-163-1)

**Type** Symbolic name reference to ComIPduGroup

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

*Upstream requirements:* [SRS\\_ModeMgm\\_09241](#page-23-2)

BswM\*PduGroupRef) within an ordered action list.

<span id="page-164-0"></span>**10.2.59 BswMEcuMDriverInitListBswM**

ing of these calls to Com is undefined.c

**Multiplicity Configuration Class**

**Value Configuration Class**

<span id="page-164-1"></span>**[SWS\_BswM\_00274]**

**MDriverInitListBswM** d

c

Group.c

<span id="page-165-2"></span>**Container Name** BswMEcuMDriverInitListBswM **Parent Container** [BswMAvailableActions](#page-154-2)

**Parameter Name** BswMEcuMDriverInitListBswMRef **Parent Container** [BswMEcuMDriverInitListBswM](#page-165-2)

**Type** Reference to EcuMDriverInitListBswM

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Multiplicity** 1

**Value Configuration Class**

<span id="page-165-1"></span>**[SWS\_BswM\_00269]**

**DownHaltPoll** d

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

swM) which may then be called by the BswM.

*Upstream requirements:* [SRS\\_ModeMgm\\_09180](#page-22-0)

<span id="page-165-0"></span>**10.2.60 BswMEcuMGoDownHaltPoll**

(void) function which is provided by the EcuM.c

**BswMRef** d

c

c

**Description** This container defines the action to trigger an EcuM driver initialization list.

[BswMEcuMDriverInitListBswMRef](#page-165-3) 1 [\[ECUC\\_BswM\\_01065\]](#page-165-4)

<span id="page-165-4"></span>**[ECUC\_BswM\_01065] Definition of EcucReferenceDef BswMEcuMDriverInitList**

**Description** This is a reference to the EcuM EcuMDriverInitListBswM container which represents

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

<span id="page-165-3"></span>VARIANT-POST-BUILD

the driver init list to be triggered.

**Post-build time** –

The EcuM (flex) can be configured with driver initialization lists (EcuMDriverInitListB-

dWhen a [BswMEcuMDriverInitListBswM](#page-165-2) action is executed, the BswM shall call the EcuM\_AL\_DriverInitBswM\_<EcuMDriverInitListBswM.shortName>

**[ECUC\_BswM\_00963] Definition of EcucParamConfContainerDef BswMEcuMGo**

166 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

**Parameter Name Multiplicity ECUC ID**

<span id="page-166-1"></span>**Container Name** BswMEcuMGoDownHaltPoll **Parent Container** [BswMAvailableActions](#page-154-2)

**Parameter Name** BswMEcuMUserIdRef **Parent Container** [BswMEcuMGoDownHaltPoll](#page-166-1)

**Multiplicity** 1

**Value Configuration Class**

**lectShutdownTarget** d

**Configuration Parameters**

**Included Parameters**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-166-0"></span>**10.2.61 BswMEcuMSelectShutdownTarget**

**Container Name** BswMEcuMSelectShutdownTarget

**Description** This container defines the shutdown target.

**Parameter Name Multiplicity ECUC ID**

[BswMEcuMShutdownTarget](#page-167-0) 1 [\[ECUC\\_BswM\\_00993\]](#page-167-1) [BswMEcuMResetModeRef](#page-167-2) 0..1 [\[ECUC\\_BswM\\_00994\]](#page-167-3) [BswMEcuMSleepModeRef](#page-168-2) 0..1 [\[ECUC\\_BswM\\_00962\]](#page-168-3)

**Parent Container** [BswMAvailableActions](#page-154-2)

**Description** This is a reference to a EcuM UserId.

**Type** Symbolic name reference to EcuMFlexUserConfig

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

**Description** This container defines the action to trigger the EcuM\_GoDownHaltPoll from BswM.

<span id="page-166-4"></span>**[ECUC\_BswM\_00964] Definition of EcucReferenceDef BswMEcuMUserIdRef** d

**Post-build time** –

**[ECUC\_BswM\_00961] Definition of EcucParamConfContainerDef BswMEcuMSe-**

167 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

<span id="page-166-3"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

<span id="page-166-2"></span>VARIANT-POST-BUILD

**Parameter Name Multiplicity ECUC ID**

[BswMEcuMUserIdRef](#page-166-3) 1 [\[ECUC\\_BswM\\_00964\]](#page-166-4)

In case the configuration parameter BswMEcu MShutdownTarget is set to BSWM\_ECUM\_ SHUTDOWN\_TARGET\_RESET the

configuration parameter BswMEcuMResetMode Ref shall exist and contain a valid reference to a

In case the configuration parameter BswMEcu MShutdownTarget is set to BSWM\_ECUM\_ SHUTDOWN\_TARGET\_SLEEP the configuration parameter BswMEcuMSleepModeRef shall exist and contain a valid reference to a EcuM sleep

VARIANT-POST-BUILD

VARIANT-POST-BUILD

<span id="page-167-1"></span>**[ECUC\_BswM\_00993] Definition of EcucEnumerationParamDef BswMEcuMShut-**

**Description** This parameter contains the shutdown target that the BswM selects at the EcuM.

<span id="page-167-0"></span>–

EcuM reset mode.

mode.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

<span id="page-167-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

BSWM\_ECUM\_SHUTDOWN\_

BSWM\_ECUM\_SHUTDOWN\_

BSWM\_ECUM\_SHUTDOWN\_

**Post-build time** –

**Post-build time** –

5

168 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

<span id="page-167-3"></span>**[ECUC\_BswM\_00994] Definition of EcucReferenceDef BswMEcuMResetModeRef**

TARGET\_OFF

TARGET\_RESET

TARGET\_SLEEP

**No Included Containers**

**downTarget** d

**Range**

c

d

**Multiplicity** 1

**Post-Build Variant Value** false

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Parameter Name** BswMEcuMResetModeRef **Parent Container** [BswMEcuMSelectShutdownTarget](#page-166-2) **Description** This is a reference to a reset mode.

**Type** Symbolic name reference to EcuMResetMode

**Value Configuration Class**

**Parameter Name** BswMEcuMShutdownTarget **Parent Container** [BswMEcuMSelectShutdownTarget](#page-166-2)

**Type** EcucEnumerationParamDef

c

VARIANT-POST-BUILD

VARIANT-POST-BUILD

VARIANT-POST-BUILD

4

<span id="page-168-3"></span>**[ECUC\_BswM\_00962] Definition of EcucReferenceDef BswMEcuMSleepModeRef**

**Post-build time** –

**Post-build time** –

<span id="page-168-1"></span>**Post-build time** –

**[ECUC\_BswM\_01045] Definition of EcucParamConfContainerDef BswMEcu**

169 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

**Description** This container defines the action to switch a State of the ECU State Manager.

[BswMEcuMState](#page-169-2) 1 [\[ECUC\\_BswM\\_01044\]](#page-169-3)

**Parameter Name Multiplicity ECUC ID**

**Value Configuration Class**

c

d

c

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-168-0"></span>**10.2.62 BswMEcuMStateSwitch**

**Container Name** BswMEcuMStateSwitch **Parent Container** [BswMAvailableActions](#page-154-2)

**Multiplicity Configuration Class**

**Value Configuration Class**

**MStateSwitch** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Parameter Name** BswMEcuMSleepModeRef **Parent Container** [BswMEcuMSelectShutdownTarget](#page-166-2) **Description** This is a reference to a sleep mode.

**Type** Symbolic name reference to EcuMSleepMode

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

<span id="page-168-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

VARIANT-POST-BUILD

<span id="page-169-3"></span>**[ECUC\_BswM\_01044] Definition of EcucEnumerationParamDef BswMEcuMState**

**Description** This parameter corresponds to the parameter "State" of the function EcuM\_ SetState ().

–

–

–

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

<span id="page-169-2"></span>BSWM\_ECUM\_STATE\_POST\_

BSWM\_ECUM\_STATE\_

BSWM\_ECUM\_STATE\_

SHUTDOWN

STARTUP

BSWM\_ECUM\_STATE\_RUN –

BSWM\_ECUM\_STATE\_SLEEP –

**Post-build time** –

**[ECUC\_BswM\_01088] Definition of EcucParamConfContainerDef BswMEthIf**

**Description** This container defines the action to call EthIf\_StartAllPorts from BswM and thus to start

170 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

<span id="page-169-1"></span>all affected EthSwtPorts.

c

d

**Range**

c

c

**Parameter Name** BswMEcuMState **Parent Container** [BswMEcuMStateSwitch](#page-168-1)

**Type** EcucEnumerationParamDef

RUN

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-169-0"></span>**10.2.63 BswMEthIfStartAllPorts**

**Container Name** BswMEthIfStartAllPorts **Parent Container** [BswMAvailableActions](#page-154-2)

**Value Configuration Class**

**StartAllPorts** d

**Configuration Parameters**

**No Included Parameters**

**No Included Containers**

<span id="page-170-1"></span>**[SWS\_BswM\_00286]**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Mode** d

**Range**

*Upstream requirements:* [SRS\\_ModeMgm\\_09180](#page-22-0)

**SwitchPortGroupRequestMode** d

**Parent Container** [BswMAvailableActions](#page-154-2)

**Parameter Name** BswMEthTrcvMode

**Type** EcucEnumerationParamDef

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**Parent Container** [BswMEthIfSwitchPortGroupRequestMode](#page-170-2)

**Description** This parameter contains the mode which will be requested.

BSWM\_ETH\_MODE\_ACTIVE\_ WITH\_WAKEUP\_REQUEST

**Post-build time** –

5

171 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

<span id="page-170-0"></span>**10.2.64 BswMEthIfSwitchPortGroupRequestMode**

**Container Name** BswMEthIfSwitchPortGroupRequestMode

<span id="page-170-2"></span>PortGroup.

**Parameter Name Multiplicity ECUC ID**

[BswMEthTrcvMode](#page-170-3) 1 [\[ECUC\\_BswM\\_01070\]](#page-170-4) [BswMEthIfSwitchPortGroupRef](#page-171-2) 1 [\[ECUC\\_BswM\\_01069\]](#page-171-3)

dIf the action [BswMEthIfStartAllPorts](#page-169-1) is configured, the function EthIf\_Star-

**[ECUC\_BswM\_01068] Definition of EcucParamConfContainerDef BswMEthIf**

**Description** This container includes all parameters related to requesting a mode for the EthIfSwt

<span id="page-170-4"></span>**[ECUC\_BswM\_01070] Definition of EcucEnumerationParamDef BswMEthTrcv**

<span id="page-170-3"></span>BSWM\_ETH\_MODE\_ACTIVE enable the port group

BSWM\_ETH\_MODE\_DOWN disable the port group

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

Enable the port group and request to trigger a

VARIANT-POST-BUILD

wake-up on the network.

The EthIf\_SwitchPortGroupRequestMode API is called when this action is executed.

tAllPorts(void) shall be called by the BswM when the action is executed.c

VARIANT-POST-BUILD

4

<span id="page-171-3"></span>**[ECUC\_BswM\_01069] Definition of EcucReferenceDef BswMEthIfSwitchPort**

**Description** This is a reference to the Ethernet Interface Switch Port Group which will receive the

**Post-build time** –

**[ECUC\_BswM\_01037] Definition of EcucParamConfContainerDef BswMFrSMAll**

**Description** This container includes all parameter(s) for the action to request an exit from Flexray

172 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

**Parameter Name Multiplicity ECUC ID**

[BswMFrSMAllSlotsNetworkHandleRef](#page-172-2) 1 [\[ECUC\\_BswM\\_01038\]](#page-172-3)

<span id="page-171-1"></span>KeySlotOnlyMode. FrSM\_AllSlots is called when this action is executed.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant Value** true

<span id="page-171-0"></span>**10.2.65 BswMFrSMAllSlots**

**Container Name** BswMFrSMAllSlots **Parent Container** [BswMAvailableActions](#page-154-2)

**Scope / Dependency** scope: local

**Value Configuration Class**

**Parameter Name** BswMEthIfSwitchPortGroupRef

**Parent Container** [BswMEthIfSwitchPortGroupRequestMode](#page-170-2)

<span id="page-171-2"></span>request.

**Type** Symbolic name reference to EthIfSwitchPortGroup

c

c

**Slots** d

c

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**GroupRef** d

<span id="page-172-2"></span>VARIANT-POST-BUILD

<span id="page-172-3"></span>**[ECUC\_BswM\_01038] Definition of EcucReferenceDef BswMFrSMAllSlotsNet-**

**Description** This references the FlexRay cluster. The reference corresponds to the parameter "NetworkHandle" of the function FrSM\_AllSlots.

**Post-build time** –

<span id="page-172-4"></span>**[ECUC\_BswM\_01089] Definition of EcucParamConfContainerDef BswMIds**

**Description** This container includes all parameters related to switching the Block State of the IdsM.

173 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

<span id="page-172-1"></span>The IdsM\_BswM\_StateChanged API is called when this action is executed.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Parameter Name** BswMFrSMAllSlotsNetworkHandleRef

**Type** Symbolic name reference to ComMChannel

<span id="page-172-0"></span>**10.2.66 BswMIdsMBlockStateChangeRequest**

**Container Name** BswMIdsMBlockStateChangeRequest

**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

[BswMIdsMBlockStateChangeRequestRef](#page-173-2) 1 [\[ECUC\\_BswM\\_01090\]](#page-173-3)

**Parent Container** [BswMAvailableActions](#page-154-2)

**Parent Container** [BswMFrSMAllSlots](#page-171-1)

**Multiplicity** 1

**Value Configuration Class**

c

d

c

**Post-Build Variant Value** false

**MBlockStateChangeRequest**

*Status:* DRAFT

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Scope / Dependency** scope: local

**workHandleRef** d

<span id="page-173-2"></span><span id="page-173-1"></span>VARIANT-POST-BUILD

<span id="page-173-3"></span>**[ECUC\_BswM\_01090] Definition of EcucReferenceDef BswMIdsMBlockState**

**Description** This is a reference to the Block State, that shall be set as current Block State of the Ids

**Post-build time** –

<span id="page-173-4"></span>**[ECUC\_BswM\_01095] Definition of EcucParamConfContainerDef BswMIds**

174 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

**Description** This container defines the action to switch the transmission state of the IdsM

[BswMIdsMTransmissionRequestedState](#page-174-2) 1 [\[ECUC\\_BswM\\_01096\]](#page-174-3)

M. This reference corresponds to the parameter "state" of the function IdsM\_BswM\_

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Parameter Name** BswMIdsMBlockStateChangeRequestRef **Parent Container** [BswMIdsMBlockStateChangeRequest](#page-172-1)

**Type** Symbolic name reference to IdsMBlockState

<span id="page-173-0"></span>**10.2.67 BswMIdsMTransmissionStateChangeRequest**

**Container Name** BswMIdsMTransmissionStateChangeRequest

**Parameter Name Multiplicity ECUC ID**

StateChanged. **Tags:** atp.Status=draft

**ChangeRequestRef**

**Multiplicity** 1

**Value Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**MTransmissionStateChangeRequest** d

**Parent Container** [BswMAvailableActions](#page-154-2)

*Status:* DRAFT

d

c

VARIANT-POST-BUILD

<span id="page-174-3"></span>**[ECUC\_BswM\_01096] Definition of EcucEnumerationParamDef BswMIdsMTrans-**

<span id="page-174-2"></span>–

<span id="page-174-1"></span>Communication Managers network state for a J1939 node. J1939Dcm\_SetState is

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Description** This parameter describes the transmission enable/disable state for IdsM

BSWM\_IDSM\_TRANSMISSION\_

BSWM\_IDSM\_TRANSMISSION\_

**Post-build time** –

**[ECUC\_BswM\_01032] Definition of EcucParamConfContainerDef Bsw**

**Description** This container includes all parameters related to a switch of the J1939 Diagnostic

175 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

called when this action is configured.

[BswMJ1939DcmRequestedState](#page-175-0) 1 [\[ECUC\\_BswM\\_01035\]](#page-175-1) [BswMJ1939DcmChannelRef](#page-175-2) 1 [\[ECUC\\_BswM\\_01033\]](#page-175-3) [BswMJ1939DcmNodeRef](#page-176-2) 1 [\[ECUC\\_BswM\\_01034\]](#page-176-3)

**Parameter Name Multiplicity ECUC ID**

**missionRequestedState** d

**Multiplicity** 1

**Post-Build Variant Value** false

<span id="page-174-0"></span>**10.2.68 BswMJ1939DcmStateSwitch**

**Container Name** BswMJ1939DcmStateSwitch **Parent Container** [BswMAvailableActions](#page-154-2)

**MJ1939DcmStateSwitch** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Value Configuration Class**

**Scope / Dependency**

c

**Parameter Name** BswMIdsMTransmissionRequestedState **Parent Container** [BswMIdsMTransmissionStateChangeRequest](#page-173-1)

**Range** –

STATE\_OFF

STATE\_ON

**Type** EcucEnumerationParamDef

VARIANT-POST-BUILD

VARIANT-POST-BUILD

Communication Manager and corresponds to the parameter "newState" of the function

<span id="page-175-0"></span>–

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

<span id="page-175-2"></span>provides access to the unique channel index value in ComMChannelId.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

This reference corresponds to the parameter "channel" of the function J1939Dcm\_Set

<span id="page-175-1"></span>**[ECUC\_BswM\_01035] Definition of EcucEnumerationParamDef BswMJ1939Dcm**

**Description** This parameter describes the communication state of the J1939 Diagnostic

J1939Dcm\_SetState.

OFFLINE **Range** –

ONLINE

BSWM\_J1939DCM\_STATE\_

BSWM\_J1939DCM\_STATE\_

**Post-build time** –

<span id="page-175-3"></span>**[ECUC\_BswM\_01033] Definition of EcucReferenceDef BswMJ1939DcmChannel**

**Description** This reference points to the unique channel defined by the ComMChannel and

**Post-build time** –

176 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

**RequestedState** d

**Multiplicity** 1

**Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

**Value Configuration Class**

c

c

**Ref** d

**Parameter Name** BswMJ1939DcmRequestedState **Parent Container** [BswMJ1939DcmStateSwitch](#page-174-1)

**Type** EcucEnumerationParamDef

**Parameter Name** BswMJ1939DcmChannelRef **Parent Container** [BswMJ1939DcmStateSwitch](#page-174-1)

State.

**Type** Symbolic name reference to ComMChannel

VARIANT-POST-BUILD

<span id="page-176-3"></span>**[ECUC\_BswM\_01034] Definition of EcucReferenceDef BswMJ1939DcmNodeRef**

**Description** This reference points to a J1939NmNode and provides access to the unique J1939Nm

**Post-build time** –

**[ECUC\_BswM\_00998] Definition of EcucParamConfContainerDef BswMJ1939Rm**

**Description** This container includes all parameters related to a switch of the J1939 Request

action is configured.

**Parameter Name Multiplicity ECUC ID**

[BswMJ1939RmRequestedState](#page-177-0) 1 [\[ECUC\\_BswM\\_01002\]](#page-177-1) [BswMJ1939RmChannelRef](#page-177-2) 1 [\[ECUC\\_BswM\\_01000\]](#page-177-3) [BswMJ1939RmNodeRef](#page-178-2) 1 [\[ECUC\\_BswM\\_01001\]](#page-178-3)

177 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

J1939Dcm\_SetState.

**Type** Symbolic name reference to J1939NmNode

<span id="page-176-2"></span>NodeId.This reference corresponds to the parameter "node" of the function

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

<span id="page-176-1"></span>Managers network state for a J1939 node. J1939Rm\_SetState is called when this

**Parameter Name** BswMJ1939DcmNodeRef **Parent Container** [BswMJ1939DcmStateSwitch](#page-174-1)

**Multiplicity** 1

**Value Configuration Class**

**StateSwitch** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-176-0"></span>**10.2.69 BswMJ1939RmStateSwitch**

**Container Name** BswMJ1939RmStateSwitch **Parent Container** [BswMAvailableActions](#page-154-2)

d

c

VARIANT-POST-BUILD

VARIANT-POST-BUILD

<span id="page-177-1"></span>**[ECUC\_BswM\_01002] Definition of EcucEnumerationParamDef BswMJ1939Rm**

**Description** This parameter describes the communication state of the J1939 Request Manager and

BSWM\_J1939RM\_STATE\_

BSWM\_J1939RM\_STATE\_

**Post-build time** –

<span id="page-177-3"></span>**[ECUC\_BswM\_01000] Definition of EcucReferenceDef BswMJ1939RmChannel**

**Description** This reference points to the unique channel defined by the ComMChannel and

**Post-build time** –

178 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

OFFLINE **Range** –

ONLINE

corresponds to the parameter "new state" of the function J1939Rm\_SetState.

<span id="page-177-0"></span>–

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

<span id="page-177-2"></span>provides access to the unique channel index value in ComMChannelId.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

This reference corresponds to the parameter "channel" of the function J1939Rm\_Set

**RequestedState** d

**Multiplicity** 1

**Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

**Value Configuration Class**

c

c

**Ref** d

**Parameter Name** BswMJ1939RmRequestedState **Parent Container** [BswMJ1939RmStateSwitch](#page-176-1)

**Type** EcucEnumerationParamDef

**Parameter Name** BswMJ1939RmChannelRef **Parent Container** [BswMJ1939RmStateSwitch](#page-176-1)

State.

**Type** Symbolic name reference to ComMChannel

VARIANT-POST-BUILD

<span id="page-178-3"></span>**[ECUC\_BswM\_01001] Definition of EcucReferenceDef BswMJ1939RmNodeRef** d

**Description** This reference points to a J1939NmNode and provides access to the unique J1939Nm

**Post-build time** –

**[ECUC\_BswM\_00827] Definition of EcucParamConfContainerDef BswMLin**

**Description** This container includes all parameters related to a switch of LIN schedule table. Lin

container referenced by BswMLinScheduleRef.

179 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

**Parameter Name Multiplicity ECUC ID**

[BswMLinScheduleRef](#page-179-2) 1 [\[ECUC\\_BswM\\_00842\]](#page-179-3)

<span id="page-178-1"></span>SM\_ScheduleRequest is called when this action is configured.

The configuration for the "network" parameter can be accessed via the reference Lin SMComMNetworkHandleRef contained in the parent container LinSMChannel of the

This reference corresponds to the parameter "node" of the function J1939Rm\_Set

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Parameter Name** BswMJ1939RmNodeRef **Parent Container** [BswMJ1939RmStateSwitch](#page-176-1)

**Multiplicity** 1

**Value Configuration Class**

**ScheduleSwitch** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-178-0"></span>**10.2.70 BswMLinScheduleSwitch**

**Container Name** BswMLinScheduleSwitch **Parent Container** [BswMAvailableActions](#page-154-2)

<span id="page-178-2"></span>NodeId.

State.

**Type** Symbolic name reference to J1939NmNode

<span id="page-179-3"></span>**[ECUC\_BswM\_00842] Definition of EcucReferenceDef BswMLinScheduleRef** d

**[ECUC\_BswM\_00837] Definition of EcucParamConfContainerDef BswMNMCon-**

**Description** This container includes all parameters related to enabling and disabling of Network

180 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

action is configured.

**Parameter Name Multiplicity ECUC ID**

[BswMNMAction](#page-180-1) 1 [\[ECUC\\_BswM\\_00838\]](#page-180-2) [BswMComMNetworkHandleRef](#page-180-3) 1 [\[ECUC\\_BswM\\_00999\]](#page-180-4)

<span id="page-179-2"></span>This reference corresponds to the parameter "schedule" of the function LinSM\_

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-179-1"></span>Management communication. Disabling of NM communication can be requested by DCM. Nm\_EnableCommunication or Nm\_DisableCommunication is called when this

**Description** This is a reference to the LIN schedule table that the LIN SM shall change to.

ScheduleRequest.

**Type** Symbolic name reference to LinSMSchedule

**Parameter Name** BswMLinScheduleRef **Parent Container** [BswMLinScheduleSwitch](#page-178-1)

**Multiplicity** 1

**Post-Build Variant Value** true

<span id="page-179-0"></span>**10.2.71 BswMNMControl**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Scope / Dependency** scope: local

**Container Name** BswMNMControl **Parent Container** [BswMAvailableActions](#page-154-2)

**Value Configuration Class**

c

**trol** d

VARIANT-POST-BUILD

VARIANT-POST-BUILD

<span id="page-180-2"></span>**[ECUC\_BswM\_00838] Definition of EcucEnumerationParamDef BswMNMAction**

**Description** This parameter specifies if the communication of the corresponding NM channel should

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

<span id="page-180-3"></span>provides access to the unique channel index value in ComMChannelId.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

EnableCommunication and Nm\_DisableCommunication.

This reference corresponds to the parameter "NetworkHandle" of the function Nm\_

BSWM\_NM\_ENABLE –

**Post-build time** –

<span id="page-180-4"></span>**[ECUC\_BswM\_00999] Definition of EcucReferenceDef BswMComMNetworkHan-**

**Description** This reference points to the unique channel defined by the ComMChannel and

**Post-build time** –

**[ECUC\_BswM\_00828] Definition of EcucParamConfContainerDef BswMPdu**

181 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

<span id="page-180-1"></span>be enabled or disabled.

d

c

c

**dleRef** d

**Parameter Name** BswMNMAction **Parent Container** [BswMNMControl](#page-179-1)

**Type** EcucEnumerationParamDef

**Parameter Name** BswMComMNetworkHandleRef

**Type** Symbolic name reference to ComMChannel

**Parent Container** [BswMNMControl](#page-179-1)

**Multiplicity** 1

**Value Configuration Class**

**GroupSwitch** d

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-180-0"></span>**10.2.72 BswMPduGroupSwitch**

**Range** BSWM\_NM\_DISABLE –

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Container Name** BswMPduGroupSwitch **Parent Container** [BswMAvailableActions](#page-154-2)

**Parameter Name** BswMPduGroupSwitchReinit **Parent Container** [BswMPduGroupSwitch](#page-181-0)

**Type** EcucBooleanParamDef

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** BswMDisabledPduGroupRef **Parent Container** [BswMPduGroupSwitch](#page-181-0)

**Multiplicity Configuration Class**

**Value Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**SwitchReinit** d

c

c

**Ref** d

<span id="page-181-0"></span>disabled.

**Parameter Name Multiplicity ECUC ID**

[BswMPduGroupSwitchReinit](#page-181-1) 0..1 [\[ECUC\\_BswM\\_00913\]](#page-181-2) [BswMDisabledPduGroupRef](#page-181-3) 0..\* [\[ECUC\\_BswM\\_00850\]](#page-181-4) [BswMEnabledPduGroupRef](#page-182-1) 0..\* [\[ECUC\\_BswM\\_00849\]](#page-182-2)

**Description** This container includes references to the PDU groups that shall be enabled and

<span id="page-181-2"></span>**[ECUC\_BswM\_00913] Definition of EcucBooleanParamDef BswMPduGroup**

**Description** This parameter defines if the data of the I-PDU, the shadow buffers of included signal

<span id="page-181-1"></span>groups, etc. are reinitialized when a PDU Group is started. This parameter corresponds to the parameter "initialize" of the function Com\_IpduGroupStart.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

corresponds to the parameter "IpduGroupId" of the function Com\_IpduGroupStop.

<span id="page-181-4"></span>**[ECUC\_BswM\_00850] Definition of EcucReferenceDef BswMDisabledPduGroup**

<span id="page-181-3"></span>5

182 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

**Description** This is a reference to a PDU Group that should be disabled. This reference

4

<span id="page-182-2"></span>**[ECUC\_BswM\_00849] Definition of EcucReferenceDef BswMEnabledPduGroup**

**Description** This is a reference to a PDU Group that should be enabled. This reference

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-182-1"></span>corresponds to the parameter "IpduGroupId" of the function Com\_IpduGroupStart.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**[SWS\_BswM\_CONSTR\_00004]** dThe BswM shall reject configurations where a [BswMPduGroupSwitch](#page-181-0) container has a [BswMDisabledPduGroupRef](#page-181-3) and a

dWhen a [BswMPduGroupSwitch](#page-181-0) action is executed, the BswM shall call Com\_IpduGroupStart for each [BswMEnabledPduGroupRef](#page-182-1), and call Com\_IpduGroup-Stop for each [BswMDisabledPduGroupRef](#page-181-3). The ordering of these calls to Com is

183 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

[BswMEnabledPduGroupRef](#page-182-1) which reference the same PDU Group.c

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

*Upstream requirements:* [SRS\\_ModeMgm\\_09176](#page-21-12)

**Multiplicity Configuration Class**

**Value Configuration Class**

<span id="page-182-0"></span>**[SWS\_BswM\_00273]**

undefined.c

**Parameter Name** BswMEnabledPduGroupRef **Parent Container** [BswMPduGroupSwitch](#page-181-0)

**Type** Symbolic name reference to ComIPduGroup

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

**Ref** d

**Type** Symbolic name reference to ComIPduGroup

Note: If a strict ordering of the calls to Com\_IpduGroupStart, or Com\_IpduGroup-Stop is required, then this can be achieved by configuring individual actions ([BswM-](#page-181-0)[PduGroupSwitch](#page-181-0), each with just a single BswM\*PduGroupRef) within an ordered

**[ECUC\_BswM\_00853] Definition of EcucParamConfContainerDef BswMPdu**

**Description** This container includes all parameters related to enabling and disabling of routing of

Routing is called when this action is configured.

<span id="page-183-3"></span>**[ECUC\_BswM\_00854] Definition of EcucEnumerationParamDef BswMPduRouter**

**Description** This parameter specifies if the routing of the corresponding PDU should be enabled or

184 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

BSWM\_PDUR\_ENABLE –

**Parameter Name Multiplicity ECUC ID**

[BswMPduRouterAction](#page-183-2) 1 [\[ECUC\\_BswM\\_00854\]](#page-183-3) [BswMPduRouterDisableInitBuffer](#page-184-0) 0..1 [\[ECUC\\_BswM\\_01036\]](#page-184-1) [BswMPduRoutingPathGroupRef](#page-184-2) 1..\* [\[ECUC\\_BswM\\_00855\]](#page-184-3)

<span id="page-183-1"></span>Routing Path Groups in the PDU Router. PduR\_EnableRouting or PduR\_Disable

action list.

**RouterControl** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

**Action** d

<span id="page-183-0"></span>**10.2.73 BswMPduRouterControl**

**Container Name** BswMPduRouterControl **Parent Container** [BswMAvailableActions](#page-154-2)

**Parameter Name** BswMPduRouterAction **Parent Container** [BswMPduRouterControl](#page-183-1)

**Type** EcucEnumerationParamDef

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

<span id="page-183-2"></span>disabled.

**Range** BSWM\_PDUR\_DISABLE –

<span id="page-184-1"></span>**[ECUC\_BswM\_01036] Definition of EcucBooleanParamDef BswMPduRouterDis-**

**Description** When BswMPduRouterAction is set to BSWM\_PDUR\_DISABLE and this parameter is

<span id="page-184-3"></span>**[ECUC\_BswM\_00855] Definition of EcucReferenceDef BswMPduRoutingPath**

**Description** This is a reference to the PDU Routing Path Group for which the routing in the PDU Router should be enabled or disabled.

and PduR\_DisableRouting.

**Type** Symbolic name reference to PduRRoutingPathGroup

"initialize" set to true, otherwise false.

<span id="page-184-0"></span>set to true, then the call to PduR\_DisableRouting will be invoked with parameter

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-184-2"></span>This reference corresponds to the parameter "id" of the function PduR\_EnableRouting

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

185 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

**ableInitBuffer** d

**Parameter Name** BswMPduRouterDisableInitBuffer

**Parent Container** [BswMPduRouterControl](#page-183-1)

**Type** EcucBooleanParamDef

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** BswMPduRoutingPathGroupRef

**Parent Container** [BswMPduRouterControl](#page-183-1)

**Multiplicity** 1..\*

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

**GroupRef** d

**[ECUC\_BswM\_01021] Definition of EcucParamConfContainerDef BswMRteMode**

**Description** This container defines a mode request that the BswM may send to a SW-C which is

<span id="page-185-3"></span>**[ECUC\_BswM\_01024] Definition of EcucForeignReferenceDef BswMRequested**

<span id="page-185-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

VARIANT-POST-BUILD

**Description** This is a foreign reference to the Mode Declaration used for the mode request

**Post-build time** –

<span id="page-185-5"></span>**[ECUC\_BswM\_01023] Definition of EcucReferenceDef BswMRteModeRequest**

<span id="page-185-4"></span>5

186 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

**Parameter Name Multiplicity ECUC ID**

[BswMRequestedModeRef](#page-185-2) 1 [\[ECUC\\_BswM\\_01024\]](#page-185-3) [BswMRteModeRequestPortRef](#page-185-4) 1 [\[ECUC\\_BswM\\_01023\]](#page-185-5)

<span id="page-185-1"></span>acting as a mode-manager. RTE\_Write is called when this action is configured.

<span id="page-185-0"></span>**10.2.74 BswMRteModeRequest**

**Container Name** BswMRteModeRequest **Parent Container** [BswMAvailableActions](#page-154-2)

**Parameter Name** BswMRequestedModeRef **Parent Container** [BswMRteModeRequest](#page-185-1)

**Type** Foreign reference to MODE-DECLARATION

**Multiplicity** 1

**Multiplicity** 1

**Post-Build Variant Value** false

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** BswMRteModeRequestPortRef **Parent Container** [BswMRteModeRequest](#page-185-1)

**Description** This is a reference to a BswMRteModeRequestPort.

**Type** Reference to [BswMRteModeRequestPort](#page-204-1)

**Request** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

**PortRef** d

**ModeRef** d

VARIANT-POST-BUILD

4

**[ECUC\_BswM\_01073] Definition of EcucParamConfContainerDef BswMRteStart**

dIf the action [BswMRteStart](#page-186-3) is configured, the function Rte\_Start(void) shall be

**[ECUC\_BswM\_01074] Definition of EcucParamConfContainerDef BswMRteStop**

187 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

**Description** This container defines the action to stop the Rte from BswM

**Description** This container defines the action to start the Rte from BswM.

<span id="page-186-3"></span>**Post-build time** –

**Value Configuration Class**

<span id="page-186-0"></span>**10.2.75 BswMRteStart**

**Configuration Parameters**

**No Included Parameters**

**No Included Containers**

<span id="page-186-2"></span>**[SWS\_BswM\_00271]**

<span id="page-186-1"></span>**10.2.76 BswMRteStop**

**Configuration Parameters**

**No Included Parameters**

<span id="page-186-4"></span>**Container Name** BswMRteStop

**Parent Container** [BswMAvailableActions](#page-154-2)

c

d

c

d

**Scope / Dependency** scope: local

**Container Name** BswMRteStart **Parent Container** [BswMAvailableActions](#page-154-2)

*Upstream requirements:* [SRS\\_ModeMgm\\_09178](#page-21-1)

called by the BswM when the action is executed.c

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**No Included Containers**

<span id="page-187-1"></span>**[SWS\_BswM\_00272]**

<span id="page-187-0"></span>**10.2.77 BswMRteSwitch**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Container Name** BswMRteSwitch **Parent Container** [BswMAvailableActions](#page-154-2)

**Parameter Name** BswMRteSwitchPortRef **Parent Container** [BswMRteSwitch](#page-187-2)

**Type** Reference to [BswMSwitchPort](#page-205-1)

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**Description** This is a reference to the BswMSwitchPort.

**Switch** d

*Upstream requirements:* [SRS\\_ModeMgm\\_09178](#page-21-1)

called by the BswM when the action is executed.c

dIf the action [BswMRteStop](#page-186-4) is configured, the function Rte\_Stop(void) shall be

**[ECUC\_BswM\_00803] Definition of EcucParamConfContainerDef BswMRte**

**Description** This container defines a mode switch indication that the BswM provides to the SW-C

<span id="page-187-4"></span>**[ECUC\_BswM\_00952] Definition of EcucReferenceDef BswMRteSwitchPortRef** d

**Post-build time** –

5

188 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

<span id="page-187-3"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

VARIANT-POST-BUILD

is configured.

**Parameter Name Multiplicity ECUC ID**

[BswMRteSwitchPortRef](#page-187-3) 1 [\[ECUC\\_BswM\\_00952\]](#page-187-4) [BswMSwitchedMode](#page-188-2) 1 [\[ECUC\\_BswM\\_00896\]](#page-188-3)

<span id="page-187-2"></span>that need to be notified about the mode switch. RTE\_Switch is called when this action

c

VARIANT-POST-BUILD

4

<span id="page-188-3"></span>**[ECUC\_BswM\_00896] Definition of EcucForeignReferenceDef BswMSwitched**

**Description** This parameter contains the integer value that corresponds to a certain mode in a

**Post-build time** –

**[ECUC\_BswM\_00899] Definition of EcucParamConfContainerDef BswMSch**

**Description** This container defines a mode switch indication that the BswM provides to the SW-C

189 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

is configured.

**Parameter Name Multiplicity ECUC ID**

[BswMSchMSwitchedMode](#page-189-2) 1 [\[ECUC\\_BswM\\_00901\]](#page-189-3) [BswMSchMSwitchPortRef](#page-189-4) 1 [\[ECUC\\_BswM\\_01080\]](#page-189-5)

<span id="page-188-1"></span>that need to be notified about the mode switch. SchM\_Switch is called when this action

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

<span id="page-188-2"></span>Mode Declaration Group.

**Type** Foreign reference to MODE-DECLARATION

**Scope / Dependency** scope: local

**Parameter Name** BswMSwitchedMode **Parent Container** [BswMRteSwitch](#page-187-2)

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

<span id="page-188-0"></span>**10.2.78 BswMSchMSwitch**

**Container Name** BswMSchMSwitch **Parent Container** [BswMAvailableActions](#page-154-2)

**Scope / Dependency** scope: local

c

c

**MSwitch** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Mode** d

VARIANT-POST-BUILD

VARIANT-POST-BUILD

<span id="page-189-3"></span>**[ECUC\_BswM\_00901] Definition of EcucForeignReferenceDef BswMSch**

**Description** This parameter contains the integer value that corresponds to a certain mode in a

**Post-build time** –

**Post-build time** –

**[ECUC\_BswM\_00974] Definition of EcucParamConfContainerDef BswMSdClient**

**Description** This container includes all parameters related to the selection of an client service of Sd.

190 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

<span id="page-189-1"></span>Sd\_ClientServiceSetState is called when this action is configured.

<span id="page-189-5"></span>**[ECUC\_BswM\_01080] Definition of EcucReferenceDef BswMSchMSwitchPortRef**

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

<span id="page-189-4"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

<span id="page-189-2"></span>Mode Declaration Group.

**Type** Foreign reference to MODE-DECLARATION

**MSwitchedMode** d

**Value Configuration Class**

c

d

c

**Multiplicity** 1

**Multiplicity** 1

**Value Configuration Class**

**ServiceModeRequest** d

**Configuration Parameters**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** BswMSchMSwitchPortRef **Parent Container** [BswMSchMSwitch](#page-188-1)

**Type** Reference to [BswMSwitchPort](#page-205-1)

<span id="page-189-0"></span>**10.2.79 BswMSdClientServiceModeRequest**

**Container Name** BswMSdClientServiceModeRequest

**Parent Container** [BswMAvailableActions](#page-154-2)

**Description** This is a reference to the BswMSwitchPort.

**Parameter Name** BswMSchMSwitchedMode **Parent Container** [BswMSchMSwitch](#page-188-1)

Client service shall be requested

VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Included Parameters**

**No Included Containers**

**ServiceState** d

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**sumedEventGroupModeRequest** d

**Configuration Parameters**

**Parent Container** [BswMAvailableActions](#page-154-2)

**Value Configuration Class**

c

c

**Parameter Name Multiplicity ECUC ID**

**Parameter Name** BswMSdClientServiceState **Parent Container** [BswMSdClientServiceModeRequest](#page-189-1)

**Type** EcucEnumerationParamDef

below container [BswMSdClientServiceCurrentState.](#page-143-1)

<span id="page-190-0"></span>**10.2.80 BswMSdConsumedEventGroupModeRequest**

**Container Name** BswMSdConsumedEventGroupModeRequest

configured.

<span id="page-190-2"></span>requested.

RELEASED

REQUESTED

[BswMSdClientServiceState](#page-190-2) 1 [\[ECUC\\_BswM\\_01016\]](#page-190-3) [BswMSdClientMethodsRef](#page-190-4) 1 [\[ECUC\\_BswM\\_01009\]](#page-143-4)

<span id="page-190-3"></span>**[ECUC\_BswM\_01016] Definition of EcucEnumerationParamDef BswMSdClient**

**Description** This parameter specifies if the corresponding client service shall be released or

BSWM\_SD\_CLIENT\_SERVICE\_

BSWM\_SD\_CLIENT\_SERVICE\_

**Post-build time** –

<span id="page-190-4"></span>For parameter table [\[ECUC\\_BswM\\_01009\]](#page-143-4) [BswMSdClientMethodsRef,](#page-143-3) see definition

**[ECUC\_BswM\_01004] Definition of EcucParamConfContainerDef BswMSdCon-**

**Description** This container includes all parameters related to the selection of a consumed Event

191 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

<span id="page-190-1"></span>Group of Sd. Sd\_ConsumedEventGroupSetState is called when this action is

**Range** Client service shall be released

<span id="page-191-2"></span>Event group shall be requested.

VARIANT-POST-BUILD

**Included Parameters**

**No Included Containers**

**sumedEventGroupState** d

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**ServiceModeRequest** d

**Configuration Parameters**

c

c

**Parameter Name Multiplicity ECUC ID**

**Parameter Name** BswMSdConsumedEventGroupState

**Type** EcucEnumerationParamDef

<span id="page-191-0"></span>**10.2.81 BswMSdServerServiceModeRequest**

**Container Name** BswMSdServerServiceModeRequest

**Parent Container** [BswMAvailableActions](#page-154-2)

**Parent Container** [BswMSdConsumedEventGroupModeRequest](#page-190-1)

or requested.

BSWM\_SD\_CONSUMED\_ EVENTGROUP\_RELEASED **Range** Event group shall be released.

> BSWM\_SD\_CONSUMED\_ EVENTGROUP\_REQUESTED

definition below container [BswMSdConsumedEventGroupCurrentState.](#page-143-2)

**Post-build time** –

<span id="page-191-4"></span>For parameter table [\[ECUC\\_BswM\\_01010\]](#page-144-3) [BswMSdConsumedEventGroupRef,](#page-144-2) see

**[ECUC\_BswM\_01005] Definition of EcucParamConfContainerDef BswMSdServer**

**Description** This container includes all parameters related to the selection of a server service of Sd.

192 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

<span id="page-191-1"></span>Sd\_ServerServiceSetState is called when this action is configured.

[BswMSdConsumedEventGroupState](#page-191-2) 1 [\[ECUC\\_BswM\\_01017\]](#page-191-3) [BswMSdConsumedEventGroupRef](#page-191-4) 1 [\[ECUC\\_BswM\\_01010\]](#page-144-3)

<span id="page-191-3"></span>**[ECUC\_BswM\_01017] Definition of EcucEnumerationParamDef BswMSdCon-**

**Description** This parameter specifies if the corresponding consumed event group shall be released

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

<span id="page-192-0"></span>Server service shall be down.

VARIANT-POST-BUILD

VARIANT-POST-BUILD

**Included Parameters**

**No Included Containers**

**ServiceState** d

**Multiplicity** 1

**Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

**Value Configuration Class**

c

c

c

**Ref** d

**Parameter Name Multiplicity ECUC ID**

**Parameter Name** BswMSdServerServiceState **Parent Container** [BswMSdServerServiceModeRequest](#page-191-1)

**Type** EcucEnumerationParamDef

**Parameter Name** BswMSdServerMethodsRef

**Parent Container** [BswMSdServerServiceModeRequest](#page-191-1)

**Description** This is a reference to a server service in the Sd module.

**Type** Symbolic name reference to SdServerService

[BswMSdServerServiceState](#page-192-0) 1 [\[ECUC\\_BswM\\_01015\]](#page-192-1) [BswMSdServerMethodsRef](#page-192-2) 1 [\[ECUC\\_BswM\\_01007\]](#page-192-3)

<span id="page-192-1"></span>**[ECUC\_BswM\_01015] Definition of EcucEnumerationParamDef BswMSdServer**

**Description** This parameter specifies if the corresponding server service shall be down or available.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

<span id="page-192-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

BSWM\_SD\_SERVER\_SERVICE\_

BSWM\_SD\_SERVER\_SERVICE\_

**Post-build time** –

**Post-build time** –

193 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

<span id="page-192-3"></span>**[ECUC\_BswM\_01007] Definition of EcucReferenceDef BswMSdServerMethods**

**Range** Server service shall be available.

AVAILABLE

DOWN

**[ECUC\_BswM\_01077] Definition of EcucParamConfContainerDef BswMSdSer-**

**Description** This container includes references to the SdServiceGroups that shall be enabled and

<span id="page-193-3"></span>**[ECUC\_BswM\_01078] Definition of EcucReferenceDef BswMDisabledSdService**

**Description** This is a reference to a SdServiceGroup that should be disabled. This reference

<span id="page-193-2"></span>corresponds to the parameter "ServiceGroupId" of the function Sd\_ServiceGroupStop.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

194 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

<span id="page-193-0"></span>**10.2.82 BswMSdServiceGroupSwitch**

**Container Name** BswMSdServiceGroupSwitch **Parent Container** [BswMAvailableActions](#page-154-2)

**Parameter Name** BswMDisabledSdServiceGroupRef **Parent Container** [BswMSdServiceGroupSwitch](#page-193-1)

**Type** Symbolic name reference to SdServiceGroup

<span id="page-193-1"></span>disabled.

**Parameter Name Multiplicity ECUC ID**

[BswMDisabledSdServiceGroupRef](#page-193-2) 0..\* [\[ECUC\\_BswM\\_01078\]](#page-193-3) [BswMEnabledSdServiceGroupRef](#page-194-2) 0..\* [\[ECUC\\_BswM\\_01079\]](#page-194-3)

**viceGroupSwitch** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**GroupRef** d

c

c

<span id="page-194-2"></span>corresponds to the parameter "ServiceGroupId" of the function Sd\_ServiceGroupStart.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**[SWS\_BswM\_CONSTR\_00005]** dThe BswM shall reject configurations where a [BswMSdServiceGroupSwitch](#page-193-1) container has a [BswMDisabledSdService-](#page-193-2)[GroupRef](#page-193-2) and a [BswMEnabledSdServiceGroupRef](#page-194-2) which reference the same Sd-

dWhen a [BswMSdServiceGroupSwitch](#page-193-1) action is executed, the BswM shall call Sd\_- ServiceGroupStart for each [BswMEnabledSdServiceGroupRef](#page-194-2), and call Sd\_- ServiceGroupStop for each [BswMDisabledSdServiceGroupRef](#page-193-2). The ordering

Note: If a strict ordering of the calls to Sd\_ServiceGroupStart or Sd\_Service-GroupStop is required, then this can be achieved by configuring individual actions ([BswMSdServiceGroupSwitch](#page-193-1), each with just a single BswM\*ServiceGroupRef)

**[ECUC\_BswM\_01094] Definition of EcucParamConfContainerDef BswMSetFire-**

195 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

<span id="page-194-3"></span>**[ECUC\_BswM\_01079] Definition of EcucReferenceDef BswMEnabledSdService**

**Description** This is a reference to a SdServiceGroup that should be enabled. This reference

**Parameter Name** BswMEnabledSdServiceGroupRef **Parent Container** [BswMSdServiceGroupSwitch](#page-193-1)

**Type** Symbolic name reference to SdServiceGroup

**GroupRef** d

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

*Upstream requirements:* [SRS\\_ModeMgm\\_09180](#page-22-0)

**Multiplicity Configuration Class**

**Value Configuration Class**

ServiceGroup.c

<span id="page-194-1"></span>**[SWS\_BswM\_00280]**

of these calls to Sd is undefined.

within an ordered action list.c

**wallState**

d

*Status:* DRAFT

<span id="page-194-0"></span>**10.2.83 BswMSetFirewallState**

c

**Container Name** BswMSetFirewallState **Parent Container** [BswMAvailableActions](#page-154-2)

**Parameter Name** BswMFirewallStateRef **Parent Container** [BswMSetFirewallState](#page-195-1)

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

<span id="page-195-0"></span>**10.2.84 BswMSwitchIPduMode**

**Container Name** BswMSwitchIPduMode **Parent Container** [BswMAvailableActions](#page-154-2)

configured.

**Value Configuration Class**

**Description** Reference to the Firewall State that is activated.

**Type** Symbolic name reference to FirewallState

<span id="page-195-3"></span>**Tags:** atp.Status=draft

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

*Status:* DRAFT

c

d

c

**IPduMode** d

**Configuration Parameters**

**Description** This container includes parameters for switching the state of the Firewall.

[BswMFirewallStateRef](#page-195-3) 1 [\[ECUC\\_BswM\\_00145\]](#page-195-4)

<span id="page-195-4"></span>**[ECUC\_BswM\_00145] Definition of EcucReferenceDef BswMFirewallStateRef**

**Tags:** atp.Status=draft

**Parameter Name Multiplicity ECUC ID**

<span id="page-195-1"></span>The BswM will call Fw\_SetFirewallState() when this action is executed.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**[ECUC\_BswM\_00958] Definition of EcucParamConfContainerDef BswMSwitch**

**Description** This container includes all parameters related to the selection of the transmission mode

196 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

<span id="page-195-2"></span>an I-PDU to be sent by COM. Com\_SwitchIpduTxMode is called when this action is

**Included Parameters**

**No Included Containers**

**ModeValue** d

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**Scope / Dependency** scope: local

**Value Configuration Class**

c

c

d

c

**Parameter Name Multiplicity ECUC ID**

**Parameter Name** BswMSwitchIPduModeValue **Parent Container** [BswMSwitchIPduMode](#page-195-2)

**Type** EcucBooleanParamDef

**Parameter Name** BswMSwitchIPduModeRef **Parent Container** [BswMSwitchIPduMode](#page-195-2)

TxMode.

**Type** Symbolic name reference to ComIPdu

TxMode.

[BswMSwitchIPduModeValue](#page-196-0) 1 [\[ECUC\\_BswM\\_00960\]](#page-196-1) [BswMSwitchIPduModeRef](#page-196-2) 1 [\[ECUC\\_BswM\\_00959\]](#page-196-3)

<span id="page-196-1"></span>**[ECUC\_BswM\_00960] Definition of EcucBooleanParamDef BswMSwitchIPdu**

**Description** This parameter defines which transmission mode shall be selected during this call.

<span id="page-196-3"></span>**[ECUC\_BswM\_00959] Definition of EcucReferenceDef BswMSwitchIPduModeRef**

197 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

**Description** This is a reference to an I-PDU for which the transmission mode shall be set.

<span id="page-196-0"></span>This parameter corresponds to the parameter "Mode" of the function Com\_SwitchIpdu

<span id="page-196-2"></span>This reference corresponds to the parameter "PduId" of the function Com\_SwitchIpdu

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**[ECUC\_BswM\_01059] Definition of EcucParamConfContainerDef BswMTimer**

<span id="page-197-3"></span>**[ECUC\_BswM\_01060] Definition of EcucEnumerationParamDef BswMTimerAc-**

**Description** This container includes all parameters for the action to start or to stop a timer.

[BswMTimerAction](#page-197-2) 1 [\[ECUC\\_BswM\\_01060\]](#page-197-3) [BswMTimerValue](#page-197-4) 0..1 [\[ECUC\\_BswM\\_01061\]](#page-197-5) [BswMTimerRef](#page-198-1) 1 [\[ECUC\\_BswM\\_01062\]](#page-198-3)

**Description** Specify the action for the timer. The timer can be started or stopped.

<span id="page-197-6"></span><span id="page-197-2"></span>BSWM\_TIMER\_STOP –

**Post-build time** –

<span id="page-197-5"></span>**[ECUC\_BswM\_01061] Definition of EcucFloatParamDef BswMTimerValue** d

**Description** Specify the timer value (in seconds) that is used when the timer is started.

<span id="page-197-4"></span>5

198 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

VARIANT-POST-BUILD

**Parameter Name Multiplicity ECUC ID**

<span id="page-197-0"></span>**10.2.85 BswMTimerControl**

<span id="page-197-1"></span>**Container Name** BswMTimerControl **Parent Container** [BswMAvailableActions](#page-154-2)

**Parameter Name** BswMTimerAction **Parent Container** [BswMTimerControl](#page-197-1)

**Type** EcucEnumerationParamDef

**Default value** [BSWM\\_TIMER\\_START](#page-197-6)

**Range** BSWM\_TIMER\_START –

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** BswMTimerValue **Parent Container** [BswMTimerControl](#page-197-1)

**Multiplicity** 0..1

**Value Configuration Class**

**Control** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

**tion** d

VARIANT-POST-BUILD

VARIANT-POST-BUILD

4

**Post-build time** –

<span id="page-198-3"></span>**[ECUC\_BswM\_01062] Definition of EcucReferenceDef BswMTimerRef** d

**Post-build time** –

**[ECUC\_BswM\_00906] Definition of EcucParamConfContainerDef BswMTrigger**

**Description** This container includes all parameters related to the triggering of an I-PDU to be sent

199 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

**Parameter Name Multiplicity ECUC ID**

[BswMTriggeredIPduRef](#page-199-2) 1..\* [\[ECUC\\_BswM\\_00907\]](#page-199-3)

<span id="page-198-2"></span>by COM. Com\_TriggerIPDUSend is called when this action is configured.

**Description** Specify the Timer for which the timer action shall be executed.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

<span id="page-198-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Type** EcucFloatParamDef

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** BswMTimerRef **Parent Container** [BswMTimerControl](#page-197-1)

**Type** Reference to [BswMTimer](#page-149-3)

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-198-0"></span>**10.2.86 BswMTriggerIPduSend**

**Container Name** BswMTriggerIPduSend **Parent Container** [BswMAvailableActions](#page-154-2)

**Value Configuration Class**

c

c

**IPduSend** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

<span id="page-199-2"></span>This reference corresponds to the parameter "PduId" of the function Com\_Trigger

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-199-1"></span>**Post-build time** X VARIANT-POST-BUILD

**[ECUC\_BswM\_00834] Definition of EcucParamConfContainerDef BswMUserCall-**

200 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

**Description** This container includes all details needed for a user defined function call.

[BswMUserCalloutFunction](#page-200-2) 1 [\[ECUC\\_BswM\\_00843\]](#page-200-3)

**Parameter Name Multiplicity ECUC ID**

<span id="page-199-3"></span>**[ECUC\_BswM\_00907] Definition of EcucReferenceDef BswMTriggeredIPduRef** d

**Description** This is a reference to an I-PDU that should be triggered for transmission.

IPDUSend.

**Type** Symbolic name reference to ComIPdu

**Parameter Name** BswMTriggeredIPduRef **Parent Container** [BswMTriggerIPduSend](#page-198-2)

**Multiplicity** 1..\*

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Container Name** BswMUserCallout **Parent Container** [BswMAvailableActions](#page-154-2)

<span id="page-199-0"></span>**10.2.87 BswMUserCallout**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Multiplicity Configuration Class**

**Value Configuration Class**

c

**out** d

c

<span id="page-200-2"></span>parameters are specified during configuration time, and cannot be changed during run

Example usage can be: Actions to initialize other BSW modules Action to call NvM\_

<span id="page-200-3"></span>**[ECUC\_BswM\_00843] Definition of EcucStringParamDef BswMUserCalloutFunc-**

**Description** This parameter specifies the complete function call including all parameters. The

ReadAll() Action to call NvM\_WriteAll()

**Link time** –

**Post-build time** –

**[ECUC\_BswM\_00809] Definition of EcucParamConfContainerDef BswMAction**

**Description** Each instance of this container defines an action list that is invoked based on the BswM

action list can also include other action lists.

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

[BswMActionListExecution](#page-201-2) 1 [\[ECUC\\_BswM\\_00894\]](#page-201-5) [BswMActionListPriority](#page-201-1) 0..1 [\[ECUC\\_BswM\\_01076\]](#page-201-6)

[BswMActionListItem](#page-202-0) 1..\* This container defines an item in an action list.

201 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

<span id="page-200-1"></span>Rules. An action list contains a list of numbered action items to be processed. An

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

time. Any return values passed by the callout will be ignored.

**Pre-compile time** X All Variants

**tion** d

c

**List** d

**Parameter Name** BswMUserCalloutFunction **Parent Container** [BswMUserCallout](#page-199-1)

**Type** EcucStringParamDef

**Scope / Dependency** scope: local

**Container Name** BswMActionList **Parent Container** [BswMModeControl](#page-153-1)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Value** false

<span id="page-200-0"></span>**10.2.88 BswMActionList**

**Value Configuration Class**

<span id="page-201-5"></span>**[ECUC\_BswM\_00894] Definition of EcucEnumerationParamDef BswMActionList**

**Description** This parameter controls if the corresponding action list shall be executed every time the

**Post-build time** –

<span id="page-201-6"></span>**[ECUC\_BswM\_01076] Definition of EcucIntegerParamDef BswMActionListPrior-**

**Description** This controls the order of execution, in the case when multiple action lists are executed

**Post-build time** –

**[ECUC\_BswM\_00823] Definition of EcucParamConfContainerDef BswMAction**

202 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

Zero (0) is lowest priority, and 255 is highest priority.

<span id="page-201-2"></span>rule is evaluated or only when the result of the evaluation changes. This parameter does not have an effect when this action list is executed within another action list.

BSWM\_CONDITION Action list shall be executed every time the rule is evaluated.

<span id="page-201-3"></span>BSWM\_TRIGGER Action list shall be executed every time the result

<span id="page-201-1"></span>during a single mode control cycle. Highest priority action list will be executed first.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

<span id="page-201-4"></span>of the evaluation changes.

VARIANT-POST-BUILD

VARIANT-POST-BUILD

**Execution** d

**Range**

c

**ity** d

c

**ListItem** d

**Parameter Name** BswMActionListExecution

**Type** EcucEnumerationParamDef

**Parent Container** [BswMActionList](#page-200-1)

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** BswMActionListPriority **Parent Container** [BswMActionList](#page-200-1)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** 0 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-201-0"></span>**10.2.89 BswMActionListItem**

**Value Configuration Class**

<span id="page-202-0"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Container Name** BswMActionListItem **Parent Container** [BswMActionList](#page-200-1)

**Parameter Name** BswMAbortOnFail **Parent Container** [BswMActionListItem](#page-202-0)

**Type** EcucBooleanParamDef

**Parameter Name** BswMActionListItemIndex **Parent Container** [BswMActionListItem](#page-202-0)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

**Index** d

**Description** This container defines an item in an action list.

**Parameter Name Multiplicity ECUC ID**

[BswMAbortOnFail](#page-202-2) 1 [\[ECUC\\_BswM\\_00902\]](#page-202-3) [BswMActionListItemIndex](#page-202-1) 1 [\[ECUC\\_BswM\\_00824\]](#page-202-4) [BswMReportFailRuntimeErrorId](#page-203-0) 0..1 [\[ECUC\\_BswM\\_01050\]](#page-203-1) [BswMActionListItemRef](#page-203-2) 1 [\[ECUC\\_BswM\\_00825\]](#page-203-3)

<span id="page-202-3"></span>**[ECUC\_BswM\_00902] Definition of EcucBooleanParamDef BswMAbortOnFail** d

**Description** This parameter defines if the execution of the action list shall be aborted if this specific

<span id="page-202-4"></span>**[ECUC\_BswM\_00824] Definition of EcucIntegerParamDef BswMActionListItem**

**Description** This parameter defines the index of the action in the action list. It is used define in which order the actions shall be performed.

<span id="page-202-1"></span>5

203 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

NOT\_OK as a possible return value.

<span id="page-202-2"></span>action returns E\_NOT\_OK. Note that this is only applicable for actions that have E\_

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

4

<span id="page-203-1"></span>**[ECUC\_BswM\_01050] Definition of EcucIntegerParamDef BswMReportFailRun-**

**Description** If this parameter is configured, and this specific action returns E\_NOT\_OK, the BswM

the value configured in this parameter.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-203-0"></span>will report a Det Runtime Error. The ErrorId reported in the Runtime Error is given by

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-203-3"></span>**[ECUC\_BswM\_00825] Definition of EcucChoiceReferenceDef BswMActionList**

**Description** The action item can either be an atomic action or a reference to another action list or

5

204 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

**Type** Choice reference to [ [BswMAction,](#page-154-3) [BswMActionList,](#page-200-1) [BswMRule](#page-149-2) ]

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** BswMReportFailRuntimeErrorId

**Parent Container** [BswMActionListItem](#page-202-0)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 128 .. 255 **Default value** 128 **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**Parameter Name** BswMActionListItemRef **Parent Container** [BswMActionListItem](#page-202-0)

<span id="page-203-2"></span>rule.

**Value Configuration Class**

**timeErrorId** d

c

c

**ItemRef** d

4

**[ECUC\_BswM\_01022] Definition of EcucParamConfContainerDef BswMRteMode**

**Description** This container defines a mode request port which the BswM may utilize to send a mode

**Link time** –

**Post-build time** –

[BswMRteModeRequestPortInterfaceRef](#page-204-2) 0..1 [\[ECUC\\_BswM\\_01025\]](#page-204-3) [BswMRteModeRequestVariableDataPrototypeSRRef](#page-205-2) 0..1 [\[ECUC\\_BswM\\_01057\]](#page-205-3)

<span id="page-204-3"></span>**[ECUC\_BswM\_01025] Definition of EcucInstanceReferenceDef BswMRteMode**

**Description** This is an instance reference to the variable data prototype used for the mode request.

<span id="page-204-2"></span>5

205 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

**Link time** –

SW-COMPONENT-PROTOTYPE\* PORT-PROTOTYPE

**Type** Instance reference to VARIABLE-DATA-PROTOTYPE context:

**Value Configuration Class Pre-compile time** X All Variants

service description.

**Parameter Name Multiplicity ECUC ID**

**Parameter Name** BswMRteModeRequestPortInterfaceRef

**Parent Container** [BswMRteModeRequestPort](#page-204-1)

<span id="page-204-1"></span>request to a SW-C which is acting as a mode-manager. If this container is referenced by a BswMRteModeRequest, the BswM shall create a corresponding PPort in its

> VARIANT-LINK-TIME, VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE,

**Scope / Dependency** scope: local

<span id="page-204-0"></span>**10.2.90 BswMRteModeRequestPort**

**Container Name** BswMRteModeRequestPort

**Parent Container** [BswMModeControl](#page-153-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**RequestPortInterfaceRef** d

**Multiplicity** 0..1

**Post-Build Variant Value** false

c

c

**RequestPort** d

<span id="page-205-2"></span>4

<span id="page-205-3"></span>**[ECUC\_BswM\_01057] Definition of EcucForeignReferenceDef BswMRteModeRe-**

**Description** This is a foreign reference to a VariableDataPrototype used for the mode request.

**Link time** –

**Post-build time** –

**[ECUC\_BswM\_00950] Definition of EcucParamConfContainerDef BswMSwitch**

**Description** Represents an output mode-switch port to be generated by the BswM. If BswMMode

ModemanagementGuide)..

**Link time** –

**Post-build time** –

206 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

<span id="page-205-1"></span>SwitchInterfaceRef is configured then a PPortPrototype is generated in the SWCD. If BswMSchMModeDeclarationGroupRef is configured then a ModeDeclarationGroup Prototype is generated in the ProvidedModeGroups of the BSWMD. If both BswMMode SwitchInterfaceRef and BswMSchMModeDeclarationGroupRef are configured then an SwcBswSynchronizedModeGroupPrototype is also generated in the BSWMD (see

> VARIANT-LINK-TIME, VARIANT-POST-BUILD

Chapter 6.11 of the BSW Module Description Template SWS and EXP

**Pre-compile time** X VARIANT-PRE-COMPILE,

**Pre-compile time** X All Variants

dependency: BswMRteModeRequestPortInterfaceRef == NULL

dependency: BswMRteModeRequestVariableDataPrototypeSRRef == NULL

**Post-build time** –

**Parameter Name** BswMRteModeRequestVariableDataPrototypeSRRef

**Type** Foreign reference to VARIABLE-DATA-PROTOTYPE

**Scope / Dependency** scope: local

**questVariableDataPrototypeSRRef** d

**Multiplicity** 0..1

**Post-Build Variant Value** false

<span id="page-205-0"></span>**10.2.91 BswMSwitchPort**

**Scope / Dependency** scope: local

**Container Name** BswMSwitchPort **Parent Container** [BswMModeControl](#page-153-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Value Configuration Class**

**Parent Container** [BswMRteModeRequestPort](#page-204-1)

c

c

**Port** d

**Included Parameters**

**No Included Containers**

**InterfaceRef** d

c

c

c

**Parameter Name Multiplicity ECUC ID**

**Parameter Name** BswMModeSwitchInterfaceRef

<span id="page-206-0"></span>Prototype.

**Type** Foreign reference to MODE-SWITCH-INTERFACE

**Parameter Name** BswMSchMModeDeclarationGroupRef

**Parent Container** [BswMSwitchPort](#page-205-1)

**Multiplicity** 0..1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [BswMSwitchPort](#page-205-1)

**Value Configuration Class**

**DeclarationGroupRef** d

**Multiplicity** 0..1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

[BswMModeSwitchInterfaceRef](#page-206-0) 0..1 [\[ECUC\\_BswM\\_00951\]](#page-206-2) [BswMSchMModeDeclarationGroupRef](#page-206-1) 0..1 [\[ECUC\\_BswM\\_01031\]](#page-206-3)

<span id="page-206-2"></span>**[ECUC\_BswM\_00951] Definition of EcucForeignReferenceDef BswMModeSwitch**

**Description** Reference to the ModeSwitchInterface from which the BswM will generate a PPort

**Post-build time** –

<span id="page-206-3"></span>**[ECUC\_BswM\_01031] Definition of EcucForeignReferenceDef BswMSchMMode**

**Description** Reference to the ModeDeclarationGroup from which the BswM will generate a Mode

**Post-build time** –

207 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

DeclarationGroupPrototype.

**Type** Foreign reference to MODE-DECLARATION-GROUP

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

VARIANT-POST-BUILD

<span id="page-206-1"></span>VARIANT-POST-BUILD

**[SWS\_BswM\_CONSTR\_00006]** dIf the [BswMSwitchPort](#page-205-1) is referred by any [BswM-](#page-187-2)[RteSwitch](#page-187-2) actions or [BswMModeSwitchErrorEvent](#page-138-2)s then [BswMModeSwitchIn](#page-206-0)[terfaceRef](#page-206-0) shall be configured. If the [BswMSwitchPort](#page-205-1) is referred by any [BswM-](#page-188-1)[SchMSwitch](#page-188-1) actions then [BswMSchMModeDeclarationGroupRef](#page-206-1) shall be config-

**[ECUC\_BswM\_00800] Definition of EcucParamConfContainerDef BswMGeneral**

ured. At least one of the contained references shall be configured.c

**Description** General configuration parameters of the Basic SW Mode Manager.

[BswMCanSMEnabled](#page-208-0) 1 [\[ECUC\\_BswM\\_00938\]](#page-208-1) [BswMComMEnabled](#page-208-2) 1 [\[ECUC\\_BswM\\_00939\]](#page-208-3) [BswMDcmEnabled](#page-208-4) 1 [\[ECUC\\_BswM\\_00940\]](#page-208-5) [BswMDevErrorDetect](#page-209-0) 1 [\[ECUC\\_BswM\\_00811\]](#page-209-1) [BswMEcuMEnabled](#page-209-2) 1 [\[ECUC\\_BswM\\_00941\]](#page-209-3) [BswMEthIfEnabled](#page-209-4) 1 [\[ECUC\\_BswM\\_01072\]](#page-209-5) [BswMEthSMEnabled](#page-210-0) 1 [\[ECUC\\_BswM\\_00942\]](#page-210-1) [BswMFrSMEnabled](#page-210-2) 1 [\[ECUC\\_BswM\\_00943\]](#page-210-3) [BswMGenericRequestEnabled](#page-210-4) 1 [\[ECUC\\_BswM\\_00949\]](#page-210-5) [BswMJ1939DcmEnabled](#page-211-0) 1 [\[ECUC\\_BswM\\_00987\]](#page-211-1) [BswMJ1939NmEnabled](#page-211-2) 1 [\[ECUC\\_BswM\\_00965\]](#page-211-3) [BswMLinSMEnabled](#page-212-0) 1 [\[ECUC\\_BswM\\_00944\]](#page-212-1) [BswMLinTPEnabled](#page-212-2) 1 [\[ECUC\\_BswM\\_00945\]](#page-212-3) [BswMMainFunctionPeriod](#page-212-4) 0..1 [\[ECUC\\_BswM\\_00813\]](#page-212-5) [BswMNmEnabled](#page-213-0) 1 [\[ECUC\\_BswM\\_01071\]](#page-213-1) [BswMNvMEnabled](#page-213-2) 1 [\[ECUC\\_BswM\\_00946\]](#page-213-3) [BswMSdControlEnabled](#page-214-0) 1 [\[ECUC\\_BswM\\_01093\]](#page-214-1) [BswMSdEnabled](#page-214-2) 1 [\[ECUC\\_BswM\\_01047\]](#page-214-3) [BswMVersionInfoApi](#page-214-4) 1 [\[ECUC\\_BswM\\_00812\]](#page-214-5)

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

[BswMUserIncludeFiles](#page-215-2) 0..1 Collection of header file names which shall be included by the BswM.

208 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

<span id="page-207-0"></span>**10.2.92 BswMGeneral**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

<span id="page-207-1"></span>**Container Name** BswMGeneral **Parent Container** [BswM](#page-105-4)

d

<span id="page-208-1"></span>**[ECUC\_BswM\_00938] Definition of EcucBooleanParamDef BswMCanSMEnabled**

<span id="page-208-0"></span>**Pre-compile time** X All Variants

**Description** enable/disable CanSM module related BswM API: true: Enabled false: Disabled

**Link time** –

**Post-build time** –

<span id="page-208-3"></span>**[ECUC\_BswM\_00939] Definition of EcucBooleanParamDef BswMComMEnabled**

<span id="page-208-2"></span>**Pre-compile time** X All Variants

**Description** enable/disable ComM module related BswM API: true: Enabled false: Disabled

**Link time** –

<span id="page-208-4"></span>**Post-build time** –

**Description** enable/disable Dcm module related BswM API: true: Enabled false: Disabled

**Link time** –

**Post-build time** –

209 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

<span id="page-208-5"></span>**[ECUC\_BswM\_00940] Definition of EcucBooleanParamDef BswMDcmEnabled** d

**Pre-compile time** X All Variants

d

c

d

c

c

**Parameter Name** BswMCanSMEnabled **Parent Container** [BswMGeneral](#page-207-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** BswMComMEnabled **Parent Container** [BswMGeneral](#page-207-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** BswMDcmEnabled **Parent Container** [BswMGeneral](#page-207-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-209-1"></span>**[ECUC\_BswM\_00811] Definition of EcucBooleanParamDef BswMDevErrorDetect**

<span id="page-209-0"></span>• true: detection and notification is enabled. • false: detection and notification is disabled.

**Link time** –

<span id="page-209-2"></span>**Post-build time** –

**Description** enable/disable EcuM module related BswM API: true: Enabled false: Disabled

**Link time** –

<span id="page-209-4"></span>**Post-build time** –

**Description** enable/disable EthIf module related BswM API: true: Enabled false: Disabled

**Link time** –

**Post-build time** –

5

210 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

<span id="page-209-5"></span>**[ECUC\_BswM\_01072] Definition of EcucBooleanParamDef BswMEthIfEnabled** d

**Pre-compile time** X All Variants

<span id="page-209-3"></span>**[ECUC\_BswM\_00941] Definition of EcucBooleanParamDef BswMEcuMEnabled** d

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Description** Switches the development error detection and notification on or off.

d

c

c

**Parameter Name** BswMDevErrorDetect **Parent Container** [BswMGeneral](#page-207-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** BswMEcuMEnabled **Parent Container** [BswMGeneral](#page-207-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** BswMEthIfEnabled **Parent Container** [BswMGeneral](#page-207-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

<span id="page-210-0"></span>4

<span id="page-210-1"></span>**[ECUC\_BswM\_00942] Definition of EcucBooleanParamDef BswMEthSMEnabled**

**Pre-compile time** X All Variants

**Description** enable/disable EthSM module related BswM API: true: Enabled false: Disabled

**Link time** –

<span id="page-210-2"></span>**Post-build time** –

**Description** enable/disable FrSM module related BswM API: true: Enabled false: Disabled

**Link time** –

**Post-build time** –

<span id="page-210-5"></span>**[ECUC\_BswM\_00949] Definition of EcucBooleanParamDef BswMGenericRe-**

**Description** enable/disable Generic Request related BswM API: true: Enabled false: Disabled

<span id="page-210-4"></span>5

211 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

<span id="page-210-3"></span>**[ECUC\_BswM\_00943] Definition of EcucBooleanParamDef BswMFrSMEnabled** d

**Pre-compile time** X All Variants

**Scope / Dependency** scope: local

**Parameter Name** BswMEthSMEnabled **Parent Container** [BswMGeneral](#page-207-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** BswMFrSMEnabled **Parent Container** [BswMGeneral](#page-207-1)

**Type** EcucBooleanParamDef

**Parameter Name** BswMGenericRequestEnabled

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**questEnabled** d

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [BswMGeneral](#page-207-1)

**Multiplicity** 1

c

d

c

c

4

<span id="page-211-1"></span>**[ECUC\_BswM\_00987] Definition of EcucBooleanParamDef BswMJ1939DcmEn-**

**Description** Enable/disable J1939Dcm module related BswM API: true: Enabled false: Disabled

**Link time** –

**Post-build time** –

<span id="page-211-3"></span>**[ECUC\_BswM\_00965] Definition of EcucBooleanParamDef BswMJ1939NmEn-**

**Description** Enable/disable J1939Nm module related BswM API. true: Enabled false: Disabled

**Link time** –

**Post-build time** –

212 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

<span id="page-211-2"></span>**Pre-compile time** X All Variants

<span id="page-211-0"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** BswMJ1939DcmEnabled

**Type** EcucBooleanParamDef

**Parameter Name** BswMJ1939NmEnabled

**Type** EcucBooleanParamDef

**Parent Container** [BswMGeneral](#page-207-1)

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [BswMGeneral](#page-207-1)

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

c

c

c

**abled** d

**abled** d

<span id="page-212-1"></span>**[ECUC\_BswM\_00944] Definition of EcucBooleanParamDef BswMLinSMEnabled**

<span id="page-212-0"></span>**Pre-compile time** X All Variants

**Description** enable/disable LinSM module related BswM API: true: Enabled false: Disabled

**Link time** –

**Post-build time** –

<span id="page-212-3"></span>**[ECUC\_BswM\_00945] Definition of EcucBooleanParamDef BswMLinTPEnabled**

<span id="page-212-2"></span>**Pre-compile time** X All Variants

**Description** enable/disable LinTP module related BswM API: true: Enabled false: Disabled

**Link time** –

**Post-build time** –

**Description** The cycle time of the periodic main function of BswM. Defined in seconds .

**Multiplicity Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-212-4"></span>5

213 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

<span id="page-212-5"></span>**[ECUC\_BswM\_00813] Definition of EcucFloatParamDef BswMMainFunctionPe-**

d

c

d

c

**riod** d

**Parameter Name** BswMLinSMEnabled **Parent Container** [BswMGeneral](#page-207-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** BswMLinTPEnabled **Parent Container** [BswMGeneral](#page-207-1)

**Type** EcucBooleanParamDef

**Parameter Name** BswMMainFunctionPeriod

**Parent Container** [BswMGeneral](#page-207-1)

**Type** EcucFloatParamDef

**Multiplicity** 0..1

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

VARIANT-POST-BUILD

VARIANT-POST-BUILD

4

**Post-build time** –

<span id="page-213-0"></span>**Post-build time** –

<span id="page-213-1"></span>**[ECUC\_BswM\_01071] Definition of EcucBooleanParamDef BswMNmEnabled** d

**Pre-compile time** X All Variants

**Description** enable/disable Nm module related BswM API: true: Enabled false: Disabled

**Link time** –

<span id="page-213-2"></span>**Post-build time** –

**Description** enable/disable NvM module related BswM API: true: Enabled false: Disabled

**Link time** –

**Post-build time** –

214 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

<span id="page-213-3"></span>**[ECUC\_BswM\_00946] Definition of EcucBooleanParamDef BswMNvMEnabled** d

**Pre-compile time** X All Variants

**Value Configuration Class**

c

c

c

**Scope / Dependency** scope: local

**Parameter Name** BswMNmEnabled **Parent Container** [BswMGeneral](#page-207-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** BswMNvMEnabled **Parent Container** [BswMGeneral](#page-207-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

<span id="page-214-1"></span>**[ECUC\_BswM\_01093] Definition of EcucBooleanParamDef BswMSdControlEn-**

<span id="page-214-0"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

<span id="page-214-2"></span>**Post-build time** –

<span id="page-214-3"></span>**[ECUC\_BswM\_01047] Definition of EcucBooleanParamDef BswMSdEnabled** d

**Description** enable/disable Sd module related BswM API. true: Enabled false: Disabled

**Link time** –

<span id="page-214-4"></span>**Post-build time** –

<span id="page-214-5"></span>**[ECUC\_BswM\_00812] Definition of EcucBooleanParamDef BswMVersionInfoApi**

**Description** Switches the possibility to read the version information with the service BswM\_Get VersionInfo(). true: Enabled false: Disabled

**Link time** –

5

215 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

**Value Configuration Class Pre-compile time** X All Variants

**abled** d

c

c

d

**Parameter Name** BswMSdControlEnabled

**Type** EcucBooleanParamDef

**Description** enable/disable ServiceDiscovery Control for Applications: true: Enabled false: Disabled

**Parent Container** [BswMGeneral](#page-207-1)

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** BswMSdEnabled **Parent Container** [BswMGeneral](#page-207-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** BswMVersionInfoApi **Parent Container** [BswMGeneral](#page-207-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** false **Post-Build Variant Value** false

4

dThe availability of private header files (e.g. BswM\_ComM.h) between the BswM and other basic software modules depend on the configuration parameters (BswM<BSWModule>Enabled). If the configuration parameter is set to false, then no

**[ECUC\_BswM\_00954] Definition of EcucParamConfContainerDef BswMUserIn-**

<span id="page-215-4"></span>**[ECUC\_BswM\_00955] Definition of EcucStringParamDef BswMUserIncludeFile** d

**Description** Header file name which shall be included by the BswM. The value of this parameter

5

216 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

parameter value shall not represent a path.

<span id="page-215-3"></span>shall be used as h-char-sequence or q-char-sequence according to ISO C99. The

**Description** Collection of header file names which shall be included by the BswM.

[BswMUserIncludeFile](#page-215-3) 1..\* [\[ECUC\\_BswM\\_00955\]](#page-215-4)

**Parameter Name Multiplicity ECUC ID**

private header shall be provided by BswM for that BSWModule.c

**Post-build time** –

**Scope / Dependency** scope: local

*Upstream requirements:* [SRS\\_BSW\\_00301](#page-20-4)

<span id="page-215-0"></span>**10.2.93 BswMUserIncludeFiles**

<span id="page-215-2"></span>**Container Name** BswMUserIncludeFiles **Parent Container** [BswMGeneral](#page-207-1)

**Parameter Name** BswMUserIncludeFile **Parent Container** [BswMUserIncludeFiles](#page-215-2)

**Type** EcucStringParamDef

**Multiplicity** 1..\*

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false

<span id="page-215-1"></span>**[SWS\_BswM\_00279]**

**cludeFiles** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

For details refer to the chapter 10.3 "Published Information" in SWS\_BSWGeneral.

217 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-216-0"></span>**10.3 Published Information**

**Multiplicity Configuration Class**

**Value Configuration Class**

c

<span id="page-217-0"></span>**A Not applicable requirements**

*Upstream requirements:* SRS\_BSW\_00170, SRS\_BSW\_00399, SRS\_BSW\_00400, SRS\_BSW\_-

218 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

00339, SRS\_BSW\_00409

dThese requirements are not applicable to this specification.c

**[SWS\_BswM\_NA\_09999]**

<span id="page-218-0"></span>**B Change history of AUTOSAR traceable items**

**AUTOSAR Release R23-11**

<span id="page-218-2"></span>**B.1.1 Added Specification Items in R23-11**

module BswM

Name}\_{PortName}

Name}\_{PortName}

by module BswM

[\[SWS\\_BswM\\_00287\]](#page-50-0) Event Subscription Rule Creation [\[SWS\\_BswM\\_00288\]](#page-50-1) Service Request Rule Creation

[\[SWS\\_BswM\\_00291\]](#page-51-2) Input for Event Subscription Rule [\[SWS\\_BswM\\_00292\]](#page-51-3) Input for Service Request Rule [\[SWS\\_BswM\\_00293\]](#page-51-4) Content of Event Subscription rule [\[SWS\\_BswM\\_00294\]](#page-52-0) Content of Client Service request rule [\[SWS\\_BswM\\_00295\]](#page-52-1) Client Service Request TRUE ActionList [\[SWS\\_BswM\\_00296\]](#page-52-2) Client Service Request FALSE ActionList

[\[SWS\\_BswM\\_00297\]](#page-52-3) Order of ActionList Execution

[\[SWS\\_BswM\\_00298\]](#page-53-1) Event Subscription TRUE ActionList [\[SWS\\_BswM\\_00299\]](#page-53-2) Event Subscription FALSE ActionList

[\[SWS\\_BswM\\_00300\]](#page-53-3) Mode Switch Interface ClientServiceSubscriptionState

5

219 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

[\[SWS\\_BswM\\_00301\]](#page-54-0) Service Availability Notification Rule creation

[\[SWS\\_BswM\\_00290\]](#page-51-1) Client Subscription RPort

[\[SWS\\_BswM\\_00289\]](#page-51-0) Client Subscription SenderReceiver Interface

**Number Heading**

[\[SWS\\_BSWM\\_91007\]](#page-95-3)

[\[SWS\\_BSWM\\_91009\]](#page-100-4)

[\[SWS\\_BSWM\\_91010\]](#page-99-3)

[\[SWS\\_BSWM\\_91011\]](#page-96-2)

[\[SWS\\_BSWM\\_91012\]](#page-97-3)

[\[SWS\\_BSWM\\_91015\]](#page-96-3)

<span id="page-218-1"></span>**B.1 Traceable item history of this document according to**

[\[SWS\\_BSWM\\_91006\]](#page-100-3) Definition of ImplementationDataType BswM\_ClientModeRequestEnum

[\[SWS\\_BSWM\\_91008\]](#page-101-3) Definition of ImplementationDataType BswM\_OfferModeEnum

PortName} provided by module BswM [\[SWS\\_BSWM\\_91013\]](#page-99-4) Definition of ModeSwitchInterface ServerServiceSubscriptionState

PortName} provided by module BswM [\[SWS\\_BSWM\\_91016\]](#page-98-4) Definition of ModeSwitchInterface ClientServiceSubscriptionState

[\[SWS\\_BSWM\\_91014\]](#page-98-3) Definition of ModeDeclarationGroup MDG\_ServerServiceSubscriptionState

[\[SWS\\_BSWM\\_91018\]](#page-97-4) Definition of ModeDeclarationGroup MDG\_ClientServiceSubscriptionState

Definition of Port ClientServiceRequest\_{ArbName}\_{PortName} required by

Definition of Port ServerServiceRequest\_{ArbName}\_{PortName} required

Definition of Port ServerServiceSubscriptionState\_{RuleName}\_{SwcName\_

Definition of Port ClientServiceSubscriptionState\_{RuleName}\_{SwcName\_

Definition of SenderReceiverInterface ServerServiceRequest\_{Arb

Definition of SenderReceiverInterface ClientServiceRequest\_{Arb

4

[\[SWS\\_BswM\\_00302\]](#page-54-1) BswMModeRequestSource BswMSdConsumedEventGroup CurrentState

[\[SWS\\_BswM\\_00303\]](#page-54-2) BswMModeRequestSource BswMSdClientServiceCurrentState

[\[SWS\\_BswM\\_00304\]](#page-54-3) Client Event Subscription notification rule [\[SWS\\_BswM\\_00305\]](#page-55-1) Client Subscription Notification PPort [\[SWS\\_BswM\\_00306\]](#page-55-2) Client Service availability TRUE action list [\[SWS\\_BswM\\_00307\]](#page-55-3) Client Service availability FALSE action list

[\[SWS\\_BswM\\_00309\]](#page-56-1) Service Offer Rule Creation [\[SWS\\_BswM\\_00310\]](#page-56-2) Service Offer Port Creation [\[SWS\\_BswM\\_00311\]](#page-56-3) Service Offer Rule Input

[\[SWS\\_BswM\\_00313\]](#page-57-2) Service Offer TRUE ActionList [\[SWS\\_BswM\\_00314\]](#page-57-3) Service Offer FALSE ActionList

<span id="page-219-0"></span>**B.1.2 Changed Specification Items in R23-11**

<span id="page-219-1"></span>**B.1.3 Deleted Specification Items in R23-11**

**Number Heading**

none

[\[SWS\\_BswM\\_00315\]](#page-58-0) MSIF ServerServiceSubscriptionState

[\[SWS\\_BswM\\_00317\]](#page-58-2) Server Subscription Notification PPort

[\[SWS\\_BswM\\_00312\]](#page-57-1) Service Offer rule

[\[SWS\\_BswM\\_00308\]](#page-56-0) Sender Receiver Interface ServerServiceRequest

[\[SWS\\_BswM\\_00316\]](#page-58-1) Server Event Subscription Notification Rule creation

[\[SWS\\_BswM\\_00319\]](#page-59-1) Client Service availability notification rule content

[\[SWS\\_BswM\\_00008\]](#page-91-1) Definition of optional interfaces in module BswM

[\[SWS\\_BswM\\_00318\]](#page-58-3) BswMModeRequestSource BswMSdEventHandlerCurrentState

**Table B.1: Added Specification Items in R23-11**

**Table B.2: Changed Specification Items in R23-11**

220 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

**Number Heading**

<span id="page-220-0"></span>**B.1.4 Added Constraints in R23-11**

<span id="page-220-1"></span>**B.1.5 Changed Constraints in R23-11**

<span id="page-220-2"></span>**B.1.6 Deleted Constraints in R23-11**

**Number Heading**

[\[ECUC\\_BswM\\_-](#page-172-4)

[\[ECUC\\_BswM\\_-](#page-173-3)

[\[ECUC\\_BswM\\_-](#page-173-4)

[\[ECUC\\_BswM\\_-](#page-174-3)

[01089\]](#page-172-4)

[01090\]](#page-173-3)

[01095\]](#page-173-4)

[01096\]](#page-174-3)

<span id="page-220-3"></span>**B.1.7 Added Specification Items in R24-11**

Request

State [\[SWS\\_BswM\\_00320\]](#page-41-3) Partition Local Action Lists

ChangeRequest

Unique port for offering a service instance

**Table B.3: Added Constraints in R23-11**

Definition of EcucParamConfContainerDef BswMIdsMBlockStateChange

Definition of EcucReferenceDef BswMIdsMBlockStateChangeRequestRef

Definition of EcucParamConfContainerDef BswMIdsMTransmissionState

**Table B.4: Added Specification Items in R24-11**

221 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

Definition of EcucEnumerationParamDef BswMIdsMTransmissionRequested

**Number Heading**

[\[SWS\\_BswM\\_-](#page-56-4) [CONSTR\\_-](#page-56-4) [00007\]](#page-56-4)

none

none

Definition of EcucChoiceContainerDef BswMAvailableActions

[\[SWS\\_BSWM\\_91006\]](#page-100-3) Definition of ImplementationDataType BswM\_ClientModeRequestEnum

[\[SWS\\_BSWM\\_91008\]](#page-101-3) Definition of ImplementationDataType BswM\_OfferModeEnum

PortName} provided by module BswM [\[SWS\\_BSWM\\_91013\]](#page-99-4) Definition of ModeSwitchInterface ServerServiceSubscriptionState

PortName} provided by module BswM [\[SWS\\_BSWM\\_91016\]](#page-98-4) Definition of ModeSwitchInterface ClientServiceSubscriptionState

[\[SWS\\_BswM\\_00008\]](#page-91-1) Definition of optional interfaces requested by module BswM

[\[SWS\\_BswM\\_00001\]](#page-60-2) Definition of imported datatypes of module BswM

[\[SWS\\_BswM\\_00230\]](#page-41-2) Definiton of development errors in module BswM

[\[SWS\\_BSWM\\_91014\]](#page-98-3) Definition of ModeDeclarationGroup MDG\_ServerServiceSubscriptionState

[\[SWS\\_BSWM\\_91018\]](#page-97-4) Definition of ModeDeclarationGroup MDG\_ClientServiceSubscriptionState

5

222 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

Definition of EcucInstanceReferenceDef BswMRteModeRequestPort

Definition of EcucBooleanParamDef BswMPduRouterDisableInitBuffer

Definition of SenderReceiverInterface ServerServiceRequest\_{Arb

Definition of SenderReceiverInterface ClientServiceRequest\_{Arb

Definition of Port ClientServiceRequest\_{ArbName}\_{PortName} required by

Definition of Port ServerServiceRequest\_{ArbName}\_{PortName} required

Definition of Port ServerServiceSubscriptionState\_{RuleName}\_{SwcName\_

Definition of Port ClientServiceSubscriptionState\_{RuleName}\_{SwcName\_

<span id="page-221-0"></span>**B.1.8 Changed Specification Items in R24-11**

InterfaceRef

module BswM

Name}\_{PortName}

Name}\_{PortName}

by module BswM

**Number Heading**

[\[ECUC\\_BswM\\_-](#page-154-4)

[\[ECUC\\_BswM\\_-](#page-204-3)

[\[ECUC\\_BswM\\_-](#page-184-1)

[\[SWS\\_BSWM\\_91007\]](#page-95-3)

[\[SWS\\_BSWM\\_91009\]](#page-100-4)

[\[SWS\\_BSWM\\_91010\]](#page-99-3)

[\[SWS\\_BSWM\\_91011\]](#page-96-2)

[\[SWS\\_BSWM\\_91012\]](#page-97-3)

[\[SWS\\_BSWM\\_91015\]](#page-96-3)

[\[SWS\\_BswM\\_00273\]](#page-182-0) [\[SWS\\_BswM\\_00274\]](#page-164-1) [\[SWS\\_BswM\\_00275\]](#page-36-2) [\[SWS\\_BswM\\_00276\]](#page-36-3) [\[SWS\\_BswM\\_00277\]](#page-36-4) [\[SWS\\_BswM\\_00278\]](#page-27-5) [\[SWS\\_BswM\\_00280\]](#page-194-1) [\[SWS\\_BswM\\_00281\]](#page-30-3) [\[SWS\\_BswM\\_00282\]](#page-30-4) [\[SWS\\_BswM\\_00284\]](#page-148-0) [\[SWS\\_BswM\\_00285\]](#page-148-1)

[00826\]](#page-154-4)

[01025\]](#page-204-3)

[01036\]](#page-184-1)

4

**Number Heading**

[\[SWS\\_BswM\\_00287\]](#page-50-0) Event Subscription Rule Creation [\[SWS\\_BswM\\_00288\]](#page-50-1) Service Request Rule Creation

[\[SWS\\_BswM\\_00291\]](#page-51-2) Input for Event Subscription Rule [\[SWS\\_BswM\\_00292\]](#page-51-3) Input for Service Request Rule [\[SWS\\_BswM\\_00293\]](#page-51-4) Content of Event Subscription rule [\[SWS\\_BswM\\_00294\]](#page-52-0) Content of Client Service request rule [\[SWS\\_BswM\\_00295\]](#page-52-1) Client Service Request TRUE ActionList [\[SWS\\_BswM\\_00296\]](#page-52-2) Client Service Request FALSE ActionList

[\[SWS\\_BswM\\_00297\]](#page-52-3) Order of ActionList Execution

[\[SWS\\_BswM\\_00309\]](#page-56-1) Service Offer Rule Creation [\[SWS\\_BswM\\_00310\]](#page-56-2) Service Offer Port Creation [\[SWS\\_BswM\\_00311\]](#page-56-3) Service Offer Rule Input

[\[SWS\\_BswM\\_00313\]](#page-57-2) Service Offer TRUE ActionList [\[SWS\\_BswM\\_00314\]](#page-57-3) Service Offer FALSE ActionList

[\[SWS\\_BswM\\_00315\]](#page-58-0) MSIF ServerServiceSubscriptionState

[\[SWS\\_BswM\\_00317\]](#page-58-2) Server Subscription Notification PPort

[\[SWS\\_BswM\\_00312\]](#page-57-1) Service Offer rule

[\[SWS\\_BswM\\_00298\]](#page-53-1) Event Subscription TRUE ActionList [\[SWS\\_BswM\\_00299\]](#page-53-2) Event Subscription FALSE ActionList

[\[SWS\\_BswM\\_00300\]](#page-53-3) Mode Switch Interface ClientServiceSubscriptionState

[\[SWS\\_BswM\\_00302\]](#page-54-1) BswMModeRequestSource BswMSdConsumedEventGroup CurrentState

[\[SWS\\_BswM\\_00303\]](#page-54-2) BswMModeRequestSource BswMSdClientServiceCurrentState

[\[SWS\\_BswM\\_00301\]](#page-54-0) Service Availability Notification Rule creation

[\[SWS\\_BswM\\_00304\]](#page-54-3) Client Event Subscription notification rule [\[SWS\\_BswM\\_00305\]](#page-55-1) Client Subscription Notification PPort [\[SWS\\_BswM\\_00306\]](#page-55-2) Client Service availability TRUE action list [\[SWS\\_BswM\\_00307\]](#page-55-3) Client Service availability FALSE action list

[\[SWS\\_BswM\\_00308\]](#page-56-0) Sender Receiver Interface ServerServiceRequest

[\[SWS\\_BswM\\_00316\]](#page-58-1) Server Event Subscription Notification Rule creation

[\[SWS\\_BswM\\_00319\]](#page-59-1) Client Service availability notification rule content

[\[SWS\\_BswM\\_00318\]](#page-58-3) BswMModeRequestSource BswMSdEventHandlerCurrentState

[\[SWS\\_BswM\\_91002\]](#page-82-4) Definition of API function BswM\_Nm\_StateChangeNotification

**Table B.5: Changed Specification Items in R24-11**

223 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

[\[SWS\\_BswM\\_91004\]](#page-72-4) Definition of API function BswM\_EcuM\_RequestedState [\[SWS\\_BswM\\_91005\]](#page-89-3) Definition of API function BswM\_SoAd\_SoConModeChg

[\[SWS\\_BswM\\_00290\]](#page-51-1) Client Subscription RPort

[\[SWS\\_BswM\\_00289\]](#page-51-0) Client Subscription SenderReceiver Interface

[\[SWS\\_BswM\\_00286\]](#page-170-1)

<span id="page-223-0"></span>**B.1.9 Deleted Specification Items in R24-11**

<span id="page-223-1"></span>**B.1.10 Added Constraints in R24-11**

<span id="page-223-2"></span>**B.1.11 Changed Constraints in R24-11**

<span id="page-223-3"></span>**B.1.12 Deleted Constraints in R24-11**

Unique port for offering a service instance

**Table B.6: Changed Constraints in R24-11**

224 of 224 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

**Number Heading**

[\[SWS\\_BswM\\_-](#page-36-5) [CONSTR\\_-](#page-36-5) [00001\]](#page-36-5)

[\[SWS\\_BswM\\_-](#page-120-2) [CONSTR\\_-](#page-120-2) [00002\]](#page-120-2)

[\[SWS\\_BswM\\_-](#page-56-4) [CONSTR\\_-](#page-56-4) [00007\]](#page-56-4)

none

none

none