Introduce handling of PNC coordinator if serval ComM channels have the same PNC

PncGatewayTypeEnum is set to

 Enabled ComM to be used for BSW distribution (multicore use case)

Changed Document Status from

"managed" ComM channels Remove relations to EcuMfixed

communication inhibition and bus

ehternet switch ports according to ComM channel request / release Added the wake up handling in case of a ECU which is controlling a Ethernet switch and using PNCs.

Added the possiblity to switch

Chapter added to explain partial

assignment but

Communication Manager

Minor corrections

completely Minor corrections

Final to published

Clarification regarding

wake up inhibition

Minor corrections

network usecase Minor corrections

Introduce "managing" and

"none."

1 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

**Document Change History**

**Date Release Changed by Change Description**

**Document Title** Specification of

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 79

Release Management

Release Management

Release Management

Release Management

Release Management

2019-11-28 R19-11 AUTOSAR

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

 Release of PNC related FULL\_COM request already upon leaving

Max. number of supported PNCs by

ComM supports VariantPostBuild

VariantPostBuildSelectable Restrictions for PNCs with ComMChannels of

ComMNmVariant "PASSIVE"

Introduced modeling of Service

Removed chapter(s) on change

ComM allows configuration of

UserData bits specified

 Improved/Corrected illustration of start-up sequences (chap 9) Forbid assigning ComM users to

Removed remains of DEM error

channels with NmVariant=PASSIVE Removed re-request of unchanged communication mode in case of mismatch with BusStateManager

Partial Network Cluster

Management

(ComM901)

reporting

arbitrary bus names for Bus SMs Nm Variant Passive not configurable on individual channels anymore Assignment of ComMPncId to Nm

Interfaces in Chapt. 8 Repair the reset after forcing

NO\_COM Feature

Editorial changes

documentation

PNC\_REQUESTED Several clarifications Minor corrections

ComM now 56

instead of

**Document Change History**

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Administration

Administration

2014-10-31 4.2.1 AUTOSAR

2014-03-31 4.1.3 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

Table for interaction between ComM

COMM\_E\_NET\_START\_IND\_CHA

and NM added Production error

NNEL removed

Manager (DCM)

State Manager

removed

removed

extended

Legal disclaimer revised

Legal disclaimer revised

off handling) removed

Added dependencies to new

modules Basic Software Mode Manager (BswM) and Ethernet

