<span id="page-0-0"></span>**Document Title** Specification of FlexRay State Manager

**Document Change History**

• Editorial changes

• Editorial changes

• Naming harmonized

• Improved traceability

• No content changes

published

5

1 of 76 Document ID 254: AUTOSAR\_CP\_SWS\_FlexRayStateManager

• Specification IDs for production errors

• Improved Error Handling Sections

• Updated Transitions T03 and T06

• Minor corrections / clarifications /

to the ChangeDocumentation

to the ChangeDocumentation

• Minor corrections / clarifications /

• Changed Document Status from Draft to

editorial changes; for details please refer

editorial changes; for details please refer

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-30 4.4.0

2017-12-08 4.3.1

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 254

editorial changes; for details please refer

• Added wakeup forwarding for dual channel FlexRay networks

• Minor corrections / clarifications /

to the ChangeDocumentation

• Minor corrections / clarifications /

to the ChangeDocumentation

FrSM\_Init pointer parameter

• Editorial Changes

slot only mode

• Editorial changes

documentation

be delayed

configured

• Formal updates

• Revised development error handling

• Debugging support marked as obsolete

editorial changes; for details please refer

• Changed development error checking of

• Removed Dual Channel Wakeup Echo

• Added immediate handling of NoCom requests in normal passive mode or key

• FlexRay Transceiver Mode Switch can

• Short term loss of synchronization is

• Number of startup frames can be monitored during normal operation

• Revised production error handling

• The amount of wakeup patterns can be

• Clearing the Coldstart Inhibit Mode can be delayed also for passive wakeup

• Removed enabling and disabling of

transceiver wakeups

reported to DEM or DET

• Removed chapter(s) on change

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

Administration

Administration

Administration

5

2 of 76 Document ID 254: AUTOSAR\_CP\_SWS\_FlexRayStateManager

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2014-03-31 4.1.3

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

• Added support of FlexRay Dual Channel

• Added support of FlexRay Single Slot

• Improved timeout supervision of FlexRay

• Added support of Passive Mode

4

Administration • Initial Release

3 of 76 Document ID 254: AUTOSAR\_CP\_SWS\_FlexRayStateManager

Wakeup

Mode

startup

(Receive only)

Administration • Chapter 8 API Spelling harmonized

• Legal disclaimer revised

• Legal disclaimer revised

Administration

Administration

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2008-02-01 3.0.2 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

4 of 76 Document ID 254: AUTOSAR\_CP\_SWS\_FlexRayStateManager

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-7-0) 8

