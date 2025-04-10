Introduce "managing" and

Clarification regarding

wake up inhibition

Minor corrections

network usecase Minor corrections

PNC\_REQUESTED Several clarifications Minor corrections

completely Minor corrections

Communication Manager

"managed" ComM channels Remove relations to EcuMfixed

communication inhibition and bus

ehternet switch ports according to ComM channel request / release Added the wake up handling in case of a ECU which is controlling a Ethernet switch and using PNCs.

Added the possiblity to switch

Chapter added to explain partial

 Release of PNC related FULL\_COM request already upon leaving

1 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

**Document Change History**

**Date Release Changed by Change Description**

**Document Title** Specification of

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 079

**Document Status** Final

**Part of Standard Release** 4.4.0

Release Management

Release Management

Release Management

Release Management

Release Management

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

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

ComM now 56

instead of

**Document Change History**

**Date Release Changed by Change Description**

Release Management

Release Management

Administration

Administration

2014-03-31 4.1.3 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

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

3 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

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

4 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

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

5 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

**Table of Contents**

6 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

1 Introduction and functional overview [..........................................................](#page-9-0) 10 2 Acronyms and definitions [...........................................................................](#page-10-0) 11 3 [Related documentation...............................................................................](#page-12-0) 13

3.1 [Input documents.........................................................................................](#page-12-1) 13 3.2 Related standards and norms [....................................................................](#page-13-0) 14 3.3 Related specification [..................................................................................](#page-14-0) 15

4 Constraints and assumptions [.....................................................................](#page-15-0) 16

5 [Dependencies to other modules.................................................................](#page-16-0) 17

6 Requirements traceability [...........................................................................](#page-19-0) 20 7 Functional specification [..............................................................................](#page-24-0) 25

7.1 [Partial Network Cluster Management.........................................................](#page-27-0) 28 7.1.1 Overview [.............................................................................................](#page-27-1) 28 7.1.2 [Partial Network Cluster Management Functionality.............................](#page-27-2) 28 7.1.3 [ComM PNC state machine..................................................................](#page-28-0) 29 7.1.4 PNC Gateway [.....................................................................................](#page-35-0) 36 7.1.5 [ComM User to PNC Relations.............................................................](#page-36-0) 37 7.1.6 [Partial Networking Configuration Hints................................................](#page-37-0) 38 7.2 ComM channel state machine [....................................................................](#page-38-0) 39 7.2.1 [ComM managed and managing channels...........................................](#page-42-0) 43 7.2.2 [Behavior in state COMM\\_NO\\_COMMUNICATION.............................](#page-43-0) 44 7.2.3 Behaviour [in state COMM\\_SILENT\\_COMMUNICATION....................](#page-46-0) 47 7.2.4 [Behaviour in state COMM\\_FULL\\_COMMUNICATION](#page-47-0) ....................... 48 7.3 Extended functionality [................................................................................](#page-52-0) 53 7.3.1 Communication inhibition [....................................................................](#page-52-1) 53 7.4 Bus communication management [..............................................................](#page-56-0) 57 7.5 [Network management dependencies](#page-56-1) ......................................................... 57 7.6 [Bus error management...............................................................................](#page-57-0) 58 7.6.1 Network Start Indication [......................................................................](#page-57-1) 58

5.1 [File structure...............................................................................................](#page-16-1) 17 5.2 [AUTOSAR Runtime Environment \(RTE\)](#page-16-2) .................................................... 17 5.3 [ECU State Manager \(EcuM\).......................................................................](#page-16-3) 17 5.4 [Basic Software Mode Manager \(BswM\)](#page-17-0) ..................................................... 18 5.5 NVRAM Manager [.......................................................................................](#page-17-1) 18 5.6 [Diagnostic Communication Manager \(DCM\)](#page-17-2) .............................................. 18 5.7 LIN State Manager [.....................................................................................](#page-17-3) 18 5.8 CAN State Manager [...................................................................................](#page-18-0) 19 5.9 [FlexRay State Manager..............................................................................](#page-18-1) 19 5.10 Ethernet State Manager [.............................................................................](#page-18-2) 19 5.11 Network Management (NM) [.......................................................................](#page-18-3) 19 5.12 Default Error Tracer (DET) [.........................................................................](#page-18-4) 19 5.13 [Communication \(COM\)...............................................................................](#page-18-5) 19

4.1 Limitations [..................................................................................................](#page-15-1) 16 4.2 Applicability to car domains [........................................................................](#page-15-2) 16

[Figure 1: Communication Manager Module context view](#page-16-4) ......................................... 17 [Figure 2: PNC State Machine...................................................................................](#page-30-0) 31 [Figure 3: User to Partial network and channel Mapping Use Cases.........................](#page-36-1) 37 Figure 4: ComM channel state machine [...................................................................](#page-39-0) 40 [Figure 5: ARPackage of the Communication Manager Module](#page-60-1) ................................ 61 [Figure 6: SW-C requests state changes to the Communication Manager Module](#page-61-0) ... 62 [Figure 7: SW-C requires state changes within the Communication Manager Module](#page-62-0) 

[and reads out current communication state.......................................................](#page-62-0) 63 [Figure 8: Interaction between BswM and the ComM module](#page-64-1) ................................... 65 [Figure 9: Starting transmission and reception on CAN...........................................](#page-103-3) 104 [Figure 10: Reaction on a wake-up indicated by the ECU State Manager module](#page-104-0) .. 105 [Figure 11: Network shutdown \(CAN\)......................................................................](#page-108-0) 109 Figure 12: Request Communication [.......................................................................](#page-109-1) 110 [Figure 13: Configuration ComM..............................................................................](#page-112-2) 113 [Figure 14: Configuration ComMGeneral.................................................................](#page-118-1) 119 [Figure 15: Configuration ComMUser......................................................................](#page-120-1) 121 Figure 16: Configuration ComMChannel [................................................................](#page-125-0) 126 [Figure 17: Configuration ComMNetworkManagement............................................](#page-128-1) 129

**List of Figures**

9 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

<span id="page-9-0"></span>**1 Introduction and functional overview**

coordinates the bus communication access requests.

to wake up the bus with a so called wake-up pattern.

a channel state machine for every channel.

the corresponding Bus State Manager module.

requested Communication Mode.

Communication' mode (see Section [7.3.1.2](#page-54-0) for details).

The purpose of the ComM module is:

on/off.

up the communication bus.

simplified network management handling.

The Communication Manager Module (COM Manager, ComM) is a component of the Basic Software (BSW). It is a Resource Manager, which encapsulates the control of the underlying communication services. The ComM module controls basic software

modules relating to communication and not software components or runnable entities. The ComM module collects the bus communication access requests from

Simplifying the usage of the bus communication stack for the user. This includes a

Coordinating the availability of the bus communication stack (allow sending and receiving of signals) of multiple independent software components on one ECU.

*Comment*: A user should not have any knowledge about the hardware (e.g. on which channel to communicate). A user simply requests a "Communication Mode" and ComM module switches the communication capability of the corresponding channel

Offer an API to disable sending of signals to prevent the ECU from (actively) waking

*Comment*: On CAN every message wakes up the bus, on FlexRay it is only possible

Controlling of more than one communication bus channel of an ECU by implementing

corresponding Bus State Manager module. The actual bus states are controlled by

Simplifying the resource management by allocating all resources necessary for the

Communication' mode, and prevent the ECU from shutdown during communication.

*Comment*: The ComM module requests a Communication Mode from the

Offering the possibility to force an ECU that keeps the bus awake to the 'No

*Comment*: E.g. check if communication is allowed when a user requests 'Full

communication requestors (see definition of term "User" in Chapter [2\)](#page-10-0) and

10 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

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

11 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

Communication Manager Module. A user may be the BswM, a runnable entity, a SW-C or a group of SW-Cs, which act as a single unit towards the ECU State Manager module and the Communication

parameter ComMManageReference (see [ECUC\\_ComM\\_00893\)](#page-124-0).

Manager Module.

[ECUC\\_ComM\\_00893\)](#page-124-0).

User Request A User can request different Communication Modes from ComM Managed channel A ComM channel that references another ComM channel by ECUC

Managing channel A ComM channel that is referenced from at least one other channels

by ECUC parameter ComMManageReference (see

12 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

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

13 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

[17] Specification of CAN Interface AUTOSAR\_SWS\_CANInterface.pdf

[19] Specification of PDU Router AUTOSAR\_SWS\_PDURouter.pdf

AUTOSAR\_SWS\_IPDUM.pdf

[20] Requirements on IPDU Multiplexer

[22] Specification of C Implementation Rules AUTOSAR\_Tr\_CImplementationRules.pdf

<span id="page-13-1"></span>[23] Specification of LIN State Manager AUTOSAR\_SWS\_LINStateManager.pdf

<span id="page-13-2"></span>[24] Specification of CAN State Manager AUTOSAR\_SWS\_CANStateManager.pdf

[27] Glossary,

Not applicable.

AUTOSAR\_TR\_Glossary.pdf

<span id="page-13-3"></span>[25] Specification of FlexRay State Manager AUTOSAR\_SWS\_FlexRayStateManager.pdf

<span id="page-13-4"></span>[28] Specification of Ethernet State Manager AUTOSAR\_SWS\_EthernetStateManager.pdf

AUTOSAR\_SWS\_BSWModeManager.pdf

AUTOSAR\_SWS\_BSWGeneral.pdf

[31] Specification of System Template AUTOSAR\_TPS\_SystemTemplate

<span id="page-13-0"></span>**3.2 Related standards and norms**

<span id="page-13-5"></span>[29] Specification of Basic Software Mode Manager

[30] General Specification of Basic Software Modules

[26] Basic Software Module Description Template, AUTOSAR\_TPS\_BSWModuleDescriptionTemplate.pdf

[18] Specification of FlexRay Transceiver Driver AUTOSAR\_SWS\_FlexRayTransceiver.pdf

[21] Specification of System Services Mode Management AUTOSAR\_SystemServices\_ModeManagement.pdf

14 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

15 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

AUTOSAR provides a General Specification on Basic Software modules [31] (SWS

Thus, the specification SWS BSW General shall be considered as additional and

<span id="page-14-0"></span>**3.3 Related specification**

BSW General), which is also valid for COM Manager.

required specification for COM Manager.

<span id="page-15-0"></span>**4 Constraints and assumptions**

**4.2 Applicability to car domains**

<span id="page-15-1"></span>**4.1 Limitations**

<span id="page-15-2"></span>No limitations.

No restrictions.

16 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

<span id="page-16-0"></span>**5 Dependencies to other modules**

dependencies to other modules is shown in Figure [1:](#page-16-5)

«module» Rte

«realize»

«use»

ComM

«realize»

«use»

«module» SchM

«use»

«module» FrSm

«use»

ResourceManager

«module» EthSM

«mandatory»

**5.1 File structure**

wake-up is validated.

BswM. (see [6] for details)

«use»

EthSM\_RequestComMode

«realize»

«module» ComM

Det\_ReportError

«realize»

«use»

«module» Det

«module» CanSM

<span id="page-16-5"></span><span id="page-16-4"></span>Figure 1: Communication Manager Module context view

<span id="page-16-2"></span>**5.2 AUTOSAR Runtime Environment (RTE)**

<span id="page-16-3"></span>ComM to the users (for details refer to [8]).

**5.3 ECU State Manager (EcuM)**

«mandatory»

<span id="page-16-1"></span>requested from the users, from the Bus State Manager modules.

FrSM\_MainFunction\_<FrSMCluster.ShortName> CanSM\_ComM LinSm

«realize» «realize»

«mandatory»

A context view which shows the Communication Manager Module and the

«module» Dcm

ComM\_Dcm

«realize»

«mandatory»

«mandatory»

«realize»

Rte Dcm\_ComM NvM\_ReadBlock

ComM\_BusSM

«realize»

«mandatory»

The Communication Manager Module requests the communication capabilities,

Every user can request a Communication Mode. The RTE propagates the user request to the ComM module and the Communication Mode indications from the

EcuM is responsible to validate wake-up events and send an indication to ComM if a

Communication allowed and shutdown of ECU is handled by EcuM together with

«module» LinSM

«use»

«realize»

«module» NvM

«realize»

«mandatory»

NvM\_WriteBlock

«mandatory»

«realize»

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

17 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

AUTOSAR CP Release 4.4.0

ComM\_EcuM

«use»

«mandatory»

«realize»

«realize»

«use»

BswM\_RequestMode

«module» EcuM

> «module» BswM

<span id="page-17-0"></span>**5.4 Basic Software Mode Manager (BswM)**

lists of BswM to be able to request ComM modes via BswM.

PNC state changes to the BswM.⌋ ()

**5.5 NVRAM Manager**

Management.

NVRAM.

<span id="page-17-3"></span>Modes.

**5.7 LIN State Manager**

the Communication Mode to a bus state.

The BswM realizes two functionalities Mode Arbitration and Mode Control to allow the application of an Application Mode Management and a Vehicle Mode

The BswM propagates user requests to the ComM module, if configured in the action

The BswM controls the PDU Groups in the AUTOSAR Communication Module

[**SWS\_ComM\_00976**] ⌈ ComM indicates all channel main state changes and all

<span id="page-17-1"></span>If EcuM-Flex is used, BswM will indicate to ComM if communication is allowed or not.

The ComM module uses the NVRAM Manager to store and read non-volatile data.

*Comment:* The NVRAM Manager must be initialized after a power up or reset of the

The DCM performs the scheduling of diagnostic PDUs. The DCM acts as a user by requesting Communication Mode COMM\_FULL\_COMMUNICATION via a "DCM\_ActiveDiagnostic" indication if diagnostics shall be performed. The DCM does not provide an API to start/stop sending and receiving but guarantees that the communication capabilities are according to the ComM module Communication

The LIN State Manager controls the actual states of the LIN bus that correspond to a Communication Mode of the ComM module. The ComM module requests a Communication Mode from the LIN State Manager and the LIN State Manager maps

ECU. It must be initialized before ComM, as when ComM is initialized, ComM assumes that NVRAM is ready to be used, and that it can read back non-volatile configuration data. When ComM is de-initialized, it writes non-volatile data to

(COM), if the call of Com\_IpduGroupControl is configured in the action list.

For details on initial values of the NVRAM data refer to Chapter [10.](#page-110-0)

<span id="page-17-2"></span>**5.6 Diagnostic Communication Manager (DCM)**

18 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

The CAN State Manager controls the actual states of the CAN bus that correspond to a Communication Mode of the ComM module. The ComM module requests a Communication Mode from the CAN State Manager and the CAN State Manager

The FlexRay State Manager controls the actual states of the FlexRay bus that correspond to a Communication Mode of the ComM module. The ComM module requests a Communication Mode from the FlexRay State Manager and the FlexRay

The Ethernet State Manager controls the actual states of the Ethernet bus that correspond to a Communication Mode of the ComM module. The ComM module requests a Communication Mode from the Ethernet State Manager and the Ethernet

The ComM module uses the NM to synchronize the control of communication

The DET provides services for reporting development, runtime, and transient errors.

**[SWS\_ComM\_00975]** ⌈ The AUTOSAR Communication module (COM) shall be

used to distribute the status information about PNCs using COM signals.⌋ ()

<span id="page-18-0"></span>**5.8 CAN State Manager**

**5.9 FlexRay State Manager**

**5.10Ethernet State Manager**

**5.11Network Management (NM)**

**5.12Default Error Tracer (DET)**

**5.13Communication (COM)**

<span id="page-18-5"></span>(see Section [7.8\)](#page-58-0)

<span id="page-18-1"></span>maps the Communication Mode to a bus state.

<span id="page-18-2"></span>State Manager maps the Communication Mode to a bus state.

<span id="page-18-3"></span>State Manager maps the Communication Mode to a bus state.

<span id="page-18-4"></span>capabilities across the network (synchronous start-up and shutdown).

19 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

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

20 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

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

21 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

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

22 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

SWS\_ComM\_00499

SWS\_ComM\_00499

SWS\_ComM\_00649, SWS\_ComM\_00863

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

SWS\_ComM\_00108, SWS\_ComM\_00224

are not to be initialized during startup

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

provide a counter for inhibited communication requests

channels to the Communication Manager

coordinate multiple communication

provide an API allowing collecting

communication requests

each physical channel

SRS\_BSW\_00438 Configuration data shall be defined in a structure

SRS\_BSW\_00441 Naming convention for type, macro and function

physical channels

SRS\_ModeMgm\_09071 It shall be possible to limit communication

SRS\_ModeMgm\_09080 Each physical channel shall be controlled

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

SRS\_ModeMgm\_09156 It shall be provided an API to retrieve the

channels

SRS\_BSW\_00439 Enable BSW modules to handle interrupts

23 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

number of inhibited "Full Communication"

SWS\_ComM\_00124, SWS\_ComM\_00156, SWS\_ComM\_00163

SWS\_ComM\_00664

SWS\_ComM\_00176

SWS\_ComM\_00164, SWS\_ComM\_00959

SWS\_ComM\_00165

SWS\_ComM\_00165

SWS\_ComM\_00165, SWS\_ComM\_01014, SWS\_ComM\_01015

mode requests

communication mode limitation,

independently for each physical channel

support users that are connected to no

able to handle the Partial Networks on

arbitrate and coordinate requests from users on physical channel and users on

state machine shall be instantiated

internal and external PNC activation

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

24 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

<span id="page-24-0"></span>**7 Functional specification**

[SWS\\_ComM\\_00110\)](#page-75-2).⌋ ()

since release 2.0.

[SWS\\_ComM\\_00079\)](#page-76-1).

channel.⌋ (SRS\_ModeMgm\_09083)

channel.⌋ (SRS\_ModeMgm\_09083)

The Communication Manager (ComM) module simplifies the resource management for the users, whereat users may be runnable entities, SW-Cs, the BswM (e.g. SW-C

<span id="page-24-2"></span>**[SWS\_ComM\_00867]** ⌈ The ComM shall provide three different Communication

<span id="page-24-1"></span>**[SWS\_ComM\_00151]** ⌈ For a user it shall only be possible to request the

*Rationale for [SWS\\_ComM\\_00151:](#page-24-1)* The Communication Mode

<span id="page-24-3"></span>**[SWS\_ComM\_00868]** ⌈ The Communication Mode

*Note:* The possibility to request COMM\_SILENT\_COMMUNICATION mode is removed

*Comment:* The ComM module allows querying the Communication Mode requested by a particular user (see ComM\_GetRequestedComMode(),

*Comment:* The ComM module allows querying the actual Communication Mode of a channel (see ComM\_GetCurrentComMode(), [SWS\\_ComM\\_00083\)](#page-77-2)

**[SWS\_ComM\_00845]** ⌈ In COMM\_FULL\_COMMUNICATION mode, the ComM module

**[SWS\_ComM\_00846]** ⌈ In COMM\_NO\_COMMUNICATION mode, the ComM module

<span id="page-24-4"></span>**[SWS\_ComM\_00686]** ⌈ If at least one of multiple independent user requests

shall allow transmission and reception on the affected physical

shall prevent transmission and reception on the affected physical

demands a higher Communication Mode (see [SWS\\_ComM\\_00867](#page-24-2) and [SWS\\_ComM\\_00868\)](#page-24-3), the ComM module shall set this higher

Modes. The highest Communication Mode shall be COMM\_FULL\_COMMUNICATION. The lowest Communication Mode shall be

Communication Modes COMM\_NO\_COMMUNICATION and COMM\_FULL\_COMMUNICATION (see ComM\_RequestComMode(),

COMM\_SILENT\_COMMUNICATION and sub-modes/sub-states are only

COMM\_SILENT\_COMMUNICATION shall only be used for network

request via BswM) or DCM (communication needed to diagnostic purpose).

COMM\_NO\_COMMUNICATION.⌋ (SRS\_ModeMgm\_09083)

necessary for synchronization with AUTOSAR NM.

synchronization.⌋ (SRS\_ModeMgm\_09083)

25 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

Communication Mode as the target Communication

requests according to the "highest wins" strategy: COMM\_FULL\_COMMUNICATION Communication Mode overrules

latest user request of the same user shall overwrite an old user request

ComMNmVariant=FULL|LIGHT|NONE [\(ECUC\\_ComM\\_00568\)](#page-126-1), an

COMM\_FULL\_COMMUNICATION request for the specified communication

(evaluated according to [SWS\\_ComM\\_00686\)](#page-24-4) per communication channel. This target mode can differ temporarily from the actual mode controlled by

*Rationale for [SWS\\_ComM\\_00686:](#page-24-4)* ComM coordinates multiple independent user

**[SWS\_ComM\_00500]** ⌈ The ComM module shall not queue user requests. The

DCM\_ActiveDiagnostic indication shall be treated as a

channel (see ComM\_DCM\_ActiveDiagnostic(channel)*,*

**[SWS\_ComM\_00092]** ⌈ There shall be one Communication Mode target state

*Comment:* Mode switching by the corresponding Bus State Manager module takes

ComM\_GetCurrentComMode() (see [SWS\\_ComM\\_00083\)](#page-77-2) to the Bus State Manager module(s) for the channel(s) the user are configured to (see

corresponding Bus State Manager module since the ComM module does

knowledge about channels. This feature is necessary for privileged SW-Cs, which (have to) know about the system topology, e.g. system diagnostic

the corresponding Bus State Manager module.⌋ ()

<span id="page-25-1"></span>**[SWS\_ComM\_00084]** ⌈ The ComM module shall propagate a call of

also [SWS\\_ComM\\_00176](#page-77-3) and [SWS\\_ComM\\_00798\)](#page-77-4)⌋ ()

*Rationale for [SWS\\_ComM\\_00084:](#page-25-1)* State requests have to be propagated to the

*Comment*: This feature is not used by a "normal SW-C" because they don't have

time and a mode inhibition can be active.

not control the actual bus state.

functions.

*Rationale for [SWS\\_ComM\\_00866:](#page-25-0)* If more channels needed for diagnostic purpose, DCM needs to indicate DCM\_ActiveDiagnostic for each channel.

Mode.⌋ (SRS\_ModeMgm\_09078)

COMM\_NO\_COMMUNICATION.

even if the request is not finished.⌋ ()

<span id="page-25-0"></span>**[SWS\_ComM\_00866]** ⌈ If configuration parameter

[SWS\\_ComM\\_00873\)](#page-83-1).⌋ ()

26 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

<span id="page-25-2"></span>**[SWS\_ComM\_00884]** ⌈ The ComM module shall store status if communication for a

channel is allowed or not allowed in separate CommunicationAllowed boolean flags for all supported channels. The default value after ComM

initialization shall be communication is not allowed, i.e.

in [SWS\\_ComM\\_00884](#page-25-2) shall be provided to ComM in ComM\_CommunicationAllowed(<channel>, TRUE|FALSE)[\(SWS\\_ComM\\_00871\)](#page-85-2) indications.⌋ ()

<span id="page-26-0"></span>**[SWS\_ComM\_00885]** ⌈ Status changes for communication allowed or not allowed

CommunicationAllowed=FALSE.⌋ ()

27 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

28 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

ComMPncSupport is set to TRUE. (see [ECUC\\_ComM\\_00839\)](#page-115-0).⌋ ()

**[SWS\_ComM\_00911]** ⌈ Enabling or disabling of the PNC functionality shall be postbuild configurable using the parameter ComMPncEnabled (see

<span id="page-27-0"></span>**7.1 Partial Network Cluster Management**

represent the communication mode of a PNC.

ComM users are used to request and release the PNCs.

COM bit vector by means of a COM signal to ComM.

Deactivation of single FlexRay ECU is not possible.

[ECUC\\_ComM\\_00878\)](#page-118-2).⌋ ()

<span id="page-27-2"></span>**7.1.2 Partial Network Cluster Management Functionality**

**[SWS\_ComM\_00910]** ⌈ PNC functionality shall only exist if the parameter

AUTOSAR SWS CAN NM and AUTOSAR SWS FlexRay NM.

ComM implements a state machine for each partial network cluster (PNC) to

Each PNC has its own state. The state definitions are related to the states of ComM

The status of all PNCs on the nodes of a system channel is exchanged via network

Each PNC uses a dedicated bit position within a bit vector in the NM user data on CAN and FlexRay. If a PNC is requested by a local ComM user on the node, the node sets the corresponding bit in the NM user data to 1. If the PNC is not requested anymore; the node sets the corresponding bit in the NM user data to 0. The BusNms collect and aggregate the NM user data for the PNCs and provide the status via a

Each PNC uses the same bit position in the NM user data on every system channel with NM. ComM uses two types of bit vector named EIRA and ERA to exchange PNC status information. The definition of "EIRA" and "ERA" are located in the

ComM requests and releases the system communication bus channels needed for a

Enabling or disabling the partial network cluster management in the node shall be

Partial networking shall be supported on the bus types CAN, FlexRay. Activation and deactivation of the I-PDU groups of the PNCs on a FlexRay node is required to avoid false timeouts. Starting and Stopping of I-PDU groups in COM are handled in BSWM.

<span id="page-27-1"></span>**7.1.1 Overview**

for a simple mapping.

management user data.

PNC on a node.

post-build configurable.

Comment: The ComM module notifies the BswM about every state change of the

**[SWS\_ComM\_00982]** ⌈ For exchanging PNC status information, bit vectors shall be used. (i.e. only one signal containing a maximum of 56 PNC status

*Comment*: ComM expects that the PNC bit vector is configured as an array of type uint8\_n, see config parameter ComMPncComSignalRef.

**[SWS\_ComM\_00825]** ⌈ The byteIndex and bitIndex, in which a bit corresponding to

*Hint:* The value of <PNC Vector Offset> (and <PNC Vector Length>, if needed) can be obtained from the <Bus> Network Management modules configuration. *Comment*: SWS\_ComM\_00825 defines only the calculation of the byteIndex and

**[SWS\_ComM\_00984]** ⌈ ComM receives the bit vectors (signals) which can be

ComMPncComSignalKind EIRA or ERA using Com\_ReceiveSignal()⌋ ()

PNC (result of the PNC state machine) via one or more communications busses using one or more COM signals ,as a bit vector, containing a bit which represents the status of the PNC with ComMPncComSignalDirection "TX" assigned to this PNC. (For more details, refer to [Figure 2: PNC State](#page-30-0) 

**[SWS\_ComM\_00986]** ⌈ The ComM shall provide the API ComM\_COMCbk\_<sn>() to

**[SWS\_ComM\_00916]** ⌈ The ComM module shall be able to distribute the status of a

one ComMPncId resides, shall be determined as follows: byteIndex=(ComMPncId div 8) - <PNC Vector Offset>

[SWS\\_ComM\\_00908\)](#page-29-0)

information bits).⌋ ()

[Machine\)](#page-30-0)⌋ ()

<span id="page-28-0"></span>**7.1.3 ComM PNC state machine**

bitIndex=(ComMPncId mod 8)⌋ ()

bitIndex, not how it shall be implemented.

indicate a change of signal(s) within the module communication.⌋ ()

PNC state machine by calling BswM\_ComM\_CurrentPncMode(). (refer to

29 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

**[SWS\_ComM\_00953]** ⌈ If the PNC functionality is enabled using the configuration

related actions (channel related actions, see Chapter 7.3).⌋ ()

**[SWS\_ComM\_00909]** ⌈ For every Partial Network, only one PNC state machine

of the amount of ComMChannels).⌋ ()

parameter ComMPncEnabled set to TRUE (see [ECUC\\_ComM\\_00878\)](#page-118-2), all actions related to PNC changes shall be executed before the channel

shall be implemented (i.e. One PNC state machine per PNC, independent

**[SWS\_ComM\_00920]** ⌈ The ComM module shall support up to 56 PNC state

COMM\_PNC\_FULL\_COMMUNICATION and COMM\_PNC\_NO\_COMMUNICATION.⌋ ()

**[SWS\_ComM\_00924]** ⌈ The PNC state machine shall consist of the two main states

**[SWS\_ComM\_00907]** ⌈ The PNC main state COMM\_PNC\_FULL\_COMMUNICATION shall consist of the sub states COMM\_PNC\_PREPARE\_SLEEP, COMM\_PNC\_READY\_SLEEP and COMM\_PNC\_REQUESTED.⌋ ()

<span id="page-29-0"></span>**[SWS\_ComM\_00908]** ⌈ Every state change (listed within the ComM\_PncModeType), excluding entering of the main state COMM\_PNC\_NO\_COMMUNICATION

BswM\_ComM\_CurrentPncMode() with the entered PNC state.⌋ ()

triggered by a call to ComM\_RequestComMode() shall be executed in the

bitvectors with signal type "EIRA" equals '1', then the bit corresponding to

ComMPncGatewayType is set to COMM\_GATEWAY\_TYPE\_ACTIVE for a ComMChannel and at least one bit corresponding to the PNC within the Rx bitvectors with signal type "ERA" equals '1', then the bit corresponding to

AUTOSAR Communication module about a received signal containing PNC

**[SWS\_ComM\_00978]** ⌈ State transitions of the PNC state machines in ComM,

ComM\_MainFunction\_<Channel.ShortName> only.⌋ ()

*Comment*: Every PN activation triggers sending of the PN-vector n-times thus it

**[SWS\_ComM\_00944]** ⌈ If at least one bit corresponding to the PNC within the Rx

**[SWS\_ComM\_00945]** ⌈ If the configuration parameter ComMPncGatewayEnabled

**[SWS\_ComM\_00971]** ⌈ The trigger ComM\_COMCbk represents a notification by the

**[SWS\_ComM\_00972]** ⌈ The trigger "ComMUser" represents a notification about a

ComM\_MainFunction\_<Channel.ShortName> of a channel that is mapped to one or more PNCs, the requested state shall be handled in the following order:

communication request of a ComMUser by calling the API

would increase the busload without debouncing.

this PNC whithin EIRA in ComM shall be set to '1'⌋ ()

(see [ECUC\\_ComM\\_00840\)](#page-113-0) is true and the parameter

this PNC within ERA in ComM shall be set to '1'.⌋ ()

status information called ERA of EIRA.⌋ ()

ComM\_RequestComMode().⌋ ()

**[SWS\_ComM\_00987]** ⌈ Within the

channel

coming from PowerOff, shall be notified by the API call

machines. ⌋ ()

30 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

1. ComM user requests of ComM users mapped to one or more PNCs of that

2. ComM user requests of ComM users mapped to that channel

*Comment*: Requests are handled in main functions of those channels they affect.

**[SWS\_ComM\_00919]** ⌈ It shall be possible to assign more than one COM signal

container ComMPncComSignal (see [ECUC\\_ComM\\_00881\)](#page-130-1).⌋ ()

*Rational:* This allows the configurator to assign e.g. one EIRA and n ERAs to one

*Comment*: The different IDs of EIRA can be configured to the physical supported

**[SWS\_ComM\_00827**]⌈ Regarding "Communication allowed" and mode inhibitions,

COMM\_PNC\_FULL\_COMMUNICATION

ComM\_RequestComMode() OR ComM\_COMCbk() [ComMUser = NoCom AND (NOT (PNC bit within ERAn = 1 AND ComMPncGatewayEnabled = TRUE))] /BswM\_ComM\_CurrentPncMode() Com\_SendSignal()

Release Channel Full Communication Request

ComM\_COMCbk() [PNC bit within EIRA = 1] /BswM\_ComM\_CurrentPncMode()

requests originating from a pnc state machine shall be treated like user

COMM\_PNC\_READY\_SLEEP COMM\_PNC\_PREPARE\_SLEEP

ComM\_COMCbk() [PNC bit within EIRA = 1] /BswM\_ComM\_CurrentPncMode() Stop ComMPncPrepareSleepTimer

ComM\_COMCbk() [PNC bit within EIRA = 0] /BswM\_ComM\_CurrentPncMode() Start ComMPncPrepareSleepTimer

> ComM\_EcuM\_PNCWakeUpIndication() /BswM\_ComM\_CurrentPncMode() Start ComMPncPrepareSleepTimer

ComM\_RequestComMode() OR ComM\_COMCbk() [ComMUser = FullCom OR (PNC bit within ERAn = 1 AND ComMPncGatewayEnabled = TRUE) ] /BswM\_ComM\_CurrentPncMode() Com\_SendSignal()

Channel Full Communication Request() Stop ComMPncPrepareSleepTimer

> ComM\_EcuM\_WakeUpIndication() [ComMSynchronousWakeUp = TRUE] /BswM\_ComM\_CurrentPncMode() Start ComMPncPrepareSleepTimer

ComMPncPrepareSleepTimer

/BswM\_ComM\_CurrentPncMode()

[expired]

channels FlexRay, Can1, Can2 …

COMM\_PNC\_REQUESTED

requests for the according channels.⌋ ()

containing bits representing the PNC to one PNC using the configuration

TRUE) 4. EIRA⌋ ()

PNC.

ComM\_RequestComMode() OR ComM\_COMCbk() [ComMUser = FullCom OR (PNC bit within ERAn = 1 AND ComMPncGatewayEnabled = TRUE) ] /BswM\_ComM\_CurrentPncMode() Com\_SendSignal()

ComM\_RequestComMode() OR ComM\_COMCbk() [ComMUser = FullCom OR (PNC bit within ERAn = 1 AND ComMPncGatewayEnabled = TRUE) ] /BswM\_ComM\_CurrentPncMode() Com\_SendSignal()

Channel Full Communication Request()

Channel Full Communication Request()

3. ERA (if the configuration switch ComMPncGatewayEnabled is set to

31 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

COMM\_PNC\_NO\_COMMUNICATION

PowerOff

**Figure 2: PNC State Machine**

<span id="page-30-0"></span>**7.1.3.1 Behavior in PNC main state COMM\_PNC\_NO\_COMMUNICATION**

**[SWS\_ComM\_00926]** ⌈ The PNC main state COMM\_PNC\_NO\_COMMUNICATION

The main state COMM\_PNC\_NO\_COMMUNICATION is the target state as long as

**[SWS\_ComM\_00931]** ⌈ If the API ComM\_EcuM\_WakeUpIndication() is called in

**[SWS\_ComM\_00990]** ⌈ If the API ComM\_EcuM\_WakeUpIndication() is called in

**[SWS\_ComM\_00964]**⌈ If the API ComM\_EcuM\_PNCWakeUpIndication(<PNC>) (see SWS\_ComM\_91001) is called in PNC state PNC\_NO\_COMMUNICATION, the PNC main state PNC\_NO\_COMMUNICATION shall be left and the PNC sub state

**[SWS\_ComM\_00932]** ⌈ When at least one ComMUser assigned to this PNC

COMM\_PNC\_NO\_COMMUNICATION, this state shall be left and the sub state

at least one bit representing this PNC in EIRA changes to '1', the main state

COMM\_PNC\_NO\_COMMUNICATION shall be left and the sub state

ComMPncGatewayEnabled [\(ECUC\\_ComM\\_00840\)](#page-113-0) equals TRUE.⌋ ()

COMM\_PNC\_REQUESTED shall be entered if the parameter

**[SWS\_ComM\_00933]** ⌈ When in main state COMM\_PNC\_NO\_COMMUNICATION

**[SWS\_ComM\_00934]** ⌈ When in main state COMM\_PNC\_NO\_COMMUNICATION at least one bit representing this PNC in an ERAn changes to '1', the main state

COMM\_PNC\_NO\_COMMUNICATION until the PNC request is received

PNC state COMM\_PNC\_NO\_COMMUNICATION, and the configuration switch ComMSynchronousWakeUp is set to TRUE (see [ECUC\\_ComM\\_00695\)](#page-115-1), the PNC main state COMM\_PNC\_NO\_COMMUNICATION shall be left and the PNC sub state

PNC state COMM\_PNC\_NO\_COMMUNICATION, and the configuration switch

the PNC is neither requested ECU internally nor requested externally.

ComMSynchronousWakeUp is set to FALSE, the PNC main state COMM\_PNC\_NO\_COMMUNICATION shall be the current state.⌋ ()

*Comment*: In case of asynchronous wake up, the PNC state shall stay in

shall be the default PNC state from power off.⌋ ()

COMM\_PNC\_PREPARE\_SLEEP shall be entered.⌋ ()

(PNC bit in EIRA is set to '1').

PNC\_PREPARE\_SLEEP shall be entered.⌋ ()

COMM\_PNC\_REQUESTED of the main state

requests "Full Communication" in PNC main state

COMM\_PNC\_FULL\_COMMUNICATION shall be entered.⌋ ()

COMM\_PNC\_NO\_COMMUNICATION shall be left and the

COMM\_PNC\_READY\_SLEEP shall be entered. ⌋ ()

**PowerOff**

32 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

**7.1.3.2 On entry of PNC main state COMM\_PNC\_NO\_COMMUNICATION from** 

**[SWS\_ComM\_00927]** ⌈ After switching on the power supply, main state COMM\_PNC\_NO\_COMMUNICATION shall be entered from PowerOff.⌋ ()

**7.1.3.4 On entry of PNC sub state COMM\_PNC\_REQUESTED**

**[SWS\_ComM\_00930]** ⌈ When entering the PNC sub state

**[SWS\_ComM\_00992]** ⌈ When entering the PNC sub state

PNC for the Com signals assigned to this PNC with

== COMM\_GATEWAY\_TYPE\_PASSIVE

"1".⌋ (SRS\_ModeMgm\_09243)

Full Communication.⌋ ()

"TX".⌋ ()

**7.1.3.3 Behavior in PNC main state COMM\_PNC\_FULL\_COMMUNICATION**

**[SWS\_ComM\_00929]** ⌈ All ComMChannels assigned to this PNC shall be in state

COMM\_PNC\_REQUESTED and if ComMPncGatewayEnabled = FALSE, the API Com\_SendSignal()shall be called with the value '1' for the bit representing this PNC for the Com signal assigned to this PNC with ComMPncComSignalDirection

COMM\_PNC\_REQUESTED and if ComMPncGatewayEnabled = TRUE, the API Com\_SendSignal() shall be called with the value '1' for the bits representing this

ComMPncComSignalDirection "TX" for all ComM channels related to this PNC and having ComMPncGatewayType == COMM\_GATEWAY\_TYPE\_ACTIVE.⌋ ()

<span id="page-32-1"></span>**[SWS\_ComM\_00993]** ⌈ Every time the sub state COMM\_PNC\_REQUESTED is

**[SWS\_ComM\_00164]** ⌈ If ComMPncGatewayEnabled == TRUE and either on entering COMM\_PNC\_REQUESTED or within COMM\_PNC\_REQUESTED, the API Com\_SendSignal() shall be called with the value "1" for the bit representing this PNC for the Com signal assigned to this PNC with ComMPncComSignalDirection == "TX" on all ComM channels related to this PNC where ComMPncGatewayType

if at least one ComM user assigned to this PNC request "Full Com" or at least one ComMPncComSignal received by Com\_ReceiveSignal() from a channel where

COMM\_FULL\_COMMUNICATION for all configured ComM channels for

entered from other states, ComM shall request

**7.1.3.5 Behavior in PNC sub state COMM\_PNC\_REQUESTED**

the signal attributes ComMPncComSignalDirection == "RX" and

ComMPncGatewayType == "COMM\_GATEWAY\_TYPE\_ACTIVE" is set to

<span id="page-32-0"></span>**[SWS\_ComM\_00959]** ⌈ If ComMPncGatewayEnabled == TRUE and within

ComMPncComSignalKind == "ERA" and the channel attribute

this PNC, even if the channel is already requested.⌋ ()

33 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

COMM\_PNC\_REQUESTED, the API Com\_SendSignal() shall be called with the

value "0" for the bit representing this PNC for the Com signal assigned to this PNC with ComMPncComSignalDirection == "TX" on all ComM channels related to this PNC where ComMPncGatewayType == COMM\_GATEWAY\_TYPE\_PASSIVE if all ComM users assigned to this PNC request "No Com" and all ComMPncComSignals received by Com\_ReceiveSignal() from a channel where the signal attributes ComMPncComSignalDirection == "RX" and ComMPncComSignalKind == "ERA"

"COMM\_GATEWAY\_TYPE\_ACTIVE" are set to "0".⌋ ( SRS\_ModeMgm\_09243)

**[SWS\_ComM\_00966]** ⌈ If ComM0PncVectorAvoidance is set to TRUE and if all

As long as a PNC is requested remotely (i.e. at least one bit within the ERA signal

**[SWS\_ComM\_00938]** ⌈ When all ComMUsers assigned to this PNC request "No Communication", the sub state COMM\_PNC\_REQUESTED shall be left and the sub state COMM\_PNC\_READY\_SLEEP shall be entered, if the configuration switch

**[SWS\_ComM\_00991]** ⌈ When all ComMUsers assigned to this PNC request "No

As soon as at least one signal is set back to '1' again, the ComM module shall

As long as at least one ComMUser assigned to this PNC requests "Full Communication", COMM\_PNC\_REQUESTED will be the current PNC state.

signals are set to '0' (because of [SWS\\_ComM\\_00959\)](#page-32-0) for the referenced ComMChannel(s), the ComM module shall release this ComMChannel.

ComMPncGatewayEnabled is set to TRUE (see [ECUC\\_ComM\\_00840\)](#page-113-0),

Communication" and the PNC bit in all ERAn is equal to 0, the sub state

COMM\_PNC\_READY\_SLEEP shall be entered, if the configuration switch

COMM\_PNC\_READY\_SLEEP from COMM\_PNC\_REQUESTED, the API

Com\_SendSignal() shall be called with the value '0' for the bit representing this PNC for all Com signals assigned to this PNC with ComMPncComSignalDirection

COMM\_PNC\_READY\_SLEEP from COMM\_PNC\_REQUESTED, ComM shall release the COMM\_FULL\_COMMUNICATION request for all configured ComM

assigned to this PNC equals '1') and the configuration switch

COMM\_PNC\_REQUESTED will be the current PNC state.

COMM\_PNC\_REQUESTED shall be left and the sub state

**7.1.3.6 On entry PNC sub state COMM\_PNC\_READY\_SLEEP**

**[SWS\_ComM\_00960]** ⌈ When entering the PNC sub state

**[SWS\_ComM\_00961]** ⌈ When entering the PNC sub state

ComMPncGatewayEnabled is set to FALSE.⌋ ()

ComMPncGatewayEnabled is set to TRUE.⌋ ()

"TX".⌋ ()

channels for this PNC.⌋ ()

and the channel attribute ComMPncGatewayType ==

request this ComMChannel again.⌋ ()

34 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

**7.1.3.7 Behavior in PNC sub state COMM\_PNC\_READY\_SLEEP**

COMM\_PNC\_READY\_SLEEP will be the current state.

COMM\_PNC\_PREPARE\_SLEEP shall be entered. ⌋ ()

,SRS\_ModeMgm\_09247, SRS\_ModeMgm\_09248)

be started with the configured initial value.⌋ ()

entered.⌋ ()

and no ComMUser assigned to this PNC requests "Full Communication",

As long as the PNC is requested (i.e. at least one PNC bit within EIRA equals '1')

**[SWS\_ComM\_00940]** ⌈ If the PNC is released (i.e. all PNC bits within EIRA equals '0'), the sub state COMM\_PNC\_READY\_SLEEP shall be left and the sub state

**[SWS\_ComM\_00165]**⌈ In PNC sub state COMM\_PNC\_READY\_SLEEP when at

representing this PNC in an ERAn changes to '1', this state shall be left and the sub state COMM\_PNC\_REQUESTED shall be entered.⌋ ( SRS\_ModeMgm\_09246

least one ComMUser assigned to this PNC requests "Full Communication" or ComMPncGatewayEnabled [\(ECUC\\_ComM\\_00887\)](#page-114-0) equals TRUE and one bit

**7.1.3.8 On entry of PNC sub state COMM\_PNC\_PREPARE\_SLEEP**

**7.1.3.9 Behavior in PNC sub state COMM\_PNC\_PREPARE\_SLEEP**

running and no changes in ComMUser, EIRA or ERAn occur, COMM\_PNC\_PREPARE\_SLEEP will be the current state.

**[SWS\_ComM\_00952]** ⌈ If the sub state COMM\_PNC\_PREPARE\_SLEEP is

entered, the timer ComMPncPrepareSleepTimer (see [ECUC\\_ComM\\_00841\)](#page-114-1) shall

As long as the timer ComMPncPrepareSleepTimer (see [ECUC\\_ComM\\_00841\)](#page-114-1) is

[ECUC\\_ComM\\_00841\)](#page-114-1) expires, the PNC sub state COMM\_PNC\_PREPARE\_SLEEP shall be left and the PNC main state COMM\_PNC\_NO\_COMMUNICATION shall be

**[SWS\_ComM\_00947]** ⌈ When the timer ComMPncPrepareSleepTimer (see

**[SWS\_ComM\_00948]** ⌈ When in COMM\_PNC\_PREPARE\_SLEEP at least one

**[SWS\_ComM\_00950]** ⌈ When in COMM\_PNC\_PREPARE\_SLEEP at least one PNC bit within EIRA changes to '1', the sub state COMM\_PNC\_PREPARE\_SLEEP shall be left. The timer ComMPncPrepareSleepTimer shall be stopped and the sub

ComMUser assigned to this PNC requests "Full Communication", the

ComMPncPrepareSleepTimer shall be stopped and the sub state

COMM\_PNC\_PREPARE\_SLEEP state shall be left. The timer

COMM\_PNC\_REQUESTED state shall be entered.⌋ ()

state COMM\_PNC\_READY\_SLEEP shall be entered. ⌋ ()

35 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

**[SWS\_ComM\_00951]** ⌈ When in sub state COMM\_PNC\_PREPARE\_SLEEP at

**[SWS\_ComM\_00981]** ⌈ If the configuration parameter ComMPncGatewayEnabled

(see [ECUC\\_ComM\\_00840\)](#page-113-0) is TRUE, the default gateway type shall be active

*Comment to SWS\_ComM\_00981*: It can be assumed that both signal types (i.e. ComMPncComSignalKind = EIRA and ComMPncComSignalKind = ERA) are

*Note:* Even if the configuration parameter ComMPncGatewayEnabled (see

COMM\_GATEWAY\_TYPE\_ACTIVE for a ComMChannel (see

[ECUC\\_ComM\\_00840\)](#page-113-0) is TRUE and the parameter ComMPncGatewayType is set to

[ECUC\\_ComM\\_00842\)](#page-123-0), the active PNC gateway still behaves as shown in [Figure 2:](#page-30-0) 

*Comment*: An active PNC gateway on a system channel shall be the last node on a

*Comment*: If the bit for a PNC is equal to zero in all ERAn, no other node than the

*Comment*: The passively coordinated channels exist only if they are connected to

this gateway can be set to type active or passive

(COMM\_GATEWAY\_TYPE\_ACTIVE or

one or some ComM channels type passive.

more than one PNC gateway. If the PNC gateway functionality of ComM is enabled (ComMPncGatewayEnabled = true) ComM channels mapped to

COMM\_GATEWAY\_TYPE\_PASSIVE). If a ComM channel is mapped to two different PNC gateways, only one gateway coordinates this channel actively, while the other passively. That means, a PNC gateway is always mapped to at least one ComM channel type active and may be mapped to

least one PNC bit within ERAn changes to '1' and the parameter

ComMPncPrepareSleepTimer shall be stopped and the sub state

ComMPncGatewayEnabled equals TRUE, the sub state COMM\_PNC\_PREPARE\_SLEEP shall be left. The timer

COMM\_PNC\_REQUESTED shall be entered.⌋ ()

(COMM\_GATEWAY\_TYPE\_ACTIVE).⌋ ()

**7.1.4.1 Active PNC Gateway**

system channel that releases a PNC.

PNC gateway is requesting the PNC.

**7.1.4.2 Passive PNC Gateway**

[PNC State Machine.](#page-30-0)

<span id="page-35-0"></span>**7.1.4 PNC Gateway**

configured.

36 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

User

PN

4: Configuration with Partial Network Gateway Use Case 2

Channel 2

Channel 1

*Comment*: A PNC gateway requests the PNC if a local ComM user requests the PNC

system channels of a passive PNC gateway is not equal to 0.

*Comment to [SWS\\_ComM\\_00959](#page-32-0)*: A PNC gateway calculates the PNCs bit value in

channel, but sets the PNC's bit to '0' according to the rules of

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

[SWS\\_ComM\\_00959.](#page-32-0)

<span id="page-36-0"></span>**7.1.5 ComM User to PNC Relations**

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

or at least one PNC bit within ERA originate from the actively coordinated

the ERA Tx bitvectors to be sent for a passively coordinated channel, in the same manner as the bit value in ERA for an actively coordinated

37 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

**[SWS\_ComM\_00994]** ⌈ No restrictions from the configuration of the BusNm Filter for

<span id="page-36-2"></span><span id="page-36-1"></span>Figure 3: User to Partial network and channel Mapping Use Cases

7: Configuration without Partial Network and EthIfSwitch - Portgroup control via Channel request

partial networking shall apply to ComM user assignment to PNCs.⌋ ()

[ECUC\\_ComM\\_00876\)](#page-130-2).⌋ ()

**[SWS\_ComM\_00912]** ⌈ It shall be possible to map a configurable amount of ComMUsers to one or more PNCs using the parameter ComMUserPerPnc (see

AUTOSAR CP Release 4.4.0

User

Channel

5: Configuration without Partial Network

*Comment*: The BusNM Filter configuration shall be independant from the ComM PNC

Rational: This enables waking up a PNC without being a member of the PNC, e.g. if a node just triggers a wake up of a PNC but the node is not kept awake by the PNC

**[SWS\_ComM\_00995]** ⌈ It shall be possible to map a configurable amount of

*Comment*: The existing mapping of ComM users to system channels shall still be possible for backward compatibility. (i.e. the configuration containers will stay

**[SWS\_ComM\_00913]** ⌈ It shall be possible to map a configurable amount of PNC(s)

**[SWS\_ComM\_00996]** ⌈ It shall not be possible to map a ComMUsers to a PNC and in addition to a ComM channel which is already referenced by the PNC (see figure [3](#page-36-2)

Rational: Avoid redundant configuration since the channel is implicitly already

**[SWS\_ComM\_CONSTR\_00001]** ⌈ ComM channel's that are referenced by a PNC are not allowed to be referenced by any ComMUsers, if the PNC references at least one EthIfSwitchPortGroup (see figure [3](#page-36-2) Use Case 6). A configuration tool shall reject such a configuration as invalid (error). This constraint is only valid for a host ecu that control an Ethernet switch. In all other UseCases ComMChannels can be referenced

(EcuInstance.ethSwitchPortGroupDerivation==TRUE), then the SwitchPortGroups are switched by the EthIf\_SwitchPortGroupRequestMode API and not by a channel

Typically, every PNCSignal is sent / received on ComMChannels which are linked to

However, this is not mandatory, but it is also allowed having a configuration where: - PNCSignal can be sent on a ComMChannel which is \_NOT\_ linked to this

ComMUsers to one or more ComM channels using the parameter

to a configurable amount of ComM channels using the parameter

ComMChannelPerPnc (see [ECUC\\_ComM\\_00880\)](#page-129-1).⌋ ()

*Rational:* If using PNC and SwitchPortGroups were derived

**7.1.6 Partial Networking Configuration Hints**

configuration.

untouched)

Use Case 2)⌋ ()

<span id="page-37-0"></span>request.

this PNC.

PNC.

this PNC.

referenced by the PNC.

by a PNC's and ComMUsers. ⌋ ()

and other nodes keep the PNC awake

ComMUserPerChannel.⌋ ()

38 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

- A PNCSignal can be received via a ComMChannel which is \_NOT\_ linked to

<span id="page-38-0"></span>**7.2 ComM channel state machine**

CAN remains inactive.

transceiver.

**[SWS\_ComM\_00979]** ⌈ If the optional PNC functionality is enabled (see

the current state is already "Full communication".⌋ ()

channel related actions are executed. ⌋ ()

[ECUC\\_ComM\\_00883\)](#page-131-0), all PNC actions shall be performed before the

[ECUC\\_ComM\\_00886\)](#page-127-0), if the "FULL Communication" is requested due to a change in the PNC state machine to COMM\_PNC\_REQUESTED (see [SWS\\_COMM\\_00993\)](#page-32-1) API Nm\_NetworkRequest() shall be called, even if

<span id="page-38-2"></span>**[SWS\_ComM\_00980]** ⌈ If the parameter ComMPncNmRequest equals TRUE (see

Rationale: It is the trigger to enable the NM to transmit the NM message immediately n-times (n=configurable) to ensure a wake up and a synchronization of the PNC

> shown in Figure [4](#page-39-1) with requirements as listed in Table [1](#page-40-0) for every communication channel independently.⌋ (SRS\_ModeMgm\_09080)

*Rationale for [SWS\\_ComM\\_00051:](#page-38-1)* Needed communication capability of channels may be different, thus the controlling must be independent.

*Use Case for [SWS\\_ComM\\_00051:](#page-38-1)* On an ECU with CAN and LIN channel, only the

LIN requires full communication to request e.g. sensor values while the

<span id="page-38-1"></span>**[SWS\_ComM\_00051]** ⌈ ComM shall implement one channel state machine as

39 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

ComM\_RequestComMode(<user>, COMM\_FULL\_COMMUNICATION) [Communication limitation enabled]

COMM\_FULL\_COMMUNICATION

COMM\_FULL\_COM\_NETWORK\_REQUESTED COMM\_FULL\_COM\_READY\_SLEEP

ComM\_DCM\_ActiveDiagnostic(ChX)

ComM\_RequestComMode(<user>, COMM\_FULL\_COMMUNICATION) [Communication limitation disabled]

Timer ComMTMinFullComModeDuration has

No user request ComM\_RequestComMode(<user>, COMM\_FULL\_COMMUNICATION) and No ComM\_DCM\_ActiveDiagnostic(ChX) [ComMNmVariant = FULL]

No user request ComM\_RequestComMode (<user>, COMM\_FUL [ComMNmVariant =

expired No user request ComM\_RequestComMode(<user>, COMM\_FULL\_COMMUNICATION) and No ComM\_DCM\_ActiveDiagnostic(ChX) [ComMNmVariant = LIGHT | NONE]

LINSLAVE]

COMM\_NO\_COMMUNICATION

ComM\_RequestComMode(<user>, ComM\_Nm\_BusSleepMode(ChX)

ComM\_Nm\_BusSleepMode(ChX)

ComM\_Nm\_NetworkMode(ChX)

ComM\_RequestComMode(<user>, COMM\_NO\_COMMUNICATION)

> ComM\_RequestComMode(<user>, COMM\_NO\_COMMUNICATION)

Entering state: [SWS\\_ComM\\_00898,](#page-43-1) [SWS\\_ComM\\_00313,](#page-43-2) [SWS\\_ComM\\_00073,](#page-43-3)

In sub-state COMM\_NO\_COM\_NO\_PENDING\_REQUEST: [SWS\\_ComM\\_00875,](#page-44-0) [SWS\\_ComM\\_00876,](#page-44-1) [SWS\\_ComM\\_00893,](#page-44-2) [SWS\\_ComM\\_00894,](#page-44-3) [SWS\\_ComM\\_00694,](#page-45-0) [SWS\\_ComM\\_01014,](#page-45-1)

In sub-state COMM\_NO\_COM\_REQUEST\_PENDING: [SWS\\_ComM\\_00895](#page-45-3) [,SWS\\_ComM\\_00897](#page-45-4)

[SWS\\_ComM\\_00878](#page-46-3) [SWS\\_ComM\\_00295,](#page-47-1)

Entering state: [SWS\\_ComM\\_00071](#page-46-1) In state: [SWS\\_ComM\\_00877,](#page-46-2)

[SWS\\_ComM\\_00288](#page-43-4)

[SWS\\_ComM\\_01015](#page-45-2)

COMM\_NO\_COM\_REQUEST\_PENDING COMM\_NO\_COM\_NO\_PENDING\_REQUEST

ComM\_EcuM\_PNCWakeUpIndication(PNC)or ComM\_EcuM\_WakeUpIndication(ChX) or ComM\_Nm\_RestartIndication(ChX) or ComM\_Nm\_NetworkStartIndication(ChX)

ComM\_RequestComMode(<user>, COMM\_FULL\_COMMUNICATION) [Communication limitation disabled]

ComM\_DCM\_ActiveDiagnostic(ChX)

COMM\_FULL\_COMMUNICATION canceled

COMM\_SILENT\_COMMUNICATION

ComM\_Nm\_PrepareBusSleepMode(ChX)

[ComMNmVariant = PASSIVE] Communication limitation requested [No active Diagnostic on ChX]

COMM\_NO\_COMMUNICATION)

ComM\_DCM\_ActiveDiagnostic(ChX)

Pending request for

**State Section / Requirement**

ComM state machine for Channel X ChX - Channel ID <user> - A user configured to ChX

ComM\_RequestComMode(<user>, COMM\_FULL\_COMMUNICATION)

<span id="page-39-0"></span>Figure 4: ComM channel state machine

COMM\_NO\_COMMUNICATION [7.2.2](#page-43-0)

COMM\_SILENT\_COMMUNICATION [7.2.3](#page-46-0)

ComM\_RequestComMode(<user>, COMM\_FULL\_COMMUNICATION) [Communication limitation disabled]

[EcuM entered RUN for the channel] [CommunicationAllowed=TRUE]

ComM\_RequestComMode(<user>, COMM\_FULL\_COMMUNICATION)

<span id="page-39-1"></span>PNC - PNC Id

40 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

AUTOSAR CP Release 4.4.0

[ComMBusType = COMM\_BUS\_TYPE\_INTERNAL]

Timer ComMLightTimeout has expired [ComMNmVariant = LIGHT]

ComM\_BusSM\_BusSleepMode(ChX) [ComMNmVariant = LINSLAVE]

[SWS\\_ComM\\_00296](#page-47-2)

[SWS\\_ComM\\_00826](#page-48-0)

[SWS\\_ComM\\_00890](#page-50-1)

[SWS\\_ComM\\_00883](#page-51-3)

[SWS\\_ComM\\_01015](#page-45-2)

[SWS\\_ComM\\_00665](#page-48-2)

[SWS\\_ComM\\_00826](#page-48-0)

[SWS\\_ComM\\_00637](#page-47-4)

[SWS\\_ComM\\_00296](#page-47-2)

[SWS\\_ComM\\_00295](#page-47-1)

<span id="page-40-0"></span>Table 1: Link to detailed explanation of the channel state machine resp. transition

[7.2.4.1](#page-48-1)

[7.2.4.2](#page-50-2)

Entering state: [SWS\\_ComM\\_00069](#page-47-3) In state: [SWS\\_ComM\\_00637,](#page-47-4)

In sub-state: [SWS\\_ComM\\_00869,](#page-49-0)

sub-state COMM\_FULL\_COM\_READY\_SLEEP Entering sub-state: [SWS\\_ComM\\_00133](#page-50-3) In sub-state: [SWS\\_ComM\\_00610,](#page-51-0)

sub-state COMM\_FULL\_COM\_NETWORK\_REQUESTED:

[SWS\\_ComM\\_00870,](#page-49-1) [SWS\\_ComM\\_00665,](#page-48-2) [SWS\\_ComM\\_00888,](#page-50-0) [SWS\\_ComM\\_00889,](#page-49-2)

[SWS\\_ComM\\_00671,](#page-51-1) [SWS\\_ComM\\_00882,](#page-51-2)

[SWS\\_ComM\\_00893,](#page-44-2) [SWS\\_ComM\\_00894,](#page-44-3) [SWS\\_ComM\\_00694,](#page-45-0) [SWS\\_ComM\\_00875](#page-44-0) [SWS\\_ComM\\_00876,](#page-44-1) [SWS\\_ComM\\_01014,](#page-45-1)

[SWS\\_ComM\\_00882,](#page-51-2) [SWS\\_ComM\\_00883](#page-51-3)

[SWS\\_ComM\\_00610,](#page-51-0) [SWS\\_ComM\\_00671](#page-51-1)

[SWS\\_ComM\\_00877,](#page-46-2) [SWS\\_ComM\\_00878](#page-46-3)

COMM\_FULL\_COMMUNICATION [7.2.4](#page-47-0)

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

41 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

<span id="page-41-0"></span>**[SWS\_ComM\_00879]** ⌈ The ComM channel state machine shall consist of the three

<span id="page-41-1"></span>**[SWS\_ComM\_00880]** ⌈ The COMM\_FULL\_COMMUNICATION state shall have

**[SWS\_ComM\_00881]** ⌈ The COMM\_NO\_COMMUNICATION state shall have two

sub-states COMM\_NO\_COM\_REQUEST\_PENDING and

COMM\_NO\_COM\_NO\_PENDING\_REQUEST⌋ ()

because this ECU stops sending application signals.

*Comment*: The main states present an abstracted status of communication

**[SWS\_ComM\_00485]** ⌈ The default state for each ComM channel state machine

<span id="page-41-2"></span>**[SWS\_ComM\_00896]** ⌈ Each ComM channel state machine shall only evaluate its corresponding communication status flag CommunicationAllowed

> [\(SWS\\_ComM\\_00871\)](#page-85-2) indication has no visible effect if the channel is not in sub-state COMM\_NO\_COM\_REQUEST\_PENDING, i.e. ComM channel state machine will not immediately change to state COMM\_NO\_COMMUNICATION if

ComM\_CommunicationAllowed(<channel>,FALSE)

in another state as e.g. COMM\_FULL\_COMMUNICATION

**[SWS\_ComM\_00472]** ⌈ Main state changes (see [SWS\\_ComM\\_00879\)](#page-41-0) shall be

*Comment*: If more than one user is related to the corresponding channel state

indicated to the users with the corresponding notifications (see section [8.6.1.5](#page-89-0) and [8.6.1.6\)](#page-90-1). Exception: Default state after initialization, see

COMM\_NO\_COMMUNICATION, COMM\_SILENT\_COMMUNICATION and

two sub-states COMM\_FULL\_COM\_NETWORK\_REQUESTED and

COMM\_FULL\_COM\_READY\_SLEEP and COMM\_SILENT\_COMMUNICATION are necessary to synchronize a communication shutdown on the bus. If only one ECU switches the communication off, the others store errors

capabilities per channel, which are in focus of the users' interests. The substates represent intermediate states, which perform activities to support a synchronized transition with external partners and managing protocols (e.g.

main states corresponding to the Communication Modes:

COMM\_FULL\_COMMUNICATION. ⌋ ()

COMM\_FULL\_COM\_READY\_SLEEP. ⌋ ()

*Rationale for [SWS\\_ComM\\_00879](#page-41-0) and [SWS\\_ComM\\_00880:](#page-41-1)*

shall be COMM\_NO\_COMMUNICATION.⌋ ()

COMM\_NO\_COM\_REQUEST\_PENDING.⌋ ()

*Rationale for [SWS\\_ComM\\_00896:](#page-41-2)* A

[SWS\\_ComM\\_00313.](#page-43-2)⌋ ()

according to [SWS\\_ComM\\_00884](#page-25-2) in sub-state

NM)

42 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

machine, the ComM module has to perform a Fan-out to all users.

**NM** (COMM\_NM\_VARIANT=FULL)

requested

released

released

**[SWS\_ComM\_00191]** ⌈ The internal functionality of the ComM channel state

wins" strategy) of the ComM channel state machine.⌋ ()

<span id="page-42-1"></span>Table 2: Granted communication capabilities in the corresponding modes

**Transmission**

COMM\_FULL\_COMMUNICATION On On Bus communication

COMM\_SILENT\_COMMUNICATION Off On Bus communication

COMM\_NO\_COMMUNICATION Off Off Bus communication

the channel/network the ComM channel state machine is responsible for).

*Note for section 7.1.1 - 7.1.3:* Each ComM channel state machine is responsible to handle one channel/network with a connected Bus State Manager ("corresponding" =

*Note for section 7.1.1 - 7.1.3:* The ComM module contains one or several ComM channel state machine(s). ComM channel state machine communicates directly with

A ComM channel could reference other ComM channels. The reference is configurable by setting ComMManageReference (see [ECUC\\_ComM\\_00893\)](#page-124-0). The source ComM channel of a ComMManageReference is called "managing channel" and the target ComM channel is called "managed channel". A managing channel could reference 0..n managed channel. A managed channel could only be referenced

This is used to support use cases, were a managing channel handle the interaction

ComMNmVariant of a managing channel is set to FULL (see

ComMNmVariant of a managed channel is set to LIGHT, since the managing

COMM\_GATEWAY\_TYPE\_ACTIVE nor COMM\_GATEWAY\_TYPE\_PASSIVE (see

*Note:* The following limitation have to be considered for a managing channel:

*Note:* The following limitations have to be considered for a managed channel:

ComMPncGatewayType of a managed channel is neither set to

channel is responsible for the interaction with the NmChannel (see

its connected Bus State Manager, other interfaces are handled by the ComM

<span id="page-42-0"></span>**7.2.1 ComM managed and managing channels**

with the NM module and the managed channel has no NM.

is shown in Table [2.](#page-42-1)

**Communication Mode Message** 

module.

by 0..1 managing channel.

[ECUC\\_ComM\\_00568\)](#page-126-1)

[ECUC\\_ComM\\_00568\)](#page-126-1)

[ECUC\\_ComM\\_00842\)](#page-123-0)

An overview of the requested communication capabilities in the Corresponding Mode

**Message Reception**

machine(s) shall be invisible for the users. The user neither needs nor shall get any information about the internal mechanisms and rules (e.g. "highest

43 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

AUTOSAR CP Release 4.4.0

**Wake-up/Restart capability**

 User/diagnostic request Network indication

 User/diagnostic request Passive wake-up

N/A

44 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

<span id="page-43-0"></span>**7.2.2 Behavior in state COMM\_NO\_COMMUNICATION**

users via RTE or BswM.⌋ ()

see [SWS\\_ComM\\_00829\)](#page-91-3))*.*⌋ ()

Nm\_NetworkRelease()*.*⌋ ()

has not yet released it.

State Manager module.

partial networks.

channels.

channel state machine shall go to sub-state COMM\_NO\_COM\_NO\_PENDING\_REQUEST.⌋ ()

<span id="page-43-1"></span>**[SWS\_ComM\_00898]** ⌈ On entering state COMM\_NO\_COMMUNICATION the ComM

<span id="page-43-2"></span>**[SWS\_ComM\_00313]** ⌈ On entering state COMM\_NO\_COMMUNICATION by default

*Rationale for [SWS\\_ComM\\_00313](#page-43-2)*: The RTE is not yet initialized at this point in time.

<span id="page-43-3"></span>**[SWS\_ComM\_00073]** ⌈ On entering state COMM\_NO\_COMMUNICATION the ComM

*Rationale for [SWS\\_ComM\\_00073](#page-43-3):* The COMM\_NO\_COMMUNICATION mode forbids

<span id="page-43-4"></span>**[SWS\_ComM\_00288]** ⌈ On entering state COMM\_NO\_COMMUNICATION and configuration parameter ComMNmVariant=FULL (see

network from the Network Management module,

Note: Nm\_NetworkRelease is needed if ComM has requested the Nm

sending and receiving of bus communication PDUs for the corresponding

[ECUC\\_ComM\\_00568\)](#page-126-1) the ComM module shall request release of the

(Nm\_NetworkRequest or Nm\_PassiveStartup) for that channel before and

*[SWS\\_ComM\\_00876:](#page-44-1)* FlexRay shutdown cannot be interrupted to avoid

not request bus communication for the configured channel from the Bus

*Rationale for [SWS\\_ComM\\_00073,](#page-43-3) [SWS\\_COMM\\_00288](#page-43-4) , [SWS\\_ComM\\_00875](#page-44-0) and* 

*Comment*: In state COMM\_NO\_COMMUNICATION ComM channel state machine may

*Use Case for above Comment*: The ECU is performing control functions locally

without participation in bus communication.

channel state machine shall switch off the transmission and reception capability. This shall be performed by the ComM channel state machine requesting the corresponding Communication Mode from the Bus State Manager module (XXSM\_RequestComMode(network:=<channel state machine's network>, mode:= COMM\_NO\_COMMUNICATION,

after initialization, ComM module shall not indicate the mode change to

*Comment*: The communication mode is local for one channel, thus the ECU may still

**[SWS\_ComM\_00875]** ⌈ In sub-state COMM\_NO\_COM\_NO\_PENDING\_REQUEST and

<span id="page-44-1"></span>**[SWS\_ComM\_00876]** ⌈ In sub-state COMM\_NO\_COM\_NO\_PENDING\_REQUEST

channel state machine shall immediately switch to sub-state

*Rationale for [SWS\\_ComM\\_00876:](#page-44-1)* A potential communication limitation (see Section

*Note for [SWS\\_ComM\\_00876:](#page-44-1)* For diagnostic activation it is assumed that diagnostic tester keeps the bus awake, therefore no special handling needed for

<span id="page-44-2"></span>**[SWS\_ComM\_00893]** ⌈ If ComM\_EcuM\_WakeUpIndication is called in sub-state

state machine of the referencing managing channel (see [ECUC\\_ComM\\_00893\)](#page-124-0) shall also be switched to sub-state

switch to sub-state COMM\_NO\_COM\_REQUEST\_PENDING.

that communication starts as soon as possible after a bus wake up.

COMM\_NO\_COM\_NO\_PENDING\_REQUEST and configuration parameter ComMSynchronousWakeUp=FALSE (see [ECUC\\_ComM\\_00695\)](#page-115-1), the ComM module shall switch the requested ComM channel state machine (resp. channels) to sub-state COMM\_NO\_COM\_REQUEST\_PENDING. If the indicated ComM channel is a managed channel, then the ComM channel

COMM\_NO\_COM\_REQUEST\_PENDING.⌋ (SRS\_ModeMgm\_09087)

the NM module indicates a restart, ComM\_Nm\_RestartIndication() [SWS\\_ComM\\_00792,](#page-83-2) the ComM channel state machine shall immediately

<span id="page-44-3"></span>**[SWS\_ComM\_00894]** ⌈ In sub-state COMM\_NO\_COM\_NO\_PENDING\_REQUEST and

,configuration parameter ComMNmVariant=FULL|LIGHT|NONE (see

ComM\_DCM\_ActiveDiagnostic (see [SWS\\_ComM\\_00873\)](#page-83-1), the ComM

[7.3.1\)](#page-52-1) shall temporarily be inactive during an active diagnostic session (see

user requests COMM\_FULL\_COMMUNICATION and communication limitation is disabled (see Section [7.3.1\)](#page-52-1), the ComM channel state machine shall immediately switch to sub-state COMM\_NO\_COM\_REQUEST\_PENDING. If the requested ComM channel is a managed channel that is not referenced by a ComMPnc, then also the ComM channel state machine of the referencing

communicate via other channels.

<span id="page-44-0"></span>**7.2.2.1 COMM\_NO\_COM\_NO\_PENDING\_REQUEST sub-state**

managing channel shall be requested with COMM\_FULL\_COMMUNICATION.⌋ ()

[ECUC\\_ComM\\_00568\)](#page-126-1) and DCM indicate

COMM\_NO\_COM\_REQUEST\_PENDING.⌋ ()

[SWS\\_ComM\\_00182\)](#page-53-0)

managed channelS.

⌋ (SRS\_ModeMgm\_09087)

45 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

*Rationale for [SWS\\_ComM\\_00893](#page-44-2) and [SWS\\_ComM\\_00894:](#page-44-3)* It must be guaranteed

*Comment*: The ComM channel state machine switches immediately to sub-state COMM\_FULL\_COM\_NETWORK\_REQUESTED after entering the COMM\_FULL\_COMMUNICATION state. If no user requests

toggling between COMM\_NO\_COMMUNICATION and

system, before possible user requests occur.

SWS\_ComM\_91001) is called in sub-state

ComMPncS reference always both types (see [31] constr\_3484)

SWS\_ComM\_91001) is called in sub-state

<span id="page-45-3"></span>**7.2.2.2 COMM\_NO\_COM\_REQUEST\_PENDING sub-state**

shall immediately switch to state COMM\_FULL\_COMMUNICATION.⌋ ()

referenced by the PNC to sub-state

module timer for

COMM\_FULL\_COMMUNICATION mode, the AUTOSAR NM resp. the ComM

ComMTMinFullComModeDuration([ECUC\\_ComM\\_00557\)](#page-116-0) prevent

<span id="page-45-0"></span>**[SWS\_ComM\_00694]** ⌈ If ComM\_EcuM\_WakeUpIndication is called in sub-state

<span id="page-45-1"></span>**[SWS\_ComM\_01014]** ⌈ If ComM\_EcuM\_PNCWakeUpIndication(<PNC>) (see

ComMSynchronousWakeUp=FALSE [\(ECUC\\_ComM\\_00695\)](#page-115-1) and

COMM\_NO\_COM\_REQUEST\_PENDING⌋ (SRS\_ModeMgm\_09248)

*Note for [SWS\\_ComM\\_01014:](#page-45-1)* This includes ComM channel state machines of managing channels, which are referenced by the indicated managed channels, as

<span id="page-45-2"></span>**[SWS\_ComM\_01015]** ⌈ If ComM\_EcuM\_PNCWakeUpIndication(<PNC>) (see

ComMSynchronousWakeUp=TRUE (ECUC\_ComM\_00695) and

COMM\_NO\_COM\_REQUEST\_PENDING.⌋ ( SRS\_ModeMgm\_09248)

**[SWS\_ComM\_00895]** ⌈ In sub-state COMM\_NO\_COM\_REQUEST\_PENDING the ComM channel state machine shall evaluate its corresponding CommunicationAllowed flag, stored and set according to [SWS\\_ComM\\_00884](#page-25-2) and [SWS\\_ComM\\_00885.](#page-26-0) If evaluated to CommunicationAllowed=TRUE, the ComM channel state machine

COMM\_NO\_COM\_NO\_PENDING\_REQUEST and configuration parameters

ComMPncSupport=TRUE (see ECUC\_ComM\_00839), the ComM module shall switch all ComM channel state machines (resp. channels) to sub-state

COMM\_FULL\_COMMUNICATION to overcome the init-/start-up time of the

COMM\_NO\_COM\_NO\_PENDING\_REQUEST and configuration parameter ComMSynchronousWakeUp=TRUE [\(ECUC\\_ComM\\_00695\)](#page-115-1), the ComM module shall switch all ComM channel state machines (resp. channels) to sub-state COMM\_NO\_COM\_REQUEST\_PENDING.(SRS\_ModeMgm\_09248)

COMM\_NO\_COM\_NO\_PENDING\_REQUEST and configuration parameters

ComMPncSupport=TRUE [\(ECUC\\_ComM\\_00839\)](#page-115-0), the ComM module shall switch these ComM channel state machines (resp. channels) which are

46 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

<span id="page-45-4"></span>**[SWS\_ComM\_00897]** ⌈ In sub-state COMM\_NO\_COM\_REQUEST\_PENDING and no longer any valid pending request for COMM\_FULL\_COMMUNICATION, the ComM

channel state machine shall switch back to default sub-state

COMM\_FULL\_COMMUNICATION.⌋ ()

[SWS\\_ComM\\_00871\)](#page-85-2) or DCM indicated

now canceled with

<span id="page-46-0"></span>(see [SWS\\_ComM\\_00874\)](#page-83-3).

COMM\_NO\_COM\_NO\_PENDING\_REQUEST. A managing channel shall additionally only switch back to default sub-state COMM\_NO\_COM\_NO\_PENDING\_REQUEST, if also all its referenced managed channels (see [ECUC\\_ComM\\_00893\)](#page-124-0) that are not

*Rationale for [SWS\\_ComM\\_00897:](#page-45-4)* The possibility to switch back to default sub-state

ComM\_DCM\_ActiveDiagnostic(<channel>) (see [SWS\\_ComM\\_00873\)](#page-83-1), but

[SWS\\_ComM\\_00871\)](#page-85-2) or DCM ComM\_DCM\_InactiveDiagnostic(<channel>)

<span id="page-46-1"></span>**[SWS\_ComM\_00071]** ⌈ On entering state COMM\_SILENT\_COMMUNICATION the

network>, mode:= COMM\_SILENT\_COMMUNICATION)

*Rationale for [SWS\\_ComM\\_00071:](#page-46-1)* The COMM\_SILENT\_COMMUNICATION mode

*Comment:* It may happen that nothing is received (e.g. during bus off) despite

<span id="page-46-2"></span>**[SWS\_ComM\_00877]** ⌈ In state COMM\_SILENT\_COMMUNICATION and user

*Use Case***:** Shut down coordination with means of the NM module (prepare bus sleep

requests COMM\_FULL\_COMMUNICATION and communication limitation is disabled (see Section [7.3.1\)](#page-52-1), the ComM channel state machine shall switch

parameter ComMNmVariant=FULL|LIGHT|NONE [\(ECUC\\_ComM\\_00568\)](#page-126-1)

ComM channel state machine shall switch off the transmission capability (and keep reception capability on). This shall be performed by the ComM channel state machine requesting the corresponding Communication Mode

(XXSM\_RequestComMode(network:=<channel state machine's

permits receiving of bus communication PDUs and forbids sending of bus

referenced by a ComMPnc have no longer any valid pending request for

if communication for some reason was never allowed. E.g. transition to

ComM\_RequestComMode(<user>,COMM\_FULL\_COMMUNICATION)(see

ComM\_RequestComMode(<user>,COMM\_NO\_COMMUNICATION) (see

COMM\_NO\_COM\_REQUEST\_PENDING triggered by user request for

**7.2.3 Behaviour in state COMM\_SILENT\_COMMUNICATION**

from the Bus State Manager module

receiving capability is switched on.

to state COMM\_FULL\_COMMUNICATION.⌋ ()

[SWS\\_ComM\\_00829\)](#page-91-3).⌋ ()

communication PDUs.

and DCM indicate

state).

47 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

<span id="page-46-3"></span>**[SWS\_ComM\_00878]** ⌈ In state COMM\_SILENT\_COMMUNICATION ,configuration

ComM\_DCM\_ActiveDiagnostic([SWS\\_ComM\\_00873\)](#page-83-1), the ComM

*Rationale for [SWS\\_ComM\\_00878:](#page-46-3)* A potential communication limitation (see Section

<span id="page-47-1"></span>**[SWS\_ComM\_00295]** ⌈ In state COMM\_SILENT\_COMMUNICATION and the Network

state machine shall switch to state COMM\_NO\_COMMUNICATION.⌋ ()

<span id="page-47-2"></span>**[SWS\_ComM\_00296]** ⌈ In state COMM\_SILENT\_COMMUNICATION and the Network

Manager module indicates See ComM\_Nm\_NetworkMode()

<span id="page-47-5"></span>**[SWS\_ComM\_00899]** ⌈ On entering state COMM\_FULL\_COMMUNICATION the

COMM\_FULL\_COM\_NETWORK\_REQUESTED, if not a specific sub-state is specified in

COMM\_SILENT\_COMMUNICATION, the ComM channel state machine can switch directly to sub-state COMM\_FULL\_COM\_READY\_SLEEP, if specified in the transition,

<span id="page-47-3"></span>**[SWS\_ComM\_00069]** ⌈ On entering state COMM\_FULL\_COMMUNICATION the

COMM\_FULL\_COMMUNICATION) [SWS\\_ComM\\_00829\)](#page-91-3)*.*

ComM channel state machine shall switch on the transmission and

*Rationale for [SWS\\_ComM\\_00069:](#page-47-3)* The COMM\_FULL\_COMMUNICATION mode permits

<span id="page-47-4"></span>**[SWS\_ComM\_00637]** ⌈ In state COMM\_FULL\_COMMUNICATION and the Network

Manager module indicates ComM\_Nm\_BusSleepMode()

sending and receiving of bus communication PDUs for the corresponding

[SWS\\_ComM\\_00392,](#page-82-0) the ComM channel state machine shall switch to state

reception capability. This shall be performed by the ComM channel state machine requesting the corresponding Communication Mode from the Bus State Manager module (XXSM\_RequestComMode(network:=<channel

> ⌋()

COMM\_FULL\_COMMUNICATION and sub-state

COMM\_FULL\_COM\_READY\_SLEEP.⌋ ()

ComM channel state machine shall go to sub-state

*Rationale for [SWS\\_ComM\\_00899:](#page-47-5)* When switching from

state machine's network>, mode:=

COMM\_NO\_COMMUNICATION.⌋ ()

the transition.⌋ ()

see [SWS\\_ComM\\_00296.](#page-47-2)

channels.

<span id="page-47-0"></span>**7.2.4 Behaviour in state COMM\_FULL\_COMMUNICATION**

[7.3.1\)](#page-52-1) shall temporarily be inactive during an active diagnostic session, see

ComM\_Nm\_BusSleepMode()([SWS\\_ComM\\_00392\)](#page-82-0), the ComM channel

[SWS\\_ComM\\_00390,](#page-82-1) the ComM channel state machine shall switch to state

channel state machine shall switch to state

COMM\_FULL\_COMMUNICATION.⌋ ()

[SWS\\_ComM\\_00182](#page-53-0)

Manager module indicates

48 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

*Rationale for [SWS\\_ComM\\_00637:](#page-47-4)* A user may request to keep the bus awake "too

**[SWS\_ComM\_01018]**⌈ In state COMM\_FULL\_COMMUNICATION and configuration

module indicates ComM\_BusSm\_BusSleepMode() (see

<span id="page-48-0"></span>**[SWS\_ComM\_00826]**⌈ In COMM\_FULL\_COMMUNICATION and configuration

cluster already agreed to shutdown).

state COMM\_NO\_COMMUNICATION.⌋ ()

the Network Manager module indicates

<span id="page-48-1"></span>**7.2.4.1 COMM\_FULL\_COM\_NETWORK\_REQUESTED sub-state**

COMM\_FULL\_COM\_NETWORK\_REQUESTED from

ComM\_EcuM\_PNCWakeUpIndication(<PNC>) (see SWS\_ComM\_91001), the ComM module shall request

channel>) (see [ECUC\\_ComM\\_00893\)](#page-124-0) from the Network

**[SWS\_ComM\_00886]** ⌈ On entering sub-state

<span id="page-48-2"></span>**[SWS\_ComM\_00665]** ⌈ On entering sub-state

[SWS\\_ComM\\_00275\)](#page-84-1) or by

Management.⌋ ()

started.⌋ ()

late" (NM is not able to send a vote to keep the bus awake because the

parameter ComMNmVariant=LINSLAVE and the Bus State Manager

SWS\_ComM\_91000), the ComM channel state machine shall switch to

parameter ComMNmVariant=FULL|PASSIVE [\(ECUC\\_ComM\\_00568\)](#page-126-1) and

ComM\_Nm\_PrepareBusSleepMode() [\(SWS\\_ComM\\_00391\)](#page-82-2), the ComM state machine shall switch to state COMM\_SILENT\_COMMUNICATION.⌋ ()

received before an active request is released via Nm\_NetworkRelease(),

Rationale for [SWS\\_ComM\\_00826:](#page-48-0) ComM\_Nm\_PrepareBusSleepMode() cannot be

and a PASSIVE channel cannot be woken up by an active wake-up,

COMM\_FULL\_COM\_NETWORK\_REQUESTED and configuration parameter ComMNmVariant=LIGHT|NONE [\(ECUC\\_ComM\\_00568\)](#page-126-1), the timer for ComMTMinFullComModeDuration ([ECUC\\_ComM\\_00557\)](#page-116-0) shall be

COMM\_NO\_COM\_REQUEST\_PENDING and EcuM module has indicated a wake-up by ComM\_EcuM\_WakeUpIndication(<channel>) (see

Nm\_PassiveStartup(<channel>) from the Network Management. If the indicated ComM channel is a managed channel, the ComM module shall request Nm\_PassiveStartup(<referencing managing

therefore it is safe to assume that the transition is always valid.

49 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

**[SWS\_ComM\_01016]**⌈ If the indicated ComM channel is a managed channel, the

ComM module shall request Nm\_PassiveStartup(<referencing

managing channel>) (see [ECUC\\_ComM\\_00893\)](#page-124-0) from the Network

COMM\_FULL\_COM\_NETWORK\_REQUESTED and Nm module has indicated a

Nm\_PassiveStartup(<channel>) from the Network Management⌋ ()

COMM\_FULL\_COM\_NETWORK\_REQUESTED and Nm module has indicated a Network start, ComM\_Nm\_NetworkStartIndication(<channel>)

Nm\_PassiveStartup(<channel>) from the Network Management⌋ ()

ComM\_Nm\_NetworkStartIndication() as "race condition" error (see

COMM\_FULL\_COM\_NETWORK\_REQUESTED from another state or substate, if configuration parameter ComMNmVariant=FULL [\(ECUC\\_ComM\\_00568\)](#page-126-1)

ComM\_RequestComMode(<user>,COMM\_FULL\_COMMUNICATION)

Nm\_NetworkRequest(<channel>) from the Network Management for

restart, ComM\_Nm\_RestartIndication(<channel>) [\(SWS\\_ComM\\_00792\)](#page-83-2), the ComM module shall request

[\(SWS\\_ComM\\_00383\)](#page-81-3), the ComM module shall request

([SWS\\_ComM\\_00110\)](#page-75-2) the ComM module shall request

the corresponding NM channel.⌋ (SRS\_ModeMgm\_00049)

indicated ComM\_DCM\_ActiveDiagnostic(<channel>) [\(SWS\\_ComM\\_00873\)](#page-83-1), the ComM module shall request

the corresponding NM channel.⌋ (SRS\_ModeMgm\_00049)

configuration parameter ComMNmVariant=LIGHT|NONE

<span id="page-49-2"></span>**[SWS\_ComM\_00889]** ⌈ In sub-state COMM\_FULL\_COM\_NETWORK\_REQUESTED and

*Note:* Additionally Nm\_NetworkRequest may be invoked due to [SWS\\_ComM\\_00980.](#page-38-2)

COMM\_FULL\_COM\_NETWORK\_REQUESTED, if configuration parameter ComMNmVariant=FULL [\(ECUC\\_ComM\\_00568\)](#page-126-1) and the DCM has

Nm\_NetworkRequest(<channel>) from the Network Management for

ComMTMinFullComModeDuration([ECUC\\_ComM\\_00557\)](#page-116-0) has expired

ComM\_RequestComMode(<user>,COMM\_FULL\_COMMUNICATION) and

ComM\_DCM\_ActiveDiagnostic(<channel>)[\(SWS\\_ComM\\_00873\)](#page-83-1), the

*Comment for [SWS\\_ComM\\_00903:](#page-49-3)* This is not a "normal" transition to COMM\_FULL\_COMMUNICATION, ComM handle

Management.⌋ ()

section [7.6.1\)](#page-57-1)

**[SWS\_ComM\_00902]** ⌈ On entering sub-state

<span id="page-49-3"></span>**[SWS\_ComM\_00903]** ⌈ On entering sub-state

<span id="page-49-0"></span>**[SWS\_ComM\_00869]** ⌈ On entering sub-state

and if a user has requested

<span id="page-49-1"></span>**[SWS\_ComM\_00870]** ⌈ On entering sub-state

[\(ECUC\\_ComM\\_00568\)](#page-126-1) and timer for

and no user request

the DCM does not indicate

50 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

ComM channel state machine shall switch to sub-state

configuration parameter ComMNmVariant=FULL (see

ComM\_DCM\_ActiveDiagnostic(<channel>)(see

channel the state machine shall switch to sub-state

that are not referenced by a ComMPnc have no user request

*Rationale for [SWS\\_ComM\\_00888:](#page-50-0)* No timer needed if AUTOSAR NM is used. This

**[SWS\_ComM\_01017]**⌈ In sub-state COMM\_FULL\_COM\_NETWORK\_REQUESTED and

**[SWS\_ComM\_00915]**⌈ In sub-state COMM\_FULL\_COM\_NETWORK\_REQUESTED and

<span id="page-50-1"></span>**[SWS\_ComM\_00890]** ⌈ In sub-state COMM\_FULL\_COM\_NETWORK\_REQUESTED and

channel state machine shall immediately switch to sub-state COMM\_FULL\_COM\_READY\_SLEEP and cancel the timer for

and communication limitation is requested (see section [7.3.1\)](#page-52-1), ComM

configuration parameter ComMNmVariant=LINSLAVE

ComM channel state machine shall switch to sub-state

configuration parameter ComMNmVariant=PASSIVE

sub-state COMM\_FULL\_COM\_READY\_SLEEP.⌋ ()

[\(ECUC\\_ComM\\_00568\)](#page-126-1) and no user request

COMM\_FULL\_COM\_READY\_SLEEP.⌋ ()

ComMTMinFullComModeDuration.⌋ ()

<span id="page-50-3"></span><span id="page-50-2"></span>**7.2.4.2 COMM\_FULL\_COM\_READY\_SLEEP sub-state**

the DCM does not indicate

[ECUC\\_ComM\\_00568\)](#page-126-1) and no user request

ComMTMinFullComModeDuration has not expired the sub-state shall be

ComM\_RequestComMode(<user>,COMM\_FULL\_COMMUNICATION) and

[SWS\\_ComM\\_00873\)](#page-83-1), the ComM channel state machine shall switch to sub-state COMM\_FULL\_COM\_READY\_SLEEP. If the channel is a managing

COMM\_FULL\_COM\_READY\_SLEEP only if additional all managed channels

ComM\_RequestComMode(<user>,COMM\_FULL\_COMMUNICATION).⌋ ()

avoids redundant functionality because AUTOSAR NM also ensures this

ComM\_RequestComMode(<user>,COMM\_FULL\_COMMUNICATION), the

[\(ECUC\\_ComM\\_00568\)](#page-126-1), the ComM channel state machine shall switch to

ComM\_DCM\_ActiveDiagnostic(<channel>)(see [SWS\\_ComM\\_00873\)](#page-83-1)

<span id="page-50-0"></span>**[SWS\_ComM\_00888]** ⌈ In sub-state COMM\_FULL\_COM\_NETWORK\_REQUESTED and

COMM\_FULL\_COM\_READY\_SLEEP.⌋ ()

*Rationale for [SWS\\_ComM\\_00889:](#page-49-2)* As long as timer for

kept, to prevent toggling.

the DCM does not indicate

functionality

51 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

**[SWS\_ComM\_00133]** ⌈ On entering sub-state COMM\_FULL\_COM\_READY\_SLEEP and configuration parameter ComMNmVariant=FULL (see [ECUC\\_ComM\\_00568\)](#page-126-1), the ComM module shall request

Nm\_NetworkRelease() from the Network Management for the

**[SWS\_ComM\_00891]** ⌈ On entering sub-state COMM\_FULL\_COM\_READY\_SLEEP and configuration parameter ComMNmVariant=LIGHT (see

<span id="page-51-0"></span>**[SWS\_ComM\_00610]** ⌈ In sub-state COMM\_FULL\_COM\_READY\_SLEEP and configuration parameter ComMNmVariant=LIGHT (see

<span id="page-51-1"></span>**[SWS\_ComM\_00671]** ⌈ In sub-state COMM\_FULL\_COM\_READY\_SLEEP and

[ECUC\\_ComM\\_00568\)](#page-126-1), the timer for ComMNmLightTimeout (see

[ECUC\\_ComM\\_00568\)](#page-126-1) and the timer for ComMNmLightTimeout (see [ECUC\\_ComM\\_00606\)](#page-126-2) has expired, the ComM channel state machine shall

configuration parameter ComMBusType=COMM\_BUS\_TYPE\_INTERNAL

request COMM\_FULL\_COMMUNICATION and communication limitation is disabled (see Section [7.3.1\)](#page-52-1), the ComM channel state machine shall

immediately switch to sub-state COMM\_FULL\_COM\_NETWORK\_REQUESTED. If the affected ComM channel is a managed channel, then also the ComM

[\(ECUC\\_ComM\\_00567\)](#page-121-0), the ComM channel state machine shall immediately switch to state COMM\_NO\_COMMUNICATION.⌋ ()

<span id="page-51-2"></span>**[SWS\_ComM\_00882]** ⌈ In sub-state COMM\_FULL\_COM\_READY\_SLEEP and a user

channel state machine of the referencing managing channel (see [ECUC\\_ComM\\_00893\)](#page-124-0) shall immediately switch to sub-state

configuration parameter ComMNmVariant=FULL|LIGHT|NONE

ComM\_DCM\_ActiveDiagnostic([SWS\\_ComM\\_00873\)](#page-83-1), the ComM

*Rationale for [SWS\\_ComM\\_00883:](#page-51-3)* A potential communication limitation (see Section

**[SWS\_ComM\_00892]** ⌈ In sub-state COMM\_FULL\_COM\_READY\_SLEEP and

[7.3.1\)](#page-52-1) shall temporarily be inactive during an active diagnostic session, see

configuration parameter ComMNmVariant=LIGHT [\(ECUC\\_ComM\\_00568\)](#page-126-1) and a switch to sub-state COMM\_FULL\_COM\_NETWORK\_REQUESTED, due to request for COMM\_FULL\_COMMUNICATION according to requirements in

corresponding NM channels.⌋ ()

[ECUC\\_ComM\\_00606\)](#page-126-2) shall be started.⌋ ()

switch to state COMM\_NO\_COMMUNICATION.⌋ ()

COMM\_FULL\_COM\_NETWORK\_REQUESTED.⌋ ()

channel state machine shall switch to sub-state COMM\_FULL\_COM\_NETWORK\_REQUESTED.⌋ ()

[\(ECUC\\_ComM\\_00568\)](#page-126-1) and DCM indicate

[SWS\\_ComM\\_00182](#page-53-0)

<span id="page-51-3"></span>**[SWS\_ComM\_00883]** ⌈ In sub-state COMM\_FULL\_COM\_READY\_SLEEP,

52 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

[SWS\\_ComM\\_00882](#page-51-2) or [SWS\\_ComM\\_00883,](#page-51-3) the timer for

individually configurable during runtime per feature (e.g. enable wake up

*Rationale for [SWS\\_ComM\\_00470](#page-52-2)*: During runtime a change in the inhibition /

<span id="page-52-1"></span>*Comment*: Configurable with parameter ComMEcuGroupClassification (see

*Note:* 1.) The purpose of mode inhibition is to limit the communication capabilities.

2.) The following parameters are relevant to communication inhibition and

controlled by ComM\_LimitChannelToNoComMode() and

can be controlled by ComM\_PreventWakeUp(), only if ComMEcuGroupClassification enable this functionality (see

**[SWS\_ComM\_00301]** ⌈ The ComM module shall offer interfaces to request and

*Comment*: The ComM module doesn't care about who requests the mode inhibition

**[SWS\_ComM\_00488]** ⌈ It shall be possible to enable and disable the mode

functionality shall not be used by the ComM module itself.⌋ ()

but it is not a "normal" SW-C. It is a privileged SW-C or an OEM specific

inhibition for each channel (channel state machine) independently. This

ComMEcuGroupClassification enable this functionality (see

ComMNoCom: "request bit" of mode inhibition (limit to NoCom), can be

[ECUC\\_ComM\\_00563,](#page-113-1) [SWS\\_ComM\\_00163,](#page-78-1) [SWS\\_ComM\\_00124\)](#page-79-2). ComMNoWakeup: "request bit" of mode inhibition (wakeup inhibition),

 ComMEcuGroupClassification: "mask bits" of mode inhibition behavior, can be controlled by ComM\_SetECUGroupClassification(), regardless

For details see Section [7.3.1.1](#page-53-1) and Section [7.3.1.2.](#page-54-0)

ComM\_LimitECUToNoComMode(), only if

[ECUC\\_ComM\\_00563,](#page-113-1) SWS\_ComM\_00156).

of ComMNoCom and ComMNoWakeup values

release the corresponding mode inhibitions.⌋ ()

have relationship to APIs described below.

inhibition but disable limitation to no communication).⌋ ()

Use Case: Change the wakeup inhibition via diagnostics.

[ECUC\\_ComM\\_00563\)](#page-113-1).

**7.3.1 Communication inhibition**

BSW.

strategy is required in order to cope with changing conditions.

<span id="page-52-0"></span>**7.3 Extended functionality**

limitation

ComMNmLightTimeout [\(ECUC\\_ComM\\_00606\)](#page-126-2) shall be canceled.⌋ ()

<span id="page-52-2"></span>**[SWS\_ComM\_00470]** ⌈ The extended functionality described in this chapter shall be

53 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

<span id="page-53-3"></span>**[SWS\_ComM\_00839]** ⌈ The ComM module shall store the status of the user

*Comment*: SWS\_ComM\_00839 describes the desired behaviour during an active

<span id="page-53-2"></span>**[SWS\_ComM\_00840]** ⌈ The ComM module shall store the updated status of the user requests if a user releases a request during an active mode

*Rationale for [SWS\\_ComM\\_00840:](#page-53-2)* User requests shall be granted if the inhibition

*Comment*: Amount of active user requests from different users. [SWS\\_ComM\\_00840](#page-53-2) describes the desired behaviour during an active mode limitation.

<span id="page-53-0"></span>**[SWS\_ComM\_00182]** ⌈ The communication inhibition shall get temporarily inactive

ComM\_DCM\_ActiveDiagnostic(<channel>)[\(SWS\\_ComM\\_00873\)](#page-83-1) and

ComM\_DCM\_InactiveDiagnostic(<channel>)[\(SWS\\_ComM\\_00874\)](#page-83-3).

*Information:* Bus wake up inhibition in context of the ComM module means that the ComM module should take precautions against awaking other ECUs by starting the

*Rationale:* Awaking other ECUs by communication should be avoided because it is assumed that the ECU wakes up the bus because of an error (e.g. broken sensor).

*Use Case:* An error was detected on signal path of an active wake up line and this non reliable wake-up-source should not be able to awake the whole system anymore. An SW-C that controls error-reactions could set the wake up inhibition-status of related communication channels that usually get communication-requests from SW-Cs as the consequence of this event. This corrupts the forwarding of communication system-wide, based on unreliable wake up events. Or in case of application-specific system control, there is an SW-C that should switch off forwarding system wide

*Rationale for [SWS\\_ComM\\_00182:](#page-53-0)* ECUs must not fall asleep during an active

*Comment*: The DCM indicates the start of an active diagnostic session with

during an active diagnostic session.⌋ ()

the end of a diagnostic session with

requests. ⌋ ()

mode limitation.

inhibition.⌋ ()

gets disabled.

diagnostic session.

<span id="page-53-1"></span>**7.3.1.1 Bus wake up inhibition**

communication.

54 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

**[SWS\_ComM\_00302]** ⌈ Bus wake up Inhibition shall be performed by ignoring user

wakeup's by communication under conditions like e.g. transport mode.

requests.⌋ (SRS\_ModeMgm\_09089)

*Comment*: Ignoring user requests means accepting the requests but not executing them due to mode inhibition. The "highest win" strategy would apply

<span id="page-54-1"></span>**[SWS\_ComM\_00218]** ⌈ A communication request (COMM\_FULL\_COMMUNICATION) by a user shall be inhibited if the ComM Inhibition status is equal to ComMNoWakeup=TRUE [\(ECUC\\_ComM\\_00569\)](#page-123-1) for the corresponding

channel and the current state of the channel is COMM\_NO\_COMMUNICATION

inhibition-status is set but the communication channel is already active.

immediately as soon as mode inhibition is switched off (see

*Rationale for [SWS\\_ComM\\_00218:](#page-54-1)* The inhibition should not get active, if the

communication state is COMM\_FULL\_COMMUNICATION .⌋ ()

<span id="page-54-3"></span>**[SWS\_ComM\_00066]** ⌈ The ComM module shall never inhibit the "passive wake-up"

*Rationale for [SWS\\_ComM\\_00066:](#page-54-3)* It must be always possible to react on bus wake

*Comment*: Reception is switched off in COMM\_NO\_COMMUNICATION mode but the

<span id="page-54-4"></span>**[SWS\_ComM\_00157]** ⌈ ComMNoWakeup status must be stored non volatile.⌋ ()

*Rationale for [SWS\\_ComM\\_00157:](#page-54-4)* Information must be available during start-up,

**[SWS\_ComM\_00625]** ⌈ The status of the user requests shall also be updated if a

**[SWS\_ComM\_00303]** ⌈ The ComM module shall perform the limit to COMM\_NO\_COMMUNICATION mode by switching to

before the communication is active ("Full Communication" mode entered). Changing or query is only possible after start-up with active communication (usually the "master", who decides if the inhibition is active or not, is not on

<span id="page-54-2"></span>**[SWS\_ComM\_00219]** ⌈ The inhibition shall not get active if the current

*Rationale for [SWS\\_ComM\\_00219:](#page-54-2)* The bus is already awake if the current communication state is COMM\_FULL\_COMMUNICATION.

[SWS\\_ComM\\_00839](#page-53-3) and [SWS\\_ComM\\_00840\)](#page-53-2).

or COMM\_SILENT\_COMMUNICATION ⌋ ()

ups indicated by the EcuM module.

wake up capability is switched on.

capability.⌋ ()

the same ECU).

user releases a request.⌋ ()

<span id="page-54-5"></span><span id="page-54-0"></span>**7.3.1.2 Limit to COMM\_NO\_COMMUNICATION mode**

55 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

COMM\_FULL\_COM\_READY\_SLEEP state to initiate a shutdown despite user

requests for COMM\_FULL\_COMMUNICATION mode and ignoring new

*Rationale for* [SWS\\_ComM\\_00303:](#page-54-5) Forcing into COMM\_NO\_COMMUNICATION mode is

**[SWS\_ComM\_00355]**⌈ ComM shall force an ECU reset by invoking

startup.

current state.

passive wakeup.

configured (ComMResetAfterForcingNoComm=TRUE).⌋ ()

*Rationale:* It is assumed that a faulty user will not release his "Full Communication" request without a re-initialization. Keeping the "Full Communication"

*Use Case:* It is assumed that a faulty ECU keeps the bus awake. As a consequence

*Note:* [SWS\\_COMM\\_00841](#page-55-0) refers only to the state machine transitions. This means, other actions like update of the inhibition status due to a limit to

Note: [SWS\\_COMM\\_00841a](#page-55-0)nd [SWS\\_COMM\\_00842](#page-55-1) describe the behaviour if a local

**[SWS\_ComM\_00215]** ⌈ All active user requests for communication channel X shall

<span id="page-55-2"></span>**[SWS\_ComM\_00582]** ⌈ The ComM module shall clear the user requests after all the

be ignored if the ComM Inhibition ComMNoCom=TRUE (see

the COMM\_NO\_COMMUNICATION state for channel X.⌋ ()

channels that belong to the corresponding user enter

COMM\_NO\_COMMUNICATION mode.⌋ ()

to keep the bus awake, must be cleared.

ComM user requests FULL\_COM (active request) for a dedicated ComM channel. This means, limit to COMM\_NO\_COMMUNICATION shall only be performed if a channel was request actively. The limit to no communication shall not be performed, if a ComM channel is remotely kept awake due to a

[ECUC\\_ComM\\_00571\)](#page-122-0) for the corresponding channel to guarantee entering

COMM\_NO\_COMMUNICATION shall always be performed independent of the

a "network master" decides to force all ECUs to go to sleep.

<span id="page-55-0"></span>**[SWS\_ComM\_00841]** ⌈ The ComM module shall only perform the limit to COMM\_NO\_COMMUNICATION mode if the current state is

<span id="page-55-1"></span>**[SWS\_ComM\_00842]** ⌈ The ComM module shall ignore requests for limit to

COMM\_NO\_COMMUNICATION in other states than COMM\_FULL\_COM\_NETWORK\_REQUESTED.⌋ ()

COMM\_FULL\_COM\_NETWORK\_REQUESTED.⌋ ()

COMM\_FULL\_COMMUNICATION mode requests.⌋ (SRS\_ModeMgm\_09071)

needed to shut down software components, which keeps the bus awake.

BswM\_ComM\_InitiateReset() after entering "No Communication" mode if

request active leads to a toggling between network shutdown and network

56 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

*Rationale for [SWS\\_ComM\\_00582](#page-55-2)*: Stored (faulty) user requests, which are assumed

*Description*: The ComM module shall reload the default value of the ComM inhibition

*Comment*: The current ComMNoCom status for each channel shall not be stored persistently. SWS\_ComM\_00582 describes the desired behaviour after an executed

**[SWS\_ComM\_00402]** ⌈ The ComM module shall use the corresponding interfaces of the Bus State Manager modules to control the communication

<span id="page-56-1"></span>*Rationale for [SWS\\_ComM\\_00664](#page-56-2)*: Internal communication has no corresponding bus

synchronization variants (configured with ComMNmVariant, see [ECUC\\_ComM\\_00568\)](#page-126-1) LIGHT, LINSLAVE, PASSIVE and FULL

*Comment*: Only variant FULL and PASSIVE guarantees a synchronized shutdown

**NM variant Keep bus awake capability Shutdown synchronization** NONE No shutdown synchronization by ComM.

LIGHT Shutdown synchronization by ComM with

FULL ECU is allowed to keep the bus Shutdown synchronization by ComM with

between all nodes of a network. Note that since the NmIf cannot start the synchronized shutdown of coordinated networks before all networks are ready to go to sleep, requests from ComM to NmIf to release network communication on such a coordinated bus will be considered, but not always acted on directly. The NmIf will still answer with E\_OK, but network will not be released until all coordinated networks are ready to go to sleep.

ECU.

Shutdown by switching off the power of the

Synchronized by LIN master

ComMNmLightTimeout, [ECUC\\_ComM\\_00606](#page-126-2))

means of AUTOSAR NM.

means of a timeout (configured with

Shutdown synchronization by ComM with

<span id="page-56-2"></span>**[SWS\_ComM\_00664]** ⌈ The ComM module shall omit calls to control the communication capabilities if configuration parameter

[\(ECUC\\_ComM\\_00567\)](#page-121-0).⌋ (SRS\_ModeMgm\_09168)

**[SWS\_ComM\_00599]** ⌈ The ComM module shall support the shutdown

ComMBusType=COMM\_BUS\_TYPE\_INTERNAL

status from ComMNoCom (see [ECUC\\_ComM\\_00571\)](#page-122-0) during initialization.

**7.4 Bus communication management**

**7.5 Network management dependencies**

described in Table [3.](#page-57-4)⌋ ()

LINSLAVE No (but LIN State Manager

PASSIVE ECU is not allowed to keep the bus awake

restarts wakeup repetition)

capabilities.⌋ ()

interface.

<span id="page-56-0"></span>mode limitation.

57 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

<span id="page-57-4"></span>awake. means of AUTOSAR NM. Table 3: Network management variants supported by the Communication Manager

<span id="page-57-5"></span>**[SWS\_ComM\_00602]** ⌈ The ComM module shall omit calls of NM services if

*Rationale for [SWS\\_ComM\\_00602](#page-57-5)*: NM services are not available if no NM is

Nm\_NetworkRequest() from NM if configuration parameter ComMNmVariant=PASSIVE (see [ECUC\\_ComM\\_00568\)](#page-126-1).⌋ ()

Rationale for *[SWS\\_ComM\\_00667](#page-57-6)*: Service Nm\_NetworkRequest() is not

<span id="page-57-7"></span>**[SWS\_ComM\_00583]** ⌈ The ComM module shall switch channel X to COMM\_FULL\_COMMUNICATION if NM indicates

CommunicationAllowed flag is set to TRUE.⌋ ()

<span id="page-57-3"></span>**7.7.1 Inhibited Full Communication Request Counter**

ComM\_Nm\_NetworkStartIndication(<channel X>) and

*Use Case for [SWS\\_ComM\\_00583](#page-57-7)*: A node sends an NM message in "Prepare Bus

Sleep" state but other nodes are already in "Bus Sleep" state because of

<span id="page-57-6"></span>**[SWS\_ComM\_00667]** ⌈ The ComM module shall omit to call

node shutting down later.

[ECUC\\_ComM\\_00568\)](#page-126-1).⌋ ()

available.

available.

<span id="page-57-0"></span>**7.6 Bus error management**

<span id="page-57-1"></span>**7.6.1 Network Start Indication**

"race conditions".

<span id="page-57-2"></span>**7.7 Test support requirements**

*Comment*: A synchronized shutdown is not possible with the LIGHT variant thus the

ECU may continuously restart ("toggle") because of a message from a

configuration parameter ComMNmVariant=LIGHT|LINSLAVE|NONE (see

Module

58 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

<span id="page-57-8"></span>**[SWS\_ComM\_00138]** ⌈ The ComM module shall provide one Inhibit counter for all

communication modes.⌋ (SRS\_ModeMgm\_09155)

requests, which cannot be fulfilled because the system has inhibited

rejected COMM\_FULL\_COMMUNICATION mode requests. It shall count user

*Rationale for [SWS\\_ComM\\_00138](#page-57-8)*: The counter is used for detecting latent software problems related to unmotivated communication bus wake ups.

<span id="page-58-4"></span>**[SWS\_ComM\_00140]** ⌈ The Inhibit counter [\(SWS\\_ComM\\_00138\)](#page-57-8) for all rejected

**[SWS\_ComM\_00141]** ⌈ The range of the Inhibit counter [\(SWS\\_ComM\\_00138\)](#page-57-8) for

**[SWS\_ComM\_00142]** ⌈ The Inhibit counter [\(SWS\\_ComM\\_00138\)](#page-57-8) for all rejected

<span id="page-58-2"></span>**[SWS\_ComM\_00143]** ⌈ It shall be possible to read out and reset the Inhibit counter

*Use Case for [SWS\\_ComM\\_00143](#page-58-2)*: It shall be possible to read out and reset the

**[SWS\_ComM\_00234]** ⌈ The ComM module shall use the error codes of table [4](#page-58-3) to

*Type or error Relevance Related error code Value* 

Initialization failed Development COMM\_E\_INIT\_FAILED 0x4

**[SWS\_ComM\_00612]** ⌈ If ComM is not initialized, all ComM module and all API

ComM\_GetVersionInfo() (see [SWS\\_COMM\\_00370\)](#page-81-4) and ComM\_GetStatus()

<span id="page-58-3"></span>Table 4: Error classification⌋ (SRS\_BSW\_00323, SRS\_BSW\_00327,

SRS\_BSW\_00337, SRS\_BSW\_00385, SRS\_BSW\_00386)

service other than ComM\_Init() (see [SWS\\_ComM\\_00146\)](#page-73-2),

Development COMM\_E\_UNINIT 0x1

Development COMM\_E\_WRONG\_PARAMETERS 0x2

Development COMM\_E\_PARAM\_POINTER 0x3

maximum counter value is reached.⌋ ()

requests value by a ComM module API call.⌋ ()

current status of the counter by a diagnostic service.

volatile memory.⌋ ()

65535.⌋ ()

<span id="page-58-0"></span>**7.8 Error classification**

<span id="page-58-1"></span>**7.8.1 Development errors**

report errors.

wrong parameters

null pointer

API service used without module initialization

API service used with

API Service used with a

(see [SWS\\_COMM\\_00242\)](#page-74-2); shall:

- not execute their normal operation,

COMM\_FULL\_COMMUNICATION mode requests shall be stored in non-

all rejected COMM\_FULL\_COMMUNICATION mode requests shall be 0 to

COMM\_FULL\_COMMUNICATION mode requests shall stop to increment if the

[\(SWS\\_ComM\\_00138\)](#page-57-8) for all rejected COMM\_FULL\_COMMUNICATION mode

59 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

- and return E\_NOT\_OK, if it has a standard return type.⌋ (SRS\_BSW\_00406)

AUTOSAR CP Release 4.4.0

*[hex]*

**[SWS\_ComM\_00858]** ⌈ If development error detection is enabled by

<span id="page-59-0"></span>E\_NOT\_OK. ⌋( SRS\_BSW\_00406)

**7.8.2 Runtime Errors**

**7.8.3 Transient Faults**

<span id="page-59-4"></span>Module Service (ComM).

**7.10.1 Architecture**

in Figure [5:](#page-60-2)

*Rationale:*

<span id="page-59-1"></span>There are no runtime errors.

<span id="page-59-2"></span>There are no transient faults.

**7.9 Non functional requirements**

as source or object code into the AUTOSAR stack.

ComMDevErrorDetect (see [ECUC\\_ComM\\_00555\)](#page-113-2): the function shall check that the service ComM\_Init was previously called. If the check fails, the function shall raise the development error COMM\_E\_UNINIT otherwise (if DET is disabled) return

**[SWS\_ComM\_00459]** ⌈ It shall be possible to integrate the ComM module delivered

Allow high efficiency and configurability at system generation time (by

This section defines the AUTOSAR Interfaces of the Communication Manager

The overall architecture of the Communication Manager Module service is depicted

Allow IP protection and guaranteed test coverage: object code

integrator): source code.⌋ (SRS\_BSW\_00342)

<span id="page-59-3"></span>**7.10Communication Manager Module Services**

60 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

**. . .**

provide

provide

provide

... ...

ComM\_RequestMode

ComM\_CurrentMode

ComM\_ChannelWakeup

ComM\_ChannelLimitation

...

61 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

**7.10.2.2 SW-Cs only cares about the state of its communication system** In this use case, a SW-C wants to know what communication capabilities it has (expressed by a communication mode 'none', 'silent' or 'full' - see ComM\_ModeType). The SW-C finds out about that by defining a port requiring the

A SW-C that does not care about the Communication Manager Module will not require any of the interfaces defined in the ARPackage of the Communication

provide require ComM\_ECUModeLimitation

provide

<span id="page-60-2"></span><span id="page-60-1"></span><span id="page-60-0"></span>**Figure 5: ARPackage of the Communication Manager Module**

**7.10.2.1 SW-Cs does not care about the ComM module at all**

ComM\_ECUModeLimitation

ComM\_ChannelLimitation

**7.10.2 Use Cases**

SW-C

**. . .** require

require

require

require

...

ComM\_RequestMode

ComM\_CurrentMode

ComM\_ChannelWakeup

SW-C

Vehicle Mode Manager

Manager Module.

AUTOSAR CP Release 4.4.0

UR000

UM000

URnnn

UMnnn

CW000

CL000

Com Manager

modeLimitation

**Com. Manager**

UM000

**. . .**

...

...

Interface ComM\_GetCurrentComMode. Depending on the available communication capabilities, the SW-C can specify that certain runnables of the SW-C should be executed or not. The Communication Manager Module must be configured correctly (with e.g. the physical channels that this SW-C uses for its logical communication) such that it has a port that provides this information about the current communication

provide

ComM\_CurrentMode

mode to the SW-C.

SW-C

require

ComM\_CurrentMode

62 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

<span id="page-61-0"></span>**Figure 6: SW-C requests state changes to the Communication Manager Module**

UR000

UM000

**Com. Manager**

**. . .**

...

...

**7.10.2.3 SW-Cs explicitly wants to take influence on its communication** 

provide

provide

ComM\_RequestMode

ComM\_CurrentMode

**state**

SW-C

**out current communication state**

MySW-C\_Runnable\_Init(self)

following:

{

the corresponding Bus State Manager module.

'ComM\_RequestComMode' (see [SWS\\_ComM\\_00110\)](#page-75-2).⌋ ()

// SW-C wants to send and receive data

require

require

ComM\_RequestMode

ComM\_CurrentMode

63 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

e = Rte\_Call\_comRequest\_RequestComMode(COMM\_FULL\_COMMUNICATION);

For a SW-C using the "direct API" of the RTE, the SW-C could for example do the

<span id="page-62-0"></span>**Figure 7: SW-C requires state changes within the Communication Manager Module and reads** 

In this use case, the SW-C wants to explicitly take influence on the communicationstate of the physical channels it needs. The SW-C indicates this by a specific port. Through this port, the SW-C can then request the Communication Manager Module mode "No Communication" or "Full Communication". The Communication Manager Module will use these calls to request the corresponding communication mode from

**[SWS\_ComM\_00848]** ⌈ The Communication Manager Module shall provide an

AUTOSAR port to allow the request of an communication mode by calling

// successfully requested the Com Manager Module to move to

// a current ComMMode limitation forbids going into

// let's ask what the maximal allowed ComMMode is

Rte\_Call\_comRequest\_GetMaxComMode(&max);

if (e == RTE\_E\_OK)

{

};

// full communication mode

// an error occurred when

// that mode;

…

if (status == ready\_to\_sleep)

**ECU Mode Limitation**

if (e == E\_MODE\_LIMITATION)

// interacting with the Com Manager module

if (max==COMM\_NO\_COMMUNICATION)

// a more serious error occurred …

//no need to send; ready for shutdown communication

Rte\_Call\_comRequest\_RequestComMode(COMM\_NO\_COMMUNICATION);

*Comment*: Note that these APIs do not require that the SW-C has knowledge of the

**7.10.2.4 SW-C wants to interact directly with physical channels activate** 

The SW-C shall request mode from BswM. BswM will handle the direct

{

} else {

{

} else {

};

…

channels that it needs.

communication with ComM.

MySW-C\_Runnable\_Loop(self)

}; …

{

};

};

{

};

64 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

CW000

CW001

...

CL000

CL001

65 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

This section specifies the Port Interfaces that are needed to operate the

provide

provide

provide require ComM\_ECUModeLimitation

ComM\_ChannelWakeup

ComM\_ChannelLimitation

A SW-C that wants to explicitly direct the local Communication Manager Module of the ECU towards a certain state requires the client-server interface ComM\_UserRequest. Through this interface the SW-C can set the desired state of all communication channels that are relevant for that component, to "No Communication" or "Full Communication". In order to keep the SW-Cs code independent from the values of the handles that are used to identify the user towards the Communication Manager Module, these handles are not passed from the SW-C to the Communication Manager Module. Rather they are modeled as "port defined argument values" of the Provide Ports on the Communication Manager Module's side. As a consequence, these handles do not show up as arguments in the operations of the client-server interface ComM\_UserRequest. As a further

<span id="page-64-1"></span><span id="page-64-0"></span>**Figure 8: Interaction between BswM and the ComM module**

**7.10.3 Specification of Ports and Port Interfaces**

**7.10.3.1 Types used by the interfaces**

See [8.7.4](#page-97-1) [Implementation Data Types](#page-97-1)

**7.10.3.2.1General Approach**

**Basic Software**

require

require

ComM\_ChannelWakeup

ComM\_ChannelLimitation

ComM\_ECUModeLimitation

**Mode Manager**

Communication Manager Module functionality over the RTE.

**7.10.3.2 Ports and Port Interface for User Requests**

AUTOSAR CP Release 4.4.0

**Com Manager**

modeLimitation

consequence of this approach, the Communication Manager Module has a separate

**7.10.3.3 Ports and Port Interfaces for the current mode of the** 

**[SWS\_ComM\_00847]** ⌈ The Communication Manager Module shall have an

**[SWS\_ComM\_00733]** ⌈ The Communication Manager Module shall have a separate port providing the ModeSwitchInterface interface 'ComM\_CurrentMode' for each

A SW-C that wants to get informed about its current Communication Manager

**7.10.3.4 Ports and Port Interfaces for the ComM users currently requesting** 

**[SWS\_ComM\_00734]** ⌈ The Communication Manager Module shall have an optional (see [ECUC\\_ComM\\_00787\)](#page-122-1) separate port providing the sender-receiver

interface 'ComM\_CurrentChannelRequest' for each configured ComM

sender-receiver interface ComM\_CurrentChannelRequest'.

Module Mode requires the ModeSwitchInterface interface ComM\_CurrentMode.

port for each user.

<span id="page-65-0"></span>**7.10.3.2.2Data Types**

No data types are needed for this interface.

**7.10.3.2.3Port interface ComM\_UserRequest**

**Communication Manager Module**

configured user, to which a SW-C is connected. ⌋ ()

**7.10.3.3.2Port interface ComM\_CurrentMode**

**COMM\_FULL\_COMMUNICATION**

See [8.7.3.1](#page-97-2) [ComM\\_CurrentMode.](#page-97-2)

**7.10.3.4.1General approach**

channel.⌋ ()

AUTOSAR port providing the ModeSwitchInterface interface

See [8.7.2.4](#page-95-0) [ComM\\_UserRequest](#page-95-0)

**7.10.3.3.1General approach**

'ComM\_CurrentMode'.⌋ ()

66 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

Rationale for SWS\_ComM\_00734: A SW-C that wants to get informed about, which users are currently requesting COMM\_FULL\_COMMUNICATION requires the

**[SWS\_ComM\_00736]** ⌈ Whenever the set of ComM users currently requesting COMM\_FULL\_COMMUNICATION for a channel changes, the Communication Manager Module shall update the data element fullComRequestors. A change shall update the data element only, when the Communication Manager Module accepts

*Rationale for SWS\_ComM\_00736:* Requests rejected because of active

**[SWS\_ComM\_00740]** ⌈ The Communication Manager Module can be configured to

A SW-C, which plays the role of a "Mode Manager", can use this interface to change

the communication request of the ComM user.⌋ ()

See [8.7.4.4](#page-99-0) [ComM\\_UserHandleArrayType.](#page-99-0)

See [8.7.1.1](#page-91-4) [ComM\\_CurrentChannelRequest.](#page-91-4)

**7.10.3.4.3Port Interface ComM\_CurrentChannelRequest**

**7.10.3.5 Ports and Port Interface for ECU Mode Limitation**

have an AUTOSAR port providing the client-server interface

**7.10.3.6 Ports and Port Interface for Channel Wake up**

have an AUTOSAR port providing the Client-Server Interface

**7.10.3.5.2Port interface ComM\_ECUModeLimitation**

See [8.7.2.3](#page-94-0) [ComM\\_ECUModeLimitation.](#page-94-0)

**7.10.3.4.2Data Types**

**7.10.3.5.1General approach**

ComM\_ECUModeLimitation.⌋ ()

the behaviour of the entire ECU.

**7.10.3.6.1General approach**

ComM\_ChannelWakeup.⌋ ()

ModeLimitations will not lead to an update of the data element.

67 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

**[SWS\_ComM\_00747]** ⌈ The Communication Manager Module can be configured to

A SW-C playing the role of a "Mode Manager" can use this interface to configure the Communication Manager Module to take precautions against awaking other ECU's by starting the communication. In order to keep the SW-Cs code independent from the values of the handles that are used to identify a specific handle towards the Communication Manager Module, these handles are **not** passed from the SW-C to

the Communication Manager Module. Rather they are modeled as "port defined argument values" of the Provide Ports on the Communication Manager Module's side. As a consequence, these handles do not show up as arguments in the operations of the client-server interface ComM\_ChannelWakeup. As a further consequence of this approach, the Communication Manager Module has separate

**7.10.3.7 Ports and Port Interface for interface Channel Limitation**

Communication Manager Module has separate ports for each channel.

**7.10.3.7.2Port interface ComM\_ChannelLimitation**

an SW-C does *not* depend on these definitions.

See [8.7.2.1](#page-92-1) [ComM\\_ChannelLimitation.](#page-92-1)

can be generated.

have an AUTOSAR port providing the Client-Server Interface

**[SWS\_ComM\_00752]** ⌈ The Communication Manager Module can be configured to

A SW-C playing the role of a "Mode Manager" can use this interface to configure the Communication Manager Module to inhibit communication mode for a given channel. In order to keep the SW-Cs code independent from the values of the handles that are used to identify a specific handle towards the Communication Manager Module, these handles are **not** passed from the SW-C to the Communication Manager Module. Rather they are modelled as "port defined argument values" of the Provide Ports on the Communication Manager Module side. As a consequence, these handles do not show up as arguments in the operations of the client-server interface ComM\_ChannelLimitation. As a further consequence of this approach, the

ports for each channel.

**7.10.3.7.1General approach**

ComM\_ChannelLimitation.⌋ ()

**7.10.3.6.2Port interface ComM\_ChannelWakeup**

See [8.7.2.2](#page-93-0) [ComM\\_ChannelWakeup.](#page-93-0)

68 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

*Comment*: Note that these definitions can only be completed during ECU configuration (because it depends on certain configuration parameters of the Communication Manager Module, which determine the number of ports provided by the Communication Manager Module service). Also note that the implementation of

**7.10.3.8 Definition of the Service of the Communication Manager Module** This section provides guidance on the definition of the Communication Manager Module service. There are ports on both sides of the RTE. This description of the Communication Manager Module service defines the ports below the RTE. Each SW-C, which uses the Service, must contain "service ports" in its own SW-C description which will be connected to the ports of the COM Manager module, so that the RTE

/\* This is the definition of the Communication Manager Module as a service.

// port present if ComMModeLimitationEnabled (see [ECUC\\_ComM\\_00560\)](#page-114-2)

This is the 'outside-view' of the Communication Manager Module \*/

// if ComMModeLimitationEnabled (see [ECUC\\_ComM\\_00560\)](#page-114-2);

// if COMM\_WAKEUP\_INHIBITION\_ENABLED (see [ECUC\\_ComM\\_00559\)](#page-116-1)

// correspond to the index in the array COMM\_USER\_LIST used for the // configuration of the Communication Manager Module.

ProvidePort ComM\_UserRequest UR000; // (see [7.10.3.2.2\)](#page-65-0)

ProvidePort ComM\_UserRequest UR001; //(see [7.10.3.2.2\)](#page-65-0)

ProvidePort ComM\_UserRequest UR<COMM\_USER\_LIST.size-1>; ProvidePort ComM\_CurrentMode UM<COMM\_USER\_LIST.size-1>;

// port present for each channel if configured

ProvidePort ComM\_CurrentChannelRequest CR000;

InternalBehavior of the Communication Manager Module

RunnableEntity LimitECUToNoComMode

ProvidePort ComM\_CurrentChannelRequest CR<NC-1>;

// To facilitate configuration, the index of this user shall

// For each user the Communication Manager Module provides 2 ports.

// The number of users must correspond to the size of this array.

ProvidePort ComM\_ECUModeLimitation modeLimitation;

// port present for each channel

// port present for each channel

ProvidePort ComM\_ChannelWakeup CW000;

ProvidePort ComM\_CurrentMode UM000;

ProvidePort ComM\_CurrentMode UM001;

// (see ECUC\_ComM\_00787) // there are NC channels;

**7.10.4 Runnables and Entry points**

**7.10.4.1 Internal behaviour**

**[SWS\_ComM\_00745]** 

ProvidePort ComM\_ChannelWakeup CW<NC-1>;

ProvidePort ComM\_ChannelLimitation CL000;

ProvidePort ComM\_ChannelLimitation CL<NC-1>;

// there are NC channels;

**[SWS\_ComM\_00744]** 

Service ComM

…

…

…

…

<span id="page-68-0"></span>};⌋ ()

⌈

{

⌈

{

69 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

symbol "ComM\_LimitECUToNoComMode" /\* see [SWS\\_ComM\\_00124\\*](#page-79-2)/

// Runnable entities of the Communication Manager Module

This is the inside description of the Communication Manager Module. This detailed description is only needed for the configuration of the local RTE.

canbeInvokedConcurrently = FALSE

canbeInvokedConcurrently = FALSE

canbeInvokedConcurrently = FALSE

RunnableEntity SetECUGroupClassification

canbeInvokedConcurrently = FALSE

canbeInvokedConcurrently = FALSE

canbeInvokedConcurrently = FALSE

canbeInvokedConcurrently = TRUE

canbeInvokedConcurrently = TRUE

symbol "ComM\_GetRequestedComMode" canbeInvokedConcurrently = TRUE

canbeInvokedConcurrently = TRUE

// per-channel behaviour only present

RunnableEntity GetRequestedComMode

RunnableEntity GetCurrentComMode

// (see [ECUC\\_ComM\\_00560\)](#page-114-2)

// there are NC channels

PortArgument {port=CL000,

…

RunnableEntity LimitChannelToNoComMode

RunnableEntity GetInhibitionStatus

symbol "ComM\_PreventWakeup" canbeInvokedConcurrently = FALSE

RunnableEntity PreventWakeup

RunnableEntity RequestComMode

RunnableEntity GetMaxComMode

symbol "ComM\_ReadInhibitCounter" /\* see [SWS\\_ComM\\_00224](#page-79-3) \*/

symbol "ComM\_ResetInhibitCounter" /\* see [SWS\\_ComM\\_00108](#page-80-2) \*/

symbol "ComM\_SetECUGroupClassification" /\* see [SWS\\_ComM\\_00552](#page-80-3) \*/

symbol "ComM\_LimitChannelToNoComMode" /\* see [SWS\\_ComM\\_00163](#page-78-1) \*/

symbol "ComM\_GetInhibitionStatus" /\*see [SWS\\_ComM\\_00619](#page-74-3) \*/

symbol "ComM\_RequestComMode" /\* see [SWS\\_ComM\\_00110](#page-75-2) \*/

symbol "ComM\_GetMaxComMode" /\* see [SWS\\_ComM\\_00085](#page-75-3) \*/

symbol "ComM\_GetCurrentComMode" /\*see [SWS\\_ComM\\_00083](#page-77-2) \*/

modeLimitation.SetECUGroupClassification -> SetECUGroupClassification

// To facilitate configuration, the names of the channels correspond // to the index of the channel in the "Channel" container used to

// the following applies if ComMModeLimitationEnabled

// if ComMModeLimitationEnabled (see [ECUC\\_ComM\\_00560\)](#page-114-2)

CL000.LimitChannelToNoComMode -> LimitChannelToNoComMode

value.type=NetworkHandleType,

// configure the Communication Manager Module

CL000.GetInhibitionStatus -> GetInhibitionStatus

modeLimitation.LimitECUToNoComMode -> LimitECUToNoComMode modeLimitation.ReadInhibitCounter -> ReadInhibitCounter modeLimitation.ResetInhibitCounter -> ResetInhibitCounter

RunnableEntity ReadInhibitCounter

RunnableEntity ResetInhibitCounter

70 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

value.value=Channel[0].COMM\_CHANNEL\_ID}

CLnnn.LimitChannelToNoComMode -> LimitChannelToNoComMode

value.type=NetworkHandleType,

// if COMM\_WAKEUP\_INHIBITION\_ENABLED (see [ECUC\\_ComM\\_00559\)](#page-116-1)

value.type=NetworkHandleType,

value.type=NetworkHandleType,

value.value=Channel[nnn].COMM\_CHANNEL\_ID}

value.value=Channel[0].COMM\_CHANNEL\_ID}

value.value=Channel[nnn].COMM\_CHANNEL\_ID}

// Note that the exact data-type of the UserHandleType must of course

// Note that the port-argument value must be consistent with the

// be defined BEFORE RTE\_configuration, but does NOT affect the

value.type= ComM\_UserhandleType, value.value=COMM\_USER\_LIST[0]}

value.type= ComM\_UserhandleType, value.value=COMM\_USER\_LIST[n]}

*Comment*: 'modeLimitation.LimitECUToNoComMode -> LimitECUToNoComMode' is supposed to define an OperationInvokedEvent that links the OperationPrototype to

**7.10.4.2 Header file to be included by the Communication Manager Module** The RTE deals with the Communication Manager Module as with any normal SW-C. The RTE will be able to generate a header-file based on the internal-behaviour description of the Communication Manager Module which contains for instance a definition of the API's (like Rte\_Ports\_CurrentMode\_P) which are available to the Communication Manager Module. This implies that an implementation of the

Communication Manager Module must include this generated header-file.

CLnnn.GetInhibitionStatus -> GetInhibitionStatus

// per-channel behaviour only present

CW000.preventWakeUp -> PreventWakeUp

CWnnn.preventWakeUp -> PreventWakeUp

// value in the configuration COMM\_USER\_LIST

// API seen by the SW-Cs that use the service

UR000.GetRequestedComMode -> GetRequestedComMode UR000.GetCurrentComMode -> GetCurrentComMode

URnnn.GetRequestedComMode -> GetRequestedComMode URnnn.GetCurrentComMode -> GetCurrentComMode

UR000.RequestComMode -> RequestComMode UR000.GetMaxComMode -> GetMaxComMode

URnnn.RequestComMode -> RequestComMode URnnn.GetMaxComMode -> GetMaxComMode

the runnable entity that is supposed to be executed.

PortArgument {port=CLnnn,

PortArgument {port=CW000,

PortArgument {port=CWnnn,

PortArgument {port=UR000,

PortArgument {port=URnnn,

// per-user behaviour

…

…

};⌋ ()

71 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

<span id="page-71-0"></span>**8 API specification**

In this chapter all types included from the following modules are listed:

ComStackTypes.h PNCHandleType

Rte\_NvM\_Type.h NvM\_RequestResultType

*Range:* COMM\_E\_MODE\_LIMITATION 2 Function call has been successfully but mode can not

<span id="page-71-3"></span>⌋ (SRS\_BSW\_00331, SRS\_BSW\_00369, SRS\_BSW\_00377, SRS\_BSW\_00441)

**[SWS\_ComM\_00863]** ⌈ The following Data Types shall be used for the functions

be granted because of mode inhibition.

This shall be the default value after reset. This status

StandardTypes.h Std\_VersionInfoType

*Module Header File Imported Type* Com Com.h Com\_SignalIdType ComStack\_Types ComStackTypes.h NetworkHandleType

NvM Rte\_NvM\_Type.h NvM\_BlockIdType

Std\_Types StandardTypes.h Std\_ReturnType

TYPES EcuM\_StateType

The ComM API uses the following extension to Std\_ReturnType:

⌋ (SRS\_BSW\_00348, SRS\_BSW\_00357)

<span id="page-71-1"></span>**8.1 Imported types**

<span id="page-71-2"></span>**8.1.1 Standard types**

**[SWS\_ComM\_00820]** ⌈

**[SWS\_ComM\_00649]** ⌈

**8.2 Type definitions**

<span id="page-71-4"></span>Specification.⌋ (SRS\_BSW\_00441)

*Name:* ComM\_InitStatusType

*Description:* Initialization status of ComM.

**8.2.1 ComM\_InitStatusType**

*Type:* Enumeration

**[SWS\_ComM\_00668]** ⌈

*Available via:* ComM.h

*Description:* -- *Available via:* ComM.h

defined in this

UNDEFINED

72 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

shall have the value 0. COMM\_INIT 0x01 The COM Manager is initialized and usable.

*Range:* COMM\_UNINIT 0x00 The COM Manager is not initialized or not usable.

<span id="page-72-0"></span>⌋ ()

<span id="page-72-1"></span>⌋ ()

<span id="page-72-2"></span>⌋ ()

<span id="page-72-3"></span>⌋ ()

**8.2.2 ComM\_PncModeType**

*Name:* ComM\_PncModeType *Type:* Enumeration

*Description:* Current mode of a PNC

*Name:* ComM\_StateType

**[SWS\_ComM\_00673]** ⌈

*Available via:* ComM.h

**8.2.3 ComM\_StateType**

**[SWS\_ComM\_00674]** ⌈

*Type:* uint8

*Available via:* ComM.h

**8.2.4 ComM\_ConfigType**

*Type:* Structure

*Available via:* ComM.h

**8.3 Function definitions**

*Name:* ComM\_ConfigType

*Range:* implementation

specific

This is a list of functions provided for upper layer modules.

**[SWS\_ComM\_00162]** ⌈

73 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

implementation specific *Description:* This type contains the implementation-specific post build configuration structure.

*Range:* COMM\_PNC\_REQUESTED 0x00PNC is requested by a local ComM user

*Range:* COMM\_NO\_COM\_NO\_PENDING\_REQUEST 0 --

ComM states vs. Communication Modes:

*Description:* State and sub-state of ComM state machine

COMM\_PNC\_NO\_COMMUNICATION 0x03PNC does not communicate

COMM\_NO\_COM\_REQUEST\_PENDING 1 -- COMM\_FULL\_COM\_NETWORK\_REQUESTED 2 -- COMM\_FULL\_COM\_READY\_SLEEP 3 -- COMM\_SILENT\_COM 4 --

COMM\_NO\_COM\* : Communication Mode='No Communication' COMM\_FULL\_COM\*: Communication Mode='Full Communication' COMM\_SILENT\_COM: Communicatio Mode='Silent Communication'

The contents of the initialization data structure are

COMM\_PNC\_READY\_SLEEP 0x01PNC is requested by a remote ComM user COMM\_PNC\_PREPARE\_SLEEP 0x02PNC is active with no deadline monitoring

Note: All functions in this chapter requires previous initialization (ComM\_Init), except

const ComM\_ConfigType\* ConfigPtr

*Description:* Initializes the AUTOSAR Communication Manager and restarts the internal state

**[SWS\_ComM\_00793]** ⌈ Caveats of ComM\_Init(): The NVRAM Manager module

<span id="page-73-3"></span>**[SWS\_ComM\_00864]** ⌈ In ComM\_Init() ComM shall read non-volatile parameters specified in [SWS\\_ComM\\_00103](#page-88-0) from NVRAM. If no parameters are

available, ComM shall use the default values in the ComM

has to be initialized to have the possibility to "direct" access the ComM

*Parameters (in):* ConfigPtr Pointer to post-build configuration data

⌋ (SRS\_BSW\_00101, SRS\_BSW\_00358, SRS\_BSW\_00414)

the following ones: ComM\_Init

**8.3.1 ComM\_Init**

<span id="page-73-2"></span>**[SWS\_ComM\_00146]** ⌈ *Service name:* ComM\_Init

*Service ID[hex]:* 0x01

*Parameters (out):* None *Return value:* None

*Available via:* ComM.h

<span id="page-73-1"></span>**8.3.2 ComM\_DeInit**

**[SWS\_ComM\_00147]** ⌈

*Service ID[hex]:* 0x02

*Parameters (in):* None

*Parameters (out):* None *Return value:* None

*Available via:* ComM.h

*Parameters (inout):*

*Service name:* ComM\_DeInit

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

<span id="page-73-0"></span>ComM\_GetVersionInfo

*Syntax:* void ComM\_Init(

)

None

machines.

module's parameters.⌋ ()

configuration.⌋ ()

*Syntax:* void ComM\_DeInit(

)

None

void

74 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

*Description:* This API de-initializes the AUTOSAR Communication Manager.

<span id="page-74-4"></span>**[SWS\_ComM\_00794]** ⌈ De-initialization in ComM\_DeInit() shall only be performed if all channels controlled by the ComM module are in COMM\_NO\_COMMUNICATION

*Rationale for [SWS\\_ComM\\_00794:](#page-74-4)* Since the ComM\_DeInit()API cannot return an

<span id="page-74-5"></span>**[SWS\_ComM\_00865]** ⌈ In ComM\_DeInit ComM shall store non-volatile parameters

Status COMM\_UNINIT: The ComM is not initialized or not usable.

Default value after startup or after ComM\_DeInit() is called.

COMM\_INIT: The ComM is initialized and usable.

E\_NOT\_OK: Return of initialization status failed

After a call to ComM\_DeInit() ComM should have status COMM\_UNINIT, and a new call to ComM\_Init needed to make sure ComM restart internal state machines

COMM\_NO\_COMMUNICATION mode and COMM\_NO\_COM\_NO\_PENDING\_REQUEST

error message, it must be assured that all channels are in

sub-state before ComM\_DeInit()is called.

specified in [SWS\\_ComM\\_00103](#page-88-0) to NVRAM.⌋ ()

*Syntax:* Std\_ReturnType ComM\_GetStatus(

ComM\_InitStatusType\* Status

*Return value:* Std\_ReturnType E\_OK: Successfully return of initialization status

*Description:* Returns the initialization status of the AUTOSAR Communication Manager.

⌋ (SRS\_BSW\_00336)

<span id="page-74-0"></span>**8.3.3 ComM\_GetStatus**

<span id="page-74-2"></span>**[SWS\_ComM\_00242]** ⌈

*Service ID[hex]:* 0x03

*Parameters (in):* None

*Available via:* ComM.h ⌋ (SRS\_BSW\_00406)

<span id="page-74-3"></span>**[SWS\_ComM\_00619]** ⌈

*Service ID[hex]:* 0x04

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

<span id="page-74-1"></span>**8.3.4 ComM\_GetInhibitionStatus**

*Service name:* ComM\_GetInhibitionStatus

)

*Parameters (inout):*

*Parameters (out):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Service name:* ComM\_GetStatus

)

None

to defailt values.

*Syntax:* Std\_ReturnType ComM\_GetInhibitionStatus( NetworkHandleType Channel,

*Parameters (in):* Channel See NetworkHandleType

mode.

75 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

ComM\_InhibitionStatusType\* Status

E\_NOT\_OK: Return of Inhibition Status failed

*Parameters (inout):*

<span id="page-75-0"></span>⌋ ()

*Available via:* ComM.h

<span id="page-75-2"></span>**[SWS\_ComM\_00110]** ⌈

*Service ID[hex]:* 0x05

*Parameters (out):* None

*Available via:* ComM.h ⌋ (SRS\_ModeMgm\_09081)

<span id="page-75-3"></span>**[SWS\_ComM\_00085]** ⌈

*Service ID[hex]:* 0x06

**8.3.6 ComM\_GetMaxComMode**

*Service name:* ComM\_GetMaxComMode

)

*Parameters (in):*

*Parameters (inout):*

*Return value:*

<span id="page-75-1"></span>channels.⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

**8.3.5 ComM\_RequestComMode**

*Service name:* ComM\_RequestComMode

)

None

Note:

None

*Parameters (out):* Status See ComM\_InhibitionStatusType

*Description:* Returns the inhibition status of a ComM channel.

*Syntax:* Std\_ReturnType ComM\_RequestComMode(

*Description:* Requesting of a Communication Mode by a user.

communication inhibition.

*Syntax:* Std\_ReturnType ComM\_GetMaxComMode(

 ComM\_UserHandleType User, ComM\_ModeType\* ComMode

COMM\_FULL\_COMMUNICATION.

 ComM\_UserHandleType User, ComM\_ModeType ComMode

User Handle of the user who requests a mode ComMode COMM\_FULL\_COMMUNICATION

COMM\_NO\_COMMUNICATION

E\_NOT\_OK: Changing to the new mode failed

Internally mode COMM\_SILENT\_COMMUNICATION is not a valid request for a

COMM\_E\_MODE\_LIMITATION: Mode can not be granted

Std\_ReturnType E\_OK: Successfully changed to the new mode

because of mode inhibition.

The communication request could also be released due to a ComM

user, mode used for synchronization at shutdown. Valid modes are COMM\_NO\_COMMUNICATION and

**[SWS\_ComM\_00795]** ⌈ Configuration of ComM\_RequestComMode: Relationship

between users and channels. A user is statically mapped to one or more

*Return value:* Std\_ReturnType E\_OK: Successfully returned Inhibition Status

76 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

Std\_ReturnType E\_OK: Successfully returned maximum allowed Communication

E\_NOT\_OK: Return of maximum allowed Communication Mode

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Available via:* ComM.h

and [SWS\\_ComM\\_00868\)](#page-24-3).⌋ ()

**8.3.7 ComM\_GetRequestedComMode**

)

None

*Service name:* ComM\_GetRequestedComMode

None

*Parameters (out):* ComMode See ComM\_ModeType

corresponding user.

*Parameters (inout):*

*Return value:*

<span id="page-76-0"></span>channels.⌋ ()

<span id="page-76-1"></span>**[SWS\_ComM\_00079]** ⌈

*Service ID[hex]:* 0x07

*Available via:* ComM.h ⌋ (SRS\_ModeMgm\_09149)

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

⌋ ()

*Parameters (in):* User Handle of the user who requests a mode

Mode

failed

a limitation/inhibition is active). This is needed for diagnosis/debugging..

*Description:* Function to query the maximum allowed Communication Mode of the

*Use Case*: This function provides the possibility to request the maximum possible mode (e.g. user wants to check if it is possible to get "Full Communication" mode or if

**[SWS\_ComM\_00374]** ⌈ If more than one channel is linked to one user request and

the maximum allowed modes of the channels are different, then the function ComM\_GetMaxComMode shall return the lowest mode (see [SWS\\_ComM\\_00867](#page-24-2)

**[SWS\_ComM\_00796]** ⌈ Configuration of ComM\_GetMaxComMode: Relationship

between users and channels. A user is statically mapped to one or more

*Syntax:* Std\_ReturnType ComM\_GetRequestedComMode( ComM\_UserHandleType User, ComM\_ModeType\* ComMode

*Parameters (in):* User Handle of the user who requests a mode

*Parameters (out):* ComMode Name of the requested mode

corresponding user.

77 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

*Return value:* Std\_ReturnType E\_OK: Successfully returned requested Communication Mode

*Description:* Function to query the currently requested Communication Mode of the

E\_NOT\_OK: Return of requested Communication Mode failed

*Rationale for* [SWS\\_ComM\\_00079:](#page-76-1) The requested user "Communication Mode" has to be stored volatile within the Communication Manager Module itself, to prevent

*Comment*: If the Communication Manager Module would not have this service every user has to store the status on its own --> redundant and possibly inconsistent

*Note:* A user is statically mapped to one or more channels. The relationship between

Std\_ReturnType E\_OK: Successfully returned Communication Mode from

E\_NOT\_OK: Return of Communication Mode from Bus

Bus State Manager

State Manager failed

corresponding interfaces of the Bus State Managers to get the current

(Call to Bus State Manager API: XXXSM \_GetCurrentComMode(...))

*Description:* Function to query the current Communication Mode. ComM shall use the

<span id="page-77-3"></span>**[SWS\_ComM\_00176]** ⌈ If more than one channel is linked to one user request and the modes of the channels are different, the function ComM\_GetCurrentComMode

<span id="page-77-4"></span>**[SWS\_ComM\_00798]** ⌈ Configuration of ComM\_GetCurrentComMode: Relationship

between users and channels. A user is statically mapped to one or more

NetworkHandleType Channel,

<span id="page-77-0"></span>users and channels is reflected by the configuration (see [ECUC\\_ComM\\_00658\)](#page-128-2)

redundant storage of status information by the users.

storage of the same data.

<span id="page-77-2"></span>**[SWS\_ComM\_00083]** ⌈

*Service ID[hex]:* 0x08

*Available via:* ComM.h ⌋ (SRS\_ModeMgm\_09084)

**8.3.9 ComM\_PreventWakeUp**

*Service name:* ComM\_PreventWakeUp

**[SWS\_ComM\_00156]** ⌈

*Parameters (inout):*

*Return value:*

<span id="page-77-1"></span>channels.⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

**8.3.8 ComM\_GetCurrentComMode**

)

None

*Service name:* ComM\_GetCurrentComMode

*Syntax:* Std\_ReturnType ComM\_GetCurrentComMode(

*Parameters (out):* ComMode See ComM\_ModeType

 ComM\_UserHandleType User, ComM\_ModeType\* ComMode

*Parameters (in):* User Handle of the user who requests a mode

Communication Mode of the network.

shall return the lowest mode (see [SWS\\_ComM\\_00867](#page-24-2) and

*Syntax:* Std\_ReturnType ComM\_PreventWakeUp(

[SWS\\_ComM\\_00868\)](#page-24-3).⌋ (SRS\_ModeMgm\_09172)

78 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

boolean Status

Channel See NetworkHandleType

Status FALSE: Wake up inhibition is switched off

ECUC\_ComM\_00563) *Description:* Changes the inhibition status COMM\_NO\_WAKEUP for the corresponding

**[SWS\_ComM\_00799]** ⌈ Configuration of ComM\_PreventWakeUp: Configurable with

<span id="page-78-0"></span>COMM\_WAKEUP\_INHIBITION\_ENABLED (see [ECUC\\_ComM\\_00559\)](#page-116-1).⌋ ()

*Syntax:* Std\_ReturnType ComM\_LimitChannelToNoComMode( NetworkHandleType Channel,

Channel See NetworkHandleType

disabled

*Description:* Changes the inhibition status for the channel for changing from

TRUE: Wake up inhibition is switched on

Std\_ReturnType E\_OK: Successfully changed wake up status for the channel

Status FALSE: Limit channel to COMM\_NO\_COMMUNICATION

Std\_ReturnType E\_OK: Successfully changed inhibition status for the channel

TRUE: Limit channel to COMM\_NO\_COMMUNICATION enabled

E\_NOT\_OK: Change of inhibition status for the channel failed, e.g. ComMEcuGroupClassification disables the functionality (see

E\_NOT\_OK: Change of wake up status for the channel failed, e.g. ComMEcuGroupClassification disables the functionality (see

)

None

channel.

**8.3.10 ComM\_LimitChannelToNoComMode**

)

None

channels)

*Service name:* ComM\_LimitChannelToNoComMode

boolean Status

*Service ID[hex]:* 0x09

*Parameters (out):* None

*Available via:* ComM.h ⌋ (SRS\_ModeMgm\_09157)

<span id="page-78-1"></span>**[SWS\_ComM\_00163]** ⌈

*Service ID[hex]:* 0x0b

*Parameters (out):* None

*Available via:* ComM.h ⌋ (SRS\_ModeMgm\_09157)

*Parameters (in):*

*Parameters (inout):*

*Return value:*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Parameters (in):*

*Parameters (inout):*

*Return value:*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

79 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

**[SWS\_ComM\_00800]** ⌈ Configuration of ComM\_LimitChannelToNoComMode: Configurable with ComMModeLimitationEnabled (see [ECUC\\_ComM\\_00560\)](#page-114-2) and COMM\_RESET\_AFTER\_FORCING\_NO\_COMM (see [ECUC\\_ComM\\_00558\)](#page-115-2).⌋ ()

ECUC\_ComM\_00563)

COMM\_NO\_COMMUNICATION to a higher Communication Mode. (See also ComM\_LimitECUToNoComMode, same functionality but for all

TRUE: Limit ECU to COMM\_NO\_COMMUNICATION enabled

E\_NOT\_OK: Change of inhibition status for the ECU failed, e.g. ComMEcuGroupClassification disables the functionality (see

<span id="page-79-0"></span>**8.3.11 ComM\_LimitECUToNoComMode**

)

None

specific channels)

*Service name:* ComM\_LimitECUToNoComMode

*Syntax:* Std\_ReturnType ComM\_LimitECUToNoComMode(

*Parameters (in):* Status FALSE: Limit ECU to COMM\_NO\_COMMUNICATION disabled

ECUC\_ComM\_00563) *Description:* Changes the inhibition status for the ECU (=all channels) for changing from

**[SWS\_ComM\_00801]** ⌈ Configuration of ComM\_LimitECUToNoComMode:

Configurable with ComMModeLimitationEnabled (see [ECUC\\_ComM\\_00560\)](#page-114-2) and COMM\_RESET\_AFTER\_FORCING\_NO\_COMM (see [ECUC\\_ComM\\_00558\)](#page-115-2).⌋ ()

Std\_ReturnType E\_OK: Successfully changed inhibition status for the ECU

(See also ComM\_LimitChannelToNoComMode, same functionality but for a

COMM\_NO\_COMMUNICATION to a higher Communication Mode.

boolean Status

<span id="page-79-2"></span>**[SWS\_ComM\_00124]** ⌈

*Service ID[hex]:* 0x0c

*Parameters (out):* None

*Available via:* ComM.h ⌋ (SRS\_ModeMgm\_09157)

<span id="page-79-3"></span>**[SWS\_ComM\_00224]** ⌈

*Service ID[hex]:* 0x0d

*Parameters (in):* None

*Available via:* ComM.h ⌋ (SRS\_ModeMgm\_09156)

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

<span id="page-79-1"></span>**8.3.12 ComM\_ReadInhibitCounter**

)

None

user requests.

*Service name:* ComM\_ReadInhibitCounter

*Syntax:* Std\_ReturnType ComM\_ReadInhibitCounter( uint16\* CounterValue

*Parameters (inout):*

*Return value:*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

80 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

*Parameters (out):* CounterValue Amount of rejected COMM\_FULL\_COMMUNICATION user

*Description:* This function returns the amount of rejected COMM\_FULL\_COMMUNICATION

E\_NOT\_OK: Return of Inhibition Counter failed

requests. *Return value:* Std\_ReturnType E\_OK: Successfully returned Inhibition Counter

**[SWS\_ComM\_00802]** ⌈ Configuration of ComM\_ReadInhibitCounter: Configurable with ComMModeLimitationEnabled (see [ECUC\\_ComM\\_00560\)](#page-114-2). Function will only be available if ComMModeLimitationEnabled (see [ECUC\\_ComM\\_00560\)](#page-114-2) is enabled and

Std\_ReturnType E\_OK: Successfully reset of Inhibit

*Description:* This function resets the Inhibited COMM\_FULL\_COMMUNICATION request

**[SWS\_ComM\_00803]** ⌈ Configuration of ComM\_ResetInhibitCounter: Configurable with ComMModeLimitationEnabled (see [ECUC\\_ComM\\_00560\)](#page-114-2). Function will only be available if ComMModeLimitationEnabled (see [ECUC\\_ComM\\_00560\)](#page-114-2) is enabled and

Counter failed

*Syntax:* Std\_ReturnType ComM\_SetECUGroupClassification( ComM\_InhibitionStatusType Status

failed *Description:* Changes the ECU Group Classification status (see chapter 10.2.2)

*Parameters (in):* Status See ComM\_InhibitionStatusType

COMM\_FULL\_COMMUNICATION Counter

E\_NOT\_OK: Reset of Inhibit COMM\_FULL\_COMMUNICATION

<span id="page-80-0"></span>ComMGlobalNvMBlockDescriptor is configured.⌋ ()

*Syntax:* Std\_ReturnType ComM\_ResetInhibitCounter(

**8.3.13 ComM\_ResetInhibitCounter**

)

None

Counter.

<span id="page-80-1"></span>ComMGlobalNvMBlockDescriptor is configured.⌋ ()

**8.3.14 ComM\_SetECUGroupClassification**

)

None

*Service name:* ComM\_SetECUGroupClassification

*Service name:* ComM\_ResetInhibitCounter

void

<span id="page-80-2"></span>**[SWS\_ComM\_00108]** ⌈

*Service ID[hex]:* 0x0e

*Parameters (in):* None

*Parameters (out):* None

*Available via:* ComM.h ⌋ (SRS\_ModeMgm\_09156)

<span id="page-80-3"></span>**[SWS\_ComM\_00552]** ⌈

*Service ID[hex]:* 0x0f

*Parameters (out):* None

*Available via:* ComM.h

*Parameters (inout):*

*Return value:*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Parameters (inout):*

*Return value:*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

81 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

Std\_ReturnType E\_OK: Successfully change the ECU Group Classification Status

E\_NOT\_OK: Change of the ECU Group Classification Status

<span id="page-81-0"></span>⌋ ()

**8.3.15 ComM\_GetVersionInfo**

*Service name:* ComM\_GetVersionInfo

)

None

*Syntax:* void ComM\_GetVersionInfo(

Std\_VersionInfoType\* Versioninfo

*Description:* This function returns the published information (for details refer to table 10.3)

**[SWS\_ComM\_00620]** ⌈ All the provided indication functions shall be implemented

*Note:* All functions in this chapter requires that the ComM module is initialized

*Parameters (out):* Versioninfo See Std\_VersionInfoType

<span id="page-81-4"></span>**[SWS\_ComM\_00370]** ⌈

*Service ID[hex]:* 0x10

*Return value:* None

<span id="page-81-1"></span>*Available via:* ComM.h ⌋ (SRS\_BSW\_00407)

<span id="page-81-3"></span>**[SWS\_ComM\_00383]** ⌈

*Service ID[hex]:* 0x15

*Parameters (out):* None *Return value:* None

*Available via:* ComM\_Nm.h

*Parameters (inout):*

⌋ ()

**8.4 Callback notifications**

pre-compile time.⌋ ()

**8.4.1 AUTOSAR Network Management Interface**

**8.4.1.1 ComM\_Nm\_NetworkStartIndication**

)

None

*Sync/Async:* Asynchronous *Reentrancy:* Reentrant

*Service name:* ComM\_Nm\_NetworkStartIndication

*Syntax:* void ComM\_Nm\_NetworkStartIndication(

*Parameters (in):* Channel See NetworkHandleType

NetworkHandleType Channel

*Parameters (inout):*

<span id="page-81-2"></span>correctly.

*Sync/Async:* Synchronous *Reentrancy:* Reentrant *Parameters (in):* None

82 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

*Description:* Indication that a NM-message has been received in the Bus Sleep Mode, what

indicates that some nodes in the network have already entered the Network Mode.

**8.4.1.2 ComM\_Nm\_NetworkMode**

)

*Sync/Async:* Asynchronous *Reentrancy:* Reentrant

*Service name:* ComM\_Nm\_NetworkMode

None

**8.4.1.3 ComM\_Nm\_PrepareBusSleepMode**

)

None

**8.4.1.4 ComM\_Nm\_BusSleepMode**

)

None

*Sync/Async:* Asynchronous *Reentrancy:* Reentrant

*Service name:* ComM\_Nm\_BusSleepMode

*Syntax:* void ComM\_Nm\_BusSleepMode(

*Sync/Async:* Asynchronous *Reentrancy:* Reentrant

*Service name:* ComM\_Nm\_PrepareBusSleepMode

*Syntax:* void ComM\_Nm\_PrepareBusSleepMode(

*Parameters (in):* Channel Channel

NetworkHandleType Channel

NetworkHandleType Channel

*Parameters (in):* Channel Channel

to bus-sleep mode.

*Syntax:* void ComM\_Nm\_NetworkMode(

NetworkHandleType Channel

*Description:* Notification that the network management has entered Network Mode.

*Parameters (in):* Channel Channel

<span id="page-82-1"></span>**[SWS\_ComM\_00390]** ⌈

*Service ID[hex]:* 0x18

*Parameters (out):* None *Return value:* None

<span id="page-82-2"></span>**[SWS\_ComM\_00391]** ⌈

*Service ID[hex]:* 0x19

*Parameters (out):* None *Return value:* None

<span id="page-82-0"></span>**[SWS\_ComM\_00392]** ⌈

*Service ID[hex]:* 0x1a

*Parameters (out):* None *Return value:* None

*Parameters (inout):*

*Available via:* ComM\_Nm.h

*Parameters (inout):*

⌋ ()

*Available via:* ComM\_Nm.h

*Parameters (inout):*

⌋ ()

83 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

This callback function should perform a transition of the hardware and transceiver

*Description:* Notification that the network management has entered Bus-Sleep Mode.

*Description:* Notification that the network management has entered Prepare Bus-Sleep Mode. Reentrancy: Reentrant (but not for the same NM-Channel)

*Available via:* ComM\_Nm.h

<span id="page-83-2"></span>**[SWS\_ComM\_00792]** ⌈

*Service ID[hex]:* 0x1b

*Parameters (out):* None *Return value:* None

*Available via:* ComM\_Nm.h

<span id="page-83-1"></span>**[SWS\_ComM\_00873]** ⌈

*Service ID[hex]:* 0x1f

*Parameters (out):* None *Return value:* None

<span id="page-83-3"></span>**[SWS\_ComM\_00874]** ⌈

*Service ID[hex]:* 0x20

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Available via:* ComM\_Dcm.h

*Parameters (inout):*

<span id="page-83-0"></span>⌋ ()

**8.4.1.5 ComM\_Nm\_RestartIndication**

)

None

**8.4.2.1 ComM\_DCM\_ActiveDiagnostic**

)

None

**8.4.2.2 ComM\_DCM\_InactiveDiagnostic**

)

*Service name:* ComM\_DCM\_InactiveDiagnostic

*Service name:* ComM\_DCM\_ActiveDiagnostic

*Syntax:* void ComM\_DCM\_ActiveDiagnostic(

*Description:* Indication of active diagnostic by the DCM.

*Syntax:* void ComM\_DCM\_InactiveDiagnostic(

*Sync/Async:* Asynchronous *Reentrancy:* Reentrant

*Service name:* ComM\_Nm\_RestartIndication

*Syntax:* void ComM\_Nm\_RestartIndication(

*Parameters (in):* Channel Channel

NetworkHandleType Channel

*Description:* If NmIf has started to shut down the coordinated busses, AND not all

**8.4.2 AUTOSAR Diagnostic Communication Manager Interface**

NetworkHandleType Channel

*Parameters (in):* Channel Channel needed for Diagnostic communication

NetworkHandleType Channel

channels which have already indicated bus sleep state.

coordinated busses have indicated bus sleep state, AND on at least on one of the coordinated busses NM is restarted, THEN the NM Interface shall call the callback function ComM\_Nm\_RestartIndication with the nmNetworkHandle of the

⌋ ()

84 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Available via:* ComM\_Dcm.h

*Parameters (out):* None *Return value:* None

<span id="page-84-1"></span>**[SWS\_ComM\_00275]** ⌈

*Service ID[hex]:* 0x2a

*Parameters (out):* None *Return value:* None

**[SWS\_ComM\_91001]** ⌈

*Service ID[hex]:* 0x37

*Parameters (out):* None *Return value:* None

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Available via:* ComM\_EcuM.h

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Available via:* ComM\_EcuM.h

)

None

None

*Description:* Indication of inactive diagnostic by the DCM.

**8.4.3 AUTOSAR ECU State Manager Interface**

**8.4.3.1 ComM\_EcuM\_WakeUpIndication**

)

None

**8.4.3.2 ComM\_EcuM\_PNCWakeUpIndication**

*Service name:* ComM\_EcuM\_PNCWakeUpIndication

*Syntax:* void ComM\_EcuM\_PNCWakeUpIndication( PNCHandleType PNCid

*Parameters (in):* PNCid Identifier of the partial network cluster

*Service name:* ComM\_EcuM\_WakeUpIndication

*Syntax:* void ComM\_EcuM\_WakeUpIndication(

*Parameters (in):* Channel Channel

*Description:* Notification of a wake up on the corresponding channel.

NetworkHandleType Channel

*Parameters (inout):*

<span id="page-84-0"></span>⌋ ()

*Parameters (in):* Channel Channel no longer needed for Diagnostic communication

85 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

*Description:* Notification of a wake up on the corresponding partial network cluster.

<span id="page-85-0"></span>**8.4.4 AUTOSAR ECU State Manager and Basic Software Mode Manager** 

NetworkHandleType Channel,

Allowed TRUE: Communication is allowed

*Description:* EcuM or BswM shall indicate to ComM when communication is allowed.

FALSE: Communication is not allowed

**Interface**

<span id="page-85-2"></span>**[SWS\_ComM\_00871]** ⌈

*Service ID[hex]:* 0x35

*Parameters (out):* None *Return value:* None

**[SWS\_ComM\_00675]** ⌈

*Service ID[hex]:* 0x33

*Parameters (out):* None *Return value:* None

*Available via:* ComM.h

**[SWS\_ComM\_91000]** ⌈

*Parameters (inout):*

⌋ ()

*Parameters (in):*

*Parameters (inout):*

⌋ ()

**8.4.4.1 ComM\_CommunicationAllowed**

)

None

*Sync/Async:* Asynchronous *Reentrancy:* Non Reentrant

*Available via:* ComM\_BswM.h

<span id="page-85-1"></span>**8.4.5 Bus State Manager Interface**

)

None

BswM.

**8.4.5.2 ComM\_BusSM\_BusSleepMode**

*Service name:* ComM\_BusSM\_BusSleepMode

*Sync/Async:* Asynchronous *Reentrancy:* Reentrant

**8.4.5.1 ComM\_BusSM\_ModeIndication**

*Service name:* ComM\_BusSM\_ModeIndication

*Syntax:* void ComM\_BusSM\_ModeIndication(

 NetworkHandleType Channel, ComM\_ModeType ComMode

ComMode See ComM\_ModeType

*Description:* Indication of the actual bus mode by the corresponding Bus State Manager.

ComM shall propagate the indicated state to the users with means of the RTE and

*Parameters (in):* Channel See NetworkHandleType

*Service name:* ComM\_CommunicationAllowed

*Syntax:* void ComM\_CommunicationAllowed(

boolean Allowed

Channel Channel

If EcuM/Flex is used: BswM

86 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

*Syntax:* void ComM\_BusSM\_BusSleepMode(

*Parameters (in):* Channel Identification of the channel

)

None

Bus-Sleep.

*Service ID[hex]:* 0x34

*Parameters (out):* None *Return value:* None

*Available via:* ComM.h

**8.4.6 COM Interface**

**[SWS\_ComM\_00819]** ⌈

*Service ID[hex]:* 0x36

*Parameters (in):* None

*Parameters (out):* None *Return value:* None

*Parameters (inout):*

<span id="page-86-1"></span>⌋ ()

<span id="page-86-2"></span>reentrant.

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Available via:* ComM\_Com.h

**8.5 Scheduled functions**

**8.5.1 ComM\_MainFunction**

**[SWS\_ComM\_00429]** ⌈

*Service name:* ComM\_COMCbk\_<sn> *Syntax:* void ComM\_COMCbk\_<sn>( void

)

None

*Parameters (inout):*

<span id="page-86-0"></span>⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

NetworkHandleType Channel

Only applicable for LIN slave nodes.

*Description:* Notification of the corresponding Bus State Manager that the actual bus mode is

87 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

These functions are directly called by Basic Software Scheduler. The following functions shall have no return value and no parameter. All functions shall be non

*Description:* This callback is called when the EIRA or ERA was updated in COM. The call only

the corresponding PN State machine.

*Service name:* ComM\_MainFunction\_<ComMChannel.ShortName>

informs the ComM about ERA and EIRA changes. The actual handling is done in the next call to ComM\_MainFunction\_<ComMChannel.ShortName> with changing

<BusNm>\_PassiveStartUp function (e.g. CanNm\_PassiveStartUp function is called

CanNm\_NetworkRequest function is called

<BusNm>\_NetworkRelease bus specific function (e.g. CanNm\_NetworkRelease function is called if channel is configured

if channel is configured as CAN).

<BusNm>\_NetworkRequest (e.g.

if channel is configured as CAN).

ComM mode change to COMM\_NO\_COMMUNICATION.

ComM mode change to

ComM mode change to

COMM\_SILENT\_COMMUNICATION.

COMM\_FULL\_COMMUNICATION.

as CAN).

*Syntax:* void ComM\_MainFunction\_<ComMChannel.ShortName>(

Precondition: ComM shall be initialized

**[SWS\_ComM\_00818]** ⌈ Channel.ShortName shall be used to configure

*Description:* This function shall perform the processing of the AUTOSAR ComM activities that

ComM\_MainFunction\_<ComMChannel.ShortName> (see section

*Note:* ComMChannel.ShortName is the short name of the ComMChannel container that will be managed by the ComM\_MainFunction\_<ComMChannel.ShortName>

In this chapter all interfaces required from other modules are shown. An overview of

This chapter defines all interfaces which are required to fulfil the core functionality of

dedicated Main Function for each channel of ComM.

are not directly initiated by the calls e.g. from the RTE. There shall be one

void

)

*Available via:* SchM\_ComM.h

*Service ID[hex]:* 0x60

⌋ (SRS\_BSW\_00373)

<span id="page-87-0"></span>function

the module.

10.2.2)

**8.6 Expected interfaces**

**8.6.1 Mandatory Interfaces**

<span id="page-87-2"></span>**[SWS\_ComM\_00828]** ⌈

<span id="page-87-1"></span>the required interfaces is shown in Figure [1.](#page-16-5)

*API function Header File Description*

Nm\_PassiveStartUp Nm This function calls the

Nm\_NetworkRequest Nm This function calls the

Nm\_NetworkRelease Nm This function calls the

88 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

Rte\_Ports\_UserMode\_P()[n].Switch\_currentMode(RT Rte Indicate COMM\_NO\_COMMUNICATION

Dcm\_ComM\_NoComModeEntered Dcm This call informs the Dcm module about a

Dcm\_ComM\_SilentComModeEntered Dcm This call informs the Dcm module about a

Dcm\_ComM\_FullComModeEntered Dcm This call informs the Dcm module about a

communication mode from the <Bus>

mode from the <Bus> State Manager.

Rte Indicate COMM\_SILENT\_COMMUNICATION

Rte Indicate COMM\_FULL\_COMMUNICATION

mode to RTE

mode to RTE

mode to RTE

State Manager.

BswM\_ComM\_CurrentMode BswM Indicate Communication Mode to BswM NvM\_ReadBlock NvM NVRAM manager API for Read block NvM\_WriteBlock NvM NVRAM manager API for Write block NvM\_GetErrorStatus NvM NVRAM manager API for Get status

<BusSM>\_RequestComMode <BusSM> Function to request a communication

standardized services of the NVRAM Manager module (see [SWS\\_ComM\\_00828\)](#page-87-2) for

[ECUC\\_ComM\\_00563\)](#page-113-1), inhibition status (see [SWS\\_ComM\\_00157\)](#page-54-4) and the Inhibit

*Comment:* See [SWS\\_ComM\\_00864](#page-73-3) and [SWS\\_ComM\\_00865](#page-74-5) when configuration

**[SWS\_ComM\_00962]**⌈ The prefix for the StateManager APIs ("<BusSm>") shall be

COMM\_BUS\_TYPE\_CAN, COMM\_BUS\_TYPE\_LIN, COMM\_BUS\_TYPE\_FR or

**[SWS\_ComM\_00957]**⌈ If ComMBusType = "COMM\_BUS\_TYPE\_CDD" the API prefix ("<BusSm>") shall be configured in the Parameter "ComMCDDBusPrefix".⌋ ()

<BusSm>\_GetCurrentComMode() from the State Manager to query the current

<BusSm>\_RequestComMode() from the State Manager to request a dedicated

**[SWS\_ComM\_00963]**⌈ The Communication Manager module shall use

**[SWS\_ComM\_00958]**⌈ The Communication Manager module shall use

For details refer to the AUTOSAR NVRAM Manager module Specification [7].

<BusSM>\_GetCurrentComMode <BusSM> Function to query the actual

<span id="page-88-0"></span>**[SWS\_ComM\_00103]** ⌈ The ComM module shall use the corresponding

storing and reading non-volatile configuration data ComMNoWakeup (see

[ECUC\\_ComM\\_00569\)](#page-123-1), ComMEcuGroupClassification(see

CanSM, LinSM, FrSM, EthSM if the Parameter ComMBusType is

E\_MODE\_ComMMode\_COMM\_NO\_COMMUNICATI

Rte\_Ports\_UserMode\_P()[n].Switch\_currentMode(RT E\_MODE\_ComMMode\_COMM\_SILENT\_COMMUNI

Rte\_Ports\_UserMode\_P()[n].Switch\_currentMode(RT E\_MODE\_ComMMode\_COMM\_FULL\_COMMUNICA

**8.6.1.1 AUTOSAR NVRAM Manager module**

counter (see [SWS\\_ComM\\_00140\)](#page-58-4).⌋ ()

**8.6.1.2 AUTOSAR Bus State Manager**

COMM\_BUS\_TYPE\_ETH accordingly.⌋ ()

communication mode if necessary.⌋ ()

communication mode.⌋ ()

data shall be read and stored

ON)

CATION)

TION)

⌋ ()

89 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

When it is necessary to request a dedicated communication mode depends on the

For details of the functionality of the Bus State Manager modules refer to their

*Comment:* Those APIs can be called re-entrant, as long as different channel &

**[SWS\_ComM\_00261]** ⌈ The ComM module shall use the corresponding functions to

**[SWS\_ComM\_00266]** ⌈ The ComM module shall use the corresponding functions

*Comment*: DCM provides no functions to start/stop transmission and reception. DCM

<span id="page-89-0"></span>**8.6.1.5 AUTOSAR RTE interface provided by RTE to ComM for the SW-C**

**[SWS\_ComM\_00091]** ⌈ The ComM module shall use the corresponding function

than one user shall be done by the Communication Manager

**[SWS\_ComM\_00663]** ⌈ If more than one channel is linked to one user request and

<span id="page-89-1"></span>**[SWS\_ComM\_00662]** ⌈ The sequence of users shall start with user 0 up to user N

*Rationale for* [SWS\\_ComM\\_00662:](#page-89-1) It shall be possible to use the port based API also

the modes of the channels are different, the ComM module shall indicate

and the name of the mode ports shall be UM000, UM001, ... UM<N>.⌋ ()

provided by RTE to indicate modes to the users. There shall be one indication per user. Fan-out in case of a mode indication related to more

provided by DCM (see [SWS\\_ComM\\_00828\)](#page-87-2) to control the communication

ensures to control communication according the indicated Communication

synchronize the bus start-up and shutdown of the Network Management (see

For details refer to the AUTOSAR NM Interface Specification [9].⌋ ()

**8.6.1.4 AUTOSAR Diagnostic Communication Manager Module**

current status of each instance of the channel state machine (see above).

Specification [\[23\]](#page-13-1), [\[24\]](#page-13-2), [\[25\]](#page-13-3), [\[28\]](#page-13-4).

**8.6.1.3 AUTOSAR Network Management Interface**

capabilities of the DCM module.⌋ ()

For details refer to the AUTOSAR DCM Specification [11].

Module.⌋ (SRS\_ModeMgm\_09085)

the lowest mode to the user.⌋ ()

to address specific users directly.

Manager Module states.

controller numbers are used.

[SWS\\_ComM\\_00828\)](#page-87-2).

90 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

*Comment*: Within the array of ports, the ports are named alphabetically.

**[SWS\_ComM\_00778]** ⌈ The ComM module shall explicitly indicate changes in

*Comment*: There is one such port per configured user to which a SW-C is connected.

*Implementation Hint:* An implementation of the ComM module could use any of the

An implementation of the Communication Manager Module can use the "Rte\_Ports"

array of ports will reference to the port UM<nnn>. For example

For users not used by SW-Cs (e.g. the users created due to

**[ECUC\\_ComM\\_00840 :](#page-113-0)** ) no mode port will be created.

API to obtain an array of the "UMnnn" ports at run-time.

userModePorts[1] will be a handle on port UM001 \*/ userModePorts = Rte\_Ports\_ComM\_CurrentMode\_P();

The number of such userModePorts can be obtained through the call

the COMM\_USER\_LIST array.

<span id="page-90-1"></span>**8.6.1.6 Basic Software Mode Manager (BswM)**

(see [SWS\\_ComM\\_00828\)](#page-87-2).⌋ ()

<span id="page-90-0"></span>**8.6.2 Optional Interfaces**

of the module.

Mode Management specification [21].

/\* Return an array of all ports that provide the interface ComM\_CurrentMode.

To signal that a user n is in a new mode, the Communication Manager Module should: userModePorts[n].Switch\_currentMode(newMode)

For details refer to the AUTOSAR RTE specification [8] and AUTOSAR Services

**[SWS\_ComM\_00861]** ⌈ The ComM module shall use the corresponding function provided by BswM to report the states of Communication Manager Module channels

For details refer to AUTOSAR Basic Software Mode Manager module [\[29\] .](#page-13-5)

(consult the RTE specification for details).

"UMnnn".⌋ ()

modes to each individual user, to which a SW-C is connected. The ComM module shall do this by calling the right API on the RTE through the ports

normal RTE-mechanisms to signal changes in the mode to the users. Given the specific configurability of the Communication Manager Module, using the RTE "Indirect API" seems most appropriate. This works as follows

Because of the specific naming conventions chosen, the element n in this

Rte\_NPorts\_ComM\_CurrentMode\_P. This value corresponds to the size of

91 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

This chapter defines all interfaces which are required to fulfill an optional functionality

signal identified by SignalId to the location

signal object identified by SignalId with the signal referenced by the SignalDataPtr

current mode of the PNC.

specified by SignalDataPtr.

shutdown.

parameter.

<span id="page-91-3"></span>**[SWS\_ComM\_00829]** ⌈

**8.6.2.1 AUTOSAR DET**

**8.6.3 Configurable Interfaces**

<span id="page-91-1"></span>**8.7 Service Interfaces**

**[SWS\_ComM\_00904]** ⌈

<span id="page-91-2"></span>**8.7.1 Sender-Receiver-interfaces**

<span id="page-91-4"></span>**8.7.1.1 ComM\_CurrentChannelRequest**

fullComRequestors

Name ComM\_CurrentChannelRequest\_{channel\_name}

NUM\_COMM\_USER\_PER\_CHANNEL

NAME)}

{ecuc(ComM/ComMConfigSet/ComMChannel/

ComMFullCommRequestNotificationEnabled)} == true

Type ComM\_UserHandleArrayType\_{channel\_name}

The size of the attribute fullComRequestors.handleArray is

⌋ ()

None.

Comment

Variation

Data Elements

⌋ ()

IsService true

*API function Header File Description*

<span id="page-91-0"></span>Error Tracer Module to report development errors.

BswM\_ComM\_CurrentPNCMode BswM\_ComM.h Function called by ComM to indicate the

Com\_ReceiveSignal Com.h Com\_ReceiveSignal copies the data of the

Com\_SendSignal Com.h The service Com\_SendSignal updates the

The Communication Manager module shall use Det\_ReportError from the Default

BswM\_ComM\_InitiateReset BswM\_ComM.h Function called by ComM to signal a

92 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

Array of ComMUserIdentifier, that currently hold FULL\_COM requests for this channel.

channel\_name = {ecuc(ComM/ComMConfigSet/ComMChannel.SHORT-NAME)}

Variation channel\_name = {ecuc(ComM/ComMConfigSet/ComMChannel.SHORT-

<span id="page-92-0"></span>**8.7.2 Client-Server-interfaces**

**[SWS\_ComM\_00743]** ⌈

IsService true

Possible Errors

Operations

GetInhibitionStatus

Variation --

Parameters Status

LimitChannelToNoComMode

Possible Errors

Comments

Variation --

Parameters Status

<span id="page-92-1"></span>**8.7.2.1 ComM\_ChannelLimitation**

Name ComM\_ChannelLimitation

0 E\_OK

1 E\_NOT\_OK

Comments returns the inhibition status of a channel

93 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

Comment A SW-C playing the role of a "Mode Manager" can use this interface to configure the

Variation {ecuc(ComM/ComMGeneral.ComMModeLimitationEnabled)} == true

Comment --

Variation --

E\_OK Operation successful

Comment

Type boolean

Variation --

Direction IN

E\_NOT\_OK Operation failed

Direction OUT

Changes the inhibition status for the channel for changing from COMM\_NO\_COMMUNICATION to a higher Communication Mode.

(See also ComM\_LimitECUToNoComMode, same functionality but for all channels)

FALSE: Limit channel to

TRUE: Limit channel to

COMM\_NO\_COMMUNICATION disabled

COMM\_NO\_COMMUNICATION enabled

Type ComM\_InhibitionStatusType

Communication Manager Module to inhibit communication mode for a given channel.

Possible Errors

Comment

Possible Errors

Operations

GetInhibitionStatus

Variation --

Parameters Status

Possible Errors

PreventWakeUp

Variation --

Parameters Status

IsService true

⌋ ()

E\_OK Operation successful

A SW-C playing the role of a "Mode Manager" can use this interface to configure the Communication Manager Module to take precautions against awakening other ECU's

E\_NOT\_OK Operation failed

by starting the communication.

0 E\_OK

1 E\_NOT\_OK

Comments returns the inhibition status of a channel

Variation {ecuc(ComM/ComMGeneral.ComMWakeupInhibitionEnabled)} == true

Comment --

Variation --

E\_OK Operation successful

E\_NOT\_OK Operation failed

Direction OUT

Comments Changes the inhibition status COMM\_NO\_WAKEUP for the corresponding channel.

Comment --

Variation --

Direction IN

Type boolean

Type ComM\_InhibitionStatusType

<span id="page-93-0"></span>**8.7.2.2 ComM\_ChannelWakeup**

Name ComM\_ChannelWakeup

**[SWS\_ComM\_00742]** ⌈

94 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

Possible Errors

⌋ ()

E\_OK Operation successful

Comment A SW-C which plays the role of a "Mode Manager" can use this interface to change

Changes the inhibition status for the ECU (=all channels) for changing from

enabled

(See also ComM\_LimitChannelToNoComMode, same functionality but for a specific

FALSE: Limit ECU to

COMM\_NO\_COMMUNICATION disabled

TRUE: Limit ECU to COMM\_NO\_COMMUNICATION

COMM\_NO\_COMMUNICATION to a higher Communication Mode.

Variation {ecuc(ComM/ComMGeneral.ComMModeLimitationEnabled)} == true

Comment

Type boolean

Variation --

Direction IN

Comments returns the value of the 'inhibited full communication request counter'

Comment --

Variation {ecuc(ComM/ComMGeneral.ComMGlobalNvMBlockDescriptor)} != NULL

Type uint16

E\_OK Operation successful

E\_NOT\_OK Operation failed

E\_NOT\_OK Operation failed

the behavior of the entire ECU.

0 E\_OK

1 E\_NOT\_OK

<span id="page-94-0"></span>**8.7.2.3 ComM\_ECUModeLimitation**

Name ComM\_ECUModeLimitation

**[SWS\_ComM\_00741]** ⌈

IsService true

LimitECUToNoComMode

channels)

Possible Errors

Operations

Comments

Possible Errors

Variation --

Parameters Status

ReadInhibitCounter

Parameters CounterValue

95 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

Variation --

E\_OK Operation successful

Comments reset the "inhibited full communication request counter"

E\_OK Operation successful

E\_NOT\_OK Operation failed

Comments changes the ECU group classification status

E\_NOT\_OK Operation failed

Possible Errors

Possible Errors

ResetInhibitCounter

SetECUGroupClassification

Variation --

Parameters Status

<span id="page-95-0"></span>**8.7.2.4 ComM\_UserRequest**

Name ComM\_UserRequest

Communication".

0 E\_OK

1 E\_NOT\_OK

**[SWS\_ComM\_01000]** ⌈

Possible Errors

Comment

IsService true

Variation --

Possible Errors

⌋ ()

Direction OUT

Variation {ecuc(ComM/ComMGeneral.ComMGlobalNvMBlockDescriptor)} != NULL

Comment --

Variation --

Direction IN

E\_OK Operation successful

E\_NOT\_OK Operation failed

Type ComM\_InhibitionStatusType

A SW-C that wants to explicitly direct the local Communication Manager Module of the ECU towards a certain state requires the client-server interface ComM\_UserRequest. Through this interface the SW-C can set the desired state of all communication channels that are relevant for that component to "No Communication" or "Full

96 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

Comment --

Variation --

Comment --

Variation --

Comment --

Variation --

Direction OUT

Type ComM\_ModeType

Direction OUT

Type ComM\_ModeType

Direction OUT

Type ComM\_ModeType

2 E\_MODE\_LIMITATION

Comments Returns the current Communication Manager Module mode for the SW-C

E\_OK Operation successful

Comments Returns the current Communication Manager Module mode for the SW-C

E\_OK Operation successful

Comments Returns that last Communication Manager Module Mode requested by the SW-C

E\_NOT\_OK Operation failed

E\_NOT\_OK Operation failed

Operations

GetCurrentComMode

Parameters ComMode

Variation --

Possible Errors

GetMaxComMode

Variation --

Possible Errors

Parameters ComMode

GetRequestedComMode

Parameters ComMode

Variation --

97 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

Possible E\_OK Operation successful

Errors E\_NOT\_OK Operation failed

Communication Manager Module mode

Comments The SW-C requests that all communication channels it needs are in the provided

E\_OK Operation successful

E\_NOT\_OK Operation failed

Comment --

Variation --

Direction IN

ComMMode inhibition

E\_MODE\_LIMITATION ComMMode cannot be granted because of

Type ComM\_ModeType

RequestComMode

Variation --

Possible Errors

<span id="page-97-0"></span>⌋ ()

Parameters ComMode

**8.7.3 Mode-Switch-Interfaces**

<span id="page-97-2"></span>**8.7.3.1 ComM\_CurrentMode**

Name ComM\_CurrentMode

**8.7.4 Implementation Data Types**

**[SWS\_ComM\_00669]** ⌈

Kind Bitfield

Derived uint8

**8.7.4.1 ComM\_InhibitionStatusType**

Name ComM\_InhibitionStatusType

**[SWS\_ComM\_01001]** ⌈

IsService true

Variation --

<span id="page-97-1"></span>⌋ ()

98 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

Comment A SW-C that wants to get informed about its current Communication Manager Module

Mode requires the ModeSwitchInterface ComM\_CurrentMode.

ModeGroup currentMode ComMMode

COMM\_NO\_COMMUNICATION mode

ComM state machine is in "No

ComM state machine is in "Silent

ComM state machine is in "Full

transmission capability.

capability.

capability.

Communication" mode. Configured channel shall have no transmission or reception

Communication" mode. Configured channel shall have only reception capability, no

Communication" mode. Configured channel shall have both transmission and reception

from

Elements

Description

Available

⌋ ()

via Rte\_ComM\_Type.h

**8.7.4.2 ComM\_ModeType [SWS\_ComM\_00672]** ⌈

Name ComM\_ModeType

Kind Type

from uint8

Derived

Range

Variation --

via Rte\_ComM\_Type.h

**[SWS\_ComM\_00670]** ⌈

Kind Type

**8.7.4.3 ComM\_UserHandleType**

Name ComM\_UserHandleType

Available

⌋ ()

Kind Name Mask Description

bit LimitedToNoCom 0x02 Bit 1: Limit to

e.g. status=00000011 -> Wake up inhibition and limitation to

Description Current mode of the Communication Manager (main state of the state machine).

Defines whether a mode inhibition is active or not.

COMM\_NO\_COMMUNICATION mode active

COMM\_NO\_COMMUNICATION 0

COMM\_SILENT\_COMMUNICATION 1

COMM\_FULL\_COMMUNICATION 2

Inhibition status of ComM.

bit WakeupInhibitionActive 0x01 Bit 0 (LSB): Wake Up inhibition active

99 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

Derived

Description

Available

Elements

Description

Available

Description

⌋ ()

via Rte\_ComM\_Type.h

**[SWS\_ComM\_01005]** ⌈

Elements

channel.

Available Rte\_ComM\_Type.h

**8.7.4.5 ComM\_UserHandleSubArrayType**

Name ComM\_UserHandleSubArrayType\_{channel\_name}

Kind Array Element type ComM\_UserHandleType

(if any), starting in its first entries. The size of the array

⌋ ()

Variation --

via Rte\_ComM\_Type.h

**[SWS\_ComM\_00906]** ⌈

Kind Structure

<span id="page-99-0"></span>**8.7.4.4 ComM\_UserHandleArrayType**

from uint8

Handle to identify a user.

COMM\_NOT\_USED\_USER\_ID.

Name ComM\_UserHandleArrayType\_{channel\_name}

For each user, a unique value must be defined at system generation time.

is reserved and shall have the symbolic representation

Maximum number of users is 255. Legal user IDs are in the range 0 .. 254; user ID 255

numberOfRequesters uint8 --

handleArray ComM\_UserHandleSubArrayType\_{channel\_name} --

ComMChannel.SHORT-NAME)}

Variation channel\_name = {ecuc(ComM/ComMConfigSet/

Variation channel\_name = {ecuc(ComM/ComMConfigSet/ComMChannel.SHORT-NAME)}

Size COUNT{ecuc(ComM/ComMConfigSet/ComMChannel/ComMUserPerChannel)}

Variation channel\_name = {ecuc(ComM/ComMConfigSet/ComMChannel.SHORT-NAME)}

numberOfRequesters contains the number of valid user handle entries in the "handleArray" member. If no user keeps the channel requested, this is zero {LOWER-LIMIT=0, UPPER-LIMIT= MAX\_CHANNEL\_REQUESTER }

100 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

This element contains the user handles of the users which keep the channel requested

MAX\_CHANNEL\_REQUESTERS is the maximum of the number of users requesting a

via ⌋ ()

<span id="page-100-0"></span>**8.7.5 Ports**

**8.7.5.1 ComM\_CL [SWS\_ComM\_01006]** ⌈

Description --

Port Defined Argument

**8.7.5.2 ComM\_CR [SWS\_ComM\_01007]** ⌈

Description --

**8.7.5.3 ComM\_CW [SWS\_ComM\_01008]** ⌈

Description --

Port Defined Argument

Value(s)

⌋ ()

Name CW\_{channel\_name}

Variation

⌋ ()

Name CR\_{channel\_name}

Value(s)

⌋ ()

Name CL\_{channel\_name}

Kind ProvidedPort Interface ComM\_ChannelLimitation

Type NetworkHandleType

Variation {ecuc(ComM/ComMGeneral.ComMModeLimitationEnabled)} == true

Kind ProvidedPort Interface ComM\_CurrentChannelRequest\_{channel\_name}

channel\_name = {ecuc(ComM/ComMConfigSet/ComMChannel.SHORT-NAME)}

Value {ecuc(ComM/ComMConfigSet/ComMChannel/ ComMChannelId.value)}

channel\_name = {ecuc(ComM/ComMConfigSet/ComMChannel)}

{ecuc(ComM/ComMConfigSet/ComMChannel/

ComMFullCommRequestNotificationEnabled)} == true

Kind ProvidedPort Interface ComM\_ChannelWakeup

Type NetworkHandleType

Value {ecuc(ComM/ComMConfigSet/ComMChannel/ ComMChannelId.value)}

channel\_name = {ecuc(ComM/ComMConfigSet/ComMChannel)}

101 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

Variation {ecuc(ComM/ComMGeneral.ComMWakeupInhibitionEnabled)} == true

**8.7.5.4 ComM\_modeLimitation**

Kind ProvidedPort Interface ComM\_ECUModeLimitation

Variation {ecuc(ComM/ComMGeneral.ComMModeLimitationEnabled)} == true

Kind ProvidedPort Interface ComM\_CurrentMode

Kind ProvidedPort Interface ComM\_UserRequest

Type ComM\_UserHandleType

Variation user\_name = {ecuc(ComM/ComMConfigSet/ComMUser.SHORT-NAME)}

Value ecuc(ComM/ComMConfigSet/ComMUser/ ComMUserIdentifier.value)}

Variation user\_name = {ecuc(ComM/ComMConfigSet/ComMUser.SHORT-NAME)}

**[SWS\_ComM\_01009]** ⌈

Description --

**8.7.5.5 ComM\_UM [SWS\_ComM\_01010]** ⌈

Description --

**8.7.5.6 ComM\_UR [SWS\_ComM\_01011]** ⌈

Description --

**8.7.6 ModeDeclarationGroups**

On transition value --

Name ComMMode

Kind ModeDeclarationGroup

Category ALPHABETIC\_ORDER

Initial mode COMM\_NO\_COMMUNICATION

Port Defined Argument

**8.7.6.1 ComMMode [SWS\_ComM\_01012]** ⌈

Value(s)

<span id="page-101-0"></span>⌋ ()

Name UM\_{user\_name}

Name UR\_{user\_name}

⌋ ()

⌋ ()

Name modeLimitation

102 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

COMM\_FULL\_COMMUNICATION --

COMM\_NO\_COMMUNICATION --

COMM\_SILENT\_COMMUNICATION --

Modes

⌋ ()

Description --

103 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

«module» Nm

<span id="page-103-0"></span>**9 Sequence diagrams**

names.

Status: Proposed Description: Successful COMM\_FULL\_COMMUNICATION request to bus state manager and

alt NM variant [Active startup]

[Passive startup]

request to NM. Comment: - none - «module» ComM

<span id="page-103-1"></span>**9.1 Transmission and Reception start (CAN)**

=COMM\_FULL\_COMMUNICATION)

<span id="page-103-3"></span>**Figure 9: Starting transmission and reception on CAN**

<span id="page-103-2"></span>**9.2 Passive Wake-up (CAN)**

[Figure 9](#page-103-3) shows the sequence for starting transmission and reception on CAN. The

COMM\_FULL\_COMMUNICATION

COMM\_FULL\_COMMUNICATION

CanSM\_RequestComMode(...)=E\_OK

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

behaviour is equal for LIN, FlexRay and Ethernet just with different API

104 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

[Figure 10](#page-104-0) shows the behaviour after a wake-up indicated by the ECU State Manager

LIN, FlexRay and Ethernet just with different API names.

module, or the Nm module for a CAN channel. The behaviour is equal for

AUTOSAR CP Release 4.4.0

«module» CanSM

«module» Nm

«module» EcuM

alt Passive start up [ECUM Wake up indication]

[EcuM PNC Wakeup indication]

[NM restart indication]

[NM Network Start Indication]

«module» Dcm

«module» Rte

Request

ComM\_EcuM\_PNCWakeUpIndication(PNCHandleType)

ComM\_EcuM\_WakeUpIndication(NetworkHandleType)

COMM\_FULL\_COMMUNICATION

alt NM Variant [Full/Passive]

[None/Light]

<span id="page-104-0"></span>**Figure 10: Reaction on a wake-up indicated by the ECU State Manager module**

«module» ComM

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

105 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

AUTOSAR CP Release 4.4.0

«module» CanSM

<span id="page-105-0"></span>**9.3 Network shutdown (CAN)**

106 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

«module» Rte

Release last COMM\_FULL\_COMMUNICATION request

«module» VehicleModeManager

«module» BswM

COMM\_SILENT\_COMMUNICATION

CanSM\_RequestComMode(...)=E\_OK

CanSM\_RequestComMode(...)=E\_OK

Std\_ReturnType:=CanSM\_RequestComMode(NetworkHandle, ComM\_Mode:

[Rte\\_Ports\\_UserMode\\_P\(\)\[n\].Switch\\_currentMode\(RTE\\_MODE\\_ComModes\\_SILENT\\_COMMUNICATION\)](#page-106-0)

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

«module» ComM

[Forcing to COMM\_NO\_COMMUNICATION state]

alt Shutdown initiation

If EcuM - Flex is used:

BswM should use BswM\_ComM\_RequestMode() indications to know when ECU can be shutdown

<span id="page-106-0"></span>different API names.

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

107 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

initiated if the last user releases his COMM\_FULL\_COMMUNICATION request or ComM\_LimitChannelToNoComMode(…) (see [SWS\\_ComM\\_00163\)](#page-78-1) is called. The behaviour is equal for LIN, FlexRay and Ethernet just with

[Figure 11](#page-106-0) shows the possibilities to shutdown the CAN network. It can be either

Status: Proposed. Description: Release of network for CAN. Similar sequence for LIN, FlexRay and Ethernet Comments: - none -

AUTOSAR CP Release 4.4.0

«module» CanSM

108 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

«module» Rte

Release last COMM\_FULL\_COMMUNICATION request

«module» VehicleModeManager

«module» BswM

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

«module» ComM

[Forcing to COMM\_NO\_COMMUNICATION state]

alt Shutdown initiation

If EcuM - Flex is used:

<span id="page-108-0"></span>**Figure 11: Network shutdown (CAN)**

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

109 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

Status: Proposed. Description: Release of network for CAN. Similar sequence for LIN, FlexRay and Ethernet Comments: - none -

AUTOSAR CP Release 4.4.0

«module» CanSM

«module» Nm

<span id="page-109-0"></span>**9.4 Communication request**

«module» Dcm

alt Active start up [User request]

[Active diagnostic]

<span id="page-109-1"></span>**Figure 12: Request Communication**

ComM\_ModeType)

ComM\_DCM\_ActiveDiagnostic (NetworkHandleType)

«module» EcuM

[Figure 12](#page-109-1) shows the possibilities to start COMM\_FULL\_COMMUNICATION on CAN. It

request or DCM indicates *ComM\_DCM\_ActiveDiagnostic* (see

«module» ComM

COMM\_NO\_COM\_NO\_PENDING\_REQUEST

COMM\_NO\_COM\_REQUEST\_PENDING

COMM\_FULL\_COM\_NETWORK\_REQUESTED

Ethernet just with different API names.

«module» Rte

ComM\_RequestComMode(Std\_ReturnType, ComM\_UserHandleType,

can be either initiated if a user requests COMM\_FULL\_COMMUNICATION

[SWS\\_ComM\\_00873](#page-83-1) ). The behaviour is equal for LIN, FlexRay and

Request

true

alt NM Variant [Full]

[Passive]

[None/Light]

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

110 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

AUTOSAR CP Release 4.4.0

«module» CanSM

<span id="page-110-0"></span>**10 Configuration specification**

Communication Manager Module.

fundamentals.

Module.

*SWS\_BSWGeneral.*

**10.1How to read this chapter**

In general, this chapter defines configuration parameters and their clustering into

Chapter [10.2](#page-111-0) specifies the structure (containers) and the parameters of the module

<span id="page-110-1"></span>Chapter [10.3](#page-132-0) specifies published information of the Communication Manager

For details refer to the chapter 10.1 "Introduction to configuration specification" in

containers. In order to support the specification Chapter [10.1](#page-110-1) describes

111 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

<span id="page-111-0"></span>**10.2Containers and configuration parameters**

time) for correctness.⌋ (SRS\_BSW\_00167)

configuration.⌋ (SRS\_ModeMgm\_09133)

other channels shall not be affected.

ComMNmVariant=PASSIVE.⌋ ()

ComMNmVariant=PASSIVE.⌋ ()

of bus type for each channel.⌋ ()

implementation.⌋ (SRS\_BSW\_00158)

*Rationale for [SWS\\_ComM\\_00464:](#page-111-3)* Easy and clear configuration.

depends on the bus type.

combination with all ComMNmVariants except

**[SWS\_ComM\_00419]** ⌈ The ComM module pre-compile time and link time

**[SWS\_ComM\_00327]** ⌈ The ComM module configuration shall support the

possibility to assign communication-channels to users by static

<span id="page-111-1"></span>**[SWS\_ComM\_00159]** ⌈ The ComM module configuration shall support to configure

assigned to one or more channels. If the user requests a mode, all

*Rationale for [SWS\\_ComM\\_00159:](#page-111-1)* In a multi channel system each user can be

**[SWS\_ComM\_00160]** ⌈ ComMUsers shall be assignable to ComMChannels in

**[SWS\_ComM\_00161]**⌈ ComMUsers shall be assignable to PNCs, which refer to ComMChannels in combination with all ComMNmVariants except

<span id="page-111-2"></span>**[SWS\_ComM\_00322]** ⌈ The ComM module configuration shall support configuration

*Rationale for [SWS\\_ComM\\_00322:](#page-111-2)* Interfaces for controlling the communication stack

<span id="page-111-3"></span>**[SWS\_ComM\_00464]** ⌈ The ComM module shall strictly separate configuration from

several communication channels to a user.⌋ (SRS\_ModeMgm\_09090)

channels assigned to this user, shall switch to the corresponding mode. All

configuration parameters shall be checked statically (at the latest during link

112 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

113 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

ComMPncGatewayEnabled is enabled.

<span id="page-112-0"></span>**10.2.1 ComM**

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

*Description* General configuration parameters of the Communication Manager.

*Description* This parameter avoids sending of 0-PNC-Vectors in case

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

<span id="page-112-2"></span>**Figure 13: Configuration ComM**

*SWS Item* **ECUC\_ComM\_00554 :** 

*SWS Item* **ECUC\_ComM\_00892 :**  *Name* ComM0PncVectorAvoidance

*Type* EcucBooleanParamDef

*Container Name* ComMGeneral

*Parent Container* ComMGeneral

<span id="page-112-1"></span>**10.2.2 ComMGeneral**

*Configuration Parameters* 

*Multiplicity* 0..1

+container

AUTOSAR CP Release 4.4.0

ComMNetworkManagement: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

> ComMManageReference: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

+reference

ComMUserPerChannel: EcucParamConfContainerDef upperMultiplicity = 255 lowerMultiplicity = 0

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

*SWS Item* **ECUC\_ComM\_00555 :**  *Name* ComMDevErrorDetect

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_ComM\_00840 :**  *Name* ComMDirectUserMapping

*Type* EcucBooleanParamDef

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

naming convention:

<span id="page-113-0"></span>*Link time* -- *Post-build time* --

*Description* If this parameter is set to true the configuration tool shall automatically

PNCUser\_ComMPncId, e.g. PNCUser\_13

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

<span id="page-113-1"></span>*Link time* -- *Post-build time* --

*Description* Defines whether a mode inhibition affects the ECU or not.

*Value Configuration Class Pre-compile time* X All Variants

Examples:

ChannelUser\_ComMChannelId, e.g. ChannelUser\_25

create a ComMUser per ComMPnc and a ComMUser per ComMChannel. The shortName of the generated ComMUsers shall follow the following

Restriction: ComMUser, which are created due to this configuration parameter, shall not be used by SWCs (only available for BswM).

*Link time* -- *Post-build time* --

*Description* Switches the development error detection and notification on or off.

<span id="page-113-2"></span>dependency: ComMPncGatewayEnabled is enabled

 true: detection and notification is enabled. false: detection and notification is disabled.

114 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

000: No mode inhibition can be activated

001: Wake up inhibition can be enabled

*Link time* -- *Post-build time* --

dependency: Shall be stored non volatile (value must be kept during a reset) at least if Wake up inhibition is enabled/allowed. Can be changed during runtime with ComM\_SetECUGroupClassification() thus the default

<span id="page-114-2"></span>values shall be set only once (first ECU initialization).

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

*Parent Container* ComMGeneral

*SWS Item* **ECUC\_ComM\_00841 :**  *Name* ComMPncPrepareSleepTimer

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_ComM\_00560 :**  *Name* ComMModeLimitationEnabled

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_ComM\_00887 :**  *Name* ComMPncGatewayEnabled

*Type* EcucBooleanParamDef

*Value Configuration Class Pre-compile time* X All Variants

*Description* true if mode limitation functionality shall be enabled.

true: Enabled false: Disabled

*Value Configuration Class Pre-compile time* X All Variants

<span id="page-114-0"></span>*Link time* -- *Post-build time* --

*Description* Enables or disables support of Partial Network Gateway.

False: Partial Networking Gateway is disabled True: Partial Networking Gateway is enabled

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

<span id="page-114-1"></span>*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

115 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

*Description* Time in seconds the PNC state machine shall wait in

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

*SWS Item* **ECUC\_ComM\_00695 :** 

*Name* ComMResetAfterForcingNoComm

true: Enabled false: Disabled

*Value Configuration Class Pre-compile time* X All Variants

<span id="page-115-1"></span>*Link time* -- *Post-build time* --

*Multiplicity Configuration* 

*Multiplicity* 1

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* ComMGeneral

*Type* EcucFloatParamDef

COMM\_PNC\_PREPARE\_SLEEP.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

FlexRay Cycle" )

<span id="page-115-0"></span>UdpNmTimeoutTime

*Description* Enables or disables support of partial networking.

*Value Configuration Class Pre-compile time* X All Variants

False: Partial Networking is disabled True: Partial Networking is enabled

<span id="page-115-2"></span>*Link time* -- *Post-build time* --

*Description* ComM shall perform a reset after entering "No Communication" mode

*Pre-compile time* X All Variants

dependency: #CanNm: (CanNmPnResetTime + ComMPncPrepareSleepTimer) < CanNmTimeoutTime

# FrNm: (FrNmPnResetTime + ComMPncPrepareSleepTimer) < ( (FrNmReadySleepCnt +1) \* FrNmRepetitionCycle \* "Duration of one

# UdpNm: (UdpNmPnResetTime + ComMPncPrepareSleepTimer) <

because of an active mode limitation to "No Communication" mode.

116 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

*Name* ComMSynchronousWakeUp

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_ComM\_00557 :** 

*Name* ComMTMinFullComModeDuration

true: Enabled false: Disabled

*Value Configuration Class Pre-compile time* X All Variants

*Description* Minimum time duration in seconds, spent in the

*Value Configuration Class Pre-compile time* X All Variants

true: Enabled false: Disabled

*Value Configuration Class Pre-compile time* X All Variants

*Description* true if wake up inhibition functionality enabled. true: Enabled false: Disabled

*Link time* -- *Post-build time* --

<span id="page-116-0"></span>*Link time* -- *Post-build time* --

COMM\_FULL\_COMMUNICATION sub-state COMM\_FULL\_COM\_NETWORK\_REQUESTED.

*Description* Switches the possibility to read the published information with the service

ComM\_GetPublishedInformation().

<span id="page-116-1"></span>*Link time* -- *Post-build time* --

*Description* Wake up of one channel shall lead to a wake up of all channels if true.

*Parent Container* ComMGeneral

*Multiplicity* 1

*Multiplicity* 1

*Default value* 5 *Post-Build Variant Value* false

*Multiplicity* 1

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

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

117 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

*Value Configuration Class Pre-compile time* X All Variants

*Type* Symbolic name reference to [ NvMBlockDescriptor ]

*Value Configuration Class Pre-compile time* X All Variants

*Scope / Dependency* scope: local

*Parent Container* ComMGeneral

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Multiplicity Configuration* 

*No Included Containers* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_ComM\_00783 :** 

*Name* ComMGlobalNvMBlockDescriptor

*Link time* -- *Post-build time* --

*Description* Reference to NVRAM block containing the none volatile data. If this

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

dependency: Derived from NvM configuration

parameter is not configured it means that no NVRam is used at all.

118 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

max = 65 min = 0.001 defaultValue = 5

max = 255 min = 0 defaultValue = 3

defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

ComM0PncVectorAvoidance: EcucBooleanParamDef

defaultValue = false

defaultValue = false ComMTMinFullComModeDuration:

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

+reference

+parameter

+parameter

<span id="page-118-1"></span>**Figure 14: Configuration ComMGeneral**

*SWS Item* **ECUC\_ComM\_00879 :**  *Container Name* ComMConfigSet

*SWS Item* **ECUC\_ComM\_00878 :**  *Name* ComMPncEnabled *Parent Container* ComMConfigSet

<span id="page-118-0"></span>**10.2.3 ComMConfigSet**

*Configuration Parameters* 

+parameter

+parameter

+parameter

+parameter

defaultValue = false

ComMGeneral: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

119 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

*Description* Defines whether in this configuration set the partial networking is enabled.

*Description* This container contains the configuration parameters and sub containers of

<span id="page-118-2"></span>the AUTOSAR ComM module.

AUTOSAR CP Release 4.4.0

EcucFloatParamDef

ComMEcuGroupClassification: EcucIntegerParamDef

ComMResetAfterForcingNoComm: EcucBooleanParamDef

NvMBlockDescriptor: EcucParamConfContainerDef upperMultiplicity = 65536 lowerMultiplicity = 1

min = 0 max = 63 lowerMultiplicity = 0 upperMultiplicity = 1

upperMultiplicity = 1 ComMDirectUserMapping:

+parameter

+destination

+parameter

+parameter

ComMPncPrepareSleepTimer: EcucFloatParamDef

EcucBooleanParamDef

defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

within the whole communication stack.

in the system which is designated to request Communication modes.

dependency: EcuMUser: The concept of users is very similar to the concept of requestors in the ECU State Manager specification. These two

parameters shall be harmonized during the configuration process.

ComMPnc 0..56 This container contains the configuration of the partial network cluster (PNC).

Communication modes.

*Description* This container contains a list of identifiers that are needed to refer to a user

designated to request Communication Modes. ImplementationType: ComM\_UserHandleType

*Description* An identifier that is needed to refer to a user in the system which is

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

This container contains the configuration (parameters) of the bus channel(s). The channel parameters shall be harmonized

This container contains a list of identifiers that are needed to refer to a user in the system which is designated to request

true: Enabled false: Disabled

*Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

dependency: ComMPncSupport

*Multiplicity* 0..1

*Default value* false

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: ECU

ComMChannel 1..256

ComMUser 0..255

*Container Name* ComMUser

*Parent Container* ComMUser

*SWS Item* **ECUC\_ComM\_00653 :** 

*SWS Item* **ECUC\_ComM\_00654 :**  *Name* ComMUserIdentifier

*Container Name Multiplicity Scope / Dependency* 

*Post-Build Variant* 

*Included Containers* 

<span id="page-119-0"></span>**10.2.4 ComMUser**

*Configuration Parameters* 

*Multiplicity* 1

*Range* 0 .. 254 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Class* 

*Type* EcucBooleanParamDef

120 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

partition is stopped, the communication request shall be cancelled in the

to avoid a stay-awake situation of the bus due to a stopped partition.

*SWS Item* **ECUC\_ComM\_00786 :**  *Name* ComMUserEcucPartitionRef

ComM

*Type* Reference to [ EcucPartition ]

*Description* Denotes in which "EcucPartition" the requester is executed. When the

*Pre-compile time* X All Variants

ComMUserIdentifier: EcucIntegerParamDef

symbolicNameValue = true

ComMUserEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

> ComMUserChannel: EcucReferenceDef

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

min = 0

+reference

+destination

+reference

+parameter

max = 254

*Value Configuration Class Pre-compile time* X All Variants

*Parent Container* ComMUser

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Multiplicity Configuration* 

*No Included Containers* 

ComMUser: EcucParamConfContainerDef upperMultiplicity = 255 lowerMultiplicity = 0

> ComMUserPerChannel: EcucParamConfContainerDef upperMultiplicity = 255 lowerMultiplicity = 0

<span id="page-120-1"></span>**Figure 15: Configuration ComMUser**

*SWS Item* **ECUC\_ComM\_00565 :** 

<span id="page-120-0"></span>**10.2.5 ComMChannel**

*Post-Build Variant* 

*Class* 

121 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

AUTOSAR CP Release 4.4.0

EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

This container contains the configuration (parameters) of the bus

channel(s). The channel parameters shall be harmonized within the whole

*Container Name* ComMChannel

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

*Multiplicity* 1

*Range* 0 .. 255

*Post-Build Variant* 

*Class* 

*Description* Prefix to be used for API calls to CDD.

*Description* Identifies the bus type of the channel.

*Range* COMM\_BUS\_TYPE\_CAN --

COMM\_BUS\_TYPE\_CDD -- COMM\_BUS\_TYPE\_ETH -- COMM\_BUS\_TYPE\_FR -- COMM\_BUS\_TYPE\_INTERNAL -- COMM\_BUS\_TYPE\_LIN --

*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

dependency: Only applicable if ComMBusType equals

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

COMM\_BUS\_TYPE\_CDD.

*Description* Channel identification number of the corresponding channel.

*Value Configuration Class Pre-compile time* X All Variants

*Name* ComMBusType *Parent Container* ComMChannel

<span id="page-121-0"></span>communication stack.

*Description* 

*Configuration Parameters* 

*Multiplicity* 1

*Post-Build Variant Value* false

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

122 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* ComMChannel

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_ComM\_00571 :** 

*Multiplicity* 1

*Multiplicity* 1

*Range* ]0 .. INF[ *Default value* 0.02 *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Name* ComMNoCom *Parent Container* ComMChannel

*Scope / Dependency* scope: ECU

*Parent Container* ComMChannel

*SWS Item* **ECUC\_ComM\_00787 :** 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_ComM\_00556 :**  *Name* ComMMainFunctionPeriod

*Value Configuration Class Pre-compile time* X All Variants

*Name* ComMFullCommRequestNotificationEnabled

*Value Configuration Class Pre-compile time* X All Variants

for communication.

*Value Configuration Class Pre-compile time* X All Variants

*Description* Not allowed to change state of ComM channel to

<span id="page-122-0"></span>*Link time* -- *Post-build time* --

reset).

with.

*Description* Defines if the optional SenderReceiver Port of Interface

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

dependency: Shall be harmonized with channel IDs of

ComM\_CurrentChannelRequest will be provided for this channel.

dependency: Shall be stored none volatile (value must be kept during a

communication stack and a schedule longer than 100ms makes no sense

true: Enabled - Not allowed to switch to Communication Modes above. false: Disabled - Allowed to switch Communication Modes above.

Shall be possible to change parameter during runtime with ComM API's.

<span id="page-122-1"></span>networkmanagement and the bus interfaces.

True means enabled. False means disabled

*Description* Specifies the period in seconds that the MainFunction has to be triggered

Comment: ComM scheduling shall be at least as fast as the

123 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

ECU/All channels: ComM\_LimitECUToNoComMode(). Separate channels: ComM\_LimitChannelToNoComMode().

COMM\_SILENT\_COMMUNICATION or COMM\_FULL\_COMMUNICATION.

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

*Range* COMM\_GATEWAY\_TYPE\_ACTIVE --

*Link time* -- *Post-build time* --

*Description* If this parameter is set to "true", the NoWakeUp inhibition state of the

*Link time* -- *Post-build time* --

*Description* Identifies the Partial Network Gateway behaviour of a ComMChannel.

COMM\_GATEWAY\_TYPE\_PASSIVE --

pointed to by ComMGlobalNvmBlockDescriptor.

must be given in the (existing, i.e. multiplicity 1)

*Link time* -- *Post-build time* --

*Description* Defines if an ECU is not allowed to wake-up the channel.

<span id="page-123-1"></span>dependency: ComMModeLimitationEnabled

true: Enabled (not allowed to wake-up))

during runtime using ComM\_PreventWakeUp().

This is the default/init value of a runtime variable that can be changed

dependency: Shall be stored none volatile (value must be kept during a

channel shall be stored (in some implementation specific way) in the block

dependency: If the parameter is set to true, a valid Nvm block reference

<span id="page-123-0"></span>ComMGlobalNvmBlockDescriptor pointing to a sufficiently big Nvm block.

*Default value* false *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* ComMChannel

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_ComM\_00842 :**  *Name* ComMPncGatewayType

*Type* EcucEnumerationParamDef

*Parent Container* ComMChannel

*Multiplicity* 0..1

*Post-Build Variant* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

124 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Description* Represenst the reference between a ComMChannel with role managing

*Pre-compile time* X All Variants

ComMNetworkManagement 1 This container contains the configuration parameters of the networkmanagement. ComMUserPerChannel 0..255 This container contains a list of identifiers that are needed to

refer to a user in the system which is linked to a channel.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

**[SWS\_ComM\_00690]** ⌈ Configuration parameter ComMNoCom (see

[ECUC\\_ComM\\_00571\)](#page-122-0) need not to be evaluated in case ComMModeLimitationEnabled = FALSE = Disabled (see [ECUC\\_ComM\\_00560\)](#page-114-2) thus it can be removed in that case to

dependency: Parameter shall not be used for managed channel (shall neither be set to COMM\_GATEWAY\_TYPE\_ACTIVE nor COMM\_GATEWAY\_TYPE\_PASSIVE).

<span id="page-124-0"></span>channel and a ComMChannel with role managed channel.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Multiplicity* 

*Multiplicity Configuration* 

*Configuration* 

scope: ECU

*SWS Item* **ECUC\_ComM\_00893 :**  *Name* ComMManageReference

*Type* Reference to [ ComMChannel ]

*Container Name Multiplicity Scope / Dependency* 

reduce/optimize the configuration.⌋ ()

*Parent Container* ComMChannel

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity Configuration* 

*Post-Build Variant* 

*Included Containers* 

*Class* 

*Value* 

*Class* 

*Class* 

*Scope / Dependency* 

*Post-Build Variant Value* false

125 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

ComMChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 256

126 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

ComMNoWakeup: EcucBooleanParamDef defaultValue = false

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

ComMMainFunctionPeriod: EcucFloatParamDef

ComMChannelId: EcucIntegerParamDef symbolicNameValue = true

ComMBusType: EcucEnumerationParamDef

max = INF min = 0 defaultValue = 0.020

+parameter

+parameter

+parameter

max = 255 min = 0

ComMNoCom: EcucBooleanParamDef

ComMFullCommRequestNotificationEnabled: EcucBooleanParamDef

ComMUserPerChannel: EcucParamConfContainerDef upperMultiplicity = 255 lowerMultiplicity = 0

ComMNoWakeUpInhibitionNvmStorage: EcucBooleanParamDef

> ComMNetworkManagement: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

ComMPncGatewayType: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

defaultValue = false

defaultValue = false

+subContainer

+parameter

+parameter

+parameter

+parameter

+subContainer

+parameter

<span id="page-125-0"></span>**Figure 16: Configuration ComMChannel**

AUTOSAR CP Release 4.4.0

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

<span id="page-126-0"></span>**10.2.6 ComMNetworkManagement**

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

dependency: ComMNmVariant shall be NONE if ComMBusType =

*Link time* -- *Post-build time* --

COMM\_BUS\_TYPE\_INTERNAL.

LIGHT No AUTOSAR NM available but

PASSIVE AUTOSAR NM running in passive mode

available.

LINSLAVE No NM, LIN slave use case

<span id="page-126-2"></span>sub-state COMM\_FULL\_COM\_READY\_SLEEP is left.

The range shall be greater than 0.0 and less or equal to 255.0.

<span id="page-126-1"></span>dependency: Only used if ComMNmVariant is configured as ComMLight

functionality to shut down a channel.

127 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

ComMNmVariant shall be LIGHT for managed channels. ComMNmVariant shall be FULL for managing channels.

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

<span id="page-127-0"></span>requested due to a change in the PNC state machine to COMM\_PNC\_REQUESTED Nm shall be called using the API

dependency: It shall only be possible to set ComMPncNmRequest to

128 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

+literal

+literal

+literal

+literal

+literal

129 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

<span id="page-128-2"></span>ImplementationType: COMM\_UserHandleType

*Description* Reference to the ComMUser that corresponds to this channel user.

*Description* This container contains a list of identifiers that are needed to refer to a user in the system which is linked to a channel.

ComMNmVariant: EcucEnumerationParamDef defaultValue = FULL

ComMNmLightTimeout: EcucFloatParamDef

ComMPncNmRequest: EcucBooleanParamDef defaultValue = false

max = 255 min = 0 defaultValue = 10 upperMultiplicity = 1 lowerMultiplicity = 0

+parameter

<span id="page-128-1"></span>**Figure 17: Configuration ComMNetworkManagement**

*SWS Item* **ECUC\_ComM\_00657 :**  *Container Name* ComMUserPerChannel

*SWS Item* **ECUC\_ComM\_00658 :**  *Name* ComMUserChannel *Parent Container* ComMUserPerChannel

<span id="page-128-0"></span>**10.2.7 ComMUserPerChannel**

*Configuration Parameters* 

+parameter

+parameter

ComMNetworkManagement: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

+subContainer

ComMChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 256

AUTOSAR CP Release 4.4.0

NONE: EcucEnumerationLiteralDef

LIGHT: EcucEnumerationLiteralDef

PASSIVE: EcucEnumerationLiteralDef

FULL: EcucEnumerationLiteralDef

LINSLAVE: EcucEnumerationLiteralDef

*Multiplicity* 1

<span id="page-129-0"></span>*No Included Containers* 

*Configuration Parameters* 

*Multiplicity* 1

*Range* 8 .. 63 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Parent Container* ComMPnc

*Multiplicity* 1..256

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Parent Container* ComMPnc

*SWS Item* **ECUC\_ComM\_00891 :** 

*Name* ComMPncEthIfSwitchPortGroupRef

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_ComM\_00880 :**  *Name* ComMChannelPerPnc

*Type* Reference to [ ComMChannel ]

**10.2.8 ComMPnc**

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Container Name* ComMPnc

*Name* ComMPncId *Parent Container* ComMPnc

*Type* Reference to [ ComMUser ]

*SWS Item* **ECUC\_ComM\_00843 :** 

*SWS Item* **ECUC\_ComM\_00874 :** 

(PNC).

*Description* Partial network cluster identification number.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* This container contains the configuration of the partial network cluster

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

<span id="page-129-1"></span>*Link time* -- *Post-build time* --

*Description* Reference to the ComMChannel that is required for this PNC.

*Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

ImplementationType: NetworkHandleType

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

130 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

*Description* Reference to the PortGroups that correspond to this PNC. Note: This is

only for documentation.

*Type* Symbolic name reference to [ EthIfSwitchPortGroup ]

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

<span id="page-130-2"></span>*Post-build time* --

*Description* Reference to the ComMUsers that correspond to this PNC.

*Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

ComMPncComSignal 0..\* Represents the PncComSignals which are used to

ImplementationType: COMM\_UserHandleType

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-POST-BUILD

*Link time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

communicate the EIRA and ERA status of this PNC.

*Multiplicity* 0..255

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: ECU

*Parent Container* ComMPnc

*Multiplicity* 0..255

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

<span id="page-130-0"></span>**10.2.9 ComMPncComSignal**

*Configuration Parameters* 

*Multiplicity* 1

*SWS Item* **ECUC\_ComM\_00881 :**  *Container Name* ComMPncComSignal

*SWS Item* **ECUC\_ComM\_00885 :**  *Name* ComMPncComSignalDirection

*Type* EcucEnumerationParamDef

*Range* RX --

*Parent Container* ComMPncComSignal

*Post-Build Variant* 

*Included Containers* 

*Class* 

*SWS Item* **ECUC\_ComM\_00876 :**  *Name* ComMUserPerPnc

*Type* Reference to [ ComMUser ]

*Container Name Multiplicity Scope / Dependency* 

*Post-Build Variant* 

*Class* 

131 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

*Description* Represents the PncComSignals which are used to communicate the EIRA

<span id="page-130-1"></span>and ERA status of this PNC.

*Description* Indicates the communication direction of this PncComSignal.

TX --

*Link time* -- *Post-build time* --

ComMPncComSignalDirection equals TX.

ERA --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

ComMPncComSignalDirection equals TX.

<span id="page-131-0"></span>scope: local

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

*Post-Build Variant* 

*Class* 

*Name* ComMPncComSignalChannelRef

*Type* Reference to [ ComMChannel ]

*Range* EIRA --

*Pre-compile time* X All Variants

*Description* Indicates whether this PncComSignal represents EIRA or ERA PNC information.

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Description* Reference to the ComMChannel which is used to determine whether this

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

This parameter ComMPncComSignalKind is optional and shall be ignored when

dependency: This parameter ComMPncComSignalKind shall be ignored when

PncComSignal shall participate in the active or passive role (via the

parameter ComMPncGatewayType of the ComMChannel).

*Post-Build Variant Value* false

*Multiplicity* 0..1

*Post-Build Variant Multiplicity* false

*Post-Build Variant Value* false

*Multiplicity Configuration* 

*Configuration* 

*Class* 

*Value* 

*Class* 

*Scope / Dependency* 

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

132 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

dependency: ComMPncGatewayEnabled

*Description* Reference to the ComSignal which is used to transport the partial network

channel request information.

*Link time* -- *Post-build time* --

**[SWS\_ComM\_00418]** ⌈ The version information in the module header and source files shall be validated and consistent (e.g. by comparing the version information in the module header and source files with a pre-processor

*Type* Symbolic name reference to [ ComSignal ]

*Value Configuration Class Pre-compile time* X All Variants

*Multiplicity* 1

*No Included Containers* 

*Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

<span id="page-132-0"></span>**10.3Published information**

macro).⌋ (SRS\_BSW\_00004)

133 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

<span id="page-133-0"></span>**11 Not applicable requirements**

**[SWS\_ComM\_00499]** ⌈ These requirements are not applicable to this specification. ⌋ (SRS\_BSW\_00005, SRS\_BSW\_00009, SRS\_BSW\_00010, SRS\_BSW\_00161, SRS\_BSW\_00162, SRS\_BSW\_00164, SRS\_BSW\_00168, SRS\_BSW\_00170, SRS\_BSW\_00314, SRS\_BSW\_00325, SRS\_BSW\_00341, SRS\_BSW\_00343, SRS\_BSW\_00344, SRS\_BSW\_00353, SRS\_BSW\_00361, SRS\_BSW\_00375, SRS\_BSW\_00378, SRS\_BSW\_00398, SRS\_BSW\_00404, SRS\_BSW\_00405, SRS\_BSW\_00413, SRS\_BSW\_00416, SRS\_BSW\_00417, SRS\_BSW\_00422, SRS\_BSW\_00423, SRS\_BSW\_00424, SRS\_BSW\_00425, SRS\_BSW\_00426, SRS\_BSW\_00427, SRS\_BSW\_00428, SRS\_BSW\_00429, SRS\_BSW\_00432, SRS\_BSW\_00433, SRS\_BSW\_00437, SRS\_BSW\_00438, SRS\_BSW\_00439)

134 of 134 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -