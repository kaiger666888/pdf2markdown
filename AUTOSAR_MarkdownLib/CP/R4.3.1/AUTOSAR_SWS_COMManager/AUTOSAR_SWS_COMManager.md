Clarification regarding

Communication Manager

wake up inhibition

Minor corrections

network usecase Minor corrections

PNC\_REQUESTED Several clarifications Minor corrections

ComM now 56

instead of

communication inhibition and bus

ehternet switch ports according to ComM channel request / release Added the wake up handling in case of a ECU which is controlling a Ethernet switch and using PNCs.

Added the possiblity to switch

Chapter added to explain partial

 Release of PNC related FULL\_COM request already upon leaving

Max. number of supported PNCs by

ComM supports VariantPostBuild

VariantPostBuildSelectable Restrictions for PNCs with ComMChannels of

ComMNmVariant "PASSIVE"

1 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

**Document Change History**

**Date Release Changed by Change Description**

**Document Title** Specification of

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 079

**Document Status** Final

**Part of Standard Release** 4.3.1

Release Management

Release Management

Release Management

Release Management

Release Management

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2014-03-31 4.1.3 AUTOSAR

Introduced modeling of Service

Removed chapter(s) on change

ComM allows configuration of

UserData bits specified

 Improved/Corrected illustration of start-up sequences (chap 9) Forbid assigning ComM users to

Removed remains of DEM error

Table for interaction between ComM

COMM\_E\_NET\_START\_IND\_CHA

channels with NmVariant=PASSIVE Removed re-request of unchanged communication mode in case of mismatch with BusStateManager

Partial Network Cluster

Management

(ComM901)

and NM added Production error

NNEL removed

parameter

modified

Lower range of configuration

"ComMMainFunctionPeriod"

reporting

arbitrary bus names for Bus SMs Nm Variant Passive not configurable on individual channels anymore Assignment of ComMPncId to Nm

Interfaces in Chapt. 8 Repair the reset after forcing

NO\_COM Feature

Editorial changes

documentation

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

Administration

Release Management

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2009-12-18 4.0.1 AUTOSAR

2 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

 Changed interaction between ComM and ECU State Manager (EcuM) Changed interaction between ComM and Diagnostic Communication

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

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

Administration

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-07-24 2.1.18 AUTOSAR

3 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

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

4 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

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

5 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

**Table of Contents**

6 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