[2 Acronyms and Abbreviations](#page-8-0) 9

[3 Related documentation](#page-9-0) 10

[4 Constraints and assumptions](#page-10-0) 11

[5 Dependencies to other modules](#page-11-0) 12

[6 Requirements Tracing](#page-13-0) 14

[7 Functional specification](#page-15-0) 16

5 of 76 Document ID 254: AUTOSAR\_CP\_SWS\_FlexRayStateManager

[7.1 Background & Rationale](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.2 Main Task of the FlexRay State Manager](#page-15-2) . . . . . . . . . . . . . . . . . . 16 [7.3 State Machine of the FlexRay State Manager](#page-15-3) . . . . . . . . . . . . . . . 16 [7.3.1 General](#page-15-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.3.2 States](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [7.3.3 Variables](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.3.4 State Machine Configuration](#page-18-1) . . . . . . . . . . . . . . . . . . . 19 [7.3.5 Conditions](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.3.6 Timers](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.3.7 Functional Elements](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.3.8 Wakeup Pattern Transmission](#page-22-0) . . . . . . . . . . . . . . . . . . 23 [7.3.9 Transitions](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.4 Configuration description](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [7.5 Error Classification](#page-29-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [7.5.1 Development Errors](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . . 31 [7.5.2 Runtime Errors](#page-30-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [7.5.3 Production Errors](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . . . 32 [7.5.3.1 FRSM\\_E\\_CLUSTER\\_STARTUP](#page-31-1) . . . . . . . . . . . . 32

[3.1 Input documents & related standards and norms](#page-9-1) . . . . . . . . . . . . . 10 [3.2 Related specification](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10

[4.1 Limitations](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [4.2 Applicability to car domains](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . . 11

[5.1 AUTOSAR BSW Scheduler](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . 12 [5.2 AUTOSAR Communication Manager](#page-11-2) . . . . . . . . . . . . . . . . . . . . 12 [5.3 AUTOSAR FlexRay Interface](#page-11-3) . . . . . . . . . . . . . . . . . . . . . . . . 12 [5.4 AUTOSAR Default Error Tracer](#page-11-4) . . . . . . . . . . . . . . . . . . . . . . . 12 [5.5 AUTOSAR Diagnostic Event Manager](#page-11-5) . . . . . . . . . . . . . . . . . . . 12 [5.6 AUTOSAR BSW Mode Manager](#page-11-6) . . . . . . . . . . . . . . . . . . . . . . 12 [5.7 AUTOSAR FlexRay Network Management](#page-11-7) . . . . . . . . . . . . . . . . . 12 [5.8 File structure](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [5.8.1 Code file structure](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . 13 [5.8.2 Header file structure](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . . 13

**Contents**

[7.5.3.2 FRSM\\_E\\_CLUSTER\\_SYNC\\_LOSS](#page-31-2) . . . . . . . . . . 32 [7.5.4 Extended Production Errors](#page-32-0) . . . . . . . . . . . . . . . . . . . . 33

[8 API specification](#page-33-0) 34

[8.1 Imported types](#page-33-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [8.2 Type definitions](#page-33-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [8.2.1 FrSM\\_ConfigType](#page-33-3) . . . . . . . . . . . . . . . . . . . . . . . . . 34 [8.2.2 FrSM\\_BswM\\_StateType](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . 35 [8.3 Function definitions](#page-34-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 35 [8.3.1 FrSM\\_Init](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [8.3.2 FrSM\\_RequestComMode](#page-36-0) . . . . . . . . . . . . . . . . . . . . . 37 [8.3.3 FrSM\\_GetCurrentComMode](#page-38-0) . . . . . . . . . . . . . . . . . . . 39 [8.3.4 FrSM\\_GetVersionInfo](#page-39-0) . . . . . . . . . . . . . . . . . . . . . . . 40 [8.3.5 FrSM\\_AllSlots](#page-40-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 41 [8.3.6 FrSM\\_SetEcuPassive](#page-41-0) . . . . . . . . . . . . . . . . . . . . . . . 42 [8.4 Callback notifications](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 43 [8.5 Scheduled functions](#page-42-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 43 [8.5.1 FrSM\\_MainFunction\\_<FrSMCluster.ShortName>](#page-42-2) . . . . . . . . 43 [8.6 Expected interfaces](#page-43-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 44 [8.6.1 Mandatory interfaces](#page-43-1) . . . . . . . . . . . . . . . . . . . . . . . 44 [8.6.2 Optional interfaces](#page-44-0) . . . . . . . . . . . . . . . . . . . . . . . . . 45 [8.6.3 Configurable interfaces](#page-45-0) . . . . . . . . . . . . . . . . . . . . . . 46 [8.6.3.1 <Cdd>\\_SyncLossErrorIndication](#page-45-1) . . . . . . . . . . . . 46

[8.7 Service Interfaces](#page-46-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 47

[9.1 Initialization](#page-47-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 48 [9.2 Single Channel Wakeup](#page-48-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 49 [9.3 Single Channel Passive Startup](#page-50-0) . . . . . . . . . . . . . . . . . . . . . . . 51 [9.4 Dual Channel Wakeup](#page-52-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 53 [9.5 Dual Channel Wakeup Forward](#page-54-0) . . . . . . . . . . . . . . . . . . . . . . . 55 [9.6 Key Slot Only Mode](#page-56-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 57 [9.7 Transition from full communication to no communication](#page-57-0) . . . . . . . . . 58

[9 Sequence diagrams](#page-47-0) 48

[10 Configuration specification](#page-58-0) 59

[A Change history of AUTOSAR traceable items](#page-74-0) 75

6 of 76 Document ID 254: AUTOSAR\_CP\_SWS\_FlexRayStateManager

[lease R24-11](#page-74-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 75

[A.1 Traceable item history of this document according to AUTOSAR Re-](#page-74-1)

[10.1 How to read this chapter](#page-58-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 59 [10.2 Containers and configuration parameters](#page-58-2) . . . . . . . . . . . . . . . . . . 59 [10.2.1 FrSM](#page-58-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 59 [10.2.2 FrSMConfig](#page-59-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 60 [10.2.3 FrSMGeneral](#page-59-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 60 [10.2.4 FrSMCluster](#page-62-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 63 [10.2.5 FrSMClusterDemEventParameterRefs](#page-72-0) . . . . . . . . . . . . . . 73 [10.3 Published Information](#page-73-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 74

[A.1.1 Added Specification Items in R24-11](#page-74-2) . . . . . . . . . . . . . . . 75 [A.1.2 Changed Specification Items in R24-11](#page-74-3) . . . . . . . . . . . . . 75 [A.1.3 Deleted Specification Items in R24-11](#page-74-4) . . . . . . . . . . . . . . 75

[B Not applicable requirements](#page-75-0) 76

7 of 76 Document ID 254: AUTOSAR\_CP\_SWS\_FlexRayStateManager

<span id="page-7-0"></span>**1 Introduction and functional overview**

TOSAR Basic Software module FlexRay State Manager ([FrSM](#page-8-1)).

nication Hardware Abstraction Layer and the System Service Layer.

This specification describes the functionality, API and the configuration for the AU-

The AUTOSAR BSW stack specifies for each communication bus a bus specific state manager. This module shall implement the control flow for the respective bus. The [FrSM](#page-8-1) is a member of the Communication Service Layer. It interacts with the Commu-

8 of 76 Document ID 254: AUTOSAR\_CP\_SWS\_FlexRayStateManager

<span id="page-8-0"></span>**2 Acronyms and Abbreviations**

Description:

<span id="page-8-8"></span><span id="page-8-2"></span>BswM Basic Software Mode Manager CC Communication Controller CHI Controller Host Interface

EcuM ECU State Manager Fr FlexRay Driver

<span id="page-8-1"></span>FrSM FlexRay State Manager FrTrcv FlexRay Transceiver Driver i.e. [lat.] id est = [eng.] that is

<span id="page-8-3"></span>POC Protocol Operation Control

of the CC.

Active wake-up Wake-up caused by the ECU e.g. by a sensor.

currently in focus.

Remote wake-up A passive wake-up received by the FlexRay bus or wakeup-line.

N/A Not applicable

RX Reception

SchM Schedule Manager TX Transmission

WUP Wake-Up Pattern

Term: Description:

<span id="page-8-6"></span><span id="page-8-4"></span>ComM AUTOSAR Communication Manager DCM Diagnostic Communication Manager e.g. [lat.] exempli gratia = [eng.] for example

<span id="page-8-5"></span>FrIf FlexRay Interface (AUTOSAR BSW module)

Acronym/ Abbrevation

ager module that are not included in the [\[1,](#page-9-3) AUTOSAR glossary].

The glossary below includes acronyms and abbreviations relevant to the FlexRay Man-

POCState Actual CC internal state of the POC. This state might differ from vPOC!State in certain cases, e.g.

<span id="page-8-9"></span>vPOC Data structure provided from the CC to the host at the CHI, which contains the actual POC status

used by the CC to indicate that the HALT state has been entered due to an error condition.

<span id="page-8-10"></span>vPOC!Freeze vPOC!Freeze denotes the Freeze bit that is part of the vPOC data structure. The Freeze bit is

after FREEZE command invocation (see [11] for details).

<span id="page-8-7"></span>vPOC!SlotMode vPOC!SlotMode denotes the SlotMode field that is part of the vPOC data structure.

Passive wake-up Wakeup caused by another ECU and propagated (e.g. by bus or wakeup-line) to the ECU

9 of 76 Document ID 254: AUTOSAR\_CP\_SWS\_FlexRayStateManager

<span id="page-9-0"></span>**3 Related documentation**

AUTOSAR\_FO\_TR\_Glossary

<http://www.flexray.com/>

<span id="page-9-2"></span>**3.2 Related specification**

quired specification for [FrSM](#page-8-1).

General], which is also valid for [FrSM](#page-8-1).

AUTOSAR\_CP\_SWS\_BSWGeneral

AUTOSAR\_CP\_RS\_BSWGeneral

<span id="page-9-4"></span>[2] General Specification of Basic Software Modules

<span id="page-9-6"></span>[4] General Requirements on Basic Software Modules

<span id="page-9-3"></span>[1] Glossary

<span id="page-9-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-9-5"></span>[3] FlexRay Communications System Protocol Specification V2.1

AUTOSAR provides a General Specification on Basic Software modules [\[2,](#page-9-4) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

10 of 76 Document ID 254: AUTOSAR\_CP\_SWS\_FlexRayStateManager

<span id="page-10-0"></span>**4 Constraints and assumptions**

• Which [CC](#page-8-2) is used to transmit the wakeup pattern

• Handling of inconsistent [POC](#page-8-3) states in the [CC](#page-8-2)s

This specification only defines the straightforward case for starting and stopping the

For the case of multiple [CC](#page-8-2) of one ECU assigned to one FlexRay cluster some items

The FlexRay Communication stack can be used wherever high data rates and fault tolerant communication (in conjunction with [\[3,](#page-9-5) FlexRay protocol specification]) is required. Furthermore, it enables the synchronized operation of several ECUs within a

The [FrSM](#page-8-1) can be used for all domain applications which use the FlexRay Protocol.

11 of 76 Document ID 254: AUTOSAR\_CP\_SWS\_FlexRayStateManager

<span id="page-10-1"></span>**4.1 Limitations**

car.

communication on a FlexRay cluster.

are left open for the implementation:

<span id="page-10-2"></span>**4.2 Applicability to car domains**

<span id="page-11-0"></span>**5 Dependencies to other modules**

<span id="page-11-2"></span>**5.2 AUTOSAR Communication Manager**

The BSW Scheduler calls the main functions of the [FrSM](#page-8-1), which are necessary for the

The [ComM](#page-8-4) requests network communication modes and is notified by the [FrSM](#page-8-1) when a

The [FrSM](#page-8-1) uses the API of the [FrIf](#page-8-5) to initialize the FlexRay Communication Hardware and to control the operating modes of the FlexRay Controllers and FlexRay

In order to be able to report development errors, the [FrSM](#page-8-1) has to have access to the

In order to be able to report production errors the [FrSM](#page-8-1) has to have access to the

In order to be able to report state changed the [FrSM](#page-8-1) has to have access to the BSW

In order to be able to report startup failures the [FrSM](#page-8-1) has to have access to the Flex

12 of 76 Document ID 254: AUTOSAR\_CP\_SWS\_FlexRayStateManager

<span id="page-11-1"></span>**5.1 AUTOSAR BSW Scheduler**

cyclic processes of the [FrSM](#page-8-1).

communication mode is reached.

<span id="page-11-3"></span>**5.3 AUTOSAR FlexRay Interface**

Transceivers assigned to the FlexRay Networks.

<span id="page-11-4"></span>**5.4 AUTOSAR Default Error Tracer**

<span id="page-11-6"></span>**5.6 AUTOSAR BSW Mode Manager**

<span id="page-11-5"></span>**5.5 AUTOSAR Diagnostic Event Manager**

<span id="page-11-7"></span>**5.7 AUTOSAR FlexRay Network Management**

error hook of the Default Error Tracer.

Diagnostic Event Manager.

Ray Network Management.

Mode Manager.

For details refer to the chapter 5.1.6 "Code file structure" in [\[2,](#page-9-4) SWS BSW General].

**[SWS\_FrSM\_00139]** dThe header file FrSM.h shall include a software and specifica-

dThe [FrSM](#page-8-1) module shall perform a consistency check between code files and header files based on pre-process-checking the version numbers of related code files and

13 of 76 Document ID 254: AUTOSAR\_CP\_SWS\_FlexRayStateManager

<span id="page-12-0"></span>**5.8 File structure**

<span id="page-12-1"></span>**5.8.1 Code file structure**

<span id="page-12-2"></span>**5.8.2 Header file structure**

*Upstream requirements:* [SRS\\_BSW\\_00004](#page-13-1)

tion version number.c

<span id="page-12-3"></span>**[SWS\_FrSM\_00140]**

header files.c

<span id="page-13-0"></span>**6 Requirements Tracing**

**Requirement Description Satisfied by**

pre-processor check of the versions of all imported include files

Software shall support a tool based

Modules shall provide configuration rules and constraints to enable

Modules shall check passed API

Modules shall allow the enabling/ disabling of detection and reporting of

implemented by AUTOSAR Basic Software Modules shall be void

Modules shall not return specific development error codes via the API

AUTOSAR Basic Software Module shall be named according the defined

configuration and conditions for

function to read out the version information of a dedicated module

<span id="page-13-2"></span>**[SRS\_BSW\_00385]** List possible error notifications [\[SWS\\_FrSM\\_00300\]](#page-31-3) [\[SWS\\_FrSM\\_00301\]](#page-31-4)

<span id="page-13-11"></span>**[SRS\_BSW\_00406]** API handling in uninitialized state [\[SWS\\_FrSM\\_00060\]](#page-39-4) [\[SWS\\_FrSM\\_00061\]](#page-37-2)

5

14 of 76 Document ID 254: AUTOSAR\_CP\_SWS\_FlexRayStateManager

parameters for validity

development errors.

<span id="page-13-5"></span>**[SRS\_BSW\_00310]** API naming convention [\[SWS\\_FrSM\\_00013\]](#page-35-2) [\[SWS\\_FrSM\\_00020\]](#page-36-1)

able to initialize variables and hardware in a separate initialization

<span id="page-13-1"></span>**[SRS\_BSW\_00004]** All Basic SW Modules shall perform a

<span id="page-13-7"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall be

function

<span id="page-13-14"></span>**[SRS\_BSW\_00159]** All modules of the AUTOSAR Basic

<span id="page-13-15"></span>**[SRS\_BSW\_00167]** All AUTOSAR Basic Software

<span id="page-13-10"></span>**[SRS\_BSW\_00323]** All AUTOSAR Basic Software

<span id="page-13-8"></span>**[SRS\_BSW\_00350]** All AUTOSAR Basic Software

<span id="page-13-6"></span>**[SRS\_BSW\_00358]** The return type of init() functions

<span id="page-13-9"></span>**[SRS\_BSW\_00369]** All AUTOSAR Basic Software

<span id="page-13-3"></span>**[SRS\_BSW\_00386]** The BSW shall specify the

<span id="page-13-13"></span>**[SRS\_BSW\_00373]** The main processing function of each

convention

<span id="page-13-4"></span>**[SRS\_BSW\_00405]** BSW Modules shall support multiple configuration sets

<span id="page-13-12"></span>**[SRS\_BSW\_00407]** Each BSW module shall provide a

detecting an error

implementation

configuration

plausibility checks

The following tables reference the requirements specified in [\[4,](#page-9-6) SRS BSW General] and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific requirement this means that this requirement is not fulfilled by this document.

[\[SWS\\_FrSM\\_00140\]](#page-12-3)

[\[SWS\\_FrSM\\_00126\]](#page-35-1)

[\[SWS\\_FrSM\\_00064\]](#page-58-4)

[\[SWS\\_FrSM\\_00065\]](#page-58-5)

[\[SWS\\_FrSM\\_00168\]](#page-41-2)

[\[SWS\\_FrSM\\_00013\]](#page-35-2)

[\[SWS\\_FrSM\\_00168\]](#page-41-2)

[\[SWS\\_FrSM\\_00118\]](#page-42-4)

[\[SWS\\_FrSM\\_91001\]](#page-30-2)

[\[SWS\\_FrSM\\_00013\]](#page-35-2)

[\[SWS\\_FrSM\\_00029\]](#page-39-1)

[\[SWS\\_FrSM\\_00024\]](#page-38-1) [\[SWS\\_FrSM\\_00029\]](#page-39-1) [\[SWS\\_FrSM\\_00172\]](#page-40-1) [\[SWS\\_FrSM\\_00174\]](#page-41-1)

[\[SWS\\_FrSM\\_00018\]](#page-37-0) [\[SWS\\_FrSM\\_00028\]](#page-39-2)

[\[SWS\\_FrSM\\_00018\]](#page-37-0) [\[SWS\\_FrSM\\_00019\]](#page-37-1) [\[SWS\\_FrSM\\_00027\]](#page-39-3) [\[SWS\\_FrSM\\_00028\]](#page-39-2) [\[SWS\\_FrSM\\_00060\]](#page-39-4) [\[SWS\\_FrSM\\_00061\]](#page-37-2) [\[SWS\\_FrSM\\_00141\]](#page-37-3) [\[SWS\\_FrSM\\_00168\]](#page-41-2) [\[SWS\\_FrSM\\_00169\]](#page-41-3) [\[SWS\\_FrSM\\_00179\]](#page-42-3)

[\[SWS\\_FrSM\\_00018\]](#page-37-0) [\[SWS\\_FrSM\\_00028\]](#page-39-2)

[\[SWS\\_FrSM\\_00300\]](#page-31-3) [\[SWS\\_FrSM\\_00301\]](#page-31-4)

[\[SWS\\_FrSM\\_00169\]](#page-41-3) [\[SWS\\_FrSM\\_00179\]](#page-42-3)

[\[SWS\\_FrSM\\_00013\]](#page-35-2) [\[SWS\\_FrSM\\_00126\]](#page-35-1) [\[SWS\\_FrSM\\_00127\]](#page-35-3) [\[SWS\\_FrSM\\_00128\]](#page-35-4)

[\[SWS\\_FrSM\\_00024\]](#page-38-1) [\[SWS\\_FrSM\\_00029\]](#page-39-1) [\[SWS\\_FrSM\\_00172\]](#page-40-1) [\[SWS\\_FrSM\\_00174\]](#page-41-1)

[\[SWS\\_FrSM\\_00020\]](#page-36-1) [\[SWS\\_FrSM\\_00024\]](#page-38-1)

[\[SWS\\_FrSM\\_00026\]](#page-38-2) [\[SWS\\_FrSM\\_00127\]](#page-35-3)

[\[SWS\\_FrSM\\_00020\]](#page-36-1) [\[SWS\\_FrSM\\_00024\]](#page-38-1) [\[SWS\\_FrSM\\_00172\]](#page-40-1) [\[SWS\\_FrSM\\_00174\]](#page-41-1)

[\[SWS\\_FrSM\\_00181\]](#page-43-2)

[\[SWS\\_FrSM\\_91001\]](#page-30-2)

[\[SWS\\_FrSM\\_91001\]](#page-30-2)

[\[SWS\\_FrSM\\_00029\]](#page-39-1)

[\[SWS\\_FrSM\\_00013\]](#page-35-2)

[\[SWS\\_FrSM\\_91001\]](#page-30-2)

4

<span id="page-14-5"></span><span id="page-14-3"></span>**[SRS\_BSW\_00458]** Classification of production errors [\[SWS\\_FrSM\\_00300\]](#page-31-3) [\[SWS\\_FrSM\\_00301\]](#page-31-4) **[SRS\_BSW\_00460]** Reentrancy Levels [\[SWS\\_FrSM\\_00013\]](#page-35-2) [\[SWS\\_FrSM\\_00020\]](#page-36-1)

**Requirement Description Satisfied by**

module shall return immediately

shall satisfy all interfaces requested

errors shall follow a naming rule

types shall be passed as a value.

shall be passed as a reference to a

**Table 6.1: Requirements Tracing**

15 of 76 Document ID 254: AUTOSAR\_CP\_SWS\_FlexRayStateManager

by the generic module

follow a naming rule

alignments internally

constant structure

follow a naming rule

<span id="page-14-4"></span>**[SRS\_BSW\_00438]** Configuration data shall be defined in a structure

<span id="page-14-11"></span>**[SRS\_BSW\_00450]** A Main function of a un-initialized

<span id="page-14-8"></span>**[SRS\_BSW\_00461]** Modules called by generic modules

<span id="page-14-0"></span>**[SRS\_BSW\_00480]** Null pointer errors shall follow a naming rule

<span id="page-14-1"></span>**[SRS\_BSW\_00481]** Invalid configuration set selection

<span id="page-14-7"></span>**[SRS\_BSW\_00483]** BSW Modules shall handle buffer

<span id="page-14-10"></span>**[SRS\_BSW\_00482]** Get version information function shall

<span id="page-14-9"></span>**[SRS\_BSW\_00484]** Input parameters of scalar and enum

<span id="page-14-6"></span>**[SRS\_BSW\_00485]** Input parameters of structure type

<span id="page-14-2"></span>**[SRS\_BSW\_00487]** Errors for module initialization shall

<span id="page-15-0"></span>**7 Functional specification**

<span id="page-15-2"></span>**7.2 Main Task of the FlexRay State Manager**

the request to the appropriate driver module.

achieve a deterministic behavior for shutdown.

The main task of the [FrSM](#page-8-1) module can be summarized as follows:

<span id="page-15-3"></span>**7.3 State Machine of the FlexRay State Manager**

[POC](#page-8-3) state for every FlexRay cluster (see Limitations in [Section](#page-10-1) [4.1\)](#page-10-1).

FlexRay start-up is a complex process that is completely different from CAN. E.g. on CAN every message can wakeup the bus, on FlexRay a special wakeup pattern is needed. In order to make the FlexRay start-up process as reliable as possible, it has to be controlled by a BSW module with in-depth FlexRay knowledge. As the AUTOSAR [ComM](#page-8-4) has a completely abstracted bus view, it is the task of the [FrSM](#page-8-1) to map this abstracted view to the states of the FlexRay [POC](#page-8-3) and to the [CHI](#page-8-6) commands to change

The [FrSM](#page-8-1) module shall provide an abstract interface to the AUTOSAR [ComM](#page-8-4) module to startup or shutdown the communication on a FlexRay cluster. The [FrSM](#page-8-1) module shall not directly access the FlexRay hardware (FlexRay Communication Controller and FlexRay Transceiver), but by means of the [FrIf](#page-8-5) module. [FrIf](#page-8-5) module redirects

**[SWS\_FrSM\_00030]** d[FrSM](#page-8-1) shall implement one state machine for each FlexRay clus-

The states of this state machine are to some extent derived from the [POC](#page-8-3) states of the FlexRay [CC](#page-8-2). This document is based on the assumption that there is always a unique

The state machine of each cluster is processed by the main function [FrSM\\_Main-](#page-42-5)[Function](#page-42-5)() assigned to that cluster. However, some transitions of the state machine are processed in the context of the [FrSM\\_RequestComMode](#page-36-2)() function in order to

16 of 76 Document ID 254: AUTOSAR\_CP\_SWS\_FlexRayStateManager

<span id="page-15-1"></span>**7.1 Background & Rationale**

these states.

<span id="page-15-4"></span>**7.3.1 General**

ter.c

[FrSM](#page-8-1) performs a shutdown

data is transmitted or received.

slots.

only.

[POC](#page-8-3):normal active Full communication; FlexRay is

Data can only be transmitted in the key

synchronized based on sync frames

**[SWS\_FrSM\_00032]** dThe state machine shall comprise the following states:

[Table](#page-0-0) [7.1](#page-0-0) provides additional information about the state machine states.

<span id="page-16-3"></span><span id="page-16-2"></span>FRSM\_WAKEUP [POC](#page-8-3):wake-up [FrSM](#page-8-1) performs wake-up FRSM\_STARTUP [POC](#page-8-3):start-up [FrSM](#page-8-1) performs startup

or [POC](#page-8-3):normal passive

<span id="page-16-6"></span>FRSM\_ONLINE\_PASSIVE [POC](#page-8-3):normal passive Due to clock synchronization errors no

**Table 7.1: [FrSM](#page-8-1) states and their mapping**

**[SWS\_FrSM\_00176]** dFor controlling the passive mode (receive-only), the state machine shall additionally comprise the following states which concurrent to the states

17 of 76 Document ID 254: AUTOSAR\_CP\_SWS\_FlexRayStateManager

and [vPOCSlotMode](#page-8-7) 6= AllSlots

<span id="page-16-5"></span>FRSM\_ONLINE [POC](#page-8-3):normal active Full Communication

**[FrSM](#page-8-1) Cluster State Mapped FlexRay [CC](#page-8-2) state Description**

<span id="page-16-0"></span>**7.3.2 States**

• [FRSM\\_READY](#page-16-1)

• [FRSM\\_WAKEUP](#page-16-2)

• [FRSM\\_STARTUP](#page-16-3)

• [FRSM\\_HALT\\_REQ](#page-16-4)

• [FRSM\\_ONLINE\\_PASSIVE](#page-16-6)

<span id="page-16-1"></span>FRSM\_READY [POC](#page-8-3):ready

<span id="page-16-4"></span>FRSM\_HALT\_REQ [POC](#page-8-3):normal active

<span id="page-16-7"></span>FRSM\_KEYSLOT\_ONLY [POC](#page-8-3):normal active

<span id="page-16-8"></span>FRSM\_LOW\_NUMBER\_OF\_

• [FRSM\\_ECU\\_ACTIVE](#page-17-0)

• [FRSM\\_ECU\\_PASSIVE](#page-17-1)

COLDSTARTERS

above:

c

• [FRSM\\_LOW\\_NUMBER\\_OF\\_COLDSTARTERS](#page-16-8)

• [FRSM\\_KEYSLOT\\_ONLY](#page-16-7)

• [FRSM\\_ONLINE](#page-16-5)

c

into mode FRTRCV\_TRCVMODE\_STANDBY, otherwise into mode FRTRCV\_

into mode FRTRCV\_TRCVMODE\_STANDBY, otherwise into mode FRTRCV\_

[Table](#page-0-0) [7.2](#page-0-0) provides more information about the additional states.

<span id="page-17-0"></span>FRSM\_ECU\_ACTIVE When the [FrSM](#page-8-1) is concurrently in state [FRSM\\_READY](#page-16-1), the transceivers are in set

<span id="page-17-1"></span>FRSM\_ECU\_PASSIVE When the [FrSM](#page-8-1) is concurrently in state [FRSM\\_READY](#page-16-1), the transceivers are in set

**[SWS\_FrSM\_00180]** dFor reporting these two concurrent states to the [BswM](#page-8-8), a corre-

• [FrSM](#page-8-1) additional state is [FRSM\\_ECU\\_ACTIVE](#page-17-0) then the according FrSM state is

• [FrSM](#page-8-1) additional state is [FRSM\\_ECU\\_PASSIVE](#page-17-1) then the according FrSM state is reported with the postfix '\_ECU\_PASSIVE', e.g. FRSM\_ONLINE\_ECU\_PASSIVE

TRCVMODE\_RECEIVEONLY. **Table 7.2: FrSM Additional States**

TRCVMODE\_NORMAL

sponding value of FrSM\_BswM\_StateType shall be determined as follows:

**[FrSM](#page-8-1) Cluster State [FrSM](#page-8-1) additional State FrSM\_BswM\_StateType value**

[FRSM\\_READY](#page-16-1) [FRSM\\_ECU\\_PASSIVE](#page-17-1) FRSM\_READY\_ECU\_PASSIVE

[FRSM\\_WAKEUP](#page-16-2) [FRSM\\_ECU\\_PASSIVE](#page-17-1) FRSM\_WAKEUP\_ECU\_PASSIVE

[FRSM\\_STARTUP](#page-16-3) [FRSM\\_ECU\\_PASSIVE](#page-17-1) FRSM\_STARTUP\_ECU\_PASSIVE

[FRSM\\_ONLINE](#page-16-5) [FRSM\\_ECU\\_PASSIVE](#page-17-1) FRSM\_ONLINE\_ECU\_PASSIVE [FRSM\\_ONLINE\\_PASSIVE](#page-16-6) [FRSM\\_ECU\\_ACTIVE](#page-17-0) FRSM\_ONLINE\_PASSIVE

[FRSM\\_KEYSLOT\\_ONLY](#page-16-7) [FRSM\\_ECU\\_ACTIVE](#page-17-0) FRSM\_KEYSLOT\_ONLY

[FRSM\\_HALT\\_REQ](#page-16-4) [FRSM\\_ECU\\_ACTIVE](#page-17-0) FRSM\_HALT\_REQ

[FRSM\\_ONLINE\\_PASSIVE](#page-16-6) [FRSM\\_ECU\\_PASSIVE](#page-17-1) FRSM\_ONLINE\_PASSIVE\_ECU\_PASSIVE

[FRSM\\_KEYSLOT\\_ONLY](#page-16-7) [FRSM\\_ECU\\_PASSIVE](#page-17-1) FRSM\_KEYSLOT\_ONLY\_ECU\_PASSIVE

**Table 7.3: FrSM state reporting to [BswM](#page-8-8)**

18 of 76 Document ID 254: AUTOSAR\_CP\_SWS\_FlexRayStateManager

COLDSTARTERS

COLDSTARTERS\_ECU\_PASSIVE

[FRSM\\_HALT\\_REQ](#page-16-4) [FRSM\\_ECU\\_PASSIVE](#page-17-1) FRSM\_HALT\_REQ\_ECU\_PASSIVE [FRSM\\_LOW\\_NUMBER\\_OF\\_COLDSTARTERS](#page-16-8) [FRSM\\_ECU\\_ACTIVE](#page-17-0) FRSM\_LOW\_NUMBER\_OF\_

[FRSM\\_LOW\\_NUMBER\\_OF\\_COLDSTARTERS](#page-16-8) [FRSM\\_ECU\\_PASSIVE](#page-17-1) FRSM\_LOW\_NUMBER\_OF\_

[FRSM\\_READY](#page-16-1) [FRSM\\_ECU\\_ACTIVE](#page-17-0) FRSM\_READY

[FRSM\\_WAKEUP](#page-16-2) [FRSM\\_ECU\\_ACTIVE](#page-17-0) FRSM\_WAKEUP

[FRSM\\_STARTUP](#page-16-3) [FRSM\\_ECU\\_ACTIVE](#page-17-0) FRSM\_STARTUP

[FRSM\\_ONLINE](#page-16-5) [FRSM\\_ECU\\_ACTIVE](#page-17-0) FRSM\_ONLINE

**[FrSM](#page-8-1) additional State Description**

reported, e.g. [FRSM\\_ONLINE](#page-16-5)

[Table](#page-0-0) [7.3](#page-0-0) provides all possible reportings to [BswM](#page-8-8)

c

The communication modes are abbreviated in this

<span id="page-18-5"></span>According to the definition of [ComM\\_ModeType](#page-18-2) these

TRANSMITTED for at least attempt to transmit a wakeup

HEADER or FR\_WAKEUP\_RECEIVED\_WUP for at least attempt to transmit a wakeup pattern, false otherwise

<span id="page-18-4"></span><span id="page-18-3"></span>NoCom: COMM\_NO\_COMMUNICATION SilentCom: COMM\_SILENT\_COMMUNICATION FullCom: COMM\_FULL\_COMMUNICATION

In addition to its state, the state machine description uses the following variables. Note that these variables are only auxiliary means for improving the clearness and the read-

<span id="page-18-11"></span><span id="page-18-2"></span>reqComMode ComM\_ModeType The communication mode that has been requested by the

<span id="page-18-13"></span>startupCounter Integer The number of startup attempts that have been performed

<span id="page-18-9"></span>busTrafficDetected Boolean True if [vPOC](#page-8-9)!WakeupStatus = FR\_WAKEUP\_RECEIVED\_

Note that the silent communication mode ([SilentCom](#page-18-4)) is not supported on FlexRay;

The state machine description uses the following configuration parameters that are

<span id="page-18-12"></span><span id="page-18-7"></span><span id="page-18-6"></span>FrSMIsWakeupEcu Boolean Configuration parameter, see [Section](#page-62-0) [10.2.4.](#page-62-0) FrSMCheckWakeupReason Boolean Configuration parameter, see [Section](#page-62-0) [10.2.4.](#page-62-0) FrSMIsColdstartEcu Boolean Configuration parameter, see [Section](#page-62-0) [10.2.4.](#page-62-0) 5

19 of 76 Document ID 254: AUTOSAR\_CP\_SWS\_FlexRayStateManager

<span id="page-18-8"></span>wakeupCounter Integer The number of attempts that have been performed for

<span id="page-18-14"></span>wakeupType Enum The following values are supported:

<span id="page-18-10"></span>wakeupTransmitted Boolean True if [vPOC](#page-8-9)!WakeupStatus = FR\_WAKEUP\_

[ComM](#page-8-4).

document as follows:

modes are ordered as follows: [NoCom](#page-18-3) < [SilentCom](#page-18-4) < [FullCom](#page-18-5)

<span id="page-18-16"></span><span id="page-18-15"></span>• SingleChannelWakeup • DualChannelWakeup

pattern, false otherwise

transmitting a wakeup pattern.

<span id="page-18-18"></span>• NoWakeup

<span id="page-18-17"></span>• DualChannelWakeupForward

<span id="page-18-0"></span>**7.3.3 Variables**

ability of the specification.

**[FrSM](#page-8-1) Variable Type Description**

it may not be requested by the [ComM](#page-8-4) module.

defined in [Section](#page-62-0) [10.2.4](#page-62-0) for each FlexRay cluster:

**[FrSM](#page-8-1) Configuration Parameter Type Description**

<span id="page-18-1"></span>**7.3.4 State Machine Configuration**

configuration. If the corresponding FrIf cluster is connected to both channels of the FlexRay cluster, this parameter is TRUE. Otherwise, it is

If this optional configuration parameter is missing, there shall be no limitation, i.e. the configuration parameter shall be treated as

If this optional configuration parameter is missing, there shall be no limitation, i.e. the configuration parameter shall be treated as

[WUReason](#page-19-1) evaluates to [NO\\_WU\\_BY\\_BUS](#page-19-2). Otherwise if [FrSMCheckWakeupReason](#page-18-6) is true, determine the wakeup reason by calling FrIf\_GetTransceiverWUReason for each transceiver of the FlexRay cluster and check for FRTRCV\_WU\_BY\_BUS and evaluate

<span id="page-19-2"></span>• NO\_WU\_BY\_BUS in case no wakeup has

<span id="page-19-3"></span>• [PARTIAL\\_WU\\_BY\\_BUS](#page-19-3) in case the ECU is connected to both FlexRay channels of the cluster and wakeup has been detected for

<span id="page-19-7"></span>• ALL\_WU\_BY\_BUS in case wakeup has been detected for all of the FlexRay channels of the cluster to which the ECU is

has not expired yet, otherwise to false

been started and has not expired yet,

[WUReason](#page-19-1) to

been detected.

connected.

otherwise to false.

exactly one channel

expired, otherwise to true.

FALSE.

having the value ∞

having the value ∞

4

<span id="page-19-10"></span>FrSMStartupRepetitionsWithWakeup Integer Configuration parameter, see [Section](#page-62-0) [10.2.4.](#page-62-0)

FrSMStartupRepetitions Integer Configuration parameter, see [Section](#page-62-0) [10.2.4.](#page-62-0)

<span id="page-19-8"></span><span id="page-19-5"></span><span id="page-19-4"></span>FrSMNumWakeupPatterns Integer Configuration parameter, see [Section](#page-62-0) [10.2.4.](#page-62-0) FrSMDelayStartupWithoutWakeup Boolean Configuration parameter, see [Section](#page-62-0) [10.2.4.](#page-62-0) FrSMMinNumberOfColdstarter Integer Configuration parameter, see [Section](#page-62-0) [10.2.4.](#page-62-0)

The state machine description uses the following conditions that are evaluated during

<span id="page-19-1"></span>WUReason Enum If [FrSMCheckWakeupReason](#page-18-6) is false,

<span id="page-19-9"></span>t1\_IsActive boolean Evaluates to true if [t1](#page-20-1) has been started and

<span id="page-19-12"></span>t3\_IsNotActive boolean Evaluates to false if [t3](#page-20-2) is running and has not

<span id="page-19-11"></span>t\_TrcvStdbyDelay\_IsActive boolean Evaluates to true if [t\\_TrcvStdbyDelay](#page-20-3) has

5

20 of 76 Document ID 254: AUTOSAR\_CP\_SWS\_FlexRayStateManager

**[FrSM](#page-8-1) Condition Type Description**

<span id="page-19-0"></span>**7.3.5 Conditions**

runtime for each FlexRay cluster:

<span id="page-19-6"></span>FrSMIsDualChannelNode Boolean This parameter is derived from the FrIf

transmission as defined in [Section](#page-22-0) [7.3.8](#page-22-0) is still

[FrSMMinNumberOfColdstarter](#page-19-4), otherwise

in progress, otherwise to true.

Frames() is smaller than

to false.

The duration of this timer can be statically configured with the configuration parameter Fr

The duration of this timer can be statically configured with the configuration parameter Fr

reinitialize the FlexRay communication controllers and set the transceivers into STANDBY

4

<span id="page-20-6"></span>wakeupFinished boolean Evaluates to false if the wakeup pattern

<span id="page-20-7"></span>lowNumberOfColdstarters boolean Evaluates to true if FrIf\_GetNumOfStartup

The state machine description uses the following timers for each FlexRay cluster:

<span id="page-20-1"></span>t1 The timer [t1](#page-20-1) models the delay of clearing the coldstart inhibit mode (i.e. calling FrIf\_Allow

<span id="page-20-4"></span>t2 The timer [t2](#page-20-4) models the time difference after which the [FrSM](#page-8-1) will repeat the startup of the

<span id="page-20-5"></span><span id="page-20-2"></span>t3 The timer [t3](#page-20-2) supervises the transition to [FullCom](#page-18-5). The duration of this timer can be statically configured with the configuration parameter FrSMDurationT3. t4 The timer [t4](#page-20-5) ensures that a dual channel node will eventually clear its coldstart inhibit bit and

**[SWS\_FrSM\_00142]** dIf the configuration parameter FrSMDurationT1 is set to 0, timer [t1](#page-20-1) shall not be started. Instead, the call of FrIf\_AllowColdstart shall immediately follow

**[SWS\_FrSM\_00143]** dIf the duration FrSMDurationT2 of timer [t2](#page-20-4) is set to 0, the

Note, that no assumption is made whether any of the timers is implemented in software

**[SWS\_FrSM\_00209]** dIf the configuration parameter FrSMTrcvStdbyDelay is not configured or set to 0, timer [t\\_TrcvStdbyDelay](#page-20-3) shall not be started. Instead, the transition from state [FRSM\\_HALT\\_REQ](#page-16-4) to [FRSM\\_READY](#page-16-1) shall be executed immediately.c

21 of 76 Document ID 254: AUTOSAR\_CP\_SWS\_FlexRayStateManager

<span id="page-20-3"></span>t\_TrcvStdbyDelay The timer [t\\_TrcvStdbyDelay](#page-20-3) models the time difference after which the [FrSM](#page-8-1) will

mode when FlexRay communication is stopped.

<span id="page-20-0"></span>**7.3.6 Timers**

**Timer Description**

the call of FrIf\_StartCommunication.c

or hardware.c

Coldstart).

SMDurationT1.

FlexRay cluster.

SMDurationT2.

startup of the FlexRay cluster shall not be supervised.

become a leading coldstarter.

In case of a dual channel node, call FrIf\_SetWakeupChannel for each controller of the FlexRay cluster in order to set the wakeup channel to

In case of a dual channel node, call FrIf\_SetWakeupChannel for each controller of the FlexRay cluster in order to set the wakeup channel to the channel on which no wakeup has been detected while evaluating

TRCVMODE\_STANDBY for each transceiver of the FlexRay cluster.

If\_SetTransceiverMode with FrIf\_TrcvMode as FRTRCV\_TRCVMODE\_ NORMAL and FrIf\_ClearTransceiverWakeup for each transceiver of the

In case the [FrSM](#page-8-1) state machine is in state [FRSM\\_ECU\\_PASSIVE](#page-17-1), call Fr If\_SetTransceiverMode with FrIf\_TrcvMode as FRTRCV\_TRCVMODE\_ RECEIVEONLY and FrIf\_ClearTransceiverWakeup for each transceiver

[FRSM\\_E\\_CLUSTER\\_SYNC\\_LOSS](#page-31-6) as failed. If the name of an indication function (see [Section](#page-45-0) [8.6.3\)](#page-45-0) is configured, call the indication function

call the indication function with the parameter SyncLossErrorStatus =

false. Additionally report the status of the production error

configuration parameter [FrSMIsColdstartEcu](#page-18-7) is true.

The functionality being performed in the transitions of the state machine is partitioned into the following functional elements. I.e. the following table contains abbreviations used as actions in the [FrSM](#page-8-1) state machine description, which reference one or more

<span id="page-21-1"></span>FE\_WAKEUP Call FrIf\_SendWUP for each controller of the FlexRay cluster.

the channel A.

<span id="page-21-6"></span><span id="page-21-2"></span>[WUReason](#page-19-1). FE\_CONFIG Call FrIf\_ControllerInit for each controller of the FlexRay cluster. FE\_START Call FrIf\_StartCommunication for each controller of the FlexRay cluster. FE\_ALLOW\_COLDSTART Call FrIf\_AllowColdstart for each controller of the FlexRay cluster if the

<span id="page-21-16"></span><span id="page-21-13"></span><span id="page-21-7"></span>FE\_HALT Call FrIf\_HaltCommunication for each controller of the FlexRay cluster. FE\_TRCV\_STANDBY Call FrIf\_SetTransceiverMode with FrIf\_TrcvMode as FRTRCV\_

<span id="page-21-3"></span>FE\_TRCV\_NORMAL In case the [FrSM](#page-8-1) state machine is in state [FRSM\\_ECU\\_ACTIVE](#page-17-0), call Fr

FlexRay cluster.

<span id="page-21-12"></span>for the cluster. FE\_STOP\_FRIF Set the [FrIf](#page-8-5) state to OFFLINE by calling FrIf\_SetState with FrIf\_State

<span id="page-21-17"></span><span id="page-21-9"></span>FE\_DEM\_STATUS\_FAILED Report status of production error [FRSM\\_E\\_CLUSTER\\_STARTUP](#page-31-5) as failed. FE\_DEM\_STATUS\_PASSED Report status of production error [FRSM\\_E\\_CLUSTER\\_STARTUP](#page-31-5) as passed.

<span id="page-21-10"></span>FE\_DEM\_SYNC\_LOSS\_PASSED If the name of an indication function (see [Section](#page-45-0) [8.6.3\)](#page-45-0) is configured,

<span id="page-21-11"></span>FE\_FULL\_COM\_IND Indicate to the [ComM](#page-8-4) that [FullCom](#page-18-5) has been reached by calling Com

<span id="page-21-14"></span>FE\_NO\_COM\_IND Indicate to the [ComM](#page-8-4) that [FullCom](#page-18-5) has been left by calling ComM\_Bus

22 of 76 Document ID 254: AUTOSAR\_CP\_SWS\_FlexRayStateManager

<span id="page-21-15"></span>FE\_DEM\_SYNC\_LOSS Report the status of the production error

<span id="page-21-18"></span>FE\_STARTUP\_ERROR\_IND Call FrNm\_StartupError.

<span id="page-21-8"></span>of the FlexRay cluster. FE\_START\_FRIF Set the [FrIf](#page-8-5) state to ONLINE by calling FrIf\_SetState with FrIf\_State

Transition as FRIF\_GOTO\_ONLINE

Transition as FRIF\_GOTO\_OFFLINE for the cluster.

with the parameter SyncLossErrorStatus = true.

[FRSM\\_E\\_CLUSTER\\_SYNC\\_LOSS](#page-31-6) as passed.

M\_BusSM\_ModeIndication ([FullCom](#page-18-5))

SM\_ModeIndication ([NoCom](#page-18-3)).

<span id="page-21-4"></span>FE\_SET\_WU\_CHANNEL\_INITIAL In case of a single channel node, do nothing.

<span id="page-21-5"></span>FE\_SET\_WU\_CHANNEL\_FORWARD In case of a single channel node, do nothing.

function calls visible at the interfaces of the [FrSM](#page-8-1) module.

**Functional Element Description**

<span id="page-21-0"></span>**7.3.7 Functional Elements**

<span id="page-22-0"></span>**7.3.8 Wakeup Pattern Transmission**

[tected](#page-18-9) = false:

READY

**[SWS\_FrSM\_00208]** dThe [FrSM](#page-8-1) shall repeat the transmission of wakeup patterns according to the configuration parameter [FrSMNumWakeupPatterns](#page-19-5). I.e. the FlexRay State Manager shall perform the following actions while being in state [FRSM\\_WAKEUP](#page-16-2):

• Set counter [wakeupCounter](#page-18-8) to 1 when the state [FRSM\\_WAKEUP](#page-16-2) is entered

Status of the FlexRay controllers and act as follows:

[Transmitted](#page-18-10) := true

The following diagram shows the [FrSM](#page-8-1) state machine.

[Patterns](#page-19-5), execute [FE\\_WAKEUP](#page-21-1)

• Increment the [wakeupCounter](#page-18-8)

shall evaluate to true.c

<span id="page-22-1"></span>**7.3.9 Transitions**

∗ else: [wakeupTransmitted](#page-18-10) := false

• While [wakeupCounter](#page-18-8) < [FrSMNumWakeupPatterns](#page-19-5) and [busTrafficDe-](#page-18-9)

**–** Wait until the FlexRay controllers of the FlexRay cluster are in state FR\_

**–** When the FlexRay controllers are in state FR\_READY, check [vPOC](#page-8-9)!Wakeup

WAKEUP\_RECEIVED\_WUP: [busTrafficDetected](#page-18-9) := true

• If [busTrafficDetected](#page-18-9) = false and [wakeupCounter](#page-18-8) < [FrSMNumWakeup-](#page-19-5)

If any of the FlexRay controllers enters the HALT state due to an error condition, the wakeup pattern transmission shall be aborted and the [wakeupFinished](#page-20-6) condition

23 of 76 Document ID 254: AUTOSAR\_CP\_SWS\_FlexRayStateManager

∗ if [vPOC](#page-8-9)!WakeupStatus = FR\_WAKEUP\_RECEIVED\_HEADER ∨ FR\_

∗ else if [vPOC](#page-8-9)!WakeupStatus = FR\_WAKEUP\_TRANSMITTED: [wakeup-](#page-18-10)

 - -

FRSM\_HALT\_REQ

T09b

T14

T09a

T31, T34

T21

T41

 -

FrSM

FRSM\_ECU\_ACTIVE FRSM\_ECU\_PASSIVE -

FrSM\_SetEcuPassive(FALSE)

FrSM\_SetEcuPassive(TRUE)

NoCom

T11a, T11b

FRSM\_STARTUP FRSM\_WAKEUP

T05

T03a, T03b, T03c, T03d, T03e

T13

T01a, T01b, T01c

T20b

T20a

T17

FRSM\_KEYSLOT\_ONLY

T101

T10b

T108

T10a

T08

Note that the states are described in [Section](#page-16-0) [7.3.2.](#page-16-0)

conditions ensure that only one of the possibilities matches.

FullCom

T115

T16b

FRSM\_ONLINE

FRSM\_LOW\_NUMBER\_OF\_COLDSTARTERS

**Figure 7.1: [FrSM](#page-8-1) state machine**

The following table defines the events and conditions that trigger the transitions of [FrSM](#page-8-1) state machine and the actions that are executed within the transitions. Each row of the table contains a requirement which should be interpreted as follows. If the [FrSM](#page-8-1) module is in the source state of the transition in column "Transition" as defined in [\[SWS\\_FrSM\\_00093\]](#page-24-0) and when the condition in column "Event [Condition]" holds and if the event in column "Event [Condition]" occurs, then the actions in column "Actions" shall be executed and afterwards the [FrSM](#page-8-1) module shall change its state to the target

state of the transition in column "Transition" as defined in [\[SWS\\_FrSM\\_00093\]](#page-24-0).

In case different actions have to be performed in a transition T, there can be multiple rows in the table. The rows are denoted as T (a), T (b) etc. in this case. Note that the

24 of 76 Document ID 254: AUTOSAR\_CP\_SWS\_FlexRayStateManager

FRSM\_ONLINE\_PASSIVE

[T20c]

T15

T16a

T33

[TrcvCtrl]

[CcCtrl]

T00

T06

T32

T04a, T04b

T40

Initial

FRSM\_READY

T02a, T02b

T12

T30

AUTOSAR CP R24-11

 

 

<span id="page-24-0"></span>**[SWS\_FrSM\_00093]** dThe [FrSM](#page-8-1) shall execute the actions of the transition in the order

**[SWS\_FrSM\_00145]** dAfter every transition to a different state, the [FrSM](#page-8-1) shall inform

[FE\\_TRCV\\_NORMAL](#page-21-3) [startupCounter](#page-18-13) := 1

[FE\\_TRCV\\_NORMAL](#page-21-3) [startupCounter](#page-18-13) := 1

[FE\\_TRCV\\_NORMAL](#page-21-3) [startupCounter](#page-18-13) := 1

[FE\\_TRCV\\_NORMAL](#page-21-3) [startupCounter](#page-18-13) := 1 [wakeupType](#page-18-14) := [NoWakeup](#page-18-18)

[FE\\_TRCV\\_NORMAL](#page-21-3) [startupCounter](#page-18-13) := 1 [wakeupType](#page-18-14) := [NoWakeup](#page-18-18)

[FE\\_ALLOW\\_COLDSTART](#page-21-7)

[FE\\_SET\\_WU\\_CHANNEL\\_FORWARD](#page-21-5)

[FE\\_WAKEUP](#page-21-1) start [t1](#page-20-1) start [t3](#page-20-2)

[FE\\_WAKEUP](#page-21-1) start [t3](#page-20-2) start [t4](#page-20-5)

[FE\\_WAKEUP](#page-21-1) start [t3](#page-20-2)

[FE\\_START](#page-21-6)

start [t2](#page-20-4) start [t3](#page-20-2)

[FE\\_START](#page-21-6) start [t1](#page-20-1) start [t2](#page-20-4) start [t3](#page-20-2)

[FE\\_START](#page-21-6) cancel [t1](#page-20-1) start [t1](#page-20-1) start [t2](#page-20-4)

5

25 of 76 Document ID 254: AUTOSAR\_CP\_SWS\_FlexRayStateManager

[wakeupType](#page-18-14) := [SingleChannelWakeup](#page-18-15) [wakeupTransmitted](#page-18-10) := false

[wakeupType](#page-18-14) := [DualChannelWakeup](#page-18-16) [FE\\_SET\\_WU\\_CHANNEL\\_INITIAL](#page-21-4) [wakeupTransmitted](#page-18-10) := false

[wakeupType](#page-18-14) := [DualChannelWakeupForward](#page-18-17)

[FE\\_WAKEUP](#page-21-1)[wakeupTransmitted](#page-18-10) := false

that is defined in the table within [\[SWS\\_FrSM\\_00105\]](#page-24-1).c

**Event [Condition] Actions**

[FrSM\\_Init\(](#page-35-5)) [FE\\_CONFIG](#page-21-2)

the [BswM](#page-8-8) by calling BswM\_FrSM\_CurrentState.c

[ [reqComMode](#page-18-11) = [FullCom](#page-18-5) ∧ [FrSMIsWakeupEcu](#page-18-12)

[ [reqComMode](#page-18-11) = [FullCom](#page-18-5) ∧ [FrSMIsWakeupEcu](#page-18-12)

[ [reqComMode](#page-18-11) = [FullCom](#page-18-5) ∧ [FrSMIsWakeupEcu](#page-18-12)

[ [reqComMode](#page-18-11) = [FullCom](#page-18-5) ∧ ( ¬ [FrSMIsWakeupEcu](#page-18-12)

[ [reqComMode](#page-18-11) = [FullCom](#page-18-5) ∧ ( ¬ [FrSMIsWakeupEcu](#page-18-12)

)

)

[ [wakeupFinished](#page-20-6)

∧ [reqComMode](#page-18-11) = [FullCom](#page-18-5) ∧ [FrSMNumWakeupPatterns](#page-19-5) = 1 ∧ [wakeupType](#page-18-14) = [SingleChannelWakeup](#page-18-15)

∧ [WUReason](#page-19-1) = [NO\\_WU\\_BY\\_BUS](#page-19-2) ∧ ¬ [FrSMIsDualChannelNode](#page-19-6)

∧ [WUReason](#page-19-1) = [NO\\_WU\\_BY\\_BUS](#page-19-2) ∧ [FrSMIsDualChannelNode](#page-19-6)

∧ [WUReason](#page-19-1) = [PARTIAL\\_WU\\_BY\\_BUS](#page-19-3)

∨ [WUReason](#page-19-1) = [ALL\\_WU\\_BY\\_BUS](#page-19-7)

∨ [WUReason](#page-19-1) = [ALL\\_WU\\_BY\\_BUS](#page-19-7)

∧ [FrSMDelayStartupWithoutWakeup](#page-19-8)

∧ ¬ [FrSMDelayStartupWithoutWakeup](#page-19-8)

<span id="page-24-1"></span>**[SWS\_FrSM\_00105]** d

]

]

]

]

]

]

**Transition**

T01 (a)

T01 (b)

T01 (c)

T02 (a)

T02 (b)

T03 (a)

T00

4

[FE\\_START](#page-21-6) start [t2](#page-20-4)

[FE\\_START](#page-21-6) start [t2](#page-20-4)

[FE\\_START](#page-21-6) start [t2](#page-20-4)

[FE\\_START](#page-21-6)

start [t2](#page-20-4) cancel [t4](#page-20-5)

[FE\\_CONFIG](#page-21-2) [FE\\_WAKEUP](#page-21-1)

[FE\\_CONFIG](#page-21-2) [FE\\_START](#page-21-6)

start [t2](#page-20-4)

5

26 of 76 Document ID 254: AUTOSAR\_CP\_SWS\_FlexRayStateManager

[FE\\_ALLOW\\_COLDSTART](#page-21-7)

[FE\\_ALLOW\\_COLDSTART](#page-21-7)

[FE\\_ALLOW\\_COLDSTART](#page-21-7)

[FE\\_ALLOW\\_COLDSTART](#page-21-7)

[startupCounter](#page-18-13) := [startupCounter](#page-18-13) + 1 start [t4](#page-20-5) (dual channel node only)

[startupCounter](#page-18-13) := [startupCounter](#page-18-13) + 1

IF [t1\\_IsActive:](#page-19-9) cancel [t1](#page-20-1) ELSE: [FE\\_ALLOW\\_COLDSTART](#page-21-7)

**Event [Condition] Actions**

**Transition**

T03 (b)

T03 (c)

T03 (d)

T03 (e)

T04 (a)

T04 (b)

T05

T06

[ [wakeupFinished](#page-20-6)

[ [wakeupFinished](#page-20-6)

[ [wakeupFinished](#page-20-6)

[ [wakeupFinished](#page-20-6)

∧ [wakeupType](#page-18-14) = [DualChannelWakeupForward](#page-18-17)

]

]

]

]

]

]

[t2](#page-20-4) [

[t2](#page-20-4) [ (

[startupCounter](#page-18-13)

)

Repetitions

]

[t1](#page-20-1) [

[t4](#page-20-5) [

∧ [reqComMode](#page-18-11) = [FullCom](#page-18-5) ∧ [FrSMNumWakeupPatterns](#page-19-5) > 1

∧ [reqComMode](#page-18-11) = [FullCom](#page-18-5) ∧ [FrSMNumWakeupPatterns](#page-19-5) > 1 ∧ ¬ [wakeupTransmitted](#page-18-10)

∧ [reqComMode](#page-18-11) = [FullCom](#page-18-5)

∧ [reqComMode](#page-18-11) = [FullCom](#page-18-5)

[reqComMode](#page-18-11) = [FullCom](#page-18-5) ∧ [vPOC!](#page-8-9)State 6= Normal Active

[reqComMode](#page-18-11) = [FullCom](#page-18-5) ∧ [wakeupType](#page-18-14) = [DualChannelWakeup](#page-18-16) ∧ [vPOC!](#page-8-9)State 6= Normal Active

[startupCounter](#page-18-13) ≤ [FrSMStartupRepetitionsWithWakeup](#page-19-10) ∧ [reqComMode](#page-18-11) = [FullCom](#page-18-5) ∧ [wakeupType](#page-18-14) 6= [NoWakeup](#page-18-18) ∧ [vPOC!](#page-8-9)State 6= Normal Active]

[FrSMStartupRepetitionsWithWakeup](#page-19-10) <

∧ [wakeupType](#page-18-14) = [NoWakeup](#page-18-18)

∧ [startupCounter](#page-18-13) ≤ FrSMStartup

∧ [reqComMode](#page-18-11) = [FullCom](#page-18-5) ∧ [vPOC!](#page-8-9)State 6= Normal Active

∧ [wakeupTransmitted](#page-18-10) ∧ ¬ [busTrafficDetected](#page-18-9)

∧ [wakeupType](#page-18-14) = [SingleChannelWakeup](#page-18-15)

∧ [wakeupType](#page-18-14) = [SingleChannelWakeup](#page-18-15)

∧ [wakeupType](#page-18-14) = [DualChannelWakeup](#page-18-16)

∧ [wakeupTransmitted](#page-18-10)

4

cancel [t1](#page-20-1) cancel [t2](#page-20-4) [FE\\_START\\_FRIF](#page-21-8) [FE\\_DEM\\_STATUS\\_PASSED](#page-21-9) [FE\\_DEM\\_SYNC\\_LOSS\\_PASSED](#page-21-10)

cancel [t1](#page-20-1) cancel [t2](#page-20-4) [FE\\_START\\_FRIF](#page-21-8) [FE\\_DEM\\_STATUS\\_PASSED](#page-21-9) [FE\\_DEM\\_SYNC\\_LOSS\\_PASSED](#page-21-10)

cancel [t3](#page-20-2)

[FE\\_STOP\\_FRIF](#page-21-12) [FE\\_HALT](#page-21-13) [FE\\_NO\\_COM\\_IND](#page-21-14)

[FE\\_STOP\\_FRIF](#page-21-12) [FE\\_HALT](#page-21-13)

[FE\\_DEM\\_SYNC\\_LOSS](#page-21-15) [FE\\_STOP\\_FRIF](#page-21-12) [FE\\_NO\\_COM\\_IND](#page-21-14) [FE\\_CONFIG](#page-21-2) [FE\\_START](#page-21-6)

[startupCounter](#page-18-13) := 1

[FE\\_DEM\\_SYNC\\_LOSS](#page-21-15) [FE\\_STOP\\_FRIF](#page-21-12) [FE\\_CONFIG](#page-21-2) [FE\\_START](#page-21-6)

[startupCounter](#page-18-13) := 1

cancel [t\\_TrcvStdbyDelay](#page-20-3)

[FE\\_DEM\\_SYNC\\_LOSS\\_PASSED](#page-21-10)

[FE\\_FULL\\_COM\\_IND](#page-21-11)

[FE\\_TRCV\\_STANDBY](#page-21-16) [FE\\_CONFIG](#page-21-2)

[FE\\_TRCV\\_STANDBY](#page-21-16) [FE\\_CONFIG](#page-21-2)

start [t2](#page-20-4) start [t3](#page-20-2)

start [t2](#page-20-4) start [t3](#page-20-2)

[FE\\_CONFIG](#page-21-2)

cancel [t2](#page-20-4) cancel [t3](#page-20-2)

[FE\\_FULL\\_COM\\_IND](#page-21-11) cancel [t3](#page-20-2)

**Event [Condition] Actions**

[ [vPOC!](#page-8-9)State = Normal Active

∧ [vPOCSlotMode](#page-8-7) = AllSlots ∧ [reqComMode](#page-18-11) = [FullCom](#page-18-5)

[ [vPOC!](#page-8-9)State = Normal Active

∧ [vPOCSlotMode](#page-8-7) 6= AllSlots ∧ [reqComMode](#page-18-11) = [FullCom](#page-18-5)

∧ ¬ [vPOCFreeze](#page-8-10)

∧ ¬ [vPOCFreeze](#page-8-10)

[FrSM\\_RequestComMode\(](#page-36-2)) [ [reqComMode](#page-18-11) = [NoCom](#page-18-3)

[FrSM\\_RequestComMode\(](#page-36-2)) [ [reqComMode](#page-18-11) = [NoCom](#page-18-3)

∧ [reqComMode](#page-18-11) = [FullCom](#page-18-5) ∧ [\(FrSMCheckWakeupReason](#page-18-6) ∨ ¬ [FrSMIsWakeupEcu\)](#page-18-12)

∧ [reqComMode](#page-18-11) = [FullCom](#page-18-5) ∧ [\(FrSMCheckWakeupReason](#page-18-6) ∨ ¬ [FrSMIsWakeupEcu\)](#page-18-12)

[ [vPOC!](#page-8-9)State = Normal Active

∧ [vPOCSlotMode](#page-8-7) = AllSlots

[ [\(vPOC!](#page-8-9)State = Halt ∨ [vPOCFreeze\)](#page-8-10)

∧ [reqComMode](#page-18-11) = [FullCom](#page-18-5)

[t\\_TrcvStdbyDelay\[](#page-20-3)] [FE\\_TRCV\\_STANDBY](#page-21-16)

[\[reqComMode](#page-18-11) = [NoCom\]](#page-18-3) cancel [t1](#page-20-1)

5

27 of 76 Document ID 254: AUTOSAR\_CP\_SWS\_FlexRayStateManager

∧ ¬ [vPOCFreeze](#page-8-10)

[ [\(vPOC!](#page-8-9)State = Halt ∨ [vPOCFreeze\)](#page-8-10)

[ [\(vPOC!](#page-8-9)State = Halt ∨ [vPOCFreeze\)](#page-8-10)

]

]

]

]

]

]

]

]

**Transition**

T08

T108

T09a

T09b

T10a

T10b

T101

T11a

T11b

T12

[FE\\_TRCV\\_STANDBY](#page-21-16) [FE\\_CONFIG](#page-21-2) cancel [t3](#page-20-2) cancel [t1](#page-20-1)

[FE\\_HALT](#page-21-13) cancel [t3](#page-20-2)

[FE\\_START\\_FRIF](#page-21-8) [FE\\_FULL\\_COM\\_IND](#page-21-11) cancel [t3](#page-20-2)

[FE\\_START\\_FRIF](#page-21-8) cancel [t3](#page-20-2)

[FE\\_DEM\\_SYNC\\_LOSS](#page-21-15) [FE\\_STOP\\_FRIF](#page-21-12) [FE\\_NO\\_COM\\_IND](#page-21-14) start [t3](#page-20-2)

[FE\\_DEM\\_SYNC\\_LOSS](#page-21-15) [FE\\_STOP\\_FRIF](#page-21-12) start [t3](#page-20-2)

[wakeupType](#page-18-14) := [NoWakeup](#page-18-18)

[wakeupType](#page-18-14) := [SingleChannelWakeup](#page-18-15)

[wakeupType](#page-18-14) := [SingleChannelWakeup](#page-18-15)

[startupCounter](#page-18-13) := 1

[FE\\_DEM\\_SYNC\\_LOSS](#page-21-15) [FE\\_STOP\\_FRIF](#page-21-12) [FE\\_NO\\_COM\\_IND](#page-21-14) [FE\\_CONFIG](#page-21-2) [FE\\_WAKEUP](#page-21-1)

[startupCounter](#page-18-13) := 1

[FE\\_DEM\\_SYNC\\_LOSS](#page-21-15) [FE\\_STOP\\_FRIF](#page-21-12) [FE\\_CONFIG](#page-21-2) [FE\\_WAKEUP](#page-21-1)

[startupCounter](#page-18-13) := 1

[FE\\_CONFIG](#page-21-2)

[FE\\_START](#page-21-6)

start [t2](#page-20-4)

start [t1](#page-20-1) start [t3](#page-20-2)

start [t1](#page-20-1) start [t3](#page-20-2)

5

28 of 76 Document ID 254: AUTOSAR\_CP\_SWS\_FlexRayStateManager

[FE\\_DEM\\_SYNC\\_LOSS\\_PASSED](#page-21-10)

[FE\\_DEM\\_SYNC\\_LOSS\\_PASSED](#page-21-10)

[FE\\_DEM\\_SYNC\\_LOSS\\_PASSED](#page-21-10)

4

[\[reqComMode](#page-18-11) = [NoCom\]](#page-18-3) [FE\\_DEM\\_SYNC\\_LOSS\\_PASSED](#page-21-10)

**Event [Condition] Actions**

[FrSM\\_RequestComMode\(](#page-36-2)) [ [reqComMode](#page-18-11) = [NoCom](#page-18-3)

∧ ¬ [vPOCFreeze](#page-8-10)

∧ ¬ [vPOCFreeze](#page-8-10)

∧ ¬ [vPOCFreeze](#page-8-10)

∧ ¬ [vPOCFreeze](#page-8-10)

[ [vPOC!](#page-8-9)State = Normal Active

∧ [vPOCSlotMode](#page-8-7) = AllSlots

[ [vPOC!](#page-8-9)State = Normal Active

∧ [vPOCSlotMode](#page-8-7) 6= AllSlots

[ [vPOC!](#page-8-9)State = Normal Passive

[ [vPOC!](#page-8-9)State = Normal Passive

∧ [reqComMode](#page-18-11) = [FullCom](#page-18-5) ∧ [\(FrSMCheckWakeupReason](#page-18-6) ∨ ¬ [FrSMIsWakeupEcu\)](#page-18-12)

∧ [reqComMode](#page-18-11) = [FullCom](#page-18-5) ∧ ¬ [FrSMCheckWakeupReason](#page-18-6)

∧ [reqComMode](#page-18-11) = [FullCom](#page-18-5) ∧ ¬ [FrSMCheckWakeupReason](#page-18-6)

∧ [FrSMIsWakeupEcu](#page-18-12)

∧ [FrSMIsWakeupEcu](#page-18-12)

[ [\(vPOC!](#page-8-9)State = Halt ∨ [vPOCFreeze\)](#page-8-10)

[ [\(vPOC!](#page-8-9)State = Halt ∨ [vPOCFreeze\)](#page-8-10)

[ [\(vPOC!](#page-8-9)State = Halt ∨ [vPOCFreeze\)](#page-8-10)

**Transition**

T13

T14

T15

T115

T16a

T16b

T17

T20a

T20b

]

]

]

]

]

]

]

]

[wakeupType](#page-18-14) := [SingleChannelWakeup](#page-18-15)

[FE\\_CONFIG](#page-21-2) [FE\\_WAKEUP](#page-21-1)

start [t1](#page-20-1) start [t3](#page-20-2)

[startupCounter](#page-18-13) := 1

start [t\\_TrcvStdbyDelay](#page-20-3)

[FE\\_STARTUP\\_ERROR\\_IND](#page-21-18)

[startupCounter](#page-18-13) := 1

[FE\\_WAKEUP](#page-21-1) start [t1](#page-20-1) start [t3](#page-20-2)

[FE\\_SET\\_WU\\_CHANNEL\\_FORWARD](#page-21-5) [wakeupTransmitted](#page-18-10) := false [busTrafficDetected](#page-18-9) := false

[wakeupType](#page-18-14) := [DualChannelWakeupForward](#page-18-17)

4

[t3\[](#page-20-2)] [FE\\_DEM\\_STATUS\\_FAILED](#page-21-17)

[\[t3\\_IsNotActive\]](#page-19-12) [FE\\_STARTUP\\_ERROR\\_IND](#page-21-18)

[\[t3\\_IsNotActive\]](#page-19-12) [FE\\_STARTUP\\_ERROR\\_IND](#page-21-18)

[\[t3\\_IsNotActive\]](#page-19-12) [FE\\_STARTUP\\_ERROR\\_IND](#page-21-18)

**Event [Condition] Actions**

[ [\(vPOC!](#page-8-9)State = Halt ∨ [vPOCFreeze\)](#page-8-10)

[ [\(vPOC!](#page-8-9)State = Halt ∨ [vPOCFreeze\)](#page-8-10) ∧ ¬ [t\\_TrcvStdbyDelay\\_IsActive](#page-19-11)

∧ [reqComMode](#page-18-11) = [FullCom](#page-18-5) ∧ ¬ [FrSMCheckWakeupReason](#page-18-6)

∧ [FrSMIsWakeupEcu](#page-18-12)

[ [wakeupFinished](#page-20-6)

∧ [reqComMode](#page-18-11) = [FullCom](#page-18-5) ∧ [FrSMNumWakeupPatterns](#page-19-5) > 1 ∧ ( ¬ [wakeupTransmitted](#page-18-10) ∨ [busTrafficDetected](#page-18-9) ) ∧ [wakeupType](#page-18-14) = [DualChannelWakeup](#page-18-16)

[\[lowNumberOfColdstarters\]](#page-20-7)

[\[lowNumberOfColdstarters\]](#page-20-7)

Legend: ∧ AND start t: start timer t

ECU should first try to re-integrate without disturbing the cluster.

∨ OR cancel t: stop timer t

:= assignment [t1](#page-20-1) [. . . ] [t1](#page-20-1) has expired

first try to bring the FlexRay [CC](#page-8-2) to the startup state without allowing cold start.

¬ NOT [. . . ] guard condition for transition

Note: If synchronization is lost after [FullCom](#page-18-5) has been reached, the [FrSM](#page-8-1) module will

Rationale: The loss of synchronization may be a local problem of the ECU. Thus the

Note: If resynchronization cannot be achieved before [t2](#page-20-4) expires ([\[SWS\\_FrSM\\_00105\]](#page-24-1) T08 and T108), the same wakeup and startup procedure as for the initial synchroniza-

Note: If the startup of a FlexRay cluster is not successful (i.e. timer [t2](#page-20-4) expires), the [FrSM](#page-8-1) module will repeat the startup procedure depending on the value of the counter

29 of 76 Document ID 254: AUTOSAR\_CP\_SWS\_FlexRayStateManager

]

]

]

**Transition**

T20c

T21

T30

T31

T32

T33

T34

T40

T41

c

tion will be used.

[startupCounter](#page-18-13):

• If [startupCounter](#page-18-13) does not exceed the threshold [FrSMStartupRepeti](#page-19-10)[tionsWithWakeup](#page-19-10), the startup procedure will be repeated including the

• If [startupCounter](#page-18-13) exceeds the threshold [FrSMStartupRepetitionsWith-](#page-19-10)[Wakeup](#page-19-10) but does not exceed the threshold FrSMStartupRepetitions, the startup

Note: When the timer [t3](#page-20-2) expires, the [FrSM](#page-8-1) will report the production error FRSM\_E\_

Note: After timer [t3](#page-20-2) has expired, the [FrSM](#page-8-1) will call FrNm\_StartupError until either synchronisation has been achieved or [NoCom](#page-18-3) is requested ([\[SWS\\_FrSM\\_00105\]](#page-24-1) all

Note: When the counter [startupCounter](#page-18-13) exceeds the threshold FrSMStartupRepetitions, an ECU that has been configured as a coldstart node will stop performing coldstart attempts. However, if another ECU performs a coldstart, the ECU will join the

Note: If no threshold FrSMStartupRepetitions has been configured, an ECU that has been configured as a coldstart node will not stop performing coldstart attempts until

Rationale: If the RX path of a FlexRay [CC](#page-8-2) is faulty, an ECU performing a wakeup or coldstart could disturb the FlexRay communication as it will not be able to detect any collision. Thus, an unlimited number of coldstart attempts could lead to a continuous

**[SWS\_FrSM\_00149]** dWhen a call of a function of the [FrIf](#page-8-5) API returns a failure (e.g. E\_NOT\_OK), the [FrSM](#page-8-1) shall ignore this return value and continue with the transition.c

Rationale: When the [FrIf](#page-8-5) returns E\_NOT\_OK in a production environment, a production error has been reported to DEM. This will usually trigger the reinitialization of the

The [FrSM](#page-8-1) configuration tool reads the ECU configuration description of the [FrIf](#page-8-5) as the mapping of controllers to clusters is contained in the [FrIf](#page-8-5) configuration description.

Section "Error Handling" of the document [\[2\]](#page-9-4) "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it

30 of 76 Document ID 254: AUTOSAR\_CP\_SWS\_FlexRayStateManager

either synchronisation has been achieved or [NoCom](#page-18-3) is requested.

procedure will be repeated without wakeup.

wakeup.

CLUSTER\_STARTUP.

coldstart.

FlexRay stack.

transitions where t3 is cancelled).

disturbance of the FlexRay communication.

<span id="page-29-0"></span>**7.4 Configuration description**

<span id="page-29-1"></span>**7.5 Error Classification**

constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, the following section specifies particular errors arranged in

*Upstream requirements:* [SRS\\_BSW\\_00385,](#page-13-2) [SRS\\_BSW\\_00480,](#page-14-0) [SRS\\_BSW\\_00481,](#page-14-1) [SRS\\_BSW\\_-](#page-14-2)

*Type of error Related error code Error value*

31 of 76 Document ID 254: AUTOSAR\_CP\_SWS\_FlexRayStateManager

Invalid network handle parameter FRSM\_E\_INV\_HANDLE 0x02 FrSM module was not initialized FRSM\_E\_UNINIT 0x03 Invalid communication mode requested FRSM\_E\_INV\_MODE 0x04 Initialization failed FRSM\_INIT\_FAILED 0x05

FRSM\_E\_PARAM\_POINTER 0x01

<span id="page-30-2"></span>**[SWS\_FrSM\_91001] Definiton of development errors in module FrSM**

[00487](#page-14-2)

BSW modules.

development error.

<span id="page-30-1"></span>**7.5.2 Runtime Errors**

There are no runtime errors.

d

c

the respective subsections below.

Invalid pointer in parameter list. In case of this error, the API service shall return immediately without any further action, beside reporting this

<span id="page-30-0"></span>**7.5.1 Development Errors**

<span id="page-31-0"></span>**7.5.3 Production Errors**

d

c

d

Detection Criteria:

Detection Criteria:

<span id="page-31-1"></span>**7.5.3.1 FRSM\_E\_CLUSTER\_STARTUP**

Recommended DTC: Assigned by DEM

Time Required: FrSMDurationT3 Monitor Frequency Continuous MIL illumniation: Assigned by DEM

<span id="page-31-2"></span>**7.5.3.2 FRSM\_E\_CLUSTER\_SYNC\_LOSS**

Recommended DTC: Assigned by DEM

Secondary Parameters: None

Monitor Frequency Continuous

Error Name: FRSM\_E\_CLUSTER\_SYNC\_LOSS Short Description: FlexRay synchronization loss.

Time Required: Depends on FlexRay configuration.

Secondary Parameters: None

Error Name: FRSM\_E\_CLUSTER\_STARTUP Short Description: FlexRay cluster startup failure.

<span id="page-31-3"></span>**[SWS\_FrSM\_00300] Production Error definition for cluster startup failure**

Long Description: FlexRay controller has not reached the state normal active within the configured

Fail FlexRay controller has not reached the

Pass FlexRay controller has reached the

<span id="page-31-6"></span>Fail FlexRay controller has lost

Pass FlexRay controller has reached the

<span id="page-31-5"></span>time after FlexRay startup.

<span id="page-31-4"></span>**[SWS\_FrSM\_00301] Production Error definition for synchronization loss** *Upstream requirements:* [SRS\\_BSW\\_00385,](#page-13-2) [SRS\\_BSW\\_00386,](#page-13-3) [SRS\\_BSW\\_00458](#page-14-3)

Long Description: FlexRay controller has lost synchronization after successful startup.

5

32 of 76 Document ID 254: AUTOSAR\_CP\_SWS\_FlexRayStateManager

*Upstream requirements:* [SRS\\_BSW\\_00385,](#page-13-2) [SRS\\_BSW\\_00386,](#page-13-3) [SRS\\_BSW\\_00458](#page-14-3)

AUTOSAR CP R24-11

state normal active within the time t3

synchronization after it has reached

state normal active or the request for FlexRay communication has been

state normal active.

released.

state normal active

4

33 of 76 Document ID 254: AUTOSAR\_CP\_SWS\_FlexRayStateManager

MIL illumniation: Assigned by DEM

<span id="page-32-0"></span>**7.5.4 Extended Production Errors**

There are no extended production errors.

c

<span id="page-33-0"></span>**8 API specification**

In this chapter all types included from the following files are listed.

*Module Header File Imported Type* ComM Rte\_ComM\_Type.h [ComM\\_ModeType](#page-18-2) Comtype ComStack\_Types.h NetworkHandleType Dem Rte\_Dem\_Type.h Dem\_EventIdType

FrIf FrIf.h FrIf\_StateTransitionType FrTrcv Fr\_GeneralTypes.h FrTrcv\_TrcvModeType

Std Std\_Types.h Std\_ReturnType

**[SWS\_FrSM\_00095] Definition of imported datatypes of module FrSM** d

Rte\_Dem\_Type.h Dem\_EventStatusType Fr\_GeneralTypes.h Fr\_ChannelType Fr\_GeneralTypes.h Fr\_ErrorModeType Fr\_GeneralTypes.h Fr\_POCStateType Fr\_GeneralTypes.h Fr\_POCStatusType Fr\_GeneralTypes.h Fr\_SlotModeType Fr\_GeneralTypes.h Fr\_StartupStateType

Fr\_GeneralTypes.h Fr\_WakeupStatusType

Std\_Types.h Std\_VersionInfoType

**[SWS\_FrSM\_00198] Definition of datatype FrSM\_ConfigType** d

*Description* This type contains the implementation-specific post build time configuration structure that is for Fr

34 of 76 Document ID 254: AUTOSAR\_CP\_SWS\_FlexRayStateManager

Fr\_GeneralTypes.h FrTrcv\_TrcvWUReasonType

<span id="page-33-1"></span>**8.1 Imported types**

Fr

c

c

<span id="page-33-2"></span>**8.2 Type definitions**

<span id="page-33-3"></span>**8.2.1 FrSM\_ConfigType**

*Kind* Structure

*Available via* FrSM.h

*Name* FrSM\_ConfigType

<span id="page-33-4"></span>SM\_Init.

<span id="page-34-0"></span>**8.2.2 FrSM\_BswM\_StateType**

*Name* FrSM\_BswM\_StateType

*Kind* Enumeration

*Range*

**[SWS\_FrSM\_00199] Definition of datatype FrSM\_BswM\_StateType** d

FRSM\_BSWM\_READY 0x00 –

FRSM\_BSWM\_STARTUP 0x02 –

FRSM\_BSWM\_WAKEUP 0x04 –

FRSM\_BSWM\_HALT\_REQ 0x06 –

FRSM\_BSWM\_ONLINE 0x0A –

0x01 –

0x03 –

0x05 –

0x07 –

0x08 –

0x09 –

0x0B –

0x0C –

0x0D –

0x0E –

0x0F –

*Description* This type defines the states that are reported to the BswM using BswM\_FrSM\_CurrentState.

35 of 76 Document ID 254: AUTOSAR\_CP\_SWS\_FlexRayStateManager

FRSM\_BSWM\_READY\_ ECU\_PASSIVE

FRSM\_BSWM\_STARTUP\_

FRSM\_BSWM\_WAKEUP\_

FRSM\_BSWM\_HALT\_ REQ\_ECU\_PASSIVE

FRSM\_BSWM\_KEYSLOT\_

FRSM\_BSWM\_KEYSLOT\_ ONLY\_ECU\_PASSIVE

FRSM\_BSWM\_ONLINE\_

FRSM\_BSWM\_ONLINE\_

FRSM\_BSWM\_ONLINE\_ PASSIVE\_ECU\_PASSIVE

FRSM\_LOW\_NUMBER\_ OF\_COLDSTARTERS

FRSM\_LOW\_NUMBER\_ OF\_COLDSTARTERS\_ ECU\_PASSIVE

This is a list of functions provided for upper layer modules.

ECU\_PASSIVE

PASSIVE

*Available via* FrSM.h

<span id="page-34-1"></span>**8.3 Function definitions**

c

ECU\_PASSIVE

ECU\_PASSIVE

ONLY

<span id="page-35-0"></span>**8.3.1 FrSM\_Init**

*Service Name* FrSM\_Init

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* FrSM.h

<span id="page-35-1"></span>**[SWS\_FrSM\_00126]**

<span id="page-35-3"></span>**[SWS\_FrSM\_00127]**

<span id="page-35-4"></span>**[SWS\_FrSM\_00128]**

*Upstream requirements:* [SRS\\_BSW\\_00438](#page-14-4)

tions to check for proper module initialization.c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void FrSM\_Init (

)

*Description* Initializes the FlexRay State Manager.

*Upstream requirements:* [SRS\\_BSW\\_00438,](#page-14-4) [SRS\\_BSW\\_00101](#page-13-7)

*Upstream requirements:* [SRS\\_BSW\\_00438,](#page-14-4) [SRS\\_BSW\\_00483](#page-14-7)

able subsequent API calls to access the configuration data.c

d

c

<span id="page-35-2"></span>**[SWS\_FrSM\_00013] Definition of API function FrSM\_Init**

*Upstream requirements:* [SRS\\_BSW\\_00405,](#page-13-4) [SRS\\_BSW\\_00438,](#page-14-4) [SRS\\_BSW\\_00310,](#page-13-5) [SRS\\_BSW\\_-](#page-13-6) [00358,](#page-13-6) [SRS\\_BSW\\_00460,](#page-14-5) [SRS\\_BSW\\_00485](#page-14-6)

dThe [FrSM\\_Init](#page-35-5) function shall initialize the state machines for all FlexRay clusters

dThe [FrSM\\_Init](#page-35-5) function shall internally store the configuration data address to en-

dIf development error detection is enabled (FrSMDevErrorDetect is ON), the [FrSM\\_-](#page-35-5) [Init](#page-35-5) function shall remember internally the successful initialization for other API func-

36 of 76 Document ID 254: AUTOSAR\_CP\_SWS\_FlexRayStateManager

<span id="page-35-5"></span>[const FrSM\\_ConfigType\\*](#page-33-4) FrSM\_ConfigPtr

*Parameters (in)* FrSM\_ConfigPtr Pointer to a selected configuration structure

and set them into the state [FRSM\\_READY](#page-16-1), i.e. perform transition T00.c

<span id="page-36-0"></span>**8.3.2 FrSM\_RequestComMode**

*Service Name* FrSM\_RequestComMode

*Service ID [hex]* 0x02

*Parameters (inout)* None *Parameters (out)* None

*Available via* FrSM.h

quested communication mode.c

*Parameters (in)*

[reqComMode](#page-18-11).

FlexRay cycle.

*Sync/Async* Asynchronous

)

*Reentrancy* Reentrant for different FlexRay clusters

cluster.

d

c

[00484](#page-14-9)

*Syntax* Std\_ReturnType FrSM\_RequestComMode (

*Return value* Std\_ReturnType E\_OK: Request accepted

processing the state machine of the corresponding cluster.

<span id="page-36-1"></span>**[SWS\_FrSM\_00020] Definition of API function FrSM\_RequestComMode**

<span id="page-36-2"></span>NetworkHandleType NetworkHandle,

[ComM\\_ModeType](#page-18-2) ComM\_Mode

*Upstream requirements:* [SRS\\_BSW\\_00310,](#page-13-5) [SRS\\_BSW\\_00460,](#page-14-5) [SRS\\_BSW\\_00461,](#page-14-8) [SRS\\_BSW\\_-](#page-14-9)

*Description* This API function is used by the ComM to startup or shutdown the communication on a FlexRay

**[SWS\_FrSM\_00021]** dThe [FrSM\\_RequestComMode](#page-36-2) function shall store the re-

The next activation of the [FrSM\\_MainFunction](#page-42-5) will then process this request when

Note, that the state machine definition in [Section](#page-15-2) [7.2](#page-15-2) refers to this stored request as

<span id="page-36-3"></span>**[SWS\_FrSM\_00022]** dIf NoCom is requested after FullCom has been reached (i.e. when the [FrSM](#page-8-1) state machine of the corresponding cluster is in state [FRSM\\_ON-](#page-16-5)[LINE](#page-16-5), [FRSM\\_KEYSLOT\\_ONLY](#page-16-7), [FRSM\\_LOW\\_NUMBER\\_OF\\_COLDSTARTERS](#page-16-8) or [FRSM\\_-](#page-16-6) [ONLINE\\_PASSIVE](#page-16-6)), the [FrSM\\_RequestComMode](#page-36-2) function shall immediately process

Rationale of [\[SWS\\_FrSM\\_00022\]](#page-36-3): This shall ensure that the NoCom request will stop the participation of the ECU in the FlexRay communication at the end of the current

37 of 76 Document ID 254: AUTOSAR\_CP\_SWS\_FlexRayStateManager

the corresponding transition of the state machine (see [\[SWS\\_FrSM\\_00093\]](#page-24-0)).c

NetworkHandle This parameter identifies the FlexRay cluster for which a communication mode is requested.

ComM\_Mode This parameter holds the requested communication mode.

E\_NOT\_OK: Request not accepted

<span id="page-37-3"></span>**[SWS\_FrSM\_00141]**

<span id="page-37-0"></span>**[SWS\_FrSM\_00018]**

<span id="page-37-1"></span>**[SWS\_FrSM\_00019]**

<span id="page-37-2"></span>**[SWS\_FrSM\_00061]**

return E\_NOT\_OK.c

E\_NOT\_OK.c

NOT\_OK.c

*Upstream requirements:* [SRS\\_BSW\\_00350](#page-13-8)

*Upstream requirements:* [SRS\\_BSW\\_00350](#page-13-8)

*Upstream requirements:* [SRS\\_BSW\\_00406,](#page-13-11) [SRS\\_BSW\\_00350](#page-13-8)

error code FRSM\_E\_INV\_MODE.c

dIf ComM\_Mode has the value COMM\_SILENT\_COMMUNICATION, the [FrSM](#page-8-1) shall not store the requested communication mode and return E\_NOT\_OK. In case development error detection is enabled, the [FrSM](#page-8-1) shall additionally raise the development

dIf development error detection is enabled and the parameter NetworkHandle has an invalid value, the [FrSM\\_RequestComMode](#page-36-2) function shall raise the development error code FRSM\_E\_INV\_HANDLE and the [FrSM\\_RequestComMode](#page-36-2) function shall return

dIf development error detection is enabled and the parameter ComM\_Mode has an invalid value, the [FrSM\\_RequestComMode](#page-36-2) function shall raise the development error code FRSM\_E\_INV\_MODE and the [FrSM\\_RequestComMode](#page-36-2) function shall return E\_

dIf development error detection is enabled and the [FrSM](#page-8-1) module has not been initialized using [FrSM\\_Init](#page-35-5), the [FrSM\\_RequestComMode](#page-36-2) function shall raise the development error code FRSM\_E\_UNINIT and the function [FrSM\\_RequestComMode](#page-36-2) shall

38 of 76 Document ID 254: AUTOSAR\_CP\_SWS\_FlexRayStateManager

*Upstream requirements:* [SRS\\_BSW\\_00369,](#page-13-9) [SRS\\_BSW\\_00323,](#page-13-10) [SRS\\_BSW\\_00350](#page-13-8)

E\_NOT\_OK: Request was not accepted as the FrSM has not been

<span id="page-38-0"></span>**8.3.3 FrSM\_GetCurrentComMode**

*Service Name* FrSM\_GetCurrentComMode

)

*Reentrancy* Reentrant for different FlexRay clusters

cluster.

*Upstream requirements:* [SRS\\_BSW\\_00483](#page-14-7)

*Service ID [hex]* 0x03

*Parameters (inout)* None

*Available via* FrSM.h

*Sync/Async* Synchronous

d

c

location.c

as follows:

c

<span id="page-38-2"></span>**[SWS\_FrSM\_00026]**

[00484](#page-14-9)

*Syntax* Std\_ReturnType FrSM\_GetCurrentComMode (

*Parameters (in)* NetworkHandle Handle of communication network

*Return value* Std\_ReturnType E\_OK: Request accepted

<span id="page-38-1"></span>**[SWS\_FrSM\_00024] Definition of API function FrSM\_GetCurrentComMode**

<span id="page-38-3"></span>NetworkHandleType NetworkHandle, [ComM\\_ModeType\\*](#page-18-2) ComM\_ModePtr

*Upstream requirements:* [SRS\\_BSW\\_00310,](#page-13-5) [SRS\\_BSW\\_00460,](#page-14-5) [SRS\\_BSW\\_00461,](#page-14-8) [SRS\\_BSW\\_-](#page-14-9)

*Parameters (out)* ComM\_ModePtr Pointer to the memory location where the current communication

*Description* This API function can be used to determine the current communication mode of a FlexRay

**[SWS\_FrSM\_00025]** dThe [FrSM\\_GetCurrentComMode](#page-38-3) function shall write the current communication mode of the corresponding FlexRay cluster into the given memory

dThe [FrSM\\_GetCurrentComMode](#page-38-3) function shall determine the communication mode

communication mode is COMM\_FULL\_COMMUNICATION.

• If the [FrSM](#page-8-1) state machine for the FlexRay cluster determined by NetworkHandle is in state [FRSM\\_ONLINE](#page-16-5) or [FRSM\\_LOW\\_NUMBER\\_OF\\_COLDSTARTERS](#page-16-8), the

• In any other case, the communication mode is COMM\_NO\_COMMUNICATION.

39 of 76 Document ID 254: AUTOSAR\_CP\_SWS\_FlexRayStateManager

mode shall be stored

initialized using FrSM\_Init.

<span id="page-39-3"></span>**[SWS\_FrSM\_00027]**

return E\_NOT\_OK.c

<span id="page-39-2"></span>**[SWS\_FrSM\_00028]**

shall return E\_NOT\_OK.c

tion shall return E\_NOT\_OK.c

<span id="page-39-0"></span>**8.3.4 FrSM\_GetVersionInfo**

*Service Name* FrSM\_GetVersionInfo

*Service ID [hex]* 0x04

*Return value* None

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

d

<span id="page-39-4"></span>**[SWS\_FrSM\_00060]**

*Upstream requirements:* [SRS\\_BSW\\_00350](#page-13-8)

dIf development error detection is enabled and the parameter NetworkHandle has an invalid value, the [FrSM\\_GetCurrentComMode](#page-38-3) function shall raise the development error code FRSM\_E\_INV\_HANDLE and the [FrSM\\_GetCurrentComMode](#page-38-3) function shall

dIf development error detection is enabled and the parameter ComM\_ModePtr equals NULL\_PTR, the [FrSM\\_GetCurrentComMode](#page-38-3) function shall raise the development error code FRSM\_E\_PARAM\_POINTER and the [FrSM\\_GetCurrentComMode](#page-38-3) function

dIf development error detection is enabled and the [FrSM](#page-8-1) module has not been initialized using [FrSM\\_Init](#page-35-5), the [FrSM\\_GetCurrentComMode](#page-38-3) function shall raise the development error code FRSM\_E\_UNINIT and the [FrSM\\_GetCurrentComMode](#page-38-3) func-

*Upstream requirements:* [SRS\\_BSW\\_00407,](#page-13-12) [SRS\\_BSW\\_00310,](#page-13-5) [SRS\\_BSW\\_00460,](#page-14-5) [SRS\\_BSW\\_-](#page-14-10)

*Parameters (out)* versioninfo Pointer to where to store the version information of this module.

5

40 of 76 Document ID 254: AUTOSAR\_CP\_SWS\_FlexRayStateManager

*Upstream requirements:* [SRS\\_BSW\\_00369,](#page-13-9) [SRS\\_BSW\\_00323,](#page-13-10) [SRS\\_BSW\\_00350](#page-13-8)

<span id="page-39-1"></span>**[SWS\_FrSM\_00029] Definition of API function FrSM\_GetVersionInfo**

Std\_VersionInfoType\* versioninfo

*Upstream requirements:* [SRS\\_BSW\\_00406,](#page-13-11) [SRS\\_BSW\\_00350](#page-13-8)

[00482](#page-14-10)

*Syntax* void FrSM\_GetVersionInfo (

)

4 *Description* This service returns the version information of this module. The version information includes:

This function shall be pre compile time configurable On/Off by the configuration parameter:

Hint: If source code for caller and callee of this function is available this function should be

communication mode is requested.

E\_NOT\_OK: Request not accepted

realized as a macro. The macro should be defined in the modules header file.

• Vendor specific version numbers (BSW00407).

• Module Id • Vendor Id

*Available via* FrSM.h

<span id="page-40-0"></span>**8.3.5 FrSM\_AllSlots**

*Service Name* FrSM\_AllSlots

*Sync/Async* Asynchronous

*Service ID [hex]* 0x05

*Parameters (inout)* None *Parameters (out)* None

*Available via* FrSM.h

*Syntax* Std\_ReturnType FrSM\_AllSlots (

*Reentrancy* Reentrant for different FlexRay clusters

*Return value* Std\_ReturnType E\_OK: Request accepted

OK, otherwise [FrSM\\_AllSlots](#page-40-2) shall return E\_NOT\_OK.c

*Description* This API function can be used to leave the KeySlotOnlyMode.

figurable ON/OFF by the configuration parameter FrSMAllSlotsSupportc

)

c

d

c

FRSM\_VERSION\_INFO\_API

<span id="page-40-1"></span>**[SWS\_FrSM\_00172] Definition of API function FrSM\_AllSlots**

*Upstream requirements:* [SRS\\_BSW\\_00310,](#page-13-5) [SRS\\_BSW\\_00460,](#page-14-5) [SRS\\_BSW\\_00484](#page-14-9)

<span id="page-40-2"></span>NetworkHandleType NetworkHandle

*Parameters (in)* NetworkHandle This parameter identifies the FlexRay cluster for which a

**[SWS\_FrSM\_00197]** dThe [FrSM\\_AllSlots](#page-40-2) function shall be pre compile time con-

**[SWS\_FrSM\_00171]** dThe [FrSM\\_AllSlots](#page-40-2) function shall call FrIf\_AllSlots for each controller of the FlexRay cluster. It shall return E\_OK if each of these calls returned E\_

41 of 76 Document ID 254: AUTOSAR\_CP\_SWS\_FlexRayStateManager

<span id="page-41-2"></span>**[SWS\_FrSM\_00168]**

<span id="page-41-3"></span>**[SWS\_FrSM\_00169]**

<span id="page-41-0"></span>**8.3.6 FrSM\_SetEcuPassive**

*Service Name* FrSM\_SetEcuPassive

*Service ID [hex]* 0x06

*Parameters (inout)* None *Parameters (out)* None

*Available via* FrSM.h

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

)

*Syntax* Std\_ReturnType FrSM\_SetEcuPassive (

<span id="page-41-4"></span>boolean FrSM\_Passive

*Return value* Std\_ReturnType E\_OK: Request accepted

OK.c

d

c

[ACTIVE](#page-17-0).c

*Upstream requirements:* [SRS\\_BSW\\_00369,](#page-13-9) [SRS\\_BSW\\_00323,](#page-13-10) [SRS\\_BSW\\_00350](#page-13-8)

<span id="page-41-1"></span>**[SWS\_FrSM\_00174] Definition of API function FrSM\_SetEcuPassive** *Upstream requirements:* [SRS\\_BSW\\_00310,](#page-13-5) [SRS\\_BSW\\_00460,](#page-14-5) [SRS\\_BSW\\_00484](#page-14-9)

*Parameters (in)* FrSM\_Passive This parameter determines whether all FlexRay clusters are set

*Description* This API function can be used to set all FlexRay clusters of the ECU to a receive only mode.

**[SWS\_FrSM\_00177]** dThe [FrSM\\_SetEcuPassive](#page-41-4) function shall set the state of all [FrSM](#page-8-1) state machines to [FRSM\\_ECU\\_PASSIVE](#page-17-1) if the parameter FrSM\_Passive evaluates to true, otherwise it shall set the state of all [FrSM](#page-8-1) state machines to [FRSM\\_ECU\\_-](#page-17-0)

42 of 76 Document ID 254: AUTOSAR\_CP\_SWS\_FlexRayStateManager

to passive, i.e. receive only.

E\_NOT\_OK: Request not accepted

*Upstream requirements:* [SRS\\_BSW\\_00406,](#page-13-11) [SRS\\_BSW\\_00350](#page-13-8)

dIf development error detection is enabled and the parameter NetworkHandle has an invalid value, the [FrSM\\_AllSlots](#page-40-2) function shall raise the development error code FRSM\_E\_INV\_HANDLE and the [FrSM\\_AllSlots](#page-40-2) function shall return E\_NOT\_OK.c

dIf development error detection is enabled and the [FrSM](#page-8-1) module has not been initialized using [FrSM\\_Init](#page-35-5), the [FrSM\\_AllSlots](#page-40-2) function shall raise the development error code FRSM\_E\_UNINIT and the [FrSM\\_AllSlots](#page-40-2) function shall return E\_NOT\_

**[SWS\_FrSM\_00178]** dIf the state machine of a FlexRay cluster is not in state [FRSM\\_-](#page-16-1) [READY](#page-16-1) (i.e. the transceivers of the FlexRay cluster are not in standby mode), the

dIf development error detection is enabled and the [FrSM](#page-8-1) module has not been initialized using [FrSM\\_Init](#page-35-5), the [FrSM\\_SetEcuPassive](#page-41-4) function shall raise the development error code FRSM\_E\_UNINIT and the [FrSM\\_SetEcuPassive](#page-41-4) function shall

The [FrSM](#page-8-1) does not provide any call-back API services to other BSW modules.

These functions are directly called by Basic Software Scheduler. The following functions shall have no return value and no parameter. All functions shall be non reentrant.

<span id="page-42-4"></span>**[SWS\_FrSM\_00118] Definition of scheduled function FrSM\_MainFunction\_<Fr**

**[SWS\_FrSM\_00047]** dThe [FrSM\\_MainFunction](#page-42-5) shall determine the [POC](#page-8-3) status of

43 of 76 Document ID 254: AUTOSAR\_CP\_SWS\_FlexRayStateManager

all FlexRay [CC](#page-8-2) that are connected to the corresponding FlexRay cluster.c

function shall execute [FE\\_TRCV\\_NORMAL](#page-21-3) for this cluster.c

*Upstream requirements:* [SRS\\_BSW\\_00406,](#page-13-11) [SRS\\_BSW\\_00350](#page-13-8)

<span id="page-42-2"></span>**8.5.1 FrSM\_MainFunction\_<FrSMCluster.ShortName>**

*Service Name* FrSM\_MainFunction\_<FrSMCluster.ShortName>

<span id="page-42-5"></span>void )

*Syntax* void FrSM\_MainFunction\_<FrSMCluster.ShortName> (

<span id="page-42-3"></span>**[SWS\_FrSM\_00179]**

return E\_NOT\_OK.c

<span id="page-42-0"></span>**8.4 Callback notifications**

<span id="page-42-1"></span>**8.5 Scheduled functions**

**SMCluster.ShortName>**

*Service ID [hex]* 0x80 *Description* –

*Available via* SchM\_FrSM.h

d

c

*Upstream requirements:* [SRS\\_BSW\\_00373](#page-13-13)

This document is based on the assumption that there is always a unique [POC](#page-8-3) state for

**[SWS\_FrSM\_00192]** dIf the optional configuration parameter FrSMMinNumberOfColdstarter is configured, the [FrSM\\_MainFunction](#page-42-5) shall determine the number startup

**[SWS\_FrSM\_00048]** dAfter determining the [POC](#page-8-3) status and optionally the number of startup frames, the [FrSM\\_MainFunction](#page-42-5) shall process the state machine of the cor-

Note: The [FrSM\\_MainFunction](#page-42-5) shall be called cyclically with a cycle time that is

Rationale: The [FrSM\\_MainFunction](#page-42-5) should be called at least once per FlexRay cycle. As the [POC](#page-8-3) status only changes once per cycle, multiple invocations per Flex

Note: After FullCom has been reached, the invocation of the [FrSM\\_MainFunction](#page-42-5) can optionally be synchronized to the FlexRay global time to ensure that the [FrSM\\_-](#page-42-5) [MainFunction](#page-42-5) is activated once per FlexRay cycle. However, this is outside of the

Note: In case of very short FlexRay cycle times the [FrSM\\_MainFunction](#page-42-5) can optionally be called with a cycle time that is larger than the FlexRay cycle time. However, this is outside of the scope of this specification as it can lead to increased startup time and

dIf the FrSM module has not been initialized using FrSM\_Init, the [FrSM\\_MainFunc](#page-42-5)[tion](#page-42-5) function shall shall return immediately without performing any functionality and

Note: This section defines all interfaces, which are required to fulfill the core function-

44 of 76 Document ID 254: AUTOSAR\_CP\_SWS\_FlexRayStateManager

In this chapter all interfaces required from other modules are listed.

every FlexRay cluster (see Limitations in [Section](#page-10-1) [4.1\)](#page-10-1).

frames by calling FrIf\_GetNumOfStartupFrames.c

shorter than or equal to the FlexRay cycle duration.

responding cluster.c

Ray cycle have no benefit.

scope of this specification.

<span id="page-43-2"></span>**[SWS\_FrSM\_00181]**

without raising any errors.c

<span id="page-43-0"></span>**8.6 Expected interfaces**

<span id="page-43-1"></span>**8.6.1 Mandatory interfaces**

ality of the module.

to undetected [POC](#page-8-3) status changes.

*Upstream requirements:* [SRS\\_BSW\\_00450](#page-14-11)

corresponding Bus State Manager. ComM shall propagate the indicated state to the users with

FrTrcv\_ClearTransceiverWakeup(). The enum value

FrTrcv\_GetTransceiverWUReason(). The enum value "FR\_CHANNEL\_AB" shall not be used.

FrTrcv\_SetTransceiverMode(). The enum value "FR\_CHANNEL\_AB" shall not be used.

status information to the Dem. BSW modules calling Dem\_SetEventStatus can safely ignore the return value. This API will be available only if ({Dem/Dem ConfigSet/DemEventParameter/DemEvent ReportingType} == STANDARD\_REPORTING)

"FR\_CHANNEL\_AB" shall not be used.

means of the RTE and BswM.

Coldstart().

POCStatus().

Communication().

Communication().

WUP().

**[SWS\_FrSM\_00096] Definition of mandatory interfaces required by module FrSM**

BswM\_FrSM\_CurrentState BswM\_FrSM.h Function called by FrSM to indicate its current state.

FrIf\_AllowColdstart FrIf.h Wraps the FlexRay Driver API function Fr\_Allow

FrIf\_GetPOCStatus FrIf.h Wraps the FlexRay Driver API function Fr\_Get

FrIf\_HaltCommunication FrIf.h Wraps the FlexRay Driver API function Fr\_Halt

FrIf\_SendWUP FrIf.h Wraps the FlexRay Driver API function Fr\_Send

FrIf\_SetTransceiverMode FrIf.h Wraps the FlexRay Transceiver Driver API function

FrIf\_StartCommunication FrIf.h Wraps the FlexRay Driver API function Fr\_Start

This section defines all interfaces, which are required to fulfill an optional functionality

**[SWS\_FrSM\_00097] Definition of optional interfaces requested by module FrSM**

Dem\_SetEventStatus Dem.h Called by SW-Cs or BSW modules to report monitor

FrIf\_AllSlots FrIf.h Wraps the FlexRay Driver API function Fr\_AllSlots 5

45 of 76 Document ID 254: AUTOSAR\_CP\_SWS\_FlexRayStateManager

Det\_ReportError Det.h Service to report development errors.

*API Function Header File Description*

FrIf\_SetState FrIf.h Requests FrIf state machine transition.

FrIf\_GetTransceiverWUReason FrIf.h Wraps the FlexRay Transceiver Driver API function

FrIf\_ClearTransceiverWakeup FrIf.h Wraps the FlexRay Transceiver Driver API function

ComM\_BusSM\_ModeIndication ComM.h Indication of the actual bus mode by the

*API Function Header File Description*

FrIf\_ControllerInit FrIf.h Initialized a FlexRay CC.

d

c

d

<span id="page-44-0"></span>**8.6.2 Optional interfaces**

of the module.

OfStartupFrames and gets a list of the current number of startup frames seen on the cluster. See

WakeupRxStatus and gets the wakeup received information from the FlexRay controller.

synchronization of the FlexRay cluster could not be

variable vStartupPairs of [12] for details.

WakeupChannel(). The enum value "FR\_ CHANNEL\_AB" shall not be used.

achieved.

SyncLossErrorStatus true: ECU lost synchronization to the FlexRay cluster. false: ECU

synchronization to the FlexRay cluster.

can synchronize to the FlexRay cluster or request for full communication has been released after the ECU lost its

4

FrIf\_GetNumOfStartupFrames FrIf.h Wraps the FlexRay Driver API function Fr\_GetNum

FrIf\_GetWakeupRxStatus FrIf.h Wraps the FlexRay Driver API function Fr\_Get

FrIf\_SetWakeupChannel FrIf.h Wraps the FlexRay Driver API function Fr\_Set

In this section, all interfaces are listed where the target function could be configured. The target function is usually a callback function. The names of this kind of interfaces

**[SWS\_FrSM\_00190] Definition of configurable interface <Cdd>\_SyncLossError**

5

46 of 76 Document ID 254: AUTOSAR\_CP\_SWS\_FlexRayStateManager

NetworkHandleType NetworkHandle, boolean SyncLossErrorStatus

FrNm\_StartupError FrNm.h This function is called by the FrSM when

*API Function Header File Description*

c

**Indication** d

<span id="page-45-0"></span>**8.6.3 Configurable interfaces**

are not fixed because they are configurable.

<span id="page-45-1"></span>**8.6.3.1 <Cdd>\_SyncLossErrorIndication**

*Service Name* <Cdd>\_SyncLossErrorIndication

)

*Reentrancy* Reentrant for different FlexRay clusters

*Sync/Async* Synchronous

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Syntax* void <Cdd>\_SyncLossErrorIndication (

*Parameters (in)* NetworkHandle Handle of FlexRay cluster

4 *Description* This function is called with parameter SyncLossErrorStatus = true when the ECU loses its

The name of this function can be configured using the configuration parameter FrSM SyncLossErrorIndicationName (see [Section](#page-59-1) [10.2.3\)](#page-59-1). The [FrSM](#page-8-1) will call this function when the ECU looses its synchronization to the FlexRay cluster, after it could synchronize to the FlexRay cluster or when the FullCom request is released after the ECU lost

47 of 76 Document ID 254: AUTOSAR\_CP\_SWS\_FlexRayStateManager

cluster.

its synchronization to the FlexRay cluster.

[FrSM](#page-8-1) does not provide any service interfaces.

<span id="page-46-0"></span>**8.7 Service Interfaces**

*Available via* FrSM\_Externals.h

c

synchronization to the FlexRay cluster. The function is called with parameter SyncLossError Status = false either when the ECU can synchronize to the FlexRay cluster or when the request for full communication has been released after the ECU lost its synchronization to the FlexRay

«module» FrIf (from FrIf)

<span id="page-47-0"></span>**9 Sequence diagrams**

«module» EcuM (from EcuM\_fix)

«module» ComM (from ComM)

FrSm\_Init::FrSm\_Init (FrSM\_ConfigPtr)

«module» FrSM (from FrSM)

FrIf\_Init::FrIf\_Init(ConfigPtr)

**Figure 9.1: Initialization**

48 of 76 Document ID 254: AUTOSAR\_CP\_SWS\_FlexRayStateManager

<span id="page-47-1"></span>**9.1 Initialization**

«module» FrSM (from FrSM)

loop for all CtrlIdx of CC assigned to cluster

TrcvWUReasonPtr)

loop for all CtrlIdx of CC assigned to cluster

FrIf\_GetWakeupRxStatus(CtrlIdx)

FRTRCV\_WU\_POWER\_ON

FrIf\_GetTransceiverWUReason(CtlIdx, CHnlIdx,

0, 0

FrIf\_SetTransceiverMode(CtrlIdx, ChnIdx, FRTRCV\_TRCVMODE\_NORMAL)

loop for all CtrlIdx of CC assigned to cluster

FrIf\_SendWUP(CtrlIdx)

loop for all CtrlIdx of CC assigned to cluster

FrIf\_GetPOCStatus(CtrlIdx, POCStatusPtr)

FR\_POCSTATE\_WAKEUP

<span id="page-48-0"></span>**9.2 Single Channel Wakeup**

«module» BswM (from BswM)

«module» SchM (from SchM)

FrSM\_RequestComMode(NetworkHandle, COMM\_FULL\_COM)

«module» Dem (from Dem)

FrSM\_MainFunction\_<FrSMCluster.ShortName>

loop

-

-

 

**Figure 9.2: continued on next page**

49 of 76 Document ID 254: AUTOSAR\_CP\_SWS\_FlexRayStateManager

FrSM\_MainFunction\_<FrSMCluster.ShortName>

BswM\_FrSM\_CurrentState(FRSM\_WAKEUP)

«module» ComM (from ComM) AUTOSAR CP R24-11

«module» FrIf (from FrIf)

-

 

 

«module» FrSM (from FrSM)

alt FrSmIsColdstartEcu

BswM\_FrSM\_CurrentState(FRSM\_STARTUP)

Dem\_SetEventStatus (FRSM\_E\_CLUSTER\_STARTUP, PASSED)

**Figure 9.3: Transition from no communication to full communication for the case of an**

50 of 76 Document ID 254: AUTOSAR\_CP\_SWS\_FlexRayStateManager

BswM\_FrSM\_CurrentState(FRSM\_ONLINE)

ComM\_BusSM\_ModeIndication(NetworkHandle, COMM\_FULL\_COM)

**ECU that has a local wakeup reason.**

FrSM\_MainFunction\_<FrSMCluster.ShortName>

FrSM\_MainFunction\_<FrSMCluster.ShortName>

«module» Dem (from Dem)

FrSM\_MainFunction\_<FrSMCluster.ShortName>

 

 

loop for all CtrlIdx of CC assigned to cluster

FR\_POCSTATE\_READY

FrIf\_GetPOCStatus(CtrlIdx, POCStatusPtr)

loop for all CtrlIdx of CC assigned to cluster

FrIf\_StartCommunication(CtrlIdx)

loop for all CtrlIdx of CC assigned to cluster

FrIf\_AllowColdstart(CtrlIdx)

loop for all CtrlIdx of CC assigned to cluster

loop for all CtrlIdx of CC assigned to cluster

FrIf\_SetState(CtrlIdx, FRIF\_GOTO\_ONLINE)

FR\_POCSTATE\_NORMAL\_ACTIVE FrIf\_GetPOCStatus(CtrlIdx, POCStatusPtr)

FR\_POCSTATE\_STARTUP FrIf\_GetPOCStatus(CtrlIdx, POCStatusPtr)

«module» ComM (from ComM)

«module» BswM (from BswM)

«module» SchM (from SchM)

loop

AUTOSAR CP R24-11

«module» FrSM (from FrSM)

loop for all CtrlIdx of CC assigned to cluster

TrcvWUReasonPtr)

loop for all CtrlIdx of CC assigned to cluster

FrIf\_SetTransceiverMode(CtrlIdx, ChnlIdx, FRTRCV\_TRCVMODE\_NORMAL)

FrIf\_GetWakeupRxStatus(CtrlIdx)

FRTRCV\_WU\_BY\_BUS()

FrIf\_GetTransceiverWUReason(CtrlIdx, ChnlIdx,

loop for all CtrlIdx of CC assigned to cluster

FrIf\_StartCommunication(CtrlIdx)

loop for all CtrlIdx of CC assigned to cluster

FrIf\_AllowColdstart(CtrlIdx)

alt FrSmIsColdstartEcu

FrSM\_MainFunction\_<FrSMCluster.ShortName>()

-

BswM\_FrSM\_CurrentState(FRSM\_STARTUP)

 - 

**Figure 9.4: continued on next page**

51 of 76 Document ID 254: AUTOSAR\_CP\_SWS\_FlexRayStateManager

<span id="page-50-0"></span>**9.3 Single Channel Passive Startup**

«module» SchM (from SchM)

FrSM\_RequestComMode(NetworkHandle, COMM\_FULL\_COM)

«module» BswM (from BswM)

«module» ComM (from ComM) AUTOSAR CP R24-11

«module» ComM (from ComM)

«module» BswM (from BswM)

«module» SchM (from SchM)

loop

«module» Dem (from Dem)

 

FrSM\_MainFunction\_<FrSMCluster.ShortName>

FrSM\_MainFunction\_<FrSMCluster.ShortName>

BswM\_FrSM\_CurrentState(FRSM\_ONLINE)

ComM\_BusSM\_ModeIndication(NetworkHandle, COMM\_FULL\_COM)

**ECU that has been woken up by bus.**

«module» FrSM (from FrSM)

 

Dem\_SetEventStatus

**Figure 9.5: Transition from no communication to full communication for the case of an**

52 of 76 Document ID 254: AUTOSAR\_CP\_SWS\_FlexRayStateManager

(FRSM\_E\_CLUSTER\_STARTUP, PASSED)

loop for all CtrlIdx of CC assigned to cluster

FrIf\_GetPOCStatus(CtrlIdx, POCStatusPtr)

FR\_POCSTATE\_STARTUP

loop for all CtrlIdx of CC assigned to cluster

FR\_POCSTATE\_NORMAL\_ACTIVE FrIf\_GetPOCStatus(CtrlIdx, POCStatusPtr)

FrIf\_SetState(CtrlIdx, FRIF\_GOTO\_ONLINE)

AUTOSAR CP R24-11

FRTRCV\_WU\_POWER\_ON

FrIf\_GetTransceiverWUReason(CtrlIdx, CHANNEL\_A, TrcvWUReasonPtr)

FrIf\_GetTransceiverWUReason(CtrlIdx, CHANNEL\_B, TrcvWUReasonPtr)

FrIf\_GetPOCStatus(CtrlIdx, POCStatusPtr)

FR\_POCSTATE\_WAKEUP

FR\_POCSTATE\_READY

FrIf\_GetPOCStatus(CtrlIdx, POCStatusPtr)

FrIf\_SendWUP(CtrlIdx)

CHANNEL\_A)

CHANNEL\_B,

CHANNEL\_A,

FrIf\_SetWakeupChannel(CtrlIdx,

FrIf\_SetTransceiverMode(CtrlIdx,

FrIf\_SetTransceiverMode(CtrlIdx,

FRTRCV\_WU\_POWER\_ON

FRTRCV\_TRCVMODE\_NORMAL)

FRTRCV\_TRCVMODE\_NORMAL)

«module» FrSM

FrSM\_MainFunction\_<FrSMCluster.ShortName>

<span id="page-52-0"></span>**9.4 Dual Channel Wakeup**

- 

«module» BswM

«module» SchM

FrSM\_RequestComMode(NetworkHandle, COMM\_FULL\_COM)

loop

BswM\_FrSM\_CurrentState(Network, FRSM\_WAKEUP)

BswM\_FrSM\_CurrentState(Network, FRSM\_STARTUP)

**Figure 9.6: continued on next page**

53 of 76 Document ID 254: AUTOSAR\_CP\_SWS\_FlexRayStateManager

FrSM\_MainFunction\_<FrSMCluster.ShortName>

FrSM\_MainFunction\_<FrSMCluster.ShortName>

FrSM\_MainFunction\_<FrSMCluster.ShortName>

FrSM\_MainFunction\_<FrSMCluster.ShortName>

FrSM\_MainFunction\_<FrSMCluster.ShortName>

 \$

«module» ComM

AUTOSAR CP R24-11

 ! " "

# ! 

 ! #

«module» FrIf

FR\_POCSTATE\_STARTEUP

FrIf\_GetPOCStatus(CtrlIdx, POCStatusPtr)

0, 0

FrIf\_GetWakeupRxStatus(CtrlIdx)

FR\_POCSTATE\_STARTUP

FrIf\_GetPOCStatus(CtrlIdx, POCStatusPtr)

FrIf\_AllowColdstart(CtrlIdx)

0, 1 FrIf\_GetWakeupRxStatus(CtrlIdx)

FrIf\_SetState(ClstIdx, FRIF\_GOTO\_ONLINE)

FR\_POCSTATE\_NORMAL\_ACTIVE

FrIf\_GetPOCStatus(CtrlIdx, FrIf\_POCStatusPtr)

«module» FrSM

«module» Dem

FrSM\_MainFunction\_<FrSMCluster.ShortName>

 

FrSM\_MainFunction\_<FrSMCluster.ShortName>

FrSM\_MainFunction\_<FrSMCluster.ShortName>

FrSM\_MainFunction\_<FrSMCluster.ShortName>

FrSM\_MainFunction\_<FrSMCluster.ShortName>

Dem\_SetEventStatus(FRSM\_E\_CLUSTER\_STARTUP,

PASSED)

FrSM\_MainFunction\_<FrSMCluster.ShortName>

**Figure 9.7: Transition from no communication to full communication for the case of a**

54 of 76 Document ID 254: AUTOSAR\_CP\_SWS\_FlexRayStateManager

BswM\_FrSM\_CurrentState(Network, FRSM\_ONLINE)

 

«module» ComM

«module» BswM

«module» SchM

ComM\_BusSM\_ModeIndication(NetworkHandle, COMM\_FULL\_COM)

**dual channel ECU with a local wakeup reason.**

loop

AUTOSAR CP R24-11

«module» FrIf

> 

 

FrIf\_GetTransceiverWUReason(CtrlIdx, CHANNEL\_B, TrcvWUReasonPtr)

FrIf\_GetTransceiverWUReason(CtrlIdx, CHANNEL\_A, TrcvWUReasonPtr)

FrIf\_SetTransceiverMode(CtrlIdx,

FRTRCV\_WU\_POWER\_ON

FRTRCV\_TRCVMODE\_NORMAL)

FrIf\_SetTransceiverMode(CtrlIdx,

FRTRCV\_TRCVMODE\_NORMAL)

FRTRCV\_WU\_BY\_BUS

FrIf\_SendWUP(CtrlIdx)

FrIf\_GetPOCStatus(CtrlIdx, POCStatusPtr)

FR\_POCSTATE\_WAKEUP

CHANNEL\_B)

CHANNEL\_A,

CHANNEL\_B,

FrIf\_SetWakeupChannel(CtrlIdx,

«module» FrSM

FrSM\_MainFunction\_<FrSMCluster.ShortName>

<span id="page-54-0"></span>**9.5 Dual Channel Wakeup Forward**

- 

«module» BswM

«module» SchM

FrSM\_RequestComMode(NetworkHandle, COMM\_FULL\_COM)

loop

BswM\_FrSM\_CurrentState(Network, FRSM\_WAKEUP)

 %

**Figure 9.8: continued on next page**

55 of 76 Document ID 254: AUTOSAR\_CP\_SWS\_FlexRayStateManager

FrSM\_MainFunction\_<FrSMCluster.ShortName>

FrSM\_MainFunction\_<FrSMCluster.ShortName>

FrSM\_MainFunction\_<FrSMCluster.ShortName>

«module» ComM

AUTOSAR CP R24-11

«module» FrIf

 ! "

! 

 

 ! 

#\$-

!

#\$-

FrIf\_SetState(CtrlIdx, FRIF\_GOTO\_ONLINE)

FrIf\_GetPOCStatus(CtrlIdx, POCStatusPtr)

FrIf\_GetPOCStatus(CtrlIdx, POCStatusPtr)

FR\_POCSTATE\_STARTUP

FR\_POCSTATE\_NORMAL\_ACTIVE

FrIf\_AllowColdstart(CtrlIdx)

FrIf\_StartCommunication(CtrlIdx)

FrIf\_GetPOCStatus(CtrlIdx, POCStatusPtr)

FR\_POCSTATE\_READY

«module» ComM (from ComM)

«module» BswM (from BswM)

«module» SchM (from SchM)

loop

ComM\_BusSM\_ModeIndication(NetworkHandle, COM\_FULL\_COM)

**dual channel that has been woken up by bus.**

BswM\_FrSM\_CurrentState(FRSM\_ONLINE)

«module» Dem (from Dem)

 

FrSM\_MainFunction\_<FrSMCluster.ShortName>

FrSM\_MainFunction\_<FrSMCluster.ShortName>

FrSM\_MainFunction\_<FrSMCluster.ShortName>

BswM\_FrSM\_CurrentState(FRSM\_STARTUP)

 

Dem\_SetEventStatus

**Figure 9.9: Transition from no communication to full communication for the case of a**

56 of 76 Document ID 254: AUTOSAR\_CP\_SWS\_FlexRayStateManager

(FRSM\_E\_CLUSTER\_STARTUP, PASSED)

«module» FrSM (from FrSM) AUTOSAR CP R24-11

«module» FrSM

loop for all CtrlIdx of CC assigned to cluster

loop for all CtrlIdx of CC assigned to cluster

FrIf\_GetPOCStatus(CtrlIdx, POCStatusPtr)

FR\_POCSTATE\_NORMAL\_ACTIVE, SlotMode=FR\_SLOTMODE\_KEYSLOT

> FrIf\_SetState(ClstIdx, FRIF\_GOTO\_ONLINE)

FrIf\_GetPOCStatus(CtrlIdx, POCStatusPtr)

FR\_POCSTATE\_STARTUP

loop for all CtrlIdx of CC assigned to cluster

loop for all CtrlIdx of CC assigned to cluster

FR\_POCSTATE\_NORMAL\_ACTIVE, SlotMode=FR\_SLOTMODE\_ALL

FrIf\_GetPOCStatus(CtrlIdx, POCStatusPtr)

FrIf\_AllSlots(CtrlIdx)

<span id="page-56-0"></span>**9.6 Key Slot Only Mode**

 

 

 

# 

!"

ComM\_BusSM\_ModeIndication(NetworkHandle, COMM\_FULL\_COM)

«module» BswM

«module» SchM

 

FrSm\_AllSlots(NetworkHandle)

BswM\_FrSM\_CurrentState(FRSM\_ONLINE)

**Figure 9.10: Startup in case of Key Slot Only Mode is Enabled**

57 of 76 Document ID 254: AUTOSAR\_CP\_SWS\_FlexRayStateManager

BswM\_FrSM\_CurrentState(FRSM\_ONLINE\_KEYSLOT\_ONLY)

 

 

 

FrSM\_MainFunction\_<FrSMCluster.ShortName>

Dem\_SetEventStatus(FRSM\_E\_CLUSTER\_STARTUP,

FrSM\_MainFunction\_<FrSMCluster.ShortName>

 

 

PASSED)

loop

«module» Dem

FrSM\_MainFunction\_<FrSMCluster.ShortName>

«module» ComM

AUTOSAR CP R24-11

«module» FrIf

 

FrIf\_SetTransceiverMode(FrIf\_CtrlIdx, FrIf\_ChnlIdx, STANDBY)

FrIf\_GetPOCStatus(CtrlIdx, FrIf\_POCStatusPtr)

FrIf\_ControllerInit(FrIf\_CtrlIdx)

 

«module» FrSM (from FrSM)

BswM\_FrSM\_CurrentState(HALT\_REQ)

BswM\_FrSM\_CurrentState(READY)

<span id="page-57-0"></span>**9.7 Transition from full communication to no communication**

ComM\_BusSM\_ModeIndication(BusHandle, COMM\_NO\_COM)

FrSM\_RequestComMode(BusHandle, COMM\_NO\_COM)

E\_OK

«module» SchM (from SchM)

«module» BswM (from BswM)

FrSM\_MainFunction\_<FrSMCluster.ShortName>

**Figure 9.11: Transition from FullCom to NoCom**

58 of 76 Document ID 254: AUTOSAR\_CP\_SWS\_FlexRayStateManager

«module» ComM (from ComM) AUTOSAR CP R24-11

FrIf\_SetState(CtrlIdx, FRIF\_GOTO\_OFFLINE)

FrIf\_HaltCommunication(CtrlIdx)

<span id="page-58-0"></span>**10 Configuration specification**

FlexRay State Manager.

SWS BSW General].

<span id="page-58-4"></span>**[SWS\_FrSM\_00064]**

<span id="page-58-5"></span>**[SWS\_FrSM\_00065]**

<span id="page-58-3"></span>**10.2.1 FrSM**

system configuration time.c

<span id="page-58-1"></span>**10.1 How to read this chapter**

*Upstream requirements:* [SRS\\_BSW\\_00159](#page-13-14)

*Upstream requirements:* [SRS\\_BSW\\_00167](#page-13-15)

<span id="page-58-6"></span>**Module Name** FrSM

**Post-Build Variant Support** true

<span id="page-58-2"></span>**10.2 Containers and configuration parameters**

dThe [FrSM](#page-8-1) module shall support tool based configuration.c

**[ECUC\_FrSM\_00174] Definition of EcucModuleDef FrSM** d

**Description** Configuration of the FlexRay State Manager

of the parameters describe Chapter [7](#page-15-0) and Chapter [8.](#page-33-0)

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-58-1) describes fundamentals.

Chapter [10.2](#page-58-2) specifies the structure (containers) and the parameters of the module

Chapter [10.3](#page-73-0) specifies published information of the module FlexRay State Manager.

For details refer to the chapter 10.1 "Introduction to configuration specification" in [\[2,](#page-9-4)

The following chapters summarize all configuration parameters. The detailed meanings

dThe configuration tool shall check the consistency of the configuration parameters at

**Supported Config Variants** VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

59 of 76 Document ID 254: AUTOSAR\_CP\_SWS\_FlexRayStateManager

FrSMCluster: EcucParamConfContainerDef

upperMultiplicity = \*

FlexRay cluster may consist of more than one controller per

**Included Containers**

FrSM: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

<span id="page-59-0"></span>**10.2.2 FrSMConfig**

**Configuration Parameters**

**No Included Parameters**

<span id="page-59-1"></span>**10.2.3 FrSMGeneral**

**Included Containers**

c

**Container Name** FrSMConfig **Parent Container** [FrSM](#page-58-6)

c

**Container Name Multiplicity Scope / Dependency**

+container

[FrSMConfig](#page-59-2) 1 This container comprises the cluster specific configuration of the

[FrSMGeneral](#page-60-0) 1 This container contains the general configuration parameters of

FrSMGeneral: EcucParamConfContainerDef

upperMultiplicity = 1 lowerMultiplicity = 1

FlexRay State Manager.

lowerMultiplicity = 1 +container FrSMConfig: EcucParamConfContainerDef +subContainer

**Figure 10.1: FlexRay State Manager Configuration**

**[ECUC\_FrSM\_00146] Definition of EcucParamConfContainerDef FrSMConfig** d

**Description** This container comprises the cluster specific configuration of the FlexRay State

[FrSMCluster](#page-62-1) 1..\* This container specifies a FlexRay cluster and all related data. A

ECU.

**[ECUC\_FrSM\_00107] Definition of EcucParamConfContainerDef FrSMGeneral** d

60 of 76 Document ID 254: AUTOSAR\_CP\_SWS\_FlexRayStateManager

<span id="page-59-2"></span>Manager.

**Container Name Multiplicity Scope / Dependency**

the FlexRay State Manager.

**Container Name** FrSMGeneral **Parent Container** [FrSM](#page-58-6)

**Parameter Name** FrSMAllSlotsSupport **Parent Container** [FrSMGeneral](#page-60-0)

**Type** EcucBooleanParamDef

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** FrSMDevErrorDetect **Parent Container** [FrSMGeneral](#page-60-0)

**Multiplicity Configuration Class**

**Value Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

d

c

**Description** This container contains the general configuration parameters of the FlexRay State

<span id="page-60-2"></span>**[ECUC\_FrSM\_00172] Definition of EcucBooleanParamDef FrSMAllSlotsSupport**

<span id="page-60-1"></span>switching from key-slot/single-slot mode to all-slot mode.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Description** Configuration parameter to enable/disable FrSM support to enable/disable the

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Switches the development error detection and notification on or off.

<span id="page-60-4"></span>**[ECUC\_FrSM\_00066] Definition of EcucBooleanParamDef FrSMDevErrorDetect** d

<span id="page-60-3"></span>• true: detection and notification is enabled. • false: detection and notification is disabled. 5

61 of 76 Document ID 254: AUTOSAR\_CP\_SWS\_FlexRayStateManager

<span id="page-60-0"></span>Manager.

**Parameter Name Multiplicity ECUC ID**

[FrSMAllSlotsSupport](#page-60-1) 0..1 [\[ECUC\\_FrSM\\_00172\]](#page-60-2) [FrSMDevErrorDetect](#page-60-3) 1 [\[ECUC\\_FrSM\\_00066\]](#page-60-4) [FrSMSyncLossErrorIndicationName](#page-61-0) 0..1 [\[ECUC\\_FrSM\\_00167\]](#page-61-1) [FrSMVersionInfoApi](#page-61-2) 1 [\[ECUC\\_FrSM\\_00108\]](#page-61-3)

4

**Link time** –

**Post-build time** –

<span id="page-61-1"></span>**[ECUC\_FrSM\_00167] Definition of EcucFunctionNameDef FrSMSyncLossError**

**Description** Name of <Cdd>\_SyncLossErrorIndication function that shall be called on loss of

**Post-build time** –

<span id="page-61-2"></span>**Post-build time** –

<span id="page-61-3"></span>**[ECUC\_FrSM\_00108] Definition of EcucBooleanParamDef FrSMVersionInfoApi** d

<span id="page-61-0"></span>synchronization. If this parameter is omitted no indication shall take place.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

VARIANT-POST-BUILD

VARIANT-POST-BUILD

**Pre-compile time** X All Variants

**Multiplicity** 1

**Value Configuration Class**

**IndicationName** d

c

c

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [FrSMGeneral](#page-60-0)

**Scope / Dependency** scope: local

**Parameter Name** FrSMVersionInfoApi **Parent Container** [FrSMGeneral](#page-60-0)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** false **Post-Build Variant Value** false

**Description** Enables and disables the version info API

**Value Configuration Class Pre-compile time** X All Variants

**Link time** –

5

62 of 76 Document ID 254: AUTOSAR\_CP\_SWS\_FlexRayStateManager

**Type** EcucFunctionNameDef

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Type** EcucBooleanParamDef

**Parameter Name** FrSMSyncLossErrorIndicationName

4

+parameter

+parameter

+parameter

<span id="page-62-1"></span>**Figure 10.2: FrSMGeneral Container**

**[ECUC\_FrSM\_00067] Definition of EcucParamConfContainerDef FrSMCluster** d

**Description** This container specifies a FlexRay cluster and all related data. A FlexRay cluster may consist of more than one controller per ECU.

5

63 of 76 Document ID 254: AUTOSAR\_CP\_SWS\_FlexRayStateManager

**Parameter Name Multiplicity ECUC ID**

[FrSMCheckWakeupReason](#page-63-0) 1 [\[ECUC\\_FrSM\\_00001\]](#page-63-1) [FrSMDelayStartupWithoutWakeup](#page-63-2) 1 [\[ECUC\\_FrSM\\_00166\]](#page-63-3) [FrSMDurationT1](#page-64-0) 1 [\[ECUC\\_FrSM\\_00102\]](#page-64-1) [FrSMDurationT2](#page-64-2) 1 [\[ECUC\\_FrSM\\_00089\]](#page-64-3) [FrSMDurationT3](#page-65-0) 1 [\[ECUC\\_FrSM\\_00162\]](#page-65-1) [FrSMDurationT4](#page-65-2) 1 [\[ECUC\\_FrSM\\_00173\]](#page-65-3) [FrSMIsColdstartEcu](#page-66-0) 1 [\[ECUC\\_FrSM\\_00068\]](#page-66-1) [FrSMIsWakeupEcu](#page-66-2) 1 [\[ECUC\\_FrSM\\_00109\]](#page-66-3) [FrSMMainFunctionCycleTime](#page-66-4) 1 [\[ECUC\\_FrSM\\_00115\]](#page-66-5)

+parameter

FrSMDevErrorDetect: EcucBooleanParamDef defaultValue = false

FrSMVersionInfoApi: EcucBooleanParamDef defaultValue = false

FrSMSyncLossErrorIndicationName: EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = 1

> FrSMAllSlotsSupport: EcucBooleanParamDef lowerMultiplicity = 0 upperMultiplicity = 1

**Post-build time** –

FrSMGeneral: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

**Scope / Dependency** scope: local

<span id="page-62-0"></span>**10.2.4 FrSMCluster**

**Configuration Parameters**

**Included Parameters**

**Container Name** FrSMCluster **Parent Container** [FrSMConfig](#page-59-2)

c

4

<span id="page-63-1"></span>**[ECUC\_FrSM\_00001] Definition of EcucBooleanParamDef FrSMCheckWakeup**

**Description** If FrSMCheckWakeupReason is true, the FrSM will check the wakeup reason in order

the FrSM will always try to perform a wakeup.

<span id="page-63-3"></span>**[ECUC\_FrSM\_00166] Definition of EcucBooleanParamDef FrSMDelayStartup**

**Description** If true, timer t1 shall be started instead of immediately calling FrIf\_AllowColdstart in

<span id="page-63-2"></span>5

64 of 76 Document ID 254: AUTOSAR\_CP\_SWS\_FlexRayStateManager

case of a startup without wakeup.

0..1 Container for the references to DemEventParameter elements

to skip the wakeup in case of wakeup by bus. If FrSMCheckWakeupReason is false,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

which shall be invoked using the API Dem\_SetEventStatus in case the corresponding error occurs. The EventId is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and

<span id="page-63-0"></span>can be extended by vendor-specific error references.

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** FrSMCheckWakeupReason

**Type** EcucBooleanParamDef

**Parameter Name** FrSMDelayStartupWithoutWakeup

**Parent Container** [FrSMCluster](#page-62-1)

**Scope / Dependency** scope: local

**Parent Container** [FrSMCluster](#page-62-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

**WithoutWakeup** d

[FrSMMinNumberOfColdstarter](#page-67-0) 0..1 [\[ECUC\\_FrSM\\_00168\]](#page-67-1) [FrSMNumWakeupPatterns](#page-67-2) 1 [\[ECUC\\_FrSM\\_00165\]](#page-67-3) [FrSMStartupRepetitions](#page-68-0) 0..1 [\[ECUC\\_FrSM\\_00069\]](#page-68-1) [FrSMStartupRepetitionsWithWakeup](#page-68-2) 0..1 [\[ECUC\\_FrSM\\_00094\]](#page-68-3) [FrSMTrcvStdbyDelay](#page-69-0) 0..1 [\[ECUC\\_FrSM\\_00170\]](#page-69-1) [FrSMComMNetworkHandleRef](#page-69-2) 1 [\[ECUC\\_FrSM\\_00070\]](#page-69-3) [FrSMFrIfClusterRef](#page-70-0) 1 [\[ECUC\\_FrSM\\_00116\]](#page-70-1)

**Included Parameters**

**Included Containers**

[Refs](#page-72-1)

c

c

**Reason** d

[FrSMClusterDemEventParameter](#page-72-1)

4

<span id="page-64-1"></span>**[ECUC\_FrSM\_00102] Definition of EcucFloatParamDef FrSMDurationT1** d

FunctionCycleTime).

parameter.

<span id="page-64-3"></span>**[ECUC\_FrSM\_00089] Definition of EcucFloatParamDef FrSMDurationT2** d

**Description** The duration of timer t2 in seconds. A value of 0 shall imply that the timer is not used.

5

65 of 76 Document ID 254: AUTOSAR\_CP\_SWS\_FlexRayStateManager

**Description** The duration of timer t1 in seconds. A value of 0 shall imply that the timer is not used.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-64-0"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-64-2"></span>The value of this parameter shall be larger than the value of FrSMDurationT1

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

dependency: FrSMMainFunctionCycleTime (As timers are checked during the call of Fr SM\_MainFunction, the effective timer duration will always be a multiple of FrSMMain

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** FrSMDurationT1 **Parent Container** [FrSMCluster](#page-62-1)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** [0 .. INF] **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** FrSMDurationT2 **Parent Container** [FrSMCluster](#page-62-1)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** [0 .. INF] **Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

c

c

**Type** EcucBooleanParamDef

dependency: FrSMMainFunctionCycleTime (As timers are checked during the call of Fr SM\_MainFunction, the effective timer duration will always be a multiple of FrSMMain

<span id="page-65-0"></span>value of FrSMDurationT1 parameter. A value of 0 shall imply that the timer is not used.

dependency: FrSMMainFunctionCycleTime (As timers are checked during the call of Fr SM\_MainFunction, the effective timer duration will always be a multiple of FrSMMain

4

<span id="page-65-1"></span>**[ECUC\_FrSM\_00162] Definition of EcucFloatParamDef FrSMDurationT3** d

**Description** The duration of timer t3 in seconds. The value of this parameter shall be larger than the

It shall only be possible to configure a value 0 if no FrNm is used.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

FunctionCycleTime).

<span id="page-65-2"></span>FunctionCycleTime).

<span id="page-65-3"></span>**[ECUC\_FrSM\_00173] Definition of EcucFloatParamDef FrSMDurationT4** d

**Description** The timer t4 ensures that a dual channel node will eventually clear its coldstart inhibit bit and become a leading coldstarter.

66 of 76 Document ID 254: AUTOSAR\_CP\_SWS\_FlexRayStateManager

**Scope / Dependency** scope: local

**Parameter Name** FrSMDurationT3 **Parent Container** [FrSMCluster](#page-62-1)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** [0 .. INF] **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** FrSMDurationT4 **Parent Container** [FrSMCluster](#page-62-1)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** [0 .. INF] **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

c

c

c

<span id="page-66-1"></span>**[ECUC\_FrSM\_00068] Definition of EcucBooleanParamDef FrSMIsColdstartEcu** d

<span id="page-66-0"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME,

VARIANT-POST-BUILD

**Description** True: The ECU is a coldstart node for this FlexRay cluster. False: The ECU is no coldstart node for this FlexRay cluster.

<span id="page-66-3"></span>**[ECUC\_FrSM\_00109] Definition of EcucBooleanParamDef FrSMIsWakeupEcu** d

**Description** True: FrSM shall perform a wakeup for this cluster. False: FrSM shall never perform a

<span id="page-66-5"></span>**[ECUC\_FrSM\_00115] Definition of EcucFloatParamDef FrSMMainFunctionCycle**

**Description** This parameter defines the cycle time in seconds of the periodic calling of FrSM main

5

67 of 76 Document ID 254: AUTOSAR\_CP\_SWS\_FlexRayStateManager

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-66-2"></span>wakeup for this FlexRay cluster.

**Parameter Name** FrSMIsColdstartEcu **Parent Container** [FrSMCluster](#page-62-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [FrSMCluster](#page-62-1)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Scope / Dependency** scope: local

**Parameter Name** FrSMIsWakeupEcu **Parent Container** [FrSMCluster](#page-62-1)

**Type** EcucBooleanParamDef

**Parameter Name** FrSMMainFunctionCycleTime

<span id="page-66-4"></span>function.

**Value Configuration Class**

c

c

**Time** d

4

<span id="page-67-1"></span>**[ECUC\_FrSM\_00168] Definition of EcucIntegerParamDef FrSMMinNumberOf**

**Description** This parameter defines the number of coldstarter that should not be underrun. If this

<span id="page-67-0"></span>parameter is not configured the mainfunction shall not check the number of startup

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

<span id="page-67-3"></span>**[ECUC\_FrSM\_00165] Definition of EcucIntegerParamDef FrSMNumWakeupPat-**

**Description** Maximum number of Wakeup Patterns the node may send before going to FRSM\_

5

68 of 76 Document ID 254: AUTOSAR\_CP\_SWS\_FlexRayStateManager

**Post-build time** –

**Scope / Dependency** scope: local

**Parent Container** [FrSMCluster](#page-62-1)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [FrSMCluster](#page-62-1)

**Range** 0 .. 65535

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

**Parameter Name** FrSMNumWakeupPatterns

**Type** EcucIntegerParamDef

<span id="page-67-2"></span>STARTUP.

**Parameter Name** FrSMMinNumberOfColdstarter

frames.

c

c

**terns** d

**Coldstarter** d

4

<span id="page-68-1"></span>**[ECUC\_FrSM\_00069] Definition of EcucIntegerParamDef FrSMStartupRepeti-**

**Description** The number of times an ECU may repeat the startup procedure for a FlexRay cluster.

<span id="page-68-3"></span>**[ECUC\_FrSM\_00094] Definition of EcucIntegerParamDef FrSMStartupRepeti-**

**Description** The number of times an ECU may repeat the startup procedure including a wakeup for

5

69 of 76 Document ID 254: AUTOSAR\_CP\_SWS\_FlexRayStateManager

<span id="page-68-0"></span>WakeupEcu is true.

dependency: A value greater than zero is required in case the parameter FrSMIs

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

dependency: This value must be greater or equal to FrSMStartupRepetitionsWith

**Scope / Dependency** scope: local

**Parameter Name** FrSMStartupRepetitions

**Type** EcucIntegerParamDef

**Parent Container** [FrSMCluster](#page-62-1)

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Parent Container** [FrSMCluster](#page-62-1)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Range** 0 .. 65535

Wakeup

**Parameter Name** FrSMStartupRepetitionsWithWakeup

<span id="page-68-2"></span>a FlexRay cluster.

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**tionsWithWakeup** d

c

c

**tions** d

4

<span id="page-69-1"></span>**[ECUC\_FrSM\_00170] Definition of EcucFloatParamDef FrSMTrcvStdbyDelay** d

**Description** The duration of timer t\_TrcvStdbyDelay in seconds. The granularity of this parameter shall be restricted to full FlexRay cycles (FrIfGdCycle). A value of 0 shall imply that the timer is not used.

dependency: FrSmMainFunctionCycleTime

<span id="page-69-3"></span>**[ECUC\_FrSM\_00070] Definition of EcucReferenceDef FrSMComMNetworkHandle**

**Description** Reference to the unique handle to identify one certain FlexRay network correspond to one of the network handles of the ComM configuration.

**Post-build time** –

70 of 76 Document ID 254: AUTOSAR\_CP\_SWS\_FlexRayStateManager

**Value Configuration Class**

c

c

c

**Ref** d

**Scope / Dependency** scope: local

**Parameter Name** FrSMTrcvStdbyDelay

**Type** EcucFloatParamDef

**Parent Container** [FrSMCluster](#page-62-1)

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** [0 .. INF] **Default value** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [FrSMCluster](#page-62-1)

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** FrSMComMNetworkHandleRef

**Type** Symbolic name reference to ComMChannel

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

<span id="page-69-0"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

<span id="page-69-2"></span>VARIANT-POST-BUILD

VARIANT-POST-BUILD

<span id="page-70-1"></span>**[ECUC\_FrSM\_00116] Definition of EcucReferenceDef FrSMFrIfClusterRef** d

be accessed via this reference.

**Post-build time** –

71 of 76 Document ID 254: AUTOSAR\_CP\_SWS\_FlexRayStateManager

**Description** References the cluster configuration in the FlexRay Interface configuration. Note that

<span id="page-70-0"></span>the assigned controllers and transceivers are defined in the FrIf configuration and can

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Parameter Name** FrSMFrIfClusterRef **Parent Container** [FrSMCluster](#page-62-1)

**Type** Symbolic name reference to FrIfCluster

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

c

FrSMIsWakeupEcu: EcucBooleanParamDef

FrSMStartupRepetitions: EcucIntegerParamDef

> ComMChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 256

FrSMDurationT2: EcucFloatParamDef

FrSMDurationT4: EcucFloatParamDef

FrIfCluster: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

FRSM\_E\_CLUSTER\_STARTUP: EcucReferenceDef

FRSM\_E\_CLUSTER\_SYNC\_LOSS: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 1 upperMultiplicity = 1 requiresSymbolicNameValue = true

> DemEventParameter: EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 1

+destination

FrSMTrcvStdbyDelay: EcucFloatParamDef

min = 0 lowerMultiplicity = 0 upperMultiplicity = 1

+destination

+reference

+reference

+parameter

+parameter

+parameter

min = 0 max = INF

min = 0 max = INF

+destination

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

+destination

FrSM: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

+parameter

+container

+parameter

FrSMIsColdstartEcu: EcucBooleanParamDef

FrSMMainFunctionCycleTime: EcucFloatParamDef

FrSMConfig: EcucParamConfContainerDef

FrSMStartupRepetitionsWithWakeup: EcucIntegerParamDef

FrSMComMNetworkHandleRef: EcucReferenceDef requiresSymbolicNameValue = true

> FrSMDurationT1: EcucFloatParamDef

> FrSMDurationT3: EcucFloatParamDef

FrSMFrIfClusterRef: EcucReferenceDef requiresSymbolicNameValue = true

FrSMClusterDemEventParameterRefs: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

> FrSMNumWakeupPatterns: EcucIntegerParamDef

FrSMMinNumberOfColdstarter: EcucIntegerParamDef

FrSMDelayStartupWithoutWakeup: EcucBooleanParamDef

**Figure 10.3: FrSMCluster Container**

72 of 76 Document ID 254: AUTOSAR\_CP\_SWS\_FlexRayStateManager

min = 0 max = 65535

+subContainer

+parameter

+parameter

+parameter

+parameter

+parameter

+reference

min = 0 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1

FrSMCheckWakeupReason: EcucBooleanParamDef

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = INF

+parameter

+parameter

+parameter

+reference

+parameter

+subContainer

min = 0 max = INF

min = 0 max = INF

FrSMCluster: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

<span id="page-72-0"></span>**10.2.5 FrSMClusterDemEventParameterRefs**

**Container Name** FrSMClusterDemEventParameterRefs

**Parameter Name** FRSM\_E\_CLUSTER\_STARTUP **Parent Container** [FrSMClusterDemEventParameterRefs](#page-72-1)

**DemEventParameterRefs** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**STARTUP** d

c

c

**Parent Container** [FrSMCluster](#page-62-1)

**[ECUC\_FrSM\_00163] Definition of EcucParamConfContainerDef FrSMCluster**

**Description** Container for the references to DemEventParameter elements which shall be invoked

<span id="page-72-3"></span>**[ECUC\_FrSM\_00164] Definition of EcucReferenceDef FRSM\_E\_CLUSTER\_**

**Description** Reference to the DemEventParameter which shall be issued when the error "FRSM\_E\_

**Post-build time** –

73 of 76 Document ID 254: AUTOSAR\_CP\_SWS\_FlexRayStateManager

be reported as DET error.

**Type** Symbolic name reference to DemEventParameter

vendor-specific error references.

[FRSM\\_E\\_CLUSTER\\_STARTUP](#page-72-2) 1 [\[ECUC\\_FrSM\\_00164\]](#page-72-3) [FRSM\\_E\\_CLUSTER\\_SYNC\\_LOSS](#page-73-1) 1 [\[ECUC\\_FrSM\\_00169\]](#page-73-2)

**Parameter Name Multiplicity ECUC ID**

<span id="page-72-1"></span>using the API Dem\_SetEventStatus in case the corresponding error occurs. The Event Id is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can be extended by

<span id="page-72-2"></span>CLUSTER\_STARTUP" has occurred. If the reference is not configured the error shall

VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

VARIANT-POST-BUILD

<span id="page-73-2"></span>**[ECUC\_FrSM\_00169] Definition of EcucReferenceDef FRSM\_E\_CLUSTER\_**

**Description** Reference to the DemEventParameter which shall be issued when the error "FRSM\_E\_

shall be reported as DET error.

**Post-build time** –

For details refer to the chapter 10.3 "Published Information" in SWS\_BSWGeneral.

74 of 76 Document ID 254: AUTOSAR\_CP\_SWS\_FlexRayStateManager

<span id="page-73-1"></span>CLUSTER\_SYNC\_LOSS" has occurred. If the reference is not configured the error

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Parameter Name** FRSM\_E\_CLUSTER\_SYNC\_LOSS **Parent Container** [FrSMClusterDemEventParameterRefs](#page-72-1)

**Type** Symbolic name reference to DemEventParameter

**SYNC\_LOSS** d

**Multiplicity** 1

**Value Configuration Class**

c

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-73-0"></span>**10.3 Published Information**

<span id="page-74-0"></span>**A Change history of AUTOSAR traceable items**

links in the document.

none

none

none

**TOSAR Release R24-11**

<span id="page-74-2"></span>**A.1.1 Added Specification Items in R24-11**

<span id="page-74-3"></span>**A.1.2 Changed Specification Items in R24-11**

<span id="page-74-4"></span>**A.1.3 Deleted Specification Items in R24-11**

Please note that the lists in this chapter also include traceable items that have been removed from the specification in a later version. These items do not appear as hyper-

<span id="page-74-1"></span>**A.1 Traceable item history of this document according to AU-**

75 of 76 Document ID 254: AUTOSAR\_CP\_SWS\_FlexRayStateManager

<span id="page-75-0"></span>**B Not applicable requirements**

*Upstream requirements:* SRS\_BSW\_00170, SRS\_BSW\_00419, SRS\_BSW\_00375, SRS\_BSW\_-

dThis specification item references requirements that are not applicable, because it is

dThis specification item references requirements that are not applicable, because

76 of 76 Document ID 254: AUTOSAR\_CP\_SWS\_FlexRayStateManager

no requirement against FrSM SWS or only against ECUC elements.c

*Upstream requirements:* SRS\_BSW\_00459, SRS\_BSW\_00494

CanNm does not have any service functionality.c

00416, SRS\_BSW\_00437, SRS\_BSW\_00168, SRS\_BSW\_00423, SRS\_BSW\_00425, SRS\_BSW\_00427, SRS\_BSW\_00428, SRS\_BSW\_- 00429, SRS\_BSW\_00432, SRS\_BSW\_00336, SRS\_BSW\_00422, SRS\_BSW\_00417, SRS\_BSW\_00161, SRS\_BSW\_00162, SRS\_BSW\_- 00005, SRS\_BSW\_00415, SRS\_BSW\_00164, SRS\_BSW\_00325, SRS\_BSW\_00413, SRS\_BSW\_00347, SRS\_BSW\_00314, SRS\_BSW\_- 00439, SRS\_BSW\_00449, SRS\_BSW\_00377, SRS\_BSW\_00359, SRS\_BSW\_00360, SRS\_BSW\_00440, SRS\_BSW\_00172, SRS\_BSW\_- 00312, SRS\_BSW\_00330, SRS\_BSW\_00331, SRS\_BSW\_00343, SRS\_BSW\_00345, SRS\_BSW\_00351, SRS\_BSW\_00357, SRS\_BSW\_- 00383, SRS\_BSW\_00384, SRS\_BSW\_00388, SRS\_BSW\_00389, SRS\_BSW\_00390, SRS\_BSW\_00392, SRS\_BSW\_00393, SRS\_BSW\_- 00394, SRS\_BSW\_00395, SRS\_BSW\_00396, SRS\_BSW\_00399, SRS\_BSW\_00401, SRS\_BSW\_00403, SRS\_BSW\_00448, SRS\_BSW\_- 00452, SRS\_BSW\_00453, SRS\_BSW\_00454, SRS\_BSW\_00456, SRS\_BSW\_00457, SRS\_BSW\_00462, SRS\_BSW\_00466, SRS\_BSW\_- 00469, SRS\_BSW\_00470, SRS\_BSW\_00471, SRS\_BSW\_00472, SRS\_BSW\_00478, SRS\_BSW\_00479, SRS\_BSW\_00486, SRS\_BSW\_- 00490, SRS\_BSW\_00491, SRS\_BSW\_00492, SRS\_BSW\_00493

**[SWS\_FrSM\_NA\_00186]**

**[SWS\_FrSM\_NA\_00001]**