**Document Title** Specification of LIN Interface

**Document Change History**

• Support IEEE 1722 Tunneling –

• Editorial changes

errors

Cleanup)

[<User>](#page-122-1)

5

1 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

in spec. items)

• Changed upper limit of

([\[SWS\\_LinIf\\_00202\]](#page-92-0)

Changed the upper layer (in the PDU path) from PduR / CDD to LSduR

• Added Extended Production Errors regarding [LinTp](#page-14-0) timeouts and relevant

• Added a note after [\[SWS\\_LinIf\\_00503\]](#page-111-0) for clarification on implementation of

Configurable" in API tables (Header File

• Editorial changes (incl. correcting typos

[LinTpP2Timing](#page-193-0) and [LinTpP2Max](#page-193-1)

• Renamed the arguments "Schedule"

[\\_ScheduleRequestConfirmation](#page-122-1))

[LinIf\\_ScheduleRequest](#page-92-1)) and "schedule" ([\[SWS\\_LinIf\\_00520\]](#page-122-0)

[LinIf\\_CheckWakeup](#page-111-1) API

• Clarification of "Available via:

• Refined configuration structure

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

**Document Identification No** 73

• Added the API table of [<User>](#page-124-0) [\\_GotoSleepIndication](#page-124-0)

regarding availability of [LinIf\\_CheckWakeup](#page-111-1) and

error sections

imported type

• Removed inconsistent requirements

[LinIf\\_WakeupConfirmation](#page-112-0) APIs

• Corrected behavior of [LinTp](#page-14-0)-originated schedule table switch (with limitations) and [LinTp](#page-14-0) [P2](#page-14-1) timeout monitoring

• Updated the structure and tables of the

• Corrected header filename for the

• Reformulated negative requirements

• Changed Document Status from Final to

• Changed TP Timers to channel specific

(LinIf\_CancelTransmit etc.) and

• Replaced references to LIN 2.1 by ISO

17987:2016 (with no functional

• LIN Slave Support (CONC\_631)

• Minor corrections / clarifications / editorial changes; For details please refer to the ChangeDocumentation

[LinTrcv\\_TrcvModeType](#page-86-0)

• Changed Service ID of [LinTp\\_Transmit](#page-106-0) API

which are not testable

• Removed dummy APIs

replaced ChannelId with LinIfChannel.ShortName

• No content changes

published

modification)

5

2 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

• Header file cleanup

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

4

• Rollout of Runtime Errors

Configuration Request

upon initialization

• Changed the call of

behavior

channel

table change

• Changed the signature of <User\_TxConfirmation>

• Changed to call the

buffer length

• Clarification of [SRF](#page-14-2) handling for Node

• Resolve inconsistency on channel state

• Clarification of LIN schedule table switch

MainFunction\_<ChannelId> of each

• Added the new function for schedule

• Removed PostBuildTime from the

configuration class of optional interfaces

<User\_TriggerTransmit> with the

• Changed to Default Error Tracer from

• Changed the description of return value

upperMultiplicity from '∗' to '1'

• Revised the typo in [\[SWS\\_LinIf\\_00614\]](#page-77-0)

• Set the parameter [LinIfSlave](#page-179-0) and [LinIfFrame](#page-165-0).LinIfLength to obsolete

Development Error Tracer

• Changed the parameter [LinIfFrameRef](#page-177-0).

• Changed the signature of <User\_RxIndication>

• Editorial changes

• Editorial changes

5

3 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

[E\\_NOT\\_OK](#page-86-1) for [LinIf\\_Wakeup](#page-94-0)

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

• Added the parallel handling for physical and functional request of LINTP

• Changed the wakeup handling by LIN

• Removed the type NotifResultType

• Changed the buffer handling of the retry

• Changed the reception error handling of

• Changed the wakeup operation during

• Added the As/Cs/Cr timeout observation

• Clarified the buffer handling requirement

• Added the specification of transceiver

• Changed from the parameter name

• Changed the type definitions and deleted from LIN Interface: LinIf\_TrcvModeType

( [LinTrcv\\_TrcvModeType](#page-86-0) ), LinTp\_ParameterValueType

• Changed the function name with

• Changed the configuration parameter for

( [TPParameterType](#page-86-3) )

"WakeUp" to "Wakeup"

time to "in second"

5

4 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

"[NetworkHandleType](#page-86-2) Transceiver" to "[NetworkHandleType](#page-86-2) Channel"

• Removed chapter(s) on change

the unexpected PDU for LinTp

the transition to sleep state

• Deleted CDD for LIN TP.

• Added 5.3.3 Version Check.

4

bus

• Editorial changes

documentation

for LIN TP.

for LIN TP.

wakeup.

and failure for LinTp

AUTOSAR Release Management

Administration

Administration

Administration

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

• Support of LIN 2.1 Specification

which controls this now

• Legal disclaimer revised

• Legal disclaimer revised

• Wake-up concept reworked

• Small layout adaptations made

• File structure and requirements

LinIf\_InitChannel(), LinIf\_DeInitChannel()

• Legal disclaimer revised

• "Advice for users" revised

• "Revision Information" added

• Release Notes added

Transceiver needs.

extended

added

input.

Administration • Initial release

5 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

• Removed APIs:

• Added support for LIN Transceiver Driver

• LIN schedule table manager removed due to Basic Software Mode Manager

• Interaction with Complex Device Driver

• Interaction with LIN State Manager

• LIN Interface configuration reworked

• Detection of LIN Response Error added

• Document meta information extended

• Start-up and Wake-up reworked for

traceability adapted to new template.

• Reworked configuration after integrator

4

Administration

Administration

Administration

Administration

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

2006-05-16 2.0 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

6 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-11-0) 12

[2 Acronyms and Abbreviations](#page-14-3) 15

[3 Related documentation](#page-16-0) 17

[4 Constraints and assumptions](#page-18-0) 19

[5 Dependencies to other modules](#page-20-0) 21

[6 Requirements Tracing](#page-25-0) 26

[7 Functional specification](#page-29-0) 30

7 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

[7.1 Frame Transfer](#page-29-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [7.1.1 Frame types](#page-29-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [7.1.1.1 Unconditional frame](#page-30-0) . . . . . . . . . . . . . . . . . . 31 [7.1.1.2 Event-triggered frame](#page-30-1) . . . . . . . . . . . . . . . . . 31 [7.1.1.3 Sporadic frame \(Master only\)](#page-31-0) . . . . . . . . . . . . . 32 [7.1.1.4 Diagnostic Frames](#page-32-0) MRF and SRF . . . . . . . . . . . 33 [7.1.1.5 Reserved frames](#page-33-0) . . . . . . . . . . . . . . . . . . . . 34 [7.1.2 Frame reception](#page-33-1) . . . . . . . . . . . . . . . . . . . . . . . . . 34 [7.1.2.1 Frame reception in master nodes](#page-33-2) . . . . . . . . . . . 34 [7.1.2.2 Frame reception in slave nodes](#page-36-0) . . . . . . . . . . . . 37 [7.1.3 Frame transmission](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . . 39 [7.1.3.1 Frame transmission in master nodes](#page-38-1) . . . . . . . . . 39 [7.1.3.2 Frame transmission in slave nodes](#page-40-0) . . . . . . . . . . 41

[5.1 Upper layers](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [5.1.1 L-SDU Router and CDD](#page-20-2) . . . . . . . . . . . . . . . . . . . . . 21 [5.1.2 PDU Router](#page-20-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [5.1.3 Bus Mirroring](#page-20-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [5.1.4 LIN State Manager](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . 22 [5.1.5 BSW Mode Manager](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . 22 [5.1.6 AUTOSAR COM](#page-21-2) . . . . . . . . . . . . . . . . . . . . . . . . . 22 [5.2 Lower layers](#page-21-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [5.2.1 LIN Driver](#page-21-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [5.2.2 LIN Transceiver Driver](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . 23 [5.3 File structure](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [5.3.1 Header file structure](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . . 24

[3.1 Input documents & related standards and norms](#page-16-1) . . . . . . . . . . . . 17 [3.2 Related specification](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18

[4.1 Limitations](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [4.2 Applicability to car domains](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . 20 [4.3 Clarification about other LIN standards](#page-19-1) . . . . . . . . . . . . . . . . . . 20

[1.1 Architectural overview](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [1.2 Functional overview](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13

**Contents**

7.1.4 Slave-to-slave [communication \(Master only\)](#page-44-0) . . . . . . . 45

[7.5 Status Management](#page-57-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 58 7.5.1 [response\\_error](#page-57-1) signal (Slave only) . . . . . . . . . . . . . 58

[7.6 Diagnostics and Node configuration](#page-58-0) . . . . . . . . . . . . . . . . . . . . 59 [7.6.1 Node configuration in master nodes](#page-58-1) . . . . . . . . . . . . . . 59 [7.6.1.1 Node Configuration services](#page-59-0) . . . . . . . . . . . . . . 60 [7.6.1.2 Node Configuration in Schedule Table](#page-60-0) . . . . . . . . 61 [7.6.2 Node configuration in slave nodes](#page-61-0) . . . . . . . . . . . . . . . 62 [7.6.2.1 Node Model](#page-61-1) . . . . . . . . . . . . . . . . . . . . . . . 62 [7.6.2.2 Node Configuration services](#page-61-2) . . . . . . . . . . . . . . 62 [7.6.2.3 Diagnostic Frame Dispatcher](#page-62-0) . . . . . . . . . . . . . 63 [7.6.2.4 Node Configuration Handler](#page-63-0) . . . . . . . . . . . . . . 64 [7.6.3 Diagnostics – Transport Protocol](#page-65-0) . . . . . . . . . . . . . . . . 66 [7.6.3.1 Schedule requests in master nodes](#page-67-0) . . . . . . . . . . 68 [7.6.3.2 State-machine](#page-68-0) . . . . . . . . . . . . . . . . . . . . . 69 7.6.3.3 LIN TP [transmission](#page-69-0) . . . . . . . . . . . . . . . . . . 70 7.6.3.4 LIN TP [transmission error](#page-70-0) . . . . . . . . . . . . . . 71 7.6.3.5 LIN TP [reception](#page-73-0) . . . . . . . . . . . . . . . . . . . 74 [7.6.3.6 Unavailability of receive buffer](#page-74-0) . . . . . . . . . . . . . 75 7.6.3.7 LIN TP [reception error](#page-76-0) . . . . . . . . . . . . . . . . 77

[7.7 Handling multiple channels and drivers](#page-80-0) . . . . . . . . . . . . . . . . . . 81 [7.7.1 Multiple channels](#page-80-1) . . . . . . . . . . . . . . . . . . . . . . . . 81 [7.7.2 Multiple LIN drivers](#page-80-2) . . . . . . . . . . . . . . . . . . . . . . . 81 [7.7.3 Multiple LIN transceiver drivers](#page-80-3) . . . . . . . . . . . . . . . . . 81 [7.8 Error classification](#page-81-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 82 [7.8.1 Development Errors](#page-81-1) . . . . . . . . . . . . . . . . . . . . . . . 82 [7.8.2 Runtime Errors](#page-81-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 82 [7.8.3 Production Errors](#page-82-0) . . . . . . . . . . . . . . . . . . . . . . . . 83 [7.8.4 Extended Production Errors](#page-82-1) . . . . . . . . . . . . . . . . . . . 83

8 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

[7.1.4.1 Header](#page-44-1) . . . . . . . . . . . . . . . . . . . . . . . . . 45 [7.1.4.2 Response](#page-44-2) . . . . . . . . . . . . . . . . . . . . . . . . 45 [7.1.4.3 Status check](#page-44-3) . . . . . . . . . . . . . . . . . . . . . . 45 [7.1.5 Irrelevant communication \(Slave only\)](#page-44-4) . . . . . . . . . . . . . 45 [7.2 Schedules \(Master only\)](#page-45-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 46 [7.2.1 Schedule table manager](#page-45-1) . . . . . . . . . . . . . . . . . . . . 46 [7.3 Main function](#page-47-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 48 [7.4 Network management](#page-48-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 49 [7.4.1 Node Management](#page-48-1) . . . . . . . . . . . . . . . . . . . . . . . 49 [7.4.1.1 LIN Interface state-machine](#page-48-2) . . . . . . . . . . . . . . 49 [7.4.1.2 LIN channel sub-state-machine](#page-48-3) . . . . . . . . . . . . 49 [7.4.2 Go to sleep process](#page-51-0) . . . . . . . . . . . . . . . . . . . . . . . 52 [7.4.2.1 Go to sleep process in master nodes](#page-51-1) . . . . . . . . . 52 [7.4.2.2 Go to sleep process in slave nodes](#page-53-0) . . . . . . . . . . 54 [7.4.3 Wake up process](#page-54-0) . . . . . . . . . . . . . . . . . . . . . . . . 55 [7.4.3.1 Wake up process in master nodes](#page-54-1) . . . . . . . . . . 55 [7.4.3.2 Wake up process in slave nodes](#page-56-0) . . . . . . . . . . . 57

7.8.4.1 [LINTP\\_E\\_LINTPNAS\\_TIMEOUT\\_OCCURRED](#page-82-2) . . . . 83 7.8.4.2 [LINTP\\_E\\_LINTPNCS\\_TIMEOUT\\_OCCURRED](#page-82-3) . . . . 83 7.8.4.3 [LINTP\\_E\\_LINTPNCR\\_TIMEOUT\\_OCCURRED](#page-83-0) . . . . 84

[CEIVED](#page-83-1) . . . . . . . . . . . . . . . . . . . . . . . . . 84

[TECTED](#page-84-0) . . . . . . . . . . . . . . . . . . . . . . . . . 85

[QUEST\\_NOT\\_ACCEPTED](#page-84-1) . . . . . . . . . . . . . . . . 85

7.8.4.4 [LINTP\\_E\\_SWAPPED\\_CONSECUTIVE\\_FRAMES\\_RE-](#page-83-1)

7.8.4.5 [LINTP\\_E\\_DROPPED\\_CONSECUTIVE\\_FRAMES\\_DE-](#page-84-0)

7.8.4.6 [LINIF\\_E\\_SCHEDULE\\_TABLE\\_SWITCH\\_RE-](#page-84-1)

[8 API specification](#page-86-4) 87

[8.1 Imported types](#page-86-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 87 [8.1.1 Standard types](#page-86-6) . . . . . . . . . . . . . . . . . . . . . . . . . . 87 [8.1.2 Type definitions](#page-87-0) . . . . . . . . . . . . . . . . . . . . . . . . . 88 8.1.2.1 [LinIf\\_SchHandleType](#page-87-1) . . . . . . . . . . . . . . . 88 8.1.2.2 [LinIf\\_ConfigType](#page-87-2) . . . . . . . . . . . . . . . . . 88 8.1.2.3 [LinTp\\_ConfigType](#page-88-0) . . . . . . . . . . . . . . . . . 89 8.1.2.4 [LinTp\\_Mode](#page-88-1) . . . . . . . . . . . . . . . . . . . . . . 89

[8.2 LIN Interface API](#page-88-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 89 8.2.1 [LinIf\\_Init](#page-89-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 90 8.2.2 [LinIf\\_GetVersionInfo](#page-90-0) . . . . . . . . . . . . . . . . . . . 91 8.2.3 [LinIf\\_Transmit](#page-90-1) . . . . . . . . . . . . . . . . . . . . . . . . 91 8.2.4 [LinIf\\_ScheduleRequest](#page-92-2) . . . . . . . . . . . . . . . . . . 93 8.2.5 [LinIf\\_GotoSleep](#page-93-0) . . . . . . . . . . . . . . . . . . . . . . . 94 8.2.6 [LinIf\\_Wakeup](#page-94-1) . . . . . . . . . . . . . . . . . . . . . . . . . 95 8.2.7 [LinIf\\_SetTrcvMode](#page-96-0) . . . . . . . . . . . . . . . . . . . . . 97 8.2.8 [LinIf\\_GetTrcvMode](#page-97-0) . . . . . . . . . . . . . . . . . . . . . 98 8.2.9 [LinIf\\_GetTrcvWakeupReason](#page-98-0) . . . . . . . . . . . . . . . 99 8.2.10 [LinIf\\_SetTrcvWakeupMode](#page-99-0) . . . . . . . . . . . . . . . . . 100 8.2.11 [LinIf\\_GetPIDTable](#page-100-0) . . . . . . . . . . . . . . . . . . . . . 101 8.2.12 [LinIf\\_SetPIDTable](#page-102-0) . . . . . . . . . . . . . . . . . . . . . 103 8.2.13 [LinIf\\_GetConfiguredNAD](#page-103-0) . . . . . . . . . . . . . . . . . 104 8.2.14 [LinIf\\_SetConfiguredNAD](#page-104-0) . . . . . . . . . . . . . . . . . 105 8.2.15 [LinTp\\_Init](#page-105-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 106 8.2.16 [LinTp\\_Transmit](#page-106-1) . . . . . . . . . . . . . . . . . . . . . . . . 107 8.2.17 [LinTp\\_GetVersionInfo](#page-108-0) . . . . . . . . . . . . . . . . . . . 109 8.2.18 [LinTp\\_Shutdown](#page-109-0) . . . . . . . . . . . . . . . . . . . . . . . . 110 8.2.19 [LinTp\\_ChangeParameter](#page-110-0) . . . . . . . . . . . . . . . . . . 111 8.2.20 [LinIf\\_CheckWakeup](#page-111-2) . . . . . . . . . . . . . . . . . . . . . 112 8.2.21 [LinIf\\_EnableBusMirroring](#page-112-1) . . . . . . . . . . . . . . . . 113

[8.3 Callback notifications](#page-112-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 113 8.3.1 [LinIf\\_WakeupConfirmation](#page-112-3) . . . . . . . . . . . . . . . . 113 8.3.2 [LinIf\\_HeaderIndication](#page-113-0) . . . . . . . . . . . . . . . . . 114 8.3.3 [LinIf\\_RxIndication](#page-114-0) . . . . . . . . . . . . . . . . . . . . 115 8.3.4 [LinIf\\_TxConfirmation](#page-115-0) . . . . . . . . . . . . . . . . . . . 116 8.3.5 [LinIf\\_LinErrorIndication](#page-116-0) . . . . . . . . . . . . . . . . 117

9 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

[8.4 Scheduled functions](#page-117-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 118 8.4.1 [LinIf\\_MainFunction\\_<LinIfChannel.ShortName>](#page-118-0) . 119

[8.5 Expected interfaces](#page-119-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 120 [8.5.1 Mandatory Interfaces](#page-119-1) . . . . . . . . . . . . . . . . . . . . . . 120 [8.5.2 Optional interfaces](#page-119-2) . . . . . . . . . . . . . . . . . . . . . . . . 120 [8.5.3 Configurable interfaces](#page-121-0) . . . . . . . . . . . . . . . . . . . . . 122 8.5.3.1 [<User>\\_ScheduleRequestConfirmation](#page-122-2) . . . 123 8.5.3.2 [<User>\\_GotoSleepConfirmation](#page-122-3) . . . . . . . . 123 8.5.3.3 [<User>\\_WakeupConfirmation](#page-123-0) . . . . . . . . . . 124 8.5.3.4 [<User>\\_GotoSleepIndication](#page-124-1) . . . . . . . . . . 125 8.5.3.5 [<User\\_TriggerTransmit>](#page-124-2) (OBSOLETE) . . . . . 125 8.5.3.6 [<User\\_TxConfirmation>](#page-124-3) (OBSOLETE) . . . . . 125 8.5.3.7 [<User\\_RxIndication>](#page-125-0) (OBSOLETE) . . . . . . . 126 [8.5.3.8 Callout definitions](#page-125-1) . . . . . . . . . . . . . . . . . . . . 126

[9 Sequence diagrams](#page-128-0) 129

[10 Configuration specification](#page-146-0) 147

10 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

[10.1 How to read this chapter](#page-146-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 147 [10.2 Containers and configuration parameters](#page-146-2) . . . . . . . . . . . . . . . . . 147 [10.2.1 Configuration Tool](#page-146-3) . . . . . . . . . . . . . . . . . . . . . . . . 147 [10.3 LinIf Configuration](#page-147-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 148 10.3.1 [LinIf](#page-148-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 149 10.3.2 [LinIfGlobalConfig](#page-149-0) . . . . . . . . . . . . . . . . . . . . . 150

[9.1 Frame Transmission](#page-128-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 129 [9.1.1 Frame transmission in master nodes](#page-128-2) . . . . . . . . . . . . . . 129 [9.1.2 Frame transmission in slave nodes](#page-130-0) . . . . . . . . . . . . . . . 131 [9.2 Frame Reception](#page-130-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 131 [9.2.1 Frame reception in master nodes](#page-130-2) . . . . . . . . . . . . . . . . 131 [9.2.2 Frame reception in slave nodes](#page-131-0) . . . . . . . . . . . . . . . . . 132 9.3 Slave-to-slave [/ Irrelevant communication](#page-132-0) . . . . . . . . . . . . . . 133 9.3.1 Slave-to-slave [communication in master nodes](#page-132-1) . . . . . 133 [9.3.2 Irrelevant communication in slave nodes](#page-133-0) . . . . . . . . . . . . 134 [9.4 Sporadic frame \(Master only\)](#page-133-1) . . . . . . . . . . . . . . . . . . . . . . . 134 [9.5 Event-triggered frame](#page-134-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 135 [9.5.1 Event-triggered frame in master nodes](#page-134-1) . . . . . . . . . . . . 135 [9.5.1.1 With no answer](#page-134-2) . . . . . . . . . . . . . . . . . . . . . 135 [9.5.1.2 With answer \(No collision\)](#page-135-0) . . . . . . . . . . . . . . . 136 [9.5.1.3 With collision](#page-136-0) . . . . . . . . . . . . . . . . . . . . . . 137 [9.5.2 Event-triggered frame in slave nodes](#page-137-0) . . . . . . . . . . . . . 138 [9.6 Transport Protocol message transmission](#page-138-0) . . . . . . . . . . . . . . . . 139 [9.7 Transport Protocol message reception](#page-140-0) . . . . . . . . . . . . . . . . . . 141 [9.8 Go to sleep process](#page-142-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 143 [9.8.1 Go to sleep process in master nodes](#page-142-1) . . . . . . . . . . . . . 143 [9.8.2 Go to sleep process in slave nodes](#page-143-0) . . . . . . . . . . . . . . 144 [9.9 Wake up request](#page-144-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 145 [9.10 Internal wake-up](#page-144-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 145

10.3.3 [LinIfGeneral](#page-150-0) . . . . . . . . . . . . . . . . . . . . . . . . . 151 10.3.4 [LinIfChannel](#page-156-0) . . . . . . . . . . . . . . . . . . . . . . . . . 157 10.3.5 [LinIfNodeType](#page-162-0) . . . . . . . . . . . . . . . . . . . . . . . . 163 10.3.6 [LinIfFrame](#page-163-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 164 10.3.7 [LinIfFixedFrameSdu](#page-167-0) . . . . . . . . . . . . . . . . . . . . 168 10.3.8 [LinIfFixedFrameSduByte](#page-168-0) . . . . . . . . . . . . . . . . . 169 10.3.9 [LinIfPduDirection](#page-169-0) . . . . . . . . . . . . . . . . . . . . . 170 10.3.10 [LinIfSubstitutionFrames](#page-169-1) . . . . . . . . . . . . . . . . . 170 10.3.11 [LinIfRxPdu](#page-171-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 172 10.3.12 [LinIfTxPdu](#page-171-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 172 10.3.13 [LinIfScheduleTable](#page-173-0) . . . . . . . . . . . . . . . . . . . . 174 10.3.14 [LinIfEntry](#page-175-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 176 10.3.15 [LinIfMaster](#page-177-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 178 10.3.16 [LinIfSlave](#page-179-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 180 10.3.17 [LinIfNodeConfigurationIdentification](#page-180-0) . . . . . . . 181 10.3.18 [LinIfSlaveToSlavePdu](#page-183-0) . . . . . . . . . . . . . . . . . . . 184 10.3.19 [LinIfInternalPdu](#page-184-0) . . . . . . . . . . . . . . . . . . . . . . 185 10.3.20 [LinIfTransceiverDrvConfig](#page-184-1) . . . . . . . . . . . . . . . 185

[10.4 LIN Transport Layer configuration](#page-185-0) . . . . . . . . . . . . . . . . . . . . . 186 10.4.1 [LinTp](#page-187-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 188 10.4.2 [LinTpGeneral](#page-188-0) . . . . . . . . . . . . . . . . . . . . . . . . . 189 10.4.3 [LinTpGlobalConfig](#page-189-0) . . . . . . . . . . . . . . . . . . . . . 190 10.4.4 [LinTpChannelConfig](#page-191-0) . . . . . . . . . . . . . . . . . . . . 192 10.4.5 [LinTpDemEventParameterRefs](#page-195-0) . . . . . . . . . . . . . . 196 10.4.6 [LinTpRxNSdu](#page-199-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 200 10.4.7 [LinTpTxNSdu](#page-202-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 203

[10.5 Published Information](#page-205-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 206

[lease R24-11](#page-207-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 208 [B.1.1 Added Specification Items in R24-11](#page-207-2) . . . . . . . . . . . . . . 208 [B.1.2 Changed Specification Items in R24-11](#page-208-0) . . . . . . . . . . . . 209 [B.1.3 Deleted Specification Items in R24-11](#page-208-1) . . . . . . . . . . . . . 209

[A Not applicable requirements](#page-206-0) 207

[B Change history of AUTOSAR traceable items](#page-207-0) 208

11 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

[B.1 Traceable item history of this document according to AUTOSAR Re-](#page-207-1)

<span id="page-11-0"></span>**1 Introduction and functional overview**

[LinTp](#page-14-0)). The [LIN TP](#page-14-4) is a part of the LIN Interface.

Transceiver Driver.

Interface).

channels.

configuration.

LIN functionality again.

(LIN Driver) modules are well defined.

<span id="page-11-1"></span>**1.1 Architectural overview**

This document specifies the functionality, API and the configuration of the AUTOSAR Basic Software module LIN Interface (LinIf) and the LIN Transport Protocol ([LIN TP](#page-14-4),

The wake-up functionality is covered within the LIN Interface, LIN Driver and LIN

This document is based on the ISO 17987 specifications [\[1\]](#page-16-2). It is assumed that the reader is familiar with the specifications. This document will not describe ISO 17987

The LIN Interface module applies to ISO 17987 master and slave nodes (compatible with LIN 2.2 [\[2\]](#page-16-3) and LIN 2.1 [\[3\]](#page-16-4) master nodes). The LIN implementation in AUTOSAR deviates from the ISO 17987 specifications as described in this document but there will be no change in the behavior on the LIN bus. It is the intention to be able to reuse all existing LIN nodes together with the AUTOSAR LIN implementation (i.e. the LIN

The LIN Interface module (LinIf) is designed to be hardware independent. The interfaces to upper (L-SDU Router for LinIf part and PDU Router for [LinTp](#page-14-0) part) and lower

The LIN Interface may handle more than one LIN Driver. A LIN Driver can support more than one channel. This means that the LIN Driver can handle one or more LIN

According to the Layered Software Architecture [\[4\]](#page-16-5), the LIN Interface is located within the BSW architecture as shown below [\(Figure](#page-12-1) [1.1\)](#page-12-1). In this example, the LIN Interface is connected to two LIN Drivers. However, one LIN Driver is the most common

12 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

<span id="page-12-1"></span>**Figure 1.1: AUTOSAR BSW software architecture (LIN relevant modules)**

The LIN Interface is responsible for providing ISO 17987 LIN functionality. This means:

• Executing the currently selected schedule for each LIN bus the ECU is connected to, as a master node (transmitting headers and transmitting / receiving

• Switching schedule tables of master nodes when requested by the upper layer(s).

• Accepting frame transmit requests from the upper layers and transmit the data as

13 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

<span id="page-12-0"></span>**1.2 Functional overview**

response within the appropriate LIN frame.

responses).

• Providing frame receive notification for the upper layer when the corresponding

14 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

response is received within the appropriate frame.

• Node configuration and identification services of slave nodes.

• Go-to-sleep and wake-up services.

• Diagnostic Transport Layer services.

• Error handling.

<span id="page-14-3"></span>**2 Acronyms and Abbreviations**

**Description:**

<span id="page-14-4"></span><span id="page-14-0"></span>LIN TP (LinTp ) LIN Transport Protocol (Part of the LIN Interface)

for a response.

SRS Software Requirement Specification

SID Service Identifier (of node configuration service)

NAD Node Address. Each slave in LIN must have a unique NAD.

being able to provide data for a response.

<span id="page-14-16"></span><span id="page-14-14"></span><span id="page-14-13"></span><span id="page-14-5"></span>CF Consecutive Frame in LIN TP FF First Frame in LIN TP

document.

**Abbreviation / Acronym:**

ID Identifier

<span id="page-14-8"></span>LDF LIN Description File

NC Node Configuration

<span id="page-14-7"></span>PID Protected ID RX Reception

TX Transmission

<span id="page-14-10"></span><span id="page-14-9"></span><span id="page-14-2"></span>SF Single Frame in LIN TP SRF Slave Response Frame

<span id="page-14-6"></span>MRF Master Request Frame

In addition to the acronyms and abbreviations found in the ISO 17987 LIN specifications [\[1\]](#page-16-2), the following acronyms and abbreviations are used throughout this document. Some terms already defined in the ISO 17987 specifications have also been defined here in order to provide more clarification, especially for terms used very often in this

<span id="page-14-11"></span>N\_As Time for transmission of the LIN frame (any N-PDU) on the sender side (see ISO 17987-2 [\[5\]](#page-16-6)).

<span id="page-14-1"></span>P2 Time between reception of the last frame of a diagnostic request on the LIN bus and the slave node

<span id="page-14-17"></span>P2\* Time between sending a response pending frame (0x78) and the LIN-slave being able to provide data

**Table 2.1: Acronyms and abbreviations used in the scope of this Document**

15 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

<span id="page-14-15"></span><span id="page-14-12"></span>N\_Cr Time until reception of the next [Consecutive Frame](#page-14-5) N-PDU (see ISO 17987-2 [\[5\]](#page-16-6)). N\_Cs Time until transmission of the next [Consecutive Frame](#page-14-5) N-PDU (see ISO 17987-2 [\[5\]](#page-16-6)).

**Terms: Description:**

Maximum frame

Schedule entry is

length

due

specific cluster.

execution time)

frame length plus 40 %).

<span id="page-15-3"></span>[Irrelevant frame](#page-15-1).

Bus idle timeout Lapse of time duration with no bus activity

<span id="page-15-2"></span>frame ID.

<span id="page-15-0"></span>(received or transmitted) will be initiated.

<span id="page-15-1"></span>Three [Unconditional frame](#page-29-3) transfers.

<span id="page-15-4"></span>explicitly in the ISO 17987 specifications.

Slot Delay The time between start of frames in a schedule table. The unit is in number of time-bases for the

Jitter Difference between longest delay and shortest delay (e.g. Worst case execution time – Best case

Slave-to-slave From a LIN master node's point of view, there exist 3 different directions of frames on the LIN bus:

Irrelevant frame From a LIN slave node point of view, there exist 3 different directions of frames on the LIN bus:

Sporadic frame This is one of the [Unconditional frames](#page-29-3) that are attached to a [Sporadic slot](#page-15-2).

Tick The tick is the smallest time entity to handle the communication on all channels.

Relevant frame From a LIN slave node point of view, a frame that is transmitted or received by the slave. Opposite of

Sporadic slot This is a placeholder for the [Sporadic frames](#page-15-3). The reason to name it slot is that it has no LIN

**Table 2.2: Terms used in the scope of this Document**

16 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

The maximum frame length is the TFRAME\_MAX as defined in the ISO 17987-3 [\[6\]](#page-16-7) (i.e. The nominal

Response transmitted by the master, Response received by the master and Response transmitted by one slave and received by another slave. The [Slave-to-slave](#page-15-0) is describing the last one. This is not described explicitly in the ISO 17987 specifications, but mentioned in Figure 14 in ISO 17987-3:

Response transmitted by the slave, Response received by the slave and Response that is ignored by the slave (i.e. communication between master and another slave or between two other slaves). These ignored frames are named [Irrelevant frames](#page-15-1) in this specification. This is not described

This means that the LIN Interface has arrived at a new entry in the schedule table and a frame

<span id="page-16-0"></span>**3 Related documentation**

<span id="page-16-3"></span>[2] LIN Specification Package, Revision 2.2A

<span id="page-16-4"></span>[3] LIN Specification Package, Revision 2.1

AUTOSAR\_CP\_EXP\_LayeredSoftwareArchitecture

Transport protocol and network layer services

<span id="page-16-8"></span>[7] General Specification of Basic Software Modules

<span id="page-16-10"></span><span id="page-16-9"></span>[8] J2602-1:2012 LIN Network for Vehicle Applications

AUTOSAR\_CP\_SWS\_DefaultErrorTracer

AUTOSAR\_CP\_SWS\_ECUStateManager

<span id="page-16-13"></span>[12] Specification of Linklayer Sdu Routing Module

AUTOSAR\_CP\_SWS\_LINStateManager

<span id="page-16-15"></span>[14] Specification of Basic Software Mode Manager AUTOSAR\_CP\_SWS\_BSWModeManager

AUTOSAR\_CP\_SWS\_BSWGeneral

[9] Specification of Default Error Tracer

<span id="page-16-11"></span>[10] Specification of ECU State Manager

AUTOSAR\_CP\_SWS\_PDURouter

AUTOSAR\_CP\_SWS\_LSduRouter

<span id="page-16-14"></span>[13] Specification of LIN State Manager

<span id="page-16-16"></span>[15] Specification of Communication AUTOSAR\_CP\_SWS\_COM

AUTOSAR\_CP\_SWS\_LINDriver

<span id="page-16-17"></span>[16] Specification of LIN Driver

<span id="page-16-12"></span>[11] Specification of PDU Router

<https://www.iso.org>

<https://lin-cia.org/>

<https://lin-cia.org/>

<https://www.iso.org>

Protocol specification <https://www.iso.org>

<span id="page-16-5"></span>[4] Layered Software Architecture

<span id="page-16-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-16-2"></span>[1] ISO 17987:2016 (all parts), Road vehicles – Local Interconnect Network (LIN)

<span id="page-16-6"></span>[5] ISO 17987-2:2016 Road vehicles – Local Interconnect Network (LIN) – Part 2:

<span id="page-16-7"></span>[6] ISO 17987-3:2016 Road vehicles – Local Interconnect Network (LIN) – Part 3:

17 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

<span id="page-17-1"></span>[17] Specification of LIN Transceiver Driver

AUTOSAR\_CP\_SWS\_BusMirroring

AUTOSAR\_CP\_RS\_BSWGeneral

Application programmers interface (API)

General), which is also valid for LIN Interface.

<span id="page-17-2"></span>[18] Specification of Bus Mirroring

AUTOSAR\_CP\_RS\_LIN

<span id="page-17-0"></span>**3.2 Related specification**

quired specification for LIN Interface.

<span id="page-17-4"></span>[20] Requirements on LIN

<https://www.iso.org>

AUTOSAR\_CP\_SWS\_LINTransceiverDriver

<span id="page-17-3"></span>[19] General Requirements on Basic Software Modules

<span id="page-17-5"></span>[21] ISO/TR 17987-5:2016 Road vehicles – Local Interconnect Network (LIN) – Part 5:

AUTOSAR provides a General Specification on Basic Software modules [\[7\]](#page-16-8) (SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

18 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

<span id="page-18-0"></span>**4 Constraints and assumptions**

The LIN Interface module does not support

• DataDump (SID 0xB4, optional in ISO 17987-3)

For slave nodes, the LIN Interface module does not support

tion detection (SID 0xB5, optional in LIN 2.x specification)

• ReadByIdentifier (SID 0xB2, mandatory in ISO 17987-3)

diagnostic layer to support the functionality of ReadByIdentifier.

For master nodes, the LIN Interface module does not support

obsolete in ISO 17987-3 [\[6\]](#page-16-7))

ISO 17987-3)

channel, too.

fined in the LIN 2.1 specification [\[3\]](#page-16-4))

The LIN Interface module can be used as a LIN master or a LIN slave in a LIN cluster. There is only one instance of the LIN Interface in each ECU. If the underlying LIN Driver

It's assumed that all connected LIN ECUs can receive a wakeup frame when they are already operational (as the LIN ECU starts with [LINIF\\_CHANNEL\\_SLEEP](#page-50-0) state).

• ConditionalChangeNAD (SID 0xB3, defined in the LIN 2.1 specification [\[3\]](#page-16-4);

Note: Until LIN 2.2A, ConditionalChangeNAD was defined without definition on negative response, and it was set to obsolete in ISO 17987-3 without any definition of response behavior. Therefore, both ISO 17987 and LIN specifications do not define the response behavior when ConditionalChangeNAD is not supported. However, it is presumed that the clarification "A negative response shall never be sent by the slave node." for AssignNAD in ISO 17987-3 is also applicable to ConditionalChangeNAD.

• ReadByIdentifier with identifier unequal to 0 and 2 (SID 0xB2, mandatory in

• the Serial Number (defined in the ISO 17987-3, clause 6.2.2). It means that there's no corresponding configuration nor API for accessing Serial Number.

• AutoAddressingSlave (SID 0xB8, optional in ISO 17987-3), Slave node posi-

Note: The ReadByIdentifier is not considered as node configuration. It is more considered as an identification service. Therefore, it is senseless to support the Read-ByIdentifier service as a schedule table command. It is the responsibility of the

Note: An ECU with a master node on a channel can be a slave node on another

The LIN Interface module does not support transmission of [Reserved frames](#page-30-2) (de-

19 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

supports multiple channels, the LIN Interface acts on more than one cluster.

<span id="page-18-1"></span>**4.1 Limitations**

The LIN Interface module supports Post-Build Variant, but not directly in the way de-

If [LinTpScheduleChangeDiag](#page-194-0) was set to TRUE, simultaneous Schedule Table Switch requests originated from [LinTp](#page-14-0) and from Non-[LinTp](#page-14-0) ([BswM](#page-20-5) or CDD) must be avoided, to prevent premature termination of diagnostic connections. This issue will

J2602 [\[8\]](#page-16-9) and LIN 2.1 [\[3\]](#page-16-4) are other standard manifestations of ISO 17987 [\[1\]](#page-16-2). These alternate standards are predecessors of ISO 17987 and share the concepts of ISO

An ISO 17987 node is compatible with a LIN 2.1 node (see ISO 17987-3, annex B.2.3).

AUTOSAR LinIf supports the above standards as far as they are identical to ISO 17987.

For legacy reasons, existing slave nodes based on older LIN standards than ISO 17987 (LIN 1.3, LIN 2.0, LIN 2.1 and LIN2.2) are supported as far as the standard is identical

20 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

This specification is applicable to all car domains where LIN is used.

<span id="page-19-1"></span>**4.3 Clarification about other LIN standards**

fined in ISO 17987-3 clause 6.3 Slave node model.

<span id="page-19-0"></span>**4.2 Applicability to car domains**

be fixed in next release(s).

17987.

to ISO 17987.

<span id="page-20-0"></span>**5 Dependencies to other modules**

describes the services that are used from these modules.

• Default Error Tracer – Det [\[9\]](#page-16-10)

<span id="page-20-6"></span>• PDU Router – PduR [\[11\]](#page-16-12)

• L-SDU Router – LSduR [\[12\]](#page-16-13)

• AUTOSAR COM – Com [\[15\]](#page-16-16)

• LIN Driver – Lin [\[16\]](#page-16-17)

<span id="page-20-2"></span>**5.1.1 L-SDU Router and CDD**

frames for reception and transmission.

<span id="page-20-1"></span>**5.1 Upper layers**

<span id="page-20-3"></span>**5.1.2 PDU Router**

<span id="page-20-4"></span>**5.1.3 Bus Mirroring**

• ECU State Manager – EcuM [\[10\]](#page-16-11)

• LIN State Manager – LinSM [\[13\]](#page-16-14)

<span id="page-20-5"></span>• BSW Mode Manager – BswM [\[14\]](#page-16-15)

• LIN Transceiver Driver – LinTrcv [\[17\]](#page-17-1)

This chapter describes the relations to other modules within the basic software. It

To be able for the LIN Interface module to operate, the following modules are interfaced:

The LIN Interface (except [LinTp](#page-14-0) part) connects to the L-SDU Router [\[12\]](#page-16-13) and/or alternative modules above (e.g. Complex Driver) for transmission and reception of frames. It is assumed that these modules are responsible for the copying of the data of the

In case of [LinTp](#page-14-0) part, the PDU Router is the only module above and handles the TP

The LIN Interface also connects to the Bus Mirroring module [\[18\]](#page-17-2). The content of all received and transmitted LIN frames will be reported, if mirroring is enabled. TP

21 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

messages buffers either as complete or fragmented messages.

messages are not reported to the Bus Mirroring module.

<span id="page-21-0"></span>**5.1.4 LIN State Manager**

LIN Interface.

<span id="page-21-1"></span>**5.1.5 BSW Mode Manager**

<span id="page-21-2"></span>**5.1.6 AUTOSAR COM**

<span id="page-21-3"></span>**5.2 Lower layers**

<span id="page-21-4"></span>**5.2.1 LIN Driver**

nodes.

command ([Lin\\_GoToSleepInternal](#page-119-5)).

wakeup command ([Lin\\_WakeupInternal](#page-119-7)).

• Transmission of the wake-up command ([Lin\\_Wakeup](#page-119-6)).

the [response\\_error](#page-57-2) signal.

nodes, the sleep command.

the LIN Interface:

The LIN Interface connects to the LIN state manager [\[13\]](#page-16-14) which is responsible for the control flow of the whole LIN stack. Therefore, it has the following purposes regarding

• For master nodes, the state manager forwards a schedule table request to the

• The state manager requests the transmission of the wake-up and, for master

[LIN TP](#page-14-4) that is a part of LIN Interface connects to BSW Mode Manager [\[14\]](#page-16-15) for requesting the schedule table change when upper layer requests the [LIN TP](#page-14-4) operation.

The LIN Interface used as LIN slave connects to the COM [\[15\]](#page-16-16) to update the value of

The LIN Interface requires the services of the underlying LIN Driver specified by [\[16\]](#page-16-17).

The LIN Interface assumes the following primitives to be provided by the LIN Driver:

frame response (transmit, receive or [Slave-to-slave](#page-15-0) communication).

• Transmission of the header and response part of a frame ([Lin\\_SendFrame](#page-119-3)) for LIN master nodes. It is assumed that this primitive also tells the direction of the

• Transmission of the go-to-sleep command ([Lin\\_GoToSleep](#page-119-4)) for LIN master

• Setting a LIN channel to state [LIN\\_CH\\_SLEEP](#page-86-7) without transmitting a go-to-sleep

• Setting a LIN channel to state [LIN\\_CH\\_OPERATIONAL](#page-86-8) without transmitting a

22 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

• Query of transmission status and reception of the response part of a frame

**–** Successful reception/transmission.

checksum byte has not been received.

**–** No reception.

ted).

by the LIN Driver in addition:

**–** Ongoing transmission.

or [Slave-to-slave](#page-15-0) communication).

**–** Error during header reception

**–** Framing error in response

**–** Checksum error

**–** No response

<span id="page-22-0"></span>**5.2.2 LIN Transceiver Driver**

the LIN Driver listed above.

Driver specified by [\[17\]](#page-17-1).

to one unique interface.

**–** Incomplete response

[tion](#page-117-1)). The following cases are distinguished:

**–** Bit error during response transmission

• Indication of a received response ([LinIf\\_RxIndication](#page-114-1)).

• Confirmation of a transmitted response ([LinIf\\_TxConfirmation](#page-116-1)).

([Lin\\_GetStatus](#page-119-8)) for LIN master nodes. The following cases are distinguished:

**–** Erroneous reception/transmission (framing error, bit error, checksum error).

**–** Ongoing reception – at least one response byte has been received, but the

**–** Channel In sleep (the go-to-sleep command has been successfully transmit-

For LIN slave nodes, the LIN Interface assumes the following primitives to be serviced

• Indication of a received header ([LinIf\\_HeaderIndication](#page-113-1)). It is assumed that this primitive also tells the direction of the frame response (transmit, receive

• Indication of a detected communication error event ([LinIf\\_LinErrorIndica-](#page-117-1)

The LIN Interface does not use or access the LIN hardware or assume information about it any way other than what the LIN Driver provides through the function calls to

Optionally, the LIN Interface requires the services of the underlying LIN Transceiver

The LIN Interface maps the following services for all underlying LIN Transceiver Drivers

23 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

• Unique LIN Transceiver Driver mode request and read services to manage the

• Mode request service to enable/disable/clear wake up event state of each used

The LIN Interface does not use or access the LIN hardware or assume information about it any way other than what the LIN Transceiver Driver provides through the func-

This section describes the header files that will be included by the LIN Interface and

dThe LIN Interface shall include the defined include files of all upper layer BSW modules it is connected to, e.g. in case of connection to the PDU Router the file PduR\_Lin

dThe LIN Interface shall include the defined include files of all upper layer BSW modules it is connected to, e.g. in case of connection to the L-SDU Router the file LSduR\_

**[SWS\_LinIf\_00561]** dThe LIN Interface shall include the file PduR\_LinTp.h, if the [LIN](#page-14-4)

**[SWS\_LinIf\_00555]** dThe LIN Interface shall include the file LinTrcv.h, if the configura-

<span id="page-23-4"></span>**[SWS\_LinIf\_00669]** dThe LIN Interface shall include the header file(s) of the CDD(s) for callback declaration. The names of the header files are configurable via configura-

24 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

<span id="page-23-2"></span>**[SWS\_LinIf\_00889] Include the header file of LSduR for LinIf**

[TP](#page-14-4) is enabled (configuration parameter [LinIfTpSupported](#page-154-0)).c

tion parameter [LinIfTrcvDriverSupported](#page-154-1) is set to TRUE.c

tion parameter [LinIfPublicCddHeaderFile](#page-153-0).c

operation modes of each underlying LIN transceiver device.

• Read service for LIN transceiver wake up reason support.

tion calls to the LIN Transceiver Driver listed above.

LIN transceiver.

<span id="page-23-0"></span>**5.3 File structure**

possible other modules.

*Status:* OBSOLETE *Use instead:* [SWS\\_LinIf\\_00889](#page-23-2)

<span id="page-23-3"></span>**[SWS\_LinIf\_00497]**

*Status:* DRAFT

LinIf.h (see [CP\_SWS\_LSduR\_00001]).c

If.h.c

<span id="page-23-1"></span>**5.3.1 Header file structure**

**[SWS\_LinIf\_00872]** dThe LIN Interface shall include the header file Mirror.h if Bus Mirroring is enabled (configuration parameter [LinIfBusMirroringSupported](#page-151-0)).c

25 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

[\[SWS\\_LinIf\\_00198\]](#page-89-1) [\[SWS\\_LinIf\\_00350\]](#page-105-1)

[\[SWS\\_LinIf\\_00310\]](#page-59-1) [\[SWS\\_LinIf\\_00387\]](#page-66-0)

[\[SWS\\_LinIf\\_00438\]](#page-48-4) [\[SWS\\_LinIf\\_00439\]](#page-48-5) [\[SWS\\_LinIf\\_00441\]](#page-49-0) [\[SWS\\_LinIf\\_00442\]](#page-49-1)

[\[SWS\\_LinIf\\_00198\]](#page-89-1) [\[SWS\\_LinIf\\_00350\]](#page-105-1)

[\[SWS\\_LinIf\\_00340\]](#page-90-2) [\[SWS\\_LinIf\\_00352\]](#page-108-1)

[\[SWS\\_LinIf\\_00375\]](#page-147-1)

[\[SWS\\_LinIf\\_00373\]](#page-89-2)

[\[SWS\\_LinIf\\_00386\]](#page-29-4)

[\[SWS\\_LinIf\\_00355\]](#page-109-1)

[\[SWS\\_LinIf\\_00373\]](#page-89-2)

[\[SWS\\_LinIf\\_00384\]](#page-118-1)

[\[SWS\\_LinIf\\_00378\]](#page-111-3)

[\[SWS\\_LinIf\\_00373\]](#page-89-2)

[\[SWS\\_LinIf\\_00373\]](#page-89-2)

<span id="page-25-0"></span>**6 Requirements Tracing**

**Requirement Description Satisfied by**

able to initialize variables and hardware in a separate initialization

Modules shall provide configuration rules and constraints to enable

shall provide information about their dependency from faults, signal qualities, driver demands

component that is not required in the ECU shall be configurable at

Modules shall avoid the duplication of

<span id="page-25-5"></span>**[SRS\_BSW\_00337]** Classification of development errors [\[SWS\\_LinIf\\_00376\]](#page-81-3)

implemented by AUTOSAR Basic Software Modules shall be void

AUTOSAR Basic Software Module shall be named according the defined

<span id="page-25-7"></span>**[SRS\_BSW\_00327]** Error values naming convention [\[SWS\\_LinIf\\_00376\]](#page-81-3) [\[SWS\\_LinIf\\_00729\]](#page-81-4)

<span id="page-25-2"></span>**[SRS\_BSW\_00335]** Status values naming convention [\[SWS\\_LinIf\\_00316\]](#page-68-1) [\[SWS\\_LinIf\\_00319\]](#page-68-2)

<span id="page-25-6"></span>**[SRS\_BSW\_00385]** List possible error notifications [\[SWS\\_LinIf\\_00376\]](#page-81-3) [\[SWS\\_LinIf\\_00729\]](#page-81-4)

5

26 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

<span id="page-25-8"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall be

function

plausibility checks

pre-compile-time

<span id="page-25-18"></span>**[SRS\_BSW\_00167]** All AUTOSAR Basic Software

<span id="page-25-13"></span>**[SRS\_BSW\_00170]** The AUTOSAR SW Components

<span id="page-25-3"></span>**[SRS\_BSW\_00171]** Optional functionality of a Basic-SW

<span id="page-25-1"></span>**[SRS\_BSW\_00328]** All AUTOSAR Basic Software

code

<span id="page-25-15"></span>**[SRS\_BSW\_00336]** Basic SW module shall be able to shutdown

<span id="page-25-10"></span>**[SRS\_BSW\_00344]** BSW Modules shall support link-time configuration

<span id="page-25-17"></span>**[SRS\_BSW\_00373]** The main processing function of each

convention

post-build configuration

<span id="page-25-4"></span>**[SRS\_BSW\_00406]** API handling in uninitialized state [\[SWS\\_LinIf\\_00376\]](#page-81-3)

function to read out the version information of a dedicated module

<span id="page-25-16"></span>**[SRS\_BSW\_00375]** Basic Software Modules shall report wake-up reasons

<span id="page-25-12"></span>**[SRS\_BSW\_00405]** BSW Modules shall support multiple configuration sets

<span id="page-25-14"></span>**[SRS\_BSW\_00407]** Each BSW module shall provide a

implementation

<span id="page-25-11"></span>**[SRS\_BSW\_00404]** BSW Modules shall support

<span id="page-25-9"></span>**[SRS\_BSW\_00358]** The return type of init() functions

to [\[SWS\\_LinIf\\_NA\\_99999\]](#page-206-1).

The following tables reference the requirements specified in [\[19\]](#page-17-3) and [\[20\]](#page-17-4), and links to the fulfillment of these. Requirements that are not fulfilled by this document are linked

[\[SWS\\_LinIf\\_00197\]](#page-87-3) [\[SWS\\_LinIf\\_00469\]](#page-86-9)

[\[SWS\\_LinIf\\_00198\]](#page-89-1) [\[SWS\\_LinIf\\_00350\]](#page-105-1)

[\[SWS\\_LinIf\\_00198\]](#page-89-1) [\[SWS\\_LinIf\\_00350\]](#page-105-1)

[\[SWS\\_LinIf\\_00033\]](#page-35-0) [\[SWS\\_LinIf\\_00128\]](#page-39-0) [\[SWS\\_LinIf\\_00734\]](#page-36-1) [\[SWS\\_LinIf\\_00741\]](#page-42-0) [\[SWS\\_LinIf\\_00890\]](#page-35-1) [\[SWS\\_LinIf\\_00891\]](#page-36-2) [\[SWS\\_LinIf\\_00895\]](#page-40-1) [\[SWS\\_LinIf\\_00900\]](#page-43-0)

[\[SWS\\_LinIf\\_00028\]](#page-46-0) [\[SWS\\_LinIf\\_00384\]](#page-118-1)

[\[SWS\\_LinIf\\_00033\]](#page-35-0) [\[SWS\\_LinIf\\_00128\]](#page-39-0) [\[SWS\\_LinIf\\_00734\]](#page-36-1) [\[SWS\\_LinIf\\_00741\]](#page-42-0) [\[SWS\\_LinIf\\_00890\]](#page-35-1) [\[SWS\\_LinIf\\_00891\]](#page-36-2) [\[SWS\\_LinIf\\_00895\]](#page-40-1) [\[SWS\\_LinIf\\_00900\]](#page-43-0)

[\[SWS\\_LinIf\\_00248\]](#page-29-5)

[\[SWS\\_LinIf\\_00376\]](#page-81-3)

[\[SWS\\_LinIf\\_00376\]](#page-81-3)

[\[SWS\\_LinIf\\_00248\]](#page-29-5)

[\[SWS\\_LinIf\\_00378\]](#page-111-3)

[\[SWS\\_LinIf\\_00205\]](#page-94-2)

[\[SWS\\_LinIf\\_00204\]](#page-93-1)

[\[SWS\\_LinIf\\_00062\]](#page-66-1)

[\[SWS\\_LinIf\\_00350\]](#page-105-1)

[\[SWS\\_LinIf\\_00393\]](#page-46-1)

[\[SWS\\_LinIf\\_00386\]](#page-29-4)

[\[SWS\\_LinIf\\_00384\]](#page-118-1)

[\[SWS\\_LinIf\\_00459\]](#page-55-0)

[\[SWS\\_LinIf\\_00384\]](#page-118-1)

4

**Requirement Description Satisfied by**

instances of BSW modules shall be

configuration structure as single

initialized shall be configurable

template shall provide means to model the defined trigger conditions

<span id="page-26-11"></span>**[SRS\_BSW\_00452]** Classification of runtime errors [\[SWS\\_LinIf\\_00729\]](#page-81-4)

errors shall follow a naming rule

shall be applicable for LIN master

upper layer about wake-up events

shall support half-duplex physical

Schedule Table Handler for LIN

to retrieve transmit / receive

successful data transfer for LIN

to sleep-mode, this channel shall go

5

27 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

back to the running mode

function per channel

<span id="page-26-8"></span>**[SRS\_Lin\_01544]** Errors shall be handled [\[SWS\\_LinIf\\_00079\]](#page-76-1) [\[SWS\\_LinIf\\_00651\]](#page-76-2)

LIN bus to sleep-mode.

an API for initialization.

API to wake-up a LIN channel cluster

API for RX/TX notifications.

of schedulable objects

<span id="page-26-12"></span>**[SRS\_BSW\_00413]** An index-based accessing of the

done

<span id="page-26-13"></span>**[SRS\_BSW\_00416]** The sequence of modules to be

<span id="page-26-0"></span>**[SRS\_BSW\_00425]** The BSW module description

<span id="page-26-9"></span>**[SRS\_BSW\_00480]** Null pointer errors shall follow a naming rule

<span id="page-26-10"></span>**[SRS\_BSW\_00481]** Invalid configuration set selection

<span id="page-26-3"></span>**[SRS\_Lin\_01502]** The LIN Interface shall support an

<span id="page-26-1"></span>**[SRS\_Lin\_01504]** The usage of AUTOSAR architecture

nodes

<span id="page-26-18"></span>**[SRS\_Lin\_01514]** The LIN Interface shall inform an

<span id="page-26-16"></span>**[SRS\_Lin\_01515]** The LIN Interface shall provide an

<span id="page-26-15"></span>**[SRS\_Lin\_01523]** There shall be an API call to set the

<span id="page-26-7"></span>**[SRS\_Lin\_01534]** The AUTOSAR LIN Transport Layer

connections.

master nodes.

or more LIN Drivers.

<span id="page-26-17"></span>**[SRS\_Lin\_01540]** The LIN Transport Layer shall provide

<span id="page-26-5"></span>**[SRS\_Lin\_01546]** The LIN Interface shall contain a

<span id="page-26-2"></span>**[SRS\_Lin\_01551]** One LIN Interface shall support one

<span id="page-26-20"></span>**[SRS\_Lin\_01555]** The LIN driver shall have an interface

<span id="page-26-4"></span>**[SRS\_Lin\_01558]** The LIN Interface shall check for

<span id="page-26-6"></span>**[SRS\_Lin\_01560]** If a wakeup occurs during transition

<span id="page-26-19"></span>**[SRS\_Lin\_01561]** The LIN Interface shall define a main

notifications.

master nodes

<span id="page-26-14"></span>**[SRS\_BSW\_00414]** Init functions shall have a pointer to a

parameter

[\[SWS\\_LinIf\\_00078\]](#page-74-1) [\[SWS\\_LinIf\\_00202\]](#page-92-0) [\[SWS\\_LinIf\\_00495\]](#page-47-1) [\[SWS\\_LinIf\\_00619\]](#page-78-0) [\[SWS\\_LinIf\\_00623\]](#page-79-0) [\[SWS\\_LinIf\\_00658\]](#page-71-0) [\[SWS\\_LinIf\\_00662\]](#page-71-1) [\[SWS\\_LinIf\\_00666\]](#page-77-1) [\[SWS\\_LinIf\\_00702\]](#page-107-0) [\[SWS\\_LinIf\\_00877\]](#page-78-1) [\[SWS\\_LinIf\\_00878\]](#page-108-2) [\[SWS\\_LinIf\\_00879\]](#page-75-0)

[\[SWS\\_LinIf\\_00201\]](#page-90-3) [\[SWS\\_LinIf\\_00730\]](#page-31-1) [\[SWS\\_LinIf\\_00731\]](#page-31-2) [\[SWS\\_LinIf\\_00732\]](#page-31-3)

[\[SWS\\_LinIf\\_00198\]](#page-89-1)

[\[SWS\\_LinIf\\_00314\]](#page-66-2)

[\[SWS\\_LinIf\\_00248\]](#page-29-5)

[\[SWS\\_LinIf\\_00248\]](#page-29-5)

[\[SWS\\_LinIf\\_00313\]](#page-66-3)

[\[SWS\\_LinIf\\_00544\]](#page-96-1)

[\[SWS\\_LinIf\\_00544\]](#page-96-1)

[\[SWS\\_LinIf\\_00544\]](#page-96-1)

[\[SWS\\_LinIf\\_00545\]](#page-97-1)

[\[SWS\\_LinIf\\_00547\]](#page-98-1)

[\[SWS\\_LinIf\\_00550\]](#page-99-1)

[\[SWS\\_LinIf\\_00401\]](#page-59-2)

[\[SWS\\_LinIf\\_00062\]](#page-66-1)

[\[SWS\\_LinIf\\_00623\]](#page-79-0)

[\[SWS\\_LinIf\\_00813\]](#page-62-3)

[\[SWS\\_LinIf\\_00617\]](#page-78-2) [\[SWS\\_LinIf\\_00621\]](#page-78-3)

[\[SWS\\_LinIf\\_00810\]](#page-62-1) [\[SWS\\_LinIf\\_00811\]](#page-62-2)

[\[SWS\\_LinIf\\_00763\]](#page-57-3) [\[SWS\\_LinIf\\_00764\]](#page-58-2)

4

**Requirement Description Satisfied by**

available for LIN master nodes.

initialization of each LIN channel

instance of the TP for each channel

be reused as far as possible

shall be based on the Diagnostic Transport Layer for ISO 17987.

support an API to send the addressed transceiver into its Standby mode.

support an API to send the addressed transceiver into its Sleep mode.

support an API to send the addressed transceiver into its Normal mode.

support an API to read out the current operation mode.

support an API to read out the the reason of the last wakeup.

support an API to enable and disable the wakeup notification for each bus

shall only be done via defined schedule table(s) in master nodes.

shall support the transmission of functional requests at any time for

timeouts shall be statically configurable for each connection.

configuration and identification services for slave nodes.

setting and clearing of the response error signal for LIN slave nodes.

5

28 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

<span id="page-27-3"></span>**[SRS\_Lin\_01564]** A Schedule Table Manager shall be

<span id="page-27-11"></span>**[SRS\_Lin\_01569]** The LIN Interface shall support

<span id="page-27-8"></span>**[SRS\_Lin\_01574]** It shall be possible to have one

<span id="page-27-0"></span>**[SRS\_Lin\_01576]** The ISO 17987 specifications shall

<span id="page-27-1"></span>**[SRS\_Lin\_01577]** It shall be compatible to LIN protocol specification

<span id="page-27-7"></span>**[SRS\_Lin\_01579]** The AUTOSAR LIN Transport Layer

<span id="page-27-12"></span>**[SRS\_Lin\_01584]** The bus transceiver driver shall

<span id="page-27-13"></span>**[SRS\_Lin\_01585]** The bus transceiver driver shall

<span id="page-27-14"></span>**[SRS\_Lin\_01586]** The bus transceiver driver shall

<span id="page-27-15"></span>**[SRS\_Lin\_01587]** The LIN Transceiver Driver shall

<span id="page-27-16"></span>**[SRS\_Lin\_01588]** The LIN Transceiver Driver shall

<span id="page-27-17"></span>**[SRS\_Lin\_01589]** The bus transceiver driver shall

separately.

<span id="page-27-5"></span>**[SRS\_Lin\_01590]** The node configuration of LIN slaves

<span id="page-27-9"></span>**[SRS\_Lin\_01592]** The AUTOSAR LIN Transport Layer

<span id="page-27-10"></span>**[SRS\_Lin\_01593]** The value of LIN Transport protocol

<span id="page-27-6"></span>**[SRS\_Lin\_01594]** LIN slave shall support the node

<span id="page-27-4"></span>**[SRS\_Lin\_01595]** The LIN Interface shall support the

master nodes.

separately

<span id="page-27-2"></span>**[SRS\_Lin\_01571]** Transmission request service shall be provided

[\[SWS\\_LinIf\\_00751\]](#page-53-1) [\[SWS\\_LinIf\\_00755\]](#page-54-2)

[\[SWS\\_LinIf\\_00893\]](#page-39-1) [\[SWS\\_LinIf\\_00894\]](#page-39-2) [\[SWS\\_LinIf\\_00895\]](#page-40-1) [\[SWS\\_LinIf\\_00896\]](#page-40-2) [\[SWS\\_LinIf\\_00897\]](#page-41-0) [\[SWS\\_LinIf\\_00898\]](#page-42-1) [\[SWS\\_LinIf\\_00899\]](#page-42-2) [\[SWS\\_LinIf\\_00900\]](#page-43-0)

[\[SWS\\_LinIf\\_00901\]](#page-43-1)

4

**Table 6.1: Requirements Tracing**

29 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

**Requirement Description Satisfied by**

idle condition observation for slave

<span id="page-28-0"></span>**[SRS\_Lin\_01599]** LinIf Forwarding of L-PDUs to LSduR [\[SWS\\_LinIf\\_00890\]](#page-35-1) [\[SWS\\_LinIf\\_00891\]](#page-36-2)

<span id="page-28-1"></span>**[SRS\_Lin\_01596]** The LIN Interface shall provide bus

nodes.

<span id="page-29-0"></span>**7 Functional specification**

node and the LIN Interface node will be equal.

*Upstream requirements:* [SRS\\_BSW\\_00328,](#page-25-1) [SRS\\_Lin\\_01551](#page-26-2)

ISO 17987 specifications [\[1\]](#page-16-2). The existing frame types are:

<span id="page-29-3"></span>• Unconditional frame [\(Section](#page-30-0) [7.1.1.1\)](#page-30-0)

• [Sporadic frame](#page-15-3) [\(Section](#page-31-0) [7.1.1.3\)](#page-31-0)

<span id="page-29-6"></span>• Event-triggered frame [\(Section](#page-30-1) [7.1.1.2\)](#page-30-1)

dThe LIN Interface shall be able to handle one or more LIN channels.c

parts will be made here.

<span id="page-29-5"></span>**[SWS\_LinIf\_00248]**

LIN nodes can be reused.c

<span id="page-29-1"></span>**7.1 Frame Transfer**

<span id="page-29-2"></span>**7.1.1 Frame types**

ments to suite the LIN Interface.

<span id="page-29-4"></span>**[SWS\_LinIf\_00386]**

specifications.c

It is not required to reinvent the requirements already specified in the ISO 17987 specifications [\[1\]](#page-16-2). However, there are specific details for AUTOSAR and parts that need to be specified since they are not specified enough or are missing. Specification of these

The LIN Interface shall support the behavior of master and slave in the ISO 17987 specifications. The following requirements are the base requirements and the rest of

*Upstream requirements:* [SRS\\_BSW\\_00425,](#page-26-0) [SRS\\_Lin\\_01576,](#page-27-0) [SRS\\_Lin\\_01504,](#page-26-1) [SRS\\_Lin\\_01577](#page-27-1)

dThe LIN Interface shall support the behavior of the master and slave in the ISO 17987

The requirement above basically means that the communication from a ISO 17987

**[SWS\_LinIf\_00249]** dThe LIN Interface shall realize the LIN behavior so that existing

All the functionality of the Protocol Specification in the ISO 17987 specifications [\[1\]](#page-16-2) is used. Some parts of the specification need some clarification and additional require-

The following requirements apply to the different frame types that are specified in the

30 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

the requirements in this chapter are refinements of these base requirements.

• Diagnostic frames [MRF](#page-14-6) and [SRF](#page-14-2) [\(Section](#page-32-0) [7.1.1.4\)](#page-32-0)

[7.1.2](#page-33-1) ["Frame reception"](#page-33-1) and [Section](#page-38-0) [7.1.3](#page-38-0) ["Frame transmission"](#page-38-0).

The actual transmission/reception of the different frames is detailed in the [Section](#page-33-1)

This is the normal frame type that is used in LIN clusters. Its transportation on the bus

[Event-triggered frames](#page-29-6) are used to enable sporadic transmission from slaves.

The requirements differentiates between master and slaves nodes depending on the

Since more than one slave may respond to an [Event-triggered frame](#page-29-6) header, a collision may occur. The transmitting slaves shall detect this and withdraw from

<span id="page-30-5"></span>**[SWS\_LinIf\_00588]** dIf a collision occurs in an [Event-triggered frame](#page-29-6) response, then the LIN Interface shall switch to the corresponding collision resolving schedule

<span id="page-30-4"></span>**[SWS\_LinIf\_00176]** dThe LIN Interface shall switch to the given collision resolving schedule table at the end of the current frame slot after a collision has been detected.c

**[SWS\_LinIf\_00519]** dThe collision resolving schedule table is given by the LIN Interface configuration (configuration parameter [LinIfCollisionResolvingRef](#page-177-2)).c

31 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

The normal usage for this type of frame is in non-time-critical functions.

**7.1.1.2.1 Event-triggered frame in master nodes**

This section is only applicable to LIN master nodes.

<span id="page-30-3"></span>**7.1.1.2.2 Event-triggered frame in slave nodes**

This section is only applicable to LIN slave nodes.

<span id="page-30-2"></span>• Reserved frames [\(Section](#page-33-0) [7.1.1.5\)](#page-33-0)

<span id="page-30-0"></span>**7.1.1.1 Unconditional frame**

strictly follows the schedule table.

<span id="page-30-1"></span>**7.1.1.2 Event-triggered frame**

realized node type.

communication.

table.c

Upper layers decide the transmission of the response of an [Event-triggered](#page-29-6) [frame](#page-29-6). Therefore, an API call must be available to set the [Event-triggered frame](#page-29-6)

dThe LIN Interface shall maintain a flag to keep the transfer state of each [Event-](#page-29-6)

The first data byte of the [Unconditional frame](#page-29-3) response allocated to an [Event-](#page-29-6)

dIf the header of an [Event-triggered frame](#page-29-6) is received and the associated response is pending, the LIN Interface shall transmit the [PID](#page-14-7) of the [Unconditional](#page-29-3) [frame](#page-29-3) in the first byte of the response data. The payload of the [Unconditional](#page-29-3)

dThe LIN Interface shall clear the pending flag of an [Event-triggered frame](#page-29-6) response once it has been transmitted successfully. This applies also to the case if the

This section is only applicable to LIN master nodes. From a LIN slave point of view, a received [Sporadic frame](#page-15-3) does not differ from a received [Unconditional frame](#page-29-3).

The ISO 17987 specifications [\[1\]](#page-16-2) define a [Sporadic frame](#page-15-3). A more precise definition

• [Sporadic slot](#page-15-2) – This is a placeholder for the [Sporadic frames](#page-15-3). The rea-

• [Sporadic frame](#page-15-3) – This is one of the [Unconditional frame](#page-29-3) that are at-

**[SWS\_LinIf\_00012]** dThe master shall be the only allowed transmitter of a [Sporadic](#page-15-3)

32 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

response is successfully transmitted as an [Unconditional frame](#page-29-3).c

[-triggered frame](#page-29-6) response (defined in the ISO 17987 specifications [\[1\]](#page-16-2)).c

[-triggered frame](#page-29-6) is reserved for the [PID](#page-14-7) of the [Unconditional frame](#page-29-3).

response pending for transmission.

*Upstream requirements:* [SRS\\_Lin\\_01571](#page-27-2)

*Upstream requirements:* [SRS\\_Lin\\_01571](#page-27-2)

*Upstream requirements:* [SRS\\_Lin\\_01571](#page-27-2)

<span id="page-31-0"></span>**7.1.1.3 Sporadic frame (Master only)**

of the [Sporadic frames](#page-15-3) is needed here:

tached to a [Sporadic slot](#page-15-2).

[frame](#page-15-3) (defined in the ISO 17987 specifications).c

son to name it "slot" is that it has no LIN frame ID.

[frame](#page-29-3) response shall be transmitted in the following bytes.c

<span id="page-31-1"></span>**[SWS\_LinIf\_00730]**

<span id="page-31-2"></span>**[SWS\_LinIf\_00731]**

<span id="page-31-3"></span>**[SWS\_LinIf\_00732]**

**[SWS\_LinIf\_00436]** dOnly a [Sporadic frame](#page-15-3) shall allocate a [Sporadic slot](#page-15-2) (de-

Upper layers decide the transmission of a [Sporadic frame](#page-15-3). Therefore, an API call

**[SWS\_LinIf\_00470]** dThe LIN Interface shall flag the specific [Sporadic frame](#page-15-3) (de-

**[SWS\_LinIf\_00471]** dThe LIN Interface shall transmit the specific [Sporadic frame](#page-15-3) (defined in the ISO 17987 specifications) in the associated [Sporadic slot](#page-15-2) according

The priority of the [Sporadic frames](#page-15-3) is the order in which the [Sporadic frames](#page-15-3)

**[SWS\_LinIf\_00014]** dThe priority of [Sporadic frames](#page-15-3) (defined in the ISO 17987 specifications) allocated to the same schedule slot is defined by the configuration pa-

The Master Request Frame ([MRF](#page-14-6)) and Slave Response Frame ([SRF](#page-14-2)) are frames with a fixed ID that are used for transportation of ISO 17987 node configuration services and

The ISO 17987 specifications [\[1\]](#page-16-2) are vague in specifying when [MRF](#page-14-6) and [SRF](#page-14-2) are to be transported and when the corresponding schedule entry is due. The LIN Interface processes the schedule (Schedule Table Manager) and therefore knows when a TP

**[SWS\_LinIf\_00066]** dThe LIN Interface shall send an [MRF](#page-14-6) if there is an ongoing TP

Note that also the node configuration mechanism uses the [MRF](#page-14-6) but above requirement does only apply when the [MRF](#page-14-6) is encountered in the schedule table. The node config-

33 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

transmission is ongoing. Therefore, the following requirement can be stated:

transmission, when a schedule entry is due, and there is data to be sent.c

are listed in the [LDF](#page-14-8). The priority mechanism of the [LDF](#page-14-8) is not applicable here.

must be available to set the [Sporadic frame](#page-15-3) pending for transmission.

fined in the ISO 17987 specifications).c

fined in the ISO 17987 specifications) for transfer.c

to the priority of the [Sporadic frames](#page-15-3).c

rameter [LinIfFramePriority](#page-170-0).c

TP messages.

<span id="page-32-0"></span>**7.1.1.4 Diagnostic Frames [MRF](#page-14-6) and [SRF](#page-14-2)**

**7.1.1.4.1 Diagnostic Frames [MRF](#page-14-6) and [SRF](#page-14-2) (Master only)**

uration shall have special schedule entries as seen below.

For the slave response frame, the master node sends only the header. Generally, it is always sent because the master cannot know whether the slave has anything to send in the response part of the frame. An exception to that is the case when the master node wishes to prevent reception of such a frame during a TP frame sequence because

**[SWS\_LinIf\_00023]** dThe LIN Interface shall always send an [SRF](#page-14-2) header when a schedule entry is due except if the TP indicates that the upper layer is temporarily

The LIN Interface module does not support transmission of [Reserved frames](#page-30-2).

Note: The ISO 17987 specifications [\[1\]](#page-16-2) do not allow [Reserved frames](#page-30-2) (not allowed

The LIN master controls the schedules and therefore initiates all frames on the bus.

The requirements in this section are applicable to all received frame types that are received by the master if scheduled and pending for transportation (e.g. a schedule

**[SWS\_LinIf\_00419]** dThe LIN Interface shall call the function [Lin\\_SendFrame](#page-119-3) of the

The LIN Driver will automatically be set to reception state after the header is transmit-

34 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

LIN Driver module when a new schedule entry for a frame reception is due.c

there is no buffer to store them.

unable to provide a receive buffer.c

<span id="page-33-0"></span>**7.1.1.5 Reserved frames**

since LIN 2.1 [\[3\]](#page-16-4)).

**7.1.2.1.1 Header**

**7.1.2.1.2 Response**

ted.

<span id="page-33-1"></span>**7.1.2 Frame reception**

<span id="page-33-2"></span>**7.1.2.1 Frame reception in master nodes**

This section is only applicable to LIN master nodes.

entry with an [SRF](#page-14-2) can be silent or pending for transportation).

**[SWS\_LinIf\_00030]** dThe LIN Interface shall determine the status of the LIN Driver module by calling the function [Lin\\_GetStatus](#page-119-8) earliest after the maximum frame

It is up to the LIN Interface module's implementer to find an efficient way to determine the status check of the LIN Driver. The normal implementation would be that the status is checked within each [LinIf\\_MainFunction\\_<LinIfChannel.ShortName>](#page-118-2) function call after the maximum frame length has passed. In this case, the frame transmission is still going on (busy). Therefore the status determination shall be checked again within the next [LinIf\\_MainFunction\\_<LinIfChannel.ShortName>](#page-118-2) function call (if the current [LinIf\\_MainFunction\\_<LinIfChannel.ShortName>](#page-118-2) does

The [Figure](#page-34-0) [7.1](#page-34-0) shows an example of how the frame transmission is initiated and con-

<span id="page-34-0"></span>**Figure 7.1: [Lin\\_GetStatus](#page-119-8) call example**

When the status from the function [Lin\\_GetStatus](#page-119-8) is returned and a frame is re-

**[SWS\_LinIf\_00873]** dIf Bus Mirroring is enabled globally (configuration parameter [LinIfBusMirroringSupported](#page-151-0)) and has been activated with a call to [LinIf\\_-](#page-112-4) [EnableBusMirroring\(\)](#page-112-4) for a LIN channel, the LIN Interface shall call [Mirror\\_-](#page-119-9) [ReportLinFrame\(\)](#page-119-9) each time after reading the LIN Driver's status for an Rx slot on that channel, providing the received data when the status is [LIN\\_RX\\_OK](#page-86-10), and otherwise

35 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

ceived, the following interpretation for different types of frames takes place:

length and latest when the next schedule entry is due.c

<span id="page-34-1"></span>**7.1.2.1.3 Status check**

not start a new frame, of course).

firmed on the bus.

a NULL pointer.c

<span id="page-35-0"></span>**[SWS\_LinIf\_00033]**

**master nodes**

[frame](#page-29-6) header.

[frame](#page-29-3).c

[Slave-to-slave](#page-15-0) frames.

*Status:* OBSOLETE *Use instead:* [SWS\\_LinIf\\_00890](#page-35-1)

*Status:* DRAFT

*Upstream requirements:* [SRS\\_Lin\\_01502,](#page-26-3) [SRS\\_Lin\\_01558](#page-26-4)

LIN Interface shall not consider the status as an error.c

the LIN Interface shall not consider this status as an error.c

dThe LIN Interface shall invoke <User\_RxIndication> with the received data only

<span id="page-35-1"></span>**[SWS\_LinIf\_00890] Limitation on invocation of [LSduR\\_LinIfRxIndication](#page-119-10) in**

dThe LIN Interface shall invoke [LSduR\\_LinIfRxIndication](#page-119-10) with the received data only when LIN Interface determines the LIN Driver module's status is [LIN\\_RX\\_OK](#page-86-10).c

**[SWS\_LinIf\_00259]** dWhen the LIN Interface is receiving an [Event-triggered](#page-29-6) [frame](#page-29-6) and the LIN Driver module's status is [LIN\\_RX\\_BUSY](#page-86-11) or [LIN\\_RX\\_ERROR](#page-86-12), the

This is considered that a collision may occur, which is handled as described in [Section](#page-30-1) [7.1.1.2.](#page-30-1) The following shall apply, if none of the slave reply on the [Event-triggered](#page-29-6)

**[SWS\_LinIf\_00258]** dWhen the LIN Interface has received an [Event-triggered](#page-29-6) [frame](#page-29-6) and determined the LIN Driver module's status to be [LIN\\_RX\\_NO\\_RESPONSE](#page-86-13),

**[SWS\_LinIf\_00254]** dWhen the LIN Interface has determined the LIN Driver module's status as [LIN\\_RX\\_BUSY](#page-86-11) or [LIN\\_RX\\_ERROR](#page-86-12), the LIN Interface shall consider the received frame as lost. Therefore, the LIN Interface shall report the runtime error code [LINIF\\_E\\_RESPONSE](#page-81-5) to the Default Error Tracer, if this frame is an [Unconditional](#page-29-3)

**[SWS\_LinIf\_00466]** dWhen the LIN Interface has determined the LIN Driver module's status as [LIN\\_RX\\_NO\\_RESPONSE](#page-86-13), the LIN Interface shall consider the expected frame as lost. Therefore, the LIN Interface shall report the runtime error code [LINIF\\_E\\_-](#page-81-5) [RESPONSE](#page-81-5) to the Default Error Tracer, if this frame is an [Unconditional frame](#page-29-3).c

If there is disturbance on the bus, the LIN Interface may have problems sending out the header. The philosophy of the ISO 17987 specifications [\[1\]](#page-16-2) in this case is not reporting the error to upper layers. The same behavior applies also for transmitted and

36 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

when LIN Interface determines the LIN Driver module's status is [LIN\\_RX\\_OK](#page-86-10).c

*Upstream requirements:* [SRS\\_Lin\\_01502,](#page-26-3) [SRS\\_Lin\\_01558,](#page-26-4) [SRS\\_Lin\\_01599](#page-28-0)

<span id="page-36-0"></span>**7.1.2.2 Frame reception in slave nodes**

function [LinIf\\_HeaderIndication](#page-113-1).

[7.6.3.](#page-65-0)

<span id="page-36-3"></span>**7.1.2.2.1 Header**

<span id="page-36-4"></span>**7.1.2.2.2 Response**

<span id="page-36-1"></span>**[SWS\_LinIf\_00734]**

**slave nodes**

*Status:* OBSOLETE *Use instead:* [SWS\\_LinIf\\_00891](#page-36-2)

*Status:* DRAFT

*Upstream requirements:* [SRS\\_Lin\\_01502,](#page-26-3) [SRS\\_Lin\\_01558](#page-26-4)

This section is only applicable to LIN slave nodes.

The LIN slave has no knowledge about the scheduling of the LIN master, it solely reacts to received LIN headers reported by the LIN Driver with the header indication callback

The requirements in this section are applicable to all frame types that are received by the slave. An exception is the [MRF](#page-14-6) for which only the header handling in [Section](#page-36-3) [7.1.2.2.1](#page-36-3) applies, but the response handling is described in [Section](#page-61-0) [7.6.2](#page-61-0) and [Section](#page-65-0)

**[SWS\_LinIf\_00733]** dIf the PID of a received header is evaluated and belongs to a configured receive frame, before returning from the callback [LinIf\\_HeaderIndica](#page-113-1)[tion](#page-113-1) the LIN Interface shall set the [PduPtr](#page-113-2)->[Cs](#page-86-14) and [PduPtr](#page-113-2)->[Dl](#page-86-15) to the configured

The completion of each response reception is notified to the LIN Interface. The LIN Driver indicates a successfully received response to the LIN Interface with the response indication callback function [LinIf\\_RxIndication](#page-114-1) and an unsuccessful response with the error indication callback function [LinIf\\_LinErrorIndication](#page-117-1).

dIf the function [LinIf\\_RxIndication](#page-114-1) is called, the LIN Interface shall invoke

<span id="page-36-2"></span>**[SWS\_LinIf\_00891] Invocation of [LSduR\\_LinIfRxIndication](#page-119-10) for Response in**

dIf the function [LinIf\\_RxIndication](#page-114-1) is called, the LIN Interface shall invoke [LS-](#page-119-10)

37 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

<User\_RxIndication> with the received data and payload length.c

*Upstream requirements:* [SRS\\_Lin\\_01502,](#page-26-3) [SRS\\_Lin\\_01558,](#page-26-4) [SRS\\_Lin\\_01599](#page-28-0)

[duR\\_LinIfRxIndication](#page-119-10) with the received data and payload length.c

values and shall set the [PduPtr](#page-113-2)->[Drc](#page-86-16) to [LIN\\_FRAMERESPONSE\\_RX](#page-86-17).c

**[SWS\_LinIf\_00838]** dIf Bus Mirroring is enabled globally (configuration parameter [LinIfBusMirroringSupported](#page-151-0)) and has been activated with a call to [LinIf\\_-](#page-112-4) [EnableBusMirroring\(\)](#page-112-4) for a LIN channel, the LIN Interface shall call [Mirror\\_Re](#page-119-9)[portLinFrame\(\)](#page-119-9) each time [LinIf\\_RxIndication](#page-114-1) is called on that channel, with

**[SWS\_LinIf\_00735]** dIf the function [LinIf\\_LinErrorIndication](#page-117-1) is called, the LIN Interface shall consider the response as lost. Therefore, the LIN Interface shall report the runtime error code [LINIF\\_E\\_RESPONSE](#page-81-5) to the Default Error Tracer unless the

<span id="page-37-2"></span>**[SWS\_LinIf\_00736]** dIf the reported error is of type [LIN\\_ERR\\_RESP\\_STOPBIT](#page-86-19), [LIN\\_-](#page-86-20) [ERR\\_RESP\\_CHKSUM](#page-86-20), [LIN\\_ERR\\_RESP\\_DATABIT](#page-86-21) or [LIN\\_ERR\\_INC\\_RESP](#page-86-22), the LIN In-

**[SWS\_LinIf\_00846]** dIf [LinIf\\_HeaderIndication](#page-113-1) is called while the indication of a response reception is expected, the LIN Interface shall consider the received frame as lost. Therefore, the LIN Interface shall report the runtime error code [LINIF\\_E\\_-](#page-81-5) [RESPONSE](#page-81-5) to the Default Error Tracer. Afterwards, the received LIN Header shall be

<span id="page-37-0"></span>**[SWS\_LinIf\_00869]** dIf Bus Mirroring is enabled globally (configuration parameter [LinIfBusMirroringSupported](#page-151-0)) and has been activated with a call to [LinIf\\_-](#page-112-4) [EnableBusMirroring\(\)](#page-112-4) for a LIN channel, the LIN Interface shall call [Mirror\\_Re](#page-119-9)[portLinFrame\(\)](#page-119-9) each time [LinIf\\_LinErrorIndication](#page-117-1) is called on that channel with any error code of [LinIf\\_LinErrorIndication](#page-117-1) other than [LIN\\_ERR\\_-](#page-86-18) [HEADER](#page-86-18), providing the error status code and a NULL pointer for the frame content.c

<span id="page-37-1"></span>**[SWS\_LinIf\_00870]** dThe LIN Interface shall translate the error code reported by [LinIf\\_LinErrorIndication](#page-117-1) to an error code of [Lin\\_StatusType](#page-86-23) before calling [Mirror\\_ReportLinFrame\(\)](#page-119-9). The error code [LIN\\_ERR\\_RESP\\_STOPBIT](#page-86-19) shall be mapped [LIN\\_TX\\_ERROR](#page-86-24) or [LIN\\_RX\\_ERROR](#page-86-12), depending on the direction of the current frame. The error codes [LIN\\_ERR\\_RESP\\_CHKSUM](#page-86-20) and [LIN\\_ERR\\_INC\\_RESP](#page-86-22) shall be mapped to [LIN\\_RX\\_ERROR](#page-86-12). The error code [LIN\\_ERR\\_NO\\_RESP](#page-86-25) shall be mapped to [LIN\\_RX\\_NO\\_RESPONSE](#page-86-13). The error code [LIN\\_ERR\\_RESP\\_DATABIT](#page-86-21) shall be mapped

Rationale: [Mirror\\_ReportLinFrame\(\)](#page-119-9) expects a [Lin\\_StatusType](#page-86-23) parameter.

38 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

status code [LIN\\_RX\\_OK](#page-86-10) and a pointer to the received data.c

processed.c

to [LIN\\_TX\\_ERROR](#page-86-24).c

error code of [LinIf\\_LinErrorIndication](#page-117-1) is [LIN\\_ERR\\_HEADER](#page-86-18).c

terface shall set the [response\\_error](#page-57-2) signal (see [\[SWS\\_LinIf\\_00764\]](#page-58-2)).c

<span id="page-38-0"></span>**7.1.3 Frame transmission**

<span id="page-38-1"></span>**7.1.3.1 Frame transmission in master nodes**

[Name>](#page-118-2) when a new schedule entry is due.

may be pending for transportation or silent).

schedule entry for a frame transmission is due.c

schedule entry for a frame transmission is due.c

**7.1.3.1.1 Header and response**

<span id="page-38-3"></span>**[SWS\_LinIf\_00225]**

**nodes**

*Status:* DRAFT

<span id="page-38-4"></span>**[SWS\_LinIf\_00226]**

*Status:* OBSOLETE *Use instead:* [SWS\\_LinIf\\_00893](#page-39-1)

*Status:* OBSOLETE *Use instead:* [SWS\\_LinIf\\_00892](#page-38-2)

This section is only applicable to LIN master nodes.

A LIN frame is transmitted in the [LinIf\\_MainFunction\\_<LinIfChannel.Short-](#page-118-2)

The requirements in this section are applicable to all frame types that are transmitted by the master if scheduled and pending for transportation (e.g. an [Unconditional](#page-29-3) [frame](#page-29-3) that is scheduled is always pending for transportation, a [Sporadic frame](#page-15-3) slot

dThe LIN Interface shall call the function <User\_TriggerTransmit> with the PduInfoPtr pointer containing data buffer ([SduDataPtr](#page-86-26)) and buffer length ([Sdu-](#page-86-27)[Length](#page-86-27)) to get the data part of the frame (data in the LIN frame response) when a

<span id="page-38-2"></span>**[SWS\_LinIf\_00892] Invocation of [LSduR\\_LinIfTriggerTransmit](#page-119-11) in master**

dThe LIN Interface shall call the function [LSduR\\_LinIfTriggerTransmit](#page-119-11) with the [PduInfoPtr](#page-119-12) pointer containing data buffer ([SduDataPtr](#page-86-26)) and buffer length ([Sdu-](#page-86-27)[Length](#page-86-27)) to get the data part of the frame (data in the LIN frame response) when a

dAfter getting the data part of the frame (when the function <User\_TriggerTransmit> returns [E\\_OK](#page-86-28)), the LIN Interface shall call the LIN Driver module's function [Lin\\_-](#page-119-3)

39 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

[SendFrame](#page-119-3) to provide the LIN Driver a pointer to the data part.c

<span id="page-39-1"></span>**[SWS\_LinIf\_00893] Invocation of [Lin\\_SendFrame](#page-119-3) after successful invocation of**

dAfter getting the data part of the frame (when the function [LSduR\\_LinIfTrigger-](#page-119-11)[Transmit](#page-119-11) returns [E\\_OK](#page-86-28)), the LIN Interface shall call the LIN Driver module's function

dWhen the function <User\_TriggerTransmit> returns [E\\_NOT\\_OK](#page-86-1), the LIN Interface shall not transmit the [Sporadic frame](#page-15-3) or [Unconditional frame](#page-29-3) for which

<span id="page-39-2"></span>**[SWS\_LinIf\_00894] Behavior after failed invocation of [LSduR\\_LinIfTrigger-](#page-119-11)**

dWhen the function [LSduR\\_LinIfTriggerTransmit](#page-119-11) returns [E\\_NOT\\_OK](#page-86-1), the LIN Interface shall not transmit the [Sporadic frame](#page-15-3) or [Unconditional frame](#page-29-3) for which

**[SWS\_LinIf\_00874]** dIf Bus Mirroring is enabled globally (configuration parameter [LinIfBusMirroringSupported](#page-151-0)) and has been activated with a call to [LinIf\\_-](#page-112-4) [EnableBusMirroring\(\)](#page-112-4) for a LIN channel, the LIN Interface shall call [Mirror\\_Re](#page-119-9)[portLinFrame\(\)](#page-119-9) each time after reading the LIN Driver's status for a Tx slot on that channel, providing the transmitted data when the status is [LIN\\_TX\\_OK](#page-86-29), and otherwise

dIf the return code of the function [Lin\\_GetStatus](#page-119-8) is [LIN\\_TX\\_OK](#page-86-29), the LIN Interface

40 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

shall issue a <User\_TxConfirmation> callback with result [E\\_OK](#page-86-28).c

[Lin\\_SendFrame](#page-119-3) to provide the LIN Driver a pointer to the data part.c

**[LSduR\\_LinIfTriggerTransmit](#page-119-11) in master nodes**

*Status:* DRAFT

<span id="page-39-4"></span>**[SWS\_LinIf\_00706]**

*Status:* OBSOLETE *Use instead:* [SWS\\_LinIf\\_00894](#page-39-2)

the data was requested.c

**[Transmit](#page-119-11) in master nodes** *Status:* DRAFT

the data was requested.c

<span id="page-39-3"></span>**7.1.3.1.2 Status check**

a NULL pointer.c

<span id="page-39-0"></span>**[SWS\_LinIf\_00128]**

*Status:* OBSOLETE *Use instead:* [SWS\\_LinIf\\_00895](#page-40-1)

*Upstream requirements:* [SRS\\_Lin\\_01502,](#page-26-3) [SRS\\_Lin\\_01558](#page-26-4)

*Upstream requirements:* [SRS\\_Lin\\_01599](#page-28-0)

*Upstream requirements:* [SRS\\_Lin\\_01599](#page-28-0)

<span id="page-40-1"></span>**[SWS\_LinIf\_00895] Limitation on invocation of [LSduR\\_LinIfTxConfirmation](#page-119-13)**

dIf the return code of the function [Lin\\_GetStatus](#page-119-8) is [LIN\\_TX\\_OK](#page-86-29), the LIN Interface

dIf the return code of the function [Lin\\_GetStatus](#page-119-8) is [LIN\\_TX\\_ERROR](#page-86-24) or [LIN\\_TX\\_-](#page-86-30) [BUSY](#page-86-30), the LIN Interface shall issue a <User\_TxConfirmation> callback with result

<span id="page-40-2"></span>**[SWS\_LinIf\_00896] Invocation of [LSduR\\_LinIfTxConfirmation](#page-119-13) at error or busy**

dIf the return code of the function [Lin\\_GetStatus](#page-119-8) is [LIN\\_TX\\_ERROR](#page-86-24) or [LIN\\_TX\\_-](#page-86-30) [BUSY](#page-86-30), the LIN Interface shall issue a [LSduR\\_LinIfTxConfirmation](#page-119-13) callback with

**[SWS\_LinIf\_00036]** dIf the return code of the function [Lin\\_GetStatus](#page-119-8) is [LIN\\_TX\\_-](#page-86-24) [ERROR](#page-86-24) and any LIN frame transmission is attempted, the LIN Interface shall consider the transmitted frame as lost and report the runtime error code [LINIF\\_E\\_RESPONSE](#page-81-5)

**[SWS\_LinIf\_00465]** dIf, just before a new frame is transmitted, the return code of the function [Lin\\_GetStatus](#page-119-8) is [LIN\\_TX\\_BUSY](#page-86-30), the LIN Interface shall consider the old frame as lost and report the runtime error code [LINIF\\_E\\_RESPONSE](#page-81-5) to the Default

**[SWS\_LinIf\_00463]** dIf the LIN Interface has transmitted a [Sporadic frame](#page-15-3) suc-

Note that [Sporadic frames](#page-15-3) should not be used in combination with a PduR FIFO

41 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

*Upstream requirements:* [SRS\\_Lin\\_01502,](#page-26-3) [SRS\\_Lin\\_01558,](#page-26-4) [SRS\\_Lin\\_01599](#page-28-0)

shall issue a [LSduR\\_LinIfTxConfirmation](#page-119-13) callback with result [E\\_OK](#page-86-28).c

**in master nodes**

<span id="page-40-3"></span>**[SWS\_LinIf\_00728]**

[E\\_NOT\\_OK](#page-86-1).c

result [E\\_NOT\\_OK](#page-86-1).c

Error Tracer.c

*Status:* OBSOLETE *Use instead:* [SWS\\_LinIf\\_00896](#page-40-2)

**conditions in master nodes** *Status:* DRAFT

to the Default Error Tracer.c

([PduRQueueDepth](#page-20-6) > 1).

*Upstream requirements:* [SRS\\_Lin\\_01599](#page-28-0)

cessfully, it shall reset the pending flag.c

<span id="page-40-0"></span>**7.1.3.2 Frame transmission in slave nodes**

This section is only applicable to LIN slave nodes.

*Status:* DRAFT

The LIN slave has no knowledge about the scheduling, it solely reacts to received LIN headers reported by the LIN Driver with the header indication callback function

The requirements in this section are applicable to all frame types that are transmitted by the slave. An exception is the [SRF](#page-14-2) for which only the requirements [\[SWS\\_LinIf\\_00739\]](#page-41-1) and [\[SWS\\_LinIf\\_00743\]](#page-43-2) of this section apply, but the remaining handling is described in [Section](#page-61-0) [7.6.2](#page-61-0) and [Section](#page-65-0) [7.6.3.](#page-65-0) [Event-triggered frames](#page-29-6) have also a special

dIf [LinIf\\_HeaderIndication](#page-113-1) is called and the PID is evaluated and determined as a transmit frame, the LIN Interface shall call the function <User\_TriggerTransmit> with the PduInfoPtr->[SduDataPtr](#page-86-26) set to the buffer provided as [PduPtr](#page-113-2)->[SduPtr](#page-86-31) and PduInfoPtr->[SduLength](#page-86-27) set to the configured length to get the data part of the

<span id="page-41-0"></span>**[SWS\_LinIf\_00897] Invocation of [LSduR\\_LinIfTriggerTransmit](#page-119-11) after Header**

dIf [LinIf\\_HeaderIndication](#page-113-1) is called and the PID is evaluated and determined as a transmit frame, the LIN Interface shall call the function [LSduR\\_LinIfTrigger-](#page-119-11)[Transmit](#page-119-11) with the [PduInfoPtr](#page-119-12)->[SduDataPtr](#page-86-26) set to the buffer provided as [PduPtr](#page-113-2)- >[SduPtr](#page-86-31) and [PduInfoPtr](#page-119-12)->[SduLength](#page-86-27) set to the configured length to get the data

If the frame type is an [Event-triggered frame](#page-29-6), see also [\[SWS\\_LinIf\\_00731\]](#page-31-2).

dAfter getting the data part of the frame (when the function <User\_TriggerTransmit> returns [E\\_OK](#page-86-28) or the [SRF](#page-14-2) data is provided by node configuration handler or transport protocol), before returning from the callback [LinIf\\_HeaderIndication](#page-113-1), the LIN Interface shall set the [PduPtr](#page-113-2)->[Cs](#page-86-14) and [PduPtr](#page-113-2)->[Dl](#page-86-15) to the configured values and

42 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

[LinIf\\_HeaderIndication](#page-113-1).

**7.1.3.2.1 Header**

<span id="page-41-2"></span>**[SWS\_LinIf\_00738]**

*Status:* OBSOLETE *Use instead:* [SWS\\_LinIf\\_00897](#page-41-0)

**indication in slave nodes** *Status:* DRAFT

<span id="page-41-1"></span>**[SWS\_LinIf\_00739]**

*Status:* OBSOLETE *Use instead:* [SWS\\_LinIf\\_00898](#page-42-1)

handling as described in [Section](#page-30-3) [7.1.1.2.2.](#page-30-3)

frame (data in the LIN frame response).c

*Upstream requirements:* [SRS\\_Lin\\_01599](#page-28-0)

part of the frame (data in the LIN frame response).c

shall set the [PduPtr](#page-113-2)->[Drc](#page-86-16) to [LIN\\_FRAMERESPONSE\\_TX](#page-86-32).c

<span id="page-42-1"></span>**[SWS\_LinIf\_00898] Handling of Cs, Dl and Drc in slave nodes**

and shall set the [PduPtr](#page-113-2)->[Drc](#page-86-16) to [LIN\\_FRAMERESPONSE\\_TX](#page-86-32).c

from the callback [LinIf\\_HeaderIndication](#page-113-1).c

from the callback [LinIf\\_HeaderIndication](#page-113-1).c

Rationale: Avoid transmission of invalid data on the bus.

*Upstream requirements:* [SRS\\_Lin\\_01502,](#page-26-3) [SRS\\_Lin\\_01558](#page-26-4)

<User\_TxConfirmation> callback with result [E\\_OK](#page-86-28).c

dAfter getting the data part of the frame (when the function [LSduR\\_LinIfTrigger-](#page-119-11)[Transmit](#page-119-11) returns [E\\_OK](#page-86-28) or the [SRF](#page-14-2) data is provided by node configuration handler or transport protocol), before returning from the callback [LinIf\\_HeaderIndication](#page-113-1), the LIN Interface shall set the [PduPtr](#page-113-2)->[Cs](#page-86-14) and [PduPtr](#page-113-2)->[Dl](#page-86-15) to the configured values

dWhen the function <User\_TriggerTransmit> returns [E\\_NOT\\_OK](#page-86-1), the LIN Interface shall set the [PduPtr](#page-113-2)->[Drc](#page-86-16) to [LIN\\_FRAMERESPONSE\\_IGNORE](#page-86-33) before returning

<span id="page-42-2"></span>**[SWS\_LinIf\_00899] Handling of Drc for failed invocation of [LSduR\\_LinIfTrig-](#page-119-11)**

dWhen the function [LSduR\\_LinIfTriggerTransmit](#page-119-11) returns [E\\_NOT\\_OK](#page-86-1), the LIN Interface shall set the [PduPtr](#page-113-2)->[Drc](#page-86-16) to [LIN\\_FRAMERESPONSE\\_IGNORE](#page-86-33) before returning

The completion of each response transmission is notified to the LIN Interface. The LIN Driver confirms a successfully transmitted response to the LIN Interface with the response confirmation callback function [LinIf\\_TxConfirmation](#page-116-1) and an unsuccessful response with the error indication callback function [LinIf\\_LinErrorIndication](#page-117-1).

dIf the function [LinIf\\_TxConfirmation](#page-116-1) is called, the LIN Interface shall issue a

43 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

*Status:* DRAFT

<span id="page-42-4"></span>**[SWS\_LinIf\_00740]**

*Status:* OBSOLETE *Use instead:* [SWS\\_LinIf\\_00899](#page-42-2)

**[gerTransmit](#page-119-11) in slave nodes** *Status:* DRAFT

<span id="page-42-3"></span>**7.1.3.2.2 Response**

<span id="page-42-0"></span>**[SWS\_LinIf\_00741]**

*Status:* OBSOLETE *Use instead:* [SWS\\_LinIf\\_00900](#page-43-0)

*Upstream requirements:* [SRS\\_Lin\\_01599](#page-28-0)

*Upstream requirements:* [SRS\\_Lin\\_01599](#page-28-0)

<span id="page-43-0"></span>**[SWS\_LinIf\_00900] Invocation of [LSduR\\_LinIfTxConfirmation](#page-119-13) after [LinIf\\_-](#page-116-1)**

dIf the function [LinIf\\_TxConfirmation](#page-116-1) is called, the LIN Interface shall issue a

<span id="page-43-3"></span>**[SWS\_LinIf\_00747]** dIf the function [LinIf\\_TxConfirmation](#page-116-1) is called and the transmitted frame contains the [response\\_error](#page-57-2) signal, the LIN Interface shall clear the

If the frame type is an [Event-triggered frame](#page-29-6) or [Unconditional frame](#page-29-3), con-

**[SWS\_LinIf\_00847]** dIf [LinIf\\_HeaderIndication](#page-113-1) is called while the confirmation of a response transmission is expected, the LIN Interface shall consider the transmitted frame as lost. Therefore, the LIN Interface shall report the runtime error code [LINIF\\_-](#page-81-5) [E\\_RESPONSE](#page-81-5) to the Default Error Tracer. Afterwards, the received LIN Header shall be

**[SWS\_LinIf\_00839]** dIf Bus Mirroring is enabled globally (configuration parameter [LinIfBusMirroringSupported](#page-151-0)) and has been activated with a call to [LinIf\\_-](#page-112-4) [EnableBusMirroring\(\)](#page-112-4) for a LIN channel, the LIN Interface shall call [Mirror\\_-](#page-119-9) [ReportLinFrame\(\)](#page-119-9) each time [LinIf\\_TxConfirmation](#page-116-1) is called on that channel,

dIf the function [LinIf\\_LinErrorIndication](#page-117-1) is called, the LIN Interface shall issue

<span id="page-43-1"></span>**[SWS\_LinIf\_00901] Invocation of [LSduR\\_LinIfTxConfirmation](#page-119-13) after [LinIf\\_-](#page-117-1)**

dIf the function [LinIf\\_LinErrorIndication](#page-117-1) is called, the LIN Interface shall issue

<span id="page-43-2"></span>**[SWS\_LinIf\_00743]** dIf the function [LinIf\\_LinErrorIndication](#page-117-1) is called, the LIN Interface shall consider the transmitted frame as lost and report the runtime error code [LINIF\\_E\\_RESPONSE](#page-81-5) to the Default Error Tracer unless the error code of [LinIf\\_-](#page-117-1)

44 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

with status code [LIN\\_TX\\_OK](#page-86-29) and a pointer to the transmitted data.c

a <User\_TxConfirmation> callback with result [E\\_NOT\\_OK](#page-86-1).c

a [LSduR\\_LinIfTxConfirmation](#page-119-13) callback with result [E\\_NOT\\_OK](#page-86-1).c

*Upstream requirements:* [SRS\\_Lin\\_01502,](#page-26-3) [SRS\\_Lin\\_01558,](#page-26-4) [SRS\\_Lin\\_01599](#page-28-0)

[LSduR\\_LinIfTxConfirmation](#page-119-13) callback with result [E\\_OK](#page-86-28).c

**[TxConfirmation](#page-116-1) in slave nodes** *Status:* DRAFT

[response\\_error](#page-57-2) signal.c

sider also [\[SWS\\_LinIf\\_00732\]](#page-31-3).

processed.c

<span id="page-43-4"></span>**[SWS\_LinIf\_00742]**

*Status:* OBSOLETE *Use instead:* [SWS\\_LinIf\\_00901](#page-43-1)

**[LinErrorIndication](#page-117-1) in slave nodes**

*Upstream requirements:* [SRS\\_Lin\\_01599](#page-28-0)

[LinErrorIndication](#page-117-1) is [LIN\\_ERR\\_HEADER](#page-86-18).c

*Status:* DRAFT

<span id="page-44-5"></span>**[SWS\_LinIf\_00744]** dIf the error reported in [LinIf\\_LinErrorIndication](#page-117-1) is of type [LIN\\_ERR\\_RESP\\_STOPBIT](#page-86-19), [LIN\\_ERR\\_RESP\\_CHKSUM](#page-86-20) or [LIN\\_ERR\\_RESP\\_DATABIT](#page-86-21), the LIN Interface shall set the [response\\_error](#page-57-2) signal (see [\[SWS\\_LinIf\\_00764\]](#page-58-2)).c

See [\[SWS\\_LinIf\\_00869\]](#page-37-0) and [\[SWS\\_LinIf\\_00870\]](#page-37-1) for the reporting to the Bus Mirroring

The third direction of a frame is the [Slave-to-slave](#page-15-0) communication. This is a supported but not recommended way to use the LIN bus. It creates dependencies between

**[SWS\_LinIf\_00416]** dThe LIN Interface shall call the LIN Driver module's function [Lin\\_SendFrame](#page-119-3) when a new schedule entry for a [Slave-to-slave](#page-15-0) communication

**[SWS\_LinIf\_00417]** dThe LIN Interface shall not be involved in the [Slave-to-slave](#page-15-0)

**[SWS\_LinIf\_00418]** dThe LIN Interface shall not check the LIN Driver module's status

The third direction of a frame response is the response of an [Irrelevant frame](#page-15-1).

45 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

after the transportation of the [Slave-to-slave](#page-15-0) communication response.c

<span id="page-44-4"></span>**7.1.5 Irrelevant communication (Slave only)**

This section is only applicable to LIN slave nodes.

communication, in either transmission or reception of the response.c

module when [LinIf\\_LinErrorIndication](#page-117-1) is called.

<span id="page-44-0"></span>**7.1.4 [Slave-to-slave](#page-15-0) communication (Master only)**

This section is only applicable to LIN master nodes.

the slaves that are not desirable.

<span id="page-44-1"></span>**7.1.4.1 Header**

<span id="page-44-2"></span>**7.1.4.2 Response**

<span id="page-44-3"></span>**7.1.4.3 Status check**

is due.c

**[SWS\_LinIf\_00748]** dIf [LinIf\\_HeaderIndication](#page-113-1) is called and the PID is evaluated and determined as a frame that is not relevant for the slave, before returning from the callback [LinIf\\_HeaderIndication](#page-113-1), the LIN Interface shall set the [PduPtr](#page-113-2)-[>](#page-86-16)

The LIN Driver will not call [LinIf\\_RxIndication](#page-114-1) or [LinIf\\_TxConfirmation](#page-116-1) for

The schedule table is the basis of all communication in an operational LIN cluster. Because the LIN Interface always operates as a LIN master, it has to process the

Each channel may have separate sets of schedule tables. The time between starts of

**[SWS\_LinIf\_00261]** dThe delay between processing two frames shall be a multiple of a period which is given by configuration parameter [LinIfMainFunctionPeriod](#page-159-0).c

**[SWS\_LinIf\_00231]** dThe LIN Interface shall provide a predefined schedule table per

**[SWS\_LinIf\_00263]** dThe schedule table [NULL\\_SCHEDULE](#page-87-4) shall contain no entries.c

The schedule table manager handles the schedule table and therefore indicates when

The schedule table manager of the LIN Interface supports two types of schedule tables:

The idea to support two types of schedule tables is that there is a set of "normal" schedule tables defined as [RUN\\_CONTINUOUS](#page-173-1) that are executed in normal communication. The [RUN\\_ONCE](#page-173-2) schedule table is used for making specific requests from the

46 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

The schedule table manager is not defined in the ISO 17987 specifications [\[1\]](#page-16-2).

LIN cluster. The use cases for [RUN\\_ONCE](#page-173-2) schedule tables are:

frames (delay) is a multiple of the time-base for the specific cluster.

[Drc](#page-86-16) to [LIN\\_FRAMERESPONSE\\_IGNORE](#page-86-33).c

<span id="page-45-0"></span>**7.2 Schedules (Master only)**

channel (named [NULL\\_SCHEDULE](#page-87-4)).c

<span id="page-45-1"></span>**7.2.1 Schedule table manager**

frame transmission and reception occurs.

[RUN\\_CONTINUOUS](#page-173-1) and [RUN\\_ONCE](#page-173-2).

• starting a diagnostic session

This section is only applicable to LIN master nodes.

[Irrelevant frames](#page-15-1).

schedule table.

• make an ISO 17987 node configuration

• poll [Event-triggered frames](#page-29-6) or [Sporadic frames](#page-15-3)

ensured by status checks for transmission and reception.c

and [\[SWS\\_LinIf\\_00664\]](#page-77-2).

rent is [RUN\\_ONCE](#page-173-2)).c

made as follows:

restarted.

<span id="page-46-0"></span>**[SWS\_LinIf\_00028]**

<span id="page-46-1"></span>**[SWS\_LinIf\_00393]**

*Upstream requirements:* [SRS\\_Lin\\_01546](#page-26-5)

*Upstream requirements:* [SRS\\_Lin\\_01546](#page-26-5)

set this schedule at any time.

**[SWS\_LinIf\_00727]** dThe point in time where a schedule table switch is performed depends on the optional configuration parameter [LinIfScheduleChangeNextTime-](#page-160-0)[Base](#page-160-0). If [LinIfScheduleChangeNextTimeBase](#page-160-0) is disabled or absent, the schedule table shall be switched after the current entry of the active schedule table is ended. If [LinIfScheduleChangeNextTimeBase](#page-160-0) is enabled, the schedule table shall be switched when message transmission or reception within an entry has been completed,

Note: The conditions under which schedule table switches can take place are given by [\[SWS\\_LinIf\\_00176\]](#page-30-4), [\[SWS\\_LinIf\\_00293\]](#page-53-2), [\[SWS\\_LinIf\\_00393\]](#page-46-1), [\[SWS\\_LinIf\\_00588\]](#page-30-5), [\[SWS\\_LinIf\\_00617\]](#page-78-2), [\[SWS\\_LinIf\\_00656\]](#page-71-2), [\[SWS\\_LinIf\\_00660\]](#page-71-3),

Special treatment is needed for the [NULL\\_SCHEDULE](#page-87-4). Since, it should be possible to

**[SWS\_LinIf\_00444]** dIf the LIN Interface's environment is requesting a [NULL\\_SCHED-](#page-87-4)[ULE](#page-87-4) (or set in case of initialization or sleep) the schedule table manager of the LIN Interface shall change to [NULL\\_SCHEDULE](#page-87-4) at the next possible time (even if the cur-

The LIN Interface allows changing of the current schedule table to another one or to the beginning of the same schedule table. The function [LinIf\\_ScheduleRequest](#page-92-1) will select the schedule table to be executed. The actual switch to the new schedule is

dThe LIN Interface shall start the newly requested schedule table at the next possible

Note: It is possible to request the same schedule table again. In this case, the table is

dThe LIN Interface shall execute a schedule table of the type [RUN\\_ONCE](#page-173-2) from the first entry to the last entry before changing to a new schedule table. But, if a collision occurs

47 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

time (e.g. at start of a frame slot) if the current schedule is [RUN\\_CONTINUOUS](#page-173-1).c

in an [Event-triggered frame](#page-29-6) response, the LIN Interface shall switch to a collision

dIf the switch to a requested schedule table has been performed, the schedule table

For the [Sporadic frames](#page-15-3), a schedule table switch means that the states of these

**[SWS\_LinIf\_00029]** dThe state of [Sporadic frames](#page-15-3) shall not be cleared when the

**[SWS\_LinIf\_00397]** dThe LIN Interface shall perform the latest requested schedule table of the type [RUN\\_CONTINUOUS](#page-173-1) if no further schedule requests are left to be served

**[SWS\_LinIf\_00485]** dThe definition where the execution of a [RUN\\_CONTINUOUS](#page-173-1) schedule table shall be proceeded in case it has been interrupted by a table of the type [RUN\\_ONCE](#page-173-2) shall be configurable by the configuration parameter [LinIfResume-](#page-174-0)

Note: Since the function [LinIf\\_Init](#page-89-3) will set the [NULL\\_SCHEDULE](#page-87-4) it means that there

The [LinIf\\_MainFunction\\_<LinIfChannel.ShortName>](#page-118-2) is the central process-

For LIN master nodes, the task of the function [LinIf\\_MainFunction\\_-](#page-118-2) [<LinIfChannel.ShortName>](#page-118-2) is to poll the Schedule Table Manager, initiate frame

For LIN slave nodes, the task of the function [LinIf\\_MainFunction\\_-](#page-118-2) [<LinIfChannel.ShortName>](#page-118-2) is to supervise different timings. It is up to the implementer to decide if the frame handling and interaction with upper and lower layers

The SchM will call the function [LinIf\\_MainFunction\\_<LinIfChannel.Short-](#page-118-2)[Name>](#page-118-2) periodically with a period which is given by the configuration parameter [Lin-](#page-159-0)

48 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

ing function in the LIN Interface. It has to be called periodically.

transmission and receptions and interact with upper and lower layers.

is handled on task level or inside the LIN interface callback functions.

manager shall call the function [<User>\\_ScheduleRequestConfirmation](#page-122-1).c

resolving schedule table according to [\[SWS\\_LinIf\\_00176\]](#page-30-4).c

<span id="page-47-1"></span>**[SWS\_LinIf\_00495]**

frames are not affected.

[Position](#page-174-0).c

<span id="page-47-0"></span>**7.3 Main function**

[IfMainFunctionPeriod](#page-159-0).

schedule table is changed.c

after a [RUN\\_ONCE](#page-173-2) schedule table.c

is always a latest requested schedule table.

*Upstream requirements:* [SRS\\_Lin\\_01564](#page-27-3)

<span id="page-48-0"></span>**7.4 Network management**

<span id="page-48-1"></span>**7.4.1 Node Management**

(for slave nodes).c

<span id="page-48-4"></span>**[SWS\_LinIf\_00438]**

<span id="page-48-5"></span>**[SWS\_LinIf\_00439]**

[LINIF\\_INIT](#page-50-4).c

<span id="page-48-2"></span>**7.4.1.1 LIN Interface state-machine**

*Upstream requirements:* [SRS\\_BSW\\_00335](#page-25-2)

*Upstream requirements:* [SRS\\_BSW\\_00335](#page-25-2)

<span id="page-48-3"></span>**7.4.1.2 LIN channel sub-state-machine**

The network management described in this section is based on the ISO 17987 network management [\[5\]](#page-16-6) and shall be not mixed up with the AUTOSAR network management.

In addition to the wake-up request and the go-to-sleep command, the network management is extended with node management. The node management describes more

The LIN Interface shall operate as a state-machine. Each physical channel which is

**[SWS\_LinIf\_00039]** dThe LIN Interface shall have one state-machine. The statemachine is depicted in [\[SWS\\_LinIf\\_00887\]](#page-50-1) (for master nodes) and [\[SWS\\_LinIf\\_00888\]](#page-50-2)

**[SWS\_LinIf\_00381]** dWhen the LIN Interface's environment has called the function [LinIf\\_Init](#page-89-3), the LIN Interface state-machine shall transit from [LINIF\\_UNINIT](#page-50-3) to

The sub-state-machine of the state [LINIF\\_INIT](#page-50-4) is depicted in [\[SWS\\_LinIf\\_00887\]](#page-50-1)

**[SWS\_LinIf\_00290]** dEach LIN channel shall have a separate channel state-machine.c

49 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

dThe LIN Interface state-machine shall have the state [LINIF\\_UNINIT](#page-50-3).c

dThe LIN Interface state-machine shall have the state [LINIF\\_INIT](#page-50-4).c

(for master nodes) and [\[SWS\\_LinIf\\_00888\]](#page-50-2) (for slave nodes).

precisely than the ISO 17987 specifications how a node operates.

connected to the LIN Interface operates in a sub-state-machine.

<span id="page-49-0"></span>**[SWS\_LinIf\_00441]**

[NEL\\_OPERATIONAL](#page-50-5).c

LIN master nodes.c

[Init](#page-89-3) is called.c

sleep mode.

mode.

<span id="page-49-1"></span>**[SWS\_LinIf\_00442]**

*Upstream requirements:* [SRS\\_BSW\\_00335](#page-25-2)

[TIONAL](#page-50-5).c

*Upstream requirements:* [SRS\\_BSW\\_00335](#page-25-2)

LIN channel shall be initialized and operate normally.

dThe LIN channel sub-state-machine shall have the state [LINIF\\_CHANNEL\\_OPERA-](#page-50-5)

Note: In the LIN channel state [LINIF\\_CHANNEL\\_OPERATIONAL](#page-50-5) the corresponding

**[SWS\_LinIf\_00189]** dThe LIN Interface shall receive/transmit LIN frame headers and responses only when the corresponding LIN channel is in the state [LINIF\\_CHAN-](#page-50-5)

**[SWS\_LinIf\_00053]** dIn the state [LINIF\\_CHANNEL\\_OPERATIONAL](#page-50-5), the LIN Interface shall process the currently selected schedule table within the function [LinIf\\_Main-](#page-118-2)[Function\\_<LinIfChannel.ShortName>](#page-118-2). This requirement is only applicable to

**[SWS\_LinIf\_00507]** dThe LIN Interface shall transit from [LINIF\\_UNINIT](#page-50-3) to [LINIF\\_-](#page-50-0) [CHANNEL\\_SLEEP](#page-50-0) without sending go-to-sleep command, when the function [LinIf\\_-](#page-89-3)

Note: It is assumed that automatically external slave nodes will enter bus sleep mode earliest after 4s and latest 10s of bus inactivity (as specified in the ISO 17987 specifications, see ISO 17987-2 [\[5\]](#page-16-6) clause 5.4). AUTOSAR slave nodes are initialized in

dThe LIN channel sub-state-machine shall have the state [LINIF\\_CHANNEL\\_SLEEP](#page-50-0).c

**[SWS\_LinIf\_00478]** dThe LIN Interface shall transit from the channel state [LINIF\\_-](#page-50-0) [CHANNEL\\_SLEEP](#page-50-0) to [LINIF\\_CHANNEL\\_OPERATIONAL](#page-50-5) when wake up process was ini-

Note: When entering or exiting the LIN channel state [LINIF\\_CHANNEL\\_SLEEP](#page-50-0), the LIN Interface shall not set the hardware interface or the µ-controller into a new power

**[SWS\_LinIf\_00043]** dWhen a channel is in the LIN channel state [LINIF\\_CHANNEL\\_-](#page-50-0) [SLEEP](#page-50-0), the function [LinIf\\_MainFunction\\_<LinIfChannel.ShortName>](#page-118-2) shall

50 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

tiated by valid call of [LinIf\\_Wakeup](#page-94-0) for the corresponding channel.c

not initiate any traffic on the bus for the corresponding LIN channel.c

<span id="page-50-1"></span>**[SWS\_LinIf\_00887] LIN Interface state-machine and channel sub-state-machine**

LINIF\_UNINIT

LINIF\_INIT

Lin\_GetStatus==LIN\_CH\_SLEEP

<span id="page-50-2"></span>**[SWS\_LinIf\_00888] LIN Interface state-machine and channel sub-state-machine**

51 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

LinIf\_Init

Reset

LinIf\_Wakeup

LINIF\_CHANNEL\_SLEEP

For each channel

**for LIN Master Nodes** d

<span id="page-50-5"></span><span id="page-50-4"></span><span id="page-50-3"></span><span id="page-50-0"></span>c

**for LIN Slave Nodes** d

stm LinIf Node Management: Master

LINIF\_CHANNEL\_OPERATIONAL

LinIf\_GotoSleep

stm LinIf Node Management: Slave

LINIF\_CHANNEL\_OPERATIONAL

c

<span id="page-51-0"></span>**7.4.2 Go to sleep process**

or by detection of bus inactivity.

set all slave nodes on the bus to sleep mode.

<span id="page-51-1"></span>**7.4.2.1 Go to sleep process in master nodes**

This section is only applicable to LIN master nodes.

LINIF\_UNINIT

Reset

LinIf\_Wakeup

LINIF\_CHANNEL\_SLEEP

For each channel

LINIF\_INIT

LinIf\_GotoSleep

The transition into sleep mode significantly differs between master and slave nodes.

The LIN master node sends a go-to-sleep command when requested by upper layer to

The LIN slave node enters sleep mode either by reception of a go-to-sleep command

The function [LinIf\\_GotoSleep](#page-93-2) initiates a transition into sleep mode on the selected channel/controller. The transition is carried out by transmitting a LIN diagnostic master request frame with its first data byte equal to 0 (zero). This is called the go-to-sleep

<span id="page-51-2"></span>**[SWS\_LinIf\_00453]** dWhen processing the go-to-sleep command and the channel [i](#page-118-2)s not in the state [LINIF\\_CHANNEL\\_SLEEP](#page-50-0), the function [LinIf\\_MainFunction\\_-](#page-118-2)

52 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

command in the ISO 17987 specifications (see ISO 17987-2 [\[5\]](#page-16-6) clause 5.4).

LinIf\_Init

[<LinIfChannel.ShortName>](#page-118-2) shall call the function [Lin\\_GoToSleep](#page-119-4) instead of the

<span id="page-52-0"></span>**[SWS\_LinIf\_00597]** dWhen processing the go-to-sleep command and the channel is in the state [LINIF\\_CHANNEL\\_SLEEP](#page-50-0), the function [LinIf\\_MainFunction\\_-](#page-118-2) [<LinIfChannel.ShortName>](#page-118-2) shall call the function [Lin\\_GoToSleepInternal](#page-119-5) in-

Rational: This will prevent a wake-up of the attached LIN slaves due to the transmission

This means that the function [LinIf\\_MainFunction\\_<LinIfChannel.Short-](#page-118-2)[Name>](#page-118-2) can call the function [Lin\\_GoToSleep](#page-119-4) in the interval starting when the previous frame is finished until the next schedule entry is due. This is up to the implementer to

**[SWS\_LinIf\_00712]** dWhen the function [Lin\\_GoToSleep](#page-119-4) or [Lin\\_GoToSleepIn](#page-119-5)[ternal](#page-119-5) is called, the function [LinIf\\_MainFunction\\_<LinIfChannel.Short-](#page-118-2)[Name>](#page-118-2) shall clear the wakeup flag of selected channel. (see [\[SWS\\_LinIf\\_00716\]](#page-113-3))c

**[SWS\_LinIf\_00455]** dWhen processing the go-to-sleep command, the function [LinIf\\_MainFunction\\_<LinIfChannel.ShortName>](#page-118-2) shall call the function [Lin\\_GetStatus](#page-119-8) of the LIN Driver module, after the delay of the sleep mode frame has passed. When the return code of the function [Lin\\_GetStatus](#page-119-8) is [LIN\\_CH\\_SLEEP](#page-86-7), the function [LinIf\\_MainFunction\\_<LinIfChannel.ShortName>](#page-118-2) shall set the channel state of the affected channel to [LINIF\\_CHANNEL\\_SLEEP](#page-50-0). In this case, the go-to-

**[SWS\_LinIf\_00454]** dWhen processing the go-to-sleep command, the function [LinIf\\_MainFunction\\_<LinIfChannel.ShortName>](#page-118-2) shall call the function [Lin\\_GetStatus](#page-119-8) of the LIN Driver module, after the delay of the sleep mode frame has passed. When the return code of the function [Lin\\_GetStatus](#page-119-8) is not [LIN\\_CH\\_-](#page-86-7)

**[SWS\_LinIf\_00557]** dWhen the go-to-sleep command was sent successful or the function [Lin\\_GoToSleepInternal](#page-119-5) was called, the LIN Interface shall invoke the function

**[SWS\_LinIf\_00558]** dWhen the go-to-sleep command was not sent successful, the LIN Interface shall invoke the function [<User>\\_GotoSleepConfirmation](#page-122-4) with the

53 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

sleep command transmission has successfully been performed.c

[SLEEP](#page-86-7), the go-to-sleep command transmission has failed.c

[<User>\\_GotoSleepConfirmation](#page-122-4) with the parameter TRUE.c

stead of the scheduled frame latest when the next schedule entry is due.c

scheduled frame latest when the next schedule entry is due.c

of the go-to-sleep command.

decide.

parameter FALSE.c

<span id="page-53-2"></span>**[SWS\_LinIf\_00293]** dWhen entering the [LINIF\\_CHANNEL\\_SLEEP](#page-50-0) state during the go-to-sleep command process, the function [LinIf\\_MainFunction\\_-](#page-118-2) [<LinIfChannel.ShortName>](#page-118-2) shall switch the current used schedule table to the

There are two distinct events in a slave that initiate the transition to sleep mode, the

<span id="page-53-3"></span>**[SWS\_LinIf\_00750]** dIf the function [LinIf\\_RxIndication](#page-114-1) is called and the received frame is a [MRF](#page-14-6) with the first data byte (NAD) equal to 0, a go-to-sleep command has

dThe LIN Interface shall provide bus idle timeout observation (configuration parameter [LinIfBusIdleTimeoutPeriod](#page-157-0)) for each channel in order to detect a sleep mode

**[SWS\_LinIf\_00752]** dThe LIN Interface shall start the bus idle timeout observation

**[SWS\_LinIf\_00753]** dThe LIN Interface shall stop the bus idle timeout observation

**[SWS\_LinIf\_00754]** dThe LIN Interface shall reload the running bus idle timer each time when [LinIf\\_HeaderIndication](#page-113-1), [LinIf\\_RxIndication](#page-114-1), [LinIf\\_TxCon-](#page-116-1)

54 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

[firmation](#page-116-1) or [LinIf\\_LinErrorIndication](#page-117-1) with any error code is called.c

reception of a go-to-sleep command and the occurrence of a bus idle timeout.

been received and the transition to sleep mode shall be executed.c

when the state [LINIF\\_CHANNEL\\_OPERATIONAL](#page-50-5) is entered.c

when the state [LINIF\\_CHANNEL\\_SLEEP](#page-50-0) is entered.c

[NULL\\_SCHEDULE](#page-87-4).c

**7.4.2.2.2 Bus idle**

<span id="page-53-1"></span>**[SWS\_LinIf\_00751]**

*Upstream requirements:* [SRS\\_Lin\\_01596](#page-28-1)

transition event caused by bus inactivity.c

<span id="page-53-0"></span>**7.4.2.2 Go to sleep process in slave nodes**

This section is only applicable to LIN slave nodes.

**7.4.2.2.1 Reception of go-to-sleep command**

<span id="page-54-2"></span>**[SWS\_LinIf\_00755]**

main function call).c

wakeup frame on bus.

[cation](#page-124-0).

rameter TRUE.c

[Wakeup](#page-111-1).

<span id="page-54-0"></span>**7.4.3 Wake up process**

<span id="page-54-1"></span>**7.4.3.1 Wake up process in master nodes**

This section is only applicable to LIN master nodes.

*Upstream requirements:* [SRS\\_Lin\\_01596](#page-28-1)

**7.4.2.2.3 Sleep mode transition**

dIn case a bus idle timeout occurs, the sleep mode transition shall be executed.c

**[SWS\_LinIf\_00756]** dIn case of [\[SWS\\_LinIf\\_00750\]](#page-53-3) or [\[SWS\\_LinIf\\_00755\]](#page-54-2), the LIN

<span id="page-54-3"></span>**[SWS\_LinIf\_00757]** dWhen the function [LinIf\\_GotoSleep](#page-93-2) is called, the LIN Interface shall call the function [Lin\\_GoToSleepInternal](#page-119-5) directly (and not wait for next

Rationale: The LIN driver must be in [LIN\\_CH\\_SLEEP](#page-86-7) state to be able to receive a

Note: [LinIf\\_GotoSleep](#page-93-2) may be called in the context of [<User>\\_GotoSleepIndi-](#page-124-0)

**[SWS\_LinIf\_00758]** dAfter calling the function [Lin\\_GoToSleepInternal](#page-119-5), the LIN Interface shall clear the wakeup flag of selected channel. (see [\[SWS\\_LinIf\\_00716\]](#page-113-3)).c

**[SWS\_LinIf\_00759]** dAfter calling the function [Lin\\_GoToSleepInternal](#page-119-5), the LIN Interface shall invoke the function [<User>\\_GotoSleepConfirmation](#page-122-4) with the pa-

There are different possibilities to wake-up a LIN channel. Either the upper layer requests a wake-up through the [LinIf\\_Wakeup](#page-94-0) call or a bus wake-up is detected. If a bus wake-up is detected, [LinIf\\_Wakeup](#page-94-0) is also called when the upper layer enters the FULL\_COM mode after a successful validation through the function [LinIf\\_Check-](#page-111-1)

55 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

Interface shall invoke the function [<User>\\_GotoSleepIndication](#page-124-0).c

**[SWS\_LinIf\_00496]** dWhen the return code of the function [LinIf\\_Wakeup](#page-94-0) is [E\\_OK](#page-86-28), the LIN Interface shall issue the function [<User>\\_WakeupConfirmation](#page-123-1) with the

**[SWS\_LinIf\_00670]** dWhen the return code of the function [LinIf\\_Wakeup](#page-94-0) is [E\\_-](#page-86-1) [NOT\\_OK](#page-86-1), the LIN Interface shall issue the function [<User>\\_WakeupConfirmation](#page-123-1)

It may happen that the upper layer requests a wake-up, when the upper layer has requested the go-to-sleep command to be transmitted and while it is pending (from the go-to-sleep request until the status check of the frame). In this case, the following shall

dIf the go-to-sleep command is requested and the upper layer requests a wake-up before the go-to-sleep command is executed, the LIN Interface shall neither send the pending go-to-sleep command nor a wake-up on the bus and shall maintain the LIN

<span id="page-55-1"></span>**[SWS\_LinIf\_00460]** dWhen the LIN Interface has checked the go-to-sleep command during the transition to sleep, using the function [Lin\\_GetStatus](#page-119-8) of the LIN Driver module and the return code of this function is [LIN\\_CH\\_SLEEP](#page-86-7), the LIN Interface shall

**[SWS\_LinIf\_00699]** dIn case of [\[SWS\\_LinIf\\_00460\]](#page-55-1), LIN Interface shall not invoke the

56 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

**7.4.3.1.1 Wakeup during sleep transition in master nodes**

parameter TRUE.c

apply [\(Figure](#page-56-1) [7.2\)](#page-56-1):

<span id="page-55-0"></span>**[SWS\_LinIf\_00459]**

*Upstream requirements:* [SRS\\_Lin\\_01560](#page-26-6)

channel state [LINIF\\_CHANNEL\\_OPERATIONAL](#page-50-5).c

function [<User>\\_GotoSleepConfirmation](#page-122-4).c

call the function [Lin\\_Wakeup](#page-119-6) to wake-up the channel again.c

with the parameter FALSE.c

<span id="page-56-1"></span>**Figure 7.2: Wake up requested before confirmation of go-to-sleep command**

If the wakeup is requested by upper layer without previous bus wake-up, the wakeup process is started by transmitting the wakeup frame and is completed when the master

**[SWS\_LinIf\_00761]** dWhen the function [LinIf\\_HeaderIndication](#page-113-1) is called the first time after [LinIf\\_Wakeup](#page-94-0) was called with return code [E\\_OK](#page-86-28), the LIN Interface shall issue the function [<User>\\_WakeupConfirmation](#page-123-1) with the parameter TRUE.c

**[SWS\_LinIf\_00762]** dBefore returning code [E\\_NOT\\_OK](#page-86-1) from the function [LinIf\\_-](#page-94-0) [Wakeup](#page-94-0), the LIN Interface shall call the function [<User>\\_WakeupConfirmation](#page-123-1) with

Note: When [LinIf\\_Wakeup](#page-94-0) returns [E\\_OK](#page-86-28) but the LIN master node does not start scheduling LIN headers afterwards, the bus was not woken up successfully. In this case, [<User>\\_WakeupConfirmation](#page-123-1) is not called causing a timeout in the LIN State

57 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

<span id="page-56-0"></span>**7.4.3.2 Wake up process in slave nodes**

the parameter FALSE.c

Manager.

This section is only applicable to LIN slave nodes.

node starts scheduling (i.e. the first LIN header is received).

**7.4.3.2.1 Wakeup during sleep transition in slave nodes**

This section is only applicable to LIN slave nodes.

It may happen that the upper layer requests a wake-up during sleep mode transition, after [Lin\\_GoToSleepInternal](#page-119-5) has been called and before the sleep mode is entered and the function [<User>\\_GotoSleepConfirmation](#page-122-4) is called. In this case, the

**[SWS\_LinIf\_00760]** dWhen the LIN Interface has started the sleep mode transition and the upper layer requests a wake-up before the sleep mode transition is completed, the LIN Interface shall not invoke the function [<User>\\_GotoSleepConfirmation](#page-122-4) and restart the wakeup process by calling the function [Lin\\_Wakeup](#page-119-6) to wake-up the

The LIN Interface has to be able to report communication errors on the bus in the same manner as the ISO 17987 specifications describe. However, the reporting is different.

There is an internal reporting within the own node (by using the API call l\_ifc\_ read\_status defined in the ISO 17987-5 specification [\[21\]](#page-17-5)) that sets the Error\_ in\_response (not to be confused with the slave signal [response\\_error](#page-57-2)) and the Successful\_transfer bits. The strategy here is only to report errors and not to

The conditions for the Error\_in\_response will be set in the LIN Interface in the same way as described in the ISO 17987 specifications but not reported in the same way. How the Error\_in\_response is handled is described in chapters [Section](#page-34-1) [7.1.2.1.3](#page-34-1) and [Section](#page-39-3) [7.1.3.1.2](#page-39-3) for master nodes respectively [Section](#page-36-4) [7.1.2.2.2](#page-36-4) and

The [response\\_error](#page-57-2) signal is a one bit scalar signal that is published by each slave to the master node in one of its transmitted [Unconditional frames](#page-29-3). It is used to

dThe LIN Interface shall provide the autonomous handling of the [response\\_error](#page-57-2)

58 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

following shall apply:

channel again.c

<span id="page-57-0"></span>**7.5 Status Management**

monitor successful transfers.

[Section](#page-42-3) [7.1.3.2.2](#page-42-3) for slave nodes.

<span id="page-57-3"></span>**[SWS\_LinIf\_00763]**

<span id="page-57-2"></span><span id="page-57-1"></span>**7.5.1 [response\\_error](#page-57-2) signal (Slave only)**

This section is only applicable to LIN slave nodes.

report the communication status to the LIN cluster.

*Upstream requirements:* [SRS\\_Lin\\_01595](#page-27-4)

signal on each slave channel.c

Note: The configuration needs to ensure that LinIf is the only user that has write-access

dThe LIN Interface shall call the function [Com\\_SendSignal](#page-119-14) to update the value of the

The conditions under which to set the [response\\_error](#page-57-2) signal are defined in

The condition under which to clear the [response\\_error](#page-57-2) signal is defined in

**[SWS\_LinIf\_00765]** dEach time the [response\\_error](#page-57-2) signal value has changed, the LIN Interface shall call the function [<User\\_ResponseErrorSignalChanged>](#page-125-2) with

<span id="page-58-3"></span>**[SWS\_LinIf\_00766]** dThe support of function [<User\\_ResponseErrorSig](#page-125-2)[nalChanged>](#page-125-2) is optional and enabled at pre-compile time by the configuration

Note that node configuration here means the configuration described in the ISO 17987

The Node Configuration in the ISO 17987-3 specification is about configuring a slave to be able to operate in a LIN cluster and make the LIN cluster collision free (in terms

The Diagnostic Transport Layer and the Node Configuration in ISO 17987 specifications share the [MRF](#page-14-6) and [SRF](#page-14-2). This will not be a conflict in master nodes since the Node Configuration is using the fixed frame types. For slave nodes, the received [MRF](#page-14-6) and [SRF](#page-14-2) must be evaluated and dispatched to the responsible user, either Transport Layer

The ISO 17987 specifications specify two ways for the LIN master to configure slaves:

59 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

specifications [\[6\]](#page-16-7) and has nothing to do with the AUTOSAR configuration.

to the [response\\_error](#page-57-2) signal.

*Upstream requirements:* [SRS\\_Lin\\_01595](#page-27-4)

[\[SWS\\_LinIf\\_00736\]](#page-37-2) and [\[SWS\\_LinIf\\_00744\]](#page-44-5).

the current value of the [response\\_error](#page-57-2) signal.c

<span id="page-58-0"></span>**7.6 Diagnostics and Node configuration**

of configured NAD and frame ID's).

or Node Configuration handler.

<span id="page-58-1"></span>**7.6.1 Node configuration in master nodes**

This section is only applicable to LIN master nodes.

parameter [LinIfResponseErrorSignalChangedCallout](#page-153-1).c

<span id="page-58-2"></span>**[SWS\_LinIf\_00764]**

[\[SWS\\_LinIf\\_00747\]](#page-43-3).

[response\\_error](#page-57-2) signal.c

• By using the ISO 17987 API and by using the services directly in the Schedule

The idea here is to store the Node Configuration services in the configuration. There-

dThe LIN Interface shall only do the Node Configuration (defined in the ISO 17987

The LIN Interface provides node configuration services as specified in the ISO 17987 specifications. The node configuration mechanism uses the same LIN frame structure as the LIN TP. The Node Configuration will only use [Single Frames](#page-14-9) ([SF](#page-14-10)) for

**[SWS\_LinIf\_00309]** dThe LIN Interface shall support the Node Configuration requests "Assign Frame ID" (defined in the LIN 2.0 specification), "Assign Frame ID range" (defined in the ISO 17987 specifications), "Unassign Frame ID" (defined in the LIN 2.0 specification) and "Save Configuration" (defined in the ISO 17987 specifications).c

**[SWS\_LinIf\_00409]** dThe LIN Interface shall support the FreeFormat (defined in the

The response of the FreeFormat is not defined within the ISO 17987 specifications.

dThe support for the Node Configuration request "Assign NAD" (defined in the ISO 17987-3 specifications) shall be pre-compile time configurable On/Off by the configu-

Note: The LIN Interface does not support the Node Configuration request DataDump, as the ISO 17987 specifications state that the DataDump request shall not be used in

60 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

Therefore, a response from a slave cannot be processed.

ration parameter [LinIfNcOptionalRequestSupported](#page-152-0).c

• By using the defined Node Configuration API.

specifications) by using services directly in the Schedule Table.c

fore, only the Schedule Table approach is used.

*Upstream requirements:* [SRS\\_Lin\\_01590](#page-27-5)

<span id="page-59-0"></span>**7.6.1.1 Node Configuration services**

Table.

<span id="page-59-2"></span>**[SWS\_LinIf\_00401]**

transportation.

ISO 17987 specifications).c

*Upstream requirements:* [SRS\\_BSW\\_00171](#page-25-3)

<span id="page-59-1"></span>**[SWS\_LinIf\_00310]**

operational clusters.

<span id="page-60-0"></span>**7.6.1.2 Node Configuration in Schedule Table**

functionality in the configuration.

interaction with an upper layer.c

mission of a fixed [MRF](#page-14-6) failed.c

the following shall apply:

was not transmitted successfully.c

responses to process for the LIN Interface.

specifications.

positive.c

The ISO 17987 specifications allow Node Configuration in schedule tables. This decouples the application from this functionality. Therefore, it is possible to store this

**[SWS\_LinIf\_00479]** dThe LIN Interface shall process the fixed [MRF](#page-14-6) entries without the

**[SWS\_LinIf\_00709]** dThe LIN Interface shall not send the [SRF](#page-14-2) header when the trans-

It is possible to put a [SRF](#page-14-2) in the schedule table after a node configuration command. A slave may answer to a node configuration command as defined in the ISO 17987

**[SWS\_LinIf\_00404]** dThe LIN Interface shall take no action if it has put a [SRF](#page-14-2) in the schedule table after a node configuration command and if the answer of the slave is

The response from the slave is not optional for the node configuration requests according to the ISO 17987 specifications. However, if the [SRF](#page-14-2) header is scheduled after a node configuration request, it is considered that a response is expected. Therefore,

**[SWS\_LinIf\_00405]** dThe LIN Interface shall report the runtime error code [LINIF\\_E\\_-](#page-81-6) [NC\\_NO\\_RESPONSE](#page-81-6) to the Default Error Tracer, if it has put a [SRF](#page-14-2) in the schedule table after a node configuration command and if there's no response from any slaves (timed out). The error shall always be reported, even if the previous configuration command

Note: The LIN Interface will not report the runtime error code [LINIF\\_E\\_NC\\_NO\\_-](#page-81-6)

Note that there is no negative answer for node configuration requests defined in the ISO 17987 specifications. Only the function Read-by-Identifier supports a negative answer. As this function is not supported within the LIN Interface, there are no negative

61 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

[RESPONSE](#page-81-6), if there's any slave response (regardless of its contents, e.g. RSID).

A number of fixed [MRFs](#page-14-6) are defined in the ISO 17987 specifications.

<span id="page-61-0"></span>**7.6.2 Node configuration in slave nodes**

<span id="page-61-1"></span>**7.6.2.1 Node Model**

tion [LinIf\\_Init](#page-89-3).c

[LinIfVariantId](#page-183-2)).c

portation.

<span id="page-61-2"></span>**7.6.2.2 Node Configuration services**

This section is only applicable to LIN slave nodes.

describes where the configuration is stored for slave nodes.

services (other than "Assign NAD") and transport protocol.

The LIN Interface uses the Node Model defined in the ISO 17987-3 specification that

The LIN Interface manages the currently configured NAD and PIDs of the slave node.

The slave node shall have a valid configuration after reset in order to be addressed by

**[SWS\_LinIf\_00767]** dThe LIN Interface shall initialize the initial NAD and configured NAD of the slave node from the configuration data (configuration parameters [Lin-](#page-182-0)

Note: The initial NAD is statically configured, i.e. does not change during runtime and is used for "Assign NAD" requests. The configured NAD might change after initialization, either by an "Assign NAD" request or by upper layer, and is used for node configuration

**[SWS\_LinIf\_00768]** dThe LIN Interface shall initialize the configured PIDs of the slave node from the configuration data (configuration parameters [LinIfFrameId](#page-166-0)) in func-

Note: The current configuration of the node can be updated by upper layer using [LinIf\\_SetConfiguredNAD](#page-104-1) and [LinIf\\_SetPIDTable](#page-102-1) (e.g. with data loaded from non-volatile memory) or by the LIN master node using node configuration commands.

**[SWS\_LinIf\_00769]** dThe LIN Interface shall provide the LIN product identification (as described in the ISO 17987-3 specification) consisting of supplier ID, function ID and variant ID (configuration parameters [LinIfSupplierId](#page-183-1), [LinIfFunctionId](#page-181-1) and

The LIN Interface provides node configuration services as specified in the ISO 17987-3 specification. The node configuration mechanism uses the same LIN frame structure as the LIN TP. The Node Configuration will only use [Single Frames](#page-14-9) ([SF](#page-14-10)) for trans-

62 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

node configuration services and to be able to process [Relevant frames](#page-15-4).

[IfInitialNAD](#page-182-0) and [LinIfConfiguredNAD](#page-181-0)) in function [LinIf\\_Init](#page-89-3).c

<span id="page-62-1"></span>**[SWS\_LinIf\_00810]**

<span id="page-62-2"></span>**[SWS\_LinIf\_00811]**

<span id="page-62-3"></span>**[SWS\_LinIf\_00813]**

[out](#page-154-2).c

code.

*Upstream requirements:* [SRS\\_Lin\\_01594](#page-27-6)

*Upstream requirements:* [SRS\\_Lin\\_01594](#page-27-6)

*Upstream requirements:* [SRS\\_Lin\\_01594](#page-27-6)

<span id="page-62-0"></span>**7.6.2.3 Diagnostic Frame Dispatcher**

• Node Configuration Handler

higher priority than the Transport Protocol.

users in the LIN Interface:

• Transport Layer

the ISO 17987-3 specification).c

dThe LIN Interface shall support the "Assign NAD" (SID 0xB0, defined in the ISO 17987-3 specification). The support is optional and pre-compile time configurable On/

dThe LIN Interface shall support the "Assign Frame ID range" (SID 0xB7, defined in

**[SWS\_LinIf\_00812]** dThe LIN Interface shall support the "Save Configuration" (SID 0xB6, defined in the ISO 17987-3 specification). The support is optional and enabled at pre-compile time by the configuration parameter [LinIfSaveConfigurationCall-](#page-154-2)

dThe LIN Interface shall support the "Read by Identifier" with identifier 0 (LIN Product

**[SWS\_LinIf\_00840]** dThe LIN Interface shall support the "Read by Identifier" with iden-

Note: Node configuration services that are not directly supported by LIN Interface are forwarded over Transport Layer to upper layer and can be implemented by integration

The diagnostic communication frames ([MRF](#page-14-6) and [SRF](#page-14-2)) are shared by the two diagnostic

A priority mechanism is used to dispatch the received diagnostic communication frames to the correct diagnostic user, in which the Node configuration is treated with

63 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

tifier 2 (Bit timing test) (SID 0xB2, defined in the ISO 17987-3 specification).c

Identification) (SID 0xB2, defined in the ISO 17987-3 specification).c

Off by the configuration parameter [LinIfNcOptionalRequestSupported](#page-152-0).c

The LIN Interface dispatches each [MRF](#page-14-6) at first to the Node configuration handler, afterwards to the Transport Protocol. Note that ISO 17987-2, clause 7.6.4 (Unexpected

Similar, each received [SRF](#page-14-2) header is at first passed to the Node configuration handler to transmit a pending response. If no node configuration response waits to be

**[SWS\_LinIf\_00771]** dThe LIN Interface shall evaluate the NAD, PCI and SID of a re-

**[SWS\_LinIf\_00772]** dIf a received [MRF](#page-14-6) contains a valid node configuration request addressing the own slave node, the LIN interface shall accept the node configuration

**[SWS\_LinIf\_00773]** dIf a received [MRF](#page-14-6) does not contain a node configuration request but addresses the own slave node, the LIN interface shall forward the [MRF](#page-14-6) to the Trans-

**[SWS\_LinIf\_00774]** dIf the received [MRF](#page-14-6) does not address the own slave node, the LIN interface shall inform the node configuration handler and the Transport Layer.c

Rationale: Any pending request must be aborted if a request addressing another slave node is detected. Of course, the request will not be handled by either diagnostic user.

**[SWS\_LinIf\_00775]** dIf the header of a [SRF](#page-14-2) is received and the response of a node configuration command is pending for transmission, the response of the [SRF](#page-14-2) shall be

**[SWS\_LinIf\_00776]** dIf the header of a [SRF](#page-14-2) is received and no node configuration command response is pending for transmission, the [SRF](#page-14-2) header shall be forwarded to

**[SWS\_LinIf\_00837]** dIf the function [LinIf\\_LinErrorIndication](#page-117-1) is called and a [MRF](#page-14-6) or [SRF](#page-14-2) response is expected, the LIN interface shall inform the node configuration

The Node configuration handler implements the functionality to evaluate, process and

64 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

handler and the Transport Layer about the detected communication error.c

respond to node configuration requests supported by the LIN Interface.

arrival of N\_PDU) applies for both diagnostic users.

transmitted, the [SRF](#page-14-2) is forwarded to Transport Layer.

request and inform the Transport layer about the request.c

transmitted by the node configuration handler.c

<span id="page-63-0"></span>**7.6.2.4 Node Configuration Handler**

ceived [MRF](#page-14-6).c

port layer.c

the Transport layer.c

A "valid node configuration request" is a [MRF](#page-14-6) with NAD addressing the slave node (initial or broadcast/wildcard NAD for "Assign NAD" request, configured or broadcast/ wildcard NAD for the other supported services), PCI as defined in the ISO 17987-3

**[SWS\_LinIf\_00778]** dThe LIN Interface shall support wildcards for Function Id, Supplier Id and NAD in node configuration requests (as defined in the ISO 17987-3 speci-

**[SWS\_LinIf\_00780]** dIf a positive response needs to be sent for a node configuration request, the LIN Interface shall transmit this response to the next scheduled [SRF](#page-14-2)

**[SWS\_LinIf\_00779]** dIf a valid "Assign NAD" request is received, the LIN Interface shall update its configured NAD value with the new NAD of the request and shall provide a

**[SWS\_LinIf\_00781]** dIf a valid "Assign Frame ID range" request is received, the LIN Interface shall update its PID configuration with the PIDs of the request (as defined in the ISO 17987-3 specification) and provide a positive response when a [SRF](#page-14-2) header is

<span id="page-64-0"></span>**[SWS\_LinIf\_00809]** dIt shall not be possible to change the PIDs of frames with identi-

**[SWS\_LinIf\_00782]** dIf a valid "Save Configuration" request is received, the LIN Interface shall call the function [<User\\_SaveConfigurationRequest>](#page-126-0). Depending on the return value of this callout function, either a positive response or no response shall

**[SWS\_LinIf\_00783]** dIf a valid "Read by Identifier" request with identifier 0 is received, the LIN interface shall provide a positive response to be transmitted for next received

**[SWS\_LinIf\_00841]** dIf a valid "Read by Identifier" request with identifier 2 is received, the LIN interface shall provide a negative response to be transmitted for next received

65 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

[SRF](#page-14-2) header (as defined in the ISO 17987-3 specification).c

[SRF](#page-14-2) header (as defined in the ISO 17987-3 specification).c

positive response when a [SRF](#page-14-2) header is transmitted by the master node.c

specification and a SID value of a supported node configuration service.

fication).c

header.c

be provided.c

transmitted by the master node.c

fier 0x3C and 0x3D ([MRF](#page-14-6) and [SRF](#page-14-2)).c

**7.6.2.4.1 Node Configuration error**

a pending response if no [SRF](#page-14-2) header is received.c

response has been transmitted successfully.c

the pending node configuration response.c

response and accept the new request.c

<span id="page-65-0"></span>**7.6.3 Diagnostics – Transport Protocol**

There are three types of diagnostics defined:

• Signal Based diagnostics

• User Defined diagnostics

(0x7E), the LIN interface shall ignore the request.c

**[SWS\_LinIf\_00784]** dThe LIN Interface shall provide the [N\\_As](#page-14-11) timeout observation (configuration parameter [LinIfNasTimeout](#page-182-1)) for node configuration in order to abort

**[SWS\_LinIf\_00785]** dThe LIN Interface shall start the [N\\_As](#page-14-11) timer after reception of a valid node configuration request and stop the timer if a pending node configuration

**[SWS\_LinIf\_00786]** dIn case of [N\\_As](#page-14-11) timeout occurrence the LIN Interface shall abort

**[SWS\_LinIf\_00787]** dIf a [MRF](#page-14-6) with an unknown NAD is received, the LIN interface shall

**[SWS\_LinIf\_00788]** dIf node configuration request is received with the functional NAD

**[SWS\_LinIf\_00871]** dIf a [MRF](#page-14-6) with the functional NAD (0x7E) is received while a node

**[SWS\_LinIf\_00789]** dIf a valid node configuration request is received while a node configuration response is pending, the LIN Interface shall abort the node configuration

**[SWS\_LinIf\_00790]** dIf a node configuration request with an invalid or unknown PCI

**[SWS\_LinIf\_00791]** dIf a node configuration response is pending and new [MRF](#page-14-6) is received with an error in the response (indicated by [LinIf\\_LinErrorIndication](#page-117-1)),

In the ISO 17987 specifications, the Transport Protocol (TP) is optional to implement.

66 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

configuration response is pending, the LIN interface shall ignore the request.c

reject the request and abort a pending node configuration response.c

type is received, the LIN Interface shall ignore this LIN frame.c

the LIN Interface shall keep the pending node configuration response.c

• Diagnostic Transport Layer

*Upstream requirements:* [SRS\\_Lin\\_01579](#page-27-7)

smaller when [LIN TP](#page-14-4) is not used.

*Upstream requirements:* [SRS\\_BSW\\_00171](#page-25-3)

tion parameter [LinIfTpSupported](#page-154-0).c

*Upstream requirements:* [SRS\\_Lin\\_01574](#page-27-8)

frames. Otherwise, [LIN TP](#page-14-4) transfer stalls.

channel and they shall be independent of each other.c

*Upstream requirements:* [SRS\\_Lin\\_01534,](#page-26-7) [SRS\\_Lin\\_01592](#page-27-9)

<span id="page-66-3"></span>**[SWS\_LinIf\_00313]**

<span id="page-66-0"></span>**[SWS\_LinIf\_00387]**

than one LIN cluster).

<span id="page-66-2"></span>**[SWS\_LinIf\_00314]**

<span id="page-66-1"></span>**[SWS\_LinIf\_00062]**

at a time.c

TP.c

It is only relevant to support the Diagnostic Transport Layer in the LIN Interface (and this is what is called the [LIN TP](#page-14-4)). The Signal Based diagnostics has no meaning since signals are not defined here. The User Defined diagnostics shall not be used since all

dThe LIN Interface shall support the Diagnostic Transport Layer (defined in the ISO 17987 specifications) without the contained Diagnostic API which represents the LIN

The support of the [LIN TP](#page-14-4) shall be configurable on/off to make the LIN Interface

dThe support for the [LIN TP](#page-14-4) shall be pre-compile time configurable by the configura-

It is possible that the LIN Interface has more than one channel (connected to more

dThe LIN Interface shall support the transfer of a [LIN TP](#page-14-4) message on each separate

The designer of the schedule tables has to include master request and slave response

The [LIN TP](#page-14-4) is used to transport diagnostic service requests and responses. Functional diagnostic requests are possible in parallel to physical requests or responses.

dLIN Interface shall support physical (only half-duplex) and functional TP connections on one channel at the same time, while only one physical TP connection can be active

67 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

Diagnostic communication shall use the Diagnostic Transport Layer.

<span id="page-67-0"></span>**7.6.3.1 Schedule requests in master nodes**

function [BswM\\_LinTp\\_RequestMode](#page-119-15) is done.c

[RESPONSE](#page-88-4).c

[TIVE\\_SCHEDULE](#page-88-5).c

[BswM\\_LinTp\\_RequestMode](#page-119-15).c

is continued afterwards.

physical request.c

[RequestMode](#page-119-15) with the parameter [LINTP\\_DIAG\\_REQUEST](#page-88-3).c

This section is only applicable to LIN master nodes.

<span id="page-67-1"></span>**[SWS\_LinIf\_00646]** dIf the configuration parameter [LinTpScheduleChangeDiag](#page-194-0) is TRUE, a schedule table change to the diagnostic or applicative schedule by calling the

<span id="page-67-5"></span>**[SWS\_LinIf\_00641]** dWhen the transmission of a physical or functional request is requested by the function [LinTp\\_Transmit](#page-106-0), the LIN Interface shall request a schedule table change to the diagnostic request schedule by calling the function [BswM\\_LinTp\\_-](#page-119-15)

Note that the [P2](#page-14-1) timer is not restarted for the transmission of a functional request.

<span id="page-67-2"></span>**[SWS\_LinIf\_00642]** dWhen the transmission of physical request is completed, the LIN Interface shall request a schedule table change to the diagnostic response schedule by calling the function [BswM\\_LinTp\\_RequestMode](#page-119-15) with the parameter [LINTP\\_DIAG\\_-](#page-88-4)

<span id="page-67-3"></span>**[SWS\_LinIf\_00643]** dWhen the transmission of physical response is completed, the LIN Interface shall request a schedule table change to the applicative schedule by calling the function [BswM\\_LinTp\\_RequestMode](#page-119-15) with the parameter [LINTP\\_APPLICA-](#page-88-5)

<span id="page-67-4"></span>**[SWS\_LinIf\_00707]** dWhen the transmission of functional request is completed, the LIN Interface shall request a schedule table change to the previous schedule (applicative, diagnostic request or diagnostic response schedule) by calling the function

This ensures that the interrupted transmission or reception of a physical TP message

**[SWS\_LinIf\_00708]** dIf the transmission for a further physical request is triggered by the function [LinTp\\_Transmit](#page-106-0) while the LIN Interface waits for a physical response or receives a physical response, LIN Interface shall terminate the current TP handling (reception, [N\\_Cr](#page-14-12) timeout supervision or [P2](#page-14-1) timeout supervision) and accept the new

68 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

<span id="page-68-0"></span>**7.6.3.2 State-machine**

<span id="page-68-1"></span>**[SWS\_LinIf\_00316]**

<span id="page-68-2"></span>**[SWS\_LinIf\_00319]**

*Upstream requirements:* [SRS\\_BSW\\_00335](#page-25-2)

for all corresponding channels after a reset.c

*Upstream requirements:* [SRS\\_BSW\\_00335](#page-25-2)

<span id="page-68-7"></span><span id="page-68-6"></span><span id="page-68-5"></span><span id="page-68-4"></span>The following [Figure](#page-68-3) [7.3](#page-68-3) shows the state-machine of the LIN TP.

LINTP\_UNINIT

LINTP\_INIT LINTP\_CHANNEL\_IDLE

LinTp\_Init

LinTp\_Shutdown

LIN TP message end

[LIN TP](#page-14-4) state-machine which is called [LIN TP](#page-14-4) channel state-machine.c

dThe [LIN TP](#page-14-4) state-machine shall have the state [LINTP\\_UNINIT](#page-68-4).c

dThe [LIN TP](#page-14-4) state-machine shall have the state [LINTP\\_INIT](#page-68-5).c

<span id="page-68-3"></span>LINTP\_CHANNEL\_BUSY

**Figure 7.3: LIN Transport Protocol state-machine**

**[SWS\_LinIf\_00315]** dEach channel of the LIN Interface shall have one instance of the

**[SWS\_LinIf\_00483]** dThe LIN Interface shall set the [LIN TP](#page-14-4) state to [LINTP\\_UNINIT](#page-68-4)

**[SWS\_LinIf\_00412]** dThe [LIN TP](#page-14-4) state-machine shall have the sub-state-machines of the state [LINTP\\_INIT](#page-68-5) for each channel, that track the state of channel separately.c

69 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

LIN TP message start

**[SWS\_LinIf\_00450]** dThe sub-state-machine of the state [LINTP\\_INIT](#page-68-5) shall have the

**[SWS\_LinIf\_00710]** dThe LIN Interface shall set the sub-state of a channel to [LINTP\\_CHANNEL\\_IDLE](#page-68-6) when the [LIN TP](#page-14-4) state-machine is set to the state [LINTP\\_-](#page-68-5)

**[SWS\_LinIf\_00321]** dThe LIN Interface shall start only a transmission of a TP message

**[SWS\_LinIf\_00322]** dThe sub-state-machine of the state [LINTP\\_INIT](#page-68-5) shall have the

**[SWS\_LinIf\_00323]** dThe LIN Interface shall set the sub-state of a channel to [LINTP\\_CHANNEL\\_BUSY](#page-68-7) when it has received a [FF](#page-14-13) or a [SF](#page-14-10) on the channel and it has detected it as a TP message (i.e. not conflicting with a configuration response from a

**[SWS\_LinIf\_00414]** dThe LIN Interface shall set the sub-state of a channel to [LINTP\\_CHANNEL\\_IDLE](#page-68-6) when it has successfully terminated the transmission or re-

**[SWS\_LinIf\_00688]** dThe LIN Interface shall set the sub-state of a channel to [LINTP\\_CHANNEL\\_IDLE](#page-68-6) when it has detected an unrecoverable error on this channel.c

Since all frames must follow the schedule table, also [LIN TP](#page-14-4) messages must do this.

The LIN master use the [MRF](#page-14-6) to transmit diagnostic data, while the LIN slave use the

**[SWS\_LinIf\_00671]** dAfter a transmission request from the upper layer, the LIN Interface shall call the function [PduR\\_LinTpCopyTxData](#page-119-16) with the [info](#page-119-17) pointer containing data buffer ([SduDataPtr](#page-86-26)) and data length ([SduLength](#page-86-27)) for each segment that is sent. The data length is 5 bytes (including SID) for [FF](#page-14-13), up to 6 bytes for [SF](#page-14-10) and 6 bytes for

70 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

if the channel is in the sub-state [LINTP\\_CHANNEL\\_IDLE](#page-68-6).c

LIN slave node or a configuration request from a LIN master node).c

All [LIN TP](#page-14-4) messages are using the [MRF](#page-14-6) and [SRF](#page-14-2) for transportation.

LIN response of the [SRF](#page-14-2) to transmit diagnostic data.

The upper layer copies the transmit data to the [info](#page-119-17).

state [LINTP\\_CHANNEL\\_IDLE](#page-68-6).c

state [LINTP\\_CHANNEL\\_BUSY](#page-68-7).c

ception of a [LIN TP](#page-14-4) message.c

<span id="page-69-0"></span>**7.6.3.3 [LIN TP](#page-14-4) transmission**

[CF](#page-14-14) (or less in case of the last [CF](#page-14-14)).c

[INIT](#page-68-5).c

**[SWS\_LinIf\_00329]** dIf the function [PduR\\_LinTpCopyTxData](#page-119-16) returns [BUFREQ\\_E\\_-](#page-86-34) [BUSY](#page-86-34), a LIN master node shall not send the next [MRF](#page-14-6) and a LIN slave node shall not

**[SWS\_LinIf\_00330]** dIf the function [PduR\\_LinTpCopyTxData](#page-119-16) returns [BUFREQ\\_E\\_-](#page-86-34) [BUSY](#page-86-34), the LIN Interface shall retry to copy the data via the function [PduR\\_LinTp-](#page-119-16)[CopyTxData](#page-119-16). For a master node, the LIN Interface shall retry to copy the data during the next processing of the [LinIf\\_MainFunction\\_<LinIfChannel.ShortName>](#page-118-2) until the transmit data is provided. For a slave node, the LIN Interface shall retry to copy the data after reception of a [SRF](#page-14-2) header until the transmit data is provided. For

the number of retries, refer to the configuration parameter [LinTpMaxBufReq](#page-202-1).c

slave node shall resume the response transmission to [SRF](#page-14-2) header.c

The LIN Interface does not support retransmission of corrupted data.

**[SWS\_LinIf\_00672]** dWhen the function [PduR\\_LinTpCopyTxData](#page-119-16) returns [BUFREQ\\_OK](#page-86-35), a LIN master node shall resume the transmission of the [MRF](#page-14-6) and a LIN

**[SWS\_LinIf\_00068]** dWhen the LIN Interface has transmitted a [SF](#page-14-10) or the last [CF](#page-14-14) as [MRF](#page-14-6) (LIN master) or [SRF](#page-14-2) response (LIN slave) successfully, it shall notify the upper layer by calling the function [PduR\\_LinTpTxConfirmation](#page-119-18) with the result [E\\_OK](#page-86-28).c

**[SWS\_LinIf\_00705]** dWhen calling [PduR\\_LinTpCopyTxData](#page-119-16), the LIN Interface shall

**7.6.3.4.1 Transmission error handling common for master and slave nodes**

calling the function [PduR\\_LinTpTxConfirmation](#page-119-18) with the result [E\\_NOT\\_OK](#page-86-1).c

**7.6.3.4.2 Transmission error handling for master nodes**

This section is only applicable to LIN master nodes.

**[SWS\_LinIf\_00073]** dIf the function [PduR\\_LinTpCopyTxData](#page-119-16) reports [BUFREQ\\_E\\_-](#page-86-36) [NOT\\_OK](#page-86-36), the LIN Interface shall abort the transmission and notify the upper layer by

**[SWS\_LinIf\_00069]** dIf a LIN error on the [MRF](#page-14-6) occurs (the return code of the function [Lin\\_GetStatus](#page-119-8) is [LIN\\_TX\\_HEADER\\_ERROR](#page-86-37) or [LIN\\_TX\\_ERROR](#page-86-24)), the LIN Interface

71 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

send a response to the next [SRF](#page-14-2) header.c

always set the parameter [retry](#page-119-19) to NULL.c

<span id="page-70-0"></span>**7.6.3.4 [LIN TP](#page-14-4) transmission error**

shall abort the transmission and notify the upper layer by calling the function [PduR\\_-](#page-119-18)

**[SWS\_LinIf\_00673]** dWhen the LIN Interface has aborted the transmission, it shall request a schedule table change to the applicative schedule by calling the function [BswM\\_LinTp\\_RequestMode](#page-119-15) with the parameter [LINTP\\_APPLICATIVE\\_SCHEDULE](#page-88-5)

<span id="page-71-2"></span>**[SWS\_LinIf\_00656]** dThe LIN Interface shall provide the [N\\_As](#page-14-11) timeout observation (configuration parameter [LinTpNas](#page-203-0)) in order to switch a schedule table from diagnostic schedule to applicative schedule in case the transmission for [MRF](#page-14-6) is not successful.c

**[SWS\_LinIf\_00657]** dThe LIN Interface shall start the [N\\_As](#page-14-11) timer after invocation of the function [Lin\\_SendFrame](#page-119-3) for [MRF](#page-14-6) ([FF](#page-14-13) or [CF](#page-14-14)) and stop after receiving LIN driver

dIn case of [N\\_As](#page-14-11) timeout occurrence the LIN Interface shall abort the transmission and request a schedule table change to the applicative schedule by calling the function [BswM\\_LinTp\\_RequestMode](#page-119-15) with the parameter [LINTP\\_APPLICATIVE\\_SCHEDULE](#page-88-5) (see [\[SWS\\_LinIf\\_00646\]](#page-67-1)). After successful completion or failure (e.g., since some other schedule table change is currently going on) of the schedule table switch, the LIN Interface shall notify the upper layer by calling the function [PduR\\_LinTpTxCon-](#page-119-18)

<span id="page-71-3"></span>**[SWS\_LinIf\_00660]** dThe LIN Interface shall provide the [N\\_Cs](#page-14-15) timeout observation (configuration parameter [LinTpNcs](#page-203-1)) in order to switch a schedule table from diagnostic schedule to applicative schedule in case the transmission for [MRF](#page-14-6) is not successful. (The ISO 17987 specifications define the following requirement: ([N\\_Cs](#page-14-15)+[N\\_As](#page-14-11)) < 0.9[\\*](#page-14-12)

**[SWS\_LinIf\_00661]** dThe LIN Interface shall start the [N\\_Cs](#page-14-15) timer after receiving LIN driver status as [LIN\\_TX\\_OK](#page-86-29) for [MRF](#page-14-6) ([FF](#page-14-13) or [CF](#page-14-14) except last [CF](#page-14-14)) by calling the function [Lin\\_GetStatus](#page-119-8) and stop after invocation of the function [Lin\\_SendFrame](#page-119-3) for [MRF](#page-14-6)

dIn case of [N\\_Cs](#page-14-15) timeout occurrence the LIN Interface shall abort the transmission and request a schedule table change to the applicative schedule by calling the function [BswM\\_LinTp\\_RequestMode](#page-119-15) with the parameter [LINTP\\_APPLICATIVE\\_SCHEDULE](#page-88-5)

72 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

status as [LIN\\_TX\\_OK](#page-86-29) for [MRF](#page-14-6) by calling the function [Lin\\_GetStatus](#page-119-8).c

[LinTpTxConfirmation](#page-119-18) with the result [E\\_NOT\\_OK](#page-86-1).c

(see [\[SWS\\_LinIf\\_00646\]](#page-67-1)).c

<span id="page-71-0"></span>**[SWS\_LinIf\_00658]**

[N\\_Cr](#page-14-12) timeout)c

(next [CF](#page-14-14)).c

<span id="page-71-1"></span>**[SWS\_LinIf\_00662]**

*Upstream requirements:* [SRS\\_Lin\\_01564](#page-27-3)

[firmation](#page-119-18) with the result [E\\_NOT\\_OK](#page-86-1).c

*Upstream requirements:* [SRS\\_Lin\\_01564](#page-27-3)

(see [\[SWS\\_LinIf\\_00646\]](#page-67-1)). After successful completion or failure (e.g., since some other schedule table change is currently going on) of the schedule table switch, the LIN Interface shall notify the upper layer by calling the function [PduR\\_LinTpTxCon-](#page-119-18)

**[SWS\_LinIf\_00796]** dIf a LIN error on the [SRF](#page-14-2) response occurs ([LinIf\\_Lin-](#page-117-1)[ErrorIndication](#page-117-1) is called after reception of a [SRF](#page-14-2) header), the LIN Interface shall abort the transmission and notify the upper layer by calling the function [PduR\\_LinTp-](#page-119-18)

**[SWS\_LinIf\_00797]** dIf the start of a new physical request ([SF](#page-14-10) or [FF](#page-14-13)) is received while transmission of a previously triggered physical request is ongoing, the LIN Interface shall abort the ongoing transmission. If the NAD matches the configured NAD of the slave node or the broadcast NAD, the LIN Interface shall accept the new physical re-

**[SWS\_LinIf\_00798]** dIf a functional request is received while transmission of a previously triggered physical request is ongoing, the LIN Interface shall ignore the functional

**[SWS\_LinIf\_00799]** dThe LIN Interface shall provide the [N\\_As](#page-14-11) timeout observation (configuration parameter [LinTpNas](#page-203-0)) in order to abort a requested transmission if no

**[SWS\_LinIf\_00800]** dThe LIN Interface shall start the [N\\_As](#page-14-11) timer for a [SF](#page-14-10) or [FF](#page-14-13) after invocation of the function [LinTp\\_Transmit](#page-106-0) with return value [E\\_OK](#page-86-28) and for a [CF](#page-14-14) after the LIN driver indicates the reception of a [SRF](#page-14-2) header with invocation of callback function [LinIf\\_HeaderIndication](#page-113-1) and shall stop the [N\\_As](#page-14-11) timer after the LIN driver confirms the response transmission for a [SRF](#page-14-2) header with invocation of callback func-

**[SWS\_LinIf\_00801]** dIn case of [N\\_As](#page-14-11) timeout occurrence the LIN Interface shall abort the transmission and notify the upper layer by calling the function [PduR\\_LinTpTx-](#page-119-18)

**[SWS\_LinIf\_00802]** dThe LIN Interface shall provide the [N\\_Cs](#page-14-15) timeout observation (configuration parameter [LinTpNcs](#page-203-1)) in order to abort an active transmission if no fur-

73 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

[firmation](#page-119-18) with the result [E\\_NOT\\_OK](#page-86-1).c

**7.6.3.4.3 Transmission error handling for slave nodes**

This section is only applicable to LIN slave nodes.

[TxConfirmation](#page-119-18) with the result [E\\_NOT\\_OK](#page-86-1).c

quest.c

request.c

[SRF](#page-14-2) header is received.c

tion [LinIf\\_TxConfirmation](#page-116-1).c

ther [SRF](#page-14-2) header is received.c

[Confirmation](#page-119-18) with the result [E\\_NOT\\_OK](#page-86-1).c

Note: ISO 17987-2 specification [\[5\]](#page-16-6) defines the following requirement: ([N\\_Cs](#page-14-15)+[N\\_As](#page-14-11)) <

**[SWS\_LinIf\_00803]** dThe LIN Interface shall start the [N\\_Cs](#page-14-15) timer after the LIN driver confirms the response transmission for a [SRF](#page-14-2) header with invocation of callback function [LinIf\\_TxConfirmation](#page-116-1) and stop after the LIN driver indicates the reception of a [SRF](#page-14-2) header with invocation of callback function [LinIf\\_HeaderIndication](#page-113-1).c

The LIN master node receives the TP message from the slaves in one or several [SRFs](#page-14-2).

The LIN slave node receives the TP message from the master in in one or several

Since the LIN Interface does not know when an external node is starting a TP message that the LIN Interface shall receive, it must have the possibility to store part of the TP

**[SWS\_LinIf\_00075]** dThe LIN Interface shall call the function [PduR\\_LinTp-](#page-119-20)[StartOfReception](#page-119-20) with an [info](#page-119-21) pointer and [TpSduLength](#page-119-22) when the start of a

[info](#page-119-21) is pointer to the buffer containing the received data ([SduDataPtr](#page-86-26)) and data length ([SduLength](#page-86-27)). The data length (including SID) is 5 bytes for [FF](#page-14-13) and up to 6

The output pointer parameter provides the LIN Interface with currently available receive

**[SWS\_LinIf\_00076]** dThe LIN Interface shall convert the received NAD from the trans-

**[SWS\_LinIf\_00674]** dAfter reception of each frame of a TP message ([SF](#page-14-10), [FF](#page-14-13) and [CF](#page-14-14)), the LIN Interface shall call the function [PduR\\_LinTpCopyRxData](#page-119-23) with an [info](#page-119-24) pointer containing received data ([SduDataPtr](#page-86-26)) and data length ([SduLength](#page-86-27)). The data length is 5 bytes (including SID) for [FF](#page-14-13), up to 6 bytes for [SF](#page-14-10) and 6 bytes for [CF](#page-14-14) (or

The output pointer parameter provides the LIN Interface with available receive buffer

74 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

The LIN Interface shall be prepared to receive TP messages anytime.

[MRFs](#page-14-6). The first [MRF](#page-14-6) in the TP message will always be a [FF](#page-14-13) or a [SF](#page-14-10).

TP message reception is indicated by the reception of a [FF](#page-14-13) or a [SF](#page-14-10).

mitting LIN node to an N-SDU Id that the upper layer understands.c

bytes for [SF](#page-14-10). [TpSduLength](#page-119-22) is the total length of the Sdu.c

The first [SRF](#page-14-2) in the TP message will always be a [FF](#page-14-13) or a [SF](#page-14-10).

0.9\*[N\\_Cr](#page-14-12) timeout

message.

buffer size.

less in case of the last [CF](#page-14-14)).c

size after data have been copied.

<span id="page-73-0"></span>**7.6.3.5 [LIN TP](#page-14-4) reception**

<span id="page-74-1"></span>**[SWS\_LinIf\_00078]**

*Upstream requirements:* [SRS\\_Lin\\_01564](#page-27-3)

[PduR\\_LinTpRxIndication](#page-119-25) with the result [E\\_OK](#page-86-28).c

<span id="page-74-0"></span>**7.6.3.6 Unavailability of receive buffer**

indicate that the required buffer is not available.

The LIN Interface handles this case differently.

without any further calls to PduR.c

with result [E\\_NOT\\_OK](#page-86-1).c

dWhen the LIN Interface has received the [SF](#page-14-10) or the last [CF](#page-14-14) of a TP message successfully, it shall request a schedule table change to the applicative schedule by calling the function [BswM\\_LinTp\\_RequestMode](#page-119-15) with the parameter [LINTP\\_APPLICA-](#page-88-5)[TIVE\\_SCHEDULE](#page-88-5) (see [\[SWS\\_LinIf\\_00646\]](#page-67-1)). After successful completion or failure (e.g., since some other schedule table change is currently going on) of the schedule table switch, the LIN Interface shall notify the upper layer by calling the function

The function [PduR\\_LinTpStartOfReception](#page-119-20) and [PduR\\_LinTpCopyRxData](#page-119-23) may

**7.6.3.6.1 Unavailability of receive buffer common for master and slave nodes**

**[SWS\_LinIf\_00676]** dIf the function [PduR\\_LinTpStartOfReception](#page-119-20) returns [BUFREQ\\_E\\_NOT\\_OK](#page-86-36) or [BUFREQ\\_E\\_OVFL](#page-86-38), the LIN Interface shall abort the reception

**[SWS\_LinIf\_00701]** dIf the function [PduR\\_LinTpStartOfReception](#page-119-20) returns [BUFREQ\\_OK](#page-86-35) with a smaller available buffer size than needed for the data received in the [First Frame](#page-14-16) of a TP message ([SF](#page-14-10) or [FF](#page-14-13)), the LIN Interface shall abort the reception and notify the upper layer by calling the function [PduR\\_LinTpRxIndication](#page-119-25)

<span id="page-74-2"></span>**[SWS\_LinIf\_00792]** dIf the function [PduR\\_LinTpCopyRxData](#page-119-23) returns [BUFREQ\\_E\\_-](#page-86-36) [NOT\\_OK](#page-86-36), the LIN Interface shall request a schedule table change to the applicative schedule by calling the function [BswM\\_LinTp\\_RequestMode](#page-119-15) with the parameter

75 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

**7.6.3.6.2 Unavailability of receive buffer for master nodes**

[LINTP\\_APPLICATIVE\\_SCHEDULE](#page-88-5) (see [\[SWS\\_LinIf\\_00646\]](#page-67-1)).c

<span id="page-75-0"></span>**[SWS\_LinIf\_00879]**

[LinTpCopyRxData](#page-119-23).c

with the result [E\\_NOT\\_OK](#page-86-1).c

*Upstream requirements:* [SRS\\_Lin\\_01564](#page-27-3)

dIf the function [PduR\\_LinTpCopyRxData](#page-119-23) returns [BUFREQ\\_E\\_NOT\\_OK](#page-86-36), the LIN Interface shall abort the reception and notify the upper layer by calling the function [PduR\\_LinTpRxIndication](#page-119-25) with the result [E\\_NOT\\_OK](#page-86-1), after successful completion or failure (e.g., since some other schedule table change is currently going on) of re-

<span id="page-75-1"></span>**[SWS\_LinIf\_00679]** dIf the function [PduR\\_LinTpCopyRxData](#page-119-23) returns [BUFREQ\\_OK](#page-86-35) with a smaller available buffer size than needed for the next [CF](#page-14-14), the LIN Interface shall

<span id="page-75-2"></span>**[SWS\_LinIf\_00086]** dIn case of [\[SWS\\_LinIf\\_00679\]](#page-75-1), the LIN Interface shall call the function [PduR\\_LinTpCopyRxData](#page-119-23) with a data length ([SduLength](#page-86-27)) 0 (zero) again during the next processing of the [LinIf\\_MainFunction\\_<LinIfChannel.Short-](#page-118-2)

**[SWS\_LinIf\_00680]** dIn case of [\[SWS\\_LinIf\\_00086\]](#page-75-2), when the buffer of sufficient size is available, the LIN Interface shall copy the received data via the function [PduR\\_-](#page-119-23)

<span id="page-75-3"></span>**[SWS\_LinIf\_00793]** dIf the function [PduR\\_LinTpCopyRxData](#page-119-23) returns [BUFREQ\\_OK](#page-86-35) with a smaller available buffer size than needed for the next [CF](#page-14-14), the LIN Interface shall call the function [PduR\\_LinTpCopyRxData](#page-119-23) with a data length ([SduLength](#page-86-27)) 0 (zero) again during the next processing of the [LinIf\\_MainFunction\\_<LinIfChannel.-](#page-118-2) [ShortName>](#page-118-2) until the available buffer size is big enough or the next [CF](#page-14-14) is received.c

**[SWS\_LinIf\_00677]** dIf the function [PduR\\_LinTpCopyRxData](#page-119-23) returns [BUFREQ\\_E\\_-](#page-86-36) [NOT\\_OK](#page-86-36), the LIN Interface shall abort the reception and notify the upper layer by calling

**[SWS\_LinIf\_00794]** dIn case of [\[SWS\\_LinIf\\_00793\]](#page-75-3), when the buffer of sufficient size is available, the LIN Interface shall copy the received data via the function [PduR\\_-](#page-119-23)

**[SWS\_LinIf\_00795]** dIn case of [\[SWS\\_LinIf\\_00793\]](#page-75-3), when the next [CF](#page-14-14) is received before the data of the current [CF](#page-14-14) could be copied, the LIN Interface shall abort the reception and notify the upper layer by calling the function [PduR\\_LinTpRxIndication](#page-119-25)

76 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

the function [PduR\\_LinTpRxIndication](#page-119-25) with the result [E\\_NOT\\_OK](#page-86-1).c

[LinTpCopyRxData](#page-119-23) and resume the transmission of LIN headers for [SRF](#page-14-2) ([CF](#page-14-14)).c

quired schedule table switch (see [\[SWS\\_LinIf\\_00646\]](#page-67-1) and [\[SWS\\_LinIf\\_00792\]](#page-74-2)).c

suspend the transmission of LIN headers for next [SRF](#page-14-2) ([CF](#page-14-14))c

**7.6.3.6.3 Unavailability of receive buffer for slave nodes**

[Name>](#page-118-2) until the available buffer size is big enough.c

<span id="page-76-0"></span>**7.6.3.7 [LIN TP](#page-14-4) reception error**

*Upstream requirements:* [SRS\\_Lin\\_01544](#page-26-8)

current [LIN TP](#page-14-4) message reception.c

*Upstream requirements:* [SRS\\_Lin\\_01544](#page-26-8)

[pRxIndication](#page-119-25) with the result [E\\_NOT\\_OK](#page-86-1).c

shall stop the current [LIN TP](#page-14-4) message reception.c

**7.6.3.7.2 [LIN TP](#page-14-4) reception error for master nodes**

<span id="page-76-1"></span>**[SWS\_LinIf\_00079]**

<span id="page-76-2"></span>**[SWS\_LinIf\_00651]**

with the result [E\\_NOT\\_OK](#page-86-1).c

shall ignore this LIN frame.c

ignore the [LIN TP](#page-14-4) message.c

checks the contents of received [SRFs](#page-14-2).

ignore this LIN frame.c

**7.6.3.7.1 [LIN TP](#page-14-4) reception error common for master and slave nodes**

dIn case an incorrect sequence number is received, the LIN Interface shall stop the

**[SWS\_LinIf\_00081]** dIn case an incorrect sequence number is received, the LIN Interface shall report this failure to PDU Router by calling the function [PduR\\_LinT-](#page-119-25)

dIn case a [FF](#page-14-13) or a [SF](#page-14-10) is received after a [CF](#page-14-14) which is not the last [CF](#page-14-14), the LIN Interface

**[SWS\_LinIf\_00653]** dIn case a [FF](#page-14-13) or a [SF](#page-14-10) is received after a [CF](#page-14-14), the LIN Interface shall report this failure to PDU Router by calling the function [PduR\\_LinTpRxIndication](#page-119-25)

**[SWS\_LinIf\_00696]** dIn case a [CF](#page-14-14) is received instead of a [FF](#page-14-13) or a [SF](#page-14-10), the LIN Interface

**[SWS\_LinIf\_00697]** dIn case an unknown PCI type is received, the LIN Interface shall

**[SWS\_LinIf\_00652]** dIn case an invalid data length is received (a [SF](#page-14-10) with a length of 0 (zero) or greater than 6, a [FF](#page-14-13) with a length of less than 7), the LIN Interface shall

If a LIN error occurs while receiving [SRF](#page-14-2), the LIN Interface checks the timeout of [SRF](#page-14-2) and does not notify a LIN error. If the reception of [SRF](#page-14-2) is successful, the LIN Interface

**[SWS\_LinIf\_00612]** dThe LIN Interface shall detect if the NAD (node address of addressed LIN slave) of a diagnostic response differs from the NAD of the request.c

77 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

<span id="page-77-3"></span>**[SWS\_LinIf\_00613]** dIn case an incorrect NAD is received and the configuration parameter [LinTpDropNotRequestedNad](#page-192-0) is TRUE, the LIN Interface shall stop the cur-

**[SWS\_LinIf\_00655]** dIn case an incorrect NAD is received and the configuration parameter [LinTpDropNotRequestedNad](#page-192-0) is TRUE, the LIN Interface shall report this failure to PDU Router by calling the function [PduR\\_LinTpRxIndication](#page-119-25) with the

**[SWS\_LinIf\_00648]** dIn case an incorrect NAD is received and the configuration parameter [LinTpDropNotRequestedNad](#page-192-0) is FALSE, the LIN Interface shall continue

<span id="page-77-0"></span>**[SWS\_LinIf\_00614]** dThe LIN Interface shall request a schedule table change to the applicative schedule by calling the function [BswM\\_LinTp\\_RequestMode](#page-119-15) with the parameter [LINTP\\_APPLICATIVE\\_SCHEDULE](#page-88-5) when it detects the error that is specified

**[SWS\_LinIf\_00080]** dThe LIN Interface shall start a new [LIN TP](#page-14-4) reception if it is receiving a [FF](#page-14-13) or a [SF](#page-14-10) when another [LIN TP](#page-14-4) reception is ongoing. The old message

In the situation where the LIN Interface (master) has encountered a permanent error (either by upper layer signaling permanent error or the bus indicated an erroneous frame) the slave continues to transmit the rest of the frames when the master transmits a [SRF](#page-14-2) header. The slave cannot know when the master has encountered a problem. The slave continues to transmit responses to the [SRF](#page-14-2) headers. This means that no

<span id="page-77-2"></span>**[SWS\_LinIf\_00664]** dThe LIN Interface shall provide the [N\\_Cr](#page-14-12) timeout observation (configuration parameter [LinTpNcr](#page-200-0)) in order to switch a schedule table from diagnostic schedule to applicative schedule in case the reception for [SRF](#page-14-2) is not successful.c

**[SWS\_LinIf\_00665]** dThe LIN Interface shall start the [N\\_Cr](#page-14-12) timer after receiving LIN driver status as [LIN\\_RX\\_OK](#page-86-10) for [SRF](#page-14-2) ([FF](#page-14-13) or [CF](#page-14-14) except last [CF](#page-14-14)) by calling the function [Lin\\_GetStatus](#page-119-8) and stop after receiving LIN driver status as [LIN\\_RX\\_OK](#page-86-10) for [SRF](#page-14-2)

dIn case of [N\\_Cr](#page-14-12) timeout occurrence the LIN Interface shall abort the reception and request a schedule table change to the applicative schedule by calling the function [BswM\\_LinTp\\_RequestMode](#page-119-15) with the parameter [LINTP\\_APPLICATIVE\\_SCHEDULE](#page-88-5)

78 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

rent [LIN TP](#page-14-4) message reception.c

the current [LIN TP](#page-14-4) message reception.c

shall be considered as lost.c

error-recovery is supported.

<span id="page-77-1"></span>**[SWS\_LinIf\_00666]**

in [\[SWS\\_LinIf\\_00613\]](#page-77-3) (see [\[SWS\\_LinIf\\_00646\]](#page-67-1)).c

(next [CF](#page-14-14)) by calling the function [Lin\\_GetStatus](#page-119-8).c

*Upstream requirements:* [SRS\\_Lin\\_01564](#page-27-3)

result [E\\_NOT\\_OK](#page-86-1).c

(see [\[SWS\\_LinIf\\_00646\]](#page-67-1)). After successful completion or failure (e.g., since some other schedule table change is currently going on) of the schedule table switch, the LIN Interface shall notify the upper layer by calling the function [PduR\\_LinTpRxIndi-](#page-119-25)

dThe LIN Interface shall provide the [P2](#page-14-1) timeout observation (configuration parameter [LinTpP2Timing](#page-193-0)) in order to switch a schedule table from diagnostic schedule to

**[SWS\_LinIf\_00618]** dThe LIN Interface shall start the [P2](#page-14-1) timer after invocation of the function [Lin\\_SendFrame](#page-119-3) for last [MRF](#page-14-6) ([SF](#page-14-10) or [CF](#page-14-14)) and stop after receiving LIN driver status as [LIN\\_RX\\_OK](#page-86-10) for [SRF](#page-14-2) ([SF](#page-14-10) or [FF](#page-14-13)) by calling the function [Lin\\_GetStatus](#page-119-8). Note that the [P2](#page-14-1) timeout monitoring shall be started only in [LIN TP](#page-14-4) diagnostic mode.c

dIn case of [P2](#page-14-1) timeout occurrence after a reception has been successfully started (i.e., call to [PduR\\_LinTpStartOfReception\(\)](#page-119-20) has been called and returned [BUFREQ\\_-](#page-86-35) [OK](#page-86-35)), the LIN Interface shall abort the reception and request a schedule table change to the applicative schedule by calling the function [BswM\\_LinTp\\_RequestMode\(\)](#page-119-15) with the parameter [LINTP\\_APPLICATIVE\\_SCHEDULE](#page-88-5) (see [\[SWS\\_LinIf\\_00646\]](#page-67-1)). After successful completion or failure (e.g., since some other schedule table change is currently going on) of the schedule table switch, the LIN Interface shall notify the upper layer by calling the function [PduR\\_LinTpRxIndication\(\)](#page-119-25) with the result [E\\_NOT\\_-](#page-86-1)

dIn case of [P2](#page-14-1) timeout occurrence before a reception has been successfully started (i.e., call to [PduR\\_LinTpStartOfReception\(\)](#page-119-20) did not take place or returned something different from [BUFREQ\\_OK](#page-86-35)), the LIN Interface shall request a schedule table change to the applicative schedule by calling the function [BswM\\_-](#page-119-15) [LinTp\\_RequestMode\(\)](#page-119-15) with the parameter [LINTP\\_APPLICATIVE\\_SCHEDULE](#page-88-5) (see

dThe LIN Interface shall provide UDS Response Pending handling. Therefore:

and forwarded to the PDU Router as any other response PDUs.

1. TP response PDUs containing an UDS response pending service are received

79 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

applicative schedule in case the reception for [SRF](#page-14-2) is not successful.c

[cation](#page-119-25) with the result [E\\_NOT\\_OK](#page-86-1).c

*Upstream requirements:* [SRS\\_Lin\\_01593](#page-27-10)

*Upstream requirements:* [SRS\\_Lin\\_01564](#page-27-3)

*Upstream requirements:* [SRS\\_Lin\\_01564](#page-27-3)

*Upstream requirements:* [SRS\\_Lin\\_01593](#page-27-10)

<span id="page-78-2"></span>**[SWS\_LinIf\_00617]**

<span id="page-78-0"></span>**[SWS\_LinIf\_00619]**

<span id="page-78-1"></span>**[SWS\_LinIf\_00877]**

[\[SWS\\_LinIf\\_00646\]](#page-67-1)).c

<span id="page-78-3"></span>**[SWS\_LinIf\_00621]**

[OK](#page-86-1).c

2. After reception of a response pending frame the [P2](#page-14-1) timeout timer is reloaded with

dIf more UDS response pending frames have been received than allowed (configuration parameter [LinTpMaxNumberOfRespPendingFrames](#page-193-2)), the LIN Interface shall abort the reception and request a schedule table change to the applicative schedule by calling the function [BswM\\_LinTp\\_RequestMode](#page-119-15) with the parameter [LINTP\\_AP-](#page-88-5)[PLICATIVE\\_SCHEDULE](#page-88-5) (see [\[SWS\\_LinIf\\_00646\]](#page-67-1)). After successful completion or failure (e.g., since some other schedule table change is currently going on) of the schedule table switch, the LIN Interface shall notify the upper layer by calling the function

**[SWS\_LinIf\_00804]** dThe LIN Interface shall provide the [N\\_Cr](#page-14-12) timeout observation (configuration parameter [LinTpNcr](#page-200-0)) in order to abort a running reception in case the

**[SWS\_LinIf\_00805]** dThe LIN Interface shall start/restart the [N\\_Cr](#page-14-12) timer after the LIN driver indicates the reception of a [MRF](#page-14-6) ([FF](#page-14-13) or [CF](#page-14-14) except last [CF](#page-14-14)) with invocation of callback function [LinIf\\_RxIndication](#page-114-1) and stop after the LIN driver indicates the reception of a [MRF](#page-14-6) (last [CF](#page-14-14)) with invocation of callback function [LinIf\\_RxIndica-](#page-114-1)

**[SWS\_LinIf\_00806]** dIn case of [N\\_Cr](#page-14-12) timeout occurrence the LIN Interface shall abort the reception and notify the upper layer by calling the function [PduR\\_LinTpRxIndi-](#page-119-25)

**[SWS\_LinIf\_00807]** dIf a new functional request is received while reception of a phys-

**[SWS\_LinIf\_00808]** dIf the start of new physical request ([SF](#page-14-10) or [FF](#page-14-13)) is received while reception of a physical request is ongoing, the LIN Interface shall stop the current [LIN](#page-14-4) [TP](#page-14-4) message reception (see also [\[SWS\\_LinIf\\_00651\]](#page-76-2)). If the received NAD matches

80 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

ical request is ongoing, the LIN Interface shall ignore the functional request.c

the configured NAD or broadcast NAD, the new request shall be accepted.c

the timeout time [P2\\*](#page-14-17)max (configuration parameter [LinTpP2Max](#page-193-1)).

*Upstream requirements:* [SRS\\_Lin\\_01593,](#page-27-10) [SRS\\_Lin\\_01564](#page-27-3)

[PduR\\_LinTpRxIndication](#page-119-25) with the result [E\\_NOT\\_OK](#page-86-1).c

**7.6.3.7.3 [LIN TP](#page-14-4) reception error for slave nodes**

no further [MRF](#page-14-6) are received.c

[cation](#page-119-25) with the result [E\\_NOT\\_OK](#page-86-1).c

[tion](#page-114-1).c

c

<span id="page-79-0"></span>**[SWS\_LinIf\_00623]**

<span id="page-80-0"></span>**7.7 Handling multiple channels and drivers**

are extended with the vendorId and a vendorApiInfix.

cases, multiple LIN drivers are used.

<span id="page-80-1"></span>**7.7.1 Multiple channels**

<span id="page-80-2"></span>**7.7.2 Multiple LIN drivers**

[pleDriversSupported](#page-151-1).c

[cvDriverSupported](#page-152-1).c

ters, variables, types and files.

<span id="page-80-3"></span>**7.7.3 Multiple LIN transceiver drivers**

types and files.

Infix.

[odeType](#page-162-2).

Normally, only one LIN driver (supporting multiple channels) is needed for the LIN Interface. However, in rare cases the ECU contains different LIN hardware. In such

**[SWS\_LinIf\_00461]** dEach channel of the LIN Interface shall have a unique internal channel index even when the LIN channels are located on different LIN Drivers. The channel index is derived from ComM channel ([LinIfComMNetworkHandleRef](#page-162-1)).c

The LIN node type of a LIN channel is determined by the choice container [LinIfN-](#page-162-2)

To be able to distinguish the LIN drivers, it is assumed that the LIN driver API names

**[SWS\_LinIf\_00462]** dThe allocation of each channel to a LIN Driver shall be pre-compile time configurable by the configuration parameter [LinIfMulti-](#page-151-1)

The LIN driver shall also have name extensions for all published parameters, variables,

To be able to distinguish the LIN transceiver drivers, it is assumed that the LIN transceiver driver API names are extended with the vendorId and a vendorApi-

**[SWS\_LinIf\_00560]** dThe allocation of each channel to a LIN transceiver driver shall be pre-compile time configurable by the configuration parameter [LinIfMultipleTr-](#page-152-1)

The LIN transceiver driver shall also have name extensions for all published parame-

81 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

<span id="page-81-0"></span>**7.8 Error classification**

<span id="page-81-13"></span><span id="page-81-12"></span><span id="page-81-11"></span><span id="page-81-10"></span><span id="page-81-9"></span><span id="page-81-8"></span><span id="page-81-7"></span><span id="page-81-1"></span>**7.8.1 Development Errors**

Initialization failed, e.g. selected configuration set

Referenced channel does not exist (identification

API service called with invalid parameter for LIN

API service called with invalid parameter for

d

doesn't exist

is out of range)

WakeupSource

master node.

<span id="page-81-6"></span><span id="page-81-5"></span><span id="page-81-2"></span>**7.8.2 Runtime Errors**

c

d

transceiver operation mode

<span id="page-81-3"></span>**[SWS\_LinIf\_00376] Definiton of development errors in module LinIf**

*Upstream requirements:* [SRS\\_BSW\\_00406,](#page-25-4) [SRS\\_BSW\\_00337,](#page-25-5) [SRS\\_BSW\\_00385,](#page-25-6) [SRS\\_BSW\\_-](#page-25-7) [00327,](#page-25-7) [SRS\\_BSW\\_00480,](#page-26-9) [SRS\\_BSW\\_00481](#page-26-10)

*Type of error Related error code Error value* API called without initialization of LIN Interface LINIF\_E\_UNINIT 0x00

API service called with wrong parameter LINIF\_E\_PARAMETER 0x30 API service called with invalid pointer LINIF\_E\_PARAM\_POINTER 0x40 Schedule request made in channel sleep LINIF\_E\_SCHEDULE\_REQUEST\_ERROR 0x51

Referenced transceiver state is not normal LINIF\_E\_TRCV\_NOT\_NORMAL 0x54

Note: The table covers the error codes for the LIN Interface and the LIN TP.

<span id="page-81-4"></span>**[SWS\_LinIf\_00729] Definiton of runtime errors in module LinIf**

*Upstream requirements:* [SRS\\_BSW\\_00452,](#page-26-11) [SRS\\_BSW\\_00385,](#page-25-6) [SRS\\_BSW\\_00327](#page-25-7)

*Type of error Related error code Error value* LIN frame error detected LINIF\_E\_RESPONSE 0x60

5

82 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

Note: The error code [LINIF\\_E\\_SCHEDULE\\_REQUEST\\_ERROR](#page-81-7) is only used by a LIN

LINIF\_E\_INIT\_FAILED 0x10

LINIF\_E\_NONEXISTENT\_CHANNEL 0x20

LINIF\_E\_TRCV\_INV\_MODE 0x53

LINIF\_E\_PARAM\_WAKEUPSOURCE 0x55

4 *Type of error Related error code Error value*

Note: The table covers the error codes for the LIN Interface and the LIN TP.

LINIF\_E\_NC\_NO\_RESPONSE 0x61

Slave did not answer on a node configuration

<span id="page-82-0"></span>**7.8.3 Production Errors**

**[SWS\_LinIf\_00881]** d

*Secondary Parameters:*

c

There are no Production Errors.

<span id="page-82-1"></span>**7.8.4 Extended Production Errors**

<span id="page-82-4"></span><span id="page-82-2"></span>**7.8.4.1 [LINTP\\_E\\_LINTPNAS\\_TIMEOUT\\_OCCURRED](#page-82-4)**

*Short Description:* A [N\\_As](#page-14-11) timeout is detected *Long Description:* LinIf ([LinTp](#page-14-0) part) shall report a

*Time Required:* Not applicable

*Monitor Frequency:* on event

*Detection Criteria:* Fail [N\\_As](#page-14-11) timer expired

<span id="page-82-5"></span><span id="page-82-3"></span>**7.8.4.2 [LINTP\\_E\\_LINTPNCS\\_TIMEOUT\\_OCCURRED](#page-82-5)**

active: None

*Error Name:* [LINTP\\_E\\_LINTPNAS\\_TIMEOUT\\_OCCURRED](#page-82-4)

[LINTP\\_E\\_LINTPNAS\\_TIMEOUT\\_OCCURRED](#page-82-4) Extended Production Error to DEM when a [N\\_As](#page-14-11) timeout is detected.

The condition under which the FAIL and/or PASS detection is

Pass [LinTp\\_Init\(\)](#page-105-2) function call

83 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

request

c

**[SWS\_LinIf\_00882]** d

*Secondary Parameters:*

**[SWS\_LinIf\_00883]** d

*Secondary Parameters:*

c

c

*Error Name:* [LINTP\\_E\\_LINTPNCS\\_TIMEOUT\\_OCCURRED](#page-82-5)

[LINTP\\_E\\_LINTPNCS\\_TIMEOUT\\_OCCURRED](#page-82-5) Extended Production Error to DEM when a [N\\_Cs](#page-14-15) timeout is detected.

[LINTP\\_E\\_LINTPNCR\\_TIMEOUT\\_OCCURRED](#page-83-2) Extended Production Error to DEM when a [N\\_Cr](#page-14-12) timeout is detected.

The condition under which the FAIL and/or PASS detection is

Pass [LinTp\\_Init\(\)](#page-105-2) function call

84 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

The condition under which the FAIL and/or PASS detection is

Pass [LinTp\\_Init\(\)](#page-105-2) function call

*Short Description:* A [N\\_Cs](#page-14-15) timeout is detected *Long Description:* LinIf ([LinTp](#page-14-0) part) shall report a

*Time Required:* Not applicable

*Monitor Frequency:* on event

*Detection Criteria:* Fail [N\\_Cs](#page-14-15) timer expired

<span id="page-83-2"></span><span id="page-83-0"></span>**7.8.4.3 [LINTP\\_E\\_LINTPNCR\\_TIMEOUT\\_OCCURRED](#page-83-2)**

*Short Description:* A [N\\_Cr](#page-14-12) timeout is detected *Long Description:* LinIf ([LinTp](#page-14-0) part) shall report a

*Time Required:* Not applicable

*Monitor Frequency:* on event

*Detection Criteria:* Fail [N\\_Cr](#page-14-12) timer expired

active: None

<span id="page-83-3"></span><span id="page-83-1"></span>**7.8.4.4 [LINTP\\_E\\_SWAPPED\\_CONSECUTIVE\\_FRAMES\\_RECEIVED](#page-83-3)**

active: None

*Error Name:* [LINTP\\_E\\_LINTPNCR\\_TIMEOUT\\_OCCURRED](#page-83-2)

**[SWS\_LinIf\_00884]** d

*Secondary Parameters:*

**[SWS\_LinIf\_00885]** d

*Secondary Parameters:*

c

c

*Error Name:* [LINTP\\_E\\_SWAPPED\\_CONSECUTIVE\\_FRAMES\\_RECEIVED](#page-83-3)

[Consecutive Frames](#page-14-5) are received. *Detection Criteria:* Fail Swapped [Consecutive Frames](#page-14-5) are received

Pass [LinTp\\_Init\(\)](#page-105-2) function call

[LINTP\\_E\\_SWAPPED\\_CONSECUTIVE\\_FRAMES\\_RECEIVED](#page-83-3)

The condition under which the FAIL and/or PASS detection is

[LINTP\\_E\\_DROPPED\\_CONSECUTIVE\\_FRAMES\\_DETECTED](#page-84-2)

The condition under which the FAIL and/or PASS detection is

Extended Production Error to DEM when missing

[Consecutive Frames](#page-14-5) are detected.

Pass [LinTp\\_Init\(\)](#page-105-2) function call

Extended Production Error to DEM when swapped

*Short Description:* A swapped [Consecutive Frame](#page-14-5) is received

active: None

<span id="page-84-2"></span><span id="page-84-0"></span>**7.8.4.5 [LINTP\\_E\\_DROPPED\\_CONSECUTIVE\\_FRAMES\\_DETECTED](#page-84-2)**

*Short Description:* Missing [Consecutive Frame](#page-14-5) is detected

active: None

*Time Required:* Not applicable

*Monitor Frequency:* on event

*Long Description:* LinIf ([LinTp](#page-14-0) part) shall report a

*Error Name:* [LINTP\\_E\\_DROPPED\\_CONSECUTIVE\\_FRAMES\\_DETECTED](#page-84-2)

*Detection Criteria:* Fail Missing [Consecutive Frame](#page-14-5) is detected

<span id="page-84-3"></span><span id="page-84-1"></span>**7.8.4.6 [LINIF\\_E\\_SCHEDULE\\_TABLE\\_SWITCH\\_REQUEST\\_NOT\\_ACCEPTED](#page-84-3)**

85 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

*Time Required:* Not applicable

*Monitor Frequency:* on event

*Long Description:* LinIf ([LinTp](#page-14-0) part) shall report a

**[SWS\_LinIf\_00886]** d

*Secondary Parameters:*

c

*Error Name:* [LINIF\\_E\\_SCHEDULE\\_TABLE\\_SWITCH\\_REQUEST\\_NOT\\_-](#page-84-3)

*Long Description:* LinIf shall report a [LINIF\\_E\\_SCHEDULE\\_TABLE\\_SWITCH\\_-](#page-84-3)

*Detection Criteria:* Fail [LinIf\\_ScheduleRequest](#page-92-1) returned [E\\_NOT\\_OK](#page-86-1)

86 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

Pass [LinTp\\_Init\(\)](#page-105-2) function call

[REQUEST\\_NOT\\_ACCEPTED](#page-84-3) Extended Production Error to DEM

The condition under which the FAIL and/or PASS detection is

when [LinIf\\_ScheduleRequest](#page-92-1) returned [E\\_NOT\\_OK](#page-86-1).

[ACCEPTED](#page-84-3)

active: None

*Time Required:* Not applicable

*Monitor Frequency:* on event

*Short Description:* Schedule table switch request not accepted

<span id="page-86-4"></span>**8 API specification**

*Upstream requirements:* [SRS\\_BSW\\_00413](#page-26-12)

*Module Header File Imported Type* Com Com.h [Com\\_SignalIdType](#page-86-39)

<span id="page-86-59"></span><span id="page-86-58"></span><span id="page-86-57"></span><span id="page-86-56"></span><span id="page-86-55"></span><span id="page-86-54"></span><span id="page-86-53"></span><span id="page-86-28"></span><span id="page-86-1"></span><span id="page-86-0"></span>In this section, all types included from the following modules are listed:

<span id="page-86-9"></span>**[SWS\_LinIf\_00469] Definition of imported datatypes of module LinIf**

ComStack\_Types.h [BufReq\\_ReturnType](#page-86-40) ComStack\_Types.h [NetworkHandleType](#page-86-2)

ComStack\_Types.h [TpDataStateType](#page-86-45)

Lin\_GeneralTypes.h [Lin\\_PduType](#page-86-51) Lin\_GeneralTypes.h [Lin\\_SlaveErrorType](#page-86-52)

Lin\_GeneralTypes.h [Lin\\_StatusType](#page-86-23) Lin\_GeneralTypes.h [LinTrcv\\_TrcvModeType](#page-86-0)

Std\_Types.h [Std\\_VersionInfoType](#page-86-56)

Lin\_GeneralTypes.h [LinTrcv\\_TrcvWakeupModeType](#page-86-53)

Lin\_GeneralTypes.h [LinTrcv\\_TrcvWakeupReasonType](#page-86-54)

87 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

Lin\_GeneralTypes.h [Lin\\_FrameCsModelType](#page-86-47) Lin\_GeneralTypes.h [Lin\\_FrameDlType](#page-86-48) Lin\_GeneralTypes.h [Lin\\_FramePidType](#page-86-49) Lin\_GeneralTypes.h [Lin\\_FrameResponseType](#page-86-50)

EcuM EcuM.h [EcuM\\_WakeupSourceType](#page-86-46)

Std Std\_Types.h [Std\\_ReturnType](#page-86-55)

ComStack\_Types.h [PduIdType](#page-86-41) ComStack\_Types.h [PduInfoType](#page-86-42) ComStack\_Types.h [PduLengthType](#page-86-43) ComStack\_Types.h [RetryInfoType](#page-86-44) ComStack\_Types.h [TPParameterType](#page-86-3)

<span id="page-86-5"></span>**8.1 Imported types**

<span id="page-86-52"></span><span id="page-86-51"></span><span id="page-86-50"></span><span id="page-86-49"></span><span id="page-86-48"></span><span id="page-86-47"></span><span id="page-86-46"></span><span id="page-86-45"></span><span id="page-86-44"></span><span id="page-86-43"></span><span id="page-86-42"></span><span id="page-86-41"></span><span id="page-86-40"></span><span id="page-86-39"></span><span id="page-86-38"></span><span id="page-86-37"></span><span id="page-86-36"></span><span id="page-86-35"></span><span id="page-86-34"></span><span id="page-86-33"></span><span id="page-86-32"></span><span id="page-86-31"></span><span id="page-86-30"></span><span id="page-86-29"></span><span id="page-86-27"></span><span id="page-86-26"></span><span id="page-86-25"></span><span id="page-86-24"></span><span id="page-86-23"></span><span id="page-86-22"></span><span id="page-86-21"></span><span id="page-86-20"></span><span id="page-86-19"></span><span id="page-86-18"></span><span id="page-86-17"></span><span id="page-86-16"></span><span id="page-86-15"></span><span id="page-86-14"></span><span id="page-86-13"></span><span id="page-86-12"></span><span id="page-86-11"></span><span id="page-86-10"></span><span id="page-86-8"></span><span id="page-86-7"></span><span id="page-86-6"></span><span id="page-86-3"></span><span id="page-86-2"></span>**8.1.1 Standard types**

d

Comtype

Lin

LinTrcv

c

selectable and followed by LIN Interface. Value is unique per LIN channel/controller, but not per

ECU.

<span id="page-87-0"></span>**8.1.2 Type definitions**

d

c

*Elements*

c

<span id="page-87-4"></span><span id="page-87-1"></span>**8.1.2.1 [LinIf\\_SchHandleType](#page-87-5)**

This type is only applicable for LIN master nodes.

*Upstream requirements:* [SRS\\_BSW\\_00413](#page-26-12)

*Name* LinIf\_SchHandleType

*Kind* Type *Derived from* uint8

*Available via* LinIf.h

<span id="page-87-2"></span>**8.1.2.2 [LinIf\\_ConfigType](#page-87-6)**

*Name* LinIf\_ConfigType *Kind* Structure

*Available via* LinIf.h

This section shows the definitions of the types used in the LIN Interface.

<span id="page-87-3"></span>**[SWS\_LinIf\_00197] Definition of datatype LinIf\_SchHandleType**

channel/controller, but not per ECU.

**[SWS\_LinIf\_00668] Definition of datatype LinIf\_ConfigType** d

<span id="page-87-6"></span>implementation specific *Type* –

*Comment* –

The number of schedule tables is limited to 255

*Range* NULL\_SCHEDULE 0x00 The NULL\_SCHEDULE.

*Description* Index of the schedule table that is selectable and followed by LIN Interface. Value is unique per LIN

*Description* A pointer to an instance of this structure will be used in the initialization of the LIN Interface.

The outline of the structure is defined in chapter 10 Configuration Specification.

88 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

<span id="page-87-5"></span>range 1..255 Index of the schedule table that is

<span id="page-88-0"></span>**8.1.2.3 [LinTp\\_ConfigType](#page-88-6)**

*Name* LinTp\_ConfigType

*Kind* Structure

*Available via* LinIf.h

<span id="page-88-1"></span>**8.1.2.4 [LinTp\\_Mode](#page-88-7)**

*Name* LinTp\_Mode *Kind* Enumeration

*Available via* LinIf.h

<span id="page-88-2"></span>**8.2 LIN Interface API**

*Elements*

c

*Range*

c

**[SWS\_LinIf\_00426] Definition of datatype LinTp\_ConfigType** d

*Description* This is the base type for the configuration of the LIN Transport Protocol

A pointer to an instance of this structure will be used in the initialization of the LIN Transport

<span id="page-88-4"></span><span id="page-88-3"></span>– Applicative schedule is selected

LINTP\_DIAG\_REQUEST – Master request schedule table is selected

LINTP\_DIAG\_RESPONSE – Slave response schedule table is selected

*Description* This type denotes which Schedule table can be requested by LIN TP during diagnostic session

89 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

The outline of the structure is defined in chapter 10 Configuration Specification

<span id="page-88-6"></span>implementation specific *Type* –

Protocol.

This type is only applicable for LIN master nodes.

<span id="page-88-7"></span>LINTP\_APPLICATIVE\_

This is a list of API calls provided for upper layer modules.

<span id="page-88-5"></span>SCHEDULE

**[SWS\_LinIf\_00629] Definition of datatype LinTp\_Mode** d

*Comment* –

<span id="page-89-0"></span>**8.2.1 [LinIf\\_Init](#page-89-3)**

*Service Name* LinIf\_Init

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* LinIf.h

<span id="page-89-2"></span>**[SWS\_LinIf\_00373]**

master nodes.c

configuration descriptor.c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void LinIf\_Init (

)

*Description* Initializes the LIN Interface.

[00170](#page-25-13)

d

c

<span id="page-89-1"></span>**[SWS\_LinIf\_00198] Definition of API function LinIf\_Init**

[01569,](#page-27-11) [SRS\\_BSW\\_00414](#page-26-14)

*Parameters (in)* ConfigPtr Pointer to the LIN Interface configuration

<span id="page-89-3"></span>[const LinIf\\_ConfigType\\*](#page-87-6) ConfigPtr

*Upstream requirements:* [SRS\\_BSW\\_00101,](#page-25-8) [SRS\\_BSW\\_00416,](#page-26-13) [SRS\\_BSW\\_00358,](#page-25-9) [SRS\\_Lin\\_-](#page-27-11)

*Upstream requirements:* [SRS\\_BSW\\_00344,](#page-25-10) [SRS\\_BSW\\_00404,](#page-25-11) [SRS\\_BSW\\_00405,](#page-25-12) [SRS\\_BSW\\_-](#page-25-13)

dThe function [LinIf\\_Init](#page-89-3) shall accept a parameter that references to a LIN Interface

**[SWS\_LinIf\_00233]** dThe function [LinIf\\_Init](#page-89-3) shall set the schedule type [NULL\\_-](#page-87-4) [SCHEDULE](#page-87-4) for each configured channel. This requirement is only applicable to LIN

90 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

<span id="page-90-0"></span>**8.2.2 [LinIf\\_GetVersionInfo](#page-90-4)**

d

c

d

*Upstream requirements:* [SRS\\_BSW\\_00407](#page-25-14)

*Syntax* void LinIf\_GetVersionInfo (

*Description* Returns the version information of this module.

the development error code [LINIF\\_E\\_PARAM\\_POINTER](#page-81-8).c

<span id="page-90-3"></span>**[SWS\_LinIf\_00201] Definition of API function LinIf\_Transmit**

<span id="page-90-6"></span>[PduIdType](#page-86-41) TxPduId,

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId Identifier of the PDU to be transmitted

[const PduInfoType\\*](#page-86-42) PduInfoPtr

<span id="page-90-8"></span><span id="page-90-7"></span>PduInfoPtr Length of and pointer to the PDU data and pointer to MetaData.

5

91 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

<span id="page-90-5"></span>)

*Service Name* LinIf\_GetVersionInfo

*Service ID [hex]* 0x03

*Return value* None

*Available via* LinIf.h

<span id="page-90-1"></span>**8.2.3 [LinIf\\_Transmit](#page-90-6)**

*Upstream requirements:* [SRS\\_Lin\\_01571](#page-27-2)

*Syntax* [Std\\_ReturnType](#page-86-55) LinIf\_Transmit (

)

*Service Name* LinIf\_Transmit

*Sync/Async* Synchronous

*Service ID [hex]* 0x49

*Parameters (inout)* None

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

<span id="page-90-2"></span>**[SWS\_LinIf\_00340] Definition of API function LinIf\_GetVersionInfo**

<span id="page-90-4"></span>[Std\\_VersionInfoType\\*](#page-86-56) versioninfo

*Parameters (out)* versioninfo Pointer to where to store the version information of this module.

**[SWS\_LinIf\_00640]** dIf development error detection is enabled and the parameter [versioninfo](#page-90-5) has an invalid value, the function [LinIf\\_GetVersionInfo](#page-90-4) shall raise

E\_NOT\_OK: Transmit request has not been accepted.

4

Note: [TxPduId](#page-90-7) is the identifier of LIN frame for upper layer (not the LIN protected ID). This parameter is used to determine the corresponding LIN protected ID (PID) and implicitly the LIN Driver instance as well as the corresponding LIN Controller device.

**[SWS\_LinIf\_00105]** dThe function [LinIf\\_Transmit](#page-90-6) shall indicate a request from an

**[SWS\_LinIf\_00341]** dThe function [LinIf\\_Transmit](#page-90-6) shall only mark a [Sporadic](#page-15-3) [frame](#page-15-3) (LIN master node) or an [Event-triggered frame](#page-29-6) (LIN slave node) as pend-

**[SWS\_LinIf\_00700]** dThe function [LinIf\\_Transmit](#page-90-6) shall also return [E\\_OK](#page-86-28) in case the Pdu belongs to a non-[Sporadic frame](#page-15-3) (LIN master node) or non-[Event-trig-](#page-29-6)

**[SWS\_LinIf\_00106]** dThe function [LinIf\\_Transmit](#page-90-6) shall tolerate repeated invocations while the [Sporadic frame](#page-15-3) (LIN master node) or [Event-triggered frame](#page-29-6)

**[SWS\_LinIf\_00570]** dIf development error detection is enabled and the parameter [PduInfoPtr](#page-90-8) has an invalid value, the function [LinIf\\_Transmit](#page-90-6) shall raise the de-

**[SWS\_LinIf\_00575]** dIf development error detection is enabled and the parameter [TxPduId](#page-90-7) has an invalid value, the function [LinIf\\_Transmit](#page-90-6) shall raise the develop-

**[SWS\_LinIf\_00719]** d[LinIf\\_Transmit\(\)](#page-90-6) shall return [E\\_NOT\\_OK](#page-86-1) in case the LinIf's current schedule is [NULL\\_SCHEDULE](#page-87-4). This requirement is only applicable to LIN mas-

Caveats: The LIN Interface has to be initialized with a call of [LinIf\\_Init](#page-89-3) before this

92 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

*Return value* [Std\\_ReturnType](#page-86-55) E\_OK: Transmit request has been accepted.

upper layer to transmit a frame specified by the parameter [TxPduId](#page-90-7).c

ing for transmission and shall ignore other frame types.c

velopment error code [LINIF\\_E\\_PARAM\\_POINTER](#page-81-8).c

API service may be called, see [SRS\_BSW\_00487].

ment error code [LINIF\\_E\\_PARAMETER](#page-81-9).c

ter nodes.c

[gered frame](#page-29-6) (LIN slave node) and LIN Interface is initialized.c

*Parameters (out)* None

*Available via* LinIf.h

(LIN slave node) is still pending.c

c

*Description* Requests transmission of a PDU.

E\_NOT\_OK: Schedule table switch request has not been accepted

- referenced channel does not exist (identification is out of range) - referenced schedule table does not exist (identification is out of

due to one of the following reasons: - LIN Interface has not been initialized

<span id="page-92-2"></span>**8.2.4 [LinIf\\_ScheduleRequest](#page-92-1)**

*Upstream requirements:* [SRS\\_Lin\\_01564](#page-27-3)

*Service Name* LinIf\_ScheduleRequest

*Service ID [hex]* 0x05

*Parameters (inout)* None *Parameters (out)* None

*Available via* LinIf.h

LIN Interface configuration.

schedule table manager to be executed.c

set of schedule tables that are selectable at run-time.

error code [LINIF\\_E\\_NONEXISTENT\\_CHANNEL](#page-81-10).c

*Sync/Async* Asynchronous *Reentrancy* Reentrant

)

d

c

able only if the ECU has any LIN master channel).

*Syntax* [Std\\_ReturnType](#page-86-55) LinIf\_ScheduleRequest (

*Parameters (in)* Channel Channel index.

*Description* Requests a schedule table to be executed.

Only used for LIN master nodes.

The service [LinIf\\_ScheduleRequest](#page-92-1) is only applicable to LIN master node (avail-

<span id="page-92-0"></span>**[SWS\_LinIf\_00202] Definition of API function LinIf\_ScheduleRequest**

<span id="page-92-1"></span>[NetworkHandleType](#page-86-2) Channel,

[LinIf\\_SchHandleType](#page-87-5) ScheduleTableIdx

<span id="page-92-3"></span>ScheduleTableIdx Index of the scheduled table

range) - State is sleep

The schedule tables are configured by the [LinIfScheduleTable](#page-174-1) container in the

**[SWS\_LinIf\_00389]** dThe function [LinIf\\_ScheduleRequest](#page-92-1) shall request the

It is possible that each [Channel](#page-92-3) has multiple schedule tables. Each [Channel](#page-92-3) has a

**[SWS\_LinIf\_00563]** dIf development error detection is enabled and an invalid [Chan](#page-92-3)[nel](#page-92-3) is given, the function [LinIf\\_ScheduleRequest](#page-92-1) shall raise the development

93 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

*Return value* [Std\\_ReturnType](#page-86-55) E\_OK: Schedule table request has been accepted.

**[SWS\_LinIf\_00567]** dIf development error detection is enabled and an invalid schedule table is given or the corresponding [Channel](#page-92-3) is in the state [LINIF\\_CHANNEL\\_-](#page-50-0) [SLEEP](#page-50-0), the function [LinIf\\_ScheduleRequest](#page-92-1) shall raise the development error

**[SWS\_LinIf\_00858]** dThe function [LinIf\\_ScheduleRequest](#page-92-1) is only available if the LinIf module is configured as LIN master node on at least one channel. In a pure LIN slave configuration, this function is not available. This depends on the configuration

Caveats: The LIN Interface has to be initialized with a call of [LinIf\\_Init](#page-89-3) before this

code [LINIF\\_E\\_SCHEDULE\\_REQUEST\\_ERROR](#page-81-7).c

API service may be called, see [SRS\_BSW\_00487].

*Syntax* [Std\\_ReturnType](#page-86-55) LinIf\_GotoSleep (

<span id="page-93-3"></span>)

<span id="page-93-1"></span>**[SWS\_LinIf\_00204] Definition of API function LinIf\_GotoSleep**

<span id="page-93-2"></span>[NetworkHandleType](#page-86-2) Channel

*Parameters (in)* Channel Identification of the LIN channel.

*Description* Initiates a transition into the Sleep Mode on the selected channel.

*Return value* [Std\\_ReturnType](#page-86-55) E\_OK: Request to go to sleep has been accepted or sleep

state

**[SWS\_LinIf\_00488]** dThe function [LinIf\\_GotoSleep](#page-93-2) shall initiate a transition into sleep mode on the selected [Channel](#page-93-3). (see [\[SWS\\_LinIf\\_00453\]](#page-51-2), [\[SWS\\_LinIf\\_00597\]](#page-52-0)

94 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

transition is already in progress or controller is already in sleep

one or more of the following reasons: - LIN Interface has not been initialized

E\_NOT\_OK: Request to go to sleep has not been accepted due to

- referenced channel does not exist (identification is out of range)

parameter [LinIfNodeType](#page-162-2).c

<span id="page-93-0"></span>**8.2.5 [LinIf\\_GotoSleep](#page-93-2)**

d

c

*Upstream requirements:* [SRS\\_Lin\\_01523](#page-26-15)

*Service Name* LinIf\_GotoSleep

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x06

*Parameters (inout)* None *Parameters (out)* None

*Available via* LinIf.h

and [\[SWS\\_LinIf\\_00757\]](#page-54-3))c

**[SWS\_LinIf\_00564]** dIf development error detection is enabled and an invalid [Chan](#page-93-3)[nel](#page-93-3) is given, the function [LinIf\\_GotoSleep](#page-93-2) shall raise the development error code

**[SWS\_LinIf\_00113]** dThe function [LinIf\\_GotoSleep](#page-93-2) shall have no effect on the channel referenced by the parameter [Channel](#page-93-3) if the channel is already in the sleep

For LIN master nodes, the function [LinIf\\_GotoSleep](#page-93-2) will start the process of putting

For LIN slave nodes, the function [LinIf\\_GotoSleep](#page-93-2) sets the cluster directly into

Caveats: The LIN Interface has to be initialized with a call of [LinIf\\_Init](#page-89-3) before this

*Return value* [Std\\_ReturnType](#page-86-55) E\_OK: Request to wake up has been accepted or the controller is

95 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

not in sleep state.

one or more of the following reasons: - LIN Interface has not been initialized

- Lin\_Wakeup has returned E\_NOT\_OK - Lin\_WakeupInternal has returned E\_NOT\_OK

E\_NOT\_OK: Request to wake up has not been accepted due to

- referenced channel does not exist (identification is out of range)

[LINIF\\_E\\_NONEXISTENT\\_CHANNEL](#page-81-10).c

the cluster into sleep and not do it immediately.

sleep after sleep indication by the master node.

*Upstream requirements:* [SRS\\_Lin\\_01515](#page-26-16)

*Syntax* [Std\\_ReturnType](#page-86-55) LinIf\_Wakeup (

<span id="page-94-3"></span>)

*Description* Initiates the wake up process.

*Service Name* LinIf\_Wakeup

*Sync/Async* Asynchronous *Reentrancy* Reentrant

*Service ID [hex]* 0x07

*Parameters (inout)* None *Parameters (out)* None

*Available via* LinIf.h

API service may be called, see [SRS\_BSW\_00487].

<span id="page-94-2"></span>**[SWS\_LinIf\_00205] Definition of API function LinIf\_Wakeup**

<span id="page-94-0"></span>[NetworkHandleType](#page-86-2) Channel

*Parameters (in)* Channel Identification of the LIN channel.

state.c

d

c

<span id="page-94-1"></span>**8.2.6 [LinIf\\_Wakeup](#page-94-0)**

**[SWS\_LinIf\_00432]** dWhen the referenced [Channel](#page-94-3) is not in the sleep state, the function [LinIf\\_Wakeup](#page-94-0) will not forward the call to the LIN driver. In this case, it will simu-

**[SWS\_LinIf\_00296]** dThe function [LinIf\\_Wakeup](#page-94-0) shall call the function [Lin\\_-](#page-119-6) [Wakeup](#page-119-6) of the LIN Driver module to transmit a wake-up request on the selected [Channel](#page-94-3), if the [Channel](#page-94-3) is in the channel state [LINIF\\_CHANNEL\\_SLEEP](#page-50-0) and the

**[SWS\_LinIf\_00713]** dThe function [LinIf\\_Wakeup](#page-94-0) shall call the function [Lin\\_Wake](#page-119-7)[upInternal](#page-119-7) of the LIN Driver module to set selected [Channel](#page-94-3) to the wakeup state, if the [Channel](#page-94-3) is in the channel state [LINIF\\_CHANNEL\\_SLEEP](#page-50-0) and the wakeup flag

**[SWS\_LinIf\_00714]** dThe function [LinIf\\_Wakeup](#page-94-0) shall clear the wakeup flag of the

**[SWS\_LinIf\_00720]** dIf the function [Lin\\_Wakeup](#page-119-6) returns [E\\_NOT\\_OK](#page-86-1), the function [LinIf\\_Wakeup](#page-94-0) shall return [E\\_NOT\\_OK](#page-86-1) and not change the status of the wakeup flag.c

**[SWS\_LinIf\_00721]** dIf the function [Lin\\_WakeupInternal](#page-119-7) returns [E\\_NOT\\_OK](#page-86-1), the function [LinIf\\_Wakeup](#page-94-0) shall return [E\\_NOT\\_OK](#page-86-1) and not change the status of the

**[SWS\_LinIf\_00565]** dIf development error detection is enabled and an invalid [Chan](#page-94-3)[nel](#page-94-3) is given, the function [LinIf\\_Wakeup](#page-94-0) shall raise the development error code

Caveats: The LIN Interface has to be initialized with a call of [LinIf\\_Init](#page-89-3) before this

96 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

wakeup flag of the selected [Channel](#page-94-3) is not set. (see [\[SWS\\_LinIf\\_00716\]](#page-113-3))c

of the selected [Channel](#page-94-3) is set. (see [\[SWS\\_LinIf\\_00716\]](#page-113-3))c

late a successful wakeup by returning [E\\_OK](#page-86-28).c

selected [Channel](#page-94-3).c

wakeup flag.c

[LINIF\\_E\\_NONEXISTENT\\_CHANNEL](#page-81-10).c

API service may be called, see [SRS\_BSW\_00487].

<span id="page-96-0"></span>**8.2.7 [LinIf\\_SetTrcvMode](#page-96-2)**

*Service Name* LinIf\_SetTrcvMode

*Service ID [hex]* 0x08

*Parameters (inout)* None *Parameters (out)* None

*Available via* LinIf.h

by [LinTrcv\\_SetOpMode](#page-119-26).c

*Sync/Async* Synchronous *Reentrancy* Reentrant

)

*Syntax* [Std\\_ReturnType](#page-86-55) LinIf\_SetTrcvMode (

*Description* Set the given LIN transceiver to the given mode.

[NONEXISTENT\\_CHANNEL](#page-81-10) to the default error tracer.c

[LINIF\\_E\\_TRCV\\_INV\\_MODE](#page-81-11) to the default error tracer.c

d

c

<span id="page-96-1"></span>**[SWS\_LinIf\_00544] Definition of API function LinIf\_SetTrcvMode** *Upstream requirements:* [SRS\\_Lin\\_01584,](#page-27-12) [SRS\\_Lin\\_01585,](#page-27-13) [SRS\\_Lin\\_01586](#page-27-14)

<span id="page-96-2"></span>[NetworkHandleType](#page-86-2) Channel,

*Parameters (in)* Channel Identification of the LIN channel

[LinTrcv\\_TrcvModeType](#page-86-0) TransceiverMode

<span id="page-96-4"></span><span id="page-96-3"></span>TransceiverMode Requested mode transition

*Return value* [Std\\_ReturnType](#page-86-55) E\_OK: Will be returned, if the transceiver state has been changed

**[SWS\_LinIf\_00536]** dThis service shall call the underlying function [LinTrcv\\_SetOp-](#page-119-26)[Mode\(LinNetwork, OpMode\)](#page-119-26) for the corresponding requested LIN transceiver.c

**[SWS\_LinIf\_00537]** dThis API shall be applicable to all LIN transceivers with all values

**[SWS\_LinIf\_00538]** dThe API [LinIf\\_SetTrcvMode](#page-96-2) returns the value that is returned

**[SWS\_LinIf\_00539]** dIf development error detection is enabled and an invalid value for [Channel](#page-96-3) is given, the function [LinIf\\_SetTrcvMode](#page-96-2) shall report [LINIF\\_E\\_-](#page-81-10)

**[SWS\_LinIf\_00540]** dIf development error detection is enabled and an invalid mode is requested for [TransceiverMode](#page-96-4), the function [LinIf\\_SetTrcvMode](#page-96-2) shall report

97 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

independent if the transceiver hardware supports these modes or not.c

to the requested mode.

state has not been changed.

E\_NOT\_OK: Will be returned, if the transceiver state change has failed or the parameter is out of the allowed range. The previous

**[SWS\_LinIf\_00634]** dThe function [LinIf\\_SetTrcvMode](#page-96-2) is required only if at least one LIN channel uses the LIN transceiver driver. This function shall be pre-compile time configurable On/Off by the configuration parameter [LinIfTrcvDriverSupported](#page-154-1).c

Caveats: The LIN Interface has to be initialized with a call of [LinIf\\_Init](#page-89-3) before this

API service may be called, see [SRS\_BSW\_00487].

*Syntax* [Std\\_ReturnType](#page-86-55) LinIf\_GetTrcvMode (

<span id="page-97-1"></span>**[SWS\_LinIf\_00545] Definition of API function LinIf\_GetTrcvMode**

<span id="page-97-2"></span>[NetworkHandleType](#page-86-2) Channel,

*Parameters (in)* Channel Identification of the LIN channel

*Description* Returns the actual state of a LIN Transceiver Driver.

[NONEXISTENT\\_CHANNEL](#page-81-10) to the default error tracer.c

raise the development error code [LINIF\\_E\\_PARAM\\_POINTER](#page-81-8).c

[LinTrcv\\_TrcvModeType\\*](#page-86-0) TransceiverModePtr

*Parameters (out)* TransceiverModePtr Pointer to a memory location where output value will be stored. *Return value* [Std\\_ReturnType](#page-86-55) E\_OK: The call of the LIN Transceiver Driver's API service has

<span id="page-97-4"></span>returned E\_OK.

is NULL.

**[SWS\_LinIf\_00541]** dThis service shall invoke the underlying function [Lin-](#page-119-27)[Trcv\\_GetOpMode\(LinNetwork, OpMode\)](#page-119-27) for the corresponding requested LIN

**[SWS\_LinIf\_00546]** dIf development error detection is enabled and an invalid value for [Channel](#page-97-3) is given, the function [LinIf\\_GetTrcvMode](#page-97-2) shall report [LINIF\\_E\\_-](#page-81-10)

**[SWS\_LinIf\_00571]** dIf development error detection is enabled and the parameter [TransceiverModePtr](#page-97-4) has an invalid value, the function [LinIf\\_GetTrcvMode](#page-97-2) shall

98 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

E\_NOT\_OK: The call of the LIN Transceiver Driver's API service has returned E\_NOT\_OK or channel parameter is invalid or pointer

<span id="page-97-0"></span>**8.2.8 [LinIf\\_GetTrcvMode](#page-97-2)**

d

c

transceiver.c

*Upstream requirements:* [SRS\\_Lin\\_01587](#page-27-15)

<span id="page-97-3"></span>)

*Service Name* LinIf\_GetTrcvMode

*Service ID [hex]* 0x09

*Parameters (inout)* None

*Available via* LinIf.h

*Sync/Async* Synchronous *Reentrancy* Reentrant

**[SWS\_LinIf\_00635]** dThe function [LinIf\\_GetTrcvMode](#page-97-2) is required only if at least one LIN channel uses the LIN transceiver driver. This function shall be pre-compile time configurable On/Off by the configuration parameter [LinIfTrcvDriverSupported](#page-154-1).c

Caveats: The LIN Interface has to be initialized with a call of [LinIf\\_Init](#page-89-3) before this

<span id="page-98-1"></span>**[SWS\_LinIf\_00547] Definition of API function LinIf\_GetTrcvWakeupReason**

[LinTrcv\\_TrcvWakeupReasonType\\*](#page-86-54) TrcvWuReasonPtr

*Parameters (out)* TrcvWuReasonPtr Pointer to a memory location where output value will be stored. *Return value* [Std\\_ReturnType](#page-86-55) E\_OK: The call of the LIN Transceiver Driver's API service has

<span id="page-98-4"></span>returned E\_OK.

is NULL. *Description* Returns the reason for the wake up that has been detected by the LIN Transceiver Driver.

**[SWS\_LinIf\_00548]** dThis API shall return the reason for the wake up that the LIN Transceiver Driver has detected by invoking the underlying function [LinTrcv\\_-](#page-119-28) [GetBusWuReason\(LinNetwork, Reason\)](#page-119-28) for the corresponding requested LIN

**[SWS\_LinIf\_00549]** dIf development error detection is enabled and an invalid value for [Channel](#page-98-3) is given, the function [LinIf\\_GetTrcvWakeupReason](#page-98-2) shall report

**[SWS\_LinIf\_00573]** dIf development error detection is enabled and the parameter [Tr](#page-98-4)[cvWuReasonPtr](#page-98-4) has an invalid value, the function [LinIf\\_GetTrcvWakeupReason](#page-98-2)

99 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

E\_NOT\_OK: The call of the LIN Transceiver Driver's API service has returned E\_NOT\_OK or channel parameter is invalid or pointer

API service may be called, see [SRS\_BSW\_00487].

<span id="page-98-0"></span>**8.2.9 [LinIf\\_GetTrcvWakeupReason](#page-98-2)**

*Upstream requirements:* [SRS\\_Lin\\_01588](#page-27-16)

*Service Name* LinIf\_GetTrcvWakeupReason

<span id="page-98-3"></span>)

*Service ID [hex]* 0x0a

*Parameters (inout)* None

*Available via* LinIf.h

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* [Std\\_ReturnType](#page-86-55) LinIf\_GetTrcvWakeupReason (

*Parameters (in)* Channel Identification of the LIN channel

[LINIF\\_E\\_NONEXISTENT\\_CHANNEL](#page-81-10) to the default error tracer.c

shall raise the development error code [LINIF\\_E\\_PARAM\\_POINTER](#page-81-8).c

<span id="page-98-2"></span>[NetworkHandleType](#page-86-2) Channel,

d

c

transceiver.c

**[SWS\_LinIf\_00572]** dIf development error detection is enabled and the current mode is not [LINTRCV\\_TRCV\\_MODE\\_NORMAL](#page-86-57), the function [LinIf\\_GetTrcvWakeupReason](#page-98-2)

**[SWS\_LinIf\_00636]** dThe function [LinIf\\_GetTrcvWakeupReason](#page-98-2) is required only if at least one LIN channel uses the LIN transceiver driver. This function shall be precompile time configurable On/Off by the configuration parameter [LinIfTrcvDriver-](#page-154-1)

• The LIN Interface has to be initialized with a call of [LinIf\\_Init](#page-89-3) before this API

• Please be aware, that if more than one network is available, each network may report a different wake up reason. This API has a"per network" view and does not vote the more important reason or sequence internally. The same may be true if e.g. one transceiver controls the power supply and the other is just powered or un-powered. Then one may be able to return [LINTRCV\\_WU\\_POWER\\_ON](#page-86-58), whereas

shall report [LINIF\\_E\\_TRCV\\_NOT\\_NORMAL](#page-81-12) to the default error tracer.c

service may be called, see [SRS\_BSW\_00487].

the other may state e.g. [LINTRCV\\_WU\\_RESET](#page-86-59).

*Syntax* [Std\\_ReturnType](#page-86-55) LinIf\_SetTrcvWakeupMode (

*Parameters (in)* Channel Identification of the LIN channel

<span id="page-99-2"></span>[NetworkHandleType](#page-86-2) Channel,

<span id="page-99-0"></span>**8.2.10 [LinIf\\_SetTrcvWakeupMode](#page-99-2)**

*Upstream requirements:* [SRS\\_Lin\\_01589](#page-27-17)

*Service Name* LinIf\_SetTrcvWakeupMode

)

*Service ID [hex]* 0x0b

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous *Reentrancy* Reentrant

It is up to the EcuM to decide how to handle that wake up information.

<span id="page-99-1"></span>**[SWS\_LinIf\_00550] Definition of API function LinIf\_SetTrcvWakeupMode**

[LinTrcv\\_TrcvWakeupModeType](#page-86-53) LinTrcvWakeupMode

<span id="page-99-3"></span>LinTrcvWakeupMode Requested transceiver wake up reason.

<span id="page-99-4"></span>returned E\_OK.

E\_NOT\_OK: The call of the LIN Transceiver Driver's API service has returned E\_NOT\_OK or channel or mode parameter is invalid.

*Return value* [Std\\_ReturnType](#page-86-55) E\_OK: The call of the LIN Transceiver Driver's API service has

5

100 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

[Supported](#page-154-1).c

Caveats:

d

4 *Description* This API enables, disables and clears the notification for wakeup events on the addressed

**[SWS\_LinIf\_00551]** dThis API shall enable, disable or clear the notification for wake up events on the addressed network by calling the underlying function [LinTrcv\\_-](#page-119-29)

**[SWS\_LinIf\_00595]** dIf development error detection is enabled and an invalid value for [Channel](#page-99-3) is given, the function [LinIf\\_SetTrcvWakeupMode](#page-99-2) shall report [LINIF\\_-](#page-81-10)

**[SWS\_LinIf\_00596]** dIf development error detection is enabled and an invalid value for [LinTrcvWakeupMode](#page-99-4) is given, the function [LinIf\\_SetTrcvWakeupMode](#page-99-2) shall

**[SWS\_LinIf\_00637]** dThe function [LinIf\\_SetTrcvWakeupMode](#page-99-2) is required only if at least one LIN channel uses the LIN transceiver driver. This function shall be precompile time configurable On/Off by the configuration parameter [LinIfTrcvDriver-](#page-154-1)

• The LIN Interface has to be initialized with a call of [LinIf\\_Init](#page-89-3) before this API

• The implementation may be e.g. disabling the interrupt source for the wake up. If the interrupt is level triggered a pending interrupt is automatically stored and raised after enabling the notification again. It is very important not to lose wake

The service [LinIf\\_GetPIDTable](#page-101-0) is only applicable to LIN slave node (available only

101 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

network

[SetWakeupMode\(LinNetwork, TrcvWakeupMode\)](#page-119-29).c

[E\\_NONEXISTENT\\_CHANNEL](#page-81-10) to the default error tracer.c

report [LINIF\\_E\\_PARAMETER](#page-81-9) to the default error tracer.c

service may be called, see [SRS\_BSW\_00487].

up events during the disabled period.

<span id="page-100-0"></span>**8.2.11 [LinIf\\_GetPIDTable](#page-101-0)**

if the ECU has any LIN slave channel).

*Available via* LinIf.h

c

[Supported](#page-154-1).c

Caveats:

**[SWS\_LinIf\_91002] Definition of API function LinIf\_GetPIDTable** d

<span id="page-101-0"></span>[NetworkHandleType](#page-86-2) Channel, [Lin\\_FramePidType\\*](#page-86-49) PidBuffer, uint8\* PidBufferLength

*Parameters (in)* Channel Identification of the LIN channel.

*Return value* [Std\\_ReturnType](#page-86-55) E\_OK: Request has been accepted.

Only applicable for LIN slave nodes.

*Description* Retrieves all assigned PID values. The order is congruent to the LIN frame index.

**[SWS\_LinIf\_00816]** dThis API shall return the configured PIDs of all frames relevant for the slave node. The order shall be ascending corresponding to the configuration parameter [LinIfFrameIndex](#page-166-1). The value of [PidBufferLength](#page-101-1) shall be updated

**[SWS\_LinIf\_00817]** dThe returned PID list shall not include the PIDs for [MRF](#page-14-6) and

Rationale: [MRF](#page-14-6) and [SRF](#page-14-2) are always implicitly assigned to each slave node and their

<span id="page-101-4"></span>**[SWS\_LinIf\_00828]** dIf the length of the buffer (provided by parameter [PidBuffer-](#page-101-1)[Length](#page-101-1)) is 0, the function shall return the number of configured PIDs of the slave node

**[SWS\_LinIf\_00818]** dIf development error detection is enabled and an invalid value for [Channel](#page-101-2) is given, the function [LinIf\\_GetPIDTable](#page-101-0) shall report [LINIF\\_E\\_-](#page-81-10)

**[SWS\_LinIf\_00819]** dIf development error detection is enabled and an invalid value for [PidBuffer](#page-101-3) is given, the function [LinIf\\_GetPIDTable](#page-101-0) shall raise the development

102 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

in parameter [PidBufferLength](#page-101-1), without updating the PID buffer with PIDs.c

<span id="page-101-3"></span><span id="page-101-2"></span>PidBuffer Pointer to existing buffer to which the current assigned PID values

PidBufferLength Pointer to actual length of provided buffer. After successful return, it contains the number of copied PID values.

production error occurred.

E\_NOT\_OK: Request has not been accepted, development or

<span id="page-101-1"></span>are copied to

*Syntax* [Std\\_ReturnType](#page-86-55) LinIf\_GetPIDTable (

*Service Name* LinIf\_GetPIDTable

*Service ID [hex]* 0x72

*Parameters (out)* None

*Available via* LinIf.h

*Parameters (inout)*

c

[SRF](#page-14-2).c

*Sync/Async* Synchronous *Reentrancy* Reentrant

)

with the actual number of configured PIDs.c

PIDs shall not be changed (see also [\[SWS\\_LinIf\\_00809\]](#page-64-0)).

[NONEXISTENT\\_CHANNEL](#page-81-10) to the default error tracer.c

error code [LINIF\\_E\\_PARAM\\_POINTER](#page-81-8).c

**[SWS\_LinIf\_00820]** dIf development error detection is enabled and an invalid value for [PidBufferLength](#page-101-1) is given, the function [LinIf\\_GetPIDTable](#page-101-0) shall raise the

**[SWS\_LinIf\_00821]** dIf development error detection is enabled and length of the buffer (provided by parameter [PidBufferLength](#page-101-1)) is smaller than the number of configured PIDs of the slave node (except 0, see [\[SWS\\_LinIf\\_00828\]](#page-101-4)), the function [LinIf\\_Get-](#page-101-0)

**[SWS\_LinIf\_00859]** dThe function [LinIf\\_GetPIDTable](#page-101-0) is only available if the LinIf module is configured as LIN slave node on at least one channel. In a pure LIN master configuration, this function is not available. This depends on the configuration parame-

The service [LinIf\\_SetPIDTable](#page-102-1) is only applicable to LIN slave node (available only

<span id="page-102-2"></span>Channel Identification of the LIN channel.

**[SWS\_LinIf\_00823]** dThis API shall update the internal configured PID list in LIN In-

103 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

<span id="page-102-4"></span>PidBufferLength Number of PID values in the provided buffer

<span id="page-102-3"></span>PidBuffer Pointer to buffer which contains the PID values to configure.

production error occurred.

E\_NOT\_OK: Request has not been accepted, development or

**[SWS\_LinIf\_91003] Definition of API function LinIf\_SetPIDTable** d

<span id="page-102-1"></span>[NetworkHandleType](#page-86-2) Channel, [Lin\\_FramePidType\\*](#page-86-49) PidBuffer, uint8 PidBufferLength

*Return value* [Std\\_ReturnType](#page-86-55) E\_OK: Request has been accepted.

Only applicable for LIN slave nodes.

*Description* Sets all assigned PID values. The order is congruent to the LIN frame index.

*Syntax* [Std\\_ReturnType](#page-86-55) LinIf\_SetPIDTable (

[PIDTable](#page-101-0) shall raise the development error code [LINIF\\_E\\_PARAMETER](#page-81-9).c

development error code [LINIF\\_E\\_PARAM\\_POINTER](#page-81-8).c

ter [LinIfNodeType](#page-162-2).c

<span id="page-102-0"></span>**8.2.12 [LinIf\\_SetPIDTable](#page-102-1)**

if the ECU has any LIN slave channel).

*Service Name* LinIf\_SetPIDTable

*Service ID [hex]* 0x73

*Parameters (inout)* None *Parameters (out)* None

*Available via* LinIf.h

terface with the given PID list.c

*Parameters (in)*

c

*Sync/Async* Synchronous *Reentrancy* Reentrant

)

Note: The user is responsible that the order of the PIDs in the provided buffer is as-

**[SWS\_LinIf\_00824]** dThe provided PID list shall not include the PIDs for [MRF](#page-14-6) and

Rationale: [MRF](#page-14-6) and [SRF](#page-14-2) are always implicitly assigned to each slave node and their

**[SWS\_LinIf\_00825]** dIf development error detection is enabled and an invalid value for [Channel](#page-102-2) is given, the function [LinIf\\_SetPIDTable](#page-102-1) shall report [LINIF\\_E\\_-](#page-81-10)

**[SWS\_LinIf\_00826]** dIf development error detection is enabled and an invalid value for [PidBuffer](#page-102-3) is given, the function [LinIf\\_SetPIDTable](#page-102-1) shall raise the development

**[SWS\_LinIf\_00827]** dIf development error detection is enabled and the value of [Pid-](#page-102-4)[BufferLength](#page-102-4) is smaller than the number of the configured PIDs of the slave node, the function [LinIf\\_SetPIDTable](#page-102-1) shall raise the development error code [LINIF\\_-](#page-81-9)

**[SWS\_LinIf\_00860]** dThe function [LinIf\\_SetPIDTable](#page-102-1) is only available if the LinIf module is configured as LIN slave node on at least one channel. In a pure LIN master configuration, this function is not available. This depends on the configuration parame-

The service [LinIf\\_GetConfiguredNAD](#page-103-1) is only applicable to LIN slave node (avail-

5

104 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

**[SWS\_LinIf\_00829] Definition of API function LinIf\_GetConfiguredNAD** d

<span id="page-103-1"></span>[NetworkHandleType](#page-86-2) Channel,

cending corresponding to the configuration parameter [LinIfFrameIndex](#page-166-1).

PIDs shall not be changed (see also [\[SWS\\_LinIf\\_00809\]](#page-64-0)).

[NONEXISTENT\\_CHANNEL](#page-81-10) to the default error tracer.c

error code [LINIF\\_E\\_PARAM\\_POINTER](#page-81-8).c

<span id="page-103-0"></span>**8.2.13 [LinIf\\_GetConfiguredNAD](#page-103-1)**

*Service Name* LinIf\_GetConfiguredNAD

*Service ID [hex]* 0x70

*Sync/Async* Synchronous

)

able only if the ECU has any LIN slave channel).

*Syntax* [Std\\_ReturnType](#page-86-55) LinIf\_GetConfiguredNAD (

uint8\* Nad

[SRF](#page-14-2).c

[E\\_PARAMETER](#page-81-9).c

ter [LinIfNodeType](#page-162-2).c

E\_NOT\_OK: Request has not been accepted, development or

<span id="page-104-2"></span>4

**[SWS\_LinIf\_00830]** dThis API shall return the configured NAD of the slave node.c

**[SWS\_LinIf\_00831]** dIf development error detection is enabled and an invalid value for [Channel](#page-104-2) is given, the function [LinIf\\_GetConfiguredNAD](#page-103-1) shall report [LINIF\\_E\\_-](#page-81-10)

**[SWS\_LinIf\_00832]** dIf development error detection is enabled and an invalid value for [Nad](#page-104-3) is given, the function [LinIf\\_GetConfiguredNAD](#page-103-1) shall raise the development

**[SWS\_LinIf\_00861]** dThe function [LinIf\\_GetConfiguredNAD](#page-103-1) is only available if the LinIf module is configured as LIN slave node on at least one channel. In a pure LIN master configuration, this function is not available. This depends on the configuration

The service [LinIf\\_SetConfiguredNAD](#page-104-1) is only applicable to LIN slave node (avail-

5

105 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

**[SWS\_LinIf\_00833] Definition of API function LinIf\_SetConfiguredNAD** d

<span id="page-104-1"></span>[NetworkHandleType](#page-86-2) Channel,

production error occurred.

*Parameters (in)* Channel Identification of the LIN channel.

*Return value* [Std\\_ReturnType](#page-86-55) E\_OK: Request has been accepted.

<span id="page-104-3"></span>Only applicable for LIN slave nodes.

*Parameters (out)* Nad Configured NAD of slave

*Description* Reports the current configured NAD.

[NONEXISTENT\\_CHANNEL](#page-81-10) to the default error tracer.c

error code [LINIF\\_E\\_PARAM\\_POINTER](#page-81-8).c

parameter [LinIfNodeType](#page-162-2).c

<span id="page-104-0"></span>**8.2.14 [LinIf\\_SetConfiguredNAD](#page-104-1)**

*Service Name* LinIf\_SetConfiguredNAD

*Service ID [hex]* 0x71

*Sync/Async* Synchronous

)

able only if the ECU has any LIN slave channel).

*Syntax* [Std\\_ReturnType](#page-86-55) LinIf\_SetConfiguredNAD (

uint8 Nad

*Reentrancy* Reentrant

*Parameters (inout)* None

*Available via* LinIf.h

c

E\_NOT\_OK: Request has not been accepted, development or

4

**[SWS\_LinIf\_00834]** dThis API shall update the configured NAD of the slave node.c

**[SWS\_LinIf\_00835]** dIf development error detection is enabled and an invalid value for [Channel](#page-105-3) is given, the function [LinIf\\_SetConfiguredNAD](#page-104-1) shall report [LINIF\\_E\\_-](#page-81-10)

**[SWS\_LinIf\_00836]** dIf development error detection is enabled and the value 0 for [Nad](#page-105-4) is given, the function [LinIf\\_SetConfiguredNAD](#page-104-1) shall raise the development error

**[SWS\_LinIf\_00862]** dThe function [LinIf\\_SetConfiguredNAD](#page-104-1) is only available if the LinIf module is configured as LIN slave node on at least one channel. In a pure LIN master configuration, this function is not available. This depends on the configuration

*Upstream requirements:* [SRS\\_BSW\\_00101,](#page-25-8) [SRS\\_BSW\\_00414,](#page-26-14) [SRS\\_BSW\\_00416,](#page-26-13) [SRS\\_BSW\\_-](#page-25-9)

5

106 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

<span id="page-105-4"></span><span id="page-105-3"></span>Nad Configured NAD to set as new slave NAD

production error occurred.

*Parameters (in)* Channel Identification of the LIN channel.

*Return value* [Std\\_ReturnType](#page-86-55) E\_OK: Request has been accepted.

Only applicable for LIN slave nodes.

*Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* LinIf.h

code [LINIF\\_E\\_PARAMETER](#page-81-9).c

parameter [LinIfNodeType](#page-162-2).c

*Service Name* LinTp\_Init

*Service ID [hex]* 0x40

*Syntax* void LinTp\_Init (

)

<span id="page-105-0"></span>**8.2.15 [LinTp\\_Init](#page-105-2)**

d

c

*Description* Sets the current configured NAD.

[NONEXISTENT\\_CHANNEL](#page-81-10) to the default error tracer.c

<span id="page-105-1"></span>**[SWS\_LinIf\_00350] Definition of API function LinTp\_Init**

[00358,](#page-25-9) [SRS\\_Lin\\_01540](#page-26-17)

<span id="page-105-2"></span>[const LinTp\\_ConfigType\\*](#page-88-6) ConfigPtr

<span id="page-106-2"></span>4

**[SWS\_LinIf\_00427]** dThe parameter [ConfigPtr](#page-106-2) of the function [LinTp\\_Init](#page-105-2) is only relevant for the configuration variant VARIANT-POST-BUILD. The parameter [Config-](#page-106-2)[Ptr](#page-106-2) shall be ignored for the configuration variant VARIANT-PRE-COMPILE and the

The LIN Interface's environment shall call the function [LinTp\\_Init](#page-105-2) before using any

**[SWS\_LinIf\_00320]** dThe function [LinTp\\_Init](#page-105-2) shall set the state [LINTP\\_INIT](#page-68-5) and sub-state [LINTP\\_CHANNEL\\_IDLE](#page-68-6) for each configured channel of the [LIN TP](#page-14-4) channel

**[SWS\_LinIf\_00681]** dThe function [LinTp\\_Init](#page-105-2) shall be pre-compile time config-

<span id="page-106-4"></span><span id="page-106-3"></span>PduInfoPtr Length of and pointer to the PDU data and pointer to MetaData.

5

107 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

urable On/Off by the configuration parameter [LinIfTpSupported](#page-154-0).c

**[SWS\_LinIf\_00351] Definition of API function LinTp\_Transmit** d

[const PduInfoType\\*](#page-86-42) PduInfoPtr

<span id="page-106-0"></span>[PduIdType](#page-86-41) TxPduId,

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId Identifier of the PDU to be transmitted

*Parameters (in)* ConfigPtr Pointer to the LIN Transport Protocol configuration.

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Description* Initializes the LIN Transport Layer.

configuration variant VARIANT-LINK-TIME.c

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* LinIf.h

other [LIN TP](#page-14-4) function.

<span id="page-106-1"></span>**8.2.16 [LinTp\\_Transmit](#page-106-0)**

*Service ID [hex]* 0x53

*Parameters (inout)* None

*Sync/Async* Synchronous

*Service Name* LinTp\_Transmit

*Syntax* [Std\\_ReturnType](#page-86-55) LinTp\_Transmit (

)

state-machine.c

c

E\_NOT\_OK: Transmit request has not been accepted.

4

**[SWS\_LinIf\_00326]** dThe function [LinTp\\_Transmit](#page-106-0) shall prepare a [LIN TP](#page-14-4) mes-

The LIN Interface's environment shall call the function [LinIf\\_Init](#page-89-3) for initializing the

**[SWS\_LinIf\_00413]** dThe function [LinTp\\_Transmit](#page-106-0) shall set the sub-state of the

**[SWS\_LinIf\_00422]** dThe function [LinTp\\_Transmit](#page-106-0) shall convert the N-SDU Id (given by the parameter [TxPduId](#page-106-3)) to a specific channel and a destination NAD for

**[SWS\_LinIf\_00584]** dThe function [LinTp\\_Transmit](#page-106-0) shall accept a functional transmission request also when a TP message is currently ongoing on the selected channel.

**[SWS\_LinIf\_00616]** dIf the transmission for a further physical request is triggered while transmission of a previously triggered physical request is ongoing, the LIN Interface

Note: According to the ISO 17987 specifications, the NAD 0x7E shall be used for a

**[SWS\_LinIf\_00586]** dThe LIN Interface shall use the NAD 0x7E for transmission of

dWhen [LinTp\\_Transmit](#page-106-0) was successful (returned [E\\_OK](#page-86-28)), the LIN Interface shall call [PduR\\_LinTpTxConfirmation](#page-119-18) after successful completion or failure (e.g., since some other schedule table change is currently going on) of required schedule table switch (see [\[SWS\\_LinIf\\_00646\]](#page-67-1), [\[SWS\\_LinIf\\_00642\]](#page-67-2), [\[SWS\\_LinIf\\_00643\]](#page-67-3),

108 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

*Return value* [Std\\_ReturnType](#page-86-55) E\_OK: Transmit request has been accepted.

referenced channel before using the function [LinTp\\_Transmit](#page-106-0).

the slave. This requirement is only applicable to LIN master nodes.c

shall accept the new physical request and drop the old physical request.c

This requirement is only applicable to LIN master nodes.c

*Parameters (out)* None

*Available via* LinIf.h

sage for transmission.c

functional transmission request.

<span id="page-107-0"></span>**[SWS\_LinIf\_00702]**

functional requests by LIN master nodes.c

*Upstream requirements:* [SRS\\_Lin\\_01564](#page-27-3)

c

*Description* Requests transmission of a PDU.

referenced channel to [LINTP\\_CHANNEL\\_BUSY](#page-68-7).c

[\[SWS\\_LinIf\\_00707\]](#page-67-4)), with a negative or positive result. When [LinTp\\_Transmit](#page-106-0) was

dThe function [LinTp\\_Transmit](#page-106-0) shall return [E\\_NOT\\_OK](#page-86-1) when the corresponding [LinIf\\_ScheduleRequest](#page-92-1) call (called from [BswM\\_LinTp\\_RequestMode](#page-119-15) resulting from the [LinTp\\_Transmit](#page-106-0) call, see [\[SWS\\_LinIf\\_00646\]](#page-67-1) and [\[SWS\\_LinIf\\_00641\]](#page-67-5)) re-

**[SWS\_LinIf\_00574]** dIf development error detection is enabled and the parameter [PduInfoPtr](#page-106-4) has an invalid value, the function [LinTp\\_Transmit](#page-106-0) shall raise the de-

**[SWS\_LinIf\_00576]** dIf development error detection is enabled and the parameter [TxPduId](#page-106-3) has an invalid value, the function [LinTp\\_Transmit](#page-106-0) shall raise the develop-

**[SWS\_LinIf\_00682]** dThe function [LinTp\\_Transmit](#page-106-0) shall be pre-compile time con-

Caveats: The LIN Interface has to be initialized with a call of [LinIf\\_Init](#page-89-3) and

[LinTp\\_Init](#page-105-2) before this API service may be called, see [SRS\_BSW\_00487].

figurable On/Off by the configuration parameter [LinIfTpSupported](#page-154-0).c

<span id="page-108-1"></span>**[SWS\_LinIf\_00352] Definition of API function LinTp\_GetVersionInfo**

<span id="page-108-3"></span>[Std\\_VersionInfoType\\*](#page-86-56) versioninfo

*Parameters (out)* versioninfo Pointer to where to store the version information of this module.

<span id="page-108-4"></span>5

109 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

not successful, [PduR\\_LinTpTxConfirmation](#page-119-18) shall not be called.c

<span id="page-108-2"></span>**[SWS\_LinIf\_00878]**

*Upstream requirements:* [SRS\\_Lin\\_01564](#page-27-3)

turned [E\\_NOT\\_OK](#page-86-1) for the Schedule Request.c

ment error code [LINIF\\_E\\_PARAMETER](#page-81-9).c

<span id="page-108-0"></span>**8.2.17 [LinTp\\_GetVersionInfo](#page-108-3)**

d

*Upstream requirements:* [SRS\\_BSW\\_00407](#page-25-14)

*Syntax* void LinTp\_GetVersionInfo (

)

*Service Name* LinTp\_GetVersionInfo

*Service ID [hex]* 0x42

*Parameters (in)* None *Parameters (inout)* None

*Return value* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

velopment error code [LINIF\\_E\\_PARAM\\_POINTER](#page-81-8).c

4

**[SWS\_LinIf\_00639]** dIf development error detection is enabled and the parameter [versioninfo](#page-108-4) has an invalid value, the function [LinTp\\_GetVersionInfo](#page-108-3) shall raise

**[SWS\_LinIf\_00356]** dThe function [LinTp\\_Shutdown](#page-109-2) shall close all pending transport

**[SWS\_LinIf\_00433]** dThe function [LinTp\\_Shutdown](#page-109-2) shall affect all configured chan-

**[SWS\_LinIf\_00484]** dThe function [LinTp\\_Shutdown](#page-109-2) shall set the [LIN TP](#page-14-4) state of all

**[SWS\_LinIf\_00683]** dThe function [LinTp\\_Shutdown](#page-109-2) shall be pre-compile time con-

110 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

protocol connection of the [LIN TP](#page-14-4) and free all resources of the [LIN TP](#page-14-4).c

figurable On/Off by the configuration parameter [LinIfTpSupported](#page-154-0).c

*Description* Returns the version information of this module.

the development error code [LINIF\\_E\\_PARAM\\_POINTER](#page-81-8).c

<span id="page-109-1"></span>**[SWS\_LinIf\_00355] Definition of API function LinTp\_Shutdown**

*Available via* LinIf.h

<span id="page-109-0"></span>**8.2.18 [LinTp\\_Shutdown](#page-109-2)**

*Upstream requirements:* [SRS\\_BSW\\_00336](#page-25-15)

*Syntax* void LinTp\_Shutdown (

<span id="page-109-2"></span>void )

*Service Name* LinTp\_Shutdown

*Service ID [hex]* 0x43

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* LinIf.h

channels to [LINTP\\_UNINIT](#page-68-4).c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Description* Shutdowns the LIN TP.

c

d

c

nels.c

Caveats: The LIN Interface has to be initialized with a call of [LinIf\\_Init](#page-89-3) and

[LinTp\\_Init](#page-105-2) before this API service may be called, see [SRS\_BSW\_00487].

**[SWS\_LinIf\_00501] Definition of API function LinTp\_ChangeParameter** d

id Identification of the PDU which the parameter change shall affect.

E\_NOT\_OK: The parameter change was rejected.

parameter ID of the parameter that shall be changed.

value The new value of the parameter.

Note: This function is an empty implementation to comply with upper layer specifica-

**[SWS\_LinIf\_00592]** dThe change parameter request shall always be rejected by re-

**[SWS\_LinIf\_00685]** dThe function [LinTp\\_ChangeParameter](#page-110-1) shall be pre-compile

Caveats: The LIN Interface has to be initialized with a call of [LinIf\\_Init](#page-89-3) and

111 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

time configurable On/Off by the configuration parameter [LinIfTpSupported](#page-154-0).c

[LinTp\\_Init](#page-105-2) before this API service may be called, [SRS\_BSW\_00487].

*Return value* [Std\\_ReturnType](#page-86-55) E\_OK: The parameter was changed successfully.

*Description* Request to change a specific transport protocol parameter (e.g. block size).

<span id="page-110-1"></span>[TPParameterType](#page-86-3) parameter,

<span id="page-110-0"></span>**8.2.19 [LinTp\\_ChangeParameter](#page-110-1)**

*Service Name* LinTp\_ChangeParameter

)

*Service ID [hex]* 0x4b

*Parameters (inout)* None *Parameters (out)* None

*Available via* LinIf.h

turning [E\\_NOT\\_OK](#page-86-1).c

*Parameters (in)*

c

tion.

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* [Std\\_ReturnType](#page-86-55) LinTp\_ChangeParameter ( [PduIdType](#page-86-41) id,

uint16 value

E\_NOT\_OK: An error has occurred during execution of the API or

<span id="page-111-2"></span>**8.2.20 [LinIf\\_CheckWakeup](#page-111-1)**

*Service Name* LinIf\_CheckWakeup

*Service ID [hex]* 0x60

*Parameters (inout)* None *Parameters (out)* None

*Available via* LinIf.h

eter [WakeupSource](#page-111-4).c

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-111-4"></span>)

d

c

<span id="page-111-3"></span>**[SWS\_LinIf\_00378] Definition of API function LinIf\_CheckWakeup**

<span id="page-111-1"></span>[EcuM\\_WakeupSourceType](#page-86-46) WakeupSource

*Parameters (in)* WakeupSource Source device, which initiated the wakeup event: LIN controller or LIN transceiver

invalid WakeupSource

*Return value* [Std\\_ReturnType](#page-86-55) E\_OK: No error has occurred during execution of the API

*Description* Will be called when the EcuM has been notified about a wakeup on a specific LIN channel.

The LIN Interface will recognize the source of the wakeup and thus the destination of

<span id="page-111-0"></span>**[SWS\_LinIf\_00503]** dThe function [LinIf\\_CheckWakeup](#page-111-1) shall issue the call of function [Lin\\_CheckWakeup](#page-119-30) or [LinTrcv\\_CheckWakeup](#page-119-31) depending on the given param-

Note: It is implementation specific, which controllers and transceivers are queried. LinIf

**[SWS\_LinIf\_00566]** dIf development error detection is enabled and the parameter [WakeupSource](#page-111-4) has an invalid value, the function [LinIf\\_CheckWakeup](#page-111-1) shall raise

The function [LinIf\\_CheckWakeup](#page-111-1) may be called in an interrupt or polling mode.

112 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

this call by the parameter of the function [LinIf\\_CheckWakeup](#page-111-1).

the development error code [LINIF\\_E\\_PARAM\\_WAKEUPSOURCE](#page-81-13).c

just has to find out the exact LIN hardware device.

*Upstream requirements:* [SRS\\_Lin\\_01514,](#page-26-18) [SRS\\_BSW\\_00375](#page-25-16)

*Syntax* [Std\\_ReturnType](#page-86-55) LinIf\_CheckWakeup (

<span id="page-112-1"></span>**8.2.21 [LinIf\\_EnableBusMirroring](#page-112-4)**

*Service Name* LinIf\_EnableBusMirroring

*Service ID [hex]* 0x7f

*Parameters (inout)* None *Parameters (out)* None

*Available via* LinIf.h

<span id="page-112-2"></span>**8.3 Callback notifications**

<span id="page-112-3"></span>**8.3.1 [LinIf\\_WakeupConfirmation](#page-112-0)**

*Service Name* LinIf\_WakeupConfirmation

*Service ID [hex]* 0x61

)

c

ted.c

*Sync/Async* Synchronous *Reentrancy* Reentrant

)

*Syntax* [Std\\_ReturnType](#page-86-55) LinIf\_EnableBusMirroring (

*Parameters (in)* Channel Identification of the LIN channel.

*Return value* [Std\\_ReturnType](#page-86-55) E\_OK: Mirroring mode was changed.

*Description* Enables or disables mirroring for a LIN channel.

This is a list of functions provided for other modules.

*Syntax* void LinIf\_WakeupConfirmation (

<span id="page-112-4"></span>[NetworkHandleType](#page-86-2) Channel, boolean MirroringActive

**[SWS\_LinIf\_00876] Definition of API function LinIf\_EnableBusMirroring** d

MirroringActive TRUE: Mirror\_ReportLinFrame will be called for each frame

LinIfBusMirroringSupport).

**[SWS\_LinIf\_00875]** dIf Bus Mirroring is not enabled (configuration parameter [LinIf-](#page-151-0)[BusMirroringSupported](#page-151-0)), the API [LinIf\\_EnableBusMirroring](#page-112-4) can be omit-

**[SWS\_LinIf\_00715] Definition of callback function LinIf\_WakeupConfirmation** d

<span id="page-112-0"></span>5

113 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

[EcuM\\_WakeupSourceType](#page-86-46) WakeupSource

received or transmitted on the given channel. FALSE: Mirror\_ ReportLinFrame will not be called for the given channel.

E\_NOT\_OK: Wrong Channel, or mirroring globally disabled (see

<span id="page-113-4"></span>4

*Parameters (in)* WakeupSource Source device which initiated the wakeup event: LIN controller or LIN transceiver

*Description* The LIN Driver or LIN Transceiver Driver will call this function to report the wake up source after

<span id="page-113-3"></span>**[SWS\_LinIf\_00716]** dThe function [LinIf\\_WakeupConfirmation](#page-112-0) shall set the wakeup flag for the channel depending on the given parameter [WakeupSource](#page-113-4). The

**[SWS\_LinIf\_00717]** dIf development error detection is enabled and the parameter [WakeupSource](#page-113-4) has an invalid value, the function [LinIf\\_WakeupConfirmation](#page-112-0)

The callback function [LinIf\\_HeaderIndication](#page-113-1) is only applicable for LIN slave

*Parameters (inout)* PduPtr Pointer to PDU providing the received PID and pointer to the SDU

5

114 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

data buffer as in parameter. Upon return, the length, checksum type and frame response type are received as out parameter. If the frame response type is LIN\_FRAMERESPONSE\_TX, then

the SDU data buffer contains the transmission data.

**[SWS\_LinIf\_91004] Definition of callback function LinIf\_HeaderIndication** d

shall raise the development error code [LINIF\\_E\\_PARAM\\_WAKEUPSOURCE](#page-81-13).c

the successful wakeup detection during CheckWakeup or after power on by bus.

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* LinIf.h

wakeup flags shall be provided for each channel.c

<span id="page-113-0"></span>**8.3.2 [LinIf\\_HeaderIndication](#page-113-1)**

*Service Name* LinIf\_HeaderIndication

*Service ID [hex]* 0x78

*Parameters (out)* None

*Sync/Async* Synchronous

<span id="page-113-5"></span><span id="page-113-2"></span>)

*Syntax* [Std\\_ReturnType](#page-86-55) LinIf\_HeaderIndication (

<span id="page-113-1"></span>[NetworkHandleType](#page-86-2) Channel, [Lin\\_PduType\\*](#page-86-51) PduPtr

*Reentrancy* Reentrant for different Channels. Non reentrant for the same Channel.

*Parameters (in)* Channel Identification of the LIN channel

c

node.

E\_NOT\_OK: Request has not been accepted, development or

4

**[SWS\_LinIf\_00843]** dIf development error detection is enabled and an invalid value for [Channel](#page-113-5) is given, the function [LinIf\\_HeaderIndication](#page-113-1) shall report [LINIF\\_E\\_-](#page-81-10)

**[SWS\_LinIf\_00844]** dIf development error detection is enabled and the parameter [PduPtr](#page-113-2) has an invalid value, the function [LinIf\\_HeaderIndication](#page-113-1) shall raise the

**[SWS\_LinIf\_00845]** dIf development error detection is enabled, the PID is evaluated and rated to belong to a transmit frame and the parameter [PduPtr](#page-113-2)->[SduPtr](#page-86-31) has an invalid value, the function [LinIf\\_HeaderIndication](#page-113-1) shall raise the development

**[SWS\_LinIf\_00863]** dThe function [LinIf\\_HeaderIndication](#page-113-1) is only available if the LinIf module is configured as LIN slave node on at least one channel. In a pure LIN master configuration, this function is not available. This depends on the configuration

The callback function [LinIf\\_RxIndication](#page-114-1) is only applicable for LIN slave node.

5

115 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

**[SWS\_LinIf\_91005] Definition of callback function LinIf\_RxIndication** d

<span id="page-114-1"></span>[NetworkHandleType](#page-86-2) Channel,

*Reentrancy* Reentrant for different Channels. Non reentrant for the same Channel.

*Parameters (in)* Channel Identification of the LIN channel

uint8\* Lin\_SduPtr

*Description* The LIN Driver will call this function to report a received LIN header. This function is only

production error occurred.

applicable for LIN slave nodes (available only if the ECU has any LIN slave channel).

*Return value* [Std\\_ReturnType](#page-86-55) E\_OK: Request has been accepted.

[NONEXISTENT\\_CHANNEL](#page-81-10) to the default error tracer.c

development error code [LINIF\\_E\\_PARAM\\_POINTER](#page-81-8).c

error code [LINIF\\_E\\_PARAM\\_POINTER](#page-81-8).c

parameter [LinIfNodeType](#page-162-2).c

<span id="page-114-0"></span>**8.3.3 [LinIf\\_RxIndication](#page-114-1)**

*Service Name* LinIf\_RxIndication

*Service ID [hex]* 0x79

*Sync/Async* Synchronous

*Syntax* void LinIf\_RxIndication (

<span id="page-114-2"></span>)

*Available via* LinIf.h

c

4

*Description* The LIN Driver will call this function to report a successfully received response and provides the

**[SWS\_LinIf\_00848]** dIf no header of a receive frame has been indicated before (no response reception is expected), the function [LinIf\\_RxIndication](#page-114-1) shall return with-

**[SWS\_LinIf\_00849]** dIf development error detection is enabled and an invalid value for [Channel](#page-114-2) is given, the function [LinIf\\_RxIndication](#page-114-1) shall report [LINIF\\_E\\_-](#page-81-10)

**[SWS\_LinIf\_00850]** dIf development error detection is enabled and the parameter [Lin\\_SduPtr](#page-115-1) has an invalid value, the function [LinIf\\_RxIndication](#page-114-1) shall raise the

**[SWS\_LinIf\_00864]** dThe function [LinIf\\_RxIndication](#page-114-1) is only available if the LinIf module is configured as LIN slave node on at least one channel. In a pure LIN master configuration, this function is not available. This depends on the configuration parame-

The callback function [LinIf\\_TxConfirmation](#page-116-1) is only applicable for LIN slave node.

116 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

(available only if the ECU has any LIN slave channel).

Rationale: Unexpected calls to [LinIf\\_RxIndication](#page-114-1) shall be ignored.

[NONEXISTENT\\_CHANNEL](#page-81-10) to the default error tracer.c

development error code [LINIF\\_E\\_PARAM\\_POINTER](#page-81-8).c

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* LinIf.h

out further action.c

ter [LinIfNodeType](#page-162-2).c

<span id="page-115-0"></span>**8.3.4 [LinIf\\_TxConfirmation](#page-116-1)**

c

<span id="page-115-1"></span>Lin\_SduPtr Pointer to pointer to a shadow buffer or memory mapped LIN

reception data to the LIN Interface. This function is only applicable for LIN slave nodes

Hardware receive buffer where the current SDU is stored. This

pointer is only valid if the response is received.

**[SWS\_LinIf\_91006] Definition of callback function LinIf\_TxConfirmation** d

*Description* The LIN Driver will call this function to report a successfully transmitted response. This function

**[SWS\_LinIf\_00852]** dIf no header of a transmit frame has been indicated before (no response transmission is expected), the function [LinIf\\_TxConfirmation](#page-116-1) shall return

**[SWS\_LinIf\_00853]** dIf development error detection is enabled and an invalid value for [Channel](#page-116-2) is given, the function [LinIf\\_TxConfirmation](#page-116-1) shall report [LINIF\\_-](#page-81-10)

**[SWS\_LinIf\_00865]** dThe function [LinIf\\_TxConfirmation](#page-116-1) is only available if the LinIf module is configured as LIN slave node on at least one channel. In a pure LIN master configuration, this function is not available. This depends on the configuration

The callback function [LinIf\\_LinErrorIndication](#page-117-1) is only applicable for LIN slave

117 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

Rationale: Unexpected calls to [LinIf\\_TxConfirmation](#page-116-1) shall be ignored.

[E\\_NONEXISTENT\\_CHANNEL](#page-81-10) to the default error tracer.c

is only applicable for LIN slave nodes (available only if the ECU has any LIN slave channel).

<span id="page-116-1"></span>[NetworkHandleType](#page-86-2) Channel

*Reentrancy* Reentrant for different Channels. Non reentrant for the same Channel.

*Parameters (in)* Channel Identification of the LIN channel

*Service Name* LinIf\_TxConfirmation

*Service ID [hex]* 0x7a

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* LinIf.h

without further action.c

parameter [LinIfNodeType](#page-162-2).c

<span id="page-116-0"></span>**8.3.5 [LinIf\\_LinErrorIndication](#page-117-1)**

c

node.

*Sync/Async* Synchronous

*Syntax* void LinIf\_TxConfirmation (

<span id="page-116-2"></span>)

**[SWS\_LinIf\_91007] Definition of callback function LinIf\_LinErrorIndication** d

<span id="page-117-1"></span>[NetworkHandleType](#page-86-2) Channel, [Lin\\_SlaveErrorType](#page-86-52) ErrorStatus

*Reentrancy* Reentrant for different Channels. Non reentrant for the same Channel.

<span id="page-117-2"></span>ErrorStatus Type of detected error

*Description* The LIN Driver will call this function to report a detected error event during header or response

**[SWS\_LinIf\_00855]** dIf development error detection is enabled and an invalid value for [Channel](#page-117-2) is given, the function [LinIf\\_LinErrorIndication](#page-117-1) shall report [LINIF\\_-](#page-81-10)

**[SWS\_LinIf\_00866]** dThe function [LinIf\\_LinErrorIndication](#page-117-1) is only available if the LinIf module is configured as LIN slave node on at least one channel. In a pure LIN master configuration, this function is not available. This depends on the configuration

These functions are directly called by Basic Software Scheduler. The following functions shall have no return value and no parameter. All functions shall be non-reentrant.

118 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

processing. This function is only applicable for LIN slave nodes (available only if the ECU has

*Parameters (in)* Channel Identification of the LIN channel

any LIN slave channel).

[E\\_NONEXISTENT\\_CHANNEL](#page-81-10) to the default error tracer.c

*Service Name* LinIf\_LinErrorIndication

*Service ID [hex]* 0x7b

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* LinIf.h

parameter [LinIfNodeType](#page-162-2).c

<span id="page-117-0"></span>**8.4 Scheduled functions**

c

*Sync/Async* Synchronous

)

*Syntax* void LinIf\_LinErrorIndication (

<span id="page-118-0"></span>**8.4.1 [LinIf\\_MainFunction\\_<LinIfChannel.ShortName>](#page-118-2)**

*Syntax* void LinIf\_MainFunction\_<LinIfChannel.ShortName> (

*Service Name* LinIf\_MainFunction\_<LinIfChannel.ShortName>

*Description* The main processing function of the LIN Interface.

<span id="page-118-2"></span>void )

**Channel.ShortName>**

*Service ID [hex]* 0x80

and [LinTp\\_Shutdown](#page-109-2).

nel ([LinIfChannel](#page-157-1)).c

*Available via* SchM\_LinIf.h

d

c

<span id="page-118-1"></span>**[SWS\_LinIf\_00384] Definition of scheduled function LinIf\_MainFunction\_<LinIf**

*Upstream requirements:* [SRS\\_BSW\\_00373,](#page-25-17) [SRS\\_Lin\\_01546,](#page-26-5) [SRS\\_Lin\\_01561,](#page-26-19) [SRS\\_Lin\\_01555](#page-26-20)

Design hint: The function [LinIf\\_MainFunction\\_<LinIfChannel.ShortName>](#page-118-2) may be interrupted by other LIN Interface functions. Critical areas that are also modified by other functions shall be protected. Other LIN Interface API calls that may touch the same resources are the [LinIf\\_GotoSleep](#page-93-2), [LinIf\\_Transmit](#page-90-6), [LinIf\\_Sched](#page-92-1)[uleRequest](#page-92-1) and [LinIf\\_Wakeup](#page-94-0), and potentially also [LinIf\\_Init](#page-89-3), [LinTp\\_Init](#page-105-2)

**[SWS\_LinIf\_00725]** dThe function [LinIf\\_MainFunction\\_<LinIfChannel.-](#page-118-2)

**[SWS\_LinIf\_00726]** dThe function name of each instance of the LinIf MainFunction shall be [LinIf\\_MainFunction\\_<LinIfChannel.ShortName>](#page-118-2) where <[Lin-](#page-157-1)[IfChannel](#page-157-1).ShortName> corresponds to the Short Name of the respective LIN chan-

**[SWS\_LinIf\_00473]** dThe function [LinIf\\_MainFunction\\_<LinIfChannel.-](#page-118-2)

**[SWS\_LinIf\_00286]** dThe function [LinIf\\_MainFunction\\_<LinIfChannel.-](#page-118-2) [ShortName>](#page-118-2) shall poll the Schedule Table Manager which frame shall be transported.

**[SWS\_LinIf\_00287]** dOnly the function [LinIf\\_MainFunction\\_<LinIfChannel.-](#page-118-2) [ShortName>](#page-118-2) shall process the transportation (transmission and reception) of frames.

119 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

[ShortName>](#page-118-2) shall exist once per LIN channel of the LIN Interface module.c

[ShortName>](#page-118-2) shall operate per LIN channel of the LIN Interface module.c

This requirement is only applicable to LIN master nodes.c

This requirement is only applicable to LIN master nodes.c

been configured then this callout shall be called.

the wake-up detection and optionally sets the LIN hardware unit to reduced power operation mode (if

supported by HW).

state to LIN\_CH\_OPERATIONAL.

without generating a wake up pulse.

corresponding LIN channel. The LinTp\_Mode correlates to the LIN schedule table that should be

<span id="page-119-0"></span>**8.5 Expected interfaces**

<span id="page-119-1"></span>**8.5.1 Mandatory Interfaces**

<span id="page-119-2"></span>**8.5.2 Optional interfaces**

<span id="page-119-40"></span><span id="page-119-39"></span><span id="page-119-38"></span><span id="page-119-37"></span><span id="page-119-36"></span><span id="page-119-35"></span><span id="page-119-34"></span><span id="page-119-33"></span><span id="page-119-31"></span><span id="page-119-30"></span><span id="page-119-29"></span><span id="page-119-28"></span><span id="page-119-27"></span><span id="page-119-26"></span><span id="page-119-15"></span><span id="page-119-14"></span><span id="page-119-13"></span><span id="page-119-12"></span><span id="page-119-11"></span><span id="page-119-10"></span><span id="page-119-9"></span><span id="page-119-8"></span><span id="page-119-4"></span><span id="page-119-3"></span>of the module.

c

In this section, all interfaces required from other modules are listed.

*API Function Header File Description*

<span id="page-119-32"></span><span id="page-119-7"></span><span id="page-119-6"></span><span id="page-119-5"></span>This section defines all interfaces that are required to fulfill the core functionality.

**[SWS\_LinIf\_00359] Definition of mandatory interfaces required by module LinIf** d

[Det\\_ReportRuntimeError](#page-119-32) Det.h Service to report runtime errors. If a callout has

[Lin\\_GoToSleepInternal](#page-119-5) Lin.h Sets the channel state to LIN\_CH\_SLEEP, enables

[Lin\\_Wakeup](#page-119-6) Lin.h Generates a wake up pulse and sets the channel

[Lin\\_WakeupInternal](#page-119-7) Lin.h Sets the channel state to LIN\_CH\_OPERATIONAL

This section defines all interfaces, which are required to fulfill an optional functionality

<span id="page-119-41"></span><span id="page-119-25"></span><span id="page-119-24"></span><span id="page-119-23"></span><span id="page-119-22"></span><span id="page-119-21"></span><span id="page-119-20"></span><span id="page-119-19"></span><span id="page-119-18"></span><span id="page-119-17"></span><span id="page-119-16"></span>**[SWS\_LinIf\_00360] Definition of optional interfaces requested by module LinIf** d

[BswM\\_LinTp\\_RequestMode](#page-119-15) BswM\_LinTp.h Function called by LinTP to request a mode for the

5

120 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

used.

*API Function Header File Description*

object identified by SignalId with the signal referenced by the SignalDataPtr parameter.

go-to-sleep-command on the addressed LIN

necessary. The direction of the frame response (master response, slave response, slave-to-slave communication) is provided by the PduInfoPtr.

the addressed LIN channel.

channel.

Only used for LIN master nodes.

Only used for LIN master nodes.

Only used for LIN master nodes.

successfully on the network.

timeout occurs.

command is sent successfully or not sent

Only applicable for LIN slave nodes.

requested schedule table is active.

successfully on the network.

LIN transceiver hardware.

transceiver driver.

changing PduInfoPtr.

transmit a PDU.

network.

signal command is sent not successfully/

LIN transceiver has detected in the parameter "Reason". The ability to detect and differentiate the possible wakeup reasons depends strongly on the

switched to mode given in the parameter OpMode.

notification for wakeup events on the addressed

module) shall check whether the available data fits into the buffer size reported by PduInfoPtr->Sdu Length. If it fits, it shall copy its data into the buffer provided by PduInfoPtr->SduDataPtr and update the length of the actual copied data in PduInfoPtr->Sdu Length. If not, it returns E\_NOT\_OK without

confirms the transmission of a PDU, or the failure to

communication interface module.

command is received on the network or a bus idle

4

[Com\\_SendSignal](#page-119-14) Com.h The service Com\_SendSignal updates the signal

[Lin\\_CheckWakeup](#page-119-30) Lin.h This function checks if a wakeup has occurred on

[Lin\\_GoToSleep](#page-119-4) Lin.h The service instructs the driver to transmit a

[Lin\\_SendFrame](#page-119-3) Lin.h Sends a LIN header and a LIN response, if

[LinSM\\_GotoSleepConfirmation](#page-119-34) LinSM.h The LinIf will call this callback when the go to sleep

[LinSM\\_GotoSleepIndication](#page-119-35) LinSM.h The LinIf will call this callback when the go to sleep

[LinSM\\_ScheduleRequestConfirmation](#page-119-36) LinSM.h The LinIf module will call this callback when the new

[LinSM\\_WakeupConfirmation](#page-119-37) LinSM.h The LinIf will call this callback when the wake up

[LinTrcv\\_CheckWakeup](#page-119-31) LinTrcv.h Notifies the calling function if a wakeup is detected. [LinTrcv\\_GetBusWuReason](#page-119-28) LinTrcv.h This API provides the reason for the wakeup that the

[LinTrcv\\_GetOpMode](#page-119-27) LinTrcv.h API detects the actual software state of LIN

[LinTrcv\\_SetWakeupMode](#page-119-29) LinTrcv.h This API enables, disables and clears the

[LinTrcv\\_SetOpMode](#page-119-26) LinTrcv.h The internal state of the LIN transceiver driver is

[LSduR\\_LinIfRxIndication](#page-119-10) (draft) LSduR\_LinIf.h Indication of a received PDU from a lower layer

[LSduR\\_LinIfTriggerTransmit](#page-119-11) (draft) LSduR\_LinIf.h Within this API, the upper layer module (called

[LSduR\\_LinIfTxConfirmation](#page-119-13) (draft) LSduR\_LinIf.h The lower layer communication interface module

5

121 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

[Det\\_ReportError](#page-119-33) Det.h Service to report development errors.

[Lin\\_GetStatus](#page-119-8) Lin.h Gets the status of the LIN driver.

*API Function Header File Description*

an I-PDU segment (N-PDU) to the upper layer. Each call to this function provides the next part of the I-PDU data. The size of the remaining buffer is written to the position indicated by bufferSizePtr.

an I-PDU segment (N-PDU). Each call to this function provides the next part of the I-PDU data unless retry->TpDataState is TP\_DATARETRY. In this case the function restarts to copy the data beginning at the offset from the current position indicated by retry->TxTpDataCnt. The size of the remaining data is written to the position indicated by

API, the result indicates whether the transmission

N-SDU. The N-SDU might be fragmented into multiple N-PDUs (FF with one or more following CFs) or might consist of a single N-PDU (SF). The service shall provide the currently available maximum buffer size when invoked with TpSdu

transmitted on its network, the result indicates whether the transmission was successful or not.

availableDataPtr.

was successful or not.

Length equal to 0.

4

[PduR\\_LinTpCopyTxData](#page-119-16) PduR\_LinTp.h This function is called to acquire the transmit data of

[PduR\\_LinTpRxIndication](#page-119-25) PduR\_LinTp.h Called after an I-PDU has been received via the TP

[PduR\\_LinTpStartOfReception](#page-119-20) PduR\_LinTp.h This function is called at the start of receiving an

[PduR\\_LinTpTxConfirmation](#page-119-18) PduR\_LinTp.h This function is called after the I-PDU has been

In this section, all interfaces are listed, where the target function of any upper layer to be called has to be set up by configuration. These call-out services are specified and implemented in the upper communication modules, which use the LIN Interface according to the AUTOSAR BSW architecture. The specific call-out notification is specified in

As far the interface name is not specified to be mandatory, no call-out is performed, if no API name is configured. This section describes only the content of notification of the call-out, the call context inside the LIN Interface and exact time by the call event.

<User>\_NotificationName – This condition is applied for such interface services that will be implemented in the upper layer ('user') and called by the LIN Interface. This condition displays the symbolic name of the functional group in a call-out service in the corresponding upper layer. Each upper layer can define no, one or several call-out

122 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

the corresponding SWS document (see [Chapter](#page-16-0) [3](#page-16-0) ["Related documentation"](#page-16-0)).

services for the same functionality (i.e. transmit confirmation).

[Mirror\\_ReportLinFrame](#page-119-9) Mirror.h Reports a received or transmitted LIN frame. [PduR\\_LinTpCopyRxData](#page-119-23) PduR\_LinTp.h This function is called to provide the received data of

*API Function Header File Description*

c

<span id="page-121-0"></span>**8.5.3 Configurable interfaces**

<span id="page-122-2"></span>**8.5.3.1 [<User>\\_ScheduleRequestConfirmation](#page-122-1)**

*Service Name* < User >\_ScheduleRequestConfirmation

)

*Sync/Async* Synchronous *Reentrancy* Reentrant

[uleRequestConfirmationUL](#page-160-1).

<span id="page-122-3"></span>**8.5.3.2 [<User>\\_GotoSleepConfirmation](#page-122-4)**

*Service Name* < User >\_GotoSleepConfirmation

)

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* void < User >\_GotoSleepConfirmation (

boolean success

*Parameters (in)* channel Identification of the LIN channel

<span id="page-122-4"></span>[NetworkHandleType](#page-86-2) channel,

*Parameters (inout)* None *Parameters (out)* None *Return value* None

c

**firmation** d

*Syntax* void < User >\_ScheduleRequestConfirmation (

*Parameters (in)* channel Identification of the LIN channel

of the corresponding LinIfChannel

<span id="page-122-1"></span>[NetworkHandleType](#page-86-2) channel,

[LinIf\\_SchHandleType](#page-87-5) ScheduleTableIdx

ScheduleTableIdx Index of the scheduled table

*Description* The LinIf will call this function when the schedule table change request has been performed. *Available via* Configuration parameters LinIfScheduleRequestConfirmationUL and LinIfPublicCddHeaderFile

Configuration of [<User>\\_ScheduleRequestConfirmation](#page-122-1): The name of the API [<User>\\_ScheduleRequestConfirmation](#page-122-1) which will be called by the LIN Interface module shall be configured for the LIN Interface module by parameter [LinIfSched-](#page-160-1)

**[SWS\_LinIf\_00521] Definition of configurable interface < User >\_GotoSleepCon-**

5

123 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

success True if goto sleep was successfully sent, false otherwise

**questConfirmation** d

<span id="page-122-0"></span>**[SWS\_LinIf\_00520] Definition of configurable interface < User >\_ScheduleRe-**

4

*Available via* Configuration parameters LinIfGotoSleepConfirmationUL and LinIfPublicCddHeaderFile of the

Configuration of [<User>\\_GotoSleepConfirmation](#page-122-4): The name of the API [<User>](#page-122-4) [\\_GotoSleepConfirmation](#page-122-4) which will be called by the LIN Interface module shall be configured for the LIN Interface module by parameter [LinIfGotoSleepConfirma-](#page-158-0)

**[SWS\_LinIf\_00522] Definition of configurable interface < User >\_WakeupConfir-**

*Description* The LinIf will call this function when the wake up signal command is sent not successfully/

*Available via* Configuration parameters LinIfWakeupConfirmationUL and LinIfPublicCddHeaderFile of the

Configuration of [<User>\\_WakeupConfirmation](#page-123-1): The name of the API [<User>\\_-](#page-123-1) [WakeupConfirmation](#page-123-1) which will be called by the LIN Interface module shall be configured for the LIN Interface module by parameter [LinIfWakeupConfirmationUL](#page-161-0).

124 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

success True if wakeup was successfully sent, false otherwise

*Description* The LinIf will call this function when the go to sleep command is sent not successfully/

successfully on the bus.

<span id="page-123-0"></span>**8.5.3.3 [<User>\\_WakeupConfirmation](#page-123-1)**

*Service Name* < User >\_WakeupConfirmation

)

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Syntax* void < User >\_WakeupConfirmation (

boolean success

successfully on the bus.

corresponding LinIfChannel

*Parameters (in)* channel Identification of the LIN channel

<span id="page-123-1"></span>[NetworkHandleType](#page-86-2) channel,

corresponding LinIfChannel

*Parameters (inout)* None *Parameters (out)* None *Return value* None

c

[tionUL](#page-158-0).

**mation** d

c

<span id="page-124-1"></span>**8.5.3.4 [<User>\\_GotoSleepIndication](#page-124-0)**

*Service Name* <User>\_GotoSleepIndication

)

*Reentrancy* Reentrant for different Channels

*Sync/Async* Synchronous

*Parameters (inout)* None *Parameters (out)* None *Return value* None

<span id="page-124-4"></span>**[SWS\_LinIf\_00722]** *Status:* OBSOLETE

*Syntax* void <User>\_GotoSleepIndication (

<span id="page-124-0"></span>[NetworkHandleType](#page-86-2) Channel

*Parameters (in)* Channel Identification of the LIN channel

corresponding LinIfChannel

<span id="page-124-2"></span>**8.5.3.5 <User\_TriggerTransmit> (OBSOLETE)**

removed as the API has been set to OBSOLETE.

<span id="page-124-3"></span>**8.5.3.6 <User\_TxConfirmation> (OBSOLETE)**

removed as the API has been set to OBSOLETE.

**tion** d

c

**[SWS\_LinIf\_00880] Definition of configurable interface <User>\_GotoSleepIndica-**

*Description* The LinIf will call this callback when the go to sleep command is received on the network or a bus idle timeout occurs. Only applicable for LIN slave nodes. *Available via* Configuration parameters LinIfGotoSleepIndicationUL and LinIfPublicCddHeaderFile of the

Configuration of [<User>\\_GotoSleepIndication](#page-124-0): The name of the API [<User>\\_-](#page-124-0) [GotoSleepIndication](#page-124-0) which will be called by the LIN Interface module shall be configured for the LIN Interface module by parameter [LinIfGotoSleepIndicationUL](#page-158-1).

Note: The API table for <User\_TriggerTransmit> ([SWS\_LinIf\_00528]) has been

Configuration of <User\_TriggerTransmit>: The name of the API <User\_TriggerTransmit> which will be called by the LIN Interface module shall be configured

dConfiguration of <User\_TriggerTransmit>: If LinIfUserTxUL is set to PDUR,

Note: The API table for <User\_TxConfirmation> ([SWS\_LinIf\_00529]) has been

125 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

for the LIN Interface module by parameter LinIfTxTriggerTransmitUL.

LinIfTxTriggerTransmitUL must be [PduR\\_LinIfTriggerTransmit](#page-119-38).c

Configuration of <User\_TxConfirmation>: The name of the API <User\_TxConfirmation> which will be called by the LIN Interface module shall be configured for

dConfiguration of <User\_TxConfirmation>: If LinIfUserTxUL is set to PDUR,

Note: The API table for <User\_RxIndication> ([SWS\_LinIf\_00530]) has been re-

Configuration of <User\_RxIndication>: The name of the API <User\_RxIndication> which will be called by the LIN Interface module shall be configured for the LIN

dConfiguration of <User\_RxIndication>: If LinIfUserRxIndicationUL is set to

The callout function [<User\\_ResponseErrorSignalChanged>](#page-125-2) is only applicable for

**[SWS\_LinIf\_00856] Definition of configurable interface <User\_ResponseError**

<span id="page-125-2"></span>5

126 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

PDUR, LinIfRxIndicationUL must be [PduR\\_LinIfRxIndication](#page-119-40).c

the LIN Interface module by parameter LinIfTxConfirmationUL.

LinIfTxConfirmationUL must be [PduR\\_LinIfTxConfirmation](#page-119-39).c

<span id="page-125-0"></span>**8.5.3.7 <User\_RxIndication> (OBSOLETE)**

moved as the API has been set to OBSOLETE.

Interface module by parameter LinIfRxIndicationUL.

**8.5.3.8.1 [<User\\_ResponseErrorSignalChanged>](#page-125-2)**

*Service Name* <User\_ResponseErrorSignalChanged>

)

*Syntax* void <User\_ResponseErrorSignalChanged> (

[NetworkHandleType](#page-86-2) Channel, boolean RespErrSigValue

<span id="page-125-3"></span>**[SWS\_LinIf\_00723]** *Status:* OBSOLETE

<span id="page-125-4"></span>**[SWS\_LinIf\_00724]** *Status:* OBSOLETE

LIN slave node.

**SignalChanged>** d

<span id="page-125-1"></span>**8.5.3.8 Callout definitions**

4

Configuration of [<User\\_ResponseErrorSignalChanged>](#page-125-2): The name of the API [<User\\_ResponseErrorSignalChanged>](#page-125-2) which will be called by the LIN Interface module shall be configured for the LIN Interface module by parameter [LinIfRespon-](#page-153-1)

The callout function [<User\\_SaveConfigurationRequest>](#page-126-0) is only applicable for

**[SWS\_LinIf\_00857] Definition of configurable interface <User\_SaveConfiguration**

*Return value* boolean True if a positive response shall be transmitted, false if no

5

127 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

response shall be transmitted.

RespErrSigValue Current value of the response error signal. True if the signal is set

Only applicable for LIN slave nodes.

to 1, false otherwise.

*Reentrancy* Reentrant for different Channels. Non reentrant for the same Channel.

*Description* Notifies the change of the response error signal with the new value. Only applicable for LIN slave nodes.

*Parameters (in)* Channel Identification of the LIN channel.

*Service ID [hex]* 0x74

*Parameters (inout)* None *Parameters (out)* None *Return value* None

c

*Available via* LinIf\_Externals.h

[seErrorSignalChangedCallout](#page-153-1).

LIN slave node.

**Request>** d

This callout is optional, see [\[SWS\\_LinIf\\_00766\]](#page-58-3).

**8.5.3.8.2 [<User\\_SaveConfigurationRequest>](#page-126-0)**

*Service Name* <User\_SaveConfigurationRequest>

)

*Service ID [hex]* 0x75

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* boolean <User\_SaveConfigurationRequest> (

<span id="page-126-0"></span>[NetworkHandleType](#page-86-2) Channel

*Parameters (in)* Channel Identification of the LIN channel.

*Sync/Async* Synchronous

4

This callout is optional, depending if the SaveConfiguration node configuration service is directly supported (configuration parameter [LinIfSaveConfigura-](#page-154-2)

Configuration of [<User\\_SaveConfigurationRequest>](#page-126-0): The name of the API [<User\\_SaveConfigurationRequest>](#page-126-0) which will be called by the LIN Interface module shall be configured for the LIN Interface module by parameter [LinIfSave-](#page-154-2)

Note: The functions [LinIf\\_GetConfiguredNAD](#page-103-1) and [LinIf\\_GetPIDTable](#page-101-0) are intended to be used after reception of a SaveConfiguration request to read the cur-

128 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

*Description* Notifies the reception of a SaveConfiguration request.

*Available via* LinIf\_Externals.h

c

[tionCallout](#page-154-2)).

[ConfigurationCallout](#page-154-2).

rent LIN configuration.

Only applicable for LIN slave nodes.

<span id="page-128-0"></span>**9 Sequence diagrams**

<span id="page-128-1"></span>**9.1 Frame Transmission**

send and the delay to the next frame.

and not in the LIN Interface.

[,](#page-118-2) the frame is finished.

<span id="page-128-2"></span>**9.1.1 Frame transmission in master nodes**

This section is only applicable to LIN master nodes.

information is depicted in [Figure](#page-129-1) [9.2](#page-129-1) following the diagram.

UML diagram.

shown.

This chapter shows use cases for LIN communication and API usage. As the communication is in real-time, it is not easy to show the real-time behavior in the UML dynamic diagrams. It is advisable to read the corresponding descriptive text to each

To show the behavior of the modules in the different use cases, there are local function calls made to show what is done and when to get information. It is not mandatory to use these local functions. They are here just to make the use cases more understandable.

Note that all parameters and return types are omitted to make the diagrams easier to read and understand. If needed for clarification the parameter value or return value are

The following use case shows the transmission of a LIN frame. The first call of the [LinIf\\_MainFunction\\_<LinIfChannel.ShortName>](#page-118-2) requests transmission of the header and the response. During the second call, the frame is under transmission. In the third call of the [LinIf\\_MainFunction\\_<LinIfChannel.ShortName>](#page-118-2)

The RequestFrame call in the diagram is the interface call to the Schedule Table Manager. The [LinIf\\_MainFunction\\_<LinIfChannel.ShortName>](#page-118-2) gets the frame to

The CopyBuffer call is to show that the copying of the SDU is made in the LIN Driver

The dynamic diagram in [Figure](#page-129-0) [9.1](#page-129-0) does not show any timing information. The timing

129 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

CopyBuffer()

«module» Lin

«module» LSduR

LinIf\_MainFunction\_<ChannelId>()

«module» LinIf

RequestFrame()

LSduR\_LinIfTxConfirmation()

<span id="page-129-0"></span>**Figure 9.1: Frame transmission (master node)**

<span id="page-129-1"></span>**Figure 9.2: Timing information for transmitted frame**

130 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

SetupBuffer()

LSduR\_LinIfTriggerTransmit()

LinIf\_MainFunction\_<ChannelId>()

LinIf\_MainFunction\_<ChannelId>()

Lin\_GetStatus(): LIN\_TX\_OK

Lin\_GetStatus()

Lin\_SendFrame()

BSW Task (OS task or cyclic call)

<span id="page-130-0"></span>**9.1.2 Frame transmission in slave nodes**

function SetPduPtrValues).

and not in the LIN Interface.

LSduR\_LinIfTxConfirmation()

<span id="page-130-2"></span>**9.2.1 Frame reception in master nodes**

This section is only applicable to LIN master nodes.

<span id="page-130-1"></span>**9.2 Frame Reception**

LSduR\_LinIfTriggerTransmit()

SetupBuffer()

«module» LSduR

This section is only applicable to LIN slave nodes.

«module» LinIf

The following use case [\(Figure](#page-130-3) [9.3\)](#page-130-3) shows the transmission of a LIN frame. After a received LIN header is indicated by the LIN driver, the PID is evaluated (shown by function EvaluatePID). If it's determined to belong to a transmission frame, the transmission response data is requested from upper layer. The buffer to which SduPtr member in PduPtr parameter points to can be directly passed to let the upper layer copy the transmission data to the provided buffer. The LIN interface informs the driver about the response type by setting the appropriate members of PduPtr (shown by

The CopyBuffer call is to show that the copying of the SDU is made in the LIN Driver

LinIf\_HeaderIndication()

LinIf\_TxConfirmation()

<span id="page-130-3"></span>**Figure 9.3: Frame transmission (slave node)**

The following use case [\(Figure](#page-131-1) [9.4\)](#page-131-1) shows the reception of a LIN frame. The first call of the [LinIf\\_MainFunction\\_<LinIfChannel.ShortName>](#page-118-2) requests transmission

131 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

SetPduPtrValues()

EvaluatePID()

«module» Lin

AUTOSAR CP R24-11

«Peripheral» LinController/UART

Interrupt()

CopyBuffer()

Interrupt()

«module» Lin

AllocateRxBuffer()

Lin\_GetStatus(): LIN\_RX\_OK Lin\_GetStatus()

Lin\_SendFrame()

of the header. During the second call, the frame is under transmission. In the third call,

The RequestFrame call in the diagram is the interface call to the Schedule Table Manager. The [LinIf\\_MainFunction\\_<LinIfChannel.ShortName>](#page-118-2) gets the frame to

The AllocateRxBuffer call is to show that the storage of the received frame is made

«module» LinIf

RequestFrame()

the frame is finished (this call is called after the maximum frame length).

LSduR\_LinIfRxIndication()

<span id="page-131-1"></span>CopyBuffer()

**Figure 9.4: Frame reception (master node)**

The following use case [\(Figure](#page-132-2) [9.5\)](#page-132-2) shows the reception of a LIN frame. After a received LIN header is indicated by the LIN driver, the PID is evaluated (shown by function EvaluatePID). If it's determined to belong to a reception frame, the LIN interface informs the driver about the response type by setting the appropriate members of

132 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

send and the delay to the next frame.

BSW Task (OS task or cyclic call)

in the LIN Driver and not in the LIN Interface.

«module» LSduR

LinIf\_MainFunction\_<ChannelId>()

LinIf\_MainFunction\_<ChannelId>()

LinIf\_MainFunction\_<ChannelId>()

<span id="page-131-0"></span>**9.2.2 Frame reception in slave nodes**

This section is only applicable to LIN slave nodes.

PduPtr (shown by function SetPduPtrValues).

Lin\_Interrupt()

AllocateRxBuffer()

Lin\_Interrupt()

The AllocateRxBuffer call is to show that the storage of the received frame is made

LinIf\_HeaderIndication()

SetPduPtrValues()

EvaluatePID()

LinIf\_RxIndication()

<span id="page-132-2"></span>**Figure 9.5: Frame reception (slave node)**

The third direction for a LIN frame is that two slaves communicate with each other. In this case, the master (LIN Interface) transmits the header and one slave transmits the response. The difference between the transmit direction is that the master does not monitor the response of the frame. Therefore, the frame header is transmitted and no

133 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

<span id="page-132-0"></span>**9.3 [Slave-to-slave](#page-15-0) / Irrelevant communication**

<span id="page-132-1"></span>**9.3.1 [Slave-to-slave](#page-15-0) communication in master nodes**

This section is only applicable to LIN master nodes.

further action is made [\(Figure](#page-133-2) [9.6\)](#page-133-2).

«module» Lin

in the LIN Driver and not in the LIN Interface.

CopyBuffer()

LSduR\_LinIfRxIndication()

«module» LinIf

«module» LSduR

AUTOSAR CP R24-11

«Peripheral» LinController/UART

«module» Lin

«Peripheral» LinController/UART

Lin\_Interrupt()

BSW Task (OS task or cyclic call)

LinIf\_MainFunction\_<ChannelId>()

<span id="page-133-0"></span>**9.3.2 Irrelevant communication in slave nodes**

This section is only applicable to LIN slave nodes.

No further action is made [\(Figure](#page-133-3) [9.7\)](#page-133-3).

«module» LinIf

<span id="page-133-1"></span>**9.4 Sporadic frame (Master only)**

<span id="page-133-3"></span>SetPduPtrValues()

[frames](#page-15-3) are handled like reception of [Unconditional frames](#page-29-3).

EvaluatePID()

LinIf\_HeaderIndication()

«module» LinIf

<span id="page-133-2"></span>**Figure 9.6: [Slave-to-slave](#page-15-0) communication (master)**

The third direction for a LIN frame is that the frame is not relevant for the slave node and is ignored. After a received LIN header is indicated by the LIN driver, the PID is evaluated (shown by function EvaluatePID). If it's determined to belong to an [Irrelevant frame](#page-15-1), the LIN interface informs the driver about the response type by setting the appropriate members of PduPtr (shown by function SetPduPtrValues).

> «module» Lin

**Figure 9.7: Irrelevant communication (slave node)**

This section is only applicable to LIN master nodes. For LIN slave nodes, [Sporadic](#page-15-3)

The following use case [\(Figure](#page-134-3) [9.8\)](#page-134-3) shows an upper layer requesting transmission of a [Sporadic frame](#page-15-3). Actually, this call does not initiate the transmission of the frame since the schedule table must be followed. It just marks the frame for transmission.

134 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

RequestFrame()

Lin\_SendFrame()

When the [Sporadic slot](#page-15-2) (note that the schedule entry for a [Sporadic frame](#page-15-3) is a slot and not a frame) is due in the schedule table, the [LinIf\\_MainFunction\\_-](#page-118-2) [<LinIfChannel.ShortName>](#page-118-2) transmits the [Sporadic frame](#page-15-3) as a normal trans-

The CheckId function is to show that the LIN Interface must check what frame is passed (convert the ID from the upper layer to the correct PID) from the upper layer.

The SetFlag function is a local function to flag the [Sporadic frame](#page-15-3) for transmission

LinIf\_Transmit()

<span id="page-134-3"></span>**Figure 9.8: Sporadic frame (master node)**

«module» LinIf

CheckId()

SetFlag()

mitted frame and according to the priority rules for [Sporadic frames](#page-15-3).

in the LIN Interface. There is one flag for each [Sporadic frame](#page-15-3).

«module» LSduR

<span id="page-134-0"></span>**9.5 Event-triggered frame**

• One slave node answers

<span id="page-134-2"></span>**9.5.1.1 With no answer**

[frame](#page-29-6) header and no response.

All three use cases are shown below.

• No answer

<span id="page-134-1"></span>**9.5.1 Event-triggered frame in master nodes**

This section is only applicable to LIN master nodes.

There are three results for an [Event-triggered frame](#page-29-6):

• Two or more slaves answers so that there is a collision on the bus

The following use case [\(Figure](#page-135-1) [9.9\)](#page-135-1) shows the transmission of an [Event-triggered](#page-29-6)

135 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

«module» Lin

AllocateRxBuffer()

The first call of the [LinIf\\_MainFunction\\_<LinIfChannel.ShortName>](#page-118-2) requests transmission of the header. During the second call, the frame is under transmission. In the third call, the frame is finished (this call is called after the maximum

The RequestFrame call in the diagram is the interface call to the Schedule Table Manager. The [LinIf\\_MainFunction\\_<LinIfChannel.ShortName>](#page-118-2) gets the frame to

The AllocateRxBuffer call is to show that the storage of the received SDU is made

No slave responds to the [Event-triggered frame](#page-29-6) header. The [LinIf\\_Main-](#page-118-2)[Function\\_<LinIfChannel.ShortName>](#page-118-2) recognizes this situation and takes no ac-

RequestFrame()

<span id="page-135-1"></span>**Figure 9.9: [Event-triggered frame](#page-29-6) with no answer (master node)**

The following use case [\(Figure](#page-136-1) [9.10\)](#page-136-1) shows the transmission of an [Event-triggered](#page-29-6)

The first call of the [LinIf\\_MainFunction\\_<LinIfChannel.ShortName>](#page-118-2) requests transmission of the header. During the second call, the frame is under transmission. In the third call, the frame is finished (this call is called after the maximum

136 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

Lin\_GetStatus(): LIN\_RX\_NO\_RESPONSE Lin\_GetStatus()

Lin\_SendFrame()

frame length).

BSW Task (OS task or cyclic call)

send and the delay to the next frame.

in the LIN Driver and not in the LIN Interface.

LinIf\_MainFunction\_<ChannelId>()

LinIf\_MainFunction\_<ChannelId>()

<span id="page-135-0"></span>**9.5.1.2 With answer (No collision)**

frame length).

[frame](#page-29-6) header with a response from one slave.

LinIf\_MainFunction\_<ChannelId>()

tion since this is not considered to be a communication error.

«module» LinIf

«module» Lin

AllocateRxBuffer()

The RequestFrame call in the diagram is the interface call to the Schedule Table Manager. The [LinIf\\_MainFunction\\_<LinIfChannel.ShortName>](#page-118-2) gets the frame to

The AllocateRxBuffer call is to show that the storage of the received SDU is made

The ResolvePid call is to show that the received PID in the first data field is converted

LSduR\_LinIfRxIndication()

<span id="page-136-1"></span>**Figure 9.10: [Event-triggered frame](#page-29-6) with answer (no collision) (master node)**

The following use case [\(Figure](#page-137-1) [9.11\)](#page-137-1) shows the transmission of an [Event-triggered](#page-29-6) [frame](#page-29-6) header with a response from more than one slave. This means that there is a

The first call of the [LinIf\\_MainFunction\\_<LinIfChannel.ShortName>](#page-118-2) requests transmission of the header. During the second call, the frame is under transmission. In the third call, the frame is finished (this call is called after the maximum

137 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

CopyBuffer()

LinIf\_MainFunction\_<ChannelId>()

LinIf\_MainFunction\_<ChannelId>()

LinIf\_MainFunction\_<ChannelId>()

«module» LinIf

RequestFrame()

ResolvePid()

Lin\_GetStatus(): LIN\_RX\_OK

Lin\_GetStatus()

Lin\_SendFrame()

send and the delay to the next frame.

BSW Task (OS task or cyclic call)

<span id="page-136-0"></span>**9.5.1.3 With collision**

frame length).

collision in the response field.

in the LIN Driver and not in the LIN Interface.

to the PduId that upper layer understands.

«module» LSduR

«module» Lin

AllocateRxBuffer()

The RequestFrame call in the diagram is the interface call to the Schedule Table Manager. The [LinIf\\_MainFunction\\_<LinIfChannel.ShortName>](#page-118-2) gets the frame to

The AllocateRxBuffer call is to show that the storage of the received SDU is made

The local function ChangeToCollisionResolvingSchedule switches to the corresponding collision resolving schedule table to enable sporadic transmission from slave.

RequestFrame()

<span id="page-137-1"></span>**Figure 9.11: [Event-triggered frame](#page-29-6) with collision (master node)**

The following use case [\(Figure](#page-138-1) [9.12\)](#page-138-1) shows an upper layer requesting transmission of an [Event-triggered frame](#page-29-6). It just marks the frame for transmission. When the header of the [Event-triggered frame](#page-29-6) is received for which the associated response is pending, the transmission is requested from upper layer like for an uncon-

The CheckId function is to show that the LIN Interface must check what frame is passed (convert the ID from the upper layer to the correct PID) from the upper layer.

138 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

Lin\_GetStatus(): LIN\_RX\_ERROR

ChangeToCollisionResolvingSchedule()

Lin\_GetStatus()

Lin\_SendFrame()

«module» LinIf

send and the delay to the next frame.

BSW Task (OS task or cyclic call)

in the LIN Driver and not in the LIN Interface.

LinIf\_MainFunction\_<ChannelId>()

LinIf\_MainFunction\_<ChannelId>()

LinIf\_MainFunction\_<ChannelId>()

<span id="page-137-0"></span>**9.5.2 Event-triggered frame in slave nodes**

ditional transmission frame.

This section is only applicable to LIN slave nodes.

«module» Lin

The SetFlag function is a local function to flag the [Event-triggered frame](#page-29-6) for transmission in the LIN Interface. There is one flag for each [Event-triggered](#page-29-6)

The CopyPID function is to show that that the LIN Interface must copy the PID of the

The ClearFlag function is a local function to clear the pending flag of an [Event-](#page-29-6)

LinIf\_TxConfirmation()

LinIf\_HeaderIndication()

CopyPID()

ClearFlag()

<span id="page-138-1"></span>**Figure 9.12: [Event-triggered frame](#page-29-6) (slave node)**

The following diagram [\(Figure](#page-139-0) [9.13\)](#page-139-0) shows the transmission of a TP message. The initiation of the message, the continuous copying of the data and the finish of the message are shown. The actual transmission of the [MRF](#page-14-6)/[SRF](#page-14-2) is not shown in the diagram

The TP message start is always initiated by requesting to send the TP message from the PDU Router. For LIN master nodes, the schedule table change to the diagnostic request schedule is requested if a schedule table change is enabled by the configuration

139 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

SetFlag()

EvaluatePID()

CheckId()

«module» LinIf

requested [Event-triggered frame](#page-29-6) to the first byte of the payload data.

[-triggered frame](#page-29-6) after successful transmission.

LSduR\_LinIfTriggerTransmit()

LinIf\_Transmit()

LSduR\_LinIfTxConfirmation()

<span id="page-138-0"></span>**9.6 Transport Protocol message transmission**

parameter (see the parameter [LinTpScheduleChangeDiag](#page-194-0)).

and it has the same behavior as frame transmission.

SetupBuffer()

«module» LSduR

[frame](#page-29-6).

The TP message is finished after the last N-PDU ([SF](#page-14-10) or [CF](#page-14-14)) is transmitted. The PDU Router is notified of the completion of the message transmission. For LIN master nodes, the schedule table change to the diagnostic response schedule is requested if a schedule table change is enabled by the configuration parameter (see the parameter

> «module» PduR

LinSM\_ScheduleRequest()

BswM\_LinTp\_RequestMode()

LinIf\_MainFunction\_<ChannelId>()

LinIf\_MainFunction\_<ChannelId>()

LinSM\_ScheduleRequest()

<span id="page-139-0"></span>**Figure 9.13: Transport Protocol message transmission**

140 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

[LinTpScheduleChangeDiag](#page-194-0)).

«module» BswM

opt Schedule table change is enabled

opt Schedule table change is enabled

BSW Task (OS task or cyclic call)

[TP message transmission]

loop

[Ending TP message]

alt TP status [Starting TP message] AUTOSAR CP R24-11

«module» LinIf

LinIf\_ScheduleRequest()

«module» LinSM

LinTp\_Transmit()

PduR\_LinTpTxConfirmation()

PduR\_LinTpCopyTxData()

BswM\_LinTp\_RequestMode()

LinIf\_ScheduleRequest()

<span id="page-140-0"></span>**9.7 Transport Protocol message reception**

the same behavior as frame reception.

API [PduR\\_LinTpCopyRxData](#page-119-23).

[uleChangeDiag](#page-194-0))

The following diagram [\(Figure](#page-141-0) [9.14\)](#page-141-0) shows the reception of a TP message. The initiation of the message, the continuous copying of the data and the finish of the message are shown. The actual reception of the [MRF](#page-14-6)/[SRF](#page-14-2) is not shown in the diagram and it has

The TP message start is always initiated by receiving a [SF](#page-14-10) or [FF](#page-14-13) from the LIN Driver. In addition, if a [SF](#page-14-10) or [FF](#page-14-13) is received when there is an ongoing reception, a new TP message reception is initiated. Incoming data is provided to the PDU Router via the

The continuous reception of the message is made by copying the N-SDU from the [SRF](#page-14-2).

The TP message is finished after the last N-PDU ([SF](#page-14-10) or [CF](#page-14-14)) is received. The PDU Router is notified of the reception of the complete message. For LIN master nodes, the schedule table change to the applicative schedule is requested if a schedule table change is enabled by the configuration parameter. (see the parameter [LinTpSched-](#page-194-0)

141 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

«module» PduR

LinIf\_MainFunction\_<ChannelId>()

«module» LinSM

PduR\_LinTpStartOfReception()

PduR\_LinTpCopyRxData()

PduR\_LinTpCopyRxData()

PduR\_LinTpRxIndication()

BSW Task (OS task or cyclic call)

alt TP status

[TP message reception]

loop

[TP message finish]

[TP reception message start / buffer request]

«module» BswM

opt Schedule table change is enabled

LinIf\_MainFunction\_<ChannelId>()

LinIf\_MainFunction\_<ChannelId>()

LinSM\_ScheduleRequest()

<span id="page-141-0"></span>**Figure 9.14: Transport Protocol message reception**

142 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

BswM\_LinTp\_RequestMode()

LinIf\_ScheduleRequest()

Close Connection()

AUTOSAR CP R24-11

«module» LinIf

<span id="page-142-0"></span>**9.8 Go to sleep process**

mand.

schedule entry is due.

<span id="page-142-1"></span>**9.8.1 Go to sleep process in master nodes**

This section is only applicable to LIN master nodes.

This use case in [Figure](#page-143-1) [9.15](#page-143-1) shows the execution of the [LinIf\\_GotoSleep](#page-93-2) com-

The [LinIf\\_MainFunction\\_<LinIfChannel.ShortName>](#page-118-2) that is executed subsequent to the [LinIf\\_GotoSleep](#page-93-2) call is to show that the go-to-sleep command is not executed immediately. The go-to-sleep command is transmitted when the next

143 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

Note that the LIN Interface sets the state to sleep even if the status is failure.

«module» Lin

Lin\_GoToSleepInternal()

Lin\_GoToSleep()

Lin\_GetStatus()

Lin\_GetStatus(): LIN\_CH\_SLEEP

LinTrcv\_SetOpMode(LINTRCV\_TRCV\_MODE\_SLEEP)

SetMode()

«module» LinIf

BSW Task (OS task or cyclic call)

> alt Channel state [channel is not in sleep mode]

[channel is in sleep mode]

«module» LinIf User

LinIf\_MainFunction\_<ChannelId>()

LinIf\_GotoSleep()

opt Transceiver Driver is supported

<span id="page-143-0"></span>**9.8.2 Go to sleep process in slave nodes**

This section is only applicable to LIN slave nodes.

LinIf\_MainFunction\_<ChannelId>()

LinIf\_MainFunction\_<ChannelId>()

LinIf\_MainFunction\_<ChannelId>()

LinIf\_MainFunction\_<ChannelId>()

LinIf\_SetTrcvMode

(LINTRCV\_TRCV\_MODE\_SLEEP)

<span id="page-143-1"></span>**Figure 9.15: Go-to-sleep command process (master nodes)**

144 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

<User>\_GotoSleepConfirmation()

AUTOSAR CP R24-11

«module» LinTrcv

«module» Lin

LinTrcv\_SetOpMode(LINTRCV\_TRCV\_MODE\_SLEEP)

This use case in [Figure](#page-144-2) [9.16](#page-144-2) shows the execution of the sleep transition, either caused by reception of a go-to-sleep command or by the detection of a bus idle condition.

<span id="page-144-2"></span>**Figure 9.16: Go-to-sleep process (slave node)**

The wake-up use cases are described in chapter 9 of the AUTOSAR Specification of

• The first shows when the upper layer request wake-up of the LIN cluster AND the

• The second shows when the upper layer request wake-up of the LIN cluster AND

145 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

SetMode()

Lin\_GoToSleepInternal()

«module» LinIf

«module» LinIf User

opt Transceiver Driver is supported

<span id="page-144-0"></span>**9.9 Wake up request**

the ECU State Manager [\[10\]](#page-16-11).

<span id="page-144-1"></span>**9.10 Internal wake-up**

cluster is in sleep.

the cluster is awake.

There are two different use cases in [Figure](#page-145-0) [9.17:](#page-145-0)

<User>\_GotoSleepConfirmation()

LinIf\_SetTrcvMode(LINTRCV\_TRCV\_MODE\_SLEEP)

LinIf\_GotoSleep()

<User>\_GotoSleepIndication()

AUTOSAR CP R24-11

«module» LinTrcv

«module» Lin

Lin\_Wakeup()

«module» LinIf

LinIf\_Wakeup()

LinIf\_Wakeup()

<User>\_WakeupConfirmation()

(LINTRCV\_TRCV\_MODE\_NORMAL) LinTrcv\_SetOpMode(LINTRCV\_TRCV\_MODE\_NORMAL)

<span id="page-145-0"></span>**Figure 9.17: Internal wake-up**

146 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

BSW Task (OS task or cyclic call)

«module» LinIf User

alt Bus Status [bus is asleep]

[bus is awake]

opt Transceiver Driver is supported

LinIf\_SetTrcvMode

LinIf\_MainFunction\_<ChannelId>()

AUTOSAR CP R24-11

«module» LinTrcv

<span id="page-146-0"></span>**10 Configuration specification**

<span id="page-146-1"></span>**10.1 How to read this chapter**

SWS\_BSWGeneral [\[7\]](#page-16-8).

(containers) and the parameters of the module LIN Interface.

<span id="page-146-2"></span>**10.2 Containers and configuration parameters**

of the parameters describe [Chapter](#page-29-0) [7](#page-29-0) and [Chapter](#page-86-4) [8.](#page-86-4)

structed so that it may be exchangeable in memory.c

reflashed after the ECU is placed in the vehicle.

<span id="page-146-3"></span>**10.2.1 Configuration Tool**

do lots of checking offline.

Interface.

tainers.

In general, this chapter defines configuration parameters and their clustering into con-

The [Section](#page-147-0) [10.3](#page-147-0) (the LinIf part) and [Section](#page-185-0) [10.4](#page-185-0) (the LinTp part) specifiy the structure

For details refer to the chapter 10.1 "Introduction to configuration specification" in

The following chapters summarize all configuration parameters. The detailed meanings

**[SWS\_LinIf\_00374]** dFor post-build time support, the LIN Interface configuration structures [LinIf](#page-148-1) and LIN Transport Layer configuration structures [LinTp](#page-188-1) shall be con-

Example: The [LinIf](#page-148-1) is placed in a specific flash sector. This flash sector may be

A configuration tool will create a configuration structure that is understood by the LIN

The philosophy of the ISO 17987 specifications is that a LIN cluster is static. Therefore, many relations and behavior may be checked before the configuration is given to the LIN Interface. To avoid time consuming checking in the LIN Interface it is possible to

147 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

The [Section](#page-205-0) [10.5](#page-205-0) specifies published information of the module LIN Interface.

<span id="page-147-1"></span>**[SWS\_LinIf\_00375]**

abled.c

*Upstream requirements:* [SRS\\_BSW\\_00167](#page-25-18)

<span id="page-147-0"></span>**10.3 LinIf Configuration**

The [Figure](#page-148-2) [10.1](#page-148-2) depicts the LIN Interface configuration.

dThe LIN Interface shall not make any consistency check of the configuration in runtime in production software. It may be done if the development error detection is en-

148 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

LinIfDevErrorDetect: EcucBooleanParamDef

LinIfGlobalConfig: EcucParamConfContainerDef

LinIfVersionInfoApi: EcucBooleanParamDef

LinIfTpSupported: EcucBooleanParamDef

LinIfNcOptionalRequestSupported: EcucBooleanParamDef

LinIfMultipleDriversSupported: EcucBooleanParamDef

LinIfMultipleTrcvDriverSupported: EcucBooleanParamDef

LinIfResponseErrorSignalChangedCallout: EcucFunctionNameDef

LinIfSaveConfigurationCallout: EcucFunctionNameDef

LinIfTrcvDriverSupported: EcucBooleanParamDef

LinIfBusMirroringSupported: EcucBooleanParamDef

defaultValue = false

+container

defaultValue = false

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

defaultValue = false

<span id="page-148-2"></span><span id="page-148-1"></span>**Figure 10.1: LIN Interface configuration**

**Supported Config Variants** VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

149 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

+parameter +parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

<span id="page-148-0"></span>**10.3.1 [LinIf](#page-148-1)**

LinIf: EcucModuleDef

upperMultiplicity = 1 lowerMultiplicity = 0

LinIfGeneral: EcucParamConfContainerDef

+container

LinIfPublicCddHeaderFile: EcucStringParamDef lowerMultiplicity = 0 upperMultiplicity = \* minLength = 1 maxLength = 32

**[ECUC\_LinIf\_00370] Definition of EcucModuleDef LinIf** d

**Description** Configuration of the LinIf (LIN Interface) module.

+parameter

**Module Name** LinIf

**Post-Build Variant Support** true

LinIfFrame: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

LIN\_SM: EcucEnumerationLiteralDef

CDD: EcucEnumerationLiteralDef

LIN\_SM: EcucEnumerationLiteralDef

CDD: EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

+literal

+subContainer

+literal

+literal

+literal

LIN\_SM: EcucEnumerationLiteralDef

CDD: EcucEnumerationLiteralDef

LIN\_SM: EcucEnumerationLiteralDef

CDD: EcucEnumerationLiteralDef

**Included Containers**

<span id="page-149-0"></span>**10.3.2 [LinIfGlobalConfig](#page-150-2)**

LinIfGlobalConfig: EcucParamConfContainerDef

LinIfChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

c

**fig** d

**Container Name Multiplicity Scope / Dependency**

+parameter

+parameter

+parameter

+parameter

+parameter

+subContainer

[LinIfGeneral](#page-150-1) 1 This container contains the general parameters of LIN Interface module. [LinIfGlobalConfig](#page-150-2) 1 This container contains the global configuration parameters of the LinIf.

LinIfScheduleTable: EcucParamConfContainerDef

**Figure 10.2: LIN Interface Global configuration**

**[ECUC\_LinIf\_00020] Definition of EcucParamConfContainerDef LinIfGlobalCon-**

150 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

lowerMultiplicity = 0 upperMultiplicity = \*

LinIfScheduleRequestConfirmationUL: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

LinIfMainFunctionPeriod: EcucFloatParamDef min = 0 max = INF

> LinIfGotoSleepConfirmationUL: EcucEnumerationParamDef

LinIfWakeupConfirmationUL: EcucEnumerationParamDef

LinIfGotoSleepIndicationUL: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-150-2"></span>**Container Name** LinIfGlobalConfig

**Description** This container contains the global configuration parameters of the LinIf.

[LinIfChannel](#page-157-1) 1..\* Describes each LIN channel the LinIf is connected to.

**[ECUC\_LinIf\_00019] Definition of EcucParamConfContainerDef LinIfGeneral** d

151 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

**Description** This container contains the general parameters of LIN Interface module.

[LinIfBusMirroringSupported](#page-151-0) 1 [\[ECUC\\_LinIf\\_00657\]](#page-151-2) [LinIfDevErrorDetect](#page-151-3) 1 [\[ECUC\\_LinIf\\_00010\]](#page-151-4) [LinIfMultipleDriversSupported](#page-151-1) 1 [\[ECUC\\_LinIf\\_00024\]](#page-151-5) [LinIfMultipleTrcvDriverSupported](#page-152-1) 1 [\[ECUC\\_LinIf\\_00025\]](#page-152-2) [LinIfNcOptionalRequestSupported](#page-152-0) 1 [\[ECUC\\_LinIf\\_00026\]](#page-152-3) [LinIfPublicCddHeaderFile](#page-153-0) 0..\* [\[ECUC\\_LinIf\\_00631\]](#page-153-2) [LinIfResponseErrorSignalChangedCallout](#page-153-1) 0..1 [\[ECUC\\_LinIf\\_00656\]](#page-153-3) [LinIfSaveConfigurationCallout](#page-154-2) 0..1 [\[ECUC\\_LinIf\\_00651\]](#page-154-3) [LinIfTpSupported](#page-154-0) 1 [\[ECUC\\_LinIf\\_00045\]](#page-154-4) [LinIfTrcvDriverSupported](#page-154-1) 1 [\[ECUC\\_LinIf\\_00635\]](#page-154-5) [LinIfVersionInfoApi](#page-155-0) 1 [\[ECUC\\_LinIf\\_00053\]](#page-155-1)

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

**Parent Container** [LinIf](#page-148-1)

**Configuration Parameters**

**No Included Parameters**

<span id="page-150-0"></span>**10.3.3 [LinIfGeneral](#page-150-1)**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

<span id="page-150-1"></span>**Container Name** LinIfGeneral **Parent Container** [LinIf](#page-148-1)

**Included Containers**

c

<span id="page-151-2"></span>**[ECUC\_LinIf\_00657] Definition of EcucBooleanParamDef LinIfBusMirroringSup-**

**Pre-compile time** X All Variants

<span id="page-151-0"></span>parameter is to reduce the size of LIN Interface if the Bus Mirroring is not used.

**Description** States if Bus Mirroring is enabled in the LIN Interface or not. The reason for this

**Link time** –

**Post-build time** –

<span id="page-151-4"></span>**[ECUC\_LinIf\_00010] Definition of EcucBooleanParamDef LinIfDevErrorDetect** d

<span id="page-151-3"></span>• true: detection and notification is enabled. • false: detection and notification is disabled.

**Link time** –

**Post-build time** –

<span id="page-151-5"></span>**[ECUC\_LinIf\_00024] Definition of EcucBooleanParamDef LinIfMultipleDrivers**

**Description** States if multiple drivers are supported by the LIN Interface or not. The reason for this

5

152 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

**Value Configuration Class Pre-compile time** X All Variants

<span id="page-151-1"></span>parameter is to reduce the size of LIN Interface if multiple drivers are not used.

**Pre-compile time** X All Variants

**Description** Switches the development error detection and notification on or off.

**ported** d

c

c

**Supported** d

**Parameter Name** LinIfBusMirroringSupported

**Type** EcucBooleanParamDef

**Parent Container** [LinIfGeneral](#page-150-1)

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** LinIfDevErrorDetect **Parent Container** [LinIfGeneral](#page-150-1)

**Type** EcucBooleanParamDef

**Parameter Name** LinIfMultipleDriversSupported

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [LinIfGeneral](#page-150-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

4

<span id="page-152-2"></span>**[ECUC\_LinIf\_00025] Definition of EcucBooleanParamDef LinIfMultipleTrcvDriver**

**Description** States if multiple transceiver drivers are supported by the LIN Interface or not. The

**Link time** –

**Post-build time** –

<span id="page-152-3"></span>**[ECUC\_LinIf\_00026] Definition of EcucBooleanParamDef LinIfNcOptionalRe-**

**Description** States if the node configuration commands Assign NAD and Conditional Change NAD

**Link time** –

**Post-build time** –

153 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

**Pre-compile time** X All Variants

dependency: Only applicable when the channel contains a LinIfMaster container.

**Pre-compile time** X All Variants

drivers are not used.

<span id="page-152-1"></span>reason for this parameter is to reduce the size of LIN Interface if multiple transceiver

**Link time** – **Post-build time** –

**Scope / Dependency** scope: local

**Parent Container** [LinIfGeneral](#page-150-1)

**Scope / Dependency** scope: local

**Parent Container** [LinIfGeneral](#page-150-1)

**Scope / Dependency** scope: local

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**questSupported** d

**Parameter Name** LinIfMultipleTrcvDriverSupported

**Parameter Name** LinIfNcOptionalRequestSupported

<span id="page-152-0"></span>are supported.

**Type** EcucBooleanParamDef

c

c

c

**Supported** d

<span id="page-153-2"></span>**[ECUC\_LinIf\_00631] Definition of EcucStringParamDef LinIfPublicCddHeaderFile**

**Description** Defines header files for callback functions which shall be included in case of CDDs.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-153-1"></span>**Post-build time** –

<span id="page-153-3"></span>**[ECUC\_LinIf\_00656] Definition of EcucFunctionNameDef LinIfResponseError**

**Description** This parameter contains the name of the callout function that is called after a response error signal change. Only applicable for LIN slave nodes.

**Pre-compile time** X All Variants

dependency: Only applicable when at least one channel contains a LinIfSlave

**Link time** –

**Post-build time** –

154 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

<span id="page-153-0"></span>Range of characters is 1.. 32.

**Parameter Name** LinIfPublicCddHeaderFile

**Type** EcucStringParamDef

**Parent Container** [LinIfGeneral](#page-150-1)

**Scope / Dependency** scope: ECU

**Parent Container** [LinIfGeneral](#page-150-1)

**Scope / Dependency** scope: local

**Type** EcucFunctionNameDef

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Value** false

**Value Configuration Class**

**Parameter Name** LinIfResponseErrorSignalChangedCallout

container.

**Multiplicity** 0..\*

**Default value** – **Length** 1-32 **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**SignalChangedCallout** d

**Value Configuration Class**

d

c

c

<span id="page-154-3"></span>**[ECUC\_LinIf\_00651] Definition of EcucFunctionNameDef LinIfSaveConfiguration**

**Description** This parameter contains the name of the callout function that is called when a save

**Link time** –

**Post-build time** –

<span id="page-154-4"></span>**[ECUC\_LinIf\_00045] Definition of EcucBooleanParamDef LinIfTpSupported** d

**Description** States if the TP is included in the LIN Interface or not. The reason for this parameter is to reduce the size of LIN Interface if the TP is not used.

**Link time** –

**Post-build time** –

<span id="page-154-5"></span>**[ECUC\_LinIf\_00635] Definition of EcucBooleanParamDef LinIfTrcvDriverSup-**

**Description** States if transceiver driver support is included in the LIN Interface or not. The reason

<span id="page-154-1"></span>5

155 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

for this parameter is to reduce the size of LIN Interface if transceiver drivers are not

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-154-2"></span>configuration node configuration command is processed by this slave node. The service is only supported when this parameter is configured. Only applicable for LIN

dependency: Only applicable when at least one channel contains a LinIfSlave

**Callout** d

**Parameter Name** LinIfSaveConfigurationCallout

**Type** EcucFunctionNameDef

slave nodes.

<span id="page-154-0"></span>container.

**Parent Container** [LinIfGeneral](#page-150-1)

**Scope / Dependency** scope: local

**Parameter Name** LinIfTpSupported **Parent Container** [LinIfGeneral](#page-150-1)

**Type** EcucBooleanParamDef

**Parameter Name** LinIfTrcvDriverSupported

used.

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [LinIfGeneral](#page-150-1)

**Multiplicity** 1

**Value Configuration Class**

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Value** false

**Value Configuration Class**

c

c

**ported** d

4

**Link time** –

<span id="page-155-0"></span>**Post-build time** –

<span id="page-155-1"></span>**[ECUC\_LinIf\_00053] Definition of EcucBooleanParamDef LinIfVersionInfoApi** d

**Description** Switches the LinIf\_GetVersionInfo function ON or OFF.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

156 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

**Type** EcucBooleanParamDef

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

**Parameter Name** LinIfVersionInfoApi **Parent Container** [LinIfGeneral](#page-150-1)

**Type** EcucBooleanParamDef

**Value Configuration Class**

c

c

LinChannel: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1 (from Lin)

+parameter

LinIfTrcvIdRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1 requiresSymbolicNameValue = true

> min = 0 max = 255 withAuto = true symbolicNameValue = true (from ComM)

+destination

+parameter

ComMChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 256 (from ComM)

ComMChannelId: EcucIntegerParamDef

LinTrcvChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \* (from LinTrcv)

+destination

<span id="page-156-0"></span>**10.3.4 [LinIfChannel](#page-157-1)**

LinIfChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

> LinIfScheduleTable: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

LinTrcvChannelId: EcucIntegerParamDef

min = 0 max = 255 withAuto = true symbolicNameValue = true (from LinTrcv)

+reference

+subContainer

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

LinIfTransceiverDrvConfig: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

> LinIfMaxFrameCnt: EcucIntegerParamDef

LinIfComMNetworkHandleRef: EcucReferenceDef requiresSymbolicNameValue = true

LinIfScheduleChangeNextTimeBase: EcucBooleanParamDef lowerMultiplicity = 0 upperMultiplicity = 1

> lowerMultiplicity = 0 upperMultiplicity = 1

+reference

+parameter

+parameter

+subContainer

+parameter

+reference

+subContainer

LinIfNodeType: EcucChoiceContainerDef

LinIfBusIdleTimeoutPeriod: EcucFloatParamDef min = 0.1 defaultValue = 4 max = INF

LinIfCddRef: EcucForeignReferenceDef

+reference

+destination

+parameter

destinationType = ECUC-MODULE-CONFIGURATION-VALUES

ARElement

Ecu Configuration Description Template

ECUCDescriptionTemplate:: EcucModuleConfigurationValues

**Figure 10.3: LIN Interface Channel configuration**

**[ECUC\_LinIf\_00364] Definition of EcucParamConfContainerDef LinIfChannel** d

157 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

LinIfChannelRef: EcucReferenceDef requiresSymbolicNameValue = true AUTOSAR CP R24-11

LinChannelId: EcucIntegerParamDef

LinIfMaster: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

LinIfSlave: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

LinIfJitter: EcucFloatParamDef min = 0.0 max = 0.255

+parameter

+choice

+choice

min = 0 max = 65535 withAuto = true symbolicNameValue = true (from Lin)

VARIANT-LINK-TIME, VARIANT-POST-BUILD

several schedule tables. Each schedule table can only be connected to one channel. Mandatory for LIN Master nodes. The SHORT-NAME of the LinIfScheduleTable container represents the symbolic name of the schedule table.

underlying LIN Transceiver Driver.

**Container Name** LinIfChannel **Parent Container** [LinIfGlobalConfig](#page-150-2)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

d

**Description** Describes each LIN channel the LinIf is connected to.

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** LinIfBusIdleTimeoutPeriod

**Parent Container** [LinIfChannel](#page-157-1)

**Type** EcucFloatParamDef

**Multiplicity** 1

[LinIfBusIdleTimeoutPeriod](#page-157-0) 1 [\[ECUC\\_LinIf\\_00655\]](#page-157-2) [LinIfGotoSleepConfirmationUL](#page-158-0) 1 [\[ECUC\\_LinIf\\_00601\]](#page-158-2) [LinIfGotoSleepIndicationUL](#page-158-1) 0..1 [\[ECUC\\_LinIf\\_00652\]](#page-158-3) [LinIfMainFunctionPeriod](#page-159-0) 1 [\[ECUC\\_LinIf\\_00639\]](#page-159-1) [LinIfMaxFrameCnt](#page-159-2) 0..1 [\[ECUC\\_LinIf\\_00636\]](#page-159-3) [LinIfScheduleChangeNextTimeBase](#page-160-0) 0..1 [\[ECUC\\_LinIf\\_00640\]](#page-160-2) [LinIfScheduleRequestConfirmationUL](#page-160-1) 0..1 [\[ECUC\\_LinIf\\_00600\]](#page-160-3) [LinIfWakeupConfirmationUL](#page-161-0) 1 [\[ECUC\\_LinIf\\_00602\]](#page-161-1) [LinIfCddRef](#page-161-2) 0..1 [\[ECUC\\_LinIf\\_00637\]](#page-161-3) [LinIfChannelRef](#page-161-4) 1 [\[ECUC\\_LinIf\\_00003\]](#page-161-5) [LinIfComMNetworkHandleRef](#page-162-1) 1 [\[ECUC\\_LinIf\\_00626\]](#page-162-3)

[LinIfFrame](#page-165-0) 0..\* Generic container for all types of LIN frames.

[LinIfNodeType](#page-162-2) 1 This container defines the LIN node type of this channel. [LinIfScheduleTable](#page-174-1) 0..\* Describes a schedule table. Each LinIfChannel may have

[LinIfTransceiverDrvConfig](#page-184-2) 0..1 This container contains the configuration parameters of each

<span id="page-157-2"></span>**[ECUC\_LinIf\_00655] Definition of EcucFloatParamDef LinIfBusIdleTimeoutPeriod**

**Description** Bus idle timeout in seconds. According to the LIN protocol specification, the bus idle timeout period shall be in range [4, 10] seconds.

<span id="page-157-0"></span>5

158 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

**Link time** –

**Post-build time** –

<span id="page-157-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE,

4

<span id="page-158-2"></span>**[ECUC\_LinIf\_00601] Definition of EcucEnumerationParamDef LinIfGotoSleep**

**Description** This parameter defines the upper layer (UL) module to which the confirmation of the

LIN\_SM LIN State Manager

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

<span id="page-158-1"></span>goto-sleep command shall be sent. Only used for LIN Slave nodes, ignored for master

VARIANT-POST-BUILD

VARIANT-POST-BUILD

<span id="page-158-0"></span>goto-sleep command shall be sent.

**Post-build time** –

<span id="page-158-3"></span>**[ECUC\_LinIf\_00652] Definition of EcucEnumerationParamDef LinIfGotoSleepIn-**

**Description** This parameter defines the upper layer (UL) module to which the indication of the

**Post-build time** –

5

159 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

LIN\_SM LIN State Manager

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Range** CDD Complex Driver

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Range** [0.1 .. INF]

**Scope / Dependency** scope: local

**Parent Container** [LinIfChannel](#page-157-1)

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Parent Container** [LinIfChannel](#page-157-1)

**Multiplicity** 0..1

**Post-Build Variant Value** true

**Value Configuration Class**

**Value Configuration Class**

**Parameter Name** LinIfGotoSleepConfirmationUL

**Type** EcucEnumerationParamDef

**Parameter Name** LinIfGotoSleepIndicationUL

**Type** EcucEnumerationParamDef

nodes.

**Range** CDD Complex Driver

**Default value** 4 **Post-Build Variant Value** true

**Value Configuration Class**

**ConfirmationUL** d

c

c

**dicationUL** d

<span id="page-159-0"></span>4

<span id="page-159-1"></span>**[ECUC\_LinIf\_00639] Definition of EcucFloatParamDef LinIfMainFunctionPeriod** d

**Description** Defines the interval of calls to main functions per channel in seconds.

**Post-build time** –

<span id="page-159-3"></span>**[ECUC\_LinIf\_00636] Definition of EcucIntegerParamDef LinIfMaxFrameCnt** d

**Description** Maximum number of Frames. This parameter is needed only in case of post-build

**Post-build time** –

**Post-build time** –

160 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

<span id="page-159-2"></span>loadable implementation using static memory allocation.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

dependency: Only applicable when the channel contains a LinIfSlave container.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

VARIANT-POST-BUILD

VARIANT-POST-BUILD

VARIANT-POST-BUILD

**Scope / Dependency** scope: ECU

**Parameter Name** LinIfMainFunctionPeriod

**Type** EcucFloatParamDef

**Parent Container** [LinIfChannel](#page-157-1)

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** LinIfMaxFrameCnt **Parent Container** [LinIfChannel](#page-157-1)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

c

c

c

<span id="page-160-2"></span>**[ECUC\_LinIf\_00640] Definition of EcucBooleanParamDef LinIfScheduleChange**

**Description** Enables/disables the switch to a new schedule table at the start of the next time base

<span id="page-160-3"></span>**[ECUC\_LinIf\_00600] Definition of EcucEnumerationParamDef LinIfScheduleRe-**

**Description** This parameter defines the upper layer (UL) module to which the confirmation of the

**Post-build time** –

161 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

LIN\_SM LIN State Manager

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

dependency: Only applicable when the channel contains a LinIfMaster container.

applicable for LIN Master nodes.

<span id="page-160-0"></span>after status check. True: LinIf selects a new schedule table in next main function. Only

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

dependency: Only applicable when the channel contains a LinIfMaster container.

<span id="page-160-1"></span>successfully performed schedule table change shall be sent. Only applicable to LIN

VARIANT-POST-BUILD

**NextTimeBase** d

**Parameter Name** LinIfScheduleChangeNextTimeBase

**Parameter Name** LinIfScheduleRequestConfirmationUL

**Type** EcucEnumerationParamDef

master nodes.

**Range** CDD Complex Driver

**Parent Container** [LinIfChannel](#page-157-1)

**Scope / Dependency** scope: local

**Parent Container** [LinIfChannel](#page-157-1)

**Multiplicity** 0..1

**Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**Type** EcucBooleanParamDef

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** true

**Value Configuration Class**

**questConfirmationUL** d

c

c

VARIANT-POST-BUILD

<span id="page-161-1"></span>**[ECUC\_LinIf\_00602] Definition of EcucEnumerationParamDef LinIfWakeupCon-**

**Description** This parameter defines the upper layer (UL) module to which the confirmation of the

**Post-build time** –

<span id="page-161-3"></span>**[ECUC\_LinIf\_00637] Definition of EcucForeignReferenceDef LinIfCddRef** d

**Type** Foreign reference to ECUC-MODULE-CONFIGURATION-VALUES

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-161-5"></span>**[ECUC\_LinIf\_00003] Definition of EcucReferenceDef LinIfChannelRef** d

<span id="page-161-4"></span>5

162 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

**Description** Reference to the channel definition in the LIN driver.

**Type** Symbolic name reference to LinChannel

**Description** Reference to the CDD module description. This parameter is only required when LinIf

LIN\_SM LIN State Manager

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

<span id="page-161-2"></span>WakeupConfirmationUL, LinIfScheduleRequestConfirmationUL, LinIfGotoSleep

ConfirmationUL and/or LinIfGotoSleepIndicationUL is set to CDD.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-161-0"></span>wake-up shall be sent.

**Range** CDD Complex Driver

**firmationUL** d

**Parameter Name** LinIfWakeupConfirmationUL

**Type** EcucEnumerationParamDef

**Parent Container** [LinIfChannel](#page-157-1)

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Parameter Name** LinIfCddRef **Parent Container** [LinIfChannel](#page-157-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** LinIfChannelRef **Parent Container** [LinIfChannel](#page-157-1)

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Value Configuration Class**

c

c

VARIANT-POST-BUILD

VARIANT-POST-BUILD

<span id="page-162-2"></span>This could be compared to the Node parameter in a LDF file.

4

<span id="page-162-3"></span>**[ECUC\_LinIf\_00626] Definition of EcucReferenceDef LinIfComMNetworkHandle**

**Description** Unique handle to identify one LIN network. Reference to one of the network handles

**Post-build time** –

**[ECUC\_LinIf\_00654] Definition of EcucChoiceContainerDef LinIfNodeType** d

[LinIfMaster](#page-178-0) 0..1 Each Master can only be connected to one physical channel.

[LinIfSlave](#page-179-0) 0..1 Describes all parameters which are only relevant for a LIN Slave node.

163 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

**Description** This container defines the LIN node type of this channel.

**Container Name Multiplicity Scope / Dependency**

<span id="page-162-1"></span>configured for the ComM.

**Post-build time** –

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [LinIfChannel](#page-157-1)

**Multiplicity** 1

**Value Configuration Class**

<span id="page-162-0"></span>**10.3.5 [LinIfNodeType](#page-162-2)**

**No Included Parameters**

**Container Choices**

c

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Choice Container Name** LinIfNodeType **Parent Container** [LinIfChannel](#page-157-1)

**Parameter Name** LinIfComMNetworkHandleRef

**Type** Symbolic name reference to ComMChannel

**Value Configuration Class**

c

c

**Ref** d

CLASSIC: EcucEnumerationLiteralDef

ENHANCED: EcucEnumerationLiteralDef

> min = 0 max = 255

+reference

+parameter

+literal

+literal

LinIfFramePriority: EcucIntegerParamDef

LinIfSubstitutionFrameRef: EcucReferenceDef

min = 0 max = 255

min = 0 max = 7

+parameter

+parameter

LinIfFixedFrameSduByteVal: EcucIntegerParamDef

LinIfFixedFrameSduBytePos: EcucIntegerParamDef

<span id="page-163-0"></span>**10.3.6 [LinIfFrame](#page-165-0)**

LinIfChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

LinIfFrame: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

LinIfFixedFrameSdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

LinIfChecksumType: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

> LinIfSubstitutionFrames: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

+parameter

+parameter

+parameter

+parameter

+subContainer

+subContainer

+destination

LinIfFixedFrameSduByte: EcucParamConfContainerDef lowerMultiplicity = 8 upperMultiplicity = 8

**Figure 10.4: LIN Interface Frame configuration – (1) Overview**

164 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

LinIfPduDirection: EcucChoiceContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

LinIfFrameType: EcucEnumerationParamDef

LinIfFrameId: EcucIntegerParamDef min = 0 max = 63 lowerMultiplicity = 0 upperMultiplicity = 1

LinIfFrameIndex: EcucIntegerParamDef min = 0 max = 63 lowerMultiplicity = 0 upperMultiplicity = 1

MRF: EcucEnumerationLiteralDef

EVENT\_TRIGGERED: EcucEnumerationLiteralDef

ASSIGN: EcucEnumerationLiteralDef

ASSIGN\_NAD: EcucEnumerationLiteralDef

CONDITIONAL: EcucEnumerationLiteralDef

> Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

+destination

ASSIGN\_FRAME\_ID\_RANGE: EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

+literal

+literal

UNCONDITIONAL: EcucEnumerationLiteralDef

SRF: EcucEnumerationLiteralDef

SPORADIC: EcucEnumerationLiteralDef

UNASSIGN: EcucEnumerationLiteralDef

FREE: EcucEnumerationLiteralDef

+literal

+literal

LinIfSlaveToSlavePdu: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

LinIfInternalPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+reference

+reference

+parameter

+literal

+literal

+literal

+literal

SAVE\_CONFIGURATION: EcucEnumerationLiteralDef

LinIfTxPduRef: EcucReferenceDef

LinIfRxPduRef: EcucReferenceDef

LinIfTxPduId: EcucIntegerParamDef

min = 0 max = 65535 withAuto = true symbolicNameValue = true

**Figure 10.6: LIN Interface Frame configuration – (3) LinIfPduDirection**

165 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

**Figure 10.5: LIN Interface Frame configuration – (2) LinIfFrameType**

LinIfFrame: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

LinIfFrameType: EcucEnumerationParamDef

LinIfPduDirection: EcucChoiceContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

LinIfFrame: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

LinIfRxPdu: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

+choice

+choice

LinIfTxPdu: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

+choice

+choice

+parameter

**[ECUC\_LinIf\_00367] Definition of EcucParamConfContainerDef LinIfFrame** d

<span id="page-165-0"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

container represents an eight byte array. The Byte order shall be

(master node) or list of unconditional frames that can be sent in

MSB first. Only applicable to LIN master nodes.

an event-triggered frame slot (slave node).

<span id="page-165-1"></span>This parameter is optional because in case of sporadic frames it should not be set.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Container Name** LinIfFrame **Parent Container** [LinIfChannel](#page-157-1)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

c

**Type** d

**Description** Generic container for all types of LIN frames.

**Container Name Multiplicity Scope / Dependency**

[LinIfPduDirection](#page-169-2) 0..1 Direction of the frame

**Description** Type of checksum that the frame is using.

**Range** CLASSIC Classic

**Parameter Name** LinIfChecksumType

**Type** EcucEnumerationParamDef

**Parent Container** [LinIfFrame](#page-165-0)

**Multiplicity** 0..1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**Parameter Name Multiplicity ECUC ID**

[LinIfChecksumType](#page-165-1) 0..1 [\[ECUC\\_LinIf\\_00005\]](#page-165-2) [LinIfFrameId](#page-166-0) 0..1 [\[ECUC\\_LinIf\\_00638\]](#page-166-2) [LinIfFrameIndex](#page-166-1) 0..1 [\[ECUC\\_LinIf\\_00653\]](#page-166-3) [LinIfFrameType](#page-167-1) 1 [\[ECUC\\_LinIf\\_00017\]](#page-167-2)

[LinIfFixedFrameSdu](#page-167-3) 0..1 In case this is a fixed frame this is the SDU (response). This

[LinIfSubstitutionFrames](#page-170-1) 0..\* List of sporadic frames that can be sent in a sporadic frame slot

<span id="page-165-2"></span>**[ECUC\_LinIf\_00005] Definition of EcucEnumerationParamDef LinIfChecksum**

ENHANCED Enhanced

166 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

<span id="page-166-2"></span>**[ECUC\_LinIf\_00638] Definition of EcucIntegerParamDef LinIfFrameId** d

**Description** ID of the LIN frame. The Protected ID including parity is calculated by the generation

<span id="page-166-3"></span>**[ECUC\_LinIf\_00653] Definition of EcucIntegerParamDef LinIfFrameIndex** d

**Description** PID index of the frame. This index is used in the AssignFrameIdentifierRange node

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-166-1"></span>configuration service to identify the frame(s) to which a new PID shall be assigned. It corresponds to the order of the frames in the configurable frames list in the node attributes section of the LDF / NCF of the slave node. Only relevant for LIN slave nodes.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

167 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

dependency: Only applicable when the channel contains a LinIfSlave container.

**Parameter Name** LinIfFrameId **Parent Container** [LinIfFrame](#page-165-0)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Range** 0 .. 63 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** LinIfFrameIndex **Parent Container** [LinIfFrame](#page-165-0)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Range** 0 .. 63 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

<span id="page-166-0"></span>tool.

<span id="page-167-2"></span>**[ECUC\_LinIf\_00017] Definition of EcucEnumerationParamDef LinIfFrameType** d

**Description** This parameter defines the type of frame (e.g. sporadic frame). For master nodes, all

ASSIGN AssignFrameId ASSIGN\_FRAME\_ID\_RANGE AssignFrameIdRange

CONDITIONAL Conditional Change NAD EVENT\_TRIGGERED Event triggered frame

MRF Master Request Frame SAVE\_CONFIGURATION SaveConfiguration SPORADIC Sporadic slot

SRF Slave Response Frame UNASSIGN UnassignFrameId

UNCONDITIONAL Unconditional Frame

**[ECUC\_LinIf\_00012] Definition of EcucParamConfContainerDef LinIfFixedFrame**

**Description** In case this is a fixed frame this is the SDU (response). This container represents an

[LinIfFixedFrameSduByte](#page-168-1) 8 This container represents a byte within the 8 byte array.

168 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-167-3"></span>eight byte array. The Byte order shall be MSB first. Only applicable to LIN master

ASSIGN\_NAD AssignNAD

FREE FreeFormat

<span id="page-167-1"></span>frame types are permitted. A sporadic slot may be used by a set of unconditional frames in the role of substitution frames. For slave nodes, only following types are permitted: Uncondtional, MRF, SRF, Event-triggered. An event-triggered slot may be

used by a set of unconditional frames in the role of substitution frames.

**Parameter Name** LinIfFrameType **Parent Container** [LinIfFrame](#page-165-0)

**Type** EcucEnumerationParamDef

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

<span id="page-167-0"></span>**10.3.7 [LinIfFixedFrameSdu](#page-167-3)**

**Container Name** LinIfFixedFrameSdu

nodes.

**Container Name Multiplicity Scope / Dependency**

**Parent Container** [LinIfFrame](#page-165-0)

**Configuration Parameters**

**No Included Parameters**

**Included Containers**

**Value Configuration Class**

**Range**

c

**Sdu** d

c

**SduByte** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 7 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

c

c

**BytePos** d

<span id="page-168-0"></span>**10.3.8 [LinIfFixedFrameSduByte](#page-168-1)**

<span id="page-168-1"></span>**Container Name** LinIfFixedFrameSduByte **Parent Container** [LinIfFixedFrameSdu](#page-167-3)

**Parameter Name** LinIfFixedFrameSduBytePos **Parent Container** [LinIfFixedFrameSduByte](#page-168-1)

**Type** EcucIntegerParamDef

**Description** This container represents a byte within the 8 byte array.

**Parameter Name Multiplicity ECUC ID**

**Description** Index of the Byte in the SDU (response) 8 byte array.

[LinIfFixedFrameSduBytePos](#page-168-2) 1 [\[ECUC\\_LinIf\\_00014\]](#page-168-3) [LinIfFixedFrameSduByteVal](#page-169-3) 1 [\[ECUC\\_LinIf\\_00015\]](#page-169-4)

**[ECUC\_LinIf\_00013] Definition of EcucParamConfContainerDef LinIfFixedFrame**

<span id="page-168-3"></span>**[ECUC\_LinIf\_00014] Definition of EcucIntegerParamDef LinIfFixedFrameSdu**

169 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

<span id="page-168-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-169-4"></span>**[ECUC\_LinIf\_00015] Definition of EcucIntegerParamDef LinIfFixedFrameSdu**

**[ECUC\_LinIf\_00027] Definition of EcucChoiceContainerDef LinIfPduDirection** d

[LinIfInternalPdu](#page-184-3) 0..1 Represents a Diagnostic or Configuration frame : no Message ID

[LinIfSlaveToSlavePdu](#page-183-3) 0..1 Represents a slave-to-slave PDU/frame. Master does only send

**[ECUC\_LinIf\_00042] Definition of EcucParamConfContainerDef LinIfSubstitution**

170 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

master nodes.

<span id="page-169-2"></span>(no PduId). Only applicable to LIN master nodes.

the header but doesn't receive the response. Only relevant for

<span id="page-169-3"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**ByteVal** d

c

**Parameter Name** LinIfFixedFrameSduByteVal **Parent Container** [LinIfFixedFrameSduByte](#page-168-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**No Included Parameters**

**Container Choices**

c

**Frames** d

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

<span id="page-169-0"></span>**10.3.9 [LinIfPduDirection](#page-169-2)**

**Choice Container Name** LinIfPduDirection **Parent Container** [LinIfFrame](#page-165-0)

**Description** Direction of the frame

<span id="page-169-1"></span>**10.3.10 [LinIfSubstitutionFrames](#page-170-1)**

**Container Name Multiplicity Scope / Dependency**

[LinIfRxPdu](#page-171-2) 0..1 represents a received PDU/frame

[LinIfTxPdu](#page-171-3) 0..1 represents a transmitted PDU/frame

**Description** Byte value in the SDU (response) 8-byte array.

**Container Name** LinIfSubstitutionFrames

**Description** List of sporadic frames that can be sent in a sporadic frame slot (master node) or list of

**Parameter Name Multiplicity ECUC ID**

[LinIfFramePriority](#page-170-0) 1 [\[ECUC\\_LinIf\\_00513\]](#page-170-2) [LinIfSubstitutionFrameRef](#page-170-3) 1 [\[ECUC\\_LinIf\\_00041\]](#page-170-4)

<span id="page-170-2"></span>**[ECUC\_LinIf\_00513] Definition of EcucIntegerParamDef LinIfFramePriority** d

**Description** Priority of sporadic frame in a master node or of event-triggered frame in slave node.

<span id="page-170-4"></span>**[ECUC\_LinIf\_00041] Definition of EcucReferenceDef LinIfSubstitutionFrameRef**

**Description** Reference to an unconditional Frame that is used as sporadic frame in a master node or event-triggered frame in a slave node.

171 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

<span id="page-170-0"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-170-3"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-170-1"></span>unconditional frames that can be sent in an event-triggered frame slot (slave node).

**Parent Container** [LinIfFrame](#page-165-0)

**Parameter Name** LinIfFramePriority **Parent Container** [LinIfSubstitutionFrames](#page-170-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**Parameter Name** LinIfSubstitutionFrameRef **Parent Container** [LinIfSubstitutionFrames](#page-170-1)

**Type** Reference to [LinIfFrame](#page-165-0)

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

d

c

<span id="page-171-0"></span>**10.3.11 [LinIfRxPdu](#page-171-2)**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

<span id="page-171-2"></span>**Container Name** LinIfRxPdu **Parent Container** [LinIfPduDirection](#page-169-2)

**Parameter Name** LinIfRxPduRef **Parent Container** [LinIfRxPdu](#page-171-2)

**Type** Reference to Pdu

**Scope / Dependency** scope: ECU

**Container Name** LinIfTxPdu **Parent Container** [LinIfPduDirection](#page-169-2)

**Description** represents a transmitted PDU/frame

**Parameter Name Multiplicity ECUC ID**

[LinIfTxPduId](#page-172-0) 1 [\[ECUC\\_LinIf\\_00050\]](#page-172-1) [LinIfTxPduRef](#page-172-2) 1 [\[ECUC\\_LinIf\\_00051\]](#page-172-3)

172 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

<span id="page-171-1"></span>**10.3.12 [LinIfTxPdu](#page-171-3)**

**Configuration Parameters**

**Included Parameters**

**Description** represents a received PDU/frame

**Parameter Name Multiplicity ECUC ID**

**Description** Reference to the PDU that is received in this frame.

[LinIfRxPduRef](#page-171-4) 1 [\[ECUC\\_LinIf\\_00036\]](#page-171-5)

<span id="page-171-5"></span>**[ECUC\_LinIf\_00036] Definition of EcucReferenceDef LinIfRxPduRef** d

<span id="page-171-7"></span>**[ECUC\_LinIf\_00049] Definition of EcucParamConfContainerDef LinIfTxPdu** d

<span id="page-171-4"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-171-3"></span>**Post-build time** X VARIANT-POST-BUILD

<span id="page-171-6"></span>**[ECUC\_LinIf\_00035] Definition of EcucParamConfContainerDef LinIfRxPdu** d

**No Included Containers**

**Parameter Name** LinIfTxPduId **Parent Container** [LinIfTxPdu](#page-171-3)

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Parameter Name** LinIfTxPduRef **Parent Container** [LinIfTxPdu](#page-171-3)

**Type** Reference to Pdu

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Description** Identifier of the Pdu for the upper layer.

<span id="page-172-1"></span>**[ECUC\_LinIf\_00050] Definition of EcucIntegerParamDef LinIfTxPduId** d

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

<span id="page-172-3"></span>**[ECUC\_LinIf\_00051] Definition of EcucReferenceDef LinIfTxPduRef** d

<span id="page-172-2"></span>withAuto = true

**Description** Reference to the PDU that is transmitted in this frame.

<span id="page-172-0"></span>**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

173 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

c

c

c

RUN\_CONTINUOUS: EcucEnumerationLiteralDef

RUN\_ONCE: EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

START\_FROM\_BEGINNING: EcucEnumerationLiteralDef

CONTINUE\_AT\_IT\_POINT: EcucEnumerationLiteralDef

LinIfFrame: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

<span id="page-173-0"></span>**10.3.13 [LinIfScheduleTable](#page-174-1)**

LinIfScheduleTable: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

LinIfEntry: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

**Table** d

LinIfDelay: EcucFloatParamDef min = 0.0 max = 0.255

LinIfEntryIndex: EcucIntegerParamDef min = 0 max = 255

LinIfFrameRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

**Figure 10.7: LIN Interface Schedule Table configuration**

<span id="page-173-2"></span><span id="page-173-1"></span>**[ECUC\_LinIf\_00365] Definition of EcucParamConfContainerDef LinIfSchedule**

174 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

LinIfRunMode: EcucEnumerationParamDef

LinIfResumePosition: EcucEnumerationParamDef

LinIfCollisionResolvingRef: EcucReferenceDef lowerMultiplicity = 0

LinIfScheduleTableIndex: EcucIntegerParamDef

min = 0 max = 255 withAuto = true symbolicNameValue = true

+parameter

+destination

+reference

+parameter

+parameter

+reference

+parameter

+parameter

**Container Name** LinIfScheduleTable **Parent Container** [LinIfChannel](#page-157-1)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

c

**tion** d

**Description** Describes a schedule table. Each LinIfChannel may have several schedule tables.

name of the schedule table.

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** LinIfResumePosition **Parent Container** [LinIfScheduleTable](#page-174-1)

**Type** EcucEnumerationParamDef

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

[LinIfResumePosition](#page-174-0) 1 [\[ECUC\\_LinIf\\_00033\]](#page-174-2) [LinIfRunMode](#page-175-1) 1 [\[ECUC\\_LinIf\\_00034\]](#page-175-2) [LinIfScheduleTableIndex](#page-175-3) 1 [\[ECUC\\_LinIf\\_00037\]](#page-175-4)

[LinIfEntry](#page-175-5) 0..\* Describes an entry in the schedule table (also known as Frame Slot).

<span id="page-174-2"></span>**[ECUC\_LinIf\_00033] Definition of EcucEnumerationParamDef LinIfResumePosi-**

**Description** Defines where a RUN\_CONTINUOUS schedule table shall proceed in case it has been

**Range** CONTINUE\_AT\_IT\_POINT Continue schedule table where it was interrupted.

175 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

START\_FROM\_BEGINNING Start schedule table from the beginning.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-174-0"></span>interrupted by a RUN\_ONCE table.

<span id="page-174-1"></span>Each schedule table can only be connected to one channel. Mandatory for LIN Master nodes. The SHORT-NAME of the LinIfScheduleTable container represents the symbolic

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-175-2"></span>**[ECUC\_LinIf\_00034] Definition of EcucEnumerationParamDef LinIfRunMode** d

<span id="page-175-1"></span>RUN\_ONCE –

<span id="page-175-4"></span>**[ECUC\_LinIf\_00037] Definition of EcucIntegerParamDef LinIfScheduleTableIndex**

**Description** This is the unique index used by upper layers to identify a schedule. Note that the

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**[ECUC\_LinIf\_00366] Definition of EcucParamConfContainerDef LinIfEntry** d

<span id="page-175-5"></span>5

176 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

**Description** Describes an entry in the schedule table (also known as Frame Slot).

withAuto = true

<span id="page-175-3"></span>NULL\_SCHEDULE for each channel must have index 0.

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Description** The schedule table can be executed in two different modes.

**Parameter Name** LinIfRunMode **Parent Container** [LinIfScheduleTable](#page-174-1)

**Type** EcucEnumerationParamDef

**Range** RUN\_CONTINUOUS –

**Multiplicity** 1

**Post-Build Variant Value** true

**Multiplicity** 1

**Value Configuration Class**

<span id="page-175-0"></span>**10.3.14 [LinIfEntry](#page-175-5)**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Container Name** LinIfEntry

**Parent Container** [LinIfScheduleTable](#page-174-1)

**Scope / Dependency** scope: local

**Parameter Name** LinIfScheduleTableIndex **Parent Container** [LinIfScheduleTable](#page-174-1)

**Value Configuration Class**

c

d

c

4

**Parameter Name Multiplicity ECUC ID**

[LinIfDelay](#page-176-0) 1 [\[ECUC\\_LinIf\\_00009\]](#page-176-1) [LinIfEntryIndex](#page-176-2) 1 [\[ECUC\\_LinIf\\_00011\]](#page-176-3) [LinIfCollisionResolvingRef](#page-177-2) 0..1 [\[ECUC\\_LinIf\\_00007\]](#page-177-3) [LinIfFrameRef](#page-177-0) 1 [\[ECUC\\_LinIf\\_00016\]](#page-177-4)

<span id="page-176-1"></span>**[ECUC\_LinIf\_00009] Definition of EcucFloatParamDef LinIfDelay** d

<span id="page-176-3"></span>**[ECUC\_LinIf\_00011] Definition of EcucIntegerParamDef LinIfEntryIndex** d

**Description** Position of the Frame Entry in the Schedule Table. The first entry index in the schedule

5

177 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

**Description** Delay to next entry in schedule table in seconds.

<span id="page-176-2"></span>table is 0.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-176-0"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Parameter Name** LinIfDelay **Parent Container** [LinIfEntry](#page-175-5)

**Range** [0 .. 0.255]

**Scope / Dependency** scope: local

**Parameter Name** LinIfEntryIndex **Parent Container** [LinIfEntry](#page-175-5)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Type** EcucFloatParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

c

c

4

<span id="page-177-3"></span>**[ECUC\_LinIf\_00007] Definition of EcucReferenceDef LinIfCollisionResolvingRef**

**Description** Reference to the schedule table, which resolves the collision. This parameter is only

<span id="page-177-4"></span>**[ECUC\_LinIf\_00016] Definition of EcucReferenceDef LinIfFrameRef** d

**Description** Reference to the frames that belong to this schedule table entry.

<span id="page-177-2"></span>used if the referenced frames are event triggered frames.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-177-0"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**[ECUC\_LinIf\_00512] Definition of EcucParamConfContainerDef LinIfMaster** d

178 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

**Value Configuration Class**

c

d

c

c

**Scope / Dependency** scope: local

**Parent Container** [LinIfEntry](#page-175-5)

**Multiplicity** 0..1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** LinIfFrameRef **Parent Container** [LinIfEntry](#page-175-5)

**Type** Reference to [LinIfFrame](#page-165-0)

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

<span id="page-177-1"></span>**10.3.15 [LinIfMaster](#page-178-0)**

**Value Configuration Class**

**Parameter Name** LinIfCollisionResolvingRef

**Type** Reference to [LinIfScheduleTable](#page-174-1)

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Container Name** LinIfMaster **Parent Container** [LinIfNodeType](#page-162-2)

**Parameter Name** LinIfJitter **Parent Container** [LinIfMaster](#page-178-0)

**Range** [0 .. 0.255]

**Scope / Dependency** scope: local

**Type** EcucFloatParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

**Description** Each Master can only be connected to one physical channel. This could be compared

**Description** The jitter specifies the differences between the maximum and minimum delay from time base tick to the header sending start point in seconds.

<span id="page-178-1"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

179 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

<span id="page-178-0"></span>to the Node parameter in a LDF file.

[LinIfJitter](#page-178-1) 1 [\[ECUC\\_LinIf\\_00629\]](#page-178-2)

<span id="page-178-2"></span>**[ECUC\_LinIf\_00629] Definition of EcucFloatParamDef LinIfJitter** d

**Parameter Name Multiplicity ECUC ID**

max = 32767 LinIfFunctionId:

+parameter

+parameter

max = 65535 LinIfVariantId:

max = 255 LinIfInitialNAD:

max = 125 LinIfNasTimeout:

+parameter

+literal

+literal

LinIfSupplierId: EcucIntegerParamDef min = 0

EcucIntegerParamDef min = 0

+parameter

+parameter

+parameter

LinIfConfiguredNAD: EcucIntegerParamDef min = 1

LIN13: EcucEnumerationLiteralDef

LIN21: EcucEnumerationLiteralDef

+literal

+literal

+literal

<span id="page-179-0"></span>**Figure 10.8: LIN Interface Slave configuration**

**[ECUC\_LinIf\_00649] Definition of EcucParamConfContainerDef LinIfSlave** d

**Description** Describes all parameters which are only relevant for a LIN Slave node.

[LinIfLinProtocolVersion](#page-180-1) 1 [\[ECUC\\_LinIf\\_00647\]](#page-180-2) [LinIfResponseErrorSignal](#page-180-3) 0..1 [\[ECUC\\_LinIf\\_00648\]](#page-180-4)

nodes,

180 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

ISO17987: EcucEnumerationLiteralDef

0..1 This container is mandatory for all LIN 2.x and ISO17987 LIN

slave nodes, and ignored for LIN 1.3 slave nodes and all master

<span id="page-179-1"></span>**10.3.16 [LinIfSlave](#page-179-0)**

+subContainer

+reference

**Container Name** LinIfSlave **Parent Container** [LinIfNodeType](#page-162-2)

**Configuration Parameters**

**Included Parameters**

**Included Containers**

[LinIfNodeConfiguration](#page-181-2)

[Identification](#page-181-2)

+parameter

LinIfNodeConfigurationIdentification: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

LinIfLinProtocolVersion: EcucEnumerationParamDef

> LinIfResponseErrorSignal: EcucReferenceDef requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1

LinIfSlave: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

AUTOSAR CP R24-11

EcucIntegerParamDef min = 0

EcucIntegerParamDef min = 1 max = 125

EcucFloatParamDef min = 0 max = 1

LIN20: EcucEnumerationLiteralDef

LIN22: EcucEnumerationLiteralDef

<span id="page-180-2"></span>**[ECUC\_LinIf\_00647] Definition of EcucEnumerationParamDef LinIfLinProtocol**

**Description** Defines the LIN protocol version of the slave node. This information is relevant for the

LIN13 LIN 1.3 LIN20 LIN 2.0 LIN21 LIN 2.1

LIN22 LIN 2.2

<span id="page-180-4"></span>**[ECUC\_LinIf\_00648] Definition of EcucReferenceDef LinIfResponseErrorSignal** d

**Description** Reference to the response\_error signal. Mandatory for all LIN 2.x and ISO LIN slave nodes, not relevant for LIN 1.3 slave nodes.

**Post-build time** –

**[ECUC\_LinIf\_00650] Definition of EcucParamConfContainerDef LinIfNodeConfig-**

181 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

VARIANT-POST-BUILD

**Link time** –

<span id="page-180-3"></span>**Post-build time** –

ISO17987 ISO 17987 (first edition)

**Pre-compile time** X All Variants

<span id="page-180-1"></span>LIN conformance test execution.

c

**Version** d

**Range**

c

c

**Parameter Name** LinIfLinProtocolVersion

**Type** EcucEnumerationParamDef

**Parent Container** [LinIfSlave](#page-179-0)

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [LinIfSlave](#page-179-0)

**Multiplicity** 0..1

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**urationIdentification** d

**Parameter Name** LinIfResponseErrorSignal

**Type** Symbolic name reference to ComSignal

<span id="page-180-0"></span>**10.3.17 [LinIfNodeConfigurationIdentification](#page-181-2)**

**Value Configuration Class**

<span id="page-181-2"></span>**Container Name** LinIfNodeConfigurationIdentification

**Parameter Name Multiplicity ECUC ID**

[LinIfConfiguredNAD](#page-181-0) 1 [\[ECUC\\_LinIf\\_00643\]](#page-181-3) [LinIfFunctionId](#page-181-1) 1 [\[ECUC\\_LinIf\\_00646\]](#page-181-4) [LinIfInitialNAD](#page-182-0) 1 [\[ECUC\\_LinIf\\_00642\]](#page-182-2) [LinIfNasTimeout](#page-182-1) 1 [\[ECUC\\_LinIf\\_00644\]](#page-182-3) [LinIfSupplierId](#page-183-1) 1 [\[ECUC\\_LinIf\\_00645\]](#page-183-4) [LinIfVariantId](#page-183-2) 1 [\[ECUC\\_LinIf\\_00641\]](#page-183-5)

**Description** This container is mandatory for all LIN 2.x and ISO17987 LIN slave nodes, and ignored for LIN 1.3 slave nodes and all master nodes,

<span id="page-181-3"></span>**[ECUC\_LinIf\_00643] Definition of EcucIntegerParamDef LinIfConfiguredNAD** d

<span id="page-181-4"></span>**[ECUC\_LinIf\_00646] Definition of EcucIntegerParamDef LinIfFunctionId** d

5

182 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

<span id="page-181-0"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-181-1"></span>**Post-build time** X VARIANT-POST-BUILD

**Parent Container** [LinIfSlave](#page-179-0)

**Parameter Name** LinIfConfiguredNAD

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** 1 .. 125 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** LinIfFunctionId

**Description** LIN function Id.

**Range** 0 .. 65535

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Parent Container** [LinIfNodeConfigurationIdentification](#page-181-2)

**Parent Container** [LinIfNodeConfigurationIdentification](#page-181-2) **Description** Slave node configured NAD.

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

4

<span id="page-182-2"></span>**[ECUC\_LinIf\_00642] Definition of EcucIntegerParamDef LinIfInitialNAD** d

<span id="page-182-3"></span>**[ECUC\_LinIf\_00644] Definition of EcucFloatParamDef LinIfNasTimeout** d

**Value Configuration Class**

c

c

c

**Scope / Dependency** scope: local

**Parameter Name** LinIfInitialNAD

**Multiplicity** 1

**Value Configuration Class**

**Range** 1 .. 125 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** LinIfNasTimeout

**Multiplicity** 1

**Value Configuration Class**

**Range** [0 .. 1] **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [LinIfNodeConfigurationIdentification](#page-181-2)

**Description** N\_As timeout in seconds.

**Type** EcucFloatParamDef

**Description** Slave node initial NAD.

**Type** EcucIntegerParamDef

**Parent Container** [LinIfNodeConfigurationIdentification](#page-181-2)

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-182-0"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-182-1"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

183 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

<span id="page-183-4"></span>**[ECUC\_LinIf\_00645] Definition of EcucIntegerParamDef LinIfSupplierId** d

<span id="page-183-5"></span>**[ECUC\_LinIf\_00641] Definition of EcucIntegerParamDef LinIfVariantId** d

<span id="page-183-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-183-2"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-183-3"></span>**Post-build time** X VARIANT-POST-BUILD

**[ECUC\_LinIf\_00040] Definition of EcucParamConfContainerDef LinIfSlaveTo**

**Description** Represents a slave-to-slave PDU/frame. Master does only send the header but doesn't receive the response. Only relevant for master nodes.

184 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

**Parameter Name** LinIfSupplierId

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

c

c

**SlavePdu** d

**Configuration Parameters**

**No Included Parameters**

**Range** 0 .. 32767

**Scope / Dependency** scope: local

**Parameter Name** LinIfVariantId

**Description** LIN variant Id.

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

<span id="page-183-0"></span>**10.3.18 [LinIfSlaveToSlavePdu](#page-183-3)**

**Container Name** LinIfSlaveToSlavePdu **Parent Container** [LinIfPduDirection](#page-169-2)

**Parent Container** [LinIfNodeConfigurationIdentification](#page-181-2)

**Parent Container** [LinIfNodeConfigurationIdentification](#page-181-2) **Description** LIN consortium or ISO LIN supplier Id.

**No Included Containers**

**Configuration Parameters**

**No Included Parameters**

**No Included Containers**

**DrvConfig** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

<span id="page-184-0"></span>**10.3.19 [LinIfInternalPdu](#page-184-3)**

**Container Name** LinIfInternalPdu **Parent Container** [LinIfPduDirection](#page-169-2)

<span id="page-184-1"></span>**10.3.20 [LinIfTransceiverDrvConfig](#page-184-2)**

**Container Name** LinIfTransceiverDrvConfig

**Parent Container** [LinIfChannel](#page-157-1)

**[ECUC\_LinIf\_00021] Definition of EcucParamConfContainerDef LinIfInternalPdu**

**Description** Represents a Diagnostic or Configuration frame : no Message ID (no PduId). Only

**[ECUC\_LinIf\_00046] Definition of EcucParamConfContainerDef LinIfTransceiver**

185 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

**Description** This container contains the configuration parameters of each underlying LIN

<span id="page-184-2"></span>Transceiver Driver.

**Parameter Name Multiplicity ECUC ID**

[LinIfTrcvIdRef](#page-185-1) 1 [\[ECUC\\_LinIf\\_00047\]](#page-185-2)

<span id="page-184-3"></span>applicable to LIN master nodes.

c

d

c

VARIANT-POST-BUILD

<span id="page-185-2"></span>**[ECUC\_LinIf\_00047] Definition of EcucReferenceDef LinIfTrcvIdRef** d

**Description** Logical handle of the underlying LIN transceiver to be served by the LIN Interface.

**Post-build time** –

The [Figure](#page-186-0) [10.9](#page-186-0) shows the outline of the LIN Transport Protocol configuration.

186 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

<span id="page-185-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Parameter Name** LinIfTrcvIdRef

**Multiplicity** 1

**Value Configuration Class**

c

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [LinIfTransceiverDrvConfig](#page-184-2)

**Type** Symbolic name reference to LinTrcvChannel

<span id="page-185-0"></span>**10.4 LIN Transport Layer configuration**

LinTpVersionInfoApi: EcucBooleanParamDef defaultValue = false

+parameter

+parameter

LinTpChangeParameterApi: EcucBooleanParamDef

LinTpGeneral: EcucParamConfContainerDef

LinTpRxNSdu: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

LinTpTxNSdu: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

LinTpChannelConfig: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

> LinTpMaxRxNSduCnt: EcucIntegerParamDef

LinTpMaxTxNSduCnt: EcucIntegerParamDef

LinTpDemEventParameterRefs: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 10.9: LIN Transport Protocol configuration – (1) Overview**

187 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

min = 0 max = 65535 lowerMultiplicity = 0

+parameter

+parameter

<span id="page-186-0"></span>+subContainer

+subContainer

+container

+subContainer

+subContainer

min = 0 max = 65535 lowerMultiplicity = 0

LinTp: EcucModuleDef

LinTpGlobalConfig: EcucParamConfContainerDef

upperMultiplicity = 1 lowerMultiplicity = 0

+container

LinTpRxNSdu: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

LinTpTxNSdu: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

<span id="page-187-0"></span>**10.4.1 [LinTp](#page-188-1)**

LinTpRxNSduChannelRef: EcucReferenceDef requiresSymbolicNameValue = true

LinTpRxNSduNad: EcucIntegerParamDef min = 0 max = 255

+reference

LinTpRxNSduId: EcucIntegerParamDef

min = 0 max = 65535 withAuto = true symbolicNameValue = true

+parameter

+reference

+parameter

LinTpRxNSduPduRef: EcucReferenceDef

LinTpNcr: EcucFloatParamDef

ComMChannel: EcucParamConfContainerDef

(from ComM)

lowerMultiplicity = 1 upperMultiplicity = 256

ComMChannel: EcucParamConfContainerDef

(from ComM)

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \* (from EcucPdu)

lowerMultiplicity = 1 upperMultiplicity = 256

LinTpMaxBufReq: EcucIntegerParamDef max = 255 min = 0

+destination

+destination

+destination

min = 0 max = 1 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

**Figure 10.10: LIN Transport Protocol configuration – (2) LinTpRxNSdu**

LinTpTxNSduChannelRef: EcucReferenceDef requiresSymbolicNameValue = true

LinTpTxNSduNad: EcucIntegerParamDef

LinTpTxNSduPduRef: EcucReferenceDef

LinTpNas: EcucFloatParamDef

min = 0 max = 1

**[ECUC\_LinTp\_00425] Definition of EcucModuleDef LinTp** d

LinTpTxNSduId: EcucIntegerParamDef

min = 0 max = 255

+reference

+parameter

+parameter

+parameter

+reference

min = 0 max = 65535 withAuto = true symbolicNameValue = true +destination

LinTpNcs: EcucFloatParamDef

min = 0 max = INF lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

**Figure 10.11: LIN Transport Protocol configuration – (3) LinTpTxNSdu**

188 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

AUTOSAR CP R24-11

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \* (from EcucPdu)

**Module Name** LinTp

**Post-Build Variant Support** true

**Included Containers**

<span id="page-188-0"></span>**10.4.2 [LinTpGeneral](#page-188-2)**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**terApi** d

**Container Name** LinTpGeneral **Parent Container** [LinTp](#page-188-1)

**Parameter Name** LinTpChangeParameterApi

**Type** EcucBooleanParamDef

**Parent Container** [LinTpGeneral](#page-188-2)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

c

**Description** Configuration of the LIN Transport Protocol.

**Container Name Multiplicity Scope / Dependency**

**Supported Config Variants** VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

[LinTpGeneral](#page-188-2) 1 Container that holds all LIN transport protocol general

[LinTpGlobalConfig](#page-189-1) 1 This container contains the global configuration parameters of the LinTp.

**[ECUC\_LinTp\_00617] Definition of EcucParamConfContainerDef LinTpGeneral** d

<span id="page-188-4"></span>**[ECUC\_LinTp\_00638] Definition of EcucBooleanParamDef LinTpChangeParame-**

**Description** This parameter, if set to true, enables the LinTp\_ChangeParameter Api for this Module.

<span id="page-188-3"></span>5

189 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

**Description** Container that holds all LIN transport protocol general parameters.

[LinTpChangeParameterApi](#page-188-3) 1 [\[ECUC\\_LinTp\\_00638\]](#page-188-4) [LinTpVersionInfoApi](#page-189-2) 1 [\[ECUC\\_LinTp\\_00068\]](#page-189-3)

**Parameter Name Multiplicity ECUC ID**

**Value Configuration Class Pre-compile time** X All Variants

<span id="page-188-2"></span><span id="page-188-1"></span>parameters.

4

<span id="page-189-3"></span>**[ECUC\_LinTp\_00068] Definition of EcucBooleanParamDef LinTpVersionInfoApi**

<span id="page-189-2"></span>**Pre-compile time** X All Variants

**Link time** –

<span id="page-189-1"></span>**Post-build time** –

**[ECUC\_LinTp\_00056] Definition of EcucParamConfContainerDef LinTpGlobal**

190 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

**Description** This container contains the global configuration parameters of the LinTp.

[LinTpMaxRxNSduCnt](#page-190-0) 0..1 [\[ECUC\\_LinTp\\_00635\]](#page-190-1) [LinTpMaxTxNSduCnt](#page-190-2) 0..1 [\[ECUC\\_LinTp\\_00636\]](#page-190-3)

**Parameter Name Multiplicity ECUC ID**

**Link time** – **Post-build time** –

**Description** Switches the LinTp\_GetVersionInfo function ON or OFF.

**Scope / Dependency** scope: local

**Parameter Name** LinTpVersionInfoApi **Parent Container** [LinTpGeneral](#page-188-2)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-189-0"></span>**10.4.3 [LinTpGlobalConfig](#page-189-1)**

**Parent Container** [LinTp](#page-188-1)

**Configuration Parameters**

**Included Parameters**

**Container Name** LinTpGlobalConfig

c

d

c

**Config** d

which shall be invoked using the API Dem\_SetEventStatus in case the corresponding error occurs. The Event Id is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and

channel the node is connected to. This N-SDU produces meta

channel the node is connected to. This N-SDU consumes meta

VARIANT-POST-BUILD

can be extended by vendor-specific error references.

**Included Containers**

c

c

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** LinTpMaxRxNSduCnt **Parent Container** [LinTpGlobalConfig](#page-189-1)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Parameter Name** LinTpMaxTxNSduCnt **Parent Container** [LinTpGlobalConfig](#page-189-1)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Value** false

**Range** 0 .. 65535

[LinTpChannelConfig](#page-191-1) 0..\* This container contains the channel specific configuration

[LinTpDemEventParameterRefs](#page-195-1) 0..1 Container for the references to DemEventParameter elements

[LinTpRxNSdu](#page-199-1) 0..\* This container exists once for each received N-SDU on any

[LinTpTxNSdu](#page-202-2) 0..\* This container exists once for each transmitted N-SDU on any

<span id="page-190-1"></span>**[ECUC\_LinTp\_00635] Definition of EcucIntegerParamDef LinTpMaxRxNSduCnt** d

<span id="page-190-0"></span>loadable implementation using static memory allocation.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Description** Maximum number of NSdus. This parameter is needed only in case of post-build

**Post-build time** –

<span id="page-190-3"></span>**[ECUC\_LinTp\_00636] Definition of EcucIntegerParamDef LinTpMaxTxNSduCnt** d

<span id="page-190-2"></span>loadable implementation using static memory allocation.

**Description** Maximum number of NSdus. This parameter is needed only in case of post-build

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

191 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

parameters of LinTp.

data items of type LIN\_NAD\_8.

data items of type LIN\_NAD\_8.

VARIANT-POST-BUILD

LinTpDropNotRequestedNad: EcucBooleanParamDef defaultValue = true

LinTpScheduleChangeDiag: EcucBooleanParamDef defaultValue = false

LinTpChannelRef: EcucReferenceDef requiresSymbolicNameValue = true

ComMChannel: EcucParamConfContainerDef

+destination

LinTpMaxNumberOfRespPendingFrames: EcucIntegerParamDef

> LinTpP2Timing: EcucFloatParamDef min = 0.05 max = 1

lowerMultiplicity = 1 upperMultiplicity = 256

+parameter

LinTpP2Max: EcucFloatParamDef min = 0.05 max = 10

<span id="page-191-1"></span>+parameter

**Figure 10.12: LIN Transport Protocol Channel configuration**

**[ECUC\_LinTp\_00071] Definition of EcucParamConfContainerDef LinTpChannel**

192 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

**Description** This container contains the channel specific configuration parameters of LinTp. 5

+parameter

min = 0 max = 65535

+reference

+parameter

+parameter

4

LinTpChannelConfig: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

+subContainer

**Post-build time** –

**Scope / Dependency** scope: local

<span id="page-191-0"></span>**10.4.4 [LinTpChannelConfig](#page-191-1)**

LinTpGlobalConfig: EcucParamConfContainerDef

c

**Config** d

**Container Name** LinTpChannelConfig **Parent Container** [LinTpGlobalConfig](#page-189-1)

**Link time** X VARIANT-LINK-TIME,

4

<span id="page-192-1"></span>**[ECUC\_LinTp\_00072] Definition of EcucBooleanParamDef LinTpDropNotRe-**

Only used for LIN Master nodes, ignored for slave nodes.

193 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

<span id="page-192-0"></span>TRUE: Drop TP Frames of not requested LIN-Slaves FALSE: Keep TP Frames of not

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Description** Configures if TP Frames of not requested LIN-Slaves are dropped or not.

requested LIN-Slaves

**Parameter Name Multiplicity ECUC ID**

[LinTpDropNotRequestedNad](#page-192-0) 1 [\[ECUC\\_LinTp\\_00072\]](#page-192-1) [LinTpMaxNumberOfRespPendingFrames](#page-193-2) 1 [\[ECUC\\_LinTp\\_00624\]](#page-193-3) [LinTpP2Max](#page-193-1) 1 [\[ECUC\\_LinTp\\_00622\]](#page-193-4) [LinTpP2Timing](#page-193-0) 1 [\[ECUC\\_LinTp\\_00625\]](#page-193-5) [LinTpScheduleChangeDiag](#page-194-0) 1 [\[ECUC\\_LinTp\\_00070\]](#page-194-1) [LinTpChannelRef](#page-194-2) 1 [\[ECUC\\_LinTp\\_00073\]](#page-194-3)

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**questedNad** d

**Parameter Name** LinTpDropNotRequestedNad

**Parent Container** [LinTpChannelConfig](#page-191-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

c

c

<span id="page-193-3"></span>**[ECUC\_LinTp\_00624] Definition of EcucIntegerParamDef LinTpMaxNumberOf**

**Description** Configures the maximum number of allowed response pending frames. Only used for LIN Master nodes, ignored for slave nodes.

<span id="page-193-4"></span>**[ECUC\_LinTp\_00622] Definition of EcucFloatParamDef LinTpP2Max** d

<span id="page-193-5"></span>**[ECUC\_LinTp\_00625] Definition of EcucFloatParamDef LinTpP2Timing** d

**Description** Definition of the P2max timeout observation parameter in seconds. Only used for LIN Master nodes, ignored for slave nodes.

<span id="page-193-0"></span>5

194 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

**Description** P2\*max timeout when a response pending frame is expected in seconds. Note that the

<span id="page-193-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-193-1"></span>minimum value of LinTpP2Max shall be more than or equal to the value of LinTp

P2Timing. Only used for LIN Master nodes, ignored for slave nodes.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**RespPendingFrames** d

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

c

c

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Parameter Name** LinTpP2Max **Parent Container** [LinTpChannelConfig](#page-191-1)

**Type** EcucFloatParamDef

**Range** [0.05 .. 10]

**Scope / Dependency** scope: local

**Parameter Name** LinTpP2Timing **Parent Container** [LinTpChannelConfig](#page-191-1)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Range** [0.05 .. 1]

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

**Parameter Name** LinTpMaxNumberOfRespPendingFrames

**Parent Container** [LinTpChannelConfig](#page-191-1)

**Type** EcucIntegerParamDef

4

<span id="page-194-1"></span>**[ECUC\_LinTp\_00070] Definition of EcucBooleanParamDef LinTpSchedule**

**Description** Enables or disables the call of BswM\_LinTp\_RequestMode() to diagnostic request/

false: BswM is not called true: BswM is called

<span id="page-194-3"></span>**[ECUC\_LinTp\_00073] Definition of EcucReferenceDef LinTpChannelRef** d

**Description** Index of the channel this LinTp channel belongs to.

**Type** Symbolic name reference to ComMChannel

Only used for LIN Master nodes, ignored for slave nodes.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-194-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

195 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

<span id="page-194-0"></span>response schedule.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** LinTpChannelRef **Parent Container** [LinTpChannelConfig](#page-191-1)

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**Scope / Dependency** scope: local

**Parameter Name** LinTpScheduleChangeDiag **Parent Container** [LinTpChannelConfig](#page-191-1)

**Type** EcucBooleanParamDef

**Value Configuration Class**

**ChangeDiag** d

c

c

c

<span id="page-195-0"></span>**10.4.5 [LinTpDemEventParameterRefs](#page-195-1)**

LINTP\_E\_LINTPNAS\_TIMEOUT\_OCCURRED: EcucReferenceDef

LINTP\_E\_LINTPNCS\_TIMEOUT\_OCCURRED: EcucReferenceDef

LINTP\_E\_LINTPNCR\_TIMEOUT\_OCCURRED: EcucReferenceDef

LINTP\_E\_SWAPPED\_CONSECUTIVE\_FRAMES\_RECEIVED: EcucReferenceDef

LINTP\_E\_DROPPED\_CONSECUTIVE\_FRAMES\_DETECTED: EcucReferenceDef

LINIF\_E\_SCHEDULE\_TABLE\_SWITCH\_REQUEST\_NOT\_ACCEPTED: EcucReferenceDef

**Figure 10.13: LIN Transport Protocol References to DemEventParameter**

**[ECUC\_LinTp\_00639] Definition of EcucParamConfContainerDef LinTpDem**

**Description** Container for the references to DemEventParameter elements which shall be invoked

**Pre-compile time** X All Variants

vendor-specific error references.

**Link time** –

**Post-build time** –

196 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

<span id="page-195-1"></span>using the API Dem\_SetEventStatus in case the corresponding error occurs. The Event Id is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can be extended by

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

+reference

+reference

**Container Name** LinTpDemEventParameterRefs

**Parent Container** [LinTpGlobalConfig](#page-189-1)

**Post-Build Variant Multiplicity** false

**Multiplicity Configuration Class**

**Configuration Parameters**

+reference

+reference

+reference

+reference

LinTpDemEventParameterRefs: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**EventParameterRefs** d

AUTOSAR CP R24-11

DemEventParameter: EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 1

(from Dem)

+destination

+destination

+destination

+destination

+destination

+destination

0..1 [\[ECUC\\_LinTp\\_00645\]](#page-196-1)

0..1 [\[ECUC\\_LinTp\\_00644\]](#page-196-3)

<span id="page-196-0"></span>0..1 [\[ECUC\\_LinTp\\_00643\]](#page-198-3)

Dem\_SetEventStatus in case LINIF\_E\_SCHEDULE\_TABLE\_SWITCH\_REQUEST\_ NOT\_ACCEPTED error occurs. The EventId is taken from the referenced DemEvent

Dem\_SetEventStatus in case LINTP\_E\_DROPPED\_CONSECUTIVE\_FRAMES\_ DETECTED error occurs. The EventId is taken from the referenced DemEvent

**Included Parameters**

**No Included Containers**

[\\_ACCEPTED](#page-196-0)

[TED](#page-196-2)

[VED](#page-198-2)

c

c

**Parameter Name Multiplicity ECUC ID**

[LINTP\\_E\\_LINTPNAS\\_TIMEOUT\\_OCCURRED](#page-197-0) 0..1 [\[ECUC\\_LinTp\\_00640\]](#page-197-1) [LINTP\\_E\\_LINTPNCR\\_TIMEOUT\\_OCCURRED](#page-197-2) 0..1 [\[ECUC\\_LinTp\\_00642\]](#page-197-3) [LINTP\\_E\\_LINTPNCS\\_TIMEOUT\\_OCCURRED](#page-198-0) 0..1 [\[ECUC\\_LinTp\\_00641\]](#page-198-1)

<span id="page-196-1"></span>**[ECUC\_LinTp\_00645] Definition of EcucReferenceDef LINIF\_E\_SCHEDULE\_**

**Description** A Reference to DemEventParameter element which shall be invoked using the API

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

Parameter's DemEventId symbolic value.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Parameter Name** LINTP\_E\_DROPPED\_CONSECUTIVE\_FRAMES\_DETECTED

<span id="page-196-3"></span>**[ECUC\_LinTp\_00644] Definition of EcucReferenceDef LINTP\_E\_DROPPED\_**

**Description** A Reference to DemEventParameter element which shall be invoked using the API

<span id="page-196-2"></span>5

197 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

Parameter's DemEventId symbolic value.

**Parameter Name** LINIF\_E\_SCHEDULE\_TABLE\_SWITCH\_REQUEST\_NOT\_ACCEPTED

[LINIF\\_E\\_SCHEDULE\\_TABLE\\_SWITCH\\_REQUEST\\_NOT](#page-196-0)

[LINTP\\_E\\_DROPPED\\_CONSECUTIVE\\_FRAMES\\_DETEC](#page-196-2)

[LINTP\\_E\\_SWAPPED\\_CONSECUTIVE\\_FRAMES\\_RECEI](#page-198-2)

**TABLE\_SWITCH\_REQUEST\_NOT\_ACCEPTED** d

**Parent Container** [LinTpDemEventParameterRefs](#page-195-1)

**Type** Symbolic name reference to DemEventParameter

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**CONSECUTIVE\_FRAMES\_DETECTED** d

**Parent Container** [LinTpDemEventParameterRefs](#page-195-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-197-1"></span>**[ECUC\_LinTp\_00640] Definition of EcucReferenceDef LINTP\_E\_LINTPNAS\_**

**Description** A Reference to DemEventParameter element which shall be invoked using the API

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-197-3"></span>**[ECUC\_LinTp\_00642] Definition of EcucReferenceDef LINTP\_E\_LINTPNCR\_**

**Description** A Reference to DemEventParameter element which shall be invoked using the API

<span id="page-197-2"></span>5

198 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-197-0"></span>Dem\_SetEventStatus in case LINTP\_E\_LINTPNAS\_TIMEOUT\_OCCURRED error occurs. The EventId is taken from the referenced DemEventParameter's DemEventId

Dem\_SetEventStatus in case LINTP\_E\_LINTPNCR\_TIMEOUT\_OCCURRED error occurs. The EventId is taken from the referenced DemEventParameter's DemEventId

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Type** Symbolic name reference to DemEventParameter

**Parameter Name** LINTP\_E\_LINTPNAS\_TIMEOUT\_OCCURRED

symbolic value.

**Type** Symbolic name reference to DemEventParameter

**Parameter Name** LINTP\_E\_LINTPNCR\_TIMEOUT\_OCCURRED

symbolic value.

**Type** Symbolic name reference to DemEventParameter

**Parent Container** [LinTpDemEventParameterRefs](#page-195-1)

**Parent Container** [LinTpDemEventParameterRefs](#page-195-1)

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**TIMEOUT\_OCCURRED** d

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**TIMEOUT\_OCCURRED** d

**Multiplicity** 0..1

**Value Configuration Class**

**Value Configuration Class**

c

c

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Parameter Name** LINTP\_E\_LINTPNCS\_TIMEOUT\_OCCURRED

symbolic value.

**Type** Symbolic name reference to DemEventParameter

**Parent Container** [LinTpDemEventParameterRefs](#page-195-1)

<span id="page-198-1"></span>**[ECUC\_LinTp\_00641] Definition of EcucReferenceDef LINTP\_E\_LINTPNCS\_**

**Description** A Reference to DemEventParameter element which shall be invoked using the API

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Parameter Name** LINTP\_E\_SWAPPED\_CONSECUTIVE\_FRAMES\_RECEIVED

**Type** Symbolic name reference to DemEventParameter

<span id="page-198-3"></span>**[ECUC\_LinTp\_00643] Definition of EcucReferenceDef LINTP\_E\_SWAPPED\_**

**Description** A Reference to DemEventParameter element which shall be invoked using the API

<span id="page-198-2"></span>5

199 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

Parameter's DemEventId symbolic value.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-198-0"></span>Dem\_SetEventStatus in case LINTP\_E\_LINTPNCS\_TIMEOUT\_OCCURRED error occurs. The EventId is taken from the referenced DemEventParameter's DemEventId

Dem\_SetEventStatus in case LINTP\_E\_SWAPPED\_CONSECUTIVE\_FRAMES\_ RECEIVED error occurs. The EventId is taken from the referenced DemEvent

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**TIMEOUT\_OCCURRED** d

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false

**CONSECUTIVE\_FRAMES\_RECEIVED** d

**Parent Container** [LinTpDemEventParameterRefs](#page-195-1)

**Multiplicity Configuration Class**

**Value Configuration Class**

**Value Configuration Class**

c

c

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**[ECUC\_LinTp\_00428] Definition of EcucParamConfContainerDef LinTpRxNSdu** d

<span id="page-199-1"></span>connected to. This N-SDU produces meta data items of type LIN\_NAD\_8.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Description** This container exists once for each received N-SDU on any channel the node is

**Parameter Name Multiplicity ECUC ID**

[LinTpNcr](#page-200-0) 0..1 [\[ECUC\\_LinTp\\_00632\]](#page-200-1) [LinTpRxNSduId](#page-200-2) 1 [\[ECUC\\_LinTp\\_00061\]](#page-200-3) [LinTpRxNSduNad](#page-200-4) 1 [\[ECUC\\_LinTp\\_00062\]](#page-200-5) [LinTpRxNSduChannelRef](#page-201-0) 1 [\[ECUC\\_LinTp\\_00060\]](#page-201-1) [LinTpRxNSduPduRef](#page-201-2) 1 [\[ECUC\\_LinTp\\_00063\]](#page-201-3)

200 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Container Name** LinTpRxNSdu **Parent Container** [LinTpGlobalConfig](#page-189-1)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Multiplicity Configuration Class**

**Value Configuration Class**

<span id="page-199-0"></span>**10.4.6 [LinTpRxNSdu](#page-199-1)**

c

<span id="page-200-1"></span>**[ECUC\_LinTp\_00632] Definition of EcucFloatParamDef LinTpNcr** d

<span id="page-200-0"></span>Consecutive Frame N\_PDU.

**Description** Value in seconds of the N\_Cr timeout. N\_Cr is the time until reception of the next

<span id="page-200-3"></span>**[ECUC\_LinTp\_00061] Definition of EcucIntegerParamDef LinTpRxNSduId** d

<span id="page-200-2"></span>to call LinTp\_ChangeParameter.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

<span id="page-200-5"></span>**[ECUC\_LinTp\_00062] Definition of EcucIntegerParamDef LinTpRxNSduNad** d

**Description** A N-SDU transported on LIN is identified using the NAD for the specific slave.

<span id="page-200-4"></span>5

201 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

withAuto = true

**Description** The identifier of the Transport Protocol message. This ID will be used by upper layers

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Parameter Name** LinTpNcr **Parent Container** [LinTpRxNSdu](#page-199-1)

**Multiplicity** 0..1

**Range** [0 .. 1] **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** LinTpRxNSduId **Parent Container** [LinTpRxNSdu](#page-199-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Parameter Name** LinTpRxNSduNad **Parent Container** [LinTpRxNSdu](#page-199-1)

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

**Type** EcucFloatParamDef

4

<span id="page-201-1"></span>**[ECUC\_LinTp\_00060] Definition of EcucReferenceDef LinTpRxNSduChannelRef**

**Post-build time** –

<span id="page-201-3"></span>**[ECUC\_LinTp\_00063] Definition of EcucReferenceDef LinTpRxNSduPduRef** d

202 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-201-0"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

<span id="page-201-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

VARIANT-POST-BUILD

**Type** EcucIntegerParamDef

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** LinTpRxNSduChannelRef

**Description** Index of the channel this N-SDU belongs to.

**Type** Symbolic name reference to ComMChannel

**Parent Container** [LinTpRxNSdu](#page-199-1)

**Multiplicity** 1

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** LinTpRxNSduPduRef **Parent Container** [LinTpRxNSdu](#page-199-1)

**Type** Reference to Pdu

**Scope / Dependency** scope: ECU

**Description** Reference to the global PDU

**Value Configuration Class**

c

d

c

c

**[ECUC\_LinTp\_00511] Definition of EcucParamConfContainerDef LinTpTxNSdu** d

**Description** This container exists once for each transmitted N-SDU on any channel the node is

**Parameter Name Multiplicity ECUC ID**

[LinTpMaxBufReq](#page-202-1) 1 [\[ECUC\\_LinTp\\_00637\]](#page-202-3) [LinTpNas](#page-203-0) 1 [\[ECUC\\_LinTp\\_00633\]](#page-203-2) [LinTpNcs](#page-203-1) 0..1 [\[ECUC\\_LinTp\\_00634\]](#page-203-3) [LinTpTxNSduId](#page-203-4) 1 [\[ECUC\\_LinTp\\_00065\]](#page-203-5) [LinTpTxNSduNad](#page-204-0) 1 [\[ECUC\\_LinTp\\_00066\]](#page-204-1) [LinTpTxNSduChannelRef](#page-204-2) 1 [\[ECUC\\_LinTp\\_00064\]](#page-204-3) [LinTpTxNSduPduRef](#page-205-1) 1 [\[ECUC\\_LinTp\\_00067\]](#page-205-2)

<span id="page-202-3"></span>**[ECUC\_LinTp\_00637] Definition of EcucIntegerParamDef LinTpMaxBufReq** d

**Description** This parameter defines the maximum number of times the LinTp should request upper

203 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

TxData when no timer is active.

<span id="page-202-1"></span>layer for the Tx Buffer. It is also used to limit the number of retries for PduR\_LinTpCopy

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-202-2"></span>connected to. This N-SDU consumes meta data items of type LIN\_NAD\_8.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-202-0"></span>**10.4.7 [LinTpTxNSdu](#page-202-2)**

**Container Name** LinTpTxNSdu **Parent Container** [LinTpGlobalConfig](#page-189-1)

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Parameter Name** LinTpMaxBufReq **Parent Container** [LinTpTxNSdu](#page-202-2)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

c

c

<span id="page-203-2"></span>**[ECUC\_LinTp\_00633] Definition of EcucFloatParamDef LinTpNas** d

<span id="page-203-3"></span>**[ECUC\_LinTp\_00634] Definition of EcucFloatParamDef LinTpNcs** d

next CF N-PDU.

**Description** Value in seconds of the performance requirement of N\_Cs. N\_Cs is the time which

<span id="page-203-5"></span>**[ECUC\_LinTp\_00065] Definition of EcucIntegerParamDef LinTpTxNSduId** d

**Description** The identifier of the Transport Protocol message. This ID will be the one that is communicated with upper layers.

<span id="page-203-4"></span>5

204 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

**Description** Value in seconds of the N\_As timeout. N\_As is the time for transmission of a LIN frame (any N\_PDU) on the part of the sender.

> <span id="page-203-0"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-203-1"></span>elapses between the transmit request of a CF N-PDU until the transmit request of the

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Parameter Name** LinTpNas **Parent Container** [LinTpTxNSdu](#page-202-2)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Value Configuration Class**

c

c

**Range** [0 .. 1] **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** LinTpNcs **Parent Container** [LinTpTxNSdu](#page-202-2)

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** [0 .. INF] **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** LinTpTxNSduId **Parent Container** [LinTpTxNSdu](#page-202-2)

**Multiplicity** 1

**Type** EcucFloatParamDef

4

**Pre-compile time** X All Variants

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

<span id="page-204-1"></span>**[ECUC\_LinTp\_00066] Definition of EcucIntegerParamDef LinTpTxNSduNad** d

**Description** A N-SDU transported on LIN is identified using the NAD for the specific slave.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-204-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

VARIANT-POST-BUILD

<span id="page-204-3"></span>**[ECUC\_LinTp\_00064] Definition of EcucReferenceDef LinTpTxNSduChannelRef**

**Post-build time** –

205 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

<span id="page-204-0"></span>withAuto = true

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Parameter Name** LinTpTxNSduNad **Parent Container** [LinTpTxNSdu](#page-202-2)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** LinTpTxNSduChannelRef

**Description** Index of the channel this N-SDU belongs to.

**Type** Symbolic name reference to ComMChannel

**Parent Container** [LinTpTxNSdu](#page-202-2)

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

c

c

d

c

<span id="page-205-2"></span>**[ECUC\_LinTp\_00067] Definition of EcucReferenceDef LinTpTxNSduPduRef** d

For details refer to the chapter 10.3 "Published Information" in SWS\_BSWGeneral [\[7\]](#page-16-8).

206 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

<span id="page-205-1"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Parameter Name** LinTpTxNSduPduRef **Parent Container** [LinTpTxNSdu](#page-202-2)

**Type** Reference to Pdu

**Scope / Dependency** scope: ECU

<span id="page-205-0"></span>**10.5 Published Information**

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

c

**Description** Reference to the global PDU

<span id="page-206-0"></span>**A Not applicable requirements**

dThese requirements are not applicable to this specification.c

*Upstream requirements:* SRS\_BSW\_00432, SRS\_BSW\_00433, SRS\_BSW\_00417, SRS\_BSW\_- 00437, SRS\_BSW\_00422, SRS\_Lin\_01600

207 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

<span id="page-206-1"></span>**[SWS\_LinIf\_NA\_99999]**

<span id="page-207-0"></span>**B Change history of AUTOSAR traceable items**

links in the document.

**AUTOSAR Release R24-11**

<span id="page-207-2"></span>**B.1.1 Added Specification Items in R24-11**

Nodes

Nodes

[\[SWS\\_LinIf\\_00889\]](#page-23-2) Include the header file of LSduR for LinIf

master nodes

master nodes

slave nodes [\[SWS\\_LinIf\\_00898\]](#page-42-1) Handling of Cs, Dl and Drc in slave nodes

slave nodes

nodes

**Number Heading**

[\[SWS\\_LinIf\\_00887\]](#page-50-1)

[\[SWS\\_LinIf\\_00888\]](#page-50-2)

[\[SWS\\_LinIf\\_00893\]](#page-39-1)

[\[SWS\\_LinIf\\_00894\]](#page-39-2)

[\[SWS\\_LinIf\\_00895\]](#page-40-1)

[\[SWS\\_LinIf\\_00896\]](#page-40-2)

[\[SWS\\_LinIf\\_00897\]](#page-41-0)

[\[SWS\\_LinIf\\_00899\]](#page-42-2)

[\[SWS\\_LinIf\\_00900\]](#page-43-0)

[\[SWS\\_LinIf\\_00901\]](#page-43-1)

Please note that the lists in this chapter also include traceable items that have been removed from the specification in a later version. These items do not appear as hyper-

<span id="page-207-1"></span>**B.1 Traceable item history of this document according to**

[\[SWS\\_LinIf\\_00890\]](#page-35-1) Limitation on invocation of [LSduR\\_LinIfRxIndication](#page-119-10) in master nodes [\[SWS\\_LinIf\\_00891\]](#page-36-2) Invocation of [LSduR\\_LinIfRxIndication](#page-119-10) for Response in slave nodes

[LSduR\\_LinIfTriggerTransmit](#page-119-11) in master nodes

Invocation of [LSduR\\_LinIfTxConfirmation](#page-119-13) after

Invocation of [LSduR\\_LinIfTxConfirmation](#page-119-13) after [LinIf\\_LinErrorIndication](#page-117-1) in slave nodes **Table B.1: Added Specification Items in R24-11**

208 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

[LinIf\\_TxConfirmation](#page-116-1) in slave nodes

Invocation of [Lin\\_SendFrame](#page-119-3) after successful invocation of

[\[SWS\\_LinIf\\_00892\]](#page-38-2) Invocation of [LSduR\\_LinIfTriggerTransmit](#page-119-11) in master nodes

LIN Interface state-machine and channel sub-state-machine for LIN Master

LIN Interface state-machine and channel sub-state-machine for LIN Slave

Behavior after failed invocation of [LSduR\\_LinIfTriggerTransmit](#page-119-11) in

Limitation on invocation of [LSduR\\_LinIfTxConfirmation](#page-119-13) in master

Invocation of [LSduR\\_LinIfTxConfirmation](#page-119-13) at error or busy conditions in

Invocation of [LSduR\\_LinIfTriggerTransmit](#page-119-11) after Header indication in

Handling of Drc for failed invocation of [LSduR\\_LinIfTriggerTransmit](#page-119-11) in

<span id="page-208-0"></span>**B.1.2 Changed Specification Items in R24-11**

<span id="page-208-1"></span>**B.1.3 Deleted Specification Items in R24-11**

**Number Heading**

[\[ECUC\\_LinIf\\_00035\]](#page-171-6) Definition of EcucParamConfContainerDef LinIfRxPdu [\[ECUC\\_LinIf\\_00049\]](#page-171-7) Definition of EcucParamConfContainerDef LinIfTxPdu

[\[SWS\\_LinIf\\_00360\]](#page-119-41) Definition of optional interfaces requested by module LinIf

**Table B.2: Changed Specification Items in R24-11**

[ECUC\_LinIf\_00054] Definition of EcucFunctionNameDef LinIfTxConfirmationUL [ECUC\_LinIf\_00055] Definition of EcucFunctionNameDef LinIfRxIndicationUL [ECUC\_LinIf\_00609] Definition of EcucEnumerationParamDef LinIfUserTxUL

[ECUC\_LinIf\_00610] Definition of EcucEnumerationParamDef LinIfUserRxIndicationUL [ECUC\_LinIf\_00628] Definition of EcucFunctionNameDef LinIfTxTriggerTransmitUL [SWS\_LinIf\_00528] Definition of configurable interface <User\_TriggerTransmit> [SWS\_LinIf\_00529] Definition of configurable interface <User\_TxConfirmation> [SWS\_LinIf\_00530] Definition of configurable interface <User\_RxIndication>

**Table B.3: Deleted Specification Items in R24-11**

209 of 209 Document ID 73: AUTOSAR\_CP\_SWS\_LINInterface

**Number Heading**

[\[SWS\\_LinIf\\_00033\]](#page-35-0) [\[SWS\\_LinIf\\_00128\]](#page-39-0) [\[SWS\\_LinIf\\_00225\]](#page-38-3) [\[SWS\\_LinIf\\_00226\]](#page-38-4)

[\[SWS\\_LinIf\\_00497\]](#page-23-3) [\[SWS\\_LinIf\\_00669\]](#page-23-4) [\[SWS\\_LinIf\\_00706\]](#page-39-4) [\[SWS\\_LinIf\\_00722\]](#page-124-4) [\[SWS\\_LinIf\\_00723\]](#page-125-3) [\[SWS\\_LinIf\\_00724\]](#page-125-4) [\[SWS\\_LinIf\\_00728\]](#page-40-3) [\[SWS\\_LinIf\\_00734\]](#page-36-1) [\[SWS\\_LinIf\\_00738\]](#page-41-2) [\[SWS\\_LinIf\\_00739\]](#page-41-1) [\[SWS\\_LinIf\\_00740\]](#page-42-4) [\[SWS\\_LinIf\\_00741\]](#page-42-0) [\[SWS\\_LinIf\\_00742\]](#page-43-4)