Improved traceability

No content changes

Draft to published

Improved Error Handling Sections

 Updated Transitions T03 and T06 Changed Document Status from

Minor corrections / clarifications /

Minor corrections / clarifications /

Added wakeup forwarding for dual

channel FlexRay networks Minor corrections / clarifications /

Revised development error

Debugging support marked as

Minor corrections / clarifications /

editorial changes; for details please refer to the ChangeDocumentation

handling.

obsolete

editorial changes; for details please refer to the ChangeDocumentation

editorial changes; for details please refer to the ChangeDocumentation

editorial changes; for details please refer to the ChangeDocumentation

1 of 76 Document ID 254: AUTOSAR\_SWS\_FlexRayStateManager

**Document Change History**

**Document Title** Specification of FlexRay State

Manager

**Date Release Changed by Change Description**

Release Managament

Release Managament

Release Managament

Release Management

Release Management

Release Management

Release Management

Release Management

2022-11-24 R22-11 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R22-11

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 254

2021-11-25 R21-11 AUTOSAR

2020-11-30 R20-11 AUTOSAR

2019-11-28 R19-11 AUTOSAR

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

Changed development error

parameter. Editorial changes

Editorial changes

documentation

can be delayed Formal updates

be configured

transceiver wakeups

Channel Wakeup

wakeup.

Slot Mode

(Receive only)

FlexRay startup

Legal disclaimer revised

Legal disclaimer revised

Echo

checking of FrSM\_Init pointer

Removed Dual Channel Wakeup

NoCom requests in normal passive

Added immediate handling of

mode or key slot only mode

Removed chapter(s) on change

FlexRay Transceiver Mode Switch

Short term loss of synchronization is

monitored during normal operation. Revised production error handling.

The amount of wakeup patterns can

 Clearing the Coldstart Inhibit Mode can be delayed also for passive

Removed enabling and disabling of

Added support of FlexRay Dual

Added support of FlexRay Single

Added support of Passive Mode

Improved timeout supervision of

Number of startup frames can be

reported to DEM or DET.

**Document Change History**

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Administration

Administration

Administration

Administration

Administration

2014-10-31 4.2.1 AUTOSAR

2014-03-31 4.1.3 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2 of 76 Document ID 254: AUTOSAR\_SWS\_FlexRayStateManager

Chapter 8 API Spelling harmonized

Initial Release

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

2008-02-01 3.0.2 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

3 of 76 Document ID 254: AUTOSAR\_SWS\_FlexRayStateManager

**Disclaimer**

in writing from the publisher.

work.

4 of 76 Document ID 254: AUTOSAR\_SWS\_FlexRayStateManager

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the companies that have contributed to it shall not be liable for any use of the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission

The work has been developed for automotive applications only. It has neither been

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

this work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

<span id="page-6-0"></span>**1 Introduction and functional overview**

PDU Router

Driver for FlexRay Transceiver

I/O Drivers

DIO Driver

Services.

**µC**

AUTOSAR Basic Software module "FlexRay State Manager".

AUTOSAR COM FlexRay State

Diagnostic Com. Manager

This specification specifies the functionality, API and the configuration of the

In the AUTOSAR Layered Software Architecture, the FlexRay State Manager belongs to the Services Layer, or more precisely, to the Communication

Communication Services

Manager

7 of 76 Document ID 254: AUTOSAR\_SWS\_FlexRayStateManager

**Figure 1 Software Architecture Overview**

Internal FlexRay Controller

Communication Drivers

Driver for internal FlexRay Controller

FlexRay NM

Generic NM Interface

Communication Hardware Abstraction

FlexRay Interface

Driver for external FlexRay Controller

SPIHandlerDriver

<span id="page-7-0"></span>**2 Acronyms and abbreviations**

*Description:*

**AUTOSAR** Automotive Open System Architecture

**ComM** AUTOSAR Communication Manager **DCM** Diagnostic Communication Manager

**e.g.** [lat.] exempli gratia = [eng.] for example

**FrIf** FlexRay Interface (AUTOSAR BSW module)

**API** Application Program Interface

**CC** Communication Controller **CHI** Controller Host Interface

**Dem/DEM** Diagnostic Event Manager **Det/DET** Default Error Tracer

**ECU** Electronic Control Unit **EcuM** ECU State Manager **Fr** FlexRay Driver

**FrSM** FlexRay State Manager **FrTrcv** FlexRay Transceiver Driver **i.e.** [lat.] id est = [eng.] that is

**NM** Network Management **PDU** Protocol Data Unit

**RTE** Runtime Environment

**SchM** Schedule Manager

**WUP** Wake-Up Pattern

*Term: Description:*

**POC** Protocol Operation Control

**UML** Unified Modeling Language

structure.

**XML** Extensible markup language

actual POC status of the CC.

**Active wake-up** Wake-up caused by the ECU e.g. by a sensor.

due to an error condition.

**Id/ID** Identifier **N/A** Not applicable

**RX** Reception

**SW** Software **TX** Transmission

**BSW** Basic Software

*Acronym/ Abbrevation*

8 of 76 Document ID 254: AUTOSAR\_SWS\_FlexRayStateManager

**POCState** Actual CC internal state of the POC. This state might differ from vPOC!State in

**vPOC** Data structure provided from the CC to the host at the CHI, which contains the

**vPOC!SlotMode** vPOC!SlotMode denotes the SlotMode field that is part of the vPOC data