Bus specific error handling (e.g. bus

Initialization of Communication stack

Control of the actual bus states

PDU group handling removed

Document meta information

Small layout adaptations made

parameter

modified

Lower range of configuration

"ComMMainFunctionPeriod"

 Changed interaction between ComM and ECU State Manager (EcuM) Changed interaction between ComM and Diagnostic Communication

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

Administration

Administration

2009-12-18 4.0.1 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-07-24 2.1.18 AUTOSAR

3 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

 Restart (silent com. -> full com.) now possible even if mode limitation is

(EcuM and ComM) to indicate that a communication channel has been woken up and has gone to sleep

 Channel state machine changed Sequence diagrams changed New services to upper layers Mode indication API to RTE

 New calls to other modules Usage of channel specific API

 API for NM control canged (Nm\_PassiveStartUp, Nm\_NetworkRequest, Nm\_NetworkRelease) Legal disclaimer revised Release Notes added "Advice for users" revised "Revision Information" added

Changed features

active

changed

Initial Release

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

2007-01-24 2.1.19 AUTOSAR

2005-05-31 1.0 AUTOSAR

4 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the companies that have contributed to it shall not be liable for any use of the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission

The work has been developed for automotive applications only. It has neither been

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

this work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

in writing from the publisher.

work.

5 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

**Table of Contents**

6 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

1 Introduction and functional overview [..........................................................](#page-9-0) 10 2 Acronyms and definitions [...........................................................................](#page-10-0) 11 3 [Related documentation...............................................................................](#page-12-0) 13

3.1 [Input documents.........................................................................................](#page-12-1) 13 3.2 Related standards and norms [....................................................................](#page-14-0) 15 3.3 Related specification [..................................................................................](#page-14-1) 15

4 Constraints and assumptions [.....................................................................](#page-15-0) 16

5 [Dependencies to other modules.................................................................](#page-16-0) 17

6 Requirements traceability [...........................................................................](#page-19-0) 20 7 Functional specification [..............................................................................](#page-24-0) 25

7.1 [Partial Network Cluster Management.........................................................](#page-26-0) 27 7.1.1 Overview [.............................................................................................](#page-26-1) 27 7.1.2 [Partial Network Cluster Management Functionality.............................](#page-26-2) 27 7.1.3 [ComM PNC state machine..................................................................](#page-27-0) 28 7.1.4 PNC Gateway [.....................................................................................](#page-34-0) 35 7.1.5 [ComM User to PNC Relations.............................................................](#page-35-0) 36 7.1.6 Partial Networking [Configuration Hints................................................](#page-36-0) 37 7.2 ComM channel state machine [....................................................................](#page-37-0) 38 7.2.1 [ComM managed and managing channels...........................................](#page-41-0) 42 7.2.2 [Behavior in state COMM\\_NO\\_COMMUNICATION.............................](#page-42-0) 43 7.2.3 Behaviour [in state COMM\\_SILENT\\_COMMUNICATION....................](#page-45-0) 46 7.2.4 [Behaviour in state COMM\\_FULL\\_COMMUNICATION](#page-46-0) ....................... 47 7.3 Extended functionality [................................................................................](#page-50-0) 51 7.3.1 Communication inhibition [....................................................................](#page-50-1) 51 7.4 Bus communication management [..............................................................](#page-54-0) 55 7.5 [Network management dependencies](#page-54-1) ......................................................... 55 7.6 [Bus error management...............................................................................](#page-55-0) 56 7.6.1 Network Start Indication [......................................................................](#page-55-1) 56

5.1 [File structure...............................................................................................](#page-16-1) 17 5.2 [AUTOSAR Runtime Environment \(RTE\)](#page-16-2) .................................................... 17 5.3 [ECU State Manager \(EcuM\).......................................................................](#page-16-3) 17 5.4 [Basic Software Mode Manager \(BswM\)](#page-17-0) ..................................................... 18 5.5 NVRAM Manager [.......................................................................................](#page-17-1) 18 5.6 [Diagnostic Communication Manager \(DCM\)](#page-17-2) .............................................. 18 5.7 LIN State Manager [.....................................................................................](#page-17-3) 18 5.8 CAN State Manager [...................................................................................](#page-18-0) 19 5.9 [FlexRay State Manager..............................................................................](#page-18-1) 19 5.10 Ethernet State Manager [.............................................................................](#page-18-2) 19 5.11 Network Management (NM) [.......................................................................](#page-18-3) 19 5.12 Default Error Tracer (DET) [.........................................................................](#page-18-4) 19 5.13 [Communication \(COM\)...............................................................................](#page-18-5) 19

4.1 Limitations [..................................................................................................](#page-15-1) 16 4.2 Applicability to car domains [........................................................................](#page-15-2) 16

[Figure 1: Communication Manager Module context view](#page-16-4) ......................................... 17 [Figure 2: PNC State Machine...................................................................................](#page-29-0) 30 [Figure 3: User to Partial network and channel Mapping Use Cases.........................](#page-35-1) 36 Figure 4: ComM channel state machine [...................................................................](#page-38-0) 39 [Figure 5: ARPackage of the Communication Manager Module................................](#page-58-1) 59 [Figure 6: SW-C requests state changes to the Communication Manager Module](#page-58-2) ... 59 [Figure 7: SW-C requires state changes within the Communication Manager Module](#page-59-0) 

[Figure 8: Interaction between BswM and the ComM module](#page-61-1) ................................... 62 [Figure 9: Starting transmission and reception on CAN...........................................](#page-107-2) 108 [Figure 10: Reaction on a wake-up indicated by the ECU State Manager module](#page-108-1) .. 109 [Figure 11: Network shutdown \(CAN\)......................................................................](#page-110-0) 111 Figure 12: Request Communication [.......................................................................](#page-111-1) 112 [Figure 13: Configuration ComM..............................................................................](#page-114-2) 115 [Figure 14: Configuration ComMGeneral.................................................................](#page-120-1) 121 [Figure 15: Configuration ComMUser......................................................................](#page-122-0) 123 Figure 16: Configuration ComMChannel [................................................................](#page-128-0) 129 [Figure 17: Configuration ComMNetworkManagement............................................](#page-131-1) 132 [Figure 18 Configuration ComMUserPerChannel and ComUserPerPNC................](#page-132-1) 133 Figure 19 Configuration ComMPnc [........................................................................](#page-134-1) 135

[and reads out current communication state...............................................](#page-59-0) 60

**List of Figures**

9 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

<span id="page-9-0"></span>**1 Introduction and functional overview**

coordinates the bus communication access requests.

to wake up the bus with a so called wake-up pattern.

a channel state machine for every channel.

the corresponding Bus State Manager module.

requested Communication Mode.

Communication' mode (see Section [7.3.1.2](#page-52-0) for details).

The purpose of the ComM module is:

on/off.

up the communication bus.

simplified network management handling.

The Communication Manager Module (COM Manager, ComM) is a component of the Basic Software (BSW). It is a Resource Manager, which encapsulates the control of the underlying communication services. The ComM module controls basic software modules relating to communication and not software components or runnable entities. The ComM module collects the bus communication access requests from communication requestors (see definition of term "User" in Chapter [2\)](#page-10-0) and

Simplifying the usage of the bus communication stack for the user. This includes a

Coordinating the availability of the bus communication stack (allow sending and

*Comment*: A user should not have any knowledge about the hardware (e.g. on which channel to communicate). A user simply requests a "Communication Mode" and ComM module switches the communication capability of the corresponding channel

Offer an API to disable sending of signals to prevent the ECU from (actively) waking

*Comment*: On CAN every message wakes up the bus, on FlexRay it is only possible

Controlling of more than one communication bus channel of an ECU by implementing

*Comment*: The ComM module requests a Communication Mode from the corresponding Bus State Manager module. The actual bus states are controlled by

Offering the possibility to force an ECU that keeps the bus awake to the 'No

Simplifying the resource management by allocating all resources necessary for the

*Comment*: E.g. check if communication is allowed when a user requests 'Full Communication' mode, and prevent the ECU from shutdown during communication.

receiving of signals) of multiple independent software components on one ECU.

10 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

The DCM module indicates an active diagnostic session. DCM need "full communication" = COMM\_FULL\_COMMUNICATION for diagnostic

CAN application signals is performed by the Communication Module, scheduling of LIN application I-PDUs (a PDU containing signals) is performed by the LIN interface and scheduling of FlexRay application

Bus communication messages are all messages that are sent on the communication bus. This can be either a diagnostic message or an

PDUs is performed by the FlexRay Interface module.

"full communication" = COMM\_FULL\_COMMUNICATION "no communication" = COMM\_NO\_COMMUNICATION

diagnostic module and the FlexRay Interface module.

component or an application software component.

"silent communication" = COMM\_SILENT\_COMMUNICATION

*user. Internal mode for synchronizing network at shutdown*

*Note:* COMM\_SILENT\_COMMUNICATION *can not be requested by a* 

performed by the diagnostic module, scheduling of LIN diagnostic PDUs is performed by the diagnostic module and the LIN interface and scheduling of FlexRay diagnostic PDUs is performed by the

A separately developed software component performing a coherent set of functions with a minimum amount of interfaces to other software applications on an ECU. This can be e.g. a basic software

within the internal context of the ComM) for making a default request

<span id="page-10-0"></span>**2 Acronyms and definitions**

Description:

BswM Basic Software Mode Manager ComM Communication Manager

EcuM ECU State Manager module I-PDU Information Protocol Data Unit

DCM Diagnostic Communication Manager

purpose

Active wake-up Wake-up caused by the hosting ECU e.g. by a sensor.

application message.

up is allowed or not.

ECU shut down See ECU State Manager specification [6].

Communication Channel The medium used to convey information from a sender (or transmitter) to a receiver. Communication Mode Mode determining which kind of communication are allowed:

Application signal scheduling Sending of application signals according to the VMM. Scheduling of

Bus sleep No activity required on the communication bus (e.g. CAN bus sleep).

COM Inhibition status Defines whether full communication, silent communication or wake-

Diagnostic PDU scheduling Sending of diagnostic PDUs. Scheduling of CAN diagnostic PDUs is

Fan-out Same message/indication are sent to multiple destinations/receivers

Passive wake-up Wake-up by another ECU and propagated (e.g. by bus or wake-upline) to the ECU currently in focus. System User An administration functionality (a specific "user", which is generated

and for overriding the user requests. User Concept for requestors of the ECU State Manager module and of the

BSW Basic Software

Det Default Error Tracer

NM Network Management PDU Protocol Data Unit SW-C Software Component VMM Vehicle Message Matrix

**Term:** Description:

DCM\_ActiveDiagnostic

Bus communication

Independent software

component

messages

indication

**Abbreviation / Acronym:**

11 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

Communication Manager Module. A user may be the BswM, a runnable entity, a SW-C or a group of SW-Cs, which act as a single unit towards the ECU State Manager module and the Communication

parameter ComMManageReference (see [ECUC\\_ComM\\_00893\)](#page-126-0).

Manager Module.

[ECUC\\_ComM\\_00893\)](#page-126-0).

User Request A User can request different Communication Modes from ComM Managed channel A ComM channel that references another ComM channel by ECUC

Managing channel A ComM channel that is referenced from at least one other channels

by ECUC parameter ComMManageReference (see

12 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

<span id="page-12-0"></span>**3 Related documentation**

<span id="page-12-1"></span>**3.1 Input documents**

[1] List of Basic Software Modules AUTOSAR\_TR\_BSWModuleList.pdf

[2] Layered Software Architecture

AUTOSAR\_SRS\_BSWGeneral.pdf

[4] Requirements on Mode Management AUTOSAR\_SRS\_ModeManagement.pdf

[5] Specification of ECU Configuration AUTOSAR\_TPS\_ECUConfiguration.pdf

[6] Specification of ECU State Manager AUTOSAR\_SWS\_ECUStateManager.pdf

[7] Specification of NVRAM Manager AUTOSAR\_SWS\_NVRAMManager.pdf

[8] Specification of RTE Software

[10] Specification of Communication

[12] Specification of LIN Interface AUTOSAR\_SWS\_LINInterface.pdf

[13] Specification of FlexRay Interface AUTOSAR\_SWS\_FlexRayInterface.pdf

[14] Specification of Default Error Tracer AUTOSAR\_SWS\_DefaultErrorTracer.pdf

[16] Specification of CAN Transceiver Driver AUTOSAR\_SWS\_CANTransceiverDriver.pdf

AUTOSAR\_SWS\_RTE.pdf

AUTOSAR\_SWS\_COM.pdf

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

[3] General Requirements on Basic Software Modules

[9] Specification of Generic Network Management Interface

[11] Specification of Diagnostic Communication Manager AUTOSAR\_SWS\_DiagnosticCommunicationManager.pdf

AUTOSAR\_SWS\_NetworkManagementInterface.pdf

13 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

[17] Specification of CAN Interface AUTOSAR\_SWS\_CANInterface.pdf

[19] Specification of PDU Router AUTOSAR\_SWS\_PDURouter.pdf

AUTOSAR\_SWS\_IPDUM.pdf

[20] Requirements on IPDU Multiplexer

[22] Specification of C Implementation Rules AUTOSAR\_Tr\_CImplementationRules.pdf

<span id="page-13-0"></span>[23] Specification of LIN State Manager AUTOSAR\_SWS\_LINStateManager.pdf

<span id="page-13-1"></span>[24] Specification of CAN State Manager AUTOSAR\_SWS\_CANStateManager.pdf

[27] Glossary,

AUTOSAR\_TR\_Glossary.pdf

<span id="page-13-2"></span>[25] Specification of FlexRay State Manager AUTOSAR\_SWS\_FlexRayStateManager.pdf

<span id="page-13-3"></span>[28] Specification of Ethernet State Manager AUTOSAR\_SWS\_EthernetStateManager.pdf

AUTOSAR\_SWS\_BSWModeManager.pdf

AUTOSAR\_SWS\_BSWGeneral.pdf

[31] Specification of System Template AUTOSAR\_TPS\_SystemTemplate

AUTOSAR\_EXP\_BSWDistributionGuide

[32] Specification of Guide to BSW Distribution

<span id="page-13-4"></span>[29] Specification of Basic Software Mode Manager

[30] General Specification of Basic Software Modules

[26] Basic Software Module Description Template, AUTOSAR\_TPS\_BSWModuleDescriptionTemplate.pdf

[18] Specification of FlexRay Transceiver Driver AUTOSAR\_SWS\_FlexRayTransceiver.pdf

[21] Specification of System Services Mode Management AUTOSAR\_SystemServices\_ModeManagement.pdf

14 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

<span id="page-14-0"></span>**3.2 Related standards and norms**

required specification for COM Manager.

BSW General), which is also valid for COM Manager.

<span id="page-14-1"></span>**3.3 Related specification**

Not applicable.

15 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

AUTOSAR provides a General Specification on Basic Software modules [30] (SWS

Thus, the specification SWS BSW General shall be considered as additional and

<span id="page-15-0"></span>**4 Constraints and assumptions**

**4.2 Applicability to car domains**

<span id="page-15-1"></span>**4.1 Limitations**

<span id="page-15-2"></span>No limitations.

No restrictions.

16 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

<span id="page-16-0"></span>**5 Dependencies to other modules**

dependencies to other modules is shown in Figure [1:](#page-16-5)

Rte

«realize»

«use»

«module» Rte

ComM

«module» SchM

«use» «use»

«module» FrSm

«mandatory»

FrSM\_MainFunction\_<FrSMCluster.ShortName>

«use»

«realize»

ResourceManager

«module» EthSM

«use»

«mandatory»

**5.1 File structure**

wake-up is validated.

BswM. (see [6] for details)

EthSM\_RequestComMode

«realize»

«module» ComM

Det\_ReportError

«use»

«realize» «realize»

«realize»

«module» Det

«module» CanSM

<span id="page-16-5"></span><span id="page-16-4"></span>Figure 1: Communication Manager Module context view

<span id="page-16-2"></span>**5.2 AUTOSAR Runtime Environment (RTE)**

<span id="page-16-3"></span>ComM to the users (for details refer to [8]).

**5.3 ECU State Manager (EcuM)**

«mandatory»

<span id="page-16-1"></span>requested from the users, from the Bus State Manager modules.

CanSM\_ComM

«realize»

A context view which shows the Communication Manager Module and the

«module» Dcm

Dcm\_ComM

«mandatory»

«realize»

ComM\_Dcm

«mandatory»

ComM\_BusSM

«realize»

«mandatory»

The Communication Manager Module requests the communication capabilities,

Every user can request a Communication Mode. The RTE propagates the user request to the ComM module and the Communication Mode indications from the

EcuM is responsible to validate wake-up events and send an indication to ComM if a

Communication allowed and shutdown of ECU is handled by EcuM together with

«module» LinSM

LinSm

«realize»

«use»

«module» NvM

NvM\_WriteBlock

«mandatory»

«realize»

NvM\_ReadBlock

«realize»

«mandatory»

ComM\_Nm

«mandatory»

«realize»

«module» Com

ComM\_COMCbk\_<sn>

«use»

«realize»

«module» Nm

Nm

«realize»

17 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

AUTOSAR CP R19-11

«module» EcuM

> «module» BswM

ComM\_EcuM

«use»

«use»

«realize»

«mandatory»

«realize»

BswM\_RequestMode

<span id="page-17-0"></span>**5.4 Basic Software Mode Manager (BswM)**

lists of BswM to be able to request ComM modes via BswM.

Management.

NVRAM.

<span id="page-17-3"></span>Modes.

**5.7 LIN State Manager**

the Communication Mode to a bus state.

state changes to the BswM.⌋ ()

**5.5 NVRAM Manager**

The BswM realizes two functionalities Mode Arbitration and Mode Control to allow the application of an Application Mode Management and a Vehicle Mode

The BswM propagates user requests to the ComM module, if configured in the action

The BswM controls the PDU Groups in the AUTOSAR Communication Module

[**SWS\_ComM\_00976**] ⌈ ComM indicates all channel main state changes and all PNC

<span id="page-17-1"></span>If EcuM-Flex is used, BswM will indicate to ComM if communication is allowed or not.

The ComM module uses the NVRAM Manager to store and read non-volatile data.

*Comment:* The NVRAM Manager must be initialized after a power up or reset of the

The DCM performs the scheduling of diagnostic PDUs. The DCM acts as a user by requesting Communication Mode COMM\_FULL\_COMMUNICATION via a "DCM\_ActiveDiagnostic" indication if diagnostics shall be performed. The DCM does not provide an API to start/stop sending and receiving but guarantees that the communication capabilities are according to the ComM module Communication

The LIN State Manager controls the actual states of the LIN bus that correspond to a Communication Mode of the ComM module. The ComM module requests a Communication Mode from the LIN State Manager and the LIN State Manager maps

ECU. It must be initialized before ComM, as when ComM is initialized, ComM assumes that NVRAM is ready to be used, and that it can read back non-volatile configuration data. When ComM is de-initialized, it writes non-volatile data to

(COM), if the call of Com\_IpduGroupControl is configured in the action list.

For details on initial values of the NVRAM data refer to Chapter [10.](#page-112-0)

<span id="page-17-2"></span>**5.6 Diagnostic Communication Manager (DCM)**

18 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

The CAN State Manager controls the actual states of the CAN bus that correspond to a Communication Mode of the ComM module. The ComM module requests a Communication Mode from the CAN State Manager and the CAN State Manager

The FlexRay State Manager controls the actual states of the FlexRay bus that correspond to a Communication Mode of the ComM module. The ComM module requests a Communication Mode from the FlexRay State Manager and the FlexRay

The Ethernet State Manager controls the actual states of the Ethernet bus that correspond to a Communication Mode of the ComM module. The ComM module requests a Communication Mode from the Ethernet State Manager and the Ethernet

The ComM module uses the NM to synchronize the control of communication

The DET provides services for reporting development, runtime, and transient errors.

**[SWS\_ComM\_00975]** ⌈ The AUTOSAR Communication module (COM) shall be used to distribute the status information about PNCs using COM signals.⌋ ()

<span id="page-18-0"></span>**5.8 CAN State Manager**

**5.9 FlexRay State Manager**

**5.10Ethernet State Manager**

**5.11Network Management (NM)**

**5.12Default Error Tracer (DET)**

**5.13Communication (COM)**

<span id="page-18-5"></span>(see Section [7.8\)](#page-56-0)

<span id="page-18-1"></span>maps the Communication Mode to a bus state.

<span id="page-18-2"></span>State Manager maps the Communication Mode to a bus state.

<span id="page-18-3"></span>State Manager maps the Communication Mode to a bus state.

<span id="page-18-4"></span>capabilities across the network (synchronous start-up and shutdown).

19 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

SWS\_ComM\_00418

SWS\_ComM\_00499

SWS\_ComM\_00499

SWS\_ComM\_00499

SWS\_ComM\_00146

SWS\_ComM\_00499

SWS\_ComM\_00499

SWS\_ComM\_00499

SWS\_ComM\_00419

SWS\_ComM\_00499

SWS\_ComM\_00499

SWS\_ComM\_00499

SWS\_ComM\_00234

SWS\_ComM\_00499

<span id="page-19-0"></span>**6 Requirements traceability**

SRS\_BSW\_00004 All Basic SW Modules shall perform a

SRS\_BSW\_00005 Modules of the µC Abstraction Layer

SRS\_BSW\_00009 All Basic SW Modules shall be

standard.

platforms.

SRS\_BSW\_00161 The AUTOSAR Basic Software shall

SRS\_BSW\_00162 The AUTOSAR Basic Software shall

SRS\_BSW\_00164 The Implementation of interrupt service

SRS\_BSW\_00167 All AUTOSAR Basic Software Modules

SRS\_BSW\_00168 SW components shall be tested by a

Basis-SW

SRS\_BSW\_00170 The AUTOSAR SW Components shall

driver demands

SRS\_BSW\_00314 All internal driver modules shall separate

service routine

SRS\_BSW\_00323 All AUTOSAR Basic Software Modules

SRS\_BSW\_00325 The runtime of interrupt service routines

context shall be kept short

validity

SRS\_BSW\_00101 The Basic Software Module shall be able

SRS\_BSW\_00010 The memory consumption of all Basic

imported include files

horizontal interfaces

**Requirement Description Satisfied by**

pre-processor check of the versions of all

(MCAL) may not have hard coded

documented according to a common

SW Modules shall be documented for a defined configuration for all supported

to initialize variables and hardware in a

SRS\_BSW\_00158 - SWS\_ComM\_00464

provide a microcontroller abstraction layer which provides a standardized interface to higher software layers

provide a hardware abstraction layer

shall provide configuration rules and constraints to enable plausibility checks

provide information about their

function defined in a common API in the

dependency from faults, signal qualities,

the interrupt frame definition from the

shall check passed API parameters for

and functions that are running in interrupt

SRS\_BSW\_00327 Error values naming convention SWS\_ComM\_00234

routines shall be done by the Operating System, complex drivers or modules

separate initialization function

20 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

SWS\_ComM\_00649

SWS\_ComM\_00147

SWS\_ComM\_00499

SWS\_ComM\_00459

SWS\_ComM\_00499

SWS\_ComM\_00499

SWS\_ComM\_00820

SWS\_ComM\_00499

SWS\_ComM\_00820

SWS\_ComM\_00146

SWS\_ComM\_00499

SWS\_ComM\_00649

SWS\_ComM\_00429

SWS\_ComM\_00499

SWS\_ComM\_00649

SWS\_ComM\_00234

SWS\_ComM\_00499

SRS\_BSW\_00331 All Basic Software Modules shall strictly

SRS\_BSW\_00341 Module documentation shall contains all needed informations

object code, even mixed

SRS\_BSW\_00336 Basic SW module shall be able to shutdown

SRS\_BSW\_00342 It shall be possible to create an

SRS\_BSW\_00343 The unit of time for specification and

SRS\_BSW\_00344 BSW Modules shall support link-time configuration

SRS\_BSW\_00353 All integer type definitions of target and

SRS\_BSW\_00357 For success/failure of an API call a

SRS\_BSW\_00358 The return type of init() functions

SRS\_BSW\_00361 All mappings of not standardized

SRS\_BSW\_00369 All AUTOSAR Basic Software Modules

SRS\_BSW\_00373 The main processing function of each

convention

SRS\_BSW\_00375 Basic Software Modules shall report wake-up reasons

SRS\_BSW\_00377 A Basic Software Module can return a

SRS\_BSW\_00386 The BSW shall specify the configuration for detecting an error

SRS\_BSW\_00398 The link-time configuration is achieved on

module specific types

error codes via the API

SRS\_BSW\_00348 All AUTOSAR standard types and

separate error and status information

SRS\_BSW\_00337 Classification of development errors SWS\_ComM\_00234

AUTOSAR ECU out of modules provided as source code and modules provided as

configuration of Basic SW modules shall be preferably in physical time unit

constants shall be placed and organized

compiler specific scope shall be placed and organized in a single type header

standard return type shall be defined

implemented by AUTOSAR Basic Software Modules shall be void

keywords of compiler specific scope shall be placed and organized in a compiler specific type and keyword header

shall not return specific development

AUTOSAR Basic Software Module shall

SRS\_BSW\_00378 AUTOSAR shall provide a boolean type SWS\_ComM\_00499 SRS\_BSW\_00385 List possible error notifications SWS\_ComM\_00234

object code basis in the stage after

compiling and before linking

be named according the defined

in a standard type header file

21 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

SWS\_ComM\_00499

SWS\_ComM\_00499

SWS\_ComM\_00242, SWS\_ComM\_00612, SWS\_ComM\_00858

SWS\_ComM\_00370

SWS\_ComM\_00499

SWS\_ComM\_00146

SWS\_ComM\_00499

SWS\_ComM\_00499

SWS\_ComM\_00499

SWS\_ComM\_00499

SWS\_ComM\_00499

SWS\_ComM\_00499

SWS\_ComM\_00499

SWS\_ComM\_00499

SWS\_ComM\_00499

SWS\_ComM\_00499

SWS\_ComM\_00499

SWS\_ComM\_00499

SRS\_BSW\_00404 BSW Modules shall support post-build configuration

SRS\_BSW\_00405 BSW Modules shall support multiple configuration sets

SRS\_BSW\_00406 A static status variable denoting if a BSW

module is called

implementation

SRS\_BSW\_00414 Init functions shall have a pointer to a

SRS\_BSW\_00416 The sequence of modules to be initialized shall be configurable

DEM is fully operational.

SRS\_BSW\_00417 Software which is not part of the SW-C

SRS\_BSW\_00423 BSW modules with AUTOSAR interfaces

SRS\_BSW\_00424 BSW module main processing functions

SRS\_BSW\_00425 The BSW module description template

SRS\_BSW\_00426 BSW Modules shall ensure data

SRS\_BSW\_00427 ISR functions shall be defined and

SRS\_BSW\_00428 A BSW module shall state if its main

SRS\_BSW\_00432 Modules should have separate main

SRS\_BSW\_00433 Main processing functions are only

SRS\_BSW\_00437 Memory mapping shall provide the

the SW-C Template

between BSW modules

description template

write/transmit data path

SRS\_BSW\_00422 Pre-de-bouncing of error status

parameter

SRS\_BSW\_00407 Each BSW module shall provide a

SRS\_BSW\_00413 An index-based accessing of the

module is initialized shall be initialized with value 0 before any APIs of the BSW

instances of BSW modules shall be done

shall report error events only after the

information is done within the DEM

shall be describable with the means of

shall not be allowed to enter a wait state

shall provide means to model the defined trigger conditions of schedulable objects

consistency of data which is shared

documented in the BSW module

processing function(s) has to be

executed in a specific order or sequence

processing functions for read/receive and

possibility to define RAM segments which

SRS\_BSW\_00429 Access to OS is restricted SWS\_ComM\_00499

allowed to be called from task bodies provided by the BSW Scheduler

function to read out the version information of a dedicated module

configuration structure as single

22 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

SWS\_ComM\_00499

SWS\_ComM\_00499

SWS\_ComM\_00649, SWS\_ComM\_00863

SWS\_ComM\_01019, SWS\_ComM\_01020, SWS\_ComM\_01021

SWS\_ComM\_00869, SWS\_ComM\_00870

SWS\_ComM\_00303

SWS\_ComM\_00686

SWS\_ComM\_00051

SWS\_ComM\_00110

SWS\_ComM\_00845, SWS\_ComM\_00846, SWS\_ComM\_00867, SWS\_ComM\_00868

SWS\_ComM\_00083

SWS\_ComM\_00091

SWS\_ComM\_00893, SWS\_ComM\_00894

SWS\_ComM\_00302

SWS\_ComM\_00159

SWS\_ComM\_00327

SWS\_ComM\_00079

SWS\_ComM\_00138

are not to be initialized during startup

execute a service offered by a BSW

initiate the wake-up and keep awake

modes independently for each physical

by an independent communication mode

support two communication modes for

provide an API which allows application to query the current communication mode

provide an indication of communication

request after wakeup shall be

able to prevent waking up physical

channels shall be configurable at pre

provide an API for querying the requested communication mode

provide a counter for inhibited

channels to the Communication Manager

coordinate multiple communication

provide an API allowing collecting

communication requests

each physical channel

module in different partitions

SRS\_BSW\_00438 Configuration data shall be defined in a structure

SRS\_BSW\_00441 Naming convention for type, macro and function

SRS\_BSW\_00439 Enable BSW modules to handle interrupts

SRS\_BSW\_00459 It shall be possible to concurrently

SRS\_ModeMgm\_00049 The Communication Manager shall

channel

SRS\_ModeMgm\_09078 The Communication Manager shall

requests

SRS\_ModeMgm\_09081 The Communication Manager shall

SRS\_ModeMgm\_09083 The Communication Manager shall

SRS\_ModeMgm\_09084 The Communication Manager shall

SRS\_ModeMgm\_09085 The Communication Manager shall

mode changes

SRS\_ModeMgm\_09087 The Minimum duration of communication

configurable

SRS\_ModeMgm\_09089 The Communication Manager shall be

SRS\_ModeMgm\_09090 Relationship between users and physical

compile time

SRS\_ModeMgm\_09133 It shall be possible to assign physical

SRS\_ModeMgm\_09149 The Communication Manager shall

SRS\_ModeMgm\_09155 The Communication Manager shall

channels

physical channels

SRS\_ModeMgm\_09071 It shall be possible to limit communication

SRS\_ModeMgm\_09080 Each physical channel shall be controlled

23 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

SWS\_ComM\_00108, SWS\_ComM\_00224

SWS\_ComM\_00124, SWS\_ComM\_00156, SWS\_ComM\_00163

SWS\_ComM\_00664

SWS\_ComM\_00176

SWS\_ComM\_00164, SWS\_ComM\_00959

SWS\_ComM\_00165

SWS\_ComM\_00165

SWS\_ComM\_00165, SWS\_ComM\_00694, SWS\_ComM\_01014, SWS\_ComM\_01015

communication requests

number of inhibited "Full Communication"

independently for each physical channel

support users that are connected to no

able to handle the Partial Networks on

arbitrate and coordinate requests from users on physical channel and users on

state machine shall be instantiated

internal and external PNC activation

communication mode limitation,

SRS\_ModeMgm\_09156 It shall be provided an API to retrieve the

mode requests

SRS\_ModeMgm\_09157 It shall be possible to revoke a

SRS\_ModeMgm\_09168 The Communication Manager shall

physical channel

SRS\_ModeMgm\_09172 It shall be possible to evaluate the current communication mode

Flexray and CAN

SRS\_ModeMgm\_09247 For each configured PNC an independent

SRS\_ModeMgm\_09248 it shall be possible to distinguish between

SRS\_ModeMgm\_09243 The Communication Manager shall be

SRS\_ModeMgm\_09246 The communication manager shall

PNCs

requests

24 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

<span id="page-24-0"></span>**7 Functional specification**

[SWS\\_ComM\\_00110\)](#page-74-2).⌋()

since release 2.0.

**synchronization** with AUTOSAR NM.

channel.⌋(SRS\_ModeMgm\_09083)

channel.⌋(SRS\_ModeMgm\_09083)

COMM\_NO\_COMMUNICATION.⌋(SRS\_ModeMgm\_09083)

The Communication Manager (ComM) module simplifies the resource management for the users, whereat users may be runnable entities, SW-Cs, the BswM (e.g. SW-C

<span id="page-24-2"></span>**[SWS\_ComM\_00867]** ⌈The ComM shall provide three different Communication Modes. The highest Communication Mode shall be COMM\_FULL\_COMMUNICATION. The lowest Communication Mode shall be

<span id="page-24-1"></span>**[SWS\_ComM\_00151]** ⌈For a user it shall only be possible to request the Communication Modes COMM\_NO\_COMMUNICATION and COMM\_FULL\_COMMUNICATION (see ComM\_RequestComMode(),

*Rationale for [SWS\\_ComM\\_00151:](#page-24-1)* The Communication Mode COMM\_SILENT\_COMMUNICATION and sub-modes/sub-states are only necessary for

<span id="page-24-3"></span>**[SWS\_ComM\_00868]** ⌈The Communication Mode COMM\_SILENT\_COMMUNICATION

*Note:* The possibility to request COMM\_SILENT\_COMMUNICATION mode is removed

*Comment:* The ComM module allows querying the Communication Mode requested by a particular user (see ComM\_GetRequestedComMode(), [SWS\\_ComM\\_00079\)](#page-76-1).

*Comment:* The ComM module allows querying the actual Communication Mode of a

**[SWS\_ComM\_00845]** ⌈In COMM\_FULL\_COMMUNICATION mode, the ComM module shall allow transmission and reception on the affected physical

**[SWS\_ComM\_00846]** ⌈In COMM\_NO\_COMMUNICATION mode, the ComM module shall prevent transmission and reception on the affected physical

<span id="page-24-4"></span>**[SWS\_ComM\_00686]** ⌈If at least one of multiple independent user requests demands a higher Communication Mode (see [SWS\\_ComM\\_00867](#page-24-2) and [SWS\\_ComM\\_00868\)](#page-24-3), the ComM module shall set this higher Communication Mode

shall only be used for network synchronization.⌋(SRS\_ModeMgm\_09083)

channel (see ComM\_GetCurrentComMode(), [SWS\\_ComM\\_00083\)](#page-77-1)

as the target Communication Mode.⌋(SRS\_ModeMgm\_09078)

request via BswM) or DCM (communication needed to diagnostic purpose).

25 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

*Rationale for [SWS\\_ComM\\_00686:](#page-24-4)* ComM coordinates multiple independent user requests according to the "highest wins" strategy: COMM\_FULL\_COMMUNICATION

**[SWS\_ComM\_00500]** ⌈The ComM module shall not queue user requests. The latest user request of the same user shall overwrite an old user request even if the request

<span id="page-25-0"></span>**[SWS\_ComM\_00866]** ⌈If configuration parameter ComMNmVariant=FULL|LIGHT|NONE [\(ECUC\\_ComM\\_00568\)](#page-129-1), an DCM\_ActiveDiagnostic indication shall be treated as a COMM\_FULL\_COMMUNICATION request for the specified communication channel (see

*Rationale for [SWS\\_ComM\\_00866:](#page-25-0)* If more channels needed for diagnostic purpose,

**[SWS\_ComM\_00092]** ⌈There shall be one Communication Mode target state (evaluated according to [SWS\\_ComM\\_00686\)](#page-24-4) per communication channel. This target mode can differ temporarily from the actual mode controlled by the

*Comment:* Mode switching by the corresponding Bus State Manager module takes

<span id="page-25-1"></span>**[SWS\_ComM\_00084]** ⌈The ComM module shall propagate a call of ComM\_GetCurrentComMode() (see [SWS\\_ComM\\_00083\)](#page-77-1) to the Bus State Manager module(s) for the channel(s) the user are configured to (see also

*Rationale for [SWS\\_ComM\\_00084:](#page-25-1)* State requests have to be propagated to the corresponding Bus State Manager module since the ComM module does not control

*Comment*: This feature is not used by a "normal SW-C" because they don't have knowledge about channels. This feature is necessary for privileged SW-Cs, which

<span id="page-25-2"></span>**[SWS\_ComM\_00884]** ⌈The ComM module shall store status if communication for a channel is allowed or not allowed in separate CommunicationAllowed boolean flags for all supported channels. The default value after ComM initialization shall be

<span id="page-25-3"></span>**[SWS\_ComM\_00885]** ⌈Status changes for communication allowed or not allowed in [SWS\\_ComM\\_00884](#page-25-2) shall be provided to ComM in

(have to) know about the system topology, e.g. system diagnostic functions.

communication is not allowed, i.e. CommunicationAllowed=FALSE.⌋()

ComM\_DCM\_ActiveDiagnostic(channel)*,* [SWS\\_ComM\\_00873\)](#page-86-1).⌋()

DCM needs to indicate DCM\_ActiveDiagnostic for each channel.

corresponding Bus State Manager module.⌋()

[SWS\\_ComM\\_00176](#page-77-2) and [SWS\\_ComM\\_00798\)](#page-78-2)⌋()

ComM\_CommunicationAllowed(<channel>, TRUE|FALSE)[\(SWS\\_ComM\\_00871\)](#page-88-1) indications.⌋()

time and a mode inhibition can be active.

the actual bus state.

Communication Mode overrules COMM\_NO\_COMMUNICATION.

is not finished.⌋()

26 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

27 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

**[SWS\_ComM\_00910]** ⌈PNC functionality shall only exist if the parameter

**[SWS\_ComM\_00911]** ⌈Enabling or disabling of the PNC functionality shall be postbuild configurable using the parameter ComMPncEnabled (see

<span id="page-26-0"></span>**7.1 Partial Network Cluster Management**

represent the communication mode of a PNC.

ComM users are used to request and release the PNCs.

COM bit vector by means of a COM signal to ComM.

Deactivation of single FlexRay ECU is not possible.

<span id="page-26-2"></span>**7.1.2 Partial Network Cluster Management Functionality**

ComMPncSupport is set to TRUE. (see [ECUC\\_ComM\\_00839\)](#page-117-0).⌋()

AUTOSAR SWS CAN NM and AUTOSAR SWS FlexRay NM.

ComM implements a state machine for each partial network cluster (PNC) to

Each PNC has its own state. The state definitions are related to the states of ComM

The status of all PNCs on the nodes of a system channel is exchanged via network

Each PNC uses a dedicated bit position within a bit vector in the NM user data on CAN and FlexRay. If a PNC is requested by a local ComM user on the node, the node sets the corresponding bit in the NM user data to 1. If the PNC is not requested anymore; the node sets the corresponding bit in the NM user data to 0. The BusNms collect and aggregate the NM user data for the PNCs and provide the status via a

Each PNC uses the same bit position in the NM user data on every system channel with NM. ComM uses two types of bit vector named EIRA and ERA to exchange PNC status information. The definition of "EIRA" and "ERA" are located in the

ComM requests and releases the system communication bus channels needed for a

Enabling or disabling the partial network cluster management in the node shall be

Partial networking shall be supported on the bus types CAN, FlexRay. Activation and deactivation of the I-PDU groups of the PNCs on a FlexRay node is required to avoid false timeouts. Starting and Stopping of I-PDU groups in COM are handled in BSWM.

<span id="page-26-1"></span>**7.1.1 Overview**

for a simple mapping.

management user data.

PNC on a node.

post-build configurable.

[ECUC\\_ComM\\_00878\)](#page-120-2).⌋()

*Comment:* The ComM module notifies the BswM about every state change of the PNC state machine by calling BswM\_ComM\_CurrentPncMode(). (refer to

**[SWS\_ComM\_00982]** ⌈For exchanging PNC status information, bit vectors shall be used. (i.e. only one signal containing a maximum of 56 PNC status information

*Comment*: ComM expects that the PNC bit vector is configured as an array of type

**[SWS\_ComM\_00825]** ⌈ The byteIndex and bitIndex, in which a bit corresponding to

*Hint:* The value of <PNC Vector Offset> (and <PNC Vector Length>, if needed) can

*Comment*: SWS\_ComM\_00825 defines only the calculation of the byteIndex and

**[SWS\_ComM\_00984]** ⌈ComM receives the bit vectors (signals) which can be

**[SWS\_ComM\_00986]** ⌈The ComM shall provide the API ComM\_COMCbk\_<sn>() to

**[SWS\_ComM\_00916]** ⌈The ComM module shall be able to distribute the status of a PNC (result of the PNC state machine) via one or more communications busses using one or more COM signals ,as a bit vector, containing a bit which represents the status of the PNC with ComMPncComSignalDirection "TX" assigned to this PNC.

**[SWS\_ComM\_00953]** ⌈If the PNC functionality is enabled using the configuration parameter ComMPncEnabled set to TRUE (see [ECUC\\_ComM\\_00878\)](#page-120-2), all actions related to PNC changes shall be executed before the channel related actions

**[SWS\_ComM\_00909]** ⌈ For every Partial Network, only one PNC state machine shall be implemented (i.e. One PNC state machine per PNC, independent of the amount

be obtained from the <Bus> Network Management modules configuration.

ComMPncComSignalKind EIRA or ERA using Com\_ReceiveSignal().⌋()

indicate a change of signal(s) within the module communication.⌋()

(For more details, refer to [Figure 2: PNC State Machine\)](#page-29-0)⌋()

uint8\_n, see config parameter ComMPncComSignalRef.

one ComMPncId resides, shall be determined as follows: byteIndex=(ComMPncId div 8) - <PNC Vector Offset>

[SWS\\_ComM\\_00908\)](#page-28-0)

bitIndex=(ComMPncId mod 8)⌋()

bitIndex, not how it shall be implemented.

<span id="page-27-0"></span>**7.1.3 ComM PNC state machine**

of ComMChannels).⌋ ()

machines. ⌋()

(channel related actions, see Chapter 7.3).⌋()

bits).⌋()

28 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

**[SWS\_ComM\_00920]** ⌈The ComM module shall support up to 56 PNC state

**[SWS\_ComM\_00924]** ⌈ The PNC state machine shall consist of the two main states

<span id="page-28-0"></span>**[SWS\_ComM\_00908]** ⌈Every state change (listed within the ComM\_PncModeType), excluding entering of the main state COMM\_PNC\_NO\_COMMUNICATION coming from PowerOff, shall be notified by the API call BswM\_ComM\_CurrentPncMode() with

**[SWS\_ComM\_00978]** ⌈ State transitions of the PNC state machines in ComM, triggered by a call to ComM\_RequestComMode() shall be executed in the

*Comment*: Every PN activation triggers sending of the PN-vector n-times thus it

**[SWS\_ComM\_00944]** ⌈ If at least one bit corresponding to the PNC within the Rx bitvectors with signal type "EIRA" equals '1', then the bit corresponding to this PNC

**[SWS\_ComM\_00945]** ⌈ If the configuration parameter ComMPncGatewayEnabled (see [ECUC\\_ComM\\_00840\)](#page-115-0) is true and the parameter ComMPncGatewayType is set for a ComMChannel and at least one bit corresponding to the PNC within the Rx bitvectors with signal type "ERA" equals '1', then the bit corresponding to this PNC

*Note:* ComM aggregates the EIRA / ERA vectors from different bus systems resulting

**[SWS\_ComM\_00971]** ⌈ The trigger ComM\_COMCbk represents a notification by the AUTOSAR Communication module about a received signal containing PNC status

**[SWS\_ComM\_00972]** ⌈ The trigger "ComMUser" represents a notification about a communication request of a ComMUser by calling the API

**[SWS\_ComM\_00987]** ⌈ Within the ComM\_MainFunction\_<Channel.ShortName> of a channel that is mapped to one or more PNCs, the requested state shall be

1. ComM user requests of ComM users mapped to one or more PNCs of that

3. ERA (if the configuration switch ComMPncGatewayEnabled is set to

COMM\_PNC\_FULL\_COMMUNICATION and COMM\_PNC\_NO\_COMMUNICATION.⌋ ()

shall consist of the sub states COMM\_PNC\_PREPARE\_SLEEP, COMM\_PNC\_READY\_SLEEP and COMM\_PNC\_REQUESTED.⌋ ()

ComM\_MainFunction\_<Channel.ShortName> only.⌋ ()

would increase the busload without debouncing.

whithin EIRA in ComM shall be set to '1'⌋ ()

within ERA in ComM shall be set to '1'.⌋ ()

information called ERA of EIRA.⌋ ()

ComM\_RequestComMode().⌋ ()

handled in the following order:

channel

TRUE) 4. EIRA⌋ ()

in one EIRA generally and one ERA per ComM channel.

the entered PNC state.⌋ ()

**[SWS\_ComM\_00907]** ⌈ The PNC main state COMM\_PNC\_FULL\_COMMUNICATION

29 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

2. ComM user requests of ComM users mapped to that channel

*Comment*: Requests are handled in main functions of those channels they affect.

ComMPncComSignal (see [ECUC\\_ComM\\_00881\)](#page-134-2).⌋()

COMM\_PNC\_REQUESTED

channels FlexRay, Can1, Can2 …

ComM\_RequestComMode() OR ComM\_COMCbk() [ComMUser = FullCom OR (PNC bit within ERAn=1 AND ComMPNCGatewayEnabled = TRUE AND ComMPncGatewayType is set) ] /BswM\_ComM\_CurrentPncMode() Com\_SendSignal()

Channel Full Communication Request()

ComM\_RequestComMode() OR ComM\_COMCbk() [ComMUser = FullCom OR (PNC bit within ERAn=1 AND ComMPNCGatewayEnabled = TRUE AND ComMPncGatewayType is set) ] /BswM\_ComM\_CurrentPncMode() Com\_SendSignal()

Channel Full Communication Request()

<span id="page-29-0"></span>**Figure 2: PNC State Machine**

shall be the default PNC state from power off.⌋ ()

the according channels.⌋ ()

PNC.

**[SWS\_ComM\_00919]** ⌈It shall be possible to assign more than one COM signal containing bits representing the PNC to one PNC using the configuration container

*Rational:* This allows the configurator to assign e.g. one EIRA and n ERAs to one

*Comment*: The different IDs of EIRA can be configured to the physical supported

**[SWS\_ComM\_00827**] ⌈ Regarding "Communication allowed" and mode inhibitions, requests originating from a pnc state machine shall be treated like user requests for

COMM\_PNC\_FULL\_COMMUNICATION

ComM\_RequestComMode() OR ComM\_COMCbk() [ComMUser = NoCom AND (NOT (PNC bit within ERAn=1 AND ComMPNCGatewayEnabled = TRUE AND ComMPncGatewayType is set))] /BswM\_ComM\_CurrentPncMode() Com\_SendSignal()

Release Channel Full Communication Request

/BswM\_ComM\_CurrentPncMode()

COMM\_PNC\_READY\_SLEEP COMM\_PNC\_PREPARE\_SLEEP

ComM\_COMCbk() [PNC bit within EIRA = 0] /BswM\_ComM\_CurrentPncMode() Start ComMPncPrepareSleepTimer

ComM\_COMCbk() [PNC bit within EIRA = 1] /BswM\_ComM\_CurrentPncMode() Stop ComMPncPrepareSleepTimer

> ComM\_EcuM\_PNCWakeUpIndication() /BswM\_ComM\_CurrentPncMode()

ComM\_RequestComMode() OR ComM\_COMCbk() [ComMUser = FullCom OR (PNC bit within ERAn=1 AND ComMPNCGatewayEnabled = TRUE AND ComMPncGatewayType is set) ] /BswM\_ComM\_CurrentPncMode() Com\_SendSignal()

> ComM\_EcuM\_WakeUpIndication() [ComMSynchronousWakeUp = TRUE] /BswM\_ComM\_CurrentPncMode() Start ComMPncPrepareSleepTimer

ComMPncPrepareSleepTimer

/BswM\_ComM\_CurrentPncMode()

[expired]

Channel Full Communication Request() Stop ComMPncPrepareSleepTimer

30 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

The main state COMM\_PNC\_NO\_COMMUNICATION is the target state as long as

**[SWS\_ComM\_00926]** ⌈ The PNC main state COMM\_PNC\_NO\_COMMUNICATION

COMM\_PNC\_NO\_COMMUNICATION

Start ComMPncPrepareSleepTimer ComM\_COMCbk() [PNC bit within EIRA = 1]

PowerOff

**7.1.3.1 Behavior in PNC main state COMM\_PNC\_NO\_COMMUNICATION**

the PNC is neither requested ECU internally nor requested externally.

**[SWS\_ComM\_00931]** ⌈ If the API ComM\_EcuM\_WakeUpIndication() is called in PNC state COMM\_PNC\_NO\_COMMUNICATION, and the configuration switch ComMSynchronousWakeUp is set to TRUE (see [ECUC\\_ComM\\_00695\)](#page-118-0), the PNC main state COMM\_PNC\_NO\_COMMUNICATION shall be left and the PNC sub state

**[SWS\_ComM\_00990]** ⌈ If the API ComM\_EcuM\_WakeUpIndication() is called in PNC state COMM\_PNC\_NO\_COMMUNICATION, and the configuration switch ComMSynchronousWakeUp is set to FALSE, the PNC main state

*Comment*: In case of asynchronous wake up, the PNC state shall stay in COMM\_PNC\_NO\_COMMUNICATION until the PNC request is received (PNC bit in

**[SWS\_ComM\_00964]**⌈ If the API ComM\_EcuM\_PNCWakeUpIndication(<PNC>) (see SWS\_ComM\_91001) is called in PNC state PNC\_NO\_COMMUNICATION, the PNC main state PNC\_NO\_COMMUNICATION shall be left and the PNC sub state

**[SWS\_ComM\_00932]** ⌈ When at least one ComMUser assigned to this PNC requests "Full Communication" in PNC main state COMM\_PNC\_NO\_COMMUNICATION, this state shall be left and the sub state COMM\_PNC\_REQUESTED of the main state

**[SWS\_ComM\_00933]** ⌈ When in main state COMM\_PNC\_NO\_COMMUNICATION at least one bit representing this PNC in EIRA changes to '1', the main state COMM\_PNC\_NO\_COMMUNICATION shall be left and the

**[SWS\_ComM\_00934]** ⌈ When in main state COMM\_PNC\_NO\_COMMUNICATION at least one bit representing this PNC in an ERAn changes to '1', the main state COMM\_PNC\_NO\_COMMUNICATION shall be left and the sub state COMM\_PNC\_REQUESTED shall be entered if the parameter ComMPncGatewayEnabled [\(ECUC\\_ComM\\_00840\)](#page-115-0) equals TRUE and ComMPncGatewayType is set for the according ComMChannels of these ERAs.⌋ ()

**7.1.3.2 On entry of PNC main state COMM\_PNC\_NO\_COMMUNICATION from** 

**[SWS\_ComM\_00927]** ⌈ After switching on the power supply, main state

COMM\_PNC\_NO\_COMMUNICATION shall be entered from PowerOff.⌋ ()

**7.1.3.3 Behavior in PNC main state COMM\_PNC\_FULL\_COMMUNICATION**

COMM\_PNC\_PREPARE\_SLEEP shall be entered.⌋ ()

PNC\_PREPARE\_SLEEP shall be entered.⌋ ()

COMM\_PNC\_FULL\_COMMUNICATION shall be entered.⌋ ()

COMM\_PNC\_READY\_SLEEP shall be entered. ⌋ ()

EIRA is set to '1').

**PowerOff**

COMM\_PNC\_NO\_COMMUNICATION shall be the current state.⌋ ()

31 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

**[SWS\_ComM\_00929]** ⌈ All ComMChannels assigned to this PNC shall be in state

**[SWS\_ComM\_00930]** ⌈ When entering the PNC sub state COMM\_PNC\_REQUESTED and if ComMPncGatewayEnabled = FALSE or on all ComMChannels the PNC belongs to the ComMPncGatewayType is not set, the API Com\_SendSignal()shall be called with the value '1' for the bit representing this PNC for the Com signal assigned to this PNC with ComMPncComSignalDirection

**[SWS\_ComM\_00992]** ⌈ When entering the PNC sub state COMM\_PNC\_REQUESTED and if ComMPncGatewayEnabled = TRUE, the API Com\_SendSignal() shall be called with the value '1' for the bits representing this PNC for the Com signals assigned to this PNC with ComMPncComSignalDirection "TX" for all ComM channels related to this PNC

<span id="page-31-1"></span>**[SWS\_ComM\_00993]** ⌈ Every time the sub state COMM\_PNC\_REQUESTED is entered from other states, ComM shall request COMM\_FULL\_COMMUNICATION for all configured ComM channels for this PNC, even if the channel is already

**[SWS\_ComM\_00164]** ⌈ If ComMPncGatewayEnabled == TRUE and either on entering COMM\_PNC\_REQUESTED or within COMM\_PNC\_REQUESTED, the API Com\_SendSignal() shall be called with the value "1" for the bit representing this PNC for the Com signal assigned to this PNC with ComMPncComSignalDirection == "TX" on all ComM channels related to this PNC where ComMPncGatewayType

if at least one ComM user assigned to this PNC request "Full Com" or at least one ComMPncComSignal received by Com\_ReceiveSignal() from a channel where the signal attributes ComMPncComSignalDirection == "RX" and ComMPncComSignalKind == "ERA" and the channel attribute ComMPncGatewayType == "COMM\_GATEWAY\_TYPE\_ACTIVE" is set to

<span id="page-31-0"></span>**[SWS\_ComM\_00959]** ⌈ If ComMPncGatewayEnabled == TRUE and within COMM\_PNC\_REQUESTED, the API Com\_SendSignal() shall be called with the value "0" for the bit representing this PNC for the Com signal assigned to this PNC with ComMPncComSignalDirection == "TX" on all ComM channels related to this PNC where ComMPncGatewayType == COMM\_GATEWAY\_TYPE\_PASSIVE if all ComM users assigned to this PNC request "No Com" and all ComMPncComSignals received by Com\_ReceiveSignal() from a channel where the signal attributes

and having ComMPncGatewayType == COMM\_GATEWAY\_TYPE\_ACTIVE.⌋ ()

**7.1.3.5 Behavior in PNC sub state COMM\_PNC\_REQUESTED**

== COMM\_GATEWAY\_TYPE\_PASSIVE

"1".⌋ (SRS\_ModeMgm\_09243)

**7.1.3.4 On entry of PNC sub state COMM\_PNC\_REQUESTED**

Full Communication.⌋ ()

"TX".⌋ ()

requested.⌋ ()

32 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

ComMPncComSignalDirection == "RX" and ComMPncComSignalKind == "ERA" and the channel attribute ComMPncGatewayType ==

As long as at least one ComMUser assigned to this PNC requests "Full

**[SWS\_ComM\_00966]** ⌈ If ComM0PncVectorAvoidance is set to TRUE and if all signals are set to '0' (because of [SWS\\_ComM\\_00959\)](#page-31-0) for the referenced

As soon as at least one signal is set back to '1' again, the ComM module shall

As long as a PNC is requested remotely (i.e. at least one bit within the ERA signal assigned to this PNC equals '1') and the configuration switch ComMPncGatewayEnabled is set to TRUE (see [ECUC\\_ComM\\_00840\)](#page-115-0),

**[SWS\_ComM\_00938]** ⌈ When all ComMUsers assigned to this PNC request "No Communication", the sub state COMM\_PNC\_REQUESTED shall be left and the sub state COMM\_PNC\_READY\_SLEEP shall be entered, if the configuration switch ComMPncGatewayEnabled is set to FALSE or on all channels the PNC belongs to

**[SWS\_ComM\_00991]** ⌈ When all ComMUsers assigned to this PNC request "No Communication" and the PNC bit in all ERAn is equal to 0, the sub state COMM\_PNC\_REQUESTED shall be left and the sub state COMM\_PNC\_READY\_SLEEP shall be entered, if the configuration switch ComMPncGatewayEnabled is set to TRUE and ComMPncGatewayType is set for

**[SWS\_ComM\_00960]** ⌈ When entering the PNC sub state COMM\_PNC\_READY\_SLEEP from COMM\_PNC\_REQUESTED, the API Com\_SendSignal() shall be called with the value '0' for the bit representing this PNC for all Com signals assigned to this PNC with ComMPncComSignalDirection

**[SWS\_ComM\_00961]** ⌈ When entering the PNC sub state COMM\_PNC\_READY\_SLEEP from COMM\_PNC\_REQUESTED, ComM shall release the COMM\_FULL\_COMMUNICATION request for all configured ComM

"COMM\_GATEWAY\_TYPE\_ACTIVE" are set to "0".⌋ ( SRS\_ModeMgm\_09243)

Communication", COMM\_PNC\_REQUESTED will be the current PNC state.

ComMChannel(s), the ComM module shall release this ComMChannel.

COMM\_PNC\_REQUESTED will be the current PNC state.

request this ComMChannel again.⌋ ()

the ComMPncGatewayType is not set. ⌋ ()

the according ComMChannels of these ERAs.⌋ ()

"TX".⌋ ()

channels for this PNC.⌋ ()

**7.1.3.6 On entry PNC sub state COMM\_PNC\_READY\_SLEEP**

**7.1.3.7 Behavior in PNC sub state COMM\_PNC\_READY\_SLEEP**

33 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

As long as the PNC is requested (i.e. at least one PNC bit within EIRA equals '1') and no ComMUser assigned to this PNC requests "Full Communication",

**[SWS\_ComM\_00940]** ⌈ If the PNC is released (i.e. all PNC bits within EIRA equals '0'), the sub state COMM\_PNC\_READY\_SLEEP shall be left and the sub state

**[SWS\_ComM\_00165]**⌈ In PNC sub state COMM\_PNC\_READY\_SLEEP when at least one ComMUser assigned to this PNC requests "Full Communication" or ComMPncGatewayEnabled [\(ECUC\\_ComM\\_00887\)](#page-116-0) equals TRUE, one bit representing this PNC in an ERAn changes to '1' and ComMPncGatewayType is set for the according ComMChannels of these ERAs, this state shall be left and the sub state COMM\_PNC\_REQUESTED shall be entered.⌋ ( SRS\_ModeMgm\_09246

**[SWS\_ComM\_00952]** ⌈ If the sub state COMM\_PNC\_PREPARE\_SLEEP is entered, the timer ComMPncPrepareSleepTimer (see [ECUC\\_ComM\\_00841\)](#page-116-1) shall be

As long as the timer ComMPncPrepareSleepTimer (see [ECUC\\_ComM\\_00841\)](#page-116-1) is running and no changes in ComMUser, EIRA or ERAn occur,

**[SWS\_ComM\_00947]** ⌈ When the timer ComMPncPrepareSleepTimer (see [ECUC\\_ComM\\_00841\)](#page-116-1) expires, the PNC sub state COMM\_PNC\_PREPARE\_SLEEP shall be left and the PNC main state COMM\_PNC\_NO\_COMMUNICATION shall be

**[SWS\_ComM\_00948]** ⌈ When in COMM\_PNC\_PREPARE\_SLEEP at least one ComMUser assigned to this PNC requests "Full Communication", the COMM\_PNC\_PREPARE\_SLEEP state shall be left. The timer ComMPncPrepareSleepTimer shall be stopped and the sub state

**[SWS\_ComM\_00950]** ⌈ When in COMM\_PNC\_PREPARE\_SLEEP at least one PNC bit within EIRA changes to '1', the sub state COMM\_PNC\_PREPARE\_SLEEP shall be left. The timer ComMPncPrepareSleepTimer shall be stopped and the sub state

COMM\_PNC\_READY\_SLEEP will be the current state.

COMM\_PNC\_PREPARE\_SLEEP shall be entered. ⌋ ()

,SRS\_ModeMgm\_09247, SRS\_ModeMgm\_09248)

started with the configured initial value.⌋ ()

entered.⌋ ()

**7.1.3.8 On entry of PNC sub state COMM\_PNC\_PREPARE\_SLEEP**

**7.1.3.9 Behavior in PNC sub state COMM\_PNC\_PREPARE\_SLEEP**

COMM\_PNC\_PREPARE\_SLEEP will be the current state.

COMM\_PNC\_REQUESTED state shall be entered.⌋ ()

COMM\_PNC\_READY\_SLEEP shall be entered. ⌋ ()

34 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

**[SWS\_ComM\_00951]** ⌈ When in sub state COMM\_PNC\_PREPARE\_SLEEP at least one PNC bit within ERAn changes to '1', the parameter ComMPncGatewayEnabled equals TRUE and ComMPncGatewayType is set for the according ComMChannels

of these ERAs, the sub state COMM\_PNC\_PREPARE\_SLEEP shall be left. The timer ComMPncPrepareSleepTimer shall be stopped and the sub state

When a Partial Network is connected to more than one ComMChannel than it is coordinated either on all channels or not at all (see AUTOSAR\_TPS\_SystemTemplate

*Note:* If PNCs are assigned to different ComMChannels and those channels are not coordinated by a PncGateway, then it has to be ensured, that the affected ComMChannels are requested and released to the same point in time. Because an application should not care about channel states, if PNCs are used. Or in other words, if a PNC is requested (passively) then also all referenced ComMChannels shall be requested, because an application expects that all ComMChannels assigned

*Note:* Even if the configuration parameter ComMPncGatewayEnabled (see [ECUC\\_ComM\\_00840\)](#page-115-0) is TRUE and the parameter ComMPncGatewayType is set to COMM\_GATEWAY\_TYPE\_ACTIVE for a ComMChannel (see [ECUC\\_ComM\\_00842\)](#page-125-0), the active PNC gateway still behaves as shown in [Figure 2:](#page-29-0) 

*Comment*: An active PNC gateway on a system channel shall be the last node on a

*Comment*: If the bit for a PNC is equal to zero in all ERAn, no other node than the

*Comment*: The passively coordinated channels exist only if they are connected to more than one PNC gateway. If the PNC gateway functionality of ComM is enabled (ComMPncGatewayEnabled = true) ComM channels mapped to this gateway can be set to type active or passive (COMM\_GATEWAY\_TYPE\_ACTIVE or COMM\_GATEWAY\_TYPE\_PASSIVE). If a ComM channel is mapped to two different PNC gateways, only one gateway coordinates this channel actively, while the other passively. That means, a PNC gateway is always mapped to at least one ComM channel type active and may be mapped to one or some ComM channels type

COMM\_PNC\_REQUESTED shall be entered.⌋ ()

<span id="page-34-0"></span>**7.1.4 PNC Gateway**

to this PNCs are requested.

**7.1.4.1 Active PNC Gateway**

system channel that releases a PNC.

PNC gateway is requesting the PNC.

**7.1.4.2 Passive PNC Gateway**

[PNC State Machine.](#page-29-0)

passive.

[constr\_5094]).

35 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

User

PN

4: Configuration with Partial Network Gateway Use Case 2

Channel 2

Channel 1

*Comment*: A PNC gateway requests the PNC if a local ComM user requests the PNC or at least one PNC bit within ERA originate from the actively coordinated system

*Comment to [SWS\\_ComM\\_00959](#page-31-0)*: A PNC gateway calculates the PNCs bit value in the ERA Tx bitvectors to be sent for a passively coordinated channel, in the same manner as the bit value in ERA for an actively coordinated channel, but sets the

User

PN 2

Channel 2

3: Configuration with Partial Network Gateway Use Case 1

PN 1

Channel 1

User

Channel

Control

EthIfSwitch-Portgroup

7: Configuration without Partial Network and EthIfSwitch - Portgroup control via Channel request

channels of a passive PNC gateway is not equal to 0.

<span id="page-35-0"></span>**7.1.5 ComM User to PNC Relations**

User

PN

Channel

2: Redundant Configuration

User

User

PN

Channel

1: Configuration with Partial Network

User

PN

Channel

Link-Information

EthIfSwitch-Portgroup

6: Configuration with Partial Network and EthIfSwitch - Portgroup control via BswM

PNC's bit to '0' according to the rules of [SWS\\_ComM\\_00959.](#page-31-0)

<span id="page-35-2"></span><span id="page-35-1"></span>Figure 3: User to Partial network and channel Mapping Use Cases

[ECUC\\_ComM\\_00876\)](#page-133-0).⌋ ()

configuration.

36 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

*Comment*: The BusNM Filter configuration shall be independant from the ComM PNC

**[SWS\_ComM\_00994]** ⌈ No restrictions from the configuration of the BusNm Filter for

**[SWS\_ComM\_00912]** ⌈ It shall be possible to map a configurable amount of ComMUsers to one or more PNCs using the parameter ComMUserPerPnc (see

partial networking shall apply to ComM user assignment to PNCs.⌋ ()

AUTOSAR CP R19-11

User

Channel

5: Configuration without Partial Network

*Rational:* This enables waking up a PNC without being a member of the PNC, e.g. if a node just triggers a wake up of a PNC but the node is not kept awake by the PNC

**[SWS\_ComM\_00995]** ⌈ It shall be possible to map a configurable amount of ComMUsers to one or more ComM channels using the parameter

*Comment*: The existing mapping of ComM users to system channels shall still be possible for backward compatibility. (i.e. the configuration containers will stay

**[SWS\_ComM\_00913]** ⌈ It shall be possible to map a configurable amount of PNC(s) to a configurable amount of ComM channels using the parameter

**[SWS\_ComM\_00996]** ⌈ It shall not be possible to map a ComMUsers to a PNC and in addition to a ComM channel which is already referenced by the PNC (see figure [3](#page-35-2)

*Rational:* Avoid redundant configuration since the channel is implicitly already

**[SWS\_ComM\_CONSTR\_00001]** ⌈ ComM channel's that are referenced by a PNC are not allowed to be referenced by any ComMUsers, if the PNC references at least one EthIfSwitchPortGroup (see figure [3](#page-35-2) "use Case 6"). A configuration tool shall reject such a configuration as invalid (error). This constraint is only valid for a host ecu that control an Ethernet switch. In all other UseCases ComMChannels can be

*Rational:* If using PNC and SwitchPortGroups were derived (EcuInstance.ethSwitchPortGroupDerivation==TRUE), then the SwitchPortGroups are switched by the EthIf\_SwitchPortGroupRequestMode API and not by a channel

Typically, every PNCSignal is sent / received on ComMChannels which are linked to

- PNCSignal can be sent on a ComMChannel which is \_NOT\_ linked to this

- A PNCSignal can be received via a ComMChannel which is \_NOT\_ linked to

However, this is not mandatory, but it is also allowed having a configuration where:

and other nodes keep the PNC awake

ComMChannelPerPnc (see [ECUC\\_ComM\\_00880\)](#page-133-1).⌋ ()

referenced by a PNC's and ComMUsers. ⌋ ()

**7.1.6 Partial Networking Configuration Hints**

ComMUserPerChannel.⌋ ()

untouched)

Use Case 2)⌋ ()

<span id="page-36-0"></span>request.

this PNC.

PNC.

this PNC.

referenced by the PNC.

37 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

<span id="page-37-0"></span>**7.2 ComM channel state machine**

independently.⌋(SRS\_ModeMgm\_09080)

may be different, thus the controlling must be independent.

related actions are executed.⌋ ()

communication".⌋ ()

transceiver.

inactive.

**[SWS\_ComM\_00979]** ⌈ If the optional PNC functionality is enabled (see [ECUC\\_ComM\\_00883\)](#page-135-0), all PNC actions shall be performed before the channel

<span id="page-37-2"></span>**[SWS\_ComM\_00980]** ⌈ If the parameter ComMPncNmRequest equals TRUE (see [ECUC\\_ComM\\_00886\)](#page-130-0), if the "FULL Communication" is requested due to a change in the PNC state machine to COMM\_PNC\_REQUESTED (see [SWS\\_COMM\\_00993\)](#page-31-1) API Nm\_NetworkRequest() shall be called, even if the current state is already "Full

*Rationale:* It is the trigger to enable the NM to transmit the NM message immediately n-times (n=configurable) to ensure a wake up and a synchronization of the PNC

<span id="page-37-1"></span>**[SWS\_ComM\_00051]** ⌈ComM shall implement one channel state machine as shown in Figure [4](#page-38-1) with requirements as listed in Table [1](#page-39-0) for every communication channel

*Rationale for [SWS\\_ComM\\_00051:](#page-37-1)* Needed communication capability of channels

*Use Case for [SWS\\_ComM\\_00051:](#page-37-1)* On an ECU with CAN and LIN channel, only the LIN requires full communication to request e.g. sensor values while the CAN remains

38 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

ComM\_RequestComMode(<user>, COMM\_FULL\_COMMUNICATION) [Communication limitation enabled]

ComM\_BusSM\_BusSleepMode(ChX) [ComMNmVariant = LINSLAVE]

Timer ComMLightTimeout has expired [ComMNmVariant = LIGHT]

> [ComMBusType = COMM\_BUS\_TYPE\_INTERNAL]

COMM\_FULL\_COMMUNICATION

ComM\_RequestComMode(<user>, COMM\_NO\_COMMUNICATION)

COMM\_FULL\_COM\_NETWORK\_REQUESTED COMM\_FULL\_COM\_READY\_SLEEP

ComM\_DCM\_ActiveDiagnostic(ChX)

Timer ComMTMinFullComModeDuration has

ComM\_RequestComMode(<user>, COMM\_FULL\_COMMUNICATION) [Communication limitation disabled]

No user request ComM\_RequestComMode(<user>, COMM\_FULL\_COMMUNICATION) and No ComM\_DCM\_ActiveDiagnostic(ChX) [ComMNmVariant = FULL]

Communication limitation requested [No active Diagnostic on ChX]

[ComMNmVariant = PASSIVE]

No user request ComM\_RequestComMode (<user>, COMM\_FUL [ComMNmVariant =

expired No user request ComM\_RequestComMode(<user>, COMM\_FULL\_COMMUNICATION) and No ComM\_DCM\_ActiveDiagnostic(ChX) [ComMNmVariant = LIGHT | NONE]

LINSLAVE]

COMM\_NO\_COMMUNICATION

ComM\_Nm\_BusSleepMode(ChX)

ComM\_Nm\_NetworkMode(ChX)

ComM\_RequestComMode(<user>, COMM\_NO\_COMMUNICATION)

Entering state: [SWS\\_ComM\\_00898,](#page-42-1) [SWS\\_ComM\\_00313,](#page-42-2) [SWS\\_ComM\\_00073,](#page-42-3)

In sub-state COMM\_NO\_COM\_NO\_PENDING\_REQUEST: [SWS\\_ComM\\_00875,](#page-42-5) [SWS\\_ComM\\_00876,](#page-43-0) [SWS\\_ComM\\_00893,](#page-43-1) [SWS\\_ComM\\_00894,](#page-43-2) [SWS\\_ComM\\_00694,](#page-43-3) [SWS\\_ComM\\_01014,](#page-44-0)

In sub-state COMM\_NO\_COM\_REQUEST\_PENDING: [SWS\\_ComM\\_00895](#page-44-2) [,SWS\\_ComM\\_00897](#page-44-3)

[SWS\\_ComM\\_00878](#page-45-3) [SWS\\_ComM\\_00295,](#page-45-4)

Entering state: [SWS\\_ComM\\_00071](#page-45-1) In state: [SWS\\_ComM\\_00877,](#page-45-2)

[SWS\\_ComM\\_00288](#page-42-4)

[SWS\\_ComM\\_01015](#page-44-1)

ComM\_Nm\_BusSleepMode(ChX)

COMM\_NO\_COM\_REQUEST\_PENDING COMM\_NO\_COM\_NO\_PENDING\_REQUEST

ComM\_DCM\_ActiveDiagnostic(ChX)

ComM\_RequestComMode(<user>, COMM\_FULL\_COMMUNICATION) [Communication limitation disabled]

ComM\_EcuM\_PNCWakeUpIndication(PNC)or ComM\_EcuM\_WakeUpIndication(ChX) or ComM\_Nm\_RestartIndication(ChX) or ComM\_Nm\_NetworkStartIndication(ChX)

COMM\_FULL\_COMMUNICATION canceled

COMM\_SILENT\_COMMUNICATION

ComM\_RequestComMode(<user>, COMM\_NO\_COMMUNICATION)

**State Section / Requirement**

ComM\_Nm\_PrepareBusSleepMode(ChX)

Pending request for

ComM state machine for Channel X ChX - Channel ID <user> - A user configured to ChX

ComM\_RequestComMode(<user>, COMM\_FULL\_COMMUNICATION)

<span id="page-38-0"></span>Figure 4: ComM channel state machine

COMM\_NO\_COMMUNICATION [7.2.2](#page-42-0)

COMM\_SILENT\_COMMUNICATION [7.2.3](#page-45-0)

ComM\_RequestComMode(<user>, COMM\_FULL\_COMMUNICATION) [Communication limitation disabled]

ComM\_RequestComMode(<user>, COMM\_FULL\_COMMUNICATION)

[EcuM entered RUN for the channel] [CommunicationAllowed=TRUE]

ComM\_DCM\_ActiveDiagnostic(ChX)

<span id="page-38-1"></span>PNC - PNC Id

39 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

[SWS\\_ComM\\_00296](#page-45-5)

[SWS\\_ComM\\_00826](#page-46-3)

[SWS\\_ComM\\_00890](#page-48-3)

[SWS\\_ComM\\_00883](#page-49-5)

[SWS\\_ComM\\_01015](#page-44-1)

[SWS\\_ComM\\_00665](#page-47-2)

[SWS\\_ComM\\_00826](#page-46-3)

[SWS\\_ComM\\_00637](#page-46-2)

[SWS\\_ComM\\_00296](#page-45-5)

[SWS\\_ComM\\_00295](#page-45-4)

<span id="page-39-0"></span>Table 1: Link to detailed explanation of the channel state machine resp. transition

[7.2.4.1](#page-47-0)

[7.2.4.2](#page-49-0)

Entering state: [SWS\\_ComM\\_00069](#page-46-1) In state: [SWS\\_ComM\\_00637,](#page-46-2)

In sub-state: [SWS\\_ComM\\_00869,](#page-47-1)

sub-state COMM\_FULL\_COM\_READY\_SLEEP Entering sub-state: [SWS\\_ComM\\_00133](#page-49-1) In sub-state: [SWS\\_ComM\\_00610,](#page-49-2)

sub-state COMM\_FULL\_COM\_NETWORK\_REQUESTED:

[SWS\\_ComM\\_00870,](#page-48-0) [SWS\\_ComM\\_00665,](#page-47-2) [SWS\\_ComM\\_00888,](#page-48-1) [SWS\\_ComM\\_00889,](#page-48-2)

[SWS\\_ComM\\_00671,](#page-49-3) [SWS\\_ComM\\_00882,](#page-49-4)

[SWS\\_ComM\\_00893,](#page-43-1) [SWS\\_ComM\\_00894,](#page-43-2) [SWS\\_ComM\\_00694,](#page-43-3) [SWS\\_ComM\\_00875](#page-42-5) [SWS\\_ComM\\_00876,](#page-43-0) [SWS\\_ComM\\_01014,](#page-44-0)

[SWS\\_ComM\\_00882,](#page-49-4) [SWS\\_ComM\\_00883](#page-49-5)

[SWS\\_ComM\\_00610,](#page-49-2) [SWS\\_ComM\\_00671](#page-49-3)

[SWS\\_ComM\\_00877,](#page-45-2) [SWS\\_ComM\\_00878](#page-45-3)

COMM\_FULL\_COMMUNICATION [7.2.4](#page-46-0)

**Transition Requirement**

COMM\_NO\_COMMUNICATION COMM\_FULL\_COMMUNICATION

COMM\_FULL\_COM\_READY\_SLEEP

COMM\_FULL\_COM\_READY\_SLEEP COMM\_FULL\_COM\_NETWORK\_REQUESTED

COMM\_FULL\_ COMMUNICATION COMM\_SILENT\_COMMUNICATION

COMM\_FULL\_COM\_READY\_SLEEP COMM\_NO\_COMMUNICATION

COMM\_SILENT\_COMMUNICATION COMM\_FULL\_COMMUNICATION

COMM\_SILENT\_COMMUNICATION COMM\_FULL\_COM\_READY\_SLEEP

COMM\_SILENT\_COMMUNICATION COMM\_NO\_COMMUNICATION

COMM\_FULL\_COMMUNICATION COMM\_NO\_COMMUNICATION

COMM\_FULL\_COM\_NETWORK\_REQUESTED

40 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

<span id="page-40-0"></span>**[SWS\_ComM\_00879]** ⌈The ComM channel state machine shall consist of the three main states corresponding to the Communication Modes: COMM\_NO\_COMMUNICATION, COMM\_SILENT\_COMMUNICATION and

<span id="page-40-1"></span>**[SWS\_ComM\_00880]** ⌈The COMM\_FULL\_COMMUNICATION state shall have two sub-states COMM\_FULL\_COM\_NETWORK\_REQUESTED and

**[SWS\_ComM\_00881]** ⌈The COMM\_NO\_COMMUNICATION state shall have two sub-states COMM\_NO\_COM\_REQUEST\_PENDING and

*Rationale for [SWS\\_ComM\\_00879](#page-40-0) and [SWS\\_ComM\\_00880:](#page-40-1)* COMM\_FULL\_COM\_READY\_SLEEP and COMM\_SILENT\_COMMUNICATION are necessary to synchronize a communication shutdown on the bus. If only one ECU switches the communication off, the others store errors because this ECU stops

*Comment*: The main states present an abstracted status of communication capabilities per channel, which are in focus of the users' interests. The sub-states represent intermediate states, which perform activities to support a synchronized

**[SWS\_ComM\_00485]** ⌈The default state for each ComM channel state machine shall

<span id="page-40-2"></span>**[SWS\_ComM\_00896]** ⌈Each ComM channel state machine shall only evaluate its corresponding communication status flag CommunicationAllowed according to

A ComM\_CommunicationAllowed(<channel>,FALSE) [\(SWS\\_ComM\\_00871\)](#page-88-1) indication has no visible effect if the channel is not in sub-state COMM\_NO\_COM\_REQUEST\_PENDING, i.e. ComM channel state machine will not immediately change to state COMM\_NO\_COMMUNICATION if in another state as e.g.

**[SWS\_ComM\_00472]** ⌈Main state changes (see [SWS\\_ComM\\_00879\)](#page-40-0) shall be indicated to the users with the corresponding notifications (see section [8.6.1.5](#page-93-0) and

*Comment*: If more than one user is related to the corresponding channel state

**[SWS\_ComM\_00191]** ⌈The internal functionality of the ComM channel state machine(s) shall be invisible for the users. The user neither needs nor shall get any information about the internal mechanisms and rules (e.g. "highest wins" strategy) of

[8.6.1.6\)](#page-94-0). Exception: Default state after initialization, see [SWS\\_ComM\\_00313.](#page-42-2)⌋()

machine, the ComM module has to perform a Fan-out to all users.

transition with external partners and managing protocols (e.g. NM)

[SWS\\_ComM\\_00884](#page-25-2) in sub-state COMM\_NO\_COM\_REQUEST\_PENDING.⌋()

COMM\_FULL\_COMMUNICATION. ⌋()

sending application signals.

be COMM\_NO\_COMMUNICATION.⌋()

*Rationale for [SWS\\_ComM\\_00896:](#page-40-2)*

COMM\_FULL\_COMMUNICATION

the ComM channel state machine.⌋()

COMM\_FULL\_COM\_READY\_SLEEP. ⌋()

COMM\_NO\_COM\_NO\_PENDING\_REQUEST⌋()

41 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

**NM** (COMM\_NM\_VARIANT=FULL)

requested

released

released

An overview of the requested communication capabilities in the Corresponding Mode

**Message Reception**

*Note for section 7.1.1 - 7.1.3:* Each ComM channel state machine is responsible to handle one channel/network with a connected Bus State Manager ("corresponding" =

*Note for section 7.1.1 - 7.1.3:* The ComM module contains one or several ComM channel state machine(s). ComM channel state machine communicates directly with its connected Bus State Manager, other interfaces are handled by the ComM

A ComM channel could reference other ComM channels. The reference is configurable by setting ComMManageReference (see [ECUC\\_ComM\\_00893\)](#page-126-0). The source ComM channel of a ComMManageReference is called "managing channel" and the target ComM channel is called "managed channel". A managing channel could reference 0..n managed channel. A managed channel could only be referenced

This is used to support use cases, were a managing channel handle the interaction

ComMNmVariant of a managing channel is set to FULL (see

ComMNmVariant of a managed channel is set to LIGHT, since the managing

COMM\_GATEWAY\_TYPE\_ACTIVE nor COMM\_GATEWAY\_TYPE\_PASSIVE

*Note:* The following limitation have to be considered for a managing channel:

*Note:* The following limitations have to be considered for a managed channel:

ComMPncGatewayType of a managed channel is neither set to

channel is responsible for the interaction with the NmChannel (see

<span id="page-41-1"></span>Table 2: Granted communication capabilities in the corresponding modes

**Transmission**

COMM\_FULL\_COMMUNICATION On On Bus communication

COMM\_SILENT\_COMMUNICATION Off On Bus communication

COMM\_NO\_COMMUNICATION Off Off Bus communication

the channel/network the ComM channel state machine is responsible for).

**7.2.1 ComM managed and managing channels**

with the NM module and the managed channel has no NM.

is shown in Table [2.](#page-41-1)

**Communication Mode Message** 

<span id="page-41-0"></span>module.

by 0..1 managing channel.

[ECUC\\_ComM\\_00568\)](#page-129-1)

[ECUC\\_ComM\\_00568\)](#page-129-1)

(see [ECUC\\_ComM\\_00842\)](#page-125-0)

42 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

AUTOSAR CP R19-11

**Wake-up/Restart capability**

 User/diagnostic request Network indication

 User/diagnostic request Passive wake-up

N/A

<span id="page-42-0"></span>**7.2.2 Behavior in state COMM\_NO\_COMMUNICATION**

COMM\_NO\_COM\_NO\_PENDING\_REQUEST.⌋()

module, Nm\_NetworkRelease()*.*⌋()

without participation in bus communication.

<span id="page-42-5"></span>**7.2.2.1 COMM\_NO\_COM\_NO\_PENDING\_REQUEST sub-state**

communicate via other channels.

RTE or BswM.⌋()

yet released it.

Manager module.

networks.

<span id="page-42-1"></span>**[SWS\_ComM\_00898]** ⌈On entering state COMM\_NO\_COMMUNICATION the ComM channel state machine shall go to sub-state

<span id="page-42-2"></span>**[SWS\_ComM\_00313]** ⌈On entering state COMM\_NO\_COMMUNICATION by default after initialization, ComM module shall not indicate the mode change to users via

*Rationale for [SWS\\_ComM\\_00313](#page-42-2)*: The RTE is not yet initialized at this point in time.

<span id="page-42-3"></span>**[SWS\_ComM\_00073]** ⌈On entering state COMM\_NO\_COMMUNICATION the ComM channel state machine shall switch off the transmission and reception capability. This shall be performed by the ComM channel state machine requesting the corresponding Communication Mode from the Bus State Manager module (XXSM\_RequestComMode(network:=<channel state machine's network>, mode:= COMM\_NO\_COMMUNICATION, see [SWS\\_ComM\\_00829\)](#page-95-4))*.*⌋()

*Rationale for [SWS\\_ComM\\_00073:](#page-42-3)* The COMM\_NO\_COMMUNICATION mode forbids sending and receiving of bus communication PDUs for the corresponding channels.

<span id="page-42-4"></span>**[SWS\_ComM\_00288]** ⌈On entering state COMM\_NO\_COMMUNICATION and configuration parameter ComMNmVariant=FULL (see [ECUC\\_ComM\\_00568\)](#page-129-1) the ComM module shall request release of the network from the Network Management

*Note:* Nm\_NetworkRelease is needed if ComM has requested the Nm (Nm\_NetworkRequest or Nm\_PassiveStartup) for that channel before and has not

*Rationale for [SWS\\_ComM\\_00073](#page-42-3)*, *[SWS\\_COMM\\_00288](#page-42-4)* , *[SWS\\_ComM\\_00875](#page-42-5)* and

*Comment*: In state COMM\_NO\_COMMUNICATION ComM channel state machine may not request bus communication for the configured channel from the Bus State

*Use Case for above Comment*: The ECU is performing control functions locally

*Comment*: The communication mode is local for one channel, thus the ECU may still

*[SWS\\_ComM\\_00876](#page-43-0)*: FlexRay shutdown cannot be interrupted to avoid partial

43 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

**[SWS\_ComM\_00875]** ⌈In sub-state COMM\_NO\_COM\_NO\_PENDING\_REQUEST and user requests COMM\_FULL\_COMMUNICATION and communication limitation is disabled (see Section [7.3.1\)](#page-50-1), the ComM channel state machine shall immediately switch to sub-state COMM\_NO\_COM\_REQUEST\_PENDING. If the requested ComM channel is a managed channel that is not referenced by a ComMPnc, then also the ComM channel state machine of the referencing managing channel shall be

<span id="page-43-0"></span>**[SWS\_ComM\_00876]** ⌈In sub-state COMM\_NO\_COM\_NO\_PENDING\_REQUEST ,configuration parameter ComMNmVariant=FULL|LIGHT|NONE (see [ECUC\\_ComM\\_00568\)](#page-129-1) and DCM indicate ComM\_DCM\_ActiveDiagnostic (see [SWS\\_ComM\\_00873\)](#page-86-1), the ComM channel state machine shall immediately switch to

*Rationale for [SWS\\_ComM\\_00876:](#page-43-0)* A potential communication limitation (see Section

*Note for [SWS\\_ComM\\_00876:](#page-43-0)* For diagnostic activation it is assumed that diagnostic tester keeps the bus awake, therefore no special handling needed for managed

<span id="page-43-1"></span>**[SWS\_ComM\_00893]** ⌈If ComM\_EcuM\_WakeUpIndication is called in sub-state COMM\_NO\_COM\_NO\_PENDING\_REQUEST and configuration parameter ComMSynchronousWakeUp=FALSE (see [ECUC\\_ComM\\_00695\)](#page-118-0), the ComM module shall switch the requested ComM channel state machine (resp. channels) to substate COMM\_NO\_COM\_REQUEST\_PENDING. If the indicated ComM channel is a managed channel, then the ComM channel state machine of the referencing managing channel (see [ECUC\\_ComM\\_00893\)](#page-126-0) shall also be switched to sub-state

<span id="page-43-2"></span>**[SWS\_ComM\_00894]** ⌈In sub-state COMM\_NO\_COM\_NO\_PENDING\_REQUEST and the NM module indicates a restart, ComM\_Nm\_RestartIndication() [SWS\\_ComM\\_00792,](#page-85-0) the ComM channel state machine shall immediately switch to

*Rationale for [SWS\\_ComM\\_00893](#page-43-1) and [SWS\\_ComM\\_00894:](#page-43-2)* It must be guaranteed

*Comment*: The ComM channel state machine switches immediately to sub-state COMM\_FULL\_COM\_NETWORK\_REQUESTED after entering the COMM\_FULL\_COMMUNICATION state. If no user requests COMM\_FULL\_COMMUNICATION mode, the AUTOSAR NM resp. the ComM module timer for ComMTMinFullComModeDuration([ECUC\\_ComM\\_00557\)](#page-118-1) prevent toggling between COMM\_NO\_COMMUNICATION and COMM\_FULL\_COMMUNICATION to overcome the init-/start-up time of the system, before possible user requests occur.

sub-state COMM\_NO\_COM\_REQUEST\_PENDING. ⌋(SRS\_ModeMgm\_09087)

that communication starts as soon as possible after a bus wake up.

[7.3.1\)](#page-50-1) shall temporarily be inactive during an active diagnostic session (see

COMM\_NO\_COM\_REQUEST\_PENDING.⌋(SRS\_ModeMgm\_09087)

requested with COMM\_FULL\_COMMUNICATION.⌋()

sub-state COMM\_NO\_COM\_REQUEST\_PENDING.⌋()

[SWS\\_ComM\\_00182\)](#page-51-0)

channels.

44 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

<span id="page-43-3"></span>**[SWS\_ComM\_00694]** ⌈If ComM\_EcuM\_WakeUpIndication is called in sub-state COMM\_NO\_COM\_NO\_PENDING\_REQUEST and configuration parameter

ComMSynchronousWakeUp=TRUE [\(ECUC\\_ComM\\_00695\)](#page-118-0), the ComM module shall switch all ComM channel state machines (resp. channels) to sub-state

<span id="page-44-0"></span>**[SWS\_ComM\_01014]** ⌈If ComM\_EcuM\_PNCWakeUpIndication(<PNC>) (see SWS\_ComM\_91001) is called in sub-state COMM\_NO\_COM\_NO\_PENDING\_REQUEST and configuration parameters ComMSynchronousWakeUp=FALSE [\(ECUC\\_ComM\\_00695\)](#page-118-0) and ComMPncSupport=TRUE [\(ECUC\\_ComM\\_00839\)](#page-117-0), the ComM module shall switch these ComM channel state machines (resp. channels) which are referenced by the PNC to sub-state

*Note for [SWS\\_ComM\\_01014:](#page-44-0)* This includes ComM channel state machines of managing channels, which are referenced by the indicated managed channels, as

<span id="page-44-1"></span>**[SWS\_ComM\_01015]** ⌈If ComM\_EcuM\_PNCWakeUpIndication(<PNC>) (see SWS\_ComM\_91001) is called in sub-state COMM\_NO\_COM\_NO\_PENDING\_REQUEST and configuration parameters ComMSynchronousWakeUp=TRUE [\(ECUC\\_ComM\\_00695\)](#page-118-0) and ComMPncSupport=TRUE (see [ECUC\\_ComM\\_00839\)](#page-117-0), the ComM module shall switch all ComM channel state machines (resp. channels) to

**[SWS\_ComM\_00895]** ⌈In sub-state COMM\_NO\_COM\_REQUEST\_PENDING the ComM channel state machine shall evaluate its corresponding CommunicationAllowed flag, stored and set according to [SWS\\_ComM\\_00884](#page-25-2) and [SWS\\_ComM\\_00885.](#page-25-3) If evaluated to CommunicationAllowed=TRUE, the ComM channel state machine

<span id="page-44-3"></span>**[SWS\_ComM\_00897]** ⌈ In sub-state COMM\_NO\_COM\_REQUEST\_PENDING and no longer any valid pending request for COMM\_FULL\_COMMUNICATION, the ComM channel state machine shall switch back to default sub-state COMM\_NO\_COM\_NO\_PENDING\_REQUEST. A managing channel shall additionally only switch back to default sub-state COMM\_NO\_COM\_NO\_PENDING\_REQUEST, if also all its referenced managed channels (see [ECUC\\_ComM\\_00893\)](#page-126-0) that are not referenced by a ComMPnc have no longer any valid pending request for

COMM\_NO\_COM\_REQUEST\_PENDING. ⌋ (SRS\_ModeMgm\_09248)

COMM\_NO\_COM\_REQUEST\_PENDING.⌋(SRS\_ModeMgm\_09248)

ComMPncS reference always both types (see [31] constr\_3484)

<span id="page-44-2"></span>**7.2.2.2 COMM\_NO\_COM\_REQUEST\_PENDING sub-state**

COMM\_FULL\_COMMUNICATION.⌋ ()

sub-state COMM\_NO\_COM\_REQUEST\_PENDING.⌋( SRS\_ModeMgm\_09248)

shall immediately switch to state COMM\_FULL\_COMMUNICATION.⌋ ()

45 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

*Rationale for [SWS\\_ComM\\_00897:](#page-44-3)* This enable the possibility to switch back to default sub-state if communication for some reason was never allowed. E.g. transition to COMM\_NO\_COM\_REQUEST\_PENDING triggered by user request for

[SWS\\_ComM\\_00871\)](#page-88-1) or DCM indicated ComM\_DCM\_ActiveDiagnostic(<channel>) (see [SWS\\_ComM\\_00873\)](#page-86-1), but now canceled with

ComM\_RequestComMode(<user>,COMM\_FULL\_COMMUNICATION)(see

ComM\_RequestComMode(<user>,COMM\_NO\_COMMUNICATION) (see [SWS\\_ComM\\_00871\)](#page-88-1) or DCM ComM\_DCM\_InactiveDiagnostic(<channel>)

<span id="page-45-1"></span>**[SWS\_ComM\_00071]** ⌈On entering state COMM\_SILENT\_COMMUNICATION the ComM channel state machine shall switch off the transmission capability (and keep reception capability on). This shall be performed by the ComM channel state machine requesting the corresponding Communication Mode from the Bus State Manager module (XXSM\_RequestComMode(network:=<channel state machine's network>, mode:= COMM\_SILENT\_COMMUNICATION)

*Rationale for [SWS\\_ComM\\_00071:](#page-45-1)* The COMM\_SILENT\_COMMUNICATION mode permits receiving of bus communication PDUs and forbids sending of bus

*Comment:* It may happen that nothing is received (e.g. during bus off) despite

*Use Case*: Shut down coordination with means of the NM module (prepare bus sleep

<span id="page-45-2"></span>**[SWS\_ComM\_00877]** ⌈In state COMM\_SILENT\_COMMUNICATION and user requests COMM\_FULL\_COMMUNICATION and communication limitation is disabled (see Section [7.3.1\)](#page-50-1), the ComM channel state machine shall switch to state

<span id="page-45-3"></span>**[SWS\_ComM\_00878]** ⌈In state COMM\_SILENT\_COMMUNICATION ,configuration parameter ComMNmVariant=FULL|LIGHT|NONE [\(ECUC\\_ComM\\_00568\)](#page-129-1) and DCM indicate ComM\_DCM\_ActiveDiagnostic([SWS\\_ComM\\_00873\)](#page-86-1), the ComM

*Rationale for [SWS\\_ComM\\_00878:](#page-45-3)* A potential communication limitation (see Section

<span id="page-45-4"></span>**[SWS\_ComM\_00295]** ⌈In state COMM\_SILENT\_COMMUNICATION and the Network Manager module indicates ComM\_Nm\_BusSleepMode()([SWS\\_ComM\\_00392\)](#page-85-1), the ComM channel state machine shall switch to state COMM\_NO\_COMMUNICATION.⌋()

<span id="page-45-5"></span>**[SWS\_ComM\_00296]** ⌈In state COMM\_SILENT\_COMMUNICATION and the Network Manager module indicates ComM\_Nm\_NetworkMode() [\(SWS\\_ComM\\_00390\)](#page-84-0), the ComM channel state machine shall switch to state COMM\_FULL\_COMMUNICATION

channel state machine shall switch to state COMM\_FULL\_COMMUNICATION.⌋()

[7.3.1\)](#page-50-1) shall temporarily be inactive during an active diagnostic session, see

and sub-state COMM\_FULL\_COM\_READY\_SLEEP.⌋()

<span id="page-45-0"></span>**7.2.3 Behaviour in state COMM\_SILENT\_COMMUNICATION**

(see [SWS\\_ComM\\_00874\)](#page-86-2).

[SWS\\_ComM\\_00829\)](#page-95-4).⌋()

communication PDUs.

[SWS\\_ComM\\_00182](#page-51-0)

state).

receiving capability is switched on.

COMM\_FULL\_COMMUNICATION.⌋()

46 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

<span id="page-46-0"></span>**7.2.4 Behaviour in state COMM\_FULL\_COMMUNICATION**

the transition.⌋ ()

see [SWS\\_ComM\\_00296.](#page-45-5)

already agreed to shutdown).

COMM\_SILENT\_COMMUNICATION.⌋()

assume that the transition is always valid.

<span id="page-46-4"></span>**[SWS\_ComM\_00899]** ⌈ On entering state COMM\_FULL\_COMMUNICATION the ComM channel state machine shall go to sub-state COMM\_FULL\_COM\_NETWORK\_REQUESTED, if not a specific sub-state is specified in

*Rationale for [SWS\\_ComM\\_00899:](#page-46-4)* When switching from COMM\_SILENT\_COMMUNICATION, the ComM channel state machine can switch directly to sub-state COMM\_FULL\_COM\_READY\_SLEEP, if specified in the transition,

<span id="page-46-1"></span>**[SWS\_ComM\_00069]** ⌈On entering state COMM\_FULL\_COMMUNICATION the ComM channel state machine shall switch on the transmission and reception capability. This shall be performed by the ComM channel state machine requesting the corresponding Communication Mode from the Bus State Manager module (XXSM\_RequestComMode(network:=<channel state machine's

network>, mode:= COMM\_FULL\_COMMUNICATION) [SWS\\_ComM\\_00829\)](#page-95-4).⌋()

*Rationale for [SWS\\_ComM\\_00069:](#page-46-1)* The COMM\_FULL\_COMMUNICATION mode permits sending and receiving of bus communication PDUs for the corresponding channels.

<span id="page-46-2"></span>**[SWS\_ComM\_00637]** ⌈In state COMM\_FULL\_COMMUNICATION and the Network Manager module indicates ComM\_Nm\_BusSleepMode() [\(SWS\\_ComM\\_00392\)](#page-85-1), the ComM channel state machine shall switch to state COMM\_NO\_COMMUNICATION.⌋()

*Rationale for [SWS\\_ComM\\_00637:](#page-46-2)* A user may request to keep the bus awake "too late" (NM is not able to send a vote to keep the bus awake because the cluster

**[SWS\_ComM\_01018]**⌈ In state COMM\_FULL\_COMMUNICATION and configuration parameter ComMNmVariant=LINSLAVE and the Bus State Manager module indicates ComM\_BusSm\_BusSleepMode() (see SWS\_ComM\_91000), the ComM

<span id="page-46-3"></span>**[SWS\_ComM\_00826]**⌈ In COMM\_FULL\_COMMUNICATION and configuration parameter ComMNmVariant=FULL|PASSIVE [\(ECUC\\_ComM\\_00568\)](#page-129-1) and the Network Manager module indicates ComM\_Nm\_PrepareBusSleepMode() [\(SWS\\_ComM\\_00391\)](#page-84-1), the ComM state machine shall switch to state

*Rationale for [SWS\\_ComM\\_00826](#page-46-3)*: ComM\_Nm\_PrepareBusSleepMode() cannot be received before an active request is released via Nm\_NetworkRelease(), and a PASSIVE channel cannot be woken up by an active wake-up, therefore it is safe to

channel state machine shall switch to state COMM\_NO\_COMMUNICATION.⌋()

47 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

<span id="page-47-0"></span>**7.2.4.1 COMM\_FULL\_COM\_NETWORK\_REQUESTED sub-state**

**[SWS\_ComM\_00886]** ⌈On entering sub-state COMM\_FULL\_COM\_NETWORK\_REQUESTED and configuration parameter ComMNmVariant=LIGHT|NONE [\(ECUC\\_ComM\\_00568\)](#page-129-1), the timer for

<span id="page-47-2"></span>**[SWS\_ComM\_00665]** ⌈On entering sub-state COMM\_FULL\_COM\_NETWORK\_REQUESTED from COMM\_NO\_COM\_REQUEST\_PENDING and EcuM module has indicated a wake-up by ComM\_EcuM\_WakeUpIndication(<channel>) (see [SWS\\_ComM\\_00275\)](#page-87-1) or by ComM\_EcuM\_PNCWakeUpIndication(<PNC>) (see SWS\_ComM\_91001), the ComM module shall request Nm\_PassiveStartup(<channel>) from the Network Management. If the indicated ComM channel is a managed channel, the ComM module shall request Nm\_PassiveStartup(<referencing managing

**[SWS\_ComM\_01016]**⌈ If the indicated ComM channel is a managed channel, the ComM module shall request Nm\_PassiveStartup(<referencing managing

**[SWS\_ComM\_00902]** ⌈On entering sub-state COMM\_FULL\_COM\_NETWORK\_REQUESTED and Nm module has indicated a restart, ComM\_Nm\_RestartIndication(<channel>) [\(SWS\\_ComM\\_00792\)](#page-85-0), the ComM module shall request Nm\_PassiveStartup(<channel>) from the Network

<span id="page-47-3"></span>**[SWS\_ComM\_00903]** ⌈On entering sub-state COMM\_FULL\_COM\_NETWORK\_REQUESTED and Nm module has indicated a Network start, ComM\_Nm\_NetworkStartIndication(<channel>) [\(SWS\\_ComM\\_00383\)](#page-83-2), the ComM module shall request Nm\_PassiveStartup(<channel>) from the

This is not a "normal" transition to COMM\_FULL\_COMMUNICATION, ComM handle ComM\_Nm\_NetworkStartIndication() as "race condition" error (see section

<span id="page-47-1"></span>**[SWS\_ComM\_00869]** ⌈On entering sub-state COMM\_FULL\_COM\_NETWORK\_REQUESTED from another state or substate, if configuration parameter ComMNmVariant=FULL [\(ECUC\\_ComM\\_00568\)](#page-129-1) and if a user has requested

([SWS\\_ComM\\_00110\)](#page-74-2) the ComM module shall request Nm\_NetworkRequest(<channel>) from the Network Management for the

ComM\_RequestComMode(<user>,COMM\_FULL\_COMMUNICATION)

corresponding NM channel.⌋(SRS\_ModeMgm\_00049)

ComMTMinFullComModeDuration ([ECUC\\_ComM\\_00557\)](#page-118-1) shall be started.⌋()

channel>) (see [ECUC\\_ComM\\_00893\)](#page-126-0) from the Network Management.⌋()

channel>) (see [ECUC\\_ComM\\_00893\)](#page-126-0) from the Network Management.⌋()

Management⌋()

[7.6.1\)](#page-55-1)

Network Management⌋()

*Comment for [SWS\\_ComM\\_00903:](#page-47-3)*

48 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

*Note:* Additionally Nm\_NetworkRequest may be invoked due to [SWS\\_ComM\\_00980.](#page-37-2)

<span id="page-48-0"></span>**[SWS\_ComM\_00870]** ⌈On entering sub-state COMM\_FULL\_COM\_NETWORK\_REQUESTED, if configuration parameter ComMNmVariant=FULL [\(ECUC\\_ComM\\_00568\)](#page-129-1) and the DCM has indicated ComM\_DCM\_ActiveDiagnostic(<channel>) [\(SWS\\_ComM\\_00873\)](#page-86-1), the ComM module shall request Nm\_NetworkRequest(<channel>) from the Network

<span id="page-48-2"></span>**[SWS\_ComM\_00889]** ⌈In sub-state COMM\_FULL\_COM\_NETWORK\_REQUESTED and configuration parameter ComMNmVariant=LIGHT|NONE [\(ECUC\\_ComM\\_00568\)](#page-129-1) and timer for ComMTMinFullComModeDuration([ECUC\\_ComM\\_00557\)](#page-118-1) has expired and no user request ComM\_RequestComMode(<user>,COMM\_FULL\_COMMUNICATION) and the DCM does not indicate ComM\_DCM\_ActiveDiagnostic(<channel>)[\(SWS\\_ComM\\_00873\)](#page-86-1), the ComM channel state machine shall switch to sub-state COMM\_FULL\_COM\_READY\_SLEEP.⌋()

As long as timer for ComMTMinFullComModeDuration has not expired the sub-

<span id="page-48-1"></span>**[SWS\_ComM\_00888]** ⌈In sub-state COMM\_FULL\_COM\_NETWORK\_REQUESTED and configuration parameter ComMNmVariant=FULL (see [ECUC\\_ComM\\_00568\)](#page-129-1) and no user request ComM\_RequestComMode(<user>,COMM\_FULL\_COMMUNICATION) and the DCM does not indicate ComM\_DCM\_ActiveDiagnostic(<channel>)(see [SWS\\_ComM\\_00873\)](#page-86-1), the ComM channel state machine shall switch to sub-state COMM\_FULL\_COM\_READY\_SLEEP. If the channel is a managing channel the state machine shall switch to sub-state COMM\_FULL\_COM\_READY\_SLEEP only if additional all managed channels that are not referenced by a ComMPnc have no user request

No timer needed if AUTOSAR NM is used. This avoids redundant functionality

**[SWS\_ComM\_01017]** ⌈ In sub-state COMM\_FULL\_COM\_NETWORK\_REQUESTED and configuration parameter ComMNmVariant=LINSLAVE [\(ECUC\\_ComM\\_00568\)](#page-129-1) and no user request ComM\_RequestComMode(<user>,COMM\_FULL\_COMMUNICATION), the ComM channel state machine shall switch to sub-state COMM\_FULL\_COM\_READY\_SLEEP.⌋()

**[SWS\_ComM\_00915]** ⌈ In sub-state COMM\_FULL\_COM\_NETWORK\_REQUESTED and configuration parameter ComMNmVariant=PASSIVE [\(ECUC\\_ComM\\_00568\)](#page-129-1), the ComM channel state machine shall switch to sub-state

ComM\_RequestComMode(<user>,COMM\_FULL\_COMMUNICATION).⌋()

Management for the corresponding NM channel.⌋(SRS\_ModeMgm\_00049)

*Rationale for [SWS\\_ComM\\_00889:](#page-48-2)*

*Rationale for [SWS\\_ComM\\_00888:](#page-48-1)*

COMM\_FULL\_COM\_READY\_SLEEP.⌋()

because AUTOSAR NM also ensures this functionality

state shall be kept, to prevent toggling.

49 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

<span id="page-48-3"></span>**[SWS\_ComM\_00890]** ⌈In sub-state COMM\_FULL\_COM\_NETWORK\_REQUESTED and the DCM does not indicate ComM\_DCM\_ActiveDiagnostic(<channel>)(see

[SWS\\_ComM\\_00873\)](#page-86-1) and communication limitation is requested (see section [7.3.1\)](#page-50-1), ComM channel state machine shall immediately switch to sub-state COMM\_FULL\_COM\_READY\_SLEEP and cancel the timer for

**[SWS\_ComM\_00133]** ⌈On entering sub-state COMM\_FULL\_COM\_READY\_SLEEP and configuration parameter ComMNmVariant=FULL (see [ECUC\\_ComM\\_00568\)](#page-129-1), the ComM module shall request Nm\_NetworkRelease() from the Network

**[SWS\_ComM\_00891]** ⌈On entering sub-state COMM\_FULL\_COM\_READY\_SLEEP and configuration parameter ComMNmVariant=LIGHT (see [ECUC\\_ComM\\_00568\)](#page-129-1), the

<span id="page-49-2"></span>**[SWS\_ComM\_00610]** ⌈In sub-state COMM\_FULL\_COM\_READY\_SLEEP and configuration parameter ComMNmVariant=LIGHT (see [ECUC\\_ComM\\_00568\)](#page-129-1) and the timer for ComMNmLightTimeout (see [ECUC\\_ComM\\_00606\)](#page-129-2) has expired, the ComM channel state machine shall switch to state COMM\_NO\_COMMUNICATION.⌋()

<span id="page-49-3"></span>**[SWS\_ComM\_00671]** ⌈In sub-state COMM\_FULL\_COM\_READY\_SLEEP and configuration parameter ComMBusType=COMM\_BUS\_TYPE\_INTERNAL [\(ECUC\\_ComM\\_00567\)](#page-123-1), the ComM channel state machine shall immediately switch

<span id="page-49-4"></span>[SWS\_ComM\_00882] ⌈In sub-state COMM\_FULL\_COM\_READY\_SLEEP and a user request COMM\_FULL\_COMMUNICATION and communication limitation is disabled (see Section [7.3.1\)](#page-50-1), the ComM channel state machine shall immediately switch to sub-state COMM\_FULL\_COM\_NETWORK\_REQUESTED. If the affected ComM channel is a managed channel, then also the ComM channel state machine of the referencing managing channel (see [ECUC\\_ComM\\_00893\)](#page-126-0) shall immediately switch to sub-state

<span id="page-49-5"></span>**[SWS\_ComM\_00883]** ⌈In sub-state COMM\_FULL\_COM\_READY\_SLEEP, configuration parameter ComMNmVariant=FULL|LIGHT|NONE [\(ECUC\\_ComM\\_00568\)](#page-129-1) and DCM indicate ComM\_DCM\_ActiveDiagnostic([SWS\\_ComM\\_00873\)](#page-86-1), the ComM channel state machine shall switch to sub-state

*Rationale for [SWS\\_ComM\\_00883:](#page-49-5)* A potential communication limitation (see Section [7.3.1\)](#page-50-1) shall temporarily be inactive during an active diagnostic session, see

**[SWS\_ComM\_00892]** ⌈In sub-state COMM\_FULL\_COM\_READY\_SLEEP and configuration parameter ComMNmVariant=LIGHT [\(ECUC\\_ComM\\_00568\)](#page-129-1) and a switch to sub-state COMM\_FULL\_COM\_NETWORK\_REQUESTED, due to request for

timer for ComMNmLightTimeout (see [ECUC\\_ComM\\_00606\)](#page-129-2) shall be started.⌋()

ComMTMinFullComModeDuration.⌋()

to state COMM\_NO\_COMMUNICATION.⌋()

COMM\_FULL\_COM\_NETWORK\_REQUESTED.⌋()

COMM\_FULL\_COM\_NETWORK\_REQUESTED.⌋()

[SWS\\_ComM\\_00182](#page-51-0)

<span id="page-49-1"></span><span id="page-49-0"></span>**7.2.4.2 COMM\_FULL\_COM\_READY\_SLEEP sub-state**

Management for the corresponding NM channels.⌋()

50 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

COMM\_FULL\_COMMUNICATION according to requirements in [SWS\\_ComM\\_00882](#page-49-4) or [SWS\\_ComM\\_00883,](#page-49-5) the timer for ComMNmLightTimeout [\(ECUC\\_ComM\\_00606\)](#page-129-2)

<span id="page-50-2"></span>**[SWS\_ComM\_00470]** ⌈The extended functionality described in this chapter shall be

*Rationale for [SWS\\_ComM\\_00470:](#page-50-2)* During runtime a change in the inhibition /

*Comment*: Configurable with parameter ComMEcuGroupClassification (see

1. The purpose of mode inhibition is to limit the communication capabilities. For

2. The following parameters are relevant to communication inhibition and have

a. ComMNoCom: "request bit" of mode inhibition (limit to NoCom), can be controlled by ComM\_LimitChannelToNoComMode() and ComM\_LimitECUToNoComMode(), only if ComMEcuGroupClassification enable this functionality (see [ECUC\\_ComM\\_00563,](#page-115-1) [SWS\\_ComM\\_00163,](#page-78-3) [SWS\\_ComM\\_00124\)](#page-79-1). b. ComMNoWakeup: "request bit" of mode inhibition (wakeup inhibition), can be controlled by ComM\_PreventWakeUp(), only if ComMEcuGroupClassification enable this functionality (see

c. ComMEcuGroupClassification: "mask bits" of mode inhibition behavior, can be controlled by ComM\_SetECUGroupClassification(), regardless

individually configurable during runtime per feature (e.g. enable wake up

limitation strategy is required in order to cope with changing conditions.

inhibition but disable limitation to no communication).⌋()

*Use Case:* Change the wakeup inhibition via diagnostics.

details see Section [7.3.1.1](#page-51-1) and Section [7.3.1.2.](#page-52-0)

[ECUC\\_ComM\\_00563,](#page-115-1) SWS\_ComM\_00156).

of ComMNoCom and ComMNoWakeup values

relationship to APIs described below:

release the corresponding mode inhibitions.⌋()

be used by the ComM module itself.⌋()

<span id="page-50-0"></span>shall be canceled.⌋()

<span id="page-50-1"></span>[ECUC\\_ComM\\_00563\)](#page-115-1).

*Note:*

**7.3.1 Communication inhibition**

**7.3 Extended functionality**

51 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

**[SWS\_ComM\_00301]** ⌈The ComM module shall offer interfaces to request and

*Comment*: The ComM module doesn't care about who requests the mode inhibition

**[SWS\_ComM\_00488]** ⌈It shall be possible to enable and disable the mode inhibition for each channel (channel state machine) independently. This functionality shall not

but it is not a "normal" SW-C. It is a privileged SW-C or an OEM specific BSW.

<span id="page-51-3"></span>**[SWS\_ComM\_00839]** ⌈The ComM module shall store the status of the user

*Comment*: SWS\_ComM\_00839 describes the desired behaviour during an active

<span id="page-51-2"></span>**[SWS\_ComM\_00840]** ⌈The ComM module shall store the updated status of the user

*Rationale for [SWS\\_ComM\\_00840:](#page-51-2)* User requests shall be granted if the inhibition

*Comment*: Amount of active user requests from different users. [SWS\\_ComM\\_00840](#page-51-2)

<span id="page-51-0"></span>**[SWS\_ComM\_00182]** ⌈The communication inhibition shall get temporarily inactive

*Rationale for [SWS\\_ComM\\_00182:](#page-51-0)* ECUs must not fall asleep during an active

*Comment*: The DCM indicates the start of an active diagnostic session with ComM\_DCM\_ActiveDiagnostic(<channel>)[\(SWS\\_ComM\\_00873\)](#page-86-1) and the end of a diagnostic session with

*Information:* Bus wake up inhibition in context of the ComM module means that the ComM module should take precautions against awaking other ECUs by starting the

*Rationale:* Awaking other ECUs by communication should be avoided because it is assumed that the ECU wakes up the bus because of an error (e.g. broken sensor).

*Use Case:* An error was detected on signal path of an active wake up line and this non reliable wake-up-source should not be able to awake the whole system anymore. An SW-C that controls error-reactions could set the wake up inhibition-status of related communication channels that usually get communication-requests from SW-Cs as the consequence of this event. This corrupts the forwarding of communication system-wide, based on unreliable wake up events. Or in case of application-specific system control, there is an SW-C that should switch off forwarding system wide

ComM\_DCM\_InactiveDiagnostic(<channel>)[\(SWS\\_ComM\\_00874\)](#page-86-2).

requests if a user releases a request during an active mode inhibition.⌋()

describes the desired behaviour during an active mode limitation.

during an active diagnostic session.⌋()

<span id="page-51-1"></span>**7.3.1.1 Bus wake up inhibition**

requests.⌋(SRS\_ModeMgm\_09089)

requests. ⌋()

mode limitation.

gets disabled.

diagnostic session.

communication.

52 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

**[SWS\_ComM\_00302]** ⌈Bus wake up Inhibition shall be performed by ignoring user

wakeup's by communication under conditions like e.g. transport mode.

*Comment*: Ignoring user requests means accepting the requests but not executing them due to mode inhibition. The "highest win" strategy would apply immediately as soon as mode inhibition is switched off (see [SWS\\_ComM\\_00839](#page-51-3) and

<span id="page-52-1"></span>**[SWS\_ComM\_00218]** ⌈A communication request (COMM\_FULL\_COMMUNICATION) by a user shall be inhibited if the ComM Inhibition status is equal to ComMNoWakeup=TRUE [\(ECUC\\_ComM\\_00569\)](#page-125-1) for the corresponding channel and the current state of the channel is COMM\_NO\_COMMUNICATION or

*Rationale for [SWS\\_ComM\\_00218:](#page-52-1)* The inhibition should not get active, if the

<span id="page-52-2"></span>**[SWS\_ComM\_00219]** ⌈The inhibition shall not get active if the current

*Rationale for [SWS\\_ComM\\_00219:](#page-52-2)* The bus is already awake if the current

<span id="page-52-3"></span>**[SWS\_ComM\_00066]** ⌈The ComM module shall never inhibit the "passive wake-up"

*Rationale for [SWS\\_ComM\\_00066:](#page-52-3)* It must be always possible to react on bus wake

*Comment*: Reception is switched off in COMM\_NO\_COMMUNICATION mode but the

*Rationale for [SWS\\_ComM\\_00157:](#page-52-4)* Information must be available during start-up, before the communication is active ("Full Communication" mode entered). Changing or query is only possible after start-up with active communication (usually the

**[SWS\_ComM\_00625]** ⌈The status of the user requests shall also be updated if a

**[SWS\_ComM\_00303]** ⌈The ComM module shall perform the limit to COMM\_NO\_COMMUNICATION mode by switching to COMM\_FULL\_COM\_READY\_SLEEP state to initiate a shutdown despite user requests for COMM\_FULL\_COMMUNICATION mode and ignoring new COMM\_FULL\_COMMUNICATION mode

<span id="page-52-4"></span>**[SWS\_ComM\_00157]** ⌈ComMNoWakeup status must be stored non volatile.⌋()

"master", who decides if the inhibition is active or not, is not on the same ECU).

inhibition-status is set but the communication channel is already active.

communication state is COMM\_FULL\_COMMUNICATION .⌋()

communication state is COMM\_FULL\_COMMUNICATION.

<span id="page-52-5"></span><span id="page-52-0"></span>**7.3.1.2 Limit to COMM\_NO\_COMMUNICATION mode**

[SWS\\_ComM\\_00840\)](#page-51-2).

capability.⌋()

COMM\_SILENT\_COMMUNICATION ⌋()

ups indicated by the EcuM module.

wake up capability is switched on.

user releases a request.⌋()

requests.⌋(SRS\_ModeMgm\_09071)

53 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

*Rationale for* [SWS\\_ComM\\_00303:](#page-52-5) Forcing into COMM\_NO\_COMMUNICATION mode is

**[SWS\_ComM\_00355]**⌈ ComM shall force an ECU reset by invoking BswM\_ComM\_InitiateReset() after entering "No Communication" mode if configured

*Rationale:* It is assumed that a faulty user will not release his "Full Communication" request without a re-initialization. Keeping the "Full Communication" request active

*Use Case:* It is assumed that a faulty ECU keeps the bus awake. As a consequence

<span id="page-53-0"></span>**[SWS\_ComM\_00841]** ⌈The ComM module shall only perform the limit to COMM\_NO\_COMMUNICATION mode if the current state is

*Note:* [SWS\\_COMM\\_00841](#page-53-0) refers only to the state machine transitions. This means, other actions like update of the inhibition status due to a limit to COMM\_NO\_COMMUNICATION shall always be performed independent of the current

<span id="page-53-1"></span>**[SWS\_ComM\_00842]** ⌈The ComM module shall ignore requests for limit to COMM\_NO\_COMMUNICATION in other states than

*Note:* [SWS\\_COMM\\_00841a](#page-53-0)nd [SWS\\_COMM\\_00842](#page-53-1) describe the behaviour if a local ComM user requests FULL\_COM (active request) for a dedicated ComM channel. This means, limit to COMM\_NO\_COMMUNICATION shall only be performed if a channel was request actively. The limit to no communication shall not be performed, if a

**[SWS\_ComM\_00215]** ⌈All active user requests for communication channel X shall be ignored if the ComM Inhibition ComMNoCom=TRUE (see [ECUC\\_ComM\\_00571\)](#page-124-0) for the corresponding channel to guarantee entering the COMM\_NO\_COMMUNICATION state

<span id="page-53-2"></span>**[SWS\_ComM\_00582]** ⌈The ComM module shall clear the user requests after all the channels that belong to the corresponding user enter COMM\_NO\_COMMUNICATION

*Rationale for [SWS\\_ComM\\_00582](#page-53-2)*: Stored (faulty) user requests, which are assumed

*Description*: The ComM module shall reload the default value of the ComM inhibition

status from ComMNoCom (see [ECUC\\_ComM\\_00571\)](#page-124-0) during initialization.

needed to shut down software components, which keeps the bus awake.

leads to a toggling between network shutdown and network startup.

a "network master" decides to force all ECUs to go to sleep.

ComM channel is remotely kept awake due to a passive wakeup.

(ComMResetAfterForcingNoComm=TRUE).⌋()

COMM\_FULL\_COM\_NETWORK\_REQUESTED.⌋()

COMM\_FULL\_COM\_NETWORK\_REQUESTED.⌋()

to keep the bus awake, must be cleared.

state.

for channel X.⌋()

mode.⌋()

54 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

Shutdown by switching off the power of the

Synchronized by LIN master

ComMNmLightTimeout, [ECUC\\_ComM\\_00606](#page-129-2))

means of AUTOSAR NM.

means of AUTOSAR NM.

means of a timeout (configured with

Shutdown synchronization by ComM with

Shutdown synchronization by ComM with

*Comment*: The current ComMNoCom status for each channel shall not be stored persistently. SWS\_ComM\_00582 describes the desired behaviour after an executed

**[SWS\_ComM\_00402]** ⌈The ComM module shall use the corresponding interfaces of

<span id="page-54-2"></span>**[SWS\_ComM\_00664]** ⌈The ComM module shall omit calls to control the communication capabilities if configuration parameter

*Rationale for [SWS\\_ComM\\_00664](#page-54-2)*: Internal communication has no corresponding bus

**[SWS\_ComM\_00599]** ⌈The ComM module shall support the shutdown synchronization variants (configured with ComMNmVariant, see [ECUC\\_ComM\\_00568\)](#page-129-1) LIGHT, LINSLAVE, PASSIVE and FULL described in Table

*Comment*: Only variant FULL and PASSIVE guarantees a synchronized shutdown between all nodes of a network. Note that since the NmIf cannot start the synchronized shutdown of coordinated networks before all networks are ready to go to sleep, requests from ComM to NmIf to release network communication on such a coordinated bus will be considered, but not always acted on directly. The NmIf will still answer with E\_OK, but network will not be released until all coordinated networks

ECU.

**NM variant Keep bus awake capability Shutdown synchronization** NONE No shutdown synchronization by ComM.

LIGHT Shutdown synchronization by ComM with

the Bus State Manager modules to control the communication capabilities.⌋()

<span id="page-54-0"></span>mode limitation.

<span id="page-54-1"></span>interface.

[3.](#page-54-3)⌋()

Module

are ready to go to sleep.

LINSLAVE No (but LIN State Manager

PASSIVE ECU is not allowed to keep the bus awake

FULL ECU is allowed to keep the bus

awake.

restarts wakeup repetition)

**7.4 Bus communication management**

ComMBusType=COMM\_BUS\_TYPE\_INTERNAL [\(ECUC\\_ComM\\_00567\)](#page-123-1).⌋(SRS\_ModeMgm\_09168)

**7.5 Network management dependencies**

55 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

<span id="page-54-3"></span>Table 3: Network management variants supported by the Communication Manager

*Comment*: A synchronized shutdown is not possible with the LIGHT variant thus the ECU may continuously restart ("toggle") because of a message from a node shutting

<span id="page-55-4"></span>**[SWS\_ComM\_00602]** ⌈The ComM module shall omit calls of NM services if configuration parameter ComMNmVariant=LIGHT|LINSLAVE|NONE (see

*Rationale for [SWS\\_ComM\\_00602:](#page-55-4)* NM services are not available if no NM is

<span id="page-55-5"></span>**[SWS\_ComM\_00667]** ⌈The ComM module shall omit to call Nm\_NetworkRequest() from NM if configuration parameter

*Rationale for [SWS\\_ComM\\_00667:](#page-55-5)* Service Nm\_NetworkRequest() is not

<span id="page-55-6"></span>**[SWS\_ComM\_00583]** ⌈The ComM module shall switch channel X to COMM\_FULL\_COMMUNICATION if NM indicates ComM\_Nm\_NetworkStartIndication(<channel X>) and

*Use Case for [SWS\\_ComM\\_00583](#page-55-6)*: A node sends an NM message in "Prepare Bus Sleep" state but other nodes are already in "Bus Sleep" state because of "race

<span id="page-55-7"></span>**[SWS\_ComM\_00138]** ⌈The ComM module shall provide one Inhibit counter for all rejected COMM\_FULL\_COMMUNICATION mode requests. It shall count user requests, which cannot be fulfilled because the system has inhibited communication

*Rationale for [SWS\\_ComM\\_00138](#page-55-7)*: The counter is used for detecting latent software

ComMNmVariant=PASSIVE (see [ECUC\\_ComM\\_00568\)](#page-129-1).⌋()

down later.

available.

<span id="page-55-0"></span>available.

<span id="page-55-2"></span>conditions".

[ECUC\\_ComM\\_00568\)](#page-129-1).⌋()

**7.6 Bus error management**

<span id="page-55-1"></span>**7.6.1 Network Start Indication**

CommunicationAllowed flag is set to TRUE.⌋()

<span id="page-55-3"></span>**7.7.1 Inhibited Full Communication Request Counter**

problems related to unmotivated communication bus wake ups.

**7.7 Test support requirements**

modes.⌋(SRS\_ModeMgm\_09155)

56 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

<span id="page-56-4"></span>**[SWS\_ComM\_00140]** ⌈The Inhibit counter [\(SWS\\_ComM\\_00138\)](#page-55-7) for all rejected COMM\_FULL\_COMMUNICATION mode requests shall be stored in non-volatile

**[SWS\_ComM\_00141]** ⌈The range of the Inhibit counter [\(SWS\\_ComM\\_00138\)](#page-55-7) for all

**[SWS\_ComM\_00142]** ⌈The Inhibit counter [\(SWS\\_ComM\\_00138\)](#page-55-7) for all rejected COMM\_FULL\_COMMUNICATION mode requests shall stop to increment if the

<span id="page-56-2"></span>**[SWS\_ComM\_00143]** ⌈It shall be possible to read out and reset the Inhibit counter [\(SWS\\_ComM\\_00138\)](#page-55-7) for all rejected COMM\_FULL\_COMMUNICATION mode requests

*Use Case for [SWS\\_ComM\\_00143](#page-56-2)*: It shall be possible to read out and reset the

**[SWS\_ComM\_00234]** ⌈ The ComM module shall use the error codes of table [4](#page-56-3) to

*Type or error Relevance Related error code Value* 

<span id="page-56-3"></span>Initialization failed Development COMM\_E\_INIT\_FAILED 0x4 Table 4: Error classification⌋(SRS\_BSW\_00323, SRS\_BSW\_00327,

**[SWS\_ComM\_00612]** ⌈If ComM is not initialized, all ComM module and all API

ComM\_GetVersionInfo() (see [SWS\\_COMM\\_00370\)](#page-82-1) and ComM\_GetStatus()

and return E\_NOT\_OK, if it has a standard return type.⌋(SRS\_BSW\_00406)

**[SWS\_ComM\_00858]** ⌈ If development error detection is enabled by ComMDevErrorDetect (see [ECUC\\_ComM\\_00555\)](#page-115-2): the function shall check that the service ComM\_Init was previously called. If the check fails, the function shall raise

SRS\_BSW\_00337, SRS\_BSW\_00385, SRS\_BSW\_00386)

service other than ComM\_Init() (see [SWS\\_ComM\\_00146\)](#page-71-3),

Development COMM\_E\_UNINIT 0x1

Development COMM\_E\_WRONG\_PARAMETERS 0x2

Development COMM\_E\_PARAM\_POINTER 0x3

rejected COMM\_FULL\_COMMUNICATION mode requests shall be 0 to 65535.⌋()

memory.⌋()

maximum counter value is reached.⌋()

value by a ComM module API call.⌋()

**7.8 Error classification**

<span id="page-56-1"></span>**7.8.1 Development errors**

report errors.

wrong parameters

null pointer

API service used without module initialization

API service used with

API Service used with a

(see [SWS\\_COMM\\_00242\)](#page-73-1); shall:

not execute their normal operation,

<span id="page-56-0"></span>current status of the counter by a diagnostic service.

57 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

AUTOSAR CP R19-11

*[hex]*

the development error COMM\_E\_UNINIT otherwise (if DET is disabled) return

This section defines the AUTOSAR Interfaces of the Communication Manager

The overall architecture of the Communication Manager Module service is depicted

provide

provide

provide

provide

provide

ComM\_RequestMode

ComM\_CurrentMode

**. . .** UR000

UM000

URnnn

UMnnn

CW000

CL000

ComM\_ChannelWakeup

ComM\_ChannelLimitation

...

...

ComM\_ECUModeLimitation

<span id="page-57-0"></span>E\_NOT\_OK. ⌋( SRS\_BSW\_00406)

**7.8.2 Runtime Errors**

**7.8.3 Transient Faults**

<span id="page-57-3"></span>Module Service (ComM).

SW-C

**. . .**

SW-C

Vehicle Mode Manager

**7.9.1 Architecture**

in Figure [5:](#page-58-3)

<span id="page-57-1"></span>There are no runtime errors.

There are no transient faults.

<span id="page-57-2"></span>**7.9 Communication Manager Module Services**

require

require

require

require

...

...

require

ComM\_RequestMode

ComM\_CurrentMode

ComM\_ChannelWakeup

ComM\_ChannelLimitation

ComM\_ECUModeLimitation

58 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

AUTOSAR CP R19-11

Com Manager

modeLimitation

**Com. Manager**

UM000

**. . .**

...

...

<span id="page-58-3"></span><span id="page-58-1"></span><span id="page-58-0"></span>**Figure 5: ARPackage of the Communication Manager Module**

**7.9.2.1 SW-Cs does not care about the ComM module at all**

A SW-C that does not care about the Communication Manager Module will not require any of the interfaces defined in the ARPackage of the Communication

In this use case, a SW-C wants to know what communication capabilities it has (expressed by a communication mode 'none', 'silent' or 'full' - see ComM\_ModeType). The SW-C finds out about that by defining a port requiring the Interface ComM\_GetCurrentComMode. Depending on the available communication capabilities, the SW-C can specify that certain runnables of the SW-C should be executed or not. The Communication Manager Module must be configured correctly (with e.g. the physical channels that this SW-C uses for its logical communication) such that it has a port that provides this information about the current communication

provide

ComM\_CurrentMode

**7.9.2.2 SW-Cs only cares about the state of its communication system**

**7.9.2 Use Cases**

Manager Module.

mode to the SW-C.

SW-C

require

ComM\_CurrentMode

59 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

<span id="page-58-2"></span>**Figure 6: SW-C requests state changes to the Communication Manager Module**

UR000

UM000

**Com. Manager**

**. . .**

...

...

**7.9.2.3 SW-Cs explicitly wants to take influence on its communication state**

provide

provide

ComM\_RequestMode

ComM\_CurrentMode

SW-C

**out current communication state**

MySW-C\_Runnable\_Init(self)

if (e == RTE\_E\_OK)

following:

{

{

the corresponding Bus State Manager module.

'ComM\_RequestComMode' (see [SWS\\_ComM\\_00110\)](#page-74-2).⌋ ()

// SW-C wants to send and receive data

require

require

ComM\_RequestMode

ComM\_CurrentMode

60 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

e = Rte\_Call\_comRequest\_RequestComMode(COMM\_FULL\_COMMUNICATION);

<span id="page-59-0"></span>**Figure 7: SW-C requires state changes within the Communication Manager Module and reads** 

In this use case, the SW-C wants to explicitly take influence on the communicationstate of the physical channels it needs. The SW-C indicates this by a specific port. Through this port, the SW-C can then request the Communication Manager Module mode "No Communication" or "Full Communication". The Communication Manager Module will use these calls to request the corresponding communication mode from

**[SWS\_ComM\_00848]** ⌈ The Communication Manager Module shall provide an AUTOSAR port to allow the request of an communication mode by calling

For a SW-C using the "direct API" of the RTE, the SW-C could for example do the

// successfully requested the Com Manager Module to move to

// a current ComMMode limitation forbids going into

// let's ask what the maximal allowed ComMMode is

Rte\_Call\_comRequest\_GetMaxComMode(&max);

// full communication mode

// an error occurred when

// that mode;

…

if (status == ready\_to\_sleep)

if (e == E\_MODE\_LIMITATION)

// interacting with the Com Manager module

if (max==COMM\_NO\_COMMUNICATION)

// a more serious error occurred …

//no need to send; ready for shutdown communication

Rte\_Call\_comRequest\_RequestComMode(COMM\_NO\_COMMUNICATION);

*Comment*: Note that these APIs do not require that the SW-C has knowledge of the

**7.9.2.4 SW-C wants to interact directly with physical channels activate ECU** 

The SW-C shall request mode from BswM. BswM will handle the direct

} else {

{

} else {

};

…

channels that it needs.

**Mode Limitation**

communication with ComM.

MySW-C\_Runnable\_Loop(self)

}; …

{

};

};

{

};

{

};

61 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

CW000

CW001

...

CL000

CL001

62 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

This section specifies the Port Interfaces that are needed to operate the

provide

provide

provide

ComM\_ChannelWakeup

ComM\_ChannelLimitation

ComM\_ECUModeLimitation

A SW-C that wants to explicitly direct the local Communication Manager Module of the ECU towards a certain state requires the client-server interface ComM\_UserRequest. Through this interface the SW-C can set the desired state of all communication channels that are relevant for that component, to "No Communication" or "Full Communication". In order to keep the SW-Cs code independent from the values of the handles that are used to identify the user towards the Communication Manager Module, these handles are not passed from the SW-C to the Communication Manager Module. Rather they are modeled as "port defined argument values" of the Provide Ports on the Communication Manager Module's side. As a consequence, these handles do not show up as arguments in the operations of the client-server interface ComM\_UserRequest. As a further consequence of this approach, the Communication Manager Module has a separate

<span id="page-61-1"></span><span id="page-61-0"></span>**Figure 8: Interaction between BswM and the ComM module**

**7.9.3 Specification of Ports and Port Interfaces**

**7.9.3.2 Ports and Port Interface for User Requests**

**7.9.3.1 Types used by the interfaces** See [8.7.4](#page-102-0) [Implementation Data Types](#page-102-0)

**7.9.3.2.1 General Approach**

**Basic Software**

require

require

require

ComM\_ChannelWakeup

ComM\_ChannelLimitation

ComM\_ECUModeLimitation

**Mode Manager**

port for each user.

<span id="page-61-2"></span>**7.9.3.2.2 Data Types**

No data types are needed for this interface.

Communication Manager Module functionality over the RTE.

AUTOSAR CP R19-11

**Com Manager**

modeLimitation

**7.9.3.2.3 Port interface ComM\_UserRequest**

configured user, to which a SW-C is connected. ⌋ ()

**COMM\_FULL\_COMMUNICATION**

**7.9.3.3.2 Port interface ComM\_CurrentMode**

See [8.7.3.1](#page-101-1) [ComM\\_CurrentMode.](#page-101-1)

**7.9.3.4.1 General approach**

**7.9.3.3 Ports and Port Interfaces for the current mode of the Communication** 

**[SWS\_ComM\_00847]** ⌈ The Communication Manager Module shall have an AUTOSAR port providing the ModeSwitchInterface interface

**[SWS\_ComM\_00733]** ⌈ The Communication Manager Module shall have a separate port providing the ModeSwitchInterface interface 'ComM\_CurrentMode' for each

A SW-C that wants to get informed about its current Communication Manager

Module Mode requires the ModeSwitchInterface interface ComM\_CurrentMode.

**7.9.3.4 Ports and Port Interfaces for the ComM users currently requesting** 

'ComM\_CurrentChannelRequest' for each configured ComM channel.⌋ ()

sender-receiver interface ComM\_CurrentChannelRequest'.

accepts the communication request of the ComM user.⌋ ()

ModeLimitations will not lead to an update of the data element.

**[SWS\_ComM\_00734]** ⌈ The Communication Manager Module shall have an optional (see [ECUC\\_ComM\\_00787\)](#page-124-1) separate port providing the sender-receiver interface

*Rationale for SWS\_ComM\_00734*: A SW-C that wants to get informed about, which users are currently requesting COMM\_FULL\_COMMUNICATION requires the

**[SWS\_ComM\_00736]** ⌈ Whenever the set of ComM users currently requesting COMM\_FULL\_COMMUNICATION for a channel changes, the Communication Manager Module shall update the data element fullComRequestors. A change shall update the data element only, when the Communication Manager Module

See [8.7.2.4](#page-99-0) [ComM\\_UserRequest](#page-99-0)

**Manager Module**

**7.9.3.3.1 General approach**

'ComM\_CurrentMode'.⌋ ()

63 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

*Rationale for SWS\_ComM\_00736:* Requests rejected because of active

**7.9.3.4.2 Data Types**

**7.9.3.5.1 General approach**

ComM\_ECUModeLimitation.⌋ ()

the behaviour of the entire ECU.

**7.9.3.6.1 General approach**

ComM\_ChannelWakeup.⌋()

ports for each channel.

**7.9.3.6.2 Port interface ComM\_ChannelWakeup**

See [8.7.4.4](#page-103-0) [ComM\\_UserHandleArrayType.](#page-103-0)

See [8.7.1.1](#page-95-5) [ComM\\_CurrentChannelRequest.](#page-95-5)

**7.9.3.4.3 Port Interface ComM\_CurrentChannelRequest**

**7.9.3.5 Ports and Port Interface for ECU Mode Limitation**

have an AUTOSAR port providing the client-server interface

**7.9.3.5.2 Port interface ComM\_ECUModeLimitation**

**7.9.3.6 Ports and Port Interface for Channel Wake up**

have an AUTOSAR port providing the Client-Server Interface

See [8.7.2.3](#page-98-0) [ComM\\_ECUModeLimitation.](#page-98-0)

**[SWS\_ComM\_00740]** ⌈ The Communication Manager Module can be configured to

A SW-C, which plays the role of a "Mode Manager", can use this interface to change

**[SWS\_ComM\_00747]** ⌈The Communication Manager Module can be configured to

A SW-C playing the role of a "Mode Manager" can use this interface to configure the Communication Manager Module to take precautions against awaking other ECU's by starting the communication. In order to keep the SW-Cs code independent from the values of the handles that are used to identify a specific handle towards the Communication Manager Module, these handles are **not** passed from the SW-C to the Communication Manager Module. Rather they are modeled as "port defined argument values" of the Provide Ports on the Communication Manager Module's side. As a consequence, these handles do not show up as arguments in the operations of the client-server interface ComM\_ChannelWakeup. As a further consequence of this approach, the Communication Manager Module has separate

64 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

See [8.7.2.2](#page-97-0) [ComM\\_ChannelWakeup.](#page-97-0)

**7.9.3.7.1 General approach**

ComM\_ChannelLimitation.⌋ ()

**7.9.3.7 Ports and Port Interface for interface Channel Limitation**

Communication Manager Module has separate ports for each channel.

**7.9.3.8 Definition of the Service of the Communication Manager Module**

This section provides guidance on the definition of the Communication Manager Module service. There are ports on both sides of the RTE. This description of the Communication Manager Module service defines the ports below the RTE. Each SW-C, which uses the Service, must contain "service ports" in its own SW-C description which will be connected to the ports of the COM Manager module, so that the RTE

*Comment*: Note that these definitions can only be completed during ECU configuration (because it depends on certain configuration parameters of the Communication Manager Module, which determine the number of ports provided by the Communication Manager Module service). Also note that the implementation of

**7.9.3.7.2 Port interface ComM\_ChannelLimitation**

an SW-C does *not* depend on these definitions.

See [8.7.2.1](#page-96-1) [ComM\\_ChannelLimitation.](#page-96-1)

can be generated.

**[SWS\_ComM\_00744]** 

Service ComM

⌈

{

have an AUTOSAR port providing the Client-Server Interface

**[SWS\_ComM\_00752]** ⌈ The Communication Manager Module can be configured to

A SW-C playing the role of a "Mode Manager" can use this interface to configure the Communication Manager Module to inhibit communication mode for a given channel. In order to keep the SW-Cs code independent from the values of the handles that are used to identify a specific handle towards the Communication Manager Module, these handles are **not** passed from the SW-C to the Communication Manager Module. Rather they are modelled as "port defined argument values" of the Provide Ports on the Communication Manager Module side. As a consequence, these handles do not show up as arguments in the operations of the client-server interface ComM\_ChannelLimitation. As a further consequence of this approach, the

65 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

// port present if ComMModeLimitationEnabled (see [ECUC\\_ComM\\_00560\)](#page-116-2)

/\* This is the definition of the Communication Manager Module as a service.

This is the 'outside-view' of the Communication Manager Module \*/

ProvidePort ComM\_ECUModeLimitation modeLimitation;

// port present for each channel

// port present for each channel

ProvidePort ComM\_ChannelWakeup CW000;

ProvidePort ComM\_CurrentMode UM000;

ProvidePort ComM\_CurrentMode UM001;

// (see ECUC\_ComM\_00787) // there are NC channels;

**7.9.4 Runnables and Entry points**

**7.9.4.1 Internal behaviour**

**[SWS\_ComM\_00745]** 

ProvidePort ComM\_ChannelWakeup CW<NC-1>;

ProvidePort ComM\_ChannelLimitation CL000;

ProvidePort ComM\_ChannelLimitation CL<NC-1>;

// there are NC channels;

…

…

…

…

<span id="page-65-0"></span>};⌋()

⌈

{

// if ComMModeLimitationEnabled (see [ECUC\\_ComM\\_00560\)](#page-116-2);

// if COMM\_WAKEUP\_INHIBITION\_ENABLED (see [ECUC\\_ComM\\_00559\)](#page-118-2)

// To facilitate configuration, the index of this user shall

// configuration of the Communication Manager Module.

ProvidePort ComM\_UserRequest UR000; // (see [7.9.3.2.2\)](#page-61-2)

ProvidePort ComM\_UserRequest UR001; //(see [7.9.3.2.2\)](#page-61-2)

ProvidePort ComM\_UserRequest UR<COMM\_USER\_LIST.size-1>; ProvidePort ComM\_CurrentMode UM<COMM\_USER\_LIST.size-1>;

// port present for each channel if configured

ProvidePort ComM\_CurrentChannelRequest CR000;

InternalBehavior of the Communication Manager Module

canbeInvokedConcurrently = FALSE

canbeInvokedConcurrently = FALSE

canbeInvokedConcurrently = FALSE

RunnableEntity LimitECUToNoComMode

RunnableEntity ReadInhibitCounter

RunnableEntity ResetInhibitCounter

// Runnable entities of the Communication Manager Module

ProvidePort ComM\_CurrentChannelRequest CR<NC-1>;

// For each user the Communication Manager Module provides 2 ports.

// correspond to the index in the array COMM\_USER\_LIST used for the

// The number of users must correspond to the size of this array.

66 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

This is the inside description of the Communication Manager Module. This detailed description is only needed for the configuration of the local RTE.

symbol "ComM\_LimitECUToNoComMode" /\* see [SWS\\_ComM\\_00124\\*](#page-79-1)/

symbol "ComM\_ReadInhibitCounter" /\* see [SWS\\_ComM\\_00224](#page-80-1) \*/

symbol "ComM\_ResetInhibitCounter" /\* see [SWS\\_ComM\\_00108](#page-81-2) \*/

RunnableEntity SetECUGroupClassification

canbeInvokedConcurrently = FALSE

canbeInvokedConcurrently = FALSE

canbeInvokedConcurrently = FALSE

canbeInvokedConcurrently = TRUE

canbeInvokedConcurrently = TRUE

symbol "ComM\_GetRequestedComMode" canbeInvokedConcurrently = TRUE

canbeInvokedConcurrently = TRUE

// per-channel behaviour only present

// per-channel behaviour only present

CW000.preventWakeUp -> PreventWakeUp

RunnableEntity GetRequestedComMode

RunnableEntity GetCurrentComMode

// (see [ECUC\\_ComM\\_00560\)](#page-116-2)

// there are NC channels

PortArgument {port=CL000,

PortArgument {port=CLnnn,

PortArgument {port=CW000,

…

RunnableEntity LimitChannelToNoComMode

RunnableEntity GetInhibitionStatus

symbol "ComM\_PreventWakeup" canbeInvokedConcurrently = FALSE

RunnableEntity PreventWakeup

RunnableEntity RequestComMode

RunnableEntity GetMaxComMode

symbol "ComM\_SetECUGroupClassification" /\* see [SWS\\_ComM\\_00552](#page-81-3) \*/

symbol "ComM\_LimitChannelToNoComMode" /\* see [SWS\\_ComM\\_00163](#page-78-3) \*/

symbol "ComM\_GetInhibitionStatus" /\*see [SWS\\_ComM\\_00619](#page-74-3) \*/

symbol "ComM\_RequestComMode" /\* see [SWS\\_ComM\\_00110](#page-74-2) \*/

symbol "ComM\_GetMaxComMode" /\* see [SWS\\_ComM\\_00085](#page-75-1) \*/

symbol "ComM\_GetCurrentComMode" /\*see [SWS\\_ComM\\_00083](#page-77-1) \*/

modeLimitation.SetECUGroupClassification -> SetECUGroupClassification

// To facilitate configuration, the names of the channels correspond // to the index of the channel in the "Channel" container used to

value.value=Channel[0].COMM\_CHANNEL\_ID}

value.value=Channel[nnn].COMM\_CHANNEL\_ID}

// the following applies if ComMModeLimitationEnabled

// if ComMModeLimitationEnabled (see [ECUC\\_ComM\\_00560\)](#page-116-2)

CL000.LimitChannelToNoComMode -> LimitChannelToNoComMode

value.type=NetworkHandleType,

CLnnn.LimitChannelToNoComMode -> LimitChannelToNoComMode

value.type=NetworkHandleType,

// if COMM\_WAKEUP\_INHIBITION\_ENABLED (see [ECUC\\_ComM\\_00559\)](#page-118-2)

// configure the Communication Manager Module

CL000.GetInhibitionStatus -> GetInhibitionStatus

CLnnn.GetInhibitionStatus -> GetInhibitionStatus

modeLimitation.LimitECUToNoComMode -> LimitECUToNoComMode modeLimitation.ReadInhibitCounter -> ReadInhibitCounter modeLimitation.ResetInhibitCounter -> ResetInhibitCounter

67 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

value.type=NetworkHandleType,

value.type=NetworkHandleType,

CWnnn.preventWakeUp -> PreventWakeUp

// value in the configuration COMM\_USER\_LIST

// API seen by the SW-Cs that use the service

UR000.GetRequestedComMode -> GetRequestedComMode UR000.GetCurrentComMode -> GetCurrentComMode

URnnn.GetRequestedComMode -> GetRequestedComMode URnnn.GetCurrentComMode -> GetCurrentComMode

UR000.RequestComMode -> RequestComMode UR000.GetMaxComMode -> GetMaxComMode

URnnn.RequestComMode -> RequestComMode URnnn.GetMaxComMode -> GetMaxComMode

the runnable entity that is supposed to be executed.

PortArgument {port=CWnnn,

PortArgument {port=UR000,

PortArgument {port=URnnn,

<span id="page-67-0"></span>**7.10Multicore Distribution**

// per-user behaviour

…

…

};⌋()

*Comment*:

value.value=Channel[0].COMM\_CHANNEL\_ID}

value.value=Channel[nnn].COMM\_CHANNEL\_ID}

// Note that the exact data-type of the UserHandleType must of course

// Note that the port-argument value must be consistent with the

// be defined BEFORE RTE\_configuration, but does NOT affect the

value.type= ComM\_UserhandleType, value.value=COMM\_USER\_LIST[0]}

value.type= ComM\_UserhandleType, value.value=COMM\_USER\_LIST[n]}

'modeLimitation.LimitECUToNoComMode -> LimitECUToNoComMode' is supposed to define an OperationInvokedEvent that links the OperationPrototype to

**7.9.4.2 Header file to be included by the Communication Manager Module**

Communication Manager Module must include this generated header-file.

network dependent clusters free of multi-partition (multi-core) add-ons.

The RTE deals with the Communication Manager Module as with any normal SW-C. The RTE will be able to generate a header-file based on the internal-behaviour description of the Communication Manager Module which contains for instance a definition of the API's (like Rte\_Ports\_CurrentMode\_P) which are available to the Communication Manager Module. This implies that an implementation of the

68 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

In its role as central module dealing with different network types the ComM interaction spans across partitions in case the Com-Stack is distributed and so shall provide required multi-core features to ensure a clean architecture and keep the

**[SWS\_ComM\_01019] DRAFT** ⌈ The ComM module shall apply appropriate mechanisms to allow calls of its APIs from other partitions than its main function, e.g.

**[SWS\_ComM\_01020] DRAFT** ⌈ ComM shall interact with <Bus>SM (i.e. call <Bus>SM APIs) only in the partition, where the respective <Bus>SM module is

**[SWS\_ComM\_01021] DRAFT** ⌈ The ComM shall call signal related Com APIs (Com\_SendSignal / Com\_ReceiveSignal) only in the partition, where the respective

*Hint:* The partition assignment information of the ComSignals is available within Com

*Note:* Even though the basic software (and the Com-Stack in particular) is distributed across several partitions, ComM and Nm Masters should reside in the same partition in order to keep mode interfaces between the two modules simple (for further information see chapter Master/Satellite-approach in [32] (Guide to BSW

**[SWS\_ComM\_00459]** ⌈It shall be possible to integrate the ComM module delivered

Allow high efficiency and configurability at system generation time (by

Allow IP protection and guaranteed test coverage: object code

by providing a ComM satellite.⌋ (SRS\_BSW\_00459)

ComSignal is handled by the Com module.⌋ (SRS\_BSW\_00459)

assigned to.⌋ (SRS\_BSW\_00459)

**7.11Non functional requirements**

as source or object code into the AUTOSAR stack.

integrator): source code.⌋(SRS\_BSW\_00342)

module configuration.

<span id="page-68-0"></span>Distribution)).

*Rationale:*

69 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

<span id="page-69-0"></span>**8 API specification**

In this chapter all types included from the following modules are listed:

*Module Header File Imported Type*

The ComM API uses the following extension to Std\_ReturnType:

Com Com.h Com\_SignalIdType

ComStack\_Types.h NetworkHandleType

ComStack\_Types.h PNCHandleType

Rte\_NvM\_Type.h NvM\_BlockIdType

Std\_Types.h Std\_ReturnType

Std\_Types.h Std\_VersionInfoType

Rte\_NvM\_Type.h NvM\_RequestResultType

granted because of mode inhibition.

Function call has been successfully but mode can not be

<span id="page-69-1"></span>**8.1 Imported types**

<span id="page-69-2"></span>**8.1.1 Standard types**

**[SWS\_ComM\_00820]**⌈

**[SWS\_ComM\_00649]**⌈

*via* ComM.h

**8.2 Type definitions**

**8.2.1 ComM\_InitStatusType**

**[SWS\_ComM\_00668]**⌈

*Description* --

*Available* 

*Range* COMM\_E\_MODE\_

⌋(SRS\_BSW\_00348, SRS\_BSW\_00357)

LIMITATION <sup>2</sup>

<span id="page-69-4"></span>defined in this Specification.⌋ (SRS\_BSW\_00441)

ComStack\_Types

NvM

Std

70 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

<span id="page-69-3"></span>⌋(SRS\_BSW\_00331, SRS\_BSW\_00369, SRS\_BSW\_00377, SRS\_BSW\_00441)

**[SWS\_ComM\_00863]** ⌈ The following Data Types shall be used for the functions

UNINIT 0x00 The COM Manager is not initialized or not usable. This shall be

COMM\_PNC\_REQUESTED 0x00 PNC is requested by a local ComM

COMM\_PNC\_READY\_SLEEP 0x01 PNC is requested by a remote ComM

COMM\_PNC\_PREPARE\_SLEEP 0x02 PNC is active with no deadline

COMMUNICATION 0x03 PNC does not communicate

user

user

monitoring

INIT 0x01 The COM Manager is initialized and usable.

the default value after reset. This status shall have the value 0.

*Name* ComM\_InitStatusType

COMM\_

COMM\_

**8.2.2 ComM\_PncModeType**

*Name* ComM\_PncModeType

COMM\_PNC\_NO\_

*Description* Current mode of a PNC

**[SWS\_ComM\_00673]**⌈

*Kind* Enumeration

*Description* Initialization status of ComM.

*Kind* Enumeration

*Range*

*Available* 

<span id="page-70-0"></span>⌋()

*Range*

*Available* 

<span id="page-70-1"></span>⌋()

*via* ComM.h

**8.2.3 ComM\_StateType**

*Name* ComM\_StateType

**[SWS\_ComM\_00674]**⌈

*Kind* Type

*from* uint8

*Derived* 

*via* ComM.h

71 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

*Range* COMM\_NO\_COM\_NO\_PENDING\_REQUEST 0 --

COMM\_NO\_COM\_REQUEST\_PENDING 1 --

COMM\_FULL\_COM\_NETWORK\_REQUESTED 2 --

COMM\_FULL\_COM\_READY\_SLEEP 3 --

COMM\_SILENT\_COM 4 --

Communication' COMM\_SILENT\_COM: Communicatio Mode='Silent Communication'

ComM states vs. Communication Modes: COMM\_NO\_COM\* : Communication Mode='No Communication' COMM\_FULL\_COM\*: Communication Mode='Full

*Comment* The contents of the initialization data structure are implementation

*Description* This type contains the implementation-specific post build configuration structure.

State and sub-state of ComM state machine

*Description*

*Available* 

*Elements*

*Available* 

<span id="page-71-1"></span>⌋()

<span id="page-71-0"></span>⌋()

*via* ComM.h

**8.2.4 ComM\_ConfigType**

*Name* ComM\_ConfigType

implementation specific

specific

This is a list of functions provided for upper layer modules.

*Type* --

**[SWS\_ComM\_00162]**⌈

*Kind* Structure

*via* ComM.h

the following ones: ComM\_Init

**8.3.1 ComM\_Init**

<span id="page-71-3"></span>**[SWS\_ComM\_00146]**⌈

**8.3 Function definitions**

<span id="page-71-2"></span>ComM\_GetVersionInfo

72 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

*Note:* All functions in this chapter requires previous initialization (ComM\_Init), except

*Service Name* ComM\_Init

*Service ID [hex]* 0x01

*(inout)* None

*Parameters (out)* None

*Return value* None

*Available via* ComM.h

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

)

machines.

void ComM\_Init (

const ComM\_ConfigType\* ConfigPtr

*Description* Initializes the AUTOSAR Communication Manager and restarts the internal state

**[SWS\_ComM\_00793]** ⌈Caveats of ComM\_Init(): The NVRAM Manager module has to be initialized to have the possibility to "direct" access the ComM module's

<span id="page-72-1"></span>**[SWS\_ComM\_00864]** ⌈In ComM\_Init() ComM shall read non-volatile parameters specified in [SWS\\_ComM\\_00103](#page-92-0) from NVRAM. If no parameters are available,

*Parameters (in)* ConfigPtr Pointer to post-build configuration data

⌋(SRS\_BSW\_00101, SRS\_BSW\_00358, SRS\_BSW\_00414)

<span id="page-72-0"></span>ComM shall use the default values in the ComM configuration.⌋()

void ComM\_DeInit (

 void )

*Syntax*

*Parameters* 

parameters.⌋()

**8.3.2 ComM\_DeInit**

*Syntax*

**[SWS\_ComM\_00147]**⌈

*Service ID [hex]* 0x02

*Parameters (in)* None

*Parameters (inout)* None

*Parameters (out)* None

*Service Name* ComM\_DeInit

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

73 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

*Return value* None

*Available via* ComM.h

sub-state before ComM\_DeInit()is called.

specified in [SWS\\_ComM\\_00103](#page-92-0) to NVRAM.⌋()

Std\_ReturnType ComM\_GetStatus ( ComM\_InitStatusType\* Status

<span id="page-73-2"></span>⌋(SRS\_BSW\_00336)

<span id="page-73-0"></span>**8.3.3 ComM\_GetStatus**

*Name* ComM\_GetStatus

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

<span id="page-73-1"></span>**[SWS\_ComM\_00242]**⌈

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Return value*

*[hex]* 0x03

*(in)* None

*(inout)* None

*(out)* Status

Std\_- Return-Type

mode. ⌋()

*Description* This API de-initializes the AUTOSAR Communication Manager.

**[SWS\_ComM\_00794]** ⌈De-initialization in ComM\_DeInit() shall only be performed if all channels controlled by the ComM module are in COMM\_NO\_COMMUNICATION

*Rationale for [SWS\\_ComM\\_00794:](#page-73-2)* Since the ComM\_DeInit()API cannot return an error message, it must be assured that all channels are in COMM\_NO\_COMMUNICATION mode and COMM\_NO\_COM\_NO\_PENDING\_REQUEST

<span id="page-73-3"></span>**[SWS\_ComM\_00865]** ⌈In ComM\_DeInit ComM shall store non-volatile parameters

74 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

*Description* Returns the initialization status of the AUTOSAR Communication Manager. After a

E\_OK: Successfully return of initialization status E\_NOT\_OK: Return of initialization status failed

call to ComM\_DeInit() ComM should have status COMM\_UNINIT, and a new call to

ComM is initialized and usable.

COMM\_UNINIT: The ComM is not initialized or not usable. Default value after startup or after ComM\_DeInit() is called. COMM\_INIT: The

ComM\_Init needed to make sure ComM restart internal state machines to defailt

Std\_ReturnType ComM\_GetInhibitionStatus (

ComM\_InhibitionStatusType\* Status

NetworkHandleType Channel,

*Parameters (in)* Channel See NetworkHandleType

*Description* Returns the inhibition status of a ComM channel.

*Parameters (out)* Status See ComM\_InhibitionStatusType

Std\_ReturnType ComM\_RequestComMode (

 ComM\_UserHandleType User, ComM\_ModeType ComMode

*Return value* Std\_ReturnType E\_OK: Successfully returned Inhibition Status

E\_NOT\_OK: Return of Inhibition Status failed

values.

**8.3.4 ComM\_GetInhibitionStatus**

*Service Name* ComM\_GetInhibitionStatus

)

*Available via* ComM.h

<span id="page-74-0"></span>⌋(SRS\_BSW\_00406)

<span id="page-74-3"></span>**[SWS\_ComM\_00619]**⌈

*Service ID [hex]* 0x04

*Parameters (inout)* None

*Available via* ComM.h

**8.3.5 ComM\_RequestComMode**

*Name* ComM\_RequestComMode

)

*Sync/Async* Synchronous

*Reentrancy* Reentrant

<span id="page-74-2"></span>**[SWS\_ComM\_00110]**⌈

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

<span id="page-74-1"></span>⌋()

*Service* 

*Syntax*

*Service ID* 

*[hex]* 0x05

75 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

User Handle of the user who requests a mode

COMMUNICATION

ComMode COMM\_FULL\_COMMUNICATION COMM\_NO\_

because of mode inhibition.

**[SWS\_ComM\_00795]** ⌈Configuration of ComM\_RequestComMode: Relationship between users and channels. A user is statically mapped to one or more channels.⌋()

Std\_ReturnType ComM\_GetMaxComMode (

 ComM\_UserHandleType User, ComM\_ModeType\* ComMode

*Parameters (in)* User Handle of the user who requests a mode

*Parameters (out)* ComMode See ComM\_ModeType

released due to a ComM communication inhibition.

E\_OK: Successfully changed to the new mode E\_NOT\_OK: Changing to the new mode failed

Requesting of a Communication Mode by a user. Note: Internally mode COMM\_ SILENT\_COMMUNICATION is not a valid request for a user, mode used for

synchronization at shutdown. Valid modes are COMM\_NO\_COMMUNICATION and COMM\_FULL\_COMMUNICATION. The communication request could also be

COMM\_E\_MODE\_LIMITATION: Mode can not be granted

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

*Available via* ComM.h

⌋(SRS\_ModeMgm\_09081)

<span id="page-75-1"></span>**[SWS\_ComM\_00085]**⌈

*Service ID [hex]* 0x06

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*(inout)* None

*Return value* Std\_Return-

Type

*Syntax*

*Parameters* 

<span id="page-75-0"></span>**8.3.6 ComM\_GetMaxComMode**

*Service Name* ComM\_GetMaxComMode

)

*(inout)* None

*(out)* None

*Return value* Std\_ReturnType

*(in)*

76 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

Communication Mode

Mode failed

E\_OK: Successfully returned maximum allowed

E\_NOT\_OK: Return of maximum allowed Communication

*Description* Function to query the maximum allowed Communication Mode of the

a limitation/inhibition is active). This is needed for diagnosis/debugging..

*Use Case*: This function provides the possibility to request the maximum possible mode (e.g. user wants to check if it is possible to get "Full Communication" mode or if

**[SWS\_ComM\_00374]** ⌈If more than one channel is linked to one user request and the maximum allowed modes of the channels are different, then the function ComM\_GetMaxComMode shall return the lowest mode (see [SWS\\_ComM\\_00867](#page-24-2)

**[SWS\_ComM\_00796]** ⌈Configuration of ComM\_GetMaxComMode: Relationship between users and channels. A user is statically mapped to one or more channels.⌋()

Std\_ReturnType ComM\_GetRequestedComMode (

 ComM\_UserHandleType User, ComM\_ModeType\* ComMode

*Parameters (in)* User Handle of the user who requests a mode

Mode

failed

*Description* Function to query the currently requested Communication Mode of the

*Parameters (out)* ComMode Name of the requested mode

corresponding user.

corresponding user.

*Available via* ComM.h

and [SWS\\_ComM\\_00868\)](#page-24-3).⌋()

<span id="page-76-1"></span>**[SWS\_ComM\_00079]**⌈

*Service ID [hex]* 0x07

*(inout)* None

*Sync/Async* Synchronous

*Return value* Std\_ReturnType

*Available via* ComM.h

⌋(SRS\_ModeMgm\_09149)

*Reentrancy* Reentrant

*Syntax*

*Parameters* 

<span id="page-76-0"></span>**8.3.7 ComM\_GetRequestedComMode**

)

*Service Name* ComM\_GetRequestedComMode

⌋()

77 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

E\_OK: Successfully returned requested Communication

E\_NOT\_OK: Return of requested Communication Mode

*Rationale for* [SWS\\_ComM\\_00079:](#page-76-1) The requested user "Communication Mode" has to be stored volatile within the Communication Manager Module itself, to prevent

*Comment*: If the Communication Manager Module would not have this service every user has to store the status on its own --> redundant and possibly inconsistent

*Note:* A user is statically mapped to one or more channels. The relationship between

<span id="page-77-0"></span>users and channels is reflected by the configuration (see [ECUC\\_ComM\\_00658\)](#page-131-2).

Std\_ReturnType ComM\_GetCurrentComMode (

 ComM\_UserHandleType User, ComM\_ModeType\* ComMode

*(in)* User Handle of the user who requests a mode

State Manager

Manager failed

Function to query the current Communication Mode. ComM shall use the corresponding interfaces of the Bus State Managers to get the current

Communication Mode of the network. (Call to Bus State Manager API: XXXSM \_Get

*(out)* ComMode See ComM\_ModeType

CurrentComMode(...))

[SWS\\_ComM\\_00868\)](#page-24-3).⌋(SRS\_ModeMgm\_09172)

redundant storage of status information by the users.

storage of the same data.

<span id="page-77-1"></span>**[SWS\_ComM\_00083]**⌈

)

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

*Available via* ComM.h

<span id="page-77-2"></span>⌋(SRS\_ModeMgm\_09084)

*(inout)* None

*Return value* Std\_ReturnType

*[hex]* 0x08

**8.3.8 ComM\_GetCurrentComMode**

*Name* ComM\_GetCurrentComMode

78 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

**[SWS\_ComM\_00176]** ⌈If more than one channel is linked to one user request and the modes of the channels are different, the function ComM\_GetCurrentComMode shall return the lowest mode (see [SWS\\_ComM\\_00867](#page-24-2) and

E\_OK: Successfully returned Communication Mode from Bus

E\_NOT\_OK: Return of Communication Mode from Bus State

<span id="page-78-2"></span>**[SWS\_ComM\_00798]** ⌈Configuration of ComM\_GetCurrentComMode: Relationship between users and channels. A user is statically mapped to one or more channels.⌋()

Status FALSE: Wake up inhibition is switched off TRUE: Wake up inhibition

E\_OK: Successfully changed wake up status for the channel E\_NOT\_OK: Change of wake up status for the channel failed, e.g. ComMEcuGroupClassification disables the functionality (see ECUC\_

Std\_ReturnType ComM\_PreventWakeUp (

NetworkHandleType Channel,

Channel See NetworkHandleType

is switched on

ComM\_00563)

<span id="page-78-1"></span>ComMWakeupInhibitionEnabled (see [ECUC\\_ComM\\_00559\)](#page-118-2).⌋()

*Syntax* Std\_ReturnType ComM\_LimitChannelToNoComMode ( NetworkHandleType Channel,

boolean Status

<span id="page-78-0"></span>**8.3.9 ComM\_PreventWakeUp**

)

*Service Name* ComM\_PreventWakeUp

**[SWS\_ComM\_00156]**⌈

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Return value*

*(inout)* None

*(out)* None

*Available via* ComM.h

<span id="page-78-3"></span>**[SWS\_ComM\_00163]**⌈

*Service* 

⌋(SRS\_ModeMgm\_09157)

Std\_- Return-Type

**8.3.10 ComM\_LimitChannelToNoComMode**

*Name* ComM\_LimitChannelToNoComMode

*(in)*

*[hex]* 0x09

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

79 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

*Description* Changes the inhibition status COMM\_NO\_WAKEUP for the corresponding channel.

**[SWS\_ComM\_00799]** ⌈Configuration of ComM\_PreventWakeUp: Configurable with

boolean Status

Channel See NetworkHandleType

ComM\_00563)

<span id="page-79-0"></span>ComMResetAfterForcingNoComm (see [ECUC\\_ComM\\_00558\)](#page-117-1).⌋()

Std\_ReturnType ComM\_LimitECUToNoComMode (

Status FALSE: Limit channel to COMM\_NO\_COMMUNICATION disabled

TRUE: Limit channel to COMM\_NO\_COMMUNICATION enabled

E\_OK: Successfully changed inhibition status for the channel E\_NOT\_OK: Change of inhibition status for the channel failed, e.g. ComMEcuGroupClassification disables the functionality (see ECUC\_

Changes the inhibition status for the channel for changing from COMM\_NO\_ COMMUNICATION to a higher Communication Mode. (See also ComM\_Limit

ECUToNoComMode, same functionality but for all channels)

**[SWS\_ComM\_00800]** ⌈Configuration of ComM\_LimitChannelToNoComMode: Configurable with ComMModeLimitationEnabled (see [ECUC\\_ComM\\_00560\)](#page-116-2) and

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

*(inout)* None

*(out)* None

*Return value* Std\_Return-

*Available via* ComM.h

<span id="page-79-1"></span>**[SWS\_ComM\_00124]**⌈

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Service* 

*Syntax*

*Service ID* 

*[hex]* 0x0c

⌋(SRS\_ModeMgm\_09157)

**8.3.11 ComM\_LimitECUToNoComMode**

*Name* ComM\_LimitECUToNoComMode

boolean Status

Type

*(in)*

*[hex]* 0x0b

80 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

*Parameters* Status FALSE: Limit ECU to COMM\_NO\_COMMUNICATION disabled

*(in)* TRUE: Limit ECU to COMM\_NO\_COMMUNICATION enabled

E\_OK: Successfully changed inhibition status for the ECU

Changes the inhibition status for the ECU (=all channels) for changing from COMM\_ NO\_COMMUNICATION to a higher Communication Mode. (See also ComM\_Limit

ChannelToNoComMode, same functionality but for a specific channels)

**[SWS\_ComM\_00801]** ⌈Configuration of ComM\_LimitECUToNoComMode: Configurable with ComMModeLimitationEnabled (see [ECUC\\_ComM\\_00560\)](#page-116-2) and

Std\_ReturnType ComM\_ReadInhibitCounter (

E\_NOT\_OK: Change of inhibition status for the ECU failed, e.g. Com MEcuGroupClassification disables the functionality (see ECUC\_Com

*Parameters* 

*Parameters* 

*Description*

*(inout)* None

*(out)* None

*Return value* Std\_-

*Available via* ComM.h

<span id="page-80-1"></span>**[SWS\_ComM\_00224]**⌈

*Service ID [hex]* 0x0d

*Parameters (in)* None

*(inout)* None

*Return value* Std\_Return-

*Available via* ComM.h

Type

user requests.

*Parameters* 

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

⌋(SRS\_ModeMgm\_09157)

**8.3.12 ComM\_ReadInhibitCounter**

*Service Name* ComM\_ReadInhibitCounter

)

ReturnType

M\_00563)

<span id="page-80-0"></span>ComMResetAfterForcingNoComm (see [ECUC\\_ComM\\_00558\)](#page-117-1).⌋()

uint16\* CounterValue

81 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

*Description* This function returns the amount of rejected COMM\_FULL\_COMMUNICATION

*Parameters (out)* CounterValue Amount of rejected COMM\_FULL\_COMMUNICATION user

E\_OK: Successfully returned Inhibition Counter E\_NOT\_OK: Return of Inhibition Counter failed

requests.

⌋(SRS\_ModeMgm\_09156)

<span id="page-81-2"></span>**[SWS\_ComM\_00108]**⌈

*Service ID [hex]* 0x0e

*Parameters (in)* None

*(inout)* None

*Parameters (out)* None

*Return value* Std\_Return-

*Available via* ComM.h

⌋(SRS\_ModeMgm\_09156)

<span id="page-81-3"></span>**[SWS\_ComM\_00552]**⌈

Type

Counter.

**8.3.14 ComM\_SetECUGroupClassification**

*Service Name* ComM\_SetECUGroupClassification

*Parameters* 

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

**8.3.13 ComM\_ResetInhibitCounter**

*Service Name* ComM\_ResetInhibitCounter

 void )

82 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

**[SWS\_ComM\_00802]** ⌈Configuration of ComM\_ReadInhibitCounter: Configurable with ComMModeLimitationEnabled (see [ECUC\\_ComM\\_00560\)](#page-116-2). Function will only be available if ComMModeLimitationEnabled (see [ECUC\\_ComM\\_00560\)](#page-116-2) is

Std\_ReturnType ComM\_ResetInhibitCounter (

E\_OK: Successfully reset of Inhibit COMM\_FULL\_

E\_NOT\_OK: Reset of Inhibit COMM\_FULL\_COMMUNICATION

COMMUNICATION Counter

*Description* This function resets the Inhibited COMM\_FULL\_COMMUNICATION request

**[SWS\_ComM\_00803]** ⌈Configuration of ComM\_ResetInhibitCounter: Configurable with ComMModeLimitationEnabled (see [ECUC\\_ComM\\_00560\)](#page-116-2). Function will only be available if ComMModeLimitationEnabled (see [ECUC\\_ComM\\_00560\)](#page-116-2) is

Counter failed

<span id="page-81-1"></span>enabled and ComMGlobalNvMBlockDescriptor is configured.⌋()

*Syntax* Std\_ReturnType ComM\_SetECUGroupClassification (

<span id="page-81-0"></span>enabled and ComMGlobalNvMBlockDescriptor is configured.⌋()

E\_OK: Successfully change the ECU Group Classification

E\_NOT\_OK: Change of the ECU Group Classification Status

ComM\_InhibitionStatusType Status

*Parameters (in)* Status See ComM\_InhibitionStatusType

Status

failed

void ComM\_GetVersionInfo (

*Parameters (out)* Versioninfo See Std\_VersionInfoType

Std\_VersionInfoType\* Versioninfo

*Description* Changes the ECU Group Classification status (see chapter 10.2.2)

)

*Service ID [hex]* 0x0f

*(inout)* None

*Parameters (out)* None

*Return value* Std\_Return-

*Available via* ComM.h

**8.3.15 ComM\_GetVersionInfo**

*Service Name* ComM\_GetVersionInfo

)

<span id="page-82-1"></span>**[SWS\_ComM\_00370]**⌈

*Service ID [hex]* 0x10

*Parameters (in)* None

*Parameters (inout)* None

*Return value* None

*Available via* ComM.h

⌋(SRS\_BSW\_00407)

*Sync/Async* Synchronous

*Reentrancy* Reentrant

Type

*Parameters* 

<span id="page-82-0"></span>⌋()

*Syntax*

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

83 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

*Description* This function returns the published information (for details refer to table 10.3)

<span id="page-83-0"></span>**8.4 Callback notifications**

**8.4.1 AUTOSAR Network Management Interface**

**8.4.1.1 ComM\_Nm\_NetworkStartIndication**

*Service Name* ComM\_Nm\_NetworkStartIndication

compile time.⌋()

<span id="page-83-2"></span>**[SWS\_ComM\_00383]**⌈

*[hex]* 0x15

)

*Sync/Async* Asynchronous

*Reentrancy* Reentrant

*(inout)* None

*(out)* None

*Return value* None

*Available via* ComM\_Nm.h

<span id="page-83-1"></span>correctly.

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

⌋()

84 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

*Description* Indication that a NM-message has been received in the Bus Sleep Mode, what

indicates that some nodes in the network have already entered the Network Mode.

[SWS\_ComM\_00620] ⌈All the provided indication functions shall be implemented pre-

*Note:* All functions in this chapter requires that the ComM module is initialized

void ComM\_Nm\_NetworkStartIndication (

NetworkHandleType Channel

*(in)* Channel See NetworkHandleType

**8.4.1.2 ComM\_Nm\_NetworkMode**

*Service Name* ComM\_Nm\_NetworkMode

)

void ComM\_Nm\_NetworkMode ( NetworkHandleType Channel

*Description* Notification that the network management has entered Network Mode.

void ComM\_Nm\_PrepareBusSleepMode (

NetworkHandleType Channel

*(in)* Channel Channel

*Parameters (in)* Channel Channel

<span id="page-84-0"></span>**[SWS\_ComM\_00390]**⌈

*Service ID [hex]* 0x18

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

<span id="page-84-1"></span>**[SWS\_ComM\_00391]**⌈

*[hex]* 0x19

*Available via* ComM\_Nm.h

)

*Sync/Async* Asynchronous

*Reentrancy* Reentrant

*(inout)* None

*(out)* None

*Return value* None

*Available via* ComM\_Nm.h

**8.4.1.3 ComM\_Nm\_PrepareBusSleepMode**

*Service Name* ComM\_Nm\_PrepareBusSleepMode

*Sync/Async* Asynchronous

*Reentrancy* Reentrant

*Syntax*

⌋()

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

85 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

*Description* Notification that the network management has entered Prepare Bus-Sleep Mode. Reentrancy: Reentrant (but not for the same NM-Channel)

⌋()

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

⌋()

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*[hex]* 0x1b

*[hex]* 0x1a

**8.4.1.4 ComM\_Nm\_BusSleepMode**

*Service Name* ComM\_Nm\_BusSleepMode

)

*Sync/Async* Asynchronous

*Reentrancy* Reentrant

*(inout)* None

*(out)* None

*Return value* None

*Available via* ComM\_Nm.h

<span id="page-85-0"></span>**[SWS\_ComM\_00792]**⌈

)

*Sync/Async* Asynchronous

*Reentrancy* Reentrant

*Parameters* None

void ComM\_Nm\_BusSleepMode ( NetworkHandleType Channel

*(in)* Channel Channel

bus-sleep mode.

**8.4.1.5 ComM\_Nm\_RestartIndication**

*Name* ComM\_Nm\_RestartIndication

void ComM\_Nm\_RestartIndication ( NetworkHandleType Channel

*(in)* Channel Channel

<span id="page-85-1"></span>**[SWS\_ComM\_00392]**⌈

86 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

Notification that the network management has entered Bus-Sleep Mode. This callback function should perform a transition of the hardware and transceiver to

If NmIf has started to shut down the coordinated busses, AND not all coordinated busses have indicated bus sleep state, AND on at least on one of the coordinated busses NM is restarted, THEN the NM Interface shall call the callback function Com M\_Nm\_RestartIndication with the nmNetworkHandle of the channels which have

*(inout)*

*Parameters* 

*Description*

⌋()

*Syntax*

⌋()

*Syntax*

*(out)* None

*Return value* None

*Available via* ComM\_Nm.h

<span id="page-86-1"></span>**[SWS\_ComM\_00873]**⌈

*Service ID [hex]* 0x1f

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

<span id="page-86-2"></span>**[SWS\_ComM\_00874]**⌈

*Available via* ComM\_Dcm.h

**8.4.2.2 ComM\_DCM\_InactiveDiagnostic**

)

*Service Name* ComM\_DCM\_InactiveDiagnostic

**8.4.2.1 ComM\_DCM\_ActiveDiagnostic**

*Service Name* ComM\_DCM\_ActiveDiagnostic

)

already indicated bus sleep state.

<span id="page-86-0"></span>**8.4.2 AUTOSAR Diagnostic Communication Manager Interface**

void ComM\_DCM\_ActiveDiagnostic ( NetworkHandleType Channel

*Parameters (in)* Channel Channel needed for Diagnostic communication

*Description* Indication of active diagnostic by the DCM.

87 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

void ComM\_DCM\_InactiveDiagnostic (

NetworkHandleType Channel

*Service ID [hex]* 0x20

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

<span id="page-87-1"></span>**[SWS\_ComM\_00275]**⌈

*Service ID [hex]* 0x2a

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

**[SWS\_ComM\_91001]**⌈

*Available via* ComM\_EcuM.h

**8.4.3.2 ComM\_EcuM\_PNCWakeUpIndication**

*Service Name* ComM\_EcuM\_PNCWakeUpIndication

*Syntax* void ComM\_EcuM\_PNCWakeUpIndication (

*Sync/Async* Synchronous

*Reentrancy* Reentrant

<span id="page-87-0"></span>⌋()

*Syntax*

⌋()

*Available via* ComM\_Dcm.h

*Sync/Async* Synchronous

*Parameters (in)* Channel Channel no longer needed for Diagnostic communication

void ComM\_EcuM\_WakeUpIndication (

NetworkHandleType Channel

*Description* Indication of inactive diagnostic by the DCM.

**8.4.3 AUTOSAR ECU State Manager Interface**

*Service Name* ComM\_EcuM\_WakeUpIndication

)

*Parameters (in)* Channel Channel

*Description* Notification of a wake up on the corresponding channel.

**8.4.3.1 ComM\_EcuM\_WakeUpIndication**

*Reentrancy* Reentrant

88 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

PNCHandleType PNCid

*Parameters (in)* PNCid Identifier of the partial network cluster

*Description* Notification of a wake up on the corresponding partial network cluster.

<span id="page-88-0"></span>**8.4.4 AUTOSAR ECU State Manager and Basic Software Mode Manager** 

void ComM\_CommunicationAllowed ( NetworkHandleType Channel,

)

*Service ID [hex]* 0x37

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

**Interface**

<span id="page-88-1"></span>**[SWS\_ComM\_00871]**⌈

*Service ID [hex]* 0x35

*(inout)* None

*Parameters (out)* None

*Return value* None

*Parameters (in)*

*Parameters* 

*Sync/Async* Asynchronous

*Reentrancy* Non Reentrant

⌋()

*Syntax*

*Available via* ComM\_EcuM.h

**8.4.4.1 ComM\_CommunicationAllowed**

*Service Name* ComM\_CommunicationAllowed

)

boolean Allowed

Channel Channel

Flex is used: BswM

allowed

*Sync/Async* Synchronous

*Reentrancy* Reentrant

89 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

*Description* EcuM or BswM shall indicate to ComM when communication is allowed. If EcuM/

Allowed TRUE: Communication is allowed FALSE: Communication is not

*Available via* ComM\_BswM.h

<span id="page-89-0"></span>**8.4.5 Bus State Manager Interface**

)

*Sync/Async* Asynchronous

*Reentrancy* Reentrant

**8.4.5.1 ComM\_BusSM\_ModeIndication**

*Service Name* ComM\_BusSM\_ModeIndication

void ComM\_BusSM\_ModeIndication ( NetworkHandleType Channel, ComM\_ModeType ComMode

Channel See NetworkHandleType

ComMode See ComM\_ModeType

*Description* Indication of the actual bus mode by the corresponding Bus State Manager. ComM

shall propagate the indicated state to the users with means of the RTE and BswM.

⌋()

**[SWS\_ComM\_00675]**⌈

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* None

*Available via* ComM.h

**[SWS\_ComM\_91000]**⌈

*Service ID [hex]* 0x34

*Sync/Async* Synchronous

*Reentrancy* Reentrant

**8.4.5.2 ComM\_BusSM\_BusSleepMode**

)

*Service Name* ComM\_BusSM\_BusSleepMode

*(in)*

⌋()

*Syntax*

*[hex]* 0x33

90 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

void ComM\_BusSM\_BusSleepMode ( NetworkHandleType Channel

Notification of the corresponding Bus State Manager that the actual bus mode is

*Parameters (in)* Channel Identification of the channel

Only applicable for LIN slave nodes.

Bus-Sleep.

*Parameters* 

*Description*

<span id="page-90-0"></span>⌋()

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

⌋()

*[hex]* 0x36

*(in)* None

*(inout)* None

*(out)* None

*Return value* None

*Available via* ComM\_Com.h

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*(inout)* None

*Parameters (out)* None

*Return value* None

*Available via* ComM.h

**8.4.6 COM Interface**

**[SWS\_ComM\_00819]**⌈

*Name* ComM\_COMCbk\_<sn>

 void )

void ComM\_COMCbk\_<sn> (

corresponding PN State machine.

91 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

This callback is called when the EIRA or ERA was updated in COM. The call only informs the ComM about ERA and EIRA changes. The actual handling is done in the next call to ComM\_MainFunction\_<ComMChannel.ShortName> with changing the

These functions are directly called by Basic Software Scheduler. The following functions shall have no return value and no parameter. All functions shall be non

void ComM\_MainFunction\_<ComMChannel.ShortName> (

**[SWS\_ComM\_00818]** ⌈**Channel.ShortName shall be used to configure** ComM\_MainFunction\_<ComMChannel.ShortName> **(see section 10.2.2) .**⌋**()**

*Note:* ComMChannel.ShortName is the short name of the ComMChannel container that will be managed by the ComM\_MainFunction\_<ComMChannel.ShortName>

In this chapter all interfaces required from other modules are shown. An overview of

This chapter defines all interfaces which are required to fulfil the core functionality of

This function shall perform the processing of the AUTOSAR ComM activities that are not directly initiated by the calls e.g. from the RTE. There shall be one dedicated

<span id="page-91-0"></span>**8.5 Scheduled functions**

**8.5.1 ComM\_MainFunction**

 void )

*Name* ComM\_MainFunction\_<ComMChannel.ShortName>

Main Function for each channel of ComM. Precondition: ComM shall be initialized

**[SWS\_ComM\_00429]**⌈

<span id="page-91-1"></span>reentrant.

*Service* 

*Syntax*

*Service ID* 

*Description*

<span id="page-91-2"></span>function

the module.

*[hex]* 0x60

*Available via* SchM\_ComM.h

**8.6 Expected interfaces**

**8.6.1 Mandatory Interfaces**

<span id="page-91-4"></span>**[SWS\_ComM\_00828]** ⌈

<span id="page-91-3"></span>the required interfaces is shown in Figure [1.](#page-16-5)

*API function Header File Description*

Nm\_PassiveStartUp Nm This function calls the

⌋(SRS\_BSW\_00373)

92 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

<BusNm>\_PassiveStartUp function (e.g. CanNm\_PassiveStartUp function is called

if channel is configured as CAN).

<BusNm>\_NetworkRequest (e.g.

if channel is configured as CAN).

ComM mode change to COMM\_NO\_COMMUNICATION.

ComM mode change to

ComM mode change to

Rte Indicate COMM\_NO\_COMMUNICATION

mode to RTE

mode to RTE

mode to RTE

State Manager.

COMM\_SILENT\_COMMUNICATION.

COMM\_FULL\_COMMUNICATION.

communication mode from the <Bus>

mode from the <Bus> State Manager.

Rte Indicate COMM\_SILENT\_COMMUNICATION

Rte Indicate COMM\_FULL\_COMMUNICATION

as CAN).

CanNm\_NetworkRequest function is called

<BusNm>\_NetworkRelease bus specific function (e.g. CanNm\_NetworkRelease function is called if channel is configured

Nm\_NetworkRequest Nm This function calls the

Nm\_NetworkRelease Nm This function calls the

Rte\_Ports\_UserMode\_P()[n].Switch\_currentMode(RT E\_MODE\_ComMMode\_COMM\_NO\_COMMUNICATI

Rte\_Ports\_UserMode\_P()[n].Switch\_currentMode(RT E\_MODE\_ComMMode\_COMM\_SILENT\_COMMUNI

Rte\_Ports\_UserMode\_P()[n].Switch\_currentMode(RT E\_MODE\_ComMMode\_COMM\_FULL\_COMMUNICA

<span id="page-92-0"></span>**8.6.1.1 AUTOSAR NVRAM Manager module**

data shall be read and stored

**8.6.1.2 AUTOSAR Bus State Manager**

ON)

CATION)

TION)

⌋ ()

Dcm\_ComM\_NoComModeEntered Dcm This call informs the Dcm module about a

Dcm\_ComM\_SilentComModeEntered Dcm This call informs the Dcm module about a

Dcm\_ComM\_FullComModeEntered Dcm This call informs the Dcm module about a

BswM\_ComM\_CurrentMode BswM Indicate Communication Mode to BswM NvM\_ReadBlock NvM NVRAM manager API for Read block NvM\_WriteBlock NvM NVRAM manager API for Write block NvM\_GetErrorStatus NvM NVRAM manager API for Get status

<BusSM>\_RequestComMode <BusSM> Function to request a communication

[**SWS\_ComM\_00103]** ⌈ The ComM module shall use the corresponding standardized services of the NVRAM Manager module (see [SWS\\_ComM\\_00828\)](#page-91-4) for storing and reading non-volatile configuration data ComMNoWakeup (see [ECUC\\_ComM\\_00569\)](#page-125-1), ComMEcuGroupClassification (see [ECUC\\_ComM\\_00563\)](#page-115-1), inhibition status

*Comment:* See [SWS\\_ComM\\_00864](#page-72-1) and [SWS\\_ComM\\_00865](#page-73-3) when configuration

(see [SWS\\_ComM\\_00157\)](#page-52-4) and the Inhibit counter (see [SWS\\_ComM\\_00140\)](#page-56-4).⌋ ()

For details refer to the AUTOSAR NVRAM Manager module Specification [7].

<BusSM>\_GetCurrentComMode <BusSM> Function to query the actual

93 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

**[SWS\_ComM\_00962]**⌈ The prefix for the StateManager APIs ("<BusSm>") shall be CanSM, LinSM, FrSM, EthSM if the Parameter ComMBusType is

COMM\_BUS\_TYPE\_CAN, COMM\_BUS\_TYPE\_LIN, COMM\_BUS\_TYPE\_FR or

**[SWS\_ComM\_00957]**⌈ If ComMBusType = "COMM\_BUS\_TYPE\_CDD" the API prefix ("<BusSm>") shall be configured in the Parameter "ComMCDDBusPrefix".⌋ ()

**[SWS\_ComM\_00963]**⌈ The Communication Manager module shall use <BusSm>\_GetCurrentComMode() from the State Manager to query the current

**[SWS\_ComM\_00958]**⌈ The Communication Manager module shall use <BusSm>\_RequestComMode() from the State Manager to request a dedicated

When it is necessary to request a dedicated communication mode depends on the

For details of the functionality of the Bus State Manager modules refer to their

*Comment:* Those APIs can be called re-entrant, as long as different channel &

**[SWS\_ComM\_00261]** ⌈ The ComM module shall use the corresponding functions to synchronize the bus start-up and shutdown of the Network Management (see

**[SWS\_ComM\_00266]** ⌈The ComM module shall use the corresponding functions provided by DCM (see [SWS\\_ComM\\_00828\)](#page-91-4) to control the communication

*Comment*: DCM provides no functions to start/stop transmission and reception. DCM ensures to control communication according the indicated Communication Manager

current status of each instance of the channel state machine (see above).

COMM\_BUS\_TYPE\_ETH accordingly.⌋ ()

communication mode if necessary.⌋ ()

communication mode.⌋ ()

Specification [\[23\]](#page-13-0), [\[24\]](#page-13-1), [\[25\]](#page-13-2), [\[28\]](#page-13-3).

capabilities of the DCM module.⌋()

**8.6.1.3 AUTOSAR Network Management Interface**

For details refer to the AUTOSAR NM Interface Specification [9].⌋ ()

**8.6.1.4 AUTOSAR Diagnostic Communication Manager Module**

For details refer to the AUTOSAR DCM Specification [11].

controller numbers are used.

[SWS\\_ComM\\_00828\)](#page-91-4).

Module states.

94 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

**[SWS\_ComM\_00091]** ⌈The ComM module shall use the corresponding function provided by RTE to indicate modes to the users. There shall be one indication per user. Fan-out in case of a mode indication related to more than one user shall be

<span id="page-93-0"></span>**8.6.1.5 AUTOSAR RTE interface provided by RTE to ComM for the SW-C**

done by the Communication Manager Module.⌋(SRS\_ModeMgm\_09085)

**[SWS\_ComM\_00663]** ⌈If more than one channel is linked to one user request and the modes of the channels are different, the ComM module shall indicate the lowest

<span id="page-94-1"></span>**[SWS\_ComM\_00662]** ⌈The sequence of users shall start with user 0 up to user N

*Rationale for* [SWS\\_ComM\\_00662:](#page-94-1) It shall be possible to use the port based API also

**[SWS\_ComM\_00778]** ⌈The ComM module shall explicitly indicate changes in modes to each individual user, to which a SW-C is connected. The ComM module shall do

*Comment*: There is one such port per configured user to which a SW-C is connected. For users not used by SW-Cs (e.g. the users created due to [ECUC\\_ComM\\_00840\)](#page-115-0)

*Implementation Hint:* An implementation of the ComM module could use any of the normal RTE-mechanisms to signal changes in the mode to the users. Given the specific configurability of the Communication Manager Module, using the RTE "Indirect API" seems most appropriate. This works as follows (consult the RTE

An implementation of the Communication Manager Module can use the "Rte\_Ports"

/\* Return an array of all ports that provide the interface ComM\_CurrentMode. Because of the specific naming conventions chosen, the element n in this array of ports will reference to the port UM<nnn>. For

The number of such userModePorts can be obtained through the call Rte\_NPorts\_ComM\_CurrentMode\_P**()**. This value corresponds to the size of the

To signal that a user n is in a new mode, the Communication Manager Module

For details refer to the AUTOSAR RTE specification [8] and AUTOSAR Services

and the name of the mode ports shall be UM000, UM001, ... UM<N>.⌋()

*Comment*: Within the array of ports, the ports are named alphabetically.

this by calling the right API on the RTE through the ports "UMnnn".⌋()

API to obtain an array of the "UMnnn" ports at run-time:

userModePorts = Rte\_Ports\_ComM\_CurrentMode\_P();

example userModePorts[1] will be a handle on port UM001 \*/

should: userModePorts[n].Switch\_currentMode(newMode)

mode to the user.⌋()

to address specific users directly.

no mode port will be created.

specification for details).

COMM\_USER\_LIST array.

Mode Management specification [21].

<span id="page-94-0"></span>**8.6.1.6 Basic Software Mode Manager (BswM)**

95 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

current mode of the PNC.

specified by SignalDataPtr.

signal identified by SignalId to the location

signal object identified by SignalId with the signal referenced by the SignalDataPtr

shutdown.

parameter.

**[SWS\_ComM\_00861]** ⌈ The ComM module shall use the corresponding function provided by BswM to report the states of Communication Manager Module channels

This chapter defines all interfaces which are required to fulfill an optional functionality

BswM\_ComM\_CurrentPNCMode BswM\_ComM.h Function called by ComM to indicate the

Com\_ReceiveSignal Com.h Com\_ReceiveSignal copies the data of the

Com\_SendSignal Com.h The service Com\_SendSignal updates the

The Communication Manager module shall use Det\_ReportError from the Default

BswM\_ComM\_InitiateReset BswM\_ComM.h Function called by ComM to signal a

For details refer to AUTOSAR Basic Software Mode Manager module [\[29\] .](#page-13-4)

*API function Header File Description*

<span id="page-95-1"></span>Error Tracer Module to report development errors.

(see [SWS\\_ComM\\_00828\)](#page-91-4).⌋ ()

<span id="page-95-0"></span>**8.6.2 Optional Interfaces**

<span id="page-95-4"></span>**[SWS\_ComM\_00829]** ⌈

**8.6.2.1 AUTOSAR DET**

**8.6.3 Configurable Interfaces**

**8.7 Service Interfaces**

**[SWS\_ComM\_00904]**⌈

*Comment*

*IsService* true

<span id="page-95-3"></span>**8.7.1 Sender-Receiver-interfaces**

<span id="page-95-5"></span>**8.7.1.1 ComM\_CurrentChannelRequest**

PER\_CHANNEL

*Name* ComM\_CurrentChannelRequest\_{channel\_name}

of the module.

⌋ ()

<span id="page-95-2"></span>None.

96 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

Array of ComMUserIdentifier, that currently hold FULL\_COM requests for this channel. The size of the attribute fullComRequestors.handleArray is NUM\_COMM\_USER\_

{ecuc(ComM/ComMConfigSet/ComMChannel/ComMFullCommRequestNotification

channel\_name = {ecuc(ComM/ComMConfigSet/ComMChannel.SHORT-NAME)}

*Type* ComM\_UserHandleArrayType\_{channel\_name}

MChannel.SHORT-NAME)}

*Variation* channel\_name = {ecuc(ComM/ComMConfigSet/Com

*Comment* A SW-C playing the role of a "Mode Manager" can use this interface to configure the

*Variation* {ecuc(ComM/ComMGeneral.ComMModeLimitationEnabled)} == true

1 E\_NOT\_OK Operation failed

*Direction* OUT

*Comment* --

*Variation* --

COMMUNICATION to a higher Communication Mode.

E\_NOT\_OK

*Comment* returns the inhibition status of a channel

Status

0 E\_OK Operation successful

Communication Manager Module to inhibit communication mode for a given channel.

*Type* ComM\_InhibitionStatusType

*Variation*

*Data Elements*

<span id="page-96-0"></span>⌋()

Enabled)} == true

fullComRequestors

**8.7.2 Client-Server-interfaces**

**[SWS\_ComM\_00743]**⌈

*IsService* true

*Possible Errors*

*Parameters*

*Comment*

<span id="page-96-1"></span>**8.7.2.1 ComM\_ChannelLimitation**

*Name* ComM\_ChannelLimitation

*Operation* GetInhibitionStatus

*Variation* --

*Possible Errors* E\_OK

*Operation* LimitChannelToNoComMode

97 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

Changes the inhibition status for the channel for changing from COMM\_NO\_

(See also ComM\_LimitECUToNoComMode, same functionality but for all channels)

*Comment* FALSE: Limit channel to COMM\_NO\_COMMUNICATION disabled

A SW-C playing the role of a "Mode Manager" can use this interface to configure the Communication Manager Module to take precautions against awakening other ECU's

*Type* ComM\_InhibitionStatusType

TRUE: Limit channel to COMM\_NO\_COMMUNICATION enabled

*Variation* --

Status

E\_OK E\_NOT\_OK

<span id="page-97-0"></span>**8.7.2.2 ComM\_ChannelWakeup**

*Name* ComM\_ChannelWakeup

**[SWS\_ComM\_00742]**⌈

*Type* boolean

*Direction* IN

*Variation* --

by starting the communication.

*Operation* GetInhibitionStatus

*Variation* --

*Possible Errors* E\_OK

*Operation* PreventWakeUp

*Variation* {ecuc(ComM/ComMGeneral.ComMWakeupInhibitionEnabled)} == true

1 E\_NOT\_OK Operation failed

*Comment* returns the inhibition status of a channel

Status

0 E\_OK Operation successful

*Direction* OUT

*Comment* --

*Variation* --

E\_NOT\_OK

*Parameters*

*Possible Errors*

*Comment*

*Possible Errors*

*Parameters*

*IsService* true

⌋()

98 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

*Comment* Changes the inhibition status COMM\_NO\_WAKEUP for the corresponding

channel.

Status

E\_OK E\_NOT\_OK

<span id="page-98-0"></span>**8.7.2.3 ComM\_ECUModeLimitation**

*Name* ComM\_ECUModeLimitation

*Operation* LimitECUToNoComMode

channels)

Status

E\_OK E\_NOT\_OK

*Type* boolean

*Direction* IN

*Variation* --

the behavior of the entire ECU.

**[SWS\_ComM\_00741]**⌈

*IsService* true

*Possible Errors*

*Comment*

*Parameters*

*Possible Errors*

*Variation* --

*Type* boolean

*Comment* A SW-C which plays the role of a "Mode Manager" can use this interface to change

Changes the inhibition status for the ECU (=all channels) for changing from COMM\_

(See also ComM\_LimitChannelToNoComMode, same functionality but for a specific

*Comment* FALSE: Limit ECU to COMM\_NO\_COMMUNICATION disabled

TRUE: Limit ECU to COMM\_NO\_COMMUNICATION enabled

*Direction* IN

*Comment* --

*Variation* --

*Variation* {ecuc(ComM/ComMGeneral.ComMModeLimitationEnabled)} == true

1 E\_NOT\_OK Operation failed

0 E\_OK Operation successful

NO\_COMMUNICATION to a higher Communication Mode.

*Variation* --

*Parameters*

*Possible Errors*

⌋()

99 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

*Operation* ReadInhibitCounter

CounterValue

E\_NOT\_OK

E\_NOT\_OK

*Operation* SetECUGroupClassification

*Operation* ResetInhibitCounter

*Parameters*

*Possible Errors* E\_OK

*Possible Errors* E\_OK

*Variation* --

*Possible Errors* E\_OK

<span id="page-99-0"></span>**8.7.2.4 ComM\_UserRequest**

*Name* ComM\_UserRequest

**[SWS\_ComM\_01000]**⌈

*Parameters*

⌋()

*Comment*

*Comment* returns the value of the 'inhibited full communication request counter'

*Variation* {ecuc(ComM/ComMGeneral.ComMGlobalNvMBlockDescriptor)} != NULL

*Type* uint16

*Direction* OUT

*Comment* --

*Variation* --

*Variation* {ecuc(ComM/ComMGeneral.ComMGlobalNvMBlockDescriptor)} != NULL

*Type* ComM\_InhibitionStatusType

*Comment* reset the "inhibited full communication request counter"

*Comment* changes the ECU group classification status

*Direction* IN

*Comment* --

*Variation* --

E\_NOT\_OK

Status

100 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

A SW-C that wants to explicitly direct the local Communication Manager Module of the ECU towards a certain state requires the client-server interface ComM\_UserRequest. Through this interface the SW-C can set the desired state of all communication channels that are relevant for that component to "No Communication" or "Full

Communication".

*Operation* GetCurrentComMode

ComMode

E\_NOT\_OK

ComMode

E\_NOT\_OK

*Operation* GetRequestedComMode

0 E\_OK Operation successful

*Comment* Returns the current Communication Manager Module mode for the SW-C

*Type* ComM\_ModeType

*Comment* Returns the current Communication Manager Module mode for the SW-C

*Type* ComM\_ModeType

*Direction* OUT

*Comment* --

*Variation* --

*Direction* OUT

*Comment* --

*Variation* --

<sup>2</sup> E\_MODE\_LIMITATION ComMMode cannot be granted because of Com MMode inhibition

1 E\_NOT\_OK Operation failed

*IsService* true

*Variation* --

*Possible Errors* E\_OK

*Variation* --

*Possible Errors* E\_OK

*Variation* --

*Parameters*

*Operation* GetMaxComMode

*Parameters*

*Variation* --

*Possible Errors*

101 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

*Comment* Returns that last Communication Manager Module Mode requested by the SW-C

102 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

*Comment* A SW-C that wants to get informed about its current Communication Manager Module

Mode requires the ModeSwitchInterface ComM\_CurrentMode.

*Group* currentMode ComMMode

*Parameters*

*Possible Errors* E\_OK

*Variation* --

*Parameters*

*Possible Errors*

<span id="page-101-0"></span>⌋()

*Operation* RequestComMode

ComMode

E\_NOT\_OK

ComMode

E\_OK E\_NOT\_OK

**8.7.3 Mode-Switch-Interfaces**

<span id="page-101-1"></span>**8.7.3.1 ComM\_CurrentMode**

*Name* ComM\_CurrentMode

**[SWS\_ComM\_01001]**⌈

*IsService* true

*Variation* --

*Mode*

⌋()

*Type* ComM\_ModeType

*Comment* The SW-C requests that all communication channels it needs are in the provided

*Type* ComM\_ModeType

*Direction* OUT

*Comment* --

*Variation* --

Communication Manager Module mode

*Direction* IN

*Comment* --

*Variation* --

E\_MODE\_LIMITATION

<span id="page-102-0"></span>**8.7.4 Implementation Data Types**

**[SWS\_ComM\_00669]**⌈

*Kind* Bitfield

*from* uint8

*Derived* 

*Elements*

*Description*

*Available* 

⌋()

*Variation* --

*Kind* Type

*from* uint8

*Derived* 

*Range*

*Variation* --

*Available* 

*via* Rte\_ComM\_Type.h

**8.7.4.2 ComM\_ModeType [SWS\_ComM\_00672]**⌈

*Name* ComM\_ModeType

COMM\_NO\_

COMM\_SILENT\_

COMM\_FULL\_

*via* Rte\_ComM\_Type.h

COMMUNICATION <sup>0</sup>

COMMUNICATION <sup>1</sup>

COMMUNICATION <sup>2</sup>

**8.7.4.1 ComM\_InhibitionStatusType**

*Name* ComM\_InhibitionStatusType

bit WakeupInhibition

Inhibition status of ComM.

COMMUNICATION mode active

*Kind Name Mask Description*

Defines whether a mode inhibition is active or not.

bit LimitedToNoCom 0x02 Bit 1: Limit to COMM\_NO\_

e.g. status=00000011 -> Wake up inhibition and limitation to COMM\_NO\_

Active 0x01 Bit 0 (LSB): Wake Up inhibition active

COMMUNICATION mode

ComM state machine is in "No Communication" mode. Configured channel shall have no transmission or

ComM state machine is in "Full Communication" mode. Configured channel shall have both transmission and

ComM state machine is in "Silent Communication" mode. Configured channel shall have only reception

capability, no transmission capability.

103 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

*Description* Current mode of the Communication Manager (main state of the state machine).

reception capability.

reception capability.

Handle to identify a user. For each user, a unique value must be defined at system generation time. Maximum number of users is 255. Legal user IDs are in the range 0 .. 254; user ID 255 is reserved and shall have the symbolic representation COMM\_

⌋()

**8.7.4.3 ComM\_UserHandleType**

*Name* ComM\_UserHandleType

*via* Rte\_ComM\_Type.h

**[SWS\_ComM\_00906]**⌈

*Kind* Structure

<span id="page-103-0"></span>**8.7.4.4 ComM\_UserHandleArrayType**

numberOfRequesters

*Type* uint8

*Comment* --

*Comment* --

**8.7.4.5 ComM\_UserHandleSubArrayType**

handleArray

*via* Rte\_ComM\_Type.h

**[SWS\_ComM\_01005]**⌈

*Name* ComM\_UserHandleArrayType\_{channel\_name}

NOT\_USED\_USER\_ID.

**[SWS\_ComM\_00670]**⌈

*Kind* Type

*from* uint8

*Derived* 

*Description*

*Available* 

*Elements*

*Description*

*Available* 

⌋()

⌋()

*Variation* --

104 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

*Type* ComM\_UserHandleSubArrayType\_{channel\_name}

*Variation* channel\_name = {ecuc(ComM/ComMConfigSet/Com MChannel.SHORT-NAME)}

LIMIT=0, UPPER-LIMIT= MAX\_CHANNEL\_REQUESTER }

*Variation* channel\_name = {ecuc(ComM/ComMConfigSet/ComMChannel.SHORT-NAME)}

numberOfRequesters contains the number of valid user handle entries in the "handle Array" member. If no user keeps the channel requested, this is zero {LOWER-

*Name* ComM\_UserHandleSubArrayType\_{channel\_name}

Elements

*via* Rte\_ComM\_Type.h

*Name* CL\_{channel\_name}

*Kind* Provided

*Description* --

*Port Defined Argument* 

**8.7.5.2 ComM\_CR [SWS\_ComM\_01007]**⌈

*Description* --

**8.7.5.3 ComM\_CW [SWS\_ComM\_01008]**⌈

*Variation*

⌋()

*Name* CR\_{channel\_name}

Enabled)} == true

*Value(s)*

⌋()

*Description*

*Available* 

**8.7.5 Ports**

**8.7.5.1 ComM\_CL [SWS\_ComM\_01006]**⌈

<span id="page-104-0"></span>⌋()

*Kind* Array *Element type* ComM\_UserHandleType

*Size* COUNT{ecuc(ComM/ComMConfigSet/ComMChannel/ComMUserPerChannel)}

*Variation* channel\_name = {ecuc(ComM/ComMConfigSet/ComMChannel.SHORT-NAME)}

*Type* NetworkHandleType

*Variation* {ecuc(ComM/ComMGeneral.ComMModeLimitationEnabled)} == true

*Kind* ProvidedPort *Interface* ComM\_CurrentChannelRequest\_{channel\_name}

{ecuc(ComM/ComMConfigSet/ComMChannel/ComMFullCommRequestNotification

channel\_name = {ecuc(ComM/ComMConfigSet/ComMChannel.SHORT-NAME)}

MChannelId.value)}

This element contains the user handles of the users which keep the channel requested (if any), starting in its first entries. The size of the array MAX\_CHANNEL\_ REQUESTERS is the maximum of the number of users requesting a channel.

Port *Interface* ComM\_ChannelLimitation

*Value* {ecuc(ComM/ComMConfigSet/ComMChannel/Com

channel\_name = {ecuc(ComM/ComMConfigSet/ComMChannel)}

105 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

Port *Interface* ComM\_ChannelWakeup

*Value* {ecuc(ComM/ComMConfigSet/ComMChannel/Com

channel\_name = {ecuc(ComM/ComMConfigSet/ComMChannel)}

*Type* NetworkHandleType

*Kind* ProvidedPort *Interface* ComM\_ECUModeLimitation

*Variation* {ecuc(ComM/ComMGeneral.ComMModeLimitationEnabled)} == true

*Kind* ProvidedPort *Interface* ComM\_CurrentMode

*Variation* user\_name = {ecuc(ComM/ComMConfigSet/ComMUser.SHORT-NAME)}

MChannelId.value)}

*Variation* {ecuc(ComM/ComMGeneral.ComMWakeupInhibitionEnabled)} == true

*Name* CW\_{channel\_name}

*Kind* Provided

**8.7.5.4 ComM\_modeLimitation**

*Name* modeLimitation

*Name* UM\_{user\_name}

*Name* UR\_{user\_name}

*Kind* Provided

*Description* --

*Port Defined Argument* 

*Value(s)*

*Description* --

*Port Defined Argument* 

**[SWS\_ComM\_01009]**⌈

*Description* --

**8.7.5.5 ComM\_UM [SWS\_ComM\_01010]**⌈

*Description* --

**8.7.5.6 ComM\_UR [SWS\_ComM\_01011]**⌈

*Value(s)*

⌋()

⌋()

⌋()

106 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

*Variation* user\_name = {ecuc(ComM/ComMConfigSet/ComMUser.SHORT-

NAME)}

*Type* ComM\_UserHandleType

Identifier.value)}

Port *Interface* ComM\_UserRequest

*Value* ecuc(ComM/ComMConfigSet/ComMUser/ComMUser

COMM\_FULL\_COMMUNICATION --

COMM\_NO\_COMMUNICATION --

COMM\_SILENT\_COMMUNICATION --

<span id="page-106-0"></span>⌋()

*Modes*

⌋()

**8.7.6 ModeDeclarationGroups**

*On transition value* --

*Description* --

*Name* ComMMode

*Kind* ModeDeclarationGroup

*Category* ALPHABETIC\_ORDER

*Initial mode* COMM\_NO\_COMMUNICATION

**8.7.6.1 ComMMode [SWS\_ComM\_01012]**⌈

107 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

«module» Nm

<span id="page-107-0"></span>**9 Sequence diagrams**

«module» ComM

Status: Proposed Description: Successful COMM\_FULL\_COMMUNICATION request to bus state manager and

alt NM variant [Active startup]

[Passive startup]

request to NM. Comment: - none -

<span id="page-107-1"></span>**9.1 Transmission and Reception start (CAN)**

=COMM\_FULL\_COMMUNICATION)

<span id="page-107-2"></span>**Figure 9: Starting transmission and reception on CAN**

[Figure 9](#page-107-2) shows the sequence for starting transmission and reception on CAN. The

COMM\_FULL\_COMMUNICATION

COMM\_FULL\_COMMUNICATION

CanSM\_RequestComMode(...)=E\_OK

behaviour is equal for LIN, FlexRay and Ethernet just with different API names.

Request

Std\_ReturnType:=CanSM\_RequestComMode(NetworkHandle,ComM\_Mode:

indication

ComM\_BusSM\_ModeIndication(Channel,ComMode:

=COMM\_FULL\_COMMUNICATION)

ComM\_Nm\_NetworkMode(...)

ComM\_Nm\_NetworkMode(Channel)

Nm\_PassiveStartUp(...)=E\_OK

Std\_ReturnType:=Nm\_PassiveStartUp(NetworkHandle)

Std\_ReturnType:=Nm\_NetworkRequest(NetworkHandle)

Nm\_NetworkRequest(...)=E\_OK

108 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

AUTOSAR CP R19-11

«module» Nm

<span id="page-108-0"></span>**9.2 Passive Wake-up (CAN)**

«module» Dcm

«module» EcuM

alt Passive start up [ECUM Wake up indication]

[EcuM PNC Wakeup indication]

[NM restart indication]

[NM Network Start Indication]

FlexRay and Ethernet just with different API names.

ComM\_EcuM\_PNCWakeUpIndication(PNCHandleType)

ComM\_EcuM\_WakeUpIndication(NetworkHandleType)

«module» Rte

Request

COMM\_FULL\_COMMUNICATION

alt NM Variant [Full/Passive]

[None/Light]

<span id="page-108-1"></span>**Figure 10: Reaction on a wake-up indicated by the ECU State Manager module**

109 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

[Figure 10](#page-108-1) shows the behaviour after a wake-up indicated by the ECU State Manager module, or the Nm module for a CAN channel. The behaviour is equal for LIN,

> «module» ComM

COMM\_NO\_COM\_NO\_PENDING\_REQUEST

COMM\_NO\_COM\_REQUEST\_PENDING

ComM\_Nm\_NetworkStartIndication(NetworkHandleType)

ComM\_Nm\_RestartIndication(NetworkHandleType)

ComM\_BusSM\_ModeIndication(Channel, ComMode:=COMM\_FULL\_COMMUNICATION)

ComMTMinFullComModeDuration

CanSM\_RequestComMode(NetworkHandle, ComM\_Mode:=COMM\_FULL\_COMMUNICATION)

CanSM\_RequestComMode(...)=E\_OK

Wait for CommunicationAllowed =

True

ComM\_Nm\_NetworkMode(...)

ComM\_Nm\_NetworkMode(Channel)

Start timer

Nm\_PassiveStartUp(...)=E\_OK

Nm\_PassiveStartUp(Std\_ReturnType, NetworkHandleType)

COMM\_FULL\_COM\_NETWORK\_REQUESTED

AUTOSAR CP R19-11

«module» Rte

Release last COMM\_FULL\_COMMUNICATION request

«module» VehicleModeManager

«module» BswM

COMM\_SILENT\_COMMUNICATION

CanSM\_RequestComMode(...)=E\_OK

CanSM\_RequestComMode(...)=E\_OK

Std\_ReturnType:=CanSM\_RequestComMode(NetworkHandle, ComM\_Mode:

[Rte\\_Ports\\_UserMode\\_P\(\)\[n\].Switch\\_currentMode\(RTE\\_MODE\\_ComModes\\_SILENT\\_COMMUNICATION\)](#page-110-1)

ComM\_BusSM\_ModeIndication(NetworkHandle, ComM\_Mode:

Std\_ReturnType:=CanSM\_RequestComMode(NetworkHandle, ComM\_Mode:

Rte\_Ports\_UserMode\_P()[n].Switch\_currentMode(RTE\_MODE\_ComModes\_NO\_COMMUNICATION)

=COMM\_NO\_COMMUNICATION)

=COMM\_NO\_COMMUNICATION)

Rte\_Ports\_UserMode\_P()[n].Switch\_currentMode

BswM\_ComM\_CurrentMode()

BswM\_ComM\_CurrentMode(Network, COMM\_NO\_COMMUNICATION)

=COMM\_SILENT\_COMMUNICATION)

Rte\_Ports\_UserMode\_P()[n].Switch\_currentMode

BswM\_ComM\_CurrentMode()

BswM\_ComM\_CurrentMode(Network, COMM\_SILENT\_COMMUNICATION)

<span id="page-109-0"></span>**9.3 Network shutdown (CAN)**

«module» ComM

[Forcing to COMM\_NO\_COMMUNICATION state]

alt Shutdown initiation

If EcuM - Flex is used:

BswM should use BswM\_ComM\_RequestMode() indications to know when ECU can be shutdown

Dcm\_ComM\_NoComModeEntered(uint8)

Dcm\_ComM\_NoComModeEntered()

Switch to

ComM\_Nm\_BusSleepMode()

ComM\_Nm\_BusSleepMode(Channel)

ComM\_Nm\_PrepareBusSleepMode(Channel)

ComM\_Nm\_PrepareBusSleepMode(...)

Switch to

Nm\_NetworkRelease(...)=E\_OK

Switch to

state()

Std\_ReturnType:=Nm\_NetworkRelease

(NetworkHandle)

COMM\_NO\_COMMUNICATION()

Dcm\_ComM\_SilentComModeEntered()

Dcm\_ComM\_SilentComModeEntered(uint8)

«module» Dcm

Std\_ReturnType:=ComM\_LimitChannelToNoComMode(Channel, Status:

ComM\_GetRequestedComMode(...)=E\_OK

ComM\_LimitChannelToNoComMode(...)=E\_OK

Nm

Std\_ReturnType:=ComM\_RequestComMode(User, ComMode:

[No user requests COMM\_FULL\_COMMUNICATION and no DCM ActiveDiagnostics]

=COMM\_NO\_COMMUNICATION)

=TRUE)

SUBS\_COMM\_READY\_SLEEP

COMM\_SILENT\_COMMUNICATION()

«module» EcuM

110 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

[Figure 11](#page-110-1) shows the possibilities to shutdown the CAN network. It can be either initiated if the last user releases his COMM\_FULL\_COMMUNICATION request or

Status: Proposed. Description: Release of network for CAN. Similar sequence for LIN, FlexRay and Ethernet Comments: - none -

AUTOSAR CP R19-11

«module» Rte

Release last COMM\_FULL\_COMMUNICATION request

«module» VehicleModeManager

«module» BswM

ComM\_LimitChannelToNoComMode(…) (see [SWS\\_ComM\\_00163\)](#page-78-3) is called. The

COMM\_SILENT\_COMMUNICATION

CanSM\_RequestComMode(...)=E\_OK

CanSM\_RequestComMode(...)=E\_OK

Std\_ReturnType:=CanSM\_RequestComMode(NetworkHandle, ComM\_Mode:

Rte\_Ports\_UserMode\_P()[n].Switch\_currentMode(RTE\_MODE\_ComModes\_SILENT\_COMMUNICATION)

ComM\_BusSM\_ModeIndication(NetworkHandle, ComM\_Mode:

Std\_ReturnType:=CanSM\_RequestComMode(NetworkHandle, ComM\_Mode:

Rte\_Ports\_UserMode\_P()[n].Switch\_currentMode(RTE\_MODE\_ComModes\_NO\_COMMUNICATION)

=COMM\_NO\_COMMUNICATION)

=COMM\_NO\_COMMUNICATION)

Rte\_Ports\_UserMode\_P()[n].Switch\_currentMode

BswM\_ComM\_CurrentMode()

BswM\_ComM\_CurrentMode(Network, COMM\_NO\_COMMUNICATION)

=COMM\_SILENT\_COMMUNICATION)

Rte\_Ports\_UserMode\_P()[n].Switch\_currentMode

BswM\_ComM\_CurrentMode()

BswM\_ComM\_CurrentMode(Network, COMM\_SILENT\_COMMUNICATION)

behaviour is equal for LIN, FlexRay and Ethernet just with different API names.

Std\_ReturnType:=ComM\_LimitChannelToNoComMode(Channel, Status:

ComM\_GetRequestedComMode(...)=E\_OK

ComM\_LimitChannelToNoComMode(...)=E\_OK

«module» Dcm

Nm

Std\_ReturnType:=ComM\_RequestComMode(User, ComMode:

[No user requests COMM\_FULL\_COMMUNICATION and no DCM ActiveDiagnostics]

=COMM\_NO\_COMMUNICATION)

=TRUE)

SUBS\_COMM\_READY\_SLEEP

COMM\_SILENT\_COMMUNICATION()

«module» EcuM

«module» ComM

[Forcing to COMM\_NO\_COMMUNICATION state]

alt Shutdown initiation

If EcuM - Flex is used:

<span id="page-110-0"></span>**Figure 11: Network shutdown (CAN)**

BswM should use BswM\_ComM\_RequestMode() indications to know when ECU can be shutdown

Dcm\_ComM\_NoComModeEntered(uint8)

Dcm\_ComM\_NoComModeEntered()

Switch to

ComM\_Nm\_BusSleepMode()

ComM\_Nm\_BusSleepMode(Channel)

ComM\_Nm\_PrepareBusSleepMode(Channel)

ComM\_Nm\_PrepareBusSleepMode(...)

Switch to

Nm\_NetworkRelease(...)=E\_OK

Switch to

state()

Std\_ReturnType:=Nm\_NetworkRelease

(NetworkHandle)

COMM\_NO\_COMMUNICATION()

Dcm\_ComM\_SilentComModeEntered()

Dcm\_ComM\_SilentComModeEntered(uint8)

111 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

Status: Proposed. Description: Release of network for CAN. Similar sequence for LIN, FlexRay and Ethernet Comments: - none -

<span id="page-110-1"></span>AUTOSAR CP R19-11

«module» Nm

<span id="page-111-0"></span>**9.4 Communication request**

«module» Dcm

alt Active start up [User request]

[Active diagnostic]

<span id="page-111-1"></span>**Figure 12: Request Communication**

ComM\_ModeType)

ComM\_DCM\_ActiveDiagnostic (NetworkHandleType)

«module» EcuM

112 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

[Figure 12](#page-111-1) shows the possibilities to start COMM\_FULL\_COMMUNICATION on CAN. It can be either initiated if a user requests COMM\_FULL\_COMMUNICATION request or DCM indicates *ComM\_DCM\_ActiveDiagnostic* (see [SWS\\_ComM\\_00873](#page-86-1) ). The

behaviour is equal for LIN, FlexRay and Ethernet just with different API names.

alt NM Variant [Full]

[Passive]

[None/Light]

«module» ComM

COMM\_NO\_COM\_NO\_PENDING\_REQUEST

COMM\_NO\_COM\_REQUEST\_PENDING

COMM\_FULL\_COM\_NETWORK\_REQUESTED

Request

true

COMM\_FULL\_COMMUNICATION

ComM\_BusSM\_ModeIndication(Channel, ComMode:

Start timer

Nm\_NetworkRequest(NetworkHandle)

ComM\_Nm\_NetworkMode(Channel)

ComM\_Nm\_NetworkMode(...)

ComM\_Nm\_NetworkMode(Channel)

ComMTMinFullComModeDuration

NM\_NetworkRequest(...)=E\_OK

Wait for Communication Allowed =

=COMM\_FULL\_COMMUNICATION)

CanSM\_RequestComMode(...)=E\_OK

CanSM\_RequestComMode(NetworkHandle, ComM\_Mode:

=COMM\_FULL\_COMMUNICATION)

«module» Rte

ComM\_RequestComMode(Std\_ReturnType, ComM\_UserHandleType,

AUTOSAR CP R19-11

<span id="page-112-0"></span>**10 Configuration specification**

Communication Manager Module.

**10.1How to read this chapter**

fundamentals.

<span id="page-112-1"></span>Module.

*SWS\_BSWGeneral.*

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-112-1) describes

Chapter [10.2](#page-113-0) specifies the structure (containers) and the parameters of the module

Chapter [10.3](#page-136-0) specifies published information of the Communication Manager

For details refer to the chapter 10.1 "Introduction to configuration specification" in

113 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

<span id="page-113-0"></span>**10.2Containers and configuration parameters**

correctness.⌋(SRS\_BSW\_00167)

shall not be affected.

<span id="page-113-2"></span>ComMNmVariant=PASSIVE.⌋()

of bus type for each channel.⌋()

implementation.⌋(SRS\_BSW\_00158)

depends on the bus type.

configuration.⌋(SRS\_ModeMgm\_09133)

**[SWS\_ComM\_00419]** ⌈The ComM module pre-compile time and link time configuration parameters shall be checked statically (at the latest during link time) for

**[SWS\_ComM\_00327]** ⌈The ComM module configuration shall support the possibility to assign communication-channels to users by static

<span id="page-113-1"></span>**[SWS\_ComM\_00159]** ⌈The ComM module configuration shall support to configure

*Rationale for [SWS\\_ComM\\_00159:](#page-113-1)* In a multi channel system each user can be assigned to one or more channels. If the user requests a mode, all channels assigned to this user, shall switch to the corresponding mode. All other channels

**[SWS\_ComM\_00160]** ⌈ComMUsers shall be assignable to ComMChannels in

**[SWS\_ComM\_00161]**⌈ ComMUsers shall be assignable to PNCs, which refer to ComMChannels in combination with all ComMNmVariants except

**[SWS\_ComM\_00322]** ⌈The ComM module configuration shall support configuration

*Rationale for [SWS\\_ComM\\_00322:](#page-113-2)* Interfaces for controlling the communication stack

<span id="page-113-3"></span>**[SWS\_ComM\_00464]** ⌈The ComM module shall strictly separate configuration from

Rationale for *[SWS\\_ComM\\_00464](#page-113-3)*: Easy and clear configuration.

combination with all ComMNmVariants except ComMNmVariant=PASSIVE.⌋()

several communication channels to a user.⌋(SRS\_ModeMgm\_09090)

114 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

ComMNetworkManagement: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

> ComMManageReference: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

+reference

ComMUserPerChannel: EcucParamConfContainerDef upperMultiplicity = 255 lowerMultiplicity = 0

115 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

ComMPncGatewayEnabled is enabled.

*Description* General configuration parameters of the Communication Manager.

*Description* This parameter avoids sending of 0-PNC-Vectors in case

<span id="page-114-0"></span>**10.2.1 ComM**

*Included Containers* 

ComM: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

+module

AUTOSARParameterDefinition: EcucDefinitionCollection

*SWS Item* **ECUC\_ComM\_00890 :** 

*Container Name Multiplicity Scope / Dependency* 

ComMGeneral: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

ComMConfigSet: EcucParamConfContainerDef

*Module Description* Configuration of the ComM (Communications Manager) module.

ComMConfigSet 1 This container contains the configuration parameters and sub

ComMChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 256

+subContainer

+subContainer

+subContainer

+parameter

ComMPncEnabled: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

ComMPnc: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 56

ComMUser: EcucParamConfContainerDef upperMultiplicity = 255 lowerMultiplicity = 0

ComMGeneral 1 General configuration parameters of the Communication Manager.

containers of the AUTOSAR ComM module.

+destination

+subContainer

+subContainer

*Supported Config Variants* VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

*Module Name ComM*

*Post-Build Variant Support* true

+container

<span id="page-114-2"></span>**Figure 13: Configuration ComM**

*SWS Item* **ECUC\_ComM\_00554 :** 

*SWS Item* **ECUC\_ComM\_00892 :**  *Name* ComM0PncVectorAvoidance

*Container Name* ComMGeneral

*Parent Container* ComMGeneral

*Parent Container* ComM

<span id="page-114-1"></span>**10.2.2 ComMGeneral**

*Configuration Parameters* 

*Multiplicity* 0..1

+container

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_ComM\_00555 :**  *Name* ComMDevErrorDetect

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_ComM\_00840 :**  *Name* ComMDirectUserMapping

*Type* EcucBooleanParamDef

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

naming convention:

<span id="page-115-0"></span>*Link time* -- *Post-build time* --

*Description* If this parameter is set to true the configuration tool shall automatically

PNCUser\_ComMPncId, e.g. PNCUser\_13

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

<span id="page-115-1"></span>*Link time* -- *Post-build time* --

*Description* Defines whether a mode inhibition affects the ECU or not.

*Value Configuration Class Pre-compile time* X All Variants

ChannelUser\_ComMChannelId, e.g. ChannelUser\_25

create a ComMUser per ComMPnc and a ComMUser per ComMChannel. The shortName of the generated ComMUsers shall follow the following

Restriction: ComMUser, which are created due to this configuration parameter, shall not be used by SWCs (only available for BswM).

*Link time* -- *Post-build time* --

*Description* Switches the development error detection and notification on or off.

<span id="page-115-2"></span>dependency: ComMPncGatewayEnabled is enabled

 true: detection and notification is enabled. false: detection and notification is disabled.

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* ComMGeneral

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* ComMGeneral

*Multiplicity* 0..1

*Default value* false

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* ComMGeneral

*SWS Item* **ECUC\_ComM\_00563 :**  *Name* ComMEcuGroupClassification

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

116 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

Examples:

*Value Configuration Class Pre-compile time* X All Variants

*Description* true if mode limitation functionality shall be enabled.

true: Enabled false: Disabled

*Value Configuration Class Pre-compile time* X All Variants

<span id="page-116-0"></span>*Link time* -- *Post-build time* --

*Description* Enables or disables support of Partial Network Gateway.

False: Partial Networking Gateway is disabled True: Partial Networking Gateway is enabled

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

<span id="page-116-1"></span>*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Multiplicity* 1

*Range* 0 .. 255 *Default value* 3 *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* ComMGeneral

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* ComMGeneral

*Multiplicity* 0..1

*Default value* false

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_ComM\_00841 :**  *Name* ComMPncPrepareSleepTimer

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_ComM\_00560 :**  *Name* ComMModeLimitationEnabled

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_ComM\_00887 :**  *Name* ComMPncGatewayEnabled

*Type* EcucBooleanParamDef

000: No mode inhibition can be activated

001: Wake up inhibition can be enabled

*Link time* -- *Post-build time* --

dependency: Shall be stored non volatile (value must be kept during a reset) at least if Wake up inhibition is enabled/allowed. Can be changed during runtime with ComM\_SetECUGroupClassification() thus the default

<span id="page-116-2"></span>values shall be set only once (first ECU initialization).

117 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

*Parent Container* ComMGeneral

*Type* EcucFloatParamDef

*Multiplicity* 0..1

*Post-Build Variant* 

*Class* 

*Range* [0 .. 63] *Default value* --

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_ComM\_00839 :**  *Name* ComMPncSupport *Parent Container* ComMGeneral

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_ComM\_00558 :** 

*Type* EcucBooleanParamDef

*Name* ComMResetAfterForcingNoComm

true: Enabled false: Disabled

*Value Configuration Class Pre-compile time* X All Variants

*Multiplicity Configuration* 

*Multiplicity* 1

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* ComMGeneral

*Description* Time in seconds the PNC state machine shall wait in

COMM\_PNC\_PREPARE\_SLEEP.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

FlexRay Cycle" )

<span id="page-117-0"></span>UdpNmTimeoutTime

*Description* Enables or disables support of partial networking.

*Value Configuration Class Pre-compile time* X All Variants

False: Partial Networking is disabled True: Partial Networking is enabled

<span id="page-117-1"></span>*Link time* -- *Post-build time* --

*Description* ComM shall perform a reset after entering "No Communication" mode

*Pre-compile time* X All Variants

dependency: #CanNm: (CanNmPnResetTime + ComMPncPrepareSleepTimer) < CanNmTimeoutTime

# FrNm: (FrNmPnResetTime + ComMPncPrepareSleepTimer) < ( (FrNmReadySleepCnt +1) \* FrNmRepetitionCycle \* "Duration of one

# UdpNm: (UdpNmPnResetTime + ComMPncPrepareSleepTimer) <

because of an active mode limitation to "No Communication" mode.

118 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

*Link time* -- *Post-build time* --

*SWS Item* **ECUC\_ComM\_00695 :**  *Name* ComMSynchronousWakeUp

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_ComM\_00557 :** 

*Name* ComMTMinFullComModeDuration

<span id="page-118-0"></span>true: Enabled false: Disabled

*Value Configuration Class Pre-compile time* X All Variants

*Description* Minimum time duration in seconds, spent in the

*Value Configuration Class Pre-compile time* X All Variants

true: Enabled false: Disabled

*Value Configuration Class Pre-compile time* X All Variants

*Description* true if wake up inhibition functionality enabled. true: Enabled false: Disabled

*Link time* -- *Post-build time* --

<span id="page-118-1"></span>*Link time* -- *Post-build time* --

COMM\_FULL\_COMMUNICATION sub-state COMM\_FULL\_COM\_NETWORK\_REQUESTED.

*Description* Switches the possibility to read the published information with the service

ComM\_GetPublishedInformation().

<span id="page-118-2"></span>*Link time* -- *Post-build time* --

*Description* Wake up of one channel shall lead to a wake up of all channels if true.

*Parent Container* ComMGeneral

*Multiplicity* 1

*Multiplicity* 1

*Default value* 5 *Post-Build Variant Value* false

*Multiplicity* 1

*Multiplicity* 1

*Default value* false

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* ComMGeneral

*Default value* true *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* ComMGeneral

*Range* [0.001 .. 65]

*Scope / Dependency* scope: local

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_ComM\_00622 :**  *Name* ComMVersionInfoApi *Parent Container* ComMGeneral

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_ComM\_00559 :** 

*Type* EcucBooleanParamDef

*Name* ComMWakeupInhibitionEnabled

119 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

*Post-Build Variant Value* false

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Multiplicity Configuration* 

*No Included Containers* 

*Post-Build Variant* 

*Class* 

*Scope / Dependency* scope: local

*Parent Container* ComMGeneral

*SWS Item* **ECUC\_ComM\_00783 :** 

*Name* ComMGlobalNvMBlockDescriptor

*Value Configuration Class Pre-compile time* X All Variants

*Type* Symbolic name reference to [ NvMBlockDescriptor ]

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* Reference to NVRAM block containing the none volatile data. If this

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

dependency: Derived from NvM configuration

parameter is not configured it means that no NVRam is used at all.

120 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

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

requiresSymbolicNameValue = true

ComMPncSupport: EcucBooleanParamDef

ComMPncGatewayEnabled: EcucBooleanParamDef

defaultValue = false

defaultValue = false

lowerMultiplicity = 0 upperMultiplicity = 1

defaultValue = false

defaultValue = false lowerMultiplicity = 0

defaultValue = true

+parameter

+parameter

+parameter

<span id="page-120-1"></span>**Figure 14: Configuration ComMGeneral**

*SWS Item* **ECUC\_ComM\_00879 :**  *Container Name* ComMConfigSet

*SWS Item* **ECUC\_ComM\_00878 :**  *Name* ComMPncEnabled *Parent Container* ComMConfigSet

<span id="page-120-0"></span>**10.2.3 ComMConfigSet**

*Configuration Parameters* 

*Parent Container* ComM

+reference

+parameter

+parameter

+parameter

+parameter

defaultValue = false

ComMGeneral: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

121 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

*Description* This container contains the configuration parameters and sub containers of

<span id="page-120-2"></span>the AUTOSAR ComM module.

AUTOSAR CP R19-11

EcucFloatParamDef

ComMEcuGroupClassification: EcucIntegerParamDef

ComMResetAfterForcingNoComm: EcucBooleanParamDef

NvMBlockDescriptor: EcucParamConfContainerDef upperMultiplicity = 65536 lowerMultiplicity = 1

min = 0 max = 63 lowerMultiplicity = 0 upperMultiplicity = 1

upperMultiplicity = 1 ComMDirectUserMapping:

+parameter

+parameter

+destination

ComMPncPrepareSleepTimer: EcucFloatParamDef

EcucBooleanParamDef

defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

*Description* Defines whether in this configuration set the partial networking is enabled.

*Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

dependency: ComMPncSupport

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

within the whole communication stack.

ComMPnc 0..56 This container contains the configuration of the partial network cluster (PNC).

Communication modes.

*Description* This container contains a list of identifiers that are needed to refer to a user

designated to request Communication Modes. ImplementationType: ComM\_UserHandleType

*Description* An identifier that is needed to refer to a user in the system which is

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

in the system which is designated to request Communication modes.

dependency: EcuMUser: The concept of users is very similar to the

This container contains the configuration (parameters) of the bus channel(s). The channel parameters shall be harmonized

This container contains a list of identifiers that are needed to refer to a user in the system which is designated to request

true: Enabled false: Disabled

*Multiplicity* 0..1

*Default value* false

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: ECU

ComMChannel 1..256

ComMUser 0..255

*Container Name* ComMUser *Parent Container* ComMConfigSet

*Parent Container* ComMUser

*SWS Item* **ECUC\_ComM\_00653 :** 

*SWS Item* **ECUC\_ComM\_00654 :**  *Name* ComMUserIdentifier

*Container Name Multiplicity Scope / Dependency* 

*Post-Build Variant* 

*Included Containers* 

<span id="page-121-0"></span>**10.2.4 ComMUser**

*Configuration Parameters* 

*Multiplicity* 1

*Range* 0 .. 254 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Class* 

*Type* EcucBooleanParamDef

122 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

concept of requestors in the ECU State Manager specification. These two

partition is stopped, the communication request shall be cancelled in the

to avoid a stay-awake situation of the bus due to a stopped partition.

parameters shall be harmonized during the configuration process.

*Description* Denotes in which "EcucPartition" the requester is executed. When the

*Pre-compile time* X All Variants

ComMUserIdentifier: EcucIntegerParamDef

symbolicNameValue = true

ComMUserEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

min = 0

+reference

+destination

+reference

+parameter

max = 254

*Value Configuration Class Pre-compile time* X All Variants

*SWS Item* **ECUC\_ComM\_00786 :**  *Name* ComMUserEcucPartitionRef

ComM

*Type* Reference to [ EcucPartition ]

*Parent Container* ComMUser

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Multiplicity Configuration* 

*No Included Containers* 

ComMUser: EcucParamConfContainerDef upperMultiplicity = 255 lowerMultiplicity = 0

> ComMUserPerChannel: EcucParamConfContainerDef upperMultiplicity = 255 lowerMultiplicity = 0

<span id="page-122-0"></span>**Figure 15: Configuration ComMUser**

*Post-Build Variant* 

*Class* 

123 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

ComMUserChannel: EcucReferenceDef

AUTOSAR CP R19-11

EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

This container contains the configuration (parameters) of the bus

channel(s). The channel parameters shall be harmonized within the whole

<span id="page-123-0"></span>**10.2.5 ComMChannel**

*Configuration Parameters* 

*Multiplicity* 1

*Post-Build Variant Value* false

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*Description* 

*SWS Item* **ECUC\_ComM\_00565 :** 

*Description* Identifies the bus type of the channel.

*Range* COMM\_BUS\_TYPE\_CAN --

COMM\_BUS\_TYPE\_CDD -- COMM\_BUS\_TYPE\_ETH -- COMM\_BUS\_TYPE\_FR -- COMM\_BUS\_TYPE\_INTERNAL -- COMM\_BUS\_TYPE\_LIN --

*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

<span id="page-123-1"></span>communication stack.

*Container Name* ComMChannel *Parent Container* ComMConfigSet

*SWS Item* **ECUC\_ComM\_00567 :** 

*Type* EcucEnumerationParamDef

scope: ECU

*SWS Item* **ECUC\_ComM\_00888 :**  *Name* ComMCDDBusPrefix *Parent Container* ComMChannel

*Type* EcucStringParamDef

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* --

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_ComM\_00635 :** 

*Name* ComMChannelId *Parent Container* ComMChannel

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*Description* Prefix to be used for API calls to CDD.

*Name* ComMBusType *Parent Container* ComMChannel

124 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

*Pre-compile time* X All Variants

dependency: Only applicable if ComMBusType equals

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

COMM\_BUS\_TYPE\_CDD.

*Value Configuration Class Pre-compile time* X All Variants

*Description* Channel identification number of the corresponding channel.

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Name* ComMFullCommRequestNotificationEnabled

*Value Configuration Class Pre-compile time* X All Variants

for communication.

*Value Configuration Class Pre-compile time* X All Variants

*Description* Not allowed to change state of ComM channel to

<span id="page-124-0"></span>*Link time* -- *Post-build time* --

reset).

with.

*Description* Defines if the optional SenderReceiver Port of Interface

*Link time* -- *Post-build time* --

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

dependency: Shall be harmonized with channel IDs of

ComM\_CurrentChannelRequest will be provided for this channel.

dependency: Shall be stored none volatile (value must be kept during a

communication stack and a schedule longer than 100ms makes no sense

true: Enabled - Not allowed to switch to Communication Modes above. false: Disabled - Allowed to switch Communication Modes above.

<span id="page-124-1"></span>networkmanagement and the bus interfaces.

True means enabled. False means disabled

*Description* Specifies the period in seconds that the MainFunction has to be triggered

Comment: ComM scheduling shall be at least as fast as the

*Multiplicity* 1

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Parent Container* ComMChannel

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* ComMChannel

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_ComM\_00571 :** 

*Multiplicity* 1

*Range* ]0 .. INF[ *Default value* 0.02 *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Name* ComMNoCom *Parent Container* ComMChannel

*SWS Item* **ECUC\_ComM\_00787 :** 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_ComM\_00556 :**  *Name* ComMMainFunctionPeriod

125 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

COMM\_SILENT\_COMMUNICATION or COMM\_FULL\_COMMUNICATION.

Shall be possible to change parameter during runtime with ComM API's.

This is the default/init value of a runtime variable that can be changed

dependency: Shall be stored none volatile (value must be kept during a

channel shall be stored (in some implementation specific way) in the block

dependency: If the parameter is set to true, a valid Nvm block reference

<span id="page-125-0"></span>ComMGlobalNvmBlockDescriptor pointing to a sufficiently big Nvm block.

ECU/All channels: ComM\_LimitECUToNoComMode(). Separate channels: ComM\_LimitChannelToNoComMode().

*Multiplicity* 1

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* ComMChannel

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_ComM\_00842 :**  *Name* ComMPncGatewayType

*Type* EcucEnumerationParamDef

*Parent Container* ComMChannel

*Multiplicity* 0..1

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_ComM\_00569 :**  *Name* ComMNoWakeup *Parent Container* ComMChannel

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_ComM\_00789 :** 

*Type* EcucBooleanParamDef

*Value Configuration Class Pre-compile time* X All Variants

false: Disabled

*Value Configuration Class Pre-compile time* X All Variants

reset).

*Name* ComMNoWakeUpInhibitionNvmStorage

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* If this parameter is set to "true", the NoWakeUp inhibition state of the

*Link time* -- *Post-build time* --

*Description* Identifies the Partial Network Gateway behaviour of a ComMChannel.

pointed to by ComMGlobalNvmBlockDescriptor.

must be given in the (existing, i.e. multiplicity 1)

*Link time* -- *Post-build time* --

*Description* Defines if an ECU is not allowed to wake-up the channel.

<span id="page-125-1"></span>dependency: ComMModeLimitationEnabled

true: Enabled (not allowed to wake-up))

during runtime using ComM\_PreventWakeUp().

126 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

*Range* COMM\_GATEWAY\_TYPE\_ACTIVE --

*Default value* COMM\_GATEWAY\_TYPE\_ACTIVE

scope: ECU

*SWS Item* **ECUC\_ComM\_00894 :**  *Name* ComMChannelPartitionRef

*Type* Reference to [ EcucPartition ]

assigned to. **Tags:**

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

*Parent Container* ComMChannel

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* ComMChannel

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity Configuration* 

*Post-Build Variant* 

*Included Containers* 

*Class* 

*SWS Item* **ECUC\_ComM\_00893 :**  *Name* ComMManageReference

*Type* Reference to [ ComMChannel ]

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*Post-Build Variant Multiplicity* false *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Configuration* 

*Class* 

*Value* 

*Class* 

*Scope / Dependency*  COMM\_GATEWAY\_TYPE\_PASSIVE --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Reference to EcucPartition, where the according ComMChannel is

*Pre-compile time* X All Variants

*Description* Represenst the reference between a ComMChannel with role managing

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

channel and a ComMChannel with role managed channel.

*Link time* -- *Post-build time* --

<span id="page-126-0"></span>*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

dependency: Parameter shall not be used for managed channel (shall neither be set to COMM\_GATEWAY\_TYPE\_ACTIVE nor COMM\_GATEWAY\_TYPE\_PASSIVE).

127 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

refer to a user in the system which is linked to a channel.

*Container Name Multiplicity Scope / Dependency* 

ComMNetworkManagement 1 This container contains the configuration parameters of the networkmanagement. ComMUserPerChannel 0..255 This container contains a list of identifiers that are needed to

**[SWS\_ComM\_00690]** ⌈Configuration parameter ComMNoCom (see [ECUC\\_ComM\\_00571\)](#page-124-0) need not to be evaluated in case ComMModeLimitationEnabled = FALSE = Disabled (see [ECUC\\_ComM\\_00560\)](#page-116-2)

thus it can be removed in that case to reduce/optimize the configuration.⌋()

128 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

COMM\_BUS\_TYPE\_CAN: EcucEnumerationLiteralDef

COMM\_BUS\_TYPE\_FR: EcucEnumerationLiteralDef

COMM\_BUS\_TYPE\_INTERNAL: EcucEnumerationLiteralDef

COMM\_BUS\_TYPE\_LIN: EcucEnumerationLiteralDef

COMM\_BUS\_TYPE\_ETH: EcucEnumerationLiteralDef

COMM\_BUS\_TYPE\_CDD: EcucEnumerationLiteralDef

ComMCDDBusPrefix: EcucStringParamDef lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

COMM\_GATEWAY\_TYPE\_ACTIVE: EcucEnumerationLiteralDef

COMM\_GATEWAY\_TYPE\_PASSIVE: EcucEnumerationLiteralDef

EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+literal

+literal

+destination

ComMChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 256

129 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

ComMNoWakeup: EcucBooleanParamDef defaultValue = false

ComMMainFunctionPeriod: EcucFloatParamDef

ComMChannelId: EcucIntegerParamDef symbolicNameValue = true

ComMBusType: EcucEnumerationParamDef +literal

+literal

+literal

+literal

+literal

+literal

max = INF min = 0 defaultValue = 0.020

max = 255 min = 0

ComMNoCom: EcucBooleanParamDef

ComMFullCommRequestNotificationEnabled: EcucBooleanParamDef

ComMUserPerChannel: EcucParamConfContainerDef upperMultiplicity = 255 lowerMultiplicity = 0

ComMNoWakeUpInhibitionNvmStorage: EcucBooleanParamDef

ComMNetworkManagement: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

ComMPncGatewayType: EcucEnumerationParamDef defaultValue = COMM\_GATEWAY\_TYPE\_ACTIVE

> ComMChannelPartitionRef: EcucReferenceDef

defaultValue = false

defaultValue = false

+parameter

+subContainer

+subContainer

+reference

<span id="page-128-0"></span>**Figure 16: Configuration ComMChannel**

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

<span id="page-129-0"></span>**10.2.6 ComMNetworkManagement**

*Parent Container* ComMChannel

*Configuration Parameters* 

*Multiplicity* 0..1

*Post-Build Variant* 

*Class* 

*Range* [0 .. 255] *Default value* 10

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_ComM\_00568 :**  *Name* ComMNmVariant

*Parent Container* ComMNetworkManagement

*Type* EcucEnumerationParamDef

scope: local

*Multiplicity* false *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Multiplicity* 1

*Default value* FULL *Post-Build Variant Value* false

*Value* 

*Class* 

*Scope / Dependency* 

*Configuration* 

*SWS Item* **ECUC\_ComM\_00607 :**  *Container Name* ComMNetworkManagement

*SWS Item* **ECUC\_ComM\_00606 :**  *Name* ComMNmLightTimeout *Parent Container* ComMNetworkManagement

*Type* EcucFloatParamDef

*Description* This container contains the configuration parameters of the networkmanagement.

*Description* Defines the timeout (in seconds) after COMM\_FULL\_COMMUNICATION

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Description* Defines the functionality of the networkmanagement.

Shall be harmonized with NM configuration.

*Range* FULL AUTOSAR NM available (default).

NONE No NM available

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

COMM\_BUS\_TYPE\_INTERNAL.

LIGHT No AUTOSAR NM available but

PASSIVE AUTOSAR NM running in passive mode

available.

LINSLAVE No NM, LIN slave use case

<span id="page-129-2"></span>sub-state COMM\_FULL\_COM\_READY\_SLEEP is left.

The range shall be greater than 0.0 and less or equal to 255.0.

<span id="page-129-1"></span>dependency: Only used if ComMNmVariant is configured as ComMLight

functionality to shut down a channel.

130 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

ComMNmVariant shall be LIGHT for managed channels. ComMNmVariant shall be FULL for managing channels.

dependency: ComMNmVariant shall be NONE if ComMBusType =

*SWS Item* **ECUC\_ComM\_00886 :**  *Name* ComMPncNmRequest *Parent Container* ComMNetworkManagement

*Type* EcucBooleanParamDef

*Multiplicity* 1

*No Included Containers* 

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Description* If this parameter equals true then every time a FULL Communication is

Nm\_NetworkRequest.

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

TRUE, if ComMNmVariant is FULL.

<span id="page-130-0"></span>requested due to a change in the PNC state machine to COMM\_PNC\_REQUESTED Nm shall be called using the API

dependency: It shall only be possible to set ComMPncNmRequest to

131 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

+literal

+literal

+literal

+literal

+literal

132 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

<span id="page-131-2"></span>ImplementationType: COMM\_UserHandleType

*Description* Reference to the ComMUser that corresponds to this channel user.

*Description* This container contains a list of identifiers that are needed to refer to a user in the system which is linked to a channel.

ComMNmVariant: EcucEnumerationParamDef defaultValue = FULL

ComMNmLightTimeout: EcucFloatParamDef

ComMPncNmRequest: EcucBooleanParamDef defaultValue = false

max = 255 min = 0 defaultValue = 10 upperMultiplicity = 1 lowerMultiplicity = 0

+parameter

<span id="page-131-1"></span><span id="page-131-0"></span>**Figure 17: Configuration ComMNetworkManagement**

*SWS Item* **ECUC\_ComM\_00657 :**  *Container Name* ComMUserPerChannel

*SWS Item* **ECUC\_ComM\_00658 :**  *Name* ComMUserChannel *Parent Container* ComMUserPerChannel

*Parent Container* ComMChannel

**10.2.7 ComMUserPerChannel**

*Configuration Parameters* 

*Multiplicity* 1

+parameter

+parameter

ComMNetworkManagement: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

+subContainer

ComMChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 256

AUTOSAR CP R19-11

NONE: EcucEnumerationLiteralDef

LIGHT: EcucEnumerationLiteralDef

PASSIVE: EcucEnumerationLiteralDef

FULL: EcucEnumerationLiteralDef

LINSLAVE: EcucEnumerationLiteralDef

*Type* Reference to [ ComMUser ]

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

ComMUser: EcucParamConfContainerDef

+destination +destination

ComMChannelPerPnc: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 256

+reference

*Post-Build Variant Value* false

*No Included Containers* 

upperMultiplicity = 255 lowerMultiplicity = 0

> ComMUserChannel: EcucReferenceDef

ComMUserPerChannel: EcucParamConfContainerDef upperMultiplicity = 255 lowerMultiplicity = 0

+subContainer

**10.2.8 ComMPnc**

*Configuration Parameters* 

*Multiplicity* 1

*Range* 8 .. 63

+reference

ComMChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 256

+destination

(PNC).

*Description* Partial network cluster identification number.

*SWS Item* **ECUC\_ComM\_00843 :** 

*SWS Item* **ECUC\_ComM\_00874 :** 

*Container Name* ComMPnc *Parent Container* ComMConfigSet

*Name* ComMPncId *Parent Container* ComMPnc

<span id="page-132-1"></span><span id="page-132-0"></span>**Figure 18 Configuration ComMUserPerChannel and ComUserPerPNC**

*Scope / Dependency* scope: local

133 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Description* This container contains the configuration of the partial network cluster

AUTOSAR CP R19-11

ComMPnc: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 56

ComMUserPerPnc: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 255

+reference

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Parent Container* ComMPnc

*Multiplicity* 1..256

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Parent Container* ComMPnc

*Multiplicity* 0..255

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: ECU

*Parent Container* ComMPnc

*Multiplicity* 0..255

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_ComM\_00876 :**  *Name* ComMUserPerPnc

*Type* Reference to [ ComMUser ]

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_ComM\_00891 :** 

*Name* ComMPncEthIfSwitchPortGroupRef

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_ComM\_00880 :**  *Name* ComMChannelPerPnc

*Type* Reference to [ ComMChannel ]

*Value Configuration Class Pre-compile time* X All Variants

<span id="page-133-1"></span>*Link time* -- *Post-build time* --

*Description* Reference to the ComMChannel that is required for this PNC.

*Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

only for documentation.

*Type* Symbolic name reference to [ EthIfSwitchPortGroup ]

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

<span id="page-133-0"></span>*Post-build time* --

*Description* Reference to the ComMUsers that correspond to this PNC.

*Link time* --

*Description* Reference to the PortGroups that correspond to this PNC. Note: This is

ImplementationType: NetworkHandleType

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-POST-BUILD

*Link time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

134 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

ImplementationType: COMM\_UserHandleType

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

ComMPncComSignal 0..\* Represents the PncComSignals which are used to

ComMPncComSignalRef: EcucReferenceDef requiresSymbolicNameValue = true

ComMPncComSignalKind: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1 ComMPncComSignalDirection: EcucEnumerationParamDef

ComMPncComSignalChannelRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

+reference

+destination

+parameter

+parameter

+reference

EthIfSwitchPortGroup: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

*Description* Represents the PncComSignals which are used to communicate the EIRA

<span id="page-134-2"></span>and ERA status of this PNC.

*Description* Indicates the communication direction of this PncComSignal.

TX --

*Link time* -- *Post-build time* --

*Scope / Dependency* scope: local

+parameter

+subContainer

+reference

<span id="page-134-1"></span><span id="page-134-0"></span>**Figure 19 Configuration ComMPnc**

**10.2.9 ComMPncComSignal**

*Configuration Parameters* 

*Multiplicity* 1

*Post-Build Variant Value* false

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*Parent Container* ComMPnc

*SWS Item* **ECUC\_ComM\_00885 :**  *Name* ComMPncComSignalDirection

*Type* EcucEnumerationParamDef

scope: local

*Range* RX --

*Parent Container* ComMPncComSignal

*Container Name Multiplicity Scope / Dependency* 

ComMPncId: EcucIntegerParamDef symbolicNameValue = true min = 8 max = 63 ComMPncComSignal: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

ComMPncEthIfSwitchPortGroupRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 255 requiresSymbolicNameValue = true

*SWS Item* **ECUC\_ComM\_00881 :**  *Container Name* ComMPncComSignal

*Included Containers* 

ComMPnc: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 56

*Post-build time* X VARIANT-POST-BUILD

communicate the EIRA and ERA status of this PNC.

ComSignal: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

ComMChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 256

+literal

+literal

+destination

+literal

+destination

+literal

EIRA: EcucEnumerationLiteralDef ERA: EcucEnumerationLiteralDef TX: EcucEnumerationLiteralDef RX: EcucEnumerationLiteralDef

+parameter

135 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

*Pre-compile time* X All Variants

AUTOSAR CP R19-11

ComHandleId: EcucIntegerParamDef min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1 symbolicNameValue = true

> ComMPncGatewayType: EcucEnumerationParamDef defaultValue = COMM\_GATEWAY\_TYPE\_ACTIVE

lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

*SWS Item* **ECUC\_ComM\_00883 :**  *Name* ComMPncComSignalKind *Parent Container* ComMPncComSignal

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_ComM\_00884 :** 

*Parent Container* ComMPncComSignal

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_ComM\_00882 :**  *Name* ComMPncComSignalRef *Parent Container* ComMPncComSignal

*Multiplicity Configuration* 

*Multiplicity* 1

*Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Post-Build Variant* 

*Class* 

*Name* ComMPncComSignalChannelRef

*Type* Reference to [ ComMChannel ]

*Range* EIRA --

*Multiplicity* 0..1

*Post-Build Variant Multiplicity* false

*Post-Build Variant Value* false

*Multiplicity Configuration* 

*Configuration* 

*Class* 

*Value* 

*Class* 

*Scope / Dependency* 

*Description* Indicates whether this PncComSignal represents EIRA or ERA PNC information.

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Description* Reference to the ComMChannel which is used to determine whether this

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

channel request information.

*Link time* -- *Post-build time* --

dependency: ComMPncGatewayEnabled

*Description* Reference to the ComSignal which is used to transport the partial network

*Value Configuration Class Pre-compile time* X All Variants

*Type* Symbolic name reference to [ ComSignal ]

*Value Configuration Class Pre-compile time* X All Variants

ComMPncComSignalDirection equals TX.

ERA --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

ComMPncComSignalDirection equals TX.

<span id="page-135-0"></span>This parameter ComMPncComSignalKind is optional and shall be ignored when

dependency: This parameter ComMPncComSignalKind shall be ignored when

PncComSignal shall participate in the active or passive role (via the

parameter ComMPncGatewayType of the ComMChannel).

136 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

*No Included Containers* 

<span id="page-136-0"></span>**10.3Published information**

macro).⌋(SRS\_BSW\_00004)

137 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

**[SWS\_ComM\_00418]** ⌈The version information in the module header and source files shall be validated and consistent (e.g. by comparing the version information in the module header and source files with a pre-processor

<span id="page-137-0"></span>**11 Not applicable requirements**

**[SWS\_ComM\_00499]** ⌈ These requirements are not applicable to this specification. ⌋ (SRS\_BSW\_00005, SRS\_BSW\_00009, SRS\_BSW\_00010, SRS\_BSW\_00161, SRS\_BSW\_00162, SRS\_BSW\_00164, SRS\_BSW\_00168, SRS\_BSW\_00170, SRS\_BSW\_00314, SRS\_BSW\_00325, SRS\_BSW\_00341, SRS\_BSW\_00343, SRS\_BSW\_00344, SRS\_BSW\_00353, SRS\_BSW\_00361, SRS\_BSW\_00375, SRS\_BSW\_00378, SRS\_BSW\_00398, SRS\_BSW\_00404, SRS\_BSW\_00405, SRS\_BSW\_00413, SRS\_BSW\_00416, SRS\_BSW\_00417, SRS\_BSW\_00422, SRS\_BSW\_00423, SRS\_BSW\_00424, SRS\_BSW\_00425, SRS\_BSW\_00426, SRS\_BSW\_00427, SRS\_BSW\_00428, SRS\_BSW\_00429, SRS\_BSW\_00432, SRS\_BSW\_00433, SRS\_BSW\_00437, SRS\_BSW\_00438, SRS\_BSW\_00439)

138 of 138 Document ID 79: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -