**Document Title** Specification of CAN Driver

**Document Change History**

• Minor corrections / clarifications /

• Change the Header file name

• Support for selective WakeUp via

• Changed document name to include

• Added information about automatic

• CanXL requirements were added

• Minor corrections / clarifications /

handle IDs to configuration

• Added Change history of AUTOSAR

• Removed SWS\_Can\_CONSTR\_00508

[\[SWS\\_Can\\_00234\]](#page-83-0), [\[SWS\\_Can\\_00235\]](#page-84-0)

editorial changes

traceable items

CAN-Controller

• Converted to LATEX

editorial changes

"CP"

5

1 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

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

**Document Identification No** 11

• Timestamp requirements were added

• Changed the scope of CanIndex from

• Removed [SWS\_Can\_00485] and

• Minor corrections / clarifications /

• Removed Pretended Networking

• CanDrv\_CONSTR\_00512 was added

• Updated ECUC\_Can\_00471 descripton

• A note was added to [\[SWS\\_Can\\_00403\]](#page-40-0)

• [\[SWS\\_Can\\_00222\]](#page-51-0) was changed

• Minor corrections / clarifications /

[\[SWS\\_Can\\_91021\]](#page-55-0) was added.

• CanEnableSecurityEventReporting

• Minor corrections / clarifications /

• Changed Document Status from Final to

• Added Reporting of CAN Error Types

ECUC\_Can\_00466

local to ECU global

editorial changes

• Add new parameter:

editorial changes

chapter. Requirement

container was added

editorial changes;

published

5

2 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

CanObjectPayloadLength

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

• MCALMulticoreDistribution (CONC\_639)

• Replaced ChannelId with ShortName for

4

as DRAFT

Controller

error"

• Added API's

• BusMirroring (CONC\_634)

multiple main functions ([\[SWS\\_Can\\_00441\]](#page-80-0) and [\[SWS\\_Can\\_00442\]](#page-81-0))

• Minor corrections / clarifications / editorial changes; For details please refer to the ChangeDocumentation

• Added Support to Tx/RxProcessing per

• Incompatible return types are corrected

• Can\_StateTransitionType is removed

• Runtime error is added and Rephrased from "default error" to "development

Can\_DeInit, Can\_GetControllerMode, Types Can\_ControllerStateType, Can\_ErrorStateType and new requirements Can\_91002 to

MainFunctionPeriod parameters and replaced Word "DLC" by "Data Length".

Can\_StateTransitionType, WAKEUP related, Can\_ChangeBaudrate API

• Removed unresolved BSW SRS references, definition of the "configuration variants",

support, MISRA references, requirements related to module 5

to E\_NOT\_OK and E\_OK

• [\[SWS\\_Can\\_00504\]](#page-77-0) and

[\[SWS\\_Can\\_91018\]](#page-67-0).

• Modified minimum range of

[\[SWS\\_Can\\_00416\]](#page-52-0) is modified

Can\_GetControllerErrorState

• Header file cleanup

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

5

3 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

4 initialization check for scheduled

• Small improvements and minor

• CanHwObjectCount parameter multiplicity is changed to 1

• Error Classification has changed

• Improved 8.4.2 Enabling/Disabling

"Development Error Tracer" to "Default

• Small improvements and minor bug-fixes

• Removed CanIf\_CancelTxConfirmation

• Time-out and wake up event handling

• Added new reqirements

• Modified reqirements

[SWS\_Can\_00499], and [SWS\_Can\_00496]

and [SWS\_Can\_00479]

• Removed reqirements [SWS\_Can\_00476], and [SWS\_Can\_00414]

5

4 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

• Small improvements and minor bug-fixes

[SWS\_Can\_00497], [SWS\_Can\_00498],

ECUC\_Can\_00445, [SWS\_Can\_00487], [SWS\_Can\_00469], [SWS\_Can\_00475],

• Full CAN FD Support (incl. Trigger

• DET has been renamed from

wakeup notification

Error Tracer

Transmit)

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2015-07-31 4.2.2

2014-10-31 4.2.1

2014-03-31 4.1.3

functions.

bug-fixes.

• Removed the 'Timing' row from the API table(s) of chapter 'Scheduled Functions'

CAN\_CHANGE\_BAUDRATE\_SUPPORT to CAN\_CHANGE\_BAUDRATE\_API

[CAN\\_E\\_PARAM\\_BAUDRATE](#page-47-0) to the error

EcuM\_SetWakeupEvent in section 7.7

• Added support to have more than one CanMailbox per HRH in order to receive

• Added [SWS\_Can\_00461] to capture - Detection of Power ON of controller due

• Modified range of Can\_IdType and

• Removed chapter(s) on change

• Added support for Pretended

• Corrected the sequence for

back to back messages

• Can\_ChangeBaudrate and Can\_CheckBaudrate API are deprecated and will be replaced by

Can\_SetBaudrate API

to CAN communication

Can\_ChangeBaudrate

• Added sub container

• Updated description of ECUC\_Can\_00321

CanGeneral

5

5 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

• Changed Can\_InitController to

• Added Can\_CheckBaudrate

CanMainFunctionRWPeriods to

• Changed CanHardwareObject container

5

• Updated Can\_CheckWakeup as

• Editorial changes

documentation

Networking

• Add DET error

classification table

Configurable API

4

AUTOSAR Release Management

Administration

Administration

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

4 • Changed Can\_SetControllerMode in

• Added CanControllerDefaultBaudrate

• Updated description of CAN321

• Changed "Module Short Name" (MODULENAME) to "Module

[\[SWS\\_Can\\_00447\]](#page-79-2) to capture Possible

• Modified [SWS\_Can\_00111] to correct the "Version Checking" information

[SWS\_Can\_00440] to introduce

[\[SWS\\_Can\\_00444\]](#page-79-3) to provide an

[\[SWS\\_Can\\_00442\]](#page-81-0) to introduce multiple

optional callback on every reception of a

• Added [\[SWS\\_Can\\_00445\]](#page-79-0), [\[SWS\\_Can\\_00446\]](#page-79-1) and

loss of CAN Wakeup

Abbreviation" (MAB)

• Added new requirements [SWS\_Can\_00435] to

Can\_GeneralTypes.h.

• Added new requirements [\[SWS\\_Can\\_00441\]](#page-80-0) and

• Added new requirements [\[SWS\\_Can\\_00443\]](#page-78-0) and

poll cycles

LPDU

5

6 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

[\[SWS\\_Can\\_00370\]](#page-32-0) to Can\_Mainfunction\_Mode

• Updated description of [\[SWS\\_Can\\_00279\]](#page-42-0)

parameter

4

2009-12-18 4.0.1 AUTOSAR

Administration

• General improvements of requirements in preparation of CT-development.

• Limited number of supported message

• Description of CAN controller state

• Tables generated from UML-models,

• Functions Can\_MainFunction\_Write,

Can\_MainFunction\_WakeUp changed to

Can\_MainFunction\_Read, Can\_MainFunction\_BusOff and

• Cycle Parameters added for new

• Wakeup concept added (Chapter REF \_Ref395085489 \r \h ) and addition of function Can\_Cbk\_CheckWakeup

• Document meta information extended

• Small layout adaptations made

scheduled functions

scheduled functions

• General improvements of requirements in preparation of CT-development.

• Can\_MainFunctio\_Mode added to support asynchronous controller state

4

change

Administration • Table formatting corrected

objects removed

transitions improved

• Debbuging concept added

• Legal disclaimer revised

• Legal disclaimer revised

Administration

Administration

Administration

5

7 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2008-02-01 3.0.2 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

• File structure reworked (chapter REF

function Can\_SetControllerMode

• Renamed CanIf\_ControllerWakeup to

• Reworked development errors (chapter

• Replaced by CAN\_NOT\_OK

CanIf\_SetWakeupEvent

REF \_Ref182101189 \r \h )

description in Can\_Write

• Legal disclaimer revised

• "Advice for users" revised

• "Revision Information" added

Release 2.0 SWS Template

• Document structure adapted to common

• clarified development and production error handling and function abortion

• multiplexed transmission and TX

• configuration description according

• individual main functions for RX TX and

• Release notes added

cancellation

• version check

template

status

Administration • Initial release

8 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

"fixed cyclic"

\r \h )

• Removed implementation specific

• Changed timing of cyclic functions to

• Reworked "Scope" for all configuration variables (chapter REF \_Ref104709655

• Removed return value CAN\_WAKEUP in

\_Ref158085666 \r \h )

4

2007-01-24 2.1.15 AUTOSAR

2006-05-16 2.0 AUTOSAR

2005-05-31 1.0 AUTOSAR

Administration

Administration

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

9 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional Overview](#page-13-0) 14

[2 Acronyms and Abbreviations](#page-14-0) 15

[3 Related Documentation](#page-18-0) 19

[4 Constraints and assumptions](#page-19-0) 20

[5 Dependencies to other modules](#page-20-0) 21

[6 Requirements Tracing](#page-22-0) 23

[7 Functional Specification](#page-26-0) 27

10 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

[7.1 Driver Scope](#page-26-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [7.2 Driver State Machine](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [7.3 CAN Controller State Machine](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . 29 [7.3.1 CAN Controller State Description](#page-29-0) . . . . . . . . . . . . . . . . 30 [7.3.2 CAN Controller State Transitions](#page-30-0) . . . . . . . . . . . . . . . . 31 [7.3.3 State transition caused by function Can\\_Init](#page-31-0) . . . . . . . . . . 32 [7.3.4 State transition caused by function Can\\_SetBaudrate](#page-31-1) . . . . 32 [7.3.5 State transition caused by function Can\\_SetControllerMode](#page-32-1) . 33 [7.3.6 State transition caused by Hardware Events](#page-34-0) . . . . . . . . . 35 [7.3.7 State transition caused by function Can\\_DeInit](#page-36-0) . . . . . . . . 37 [7.4 Can module/Controller Initialization](#page-36-1) . . . . . . . . . . . . . . . . . . . . 37 [7.5 L-PDU transmission](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 39 [7.5.1 Priority Inversion](#page-39-0) . . . . . . . . . . . . . . . . . . . . . . . . . 40 [7.5.2 Transmit Data Consistency](#page-41-0) . . . . . . . . . . . . . . . . . . . 42 [7.6 L-PDU reception](#page-42-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 43 [7.6.1 Receive Data Consistency](#page-42-2) . . . . . . . . . . . . . . . . . . . 43 [7.7 Wakeup Concept](#page-44-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 45 [7.8 CAN Controller with selective wakeup functionality](#page-45-0) . . . . . . . . . . . 46 [7.9 Notification concept](#page-45-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 46 [7.10 Reentrancy issues](#page-46-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 47 [7.11 Hardware Timestamping](#page-46-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 47 [7.12 Error classification](#page-47-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 48

[2.1 Priority Inversion](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [2.2 CAN Hardware Unit](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18

[3.1 Related specification](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19

[4.1 Limitations](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [4.2 Applicability to car domains](#page-19-2) . . . . . . . . . . . . . . . . . . . . . . . . 20

[5.1 Static Configuration](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [5.2 Driver Services](#page-20-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [5.3 System Services](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [5.4 Can module Users](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [5.5 File Structure](#page-21-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22

**Contents**

[7.12.1 Development Errors](#page-47-2) . . . . . . . . . . . . . . . . . . . . . . . 48 [7.12.2 Runtime Errors](#page-48-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 49 [7.12.3 Production Errors](#page-48-1) . . . . . . . . . . . . . . . . . . . . . . . . 49 [7.12.4 Extended Production Errors](#page-48-2) . . . . . . . . . . . . . . . . . . . 49 [7.12.5 Return Value](#page-48-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . 49 [7.13 CAN FD Support](#page-49-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 50 [7.14 CAN XL Extension](#page-49-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 50 [7.15 Reporting of CAN Error Types](#page-50-0) . . . . . . . . . . . . . . . . . . . . . . . 51

[8 API Specification](#page-51-1) 52

[8.1 Imported Types](#page-51-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 52 [8.2 Type definitions](#page-51-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 52 [8.2.1 Can\\_ConfigType](#page-51-4) . . . . . . . . . . . . . . . . . . . . . . . . . 52 [8.2.2 Can\\_PduType](#page-52-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 53 [8.2.3 Can\\_IdType](#page-52-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 53 [8.2.4 Can\\_HwHandleType](#page-53-0) . . . . . . . . . . . . . . . . . . . . . . . 54 [8.2.5 Can\\_HwType](#page-53-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 54 [8.2.6 Extension to Std\\_ReturnType](#page-54-0) . . . . . . . . . . . . . . . . . . 55 [8.2.7 Can\\_ErrorStateType](#page-54-1) . . . . . . . . . . . . . . . . . . . . . . . 55 [8.2.8 Can\\_ControllerStateType](#page-54-2) . . . . . . . . . . . . . . . . . . . . 55 [8.2.9 Can\\_ErrorType](#page-55-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 56 [8.2.10 Can\\_TimeStampType](#page-56-0) . . . . . . . . . . . . . . . . . . . . . . 57 [8.3 Function Definitions](#page-56-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 57 [8.3.1 Services affecting the complete hardware unit](#page-56-2) . . . . . . . . 57 [8.3.1.1 Can\\_Init](#page-56-3) . . . . . . . . . . . . . . . . . . . . . . . . . 57 [8.3.1.2 Can\\_GetVersionInfo](#page-57-0) . . . . . . . . . . . . . . . . . . 58 [8.3.1.3 Can\\_DeInit](#page-58-0) . . . . . . . . . . . . . . . . . . . . . . . 59 [8.3.2 Services affecting one single CAN Controller](#page-59-0) . . . . . . . . . 60 [8.3.2.1 Can\\_SetBaudrate](#page-59-1) . . . . . . . . . . . . . . . . . . . 60 [8.3.2.2 Can\\_SetControllerMode](#page-60-0) . . . . . . . . . . . . . . . . 61 [8.3.2.3 Can\\_DisableControllerInterrupts](#page-62-0) . . . . . . . . . . . 63 [8.3.2.4 Can\\_EnableControllerInterrupts](#page-63-0) . . . . . . . . . . . . 64 [8.3.2.5 Can\\_CheckWakeup](#page-64-0) . . . . . . . . . . . . . . . . . . 65 [8.3.2.6 Can\\_GetControllerErrorState](#page-65-0) . . . . . . . . . . . . . 66 [8.3.2.7 Can\\_GetControllerMode](#page-66-0) . . . . . . . . . . . . . . . . 67 [8.3.2.8 canGetControllerRxErrorCounter](#page-67-1) . . . . . . . . . . . 68 [8.3.2.9 Can\\_GetControllerTxErrorCounter](#page-68-0) . . . . . . . . . . 69 [8.3.2.10 Can\\_GetCurrentTime](#page-70-0) . . . . . . . . . . . . . . . . . 71 [8.3.2.11 Can\\_EnableEgressTimeStamp](#page-71-0) . . . . . . . . . . . . 72 [8.3.2.12 Can\\_GetEgressTimeStamp](#page-72-0) . . . . . . . . . . . . . . 73 [8.3.2.13 Can\\_GetIngressTimeStamp](#page-74-0) . . . . . . . . . . . . . . 75 [8.3.3 Services affecting a Hardware Handle](#page-75-0) . . . . . . . . . . . . . 76 [8.3.3.1 Can\\_Write](#page-75-1) . . . . . . . . . . . . . . . . . . . . . . . . 76

[8.4 Call-back notifications](#page-78-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 79 [8.4.1 Call-out function](#page-78-2) . . . . . . . . . . . . . . . . . . . . . . . . . 79 [8.4.2 Enabling/Disabling wakeup notification](#page-79-4) . . . . . . . . . . . . 80

[8.5 Scheduled functions](#page-79-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 80 [8.5.1](#page-80-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 81 [8.5.1.1 Can\\_MainFunction\\_Write](#page-80-2) . . . . . . . . . . . . . . . 81 [8.5.1.2 Can\\_MainFunction\\_Read](#page-81-1) . . . . . . . . . . . . . . . 82 [8.5.1.3 Can\\_MainFunction\\_BusOff](#page-82-0) . . . . . . . . . . . . . . 83 [8.5.1.4 Can\\_MainFunction\\_Wakeup](#page-82-1) . . . . . . . . . . . . . . 83 [8.5.1.5 Can\\_MainFunction\\_Mode](#page-83-1) . . . . . . . . . . . . . . . 84

[8.6 Expected Interfaces](#page-83-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 84 [8.6.1 Mandatory Interfaces](#page-83-3) . . . . . . . . . . . . . . . . . . . . . . 84 [8.6.2 Optional Interfaces](#page-84-1) . . . . . . . . . . . . . . . . . . . . . . . . 85 [8.6.3 Configurable Interfaces](#page-85-0) . . . . . . . . . . . . . . . . . . . . . 86

[9 Sequence diagrams](#page-86-0) 87

[10 Configuration specification](#page-87-0) 88

[11 Not applicable requirements](#page-156-0) 157

[A Change history of AUTOSAR traceable items](#page-157-0) 158

12 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

[lease R24-11](#page-157-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 158 [A.1.1 Added Constraints in R24-11](#page-157-2) . . . . . . . . . . . . . . . . . . 158 [A.1.2 Changed Constraints in R24-11](#page-157-3) . . . . . . . . . . . . . . . . 158

[A.1 Traceable item history of this document according to AUTOSAR Re-](#page-157-1)

[9.1 Interaction between Can and CanIf module](#page-86-1) . . . . . . . . . . . . . . . 87 [9.2 Wakeup sequence](#page-86-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 87

[10.1 How to read this chapter](#page-87-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 88 [10.2 Containers and configuration parameters](#page-87-2) . . . . . . . . . . . . . . . . . 88 [10.2.1 Can](#page-95-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 96 [10.2.2 CanGeneral](#page-95-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 96 [10.2.3 CanController](#page-102-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 103 [10.2.4 CanControllerBaudrateConfig](#page-109-0) . . . . . . . . . . . . . . . . . 110 [10.2.5 CanControllerFdBaudrateConfig](#page-112-0) . . . . . . . . . . . . . . . . 113 [10.2.6 CanPartialNetwork](#page-115-0) . . . . . . . . . . . . . . . . . . . . . . . . 116 [10.2.7 CanPnFrameDataMaskSpec](#page-118-0) . . . . . . . . . . . . . . . . . . 119 [10.2.8 CanHardwareObject](#page-119-0) . . . . . . . . . . . . . . . . . . . . . . . 120 [10.2.9 CanHwFilter](#page-125-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 126 [10.2.10 CanConfigSet](#page-126-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 127 [10.2.11 CanMainFunctionRWPeriods](#page-127-0) . . . . . . . . . . . . . . . . . . 128 [10.2.12 CanTTController](#page-128-0) . . . . . . . . . . . . . . . . . . . . . . . . . 129 [10.2.13 CanTTHardwareObjectTrigger](#page-137-0) . . . . . . . . . . . . . . . . . 138 [10.2.14 CanXLGeneral](#page-141-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 142 [10.2.15 CanXLController](#page-142-0) . . . . . . . . . . . . . . . . . . . . . . . . . 143 [10.2.16 CanXLHardwareObject](#page-145-0) . . . . . . . . . . . . . . . . . . . . . 146 [10.2.17 CanXLHwFilter](#page-146-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 147 [10.2.18 CanXLBaudrateConfig](#page-146-1) . . . . . . . . . . . . . . . . . . . . . 147 [10.2.19 CanXLEthEgressFifo](#page-151-0) . . . . . . . . . . . . . . . . . . . . . . 152 [10.2.20 CanXLEthIngressFifo](#page-153-0) . . . . . . . . . . . . . . . . . . . . . . 154

[A.1.3 Deleted Constraints in R24-11](#page-157-4) . . . . . . . . . . . . . . . . . 158 [A.1.4 Added Specification Items in R24-11](#page-157-5) . . . . . . . . . . . . . . 158 [A.1.5 Changed Specification Items in R24-11](#page-157-6) . . . . . . . . . . . . 158 [A.1.6 Deleted Specification Items in R24-11](#page-158-0) . . . . . . . . . . . . . 159

<span id="page-13-0"></span>**1 Introduction and functional Overview**

trollers that are belonging to the same CAN Hardware Unit.

a hardware independent API to the upper layer.

Acronyms and abbreviations and a diagram in [\[1\]](#page-18-2).

long to the same CAN Hardware Unit.

[\[SRS\\_SPAL\\_12092\]](#page-25-0)).

This specification specifies the functionality, API and the configuration of the AUTOSAR

The Can module is part of the lowest layer, performs the hardware access and offers

The only upper layer that has access to the Can module is the CanIf module (see also

The Can module provides services for initiating transmissions and calls the callback functions of the CanIf module for notifying events, independently from the hardware. Furthermore, it provides services to control the behavior and state of the CAN con-

Several CAN controllers can be controlled by a single Can module as long as they be-

For a closer description of CAN controller and CAN Hardware Unit see chapter

14 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

Basic Software module CAN Driver (called "Can module" in this document).

<span id="page-14-0"></span>**2 Acronyms and Abbreviations**

**Description:**

by one CAN driver.

Data (SDU). (see[\[2\]](#page-18-3))

(see[\[2\]](#page-18-3))

ISR Interrupt Service Routine

MCAL Microcontroller Abstraction Layer

won the arbitration.

different networks.

SPAL Standard Peripheral Abstraction Layer

havior.

CAN controller A CAN controller serves exactly one physical channel.

A CAN Hardware Unit may consists of one or multiple CAN controllers of the same type and one or multiple CAN RAM areas. The CAN Hardware Unit is either on-chip, or an external device. The CAN Hardware Unit is represented

CAN hardware unit / CAN controller. A Hardware Object is defined as L-PDU

The Hardware Receive Handle (HRH) is defined and provided by the CAN Driver. Each HRH typically represents just one hardware object. The HRH

The Hardware Transmit Handle (HTH) is defined and provided by the CAN Driver. Each HTH typically represents just one or multiple hardware objects

Transmission of a high-priority L-PDU is prevented by the presence of a pend-

ically each handle represents an L-PDU, which is a constant structure with

In this case a lower priority L-PDU from another node can prevent sending the own higher priority L-PDU. Here the higher priority L-PDU cannot participate in arbitration during network access because the lower priority L-PDU already

Network. Different physical channels of the CAN hardware unit may access

CAN L-PDU Data Link Layer Protocol Data Unit. Consists of Identifier, Data Length and

CAN L-SDU Data Link Layer Service Data Unit. Data that is transported inside the L-PDU.

Hardware Object A CAN hardware object is defined as a PDU buffer inside the CAN RAM of the

buffer inside the CAN RAM of the CAN Hardware Unit.

that are configured as hardware transmit buffer pool.

L-PDU Handle The L-PDU handle is defined and placed inside the CanIf module layer. Typ-

Physical Channel A physical channel represents an interface from a CAN controller to the CAN

Priority The Priority of a CAN L-PDU is represented by the CAN Identifier. The lower the numerical value of the identifier, the higher the priority. SFR Special Function Register. Hardware register that controls the controller be-

**Table 2.1: Acronyms and Abbreviations**

15 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

ing low-priority L-PDU in the same transmit hardware object.

A time gap occurs between two consecutive transmit L-PDUs.

DLC Data Length Code (part of CAN message describes the SDU length)

can be used to optimize software filtering.

information for Tx/Rx processing.

**Abbreviation /**

CAN Hardware

Hardware Receive Handle (HRH)

Hardware Transmit Handle (HTH)

Inner Priority Inver-

Outer Priority In-

sion

version

**Acronym:**

Unit

<span id="page-15-0"></span>**2.1 Priority Inversion**

**Figure 2.1: Inner Priority Inversion**

"If only a single transmit buffer is used inner priority inversion may occur. Because of low priority a message stored in the buffer waits until the "traffic on the bus calms down". During the waiting time this message could prevent a message of higher priority

16 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

generated by the same microcontroller from being transmitted over the bus."[1](#page-15-1)

<span id="page-15-1"></span><sup>1</sup>Picture and text by CiA (CAN in Automation)

**Figure 2.2: Outer Priority Inversion**

"The problem of outer priority inversion may occur in some CAN implementations. Let us assume that a CAN node wishes to transmit a package of consecutive messages with high priority, which are stored in different message buffers. If the interframe space between these messages on the CAN network is longer than the minimum space defined by the CAN standard, a second node is able to start the transmission of a lower priority message. The minimum interframe space is determined by the Intermission field, which consists of 3 recessive bits. A message, pending during the transmission of another message, is started during the Bus Idle period, at the earliest in the bit following the Intermission field. The exception is that a node with a waiting transmission message will interpret a dominant bit at the third bit of Intermission as Start-of-Frame bit and starts transmission with the first identifier bit without first transmitting an SOF bit. The internal processing time of a CAN module has to be short enough to send out consecutive messages with the minimum interframe space to avoid the outer priority

17 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

inversion under all the scenarios mentioned."[2](#page-16-0)

<span id="page-16-0"></span><sup>2</sup>Text and image by CiA (CAN in Automation)

<span id="page-17-0"></span>**2.2 CAN Hardware Unit**

separate Hardware Objects.

The CAN Hardware Unit combines one or several CAN controllers, which may be located on-chip or as external standalone devices of the same type, with common or

Following figure shows a CAN Hardware Unit consisting of two CAN controllers connected to two Physical Channels:

**Figure 2.3: Physical Controller**

<span id="page-18-0"></span>**3 Related Documentation**

AUTOSAR\_CP\_SWS\_CANInterface

AUTOSAR\_CP\_SWS\_BSWGeneral

AUTOSAR\_CP\_SWS\_MCUDriver

<span id="page-18-6"></span>[5] Specification of ECU State Manager

AUTOSAR\_CP\_RS\_SPALGeneral

<span id="page-18-7"></span>[6] General Requirements on SPAL

<http://www.can-cia.org>

of service data unit types <http://www.can-cia.org>

<span id="page-18-1"></span>**3.1 Related specification**

quired specification for CAN Driver.

General), which is also valid for CAN Driver.

[3] General Specification of Basic Software Modules

AUTOSAR\_CP\_SWS\_ECUStateManager

<span id="page-18-8"></span>[7] CiA 610-1 version 1.0.0 (DSP) - CAN XL specifications and test plans - Part 1:

<span id="page-18-9"></span>[8] CiA 611-1 version 1.0.0 (DSP) - CAN XL higher layer functions - Part 1: Definition

AUTOSAR provides a General Specification on Basic Software modules [\[3\]](#page-18-4) (SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

19 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

Data link layer and physical coding sub-layer requirements

<span id="page-18-2"></span>[1] Specification of CAN Interface

<span id="page-18-5"></span>[4] Specification of MCU Driver

<span id="page-18-4"></span><span id="page-18-3"></span>[2] IEC: The Basic Model, IEC Norm

<span id="page-19-0"></span>**4 Constraints and assumptions**

The Can module does not support CAN remote frames.

*Upstream requirements:* [SRS\\_Can\\_01147](#page-24-0)

*Upstream requirements:* [SRS\\_Can\\_01147](#page-24-0)

<span id="page-19-2"></span>**4.2 Applicability to car domains**

A CAN controller always corresponds to one physical channel. It is allowed to connect physical channels on bus side. Regardless the CanIf module will treat the concerned

A few CAN hardware units support the possibility to combine several CAN controllers by using the CAN RAM, to extend the number of message objects for one CAN controller. These combined CAN controller are handled as one controller by the Can mod-

dThe Can module shall not transmit messages triggered by remote transmission re-

dThe Can module shall initialize the CAN HW to ignore any remote transmission re-

The Can module can be used for any application, where the CAN protocol is used.

20 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

<span id="page-19-1"></span>**4.1 Limitations**

<span id="page-19-4"></span>**[SWS\_Can\_00237]**

<span id="page-19-3"></span>**[SWS\_Can\_00236]**

ule.

quests.c

quests.c

CAN controllers separately.

<span id="page-20-0"></span>**5 Dependencies to other modules**

The configuration elements described in Chapter [10](#page-87-0) can be referenced by other BSW

dIf the CAN controller is on-chip, the Can module shall not use any service of other

dThe function Can\_Init shall initialize all on-chip hardware resources that are used by the CAN controller. The only exception to this is the digital I/O pin configuration (of pins

**[SWS\_Can\_00240]** dThe Mcu module (SPAL see [\[4\]](#page-18-5)) shall configure register settings

Implementation hint: The Mcu module shall be initialized before initializing the Can

Implementation hint: If the Can module uses services of other MCAL drivers (e.g. SPI), it must be ensured that these drivers are up and running before initializing the

In this case the CAN driver is not any more part of the µC abstraction layer but put part of the ECU abstraction layer. Therefore it is (theoretically) allowed to use any µC abstraction layer driver it needs.

21 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

The sequence of initialization of different drivers is partly specified in [\[5\]](#page-18-6).

, the Can module shall use services of other

<span id="page-20-1"></span>**5.1 Static Configuration**

modules for their configuration.

*Upstream requirements:* [SRS\\_BSW\\_00005](#page-22-1)

*Upstream requirements:* [SRS\\_BSW\\_00377](#page-23-0)

that are 'shared' with other modules.c

*Upstream requirements:* [SRS\\_BSW\\_00005](#page-22-1) dIf an off-chip CAN controller is used[3](#page-20-3)

used by CAN), which is done by the port driver.c

<span id="page-20-2"></span>**5.2 Driver Services**

<span id="page-20-4"></span>**[SWS\_Can\_00238]**

<span id="page-20-6"></span>**[SWS\_Can\_00239]**

drivers.c

module.

<span id="page-20-5"></span>**[SWS\_Can\_00242]**

Can module.

<span id="page-20-3"></span>3

MCAL drivers (e.g. SPI).c

**[SWS\_Can\_00244]** dThe Can module shall use the synchronous APIs of the underlying MCAL drivers and shall not provide callback functions that can be called by the

Thus the type of connection between µC and CAN Hardware Unit has only impact on

**[SWS\_Can\_00280]** dIn special hardware cases, the Can module shall poll for events

**[SWS\_Can\_00281]** dThe Can module shall use the OsCounter provided by the system service for timeout detection in case the hardware does not react in the expected time

Implementation hint: The blocking time of the Can module function that is waiting for hardware reaction shall be shorter than the CAN main function (i.e. Can\_MainFunction\_Read) trigger period, because the CAN main functions can't be

dThe Can module interacts among other modules (eg. Default Error Tracer (DET), Ecu State Manager (ECUM)) with the CanIf module in a direct way. This document never specifies the actual origin of a request or the actual destination of a notification. The

**[SWS\_Can\_00436]** dCan\_GeneralTypes.h shall contain all types and constants that

22 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

are shared among the AUTOSAR CAN modules Can, CanIf and CanTrcv.c

MCAL drivers.c

of the hardware.c

used for that purpose.

<span id="page-21-3"></span>**[SWS\_Can\_00058]**

<span id="page-21-2"></span>**5.5 File Structure**

<span id="page-21-1"></span>**5.4 Can module Users**

*Upstream requirements:* [SRS\\_SPAL\\_12092](#page-25-0)

driver only sees the CanIf module as origin and destination.c

implementation and not on the API.

(hardware malfunction) to prevent endless loops.c

<span id="page-21-0"></span>**5.3 System Services**

<span id="page-22-0"></span>**6 Requirements Tracing**

<span id="page-22-1"></span>**[SRS\_BSW\_00005]** Modules of the µC Abstraction Layer

<span id="page-22-3"></span>**[SRS\_BSW\_00007]** All Basic SW Modules written in C

<span id="page-22-9"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall be

function

<span id="page-22-17"></span>**[SRS\_BSW\_00159]** All modules of the AUTOSAR Basic

modules

<span id="page-22-4"></span>**[SRS\_BSW\_00306]** AUTOSAR Basic Software Modules

<span id="page-22-5"></span>**[SRS\_BSW\_00308]** AUTOSAR Basic Software Modules

<span id="page-22-6"></span>**[SRS\_BSW\_00309]** All AUTOSAR Basic Software

<span id="page-22-13"></span>**[SRS\_BSW\_00323]** All AUTOSAR Basic Software

<span id="page-22-7"></span>**[SRS\_BSW\_00330]** It shall be allowed to use macros

<span id="page-22-12"></span>**[SRS\_BSW\_00331]** All Basic Software Modules shall

<span id="page-22-15"></span>**[SRS\_BSW\_00336]** Basic SW module shall be able to shutdown

<span id="page-22-10"></span>**[SRS\_BSW\_00344]** BSW Modules shall support link-time configuration

<span id="page-22-8"></span>**[SRS\_BSW\_00347]** A Naming seperation of different

place

information

independent

plausibility checks

<span id="page-22-2"></span>**[SRS\_BSW\_00164]** The Implementation of interrupt

<span id="page-22-18"></span>**[SRS\_BSW\_00167]** All AUTOSAR Basic Software

configuration

**Requirement Description Satisfied by**

horizontal interfaces

C 2012 Standard.

(MCAL) may not have hard coded

able to initialize variables and hardware in a separate initialization

language shall conform to the MISRA

Software shall support a tool based

service routines shall be done by the Operating System, complex drivers or

Modules shall provide configuration rules and constraints to enable

shall be compiler and platform

shall not define global data in their header files, but in the C file

Modules shall indicate all global data with read-only purposes by explicitly assigning the const keyword

Modules shall check passed API

instead of functions where source code is used and runtime is critical

strictly separate error and status

instances of BSW drivers shall be in

parameters for validity

<span id="page-22-16"></span>**[SRS\_BSW\_00312]** Shared code shall be reentrant [\[SWS\\_Can\\_00214\]](#page-76-0) [\[SWS\\_Can\\_00231\]](#page-62-1)

<span id="page-22-11"></span>**[SRS\_BSW\_00337]** Classification of development errors [\[SWS\\_Can\\_00026\]](#page-48-4) [\[SWS\\_Can\\_00104\]](#page-47-3)

5

23 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

<span id="page-22-14"></span>**[RS\_Ids\_00810]** Basic SW security events [\[SWS\\_Can\\_91022\]](#page-50-1) [\[SWS\\_Can\\_91023\]](#page-50-2)

[\[SWS\\_Can\\_91024\]](#page-50-3)

[\[SWS\\_Can\\_00079\]](#page-26-2)

[\[SWS\\_Can\\_00250\]](#page-36-2)

[\[SWS\\_Can\\_00022\]](#page-87-3)

[\[SWS\\_Can\\_00033\]](#page-26-3)

[\[SWS\\_Can\\_00024\]](#page-87-4)

[\[SWS\\_Can\\_00079\]](#page-26-2)

[\[SWS\\_Can\\_00079\]](#page-26-2)

[\[SWS\\_Can\\_00079\]](#page-26-2)

[\[SWS\\_Can\\_91018\]](#page-67-0)

[\[SWS\\_Can\\_00079\]](#page-26-2)

[\[SWS\\_Can\\_91002\]](#page-58-1)

[\[SWS\\_Can\\_00021\]](#page-37-0)

[\[SWS\\_Can\\_00077\]](#page-27-1)

[\[SWS\\_Can\\_00232\]](#page-63-1) [\[SWS\\_Can\\_00233\]](#page-75-2)

[\[SWS\\_Can\\_00026\]](#page-48-4) [\[SWS\\_Can\\_00513\]](#page-68-1) [\[SWS\\_Can\\_00514\]](#page-68-2) [\[SWS\\_Can\\_00518\]](#page-69-0) [\[SWS\\_Can\\_00519\]](#page-69-1) [\[SWS\\_Can\\_91006\]](#page-66-1) [\[SWS\\_Can\\_91007\]](#page-66-2) [\[SWS\\_Can\\_91017\]](#page-67-2)

[\[SWS\\_Can\\_00039\]](#page-54-3) [\[SWS\\_Can\\_00104\]](#page-47-3)

[\[SWS\\_Can\\_00238\]](#page-20-4) [\[SWS\\_Can\\_00242\]](#page-20-5)

4

[\[SWS\\_Can\\_00506\]](#page-77-1)

[\[SWS\\_Can\\_00223\]](#page-56-4)

[\[SWS\\_Can\\_00031\]](#page-80-3)

[\[SWS\\_Can\\_00239\]](#page-20-6)

[\[SWS\\_Can\\_00089\]](#page-48-5)

[\[SWS\\_Can\\_00021\]](#page-37-0)

[\[SWS\\_Can\\_00021\]](#page-37-0)

[\[SWS\\_Can\\_91016\]](#page-67-3)

[\[SWS\\_Can\\_00223\]](#page-56-4)

[\[SWS\\_Can\\_00110\]](#page-79-6)

[\[SWS\\_Can\\_00291\]](#page-38-1)

[\[SWS\\_Can\\_00506\]](#page-77-1)

[\[SWS\\_Can\\_00218\]](#page-77-2)

[\[SWS\\_Can\\_00062\]](#page-37-1)

[\[SWS\\_Can\\_00089\]](#page-48-5) [\[SWS\\_Can\\_00506\]](#page-77-1) [\[SWS\\_Can\\_91011\]](#page-58-2) [\[SWS\\_Can\\_91012\]](#page-58-3)

[\[SWS\\_Can\\_00271\]](#page-35-0) [\[SWS\\_Can\\_00364\]](#page-44-1)

[\[SWS\\_Can\\_00517\]](#page-69-2) [\[SWS\\_Can\\_91005\]](#page-65-1)

[\[SWS\\_Can\\_91005\]](#page-65-1) [\[SWS\\_Can\\_91016\]](#page-67-3)

[\[SWS\\_Can\\_00031\]](#page-80-3) [\[SWS\\_Can\\_00108\]](#page-81-2) [\[SWS\\_Can\\_00109\]](#page-82-2) [\[SWS\\_Can\\_00112\]](#page-82-3)

[\[SWS\\_Can\\_00245\]](#page-28-1) [\[SWS\\_Can\\_00246\]](#page-28-2)

[\[SWS\\_Can\\_00049\]](#page-62-2) [\[SWS\\_Can\\_00050\]](#page-64-1)

**Requirement Description Satisfied by**

standard return type shall be defined

implemented by AUTOSAR Basic Software Modules shall be void

Modules shall not return specific development error codes via the API

AUTOSAR Basic Software Module shall be named according the defined

<span id="page-23-17"></span>**[SRS\_BSW\_00357]** For success/failure of an API call a

<span id="page-23-11"></span>**[SRS\_BSW\_00358]** The return type of init() functions

<span id="page-23-9"></span>**[SRS\_BSW\_00369]** All AUTOSAR Basic Software

<span id="page-23-20"></span>**[SRS\_BSW\_00373]** The main processing function of each

convention

<span id="page-23-3"></span>**[SRS\_BSW\_00375]** Basic Software Modules shall report wake-up reasons

<span id="page-23-0"></span>**[SRS\_BSW\_00377]** A Basic Software Module can return

<span id="page-23-6"></span>**[SRS\_BSW\_00405]** BSW Modules shall support multiple configuration sets

<span id="page-23-12"></span>**[SRS\_BSW\_00414]** Init functions shall have a pointer to a

parameter

<span id="page-23-18"></span>**[SRS\_BSW\_00428]** A BSW module shall state if its main

sequence

<span id="page-23-19"></span>**[SRS\_BSW\_00432]** Modules should have separate main

<span id="page-23-7"></span>**[SRS\_BSW\_00438]** Configuration data shall be defined in a structure

<span id="page-23-16"></span>**[SRS\_BSW\_00449]** BSW Service APIs used by Autosar

<span id="page-23-15"></span>**[SRS\_Can\_01005]** The CAN Interface shall perform a

PDUs

<span id="page-23-2"></span>**[SRS\_Can\_01041]** The CAN Driver shall implement an

<span id="page-23-4"></span>**[SRS\_Can\_01042]** The CAN Driver shall support

sets

<span id="page-23-13"></span>**[SRS\_Can\_01043]** The CAN Driver shall provide a

Std\_ReturnType

<span id="page-23-14"></span>**[SRS\_BSW\_00416]** The sequence of modules to be

<span id="page-23-10"></span>**[SRS\_BSW\_00386]** The BSW shall specify the

<span id="page-23-5"></span>**[SRS\_BSW\_00404]** BSW Modules shall support

a module specific types

post-build configuration

detecting an error

<span id="page-23-8"></span>**[SRS\_BSW\_00385]** List possible error notifications [\[SWS\\_Can\\_00104\]](#page-47-3)

configuration and conditions for

configuration structure as single

initialized shall be configurable

processing function(s) has to be executed in a specific order or

processing functions for read/receive and write/transmit data path

Application Software shall return a

check for correct DLC of received

dynamic selection of configuration

service to enable/disable interrupts of

5

24 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

interface for initialization

the CAN Controller.

<span id="page-23-1"></span>**[SRS\_BSW\_00406]** API handling in uninitialized state [\[SWS\\_Can\\_00103\]](#page-27-2) [\[SWS\\_Can\\_00512\]](#page-68-3)

[\[SWS\\_Can\\_00279\]](#page-42-0) [\[SWS\\_Can\\_00396\]](#page-42-3)

[\[SWS\\_Can\\_00212\]](#page-76-1) [\[SWS\\_Can\\_00213\]](#page-76-2)

[\[SWS\\_Can\\_00017\]](#page-60-1) [\[SWS\\_Can\\_91010\]](#page-36-3)

[\[SWS\\_Can\\_00235\]](#page-84-0) [\[SWS\\_Can\\_00271\]](#page-35-0)

[\[SWS\\_Can\\_00020\]](#page-35-1) [\[SWS\\_Can\\_00234\]](#page-83-0)

[\[SWS\\_Can\\_00011\]](#page-41-1) [\[SWS\\_Can\\_00012\]](#page-43-0)

[\[SWS\\_Can\\_00272\]](#page-35-2) [\[SWS\\_Can\\_00273\]](#page-36-4)

[\[SWS\\_Can\\_00277\]](#page-40-1) [\[SWS\\_Can\\_00401\]](#page-40-2) [\[SWS\\_Can\\_00402\]](#page-40-3) [\[SWS\\_Can\\_00403\]](#page-40-0)

[\[SWS\\_Can\\_00236\]](#page-19-3) [\[SWS\\_Can\\_00237\]](#page-19-4)

[\[SWS\\_Can\\_91002\]](#page-58-1) [\[SWS\\_Can\\_91009\]](#page-28-3)

[\[SWS\\_Can\\_00515\]](#page-68-4) [\[SWS\\_Can\\_00520\]](#page-69-3)

[\[SWS\\_Can\\_00214\]](#page-76-0)

[\[SWS\\_Can\\_00016\]](#page-39-1)

[\[SWS\\_Can\\_00364\]](#page-44-1)

[\[SWS\\_Can\\_00274\]](#page-36-5)

[\[SWS\\_Can\\_00007\]](#page-45-2)

[\[SWS\\_Can\\_00048\]](#page-35-3)

[\[SWS\\_Can\\_00506\]](#page-77-1)

[\[SWS\\_Can\\_00099\]](#page-45-3)

[\[SWS\\_Can\\_00100\]](#page-38-2)

[\[SWS\\_Can\\_00062\]](#page-37-1)

[\[SWS\\_Can\\_00502\]](#page-78-3)

[\[SWS\\_Can\\_00501\]](#page-42-4)

[\[SWS\\_Can\\_91010\]](#page-36-3)

[\[SWS\\_Can\\_91008\]](#page-66-3)

4

**Requirement Description Satisfied by**

reception indication service.

dynamic transmission request service

transmission confirmation service

notification for controller wake-up

consistency of received L-PDUs

shall be configurable to be detected by polling or by an interrupt

situation where a wakeup by bus occurs during the same time the transition to standby/sleep is in

detect notification events message object specific by CAN-Interrupt and

or several TX Hardware Objects

offer a CAN Controller specific interface for initialization

CAN and CAN FD frames

interface for de-initialization

controller error state

function to return the current CAN

function to return the current CAN controller Rx and Tx error counters

5

25 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

multiplexed transmission

notification for bus-off state

bus-off automatically

service to change the CAN controller

<span id="page-24-12"></span>**[SRS\_Can\_01045]** The CAN Driver shall offer a

<span id="page-24-18"></span>**[SRS\_Can\_01049]** The CAN Driver shall provide a

<span id="page-24-9"></span>**[SRS\_Can\_01051]** The CAN Driver shall provide a

<span id="page-24-6"></span>**[SRS\_Can\_01053]** The CAN Driver shall provide a

<span id="page-24-2"></span>**[SRS\_Can\_01054]** The CAN Driver shall provide a

<span id="page-24-4"></span>**[SRS\_Can\_01055]** CAN Driver shall provide a

mode.

events

<span id="page-24-11"></span>**[SRS\_Can\_01059]** The CAN Driver shall guarantee data

<span id="page-24-5"></span>**[SRS\_Can\_01060]** The CAN driver shall not recover from

<span id="page-24-15"></span>**[SRS\_Can\_01062]** Each event for each CAN Controller

<span id="page-24-3"></span>**[SRS\_Can\_01122]** The CAN driver shall support the

<span id="page-24-19"></span>**[SRS\_Can\_01130]** Receive Status Interface of CAN Interface

<span id="page-24-14"></span>**[SRS\_Can\_01132]** The CAN driver shall be able to

<span id="page-24-10"></span>**[SRS\_Can\_01134]** The CAN Driver shall support

polling

<span id="page-24-8"></span>**[SRS\_Can\_01135]** It shall be possible to configure one

<span id="page-24-7"></span>**[SRS\_Can\_01139]** The CAN Interface and Driver shall

<span id="page-24-0"></span>**[SRS\_Can\_01147]** The CAN Driver shall not support remote frames

<span id="page-24-20"></span>**[SRS\_Can\_01160]** Padding of bytes due to discrete CAN FD DLC

<span id="page-24-13"></span>**[SRS\_Can\_01162]** CAN Interface shall support classic

<span id="page-24-1"></span>**[SRS\_Can\_01166]** The CAN Driver shall implement an

<span id="page-24-16"></span>**[SRS\_Can\_01167]** The CAN Driver shall provide a

<span id="page-24-17"></span>**[SRS\_Can\_01170]** The CAN Driver shall provide a

progress

[\[SWS\\_CAN\\_91025\]](#page-71-1) [\[SWS\\_CAN\\_91026\]](#page-70-1) [\[SWS\\_CAN\\_91027\]](#page-72-1) [\[SWS\\_CAN\\_91028\]](#page-74-1)

[\[SWS\\_Can\\_00026\]](#page-48-4) [\[SWS\\_Can\\_00031\]](#page-80-3) [\[SWS\\_Can\\_00108\]](#page-81-2) [\[SWS\\_Can\\_00109\]](#page-82-2)

[\[SWS\\_Can\\_00245\]](#page-28-1) [\[SWS\\_Can\\_00246\]](#page-28-2)

[\[SWS\\_Can\\_00059\]](#page-38-3) [\[SWS\\_Can\\_00060\]](#page-42-5)

[\[SWS\\_Can\\_00271\]](#page-35-0) [\[SWS\\_Can\\_00364\]](#page-44-1)

[\[SWS\\_CAN\\_91029\]](#page-56-5)

[\[SWS\\_Can\\_00112\]](#page-82-3)

[\[SWS\\_Can\\_00235\]](#page-84-0)

[\[SWS\\_Can\\_00257\]](#page-30-1)

[\[SWS\\_Can\\_00011\]](#page-41-1)

[\[SWS\\_Can\\_00372\]](#page-32-2)

[\[SWS\\_Can\\_00058\]](#page-21-3)

[\[SWS\\_Can\\_00053\]](#page-36-6)

[\[SWS\\_Can\\_00033\]](#page-26-3)

[\[SWS\\_Can\\_00017\]](#page-60-1)

[\[SWS\\_Can\\_00021\]](#page-37-0)

[\[SWS\\_Can\\_00021\]](#page-37-0)

[\[SWS\\_Can\\_00407\]](#page-37-2)

[\[SWS\\_Can\\_00024\]](#page-87-4)

[\[SWS\\_Can\\_00089\]](#page-48-5) [\[SWS\\_Can\\_00091\]](#page-48-6)

4

**Requirement Description Satisfied by**

shall secure that the first message on the bus is the wakeup frame.

AUTOSAR Basic Software shall implement notification mechanisms of

static configuration of notification

wake-up conditions depending on the

from a wake-up interrupt shall report

capabilities shall use application

drivers and handlers

interface for initialization

selected operation mode

blocking implementation

its handler or manager

the configured resources

resetting the interrupt flags and calling the according notification

different operation modes shall provide a service for mode selection

modules shall allow the configuration of specific module parameter types at

specific behavior after a development

of controller registers shall apply to all

**Table 6.1: Requirements Tracing**

26 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

shall be combined and forwarded

the wake-up reason

<span id="page-25-14"></span>**[SRS\_Can\_01181]** If partial networking is used, the ECU

<span id="page-25-12"></span>**[SRS\_SPAL\_00157]** All drivers and handlers of the

<span id="page-25-16"></span>**[SRS\_SPAL\_12056]** All driver modules shall allow the

mechanism

<span id="page-25-2"></span>**[SRS\_SPAL\_12057]** All driver modules shall implement an

<span id="page-25-10"></span>**[SRS\_SPAL\_12063]** All driver modules shall only support raw value mode

<span id="page-25-5"></span>**[SRS\_SPAL\_12069]** All drivers of the SPAL that wake up

<span id="page-25-11"></span>**[SRS\_SPAL\_12075]** All drivers with random streaming

buffers

<span id="page-25-0"></span>**[SRS\_SPAL\_12092]** The driver's API shall be accessed by

<span id="page-25-6"></span>**[SRS\_SPAL\_12125]** All driver modules shall only initialize

function

<span id="page-25-15"></span>**[SRS\_SPAL\_12169]** All driver modules that provide

<span id="page-25-8"></span>**[SRS\_SPAL\_12263]** The implementation of all driver

<span id="page-25-9"></span>**[SRS\_SPAL\_12265]** Configuration data shall be kept constant

<span id="page-25-13"></span>**[SRS\_SPAL\_12448]** All driver modules shall have a

link time

<span id="page-25-7"></span>**[SRS\_SPAL\_12461]** Specific rules regarding initialization

<span id="page-25-17"></span>**[SRS\_SPAL\_12463]** The register initialization settings

error detection

driver implementations

<span id="page-25-1"></span>**[SRS\_SPAL\_12129]** The ISRs shall be responsible for

<span id="page-25-4"></span>**[SRS\_SPAL\_12077]** All drivers shall provide a non

<span id="page-25-3"></span>**[SRS\_SPAL\_12067]** All driver modules shall set their

<span id="page-26-0"></span>**7 Functional Specification**

Data Length and pointer to L-SDU as parameter.

See chapter 7.5 for closer description of L-PDU transmission.

See chapter 7.6 for closer description of L-PDU reception.

*Upstream requirements:* [SRS\\_BSW\\_00164,](#page-22-2) [SRS\\_SPAL\\_12129](#page-25-1)

inside the CAN controller hardware.

in AUTOSAR\_SRS\_SPAL (see [\[6\]](#page-18-7)).

Unit interrupts that are needed.c

ISR (if not done automatically by hardware).c

<span id="page-26-3"></span>**[SWS\_Can\_00033]**

the vector table entry.

<span id="page-26-2"></span>**[SWS\_Can\_00079]**

<span id="page-26-1"></span>**7.1 Driver Scope**

eral CAN controllers.

[\[6\]](#page-18-7).c

controller.c

On L-PDU transmission, the Can module writes the L-PDU in an appropriate buffer

On L-PDU reception, the Can module calls the RX indication callback function with ID,

The Can module provides an interface that serves as periodical processing function,

Furthermore, the Can module provides services to control the state of the CAN con-

The Can module is a Basic Software Module that accesses hardware resources. Therefore, it is designed to fulfill the requirements for Basic Software Modules specified

dThe Can module shall implement the interrupt service routines for all CAN Hardware

**[SWS\_Can\_00419]** dThe Can module shall disable all unused interrupts in the CAN

**[SWS\_Can\_00420]** dThe Can module shall reset the interrupt flag at the end of the

Implementation hint: The Can module shall not set the configuration (i.e. priority) of

*Upstream requirements:* [SRS\\_BSW\\_00007,](#page-22-3) [SRS\\_BSW\\_00306,](#page-22-4) [SRS\\_BSW\\_00308,](#page-22-5) [SRS\\_BSW\\_-](#page-22-6)

dThe Can module shall fulfill all design and implementation guidelines described in

One Can module provides access to one CAN Hardware Unit that may consist of sev-

27 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

[00309,](#page-22-6) [SRS\\_BSW\\_00330](#page-22-7)

and which must be called by the Basic Software Scheduler module periodically.

trollers. Bus-off and Wake-up events are notified by means of callback functions.

<span id="page-27-1"></span>**[SWS\_Can\_00077]**

mented.c

generated.c

*Upstream requirements:* [SRS\\_BSW\\_00347](#page-22-8)

The naming convention is as follows:

<span id="page-27-0"></span>**7.2 Driver State Machine**

<span id="page-27-2"></span>**[SWS\_Can\_00103]**

and CAN\_READY. [7.1](#page-28-4) shows the state machine.

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-23-1)

[\[SRS\\_BSW\\_00347\]](#page-22-8) specifies the naming convention.

dFor CAN Hardware Units of different type, different Can modules shall be imple-

<span id="page-27-3"></span>**[SWS\_Can\_00284]** dIn case several CAN Hardware Units (of same or different vendor) are implemented in one ECU the function names, and global variables of the Can modules shall be implemented such that no two functions with the same name are

**[SWS\_Can\_00385]** dThe naming conventions shall be used only in that case, if multi-

**[SWS\_Can\_00386]** dIf only one controller type is used, the original naming conven-

See [\[1\]](#page-18-2) for description how several Can modules are handled by the CanIf module.

The Can module has a very simple state machine, with the two states CAN\_UNINIT

28 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

dAfter power-up/reset, the Can module shall be in the state CAN\_UNINIT.c

ple different CAN controller types on one ECU have to be supported.c

tions without any driver abbreviation extensions are sufficient.c

<Can module name>\_<vendorID>\_<Vendor specific API name><driver abbreviation>()

CAN\_UNINIT

Initial

*Upstream requirements:* [SRS\\_SPAL\\_12057,](#page-25-2) [SRS\\_Can\\_01041](#page-23-2)

*Upstream requirements:* [SRS\\_SPAL\\_12057,](#page-25-2) [SRS\\_Can\\_01041](#page-23-2)

[SetControllerMode](#page-60-2)(CAN\_CS\_STARTED).

can only be set in the function [Can\\_Init](#page-56-6).

*Upstream requirements:* [SRS\\_Can\\_01166](#page-24-1)

initializing all controllers inside the HW unitc

<span id="page-28-0"></span>**7.3 CAN Controller State Machine**

ing all controllers inside the HW Unit.c

<span id="page-28-2"></span>**[SWS\_Can\_00246]**

<span id="page-28-1"></span>**[SWS\_Can\_00245]**

Implementation hint:

Implementation hint:

<span id="page-28-3"></span>**[SWS\_Can\_91009]**

Refer to [\[SWS\\_Can\\_91010\]](#page-36-3).

ration.c

<span id="page-28-4"></span>CAN\_READY

**Figure 7.1: Driver State**

dThe function [Can\\_Init](#page-56-6) shall change the module state to CAN\_READY, after initializ-

dThe function [Can\\_Init](#page-56-6) shall initialize all CAN controllers according to their configu-

Each CAN controller must then be started separately by calling the function [Can\\_-](#page-60-2)

Hardware register settings that have impact on all CAN controllers inside the HW Unit

The ECU State Manager module shall call [Can\\_Init](#page-56-6) at most once during runtime.

dThe function [Can\\_DeInit](#page-58-4) shall change the module state to CAN\_UNINIT before de-

Each CAN controller has complex state machines implemented in hardware. For simplification, the number of states is reduced to the following four basic states in this

29 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

Can\_Init() Can\_DeInit()

description: UNINIT, STOPPED, STARTED and SLEEP.

the required change of the hardware CAN controller state.

behavior (i.e. no hardware recovery in case of bus off).

ware state is then changed inside this callback function.

addition, error frames and acknowledges must not be sent.

<span id="page-29-0"></span>**7.3.1 CAN Controller State Description**

**CAN controller state UNINIT**

**CAN controller state STOPPED**

**CAN controller state STARTED**

causes the controller to be started.

**CAN controller state SLEEP**

Can module does not memorize the state changes.

• Bus-off event

[TION](#page-47-4).

states.

CAN bus.

to be stopped.)

raises callbacks.

• HW wakeup event

Any CAN hardware access is encapsulated by functions of the Can module, but the

The Can module offers the services [Can\\_Init](#page-56-6), [Can\\_SetBaudrate](#page-59-2) and [Can\\_Set-](#page-60-2)[ControllerMode](#page-60-2). These services perform the necessary register settings that cause

These events are indicated either by an interrupt or by a status bit that is polled in the

The Can module does the register settings that are necessary to fulfill the required

Then it notifies the CanIf module with the corresponding callback function. The soft-

In case development errors are enabled and there is a not allowed transition requested by the upper layer, the Can module shall rise the development error [CAN\\_E\\_TRANSI-](#page-47-4)

The Can module does not check the actual state before it performs [Can\\_Write](#page-75-3) or

This chapter describes the required hardware behavior for the different controller

The CAN controller is not initialized. All registers belonging to the CAN module are in reset state, CAN interrupts are disabled. The CAN Controller is not participating on the

In this state the CAN Controller is initialized but does not participate on the bus. In

(Example: For many controllers entering an 'initialization'-mode causes the controller

The controller is in a normal operation mode with complete functionality, which means it participates in the network. For many controllers leaving the 'initialization'-mode

30 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

There are two possibilities for triggering state changes by external events:

[Can\\_MainFunction\\_BusOff](#page-82-4) or [Can\\_MainFunction\\_Wakeup](#page-82-5).

The hardware settings only differ from state STOPPED for CAN hardware that support

dWhen the CAN hardware supports sleep mode and is triggered to transition into SLEEP state, the Can module shall set the controller to the SLEEP state from which

**[SWS\_Can\_00258]** dWhen the CAN hardware does not support sleep mode and is triggered to transition into SLEEP state, the Can module shall emulate a logical SLEEP state from which it returns only, when it is triggered by software to transition into

**[SWS\_Can\_00404]** dThe CAN hardware shall remain in state STOPPED, while the

A state transition is triggered by software with the function [Can\\_SetController-](#page-60-2)[Mode](#page-60-2) with the required transition as parameter. A successful state transition triggered by software is notified by the callback function (CanIf\_ControllerModeIndication). The monitoring whether the requested state is achieved is part of an upper layer module

Some transitions are triggered by events on the bus (hardware). These transitions

The behavior for invalid transitions in production code is undefined. [7.2](#page-31-2) shows all valid

31 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

a sleep mode (wake-up over CAN bus directly supported by CAN hardware).

<span id="page-30-1"></span>**[SWS\_Can\_00257]**

STOPPED state.c

state transitions.

logical SLEEP state is active.c

and is not part of the Can module.

*Upstream requirements:* [SRS\\_SPAL\\_12067](#page-25-3)

the hardware can be woken over CAN Bus.c

<span id="page-30-0"></span>**7.3.2 CAN Controller State Transitions**

cause a notification by means of a callback function.

UNINIT

PowerOff

STOPPED

Can\_DeInit()

PowerON reset

SLEEP

Can\_DeInit()

**Figure 7.2: Controller State Machine**

<span id="page-31-3"></span>**[SWS\_Can\_00259]** dThe function [Can\\_Init](#page-56-6) shall set all CAN controllers in the state

When the function [Can\\_Init](#page-56-6) is entered and the Can module is not in state CAN\_UNINIT or the CAN controllers are not in state UNINIT, it shall raise the error [CAN\\_E\\_TRANSITION](#page-47-4) (Compare to [\[SWS\\_Can\\_00174\]](#page-57-1) and [\[SWS\\_Can\\_00408\]](#page-57-2)).

32 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

<span id="page-31-2"></span>STARTED

<span id="page-31-0"></span>**7.3.3 State transition caused by function Can\_Init**

• UNINIT -> STOPPED (for all controllers in HW unit)

• does configuration for all CAN controllers inside HW Unit

All control registers are set according to the static configuration.

<span id="page-31-1"></span>**7.3.4 State transition caused by function Can\_SetBaudrate**

**-** software triggered by the function call [Can\\_SetBaudrate](#page-59-2)

**-** changes the CAN controller configuration

**-** STOPPED -> STOPPED; SLEEP -> SLEEP; STARTED -> STARTED

CAN controller registers are set according to the static configurations.

• software triggered by the function call [Can\\_Init](#page-56-6)

STOPPED.c

<span id="page-32-4"></span>**[SWS\_Can\_00256]** dIf the call of [Can\\_SetBaudrate](#page-59-2)() would cause a re-initialization of the CAN Controller and the CAN Controller is not in state STOPPED, it shall return

<span id="page-32-5"></span>**[SWS\_Can\_00260]** dIf re-initialization is necessary the function [Can\\_SetBaudrate](#page-59-2)

**[SWS\_Can\_00422]** dIf re-initialization is necessary the function [Can\\_SetBaudrate](#page-59-2) shall ensure that any settings that will cause the CAN controller to participate in the

The software can trigger a CAN controller state transition with the function [Can\\_Set-](#page-60-2)[ControllerMode](#page-60-2). Depending on the CAN hardware, a change of a register setting to transition to a new CAN controller state may take over only after a delay. The Can module notifies the upper layer (CanIf\_ControllerModeIndication) after a successful state transition about the new state. The monitoring whether the requested state is

<span id="page-32-0"></span>**[SWS\_Can\_00370]** dThe function [Can\\_MainFunction\\_Wakeup](#page-82-5) shall poll a flag of the CAN status register until the flag signals that the change takes effect and notify the upper layer with function CanIf\_ControllerModeIndication about a successful state transition referring to the corresponding CAN controller with the abstract CanIf Control-

<span id="page-32-3"></span>**[SWS\_Can\_00398]** dThe function [Can\\_SetControllerMode](#page-60-2) shall use the system

dIn case the flag signals that the change takes no effect and the maximum time Can-TimeoutDuration is elapsed, the function [Can\\_SetControllerMode](#page-60-2) shall be left

**[SWS\_Can\_00373]** dThe function [Can\\_MainFunction\\_Wakeup](#page-82-5) shall call the function CanIf\_ControllerModeIndication to notify the upper layer about a successful state transition of the corresponding CAN controller referred by abstract CanIf ControllerId, in case the state transition was triggered by function [Can\\_SetControllerMode](#page-60-2).c

33 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

and the function [Can\\_MainFunction\\_Wakeup](#page-82-5) shall continue to poll the flag.c

service GetCounterValue for timeout monitoring to avoid blocking functions.c

<span id="page-32-1"></span>**7.3.5 State transition caused by function Can\_SetControllerMode**

achieved is part of an upper layer module and is not part of the Can module.

shall maintain the CAN controller in the state STOPPED.c

E\_NOT\_OK.c

network are not set.c

lerId.c

<span id="page-32-2"></span>**[SWS\_Can\_00372]**

*Upstream requirements:* [SRS\\_SPAL\\_12077](#page-25-4)

**State transition caused by function [Can\\_SetControllerMode](#page-60-2)**

**[SWS\_Can\_00261]** dThe function [Can\\_SetControllerMode](#page-60-2)(CAN\_CS\_STARTED) shall set the hardware registers in a way that makes the CAN controller participating

**[SWS\_Can\_00262]** dThe function [Can\\_SetControllerMode](#page-60-2)(CAN\_CS\_STARTED) shall wait for limited time until the CAN controller is fully operational. Compare to

Transmit requests that are initiated before the CAN controller is operational get lost. The only indicator for operability is the reception of TX confirmations or RX indications. The sending entities might get a confirmation timeout and need to be able to cope with

**[SWS\_Can\_00409]** dWhen the function [Can\\_SetControllerMode](#page-60-2) (CAN\_CS\_STARTED) is entered and the CAN controller is not in state STOPPED it

**State transition caused by function [Can\\_SetControllerMode](#page-60-2)**

**[SWS\_Can\_00263]** dThe function [Can\\_SetControllerMode](#page-60-2)(CAN\_CS\_STOPPED) shall set the bits inside the CAN hardware such that the CAN controller stops partici-

**[SWS\_Can\_00264]** dThe function [Can\\_SetControllerMode](#page-60-2)(CAN\_CS\_STOPPED) shall wait for a limited time until the CAN controller is really switched off. Compare to

**[SWS\_Can\_00267]** dIf the CAN HW does not support a sleep mode, the transition from SLEEP to STOPPED shall return from the logical sleep mode, but have no effect

34 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

to the CAN controller state (as the controller is already in stopped state).c

shall detect a invalid state transition (Compare to [\[SWS\\_Can\\_00200\]](#page-61-0)).c

**(CAN\_CS\_STARTED)**

on the network.c

[\[SWS\\_Can\\_00398\]](#page-32-3).c

**(CAN\_CS\_STOPPED)**

• STARTED -> STOPPED

• SLEEP -> STOPPED

• software triggered

pating on the network.c

[\[SWS\\_Can\\_00398\]](#page-32-3).c

that.

• software triggered

• STOPPED -> STARTED

**[SWS\_Can\_00268]** dThe function [Can\\_SetControllerMode](#page-60-2)(CAN\_CS\_STOPPED) shall wait for a limited time until the CAN controller is in STOPPED state. Compare to

**[SWS\_Can\_00282]** dThe function [Can\\_SetControllerMode](#page-60-2)(CAN\_CS\_STOPPED)

**State transition caused by function [Can\\_SetControllerMode](#page-60-2)(CAN\_CS\_SLEEP)**

**[SWS\_Can\_00265]** dThe function [Can\\_SetControllerMode](#page-60-2)(CAN\_CS\_SLEEP)

**[SWS\_Can\_00266]** dIf the CAN HW does support a sleep mode, the function [Can\\_-](#page-60-2) [SetControllerMode](#page-60-2)(CAN\_CS\_SLEEP) shall wait for a limited time until the CAN controller is in SLEEP state and it is assured that the CAN hardware is wake able.

**[SWS\_Can\_00290]** dIf the CAN HW does not support a sleep mode, the function [Can\\_SetControllerMode](#page-60-2)(CAN\_CS\_SLEEP) shall set the CAN controller to the log-

**[SWS\_Can\_00405]** dThis logical sleep mode shall left only, if function [Can\\_SetCon-](#page-60-2)

**[SWS\_Can\_00411]** dWhen the function [Can\\_SetController-](#page-60-2)[Mode](#page-60-2)(CAN\_CS\_SLEEP) is entered and the CAN controller is neither in state STOPPED nor in state SLEEP, it shall detect a invalid state transition (Compare to

**State transition caused by Hardware Wakeup (triggered by wake-up event from**

• The ECU Statemanager module is notified with the function EcuM\_CheckWakeup

35 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

[\[SWS\\_Can\\_00398\]](#page-32-3).c

shall cancel pending messages.c

• STOPPED -> SLEEP

shall set the controller into sleep mode.c

[trollerMode](#page-60-2)(CAN\_CS\_STOPPED) is called.c

<span id="page-34-0"></span>**7.3.6 State transition caused by Hardware Events**

Compare to [\[SWS\\_Can\\_00398\]](#page-32-3).c

ical sleep mode.c

[\[SWS\\_Can\\_00200\]](#page-61-0)).c

• SLEEP -> STOPPED

• triggered by incoming L-PDUs

**CAN bus)**

• software triggered

This state transition will only occur when sleep mode is supported by hardware.

bus), the CAN controller shall transition into the state STOPPED.c

[trollerMode](#page-60-2)(CAN\_CS\_STOPPED) shall return E\_NOT\_OK.c

• triggered by hardware if the CAN controller reaches bus-off state

*Upstream requirements:* [SRS\\_BSW\\_00375,](#page-23-3) [SRS\\_SPAL\\_12069,](#page-25-5) [SRS\\_Can\\_01054](#page-24-2)

<span id="page-35-0"></span>**[SWS\_Can\_00271]**

a wake-up.c

<span id="page-35-3"></span>**[SWS\_Can\_00048]**

<span id="page-35-1"></span>**[SWS\_Can\_00020]**

<span id="page-35-2"></span>**[SWS\_Can\_00272]**

anymore.c

d

c

of [Can\\_MainFunction\\_Wakeup](#page-82-5).c

*Upstream requirements:* [SRS\\_Can\\_01122](#page-24-3)

*Upstream requirements:* [SRS\\_Can\\_01055](#page-24-4)

the abstract CanIf ControllerId.

*Upstream requirements:* [SRS\\_Can\\_01060](#page-24-5)

• STARTED -> STOPPED

**[SWS\_Can\_00270]** dOn hardware wakeup (triggered by a wake-up event from CAN

dOn hardware wakeup (triggered by a wake-up event from CAN bus), the Can module shall call the function EcuM\_CheckWakeup either in interrupt context or in the context

**[SWS\_Can\_00269]** dThe Can module shall not further process the L-PDU that caused

dIn case of a CAN bus wake-up during sleep transition, the function [Can\\_SetCon-](#page-60-2)

**State transition caused by Bus-Off (triggered by state change of CAN controller)**

• The CanIf module is notified with the function CanIf\_ControllerBusOff after STOPPED state is reached referring to the corresponding CAN controller with

dAfter bus-off detection, the CAN controller shall transition to the state STOPPED and the Can module shall ensure that the CAN controller doesn't participate on the network

<span id="page-36-4"></span>**[SWS\_Can\_00273]**

<span id="page-36-5"></span>**[SWS\_Can\_00274]**

<span id="page-36-3"></span>**[SWS\_Can\_91010]**

<span id="page-36-2"></span>**[SWS\_Can\_00250]**

<span id="page-36-6"></span>**[SWS\_Can\_00053]**

controllerc

not used.c

*Upstream requirements:* [SRS\\_Can\\_01060](#page-24-5)

*Upstream requirements:* [SRS\\_Can\\_01060](#page-24-5)

dAfter bus-off detection, the Can module shall cancel still pending messages.c

dThe Can module shall disable or suppress automatic bus-off recovery.c

**-** STOPPED -> UNINIT; SLEEP -> UNINIT (for all controllers in HW unit)

dThe function [Can\\_DeInit](#page-58-4) shall set all CAN controllers in the state UNINITc

When the function [Can\\_DeInit](#page-58-4) is entered and the Can module is not in state CAN\_READY or any of the CAN controllers is in state STARTED, it shall raise the error [CAN\\_E\\_TRANSITION](#page-47-4) (Refer to [\[SWS\\_Can\\_91011\]](#page-58-2) and [\[SWS\\_Can\\_91012\]](#page-58-3)).

The ECU State Manager module shall initialize the Can module during startup phase by calling the function [Can\\_Init](#page-56-6) before using any other functions of the Can module.

dThe function [Can\\_Init](#page-56-6) shall initialize: static variables, including flags, Common setting for the complete CAN HW unit, CAN controller specific settings for each CAN

d[Can\\_Init](#page-56-6) shall not change registers of CAN controller Hardware resources that are

37 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

**-** prepares all CAN controllers inside HW Unit to be re-configured

<span id="page-36-0"></span>**7.3.7 State transition caused by function Can\_DeInit**

**-** software triggered by the function call [Can\\_DeInit](#page-58-4)

*Upstream requirements:* [SRS\\_Can\\_01166,](#page-24-1) [SRS\\_Can\\_01053](#page-24-6)

<span id="page-36-1"></span>**7.4 Can module/Controller Initialization**

*Upstream requirements:* [SRS\\_BSW\\_00101](#page-22-9)

*Upstream requirements:* [SRS\\_SPAL\\_12125](#page-25-6)

The Can module shall apply the following rules regarding initialization of controller

• If the hardware allows for only one usage of the register, the Can module imple-

• If the register can affect several hardware modules and if it is an I/O register it

• If the register can affect several hardware modules and if it is not an I/O register

• One-time writable registers that require initialization directly after reset shall be

**[SWS\_Can\_00056]** dPost-Build configuration elements that are marked as 'multiple' ('M' or 'x') in chapter 10 can be selected by passing the pointer 'Config' to the init

dIf [Can\\_SetBaudrate](#page-59-2) determines that the aimed configuration change requires a reinitialization and the CAN Controller is in STOPPED, the function [Can\\_SetBaudrate](#page-59-2)

If re-initialization is necessary, the CAN Controller has to be switched to STOPPED before [Can\\_SetBaudrate](#page-59-2)() can be executed and the new baud rate configuration

**[SWS\_Can\_00255]** dThe function [Can\\_SetBaudrate](#page-59-2) shall only affect register areas

*Upstream requirements:* [SRS\\_BSW\\_00344,](#page-22-10) [SRS\\_BSW\\_00404,](#page-23-5) [SRS\\_BSW\\_00405,](#page-23-6) [SRS\\_SPAL\\_-](#page-25-8)

dThe desired CAN controller configuration can be selected with the parameter Config.c

38 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

shall re-initialize the CAN controller and the controller specific settings.c

that contain specific configuration for a single CAN controller.c

[12263,](#page-25-8) [SRS\\_SPAL\\_12265](#page-25-9)

menting that functionality is responsible initializing the register.

• All other registers shall be initialized by the startup code.

*Upstream requirements:* [SRS\\_Can\\_01139,](#page-24-7) [SRS\\_Can\\_01042](#page-23-4)

registers:

d

c

<span id="page-37-2"></span>**[SWS\_Can\_00407]**

*Upstream requirements:* [SRS\\_SPAL\\_12461](#page-25-7)

shall be initialized by the PORT driver.

it shall be initialized by the MCU driver.

initialized by the startup code.

function of the module.c

<span id="page-37-1"></span>**[SWS\_Can\_00062]**

can be applied.

<span id="page-37-0"></span>**[SWS\_Can\_00021]**

<span id="page-38-1"></span>**[SWS\_Can\_00291]**

ROM.c

ter [10\)](#page-87-0).

*Upstream requirements:* [SRS\\_BSW\\_00438](#page-23-7)

to the default CAN controller configuration sets.

<span id="page-38-0"></span>**7.5 L-PDU transmission**

*Upstream requirements:* [SRS\\_SPAL\\_12063](#page-25-10)

element 7 or 63 in case of CAN FD.c

*Upstream requirements:* [SRS\\_Can\\_01135](#page-24-8)

<span id="page-38-3"></span>**[SWS\_Can\_00059]**

upper layers.c

configuration.c

<span id="page-38-2"></span>**[SWS\_Can\_00100]**

dConfig is a pointer into an array of implementation specific data structure stored in ROM. The different controller configuration sets are located as data structures in

The possible values for Config are provided by the configuration description (see chap-

The Can module configuration defines the global CAN HW Unit settings and references

On L-PDU transmission, the Can module converts the L-PDU contents ID and Data Length to a hardware specific format (if necessary) and triggers the transmission.

dData mapping by CAN to memory is defined in a way that the CAN data byte which is sent out first is array element 0, the CAN data byte which is sent out last is array

**[SWS\_Can\_00427]** dIf the presentation inside the CAN Hardware buffer differs from AUTOSAR definition, the Can module must provide an adapted SDU-Buffer for the

dSeveral TX hardware objects with unique HTHs may be configured. The CanIf module provides the HTH as parameter of the TX request. See Figure 7.3 for a possible

**Figure 7.3: Example of assignment of HTHs and HRHs to the Hardware Objects. The numbering of HTHs and HRHs are implementation specific. The chosen numbering is**

<span id="page-39-2"></span>**[SWS\_Can\_00276]** dThe function [Can\\_Write](#page-75-3) shall store the swPduHandle that is given inside the parameter PduInfo until the Can module calls the CanIf\_TxConfirmation for this request where the swPduHandle is given as parame-

The feature of [\[SWS\\_Can\\_00276\]](#page-39-2) is used to reduce time for searching in the CanIf

dThe Can module shall call CanIf\_TxConfirmation to indicate a successful transmission. It shall either called by the TX-interrupt service routine of the corresponding HW

Multiplexed transmission can be used to avoid outer/inner priority inversion (see chap-

40 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

resource or inside the [Can\\_MainFunction\\_Write](#page-80-4) in case of polling mode.c

**only an example.**

module implementation.

<span id="page-39-0"></span>**7.5.1 Priority Inversion**

ter [2.1\)](#page-15-0).

*Upstream requirements:* [SRS\\_Can\\_01051](#page-24-9)

<span id="page-39-1"></span>**[SWS\_Can\_00016]**

ter.c

<span id="page-40-1"></span>**[SWS\_Can\_00277]**

<span id="page-40-2"></span>**[SWS\_Can\_00401]**

<span id="page-40-3"></span>**[SWS\_Can\_00402]**

<span id="page-40-0"></span>**[SWS\_Can\_00403]**

where either

c

field.

*Upstream requirements:* [SRS\\_Can\\_01134](#page-24-10)

*Upstream requirements:* [SRS\\_Can\\_01134](#page-24-10)

*Upstream requirements:* [SRS\\_Can\\_01134](#page-24-10)

free buffer autonomously, or

object within a transmit entity.

*Upstream requirements:* [SRS\\_Can\\_01134](#page-24-10)

PDUs in order of L-PDU priority.c

cally configurable (ON | OFF) at pre-compile time.c

dThe Can module shall allow that the functionality "Multiplexed Transmission" is stati-

dSeveral transmit hardware objects (defined by "CanHwObjectCount") shall be as-

dThe Can module shall support multiplexed transmission mechanisms for devices

• Multiple transmit hardware objects, which are grouped to a transmit entity can be filled over the same register set, and the microcontroller stores the L-PDU into a

• The Hardware provides registers or functions to identify a free transmit hardware

dThe Can module shall support multiplexed transmission for devices, which send L-

Note: Ordering of L-PDUs by priority avoids inner priority inversion of the L-PDUs assigned to a Basic-CAN configured for multiplexed transmission. Another possibility to avoid inner priority inversion is the configuration of all HTHs to be Full-CAN if the CAN hardware is able to prioritize upon transmission using the CAN ID or related priority

Note: Software emulation of priority handling should be avoided, because the overhead

41 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

would void the advantage of the multiplexed transmission.

signed by one HTH to represent one transmit entity to the upper layer.c

**Figure 7.4: Example of assignment of HTHs and HRHs to the Hardware Objects with multiplexed transmission. The numbering of HTHs and HRHs are implementation specific.**

dThe Can module shall directly copy the data from the upper layer buffers. It is the responsibility of the upper layer to keep the buffer consistent until return of function call

42 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

**The chosen numbering is only an example.**

<span id="page-41-0"></span>**7.5.2 Transmit Data Consistency**

*Upstream requirements:* [SRS\\_SPAL\\_12075,](#page-25-11) [SRS\\_Can\\_01059](#page-24-11)

<span id="page-41-1"></span>**[SWS\_Can\_00011]**

([Can\\_Write](#page-75-3)).c

<span id="page-42-1"></span>**7.6 L-PDU reception**

*Upstream requirements:* [SRS\\_Can\\_01045](#page-24-12)

mark the received CAN frame as Extended.c

*Upstream requirements:* [SRS\\_Can\\_01045](#page-24-12)

*Upstream requirements:* [SRS\\_SPAL\\_12063](#page-25-10)

*Upstream requirements:* [SRS\\_Can\\_01162](#page-24-13)

<span id="page-42-2"></span>**7.6.1 Receive Data Consistency**

when the main object is busy.

a CAN FD frame as described in Can\_IdType.c

dOn L-PDU reception, the Can module shall call the RX indication callback function CanIf\_RxIndication with ID, Hoh, abstract CanIf ControllerId in parameter Mailbox, and

**[SWS\_Can\_00423]** dIn case of an Extended CAN frame, the Can module shall convert the ID to a standardized format since the Upper layer (CANIF) does not know whether the received CAN frame is a Standard CAN frame or Extended CAN frame. In case of an Extended CAN frame, MSB of a received CAN frame ID needs to be made as '1' to

dThe RX-interrupt service routine of the corresponding HW resource or the function [Can\\_MainFunction\\_Read](#page-81-3) in case of polling mode shall call the callback function

dData mapping by CAN to memory is defined in a way that the CAN data byte which is received first is array element 0, the CAN data byte which is received last is array element 7 or 63 in case of CAN FD. If the presentation inside the CAN Hardware buffer differs from AUTOSAR definition, the Can module must provide an adapted SDU-Buffer

dCanDrv shall indicate whether the received message is a conventional CAN frame or

To prevent loss of received messages, some controllers support a FIFO built from a set of hardware objects, while on other controllers it is possible to configure another hardware object with the same properties that works as a shadow buffer and steps in

43 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

the Data Length and pointer to the L-SDU buffer in parameter PduInfoPtr.c

<span id="page-42-0"></span>**[SWS\_Can\_00279]**

<span id="page-42-3"></span>**[SWS\_Can\_00396]**

CanIf\_RxIndication.c

<span id="page-42-5"></span>**[SWS\_Can\_00060]**

for the upper layers.c

<span id="page-42-4"></span>**[SWS\_Can\_00501]**

**[SWS\_Can\_00489]** dThe CAN driver shall support controllers which implement a hard-

**[SWS\_Can\_00490]** dControllers that do not support a hardware FIFO often provide the capabilities to implement a shadow buffer mechanism, where additional hardware objects take over when the primary hardware object is busy. The number of hardware

**Figure 7.5: Example of assignment of same HRHs to multiple Hardware Objects The**

**[SWS\_Can\_00299]** dThe Can module shall copy the L-SDU in a shadow buffer after reception, if the RX buffer cannot be protected (locked) by CAN Hardware against

**[SWS\_Can\_00300]** dThe Can module shall copy the L-SDU in a shadow buffer, if the

The complete RX processing (including copying to destination layer, e.g. COM) is done in the context of the RX interrupt or in the context of the [Can\\_MainFunction\\_Read](#page-81-3).

dThe Can module shall guarantee that neither the ISRs nor the function [Can\\_Main-](#page-81-3)[Function\\_Read](#page-81-3) can be interrupted by itself. The CAN hardware (or shadow) buffer is always consistent, because it is written and read in sequence in exactly one function

44 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

ware FIFO. The size of the FIFO is configured via "CanHwObjectCount".c

objects is configured via "CanHwObjectCount".c

**chosen numbering is only an example.**

overwriting by a newly received message.c

CAN Hardware is not globally accessible.c

*Upstream requirements:* [SRS\\_Can\\_01059](#page-24-11)

that is never interrupted by itself.c

<span id="page-43-0"></span>**[SWS\_Can\_00012]**

If the CAN hardware cannot be configured to lock the RX hardware object after reception (hardware feature), it could happen that the hardware buffer is overwritten by a newly arrived message. In this case, the CAN controller detects an "overwrite" event,

If the CAN hardware can be configured to lock the RX hardware object after reception, it could happen that the newly arrived message cannot be stored to the hardware buffer. In this case, the CAN controller detects an "overrun" event, if supported by

**[SWS\_Can\_00395]** dCan module shall raise the runtime error [CAN\\_E\\_DATALOST](#page-48-7) in

The system designer shall assure that the runtime for message reception (interrupt

The Can module handles wakeups that can be detected by the Can controller itself and not via the Can transceiver. There are two possible scenarios: wakeup by interrupt and

For wakeup by interrupt, an ISR of the Can module is called when the hardware detects

dIf the ISR for wakeup events is called, it shall call EcuM\_CheckWakeup in turn. The parameter passed to EcuM\_CheckWakeup shall be the ID of the wakeup source refer-

The ECU State Manager will then set up the MCU and call the Can module back via

When wakeup events are detected by polling, the ECU State Manager will cyclically call [Can\\_CheckWakeup](#page-64-2) via the Can Interface as before. In both cases, Can\_CheckWakeup will check if there was a wakeup detected by a Can controller and return the result. The CAN driver will then inform the ECU State Manager of the

The wakeup validation to prevent false wakeup events, will be done by the ECU State Manager and the Can Interface afterwards and without any help from the Can module. For a general description of the wakeup mechanisms and wakeup sequence diagrams

45 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

driven or polling) correlates with the fasted possible reception in the system.

*Upstream requirements:* [SRS\\_BSW\\_00375,](#page-23-3) [SRS\\_SPAL\\_12069,](#page-25-5) [SRS\\_Can\\_01054](#page-24-2)

enced by the CanWakeupSourceRef configuration parameter.c

the Can Interface, resulting in a call to [Can\\_CheckWakeup](#page-64-2).

wakeup event via EcuM\_SetWakeupEvent.

refer to Specification of ECU State Manager [\[5\]](#page-18-6).

if supported by hardware.

Implementation Hint:

wakeup by polling.

<span id="page-44-1"></span>**[SWS\_Can\_00364]**

the wakeup.

<span id="page-44-0"></span>**7.7 Wakeup Concept**

case of "overwrite" or "overrun" event detection.c

hardware.

<span id="page-45-0"></span>**7.8 CAN Controller with selective wakeup functionality**

ality.

frames.

wakeup frames.

<span id="page-45-1"></span>**7.9 Notification concept**

*Upstream requirements:* [SRS\\_Can\\_01132](#page-24-14)

*Upstream requirements:* [SRS\\_Can\\_01062](#page-24-15)

<span id="page-45-3"></span>**[SWS\_Can\_00099]**

<span id="page-45-2"></span>**[SWS\_Can\_00007]**

plete polling).c

ISR.

restricted by this standard.c

This section describes requirements for CAN controller with selective wakeup function-

Partial Networking is a state in a CAN system where some nodes are in low power mode while other nodes are communicating. This reduces the power consumption by the entire network. Nodes in the low-power modes are woken up by predefined wakeup

CAN Controller which support selective wakeup can be woken up by predefined

**[SWS\_Can\_00601]** dIf selective wakeup is supported by the CAN controller hardware,

**[SWS\_Can\_00602]** dIf selective wakeup is supported, CAN controller shall be configured to wake up on a particular CAN frame or a group of CAN frames using the parameters CanPnFrameCanId, CanPnFrameCanIdMask and CanPnFrameDataMask.c

The Can module offers only an event triggered notification interface to the CanIf mod-

dThe hardware events may be detected by an interrupt or by polling status flags of the hardware objects. The configuration possibilities regarding polling is hardware dependent (i.e. which events can be polled, which events need to be polled), and not

dIt shall be possible to configure the driver such that no interrupts at all are used (com-

The configuration of what is and is not polled by the Can module is internal to the driver, and not visible outside the module. The polling is done inside the CAN main functions (Can\_MainFunction\_xxx). Also the polled events are notified by the appropriate callback function. Then the call context is not the ISR but the CAN main function. The implementation of all callback functions shall be done as if the call context was the

46 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

it shall be indicated with the configuration parameter CanHwPnSupport.c

ule. Each notification is represented by a callback function.

For further details see also description of the CAN main functions [Can\\_Main-](#page-81-3)[Function\\_Read](#page-81-3), [Can\\_MainFunction\\_Write](#page-80-4), [Can\\_MainFunction\\_BusOff](#page-82-4) and

• It uses all shared variables in an atomic way, unless each is allocated to a specific

Transmit requests are simply forwarded by the CanIf module inside the function

The function CanIf\_Transmit is re-entrant. Therefore the function [Can\\_Write](#page-75-3) needs

Further (preemptive) calls will return with CAN\_BUSY when the write can't be performed re-entrant. (example: write to different hardware TX Handles allowed, write to

In case of CAN\_BUSY the CanIf module queues that request. (same behavior as if all

Can\_EnableCanInterrupts and Can\_DisableCanInterrupts may be called inside re-

The CAN main functions (i.e. [Can\\_MainFunction\\_Read](#page-81-3)) shall not be interrupted by

Hardware-based timestamping, if supported by the CAN controller, can be used e.g. to enhance the precision of a synchronized time-base on CAN. The following CAN driver

Those APIs need to be enabled by the configuration parameter CanGlobalTimeSup-

47 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

[Can\\_MainFunction\\_Wakeup](#page-82-5).

<span id="page-46-0"></span>**7.10 Reentrancy issues**

instance of the function.

same TX Handles not allowed)

<span id="page-46-1"></span>**7.11 Hardware Timestamping**

• [Can\\_EnableEgressTimeStamp](#page-71-2)

• [Can\\_GetEgressTimeStamp](#page-72-2)

• [Can\\_GetIngressTimeStamp](#page-74-2)

• [Can\\_GetCurrentTime](#page-70-2)

port.

hardware objects are busy).

CanIf\_Transmit.

• It does not call non-reentrant functions.

A routine must satisfy the following conditions to be reentrant:

• It does not use the hardware in a non-atomic way.

to be implemented thread-safe (for example by using mutexes):

entrant functions. Therefore these functions also need to be reentrant. All other services don't need to be implemented as reentrant functions.

themselves. Therefore these CAN main functions are not reentrant.

APIs are provided, if hardware-based timestamping is supported:

The hardware-based timestamping function of a CAN controller shall provide a freerunning counter that is used to take the timestamps of CAN message reception and transmission. A free-running counter is a counter that counts up and overflows to zero after reaching its specified maximum value. It is specified in the CiA 603 standard that the free-running counter counts clock cycles; the resolution shall be at least 1 µs and at most 1 ns. It is highly recommended to provide 32-bit time-stamp registers and a

The timestamp for transmitted and received CAN messages is captured when the CAN

Section 7.11 "Error Handling" of the document "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, the following section specifies particular errors arranged in

dThe Can module shall be able to detect the following errors and exceptions depending

*Upstream requirements:* [SRS\\_BSW\\_00337,](#page-22-11) [SRS\\_BSW\\_00385,](#page-23-8) [SRS\\_BSW\\_00331](#page-22-12)

**[SWS\_Can\_91019] Definiton of development errors in module Can** d

<span id="page-47-10"></span><span id="page-47-8"></span><span id="page-47-7"></span><span id="page-47-6"></span><span id="page-47-5"></span><span id="page-47-4"></span>*Type of error Related error code Error value* API Service called with wrong parameter CAN\_E\_PARAM\_POINTER 0x01 API Service called with wrong parameter CAN\_E\_PARAM\_HANDLE 0x02 API Service called with wrong parameter CAN\_E\_PARAM\_DATA\_LENGTH 0x03 API Service called with wrong parameter CAN\_E\_PARAM\_CONTROLLER 0x04 API Service used without initialization CAN\_E\_UNINIT 0x05 Invalid transition for the current mode CAN\_E\_TRANSITION 0x06 Parameter Baudrate has an invalid value CAN\_E\_PARAM\_BAUDRATE 0x07 Invalid configuration set selection CAN\_E\_INIT\_FAILED 0x09 API service called with invalid PDU ID CAN\_E\_PARAM\_LPDU 0x0A

48 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

frame is considered valid. Details are given in the CiA 603 standard.

32-bit counter.

BSW modules.

<span id="page-47-3"></span>**[SWS\_Can\_00104]**

<span id="page-47-9"></span><span id="page-47-0"></span>c

<span id="page-47-1"></span>**7.12 Error classification**

the respective subsections below.

<span id="page-47-2"></span>**7.12.1 Development Errors**

on its configuration (default/production)c

<span id="page-48-0"></span>**7.12.2 Runtime Errors**

<span id="page-48-4"></span>**[SWS\_Can\_00026]**

<span id="page-48-6"></span>**[SWS\_Can\_00091]**

<span id="page-48-5"></span>**[SWS\_Can\_00089]**

shall return immediately.c

<span id="page-48-1"></span>**7.12.3 Production Errors**

<span id="page-48-3"></span>**7.12.5 Return Value**

There are no productions errors.

<span id="page-48-2"></span>**7.12.4 Extended Production Errors**

There are no extended production errors.

*Upstream requirements:* [SRS\\_SPAL\\_12448](#page-25-13)

c

**[SWS\_Can\_91020] Definiton of runtime errors in module Can** d

<span id="page-48-7"></span>*Type of error Related error code Error value* Received CAN message is lost CAN\_E\_DATALOST 0x01

dThe Can module shall indicate errors that are caused by erroneous usage of the Can

dAfter return of the DET the Can module's function that raised the development error

dThe Can module's environment shall indicate development errors only in the return values of a function of the Can module when DET is switched on and the function

CAN\_BUSY is reported via return value of the function [Can\\_Write](#page-75-3). The CanIf module reacts according the sequence diagrams specified for the CanIf module. E\_NOT\_OK is reported via return value in case of a wakeup during transition to sleep mode.Bus-off

49 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

and Wake-up events are forwarded via notification callback functions.

*Upstream requirements:* [SRS\\_BSW\\_00337,](#page-22-11) [SRS\\_BSW\\_00323,](#page-22-13) [SRS\\_SPAL\\_00157](#page-25-12)

module API. This covers API parameter checks and call sequence errors.c

*Upstream requirements:* [SRS\\_BSW\\_00369,](#page-23-9) [SRS\\_BSW\\_00386,](#page-23-10) [SRS\\_SPAL\\_12448](#page-25-13)

provides a return value. The returned value is E\_NOT\_OK.c

<span id="page-49-0"></span>**7.13 CAN FD Support**

be used.

For performance reasons some CAN controllers allow to use a Flexible Data-Rate feature called CAN FD (see "CAN with Flexible Data-Rate" specification). Indicated during the arbitration phase it is possible to switch to a higher baud rate during payload and CRC. This second baud rate has to be configured by extending CanControllerBaudrateConfig with CanControllerFdBaudrateConfig. If a baud rate is active which has a CAN FD configuration (see CanControllerFdBaudrateConfig [10.2.5\)](#page-112-0) the CAN FD feature is enabled for this controller. The specified second baud rate is needed to support reception of CAN FD frames with bit rate switch (BRS). Whether the second baudrate is used for transmission or not depends on configuration parameter CanControllerTxBi-

However, there may be cases where conventional CAN 2.0 messages need to be transmitted in networks supporting CAN-FD messages for example to facilitate CAN selective wakeup. In these cases it is necessary to support transmitting interleaved conventional CAN messages with CAN-FD messages. This can be achieved on frame level by using the two most significant bits of the CanId (see Can\_IdTyp[e8.2.3,](#page-52-2) [\[SWS\\_Can\\_00416\]](#page-52-0)) passed during [Can\\_Write](#page-75-3) to indicate which kind of frame shall

CAN FD also supports an extended payload which allows the transmission of up to 64 bytes. This feature also depends on the CAN FD configuration (see CanControllerFd-BaudrateConfig [10.2.5\)](#page-112-0). Therefore, if the CAN Controller is in CAN FD mode (valid CanControllerFdBaudrateConfig) and the CAN FD flag is set in CanId passed to [Can\\_-](#page-75-3) [Write](#page-75-3)(), CanDrv supports the transmission of PDUs with a length up to 64 bytes. If there is a request to transmit a CAN FD frame and the CAN Controller is not in CAN FD mode (no CanControllerFdBaudrateConfig) the frame is sent as conventional CAN

CAN/CAN-FD are proven in use, affordable and well distributed communication protocols with the respective communication stacks already specified within AUTOSAR. Within the automotive industry there is a constant trend to increase communication bandwidth to cope with the complexity of modern E/E architectures. Having a lowcost, robust bus system that also follows this trend is clearly seen as a beneficial addition to

The goal is that CAN XL will help bridge the gap between current CAN implementations and current 100 Mbit Ethernet solutions. On the same network segment, both CAN 2.0/FD/XL and Ethernet traffic can coexist. Baudrate is not fixed to 10 Mbit like at 10BASE-T1S but can be adjusted flexible up to 20 Mbit/s. In addition, a payload up to

CAN XL has a minimal impact on existing AUTOSAR Modules but still brings benefit of

50 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

the AUTOSAR standard. Therefore, CAN XL is introduced (see [\[7\]](#page-18-8),[\[8\]](#page-18-9)).

tRateSwitch (see CanControllerFdBaudrateConfig [10.2.5\)](#page-112-0).

frame as long as the PDU length <= 8 bytes.

<span id="page-49-1"></span>**7.14 CAN XL Extension**

2048 bytes is possible.

new properties.

Using the newly introduced CAN XL Driver it is still possible to send CAN 2.0 and CAN

As CAN XL Driver is implemented as an extension for the existing CAN Driver (with new document AUTOSAR\_CP\_SWS\_CANXLDriver.pdf), non CAN XL hardware will

The CAN XL Driver is an extension of CAN Driver and introduces an additional API to support CAN XL Frames and Ethernet communication (see

dIf the CanEnableSecurityEventReporting true and CanDrv detects a CanErrorType in the range of 0x1-0xB, then CanDrv shall call CanIf\_ErrorNotification with the Control-

dIf no of the predefined Can\_ErrorType values matches to the error provided by the

dIf the CanEnableSecurityEventReporting true and CanDrv detects a transition to error state passive, then CanDrv shall call CanIf\_ControllerErrorStatePassive with the

51 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

CAN hardware, the CAN driver shall not report the error to the CanIf.c

ControllerId and the values for the Rx and Tx error counters.c

FD Frames without any changes.

<span id="page-50-1"></span>**[SWS\_Can\_91022]**

<span id="page-50-3"></span>**[SWS\_Can\_91024]**

<span id="page-50-2"></span>**[SWS\_Can\_91023]**

still use basic CAN Driver implementation.

<span id="page-50-0"></span>**7.15 Reporting of CAN Error Types**

*Upstream requirements:* [RS\\_Ids\\_00810](#page-22-14)

lerId and the CanError as parameters.c

*Upstream requirements:* [RS\\_Ids\\_00810](#page-22-14)

*Upstream requirements:* [RS\\_Ids\\_00810](#page-22-14)

AUTOSAR\_CP\_SWS\_CANXLDriver.pdf for further details).

<span id="page-51-1"></span>**8 API Specification**

<span id="page-51-2"></span>**8.1 Imported Types**

<span id="page-51-3"></span>**8.2 Type definitions**

<span id="page-51-4"></span>**8.2.1 Can\_ConfigType**

*Available via* Can.h

*Name* Can\_ConfigType *Kind* Structure

specific.

Comtype

Os

c

c

Can modules as described in [\[SWS\\_Can\\_00284\]](#page-27-3).

*Module Header File Imported Type*

Icu Icu.h Icu\_ChannelType

Std Std\_Types.h Std\_ReturnType

EcuM EcuM.h EcuM\_WakeupSourceType

The prefix of the function names may be changed in an implementation with several

In this chapter all types included from the following modules are listed:

ComStack\_Types.h PduIdType ComStack\_Types.h PduInfoType

Os.h StatusType Os.h TickRefType Os.h TickType

Rte\_Os\_Type.h CounterType

**[SWS\_Can\_00413] Definition of datatype Can\_ConfigType** d

*Description* This is the type of the external data structure containing the overall initialization data for the CAN

52 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

<span id="page-51-5"></span>driver and SFR settings affecting all controllers. Furthermore it contains pointers to controller configuration structures. The contents of the initialization data structure are CAN hardware

Std\_Types.h Std\_VersionInfoType

ComStack\_Types.h PduLengthType

<span id="page-51-0"></span>**[SWS\_Can\_00222] Definition of imported datatypes of module Can** d

<span id="page-52-1"></span>**8.2.2 Can\_PduType**

*Elements*

c

c

*Name* Can\_PduType *Kind* Structure

**[SWS\_Can\_00415] Definition of datatype Can\_PduType** d

*Type* PduIdType

*Type* [Can\\_IdType](#page-52-3)

*Description* This type unites PduId (swPduHandle), SduLength (length), SduData (sdu), and CanId (id) for any

<span id="page-52-0"></span>**[SWS\_Can\_00416] Definition of ImplementationDataType Can\_IdType** d

*Range* Standard32Bit 0..0x400007FF 0..0x400007FF

<span id="page-52-3"></span>Extended32Bit 0..0xDFFFFFFF 0..0xDFFFFFFF

CAN message with Standard CAN ID 01 CAN FD frame with Standard CAN ID 10 CAN message

*Description* Represents the Identifier of an L-PDU. The two most significant bits specify the frame type: 00

53 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

with Extended CAN ID 11 CAN FD frame with Extended CAN ID

*Comment* –

*Comment* –

*Comment* –

*Type* uint8\*

*Type* uint8 *Comment* –

<span id="page-52-4"></span>swPduHandle

length

id

sdu

*Available via* Can\_GeneralTypes.h

<span id="page-52-2"></span>**8.2.3 Can\_IdType**

*Variation* –

*Available via* Can\_GeneralTypes.h

*Name* Can\_IdType *Kind* Type *Derived from* uint32

CAN L-SDU.

<span id="page-53-0"></span>**8.2.4 Can\_HwHandleType**

*Name* Can\_HwHandleType

*Available via* Can\_GeneralTypes.h

*Kind* Type

<span id="page-53-1"></span>**8.2.5 Can\_HwType**

*Elements*

c

*Name* Can\_HwType *Kind* Structure

CanId

Hoh

*Available via* Can\_GeneralTypes.h

ControllerId

*Derived from*

c

**[SWS\_Can\_00429] Definition of datatype Can\_HwHandleType** d

<span id="page-53-2"></span>*Basetype Variation*

*Range* Standard 0..0x0FF 0..0x0FF

more than 255 HW objects use extended range.

Extended 0..0xFFFF 0..0xFFFF *Description* Represents the hardware object handles of a CAN hardware unit. For CAN hardware units with

*Comment* Standard/Extended CAN ID of CAN L-PDU

controller *Description* This type defines a data structure which clearly provides an Hardware Object Handle including its

54 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

*Comment* ID of the corresponding Hardware Object Range

*Comment* ControllerId provided by CanIf clearly identify the corresponding

corresponding CAN Controller and therefore CanDrv as well as the specific CanId.

uint16 –

uint8 –

**[SWS\_CAN\_00496] Definition of datatype Can\_HwType** d

*Type* [Can\\_IdType](#page-52-3)

*Type* uint8

*Type* [Can\\_HwHandleType](#page-53-2)

processed because no transmit

object was available

<span id="page-54-5"></span>– The CAN controller takes fully part in communication.

communication, but does not send active

– The CAN controller takes part in

error frames.

– The CAN controller does not take part in communication.

<span id="page-54-0"></span>**8.2.6 Extension to Std\_ReturnType**

*Upstream requirements:* [SRS\\_BSW\\_00331](#page-22-12)

*Available via* Can\_GeneralTypes.h

<span id="page-54-1"></span>**8.2.7 Can\_ErrorStateType**

*Name* Can\_ErrorStateType *Kind* Enumeration

d

c

*Range*

c

*Range*

<span id="page-54-3"></span>**[SWS\_Can\_00039] Definition of Std\_ReturnType-extension for module Can**

<span id="page-54-6"></span>*Range* CAN\_BUSY 0x02 transmit request could not be

*Description* Overlayed return value of Std\_ReturnType for CAN driver API Can\_Write()

**[SWS\_Can\_91003] Definition of datatype Can\_ErrorStateType** d

**[SWS\_Can\_91013] Definition of datatype Can\_ControllerStateType** d

CAN\_CS\_UNINIT 0x00 CAN controller state UNINIT. CAN\_CS\_STARTED 0x01 CAN controller state STARTED.

<span id="page-54-4"></span>5

55 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

CAN\_CS\_STOPPED 0x02 CAN controller state STOPPED.

CAN\_ERRORSTATE\_

CAN\_ERRORSTATE\_

CAN\_ERRORSTATE\_

ACTIVE

PASSIVE

BUSOFF

*Description* Error states of a CAN controller.

*Available via* Can\_GeneralTypes.h

<span id="page-54-2"></span>**8.2.8 Can\_ControllerStateType**

*Name* Can\_ControllerStateType

*Kind* Enumeration

0x01 A 0 was transmitted and a 1 was read back

0x02 A 1 was transmitted and a 0 was read back

BIT\_MONITORING0

0x05 Acknowledgement delimiter check failed

receiver are full.

0x08 Violations of the fixed frame format

0x09 Stuffing bits not as expected

0x04 Acknowledgement check failed

0x06 The sender lost in arbitration.

report distinguish between CAN\_ERROR\_ BIT\_MONITORING1 and CAN\_ERROR\_

frame. Indicates that the receive buffers of a

CAN\_ERROR\_BIT 0x03 The HW reports a CAN bit error but cannot

CAN\_ERROR\_OVERLOAD 0x07 CAN overload detected via an overload

0xA CRC failed

CAN\_ERROR\_BUS\_LOCK 0xB Bus lock (Bus is stuck to dominant level)

*Description* The enumeration represents a superset of CAN Error Types which typical CAN HW is able to

report. That means not all CAN HW will be able to support the complete set.

56 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

4

*Description* States that are used by the several ControllerMode functions.

<span id="page-55-0"></span>**[SWS\_Can\_91021] Definition of datatype Can\_ErrorType** d

CAN\_ERROR\_BIT\_ MONITORING1

CAN\_ERROR\_BIT\_ MONITORING0

CAN\_ERROR\_CHECK\_

CAN\_ERROR\_CHECK\_ FORM\_FAILED

CAN\_ERROR\_CHECK\_ STUFFING\_FAILED

CAN\_ERROR\_CHECK\_

CRC\_FAILED

*Available via* Can\_GeneralTypes.h

CAN\_ERROR\_ACK\_ DELIMITER

ACK\_FAILED

CAN\_ERROR\_ ARBITRATION\_LOST

*Available via* Can\_GeneralTypes.h

<span id="page-55-1"></span>**8.2.9 Can\_ErrorType**

*Name* Can\_ErrorType *Kind* Enumeration

c

*Range*

c

CAN\_CS\_SLEEP 0x03 CAN controller state SLEEP.

<span id="page-56-0"></span>**8.2.10 Can\_TimeStampType**

*Status:* DRAFT

*Kind* Structure

d

c

d

*Elements*

*Upstream requirements:* [SRS\\_Can\\_01181](#page-25-14)

*Name* Can\_TimeStampType (draft)

<span id="page-56-7"></span>nanoseconds

seconds

ns

*Available via* Can\_GeneralTypes.h

<span id="page-56-1"></span>**8.3 Function Definitions**

*Service Name* Can\_Init

*Service ID [hex]* 0x00

*Parameters (inout)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void Can\_Init (

)

<span id="page-56-3"></span>**8.3.1.1 Can\_Init**

*Type* uint32

*Type* uint32

**Tags:** atp.Status=draft

<span id="page-56-2"></span>**8.3.1 Services affecting the complete hardware unit**

<span id="page-56-4"></span>**[SWS\_Can\_00223] Definition of API function Can\_Init** *Upstream requirements:* [SRS\\_BSW\\_00358,](#page-23-11) [SRS\\_BSW\\_00414](#page-23-12)

<span id="page-56-6"></span>[const Can\\_ConfigType\\*](#page-51-5) Config

5

57 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

*Parameters (in)* Config Pointer to driver configuration.

*Comment* Nanoseconds part of the time

Value range: \* Seconds: 0 .. 4.294.967.295 s (circa 136 years) \* Nanoseconds: 0 .. 999.999.999

*Comment* Seconds part of the time *Description* Variables of this type are used to express time stamps based on relative time.

<span id="page-56-5"></span>**[SWS\_CAN\_91029] Definition of datatype Can\_TimeStampType**

4

Symbolic names of the available configuration sets are provided by the configuration

<span id="page-57-1"></span>**[SWS\_Can\_00174]** dIf development error detection for the Can module is enabled: The function [Can\\_Init](#page-56-6) shall raise the error [CAN\\_E\\_TRANSITION](#page-47-4) if the driver is not in

<span id="page-57-2"></span>**[SWS\_Can\_00408]** dIf development error detection for the Can module is enabled: The function [Can\\_Init](#page-56-6) shall raise the error [CAN\\_E\\_TRANSITION](#page-47-4) if the CAN con-

**[SWS\_Can\_00224] Definition of API function Can\_GetVersionInfo** d

<span id="page-57-3"></span>Std\_VersionInfoType\* versioninfo

*Description* This function returns the version information of this module.

*Parameters (out)* versioninfo Pointer to where to store the version information of this module.

**[SWS\_Can\_00177]** dIf development error detection for the Can module is enabled: The function [Can\\_GetVersionInfo](#page-57-3) shall raise the error [CAN\\_E\\_PARAM\\_POINTER](#page-47-5) if

58 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

description of the Can module. See chapter [10](#page-87-0) about configuration description.

*Parameters (out)* None *Return value* None

*Available via* Can.h

state CAN\_UNINIT.c

trollers are not in state UNINIT.c

<span id="page-57-0"></span>**8.3.1.2 Can\_GetVersionInfo**

*Service ID [hex]* 0x07

*Return value* None

*Available via* Can.h

c

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Service Name* Can\_GetVersionInfo

*Syntax* void Can\_GetVersionInfo (

)

the parameter versionInfo is a null pointer.c

c

*Description* This function initializes the module.

<span id="page-58-0"></span>**8.3.1.3 Can\_DeInit**

*Service Name* Can\_DeInit

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x10

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Can.h

state STARTED

CAN\_READY.c

<span id="page-58-3"></span>**[SWS\_Can\_91012]**

state STARTED.c

<span id="page-58-2"></span>**[SWS\_Can\_91011]**

*Syntax* void Can\_DeInit (

<span id="page-58-4"></span>void )

*Description* This function de-initializes the module.

*Upstream requirements:* [SRS\\_BSW\\_00369](#page-23-9)

*Upstream requirements:* [SRS\\_BSW\\_00369](#page-23-9)

**Note:** General behavior and constraints on de-initialization functions are specified by [SWS\_BSW\_00152], [SWS\_BSW\_00072], [SWS\_BSW\_00232], [SWS\_BSW\_00233]

**Caveat:** Caller of the [Can\\_DeInit](#page-58-4) function has to be sure no CAN controller is in the

dIf development error detection for the Can module is enabled: The function [Can\\_DeInit](#page-58-4) shall raise the error [CAN\\_E\\_TRANSITION](#page-47-4) if the driver is not in state

dIf development error detection for the Can module is enabled: The function [Can\\_-](#page-58-4) [DeInit](#page-58-4) shall raise the error [CAN\\_E\\_TRANSITION](#page-47-4) if any of the CAN controllers is in

59 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

d

c

<span id="page-58-1"></span>**[SWS\_Can\_91002] Definition of API function Can\_DeInit** *Upstream requirements:* [SRS\\_Can\\_01166,](#page-24-1) [SRS\\_BSW\\_00336](#page-22-15)

<span id="page-59-0"></span>**8.3.2 Services affecting one single CAN Controller**

*Syntax* Std\_ReturnType Can\_SetBaudrate (

)

<span id="page-59-2"></span>uint8 Controller, uint16 BaudRateConfigID

[drate](#page-59-2) can be used to switch between different configurations.

[\[SWS\\_Can\\_00256\]](#page-32-4) and [\[SWS\\_Can\\_00260\]](#page-32-5)).

E\_NOT\_OK if the driver is not yet initialized.c

**[SWS\_CAN\_00491] Definition of API function Can\_SetBaudrate** d

*Reentrancy* Reentrant for different Controllers. Non reentrant for the same Controller. *Parameters (in)* Controller CAN controller, whose baud rate shall be set

BaudRateConfigID references a baud rate configuration by ID (see CanController

E\_NOT\_OK: Service request not accepted

BaudRateConfigID)

*Return value* Std\_ReturnType E\_OK: Service request accepted, setting of (new) baud rate started

*Description* This service shall set the baud rate configuration of the CAN controller. Depending on

necessary baud rate modifications the controller might have to reset.

There might be several baud rate configurations available. The function [Can\\_SetBau-](#page-59-2)

Depending on the old and new baud rate configuration only a subset of parameters may be changed during runtime and a re-initialization of the CAN Controller might be

If the call of [Can\\_SetBaudrate](#page-59-2) will cause a re-initialization of the CAN Controller the CAN controller must be in state STOPPED when this function is called (see

The CAN controller is in state STOPPED after (re-)initialization (see

**[SWS\_Can\_00492]** dIf development error detection for the Can module is enabled: The function [Can\\_SetBaudrate](#page-59-2) shall raise the error [CAN\\_E\\_UNINIT](#page-47-6) and return

**[SWS\_Can\_00493]** dIf development error detection for the Can module is enabled: The function [Can\\_SetBaudrate](#page-59-2) shall raise the error [CAN\\_E\\_PARAM\\_BAUDRATE](#page-47-0) and

60 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

return E\_NOT\_OK if the parameter BaudRateConfigID has an invalid value.c

<span id="page-59-1"></span>**8.3.2.1 Can\_SetBaudrate**

*Service ID [hex]* 0x0f

*Parameters (inout)* None *Parameters (out)* None

*Available via* Can.h

c

avoidable.

[\[SWS\\_Can\\_00259\]](#page-31-3)).

*Sync/Async* Synchronous

*Service Name* Can\_SetBaudrate

**[SWS\_Can\_00494]** dIf development error detection for the Can module is enabled the function [Can\\_SetBaudrate](#page-59-2) shall raise the error [CAN\\_E\\_PARAM\\_CONTROLLER](#page-47-7) and

**[SWS\_Can\_00500]** dIf the requested baud rate change can not performed without a

return E\_NOT\_OK if the parameter Controller is out of range.c

<span id="page-60-0"></span>**8.3.2.2 Can\_SetControllerMode**

*Service Name* Can\_SetControllerMode

*Service ID [hex]* 0x03

*Parameters (inout)* None *Parameters (out)* None

*Available via* Can.h

<span id="page-60-1"></span>**[SWS\_Can\_00017]**

during sleep transition.

c

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

)

*Syntax* Std\_ReturnType Can\_SetControllerMode ( uint8 Controller,

*Return value* Std\_ReturnType E\_OK: request accepted

*Upstream requirements:* [SRS\\_SPAL\\_12169,](#page-25-15) [SRS\\_Can\\_01053](#page-24-6)

ously used by functions [Can\\_SetBaudrate](#page-59-2) or [Can\\_Init](#page-56-6).c

re-initialization of the CAN Controller E\_NO\_OK shall be returned.c

**[SWS\_Can\_00230] Definition of API function Can\_SetControllerMode** d

<span id="page-60-2"></span>[Can\\_ControllerStateType](#page-54-4) Transition

*Parameters (in)* Controller CAN controller for which the status shall be changed

*Description* This function performs software triggered state transitions of the CAN controller State machine.

dThe function [Can\\_SetControllerMode](#page-60-2) shall perform software triggered state tran-

**[SWS\_Can\_00384]** dEach time the CAN controller state machine is triggered with the state transition value CAN\_CS\_STARTED, the function [Can\\_SetControllerMode](#page-60-2) shall re-initialize the CAN controller with the same controller configuration set previ-

Refer to [\[SWS\\_Can\\_00048\]](#page-35-3) for the case of a wakeup event from CAN bus occurred

61 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

sitions of the CAN controller State machine. See also [\[SRS\\_SPAL\\_12169\]](#page-25-15)c

Transition Transition value to request new CAN controller state

E\_NOT\_OK: request not accepted, a development error occurred

**[SWS\_Can\_00294]** dThe function [Can\\_SetControllerMode](#page-60-2) shall disable the wake-

**[SWS\_Can\_00196]** dThe function [Can\\_SetControllerMode](#page-60-2) shall enable interrupts

**[SWS\_Can\_00425]** dEnabling of CAN interrupts shall not be executed, when CAN interrupts have been disabled by function [Can\\_DisableControllerInterrupts](#page-62-3).c

**[SWS\_Can\_00197]** dThe function [Can\\_SetControllerMode](#page-60-2) shall disable interrupts

**[SWS\_Can\_00426]** dDisabling of CAN interrupts shall not be executed, when CAN interrupts have been disabled by function [Can\\_DisableControllerInterrupts](#page-62-3).c

**[SWS\_Can\_00198]** dIf development error detection for the Can module is enabled: if the module is not yet initialized, the function [Can\\_SetControllerMode](#page-60-2) shall raise

**[SWS\_Can\_00199]** dIf development error detection for the Can module is enabled: if the parameter is out of range, the function [Can\\_SetControllerMode](#page-60-2) shall raise

<span id="page-61-0"></span>**[SWS\_Can\_00200]** dIf development error detection for the Can module is enabled: if an invalid transition has been requested, the function [Can\\_SetControllerMode](#page-60-2)

**[SWS\_Can\_00603]** dIf selective wakeup is supported by hardware and the requested mode is CAN\_CS\_STARTED,CAN controller shall call the API CanIf\_ConfirmCtrlPnAvailability() for the corresponding abstract CanIf ControllerId. CanIf\_- ConfirmCtrlPnAvailability informs CanNm (through CanIf and CanSm) that se-

62 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

development error [CAN\\_E\\_PARAM\\_CONTROLLER](#page-47-7) and return E\_NOT\_OK.c

shall raise the error [CAN\\_E\\_TRANSITION](#page-47-4) and return E\_NOT\_OK.c

development error [CAN\\_E\\_UNINIT](#page-47-6) and return E\_NOT\_OK.c

up interrupt, while checking the wake-up status.c

that are needed in the new state.c

that are not allowed in the new state.c

lective wakeup is enabled.c

<span id="page-62-0"></span>**8.3.2.3 Can\_DisableControllerInterrupts**

*Upstream requirements:* [SRS\\_BSW\\_00312](#page-22-16)

*Service Name* Can\_DisableControllerInterrupts

<span id="page-62-3"></span>)

*Upstream requirements:* [SRS\\_Can\\_01043](#page-23-13)

times before the interrupts are re-enabled.c

interrupt enable state can be restored.c

*Service ID [hex]* 0x04

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Can.h

CAN Controller are enabled.c

<span id="page-62-2"></span>**[SWS\_Can\_00049]**

Implementation note:

Implementation example:

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* void Can\_DisableControllerInterrupts ( uint8 Controller

*Description* This function disables all interrupts for this CAN controller.

d

c

<span id="page-62-1"></span>**[SWS\_Can\_00231] Definition of API function Can\_DisableControllerInterrupts**

*Parameters (in)* Controller CAN controller for which interrupts shall be disabled.

dThe function [Can\\_DisableControllerInterrupts](#page-62-3) shall access the CAN controller registers to disable all interrupts for that CAN controller only, if interrupts for that

<span id="page-62-4"></span>**[SWS\_Can\_00202]** dWhen [Can\\_DisableControllerInterrupts](#page-62-3) has been called several times, [Can\\_EnableControllerInterrupts](#page-63-2) must be called as many

The function [Can\\_DisableControllerInterrupts](#page-62-3) can increase a counter on every execution that indicates how many [Can\\_EnableControllerInterrupts](#page-63-2) need

**[SWS\_Can\_00204]** dThe Can module shall track all individual enabling and disabling of interrupts in other functions (i.e. [Can\\_SetControllerMode](#page-60-2)) , so that the correct

63 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

to be called before the interrupts will be enabled (incremental disable).

• in 'interrupts enabled mode': For each interrupt state change does not only modify

• [Can\\_DisableControllerInterrupts](#page-62-3) and [Can\\_EnableControllerIn-](#page-63-2)

• [Can\\_EnableControllerInterrupts](#page-63-2) reads the software flags to re-enable

**[SWS\_Can\_00205]** dIf development error detection for the Can module is enabled: The function [Can\\_DisableControllerInterrupts](#page-62-3) shall raise the error [CAN\\_E\\_-](#page-47-6)

**[SWS\_Can\_00206]** dIf development error detection for the Can module is enabled: The function [Can\\_DisableControllerInterrupts](#page-62-3) shall raise the error [CAN\\_E\\_-](#page-47-7)

<span id="page-63-1"></span>**[SWS\_Can\_00232] Definition of API function Can\_EnableControllerInterrupts**

*Parameters (in)* Controller CAN controller for which interrupts shall be re-enabled

64 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

the interrupt enable bit, but also a software flag.

[terrupts](#page-63-2) do not modify the software flags.

the correct interrupts.

[UNINIT](#page-47-6) if the driver not yet initialized.c

<span id="page-63-0"></span>**8.3.2.4 Can\_EnableControllerInterrupts**

*Upstream requirements:* [SRS\\_BSW\\_00312](#page-22-16)

*Service Name* Can\_EnableControllerInterrupts

<span id="page-63-2"></span>)

*Service ID [hex]* 0x05

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Can.h

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* void Can\_EnableControllerInterrupts ( uint8 Controller

*Description* This function enables all allowed interrupts.

d

c

• in 'interrupts disabled mode': only the software flag is modified.

[PARAM\\_CONTROLLER](#page-47-7) if the parameter Controller is out of range.c

<span id="page-64-1"></span>**[SWS\_Can\_00050]**

before.c

*Upstream requirements:* [SRS\\_Can\\_01043](#page-23-13)

[\[SWS\\_Can\\_00202\]](#page-62-4) applies to this function.

[UNINIT](#page-47-6) if the driver not yet initialized.c

<span id="page-64-0"></span>**8.3.2.5 Can\_CheckWakeup**

*Service ID [hex]* 0x0b

*Parameters (inout)* None *Parameters (out)* None

*Available via* Can.h

c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* Can\_CheckWakeup

*Syntax* Std\_ReturnType Can\_CheckWakeup (

)

<span id="page-64-2"></span>uint8 Controller

must be enabled according the current software status.c

dThe function [Can\\_EnableControllerInterrupts](#page-63-2) shall enable all interrupts that

**[SWS\_Can\_00208]** dThe function [Can\\_EnableControllerInterrupts](#page-63-2) shall perform no action when [Can\\_DisableControllerInterrupts](#page-62-3) has not been called

**[SWS\_Can\_00209]** dIf development error detection for the Can module is enabled: The function [Can\\_EnableControllerInterrupts](#page-63-2) shall raise the error [CAN\\_E\\_-](#page-47-6)

**[SWS\_Can\_00210]** dIf development error detection for the Can module is enabled: The function [Can\\_EnableControllerInterrupts](#page-63-2) shall raise the error [CAN\\_E\\_-](#page-47-7)

See also implementation example for ["Can\\_DisableControllerInterrupts"](#page-62-0).

[PARAM\\_CONTROLLER](#page-47-7) if the parameter Controller is out of range.c

**[SWS\_Can\_00360] Definition of API function Can\_CheckWakeup** d

*Parameters (in)* Controller Controller to be checked for a wakeup.

*Return value* Std\_ReturnType E\_OK: API call has been accepted

*Description* This function checks if a wakeup has occurred for the given controller.

65 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

E\_NOT\_OK: API call has not been accepted

**[SWS\_Can\_00361]** dThe function [Can\\_CheckWakeup](#page-64-2) shall check if the requested CAN controller has detected a wakeup. If a wakeup event was successfully detected,

**[SWS\_Can\_00362]** dIf development error detection for the Can module is enabled: The function [Can\\_CheckWakeup](#page-64-2) shall raise the error [CAN\\_E\\_UNINIT](#page-47-6) if the driver is

**[SWS\_Can\_00363]** dIf development error detection for the Can module is enabled: The function [Can\\_CheckWakeup](#page-64-2) shall raise the error [CAN\\_E\\_PARAM\\_CONTROLLER](#page-47-7) if

**[SWS\_Can\_91004] Definition of API function Can\_GetControllerErrorState** d

<span id="page-65-2"></span>[Can\\_ErrorStateType\\*](#page-54-5) ErrorStatePtr

*Parameters (in)* ControllerId Abstracted CanIf ControllerId which is assigned to a CAN

*Return value* Std\_ReturnType E\_OK: Error state request has been accepted.

*Description* This service obtains the error state of the CAN controller.

*Upstream requirements:* [SRS\\_BSW\\_00406,](#page-23-1) [SRS\\_BSW\\_00416](#page-23-14)

error [CAN\\_E\\_UNINIT](#page-47-6) and return E\_NOT\_OK.c

*Parameters (out)* ErrorStatePtr Pointer to a memory location, where the error state of the CAN

dIf development error detection for the Can module is enabled: if the module is not yet initialized, the function [Can\\_GetControllerErrorState](#page-65-2) shall raise development

66 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

controller will be stored.

controller, which is requested for ErrorState.

E\_NOT\_OK: Error state request has not been accepted.

reporting shall be done to EcuM via API EcuM\_SetWakeupEvent.c

the parameter Controller is out of range.c

<span id="page-65-0"></span>**8.3.2.6 Can\_GetControllerErrorState**

*Service Name* Can\_GetControllerErrorState

)

*Reentrancy* Non Reentrant for the same ControllerId

*Service ID [hex]* 0x11

*Parameters (inout)* None

*Available via* Can.h

<span id="page-65-1"></span>**[SWS\_Can\_91005]**

c

*Sync/Async* Synchronous

*Syntax* Std\_ReturnType Can\_GetControllerErrorState ( uint8 ControllerId,

not yet initialized.c

<span id="page-66-1"></span>**[SWS\_Can\_91006]**

<span id="page-66-2"></span>**[SWS\_Can\_91007]**

<span id="page-66-3"></span>**[SWS\_Can\_91008]**

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-22-13)

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-22-13)

*Upstream requirements:* [SRS\\_Can\\_01167](#page-24-16)

<span id="page-66-0"></span>**8.3.2.7 Can\_GetControllerMode**

*Service Name* Can\_GetControllerMode

*Service ID [hex]* 0x12

*Parameters (inout)* None

*Available via* Can.h

of the requested CAN controller.c

c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

)

*Syntax* Std\_ReturnType Can\_GetControllerMode ( uint8 Controller,

and shall return the error status to upper layer.c

dIf development error detection for the Can module is enabled: if the parameter ControllerId is out of range, the function [Can\\_GetControllerErrorState](#page-65-2) shall raise

dIf development error detection for the Can module is enabled: if the parameter ErrorStatePtr is a null pointer, the function [Can\\_GetControllerErrorState](#page-65-2) shall

dWhen the API [Can\\_GetControllerErrorState](#page-65-2)() is called with Controller Id as input parameter then Can driver shall read the error state register of Can Controller

development error [CAN\\_E\\_PARAM\\_CONTROLLER](#page-47-7) and return E\_NOT\_OK.c

raise development error [CAN\\_E\\_PARAM\\_POINTER](#page-47-5) and return E\_NOT\_OK.c

**[SWS\_Can\_91014] Definition of API function Can\_GetControllerMode** d

<span id="page-66-4"></span>[Can\\_ControllerStateType\\*](#page-54-4) ControllerModePtr

*Parameters (out)* ControllerModePtr Pointer to a memory location, where the current mode of the CAN

accepted.

**[SWS\_Can\_91015]** dThe service [Can\\_GetControllerMode](#page-66-4) shall return the mode

67 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

controller will be stored.

E\_NOT\_OK: Controller mode request has not been

*Parameters (in)* Controller CAN controller for which the status shall be requested.

*Return value* Std\_ReturnType E\_OK: Controller mode request has been accepted.

*Description* This service reports about the current status of the requested CAN controller.

<span id="page-67-3"></span>**[SWS\_Can\_91016]**

<span id="page-67-2"></span>**[SWS\_Can\_91017]**

<span id="page-67-0"></span>**[SWS\_Can\_91018]**

d

c

the driver is not yet initialized.c

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-22-13)

Det\_ReportError service of the DET.c

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-22-13)

Det\_ReportError service of the DET.c

<span id="page-67-1"></span>**8.3.2.8 canGetControllerRxErrorCounter**

*Service Name* Can\_GetControllerRxErrorCounter

)

*Reentrancy* Non Reentrant for the same ControllerId

*Service ID [hex]* 0x30

*Parameters (inout)* None

*Available via* Can.h

*Sync/Async* Synchronous

*Syntax* Std\_ReturnType Can\_GetControllerRxErrorCounter ( uint8 ControllerId, uint8\* RxErrorCounterPtr

*Return value* Std\_ReturnType E\_OK: Rx error counter available.

*Upstream requirements:* [SRS\\_BSW\\_00406,](#page-23-1) [SRS\\_BSW\\_00416](#page-23-14)

dIf development error detection for the Can module is enabled: The function [Can\\_-](#page-66-4) [GetControllerMode](#page-66-4) shall raise the error [CAN\\_E\\_UNINIT](#page-47-6) and return E\_NOT\_OK if

dIf parameter Controller of [Can\\_GetControllerMode](#page-66-4)() has an invalid value, the CanDrv shall report development error code [CAN\\_E\\_PARAM\\_CONTROLLER](#page-47-7) to the

dIf parameter ControllerModePtr of [Can\\_GetControllerMode](#page-66-4)() has an null pointer, the CanDrv shall report development error code [CAN\\_E\\_PARAM\\_POINTER](#page-47-5) to the

**[SWS\_Can\_00511] Definition of API function Can\_GetControllerRxErrorCounter**

*Parameters (in)* ControllerId CAN controller, whose current Rx error counter shall be acquired.

*Parameters (out)* RxErrorCounterPtr Pointer to a memory location, where the current Rx error counter

*Description* Returns the Rx error counter for a CAN controller. This value might not be available for all CAN controllers, in which case E\_NOT\_OK would be returned.

68 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

this value for any assumption about the current bus state.

of the CAN controller will be stored.

Please note that the value of the counter might not be correct at the moment the API returns it, because the Rx counter is handled asynchronously in hardware. Applications should not trust

E\_NOT\_OK: Wrong ControllerId, or Rx error counter not available.

<span id="page-68-3"></span>**[SWS\_Can\_00512]**

<span id="page-68-1"></span>**[SWS\_Can\_00513]**

<span id="page-68-2"></span>**[SWS\_Can\_00514]**

<span id="page-68-4"></span>**[SWS\_Can\_00515]**

d

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-23-1)

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-22-13)

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-22-13)

*Upstream requirements:* [SRS\\_Can\\_01170](#page-24-17)

and shall return the Rx error count to upper layer.c

<span id="page-68-0"></span>**8.3.2.9 Can\_GetControllerTxErrorCounter**

*Service Name* Can\_GetControllerTxErrorCounter

)

*Reentrancy* Non Reentrant for the same ControllerId

*Service ID [hex]* 0x31

*Parameters (inout)* None

*Sync/Async* Synchronous

*Syntax* Std\_ReturnType Can\_GetControllerTxErrorCounter ( uint8 ControllerId, uint8\* TxErrorCounterPtr

error [CAN\\_E\\_UNINIT](#page-47-6) and return E\_NOT\_OK.c

dIf development error detection for the Can module is enabled: if the module is not yet initialized, the function Can\_GetControllerRxErrorCounter shall raise development

dIf development error detection for the Can module is enabled: if the parameter ControllerId is out of range, the function Can\_GetControllerRxErrorCounter shall raise de-

dIf development error detection for the Can module is enabled: if the parameter Rx-ErrorCounterPtr is a null pointer, the function Can\_GetControllerRxErrorCounter shall

dWhen the API Can\_GetControllerRxErrorCounter is called with Controller Id as input parameter then Can driver shall read the Rx error counter register of Can Controller

**[SWS\_Can\_00516] Definition of API function Can\_GetControllerTxErrorCounter**

*Parameters (in)* ControllerId CAN controller, whose current Tx error counter shall be acquired.

<span id="page-68-5"></span>5

69 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

velopment error [CAN\\_E\\_PARAM\\_CONTROLLER](#page-47-7) and return E\_NOT\_OK.c

raise development error [CAN\\_E\\_PARAM\\_POINTER](#page-47-5) and return E\_NOT\_OK.c

4 *Parameters (out)* TxErrorCounterPtr Pointer to a memory location, where the current Tx error counter

*Description* Returns the Tx error counter for a CAN controller. This value might not be available for all CAN controllers, in which case E\_NOT\_OK would be returned.

dIf development error detection for the Can module is enabled: if the module is not yet initialized, the function [Can\\_GetControllerTxErrorCounter](#page-68-5) shall raise develop-

dIf development error detection for the Can module is enabled: if the parameter ControllerId is out of range, the function [Can\\_GetControllerTxErrorCounter](#page-68-5) shall

dIf development error detection for the Can module is enabled: if the parameter TxErrorCounterPtr is a null pointer, the function [Can\\_GetControllerTxErrorCounter](#page-68-5) shall raise development error [CAN\\_E\\_PARAM\\_POINTER](#page-47-5) and return E\_NOT\_OK.c

dWhen the API [Can\\_GetControllerTxErrorCounter](#page-68-5) is called with Controller Id as input parameter then Can driver shall read the Tx error counter register of Can

70 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

raise development error [CAN\\_E\\_PARAM\\_CONTROLLER](#page-47-7) and return E\_NOT\_OK.c

this value for any assumption about the current bus state.

*Return value* Std\_ReturnType E\_OK: Tx error counter available.

*Available via* Can.h

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-23-1)

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-22-13)

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-22-13)

*Upstream requirements:* [SRS\\_Can\\_01170](#page-24-17)

Controller and shall return the Tx error count to upper layer.c

ment error [CAN\\_E\\_UNINIT](#page-47-6) and return E\_NOT\_OK.c

<span id="page-69-2"></span>**[SWS\_Can\_00517]**

<span id="page-69-0"></span>**[SWS\_Can\_00518]**

<span id="page-69-1"></span>**[SWS\_Can\_00519]**

<span id="page-69-3"></span>**[SWS\_Can\_00520]**

c

of the CAN controller will be stored.

Please note that the value of the counter might not be correct at the moment the API returns it, because the Tx counter is handled asynchronously in hardware. Applications should not trust

E\_NOT\_OK: Wrong ControllerId, or Tx error counter not available.

<span id="page-70-0"></span>**8.3.2.10 Can\_GetCurrentTime**

*Status:* DRAFT

*Service ID [hex]* 0x32

*Parameters (inout)* None

*Available via* Can.h

opment error [CAN\\_E\\_UNINIT](#page-47-6).c

error [CAN\\_E\\_PARAM\\_CONTROLLER](#page-47-7).c

error [CAN\\_E\\_PARAM\\_POINTER](#page-47-5).c

**[SWS\_Can\_00521]**

**[SWS\_Can\_00522]**

**[SWS\_Can\_00523]**

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

d

c

*Upstream requirements:* [SRS\\_Can\\_01181](#page-25-14)

*Service Name* Can\_GetCurrentTime (draft)

)

*Syntax* Std\_ReturnType Can\_GetCurrentTime (

*Parameters (out)* timeStampPtr current time stamp *Return value* Std\_ReturnType E\_OK: successful

**Tags:** atp.Status=draft

<span id="page-70-2"></span>uint8 ControllerId,

*Parameters (in)* ControllerId Index of the addresses CAN controller.

<span id="page-70-1"></span>**[SWS\_CAN\_91026] Definition of API function Can\_GetCurrentTime**

[Can\\_TimeStampType\\*](#page-56-7) timeStampPtr

*Description* Returns a time value out of the HW registers according to the capability of the HW

E\_NOT\_OK: failed

Important Note: Can\_GetCurrentTime may be called within an exclusive area.

dIf development error detection is enabled: the function shall check that the service [Can\\_Init](#page-56-6) was previously called. If the check fails, the function shall raise the devel-

dIf development error detection is enabled: the function shall check the parameter ControllerId for being valid. If the check fails, the function shall raise the development

dIf development error detection is enabled: the function shall check the parameter timeStampPtr for being valid. If the check fails, the function shall raise the development

dThe function shall be pre-compile time configurable On/Off by the configuration pa-

<span id="page-71-1"></span>**[SWS\_CAN\_91025] Definition of API function Can\_EnableEgressTimeStamp**

*Parameters (in)* Hth information which HW-transmit handle shall be used for enabling

dIf development error detection is enabled: the function shall check that the service [Can\\_Init](#page-56-6) was previously called. If the check fails, the function shall raise the devel-

72 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

<span id="page-71-2"></span>the time stamp.

performance.

Some HW does store once the egress time stamp marker and some HW needs it always before transmission. There will be no "disable" functionality, due to the fact, that the message type is

Note: This is the smallest granularity which can be added for enabling the timestamp, at HTH level, without affecting the

**[SWS\_Can\_00524]**

rameter: CanGlobalTimeSupport.c

*Status:* DRAFT

*Service ID [hex]* 0x33

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Can.h

opment error [CAN\\_E\\_UNINIT](#page-47-6).c

**[SWS\_Can\_00525]**

*Status:* DRAFT

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-71-0"></span>**8.3.2.11 Can\_EnableEgressTimeStamp**

*Upstream requirements:* [SRS\\_Can\\_01181](#page-25-14)

*Service Name* Can\_EnableEgressTimeStamp (draft) *Syntax* void Can\_EnableEgressTimeStamp (

)

[Can\\_HwHandleType](#page-53-2) Hth

*Description* Activates egress time stamping on a dedicated HTH.

**Tags:** atp.Status=draft

always "time stamped" by network design.

*Status:* DRAFT

d

dIf development error detection for the Can module is enabled: The function [Can\\_-](#page-75-3) [Write](#page-75-3) shall raise the error [CAN\\_E\\_PARAM\\_HANDLE](#page-47-8) and shall return E\_NOT\_OK if the

dThe function shall be pre compile time configurable On/Off by the configuration pa-

dCaveat: The function requires previous controller initialization ([Can\\_Init](#page-56-6)).c

<span id="page-72-1"></span>**[SWS\_CAN\_91027] Definition of API function Can\_GetEgressTimeStamp**

<span id="page-72-2"></span>[Can\\_TimeStampType\\*](#page-56-7) timeStampPtr

TxPduId L-PDU handle of CAN L-PDU for which the time stamp shall be

E\_NOT\_OK: failed to read time stamp.

Hth HW-transmit handle for which the egress timestamp shall be

returned.

retrieved

*Description* Reads back the egress time stamp on a dedicated message object. It needs to be called within

5

73 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

parameter Hth is not a configured Hardware Transmit Handle.c

**[SWS\_Can\_00526]**

**[SWS\_Can\_00527]**

**[SWS\_Can\_00528]**

*Status:* DRAFT

d

rameter: CanGlobalTimeSupport.c

<span id="page-72-0"></span>**8.3.2.12 Can\_GetEgressTimeStamp**

*Upstream requirements:* [SRS\\_Can\\_01181](#page-25-14)

*Service Name* Can\_GetEgressTimeStamp (draft)

)

*Reentrancy* Non Reentrant for the same TxPduId.

*Parameters (out)* timeStampPtr current time stamp *Return value* Std\_ReturnType E\_OK: success

> the TxConfirmation() function. **Tags:** atp.Status=draft

*Syntax* Std\_ReturnType Can\_GetEgressTimeStamp ( PduIdType TxPduId, [Can\\_HwHandleType](#page-53-2) Hth,

*Status:* DRAFT

*Service ID [hex]* 0x34

*Parameters (inout)* None

*Parameters (in)*

*Sync/Async* Synchronous

*Status:* DRAFT

*Status:* DRAFT

4

dIf development error detection is enabled: the function shall check that the service [Can\\_Init](#page-56-6) was previously called. If the check fails, the function shall raise the devel-

dIf development error detection is enabled: the function shall check the parameter TxPduId for being valid. If the check fails, the function shall raise the development

dIf development error detection for the Can module is enabled: The function [Can\\_-](#page-72-2) [GetEgressTimeStamp](#page-72-2) shall raise the error [CAN\\_E\\_PARAM\\_HANDLE](#page-47-8) and shall return E\_NOT\_OK if the parameter Hth is not a configured Hardware Transmit Handle.c

dIf development error detection is enabled: the function shall check the parameter timeStampPtr for being valid. If the check fails, the function shall raise the development

dThe function shall be pre-compile time configurable On/Off by the configuration pa-

74 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

dCaveat: The function requires previous controller initialization ([Can\\_Init](#page-56-6)).c

*Available via* Can.h

opment error [CAN\\_E\\_UNINIT](#page-47-6).c

error [CAN\\_E\\_PARAM\\_LPDU](#page-47-9).c

**[SWS\_Can\_00529]**

**[SWS\_Can\_00530]**

**[SWS\_Can\_00531]**

**[SWS\_Can\_00532]**

**[SWS\_Can\_00533]**

**[SWS\_Can\_00534]**

*Status:* DRAFT

*Status:* DRAFT

error [CAN\\_E\\_PARAM\\_POINTER](#page-47-5).c

rameter: CanGlobalTimeSupport.c

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

<span id="page-74-0"></span>**8.3.2.13 Can\_GetIngressTimeStamp**

*Upstream requirements:* [SRS\\_Can\\_01181](#page-25-14)

*Service Name* Can\_GetIngressTimeStamp (draft)

)

*Syntax* Std\_ReturnType Can\_GetIngressTimeStamp ( [Can\\_HwHandleType](#page-53-2) Hrh,

*Reentrancy* Non Reentrant for the same Hrh, Reentrant for different Hrh

*Parameters (out)* timeStampPtr current time stamp *Return value* Std\_ReturnType E\_OK: success

> the RxIndication() function. **Tags:** atp.Status=draft

*Status:* DRAFT

*Service ID [hex]* 0x35

*Parameters (inout)* None

*Available via* Can.h

opment error [CAN\\_E\\_UNINIT](#page-47-6).c

error [CAN\\_E\\_PARAM\\_POINTER](#page-47-5).c

**[SWS\_Can\_00535]**

**[SWS\_Can\_00536]**

**[SWS\_Can\_00537]**

*Status:* DRAFT

*Status:* DRAFT

*Status:* DRAFT

*Sync/Async* Synchronous

d

c

<span id="page-74-1"></span>**[SWS\_CAN\_91028] Definition of API function Can\_GetIngressTimeStamp**

<span id="page-74-2"></span>[Can\\_TimeStampType\\*](#page-56-7) timeStampPtr

*Parameters (in)* Hrh HW-receive handle for which the ingress timestamp shall be retrieved

*Description* Reads back the ingress time stamp on a dedicated message object. It needs to be called within

dIf development error detection is enabled: the function shall check that the service [Can\\_Init](#page-56-6) was previously called. If the check fails, the function shall raise the devel-

dIf development error detection for the Can module is enabled: The function Can\_GetIngressTimeStamp shall raise the error [CAN\\_E\\_PARAM\\_HANDLE](#page-47-8) and shall return E\_NOT\_OK if the parameter Hrh is not a configured Hardware Receive Handle.c

dIf development error detection is enabled: the function shall check the parameter timeStampPtr for being valid. If the check fails, the function shall raise the development

75 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

E\_NOT\_OK: failed to read time stamp.

dThe function shall be pre-compile time configurable On/Off by the configuration pa-

dCaveat: The function requires previous controller initialization ([Can\\_Init](#page-56-6)).c

**[SWS\_Can\_00538]**

**[SWS\_Can\_00539]**

<span id="page-75-1"></span>**8.3.3.1 Can\_Write**

d

c

*Status:* DRAFT

rameter: CanGlobalTimeSupport.c

<span id="page-75-0"></span>**8.3.3 Services affecting a Hardware Handle**

*Upstream requirements:* [SRS\\_BSW\\_00312](#page-22-16)

*Syntax* Std\_ReturnType Can\_Write (

)

*Service Name* Can\_Write

*Service ID [hex]* 0x06

*Parameters (inout)* None *Parameters (out)* None

*Available via* Can.h

*Parameters (in)*

*Sync/Async* Synchronous

*Reentrancy* Reentrant (thread-safe)

<span id="page-75-2"></span>**[SWS\_Can\_00233] Definition of API function Can\_Write**

<span id="page-75-3"></span>[Can\\_HwHandleType](#page-53-2) Hth, [const Can\\_PduType\\*](#page-52-4) PduInfo

*Return value* Std\_ReturnType E\_OK: Write command has been accepted

*Description* This function is called by CanIf to pass a CAN message to CanDrv for transmission.

by the HTH is free and if another [Can\\_Write](#page-75-3) is ongoing for the same HTH.

Hth information which HW-transmit handle shall be used for transmit.

E\_NOT\_OK: development error occurred

PduInfo Pointer to SDU user memory, Data Length and Identifier.

ReturnType)

The function [Can\\_Write](#page-75-3) first checks if the hardware transmit object that is identified

76 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

Implicitly this is also the information about the controller to use because the Hth numbers are unique inside one hardware unit.

[CAN\\_BUSY](#page-54-6): No TX hardware buffer available or pre-emptive call of Can\_Write that can't be implemented re-entrant (see Can\_

*Status:* DRAFT

<span id="page-76-1"></span>**[SWS\_Can\_00212]**

<span id="page-76-2"></span>**[SWS\_Can\_00213]**

<span id="page-76-0"></span>**[SWS\_Can\_00214]**

ject is free:

c

c

*Upstream requirements:* [SRS\\_Can\\_01049](#page-24-18)

• The mutex for that HTH is set to 'signaled'

• The mutex for that HTH is released

• The function returns with E\_OK

*Upstream requirements:* [SRS\\_Can\\_01049](#page-24-18)

busy with another transmit request for an L-PDU:

[Can\\_Write](#page-75-3) is left without any actions.

2. The function [Can\\_Write](#page-75-3) shall return CAN\_BUSY.

*Upstream requirements:* [SRS\\_BSW\\_00312,](#page-22-16) [SRS\\_Can\\_01049](#page-24-18)

E\_NOT\_OK if the driver is not yet initialized.c

dThe function [Can\\_Write](#page-75-3) shall perform following actions if the hardware transmit ob-

• The ID, Data Length and SDU are put in a format appropriate for the hardware (if

dThe function [Can\\_Write](#page-75-3) shall perform no actions if the hardware transmit object is

1. The transmission of the other L-PDU shall not be cancelled and the function

dThe function [Can\\_Write](#page-75-3) shall return CAN\_BUSY if a preemptive call of [Can\\_Write](#page-75-3) has been issued, that could not be handled reentrant (i.e. a call with the same HTH).c

**[SWS\_Can\_00216]** dIf development error detection for the Can module is enabled: The function [Can\\_Write](#page-75-3) shall raise the error [CAN\\_E\\_UNINIT](#page-47-6) and shall return

**[SWS\_Can\_00217]** dIf development error detection for the Can module is enabled: The function [Can\\_Write](#page-75-3) shall raise the error [CAN\\_E\\_PARAM\\_HANDLE](#page-47-8) and shall return E\_NOT\_OK if the parameter Hth is not a configured Hardware Transmit Handle.c

77 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

**[SWS\_Can\_00275]** dThe function [Can\\_Write](#page-75-3) shall be non-blocking.c

necessary) and copied in the appropriate hardware registers/buffers.

• All necessary control operations to initiate the transmit are done

<span id="page-77-2"></span>**[SWS\_Can\_00218]**

c

*Upstream requirements:* [SRS\\_Can\\_01005](#page-23-15)

• If the length is more than 64 byte.

not set (refer to Chapter 8.2.3).

message buffer to acquire the PDU's data.c

and the SDU pointer inside PduInfo is a null pointer.c

[01130](#page-24-19)

(CanIf\_TriggerTransmit()) returns E\_NOT\_OK.c

the call of CanIf\_TriggerTransmit().

<span id="page-77-1"></span>**[SWS\_Can\_00506]**

eter PduInfo is a null pointer.c

(no CanControllerFdBaudrateConfig).

for this hardware object (CanTriggerTransmitEnable TRUE).c

dThe function [Can\\_Write](#page-75-3) shall return E\_NOT\_OK and if development error detection for the CAN module is enabled shall raise the error [CAN\\_E\\_PARAM\\_DATA\\_LENGTH](#page-47-10):

• If the length is more than 8 byte and the CAN controller is not in CAN FD mode

• If the length is more than 8 byte and the CAN controller is in CAN FD mode (valid CanControllerFdBaudrateConfig), but the CAN FD flag in Can\_PduType->id is

**[SWS\_Can\_00219]** dIf development error detection for CanDrv is enabled: [Can\\_-](#page-75-3) [Write](#page-75-3)() shall raise [CAN\\_E\\_PARAM\\_POINTER](#page-47-5) and shall return E\_NOT\_OK if the param-

**[SWS\_Can\_00503]** d[Can\\_Write](#page-75-3)() shall accept a null pointer as SDU (Can\_PduType.Can\_SduPtrType NULL) if the trigger transmit API is enabled

<span id="page-77-0"></span>**[SWS\_Can\_00504]** dIf the trigger transmit API is enabled for the hardware object, [Can\\_Write](#page-75-3)() shall interpret a null pointer as SDU (Can\_PduType.Can\_SduPtrType NULL) as request for using the trigger transmit interface. If so and the hardware object is free, [Can\\_Write](#page-75-3)() shall call CanIf\_TriggerTransmit() with the maximum size of the

Note: Using the message buffer size allows for late changes of the PDU size, e.g. if a container PDU receives another contained PDU between the call to [Can\\_Write](#page-75-3)() and

**[SWS\_Can\_00505]** dIf development error detection for CanDrv is enabled: [Can\\_-](#page-75-3) [Write](#page-75-3)() shall raise [CAN\\_E\\_PARAM\\_POINTER](#page-47-5) and shall return E\_NOT\_OK if the trigger transmit API is disabled for this hardware object (CanTriggerTransmitEnable = FALSE)

*Upstream requirements:* [SRS\\_BSW\\_00449,](#page-23-16) [SRS\\_BSW\\_00357,](#page-23-17) [SRS\\_BSW\\_00369,](#page-23-9) [SRS\\_Can\\_-](#page-24-19)

d[Can\\_Write](#page-75-3)() shall return E\_NOT\_OK if the trigger transmit API

**[SWS\_Can\_00486]** dThe CAN Frame has to be sent according to the two most significant bits of Can\_PduType->id. The CAN FD frame bit is only evaluated if CAN

dIf PduInfo->SduLength does not match possible DLC values CanDrv shall use the next higher valid DLC for transmission with initialization of unused bytes to the value of

This chapter lists all functions provided by the Can module to lower layer modules. The lower layer module of Can module is the SPI module. The SPI module, which is part of the MCAL, may used to exchange data between the microcontroller and an external

The Can module does not provide callback functions. Only synchronous MCAL API

The AUTOSAR CAN module supports optional L-PDU callouts on every reception of a

<span id="page-78-0"></span>**[SWS\_Can\_00443] Definition of configurable interface <LPDU\_CalloutName>** d

5

79 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

Controller is in CAN FD mode (valid CanControllerFdBaudrateConfig).c

the corresponding CanFdPaddingValue (see [\[ECUC\\_Can\\_00485\]](#page-120-0)).c

<span id="page-78-3"></span>**[SWS\_Can\_00502]**

CAN controller.

L-PDU.

<span id="page-78-2"></span>**8.4.1 Call-out function**

*Service ID [hex]* 0x20

*Parameters (inout)* None *Parameters (out)* None

*Parameters (in)*

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

*Upstream requirements:* [SRS\\_Can\\_01160](#page-24-20)

<span id="page-78-1"></span>**8.4 Call-back notifications**

may used to access external CAN controllers.

*Service Name* <LPDU\_CalloutName>

*Syntax* boolean <LPDU\_CalloutName> (

)

uint8 Hrh, [Can\\_IdType](#page-52-3) CanId, uint8 CanDataLegth, const uint8\* CanSduPtr

Hrh – CanId – CanDataLegth –

CanSduPtr –

4

where <LPDU\_CalloutName> has to be substituted with the concrete L-PDU callout

<span id="page-79-3"></span>**[SWS\_Can\_00444]** dIf the L-PDU callout returns false, the L-PDU shall not be pro-

<span id="page-79-0"></span>**[SWS\_Can\_00445]** dCan driver shall use the following APIs provided by Icu driver, to

<span id="page-79-1"></span>**[SWS\_Can\_00446]** dIcu\_EnableNotification shall be called when "external"

<span id="page-79-2"></span>**[SWS\_Can\_00447]** dIcu\_DisableNotification shall be called when "external"

These functions are directly called by Basic Software Scheduler. The following functions shall have no return value and no parameter. All functions shall be non-reentrant.

dThere is no requirement regarding the execution order of the CAN main processing

80 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

*Return value* boolean –

name which is configurable, see [\[ECUC\\_Can\\_00434\]](#page-97-0).

<span id="page-79-4"></span>**8.4.2 Enabling/Disabling wakeup notification**

enable and disable the wakeup event notification:

Can controllers have been transitioned to SLEEP state.c

Can controllers have been transitioned to STOPPED state.c

• Icu\_EnableNotification

• Icu\_DisableNotification

<span id="page-79-5"></span>**8.5 Scheduled functions**

*Upstream requirements:* [SRS\\_BSW\\_00428](#page-23-18)

<span id="page-79-6"></span>**[SWS\_Can\_00110]**

functions.c

*Description* –

cessed any further.c

c

c

*Available via* Can\_Externals.h

<span id="page-80-1"></span>**8.5.1**

c

c

<span id="page-80-2"></span>**8.5.1.1 Can\_MainFunction\_Write**

*Service Name* Can\_MainFunction\_Write

*Service ID [hex]* 0x01

<span id="page-80-3"></span>**[SWS\_Can\_00031]**

shall be polled.c

*Available via* SchM\_Can.h

[tion\\_Write](#page-80-4)() functions shall be

*Syntax* void Can\_MainFunction\_Write ( void )

<span id="page-80-4"></span>POLLING.

**[SWS\_Can\_00225] Definition of scheduled function Can\_MainFunction\_Write** d

*Description* This function performs the polling of TX confirmation when CAN\_TX\_PROCESSING is set to

dThe function [Can\\_MainFunction\\_Write](#page-80-4) shall perform the polling of TX confirmation when CanTxProcessing is set to POLLING or MIXED. In case of MIXED processing only the hardware objects for which CanHardwareObjectUsesPolling is set to TRUE

**[SWS\_Can\_00178]** dThe Can module may implement the function [Can\\_MainFunc-](#page-80-4)

<span id="page-80-0"></span>**[SWS\_Can\_00441]** dIf more than one main function period is configured by Can-MainFunctionRWPeriods (see ECUC\_Can\_00437), the name of the [Can\\_MainFunc-](#page-80-4)

• [Can\\_MainFunction\\_Write](#page-80-4)\_<CanMainFunctionRWPeriods.ShortName>() for each CanMainFunctionRWPeriods that is referenced by at least one TRANSMIT

81 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

*Upstream requirements:* [SRS\\_BSW\\_00432,](#page-23-19) [SRS\\_BSW\\_00373,](#page-23-20) [SRS\\_SPAL\\_00157](#page-25-12)

[tion\\_Write](#page-80-4) as empty define in case no polling at all is used.c

CanHardwareObject (see ECUC\_Can\_00438).

<span id="page-81-1"></span>**8.5.1.2 Can\_MainFunction\_Read**

*Service Name* Can\_MainFunction\_Read

*Service ID [hex]* 0x08

<span id="page-81-2"></span>**[SWS\_Can\_00108]**

shall be polled.c

c

c

*Available via* SchM\_Can.h

[tion\\_Read](#page-81-3)() functions shall be

*Syntax* void Can\_MainFunction\_Read ( void )

<span id="page-81-3"></span>POLLING.

*Upstream requirements:* [SRS\\_BSW\\_00432,](#page-23-19) [SRS\\_SPAL\\_00157](#page-25-12)

[tion\\_Read](#page-81-3) as empty define in case no polling at all is used.c

CanHardwareObject (see ECUC\_Can\_00438).

**[SWS\_Can\_00226] Definition of scheduled function Can\_MainFunction\_Read** d

*Description* This function performs the polling of RX indications when CAN\_RX\_PROCESSING is set to

dThe function [Can\\_MainFunction\\_Read](#page-81-3) shall perform the polling of RX indications when CanRxProcessing is set to POLLING or MIXED. In case of MIXED processing only the hardware objects for which CanHardwareObjectUsesPolling is set to TRUE

**[SWS\_Can\_00180]** dThe Can module may implement the function [Can\\_MainFunc-](#page-81-3)

<span id="page-81-0"></span>**[SWS\_Can\_00442]** dIf more than one main function period is configured by Can-MainFunctionRWPeriods (see ECUC\_Can\_00437), the name of the [Can\\_MainFunc-](#page-81-3)

• [Can\\_MainFunction\\_Read](#page-81-3)\_<CanMainFunctionRWPeriods.ShortName>() for each CanMainFunctionRWPeriods that is referenced by at least one RECEIVE

<span id="page-82-0"></span>**8.5.1.3 Can\_MainFunction\_BusOff**

*Service Name* Can\_MainFunction\_BusOff

*Service ID [hex]* 0x09

<span id="page-82-2"></span>**[SWS\_Can\_00109]**

c

d

c

*Available via* SchM\_Can.h

*Syntax* void Can\_MainFunction\_BusOff ( void )

<span id="page-82-4"></span>polled'.

*Upstream requirements:* [SRS\\_BSW\\_00432,](#page-23-19) [SRS\\_SPAL\\_00157](#page-25-12)

[tion\\_BusOff](#page-82-4) as empty define in case no polling at all is used.c

events that are configured statically as 'to be polled'.c

<span id="page-82-1"></span>**8.5.1.4 Can\_MainFunction\_Wakeup**

*Service Name* Can\_MainFunction\_Wakeup

*Service ID [hex]* 0x0a

<span id="page-82-3"></span>**[SWS\_Can\_00112]**

*Available via* SchM\_Can.h

*Syntax* void Can\_MainFunction\_Wakeup ( void )

<span id="page-82-5"></span>polled'.

*Upstream requirements:* [SRS\\_BSW\\_00432,](#page-23-19) [SRS\\_SPAL\\_00157](#page-25-12)

events that are configured statically as 'to be polled'.c

**[SWS\_Can\_00227] Definition of scheduled function Can\_MainFunction\_BusOff** d

*Description* This function performs the polling of bus-off events that are configured statically as 'to be

dThe function [Can\\_MainFunction\\_BusOff](#page-82-4) shall perform the polling of bus-off

**[SWS\_Can\_00183]** dThe Can module may implement the function [Can\\_MainFunc-](#page-82-4)

**[SWS\_Can\_00228] Definition of scheduled function Can\_MainFunction\_Wakeup**

*Description* This function performs the polling of wake-up events that are configured statically as 'to be

dThe function [Can\\_MainFunction\\_Wakeup](#page-82-5) shall perform the polling of wake-up

**[SWS\_Can\_00185]** dThe Can module may implement the function [Can\\_MainFunc-](#page-82-5)

**[SWS\_Can\_00368] Definition of scheduled function Can\_MainFunction\_Mode** d

**[SWS\_Can\_00369]** dThe function [Can\\_MainFunction\\_Wakeup](#page-82-5) shall implement the polling of CAN status register flags to detect transition of CAN Controller state. Com-

This chapter defines all interfaces which are required to fulfill the core functionality of the module. All callback functions that are called by the Can module are implemented

<span id="page-83-0"></span>**[SWS\_Can\_00234] Definition of mandatory interfaces required by module Can**

CanIf\_ControllerBusOff CanIf.h This service indicates a Controller BusOff event

5

84 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

referring to the corresponding CAN Controller with

the abstract CanIf ControllerId.

[tion\\_Wakeup](#page-82-5) as empty define in case no polling at all is used.c

*Description* This function performs the polling of CAN controller mode transitions.

In this chapter all interfaces required from other modules are listed.

in the CanIf module. These callback functions are not configurable.

*API Function Header File Description*

<span id="page-83-1"></span>**8.5.1.5 Can\_MainFunction\_Mode**

*Service Name* Can\_MainFunction\_Mode

*Service ID [hex]* 0x0c

pare to Chapter 7.3.2.c

c

d

*Available via* SchM\_Can.h

<span id="page-83-2"></span>**8.6 Expected Interfaces**

<span id="page-83-3"></span>**8.6.1 Mandatory Interfaces**

*Upstream requirements:* [SRS\\_Can\\_01055](#page-24-4)

*Syntax* void Can\_MainFunction\_Mode ( void )

referring to the corresponding CAN controller with

received CAN Rx L-PDU to the CanIf after passing

been configured then this callout shall be called.

counter (returning either the hardware timer ticks if counter is driven by hardware or the software ticks

processed transmission of a CAN TxPDU.

in PN communication mode referring to the corresponding CAN controller with the abstract Can

RxErrorCounter/ TxErrorCounter values and reports it to the IdsM as security event SEV\_CAN\_ ERRORSTATE\_PASSIVE to the IdsM. It also prepares the context data for the respective security

tx from the parameter CanError and report the bus error as security event SEV\_CAN\_TX\_ERROR\_ DETECTED or SEV\_CAN\_RX\_ERROR\_

DETECTED. It also prepares the context data for the

If ControllerId.

event.

**Tags:** atp.Status=draft

respective security event.

the abstract CanIf ControllerId.

all filters and validation checks.

when user drives counter).

4

CanIf\_ControllerModeIndication CanIf.h This service indicates a controller state transition

CanIf\_RxIndication CanIf.h This service indicates a successful reception of a

CanIf\_TxConfirmation CanIf.h This service confirms a previously successfully

Det\_ReportRuntimeError Det.h Service to report runtime errors. If a callout has

GetCounterValue Os.h This service reads the current count value of a

This chapter defines all interfaces that are required to fulfill an optional functionality of

<span id="page-84-0"></span>**[SWS\_Can\_00235] Definition of optional interfaces requested by module Can**

CanIf\_ConfirmCtrlPnAvailability (draft) CanIf.h This service indicates that the controller is running

CanIf\_ControllerErrorStatePassive CanIf.h The function derives the ErrorCounterTreshold from

CanIf\_ErrorNotification CanIf.h The function shall derive the bus error source rx or

5

85 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

*Upstream requirements:* [SRS\\_SPAL\\_12056,](#page-25-16) [SRS\\_Can\\_01054](#page-24-2)

*API Function Header File Description*

*API Function Header File Description*

c

d

the module.

<span id="page-84-1"></span>**8.6.2 Optional Interfaces**

module) shall check whether the available data fits into the buffer size reported by PduInfoPtr->Sdu Length. If it fits, it shall copy its data into the buffer provided by PduInfoPtr->SduDataPtr and update the length of the actual copied data in PduInfoPtr->Sdu Length. If not, it returns E\_NOT\_OK without

wakeup sources. It will pass the argument to the integrator function EcuM\_CheckWakeupHook. It can also be called by the ISR of a wakeup source to set up the PLL and check other wakeup sources that may be connected to the same interrupt.

changing PduInfoPtr.

channel.

4

CanIf\_TriggerTransmit CanIf.h Within this API, the upper layer module (called

Det\_ReportError Det.h Service to report development errors.

EcuM\_SetWakeupEvent EcuM.h Sets the wakeup event.

c

CanIf module.

<span id="page-85-0"></span>**8.6.3 Configurable Interfaces**

EcuM\_CheckWakeup EcuM.h This function can be called to check the given

Icu\_DisableNotification Icu.h This function disables the notification of a channel. Icu\_EnableNotification Icu.h This function enables the notification on the given

There is no configurable target for the Can module. The Can module always reports to

86 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

*API Function Header File Description*

<span id="page-86-0"></span>**9 Sequence diagrams**

<span id="page-86-2"></span>**9.2 Wakeup sequence**

<span id="page-86-1"></span>**9.1 Interaction between Can and CanIf module**

For sequence diagrams see the CanIf module Specification [\[1\]](#page-18-2).

There are described the sequences for Transmission, Reception and Error Handling.

For Wakeup sequence diagrams refer to Specification of ECU State Manager [\[5\]](#page-18-6).

<span id="page-87-0"></span>**10 Configuration specification**

<span id="page-87-1"></span>**10.1 How to read this chapter**

*Upstream requirements:* [SRS\\_BSW\\_00159](#page-22-17)

SWS\_BSWGeneral [\[3\]](#page-18-4)

<span id="page-87-3"></span>**[SWS\_Can\_00022]**

µController specific.c

<span id="page-87-4"></span>**[SWS\_Can\_00024]**

Port driver, MCU driver etc.)c

ule.

Chapter [10.1](#page-87-1) in the specification to guarantee comprehension.

Chapter 10.3 specifies published information of the Can module.

<span id="page-87-2"></span>**10.2 Containers and configuration parameters**

The described parameters are input for the Can module configurator.

of the parameters describe Chapters [7](#page-26-0) and Chapter [8.](#page-51-1)

*Upstream requirements:* [SRS\\_BSW\\_00167,](#page-22-18) [SRS\\_SPAL\\_12463](#page-25-17)

mappings which are not supported by the implementation.c

This chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-87-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We intend to leave

Chapter [10.2](#page-87-2) specifies the structure (containers) and the parameters of the Can mod-

For details refer to the chapter 10.1 "Introduction to configuration specification" in

The following chapters summarize all configuration parameters. The detailed meanings

dThe code configuration of the Can module is CAN controller specific. If the CAN controller is sited on-chip, the code generation tool for the Can module is µController specific. If the CAN controller is an external device, the generation tool must not be

dThe valid values that can be configured are hardware dependent. Therefore the rules and constraints can't be given in the standard. The configuration tool is responsible to do a static configuration checking, also regarding dependencies between modules (i.e.

**[SWS\_Can\_00507]** dThe Can Driver module shall reject configurations with partition

**Figure 10.1: Can Module Configuration Layout**

**Figure 10.2: Can Controller Configuration Layout**

CanHwPnSupport: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 1 upperMultiplicity = 1

CanPnEnabled: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

CanPnFrameCanId: EcucIntegerParamDef min = 0 max = 4294967295 lowerMultiplicity = 1 upperMultiplicity = 1 CanPnFrameCanIdMask: EcucIntegerParamDef min = 0 max = 4294967295 lowerMultiplicity = 1 upperMultiplicity = 1

CanPnFrameDlc: EcucIntegerParamDef min = 0 max = 8 lowerMultiplicity = 1 upperMultiplicity = 1

CanPnFrameDataMask: EcucIntegerParamDef min = 0 max = 255 lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

+parameter

**Figure 10.3: Can Controller Partial Network Configuration**

91 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

CanPnFrameDataMaskIndex: EcucIntegerParamDef min = 0 max = 7 lowerMultiplicity = 1 upperMultiplicity = 1

CanController: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

CanPartialNetwork: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

CanPnFrameDataMaskSpec: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 8

+subContainer

CanControllerSeg2: EcucIntegerParamDef

CanControllerSyncJumpWidth: EcucIntegerParamDef

CanControllerBaudRateConfigID: EcucIntegerParamDef

CanControllerFdBaudrateConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CanControllerSeg1: EcucIntegerParamDef

CanControllerPropSeg: EcucIntegerParamDef

CanControllerBaudRate: EcucFloatParamDef

min = 0 max = 255

min = 0 max = 255

min = 0 max = 65535 defaultValue = 0

min = 0 max = 255

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+subContainer

**Figure 10.4: Can Controller Baud Rate Configuration Layout**

92 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

min = 0 max = 384

min = 0 max = 2000

CanControllerBaudrateConfig: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

**Figure 10.5: Can General Configuration Layout**

> CanControllerTxBitRateSwitch: EcucBooleanParamDef defaultValue = true

CanControllerSeg1: EcucIntegerParamDef

CanControllerSyncJumpWidth: EcucIntegerParamDef

min = 0 max = 255

+parameter

+parameter

+parameter

min = 0 max = 255

CanControllerFdBaudRate: EcucFloatParamDef

CanControllerPropSeg: EcucIntegerParamDef

CanControllerSeg2: EcucIntegerParamDef

CanControllerSspOffset: EcucIntegerParamDef

min = 0 max = 16000

min = 0 max = 255

min = 0 max = 255

+parameter

+parameter

+parameter

+parameter

min = 0 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 10.6: CanControllerFdBaudrateConfig**

94 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

CanControllerFdBaudrateConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

> TRANSMIT: EcucEnumerationLiteralDef

> > +literal

CanObjectId: EcucIntegerParamDef

min = 0 max = 65535 lowerMultiplicity = 1 upperMultiplicity = 1 withAuto = true symbolicNameValue = true

+parameter

CanControllerRef: EcucReferenceDef

CanController: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

+destination

CanHardwareObjectUsesPolling: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

CAN\_OBJECT\_PL\_64: EcucEnumerationLiteralDef

CanObjectType: EcucEnumerationParamDef

+parameter

RECEIVE: EcucEnumerationLiteralDef

CanIdType: EcucEnumerationParamDef

EXTENDED: EcucEnumerationLiteralDef

> MIXED: EcucEnumerationLiteralDef

+literal

+literal

CanTriggerTransmitEnable: EcucBooleanParamDef lowerMultiplicity = 0 upperMultiplicity = 1 defaultValue = false

+parameter

STANDARD: EcucEnumerationLiteralDef

+literal

+parameter

CanHwObjectCount: EcucIntegerParamDef min = 1 max = 65535 defaultValue = 1

+parameter

CanHardwareObject: EcucParamConfContainerDef

+reference

CanFdPaddingValue: EcucIntegerParamDef min = 0 max = 255 defaultValue = 0 lowerMultiplicity = 0 upperMultiplicity = 1

+literal +literal

+parameter

lowerMultiplicity = 0 upperMultiplicity = \*

+parameter

CanMainFunctionRWPeriodRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

+reference

CanMainFunctionRWPeriods: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

min = 0 max = 4294967295

CAN\_OBJECT\_PL\_8: EcucEnumerationLiteralDef

> CAN\_OBJECT\_PL\_12: EcucEnumerationLiteralDef

CanHwFilterMask: EcucIntegerParamDef

+parameter

+subContainer

lowerMultiplicity = 0 upperMultiplicity = 1

CAN\_OBJECT\_PL\_16: EcucEnumerationLiteralDef

+literal

+literal

BASIC: EcucEnumerationLiteralDef

> CanHandleType: EcucEnumerationParamDef

FULL: EcucEnumerationLiteralDef

+literal

CanHwFilter: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

> CanHwFilterCode: EcucIntegerParamDef min = 0 max = 4294967295

+parameter

CanObjectPayloadLength: EcucEnumerationParamDef

+literal +literal

+parameter

CAN\_OBJECT\_PL\_24: EcucEnumerationLiteralDef

**Figure 10.7: Can Hardware Object Configuration Layout**

95 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

+literal

CAN\_OBJECT\_PL\_48: EcucEnumerationLiteralDef

CAN\_OBJECT\_PL\_32: EcucEnumerationLiteralDef

+literal

CAN\_OBJECT\_PL\_20: EcucEnumerationLiteralDef

+literal

+literal

<span id="page-95-0"></span>**10.2.1 Can**

**Included Containers**

<span id="page-95-1"></span>**10.2.2 CanGeneral**

**Configuration Parameters**

**Included Parameters**

**Container Name** CanGeneral **Parent Container** [Can](#page-95-3)

c

**[ECUC\_Can\_00489] Definition of EcucModuleDef Can** d

**Container Name Multiplicity Scope / Dependency**

**Description** This container holds the configuration of a single CAN Driver.

[CanConfigSet](#page-127-1) 1 This container contains the configuration parameters and sub

**[ECUC\_Can\_00497] Definition of EcucParamConfContainerDef CanGeneral** d

**Description** This container contains the parameters related each CAN Driver Unit.

[CanDevErrorDetect](#page-96-0) 1 [\[ECUC\\_Can\\_00064\]](#page-96-1) [CanEnableSecurityEventReporting](#page-96-2) 1 [\[ECUC\\_Can\\_00496\]](#page-96-3) [CanGlobalTimeSupport](#page-97-1) 1 [\[ECUC\\_Can\\_00498\]](#page-97-2) [CanIndex](#page-97-3) 1 [\[ECUC\\_Can\\_00320\]](#page-97-4) [CanLPduReceiveCalloutFunction](#page-97-5) 0..1 [\[ECUC\\_Can\\_00434\]](#page-97-0) [CanMainFunctionBusoffPeriod](#page-98-0) 0..1 [\[ECUC\\_Can\\_00355\]](#page-98-1) [CanMainFunctionModePeriod](#page-98-2) 1 [\[ECUC\\_Can\\_00376\]](#page-98-3) [CanMainFunctionWakeupPeriod](#page-99-0) 0..1 [\[ECUC\\_Can\\_00357\]](#page-99-1) [CanMultiplexedTransmission](#page-99-2) 1 [\[ECUC\\_Can\\_00095\]](#page-99-3) [CanSetBaudrateApi](#page-100-0) 0..1 [\[ECUC\\_Can\\_00482\]](#page-100-1) [CanTimeoutDuration](#page-100-2) 1 [\[ECUC\\_Can\\_00113\]](#page-100-3) [CanVersionInfoApi](#page-101-0) 1 [\[ECUC\\_Can\\_00106\]](#page-101-1) [CanEcucPartitionRef](#page-101-2) 0..\* [\[ECUC\\_Can\\_00491\]](#page-101-3) [CanOsCounterRef](#page-101-4) 0..1 [\[ECUC\\_Can\\_00431\]](#page-101-5) [CanSupportTTCANRef](#page-102-1) 1 [\[ECUC\\_Can\\_00430\]](#page-102-2)

96 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

**Parameter Name Multiplicity ECUC ID**

[CanGeneral](#page-95-2) 1 This container contains the parameters related each CAN Driver Unit.

<span id="page-95-3"></span><span id="page-95-2"></span>containers of the AUTOSAR Can module.

**Supported Config Variants** VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

**Module Name** Can

**Post-Build Variant Support** true

for cyclic call to Can\_MainFunction\_Read or Can\_Main Function\_Write depending on the referring item.

contains global parameters of the CAN XL Driver.

**Included Containers**

c

c

d

c

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** CanDevErrorDetect **Parent Container** [CanGeneral](#page-95-2)

**Type** EcucBooleanParamDef

**Parameter Name** CanEnableSecurityEventReporting

**Multiplicity** 1

**Value Configuration Class**

**EventReporting** *Status:* DRAFT

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [CanGeneral](#page-95-2)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

[CanMainFunctionRWPeriods](#page-127-2) 0..\* This container contains the parameter for configuring the period

[CanXLGeneral](#page-141-1) 0..1 This container is specified in the SWS CAN XL Driver and

<span id="page-96-1"></span>**[ECUC\_Can\_00064] Definition of EcucBooleanParamDef CanDevErrorDetect** d

<span id="page-96-0"></span>• true: detection and notification is enabled. • false: detection and notification is disabled.

**Link time** –

**Post-build time** –

<span id="page-96-3"></span>**[ECUC\_Can\_00496] Definition of EcucBooleanParamDef CanEnableSecurity**

**Description** Switches the reporting of security events to the IdsM: - true: reporting is enabled. -

**Link time** –

**Post-build time** –

97 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

**Pre-compile time** X All Variants

<span id="page-96-2"></span>false: reporting is disabled. **Tags:** atp.Status=draft

**Pre-compile time** X All Variants

**Description** Switches the development error detection and notification on or off.

<span id="page-97-2"></span>**[ECUC\_Can\_00498] Definition of EcucBooleanParamDef CanGlobalTimeSupport**

**Description** Enables/Disables the Global Time APIs used when hardware timestamping is

**Link time** –

**Post-build time** –

**Description** Specifies the InstanceId of this module instance. If only one instance is present it shall

**Link time** –

**Post-build time** –

<span id="page-97-0"></span>**[ECUC\_Can\_00434] Definition of EcucFunctionNameDef CanLPduReceiveCall-**

**Description** This parameter defines the existence and the name of a callout function that is called

<span id="page-97-5"></span>5

98 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

no callout shall take place.

after a successful reception of a received CAN Rx L-PDU. If this parameter is omitted

**Pre-compile time** X All Variants

<span id="page-97-4"></span>**[ECUC\_Can\_00320] Definition of EcucIntegerParamDef CanIndex** d

<span id="page-97-3"></span>have the Id 0.

**Pre-compile time** X All Variants

<span id="page-97-1"></span>supported by CAN controller. **Tags:** atp.Status=draft

*Status:* DRAFT

**Parameter Name** CanGlobalTimeSupport

**Type** EcucBooleanParamDef

**Parent Container** [CanGeneral](#page-95-2)

**Scope / Dependency** scope: local

**Parameter Name** CanIndex **Parent Container** [CanGeneral](#page-95-2)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**outFunction** d

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [CanGeneral](#page-95-2)

**Multiplicity** 0..1

**Parameter Name** CanLPduReceiveCalloutFunction

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

d

c

4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-98-1"></span>**[ECUC\_Can\_00355] Definition of EcucFloatParamDef CanMainFunctionBusoff**

**Description** This parameter describes the period for cyclic call to Can\_MainFunction\_Busoff. Unit is

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-98-3"></span>**[ECUC\_Can\_00376] Definition of EcucFloatParamDef CanMainFunctionModePe-**

**Description** This parameter describes the period for cyclic call to Can\_MainFunction\_Mode. Unit is

<span id="page-98-2"></span>5

99 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

**Type** EcucFunctionNameDef

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Parent Container** [CanGeneral](#page-95-2)

**Type** EcucFloatParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Scope / Dependency**

c

**riod** d

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Parameter Name** CanMainFunctionBusoffPeriod

**Parameter Name** CanMainFunctionModePeriod

seconds.

**Parent Container** [CanGeneral](#page-95-2)

**Multiplicity** 1

<span id="page-98-0"></span>seconds.

**Value Configuration Class**

c

**Period** d

4

**Link time** –

**Post-build time** –

<span id="page-99-1"></span>**[ECUC\_Can\_00357] Definition of EcucFloatParamDef CanMainFunctionWakeup**

**Description** This parameter describes the period for cyclic call to Can\_MainFunction\_Wakeup. Unit

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Specifies if multiplexed transmission shall be supported.ON or OFF

**Link time** –

<span id="page-99-2"></span>5

100 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

**Value Configuration Class Pre-compile time** X All Variants

<span id="page-99-3"></span>**[ECUC\_Can\_00095] Definition of EcucBooleanParamDef CanMultiplexedTrans-**

**Pre-compile time** X All Variants

**Type** EcucFloatParamDef

**Parameter Name** CanMainFunctionWakeupPeriod

<span id="page-99-0"></span>is seconds.

**Parent Container** [CanGeneral](#page-95-2)

**Type** EcucFloatParamDef

**Parameter Name** CanMultiplexedTransmission

**Type** EcucBooleanParamDef

**Parent Container** [CanGeneral](#page-95-2)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Scope / Dependency**

**mission** d

c

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Scope / Dependency**

c

**Period** d

4

<span id="page-100-1"></span>**[ECUC\_Can\_00482] Definition of EcucBooleanParamDef CanSetBaudrateApi** d

**Description** The support of the Can\_SetBaudrate API is optional. If this parameter is set to true the

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-100-3"></span>**[ECUC\_Can\_00113] Definition of EcucFloatParamDef CanTimeoutDuration** d

**Description** Specifies the maximum time for blocking function until a timeout is detected. Unit is

**Link time** –

**Post-build time** –

101 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

**Pre-compile time** X All Variants

dependency: CAN Hardware Unit supports multiplexed transmission

<span id="page-100-0"></span>Can\_SetBaudrate API shall be supported. Otherwise the API is not supported.

**Post-build time** –

**Scope / Dependency** scope: ECU

**Parameter Name** CanSetBaudrateApi **Parent Container** [CanGeneral](#page-95-2)

**Type** EcucBooleanParamDef

**Multiplicity** 0..1

**Default value** false **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parameter Name** CanTimeoutDuration **Parent Container** [CanGeneral](#page-95-2)

**Type** EcucFloatParamDef **Range** [1E-6 .. 65.535]

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

<span id="page-100-2"></span>seconds.

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

<span id="page-101-1"></span>**[ECUC\_Can\_00106] Definition of EcucBooleanParamDef CanVersionInfoApi** d

**Link time** –

**Post-build time** –

<span id="page-101-3"></span>**[ECUC\_Can\_00491] Definition of EcucReferenceDef CanEcucPartitionRef** d

**Description** Maps the CAN driver to zero or multiple ECUC partitions to make the modules API

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-101-4"></span>**Post-build time** –

<span id="page-101-5"></span>**[ECUC\_Can\_00431] Definition of EcucReferenceDef CanOsCounterRef** d

**Link time** –

**Post-build time** –

5

102 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

**Description** This parameter contains a reference to the OsCounter, which is used by the CAN driver.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-101-2"></span>available in this partition.

<span id="page-101-0"></span>**Pre-compile time** X All Variants

**Parameter Name** CanVersionInfoApi **Parent Container** [CanGeneral](#page-95-2)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

c

c

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** CanEcucPartitionRef **Parent Container** [CanGeneral](#page-95-2)

**Type** Reference to EcucPartition

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Parameter Name** CanOsCounterRef **Parent Container** [CanGeneral](#page-95-2)

**Type** Reference to OsCounter

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Multiplicity Configuration Class**

**Value Configuration Class**

**Description** Switches the Can\_GetVersionInfo() API ON or OFF.

4

**Link time** –

**Post-build time** –

<span id="page-102-2"></span>**[ECUC\_Can\_00430] Definition of EcucReferenceDef CanSupportTTCANRef** d

**Description** The parameter refers to CanIfSupportTTCAN parameter in the CAN Interface Module

**Link time** –

**Post-build time** –

**[ECUC\_Can\_00354] Definition of EcucParamConfContainerDef CanController** d

<span id="page-102-3"></span>**Pre-compile time** X All Variants

**Description** This container contains the configuration parameters of the CAN controller(s).

**Link time** –

**Post-build time** –

5

103 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

**Parameter Name Multiplicity ECUC ID**

[CanBusoffProcessing](#page-103-0) 1 [\[ECUC\\_Can\\_00314\]](#page-103-1) [CanControllerActivation](#page-104-0) 1 [\[ECUC\\_Can\\_00315\]](#page-104-1) [CanControllerBaseAddress](#page-104-2) 1 [\[ECUC\\_Can\\_00382\]](#page-104-3) [CanControllerId](#page-104-4) 1 [\[ECUC\\_Can\\_00316\]](#page-104-5)

**Pre-compile time** X All Variants

The CanIfSupportTTCAN parameter defines whether TTCAN is supported.

**Value Configuration Class**

c

c

**Scope / Dependency** scope: local

**Parent Container** [CanGeneral](#page-95-2)

**Multiplicity** 1

**Value Configuration Class**

<span id="page-102-0"></span>**10.2.3 CanController**

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Container Name** CanController **Parent Container** [CanConfigSet](#page-127-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**Parameter Name** CanSupportTTCANRef

**Type** Reference to CanIfPrivateCfg

<span id="page-102-1"></span>configuration.

**Pre-compile time** X All Variants

4

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

[CanHwPnSupport](#page-105-0) 1 [\[ECUC\\_Can\\_00529\]](#page-105-1) [CanRxProcessing](#page-105-2) 1 [\[ECUC\\_Can\\_00317\]](#page-105-3) [CanTxProcessing](#page-106-0) 1 [\[ECUC\\_Can\\_00318\]](#page-106-1) [CanWakeupProcessing](#page-106-2) 1 [\[ECUC\\_Can\\_00319\]](#page-106-3) [CanWakeupSupport](#page-106-4) 1 [\[ECUC\\_Can\\_00330\]](#page-106-5) [CanControllerDefaultBaudrate](#page-107-0) 1 [\[ECUC\\_Can\\_00435\]](#page-107-1) [CanControllerEcucPartitionRef](#page-107-2) 0..1 [\[ECUC\\_Can\\_00492\]](#page-107-3) [CanCpuClockRef](#page-108-0) 1 [\[ECUC\\_Can\\_00313\]](#page-108-1) [CanWakeupSourceRef](#page-108-2) 0..1 [\[ECUC\\_Can\\_00359\]](#page-108-3)

[CanControllerBaudrateConfig](#page-109-1) 1..\* This container contains bit timing related configuration

[CanPartialNetwork](#page-116-0) 0..1 Container gives CAN Controller driver information about the

[CanTTController](#page-128-1) 0..1 CanTTController is specified in the SWS TTCAN and contains

[CanXLController](#page-142-1) 0..1 This container is specified in the SWS CAN XL Driver and

<span id="page-103-1"></span>**[ECUC\_Can\_00314] Definition of EcucEnumerationParamDef CanBusoffPro-**

**Description** Enables / disables API Can\_MainFunction\_BusOff() for handling busoff events in

**Link time** –

**Post-build time** –

104 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

POLLING Polling Mode of operation.

**Pre-compile time** X All Variants

<span id="page-103-0"></span>polling mode.

**Range** INTERRUPT Interrupt Mode of operation.

CAN controller(s)).

Can\_00430), and used.

parameters of the CAN controller(s).

configuration of Partial Networking functionality.

the configuration parameters of the TTCAN controller(s) (which are needed in addition to the configuration parameters of the

This container is only included and valid if TTCAN is supported by the controller, enabled (see CanSupportTTCANRef, ECUC\_

represents a CAN XL channel. If this container is present, the

CAN driver will provide the extended CanXL API.

**Included Parameters**

**Included Containers**

c

c

**cessing** d

**Parameter Name** CanBusoffProcessing **Parent Container** [CanController](#page-102-3)

**Type** EcucEnumerationParamDef

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

<span id="page-104-1"></span>**[ECUC\_Can\_00315] Definition of EcucBooleanParamDef CanControllerActiva-**

<span id="page-104-0"></span>**Pre-compile time** X All Variants

**Link time** –

<span id="page-104-2"></span>**Post-build time** –

<span id="page-104-3"></span>**[ECUC\_Can\_00382] Definition of EcucIntegerParamDef CanControllerBaseAd-**

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-104-5"></span>**[ECUC\_Can\_00316] Definition of EcucIntegerParamDef CanControllerId** d

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

5

105 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

**Value Configuration Class Pre-compile time** X All Variants

**Description** This parameter provides the controller ID which is unique in a given CAN Driver. The

<span id="page-104-4"></span>value for this parameter starts with 0 and continue without any gaps.

**tion** d

c

c

**dress** d

**Parameter Name** CanControllerActivation

**Type** EcucBooleanParamDef

**Parameter Name** CanControllerBaseAddress

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Description** Specifies the CAN controller base address.

**Description** Defines if a CAN controller is used in the configuration.

**Parent Container** [CanController](#page-102-3)

**Scope / Dependency** scope: local

**Parent Container** [CanController](#page-102-3)

**Scope / Dependency** scope: local

**Parameter Name** CanControllerId **Parent Container** [CanController](#page-102-3)

**Multiplicity** 1

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

4

**Post-build time** –

<span id="page-105-1"></span>**[ECUC\_Can\_00529] Definition of EcucBooleanParamDef CanHwPnSupport** d

**Description** Indicates whether the HW supports the selective wakeup function. TRUE = Selective

**Link time** –

**Post-build time** –

<span id="page-105-3"></span>**[ECUC\_Can\_00317] Definition of EcucEnumerationParamDef CanRxProcessing**

**Description** Enables / disables API Can\_MainFunction\_Read() for handling PDU reception events

INTERRUPT Interrupt Mode of operation. MIXED Mixed Mode of operation

POLLING Polling Mode of operation.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

106 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

<span id="page-105-2"></span>in polling mode.

dependency: CanWakeupSupport

functionality is not available in the CAN controller.

**Pre-compile time** X All Variants

<span id="page-105-0"></span>wakeup feature is supported by the CAN controller. FALSE = Selective wakeup

withAuto = true

**Scope / Dependency** scope: ECU

**Parameter Name** CanHwPnSupport **Parent Container** [CanController](#page-102-3)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** CanRxProcessing **Parent Container** [CanController](#page-102-3)

**Type** EcucEnumerationParamDef

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

c

c

d

**Range**

<span id="page-106-1"></span>**[ECUC\_Can\_00318] Definition of EcucEnumerationParamDef CanTxProcessing**

**Description** Enables / disables API Can\_MainFunction\_Write() for handling PDU transmission

**Link time** –

**Post-build time** –

<span id="page-106-3"></span>**[ECUC\_Can\_00319] Definition of EcucEnumerationParamDef CanWakeupPro-**

**Description** Enables / disables API Can\_MainFunction\_Wakeup() for handling wakeup events in

POLLING Polling Mode of operation.

**Pre-compile time** X All Variants

INTERRUPT Interrupt Mode of operation. MIXED Mixed Mode of operation

POLLING Polling Mode of operation.

**Pre-compile time** X All Variants

<span id="page-106-0"></span>events in polling mode.

d

**Range**

c

c

**cessing** d

**Parameter Name** CanTxProcessing **Parent Container** [CanController](#page-102-3)

**Type** EcucEnumerationParamDef

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** CanWakeupProcessing

**Type** EcucEnumerationParamDef

<span id="page-106-2"></span>polling mode.

**Range** INTERRUPT Interrupt Mode of operation.

**Link time** –

**Post-build time** –

<span id="page-106-5"></span>**[ECUC\_Can\_00330] Definition of EcucBooleanParamDef CanWakeupSupport** d

<span id="page-106-4"></span>5

107 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

**Parent Container** [CanController](#page-102-3)

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** CanWakeupSupport **Parent Container** [CanController](#page-102-3)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** –

**Description** CAN driver support for wakeup over CAN Bus.

**Value Configuration Class**

**Value Configuration Class**

4

<span id="page-107-1"></span>**[ECUC\_Can\_00435] Definition of EcucReferenceDef CanControllerDefaultBau-**

**Description** Reference to baudrate configuration container configured for the Can Controller.

**Link time** –

<span id="page-107-3"></span>**[ECUC\_Can\_00492] Definition of EcucReferenceDef CanControllerEcucPartition**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Description** Maps the CAN controller to zero or one ECUC partitions. The ECUC partition

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

108 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

<span id="page-107-0"></span>**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-107-2"></span>referenced is a subset of the ECUC partitions where the CAN driver is mapped to.

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

**Post-Build Variant Value** false

**Parameter Name** CanControllerDefaultBaudrate

**Parameter Name** CanControllerEcucPartitionRef

**Type** Reference to EcucPartition

**Type** Reference to [CanControllerBaudrateConfig](#page-109-1)

**Parent Container** [CanController](#page-102-3)

**Scope / Dependency** scope: local

**Parent Container** [CanController](#page-102-3)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**Value Configuration Class**

**Scope / Dependency**

c

c

c

**Ref** d

**drate** d

<span id="page-108-1"></span>**[ECUC\_Can\_00313] Definition of EcucReferenceDef CanCpuClockRef** d

**Description** Reference to the CPU clock configuration, which is set in the MCU driver configuration

**Link time** –

**Post-build time** –

<span id="page-108-3"></span>**[ECUC\_Can\_00359] Definition of EcucReferenceDef CanWakeupSourceRef** d

**Description** This parameter contains a reference to the Wakeup Source for this controller as defined in the ECU State Manager.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**[SWS\_Can\_CONSTR\_00509]** dThe ECUC partitions referenced by CanControllerEcucPartitionRef shall be a subset of the ECUC partitions referenced by CanEcucParti-

**[SWS\_Can\_CONSTR\_00510]** dCanController and CanTrcvChannel of one communi-

**[SWS\_Can\_CONSTR\_00511]** dIf CanEcucPartitionRef references one or more ECUC partitions, CanControllerEcucPartitionRef shall have a multiplicity of one and reference

109 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

**Type** Symbolic name reference to EcuMWakeupSource

cation channel shall all reference the same ECUC partition.c

<span id="page-108-2"></span>Implementation Type: reference to EcuM\_WakeupSourceType

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-108-0"></span>**Pre-compile time** X All Variants

**Parameter Name** CanCpuClockRef **Parent Container** [CanController](#page-102-3)

**Type** Reference to McuClockReferencePoint

**Multiplicity** 1

**Value Configuration Class**

c

c

tionRef.c

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** CanWakeupSourceRef

**Parent Container** [CanController](#page-102-3)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

one of these ECUC partitions as well.c

**Multiplicity Configuration Class**

**Value Configuration Class**

<span id="page-109-0"></span>**10.2.4 CanControllerBaudrateConfig**

**Parent Container** [CanController](#page-102-3)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

**Container Name** CanControllerBaudrateConfig

<span id="page-109-1"></span>controller(s).

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

**Description** Specifies the baudrate of the controller in kbps.

**Parameter Name** CanControllerBaudRate **Parent Container** [CanControllerBaudrateConfig](#page-109-1)

**Type** EcucFloatParamDef

**Range** [0 .. 2000]

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

[CanControllerBaudRate](#page-109-2) 1 [\[ECUC\\_Can\\_00005\]](#page-109-3) [CanControllerBaudRateConfigID](#page-110-0) 1 [\[ECUC\\_Can\\_00471\]](#page-110-1) [CanControllerPropSeg](#page-110-2) 1 [\[ECUC\\_Can\\_00073\]](#page-110-3) [CanControllerSeg1](#page-111-0) 1 [\[ECUC\\_Can\\_00074\]](#page-111-1) [CanControllerSeg2](#page-111-2) 1 [\[ECUC\\_Can\\_00075\]](#page-111-3) [CanControllerSyncJumpWidth](#page-111-4) 1 [\[ECUC\\_Can\\_00383\]](#page-111-5)

[CanControllerFdBaudrateConfig](#page-112-1) 0..1 This optional container contains bit timing related configuration

<span id="page-109-3"></span>**[ECUC\_Can\_00005] Definition of EcucFloatParamDef CanControllerBaudRate** d

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE **Link time** –

5

110 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

[CanXLBaudrateConfig](#page-147-0) 0..1 This container is specified in the SWS CAN XL Driver and

CAN FD frames.

**BaudrateConfig** d

**[ECUC\_Can\_00387] Definition of EcucParamConfContainerDef CanController**

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

parameters of the CAN controller(s) for payload and CRC of a CAN FD frame. If this container exists the controller supports

<span id="page-109-2"></span>contains bit timing related configuration parameters of the CAN controller(s) for payload and CRC of a CAN XL frame.

**Description** This container contains bit timing related configuration parameters of the CAN

**Link time** –

<span id="page-110-0"></span>4

<span id="page-110-1"></span>**[ECUC\_Can\_00471] Definition of EcucIntegerParamDef CanControllerBaudRate**

**Description** This ID is used by SetBaudrate API and uniquely identifies a specific baud rate configuration within a controller configuration.

**Link time** –

<span id="page-110-3"></span>**[ECUC\_Can\_00073] Definition of EcucIntegerParamDef CanControllerPropSeg** d

**Link time** –

111 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

<span id="page-110-2"></span>dependency: CanSetBaudrateApi

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** 0 **Post-Build Variant Value** true

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 384 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Parameter Name** CanControllerPropSeg **Parent Container** [CanControllerBaudrateConfig](#page-109-1)

**Type** EcucIntegerParamDef

**Description** Specifies propagation delay in time quantas.

**Parameter Name** CanControllerBaudRateConfigID **Parent Container** [CanControllerBaudrateConfig](#page-109-1)

**Type** EcucIntegerParamDef

c

c

c

**ConfigID** d

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-111-1"></span>**[ECUC\_Can\_00074] Definition of EcucIntegerParamDef CanControllerSeg1** d

**Link time** –

<span id="page-111-3"></span>**[ECUC\_Can\_00075] Definition of EcucIntegerParamDef CanControllerSeg2** d

**Link time** –

**Description** Specifies the synchronization jump width for the controller in time quantas.

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE **Link time** –

<span id="page-111-4"></span>5

112 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

<span id="page-111-5"></span>**[ECUC\_Can\_00383] Definition of EcucIntegerParamDef CanControllerSyncJump**

<span id="page-111-0"></span>**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-111-2"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Parameter Name** CanControllerSeg1

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

c

c

**Width** d

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** CanControllerSeg2

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Parent Container** [CanControllerBaudrateConfig](#page-109-1)

**Parameter Name** CanControllerSyncJumpWidth **Parent Container** [CanControllerBaudrateConfig](#page-109-1)

**Type** EcucIntegerParamDef

**Description** Specifies phase segment 2 in time quantas.

**Parent Container** [CanControllerBaudrateConfig](#page-109-1)

**Description** Specifies phase segment 1 in time quantas.

4

**[ECUC\_Can\_00473] Definition of EcucParamConfContainerDef CanControllerFd**

**Description** This optional container contains bit timing related configuration parameters of the CAN

<span id="page-112-3"></span>**[ECUC\_Can\_00481] Definition of EcucFloatParamDef CanControllerFdBaudRate**

**Description** Specifies the data segment baud rate of the controller in kbps.

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-112-2"></span>5

113 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

controller supports CAN FD frames.

[CanControllerFdBaudRate](#page-112-2) 1 [\[ECUC\\_Can\\_00481\]](#page-112-3) [CanControllerPropSeg](#page-113-0) 1 [\[ECUC\\_Can\\_00476\]](#page-113-1) [CanControllerSeg1](#page-113-2) 1 [\[ECUC\\_Can\\_00477\]](#page-113-3) [CanControllerSeg2](#page-113-4) 1 [\[ECUC\\_Can\\_00478\]](#page-113-5) [CanControllerSspOffset](#page-114-0) 0..1 [\[ECUC\\_Can\\_00494\]](#page-114-1) [CanControllerSyncJumpWidth](#page-115-1) 1 [\[ECUC\\_Can\\_00479\]](#page-115-2) [CanControllerTxBitRateSwitch](#page-115-3) 1 [\[ECUC\\_Can\\_00475\]](#page-115-4)

**Parameter Name Multiplicity ECUC ID**

<span id="page-112-1"></span>controller(s) for payload and CRC of a CAN FD frame. If this container exists the

**Scope / Dependency** scope: local

<span id="page-112-0"></span>**10.2.5 CanControllerFdBaudrateConfig**

**Container Name** CanControllerFdBaudrateConfig **Parent Container** [CanControllerBaudrateConfig](#page-109-1)

**Parameter Name** CanControllerFdBaudRate **Parent Container** [CanControllerFdBaudrateConfig](#page-112-1)

**Type** EcucFloatParamDef

**Range** [0 .. 16000]

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

c

**BaudrateConfig** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

d

**Post-build time** X VARIANT-POST-BUILD

4

<span id="page-113-1"></span>**[ECUC\_Can\_00476] Definition of EcucIntegerParamDef CanControllerPropSeg** d

<span id="page-113-0"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-113-2"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Link time** –

**Link time** –

<span id="page-113-3"></span>**[ECUC\_Can\_00477] Definition of EcucIntegerParamDef CanControllerSeg1** d

**Link time** –

<span id="page-113-5"></span>**[ECUC\_Can\_00478] Definition of EcucIntegerParamDef CanControllerSeg2** d

<span id="page-113-4"></span>5

114 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** CanControllerSeg1

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** CanControllerSeg2

**Parent Container** [CanControllerFdBaudrateConfig](#page-112-1)

**Description** Specifies phase segment 2 in time quantas.

**Parent Container** [CanControllerFdBaudrateConfig](#page-112-1)

**Description** Specifies phase segment 1 in time quantas.

**Parameter Name** CanControllerPropSeg

**Type** EcucIntegerParamDef

**Parent Container** [CanControllerFdBaudrateConfig](#page-112-1)

**Description** Specifies propagation delay in time quantas.

c

c

4

**Link time** –

<span id="page-114-1"></span>**[ECUC\_Can\_00494] Definition of EcucIntegerParamDef CanControllerSspOffset**

**Description** Specifies the Transmitter Delay Compensation Offset in minimum time quanta (see

= 750ns / 50ns = 15

(0..127) used as per [19].

**Link time** –

**Link time** –

115 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-114-0"></span>[17]). Transmitter Delay Compensation Offset is used to adjust the position of the Secondary Sample Point (SSP), relative to the beginning of the received bit. If this parameter is configured, the Transmitter Delay Compensation is done by measurement of the CAN controller. If not specified, Transmitter Delay Compensation is disabled. Note: MTQ == Minimum Time Quanta in seconds == 1/(frequency of the CAN controller clock) Secondary Sample Point Offset in seconds = CanControllerSspOffset \* MTQ Example: CAN controller clock frequency = 20MHz => MTQ = 1/20 \* 10ˆ(-6) s = 0,05 us = 50ns Baud rate = 1MBit/s => BitTime = 1/(1 \* 10ˆ6) s/Bit = 1 \* 10ˆ(-6) = 1us/Bit SSP = 75% => SSP in seconds = 0,75 \* 1us = 750 ns CanControllerSspOffset in MTQ

Note: Please consider the minimum range (0..63) stated in [17] and the range definition

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Multiplicity** 1

**Value Configuration Class**

c

d

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

c

**Range** 0 .. 255 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Type** EcucIntegerParamDef

**Parameter Name** CanControllerSspOffset

**Parent Container** [CanControllerFdBaudrateConfig](#page-112-1)

**Type** EcucIntegerParamDef

<span id="page-115-2"></span>**[ECUC\_Can\_00479] Definition of EcucIntegerParamDef CanControllerSyncJump**

<span id="page-115-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-115-3"></span>**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Description** Specifies the synchronization jump width for the controller in time quantas.

**Link time** –

<span id="page-115-4"></span>**[ECUC\_Can\_00475] Definition of EcucBooleanParamDef CanControllerTxBitRate**

**Description** Specifies if the bit rate switching shall be used for transmissions. If FALSE: CAN FD frames shall be sent without bit rate switching.

**Link time** –

**[ECUC\_Can\_00530] Definition of EcucParamConfContainerDef CanPartialNet-**

116 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

**Parameter Name** CanControllerSyncJumpWidth **Parent Container** [CanControllerFdBaudrateConfig](#page-112-1)

**Parameter Name** CanControllerTxBitRateSwitch **Parent Container** [CanControllerFdBaudrateConfig](#page-112-1)

**Type** EcucBooleanParamDef

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** true **Post-Build Variant Value** true

<span id="page-115-0"></span>**10.2.6 CanPartialNetwork**

**Scope / Dependency** scope: local

**Value Configuration Class**

**Width** d

c

c

**work** d

**Switch** d

**Container Name** CanPartialNetwork **Parent Container** [CanController](#page-102-3)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

c

**Description** Container gives CAN Controller driver information about the configuration of Partial

**Link time** –

**Post-build time** –

[CanPnFrameDataMaskSpec](#page-118-1) 0..8 Defines data payload mask to be used on the received payload

<span id="page-116-2"></span>**[ECUC\_Can\_00531] Definition of EcucBooleanParamDef CanPnEnabled** d

**Link time** –

117 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

**Description** Indicates whether the selective wake-up function is enabled or disabled in HW. TRUE =

wakeup feature is disabled in the controller hardware

in order to determine if the controller must be woken up by the

received Wake-up Frame (WUF).

<span id="page-116-1"></span>Selective wakeup feature is enabled in the controller hardware FALSE = Selective

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X All Variants

<span id="page-116-0"></span>Networking functionality.

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** CanPnEnabled **Parent Container** [CanPartialNetwork](#page-116-0)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

[CanPnEnabled](#page-116-1) 1 [\[ECUC\\_Can\\_00531\]](#page-116-2) [CanPnFrameCanId](#page-117-0) 1 [\[ECUC\\_Can\\_00532\]](#page-117-1) [CanPnFrameCanIdMask](#page-117-2) 1 [\[ECUC\\_Can\\_00533\]](#page-117-3) [CanPnFrameDlc](#page-117-4) 1 [\[ECUC\\_Can\\_00535\]](#page-117-5)

<span id="page-117-1"></span>**[ECUC\_Can\_00532] Definition of EcucIntegerParamDef CanPnFrameCanId** d

**Link time** –

<span id="page-117-3"></span>**[ECUC\_Can\_00533] Definition of EcucIntegerParamDef CanPnFrameCanIdMask**

**Description** ID Mask for the selective activation of the CAN controller. It is used to enableFrame

<span id="page-117-2"></span>Wake-up (WUF) on a group of IDs.

**Link time** –

<span id="page-117-5"></span>**[ECUC\_Can\_00535] Definition of EcucIntegerParamDef CanPnFrameDlc** d

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE **Link time** –

5

118 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

<span id="page-117-0"></span>**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-117-4"></span>**Post-build time** X VARIANT-POST-BUILD

**Parameter Name** CanPnFrameCanId **Parent Container** [CanPartialNetwork](#page-116-0)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** CanPnFrameDlc **Parent Container** [CanPartialNetwork](#page-116-0)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Range** 0 .. 8 **Default value** – **Post-Build Variant Value** true

**Description** Data Length of the Wake-up Frame (WUF).

**Value Configuration Class**

**Scope / Dependency** scope: local

**Parameter Name** CanPnFrameCanIdMask **Parent Container** [CanPartialNetwork](#page-116-0)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Value Configuration Class**

c

d

c

**Description** CAN ID of the Wake-up Frame (WUF).

4

**[ECUC\_Can\_00534] Definition of EcucParamConfContainerDef CanPnFrameData**

**Description** Defines data payload mask to be used on the received payload in order to determine if

<span id="page-118-3"></span>**[ECUC\_Can\_00536] Definition of EcucIntegerParamDef CanPnFrameDataMask** d

**Description** Defines the n byte (Byte0 = LSB) of the data payload mask to be used on the received

**Link time** –

5

119 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

<span id="page-118-2"></span>payload in order to determine if the controller must be woken up by the received

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Link time** –

**Post-build time** –

**Parameter Name Multiplicity ECUC ID**

Wake-up Frame (WUF).

[CanPnFrameDataMask](#page-118-2) 1 [\[ECUC\\_Can\\_00536\]](#page-118-3) [CanPnFrameDataMaskIndex](#page-119-1) 1 [\[ECUC\\_Can\\_00537\]](#page-119-2)

**Pre-compile time** X All Variants

<span id="page-118-1"></span>the controller must be woken up by the received Wake-up Frame (WUF).

**Scope / Dependency** scope: local

<span id="page-118-0"></span>**10.2.7 CanPnFrameDataMaskSpec**

**Container Name** CanPnFrameDataMaskSpec

**Parent Container** [CanPartialNetwork](#page-116-0)

**Parameter Name** CanPnFrameDataMask **Parent Container** [CanPnFrameDataMaskSpec](#page-118-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

**MaskSpec** d

**Post-build time** X VARIANT-POST-BUILD

<span id="page-119-1"></span>4

<span id="page-119-2"></span>**[ECUC\_Can\_00537] Definition of EcucIntegerParamDef CanPnFrameDataMask**

**Link time** –

**[ECUC\_Can\_00324] Definition of EcucParamConfContainerDef CanHardwareOb-**

**Description** This container contains the configuration (parameters) of CAN Hardware Objects.

**Link time** –

**Parameter Name Multiplicity ECUC ID**

[CanFdPaddingValue](#page-120-1) 0..1 [\[ECUC\\_Can\\_00485\]](#page-120-0) [CanHandleType](#page-121-0) 1 [\[ECUC\\_Can\\_00323\]](#page-121-1) [CanHardwareObjectUsesPolling](#page-121-2) 0..1 [\[ECUC\\_Can\\_00490\]](#page-121-3) [CanHwObjectCount](#page-121-4) 1 [\[ECUC\\_Can\\_00467\]](#page-121-5)

5

120 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-119-3"></span>**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 7 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

<span id="page-119-0"></span>**10.2.8 CanHardwareObject**

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**Container Name** CanHardwareObject **Parent Container** [CanConfigSet](#page-127-1)

**Parameter Name** CanPnFrameDataMaskIndex **Parent Container** [CanPnFrameDataMaskSpec](#page-118-1)

**Type** EcucIntegerParamDef

**Description** Holds the position n in frame of the mask-part

c

c

**ject** d

**Index** d

4

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

bytes.

value.

**Parameter Name** CanFdPaddingValue **Parent Container** [CanHardwareObject](#page-119-3)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

c

**Range** 0 .. 255 **Default value** 0 **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

[CanIdType](#page-122-0) 1 [\[ECUC\\_Can\\_00065\]](#page-122-1) [CanObjectId](#page-122-2) 1 [\[ECUC\\_Can\\_00326\]](#page-122-3) [CanObjectPayloadLength](#page-123-0) 0..1 [\[ECUC\\_Can\\_00495\]](#page-123-1) [CanObjectType](#page-123-2) 1 [\[ECUC\\_Can\\_00327\]](#page-123-3) [CanTriggerTransmitEnable](#page-124-0) 0..1 [\[ECUC\\_Can\\_00486\]](#page-124-1) [CanControllerRef](#page-124-2) 1 [\[ECUC\\_Can\\_00322\]](#page-124-3) [CanMainFunctionRWPeriodRef](#page-124-4) 0..1 [\[ECUC\\_Can\\_00438\]](#page-124-5)

[CanHwFilter](#page-125-1) 0..\* This container is only valid for HRHs and contains the

[CanTTHardwareObjectTrigger](#page-138-0) 0..\* CanTTHardwareObjectTrigger is specified in the SWS TTCAN

<span id="page-120-0"></span>**[ECUC\_Can\_00485] Definition of EcucIntegerParamDef CanFdPaddingValue** d

**Description** Specifies the value which is used to pad unspecified data in CAN FD frames > 8 bytes

**Link time** –

**Link time** –

121 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

configuration (parameters) of one hardware filter.

(parameters) of CAN Hardware Objects.

<span id="page-120-1"></span>for transmission. This is necessary due to the discrete possible values of the DLC if > 8

If the length of a PDU which was requested to be sent does not match the allowed DLC values, the remaining bytes up to the next possible value shall be padded with this

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

ECUC\_Can\_00430), and used.

and contains the configuration (parameters) of TTCAN triggers for Hardware Objects, which are additional to the configuration

This container is only included and valid if TTCAN is supported by the controller and, enabled (see CanSupportTTCANRef,

**Included Parameters**

**Included Containers**

<span id="page-121-1"></span>**[ECUC\_Can\_00323] Definition of EcucEnumerationParamDef CanHandleType** d

<span id="page-121-0"></span>BASIC For several L-PDUs are hadled by the hardware object

FULL For only one L-PDU (identifier) is handled by the hardware object

dependency: This configuration element is used as information for the CAN Interface only. The relevant CAN driver configuration is done with the filter mask and identifier.

<span id="page-121-4"></span>parameter defines the number of elements in the hardware FIFO or the number of shadow buffers, in case of a HTH it defines the number of hardware objects used for

multiplexed transmission or for a hardware FIFO used by a FullCAN HTH.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Description** Specifies the type (Full-CAN or Basic-CAN) of a hardware object.

**Link time** –

<span id="page-121-3"></span>**[ECUC\_Can\_00490] Definition of EcucBooleanParamDef CanHardwareObject**

**Scope / Dependency** dependency: This parameter shall exist if CanRxProcessing/CanTxProcessing is set to

<span id="page-121-5"></span>**[ECUC\_Can\_00467] Definition of EcucIntegerParamDef CanHwObjectCount** d

**Description** Number of hardware objects used to implement one HOH. In case of a HRH this

5

122 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

**Parameter Name** CanHandleType **Parent Container** [CanHardwareObject](#page-119-3)

**Type** EcucEnumerationParamDef

**Parameter Name** CanHardwareObjectUsesPolling

**Description** Enables polling of this hardware object.

<span id="page-121-2"></span>Mixed.

**Parent Container** [CanHardwareObject](#page-119-3)

**Type** EcucBooleanParamDef

**Parameter Name** CanHwObjectCount **Parent Container** [CanHardwareObject](#page-119-3)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Default value** false

**Multiplicity** 1

**Default value** 1 **Post-Build Variant Multiplicity** true

**Range** 1 .. 65535

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**UsesPolling** d

**Range**

c

4

**Link time** –

**Link time** –

<span id="page-122-1"></span>**[ECUC\_Can\_00065] Definition of EcucEnumerationParamDef CanIdType** d

ImplementationType: Can\_IdType

**Link time** –

<span id="page-122-3"></span>**[ECUC\_Can\_00326] Definition of EcucIntegerParamDef CanObjectId** d

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Value Configuration Class Pre-compile time** X All Variants

**Description** Holds the handle ID of HRH or HTH. The value of this parameter is unique in a given

The HRH and HTH Ids share a common ID range. Example: HRH0-0, HRH1-1, HTH0-2, HTH1-3

5

123 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

**Description** Specifies whether the IdValue is of type standard identifier, extended identifier or mixed

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

EXTENDED All the CANIDs are of type extended only (29 bit). MIXED The type of CANIDs can be both Standard or Extended.

STANDARD All the CANIDs are of type standard only (11bit).

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-122-2"></span>CAN Driver, and it should start with 0 and continue without any gaps.

**Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Parameter Name** CanIdType

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Parameter Name** CanObjectId **Parent Container** [CanHardwareObject](#page-119-3)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Range** 0 .. 65535

**Value Configuration Class**

**Parent Container** [CanHardwareObject](#page-119-3)

**Type** EcucEnumerationParamDef

<span id="page-122-0"></span>mode.

**Multiplicity Configuration Class**

**Value Configuration Class**

c

**Range**

4

<span id="page-123-1"></span>**[ECUC\_Can\_00495] Definition of EcucEnumerationParamDef CanObjectPayload**

**Description** Specifies the maximum L-PDU payload length in bytes the hardware object can store.

CAN\_OBJECT\_PL\_12 Payload length of 12 Bytes CAN\_OBJECT\_PL\_16 Payload length of 16 Bytes CAN\_OBJECT\_PL\_20 Payload length of 20 Bytes CAN\_OBJECT\_PL\_24 Payload length of 24 Bytes CAN\_OBJECT\_PL\_32 Payload length of 32 Bytes CAN\_OBJECT\_PL\_48 Payload length of 48 Bytes CAN\_OBJECT\_PL\_64 Payload length of 64 Bytes

CAN\_OBJECT\_PL\_8 Payload length of 8 Bytes

**Link time** –

<span id="page-123-3"></span>**[ECUC\_Can\_00327] Definition of EcucEnumerationParamDef CanObjectType** d

<span id="page-123-2"></span>TRANSMIT Transmit HOH

5

124 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

**Description** Specifies if the HardwareObject is used as Transmit or as Receive object

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE **Link time** –

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-123-0"></span>If the parameter is not provided, Can driver configuration generators have to assume the maximum length of the underlying CAN derivate, e.g. 8 bytes for CAN, 64 bytes for

**Link time** – **Post-build time** –

withAuto = true

CAN-FD.

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Parameter Name** CanObjectType

**Type** EcucEnumerationParamDef

**Multiplicity** 1

**Post-Build Variant Value** true

**Parent Container** [CanHardwareObject,](#page-119-3) [CanXLHardwareObject](#page-145-1)

**Range** RECEIVE Receive HOH

**Value Configuration Class**

**Parameter Name** CanObjectPayloadLength **Parent Container** [CanHardwareObject](#page-119-3)

**Type** EcucEnumerationParamDef

c

**Length** d

**Range**

4

<span id="page-124-1"></span>**[ECUC\_Can\_00486] Definition of EcucBooleanParamDef CanTriggerTransmitEn-**

**Description** This parameter defines if or if not Can supports the trigger-transmit API for this handle.

**Link time** –

**Post-build time** –

<span id="page-124-3"></span>**[ECUC\_Can\_00322] Definition of EcucReferenceDef CanControllerRef** d

**Link time** –

<span id="page-124-5"></span>**[ECUC\_Can\_00438] Definition of EcucReferenceDef CanMainFunctionRWPeriod**

**Description** Reference to CanMainFunctionPeriod. If configured, this hardware object will be polled.

<span id="page-124-4"></span>5

125 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

**Description** Reference to CAN Controller to which the HOH is associated to.

<span id="page-124-0"></span>**Pre-compile time** X All Variants

<span id="page-124-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

dependency: The referenced CanController has to contain a CanXLController.

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** false

**Scope / Dependency** scope: ECU

**Parameter Name** CanControllerRef

**Type** Reference to [CanController](#page-102-3)

**Parameter Name** CanMainFunctionRWPeriodRef

**Parent Container** [CanHardwareObject,](#page-119-3) [CanXLHardwareObject](#page-145-1)

**Type** Reference to [CanMainFunctionRWPeriods](#page-127-2)

**Multiplicity** 1

**Post-Build Variant Value** true

**Multiplicity** 0..1

**Scope / Dependency** scope: local

**Value Configuration Class**

**Parent Container** [CanHardwareObject,](#page-119-3) [CanXLHardwareObject](#page-145-1)

**Value Configuration Class**

**Parameter Name** CanTriggerTransmitEnable **Parent Container** [CanHardwareObject](#page-119-3)

**Type** EcucBooleanParamDef

c

c

c

**Ref** d

**able** d

**Post-build time** X VARIANT-POST-BUILD

4

**Link time** –

**Link time** –

maximum PduLength of all affected Pdus of the EcuCPduCollection.c

**[SWS\_Can\_CONSTR\_00512]** dIf the optional parameter CanObjectPayloadLength is configured, the length shall be set that every PDU received or sent via that HOH "fits" into it. Therefore, if set, CanObjectPayloadLength shall be equal or greater than the

**Note:** For A\_HOH that has CanObjectPayloadLength configured and any PDU it sends/receives, A\_PDU\_Of\_A\_HOH the condition Can/- CanConfigSet/A\_HOH/CanObjectPayloadLength >= EcuC/EcuCPduCollec-

**[ECUC\_Can\_00468] Definition of EcucParamConfContainerDef CanHwFilter** d

**Description** This container is only valid for HRHs and contains the configuration (parameters) of

126 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

<span id="page-125-1"></span>one hardware filter.

**Parameter Name Multiplicity ECUC ID**

[CanHwFilterCode](#page-126-1) 1 [\[ECUC\\_Can\\_00469\]](#page-126-2) [CanHwFilterMask](#page-126-3) 1 [\[ECUC\\_Can\\_00470\]](#page-126-4)

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

tion/A\_PDU\_Of\_A\_HOH/PduLength must hold.

**Multiplicity Configuration Class**

**Value Configuration Class**

<span id="page-125-0"></span>**10.2.9 CanHwFilter**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Container Name** CanHwFilter **Parent Container** [CanHardwareObject](#page-119-3)

<span id="page-126-2"></span>**[ECUC\_Can\_00469] Definition of EcucIntegerParamDef CanHwFilterCode** d

**Link time** –

<span id="page-126-4"></span>**[ECUC\_Can\_00470] Definition of EcucIntegerParamDef CanHwFilterMask** d

**Link time** –

optimization of the SW filters.

**Scope / Dependency** dependency: The filter mask settings must be known by the CanIf configuration for

**[ECUC\_Can\_00343] Definition of EcucParamConfContainerDef CanConfigSet** d

127 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

respective bit position.

shall be build

**Description** Describes a mask for hardware-based filtering of CAN identifiers. The CAN identifiers

**Description** Specifies (together with the filter mask) the identifiers range that passes the hardware

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-126-3"></span>of incoming messages are masked with the appropriate CanFilterMaskValue. Bits holding a 0 mean don't care, i.e. do not compare the message's identifier in the

The mask shall be build by filling with leading 0. In case of CanIdType EXTENDED or MIXED a 29 bit mask shall be build. In case of CanIdType STANDARD a 11 bit mask

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Parameter Name** CanHwFilterCode **Parent Container** [CanHwFilter](#page-125-1)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Parameter Name** CanHwFilterMask **Parent Container** [CanHwFilter](#page-125-1)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

<span id="page-126-0"></span>**10.2.10 CanConfigSet**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

**Scope / Dependency**

c

c

<span id="page-126-1"></span>filter.

**Container Name** CanConfigSet

<span id="page-127-0"></span>**10.2.11 CanMainFunctionRWPeriods**

**Parent Container** [CanGeneral](#page-95-2)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Container Name** CanMainFunctionRWPeriods

**Description** This container contains the configuration parameters and sub containers of the

[CanController](#page-102-3) 1..\* This container contains the configuration parameters of the CAN controller(s).

[CanHardwareObject](#page-119-3) 0..\* This container contains the configuration (parameters) of CAN

Objects.

**[ECUC\_Can\_00437] Definition of EcucParamConfContainerDef CanMainFunc-**

**Description** This container contains the parameter for configuring the period for cyclic call to Can\_

128 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

**Link time** –

**Post-build time** –

**Parameter Name Multiplicity ECUC ID**

[CanMainFunctionPeriod](#page-128-2) 1 [\[ECUC\\_Can\\_00484\]](#page-128-3)

**Pre-compile time** X All Variants

<span id="page-127-2"></span>MainFunction\_Read or Can\_MainFunction\_Write depending on the referring item.

[CanXLHardwareObject](#page-145-1) 0..\* This container is specified in the SWS CAN XL Driver and

Hardware Objects.

contains the configuration (parameters) of CAN XL Hardware

<span id="page-127-1"></span>AUTOSAR Can module.

**Container Name Multiplicity Scope / Dependency**

**Parent Container** [Can](#page-95-3)

**Configuration Parameters**

**No Included Parameters**

**Included Containers**

**tionRWPeriods** d

<span id="page-128-3"></span>**[ECUC\_Can\_00484] Definition of EcucFloatParamDef CanMainFunctionPeriod** d

**Description** This parameter describes the period for cyclic call to Can\_MainFunction\_Read or Can\_

**Pre-compile time** X All Variants

provided by the CAN Driver module.

**Link time** –

**Post-build time** –

**[ECUC\_Can\_00001] Definition of EcucParamConfContainerDef CanTTController**

configuration parameters of the CAN controller(s)).

5

129 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

<span id="page-128-1"></span>parameters of the TTCAN controller(s) (which are needed in addition to the

enabled (see CanSupportTTCANRef, ECUC\_Can\_00430), and used.

This container is only included and valid if TTCAN is supported by the controller,

**Description** CanTTController is specified in the SWS TTCAN and contains the configuration

**Parameter Name Multiplicity ECUC ID**

[CanTTControllerApplWatchdogLimit](#page-129-0) 1 [\[ECUC\\_Can\\_00139\]](#page-129-1) [CanTTControllerCycleCountMax](#page-129-2) 1 [\[ECUC\\_Can\\_00138\]](#page-129-3) [CanTTControllerExpectedTxTrigger](#page-130-0) 1 [\[ECUC\\_Can\\_00136\]](#page-130-1) [CanTTControllerExternalClockSynchronisation](#page-130-2) 1 [\[ECUC\\_Can\\_00135\]](#page-130-3) [CanTTControllerGlobalTimeFiltering](#page-131-0) 1 [\[ECUC\\_Can\\_00134\]](#page-131-1) [CanTTControllerInitialRefOffset](#page-131-2) 1 [\[ECUC\\_Can\\_00128\]](#page-131-3) [CanTTControllerInterruptEnable](#page-132-0) 1 [\[ECUC\\_Can\\_00140\]](#page-132-1) [CanTTControllerLevel2](#page-132-2) 1 [\[ECUC\\_Can\\_00131\]](#page-132-3) [CanTTControllerNTUConfig](#page-133-0) 1 [\[ECUC\\_Can\\_00141\]](#page-133-1)

<span id="page-128-2"></span>MainFunction\_Write depending on the referring item. Unit is seconds. Different poll-cycles will be configurable if more than one CanMainFunctionPeriod is configured. In this case multiple Can\_MainFunction\_Read() or Can\_MainFunction\_Write() will be

**Parameter Name** CanMainFunctionPeriod **Parent Container** [CanMainFunctionRWPeriods](#page-127-2)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Value Configuration Class**

c

d

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Container Name** CanTTController **Parent Container** [CanController](#page-102-3)

<span id="page-128-0"></span>**10.2.12 CanTTController**

**Configuration Parameters**

**Included Parameters**

4

<span id="page-129-1"></span>**[ECUC\_Can\_00139] Definition of EcucIntegerParamDef CanTTControllerAppl**

**Description** Defines the maximum time period (unit is 256 times NTU) after which the application

**Link time** –

<span id="page-129-3"></span>**[ECUC\_Can\_00138] Definition of EcucIntegerParamDef CanTTControllerCycle**

**Description** Defines the value for cycle\_count\_max. Allowed values: 0x00: 1 basic cycle 0x01: 2

<span id="page-129-2"></span>5

130 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

basic cycles 0x3F: 64 basic cycles

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

basic cycles 0x03: 4 basic cycles 0x07: 8 basic cycles 0x0F: 16 basic cycles 0x1F: 32

<span id="page-129-0"></span>has to serve the watchdog.

**Parameter Name Multiplicity ECUC ID**

**Parameter Name** CanTTControllerApplWatchdogLimit

**Parent Container** [CanTTController](#page-128-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Parent Container** [CanTTController](#page-128-1)

**Multiplicity** 1

**Parameter Name** CanTTControllerCycleCountMax

[CanTTControllerOperationMode](#page-133-2) 1 [\[ECUC\\_Can\\_00127\]](#page-133-3) [CanTTControllerSyncDeviation](#page-134-0) 1 [\[ECUC\\_Can\\_00132\]](#page-134-1) [CanTTControllerTimeMaster](#page-134-2) 1 [\[ECUC\\_Can\\_00129\]](#page-134-3) [CanTTControllerTimeMasterPriority](#page-134-4) 1 [\[ECUC\\_Can\\_00130\]](#page-134-5) [CanTTControllerTURRestore](#page-135-0) 1 [\[ECUC\\_Can\\_00133\]](#page-135-1) [CanTTControllerTxEnableWindowLength](#page-135-2) 1 [\[ECUC\\_Can\\_00137\]](#page-135-3) [CanTTControllerWatchTriggerGapTimeMark](#page-136-0) 1 [\[ECUC\\_Can\\_00158\]](#page-136-1) [CanTTControllerWatchTriggerTimeMark](#page-136-2) 1 [\[ECUC\\_Can\\_00157\]](#page-136-3) [CanTTIRQProcessing](#page-137-1) 1 [\[ECUC\\_Can\\_00142\]](#page-137-2) [CanTTControllerEcucPartitionRef](#page-137-3) 0..1 [\[ECUC\\_Can\\_00493\]](#page-137-4)

**Included Parameters**

**No Included Containers**

**WatchdogLimit** d

c

c

**CountMax** d

4

<span id="page-130-1"></span>**[ECUC\_Can\_00136] Definition of EcucIntegerParamDef CanTTControllerEx-**

**Link time** –

**Link time** –

**Description** Enables/disables the external clock synchronization. TRUE: External clock

**Link time** –

5

131 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

<span id="page-130-3"></span>**[ECUC\_Can\_00135] Definition of EcucBooleanParamDef CanTTControllerExter-**

**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-130-0"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-130-2"></span>synchronization enabled. FALSE: External clock synchronization disabled.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

This parameter shall only be configurable if parameter CanTTControllerLevel2 equals

**Type** EcucIntegerParamDef

**Range** 0 .. 63 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Parent Container** [CanTTController](#page-128-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [CanTTController](#page-128-1)

**Type** EcucBooleanParamDef

**nalClockSynchronisation** d

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

**Parameter Name** CanTTControllerExpectedTxTrigger

**Parameter Name** CanTTControllerExternalClockSynchronisation

TRUE.

**Description** Number of expected\_tx\_trigger.

**Value Configuration Class**

**pectedTxTrigger** d

**Value Configuration Class**

c

4

<span id="page-131-1"></span>**[ECUC\_Can\_00134] Definition of EcucBooleanParamDef CanTTControllerGlobal**

**Description** Enables/disables the global time filtering. TRUE: Global time filtering enabled. FALSE:

This parameter shall only be configurable if parameter CanTTControllerLevel2 equals

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-131-2"></span>dependency: CanTTControllerLevel2 (ECUC\_Can\_00131)

<span id="page-131-3"></span>**[ECUC\_Can\_00128] Definition of EcucIntegerParamDef CanTTControllerInitial**

**Link time** –

132 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

<span id="page-131-0"></span>Global time filtering disabled.

**Link time** –

dependency: CanTTControllerLevel2 (ECUC\_Can\_00131)

**Scope / Dependency** scope: ECU

**Parent Container** [CanTTController](#page-128-1)

**Type** EcucBooleanParamDef

**Parameter Name** CanTTControllerInitialRefOffset

**Description** Defines the initial value for ref trigger offset.

**Parent Container** [CanTTController](#page-128-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 127 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**Parameter Name** CanTTControllerGlobalTimeFiltering

TRUE.

c

c

c

**RefOffset** d

**TimeFiltering** d

<span id="page-132-1"></span>**[ECUC\_Can\_00140] Definition of EcucIntegerParamDef CanTTControllerInter-**

**Description** Enables/disables the respective interrupts. Bit Position set to 1: Enable respective

**Link time** –

Master State Change.

<span id="page-132-0"></span>interrupt. Bit Position set to 0: Disable respective interrupt.

Bit Position / Interrupt Source: 10: Application Watchdog. 9: Watch Trigger reached. 8: Initialization Watch Trigger reached. 7: Change of Error Level. 6: Tx Overflow. 5: Tx Underflow. 4: Global Time Error. 3: Gap. 2: Start of Cycle. 1: Time Discontinuity. 0:

Bit position "1: Time Discontinuity" and "4: Global Time Error" shall only be

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-132-2"></span>If this parameter is set to FALSE then all parameters with dependency to Can

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

dependency: CanTTControllerLevel2 (ECUC\_Can\_00131)

<span id="page-132-3"></span>**[ECUC\_Can\_00131] Definition of EcucBooleanParamDef CanTTControllerLevel2**

**Description** Defines whether Level 2 or Level 1 is used. TRUE: Level 2. FALSE: Level 1.

**Link time** –

133 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

TTControllerLevel2 need not be configured.

configurable if parameter CanTTControllerLevel2 equals TRUE.

**ruptEnable** d

**Parameter Name** CanTTControllerInterruptEnable

**Parent Container** [CanTTController](#page-128-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

c

d

c

**Range** 0 .. 1023 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** CanTTControllerLevel2 **Parent Container** [CanTTController](#page-128-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

<span id="page-133-2"></span>Event-synchronized time triggered operation

CAN\_TT\_EVENT\_TRIGGERED Event triggered operation (normal can operation

CAN\_TT\_TIME\_TRIGGERED Time triggered operation

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

without time schedule)

<span id="page-133-1"></span>**[ECUC\_Can\_00141] Definition of EcucFloatParamDef CanTTControllerNTUCon-**

**Description** Defines the config value for NTU (network time unit). Value given in microseconds. The

**Link time** –

configurable if parameter CanTTControllerLevel2 equals TRUE.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

dependency: CanTTControllerLevel2 (ECUC\_Can\_00131)

<span id="page-133-3"></span>**[ECUC\_Can\_00127] Definition of EcucEnumerationParamDef CanTTController**

CAN\_TT\_EVENT\_SYNC\_TIME\_

**Link time** –

134 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

TRIGGERED

<span id="page-133-0"></span>value configured shall be greater than 0. Together with the local oscillator period, the TUR (time unit ratio) can be derived from the NTU. This parameter shall only be

**Parameter Name** CanTTControllerNTUConfig

**Parent Container** [CanTTController](#page-128-1)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Value Configuration Class**

**OperationMode** d

**Range** [0 .. 100] **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Parameter Name** CanTTControllerOperationMode

**Description** Defines the operation mode.

**Type** EcucEnumerationParamDef

**Parent Container** [CanTTController](#page-128-1)

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**fig** d

c

**Range**

<span id="page-134-1"></span>**[ECUC\_Can\_00132] Definition of EcucFloatParamDef CanTTControllerSyncDevi-**

**Description** Defines the maximum synchronization deviation: Given as a percentage value of the

**Link time** –

<span id="page-134-3"></span>**[ECUC\_Can\_00129] Definition of EcucBooleanParamDef CanTTControllerTime**

**Description** Defines whether the controller acts as a potential time master. TRUE: Potential time

**Link time** –

<span id="page-134-5"></span>**[ECUC\_Can\_00130] Definition of EcucIntegerParamDef CanTTControllerTime**

<span id="page-134-4"></span>5

135 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

<span id="page-134-2"></span>master. FALSE: Time slave.

<= 2ˆ(CanTTSyncDeviation + 5)

<span id="page-134-0"></span>NTU (network time unit). The value configured shall be greater than 0. This parameter shall only be configurable if parameter CanTTControllerLevel2 equals TRUE.

dependency: CanTTControllerLevel2 (ECUC\_Can\_00131) Synchronisation Deviation

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Parameter Name** CanTTControllerSyncDeviation

**Parent Container** [CanTTController](#page-128-1)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** [0 .. 100] **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** CanTTControllerTimeMaster

**Parent Container** [CanTTController](#page-128-1)

**Type** EcucBooleanParamDef

**Parameter Name** CanTTControllerTimeMasterPriority

**Description** Defines the time master priority.

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Parent Container** [CanTTController](#page-128-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**MasterPriority** d

**ation** d

c

c

**Master** d

4

<span id="page-135-1"></span>**[ECUC\_Can\_00133] Definition of EcucBooleanParamDef CanTTControllerTUR-**

**Description** Enables/disables the TUR restore. Note that the value configured for TUR can be

**Link time** –

restore enabled. FALSE: TUR restore disabled.

**Link time** –

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-135-0"></span>derived from the value configured for NTU and the local oscillator preriod. TRUE: TUR

This parameter shall only be configurable if parameter CanTTControllerLevel2 equals

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-135-2"></span>TTControllerTxEnableWindowlength" is used such that: Length of enable window =

dependency: CanTTControllerLevel2 (ECUC\_Can\_00131)

<span id="page-135-3"></span>**[ECUC\_Can\_00137] Definition of EcucIntegerParamDef CanTTControllerTxEn-**

**Description** Length of the tx enable window given in CAN bit times. Definition parameter "Can

CanTTControllerTxEnableWindowLength + 1

5

136 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE **Link time** –

**Range** 0 .. 7 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Parameter Name** CanTTControllerTURRestore

TRUE.

**Parameter Name** CanTTControllerTxEnableWindowLength

**Parent Container** [CanTTController](#page-128-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [CanTTController](#page-128-1)

**Type** EcucIntegerParamDef

**Value Configuration Class**

**ableWindowLength** d

**Multiplicity** 1

**Range** 1 .. 16 **Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

c

c

**Restore** d

<span id="page-136-0"></span>4

<span id="page-136-1"></span>**[ECUC\_Can\_00158] Definition of EcucIntegerParamDef CanTTControllerWatch**

**Link time** –

**Link time** –

137 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

<span id="page-136-3"></span>**[ECUC\_Can\_00157] Definition of EcucIntegerParamDef CanTTControllerWatch**

**Scope / Dependency** scope: ECU

**Parent Container** [CanTTController](#page-128-1)

**Type** EcucIntegerParamDef

**Parameter Name** CanTTControllerWatchTriggerGapTimeMark

**Description** watch trigger time mark after a gap

**Parameter Name** CanTTControllerWatchTriggerTimeMark

**TriggerGapTimeMark** d

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

**TriggerTimeMark** d

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Parent Container** [CanTTController](#page-128-1) **Description** watch trigger time mark

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

c

c

c

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-136-2"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-137-2"></span>**[ECUC\_Can\_00142] Definition of EcucEnumerationParamDef CanTTIRQProcess-**

**Description** Enables / disables API Can\_MainFunction\_BusOff() for handling busoff events in

**Link time** –

<span id="page-137-4"></span>**[ECUC\_Can\_00493] Definition of EcucReferenceDef CanTTControllerEcucParti-**

**Description** Maps the Time triggered CAN controller to zero or one ECUC partitions. The ECUC

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**[ECUC\_Can\_00002] Definition of EcucParamConfContainerDef CanTTHardware**

138 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

POLLING Polling Mode of operation.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-137-3"></span>partition referenced is a subset of the ECUC partitions where the CAN driver is

<span id="page-137-1"></span>polling mode.

**Range** INTERRUPT Interrupt Mode of operation.

**ing** d

c

c

**tionRef** d

**Parameter Name** CanTTIRQProcessing **Parent Container** [CanTTController](#page-128-1)

**Type** EcucEnumerationParamDef

**Parameter Name** CanTTControllerEcucPartitionRef

**Type** Reference to EcucPartition

mapped to.

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Parent Container** [CanTTController](#page-128-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

<span id="page-137-0"></span>**10.2.13 CanTTHardwareObjectTrigger**

**Multiplicity Configuration Class**

**Value Configuration Class**

**ObjectTrigger** d

**Value Configuration Class**

**Container Name** CanTTHardwareObjectTrigger

**Parameter Name** CanTTHardwareObjectBaseCycle **Parent Container** [CanTTHardwareObjectTrigger](#page-138-0)

**Type** EcucIntegerParamDef

<span id="page-138-1"></span>cycle\_count\_max.

**Description** CanTTHardwareObjectTrigger is specified in the SWS TTCAN and contains the

**Parameter Name Multiplicity ECUC ID**

[CanTTHardwareObjectBaseCycle](#page-138-1) 1 [\[ECUC\\_Can\\_00147\]](#page-138-2) [CanTTHardwareObjectCycleRepetition](#page-139-0) 1 [\[ECUC\\_Can\\_00148\]](#page-139-1) [CanTTHardwareObjectTimeMark](#page-139-2) 1 [\[ECUC\\_Can\\_00146\]](#page-139-3) [CanTTHardwareObjectTriggerId](#page-139-4) 1 [\[ECUC\\_Can\\_00155\]](#page-139-5) [CanTTHardwareObjectTriggerType](#page-140-0) 1 [\[ECUC\\_Can\\_00145\]](#page-140-1)

<span id="page-138-2"></span>**[ECUC\_Can\_00147] Definition of EcucIntegerParamDef CanTTHardwareObject**

**Description** Defines the cycle\_offset. CanTTHardwareObjectBaseCycle must be not greater than

**Link time** –

139 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-138-0"></span>configuration (parameters) of TTCAN triggers for Hardware Objects, which are additional to the configuration (parameters) of CAN Hardware Objects.

enabled (see CanSupportTTCANRef, ECUC\_Can\_00430), and used.

This container is only included and valid if TTCAN is supported by the controller and,

**Parent Container** [CanHardwareObject](#page-119-3)

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 63 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**BaseCycle** d

c

<span id="page-139-1"></span>**[ECUC\_Can\_00148] Definition of EcucIntegerParamDef CanTTHardwareObject**

offset but not greater than cycle\_count\_max + 1.

**Link time** –

<span id="page-139-3"></span>**[ECUC\_Can\_00146] Definition of EcucIntegerParamDef CanTTHardwareObject**

**Description** Defines the point in time, when the trigger will be activated. Value is given in cycle time.

**Link time** –

<span id="page-139-5"></span>**[ECUC\_Can\_00155] Definition of EcucIntegerParamDef CanTTHardwareObject**

**Description** Sequential number which allows separation of different TTCAN triggers configured for

<span id="page-139-4"></span>5

140 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

one and the same hardware object.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

<span id="page-139-0"></span>CanTTHardwareObjectCycleRepetition shall be a power of two (2), greater than cycle\_

**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-139-2"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Parameter Name** CanTTHardwareObjectCycleRepetition

**Parent Container** [CanTTHardwareObjectTrigger](#page-138-0) **Description** Defines the repeat\_factor.

**Type** EcucIntegerParamDef

**CycleRepetition** d

**Multiplicity** 1

**Value Configuration Class**

c

c

**TriggerId** d

**TimeMark** d

**Range** 1 .. 64 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Parameter Name** CanTTHardwareObjectTimeMark **Parent Container** [CanTTHardwareObjectTrigger](#page-138-0)

**Parameter Name** CanTTHardwareObjectTriggerId **Parent Container** [CanTTHardwareObjectTrigger](#page-138-0)

**Type** EcucIntegerParamDef

4

<span id="page-140-1"></span>**[ECUC\_Can\_00145] Definition of EcucEnumerationParamDef CanTTHardware**

**Description** Defines the type of the trigger associated with the hardware object. This parameter

<span id="page-140-0"></span>depends on plain CAN parameter CAN\_OBJECT\_TYPE. If CAN\_OBJECT\_TYPE equals RECEIVE than this parameter is fixed to CAN\_TT\_RX\_TRIGGER. If CAN\_ OBJECT\_TYPE equals TRANSMIT than one of the following literals is configurable: CAN\_TT\_TX\_REF\_TRIGGER, CAN\_TT\_TX\_REF\_TRIGGER\_GAP, CAN\_TT\_TX\_ TRIGGER\_MERGED, CAN\_TT\_TX\_TRIGGER\_SINGLE, CAN\_TT\_TX\_TRIGGER\_

CAN\_TT\_RX\_TRIGGER Trigger for verifying the successful reception of messages. CAN\_TT\_TX\_REF\_TRIGGER Trigger for transmitting the reference message.

Trigger for transmitting the reference message in

Note, that messages in an exclusive window are transmitted continuously, i.e. regardless whether the same message has been transmitted before, the message, which is currently available, will be transmitted every time the tx trigger occurs.

Trigger for transmitting a message inside a merged arbitration window (the last tx trigger in a merged arbitration window is of type CAN\_TT\_

Note, that messages in an arbitration window are transmitted only, if new data is available. When the transmission was not successful, it will be repeated at the next tx trigger for this message. When the transmission was successful, this message will not be transmitted again at the next tx triggers until a new message for this tx trigger

case no event occurs after a gap.

exclusive time window.

TX\_TRIGGER\_SINGLE).

is provided.

Trigger for transmitting a message in an

**Link time** –

**Post-build time** –

withAuto = true

EXCLUSIVE.

GAP

EXCLUSIVE

MERGED

CAN\_TT\_TX\_REF\_TRIGGER\_

CAN\_TT\_TX\_TRIGGER\_

CAN\_TT\_TX\_TRIGGER\_

5

141 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

**Parameter Name** CanTTHardwareObjectTriggerType **Parent Container** [CanTTHardwareObjectTrigger](#page-138-0)

**Type** EcucEnumerationParamDef

**Pre-compile time** X All Variants

**Range** 0 .. 63 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**ObjectTriggerType** d

**Multiplicity** 1

c

**Range**

(non-merged) arbitration window (or the last tx trigger in a merged arbitration window).

Note, that messages in an arbitration window are transmitted only, if new data is available. When the transmission was not successful, it will be repeated at the next tx trigger for this message. When the transmission was successful, this message will not be transmitted again at the next tx triggers until a new message for this tx trigger

4

**Link time** –

dependency: CAN\_OBJECT\_TYPE

**[ECUC\_Can\_00524] Definition of EcucParamConfContainerDef CanXLGeneral** d

**Description** This container is specified in the SWS CAN XL Driver and contains global parameters

142 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

<span id="page-141-1"></span>of the CAN XL Driver.

**Parameter Name Multiplicity ECUC ID**

[CanXLEthGlobalTimeSupport](#page-142-2) 1 [\[ECUC\\_Can\\_00525\]](#page-142-3)

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Container Name** CanXLGeneral **Parent Container** [CanGeneral](#page-95-2)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Value Configuration Class**

<span id="page-141-0"></span>**10.2.14 CanXLGeneral**

c

CAN\_TT\_TX\_TRIGGER\_SINGLE Trigger for transmitting a message in a single

is provided.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-142-3"></span>**[ECUC\_Can\_00525] Definition of EcucBooleanParamDef CanXLEthGlobalTime**

**Description** Enables/Disables the Global Time APIs for the Ethernet Interface used when hardware timestamping is supported by CAN controller.

**Link time** –

**Post-build time** –

**[ECUC\_Can\_00499] Definition of EcucParamConfContainerDef CanXLController**

**Pre-compile time** X All Variants

<span id="page-142-1"></span>channel. If this container is present, the CAN driver will provide the extended CanXL

**Description** This container is specified in the SWS CAN XL Driver and represents a CAN XL

**Link time** –

**Post-build time** –

**Parameter Name Multiplicity ECUC ID**

[CanXLEthEgressFifo](#page-152-0) 0..\* Represents a Fifo at the egress side. [CanXLEthIngressFifo](#page-153-1) 0..\* Represents a Fifo at the ingress side.

143 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

**Container Name Multiplicity Scope / Dependency**

[CanXLCtrlEthDefaultPriority](#page-143-0) 0..1 [\[ECUC\\_Can\\_00500\]](#page-143-1) [CanXLEthDefaultQueue](#page-143-2) 0..1 [\[ECUC\\_Can\\_00501\]](#page-143-3) [CanXLEthPhysAddress](#page-144-0) 0..1 [\[ECUC\\_Can\\_00506\]](#page-144-1) [CanXLEthEcucPartitionRef](#page-144-2) 0..1 [\[ECUC\\_Can\\_00511\]](#page-144-3)

<span id="page-142-2"></span>**Pre-compile time** X All Variants

**Support** d

c

d

**Parameter Name** CanXLEthGlobalTimeSupport

**Type** EcucBooleanParamDef

**Parent Container** [CanXLGeneral](#page-141-1)

**Scope / Dependency** scope: local

**Container Name** CanXLController **Parent Container** [CanController](#page-102-3)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

API.

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

<span id="page-142-0"></span>**10.2.15 CanXLController**

**Value Configuration Class**

<span id="page-143-1"></span>**[ECUC\_Can\_00500] Definition of EcucIntegerParamDef CanXLCtrlEthDefaultPri-**

**Description** Defines the default CAN XL Priority ID to be used for outgoing tunneled Ethernet

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-143-3"></span>**[ECUC\_Can\_00501] Definition of EcucIntegerParamDef CanXLEthDefaultQueue**

**Description** Defines the default CAN XL Queue to be used for outgoing tunneled Ethernet frames.

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Link time** –

**Post-build time** –

**Link time** –

144 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-143-2"></span>**Post-build time** X VARIANT-POST-BUILD

**ority** d

**Parameter Name** CanXLCtrlEthDefaultPriority

<span id="page-143-0"></span>frames.

**Parent Container** [CanXLController](#page-142-1)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

c

d

c

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** CanXLEthDefaultQueue **Parent Container** [CanXLController](#page-142-1)

**Type** EcucIntegerParamDef

<span id="page-144-1"></span>**[ECUC\_Can\_00506] Definition of EcucStringParamDef CanXLEthPhysAddress** d

**Description** Specifies the unique 48-bit physical address (MAC address) of the controller in network

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-144-3"></span>**[ECUC\_Can\_00511] Definition of EcucReferenceDef CanXLEthEcucPartitionRef**

**Description** Maps the Ethernet Interface access to the CAN XL controller to zero or one ECUC

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

145 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Parameter Name** CanXLEthPhysAddress **Parent Container** [CanXLController](#page-142-1)

**Type** EcucStringParamDef

**Regular Expression** ([0-9a-fA-F]\{2}:)\{5}[0-9a-fA-F]\{2}

**Multiplicity** 0..1

**Default value** – **Length** 17-17

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** CanXLEthEcucPartitionRef

**Type** Reference to EcucPartition

<span id="page-144-2"></span>partitions.

**Parent Container** [CanXLController](#page-142-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity Configuration Class**

**Value Configuration Class**

c

d

c

<span id="page-144-0"></span>byte order.

<span id="page-145-0"></span>**10.2.16 CanXLHardwareObject**

**Container Name** CanXLHardwareObject

**Parent Container** [CanConfigSet](#page-127-1)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

tainer [CanHardwareObject.](#page-119-3)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Range** 0 .. 65535

**Parameter Name** CanXLObjectId **Parent Container** [CanXLHardwareObject](#page-145-1)

c

**Object** d

**[ECUC\_Can\_00526] Definition of EcucParamConfContainerDef CanXLHardware**

**Description** This container is specified in the SWS CAN XL Driver and contains the configuration (parameters) of CAN XL Hardware Objects.

[CanXLHwFilter](#page-146-4) 0..\* This container is only valid for CAN XL HRHs and contains the

<span id="page-145-2"></span>For parameter table [\[ECUC\\_Can\\_00327\]](#page-123-3) [CanObjectType,](#page-123-2) see definition below con-

<span id="page-145-4"></span>**[ECUC\_Can\_00527] Definition of EcucIntegerParamDef CanXLObjectId** d

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

<span id="page-145-3"></span>**Link time** –

5

146 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

**Value Configuration Class Pre-compile time** X All Variants

**Link time** –

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

**Description** Holds the handle ID of CAN XL HRH or HTH.

[CanObjectType](#page-145-2) 1 [\[ECUC\\_Can\\_00327\]](#page-123-3) [CanXLObjectId](#page-145-3) 1 [\[ECUC\\_Can\\_00527\]](#page-145-4) [CanControllerRef](#page-146-2) 1 [\[ECUC\\_Can\\_00322\]](#page-124-3) [CanMainFunctionRWPeriodRef](#page-146-3) 0..1 [\[ECUC\\_Can\\_00438\]](#page-124-5)

<span id="page-145-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

configuration (parameters) of one hardware filter.

This container is intentionally left empty, because the parameters are very hardware specific and shall be filled in by the VSMD.

4

<span id="page-146-2"></span>For parameter table [\[ECUC\\_Can\\_00322\]](#page-124-3) [CanControllerRef,](#page-124-2) see definition below con-

<span id="page-146-3"></span>For parameter table [\[ECUC\\_Can\\_00438\]](#page-124-5) [CanMainFunctionRWPeriodRef,](#page-124-4) see defini-

**[ECUC\_Can\_00528] Definition of EcucParamConfContainerDef CanXLHwFilter** d

<span id="page-146-4"></span>This container is intentionally left empty, because the parameters are very hardware

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Description** This container is only valid for CAN XL HRHs and contains the configuration (parameters) of one hardware filter.

specific and shall be filled in by the VSMD.

**Link time** –

**[ECUC\_Can\_00512] Definition of EcucParamConfContainerDef CanXLBaudrate**

147 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

**Post-build time** –

**Scope / Dependency** scope: local

tion below container [CanHardwareObject.](#page-119-3)

**Container Name** CanXLHwFilter **Parent Container** [CanXLHardwareObject](#page-145-1)

**Post-Build Variant Multiplicity** true

<span id="page-146-1"></span>**10.2.18 CanXLBaudrateConfig**

**Multiplicity Configuration Class**

**Configuration Parameters**

**No Included Parameters**

**No Included Containers**

c

**Config** d

tainer [CanHardwareObject.](#page-119-3)

<span id="page-146-0"></span>**10.2.17 CanXLHwFilter**

**Container Name** CanXLBaudrateConfig **Parent Container** [CanControllerBaudrateConfig](#page-109-1)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Parameter Name** CanXLBaudRate **Parent Container** [CanXLBaudrateConfig](#page-147-0)

**Type** EcucFloatParamDef

**Range** [0 .. 20000]

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

c

c

frame.

**Parameter Name Multiplicity ECUC ID**

[CanXLBaudRate](#page-147-1) 1 [\[ECUC\\_Can\\_00513\]](#page-147-2) [CanXLErrorSignaling](#page-148-0) 1 [\[ECUC\\_Can\\_00523\]](#page-148-1) [CanXLPropSeg](#page-148-2) 1 [\[ECUC\\_Can\\_00517\]](#page-148-3) [CanXLPwmL](#page-148-4) 1 [\[ECUC\\_Can\\_00514\]](#page-148-5) [CanXLPwmO](#page-149-0) 1 [\[ECUC\\_Can\\_00516\]](#page-149-1) [CanXLPwmS](#page-149-2) 1 [\[ECUC\\_Can\\_00515\]](#page-149-3) [CanXLSeg1](#page-149-4) 1 [\[ECUC\\_Can\\_00518\]](#page-149-5) [CanXLSeg2](#page-150-0) 1 [\[ECUC\\_Can\\_00519\]](#page-150-1) [CanXLSspOffset](#page-150-2) 0..1 [\[ECUC\\_Can\\_00521\]](#page-150-3) [CanXLSyncJumpWidth](#page-151-1) 1 [\[ECUC\\_Can\\_00520\]](#page-151-2) [CanXLTrcvPwmMode](#page-151-3) 1 [\[ECUC\\_Can\\_00522\]](#page-151-4)

<span id="page-147-2"></span>**[ECUC\_Can\_00513] Definition of EcucFloatParamDef CanXLBaudRate** d

error flag can safely destroy a CAN XL frame.

**Link time** –

148 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

**Description** Specifies the data segment baud rate of the controller in kbps.

**Description** This container is specified in the SWS CAN XL Driver and contains bit timing related

**Link time** –

<span id="page-147-0"></span>configuration parameters of the CAN controller(s) for payload and CRC of a CAN XL

<span id="page-147-1"></span>Note: The CAN XL baudrate should be at least twice the nominal bitrate so that an

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

dependency: Has to be at least twice as high as CanControllerBaudRate.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-148-1"></span>**[ECUC\_Can\_00523] Definition of EcucBooleanParamDef CanXLErrorSignaling** d

**Link time** –

<span id="page-148-3"></span>**[ECUC\_Can\_00517] Definition of EcucIntegerParamDef CanXLPropSeg** d

**Link time** –

<span id="page-148-5"></span>**[ECUC\_Can\_00514] Definition of EcucIntegerParamDef CanXLPwmL** d

**Link time** –

5

149 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

<span id="page-148-0"></span>**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-148-4"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-148-2"></span>dependency: Only relevant if CanXLTrcvPwmMode is disabled.

**Parameter Name** CanXLErrorSignaling **Parent Container** [CanXLBaudrateConfig](#page-147-0)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** CanXLPropSeg **Parent Container** [CanXLBaudrateConfig](#page-147-0)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** CanXLPwmL

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Parent Container** [CanXLBaudrateConfig](#page-147-0)

**Type** EcucIntegerParamDef

**Description** Specifies the PWM long phase length.

**Value Configuration Class**

c

c

**Description** Specifies if error signaling shall be enabled.

**Description** Specifies propagation delay in time quantas.

<span id="page-149-0"></span>4

**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-149-2"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-149-1"></span>**[ECUC\_Can\_00516] Definition of EcucIntegerParamDef CanXLPwmO** d

**Link time** –

<span id="page-149-3"></span>**[ECUC\_Can\_00515] Definition of EcucIntegerParamDef CanXLPwmS** d

**Link time** –

<span id="page-149-5"></span>**[ECUC\_Can\_00518] Definition of EcucIntegerParamDef CanXLSeg1** d

<span id="page-149-4"></span>5

150 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

**Scope / Dependency** scope: local

**Parameter Name** CanXLPwmO

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** CanXLPwmS

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** CanXLSeg1

**Multiplicity** 1

**Parent Container** [CanXLBaudrateConfig](#page-147-0)

**Type** EcucIntegerParamDef

**Description** Specifies phase segment 1 in time quantas.

**Parent Container** [CanXLBaudrateConfig](#page-147-0)

**Type** EcucIntegerParamDef

**Description** Specifies the PWM short phase length.

**Parent Container** [CanXLBaudrateConfig](#page-147-0)

**Type** EcucIntegerParamDef

**Description** Specifies the PWM time offset.

c

c

4

**Link time** –

<span id="page-150-1"></span>**[ECUC\_Can\_00519] Definition of EcucIntegerParamDef CanXLSeg2** d

**Link time** –

<span id="page-150-3"></span>**[ECUC\_Can\_00521] Definition of EcucIntegerParamDef CanXLSspOffset** d

See ECUC\_Can\_00494 for details.

**Link time** –

5

151 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE **Link time** –

**Description** Specifies the Transmitter Delay Compensation Offset in minimum time quanta. If this

**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-150-0"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-150-2"></span>parameter is configured, the Transmitter Delay Compensation is done by measurement of the CAN controller. If not specified, Transmitter Delay Compensation is disabled.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** CanXLSeg2

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** CanXLSspOffset **Parent Container** [CanXLBaudrateConfig](#page-147-0)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Parent Container** [CanXLBaudrateConfig](#page-147-0)

**Type** EcucIntegerParamDef

**Description** Specifies phase segment 2 in time quantas.

**Value Configuration Class**

c

<span id="page-151-1"></span>4

<span id="page-151-2"></span>**[ECUC\_Can\_00520] Definition of EcucIntegerParamDef CanXLSyncJumpWidth** d

**Description** Specifies the synchronization jump width for the controller in time quantas.

**Link time** –

<span id="page-151-4"></span>**[ECUC\_Can\_00522] Definition of EcucBooleanParamDef CanXLTrcvPwmMode** d

**Link time** –

**[ECUC\_Can\_00502] Definition of EcucParamConfContainerDef CanXLEthEgress**

152 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

**Description** Specifies if the transceiver shall be set to the PWM mode.

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** CanXLTrcvPwmMode **Parent Container** [CanXLBaudrateConfig](#page-147-0)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

<span id="page-151-0"></span>**10.2.19 CanXLEthEgressFifo**

**Value Configuration Class**

**Parameter Name** CanXLSyncJumpWidth **Parent Container** [CanXLBaudrateConfig](#page-147-0)

**Type** EcucIntegerParamDef

c

c

c

**Fifo** d

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-151-3"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Container Name** CanXLEthEgressFifo **Parent Container** [CanXLController](#page-142-1)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**XLPriority** d

c

c

**XLQueue** d

**Description** Represents a Fifo at the egress side.

**Parameter Name** CanXLEthEgressFifoCanXLPriority

**Parameter Name** CanXLEthEgressFifoCanXLQueue

this FIFO.

**Parent Container** [CanXLEthEgressFifo](#page-152-0)

**Multiplicity** 1

<span id="page-152-1"></span>this FIFO.

**Parent Container** [CanXLEthEgressFifo](#page-152-0)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

<span id="page-152-0"></span>**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Link time** –

**Parameter Name Multiplicity ECUC ID**

[CanXLEthEgressFifoCanXLPriority](#page-152-1) 1 [\[ECUC\\_Can\\_00503\]](#page-152-2) [CanXLEthEgressFifoCanXLQueue](#page-152-3) 1 [\[ECUC\\_Can\\_00504\]](#page-152-4) [CanXLEthEgressFifoIdx](#page-153-2) 1 [\[ECUC\\_Can\\_00505\]](#page-153-3)

<span id="page-152-2"></span>**[ECUC\_Can\_00503] Definition of EcucIntegerParamDef CanXLEthEgressFifoCan**

**Description** Defines the CAN XL Priority ID to be used for outgoing tunneled Ethernet frames using

**Link time** –

<span id="page-152-4"></span>**[ECUC\_Can\_00504] Definition of EcucIntegerParamDef CanXLEthEgressFifoCan**

**Description** Defines the CAN XL Queue to be used for outgoing tunneled Ethernet frames using

<span id="page-152-3"></span>5

153 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

4

<span id="page-153-3"></span>**[ECUC\_Can\_00505] Definition of EcucIntegerParamDef CanXLEthEgressFifoIdx**

**Link time** –

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

withAuto = true

**Link time** –

**[ECUC\_Can\_00507] Definition of EcucParamConfContainerDef CanXLEthIngress**

**Link time** –

154 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-153-2"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-153-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Type** EcucIntegerParamDef

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

<span id="page-153-0"></span>**10.2.20 CanXLEthIngressFifo**

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Container Name** CanXLEthIngressFifo **Parent Container** [CanXLController](#page-142-1)

**Description** Represents a Fifo at the ingress side.

**Parameter Name** CanXLEthEgressFifoIdx **Parent Container** [CanXLEthEgressFifo](#page-152-0) **Description** Egress Fifo index.

**Value Configuration Class**

c

d

c

**Fifo** d

**Included Parameters**

**No Included Containers**

**CanXLQueue** d

c

c

d

c

**Parameter Name Multiplicity ECUC ID**

**Parameter Name** CanXLEthIngressFifoCanXLQueue

<span id="page-154-0"></span>this FIFO.

**Parent Container** [CanXLEthIngressFifo](#page-153-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** CanXLEthIngressFifoIdx **Parent Container** [CanXLEthIngressFifo](#page-153-1) **Description** Ingress Fifo index.

[CanXLEthIngressFifoCanXLQueue](#page-154-0) 1 [\[ECUC\\_Can\\_00509\]](#page-154-1) [CanXLEthIngressFifoIdx](#page-154-2) 1 [\[ECUC\\_Can\\_00508\]](#page-154-3) [CanXLEthIngressFifoVcid](#page-155-0) 0..\* [\[ECUC\\_Can\\_00510\]](#page-155-1)

<span id="page-154-1"></span>**[ECUC\_Can\_00509] Definition of EcucIntegerParamDef CanXLEthIngressFifo**

**Description** Defines the CAN XL Queue to be used for incoming tunneled Ethernet frames using

**Link time** –

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

withAuto = true

**Link time** –

155 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

<span id="page-154-3"></span>**[ECUC\_Can\_00508] Definition of EcucIntegerParamDef CanXLEthIngressFifoIdx**

**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-154-2"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-155-1"></span>**[ECUC\_Can\_00510] Definition of EcucIntegerParamDef CanXLEthIngressFifo**

**Description** Configures a VCID to be accepted by this FIFO. If not present, all VCIDs shall be

**Link time** –

**Link time** –

156 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Vcid** d

**Parameter Name** CanXLEthIngressFifoVcid **Parent Container** [CanXLEthIngressFifo](#page-153-1)

**Type** EcucIntegerParamDef

**Multiplicity** 0..\*

**Multiplicity Configuration Class**

**Value Configuration Class**

c

**Range** 0 .. 255 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

<span id="page-155-0"></span>accepted.

<span id="page-156-0"></span>**11 Not applicable requirements**

SPAL\_12462

dThese requirements are not applicable to this specification.c

*Upstream requirements:* SRS\_BSW\_00162, SRS\_BSW\_00168, SRS\_BSW\_00170, SRS\_BSW\_-

157 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

00307, SRS\_BSW\_00325, [SRS\\_BSW\\_00336,](#page-22-15) SRS\_BSW\_00342, SRS\_BSW\_00353, SRS\_BSW\_00359, SRS\_BSW\_00378, SRS\_BSW\_- 00383, SRS\_BSW\_00395, SRS\_BSW\_00397, SRS\_BSW\_00398, SRS\_BSW\_00399, SRS\_BSW\_00400, SRS\_BSW\_00409, SRS\_BSW\_- 00413, SRS\_BSW\_00415, SRS\_BSW\_00417, SRS\_BSW\_00422, SRS\_BSW\_00423, SRS\_BSW\_00424, SRS\_BSW\_00425, SRS\_BSW\_- 00426, SRS\_BSW\_00427, SRS\_BSW\_00429, SRS\_BSW\_00433, SRS\_BSW\_00439, SRS\_BSW\_00440, SRS\_BSW\_00447, [SRS\\_-](#page-23-16) [BSW\\_00449,](#page-23-16) SRS\_BSW\_00453, SRS\_Can\_01125, SRS\_Can\_01126, SRS\_SPAL\_12064, SRS\_SPAL\_12068, SRS\_SPAL\_12163, SRS\_-

**[SWS\_Can\_NA]**

<span id="page-157-0"></span>**A Change history of AUTOSAR traceable items**

**AUTOSAR Release R24-11**

<span id="page-157-2"></span>**A.1.1 Added Constraints in R24-11**

<span id="page-157-3"></span>**A.1.2 Changed Constraints in R24-11**

<span id="page-157-4"></span>**A.1.3 Deleted Constraints in R24-11**

<span id="page-157-5"></span>**A.1.4 Added Specification Items in R24-11**

<span id="page-157-6"></span>**A.1.5 Changed Specification Items in R24-11**

[\[ECUC\\_Can\\_00491\]](#page-101-3) Definition of EcucReferenceDef CanEcucPartitionRef

[\[SWS\\_Can\\_00234\]](#page-83-0) Definition of mandatory interfaces required by module Can [\[SWS\\_Can\\_00235\]](#page-84-0) Definition of optional interfaces requested by module Can

**Table A.2: Changed Specification Items in R24-11**

158 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

[\[SWS\\_Can\\_00222\]](#page-51-0) Definition of imported datatypes of module Can

**Number Heading**

**Number Heading**

[SWS\_Can\_- CONSTR\_- 00508]

none

none

none

<span id="page-157-1"></span>**A.1 Traceable item history of this document according to**

**Table A.1: Deleted Constraints in R24-11**

<span id="page-158-0"></span>**A.1.6 Deleted Specification Items in R24-11**

159 of 159 Document ID 11: AUTOSAR\_CP\_SWS\_CANDriver

none