<span id="page-7-1"></span>**Passive wake-up** Wakeup caused by another ECU and propagated (e.g. by bus or wakeup-line) to the ECU currently in focus. **Remote wake-up** A [passive wake-up](#page-7-1) received by the FlexRay bus or wakeup-line.

**vPOC!Freeze** vPOC!Freeze denotes the Freeze bit that is part of the vPOC data structure. The

certain cases, e.g. after FREEZE command invocation (see [11] for details).

Freeze bit is used by the CC to indicate that the HALT state has been entered

<span id="page-8-0"></span>**3 Related documentation**

[1] List of Basic Software Modules AUTOSAR\_TR\_BSWModuleList.pdf

[2] Layered Software Architecture

AUTOSAR\_SRS\_BSWGeneral-pdf

[6] Requirements on FlexRay AUTOSAR\_SRS\_FlexRay.pdf

[7] Specification of FlexRay Interface AUTOSAR\_SWS\_FlexRayInterface.pdf

[8] Specification of FlexRay Driver AUTOSAR\_SWS\_FlexRayDriver.pdf

AUTOSAR\_SWS\_ComManager.pdf

<span id="page-8-2"></span>AUTOSAR\_SWS\_BSWGeneral.pdf

**3.2 Related standards and norms**

[9] Specification of Communication Manager

[10] Requirements on Mode Management AUTOSAR\_SRS\_ModeManagement.pdf

[11] Basic Software Module Description Template, AUTOSAR\_TPS\_BSWModuleDescriptionTemplate.pdf

<span id="page-8-3"></span>[12] General Specification of Basic Software Modules

[4] Specification of ECU Configuration AUTOSAR\_TPS\_ECUConfiguration.pdf

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

[5] Specification of Communication Stack Types AUTOSAR\_SWS\_CommunicationStackTypes.pdf

[3] General Requirements on Basic Software Modules

<span id="page-8-1"></span>**3.1 Input documents** 

9 of 76 Document ID 254: AUTOSAR\_SWS\_FlexRayStateManager

[13] FlexRay Communications System Protocol Specification Version 2.1 Rev A

AUTOSAR provides a General Specification on Basic Software modules [\[12\]](#page-8-3) (SWS

Thus, the specification SWS BSW General shall be considered as additional and

BSW General), which is also valid for FlexRay State Manager.

required specification for FlexRay State Manager.

<span id="page-9-0"></span>**3.3 Related specification**

10 of 76 Document ID 254: AUTOSAR\_SWS\_FlexRayStateManager

<span id="page-10-0"></span>**4 Constraints and assumptions**

 Which CC is used to transmit the wakeup pattern Handling of inconsistent POC states in the CCs

the synchronized operation of several ECUs within a car.

communication on a FlexRay cluster.

are left open for the implementation:

<span id="page-10-2"></span>**4.2 Applicability to car domains**

This specification only defines the straightforward case for starting and stopping the

For the case of multiple CC of one ECU assigned to one FlexRay cluster some items

The FlexRay Communication stack can be used wherever high data rates and fault tolerant communication (in conjunction with [11]) is required. Furthermore, it enables

The FlexRay State Manager can be used for all domain applications which use the

<span id="page-10-1"></span>**4.1 Limitations**

FlexRay Protocol.

11 of 76 Document ID 254: AUTOSAR\_SWS\_FlexRayStateManager

<span id="page-11-0"></span>**5 Dependencies to other modules**

The BSW Scheduler calls the main functions of the FrSM, which are necessary for

The ComM requests network communication modes and is notified by the FrSM

The FrSM uses the API of the FrIf to initialize the FlexRay Communication Hardware

In order to be able to report development errors, the FlexRay State Manager has to

In order to be able to report production errors the FlexRay State Manager has to

In order to be able to report state changed the FlexRay State Manager has to have

In order to be able to report startup failures the FlexRay State Manager has to have

and to control the operating modes of the FlexRay Controllers and FlexRay

<span id="page-11-1"></span>**5.1 AUTOSAR BSW Scheduler**

<span id="page-11-2"></span>the cyclic processes of the FrSM.

**5.2 Communication Manager**

<span id="page-11-3"></span>when a communication mode is reached.

**5.3 AUTOSAR FlexRay Interface**

<span id="page-11-4"></span>Transceivers assigned to the FlexRay Networks.

<span id="page-11-5"></span>have access to the error hook of the Default Error Tracer.

**5.7 AUTOSAR FlexRay Network Management**

**5.5 AUTOSAR Diagnostic Event Manager**

<span id="page-11-6"></span>have access to the Diagnostic Event Manager.

**5.6 AUTOSAR BSW Mode Manager**

<span id="page-11-8"></span>access to the FlexRay Network Management.

<span id="page-11-7"></span>access to the BSW Mode Manager.

**5.8 File structure**

<span id="page-11-9"></span>**5.8.1 Code file structure**

**5.4 AUTOSAR Default Error Tracer**

12 of 76 Document ID 254: AUTOSAR\_SWS\_FlexRayStateManager

For details refer to the chapter 5.1.6 "Code file structure" in *SWS\_BSWGeneral.*

13 of 76 Document ID 254: AUTOSAR\_SWS\_FlexRayStateManager

**[SWS\_FrSM\_00139]** ⌈The header file FrSM.h shall include a software and

**[SWS\_FrSM\_00140]** ⌈The FrSM module shall perform a consistency check between code files and header files based on pre-process-checking the version numbers of

<span id="page-12-0"></span>**5.8.2 Header file structure**

specification version number. ⌋ ()

related code files and header files. ⌋ (SRS\_BSW\_00004)

SWS\_FrSM\_00140

SWS\_FrSM\_00126

SWS\_FrSM\_00064

SWS\_FrSM\_00065

SWS\_FrSM\_00168

SWS\_FrSM\_00168

SWS\_FrSM\_00118

SWS\_FrSM\_00013

SWS\_FrSM\_00029

SWS\_FrSM\_00181

SWS\_FrSM\_00018, SWS\_FrSM\_00028,

SWS\_FrSM\_00018, SWS\_FrSM\_00019, SWS\_FrSM\_00027, SWS\_FrSM\_00028, SWS\_FrSM\_00060, SWS\_FrSM\_00061, SWS\_FrSM\_00141, SWS\_FrSM\_00168, SWS\_FrSM\_00169, SWS\_FrSM\_00179

SWS\_FrSM\_00018, SWS\_FrSM\_00028,

SWS\_FrSM\_00060, SWS\_FrSM\_00061, SWS\_FrSM\_00169, SWS\_FrSM\_00179

SWS\_FrSM\_00013, SWS\_FrSM\_00126, SWS\_FrSM\_00127, SWS\_FrSM\_00128

<span id="page-13-0"></span>**6 Requirements traceability**

SRS\_BSW\_00004 All Basic SW Modules shall

SRS\_BSW\_00101 The Basic Software Module shall

SRS\_BSW\_00159 All modules of the AUTOSAR

SRS\_BSW\_00167 All AUTOSAR Basic Software

SRS\_BSW\_00323 All AUTOSAR Basic Software

SRS\_BSW\_00350 All AUTOSAR Basic Software

SRS\_BSW\_00369 All AUTOSAR Basic Software

SRS\_BSW\_00373 The main processing function of

SRS\_BSW\_00405 BSW Modules shall support

called

SRS\_BSW\_00438 Configuration data shall be

SRS\_BSW\_00406 A static status variable denoting if

SRS\_BSW\_00407 Each BSW module shall provide a

implementation

SRS\_BSW\_00450 A Main function of a un-initialized

defined in a structure

API

files

**Requirement Description Satisfied by**

perform a pre-processor check of the versions of all imported include

be able to initialize variables and

Basic Software shall support a tool

configuration rules and constraints to enable plausibility checks

Modules shall check passed API

enabling/disabling of detection and reporting of development errors.

Modules shall not return specific development error codes via the

each AUTOSAR Basic Software Module shall be named according

a BSW module is initialized shall be initialized with value 0 before any APIs of the BSW module is

function to read out the version information of a dedicated module

module shall return immediately

the defined convention

multiple configuration sets

hardware in a separate initialization function

based configuration

Modules shall provide

parameters for validity

Modules shall allow the

14 of 76 Document ID 254: AUTOSAR\_SWS\_FlexRayStateManager

SRS\_BSW\_00483 BSW Modules shall handle buffer SWS\_FrSM\_00026, SWS\_FrSM\_00127

alignments internally

15 of 76 Document ID 254: AUTOSAR\_SWS\_FlexRayStateManager

<span id="page-15-0"></span>**7 Functional specification**

<span id="page-15-1"></span>**7.1 Background & Rationale**

communication on a FlexRay cluster.

FlexRay Interface module.

machine for each FlexRay cluster.

<span id="page-15-4"></span>**7.3.1 General**

16 of 76 Document ID 254: AUTOSAR\_SWS\_FlexRayStateManager

FlexRay start-up is a complex process that is completely different from CAN. E.g. on CAN every message can wakeup the bus, on FlexRay a special wakeup pattern is needed. In order to make the FlexRay start-up process as reliable as possible, it has to be controlled by a BSW module with in-depth FlexRay knowledge. As the AUTOSAR Communication Manager has a completely abstracted bus view, it is the task of the FlexRay State Manager to map this abstracted view to the states of the

The main task of the FlexRay State Manager module can be summarized as follows:

The FlexRay State Manager module shall provide an abstract interface to the AUTOSAR Communication Manager module to startup or shutdown the

The FlexRay State Manager module shall not directly access the FlexRay hardware (FlexRay Communication Controller and FlexRay Transceiver), but by means of the

<span id="page-15-3"></span>The FlexRay Interface module redirects the request to the appropriate driver module.

**[SWS\_FrSM\_00030]** ⌈The FlexRay State Manager shall implement one state

The states of this state machine are to some extent derived from the POC states of the FlexRay CC. This document is based on the assumption that there is always a

The state machine of each cluster is processed by the main function [FrSM\\_MainFunction\\_<FrSMCluster.ShortName>](#page-40-2) assigned to that cluster (see section [8.5.1\)](#page-40-2). However, as defined in section [8.3.2](#page-34-2) , some transitions of the state machine are processed in the context of the [FrSM\\_RequestComMode](#page-34-3) function in

unique POC state for every FlexRay cluster (see [Limitations](#page-10-1) in section [4.1\)](#page-10-1).

<span id="page-15-2"></span>FlexRay POC and to the CHI commands to change these states.

**7.2 Main Task of the FlexRay State Manager**

**7.3 State Machine of the FlexRay State Manager** 

order to achieve a deterministic behavior for shutdown. ⌋ ()

<span id="page-16-0"></span>**7.3.2 States**

<span id="page-16-10"></span>FRSM\_LOW\_NUMB-ER\_OF\_COLDSTARTERS

states above:

*Passive State Description*

⌋ ()

⌋ ()

17 of 76 Document ID 254: AUTOSAR\_SWS\_FlexRayStateManager

[FRSM\\_ONLINE\\_PASSIVE](#page-16-7) [FRSM\\_ECU\\_PASSIVE](#page-16-3) FRSM\_ONLINE\_PASSIVE\_ECU\_PASSIVE

[FRSM\\_KEYSLOT\\_ONLY](#page-16-8) [FRSM\\_ECU\\_PASSIVE](#page-16-3) FRSM\_KEYSLOT\_ONLY\_ECU\_PASSIVE

**[SWS\_FrSM\_00032]** ⌈The state machine shall comprise the following states:

*FrSM Cluster State Mapped FlexRay CC state Description*

<span id="page-16-5"></span><span id="page-16-4"></span>FRSM\_WAKEUP POC:wake-up FrSM performs wake-up FRSM\_STARTUP POC:start-up FrSM performs startup

<span id="page-16-6"></span>FRSM\_ONLINE POC:normal active Full Communication

<span id="page-16-7"></span>FRSM\_ONLINE\_PASSIVE POC:normal passive Due to clock

or POC:normal passive

vPOC!SlotMode

**[SWS\_FrSM\_00176]** ⌈For controlling the passive mode (receive-only), the state machine shall additionally comprise the following states which concurrent to the

<span id="page-16-2"></span>FRSM\_ECU\_ACTIVE When the FrSM is concurrently in state [FRSM\\_READY,](#page-16-1) the transceivers are in set into mode

<span id="page-16-3"></span>FRTRCV\_TRCVMODE\_NORMAL FRSM\_ECU\_PASSIVE When the FrSM is concurrently in state [FRSM\\_READY,](#page-16-1) the transceivers are in set into mode

FRTRCV\_TRCVMODE\_RECEIVEONLY.

**[SWS\_FrSM\_00180]** ⌈For reporting these two concurrent states to the BswM, a

corresponding value of [FrSM\\_BswM\\_StateType](#page-33-0) shall be determined as follows:

[FRSM\\_READY](#page-16-1) [FRSM\\_ECU\\_PASSIVE](#page-16-3) FRSM\_READY\_ECU\_PASSIVE

[FRSM\\_WAKEUP](#page-16-4) [FRSM\\_ECU\\_PASSIVE](#page-16-3) FRSM\_WAKEUP\_ECU\_PASSIVE

[FRSM\\_STARTUP](#page-16-5) [FRSM\\_ECU\\_PASSIVE](#page-16-3) FRSM\_STARTUP\_ECU\_PASSIVE

[FRSM\\_ONLINE](#page-16-6) [FRSM\\_ECU\\_PASSIVE](#page-16-3) FRSM\_ONLINE\_ECU\_PASSIVE [FRSM\\_ONLINE\\_PASSIVE](#page-16-7) [FRSM\\_ECU\\_ACTIVE](#page-16-2) FRSM\_ONLINE\_PASSIVE

[FRSM\\_KEYSLOT\\_ONLY](#page-16-8) [FRSM\\_ECU\\_ACTIVE](#page-16-2) FRSM\_KEYSLOT\_ONLY

[FRSM\\_READY](#page-16-1) [FRSM\\_ECU\\_ACTIVE](#page-16-2) FRSM\_READY

[FRSM\\_WAKEUP](#page-16-4) [FRSM\\_ECU\\_ACTIVE](#page-16-2) FRSM\_WAKEUP

[FRSM\\_STARTUP](#page-16-5) [FRSM\\_ECU\\_ACTIVE](#page-16-2) FRSM\_STARTUP

[FRSM\\_ONLINE](#page-16-6) [FRSM\\_ECU\\_ACTIVE](#page-16-2) FRSM\_ONLINE

*FrSM Cluster State Passive State* [FrSM\\_BswM\\_StateType](#page-33-0) *value*

FRTRCV\_TRCVMODE\_STANDBY, otherwise into mode

FRTRCV\_TRCVMODE\_STANDBY, otherwise into mode

AllSlots

POC:normal active Full communication;

<span id="page-16-1"></span>FRSM\_READY POC:ready

<span id="page-16-9"></span>FRSM\_HALT\_REQ POC:normal active

<span id="page-16-8"></span>FRSM\_KEYSLOT\_ONLY POC:normal active

AUTOSAR CP R22-11

FrSM performs a

synchronization errors no data is transmitted

synchronized based on sync frames only.

shutdown

or received.

FlexRay is

slots.

Data can only be transmitted in the key

[FRSM\\_ECU\\_ACTIVE](#page-16-2) FRSM\_LOW\_NUMBER\_OF\_COLDSTARTERS

The communication mode that has been

The communication modes are abbreviated

<span id="page-17-2"></span><span id="page-17-1"></span>NoCom: COMM\_NO\_COMMUNICATION SilentCom:COMM\_SILENT\_COMMUNICATI ON

ComM\_ModeType these modes are ordered

requested by the ComM.

in this document as follows:

COMM\_FULL\_COMMUNICATION

According to the definition of

[NoCom](#page-17-1) < [SilentCom](#page-17-2) < [FullCom](#page-17-3)

<span id="page-17-10"></span><span id="page-17-9"></span>SingleChannelWakeup DualChannelWakeup

<span id="page-17-11"></span>DualChannelWakeupForward

FR\_WAKEUP\_TRANSMITTED for at least attempt to transmit a wakeup pattern, false

FR\_WAKEUP\_RECEIVED\_HEADER or FR\_WAKEUP\_RECEIVED\_WUP for at least attempt to transmit a wakeup pattern, false

performed for transmitting a wakeup pattern.

STARTERS\_ECU\_PASSIVE

[FRSM\\_ECU\\_PASSIVE](#page-16-3) FRSM\_LOW\_NUMBER\_OF\_COLD-

[FRSM\\_HALT\\_REQUEST](#page-16-9) [FRSM\\_ECU\\_ACTIVE](#page-16-2) FRSM\_HALT\_REQUEST

[FRSM\\_LOW\\_NUMBER\\_OF\\_COLD-](#page-16-10)

[FRSM\\_LOW\\_NUMBER\\_OF\\_COLD-](#page-16-10)

the readability of the specification.

requested by the ComM module.

<span id="page-17-6"></span>reqComMode ComM\_Mod

*FrSM Variable Type Description*

eType

[STARTERS](#page-16-10)

[STARTERS](#page-16-10)

**7.3.3 Variables**

<span id="page-17-0"></span>⌋ ()

[FRSM\\_HALT\\_REQUEST](#page-16-9) [FRSM\\_ECU\\_PASSIVE](#page-16-3) FRSM\_HALT\_REQUEST\_ECU\_PASSIVE

In addition to its state, the state machine description uses the following variables. Note that these variables are only auxiliary means for improving the clearness and

<span id="page-17-3"></span>FullCom:

as follows:

been performed

<span id="page-17-12"></span>NoWakeup

otherwise

otherwise

wakeupCounter Integer The number of attempts that have been

<span id="page-17-7"></span>startupCounter Integer The number of startup attempts that have

<span id="page-17-8"></span>wakeupType Enum The following values are supported:

<span id="page-17-5"></span>wakeupTransmitted Boolean True if vPOC!WakeupStatus =

<span id="page-17-4"></span>busTrafficDetected Boolean True if vPOC!WakeupStatus =

18 of 76 Document ID 254: AUTOSAR\_SWS\_FlexRayStateManager

Note that the silent communication mode is not supported on FlexRay; it may not be

derived from the FrIf configuration. If the

corresponding FrIf cluster is connected to both channels of

parameter is TRUE. Otherwise,

procedure including a wakeup

If this optional configuration parameter is missing, there shall be no limitation, i.e. the configuration parameter shall be treated as having the value

the FlexRay cluster, this

may repeat the startup

for a FlexRay cluster.

can repeat the startup

procedure by reinitializing the FlexRay CC, see chapter [10.2.](#page-57-2) This value must not be smaller

[FrSMStartupRepetitionsWithW](#page-18-1)

If this optional configuration parameter is missing, there shall be no limitation, i.e. the configuration parameter shall be treated as having the value

Patterns the node may send

instead of immediately calling FrIf\_AllowColdstart in case of a

startup without wakeup.

before going to [FRSM\\_STARTUP.](#page-16-5)

it is FALSE.

than

[akeup.](#page-18-1)

<span id="page-18-0"></span>**7.3.4 State Machine Configuration**

defined in chapter [10.2](#page-57-2) for each FlexRay cluster:

*FrSM Configuration Parameter Type Description*

<span id="page-18-2"></span>FrSMIsWakeupEcu Boolean See chapter [10.2](#page-57-2) FrSMCheckWakeupReason Boolean See chapter 10.2 FrSMIsColdstartEcu Boolean See chapter [10.2](#page-57-2)

The state machine description uses the following configuration parameters that are

<span id="page-18-5"></span>FrSMIsDualChannelNode Boolean This configuration parameter is

<span id="page-18-1"></span>FrSMStartupRepetitionsWithWakeup Integer The number of times an ECU

<span id="page-18-7"></span>FrSMStartupRepetitions Integer Determines how often the ECU

19 of 76 Document ID 254: AUTOSAR\_SWS\_FlexRayStateManager

<span id="page-18-3"></span>FrSMMinNumberOfColdstarter Integer Minimum number of startup

<span id="page-18-4"></span>FrSMNumWakeupPatterns Integer Maximum number of Wakeup

<span id="page-18-6"></span>FrSMDelayStartupWithoutWakeup Boolean If true, timer [t1](#page-19-2) shall be started

see chapter [10.2](#page-57-2)

Otherwise if [FrSMCheckWakeupReason](#page-18-2) is true, determine the wakeup reason by calling FrIf\_GetTransceiverWUReason for each transceiver of the FlexRay cluster and check for FRTRCV\_WU\_BY\_BUS

NO\_WU\_BY\_BUS in case no wakeup

<span id="page-19-6"></span>PARTIAL\_WU\_BY\_BUS in case the ECU is connected to both FlexRay channels of the cluster and wakeup has been detected for exactly one channel ALL\_WU\_BY\_BUS in case wakeup has been detected for all of the FlexRay channels of the cluster to which the

has not expired yet, otherwise to false

been started and has not expired yet,

still in progress, otherwise to true.

transmission as defined in section [7.3.8](#page-23-0) is

[FrSMMinNumberOfColdstarter](#page-18-3)

not expired, otherwise to true.

WUReason evaluates to

<span id="page-19-5"></span>and evaluate WUReason to

has been detected.

<span id="page-19-7"></span>ECU is connected.

otherwise to false.

NO\_WU\_BY\_BUS.

The state machine description uses the following conditions that are evaluated during

<span id="page-19-3"></span>WUReason Enum If [FrSMCheckWakeupReason](#page-18-2) is false,

<span id="page-19-0"></span>**7.3.5 Conditions**

**7.3.6 Timers**

*Timer Description*

runtime for each FlexRay cluster:

*FrSM Condition Type Description*

20 of 76 Document ID 254: AUTOSAR\_SWS\_FlexRayStateManager

<span id="page-19-2"></span>t1 The timer [t1](#page-19-2) models the delay of clearing the coldstart

t1\_IsActive boolean Evaluates to true if [t1](#page-19-2) has been started and

<span id="page-19-9"></span>t3\_IsNotActive boolean Evaluates to false if [t3](#page-20-1) is running and has

<span id="page-19-8"></span>t\_TrcvStdbyDelay\_IsActive boolean Evaluates to true if [t\\_TrcvStdbyDelay](#page-20-2) has

<span id="page-19-4"></span>wakeupFinished boolean Evaluates to false if the wakeup pattern

<span id="page-19-10"></span><span id="page-19-1"></span>lowNumberOfColdstarters boolean = FrIf\_GetNumOfStartupFrames() <

The state machine description uses the following timers for each FlexRay cluster:

AUTOSAR CP R22-11

frames that have to be present,

inhibit mode (i.e. calling FrIf\_AllowColdstart).

the configuration parameter FrSMDurationT1.

the configuration parameter FrSMDurationT2.

configuration parameter FrSMDurationT3.

FrSM will repeat the startup of the FlexRay cluster.

<span id="page-20-3"></span>t2 The timer [t2](#page-20-3) models the time difference after which the

<span id="page-20-1"></span>t3 The timer t3 supervises the transition to [FullCom.](#page-17-3) The

<span id="page-20-6"></span>t4 The timer t4 ensures that a dual channel node will

<span id="page-20-2"></span>t\_TrcvStdbyDelay The timer t\_TrcvStdbyDelay models the time difference

communication is stopped.

**[SWS\_FrSM\_00142]** ⌈If the configuration parameter FrSMDurationT1 is set to 0, timer t1shall not be started. Instead, the call of FrIf\_AllowColdstart shall immediately

**[SWS\_FrSM\_00143]** ⌈If the duration FrSMDurationT2 of timer [t2](#page-20-3) is set to 0, the

Note, that no assumption is made whether any of the timers is implemented in

**[SWS\_FrSM\_00209]**⌈ If the configuration parameter FrSMTrcvStdbyDelay is not configured or set to 0, timer t\_TrcvStdbyDelay shall not be started. Instead, the transition from state FRSM\_HALT\_REQ to FRSM\_READY shall be executed

The functionality being performed in the transitions of the state machine is partitioned into the following functional elements. I.e. the following table contains abbreviations used as actions in the FrSM state machine description, which reference one or more

leading coldstarter.

follow the call of FrIf\_StartCommunication. ⌋ ()

software or hardware. ⌋ ()

**7.3.7 Functional Elements**

<span id="page-20-0"></span>immediately.⌋ ()

startup of the FlexRay cluster shall not be supervised.

function calls visible at the interfaces of the FrSM module.

*Functional Element Description*

The duration of this timer can be statically configured with

The duration of this timer can be statically configured with

duration of this timer can be statically configured with the

eventually clear its coldstart inhibit bit and become a

after which the FlexRay State Manager will reinitialize the FlexRay communication controllers and set the transceivers into STANDBY mode when FlexRay

21 of 76 Document ID 254: AUTOSAR\_SWS\_FlexRayStateManager

the channel A.

FlexRay cluster.

In case of a dual channel node, call

FrIf\_SetWakeupChannel for each controller of the FlexRay cluster in order to set the wakeup channel to

<span id="page-20-4"></span>FE\_WAKEUP Call FrIf\_SendWUP for each controller of the

<span id="page-20-5"></span>FE\_SET\_WU\_CHANNEL\_INITIAL In case of a single channel node, do nothing.

In case of a dual channel node, call

while evaluating [WUReason.](#page-19-3)

FrSMIsColdstartEcu is true.

FrIf\_SetWakeupChannel for each controller of the FlexRay cluster in order to set the wakeup channel to the channel on which no wakeup has been detected

FlexRay cluster if the configuration parameter

FRTRCV\_TRCVMODE\_STANDBY for each

[FRSM\\_ECU\\_ACTIVE,](#page-16-2) call FrIf\_SetTransceiverMode

FrIf\_ClearTransceiverWakeup for each transceiver of

FrIf\_ClearTransceiverWakeup for each transceiver of

with FrIf\_StateTransition as FRIF\_GOTO\_ONLINE

with FrIf\_StateTransition as FRIF\_GOTO\_OFFLINE

FRSM\_E\_CLUSTER\_SYNC\_LOSS as failed. If the name of an indication function (see section [8.6.3\)](#page-43-0) is configured, call the indication function with the

[8.6.3\)](#page-43-0) is configured, call the indication function with

Additionally report the status of the production error FRSM\_E\_CLUSTER\_SYNC\_LOSS as passed.

reached by calling ComM\_BusSM\_ModeIndication

FRSM\_E\_CLUSTER\_STARTUP as failed.

FRSM\_E\_CLUSTER\_STARTUP as passed.

parameter SyncLossErrorStatus = true.

the parameter SyncLossErrorStatus = false.

transceiver of the FlexRay cluster.

FRTRCV\_TRCVMODE\_NORMAL and

In case the FrSM state machine is in state

FrIf\_SetTransceiverMode with FrIf\_TrcvMode as FRTRCV\_TRCVMODE\_RECEIVEONLY and

<span id="page-21-2"></span>FE\_SET\_WU\_CHANNEL\_FORWARD In case of a single channel node, do nothing.

<span id="page-21-0"></span>FE\_CONFIG Call FrIf\_ControllerInit for each controller of the

<span id="page-21-4"></span>FE\_ALLOW\_COLDSTART Call FrIf\_AllowColdstart for each controller of the

<span id="page-21-10"></span>FE\_HALT Call FrIf\_HaltCommunication for each controller of

<span id="page-21-1"></span>FE\_TRCV\_NORMAL In case the FrSM state machine is in state

<span id="page-21-12"></span>FE\_TRCV\_STANDBY Call FrIf\_SetTransceiverMode with FrIf\_TrcvMode as

<span id="page-21-3"></span>FlexRay cluster. FE\_START Call FrIf\_StartCommunication for each controller of

the FlexRay cluster.

the FlexRay cluster.

with FrIf\_TrcvMode as

the FlexRay cluster.

the FlexRay cluster.

<span id="page-21-5"></span>FE\_START\_FRIF Set the FrIf state to ONLINE by calling FrIf\_SetState

<span id="page-21-9"></span>for the cluster. FE\_STOP\_FRIF Set the FrIf state to OFFLINE by calling FrIf\_SetState

for the cluster.

<span id="page-21-13"></span>FE\_DEM\_STATUS\_FAILED Report status of production error

<span id="page-21-6"></span>FE\_DEM\_STATUS\_PASSED Report status of production error

<span id="page-21-11"></span>FE\_DEM\_SYNC\_LOSS Report the status of the production error

<span id="page-21-7"></span>FE\_DEM\_SYNC\_LOSS\_PASSED If the name of an indication function (see section

<span id="page-21-8"></span>FE\_FULL\_COM\_IND Indicate to the ComM that [FullCom](#page-17-3) has been

[FRSM\\_ECU\\_PASSIVE,](#page-16-3) call

22 of 76 Document ID 254: AUTOSAR\_SWS\_FlexRayStateManager

[\(FullCom\)](#page-17-3)

calling ComM\_BusSM\_ModeIndication [\(NoCom\)](#page-17-1).

<span id="page-22-0"></span>FE\_NO\_COM\_IND Indicate to the ComM that [FullCom](#page-17-3) has been left by

<span id="page-22-1"></span>FE\_STARTUP\_ERROR\_IND Call FrNm\_StartupError.

23 of 76 Document ID 254: AUTOSAR\_SWS\_FlexRayStateManager

[busTrafficDetected](#page-17-4) := true

[wakeupTransmitted](#page-17-5) := false

24 of 76 Document ID 254: AUTOSAR\_SWS\_FlexRayStateManager

**[SWS\_FrSM\_00208]**⌈ The FlexRay State Manager shall repeat the transmission of

Set counter wakeupCounter to 1 when the state FRSM\_WAKEUP is entered While wakeupCounter [FrSMNumWakeupPatterns](#page-18-4) and [busTrafficDetected](#page-17-4) =

o Wait until the FlexRay controllers of the FlexRay cluster are in state

vPOC!WakeupStatus of the FlexRay controllers and act as follows:

FR\_WAKEUP\_TRANSMITTED [wakeupTransmitted](#page-17-5) := true

o If [busTrafficDetected](#page-17-4) = false and wakeupCounter < [FrSMNumWakeup-](#page-18-4)

If any of the FlexRay controllers enters the HALT state due to an error condition, the wakeup pattern transmission shall be aborted and the [wakeupFinished](#page-19-4) condition

<span id="page-23-2"></span>**[SWS\_FrSM\_00093]** ⌈The following FrSM state machine diagram defines source state and the target state of the transitions, which are defined in detail in the table

o When the FlexRay controllers are in state FR\_READY, check

[FrSMNumWakeupPatterns.](#page-18-4) I.e. the FlexRay State Manager shall perform the

vPOC!WakeupStatus *Actions*

FR\_WAKEUP\_RECEIVED\_HEADER, FR\_WAKEUP\_RECEIVED\_WUP

FR\_WAKEUP\_COLLISION\_HEADER FR\_WAKEUP\_COLLISION\_WUP

FR\_WAKEUP\_COLLISION\_UNKNOWN

FR\_WAKEUP\_UNDEFINED

[Patterns,](#page-18-4) execute [FE\\_WAKEUP](#page-20-4) o Increment the wakeupCounter

<span id="page-23-0"></span>**7.3.8 Wakeup Pattern Transmission**

FR\_READY

false:

<span id="page-23-1"></span>shall evaluate to true.⌋**()**

**7.3.9 Transitions**

following this diagram.

wakeup patterns according to the configuration parameter

following actions while being in state [FRSM\\_WAKEUP](#page-16-4):

FRSM\_HALT\_REQ

T31, T34

T21

T14

T09b

T09a

T41

FrSM

NoCom

T11a, T11b

FrSM\_SetEcuPassive(FALSE)

FrSM\_SetEcuPassive(TRUE)

FRSM\_STARTUP FRSM\_WAKEUP

T03a, T03b, T03c, T03d, T03e

T13

T01a, T01b, T01c

T20b

T20a T17

FRSM\_KEYSLOT\_ONLY

T101

T108

T10b

T08

T10a

Note that the states are described in section [7.3.2.](#page-16-0)

FullCom

T115

T16b

FRSM\_ONLINE

FRSM\_LOW\_NUMBER\_OF\_COLDSTARTERS

**Figure 2 FrSM state machine of the FlexRay State Manager**

The following table defines the events and conditions that trigger the transitions of FrSM state machine and the actions that are executed within the transitions. Each row of the table contains a requirement which should be interpreted as follows. If the FrSM module is in the source state of the transition in column "Transition" as defined in [SWS\\_FrSM\\_00093](#page-23-2) and when the condition in column "Event [Condition]" holds and if the event in column "Event [Condition]" occurs, then the actions in column "Actions" shall be executed and afterwards the FrSM module shall change its state to

FRSM\_ONLINE\_PASSIVE

[T20c]

T15

T33

T16a

FRSM\_ECU\_ACTIVE FRSM\_ECU\_PASSIVE Set transceivers to

[TrcvCtrl]

[CcCtrl]

T00

T04a, T04b

T06

T40

[SWS\\_FrSM\\_00093.](#page-23-2)

Initial

FRSM\_READY

T02a, T02b

T05 T32

T30

T12

25 of 76 Document ID 254: AUTOSAR\_SWS\_FlexRayStateManager

the target state of the transition in column "Transition" as defined in

AUTOSAR CP R22-11

RECEIVE\_ONLY instead of

NORMAL

In case different actions have to be performed in a transition T, there can be multiple rows in the table. The rows are denoted as T (a), T (b) etc. in this case. Note that the

**[SWS\_FrSM\_00145]** ⌈After every transition to a different state, the FrSM shall inform

[FE\\_TRCV\\_NORMAL](#page-21-1) [startupCounter](#page-17-7) := 1

[FE\\_TRCV\\_NORMAL](#page-21-1) [startupCounter](#page-17-7) := 1

[FE\\_TRCV\\_NORMAL](#page-21-1) [startupCounter](#page-17-7) := 1

[FE\\_TRCV\\_NORMAL](#page-21-1) [startupCounter](#page-17-7) := 1 [wakeupType](#page-17-8) := [NoWakeup](#page-17-12)

[FE\\_TRCV\\_NORMAL](#page-21-1) [startupCounter](#page-17-7) := 1 [wakeupType](#page-17-8) := [NoWakeup](#page-17-12)

[FE\\_ALLOW\\_COLDSTART](#page-21-4)

[FE\\_WAKEUP](#page-20-4) start [t1](#page-19-2) start [t3](#page-20-1)

[FE\\_WAKEUP](#page-20-4) start [t3](#page-20-1) start [t4](#page-20-6)

[FE\\_WAKEUP](#page-20-4) start [t3](#page-20-1)

[FE\\_START](#page-21-3)

[FE\\_START](#page-21-3) start [t1](#page-19-2) start [t2](#page-20-3) start [t3](#page-20-1)

[FE\\_START](#page-21-3) cance[l t1](#page-19-2) start [t1](#page-19-2) start [t2](#page-20-3)

[FE\\_START](#page-21-3) start [t2](#page-20-3)

[FE\\_START](#page-21-3) start [t2](#page-20-3)

IF t1\_IsActive: cancel [t1](#page-19-2)

ELSE: [FE\\_ALLOW\\_COLDSTART](#page-21-4)

start [t2](#page-20-3) start [t3](#page-20-1)

[wakeupTransmitted](#page-17-5) := false

[wakeupType](#page-17-8) := [SingleChannelWakeup](#page-17-9)

[wakeupType](#page-17-8) := [DualChannelWakeup](#page-17-10) [FE\\_SET\\_WU\\_CHANNEL\\_INITIAL](#page-20-5) [wakeupTransmitted](#page-17-5) := false

[wakeupType](#page-17-8) := [DualChannelWakeupForward](#page-17-11) [FE\\_SET\\_WU\\_CHANNEL\\_FORWARD](#page-21-2) [FE\\_WAKEUP](#page-20-4)[wakeupTransmitted](#page-17-5) := false

**[SWS\_FrSM\_00105]** ⌈The FrSM shall execute the actions of the transition in the

conditions ensure that only one of the possibilities matches. ⌋ ()

*Event [Condition] Actions*

the BswM by calling BswM\_FrSM\_CurrentState. ⌋ ()

<span id="page-25-0"></span>T00 [FrSM\\_Init\(](#page-34-4)) [FE\\_CONFIG](#page-21-0)

[WUReason](#page-19-3) = [NO\\_WU\\_BY\\_BUS](#page-19-5)

[FrSMIsDualChannelNode](#page-18-5)

[WUReason](#page-19-3) = [NO\\_WU\\_BY\\_BUS](#page-19-5)

[WUReason](#page-19-3) = [PARTIAL\\_WU\\_BY\\_BUS\]](#page-19-6)

[WUReason](#page-19-3) = [ALL\\_WU\\_BY\\_BUS](#page-19-7)

[FrSMDelayStartupWithoutWakeup](#page-18-6)

[WUReason](#page-19-3) = [ALL\\_WU\\_BY\\_BUS](#page-19-7)

FrSMIsWakeupEcu

FrSMIsWakeupEcu

[reqComMode](#page-17-6) = [FullCom](#page-17-3)

[reqComMode](#page-17-6) = [FullCom](#page-17-3)

[reqComMode](#page-17-6) = [FullCom](#page-17-3)

[wakeupTransmitted](#page-17-5)

[FrSMNumWakeupPatterns](#page-18-4) = 1

[FrSMNumWakeupPatterns](#page-18-4) > 1

[wakeupType](#page-17-8) = [SingleChannelWakeup](#page-17-9)

[wakeupType](#page-17-8) = [SingleChannelWakeup](#page-17-9)

[FrSMDelayStartupWithoutWakeup](#page-18-6)

order that is defined in the following table.

T01 (a) [ [reqComMode](#page-17-6) [= FullCom](#page-17-3)

T01 (b) [ [reqComMode](#page-17-6) [= FullCom](#page-17-3)

T01 (c) [ [reqComMode](#page-17-6) [= FullCom](#page-17-3)

T02 (a) [ [reqComMode](#page-17-6) = [FullCom](#page-17-3)

T02 (b) [ [reqComMode](#page-17-6) = [FullCom](#page-17-3)

FrSMIsWakeupEcu

FrSMIsWakeupEcu

FrSMIsWakeupEcu

[FrSMIsDualChannelNode](#page-18-5)

 

]

)

 

)

T03 (a) [ [wakeupFinished](#page-19-4)

T03 (b) [ [wakeupFinished](#page-19-4)

T03 (c) [ [wakeupFinished](#page-19-4)

(

]

]

]

]

(

]

*Transition*

26 of 76 Document ID 254: AUTOSAR\_SWS\_FlexRayStateManager

*Transition*

 

 

 

]

 

> 

 

]

]

 ) 

T06 [t2](#page-20-3) [ (

T03 (e) [ [wakeupFinished](#page-19-4)

[Forward](#page-17-11) ]

T05 [t2](#page-20-3) [ [startupCounter](#page-17-7) 

T04 (a) [t1](#page-19-2) [\[reqComMode](#page-17-6) = [FullCom](#page-17-3)

T04 (b) [t4](#page-20-6) [\[reqComMode](#page-17-6) = [FullCom](#page-17-3)

vPOC!State

vPOC!State

[wakeupType](#page-17-8)

vPOC!State

[startupCounter](#page-17-7)

vPOC!State

vPOC!Freeze

vPOC!Freeze

[ [reqComMode](#page-17-6) = [NoCom](#page-17-1) ]

[ [reqComMode](#page-17-6) = [NoCom](#page-17-1) ]

[reqComMode](#page-17-6) = [FullCom](#page-17-3)

FrSMIsWakeupEcu)

 *[\( FrSmCheckWakeupReason](#page-18-2)* 

[reqComMode](#page-17-6) [= FullCom](#page-17-3)

vPOC!SlotMode *=* AllSlots

[reqComMode](#page-17-6) [= FullCom](#page-17-3)

T08 [ vPOC!State = Normal Active

T108 [ vPOC!State = Normal Active

vPOC!SlotMode

T09a [FrSM\\_RequestComMode\(](#page-34-2))

T09b [FrSM\\_RequestComMode\(](#page-34-2))

T10a [ (vPOC!State = Halt

 

]

]

] T03 (d) [ [wakeupFinished](#page-19-4)

*Event [Condition] Actions*

[FE\\_START](#page-21-3) start [t2](#page-20-3)

[FE\\_START](#page-21-3)

[FE\\_CONFIG](#page-21-0) [FE\\_WAKEUP](#page-20-4)

[FE\\_CONFIG](#page-21-0) [FE\\_START](#page-21-3)

start [t2](#page-20-3)

cance[l t1](#page-19-2) cance[l t2](#page-20-3)

cance[l t3](#page-20-1)

cance[l t1](#page-19-2) cance[l t2](#page-20-3)

cance[l t3](#page-20-1)

[FE\\_START\\_FRIF](#page-21-5)

[FE\\_START\\_FRIF](#page-21-5)

[FE\\_STOP\\_FRIF](#page-21-9) [FE\\_HALT](#page-21-10)

[FE\\_STOP\\_FRIF](#page-21-9) [FE\\_HALT](#page-21-10)

[FE\\_NO\\_COM\\_IND](#page-22-0)

[FE\\_DEM\\_SYNC\\_LOSS](#page-21-11) [FE\\_STOP\\_FRIF](#page-21-9) [FE\\_NO\\_COM\\_IND](#page-22-0) [FE\\_CONFIG](#page-21-0) [FE\\_START](#page-21-3) [startupCounter](#page-17-7) := 1

[FE\\_FULL\\_COM\\_IND](#page-21-8)

[FE\\_DEM\\_STATUS\\_PASSED](#page-21-6) [FE\\_DEM\\_SYNC\\_LOSS\\_PASSED](#page-21-7)

[FE\\_DEM\\_STATUS\\_PASSED](#page-21-6) [FE\\_DEM\\_SYNC\\_LOSS\\_PASSED](#page-21-7)

start [t2](#page-20-3) cance[l t4](#page-20-6)

[FE\\_ALLOW\\_COLDSTART](#page-21-4)

[FE\\_ALLOW\\_COLDSTART](#page-21-4)

[FE\\_ALLOW\\_COLDSTART](#page-21-4)

[FE\\_ALLOW\\_COLDSTART](#page-21-4)

[startupCounter](#page-17-7) := [startupCounter](#page-17-7) + 1 start [t4](#page-20-6) (dual channel node only)

[startupCounter](#page-17-7) := [startupCounter](#page-17-7) + 1

[FrSMNumWakeupPatterns](#page-18-4) > 1

[wakeupType](#page-17-8) = [SingleChannelWakeup](#page-17-9)

[wakeupType](#page-17-8) = [DualChannelWakeup](#page-17-10)

[wakeupType](#page-17-8) = [DualChannelWakeup-](#page-17-11)

Normal Active

Normal Active ]

[NoWakeup](#page-17-12)

Normal Active]

[wakeupType](#page-17-8) = [DualChannelWakeup](#page-17-10)

[reqComMode](#page-17-6) = [FullCom](#page-17-3)

[FrSMStartupRepetitionsWithWakeup](#page-18-1) < [startupCounter](#page-17-7)

[reqComMode](#page-17-6) = [FullCom](#page-17-3)

vPOC!Freeze )

AllSlots

[FrSMStartupRepetitionsWithWakeup](#page-18-1)

[wakeupType](#page-17-8) = [NoWakeup](#page-17-12) 

[FrSMStartupRepetitions](#page-18-7)

Normal Active]

[wakeupTransmitted](#page-17-5)

[reqComMode](#page-17-6) = [FullCom](#page-17-3)

[busTrafficDetected](#page-17-4)

[reqComMode](#page-17-6) = [FullCom](#page-17-3)

[wakeupTransmitted](#page-17-5)

27 of 76 Document ID 254: AUTOSAR\_SWS\_FlexRayStateManager

start [t2](#page-20-3) start [t3](#page-20-1)

[FE\\_DEM\\_SYNC\\_LOSS](#page-21-11) [FE\\_STOP\\_FRIF](#page-21-9) [FE\\_CONFIG](#page-21-0) [FE\\_START](#page-21-3) [startupCounter](#page-17-7) := 1

[FE\\_FULL\\_COM\\_IND](#page-21-8)

cance[l t\\_TrcvStdbyDelay](#page-20-2) [FE\\_TRCV\\_STANDBY](#page-21-12)

[FE\\_TRCV\\_STANDBY](#page-21-12)

[FE\\_TRCV\\_STANDBY](#page-21-12)

[FE\\_DEM\\_SYNC\\_LOSS\\_PASSED](#page-21-7)

[FE\\_DEM\\_SYNC\\_LOSS\\_PASSED](#page-21-7)

[FE\\_DEM\\_SYNC\\_LOSS\\_PASSED](#page-21-7)

[FE\\_DEM\\_SYNC\\_LOSS\\_PASSED](#page-21-7)

start [t2](#page-20-3) start [t3](#page-20-1)

[FE\\_CONFIG](#page-21-0)

[FE\\_CONFIG](#page-21-0)

[FE\\_CONFIG](#page-21-0)

[FE\\_CONFIG](#page-21-0) cance[l t3](#page-20-1) cance[l t1](#page-19-2)

[FE\\_HALT](#page-21-10) cance[l t3](#page-20-1)

cance[l t3](#page-20-1)

cance[l t3](#page-20-1)

start [t3](#page-20-1)

start [t3](#page-20-1)

start [t2](#page-20-3)

start [t1](#page-19-2) start [t3](#page-20-1)

[FE\\_CONFIG](#page-21-0)

[FE\\_START](#page-21-3) [startupCounter](#page-17-7) := 1

[FE\\_NO\\_COM\\_IND](#page-22-0) [FE\\_CONFIG](#page-21-0) [FE\\_WAKEUP](#page-20-4) [startupCounter](#page-17-7) := 1

[FE\\_START\\_FRIF](#page-21-5) [FE\\_FULL\\_COM\\_IND](#page-21-8)

[FE\\_START\\_FRIF](#page-21-5)

[FE\\_DEM\\_SYNC\\_LOSS](#page-21-11) [FE\\_STOP\\_FRIF](#page-21-9) [FE\\_NO\\_COM\\_IND](#page-22-0)

[FE\\_DEM\\_SYNC\\_LOSS](#page-21-11) [FE\\_STOP\\_FRIF](#page-21-9)

[wakeupType](#page-17-8) := [NoWakeup](#page-17-12)

[wakeupType](#page-17-8) := [SingleChannelWakeup](#page-17-9) [FE\\_DEM\\_SYNC\\_LOSS](#page-21-11)[FE\\_STOP\\_FRIF](#page-21-9)

cance[l t2](#page-20-3) cance[l t3](#page-20-1)

*Transition*

T10b [ (vPOC!State = Halt

T11b [ ( vPOC!State = Halt

T14 [FrSM\\_RequestComMode\(](#page-34-2))

[ [reqComMode](#page-17-6) = [NoCom](#page-17-1) ]

T15 [ vPOC!State = Normal Active

T115 [ vPOC!State = Normal Active

vPOC!SlotMode

T16a [ vPOC!State = Normal Passive

T16b [ vPOC!State = Normal Passive

vPOC!Freeze]

[reqComMode](#page-17-6) = [FullCom](#page-17-3)

FrSMIsWakeupEcu)

[reqComMode](#page-17-6) [= FullCom](#page-17-3)

FrSMIsWakeupEcu]

*[FrSmCheckWakeupReason](#page-18-2)*

*[\(FrSmCheckWakeupReason](#page-18-2)*

vPOC!Freeze]

vPOC!Freeze

vPOC!Freeze

vPOC!SlotMode *=* AllSlots]

vPOC!Freeze)

vPOC!Freeze)

AllSlots

 

]

 

]

 

> 

]

 

 

 

 

]

T17 [ (vPOC!State = Halt

T20a [ (vPOC!State = Halt

*Event [Condition] Actions*

T11a [t\\_TrcvStdbyDelay\[](#page-20-2)] [FE\\_TRCV\\_STANDBY](#page-21-12)

vPOC!Freeze )

T13 [ [reqComMode](#page-17-6) = [NoCom](#page-17-1) ] [FE\\_DEM\\_SYNC\\_LOSS\\_PASSED](#page-21-7)

[reqComMode](#page-17-6) = [FullCom](#page-17-3)

FrSMIsWakeupEcu)

T101 [ vPOC!State = Normal Active

vPOC!Freeze)

[reqComMode](#page-17-6) = [FullCom](#page-17-3)

T12 [ [reqComMode](#page-17-6) = [NoCom](#page-17-1) ] cance[l t1](#page-19-2)

vPOC!Freeze

vPOC!SlotMode *=* AllSlots]

 *[\( FrSmCheckWakeupReason](#page-18-2)* 

28 of 76 Document ID 254: AUTOSAR\_SWS\_FlexRayStateManager

[wakeupType](#page-17-8) := [SingleChannelWakeup](#page-17-9) [FE\\_DEM\\_SYNC\\_LOSS](#page-21-11)[FE\\_STOP\\_FRIF](#page-21-9)

[wakeupType](#page-17-8) := [SingleChannelWakeup](#page-17-9)

[FE\\_CONFIG](#page-21-0) [FE\\_WAKEUP](#page-20-4) [startupCounter](#page-17-7) := 1

[FE\\_CONFIG](#page-21-0) [FE\\_WAKEUP](#page-20-4) [startupCounter](#page-17-7) := 1

start [t\\_TrcvStdbyDelay](#page-20-2)

[startupCounter](#page-17-7) := 1

[FE\\_WAKEUP](#page-20-4) start [t1](#page-19-2) start [t3](#page-20-1)

*NOT […] guard condition for transition*

Note: If synchronization is lost after [FullCom](#page-17-3) has been reached, the [FrSM](#page-58-2) module will

Rationale: The loss of synchronization may be a local problem of the ECU. Thus the

Note: If resynchronization cannot be achieved before [t2](#page-20-3) expires (see FrSm076 and FrSm077), the same wakeup and startup procedure as for the initial synchronization

first try to bring the FlexRay CC to the startup state without allowing cold start.

ECU should first try to re-integrate without disturbing the cluster.

[FE\\_STARTUP\\_ERROR\\_IND](#page-22-1)

[wakeupTransmitted](#page-17-5) := false [busTrafficDetected](#page-17-4) := false

[wakeupType](#page-17-8) := [DualChannelWakeupForward](#page-17-11) [FE\\_SET\\_WU\\_CHANNEL\\_FORWARD](#page-21-2)

start [t1](#page-19-2) start [t3](#page-20-1)

start [t1](#page-19-2) start [t3](#page-20-1)

*Transition*

T20b [ (vPOC!State = Halt

T20c [ (vPOC!State = Halt

T21 [ (vPOC!State = Halt

 

 

 

> 

T34 [ [wakeupFinished](#page-19-4)

*(*  

T40 [\[lowNumberOfColdstarters\]](#page-19-10)

]

T41 [

*Legend:*

⌋ ()

will be used.

[startupCounter:](#page-17-7)

*Event [Condition] Actions*

vPOC!Freeze)

vPOC!Freeze)

T30 [t3\[](#page-20-1)] [FE\\_DEM\\_STATUS\\_FAILED](#page-21-13)

T31 [\[t3\\_IsNotActive\]](#page-19-9) [FE\\_STARTUP\\_ERROR\\_IND](#page-22-1) T32 [\[t3\\_IsNotActive\]](#page-19-9) [FE\\_STARTUP\\_ERROR\\_IND](#page-22-1) T33 [\[t3\\_IsNotActive\]](#page-19-9) [FE\\_STARTUP\\_ERROR\\_IND](#page-22-1)

*AND* start t: *start timer t*

*OR* cancel t*: stop timer t*

*:= assignment t1 […] t1 has expired*

[reqComMode](#page-17-6) [= FullCom](#page-17-3)

[reqComMode](#page-17-6) [= FullCom](#page-17-3)

FrSMIsWakeupEcu]

vPOC!Freeze)

[reqComMode](#page-17-6) = [FullCom](#page-17-3)

[FrSMNumWakeupPatterns](#page-18-4) > 1

[wakeupTransmitted](#page-17-5)

*[busTrafficDetected](#page-17-4) )*

[lowNumberOfColdstarters\]](#page-19-10)

[wakeupType](#page-17-8) = [DualChannelWakeup](#page-17-10)

FrSMIsWakeupEcu

*[FrSmCheckWakeupReason](#page-18-2)*

*[FrSmCheckWakeupReason](#page-18-2)*

*[t\\_TrcvStdbyDelay\\_IsActive\]](#page-19-8)*

29 of 76 Document ID 254: AUTOSAR\_SWS\_FlexRayStateManager

Note: If the startup of a FlexRay cluster is not successful (i.e. timer [t2](#page-20-3) expires), the FrSM module will repeat the startup procedure depending on the value of the counter

If [startupCounter](#page-17-7) does not exceed the threshold [FrSMStartupRepetitionsWithWakeup,](#page-18-1) the startup procedure will be repeated

If [startupCounter](#page-17-7) exceeds the threshold [FrSMStartupRepetitionsWithWakeup](#page-18-1) but does not exceed the threshold [FrSMStartupRepetitions,](#page-18-7) the startup

Note: When the timer [t3](#page-20-1) expires, the FrSM will report the production error

Note: After timer [t3](#page-20-1) has expired, the FrSM will call FrNm\_StartupError until either synchronisation has been achieved or [NoCom](#page-17-1) is requested (see FrSm160 and

Note: When the counter [startupCounter](#page-17-7) exceeds the threshold [FrSMStartupRepetitions,](#page-18-7) an ECU that has been configured as a coldstart node will stop performing coldstart attempts. However, if another ECU performs a coldstart,

Note: If no threshold [FrSMStartupRepetitions](#page-18-7) has been configured, an ECU that has been configured as a coldstart node will not stop performing coldstart attempts until

Rationale: If the RX path of a FlexRay CC is faulty, an ECU performing a wakeup or coldstart could disturb the FlexRay communication as it will not be able to detect any collision. Thus, an unlimited number of coldstart attempts could lead to a continuous

**[SWS\_FrSM\_00149]** ⌈When a call of a function of the FlexRay Interface API returns a failure (e.g. E\_NOT\_OK), the FrSM shall ignore this return value and continue with

Rationale: When the FlexRay Interface returns E\_NOT\_OK in a production environment, a production error has been reported to DEM. This will usually trigger

The FlexRay State Manager configuration tool reads the ECU configuration description of the FlexRay Interface as the mapping of controllers to clusters is

either synchronisation has been achieved or [NoCom](#page-17-1) is requested.

<span id="page-29-1"></span>contained in the FlexRay Interface configuration description.

including the wakeup.

FRSM\_E\_CLUSTER\_STARTUP.

the ECU will join the coldstart.

disturbance of the FlexRay communication.

<span id="page-29-0"></span>the reinitialization of the FlexRay stack.

**7.4 Configuration description**

**7.5 Error classification**

may occur in BSW modules.

FrSm161).

the transition. ⌋ ()

procedure will be repeated without wakeup.

30 of 76 Document ID 254: AUTOSAR\_SWS\_FlexRayStateManager

Software Modules" [\[12\]](#page-8-3) describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which

Section 7.x "Error Handling" of the document "General Specification of Basic

*code*

FRSM\_E\_ PARAM\_ POINTER

HANDLE 0x02

UNINIT 0x03

MODE 0x04

FAILED 0x05

Based on this foundation, the following section specifies particular errors arranged in

*Type of error Related error* 

Invalid network handle parameter FRSM\_E\_INV\_

Invalid communication mode requested FRSM\_E\_INV\_

Initialization failed FRSM\_INIT\_

FrSM module was not initialized FRSM\_E\_

Invalid pointer in parameter list. In case of this error, the API service shall return immediately without any further action, beside reporting

the respective subsections below.

<span id="page-30-0"></span>**7.5.1 Development Errors**

**[SWS\_FrSM\_91001]**⌈

this development error.

**7.5.2 Runtime Errors**

**7.5.3 Transient Faults**

<span id="page-30-2"></span>There are no runtime errors.

<span id="page-30-3"></span>There are no transient faults.

**7.5.4 Production Errors**

*Detection Criteria:*

**7.5.4.1 FRSM\_E\_CLUSTER\_STARTUP**

*Recommended DTC:* Assigned by DEM

*Error Name:* FRSM\_E\_CLUSTER\_STARTUP *Short Description:* FlexRay cluster startup failure.

<span id="page-30-1"></span>⌋()

31 of 76 Document ID 254: AUTOSAR\_SWS\_FlexRayStateManager

Fail FlexRay controller has not reached the state normal active

Pass FlexRay controller has reached the state normal active

*Long Description:* FlexRay controller has not reached the state *normal active* within the configured time after FlexRay startup.

within the time [t3](#page-20-1)

AUTOSAR CP R22-11

*Error value*

0x01

*Secondary Parameters:* None

*Time Required:* FrSMDurationT3 *Monitor Frequency* Continuous *MIL illumniation:* Assigned by DEM

*Recommended DTC:* Assigned by DEM

*Detection Criteria:*

*Secondary Parameters:* None

*Monitor Frequency* Continuous *MIL illumniation:* Assigned by DEM

<span id="page-31-0"></span>**7.5.5 Extended Production Errors**

There are no extended production errors.

**7.5.4.2 FRSM\_E\_CLUSTER\_SYNC\_LOSS**

*Short Description:* FlexRay synchronization loss.

*Error Name:* FRSM\_E\_CLUSTER\_SYNC\_LOSS

startup.

*Time Required:* Depends on FlexRay configuration.

*Long Description:* FlexRay controller has lost synchronization after successful

released.

Fail FlexRay controller has lost synchronization after it has

Pass FlexRay controller has reached the state normal active or the request for FlexRay communication has been

reached state normal active.

32 of 76 Document ID 254: AUTOSAR\_SWS\_FlexRayStateManager

<span id="page-32-0"></span>**8 API specification**

In this chapter all types included from the following modules are listed:

*Module Header File Imported Type*

ComM Rte\_ComM\_Type.h ComM\_ModeType

ComStack\_Types ComStack\_Types.h NetworkHandleType

FrIf FrIf.h FrIf\_StateTransitionType

Rte\_Dem\_Type.h Dem\_EventIdType

Fr\_GeneralTypes.h Fr\_ChannelType

Fr\_GeneralTypes.h Fr\_ErrorModeType

Fr\_GeneralTypes.h Fr\_POCStateType

Fr\_GeneralTypes.h Fr\_POCStatusType

Fr\_GeneralTypes.h Fr\_SlotModeType

Fr\_GeneralTypes.h Fr\_StartupStateType

Fr\_GeneralTypes.h Fr\_WakeupStatusType

Fr\_GeneralTypes.h FrTrcv\_TrcvModeType

Std\_Types.h Std\_ReturnType

Std\_Types.h Std\_VersionInfoType

Fr\_GeneralTypes.h FrTrcv\_TrcvWUReasonType

Rte\_Dem\_Type.h Dem\_EventStatusType

<span id="page-32-1"></span>**8.1 Imported types** 

**[SWS\_FrSM\_00095]**⌈

Dem

Fr

FrTrcv

Std

<span id="page-32-2"></span>⌋()

**8.2 Type definitions**

<span id="page-32-3"></span>**8.2.1 FrSM\_ConfigType**

*Name* FrSM\_ConfigType

**[SWS\_FrSM\_00198]**⌈

*Kind* Structure

33 of 76 Document ID 254: AUTOSAR\_SWS\_FlexRayStateManager

*Description* This type contains the implementation-specific post build time configuration structure

that is for FrSM\_Init.

*Available* 

<span id="page-33-0"></span>⌋()

*Range*

*Available* 

⌋()

*via* FrSm.h

*via* FrSm.h

**[SWS\_FrSM\_00199]**⌈

*Kind* Enumeration

**8.2.2 FrSM\_BswM\_StateType**

*Name* FrSM\_BswM\_StateType

CurrentState.

34 of 76 Document ID 254: AUTOSAR\_SWS\_FlexRayStateManager

*Description* This type defines the states that are reported to the BswM using BswM\_FrSM\_

FRSM\_BSWM\_READY 0x00 --

FRSM\_BSWM\_READY\_ECU\_PASSIVE 0x01 --

FRSM\_BSWM\_STARTUP 0x02 --

FRSM\_BSWM\_STARTUP\_ECU\_PASSIVE 0x03 --

FRSM\_BSWM\_WAKEUP 0x04 --

FRSM\_BSWM\_WAKEUP\_ECU\_PASSIVE 0x05 --

FRSM\_BSWM\_HALT\_REQ 0x06 --

FRSM\_BSWM\_HALT\_REQ\_ECU\_PASSIVE 0x07 --

FRSM\_BSWM\_KEYSLOT\_ONLY 0x08 --

FRSM\_BSWM\_KEYSLOT\_ONLY\_ECU\_PASSIVE 0x09 --

FRSM\_BSWM\_ONLINE 0x0A --

FRSM\_BSWM\_ONLINE\_ECU\_PASSIVE 0x0B --

FRSM\_BSWM\_ONLINE\_PASSIVE 0x0C --

FRSM\_BSWM\_ONLINE\_PASSIVE\_ECU\_PASSIVE 0x0D --

FRSM\_LOW\_NUMBER\_OF\_COLDSTARTERS 0x0E --

FRSM\_LOW\_NUMBER\_OF\_COLDSTARTERS\_ECU\_PASSIVE 0x0F --

<span id="page-34-0"></span>**8.3 Function definitions**

*Service Name* FrSm\_Init

*Service ID [hex]* 0x01

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* FrSm.h

⌋(SRS\_BSW\_00405, SRS\_BSW\_00438)

[T00.](#page-25-0) ⌋ (SRS\_BSW\_00438, SRS\_BSW\_00101)

(SRS\_BSW\_00438, SRS\_BSW\_00483)

initialization. ⌋ (SRS\_BSW\_00438)

<span id="page-34-2"></span>**8.3.2 FrSM\_RequestComMode** 

*Service Name* FrSM\_RequestComMode

<span id="page-34-3"></span>**[SWS\_FrSM\_00020]**⌈

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

**8.3.1 FrSM\_Init**

*Syntax*

<span id="page-34-4"></span>**[SWS\_FrSM\_00013]**⌈

<span id="page-34-1"></span>This is a list of functions provided for upper layer modules.

void FrSm\_Init (

*Description* Initializes the FlexRay State Manager.

)

const FrSM\_ConfigType\* FrSM\_ConfigPtr

*Parameters (in)* FrSM\_ConfigPtr Pointer to a selected configuration structure

**[SWS\_FrSM\_00126]** ⌈The [FrSM\\_Init](#page-34-4) function shall initialize the state machines for all FlexRay clusters and set them into the state [FRSM\\_READY,](#page-16-1) i.e. perform transition

**[SWS\_FrSM\_00127]** ⌈The [FrSM\\_Init](#page-34-4) function shall internally store the configuration data address to enable subsequent API calls to access the configuration data. ⌋

**[SWS\_FrSM\_00128]** ⌈If development error detection is enabled (FrSMDevErrorDetect is ON), the [FrSM\\_Init](#page-34-4) function shall remember internally the successful initialization for other API functions to check for proper module

35 of 76 Document ID 254: AUTOSAR\_SWS\_FlexRayStateManager

This parameter identifies the FlexRay cluster for which a

communication mode is requested.

E\_OK: Request accepted

E\_NOT\_OK: Request not accepted

*Description* This API function is used by the ComM to startup or shutdown the communication

**[SWS\_FrSM\_00021]** ⌈The [FrSM\\_RequestComMode](#page-34-3) function shall store the

The next activation of the [FrSM\\_MainFunction](#page-40-2) will then process this request when

Note, that the state machine definition in section [7.2](#page-15-2) refers to this stored request as

<span id="page-35-0"></span>**[SWS\_FrSM\_00022]** ⌈If [NoCom](#page-17-1) is requested after [FullCom](#page-17-3) has been reached (i.e. when the FrSM state machine of the corresponding cluster is in state [FRSM\\_ONLINE,](#page-16-6) [FRSM\\_KEYSLOT\\_ONLY](#page-16-8), [FRSM\\_LOW\\_NUMBER\\_OF\\_COLD-](#page-16-10)[STARTERS](#page-16-10) or [FRSM\\_ONLINE\\_PASSIVE](#page-16-7)), the [FrSM\\_RequestComMode](#page-34-3) function shall immediately process the corresponding transition of the state machine (see section

Rationale of [SWS\\_FrSM\\_00022:](#page-35-0) This shall ensure that the [NoCom](#page-17-1) request will stop the participation of the ECU in the FlexRay communication at the end of the current

ComM\_Mode This parameter holds the requested communication mode.

Std\_ReturnType FrSM\_RequestComMode ( NetworkHandleType NetworkHandle, ComM\_ModeType ComM\_Mode

36 of 76 Document ID 254: AUTOSAR\_SWS\_FlexRayStateManager

**[SWS\_FrSM\_00141]** ⌈If ComM\_Mode has the value COMM\_SILENT\_COMMUNICATION, the FrSM shall not store the requested communication mode and return E\_NOT\_OK. In case development error detection is

*Syntax*

)

*Reentrancy* Reentrant for different FlexRay clusters

on a FlexRay cluster.

processing the state machine of the corresponding cluster.

Network Handle

*Sync/Async* Asynchronous

*Service ID [hex]* 0x02

*(inout)* None

*(out)* None

*Available via* FrSm.h

[reqComMode.](#page-17-6) ⌋ ()

[7.2\)](#page-15-2). ⌋ ()

FlexRay cycle.

requested communication mode.

*Return value* Std\_Return-

Type

*Parameters (in)*

*Parameters* 

*Parameters* 

⌋()

enabled, the FrSM shall additionally raise the development error code

**[SWS\_FrSM\_00018]** ⌈If development error detection is enabled and the parameter NetworkHandle has an invalid value, the [FrSM\\_RequestComMode](#page-34-3) function shall raise the development error code FRSM\_E\_INV\_HANDLE and the [FrSM\\_RequestComMode](#page-34-3) function shall return E\_NOT\_OK. ⌋ (SRS\_BSW\_00369,

**[SWS\_FrSM\_00019]** ⌈If development error detection is enabled and the parameter ComM\_Mode has an invalid value, the [FrSM\\_RequestComMode](#page-34-3) function shall raise the development error code FRSM\_E\_INV\_MODE and the [FrSM\\_RequestComMode](#page-34-3)

**[SWS\_FrSM\_00061]** ⌈If development error detection is enabled and the FrSM module has not been initialized using [FrSM\\_Init,](#page-34-4) the [FrSM\\_RequestComMode](#page-34-3) function shall raise the development error code FRSM\_E\_UNINIT and the function [FrSM\\_RequestComMode](#page-34-3) shall return E\_NOT\_OK. ⌋ (SRS\_BSW\_00406,

Std\_ReturnType FrSM\_GetCurrentComMode (

Handle Handle of communication network

mode shall be stored

E\_OK: Request accepted

been initialized using FrSM\_Init.

*Description* This API function can be used to determine the current communication mode of a

 NetworkHandleType NetworkHandle, ComM\_ModeType\* ComM\_ModePtr

FRSM\_E\_INV\_MODE. ⌋ (SRS\_BSW\_00350)

function shall return E\_NOT\_OK. ⌋ (SRS\_BSW\_00350)

SRS\_BSW\_00323, SRS\_BSW\_00350)

**8.3.3 FrSM\_GetCurrentComMode** 

)

*Service Name* FrSM\_GetCurrentComMode

*Reentrancy* Reentrant for different FlexRay clusters

ComM\_Mode

FlexRay cluster.

Ptr

Type

<span id="page-36-0"></span>SRS\_BSW\_00350)

*Syntax*

<span id="page-36-1"></span>**[SWS\_FrSM\_00024]**⌈

*Service ID [hex]* 0x03

*Sync/Async* Synchronous

*Parameters (in)* Network

*(inout)* None

*Return value* Std\_Return-

*Available via* FrSm.h

*Parameters* 

*Parameters* 

*(out)*

37 of 76 Document ID 254: AUTOSAR\_SWS\_FlexRayStateManager

Pointer to the memory location where the current communication

E\_NOT\_OK: Request was not accepted as the FrSM has not

**[SWS\_FrSM\_00025]** ⌈The [FrSM\\_GetCurrentComMode](#page-36-1) function shall write the current communication mode of the corresponding FlexRay cluster into the given

**[SWS\_FrSM\_00026]** ⌈The [FrSM\\_GetCurrentComMode](#page-36-1) function shall determine the

If the FrSM state machine for the FlexRay cluster determined by NetworkHandle is in state [FRSM\\_ONLINE](#page-16-6) or [FRSM\\_LOW\\_NUMBER-](#page-16-10) [\\_OF\\_COLDSTARTERS,](#page-16-10) the communication mode is COMM\_FULL\_COM-

In any other case, the communication mode is COMM\_NO\_COMMUNI-

**[SWS\_FrSM\_00027]** ⌈If development error detection is enabled and the parameter NetworkHandle has an invalid value, the [FrSM\\_GetCurrentComMode](#page-36-1) function shall raise the development error code FRSM\_E\_INV\_HANDLE and the [FrSM\\_GetCurrentComMode](#page-36-1) function shall return E\_NOT\_OK. ⌋ (SRS\_BSW\_00350)

**[SWS\_FrSM\_00028]** ⌈If development error detection is enabled and the parameter ComM\_ModePtr equals NULL\_PTR, the [FrSM\\_GetCurrentComMode](#page-36-1) function shall raise the development error code FRSM\_E\_PARAM\_POINTER and the [FrSM\\_GetCurrentComMode](#page-36-1) function shall return E\_NOT\_OK. ⌋ (SRS\_BSW\_00369,

**[SWS\_FrSM\_00060]** ⌈If development error detection is enabled and the FrSM module has not been initialized using [FrSM\\_Init,](#page-34-4) the [FrSM\\_GetCurrentComMode](#page-36-1) function shall raise the development error code FRSM\_E\_UNINIT and the [FrSM\\_GetCurrentComMode](#page-36-1) function shall return E\_NOT\_OK. ⌋ (SRS\_BSW\_00406,

⌋()

memory location. ⌋ ()

communication mode as follows:

MUNICATION.

SRS\_BSW\_00323, SRS\_BSW\_00350)

**8.3.4 FrSM\_GetVersionInfo**

*Service Name* FrSM\_GetVersionInfo

)

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*(in)* None

*Parameters* None

void FrSM\_GetVersionInfo ( Std\_VersionInfoType\* versioninfo

**[SWS\_FrSM\_00029]**⌈

<span id="page-37-0"></span>SRS\_BSW\_00350)

*Syntax*

*Service ID* 

*Parameters* 

*[hex]* 0x04

CATION. ⌋ (SRS\_BSW\_00483)

38 of 76 Document ID 254: AUTOSAR\_SWS\_FlexRayStateManager

*(inout)*

*Parameters* 

*Description*

*Return value* None

*Available via* FrSm.h

⌋(SRS\_BSW\_00407)

<span id="page-38-0"></span>**8.3.5 FrSM\_AllSlots**

<span id="page-38-1"></span>**[SWS\_FrSM\_00172]**⌈

*Service ID [hex]* 0x05

*Parameters (in)* Network

*(inout)* None

*(out)* None

*Available via* FrSm.h

*Return value* Std\_Return-

*Syntax*

*Parameters* 

*Parameters* 

*Service Name* FrSm\_AllSlots

*Sync/Async* Asynchronous

)

Handle

Type

includes:

header file.

 Module Id Vendor Id

39 of 76 Document ID 254: AUTOSAR\_SWS\_FlexRayStateManager

E\_OK: Request accepted

*Description* This API function can be used to leave the KeySlotOnlyMode.

communication mode is requested.

E\_NOT\_OK: Request not accepted

*(out)* versioninfo Pointer to where to store the version information of this module.

Vendor specific version numbers (BSW00407).

parameter: FRSM\_VERSION\_INFO\_API

Std\_ReturnType FrSm\_AllSlots ( NetworkHandleType NetworkHandle

*Reentrancy* Reentrant for different FlexRay clusters

This service returns the version information of this module. The version information

This function shall be pre compile time configurable On/Off by the configuration

Hint: If source code for caller and callee of this function is available this function should be realized as a macro. The macro should be defined in the modules

This parameter identifies the FlexRay cluster for which a

[**SWS\_FrSM\_00197**]⌈ The [FrSM\\_AllSlots](#page-38-1) function shall be pre compile time

**[SWS\_FrSM\_00171]** ⌈The [FrSM\\_AllSlots](#page-38-1) function shall call FrIf\_AllSlots for each controller of the FlexRay cluster. It shall return E\_OK if each of these calls returned

**[SWS\_FrSM\_00168]** ⌈If development error detection is enabled and the parameter NetworkHandle has an invalid value, the [FrSM\\_AllSlots](#page-38-1) function shall raise the development error code FRSM\_E\_INV\_HANDLE and the [FrSM\\_AllSlots](#page-38-1) function

**[SWS\_FrSM\_00169]** ⌈If development error detection is enabled and the FrSM module has not been initialized using FrSM\_Init, the [FrSM\\_AllSlots](#page-38-1) function shall raise the development error code FRSM\_E\_UNINIT and the [FrSM\\_AllSlots](#page-38-1) function

This parameter determines whether all FlexRay clusters are set

configurable ON/OFF by the configuration parameter FrSMAllSlotsSupport ⌋()

shall return E\_NOT\_OK. ⌋ (SRS\_BSW\_00369, SRS\_BSW\_00323, SRS\_BSW\_00350)

E\_OK, otherwise [FrSM\\_AllSlots](#page-38-1) shall return E\_NOT\_OK. ⌋ ()

shall return E\_NOT\_OK. ⌋ (SRS\_BSW\_00406, SRS\_BSW\_00350)

Std\_ReturnType FrSm\_SetEcuPassive (

boolean FrSM\_Passive

<span id="page-39-0"></span>**8.3.6 FrSM\_SetEcuPassive**

*Service Name* FrSm\_SetEcuPassive

)

**[SWS\_FrSM\_00174]**⌈

*Service ID [hex]* 0x06

*Parameters (in)* FrSM\_

*(inout)* None

*(out)* None

*Available via* FrSm.h

*Return value* Std\_Return-

*Parameters* 

*Parameters* 

⌋()

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

Passive

Type

only mode.

*Syntax*

⌋()

40 of 76 Document ID 254: AUTOSAR\_SWS\_FlexRayStateManager

**[SWS\_FrSM\_00177]** ⌈The [FrSM\\_SetEcuPassive](#page-39-0) function shall set the state of all FrSM state machines to [FRSM\\_ECU\\_PASSIVE](#page-16-3) if the parameter FrSM\_Passive

to passive, i.e. receive only.

E\_OK: Request accepted

*Description* This API function can be used to set all FlexRay clusters of the ECU to a receive

E\_NOT\_OK: Request not accepted

evaluates to true, otherwise it shall set the state of all FrSM state machines to

**[SWS\_FrSM\_00178]** ⌈If the state machine of a FlexRay cluster is not in state

**[SWS\_FrSM\_00179]** ⌈If development error detection is enabled and the FrSM module has not been initialized using FrSM\_Init, the [FrSM\\_SetEcuPassive](#page-39-0) function

[FrSM\\_SetEcuPassive](#page-39-0) function shall return E\_NOT\_OK. ⌋ (SRS\_BSW\_00406,

the function shall execute [FE\\_TRCV\\_NORMAL](#page-21-1) for this cluster. ⌋ ()

shall raise the development error code FRSM\_E\_UNINIT and the

**8.5.1 FrSM\_MainFunction\_<FrSMCluster.ShortName>**

 void )

*Service Name* FrSM\_MainFunction\_<FrSMCluster.ShortName>

[FRSM\\_READY](#page-16-1) (i.e. the transceivers of the FlexRay cluster are not in standby mode),

The FlexRay State Manager does not provide any call-back API services to other

These functions are directly called by Basic Software Scheduler. The following functions shall have no return value and no parameter. All functions shall be non

void FrSM\_MainFunction\_<FrSMCluster.ShortName> (

[FRSM\\_ECU\\_ACTIVE.](#page-16-2) ⌋ ()

**8.4 Call-back notifications**

**8.5 Scheduled functions**

<span id="page-40-0"></span>SRS\_BSW\_00350)

<span id="page-40-1"></span>BSW modules.

<span id="page-40-2"></span>reentrant.

*Syntax*

**[SWS\_FrSM\_00118]**⌈

*Service ID [hex]* 0x80

*Available via* SchM\_FrSm.h

*Description* --

⌋(SRS\_BSW\_00373)

41 of 76 Document ID 254: AUTOSAR\_SWS\_FlexRayStateManager

**[SWS\_FrSM\_00047]** ⌈The [FrSM\\_MainFunction](#page-40-2) shall determine the POC status of all

This document is based on the assumption that there is always a unique POC state

**[SWS\_FrSM\_00192]** ⌈If the optional configuration parameter FrSMMinNumberOfColdstarter is configured, the [FrSM\\_MainFunction](#page-40-2) shall determine

FlexRay CC that are connected to the corresponding FlexRay cluster.

the number startup frames by calling FrIf\_GetNumOfStartupFrames. ⌋ ()

for every FlexRay cluster (see [Limitations](#page-10-1) in section [4.1\)](#page-10-1). ⌋ ()

**[SWS\_FrSM\_00048]** ⌈After determining the POC status and optionally the number of startup frames, the [FrSM\\_MainFunction](#page-40-2) shall process the state machine of the

Note: The [FrSM\\_MainFunction](#page-40-2) shall be called cyclically with a cycle time that is

Rationale: The [FrSM\\_MainFunction](#page-40-2) should be called at least once per FlexRay cycle. As the POC status only changes once per cycle, multiple invocations per

Note: After [FullCom](#page-17-3) has been reached, the invocation of the [FrSM\\_MainFunction](#page-40-2) can optionally be synchronized to the FlexRay global time to ensure that the [FrSM\\_Main-](#page-40-2)[Function](#page-40-2) is activated once per FlexRay cycle. However, this is outside of the scope of

Note: In case of very short FlexRay cycle times the [FrSM\\_MainFunction](#page-40-2) can optionally be called with a cycle time that is larger than the FlexRay cycle time. However, this is outside of the scope of this specification as it can lead to increased

**[SWS\_FrSM\_00181]** ⌈If the FrSM module has not been initialized using [FrSM\\_Init,](#page-34-4) the [FrSM\\_MainFunction](#page-40-2) function shall shall return immediately without performing

This chapter defines all interfaces which are required to fulfill the core functionality of

SM.h Function called by FrSM to indicate its current state.

with means of the RTE and BswM.

FrIf\_AllowColdstart FrIf.h Wraps the FlexRay Driver API function Fr\_AllowColdstart().

not be used.

Indication of the actual bus mode by the corresponding Bus State Manager. ComM shall propagate the indicated state to the users

Wraps the FlexRay Transceiver Driver API function FrTrcv\_Clear TransceiverWakeup(). The enum value "FR\_CHANNEL\_AB" shall

corresponding cluster. ⌋ ()

FlexRay cycle have no benefit.

**8.6 Expected Interfaces**

**8.6.1 Mandatory Interfaces**

the module.

BswM\_FrSM\_- CurrentState

ComM\_BusSM\_-

FrIf\_Clear-

**[SWS\_FrSM\_00096]**⌈

*API Function Header* 

ModeIndication ComM.h

TransceiverWakeup FrIf.h

this specification.

shorter than or equal to the FlexRay cycle duration.

startup time and to undetected POC status changes.

<span id="page-41-0"></span>any functionality and without raising any errors. ⌋ (SRS\_BSW\_00450)

<span id="page-41-1"></span>In this chapter all interfaces required from other modules are listed.

*File Description*

BswM\_Fr

FrIf\_ControllerInit FrIf.h Initialized a FlexRay CC.

42 of 76 Document ID 254: AUTOSAR\_SWS\_FlexRayStateManager

Wraps the FlexRay Transceiver Driver API function FrTrcv\_Get TransceiverWUReason(). The enum value "FR\_CHANNEL\_AB"

Wraps the FlexRay Transceiver Driver API function FrTrcv\_Set TransceiverMode(). The enum value "FR\_CHANNEL\_AB" shall

Called by SW-Cs or BSW modules to report monitor status information to the Dem. BSW modules calling Dem\_SetEventStatus can safely ignore the return value. This API will be available only if ({Dem/DemConfigSet/ DemEventParameter/DemEventReportingType} == STANDARD\_

Wraps the FlexRay Driver API function Fr\_GetNumOfStartupFrames and gets a list of the current number of startup frames seen on the cluster. See

FrIf.h Wraps the FlexRay Driver API function Fr\_GetWakeupRxStatus and gets the wakeup received information from the FlexRay controller.

FrIf.h Wraps the FlexRay Driver API function Fr\_SetWakeupChannel(). The enum value "FR\_CHANNEL\_AB" shall not be used.

FrIf\_GetPOCStatus FrIf.h Wraps the FlexRay Driver API function Fr\_GetPOCStatus().

Communication FrIf.h Wraps the FlexRay Driver API function Fr\_HaltCommunication().

Communication FrIf.h Wraps the FlexRay Driver API function Fr\_StartCommunication().

shall not be used.

FrIf\_SendWUP FrIf.h Wraps the FlexRay Driver API function Fr\_SendWUP().

FrIf\_SetState FrIf.h Requests FrIf state machine transition.

not be used.

This chapter defines all interfaces, which are required to fulfill an optional

FrIf\_GetTransceiver-WUReason FrIf.h

FrIf\_SetTransceiver-Mode FrIf.h

**8.6.2 Optional Interfaces**

functionality of the module.

*Header* 

FrIf.h

*File Description*

REPORTING)

FrIf\_AllSlots FrIf.h Wraps the FlexRay Driver API function Fr\_AllSlots

Error Det.h Service to report development errors.

**[SWS\_FrSM\_00097]**⌈

EventStatus Dem.h

FrIf\_Halt-

FrIf\_Start-

<span id="page-42-0"></span>⌋()

*API Function*

Dem\_Set-

Det\_Report-

FrIf\_GetNum-OfStartup-Frames

FrIf\_Get-WakeupRx-Status

FrIf\_Set-Wakeup-Channel

FrNm\_-

43 of 76 Document ID 254: AUTOSAR\_SWS\_FlexRayStateManager

StartupError FrNm.h This function is called by the FrSM when synchronization of the FlexRay

cluster could not be achieved.

variable vStartupPairs of [12] for details.

true: ECU lost synchronization to the FlexRay cluster. false: ECU can synchronize to the FlexRay cluster or request for full communication has been released after the ECU lost its synchronization to the Flex

This function is called with parameter SyncLossErrorStatus = true when the ECU loses its synchronization to the FlexRay cluster. The function is called with parameter SyncLossErrorStatus = false either when the ECU can synchronize to the FlexRay cluster or when the request for full communication has been released after the ECU

<span id="page-43-0"></span>⌋()

**8.6.3 Configurable Interfaces**

**[SWS\_FrSM\_00190]**⌈

)

Network

SyncLoss ErrorStatus

*Sync/Async* Synchronous

*Service* 

*Syntax*

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

⌋()

*(inout)* None

*(out)* None

*Return value* None

*Available via* FrSm\_Externals.h

*(in)*

**8.6.3.1 <Cdd>\_SyncLossErrorIndication**

*Name* <Cdd>\_SyncLossErrorIndication

*Reentrancy* Reentrant for different FlexRay clusters

void <Cdd>\_SyncLossErrorIndication ( NetworkHandleType NetworkHandle, boolean SyncLossErrorStatus

Handle Handle of FlexRay cluster

Ray cluster.

lost its synchronization to the FlexRay cluster.

released after the ECU lost its synchronization to the FlexRay cluster.

44 of 76 Document ID 254: AUTOSAR\_SWS\_FlexRayStateManager

The name of this function can be configured using the configuration parameter FrMmSyncLossErrorIndicationName (see chapter [10\)](#page-57-0). The FlexRay State Manager will call this function when the ECU looses its synchronization to the FlexRay cluster, after it could synchronize to the FlexRay cluster or when the FullCom request is

«module» FrIf

*(from FrIf)*

<span id="page-44-0"></span>**9 Sequence diagrams**

«module» ComM

«module» FrSm

*(from FrSm)*

FrIf\_Init::FrIf\_Init(ConfigPtr)

*(from ComM)*

FrSm\_Init::FrSm\_Init (FrSM\_ConfigPtr)

<span id="page-44-1"></span>**9.1 Initialization**

«module» EcuM

*(from EcuM\_fix)*

45 of 76 Document ID 254: AUTOSAR\_SWS\_FlexRayStateManager

46 of 76 Document ID 254: AUTOSAR\_SWS\_FlexRayStateManager

<span id="page-45-0"></span>**9.2 Single Channel Wakeup**

«module» FrIf *(from FrIf)*

> No wakeup by bus

«module» ComM *(from ComM)*

«module» BswM *(from BswM)*

«module» SchM *(from SchM)*

FrSM\_RequestComMode(NetworkHandle, COMM\_FULL\_COM)

loop

«module» FrSm *(from FrSm)*

FrSM\_MainFunction\_<FrSMCluster.ShortName>

loop for all CtrlIdx of CC assigned to cluster

TrcvWUReasonPtr)

loop for all CtrlIdx of CC assigned to cluster

FrIf\_GetWakeupRxStatus(CtrlIdx)

FrIf\_SetTransceiverMode(CtrlIdx, ChnIdx, FRTRCV\_TRCVMODE\_NORMAL)

0, 0

FrIf\_GetTransceiverWUReason(CtlIdx, CHnlIdx,

FRTRCV\_WU\_POWER\_ON

loop for all CtrlIdx of CC assigned to cluster

FrIf\_SendWUP(CtrlIdx)

loop for all CtrlIdx of CC assigned to cluster

FR\_POCSTATE\_WAKEUP

FrIf\_GetPOCStatus(CtrlIdx, POCStatusPtr)

FR\_POCSTATE\_READY

FrIf\_GetPOCStatus(CtrlIdx, POCStatusPtr)

loop for all CtrlIdx of CC assigned to cluster

loop for all CtrlIdx of CC assigned to cluster

FrIf\_StartCommunication(CtrlIdx)

loop for all CtrlIdx of CC assigned to cluster

FrIf\_AllowColdstart(CtrlIdx)

47 of 76 Document ID 254: AUTOSAR\_SWS\_FlexRayStateManager

alt FrSmIsColdstartEcu

BswM\_FrSM\_CurrentState(FRSM\_STARTUP)

FrSM\_MainFunction\_<FrSMCluster.ShortName>

FrSM\_MainFunction\_<FrSMCluster.ShortName>

BswM\_FrSM\_CurrentState(FRSM\_WAKEUP)

«module» FrSm

«module» Dem

*(from Dem)*

FrSM\_MainFunction\_<FrSMCluster.ShortName>

FrSM\_MainFunction\_<FrSMCluster.ShortName>

BswM\_FrSM\_CurrentState(FRSM\_ONLINE)

ComM\_BusSM\_ModeIndication(NetworkHandle, COMM\_FULL\_COM)

*(from FrSm)*

Dem\_SetEventStatus

(FRSM\_E\_CLUSTER\_STARTUP, PASSED)

loop for all CtrlIdx of CC assigned to cluster

FrIf\_GetPOCStatus(CtrlIdx, POCStatusPtr)

FR\_POCSTATE\_STARTUP

FR\_POCSTATE\_NORMAL\_ACTIVE

FrIf\_GetPOCStatus(CtrlIdx, POCStatusPtr)

FrIf\_SetState(CtrlIdx, FRIF\_GOTO\_ONLINE)

loop for all CtrlIdx of CC assigned to cluster

*(continued)*

«module» ComM

«module» BswM

«module» SchM

*(from SchM)*

loop

*(from BswM)*

*(from ComM)*

48 of 76 Document ID 254: AUTOSAR\_SWS\_FlexRayStateManager

**Figure 3 Transition from no communication to full communication for the case of an ECU that has a local wakeup reason.**

AUTOSAR CP R22-11

«module» FrIf

*(from FrIf)*

«module» FrSm *(from FrSm)*

loop for all CtrlIdx of CC assigned to cluster

TrcvWUReasonPtr)

FrIf\_GetTransceiverWUReason(CtrlIdx, ChnlIdx,

FRTRCV\_WU\_BY\_BUS()

loop for all CtrlIdx of CC assigned to cluster

FrIf\_GetWakeupRxStatus(CtrlIdx)

FrIf\_SetTransceiverMode(CtrlIdx, ChnlIdx, FRTRCV\_TRCVMODE\_NORMAL)

loop for all CtrlIdx of CC assigned to cluster

FrIf\_StartCommunication(CtrlIdx)

loop for all CtrlIdx of CC assigned to cluster

FrIf\_AllowColdstart(CtrlIdx)

<span id="page-48-0"></span>**9.3 Single Channel Passive Startup**

«module» SchM *(from SchM)*

FrSM\_RequestComMode(NetworkHandle, COMM\_FULL\_COM)

FrSM\_MainFunction\_<FrSMCluster.ShortName>()

«module» BswM *(from BswM)*

«module» ComM *(from ComM)*

49 of 76 Document ID 254: AUTOSAR\_SWS\_FlexRayStateManager

alt FrSmIsColdstartEcu

BswM\_FrSM\_CurrentState(FRSM\_STARTUP)

AUTOSAR CP R22-11

«module» FrIf *(from FrIf)*

*(continued)*

«module» ComM *(from ComM)*

«module» BswM *(from BswM)*

«module» SchM *(from SchM)*

ComM\_BusSM\_ModeIndication(NetworkHandle, COMM\_FULL\_COM)

BswM\_FrSM\_CurrentState(FRSM\_ONLINE)

loop

«module» Dem *(from Dem)*

FrSM\_MainFunction\_<FrSMCluster.ShortName>

FrSM\_MainFunction\_<FrSMCluster.ShortName>

Dem\_SetEventStatus

(FRSM\_E\_CLUSTER\_STARTUP, PASSED)

«module» FrSm *(from FrSm)*

loop for all CtrlIdx of CC assigned to cluster

FrIf\_GetPOCStatus(CtrlIdx, POCStatusPtr)

FR\_POCSTATE\_STARTUP

FrIf\_SetState(CtrlIdx, FRIF\_GOTO\_ONLINE)

FrIf\_GetPOCStatus(CtrlIdx, POCStatusPtr)

FR\_POCSTATE\_NORMAL\_ACTIVE

loop for all CtrlIdx of CC assigned to cluster

50 of 76 Document ID 254: AUTOSAR\_SWS\_FlexRayStateManager

**Figure 4 Transition from no communication to full communication for the case of an ECU that has been woken up by bus.**

AUTOSAR CP R22-11

«module» FrIf *(from FrIf)*

<span id="page-50-0"></span>**9.4 Dual Channel Wakeup**

51 of 76 Document ID 254: AUTOSAR\_SWS\_FlexRayStateManager

FRTRCV\_WU\_POWER\_ON

FrIf\_GetTransceiverWUReason(CtrlIdx, CHANNEL\_A, TrcvWUReasonPtr)

FrIf\_GetTransceiverWUReason(CtrlIdx, CHANNEL\_B, TrcvWUReasonPtr)

FrIf\_SetTransceiverMode(CtrlIdx,

FRTRCV\_WU\_POWER\_ON

FRTRCV\_TRCVMODE\_NORMAL)

FrIf\_SetTransceiverMode(CtrlIdx,

FRTRCV\_TRCVMODE\_NORMAL)

FrIf\_SetWakeupChannel(CtrlIdx,

FR\_POCSTATE\_READY

FrIf\_GetPOCStatus(CtrlIdx, POCStatusPtr)

FR\_POCSTATE\_WAKEUP

FrIf\_GetPOCStatus(CtrlIdx, POCStatusPtr)

CHANNEL\_A,

CHANNEL\_B,

FrIf\_SendWUP(CtrlIdx)

CHANNEL\_A)

«module» FrSm

«module» ComM

«module» BswM

:

«Pre-condition»

«module» SchM

{For the sake of simplicity, this example assumes that there is only one FlexRay CC per cluster.}

FrSM\_MainFunction\_<FrSMCluster.ShortName>:

FrSM\_MainFunction\_<FrSMCluster.ShortName>

FrSM\_RequestComMode(NetworkHandle, COMM\_FULL\_COM)

52 of 76 Document ID 254: AUTOSAR\_SWS\_FlexRayStateManager

FrSM\_MainFunction\_<FrSMCluster.ShortName>

FrSM\_MainFunction\_<FrSMCluster.ShortName>

FrSM\_MainFunction\_<FrSMCluster.ShortName>

loop

FrSM\_MainFunction\_<FrSMCluster.ShortName>:

FrSM\_MainFunction\_<FrSMCluster.ShortName>

FrSM\_MainFunction\_<FrSMCluster.ShortName>:

FrSM\_MainFunction\_<FrSMCluster.ShortName>

BswM\_FrSM\_CurrentState(Network, FRSM\_STARTUP)

:

:

BswM\_FrSM\_CurrentState(Network, FRSM\_WAKEUP)

AUTOSAR CP R22-11

No wakeup by bus

A dual channel node always performs the initial wakeup on channel A

«module» FrIf

FrIf\_AllowColdstart(CtrlIdx)

0, 1

FrIf\_GetWakeupRxStatus(CtrlIdx)

FrIf\_GetPOCStatus(CtrlIdx, FrIf\_POCStatusPtr)

FrIf\_SetState(ClstIdx, FRIF\_GOTO\_ONLINE)

FR\_POCSTATE\_NORMAL\_ACTIVE

FR\_POCSTATE\_STARTUP

FrIf\_GetWakeupRxStatus(CtrlIdx)

FR\_POCSTATE\_STARTEUP

FrIf\_GetPOCStatus(CtrlIdx, POCStatusPtr)

0, 0

FrIf\_GetPOCStatus(CtrlIdx, POCStatusPtr)

«module» FrSm

*(continued)*

«module» ComM

«module» BswM

«module» SchM

loop

«module» Dem

FrSM\_MainFunction\_<FrSMCluster.ShortName>

FrSM\_MainFunction\_<FrSMCluster.ShortName>

FrSM\_MainFunction\_<FrSMCluster.ShortName>

FrSM\_MainFunction\_<FrSMCluster.ShortName>

Dem\_SetEventStatus(FRSM\_E\_CLUSTER\_STARTUP,

FrSM\_MainFunction\_<FrSMCluster.ShortName>

53 of 76 Document ID 254: AUTOSAR\_SWS\_FlexRayStateManager

**Figure 5 Transition from no communication to full communication for the case of a dual channel ECU with a local wakeup reason.**

ComM\_BusSM\_ModeIndication(NetworkHandle, COMM\_FULL\_COM)

BswM\_FrSM\_CurrentState(Network, FRSM\_ONLINE)

PASSED)

FrSM\_MainFunction\_<FrSMCluster.ShortName>

AUTOSAR CP R22-11

«module» FrIf

> CC has received WUP on channel B

«module» FrSm

<span id="page-53-0"></span>**9.5 Dual Channel Wakeup Forward**

«module» BswM

:

«Pre-condition»

«module» SchM

{For the sake of simplicity, this example assumes that there is only one FlexRay CC per cluster.}

FrSM\_MainFunction\_<FrSMCluster.ShortName>:

FrSM\_MainFunction\_<FrSMCluster.ShortName>

FrSM\_RequestComMode(NetworkHandle, COMM\_FULL\_COM)

«module» ComM

54 of 76 Document ID 254: AUTOSAR\_SWS\_FlexRayStateManager

FrSM\_MainFunction\_<FrSMCluster.ShortName>

FrSM\_MainFunction\_<FrSMCluster.ShortName>

loop

:

*(continued)*

FrSM\_MainFunction\_<FrSMCluster.ShortName>:

BswM\_FrSM\_CurrentState(Network, FRSM\_WAKEUP)

FrSM\_MainFunction\_<FrSMCluster.ShortName>

AUTOSAR CP R22-11

«module» FrIf

> passive wakeup on channel A

Forward WUP to channel on which no WUP was detected.

FR\_POCSTATE\_WAKEUP

FrIf\_GetPOCStatus(CtrlIdx, POCStatusPtr)

FrIf\_SetWakeupChannel(CtrlIdx,

FrIf\_SetTransceiverMode(CtrlIdx,

FRTRCV\_TRCVMODE\_NORMAL)

FRTRCV\_WU\_POWER\_ON

FrIf\_SetTransceiverMode(CtrlIdx,

FRTRCV\_TRCVMODE\_NORMAL)

FRTRCV\_WU\_BY\_BUS

FrIf\_GetTransceiverWUReason(CtrlIdx, CHANNEL\_B, TrcvWUReasonPtr)

FrIf\_GetTransceiverWUReason(CtrlIdx, CHANNEL\_A, TrcvWUReasonPtr)

CHANNEL\_B)

CHANNEL\_B,

CHANNEL\_A,

FrIf\_SendWUP(CtrlIdx)

FR\_POCSTATE\_READY FrIf\_GetPOCStatus(CtrlIdx, POCStatusPtr)

FrIf\_AllowColdstart(CtrlIdx)

FrIf\_StartCommunication(CtrlIdx)

FR\_POCSTATE\_NORMAL\_ACTIVE

FrIf\_SetState(CtrlIdx, FRIF\_GOTO\_ONLINE)

FrIf\_GetPOCStatus(CtrlIdx, POCStatusPtr)

FrIf\_GetPOCStatus(CtrlIdx, POCStatusPtr)

FR\_POCSTATE\_STARTUP

«module» ComM *(from ComM)*

«module» BswM *(from BswM)*

«module» SchM *(from SchM)*

loop

ComM\_BusSM\_ModeIndication(NetworkHandle, COM\_FULL\_COM)

BswM\_FrSM\_CurrentState(FRSM\_ONLINE)

«module» Dem *(from Dem)*

FrSM\_MainFunction\_<FrSMCluster.ShortName>

FrSM\_MainFunction\_<FrSMCluster.ShortName>

FrSM\_MainFunction\_<FrSMCluster.ShortName>

BswM\_FrSM\_CurrentState(FRSM\_STARTUP)

«module» FrSm *(from FrSm)*

55 of 76 Document ID 254: AUTOSAR\_SWS\_FlexRayStateManager

**Figure 6 Transition from no communication to full communication for the case of a dual channel that has been woken up by bus.**

Dem\_SetEventStatus

(FRSM\_E\_CLUSTER\_STARTUP, PASSED)

AUTOSAR CP R22-11

«module» FrIf *(from FrIf)*

«module» FrSm

loop for all CtrlIdx of CC assigned to cluster

loop for all CtrlIdx of CC assigned to cluster

FrIf\_SetState(ClstIdx, FRIF\_GOTO\_ONLINE)

FR\_POCSTATE\_NORMAL\_ACTIVE, SlotMode=FR\_SLOTMODE\_KEYSLOT

FrIf\_GetPOCStatus(CtrlIdx, POCStatusPtr)

FR\_POCSTATE\_STARTUP

FrIf\_GetPOCStatus(CtrlIdx, POCStatusPtr)

loop for all CtrlIdx of CC assigned to cluster

Dem\_SetEventStatus(FRSM\_E\_CLUSTER\_STARTUP,

loop for all CtrlIdx of CC assigned to cluster

FrIf\_GetPOCStatus(CtrlIdx, POCStatusPtr)

FrIf\_AllSlots(CtrlIdx)

FR\_POCSTATE\_NORMAL\_ACTIVE, SlotMode=FR\_SLOTMODE\_ALL

<span id="page-55-0"></span>**9.6 Key Slot Only Mode**

«module» BswM

BswM performs e.g. compatibility check of FlexRay schedule

based on information received in key slot.

«module» SchM

loop

«module» Dem

FrSM\_MainFunction\_<FrSMCluster.ShortName>

FrSM\_MainFunction\_<FrSMCluster.ShortName>

CC is transmit only in key slot because configuration parameter PKeySlotOnlyEnabled is

BswM\_FrSM\_CurrentState(FRSM\_ONLINE\_KEYSLOT\_ONLY)

FrSm\_AllSlots(NetworkHandle)

PASSED)

FrSM\_MainFunction\_<FrSMCluster.ShortName>

true

«module» ComM

56 of 76 Document ID 254: AUTOSAR\_SWS\_FlexRayStateManager

BswM\_FrSM\_CurrentState(FRSM\_ONLINE)

ComM\_BusSM\_ModeIndication(NetworkHandle, COMM\_FULL\_COM)

AUTOSAR CP R22-11

«module» FrIf

«module» FrSm *(from FrSm)*

<span id="page-56-0"></span>**9.7 Transition from full communication to no communication**

E\_OK

ComM\_BusSM\_ModeIndication(BusHandle, COMM\_NO\_COM)

FrSM\_RequestComMode(BusHandle, COMM\_NO\_COM)

«module» SchM *(from SchM)*

«module» BswM *(from BswM)*

FrSM\_MainFunction\_<FrSMCluster.ShortName>

«module» ComM *(from ComM)*

57 of 76 Document ID 254: AUTOSAR\_SWS\_FlexRayStateManager

AUTOSAR CP R22-11

FrIf\_SetState(CtrlIdx, FRIF\_GOTO\_OFFLINE)

FrIf\_HaltCommunication(CtrlIdx)

CC is in state HALT after end

FrIf\_GetPOCStatus(CtrlIdx, FrIf\_POCStatusPtr)

bring CC back to READY state

FrIf\_SetTransceiverMode(FrIf\_CtrlIdx, FrIf\_ChnlIdx, STANDBY)

FrIf\_ControllerInit(FrIf\_CtrlIdx)

BswM\_FrSM\_CurrentState(READY)

BswM\_FrSM\_CurrentState(HALT\_REQ)

of cycle

«module» FrIf *(from FrIf)*

<span id="page-57-0"></span>**10 Configuration specification**

fundamentals.

FlexRay State Manager.

<span id="page-57-2"></span>*SWS\_BSWGeneral.*

(SRS\_BSW\_00159)

**10.1 How to read this chapter**

**10.2 Containers and configuration parameters**

In general, this chapter defines configuration parameters and their clustering into

Chapter 10.2 specifies the structure (containers) and the parameters of the module

<span id="page-57-1"></span>Chapter 10.3 specifies published information of the module FlexRay State Manager.

For details refer to the chapter 10.1 "Introduction to configuration specification" in

The following chapters summarize all configuration parameters. The detailed

**[SWS\_FrSM\_00064]** ⌈The [FrSM](#page-58-2) module shall support tool based configuration. ⌋

**[SWS\_FrSM\_00065]** ⌈The configuration tool shall check the consistency of the

configuration parameters at system configuration time. ⌋ (SRS\_BSW\_00167)

meanings of the parameters are described Chapters [7](#page-15-0) and Chapter [8.](#page-32-0)

containers. In order to support the specification Chapter 10.1 describes

58 of 76 Document ID 254: AUTOSAR\_SWS\_FlexRayStateManager

VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-

This container comprises the cluster specific configuration of the Flex

This container contains the general configuration parameters of the

59 of 76 Document ID 254: AUTOSAR\_SWS\_FlexRayStateManager

<span id="page-58-0"></span>**10.2.1 FrSM**

**Post-Build Variant** 

**Supported Config** 

**Included Containers**

FrSMConfig 1

FrSMGeneral 1

FrSM: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

<span id="page-58-1"></span>**10.2.2 FrSMConfig**

**Container Name** FrSMConfig

**Container** FrSM

**Parent** 

**SWS Item** [ECUC\_FrSM\_00146]

**Variants**

**Container** 

<span id="page-58-2"></span>**SWS Item** [ECUC\_FrSM\_00174]

**Name Multiplicity Scope / Dependency**

+container

**Description** Configuration of the FlexRay State Manager

COMPILE

Ray State Manager.

FlexRay State Manager.

FrSMGeneral: EcucParamConfContainerDef

lowerMultiplicity = 1 +container FrSMConfig: EcucParamConfContainerDef +subContainer

**Figure 7 FlexRay State Manager Configuration**

upperMultiplicity = 1 lowerMultiplicity = 1

**Module Name** FrSM

**Support** true

AUTOSAR CP R22-11

FrSMCluster: EcucParamConfContainerDef

upperMultiplicity = \*

**Description** This container comprises the cluster specific configuration of the FlexRay State

FrSMCluster 1..\* This container specifies a FlexRay cluster and all related data. A Flex

Ray cluster may consist of more than one controller per ECU.

Manager.

**Name Multiplicity Scope / Dependency**

**Configuration Parameters**

**Included Containers**

**Container** 

60 of 76 Document ID 254: AUTOSAR\_SWS\_FlexRayStateManager

61 of 76 Document ID 254: AUTOSAR\_SWS\_FlexRayStateManager

**Description** This container contains the general configuration parameters of the FlexRay

**Description** Configuration parameter to enable/disable FrSM support to enable/disable

the switching from key-slot/single-slot mode to all-slot mode.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

<span id="page-60-0"></span>**10.2.3 FrSMGeneral**

**Container Name** FrSMGeneral

**Container** FrSM

**Configuration Parameters**

**Multiplicity** 0..1

**Default value** --

**Multiplicity** false

**Value** false

**Post-Build Variant** 

**Post-Build Variant** 

**Configuration Class**

**Value Configuration** 

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_FrSM\_00066]

**Parameter Name** FrSMDevErrorDetect

**Parent Container** FrSMGeneral

**Multiplicity** 

**Class**

**Parent** 

**SWS Item** [ECUC\_FrSM\_00107]

State Manager.

**SWS Item** [ECUC\_FrSM\_00172]

**Parameter Name** FrSMAllSlotsSupport

**Type** EcucBooleanParamDef

**Parent Container** FrSMGeneral

Switches the development error detection and notification on or off.

 true: detection and notification is enabled. false: detection and notification is disabled.

**Pre-compile time** X All Variants

Name of <Cdd>\_SyncLossErrorIndication function that shall be called on loss of synchronization. If this parameter is omitted no indication shall take

**Link time** --

**Post-build time** --

62 of 76 Document ID 254: AUTOSAR\_SWS\_FlexRayStateManager

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** --

**Post-build time** --

**Link time** X VARIANT-LINK-TIME, VARIANT-POST-BUILD

**Link time** X VARIANT-LINK-TIME, VARIANT-POST-BUILD

**Description**

**Description**

**Multiplicity** 1

**Default value** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_FrSM\_00167]

**Parent Container** FrSMGeneral

**Multiplicity** 0..1

**Default value** --

**Regular Expression** --

**Multiplicity** false

**Value** false

**Post-Build Variant** 

**Post-Build Variant** 

**Configuration Class**

**Value Configuration** 

**Scope / Dependency** scope: local

**Multiplicity** 

**Class**

**Parameter Name** FrSMSyncLossErrorIndicationName

place.

**Type** EcucFunctionNameDef

**Value Configuration Class**

**Type** EcucBooleanParamDef

**Pre-compile time** X All Variants

FrSMDevErrorDetect: EcucBooleanParamDef

FrSMVersionInfoApi: EcucBooleanParamDef

FrSMSyncLossErrorIndicationName: EcucFunctionNameDef

> FrSMAllSlotsSupport: EcucBooleanParamDef

defaultValue = false

defaultValue = false

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

**Link time** --

**Post-build time** --

**SWS Item** [ECUC\_FrSM\_00108]

**Parameter Name** FrSMVersionInfoApi

**Type** EcucBooleanParamDef

**Description** Enables and disables the version info API

**Parent Container** FrSMGeneral

**Multiplicity** 1

**Default value** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

FrSMGeneral: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

**Value Configuration Class**

**No Included Containers**

63 of 76 Document ID 254: AUTOSAR\_SWS\_FlexRayStateManager

**Figure 8 FrSMGeneral Container**

+parameter

+parameter

+parameter

+parameter

64 of 76 Document ID 254: AUTOSAR\_SWS\_FlexRayStateManager

**Description** If true, timer t1 shall be started instead of immediately calling FrIf\_Allow Coldstart in case of a startup without wakeup.

**Description** This container specifies a FlexRay cluster and all related data. A FlexRay cluster

Reason is false, the FrSM will always try to perform a wakeup.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

If FrSMCheckWakeupReason is true, the FrSM will check the wakeup reason in order to skip the wakeup in case of wakeup by bus. If FrSMCheckWakeup

may consist of more than one controller per ECU.

<span id="page-63-0"></span>**10.2.4 FrSMCluster**

**Name** FrSMCluster

**Container** FrSMConfig

**Configuration Parameters**

**Parent Container** FrSMCluster

**Container** 

**Description**

**Post-Build** 

**Configuration** 

**Value** 

**Class**

**Scope /** 

**Multiplicity** 1

**Default value** --

**Variant Value** true

**Dependency** scope: local

**Parent Container** FrSMCluster

**Multiplicity** 1

**SWS Item** [ECUC\_FrSM\_00166]

**Type** EcucBooleanParamDef

**Parameter Name** FrSMDelayStartupWithoutWakeup

**Parent** 

**SWS Item** [ECUC\_FrSM\_00067]

**SWS Item** [ECUC\_FrSM\_00001]

**Type** EcucBooleanParamDef

**Parameter Name** FrSMCheckWakeupReason

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Description** The duration of timer t1 in seconds. A value of 0 shall imply that the timer is not

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

dependency: FrSMMainFunctionCycleTime (As timers are checked during the call of FrSM\_MainFunction, the effective timer duration will always be a multiple

The duration of timer t2 in seconds. A value of 0 shall imply that the timer is not

used. The value of this parameter shall be larger than the value of Fr

**Post-build time** X VARIANT-POST-BUILD

**Default value** --

**Value** true

**Scope / Dependency** scope: local

**Parameter Name** FrSMDurationT1

**Parent Container** FrSMCluster

**Multiplicity** 1

**Default value** --

**Variant Value** true

**Post-Build** 

**Configuration** 

**Value** 

**Class**

**Scope / Dependency**

**Description**

**Multiplicity** 1

**Range** [0 .. INF]

**SWS Item** [ECUC\_FrSM\_00102]

used.

scope: local

**SWS Item** [ECUC\_FrSM\_00089]

**Parameter Name** FrSMDurationT2

**Type** EcucFloatParamDef

**Parent Container** FrSMCluster

of FrSMMainFunctionCycleTime).

SMDurationT1 parameter.

**Type** EcucFloatParamDef

**Post-Build Variant** 

**Value Configuration** 

**Class**

65 of 76 Document ID 254: AUTOSAR\_SWS\_FlexRayStateManager

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

dependency: FrSMMainFunctionCycleTime (As timers are checked during the call of FrSM\_MainFunction, the effective timer duration will always be a multiple

The duration of timer t3 in seconds. The value of this parameter shall be larger than the value of FrSMDurationT1 parameter. A value of 0 shall imply that the timer is not used. It shall only be possible to configure a value 0 if no FrNm is

**Range** [0 .. INF]

**Default value** --

**Variant Value** true

scope: local

**SWS Item** [ECUC\_FrSM\_00162]

used.

scope: local

**SWS Item** [ECUC\_FrSM\_00173]

**Parameter Name** FrSMDurationT4

**Parent Container** FrSMCluster

of FrSMMainFunctionCycleTime).

**Type** EcucFloatParamDef

**Parameter Name** FrSMDurationT3

**Parent Container** FrSMCluster

of FrSMMainFunctionCycleTime).

**Post-Build** 

**Configuration** 

**Value** 

**Class**

**Scope / Dependency**

**Description**

**Post-Build** 

**Configuration** 

**Value** 

**Class**

**Scope / Dependency**

**Multiplicity** 1

**Default value** --

**Variant Value** true

**Range** [0 .. INF]

66 of 76 Document ID 254: AUTOSAR\_SWS\_FlexRayStateManager

**Description** The timer t4 ensures that a dual channel node will eventually clear its

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

dependency: FrSMMainFunctionCycleTime (As timers are checked during the call of FrSM\_MainFunction, the effective timer duration will always be a multiple

coldstart inhibit bit and become a leading coldstarter.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Description** True: The ECU is a coldstart node for this FlexRay cluster. False: The ECU is no coldstart node for this FlexRay cluster.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Post-build time** X VARIANT-POST-BUILD

**Multiplicity** 1

**Default value** --

**Post-Build Variant Value** true

**Value Configuration** 

**Class**

**Scope /** 

**Range** [0 .. INF]

**Dependency** scope: local

**Parent Container** FrSMCluster

**Multiplicity** 1

**Default value** --

**Post-Build Variant Value** true

**Value Configuration** 

**Scope / Dependency** scope: local

**Parent Container** FrSMCluster

**Multiplicity** 1

**SWS Item** [ECUC\_FrSM\_00109]

**Parameter Name** FrSMIsWakeupEcu

**Class**

**SWS Item** [ECUC\_FrSM\_00068]

**Parameter Name** FrSMIsColdstartEcu

**Type** EcucBooleanParamDef

**Type** EcucFloatParamDef

67 of 76 Document ID 254: AUTOSAR\_SWS\_FlexRayStateManager

**Description** True: FrSM shall perform a wakeup for this cluster. False: FrSM shall never

perform a wakeup for this FlexRay cluster.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Description** This parameter defines the cycle time in seconds of the periodic calling of

**Pre-compile time** X VARIANT-PRE-COMPILE

This parameter defines the number of coldstarter that should not be

underrun. If this parameter is not configured the mainfunction shall not check

**Link time** X VARIANT-LINK-TIME, VARIANT-POST-BUILD

**Post-build time** X VARIANT-POST-BUILD

**Type** EcucBooleanParamDef

**Default value** --

**Value** true

**Scope / Dependency** scope: local

**Parent Container** FrSMCluster

**Multiplicity** 1

**Default value** --

**Value** false

**Scope / Dependency** scope: local

**Parent Container** FrSMCluster

**Multiplicity** 0..1

**Range** 0 .. 255

**SWS Item** [ECUC\_FrSM\_00168]

**Type** EcucIntegerParamDef

**Parameter Name** FrSMMinNumberOfColdstarter

**Post-Build Variant** 

**Value Configuration** 

**Class**

**Description**

**Range** ]0 .. INF[

**SWS Item** [ECUC\_FrSM\_00115]

**Type** EcucFloatParamDef

**Parameter Name** FrSMMainFunctionCycleTime

FrSM main function.

**Post-build time** --

the number of startup frames.

**Post-Build Variant** 

**Value Configuration** 

**Class**

68 of 76 Document ID 254: AUTOSAR\_SWS\_FlexRayStateManager

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Link time** X VARIANT-LINK-TIME

**Description** Maximum number of Wakeup Patterns the node may send before going to

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

dependency: A value greater than zero is required in case the parameter Fr

**Post-build time** X VARIANT-POST-BUILD

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Default value** --

**Post-Build Variant Multiplicity** true

**Post-Build Variant Value** true

**Configuration Class**

**Value Configuration** 

**Dependency** scope: local

**Parent Container** FrSMCluster

**Range** 0 .. 65535

**Multiplicity** 1

**Default value** --

**Value** true

**Post-Build Variant** 

**Value Configuration** 

**Scope / Dependency**

**Class**

**SWS Item** [ECUC\_FrSM\_00165]

**Type** EcucIntegerParamDef

**Parameter Name** FrSMNumWakeupPatterns

FRSM\_STARTUP.

scope: local

**SWS Item** [ECUC\_FrSM\_00069]

**Parent Container** FrSMCluster

**Parameter Name** FrSMStartupRepetitions

SMIsWakeupEcu is true.

**Multiplicity** 

**Class**

**Scope /** 

69 of 76 Document ID 254: AUTOSAR\_SWS\_FlexRayStateManager

**Description** The number of times an ECU may repeat the startup procedure for a

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

dependency: This value must be greater or equal to FrSMStartup

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

FlexRay cluster.

scope: local

**Parameter Name** FrSMStartupRepetitionsWithWakeup

**SWS Item** [ECUC\_FrSM\_00094]

**Type** EcucIntegerParamDef

**Parent Container** FrSMCluster

**Multiplicity** 0..1

**Default value** --

**Multiplicity** true

**Value** true

**Post-Build Variant** 

**Post-Build Variant** 

**Configuration Class**

**Multiplicity** 

**Range** 0 .. 65535

RepetitionsWithWakeup

a wakeup for a FlexRay cluster.

**Multiplicity** 0..1

**Default value** --

**Multiplicity** true

**Post-Build Variant Value** true

**Multiplicity Configuration** 

**Value Configuration Class**

**Scope / Dependency**

**Post-Build Variant** 

**Class**

**Range** 0 .. 65535

**Type** EcucIntegerParamDef

70 of 76 Document ID 254: AUTOSAR\_SWS\_FlexRayStateManager

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Description** The number of times an ECU may repeat the startup procedure including

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

The duration of timer t\_TrcvStdbyDelay in seconds. The granularity of this

parameter shall be restricted to full FlexRay cycles (FrIfGdCycle).

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Link time** X VARIANT-LINK-TIME

dependency: FrSmMainFunctionCycleTime

**Description** Reference to the unique handle to identify one certain FlexRay network

**Post-build time** X VARIANT-POST-BUILD

correspond to one of the network handles of the ComM configuration.

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

A value of 0 shall imply that the timer is not used.

**Value Configuration** 

**Scope / Dependency** scope: local

**Parent Container** FrSMCluster

**Multiplicity** 0..1

**Default value** --

**Multiplicity** true

**Value** true

**Post-Build Variant** 

**Post-Build Variant** 

**Configuration Class**

**Value Configuration** 

**Scope / Dependency** scope: local

**Parent Container** FrSMCluster

**Multiplicity** 1

**SWS Item** [ECUC\_FrSM\_00070]

**Parameter Name** FrSMComMNetworkHandleRef

**Type** Symbolic name reference to ComMChannel

**Multiplicity** 

**Class**

**Range** [0 .. INF]

**SWS Item** [ECUC\_FrSM\_00170]

**Parameter Name** FrSMTrcvStdbyDelay

**Type** EcucFloatParamDef

**Class**

**Description**

71 of 76 Document ID 254: AUTOSAR\_SWS\_FlexRayStateManager

**Post-Build Variant Value** false

**Value** 

**Class**

**Scope /** 

**Description**

**Post-Build** 

**Configuration** 

**Included Containers**

**Value** 

**Class**

**Scope /** 

**Container** 

FrSMCluster-DemEvent-ParameterRefs

**Multiplicity** 1

**Variant Value** true

**Dependency** scope: local

0..1

**Configuration** 

**Dependency** scope: local

**Parent Container** FrSMCluster

**SWS Item** [ECUC\_FrSM\_00116]

**Type** Symbolic name reference to FrIfCluster

**Post-build time** --

**Name Multiplicity Scope / Dependency**

**Parameter Name** FrSMFrIfClusterRef

72 of 76 Document ID 254: AUTOSAR\_SWS\_FlexRayStateManager

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** --

**Link time** X VARIANT-LINK-TIME, VARIANT-POST-BUILD

References the cluster configuration in the FlexRay Interface configuration. Note that the assigned controllers and transceivers are defined in the FrIf

**Link time** X VARIANT-LINK-TIME, VARIANT-POST-BUILD

Container for the references to DemEventParameter elements which shall be invoked using the API Dem\_SetEventStatus in case the corresponding error occurs. The EventId is taken from the referenced

DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can be

extended by vendor-specific error references.

configuration and can be accessed via this reference.

**Pre-compile time** X VARIANT-PRE-COMPILE

FrSMIsWakeupEcu: EcucBooleanParamDef

FrSMStartupRepetitions: EcucIntegerParamDef

> ComMChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 256

> FrIfCluster: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

FRSM\_E\_CLUSTER\_STARTUP: EcucReferenceDef

FRSM\_E\_CLUSTER\_SYNC\_LOSS: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1 requiresSymbolicNameValue = true

lowerMultiplicity = 1 upperMultiplicity = 1 requiresSymbolicNameValue = true

+reference

+reference

+parameter

+parameter

+parameter

+parameter

+parameter

DemEventParameter: EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 1

+destination

FrSMTrcvStdbyDelay: EcucFloatParamDef

min = 0 lowerMultiplicity = 0 upperMultiplicity = 1

+destination

FrSMDurationT2: EcucFloatParamDef

FrSMDurationT4: EcucFloatParamDef

min = 0 max = INF

min = 0 max = INF

+destination

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

73 of 76 Document ID 254: AUTOSAR\_SWS\_FlexRayStateManager

FrSMIsColdstartEcu: EcucBooleanParamDef

FrSMMainFunctionCycleTime: EcucFloatParamDef

FrSMStartupRepetitionsWithWakeup: EcucIntegerParamDef

> FrSMComMNetworkHandleRef: EcucReferenceDef requiresSymbolicNameValue = true

+reference +destination

FrSMDurationT1: EcucFloatParamDef

FrSMDurationT3: EcucFloatParamDef

FrSMCheckWakeupReason: EcucBooleanParamDef

FrSMFrIfClusterRef: EcucReferenceDef requiresSymbolicNameValue = true

FrSMClusterDemEventParameterRefs: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

> FrSMNumWakeupPatterns: EcucIntegerParamDef

FrSMDelayStartupWithoutWakeup: EcucBooleanParamDef

FrSMMinNumberOfColdstarter: EcucIntegerParamDef

min = 0 max = 65535

+subContainer

+parameter

+reference

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

min = 0 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = INF

min = 0 max = INF

min = 0 max = INF

FrSMCluster: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

+subContainer

+container

FrSM: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

FrSMConfig: EcucParamConfContainerDef

**Figure 9 FrSMCluster Container**

Container for the references to DemEventParameter elements which shall be invoked using the API Dem\_SetEventStatus in case the corresponding error occurs. The EventId is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can be extended by

Reference to the DemEventParameter which shall be issued when the error "FRSM\_E\_CLUSTER\_STARTUP" has occurred. If the reference is not

**Link time** X VARIANT-LINK-TIME, VARIANT-POST-BUILD

configured the error shall be reported as DET error.

**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-73-0"></span>**10.2.5 FrSMClusterDemEventParameterRefs**

vendor-specific error references.

**Name** FrSMClusterDemEventParameterRefs

**SWS Item** [ECUC\_FrSM\_00163]

**Container** FrSMCluster

**Configuration Parameters**

**SWS Item** [ECUC\_FrSM\_00164]

**Parameter Name** FRSM\_E\_CLUSTER\_STARTUP

**Parent Container** FrSMClusterDemEventParameterRefs

**Type** Symbolic name reference to DemEventParameter

**Post-build time** --

**Container** 

**Description**

**Description**

**Post-Build** 

**Configuration** 

**Value** 

**Class**

**Scope /** 

**Multiplicity** 1

**Variant Value** false

**Dependency** scope: local

**SWS Item** [ECUC\_FrSM\_00169]

**Parameter Name** FRSM\_E\_CLUSTER\_SYNC\_LOSS

**Parent Container** FrSMClusterDemEventParameterRefs

**Parent** 

74 of 76 Document ID 254: AUTOSAR\_SWS\_FlexRayStateManager

**Description** Reference to the DemEventParameter which shall be issued when the error

"FRSM\_E\_CLUSTER\_SYNC\_LOSS" has occurred. If the reference is not

**Link time** X VARIANT-LINK-TIME, VARIANT-POST-BUILD

configured the error shall be reported as DET error.

**Pre-compile time** X VARIANT-PRE-COMPILE

For details refer to the chapter 10.3 "Published Information" in *SWS\_BSWGeneral.*

**Type** Symbolic name reference to DemEventParameter

**Post-build time** --

**Multiplicity** 1

**Variant Value** false

**Dependency** scope: local

<span id="page-74-0"></span>**10.3Published Information**

**No Included Containers**

**Post-Build** 

**Configuration** 

**Value** 

**Class**

**Scope /** 

75 of 76 Document ID 254: AUTOSAR\_SWS\_FlexRayStateManager

<span id="page-75-0"></span>**11 Not applicable requirements**

[SWS\_FrSM\_NA\_00186]⌈This specification item references requirements that are not applicable, because it is no requirement against FrSM SWS or only against ECUC elements.⌋( SRS\_BSW\_00170, SRS\_BSW\_00419, SRS\_BSW\_00375, SRS\_BSW\_00416, SRS\_BSW\_00437, SRS\_BSW\_00168, SRS\_BSW\_00423, SRS\_BSW\_00425, SRS\_BSW\_00427, SRS\_BSW\_00428, SRS\_BSW\_00429, SRS\_BSW\_00432, SRS\_BSW\_00336, SRS\_BSW\_00422, SRS\_BSW\_00417, SRS\_BSW\_00161, SRS\_BSW\_00162, SRS\_BSW\_00005, SRS\_BSW\_00415, SRS\_BSW\_00164, SRS\_BSW\_00325, SRS\_BSW\_00413, SRS\_BSW\_00347, SRS\_BSW\_00314, SRS\_BSW\_00439, SRS\_BSW\_00449, SRS\_BSW\_00377, SRS\_BSW\_00359, SRS\_BSW\_00360, SRS\_BSW\_00440, SRS\_BSW\_00172, SRS\_BSW\_00312, SRS\_BSW\_00330, SRS\_BSW\_00331, SRS\_BSW\_00343, SRS\_BSW\_00345, SRS\_BSW\_00351, SRS\_BSW\_00357, SRS\_BSW\_00383, SRS\_BSW\_00384, SRS\_BSW\_00388, SRS\_BSW\_00389, SRS\_BSW\_00390, SRS\_BSW\_00392, SRS\_BSW\_00393, SRS\_BSW\_00394, SRS\_BSW\_00395 SRS\_BSW\_00396, SRS\_BSW\_00399, SRS\_BSW\_00401, SRS\_BSW\_00403, SRS\_BSW\_00448, SRS\_BSW\_00452, SRS\_BSW\_00453, SRS\_BSW\_00454, SRS\_BSW\_00456, SRS\_BSW\_00457, SRS\_BSW\_00462, SRS\_BSW\_00466, SRS\_BSW\_00469, SRS\_BSW\_00470, SRS\_BSW\_00471, SRS\_BSW\_00472, SRS\_BSW\_00473, SRS\_BSW\_00478, SRS\_BSW\_00479, SRS\_BSW\_00486, SRS\_BSW\_00490, SRS\_BSW\_00491,

SRS\_BSW\_00492, SRS\_BSW\_00493, SRS\_BSW\_00494, SRS\_BSW\_00495)

76 of 76 Document ID 254: AUTOSAR\_SWS\_FlexRayStateManager