1 Introduction and functional overview [..........................................................](#page-9-0) 10 2 Acronyms and definitions [...........................................................................](#page-10-0) 11 3 [Related documentation...............................................................................](#page-12-0) 13

3.1 [Input documents.........................................................................................](#page-12-1) 13 3.2 Related standards and norms [....................................................................](#page-13-0) 14 3.3 Related specification [..................................................................................](#page-14-0) 15

4 Constraints and assumptions [.....................................................................](#page-15-0) 16

5 [Dependencies to other modules.................................................................](#page-16-0) 17

6 Requirements traceability [...........................................................................](#page-20-0) 21 7 Functional specification [..............................................................................](#page-25-0) 26

7.1 [Partial Network Cluster Management.........................................................](#page-28-0) 29 7.1.1 Overview [.............................................................................................](#page-28-1) 29 7.1.2 [Partial Network Cluster Management Functionality.............................](#page-28-2) 29 7.1.3 [ComM PNC state machine..................................................................](#page-29-0) 30 7.1.4 PNC Gateway [.....................................................................................](#page-36-0) 37 7.1.5 [ComM User to PNC Relations.............................................................](#page-37-0) 38 7.1.6 [Partial Networking Configuration Hints................................................](#page-38-0) 39 7.2 ComM channel state machine [....................................................................](#page-39-0) 40 7.2.1 [Behavior in state COMM\\_NO\\_COMMUNICATION.............................](#page-43-0) 44 7.2.2 Behaviour [in state COMM\\_SILENT\\_COMMUNICATION....................](#page-46-0) 47 7.2.3 [Behaviour in state COMM\\_FULL\\_COMMUNICATION](#page-47-0) ....................... 48 7.3 Extended functionality [................................................................................](#page-51-0) 52 7.3.1 Communication inhibition [....................................................................](#page-51-1) 52 7.4 Bus communication management [..............................................................](#page-55-0) 56 7.5 [Network management dependencies](#page-56-0) ......................................................... 57 7.6 [Bus error management...............................................................................](#page-57-0) 58 7.6.1 Network Start Indication [......................................................................](#page-57-1) 58

5.1 [File structure...............................................................................................](#page-16-1) 17 5.1.1 [Header file structure............................................................................](#page-16-2) 17 5.2 [AUTOSAR Runtime Environment \(RTE\)](#page-17-0) .................................................... 18 5.3 [ECU State Manager \(EcuM\).......................................................................](#page-17-1) 18 5.4 [Basic Software Mode Manager \(BswM\)](#page-18-0) ..................................................... 19 5.5 NVRAM Manager [.......................................................................................](#page-18-1) 19 5.6 [Diagnostic Communication Manager \(DCM\)](#page-18-2) .............................................. 19 5.7 LIN State Manager [.....................................................................................](#page-18-3) 19 5.8 CAN State Manager [...................................................................................](#page-19-0) 20 5.9 [FlexRay State Manager..............................................................................](#page-19-1) 20 5.10 Ethernet State Manager [.............................................................................](#page-19-2) 20 5.11 Network Management (NM) [.......................................................................](#page-19-3) 20 5.12 Default Error Tracer (DET) [.........................................................................](#page-19-4) 20 5.13 [Communication \(COM\)...............................................................................](#page-19-5) 20

4.1 Limitations [..................................................................................................](#page-15-1) 16 4.2 Applicability to car domains [........................................................................](#page-15-2) 16

[Figure 1: Communication Manager Module context view](#page-16-3) ......................................... 17 [Figure 2: PNC State Machine...................................................................................](#page-31-0) 32 [Figure 3: User to Partial network and channel Mapping Use Cases.........................](#page-37-1) 38 Figure 4: ComM channel state machine [...................................................................](#page-40-0) 41 [Figure 5: ARPackage of the Communication Manager Module](#page-60-1) ................................ 61 [Figure 6: SW-C requests state changes to the Communication Manager Module](#page-60-2) ... 61 [Figure 7: SW-C requires state changes within the Communication Manager Module](#page-61-0) 

[and reads out current communication state.......................................................](#page-61-0) 62 [Figure 8: Interaction between BswM and the ComM module](#page-63-1) ................................... 64 [Figure 9: Starting transmission and reception on CAN...........................................](#page-102-2) 103 [Figure 10: Reaction on a wake-up indicated by the ECU State Manager module](#page-103-1) .. 104 [Figure 11: Network shutdown \(CAN\)......................................................................](#page-105-0) 106 Figure 12: Request Communication [.......................................................................](#page-106-1) 107 [Figure 13: Configuration ComM..............................................................................](#page-109-2) 110 [Figure 14: Configuration ComMGeneral.................................................................](#page-115-1) 116 [Figure 15: Configuration ComMUser......................................................................](#page-117-1) 118 Figure 16: Configuration ComMChannel [................................................................](#page-122-0) 123 [Figure 17: Configuration ComMNetworkManagement............................................](#page-124-0) 125

**List of Figures**

9 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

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

10 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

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

11 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

Communication Manager Module. A user may be the BswM, a runnable entity, a SW-C or a group of SW-Cs, which act as a single unit towards the ECU State Manager module and the Communication

Manager Module.

User Request A User can request different Communication Modes from ComM

12 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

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

13 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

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

**3.2 Related standards and norms**

<span id="page-13-0"></span>AUTOSAR\_SWS\_BSWGeneral.pdf

[30] Specification of ECU State Manager Fixed AUTOSAR\_SWS\_ECUStateManagerFixed.pdf

<span id="page-13-5"></span>[29] Specification of Basic Software Mode Manager

[31] General Specification of Basic Software Modules

[26] Basic Software Module Description Template, AUTOSAR\_TPS\_BSWModuleDescriptionTemplate.pdf

[18] Specification of FlexRay Transceiver Driver AUTOSAR\_SWS\_FlexRayTransceiver.pdf

[21] Specification of System Services Mode Management AUTOSAR\_SystemServices\_ModeManagement.pdf

14 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

15 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

AUTOSAR provides a General Specification on Basic Software modules [31] (SWS

Thus, the specification SWS BSW General shall be considered as additional and

<span id="page-14-0"></span>**3.3 Related specification**

BSW General), which is also valid for COM Manager.

required specification for COM Manager.

<span id="page-15-0"></span>**4 Constraints and assumptions**

The referenced deliverable AUTOSAR\_SWS\_ECUStateManagerFixed is set to

<span id="page-15-1"></span>**4.1 Limitations**

No restrictions.

<span id="page-15-2"></span>status "obsolete" in release 4.3.1.

**4.2 Applicability to car domains**

16 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

<span id="page-16-0"></span>**5 Dependencies to other modules**

dependencies to other modules is shown in Figure [1:](#page-16-4)

«module» Rte::Rte

«realize»

«use»

ComM

«realize»

«module» SchM::SchM

«use» «use»

«module» FrSm::FrSm

«mandatory»

«use»

«realize»

ComM:: ResourceManager

> «module» EthSM::EthSM

«mandatory»

**5.1 File structure**

<span id="page-16-2"></span>**5.1.1 Header file structure**

ComM module (see Figure 1):

EthSM\_RequestComMode

«use»

«realize»

«module» ComM::ComM

«module» Det::Det

Det\_ReportError

«realize»

«use»

«module» CanSM::CanSM

<span id="page-16-4"></span><span id="page-16-3"></span>Figure 1: Communication Manager Module context view

<span id="page-16-1"></span>requested from the users, from the Bus State Manager modules.

«mandatory» «realize»

FrSm CanSM\_ComM LinSm

A context view which shows the Communication Manager Module and the

«module» Dcm::Dcm

«mandatory»

ComM\_Dcm

«mandatory» «realize»

«realize»

Rte Dcm\_ComM NvM\_ReadBlock

ComM\_BusSM

«mandatory»

The Communication Manager Module requests the communication capabilities,

«module» LinSm::LinSM

**[SWS\_ComM\_00506]** ⌈ The ComM module shall, depending on the ComM configuration, include the header files of the modules providing interfaces to the

ComM Schedule Manager: SchM\_ComM.h RTE generated header file: Rte\_ComM.h

Diagnostic Communication Manager: Dcm\_Cbk.h

CAN State Manager: CanSM\_ComM.h

NVRAM Manager: NvM.h ECU State Manager: EcuM.h Network Management Interface: Nm.h LIN State Manager: LinSM.h

FlexRay State Manager: FrSM.h Ethernet State Manager: EthSM.h

Default Error Tracer: Det.h

«realize»

«use»

«module» NvM::NvM

«realize»

«mandatory» «mandatory»

NvM\_WriteBlock

«realize»

ComM\_Nm

«mandatory»

«use» «realize»

«module» Com::Com

ComM\_COMCbk\_<sn>

«realize»

«module» Nm::Nm

Nm

«realize» «realize»

17 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

AUTOSAR CP Release 4.3.1

ComM\_EcuM

«use»

«realize»

«use»

«module» EcuM::EcuM

«module»

BswM\_RequestMode BswM::BswM

«realize»

«mandatory»

ComM\_Dcm.h, ComM\_BusSM.h,

Basic Software Mode Manager: BswM\_ComM.h

**[SWS\_ComM\_00956]** ⌈ The module header file ComM.h shall include Rte\_ComM\_Type.h to include the types which are common used by BSW Modules

This file shall only contain types, which are not already defined in

<span id="page-17-2"></span>**[SWS\_ComM\_00463]** ⌈ The ComM module shall provide in addition to

ComM source file: ComM.c⌋ (SRS\_BSW\_00346,

*Rationale for* [SWS\\_ComM\\_00463:](#page-17-2) Source code and configuration are strictly separated. User defined configurations will not imply the change of the original

Every user can request a Communication Mode. The RTE propagates the user request to the ComM module and the Communication Mode indications from the

Two different variants of EcuM can be used, called EcuM-Fixed and EcuM-Flex. For details about the difference between to two variants, refer to EcuM-Flex [6] and

The EcuM-Fixed is responsible for initialization of ComM. Both EcuMs are also responsible to validate wake-up events and send an indication to ComM if a wake-up

If EcuM-Fixed is used, EcuM-Fixed will indicate to ComM if communication is allowed to start or not. Then EcuM-Fixed must check with ComM if the ECU can be shutdown

If EcuM-Flex is used, the above functionality (communication allowed and shutdown

ComM callback declarations: ComM\_Nm.h, ComM\_EcuMBswM.h,

ComM\_Com.h

Communication: Com.h

ComM\_Lcfg.c and ComM\_PBcfg.c at least the following files: ComM header file: ComM.h

ComM configuration file: ComM\_Cfg.h

SRS\_BSW\_00381, SRS\_BSW\_00412, SRS\_BSW\_00415)

**5.2 AUTOSAR Runtime Environment (RTE)**

<span id="page-17-1"></span>ComM to the users (for details refer to [8]).

or not, i.e. if communication is in progress or not.

of ECU) is handled by EcuM-Flex together with BswM.

**5.3 ECU State Manager (EcuM)**

⌋ ()

<span id="page-17-0"></span>source code.

EcuM-Fixed [30].

is validated.

and Software Components.

Rte\_ComM\_Type.h.⌋ ()

18 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

<span id="page-18-0"></span>**5.4 Basic Software Mode Manager (BswM)**

lists of BswM to be able to request ComM modes via BswM.

PNC state changes to the BswM.⌋ ()

**5.5 NVRAM Manager**

Management.

NVRAM.

<span id="page-18-3"></span>Modes.

**5.7 LIN State Manager**

the Communication Mode to a bus state.

The BswM realizes two functionalities Mode Arbitration and Mode Control to allow the application of an Application Mode Management and a Vehicle Mode

The BswM propagates user requests to the ComM module, if configured in the action

The BswM controls the PDU Groups in the AUTOSAR Communication Module

[**SWS\_ComM\_00976**] ⌈ ComM indicates all channel main state changes and all

<span id="page-18-1"></span>If EcuM-Flex is used, BswM will indicate to ComM if communication is allowed or not.

The ComM module uses the NVRAM Manager to store and read non-volatile data.

*Comment:* The NVRAM Manager must be initialized after a power up or reset of the

The DCM performs the scheduling of diagnostic PDUs. The DCM acts as a user by requesting Communication Mode COMM\_FULL\_COMMUNICATION via a "DCM\_ActiveDiagnostic" indication if diagnostics shall be performed. The DCM does not provide an API to start/stop sending and receiving but guarantees that the communication capabilities are according to the ComM module Communication

The LIN State Manager controls the actual states of the LIN bus that correspond to a Communication Mode of the ComM module. The ComM module requests a Communication Mode from the LIN State Manager and the LIN State Manager maps

ECU. It must be initialized before ComM, as when ComM is initialized, ComM assumes that NVRAM is ready to be used, and that it can read back non-volatile configuration data. When ComM is de-initialized, it writes non-volatile data to

(COM), if the call of Com\_IpduGroupControl is configured in the action list.

For details on initial values of the NVRAM data refer to Chapter [10.](#page-107-0)

<span id="page-18-2"></span>**5.6 Diagnostic Communication Manager (DCM)**

19 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

The CAN State Manager controls the actual states of the CAN bus that correspond to a Communication Mode of the ComM module. The ComM module requests a Communication Mode from the CAN State Manager and the CAN State Manager

The FlexRay State Manager controls the actual states of the FlexRay bus that correspond to a Communication Mode of the ComM module. The ComM module requests a Communication Mode from the FlexRay State Manager and the FlexRay

The Ethernet State Manager controls the actual states of the Ethernet bus that correspond to a Communication Mode of the ComM module. The ComM module requests a Communication Mode from the Ethernet State Manager and the Ethernet

The ComM module uses the NM to synchronize the control of communication

The DET provides services for reporting development, runtime, and transient errors.

**[SWS\_ComM\_00975]** ⌈ The AUTOSAR Communication module (COM) shall be

used to distribute the status information about PNCs using COM signals.⌋ ()

<span id="page-19-0"></span>**5.8 CAN State Manager**

**5.9 FlexRay State Manager**

**5.10Ethernet State Manager**

**5.11Network Management (NM)**

**5.12Default Error Tracer (DET)**

**5.13Communication (COM)**

<span id="page-19-5"></span>(see Section [7.8\)](#page-58-0)

<span id="page-19-1"></span>maps the Communication Mode to a bus state.

<span id="page-19-2"></span>State Manager maps the Communication Mode to a bus state.

<span id="page-19-3"></span>State Manager maps the Communication Mode to a bus state.

<span id="page-19-4"></span>capabilities across the network (synchronous start-up and shutdown).

20 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

SWS\_ComM\_00418

SWS\_ComM\_00499

SWS\_ComM\_00499

SWS\_ComM\_00499

SWS\_ComM\_00146

SWS\_ComM\_00464

SWS\_ComM\_00499

SWS\_ComM\_00499

SWS\_ComM\_00499

SWS\_ComM\_00419

SWS\_ComM\_00499

SWS\_ComM\_00499

SWS\_ComM\_00499

SWS\_ComM\_00234

SWS\_ComM\_00499

<span id="page-20-0"></span>**6 Requirements traceability**

SRS\_BSW\_00004 All Basic SW Modules shall perform a

SRS\_BSW\_00005 Modules of the µC Abstraction Layer

SRS\_BSW\_00009 All Basic SW Modules shall be

standard.

platforms.

SRS\_BSW\_00158 All modules of the AUTOSAR Basic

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

separate initialization function

Software shall strictly separate configuration from implementation

provide a microcontroller abstraction layer which provides a standardized interface to higher software layers

provide a hardware abstraction layer

shall provide configuration rules and constraints to enable plausibility checks

provide information about their

function defined in a common API in the

dependency from faults, signal qualities,

the interrupt frame definition from the

shall check passed API parameters for

and functions that are running in interrupt

routines shall be done by the Operating System, complex drivers or modules

21 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

SWS\_ComM\_00649

SWS\_ComM\_00147

SWS\_ComM\_00499

SWS\_ComM\_00459

SWS\_ComM\_00499

SWS\_ComM\_00499

SWS\_ComM\_00456

SWS\_ComM\_00463

SWS\_ComM\_00820

SWS\_ComM\_00499

SWS\_ComM\_00820

SWS\_ComM\_00146

SWS\_ComM\_00499

SWS\_ComM\_00649

SWS\_ComM\_00429

SWS\_ComM\_00499

SWS\_ComM\_00649

SRS\_BSW\_00327 Error values naming convention SWS\_ComM\_00234

separate error and status information

SRS\_BSW\_00337 Classification of development errors SWS\_ComM\_00234

AUTOSAR ECU out of modules provided as source code and modules provided as

configuration of Basic SW modules shall be preferably in physical time unit

shall provide at least a basic set of

in a standard type header file

constants shall be placed and organized

compiler specific scope shall be placed and organized in a single type header

standard return type shall be defined

implemented by AUTOSAR Basic Software Modules shall be void

keywords of compiler specific scope shall be placed and organized in a compiler specific type and keyword header

shall not return specific development

be named according the defined

AUTOSAR Basic Software Module shall

SRS\_BSW\_00378 AUTOSAR shall provide a boolean type SWS\_ComM\_00499

SRS\_BSW\_00331 All Basic Software Modules shall strictly

SRS\_BSW\_00341 Module documentation shall contains all needed informations

object code, even mixed

SRS\_BSW\_00336 Basic SW module shall be able to shutdown

SRS\_BSW\_00342 It shall be possible to create an

SRS\_BSW\_00343 The unit of time for specification and

SRS\_BSW\_00344 BSW Modules shall support link-time configuration

SRS\_BSW\_00345 BSW Modules shall support pre-compile configuration

SRS\_BSW\_00346 All AUTOSAR Basic Software Modules

module files

SRS\_BSW\_00353 All integer type definitions of target and

SRS\_BSW\_00357 For success/failure of an API call a

SRS\_BSW\_00358 The return type of init() functions

SRS\_BSW\_00361 All mappings of not standardized

SRS\_BSW\_00369 All AUTOSAR Basic Software Modules

SRS\_BSW\_00373 The main processing function of each

convention

SRS\_BSW\_00375 Basic Software Modules shall report wake-up reasons

SRS\_BSW\_00377 A Basic Software Module can return a

module specific types

error codes via the API

SRS\_BSW\_00348 All AUTOSAR standard types and

22 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

SWS\_ComM\_00463

SWS\_ComM\_00234

SWS\_ComM\_00499

SWS\_ComM\_00499

SWS\_ComM\_00499

SWS\_ComM\_00242, SWS\_ComM\_00612, SWS\_ComM\_00858

SWS\_ComM\_00370

SWS\_ComM\_00463

SWS\_ComM\_00499

SWS\_ComM\_00146

SWS\_ComM\_00463

SWS\_ComM\_00499

SWS\_ComM\_00499

SWS\_ComM\_00499

SWS\_ComM\_00499

SWS\_ComM\_00499

SWS\_ComM\_00499

SWS\_ComM\_00499

SRS\_BSW\_00381 The pre-compile time parameters shall be

SRS\_BSW\_00386 The BSW shall specify the configuration for detecting an error

SRS\_BSW\_00398 The link-time configuration is achieved on

SRS\_BSW\_00404 BSW Modules shall support post-build configuration

SRS\_BSW\_00405 BSW Modules shall support multiple configuration sets

SRS\_BSW\_00406 A static status variable denoting if a BSW

module is called

implementation

SRS\_BSW\_00412 References to c-configuration parameters

SRS\_BSW\_00407 Each BSW module shall provide a

SRS\_BSW\_00413 An index-based accessing of the

SRS\_BSW\_00414 Init functions shall have a pointer to a

SRS\_BSW\_00415 Interfaces which are provided exclusively

SRS\_BSW\_00416 The sequence of modules to be initialized shall be configurable

SRS\_BSW\_00417 Software which is not part of the SW-C

SRS\_BSW\_00423 BSW modules with AUTOSAR interfaces

SRS\_BSW\_00424 BSW module main processing functions

SRS\_BSW\_00425 The BSW module description template

SRS\_BSW\_00426 BSW Modules shall ensure data

the SW-C Template

between BSW modules

SRS\_BSW\_00422 Pre-de-bouncing of error status

dedicated header file

DEM is fully operational.

parameter

header file

placed into a separate configuration

SRS\_BSW\_00385 List possible error notifications SWS\_ComM\_00234

object code basis in the stage after

module is initialized shall be initialized with value 0 before any APIs of the BSW

function to read out the version information of a dedicated module

shall be placed into a separate h-file

configuration structure as single

instances of BSW modules shall be done

for one module shall be separated into a

shall report error events only after the

information is done within the DEM

shall be describable with the means of

shall not be allowed to enter a wait state

shall provide means to model the defined trigger conditions of schedulable objects

consistency of data which is shared

SRS\_BSW\_00427 ISR functions shall be defined and SWS\_ComM\_00499

compiling and before linking

23 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

SWS\_ComM\_00499

SWS\_ComM\_00499

SWS\_ComM\_00499

SWS\_ComM\_00499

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

documented in the BSW module

processing function(s) has to be

executed in a specific order or sequence

processing functions for read/receive and

possibility to define RAM segments which are not to be initialized during startup

SRS\_BSW\_00429 Access to OS is restricted SWS\_ComM\_00499

allowed to be called from task bodies provided by the BSW Scheduler

initiate the wake-up and keep awake

modes independently for each physical

by an independent communication mode

support two communication modes for

provide an API which allows application to query the current communication mode

provide an indication of communication

request after wakeup shall be

able to prevent waking up physical

coordinate multiple communication

provide an API allowing collecting

communication requests

each physical channel

description template

write/transmit data path

SRS\_BSW\_00428 A BSW module shall state if its main

SRS\_BSW\_00432 Modules should have separate main

SRS\_BSW\_00433 Main processing functions are only

SRS\_BSW\_00437 Memory mapping shall provide the

SRS\_BSW\_00439 Enable BSW modules to handle interrupts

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

24 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

SWS\_ComM\_00159

SWS\_ComM\_00327

SWS\_ComM\_00079

SWS\_ComM\_00138

SWS\_ComM\_00108, SWS\_ComM\_00224

SWS\_ComM\_00124, SWS\_ComM\_00156, SWS\_ComM\_00163

SWS\_ComM\_00664

SWS\_ComM\_00176

SWS\_ComM\_00164, SWS\_ComM\_00959

SWS\_ComM\_00165

SWS\_ComM\_00165

SWS\_ComM\_00165, SWS\_ComM\_01014, SWS\_ComM\_01015

channels

SRS\_ModeMgm\_09090 Relationship between users and physical

compile time

SRS\_ModeMgm\_09133 It shall be possible to assign physical

SRS\_ModeMgm\_09149 The Communication Manager shall

SRS\_ModeMgm\_09155 The Communication Manager shall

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

channels shall be configurable at pre

provide an API for querying the requested communication mode

provide a counter for inhibited communication requests

communication mode limitation,

channels to the Communication Manager

number of inhibited "Full Communication"

independently for each physical channel

support users that are connected to no

able to handle the Partial Networks on

arbitrate and coordinate requests from users on physical channel and users on

state machine shall be instantiated

internal and external PNC activation

25 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

<span id="page-25-0"></span>**7 Functional specification**

[SWS\\_ComM\\_00110\)](#page-74-3).⌋ ()

since release 2.0.

[SWS\\_ComM\\_00079\)](#page-76-2).

channel.⌋ (SRS\_ModeMgm\_09083)

channel.⌋ (SRS\_ModeMgm\_09083)

The Communication Manager (ComM) module simplifies the resource management for the users, whereat users may be runnable entities, SW-Cs, the BswM (e.g. SW-C

<span id="page-25-2"></span>**[SWS\_ComM\_00867]** ⌈ The ComM shall provide three different Communication

<span id="page-25-1"></span>**[SWS\_ComM\_00151]** ⌈ For a user it shall only be possible to request the

*Rationale for [SWS\\_ComM\\_00151:](#page-25-1)* The Communication Mode

<span id="page-25-3"></span>**[SWS\_ComM\_00868]** ⌈ The Communication Mode

*Note:* The possibility to request COMM\_SILENT\_COMMUNICATION mode is removed

*Comment:* The ComM module allows querying the Communication Mode requested by a particular user (see ComM\_GetRequestedComMode(),

*Comment:* The ComM module allows querying the actual Communication Mode of a channel (see ComM\_GetCurrentComMode(), [SWS\\_ComM\\_00083\)](#page-76-3)

**[SWS\_ComM\_00845]** ⌈ In COMM\_FULL\_COMMUNICATION mode, the ComM module

**[SWS\_ComM\_00846]** ⌈ In COMM\_NO\_COMMUNICATION mode, the ComM module

<span id="page-25-4"></span>**[SWS\_ComM\_00686]** ⌈ If at least one of multiple independent user requests

shall allow transmission and reception on the affected physical

shall prevent transmission and reception on the affected physical

demands a higher Communication Mode (see [SWS\\_ComM\\_00867](#page-25-2) and [SWS\\_ComM\\_00868\)](#page-25-3), the ComM module shall set this higher

Modes. The highest Communication Mode shall be COMM\_FULL\_COMMUNICATION. The lowest Communication Mode shall be

Communication Modes COMM\_NO\_COMMUNICATION and COMM\_FULL\_COMMUNICATION (see ComM\_RequestComMode(),

COMM\_SILENT\_COMMUNICATION and sub-modes/sub-states are only

COMM\_SILENT\_COMMUNICATION shall only be used for network

request via BswM) or DCM (communication needed to diagnostic purpose).

COMM\_NO\_COMMUNICATION.⌋ (SRS\_ModeMgm\_09083)

necessary for synchronization with AUTOSAR NM.

synchronization.⌋ (SRS\_ModeMgm\_09083)

26 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

Communication Mode as the target Communication

requests according to the "highest wins" strategy: COMM\_FULL\_COMMUNICATION Communication Mode overrules

latest user request of the same user shall overwrite an old user request

ComMNmVariant=FULL|LIGHT|NONE [\(ECUC\\_ComM\\_00568\)](#page-123-1), an

COMM\_FULL\_COMMUNICATION request for the specified communication

(evaluated according to [SWS\\_ComM\\_00686\)](#page-25-4) per communication channel. This target mode can differ temporarily from the actual mode controlled by

*Rationale for [SWS\\_ComM\\_00686:](#page-25-4)* ComM coordinates multiple independent user

**[SWS\_ComM\_00500]** ⌈ The ComM module shall not queue user requests. The

DCM\_ActiveDiagnostic indication shall be treated as a

channel (see ComM\_DCM\_ActiveDiagnostic(channel)*,*

**[SWS\_ComM\_00092]** ⌈ There shall be one Communication Mode target state

*Comment:* Mode switching by the corresponding Bus State Manager module takes

ComM\_GetCurrentComMode() (see [SWS\\_ComM\\_00083\)](#page-76-3) to the Bus State Manager module(s) for the channel(s) the user are configured to (see

corresponding Bus State Manager module since the ComM module does

knowledge about channels. This feature is necessary for privileged SW-Cs, which (have to) know about the system topology, e.g. system diagnostic

the corresponding Bus State Manager module.⌋ ()

<span id="page-26-1"></span>**[SWS\_ComM\_00084]** ⌈ The ComM module shall propagate a call of

also [SWS\\_ComM\\_00176](#page-77-1) and [SWS\\_ComM\\_00798\)](#page-77-2)⌋ ()

*Rationale for [SWS\\_ComM\\_00084:](#page-26-1)* State requests have to be propagated to the

*Comment*: This feature is not used by a "normal SW-C" because they don't have

time and a mode inhibition can be active.

not control the actual bus state.

functions.

*Rationale for [SWS\\_ComM\\_00866:](#page-26-0)* If more channels needed for diagnostic purpose, DCM needs to indicate DCM\_ActiveDiagnostic for each channel.

Mode.⌋ (SRS\_ModeMgm\_09078)

COMM\_NO\_COMMUNICATION.

even if the request is not finished.⌋ ()

<span id="page-26-0"></span>**[SWS\_ComM\_00866]** ⌈ If configuration parameter

[SWS\\_ComM\\_00873\)](#page-83-1).⌋ ()

27 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

<span id="page-26-2"></span>**[SWS\_ComM\_00884]** ⌈ The ComM module shall store status if communication for a

channel is allowed or not allowed in separate CommunicationAllowed boolean flags for all supported channels. The default value after ComM

initialization shall be communication is not allowed, i.e.

in [SWS\\_ComM\\_00884](#page-26-2) shall be provided to ComM in ComM\_CommunicationAllowed(<channel>, TRUE|FALSE)[\(SWS\\_ComM\\_00871\)](#page-84-2) indications.⌋ ()

<span id="page-27-0"></span>**[SWS\_ComM\_00885]** ⌈ Status changes for communication allowed or not allowed

CommunicationAllowed=FALSE.⌋ ()

28 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

29 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

ComMPncSupport is set to TRUE. (see [ECUC\\_ComM\\_00839\)](#page-112-0).⌋ ()

**[SWS\_ComM\_00911]** ⌈ Enabling or disabling of the PNC functionality shall be postbuild configurable using the parameter ComMPncEnabled (see

<span id="page-28-0"></span>**7.1 Partial Network Cluster Management**

represent the communication mode of a PNC.

ComM users are used to request and release the PNCs.

COM bit vector by means of a COM signal to ComM.

Deactivation of single FlexRay ECU is not possible.

[ECUC\\_ComM\\_00878\)](#page-115-2).⌋ ()

<span id="page-28-2"></span>**7.1.2 Partial Network Cluster Management Functionality**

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

<span id="page-28-1"></span>**7.1.1 Overview**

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

PNC (result of the PNC state machine) via one or more communications busses using one or more COM signals ,as a bit vector, containing a bit which represents the status of the PNC with ComMPncComSignalDirection "TX" assigned to this PNC. (For more details, refer to [Figure 2: PNC State](#page-31-0) 

**[SWS\_ComM\_00986]** ⌈ The ComM shall provide the API ComM\_COMCbk\_<sn>() to

**[SWS\_ComM\_00916]** ⌈ The ComM module shall be able to distribute the status of a

one ComMPncId resides, shall be determined as follows: byteIndex=(ComMPncId div 8) - <PNC Vector Offset>

[SWS\\_ComM\\_00908\)](#page-30-0)

information bits).⌋ ()

[Machine\)](#page-31-0)⌋ ()

<span id="page-29-0"></span>**7.1.3 ComM PNC state machine**

bitIndex=(ComMPncId mod 8)⌋ ()

bitIndex, not how it shall be implemented.

indicate a change of signal(s) within the module communication.⌋ ()

PNC state machine by calling BswM\_ComM\_CurrentPncMode(). (refer to

30 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

**[SWS\_ComM\_00953]** ⌈ If the PNC functionality is enabled using the configuration

related actions (channel related actions, see Chapter 7.3).⌋ ()

**[SWS\_ComM\_00909]** ⌈ For every Partial Network, only one PNC state machine

of the amount of ComMChannels).⌋ ()

parameter ComMPncEnabled set to TRUE (see [ECUC\\_ComM\\_00878\)](#page-115-2), all actions related to PNC changes shall be executed before the channel

shall be implemented (i.e. One PNC state machine per PNC, independent

**[SWS\_ComM\_00920]** ⌈ The ComM module shall support up to 56 PNC state

COMM\_PNC\_FULL\_COMMUNICATION and COMM\_PNC\_NO\_COMMUNICATION.⌋ ()

**[SWS\_ComM\_00924]** ⌈ The PNC state machine shall consist of the two main states

**[SWS\_ComM\_00907]** ⌈ The PNC main state COMM\_PNC\_FULL\_COMMUNICATION shall consist of the sub states COMM\_PNC\_PREPARE\_SLEEP, COMM\_PNC\_READY\_SLEEP and COMM\_PNC\_REQUESTED.⌋ ()

<span id="page-30-0"></span>**[SWS\_ComM\_00908]** ⌈ Every state change (listed within the ComM\_PncModeType), excluding entering of the main state COMM\_PNC\_NO\_COMMUNICATION

BswM\_ComM\_CurrentPncMode() with the entered PNC state.⌋ ()

triggered by a call to ComM\_RequestComMode() shall be executed in the

bitvectors with signal type "EIRA" equals '1', then the bit corresponding to

ComMPncGatewayType is set to COMM\_GATEWAY\_TYPE\_ACTIVE for a ComMChannel and at least one bit corresponding to the PNC within the Rx bitvectors with signal type "ERA" equals '1', then the bit corresponding to

AUTOSAR Communication module about a received signal containing PNC

**[SWS\_ComM\_00978]** ⌈ State transitions of the PNC state machines in ComM,

*Comment*: Every PN activation triggers sending of the PN-vector n-times thus it

**[SWS\_ComM\_00944]** ⌈ If at least one bit corresponding to the PNC within the Rx

**[SWS\_ComM\_00945]** ⌈ If the configuration parameter ComMPncGatewayEnabled

**[SWS\_ComM\_00971]** ⌈ The trigger ComM\_COMCbk represents a notification by the

**[SWS\_ComM\_00972]** ⌈ The trigger "ComMUser" represents a notification about a

**[SWS\_ComM\_00987]** ⌈ Within the ComM\_MainFunction\_<Channel\_Id> of a channel that is mapped to one or more PNCs, the requested state shall be handled in

communication request of a ComMUser by calling the API

coming from PowerOff, shall be notified by the API call

ComM\_MainFunction\_<Channel\_Id> only.⌋ ()

would increase the busload without debouncing.

this PNC whithin EIRA in ComM shall be set to '1'⌋ ()

(see [ECUC\\_ComM\\_00840\)](#page-110-0) is true and the parameter

this PNC within ERA in ComM shall be set to '1'.⌋ ()

status information called ERA of EIRA.⌋ ()

ComM\_RequestComMode().⌋ ()

the following order:

channel

machines. ⌋ ()

31 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

2. ComM user requests of ComM users mapped to that channel

1. ComM user requests of ComM users mapped to one or more PNCs of that

ComM\_EcuM\_WakeUpIndication() [ComMSynchronousWakeUp = TRUE] /BswM\_ComM\_CurrentPncMode() Start ComMPncPrepareSleepTimer

ComMPncPrepareSleepTimer

/BswM\_ComM\_CurrentPncMode()

[expired]

3. ERA (if the configuration switch ComMPncGatewayEnabled is set to

*Comment*: Requests are handled in main functions of those channels they affect.

**[SWS\_ComM\_00919]** ⌈ It shall be possible to assign more than one COM signal

container ComMPncComSignal (see [ECUC\\_ComM\\_00881\)](#page-127-1).⌋ ()

*Rational:* This allows the configurator to assign e.g. one EIRA and n ERAs to one

*Comment*: The different IDs of EIRA can be configured to the physical supported

**[SWS\_ComM\_00827**]⌈ Regarding "Communication allowed" and mode inhibitions,

COMM\_PNC\_FULL\_COMMUNICATION

ComM\_RequestComMode() OR ComM\_COMCbk() [ComMUser = NoCom AND (NOT (PNC bit within ERAn = 1 AND ComMPncGatewayEnabled = TRUE))] /BswM\_ComM\_CurrentPncMode() Com\_SendSignal()

Release Channel Full Communication Request

requests originating from a pnc state machine shall be treated like user

COMM\_PNC\_READY\_SLEEP COMM\_PNC\_PREPARE\_SLEEP

ComM\_COMCbk() [PNC bit within EIRA = 0] /BswM\_ComM\_CurrentPncMode() Start ComMPncPrepareSleepTimer

ComM\_COMCbk() [PNC bit within EIRA = 1] /BswM\_ComM\_CurrentPncMode() Stop ComMPncPrepareSleepTimer

> ComM\_EcuM\_PNCWakeUpIndication() /BswM\_ComM\_CurrentPncMode() Start ComMPncPrepareSleepTimer

ComM\_RequestComMode() OR ComM\_COMCbk() [ComMUser = FullCom OR (PNC bit within ERAn = 1 AND ComMPncGatewayEnabled = TRUE) ] /BswM\_ComM\_CurrentPncMode() Com\_SendSignal()

Channel Full Communication Request() Stop ComMPncPrepareSleepTimer

channels FlexRay, Can1, Can2 …

COMM\_PNC\_REQUESTED

shall be the default PNC state from power off.⌋ ()

requests for the according channels.⌋ ()

containing bits representing the PNC to one PNC using the configuration

TRUE) 4. EIRA⌋ ()

PNC.

ComM\_RequestComMode() OR ComM\_COMCbk() [ComMUser = FullCom OR (PNC bit within ERAn = 1 AND ComMPncGatewayEnabled = TRUE) ] /BswM\_ComM\_CurrentPncMode() Com\_SendSignal()

ComM\_RequestComMode() OR ComM\_COMCbk() [ComMUser = FullCom OR (PNC bit within ERAn = 1 AND ComMPncGatewayEnabled = TRUE) ] /BswM\_ComM\_CurrentPncMode() Com\_SendSignal()

Channel Full Communication Request()

Channel Full Communication Request()

32 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

**[SWS\_ComM\_00926]** ⌈ The PNC main state COMM\_PNC\_NO\_COMMUNICATION

COMM\_PNC\_NO\_COMMUNICATION

ComM\_COMCbk() [PNC bit within EIRA = 1] /BswM\_ComM\_CurrentPncMode()

PowerOff

**Figure 2: PNC State Machine**

<span id="page-31-0"></span>**7.1.3.1 Behavior in PNC main state COMM\_PNC\_NO\_COMMUNICATION**

The main state COMM\_PNC\_NO\_COMMUNICATION is the target state as long as

**[SWS\_ComM\_00931]** ⌈ If the API ComM\_EcuM\_WakeUpIndication() is called in

**[SWS\_ComM\_00990]** ⌈ If the API ComM\_EcuM\_WakeUpIndication() is called in

**[SWS\_ComM\_00964]**⌈ If the API ComM\_EcuM\_PNCWakeUpIndication(<PNC>)

COMM\_PNC\_NO\_COMMUNICATION until the PNC request is received

PNC state COMM\_PNC\_NO\_COMMUNICATION, and the configuration switch ComMSynchronousWakeUp is set to TRUE (see [ECUC\\_ComM\\_00695\)](#page-113-0), the PNC main state COMM\_PNC\_NO\_COMMUNICATION shall be left and the PNC sub state

PNC state COMM\_PNC\_NO\_COMMUNICATION, and the configuration switch

the PNC is neither requested ECU internally nor requested externally.

ComMSynchronousWakeUp is set to FALSE, the PNC main state COMM\_PNC\_NO\_COMMUNICATION shall be the current state.⌋ ()

*Comment*: In case of asynchronous wake up, the PNC state shall stay in

is called in PNC state PNC\_NO\_COMMUNICATION, the PNC main state

**[SWS\_ComM\_00932]** ⌈ When at least one ComMUser assigned to this PNC

COMM\_PNC\_NO\_COMMUNICATION, this state shall be left and the sub state

at least one bit representing this PNC in EIRA changes to '1', the main state

COMM\_PNC\_NO\_COMMUNICATION shall be left and the sub state

ComMPncGatewayEnabled [\(ECUC\\_ComM\\_00840\)](#page-110-0) equals TRUE.⌋ ()

**[SWS\_ComM\_00927]** ⌈ After switching on the power supply, main state COMM\_PNC\_NO\_COMMUNICATION shall be entered from PowerOff.⌋ ()

COMM\_PNC\_REQUESTED shall be entered if the parameter

**[SWS\_ComM\_00933]** ⌈ When in main state COMM\_PNC\_NO\_COMMUNICATION

**[SWS\_ComM\_00934]** ⌈ When in main state COMM\_PNC\_NO\_COMMUNICATION at least one bit representing this PNC in an ERAn changes to '1', the main state

**7.1.3.2 On entry of PNC main state COMM\_PNC\_NO\_COMMUNICATION from** 

PNC\_NO\_COMMUNICATION shall be left and the PNC sub state

COMM\_PNC\_FULL\_COMMUNICATION shall be entered.⌋ ()

COMM\_PNC\_NO\_COMMUNICATION shall be left and the

COMM\_PNC\_READY\_SLEEP shall be entered. ⌋ ()

COMM\_PNC\_PREPARE\_SLEEP shall be entered.⌋ ()

(PNC bit in EIRA is set to '1').

PNC\_PREPARE\_SLEEP shall be entered.⌋ ()

COMM\_PNC\_REQUESTED of the main state

**PowerOff**

requests "Full Communication" in PNC main state

33 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

**7.1.3.3 Behavior in PNC main state COMM\_PNC\_FULL\_COMMUNICATION**

**7.1.3.4 On entry of PNC sub state COMM\_PNC\_REQUESTED**

**[SWS\_ComM\_00930]** ⌈ When entering the PNC sub state

**[SWS\_ComM\_00992]** ⌈ When entering the PNC sub state

PNC for the Com signals assigned to this PNC with

== COMM\_GATEWAY\_TYPE\_PASSIVE

"1".⌋ (SRS\_ModeMgm\_09243)

Full Communication.⌋ ()

"TX".⌋ ()

**[SWS\_ComM\_00929]** ⌈ All ComMChannels assigned to this PNC shall be in state

COMM\_PNC\_REQUESTED and if ComMPncGatewayEnabled = FALSE, the API Com\_SendSignal()shall be called with the value '1' for the bit representing this PNC for the Com signal assigned to this PNC with ComMPncComSignalDirection

COMM\_PNC\_REQUESTED and if ComMPncGatewayEnabled = TRUE, the API Com\_SendSignal() shall be called with the value '1' for the bits representing this

ComMPncComSignalDirection "TX" for all ComM channels related to this PNC and having ComMPncGatewayType == COMM\_GATEWAY\_TYPE\_ACTIVE.⌋ ()

<span id="page-33-1"></span>**[SWS\_ComM\_00993]** ⌈ Every time the sub state COMM\_PNC\_REQUESTED is

**[SWS\_ComM\_00164]** ⌈ If ComMPncGatewayEnabled == TRUE and either on entering COMM\_PNC\_REQUESTED or within COMM\_PNC\_REQUESTED, the API Com\_SendSignal() shall be called with the value "1" for the bit representing this PNC for the Com signal assigned to this PNC with ComMPncComSignalDirection == "TX" on all ComM channels related to this PNC where ComMPncGatewayType

if at least one ComM user assigned to this PNC request "Full Com" or at least one ComMPncComSignal received by Com\_ReceiveSignal() from a channel where

COMM\_FULL\_COMMUNICATION for all configured ComM channels for

entered from other states, ComM shall request

**7.1.3.5 Behavior in PNC sub state COMM\_PNC\_REQUESTED**

the signal attributes ComMPncComSignalDirection == "RX" and ComMPncComSignalKind == "ERA" and the channel attribute

ComMPncGatewayType == "COMM\_GATEWAY\_TYPE\_ACTIVE" is set to

<span id="page-33-0"></span>**[SWS\_ComM\_00959]** ⌈ If ComMPncGatewayEnabled == TRUE and within

this PNC, even if the channel is already requested.⌋ ()

34 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

COMM\_PNC\_REQUESTED, the API Com\_SendSignal() shall be called with the value "0" for the bit representing this PNC for the Com signal assigned to this PNC with ComMPncComSignalDirection == "TX" on all ComM channels related to this PNC where ComMPncGatewayType == COMM\_GATEWAY\_TYPE\_PASSIVE if all

ComM users assigned to this PNC request "No Com" and all ComMPncComSignals received by Com\_ReceiveSignal() from a channel where the signal attributes ComMPncComSignalDirection == "RX" and ComMPncComSignalKind == "ERA"

"COMM\_GATEWAY\_TYPE\_ACTIVE" are set to "0".⌋ ( SRS\_ModeMgm\_09243)

**[SWS\_ComM\_00966]** ⌈ If ComM0PncVectorAvoidance is set to TRUE and if all

As soon as at least one signal is set back to '1' again, the ComM module shall

As long as a PNC is requested remotely (i.e. at least one bit within the ERA signal

**[SWS\_ComM\_00938]** ⌈ When all ComMUsers assigned to this PNC request "No Communication", the sub state COMM\_PNC\_REQUESTED shall be left and the sub state COMM\_PNC\_READY\_SLEEP shall be entered, if the configuration switch

**[SWS\_ComM\_00991]** ⌈ When all ComMUsers assigned to this PNC request "No

As long as at least one ComMUser assigned to this PNC requests "Full Communication", COMM\_PNC\_REQUESTED will be the current PNC state.

signals are set to '0' (because of [SWS\\_ComM\\_00959\)](#page-33-0) for the referenced ComMChannel(s), the ComM module shall release this ComMChannel.

ComMPncGatewayEnabled is set to TRUE (see [ECUC\\_ComM\\_00840\)](#page-110-0),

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

**7.1.3.7 Behavior in PNC sub state COMM\_PNC\_READY\_SLEEP**

ComMPncGatewayEnabled is set to FALSE.⌋ ()

ComMPncGatewayEnabled is set to TRUE.⌋ ()

"TX".⌋ ()

channels for this PNC.⌋ ()

and the channel attribute ComMPncGatewayType ==

request this ComMChannel again.⌋ ()

35 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

As long as the PNC is requested (i.e. at least one PNC bit within EIRA equals '1')

**[SWS\_ComM\_00940]** ⌈ If the PNC is released (i.e. all PNC bits within EIRA equals '0'), the sub state COMM\_PNC\_READY\_SLEEP shall be left and the sub state

**[SWS\_ComM\_00165]**⌈ In PNC sub state COMM\_PNC\_READY\_SLEEP when at

representing this PNC in an ERAn changes to '1', this state shall be left and the sub state COMM\_PNC\_REQUESTED shall be entered.⌋ ( SRS\_ModeMgm\_09246

least one ComMUser assigned to this PNC requests "Full Communication" or ComMPncGatewayEnabled [\(ECUC\\_ComM\\_00887\)](#page-111-0) equals TRUE and one bit

**7.1.3.8 On entry of PNC sub state COMM\_PNC\_PREPARE\_SLEEP**

**7.1.3.9 Behavior in PNC sub state COMM\_PNC\_PREPARE\_SLEEP**

running and no changes in ComMUser, EIRA or ERAn occur, COMM\_PNC\_PREPARE\_SLEEP will be the current state.

**[SWS\_ComM\_00952]** ⌈ If the sub state COMM\_PNC\_PREPARE\_SLEEP is

entered, the timer ComMPncPrepareSleepTimer (see [ECUC\\_ComM\\_00841\)](#page-112-1) shall

As long as the timer ComMPncPrepareSleepTimer (see [ECUC\\_ComM\\_00841\)](#page-112-1) is

[ECUC\\_ComM\\_00841\)](#page-112-1) expires, the PNC sub state COMM\_PNC\_PREPARE\_SLEEP shall be left and the PNC main state COMM\_PNC\_NO\_COMMUNICATION shall be

**[SWS\_ComM\_00947]** ⌈ When the timer ComMPncPrepareSleepTimer (see

**[SWS\_ComM\_00948]** ⌈ When in COMM\_PNC\_PREPARE\_SLEEP at least one

**[SWS\_ComM\_00950]** ⌈ When in COMM\_PNC\_PREPARE\_SLEEP at least one PNC bit within EIRA changes to '1', the sub state COMM\_PNC\_PREPARE\_SLEEP shall be left. The timer ComMPncPrepareSleepTimer shall be stopped and the sub

**[SWS\_ComM\_00951]** ⌈ When in sub state COMM\_PNC\_PREPARE\_SLEEP at

ComMUser assigned to this PNC requests "Full Communication", the

ComMPncPrepareSleepTimer shall be stopped and the sub state

COMM\_PNC\_PREPARE\_SLEEP state shall be left. The timer

COMM\_PNC\_REQUESTED state shall be entered.⌋ ()

state COMM\_PNC\_READY\_SLEEP shall be entered. ⌋ ()

ComMPncGatewayEnabled equals TRUE, the sub state

least one PNC bit within ERAn changes to '1' and the parameter

and no ComMUser assigned to this PNC requests "Full Communication",

COMM\_PNC\_READY\_SLEEP will be the current state.

COMM\_PNC\_PREPARE\_SLEEP shall be entered. ⌋ ()

,SRS\_ModeMgm\_09247, SRS\_ModeMgm\_09248)

be started with the configured initial value.⌋ ()

entered.⌋ ()

36 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

COMM\_PNC\_PREPARE\_SLEEP shall be left. The timer

COMM\_PNC\_REQUESTED shall be entered.⌋ ()

(COMM\_GATEWAY\_TYPE\_ACTIVE).⌋ ()

**7.1.4.1 Active PNC Gateway**

system channel that releases a PNC.

PNC gateway is requesting the PNC.

**7.1.4.2 Passive PNC Gateway**

[PNC State Machine.](#page-31-0)

<span id="page-36-0"></span>**7.1.4 PNC Gateway**

configured.

ComMPncPrepareSleepTimer shall be stopped and the sub state

**[SWS\_ComM\_00981]** ⌈ If the configuration parameter ComMPncGatewayEnabled

(see [ECUC\\_ComM\\_00840\)](#page-110-0) is TRUE, the default gateway type shall be active

*Comment to SWS\_ComM\_00981*: It can be assumed that both signal types (i.e. ComMPncComSignalKind = EIRA and ComMPncComSignalKind = ERA) are

*Note:* Even if the configuration parameter ComMPncGatewayEnabled (see

COMM\_GATEWAY\_TYPE\_ACTIVE for a ComMChannel (see

[ECUC\\_ComM\\_00840\)](#page-110-0) is TRUE and the parameter ComMPncGatewayType is set to

[ECUC\\_ComM\\_00842\)](#page-120-0), the active PNC gateway still behaves as shown in [Figure 2:](#page-31-0) 

*Comment*: An active PNC gateway on a system channel shall be the last node on a

*Comment*: If the bit for a PNC is equal to zero in all ERAn, no other node than the

*Comment*: The passively coordinated channels exist only if they are connected to

this gateway can be set to type active or passive

(COMM\_GATEWAY\_TYPE\_ACTIVE or

one or some ComM channels type passive.

more than one PNC gateway. If the PNC gateway functionality of ComM is enabled (ComMPncGatewayEnabled = true) ComM channels mapped to

COMM\_GATEWAY\_TYPE\_PASSIVE). If a ComM channel is mapped to two different PNC gateways, only one gateway coordinates this channel actively, while the other passively. That means, a PNC gateway is always mapped to at least one ComM channel type active and may be mapped to

or at least one PNC bit within ERA originate from the actively coordinated

37 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

*Comment*: A PNC gateway requests the PNC if a local ComM user requests the PNC

system channels of a passive PNC gateway is not equal to 0.

User

PN

4: Configuration with Partial Network Gateway Use Case 2

Channel 2

Channel 1

*Comment to [SWS\\_ComM\\_00959](#page-33-0)*: A PNC gateway calculates the PNCs bit value in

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

[SWS\\_ComM\\_00959.](#page-33-0)

<span id="page-37-0"></span>**7.1.5 ComM User to PNC Relations**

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

the ERA Tx bitvectors to be sent for a passively coordinated channel, in the same manner as the bit value in ERA for an actively coordinated

38 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

**[SWS\_ComM\_00994]** ⌈ No restrictions from the configuration of the BusNm Filter for

*Comment*: The BusNM Filter configuration shall be independant from the ComM PNC

<span id="page-37-2"></span><span id="page-37-1"></span>Figure 3: User to Partial network and channel Mapping Use Cases

7: Configuration without Partial Network and EthIfSwitch - Portgroup control via Channel request

partial networking shall apply to ComM user assignment to PNCs.⌋ ()

[ECUC\\_ComM\\_00876\)](#page-126-0).⌋ ()

configuration.

**[SWS\_ComM\_00912]** ⌈ It shall be possible to map a configurable amount of ComMUsers to one or more PNCs using the parameter ComMUserPerPnc (see

AUTOSAR CP Release 4.3.1

User

Channel

5: Configuration without Partial Network

Rational: This enables waking up a PNC without being a member of the PNC, e.g. if a node just triggers a wake up of a PNC but the node is not kept awake by the PNC

**[SWS\_ComM\_00995]** ⌈ It shall be possible to map a configurable amount of

*Comment*: The existing mapping of ComM users to system channels shall still be possible for backward compatibility. (i.e. the configuration containers will stay

**[SWS\_ComM\_00913]** ⌈ It shall be possible to map a configurable amount of PNC(s)

**[SWS\_ComM\_00996]** ⌈ It shall not be possible to map a ComMUsers to a PNC and in addition to a ComM channel which is already referenced by the PNC (see figure [3](#page-37-2)

Rational: Avoid redundant configuration since the channel is implicitly already

**[SWS\_ComM\_CONSTR\_00001]** ⌈ ComM channel's that are referenced by a PNC are not allowed to be referenced by any ComMUsers, if the PNC references at least one EthIfSwitchPortGroup (see figure [3](#page-37-2) Use Case 6). A configuration tool shall reject such a configuration as invalid (error). This constraint is only valid for a host ecu that control an Ethernet switch. In all other UseCases ComMChannels can be referenced

(EcuInstance.ethSwitchPortGroupDerivation==TRUE), then the SwitchPortGroups are switched by the EthIf\_SwitchPortGroupRequestMode API and not by a channel

Typically, every PNCSignal is sent / received on ComMChannels which are linked to

- A PNCSignal can be received via a ComMChannel which is \_NOT\_ linked to

However, this is not mandatory, but it is also allowed having a configuration where: - PNCSignal can be sent on a ComMChannel which is \_NOT\_ linked to this

ComMUsers to one or more ComM channels using the parameter

to a configurable amount of ComM channels using the parameter

ComMChannelPerPnc (see [ECUC\\_ComM\\_00880\)](#page-125-2).⌋ ()

*Rational:* If using PNC and SwitchPortGroups were derived

**7.1.6 Partial Networking Configuration Hints**

and other nodes keep the PNC awake

ComMUserPerChannel.⌋ ()

untouched)

Use Case 2)⌋ ()

<span id="page-38-0"></span>request.

this PNC.

PNC.

this PNC.

referenced by the PNC.

by a PNC's and ComMUsers. ⌋ ()

39 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

<span id="page-39-0"></span>**7.2 ComM channel state machine**

CAN remains inactive.

transceiver.

**[SWS\_ComM\_00979]** ⌈ If the optional PNC functionality is enabled (see

the current state is already "Full communication".⌋ ()

channel related actions are executed. ⌋ ()

[ECUC\\_ComM\\_00883\)](#page-127-2), all PNC actions shall be performed before the

[ECUC\\_ComM\\_00886\)](#page-123-2), if the "FULL Communication" is requested due to a change in the PNC state machine to COMM\_PNC\_REQUESTED (see [SWS\\_COMM\\_00993\)](#page-33-1) API Nm\_NetworkRequest() shall be called, even if

<span id="page-39-2"></span>**[SWS\_ComM\_00980]** ⌈ If the parameter ComMPncNmRequest equals TRUE (see

Rationale: It is the trigger to enable the NM to transmit the NM message immediately n-times (n=configurable) to ensure a wake up and a synchronization of the PNC

> shown in Figure [4](#page-40-1) with requirements as listed in Table [1](#page-41-0) for every communication channel independently.⌋ (SRS\_ModeMgm\_09080)

*Rationale for [SWS\\_ComM\\_00051:](#page-39-1)* Needed communication capability of channels may be different, thus the controlling must be independent.

*Use Case for [SWS\\_ComM\\_00051:](#page-39-1)* On an ECU with CAN and LIN channel, only the

LIN requires full communication to request e.g. sensor values while the

<span id="page-39-1"></span>**[SWS\_ComM\_00051]** ⌈ ComM shall implement one channel state machine as

40 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

ComM\_RequestComMode(<user>, COMM\_FULL\_COMMUNICATION) [Communication limitation enabled]

ComM\_Nm\_BusSleepMode(ChX)

[ComMBusType = COMM\_BUS\_TYPE\_INTERNAL]

Timer ComMLightTimeout has expired [ComMNmVariant = LIGHT]

COMM\_FULL\_COMMUNICATION

COMM\_FULL\_COM\_NETWORK\_REQUESTED COMM\_FULL\_COM\_READY\_SLEEP

ComM\_RequestComMode(<user>, COMM\_FULL\_COMMUNICATION) [Communication limitation disabled] ComM\_DCM\_ActiveDiagnostic(ChX)

Timer ComMTMinFullComModeDuration has

No user request ComM\_RequestComMode(<user>, COMM\_FULL\_COMMUNICATION) and No ComM\_DCM\_ActiveDiagnostic(ChX) [ComMNmVariant = FULL]

expired No user request ComM\_RequestComMode(<user>, COMM\_FULL\_COMMUNICATION) and No ComM\_DCM\_ActiveDiagnostic(ChX) [ComMNmVariant = LIGHT | NONE]

[ComMNmVariant = PASSIVE]

COMM\_NO\_COMMUNICATION

ComM\_Nm\_BusSleepMode(ChX)

ComM\_Nm\_NetworkMode(ChX)

ComM\_RequestComMode(<user>, COMM\_NO\_COMMUNICATION)

> ComM\_RequestComMode(<user>, COMM\_NO\_COMMUNICATION)

Entering state: [SWS\\_ComM\\_00898,](#page-43-1) [SWS\\_ComM\\_00313,](#page-43-2) [SWS\\_ComM\\_00073,](#page-43-3)

In sub-state COMM\_NO\_COM\_NO\_PENDING\_REQUEST: [SWS\\_ComM\\_00875,](#page-44-1) [SWS\\_ComM\\_00876,](#page-44-2) [SWS\\_ComM\\_00893,](#page-44-3) [SWS\\_ComM\\_00894,](#page-45-0) [SWS\\_ComM\\_00694,](#page-45-1) [SWS\\_ComM\\_01014,](#page-45-2)

In sub-state COMM\_NO\_COM\_REQUEST\_PENDING: [SWS\\_ComM\\_00895](#page-45-4) [,SWS\\_ComM\\_00897](#page-46-1)

[SWS\\_ComM\\_00878](#page-47-1) [SWS\\_ComM\\_00295,](#page-47-2)

Entering state: [SWS\\_ComM\\_00071](#page-46-2) In state: [SWS\\_ComM\\_00877,](#page-46-3)

[SWS\\_ComM\\_00288](#page-44-0)

[SWS\\_ComM\\_01015](#page-45-3)

COMM\_NO\_COM\_REQUEST\_PENDING COMM\_NO\_COM\_NO\_PENDING\_REQUEST

ComM\_EcuM\_PNCWakeUpIndication(PNC)or ComM\_EcuM\_WakeUpIndication(ChX) or ComM\_Nm\_RestartIndication(ChX) or ComM\_Nm\_NetworkStartIndication(ChX)

ComM\_DCM\_ActiveDiagnostic(ChX)

ComM\_RequestComMode(<user>, COMM\_FULL\_COMMUNICATION) [Communication limitation disabled]

COMM\_FULL\_COMMUNICATION canceled

COMM\_SILENT\_COMMUNICATION

ComM\_RequestComMode(<user>, COMM\_NO\_COMMUNICATION)

**State Section / Requirement**

ComM\_DCM\_ActiveDiagnostic(ChX)

Pending request for

ComM\_Nm\_PrepareBusSleepMode(ChX)

Communication limitation requested [No active Diagnostic on ChX]

ComM state machine for Channel X ChX - Channel ID <user> - A user configured to ChX

ComM\_RequestComMode(<user>, COMM\_FULL\_COMMUNICATION)

<span id="page-40-0"></span>Figure 4: ComM channel state machine

COMM\_NO\_COMMUNICATION [7.2.1](#page-43-0)

COMM\_SILENT\_COMMUNICATION [7.2.2](#page-46-0)

ComM\_RequestComMode(<user>, COMM\_FULL\_COMMUNICATION) [Communication limitation disabled]

ComM\_RequestComMode(<user>, COMM\_FULL\_COMMUNICATION)

<span id="page-40-1"></span>PNC - PNC Id

[EcuM entered RUN for the channel] [CommunicationAllowed=TRUE]

41 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

[SWS\\_ComM\\_00296](#page-47-3)

[SWS\\_ComM\\_00826](#page-48-1)

[SWS\\_ComM\\_00890](#page-50-0)

[SWS\\_ComM\\_00883](#page-51-3)

[SWS\\_ComM\\_01015](#page-45-3)

[SWS\\_ComM\\_00665](#page-48-3)

[SWS\\_ComM\\_00826](#page-48-1)

[SWS\\_ComM\\_00637](#page-48-0)

[SWS\\_ComM\\_00296](#page-47-3)

[SWS\\_ComM\\_00295](#page-47-2)

<span id="page-41-0"></span>Table 1: Link to detailed explanation of the channel state machine resp. transition

[7.2.3.1](#page-48-2)

[7.2.3.2](#page-50-1)

Entering state: [SWS\\_ComM\\_00069](#page-47-4) In state: [SWS\\_ComM\\_00637,](#page-48-0)

In sub-state: [SWS\\_ComM\\_00869,](#page-49-0)

sub-state COMM\_FULL\_COM\_READY\_SLEEP Entering sub-state: [SWS\\_ComM\\_00133](#page-50-2) In sub-state: [SWS\\_ComM\\_00610,](#page-50-3)

sub-state COMM\_FULL\_COM\_NETWORK\_REQUESTED:

[SWS\\_ComM\\_00870,](#page-49-1) [SWS\\_ComM\\_00665,](#page-48-3) [SWS\\_ComM\\_00888,](#page-49-2) [SWS\\_ComM\\_00889,](#page-49-3)

[SWS\\_ComM\\_00671,](#page-50-4) [SWS\\_ComM\\_00882,](#page-51-2)

[SWS\\_ComM\\_00893,](#page-44-3) [SWS\\_ComM\\_00894,](#page-45-0) [SWS\\_ComM\\_00694,](#page-45-1) [SWS\\_ComM\\_00875](#page-44-1) [SWS\\_ComM\\_00876,](#page-44-2) [SWS\\_ComM\\_01014,](#page-45-2)

[SWS\\_ComM\\_00882,](#page-51-2) [SWS\\_ComM\\_00883](#page-51-3)

[SWS\\_ComM\\_00610,](#page-50-3) [SWS\\_ComM\\_00671](#page-50-4)

[SWS\\_ComM\\_00877,](#page-46-3) [SWS\\_ComM\\_00878](#page-47-1)

COMM\_FULL\_COMMUNICATION [7.2.3](#page-47-0)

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

42 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

<span id="page-42-0"></span>**[SWS\_ComM\_00879]** ⌈ The ComM channel state machine shall consist of the three

<span id="page-42-1"></span>**[SWS\_ComM\_00880]** ⌈ The COMM\_FULL\_COMMUNICATION state shall have

**[SWS\_ComM\_00881]** ⌈ The COMM\_NO\_COMMUNICATION state shall have two

sub-states COMM\_NO\_COM\_REQUEST\_PENDING and

COMM\_NO\_COM\_NO\_PENDING\_REQUEST⌋ ()

because this ECU stops sending application signals.

*Comment*: The main states present an abstracted status of communication

**[SWS\_ComM\_00485]** ⌈ The default state for each ComM channel state machine

<span id="page-42-2"></span>**[SWS\_ComM\_00896]** ⌈ Each ComM channel state machine shall only evaluate its corresponding communication status flag CommunicationAllowed

> [\(SWS\\_ComM\\_00871\)](#page-84-2) indication has no visible effect if the channel is not in sub-state COMM\_NO\_COM\_REQUEST\_PENDING, i.e. ComM channel state machine will not immediately change to state COMM\_NO\_COMMUNICATION if

ComM\_CommunicationAllowed(<channel>,FALSE)

in another state as e.g. COMM\_FULL\_COMMUNICATION

**[SWS\_ComM\_00472]** ⌈ Main state changes (see [SWS\\_ComM\\_00879\)](#page-42-0) shall be

*Comment*: If more than one user is related to the corresponding channel state

indicated to the users with the corresponding notifications (see section [8.6.1.5](#page-88-0) and [8.6.1.6\)](#page-89-0). Exception: Default state after initialization, see

COMM\_NO\_COMMUNICATION, COMM\_SILENT\_COMMUNICATION and

two sub-states COMM\_FULL\_COM\_NETWORK\_REQUESTED and

COMM\_FULL\_COM\_READY\_SLEEP and COMM\_SILENT\_COMMUNICATION are necessary to synchronize a communication shutdown on the bus. If only one ECU switches the communication off, the others store errors

capabilities per channel, which are in focus of the users' interests. The substates represent intermediate states, which perform activities to support a synchronized transition with external partners and managing protocols (e.g.

main states corresponding to the Communication Modes:

COMM\_FULL\_COMMUNICATION. ⌋ ()

COMM\_FULL\_COM\_READY\_SLEEP. ⌋ ()

*Rationale for [SWS\\_ComM\\_00879](#page-42-0) and [SWS\\_ComM\\_00880:](#page-42-1)*

shall be COMM\_NO\_COMMUNICATION.⌋ ()

COMM\_NO\_COM\_REQUEST\_PENDING.⌋ ()

*Rationale for [SWS\\_ComM\\_00896:](#page-42-2)* A

[SWS\\_ComM\\_00313.](#page-43-2)⌋ ()

according to [SWS\\_ComM\\_00884](#page-26-2) in sub-state

NM)

43 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

machine, the ComM module has to perform a Fan-out to all users.

**NM** (COMM\_NM\_VARIANT=FULL)

requested

released

released

**[SWS\_ComM\_00191]** ⌈ The internal functionality of the ComM channel state

wins" strategy) of the ComM channel state machine.⌋ ()

<span id="page-43-4"></span>Table 2: Granted communication capabilities in the corresponding modes

**Transmission**

COMM\_FULL\_COMMUNICATION On On Bus communication

COMM\_SILENT\_COMMUNICATION Off On Bus communication

COMM\_NO\_COMMUNICATION Off Off Bus communication

*the channel/network the ComM channel state machine is responsible for).*

*Note for section 7.1.1 - 7.1.3: Each ComM channel state machine is responsible to handle one channel/network with a connected Bus State Manager ("corresponding" =* 

*Note for section 7.1.1 - 7.1.3: The ComM module contains one or several ComM channel state machine(s). ComM channel state machine communicates directly with* 

<span id="page-43-1"></span>**[SWS\_ComM\_00898]** ⌈ On entering state COMM\_NO\_COMMUNICATION the ComM

<span id="page-43-2"></span>**[SWS\_ComM\_00313]** ⌈ On entering state COMM\_NO\_COMMUNICATION by default

*Rationale for [SWS\\_ComM\\_00313](#page-43-2)*: The RTE is not yet initialized at this point in time.

<span id="page-43-3"></span>**[SWS\_ComM\_00073]** ⌈ On entering state COMM\_NO\_COMMUNICATION the ComM

channel state machine shall switch off the transmission and reception capability. This shall be performed by the ComM channel state machine requesting the corresponding Communication Mode from the Bus State Manager module (XXSM\_RequestComMode(network:=<channel state machine's network>, mode:= COMM\_NO\_COMMUNICATION,

after initialization, ComM module shall not indicate the mode change to

*its connected Bus State Manager, other interfaces are handled by the ComM* 

**7.2.1 Behavior in state COMM\_NO\_COMMUNICATION**

users via RTE or BswM.⌋ ()

see [SWS\\_ComM\\_00829\)](#page-90-3))*.*

channel state machine shall go to sub-state COMM\_NO\_COM\_NO\_PENDING\_REQUEST.⌋ ()

is shown in Table [2.](#page-43-4)

**Communication Mode Message** 

<span id="page-43-0"></span>*module.*

An overview of the requested communication capabilities in the Corresponding Mode

**Message Reception**

machine(s) shall be invisible for the users. The user neither needs nor shall get any information about the internal mechanisms and rules (e.g. "highest

44 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

⌋() AUTOSAR CP Release 4.3.1

**Wake-up/Restart capability**

 User/diagnostic request Network indication

 User/diagnostic request Passive wake-up

N/A

*Rationale for [SWS\\_ComM\\_00073](#page-43-3):* The COMM\_NO\_COMMUNICATION mode forbids

<span id="page-44-0"></span>**[SWS\_ComM\_00288]** ⌈ On entering state COMM\_NO\_COMMUNICATION and configuration parameter ComMNmVariant=FULL (see

network from the Network Management module,

⌋()

Note: Nm\_NetworkRelease is needed if ComM has requested the Nm

channels.

Nm\_NetworkRelease()*.*

has not yet released it.

State Manager module.

partial networks.

sending and receiving of bus communication PDUs for the corresponding

[ECUC\\_ComM\\_00568\)](#page-123-1) the ComM module shall request release of the

(Nm\_NetworkRequest or Nm\_PassiveStartup) for that channel before and

*[SWS\\_ComM\\_00876](#page-44-2):* FlexRay shutdown cannot be interrupted to avoid

not request bus communication for the configured channel from the Bus

*Rationale for [SWS\\_ComM\\_00073,](#page-43-3) [SWS\\_COMM\\_00288](#page-44-0) , [SWS\\_ComM\\_00875](#page-44-1) and* 

*Comment*: In state COMM\_NO\_COMMUNICATION ComM channel state machine may

*Comment*: The communication mode is local for one channel, thus the ECU may still

**[SWS\_ComM\_00875]** ⌈ In sub-state COMM\_NO\_COM\_NO\_PENDING\_REQUEST and

<span id="page-44-2"></span>**[SWS\_ComM\_00876]** ⌈ In sub-state COMM\_NO\_COM\_NO\_PENDING\_REQUEST ,configuration parameter ComMNmVariant=FULL|LIGHT|NONE

channel state machine shall immediately switch to sub-state

ComM\_DCM\_ActiveDiagnostic([SWS\\_ComM\\_00873\)](#page-83-1), the ComM

user requests COMM\_FULL\_COMMUNICATION and communication limitation is disabled (see Section [7.3.1\)](#page-51-1), the ComM channel state machine shall immediately switch to sub-state COMM\_NO\_COM\_REQUEST\_PENDING.⌋ ()

*Use Case for above Comment*: The ECU is performing control functions locally

without participation in bus communication.

<span id="page-44-1"></span>**7.2.1.1 COMM\_NO\_COM\_NO\_PENDING\_REQUEST sub-state**

[\(ECUC\\_ComM\\_00568\)](#page-123-1) and DCM indicate

COMM\_NO\_COM\_REQUEST\_PENDING.⌋ ()

[SWS\\_ComM\\_00182](#page-52-0)

communicate via other channels.

45 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

COMM\_NO\_COM\_NO\_PENDING\_REQUEST and configuration parameter

<span id="page-44-3"></span>**[SWS\_ComM\_00893]** ⌈ If ComM\_EcuM\_WakeUpIndication is called in sub-state

*Rationale for [SWS\\_ComM\\_00876:](#page-44-2)* A potential communication limitation (see Section

[7.3.1\)](#page-51-1) shall temporarily be inactive during an active diagnostic session, see

ComMSynchronousWakeUp=FALSE [\(ECUC\\_ComM\\_00695\)](#page-113-0), the ComM module shall switch the requested ComM channel state machine (resp.

the NM module indicates a restart, ComM\_Nm\_RestartIndication() [SWS\\_ComM\\_00792,](#page-83-2) the ComM channel state machine shall immediately

COMM\_FULL\_COMMUNICATION mode, the AUTOSAR NM resp. the ComM

ComMTMinFullComModeDuration([ECUC\\_ComM\\_00557\)](#page-113-1) prevent

<span id="page-45-1"></span>**[SWS\_ComM\_00694]** ⌈ If ComM\_EcuM\_WakeUpIndication is called in sub-state

COMM\_FULL\_COMMUNICATION to overcome the init-/start-up time of the

COMM\_NO\_COM\_NO\_PENDING\_REQUEST and configuration parameter ComMSynchronousWakeUp=TRUE [\(ECUC\\_ComM\\_00695\)](#page-113-0), the ComM module shall switch all ComM channel state machines (resp. channels) to sub-state COMM\_NO\_COM\_REQUEST\_PENDING.(SRS\_ModeMgm\_09248)

<span id="page-45-2"></span>**[SWS\_ComM\_01014]** ⌈ If ComM\_EcuM\_PNCWakeUpIndication(<PNC>) is called

COMM\_NO\_COM\_REQUEST\_PENDING⌋ (SRS\_ModeMgm\_09248)

<span id="page-45-3"></span>**[SWS\_ComM\_01015]** ⌈ If ComM\_EcuM\_PNCWakeUpIndication(<PNC>) is called

in sub-state COMM\_NO\_COM\_NO\_PENDING\_REQUEST and configuration parameters ComMSynchronousWakeUp=TRUE (ECUC\_ComM\_00695) and ComMPncSupport=TRUE (see ECUC\_ComM\_00839), the ComM module shall switch all ComM channel state machines (resp. channels) to sub-state

in sub-state COMM\_NO\_COM\_NO\_PENDING\_REQUEST and configuration parameters ComMSynchronousWakeUp=FALSE (ECUC\_ComM\_00695) and ComMPncSupport=TRUE (see ECUC\_ComM\_00839), the ComM module shall switch these ComM channel state machines (resp. channels)

COMM\_NO\_COM\_REQUEST\_PENDING.⌋ (SRS\_ModeMgm\_09087)

<span id="page-45-0"></span>**[SWS\_ComM\_00894]** ⌈ In sub-state COMM\_NO\_COM\_NO\_PENDING\_REQUEST and

*Rationale for [SWS\\_ComM\\_00893](#page-44-3) and [SWS\\_ComM\\_00894:](#page-45-0)* It must be guaranteed

*Comment*: The ComM channel state machine switches immediately to sub-state COMM\_FULL\_COM\_NETWORK\_REQUESTED after entering the COMM\_FULL\_COMMUNICATION state. If no user requests

switch to sub-state COMM\_NO\_COM\_REQUEST\_PENDING.

that communication starts as soon as possible after a bus wake up.

toggling between COMM\_NO\_COMMUNICATION and

system, before possible user requests occur.

which are referenced by the PNC to sub-state

<span id="page-45-4"></span>**7.2.1.2 COMM\_NO\_COM\_REQUEST\_PENDING sub-state**

channels) to sub-state

⌋ (SRS\_ModeMgm\_09087)

module timer for

46 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

COMM\_NO\_COM\_REQUEST\_PENDING.⌋ ( SRS\_ModeMgm\_09248)

**[SWS\_ComM\_00895]** ⌈ In sub-state COMM\_NO\_COM\_REQUEST\_PENDING the ComM channel state machine shall evaluate its corresponding CommunicationAllowed flag, stored and set according to [SWS\\_ComM\\_00884](#page-26-2) and [SWS\\_ComM\\_00885.](#page-27-0) If evaluated to CommunicationAllowed=TRUE, the ComM channel state machine

<span id="page-46-1"></span>**[SWS\_ComM\_00897]** ⌈ In sub-state COMM\_NO\_COM\_REQUEST\_PENDING and no longer any valid pending request for COMM\_FULL\_COMMUNICATION, the ComM

*Rationale for [SWS\\_ComM\\_00897:](#page-46-1)* The possibility to switch back to default sub-state

ComM\_RequestComMode(<user>,COMM\_FULL\_COMMUNICATION)[\(SWS\\_ComM\\_](#page-84-2)

ComM\_RequestComMode(<user>,COMM\_NO\_COMMUNICATION)[\(SWS\\_ComM\\_008](#page-84-2)

*Comment:* EcuM –Fixed shall read and evaluate ComM channel state machine substates, with ComM\_GetState() [\(SWS\\_ComM\\_00872\)](#page-73-1) before a sleep/shutdown.

<span id="page-46-2"></span>**[SWS\_ComM\_00071]** ⌈ On entering state COMM\_SILENT\_COMMUNICATION the

network>, mode:= COMM\_SILENT\_COMMUNICATION)

*Rationale for [SWS\\_ComM\\_00071:](#page-46-2)* The COMM\_SILENT\_COMMUNICATION mode

*Comment:* It may happen that nothing is received (e.g. during bus off) despite

<span id="page-46-3"></span>**[SWS\_ComM\_00877]** ⌈ In state COMM\_SILENT\_COMMUNICATION and user

ComM channel state machine shall switch off the transmission capability (and keep reception capability on). This shall be performed by the ComM channel state machine requesting the corresponding Communication Mode

(XXSM\_RequestComMode(network:=<channel state machine's

permits receiving of bus communication PDUs and forbids sending of bus

ComM\_DCM\_ActiveDiagnostic(<channel>)[\(SWS\\_ComM\\_00873\)](#page-83-1), but now

ComM\_DCM\_InactiveDiagnostic(<channel>)[\(SWS\\_ComM\\_00874\)](#page-83-3).

shall immediately switch to state COMM\_FULL\_COMMUNICATION.⌋ ()

if communication for some reason was never allowed. E.g. transition to

COMM\_NO\_COM\_REQUEST\_PENDING triggered by user request for

<span id="page-46-0"></span>**7.2.2 Behaviour in state COMM\_SILENT\_COMMUNICATION**

from the Bus State Manager module

receiving capability is switched on.

[SWS\\_ComM\\_00829\)](#page-90-3).⌋ ()

communication PDUs.

state).

channel state machine shall switch back to default sub-state

COMM\_NO\_COM\_NO\_PENDING\_REQUEST.⌋ ()

[00871\)](#page-84-2) or DCM indicated

canceled with

[71\)](#page-84-2) or DCM

47 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

requests COMM\_FULL\_COMMUNICATION and communication limitation is

*Use Case***:** Shut down coordination with means of the NM module (prepare bus sleep

disabled (see Section [7.3.1\)](#page-51-1), the ComM channel state machine shall switch

parameter ComMNmVariant=FULL|LIGHT|NONE [\(ECUC\\_ComM\\_00568\)](#page-123-1)

[7.3.1\)](#page-51-1) shall temporarily be inactive during an active diagnostic session, see

ComM\_Nm\_BusSleepMode()([SWS\\_ComM\\_00392\)](#page-82-0), the ComM channel

[SWS\\_ComM\\_00390,](#page-82-1) the ComM channel state machine shall switch to state

ComM\_DCM\_ActiveDiagnostic([SWS\\_ComM\\_00873\)](#page-83-1), the ComM

*Rationale for [SWS\\_ComM\\_00878:](#page-47-1)* A potential communication limitation (see Section

<span id="page-47-2"></span>**[SWS\_ComM\_00295]** ⌈ In state COMM\_SILENT\_COMMUNICATION and the Network

state machine shall switch to state COMM\_NO\_COMMUNICATION.⌋ ()

<span id="page-47-3"></span>**[SWS\_ComM\_00296]** ⌈ In state COMM\_SILENT\_COMMUNICATION and the Network

Manager module indicates See ComM\_Nm\_NetworkMode()

<span id="page-47-5"></span>**[SWS\_ComM\_00899]** ⌈ On entering state COMM\_FULL\_COMMUNICATION the

COMM\_FULL\_COM\_NETWORK\_REQUESTED, if not a specific sub-state is specified in

COMM\_SILENT\_COMMUNICATION, the ComM channel state machine can switch directly to sub-state COMM\_FULL\_COM\_READY\_SLEEP, if specified in the transition,

<span id="page-47-4"></span>**[SWS\_ComM\_00069]** ⌈ On entering state COMM\_FULL\_COMMUNICATION the

COMM\_FULL\_COMMUNICATION) [SWS\\_ComM\\_00829\)](#page-90-3)*.*

ComM channel state machine shall switch on the transmission and

reception capability. This shall be performed by the ComM channel state machine requesting the corresponding Communication Mode from the Bus State Manager module (XXSM\_RequestComMode(network:=<channel

> ⌋()

COMM\_FULL\_COMMUNICATION and sub-state

COMM\_FULL\_COM\_READY\_SLEEP.⌋ ()

ComM channel state machine shall go to sub-state

*Rationale for [SWS\\_ComM\\_00899:](#page-47-5)* When switching from

state machine's network>, mode:=

the transition.⌋ ()

see [SWS\\_ComM\\_00296.](#page-47-3)

<span id="page-47-0"></span>**7.2.3 Behaviour in state COMM\_FULL\_COMMUNICATION**

<span id="page-47-1"></span>**[SWS\_ComM\_00878]** ⌈ In state COMM\_SILENT\_COMMUNICATION ,configuration

to state COMM\_FULL\_COMMUNICATION.⌋ ()

channel state machine shall switch to state

COMM\_FULL\_COMMUNICATION.⌋ ()

and DCM indicate

[SWS\\_ComM\\_00182](#page-52-0)

Manager module indicates

48 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

*Rationale for [SWS\\_ComM\\_00069:](#page-47-4)* The COMM\_FULL\_COMMUNICATION mode permits

<span id="page-48-0"></span>**[SWS\_ComM\_00637]** ⌈ In state COMM\_FULL\_COMMUNICATION and the Network

*Rationale for [SWS\\_ComM\\_00637:](#page-48-0)* A user may request to keep the bus awake "too

late" (NM is not able to send a vote to keep the bus awake because the

parameter ComMNmVariant=FULL|PASSIVE [\(ECUC\\_ComM\\_00568\)](#page-123-1) and

ComM\_Nm\_PrepareBusSleepMode() [\(SWS\\_ComM\\_00391\)](#page-82-2), the ComM state machine shall switch to state COMM\_SILENT\_COMMUNICATION.⌋ ()

received before an active request is released via Nm\_NetworkRelease(),

Rationale for [SWS\\_ComM\\_00826:](#page-48-1) ComM\_Nm\_PrepareBusSleepMode() cannot be

and a PASSIVE channel cannot be woken up by an active wake-up,

therefore it is safe to assume that the transition is always valid.

ComMTMinFullComModeDuration ([ECUC\\_ComM\\_00557\)](#page-113-1) shall be started.⌋ ()

wake-up by ComM\_EcuM\_WakeUpIndication(<channel>)

COMM\_FULL\_COM\_NETWORK\_REQUESTED and Nm module has indicated a restart, ComM\_Nm\_RestartIndication(<channel>) [\(SWS\\_ComM\\_00792\)](#page-83-2), the ComM

module shall request Nm\_PassiveStartup(<channel>) from the Network

COMM\_NO\_COM\_REQUEST\_PENDING and EcuM module has indicated a

ComM\_EcuM\_PNCWakeUpIndication(<PNC>) (SWS\_ComM\_91001), the ComM module shall request Nm\_PassiveStartup(<channel>) from

Manager module indicates ComM\_Nm\_BusSleepMode()

<span id="page-48-1"></span>**[SWS\_ComM\_00826]**⌈ In COMM\_FULL\_COMMUNICATION and configuration

COMM\_NO\_COMMUNICATION.⌋ ()

cluster already agreed to shutdown).

the Network Manager module indicates

<span id="page-48-2"></span>**7.2.3.1 COMM\_FULL\_COM\_NETWORK\_REQUESTED sub-state**

COMM\_FULL\_COM\_NETWORK\_REQUESTED and configuration parameter ComMNmVariant=LIGHT|NONE [\(ECUC\\_ComM\\_00568\)](#page-123-1), the timer for

COMM\_FULL\_COM\_NETWORK\_REQUESTED from

**[SWS\_ComM\_00886]** ⌈ On entering sub-state

<span id="page-48-3"></span>**[SWS\_ComM\_00665]** ⌈ On entering sub-state

[\(SWS\\_ComM\\_00275\)](#page-84-3) or by

the Network Management.⌋ ()

**[SWS\_ComM\_00902]** ⌈ On entering sub-state

Management⌋ ()

channels.

sending and receiving of bus communication PDUs for the corresponding

[SWS\\_ComM\\_00392,](#page-82-0) the ComM channel state machine shall switch to state

49 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

<span id="page-49-4"></span>**[SWS\_ComM\_00903]** ⌈ On entering sub-state

<span id="page-49-0"></span>**[SWS\_ComM\_00869]** ⌈ On entering sub-state

and if a user has requested

<span id="page-49-1"></span>**[SWS\_ComM\_00870]** ⌈ On entering sub-state

[\(ECUC\\_ComM\\_00568\)](#page-123-1) and timer for

COMM\_FULL\_COM\_READY\_SLEEP.⌋ ()

*Rationale for [SWS\\_ComM\\_00889:](#page-49-3)* As long as timer for

and no user request

the DCM does not indicate

kept, to prevent toggling.

and no user request

Network Management⌋ ()

section [7.6.1\)](#page-57-1)

COMM\_FULL\_COM\_NETWORK\_REQUESTED and Nm module has indicated a Network start, ComM\_Nm\_NetworkStartIndication(<channel>) [\(SWS\\_ComM\\_00383\)](#page-81-1),

ComM\_Nm\_NetworkStartIndication() as "race condition" error (see

COMM\_FULL\_COM\_NETWORK\_REQUESTED from another state or substate, if configuration parameter ComMNmVariant=FULL [\(ECUC\\_ComM\\_00568\)](#page-123-1)

ComM\_RequestComMode(<user>,COMM\_FULL\_COMMUNICATION)

Nm\_NetworkRequest(<channel>) from the Network Management for

([SWS\\_ComM\\_00110\)](#page-74-3) the ComM module shall request

the corresponding NM channel.⌋ (SRS\_ModeMgm\_00049)

indicated ComM\_DCM\_ActiveDiagnostic(<channel>) [\(SWS\\_ComM\\_00873\)](#page-83-1), the ComM module shall request

the corresponding NM channel.⌋ (SRS\_ModeMgm\_00049)

configuration parameter ComMNmVariant=LIGHT|NONE

ComM channel state machine shall switch to sub-state

<span id="page-49-3"></span>**[SWS\_ComM\_00889]** ⌈ In sub-state COMM\_FULL\_COM\_NETWORK\_REQUESTED and

Note: Additionally Nm\_NetworkRequest may be invoked due to [SWS\\_ComM\\_00980.](#page-39-2)

COMM\_FULL\_COM\_NETWORK\_REQUESTED, if configuration parameter ComMNmVariant=FULL [\(ECUC\\_ComM\\_00568\)](#page-123-1) and the DCM has

Nm\_NetworkRequest(<channel>) from the Network Management for

ComMTMinFullComModeDuration([ECUC\\_ComM\\_00557\)](#page-113-1) has expired

ComM\_RequestComMode(<user>,COMM\_FULL\_COMMUNICATION) and

ComM\_DCM\_ActiveDiagnostic(<channel>)[\(SWS\\_ComM\\_00873\)](#page-83-1), the

ComMTMinFullComModeDuration has not expired the sub-state shall be

configuration parameter ComMNmVariant=FULL [\(ECUC\\_ComM\\_00568\)](#page-123-1)

the ComM module shall request Nm\_PassiveStartup(<channel>) from the

*Comment for [SWS\\_ComM\\_00903:](#page-49-4)* This is not a "normal" transition to COMM\_FULL\_COMMUNICATION, ComM handle

50 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

<span id="page-49-2"></span>**[SWS\_ComM\_00888]** ⌈ In sub-state COMM\_FULL\_COM\_NETWORK\_REQUESTED and

ComM\_RequestComMode(<user>,COMM\_FULL\_COMMUNICATION) and

ComM\_DCM\_ActiveDiagnostic(<channel>)[\(SWS\\_ComM\\_00873\)](#page-83-1), the

avoids redundant functionality because AUTOSAR NM also ensures this

parameter ComMNmVariant=PASSIVE (ECUC\_ComM\_00568), the ComM

ComM\_DCM\_ActiveDiagnostic(<channel>)[\(SWS\\_ComM\\_00873\)](#page-83-1) and communication limitation is requested (see section [7.3.1\)](#page-51-1), ComM channel

ComM channel state machine shall switch to sub-state

channel state machine shall switch to sub-state

state machine shall immediately switch to sub-state

and configuration parameter ComMNmVariant=FULL [\(ECUC\\_ComM\\_00568\)](#page-123-1), the ComM module shall request

and configuration parameter ComMNmVariant=LIGHT

<span id="page-50-3"></span>**[SWS\_ComM\_00610]** ⌈ In sub-state COMM\_FULL\_COM\_READY\_SLEEP and

<span id="page-50-4"></span>**[SWS\_ComM\_00671]** ⌈ In sub-state COMM\_FULL\_COM\_READY\_SLEEP and

[\(ECUC\\_ComM\\_00606\)](#page-123-3) shall be started.⌋ ()

COMM\_FULL\_COM\_READY\_SLEEP and cancel the timer for

**[SWS\_ComM\_00133]** ⌈ On entering sub-state COMM\_FULL\_COM\_READY\_SLEEP

Nm\_NetworkRelease() from the Network Management for the

**[SWS\_ComM\_00891]** ⌈ On entering sub-state COMM\_FULL\_COM\_READY\_SLEEP

[\(ECUC\\_ComM\\_00568\)](#page-123-1), the timer for ComMNmLightTimeout

expired, the ComM channel state machine shall switch to state

configuration parameter ComMNmVariant=LIGHT [\(ECUC\\_ComM\\_00568\)](#page-123-1) and the timer for ComMNmLightTimeout [\(ECUC\\_ComM\\_00606\)](#page-123-3) has

COMM\_FULL\_COM\_READY\_SLEEP.⌋ ()

ComMTMinFullComModeDuration.⌋ ()

<span id="page-50-2"></span><span id="page-50-1"></span>**7.2.3.2 COMM\_FULL\_COM\_READY\_SLEEP sub-state**

corresponding NM channels.⌋ ()

COMM\_NO\_COMMUNICATION.⌋ ()

*Rationale for [SWS\\_ComM\\_00888:](#page-49-2)* No timer needed if AUTOSAR NM is used. This

COMM\_FULL\_COM\_NETWORK\_REQUESTED and configuration

<span id="page-50-0"></span>**[SWS\_ComM\_00890]** ⌈ In sub-state COMM\_FULL\_COM\_NETWORK\_REQUESTED and

the DCM does not indicate

functionality

**[SWS\_ComM\_00915]**⌈ In sub-state

the DCM does not indicate

COMM\_FULL\_COM\_READY\_SLEEP.⌋ ()

51 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

[\(ECUC\\_ComM\\_00567\)](#page-118-0), the ComM channel state machine shall immediately switch to state COMM\_NO\_COMMUNICATION.⌋ ()

configuration parameter ComMBusType=COMM\_BUS\_TYPE\_INTERNAL

<span id="page-51-2"></span>**[SWS\_ComM\_00882]** ⌈ In sub-state COMM\_FULL\_COM\_READY\_SLEEP and a user

,configuration parameter ComMNmVariant=FULL|LIGHT|NONE

ComM\_DCM\_ActiveDiagnostic([SWS\\_ComM\\_00873\)](#page-83-1), the ComM

*Rationale for [SWS\\_ComM\\_00883:](#page-51-3)* A potential communication limitation (see Section

**[SWS\_ComM\_00892]** ⌈ In sub-state COMM\_FULL\_COM\_READY\_SLEEP and

[SWS\\_ComM\\_00882](#page-51-2) or [SWS\\_ComM\\_00883,](#page-51-3) the timer for

individually configurable during runtime per feature (e.g. enable wake up

*Rationale for [SWS\\_ComM\\_00470](#page-51-4)*: During runtime a change in the inhibition /

*Comment*: Configurable with parameter ComMEcuGroupClassification (see

*Note:* 1.) The purpose of mode inhibition is to limit the communication capabilities.

For details see Section [7.3.1.1](#page-53-0) and Section [7.3.1.2.](#page-54-0)

have relationship to APIs described below.

inhibition but disable limitation to no communication).⌋ ()

Use Case: Change the wakeup inhibition via diagnostics.

[ECUC\\_ComM\\_00563\)](#page-111-1).

<span id="page-51-1"></span>**7.3.1 Communication inhibition**

strategy is required in order to cope with changing conditions.

[7.3.1\)](#page-51-1) shall temporarily be inactive during an active diagnostic session, see

configuration parameter ComMNmVariant=LIGHT [\(ECUC\\_ComM\\_00568\)](#page-123-1) and a switch to sub-state COMM\_FULL\_COM\_NETWORK\_REQUESTED, due to request for COMM\_FULL\_COMMUNICATION according to requirements in

ComMNmLightTimeout [\(ECUC\\_ComM\\_00606\)](#page-123-3) shall be canceled.⌋ ()

<span id="page-51-4"></span>**[SWS\_ComM\_00470]** ⌈ The extended functionality described in this chapter shall be

immediately switch to sub-state

[SWS\\_ComM\\_00182](#page-52-0)

<span id="page-51-0"></span>**7.3 Extended functionality**

limitation

COMM\_FULL\_COM\_NETWORK\_REQUESTED.⌋ ()

channel state machine shall switch to sub-state COMM\_FULL\_COM\_NETWORK\_REQUESTED.⌋ ()

[\(ECUC\\_ComM\\_00568\)](#page-123-1) and DCM indicate

<span id="page-51-3"></span>**[SWS\_ComM\_00883]** ⌈ In sub-state COMM\_FULL\_COM\_READY\_SLEEP

request COMM\_FULL\_COMMUNICATION and communication limitation is disabled (see Section [7.3.1\)](#page-51-1), the ComM channel state machine shall

52 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

2.) The following parameters are relevant to communication inhibition and

ComMNoCom: "request bit" of mode inhibition (limit to NoCom), can be

[ECUC\\_ComM\\_00563,](#page-111-1) [SWS\\_ComM\\_00163,](#page-78-2) [SWS\\_ComM\\_00124\)](#page-78-3). ComMNoWakeup: "request bit" of mode inhibition (wakeup inhibition),

 ComMEcuGroupClassification: "mask bits" of mode inhibition behavior, can be controlled by ComM\_SetECUGroupClassification(), regardless

controlled by ComM\_LimitChannelToNoComMode() and

can be controlled by ComM\_PreventWakeUp(), only if ComMEcuGroupClassification enable this functionality (see

**[SWS\_ComM\_00301]** ⌈ The ComM module shall offer interfaces to request and

*Comment*: The ComM module doesn't care about who requests the mode inhibition

**[SWS\_ComM\_00488]** ⌈ It shall be possible to enable and disable the mode

functionality shall not be used by the ComM module itself.⌋ ()

*Comment*: SWS\_ComM\_00839 describes the desired behaviour during an active

<span id="page-52-1"></span>**[SWS\_ComM\_00840]** ⌈ The ComM module shall store the updated status of the user requests if a user releases a request during an active mode

*Rationale for [SWS\\_ComM\\_00840:](#page-52-1)* User requests shall be granted if the inhibition

*Comment*: Amount of active user requests from different users. [SWS\\_ComM\\_00840](#page-52-1) describes the desired behaviour during an active mode limitation.

<span id="page-52-0"></span>**[SWS\_ComM\_00182]** ⌈ The communication inhibition shall get temporarily inactive

*Rationale for [SWS\\_ComM\\_00182:](#page-52-0)* ECUs must not fall asleep during an active

*Comment*: The DCM indicates the start of an active diagnostic session with

during an active diagnostic session.⌋ ()

the end of a diagnostic session with

<span id="page-52-2"></span>**[SWS\_ComM\_00839]** ⌈ The ComM module shall store the status of the user

but it is not a "normal" SW-C. It is a privileged SW-C or an OEM specific

inhibition for each channel (channel state machine) independently. This

ComMEcuGroupClassification enable this functionality (see

ComM\_LimitECUToNoComMode(), only if

[ECUC\\_ComM\\_00563,](#page-111-1) SWS\_ComM\_00156).

of ComMNoCom and ComMNoWakeup values

release the corresponding mode inhibitions.⌋ ()

BSW.

requests. ⌋ ()

mode limitation.

inhibition.⌋ ()

gets disabled.

diagnostic session.

53 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

ComM\_DCM\_ActiveDiagnostic(<channel>)[\(SWS\\_ComM\\_00873\)](#page-83-1) and

ComM\_DCM\_InactiveDiagnostic(<channel>)[\(SWS\\_ComM\\_00874\)](#page-83-3).

<span id="page-53-0"></span>**7.3.1.1 Bus wake up inhibition**

communication.

54 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

<span id="page-53-3"></span>**[SWS\_ComM\_00066]** ⌈ The ComM module shall never inhibit the "passive wake-up"

*Information:* Bus wake up inhibition in context of the ComM module means that the ComM module should take precautions against awaking other ECUs by starting the

*Rationale:* Awaking other ECUs by communication should be avoided because it is assumed that the ECU wakes up the bus because of an error (e.g. broken sensor).

*Use Case:* An error was detected on signal path of an active wake up line and this non reliable wake-up-source should not be able to awake the whole system anymore. An SW-C that controls error-reactions could set the wake up inhibition-status of related communication channels that usually get communication-requests from SW-Cs as the consequence of this event. This corrupts the forwarding of communication system-wide, based on unreliable wake up events. Or in case of application-specific system control, there is an SW-C that should switch off forwarding system wide

**[SWS\_ComM\_00302]** ⌈ Bus wake up Inhibition shall be performed by ignoring user

*Comment*: Ignoring user requests means accepting the requests but not executing them due to mode inhibition. The "highest win" strategy would apply

<span id="page-53-1"></span>**[SWS\_ComM\_00218]** ⌈ A communication request (COMM\_FULL\_COMMUNICATION) by a user shall be inhibited if the ComM Inhibition status is equal to ComMNoWakeup=TRUE [\(ECUC\\_ComM\\_00569\)](#page-120-1) for the corresponding

channel and the current state of the channel is COMM\_NO\_COMMUNICATION

inhibition-status is set but the communication channel is already active.

immediately as soon as mode inhibition is switched off (see

*Rationale for [SWS\\_ComM\\_00218:](#page-53-1)* The inhibition should not get active, if the

communication state is COMM\_FULL\_COMMUNICATION .⌋ ()

<span id="page-53-2"></span>**[SWS\_ComM\_00219]** ⌈ The inhibition shall not get active if the current

*Rationale for [SWS\\_ComM\\_00219:](#page-53-2)* The bus is already awake if the current communication state is COMM\_FULL\_COMMUNICATION.

wakeup's by communication under conditions like e.g. transport mode.

[SWS\\_ComM\\_00839](#page-52-2) and [SWS\\_ComM\\_00840\)](#page-52-1).

or COMM\_SILENT\_COMMUNICATION ⌋ ()

capability.⌋ ()

requests.⌋ (SRS\_ModeMgm\_09089)

*Rationale for [SWS\\_ComM\\_00066:](#page-53-3)* It must be always possible to react on bus wake

*Comment*: Reception is switched off in COMM\_NO\_COMMUNICATION mode but the

<span id="page-54-1"></span>**[SWS\_ComM\_00157]** ⌈ ComMNoWakeup status must be stored non volatile.⌋ ()

*Rationale for [SWS\\_ComM\\_00157:](#page-54-1)* Information must be available during start-up,

**[SWS\_ComM\_00625]** ⌈ The status of the user requests shall also be updated if a

**[SWS\_ComM\_00303]** ⌈ The ComM module shall perform the limit to COMM\_NO\_COMMUNICATION mode by switching to

**[SWS\_ComM\_00355]**⌈ ComM shall force an ECU reset by invoking

configured (ComMResetAfterForcingNoComm=TRUE).⌋ ()

*Rationale:* It is assumed that a faulty user will not release his "Full Communication" request without a re-initialization. Keeping the "Full Communication"

*Use Case:* It is assumed that a faulty ECU keeps the bus awake. As a consequence

a "network master" decides to force all ECUs to go to sleep.

<span id="page-54-3"></span>**[SWS\_ComM\_00841]** ⌈ The ComM module shall only perform the limit to COMM\_NO\_COMMUNICATION mode if the current state is

COMM\_FULL\_COM\_NETWORK\_REQUESTED.⌋ ()

before the communication is active ("Full Communication" mode entered). Changing or query is only possible after start-up with active communication (usually the "master", who decides if the inhibition is active or not, is not on

COMM\_FULL\_COM\_READY\_SLEEP state to initiate a shutdown despite user

COMM\_FULL\_COMMUNICATION mode requests.⌋ (SRS\_ModeMgm\_09071)

needed to shut down software components, which keeps the bus awake.

BswM\_ComM\_InitiateReset() after entering "No Communication" mode if

request active leads to a toggling between network shutdown and network

requests for COMM\_FULL\_COMMUNICATION mode and ignoring new

*Rationale for* [SWS\\_ComM\\_00303:](#page-54-2) Forcing into COMM\_NO\_COMMUNICATION mode is

ups indicated by the EcuM module.

wake up capability is switched on.

the same ECU).

startup.

current state.

user releases a request.⌋ ()

<span id="page-54-2"></span><span id="page-54-0"></span>**7.3.1.2 Limit to COMM\_NO\_COMMUNICATION mode**

55 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

COMM\_NO\_COMMUNICATION shall always be performed independent of the

*Note:* [SWS\\_COMM\\_00841](#page-54-3) refers only to the state machine transitions. This means, other actions like update of the inhibition status due to a limit to

<span id="page-55-1"></span>**[SWS\_ComM\_00842]** ⌈ The ComM module shall ignore requests for limit to

Note: [SWS\\_COMM\\_00841a](#page-54-3)nd [SWS\\_COMM\\_00842](#page-55-1) describe the behaviour if a local

**[SWS\_ComM\_00215]** ⌈ All active user requests for communication channel X shall

<span id="page-55-2"></span>**[SWS\_ComM\_00582]** ⌈ The ComM module shall clear the user requests after all the

*Rationale for [SWS\\_ComM\\_00582](#page-55-2)*: Stored (faulty) user requests, which are assumed

*Description*: The ComM module shall reload the default value of the ComM inhibition

*Comment*: The current ComMNoCom status for each channel shall not be stored persistently. SWS\_ComM\_00582 describes the desired behaviour after an executed

**[SWS\_ComM\_00402]** ⌈ The ComM module shall use the corresponding interfaces of the Bus State Manager modules to control the communication

<span id="page-55-3"></span>**[SWS\_ComM\_00664]** ⌈ The ComM module shall omit calls to control the communication capabilities if configuration parameter

[\(ECUC\\_ComM\\_00567\)](#page-118-0).⌋ (SRS\_ModeMgm\_09168)

ComMBusType=COMM\_BUS\_TYPE\_INTERNAL

be ignored if the ComM Inhibition ComMNoCom=TRUE (see

the COMM\_NO\_COMMUNICATION state for channel X.⌋ ()

channels that belong to the corresponding user enter

status from ComMNoCom (see [ECUC\\_ComM\\_00571\)](#page-119-0) during initialization.

COMM\_NO\_COMMUNICATION mode.⌋ ()

to keep the bus awake, must be cleared.

**7.4 Bus communication management**

capabilities.⌋ ()

interface.

ComM user requests FULL\_COM (active request) for a dedicated ComM channel. This means, limit to COMM\_NO\_COMMUNICATION shall only be performed if a channel was request actively. The limit to no communication shall not be performed, if a ComM channel is remotely kept awake due to a

[ECUC\\_ComM\\_00571\)](#page-119-0) for the corresponding channel to guarantee entering

COMM\_NO\_COMMUNICATION in other states than COMM\_FULL\_COM\_NETWORK\_REQUESTED.⌋ ()

passive wakeup.

<span id="page-55-0"></span>mode limitation.

56 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

*Rationale for [SWS\\_ComM\\_00664](#page-55-3)*: Internal communication has no corresponding bus

Shutdown by switching off the power of the

Shutdown synchronization by ComM with

Shutdown synchronization by ComM with

means of a timeout (configured with

ComMNmLightTimeout, [ECUC\\_ComM\\_00606](#page-123-3))

means of AUTOSAR NM.

means of AUTOSAR NM.

<span id="page-56-0"></span>**7.5 Network management dependencies**

PASSIVE ECU is not allowed to keep the bus awake

FULL ECU is allowed to keep the bus

node shutting down later.

[ECUC\\_ComM\\_00568\)](#page-123-1).⌋ ()

awake.

available.

available.

Module

[3.](#page-56-1)⌋ ()

**[SWS\_ComM\_00599]** ⌈ The ComM module shall support the shutdown

synchronization variants (configured with ComMNmVariant, see

*Comment*: Only variant FULL and PASSIVE guarantees a synchronized shutdown

**NM variant Keep bus awake capability Shutdown synchronization** NONE No shutdown synchronization by ComM.

LIGHT Shutdown synchronization by ComM with

<span id="page-56-1"></span>Table 3: Network management variants supported by the Communication Manager

*Comment*: A synchronized shutdown is not possible with the LIGHT variant thus the

<span id="page-56-2"></span>**[SWS\_ComM\_00602]** ⌈ The ComM module shall omit calls of NM services if configuration parameter ComMNmVariant=LIGHT|NONE (see

*Rationale for [SWS\\_ComM\\_00602](#page-56-2)*: NM services are not available if no NM is

Nm\_NetworkRequest() from NM if configuration parameter ComMNmVariant=PASSIVE (see [ECUC\\_ComM\\_00568\)](#page-123-1).⌋ ()

Rationale for *[SWS\\_ComM\\_00667](#page-56-3)*: Service Nm\_NetworkRequest() is not

<span id="page-56-3"></span>**[SWS\_ComM\_00667]** ⌈ The ComM module shall omit to call

ECU may continuously restart ("toggle") because of a message from a

[ECUC\\_ComM\\_00568\)](#page-123-1) LIGHT, PASSIVE and FULL described in Table

between all nodes of a network. Note that since the NmIf cannot start the synchronized shutdown of coordinated networks before all networks are ready to go to sleep, requests from ComM to NmIf to release network communication on such a coordinated bus will be considered, but not always acted on directly. The NmIf will still answer with E\_OK, but network will not be released until all coordinated networks are ready to go to sleep.

ECU.

57 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

<span id="page-57-0"></span>**7.6 Bus error management**

<span id="page-57-1"></span>**7.6.1 Network Start Indication**

"race conditions".

<span id="page-57-2"></span>**7.7 Test support requirements**

volatile memory.⌋ ()

65535.⌋ ()

<span id="page-57-4"></span>**[SWS\_ComM\_00583]** ⌈ The ComM module shall switch channel X to COMM\_FULL\_COMMUNICATION if NM indicates

CommunicationAllowed flag is set to TRUE.⌋ ()

<span id="page-57-3"></span>**7.7.1 Inhibited Full Communication Request Counter**

maximum counter value is reached.⌋ ()

requests value by a ComM module API call.⌋ ()

current status of the counter by a diagnostic service.

ComM\_Nm\_NetworkStartIndication(<channel X>) and

*Use Case for [SWS\\_ComM\\_00583](#page-57-4)*: A node sends an NM message in "Prepare Bus

<span id="page-57-5"></span>**[SWS\_ComM\_00138]** ⌈ The ComM module shall provide one Inhibit counter for all

*Rationale for [SWS\\_ComM\\_00138](#page-57-5)*: The counter is used for detecting latent software problems related to unmotivated communication bus wake ups.

<span id="page-57-7"></span>**[SWS\_ComM\_00140]** ⌈ The Inhibit counter [\(SWS\\_ComM\\_00138\)](#page-57-5) for all rejected

**[SWS\_ComM\_00141]** ⌈ The range of the Inhibit counter [\(SWS\\_ComM\\_00138\)](#page-57-5) for

**[SWS\_ComM\_00142]** ⌈ The Inhibit counter [\(SWS\\_ComM\\_00138\)](#page-57-5) for all rejected

<span id="page-57-6"></span>**[SWS\_ComM\_00143]** ⌈ It shall be possible to read out and reset the Inhibit counter

*Use Case for [SWS\\_ComM\\_00143](#page-57-6)*: It shall be possible to read out and reset the

COMM\_FULL\_COMMUNICATION mode requests shall be stored in non-

all rejected COMM\_FULL\_COMMUNICATION mode requests shall be 0 to

COMM\_FULL\_COMMUNICATION mode requests shall stop to increment if the

[\(SWS\\_ComM\\_00138\)](#page-57-5) for all rejected COMM\_FULL\_COMMUNICATION mode

communication modes.⌋ (SRS\_ModeMgm\_09155)

requests, which cannot be fulfilled because the system has inhibited

rejected COMM\_FULL\_COMMUNICATION mode requests. It shall count user

Sleep" state but other nodes are already in "Bus Sleep" state because of

58 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

<span id="page-58-0"></span>**7.8 Error classification**

<span id="page-58-1"></span>**7.8.1 Development errors**

report errors.

wrong parameters

null pointer

API service used without module initialization

API service used with

API Service used with a

(see [SWS\\_COMM\\_00242\)](#page-74-4); shall:

<span id="page-58-2"></span>E\_NOT\_OK. ⌋( SRS\_BSW\_00406)

**7.8.2 Runtime Errors**

**7.8.3 Transient Faults**

*Rationale:*

<span id="page-58-3"></span>There are no runtime errors.

<span id="page-58-4"></span>There are no transient faults.

**7.9 Non functional requirements**

as source or object code into the AUTOSAR stack.

- not execute their normal operation,

59 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

Allow IP protection and guaranteed test coverage: object code

**[SWS\_ComM\_00459]** ⌈ It shall be possible to integrate the ComM module delivered

**[SWS\_ComM\_00234]** ⌈ The ComM module shall use the error codes of table [4](#page-58-5) to

*Type or error Relevance Related error code Value* 

Initialization failed Development COMM\_E\_INIT\_FAILED 0x4

**[SWS\_ComM\_00612]** ⌈ If ComM is not initialized, all ComM module and all API

ComM\_GetVersionInfo() (see [SWS\\_COMM\\_00370\)](#page-80-3) and ComM\_GetStatus()

- and return E\_NOT\_OK, if it has a standard return type.⌋ (SRS\_BSW\_00406)

ComMDevErrorDetect (see [ECUC\\_ComM\\_00555\)](#page-110-1): the function shall check that the service ComM\_Init was previously called. If the check fails, the function shall raise the development error COMM\_E\_UNINIT otherwise (if DET is disabled) return

<span id="page-58-5"></span>Table 4: Error classification⌋ (SRS\_BSW\_00323, SRS\_BSW\_00327,

**[SWS\_ComM\_00858]** ⌈ If development error detection is enabled by

SRS\_BSW\_00337, SRS\_BSW\_00385, SRS\_BSW\_00386)

service other than ComM\_Init() (see [SWS\\_ComM\\_00146\)](#page-72-2),

Development COMM\_E\_UNINIT 0x1

Development COMM\_E\_WRONG\_PARAMETERS 0x2

Development COMM\_E\_PARAM\_POINTER 0x3

AUTOSAR CP Release 4.3.1

*[hex]*

Allow high efficiency and configurability at system generation time (by

This section defines the AUTOSAR Interfaces of the Communication Manager

The overall architecture of the Communication Manager Module service is depicted

provide

provide

provide

... ...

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

integrator): source code.⌋ (SRS\_BSW\_00342)

<span id="page-59-0"></span>**7.10Communication Manager Module Services**

require

require

require

require

...

ComM\_RequestMode

ComM\_CurrentMode

ComM\_ChannelWakeup

ComM\_ECUModeLimitation

ComM\_ChannelLimitation

<span id="page-59-1"></span>Module Service (ComM).

SW-C

**. . .**

SW-C

Vehicle Mode Manager

**7.10.1 Architecture**

in Figure [5:](#page-60-3)

60 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

provide require ComM\_ECUModeLimitation

provide

AUTOSAR CP Release 4.3.1

Com Manager

modeLimitation

**Com. Manager**

UM000

**. . .**

...

...

<span id="page-60-3"></span><span id="page-60-1"></span><span id="page-60-0"></span>**Figure 5: ARPackage of the Communication Manager Module**

**7.10.2.1 SW-Cs does not care about the ComM module at all**

A SW-C that does not care about the Communication Manager Module will not require any of the interfaces defined in the ARPackage of the Communication

**7.10.2.2 SW-Cs only cares about the state of its communication system** In this use case, a SW-C wants to know what communication capabilities it has (expressed by a communication mode 'none', 'silent' or 'full' - see ComM\_ModeType). The SW-C finds out about that by defining a port requiring the Interface ComM\_GetCurrentComMode. Depending on the available communication capabilities, the SW-C can specify that certain runnables of the SW-C should be executed or not. The Communication Manager Module must be configured correctly (with e.g. the physical channels that this SW-C uses for its logical communication) such that it has a port that provides this information about the current communication

provide

ComM\_CurrentMode

**7.10.2 Use Cases**

Manager Module.

mode to the SW-C.

SW-C

require

ComM\_CurrentMode

61 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

<span id="page-60-2"></span>**Figure 6: SW-C requests state changes to the Communication Manager Module**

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

'ComM\_RequestComMode' (see [SWS\\_ComM\\_00110\)](#page-74-3).⌋ ()

// SW-C wants to send and receive data

require

require

ComM\_RequestMode

ComM\_CurrentMode

62 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

e = Rte\_Call\_comRequest\_RequestComMode(COMM\_FULL\_COMMUNICATION);

For a SW-C using the "direct API" of the RTE, the SW-C could for example do the

<span id="page-61-0"></span>**Figure 7: SW-C requires state changes within the Communication Manager Module and reads** 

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

63 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

CW000

CW001

...

CL000

CL001

64 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

This section specifies the Port Interfaces that are needed to operate the

provide

provide

provide require ComM\_ECUModeLimitation

ComM\_ChannelWakeup

ComM\_ChannelLimitation

A SW-C that wants to explicitly direct the local Communication Manager Module of the ECU towards a certain state requires the client-server interface ComM\_UserRequest. Through this interface the SW-C can set the desired state of all communication channels that are relevant for that component, to "No Communication" or "Full Communication". In order to keep the SW-Cs code independent from the values of the handles that are used to identify the user towards the Communication Manager Module, these handles are not passed from the SW-C to the Communication Manager Module. Rather they are modeled as "port defined argument values" of the Provide Ports on the Communication Manager Module's side. As a consequence, these handles do not show up as arguments in the operations of the client-server interface ComM\_UserRequest. As a further

<span id="page-63-1"></span><span id="page-63-0"></span>**Figure 8: Interaction between BswM and the ComM module**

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

AUTOSAR CP Release 4.3.1

**Com Manager**

modeLimitation

consequence of this approach, the Communication Manager Module has a separate

**7.10.3.3 Ports and Port Interfaces for the current mode of the** 

**[SWS\_ComM\_00847]** ⌈ The Communication Manager Module shall have an

**[SWS\_ComM\_00733]** ⌈ The Communication Manager Module shall have a separate port providing the ModeSwitchInterface interface 'ComM\_CurrentMode' for each

A SW-C that wants to get informed about its current Communication Manager

**7.10.3.4 Ports and Port Interfaces for the ComM users currently requesting** 

**[SWS\_ComM\_00734]** ⌈ The Communication Manager Module shall have an optional (see **ECUC\_ComM\_00787**) separate port providing the sender-receiver

interface 'ComM\_CurrentChannelRequest' for each configured ComM

Module Mode requires the ModeSwitchInterface interface ComM\_CurrentMode.

port for each user.

<span id="page-64-0"></span>**7.10.3.2.2Data Types**

No data types are needed for this interface.

**7.10.3.2.3Port interface ComM\_UserRequest**

**Communication Manager Module**

configured user, to which a SW-C is connected. ⌋ ()

**7.10.3.3.2Port interface ComM\_CurrentMode**

See [8.7.3.1](#page-97-2) [ComM\\_CurrentMode.](#page-97-2)

**FULL\_COMM**

ComM\_CurrentChannelRequest'.

**7.10.3.4.1General approach**

channel.⌋ ()

AUTOSAR port providing the ModeSwitchInterface interface

See [8.7.2.4](#page-95-0) [ComM\\_UserRequest](#page-95-0)

**7.10.3.3.1General approach**

'ComM\_CurrentMode'.⌋ ()

65 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

Rationale for SWS\_ComM\_00734: A SW-C that wants to get informed about, which users are currently requesting FULL\_COM requires the sender-receiver interface

**[SWS\_ComM\_00736]** ⌈ Whenever the set of ComM users currently requesting FULL\_COMM for a channel changes, the Communication Manager Module shall update the data element fullComRequestors. A change shall update the data element only, when the Communication Manager Module accepts the communication

*Rationale for SWS\_ComM\_00736:* Requests rejected because of active

**[SWS\_ComM\_00740]** ⌈ The Communication Manager Module can be configured to

A SW-C, which plays the role of a "Mode Manager", can use this interface to change

ModeLimitations will not lead to an update of the data element.

request of the ComM user.⌋ ()

See [8.7.4.4](#page-99-1) [ComM\\_UserHandleArrayType.](#page-99-1)

See [8.7.1.1](#page-91-2) [ComM\\_CurrentChannelRequest.](#page-91-2)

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

66 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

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

67 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

*Comment*: Note that these definitions can only be completed during ECU configuration (because it depends on certain configuration parameters of the Communication Manager Module, which determine the number of ports provided by the Communication Manager Module service). Also note that the implementation of

**7.10.3.8 Definition of the Service of the Communication Manager Module** This section provides guidance on the definition of the Communication Manager Module service. There are ports on both sides of the RTE. This description of the Communication Manager Module service defines the ports below the RTE. Each SW-C, which uses the Service, must contain "service ports" in its own SW-C description which will be connected to the ports of the COM Manager module, so that the RTE

/\* This is the definition of the Communication Manager Module as a service.

// port present if ComMModeLimitationEnabled (see [ECUC\\_ComM\\_00560\)](#page-111-2)

This is the 'outside-view' of the Communication Manager Module \*/

// if ComMModeLimitationEnabled (see [ECUC\\_ComM\\_00560\)](#page-111-2);

// if COMM\_WAKEUP\_INHIBITION\_ENABLED (see [ECUC\\_ComM\\_00559\)](#page-113-2)

// correspond to the index in the array COMM\_USER\_LIST used for the // configuration of the Communication Manager Module.

ProvidePort ComM\_UserRequest UR000; // (see [7.10.3.2.2\)](#page-64-0)

ProvidePort ComM\_UserRequest UR001; //(see [7.10.3.2.2\)](#page-64-0)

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

<span id="page-67-0"></span>};⌋ ()

⌈

{

⌈

{

68 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

symbol "ComM\_LimitECUToNoComMode" /\* see [SWS\\_ComM\\_00124\\*](#page-78-3)/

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

// (see [ECUC\\_ComM\\_00560\)](#page-111-2)

// there are NC channels

PortArgument {port=CL000,

…

RunnableEntity LimitChannelToNoComMode

RunnableEntity GetInhibitionStatus

symbol "ComM\_PreventWakeup" canbeInvokedConcurrently = FALSE

RunnableEntity PreventWakeup

RunnableEntity RequestComMode

RunnableEntity GetMaxComMode

symbol "ComM\_ReadInhibitCounter" /\* see [SWS\\_ComM\\_00224](#page-79-2) \*/

symbol "ComM\_ResetInhibitCounter" /\* see [SWS\\_ComM\\_00108](#page-79-3) \*/

symbol "ComM\_SetECUGroupClassification" /\* see [SWS\\_ComM\\_00552](#page-80-4) \*/

symbol "ComM\_LimitChannelToNoComMode" /\* see [SWS\\_ComM\\_00163](#page-78-2) \*/

symbol "ComM\_GetInhibitionStatus" /\*see [SWS\\_ComM\\_00619](#page-74-5) \*/

symbol "ComM\_RequestComMode" /\* see [SWS\\_ComM\\_00110](#page-74-3) \*/

symbol "ComM\_GetMaxComMode" /\* see [SWS\\_ComM\\_00085](#page-75-1) \*/

symbol "ComM\_GetCurrentComMode" /\*see [SWS\\_ComM\\_00083](#page-76-3) \*/

modeLimitation.SetECUGroupClassification -> SetECUGroupClassification

// To facilitate configuration, the names of the channels correspond // to the index of the channel in the "Channel" container used to

// the following applies if ComMModeLimitationEnabled

// if ComMModeLimitationEnabled (see [ECUC\\_ComM\\_00560\)](#page-111-2)

CL000.LimitChannelToNoComMode -> LimitChannelToNoComMode

value.type=NetworkHandleType,

// configure the Communication Manager Module

CL000.GetInhibitionStatus -> GetInhibitionStatus

modeLimitation.LimitECUToNoComMode -> LimitECUToNoComMode modeLimitation.ReadInhibitCounter -> ReadInhibitCounter modeLimitation.ResetInhibitCounter -> ResetInhibitCounter

RunnableEntity ReadInhibitCounter

RunnableEntity ResetInhibitCounter

69 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

value.value=Channel[0].COMM\_CHANNEL\_ID}

CLnnn.LimitChannelToNoComMode -> LimitChannelToNoComMode

value.type=NetworkHandleType,

// if COMM\_WAKEUP\_INHIBITION\_ENABLED (see [ECUC\\_ComM\\_00559\)](#page-113-2)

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

70 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

<span id="page-70-0"></span>**8 API specification**

In this chapter all types included from the following files are listed:

<span id="page-70-1"></span>**8.1 Imported types**

<span id="page-70-2"></span>**8.1.1 Standard types**

**[SWS\_ComM\_00820]** ⌈

**[SWS\_ComM\_00649]** ⌈

<span id="page-70-3"></span>**8.2 Type definitions**

<span id="page-70-4"></span>Specification.⌋ (SRS\_BSW\_00441)

*Name:* ComM\_InitStatusType

*Description:* Initialization status of ComM.

**8.2.1 ComM\_InitStatusType**

*Type:* Enumeration

**[SWS\_ComM\_00668]** ⌈

*Description:* --

defined in this

⌋ ()

*Module Imported Type* ComStack\_Types NetworkHandleType

EcuM EcuM\_StateType NvM NvM\_BlockIdType

Std\_Types Std\_ReturnType

⌋ (SRS\_BSW\_00348, SRS\_BSW\_00357)

PNCHandleType

NvM\_RequestResultType

The ComM API uses the following extension to Std\_ReturnType:

*Range:* COMM\_E\_MODE\_LIMITATION 2 Function call has been successfully but mode can not

⌋ (SRS\_BSW\_00331, SRS\_BSW\_00369, SRS\_BSW\_00377, SRS\_BSW\_00441)

**[SWS\_ComM\_00863]** ⌈ The following Data Types shall be used for the functions

*Range:* COMM\_UNINIT 0x00 The COM Manager is not initialized or not usable.

shall have the value 0. COMM\_INIT 0x01 The COM Manager is initialized and usable.

be granted because of mode inhibition.

This shall be the default value after reset. This status

Std\_VersionInfoType

71 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

<span id="page-71-0"></span>**8.2.2 ComM\_PncModeType**

*Name:* ComM\_PncModeType *Type:* Enumeration

*Description:* Current mode of a PNC

*Name:* ComM\_StateType

**[SWS\_ComM\_00673]** ⌈

**8.2.3 ComM\_StateType**

**[SWS\_ComM\_00674]** ⌈

*Type:* uint8

**8.2.4 ComM\_ConfigType**

*Type:* Structure

**8.3 Function definitions**

ComM\_GetVersionInfo

the following ones: ComM\_Init

*Name:* ComM\_ConfigType

*Range:* implementation

specific

This is a list of functions provided for upper layer modules.

**[SWS\_ComM\_00162]** ⌈

<span id="page-71-1"></span>⌋ ()

<span id="page-71-2"></span>⌋ ()

<span id="page-71-3"></span>⌋ ()

72 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

Note: All functions in this chapter requires previous initialization (ComM\_Init), except

*Range:* COMM\_PNC\_REQUESTED 0x00PNC is requested by a local ComM user

*Range:* COMM\_NO\_COM\_NO\_PENDING\_REQUEST 0 --

ComM states vs. Communication Modes:

*Description:* State and sub-state of ComM state machine

COMM\_PNC\_NO\_COMMUNICATION 0x03PNC does not communicate

COMM\_NO\_COM\_REQUEST\_PENDING 1 -- COMM\_FULL\_COM\_NETWORK\_REQUESTED 2 -- COMM\_FULL\_COM\_READY\_SLEEP 3 -- COMM\_SILENT\_COM 4 --

COMM\_NO\_COM\* : Communication Mode='No Communication' COMM\_FULL\_COM\*: Communication Mode='Full Communication' COMM\_SILENT\_COM: Communicatio Mode='Silent Communication'

implementation specific *Description:* This type contains the implementation-specific post build configuration structure.

The contents of the initialization data structure are

COMM\_PNC\_READY\_SLEEP 0x01PNC is requested by a remote ComM user COMM\_PNC\_PREPARE\_SLEEP 0x02PNC is active with no deadline monitoring

<span id="page-72-0"></span>**8.3.1 ComM\_Init**

<span id="page-72-2"></span>**[SWS\_ComM\_00146]** ⌈ *Service name:* ComM\_Init

*Service ID[hex]:* 0x01

*Parameters (out):* None *Return value:* None

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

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

<span id="page-72-1"></span>**8.3.2 ComM\_DeInit**

**[SWS\_ComM\_00147]** ⌈

*Service ID[hex]:* 0x02

*Parameters (in):* None

*Parameters (out):* None *Return value:* None

⌋ (SRS\_BSW\_00336)

*Parameters (inout):*

mode.

*Service name:* ComM\_DeInit

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

const ComM\_ConfigType\* ConfigPtr

*Description:* Initializes the AUTOSAR Communication Manager and restarts the internal state

**[SWS\_ComM\_00793]** ⌈ Caveats of ComM\_Init(): The NVRAM Manager module

<span id="page-72-4"></span>**[SWS\_ComM\_00864]** ⌈ In ComM\_Init() ComM shall read non-volatile parameters specified in [SWS\\_ComM\\_00103](#page-87-0) from NVRAM. If no parameters are

available, ComM shall use the default values in the ComM

has to be initialized to have the possibility to "direct" access the ComM

*Parameters (in):* ConfigPtr Pointer to post-build configuration data

⌋ (SRS\_BSW\_00101, SRS\_BSW\_00358, SRS\_BSW\_00414)

73 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

<span id="page-72-3"></span>**[SWS\_ComM\_00794]** ⌈ De-initialization in ComM\_DeInit() shall only be performed if all channels controlled by the ComM module are in COMM\_NO\_COMMUNICATION

*Description:* This API de-initializes the AUTOSAR Communication Manager.

*Rationale for [SWS\\_ComM\\_00794:](#page-72-3)* Since the ComM\_DeInit()API cannot return an

<span id="page-73-2"></span>**[SWS\_ComM\_00865]** ⌈ In ComM\_DeInit ComM shall store non-volatile parameters

*Parameters (in):* Channel The Network Channel for the requested state of ComM state

State State of the ComM channel state machine:

COMM\_SILENT\_COM

*Description:* Return current state, including sub-state, of the ComM channel state machine.

In POST RUN to return to RUN: state/sub-state need to be in

COMM\_NO\_COM\_NO\_PENDING\_REQUEST COMM\_NO\_COM\_REQUEST\_PENDING COMM\_FULL\_COM\_NETWORK\_REQUESTED

E\_NOT\_OK: Return of current state of ComM state machine

COMM\_FULL\_COM\_READY\_SLEEP

Std\_ReturnType E\_OK: Successfully return current state of ComM state

COMM\_NO\_COM\_NO\_PENDING\_REQUEST (No communication and no

COMM\_NO\_COM\_REQUEST\_PENDING (No communication, but a pending

If EcuM/Flex and BswM is used, BswM instead use received mode indications

machine.

machine

Usage of function only valid if EcuM/Fixed is used:

from ComM (BswM\_ComM\_RequestedMode(..)).

failed

To leave RUN: state/sub-state need to be

pending request to start communication)

request to start communication)

COMM\_NO\_COMMUNICATION mode and COMM\_NO\_COM\_NO\_PENDING\_REQUEST sub-state before ComM\_DeInit()is called. E.g. the state should be checked with

ComM\_CommunicationAllowed(Channel,TRUE) cannot be called before

error message, it must be assured that all channels are in

ComM\_GetState(Channel,…)and

ComM\_DeInit() has been called.⌋ ()

**8.3.3 ComM\_GetState**

<span id="page-73-1"></span>**[SWS\_ComM\_00872]** ⌈

*Service ID[hex]:* 0x34

*Parameters (inout):*

*Parameters (out):*

*Return value:*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Service name:* ComM\_GetState

)

None

<span id="page-73-0"></span>specified in [SWS\\_ComM\\_00103](#page-87-0) to NVRAM.⌋ ()

*Syntax:* Std\_ReturnType ComM\_GetState(

 NetworkHandleType Channel, ComM\_StateType\* State

74 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

<span id="page-74-0"></span>**8.3.4 ComM\_GetStatus**

<span id="page-74-4"></span>**[SWS\_ComM\_00242]** ⌈

*Service ID[hex]:* 0x03

*Parameters (in):* None

<span id="page-74-1"></span>⌋ (SRS\_BSW\_00406)

<span id="page-74-5"></span>**[SWS\_ComM\_00619]** ⌈

*Service ID[hex]:* 0x04

*Parameters (inout):*

<span id="page-74-2"></span>⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

**8.3.5 ComM\_GetInhibitionStatus**

*Service name:* ComM\_GetInhibitionStatus

)

None

**8.3.6 ComM\_RequestComMode**

*Service name:* ComM\_RequestComMode

)

<span id="page-74-3"></span>**[SWS\_ComM\_00110]** ⌈

*Service ID[hex]:* 0x05

*Parameters (inout):*

*Parameters (out):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Service name:* ComM\_GetStatus

)

None

to defailt values.

*Syntax:* Std\_ReturnType ComM\_GetInhibitionStatus( NetworkHandleType Channel,

*Parameters (in):* Channel See NetworkHandleType

*Description:* Returns the inhibition status of a ComM channel.

*Syntax:* Std\_ReturnType ComM\_RequestComMode(

 ComM\_UserHandleType User, ComM\_ModeType ComMode

*Parameters (out):* Status See ComM\_InhibitionStatusType

*Syntax:* Std\_ReturnType ComM\_GetStatus(

ComM\_InitStatusType\* Status

*Return value:* Std\_ReturnType E\_OK: Successfully return of initialization status

*Description:* Returns the initialization status of the AUTOSAR Communication Manager.

ComM\_InhibitionStatusType\* Status

*Return value:* Std\_ReturnType E\_OK: Successfully returned Inhibition Status

Status COMM\_UNINIT: The ComM is not initialized or not usable.

Default value after startup or after ComM\_DeInit() is called.

COMM\_INIT: The ComM is initialized and usable.

E\_NOT\_OK: Return of initialization status failed

E\_NOT\_OK: Return of Inhibition Status failed

After a call to ComM\_DeInit() ComM should have status COMM\_UNINIT, and a new call to ComM\_Init needed to make sure ComM restart internal state machines

75 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

User Handle of the user who requests a mode ComMode COMM\_FULL\_COMMUNICATION

COMM\_NO\_COMMUNICATION

E\_NOT\_OK: Changing to the new mode failed

Internally mode COMM\_SILENT\_COMMUNICATION is not a valid request for a

Std\_ReturnType E\_OK: Successfully returned maximum allowed Communication

E\_NOT\_OK: Return of maximum allowed Communication Mode

COMM\_E\_MODE\_LIMITATION: Mode can not be granted

Std\_ReturnType E\_OK: Successfully changed to the new mode

because of mode inhibition.

The communication request could also be released due to a ComM

user, mode used for synchronization at shutdown. Valid modes are COMM\_NO\_COMMUNICATION and

**[SWS\_ComM\_00795]** ⌈ Configuration of ComM\_RequestComMode: Relationship

between users and channels. A user is statically mapped to one or more

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

None

Note:

*Description:* Requesting of a Communication Mode by a user.

communication inhibition.

*Syntax:* Std\_ReturnType ComM\_GetMaxComMode(

 ComM\_UserHandleType User, ComM\_ModeType\* ComMode

*Parameters (in):* User Handle of the user who requests a mode

Mode

failed

a limitation/inhibition is active). This is needed for diagnosis/debugging..

*Description:* Function to query the maximum allowed Communication Mode of the

COMM\_FULL\_COMMUNICATION.

*Parameters (in):*

*Parameters (out):* None

⌋ (SRS\_ModeMgm\_09081)

**8.3.7 ComM\_GetMaxComMode**

*Service name:* ComM\_GetMaxComMode

)

None

*Parameters (out):* ComMode See ComM\_ModeType

corresponding user.

<span id="page-75-1"></span>**[SWS\_ComM\_00085]** ⌈

*Service ID[hex]:* 0x06

*Parameters (inout):*

*Return value:*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Parameters (inout):*

*Return value:*

<span id="page-75-0"></span>channels.⌋ ()

76 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

*Use Case*: This function provides the possibility to request the maximum possible mode (e.g. user wants to check if it is possible to get "Full Communication" mode or if

**[SWS\_ComM\_00374]** ⌈ If more than one channel is linked to one user request and

the maximum allowed modes of the channels are different, then the function ComM\_GetMaxComMode shall return the lowest mode (see [SWS\\_ComM\\_00867](#page-25-2)

**[SWS\_ComM\_00796]** ⌈ Configuration of ComM\_GetMaxComMode: Relationship

between users and channels. A user is statically mapped to one or more

*Syntax:* Std\_ReturnType ComM\_GetRequestedComMode( ComM\_UserHandleType User, ComM\_ModeType\* ComMode

*Parameters (in):* User Handle of the user who requests a mode

*Return value:* Std\_ReturnType E\_OK: Successfully returned requested Communication Mode

*Rationale for* [SWS\\_ComM\\_00079:](#page-76-2) The requested user "Communication Mode" has to be stored volatile within the Communication Manager Module itself, to prevent

*Comment*: If the Communication Manager Module would not have this service every user has to store the status on its own --> redundant and possibly inconsistent

*Note:* A user is statically mapped to one or more channels. The relationship between

<span id="page-76-1"></span>users and channels is reflected by the configuration (see [ECUC\\_ComM\\_00658\)](#page-125-3)

*Description:* Function to query the currently requested Communication Mode of the

E\_NOT\_OK: Return of requested Communication Mode failed

*Parameters (out):* ComMode Name of the requested mode

corresponding user.

redundant storage of status information by the users.

and [SWS\\_ComM\\_00868\)](#page-25-3).⌋ ()

**8.3.8 ComM\_GetRequestedComMode**

)

None

*Service name:* ComM\_GetRequestedComMode

<span id="page-76-0"></span>channels.⌋ ()

<span id="page-76-2"></span>**[SWS\_ComM\_00079]** ⌈

*Service ID[hex]:* 0x07

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

⌋ (SRS\_ModeMgm\_09149)

storage of the same data.

<span id="page-76-3"></span>**[SWS\_ComM\_00083]** ⌈

*Service ID[hex]:* 0x08

*Sync/Async:* Synchronous

**8.3.9 ComM\_GetCurrentComMode**

)

*Service name:* ComM\_GetCurrentComMode

*Syntax:* Std\_ReturnType ComM\_GetCurrentComMode(

 ComM\_UserHandleType User, ComM\_ModeType\* ComMode

77 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

*Reentrancy:* Reentrant

⌋ (SRS\_ModeMgm\_09084)

**8.3.10 ComM\_PreventWakeUp**

*Service name:* ComM\_PreventWakeUp

)

None

channel.

**[SWS\_ComM\_00156]** ⌈

*Service ID[hex]:* 0x09

*Parameters (out):* None

⌋ (SRS\_ModeMgm\_09157)

*Parameters (in):*

*Parameters (inout):*

*Return value:*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

None

*Parameters (inout):*

*Return value:*

<span id="page-77-0"></span>channels.⌋ ()

*Parameters (in):* User Handle of the user who requests a mode

Communication Mode of the network.

shall return the lowest mode (see [SWS\\_ComM\\_00867](#page-25-2) and

*Syntax:* Std\_ReturnType ComM\_PreventWakeUp(

boolean Status

[SWS\\_ComM\\_00868\)](#page-25-3).⌋ (SRS\_ModeMgm\_09172)

Std\_ReturnType E\_OK: Successfully returned Communication Mode from

E\_NOT\_OK: Return of Communication Mode from Bus

Bus State Manager

State Manager failed

corresponding interfaces of the Bus State Managers to get the current

(Call to Bus State Manager API: XXXSM \_GetCurrentComMode(...))

*Description:* Function to query the current Communication Mode. ComM shall use the

<span id="page-77-1"></span>**[SWS\_ComM\_00176]** ⌈ If more than one channel is linked to one user request and the modes of the channels are different, the function ComM\_GetCurrentComMode

<span id="page-77-2"></span>**[SWS\_ComM\_00798]** ⌈ Configuration of ComM\_GetCurrentComMode: Relationship

between users and channels. A user is statically mapped to one or more

NetworkHandleType Channel,

Channel See NetworkHandleType

Status FALSE: Wake up inhibition is switched off

ECUC\_ComM\_00563) *Description:* Changes the inhibition status COMM\_NO\_WAKEUP for the corresponding

TRUE: Wake up inhibition is switched on

Std\_ReturnType E\_OK: Successfully changed wake up status for the channel

E\_NOT\_OK: Change of wake up status for the channel failed, e.g. ComMEcuGroupClassification disables the functionality (see

*Parameters (out):* ComMode See ComM\_ModeType

78 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

**[SWS\_ComM\_00799]** ⌈ Configuration of ComM\_PreventWakeUp: Configurable with

COMM\_WAKEUP\_INHIBITION\_ENABLED (see [ECUC\\_ComM\\_00559\)](#page-113-2).⌋ ()

<span id="page-78-0"></span>**8.3.11 ComM\_LimitChannelToNoComMode**

)

None

channels)

<span id="page-78-1"></span>**8.3.12 ComM\_LimitECUToNoComMode**

)

None

specific channels)

*Service name:* ComM\_LimitECUToNoComMode

*Syntax:* Std\_ReturnType ComM\_LimitECUToNoComMode(

boolean Status

*Service name:* ComM\_LimitChannelToNoComMode

boolean Status

*Syntax:* Std\_ReturnType ComM\_LimitChannelToNoComMode( NetworkHandleType Channel,

Channel See NetworkHandleType

disabled

*Description:* Changes the inhibition status for the channel for changing from

ECUC\_ComM\_00563)

**[SWS\_ComM\_00800]** ⌈ Configuration of ComM\_LimitChannelToNoComMode: Configurable with ComMModeLimitationEnabled (see [ECUC\\_ComM\\_00560\)](#page-111-2) and COMM\_RESET\_AFTER\_FORCING\_NO\_COMM (see [ECUC\\_ComM\\_00558\)](#page-112-2).⌋ ()

COMM\_NO\_COMMUNICATION to a higher Communication Mode. (See also ComM\_LimitECUToNoComMode, same functionality but for all

Status FALSE: Limit channel to COMM\_NO\_COMMUNICATION

Std\_ReturnType E\_OK: Successfully changed inhibition status for the channel

TRUE: Limit channel to COMM\_NO\_COMMUNICATION enabled

E\_NOT\_OK: Change of inhibition status for the channel failed, e.g. ComMEcuGroupClassification disables the functionality (see

TRUE: Limit ECU to COMM\_NO\_COMMUNICATION enabled

E\_NOT\_OK: Change of inhibition status for the ECU failed, e.g. ComMEcuGroupClassification disables the functionality (see

<span id="page-78-2"></span>**[SWS\_ComM\_00163]** ⌈

*Service ID[hex]:* 0x0b

*Parameters (out):* None

⌋ (SRS\_ModeMgm\_09157)

<span id="page-78-3"></span>**[SWS\_ComM\_00124]** ⌈

*Service ID[hex]:* 0x0c

*Parameters (out):* None

*Parameters (inout):*

*Return value:*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Parameters (in):*

*Parameters (inout):*

*Return value:*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

79 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

COMM\_NO\_COMMUNICATION to a higher Communication Mode.

ECUC\_ComM\_00563) *Description:* Changes the inhibition status for the ECU (=all channels) for changing from

*Parameters (in):* Status FALSE: Limit ECU to COMM\_NO\_COMMUNICATION disabled

Std\_ReturnType E\_OK: Successfully changed inhibition status for the ECU

(See also ComM\_LimitChannelToNoComMode, same functionality but for a

⌋ (SRS\_ModeMgm\_09157)

<span id="page-79-2"></span>**[SWS\_ComM\_00224]** ⌈

*Service ID[hex]:* 0x0d

*Parameters (in):* None

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

⌋ (SRS\_ModeMgm\_09156)

<span id="page-79-3"></span>**[SWS\_ComM\_00108]** ⌈

*Service ID[hex]:* 0x0e

*Parameters (in):* None

*Parameters (out):* None

⌋ (SRS\_ModeMgm\_09156)

*Parameters (inout):*

*Return value:*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

**8.3.14 ComM\_ResetInhibitCounter**

)

None

Counter.

*Service name:* ComM\_ResetInhibitCounter

void

<span id="page-79-0"></span>**8.3.13 ComM\_ReadInhibitCounter**

)

None

user requests.

<span id="page-79-1"></span>ComMGlobalNvMBlockDescriptor is configured.⌋ ()

*Syntax:* Std\_ReturnType ComM\_ResetInhibitCounter(

*Service name:* ComM\_ReadInhibitCounter

*Syntax:* Std\_ReturnType ComM\_ReadInhibitCounter( uint16\* CounterValue

**[SWS\_ComM\_00801]** ⌈ Configuration of ComM\_LimitECUToNoComMode:

Configurable with ComMModeLimitationEnabled (see [ECUC\\_ComM\\_00560\)](#page-111-2) and COMM\_RESET\_AFTER\_FORCING\_NO\_COMM (see [ECUC\\_ComM\\_00558\)](#page-112-2).⌋ ()

*Parameters (out):* CounterValue Amount of rejected COMM\_FULL\_COMMUNICATION user

*Description:* This function returns the amount of rejected COMM\_FULL\_COMMUNICATION

**[SWS\_ComM\_00802]** ⌈ Configuration of ComM\_ReadInhibitCounter: Configurable with ComMModeLimitationEnabled (see [ECUC\\_ComM\\_00560\)](#page-111-2). Function will only be available if ComMModeLimitationEnabled (see [ECUC\\_ComM\\_00560\)](#page-111-2) is enabled and

E\_NOT\_OK: Return of Inhibition Counter failed

requests. *Return value:* Std\_ReturnType E\_OK: Successfully returned Inhibition Counter

80 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

*Description:* This function resets the Inhibited COMM\_FULL\_COMMUNICATION request

COMM\_FULL\_COMMUNICATION Counter

E\_NOT\_OK: Reset of Inhibit COMM\_FULL\_COMMUNICATION

Std\_ReturnType E\_OK: Successfully reset of Inhibit

Counter failed

**[SWS\_ComM\_00803]** ⌈ Configuration of ComM\_ResetInhibitCounter: Configurable with ComMModeLimitationEnabled (see [ECUC\\_ComM\\_00560\)](#page-111-2). Function will only be available if ComMModeLimitationEnabled (see [ECUC\\_ComM\\_00560\)](#page-111-2) is enabled and

Std\_ReturnType E\_OK: Successfully change the ECU Group Classification Status

E\_NOT\_OK: Change of the ECU Group Classification Status

<span id="page-80-0"></span>ComMGlobalNvMBlockDescriptor is configured.⌋ ()

**8.3.15 ComM\_SetECUGroupClassification**

)

None

*Service name:* ComM\_SetECUGroupClassification

*Syntax:* Std\_ReturnType ComM\_SetECUGroupClassification( ComM\_InhibitionStatusType Status

failed *Description:* Changes the ECU Group Classification status (see chapter 10.2.2)

Std\_VersionInfoType\* Versioninfo

*Parameters (out):* Versioninfo See Std\_VersionInfoType

*Parameters (in):* Status See ComM\_InhibitionStatusType

<span id="page-80-4"></span>**[SWS\_ComM\_00552]** ⌈

*Service ID[hex]:* 0x0f

*Parameters (out):* None

*Parameters (inout):*

*Return value:*

<span id="page-80-1"></span>⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

**8.3.16 ComM\_GetVersionInfo**

*Service name:* ComM\_GetVersionInfo

)

None

*Syntax:* void ComM\_GetVersionInfo(

<span id="page-80-3"></span>**[SWS\_ComM\_00370]** ⌈

*Service ID[hex]:* 0x10

*Return value:* None

<span id="page-80-2"></span>⌋ (SRS\_BSW\_00407)

**8.4 Callback notifications**

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant *Parameters (in):* None

81 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

*Description:* This function returns the published information (for details refer to table 10.3)

This is a list of functions provided for other modules. The function prototypes of the

callback functions shall be provided in the header files ComM\_Nm.h, ComM\_EcuMBswM.h, ComM\_Dcm.h, ComM\_BusSM.h and ComM\_Com.h.

**[SWS\_ComM\_00620]** ⌈ All the provided indication functions shall be implemented

*Description:* Indication that a NM-message has been received in the Bus Sleep Mode, what

indicates that some nodes in the network have already entered the Network Mode.

*Note:* All functions in this chapter requires that the ComM module is initialized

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

<span id="page-81-0"></span>correctly.

<span id="page-81-1"></span>**[SWS\_ComM\_00383]** ⌈

*Service ID[hex]:* 0x15

*Parameters (out):* None *Return value:* None

*Parameters (inout):*

⌋ ()

82 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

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

⌋ ()

*Parameters (inout):*

⌋ ()

*Parameters (inout):*

⌋ ()

83 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

This callback function should perform a transition of the hardware and transceiver

*Description:* Notification that the network management has entered Bus-Sleep Mode.

*Description:* Notification that the network management has entered Prepare Bus-Sleep Mode. Reentrancy: Reentrant (but not for the same NM-Channel)

**8.4.1.5 ComM\_Nm\_RestartIndication**

)

None

**8.4.2.1 ComM\_DCM\_ActiveDiagnostic**

)

None

**8.4.2.2 ComM\_DCM\_InactiveDiagnostic**

)

None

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

<span id="page-83-0"></span>**8.4.2 AUTOSAR Diagnostic Communication Manager Interface**

NetworkHandleType Channel

*Parameters (in):* Channel Channel needed for Diagnostic communication

NetworkHandleType Channel

*Parameters (in):* Channel Channel no longer needed for Diagnostic communication

channels which have already indicated bus sleep state.

coordinated busses have indicated bus sleep state, AND on at least on one of the coordinated busses NM is restarted, THEN the NM Interface shall call the callback function ComM\_Nm\_RestartIndication with the nmNetworkHandle of the

<span id="page-83-2"></span>**[SWS\_ComM\_00792]** ⌈

*Service ID[hex]:* 0x1b

*Parameters (out):* None *Return value:* None

<span id="page-83-1"></span>**[SWS\_ComM\_00873]** ⌈

*Service ID[hex]:* 0x1f

*Parameters (out):* None *Return value:* None

<span id="page-83-3"></span>**[SWS\_ComM\_00874]** ⌈

*Service ID[hex]:* 0x20

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Parameters (inout):*

⌋ ()

84 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

*Parameters (out):* None *Return value:* None

<span id="page-84-3"></span>**[SWS\_ComM\_00275]** ⌈

*Service ID[hex]:* 0x2a

*Parameters (out):* None *Return value:* None

**[SWS\_ComM\_91001]** ⌈

*Service ID[hex]:* 0x37

*Parameters (out):* None *Return value:* None

**Interface**

<span id="page-84-2"></span>**[SWS\_ComM\_00871]** ⌈

*Parameters (inout):*

<span id="page-84-1"></span>⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

<span id="page-84-0"></span>⌋ ()

*Description:* Indication of inactive diagnostic by the DCM.

**8.4.3 AUTOSAR ECU State Manager Interface**

**8.4.3.1 ComM\_EcuM\_WakeUpIndication**

)

None

)

None

**8.4.4.1 ComM\_CommunicationAllowed**

)

*Service name:* ComM\_CommunicationAllowed

*Syntax:* void ComM\_CommunicationAllowed(

boolean Allowed

**8.4.3.2 ComM\_EcuM\_PNCWakeUpIndication**

*Service name:* ComM\_EcuM\_PNCWakeUpIndication

*Syntax:* void ComM\_EcuM\_PNCWakeUpIndication( PNCHandleType PNCid

*Parameters (in):* PNCid Identifier of the partial network cluster

*Description:* Notification of a wake up on the corresponding partial network cluster.

**8.4.4 AUTOSAR ECU State Manager and Basic Software Mode Manager** 

NetworkHandleType Channel,

*Service name:* ComM\_EcuM\_WakeUpIndication

*Syntax:* void ComM\_EcuM\_WakeUpIndication(

*Parameters (in):* Channel Channel

*Description:* Notification of a wake up on the corresponding channel.

NetworkHandleType Channel

85 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

*Service ID[hex]:* 0x35

*Parameters (out):* None *Return value:* None

**[SWS\_ComM\_00675]** ⌈

*Service ID[hex]:* 0x33

*Parameters (out):* None *Return value:* None

**8.4.6 COM Interface**

**[SWS\_ComM\_00819]** ⌈

*Service ID[hex]:* 0x36

*Parameters (in):* None

*Parameters (out):* None

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Parameters (inout):*

<span id="page-85-1"></span>⌋ ()

*Parameters (in):*

*Parameters (inout):*

<span id="page-85-0"></span>⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

None

**8.4.5 Bus State Manager Interface**

)

None

BswM.

*Service name:* ComM\_COMCbk\_<sn> *Syntax:* void ComM\_COMCbk\_<sn>( void

)

None

*Sync/Async:* Asynchronous *Reentrancy:* Reentrant

**8.4.5.1 ComM\_BusSM\_ModeIndication**

*Service name:* ComM\_BusSM\_ModeIndication

*Syntax:* void ComM\_BusSM\_ModeIndication(

Channel Channel

Allowed TRUE: Communication is allowed

*Description:* EcuM or BswM shall indicate to ComM when communication is allowed.

If EcuM/Fixed is used: EcuM/Fixed.

 NetworkHandleType Channel, ComM\_ModeType ComMode

ComMode See ComM\_ModeType

*Description:* Indication of the actual bus mode by the corresponding Bus State Manager.

ComM shall propagate the indicated state to the users with means of the RTE and

*Parameters (in):* Channel See NetworkHandleType

If EcuM/Flex is used: BswM

FALSE: Communication is not allowed

86 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

*Description:* This callback is called when the EIRA or ERA was updated in COM. The call only

These functions are directly called by Basic Software Scheduler. The following functions shall have no return value and no parameter. All functions shall be non

*Description:* This function shall perform the processing of the AUTOSAR ComM activities that

**[SWS\_ComM\_00818]** ⌈ Configuration of ComM\_MainFunction\_<Channel\_Id>:

<span id="page-86-3"></span>In this chapter all interfaces required from other modules are shown. An overview of

This chapter defines all interfaces which are required to fulfil the core functionality of

dedicated Main Function for each channel of ComM.

Precondition: ComM shall be initialized

the required interfaces is shown in Figure [1.](#page-16-4)

*API function Module Description*

Nm\_PassiveStartUp Nm This function calls the

Nm\_NetworkRequest Nm This function calls the

are not directly initiated by the calls e.g. from the RTE. There shall be one

corresponding PN State machine.

informs the ComM about ERA and EIRA changes. The actual handling is done in

the next call to ComM\_MainFunction\_<Channel\_Id> with changing the

*Return value:* None

**8.5 Scheduled functions**

**8.5.1 ComM\_MainFunction**

*Service name:* ComM\_MainFunction\_<Channel\_Id>

void

See section 10.2.2.⌋ ()

)

*Syntax:* void ComM\_MainFunction\_<Channel\_Id>(

**[SWS\_ComM\_00429]** ⌈

*Service ID[hex]:* 0x60

⌋ (SRS\_BSW\_00373)

<span id="page-86-2"></span>**8.6 Expected interfaces**

**8.6.1 Mandatory Interfaces**

<span id="page-86-4"></span>**[SWS\_ComM\_00828]** ⌈

the module.

<span id="page-86-0"></span>⌋ ()

<span id="page-86-1"></span>reentrant.

87 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

<BusNm>\_PassiveStartUp function (e.g. CanNm\_PassiveStartUp function is called if

CanNm\_NetworkRequest function is called if

channel is configured as CAN).

channel is configured as CAN).

<BusNm>\_NetworkRequest (e.g.

<BusNm>\_NetworkRelease bus specific

ComM mode change to COMM\_NO\_COMMUNICATION.

ComM mode change to

ComM mode change to

COMM\_SILENT\_COMMUNICATION.

COMM\_FULL\_COMMUNICATION.

Rte Indicate COMM\_SILENT\_COMMUNICATION

Rte Indicate COMM\_NO\_COMMUNICATION mode to

Rte Indicate COMM\_FULL\_COMMUNICATION mode

Function to query the actual communication mode from the <Bus> State Manager.

Function to request a communication mode

from the <Bus> State Manager.

function (e.g. CanNm\_NetworkRelease function is called if channel is configured as CAN).

Nm\_NetworkRelease Nm This function calls the

Rte\_Ports\_UserMode\_P()[n].Switch\_currentMode(RT E\_MODE\_ComMMode\_COMM\_NO\_COMMUNICATI

Rte\_Ports\_UserMode\_P()[n].Switch\_currentMode(RT E\_MODE\_ComMMode\_COMM\_SILENT\_COMMUNI

Rte\_Ports\_UserMode\_P()[n].Switch\_currentMode(RT E\_MODE\_ComMMode\_COMM\_FULL\_COMMUNICA

<BusSM>\_GetCurrentComMode <BusS

<BusSM>\_RequestComMode <BusS

**8.6.1.1 AUTOSAR NVRAM Manager module**

counter (see [SWS\\_ComM\\_00140\)](#page-57-7).⌋ ()

**8.6.1.2 AUTOSAR Bus State Manager**

COMM\_BUS\_TYPE\_ETH accordingly.⌋ ()

data shall be read and stored

ON)

CATION)

TION)

⌋ ()

Dcm\_ComM\_NoComModeEntered Dcm This call informs the Dcm module about a

Dcm\_ComM\_SilentComModeEntered Dcm This call informs the Dcm module about a

Dcm\_ComM\_FullComModeEntered Dcm This call informs the Dcm module about a

BswM\_ComM\_CurrentMode BswM Indicate Communication Mode to BswM NvM\_ReadBlock NvM NVRAM manager API for Read block NvM\_WriteBlock NvM NVRAM manager API for Write block NvM\_GetErrorStatus NvM NVRAM manager API for Get status

M>

M>

<span id="page-87-0"></span>**[SWS\_ComM\_00103]** ⌈ The ComM module shall use the corresponding

storing and reading non-volatile configuration data ComMNoWakeup (see

[ECUC\\_ComM\\_00569\)](#page-120-1), ComMEcuGroupClassification(see

CanSM, LinSM, FrSM, EthSM if the Parameter ComMBusType is

standardized services of the NVRAM Manager module (see [SWS\\_ComM\\_00828\)](#page-86-4) for

[ECUC\\_ComM\\_00563\)](#page-111-1), inhibition status (see [SWS\\_ComM\\_00157\)](#page-54-1) and the Inhibit

*Comment:* See [SWS\\_ComM\\_00864](#page-72-4) and [SWS\\_ComM\\_00865](#page-73-2) when configuration

For details refer to the AUTOSAR NVRAM Manager module Specification [7].

RTE

to RTE

mode to RTE

88 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

**[SWS\_ComM\_00962]**⌈ The prefix for the StateManager APIs ("<BusSm>") shall be

COMM\_BUS\_TYPE\_CAN, COMM\_BUS\_TYPE\_LIN, COMM\_BUS\_TYPE\_FR or

**[SWS\_ComM\_00957]**⌈ If ComMBusType = "COMM\_BUS\_TYPE\_CDD" the API prefix ("<BusSm>") shall be configured in the Parameter "ComMCDDBusPrefix".⌋ ()

<BusSm>\_GetCurrentComMode() from the State Manager to query the current

<BusSm>\_RequestComMode() from the State Manager to request a dedicated

When it is necessary to request a dedicated communication mode depends on the

For details of the functionality of the Bus State Manager modules refer to their

*Comment:* Those APIs can be called re-entrant, as long as different channel &

**[SWS\_ComM\_00261]** ⌈ The ComM module shall use the corresponding functions to

**[SWS\_ComM\_00266]** ⌈ The ComM module shall use the corresponding functions

*Comment*: DCM provides no functions to start/stop transmission and reception. DCM

<span id="page-88-0"></span>**8.6.1.5 AUTOSAR RTE interface provided by RTE to ComM for the SW-C**

**[SWS\_ComM\_00091]** ⌈ The ComM module shall use the corresponding function

than one user shall be done by the Communication Manager

provided by RTE to indicate modes to the users. There shall be one indication per user. Fan-out in case of a mode indication related to more

provided by DCM (see [SWS\\_ComM\\_00828\)](#page-86-4) to control the communication

ensures to control communication according the indicated Communication

synchronize the bus start-up and shutdown of the Network Management (see

For details refer to the AUTOSAR NM Interface Specification [9].⌋ ()

**8.6.1.4 AUTOSAR Diagnostic Communication Manager Module**

**[SWS\_ComM\_00963]**⌈ The Communication Manager module shall use

**[SWS\_ComM\_00958]**⌈ The Communication Manager module shall use

current status of each instance of the channel state machine (see above).

communication mode if necessary.⌋ ()

communication mode.⌋ ()

Specification [\[23\]](#page-13-1), [\[24\]](#page-13-2), [\[25\]](#page-13-3), [\[28\]](#page-13-4).

**8.6.1.3 AUTOSAR Network Management Interface**

capabilities of the DCM module.⌋ ()

For details refer to the AUTOSAR DCM Specification [11].

Module.⌋ (SRS\_ModeMgm\_09085)

Manager Module states.

controller numbers are used.

[SWS\\_ComM\\_00828\)](#page-86-4).

89 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

**[SWS\_ComM\_00663]** ⌈ If more than one channel is linked to one user request and

<span id="page-89-1"></span>**[SWS\_ComM\_00662]** ⌈ The sequence of users shall start with user 0 up to user N

*Rationale for* [SWS\\_ComM\\_00662:](#page-89-1) It shall be possible to use the port based API also

*Comment*: Within the array of ports, the ports are named alphabetically.

**[SWS\_ComM\_00778]** ⌈ The ComM module shall explicitly indicate changes in

*Comment*: There is one such port per configured user to which a SW-C is connected.

*Implementation Hint:* An implementation of the ComM module could use any of the

An implementation of the Communication Manager Module can use the "Rte\_Ports"

array of ports will reference to the port UM<nnn>. For example

For users not used by SW-Cs (e.g. the users created due to

**[ECUC\\_ComM\\_00840 :](#page-110-0)** ) no mode port will be created.

API to obtain an array of the "UMnnn" ports at run-time.

userModePorts[1] will be a handle on port UM001 \*/ userModePorts = Rte\_Ports\_ComM\_CurrentMode\_P();

The number of such userModePorts can be obtained through the call

the COMM\_USER\_LIST array.

<span id="page-89-0"></span>**8.6.1.6 Basic Software Mode Manager (BswM)**

Mode Management specification [21].

/\* Return an array of all ports that provide the interface ComM\_CurrentMode.

To signal that a user n is in a new mode, the Communication Manager Module should: userModePorts[n].Switch\_currentMode(newMode)

For details refer to the AUTOSAR RTE specification [8] and AUTOSAR Services

(consult the RTE specification for details).

the lowest mode to the user.⌋ ()

to address specific users directly.

"UMnnn".⌋ ()

the modes of the channels are different, the ComM module shall indicate

and the name of the mode ports shall be UM000, UM001, ... UM<N>.⌋ ()

modes to each individual user, to which a SW-C is connected. The ComM module shall do this by calling the right API on the RTE through the ports

normal RTE-mechanisms to signal changes in the mode to the users. Given the specific configurability of the Communication Manager Module, using the RTE "Indirect API" seems most appropriate. This works as follows

Because of the specific naming conventions chosen, the element n in this

Rte\_NPorts\_ComM\_CurrentMode\_P. This value corresponds to the size of

90 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

**[SWS\_ComM\_00861]** ⌈ The ComM module shall use the corresponding function provided by BswM to report the states of Communication Manager Module channels

This chapter defines all interfaces which are required to fulfill an optional functionality

BswM\_ComM\_CurrentPNCMode BswM Function called by ComM to indicate the current

The Communication Manager module shall use Det\_ReportError from the Default

mode of the PNC

For details refer to AUTOSAR Basic Software Mode Manager module [\[29\] .](#page-13-5)

Det\_ReportError Det Service to report development errors

 Com\_SignalIdType SignalId, const void\* SignalDataPtr

*Reentrancy:* Non Reentrant for the same signal. Reentrant for different signals.

uint8 E\_OK: service has been accepted

handling

*API function Module Description*

<span id="page-90-1"></span>Error Tracer Module to report development errors.

(see [SWS\\_ComM\\_00828\)](#page-86-4).⌋ ()

<span id="page-90-0"></span>**8.6.2 Optional Interfaces**

<span id="page-90-3"></span>**[SWS\_ComM\_00829]** ⌈

**8.6.2.1 AUTOSAR DET**

**8.6.4 AUTOSAR COM**

**[SWS\_Com\_00197]** ⌈

*Service ID[hex]:* 0x0a

*Parameters (out):* None

*Parameters (inout):*

*Return value:*

**8.6.3 Configurable Interfaces**

*Service name:* Com\_SendSignal

*Sync/Async:* Asynchronous

)

None

*Syntax:* uint8 Com\_SendSignal(

*Parameters (in):* SignalId Id of signal to be sent.

of the module.

⌋ ()

<span id="page-90-2"></span>None.

91 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

*Description:* The service Com\_SendSignal updates the signal object identified by SignalId with

SignalDataPtr Reference to the signal data to be transmitted.

COM\_SERVICE\_NOT\_AVAILABLE: corresponding I-PDU group

COM\_BUSY: in case the TP-Buffer is locked for large data types

was stopped (or service failed due to development error)

the signal referenced by the SignalDataPtr parameter.

Com\_SignalIdType SignalId,

*Reentrancy:* Non Reentrant for the same signal. Reentrant for different signals.

uint8 E\_OK: service has been accepted

*Parameters (out):* SignalDataPtr Reference to the location where the received signal data shall be

*Description:* Com\_ReceiveSignal copies the data of the signal identified by SignalId to the

Array of ComMUserIdentifier, that currently hold FULL\_COM requests for this channel.

channel\_name = {ecuc(ComM/ComMConfigSet/ComMChannel.SHORT-NAME)}

Variation channel\_name = {ecuc(ComM/ComMConfigSet/ComMChannel.SHORT-

COM\_SERVICE\_NOT\_AVAILABLE: corresponding I-PDU group

COM\_BUSY: in case the TP-Buffer is locked for large data types

was stopped (or service failed due to development error)

void\* SignalDataPtr

stored

handling

location specified by SignalDataPtr.

The size of the attribute fullComRequestors.handleArray is

⌋ (SRS\_Com\_02037)

**[SWS\_Com\_00198]** ⌈

*Service ID[hex]:* 0x0b

*Parameters (inout):*

*Return value:*

<span id="page-91-0"></span>⌋ (SRS\_Com\_02037)

**8.7 Service Interfaces**

**[SWS\_ComM\_00904]** ⌈

Comment

Variation

Data Elements

⌋ ()

IsService true

<span id="page-91-1"></span>**8.7.1 Sender-Receiver-interfaces**

<span id="page-91-2"></span>**8.7.1.1 ComM\_CurrentChannelRequest**

fullComRequestors

Name ComM\_CurrentChannelRequest\_{channel\_name}

NUM\_COMM\_USER\_PER\_CHANNEL

NAME)}

{ecuc(ComM/ComMConfigSet/ComMChannel/

ComMFullCommRequestNotificationEnabled)} == true

Type ComM\_UserHandleArrayType\_{channel\_name}

*Sync/Async:* Synchronous

*Service name:* Com\_ReceiveSignal

)

None

*Syntax:* uint8 Com\_ReceiveSignal(

*Parameters (in):* SignalId Id of signal to be received.

92 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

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

E\_NOT\_OK --

93 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

Comment A SW-C playing the role of a "Mode Manager" can use this interface to configure the

Variation {ecuc(ComM/ComMGeneral.ComMModeLimitationEnabled)} == true

Comment --

Variation --

E\_OK Operation successful

Comment

Type boolean

Variation --

Direction IN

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

E\_NOT\_OK --

by starting the communication.

0 E\_OK

1 E\_NOT\_OK

Comments returns the inhibition status of a channel

E\_NOT\_OK --

Variation {ecuc(ComM/ComMGeneral.ComMWakeupInhibitionEnabled)} == true

Comment --

Variation --

E\_OK Operation successful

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

94 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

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

E\_NOT\_OK --

E\_NOT\_OK --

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

95 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

Variation --

E\_OK Operation successful

Comments reset the "inhibited full communication request counter"

E\_OK Operation successful

E\_NOT\_OK --

E\_NOT\_OK --

E\_NOT\_OK --

<span id="page-95-0"></span>**8.7.2.4 ComM\_UserRequest**

Name ComM\_UserRequest

Communication".

0 E\_OK

1 E\_NOT\_OK

**[SWS\_ComM\_01000]** ⌈

Comments changes the ECU group classification status

Possible Errors

Possible Errors

ResetInhibitCounter

SetECUGroupClassification

Variation --

Parameters Status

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

Type ComM\_InhibitionStatusType

A SW-C that wants to explicitly direct the local Communication Manager Module of the ECU towards a certain state requires the client-server interface ComM\_UserRequest. Through this interface the SW-C can set the desired state of all communication channels that are relevant for that component to "No Communication" or "Full

96 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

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

E\_NOT\_OK --

E\_NOT\_OK --

Possible E\_OK Operation successful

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

97 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

Errors E\_NOT\_OK --

Communication Manager Module mode

E\_NOT\_OK --

ModeGroup currentMode ComMMode

Comments The SW-C requests that all communication channels it needs are in the provided

E\_OK Operation successful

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

98 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

Comment A SW-C that wants to get informed about its current Communication Manager Module

Mode requires the ModeSwitchInterface ComM\_CurrentMode.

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

**8.7.4.2 ComM\_ModeType [SWS\_ComM\_00672]** ⌈

Name ComM\_ModeType

Kind Type

from uint8

Derived

Range

⌋ ()

Variation --

**8.7.4.3 ComM\_UserHandleType**

Name ComM\_UserHandleType

Description Handle to identify a user.

**[SWS\_ComM\_00670]** ⌈

Kind Type

from uint8

Derived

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

99 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

For each user, a unique value must be defined at system generation time.

Maximum number of users is 255. Legal user IDs are in the range 0 .. 254; user ID 255

numberOfRequesters uint8 --

handleArray ComM\_UserHandleSubArrayType\_{channel\_name} --

ComMChannel.SHORT-NAME)}

Variation channel\_name = {ecuc(ComM/ComMConfigSet/

Variation channel\_name = {ecuc(ComM/ComMConfigSet/ComMChannel.SHORT-NAME)}

Size COUNT{ecuc(ComM/ComMConfigSet/ComMChannel/ComMUserPerChannel)}

Variation channel\_name = {ecuc(ComM/ComMConfigSet/ComMChannel.SHORT-NAME)}

This element contains the user handles of the users which keep the channel requested

MAX\_CHANNEL\_REQUESTERS is the maximum of the number of users requesting a

numberOfRequesters contains the number of valid user handle entries in the "handleArray" member. If no user keeps the channel requested, this is zero {LOWER-LIMIT=0, UPPER-LIMIT= MAX\_CHANNEL\_REQUESTER }

is reserved and shall have the symbolic representation

COMM\_NOT\_USED\_USER\_ID.

Name ComM\_UserHandleArrayType\_{channel\_name}

<span id="page-99-1"></span>**8.7.4.4 ComM\_UserHandleArrayType**

**8.7.4.5 ComM\_UserHandleSubArrayType**

Name ComM\_UserHandleSubArrayType\_{channel\_name}

Kind Array Element type ComM\_UserHandleType

(if any), starting in its first entries. The size of the array

Variation --

**[SWS\_ComM\_00906]** ⌈

**[SWS\_ComM\_01005]** ⌈

Elements

channel.

Name CL\_{channel\_name}

Kind Structure

Elements

Description

Description

**8.7.5 Ports**

**8.7.5.1 ComM\_CL [SWS\_ComM\_01006]** ⌈

<span id="page-99-0"></span>⌋ ()

⌋ ()

⌋ ()

100 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

Kind ProvidedPort Interface ComM\_ChannelLimitation

Description --

Type NetworkHandleType

Variation {ecuc(ComM/ComMGeneral.ComMModeLimitationEnabled)} == true

Kind ProvidedPort Interface ComM\_CurrentChannelRequest\_{channel\_name}

channel\_name = {ecuc(ComM/ComMConfigSet/ComMChannel.SHORT-NAME)}

Value {ecuc(ComM/ComMConfigSet/ComMChannel/ ComMChannelId.value)}

channel\_name = {ecuc(ComM/ComMConfigSet/ComMChannel)}

{ecuc(ComM/ComMConfigSet/ComMChannel/

ComMFullCommRequestNotificationEnabled)} == true

Kind ProvidedPort Interface ComM\_ChannelWakeup

Kind ProvidedPort Interface ComM\_ECUModeLimitation

Variation {ecuc(ComM/ComMGeneral.ComMModeLimitationEnabled)} == true

Type NetworkHandleType

Variation {ecuc(ComM/ComMGeneral.ComMWakeupInhibitionEnabled)} == true

Value {ecuc(ComM/ComMConfigSet/ComMChannel/ ComMChannelId.value)}

channel\_name = {ecuc(ComM/ComMConfigSet/ComMChannel)}

Port Defined Argument

**8.7.5.2 ComM\_CR [SWS\_ComM\_01007]** ⌈

Description --

**8.7.5.3 ComM\_CW [SWS\_ComM\_01008]** ⌈

Description --

**8.7.5.4 ComM\_modeLimitation**

**[SWS\_ComM\_01009]** ⌈

Description --

**8.7.5.5 ComM\_UM [SWS\_ComM\_01010]** ⌈

Name modeLimitation

Port Defined Argument

Value(s)

⌋ ()

⌋ ()

Name CW\_{channel\_name}

Variation

⌋ ()

Name CR\_{channel\_name}

Value(s)

⌋ ()

101 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

Name UM\_{user\_name}

Name UR\_{user\_name}

Description --

**8.7.5.6 ComM\_UR [SWS\_ComM\_01011]** ⌈

Description --

<span id="page-101-0"></span>**8.7.6 ModeDeclarationGroups**

On transition value --

Description --

Name ComMMode

Kind ModeDeclarationGroup

Category ALPHABETIC\_ORDER

Initial mode COMM\_NO\_COMMUNICATION

Port Defined Argument

**8.7.6.1 ComMMode [SWS\_ComM\_01012]** ⌈

Value(s)

⌋ ()

Modes

⌋ ()

⌋ ()

Kind ProvidedPort Interface ComM\_CurrentMode

Kind ProvidedPort Interface ComM\_UserRequest

Type ComM\_UserHandleType

Variation user\_name = {ecuc(ComM/ComMConfigSet/ComMUser.SHORT-NAME)}

Value ecuc(ComM/ComMConfigSet/ComMUser/ ComMUserIdentifier.value)}

COMM\_FULL\_COMMUNICATION --

COMM\_NO\_COMMUNICATION --

COMM\_SILENT\_COMMUNICATION --

Variation user\_name = {ecuc(ComM/ComMConfigSet/ComMUser.SHORT-NAME)}

102 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

«module» Nm

<span id="page-102-0"></span>**9 Sequence diagrams**

names.

Status: Proposed Description: Successful COMM\_FULL\_COMMUNICATION request to bus state manager and

alt NM variant [Active startup]

[Passive startup]

request to NM. Comment: - none - «module» ComM

<span id="page-102-1"></span>**9.1 Transmission and Reception start (CAN)**

=COMM\_FULL\_COMMUNICATION)

[Figure 9](#page-102-2) shows the sequence for starting transmission and reception on CAN. The

COMM\_FULL\_COMMUNICATION

COMM\_FULL\_COMMUNICATION

CanSM\_RequestComMode(...)=E\_OK

Request

Std\_ReturnType:=CanSM\_RequestComMode(NetworkHandle,ComM\_Mode:

indication

ComM\_BusSM\_ModeIndication(Channel,ComMode:

=Nm\_PassiveStartUp(NetworkHandle)

Std\_ReturnType:=Nm\_NetworkRequest(NetworkHandle)

Nm\_NetworkRequest(...)=E\_OK

Nm\_PassiveStartUp(...)=E\_OK

ComM\_Nm\_NetworkMode(Channel)

ComM\_Nm\_NetworkMode(...)

=COMM\_FULL\_COMMUNICATION)

Std\_ReturnType:

<span id="page-102-2"></span>**Figure 9: Starting transmission and reception on CAN**

behaviour is equal for LIN, FlexRay and Ethernet just with different API

103 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

AUTOSAR CP Release 4.3.1

«module» CanSM

«module» Nm

[Figure 10](#page-103-1) shows the behaviour after a wake-up indicated by the ECU State Manager

LIN, FlexRay and Ethernet just with different API names.

«module» Rte

ComM\_EcuM\_WakeUpIndication(NetworkHandleType)

ComM\_EcuM\_PNCWakeUpIndication(PNCHandleType)

Request

COMM\_FULL\_COMMUNICATION

alt NM Variant [Full/Passive]

[None/Light]

<span id="page-103-1"></span>**Figure 10: Reaction on a wake-up indicated by the ECU State Manager module**

module, or the Nm module for a CAN channel. The behaviour is equal for

«module» ComM

COMM\_NO\_COM\_NO\_PENDING\_REQUEST

COMM\_NO\_COM\_REQUEST\_PENDING

ComM\_Nm\_RestartIndication(NetworkHandleType)

ComM\_Nm\_NetworkStartIndication(NetworkHandleType)

Wait for CommunicationAllowed =

Nm\_PassiveStartUp(Std\_ReturnType, NetworkHandleType) Nm\_PassiveStartUp(...)=E\_OK ComM\_Nm\_NetworkMode(Channel) ComM\_Nm\_NetworkMode(...)

Start timer

ComMTMinFullComModeDuration

ComM\_BusSM\_ModeIndication(Channel, ComMode:=COMM\_FULL\_COMMUNICATION)

CanSM\_RequestComMode(NetworkHandle, ComM\_Mode:=COMM\_FULL\_COMMUNICATION) CanSM\_RequestComMode(...)=E\_OK

True

COMM\_FULL\_COM\_NETWORK\_REQUESTED

<span id="page-103-0"></span>**9.2 Passive Wake-up (CAN)**

«module» Dcm

«module» EcuM

alt Passive start up [ECUM Wake up indication]

[EcuM PNC Wakeup indication]

[NM restart indication]

[NM Network Start Indication]

104 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

AUTOSAR CP Release 4.3.1

«module» CanSM

<span id="page-104-0"></span>**9.3 Network shutdown (CAN)**

different API names.

[Figure 11](#page-105-0) shows the possibilities to shutdown the CAN network. It can be either

initiated if the last user releases his COMM\_FULL\_COMMUNICATION request or ComM\_LimitChannelToNoComMode(…) (see [SWS\\_ComM\\_00163\)](#page-78-2) is called. The behaviour is equal for LIN, FlexRay and Ethernet just with

105 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

«module» Rte

Release last COMM\_FULL\_COMMUNICATION request

«module» VehicleModeManager

«module» BswM

COMM\_SILENT\_COMMUNICATION

Rte\_Ports\_UserMode\_P()[n].Switch\_currentMode(RTE\_MODE\_ComModes\_SILENT\_COMMUNICATION)

CanSM\_RequestComMode(...)=E\_OK

COMM\_NO\_COMMUNICATION

CanSM\_RequestComMode(...)=E\_OK

Std\_ReturnType:=CanSM\_RequestComMode(NetworkHandle, ComM\_Mode:=COMM\_NO\_COMMUNICATION)

ComM\_BusSM\_ModeIndication(NetworkHandle, ComM\_Mode:=COMM\_NO\_COMMUNICATION) Rte\_Ports\_UserMode\_P()[n].Switch\_currentMode(RTE\_MODE\_ComModes\_NO\_COMMUNICATION)

Rte\_Ports\_UserMode\_P()[n].Switch\_currentMode

BswM\_ComM\_CurrentMode()

«module» Dcm

ComM\_GetRequestedComMode(...)=E\_OK

Std\_ReturnType:=ComM\_LimitChannelToNoComMode(Channel,

Std\_ReturnType:=CanSM\_RequestComMode(NetworkHandle, ComM\_Mode:=COMM\_SILENT\_COMMUNICATION)

Rte\_Ports\_UserMode\_P()[n].Switch\_currentMode

BswM\_ComM\_CurrentMode()

ComM\_LimitChannelToNoComMode(...)=E\_OK

Nm

[No user requests COMM\_FULL\_COMMUNICATION and no DCM ActiveDiagnostics]

Std\_ReturnType:=ComM\_RequestComMode(User, ComMode:=COMM\_NO\_COMMUNICATION)

Status:=TRUE)

SUBS\_COMM\_READY\_SLEEP

COMM\_SILENT\_COMMUNICATION()

BswM\_ComM\_CurrentMode(Network, COMM\_SILENT\_COMMUNICATION)

ComM\_Nm\_BusSleepMode(Channel) ComM\_Nm\_BusSleepMode() Switch to

Dcm\_ComM\_SilentComModeEntered(uint8) Dcm\_ComM\_SilentComModeEntered()

COMM\_NO\_COMMUNICATION()

BswM\_ComM\_CurrentMode(Network, COMM\_NO\_COMMUNICATION)

Dcm\_ComM\_NoComModeEntered(uint8) Dcm\_ComM\_NoComModeEntered()

«module» EcuM

«module» ComM

[Forcing to COMM\_NO\_COMMUNICATION state]

Std\_ReturnType:

Switch to

state()

=Nm\_NetworkRelease(NetworkHandle) Nm\_NetworkRelease(...)=E\_OK ComM\_Nm\_PrepareBusSleepMode(Channel) ComM\_Nm\_PrepareBusSleepMode(...) Switch to

alt Shutdown initiation

If EcuM - Fixed is used:

If EcuM - Flex is used:

<span id="page-105-0"></span>**Figure 11: Network shutdown (CAN)**

EcuM - Fixed need to call and check ComM\_Getstate() before an ECU shutdown

BswM should use BswM\_ComM\_RequestMode() indications to know when ECU can be shutdown

106 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

Status: Proposed. Description: Release of network for CAN. Similar sequence for LIN, FlexRay and Ethernet Comments: - none -

AUTOSAR CP Release 4.3.1

«module» CanSM

«module» Nm

<span id="page-106-0"></span>**9.4 Communication request**

«module» Dcm

alt Active start up [User request]

[Active diagnostic]

<span id="page-106-1"></span>**Figure 12: Request Communication**

ComM\_ModeType)

«module» EcuM

[Figure 12](#page-106-1) shows the possibilities to start COMM\_FULL\_COMMUNICATION on CAN. It

request or DCM indicates *ComM\_DCM\_ActiveDiagnostic* (see

«module» ComM

COMM\_NO\_COM\_NO\_PENDING\_REQUEST

COMM\_NO\_COM\_REQUEST\_PENDING

COMM\_FULL\_COM\_NETWORK\_REQUESTED

Ethernet just with different API names.

«module» Rte

ComM\_RequestComMode(Std\_ReturnType, ComM\_UserHandleType,

ComM\_DCM\_ActiveDiagnostic(NetworkHandleType)

alt NM Variant [Full]

[Passive]

[None/Light]

can be either initiated if a user requests COMM\_FULL\_COMMUNICATION

[SWS\\_ComM\\_00873](#page-83-1) ). The behaviour is equal for LIN, FlexRay and

Request

true

COMM\_FULL\_COMMUNICATION

Wait for Communication Allowed =

=COMM\_FULL\_COMMUNICATION)

Nm\_NetworkRequest(NetworkHandle)

NM\_NetworkRequest(...)=E\_OK ComM\_Nm\_NetworkMode(Channel) ComM\_Nm\_NetworkMode(...)

ComM\_Nm\_NetworkMode(Channel)

ComMTMinFullComModeDuration

Start timer

ComM\_BusSM\_ModeIndication(Channel, ComMode:

=COMM\_FULL\_COMMUNICATION)

CanSM\_RequestComMode(NetworkHandle, ComM\_Mode:

CanSM\_RequestComMode(...)=E\_OK

107 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

AUTOSAR CP Release 4.3.1

«module» CanSM

<span id="page-107-0"></span>**10 Configuration specification**

Communication Manager Module.

fundamentals.

Module.

*SWS\_BSWGeneral.*

**10.1How to read this chapter**

In general, this chapter defines configuration parameters and their clustering into

Chapter [10.2](#page-108-0) specifies the structure (containers) and the parameters of the module

<span id="page-107-1"></span>Chapter [10.3](#page-128-0) specifies published information of the Communication Manager

For details refer to the chapter 10.1 "Introduction to configuration specification" in

containers. In order to support the specification Chapter [10.1](#page-107-1) describes

108 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

<span id="page-108-0"></span>**10.2Containers and configuration parameters**

time) for correctness.⌋ (SRS\_BSW\_00167)

configuration.⌋ (SRS\_ModeMgm\_09133)

other channels shall not be affected.

ComMNmVariant = PASSIVE.⌋ ()

of bus type for each channel.⌋ ()

implementation.⌋ (SRS\_BSW\_00158)

ComM\_Cfg.h.⌋ (SRS\_BSW\_00345)

*Rationale for [SWS\\_ComM\\_00464:](#page-108-3)* Easy and clear configuration.

depends on the bus type.

PASSIVE.⌋ ()

**[SWS\_ComM\_00419]** ⌈ The ComM module pre-compile time and link time

**[SWS\_ComM\_00327]** ⌈ The ComM module configuration shall support the

possibility to assign communication-channels to users by static

<span id="page-108-1"></span>**[SWS\_ComM\_00159]** ⌈ The ComM module configuration shall support to configure

assigned to one or more channels. If the user requests a mode, all

combination with all ComMNmVariants except ComMNmVariant =

<span id="page-108-2"></span>**[SWS\_ComM\_00322]** ⌈ The ComM module configuration shall support configuration

*Rationale for [SWS\\_ComM\\_00322:](#page-108-2)* Interfaces for controlling the communication stack

<span id="page-108-3"></span>**[SWS\_ComM\_00464]** ⌈ The ComM module shall strictly separate configuration from

configuration data, shall group and export the configuration data to a static

**[SWS\_ComM\_00456]** ⌈ The ComM module pre-compile time and published

configuration interface. The name of the interface shall be

*Rationale for [SWS\\_ComM\\_00159:](#page-108-1)* In a multi channel system each user can be

**[SWS\_ComM\_00160]** ⌈ ComMUsers shall be assignable to ComMChannels in

**[SWS\_ComM\_00161]**⌈ ComMUsers shall be assignable to PNCs, which refer to ComMChannels in combination with all ComMNmVariants except

several communication channels to a user.⌋ (SRS\_ModeMgm\_09090)

channels assigned to this user, shall switch to the corresponding mode. All

configuration parameters shall be checked statically (at the latest during link

109 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

110 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

*Description* General configuration parameters of the Communication Manager.

<span id="page-109-0"></span>**10.2.1 ComM**

*Included Containers* 

ComM :EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

+container

<span id="page-109-2"></span>**Figure 13: Configuration ComM**

*SWS Item* **ECUC\_ComM\_00554 :** 

*SWS Item* **ECUC\_ComM\_00892 :**  *Name* ComM0PncVectorAvoidance

*Container Name* ComMGeneral

<span id="page-109-1"></span>**10.2.2 ComMGeneral**

*Configuration Parameters* 

+container

+module

AUTOSARParameterDefinition : EcucDefinitionCollection *(from ECUCParameterDefinitions)*

*SWS Item* **ECUC\_ComM\_00890 :** 

*Container Name Multiplicity Scope / Dependency* 

ComMGeneral :EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

ComMConfigSet :EcucParamConfContainerDef

*Module Description* Configuration of the ComM (Communications Manager) module.

ComMConfigSet 1 This container contains the configuration parameters and sub

ComMGeneral 1 General configuration parameters of the Communication Manager.

containers of the AUTOSAR ComM module.

ComMChannel : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 256

ComMPncEnabled : EcucBooleanParamDef defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+subContainer

+subContainer

+subContainer

ComMPnc : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 56

ComMUser : EcucParamConfContainerDef upperMultiplicity = 255 lowerMultiplicity = 0

*Supported Config Variants* VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

*Module Name ComM*

*Post-Build Variant Support* true

AUTOSAR CP Release 4.3.1

ComMNetworkManagement : EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

ComMUserPerChannel : EcucParamConfContainerDef upperMultiplicity = 255 lowerMultiplicity = 0

+subContainer

+subContainer

*Parent Container* ComMGeneral

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_ComM\_00555 :**  *Name* ComMDevErrorDetect

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_ComM\_00840 :**  *Name* ComMDirectUserMapping

*Type* EcucBooleanParamDef

*Multiplicity* 0..1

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

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*Description* This parameter avoids sending of 0-PNC-Vectors in case

*Link time* -- *Post-build time* --

*Description* Switches the development error detection and notification on or off.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

naming convention:

<span id="page-110-0"></span>*Link time* -- *Post-build time* --

*Description* If this parameter is set to true the configuration tool shall automatically

PNCUser\_ComMPncId, e.g. PNCUser\_13

ChannelUser\_ComMChannelId, e.g. ChannelUser\_25

create a ComMUser per ComMPnc and a ComMUser per ComMChannel. The shortName of the generated ComMUsers shall follow the following

Restriction: ComMUser, which are created due to this configuration parameter, shall not be used by SWCs (only available for BswM).

ComMPncGatewayEnabled is enabled.

<span id="page-110-1"></span>dependency: ComMPncGatewayEnabled is enabled

 true: detection and notification is enabled. false: detection and notification is disabled.

111 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*SWS Item* **ECUC\_ComM\_00563 :**  *Name* ComMEcuGroupClassification

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_ComM\_00560 :**  *Name* ComMModeLimitationEnabled

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_ComM\_00887 :**  *Name* ComMPncGatewayEnabled

*Type* EcucBooleanParamDef

*Description* Defines whether a mode inhibition affects the ECU or not.

000: No mode inhibition can be activated

001: Wake up inhibition can be enabled

*Link time* -- *Post-build time* --

dependency: Shall be stored non volatile (value must be kept during a reset) at least if Wake up inhibition is enabled/allowed. Can be changed during runtime with ComM\_SetECUGroupClassification() thus the default

<span id="page-111-2"></span>values shall be set only once (first ECU initialization).

<span id="page-111-1"></span>Examples:

*Value Configuration Class Pre-compile time* X All Variants

*Description* true if mode limitation functionality shall be enabled.

true: Enabled false: Disabled

*Value Configuration Class Pre-compile time* X All Variants

<span id="page-111-0"></span>*Link time* -- *Post-build time* --

*Description* Enables or disables support of Partial Network Gateway.

*Parent Container* ComMGeneral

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

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

112 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

False: Partial Networking Gateway is disabled True: Partial Networking Gateway is enabled

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*SWS Item* **ECUC\_ComM\_00841 :**  *Name* ComMPncPrepareSleepTimer

*Description* Time in seconds the PNC state machine shall wait in

<span id="page-112-1"></span>COMM\_PNC\_PREPARE\_SLEEP.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

FlexRay Cycle" )

<span id="page-112-0"></span>UdpNmTimeoutTime

*Description* Enables or disables support of partial networking.

*Value Configuration Class Pre-compile time* X All Variants

False: Partial Networking is disabled True: Partial Networking is enabled

<span id="page-112-2"></span>*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

dependency: #CanNm: (CanNmPnResetTime + ComMPncPrepareSleepTimer) < CanNmTimeoutTime

# FrNm: (FrNmPnResetTime + ComMPncPrepareSleepTimer) < ( (FrNmReadySleepCnt +1) \* FrNmRepetitionCycle \* "Duration of one

# UdpNm: (UdpNmPnResetTime + ComMPncPrepareSleepTimer) <

because of an active mode limitation to "No Communication" mode.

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

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* ComMGeneral

113 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

*Link time* -- *Post-build time* --

*Description* ComM shall perform a reset after entering "No Communication" mode

*Scope / Dependency* scope: local

*Parent Container* ComMGeneral

*Multiplicity* 1

*Multiplicity* 1

*Default value* 5 *Post-Build Variant Value* false

*Multiplicity* 1

*Multiplicity* 1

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

*Name* ComMWakeupInhibitionEnabled

*SWS Item* **ECUC\_ComM\_00695 :**  *Name* ComMSynchronousWakeUp

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_ComM\_00557 :** 

*Name* ComMTMinFullComModeDuration

<span id="page-113-0"></span>true: Enabled false: Disabled

*Value Configuration Class Pre-compile time* X All Variants

*Description* Minimum time duration in seconds, spent in the

*Value Configuration Class Pre-compile time* X All Variants

true: Enabled false: Disabled

*Value Configuration Class Pre-compile time* X All Variants

*Description* true if wake up inhibition functionality enabled. true: Enabled false: Disabled

*Link time* -- *Post-build time* --

<span id="page-113-1"></span>*Link time* -- *Post-build time* --

COMM\_FULL\_COMMUNICATION sub-state COMM\_FULL\_COM\_NETWORK\_REQUESTED.

*Description* Switches the possibility to read the published information with the service

ComM\_GetPublishedInformation().

<span id="page-113-2"></span>*Link time* -- *Post-build time* --

*Description* Wake up of one channel shall lead to a wake up of all channels if true.

114 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

*Type* EcucBooleanParamDef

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

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* ComMGeneral

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Multiplicity Configuration* 

*No Included Containers* 

*Post-Build Variant* 

*Class* 

115 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

max = 65 min = 0.001 defaultValue = 5

max = 255 min = 0 defaultValue = 3

defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

ComM0PncVectorAvoidance : EcucBooleanParamDef

defaultValue = false

defaultValue = false ComMTMinFullComModeDuration :

+parameter

+parameter

+parameter

ComMDevErrorDetect :EcucBooleanParamDef

ComMWakeupInhibitionEnabled : EcucBooleanParamDef

ComMModeLimitationEnabled : EcucBooleanParamDef

ComMSynchronousWakeUp : EcucBooleanParamDef

ComMVersionInfoApi :EcucBooleanParamDef

ComMGlobalNvMBlockDescriptor : EcucSymbolicNameReferenceDef

+reference +destination

ComMPncSupport :EcucBooleanParamDef

ComMPncGatewayEnabled : EcucBooleanParamDef

defaultValue = false

defaultValue = false

lowerMultiplicity = 0 upperMultiplicity = 1

defaultValue = false

defaultValue = false lowerMultiplicity = 0

defaultValue = true

defaultValue = false

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

<span id="page-115-1"></span>**Figure 14: Configuration ComMGeneral**

*SWS Item* **ECUC\_ComM\_00879 :**  *Container Name* ComMConfigSet

*SWS Item* **ECUC\_ComM\_00878 :**  *Name* ComMPncEnabled *Parent Container* ComMConfigSet

<span id="page-115-0"></span>**10.2.3 ComMConfigSet**

*Configuration Parameters* 

ComMGeneral : EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

116 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

*Description* Defines whether in this configuration set the partial networking is enabled.

*Description* This container contains the configuration parameters and sub containers of

<span id="page-115-2"></span>the AUTOSAR ComM module.

AUTOSAR CP Release 4.3.1

EcucFloatParamDef

ComMEcuGroupClassification : EcucIntegerParamDef

ComMResetAfterForcingNoComm : EcucBooleanParamDef

NvMBlockDescriptor : EcucParamConfContainerDef upperMultiplicity = 65536 lowerMultiplicity = 1 *(from Nvm)*

min = 0 max = 63 lowerMultiplicity = 0 upperMultiplicity = 1

upperMultiplicity = 1 ComMDirectUserMapping :

+parameter

+parameter

+parameter

ComMPncPrepareSleepTimer : EcucFloatParamDef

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

<span id="page-116-0"></span>**10.2.4 ComMUser**

*Configuration Parameters* 

*Multiplicity* 1

*Range* 0 .. 254 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Class* 

*Type* EcucBooleanParamDef

117 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

partition is stopped, the communication request shall be cancelled in the

to avoid a stay-awake situation of the bus due to a stopped partition.

*SWS Item* **ECUC\_ComM\_00786 :**  *Name* ComMUserEcucPartitionRef

ComM

*Type* Reference to [ EcucPartition ]

*Description* Denotes in which "EcucPartition" the requester is executed. When the

*Pre-compile time* X All Variants

ComMUserIdentifier : EcucIntegerParamDef

symbolicNameValue = true

ComMUserEcucPartitionRef : EcucReferenceDef

lowerMultiplicity = 0 upperMultiplicity = 1

> ComMUserChannel : EcucReferenceDef

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

min = 0

+reference

max = 254

*Value Configuration Class Pre-compile time* X All Variants

*Parent Container* ComMUser

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Multiplicity Configuration* 

*No Included Containers* 

ComMUser : EcucParamConfContainerDef upperMultiplicity = 255 lowerMultiplicity = 0

> ComMUserPerChannel : EcucParamConfContainerDef

<span id="page-117-1"></span>**Figure 15: Configuration ComMUser**

*SWS Item* **ECUC\_ComM\_00565 :** 

+destination

+parameter

+reference

upperMultiplicity = 255 lowerMultiplicity = 0

<span id="page-117-0"></span>**10.2.5 ComMChannel**

*Post-Build Variant* 

*Class* 

118 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

AUTOSAR CP Release 4.3.1

EcucPartition : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \* *(from EcucPartition)*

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

<span id="page-118-0"></span>communication stack.

*Description* 

*Configuration Parameters* 

*Multiplicity* 1

*Post-Build Variant Value* false

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

119 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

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

<span id="page-119-0"></span>*Link time* -- *Post-build time* --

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

networkmanagement and the bus interfaces.

True means enabled. False means disabled

*Description* Specifies the period in seconds that the MainFunction has to be triggered

Comment: ComM scheduling shall be at least as fast as the

120 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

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

<span id="page-120-1"></span>dependency: ComMModeLimitationEnabled

true: Enabled (not allowed to wake-up))

during runtime using ComM\_PreventWakeUp().

This is the default/init value of a runtime variable that can be changed

dependency: Shall be stored none volatile (value must be kept during a

channel shall be stored (in some implementation specific way) in the block

dependency: If the parameter is set to true, a valid Nvm block reference

<span id="page-120-0"></span>ComMGlobalNvmBlockDescriptor pointing to a sufficiently big Nvm block.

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

121 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

refer to a user in the system which is linked to a channel.

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

ComMNetworkManagement 1 This container contains the configuration parameters of the networkmanagement. ComMUserPerChannel 0..255 This container contains a list of identifiers that are needed to

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Multiplicity* 

*Multiplicity Configuration* 

*Configuration* 

*Included Containers* 

scope: ECU

*Container Name Multiplicity Scope / Dependency* 

reduce/optimize the configuration.⌋ ()

**[SWS\_ComM\_00690]** ⌈ Configuration parameter ComMNoCom (see

[ECUC\\_ComM\\_00571\)](#page-119-0) need not to be evaluated in case ComMModeLimitationEnabled = FALSE = Disabled (see [ECUC\\_ComM\\_00560\)](#page-111-2) thus it can be removed in that case to

*Class* 

*Value* 

*Class* 

*Scope / Dependency* 

*Post-Build Variant Value* false

122 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

ComMChannel : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 256

123 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

ComMNoWakeup : EcucBooleanParamDef defaultValue = false

ComMMainFunctionPeriod : EcucFloatParamDef

ComMChannelId : EcucIntegerParamDef symbolicNameValue = true

ComMBusType : EcucEnumerationParamDef

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

max = INF min = 0 defaultValue = 0.020

max = 255 min = 0

ComMNoCom :EcucBooleanParamDef

ComMFullCommRequestNotificationEnabled : EcucBooleanParamDef

ComMUserPerChannel : EcucParamConfContainerDef upperMultiplicity = 255 lowerMultiplicity = 0

ComMNoWakeUpInhibitionNvmStorage : EcucBooleanParamDef

> ComMNetworkManagement : EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

+subContainer

+subContainer

+parameter

<span id="page-122-0"></span>**Figure 16: Configuration ComMChannel**

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

ComMPncGatewayType : EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

defaultValue = false

defaultValue = false

AUTOSAR CP Release 4.3.1

COMM\_BUS\_TYPE\_CAN :EcucEnumerationLiteralDef

COMM\_BUS\_TYPE\_FR :EcucEnumerationLiteralDef

COMM\_BUS\_TYPE\_INTERNAL :EcucEnumerationLiteralDef

COMM\_BUS\_TYPE\_LIN :EcucEnumerationLiteralDef

COMM\_BUS\_TYPE\_ETH :EcucEnumerationLiteralDef

COMM\_BUS\_TYPE\_CDD :EcucEnumerationLiteralDef

ComMCDDBusPrefix : EcucStringParamDef lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

COMM\_GATEWAY\_TYPE\_ACTIVE : EcucEnumerationLiteralDef

COMM\_GATEWAY\_TYPE\_PASSIVE : EcucEnumerationLiteralDef

<span id="page-123-0"></span>**10.2.6 ComMNetworkManagement**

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

*SWS Item* **ECUC\_ComM\_00886 :**  *Name* ComMPncNmRequest *Parent Container* ComMNetworkManagement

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

<span id="page-123-2"></span>COMM\_BUS\_TYPE\_INTERNAL.

LIGHT No AUTOSAR NM available but

PASSIVE AUTOSAR NM running in passive mode

available.

<span id="page-123-3"></span>sub-state COMM\_FULL\_COM\_READY\_SLEEP is left.

The range shall be greater than 0.0 and less or equal to 255.0.

<span id="page-123-1"></span>dependency: Only used if ComMNmVariant is configured as ComMLight

functionality to shut down a channel.

124 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

*Description* If this parameter equals true then every time a FULL Communication is

Nm\_NetworkRequest.

*Value Configuration Class Pre-compile time* X All Variants

+parameter

+parameter

+parameter

<span id="page-124-0"></span>**Figure 17: Configuration ComMNetworkManagement**

*Link time* -- *Post-build time* --

TRUE, if ComMNmVariant is FULL.

ComMNmVariant : EcucEnumerationParamDef

ComMNmLightTimeout : EcucFloatParamDef

ComMPncNmRequest : EcucBooleanParamDef

max = 255 min = 0 defaultValue = 10 upperMultiplicity = 1 lowerMultiplicity = 0

defaultValue = FULL

*Multiplicity* 1

*No Included Containers* 

ComMNetworkManagement : EcucParamConfContainerDef

ComMChannel : EcucParamConfContainerDef

> lowerMultiplicity = 1 upperMultiplicity = 256

upperMultiplicity = 1 lowerMultiplicity = 1

+subContainer

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Type* EcucBooleanParamDef

requested due to a change in the PNC state machine to COMM\_PNC\_REQUESTED Nm shall be called using the API

dependency: It shall only be possible to set ComMPncNmRequest to

125 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

defaultValue = false

AUTOSAR CP Release 4.3.1

NONE : EcucEnumerationLiteralDef

LIGHT : EcucEnumerationLiteralDef

PASSIVE : EcucEnumerationLiteralDef

FULL : EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

126 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

ImplementationType: NetworkHandleType

<span id="page-125-0"></span>**10.2.7 ComMUserPerChannel**

*Configuration Parameters* 

*Multiplicity* 1

<span id="page-125-1"></span>*No Included Containers* 

*Configuration Parameters* 

*Multiplicity* 1

*Range* 8 .. 63 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Parent Container* ComMPnc

*Multiplicity* 1..256

*SWS Item* **ECUC\_ComM\_00880 :**  *Name* ComMChannelPerPnc

**10.2.8 ComMPnc**

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Container Name* ComMPnc

*Name* ComMPncId *Parent Container* ComMPnc

*SWS Item* **ECUC\_ComM\_00657 :**  *Container Name* ComMUserPerChannel

*SWS Item* **ECUC\_ComM\_00658 :**  *Name* ComMUserChannel *Parent Container* ComMUserPerChannel

*Type* Reference to [ ComMUser ]

*SWS Item* **ECUC\_ComM\_00843 :** 

*SWS Item* **ECUC\_ComM\_00874 :** 

(PNC).

*Description* Partial network cluster identification number.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Description* This container contains a list of identifiers that are needed to refer to a user in the system which is linked to a channel.

<span id="page-125-3"></span>ImplementationType: COMM\_UserHandleType

*Description* Reference to the ComMUser that corresponds to this channel user.

*Link time* -- *Post-build time* --

*Description* This container contains the configuration of the partial network cluster

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

<span id="page-125-2"></span>*Link time* -- *Post-build time* --

*Description* Reference to the ComMChannel that is required for this PNC.

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-POST-BUILD

*Link time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

communicate the EIRA and ERA status of this PNC.

*Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

only for documentation.

*Type* Symbolic name reference to [ EthIfSwitchPortGroup ]

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

<span id="page-126-0"></span>*Post-build time* --

*Description* Reference to the ComMUsers that correspond to this PNC.

*Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

ComMPncComSignal 0..\* Represents the PncComSignals which are used to

ImplementationType: COMM\_UserHandleType

*Description* Reference to the PortGroups that correspond to this PNC. Note: This is

*Type* Reference to [ ComMChannel ]

*Post-Build Variant* 

*Class* 

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Parent Container* ComMPnc

*Multiplicity* 0..255

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: ECU

*Parent Container* ComMPnc

*Multiplicity* 0..255

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Post-Build Variant* 

*Included Containers* 

*Class* 

*SWS Item* **ECUC\_ComM\_00876 :**  *Name* ComMUserPerPnc

*Type* Reference to [ ComMUser ]

*Container Name Multiplicity Scope / Dependency* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_ComM\_00891 :** 

*Name* ComMPncEthIfSwitchPortGroupRef

127 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

<span id="page-127-0"></span>**10.2.9 ComMPncComSignal**

*Configuration Parameters* 

*Multiplicity* 1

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

*SWS Item* **ECUC\_ComM\_00881 :**  *Container Name* ComMPncComSignal

*SWS Item* **ECUC\_ComM\_00885 :**  *Name* ComMPncComSignalDirection

*Type* EcucEnumerationParamDef

<span id="page-127-2"></span>scope: local

*SWS Item* **ECUC\_ComM\_00883 :**  *Name* ComMPncComSignalKind *Parent Container* ComMPncComSignal

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_ComM\_00884 :** 

*Parent Container* ComMPncComSignal

*Multiplicity* 0..1

*Name* ComMPncComSignalChannelRef

*Type* Reference to [ ComMChannel ]

*Range* EIRA --

*Range* RX --

*Parent Container* ComMPncComSignal

*Description* Represents the PncComSignals which are used to communicate the EIRA

<span id="page-127-1"></span>and ERA status of this PNC.

*Description* Indicates the communication direction of this PncComSignal.

TX --

*Link time* -- *Post-build time* --

ComMPncComSignalDirection equals TX.

ERA --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

ComMPncComSignalDirection equals TX.

*Pre-compile time* X All Variants

*Description* Indicates whether this PncComSignal represents EIRA or ERA PNC information.

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

This parameter ComMPncComSignalKind is optional and shall be ignored when

dependency: This parameter ComMPncComSignalKind shall be ignored when

PncComSignal shall participate in the active or passive role (via the

parameter ComMPncGatewayType of the ComMChannel).

128 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

*Description* Reference to the ComMChannel which is used to determine whether this

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

channel request information.

*Link time* -- *Post-build time* --

**[SWS\_ComM\_00418]** ⌈ The version information in the module header and source files shall be validated and consistent (e.g. by comparing the version information in the module header and source files with a pre-processor

dependency: ComMPncGatewayEnabled

*Description* Reference to the ComSignal which is used to transport the partial network

*Value Configuration Class Pre-compile time* X All Variants

*Type* Symbolic name reference to [ ComSignal ]

*Value Configuration Class Pre-compile time* X All Variants

*Post-Build Variant* 

*Class* 

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_ComM\_00882 :**  *Name* ComMPncComSignalRef *Parent Container* ComMPncComSignal

*Multiplicity Configuration* 

*Multiplicity* 1

*No Included Containers* 

*Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

<span id="page-128-0"></span>**10.3Published information**

macro).⌋ (SRS\_BSW\_00004)

129 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -

<span id="page-129-0"></span>**11 Not applicable requirements**

**[SWS\_ComM\_00499]** ⌈ These requirements are not applicable to this specification. ⌋ (SRS\_BSW\_00005, SRS\_BSW\_00009, SRS\_BSW\_00010, SRS\_BSW\_00161, SRS\_BSW\_00162, SRS\_BSW\_00164, SRS\_BSW\_00168, SRS\_BSW\_00170, SRS\_BSW\_00314, SRS\_BSW\_00325, SRS\_BSW\_00341, SRS\_BSW\_00343, SRS\_BSW\_00344, SRS\_BSW\_00353, SRS\_BSW\_00361, SRS\_BSW\_00375, SRS\_BSW\_00378, SRS\_BSW\_00398, SRS\_BSW\_00404, SRS\_BSW\_00405, SRS\_BSW\_00413, SRS\_BSW\_00416, SRS\_BSW\_00417, SRS\_BSW\_00422, SRS\_BSW\_00423, SRS\_BSW\_00424, SRS\_BSW\_00425, SRS\_BSW\_00426, SRS\_BSW\_00427, SRS\_BSW\_00428, SRS\_BSW\_00429, SRS\_BSW\_00432, SRS\_BSW\_00433, SRS\_BSW\_00437, SRS\_BSW\_00438, SRS\_BSW\_00439)

130 of 130 Document ID 079: AUTOSAR\_SWS\_COMManager - AUTOSAR confidential -