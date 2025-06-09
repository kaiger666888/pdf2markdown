• Added BswM support for Service Discovery Control for Application

• Added new action to set firewall state

• Removal of obsolete event request BswMWdgMRequestPartitionReset

• Adding new mode request for SoAd (BswM\_SoAd\_SoConModeChg)

BswM\_WdgM\_RequestPartitionReset and its configuration to obsolete

**Document Title** Specification of Basic Software

**Document Change History**

Software

• Editorial Changes

• Editorial Changes

• Editorial Changes

• Setting

5

1 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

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

2 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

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

3 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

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

4 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

2014-03-31 4.1.3

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2009-12-18 4.0.1 AUTOSAR

4

Administration • Initial release

5 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

2010-02-02 3.1.4 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

6 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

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

7 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

[7.1 Mode Arbitration](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.1.1 Arbitration Rules](#page-24-2) . . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.1.2 Mode Conditions and Logical Expressions.](#page-25-0) . . . . . . . . . . 26 [7.1.3 Requirements of Mode Arbitration](#page-26-0) . . . . . . . . . . . . . . . 27 [7.1.3.1 Immediate and Deferred Operation](#page-27-0) . . . . . . . . . . 28 [7.1.4 Arbitration Behavior after Initialization](#page-29-0) . . . . . . . . . . . . . 30 [7.2 Mode Control](#page-29-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [7.2.1 Mode Processing Cycle](#page-30-0) . . . . . . . . . . . . . . . . . . . . . 31 [7.2.2 Requirements on Mode Control](#page-32-0) . . . . . . . . . . . . . . . . 33

[3.1 Input documents & related standards and norms](#page-14-1) . . . . . . . . . . . . 15 [3.2 Related specification](#page-14-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15

[4.1 Limitations](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [4.2 Applicability to car domains](#page-15-2) . . . . . . . . . . . . . . . . . . . . . . . . 16

[5.1 RTE](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [5.2 EcuM - Flex](#page-16-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [5.3 ComM](#page-16-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [5.4 COM](#page-16-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [5.5 PduR](#page-16-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [5.6 CanSM](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [5.7 LinSM](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [5.8 LinTp](#page-17-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [5.9 FrSM](#page-17-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [5.10 EthSM](#page-17-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [5.11 DCM](#page-17-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [5.12 J1939Dcm](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [5.13 J1939Nm](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [5.14 J1939Rm](#page-18-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [5.15 NM Interface](#page-18-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [5.16 NvM](#page-18-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [5.17 OS](#page-18-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [5.18 Sd](#page-18-6) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [5.19 File structure](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20

**Contents**

[7.2.3 Triggered and Conditional action lists](#page-34-0) . . . . . . . . . . . . . 35 [7.2.4 Available Actions](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . . . . 36 [7.2.5 Behavior of Mode Control after Initialization](#page-35-1) . . . . . . . . . . 36 [7.3 Waiting Functionality](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [7.4 Multi Partition Support](#page-37-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 38 [7.5 Error classification](#page-37-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 38 [7.5.1 Development Errors](#page-37-2) . . . . . . . . . . . . . . . . . . . . . . . 38 [7.5.2 Runtime Errors](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 39 [7.5.3 Transient Faults](#page-38-1) . . . . . . . . . . . . . . . . . . . . . . . . . 39 [7.5.4 Production Errors](#page-38-2) . . . . . . . . . . . . . . . . . . . . . . . . 39 [7.5.5 Extended Production Errors](#page-38-3) . . . . . . . . . . . . . . . . . . . 39 [7.6 BswM Interfaces and Ports](#page-39-0) . . . . . . . . . . . . . . . . . . . . . . . . . 40 [7.6.1 Mode Request Ports](#page-41-0) . . . . . . . . . . . . . . . . . . . . . . . 42 [7.6.2 Mode Switch Ports](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . . . 43 [7.6.3 Notifications of Mode Switches](#page-42-1) . . . . . . . . . . . . . . . . . 43 [7.6.4 Component Type and Internal Behavior](#page-43-0) . . . . . . . . . . . . 44 [7.7 Ethernet switch port group switching](#page-44-0) . . . . . . . . . . . . . . . . . . . 45 [7.8 Service Discovery Control](#page-44-1) . . . . . . . . . . . . . . . . . . . . . . . . . 45 [7.8.1 General](#page-44-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 45 [7.8.2 Client Service/Event Subscription Request](#page-45-0) . . . . . . . . . . 46 [7.8.3 Client Service/Event Subscription state notification](#page-48-0) . . . . . . 49 [7.8.4 Server Service Offer Request](#page-49-0) . . . . . . . . . . . . . . . . . 50 [7.8.5 Server Service/Event Subscription State Notification](#page-51-0) . . . . . 52 [7.8.6 Connecting ports at configuration time](#page-52-0) . . . . . . . . . . . . . 53

[8 API specification](#page-53-0) 54

8 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

[8.1 Imported types](#page-53-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 54 [8.2 Type definitions](#page-54-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 55 [8.2.1 BswM\\_ConfigType](#page-54-1) . . . . . . . . . . . . . . . . . . . . . . . . 55 [8.2.2 BswM\\_ModeType](#page-55-0) . . . . . . . . . . . . . . . . . . . . . . . . 56 [8.2.3 BswM\\_UserType](#page-55-1) . . . . . . . . . . . . . . . . . . . . . . . . . 56 [8.3 Function definitions](#page-55-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 56 [8.3.1 BswM\\_BswMPartitionRestarted](#page-55-3) . . . . . . . . . . . . . . . . 56 [8.3.2 BswM\\_CanSM\\_CurrentState](#page-56-0) . . . . . . . . . . . . . . . . . . 57 [8.3.3 BswM\\_ComM\\_CurrentMode](#page-56-1) . . . . . . . . . . . . . . . . . . 57 [8.3.4 BswM\\_ComM\\_CurrentPNCMode](#page-57-0) . . . . . . . . . . . . . . . 58 [8.3.5 BswM\\_ComM\\_InitiateReset](#page-58-0) . . . . . . . . . . . . . . . . . . 59 [8.3.6 BswM\\_Dcm\\_ApplicationUpdated](#page-58-1) . . . . . . . . . . . . . . . . 59 [8.3.7 BswM\\_Dcm\\_CommunicationMode\\_CurrentState](#page-59-0) . . . . . . . 60 [8.3.8 BswM\\_Deinit](#page-60-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 61 [8.3.9 BswM\\_EcuM\\_CurrentState](#page-60-1) . . . . . . . . . . . . . . . . . . . 61 [8.3.10 BswM\\_EcuM\\_CurrentWakeup](#page-61-0) . . . . . . . . . . . . . . . . . 62 [8.3.11 BswM\\_EcuM\\_RequestedState](#page-61-1) . . . . . . . . . . . . . . . . . 62 [8.3.12 BswM\\_EthIf\\_PortGroupLinkStateChg](#page-62-0) . . . . . . . . . . . . . 63 [8.3.13 BswM\\_EthSM\\_CurrentState](#page-63-0) . . . . . . . . . . . . . . . . . . 64 [8.3.14 BswM\\_FrSM\\_CurrentState](#page-64-0) . . . . . . . . . . . . . . . . . . . 65

[8.3.15 BswM\\_GetVersionInfo](#page-64-1) . . . . . . . . . . . . . . . . . . . . . . 65 [8.3.16 BswM\\_Init](#page-65-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 66 [8.3.17 BswM\\_J1939DcmBroadcastStatus](#page-66-0) . . . . . . . . . . . . . . . 67 [8.3.18 BswM\\_J1939Nm\\_StateChangeNotification](#page-66-1) . . . . . . . . . . 67 [8.3.19 BswM\\_LinSM\\_CurrentSchedule](#page-67-0) . . . . . . . . . . . . . . . . 68 [8.3.20 BswM\\_LinSM\\_CurrentState](#page-68-0) . . . . . . . . . . . . . . . . . . 69 [8.3.21 BswM\\_LinTp\\_RequestMode](#page-68-1) . . . . . . . . . . . . . . . . . . 69 [8.3.22 BswM\\_Nm\\_CarWakeUpIndication](#page-69-0) . . . . . . . . . . . . . . . 70 [8.3.23 BswM\\_Nm\\_StateChangeNotification](#page-70-0) . . . . . . . . . . . . . . 71 [8.3.24 BswM\\_NvM\\_CurrentBlockMode](#page-70-1) . . . . . . . . . . . . . . . . 71 [8.3.25 BswM\\_NvM\\_CurrentJobMode](#page-71-0) . . . . . . . . . . . . . . . . . 72 [8.3.26 BswM\\_RequestMode](#page-72-0) . . . . . . . . . . . . . . . . . . . . . . 73 [8.3.27 BswM\\_Sd\\_ClientServiceCurrentState](#page-72-1) . . . . . . . . . . . . . 73 [8.3.28 BswM\\_Sd\\_ConsumedEventGroupCurrentState](#page-73-0) . . . . . . . . 74 [8.3.29 BswM\\_Sd\\_EventHandlerCurrentState](#page-74-0) . . . . . . . . . . . . . 75 [8.3.30 BswM\\_SoAd\\_SoConModeChg](#page-75-0) . . . . . . . . . . . . . . . . . 76 [8.4 Call-back notifications](#page-75-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 76 [8.5 Scheduled functions](#page-75-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 76 [8.5.1 BswM\\_MainFunction](#page-75-3) . . . . . . . . . . . . . . . . . . . . . . 76 [8.6 Expected Interfaces](#page-76-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 77 [8.6.1 Mandatory Interfaces](#page-76-1) . . . . . . . . . . . . . . . . . . . . . . 77 [8.6.2 Optional Interfaces](#page-76-2) . . . . . . . . . . . . . . . . . . . . . . . . 77 [8.7 Service Interfaces](#page-79-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 80 [8.7.1 Scope of this Chapter](#page-79-1) . . . . . . . . . . . . . . . . . . . . . . 80 [8.7.2 Ports](#page-79-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 80 [8.7.2.1 BswM\\_modeNotificationPort](#page-79-3) . . . . . . . . . . . . . . 80 [8.7.2.2 BswM\\_modeRequestPort](#page-80-0) . . . . . . . . . . . . . . . 81 [8.7.2.3 BswM\\_modeSwitchPort](#page-80-1) . . . . . . . . . . . . . . . . 81 [8.7.2.4 S/R Port BswM\\_ClientServiceRequest](#page-80-2) . . . . . . . . 81 [8.7.2.5 S/R Port BswM\\_ServerServiceRequest](#page-81-0) . . . . . . . 82 [8.7.2.6 Mode Switch Port BswM\\_ClientServiceSubscriptionState](#page-81-1) 82 [8.7.2.7 Mode Switch Port BswM\\_ServerServiceSubscriptionState](#page-81-2) 82

[8.7.3 Mode Declaration Groups](#page-82-0) . . . . . . . . . . . . . . . . . . . . 83

[8.7.4 ModeSwitchInterfaces](#page-82-3) . . . . . . . . . . . . . . . . . . . . . . 83 [8.7.4.1 ModeSwitchInterface ClientServiceSubscriptionState](#page-82-4) 83 [8.7.4.2 ModeSwitchInterface ServerServiceSubscriptionState](#page-83-0) 84 [8.7.5 S/R Interfaces](#page-83-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 84 [8.7.5.1 S/R interface ClientServiceRequest](#page-83-2) . . . . . . . . . . 84 [8.7.5.2 S/R interface ServerServiceRequest](#page-84-0) . . . . . . . . . 85 [8.7.6 ENUMs](#page-84-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 85 [8.7.6.1 BswM\\_ClientModeRequestEnum](#page-84-2) . . . . . . . . . . . 85 [8.7.6.2 BswM\\_OfferModeEnum](#page-84-3) . . . . . . . . . . . . . . . . 85

9 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

[MDG\\_ClientServiceSubscriptionState](#page-82-1) . . . . . . . . 83

[MDG\\_ServerServiceSubscriptionState](#page-82-2) . . . . . . . . 83

[8.7.3.1 ModeDeclarationGroup](#page-82-1)

[8.7.3.2 ModeDeclarationGroup](#page-82-2)

[8.8 API to Request Port Mappings](#page-85-0) . . . . . . . . . . . . . . . . . . . . . . . 86

[9.1 Deferred operation of BswM](#page-87-1) . . . . . . . . . . . . . . . . . . . . . . . . 88 [9.2 Immediate operation of BswM](#page-88-0) . . . . . . . . . . . . . . . . . . . . . . . 89

[10.1 How to read this chapter](#page-89-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 90 [10.2 Containers and configuration parameters](#page-89-2) . . . . . . . . . . . . . . . . . 90 [10.2.1 BswM](#page-89-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 90 [10.2.2 BswMConfig](#page-90-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 91 [10.2.3 BswMArbitration](#page-91-0) . . . . . . . . . . . . . . . . . . . . . . . . . 92 [10.2.4 BswMLogicalExpression](#page-91-1) . . . . . . . . . . . . . . . . . . . . 92 [10.2.5 BswMModeCondition](#page-93-0) . . . . . . . . . . . . . . . . . . . . . . 94 [10.2.6 BswMConditionValue](#page-95-0) . . . . . . . . . . . . . . . . . . . . . . 96 [10.2.7 BswMBswMode](#page-95-1) . . . . . . . . . . . . . . . . . . . . . . . . . 96 [10.2.8 BswMModeDeclaration](#page-96-0) . . . . . . . . . . . . . . . . . . . . . 97 [10.2.9 BswMEventRequestPort](#page-96-1) . . . . . . . . . . . . . . . . . . . . 97 [10.2.10 BswMModeRequestPort](#page-97-0) . . . . . . . . . . . . . . . . . . . . . 98 [10.2.11 BswMModeInitValue](#page-98-0) . . . . . . . . . . . . . . . . . . . . . . . 99 [10.2.12 BswMCompuScaleModeValue](#page-99-0) . . . . . . . . . . . . . . . . . 100 [10.2.13 BswMEventRequestSource](#page-100-0) . . . . . . . . . . . . . . . . . . . 101 [10.2.14 BswMModeRequestSource](#page-101-0) . . . . . . . . . . . . . . . . . . . 102 [10.2.15 BswMBswModeNotification](#page-102-0) . . . . . . . . . . . . . . . . . . . 103 [10.2.16 BswMCanSMIndication](#page-103-0) . . . . . . . . . . . . . . . . . . . . . 104 [10.2.17 BswMComMIndication](#page-103-1) . . . . . . . . . . . . . . . . . . . . . . 104 [10.2.18 BswMComMInitiateReset](#page-104-0) . . . . . . . . . . . . . . . . . . . . 105 [10.2.19 BswMComMPncRequest](#page-104-1) . . . . . . . . . . . . . . . . . . . . 105 [10.2.20 BswMDcmApplicationUpdatedIndication](#page-104-2) . . . . . . . . . . . . 105 [10.2.21 BswMDcmComModeRequest](#page-105-0) . . . . . . . . . . . . . . . . . . 106 [10.2.22 BswMEcuMIndication](#page-105-1) . . . . . . . . . . . . . . . . . . . . . . 106 [10.2.23 BswMEcuMRUNRequestIndication](#page-106-0) . . . . . . . . . . . . . . . 107 [10.2.24 BswMEcuMWakeupSource](#page-106-1) . . . . . . . . . . . . . . . . . . . 107 [10.2.25 BswMEthIfPortGroupLinkStateChg](#page-107-0) . . . . . . . . . . . . . . . 108 [10.2.26 BswMEthSMIndication](#page-107-1) . . . . . . . . . . . . . . . . . . . . . 108 [10.2.27 BswMFrSMIndication](#page-108-0) . . . . . . . . . . . . . . . . . . . . . . 109 [10.2.28 BswMGenericRequest](#page-108-1) . . . . . . . . . . . . . . . . . . . . . . 109 [10.2.29 BswMJ1939DcmBroadcastStatus](#page-109-0) . . . . . . . . . . . . . . . 110 [10.2.30 BswMJ1939NmIndication](#page-110-0) . . . . . . . . . . . . . . . . . . . . 111 [10.2.31 BswMLinSMIndication](#page-110-1) . . . . . . . . . . . . . . . . . . . . . . 111 [10.2.32 BswMLinScheduleIndication](#page-111-0) . . . . . . . . . . . . . . . . . . 112 [10.2.33 BswMLinTpModeRequest](#page-112-0) . . . . . . . . . . . . . . . . . . . . 113 [10.2.34 BswMModeSwitchErrorEvent](#page-112-1) . . . . . . . . . . . . . . . . . . 113 [10.2.35 BswMNmCarWakeUpIndication](#page-113-0) . . . . . . . . . . . . . . . . 114 [10.2.36 BswMNmStateChangeNotification](#page-114-0) . . . . . . . . . . . . . . . 115 [10.2.37 BswMNvMJobModeIndication](#page-114-1) . . . . . . . . . . . . . . . . . 115 [10.2.38 BswMNvMRequest](#page-115-0) . . . . . . . . . . . . . . . . . . . . . . . 116

[9 Sequence diagrams](#page-87-0) 88

[10 Configuration specification](#page-89-0) 90

10 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

[10.2.39 BswMPartitionRestarted](#page-115-1) . . . . . . . . . . . . . . . . . . . . . 116 [10.2.40 BswMSdClientServiceCurrentState](#page-116-0) . . . . . . . . . . . . . . 117 [10.2.41 BswMSdConsumedEventGroupCurrentState](#page-116-1) . . . . . . . . . 117 [10.2.42 BswMSdEventHandlerCurrentState](#page-117-0) . . . . . . . . . . . . . . 118 [10.2.43 BswMSoAdSoConModeChg](#page-118-0) . . . . . . . . . . . . . . . . . . 119 [10.2.44 BswMSwcModeNotification](#page-118-1) . . . . . . . . . . . . . . . . . . . 119 [10.2.45 BswMSwcModeRequest](#page-119-0) . . . . . . . . . . . . . . . . . . . . 120 [10.2.46 BswMSwitchAckNotification](#page-119-1) . . . . . . . . . . . . . . . . . . . 120 [10.2.47 BswMTimer](#page-120-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 121 [10.2.48 BswMRule](#page-120-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 121 [10.2.49 BswMDataTypeMappingSets](#page-123-0) . . . . . . . . . . . . . . . . . . 124 [10.2.50 BswMModeControl](#page-123-1) . . . . . . . . . . . . . . . . . . . . . . . 124 [10.2.51 BswMAction](#page-124-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 125 [10.2.52 BswMAvailableActions](#page-124-1) . . . . . . . . . . . . . . . . . . . . . . 125 [10.2.53 BswMClearEventRequest](#page-127-0) . . . . . . . . . . . . . . . . . . . . 128 [10.2.54 BswMComMAllowCom](#page-127-1) . . . . . . . . . . . . . . . . . . . . . 128 [10.2.55 BswMComMModeLimitation](#page-128-0) . . . . . . . . . . . . . . . . . . 129 [10.2.56 BswMComMModeSwitch](#page-129-0) . . . . . . . . . . . . . . . . . . . . 130 [10.2.57 BswMCoreHaltMode](#page-130-0) . . . . . . . . . . . . . . . . . . . . . . . 131 [10.2.58 BswMDeadlineMonitoringControl](#page-131-0) . . . . . . . . . . . . . . . . 132 [10.2.59 BswMEcuMDriverInitListBswM](#page-132-0) . . . . . . . . . . . . . . . . . 133 [10.2.60 BswMEcuMGoDownHaltPoll](#page-133-0) . . . . . . . . . . . . . . . . . . 134 [10.2.61 BswMEcuMSelectShutdownTarget](#page-134-0) . . . . . . . . . . . . . . . 135 [10.2.62 BswMEcuMStateSwitch](#page-135-0) . . . . . . . . . . . . . . . . . . . . . 136 [10.2.63 BswMEthIfStartAllPorts](#page-136-0) . . . . . . . . . . . . . . . . . . . . . 137 [10.2.64 BswMEthIfSwitchPortGroupRequestMode](#page-136-1) . . . . . . . . . . . 137 [10.2.65 BswMFrSMAllSlots](#page-137-0) . . . . . . . . . . . . . . . . . . . . . . . 138 [10.2.66 BswMJ1939DcmStateSwitch](#page-138-0) . . . . . . . . . . . . . . . . . . 139 [10.2.67 BswMJ1939RmStateSwitch](#page-139-0) . . . . . . . . . . . . . . . . . . . 140 [10.2.68 BswMLinScheduleSwitch](#page-140-0) . . . . . . . . . . . . . . . . . . . . 141 [10.2.69 BswMNMControl](#page-141-0) . . . . . . . . . . . . . . . . . . . . . . . . . 142 [10.2.70 BswMPduGroupSwitch](#page-142-0) . . . . . . . . . . . . . . . . . . . . . 143 [10.2.71 BswMPduRouterControl](#page-143-0) . . . . . . . . . . . . . . . . . . . . . 144 [10.2.72 BswMRteModeRequest](#page-145-0) . . . . . . . . . . . . . . . . . . . . . 146 [10.2.73 BswMRteStart](#page-146-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 147 [10.2.74 BswMRteStop](#page-146-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 147 [10.2.75 BswMRteSwitch](#page-146-2) . . . . . . . . . . . . . . . . . . . . . . . . . 147 [10.2.76 BswMSchMSwitch](#page-147-0) . . . . . . . . . . . . . . . . . . . . . . . . 148 [10.2.77 BswMSdClientServiceModeRequest](#page-148-0) . . . . . . . . . . . . . . 149 [10.2.78 BswMSdConsumedEventGroupModeRequest](#page-149-0) . . . . . . . . 150 [10.2.79 BswMSdServerServiceModeRequest](#page-150-0) . . . . . . . . . . . . . 151 [10.2.80 BswMSdServiceGroupSwitch](#page-151-0) . . . . . . . . . . . . . . . . . . 152 [10.2.81 BswMSetFirewallState](#page-152-0) . . . . . . . . . . . . . . . . . . . . . . 153 [10.2.82 BswMSwitchIPduMode](#page-153-0) . . . . . . . . . . . . . . . . . . . . . 154 [10.2.83 BswMTimerControl](#page-153-1) . . . . . . . . . . . . . . . . . . . . . . . 154 [10.2.84 BswMTriggerIPduSend](#page-155-0) . . . . . . . . . . . . . . . . . . . . . 156

11 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

[10.2.85 BswMUserCallout](#page-155-1) . . . . . . . . . . . . . . . . . . . . . . . . 156 [10.2.86 BswMActionList](#page-156-0) . . . . . . . . . . . . . . . . . . . . . . . . . 157 [10.2.87 BswMActionListItem](#page-157-0) . . . . . . . . . . . . . . . . . . . . . . . 158 [10.2.88 BswMRteModeRequestPort](#page-159-0) . . . . . . . . . . . . . . . . . . . 160 [10.2.89 BswMSwitchPort](#page-160-0) . . . . . . . . . . . . . . . . . . . . . . . . . 161 [10.2.90 BswMGeneral](#page-161-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 162 [10.2.91 BswMUserIncludeFiles](#page-167-0) . . . . . . . . . . . . . . . . . . . . . 168 [10.3 Published Information](#page-167-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 168

[A Not applicable requirements](#page-168-0) 169

[B Change history of AUTOSAR traceable items](#page-169-0) 170

12 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

[lease R23-11](#page-169-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 170 [B.1.1 Added Specification Items in R23-11](#page-169-2) . . . . . . . . . . . . . . 170 [B.1.2 Changed Specification Items in R23-11](#page-170-0) . . . . . . . . . . . . 171 [B.1.3 Deleted Specification Items in R23-11](#page-170-1) . . . . . . . . . . . . . 171 [B.1.4 Added Constraints in R23-11](#page-171-0) . . . . . . . . . . . . . . . . . . 172 [B.1.5 Changed Constraints in R23-11](#page-171-1) . . . . . . . . . . . . . . . . 172 [B.1.6 Deleted Constraints in R23-11](#page-171-2) . . . . . . . . . . . . . . . . . 172

[B.1 Traceable item history of this document according to AUTOSAR Re-](#page-169-1)

<span id="page-12-0"></span>**1 Introduction and functional overview**

Basic Software module BSW Mode Manager (BswM).

This specification specifies the functionality, API and the configuration of the AUTOSAR

The BSW Mode Manager is the module that implements the part of the Vehicle Mode Management and Application Mode Management concept that resides in the BSW. Its responsibility is to arbitrate mode requests from application layer SW-Cs or other BSW modules based on simple rules, and perform actions based on the arbitration result.

13 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

<span id="page-13-0"></span>**2 Acronyms and abbreviations**

BSWMD Basic Software Module Description

SWCD Software Component Description

**Table 2.1: Table of acronyms and abbreviations**

14 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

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

15 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

AUTOSAR\_CP\_SWS\_BSWGeneral

AUTOSAR\_CP\_SRS\_BSWGeneral

AUTOSAR\_CP\_SRS\_ModeManagement

<span id="page-14-6"></span>[4] Requirements on Mode Management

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

16 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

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

17 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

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

18 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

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

The J1939Nm provides a state indication via [BswM\\_J1939Nm\\_StateChangeNoti-](#page-66-2)

BswM will use the Nm\_EnableCommunication and Nm\_DisableCommunication

Example: In "Disable Normal Communication" mode, the BswM needs to disable NM

The NvM module reports the state of its blocks to the BswM via "integration code" registered as NvM callbacks. BswM has actions causing the NvM to read and write all

The BswM receives status indications from Sd via several exported APIs (see chapter [8.3](#page-55-2) for examples). These status indications from Sd can be configured as [BswMMod-](#page-101-1)

19 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

The Nm uses [BswM\\_Nm\\_CarWakeUpIndication](#page-69-1) to indicate a CarWakeup.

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

[eRequestSource](#page-101-1)s.

[fication](#page-66-2).

The BswM may use interfaces in AUTOSAR BSW modules that are not explicitly de-

20 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

<span id="page-19-0"></span>**5.19 File structure**

fined within this specification.

[\[SWS\\_BswM\\_00002\]](#page-65-1) [\[SWS\\_BswM\\_00043\]](#page-65-2) [\[SWS\\_BswM\\_00044\]](#page-65-3) [\[SWS\\_BswM\\_00261\]](#page-36-1)

[\[SWS\\_BswM\\_00240\]](#page-38-4) [\[SWS\\_BswM\\_00242\]](#page-93-1) [\[SWS\\_BswM\\_00243\]](#page-93-2) [\[SWS\\_BswM\\_00256\]](#page-94-0)

[\[SWS\\_BswM\\_00001\]](#page-53-2) [\[SWS\\_BswM\\_00237\]](#page-53-3)

[\[SWS\\_BswM\\_00045\]](#page-65-4) [\[SWS\\_BswM\\_00089\]](#page-72-2) [\[SWS\\_BswM\\_00090\]](#page-72-3) [\[SWS\\_BswM\\_00091\]](#page-57-1) [\[SWS\\_BswM\\_00093\]](#page-59-1) [\[SWS\\_BswM\\_00095\]](#page-56-2) [\[SWS\\_BswM\\_00097\]](#page-63-1) [\[SWS\\_BswM\\_00099\]](#page-64-3) [\[SWS\\_BswM\\_00101\]](#page-68-2) [\[SWS\\_BswM\\_00103\]](#page-61-2) [\[SWS\\_BswM\\_00110\]](#page-71-1) [\[SWS\\_BswM\\_00113\]](#page-69-2) [\[SWS\\_BswM\\_00133\]](#page-61-3) [\[SWS\\_BswM\\_00150\]](#page-57-2) [\[SWS\\_BswM\\_00154\]](#page-71-2) [\[SWS\\_BswM\\_00206\]](#page-73-1) [\[SWS\\_BswM\\_00209\]](#page-74-1) [\[SWS\\_BswM\\_00212\]](#page-74-2) [\[SWS\\_BswM\\_00228\]](#page-62-1) [\[SWS\\_BswM\\_00229\]](#page-62-2)

[\[SWS\\_BswM\\_00119\]](#page-60-2) [\[SWS\\_BswM\\_00120\]](#page-60-3)

[\[SWS\\_BswM\\_00007\]](#page-76-3) [\[SWS\\_BswM\\_00008\]](#page-76-4)

[\[SWS\\_BswM\\_00002\]](#page-65-1) [\[SWS\\_BswM\\_00042\]](#page-54-3)

[\[SWS\\_BswM\\_CONSTR\\_00001\]](#page-34-1) [\[SWS\\_BswM\\_CONSTR\\_00002\]](#page-100-1)

[\[SWS\\_BswM\\_00003\]](#page-64-2)

[\[SWS\\_BswM\\_00279\]](#page-167-2)

[\[SWS\\_BswM\\_00268\]](#page-63-2)

[\[SWS\\_BswM\\_00002\]](#page-65-1)

[\[SWS\\_BswM\\_00002\]](#page-65-1)

[\[SWS\\_BswM\\_00213\]](#page-54-4)

[\[SWS\\_BswM\\_00002\]](#page-65-1)

The following tables reference the requirements specified in [\[3\]](#page-14-5) and [\[4\]](#page-14-6) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific

requirement this means that this requirement is not fulfilled by this document.

**Requirement Description Satisfied by**

able to initialize variables and hardware in a separate initialization

Modules shall only import the necessary information

<span id="page-20-5"></span>**[SRS\_BSW\_00305]** Data types naming convention [\[SWS\\_BswM\\_00041\]](#page-54-2)

Modules shall check passed API

implemented by AUTOSAR Basic Software Modules shall be void

specifications shall specify at least in the description which other modules

<span id="page-20-3"></span>**[SRS\_BSW\_00385]** List possible error notifications [\[SWS\\_BswM\\_00230\]](#page-37-3)

5

21 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

post-build configuration

parameters for validity

version and identification information

Modules shall provide configuration rules and constraints to enable

<span id="page-20-0"></span>**6 Requirements Tracing**

<span id="page-20-9"></span>**[SRS\_BSW\_00003]** All software modules shall provide

<span id="page-20-2"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall be

function

plausibility checks

<span id="page-20-1"></span>**[SRS\_BSW\_00167]** All AUTOSAR Basic Software

<span id="page-20-4"></span>**[SRS\_BSW\_00301]** All AUTOSAR Basic Software

<span id="page-20-7"></span>**[SRS\_BSW\_00323]** All AUTOSAR Basic Software

<span id="page-20-8"></span>**[SRS\_BSW\_00336]** Basic SW module shall be able to shutdown

<span id="page-20-12"></span>**[SRS\_BSW\_00358]** The return type of init() functions

<span id="page-20-13"></span>**[SRS\_BSW\_00384]** The Basic Software Module

<span id="page-20-6"></span>**[SRS\_BSW\_00404]** BSW Modules shall support

<span id="page-20-10"></span>**[SRS\_BSW\_00344]** BSW Modules shall support link-time configuration

they require

<span id="page-20-11"></span>**[SRS\_BSW\_00405]** BSW Modules shall support multiple configuration sets

[\[SWS\\_BswM\\_00077\]](#page-72-4) [\[SWS\\_BswM\\_00078\]](#page-57-3) [\[SWS\\_BswM\\_00079\]](#page-59-2) [\[SWS\\_BswM\\_00080\]](#page-56-3) [\[SWS\\_BswM\\_00081\]](#page-63-3) [\[SWS\\_BswM\\_00082\]](#page-64-4) [\[SWS\\_BswM\\_00083\]](#page-68-3) [\[SWS\\_BswM\\_00084\]](#page-60-4) [\[SWS\\_BswM\\_00086\]](#page-67-1) [\[SWS\\_BswM\\_00109\]](#page-70-2) [\[SWS\\_BswM\\_00112\]](#page-69-3) [\[SWS\\_BswM\\_00132\]](#page-61-4) [\[SWS\\_BswM\\_00149\]](#page-57-4) [\[SWS\\_BswM\\_00153\]](#page-71-3) [\[SWS\\_BswM\\_00159\]](#page-58-2) [\[SWS\\_BswM\\_00205\]](#page-73-2) [\[SWS\\_BswM\\_00208\]](#page-74-3) [\[SWS\\_BswM\\_00211\]](#page-74-4) [\[SWS\\_BswM\\_00227\]](#page-62-3) [\[SWS\\_BswM\\_00266\]](#page-79-4)

[\[SWS\\_BswM\\_00213\]](#page-54-4) [\[SWS\\_BswM\\_00214\]](#page-55-4)

[\[SWS\\_BswM\\_00010\]](#page-27-1) [\[SWS\\_BswM\\_00012\]](#page-27-2) [\[SWS\\_BswM\\_00015\]](#page-32-1) [\[SWS\\_BswM\\_00016\]](#page-32-2) [\[SWS\\_BswM\\_00062\]](#page-33-0) [\[SWS\\_BswM\\_00067\]](#page-33-1) [\[SWS\\_BswM\\_00223\]](#page-33-2) [\[SWS\\_BswM\\_00252\]](#page-26-1) [\[SWS\\_BswM\\_00253\]](#page-26-2) [\[SWS\\_BswM\\_00256\]](#page-94-0)

[\[SWS\\_BswM\\_00017\]](#page-33-3) [\[SWS\\_BswM\\_00018\]](#page-33-4) [\[SWS\\_BswM\\_00019\]](#page-33-5) [\[SWS\\_BswM\\_00037\]](#page-33-6) [\[SWS\\_BswM\\_00054\]](#page-35-3) [\[SWS\\_BswM\\_00055\]](#page-35-4) [\[SWS\\_BswM\\_00062\]](#page-33-0) [\[SWS\\_BswM\\_00067\]](#page-33-1) [\[SWS\\_BswM\\_00147\]](#page-27-3) [\[SWS\\_BswM\\_00223\]](#page-33-2) [\[SWS\\_BswM\\_00271\]](#page-146-3) [\[SWS\\_BswM\\_00272\]](#page-146-4)

[\[SWS\\_BswM\\_00046\]](#page-72-5) [\[SWS\\_BswM\\_00064\]](#page-29-2) [\[SWS\\_BswM\\_00201\]](#page-80-3) [\[SWS\\_BswM\\_00203\]](#page-29-3)

[\[SWS\\_BswM\\_CONSTR\\_00001\]](#page-34-1)

[\[SWS\\_BswM\\_00236\]](#page-119-2)

5

22 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

[\[SWS\\_BswM\\_00267\]](#page-63-4)

[\[SWS\\_BswM\\_00003\]](#page-64-2)

[\[SWS\\_BswM\\_00002\]](#page-65-1)

[\[SWS\\_BswM\\_00053\]](#page-75-4)

[\[SWS\\_BswM\\_00216\]](#page-55-5)

[\[SWS\\_BswM\\_00118\]](#page-65-5)

[\[SWS\\_BswM\\_91004\]](#page-61-5)

[\[SWS\\_BswM\\_00038\]](#page-35-2)

[\[SWS\\_BswM\\_00038\]](#page-35-2)

4

**Requirement Description Satisfied by**

BSW module is initialized shall be initialized with value 0 before any APIs of the BSW module is called

function to read out the version information of a dedicated module

configuration structure as single

template shall provide means to model the defined trigger conditions

<span id="page-21-5"></span>**[SRS\_BSW\_00452]** Classification of runtime errors [\[SWS\\_BswM\\_00238\]](#page-38-5) [\[SWS\\_BswM\\_00239\]](#page-38-6)

of schedulable objects

called by BswM or EcuM

state shall be provided

Communication'

supported

configurable

Requesting and releasing the RUN

The BSW Mode Manager shall support the 'disable normal

The rules of the mode arbitration shall be pre-compile and post-build

The lists of mode transition specific actions shall be pre-compile and post-build configurable

The BSW Mode Manager shall provide an Interface to allow Mode

Requests of SW-C's

A configurable Set of Mode dependent enabled and concomitant disabled IPDU groups shall be

<span id="page-21-7"></span>**[SRS\_BSW\_00406]** A static status variable denoting if a

<span id="page-21-9"></span>**[SRS\_BSW\_00407]** Each BSW module shall provide a

<span id="page-21-10"></span>**[SRS\_BSW\_00414]** Init functions shall have a pointer to a

parameter

<span id="page-21-6"></span>**[SRS\_BSW\_00441]** Naming convention for type, macro and function

<span id="page-21-11"></span>**[SRS\_BSW\_00467]** The init / deinit services shall only be

<span id="page-21-8"></span>**[SRS\_ModeMgm\_-**

<span id="page-21-4"></span>**[SRS\_ModeMgm\_-**

<span id="page-21-3"></span>**[SRS\_ModeMgm\_-**

<span id="page-21-0"></span>**[SRS\_ModeMgm\_-**

<span id="page-21-1"></span>**[SRS\_ModeMgm\_-**

<span id="page-21-2"></span>**[SRS\_ModeMgm\_-**

**09116]**

**09174]**

**09175]**

**09177]**

**09178]**

**09179]**

<span id="page-21-12"></span>**[SRS\_BSW\_00425]** The BSW module description

implementation

[\[SWS\\_BswM\\_00009\]](#page-26-3) [\[SWS\\_BswM\\_00011\]](#page-34-2) [\[SWS\\_BswM\\_00013\]](#page-27-4) [\[SWS\\_BswM\\_00014\]](#page-28-0) [\[SWS\\_BswM\\_00023\]](#page-34-3) [\[SWS\\_BswM\\_00035\]](#page-26-4) [\[SWS\\_BswM\\_00059\]](#page-27-5) [\[SWS\\_BswM\\_00060\]](#page-28-1) [\[SWS\\_BswM\\_00061\]](#page-27-6) [\[SWS\\_BswM\\_00064\]](#page-29-2) [\[SWS\\_BswM\\_00066\]](#page-35-5) [\[SWS\\_BswM\\_00068\]](#page-28-2) [\[SWS\\_BswM\\_00069\]](#page-28-3) [\[SWS\\_BswM\\_00075\]](#page-76-5) [\[SWS\\_BswM\\_00115\]](#page-34-4) [\[SWS\\_BswM\\_00116\]](#page-34-5) [\[SWS\\_BswM\\_00117\]](#page-27-7) [\[SWS\\_BswM\\_00189\]](#page-27-8) [\[SWS\\_BswM\\_00200\]](#page-79-5) [\[SWS\\_BswM\\_00203\]](#page-29-3) [\[SWS\\_BswM\\_00220\]](#page-36-2) [\[SWS\\_BswM\\_00241\]](#page-29-4) [\[SWS\\_BswM\\_00244\]](#page-93-3) [\[SWS\\_BswM\\_00245\]](#page-93-4) [\[SWS\\_BswM\\_00246\]](#page-93-5) [\[SWS\\_BswM\\_00247\]](#page-93-6) [\[SWS\\_BswM\\_00248\]](#page-93-7) [\[SWS\\_BswM\\_00252\]](#page-26-1) [\[SWS\\_BswM\\_00253\]](#page-26-2) [\[SWS\\_BswM\\_00254\]](#page-26-5) [\[SWS\\_BswM\\_00255\]](#page-26-6) [\[SWS\\_BswM\\_00257\]](#page-28-4) [\[SWS\\_BswM\\_00258\]](#page-28-5) [\[SWS\\_BswM\\_00262\]](#page-36-3) [\[SWS\\_BswM\\_00263\]](#page-36-4) [\[SWS\\_BswM\\_00264\]](#page-36-5) [\[SWS\\_BswM\\_00265\]](#page-36-6) [\[SWS\\_BswM\\_00269\]](#page-133-1)

[\[SWS\\_BswM\\_00038\]](#page-35-2) [\[SWS\\_BswM\\_00202\]](#page-80-4)

[\[SWS\\_BswM\\_00046\]](#page-72-5) [\[SWS\\_BswM\\_00047\]](#page-56-4) [\[SWS\\_BswM\\_00048\]](#page-59-3) [\[SWS\\_BswM\\_00049\]](#page-56-5) [\[SWS\\_BswM\\_00050\]](#page-63-5) [\[SWS\\_BswM\\_00051\]](#page-64-5) [\[SWS\\_BswM\\_00052\]](#page-68-4) [\[SWS\\_BswM\\_00058\]](#page-67-2) [\[SWS\\_BswM\\_00064\]](#page-29-2) [\[SWS\\_BswM\\_00104\]](#page-70-3) [\[SWS\\_BswM\\_00131\]](#page-61-6) [\[SWS\\_BswM\\_00148\]](#page-57-5) [\[SWS\\_BswM\\_00152\]](#page-71-4) [\[SWS\\_BswM\\_00156\]](#page-68-5) [\[SWS\\_BswM\\_00158\]](#page-58-3) [\[SWS\\_BswM\\_00165\]](#page-66-3) [\[SWS\\_BswM\\_00193\]](#page-55-6) [\[SWS\\_BswM\\_00194\]](#page-66-4) [\[SWS\\_BswM\\_00203\]](#page-29-3) [\[SWS\\_BswM\\_00204\]](#page-72-6) [\[SWS\\_BswM\\_00207\]](#page-73-3) [\[SWS\\_BswM\\_00210\]](#page-74-5) [\[SWS\\_BswM\\_00214\]](#page-55-4) [\[SWS\\_BswM\\_00216\]](#page-55-5) [\[SWS\\_BswM\\_00217\]](#page-58-4) [\[SWS\\_BswM\\_00235\]](#page-69-4) [\[SWS\\_BswM\\_00249\]](#page-66-5) [\[SWS\\_BswM\\_00250\]](#page-109-1) [\[SWS\\_BswM\\_00283\]](#page-85-1) [\[SWS\\_BswM\\_91001\]](#page-62-4) [\[SWS\\_BswM\\_91003\]](#page-60-5) [\[SWS\\_BswM\\_91004\]](#page-61-5)

[\[SWS\\_BswM\\_00039\]](#page-35-6) [\[SWS\\_BswM\\_00040\]](#page-35-7)

[\[SWS\\_BswM\\_00011\]](#page-34-2) [\[SWS\\_BswM\\_00023\]](#page-34-3) [\[SWS\\_BswM\\_00066\]](#page-35-5) [\[SWS\\_BswM\\_00260\]](#page-34-6)

[\[SWS\\_BswM\\_00148\]](#page-57-5)

[\[SWS\\_BswM\\_00259\]](#page-113-1)

[\[SWS\\_BswM\\_00251\]](#page-29-5)

[\[SWS\\_BswM\\_00038\]](#page-35-2)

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

23 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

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

[\[SWS\\_BSWM\\_91010\]](#page-83-3) [\[SWS\\_BSWM\\_91011\]](#page-81-3) [\[SWS\\_BSWM\\_91012\]](#page-81-4) [\[SWS\\_BSWM\\_91013\]](#page-83-4) [\[SWS\\_BSWM\\_91014\]](#page-82-5) [\[SWS\\_BSWM\\_91015\]](#page-81-5) [\[SWS\\_BSWM\\_91016\]](#page-82-6) [\[SWS\\_BSWM\\_91018\]](#page-82-7) [\[SWS\\_BswM\\_00287\]](#page-46-0) [\[SWS\\_BswM\\_00288\]](#page-46-1) [\[SWS\\_BswM\\_00289\]](#page-46-2) [\[SWS\\_BswM\\_00290\]](#page-46-3) [\[SWS\\_BswM\\_00291\]](#page-46-4) [\[SWS\\_BswM\\_00292\]](#page-46-5) [\[SWS\\_BswM\\_00293\]](#page-46-6) [\[SWS\\_BswM\\_00294\]](#page-47-0) [\[SWS\\_BswM\\_00295\]](#page-47-1) [\[SWS\\_BswM\\_00296\]](#page-47-2) [\[SWS\\_BswM\\_00297\]](#page-47-3) [\[SWS\\_BswM\\_00298\]](#page-47-4) [\[SWS\\_BswM\\_00299\]](#page-48-1) [\[SWS\\_BswM\\_00300\]](#page-48-2) [\[SWS\\_BswM\\_00301\]](#page-48-3) [\[SWS\\_BswM\\_00302\]](#page-48-4) [\[SWS\\_BswM\\_00303\]](#page-48-5) [\[SWS\\_BswM\\_00304\]](#page-49-1) [\[SWS\\_BswM\\_00305\]](#page-49-2) [\[SWS\\_BswM\\_00306\]](#page-49-3) [\[SWS\\_BswM\\_00307\]](#page-49-4) [\[SWS\\_BswM\\_00308\]](#page-50-0) [\[SWS\\_BswM\\_00309\]](#page-50-1) [\[SWS\\_BswM\\_00310\]](#page-50-2) [\[SWS\\_BswM\\_00311\]](#page-50-3) [\[SWS\\_BswM\\_00312\]](#page-50-4) [\[SWS\\_BswM\\_00313\]](#page-50-5) [\[SWS\\_BswM\\_00314\]](#page-50-6) [\[SWS\\_BswM\\_00315\]](#page-51-1) [\[SWS\\_BswM\\_00316\]](#page-51-2) [\[SWS\\_BswM\\_00317\]](#page-51-3) [\[SWS\\_BswM\\_00318\]](#page-51-4)

4

**Table 6.1: RequirementsTracing**

24 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

No description [\[SWS\\_BSWM\\_91006\]](#page-84-4) [\[SWS\\_BSWM\\_91007\]](#page-80-5)

[\[SWS\\_BswM\\_00319\]](#page-51-5)

[\[SWS\\_BswM\\_CONSTR\\_00007\]](#page-50-7)

**Requirement Description Satisfied by**

<span id="page-23-1"></span>**[SRS\_yyy\_xxxxx]** No description [\[SWS\\_BSWM\\_91009\]](#page-84-5)

<span id="page-23-0"></span>**[SRS\_ModeMgm\_-**

**09280]**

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

25 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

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

[10.2.](#page-89-2)

The logical expression that comprises a mode arbitration rule can use different operators such as AND, OR, XOR, NOT and NAND. Each term in the expression corresponds to a mode request condition. If the mode condition references a [BswMModeRequest-](#page-97-1)[Port](#page-97-1), the condition will verify if a requested or indicated mode is EQUAL or NOT\_ EQUAL to a certain mode. If the condition references a [BswMEventRequestPort](#page-96-2), the condition will verify if the request port is SET or CLEAR. [BswMEventRequest-](#page-96-2)[Port](#page-96-2) events requests differ from mode requests in that the requester sends no requested mode/value to the BswM and as such, there is no mode condition for the BswM to evaluate. Rather, there is only the reception of the event for the BswM to evaluate. When the requester sends/calls the event, then the [BswMEventRequestPort](#page-96-2) will be in a SET state. The BswM can then later place the [BswMEventRequestPort](#page-96-2) into a CLEAR state by executing a [BswMClearEventRequest](#page-127-2) action. An example rule with two conditions is shown in Figure [7.1.](#page-25-1) The rules and the set of available logical operations are defined as a part of the ECU configuration described in chapter

<span id="page-25-1"></span>**Figure 7.1: Pseudocode representation of an example rule with two conditions.**

26 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

<span id="page-26-1"></span>**[SWS\_BswM\_00252]** dWhen a [BswMModeCondition](#page-93-8) has [BswMConditionType](#page-94-1) =

• if the [BswMEventRequestPort](#page-96-2) is in a SET state, then the [BswMModeCondi-](#page-93-8)

• if the [BswMEventRequestPort](#page-96-2) is in a CLEAR state, then the [BswMModeCon-](#page-93-8)

<span id="page-26-2"></span>**[SWS\_BswM\_00253]** dWhen a [BswMModeCondition](#page-93-8) has [BswMConditionType](#page-94-1) =

• if the [BswMEventRequestPort](#page-96-2) is in a SET state, then the [BswMModeCondi-](#page-93-8)

• if the [BswMEventRequestPort](#page-96-2) is in a CLEAR state, then the [BswMModeCon-](#page-93-8)

<span id="page-26-5"></span>**[SWS\_BswM\_00254]** dWhen the BswM receives an event on a configured [BswMEven](#page-96-2)[tRequestPort](#page-96-2) (e.g. [BswM\\_ComM\\_InitiateReset](#page-58-5) is called by the ComM), the [BswMEventRequestPort](#page-96-2) shall be placed in a SET state.c*[\(SRS\\_ModeMgm\\_09180\)](#page-22-0)*

<span id="page-26-6"></span>**[SWS\_BswM\_00255]** dWhen a [BswMClearEventRequest](#page-127-2) action is executed on a [BswMEventRequestPort](#page-96-2), the [BswMEventRequestPort](#page-96-2) shall be placed in a

As mentioned above, the BswM accepts mode requests and mode indications as input for the mode arbitration. Mode requests normally originate from the application SW-Cs but may also originate from other BSW modules such as the DCM. Mode indications are always issued by other BSW modules, such as the different bus specific State Managers and the EcuM. In this document, the generic term mode arbitration request

<span id="page-26-3"></span>**[SWS\_BswM\_00009]** dThe BswM shall perform mode arbitration based on incoming

<span id="page-26-4"></span>**[SWS\_BswM\_00035]** dThe BswM shall perform mode arbitration based on incoming

**[SWS\_BswM\_00278]** dThe BswM shall perform mode arbitration based on event re-

Note: All mode arbitration requests (requests and indications) are handled in the same way by the BswM. They are configured by selection of the corresponding mode condi-

27 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

BSWM\_EVENT\_IS\_CLEARED and references a [BswMEventRequestPort](#page-96-2):

BSWM\_EVENT\_IS\_SET and references a [BswMEventRequestPort](#page-96-2):

[tion](#page-93-8) shall evaluate to TRUE

[dition](#page-93-8) shall evaluate to FALSE

[tion](#page-93-8) shall evaluate to FALSE

[dition](#page-93-8) shall evaluate to TRUE

CLEAR state.c*[\(SRS\\_ModeMgm\\_09180\)](#page-22-0)*

<span id="page-26-0"></span>**7.1.3 Requirements of Mode Arbitration**

mode requests.c*[\(SRS\\_ModeMgm\\_09180\)](#page-22-0)*

mode indications.c*[\(SRS\\_ModeMgm\\_09180\)](#page-22-0)*

quests as well as the clearing of event requests.c*()*

corresponds either to a mode indication or to a mode request.

tion type in the [BswMModeRequestSource](#page-101-1) configuration container.

c*[\(SRS\\_ModeMgm\\_09180,](#page-22-0) [SRS\\_ModeMgm\\_09177\)](#page-21-0)*

c*[\(SRS\\_ModeMgm\\_09180,](#page-22-0) [SRS\\_ModeMgm\\_09177\)](#page-21-0)*

<span id="page-27-1"></span>**[SWS\_BswM\_00010]** dThe BswM shall perform mode arbitration using configured

<span id="page-27-2"></span>**[SWS\_BswM\_00012]** dThe mode arbitration rules shall be configurable using the mod-

<span id="page-27-7"></span>**[SWS\_BswM\_00117]** dBswM is not allowed to use results of previous arbitration rule

Note: Requirement [\[SWS\\_BswM\\_00117\]](#page-27-7) exists to prohibit using the results of rule evaluations as the input to other rule evaluations. It is largely satisfied by the existing structure of the BswM Configuration containers, because the configurable inputs for

<span id="page-27-3"></span>**[SWS\_BswM\_00147]** dThe action(s) invoked as a result of evaluating a BswM arbitration rule may be called only in the context of an action list.c*[\(SRS\\_ModeMgm\\_09178\)](#page-21-1)*

<span id="page-27-8"></span>**[SWS\_BswM\_00189]** dThe BswM shall perform mode arbitration based on incoming

There are two different ways to schedule the processing of the mode arbitration. It is either done immediately within the context of a mode request/indication, or deferred

An 'immediate' request is executed in the context of the caller. It is the responsibility of the system integrator to ensure that execution of the action list does not jeopardize

Especially, if the caller runs (or may run) in interrupt context, the restrictions concerning

The difference between immediate and deferred operation is shown in the sequence

<span id="page-27-6"></span>**[SWS\_BswM\_00061]** dA mode arbitration rule may contain any combination of imme-

<span id="page-27-4"></span>**[SWS\_BswM\_00013]** dIt shall be possible to configure the BswM to execute the mode arbitration immediately upon a mode arbitration request. This is configured by setting the [BswMRequestProcessing](#page-98-1) configuration parameter (within the [BswMMod-](#page-97-1)

<span id="page-27-5"></span>**[SWS\_BswM\_00059]** dOnly the mode arbitration rules that use a specific immediate mode condition shall be evaluated by the BswM within the context of that specific mode

28 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

diate and deferred mode arbitration requests.c*[\(SRS\\_ModeMgm\\_09180\)](#page-22-0)*

[eRequestPort](#page-97-1) container) to BSWM\_IMMEDIATE.c*[\(SRS\\_ModeMgm\\_09180\)](#page-22-0)*

evaluations as input for the logical expressions.c*[\(SRS\\_ModeMgm\\_09180\)](#page-22-0)*

logical expressions excludes the results of previous rule evaluations.

rules.c*[\(SRS\\_ModeMgm\\_09177\)](#page-21-0)*

ule configuration parameters.c*[\(SRS\\_ModeMgm\\_09177\)](#page-21-0)*

mode switch notifications.c*[\(SRS\\_ModeMgm\\_09180\)](#page-22-0)*

<span id="page-27-0"></span>**7.1.3.1 Immediate and Deferred Operation**

(cyclically) to the main function of the BswM.

usage of system functions in interrupt context apply.

request/indication.c*[\(SRS\\_ModeMgm\\_09180\)](#page-22-0)*

system performance or consistency.

diagrams in section [9.1](#page-87-1) and [9.2.](#page-88-0)

<span id="page-28-0"></span>**[SWS\_BswM\_00014]** dIt shall (also) be possible to defer the mode arbitration until the execution of the main function of the BswM. This is configured by setting the [BswM-](#page-98-1)[RequestProcessing](#page-98-1) configuration parameter (within the [BswMModeRequestPort](#page-97-1)

<span id="page-28-4"></span>**[SWS\_BswM\_00257]** dIt shall be possible to configure the BswM to execute the mode arbitration immediately when an event is set. This is configured by setting the [BswMEventRequestProcessing](#page-97-2) configuration parameter (within the [BswMEven-](#page-96-2)

<span id="page-28-5"></span>**[SWS\_BswM\_00258]** dIt shall (also) be possible to defer the mode arbitration until the execution of the main function of the BswM. This is configured by setting the [BswMEventRequestProcessing](#page-97-2) configuration parameter (within the [BswMEven-](#page-96-2)

<span id="page-28-1"></span>**[SWS\_BswM\_00060]** dAll rules that use at least one deferred mode condition shall be evaluated during every execution of the main function of BswM.c*[\(SRS\\_ModeMgm\\_-](#page-22-0)*

<span id="page-28-2"></span>**[SWS\_BswM\_00068]** dBswM shall postpone mode arbitration requests received during the processing of its main function until it is finished. Any such postponed IM-MEDIATE requests shall be processed directly before the BswM main function exits. Any such postponed DEFERRED requests shall be processed in the next subsequent

<span id="page-28-3"></span>**[SWS\_BswM\_00069]** dBswM shall postpone mode arbitration requests received during the processing of an IMMEDIATE request until it is finished. Any such postponed IMMEDIATE requests shall be processed directly after the processing of the original IMMEDIATE request. Any such postponed DEFERRED requests shall be processed

The BswM implementation can choose to use protection mechanisms (e.g. Exclusive Area) in order to guarantee that the execution of actions or of the BswM main function

Terminology clarification for port "updating": Any mode request port has an associated

**[SWS\_BswM\_00281]** dBswM shall update the value of an IMMEDIATE mode request port directly before the arbitration actually takes place and not when the mode request

**[SWS\_BswM\_00282]** dBswM shall update the value of a DEFERRED mode request

29 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

in the next subsequent BswM main function.c*[\(SRS\\_ModeMgm\\_09180\)](#page-22-0)*

value\state. Updating a port would mean changing its value\state.

does not get interrupted by any other task (for example a higher-priority task).

[tRequestPort](#page-96-2) container) to BSWM\_IMMEDIATE.c*[\(SRS\\_ModeMgm\\_09180\)](#page-22-0)*

[tRequestPort](#page-96-2) container) to BSWM\_DEFERRED.c*[\(SRS\\_ModeMgm\\_09180\)](#page-22-0)*

container) to BSWM\_DEFERRED.c*[\(SRS\\_ModeMgm\\_09180\)](#page-22-0)*

BswM main function.c*[\(SRS\\_ModeMgm\\_09180\)](#page-22-0)*

port when the mode request port is triggered.c*()*

*[09180\)](#page-22-0)*

port is triggered.c*()*

<span id="page-29-0"></span>**7.1.4 Arbitration Behavior after Initialization**

for each [BswMModeRequestPort](#page-97-1) in the configuration.

by the configuration container [BswMModeInitValue](#page-98-2).

*[ModeMgm\\_09180\)](#page-22-0)*

<span id="page-29-1"></span>**7.2 Mode Control**

[7.2.4.](#page-35-0)

The behavior of the mode arbitration of BswM after initialization is controlled by the configuration container [BswMModeInitValue](#page-98-2). This parameter may be configured once

<span id="page-29-2"></span>**[SWS\_BswM\_00064]** dIf the container [BswMModeInitValue](#page-98-2) does not exist or the ModeRequest does not already have an initial value, the BswM shall treat the corresponding mode condition as undefined and not use it for mode arbitration until the corresponding mode arbitration request has been updated for the first time.c*[\(SRS\\_-](#page-21-2)*

<span id="page-29-4"></span>**[SWS\_BswM\_00241]** dBswM shall only arbitrate rules that do not contain any unde-

The initial value of each [BswMModeRequestPort](#page-97-1) after initialization may be controlled

<span id="page-29-3"></span>**[SWS\_BswM\_00203]** dIn case [BswMModeInitValue](#page-98-2) is defined the BswM shall initialize the corresponding [BswMModeRequestSource](#page-101-1) with either the [BswMBswMod](#page-98-3)[eInitValue](#page-98-3) or the [BswMCompuScaleModeValue](#page-99-1) while the BswM is initialized. The BswM shall reject configurations which contain both a [BswMBswModeInitValue](#page-98-3) and a [BswMCompuScaleModeValue](#page-99-1) for a single [BswMModeInitValue](#page-98-2). This initialization value shall be used for the arbitration rule until the corresponding mode arbitration request has been updated e.g. each call of [BswM\\_RequestMode](#page-72-7) shall update the GenericRequest mode.c*[\(SRS\\_ModeMgm\\_09179,](#page-21-2) [SRS\\_ModeMgm\\_09228,](#page-22-1) [SRS\\_-](#page-22-0)*

Note: the Rte and SchM modes always have an intial value (see [SRS\_Rte\_00116])

shall be initialized to a CLEAR state.c*[\(SRS\\_ModeMgm\\_09183\)](#page-22-2)*

2. Links to other action lists to be included in the execution.

The actions in an Action List can be of three types:

<span id="page-29-5"></span>**[SWS\_BswM\_00251]** dUpon initialization of the BswM, all [BswMEventRequestPort](#page-96-2)s

The Mode Control part of BswM performs all required actions based on the results of the mode arbitration. This is done using Action Lists. An Action List is an ordered list

1. Calls to other BSW modules or the RTE. A set of pre-defined actions are listed in

3. Mode arbitration rules. These rules will be evaluated when the corresponding

30 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

of actions that the BswM executes when triggered by the Mode Arbitration.

action list is executed. In this way, a hierarchy of rules is obtained.

fined mode conditions within its logical expressions.c*[\(SRS\\_ModeMgm\\_09180\)](#page-22-0)*

*[ModeMgm\\_09179,](#page-21-2) [SRS\\_ModeMgm\\_09228,](#page-22-1) [SRS\\_ModeMgm\\_09180\)](#page-22-0)*

The BswM is not required to store or react on any BSW module specific return values on its performed actions. Due to this, the different state managers in the BSW indicate

However, if an error (E\_NOT\_OK) is returned, the BswM can issue a Det Runtime Error

<span id="page-30-1"></span>**Figure 7.2: Example showing two action lists**

As shown in Figure [7.2,](#page-30-1) the BswM may contain multiple Action Lists, and a single Action List can hold multiple actions. To reduce the overall number of action lists, it shall be possible to cascade them. An element of an action list can either be a concrete action or a reference to another action list, or as stated above, a rule to be executed by the mode arbitration. There shall be a flag connected to every action list entry that states its type (action/reference/rule). There shall be no difference between the way a list with concrete actions and the way a list with references or even a mixed list, is activated.

1. The Mode Requester SW-C requests mode A through its Sender Port. The RTE distributes the request and the BswM receives it through its Receiver Port.

31 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

Figure [7.3](#page-32-3) shows the minimal processing cycle for a Mode Request:

their current state to the BswM to be used as input for the mode arbitration.

and/or cancel the currently executing action list.

<span id="page-30-0"></span>**7.2.1 Mode Processing Cycle**

2. The BswM evaluates its rules either as a result of a received mode arbitration

3. The corresponding Action List is executed according to the selected execution

4. When executing the Action List, the BswM may issue one or several calls to the RTE Switch API [\[5\]](#page-14-7) as actions to inform the affected SW-Cs about the arbitration result. Any SW-C, especially the mode requester can register to receive the mode

Note that the mode requester can only receive the mode switch indications from the local BswM; this is true also for requests that originate from a different ECU

32 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

request, or cyclically during the execution of the BswM main function.

method (see section "Triggered and Conditional action lists").

switch indications.

that is made by a local proxy SW-C.

<span id="page-32-3"></span>**Figure 7.3: Mode Processing Cycle**

<span id="page-32-2"></span>**[SWS\_BswM\_00016]** dThe BswM shall perform mode control by means of action lists that are executed as a result of rule evaluation in the mode arbitration.c*[\(SRS\\_-](#page-21-0)*

<span id="page-32-1"></span>**[SWS\_BswM\_00015]** dFor each rule of the mode arbitration, BswM shall be able to execute different action lists based on if the rule evaluates to True or False.c*[\(SRS\\_-](#page-21-0)*

33 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

<span id="page-32-0"></span>**7.2.2 Requirements on Mode Control**

*[ModeMgm\\_09177\)](#page-21-0)*

*[ModeMgm\\_09177\)](#page-21-0)*

<span id="page-33-3"></span>**[SWS\_BswM\_00017]** dAn action list comprises a set of actions that BswM shall exe-

<span id="page-33-4"></span>**[SWS\_BswM\_00018]** dAn action list may contain links to other action lists that BswM

<span id="page-33-5"></span>**[SWS\_BswM\_00019]** dAn action list may also include links to mode arbitration rules that BswM shall evaluate within the scope of the execution of the current action list.c

<span id="page-33-1"></span>**[SWS\_BswM\_00067]** dIf a rule is included in an action list as specified in [\[SWS\\_BswM\\_00019\]](#page-33-5), any action list execution resulting from that evaluation shall be executed by BswM before it continues to execute the original action list.c*[\(SRS\\_-](#page-21-0)*

<span id="page-33-6"></span>**[SWS\_BswM\_00037]** dIf cascaded action lists are used (i.e. using references to other rules or action lists) the action list structure may contain up to seven (7) hierarchic

Note: The purpose of this limit is to make testing of BswM implementations and generator tools possible. The limit must be checked by the generator tool.c*[\(SRS\\_ModeMgm\\_-](#page-21-1)*

<span id="page-33-0"></span>**[SWS\_BswM\_00062]** dAction lists associated with rules evaluated in the context of the mode arbitration request shall be executed by BswM immediately when triggered

Rationale: This allows very short latencies on mode requests when necessary.c*[\(SRS\\_-](#page-21-0)*

<span id="page-33-2"></span>**[SWS\_BswM\_00223]** dIf a top-level action list is triggered by multiple rules during mode arbitration, this shall result in a single trigger to execute the action list during

A top-level action list is an action list which is directly executed by a top-level rule (i.e. a rule which is not nested within an action list), and which is not nested within another action list. [\[SWS\\_BswM\\_00223\]](#page-33-2) only applies to top-level action lists. [\[SWS\\_BswM\\_00223\]](#page-33-2) does not apply to nested rules and nested action lists, since their

**[SWS\_BswM\_00275]** dIf more than one top-level Action List is to be executed during Mode Control, the order of execution shall start with the highest BswMActionListPriority and continue to the lowest. In cases where [BswMActionListPriority](#page-157-1) are the

**[SWS\_BswM\_00276]** dThe [BswMActionListPriority](#page-157-1) shall be ignored for action

**[SWS\_BswM\_00277]** dAn Action List with no [BswMActionListPriority](#page-157-1) shall be

34 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

by the mode arbitration, and not be deferred to the main function execution.

order within the parent action list is user-defined and should be respected.

interpreted as having a [BswMActionListPriority](#page-157-1) equal to 0.c*()*

mode control.c*[\(SRS\\_ModeMgm\\_09177,](#page-21-0) [SRS\\_ModeMgm\\_09178\)](#page-21-1)*

cute in an ordered manner.c*[\(SRS\\_ModeMgm\\_09178\)](#page-21-1)*

shall include in the execution.c*[\(SRS\\_ModeMgm\\_09178\)](#page-21-1)*

*[ModeMgm\\_09177,](#page-21-0) [SRS\\_ModeMgm\\_09178\)](#page-21-1)*

*[ModeMgm\\_09177,](#page-21-0) [SRS\\_ModeMgm\\_09178\)](#page-21-1)*

same, the order of execution is arbitrary.c*()*

lists which are not top-level action lists.c*()*

*[\(SRS\\_ModeMgm\\_09178\)](#page-21-1)*

levels.

*[09178\)](#page-21-1)*

<span id="page-34-1"></span>**[SWS\_BswM\_CONSTR\_00001]** dThe BswM shall reject configurations where a [BswMActionList](#page-156-1) contains [BswMActionListItem](#page-157-2)s with same-valued [BswMAc-](#page-158-0)

<span id="page-34-6"></span>**[SWS\_BswM\_00260]** dWhen executing a [BswMActionList](#page-156-1): the BswM shall start with the [BswMActionListItem](#page-157-2) that has the lowest-valued [BswMActionListIte](#page-158-0)[mIndex](#page-158-0). Subsequent [BswMActionListItem](#page-157-2)s shall be executed in increasing order

Within an action list, the configured [BswMActionListItemIndex](#page-158-0)es do not necessarily need to be contiguous or zero-based. The BswM will start execution of the action list item with the lowest index, and continue to the one with the highest. If the indexes

Because the action list is an ordered list, it is not allowed to configure [BswMAction-](#page-158-0)

There are two ways that an action list may be executed based on evaluation of rules. Either it is executed every time the rule is evaluated with the corresponding result, or only when the evaluation result has changed from the previous evaluation. The execution method for an action list is configured using the [BswMActionListExecution](#page-156-2)

However, for a nested action list which is not directly referenced by rules, the [BswMAc](#page-156-2)[tionListExecution](#page-156-2) parameter (e.g. BSWM\_CONDITION or BSWM\_TRIGGER) has no meaning, and will have no effect on the way that the nested action list is executed. Such a nested action list (i.e. not directly referenced by rules) is accordingly

<span id="page-34-2"></span>**[SWS\_BswM\_00011]** dIf a True action list is configured for triggered execution, the BswM shall only execute it when the evaluation of the corresponding rule changes

<span id="page-34-3"></span>**[SWS\_BswM\_00023]** dIf a False action list is configured for triggered execution the BswM shall only execute it when the evaluation of the corresponding rule changes

<span id="page-34-4"></span>**[SWS\_BswM\_00115]** dIf a True action list is configured for conditional execution, the BswM shall execute it every time the corresponding rule is evaluated to True.c*[\(SRS\\_-](#page-22-0)*

<span id="page-34-5"></span>**[SWS\_BswM\_00116]** dIf a False action list is configured for conditional execution, the BswM shall execute it every time the corresponding rule is evaluated to False.c*[\(SRS\\_-](#page-22-0)*

35 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

from False to True.c*[\(SRS\\_ModeMgm\\_09180,](#page-22-0) [SRS\\_ModeMgm\\_09230\)](#page-22-3)*

from True to False.c*[\(SRS\\_ModeMgm\\_09180,](#page-22-0) [SRS\\_ModeMgm\\_09230\)](#page-22-3)*

[tionListItemIndex](#page-158-0)es.c*[\(SRS\\_ModeMgm\\_09178,](#page-21-1) [SRS\\_BSW\\_00167\)](#page-20-1)*

of their [BswMActionListItemIndex](#page-158-0).c*[\(SRS\\_ModeMgm\\_09230\)](#page-22-3)*

have "gaps" (i.e. are not contiguous), these gaps will simply be ignored.

[ListItemIndex](#page-158-0)es of the same value within the context of an action list.

<span id="page-34-0"></span>**7.2.3 Triggered and Conditional action lists**

parameter (within the [BswMActionList](#page-156-1) container).

executed whenever its parent action list is executed.

*[ModeMgm\\_09180\)](#page-22-0)*

*[ModeMgm\\_09180\)](#page-22-0)*

<span id="page-35-4"></span>**[SWS\_BswM\_00055]** dThe BswM shall abort the execution of an action list if an action returns E\_NOT\_OK and the corresponding [BswMAbortOnFail](#page-157-3) configuration param-

The set of actions that are available to use in an action list is predefined. The reason for this is to ease ECU configuration and generation of BswM configuration code.

<span id="page-35-2"></span>**[SWS\_BswM\_00038]** dBswM shall be able to execute the predefined actions defined by configuration container [BswMAvailableActions](#page-124-2).c*[\(SRS\\_ModeMgm\\_09175,](#page-21-3)*

<span id="page-35-6"></span>**[SWS\_BswM\_00039]** dThe BswM shall be able to call any function in the AUTOSAR BSW even though it is not among the standardized actions defined in [BswMAvail-](#page-124-2)

<span id="page-35-7"></span>**[SWS\_BswM\_00040]** dThe BswM shall be able to call user defined functions.c*[\(SRS\\_-](#page-22-6)*

<span id="page-35-3"></span>**[SWS\_BswM\_00054]** dThe parameters of the user defined functions, and their values, shall be defined at ECU configuration time using the [BswMUserCallout](#page-155-2) configuration

The behavior of the Mode Control after initialization of the BswM is configured by the [BswMRuleInitState](#page-121-0) parameter (within the [BswMRule](#page-120-2) container). It defines the "previous evaluation result" to be used when deciding on what action list to execute after the first evaluation of a rule after initialization. The configuration parameter [BswMAc](#page-156-2)[tionListExecution](#page-156-2) (within the [BswMActionList](#page-156-1) container) also affects the action

**BswMRuleInitState BswMActionListExecution Rule evaluated to true Rule evaluated to false** [BSWM\\_UNDEFINED](#page-121-1) [BSWM\\_TRIGGER](#page-156-3) Execute "true" action list Execute "false" action list [BSWM\\_TRUE](#page-121-2) [BSWM\\_TRIGGER](#page-156-3) Do nothing Execute "false" action list

**Table 7.1: The BswM shall act according to what is stated in this table when a rule is evaluated for the first time after initialization. Note: The "true" and "false" action lists**

36 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

[BSWM\\_FALSE](#page-121-3) [BSWM\\_TRIGGER](#page-156-3) Execute "true" action list Do nothing [BSWM\\_UNDEFINED](#page-121-1) [BSWM\\_CONDITION](#page-156-4) Execute "true" action list Execute "false" action list [BSWM\\_TRUE](#page-121-2) [BSWM\\_CONDITION](#page-156-4) Execute "true" action list Execute "false" action list [BSWM\\_FALSE](#page-121-3) [BSWM\\_CONDITION](#page-156-4) Execute "true" action list Execute "false" action list

*[SRS\\_ModeMgm\\_09174,](#page-21-4) [SRS\\_ModeMgm\\_09182,](#page-22-4) [SRS\\_ModeMgm\\_09184\)](#page-22-5)*

eter is set to "true".c*[\(SRS\\_ModeMgm\\_09178\)](#page-21-1)*

[ableActions](#page-124-2).c*[\(SRS\\_ModeMgm\\_09229\)](#page-22-6)*

container.c*[\(SRS\\_ModeMgm\\_09178\)](#page-21-1)*

list execution after initialization.

**are optional for each rule.**

c*[\(SRS\\_ModeMgm\\_09180,](#page-22-0) [SRS\\_ModeMgm\\_09230\)](#page-22-3)*

<span id="page-35-5"></span>**[SWS\_BswM\_00066]** d

<span id="page-35-1"></span>**7.2.5 Behavior of Mode Control after Initialization**

<span id="page-35-0"></span>**7.2.4 Available Actions**

*[ModeMgm\\_09229\)](#page-22-6)*

Sometimes it is necessary to delay specific actions or wait for further mode controls.

A Timer consists always of a [BswMTimer](#page-120-3) as [BswMModeRequestSource](#page-101-1) and corresponding actions (see [BswMTimerControl](#page-153-2)) controlling this [BswMTimer](#page-120-3) i.e. the timer can only be controlled in the context of the action [BswMTimerControl](#page-153-2) -> [BswMMod](#page-101-1)[eRequestSource](#page-101-1)/[BswMTimer](#page-120-3). The value of the [BswMTimer](#page-120-3) (e.g. BSWM\_TIMER\_ STOPPED, BSWM\_TIMER\_STARTED, BSWM\_TIMER\_EXPIRED) can be evaluated by other rules configured in the BswM, in order to trigger action lists. There is no

<span id="page-36-1"></span>**[SWS\_BswM\_00261]** dEach [BswMTimer](#page-120-3) shall be stopped (BSWM\_TIMER\_

<span id="page-36-3"></span>**[SWS\_BswM\_00262]** dThe action [BswMTimerAction](#page-154-0) BSWM\_TIMER\_START shall reload the referenced [BswMTimer](#page-120-3) (via [BswMTimerRef](#page-154-1)) with the corresponding timer value (refer BswMTimerValue) and change the mode of the timer to BSWM\_TIMER\_

Note: The timer can only reload by the [BswMTimerAction](#page-154-0) action (no automatic reload

<span id="page-36-4"></span>**[SWS\_BswM\_00263]** dEach [BswMTimer](#page-120-3) in mode BSWM\_TIMER\_STARTED shall decrement the timer during the [BswM\\_MainFunction](#page-75-5) (by the cycle time of the

Note: The [BswMTimer](#page-120-3) resolution is a multiple of the [BswM\\_MainFunction](#page-75-5) cycle. Also, the accuracy of the [BswMTimer](#page-120-3) depends on the accuracy of the [BswM\\_Main-](#page-75-5)

<span id="page-36-5"></span>**[SWS\_BswM\_00264]** dIn case a [BswMTimer](#page-120-3) which is in mode BSWM\_TIMER\_ STARTED expires, its mode shall be changed to BSWM\_TIMER\_EXPIRED, and then the [BswMTimer](#page-120-3) mode shall be arbitrated in the same [BswM\\_MainFunction](#page-75-5) cycle.c

<span id="page-36-6"></span>**[SWS\_BswM\_00265]** dThe action [BswMTimerAction](#page-154-0) BSWM\_TIMER\_STOP shall stop the referenced [BswMTimer](#page-120-3) (via [BswMTimerRef](#page-154-1)) immediately and change its'

<span id="page-36-2"></span>**[SWS\_BswM\_00220]** dThe [BswMRequestProcessing](#page-98-1) (e.g. IMMEDIATE, DE-FERRED) configuration associated with a [BswMTimer](#page-120-3) shall be ignored by the BswM. The BswM shall treat the processing of a [BswMTimer](#page-120-3) always as DEFERRED; the [BswMTimer](#page-120-3) is arbitrated during the BswM main function.c*[\(SRS\\_ModeMgm\\_09180\)](#page-22-0)*

Note: A [BswMTimer](#page-120-3) in mode BSWM\_TIMER\_EXPIRED will not automatically be set to BSWM\_TIMER\_STOPPED by the BswM. An action will need to be configured by the user in order to transition the [BswMTimer](#page-120-3) from BSWM\_TIMER\_EXPIRED into another mode. If there is no action configured to transition the [BswMTimer](#page-120-3) out of

37 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

mode to BSWM\_TIMER\_STOPPED.c*[\(SRS\\_ModeMgm\\_09180\)](#page-22-0)*

<span id="page-36-0"></span>**7.3 Waiting Functionality**

For this reason a Timer handling was added to the BswM.

external interface to control or manipulate the timer.

STOPPED) during initialization.c*[\(SRS\\_BSW\\_00101\)](#page-20-2)*

[BswM\\_MainFunction](#page-75-5)).c*[\(SRS\\_ModeMgm\\_09180\)](#page-22-0)*

STARTED.c*[\(SRS\\_ModeMgm\\_09180\)](#page-22-0)*

possible).

[Function](#page-75-5).

*[\(SRS\\_ModeMgm\\_09180\)](#page-22-0)*

mode BSWM\_TIMER\_EXPIRED, then the [BswMTimer](#page-120-3) will continue to be arbitrated

For multiple BswM instances, each BswM instance will generate its own separate service component description based on its own config set. The integrator will need to

BswM is present in each partition with a partition specific configuration (separate instance of [BswMConfig](#page-90-1) per partition). The contained action lists are executed partition

Section 7.2 "Error Handling" of the document "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, the following section specifies particular errors arranged in

<span id="page-37-3"></span>**[SWS\_BswM\_00230] Definiton of development errors in module BswM** d

*Type of error Related error code Error value* A service was called prior to initialization BSWM\_E\_UNINIT 0x01 A null pointer was passed as an argument BSWM\_E\_NULL\_POINTER 0x02 A parameter was invalid (unspecific) BSWM\_E\_PARAM\_INVALID 0x03 A requesting user was out of range BSWM\_E\_REQ\_USER\_OUT\_OF\_RANGE 0x04 A requested mode was out of range BSWM\_E\_REQ\_MODE\_OUT\_OF\_RANGE 0x05 The provided configuration is inconsistent BSWM\_E\_PARAM\_CONFIG 0x06 A parameter pointer was invalid BSWM\_E\_PARAM\_POINTER 0x07 Invalid configuration set selection BSWM\_E\_INIT\_FAILED 0x08

38 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

as BSWM\_TIMER\_EXPIRED in the following BswM main function cycles.

allocate these separate service components to the corresponding partition.

<span id="page-37-0"></span>**7.4 Multi Partition Support**

<span id="page-37-1"></span>**7.5 Error classification**

the respective subsections below

<span id="page-37-2"></span>**7.5.1 Development Errors**

c*[\(SRS\\_BSW\\_00385\)](#page-20-3)*

locally.

BSW modules.

<span id="page-38-0"></span>**7.5.2 Runtime Errors**

c*[\(SRS\\_BSW\\_00452\)](#page-21-5)*

<span id="page-38-1"></span>**7.5.3 Transient Faults**

There are no transient faults.

<span id="page-38-2"></span>**7.5.4 Production Errors**

There are no production errors.

<span id="page-38-3"></span>**7.5.5 Extended Production Errors**

There are no extended production errors.

Types.

<span id="page-38-5"></span>**[SWS\_BswM\_00238] Definiton of runtime errors in module BswM** d

[ReportFailRuntimeErrorId](#page-158-1).c*[\(SRS\\_BSW\\_00452\)](#page-21-5)*

*Type of error Related error code Error value* An action returned E\_NOT\_OK BSWM\_E\_ACTION\_FAILED 0x80..0xFF (as

<span id="page-38-6"></span>**[SWS\_BswM\_00239]** dIf [BswMReportFailRuntimeErrorId](#page-158-1) is configured for a [BswMActionListItem](#page-157-2), then the BswM shall report a BSWM\_E\_ACTION\_FAILED Runtime Error to Det if the action returns E\_NOT\_OK. The ErrorId reported in the BSWM\_E\_ACTION\_FAILED Runtime Error is given by the value configured in [BswM-](#page-158-1)

Since the calling context of the action depends on the configuration (e.g. DEFERRED or IMMEDIATE), the ApiId reported in the BSWM\_E\_ACTION\_FAILED Runtime Error

The BSWM\_E\_ACTION\_FAILED Runtime Error represents a range of ErrorId values. The range of values is restricted to the values given in the table for Runtime Error

<span id="page-38-4"></span>**[SWS\_BswM\_00240]** dThe BswM shall reject configurations where a [BswMRe](#page-158-1)[portFailRuntimeErrorId](#page-158-1) does not lie within the range of values given for BSWM\_E\_ACTION\_FAILED in the Runtime Error Types table.c*[\(SRS\\_BSW\\_00167\)](#page-20-1)*

39 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

is not defined in this specification and may be implementation specific.

AUTOSAR CP R23-11

configured in BswMReportFail RuntimeErrorId)

This chapter specifies the AUTOSAR Interfaces and Ports that are provided by the Basic Software Mode Manager. Note that ports on both sides of the RTE are required: The SW-C description of the Basic Software Mode Manager services will define the ports below the RTE. Each AUTOSAR SW-C, which uses the services, must contain service ports in its own SW-C description. These ports are typed with the same interfaces and have to be connected to the ports of the Basic Software Mode Manager, so

SW-Cs request modes from the BSW Mode Manager. To that end, they provide a Sender Port that has a special Sender/Receiver Interface (Mode Request Interface) with one data element. The corresponding Receiver Port at the BSW Mode Manager is described in Chapter [7.6.1.](#page-41-0) The data element's type has the same values as the Mode Declarations in the Mode Declaration Group of the corresponding mode (since the ImplementationDataType of the data element is mapped to the ModeDeclaration

The same SW-C that requests a mode may also be a mode user because it may also need to know the arbitration result of the BSW Mode Manager. The SW-C has a Mode Switch Port, which is a R-Port with a Mode Switch Interface with one data element. This data element's type is then the Mode Declaration Group itself. In addition, other SW-Cs that do not request modes, but depend on them, have such a Mode Switch Port. See Chapter [7.6.3](#page-42-1) for a detailed description of the interface to mode users. Note that the BSW Mode Manager also needs a Mode Switch R-Port if it needs to know the

Mode Notifications are dispatched by the RTE when a Mode Manager switches the corresponding mode. To do that, the BSW Mode Manager has a Provided type Mode Switch Port that the SW-Cs can connect to. See Chapter [7.6.2](#page-42-0) for a detailed description

In the context of the requesting SW-C, a Mode Request Port (Sender/Receiver) is defined. The configuration of BSW Mode Manager references this port definition. Let us assume that the SW-C defines an Application Mode AppModeType, a corresponding AppModeRequestType and an AppModeTypeMap that maps the two types to each

40 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

that the RTE can generate the appropriate IDs and the required symbols.

current mode in addition to the requested one in its decisions.

{ APP\_MODE\_A, APP\_MODE\_B, APP\_MODE\_C }

ImplementationDataType AppModeRequestType {

ModeDeclarationGroup AppModeType {

initialMode = APP\_MODE\_A;

lowerLimit = 0; upperLimit = 2;

<span id="page-39-0"></span>**7.6 BswM Interfaces and Ports**

Group).

of Mode Switch Ports.

other:

};

};

ModeRequestTypeMap AppModeTypeMap {

implementationDataType = AppModeRequestType;

may connect to multiple BSW Mode Managers even on remote ECUs.

In the context of the SW-C, two Interfaces are defined: the AppModeRequestInterface of Sender/Receiver type where the SW-C is sender, and the AppModeInterface of Mode Switch type where the SW-C can have P-Ports and R-Ports depending

Figure [7.4](#page-40-0) shows how the ports of the application SW-Cs connect to the service ports of the BSW Mode Manager. The Application Mode Manager SW-C has a Mode Request Port and a Mode Switch R-port (named modeNotificationPort to distinguish it from the Mode Switch P-ports). The first port is to request changes in its application mode, the latter to receive notifications when the BswM has performed the mode change. The Mode Request Port of the Application Mode Manager (modeRequest Port0) connects to the corresponding Mode Request Port of the BSW Mode Manager. Since this is normal Sender/Receiver communication, the Application Mode Manager

<span id="page-40-0"></span>**Figure 7.4: Connections between Application Mode Manager, Application Parts and the**

In order to switch the application mode, the BSW Mode Manager has a Mode Switch

When the RTE performs the mode switch, it informs all connected entities (BSW Modules or SW-Cs) that are connected via Mode Switch R-Ports to the providing port. The following example presents the Application Mode Manager, the other mode-dependent Application Part and the BSW Mode Manager itself (Note that it's named modeNotificationPort\_{Name} but the port type is Mode Switch Port). All of these connec-

41 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

Port (modeSwitchPort\_{Name}) that is implemented by the local RTE.

modeGroup = AppModeType;

};

upon the usage:

**BSW Mode Manager**

tions are also local.

<span id="page-41-1"></span>**Figure 7.5: Connections between SW-C based Application Mode Manager, Application**

Figure [7.5](#page-41-1) shows that SW-C based Application Mode Managers (as used in AUTOSAR R3.1 and earlier) switch the application mode directly and do not request it from the BSW Mode Manager. Therefore, they directly connect a Mode Switch Port to the local RTE. This implies that the application mode needs to be local to that ECU and that no arbitration in the BSW Mode Manager is possible. Nevertheless, the BSW Mode Manager may use the current application mode as an input for its rules because it can have a Mode Switch R-Port (named modeNotificationPort0 in the figure) for this

Note: To configure the BswM, knowledge of what mode request ports and ECU resources are needed/available for a specific ECU is needed. Therefore, the SW-C de-

Note that the pseudocode presented in this chapter is not exact, but provides a hint of

The BSW Mode Manager must declare a Receiver Port with the interface defined in

To read the currently requested mode, the BSW Mode Manager implementation must

42 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

RequirePort AppModeRequestInterface modeRequestPort\_{ArbName}\_{ReqName};-

scription of the BswM can only be completed during ECU configuration time.

From now on, all following interface definitions are interpreted to be in:

ARPackage AUTOSAR\_BswM/BswModuleDescription

how the corresponding model elements need to be defined.

**Parts and the BSW Mode Manager**

application mode.

<span id="page-41-0"></span>**7.6.1 Mode Request Ports**

the context of the SW-C:

call:

Rte\_Read\_modeRequestPort\_{ArbName}\_{ReqName}\_requestedMode( &

As with Mode Requests, the BSW Mode Manager only references the mode switch interfaces defined in the context of the corresponding SW-C Description in its Provide Ports for mode switches. For the above example the declaration for a mode switch is:

The configuration parameter [BswMModeSwitchInterfaceRef](#page-160-1) references this Mode

To switch the currently active mode, the BSW Mode Manager implementation must

Rte\_Switch\_modeSwitchPort\_{ModConName}\_{SwitchName}\_currentMode

In addition to mode requests, the currently active modes can also be used as inputs to mode arbitration. For Application and Vehicle Modes, the BSW Mode Manager needs to register as a mode user. It then receives notifications about changed modes via a Mode Switch Port. For the above example the declaration for a mode notification is:

Note: In order to make it easier to distinguish between a RequirePort and ProvidePort of the ModeSwitchPort type, the RequirePorts are named mode notification port for the

To read the currently active mode, the BSW Mode Manager implementation must call

Rte\_Mode\_modeNotificationPort\_{ArbName}\_{ModeName}\_currentMode(

SchM\_Mode\_modeNotificationPort\_{ArbName}\_{ModeName}\_currentMode

In case the enhanced Rte\_Mode or SchM\_Mode is configured, the BSW Mode Man-

43 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

RequirePort AppModeInterface modeNotificationPort\_{Arb

ager implementation must call one of the following functions:

SchM\_Switch\_modeSwitchPort\_{ModConName}\_{SwitchName}\_current

ProvidePort AppModeInterface modeSwitchPort\_{ModConName}

insert one of the following calls into its actions list:

<span id="page-42-1"></span>**7.6.3 Notifications of Mode Switches**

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

<span id="page-42-0"></span>**7.6.2 Mode Switch Ports**

Rte\_Mode\_modeNotificationPort\_{ArbName}\_{ModeName}\_currentMode(

SchM\_Mode\_modeNotificationPort\_{ArbName}\_{ModeName}\_currentMode

The BSW Mode Manager is a Service Component that serves Mode Requests local to the ECU. The ServiceComponentType for the BSW Mode Manager declares all of the

The internal behavior depends on the parameter [BswMRequestProcessing](#page-98-1) for the corresponding Mode Request Port. For BSWM\_DEFERRED, the RTE must not perform any special actions, as the BSWM Mode Manager reads the request cyclically in its [BswM\\_MainFunction](#page-75-5). By contrast, for BSWM\_IMMEDIATE the RTE must trigger mode arbitration immediately. Therefore, the BSW Mode Manager needs to register a trigger function that triggers mode arbitration. For the above example, an immediate processing of the mode request would need the following declaration in the Internal

Note: To deal with Mode Requests that originate from other ECUs, another kind of service component is needed. On the VFB level it looks like one global Service Component, but actually it is instantiated as one Service Component that resides above the RTE for each ECU. To support that, the SW-C Template offers the ServiceProxy

44 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

&<variable>, &<previousmode>, &<nextmode> );

( &<variable>, &<previosmode>, &<nextmode> );

<span id="page-43-0"></span>**7.6.4 Component Type and Internal Behavior**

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

Besides the generic means for requesting and querying modes, the BswM provides a

**Figure 7.6**

Based on the input from SWC description and ECUC a configuration shall be generated

Input for the generation are the ports with RoleBasedDataAssignment of ServerServiceOffer, ServerEventSubscriptionStatus, ClientEventSubscription and Clien-

See chapter 13.6.5 Service Oriented Use Cases in [\[6\]](#page-14-8) for details on how to model

45 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

tEventSubscriptionStatus together with their RepresentedPortGroups.

Following steps, fulfilled by configuration tools are neccessary:

1. Analyze SWC descriptions to find the affected ports

standardized interface to control Service Discovery by Applicative SWCs.

PortGroups are contradicting and error handling needs to be initiated.

BswM configuration regarding Ethernet switch port group switching.

within this document since it is user specific.

<span id="page-44-1"></span>**7.8 Service Discovery Control**

as described in the following chapters.

neccessary ports and relations.

<span id="page-44-2"></span>**7.8.1 General**

<span id="page-44-0"></span>**7.7 Ethernet switch port group switching**

2. Analyze the ECUC to deduce the related entities in Service Discovery

BswM

SWCs

tails.

ery Module(s)

on the well-defined naming schema

<span id="page-45-0"></span>**7.8.2 Client Service/Event Subscription Request**

to subscribe and stop subscribe of dedicated events and methods.

3. Create Rules and ActionLists to implement the desired behavior provided by

4. Create the BswMModeRequestSources for the notifications from Service Discov-

6. Create the BswM side of the provided ModeSwitch ports for indications towards

7. Connect the ports between BswM Service SWC and Applications SWCs based

Naming patterns are used to facilitate the mapping of the ports between BswM and SWCs. They are designed in a way that a matching of (parts of the) names can be applied. By using the names of the SWCs ports where possible, a decoupling of the interface is achieved, keeping the SWCs agnostic from underlying communication de-

A software-component that implements the client functionality acts as a mode requester and exposes a PPortPrototype typed by a SenderReceiverInterface. By this means, the software-component can send mode requests towards the BswM in order

<span id="page-45-1"></span>**Figure 7.7: Chain of involved Entities building up an Event Subscription Request**

Figure [7.7](#page-45-1) shows the chain that builds up an event subscription request in case (Some-IP) Service Discovery is used. The elements in gray color are configured elements. The corresponding request port (SWC\_P1\_Req) can be deduced by evaluating the portgroup reference which references the application events (here Ev1). The relation

46 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

5. Create the BswM side of the required S/R ports serving as input for the rules

between application events to the corresponding SD Events (here Ev1 in Eventgroup

<span id="page-46-0"></span>**[SWS\_BswM\_00287]**{DRAFT} **Event Subscription Rule Creation** dFor each event( group) of a service instance affected by a request port according to TPS\_SWCT\_03504 *Software-component acts as a client and subscribe to events and methods* a [BswM-](#page-120-2)[Rule](#page-120-2) shall be created. The shortname of this Rule shall be the shortname of the targeted event(-group) of the service instance prefixed by ESR\_.c*[\(SRS\\_ModeMgm\\_-](#page-23-0)*

Note: SomeIP Service Discovery does only support event groups. Therefore, in case

<span id="page-46-1"></span>**[SWS\_BswM\_00288]**{DRAFT} **Service Request Rule Creation** dFor each service instance affected by a request port according to TPS\_SWCT\_03504 a [BswMRule](#page-120-2) shall be created. The shortname of this Rule shall be the shortname of the targeted service

Note: Service Request rule collects all request ports targetting one service instance.

<span id="page-46-2"></span>**[SWS\_BswM\_00289]**{DRAFT} **Client Subscription SenderReceiver Interface** dThe

Where {RuleName} is the name of the corresponding rule and {PortName} is the short-

Note: The same interface is used for both requesting events and requesting the client

<span id="page-46-3"></span>**[SWS\_BswM\_00290]**{DRAFT} **Client Subscription RPort** dFor each request port according to TPS\_SWCT\_03504 an RPortPrototype according to [\[SWS\\_BSWM\\_91007\]](#page-80-5)

<span id="page-46-4"></span>**[SWS\_BswM\_00291]**{DRAFT} **Input for Event Subscription Rule** dAll request Ports [\[SWS\\_BswM\\_00290\]](#page-46-3) belonging to the same event(-group) shall serve as input for the

<span id="page-46-5"></span>**[SWS\_BswM\_00292]**{DRAFT} **Input for Service Request Rule** dAll request Ports [\[SWS\\_BswM\\_00290\]](#page-46-3) belonging to the same service shall serve as input for the Service

Note: It can be deduced from EcuC which ports belong to the same requestable entity

<span id="page-46-6"></span>**[SWS\_BswM\_00293]**{DRAFT} **Content of Event Subscription rule** dThe Event Sub-

47 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

scription Rule as of [\[SWS\\_BswM\\_00287\]](#page-46-0) shall be created in the following way:

Event Subscription Rule as in [\[SWS\\_BswM\\_00287\]](#page-46-0).c*[\(SRS\\_ModeMgm\\_09280\)](#page-23-0)*

Request Rule as in [\[SWS\\_BswM\\_00288\]](#page-46-1).c*[\(SRS\\_ModeMgm\\_09280\)](#page-23-0)*

(e.g. eventgroup and/or client service in case of SomeIP-SD).

This way a Client Service will be requested if any event or method is requested.

SenderReceiverInterface shall look as as defined in [\[SWS\\_BSWM\\_91010\]](#page-83-3)

Note: The {PortName} is sufficient to match the corresponding request ports.

name of the corresponding SWC Port.c*[\(SRS\\_ModeMgm\\_09280\)](#page-23-0)*

1) is available by means of the Ecu Configuration.

SomeIP is used, this rule may cover more than one event.

instance prefixed by SRR\_.c*[\(SRS\\_ModeMgm\\_09280\)](#page-23-0)*

shall be created.c*[\(SRS\\_ModeMgm\\_09280\)](#page-23-0)*

BswMRuleInitState = FALSE.

*[09280\)](#page-23-0)*

service.

The rule shall evaluate to TRUE if at least one associated request port [\[SWS\\_BswM\\_00291\]](#page-46-4) evaluates to REQUEST\_SERVICE. If all request ports evaluate to RELEASE\_SERVICE the rule shall evaluate to FALSE.c*[\(SRS\\_ModeMgm\\_09280\)](#page-23-0)*

<span id="page-47-0"></span>**[SWS\_BswM\_00294]**{DRAFT} **Content of Client Service request rule** dThe Service

The rule shall evaluate to TRUE if at least one associated request port [\[SWS\\_BswM\\_00291\]](#page-46-4) evaluates to REQUEST\_SERVICE. If all request ports evaluate to RELEASE\_SERVICE the rule shall evaluate to FALSE.c*[\(SRS\\_ModeMgm\\_09280\)](#page-23-0)*

<span id="page-47-1"></span>**[SWS\_BswM\_00295]**{DRAFT} **Client Service Request TRUE ActionList** dAn Action List shall be created that requests the client service of the corresponding events/meth-

• In case (SomeIP-) Service Discovery is used SD\_CLIENT\_SERVICE\_REQUESTED shall be requested via

This Action List shall be the TRUE Action List of the rule as of [\[SWS\\_BswM\\_00294\]](#page-47-0).c

<span id="page-47-2"></span>**[SWS\_BswM\_00296]**{DRAFT} **Client Service Request FALSE ActionList** dAn Action List shall be created that releases the request of the client service containing the

• In case (SomeIP-) Service Discovery is used SD\_CLIENT\_SERVICE\_RELEASED shall be requested

This Action List shall be the FALSE Action List of the rule as of [\[SWS\\_BswM\\_00294\]](#page-47-0).c

<span id="page-47-3"></span>**[SWS\_BswM\_00297]**{DRAFT} **Order of ActionList Execution** dThe Event Subscription TRUE ActionLists [\[SWS\\_BswM\\_00298\]](#page-47-4) of a Client Service shall always be executed after the Client Service Request TRUE ActionList [\[SWS\\_BswM\\_00295\]](#page-47-1) of that

Note to [\[SWS\\_BswM\\_00297\]](#page-47-3): If an Eventgroup is requested before its Client Service is requested, Service Discovery will not request it. On the other hand releasing a Client

<span id="page-47-4"></span>**[SWS\_BswM\_00298]**{DRAFT} **Event Subscription TRUE ActionList** dAn Action List

48 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

• In case (SomeIP-) Service Discovery is used SD\_CONSUMED\_EVENTGROUP\_REQUESTED shall be requested via

shall be created that requests the subscription of the corresponding events.

Sd\_ConsumedEventGroupSetState() from the SD module.

Sd\_ClientServiceSetState() from the SD module.

Sd\_ClientServiceSetState() from the SD module.

Service implicitly leads to releasing all associated Eventgroups.

Request Rule as of [\[SWS\\_BswM\\_00288\]](#page-46-1) shall be created in the following way:

BswMRuleInitState = FALSE.

*[\(SRS\\_ModeMgm\\_09280\)](#page-23-0)*

corresponding events.

*[\(SRS\\_ModeMgm\\_09280\)](#page-23-0)*

Client Service.c*[\(SRS\\_ModeMgm\\_09280\)](#page-23-0)*

ods.

This Action List shall be the TRUE Action List of the rule as of [\[SWS\\_BswM\\_00293\]](#page-46-6).c

<span id="page-48-1"></span>**[SWS\_BswM\_00299]**{DRAFT} **Event Subscription FALSE ActionList** dAn Action List shall be created that requests the unsubscription of the corresponding events.

This Action List shall be the FALSE Action List of the rule as of [\[SWS\\_BswM\\_00293\]](#page-46-6).c

A software-component that acts as a client and is interested in the subscription status for the events and methods exposes an RPortPrototype typed by a ModeSwitch-Interface. By this means the software-component can be notified by the BswM whether

<span id="page-48-2"></span>**[SWS\_BswM\_00300]**{DRAFT} **Mode Switch Interface ClientServiceSubscription-State** dThe Mode Switch Interface shall look as defined in [\[SWS\\_BSWM\\_91016\]](#page-82-6),

Where {RuleName} shall be the of the corresponding rule [\[SWS\\_BswM\\_00301\]](#page-48-3) and {SwcName\_PortName} shall be the shortName of the SWC and PortName of the cor-

Note: The same Interface is used for both notifying event subscriptions and/or indicat-

<span id="page-48-3"></span>**[SWS\_BswM\_00301]**{DRAFT} **Service Availability Notification Rule creation** dFor each portgroup being referenced by any RPortPrototype according to TPS\_SWCT\_03505 *Software-component receives notification on client event and method subscription status changes* a [BswMRule](#page-120-2) shall be created. The shortname

<span id="page-48-4"></span>**[SWS\_BswM\_00302]**{DRAFT} **BswMModeRequestSource BswMSdConsumedEventGroup CurrentState** dFor each Consumed Eventgroup affected by a Service Availability Notification Rule [\[SWS\\_BswM\\_00301\]](#page-48-3) a BswMModeRequest-Source.BswMSdConsumedEventGroupCurrentState shall be created that serves as

<span id="page-48-5"></span>**[SWS\_BswM\_00303]**{DRAFT} **BswMModeRequestSource BswMSd-ClientServiceCurrentState** dFor each Client Service affected by a Service Availability Notification Rule [\[SWS\\_BswM\\_00301\]](#page-48-3) a BswMModeRequest-Source.BswMSdClientServiceCurrentState shall be created that serves as input for

49 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

The initial mode shall be RELEASE\_SERVICE.c*[\(SRS\\_ModeMgm\\_09280\)](#page-23-0)*

shall be SANR\_{shortName of the PortGroup}.c*[\(SRS\\_ModeMgm\\_09280\)](#page-23-0)*

input for that rule.c*[\(SRS\\_ModeMgm\\_09280\)](#page-23-0)*

that rule.c*[\(SRS\\_ModeMgm\\_09280\)](#page-23-0)*

ing availability of the client service, depending on whether events are affected.

Sd\_ConsumedEventGroupSetState() from the SD module.

<span id="page-48-0"></span>**7.8.3 Client Service/Event Subscription state notification**

• In case (SomeIP-) Service Discovery is used SD\_CONSUMED\_EVENTGROUP\_RELEASED shall be requested

*[\(SRS\\_ModeMgm\\_09280\)](#page-23-0)*

*[\(SRS\\_ModeMgm\\_09280\)](#page-23-0)*

a subscription is in place.

responding SWC Port.

<span id="page-49-1"></span>**[SWS\_BswM\_00304]**{DRAFT} **Client Event Subscription notification rule** dFor each portgroup being referenced by any RPortPrototype according to

The rule shall evaluate to TRUE if all associated mode request sources [\[SWS\\_BswM\\_00303\]](#page-48-5) evaluate to SD\_CLIENT\_SERVICE\_AVAILABLE and all associated mode request sources [\[SWS\\_BswM\\_00302\]](#page-48-4) evaluate to SD\_CONSUMED\_EVENTGROUP\_AVAILABLE. Otherwise the rule shall evalu-

Note: Highest wins, only if all Events and all Services associated to a port group are

<span id="page-49-2"></span>**[SWS\_BswM\_00305]**{DRAFT} **Client Subscription Notification PPort** dFor each portgroup being referenced by any RPortPrototype according to TPS\_SWCT\_03505 a PPortPrototype according to [\[SWS\\_BSWM\\_91015\]](#page-81-5) shall be created.c*[\(SRS\\_-](#page-23-0)*

<span id="page-49-3"></span>**[SWS\_BswM\_00306]**{DRAFT} **Client Service availability TRUE action list** dAn Action List shall be created that performs the notification of the corresponding SWCs by setting the current mode of Client Subscription Notification PPort [\[SWS\\_BswM\\_00305\]](#page-49-2) to REQUEST\_SERVICE. This Action List shall be the TRUE Action List of the rule as

<span id="page-49-4"></span>**[SWS\_BswM\_00307]**{DRAFT} **Client Service availability FALSE action list** dAn Action List shall be created that performs the notification of the corresponding SWCs by setting the current mode of Client Subscription Notification PPort [\[SWS\\_BswM\\_00305\]](#page-49-2)

This Action List shall be the FALSE Action List of the rule as of [\[SWS\\_BswM\\_00304\]](#page-49-1).c

Note: In a typical scenario 1 event in 1 client service (or only client service in case of a method) will be affected. However, since it is possible to group an arbitrary number of events, methods and even different service (instances) [\[SWS\\_BswM\\_00304\]](#page-49-1) leads to

A software-component that implements the server functionality acts as a mode requester and exposes a PPortPrototype typed by a SenderReceiverInterface. By this means, the software-component can send mode requests towards the BswM in order to offer and stop offer that service instance. On the side of the BswM, a RPortPrototype typed by the same SenderReceiver-Interface is used to requests for mode switches.

Unlike the client use cases, the server service offer is only allowed by one port, that

50 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

means that per instance of a service only one single port is supported.

TPS\_SWCT\_03505 one [BswMRule](#page-120-2) shall be created in the following way:

BswMRuleInitState = FALSE.

*[ModeMgm\\_09280\)](#page-23-0)*

to RELEASE\_SERVICE.

*[\(SRS\\_ModeMgm\\_09280\)](#page-23-0)*

<span id="page-49-0"></span>**7.8.4 Server Service Offer Request**

ate to FALSE.c*[\(SRS\\_ModeMgm\\_09280\)](#page-23-0)*

available, the availability of that portgroup is given.

of [\[SWS\\_BswM\\_00304\]](#page-49-1).c*[\(SRS\\_ModeMgm\\_09280\)](#page-23-0)*

an indication only if all of them are available and subscribed.

<span id="page-50-7"></span>**[SWS\_BswM\_CONSTR\_00007]**{DRAFT} **Unique port for offering a service instance** dPer instance of a service only one port according to TPS\_SWCT\_03502 is

<span id="page-50-0"></span>**[SWS\_BswM\_00308]**{DRAFT} **Sender Receiver Interface ServerServiceRequest**

Where {RuleName} is the name of the corresponding rule and {PortName} is the shortname of the corresponding SWC Port of the Server SWC.c*[\(SRS\\_ModeMgm\\_09280\)](#page-23-0)*

<span id="page-50-1"></span>**[SWS\_BswM\_00309]**{DRAFT} **Service Offer Rule Creation** dFor each service instance affected by a request port according to TPS\_SWCT\_03502 a [BswMRule](#page-120-2) shall be created. The shortname of this Rule shall be the shortname of the targeted service

<span id="page-50-2"></span>**[SWS\_BswM\_00310]**{DRAFT} **Service Offer Port Creation** dFor each request port according to TPS\_SWCT\_03502 an RPortPrototype according to

<span id="page-50-3"></span>**[SWS\_BswM\_00311]**{DRAFT} **Service Offer Rule Input** dThe request Port [\[SWS\\_BswM\\_00301\]](#page-48-3) belonging to the same service instance shall serve as input for

Note: Due to [\[SWS\\_BswM\\_CONSTR\\_00007\]](#page-50-7) only one request port per rule will be

Note: It can be deduced from EcuC which port belong to the same service instance.

<span id="page-50-4"></span>**[SWS\_BswM\_00312]**{DRAFT} **Service Offer rule** dThe Service Offer Rule as of

The rule shall evaluate to TRUE if all associated request ports [\[SWS\\_BswM\\_00311\]](#page-50-3) evaluate to OFFER\_SERVICE. If at least one request port evaluate to STOPOF-

<span id="page-50-5"></span>**[SWS\_BswM\_00313]**{DRAFT} **Service Offer TRUE ActionList** dAn Action List shall

This Action List shall be the TRUE Action List of the rule as of [\[SWS\\_BswM\\_00312\]](#page-50-4).c

<span id="page-50-6"></span>**[SWS\_BswM\_00314]**{DRAFT} **Service Offer FALSE ActionList** dAn Action List shall

51 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

be created that requests the stop offer of the corresponding service instance.

• In case (SomeIP-) Service Discovery is used SD\_SERVER\_SERVICE\_AVAILABLE shall be requested via

be created that requests the service offer of the corresponding service instance.

FER\_SERVICE the rule shall evaluate to FALSE.c*[\(SRS\\_ModeMgm\\_09280\)](#page-23-0)*

dThe SenderReceiverInterface shall look as defined in [\[SWS\\_BSWM\\_91009\]](#page-84-5)

Note: The {PortName} is sufficient to match the corresponding request ports.

[\[SWS\\_BSWM\\_91009\]](#page-84-5) shall be created.c*[\(SRS\\_ModeMgm\\_09280\)](#page-23-0)*

the rule as in [\[SWS\\_BswM\\_00309\]](#page-50-1).c*[\(SRS\\_ModeMgm\\_09280\)](#page-23-0)*

[\[SWS\\_BswM\\_00309\]](#page-50-1) shall be created in the following way:

Sd\_ServerServiceSetState() from the SD module.

allowed.c*[\(SRS\\_ModeMgm\\_09280\)](#page-23-0)*

prefixed by SOR\_.c*[\(SRS\\_ModeMgm\\_09280\)](#page-23-0)*

created.

BswMRuleInitState = FALSE.

*[\(SRS\\_ModeMgm\\_09280\)](#page-23-0)*

• In case (SomeIP-) Service Discovery is used SD\_SERVER\_SERVICE\_DOWN

This Action List shall be the FALSE Action List of the rule as of [\[SWS\\_BswM\\_00312\]](#page-50-4).c

A server instance sending events or field notifications might not need to produce and

In order to notify the server instance whether there is at least one subscriber interested in the server's events a ModeSwitchInterface is available to receive the subscription

A software-component that acts as a server and is interested in the subscription status for the service instance events exposes an RPortPrototype typed by a ModeSwitch-Interface. By this means, the software-component can be notified by the BswM on

<span id="page-51-1"></span>**[SWS\_BswM\_00315]**{DRAFT} **MSIF ServerServiceSubscriptionState** dThe Mode

Where {RuleName} shall be the of the corresponding rule [\[SWS\\_BswM\\_00316\]](#page-51-2) and {SwcName\_PortName} shall be the shortName of the SWC and PortName of the cor-

<span id="page-51-2"></span>**[SWS\_BswM\_00316]**{DRAFT} **Server Event Subscription Notification Rule creation** dFor each portgroup being referenced by any RPortPrototype according to TPS\_SWCT\_03503 *Software-component receives notification on server event subscription status changes* a [BswMRule](#page-120-2) shall be created. The shortname shall be

<span id="page-51-3"></span>**[SWS\_BswM\_00317]**{DRAFT} **Server Subscription Notification PPort** dFor each notification port according to TPS\_SWCT\_03503 an PPortPrototype according to

<span id="page-51-4"></span>**[SWS\_BswM\_00318]**{DRAFT} **BswMModeRequestSource BswMSdEventHandlerCurrentState** dFor each Event(-group) affected by a Server Event Subscription Notification Rule [\[SWS\\_BswM\\_00316\]](#page-51-2) a BswMModeRequest-Source.BswMSdEventHandlerCurrentState shall be created that serves as input

<span id="page-51-5"></span>**[SWS\_BswM\_00319]**{DRAFT} **Client Service availability notification rule content** dIf at least one BswMModeRequestSource [\[SWS\\_BswM\\_00318\]](#page-51-4) belonging to a Server Event Subscription Notification Rule [\[SWS\\_BswM\\_00316\]](#page-51-2) indicate SD\_EVENT\_HANDLER\_REQUESTED the corresponding ModeSwitchInterface

52 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

The initial mode shall be RELEASE\_SERVICE.c*[\(SRS\\_ModeMgm\\_09280\)](#page-23-0)*

SESNR\_{shortName of the PortGroup}.c*[\(SRS\\_ModeMgm\\_09280\)](#page-23-0)*

[\[SWS\\_BSWM\\_91012\]](#page-81-4) shall be created.c*[\(SRS\\_ModeMgm\\_09280\)](#page-23-0)*

for that rule.c*[\(SRS\\_ModeMgm\\_09280\)](#page-23-0)*

send those events if there are no subscriptions for that server instance events.

shall be requested Sd\_ServerServiceSetState() from the SD module.

<span id="page-51-0"></span>**7.8.5 Server Service/Event Subscription State Notification**

Switch Interface shall look as defined in [\[SWS\\_BSWM\\_91013\]](#page-83-4)

*[\(SRS\\_ModeMgm\\_09280\)](#page-23-0)*

notifications.

subscription changes.

responding SWC Port.

[\[SWS\\_BswM\\_00317\]](#page-51-3) shall have the current mode REQUEST\_SERVICE. Otherwise it

The definition of the actual type of the interfaces and especially the given naming convention facilitate the connection of ports. That means that a tooling can analyze them and automatically connect the ports based on their name. The neccessary attributes for doing so are provided at design time of the SWC-Description via ServiceDepen-

• SenderReceiverInterfaces having RoleBasedDataAssignment set to Clien-

• ModeSwitchInterfaces having RoleBasedDataAssignment set to ClientEventSub-

• SenderReceiverInterfaces having RoleBasedDataAssignment set to ServerSer-

• ModeSwitchInterfaces having RoleBasedDataAssignment set to ClientEventSub-

53 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

shall have the current mode RELEASE\_SERVICE.c*[\(SRS\\_ModeMgm\\_09280\)](#page-23-0)*

<span id="page-52-0"></span>**7.8.6 Connecting ports at configuration time**

This is true for ports with the following properties:

tEventSubscription

scriptionStatus

scriptionStatus

viceOffer

dency's.

<span id="page-53-3"></span>**[SWS\_BswM\_00237]** dThe BSW Mode Manager shall use only the imported types

<span id="page-53-2"></span>**[SWS\_BswM\_00001] Definition of imported datatypes of module BswM** d

ComM.h ComM\_InitStatusType ComM.h ComM\_PncModeType Rte\_ComM\_Type.h ComM\_InhibitionStatusType

Rte\_ComM\_Type.h ComM\_ModeType

ComStack\_Types.h PduIdType

Dcm Dcm.h Dcm\_CommunicationModeType

EthIf EthIf.h EthIf\_SwitchPortGroupIdxType EthSM EthSM.h EthSM\_NetworkModeStateType

EthTrcv Eth\_GeneralTypes.h EthTrcv\_LinkStateType FrSM FrSM.h FrSM\_BswM\_StateType IdsM IdsM\_Filters\_Types.h IdsM\_Filters\_BlockStateType J1939Dcm J1939Dcm.h J1939Dcm\_StateType J1939Rm J1939Rm.h J1939Rm\_StateType LinIf LinIf.h LinIf\_SchHandleType

LinSM LinSM.h LinSM\_ModeType McOs Os.h CoreIdType Nm NmStack\_types.h Nm\_StateType

Os Os.h IdleModeType

Eth Eth\_GeneralTypes.h Eth\_ModeType

Rte\_ComM\_Type.h ComM\_UserHandleType ComStack\_Types.h NetworkHandleType ComStack\_Types.h PNCHandleType

EcuM.h EcuM\_RunStatusType EcuM.h EcuM\_StateType

Rte\_EcuM\_Type.h EcuM\_UserType

LinIf.h LinTp\_Mode

NvM.h NvM\_MultiBlockRequestType

5

54 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

Rte\_NvM\_Type.h NvM\_RequestResultType

Rte\_NvM\_Type.h NvM\_BlockIdType

Os.h StatusType Sd Sd.h Sd\_ClientServiceCurrentStateType

EcuM.h EcuM\_WakeupSourceType EcuM.h EcuM\_WakeupStatusType

which are listed in SWS\_BswM\_00001.c*[\(SRS\\_BSW\\_00301\)](#page-20-4)*

CanSM CanSM.h CanSM\_BswMCurrentStateType

Com Com.h Com\_IpduGroupIdType

*Module Header File Imported Type*

<span id="page-53-0"></span>**8 API specification**

<span id="page-53-1"></span>**8.1 Imported types**

ComM

EcuM

NvM

ComStack\_Types

4

Sd.h Sd\_EventHandlerCurrentStateType

<span id="page-54-2"></span>**[SWS\_BswM\_00041]** dThe following Data Types shall be used for the functions de-

*Description* This structure contains all post-build configurable parameters of the BSW Mode Manager. A

<span id="page-54-3"></span>**[SWS\_BswM\_00042]** dThe structure [BswM\\_ConfigType](#page-54-5) shall contain all post-build configurable parameters of the BSW Mode Manager. The exact content of this struc-

55 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

ture depends on the selected configuration variantc*[\(SRS\\_BSW\\_00404\)](#page-20-6)*

*Comment* The contents of this structure depends on the configuration variant.

pointer to this structure is passed to the BSW Mode Manager initialization function for

Sd.h Sd\_ServiceGroupIdType

SoAd.h SoAd\_SoConModeType

Std\_Types.h Std\_VersionInfoType

<span id="page-54-4"></span>**[SWS\_BswM\_00213] Definition of datatype BswM\_ConfigType** d

*Type* –

Sd.h Sd\_ConsumedEventGroupCurrentStateType

*Module Header File Imported Type*

SoAd SoAd.h SoAd\_SoConIdType

Std Std\_Types.h Std\_ReturnType

fined in this specification.c*[\(SRS\\_BSW\\_00305\)](#page-20-5)*

c*[\(SRS\\_BSW\\_00301\)](#page-20-4)*

<span id="page-54-0"></span>**8.2 Type definitions**

<span id="page-54-1"></span>**8.2.1 BswM\_ConfigType**

*Kind* Structure

*Available via* BswM.h

*Elements*

*Name* BswM\_ConfigType

<span id="page-54-5"></span>-

c*[\(SRS\\_BSW\\_00404,](#page-20-6) [SRS\\_BSW\\_00441\)](#page-21-6)*

configuration.

<span id="page-55-0"></span>**8.2.2 BswM\_ModeType**

*Kind* Type *Derived from* uint16

*Available via* BswM.h

<span id="page-55-1"></span>**8.2.3 BswM\_UserType**

*Kind* Type *Derived from* uint16

*Available via* BswM.h

*Service ID [hex]* 0x1e

*Available via* BswM.h

c*[\(SRS\\_ModeMgm\\_09228\)](#page-22-1)*

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

<span id="page-55-7"></span>*Name* BswM\_UserType

<span id="page-55-2"></span>**8.3 Function definitions**

<span id="page-55-3"></span>**8.3.1 BswM\_BswMPartitionRestarted**

*Service Name* BswM\_BswMPartitionRestarted

*Syntax* void BswM\_BswMPartitionRestarted ( void )

<span id="page-55-8"></span>*Name* BswM\_ModeType

<span id="page-55-4"></span>**[SWS\_BswM\_00214] Definition of datatype BswM\_ModeType** d

*Range* 0-65535 – – *Description* This type identifies the modes that can be requested by BswM Users.

<span id="page-55-5"></span>**[SWS\_BswM\_00216] Definition of datatype BswM\_UserType** d

*Range* 0-65535 – –

*Description* This type identifies a BswM User that makes mode requests to the BswM.

<span id="page-55-6"></span>**[SWS\_BswM\_00193] Definition of API function BswM\_BswMPartitionRestarted** d

*Description* Function called by Restart Task if the partition containing the BswM has been restarted.

56 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

c*[\(SRS\\_ModeMgm\\_09228,](#page-22-1) [SRS\\_BSW\\_00441\)](#page-21-6)*

c*[\(SRS\\_ModeMgm\\_09228,](#page-22-1) [SRS\\_BSW\\_00441\)](#page-21-6)*

<span id="page-56-0"></span>**8.3.2 BswM\_CanSM\_CurrentState**

*Service Name* BswM\_CanSM\_CurrentState

)

*Service ID [hex]* 0x05

*Parameters (inout)* None *Parameters (out)* None *Return value* None

c*[\(SRS\\_ModeMgm\\_09228\)](#page-22-1)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* BswM\_CanSM.h

code BSWM\_E\_UNINIT.c*[\(SRS\\_BSW\\_00406\)](#page-21-7)*

<span id="page-56-1"></span>**8.3.3 BswM\_ComM\_CurrentMode**

*Service Name* BswM\_ComM\_CurrentMode

)

*Service ID [hex]* 0x0e

*Parameters (inout)* None

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* void BswM\_ComM\_CurrentMode (

*Syntax* void BswM\_CanSM\_CurrentState (

*Description* Function called by CanSM to indicate its current state.

<span id="page-56-5"></span>**[SWS\_BswM\_00049] Definition of API function BswM\_CanSM\_CurrentState** d

CanSM\_BswMCurrentStateType CurrentState

*Parameters (in)* Network The CAN channel that the indicated state corresponds to.

CurrentState The current state of the CAN channel.

<span id="page-56-3"></span>**[SWS\_BswM\_00080]** dIf the [BswMDevErrorDetect](#page-162-0) switch is enabled, the routine shall check if the BSW Mode Manager is initialized. In case of an error, the BswM shall ignore the state indication and report the error to the Default Error Tracer with the error

<span id="page-56-2"></span>**[SWS\_BswM\_00095]** dIf the [BswMDevErrorDetect](#page-162-0) switch is enabled, the parameter CurrentState shall be checked for being in the allowed range. In case of an error, the BswM shall ignore the state indication and report the error to the Default Error Tracer

with the value BSWM\_E\_REQ\_MODE\_OUT\_OF\_RANGE.c*[\(SRS\\_BSW\\_00323\)](#page-20-7)*

<span id="page-56-4"></span>**[SWS\_BswM\_00047] Definition of API function BswM\_ComM\_CurrentMode** d

Network The ComM communication channel that the indicated state

RequestedMode The current state of the ComM communication channel

corresponds to.

5

57 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

NetworkHandleType Network, ComM\_ModeType RequestedMode

NetworkHandleType Network,

4

*Description* Function called by ComM to indicate the current communication mode of a ComM channel.

<span id="page-57-3"></span>**[SWS\_BswM\_00078]** dIf the [BswMDevErrorDetect](#page-162-0) switch is enabled, the routine shall check if the BSW Mode Manager is initialized. In case of an error, the BswM shall ignore the mode request and report the error to the Default Error Tracer with the error

<span id="page-57-1"></span>**[SWS\_BswM\_00091]** dIf the [BswMDevErrorDetect](#page-162-0) switch is enabled, the parameter RequestedMode shall be checked for being in the allowed range. In case of an error, the BswM shall ignore the mode request and report the error to the Default Error Tracer

<span id="page-57-5"></span>**[SWS\_BswM\_00148] Definition of API function BswM\_ComM\_CurrentPNCMode**

*Parameters (in)* PNC The handle of the PNC for which the current state is reported. CurrentPncMode The current mode of the PNC.

<span id="page-57-4"></span>**[SWS\_BswM\_00149]** dIf the [BswMDevErrorDetect](#page-162-0) switch is enabled, the routine shall check if the BSW Mode Manager is initialized. In case of an error, the BswM shall ignore the mode request and report the error to the Default Error Tracer with the error

<span id="page-57-2"></span>**[SWS\_BswM\_00150]** dIf the [BswMDevErrorDetect](#page-162-0) switch is enabled, the parameter CurrentPncMode shall be checked for being in the allowed range. In case of an error,

58 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

with the value BSWM\_E\_REQ\_MODE\_OUT\_OF\_RANGE.c*[\(SRS\\_BSW\\_00323\)](#page-20-7)*

*Parameters (out)* None *Return value* None

c*[\(SRS\\_ModeMgm\\_09228\)](#page-22-1)*

d

*Available via* BswM\_ComM.h

code BSWM\_E\_UNINIT.c*[\(SRS\\_BSW\\_00406\)](#page-21-7)*

<span id="page-57-0"></span>**8.3.4 BswM\_ComM\_CurrentPNCMode**

*Service Name* BswM\_ComM\_CurrentPNCMode

)

*Service ID [hex]* 0x15

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* BswM\_ComM.h

*Syntax* void BswM\_ComM\_CurrentPNCMode (

c*[\(SRS\\_ModeMgm\\_09228,](#page-22-1) [SRS\\_ModeMgm\\_09240\)](#page-22-7)*

code BSWM\_E\_UNINIT.c*[\(SRS\\_BSW\\_00406\)](#page-21-7)*

PNCHandleType PNC,

ComM\_PncModeType CurrentPncMode

*Description* Function is called by ComM to indicate the current mode of the PNC.

the BswM shall ignore the mode request and report the error to the Default Error Tracer

with the value BSWM\_E\_REQ\_MODE\_OUT\_OF\_RANGE.c*[\(SRS\\_BSW\\_00323\)](#page-20-7)*

<span id="page-58-4"></span>**[SWS\_BswM\_00217] Definition of API function BswM\_ComM\_InitiateReset** d

<span id="page-58-3"></span>**[SWS\_BswM\_00158] Definition of API function BswM\_Dcm\_ApplicationUpdated**

*Description* This function is called by the DCM in order to report an updated application.

<span id="page-58-2"></span>**[SWS\_BswM\_00159]** dIf the [BswMDevErrorDetect](#page-162-0) switch is enabled, the routine shall check if the BSW Mode Manager is initialized. In case of an error, the BswM shall ignore the mode request and report the error to the Default Error Tracer with the error

59 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

<span id="page-58-0"></span>**8.3.5 BswM\_ComM\_InitiateReset**

*Service ID [hex]* 0x22

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

c*[\(SRS\\_ModeMgm\\_09228\)](#page-22-1)*

*Service ID [hex]* 0x14

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* BswM\_Dcm.h

c*[\(SRS\\_ModeMgm\\_09228\)](#page-22-1)*

d

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* BswM\_ComM.h

<span id="page-58-1"></span>**8.3.6 BswM\_Dcm\_ApplicationUpdated**

*Service Name* BswM\_Dcm\_ApplicationUpdated

code BSWM\_E\_UNINIT.c*[\(SRS\\_BSW\\_00406\)](#page-21-7)*

*Syntax* void BswM\_Dcm\_ApplicationUpdated ( void )

<span id="page-58-5"></span>*Service Name* BswM\_ComM\_InitiateReset

*Syntax* void BswM\_ComM\_InitiateReset ( void )

*Description* Function is called by ComM to signal a shutdown.

<span id="page-59-0"></span>**8.3.7 BswM\_Dcm\_CommunicationMode\_CurrentState**

*Service Name* BswM\_Dcm\_CommunicationMode\_CurrentState

)

mode.

code BSWM\_E\_UNINIT.c*[\(SRS\\_BSW\\_00406\)](#page-21-7)*

in the configured action list which is linked to this function.

*Syntax* void BswM\_Dcm\_CommunicationMode\_CurrentState ( NetworkHandleType Network,

[ChannelRef](#page-105-3) correlates to the argument Network of this function.

**Mode\_CurrentState** d

*Service ID [hex]* 0x06

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* BswM\_Dcm.h

c*[\(SRS\\_ModeMgm\\_09228\)](#page-22-1)*

<span id="page-59-3"></span>**[SWS\_BswM\_00048] Definition of API function BswM\_Dcm\_Communication**

Dcm\_CommunicationModeType RequestedMode

*Description* Function called by DCM to inform the BswM about the current state of the communication

The behavior of this function shall be configured using the configuration container [BswMDcmComModeRequest](#page-105-2), wherein the configuration parameter [BswMDcmComM-](#page-105-3)

<span id="page-59-2"></span>**[SWS\_BswM\_00079]** dIf the [BswMDevErrorDetect](#page-162-0) switch is enabled, the routine shall check if the BSW Mode Manager is initialized. In case of an error, the BswM shall ignore the mode request and report the error to the Default Error Tracer with the error

<span id="page-59-1"></span>**[SWS\_BswM\_00093]** dIf the [BswMDevErrorDetect](#page-162-0) switch is enabled, the parameter RequestedMode shall be checked for being in the allowed range. In case of an error, the BswM shall ignore the mode request and report the error to the Default Error Tracer

CDD Implementation Hint: All AUTOSAR BSW modules that may trigger transmission of PDUs provide an API to enable/disable it. To e.g. disable the whole communication in a corresponding diagnostic request, it makes sense if CDD modules (which use communication protocols) provides such an API as well. These functions may be called

60 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

with the value BSWM\_E\_REQ\_MODE\_OUT\_OF\_RANGE.c*[\(SRS\\_BSW\\_00323\)](#page-20-7)*

Network The communication channel that the diagnostic mode corresponds to.

RequestedMode The requested diagnostic communication mode.

<span id="page-60-0"></span>**8.3.8 BswM\_Deinit**

*Service Name* BswM\_Deinit

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x04

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* BswM.h

called.c*[\(SRS\\_BSW\\_00336\)](#page-20-8)*

*Service ID [hex]* 0x28

*Parameters (inout)* None *Parameters (out)* None *Return value* None

c*[\(SRS\\_ModeMgm\\_09228\)](#page-22-1)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* BswM\_EcuM.h

<span id="page-60-1"></span>**8.3.9 BswM\_EcuM\_CurrentState**

*Service Name* BswM\_EcuM\_CurrentState

)

code BSWM\_E\_UNINIT.c*[\(SRS\\_BSW\\_00406\)](#page-21-7)*

*Syntax* void BswM\_EcuM\_CurrentState (

c*[\(SRS\\_BSW\\_00336\)](#page-20-8)*

*Syntax* void BswM\_Deinit (

<span id="page-60-6"></span>void )

*Description* Deinitializes the BSW Mode Manager.

<span id="page-60-2"></span>**[SWS\_BswM\_00119] Definition of API function BswM\_Deinit** d

<span id="page-60-3"></span>**[SWS\_BswM\_00120]** dAfter a call of [BswM\\_Deinit](#page-60-6) no mode processing shall be performed by BswM even if any mode requests are made or the BswM main function is

<span id="page-60-5"></span>**[SWS\_BswM\_91003] Definition of API function BswM\_EcuM\_CurrentState** d

<span id="page-60-4"></span>**[SWS\_BswM\_00084]** dIf the [BswMDevErrorDetect](#page-162-0) switch is enabled, the routine shall check if the BSW Mode Manager is initialized. In case of an error, the BswM shall ignore the mode request and report the error to the Default Error Tracer with the error

61 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

EcuM\_StateType CurrentState

*Parameters (in)* CurrentState The requested ECU Operation Mode

*Description* Function called EcuM to indicate the current ECU Operation Mode.

<span id="page-61-2"></span>**[SWS\_BswM\_00103]** dIf the [BswMDevErrorDetect](#page-162-0) switch is enabled, the parameter CurrentState shall be checked for being in the allowed range. In case of an error, the BswM shall ignore the mode request and report the error to the Default Error Tracer

with the value BSWM\_E\_REQ\_MODE\_OUT\_OF\_RANGE.c*[\(SRS\\_BSW\\_00323\)](#page-20-7)*

<span id="page-61-6"></span>**[SWS\_BswM\_00131] Definition of API function BswM\_EcuM\_CurrentWakeup** d

state The new state of the wakeup source(s)

<span id="page-61-4"></span>**[SWS\_BswM\_00132]** dIf the [BswMDevErrorDetect](#page-162-0) switch is enabled, the routine shall check if the BSW Mode Manager is initialized. In case of an error, the BswM shall ignore the mode request and report the error to the Default Error Tracer with the error

<span id="page-61-3"></span>**[SWS\_BswM\_00133]** dIf the [BswMDevErrorDetect](#page-162-0) switch is enabled, the parameter state shall be checked for being in the allowed range. In case of an error, the BswM shall ignore the mode request and report the error to the Default Error Tracer with the

<span id="page-61-5"></span>**[SWS\_BswM\_91004] Definition of API function BswM\_EcuM\_RequestedState** d

5

62 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

EcuM\_WakeupSourceType source, EcuM\_WakeupStatusType state

*Parameters (in)* source Wakeup source(s) that changed state.

*Description* Function called by EcuM to indicate the current state of a wakeup source.

value BSWM\_E\_REQ\_MODE\_OUT\_OF\_RANGE.c*[\(SRS\\_BSW\\_00323\)](#page-20-7)*

<span id="page-61-0"></span>**8.3.10 BswM\_EcuM\_CurrentWakeup**

*Service Name* BswM\_EcuM\_CurrentWakeup

)

code BSWM\_E\_UNINIT.c*[\(SRS\\_BSW\\_00406\)](#page-21-7)*

<span id="page-61-1"></span>**8.3.11 BswM\_EcuM\_RequestedState**

*Service Name* BswM\_EcuM\_RequestedState

)

*Syntax* void BswM\_EcuM\_RequestedState (

EcuM\_StateType State,

EcuM\_RunStatusType CurrentState

*Service ID [hex]* 0x10

*Parameters (inout)* None *Parameters (out)* None *Return value* None

c*[\(SRS\\_ModeMgm\\_09228\)](#page-22-1)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* BswM\_EcuM.h

*Syntax* void BswM\_EcuM\_CurrentWakeup (

4

CurrentState Result of the Run Request Protocol

<span id="page-62-3"></span>**[SWS\_BswM\_00227]** dIf the [BswMDevErrorDetect](#page-162-0) switch is enabled, the routine shall check if the BSW Mode Manager is initialized. In case of an error, the BswM shall ignore the mode request and report the error to the Default Error Tracer with the error

<span id="page-62-1"></span>**[SWS\_BswM\_00228]** dIf the [BswMDevErrorDetect](#page-162-0) switch is enabled, the parameter State shall be checked for being in the allowed range. In case of an error, the BswM shall ignore the mode request and report the error to the Default Error Tracer with the

<span id="page-62-2"></span>**[SWS\_BswM\_00229]** dIf the [BswMDevErrorDetect](#page-162-0) switch is enabled, the parameter CurrentStatus shall be checked for being in the allowed range. In case of an error, the BswM shall ignore the mode request and report the error to the Default Error Tracer

<span id="page-62-4"></span>**[SWS\_BswM\_91001] Definition of API function BswM\_EthIf\_PortGroupLinkState**

<span id="page-62-5"></span>EthIf\_SwitchPortGroupIdxType PortGroupIdx, EthTrcv\_LinkStateType PortGroupState

*Parameters (in)* PortGroupIdx The port group index in the context of the Ethernet Interface

5

63 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

PortGroupState The state of the port group. State is derived from the physical link

Port group has link up.

of the Ethernet Transceiver: ETHTRCV\_LINK\_STATE\_DOWN == Port group has link down. ETHTRCV\_LINK\_STATE\_ACTIVE ==

with the value BSWM\_E\_REQ\_MODE\_OUT\_OF\_RANGE.c*[\(SRS\\_BSW\\_00323\)](#page-20-7)*

value BSWM\_E\_REQ\_MODE\_OUT\_OF\_RANGE.c*[\(SRS\\_BSW\\_00323\)](#page-20-7)*

*Description* Function called by EcuM notify about current Status of the Run Request Protocol.

*Parameters (in)* State The requested state by EcuM

c*[\(SRS\\_ModeMgm\\_09116,](#page-21-8) [SRS\\_ModeMgm\\_09228\)](#page-22-1)*

code BSWM\_E\_UNINIT.c*[\(SRS\\_BSW\\_00406\)](#page-21-7)*

<span id="page-62-0"></span>**8.3.12 BswM\_EthIf\_PortGroupLinkStateChg**

*Service Name* BswM\_EthIf\_PortGroupLinkStateChg

)

*Service ID [hex]* 0x26

*Parameters (inout)* None

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* void BswM\_EthIf\_PortGroupLinkStateChg (

**Chg** d

*Service ID [hex]* 0x29

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* BswM\_EcuM.h

4

*Description* Function called by EthIf to indicate the link state change of a certain Ethernet switch port group.

<span id="page-63-4"></span>**[SWS\_BswM\_00267]** dIf the [BswMDevErrorDetect](#page-162-0) switch is enabled, the [BswM\\_-](#page-62-5) [EthIf\\_PortGroupLinkStateChg](#page-62-5) routine shall check if the BSW Mode Manager is initialized. In case the BswM is not initialized, the BswM shall ignore the mode request and report to the Default Error Tracer with the error code BSWM\_E\_UNINIT.c*[\(SRS\\_-](#page-21-7)*

<span id="page-63-2"></span>**[SWS\_BswM\_00268]** dIf the [BswMDevErrorDetect](#page-162-0) switch is enabled, the [BswM\\_-](#page-62-5) [EthIf\\_PortGroupLinkStateChg](#page-62-5) parameters shall be checked for being in the allowed range. In case of an error, the BswM shall ignore the mode request and report to the Default Error Tracer with the value BSWM\_E\_REQ\_MODE\_OUT\_OF\_RANGE.c

<span id="page-63-5"></span>**[SWS\_BswM\_00050] Definition of API function BswM\_EthSM\_CurrentState** d

EthSM\_NetworkModeStateType CurrentState

*Parameters (in)* Network The Ethernet channel that the indicated state corresponds to.

<span id="page-63-3"></span>**[SWS\_BswM\_00081]** dIf the [BswMDevErrorDetect](#page-162-0) switch is enabled, the routine shall check if the BSW Mode Manager is initialized. In case of an error, the BswM shall ignore the state indication and report the error to the Default Error Tracer with the error

<span id="page-63-1"></span>**[SWS\_BswM\_00097]** dIf the [BswMDevErrorDetect](#page-162-0) switch is enabled, the parameter CurrentState shall be checked for being in the allowed range. In case of an error, the

64 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

CurrentState The current state of the Ethernet channel.

NetworkHandleType Network,

*Parameters (out)* None *Return value* None

c*[\(SRS\\_ModeMgm\\_09228\)](#page-22-1)*

*[BSW\\_00406\)](#page-21-7)*

*[\(SRS\\_BSW\\_00323\)](#page-20-7)*

*Service ID [hex]* 0x0d

*Parameters (inout)* None *Parameters (out)* None *Return value* None

c*[\(SRS\\_ModeMgm\\_09228\)](#page-22-1)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* BswM\_EthSM.h

code BSWM\_E\_UNINIT.c*[\(SRS\\_BSW\\_00406\)](#page-21-7)*

<span id="page-63-0"></span>**8.3.13 BswM\_EthSM\_CurrentState**

*Service Name* BswM\_EthSM\_CurrentState

)

*Syntax* void BswM\_EthSM\_CurrentState (

*Description* Function called by EthSM to indicate its current state.

*Available via* BswM\_EthIf.h

BswM shall ignore the state indication and report the error to the Default Error Tracer

with the value BSWM\_E\_REQ\_MODE\_OUT\_OF\_RANGE.c*[\(SRS\\_BSW\\_00323\)](#page-20-7)*

<span id="page-64-5"></span>**[SWS\_BswM\_00051] Definition of API function BswM\_FrSM\_CurrentState** d

*Parameters (in)* Network The FlexRay cluster that the indicated state corresponds to.

CurrentState The corrent state of the FlexRay cluster.

<span id="page-64-4"></span>**[SWS\_BswM\_00082]** dIf the [BswMDevErrorDetect](#page-162-0) switch is enabled, the routine shall check if the BSW Mode Manager is initialized. In case of an error, the BswM shall ignore the state indication and report the error to the Default Error Tracer with the error

<span id="page-64-3"></span>**[SWS\_BswM\_00099]** dIf the [BswMDevErrorDetect](#page-162-0) switch is enabled, the parameter CurrentState shall be checked for being in the allowed range. In case of an error, the BswM shall ignore the state indication and report the error to the Default Error Tracer

with the value BSWM\_E\_REQ\_MODE\_OUT\_OF\_RANGE.c*[\(SRS\\_BSW\\_00323\)](#page-20-7)*

<span id="page-64-2"></span>**[SWS\_BswM\_00003] Definition of API function BswM\_GetVersionInfo** d

Std\_VersionInfoType\* VersionInfo

5

65 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

NetworkHandleType Network, FrSM\_BswM\_StateType CurrentState

<span id="page-64-0"></span>**8.3.14 BswM\_FrSM\_CurrentState**

*Service Name* BswM\_FrSM\_CurrentState

)

*Service ID [hex]* 0x0c

*Parameters (inout)* None *Parameters (out)* None *Return value* None

c*[\(SRS\\_ModeMgm\\_09228\)](#page-22-1)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* BswM\_FrSM.h

<span id="page-64-1"></span>**8.3.15 BswM\_GetVersionInfo**

*Service ID [hex]* 0x01

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* BswM\_GetVersionInfo

*Syntax* void BswM\_GetVersionInfo (

)

*Syntax* void BswM\_FrSM\_CurrentState (

*Description* Function called by FrSM to indicate its current state.

code BSWM\_E\_UNINIT.c*[\(SRS\\_BSW\\_00406\)](#page-21-7)*

4

*Parameters (out)* VersionInfo Pointer to where to store the version information of the module.

*Parameters (in)* None *Parameters (inout)* None

*Return value* None

*Available via* BswM.h

*Service Name* BswM\_Init

*Sync/Async* Synchronous

*Service ID [hex]* 0x00

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* BswM.h

*[\(SRS\\_BSW\\_00101\)](#page-20-2)*

*Syntax* void BswM\_Init (

*Reentrancy* Conditionally Reentrant

*[SRS\\_BSW\\_00358,](#page-20-12) [SRS\\_BSW\\_00414\)](#page-21-10)*

BSW Mode Manager.c*[\(SRS\\_BSW\\_00101\)](#page-20-2)*

ized before it can be called.c*[\(SRS\\_BSW\\_00467\)](#page-21-11)*

BSWM\_E\_PARAM\_CONFIG.c*[\(SRS\\_BSW\\_00323\)](#page-20-7)*

)

*Description* Initializes the BSW Mode Manager.

<span id="page-65-0"></span>**8.3.16 BswM\_Init**

c*[\(SRS\\_BSW\\_00407,](#page-21-9) [SRS\\_BSW\\_00003\)](#page-20-9)*

*Description* Returns the version information of this module.

<span id="page-65-1"></span>**[SWS\_BswM\_00002] Definition of API function BswM\_Init** d

<span id="page-65-6"></span>[const BswM\\_ConfigType](#page-54-5) \* ConfigPtr

c*[\(SRS\\_BSW\\_00344,](#page-20-10) [SRS\\_BSW\\_00404,](#page-20-6) [SRS\\_BSW\\_00405,](#page-20-11) [SRS\\_BSW\\_00101,](#page-20-2)*

The Reentrancy for the [BswM\\_Init](#page-65-6) API is set to "Conditionally reentrant" for support of implementations where the BswM is instantiated in multiple partitions (e.g. in single

<span id="page-65-2"></span>**[SWS\_BswM\_00043]** dThis routine initializes the BSW Mode Manager. After execution of this routine the BSW Mode Manager is ready to arbitrate incoming mode requests.c

<span id="page-65-3"></span>**[SWS\_BswM\_00044]** dThis routine shall initialize all module global variables of the

<span id="page-65-5"></span>**[SWS\_BswM\_00118]** dBswM\_Init shall only require the OS and the SchM to be initial-

<span id="page-65-4"></span>**[SWS\_BswM\_00045]** dIf the [BswMDevErrorDetect](#page-162-0) switch is enabled, the contents of the given configuration set shall be checked for being within the allowed boundaries. If an error is detected the initialization of the BSW Mode Manager shall not be executed and the error shall be reported to the Default Error Tracer with the value

66 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

*Parameters (in)* ConfigPtr Pointer to post-build configuration data

core systems using multiple BSW partitions OR in multi-core systems.

<span id="page-66-6"></span>position within this mask corresponds to the ComMChannel.Com MChannelId for the communication channel (so ComMChannelID 0 is represented by bit 0). The meaning for each bit is: 1: Network enabled, 0: Network disabled. Note: only the first 16 communication channel IDs can be supported by this API.

<span id="page-66-0"></span>**8.3.17 BswM\_J1939DcmBroadcastStatus**

*Service Name* BswM\_J1939DcmBroadcastStatus

)

*Service ID [hex]* 0x1b

*Parameters (inout)* None *Parameters (out)* None *Return value* None

c*[\(SRS\\_ModeMgm\\_09228\)](#page-22-1)*

**Notification** d

*Service ID [hex]* 0x18

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* BswM\_J1939Dcm.h

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* void BswM\_J1939DcmBroadcastStatus (

uint16 NetworkMask

**tus** d

<span id="page-66-3"></span>**[SWS\_BswM\_00165] Definition of API function BswM\_J1939DcmBroadcastSta-**

*Parameters (in)* NetworkMask Mask containing one bit for each available network. The bit

*Description* This API tells the BswM the desired communication status of the available networks. The status will typically be activated via COM I-PDU group switches.

<span id="page-66-5"></span>**[SWS\_BswM\_00249]** dThe [BswM\\_J1939DcmBroadcastStatus](#page-66-6) parameter NetworkMask is a bitmask where the bit position corresponds to the ComMChannel. ComMChannelId which is referenced by the [BswMJ1939DcmBroadcastStatus](#page-109-2)[.](#page-109-3) [BswMJ1939DcmChannelRef](#page-109-3) parameter. For rule processing, the BswM shall use the value in NetworkMask of the bit (0 or 1) which lies in the position configured by the

<span id="page-66-4"></span>**[SWS\_BswM\_00194] Definition of API function BswM\_J1939Nm\_StateChange**

Node Identification of the J1939 node 5

67 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

referenced ComMChannel.ComMChannelId.c*[\(SRS\\_ModeMgm\\_09228\)](#page-22-1)*

<span id="page-66-1"></span>**8.3.18 BswM\_J1939Nm\_StateChangeNotification**

*Service Name* BswM\_J1939Nm\_StateChangeNotification

)

*Syntax* void BswM\_J1939Nm\_StateChangeNotification (

Nm\_StateType NmState

*Parameters (in)* Network Identification of the J1939 channel

uint8 Node,

<span id="page-66-2"></span>NetworkHandleType Network,

4 NmState Current (new) state of the J1939 node

<span id="page-67-2"></span>**[SWS\_BswM\_00058] Definition of API function BswM\_LinSM\_CurrentSchedule** d

*Parameters (in)* Network The LIN channel that the schedule table switch have occurred on.

*Description* Function called by LinSM to indicate the currently active schedule table for a specific LIN

<span id="page-67-1"></span>**[SWS\_BswM\_00086]** dIf the [BswMDevErrorDetect](#page-162-0) switch is enabled, the routine shall check if the BSW Mode Manager is initialized. In case of an error the BswM shall ignore the schedule indication and report the error to the Default Error Tracer with the

68 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

CurrentSchedule The currently active schedule table of the LIN channel.

*Description* Notification of current J1939Nm state after state changes.

*Parameters (inout)* None *Parameters (out)* None *Return value* None

c*[\(SRS\\_ModeMgm\\_09228\)](#page-22-1)*

*Service ID [hex]* 0x0a

*Parameters (inout)* None *Parameters (out)* None *Return value* None

c*[\(SRS\\_ModeMgm\\_09228\)](#page-22-1)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* BswM\_LinSM.h

*Available via* BswM\_J1939Nm.h

<span id="page-67-0"></span>**8.3.19 BswM\_LinSM\_CurrentSchedule**

*Service Name* BswM\_LinSM\_CurrentSchedule

)

channel.

error code BSWM\_E\_UNINIT.c*[\(SRS\\_BSW\\_00406\)](#page-21-7)*

*Syntax* void BswM\_LinSM\_CurrentSchedule (

NetworkHandleType Network,

LinIf\_SchHandleType CurrentSchedule

<span id="page-68-0"></span>**8.3.20 BswM\_LinSM\_CurrentState**

*Service Name* BswM\_LinSM\_CurrentState

)

code BSWM\_E\_UNINIT.c*[\(SRS\\_BSW\\_00406\)](#page-21-7)*

<span id="page-68-1"></span>**8.3.21 BswM\_LinTp\_RequestMode**

*Service Name* BswM\_LinTp\_RequestMode

)

*Service ID [hex]* 0x0b

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* void BswM\_LinTp\_RequestMode (

*Service ID [hex]* 0x09

*Parameters (inout)* None *Parameters (out)* None *Return value* None

c*[\(SRS\\_ModeMgm\\_09228\)](#page-22-1)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* BswM\_LinSM.h

*Syntax* void BswM\_LinSM\_CurrentState (

*Description* Function called by LinSM to indicate its current state.

<span id="page-68-4"></span>**[SWS\_BswM\_00052] Definition of API function BswM\_LinSM\_CurrentState** d

*Parameters (in)* Network The LIN channel that the indicated state corresponds to.

CurrentState The current state of the LIN channel.

<span id="page-68-3"></span>**[SWS\_BswM\_00083]** dIf the [BswMDevErrorDetect](#page-162-0) switch is enabled, the routine shall check if the BSW Mode Manager is initialized. In case of an error, the BswM shall ignore the state indication and report the error to the Default Error Tracer with the error

<span id="page-68-2"></span>**[SWS\_BswM\_00101]** dIf the [BswMDevErrorDetect](#page-162-0) switch is enabled, the parameter CurrentState shall be checked for being in the allowed range. In case of an error, the BswM shall ignore the state indication and report the error to the Default Error Tracer

with the value BSWM\_E\_REQ\_MODE\_OUT\_OF\_RANGE.c*[\(SRS\\_BSW\\_00323\)](#page-20-7)*

<span id="page-68-5"></span>**[SWS\_BswM\_00156] Definition of API function BswM\_LinTp\_RequestMode** d

*Parameters (in)* Network The LIN channel that the LinTp mode request relates to. LinTpRequestedMode The requested LIN TP mode.

5

69 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

NetworkHandleType Network, LinTp\_Mode LinTpRequestedMode

NetworkHandleType Network, LinSM\_ModeType CurrentState

4

<span id="page-69-3"></span>**[SWS\_BswM\_00112]** dIf the [BswMDevErrorDetect](#page-162-0) switch is enabled, the routine shall check if the BSW Mode Manager is initialized. In case of an error, the BswM shall ignore the mode request and report the error to the Default Error Tracer with the error

<span id="page-69-2"></span>**[SWS\_BswM\_00113]** dIf the [BswMDevErrorDetect](#page-162-0) switch is enabled, the parameter LinTpRequestedMode shall be checked for being in the allowed range. In case of an error the BswM shall ignore the mode request and report the error, to the Default Error Tracer with the value BSWM\_E\_REQ\_MODE\_OUT\_OF\_RANGE.c*[\(SRS\\_BSW\\_-](#page-20-7)*

<span id="page-69-4"></span>**[SWS\_BswM\_00235] Definition of API function BswM\_Nm\_CarWakeUpIndication**

70 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

*Description* Function called by LinTP to request a mode for the corresponding LIN channel. The LinTp\_ Mode correlates to the LIN schedule table that should be used.

*Return value* None

c*[\(SRS\\_ModeMgm\\_09228\)](#page-22-1)*

*[00323\)](#page-20-7)*

d

*Available via* BswM\_LinTp.h

code BSWM\_E\_UNINIT.c*[\(SRS\\_BSW\\_00406\)](#page-21-7)*

<span id="page-69-0"></span>**8.3.22 BswM\_Nm\_CarWakeUpIndication**

*Service Name* BswM\_Nm\_CarWakeUpIndication

)

*Service ID [hex]* 0x24

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* BswM\_Nm.h

c*[\(SRS\\_ModeMgm\\_09228\)](#page-22-1)*

*Syntax* void BswM\_Nm\_CarWakeUpIndication (

*Description* Function called by Nm to indicate a CarWakeup.

<span id="page-69-1"></span>NetworkHandleType Network

*Parameters (in)* Network Identification of the Nm-Channel

<span id="page-70-0"></span>**8.3.23 BswM\_Nm\_StateChangeNotification**

*Service Name* BswM\_Nm\_StateChangeNotification

)

<span id="page-70-1"></span>**8.3.24 BswM\_NvM\_CurrentBlockMode**

*Service Name* BswM\_NvM\_CurrentBlockMode

)

*Syntax* void BswM\_NvM\_CurrentBlockMode (

the error code BSWM\_E\_UNINIT.c*[\(SRS\\_BSW\\_00406\)](#page-21-7)*

NvM\_BlockIdType Block,

*Service ID [hex]* 0x27

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Service ID [hex]* 0x16

*Parameters (inout)* None *Parameters (out)* None *Return value* None

c*[\(SRS\\_ModeMgm\\_09228\)](#page-22-1)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* BswM\_NvM.h

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* BswM\_Nm.h

*Syntax* void BswM\_Nm\_StateChangeNotification (

*Description* Notification of current Nm state after state changes.

NetworkHandleType Network, Nm\_StateType currentState

*Parameters (in)* Network Identification of the Nm-channel

**tion** d

c*()*

**[SWS\_BswM\_91002] Definition of API function BswM\_Nm\_StateChangeNotifica-**

currentState Current (new) state of the Nm-channel

<span id="page-70-3"></span>**[SWS\_BswM\_00104] Definition of API function BswM\_NvM\_CurrentBlockMode** d

CurrentBlockMode The current block mode of the NvM block.

<span id="page-70-2"></span>**[SWS\_BswM\_00109]** dIf the [BswMDevErrorDetect](#page-162-0) switch is enabled, the routine shall check if the BSW Mode Manager is initialized. In case of an error, the BswM shall ignore the block mode indication and report the error to the Default Error Tracer with

71 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

NvM\_RequestResultType CurrentBlockMode

*Parameters (in)* Block The Block that the new NvM Mode corresponds to.

*Description* Function called by NvM to indicate the current block mode of an NvM block.

<span id="page-71-1"></span>**[SWS\_BswM\_00110]** dIf the [BswMDevErrorDetect](#page-162-0) switch is enabled, the parameter CurrentBlockMode shall be checked for being in the allowed range. In case of an error, the BswM shall ignore the block mode indication and report the error to the Default Error Tracer with the value BSWM\_E\_REQ\_MODE\_OUT\_OF\_RANGE.c*[\(SRS\\_BSW\\_-](#page-20-7)*

<span id="page-71-4"></span>**[SWS\_BswM\_00152] Definition of API function BswM\_NvM\_CurrentJobMode** d

NvM\_MultiBlockRequestType MultiBlockRequest,

NvM\_RequestResultType CurrentJobMode

*Parameters (in)* MultiBlockRequest Indicates which multi block service this callback refers to.

*Description* Function called by NvM to inform the BswM about the current state of a multi block job.

<span id="page-71-3"></span>**[SWS\_BswM\_00153]** dIf the [BswMDevErrorDetect](#page-162-0) switch is enabled, the routine shall check if the BSW Mode Manager is initialized. In case of an error, the BswM shall ignore the job mode indication and report the error to the Default Error Tracer with the

<span id="page-71-2"></span>**[SWS\_BswM\_00154]** dIf the [BswMDevErrorDetect](#page-162-0) switch is enabled, the parameter MultiBlockRequest shall be checked for being in the allowed range. In case of an error, the BswM shall ignore the job mode indication and report the error to the Default Error Tracer with the value BSWM\_E\_REQ\_MODE\_OUT\_OF\_RANGE.c*[\(SRS\\_BSW\\_-](#page-20-7)*

72 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

BlockRequest

CurrentJobMode Current state of the multi block job indicated by parameter Multi

*[00323\)](#page-20-7)*

<span id="page-71-0"></span>**8.3.25 BswM\_NvM\_CurrentJobMode**

*Service Name* BswM\_NvM\_CurrentJobMode

)

*Service ID [hex]* 0x17

*Parameters (inout)* None *Parameters (out)* None *Return value* None

c*[\(SRS\\_ModeMgm\\_09228\)](#page-22-1)*

*[00323\)](#page-20-7)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Available via* BswM\_NvM.h

*Syntax* void BswM\_NvM\_CurrentJobMode (

error code BSWM\_E\_UNINIT.c*[\(SRS\\_BSW\\_00406\)](#page-21-7)*

<span id="page-72-0"></span>**8.3.26 BswM\_RequestMode**

*Service ID [hex]* 0x02

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* BswM.h

**State** d

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* BswM\_RequestMode

*Syntax* void BswM\_RequestMode (

)

<span id="page-72-5"></span>**[SWS\_BswM\_00046] Definition of API function BswM\_RequestMode** d

<span id="page-72-7"></span>[BswM\\_UserType](#page-55-7) requesting\_user, [BswM\\_ModeType](#page-55-8) requested\_mode

requested\_mode The requested mode.

that does not have a specific mode request interface.

*Description* Generic function call to request modes. This function shall only be used by other BSW modules

<span id="page-72-4"></span>**[SWS\_BswM\_00077]** dIf the [BswMDevErrorDetect](#page-162-0) switch is enabled, the routine shall check if the BSW Mode Manager is initialized. In case of an error, the BswM shall ignore the mode request and report the error to the Default Error Tracer with the error

<span id="page-72-2"></span>**[SWS\_BswM\_00089]** dIf the [BswMDevErrorDetect](#page-162-0) switch is enabled, the parameter requested\_mode shall be checked for being in the allowed range. In case of an error, the BswM shall ignore the mode request and report the error to the Default Error Tracer

<span id="page-72-3"></span>**[SWS\_BswM\_00090]** dIf the [BswMDevErrorDetect](#page-162-0) switch is enabled, the parameter requesting\_user shall be checked for being in the allowed range. In case of an error, the BswM shall ignore the mode request and report the error to the Default Error Tracer

<span id="page-72-6"></span>**[SWS\_BswM\_00204] Definition of API function BswM\_Sd\_ClientServiceCurrent**

5

73 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

Sd\_ClientServiceCurrentStateType CurrentClientState

with the value BSWM\_E\_REQ\_MODE\_OUT\_OF\_RANGE.c*[\(SRS\\_BSW\\_00323\)](#page-20-7)*

with the value BSWM\_E\_REQ\_USER\_OUT\_OF\_RANGE.c*[\(SRS\\_BSW\\_00323\)](#page-20-7)*

uint16 SdClientServiceHandleId,

*Parameters (in)* requesting\_user The user that requests the mode

c*[\(SRS\\_ModeMgm\\_09179,](#page-21-2) [SRS\\_ModeMgm\\_09228\)](#page-22-1)*

code BSWM\_E\_UNINIT.c*[\(SRS\\_BSW\\_00406\)](#page-21-7)*

<span id="page-72-1"></span>**8.3.27 BswM\_Sd\_ClientServiceCurrentState**

*Service Name* BswM\_Sd\_ClientServiceCurrentState

)

*Syntax* void BswM\_Sd\_ClientServiceCurrentState (

4

CurrentClientState Current state of the ClientService

*Description* Function called by Service Discovery to indicate current state of the Client Service (available/

<span id="page-73-2"></span>**[SWS\_BswM\_00205]** dIf the [BswMDevErrorDetect](#page-162-0) switch is enabled, the routine shall check if the BSW Mode Manager is initialized. In case of an error, the BswM shall ignore the mode request and report the error to the Default Error Tracer with the error

<span id="page-73-1"></span>**[SWS\_BswM\_00206]** dIf the [BswMDevErrorDetect](#page-162-0) switch is enabled, the parameter CurrentClientState shall be checked for being in the allowed range. In case of an error the BswM shall ignore the mode request and report the error, to the Default Error Tracer

<span id="page-73-3"></span>**[SWS\_BswM\_00207] Definition of API function BswM\_Sd\_ConsumedEvent**

Sd\_ConsumedEventGroupCurrentStateType ConsumedEventGroupState

Status of the Consumed Eventgroup

with the value BSWM\_E\_REQ\_MODE\_OUT\_OF\_RANGE.c*[\(SRS\\_BSW\\_00323\)](#page-20-7)*

uint16 SdConsumedEventGroupHandleId,

*Parameters (in)* HandleId to identify the Consumed Eventgroup

*Description* Function called by Service Discovery to indicate current status of the Consumed Eventgroup

74 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

*Parameters (in)* SdClientServiceHandleId HandleId to identify the ClientService

*Service ID [hex]* 0x1f

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* BswM\_Sd.h

c*[\(SRS\\_ModeMgm\\_09228\)](#page-22-1)*

**GroupCurrentState** d

*Service ID [hex]* 0x21

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* BswM\_Sd.h

c*[\(SRS\\_ModeMgm\\_09228\)](#page-22-1)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Sync/Async* Synchronous *Reentrancy* Reentrant

down).

code BSWM\_E\_UNINIT.c*[\(SRS\\_BSW\\_00406\)](#page-21-7)*

<span id="page-73-0"></span>**8.3.28 BswM\_Sd\_ConsumedEventGroupCurrentState**

*Service Name* BswM\_Sd\_ConsumedEventGroupCurrentState

)

HandleId

State

*Syntax* void BswM\_Sd\_ConsumedEventGroupCurrentState (

SdConsumedEventGroup

ConsumedEventGroup

(available/down).

<span id="page-74-3"></span>**[SWS\_BswM\_00208]** dIf the [BswMDevErrorDetect](#page-162-0) switch is enabled, the routine shall check if the BSW Mode Manager is initialized. In case of an error, the BswM shall ignore the mode request and report the error to the Default Error Tracer with the error

<span id="page-74-1"></span>**[SWS\_BswM\_00209]** dIf the [BswMDevErrorDetect](#page-162-0) switch is enabled, the parameter ConsumedEventGroupState shall be checked for being in the allowed range. In case of an error the BswM shall ignore the mode request and report the error, to the Default Error Tracer with the value BSWM\_E\_REQ\_MODE\_OUT\_OF\_RANGE.c*[\(SRS\\_BSW\\_-](#page-20-7)*

<span id="page-74-5"></span>**[SWS\_BswM\_00210] Definition of API function BswM\_Sd\_EventHandlerCurrent**

Sd\_EventHandlerCurrentStateType EventHandlerStatus

code BSWM\_E\_UNINIT.c*[\(SRS\\_BSW\\_00406\)](#page-21-7)*

<span id="page-74-0"></span>**8.3.29 BswM\_Sd\_EventHandlerCurrentState**

*Service Name* BswM\_Sd\_EventHandlerCurrentState

released).

code BSWM\_E\_UNINIT.c*[\(SRS\\_BSW\\_00406\)](#page-21-7)*

)

*Service ID [hex]* 0x20

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* BswM\_Sd.h

c*[\(SRS\\_ModeMgm\\_09228\)](#page-22-1)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* void BswM\_Sd\_EventHandlerCurrentState (

uint16 SdEventHandlerHandleId,

EventHandlerStatus Status of the EventHandler

*Description* Function called by Service Discovery to indicate current status of the EventHandler (requested/

<span id="page-74-4"></span>**[SWS\_BswM\_00211]** dIf the [BswMDevErrorDetect](#page-162-0) switch is enabled, the routine shall check if the BSW Mode Manager is initialized. In case of an error, the BswM shall ignore the mode request and report the error to the Default Error Tracer with the error

<span id="page-74-2"></span>**[SWS\_BswM\_00212]** dIf the [BswMDevErrorDetect](#page-162-0) switch is enabled, the parameter EventHandlerStatus shall be checked for being in the allowed range. In case of an error the BswM shall ignore the mode request and report the error, to the Default Error Tracer

75 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

with the value BSWM\_E\_REQ\_MODE\_OUT\_OF\_RANGE.c*[\(SRS\\_BSW\\_00323\)](#page-20-7)*

*Parameters (in)* SdEventHandlerHandleId HandleId to identify the EventHandler

*[00323\)](#page-20-7)*

**State** d

<span id="page-75-0"></span>**8.3.30 BswM\_SoAd\_SoConModeChg**

*Service Name* BswM\_SoAd\_SoConModeChg

)

*Service ID [hex]* 0x2a

*Parameters (inout)* None *Parameters (out)* None *Return value* None

c*()*

*Sync/Async* Synchronous

*Available via* BswM\_SoAd.h

<span id="page-75-1"></span>**8.4 Call-back notifications**

<span id="page-75-2"></span>**8.5 Scheduled functions**

<span id="page-75-3"></span>**8.5.1 BswM\_MainFunction**

*Service ID [hex]* 0x03

c*[\(SRS\\_BSW\\_00425\)](#page-21-12)*

<span id="page-75-5"></span>*Service Name* BswM\_MainFunction

*Syntax* void BswM\_MainFunction ( void )

*Description* Main function of the BswM

*Available via* SchM\_BswM.h

There are no call-back notifications in the BswM.

*Syntax* void BswM\_SoAd\_SoConModeChg (

**[SWS\_BswM\_91005] Definition of API function BswM\_SoAd\_SoConModeChg** d

State The state of the SoAd socket connection.

These functions are directly called by Basic Software Scheduler. The following functions shall have no return value and no parameter. All functions shall be non-reentrant.

<span id="page-75-4"></span>**[SWS\_BswM\_00053] Definition of scheduled function BswM\_MainFunction** d

76 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

SoAd\_SoConIdType SoConId, SoAd\_SoConModeType State

*Reentrancy* Reentrant for different SoConIds. Non reentrant for the same SoConId.

*Description* Function called by SoAd to notify state changes of a socket connection.

*Parameters (in)* SoConId The socket connection index.

I-PDUs within the given I-PDU group.

I-PDUs within the given I-PDU group.

signal groups have to be (re-)initialized.

IpduGroupStop().

cyclic I-PDUs will be sent out cyclically after the call of Com\_IpduGroupStart(). If Initialize is true all I-PDUs of the I-PDU group shall be (re-)initialized before the I-PDU group is started. That is they shall behave like after a start-up of COM, for example the old\_value of the filter objects and shadow buffers of

cyclic I-PDUs will be stopped after the call of Com\_

<span id="page-76-5"></span>**[SWS\_BswM\_00075]** dThe [BswM\\_MainFunction](#page-75-5) shall perform evaluation of all rules that uses at least one mode request with configuration parameter [BswMRequestPro-](#page-98-1)

This chapter defines all interfaces that are required to fulfill the core functionality of the

According to [\[SWS\\_BswM\\_00039\]](#page-35-6), the BswM can call any function in the AUTOSAR BSW. The following table contains a list of specific functions which may be useful in

Com\_DisableReceptionDM Com.h Disables the reception deadline monitoring for the

Com\_EnableReceptionDM Com.h Enables the reception deadline monitoring for the

Com\_IpduGroupStart Com.h Starts a preconfigured I-PDU group. For example,

Com\_IpduGroupStop Com.h Stops a preconfigured I-PDU group. For example,

5

77 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

<span id="page-76-4"></span>**[SWS\_BswM\_00008] Definition of optional interfaces in module BswM** d

<span id="page-76-3"></span>**[SWS\_BswM\_00007] Definition of mandatory interfaces in module BswM** d

*API Function Header File Description*

*API Function Header File Description*

[cessing](#page-98-1) set to BSWM\_DEFERRED as input.c*[\(SRS\\_ModeMgm\\_09180\)](#page-22-0)*

In this chapter all external interfaces required from other modules are listed.

<span id="page-76-0"></span>**8.6 Expected Interfaces**

<span id="page-76-1"></span>**8.6.1 Mandatory Interfaces**

There are no mandatory interfaces.

<span id="page-76-2"></span>**8.6.2 Optional Interfaces**

implementing BswM functionality.

c*[\(SRS\\_BSW\\_00384\)](#page-20-13)*

module.

I-PDU, the call will have no effect.

Mode(...))

module

all channels)

Note:

TC10).

Bus State Managers to get the current

transmission mode of the I-PDU referenced by Pdu Id to Mode. In case the transmission mode changes, the new mode shall immediately be effective (see SWS\_Com\_00239). In case the requested transmission mode was already active for this

ComM shall use the corresponding interfaces of the

Communication Mode of the network. (Call to Bus State Manager API: <Bus>SM \_GetCurrentCom

Communication Mode of the corresponding user.

Communication Mode of the corresponding user.

Communication Manager. After a call to ComM\_De Init() ComM should have status COMM\_UNINIT, and a new call to ComM\_Init needed to make sure Com M restart internal state machines to defailt values.

changing from COMM\_NO\_COMMUNICATION to a higher Communication Mode. (See also ComM\_ LimitECUToNoComMode, same functionality but for

channels) for changing from COMM\_NO\_ COMMUNICATION to a higher Communication Mode. (See also ComM\_LimitChannelToNoCom Mode, same functionality but for a specific channels)

COMM\_FULL\_COMMUNICATION user requests.

The following modes are no vaild user requests, since they are used as internal modes:

used for synchronization at shutdown) - COMM\_FULL\_COMMUNICATION\_WITH\_ WAKEUP\_REQUEST (this mode is used internally within the ComM channel statemachine to trigger the lower layers to request a wakeup on the network if the used hardware support such a feature. (e.g. Ethernet hardware which is compatible with OA

The following modes are valid user requests: 5

- COMM\_SILENT\_COMMUNICATION (this mode is

for the corresponding channel.

4

ComM\_GetCurrentComMode ComM.h Function to query the current Communication Mode.

ComM\_GetInhibitionStatus ComM.h Returns the inhibition status of a ComM channel.

ComM\_GetStatus ComM.h Returns the initialization status of the AUTOSAR

ComM\_GetVersionInfo ComM.h This function returns the version information of this

ComM\_LimitChannelToNoComMode ComM.h Changes the inhibition status for the channel for

ComM\_LimitECUToNoComMode ComM.h Changes the inhibition status for the ECU (=all

ComM\_ReadInhibitCounter ComM.h This function returns the amount of rejected

ComM\_RequestComMode ComM.h Requesting of a Communication Mode by a user.

5

78 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

ComM\_PreventWakeUp ComM.h Changes the inhibition status COMM\_NO\_WAKEUP

ComM\_GetMaxComMode ComM.h Function to query the maximum allowed

ComM\_GetRequestedComMode ComM.h Function to query the currently requested

Com\_SwitchIpduTxMode Com.h The service Com\_SwitchIpduTxMode sets the

*API Function Header File Description*

- COMM\_NO\_COMMUNICATION - COMM\_FULL\_COMMUNICATION. The communication request could also be released due

to a ComM communication inhibition

COMMUNICATION request Counter.

chapter 10.2.2)

Manager.

Switch.

the port group.

ECU state changes. **Tags:** atp.Status=draft

offline or online.

indicate ECU state changes.

changed on one LIN network.

configured as CAN).

OnlyMode.

4

action which is performed during idle time of the OS (e.g. if no Task/ISR is active). It can be used to implement energy savings. The real idle modes are hardware dependent and not standardized. The default idle mode on each core is IDLE\_NO\_HALT.

initializations to be called by the BSW Mode

a sleep mode, Reset or OFF depending on the

shall be forwarded to EthSwt by calling EthSwt\_Set SwitchPortMode for all EthSwtPorts referenced by

clusters of the ECU to a receive only mode.

offline (only Request for AC supported) or online.

purpose <Bus>Nm\_DisableCommunication shall be called in case NmBusType is not set to NM\_ BUSNM\_LOCALNM (e.g. CanNm\_Disable Communication function is called if channel is

previously selected shutdown target.

Ports to ETH\_MODE\_ACTIVE

4

ComM\_ResetInhibitCounter ComM.h This function resets the Inhibited COMM\_FULL\_

ComM\_SetECUGroupClassification ComM.h Changes the ECU Group Classification status (see

ControlIdle Os.h This API allows the caller to select the idle mode

EcuM\_GoDownHaltPoll EcuM.h Instructs the ECU State Manager module to go into

EcuM\_SetState EcuM.h Function called by BswM to notify about State

EthIf\_StartAllPorts EthIf.h Request to set all configured and affected EthSwt

EthIf\_SwitchPortGroupRequestMode EthIf.h Request a mode for the EthIfSwtPortGroup. The call

FrSM\_AllSlots FrSM.h This API function can be used to leave the KeySlot

FrSM\_SetEcuPassive FrSM.h This API function can be used to set all FlexRay

Fw\_SetFirewallState (draft) Fw.h This function is invoked by the BswM to indicate

IdsM\_BswM\_StateChanged IdsM\_Cbk.h This callback function is invoked by the BswM to

J1939Dcm\_SetState J1939Dcm.h Changes the communication state of J1939Dcm to

J1939Rm\_SetState J1939Rm.h Changes the communication state of J1939Rm to

LinSM\_ScheduleRequest LinSM.h The upper layer requests a schedule table to be

Nm\_DisableCommunication Nm.h Disables the NM PDU transmission ability. For that

5

79 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

Det\_ReportError Det.h Service to report development errors. EcuM\_AL\_DriverInitBswM\_<x> EcuM.h This callback shall provide BSW module

*API Function Header File Description*

configured as CAN).

requested yet.

purpose <Bus>Nm\_EnableCommunication shall be called in case NmBusType is not set to NM\_ BUSNM\_LOCALNM. (e.g. CanNm\_Enable Communication function is called if channel is

example, OfferService entries will be sent out after the call of Sd\_ServiceGroupStart() for all Server Servives of a SdServiceGroup, which are not

example, StopOfferService entries will be sent out after the call of Sd\_ServiceGroupStop() for all ServerServices of a SdServiceGroup, which are not

requested by another SdServiceGroup.

4

Nm\_EnableCommunication Nm.h Enables the NM PDU transmission ability. For that

Sd\_ServiceGroupStart Sd.h Starts a preconfigured SdServiceGroup. For

Sd\_ServiceGroupStop Sd.h Stops a preconfigured SdServiceGroup. For

This chapter defines the AUTOSAR Interfaces of the Basic Software Mode Manager Service (BswM). The definitions in this section are interpreted to be in ARPackage

<span id="page-79-5"></span>**[SWS\_BswM\_00200] Definition of Port modeNotificationPort\_{ArbName}\_{Mode**

*Interface-Ref* {ecuc(BswM/BswMConfig/BswMArbitration/BswMModeRequestPort/BswMModeRequestSource/

<span id="page-79-4"></span>**[SWS\_BswM\_00266]** dIf the [BswMDevErrorDetect](#page-162-0) switch is enabled, BswM\_modeNotificationPort shall check if the BSW Mode Manager is initialized.

80 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

RequestSource/BswMSwcModeNotification.SHORT-NAME)}

*Variation* ArbName = {ecuc(BswM/BswMConfig/BswMArbitration.SHORT-NAME)}

BswMSwcModeNotification.BswMSwcModeNotificationModeDeclarationGroupPrototype

ModeName = {ecuc(BswM/BswMConfig/BswMArbitration/BswMModeRequestPort/BswMMode

*API Function Header File Description*

c*[\(SRS\\_BSW\\_00384\)](#page-20-13)*

<span id="page-79-0"></span>**8.7 Service Interfaces**

<span id="page-79-1"></span>**8.7.1 Scope of this Chapter**

AUTOSAR/Services/BswM.

<span id="page-79-3"></span>**8.7.2.1 BswM\_modeNotificationPort**

**Name} required by module BswM** d

*Kind* RequiredPort

*Description* –

c*[\(SRS\\_ModeMgm\\_09180\)](#page-22-0)*

*Name* modeNotificationPort\_{ArbName}\_{ModeName}

Ref)}.parent

<span id="page-79-2"></span>**8.7.2 Ports**

In case of an error, the BswM shall ignore the notification and report the error to the

<span id="page-80-3"></span>**[SWS\_BswM\_00201] Definition of Port modeRequestPort\_{ArbName}\_{Req**

<span id="page-80-4"></span>**[SWS\_BswM\_00202] Definition of Port modeSwitchPort\_{ModCon**

*Interface-Ref* {ecuc(BswM/BswMConfig/BswMModeControl/BswMSwitchPort.BswMModeSwitchInterfaceRef)}

*Variation* {ecuc(BswM/BswMConfig/BswMModeControl/BswMSwitchPort.BswMModeSwitchInterfaceRef} !=

<span id="page-80-5"></span>**[SWS\_BSWM\_91007]**{DRAFT} **Definition of Port ClientServiceRequest\_{Arb**

81 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

*Kind* RequiredPort *Interface* [ClientServiceRequest\\_{ArbName}\\_{PortName}](#page-83-5)

ModConName = {ecuc(BswM/BswMConfig/BswMModeControl.SHORT-NAME)}

SwitchName = {ecuc(BswM/BswMConfig/BswMModeControl/BswMSwitchPort.SHORT-NAME)}

Source.BswMSwcModeRequest.BswMSwcModeRequestVariableDataPrototypeRef)}.parent

ReqName = {ecuc(BswM/BswMConfig/BswMArbitration/BswMModeRequestPort.SHORT-NAME)}

Default Error Tracer with the error code BSWM\_E\_UNINITc*[\(SRS\\_BSW\\_00406\)](#page-21-7)*

*Interface-Ref* {ecuc(BswM/BswMConfig/BswMArbitration/BswMModeRequestPort.BswMModeRequest

*Variation* ArbName = {ecuc(BswM/BswMConfig/BswMArbitration.SHORT-NAME)}

<span id="page-80-0"></span>**8.7.2.2 BswM\_modeRequestPort**

**Name} required by module BswM** d

*Kind* RequiredPort

c*[\(SRS\\_ModeMgm\\_09179\)](#page-21-2)*

*Kind* ProvidedPort

c*[\(SRS\\_ModeMgm\\_09182\)](#page-22-4)*

*Description* –

*Variation* –

c*[\(SRS\\_ModeMgm\\_09280\)](#page-23-0)*

<span id="page-80-1"></span>**8.7.2.3 BswM\_modeSwitchPort**

*Description* –

*Name* modeRequestPort\_{ArbName}\_{ReqName}

**Name}\_{SwitchName} provided by module BswM** d

*Name* modeSwitchPort\_{ModConName}\_{SwitchName}

<span id="page-80-2"></span>**8.7.2.4 S/R Port BswM\_ClientServiceRequest**

**Name}\_{PortName} required by module BswM** d

*Description* RPort as stated in SWS\_BswM\_00290

*Name* ClientServiceRequest\_{ArbName}\_{PortName} (draft)

**Tags:** atp.Status=draft

NULL

<span id="page-81-0"></span>**8.7.2.5 S/R Port BswM\_ServerServiceRequest**

*Name* ServerServiceRequest\_{ArbName}\_{PortName}

*Description* RPort as stated in SWS\_BswM\_00310

and Port *Variation* {RuleName} {SwcName\_PortName}

and Port *Variation* {RuleName} {SwcName\_PortName}

**Name} required by module BswM** d

*Variation* –

c*[\(SRS\\_ModeMgm\\_09280\)](#page-23-0)*

c*[\(SRS\\_ModeMgm\\_09280\)](#page-23-0)*

c*[\(SRS\\_ModeMgm\\_09280\)](#page-23-0)*

<span id="page-81-3"></span>**[SWS\_BSWM\_91011] Definition of Port ServerServiceRequest\_{ArbName}\_{Port**

<span id="page-81-5"></span>**[SWS\_BSWM\_91015] Definition of Port ClientServiceSubscriptionState\_{Rule**

*Description* Mode Switch Port indicating the subscription state to the client service offered by the given SWC

<span id="page-81-4"></span>**[SWS\_BSWM\_91012] Definition of Port ServerServiceSubscriptionState\_{Rule**

*Description* Mode Switch Port indicating the subscription state to the server service offered by the given SWC

82 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

*Kind* RequiredPort *Interface* [ServerServiceRequest\\_{ArbName}\\_{PortName}](#page-84-6)

<span id="page-81-1"></span>**8.7.2.6 Mode Switch Port BswM\_ClientServiceSubscriptionState**

**Name}\_{SwcName\_PortName} provided by module BswM** d

*Name* ClientServiceSubscriptionState\_{RuleName}\_{SwcName\_PortName} *Kind* ProvidedPort *Interface* [ClientServiceSubscriptionState](#page-82-8)

<span id="page-81-2"></span>**8.7.2.7 Mode Switch Port BswM\_ServerServiceSubscriptionState**

**Name}\_{SwcName\_PortName} provided by module BswM** d

*Name* ServerServiceSubscriptionState\_{RuleName}\_{SwcName\_PortName} *Kind* ProvidedPort *Interface* [ServerServiceSubscriptionState](#page-83-6)

<span id="page-82-0"></span>**8.7.3 Mode Declaration Groups**

*On transition value* –

*Description* –

*On transition value* –

*Description* –

<span id="page-82-3"></span>**8.7.4 ModeSwitchInterfaces**

*Name* ClientServiceSubscriptionState

c*[\(SRS\\_ModeMgm\\_09280\)](#page-23-0)*

*IsService* true

**tionState** d

c*[\(SRS\\_ModeMgm\\_09280\)](#page-23-0)*

**SubscriptionState** d

**SubscriptionState** d

<span id="page-82-1"></span>**8.7.3.1 ModeDeclarationGroup MDG\_ClientServiceSubscriptionState**

*Modes* RELEASE\_SERVICE –

<span id="page-82-2"></span>**8.7.3.2 ModeDeclarationGroup MDG\_ServerServiceSubscriptionState**

*Modes* RELEASE\_SERVICE –

<span id="page-82-4"></span>**8.7.4.1 ModeSwitchInterface ClientServiceSubscriptionState**

*Comment* mode MDG\_ClientServiceSubscriptionState appMode

<span id="page-82-5"></span>**[SWS\_BSWM\_91014] Definition of ModeDeclarationGroup MDG\_ServerService**

<span id="page-82-6"></span>**[SWS\_BSWM\_91016] Definition of ModeSwitchInterface ClientServiceSubscrip-**

<span id="page-82-8"></span>5

83 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

*Name* MDG\_ClientServiceSubscriptionState

*Name* MDG\_ServerServiceSubscriptionState

*Kind* ModeDeclarationGroup *Category* ALPHABETIC\_ORDER *Initial mode* [RELEASE\\_SERVICE](#page-82-10)

*Kind* ModeDeclarationGroup *Category* ALPHABETIC\_ORDER *Initial mode* [RELEASE\\_SERVICE](#page-82-9)

<span id="page-82-7"></span>**[SWS\_BSWM\_91018] Definition of ModeDeclarationGroup MDG\_ClientService**

<span id="page-82-11"></span><span id="page-82-9"></span>REQUEST\_SERVICE –

<span id="page-82-12"></span><span id="page-82-10"></span>REQUEST\_SERVICE –

<span id="page-83-6"></span>4

<span id="page-83-4"></span>**[SWS\_BSWM\_91013] Definition of ModeSwitchInterface ServerServiceSubscrip-**

*ModeGroup* MDG\_ServerServiceSubscriptionState [MDG\\_ServerServiceSubscriptionState](#page-82-12)

<span id="page-83-3"></span>**[SWS\_BSWM\_91010]**{DRAFT} **Definition of SenderReceiverInterface ClientSer-**

84 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

*ModeGroup* MDG\_ClientServiceSubscriptionState [MDG\\_ClientServiceSubscriptionState](#page-82-11)

<span id="page-83-0"></span>**8.7.4.2 ModeSwitchInterface ServerServiceSubscriptionState**

*Comment* mode MDG\_ServerServiceSubscriptionState appMode

*Variation* –

**tionState** d

c*[\(SRS\\_ModeMgm\\_09280\)](#page-23-0)*

*IsService* true *Variation* –

c*[\(SRS\\_ModeMgm\\_09280\)](#page-23-0)*

<span id="page-83-1"></span>**8.7.5 S/R Interfaces**

*IsService* true

c*[\(SRS\\_ModeMgm\\_09280\)](#page-23-0)*

*Data Elements*

*Name* ServerServiceSubscriptionState

<span id="page-83-2"></span>**8.7.5.1 S/R interface ClientServiceRequest**

*Name* ClientServiceRequest\_{ArbName}\_{PortName} (draft) *Comment* Interface for requesting a Service / Subcription to an Event **Tags:** atp.Status=draft

<span id="page-83-5"></span>ClientServiceSetStateRequest

*Variation* –

*Type* [BswM\\_ClientModeRequestEnum](#page-84-7)

**viceRequest\_{ArbName}\_{PortName}** d

*Variation* {ArbName}\_{PortName}

<span id="page-84-0"></span>**8.7.5.2 S/R interface ServerServiceRequest**

*Name* ServerServiceRequest\_{ArbName}\_{PortName} (draft)

<span id="page-84-6"></span>**Tags:** atp.Status=draft

*Variation* –

ServerServiceSetStateRequest

*Type* [BswM\\_OfferModeEnum](#page-84-8)

**viceRequest\_{ArbName}\_{PortName}** d

*Comment* Interface for offering a service

<span id="page-84-2"></span>**8.7.6.1 BswM\_ClientModeRequestEnum**

*Name* BswM\_ClientModeRequestEnum (draft)

**Tags:** atp.Status=draft

**ClientModeRequestEnum** d

*Kind* Enumeration

*Variation* – *Available via* BswM.h

**ferModeEnum** d

c*[\(SRS\\_ModeMgm\\_09280\)](#page-23-0)*

*Kind* Enumeration

<span id="page-84-3"></span>**8.7.6.2 BswM\_OfferModeEnum**

*Name* BswM\_OfferModeEnum (draft)

*Variation* {ArbName}\_{PortName}

*IsService* true

*Data Elements*

c*[\(SRS\\_yyy\\_xxxxx\)](#page-23-1)*

<span id="page-84-1"></span>**8.7.6 ENUMs**

<span id="page-84-5"></span>**[SWS\_BSWM\_91009]**{DRAFT} **Definition of SenderReceiverInterface ServerSer-**

<span id="page-84-4"></span>**[SWS\_BSWM\_91006]**{DRAFT} **Definition of ImplementationDataType BswM\_**

<span id="page-84-9"></span>**[SWS\_BSWM\_91008]**{DRAFT} **Definition of ImplementationDataType BswM\_Of-**

<span id="page-84-8"></span>OFFER\_SERVICE 0x01 Service shall be offered 5

85 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

<span id="page-84-7"></span>REQUEST\_SERVICE 0x01 Service/Subscription requested/active

*Range* RELEASE\_SERVICE 0x00 Service/Subscription released

*Description* Enumeration for requesting subscription as well as querying the subscription state

*Range* STOPOFFER\_SERVICE 0x00 Service shall not be offered

nelRef

ChannelRef

ProtocolPort

SwitchPortGroupRef

DcmChannelRef

State / BswMEcuMRUNRequest

PortGroupIdx / BswMEthIf

NetworkMask / BswMJ1939

Network / BswMJ1939NmChannelRef, Node / BswMJ1939Nm

cRef

Ref

Ref

NodeRef

Ref

Ref

Ref

tion Network / BswMNmChannelRef

Ref

4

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

BswM\_NvM\_CurrentBlockMode BswMNvMRequest Block / BswMNvMBlockRef

86 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

BswMJ1939DcmBroadcast

BswM\_ComM\_CurrentPNCMode BswMComMPncRequest PNC / BswMComMPncRef

*Description* Enumeration for offering a service

<span id="page-85-0"></span>**8.8 API to Request Port Mappings**

BswM\_BswMPartitionRestarted BswMPartitionRestarted -

BswM\_ComM\_InitiateReset BswMComMInitiateReset -

BswM\_EcuM\_CurrentState BswMEcuMIndication -

Chg

Status

tion BswMNmCarWakeUpIndication -

BswM\_EcuM\_RequestedState BswMEcuMRUNRequestIndication

Notification BswMJ1939NmIndication

BswM\_Dcm\_ApplicationUpdated BswMDcmApplicationUpdated

*Variation* – *Available via* BswM.h

<span id="page-85-1"></span>**[SWS\_BswM\_00283]** d

BswM\_Dcm\_Communication-

BswM\_EthIf\_PortGroupLink

BswM\_J1939DcmBroadcast

BswM\_J1939Nm\_StateChange

BswM\_Nm\_CarWakeUpIndica-

BswM\_Nm\_StateChangeNotifi-

StateChg

Status

cation

c*()*

**Tags:** atp.Status=draft

Service

RequesterId

GroupRef

**API Request Port API / Config-parameter pairs** BswM\_NvM\_CurrentJobMode BswMNvMJobModeIndication MultiBlockRequest / BswMNvm

BswM\_RequestMode BswMGenericRequest requesting\_user / BswMMode

BswMSdClientServiceCurrent

BswMSdConsumedEventGroup

BswMSdEventHandlerCurrent

**Table 8.1: API to Request Port Mappings: This table describes which request port shall be triggered when an API is called. In addition, it describes which configuration param-**

87 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

State

State

**eter(s) correspond to which API parameter(s)**

CurrentState

BswM\_Sd\_ClientServiceCur-

BswM\_Sd\_ConsumedEvent

BswM\_Sd\_EventHandlerCur-

c*[\(SRS\\_ModeMgm\\_09228\)](#page-22-1)*

GroupCurrentState

rentState

rentState

AUTOSAR CP R23-11

SdClientServiceHandleId / BswMSdClientMethodsRef

SdConsumedEventGroupHandleId / BswMSdConsumedEvent

SdEventHandlerHandleId / BswMSdEventHandlerRef

«module» BswM

BSW Task (OS task or cyclic call)

Rte\_Read\_<p>\_<o>(Rte\_Instance, void) :Std\_ReturnType

**Figure 9.1: Deferred operation of BswM**

88 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

Rte\_Switch\_<p>\_<o>(Std\_ReturnType, Rte\_Instance,

BswM\_MainFunction()

<span id="page-87-0"></span>**9 Sequence diagrams**

Rte\_Write\_<p>\_<o>(Std\_ReturnType, Rte\_Instance, void)

Rte\_Feedback\_<p>\_<o>()

«SW-C» SWC

<span id="page-87-1"></span>**9.1 Deferred operation of BswM**

«module» Rte

loop cyclic task of BswM

Rte\_ModeType\_<M>)

AUTOSAR CP R23-11

ModeArbitration() BswActions()

«module» BSW Modules

ModeArbitration()

BSW\_Actions()

«module» BswM

During immediate operation the request from the SWC (data receive event) triggers the mode arbitration

runnable in the BswM.

**Figure 9.2: Immediate operation of BswM**

89 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

ModeArbitrationRunnable()

Rte\_Switch\_<p>\_<o>(Std\_ReturnType, Rte\_Instance,

<span id="page-88-0"></span>**9.2 Immediate operation of BswM**

«module» Rte

Rte\_ModeType\_<M>)

«SW-C» SWC

Rte\_Instance, void)

Rte\_Write\_<p>\_<o>(Std\_ReturnType,

AUTOSAR CP R23-11

«module» BSW Modules

<span id="page-89-0"></span>**10 Configuration specification**

BSW Mode Manager.

SWS\_BSWGeneral.

respective type.

<span id="page-89-3"></span>**10.2.1 BswM**

<span id="page-89-1"></span>**10.1 How to read this chapter**

<span id="page-89-2"></span>**10.2 Containers and configuration parameters**

of the parameters describe Chapter [7](#page-24-0) and Chapter [8.](#page-53-0)

**SWS Item [ECUC\_BswM\_01063]**

<span id="page-89-4"></span>**Module Name** BswM

**Post-Build Variant Support** true

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-89-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-89-2) specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in

The following chapters summarize all configuration parameters. The detailed meanings

Note for implementers: For some [BswMModeRequestSource](#page-101-1)s and [BswMAvail](#page-124-2)[ableActions](#page-124-2), a naming convention is used to map certain configuration parameter enumeration values with the underlying function parameter value used in the implementation. In this naming convention, the configuration parameter enumeration label is the same as the mapped function parameter enumeration label, but prefixed with "BSWM\_". For example: the [BswMEthIfSwitchPortGroupRequestMode](#page-136-2) value BSWM\_ETH\_MODE\_ACTIVE corresponds to the value of ETH\_MODE\_ACTIVE of the

**Description** Configuration of the BswM (Basic SW Mode Manager) module.

**Supported Config Variants** VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

90 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

Chapter [10.3](#page-167-1) specifies published information of the module BSW Mode Manager.

intend to leave Chapter [10.1](#page-89-1) in the specification to guarantee comprehension.

containers of the AUTOSAR BswM module. This container exists

parameters related to the mode arbitration functionality of the

parameters related to the mode control functionality of the BswM.

**Included Containers**

<span id="page-90-0"></span>**10.2.2 BswMConfig**

**Configuration Parameters**

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Included Containers**

**SWS Item [ECUC\_BswM\_00895]**

**SWS Item [ECUC\_BswM\_00984] Parameter Name** BswMPartitionRef **Parent Container** [BswMConfig](#page-90-1)

**Type** Reference to EcucPartition

**Container Name** BswMConfig **Parent Container** [BswM](#page-89-4)

**Container Name Multiplicity Scope / Dependency**

[BswMConfig](#page-90-1) 1..\* This container contains the configuration parameters and sub

[BswMGeneral](#page-161-1) 1 General configuration parameters of the Basic SW Mode

**Description** This container contains the configuration parameters and sub containers of the

**Description** This references the partition the BswM shall run inside.

**Container Name Multiplicity Scope / Dependency**

once per partition.

<span id="page-90-1"></span>AUTOSAR BswM module. This container exists once per partition.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

[BswMArbitration](#page-91-2) 1 This container includes all configuration sub-containers and

[BswMModeControl](#page-123-3) 1 This container includes all configuration sub-containers and

[BswMDataTypeMappingSets](#page-123-2) 0..1 Collection of references to DataTypeMappingSet.

BswM.

91 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

Manager.

<span id="page-91-2"></span>sent to the BswM. Basic Software Modules may send these events to the BswM by calling the corresponding BswM C-API

used for the mode arbitration. The logical expressions are built of a set of arguments and a logical operator. Each argument can either be a mode condition or a sub-expression to allow definition of more complex logical expressions. There may be an unlimited number of arguments in each logical expression. Note that the

(for example: BswM\_ComM\_InitiateReset()).

order of evaluation of the expressions is not defined.

used either by itself to form a rule or as a part of a logical

that is used to requests or indicate modes from/to the BswM. These interfaces are implemented as ports or as ordinary C-functions based upon if the request is made by an SW-C or a BSW module. There are different types of mode requests: 1. Mode requests from the SW-C:s 2. Mode Requests from other BSW modules such as the DCM. 3. State/mode indications from the RTE or other BSW modules such as the bus specific State

Note that the BswM treats all request and indications in the exact

rule. The rule either consists of a simple mode condition or a more complex logical expression. This container also references the action lists that shall be invoked when the rule is evaluated to

<span id="page-91-0"></span>**10.2.3 BswMArbitration**

**Configuration Parameters**

**Included Containers**

**SWS Item [ECUC\_BswM\_00801] Container Name** BswMArbitration **Parent Container** [BswMConfig](#page-90-1)

<span id="page-91-1"></span>**10.2.4 BswMLogicalExpression**

**SWS Item [ECUC\_BswM\_00808] Container Name** BswMLogicalExpression **Parent Container** [BswMArbitration](#page-91-2)

**Container Name Multiplicity Scope / Dependency**

**Description** This container includes all configuration sub-containers and parameters related to the mode arbitration functionality of the BswM.

[BswMEventRequestPort](#page-96-2) 0..\* Each instance of this container defines an event which can be

[BswMLogicalExpression](#page-91-3) 0..\* This container describes the logical expressions that can be

[BswMModeCondition](#page-93-8) 0..\* This container describes the BswM mode conditions that can be

expression. [BswMModeRequestPort](#page-97-1) 0..\* Each instance of this container defines a mode request interface

Managers.

same way.

True or False.

arbitration. The logical expressions are built of a set of arguments and a logical operator. Each argument can either be a mode condition or a sub-expression to allow definition of more complex logical expressions. There may be an unlimited number of arguments in each logical expression. Note that the order of evaluation of the

[BswMRule](#page-120-2) 0..\* Each instance of this container describes a BswM arbitration

**Description** This container describes the logical expressions that can be used for the mode

<span id="page-91-3"></span>5

92 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

expressions is not defined.

VARIANT-LINK-TIME, VARIANT-POST-BUILD

VARIANT-POST-BUILD

VARIANT-POST-BUILD

VARIANT-POST-BUILD

4

**Description** This parameter specifies the logical operator to be used in the logical expression. If the

**Link time** –

**Post-build time** –

BSWM\_AND – BSWM\_NAND – BSWM\_NOT – BSWM\_OR –

BSWM\_XOR –

**Post-build time** –

**Post-build time** –

**Description** This is a choice reference either to a mode condition or a sub-expression.

**Type** Choice reference to [ [BswMLogicalExpression,](#page-91-3) [BswMModeCondition](#page-93-8) ]

**Post-build time** – **Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

93 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

**Pre-compile time** X VARIANT-PRE-COMPILE,

<span id="page-92-0"></span>logical operator is set to something other than BSWM\_NOT, and the expression only

consists of a single condition, then this parameter will have no effect.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

<span id="page-92-1"></span>In case the BswMLogicalExpression.BswMLogicalOperator equals BSWM\_NAND only two operands are supported. In case the BswMLogicalExpression.BswMLogical

Operator equals BSWM\_NOT only one operand is supported.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Post-Build Variant Multiplicity** false

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1..\*

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**SWS Item [ECUC\_BswM\_00820] Parameter Name** BswMArgumentRef **Parent Container** [BswMLogicalExpression](#page-91-3)

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_BswM\_00814] Parameter Name** BswMLogicalOperator **Parent Container** [BswMLogicalExpression](#page-91-3)

**Type** EcucEnumerationParamDef

**Multiplicity Configuration Class**

**Configuration Parameters**

**Range**

VARIANT-POST-BUILD

4

<span id="page-93-1"></span>**[SWS\_BswM\_00242]** dThe BswM shall reject configurations where a [BswMLogical-](#page-91-3)[Expression](#page-91-3) has a [BswMLogicalOperator](#page-92-0) equal to BSWM\_NAND and its number

<span id="page-93-2"></span>**[SWS\_BswM\_00243]** dThe BswM shall reject configurations where a [BswMLogical-](#page-91-3)[Expression](#page-91-3) has a [BswMLogicalOperator](#page-92-0) equal to BSWM\_NOT and its number of

<span id="page-93-3"></span>**[SWS\_BswM\_00244]** dThe BswM shall implement BSWM\_XOR to evaluate to TRUE if an odd number of its arguments is TRUE, and evaluate to FALSE if an even number

<span id="page-93-4"></span>**[SWS\_BswM\_00245]** dThe BswM shall implement BSWM\_AND to evaluate to TRUE if all of its arguments are TRUE, and evaluate to FALSE if at least one of its arguments

<span id="page-93-5"></span>**[SWS\_BswM\_00246]** dThe BswM shall implement BSWM\_NAND to evaluate to FALSE if all of its arguments are TRUE, and evaluate to TRUE if at least one of its

<span id="page-93-6"></span>**[SWS\_BswM\_00247]** dThe BswM shall implement BSWM\_OR to evaluate to FALSE if all of its arguments are FALSE, and evaluate to TRUE if at least one of its arguments

<span id="page-93-7"></span>**[SWS\_BswM\_00248]** dThe BswM shall implement BSWM\_NOT to evaluate to FALSE if its argument is TRUE, and evaluate to TRUE if its argument is FALSE.c*[\(SRS\\_-](#page-22-0)*

**Description** This container describes the BswM mode conditions that can be used either by itself to form a rule or as a part of a logical expression.

5

94 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

**Link time** –

<span id="page-93-8"></span>**Pre-compile time** X VARIANT-PRE-COMPILE,

VARIANT-LINK-TIME, VARIANT-POST-BUILD

**Post-build time** –

**Scope / Dependency** scope: local

is FALSE.c*[\(SRS\\_ModeMgm\\_09180\)](#page-22-0)*

is TRUE.c*[\(SRS\\_ModeMgm\\_09180\)](#page-22-0)*

<span id="page-93-0"></span>**10.2.5 BswMModeCondition**

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**SWS Item [ECUC\_BswM\_00807] Container Name** BswMModeCondition **Parent Container** [BswMArbitration](#page-91-2)

*[ModeMgm\\_09180\)](#page-22-0)*

of [BswMArgumentRef](#page-92-1)s is not two.c*[\(SRS\\_BSW\\_00167\)](#page-20-1)*

[BswMArgumentRef](#page-92-1)s is not one.c*[\(SRS\\_BSW\\_00167\)](#page-20-1)*

of its arguments is TRUE.c*[\(SRS\\_ModeMgm\\_09180\)](#page-22-0)*

arguments is FALSE.c*[\(SRS\\_ModeMgm\\_09180\)](#page-22-0)*

**No Included Containers**

**Link time** X VARIANT-LINK-TIME,

<span id="page-94-1"></span>4

**Description** This parameter specifies what kind of comparison that is made for the evaluation of the

MConditionValue for equality or not-equality.

BSWM\_EQUALS – BSWM\_EQUALS\_NOT – BSWM\_EVENT\_IS\_CLEARED –

BSWM\_EVENT\_IS\_SET –

<span id="page-94-2"></span>**Post-build time** –

**Description** This parameter references either a mode request port or an event request port.

**Type** Choice reference to [ [BswMEventRequestPort,](#page-96-2) [BswMModeRequestPort](#page-97-1) ]

**Post-build time** –

[BswMConditionValue](#page-95-2) 0..1 This container holds the parameters and references necessary

<span id="page-94-0"></span>**[SWS\_BswM\_00256] Configuration constraint for mode request comparisons and event request checking** dThe BswM shall reject configurations where [BswM-](#page-94-1)[ConditionType](#page-94-1) BSWM\_EQUALS or BSWM\_EQUALS\_NOT are configured in conjunction with a [BswMEventRequestPort](#page-96-2) port referenced by the [BswMCondi](#page-94-2)[tionMode](#page-94-2). The BswM shall reject configurations where [BswMConditionType](#page-94-1)

95 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

compared to.

For BSWM\_EQUALS and BSWM\_EQUALS\_NOT, the BswMModeRequestPort port referenced by BswMConditionMode is compared with the value configured in Bsw

For BSWM\_EVENT\_IS\_SET and BSWM\_EVENT\_IS\_CLEARED, the BswMEvent RequestPort port referenced by BswMConditionMode is checked for being set or

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

VARIANT-POST-BUILD

VARIANT-POST-BUILD

to identify the mode type and the value that the mode request is

**Post-build time** –

mode condition.

cleared (not-set).

**Configuration Parameters**

**Multiplicity** 1

**Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Included Containers**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Container Name Multiplicity Scope / Dependency**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_BswM\_00821] Parameter Name** BswMConditionMode **Parent Container** [BswMModeCondition](#page-93-8)

**Value Configuration Class**

**Range**

**SWS Item [ECUC\_BswM\_00815] Parameter Name** BswMConditionType **Parent Container** [BswMModeCondition](#page-93-8)

**Type** EcucEnumerationParamDef

indication interface the mode is defined by a mode declaration. The mode declarations are defined in the SW-C Template and hence a foreign reference to the corresponding Mode

BSWM\_EVENT\_IS\_SET or BSWM\_EVENT\_IS\_CLEARED are configured in conjunction with a [BswMModeRequestPort](#page-97-1) port referenced by the [BswMConditionMode](#page-94-2).c

**Description** This container holds the parameters and references necessary to identify the mode

[BswMBswMode](#page-95-3) 0..1 This container defines the value of a mode in the BSW.

[BswMCompuScaleModeValue](#page-99-1) 0..1 This container contains parameters used to define a mode value. [BswMModeDeclaration](#page-96-3) 0..1 When the mode corresponds to a mode request or mode

**Description** This parameter contains the symbolic name (as a string) of a certain mode/state that can be requested/indicated by the BSW modules.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

5

96 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

**Value Configuration Class Pre-compile time** X All Variants

<span id="page-95-2"></span>type and the value that the mode request is compared to.

<span id="page-95-3"></span>Declaration is used.

*[\(SRS\\_BSW\\_00167,](#page-20-1) [SRS\\_ModeMgm\\_09177\)](#page-21-0)*

**SWS Item [ECUC\_BswM\_00816] Choice Container Name** BswMConditionValue **Parent Container** [BswMModeCondition](#page-93-8)

**SWS Item [ECUC\_BswM\_00869] Container Name** BswMBswMode **Parent Container** [BswMConditionValue](#page-95-2)

**SWS Item [ECUC\_BswM\_00866] Parameter Name** BswMBswRequestedMode

**Parent Container** [BswMBswMode](#page-95-3)

**Type** EcucStringParamDef

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Container Name Multiplicity Scope / Dependency**

**Description** This container defines the value of a mode in the BSW.

<span id="page-95-0"></span>**10.2.6 BswMConditionValue**

**Container Choices**

<span id="page-95-1"></span>**10.2.7 BswMBswMode**

**Configuration Parameters**

4

**Description** When the mode corresponds to a mode request or mode indication interface the mode

**Description** This is a foreign reference to the Mode Declaration used for the mode requests corresponding to this condition.

**Post-build time** –

**Description** Each instance of this container defines an event which can be sent to the BswM. Basic

<span id="page-96-2"></span>5

97 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

BswM C-API (for example: BswM\_ComM\_InitiateReset()).

<span id="page-96-3"></span>is defined by a mode declaration. The mode declarations are defined in the SW-C Template and hence a foreign reference to the corresponding Mode Declaration is

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

Software Modules may send these events to the BswM by calling the corresponding

VARIANT-POST-BUILD

**Link time** – **Post-build time** –

**Scope / Dependency** scope: local

<span id="page-96-0"></span>**10.2.8 BswMModeDeclaration**

**SWS Item [ECUC\_BswM\_00868] Container Name** BswMModeDeclaration **Parent Container** [BswMConditionValue](#page-95-2)

**SWS Item [ECUC\_BswM\_00864] Parameter Name** BswMModeValueRef **Parent Container** [BswMModeDeclaration](#page-96-3)

used.

**Type** Foreign reference to MODE-DECLARATION

**No Included Containers**

**Configuration Parameters**

**Value Configuration Class**

**No Included Containers**

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-96-1"></span>**10.2.9 BswMEventRequestPort**

**Post-Build Variant Multiplicity** false

**SWS Item [ECUC\_BswM\_01052] Container Name** BswMEventRequestPort **Parent Container** [BswMArbitration](#page-91-2)

<span id="page-97-2"></span>VARIANT-LINK-TIME, VARIANT-POST-BUILD

VARIANT-POST-BUILD

The sender of the event can be another BSW Module, such as

VARIANT-LINK-TIME, VARIANT-POST-BUILD

<span id="page-97-1"></span>requests or indicate modes from/to the BswM. These interfaces are implemented as ports or as ordinary C-functions based upon if the request is made by an SW-C or a BSW module. There are different types of mode requests: 1. Mode requests from the SW-C:s 2. Mode Requests from other BSW modules such as the DCM. 3. State/mode indications from the RTE or other BSW modules such as the bus specific State

Note that the BswM treats all request and indications in the exact same way.

**Pre-compile time** X VARIANT-PRE-COMPILE,

4

**Link time** –

**Post-build time** –

**Description** This parameter defines if the processing of the mode arbitration shall be done

processing of the main function of BswM.

BSWM\_IMMEDIATE –

**Post-build time** –

[BswMEventRequestSource](#page-100-2) 1 This choice container specifies the source of the event request.

**Description** Each instance of this container defines a mode request interface that is used to

**Link time** –

5

98 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

ComM.

**Multiplicity Configuration Class**

**Configuration Parameters**

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-97-0"></span>**10.2.10 BswMModeRequestPort**

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**SWS Item [ECUC\_BswM\_00805] Container Name** BswMModeRequestPort **Parent Container** [BswMArbitration](#page-91-2)

**Value Configuration Class**

**Included Containers**

**SWS Item [ECUC\_BswM\_01056] Parameter Name** BswMEventRequestProcessing **Parent Container** [BswMEventRequestPort](#page-96-2)

**Type** EcucEnumerationParamDef

**Range** BSWM\_DEFERRED –

**Container Name Multiplicity Scope / Dependency**

Managers.

**Pre-compile time** X VARIANT-PRE-COMPILE,

immediately when an event request is received or if it shall be deferred to the

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

VARIANT-POST-BUILD

M for the corresponding mode request after initialization. The initial mode value is defined by configuring either BswMBsw ModeInitValue or BswMCompuScaleModeValue. This container

or state/mode indication. The requester of a mode can be both SW-C:s and other BSW Modules, such as the bus specific State

immediately when a mode request is received or if it shall be deferred to the processing

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

<span id="page-98-1"></span>4

**Post-build time** –

**Description** This parameter defines if the processing of the mode arbitration shall be done

BSWM\_IMMEDIATE –

**Post-build time** –

[BswMModeInitValue](#page-98-2) 0..1 This container defines the initial mode value that is used by Bsw

is optional. [BswMModeRequestSource](#page-101-1) 1 This choice container specifies the source of the mode request

Managers.

**Description** This container defines the initial mode value that is used by BswM for the corresponding

**Description** This parameter defines the initial mode value that is used by BswM for the

corresponding mode request after initialization.

<span id="page-98-3"></span>5

99 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

<span id="page-98-2"></span>mode request after initialization. The initial mode value is defined by configuring either BswMBswModeInitValue or BswMCompuScaleModeValue. This container is optional.

of the main function of BswM.

**Configuration Parameters**

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-98-0"></span>**10.2.11 BswMModeInitValue**

**Multiplicity** 0..1

**Configuration Parameters**

**SWS Item [ECUC\_BswM\_00928] Container Name** BswMModeInitValue **Parent Container** [BswMModeRequestPort](#page-97-1)

**SWS Item [ECUC\_BswM\_00932] Parameter Name** BswMBswModeInitValue **Parent Container** [BswMModeInitValue](#page-98-2)

**Value Configuration Class**

**Included Containers**

**SWS Item [ECUC\_BswM\_00822] Parameter Name** BswMRequestProcessing **Parent Container** [BswMModeRequestPort](#page-97-1)

**Type** EcucEnumerationParamDef

**Range** BSWM\_DEFERRED –

**Container Name Multiplicity Scope / Dependency**

4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

[BswMCompuScaleModeValue](#page-99-1) 0..1 This container contains parameters used to define a mode value.

**Type** EcucStringParamDef

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

<span id="page-99-0"></span>**10.2.12 BswMCompuScaleModeValue**

**SWS Item [ECUC\_BswM\_01039] Container Name** BswMCompuScaleModeValue

**SWS Item [ECUC\_BswM\_01041] Parameter Name** BswMCompuConstText **Parent Container** [BswMCompuScaleModeValue](#page-99-1)

**Type** EcucStringParamDef

**Scope / Dependency** scope: local

**SWS Item [ECUC\_BswM\_01040] Parameter Name** BswMCompuMethodRef **Parent Container** [BswMCompuScaleModeValue](#page-99-1)

**Container Name Multiplicity Scope / Dependency**

**Parent Container** [BswMConditionValue,](#page-95-2) [BswMModeInitValue](#page-98-2)

**Description** This container contains parameters used to define a mode value.

**Description** The value of this parameter shall match the VT member of a CompuConst defined

**Link time** –

**Post-build time** –

<span id="page-99-2"></span>5

100 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

<span id="page-99-1"></span>within the referenced CompuMethod (BswMCompuMethodRef). The interval value of

the corresponding CompuScale shall be used as the mode request value.

**Pre-compile time** X All Variants

**Value Configuration Class**

**Included Containers**

**Configuration Parameters**

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Value** false

**Value Configuration Class**

4

**Pre-compile time** X All Variants

**Description** This is a foreign reference to the CompuMethod used for mode requests.

**Link time** –

**Post-build time** –

<span id="page-100-1"></span>**[SWS\_BswM\_CONSTR\_00002]** dThe value of CompuMethod.category referenced by the foreign reference of [BswMCompuMethodRef](#page-99-2) shall be TEXTTABLE.c*[\(SRS\\_BSW\\_-](#page-20-1)*

**Description** This choice container specifies the source of the event request. The sender of the event can be another BSW Module, such as ComM.

[BswMComMInitiateReset](#page-104-3) 0..1 This is an indication from the ComM to signal a shutdown.

[BswMNmCarWakeUpIndication](#page-113-2) 0..1 This is an indication of a CarWakeup from the Nm.

[BswMModeSwitchErrorEvent](#page-112-2) 0..1 This is a notification that an error occurred because the partition

[BswMPartitionRestarted](#page-115-2) 0..1 This is a notification that an error occured because the partition

[BswMSwitchAckNotification](#page-119-3) 0..1 This is a notification that a mode transition has been completed.

101 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

the particular partition.

0..1 This is a request to update application data from the DCM. This

<span id="page-100-2"></span>container does not contain any parameters since there are no further configuration needed for this type of request.

containing mode users of the referenced PPort was restarted by the RTE. Because the Mode Machine Instance holding the current mode can reside on that terminated partition, the Mode Manager has to be informed about the loss of this partition.

containing the BswM was restarted by the RTE. The Mode Users may lie in another (still running) partition. So the BswM has to be informed that the start of its partition is no normal startup but a restart of a single partition. This information can be used inside the Rules. This notification has to be used by the Restart Task of

**Type** Foreign reference to COMPU-METHOD

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Container Choices**

[Indication](#page-104-4)

[BswMDcmApplicationUpdated](#page-104-4)

*[00167\)](#page-20-1)*

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-100-0"></span>**10.2.13 BswMEventRequestSource**

**SWS Item [ECUC\_BswM\_01053] Choice Container Name** BswMEventRequestSource **Parent Container** [BswMEventRequestPort](#page-96-2)

**Container Name Multiplicity Scope / Dependency**

<span id="page-101-1"></span>indication. The requester of a mode can be both SW-C:s and other BSW Modules,

channel in the Communication Manager.

Communication Manager.

Manager wakeup source.

resource managers).

triggered via DM13.

management module.

for a specific LIN Interface.

interface switch port group has changed.

Network Cluster in the Communication Manager.

State Manager. This container does not contain any parameters since there are no further configuration needed for this type of

the list of standardized mode requesters (i.e. the different

corresponds to a call of the BswM\_LinTp\_RequestMode API.

identified via BswMNvmService. Possible values for this indication are the possible values of NvM\_RequestResultType.

<span id="page-101-0"></span>**10.2.14 BswMModeRequestSource**

**Container Choices**

**SWS Item [ECUC\_BswM\_00856] Choice Container Name** BswMModeRequestSource **Parent Container** [BswMModeRequestPort](#page-97-1)

**Container Name Multiplicity Scope / Dependency**

**Description** This choice container specifies the source of the mode request or state/mode

such as the bus specific State Managers.

[BswMBswModeNotification](#page-102-1) 0..1 This is a mode request source emanating from another BSW Module.

[BswMComMIndication](#page-103-3) 0..1 This is an indication of the current communication mode of a

[BswMComMPncRequest](#page-104-5) 0..1 This is a request of the current communication mode of a Partial

[BswMEcuMIndication](#page-105-4) 0..1 This is a notification of the current operation mode of the ECU

[BswMEcuMWakeupSource](#page-106-3) 0..1 This is a notification of the current state of an ECU State

[BswMEthIfPortGroupLinkStateChg](#page-107-2) 0..1 This is an indication from the EthIf if the link state of a Ethernet

[BswMEthSMIndication](#page-107-3) 0..1 This is an indication of the current state of the Ethernet State Manager.

[BswMFrSMIndication](#page-108-2) 0..1 This is an indication of the current state of the FlexRay State Manager. [BswMGenericRequest](#page-108-3) 0..1 This mode request originates from a requester that is not among

[BswMJ1939DcmBroadcastStatus](#page-109-2) 0..1 This is a notification of the desired broadcast status per network,

Manager. [BswMLinScheduleIndication](#page-111-1) 0..1 This is an indication of the currently active LIN Schedule Table

changed.

[BswMJ1939NmIndication](#page-110-2) 0..1 This is an indication of the current state of the J1939 network

[BswMLinSMIndication](#page-110-3) 0..1 This is an indication of the current state of the LIN State

[BswMLinTpModeRequest](#page-112-3) 0..1 This is a LinTp mode request from the LinIf. This port

[BswMNmStateChangeNotification](#page-114-2) 0..1 This is a notification from the Nm module that its state has

[BswMNvMJobModeIndication](#page-114-3) 0..1 Indicates the current status of the multiblock job. The job is

5

102 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

request. [BswMEcuMRUNRequestIndication](#page-106-2) 0..1 This is an indication of the current State of the RUN Request Protocol.

Manager.

[BswMCanSMIndication](#page-103-2) 0..1 This is an indication of the current state of the CAN State

[BswMDcmComModeRequest](#page-105-2) 0..1 The source of the mode request is the Diagnostic

status of the specified block. Possible Values are: NvM\_Request ResultType NVM\_REQ\_OK NVM\_REQ\_NOT\_OK NVM\_REQ\_ PENDING NVM\_REQ\_INTEGRITY\_FAILED NVM\_REQ\_ BLOCK\_SKIPPED NVM\_REQ\_NV\_INVALIDATED NVM\_REQ\_ CANCELED NVM\_REQ\_REDUNDANCY\_FAILED NVM\_REQ\_

mode request port can be in one of three modes (depending on

• BSWM\_TIMER\_STARTED (The timer has been started by an

VARIANT-POST-BUILD

• BSWM\_TIMER\_STOPPED (intial) (The timer has been

<span id="page-102-1"></span>• BSWM\_TIMER\_EXPIRED (The timer has expired)

4

[BswMNvMRequest](#page-115-3) 0..1 Via this Mode Request Source the NvM indicates the current

[BswMSdClientServiceCurrentState](#page-116-2) 0..1 Used by Service Discovery module to indicate current state of

[BswMSdEventHandlerCurrentState](#page-117-1) 0..1 Used by Service Discovery to indicate current status of the Event

[BswMSwcModeNotification](#page-118-3) 0..1 This is a mode switch notification associated with a RTE switch interface.

[BswMTimer](#page-120-3) 0..1 This is a timer which can be used for time dependent rules. This

action)

[BswMSoAdSoConModeChg](#page-118-2) 0..1 This is an indication of the current state of the SoAd.

[BswMSwcModeRequest](#page-119-4) 0..1 The source of the mode request is a SW Component.

**Description** This is a mode request source emanating from another BSW Module.

**Description** This is a foreign reference to the Mode Declaration Group Prototype.

**Type** Foreign reference to MODE-DECLARATION-GROUP-PROTOTYPE

**Post-build time** –

103 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

RESTORED\_FROM\_ROM

the Client Service (available/down).

Handler (requested/released).

Handler (requested/released).

the state of the timer):

stopped by an action)

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

0..1 Used by Service Discovery to indicate current status of the Event

**Container Name Multiplicity Scope / Dependency**

**Container Choices**

[BswMSdConsumedEventGroup](#page-116-3)

<span id="page-102-0"></span>**10.2.15 BswMBswModeNotification**

**Configuration Parameters**

**Value Configuration Class**

**No Included Containers**

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_BswM\_00926] Container Name** BswMBswModeNotification **Parent Container** [BswMModeRequestSource](#page-101-1)

**SWS Item [ECUC\_BswM\_00927]**

**Parent Container** [BswMBswModeNotification](#page-102-1)

**Parameter Name** BswMBswModeDeclarationGroupPrototypeRef

[CurrentState](#page-116-3)

VARIANT-POST-BUILD

VARIANT-POST-BUILD

<span id="page-103-0"></span>**10.2.16 BswMCanSMIndication**

**Configuration Parameters**

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**Value Configuration Class**

**No Included Containers**

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-103-1"></span>**10.2.17 BswMComMIndication**

**SWS Item [ECUC\_BswM\_00880] Container Name** BswMComMIndication **Parent Container** [BswMModeRequestSource](#page-101-1)

**SWS Item [ECUC\_BswM\_00883] Parameter Name** BswMComMChannelRef **Parent Container** [BswMComMIndication](#page-103-3)

**SWS Item [ECUC\_BswM\_00857] Container Name** BswMCanSMIndication **Parent Container** [BswMModeRequestSource](#page-101-1)

**SWS Item [ECUC\_BswM\_00870] Parameter Name** BswMCanSMChannelRef **Parent Container** [BswMCanSMIndication](#page-103-2)

**Type** Symbolic name reference to ComMChannel

**Description** This is an indication of the current state of the CAN State Manager.

**Description** This is a reference to the CAN channel handle that the mode request corresponds to.

**Post-build time** –

**Description** This is an indication of the current communication mode of a channel in the

**Description** This is a reference to the Communication Manager channel handle that the indication

**Post-build time** –

104 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

<span id="page-103-3"></span>Communication Manager.

corresponds to.

**Type** Symbolic name reference to ComMChannel

<span id="page-103-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

<span id="page-104-0"></span>**10.2.18 BswMComMInitiateReset**

<span id="page-104-1"></span>**10.2.19 BswMComMPncRequest**

**SWS Item [ECUC\_BswM\_00922] Container Name** BswMComMPncRequest **Parent Container** [BswMModeRequestSource](#page-101-1)

**SWS Item [ECUC\_BswM\_00924] Parameter Name** BswMComMPncRef **Parent Container** [BswMComMPncRequest](#page-104-5)

**Type** Symbolic name reference to ComMPnc

<span id="page-104-2"></span>**10.2.20 BswMDcmApplicationUpdatedIndication**

**Container Name** BswMDcmApplicationUpdatedIndication

request.

**SWS Item [ECUC\_BswM\_00925]**

**Parent Container** [BswMEventRequestSource](#page-100-2)

**Configuration Parameters**

**No Included Containers**

**Configuration Parameters**

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-104-3"></span>**SWS Item [ECUC\_BswM\_01014] Container Name** BswMComMInitiateReset **Parent Container** [BswMEventRequestSource](#page-100-2)

**Description** This is an indication from the ComM to signal a shutdown.

**Description** This is a request of the current communication mode of a Partial Network Cluster in the

**Description** This is a reference to the Communication Manager PNC handle of the Partial Network Cluster that the request corresponds to.

**Post-build time** –

**Description** This is a request to update application data from the DCM. This container does not

105 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

<span id="page-104-4"></span>contain any parameters since there are no further configuration needed for this type of

VARIANT-POST-BUILD

<span id="page-104-5"></span>Communication Manager.

**No Included Containers**

**Configuration Parameters**

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**No Included Containers**

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-105-1"></span>**10.2.22 BswMEcuMIndication**

**SWS Item [ECUC\_BswM\_01085] Container Name** BswMEcuMIndication **Parent Container** [BswMModeRequestSource](#page-101-1)

<span id="page-105-0"></span>**10.2.21 BswMDcmComModeRequest**

**SWS Item [ECUC\_BswM\_00863] Container Name** BswMDcmComModeRequest **Parent Container** [BswMModeRequestSource](#page-101-1)

**SWS Item [ECUC\_BswM\_00969] Parameter Name** BswMDcmComMChannelRef **Parent Container** [BswMDcmComModeRequest](#page-105-2)

**Description** The source of the mode request is the Diagnostic Communication Manager.

**Description** This is a reference from DcmModeRequest to the ComM channel that the indication

**Post-build time** –

**Description** This is a notification of the current operation mode of the ECU State Manager. This

106 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

needed for this type of request.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

<span id="page-105-4"></span>container does not contain any parameters since there are no further configuration

VARIANT-POST-BUILD

<span id="page-105-3"></span><span id="page-105-2"></span>corresponds to.

**Type** Symbolic name reference to ComMChannel

VARIANT-POST-BUILD

VARIANT-POST-BUILD

<span id="page-106-0"></span>**10.2.23 BswMEcuMRUNRequestIndication**

**Container Name** BswMEcuMRUNRequestIndication **Parent Container** [BswMModeRequestSource](#page-101-1)

**Parameter Name** BswMEcuMRUNRequestProtocolPort **Parent Container** [BswMEcuMRUNRequestIndication](#page-106-2)

RUN

**Description** This is an indication of the current State of the RUN Request Protocol.

**Description** Identifies the EcuM State which is related to the mode request.

<span id="page-106-2"></span>BSWM\_ECUM\_STATE\_POST\_

**Range** Port for POST\_RUN State of EcuM.

**Post-build time** –

**Description** This is a notification of the current state of an ECU State Manager wakeup source.

**Description** This is a reference to the ECU State Manager Wakeup Source that the indication

**Post-build time** –

5

107 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

<span id="page-106-3"></span>corresponds to.

**Type** Symbolic name reference to EcuMWakeupSource

BSWM\_ECUM\_STATE\_RUN Port for RUN State of EcuM.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**SWS Item [ECUC\_BswM\_01086]**

**SWS Item [ECUC\_BswM\_01087]**

**Type** EcucEnumerationParamDef

**Configuration Parameters**

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-106-1"></span>**10.2.24 BswMEcuMWakeupSource**

**SWS Item [ECUC\_BswM\_00904] Container Name** BswMEcuMWakeupSource **Parent Container** [BswMModeRequestSource](#page-101-1)

**SWS Item [ECUC\_BswM\_00905] Parameter Name** BswMEcuMWakeupSrcRef **Parent Container** [BswMEcuMWakeupSource](#page-106-3)

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**Value Configuration Class**

**Multiplicity** 1

**Post-Build Variant Value** false

4

**Description** This is an indication from the EthIf if the link state of a Ethernet interface switch port

**Description** This is a reference to the Ethernet Interface Switch Port Group that the indication

**Post-build time** –

**Description** This is an indication of the current state of the Ethernet State Manager.

**Description** This is a reference to the Ethernet channel handle that the mode request corresponds

<span id="page-107-3"></span>5

108 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

VARIANT-POST-BUILD

<span id="page-107-2"></span>group has changed.

corresponds to.

**Type** Symbolic name reference to EthIfSwitchPortGroup

**Scope / Dependency** scope: local

<span id="page-107-0"></span>**10.2.25 BswMEthIfPortGroupLinkStateChg**

**Container Name** BswMEthIfPortGroupLinkStateChg **Parent Container** [BswMModeRequestSource](#page-101-1)

**SWS Item [ECUC\_BswM\_01066]**

**SWS Item [ECUC\_BswM\_01067] Parameter Name** BswMEthIfSwitchPortGroupRef **Parent Container** [BswMEthIfPortGroupLinkStateChg](#page-107-2)

**No Included Containers**

**Configuration Parameters**

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

<span id="page-107-1"></span>**10.2.26 BswMEthSMIndication**

**SWS Item [ECUC\_BswM\_00860] Container Name** BswMEthSMIndication **Parent Container** [BswMModeRequestSource](#page-101-1)

**SWS Item [ECUC\_BswM\_00873] Parameter Name** BswMEthSMChannelRef **Parent Container** [BswMEthSMIndication](#page-107-3)

to.

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

VARIANT-POST-BUILD

VARIANT-POST-BUILD

4

<span id="page-108-2"></span>**Post-build time** –

**Description** This is an indication of the current state of the FlexRay State Manager.

**Description** This is a reference to the FlexRay Cluster handle that the mode request corresponds to.

**Post-build time** –

**Description** This mode request originates from a requester that is not among the list of

109 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

<span id="page-108-3"></span>standardized mode requesters (i.e. the different resource managers).

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-108-1"></span>**10.2.28 BswMGenericRequest**

**SWS Item [ECUC\_BswM\_00861] Container Name** BswMGenericRequest **Parent Container** [BswMModeRequestSource](#page-101-1)

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-108-0"></span>**10.2.27 BswMFrSMIndication**

**SWS Item [ECUC\_BswM\_00858] Container Name** BswMFrSMIndication **Parent Container** [BswMModeRequestSource](#page-101-1)

**SWS Item [ECUC\_BswM\_00872] Parameter Name** BswMFrSMChannelRef **Parent Container** [BswMFrSMIndication](#page-108-2)

**Type** Symbolic name reference to ComMChannel

**Type** Symbolic name reference to ComMChannel

**SWS Item [ECUC\_BswM\_00874] Parameter Name** BswMModeRequesterId **Parent Container** [BswMGenericRequest](#page-108-3)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**Value Configuration Class**

**No Included Containers**

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

greater than 15.c*[\(SRS\\_ModeMgm\\_09228\)](#page-22-1)*

**Range** 0 .. 65535

**Scope / Dependency** scope: local

<span id="page-109-0"></span>**10.2.29 BswMJ1939DcmBroadcastStatus**

**SWS Item [ECUC\_BswM\_00985]**

**SWS Item [ECUC\_BswM\_00988] Parameter Name** BswMJ1939DcmChannelRef **Parent Container** [BswMJ1939DcmBroadcastStatus](#page-109-2)

**Container Name** BswMJ1939DcmBroadcastStatus **Parent Container** [BswMModeRequestSource](#page-101-1)

**Type** Symbolic name reference to ComMChannel

**Description** This parameters identifies the different users of the generic mode request interface.

**Pre-compile time** X All Variants

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

<span id="page-109-2"></span>**Post-build time** –

**Description** This is a notification of the desired broadcast status per network, triggered via DM13.

**Description** Reference to the communication channel which is affected by this mode request.

**Post-build time** –

<span id="page-109-1"></span>**[SWS\_BswM\_00250]** dSince NetworkMask (in the [BswM\\_-](#page-66-6) [J1939DcmBroadcastStatus](#page-66-6) API) is 16 bits wide, the BswM shall reject configurations where the ComMChannel.ComMChannelId referenced by a [BswMJ1939DcmBroadcastStatus](#page-109-2).[BswMJ1939DcmChannelRef](#page-109-3) parameter is

110 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

<span id="page-109-3"></span>VARIANT-POST-BUILD

VARIANT-POST-BUILD

VARIANT-POST-BUILD

<span id="page-110-0"></span>**10.2.30 BswMJ1939NmIndication**

**Configuration Parameters**

**Value Configuration Class**

**Multiplicity** 1

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-110-1"></span>**10.2.31 BswMLinSMIndication**

**SWS Item [ECUC\_BswM\_00859] Container Name** BswMLinSMIndication **Parent Container** [BswMModeRequestSource](#page-101-1)

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_BswM\_00997] Parameter Name** BswMJ1939NmNodeRef **Parent Container** [BswMJ1939NmIndication](#page-110-2)

**SWS Item [ECUC\_BswM\_00966] Container Name** BswMJ1939NmIndication **Parent Container** [BswMModeRequestSource](#page-101-1)

**SWS Item [ECUC\_BswM\_00967] Parameter Name** BswMJ1939NmChannelRef **Parent Container** [BswMJ1939NmIndication](#page-110-2)

<span id="page-110-2"></span>to.

**Type** Symbolic name reference to ComMChannel

**Type** Symbolic name reference to J1939NmNode

**Description** This is an indication of the current state of the J1939 network management module.

**Description** This is a reference to the J1939Nm channel handle that the mode request corresponds

**Post-build time** –

**Description** This is a reference to the node that the mode request corresponds to.

<span id="page-110-3"></span>**Post-build time** –

**Description** This is an indication of the current state of the LIN State Manager.

111 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

VARIANT-POST-BUILD

**SWS Item [ECUC\_BswM\_00871] Parameter Name** BswMLinSMChannelRef **Parent Container** [BswMLinSMIndication](#page-110-3)

**Type** Symbolic name reference to ComMChannel

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**Value Configuration Class**

**Multiplicity** 1

**Post-Build Variant Value** true

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item [ECUC\_BswM\_01028] Parameter Name** BswMLinSMChannelRef **Parent Container** [BswMLinScheduleIndication](#page-111-1)

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-111-0"></span>**10.2.32 BswMLinScheduleIndication**

**SWS Item [ECUC\_BswM\_00885] Container Name** BswMLinScheduleIndication **Parent Container** [BswMModeRequestSource](#page-101-1)

**SWS Item [ECUC\_BswM\_00886] Parameter Name** BswMLinScheduleRef **Parent Container** [BswMLinScheduleIndication](#page-111-1)

<span id="page-111-1"></span>Interface.

corresponds to.

**Type** Symbolic name reference to LinSMSchedule

**Type** Symbolic name reference to ComMChannel

**Description** This is a reference to the LIN channel handle that the mode request corresponds to.

**Post-build time** –

**Description** This is an indication of the currently active LIN Schedule Table for a specific LIN

**Description** This is a reference to the LIN Schedule Table handle that the mode request

**Description** This is a reference to the LIN channel handle that the mode request corresponds to.

5

112 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME

4

**Description** This is a LinTp mode request from the LinIf. This port corresponds to a call of the Bsw

**Description** This is a reference to the LIN Interface Channel that the mode request corresponds to.

**Post-build time** –

**Description** This is a notification that an error occurred because the partition containing mode users

<span id="page-112-4"></span>5

113 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

Manager has to be informed about the loss of this partition.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

<span id="page-112-2"></span>of the referenced PPort was restarted by the RTE. Because the Mode Machine Instance holding the current mode can reside on that terminated partition, the Mode

VARIANT-POST-BUILD

<span id="page-112-3"></span>M\_LinTp\_RequestMode API.

**Scope / Dependency** scope: local

<span id="page-112-0"></span>**10.2.33 BswMLinTpModeRequest**

**SWS Item [ECUC\_BswM\_00914] Container Name** BswMLinTpModeRequest **Parent Container** [BswMModeRequestSource](#page-101-1)

**SWS Item [ECUC\_BswM\_00915] Parameter Name** BswMLinTpChannelRef **Parent Container** [BswMLinTpModeRequest](#page-112-3)

**Type** Symbolic name reference to ComMChannel

**No Included Containers**

**Configuration Parameters**

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-112-1"></span>**10.2.34 BswMModeSwitchErrorEvent**

**SWS Item [ECUC\_BswM\_00990] Container Name** BswMModeSwitchErrorEvent **Parent Container** [BswMEventRequestSource](#page-100-2)

**SWS Item [ECUC\_BswM\_01030] Parameter Name** BswMRteSwitchPortRef **Parent Container** [BswMModeSwitchErrorEvent](#page-112-2)

**Post-build time** X VARIANT-POST-BUILD

VARIANT-POST-BUILD

4

**Post-build time** –

<span id="page-113-1"></span>**[SWS\_BswM\_00259]** d[BswMModeSwitchErrorEvent](#page-112-2) specifies a SwcMode-ManagerErrorEvent, which the BswM shall create in its SWCD. The ModeDeclarationGroupPrototype which is referenced by the SwcModeManager-ErrorEvent.modeGroup shall correspond to the one used by the ModeSwitchInterface which is referenced by the [BswMSwitchPort](#page-160-2) that is configured by the [BswMRteSwitchPortRef](#page-112-4) in [BswMModeSwitchErrorEvent](#page-112-2). The BswM shall create an associated runnable which will arbitrate the SwcModeManagerErrorEvent.c

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Description** This is a reference to the BswMSwitchPort.

**Type** Reference to [BswMSwitchPort](#page-160-2)

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

*[\(SRS\\_ModeMgm\\_09182\)](#page-22-4)*

**Configuration Parameters**

**Value Configuration Class**

**No Included Containers**

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-113-0"></span>**10.2.35 BswMNmCarWakeUpIndication**

**SWS Item [ECUC\_BswM\_01075]**

**SWS Item [ECUC\_BswM\_01049] Parameter Name** BswMNmChannelRef

**Container Name** BswMNmCarWakeUpIndication **Parent Container** [BswMEventRequestSource](#page-100-2)

**Parent Container** [BswMNmCarWakeUpIndication](#page-113-2)

**Type** Symbolic name reference to ComMChannel

**Description** This is an indication of a CarWakeup from the Nm.

**Description** This is a reference to the channel handle that the indication corresponds to.

**Post-build time** –

114 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

<span id="page-113-2"></span>VARIANT-POST-BUILD

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-114-2"></span>VARIANT-POST-BUILD

<span id="page-114-0"></span>**10.2.36 BswMNmStateChangeNotification**

**Container Name** BswMNmStateChangeNotification **Parent Container** [BswMModeRequestSource](#page-101-1)

**Parent Container** [BswMNmStateChangeNotification](#page-114-2)

**Type** Symbolic name reference to ComMChannel

**Description** This is a notification from the Nm module that its state has changed.

**Description** This is a reference to the channel handle that this notification corresponds to.

**Post-build time** –

**Description** Indicates the current status of the multiblock job. The job is identified via BswMNvm

5

115 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

<span id="page-114-3"></span>Service. Possible values for this indication are the possible values of NvM\_Request

NvmCancelWriteAll corresponds to multi block service NvM\_Cancel WriteAll NvmFirstInitAll corresponds to multi block service NvM\_FirstInit All NvmReadAll corresponds to multi block service NvM\_ReadAll

NvmValidateAll corresponds to multi block service NvM\_Validate All

**SWS Item [ECUC\_BswM\_01081]**

**SWS Item [ECUC\_BswM\_01082] Parameter Name** BswMNmChannelRef

**Configuration Parameters**

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**Range**

**Multiplicity** 1

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-114-1"></span>**10.2.37 BswMNvMJobModeIndication**

**SWS Item [ECUC\_BswM\_00956] Container Name** BswMNvMJobModeIndication **Parent Container** [BswMModeRequestSource](#page-101-1)

**SWS Item [ECUC\_BswM\_00957] Parameter Name** BswMNvmService

**Parent Container** [BswMNvMJobModeIndication](#page-114-3)

**Type** EcucEnumerationParamDef

ResultType.

**Description** Identifies the Nvm job which is related to the mode request.

VARIANT-POST-BUILD

VARIANT-POST-BUILD

NvmWriteAll corresponds to multi block service NvM\_WriteAll

<span id="page-115-3"></span>block. Possible Values are: NvM\_RequestResultType NVM\_REQ\_OK NVM\_REQ\_ NOT\_OK NVM\_REQ\_PENDING NVM\_REQ\_INTEGRITY\_FAILED NVM\_REQ\_ BLOCK\_SKIPPED NVM\_REQ\_NV\_INVALIDATED NVM\_REQ\_CANCELED NVM\_

REQ\_REDUNDANCY\_FAILED NVM\_REQ\_RESTORED\_FROM\_ROM

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

4

**Post-build time** –

**Description** Via this Mode Request Source the NvM indicates the current status of the specified

**Description** This is a reference to the NvM Block Descriptor that the request corresponds to.

**Post-build time** –

<span id="page-115-2"></span>5

116 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

**Type** Symbolic name reference to NvMBlockDescriptor

**Post-Build Variant Value** false

<span id="page-115-0"></span>**10.2.38 BswMNvMRequest**

**SWS Item [ECUC\_BswM\_00890] Container Name** BswMNvMRequest

**SWS Item [ECUC\_BswM\_00891] Parameter Name** BswMNvMBlockRef **Parent Container** [BswMNvMRequest](#page-115-3)

**Parent Container** [BswMModeRequestSource](#page-101-1)

**Scope / Dependency** scope: local

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**Value Configuration Class**

**No Included Containers**

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-115-1"></span>**10.2.39 BswMPartitionRestarted**

**SWS Item [ECUC\_BswM\_00989] Container Name** BswMPartitionRestarted **Parent Container** [BswMEventRequestSource](#page-100-2)

was restarted by the RTE. The Mode Users may lie in another (still running) partition. So the BswM has to be informed that the start of its partition is no normal startup but a restart of a single partition. This information can be used inside the Rules. This notification has to be used by the Restart Task of the particular partition.

4 **Description** This is a notification that an error occured because the partition containing the BswM

**Description** Used by Service Discovery module to indicate current state of the Client Service

**Post-build time** –

**Description** Used by Service Discovery to indicate current status of the EventHandler (requested/

117 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

<span id="page-116-3"></span>VARIANT-POST-BUILD

**Configuration Parameters**

**No Included Containers**

**Configuration Parameters**

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_BswM\_01012]**

**Parent Container** [BswMModeRequestSource](#page-101-1)

<span id="page-116-0"></span>**10.2.40 BswMSdClientServiceCurrentState**

**Container Name** BswMSdClientServiceCurrentState **Parent Container** [BswMModeRequestSource](#page-101-1)

<span id="page-116-2"></span>(available/down).

**Description** This is a reference to a client service in the Sd module.

**Type** Symbolic name reference to SdClientService

<span id="page-116-1"></span>**10.2.41 BswMSdConsumedEventGroupCurrentState**

**Container Name** BswMSdConsumedEventGroupCurrentState

released).

**SWS Item [ECUC\_BswM\_01011]**

**SWS Item [ECUC\_BswM\_01009] Parameter Name** BswMSdClientMethodsRef **Parent Container** [BswMSdClientServiceCurrentState](#page-116-2)

VARIANT-POST-BUILD

VARIANT-POST-BUILD

**SWS Item [ECUC\_BswM\_01010]**

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**Value Configuration Class**

**No Included Containers**

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-117-0"></span>**10.2.42 BswMSdEventHandlerCurrentState**

**Container Name** BswMSdEventHandlerCurrentState **Parent Container** [BswMModeRequestSource](#page-101-1)

**Parent Container** [BswMSdEventHandlerCurrentState](#page-117-1)

<span id="page-117-1"></span>released).

module.

**Type** Symbolic name reference to SdEventHandler

**SWS Item [ECUC\_BswM\_01013]**

**SWS Item [ECUC\_BswM\_01008] Parameter Name** BswMSdEventHandlerRef

**Parameter Name** BswMSdConsumedEventGroupRef

**Parent Container** [BswMSdConsumedEventGroupCurrentState](#page-116-3)

module.

**Type** Symbolic name reference to SdConsumedEventGroup

**Description** This is a reference to an eventGroup that is defined within a client service in the Sd

**Post-build time** –

**Description** Used by Service Discovery to indicate current status of the EventHandler (requested/

**Description** This is a reference to an event handler that is defined within a server service in the Sd

**Post-build time** –

118 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

<span id="page-118-3"></span>VARIANT-POST-BUILD

VARIANT-POST-BUILD

<span id="page-118-0"></span>**10.2.43 BswMSoAdSoConModeChg**

**Post-Build Variant Multiplicity** false

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-118-1"></span>**10.2.44 BswMSwcModeNotification**

**SWS Item [ECUC\_BswM\_00892] Container Name** BswMSwcModeNotification **Parent Container** [BswMModeRequestSource](#page-101-1)

**SWS Item [ECUC\_BswM\_00893]**

**Parent Container** [BswMSwcModeNotification](#page-118-3)

**Configuration Parameters**

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**Value Configuration Class**

**No Included Containers**

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_BswM\_01091] Container Name** BswMSoAdSoConModeChg **Parent Container** [BswMModeRequestSource](#page-101-1)

**SWS Item [ECUC\_BswM\_01092] Parameter Name** BswMSoAdSocketIdRef **Parent Container** [BswMSoAdSoConModeChg](#page-118-2)

**Description** This is an indication of the current state of the SoAd.

**Type** Symbolic name reference to SoAdSocketConnection

**Description** This is a reference to the SoAd socket ID handle that the mode request corresponds to.

**Post-build time** –

**Description** This is a mode switch notification associated with a RTE switch interface.

**Parameter Name** BswMSwcModeNotificationModeDeclarationGroupPrototypeRef

**Description** This is a foreign reference to the ModeDeclarationGroupPrototype.

**Type** Foreign reference to MODE-DECLARATION-GROUP-PROTOTYPE

**Post-build time** –

119 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

<span id="page-118-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

<span id="page-119-0"></span>**10.2.45 BswMSwcModeRequest**

**Configuration Parameters**

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**Value Configuration Class**

**Multiplicity** 1

**Post-Build Variant Value** false

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

<span id="page-119-1"></span>**10.2.46 BswMSwitchAckNotification**

**SWS Item [ECUC\_BswM\_01083] Container Name** BswMSwitchAckNotification **Parent Container** [BswMEventRequestSource](#page-100-2)

**SWS Item [ECUC\_BswM\_01084] Parameter Name** BswMSwitchPortRef **Parent Container** [BswMSwitchAckNotification](#page-119-3)

**Type** Reference to [BswMSwitchPort](#page-160-2)

**SWS Item [ECUC\_BswM\_00862] Container Name** BswMSwcModeRequest **Parent Container** [BswMModeRequestSource](#page-101-1)

**SWS Item [ECUC\_BswM\_01046]**

**Parent Container** [BswMSwcModeRequest](#page-119-4)

**Description** The source of the mode request is a SW Component.

**Parameter Name** BswMSwcModeRequestVariableDataPrototypeRef

**Description** This is a reference to the VariableDataPrototype.

SenderReceiverInterface.c*[\(SRS\\_ModeMgm\\_09179\)](#page-21-2)*

**Type** Foreign reference to VARIABLE-DATA-PROTOTYPE

<span id="page-119-4"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-119-3"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

VARIANT-POST-BUILD

<span id="page-119-2"></span>**[SWS\_BswM\_00236]** dThe BswM shall only accept configurations where the VariableDataPrototype, which is referenced by a [BswMSwcModeRequest](#page-119-4), belongs to a

**Description** This is a notification that a mode transition has been completed.

**Description** References the switch port which will receive the notification.

**Post-build time** –

5

120 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

4

**[SWS\_BswM\_00284]** dFor [BswMSwitchAckNotification](#page-119-3), if the referenced [BswM-](#page-160-2)[SwitchPort](#page-160-2) is configured with [BswMModeSwitchInterfaceRef](#page-160-1) without a [BswM-](#page-160-3)[SchMModeDeclarationGroupRef](#page-160-3): This specifies a ModeSwitchedAckEvent, which the BswM shall create in its SWCD. The BswM shall create an associated runnable; the C definition of this runnable/schedulable entity shall arbitrate the ModeSwitchedAck-

**[SWS\_BswM\_00285]** dFor [BswMSwitchAckNotification](#page-119-3), if the referenced [BswM-](#page-160-2)[SwitchPort](#page-160-2) is configured with [BswMSchMModeDeclarationGroupRef](#page-160-3): This specifies a BswModeSwitchedAckEvent, which the BswM shall create in its BSWMD. The BswM shall create an associated runnable; the C definition of this runnable/schedula-

**Description** This is a timer which can be used for time dependent rules. This mode request port can

• BSWM\_TIMER\_EXPIRED (The timer has expired)

**Description** Each instance of this container describes a BswM arbitration rule. The rule either

5

121 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

evaluated to True or False.

**Multiplicity Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-120-3"></span>be in one of three modes (depending on the state of the timer):

• BSWM\_TIMER\_STOPPED (intial) (The timer has been stopped by an action)

<span id="page-120-2"></span>consists of a simple mode condition or a more complex logical expression. This container also references the action lists that shall be invoked when the rule is

**Link time** X VARIANT-LINK-TIME

• BSWM\_TIMER\_STARTED (The timer has been started by an action)

ble entity shall arbitrate the BswModeSwitchedAckEvent.c*()*

**SWS Item [ECUC\_BswM\_01058]**

**SWS Item [ECUC\_BswM\_00806]**

**Container Name** BswMRule **Parent Container** [BswMArbitration](#page-91-2)

**Post-Build Variant Multiplicity** true

**Parent Container** [BswMModeRequestSource](#page-101-1)

**Container Name** BswMTimer

**Scope / Dependency** scope: local

**No Included Containers**

<span id="page-120-0"></span>**10.2.47 BswMTimer**

**Configuration Parameters**

**No Included Containers**

<span id="page-120-1"></span>**10.2.48 BswMRule**

Event.c*()*

4

**Description** This parameter defines for its related Rule if the Rule is an Independent rule or a

**Post-build time** –

**Description** This parameter is a part of the reset/initialization behavior of BswM. Action lists are

as changed at the first evaluation of the rule after initialization.

initialization of the BswM.

the rule is evaluated to false.

the rule is evaluated to true.

<span id="page-121-3"></span><span id="page-121-2"></span>BSWM\_FALSE – BSWM\_TRUE –

<span id="page-121-1"></span>BSWM\_UNDEFINED –

**Post-build time** –

122 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

Subordinate rule;

another Rule).

or more Action Lists.

**Configuration Parameters**

**SWS Item [ECUC\_BswM\_00935] Parameter Name** BswMNestedExecutionOnly

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_BswM\_00888] Parameter Name** BswMRuleInitState **Parent Container** [BswMRule](#page-120-2)

**Type** EcucEnumerationParamDef

**Parent Container** [BswMRule](#page-120-2)

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Range**

**Post-build time** X VARIANT-POST-BUILD

false: an Independent rule, i.e. to be evaluated each time applicable (both as standalone Rule driven by its own BswMModeRequestSource and when referenced by

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

true: a Subordinated rule, to be evaluated ONLY as a result of being referenced in one

<span id="page-121-0"></span>executed when the result of a rule evaluation have changed since the last evaluation. This parameter defines the "previous evaluation result" of a rule to be used after

If this parameter is set to BSWM\_UNDEFINED, the evaluation result is always treated

If this parameter is set to BSWM\_TRUE, the evaluation result is treated as changed if

If this parameter is set to BSWM\_FALSE, the evaluation result is treated as changed if

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

VARIANT-POST-BUILD

VARIANT-POST-BUILD

VARIANT-POST-BUILD

**SWS Item [ECUC\_BswM\_00819] Parameter Name** BswMRuleExpressionRef

**Type** Reference to [BswMLogicalExpression](#page-91-3)

False

**Description** This is a reference to the logical expression that is evaluated for each rule.

**Post-build time** –

**Description** This is a reference to the action list that shall be executed when the rule is evaluated to

**Description** This is a reference to the action list that shall be executed when the rule is evaluated to

123 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Parent Container** [BswMRule](#page-120-2)

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [BswMRule](#page-120-2)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [BswMRule](#page-120-2)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**SWS Item [ECUC\_BswM\_00817] Parameter Name** BswMRuleTrueActionList

**Type** Reference to [BswMActionList](#page-156-1)

True

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_BswM\_00818] Parameter Name** BswMRuleFalseActionList

**Type** Reference to [BswMActionList](#page-156-1)

VARIANT-POST-BUILD

VARIANT-POST-BUILD

<span id="page-123-0"></span>**10.2.49 BswMDataTypeMappingSets**

**Parent Container** [BswMConfig](#page-90-1)

**Multiplicity** 1..\*

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-123-1"></span>**10.2.50 BswMModeControl**

**SWS Item [ECUC\_BswM\_00802] Container Name** BswMModeControl **Parent Container** [BswMConfig](#page-90-1)

**Container Name Multiplicity Scope / Dependency**

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**Included Containers**

**Configuration Parameters**

**SWS Item [ECUC\_BswM\_00936] Container Name** BswMDataTypeMappingSets

**SWS Item [ECUC\_BswM\_00937] Parameter Name** BswMDataTypeMappingSetRef **Parent Container** [BswMDataTypeMappingSets](#page-123-2) **Description** Reference to DataTypeMappingSet.

**Description** Collection of references to DataTypeMappingSet.

**Type** Foreign reference to DATA-TYPE-MAPPING-SET

**Post-build time** –

**Post-build time** –

**Description** This container includes all configuration sub-containers and parameters related to the mode control functionality of the BswM.

[BswMAction](#page-124-3) 0..\* Each container of this type defines an action. These actions can

5

124 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

[BswMActionList](#page-156-1) 0..\* Each instance of this container defines an action list that is

<span id="page-123-3"></span>be part of one or several action lists.

also include other action lists.

invoked based on the BswM Rules. An action list contains a list of numbered action items to be processed. An action list can

<span id="page-123-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

utilize to send a mode request to a SW-C which is acting as a mode-manager. If this container is referenced by a BswMRte ModeRequest, the BswM shall create a corresponding PPort in

BswM. If BswMModeSwitchInterfaceRef is configured then a PPortPrototype is generated in the SWCD. If BswMSchMMode DeclarationGroupRef is configured then a ModeDeclaration GroupPrototype is generated in the ProvidedModeGroups of the BSWMD. If both BswMModeSwitchInterfaceRef and BswMSch MModeDeclarationGroupRef are configured then an SwcBsw SynchronizedModeGroupPrototype is also generated in the BSWMD (see Chapter 6.11 of the BSW Module Description Template SWS and EXP ModemanagementGuide)..

> VARIANT-LINK-TIME, VARIANT-POST-BUILD

4

[BswMRteModeRequestPort](#page-159-1) 0..\* This container defines a mode request port which the BswM may

[BswMSwitchPort](#page-160-2) 0..\* Represents an output mode-switch port to be generated by the

**Description** Each container of this type defines an action. These actions can be part of one or

**Link time** –

<span id="page-124-2"></span>**Post-build time** –

**Description** Choice container including the available actions to be used in the action lists.

125 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

[BswMAvailableActions](#page-124-2) 1 Choice container including the available actions to be used in the action lists.

**Pre-compile time** X VARIANT-PRE-COMPILE,

<span id="page-124-3"></span>several action lists.

**Container Name Multiplicity Scope / Dependency**

its service description.

**Container Name Multiplicity Scope / Dependency**

**Included Containers**

<span id="page-124-0"></span>**10.2.51 BswMAction**

**SWS Item [ECUC\_BswM\_00810]**

**Container Name** BswMAction **Parent Container** [BswMModeControl](#page-123-3)

**Post-Build Variant Multiplicity** false

<span id="page-124-1"></span>**10.2.52 BswMAvailableActions**

**Parent Container** [BswMAction](#page-124-3)

**SWS Item [ECUC\_BswM\_00826] Choice Container Name** BswMAvailableActions

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Containers**

which will be cleared (i.e. set to CLEAR state) when this action is

to block communication for a ComM Channel. ComM\_ CommunicationAllowed is called when this action is configured.

communication mode for a ComM Channel. ComM\_Limit ChannelToNoComMode is called when this action is configured.

Mode is called when this action is configured.

BswM and thus to start all affected EthSwtPorts.

The EthIf\_SwitchPortGroupRequestMode API is called when this

an exit from Flexray KeySlotOnlyMode. FrSM\_AllSlots is called

J1939 Diagnostic Communication Managers network state for a J1939 node. J1939Dcm\_SetState is called when this action is

J1939 Request Managers network state for a J1939 node. J1939Rm\_SetState is called when this action is configured.

schedule table. LinSM\_ScheduleRequest is called when this

The configuration for the "network" parameter can be accessed via the reference LinSMComMNetworkHandleRef contained in the parent container LinSMChannel of the container referenced

disabling of Network Management communication. Disabling of NM communication can be requested by DCM. Nm\_Enable Communication or Nm\_DisableCommunication is called when

0..1 This container includes all parameters related to requesting a mode for the EthIfSwtPortGroup.

0..1 This container defines the action to switch a BlockState of the

activation state of core Halt.

communication mode for a ComM User. ComM\_RequestCom

disabling of deadline monitoring for one or several PDUs in

**Container Choices**

[BswMEthIfSwitchPortGroup](#page-136-2)

BswMIdsMBlockStateChange

[RequestMode](#page-136-2)

Request

**Container Name Multiplicity Scope / Dependency**

[BswMClearEventRequest](#page-127-2) 0..1 This container contains a reference to a BswMEventRequestPort

[BswMComMModeLimitation](#page-128-1) 0..1 This container includes all parameters related to a limitation of

[BswMComMModeSwitch](#page-129-1) 0..1 This container includes all parameters related to a switch of

[BswMCoreHaltMode](#page-130-1) 0..1 This container includes all parameters related to a switch of the

[BswMDeadlineMonitoringControl](#page-131-1) 0..1 This container includes all parameters related to enabling and

[BswMEcuMGoDownHaltPoll](#page-133-2) 0..1 This container defines the action to trigger the EcuM\_GoDown

[BswMEcuMStateSwitch](#page-135-1) 0..1 This container defines the action to switch a State of the ECU

[BswMEthIfStartAllPorts](#page-136-3) 0..1 This container defines the action to call EthIf\_StartAllPorts from

[BswMFrSMAllSlots](#page-137-1) 0..1 This container includes all parameter(s) for the action to request

IdsM.

[BswMJ1939DcmStateSwitch](#page-138-1) 0..1 This container includes all parameters related to a switch of the

[BswMJ1939RmStateSwitch](#page-139-1) 0..1 This container includes all parameters related to a switch of the

[BswMLinScheduleSwitch](#page-140-1) 0..1 This container includes all parameters related to a switch of LIN

[BswMNMControl](#page-141-1) 0..1 This container includes all parameters related to enabling and

5

126 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

configured.

[BswMEcuMSelectShutdownTarget](#page-134-1) 0..1 This container defines the shutdown target.

COM. [BswMEcuMDriverInitListBswM](#page-132-1) 0..1 This container defines the action to trigger an EcuM driver

initialization list.

State Manager.

action is executed.

when this action is executed.

**Tags:** atp.Status=draft

action is configured.

by BswMLinScheduleRef.

this action is configured.

HaltPoll from BswM.

executed. [BswMComMAllowCom](#page-127-3) 0..1 This container includes all parameters for the action to allow or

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

[BswMPduGroupSwitch](#page-142-1) 0..1 This container includes references to the PDU groups that shall

[BswMPduRouterControl](#page-143-1) 0..1 This container includes all parameters related to enabling and

[BswMRteModeRequest](#page-145-1) 0..1 This container defines a mode request that the BswM may send

[BswMRteStart](#page-146-5) 0..1 This container defines the action to call the Rte\_Start from Bsw M. [BswMRteStop](#page-146-6) 0..1 This container defines the action to call the Rte\_Stop from Bsw M. [BswMRteSwitch](#page-146-7) 0..1 This container defines a mode switch indication that the BswM

[BswMSchMSwitch](#page-147-1) 0..1 This container defines a mode switch indication that the BswM

[BswMSdServiceGroupSwitch](#page-151-1) 0..1 This container includes references to the SdServiceGroups that

[BswMSetFirewallState](#page-152-1) 0..1 This container includes parameters for switching the state of the Firewall.

[BswMSwitchIPduMode](#page-153-3) 0..1 This container includes all parameters related to the selection of

[BswMTimerControl](#page-153-2) 0..1 This container includes all parameters for the action to start or to stop a timer. [BswMTriggerIPduSend](#page-155-3) 0..1 This container includes all parameters related to the triggering of

[BswMUserCallout](#page-155-2) 0..1 This container includes all details needed for a user defined

127 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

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

[BswMSdClientServiceMode](#page-148-1)

[BswMSdConsumedEventGroup](#page-149-1)

[BswMSdServerServiceMode](#page-150-1)

[Request](#page-148-1)

[Request](#page-150-1)

[ModeRequest](#page-149-1)

VARIANT-POST-BUILD

<span id="page-127-0"></span>**10.2.53 BswMClearEventRequest**

**Configuration Parameters**

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-127-1"></span>**10.2.54 BswMComMAllowCom**

**SWS Item [ECUC\_BswM\_00909] Container Name** BswMComMAllowCom **Parent Container** [BswMAvailableActions](#page-124-2)

**SWS Item [ECUC\_BswM\_00918] Parameter Name** BswMComAllowed **Parent Container** [BswMComMAllowCom](#page-127-3)

**Type** EcucBooleanParamDef

configured.

**SWS Item [ECUC\_BswM\_01054] Container Name** BswMClearEventRequest **Parent Container** [BswMAvailableActions](#page-124-2)

**SWS Item [ECUC\_BswM\_01055]**

**Parameter Name** BswMClearEventRequestPortRef **Parent Container** [BswMClearEventRequest](#page-127-2)

**Type** Reference to [BswMEventRequestPort](#page-96-2)

**Description** This container contains a reference to a BswMEventRequestPort which will be cleared (i.e. set to CLEAR state) when this action is executed.

**Description** This parameter references the BswMEventRequestPort which will be cleared.

**Post-build time** –

**Description** This container includes all parameters for the action to allow or to block communication

**Description** The parameter BswMComMAllowChannelRef refers to a channel which will allow or

CommunicationAllowed().

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

128 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

<span id="page-127-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

<span id="page-127-3"></span>for a ComM Channel. ComM\_CommunicationAllowed is called when this action is

block communication using the function ComM\_CommunicationAllowed(). This parameter corresponds to the parameter "Allowed" of the function ComM\_

VARIANT-POST-BUILD

VARIANT-POST-BUILD

VARIANT-POST-BUILD

4

**Description** This is a reference to the ComM Channel for which communication shall be allowed or

**Post-build time** –

**Post-build time** –

**Description** This container includes all parameters related to a limitation of communication mode

**Description** The function ComM\_LimitChannelToNoComMode() takes in this boolean parameter to limit the channel's com mode to no-com mode.

5

129 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-128-0"></span>**10.2.55 BswMComMModeLimitation**

**SWS Item [ECUC\_BswM\_00908] Container Name** BswMComMModeLimitation **Parent Container** [BswMAvailableActions](#page-124-2)

**SWS Item [ECUC\_BswM\_00910] Parameter Name** BswMComMLimitMode **Parent Container** [BswMComMModeLimitation](#page-128-1)

**Type** EcucBooleanParamDef

configured.

ChannelToNoComMode.

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

**SWS Item [ECUC\_BswM\_00912] Parameter Name** BswMComMAllowChannelRef **Parent Container** [BswMComMAllowCom](#page-127-3)

blocked.

**Type** Symbolic name reference to ComMChannel

CommunicationAllowed().

**Link time** X VARIANT-LINK-TIME,

This reference corresponds to the parameter "Channel" of the function ComM\_

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

<span id="page-128-1"></span>for a ComM Channel. ComM\_LimitChannelToNoComMode is called when this action is

This parameter corresponds to the parameter "Status" of the function ComM\_Limit

**Link time** X VARIANT-LINK-TIME,

VARIANT-POST-BUILD

VARIANT-POST-BUILD

4

**Description** This is a reference to the ComM channel for which the communication mode should be

This reference corresponds to the parameter "Channel" of the function ComM\_Limit

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

<span id="page-129-1"></span>ComM User. ComM\_RequestComMode is called when this action is configured.

This parameter corresponds to the parameter "ComMode" of the function ComM\_

–

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Post-build time** –

**Post-build time** –

**Description** This container includes all parameters related to a switch of communication mode for a

**Description** This parameter specifies if the requested communication mode.

RequestComMode.

BSWM\_COMM\_FULL\_ COMMUNICATION

BSWM\_COMM\_NO\_ COMMUNICATION

**Post-build time** –

5

130 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**Multiplicity** 1

**Post-Build Variant Value** false

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-129-0"></span>**10.2.56 BswMComMModeSwitch**

**SWS Item [ECUC\_BswM\_00831] Container Name** BswMComMModeSwitch **Parent Container** [BswMAvailableActions](#page-124-2)

**SWS Item [ECUC\_BswM\_00840] Parameter Name** BswMComMRequestedMode **Parent Container** [BswMComMModeSwitch](#page-129-1)

**Type** EcucEnumerationParamDef

**Range** –

**SWS Item [ECUC\_BswM\_00911] Parameter Name** BswMComMLimitChannelRef **Parent Container** [BswMComMModeLimitation](#page-128-1)

limited.

**Type** Symbolic name reference to ComMChannel

ChannelToNoComMode.

VARIANT-POST-BUILD

4

**Description** This is a reference to the ComM User that is associated to the Communication channel for which the communication mode should be requested.

**Post-build time** –

**Description** This container includes all parameters related to a switch of the activation state of core

**Description** Different possibilities are offered depending on the OS implementation and the CPU

**Pre-compile time** X All Variants

and subsequently different names.

**Link time** –

**Post-build time** –

131 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

HW. The HALT modes addressed by this parameter are defined as names (strings) in the OS implementation. Different implementation may implement different HALT modes

This reference corresponds to the parameter "User" of the function ComM\_Request

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Value** false

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-130-0"></span>**10.2.57 BswMCoreHaltMode**

**SWS Item [ECUC\_BswM\_00970] Container Name** BswMCoreHaltMode **Parent Container** [BswMAvailableActions](#page-124-2)

**SWS Item [ECUC\_BswM\_00972] Parameter Name** BswMCoreHaltActivationState

**Parent Container** [BswMCoreHaltMode](#page-130-1)

**Type** EcucStringParamDef

**Scope / Dependency** scope: local

<span id="page-130-1"></span>Halt.

**SWS Item [ECUC\_BswM\_00841] Parameter Name** BswMComMUserRef **Parent Container** [BswMComMModeSwitch](#page-129-1)

ComMode.

**Type** Symbolic name reference to ComMUser

<span id="page-131-1"></span>VARIANT-POST-BUILD

**SWS Item [ECUC\_BswM\_00971] Parameter Name** BswMTargetCoreRef **Parent Container** [BswMCoreHaltMode](#page-130-1)

**Type** Reference to EcucCoreDefinition

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item [ECUC\_BswM\_00851]**

**Parameter Name** BswMEnabledDMPduGroupRef **Parent Container** [BswMDeadlineMonitoringControl](#page-131-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-131-0"></span>**10.2.58 BswMDeadlineMonitoringControl**

**SWS Item [ECUC\_BswM\_00830]**

**Parent Container** [BswMAvailableActions](#page-124-2)

**SWS Item [ECUC\_BswM\_00852]**

**Parameter Name** BswMDisabledDMPduGroupRef **Parent Container** [BswMDeadlineMonitoringControl](#page-131-1)

**Type** Symbolic name reference to ComIPduGroup

**Container Name** BswMDeadlineMonitoringControl

**Description** This is a reference to the core on which the Core Halt process must be influenced.

**Post-build time** –

**Description** This container includes all parameters related to enabling and disabling of deadline monitoring for one or several PDUs in COM.

**Description** This is a reference to a PDU Group for which the Deadline Monitoring should be

Com\_DisableReceptionDM.

<span id="page-131-2"></span>disabled. This reference corresponds to the parameter "IpduGroupId" of the function

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-131-3"></span>5

132 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

enabled. This reference corresponds to the parameter "IpduGroupId" of the function

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

4

**[SWS\_BswM\_CONSTR\_00003]** dThe BswM shall reject configurations where a [BswMDeadlineMonitoringControl](#page-131-1) container has a [BswMDisabledDMP](#page-131-2)[duGroupRef](#page-131-2) and a [BswMEnabledDMPduGroupRef](#page-131-3) which reference the same PDU

**[SWS\_BswM\_00274]** dWhen a [BswMDeadlineMonitoringControl](#page-131-1) action is executed, the BswM shall call Com\_EnableReceptionDM for each [BswMEnabledDMP](#page-131-3)[duGroupRef](#page-131-3), and call Com\_DisableReceptionDM for each [BswMDisabledDMP-](#page-131-2)

Note: If a strict ordering of the calls to Com\_EnableReceptionDM, or Com\_- DisableReceptionDM is required, then this can be achieved by configuring individual actions ([BswMDeadlineMonitoringControl](#page-131-1), each with just a single

**Description** This container defines the action to trigger an EcuM driver initialization list.

the driver init list to be triggered.

**Description** This is a reference to the EcuM EcuMDriverInitListBswM container which represents

<span id="page-132-1"></span>5

133 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

[duGroupRef](#page-131-2). The ordering of these calls to Com is undefined.c*()*

BswM\*PduGroupRef) within an ordered action list.

<span id="page-132-0"></span>**10.2.59 BswMEcuMDriverInitListBswM**

**SWS Item [ECUC\_BswM\_01064] Container Name** BswMEcuMDriverInitListBswM **Parent Container** [BswMAvailableActions](#page-124-2)

**SWS Item [ECUC\_BswM\_01065]**

**Parameter Name** BswMEcuMDriverInitListBswMRef **Parent Container** [BswMEcuMDriverInitListBswM](#page-132-1)

**Configuration Parameters**

**Description** This is a reference to a PDU Group for which the Deadline Monitoring should be

Com\_EnableReceptionDM.

**Type** Symbolic name reference to ComIPduGroup

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

Group.c*()*

VARIANT-POST-BUILD

4

**Post-build time** –

The EcuM (flex) can be configured with driver initialization lists (EcuMDriverInitListB-

<span id="page-133-1"></span>**[SWS\_BswM\_00269]** dWhen a [BswMEcuMDriverInitListBswM](#page-132-1) action is executed, the BswM shall call the EcuM\_AL\_DriverInitBswM\_<EcuMDriverInitListBswM.short-

Name>(void) function which is provided by the EcuM.c*[\(SRS\\_ModeMgm\\_09180\)](#page-22-0)*

**Description** This container defines the action to trigger the EcuM\_GoDownHaltPoll from BswM.

**Post-build time** –

134 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

<span id="page-133-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**Value Configuration Class**

**No Included Containers**

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

swM) which may then be called by the BswM.

<span id="page-133-0"></span>**10.2.60 BswMEcuMGoDownHaltPoll**

**SWS Item [ECUC\_BswM\_00963] Container Name** BswMEcuMGoDownHaltPoll **Parent Container** [BswMAvailableActions](#page-124-2)

**SWS Item [ECUC\_BswM\_00964] Parameter Name** BswMEcuMUserIdRef **Parent Container** [BswMEcuMGoDownHaltPoll](#page-133-2)

**Description** This is a reference to a EcuM UserId.

**Type** Symbolic name reference to EcuMFlexUserConfig

**Type** Reference to EcuMDriverInitListBswM

In case the configuration parameter BswMEcu MShutdownTarget is set to BSWM\_ECUM\_ SHUTDOWN\_TARGET\_RESET the

configuration parameter BswMEcuMResetMode Ref shall exist and contain a valid reference to a

In case the configuration parameter BswMEcu MShutdownTarget is set to BSWM\_ECUM\_ SHUTDOWN\_TARGET\_SLEEP the configuration parameter BswMEcuMSleepModeRef shall exist and contain a valid reference to a EcuM sleep

VARIANT-POST-BUILD

VARIANT-POST-BUILD

VARIANT-POST-BUILD

<span id="page-134-0"></span>**10.2.61 BswMEcuMSelectShutdownTarget**

**Container Name** BswMEcuMSelectShutdownTarget

**Description** This container defines the shutdown target.

**Description** This parameter contains the shutdown target that the BswM selects at the EcuM.

<span id="page-134-1"></span>–

EcuM reset mode.

mode.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

BSWM\_ECUM\_SHUTDOWN\_

BSWM\_ECUM\_SHUTDOWN\_

BSWM\_ECUM\_SHUTDOWN\_

**Post-build time** –

**Post-build time** –

**Post-build time** –

5

135 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

TARGET\_OFF

TARGET\_RESET

TARGET\_SLEEP

**SWS Item [ECUC\_BswM\_00961]**

**Parent Container** [BswMAvailableActions](#page-124-2)

**SWS Item [ECUC\_BswM\_00993] Parameter Name** BswMEcuMShutdownTarget **Parent Container** [BswMEcuMSelectShutdownTarget](#page-134-1)

**Type** EcucEnumerationParamDef

**Configuration Parameters**

**Range**

**Multiplicity** 1

**Post-Build Variant Value** false

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_BswM\_00994] Parameter Name** BswMEcuMResetModeRef **Parent Container** [BswMEcuMSelectShutdownTarget](#page-134-1) **Description** This is a reference to a reset mode.

**Type** Symbolic name reference to EcuMResetMode

**Value Configuration Class**

VARIANT-POST-BUILD

VARIANT-POST-BUILD

4

**Post-build time** –

**Post-build time** –

**Description** This container defines the action to switch a State of the ECU State Manager.

BSWM\_ECUM\_STATE\_POST\_

BSWM\_ECUM\_STATE\_

BSWM\_ECUM\_STATE\_

SHUTDOWN

STARTUP

BSWM\_ECUM\_STATE\_RUN –

BSWM\_ECUM\_STATE\_SLEEP –

5

136 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

**Description** This parameter corresponds to the parameter "State" of the function EcuM\_ SetState ().

<span id="page-135-1"></span>–

–

–

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-135-0"></span>**10.2.62 BswMEcuMStateSwitch**

**SWS Item [ECUC\_BswM\_01045] Container Name** BswMEcuMStateSwitch **Parent Container** [BswMAvailableActions](#page-124-2)

**SWS Item [ECUC\_BswM\_01044] Parameter Name** BswMEcuMState **Parent Container** [BswMEcuMStateSwitch](#page-135-1)

**Type** EcucEnumerationParamDef

RUN

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**Range**

**Multiplicity** 1

**Post-Build Variant Value** false

**SWS Item [ECUC\_BswM\_00962] Parameter Name** BswMEcuMSleepModeRef **Parent Container** [BswMEcuMSelectShutdownTarget](#page-134-1) **Description** This is a reference to a sleep mode.

**Type** Symbolic name reference to EcuMSleepMode

VARIANT-POST-BUILD

4

**Description** This container defines the action to call EthIf\_StartAllPorts from BswM and thus to start

**[SWS\_BswM\_00286]** dIf the action [BswMEthIfStartAllPorts](#page-136-3) is configured, the function EthIf\_StartAllPorts(void) shall be called by the BswM when the ac-

**Description** This container includes all parameters related to requesting a mode for the EthIfSwt

BSWM\_ETH\_MODE\_ACTIVE enable the port group

BSWM\_ETH\_MODE\_DOWN disable the port group

5

137 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

The EthIf\_SwitchPortGroupRequestMode API is called when this action is executed.

Enable the port group and request to trigger a

wake-up on the network.

<span id="page-136-3"></span>all affected EthSwtPorts.

<span id="page-136-1"></span>**10.2.64 BswMEthIfSwitchPortGroupRequestMode**

**Container Name** BswMEthIfSwitchPortGroupRequestMode

**Parent Container** [BswMEthIfSwitchPortGroupRequestMode](#page-136-2)

**Description** This parameter contains the mode which will be requested.

BSWM\_ETH\_MODE\_ACTIVE\_ WITH\_WAKEUP\_REQUEST

<span id="page-136-2"></span>PortGroup.

**SWS Item [ECUC\_BswM\_01068]**

**Parent Container** [BswMAvailableActions](#page-124-2)

**SWS Item [ECUC\_BswM\_01070] Parameter Name** BswMEthTrcvMode

**Type** EcucEnumerationParamDef

**Post-build time** –

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**No Included Containers**

tion is executed.c*()*

**Configuration Parameters**

**Range**

**Multiplicity** 1

**Scope / Dependency** scope: local

<span id="page-136-0"></span>**10.2.63 BswMEthIfStartAllPorts**

**SWS Item [ECUC\_BswM\_01088] Container Name** BswMEthIfStartAllPorts **Parent Container** [BswMAvailableActions](#page-124-2)

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

VARIANT-POST-BUILD

VARIANT-POST-BUILD

VARIANT-POST-BUILD

4

**Post-build time** –

**Description** This is a reference to the Ethernet Interface Switch Port Group which will receive the

**Post-build time** –

**Description** This container includes all parameter(s) for the action to request an exit from Flexray

**Description** This references the FlexRay cluster. The reference corresponds to the parameter "NetworkHandle" of the function FrSM\_AllSlots.

**Post-build time** –

138 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

<span id="page-137-1"></span>KeySlotOnlyMode. FrSM\_AllSlots is called when this action is executed.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Post-Build Variant Value** true

**Multiplicity** 1

**Post-Build Variant Value** true

<span id="page-137-0"></span>**10.2.65 BswMFrSMAllSlots**

**SWS Item [ECUC\_BswM\_01037] Container Name** BswMFrSMAllSlots **Parent Container** [BswMAvailableActions](#page-124-2)

**SWS Item [ECUC\_BswM\_01038]**

**Parent Container** [BswMFrSMAllSlots](#page-137-1)

**Parameter Name** BswMFrSMAllSlotsNetworkHandleRef

**Type** Symbolic name reference to ComMChannel

**Scope / Dependency** scope: local

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**Value Configuration Class**

**No Included Containers**

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

**SWS Item [ECUC\_BswM\_01069] Parameter Name** BswMEthIfSwitchPortGroupRef

**Parent Container** [BswMEthIfSwitchPortGroupRequestMode](#page-136-2)

request.

**Type** Symbolic name reference to EthIfSwitchPortGroup

**Value Configuration Class**

<span id="page-138-0"></span>**10.2.66 BswMJ1939DcmStateSwitch**

**Configuration Parameters**

**Multiplicity** 1

**Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_BswM\_01034] Parameter Name** BswMJ1939DcmNodeRef **Parent Container** [BswMJ1939DcmStateSwitch](#page-138-1)

**Scope / Dependency** scope: local

**SWS Item [ECUC\_BswM\_01033] Parameter Name** BswMJ1939DcmChannelRef **Parent Container** [BswMJ1939DcmStateSwitch](#page-138-1)

**Value Configuration Class**

**SWS Item [ECUC\_BswM\_01032] Container Name** BswMJ1939DcmStateSwitch **Parent Container** [BswMAvailableActions](#page-124-2)

**SWS Item [ECUC\_BswM\_01035]**

**Parameter Name** BswMJ1939DcmRequestedState **Parent Container** [BswMJ1939DcmStateSwitch](#page-138-1)

**Type** EcucEnumerationParamDef

**Description** This container includes all parameters related to a switch of the J1939 Diagnostic

called when this action is configured.

**Description** This parameter describes the communication state of the J1939 Diagnostic

J1939Dcm\_SetState.

OFFLINE **Range** –

ONLINE

State.

**Type** Symbolic name reference to ComMChannel

BSWM\_J1939DCM\_STATE\_

BSWM\_J1939DCM\_STATE\_

**Post-build time** –

**Description** This reference points to the unique channel defined by the ComMChannel and

**Post-build time** –

J1939Dcm\_SetState.

**Description** This reference points to a J1939NmNode and provides access to the unique J1939Nm

5

139 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

<span id="page-138-1"></span>Communication Managers network state for a J1939 node. J1939Dcm\_SetState is

Communication Manager and corresponds to the parameter "newState" of the function

VARIANT-POST-BUILD

VARIANT-POST-BUILD

–

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

provides access to the unique channel index value in ComMChannelId.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

NodeId.This reference corresponds to the parameter "node" of the function

This reference corresponds to the parameter "channel" of the function J1939Dcm\_Set

VARIANT-POST-BUILD

VARIANT-POST-BUILD

4

**Post-build time** –

**Description** This container includes all parameters related to a switch of the J1939 Request

**Description** This parameter describes the communication state of the J1939 Request Manager and

action is configured.

BSWM\_J1939RM\_STATE\_

BSWM\_J1939RM\_STATE\_

**Post-build time** –

**Description** This reference points to the unique channel defined by the ComMChannel and

5

140 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

OFFLINE **Range** –

ONLINE

State.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

<span id="page-139-1"></span>Managers network state for a J1939 node. J1939Rm\_SetState is called when this

corresponds to the parameter "new state" of the function J1939Rm\_SetState.

–

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

provides access to the unique channel index value in ComMChannelId.

This reference corresponds to the parameter "channel" of the function J1939Rm\_Set

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**Multiplicity** 1

**Post-Build Variant Value** false

**Multiplicity** 1

**Scope / Dependency** scope: local

**SWS Item [ECUC\_BswM\_01000] Parameter Name** BswMJ1939RmChannelRef **Parent Container** [BswMJ1939RmStateSwitch](#page-139-1)

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-139-0"></span>**10.2.67 BswMJ1939RmStateSwitch**

**SWS Item [ECUC\_BswM\_00998] Container Name** BswMJ1939RmStateSwitch **Parent Container** [BswMAvailableActions](#page-124-2)

**SWS Item [ECUC\_BswM\_01002]**

**Parameter Name** BswMJ1939RmRequestedState **Parent Container** [BswMJ1939RmStateSwitch](#page-139-1)

**Type** EcucEnumerationParamDef

**Type** Symbolic name reference to J1939NmNode

VARIANT-POST-BUILD

VARIANT-POST-BUILD

4

**Post-build time** –

**Post-build time** –

**Description** This container includes all parameters related to a switch of LIN schedule table. Lin

container referenced by BswMLinScheduleRef.

**Description** This is a reference to the LIN schedule table that the LIN SM shall change to.

5

141 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

ScheduleRequest.

**Type** Symbolic name reference to LinSMSchedule

<span id="page-140-1"></span>SM\_ScheduleRequest is called when this action is configured.

The configuration for the "network" parameter can be accessed via the reference Lin SMComMNetworkHandleRef contained in the parent container LinSMChannel of the

This reference corresponds to the parameter "schedule" of the function LinSM\_

**Description** This reference points to a J1939NmNode and provides access to the unique J1939Nm

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

This reference corresponds to the parameter "node" of the function J1939Rm\_Set

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Type** Symbolic name reference to ComMChannel

NodeId.

State.

**Type** Symbolic name reference to J1939NmNode

**Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-140-0"></span>**10.2.68 BswMLinScheduleSwitch**

**SWS Item [ECUC\_BswM\_00827] Container Name** BswMLinScheduleSwitch **Parent Container** [BswMAvailableActions](#page-124-2)

**SWS Item [ECUC\_BswM\_00842] Parameter Name** BswMLinScheduleRef **Parent Container** [BswMLinScheduleSwitch](#page-140-1)

**Scope / Dependency** scope: local

**SWS Item [ECUC\_BswM\_01001] Parameter Name** BswMJ1939RmNodeRef **Parent Container** [BswMJ1939RmStateSwitch](#page-139-1)

**Value Configuration Class**

4

**Description** This container includes all parameters related to enabling and disabling of Network

**Description** This parameter specifies if the communication of the corresponding NM channel should

BSWM\_NM\_ENABLE –

**Post-build time** –

**Description** This reference points to the unique channel defined by the ComMChannel and

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

action is configured.

be enabled or disabled.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-141-1"></span>Management communication. Disabling of NM communication can be requested by DCM. Nm\_EnableCommunication or Nm\_DisableCommunication is called when this

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

provides access to the unique channel index value in ComMChannelId.

EnableCommunication and Nm\_DisableCommunication.

5

142 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

This reference corresponds to the parameter "NetworkHandle" of the function Nm\_

VARIANT-POST-BUILD

**Post-Build Variant Value** true

<span id="page-141-0"></span>**10.2.69 BswMNMControl**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_BswM\_00837] Container Name** BswMNMControl **Parent Container** [BswMAvailableActions](#page-124-2)

**SWS Item [ECUC\_BswM\_00838] Parameter Name** BswMNMAction **Parent Container** [BswMNMControl](#page-141-1)

**Type** EcucEnumerationParamDef

**Range** BSWM\_NM\_DISABLE –

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_BswM\_00999]**

**Parent Container** [BswMNMControl](#page-141-1)

**Multiplicity** 1

**Post-Build Variant Value** false

**Parameter Name** BswMComMNetworkHandleRef

**Type** Symbolic name reference to ComMChannel

**Value Configuration Class**

VARIANT-POST-BUILD

4

**Post-build time** –

**Description** This container includes references to the PDU groups that shall be enabled and

**Description** This parameter defines if the data of the I-PDU, the shadow buffers of included signal

**Description** This is a reference to a PDU Group that should be disabled. This reference

**Multiplicity Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

143 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

groups, etc. are reinitialized when a PDU Group is started. This parameter corresponds to the parameter "initialize" of the function Com\_IpduGroupStart.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME

<span id="page-142-2"></span>corresponds to the parameter "IpduGroupId" of the function Com\_IpduGroupStop.

**Scope / Dependency** scope: local

<span id="page-142-0"></span>**10.2.70 BswMPduGroupSwitch**

**SWS Item [ECUC\_BswM\_00828] Container Name** BswMPduGroupSwitch **Parent Container** [BswMAvailableActions](#page-124-2)

**SWS Item [ECUC\_BswM\_00913] Parameter Name** BswMPduGroupSwitchReinit **Parent Container** [BswMPduGroupSwitch](#page-142-1)

**Type** EcucBooleanParamDef

<span id="page-142-1"></span>disabled.

**No Included Containers**

**Configuration Parameters**

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**SWS Item [ECUC\_BswM\_00850] Parameter Name** BswMDisabledPduGroupRef **Parent Container** [BswMPduGroupSwitch](#page-142-1)

**Type** Symbolic name reference to ComIPduGroup

**Multiplicity Configuration Class**

**Value Configuration Class**

**Link time** X VARIANT-LINK-TIME,

4

**Description** This is a reference to a PDU Group that should be enabled. This reference

**Value Configuration Class**

**Scope / Dependency** scope: local

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

calls to Com is undefined.c*()*

<span id="page-143-0"></span>**10.2.71 BswMPduRouterControl**

**SWS Item [ECUC\_BswM\_00853] Container Name** BswMPduRouterControl **Parent Container** [BswMAvailableActions](#page-124-2)

action list.

**SWS Item [ECUC\_BswM\_00849] Parameter Name** BswMEnabledPduGroupRef **Parent Container** [BswMPduGroupSwitch](#page-142-1)

**Type** Symbolic name reference to ComIPduGroup

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-143-2"></span>corresponds to the parameter "IpduGroupId" of the function Com\_IpduGroupStart.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**[SWS\_BswM\_CONSTR\_00004]** dThe BswM shall reject configurations where a [BswMPduGroupSwitch](#page-142-1) container has a [BswMDisabledPduGroupRef](#page-142-2) and a

**[SWS\_BswM\_00273]** dWhen a [BswMPduGroupSwitch](#page-142-1) action is executed, the BswM shall call Com\_IpduGroupStart for each [BswMEnabledPduGroupRef](#page-143-2), and call Com\_IpduGroupStop for each [BswMDisabledPduGroupRef](#page-142-2). The ordering of these

Note: If a strict ordering of the calls to Com\_IpduGroupStart, or Com\_IpduGroup-Stop is required, then this can be achieved by configuring individual actions ([BswM-](#page-142-1)[PduGroupSwitch](#page-142-1), each with just a single BswM\*PduGroupRef) within an ordered

<span id="page-143-1"></span>5

144 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

[BswMEnabledPduGroupRef](#page-143-2) which reference the same PDU Group.c*()*

4 **Description** This container includes all parameters related to enabling and disabling of routing of

Routing is called when this action is configured.

**Description** This parameter specifies if the routing of the corresponding PDU should be enabled or

BSWM\_PDUR\_ENABLE –

**Description** When BswPduRouterAction is set to BSWM\_PDUR\_DISABLE and this parameter is

**Description** This is a reference to the PDU Routing Path Group for which the routing in the PDU Router should be enabled or disabled.

5

145 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

and PduR\_DisableRouting.

**Type** Symbolic name reference to PduRRoutingPathGroup

"initialize" set to true, otherwise false.

**Configuration Parameters**

**Multiplicity** 1

**Post-Build Variant Value** true

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1..\*

**Post-Build Variant Multiplicity** true

**SWS Item [ECUC\_BswM\_00855]**

**Parent Container** [BswMPduRouterControl](#page-143-1)

**Parameter Name** BswMPduRoutingPathGroupRef

**Multiplicity Configuration Class**

**Value Configuration Class**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_BswM\_01036]**

**Parent Container** [BswMPduRouterControl](#page-143-1)

**Type** EcucBooleanParamDef

**Parameter Name** BswMPduRouterDisableInitBuffer

**Value Configuration Class**

**SWS Item [ECUC\_BswM\_00854] Parameter Name** BswMPduRouterAction **Parent Container** [BswMPduRouterControl](#page-143-1)

**Type** EcucEnumerationParamDef

disabled.

**Range** BSWM\_PDUR\_DISABLE –

Routing Path Groups in the PDU Router. PduR\_EnableRouting or PduR\_Disable

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

set to true, then the call to PduR\_DisableRouting will be invoked with parameter

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

This reference corresponds to the parameter "id" of the function PduR\_EnableRouting

4

**Description** This container defines a mode request that the BswM may send to a SW-C which is

**Description** This is a foreign reference to the Mode Declaration used for the mode request

**Post-build time** –

**Post-build time** –

146 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-145-1"></span>acting as a mode-manager. RTE\_Write is called when this action is configured.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

VARIANT-POST-BUILD

VARIANT-POST-BUILD

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

<span id="page-145-0"></span>**10.2.72 BswMRteModeRequest**

**SWS Item [ECUC\_BswM\_01021] Container Name** BswMRteModeRequest **Parent Container** [BswMAvailableActions](#page-124-2)

**SWS Item [ECUC\_BswM\_01024] Parameter Name** BswMRequestedModeRef **Parent Container** [BswMRteModeRequest](#page-145-1)

**Type** Foreign reference to MODE-DECLARATION

**Description** This is a reference to a BswMRteModeRequestPort.

**Type** Reference to [BswMRteModeRequestPort](#page-159-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**Value Configuration Class**

**Multiplicity** 1

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_BswM\_01023] Parameter Name** BswMRteModeRequestPortRef **Parent Container** [BswMRteModeRequest](#page-145-1)

<span id="page-146-0"></span>**10.2.73 BswMRteStart**

**Configuration Parameters**

**No Included Containers**

*[ModeMgm\\_09178\)](#page-21-1)*

<span id="page-146-1"></span>**10.2.74 BswMRteStop**

**Configuration Parameters**

**No Included Containers**

*[ModeMgm\\_09178\)](#page-21-1)*

**Configuration Parameters**

**Multiplicity** 1

<span id="page-146-2"></span>**10.2.75 BswMRteSwitch**

**SWS Item [ECUC\_BswM\_01073]**

**SWS Item [ECUC\_BswM\_01074]**

**Parent Container** [BswMAvailableActions](#page-124-2)

**SWS Item [ECUC\_BswM\_00803] Container Name** BswMRteSwitch **Parent Container** [BswMAvailableActions](#page-124-2)

**SWS Item [ECUC\_BswM\_00952] Parameter Name** BswMRteSwitchPortRef **Parent Container** [BswMRteSwitch](#page-146-7)

is configured.

**Description** This is a reference to the BswMSwitchPort.

<span id="page-146-6"></span>**Container Name** BswMRteStop

**Description** This container defines the action to start the Rte from BswM.

**Description** This container defines the action to stop the Rte from BswM

<span id="page-146-3"></span>**[SWS\_BswM\_00271]** dIf the action [BswMRteStart](#page-146-5) is configured, the function Rte\_- Start(void) shall be called by the BswM when the action is executed.c*[\(SRS\\_-](#page-21-1)*

<span id="page-146-4"></span>**[SWS\_BswM\_00272]** dIf the action [BswMRteStop](#page-146-6) is configured, the function Rte\_- Stop(void) shall be called by the BswM when the action is executed.c*[\(SRS\\_-](#page-21-1)*

**Description** This container defines a mode switch indication that the BswM provides to the SW-C

5

147 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

<span id="page-146-7"></span>that need to be notified about the mode switch. RTE\_Switch is called when this action

<span id="page-146-5"></span>**Container Name** BswMRteStart **Parent Container** [BswMAvailableActions](#page-124-2)

VARIANT-POST-BUILD

VARIANT-POST-BUILD

VARIANT-POST-BUILD

4

**Post-build time** –

**Description** This parameter contains the integer value that corresponds to a certain mode in a

**Post-build time** –

**Description** This container defines a mode switch indication that the BswM provides to the SW-C

**Description** This parameter contains the integer value that corresponds to a certain mode in a

**Post-build time** –

148 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

Mode Declaration Group.

Mode Declaration Group.

**Type** Foreign reference to MODE-DECLARATION

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

<span id="page-147-1"></span>that need to be notified about the mode switch. SchM\_Switch is called when this action

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Type** Reference to [BswMSwitchPort](#page-160-2)

**Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**Value Configuration Class**

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Post-Build Variant Value** false

<span id="page-147-0"></span>**10.2.76 BswMSchMSwitch**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_BswM\_00899] Container Name** BswMSchMSwitch **Parent Container** [BswMAvailableActions](#page-124-2)

**SWS Item [ECUC\_BswM\_00901] Parameter Name** BswMSchMSwitchedMode **Parent Container** [BswMSchMSwitch](#page-147-1)

is configured.

**Type** Foreign reference to MODE-DECLARATION

**Scope / Dependency** scope: local

**SWS Item [ECUC\_BswM\_00896] Parameter Name** BswMSwitchedMode **Parent Container** [BswMRteSwitch](#page-146-7)

**Value Configuration Class**

VARIANT-POST-BUILD

Client service shall be requested

VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Post-build time** –

**Description** This container includes all parameters related to the selection of an client service of Sd.

**Description** This parameter specifies if the corresponding client service shall be released or

BSWM\_SD\_CLIENT\_SERVICE\_

BSWM\_SD\_CLIENT\_SERVICE\_

**Post-build time** –

5

149 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

**Range** Client service shall be released

<span id="page-148-1"></span>Sd\_ClientServiceSetState is called when this action is configured.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**SWS Item [ECUC\_BswM\_01080] Parameter Name** BswMSchMSwitchPortRef **Parent Container** [BswMSchMSwitch](#page-147-1)

**Type** Reference to [BswMSwitchPort](#page-160-2)

<span id="page-148-0"></span>**10.2.77 BswMSdClientServiceModeRequest**

**Container Name** BswMSdClientServiceModeRequest

requested.

RELEASED

REQUESTED

**Description** This is a reference to a client service in the Sd module.

**SWS Item [ECUC\_BswM\_00974]**

**Parent Container** [BswMAvailableActions](#page-124-2)

**SWS Item [ECUC\_BswM\_01016] Parameter Name** BswMSdClientServiceState **Parent Container** [BswMSdClientServiceModeRequest](#page-148-1)

**Type** EcucEnumerationParamDef

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_BswM\_01009] Parameter Name** BswMSdClientMethodsRef

**Parent Container** [BswMSdClientServiceModeRequest](#page-148-1)

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Description** This is a reference to the BswMSwitchPort.

<span id="page-149-1"></span>VARIANT-POST-BUILD

4

**Post-build time** –

**Description** This container includes all parameters related to the selection of a consumed Event

**Description** This parameter specifies if the corresponding consumed event group shall be released

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

Group of Sd. Sd\_ConsumedEventGroupSetState is called when this action is

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

Event group shall be requested.

VARIANT-POST-BUILD

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**Multiplicity** 1

**Post-Build Variant Value** false

**Multiplicity** 1

**Scope / Dependency** scope: local

**SWS Item [ECUC\_BswM\_01010]**

**Parameter Name** BswMSdConsumedEventGroupRef

**Parent Container** [BswMSdConsumedEventGroupModeRequest](#page-149-1)

module.

**Type** Symbolic name reference to SdConsumedEventGroup

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_BswM\_01004]**

**Parent Container** [BswMAvailableActions](#page-124-2)

**SWS Item [ECUC\_BswM\_01017]**

**Type** EcucEnumerationParamDef

**Parameter Name** BswMSdConsumedEventGroupState

**Parent Container** [BswMSdConsumedEventGroupModeRequest](#page-149-1)

or requested.

BSWM\_SD\_CONSUMED\_ EVENTGROUP\_RELEASED **Range** Event group shall be released.

> BSWM\_SD\_CONSUMED\_ EVENTGROUP\_REQUESTED

**Post-build time** –

**Description** This is a reference to an eventGroup that is defined within a client service in the Sd

5

150 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

**Type** Symbolic name reference to SdClientService

<span id="page-149-0"></span>**10.2.78 BswMSdConsumedEventGroupModeRequest**

**Container Name** BswMSdConsumedEventGroupModeRequest

configured.

VARIANT-POST-BUILD

Server service shall be down.

VARIANT-POST-BUILD

VARIANT-POST-BUILD

4

**Description** This container includes all parameters related to the selection of a server service of Sd.

**Description** This parameter specifies if the corresponding server service shall be down or available.

BSWM\_SD\_SERVER\_SERVICE\_

BSWM\_SD\_SERVER\_SERVICE\_

**Post-build time** –

**Post-build time** –

5

151 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

**Range** Server service shall be available.

AVAILABLE

DOWN

<span id="page-150-1"></span>Sd\_ServerServiceSetState is called when this action is configured.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Post-build time** –

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-150-0"></span>**10.2.79 BswMSdServerServiceModeRequest**

**Container Name** BswMSdServerServiceModeRequest

**SWS Item [ECUC\_BswM\_01005]**

**Parent Container** [BswMAvailableActions](#page-124-2)

**SWS Item [ECUC\_BswM\_01015] Parameter Name** BswMSdServerServiceState **Parent Container** [BswMSdServerServiceModeRequest](#page-150-1)

**Type** EcucEnumerationParamDef

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**Multiplicity** 1

**Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_BswM\_01007] Parameter Name** BswMSdServerMethodsRef

**Parent Container** [BswMSdServerServiceModeRequest](#page-150-1)

**Description** This is a reference to a server service in the Sd module.

**Type** Symbolic name reference to SdServerService

**Value Configuration Class**

4

**Description** This container includes references to the SdServiceGroups that shall be enabled and

**Description** This is a reference to a SdServiceGroup that should be disabled. This reference

**Description** This is a reference to a SdServiceGroup that should be enabled. This reference

<span id="page-151-2"></span>corresponds to the parameter "ServiceGroupId" of the function Sd\_ServiceGroupStop.

<span id="page-151-3"></span>corresponds to the parameter "ServiceGroupId" of the function Sd\_ServiceGroupStart.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

5

152 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

**Scope / Dependency** scope: local

<span id="page-151-0"></span>**10.2.80 BswMSdServiceGroupSwitch**

**SWS Item [ECUC\_BswM\_01077] Container Name** BswMSdServiceGroupSwitch **Parent Container** [BswMAvailableActions](#page-124-2)

**SWS Item [ECUC\_BswM\_01078]**

**Parameter Name** BswMDisabledSdServiceGroupRef **Parent Container** [BswMSdServiceGroupSwitch](#page-151-1)

<span id="page-151-1"></span>disabled.

**Type** Symbolic name reference to SdServiceGroup

**No Included Containers**

**Configuration Parameters**

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_BswM\_01079]**

**Parameter Name** BswMEnabledSdServiceGroupRef **Parent Container** [BswMSdServiceGroupSwitch](#page-151-1)

**Type** Symbolic name reference to SdServiceGroup

**Multiplicity Configuration Class**

**Value Configuration Class**

4

**[SWS\_BswM\_CONSTR\_00005]** dThe BswM shall reject configurations where a [BswMSdServiceGroupSwitch](#page-151-1) container has a [BswMDisabledSdService-](#page-151-2)[GroupRef](#page-151-2) and a [BswMEnabledSdServiceGroupRef](#page-151-3) which reference the same Sd-

**[SWS\_BswM\_00280]** dWhen a [BswMSdServiceGroupSwitch](#page-151-1) action is executed, the BswM shall call Sd\_ServiceGroupStart for each [BswMEnabledSdService-](#page-151-3)[GroupRef](#page-151-3), and call Sd\_ServiceGroupStop for each [BswMDisabledSdService-](#page-151-2)

Note: If a strict ordering of the calls to Sd\_ServiceGroupStart or Sd\_Service-GroupStop is required, then this can be achieved by configuring individual actions ([BswMSdServiceGroupSwitch](#page-151-1), each with just a single BswM\*ServiceGroupRef)

**Description** This container includes parameters for switching the state of the Firewall.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Description** Reference to the Firewall State that is activated.

**Type** Symbolic name reference to FirewallState

<span id="page-152-1"></span>The BswM will call Fw\_SetFirewallState() when this action is executed.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

153 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

[GroupRef](#page-151-2). The ordering of these calls to Sd is undefined.

**Scope / Dependency** scope: local

within an ordered action list.c*()*

<span id="page-152-0"></span>**10.2.81 BswMSetFirewallState**

**Configuration Parameters**

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**No Included Containers**

**SWS Item [ECUC\_BswM\_01094] Container Name** BswMSetFirewallState **Parent Container** [BswMAvailableActions](#page-124-2)

**SWS Item [ECUC\_BswM\_00145] Parameter Name** BswMFirewallStateRef **Parent Container** [BswMSetFirewallState](#page-152-1)

**No Included Containers**

ServiceGroup.c*()*

<span id="page-153-0"></span>**10.2.82 BswMSwitchIPduMode**

**Configuration Parameters**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Post-Build Variant Value** true

<span id="page-153-1"></span>**10.2.83 BswMTimerControl**

**SWS Item [ECUC\_BswM\_01059] Container Name** BswMTimerControl **Parent Container** [BswMAvailableActions](#page-124-2)

**Scope / Dependency** scope: local

**Value Configuration Class**

**No Included Containers**

**Scope / Dependency** scope: local

**Value Configuration Class**

**SWS Item [ECUC\_BswM\_00958] Container Name** BswMSwitchIPduMode **Parent Container** [BswMAvailableActions](#page-124-2)

**SWS Item [ECUC\_BswM\_00960] Parameter Name** BswMSwitchIPduModeValue **Parent Container** [BswMSwitchIPduMode](#page-153-3)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_BswM\_00959] Parameter Name** BswMSwitchIPduModeRef **Parent Container** [BswMSwitchIPduMode](#page-153-3)

configured.

TxMode.

TxMode.

**Type** Symbolic name reference to ComIPdu

**Description** This container includes all parameters related to the selection of the transmission mode

**Description** This parameter defines which transmission mode shall be selected during this call.

**Description** This is a reference to an I-PDU for which the transmission mode shall be set.

<span id="page-153-3"></span>an I-PDU to be sent by COM. Com\_SwitchIpduTxMode is called when this action is

This parameter corresponds to the parameter "Mode" of the function Com\_SwitchIpdu

This reference corresponds to the parameter "PduId" of the function Com\_SwitchIpdu

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-153-2"></span>5

154 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

VARIANT-POST-BUILD

VARIANT-POST-BUILD

VARIANT-POST-BUILD

<span id="page-154-0"></span>4

**Description** This container includes all parameters for the action to start or to stop a timer.

**Description** Specify the action for the timer. The timer can be started or stopped.

<span id="page-154-2"></span>BSWM\_TIMER\_STOP –

**Post-build time** –

**Description** Specify the timer value (in seconds) that is used when the timer is started.

<span id="page-154-1"></span>**Post-build time** –

**Post-build time** –

155 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

**Description** Specify the Timer for which the timer action shall be executed.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Configuration Parameters**

**Multiplicity** 1

**Post-Build Variant Value** false

**Multiplicity** 0..1

**Value Configuration Class**

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_BswM\_01062] Parameter Name** BswMTimerRef **Parent Container** [BswMTimerControl](#page-153-2)

**Type** Reference to [BswMTimer](#page-120-3)

**Scope / Dependency** scope: local

**Value Configuration Class**

**SWS Item [ECUC\_BswM\_01060] Parameter Name** BswMTimerAction **Parent Container** [BswMTimerControl](#page-153-2)

**Type** EcucEnumerationParamDef

**Default value** [BSWM\\_TIMER\\_START](#page-154-2)

**SWS Item [ECUC\_BswM\_01061] Parameter Name** BswMTimerValue **Parent Container** [BswMTimerControl](#page-153-2)

**Type** EcucFloatParamDef

**Range** BSWM\_TIMER\_START –

<span id="page-155-0"></span>**10.2.84 BswMTriggerIPduSend**

**Configuration Parameters**

**Multiplicity** 1..\*

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item [ECUC\_BswM\_00834] Container Name** BswMUserCallout **Parent Container** [BswMAvailableActions](#page-124-2)

**SWS Item [ECUC\_BswM\_00843] Parameter Name** BswMUserCalloutFunction **Parent Container** [BswMUserCallout](#page-155-2)

<span id="page-155-1"></span>**10.2.85 BswMUserCallout**

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**SWS Item [ECUC\_BswM\_00906] Container Name** BswMTriggerIPduSend **Parent Container** [BswMAvailableActions](#page-124-2)

**SWS Item [ECUC\_BswM\_00907] Parameter Name** BswMTriggeredIPduRef **Parent Container** [BswMTriggerIPduSend](#page-155-3)

**Description** This container includes all parameters related to the triggering of an I-PDU to be sent

**Description** This is a reference to an I-PDU that should be triggered for transmission.

**Description** This container includes all details needed for a user defined function call.

**Description** This parameter specifies the complete function call including all parameters. The

ReadAll() Action to call NvM\_WriteAll()

5

156 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

time. Any return values passed by the callout will be ignored.

IPDUSend.

**Type** Symbolic name reference to ComIPdu

<span id="page-155-3"></span>by COM. Com\_TriggerIPDUSend is called when this action is configured.

This reference corresponds to the parameter "PduId" of the function Com\_Trigger

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-155-2"></span>parameters are specified during configuration time, and cannot be changed during run

Example usage can be: Actions to initialize other BSW modules Action to call NvM\_

4

**Link time** –

**Post-build time** –

**Description** Each instance of this container defines an action list that is invoked based on the BswM

**Description** This parameter controls if the corresponding action list shall be executed every time the

**Post-build time** –

157 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

action list can also include other action lists.

<span id="page-156-1"></span>Rules. An action list contains a list of numbered action items to be processed. An

<span id="page-156-2"></span>rule is evaluated or only when the result of the evaluation changes. This parameter does not have an effect when this action list is executed within another action list.

BSWM\_CONDITION Action list shall be executed every time the rule is evaluated.

<span id="page-156-3"></span>BSWM\_TRIGGER Action list shall be executed every time the result

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

<span id="page-156-4"></span>of the evaluation changes.

VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X All Variants

**Type** EcucStringParamDef

**Scope / Dependency** scope: local

**SWS Item [ECUC\_BswM\_00809] Container Name** BswMActionList **Parent Container** [BswMModeControl](#page-123-3)

**SWS Item [ECUC\_BswM\_00894] Parameter Name** BswMActionListExecution

**Type** EcucEnumerationParamDef

**Parent Container** [BswMActionList](#page-156-1)

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Default value** – **Regular Expression** – **Post-Build Variant Value** false

**Value Configuration Class**

**No Included Containers**

<span id="page-156-0"></span>**10.2.86 BswMActionList**

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Range**

VARIANT-POST-BUILD

**SWS Item [ECUC\_BswM\_01076] Parameter Name** BswMActionListPriority **Parent Container** [BswMActionList](#page-156-1)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Value Configuration Class**

**Included Containers**

**Range** 0 .. 255 **Default value** 0 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-157-0"></span>**10.2.87 BswMActionListItem**

**Post-Build Variant Multiplicity** true

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_BswM\_00823] Container Name** BswMActionListItem **Parent Container** [BswMActionList](#page-156-1)

**SWS Item [ECUC\_BswM\_00902] Parameter Name** BswMAbortOnFail **Parent Container** [BswMActionListItem](#page-157-2)

**Type** EcucBooleanParamDef

**Container Name Multiplicity Scope / Dependency**

**Description** This container defines an item in an action list.

**Description** This controls the order of execution, in the case when multiple action lists are executed

**Post-build time** –

[BswMActionListItem](#page-157-2) 1..\* This container defines an item in an action list.

Zero (0) is lowest priority, and 255 is highest priority.

<span id="page-157-1"></span>during a single mode control cycle. Highest priority action list will be executed first.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

<span id="page-157-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-157-3"></span>action returns E\_NOT\_OK. Note that this is only applicable for actions that have E\_

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Description** This parameter defines if the execution of the action list shall be aborted if this specific

5

158 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

NOT\_OK as a possible return value.

<span id="page-158-0"></span>4

**Description** This parameter defines the index of the action in the action list. It is used define in which order the actions shall be performed.

**Description** If this parameter is configured, and this specific action returns E\_NOT\_OK, the BswM

**Description** The action item can either be an atomic action or a reference to another action list or

5

159 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

**Type** Choice reference to [ [BswMAction,](#page-124-3) [BswMActionList,](#page-156-1) [BswMRule](#page-120-2) ]

the value configured in this parameter.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-158-1"></span>will report a Det Runtime Error. The ErrorId reported in the Runtime Error is given by

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 128 .. 255 **Default value** 128 **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**SWS Item [ECUC\_BswM\_00825] Parameter Name** BswMActionListItemRef **Parent Container** [BswMActionListItem](#page-157-2)

rule.

**SWS Item [ECUC\_BswM\_01050]**

**Parent Container** [BswMActionListItem](#page-157-2)

**Type** EcucIntegerParamDef

**Parameter Name** BswMReportFailRuntimeErrorId

**SWS Item [ECUC\_BswM\_00824] Parameter Name** BswMActionListItemIndex **Parent Container** [BswMActionListItem](#page-157-2)

**Type** EcucIntegerParamDef

4

**Description** This container defines a mode request port which the BswM may utilize to send a mode

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** This is a foreign reference to a VariableDataPrototype used for the mode request.

**Link time** –

**Post-build time** –

5

160 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

**Description** This is an instance reference to the variable data prototype used for the mode request.

SW-COMPONENT-PROTOTYPE\*PORT-PROTOTYPE

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: BswMRteModeRequestVariableDataPrototypeSRRef == NULL

service description.

**Type** Instance reference to VARIABLE-DATA-PROTOTYPE context:

**Parameter Name** BswMRteModeRequestVariableDataPrototypeSRRef

**Type** Foreign reference to VARIABLE-DATA-PROTOTYPE

<span id="page-159-1"></span>request to a SW-C which is acting as a mode-manager. If this container is referenced by a BswMRteModeRequest, the BswM shall create a corresponding PPort in its

> VARIANT-LINK-TIME, VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE,

**Scope / Dependency** scope: local

<span id="page-159-0"></span>**10.2.88 BswMRteModeRequestPort**

**SWS Item [ECUC\_BswM\_01022] Container Name** BswMRteModeRequestPort

**SWS Item [ECUC\_BswM\_01025]**

**Parent Container** [BswMRteModeRequestPort](#page-159-1)

**Parameter Name** BswMRteModeRequestPortInterfaceRef

**Parent Container** [BswMModeControl](#page-123-3)

**Post-Build Variant Multiplicity** false

**Multiplicity** 0..1

**Post-Build Variant Value** false

**Multiplicity** 0..1

**Post-Build Variant Value** false

**Value Configuration Class**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_BswM\_01057]**

**Parent Container** [BswMRteModeRequestPort](#page-159-1)

**Multiplicity Configuration Class**

**Configuration Parameters**

**Value Configuration Class**

**No Included Containers**

4

**Description** Represents an output mode-switch port to be generated by the BswM. If BswMMode

ModemanagementGuide)..

**Link time** –

**Post-build time** –

**Description** Reference to the ModeSwitchInterface from which the BswM will generate a PPort

**Post-build time** –

**Description** Reference to the ModeDeclarationGroup from which the BswM will generate a Mode

5

161 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

DeclarationGroupPrototype.

**Type** Foreign reference to MODE-DECLARATION-GROUP

<span id="page-160-2"></span>SwitchInterfaceRef is configured then a PPortPrototype is generated in the SWCD. If BswMSchMModeDeclarationGroupRef is configured then a ModeDeclarationGroup Prototype is generated in the ProvidedModeGroups of the BSWMD. If both BswMMode SwitchInterfaceRef and BswMSchMModeDeclarationGroupRef are configured then an SwcBswSynchronizedModeGroupPrototype is also generated in the BSWMD (see

> <span id="page-160-1"></span>VARIANT-LINK-TIME, VARIANT-POST-BUILD

> <span id="page-160-3"></span>VARIANT-POST-BUILD

Chapter 6.11 of the BSW Module Description Template SWS and EXP

**Pre-compile time** X VARIANT-PRE-COMPILE,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

dependency: BswMRteModeRequestPortInterfaceRef == NULL

**Scope / Dependency** scope: local

**SWS Item [ECUC\_BswM\_00950] Container Name** BswMSwitchPort **Parent Container** [BswMModeControl](#page-123-3)

**SWS Item [ECUC\_BswM\_00951] Parameter Name** BswMModeSwitchInterfaceRef

Prototype.

**Type** Foreign reference to MODE-SWITCH-INTERFACE

**Parent Container** [BswMSwitchPort](#page-160-2)

**Multiplicity** 0..1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_BswM\_01031]**

**Parent Container** [BswMSwitchPort](#page-160-2)

**Multiplicity** 0..1

**Post-Build Variant Value** false

**Parameter Name** BswMSchMModeDeclarationGroupRef

**No Included Containers**

<span id="page-160-0"></span>**10.2.89 BswMSwitchPort**

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Value Configuration Class**

VARIANT-POST-BUILD

4

**[SWS\_BswM\_CONSTR\_00006]** dIf the [BswMSwitchPort](#page-160-2) is referred by any [BswM-](#page-146-7)[RteSwitch](#page-146-7) actions or [BswMModeSwitchErrorEvent](#page-112-2)s then [BswMModeSwitchIn](#page-160-1)[terfaceRef](#page-160-1) shall be configured. If the [BswMSwitchPort](#page-160-2) is referred by any [BswM-](#page-147-1)[SchMSwitch](#page-147-1) actions then [BswMSchMModeDeclarationGroupRef](#page-160-3) shall be config-

**Post-build time** –

ured. At least one of the contained references shall be configured.c*()*

**Description** General configuration parameters of the Basic SW Mode Manager.

**Description** enable/disable CanSM module related BswM API: true: Enabled false: Disabled

**Link time** –

**Post-build time** –

**Description** enable/disable ComM module related BswM API: true: Enabled false: Disabled

**Link time** –

5

162 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

**Value Configuration Class Pre-compile time** X All Variants

<span id="page-161-1"></span>**Pre-compile time** X All Variants

**Value Configuration Class**

**No Included Containers**

<span id="page-161-0"></span>**10.2.90 BswMGeneral**

**Configuration Parameters**

**Value Configuration Class**

**Multiplicity** 1

**Multiplicity** 1

**Default value** false **Post-Build Variant Value** false

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_BswM\_00800]**

**SWS Item [ECUC\_BswM\_00938] Parameter Name** BswMCanSMEnabled **Parent Container** [BswMGeneral](#page-161-1)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_BswM\_00939] Parameter Name** BswMComMEnabled **Parent Container** [BswMGeneral](#page-161-1)

**Type** EcucBooleanParamDef

**Container Name** BswMGeneral **Parent Container** [BswM](#page-89-4)

**Scope / Dependency** scope: local

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

4

**Post-build time** –

**Description** enable/disable Dcm module related BswM API: true: Enabled false: Disabled

**Link time** –

**Post-build time** –

<span id="page-162-0"></span>• true: detection and notification is enabled. • false: detection and notification is disabled.

**Link time** –

**Post-build time** –

**Description** enable/disable EcuM module related BswM API: true: Enabled false: Disabled

**Link time** –

**Post-build time** –

5

163 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Description** Switches the development error detection and notification on or off.

**Pre-compile time** X All Variants

**Scope / Dependency** scope: local

**Multiplicity** 1

**Multiplicity** 1

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_BswM\_00940] Parameter Name** BswMDcmEnabled **Parent Container** [BswMGeneral](#page-161-1)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_BswM\_00811] Parameter Name** BswMDevErrorDetect **Parent Container** [BswMGeneral](#page-161-1)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_BswM\_00941] Parameter Name** BswMEcuMEnabled **Parent Container** [BswMGeneral](#page-161-1)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_BswM\_01072] Parameter Name** BswMEthIfEnabled **Parent Container** [BswMGeneral](#page-161-1)

4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Description** enable/disable EthIf module related BswM API: true: Enabled false: Disabled

**Link time** –

**Post-build time** –

**Description** enable/disable EthSM module related BswM API: true: Enabled false: Disabled

**Link time** –

**Post-build time** –

**Description** enable/disable FrSM module related BswM API: true: Enabled false: Disabled

**Link time** –

**Post-build time** –

**Description** enable/disable Generic Request related BswM API: true: Enabled false: Disabled

**Link time** –

**Post-build time** –

5

164 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

**Multiplicity** 1

**Multiplicity** 1

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [BswMGeneral](#page-161-1)

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_BswM\_00942] Parameter Name** BswMEthSMEnabled **Parent Container** [BswMGeneral](#page-161-1)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_BswM\_00943] Parameter Name** BswMFrSMEnabled **Parent Container** [BswMGeneral](#page-161-1)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_BswM\_00949] Parameter Name** BswMGenericRequestEnabled

**Type** EcucBooleanParamDef

4

**Description** Enable/disable J1939Dcm module related BswM API: true: Enabled false: Disabled

**Link time** –

**Post-build time** –

**Description** Enable/disable J1939Nm module related BswM API. true: Enabled false: Disabled

**Link time** –

**Post-build time** –

**Description** enable/disable LinSM module related BswM API: true: Enabled false: Disabled

**Link time** –

**Post-build time** –

**Description** enable/disable LinTP module related BswM API: true: Enabled false: Disabled

5

165 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Scope / Dependency** scope: local

**Parent Container** [BswMGeneral](#page-161-1)

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [BswMGeneral](#page-161-1)

**Multiplicity** 1

**Multiplicity** 1

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_BswM\_00987] Parameter Name** BswMJ1939DcmEnabled

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_BswM\_00965] Parameter Name** BswMJ1939NmEnabled

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_BswM\_00944] Parameter Name** BswMLinSMEnabled **Parent Container** [BswMGeneral](#page-161-1)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_BswM\_00945] Parameter Name** BswMLinTPEnabled **Parent Container** [BswMGeneral](#page-161-1)

**Type** EcucBooleanParamDef

VARIANT-POST-BUILD

VARIANT-POST-BUILD

4

**Link time** –

**Post-build time** –

**Description** The cycle time of the periodic main function of BswM. Defined in seconds .

**Post-build time** –

**Post-build time** –

**Description** enable/disable Nm module related BswM API: true: Enabled false: Disabled

**Link time** –

**Post-build time** –

**Description** enable/disable NvM module related BswM API: true: Enabled false: Disabled

5

166 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [BswMGeneral](#page-161-1)

**Type** EcucFloatParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Multiplicity** 1

**Default value** false **Post-Build Variant Value** false

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_BswM\_01071] Parameter Name** BswMNmEnabled **Parent Container** [BswMGeneral](#page-161-1)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_BswM\_00946] Parameter Name** BswMNvMEnabled **Parent Container** [BswMGeneral](#page-161-1)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_BswM\_00813] Parameter Name** BswMMainFunctionPeriod

**Value Configuration Class**

4

**Link time** –

**Post-build time** –

**Description** enable/disable ServiceDiscovery Control for Applications: true: Enabled false: Disabled

**Value Configuration Class**

**Scope / Dependency** scope: local

**Parent Container** [BswMGeneral](#page-161-1)

**Multiplicity** 1

**Multiplicity** 1

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_BswM\_01093] Parameter Name** BswMSdControlEnabled

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_BswM\_01047] Parameter Name** BswMSdEnabled **Parent Container** [BswMGeneral](#page-161-1)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_BswM\_00812] Parameter Name** BswMVersionInfoApi **Parent Container** [BswMGeneral](#page-161-1)

**Type** EcucBooleanParamDef

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** enable/disable Sd module related BswM API. true: Enabled false: Disabled

**Link time** –

**Post-build time** –

**Description** Switches the possibility to read the version information with the service BswM\_Get VersionInfo(). true: Enabled false: Disabled

**Link time** –

**Post-build time** –

167 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

**Included Containers**

*[BSW\\_00301\)](#page-20-4)*

**Configuration Parameters**

**Multiplicity** 1..\*

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

<span id="page-167-1"></span>**10.3 Published Information**

**Value Configuration Class**

**No Included Containers**

<span id="page-167-0"></span>**10.2.91 BswMUserIncludeFiles**

**SWS Item [ECUC\_BswM\_00954] Container Name** BswMUserIncludeFiles **Parent Container** [BswMGeneral](#page-161-1)

**SWS Item [ECUC\_BswM\_00955] Parameter Name** BswMUserIncludeFile **Parent Container** [BswMUserIncludeFiles](#page-167-3)

**Type** EcucStringParamDef

**Container Name Multiplicity Scope / Dependency**

[BswMUserIncludeFiles](#page-167-3) 0..1 Collection of header file names which shall be included by the BswM.

<span id="page-167-2"></span>**[SWS\_BswM\_00279]** dThe availability of private header files (e.g. BswM\_ComM.h) between the BswM and other basic software modules depend on the configuration parameters (BswM<BSWModule>Enabled). If the configuration parameter is set to false, then no private header shall be provided by BswM for that BSWModule.c*[\(SRS\\_-](#page-20-4)*

**Description** Collection of header file names which shall be included by the BswM.

**Description** Header file name which shall be included by the BswM. The value of this parameter

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

parameter value shall not represent a path.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

For details refer to the chapter 10.3 "Published Information" in SWS\_BSWGeneral.

168 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

<span id="page-167-3"></span>shall be used as h-char-sequence or q-char-sequence according to ISO C99. The

<span id="page-168-0"></span>**A Not applicable requirements**

*[SRS\\_BSW\\_00336,](#page-20-8) SRS\_BSW\_00339, SRS\_BSW\_00409)*

**[SWS\_BswM\_NA\_09999]** dThese requirements are not applicable to this specification.c*[\(SRS\\_BSW\\_00405,](#page-20-11) SRS\_BSW\_00170, SRS\_BSW\_00399, SRS\_BSW\_00400,*

169 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

<span id="page-169-0"></span>**B Change history of AUTOSAR traceable items**

**AUTOSAR Release R23-11**

<span id="page-169-2"></span>**B.1.1 Added Specification Items in R23-11**

module BswM

Name}\_{PortName}

Name}\_{PortName}

by module BswM

[\[SWS\\_BswM\\_00287\]](#page-46-0) Event Subscription Rule Creation [\[SWS\\_BswM\\_00288\]](#page-46-1) Service Request Rule Creation

[\[SWS\\_BswM\\_00291\]](#page-46-4) Input for Event Subscription Rule [\[SWS\\_BswM\\_00292\]](#page-46-5) Input for Service Request Rule [\[SWS\\_BswM\\_00293\]](#page-46-6) Content of Event Subscription rule [\[SWS\\_BswM\\_00294\]](#page-47-0) Content of Client Service request rule [\[SWS\\_BswM\\_00295\]](#page-47-1) Client Service Request TRUE ActionList [\[SWS\\_BswM\\_00296\]](#page-47-2) Client Service Request FALSE ActionList

[\[SWS\\_BswM\\_00297\]](#page-47-3) Order of ActionList Execution

[\[SWS\\_BswM\\_00298\]](#page-47-4) Event Subscription TRUE ActionList [\[SWS\\_BswM\\_00299\]](#page-48-1) Event Subscription FALSE ActionList

[\[SWS\\_BswM\\_00300\]](#page-48-2) Mode Switch Interface ClientServiceSubscriptionState

5

170 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

[\[SWS\\_BswM\\_00301\]](#page-48-3) Service Availability Notification Rule creation

[\[SWS\\_BswM\\_00290\]](#page-46-3) Client Subscription RPort

[\[SWS\\_BswM\\_00289\]](#page-46-2) Client Subscription SenderReceiver Interface

**Number Heading**

[\[SWS\\_BSWM\\_91007\]](#page-80-5)

[\[SWS\\_BSWM\\_91009\]](#page-84-5)

[\[SWS\\_BSWM\\_91010\]](#page-83-3)

[\[SWS\\_BSWM\\_91011\]](#page-81-3)

[\[SWS\\_BSWM\\_91012\]](#page-81-4)

[\[SWS\\_BSWM\\_91015\]](#page-81-5)

<span id="page-169-1"></span>**B.1 Traceable item history of this document according to**

[\[SWS\\_BSWM\\_91006\]](#page-84-4) Definition of ImplementationDataType BswM\_ClientModeRequestEnum

[\[SWS\\_BSWM\\_91008\]](#page-84-9) Definition of ImplementationDataType BswM\_OfferModeEnum

PortName} provided by module BswM [\[SWS\\_BSWM\\_91013\]](#page-83-4) Definition of ModeSwitchInterface ServerServiceSubscriptionState

PortName} provided by module BswM [\[SWS\\_BSWM\\_91016\]](#page-82-6) Definition of ModeSwitchInterface ClientServiceSubscriptionState

[\[SWS\\_BSWM\\_91014\]](#page-82-5) Definition of ModeDeclarationGroup MDG\_ServerServiceSubscriptionState

[\[SWS\\_BSWM\\_91018\]](#page-82-7) Definition of ModeDeclarationGroup MDG\_ClientServiceSubscriptionState

Definition of Port ClientServiceRequest\_{ArbName}\_{PortName} required by

Definition of Port ServerServiceRequest\_{ArbName}\_{PortName} required

Definition of Port ServerServiceSubscriptionState\_{RuleName}\_{SwcName\_

Definition of Port ClientServiceSubscriptionState\_{RuleName}\_{SwcName\_

Definition of SenderReceiverInterface ServerServiceRequest\_{Arb

Definition of SenderReceiverInterface ClientServiceRequest\_{Arb

4

[\[SWS\\_BswM\\_00302\]](#page-48-4) BswMModeRequestSource BswMSdConsumedEventGroup CurrentState

[\[SWS\\_BswM\\_00303\]](#page-48-5) BswMModeRequestSource BswMSdClientServiceCurrentState

[\[SWS\\_BswM\\_00304\]](#page-49-1) Client Event Subscription notification rule [\[SWS\\_BswM\\_00305\]](#page-49-2) Client Subscription Notification PPort [\[SWS\\_BswM\\_00306\]](#page-49-3) Client Service availability TRUE action list [\[SWS\\_BswM\\_00307\]](#page-49-4) Client Service availability FALSE action list

[\[SWS\\_BswM\\_00309\]](#page-50-1) Service Offer Rule Creation [\[SWS\\_BswM\\_00310\]](#page-50-2) Service Offer Port Creation [\[SWS\\_BswM\\_00311\]](#page-50-3) Service Offer Rule Input

[\[SWS\\_BswM\\_00313\]](#page-50-5) Service Offer TRUE ActionList [\[SWS\\_BswM\\_00314\]](#page-50-6) Service Offer FALSE ActionList

<span id="page-170-0"></span>**B.1.2 Changed Specification Items in R23-11**

<span id="page-170-1"></span>**B.1.3 Deleted Specification Items in R23-11**

**Number Heading**

none

[\[SWS\\_BswM\\_00315\]](#page-51-1) MSIF ServerServiceSubscriptionState

[\[SWS\\_BswM\\_00317\]](#page-51-3) Server Subscription Notification PPort

[\[SWS\\_BswM\\_00312\]](#page-50-4) Service Offer rule

[\[SWS\\_BswM\\_00308\]](#page-50-0) Sender Receiver Interface ServerServiceRequest

[\[SWS\\_BswM\\_00316\]](#page-51-2) Server Event Subscription Notification Rule creation

[\[SWS\\_BswM\\_00319\]](#page-51-5) Client Service availability notification rule content

[\[SWS\\_BswM\\_00008\]](#page-76-4) Definition of optional interfaces in module BswM

[\[SWS\\_BswM\\_00318\]](#page-51-4) BswMModeRequestSource BswMSdEventHandlerCurrentState

**Table B.1: Added Specification Items in R23-11**

**Table B.2: Changed Specification Items in R23-11**

171 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

**Number Heading**

<span id="page-171-0"></span>**B.1.4 Added Constraints in R23-11**

<span id="page-171-1"></span>**B.1.5 Changed Constraints in R23-11**

<span id="page-171-2"></span>**B.1.6 Deleted Constraints in R23-11**

Unique port for offering a service instance

**Table B.3: Added Constraints in R23-11**

172 of 172 Document ID 313: AUTOSAR\_CP\_SWS\_BSWModeManager

**Number Heading**

[\[SWS\\_BswM\\_-](#page-50-7) [CONSTR\\_-](#page-50-7) [00007\]](#page-50-7)

none

none