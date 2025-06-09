Introduced validation findings of

Introduced validation findings of

concept "VNSM (part1)" Removed obsolete marked requirements of concept

handling (part1/part2)" and

Introduced dedicated APIs to

Nm and set the usage of ComSignals to obsolete

"ReworkOfPNCrelatedComMandNM

"ReworkOfPNCrelatedComMandNM

"EthernetWakeOnDataLine (part1)"

synchronize the PNC status with

ComMChannelPerTxOnlyPnc to support transmission-only PNCs Set requirements to valid which relates to forward an wake up request if an PNC is actively

 Re-worked the service interfaces to support the Pn learning phase

concept

Communication Manager

Introcuded

requested

handling (part2)"

1 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

**Document Change History**

**Date Release Changed by Change Description**

**Document Title** Specification of

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R22-11

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 79

Release Management

Release Management

2022-11-24 R22-11 AUTOSAR

2021-11-25 R21-11 AUTOSAR

Added optional feature for dynamic

 Added optional handling to transfer kind of communication request (either active or passive) to lower

Extend ComM service interface

ComM\_GetCurrentComMode, to obtain the PNC state of the mapped

 Added restriction for ComM users according the assignment of

 Introduce handling of PNC coordinator if serval ComM channels have the same PNC

assignment but

Minor corrections

completely Minor corrections

Final to published

Clarification regarding

wake up inhibition

Minor corrections

Introduce "managing" and

"none."

managed and managing channels

PncGatewayTypeEnum is set to

 Enabled ComM to be used for BSW distribution (multicore use case)

Changed Document Status from

"managed" ComM channels Remove relations to EcuMfixed

communication inhibition and bus

ehternet switch ports according to ComM channel request / release Added the wake up handling in case of a ECU which is controlling a Ethernet switch and using PNCs.

Added the possiblity to switch

PNC-to-channel mapping

layers

ComMUser

**Document Change History**

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

2020-11-30 R20-11 AUTOSAR

2019-11-28 R19-11 AUTOSAR

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

Chapter added to explain partial

 Release of PNC related FULL\_COM request already upon leaving

Max. number of supported PNCs by

ComM supports VariantPostBuild

VariantPostBuildSelectable Restrictions for PNCs with ComMChannels of

ComMNmVariant "PASSIVE"

Introduced modeling of Service

Removed chapter(s) on change

ComM allows configuration of

UserData bits specified

arbitrary bus names for Bus SMs Nm Variant Passive not configurable on individual channels anymore Assignment of ComMPncId to Nm

Repair the reset after forcing

Interfaces in Chapt. 8

NO\_COM Feature

Editorial changes

documentation

network usecase Minor corrections

PNC\_REQUESTED Several clarifications Minor corrections

ComM now 56

instead of

**Document Change History**

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Administration

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2014-03-31 4.1.3 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

3 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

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

Manager (DCM)

State Manager

Legal disclaimer revised

Legal disclaimer revised

Added dependencies to new

modules Basic Software Mode Manager (BswM) and Ethernet

parameter

modified

Lower range of configuration

"ComMMainFunctionPeriod"

 Changed interaction between ComM and ECU State Manager (EcuM) Changed interaction between ComM and Diagnostic Communication

reporting

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

Administration

Administration

2011-12-22 4.0.3 AUTOSAR

2009-12-18 4.0.1 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

4 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

Bus specific error handling (e.g. bus

Initialization of Communication stack

 Restart (silent com. -> full com.) now possible even if mode limitation is

(EcuM and ComM) to indicate that a communication channel has been woken up and has gone to sleep

Control of the actual bus states

PDU group handling removed

Document meta information

Small layout adaptations made

 Channel state machine changed Sequence diagrams changed New services to upper layers Mode indication API to RTE

 New calls to other modules Usage of channel specific API

 API for NM control canged (Nm\_PassiveStartUp, Nm\_NetworkRequest, Nm\_NetworkRelease) Legal disclaimer revised Release Notes added "Advice for users" revised "Revision Information" added

off handling) removed

removed

removed

extended

active

changed

Initial Release

Changed features

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

Administration

2007-07-24 2.1.18 AUTOSAR

2007-01-24 2.1.19 AUTOSAR

2005-05-31 1.0 AUTOSAR

5 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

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

6 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

[Figure 1: Communication Manager Module context view...........................................18](#page-17-4) Figure 2: PNC State Machine [.....................................................................................36](#page-35-0) Figure 3: PNC-to-channel-mapping [............................................................................46](#page-45-1)

[Figure 5: Example for a partial network \(PN\) topology that reflect the hierarchy.......49](#page-48-0) [Figure 6: Example for a valid PN with multiple top-level PNC coordinators...............51](#page-50-1) Figure 7: ComM channel state machine [.....................................................................57](#page-56-0) **[Figure 8: User to Partial network and channel Mapping Use Cases](#page-70-1)**...................71 [Figure 9: ARPackage of the Communication Manager Module](#page-81-1) .................................82

[Figure 12: Interaction between BswM and the ComM module...................................86](#page-85-1) [Figure 13: Starting transmission and reception on CAN](#page-148-2) ..........................................149

Figure 15: Network shutdown (CAN) [........................................................................152](#page-151-0) Figure 16: Request Communication [.........................................................................153](#page-152-1)

[Figure 19: Configuration ComM................................................................................161](#page-160-1) [Figure 20: Configuration ComMGeneral...................................................................171](#page-170-1) Figure 21: Configuration ComMUser [........................................................................174](#page-173-0) Figure 22: Configuration ComMChannel [..................................................................183](#page-182-0) [Figure 23: Configuration ComMNetworkManagement](#page-185-0) .............................................186 [Figure 24: Configuration ComMUserPerChannel and ComUserPerPNC](#page-187-1) ................188 [Figure 25: Configuration ComMPnc..........................................................................192](#page-191-1)

[Figure 17: Request for a synchronized PNC shutdown in the role of a top-level](#page-155-0) 

[Figure 18: Request to forward a synchronized PNC shutdown in the role of an](#page-157-0) 

(see Node2) [................................................................................................48](#page-47-0)

[Module.........................................................................................................83](#page-82-0)

[Module and reads out current communication state](#page-83-0) ..................................84

[module.......................................................................................................150](#page-149-1)

[PNC coordinator \(TLPC\)...........................................................................156](#page-155-0)

intermediate PNC coordinator [..................................................................158](#page-157-0)

[Figure 4: Example for a PNC gateway with not coordinated ComMChannels](#page-47-0) 

[Figure 10: SW-C requests state changes to the Communication Manager](#page-82-0) 

[Figure 14: Reaction on a wake-up indicated by the ECU State Manager](#page-149-1) 

[Figure 11: SW-C requires state changes within the Communication Manager](#page-83-0) 

**List of Figures**

10 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

<span id="page-10-0"></span>**1 Introduction and functional overview**

coordinates the bus communication access requests.

to wake up the bus with a so called wake-up pattern.

a channel state machine for every channel.

the corresponding Bus State Manager module.

requested Communication Mode.

structured physical busses and networks

Communication' mode (see Section [7.4.1.2](#page-75-0) for details).

The purpose of the ComM module is:

on/off.

up the communication bus.

simplified network management handling.

The Communication Manager Module (COM Manager, ComM) is a component of the Basic Software (BSW). It is a Resource Manager, which encapsulates the control of the underlying communication services. The ComM module controls basic software modules relating to communication and not software components or runnable entities. The ComM module collects the bus communication access requests from communication requestors (see definition of term "User" in Chapter [2\)](#page-11-0) and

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

Further, the PNC extension allows users to request and keep awake a logical group of ECUs all over the network, a so-called "partial network cluster". The "PNC gateway" allows to span these (logical) network clusters over different, hierarchically

receiving of signals) of multiple independent software components on one ECU.

11 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

<span id="page-11-0"></span>**2 Acronyms and definitions**

Description:

BswM Basic Software Mode Manager ComM Communication Manager

EcuM ECU State Manager module I-PDU Information Protocol Data Unit

DCM Diagnostic Communication Manager

OA TC10 Open Alliance TC10 specification (see [33])

is has one corresponding ERA

purpose

IRA Internal Request Array. This is a bit vector which contains the aggregated internal PNC requests per channel. (see also chapter [8.6.2](#page-131-0) "Nm\_UpdateIRA")

ERAn All External Request Arrays which are available in ComM, i.e. "n" ComMChannels

Application signal scheduling Sending of application signals according to the VMM. Scheduling of

Bus sleep No activity required on the communication bus (e.g. CAN bus sleep).

COM Inhibition status Defines whether full communication, silent communication or wake-

external PNC requests. Each ComMChannel which has a ComMGatewayType set

were ComMGatewayType is set, result in "n" External Request Arrays in ComM

PDUs is performed by the FlexRay Interface module.

"full communication" = COMM\_FULL\_COMMUNICATION "no communication" = COMM\_NO\_COMMUNICATION

diagnostic module and the FlexRay Interface module.

"silent communication" = COMM\_SILENT\_COMMUNICATION

*user. Internal mode for synchronizing network at shutdown*

*Note:* COMM\_SILENT\_COMMUNICATION *can not be requested by a* 

performed by the diagnostic module, scheduling of LIN diagnostic PDUs is performed by the diagnostic module and the LIN interface and scheduling of FlexRay diagnostic PDUs is performed by the

The DCM module indicates an active diagnostic session. DCM need "full communication" = COMM\_FULL\_COMMUNICATION for diagnostic

CAN application signals is performed by the Communication Module, scheduling of LIN application I-PDUs (a PDU containing signals) is performed by the LIN interface and scheduling of FlexRay application

Bus communication messages are all messages that are sent on the communication bus. This can be either a diagnostic message or an

EIRA External and Internal Request Array. This is a bit vector which contains the

ERA External Request Array. This is a bit vector which contains the aggregated

aggregated external and internal PNC requests

Active wake-up Wake-up caused by the hosting ECU e.g. by a sensor.

application message.

up is allowed or not.

ECU shut down See ECU State Manager specification [6].

Communication Channel The medium used to convey information from a sender (or transmitter) to a receiver. Communication Mode Mode determining which kind of communication are allowed:

BSW Basic Software

Det Default Error Tracer

NM Network Management PDU Protocol Data Unit SW-C Software Component VMM Vehicle Message Matrix

**Term:** Description:

DCM\_ActiveDiagnostic

Bus communication

messages

indication

**Abbreviation / Acronym:**

12 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

Fan-out Same message/indication are sent to multiple destinations/receivers

Diagnostic PDU scheduling Sending of diagnostic PDUs. Scheduling of CAN diagnostic PDUs is

A separately developed software component performing a coherent set of functions with a minimum amount of interfaces to other software applications on an ECU. This can be e.g. a basic software

within the internal context of the ComM) for making a default request

Communication Manager Module. A user may be the BswM, a runnable entity, a SW-C or a group of SW-Cs, which act as a single unit towards the ECU State Manager module and the Communication

channel by ECUC parameter ComMManageReference (see

parameter ComMManageReference (see [ECUC\\_ComM\\_00893\)](#page-181-0).

component or an application software component.

Passive wake-up Wake-up by another ECU and propagated (e.g. by bus or wake-upline) to the ECU currently in focus. System User An administration functionality (a specific "user", which is generated

and for overriding the user requests. User Concept for requestors of the ECU State Manager module and of the

User Request A User can request different Communication Modes from ComM Managed channel A ComM channel that is referenced exclusively from one other

Managing channel A ComM channel that references 1..n other channels by ECUC

Manager Module.

[ECUC\\_ComM\\_00893\)](#page-181-0).

Independent software

component

13 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

<span id="page-13-0"></span>**3 Related documentation**

<span id="page-13-1"></span>**3.1 Input documents**

[1] List of Basic Software Modules AUTOSAR\_TR\_BSWModuleList.pdf

[2] Layered Software Architecture

AUTOSAR\_SRS\_BSWGeneral.pdf

[4] Requirements on Mode Management AUTOSAR\_SRS\_ModeManagement.pdf

[5] Specification of ECU Configuration AUTOSAR\_TPS\_ECUConfiguration.pdf

[6] Specification of ECU State Manager AUTOSAR\_SWS\_ECUStateManager.pdf

[7] Specification of NVRAM Manager AUTOSAR\_SWS\_NVRAMManager.pdf

[8] Specification of RTE Software

[12] Specification of LIN Interface AUTOSAR\_SWS\_LINInterface.pdf

[13] Specification of FlexRay Interface AUTOSAR\_SWS\_FlexRayInterface.pdf

[14] Specification of Default Error Tracer AUTOSAR\_SWS\_DefaultErrorTracer.pdf

[17] Specification of CAN Interface AUTOSAR\_SWS\_CANInterface.pdf

[16] Specification of CAN Transceiver Driver AUTOSAR\_SWS\_CANTransceiverDriver.pdf

AUTOSAR\_SWS\_RTE.pdf

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

[3] General Requirements on Basic Software Modules

[9] Specification of Generic Network Management Interface

[11] Specification of Diagnostic Communication Manager AUTOSAR\_SWS\_DiagnosticCommunicationManager.pdf

AUTOSAR\_SWS\_NetworkManagementInterface.pdf

14 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

[18] Specification of FlexRay Transceiver Driver AUTOSAR\_SWS\_FlexRayTransceiver.pdf

[21] Specification of System Services Mode Management AUTOSAR\_SystemServices\_ModeManagement.pdf

[19] Specification of PDU Router AUTOSAR\_SWS\_PDURouter.pdf

AUTOSAR\_SWS\_IPDUM.pdf

[20] Requirements on IPDU Multiplexer

[22] Specification of C Implementation Rules AUTOSAR\_Tr\_CImplementationRules.pdf

<span id="page-14-0"></span>[23] Specification of LIN State Manager AUTOSAR\_SWS\_LINStateManager.pdf

<span id="page-14-1"></span>[24] Specification of CAN State Manager AUTOSAR\_SWS\_CANStateManager.pdf

[27] Glossary,

AUTOSAR\_TR\_Glossary.pdf

<span id="page-14-2"></span>[25] Specification of FlexRay State Manager AUTOSAR\_SWS\_FlexRayStateManager.pdf

<span id="page-14-3"></span>[28] Specification of Ethernet State Manager AUTOSAR\_SWS\_EthernetStateManager.pdf

AUTOSAR\_SWS\_BSWModeManager.pdf

AUTOSAR\_SWS\_BSWGeneral.pdf

[31] Specification of System Template AUTOSAR\_TPS\_SystemTemplate

AUTOSAR\_EXP\_BSWDistributionGuide

AUTOSAR\_EXP\_ModeManagementGuide

[32] Specification of Guide to BSW Distribution

[33] Specification of Guide to Mode Management

<span id="page-14-4"></span>[29] Specification of Basic Software Mode Manager

[30] General Specification of Basic Software Modules

[26] Basic Software Module Description Template, AUTOSAR\_TPS\_BSWModuleDescriptionTemplate.pdf

15 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

<span id="page-15-0"></span>**3.2 Related standards and norms**

<span id="page-15-1"></span>**3.3 Related specification**

<http://www.opensig.org/Automotive-Ethernet-Specifications/>

BSW General), which is also valid for COM Manager.

required specification for COM Manager.

[34] OPEN ALIANCE Sleep/Wake-up Specification Version 2.0 (Rel Feb 21, 2017),

AUTOSAR provides a General Specification on Basic Software modules [30] (SWS

Thus, the specification SWS BSW General shall be considered as additional and

16 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

<span id="page-16-0"></span>**4 Constraints and assumptions**

**4.2 Applicability to car domains**

<span id="page-16-1"></span>**4.1 Limitations**

<span id="page-16-2"></span>No limitations.

No restrictions.

17 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

<span id="page-17-0"></span>**5 Dependencies to other modules**

dependencies to other modules is shown in [Figure 1:](#page-17-4)

«module» Rte

Rte

«realize»

ComM\_Types

«module» SchM

«use»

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

«realize»

«use» «realize»

«use» «use»

«module» Det

«module» CanSM

<span id="page-17-2"></span>**5.2 AUTOSAR Runtime Environment (RTE)**

<span id="page-17-3"></span>ComM to the users (for details refer to [8]).

**5.3 ECU State Manager (EcuM)**

CanSM\_ComM

«realize»

A context view which shows the Communication Manager Module and the

«module» Dcm

Dcm\_ComM

«mandatory»

ComM\_Dcm

«mandatory»

«realize»

«realize» «mandatory»

ComM\_BusSM\_ModeIndication

«mandatory»

**Figure 1: Communication Manager Module context view**

<span id="page-17-4"></span>The Communication Manager Module requests the communication capabilities,

Every user can request a Communication Mode. The RTE propagates the user request to the ComM module and the Communication Mode indications from the

EcuM is responsible to validate wake-up events and send an indication to ComM if a

Communication allowed and shutdown of ECU is handled by EcuM together with

«realize»

«module» LinSM

LinSm

«use»

«mandatory» «realize»

<span id="page-17-1"></span>requested from the users, from the Bus State Manager modules.

«module» NvM

NvM\_WriteBlock

«realize»

«module» Com

NvM\_ReadBlock

«mandatory»

«realize»

«module» Nm

Nm

«realize»

18 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

AUTOSAR CP R22-11

ComM\_EcuM

«use»

«realize»

«use»

BswM\_RequestMode

«realize»

«module» BswM

<span id="page-18-0"></span>**5.4 Basic Software Mode Manager (BswM)**

lists of BswM to be able to request ComM modes via BswM.

state changes to the BswM.⌋(SRS\_ModeMgm\_09251)

Management.

NVRAM.

<span id="page-18-3"></span>Modes.

**5.7 LIN State Manager**

the Communication Mode to a bus state.

**5.5 NVRAM Manager**

The BswM realizes two functionalities Mode Arbitration and Mode Control to allow the application of an Application Mode Management and a Vehicle Mode

The BswM propagates user requests to the ComM module, if configured in the action

The BswM controls the PDU Groups in the AUTOSAR Communication Module

[**SWS\_ComM\_00976**] ⌈ComM indicates all channel main state changes and all PNC

<span id="page-18-1"></span>If EcuM-Flex is used, BswM will indicate to ComM if communication is allowed or not.

The ComM module uses the NVRAM Manager to store and read non-volatile data.

*Comment:* The NVRAM Manager must be initialized after a power up or reset of the

The DCM performs the scheduling of diagnostic PDUs. The DCM acts as a user by requesting Communication Mode COMM\_FULL\_COMMUNICATION via a "DCM\_ActiveDiagnostic" indication if diagnostics shall be performed. The DCM does not provide an API to start/stop sending and receiving but guarantees that the communication capabilities are according to the ComM module Communication

The LIN State Manager controls the actual states of the LIN bus that correspond to a Communication Mode of the ComM module. The ComM module requests a Communication Mode from the LIN State Manager and the LIN State Manager maps

ECU. It must be initialized before ComM, as when ComM is initialized, ComM assumes that NVRAM is ready to be used, and that it can read back non-volatile configuration data. When ComM is de-initialized, it writes non-volatile data to

(COM), if the call of Com\_IpduGroupControl is configured in the action list.

For details on initial values of the NVRAM data refer to Chapter [10.](#page-158-0)

<span id="page-18-2"></span>**5.6 Diagnostic Communication Manager (DCM)**

19 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

The CAN State Manager controls the actual states of the CAN bus that correspond to a Communication Mode of the ComM module. The ComM module requests a Communication Mode from the CAN State Manager and the CAN State Manager

The FlexRay State Manager controls the actual states of the FlexRay bus that correspond to a Communication Mode of the ComM module. The ComM module requests a Communication Mode from the FlexRay State Manager and the FlexRay

The Ethernet State Manager controls the actual states of the Ethernet bus that correspond to a Communication Mode of the ComM module. The ComM module requests a Communication Mode from the Ethernet State Manager and the Ethernet

The ComM module uses the NM to synchronize the control of communication capabilities across the network (synchronous start-up and shutdown). Additionally the status information about PNCs is exchanges via dedicated APIs between ComM and

The DET provides services for reporting development, runtime, and transient errors.

<span id="page-19-0"></span>**5.8 CAN State Manager**

**5.9 FlexRay State Manager**

**5.10Ethernet State Manager**

**5.11Network Management (NM)**

**5.12Default Error Tracer (DET)**

<span id="page-19-4"></span>Nm.

(see Section [7.9\)](#page-79-0)

<span id="page-19-1"></span>maps the Communication Mode to a bus state.

<span id="page-19-2"></span>State Manager maps the Communication Mode to a bus state.

<span id="page-19-3"></span>State Manager maps the Communication Mode to a bus state.

20 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

<span id="page-20-0"></span>**6 Requirements traceability**

SRS\_BSW\_00004 All Basic SW Modules

SRS\_BSW\_00005 Modules of the \mu C

SRS\_BSW\_00009 All Basic SW Modules

SRS\_BSW\_00010 The memory

SRS\_BSW\_00101 The Basic Software

SRS\_BSW\_00161 The AUTOSAR Basic

SRS\_BSW\_00162 The AUTOSAR Basic

SRS\_BSW\_00164 The Implementation of

SRS\_BSW\_00167 All AUTOSAR Basic

SRS\_BSW\_00168 SW components shall

layer

checks

**Requirement Description Satisfied by**

SWS\_ComM\_00418

SWS\_ComM\_NA\_00499

SWS\_ComM\_NA\_00499

SWS\_ComM\_NA\_00499

SWS\_ComM\_00146

SWS\_ComM\_NA\_00499

SWS\_ComM\_NA\_00499

SWS\_ComM\_NA\_00499

SWS\_ComM\_00419

SWS\_ComM\_NA\_00499

shall perform a preprocessor check of the versions of all imported

Abstraction Layer (MCAL) may not have hard coded horizontal

shall be documented according to a common

consumption of all Basic SW Modules shall be documented for a defined configuration for all supported platforms.

Module shall be able to initialize variables and hardware in a separate initialization function

Software shall provide a

abstraction layer which provides a standardized interface to higher software layers

Software shall provide a hardware abstraction

Software Modules shall provide configuration rules and constraints to enable plausibility

be tested by a function

microcontroller

interrupt service routines shall be done by the Operating System, complex drivers or modules

include files

interfaces

standard.

21 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

SWS\_ComM\_NA\_00499

SWS\_ComM\_NA\_00499

SWS\_ComM\_00234

SWS\_ComM\_NA\_00499

SWS\_ComM\_00234

SWS\_ComM\_91027

SWS\_ComM\_00147

SWS\_ComM\_00234

SWS\_ComM\_00459

SWS\_ComM\_NA\_00499

SWS\_ComM\_NA\_00499

SWS\_ComM\_NA\_00499

defined in a common API in the Basis-SW

Components shall provide information about their dependency from faults, signal qualities, driver demands

modules shall separate the interrupt frame definition from the service routine

Software Modules shall check passed API parameters for validity

service routines and functions that are running in interrupt context shall be kept

Modules shall strictly separate error and status information

be able to shutdown

development errors

shall contains all needed informations

specification and configuration of Basic SW modules shall be preferably in physical

support link-time configuration

time unit

create an AUTOSAR ECU out of modules provided as source code and modules provided as object code, even mixed

SRS\_BSW\_00170 The AUTOSAR SW

SRS\_BSW\_00314 All internal driver

SRS\_BSW\_00323 All AUTOSAR Basic

SRS\_BSW\_00325 The runtime of interrupt

SRS\_BSW\_00327 Error values naming

SRS\_BSW\_00331 All Basic Software

SRS\_BSW\_00337 Classification of

SRS\_BSW\_00336 Basic SW module shall

SRS\_BSW\_00341 Module documentation

SRS\_BSW\_00342 It shall be possible to

SRS\_BSW\_00343 The unit of time for

SRS\_BSW\_00344 BSW Modules shall

short

convention

22 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

SWS\_ComM\_00820

SWS\_ComM\_NA\_00499

SWS\_ComM\_00820

SWS\_ComM\_00146

SWS\_ComM\_91027

SWS\_ComM\_00429

SWS\_ComM\_NA\_00499

SWS\_ComM\_NA\_00499

SWS\_ComM\_91027

SWS\_ComM\_00234

SWS\_ComM\_00234

SWS\_ComM\_NA\_00499

SWS\_ComM\_NA\_00499

SRS\_BSW\_00348 All AUTOSAR standard

SRS\_BSW\_00353 All integer type

SRS\_BSW\_00357 For success/failure of

SRS\_BSW\_00358 The return type of init()

SRS\_BSW\_00369 All AUTOSAR Basic

SRS\_BSW\_00373 The main processing

SRS\_BSW\_00375 Basic Software Modules

SRS\_BSW\_00378 AUTOSAR shall provide

SRS\_BSW\_00386 The BSW shall specify

SRS\_BSW\_00377 A Basic Software

SRS\_BSW\_00385 List possible error

SRS\_BSW\_00398 The link-time

reasons

types and constants shall be placed and organized in a standard

definitions of target and compiler specific scope shall be placed and organized in a single

an API call a standard return type shall be

functions implemented by AUTOSAR Basic Software Modules shall

Software Modules shall not return specific development error codes via the API

function of each AUTOSAR Basic Software Module shall be named according the defined convention

shall report wake-up

Module can return a module specific types

the configuration and conditions for detecting

achieved on object code basis in the stage after compiling and before

a boolean type

notifications

an error

linking

SRS\_BSW\_00404 BSW Modules shall

configuration is

support post-build

type header file

type header

defined

be void

23 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

SWS\_ComM\_00242, SWS\_ComM\_00612,

SWS\_ComM\_NA\_00499

SWS\_ComM\_00858

SWS\_ComM\_00370

SWS\_ComM\_NA\_00499

SWS\_ComM\_00146

SWS\_ComM\_NA\_00499

SWS\_ComM\_NA\_00499

SWS\_ComM\_NA\_00499

SWS\_ComM\_NA\_00499

SWS\_ComM\_NA\_00499

SWS\_ComM\_NA\_00499

SWS\_ComM\_NA\_00499

configuration

support multiple configuration sets

denoting if a BSW module is initialized shall be initialized with value 0 before any APIs of the BSW module is

provide a function to read out the version information of a dedicated module implementation

accessing of the instances of BSW modules shall be done

a pointer to a

operational.

configuration structure as single parameter

modules to be initialized shall be configurable

part of the SW-C shall report error events only after the Dem is fully

error status information is done within the Dem

AUTOSAR interfaces shall be describable with the means of the SW-C Template

processing functions shall not be allowed to enter a wait state

description template shall provide means to model the defined trigger conditions of schedulable objects

ensure data consistency

SRS\_BSW\_00405 BSW Modules shall

SRS\_BSW\_00406 A static status variable

called

SRS\_BSW\_00407 Each BSW module shall

SRS\_BSW\_00414 Init functions shall have

SRS\_BSW\_00413 An index-based

SRS\_BSW\_00416 The sequence of

SRS\_BSW\_00417 Software which is not

SRS\_BSW\_00422 Pre-de-bouncing of

SRS\_BSW\_00423 BSW modules with

SRS\_BSW\_00424 BSW module main

SRS\_BSW\_00425 The BSW module

SRS\_BSW\_00426 BSW Modules shall

24 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

SWS\_ComM\_NA\_00499

SWS\_ComM\_NA\_00499

SWS\_ComM\_NA\_00499

SWS\_ComM\_NA\_00499

SWS\_ComM\_NA\_00499

SWS\_ComM\_NA\_00499

SWS\_ComM\_NA\_00499

SWS\_ComM\_NA\_00499

SWS\_ComM\_01059

SWS\_ComM\_00863, SWS\_ComM\_91027

SWS\_ComM\_01019, SWS\_ComM\_01020,

SWS\_ComM\_00869, SWS\_ComM\_00870, SWS\_ComM\_00929, SWS\_ComM\_01069, SWS\_ComM\_01071, SWS\_ComM\_01086

SWS\_ComM\_00066, SWS\_ComM\_00215, SWS\_ComM\_00303, SWS\_ComM\_00355, SWS\_ComM\_00740, SWS\_ComM\_00744, SWS\_ComM\_00745, SWS\_ComM\_00752, SWS\_ComM\_00800, SWS\_ComM\_00801,

of data which is shared between BSW modules

documented in the BSW module description

defined and

state if its main processing function(s) has to be executed in a specific order or sequence

template

restricted

separate main

functions are only allowed to be called from task bodies provided by the BSW

Scheduler

processing functions for read/receive and write/transmit data path

provide the possibility to define RAM segments which are not to be initialized during startup

be defined in a structure

concurrently execute a service offered by a BSW module in different

Manager shall initiate the wake-up and keep awake physical channels

limit communication modes independently for each physical

to handle interrupts

type, macro and

function

partitions

channel

SRS\_BSW\_00427 ISR functions shall be

SRS\_BSW\_00428 A BSW module shall

SRS\_BSW\_00429 Access to OS is

SRS\_BSW\_00433 Main processing

SRS\_BSW\_00437 Memory mapping shall

SRS\_BSW\_00438 Configuration data shall

SRS\_BSW\_00439 Enable BSW modules

SRS\_BSW\_00441 Naming convention for

SRS\_BSW\_00459 It shall be possible to

SRS\_ModeMgm\_00049 The Communication

SRS\_ModeMgm\_09071 It shall be possible to

SRS\_BSW\_00432 Modules should have

25 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

SWS\_ComM\_00582, SWS\_ComM\_00686, SWS\_ComM\_00736, SWS\_ComM\_00744, SWS\_ComM\_00745, SWS\_ComM\_00848

SWS\_ComM\_00051, SWS\_ComM\_00744,

SWS\_ComM\_00485, SWS\_ComM\_00845, SWS\_ComM\_00846, SWS\_ComM\_00866, SWS\_ComM\_00867, SWS\_ComM\_00868, SWS\_ComM\_00879, SWS\_ComM\_00880, SWS\_ComM\_00881, SWS\_ComM\_00897

SWS\_ComM\_00083, SWS\_ComM\_00734, SWS\_ComM\_00744, SWS\_ComM\_00745

SWS\_ComM\_00091, SWS\_ComM\_00472, SWS\_ComM\_00663, SWS\_ComM\_00733, SWS\_ComM\_00778, SWS\_ComM\_00847

SWS\_ComM\_00893, SWS\_ComM\_00894

SWS\_ComM\_00157, SWS\_ComM\_00302, SWS\_ComM\_00747, SWS\_ComM\_00799

SWS\_ComM\_00662, SWS\_ComM\_00795, SWS\_ComM\_00796, SWS\_ComM\_00798, SWS\_ComM\_00995, SWS\_ComM\_01025

SWS\_ComM\_00288, SWS\_ComM\_00599, SWS\_ComM\_00602, SWS\_ComM\_00667

SWS\_ComM\_00995

SWS\_ComM\_00842

SWS\_ComM\_00745

SWS\_ComM\_00110

SRS\_ModeMgm\_09078 The Communication

SRS\_ModeMgm\_09080 Each physical channel

SRS\_ModeMgm\_09081 The Communication

SRS\_ModeMgm\_09083 The Communication

SRS\_ModeMgm\_09084 The Communication

SRS\_ModeMgm\_09085 The Communication

SRS\_ModeMgm\_09087 The Minimum duration

SRS\_ModeMgm\_09089 The Communication

SRS\_ModeMgm\_09090 Relationship between

SRS\_ModeMgm\_09132 It shall be possible to

SRS\_ModeMgm\_09133 It shall be possible to

channel

mode

changes

Manager shall coordinate multiple communication requests

independent

shall be controlled by an

communication mode

Manager shall provide an API allowing collecting communication requests

Manager shall support two communication modes for each physical

Manager shall provide an API which allows application to query the current communication

Manager shall provide an indication of communication mode

of communication request after wakeup shall be configurable

Manager shall be able to prevent waking up physical channels

users and physical channels shall be configurable at pre compile time

assign Network Management to physical channels

assign physical channels to the Communication

Manager

26 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

SWS\_ComM\_00079, SWS\_ComM\_00374, SWS\_ComM\_00744, SWS\_ComM\_00745, SWS\_ComM\_01022, SWS\_ComM\_01023,

SWS\_ComM\_00138, SWS\_ComM\_00140, SWS\_ComM\_00141, SWS\_ComM\_00142, SWS\_ComM\_00625, SWS\_ComM\_00803,

SWS\_ComM\_00108, SWS\_ComM\_00143, SWS\_ComM\_00224, SWS\_ComM\_00802

SWS\_ComM\_00124, SWS\_ComM\_00156, SWS\_ComM\_00163, SWS\_ComM\_00744,

SWS\_ComM\_00664, SWS\_ComM\_00744,

SWS\_ComM\_00176, SWS\_ComM\_00744,

SWS\_ComM\_00825, SWS\_ComM\_00827, SWS\_ComM\_00910, SWS\_ComM\_00911, SWS\_ComM\_00926, SWS\_ComM\_00953, SWS\_ComM\_00979, SWS\_ComM\_00980, SWS\_ComM\_00982, SWS\_ComM\_00987

SWS\_ComM\_00151, SWS\_ComM\_00500, SWS\_ComM\_00827, SWS\_ComM\_00877, SWS\_ComM\_00932, SWS\_ComM\_00948, SWS\_ComM\_00972, SWS\_ComM\_00991, SWS\_ComM\_01025, SWS\_ComM\_01075,

SWS\_ComM\_00907, SWS\_ComM\_00909, SWS\_ComM\_00920, SWS\_ComM\_00924, SWS\_ComM\_00978, SWS\_ComM\_01087

SWS\_ComM\_00694, SWS\_ComM\_00940, SWS\_ComM\_01014, SWS\_ComM\_01015, SWS\_ComM\_01060, SWS\_ComM\_01061, SWS\_ComM\_01062, SWS\_ComM\_01065, SWS\_ComM\_01068, SWS\_ComM\_01072, SWS\_ComM\_01085, SWS\_ComM\_01087, SWS\_ComM\_01088, SWS\_ComM\_01089, SWS\_ComM\_91028, SWS\_ComM\_91029

SWS\_ComM\_01024

SWS\_ComM\_00962

SWS\_ComM\_00745

SWS\_ComM\_00745

SWS\_ComM\_00745

SWS\_ComM\_00957

SWS\_ComM\_01087

SRS\_ModeMgm\_09149 The Communication

SRS\_ModeMgm\_09155 The Communication

SRS\_ModeMgm\_09156 It shall be provided an

SRS\_ModeMgm\_09157 It shall be possible to

SRS\_ModeMgm\_09168 The Communication

SRS\_ModeMgm\_09172 It shall be possible to

SRS\_ModeMgm\_09207 ComM shall allow for

SRS\_ModeMgm\_09243 The Communication

SRS\_ModeMgm\_09246 The communication

SRS\_ModeMgm\_09247 For each configured

SRS\_ModeMgm\_09248 it shall be possible to

PNCs

instantiated

Manager shall provide an API for querying the

communication mode

API to retrieve the number of inhibited "Full Communication" mode

communication mode limitation, independently for each physical

Manager shall support

evaluate the current communication mode

additional bus specific state managers

Manager shall be able to handle the Partial Networks on Flexray, CAN and Ethernet

manager shall arbitrate and coordinate requests from users on physical channel and users on

PNC an independent state machine shall be

distinguish between internal and external PNC activation requests

users that are connected to no physical channel

requests

revoke a

channel

Manager shall provide a counter for inhibited communication requests

requested

27 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

SWS\_ComM\_01060, SWS\_ComM\_01061, SWS\_ComM\_01062, SWS\_ComM\_01079, SWS\_ComM\_01080, SWS\_ComM\_01081, SWS\_ComM\_01085, SWS\_ComM\_01092, SWS\_ComM\_01093, SWS\_ComM\_91028,

SWS\_ComM\_00908, SWS\_ComM\_00976

SWS\_ComM\_01073, SWS\_ComM\_01074, SWS\_ComM\_01076, SWS\_ComM\_01077, SWS\_ComM\_01078, SWS\_ComM\_01079, SWS\_ComM\_01080, SWS\_ComM\_01081,

SWS\_ComM\_01034, SWS\_ComM\_01037, SWS\_ComM\_01041, SWS\_ComM\_01044, SWS\_ComM\_01047, SWS\_ComM\_01091

SWS\_ComM\_01035, SWS\_ComM\_01036, SWS\_ComM\_01038, SWS\_ComM\_01039, SWS\_ComM\_01040, SWS\_ComM\_01042, SWS\_ComM\_01043, SWS\_ComM\_91013, SWS\_ComM\_91015, SWS\_ComM\_91017, SWS\_ComM\_91102, SWS\_ComM\_91107

SWS\_ComM\_01026, SWS\_ComM\_01045, SWS\_ComM\_01046, SWS\_ComM\_01048, SWS\_ComM\_01049, SWS\_ComM\_01058,

SWS\_ComM\_01028, SWS\_ComM\_01090, SWS\_ComM\_01093, SWS\_ComM\_91026

SWS\_ComM\_01029, SWS\_ComM\_91024

SWS\_ComM\_01083

SWS\_ComM\_91029

SWS\_ComM\_01084

SWS\_ComM\_01066

SWS\_ComM\_91019

SWS\_ComM\_01092

SWS\_ComM\_91021

SRS\_ModeMgm\_09249 PNC gateway and

SRS\_ModeMgm\_09250 PNC activation requests

SRS\_ModeMgm\_09251 PNC communication

SRS\_ModeMgm\_09257 ComM shall forward

SRS\_ModeMgm\_09258 Optional Dynamic

SRS\_ModeMgm\_09259 ComM API shall provide

SRS\_ModeMgm\_09260 ComM API shall provide

SRS\_ModeMgm\_09261 ComM shall forward the

SRS\_ModeMgm\_09262 ComM shall set all its

SRS\_ModeMgm\_09263 ComM API shall provide

SRS\_ModeMgm\_09265 ComM shall send the

(optional)

(optional)

(optional)

SRS\_ModeMgm\_09256 PNC Gateway

coordination functionality

the Network

to the BswM

Functionality shall consider systems with

more than one

bit vector

shall be exchanged with

Management via a PNC

state shall be forwarded

gateways connected to the same network

PNC-Clusters also to busses that are currently not awake

Extension of PNC

interfaces to access PNC Mapping (optional)

an interface to start PNC Learning mechanism for PNC Mapping (optional)

information for Partial Networking Learning

assigned PNCs when partial networking learning is requested

an interface to set PNCmembership on Host-ECU (optional)

information for Partial Networking Learning

Gateway

28 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

SWS\_ComM\_01017, SWS\_ComM\_01018,

SWS\_ComM\_00915, SWS\_ComM\_01018

SWS\_ComM\_00069, SWS\_ComM\_01056, SWS\_ComM\_01057, SWS\_ComM\_01067, SWS\_ComM\_01070, SWS\_ComM\_01071

SWS\_ComM\_01082, SWS\_ComM\_01083, SWS\_ComM\_01097, SWS\_ComM\_91030

SWS\_ComM\_00991, SWS\_ComM\_01066, SWS\_ComM\_01072, SWS\_ComM\_01073, SWS\_ComM\_01074, SWS\_ComM\_01075, SWS\_ComM\_01076, SWS\_ComM\_01077, SWS\_ComM\_01078, SWS\_ComM\_01079, SWS\_ComM\_01080, SWS\_ComM\_01081,

SWS\_ComM\_00990, SWS\_ComM\_01063,

SWS\_ComM\_00947, SWS\_ComM\_00952

SWS\_ComM\_01084

SWS\_ComM\_01064

SWS\_ComM\_CONSTR\_00003

SRS\_ModeMgm\_09266 ComM shall support

SRS\_ModeMgm\_09267 ComM shall support

SRS\_ModeMgm\_09268 ComM shall support the

SRS\_ModeMgm\_09269 The Communication

SRS\_ModeMgm\_09278 The Communication

SRS\_ModeMgm\_09279 The Communication

SRS\_ModeMgm\_09270 The ECU State

communication channels that act as communication slaves with wake-up capability

communication channels which act as communication slaves without wake-up

possibility to forward the

Manager shall support synchronized PNC

Manager shall provide a service for the selection of the shutdown target

Manager shall support synchronous and asynchronous request upon a indicated

Manager shall support a coordinated release of

information if the communication request is active or passive to it's lower layer layer

capability

shutdown

wakeup

PNCs

29 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

<span id="page-29-0"></span>**7 Functional specification**

COMM\_NO\_COMMUNICATION.⌋(SRS\_ModeMgm\_09083)

[SWS\\_ComM\\_00110\)](#page-99-1).⌋(SRS\_ModeMgm\_09246)

*Rationale for [SWS\\_ComM\\_00151:](#page-29-1)*

be requested by a user.

[SWS\\_ComM\\_91002\)](#page-102-1)

channel.⌋(SRS\_ModeMgm\_09083)

NM.

since release 2.0.

*Comment:*

The Communication Manager (ComM) module simplifies the resource management for the users, whereat users may be runnable entities, SW-Cs, the BswM (e.g. SW-C

<span id="page-29-2"></span>**[SWS\_ComM\_00867]** ⌈The ComM shall provide three different Communication Modes. The highest Communication Mode shall be COMM\_FULL\_COMMUNICATION. The lowest Communication Mode shall be

<span id="page-29-1"></span>**[SWS\_ComM\_00151]** ⌈For a user it shall only be possible to request the Communication Modes COMM\_NO\_COMMUNICATION and COMM\_FULL\_COMMUNICATION (see ComM\_RequestComMode(),

1. The Communication Mode COMM\_SILENT\_COMMUNICATION and submodes/sub-states are only necessary for **synchronization** with AUTOSAR

2. The Communication Mode COMM\_FULL\_COMMUNICATION\_WITH\_WAKEUP\_REQUEST is only necessary to **request the lower layer** to trigger a wake-up on the network (e.g. Ethernet hardware compliant to OA TC10 [see 33]). This mode could not

<span id="page-29-3"></span>**[SWS\_ComM\_00868]** ⌈The Communication Mode COMM\_SILENT\_COMMUNICATION

*Note:* The possibility to request COMM\_SILENT\_COMMUNICATION mode is removed

 The ComM module allows querying the Communication Mode requested by a particular user (see ComM\_GetRequestedComMode(), [SWS\\_ComM\\_00079\)](#page-100-2). The ComM module allows querying the actual Communication Mode of a channel if the user is assigned to channel(see

 The ComM module allows querying for the current PNC mode if the user is assigned to a PNC (see ComM\_GetCurrentPNCComMode(),

shall only be used for network synchronization.⌋(SRS\_ModeMgm\_09083)

ComM\_GetCurrentComMode(), [SWS\\_ComM\\_00083\)](#page-101-1)

request via BswM) or DCM (communication needed to diagnostic purpose).

30 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

**[SWS\_ComM\_00845]** ⌈In COMM\_FULL\_COMMUNICATION mode, the ComM module shall allow transmission and reception on the affected physical

**[SWS\_ComM\_00846]** ⌈In COMM\_NO\_COMMUNICATION mode, the ComM module shall prevent transmission and reception on the affected physical

<span id="page-30-0"></span>**[SWS\_ComM\_00686]** ⌈If at least one of multiple independent user requests demands a higher Communication Mode (see [SWS\\_ComM\\_00867](#page-29-2) and [SWS\\_ComM\\_00868\)](#page-29-3), the ComM module shall set this higher Communication Mode

*Rationale for [SWS\\_ComM\\_00686:](#page-30-0)* ComM coordinates multiple independent user requests according to the "highest wins" strategy: COMM\_FULL\_COMMUNICATION

**[SWS\_ComM\_00500]** ⌈The ComM module shall not queue user requests. The latest user request of the same user shall overwrite an old user request even if the request

<span id="page-30-1"></span>**[SWS\_ComM\_00866]** ⌈If configuration parameter ComMNmVariant=FULL|LIGHT|NONE [\(ECUC\\_ComM\\_00568\)](#page-183-1), an DCM\_ActiveDiagnostic indication shall be treated as a COMM\_FULL\_COMMUNICATION request for the specified communication channel (see

*Rationale for [SWS\\_ComM\\_00866:](#page-30-1)* If more channels needed for diagnostic purpose,

**[SWS\_ComM\_00092]** ⌈There shall be one Communication Mode target state (evaluated according to [SWS\\_ComM\\_00686\)](#page-30-0) per communication channel. This target mode can differ temporarily from the actual mode controlled by the

*Comment:* Mode switching by the corresponding Bus State Manager module takes

<span id="page-30-2"></span>**[SWS\_ComM\_00084]** ⌈The ComM module shall propagate a call of ComM\_GetCurrentComMode() (see [SWS\\_ComM\\_00083\)](#page-101-1) to the Bus State Manager module(s) for the channel(s) the user are configured to (see also

*Rationale for [SWS\\_ComM\\_00084:](#page-30-2)* State requests have to be propagated to the corresponding Bus State Manager module since the ComM module does not control

*Comment*: This feature is not used by a "normal SW-C" because they don't have knowledge about channels. This feature is necessary for privileged SW-Cs, which

(have to) know about the system topology, e.g. system diagnostic functions.

as the target Communication Mode.⌋(SRS\_ModeMgm\_09078)

Communication Mode overrules COMM\_NO\_COMMUNICATION.

DCM needs to indicate DCM\_ActiveDiagnostic for each channel.

channel.⌋(SRS\_ModeMgm\_09083)

is not finished.⌋(SRS\_ModeMgm\_09246)

ComM\_DCM\_ActiveDiagnostic(channel)*,* [SWS\\_ComM\\_00873\)](#page-122-1).⌋(SRS\_ModeMgm\_09083)

corresponding Bus State Manager module.⌋()

[SWS\\_ComM\\_00176](#page-102-2) and [SWS\\_ComM\\_00798\)](#page-102-3)⌋()

time and a mode inhibition can be active.

the actual bus state.

31 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

<span id="page-31-0"></span>**[SWS\_ComM\_00884]** ⌈The ComM module shall store status if communication for a channel is allowed or not allowed in separate CommunicationAllowed boolean flags for all supported channels. The default value after ComM initialization shall be communication is not allowed, i.e. CommunicationAllowed is set to FALSE.⌋()

<span id="page-31-1"></span>**[SWS\_ComM\_00885]** ⌈Status changes for communication allowed or not allowed in [SWS\\_ComM\\_00884](#page-31-0) shall be provided to ComM in

ComM\_CommunicationAllowed(<channel>, TRUE|FALSE)[\(SWS\\_ComM\\_00871\)](#page-124-1) indications.⌋()

32 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

33 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

*Comment*: The PNC bit vector is provided as a reference to an array of type uint8 to the ComM within the dedicated APIs. Each bit in the PNC bit vector represents the

<span id="page-32-0"></span>**7.1 Partial Network Cluster Management**

<span id="page-32-1"></span>wake and keep awake whole busses.

represent the communication mode of a PNC.

<span id="page-32-2"></span>in document Guide to Mode Management [33].

[ECUC\\_ComM\\_00839\)](#page-165-0).⌋(SRS\_ModeMgm\_09243)

[ECUC\\_ComM\\_00878\)](#page-171-0).⌋(SRS\_ModeMgm\_09243)

a maximum of 504 bits.⌋(SRS\_ModeMgm\_09243)

status of a particular PNC. The bit is called "PNC bit".

ComM users are used to request and release the PNCs.

**7.1.2 Partial Network Cluster Management Functionality**

**7.1.1 Overview**

for a simple mapping.

[SWS\\_ComM\\_00908\)](#page-34-1)

The ComM offers users the option to wake and keep awake so-called "partial network cluster" (PNC). A PNC is a (logical) group of ECUs which have to be active at the same time to realize some distributed functionality. If PNC-enabled gateways are used, a PNC can span the whole network (different busses on different topology levels of the network hierarchy). Without the PN functionality, NM messages can only

ComM implements a state machine for each partial network cluster (PNC) to

Each PNC has its own state. The state definitions are related to the states of ComM

The status of all PNCs on the nodes of a system channel is exchanged within the so-

Additional information regarding the partial network cluster functionality can be found

**[SWS\_ComM\_00910]** ⌈PNC functionality shall only exist if the parameter ComMPncSupport is set to TRUE. (see

**[SWS\_ComM\_00911]** ⌈Enabling or disabling of the PNC functionality shall be postbuild configurable using the parameter ComMPncEnabled (see

*Comment:* The ComM module notifies the BswM about every state change of the PNC state machine by calling BswM\_ComM\_CurrentPncMode(). (refer to

**[SWS\_ComM\_00982]** ⌈ For exchanging PNC status information between ComM and Nm, bit vectors shall be used. Such a bit vector is called "PNC bit vector" and contain

called PNC bit vector via a network management message (NM message).

<span id="page-33-2"></span>**[SWS\_ComM\_00825]** ⌈ The byteIndex and bitIndex, in which a PNC bit

*Comment*: SWS\_ComM\_00825 defines only the calculation of the byteIndex and

ComM receives the aggregated state of internal and external PNC requests as PNC bit vector via the callback function ComM\_Nm\_UpdateEIRA(<PNC bit vector of

<span id="page-33-0"></span>**[SWS\_ComM\_01060]** ⌈ If ComM\_Nm\_UpdateEIRA(<PNC bit vector of EIRA>) is called, then ComM shall transfer the content of the given PNC bit vector to the EIRA of ComM with respect to the PNC bit vector length configured in NmIf.⌋(

ComM receives the aggregated state of external PNC requests as PNC bit vector per channel via the callback function ComM\_Nm\_UpdateERA(<Channel>, <PNC bit

<span id="page-33-1"></span>**[SWS\_ComM\_01061]** ⌈ If the configuration parameter ComMPncGatewayEnabled (see ECUC\_ComM\_00887) is set to TRUE, ComM\_Nm\_UpdateERA(<channel>, <PNC bit vector of ERA>) is called and the parameter ComMPncGatewayType is set for the given channel, then ComM shall transfer the content of the given PNC bit vector to the ERA of ComM with respect to the given

 ComM tranfers the EIRA PNC bit vector provided by Nm in one internal EIRA (see **[\[SWS\\_ComM\\_01060\]](#page-33-0)**) and each ERA PNC bit vector in one ERA per

 Transferring the content of a PNC bit vector result in the internal EIRA / ERA of ComM by setting the PNC bit in the internal EIRA / ERA to '1' if the corresponding PNC bit in the PNC bit vector is set to '1' or setting the PNC bit in the internal EIRA / ERA to '0' if the corresponding PNC bit in the PNC bit

corresponding to one ComMPncId resides, shall be determined as follows:

*Hint:* The value of the PNC bit vector length of the corresponding channel can

be obtained from the configuration of the Network Management module.

 byteIndex=(ComMPncId div 8) - <PNC Vector Offset> bitIndex=(ComMPncId mod 8)⌋(SRS\_ModeMgm\_09243)

bitIndex, not how it shall be implemented.

internal and external PNC requests>).

SRS\_ModeMgm\_09248, SRS\_ModeMgm\_09250)

channel and the PNC bit vector length configured in NmIf. ⌋( SRS\_ModeMgm\_09248, SRS\_ModeMgm\_09250)

ComMChannel (see **[\[SWS\\_ComM\\_01061\]](#page-33-1)**)

vector is set to '0'

SRS\_ModeMgm\_09250)

vector of external PNC requests>).

*Note:*

34 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

**[SWS\_ComM\_01062]** ⌈ The ComM module shall be able to distribute the status of a particular PNC (result of the PNC state machine) across the assigned ComM channels. Therefore ComM shall forward the aggregated state of internal PNC request per communication channel (e.g. bus or network) as PNC bit vector by calling the API Nm\_UpdateIRA(<channel>, <PNC bit vector of aggregated internal PNC requests>). The IRA PNC bit vector designates the status of the internal PNC requests.⌋( SRS\_ModeMgm\_09248,

The meaning of the PNC bits is defined in **[\[SWS\\_ComM\\_00825\]](#page-33-2)**

(channel related actions, see Chapter 7.3).⌋(SRS\_ModeMgm\_09243)

the amount of ComMChannels).⌋(SRS\_ModeMgm\_09247)

shall consist of the sub states COMM\_PNC\_PREPARE\_SLEEP,

the entered PNC state.⌋(SRS\_ModeMgm\_09251)

it would increase the busload without debouncing.

handled in the following order:

ComM\_RequestComMode().⌋(SRS\_ModeMgm\_09246)

requests, due to PNC gateway handling

<span id="page-34-0"></span>**7.1.3 ComM PNC state machine**

machines. ⌋(SRS\_ModeMgm\_09247)

(SRS\_ModeMgm\_09247)

Internal PNC requests are based on ComM user PNC requests and/or PNC

**[SWS\_ComM\_00953]** ⌈If the PNC functionality is enabled using the configuration parameter ComMPncEnabled set to TRUE (see [ECUC\\_ComM\\_00878\)](#page-171-0), all actions related to PNC changes shall be executed before the channel related actions

**[SWS\_ComM\_00909]** ⌈For every Partial Network Cluster, only one PNC state machine shall be implemented (i.e. one PNC state machine per PNC, independent of

**[SWS\_ComM\_00920]** ⌈The ComM module shall support up to 504 PNC state

**[SWS\_ComM\_00924]** ⌈The PNC state machine shall consist of the two main states COMM\_PNC\_FULL\_COMMUNICATION and COMM\_PNC\_NO\_COMMUNICATION.⌋

**[SWS\_ComM\_00907]** ⌈The PNC main state COMM\_PNC\_FULL\_COMMUNICATION

COMM\_PNC\_READY\_SLEEP and COMM\_PNC\_REQUESTED.⌋(SRS\_ModeMgm\_09247)

<span id="page-34-1"></span>**[SWS\_ComM\_00908]** ⌈Every state change (listed within the ComM\_PncModeType), excluding entering of the main state COMM\_PNC\_NO\_COMMUNICATION coming from PowerOff, shall be notified by the API call BswM\_ComM\_CurrentPncMode() with

**[SWS\_ComM\_00978]** ⌈State transitions of the PNC state machines in ComM, triggered by a call to ComM\_RequestComMode() shall be executed in the ComM\_MainFunction\_<Channel.ShortName> only.⌋(SRS\_ModeMgm\_09247)

*Comment*: Every PNC activation triggers sending of the PNC bit vector n-times, thus

**[SWS\_ComM\_00972]** ⌈The trigger "ComMUser" represents a notification about a communication request of a ComMUser by calling the API

*Note:*

35 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

**[SWS\_ComM\_00987]** ⌈Within the ComM\_MainFunction\_<Channel.ShortName> of a channel that is mapped to one or more PNCs, the requested state shall be

ComM\_EcuM\_WakeUpIndication() [ComMSynchronousWakeUp = TRUE] /BswM\_ComM\_CurrentPncMode() Start ComMPncPrepareSleepTimer

ComMPncPrepareSleepTimer

/BswM\_ComM\_CurrentPncMode()

[expired]

1. ComM user requests of ComM users mapped to one or more PNCs of that

3. ERA (if the configuration switch ComMPncGatewayEnabled is set to

2. ComM user requests of ComM users mapped to that channel

*Comment*: Requests are handled in main functions of those channels they affect.

the according channels.⌋(SRS\_ModeMgm\_09243, SRS\_ModeMgm\_09246)

COMM\_PNC\_REQUESTED

ComM\_RequestComMode() OR ComM\_Nm\_UpdateERA() [ComMUser = FullCom OR (PNC bit within ERAn=1 AND ComMPNCGatewayEnabled = TRUE AND ComMPncGatewayType is set) ] /BswM\_ComM\_CurrentPncMode() Nm\_UpdateIRA()

Channel Full Communication Request()

ComM\_RequestComMode() OR ComM\_Nm\_UpdateERA() [ComMUser = FullCom OR (PNC bit within ERAn=1 AND ComMPNCGatewayEnabled = TRUE AND ComMPncGatewayType is set) ] /BswM\_ComM\_CurrentPncMode() Nm\_UpdateIRA()

Channel Full Communication Request()

**[SWS\_ComM\_00827**] ⌈Regarding "Communication allowed" and mode inhibitions, requests originating from a PNC state machine shall be treated like user requests for

COMM\_PNC\_FULL\_COMMUNICATION

COMM\_PNC\_READY\_SLEEP COMM\_PNC\_PREPARE\_SLEEP

/BswM\_ComM\_CurrentPncMode() Start ComMPncPrepareSleepTimer

ComM\_RequestComMode() OR ComM\_Nm\_UpdateERA() [ComMUser = NoCom AND (NOT (PNC bit within ERAn=1 AND ComMPNCGatewayEnabled = TRUE AND ComMPncGatewayType is set))] /BswM\_ComM\_CurrentPncMode() Nm\_UpdateIRA()

Release Channel Full Communication Request

/BswM\_ComM\_CurrentPncMode() Stop ComMPncPrepareSleepTimer

ComM\_Nm\_Update\_EIRA() [PNC bit within EIRA = 1]

ComM\_EcuM\_PNCWakeUpIndication() /BswM\_ComM\_CurrentPncMode() Start ComMPncPrepareSleepTimer

ComM\_Nm\_UpdateEIRA() [PNC bit within EIRA = 0]

Channel Full Communication Request() Stop ComMPncPrepareSleepTimer

ComM\_RequestComMode() OR ComM\_Nm\_UpdateERA() [ComMUser = FullCom OR (PNC bit within ERAn=1 AND ComMPNCGatewayEnabled = TRUE AND ComMPncGatewayType is set) ] /BswM\_ComM\_CurrentPncMode() Nm\_UpdateIRA()

COMM\_PNC\_NO\_COMMUNICATION

ComM\_Nm\_Update\_EIRA() [PNC bit within EIRA = 1]

/BswM\_ComM\_CurrentPncMode()

PowerOff

**Figure 2: PNC State Machine**

**[SWS\_ComM\_00926]** ⌈The PNC main state COMM\_PNC\_NO\_COMMUNICATION

The main state COMM\_PNC\_NO\_COMMUNICATION is the target state as long as

<span id="page-35-1"></span><span id="page-35-0"></span>**7.1.3.1 Behavior in PNC main state COMM\_PNC\_NO\_COMMUNICATION**

shall be the default PNC state from power off.⌋(SRS\_ModeMgm\_09243)

the PNC is neither requested ECU internally nor requested externally.

channel

TRUE) 4. EIRA ⌋(SRS\_ModeMgm\_09243)

36 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

<span id="page-36-0"></span>**[SWS\_ComM\_01063]** ⌈If the API ComM\_EcuM\_WakeUpIndication() is called in PNC state COMM\_PNC\_NO\_COMMUNICATION, the configuration switch ComMSynchronousWakeUp is set to TRUE (see [ECUC\\_ComM\\_00695\)](#page-167-0) and for all PNCs that reference at least one ComMChannel via ComMChannelPerPnc (see [\[ECUC\\_ComM\\_00880\]](#page-188-0)), the PNC main state COMM\_PNC\_NO\_COMMUNICATION shall be left and the PNC sub state COMM\_PNC\_PREPARE\_SLEEP shall be

**[SWS\_ComM\_00990]** ⌈If the API ComM\_EcuM\_WakeUpIndication() is called in PNC state COMM\_PNC\_NO\_COMMUNICATION, and the configuration switch ComMSynchronousWakeUp is set to FALSE, the PNC main state COMM\_PNC\_NO\_COMMUNICATION shall be the current

*Comment*: In case of asynchronous wake up, the PNC state shall stay in COMM\_PNC\_NO\_COMMUNICATION until the PNC request is received (PNC bit in

<span id="page-36-1"></span>**[SWS\_ComM\_01064]** ⌈ If the API ComM\_EcuM\_PNCWakeUpIndication(<PNC>) (see SWS\_ComM\_91001) is called in PNC state PNC\_NO\_COMMUNICATION and the indicated PNC reference at least one ComMChannel via ComMChannelPerPnc (see [\[ECUC\\_ComM\\_00880\]](#page-188-0)), the PNC main state PNC\_NO\_COMMUNICATION shall be left and the PNC sub state PNC\_PREPARE\_SLEEP shall be

**[SWS\_ComM\_00932]** ⌈When at least one ComMUser assigned to this PNC requests "Full Communication" in PNC main state COMM\_PNC\_NO\_COMMUNICATION, this state shall be left and the sub state COMM\_PNC\_REQUESTED of the main state COMM\_PNC\_FULL\_COMMUNICATION shall be entered.⌋(SRS\_ModeMgm\_09246)

<span id="page-36-2"></span>**[SWS\_ComM\_01065]** ⌈When in main state COMM\_PNC\_NO\_COMMUNICATION at least one PNC bit representing this PNC in EIRA changes to '1' and this PNC reference at least one ComMChannel via ComMChannelPerPnc (see [\[ECUC\\_ComM\\_00880\]](#page-188-0)), the main state COMM\_PNC\_NO\_COMMUNICATION shall be left and the COMM\_PNC\_READY\_SLEEP shall be entered.

<span id="page-36-3"></span>**[SWS\_ComM\_01066]** ⌈When in main state COMM\_PNC\_NO\_COMMUNICATION at least one PNC bit representing this PNC in ERAn changes to '1', then the main state COMM\_PNC\_NO\_COMMUNICATION shall be left and the sub state

the parameter ComMPncGatewayEnabled (see [\[ECUC\\_ComM\\_00887\]](#page-164-0)) is set to

 this PNC references at least one channel via ComMChannelPerPnc (see [\[ECUC\\_ComM\\_00880\]](#page-188-0)) and all referenced channels have the

COMM\_PNC\_REQUESTED shall be entered under the following conditions:

entered.⌋(SRS\_ModeMgm\_09278)

state.⌋(SRS\_ModeMgm\_09278)

entered.⌋(SRS\_ModeMgm\_09278)

⌋(SRS\_ModeMgm\_09248)

TRUE

**7.1.3.1.1 PNC gateway related requirements**

ComMPncGatewayType set

⌋( SRS\_ModeMgm\_09257, SRS\_ModeMgm\_09270)

EIRA is set to '1').

37 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

*Note:* All the channels shall have GW type set which are referred by the PNC irrespective of the type of the reference i.e ComMchannelPerPnc or

**7.1.3.2 On entry of PNC main state COMM\_PNC\_NO\_COMMUNICATION from** 

**7.1.3.3 Behavior in PNC main state COMM\_PNC\_FULL\_COMMUNICATION**

**[SWS\_ComM\_00929]** ⌈As long as a specific PNC is in state COMM\_PNC\_FULL\_COMMUNICATION all ComMChannels which are referenced by this PNC via ComMChannelPerPnc (see [\[ECUC\\_ComM\\_00880\]](#page-188-0)) shall be in

**[SWS\_ComM\_01067]** ⌈ When entering the PNC sub state COMM\_PNC\_REQUESTED from COMM\_PNC\_NO\_COM or COMM\_PNC\_PREPARE\_SLEEP, this PNC reference at least one ComMChannel via ComMChannelPerPnc (see [\[ECUC\\_ComM\\_00880\]](#page-188-0)) and ComMPncWakeupSleepRequestEnabled of this PNC is set to TRUE, BswM\_ComM\_CurrentPNCMode shall be called with COMM\_PNC\_REQUESTED\_WITH\_WAKEUP\_REQUEST, instead of calling BswM\_ComM\_CurrentPNCMode with COMM\_PNC\_REQUESTED.⌋(

COMM\_PNC\_REQUESTED\_WITH\_WAKEUP\_REQUEST is used for Ethernet switch port switching to trigger a wake-up on the network where the used Ethernet hardware

<span id="page-37-0"></span>**[SWS\_ComM\_01068]** ⌈When entering the PNC sub state COMM\_PNC\_REQUESTED, then the ComM module shall set the PNC bit with value '1' of the PNC bit representing this PNC within the IRA and forward the aggregated internal PNC requests to each channel which is referenced this PNC by calling

ComMPncGatewayType is not set on any of the ComMChannels referenced

Nm\_UpdateIRA(<channel>, <IRA>) under either of the following conditions:

COMM\_PNC\_NO\_COMMUNICATION is entered from PowerOff (see

COMM\_FULL\_COMMUNICATION.⌋(SRS\_ModeMgm\_00049)

**7.1.3.4 On entry of PNC sub state COMM\_PNC\_REQUESTED**

ComMChannelPerTxOnlyPnc.

**PowerOff**

**[\[SWS\\_ComM\\_00926\]](#page-35-1)**)

SRS\_ModeMgm\_09268)

by this PNC ⌋( SRS\_ModeMgm\_09248)

Note: Notification towards the BswM with

is compatible to the OA TC10 (see[33])

ComMPncGatewayEnabled is set to FALSE

*Note:* After switching on the power supply, main state

38 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

**[SWS\_ComM\_01069]** ⌈Every time the sub state COMM\_PNC\_REQUESTED is entered from other states, ComM shall request COMM\_FULL\_COMMUNICATION for

all configured ComM channels which are referenced by this PNC via parameter ComMChannelPerPnc (see [\[ECUC\\_ComM\\_00880\]](#page-188-0)) and where ComMWakeupSleepRequestEnabled is set to FALSE or not available, even if the

**[SWS\_ComM\_01070]** ⌈Every time the sub state COMM\_PNC\_REQUESTED is entered from COMM\_PNC\_NO\_COM or COMM\_PNC\_PREPARE\_SLEEP, ComM shall request COMM\_FULL\_COMMUNICATION\_WITH\_WAKEUP\_REQUEST for all configured ComM channels which are referenced by this PNC via parameter ComMChannelPerPnc (see [\[ECUC\\_ComM\\_00880\]](#page-188-0)) and where ComMWakeupSleepRequestEnabled is set to TRUE, even if the channel is already

<span id="page-38-0"></span>**[SWS\_ComM\_01071]** ⌈Every time the sub state COMM\_PNC\_REQUESTED is entered from COMM\_PNC\_READY\_SLEEP, ComM shall request COMM\_FULL\_COMMUNICATION REQUEST for all configured ComM channels which are referenced by this PNC via parameter ComMChannelPerPnc (see [\[ECUC\\_ComM\\_00880\]](#page-188-0)) and where ComMWakeupSleepRequestEnabled is set to TRUE, even if the channel is already requested.⌋(SRS\_ModeMgm\_09268,

*Comment on* **[\[SWS\\_ComM\\_01071\]](#page-38-0)**: Entering from COMM\_PNC\_READY\_SLEEP should not result in a wake-up on the network, since the PNC is already requested

**[SWS\_ComM\_01072]** ⌈When entering the PNC sub state COMM\_PNC\_REQUESTED and ComMPncGatewayEnabled is set to TRUE, then ComM shall set the PNC bit with value '1' of the PNC bit representing this PNC within the IRA on all referenced ComMChannels where ComMPncGatewayType is set to COMM\_GATEWAY\_TYPE\_ACTIVE and forward the aggregated internal PNC request accordingly to those ComMChannels by calling Nm\_UpdateIRA(<channel>, <IRA>) ⌋(SRS\_ModeMgm\_09270,

**[SWS\_ComM\_00938]** ⌈When all ComMUsers assigned to this PNC request "No Communication", the sub state COMM\_PNC\_REQUESTED shall be left and the sub state COMM\_PNC\_READY\_SLEEP shall be entered, if ComMPncGatewayEnabled is set to FALSE or ComMPncGatewayType is not set on all channels which are

**7.1.3.5 Behavior in PNC sub state COMM\_PNC\_REQUESTED**

channel is already requested.⌋(SRS\_ModeMgm\_00049)

requested.⌋( SRS\_ModeMgm\_09268)

SRS\_ModeMgm\_00049)

remotely by another ECU

SRS\_ModeMgm\_09248)

referenced by this PNC.⌋()

refer to the following requirements.

**7.1.3.4.1 PNC gateway related requirements**

39 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

Communication", COMM\_PNC\_REQUESTED will be the current PNC state. Please

*Note:* As long as at least one ComMUser assigned to this PNC requests "Full

**[SWS\_ComM\_01073]** ⌈ In sub state COMM\_PNC\_REQUESTED when ComMPncGatewayEnabled is set to FALSE and at least one ComMUser assigned to a specific PNC requests "Full Communication", then ComM shall request COMM\_FULL\_COMMUNICATION of those ComMChannels which are referenced via ComMChannelPerTxOnlyPnc by this PNC.⌋( SRS\_ModeMgm\_09270,

**[SWS\_ComM\_01074]** ⌈ In sub state COMM\_PNC\_REQUESTED when ComMPncGatewayEnabled is set to FALSE and all ComMUsers assigned to a specific PNC requests "No Communication", then ComM shall request COMM\_NO\_COMMUNICATION of those ComMChannels which are referenced via ComMChannelPerTxOnlyPnc by this PNC.⌋( SRS\_ModeMgm\_09270,

**[SWS\_ComM\_00991]** ⌈ The sub state COMM\_PNC\_REQUESTED shall be left and the sub state COMM\_PNC\_READY\_SLEEP shall be entered under the following

at least one ComMChannel is referenced via ComMChannelPerPnc (see

all ComMChannels referenced by this PNC have ComMPncGatewayType

**[SWS\_ComM\_01075]** ⌈The sub state COMM\_PNC\_REQUESTED shall be left and the sub state COMM\_PNC\_READY\_SLEEP shall be entered under the following

all ComMChannels referenced by this PNC have ComMPncGatewayType

**[SWS\_ComM\_01076]** ⌈ In sub state COMM\_PNC\_REQUESTED when ComMPncGatewayEnabled is set to TRUE and at least one ComMUser assigned to a specific PNC requests "Full Communication", then ComM shall set the PNC bit representing this specific PNC to value '1' within the IRA of those ComMChannels

which have ComMPncGatewayType parameter set to

referenced either via ComMChannelPerPnc or via

all ComMUsers assigned to this PNC request "No Communication"

all ComMUsers assigned to this PNC request "No Communication"

the parameter ComMPncGatewayEnabled is set to TRUE

the PNC bit representing this PNC equals to '0' in ERAn

the parameter ComMPncGatewayEnabled is set to TRUE

SRS\_ModeMgm\_09256)

SRS\_ModeMgm\_09256)

parameter set

parameter NOT set

conditions:

conditions:

**7.1.3.5.1 PNC gateway related requirements**

[\[ECUC\\_ComM\\_00880\]](#page-188-0)) by this PNC

⌋(SRS\_ModeMgm\_09246, SRS\_ModeMgm\_09270)

⌋( SRS\_ModeMgm\_09246, SRS\_ModeMgm\_09270)

COMM\_GATEWAY\_TYPE\_PASSIVE and

ComMChannelPerTxOnlyPnc by this PNC,

⌋( SRS\_ModeMgm\_09270, SRS\_ModeMgm\_09256)

40 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

and forward the updated IRA with a call of Nm\_UpdateIRA(<channel>, <IRA>).

**[SWS\_ComM\_01077]** ⌈In sub state COMM\_PNC\_REQUESTED when ComMPncGatewayEnabled is set to TRUE and the PNC bit representing a specific PNC equals to '1' in at least one ERA, whose corresponding ComMChannel has the ComMPncGatewayType parameter set to COMM\_GATEWAY\_TYPE\_ACTIVE, then ComM shall set the PNC bit representing this specific PNC to value '1' within the IRA

which have ComMPncGatewayType parameter set to

referenced via ComMChannelPerPnc or via ComMChannelPerTxOnlyPnc by

and forward the updated IRA with a call of Nm\_UpdateIRA(<channel>, <IRA>).

**[SWS\_ComM\_01078]** ⌈ In sub state COMM\_PNC\_REQUESTED when ComMPncGatewayEnabled is set to TRUE and at least one ComMUser assigned to a specific PNC requests "Full Communication", then ComM shall request COMM\_FULL\_COMMUNICATION of those ComMChannels which are referenced via ComMChannelPerTxOnlyPnc by this PNC.⌋( SRS\_ModeMgm\_09270,

<span id="page-40-0"></span>**[SWS\_ComM\_01079]** ⌈ In sub state COMM\_PNC\_REQUESTED when

 all ComMUsers assigned to a specific PNC request "No Communication" and the PNC bit representing this specific PNC equals to '0' in ERAn, whose corresponding ComMChannel has the ComMPncGatewayType parameter set

which have ComMPncGatewayType parameter set to

which are referenced via ComMChannelPerPnc or via

and forward the updated IRA with a call of Nm\_UpdateIRA(<channel>, <IRA>).⌋

<span id="page-40-1"></span>**[SWS\_ComM\_01080]** ⌈ In sub state COMM\_PNC\_REQUESTED when

 all ComMUsers assigned to a specific PNC request "No Communication" and the ComMChannels which are referenced by this PNC have the

then ComM shall set the PNC bit representing this specific PNC to value '0' within the IRA of all ComMChannels which are referenced by this PNC and forward the updated IRA with a call of Nm\_UpdateIRA(<channel>, <IRA>)⌋

(SRS\_ModeMgm\_09270, SRS\_ModeMgm\_09256, SRS\_ModeMgm\_09250)

(SRS\_ModeMgm\_09270, SRS\_ModeMgm\_09256, SRS\_ModeMgm\_09250)

then ComM shall set the PNC bit representing this specific PNC to value '0' within

of those ComMChannels

this PNC,

SRS\_ModeMgm\_09256)

the IRA of those ComMChannels

COMM\_GATEWAY\_TYPE\_PASSIVE and

⌋( SRS\_ModeMgm\_09270, SRS\_ModeMgm\_09256)

ComMPncGatewayEnabled is set to TRUE, if

ComMPncGatewayEnabled is set to TRUE, if

to COMM\_GATEWAY\_TYPE\_ACTIVE,

COMM\_GATEWAY\_TYPE\_PASSIVE and

ComMChannelPerTxOnlyPnc by this PNC,

ComMPncGatewayType parameter not set,

41 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

**[SWS\_ComM\_01081]** ⌈ In sub state COMM\_PNC\_REQUESTED when ComMPncGatewayEnabled is set to TRUE and all ComMUsers assigned to a specific PNC request "No Communication", then ComM shall request

COMM\_NO\_COMMUNICATION of those ComMChannels which are referenced via ComMChannelPerTxOnlyPnc by this PNC.⌋ (SRS\_ModeMgm\_09270,

<span id="page-41-0"></span>**[SWS\_ComM\_01082]** ⌈When a request to forward a synchronized PNC shutdown has been indicated via a call of ComM\_Nm\_ForwardSynchronizedPncShutdown(<channel>, <PNC bit vector>) in sub-state COMM\_PNC\_REQUESTED and all following conditions

 all corresponding PNC bits are set to '0' in ERAn of all channels which are referenced by this PNC via ComMChannelPerPnc (see ECUC\_ComM\_00880) where the channel attribute ComMPncGatewayType is

 the indicated channel of the ComM\_Nm\_ForwardSynchronizedPncShutdown call is assigned to this PNC and the PNC is indicated for a shutdown (PNC bit set to '1' in the given

 the indicated channel has ComMPncGatewayType set to COMM\_GATEWAY\_TYPE\_PASSIVE and the channel is referenced via

 ComM shall set the ERA bit to '0' of this PNC in the ERA of all channels which are referenced by this PNC via ComMChannelPerPnc (see [\[ECUC\\_ComM\\_00880\]](#page-188-0)) where the channel attribute ComMPncGatewayType is

 ComM shall call Nm\_RequestSynchronizedPncShutdown (<channel>, <PncId>) for each <channel> with <PncId> of the current handled PNC, where ComMPncGatewayType is set to "COMM\_GATEWAY\_TYPE\_ACTIVE" and the channel is referenced via ComMChannelPerPnc (see

The sub state COMM\_PNC\_REQUESTED shall be left and the sub state

 Every time an intermediate PNC coordinator (PNC coordinator which have at least one ComMChannel with ComMPncGatewayType set to COMM\_GATEWAY\_TYPE\_PASSIVE) receive a Nm frame as PN shutdown message from the top-level PNC coordinator, ComM shall immediately release the PNC, forward the PNC bit vector of the PN shutdown message and request a synchronized PNC shutdown (request to transmit a PN shutdown message) on those ComMChannels which are are assigned to the affected PNC and where ComMPncGatewayType is set to

SRS\_ModeMgm\_09256, SRS\_ModeMgm\_09250)

all ComM users assigned to this PNC request "No Com",

set to COMM\_GATEWAY\_TYPE\_ACTIVE,

ComMChannelPerPnc (see [\[ECUC\\_ComM\\_00880\]](#page-188-0)),

then the ComM module shall perform the following actions:

set to COMM\_GATEWAY\_TYPE\_PASSIVE

COMM\_PNC\_READY\_SLEEP shall be entered

ComMSynchronizedPncShutdownEnabled is set to TRUE,

PNC bit vector),

[\[ECUC\\_ComM\\_00880\]](#page-188-0))

*Comment on* **[\[SWS\\_ComM\\_01082\]](#page-41-0)**:

COMM\_GATEWAY\_TYPE\_ACTIVE

⌋(SRS\_ModeMgm\_09269)

apply:

42 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

 ComM has to ensure that the procedure upon the reception of Nm frame as PN shutdown message has to be performed as fast as possible, to minimize

 The forwarding of a synchronized PNC shutdown is not performed if a local user has indicated to request the affected PNC, or a PNC request was received via a ComM channel with ComMPncGatewayType set to COMM\_GATEWAY\_TYPE\_ACTIVE. The request for a PNC either local requested or remotely requested always overrule a request for a synchronized

 Synchronized PNC shutdown handling is only performed if the indicated PNCs (given within the PNC bit vector) reside in COMM\_PNC\_REQUESTED

**[SWS\_ComM\_01097]** ⌈If a request to forward a synchronized PNC shutdown has been indicated via a call of ComM\_Nm\_ForwardSynchronizedPncShutdown(<channel>) for this PNC, the PNC is qualified to be released and the precondition to forward the synchronized PNC request are not fulfilled (see **[\[SWS\\_ComM\\_01082\]](#page-41-0)**), then the ComM module shall reject to perform the forwarding of a synchronized PNC shutdown and if ComMPncNmRequest is set to TRUE, then ComM shall request the network again by invoking Nm\_NetworkRequest for all ComMChannels which are assigned to this PNC, even though the current state of an affected channel is already "Full

<span id="page-42-0"></span>**[SWS\_ComM\_01083]** ⌈ If ComMSynchronizedPncShutdownEnabled is set to TRUE and ComMPncGatewayType set to COMM\_GATEWAY\_TYPE\_ACTIVE on all ComM channels assigned to this PNC, the API Nm\_RequestSynchronizedPncShutdown (<channel>, <PncId>) shall be called, whereat <channel> represent the current handled ComMChannel and

The channel is referenced via ComMChannelPerPnc (see

*Comment on* **[\[SWS\\_ComM\\_01083\]](#page-42-0)***:* Everytime a PNC is released, synchronized PNC shutdown is configured and the ECU act as a top-level PNC coordinator for this PNC, a PN shutdown message has to be transmitted on the affected ComMChannels. Therefore ComM forward the PNC bit vector regarding the detection of a released PNC to NmIf by calling Nm\_RequestSynchronizedPncShutdown for each ComMChannel the PNC is assigned to. NmIf is forwarding the call to the affected <Bus>Nm. The PN shutdown

<PncId> the ComMPncId of this PNC under the following conditions:

all ComMUsers assigned to this PNC request "No Communication"

corresponding PNC bit in ERAn is equal to "0"

[\[ECUC\\_ComM\\_00880\]](#page-188-0)) by this PNC

⌋( SRS\_ModeMgm\_09269, SRS\_ModeMgm\_09249)

message is transmitted within the <Bus>Nm\_Mainfunction.

the delay of the synchronized PNC shutdown

PNC shutdown.

communication"⌋(SRS\_ModeMgm\_09269)

43 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

<span id="page-42-1"></span>**[SWS\_ComM\_01084]** ⌈In sub state COMM\_PNC\_REQUESTED if ComM0PncVectorAvoidance is set to TRUE and all PNC bits in the calculated IRA of a ComMChannel referenced via ComMChannelPerPnc (see [\[ECUC\\_ComM\\_00880\]](#page-188-0)) are set to '0', the ComM module shall release this ComMChannel. As soon as at least

one bit in the IRA changes back to '1' again, the ComM module shall request this

*Comment on* **[\[SWS\\_ComM\\_01084\]:](#page-42-1)** As long as a PNC is requested remotely (i.e. at least one PNC bit within ERAn assigned to this PNC equals '1') and the configuration switch ComMPncGatewayEnabled is set to TRUE, COMM\_PNC\_REQUESTED will

**[SWS\_ComM\_01085]** ⌈When entering the PNC sub state COMM\_PNC\_READY\_SLEEP from COMM\_PNC\_REQUESTED, then the PNC bit representing this PNC within the IRA shall be set to value '0' and the aggregated internal PNC requests shall be forwarded to each channel which is referenced by this PNC by calling Nm\_UpdateIRA(<channel>, <IRA>)⌋(SRS\_ModeMgm\_09248,

**[SWS\_ComM\_01086]** ⌈ When entering the PNC sub state COMM\_PNC\_READY\_SLEEP from COMM\_PNC\_REQUESTED, ComM shall release the COMM\_FULL\_COMMUNICATION request for all configured ComM channels referenced via ComMChannelPerPnc (see [\[ECUC\\_ComM\\_00880\]](#page-188-0)) by this

As long as the PNC is requested (i.e. the PNC bit representing this PNC within EIRA equals '1') and no ComMUser assigned to this PNC requests "Full Communication",

**[SWS\_ComM\_00940]** ⌈ If the PNC is released (i.e. the PNC bit representing this PNC within EIRA equals '0'), the sub state COMM\_PNC\_READY\_SLEEP shall be left and the sub state COMM\_PNC\_PREPARE\_SLEEP shall be

**[SWS\_ComM\_01087]** ⌈ The sub state COMM\_PNC\_READY\_SLEEP shall be left and the sub state COMM\_PNC\_REQUESTED shall be entered if at least one ComMUser assigned to this PNC requests "Full Communication".⌋(SRS\_ModeMgm\_09246 ,SRS\_ModeMgm\_09247,

**[SWS\_ComM\_01088]** ⌈ When in sub state COMM\_PNC\_READY\_SLEEP at least one PNC bit representing this PNC in ERAn changes to '1', the sub state COMM\_PNC\_READY\_SLEEP shall be left and the sub state

the parameter ComMPncGatewayEnabled (see [\[ECUC\\_ComM\\_00887\]](#page-164-0)) is set to

COMM\_PNC\_REQUESTED shall be entered under the following conditions:

ComMChannel again.⌋(SRS\_ModeMgm\_09270, SRS\_ModeMgm\_09256)

**7.1.3.6 On entry PNC sub state COMM\_PNC\_READY\_SLEEP**

**7.1.3.7 Behavior in PNC sub state COMM\_PNC\_READY\_SLEEP**

COMM\_PNC\_READY\_SLEEP will be the current state.

be the current PNC state.

SRS\_ModeMgm\_09250)

PNC ⌋(SRS\_ModeMgm\_00049)

entered.⌋(SRS\_ModeMgm\_09248)

**7.1.3.7.1 PNC gateway related requirement**

SRS\_ModeMgm\_09248)

TRUE,

44 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

 this PNC references at least one channel via ComMChannelPerPnc (see [\[ECUC\\_ComM\\_00880\]](#page-188-0)) and the referenced channels have the

**[SWS\_ComM\_00952]** ⌈If the sub state COMM\_PNC\_PREPARE\_SLEEP is entered, the timer ComMPncPrepareSleepTimer (see [ECUC\\_ComM\\_00841\)](#page-165-1) shall be

As long as the timer ComMPncPrepareSleepTimer (see [ECUC\\_ComM\\_00841\)](#page-165-1) is running and no changes in ComMUser, EIRA or ERAn occur,

**[SWS\_ComM\_00947]** ⌈When the timer ComMPncPrepareSleepTimer (see [ECUC\\_ComM\\_00841\)](#page-165-1) expires, the PNC sub state COMM\_PNC\_PREPARE\_SLEEP shall be left and the PNC main state COMM\_PNC\_NO\_COMMUNICATION shall be

**[SWS\_ComM\_00948]** ⌈When in COMM\_PNC\_PREPARE\_SLEEP at least one ComMUser assigned to this PNC requests "Full Communication", the COMM\_PNC\_PREPARE\_SLEEP state shall be left. The timer ComMPncPrepareSleepTimer shall be stopped and the sub state

**[SWS\_ComM\_00950]** ⌈ When in COMM\_PNC\_PREPARE\_SLEEP the PNC bit representing this PNC within EIRA changes to '1' and this PNC references at least one channel via ComMChannelPerPnc (see [\[ECUC\\_ComM\\_00880\]](#page-188-0)), the sub state COMM\_PNC\_PREPARE\_SLEEP shall be left. The timer ComMPncPrepareSleepTimer shall be stopped and the sub state

**[SWS\_ComM\_01089]** ⌈ When in sub state COMM\_PNC\_PREPARE\_SLEEP at least one PNC bit representing this PNC in ERAn changes to '1', then sub state COMM\_PNC\_PREPARE\_SLEEP shall be left, COMM\_PNC\_REQUESTED shall be entered and timer ComMPncPrepareSleepTimer shall be stopped under the

the parameter ComMPncGatewayEnabled (see [\[ECUC\\_ComM\\_00887\]](#page-164-0)) is set to

 this PNC references at least one channel via ComMChannelPerPnc (see [\[ECUC\\_ComM\\_00880\]](#page-188-0)) and the referenced channels have the

COMM\_PNC\_REQUESTED state shall be entered.⌋(SRS\_ModeMgm\_09246)

**7.1.3.8 On entry of PNC sub state COMM\_PNC\_PREPARE\_SLEEP**

**7.1.3.9 Behavior in PNC sub state COMM\_PNC\_PREPARE\_SLEEP**

started with the configured initial value.⌋(SRS\_ModeMgm\_09279)

COMM\_PNC\_PREPARE\_SLEEP will be the current state.

COMM\_PNC\_READY\_SLEEP shall be entered.⌋()

**7.1.3.9.1 PNC gateway related requirements**

ComMPncGatewayType set

following conditions:

TRUE,

⌋( SRS\_ModeMgm\_09248)

ComMPncGatewayType set

⌋( SRS\_ModeMgm\_09248)

entered.⌋(SRS\_ModeMgm\_09279)

45 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

<span id="page-45-1"></span>46 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

**Figure 3: PNC-to-channel-mapping**

The PNC Gateway feature is used to span (logical) partial network clusters across bus / communication channel boundaries, "gatewaying" PNC requests from one bus/network to the others. (Therefore, for a PNC gateway to exist, it needs to be

To do so, the PNC gateway configuration contains information for each PNC which physical channels are required to reach all members of that PNC (PNC-to-channel-

The PNC gateway collects PNC requests from all of its multiple active channels (which are called active since it actively keeps them awake, if required) and aggregates them. The PNC gateway sends the aggregated PNC state in the network to all its active channels, which causes all nodes to have the same view on the global

If the PNC gateway is not the topmost PNC gateway in the network hierarchy, the PNC gateway will also send the aggregated PNC request state of all subordinate nodes, plus its own internal request state, to its superior PNC coordinator, which is connected via the so-called "passive" channel (which is called passive because it's

The superior PNC coordinators will aggregate the subordinate coordinators' PNC request states, so the top level coordinator will know about all active PNC requests in

Subordinate PNC coordinators forward the PNC request information received on their passive channel to their active channels to distribute the top level coordinators holistic view of the PNC request state to all leaf nodes in the logical hierarchy, so

A PNC coordinator must never aggregate and send back the information received via its passive channel in order not to create an endless mirroring loop of "phantom PNC

every node in the system is on the same page regarding the PNC request state.

<span id="page-45-0"></span>**7.1.4 PNC Gateway**

mapping, see [Figure 3\)](#page-45-1).

the opposite of active).

requests".

connected to multiple physical channels.)

PNC request state as the gateway.

the network, and send that info to the subordinate nodes.

The PNC to channel mapping is provided statically by configuration. Additionally, the optional feature Dynamic PNC-to-channel-mapping (see chapter [7.1.5\)](#page-50-0) could be

Note that when PNC Gateway is active and even if a PNC is only assigned to one channel, coordination might occur when request comes in from another channel where PNC is not assigned to. This is intended as there might be only PNCrequestor on the other channel which is not interested in being kept awake by this

*Comment:* When a Partial Network is assigned to more than one ComMChannel than this PNC is coordinated either on all affected ComMChannels or not at all (see

*Note:* If PNCs are assigned to different ComMChannels and those ComMChannels are not coordinated by a PNC gateway, then the network topology and communication design has to ensure, that the affected ComMChannels are requested and released to the same point in time. If PNCs are used, an application should not care about ComMChannel states, and additionally, ComM will not take care about ComMChannel states for this use case, since the PNC coordination for those ComMChannels is not performed. Or in other words, if a PNC is requested (passively) then also all referenced ComMChannels shall be requested (passively), because an application expects that all ComMChannels assigned to this PNCs reside

[Figure 4](#page-47-0) depict an example for a PNC gateway (Node2) with not coordinated

**7.1.4.1 Support for not coordinated PNCs assigned to multiple channels**

used to extend the PNC-to-channel mapping during run-time.

AUTOSAR\_TPS\_SystemTemplate [constr\_5094]).

in COMM\_FULL\_COMMUNICATION.

ComMChannels

PNC.

47 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

48 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

<span id="page-47-0"></span>**Figure 4: Example for a PNC gateway with not coordinated ComMChannels (see Node2)**

*Note:* Even if the configuration parameter ComMPncGatewayEnabled (see [\[ECUC\\_ComM\\_00887\]](#page-164-0)) is TRUE and the parameter ComMPncGatewayType is set to COMM\_GATEWAY\_TYPE\_ACTIVE for a ComMChannel (see [\[ECUC\\_ComM\\_00842\]](#page-179-0)), the active PNC gateway still behaves as shown in [Figure 2: PNC State Machine.](#page-35-0)

*Comment*: An active PNC gateway on a system channel shall be the last node on a

*Comment*: If the PNC bit for a PNC is equal to zero in all ERAn, no other node than

*Comment*: The passively coordinated channels exist only if they are connected to more than one PNC gateway. If the PNC gateway functionality of ComM is enabled (ComMPncGatewayEnabled is set to TRUE) ComM channels mapped to this PNC gateway can be set to type active or passive (COMM\_GATEWAY\_TYPE\_ACTIVE or COMM\_GATEWAY\_TYPE\_PASSIVE). If a ComM channel is mapped to two different PNC gateways, only one gateway coordinates this channel actively, while the other passively. That means, a PNC gateway is always mapped to at least one ComM channel type active and may be mapped to one or some ComM channels type

**7.1.4.2 Active PNC Gateway**

system channel that releases a PNC.

the PNC gateway is requesting the PNC.

**7.1.4.3 Passive PNC Gateway**

passive.

*Comment*: A PNC gateway requests the PNC if a local ComM user requests the PNC or at least one PNC bit within ERA originate from the actively coordinated system

*Comment to* **[\[SWS\\_ComM\\_01079\]](#page-40-0)** *and* **[\[SWS\\_ComM\\_01080\]](#page-40-1)**: A PNC gateway calculates the PNCs bit value in the ERA Tx PNC bit vectors to be sent for a passively coordinated channel, in the same manner as the PNC bit value in ERA for an actively coordinated channel, but sets the PNC's bit to '0' according to the rules of

A PN topology always reflects a hierarchical topology, where the so-called top-level PNC coordinator is located on the highest level. On the subordinated levels multiple

so-called intermediate PNC coordinators and PNC leaf nodes could reside.

channels of a passive PNC gateway is not equal to 0.

to **[\[SWS\\_ComM\\_01079\]](#page-40-0)** and **[\[SWS\\_ComM\\_01080\]](#page-40-1)***.*

<span id="page-48-1"></span>**7.1.4.4 Synchronized PNC shutdown**

49 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

<span id="page-48-0"></span>**Figure 5: Example for a partial network (PN) topology that reflect the hierarchy** [Figure 5](#page-48-0) shows PNC-Coor1 as top-level PNC coordinator, PNC-Coor2 as intermediate PNC coordinator, Node1 and Node2 as PNC leaf node which resides on the lowest level of the PN topology. For example, if Node1 requests PNC1, then the PNC request is propagated across the PN to the top-level PNC coordinator. The toplevel PNC coordinator "takes over" the PNC request and ensures that the PNC request is distributed across the PN. Therefore the top-level PNC coordinator mirrors back the PNC request on channel 1 (PNC-Coor1.Ch1) and forward the PNC request

to channel 2 (PNC-Coor2.Ch2). If for example Node1 releases PNC1 and no other ECU in the network has PNC1 requested, then Node1 will still receive Nm frames from the top-level PNC coordinator where the PNC1 is requested. The release of the PNC leaf node is not forwarded immediately across the PN topology from the PNC leaf node to the top-level PNC coordinator. The release of a PNC is delayed by the PN reset time on each PN topology level. If the top-level PNC coordinator detects that a PN reset timer for a particular PNC expires, then no other ECU in the PN request this PNC. The top-level PNC coordinator resets the PN reset timer of the released PNC once more and transmits a so-called PN shutdown message to ensure a nearly synchronized shutdown of the PNC, across all PN levels from the top-level PNC coordinator down to the PNC leaf nodes. An intermediate PNC coordinator reacts immediately upon reception on a PN shutdown message. Therefore the intermediate PNC coordinator releases the indicated PNC, resets the PN reset timer once more and forwards the PN shutdown message on all ComMChannels which are actively coordinated and assigned to the affected PNC. Thus, all PNC state machines of the released PNC across all PN level from the top-level PNC coordinator down to the PNC leaf nodes reside in COMM\_PNC\_READY\_SLEEP and reset the corresponding PN reset timer nearly at the same point in time. This will lead to a

Please refer also to the sequence diagrams [Figure 17](#page-155-0) and [Figure 18](#page-157-0) which depict the handling of a synchronized PNC shutdown in the role of a top-level PNC coordinator

For ComMChannels which are configured for a uni-directional PNC handling

 For PNCs which reference a ComMChannel via the parameter ComMChannelPerTxOnlyPnc (see [7.1.6.3\)](#page-54-0), no synchronized PNC shutdown

According to chapter [7.1.4.4](#page-48-1) a PN topology always have at least one top-level PNC coordinator. The top-level PNC coordinator for a particular PNC is designated if all ComMChannels have ComMPncGatewayType set to GATEWAYE\_TYPE\_ACTIVE where this particular PNC is assigned to (see **[\[SWS\\_ComM\\_01083\]](#page-42-0)**). Thus, for different PNCs it is possible to have different top-level PNC coordinators. But for the same PNC only one top-level coordinator is supported. The modelling of such a PN topology has to ensure a strict separation of PNCs. [Figure 6](#page-50-1) shows a supported PN

synchronized PNC shutdown to avoid timeouts on application level.

(see [7.1.6.2\)](#page-53-0), no synchronized PNC shutdown is performed.

**7.1.4.5 Support for multiple top-level PNC coordinators**

topology for multiple top-level PNC coordinators.

and an intermediate PNC coordinator.

is performed.

*Note*:

50 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

51 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

**[SWS\_ComM\_CONSTR\_00004]** ⌈If at least one channel is referenced by a PNC by using ComMChannelPerTxOnlyPnc, then ComMDynamicPncToChannelMappingSupport shall be set to FALSE. Otherwise the configuration is invalid. A configuration tool shall reject such a configuration as invalid

<span id="page-50-1"></span>**Figure 6: Example for a valid PN with multiple top-level PNC coordinators** In [Figure 6](#page-50-1) PNC-Coor1 act as top-level PNC coordinator for PNC1 and PNC2. PNC-

shutdown is enabled, then PNC-Coor1 is responsible to initiate a synchronized PNC shutdown for PNC1 and PNC2. PNC-Coor3 is responsible to initiate a synchronized

*Note*: The network topology and communication design has to ensure a valid and

This feature adds the possibility to update the PNC-to-channel-mapping of the PNC Gateway during runtime. This update works via a request-response-based learning process of all participating Nodes. When Partial Network learning is requested within the Nm PDUs, all participating Nodes will respond their current PNC membership on the corresponding channel and the PNC Gateway then updates the current PNC-to-

**7.1.5 Dynamic PNC-to-channel-mapping (optional)**

Coor3 act as top-level PNC coordinator for PNC3. Thus, if synchronized PNC

PNC shutdown for PNC3.

channel-mapping accordingly.

(error).⌋ ()

<span id="page-50-0"></span>supported PN topology

**[SWS\_ComM\_01026]** ⌈ If the function ComM\_Nm\_PncLearningBitIndication has been called on a channel where ComMDynamicPncToChannelMappingEnabled is set to TRUE or when ComM calls Nm\_PnLearningRequest on a channel ComM shall set the PNC Learning

**[SWS\_ComM\_01029]** ⌈ If ComMDynamicPncToChannelMappingEnabled is set to TRUE and function ComM\_Nm\_RepeatMessageLeftIndication has been called ComM shall set the PNC Learning Phase to inactive for the according

**[SWS\_ComM\_01028]** ⌈If ComMPncGatewayEnabled is set to TRUE and the function ComM\_Nm\_PncLearningBitIndication has been called for a channel

ComMDynamicPncToChannelMappingEnabled is set to TRUE

ComMDynamicPncToChannelMappingEnabled is set to TRUE

*Rational:* Partial network learning bit needs to be forwarded to all nodes in the network but it needs not to be mirrored back even in the case when network topology

<span id="page-51-0"></span>**[SWS\_ComM\_01090]** ⌈ If ComMPncGatewayEnabled and ComMPncDynamicMappingSupport are set to TRUE and when the PNC Learning Phase is active, then ComM shall forward received ERA Rx information on channels where ComMPncDynamicMappingEnabled is set to TRUE. ComM shall set the affected PNC bit(s) in all affected ERAn on all other channels where ComMPncDynamicMappingEnabled is set to TRUE considering the following rules:

 Rx ERA received on channels with ComMPncGatewayType set to COMM\_GATEWAY\_TYPE\_ACTIVE shall be forwarded on all other

 Rx ERA received on channel with ComMPncGatewayType set to COMM\_GATEWAY\_TYPE\_PASSIVE shall be forwarded on all other channels where ComMPncGatewayType set to COMM\_GATEWAY\_TYPE\_ACTIVE

 when ComM\_Nm\_PncLearningBitIndication is called for a channel where ComMPncGatewayType is set to COMM\_GATEWAY\_TYPE\_ACTIVE, ComM shall forward the Learning Request by calling Nm\_PnLearningRequest on all further coordinated ComM channels (active or passive) with

 when ComM\_Nm\_PncLearningBitIndication is called for a channel where ComMPncGatewayType is set to COMM\_GATEWAY\_TYPE\_PASSIVE, ComM shall forward the Learning Request by calling Nm\_PnLearningRequest on ComM channels with ComMPncGatewayType set to COMM\_GATEWAY\_TYPE\_ACTIVE and

Phase to active for the according channel.⌋(SRS\_ModeMgm\_09260)

channel.⌋(SRS\_ModeMgm\_09265)

⌋(SRS\_ModeMgm\_09261)

⌋ (SRS\_ModeMgm\_09261)

contains circles.

either of the following actions shall be performed:

coordinated channels (active or passive)

**7.1.5.1 Update PNC-to-channel-mapping**

52 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

The PNC Gateway needs to be capable to update its PNC-to-channel Mapping on

**[SWS\_ComM\_01091] {DRAFT}** ⌈ If ComMPncGatewayEnabled is set to TRUE and when the PNC Learning Phase is active and an PNC bit in the ERA is set to "1" on a channel where ComMDynamicPncToChannelMappingEnabled is set to TRUE ComM shall set PNC-to-channel Mapping to 1 for every ComMPnc on the according channel where this PNC bit in the ERA has been set to "1" for the according

Every participating Node has to transmit its current PNC membership during PNC Learning phase. The PNC Gateway needs additionally also forward PNC

**[SWS\_ComM\_01092]** ⌈ If ComMPncGatewayEnabled is set to FALSE and when the PNC Learning Phase is active, the ComM shall set the corresponding PNC bits in the IRA with the value of the current PNC membership and call Nm\_UpdateIRA(<channel>, <IRA>) for all ComM channels where ComMDynamicPncToChannelMappingEnabled is set to TRUE.

**[SWS\_ComM\_01093]** ⌈ If ComMPncGatewayEnabled is set to TRUE and when the PNC Learning Phase is active, the ComM shall call Nm\_UpdateIRA(<channel>, <IRA>) for all ComM channels where ComMDynamicPncToChannelMappingEnabled is set to TRUE with the IRA set with the value of the current PNC membership merged with the PNC information that needs to be forwarded according to **[\[SWS\\_ComM\\_01090\]](#page-51-0)**.⌋(SRS\_ModeMgm\_09261,

The partial network configuration has to consider the configuration of the corresponding PN filter mask in NM of the corresponding NM-channels. If using a SystemDescriptionExtract to configure the BSW stack and the modelled partial network is available within the SystemDescriptionExtract, then the PN filter mask is derived automatically per each NM-channel. It is up to the integration process and the integration restriction to change the PN filter mask manually after the derivation. The integration process and particular restrictions is not dedined by AUTOSAR to

runtime.

PNC.⌋(SRS\_ModeMgm\_09258)

<span id="page-52-0"></span>SRS\_ModeMgm\_09250)

support flexibility.

**7.1.5.2 PNC Membership Forwarding**

memberships received from other channels.

⌋(SRS\_ModeMgm\_09262, SRS\_ModeMgm\_09250)

**7.1.6 Partial Networking Configuration Hints**

**7.1.6.1 Bi-directional PNC handling**

53 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

This means, that PNC requests are always transferred in both directions. The

The following chapters describe the supported use cases to be considered for a

proper PNC handling of PNC gateways and none PNC gateways

handling of PNC request is symmetrically for transmission and reception:

 PNC gateways forward incoming (external) PNC request and mirror them back None PNC gateways react on incoming PNC request and transmit PNC

Thus, ComM transmit and handle received PNC requests for a PNC on those ComMChannels, where a particular PNC refer to the ComMChannel by using the parameter ComMChannelPerPnc (see [\[ECUC\\_ComM\\_00880\]](#page-188-0)). The correctness of received PNCs within the PNC bit vector according to the ComMChannel assignment has to be ensured by a proper configuration of the PN filter mask per NM-channel in

*Note*: ComM doesn't check the correctness of the received PNC according to the

 For EIRA updates, ComM has no possibility to check on which ComMChannel the PNC request was received, since the ComMChannel information is not

For ERA updates, a check could be done, but it was decided in AUTOSAR to

In both cases (PNC gateway use case and none PNC gateway) the PN filter mask of a NM-channel have to pass all PNCs which are reference the corresponding

This means, that PNC requests are transferred in one direction. The handling of PNC

back on the ComMChannel the PNC request was received

PNC gateways forward incoming (external) PNC request but do not mirror it

None PNC gateways transmit PNC requests for PNCs on ComMChannels,

For PNC gateways the PN filter mask of a NM-channel has to pass all PNCs which are acceptable to be received on a ComMChannel and the PNCs do NOT refer the ComMChannes via ComMChannelPerPnc (no PNC-channel relation exist). Addtionally, the PNC ERA handling has to be enabled for the according NM-channel. For received PNC requests on ComMChannel where **no** PNC-channel relation exit, only the forwarding of PNC requests and no mirroring back on the receiving ComMChannel will be performed. For received PNC requests on a ComMChannel where a PNC-channel relation exit, the bi-directional PNC handling will be performed. The uni-directional PNC handling for PNC gateways could be used, e.g. when a network needs information from a certain PNC but there is no need to provide any

requests according to PNC assignment

release ComM from this responsibility.

request is asymmetrically for transmission and reception:

the NmIf.

ComMChannel assignment:

forwarded by the NmIf.

ComMChannels via ComMChannelPerPnc

where this PNC is not assigned to

<span id="page-53-0"></span>**7.1.6.2 Uni-directional PNC handling**

information back.

reach ComM.

54 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

The uni-directional PNC handling for none PNC gateways could be used, e.g. when an ECU needs to wake-up or keep-alive some functionality without being part of it.

For none PNC gateways the PN filter mask of a NM-channel has to reject all PNCs which are considered to be only transmitted on a ComMChannel. Received PNC request of those ComMChannel should not be handled and therefore should not

<span id="page-54-0"></span>**7.1.6.3 Transmission only PNC handling**

state machine is NOT requested.

ComMChannelPerTxOnlyPnc.

Expected runtime behaviour:

This means, that internal PNC requests due to PNC coordination (i.e. triggered externally by a received PNC request (PNC bit set in the ERA)) are transferred for transmission. Thereby only the internal request array (IRA) is updated without requesting the according ComMChannel. A local ComMUser request which refer to this PNC, would result in ComMChannel request. This could be achieved via a proper configuration, such that a PNC refer to a ComMChannel via

 If a PNC refer to a ComMChannel by using the reference ComMChannelPerTxOnlyPnc (see [\[ECUC\\_ComM\\_00900\]](#page-189-0)) and this PNC is requested externally by a received PNC request (PNC bit set in the ERA), then the corresponding PNC state machine transit to PNC\_REQUESTED and IRA for this ComMChannel is updated, but the referenced ComMChannel

 If a PNC refer to a ComMChannel by using the reference ComMChannelPerTxOnlyPnc (see [\[ECUC\\_ComM\\_00900\]](#page-189-0)) and this PNC is requested locally by ComMUser, then the corresponding PNC state machine transit to PNC\_REQUESTED, IRA for this ComMChannel is updated and the

referenced ComMChannel state machine is requested with FULL\_COM. If a PNC refer to a ComMChannel by using the reference ComMChannelPerTxOnlyPnc (see [\[ECUC\\_ComM\\_00900\]](#page-189-0)), this PNC is requested locally by ComMUser and additional externally by a received PNC request (PNC bit set in the ERA), then the corresponding PNC state machine transit to PNC\_REQUESTED, IRA for this ComMChannel is updated and the referenced ComMChannel state machine is requested with FULL\_COM. If the local ComMUser release the request for this PNC, then the ComMChannel will be released, but the IRA of this ComMChannel will still have the corresponding PNC bit set to '1' as long as the PNC is externally requested. If a PNC refer to a ComMChannel by using the reference ComMChannelPerTxOnlyPnc (see [\[ECUC\\_ComM\\_00900\]](#page-189-0)), the ComMChannel is not referenced by another PNC via ComMChannelPerPnc and a wake up is detected, then the PNC statemachine will stay in PNC\_NO\_COMMUNICATION. (Please refer to **[\[SWS\\_ComM\\_01063](#page-36-0)**,

**[\[SWS\\_ComM\\_01064\]](#page-36-1)**, **[\[SWS\\_ComM\\_01065\]](#page-36-2)**, **[\[SWS\\_ComM\\_01066\]](#page-36-3)**)

request only PNCs without additionally requesting the NM.

ComMChannels and the according NM.

phase.

The transmission-only-PNC handling could be used e.g. for none PNC gateways to

The transmission only PNC handling could be used e.g. for PNC gateways to receive uni-directional PNC request (PNC1) on one channel (channel A) and forward the PNC request without requesting the NM on another channel (channel B). On channel B PNC1 is configured for bi-directional PNC handling, therefore a received PNC request for PNC1 is forwarded to channel A by considering to request the affected

55 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

*Note:* The reference ComMChannelPerTxOnlyPnc cannot be derived from a SystemDescriptionExtract. The reference from a PNC to a ComM channel via ComMChannelPerTxOnlyPnc could only be added manually within the integration

<span id="page-55-0"></span>**7.2 ComM channel state machine**

communication".⌋(SRS\_ModeMgm\_09243)

independently.⌋(SRS\_ModeMgm\_09080)

may be different, thus the controlling must be independent.

transceiver.

inactive.

related actions are executed.⌋(SRS\_ModeMgm\_09243)

**[SWS\_ComM\_00979]** ⌈If the optional PNC functionality is enabled (see ECUC\_ComM\_00883), all PNC actions shall be performed before the channel

<span id="page-55-2"></span>**[SWS\_ComM\_00980]** ⌈If the parameter ComMPncNmRequest is set to TRUE (see [ECUC\\_ComM\\_00886\)](#page-184-0), if the "FULL Communication" is requested due to a change in the PNC state machine to COMM\_PNC\_REQUESTED (see **[\[SWS\\_ComM\\_01068\]](#page-37-0)**) API Nm\_NetworkRequest() shall be called, even if the current state is already "Full

*Rationale:* It is the trigger to enable the NM to transmit the NM message immediately n-times (n=configurable) to ensure a wake up and a synchronization of the PNC

<span id="page-55-1"></span>**[SWS\_ComM\_00051]** ⌈ComM shall implement one channel state machine as shown in Figure [7](#page-56-1) with requirements as listed in Table [1](#page-57-0) for every communication channel

*Rationale for [SWS\\_ComM\\_00051:](#page-55-1)* Needed communication capability of channels

*Use Case for [SWS\\_ComM\\_00051:](#page-55-1)* On an ECU with CAN and LIN channel, only the LIN requires full communication to request e.g. sensor values while the CAN remains

56 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

ComM\_RequestComMode(<user>, COMM\_FULL\_COMMUNICATION) [Communication limitation enabled]

ComM\_BusSM\_BusSleepMode(ChX) [ComMNmVariant = SLAVE\_ACTIVE or SLAVE\_PASSIVE]

ComM\_Nm\_BusSleepMode(ChX)

Timer ComMLightTimeout has expired [ComMNmVariant = LIGHT]

> [ComMBusType = COMM\_BUS\_TYPE\_INTERNAL]

ComM\_RequestComMode(<user>, COMM\_NO\_COMMUNICATION)

Entering state: [SWS\\_ComM\\_00898,](#page-60-1) [SWS\\_ComM\\_00313,](#page-60-2) [SWS\\_ComM\\_00073,](#page-60-3)

In sub-state COMM\_NO\_COM\_NO\_PENDING\_REQUEST: [SWS\\_ComM\\_00875,](#page-61-0) [SWS\\_ComM\\_00876,](#page-61-1) [SWS\\_ComM\\_00893,](#page-61-2) [SWS\\_ComM\\_00894,](#page-61-3) [SWS\\_ComM\\_00694,](#page-62-0) [SWS\\_ComM\\_01014,](#page-62-1)

In sub-state COMM\_NO\_COM\_REQUEST\_PENDING: [SWS\\_ComM\\_00895](#page-62-3) [,SWS\\_ComM\\_00897](#page-62-4)

Entering state: [SWS\\_ComM\\_00071](#page-63-1) In state: [SWS\\_ComM\\_00877,](#page-63-2)

[SWS\\_ComM\\_00288](#page-60-4)

[SWS\\_ComM\\_01015](#page-62-2)

COMM\_FULL\_COMMUNICATION

ComM\_RequestComMode(<user>, COMM\_NO\_COMMUNICATION)

COMM\_FULL\_COM\_NETWORK\_REQUESTED COMM\_FULL\_COM\_READY\_SLEEP

ComM\_DCM\_ActiveDiagnostic(ChX)

Timer ComMTMinFullComModeDuration has

ComM\_RequestComMode(<user>, COMM\_FULL\_COMMUNICATION) [Communication limitation disabled]

No user request ComM\_RequestComMode(<user>, COMM\_FULL\_COMMUNICATION [ComMNmVariant =

[ComMNmVariant = PASSIVE | SLAVE\_PASSIVE]

Communication limitation requested [No active Diagnostic on ChX]

No user request ComM\_RequestComMode(<user>, COMM\_FULL\_COMMUNICATION) and No ComM\_DCM\_ActiveDiagnostic(ChX) [ComMNmVariant = FULL]

COMM\_NO\_COMMUNICATION

ComM\_Nm\_BusSleepMode(ChX)

ComM\_Nm\_NetworkMode(ChX)

COMM\_NO\_COM\_REQUEST\_PENDING COMM\_NO\_COM\_NO\_PENDING\_REQUEST

ComM\_DCM\_ActiveDiagnostic(ChX)

COMM\_FULL\_COMMUNICATION canceled

<span id="page-56-1"></span>**Figure 7: ComM channel state machine**

Pending request for

ComM\_RequestComMode(<user>, COMM\_FULL\_COMMUNICATION) [Communication limitation disabled]

ComM\_EcuM\_PNCWakeUpIndication(PNC)or ComM\_EcuM\_WakeUpIndication(ChX) or ComM\_Nm\_RestartIndication(ChX) or ComM\_Nm\_NetworkStartIndication(ChX)

COMM\_SILENT\_COMMUNICATION

ComM\_RequestComMode(<user>, COMM\_NO\_COMMUNICATION)

**State Section / Requirement**

COMM\_NO\_COMMUNICATION [7.2.2](#page-60-0)

COMM\_SILENT\_COMMUNICATION [7.2.3](#page-63-0)

ComM\_Nm\_PrepareBusSleepMode(ChX)

ComM\_DCM\_ActiveDiagnostic(ChX)

ComM\_RequestComMode(<user>, COMM\_FULL\_COMMUNICATION) [Communication limitation disabled]

ComM\_RequestComMode(<user>, COMM\_FULL\_COMMUNICATION)

SLAVE\_ACTIVE]

expired No user request ComM\_RequestComMode(<user>, COMM\_FULL\_COMMUNICATION) and No ComM\_DCM\_ActiveDiagnostic(ChX) [ComMNmVariant = LIGHT | NONE]

ComM state machine for Channel X ChX - Channel ID <user> - A user configured to ChX

ComM\_RequestComMode(<user>, COMM\_FULL\_COMMUNICATION)

<span id="page-56-0"></span>PNC - PNC Id

[EcuM entered RUN for the channel] [CommunicationAllowed=TRUE]

57 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

[SWS\\_ComM\\_00878](#page-63-3) [SWS\\_ComM\\_00295,](#page-63-4)

sub-state COMM\_FULL\_COM\_NETWORK\_REQUESTED:

[SWS\\_ComM\\_00870,](#page-66-1) [SWS\\_ComM\\_00665,](#page-65-3) [SWS\\_ComM\\_00888,](#page-67-0) [SWS\\_ComM\\_00889,](#page-66-2)

[SWS\\_ComM\\_00671,](#page-68-1) [SWS\\_ComM\\_00882,](#page-68-2)

[SWS\\_ComM\\_00893,](#page-61-2) [SWS\\_ComM\\_00894,](#page-61-3) [SWS\\_ComM\\_00694,](#page-62-0) [SWS\\_ComM\\_00875](#page-61-0) [SWS\\_ComM\\_00876,](#page-61-1) [SWS\\_ComM\\_01014,](#page-62-1)

[SWS\\_ComM\\_00882,](#page-68-2) [SWS\\_ComM\\_00883](#page-69-0)

[SWS\\_ComM\\_00610,](#page-68-0) [SWS\\_ComM\\_00671](#page-68-1)

[SWS\\_ComM\\_00877,](#page-63-2) [SWS\\_ComM\\_00878](#page-63-3)

Entering state: [SWS\\_ComM\\_00069](#page-64-1) In state: [SWS\\_ComM\\_00637,](#page-65-0)

In sub-state: [SWS\\_ComM\\_00869,](#page-66-0)

sub-state COMM\_FULL\_COM\_READY\_SLEEP Entering sub-state: [SWS\\_ComM\\_00133](#page-67-3) In sub-state: [SWS\\_ComM\\_00610,](#page-68-0)

[SWS\\_ComM\\_00296](#page-63-5)

[SWS\\_ComM\\_00826](#page-65-1)

[SWS\\_ComM\\_00890](#page-67-1)

[SWS\\_ComM\\_00883](#page-69-0)

[SWS\\_ComM\\_01015](#page-62-2)

[SWS\\_ComM\\_00665](#page-65-3)

[SWS\\_ComM\\_00826](#page-65-1)

[SWS\\_ComM\\_00637](#page-65-0)

[SWS\\_ComM\\_00296](#page-63-5)

[SWS\\_ComM\\_00295](#page-63-4)

<span id="page-57-0"></span>Table 1: Link to detailed explanation of the channel state machine resp. transition

[7.2.4.1](#page-65-2)

[7.2.4.2](#page-67-2)

COMM\_FULL\_COMMUNICATION [7.2.4](#page-64-0)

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

58 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

<span id="page-58-0"></span>**[SWS\_ComM\_00879]** ⌈The ComM channel state machine shall consist of the three main states corresponding to the Communication Modes: COMM\_NO\_COMMUNICATION, COMM\_SILENT\_COMMUNICATION and

<span id="page-58-1"></span>**[SWS\_ComM\_00880]** ⌈The COMM\_FULL\_COMMUNICATION state shall have two sub-states COMM\_FULL\_COM\_NETWORK\_REQUESTED and

**[SWS\_ComM\_00881]** ⌈The COMM\_NO\_COMMUNICATION state shall have two sub-states COMM\_NO\_COM\_REQUEST\_PENDING and

*Rationale for [SWS\\_ComM\\_00879](#page-58-0) and [SWS\\_ComM\\_00880:](#page-58-1)* COMM\_FULL\_COM\_READY\_SLEEP and COMM\_SILENT\_COMMUNICATION are necessary to synchronize a communication shutdown on the bus. If only one ECU switches the communication off, the others store errors because this ECU stops

*Comment*: The main states present an abstracted status of communication capabilities per channel, which are in focus of the users' interests. The sub-states represent intermediate states, which perform activities to support a synchronized

**[SWS\_ComM\_00485]** ⌈The default state for each ComM channel state machine shall

<span id="page-58-2"></span>**[SWS\_ComM\_00896]** ⌈Each ComM channel state machine shall only evaluate its corresponding communication status flag CommunicationAllowed according to

A ComM\_CommunicationAllowed(<channel>,FALSE) [\(SWS\\_ComM\\_00871\)](#page-124-1) indication has no visible effect if the channel is not in sub-state COMM\_NO\_COM\_REQUEST\_PENDING, i.e. ComM channel state machine will not immediately change to state COMM\_NO\_COMMUNICATION if in another state as e.g.

**[SWS\_ComM\_00472]** ⌈Main state changes (see [SWS\\_ComM\\_00879\)](#page-58-0) shall be indicated to the users with the corresponding notifications (see section [8.6.1.5](#page-129-0) and [8.6.1.6\)](#page-130-0). Exception: Default state after initialization, see

*Comment*: If more than one user is related to the corresponding channel state

**[SWS\_ComM\_00191]** ⌈The internal functionality of the ComM channel state machine(s) shall be invisible for the users. The user neither needs nor shall get any

machine, the ComM module has to perform a Fan-out to all users.

COMM\_FULL\_COMMUNICATION. ⌋(SRS\_ModeMgm\_09083)

sending application signals.

*Rationale for [SWS\\_ComM\\_00896:](#page-58-2)*

COMM\_FULL\_COMMUNICATION

[SWS\\_ComM\\_00313.](#page-60-2)⌋(SRS\_ModeMgm\_09085)

COMM\_FULL\_COM\_READY\_SLEEP. ⌋(SRS\_ModeMgm\_09083)

transition with external partners and managing protocols (e.g. NM)

[SWS\\_ComM\\_00884](#page-31-0) in sub-state COMM\_NO\_COM\_REQUEST\_PENDING.⌋()

be COMM\_NO\_COMMUNICATION.⌋(SRS\_ModeMgm\_09083)

COMM\_NO\_COM\_NO\_PENDING\_REQUEST⌋(SRS\_ModeMgm\_09083)

59 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

**NM** (COMM\_NM\_VARIANT=FULL)

requested

requested

released

released

information about the internal mechanisms and rules (e.g. "highest wins" strategy) of

An overview of the requested communication capabilities in the Corresponding Mode

**Message Reception**

On On Bus communication

[SWS\_ComM\_01056] ⌈Requests for communication mode COMM\_FULL\_COMMUNICATION\_WITH\_WAKEUP\_REQUEST shall be handled as request for COMM\_FULL\_COMMUNICATION within the ComM channel state machine. Deviations of ComM channel machine state transitions and behavior within

*Note for section 7.1.1 - 7.1.3:* Each ComM channel state machine is responsible to handle one channel/network with a connected Bus State Manager ("corresponding" =

*Note for section 7.1.1 - 7.1.3:* The ComM module contains one or several ComM channel state machine(s). ComM channel state machine communicates directly with its connected Bus State Manager, other interfaces are handled by the ComM

A ComM channel could reference other ComM channels. The reference is configurable by setting ComMManageReference (see [ECUC\\_ComM\\_00893\)](#page-181-0). The source ComM channel of a ComMManageReference is called "managing channel" and the target ComM channel is called "managed channel". A managing channel could reference 0..n managed channels. A managed channel could be referenced by

This is used to support use cases, were a managing channel handle the interaction

ComMNmVariant of a managing channel is set to FULL (see

*Note:* The following limitation have to be considered for a managing channel:

*Note:* The following limitations have to be considered for a managed channel:

<span id="page-59-1"></span>Table 2: Granted communication capabilities in the corresponding modes

**Transmission**

COMM\_FULL\_COMMUNICATION On On Bus communication

COMM\_SILENT\_COMMUNICATION Off On Bus communication

COMM\_NO\_COMMUNICATION Off Off Bus communication

the channel/network the ComM channel state machine is responsible for).

the states are specified explicitly.⌋(SRS\_ModeMgm\_09268)

**7.2.1 ComM managed and managing channels**

with the NM module and the managed channel has no NM.

exclusively 1 managing channel.

[ECUC\\_ComM\\_00568\)](#page-183-1)

the ComM channel state machine.⌋()

is shown in Table [2.](#page-59-1)

**Communication Mode Message** 

COMM\_FULL\_COMMUNICATION\_WIT

H\_WAKEUP\_REQUEST

<span id="page-59-0"></span>module.

60 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

AUTOSAR CP R22-11

**Wake-up/Restart capability**

Request the lower layer to trigger a wake-up on

 User/diagnostic request Network indication

 User/diagnostic request Passive wake-up

N/A

the network

ComMNmVariant of a managed channel is set to LIGHT, since the managing

<span id="page-60-1"></span>**[SWS\_ComM\_00898]** ⌈On entering state COMM\_NO\_COMMUNICATION the ComM channel state machine shall go to sub-state

<span id="page-60-2"></span>**[SWS\_ComM\_00313]** ⌈On entering state COMM\_NO\_COMMUNICATION by default after initialization, ComM module shall not indicate the mode change to users via

*Rationale for [SWS\\_ComM\\_00313](#page-60-2)*: The RTE is not yet initialized at this point in time.

<span id="page-60-3"></span>**[SWS\_ComM\_00073]** ⌈On entering state COMM\_NO\_COMMUNICATION the ComM channel state machine shall switch off the transmission and reception capability. This shall be performed by the ComM channel state machine requesting the corresponding Communication Mode from the Bus State Manager module (<Bus>SM\_RequestComMode(network:=<channel state machine's network>, mode:= COMM\_NO\_COMMUNICATION), see SWS\_ComM\_00829)*.*⌋()

*Rationale for [SWS\\_ComM\\_00073:](#page-60-3)* The COMM\_NO\_COMMUNICATION mode forbids sending and receiving of bus communication PDUs for the corresponding channels.

module, Nm\_NetworkRelease()*.*⌋(SRS\_ModeMgm\_09132)

<span id="page-60-4"></span>**[SWS\_ComM\_00288]** ⌈On entering state COMM\_NO\_COMMUNICATION and configuration parameter ComMNmVariant=FULL (see [ECUC\\_ComM\\_00568\)](#page-183-1) the ComM module shall request release of the network from the Network Management

*Note:* Nm\_NetworkRelease is needed if ComM has requested the NM (Nm\_NetworkRequest or Nm\_PassiveStartup) for that channel before and has not

*Rationale for [SWS\\_ComM\\_00073](#page-60-3)*, *[SWS\\_COMM\\_00288](#page-60-4)* , *[SWS\\_ComM\\_00875](#page-61-0)* and

*[SWS\\_ComM\\_00876](#page-61-1)*: FlexRay shutdown cannot be interrupted to avoid partial

COMM\_GATEWAY\_TYPE\_ACTIVE nor COMM\_GATEWAY\_TYPE\_PASSIVE

channel is responsible for the interaction with the NmChannel (see

ComMPncGatewayType of a managed channel is neither set to

[ECUC\\_ComM\\_00568\)](#page-183-1)

(see [ECUC\\_ComM\\_00842\)](#page-179-0)

COMM\_NO\_COM\_NO\_PENDING\_REQUEST.⌋()

RTE or BswM.⌋()

yet released it.

Manager module.

networks.

<span id="page-60-0"></span>**7.2.2 Behavior in state COMM\_NO\_COMMUNICATION**

61 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

*Comment*: In state COMM\_NO\_COMMUNICATION ComM channel state machine may not request bus communication for the configured channel from the Bus State

*Use Case for above Comment*: The ECU is performing control functions locally

*Comment*: The communication mode is local for one channel, thus the ECU may still

**[SWS\_ComM\_00875]** ⌈In sub-state COMM\_NO\_COM\_NO\_PENDING\_REQUEST and user requests COMM\_FULL\_COMMUNICATION and communication limitation is disabled (see Section [7.4.1\)](#page-72-1), the ComM channel state machine shall immediately

<span id="page-61-1"></span>**[SWS\_ComM\_00876]** ⌈In sub-state COMM\_NO\_COM\_NO\_PENDING\_REQUEST ,configuration parameter ComMNmVariant=FULL|LIGHT|NONE (see [ECUC\\_ComM\\_00568\)](#page-183-1) and DCM indicate ComM\_DCM\_ActiveDiagnostic (see [SWS\\_ComM\\_00873\)](#page-122-1), the ComM channel state machine shall immediately switch to

*Rationale for [SWS\\_ComM\\_00876:](#page-61-1)* A potential communication limitation (see Section

*Note for [SWS\\_ComM\\_00876:](#page-61-1)* For diagnostic activation it is assumed that diagnostic tester keeps the bus awake, therefore no special handling needed for managed

<span id="page-61-2"></span>**[SWS\_ComM\_00893]** ⌈If ComM\_EcuM\_WakeUpIndication is called in sub-state COMM\_NO\_COM\_NO\_PENDING\_REQUEST and configuration parameter ComMSynchronousWakeUp is set to FALSE (see [ECUC\\_ComM\\_00695\)](#page-167-0), the ComM module shall switch the requested ComM channel state machine (resp. channels) to sub-state COMM\_NO\_COM\_REQUEST\_PENDING. If the indicated ComM channel is a managed channel, then the ComM channel state machine of the referencing managing channel (see [ECUC\\_ComM\\_00893\)](#page-181-0) shall also be switched to sub-state

<span id="page-61-3"></span>**[SWS\_ComM\_00894]** ⌈In sub-state COMM\_NO\_COM\_NO\_PENDING\_REQUEST and the NM module indicates a restart, ComM\_Nm\_RestartIndication() [SWS\\_ComM\\_00792,](#page-118-0) the ComM channel state machine shall immediately switch to

*Rationale for [SWS\\_ComM\\_00893](#page-61-2) and [SWS\\_ComM\\_00894:](#page-61-3)* It must be guaranteed

sub-state COMM\_NO\_COM\_REQUEST\_PENDING. ⌋(SRS\_ModeMgm\_09087)

that communication starts as soon as possible after a bus wake up.

[7.4.1\)](#page-72-1) shall temporarily be inactive during an active diagnostic session (see

COMM\_NO\_COM\_REQUEST\_PENDING.⌋(SRS\_ModeMgm\_09087)

without participation in bus communication.

<span id="page-61-0"></span>**7.2.2.1 COMM\_NO\_COM\_NO\_PENDING\_REQUEST sub-state**

switch to sub-state COMM\_NO\_COM\_REQUEST\_PENDING.⌋()

sub-state COMM\_NO\_COM\_REQUEST\_PENDING.⌋()

communicate via other channels.

[SWS\\_ComM\\_00182\)](#page-73-0)

channels.

62 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

*Comment*: The ComM channel state machine switches immediately to sub-state COMM\_FULL\_COM\_NETWORK\_REQUESTED after entering the COMM\_FULL\_COMMUNICATION state. If no user requests COMM\_FULL\_COMMUNICATION mode, the AUTOSAR NM resp. the ComM module

timer for ComMTMinFullComModeDuration([ECUC\\_ComM\\_00557\)](#page-167-1) prevent toggling between COMM\_NO\_COMMUNICATION and COMM\_FULL\_COMMUNICATION to overcome the init-/start-up time of the system, before possible user requests occur.

<span id="page-62-0"></span>**[SWS\_ComM\_00694]** ⌈If ComM\_EcuM\_WakeUpIndication is called in sub-state COMM\_NO\_COM\_NO\_PENDING\_REQUEST and configuration parameter ComMSynchronousWakeUp is set to TRUE (see [ECUC\\_ComM\\_00695\)](#page-167-0), the ComM module shall switch all ComM channel state machines (resp. channels) to sub-state

<span id="page-62-1"></span>**[SWS\_ComM\_01014]** ⌈If ComM\_EcuM\_PNCWakeUpIndication(<PNC>) (see SWS\_ComM\_91001) is called in sub-state COMM\_NO\_COM\_NO\_PENDING\_REQUEST and configuration parameters ComMSynchronousWakeUp is set to FALSE (see [ECUC\\_ComM\\_00695\)](#page-167-0) and ComMPncSupport is set to TRUE (see [ECUC\\_ComM\\_00839\)](#page-165-0), the ComM module shall switch these ComM channel state machines (resp. channels) which are referenced by the PNC to sub-state

*Note for [SWS\\_ComM\\_01014:](#page-62-1)* This includes ComM channel state machines of managing channels, which are referenced by the indicated managed channels, as

<span id="page-62-2"></span>**[SWS\_ComM\_01015]** ⌈If ComM\_EcuM\_PNCWakeUpIndication(<PNC>) (see SWS\_ComM\_91001) is called in sub-state COMM\_NO\_COM\_NO\_PENDING\_REQUEST and configuration parameters ComMSynchronousWakeUp is set to TRUE (see [ECUC\\_ComM\\_00695\)](#page-167-0) and ComMPncSupportis set to TRUE (see [ECUC\\_ComM\\_00839\)](#page-165-0), the ComM module shall switch all ComM channel state machines (resp. channels) to sub-state COMM\_NO\_COM\_REQUEST\_PENDING.⌋(

**[SWS\_ComM\_00895]** ⌈In sub-state COMM\_NO\_COM\_REQUEST\_PENDING the ComM channel state machine shall evaluate its corresponding CommunicationAllowed flag, stored and set according to [SWS\\_ComM\\_00884](#page-31-0) and [SWS\\_ComM\\_00885.](#page-31-1) If evaluated to CommunicationAllowed is set to TRUE, the ComM channel state

<span id="page-62-4"></span>**[SWS\_ComM\_00897]** ⌈In sub-state COMM\_NO\_COM\_REQUEST\_PENDING and no longer any valid pending request for COMM\_FULL\_COMMUNICATION, the ComM channel state machine shall switch back to default sub-state

*Rationale for [SWS\\_ComM\\_00897:](#page-62-4)* This enable the possibility to switch back to default sub-state if communication for some reason was never allowed. E.g. transition to COMM\_NO\_COM\_REQUEST\_PENDING triggered by user request for

machine shall immediately switch to state COMM\_FULL\_COMMUNICATION.⌋()

COMM\_NO\_COM\_NO\_PENDING\_REQUEST.⌋(SRS\_ModeMgm\_09083)

ComM\_RequestComMode(<user>,COMM\_FULL\_COMMUNICATION)(see

COMM\_NO\_COM\_REQUEST\_PENDING. ⌋ (SRS\_ModeMgm\_09248)

COMM\_NO\_COM\_REQUEST\_PENDING.⌋(SRS\_ModeMgm\_09248)

ComMPncS reference always both types (see [31] constr\_3484)

<span id="page-62-3"></span>**7.2.2.2 COMM\_NO\_COM\_REQUEST\_PENDING sub-state**

SRS\_ModeMgm\_09248)

63 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

[SWS\\_ComM\\_00871\)](#page-124-1) or DCM indicated ComM\_DCM\_ActiveDiagnostic(<channel>) (see [SWS\\_ComM\\_00873\)](#page-122-1), but now canceled with ComM\_RequestComMode(<user>,COMM\_NO\_COMMUNICATION) (see [SWS\\_ComM\\_00871\)](#page-124-1) or DCM ComM\_DCM\_InactiveDiagnostic(<channel>)

<span id="page-63-1"></span>**[SWS\_ComM\_00071]** ⌈On entering state COMM\_SILENT\_COMMUNICATION the ComM channel state machine shall switch off the transmission capability (and keep reception capability on). This shall be performed by the ComM channel state machine requesting the corresponding Communication Mode from the Bus State Manager module (<Bus>SM\_RequestComMode(network:=<channel state machine's network>, mode:= COMM\_SILENT\_COMMUNICATION), see

*Rationale for [SWS\\_ComM\\_00071:](#page-63-1)* The COMM\_SILENT\_COMMUNICATION mode permits receiving of bus communication PDUs and forbids sending of bus

*Comment:* It may happen that nothing is received (e.g. during bus off) despite

*Use Case*: Shut down coordination with means of the NM module (prepare bus sleep

<span id="page-63-2"></span>**[SWS\_ComM\_00877]** ⌈In state COMM\_SILENT\_COMMUNICATION and user requests COMM\_FULL\_COMMUNICATION and communication limitation is disabled (see Section [7.4.1\)](#page-72-1), the ComM channel state machine shall switch to state

<span id="page-63-3"></span>**[SWS\_ComM\_00878]** ⌈In state COMM\_SILENT\_COMMUNICATION ,configuration parameter ComMNmVariant=FULL|LIGHT|NONE [\(ECUC\\_ComM\\_00568\)](#page-183-1) and DCM indicate ComM\_DCM\_ActiveDiagnostic([SWS\\_ComM\\_00873\)](#page-122-1), the ComM

*Rationale for [SWS\\_ComM\\_00878:](#page-63-3)* A potential communication limitation (see Section

<span id="page-63-4"></span>**[SWS\_ComM\_00295]** ⌈In state COMM\_SILENT\_COMMUNICATION and the Network Manager module indicates ComM\_Nm\_BusSleepMode()([SWS\\_ComM\\_00392\)](#page-118-1), the ComM channel state machine shall switch to state COMM\_NO\_COMMUNICATION.⌋()

channel state machine shall switch to state COMM\_FULL\_COMMUNICATION.⌋()

[7.4.1\)](#page-72-1) shall temporarily be inactive during an active diagnostic session, see

**7.2.3 Behaviour in state COMM\_SILENT\_COMMUNICATION**

COMM\_FULL\_COMMUNICATION.⌋(SRS\_ModeMgm\_09246)

<span id="page-63-0"></span>(see [SWS\\_ComM\\_00874\)](#page-122-2).

SWS\_ComM\_00829).⌋()

communication PDUs.

[SWS\\_ComM\\_00182](#page-73-0)

state).

receiving capability is switched on.

64 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

<span id="page-63-5"></span>**[SWS\_ComM\_00296]** ⌈In state COMM\_SILENT\_COMMUNICATION and the Network Manager module indicates ComM\_Nm\_NetworkMode() [\(SWS\\_ComM\\_00390\)](#page-117-0), the

ComM channel state machine shall switch to state COMM\_FULL\_COMMUNICATION

<span id="page-64-2"></span>**[SWS\_ComM\_00899]** ⌈On entering state COMM\_FULL\_COMMUNICATION the ComM channel state machine shall go to sub-state COMM\_FULL\_COM\_NETWORK\_REQUESTED, if not a specific sub-state is specified in

*Rationale for [SWS\\_ComM\\_00899:](#page-64-2)* When switching from COMM\_SILENT\_COMMUNICATION, the ComM channel state machine can switch directly to sub-state COMM\_FULL\_COM\_READY\_SLEEP, if specified in the transition,

<span id="page-64-1"></span>**[SWS\_ComM\_00069]** ⌈ On entering state COMM\_FULL\_COMMUNICATION the ComM channel state machine shall switch on the transmission and reception capability. This shall be performed by the ComM channel state machine requesting the

- If Communication Mode COMM\_FULL\_COMMUNICATION was requested , then <Bus>SM\_RequestComMode(network:=<channel state machine's

- If Communication Mode COMM\_FULL\_COMMUNICATION\_WITH\_WAKEUP\_REQUEST was requested and ComMWakeupSleepRequestEnabled of the ComM channel is set to TRUE, then <Bus>SM\_RequestComMode(network:=<channel state machine's network>, mode:=

COMM\_FULL\_COMMUNICATION\_WITH\_WAKEUP\_REQUEST) shall be called - If Communication Mode COMM\_FULL\_COMMUNICATION\_WITH\_WAKEUP\_REQUEST was requested and ComMWakeupSleepRequestEnabled of the ComM channel is set to FALSE or not available, then <Bus>SM\_RequestComMode(network:=<channel state machine's network>, mode:= COMM\_FULL\_COMMUNICATION)

network>, mode:= COMM\_FULL\_COMMUNICATION) shall be called

corresponding Communication Mode from the Bus State Manager module:

<span id="page-64-0"></span>and sub-state COMM\_FULL\_COM\_READY\_SLEEP.⌋()

the transition.⌋()

see [SWS\\_ComM\\_00296.](#page-63-5)

shall be called

⌋(SRS\_ModeMgm\_09268)

**7.2.4 Behaviour in state COMM\_FULL\_COMMUNICATION**

65 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

*Rationale for [SWS\\_ComM\\_00069:](#page-64-1)* The COMM\_FULL\_COMMUNICATION or COMM\_FULL\_COMMUNICATION\_WITH\_WAKEUP\_REQUEST mode permits sending

**[SWS\_ComM\_01057]** ⌈ Every time a ComM channel is requested with COMM\_FULL\_COMMUNICATION\_WITH\_WAKEUP\_REQUEST and ComMWakeupSleepRequestEnabled of the ComM channel is set to TRUE, ComM

and receiving of bus communication PDUs for the corresponding channels.

shall request the corresponding network of the ComM channel by calling

<Bus>SM\_RequestComMode(COMM\_FULL\_COMMUNICATION\_WITH\_WAKEUP\_ \_REQUEST), even if the ComM channel is already in state COMM\_FULL\_COMMUNICATION. If ComMWakeupSleepRequestEnabled of the ComM channel is set to FALSE or not available, the ComM shall ignore the

*Note:* The re-trigger of the <Bus>SM state machine is used to trigger a wake-up on the network, if the used hardware is supporting such a functionality (e.g. Ethernet

<span id="page-65-0"></span>**[SWS\_ComM\_00637]** ⌈In state COMM\_FULL\_COMMUNICATION and the Network Manager module indicates ComM\_Nm\_BusSleepMode() [\(SWS\\_ComM\\_00392\)](#page-118-1), the ComM channel state machine shall switch to state COMM\_NO\_COMMUNICATION.⌋()

*Rationale for [SWS\\_ComM\\_00637:](#page-65-0)* A user may request to keep the bus awake "too late" (NM is not able to send a vote to keep the bus awake because the cluster

**[SWS\_ComM\_01018]**⌈ In state COMM\_FULL\_COMMUNICATION and configuration parameter ComMNmVariant=SLAVE\_ACTIVE | SLAVE\_PASSIVE and the Bus State Manager module indicates ComM\_BusSm\_BusSleepMode() (see SWS\_ComM\_91000), the ComM channel state machine shall switch to state COMM\_NO\_COMMUNICATION.⌋(SRS\_ModeMgm\_09266, SRS\_ModeMgm\_09267)

<span id="page-65-1"></span>**[SWS\_ComM\_00826]**⌈ In COMM\_FULL\_COMMUNICATION and configuration parameter ComMNmVariant=FULL|PASSIVE [\(ECUC\\_ComM\\_00568\)](#page-183-1) and the Network Manager module indicates ComM\_Nm\_PrepareBusSleepMode() [\(SWS\\_ComM\\_00391\)](#page-117-1), the ComM state machine shall switch to state

*Rationale for [SWS\\_ComM\\_00826](#page-65-1)*: ComM\_Nm\_PrepareBusSleepMode() cannot be received before an active request is released via Nm\_NetworkRelease(), and a PASSIVE channel cannot be woken up by an active wake-up, therefore it is safe to

**[SWS\_ComM\_00886]** ⌈On entering sub-state COMM\_FULL\_COM\_NETWORK\_REQUESTED and configuration parameter ComMNmVariant=LIGHT|NONE [\(ECUC\\_ComM\\_00568\)](#page-183-1), the timer for

<span id="page-65-3"></span>**[SWS\_ComM\_00665]** ⌈On entering sub-state COMM\_FULL\_COM\_NETWORK\_REQUESTED from COMM\_NO\_COM\_REQUEST\_PENDING and EcuM module has indicated a wake-up by ComM\_EcuM\_WakeUpIndication(<channel>) (see [SWS\\_ComM\\_00275\)](#page-123-1) or by ComM\_EcuM\_PNCWakeUpIndication(<PNC>) (see SWS\_ComM\_91001), the

ComMTMinFullComModeDuration ([ECUC\\_ComM\\_00557\)](#page-167-1) shall be started.⌋()

request.⌋(SRS\_ModeMgm\_09268)

already agreed to shutdown).

COMM\_SILENT\_COMMUNICATION.⌋()

assume that the transition is always valid.

<span id="page-65-2"></span>**7.2.4.1 COMM\_FULL\_COM\_NETWORK\_REQUESTED sub-state**

hardware compliant to OA TC10 (see [33]))

66 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

ComM module shall request Nm\_PassiveStartup(<channel>) from the Network Management. If the indicated ComM channel is a managed channel, the ComM module shall request Nm\_PassiveStartup(<referencing managing

**[SWS\_ComM\_01016]**⌈ If the indicated ComM channel is a managed channel, the ComM module shall request Nm\_PassiveStartup(<referencing managing

**[SWS\_ComM\_00902]** ⌈On entering sub-state COMM\_FULL\_COM\_NETWORK\_REQUESTED and Nm module has indicated a restart, ComM\_Nm\_RestartIndication(<channel>) [\(SWS\\_ComM\\_00792\)](#page-118-0), the ComM module shall request Nm\_PassiveStartup(<channel>) from the Network

<span id="page-66-3"></span>**[SWS\_ComM\_00903]** ⌈On entering sub-state COMM\_FULL\_COM\_NETWORK\_REQUESTED and Nm module has indicated a Network start, ComM\_Nm\_NetworkStartIndication(<channel>) [\(SWS\\_ComM\\_00383\)](#page-115-2), the ComM module shall request Nm\_PassiveStartup(<channel>) from the

This is not a "normal" transition to COMM\_FULL\_COMMUNICATION, ComM handle ComM\_Nm\_NetworkStartIndication() as "race condition" error (see section

<span id="page-66-0"></span>**[SWS\_ComM\_00869]** ⌈On entering sub-state COMM\_FULL\_COM\_NETWORK\_REQUESTED from another state or substate, if configuration parameter ComMNmVariant=FULL [\(ECUC\\_ComM\\_00568\)](#page-183-1) and if a user has requested

([SWS\\_ComM\\_00110\)](#page-99-1) the ComM module shall request Nm\_NetworkRequest(<channel>) from the Network Management for the

*Note:* Additionally Nm\_NetworkRequest may be invoked due to [SWS\\_ComM\\_00980.](#page-55-2)

<span id="page-66-1"></span>**[SWS\_ComM\_00870]** ⌈On entering sub-state COMM\_FULL\_COM\_NETWORK\_REQUESTED, if configuration parameter ComMNmVariant=FULL [\(ECUC\\_ComM\\_00568\)](#page-183-1) and the DCM has indicated ComM\_DCM\_ActiveDiagnostic(<channel>) [\(SWS\\_ComM\\_00873\)](#page-122-1), the ComM module shall request Nm\_NetworkRequest(<channel>) from the Network

Management for the corresponding NM channel.⌋(SRS\_ModeMgm\_00049)

ComM\_RequestComMode(<user>,COMM\_FULL\_COMMUNICATION)

corresponding NM channel.⌋(SRS\_ModeMgm\_00049)

channel>) (see [ECUC\\_ComM\\_00893\)](#page-181-0) from the Network Management.⌋()

channel>) (see [ECUC\\_ComM\\_00893\)](#page-181-0) from the Network Management.⌋()

Management⌋()

[7.7.1\)](#page-78-1)

Network Management⌋()

*Comment for [SWS\\_ComM\\_00903:](#page-66-3)*

67 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

<span id="page-66-2"></span>**[SWS\_ComM\_00889]** ⌈In sub-state COMM\_FULL\_COM\_NETWORK\_REQUESTED and configuration parameter ComMNmVariant=LIGHT|NONE [\(ECUC\\_ComM\\_00568\)](#page-183-1) and timer for ComMTMinFullComModeDuration([ECUC\\_ComM\\_00557\)](#page-167-1) has expired and no user request

ComM\_RequestComMode(<user>,COMM\_FULL\_COMMUNICATION) and the DCM does not indicate ComM\_DCM\_ActiveDiagnostic(<channel>)[\(SWS\\_ComM\\_00873\)](#page-122-1), the ComM channel state machine shall switch to sub-state COMM\_FULL\_COM\_READY\_SLEEP.⌋()

As long as timer for ComMTMinFullComModeDuration has not expired the sub-

<span id="page-67-0"></span>**[SWS\_ComM\_00888]** ⌈In sub-state COMM\_FULL\_COM\_NETWORK\_REQUESTED and configuration parameter ComMNmVariant=FULL (see [ECUC\\_ComM\\_00568\)](#page-183-1) and no user request ComM\_RequestComMode(<user>,COMM\_FULL\_COMMUNICATION) and the DCM does not indicate ComM\_DCM\_ActiveDiagnostic(<channel>)(see [SWS\\_ComM\\_00873\)](#page-122-1), the ComM channel state machine shall switch to sub-state

No timer needed if AUTOSAR NM is used. This avoids redundant functionality

**[SWS\_ComM\_01017]** ⌈ In sub-state COMM\_FULL\_COM\_NETWORK\_REQUESTED and configuration parameter ComMNmVariant=SLAVE\_ACTIVE [\(ECUC\\_ComM\\_00568\)](#page-183-1) and no user request ComM\_RequestComMode(<user>,COMM\_FULL\_COMMUNICATION), the ComM channel state machine shall switch to sub-state

**[SWS\_ComM\_00915]** ⌈ In sub-state COMM\_FULL\_COM\_NETWORK\_REQUESTED and configuration parameter ComMNmVariant=PASSIVE | SLAVE\_PASSIVE [\(ECUC\\_ComM\\_00568\)](#page-183-1), the ComM channel state machine shall switch to sub-state

<span id="page-67-1"></span>**[SWS\_ComM\_00890]** ⌈In sub-state COMM\_FULL\_COM\_NETWORK\_REQUESTED and the DCM does not indicate ComM\_DCM\_ActiveDiagnostic(<channel>)(see [SWS\\_ComM\\_00873\)](#page-122-1) and communication limitation is requested (see section [7.4.1\)](#page-72-1), ComM channel state machine shall immediately switch to sub-state COMM\_FULL\_COM\_READY\_SLEEP and cancel the timer for

*Rationale for [SWS\\_ComM\\_00889:](#page-66-2)*

state shall be kept, to prevent toggling.

COMM\_FULL\_COM\_READY\_SLEEP.⌋()

ComMTMinFullComModeDuration.⌋()

<span id="page-67-3"></span><span id="page-67-2"></span>**7.2.4.2 COMM\_FULL\_COM\_READY\_SLEEP sub-state**

Management for the corresponding NM channels.⌋()

because AUTOSAR NM also ensures this functionality

COMM\_FULL\_COM\_READY\_SLEEP.⌋(SRS\_ModeMgm\_09266)

COMM\_FULL\_COM\_READY\_SLEEP.⌋(SRS\_ModeMgm\_09267)

*Rationale for [SWS\\_ComM\\_00888:](#page-67-0)*

68 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

**[SWS\_ComM\_00133]** ⌈On entering sub-state COMM\_FULL\_COM\_READY\_SLEEP and configuration parameter ComMNmVariant=FULL (see [ECUC\\_ComM\\_00568\)](#page-183-1), the ComM module shall request Nm\_NetworkRelease() from the Network

**[SWS\_ComM\_00891]** ⌈On entering sub-state COMM\_FULL\_COM\_READY\_SLEEP and configuration parameter ComMNmVariant=LIGHT (see [ECUC\\_ComM\\_00568\)](#page-183-1), the

<span id="page-68-0"></span>**[SWS\_ComM\_00610]** ⌈In sub-state COMM\_FULL\_COM\_READY\_SLEEP and configuration parameter ComMNmVariant=LIGHT (see [ECUC\\_ComM\\_00568\)](#page-183-1), this ComMChannel has no PNC relation (either ComMPncSupport is set to FALSE or this ComMChannel is not referenced by a PNC) and the timer for ComMNmLightTimeout (see [ECUC\\_ComM\\_00606\)](#page-183-2) has expired, the ComM channel

<span id="page-68-3"></span>**[SWS\_ComM\_01095]** ⌈In sub-state COMM\_FULL\_COM\_READY\_SLEEP and configuration parameter ComMNmVariant=LIGHT (see [ECUC\\_ComM\\_00568\)](#page-183-1), this ComMChannel is referenced by a PNC and the timer for ComMNmLightTimeout (see [ECUC\\_ComM\\_00606\)](#page-183-2) has expired, the ComM channel state machine shall switch to state COMM\_NO\_COMMUNICATION as soon as all referencing PNCs reside

*Note:* **[\[SWS\\_ComM\\_01095\]](#page-68-3)** prevents a ComMChannel to transit to COMM\_NO\_COMMUNICATION, if this ComMChannel acts in the role of a managed channel, this ComMChannel is referenced by at least one PNC and the PNC is

<span id="page-68-4"></span>**[SWS\_ComM\_01096]**⌈ In sub-state COMM\_FULL\_COM\_READY\_SLEEP and configuration parameter ComMNmVariant=LIGHT (see [ECUC\\_ComM\\_00568\)](#page-183-1), this ComMChannel act in role of an managed channel and is referenced by a ComMChannel in the role of a managing channel but not referenced by any PNC and the timer for ComMNmLightTimeout (see [ECUC\\_ComM\\_00606\)](#page-183-2) has expired, the ComM channel state machine shall switch to state COMM\_NO\_COMMUNICATION as soon as the referencing ComMChannel (managing channel) transit to

*Note:* **[\[SWS\\_ComM\\_01096\]](#page-68-4)** prevents a ComMChannel to transit to COMM\_NO\_COMMUNICATION, if this ComMChannel acts in the role of a managed channel, this ComMChannel is referenced by a ComMChannel in the role of a managing channel without any referencing PNC and this ComMChannel is requested

<span id="page-68-1"></span>**[SWS\_ComM\_00671]** ⌈In sub-state COMM\_FULL\_COM\_READY\_SLEEP and configuration parameter ComMBusType=COMM\_BUS\_TYPE\_INTERNAL [\(ECUC\\_ComM\\_00567\)](#page-174-1), the ComM channel state machine shall immediately switch

<span id="page-68-2"></span>**[SWS\_ComM\_00882]** ⌈In sub-state COMM\_FULL\_COM\_READY\_SLEEP and a user request COMM\_FULL\_COMMUNICATION and communication limitation is disabled (see Section [7.4.1\)](#page-72-1), the ComM channel state machine shall immediately switch to

passively (ComM channel statemachine reside in COMM\_READY\_SLEEP).

timer for ComMNmLightTimeout (see [ECUC\\_ComM\\_00606\)](#page-183-2) shall be started.⌋()

state machine shall switch to state COMM\_NO\_COMMUNICATION.⌋()

requested passively (PNC reside in COMM\_PNC\_READY\_SLEEP).

in COMM\_PNC\_NO\_COMMUNICATION.⌋()

COMM\_PNC\_NO\_COMMUNICATION.⌋()

to state COMM\_NO\_COMMUNICATION.⌋()

sub-state COMM\_FULL\_COM\_NETWORK\_REQUESTED.⌋()

69 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

<span id="page-69-0"></span>**[SWS\_ComM\_00883]** ⌈In sub-state COMM\_FULL\_COM\_READY\_SLEEP, configuration parameter ComMNmVariant=FULL|LIGHT|NONE [\(ECUC\\_ComM\\_00568\)](#page-183-1) and DCM indicate ComM\_DCM\_ActiveDiagnostic([SWS\\_ComM\\_00873\)](#page-122-1), the ComM channel state machine shall switch to sub-state

*Rationale for [SWS\\_ComM\\_00883:](#page-69-0)* A potential communication limitation (see Section [7.4.1\)](#page-72-1) shall temporarily be inactive during an active diagnostic session, see

**[SWS\_ComM\_00892]** ⌈In sub-state COMM\_FULL\_COM\_READY\_SLEEP and configuration parameter ComMNmVariant=LIGHT [\(ECUC\\_ComM\\_00568\)](#page-183-1) and a switch to sub-state COMM\_FULL\_COM\_NETWORK\_REQUESTED, due to request for COMM\_FULL\_COMMUNICATION according to requirements in [SWS\\_ComM\\_00882](#page-68-2) or [SWS\\_ComM\\_00883,](#page-69-0) the timer for ComMNmLightTimeout [\(ECUC\\_ComM\\_00606\)](#page-183-2)

COMM\_FULL\_COM\_NETWORK\_REQUESTED.⌋()

[SWS\\_ComM\\_00182](#page-73-0)

shall be canceled.⌋()

70 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

User

PNC

4: Configuration with Partial Network Gateway Use Case 2

> Channel managing

Otherwise the configuration is invalid

8: Configuration

Channel 2

User User PNC

with managing and managed channel. Note: if a user is mapped to a managed channel, then this user has also to be mapped to the corresponding managing channel.

Channel managed

User

Channel 1

User

PNC 2

Channel 2

3: Configuration with Partial Network Gateway Use Case 1

PNC 1

Channel 1

User

Channel

Control

PNC

User

EthIfSwitch-Portgroup

7: Configuration without Partial Network and EthIfSwitchportgroup control via Channel request

> Channel managing

10: Configuration

the same

<span id="page-70-0"></span>**7.3 ComM User to PNC Relations**

User

PNC

Channel

2: Redundant Configuration

User

User

PNC

Channel

1: Configuration with Partial Network

User

PNC

Channel

Link-Information

EthIfSwitch-Portgroup

6: Configuration with Partial Network and EthIfSwitchportgroup control via BswM

User

PNC-1

Channel1 Channel2

With a ComMChannelPerTxOnlyPnc. Note: PNC-1 request is transmitted on Channel2 only. A received PNC-1 request on Channel2 is discarded

9: Configuration

Reference ComMChannelPerPnc Reference ComMChannelPerTxOnlyPnc

ComMManageReference

71 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

<span id="page-70-2"></span>**Figure 8: User to Partial network and channel Mapping Use Cases**

With a ComMChannelPerTxOnlyPnc in combination with a managing and managed channel. Note: The kind of reference to reference the managed channel and the corresponding managing channel has to be

Channel managed

<span id="page-70-1"></span>**[SWS\_ComM\_00994]** ⌈No restrictions from the configuration of the <Bus>Nm Filter

for partial networking shall apply to ComM user assignment to PNCs.⌋()

AUTOSAR CP R22-11

User

Channel

5: Configuration without Partial Network

*Comment*: The <Bus>NM Filter configuration shall be independent from the ComM

*Rational:* This enables waking up a PNC without being a member of the PNC, e.g. if a node just triggers a wake up of a PNC but the node is not kept awake by the PNC

**[SWS\_ComM\_00995]** ⌈It shall be possible to map a configurable amount of ComMUsers to one or more ComM channels using the parameter

1.) The existing mapping of ComM users to system channels shall still be possible for backward compatibility. (i.e. the configuration containers will stay

2.) In a multi channel system each user can be assigned to one or more channels. If the user requests a mode, all channels assigned to this user, shall switch to the corresponding mode. All other channels shall not be affected.

**[SWS\_ComM\_00912]** ⌈It shall be possible to map a configurable amount of ComMUsers to one or more PNCs using the parameter ComMUserPerPnc (see

**[SWS\_ComM\_01094]** ⌈It shall be possible to map a configurable amount of PNC(s) to a configurable amount of ComM channels by using the parameter ComMChannelPerPnc (see [\[ECUC\\_ComM\\_00880\]](#page-188-0)) or ComMChannelPerTxOnlyPnc (see [\[ECUC\\_ComM\\_00900\]](#page-189-0)). The mapping shall be possible for all ComMChannels in

 ComMVariant=LIGHT, if the ComMChannel is in the role of a managed ComMChannel and the corresponding managing ComMChannel is also

**[SWS\_ComM\_00996]** ⌈It shall not be possible to map a ComMUsers to a PNC and in addition to a ComM channel which is already referenced by the PNC (see figure **[8](#page-70-2)**

*Rational:* Avoid redundant configuration since the channel is implicitly already

**[SWS\_ComM\_CONSTR\_00001]** ⌈ComM channel's that are referenced by a PNC are not allowed to be referenced by any ComMUsers, if the PNC references at least one EthIfSwitchPortGroup (see figure **[8](#page-70-2)** "use Case 6"). A configuration tool shall reject such a configuration as invalid (error). This constraint is only valid for a host ecu that control an Ethernet switch. In all other UseCases ComMChannels can be referenced

ComMUserPerChannel.⌋(SRS\_ModeMgm\_09133, SRS\_ModeMgm\_09090)

PNC configuration.

*Comment*:

⌋()

Use Case 2)⌋()

referenced by the PNC.

by a PNC's and ComMUsers.⌋()

untouched)

[ECUC\\_ComM\\_00876\)](#page-190-0).⌋()

ComMVariant=FULL

combination with the following ComMNmVariants:

mapped to this PNC (see also [7.2.1\)](#page-59-0)

and other nodes keep the PNC awake

72 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

*Rational:* If using PNC and SwitchPortGroups were derived (EcuInstance.ethSwitchPortGroupDerivation is set to TRUE), then the SwitchPortGroups are switched by the EthIf\_SwitchPortGroupRequestMode API and

**[SWS\_ComM\_CONSTR\_00002]** ⌈If a ComM user reference a managed channel, then this ComM user shall also reference the corresponding managing channel. Otherwise the configuration is invalid. A configuration tool shall reject a configuration as invalid (error), if a user references a managed channel without referencing the

**[SWS\_ComM\_CONSTR\_00003] {DRAFT}** ⌈ComM channels with ComMNmVariant = SLAVE\_PASSIVE are not allowed to be referenced by any ComMUser or PNC. A configuration tool shall reject such a configuration as invalid (error).⌋

Rational: ComM channels with ComMNmVariant = SLAVE\_PASSIVE shall always follow the communication request of their communication master and are not allowed

**[SWS\_ComM\_CONSTR\_00005]** ⌈If a PNC references a ComM channel, then this PNC shall reference that ComM channel either using ComMChannelPerPnc or ComMChannelPerTxOnlyPnc, but not both. Otherwise the configuration is invalid. A

**[SWS\_ComM\_CONSTR\_00006]** ⌈The kind of reference (either ComMChannelPerPnc or ComMChannelPerTxOnlyPnc) from a PNC to a managed channel and the corresponding managing channel shall be the same. Otherwise the configuration is

<span id="page-72-0"></span>invalid. A configuration tool shall reject such a configuration as invalid (error).⌋ ()

<span id="page-72-2"></span>**[SWS\_ComM\_00470]** ⌈The extended functionality described in this chapter shall be

*Rationale for [SWS\\_ComM\\_00470:](#page-72-2)* During runtime a change in the inhibition /

*Comment*: Configurable with parameter ComMEcuGroupClassification (see

individually configurable during runtime per feature (e.g. enable wake up

limitation strategy is required in order to cope with changing conditions.

inhibition but disable limitation to no communication).⌋()

*Use Case:* Change the wakeup inhibition via diagnostics.

to request the corresponding master to wake-up the communication channel.

configuration tool shall reject such a configuration as invalid (error).⌋ ()

not by a channel request.

(SRS\_ModeMgm\_09266)

corresponding managing channel.⌋()

**7.4 Extended functionality**

<span id="page-72-1"></span>[ECUC\\_ComM\\_00563\)](#page-163-0).

*Note:*

**7.4.1 Communication inhibition**

73 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

1. The purpose of mode inhibition is to limit the communication capabilities. For

2. The following parameters are relevant to communication inhibition and have

a. ComMNoCom: "request bit" of mode inhibition (limit to NoCom), can be controlled by ComM\_LimitChannelToNoComMode() and ComM\_LimitECUToNoComMode(), only if ComMEcuGroupClassification enable this functionality (see

[ECUC\\_ComM\\_00563,](#page-163-0) [SWS\\_ComM\\_00163,](#page-111-1) [SWS\\_ComM\\_00124\)](#page-112-2). b. ComMNoWakeup: "request bit" of mode inhibition (wakeup inhibition), can be controlled by ComM\_PreventWakeUp(), only if ComMEcuGroupClassification enable this functionality (see

c. ComMEcuGroupClassification: "mask bits" of mode inhibition behavior, can be controlled by ComM\_SetECUGroupClassification(), regardless

details see Section [7.4.1.1](#page-74-0) and Section [7.4.1.2.](#page-75-0)

[ECUC\\_ComM\\_00563,](#page-163-0) SWS\_ComM\_00156).

of ComMNoCom and ComMNoWakeup values

**[SWS\_ComM\_00301]** ⌈The ComM module shall offer interfaces to request and

*Comment*: The ComM module doesn't care about who requests the mode inhibition

**[SWS\_ComM\_00488]** ⌈It shall be possible to enable and disable the mode inhibition for each channel (channel state machine) independently. This functionality shall not

<span id="page-73-2"></span>**[SWS\_ComM\_00839]** ⌈The ComM module shall store the status of the user

*Comment*: SWS\_ComM\_00839 describes the desired behaviour during an active

<span id="page-73-1"></span>**[SWS\_ComM\_00840]** ⌈The ComM module shall store the updated status of the user

*Rationale for [SWS\\_ComM\\_00840:](#page-73-1)* User requests shall be granted if the inhibition

*Comment*: Amount of active user requests from different users. [SWS\\_ComM\\_00840](#page-73-1)

<span id="page-73-0"></span>**[SWS\_ComM\_00182]** ⌈The communication inhibition shall get temporarily inactive

*Rationale for [SWS\\_ComM\\_00182:](#page-73-0)* ECUs must not fall asleep during an active

requests if a user releases a request during an active mode inhibition.⌋()

describes the desired behaviour during an active mode limitation.

but it is not a "normal" SW-C. It is a privileged SW-C or an OEM specific BSW.

relationship to APIs described below:

release the corresponding mode inhibitions.⌋()

be used by the ComM module itself.⌋()

during an active diagnostic session.⌋()

requests. ⌋()

mode limitation.

gets disabled.

diagnostic session.

74 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

*Comment*: The DCM indicates the start of an active diagnostic session with ComM\_DCM\_ActiveDiagnostic(<channel>)[\(SWS\\_ComM\\_00873\)](#page-122-1) and the end

of a diagnostic session with

*Information:* Bus wake up inhibition in context of the ComM module means that the ComM module should take precautions against awaking other ECUs by starting the

*Rationale:* Awaking other ECUs by communication should be avoided because it is assumed that the ECU wakes up the bus because of an error (e.g. broken sensor).

*Use Case:* An error was detected on signal path of an active wake up line and this non reliable wake-up-source should not be able to awake the whole system anymore. An SW-C that controls error-reactions could set the wake up inhibition-status of related communication channels that usually get communication-requests from SW-Cs as the consequence of this event. This corrupts the forwarding of communication system-wide, based on unreliable wake up events. Or in case of application-specific system control, there is an SW-C that should switch off forwarding system wide

**[SWS\_ComM\_00302]** ⌈Bus wake up Inhibition shall be performed by ignoring user

*Comment*: Ignoring user requests means accepting the requests but not executing them due to mode inhibition. The "highest win" strategy would apply immediately as soon as mode inhibition is switched off (see [SWS\\_ComM\\_00839](#page-73-2) and

<span id="page-74-1"></span>**[SWS\_ComM\_00218]** ⌈A communication request (COMM\_FULL\_COMMUNICATION) by a user shall be inhibited if the ComM Inhibition status is equal to ComMNoWakeup is set to TRUE (see [ECUC\\_ComM\\_00569\)](#page-178-0) for the corresponding channel and the current state of the channel is COMM\_NO\_COMMUNICATION or

*Rationale for [SWS\\_ComM\\_00218:](#page-74-1)* The inhibition should not get active, if the

<span id="page-74-2"></span>**[SWS\_ComM\_00219]** ⌈The inhibition shall not get active if the current

*Rationale for [SWS\\_ComM\\_00219:](#page-74-2)* The bus is already awake if the current

inhibition-status is set but the communication channel is already active.

communication state is COMM\_FULL\_COMMUNICATION .⌋()

communication state is COMM\_FULL\_COMMUNICATION.

wakeup's by communication under conditions like e.g. transport mode.

ComM\_DCM\_InactiveDiagnostic(<channel>)[\(SWS\\_ComM\\_00874\)](#page-122-2).

<span id="page-74-0"></span>**7.4.1.1 Bus wake up inhibition**

requests.⌋(SRS\_ModeMgm\_09089)

COMM\_SILENT\_COMMUNICATION ⌋()

capability.⌋(SRS\_ModeMgm\_09071)

[SWS\\_ComM\\_00840\)](#page-73-1).

communication.

75 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

<span id="page-74-3"></span>**[SWS\_ComM\_00066]** ⌈The ComM module shall never inhibit the "passive wake-up"

*Rationale for [SWS\\_ComM\\_00066:](#page-74-3)* It must be always possible to react on bus wake

*Comment*: Reception is switched off in COMM\_NO\_COMMUNICATION mode but the

<span id="page-75-1"></span>**[SWS\_ComM\_00157]** ⌈ComMNoWakeup status must be stored non

*Rationale for [SWS\\_ComM\\_00157:](#page-75-1)* Information must be available during start-up, before the communication is active ("Full Communication" mode entered). Changing or query is only possible after start-up with active communication (usually the

**[SWS\_ComM\_00625]** ⌈The status of the user requests shall also be updated if a

**[SWS\_ComM\_00303]** ⌈If the current state is COMM\_FULL\_COM\_NETWORK\_REQUESTED and when mode limitation to COMM\_NO\_COMMUNICATION has been requested for the corresponding channel, ComM module shall switch to COMM\_FULL\_COM\_READY\_SLEEP state to initiate a shutdown despite any user requests for

*Rationale for* [SWS\\_ComM\\_00303:](#page-75-2) Forcing into COMM\_NO\_COMMUNICATION mode is

*Comment for* [SWS\\_ComM\\_00303:](#page-75-2) Limit to COMM\_NO\_COMMUNICATION will only be performed if a channel was request actively. In that case all current user requests for full communication or even new requests will be ignored (see also SWS\_ComM\_00215). The limit to no communication will not be performed, if a

**[SWS\_ComM\_00842]** ⌈When ComM\_LimitChannelToNoComMode() is called, ComM module shall update the inhibition status (limitation to COMM\_NO\_COMMUNICATION) for the corresponding

*Note:* An update of the inhibition status due to a request for limit to COMM\_NO\_COMMUNICATION has to be performed always, independent of the current

**[SWS\_ComM\_00355]** ⌈If ComMResetAfterForcingNoComm is set to TRUE ( see

[\[ECUC\\_ComM\\_00558\]](#page-166-0)) and when ComM enters COMM\_NO\_COMMUNICATION after state transition from COMM\_FULL\_COM\_NETWORK\_REQUESTED to COMM\_FULL\_COM\_READY\_SLEEP has been forced due to mode limitation

needed to shut down software components, which keeps the bus awake.

ComM channel is remotely kept awake due to a passive wakeup.

"master", who decides if the inhibition is active or not, is not on the same ECU).

ups indicated by the EcuM module.

wake up capability is switched on.

volatile.⌋(SRS\_ModeMgm\_09089)

channel.⌋(SRS\_ModeMgm\_09071)

state.

user releases a request.⌋(SRS\_ModeMgm\_09155)

<span id="page-75-2"></span><span id="page-75-0"></span>**7.4.1.2 Limit to COMM\_NO\_COMMUNICATION mode**

COMM\_FULL\_COMMUNICATION.⌋(SRS\_ModeMgm\_09071)

76 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

to COMM\_NO\_COMMUNICATION request ( see [SWS\_ComM\_00303] ), then ComM shall call

BswM\_ComM\_InitiateReset().⌋(SRS\_ModeMgm\_09071)

(e.g. storing all NvM blocks).

channel.⌋(SRS\_ModeMgm\_09071)

mode.⌋(SRS\_ModeMgm\_09078)

<span id="page-76-0"></span>mode limitation.

interface.

to keep the bus awake, must be cleared.

**7.5 Bus communication management**

ComMBusType=COMM\_BUS\_TYPE\_INTERNAL [\(ECUC\\_ComM\\_00567\)](#page-174-1).⌋(SRS\_ModeMgm\_09168)

*Note:* A call of BswM\_ComM\_InitiateReset() is the trigger for an ECU reset which has to be executed as soon as possible, depending on further needed actions

*Rationale:* It is assumed that a faulty user will not release his "Full Communication" request without a re-initialization. Keeping the "Full Communication" request active

*Use Case:* It is assumed that a faulty ECU keeps the bus awake. As a consequence

**[SWS\_ComM\_00215]** ⌈When mode limitation to COMM\_NO\_COMMUNICATION has been requested, ComM module shall ignore all user requests with COMM\_FULL\_COMMUNICATION for the corresponding

<span id="page-76-1"></span>**[SWS\_ComM\_00582]** ⌈The ComM module shall clear the user requests after all the channels that belong to the corresponding user enter COMM\_NO\_COMMUNICATION

*Rationale for [SWS\\_ComM\\_00582](#page-76-1)*: Stored (faulty) user requests, which are assumed

*Description*: The ComM module shall reload the default value of the ComM inhibition

**[SWS\_ComM\_00402]** ⌈The ComM module shall use the corresponding interfaces of

<span id="page-76-2"></span>**[SWS\_ComM\_00664]** ⌈The ComM module shall omit calls to control the communication capabilities if configuration parameter

*Rationale for [SWS\\_ComM\\_00664](#page-76-2)*: Internal communication has no corresponding bus

the Bus State Manager modules to control the communication capabilities.⌋()

*Comment*: The current ComMNoCom status for each channel shall not be stored persistently. SWS\_ComM\_00582 describes the desired behaviour after an executed

status from ComMNoCom (see [ECUC\\_ComM\\_00571\)](#page-177-0) during initialization.

leads to a toggling between network shutdown and network startup.

a "network master" decides to force all ECUs to go to sleep.

77 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

Shutdown by switching off the power of the

Synchronized by its master (e.g. LIN master)

Synchronized by its master (e.g. ComM channel with ComMBusType set to

means of a timeout (configured with

Shutdown synchronization by ComM with

Shutdown synchronization by ComM with

ComMNmLightTimeout, [ECUC\\_ComM\\_00606](#page-183-2))

means of AUTOSAR NM.

means of AUTOSAR NM.

COMM\_BUS\_TYPE\_ETH and used Ethernet hardware is compliant to OA TC10 (see [33]))

<span id="page-77-0"></span>**7.6 Network management dependencies**

FULL described in Table [3.](#page-77-1)⌋(SRS\_ModeMgm\_09132)

master could trigger a wake-up based on a slave request for a wake-up. E.g. the LIN State Manager of a LIN master restarts wake-up repetition)

the communication request of the corresponding master. The slave has no possibility to request a wake-up on the corresponding communication

are ready to go to sleep.

SLAVE\_ACTIVE No (but the corresponding

SLAVE\_PASSIVE No (the slave will always follow

channel.

PASSIVE ECU is not allowed to keep the bus awake

FULL ECU is allowed to keep the bus awake.

Module

down later.

available.

**[SWS\_ComM\_00599]** ⌈The ComM module shall support the shutdown synchronization variants (configured with ComMNmVariant, see [ECUC\\_ComM\\_00568\)](#page-183-1) LIGHT, SLAVE\_ACTIVE, SLAVE\_PASSIVE, PASSIVE and

*Comment*: Only variant FULL and PASSIVE guarantees a synchronized shutdown between all nodes of a network. Note that since the NmIf cannot start the synchronized shutdown of coordinated networks before all networks are ready to go to sleep, requests from ComM to NmIf to release network communication on such a coordinated bus will be considered, but not always acted on directly. The NmIf will still answer with E\_OK, but network will not be released until all coordinated networks

**NM variant Keep bus awake capability Shutdown synchronization** NONE No shutdown synchronization by ComM.

LIGHT Shutdown synchronization by ComM with

<span id="page-77-1"></span>Table 3: Network management variants supported by the Communication Manager

*Comment*: A synchronized shutdown is not possible with the LIGHT variant thus the ECU may continuously restart ("toggle") because of a message from a node shutting

<span id="page-77-2"></span>**[SWS\_ComM\_00602]** ⌈The ComM module shall omit calls of NM services if configuration parameter ComMNmVariant = LIGHT | SLAVE\_ACTIVE | SLAVE\_PASSIVE | NONE (see [ECUC\\_ComM\\_00568\)](#page-183-1).⌋(SRS\_ModeMgm\_09132)

ECU.

78 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

*Rationale for [SWS\\_ComM\\_00602:](#page-77-2)* NM services are not available if no NM is

<span id="page-78-4"></span>**[SWS\_ComM\_00667]** ⌈The ComM module shall omit to call Nm\_NetworkRequest() from NM if configuration parameter ComMNmVariant= LIGHT|SLAVE\_ACTIVE|SLAVE\_PASSIVE|NONE (see

*Rationale for [SWS\\_ComM\\_00667:](#page-78-4)* Service Nm\_NetworkRequest() is not

<span id="page-78-5"></span>**[SWS\_ComM\_00583]** ⌈The ComM module shall switch channel X to COMM\_FULL\_COMMUNICATION if NM indicates ComM\_Nm\_NetworkStartIndication(<channel X>) and

*Use Case for [SWS\\_ComM\\_00583](#page-78-5)*: A node sends an NM message in "Prepare Bus Sleep" state but other nodes are already in "Bus Sleep" state because of "race

<span id="page-78-6"></span>**[SWS\_ComM\_00138]** ⌈The ComM module shall provide one Inhibit counter for all rejected COMM\_FULL\_COMMUNICATION mode requests. It shall count user requests, which cannot be fulfilled because the system has inhibited communication

*Rationale for [SWS\\_ComM\\_00138](#page-78-6)*: The counter is used for detecting latent software

<span id="page-78-7"></span>**[SWS\_ComM\_00140]** ⌈The Inhibit counter [\(SWS\\_ComM\\_00138\)](#page-78-6) for all rejected COMM\_FULL\_COMMUNICATION mode requests shall be stored in non-volatile

**[SWS\_ComM\_00141]** ⌈The range of the Inhibit counter [\(SWS\\_ComM\\_00138\)](#page-78-6) for all rejected COMM\_FULL\_COMMUNICATION mode requests shall be 0 to

**[SWS\_ComM\_00142]** ⌈The Inhibit counter [\(SWS\\_ComM\\_00138\)](#page-78-6) for all rejected COMM\_FULL\_COMMUNICATION mode requests shall stop to increment if the

[ECUC\\_ComM\\_00568\)](#page-183-1).⌋(SRS\_ModeMgm\_09132)

CommunicationAllowed flag is set to TRUE.⌋()

<span id="page-78-3"></span>**7.8.1 Inhibited Full Communication Request Counter**

problems related to unmotivated communication bus wake ups.

maximum counter value is reached.⌋(SRS\_ModeMgm\_09155)

**7.8 Test support requirements**

modes.⌋(SRS\_ModeMgm\_09155)

memory.⌋(SRS\_ModeMgm\_09155)

65535.⌋(SRS\_ModeMgm\_09155)

**7.7 Bus error management**

<span id="page-78-1"></span>**7.7.1 Network Start Indication**

<span id="page-78-0"></span>available.

<span id="page-78-2"></span>conditions".

79 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

<span id="page-79-2"></span>**[SWS\_ComM\_00143]** ⌈It shall be possible to read out and reset the Inhibit counter [\(SWS\\_ComM\\_00138\)](#page-78-6) for all rejected COMM\_FULL\_COMMUNICATION mode requests

*Use Case for [SWS\\_ComM\\_00143](#page-79-2)*: It shall be possible to read out and reset the

Section 7.2 "Error Handling" of the document "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which

Based on this foundation, the following section specifies particular errors arranged in

*Type of error Related error code Error value*

API service used without module initialization COMM\_E\_UNINIT 0x1

API service used with wrong parameters COMM\_E\_WRONG\_PARAMETERS 0x2

API Service used with a null pointer COMM\_E\_PARAM\_POINTER 0x3

Initialization failed COMM\_E\_INIT\_FAILED 0x4

⌋(SRS\_BSW\_00323, SRS\_BSW\_00327, SRS\_BSW\_00337, SRS\_BSW\_00385,

**[SWS\_ComM\_00612]** ⌈If ComM is not initialized, all ComM module and all API

ComM\_GetVersionInfo() (see [SWS\\_COMM\\_00370\)](#page-114-2) and ComM\_GetStatus()

and return E\_NOT\_OK, if it has a standard return type.⌋(SRS\_BSW\_00406)

**[SWS\_ComM\_00858]** ⌈If development error detection is enabled by ComMDevErrorDetect (see [ECUC\\_ComM\\_00555\)](#page-161-1): the function shall check that the service ComM\_Init was previously called. If the check fails, the function shall raise

service other than ComM\_Init() (see [SWS\\_ComM\\_00146\)](#page-96-3),

the development error COMM\_E\_UNINIT⌋( SRS\_BSW\_00406)

value by a ComM module API call.⌋(SRS\_ModeMgm\_09156)

<span id="page-79-0"></span>current status of the counter by a diagnostic service.

**7.9 Error classification**

may occur in BSW modules.

**7.9.1 Development errors**

**[SWS\_ComM\_00234]**⌈

SRS\_BSW\_00386)

(see [SWS\\_COMM\\_00242\)](#page-97-1); shall:

not execute their normal operation,

<span id="page-79-1"></span>the respective subsections below.

80 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

<span id="page-80-0"></span>**7.9.2 Runtime Errors**

**7.9.3 Transient Faults**

<span id="page-80-1"></span>There are no runtime errors.

<span id="page-80-2"></span>There are no transient faults.

<span id="page-80-3"></span>There are no production errors.

**7.9.5 Extended Production Errors**

<span id="page-80-4"></span>There are no extended production errors.

**7.10Communication Manager Module Services**

This section defines the AUTOSAR Interfaces of the Communication Manager

The overall architecture of the Communication Manager Module service is depicted

**7.9.4 Production Errors**

<span id="page-80-5"></span>Module Service (ComM).

**7.10.1 Architecture**

in Figure [9:](#page-81-2)

81 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

**. . .** UR000

UM000

URnnn

UMnnn

CW000

CL000

provide

provide

provide

provide

provide

ComM\_RequestMode

ComM\_CurrentMode

ComM\_ChannelWakeup

ComM\_ChannelLimitation

...

...

ComM\_ECUModeLimitation

82 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

<span id="page-81-2"></span>**Figure 9: ARPackage of the Communication Manager Module**

A SW-C that does not care about the Communication Manager Module will not require any of the interfaces defined in the ARPackage of the Communication

**7.10.2.2 SW-Cs only cares about the state of its communication system** In this use case, a SW-C wants to know what communication capabilities it has (expressed by a communication mode 'none', 'silent' or 'full' - see ComM\_ModeType). The SW-C finds out about that by defining a port requiring the Interface ComM\_GetCurrentComMode. Depending on the available communication capabilities, the SW-C can specify that certain runnables of the SW-C should be executed or not. The Communication Manager Module must be configured correctly (with e.g. the physical channels that this SW-C uses for its logical communication) such that it has a port that provides this information about the current communication

**7.10.2.1 SW-Cs does not care about the ComM module at all**

<span id="page-81-1"></span><span id="page-81-0"></span>**7.10.2 Use Cases**

SW-C

**. . .** require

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

SW-C

Vehicle Mode Manager

Manager Module.

mode to the SW-C.

AUTOSAR CP R22-11

Com Manager

modeLimitation

UM000

**. . .**

...

...

provide

ComM\_CurrentMode

SW-C

require

ComM\_CurrentMode

**Com. Manager**

83 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

<span id="page-82-0"></span>**Figure 10: SW-C requests state changes to the Communication Manager Module**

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

require

require

the corresponding Bus State Manager module.

// SW-C wants to send and receive data

following:

{

MySW-C\_Runnable\_Init(self)

ComM\_RequestMode

ComM\_CurrentMode

84 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

e = Rte\_Call\_comRequest\_RequestComMode(COMM\_FULL\_COMMUNICATION);

<span id="page-83-0"></span>**Figure 11: SW-C requires state changes within the Communication Manager Module and reads out current communication state**

In this use case, the SW-C wants to explicitly take influence on the communicationstate of the physical channels it needs. The SW-C indicates this by a specific port. Through this port, the SW-C can then request the Communication Manager Module mode "No Communication" or "Full Communication". The Communication Manager Module will use these calls to request the corresponding communication mode from

**[SWS\_ComM\_00848] ⌈**The Communication Manager Module shall provide an AUTOSAR port to allow the request of an communication mode by calling 'ComM\_RequestComMode' (see [SWS\\_ComM\\_00110\)](#page-99-1).⌋(SRS\_ModeMgm\_09078)

For a SW-C using the "direct API" of the RTE, the SW-C could for example do the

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

85 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

CW000

CW001

...

CL000

CL001

86 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

**Figure 12: Interaction between BswM and the ComM module**

provide

provide

provide

ComM\_ChannelWakeup

ComM\_ChannelLimitation

ComM\_ECUModeLimitation

This section specifies the Port Interfaces that are needed to operate the

A SW-C that wants to explicitly direct the local Communication Manager Module of the ECU towards a certain state requires the client-server interface ComM\_UserRequest. Through this interface the SW-C can set the desired state of all communication channels that are relevant for that component, to "No Communication" or "Full Communication". In order to keep the SW-Cs code independent from the values of the handles that are used to identify the user towards the Communication Manager Module, these handles are not passed from the SW-C to the Communication Manager Module. Rather they are modeled as "port defined argument values" of the Provide Ports on the Communication Manager Module's side. As a consequence, these handles do not show up as arguments in the operations of the client-server interface ComM\_UserRequest. As a further consequence of this approach, the Communication Manager Module has a separate

<span id="page-85-1"></span><span id="page-85-0"></span>**7.10.3 Specification of Ports and Port Interfaces**

**7.10.3.1 Types used by the interfaces**

See [8.7.4](#page-142-1) [Implementation Data Types](#page-142-1)

**7.10.3.2.1General Approach**

**Basic Software**

require

require

require

ComM\_ChannelWakeup

ComM\_ChannelLimitation

ComM\_ECUModeLimitation

**Mode Manager**

port for each user.

<span id="page-85-2"></span>**7.10.3.2.2Data Types**

No data types are needed for this interface.

Communication Manager Module functionality over the RTE.

**7.10.3.2 Ports and Port Interface for User Requests**

AUTOSAR CP R22-11

**Com Manager**

modeLimitation

**7.10.3.2.3Port interface ComM\_UserRequest**

**Communication Manager Module**

'ComM\_CurrentMode'.⌋(SRS\_ModeMgm\_09085)

**7.10.3.3.2Port interface ComM\_CurrentMode**

**COMM\_FULL\_COMMUNICATION**

sender-receiver interface ComM\_CurrentChannelRequest'.

See [8.7.3.1](#page-142-2) [ComM\\_CurrentMode.](#page-142-2)

channel.⌋(SRS\_ModeMgm\_09084)

**7.10.3.4.1General approach**

**7.10.3.3 Ports and Port Interfaces for the current mode of the** 

**[SWS\_ComM\_00847]** ⌈The Communication Manager Module shall have an AUTOSAR port providing the ModeSwitchInterface interface

**[SWS\_ComM\_00733]** ⌈The Communication Manager Module shall have a separate port providing the ModeSwitchInterface interface 'ComM\_CurrentMode' for each

A SW-C that wants to get informed about its current Communication Manager

**7.10.3.4 Ports and Port Interfaces for the ComM users currently requesting** 

**[SWS\_ComM\_00734]** ⌈The Communication Manager Module shall have an optional (see [ECUC\\_ComM\\_00787\)](#page-176-0) separate port providing the sender-receiver interface 'ComM\_CurrentChannelRequest' for each configured ComM

*Rationale for SWS\_ComM\_00734*: A SW-C that wants to get informed about, which users are currently requesting COMM\_FULL\_COMMUNICATION requires the

**[SWS\_ComM\_00736]** ⌈Whenever the set of ComM users currently requesting COMM\_FULL\_COMMUNICATION for a channel changes, the Communication Manager Module shall update the data element fullComRequestors. A change shall update the data element only, when the Communication Manager Module accepts the communication request of the ComM user.⌋(SRS\_ModeMgm\_09078)

Module Mode requires the ModeSwitchInterface interface ComM\_CurrentMode.

configured user, to which a SW-C is connected. ⌋(SRS\_ModeMgm\_09085)

See [8.7.2.4](#page-136-0) [ComM\\_UserRequest](#page-136-0)

**7.10.3.3.1General approach**

87 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

*Note:* Requests which are accepted but not processed because of active

**[SWS\_ComM\_00740]** ⌈The Communication Manager Module can be configured to

A SW-C, which plays the role of a "Mode Manager", can use this interface to change

**[SWS\_ComM\_00747]** ⌈The Communication Manager Module can be configured to

A SW-C playing the role of a "Mode Manager" can use this interface to configure the Communication Manager Module to take precautions against awaking other ECU's by starting the communication. In order to keep the SW-Cs code independent from the values of the handles that are used to identify a specific handle towards the Communication Manager Module, these handles are **not** passed from the SW-C to the Communication Manager Module. Rather they are modeled as "port defined argument values" of the Provide Ports on the Communication Manager Module's side. As a consequence, these handles do not show up as arguments in the operations of the client-server interface ComM\_ChannelWakeup. As a further consequence of this approach, the Communication Manager Module has separate

ModeLimitations will lead to an update of the data element.

**7.10.3.4.3Port Interface ComM\_CurrentChannelRequest**

**7.10.3.5 Ports and Port Interface for ECU Mode Limitation**

have an AUTOSAR port providing the client-server interface ComM\_ECUModeLimitation.⌋(SRS\_ModeMgm\_09071)

**7.10.3.6 Ports and Port Interface for Channel Wake up**

have an AUTOSAR port providing the Client-Server Interface

ComM\_ChannelWakeup.⌋(SRS\_ModeMgm\_09089)

**7.10.3.5.2Port interface ComM\_ECUModeLimitation**

See [8.7.2.3](#page-134-0) [ComM\\_ECUModeLimitation.](#page-134-0)

See [8.7.4.4](#page-144-0) [ComM\\_UserHandleArrayType.](#page-144-0)

See [8.7.1.1](#page-131-4) [ComM\\_CurrentChannelRequest.](#page-131-4)

**7.10.3.4.2Data Types**

**7.10.3.5.1General approach**

the behaviour of the entire ECU.

**7.10.3.6.1General approach**

ports for each channel.

88 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

**7.10.3.6.2Port interface ComM\_ChannelWakeup**

**7.10.3.7 Ports and Port Interface for interface Channel Limitation**

Communication Manager Module has separate ports for each channel.

**7.10.3.8 Definition of the Service of the Communication Manager Module** This section provides guidance on the definition of the Communication Manager Module service. There are ports on both sides of the RTE. This description of the Communication Manager Module service defines the ports below the RTE. Each SW-C, which uses the Service, must contain "service ports" in its own SW-C description which will be connected to the ports of the COM Manager module, so that the RTE

*Comment*: Note that these definitions can only be completed during ECU configuration (because it depends on certain configuration parameters of the Communication Manager Module, which determine the number of ports provided by the Communication Manager Module service). Also note that the implementation of

**7.10.3.7.2Port interface ComM\_ChannelLimitation**

an SW-C does *not* depend on these definitions.

See [8.7.2.1](#page-132-1) [ComM\\_ChannelLimitation.](#page-132-1)

can be generated.

**[SWS\_ComM\_00744]** 

Service ComM

⌈

{

have an AUTOSAR port providing the Client-Server Interface ComM\_ChannelLimitation.⌋(SRS\_ModeMgm\_09071)

**[SWS\_ComM\_00752]** ⌈The Communication Manager Module can be configured to

A SW-C playing the role of a "Mode Manager" can use this interface to configure the Communication Manager Module to inhibit communication mode for a given channel. In order to keep the SW-Cs code independent from the values of the handles that are used to identify a specific handle towards the Communication Manager Module, these handles are **not** passed from the SW-C to the Communication Manager Module. Rather they are modelled as "port defined argument values" of the Provide Ports on the Communication Manager Module side. As a consequence, these handles do not show up as arguments in the operations of the client-server interface ComM\_ChannelLimitation. As a further consequence of this approach, the

See [8.7.2.2](#page-133-0) [ComM\\_ChannelWakeup.](#page-133-0)

**7.10.3.7.1General approach**

89 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

/\* This is the definition of the Communication Manager Module as a service.

This is the 'outside-view' of the Communication Manager Module \*/

// port present if ComMModeLimitationEnabled (see [ECUC\\_ComM\\_00560\)](#page-164-1)

ProvidePort ComM\_ECUModeLimitation modeLimitation;

// if ComMModeLimitationEnabled (see [ECUC\\_ComM\\_00560\)](#page-164-1);

// if COMM\_WAKEUP\_INHIBITION\_ENABLED (see [ECUC\\_ComM\\_00559\)](#page-168-0)

// To facilitate configuration, the index of this user shall

// configuration of the Communication Manager Module.

ProvidePort ComM\_UserRequest UR000; // (see [7.10.3.2.2\)](#page-85-2)

ProvidePort ComM\_UserRequest UR001; //(see [7.10.3.2.2\)](#page-85-2)

ProvidePort ComM\_UserRequest UR<COMM\_USER\_LIST.size-1>; ProvidePort ComM\_CurrentMode UM<COMM\_USER\_LIST.size-1>;

// port present for each channel if configured

ProvidePort ComM\_CurrentChannelRequest CR000;

InternalBehavior of the Communication Manager Module

canbeInvokedConcurrently = FALSE

canbeInvokedConcurrently = FALSE

RunnableEntity LimitECUToNoComMode

RunnableEntity ReadInhibitCounter

// Runnable entities of the Communication Manager Module

ProvidePort ComM\_CurrentChannelRequest CR<NC-1>;

// For each user the Communication Manager Module provides 2 ports.

// correspond to the index in the array COMM\_USER\_LIST used for the

};⌋(SRS\_ModeMgm\_09078, SRS\_ModeMgm\_09080, SRS\_ModeMgm\_09084, SRS\_ModeMgm\_09172, SRS\_ModeMgm\_09149, SRS\_ModeMgm\_09168, SRS\_ModeMgm\_09071,

This is the inside description of the Communication Manager Module. This detailed description is only needed for the configuration of the local RTE.

// The number of users must correspond to the size of this array.

// port present for each channel

// port present for each channel

ProvidePort ComM\_ChannelWakeup CW000;

ProvidePort ComM\_CurrentMode UM000;

ProvidePort ComM\_CurrentMode UM001;

// (see ECUC\_ComM\_00787) // there are NC channels;

**7.10.4 Runnables and Entry points**

**7.10.4.1 Internal behaviour**

ProvidePort ComM\_ChannelWakeup CW<NC-1>;

ProvidePort ComM\_ChannelLimitation CL000;

ProvidePort ComM\_ChannelLimitation CL<NC-1>;

// there are NC channels;

…

…

…

…

<span id="page-89-0"></span>SRS\_ModeMgm\_09157)

**[SWS\_ComM\_00745]** 

⌈

{

90 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

symbol "ComM\_ReadInhibitCounter" /\* see [SWS\\_ComM\\_00224](#page-112-3) \*/

symbol "ComM\_LimitECUToNoComMode" /\* see [SWS\\_ComM\\_00124\\*](#page-112-2)/

RunnableEntity ResetInhibitCounter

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

// (see [ECUC\\_ComM\\_00560\)](#page-164-1)

// there are NC channels

PortArgument {port=CL000,

PortArgument {port=CLnnn,

…

RunnableEntity LimitChannelToNoComMode

RunnableEntity GetInhibitionStatus

symbol "ComM\_PreventWakeup" canbeInvokedConcurrently = FALSE

RunnableEntity PreventWakeup

RunnableEntity RequestComMode

RunnableEntity GetMaxComMode

symbol "ComM\_ResetInhibitCounter" /\* see [SWS\\_ComM\\_00108](#page-113-1) \*/

symbol "ComM\_SetECUGroupClassification" /\* see [SWS\\_ComM\\_00552](#page-114-3) \*/

symbol "ComM\_LimitChannelToNoComMode" /\* see [SWS\\_ComM\\_00163](#page-111-1) \*/

symbol "ComM\_GetInhibitionStatus" /\*see [SWS\\_ComM\\_00619](#page-98-1) \*/

symbol "ComM\_RequestComMode" /\* see [SWS\\_ComM\\_00110](#page-99-1) \*/

symbol "ComM\_GetMaxComMode" /\* see [SWS\\_ComM\\_00085](#page-100-3) \*/

symbol "ComM\_GetCurrentComMode" /\*see [SWS\\_ComM\\_00083](#page-101-1) \*/

modeLimitation.SetECUGroupClassification -> SetECUGroupClassification

// To facilitate configuration, the names of the channels correspond // to the index of the channel in the "Channel" container used to

value.value=Channel[0].COMM\_CHANNEL\_ID}

// the following applies if ComMModeLimitationEnabled

// if ComMModeLimitationEnabled (see [ECUC\\_ComM\\_00560\)](#page-164-1)

CL000.LimitChannelToNoComMode -> LimitChannelToNoComMode

value.type=NetworkHandleType,

value.type=NetworkHandleType,

// configure the Communication Manager Module

CL000.GetInhibitionStatus -> GetInhibitionStatus

CLnnn.LimitChannelToNoComMode -> LimitChannelToNoComMode

CLnnn.GetInhibitionStatus -> GetInhibitionStatus

modeLimitation.LimitECUToNoComMode -> LimitECUToNoComMode modeLimitation.ReadInhibitCounter -> ReadInhibitCounter modeLimitation.ResetInhibitCounter -> ResetInhibitCounter

91 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

value.value=Channel[nnn].COMM\_CHANNEL\_ID}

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

PortArgument {port=CW000,

PortArgument {port=CWnnn,

PortArgument {port=UR000,

PortArgument {port=URnnn,

// per-user behaviour

…

…

SRS\_ModeMgm\_09157)

*Comment*:

// if COMM\_WAKEUP\_INHIBITION\_ENABLED (see [ECUC\\_ComM\\_00559\)](#page-168-0)

value.type=NetworkHandleType,

value.type=NetworkHandleType,

value.value=Channel[0].COMM\_CHANNEL\_ID}

value.value=Channel[nnn].COMM\_CHANNEL\_ID}

// Note that the exact data-type of the UserHandleType must of course

// Note that the port-argument value must be consistent with the

// be defined BEFORE RTE\_configuration, but does NOT affect the

value.type= ComM\_UserhandleType, value.value=COMM\_USER\_LIST[0]}

value.type= ComM\_UserhandleType, value.value=COMM\_USER\_LIST[n]}

'modeLimitation.LimitECUToNoComMode -> LimitECUToNoComMode' is supposed to define an OperationInvokedEvent that links the OperationPrototype to

**7.10.4.2 Header file to be included by the Communication Manager Module** The RTE deals with the Communication Manager Module as with any normal SW-C. The RTE will be able to generate a header-file based on the internal-behaviour description of the Communication Manager Module which contains for instance a definition of the API's (like Rte\_Ports\_CurrentMode\_P) which are available to the Communication Manager Module. This implies that an implementation of the

Communication Manager Module must include this generated header-file.

};⌋( SRS\_ModeMgm\_09078, SRS\_ModeMgm\_09080, SRS\_ModeMgm\_09084, SRS\_ModeMgm\_09172, SRS\_ModeMgm\_09149, SRS\_ModeMgm\_09168, SRS\_ModeMgm\_09071,

92 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

In its role as central module dealing with different network types the ComM interaction spans across partitions in case the Com-Stack is distributed and so shall provide required multi-core features to ensure a clean architecture and keep the

**[SWS\_ComM\_01019]**⌈ The ComM module shall apply appropriate mechanisms to allow calls of its APIs from other partitions than its main function, e.g. by providing a

**[SWS\_ComM\_01020]**⌈ ComM shall interact with <Bus>SM (i.e. call <Bus>SM APIs) only in the partition, where the respective <Bus>SM module is assigned

**[SWS\_ComM\_01059]**⌈ ComM shall interact with Dcm (i.e. call Dcm APIs) only in the

*Note:* Even though the basic software is distributed across several partitions, ComM and Nm Masters should reside in the same partition in order to keep mode interfaces between the two modules simple (for further information see chapter Master/Satellite-

**[SWS\_ComM\_00459]** ⌈It shall be possible to integrate the ComM module delivered

Allow high efficiency and configurability at system generation time (by

Allow IP protection and guaranteed test coverage: object code

network dependent clusters free of multi-partition (multi-core) add-ons.

partition, where the Dcm module is assigned to.⌋(SRS\_BSW\_00459)

<span id="page-92-0"></span>**7.11Multicore Distribution**

ComM satellite.⌋(SRS\_BSW\_00459)

<span id="page-92-1"></span>approach in [32] (Guide to BSW Distribution)).

as source or object code into the AUTOSAR stack.

integrator): source code.⌋(SRS\_BSW\_00342)

**7.12Non functional requirements**

to.⌋(SRS\_BSW\_00459)

*Rationale:*

93 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

<span id="page-93-0"></span>**8 API specification**

In this chapter all types included from the following modules are listed:

ComStack\_Types.h NetworkHandleType

ComStack\_Types.h PNCHandleType

Rte\_NvM\_Type.h NvM\_BlockIdType

Std\_Types.h Std\_ReturnType

Std\_Types.h Std\_VersionInfoType

Rte\_NvM\_Type.h NvM\_RequestResultType

Function call has been successful but mode can not be

Function could not provide the current mode of the PNC, since multiple PNCs are assigned to the affected

Function could not provide the current mode of the PNC, since no PNC is assigned to the affected user

Function call has been successfully, but functionality cannot be executed because PNC learning phase is

granted because of mode inhibition.

*Module Header File Imported Type*

The ComM API uses the following extension to Std\_ReturnType:

<span id="page-93-1"></span>**8.1 Imported types**

<span id="page-93-2"></span>**8.1.1 Standard types**

**[SWS\_ComM\_00820]**⌈

**[SWS\_ComM\_91027]**⌈

⌋(SRS\_BSW\_00348, SRS\_BSW\_00357)

COMM\_E\_MODE\_

LIMITATION <sup>2</sup>

COMM\_E\_MULTIPLE\_ PNC\_ASSIGNED <sup>3</sup>

COMM\_E\_NO\_PNC\_ ASSIGNED <sup>4</sup>

COMM\_E\_LEARNING\_ ACTIVE <sup>5</sup>

ComStack\_Types

NvM

Std

*Range*

*Description* --

*via* ComM.h

*Available* 

94 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

user

active.

⌋(SRS\_BSW\_00331, SRS\_BSW\_00369, SRS\_BSW\_00377, SRS\_BSW\_00441)

**[SWS\_ComM\_00863]** ⌈The following Data Types shall be used for the functions

INIT 0x01 The COM Manager is initialized and usable.

UNINIT 0x00 The COM Manager is not initialized or not usable. This shall be

the default value after reset. This status shall have the value 0.

PNC is requested by a local ComM user. The mode is used to indicate the BswM, that an active PNC request should trigger also a wake-up of the used communication hardware, if this is supported and configured (e.g. used for Ethernet switch port switching in combination with OA TC10 compliant

<span id="page-94-0"></span>**8.2 Type definitions**

**8.2.1 ComM\_InitStatusType**

*Name* ComM\_InitStatusType

COMM\_

COMM\_

**8.2.2 ComM\_PncModeType**

*Name* ComM\_PncModeType

COMM\_PNC\_

COMM\_PNC\_

COMM\_PNC\_

*Description* Current mode of a PNC

*Available* ComM.h

REQUESTED\_WITH\_ WAKEUP\_REQUEST

COMM\_PNC\_NO\_

COMM\_PNC\_READY\_

**[SWS\_ComM\_00673]**⌈

*Kind* Enumeration

*Description* Initialization status of ComM.

**[SWS\_ComM\_00668]**⌈

*Kind* Enumeration

*Range*

*Available* 

<span id="page-94-2"></span>⌋()

*Range*

*via* ComM.h

<span id="page-94-1"></span>defined in this Specification.⌋(SRS\_BSW\_00441)

95 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

Ethernet hardware).

REQUESTED 0x00 PNC is requested by a local ComM user

SLEEP 0x01 PNC is requested by a remote ComM user

PREPARE\_SLEEP 0x02 PNC is active with no deadline monitoring

COMMUNICATION 0x03 PNC does not communicate

0x04

*via*

<span id="page-95-0"></span>⌋()

**8.2.3 ComM\_StateType**

*Name* ComM\_StateType

**[SWS\_ComM\_00674]**⌈

*Kind* Type

*from* uint8

*Derived* 

*Range*

*Description*

*Available* 

*Elements*

*Available* 

⌋()

<span id="page-95-1"></span>⌋()

*via* ComM.h

**8.2.4 ComM\_ConfigType**

*Name* ComM\_ConfigType

implementation specific

specific

*Type* --

**[SWS\_ComM\_00162]**⌈

*Kind* Structure

*via* ComM.h

96 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

*Description* This type contains the implementation-specific post build configuration structure.

*Comment* The contents of the initialization data structure are implementation

COMM\_NO\_COM\_NO\_PENDING\_REQUEST 0 --

COMM\_NO\_COM\_REQUEST\_PENDING 1 --

COMM\_FULL\_COM\_NETWORK\_REQUESTED 2 --

COMM\_FULL\_COM\_READY\_SLEEP 3 --

COMM\_SILENT\_COM 4 --

Communication' COMM\_SILENT\_COM: Communicatio Mode='Silent Communication'

ComM states vs. Communication Modes: COMM\_NO\_COM\* : Communication Mode='No Communication' COMM\_FULL\_COM\*: Communication Mode='Full

State and sub-state of ComM state machine

<span id="page-96-0"></span>**8.3 Function definitions**

<span id="page-96-1"></span>ComM\_GetVersionInfo

the following ones: ComM\_Init

**8.3.1 ComM\_Init**

*Syntax*

*Parameters* 

parameters.⌋()

**8.3.2 ComM\_DeInit**

**[SWS\_ComM\_00147]**⌈

*Service Name* ComM\_DeInit

<span id="page-96-3"></span>**[SWS\_ComM\_00146]**⌈

*Service ID [hex]* 0x01

*(inout)* None

*Parameters (out)* None

*Return value* None

*Available via* ComM.h

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Service Name* ComM\_Init

)

machines.

This is a list of functions provided for upper layer modules.

void ComM\_Init (

const ComM\_ConfigType\* ConfigPtr

*Parameters (in)* ConfigPtr Pointer to post-build configuration data

⌋(SRS\_BSW\_00101, SRS\_BSW\_00358, SRS\_BSW\_00414)

<span id="page-96-2"></span>ComM shall use the default values in the ComM configuration.⌋()

*Note:* All functions in this chapter requires previous initialization (ComM\_Init), except

97 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

*Description* Initializes the AUTOSAR Communication Manager and restarts the internal state

**[SWS\_ComM\_00793]** ⌈Caveats of ComM\_Init(): The NVRAM Manager module has to be initialized to have the possibility to "direct" access the ComM module's

<span id="page-96-4"></span>**[SWS\_ComM\_00864]** ⌈In ComM\_Init() ComM shall read non-volatile parameters specified in [SWS\\_ComM\\_00103](#page-128-0) from NVRAM. If no parameters are available,

*Syntax*

*Service ID [hex]* 0x02

*Parameters (in)* None

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* ComM.h

sub-state before ComM\_DeInit()is called.

<span id="page-97-0"></span>specified in [SWS\\_ComM\\_00103](#page-128-0) to NVRAM.⌋()

Std\_ReturnType ComM\_GetStatus ( ComM\_InitStatusType\* Status

<span id="page-97-2"></span>⌋(SRS\_BSW\_00336)

**8.3.3 ComM\_GetStatus**

*Name* ComM\_GetStatus

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

<span id="page-97-1"></span>**[SWS\_ComM\_00242]**⌈

*Service* 

*Syntax*

*Service ID* 

*[hex]* 0x03

mode. ⌋()

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

void ComM\_DeInit (

*Description* This API de-initializes the AUTOSAR Communication Manager.

**[SWS\_ComM\_00794]** ⌈De-initialization in ComM\_DeInit() shall only be performed if all channels controlled by the ComM module are in COMM\_NO\_COMMUNICATION

*Rationale for [SWS\\_ComM\\_00794:](#page-97-2)* Since the ComM\_DeInit()API cannot return an error message, it must be assured that all channels are in COMM\_NO\_COMMUNICATION mode and COMM\_NO\_COM\_NO\_PENDING\_REQUEST

<span id="page-97-3"></span>**[SWS\_ComM\_00865]** ⌈In ComM\_DeInit ComM shall store non-volatile parameters

 void )

98 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

COMM\_UNINIT: The ComM is not initialized or not usable. Default value after startup or after ComM\_DeInit() is called. COMM\_INIT: The

ComM is initialized and usable.

E\_OK: Successfully return of initialization status E\_NOT\_OK: Return of initialization status failed

Std\_ReturnType ComM\_GetInhibitionStatus (

ComM\_InhibitionStatusType\* Status

NetworkHandleType Channel,

*Parameters (in)* Channel See NetworkHandleType

*Description* Returns the inhibition status of a ComM channel.

*Parameters (out)* Status See ComM\_InhibitionStatusType

*Return value* Std\_ReturnType E\_OK: Successfully returned Inhibition Status

E\_NOT\_OK: Return of Inhibition Status failed

Returns the initialization status of the AUTOSAR Communication Manager. After a call to ComM\_DeInit() ComM should have status COMM\_UNINIT, and a new call to ComM\_Init needed to make sure ComM restart internal state machines to defailt

*Parameters* 

*Parameters* 

*Parameters* 

*Return value*

*Description*

*Syntax*

⌋()

*(in)* None

*(inout)* None

*(out)* Status

*Available via* ComM.h

<span id="page-98-0"></span>⌋(SRS\_BSW\_00406)

<span id="page-98-1"></span>**[SWS\_ComM\_00619]**⌈

*Service ID [hex]* 0x04

*Parameters (inout)* None

*Available via* ComM.h

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

Std\_- Return-Type

values.

**8.3.4 ComM\_GetInhibitionStatus**

*Service Name* ComM\_GetInhibitionStatus

)

99 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

<span id="page-99-0"></span>**8.3.5 ComM\_RequestComMode**

*Name* ComM\_RequestComMode

)

*Sync/Async* Synchronous

*Reentrancy* Reentrant

Std\_ReturnType ComM\_RequestComMode (

User Handle of the user who requests a mode

COMMUNICATION

ComMode COMM\_FULL\_COMMUNICATION COMM\_NO\_

because of mode inhibition.

Requesting of a Communication Mode by a user.

Ethernet hardware which is compatible with OA TC10).

The following modes are valid user requests:

released due to a ComM communication inhibition

- COMM\_NO\_COMMUNICATION

E\_OK: Successfully changed to the new mode E\_NOT\_OK: Changing to the new mode failed

The following modes are no vaild user requests, since they are used as internal

- COMM\_SILENT\_COMMUNICATION (this mode is used for synchronization at

- COMM\_FULL\_COMMUNICATION\_WITH\_WAKEUP\_REQUEST (this mode is used internally within the ComM channel statemachine to trigger the lower layers to request a wakeup on the network if the used hardware support such a feature. (e.g.

- COMM\_FULL\_COMMUNICATION. The communication request could also be

COMM\_E\_MODE\_LIMITATION: Mode can not be granted

 ComM\_UserHandleType User, ComM\_ModeType ComMode

<span id="page-99-1"></span>**[SWS\_ComM\_00110]**⌈

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

*Available via* ComM.h

⌋(SRS\_ModeMgm\_09081)

channels.⌋(SRS\_ModeMgm\_09090)

*(inout)* None

*(out)* None

*Return value* Std\_Return-

Type

Note:

modes:

shutdown)

*(in)*

*[hex]* 0x05

100 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

**[SWS\_ComM\_00795]** ⌈Configuration of ComM\_RequestComMode: Relationship

between users and channels. A user is statically mapped to one or more

<span id="page-100-0"></span>**8.3.6 ComM\_GetMaxComMode**

*Service Name* ComM\_GetMaxComMode

)

Std\_ReturnType ComM\_GetMaxComMode (

 ComM\_UserHandleType User, ComM\_ModeType\* ComMode

*Parameters (in)* User Handle of the user who requests a mode

E\_OK: Successfully returned maximum allowed

E\_NOT\_OK: Return of maximum allowed Communication

Communication Mode

*Use Case*: This function provides the possibility to request the maximum possible mode (e.g. user wants to check if it is possible to get "Full Communication" mode or if

**[SWS\_ComM\_00374]** ⌈If more than one channel is linked to one user request and the maximum allowed modes of the channels are different, then the function ComM\_GetMaxComMode shall return the lowest mode (see [SWS\\_ComM\\_00867](#page-29-2)

**[SWS\_ComM\_00796]** ⌈Configuration of ComM\_GetMaxComMode: Relationship between users and channels. A user is statically mapped to one or more

Mode failed

*Description* Function to query the maximum allowed Communication Mode of the

a limitation/inhibition is active). This is needed for diagnosis/debugging..

*Parameters (out)* ComMode See ComM\_ModeType

corresponding user.

and [SWS\\_ComM\\_00868\)](#page-29-3).⌋(SRS\_ModeMgm\_09149)

<span id="page-100-1"></span>channels.⌋(SRS\_ModeMgm\_09090)

<span id="page-100-2"></span>**[SWS\_ComM\_00079]**⌈

**8.3.7 ComM\_GetRequestedComMode**

*Service Name* ComM\_GetRequestedComMode

*Syntax* Std\_ReturnType ComM\_GetRequestedComMode (

<span id="page-100-3"></span>**[SWS\_ComM\_00085]**⌈

*Service ID [hex]* 0x06

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*(inout)* None

*Return value* Std\_Return-

*Available via* ComM.h

Type

*Syntax*

*Parameters* 

⌋()

101 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

E\_OK: Successfully returned requested Communication

E\_NOT\_OK: Return of requested Communication Mode

 ComM\_UserHandleType User, ComM\_ModeType\* ComMode

*Parameters (in)* User Handle of the user who requests a mode

Mode

failed

*Description* Function to query the currently requested Communication Mode of the

*Rationale for* [SWS\\_ComM\\_00079:](#page-100-2) The requested user "Communication Mode" has to be stored volatile within the Communication Manager Module itself, to prevent

*Comment*: If the Communication Manager Module would not have this service every user has to store the status on its own --> redundant and possibly inconsistent

*Note:* A user is statically mapped to one or more channels. The relationship between

<span id="page-101-0"></span>users and channels is reflected by the configuration (see [ECUC\\_ComM\\_00658\)](#page-186-1).

Std\_ReturnType ComM\_GetCurrentComMode (

 ComM\_UserHandleType User, ComM\_ModeType\* ComMode

*Parameters (out)* ComMode Name of the requested mode

corresponding user.

redundant storage of status information by the users.

)

*Service ID [hex]* 0x07

*(inout)* None

*Parameters* 

*Sync/Async* Synchronous

*Return value* Std\_ReturnType

*Available via* ComM.h

⌋(SRS\_ModeMgm\_09149)

storage of the same data.

<span id="page-101-1"></span>**[SWS\_ComM\_00083]**⌈

)

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Service* 

*Syntax*

*Service ID* 

*[hex]* 0x08

**8.3.8 ComM\_GetCurrentComMode**

*Name* ComM\_GetCurrentComMode

*Reentrancy* Reentrant

102 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

E\_OK: Successfully returned Communication Mode from Bus

E\_NOT\_OK: Return of Communication Mode from Bus State

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

*Available via* ComM.h

<span id="page-102-2"></span>⌋(SRS\_ModeMgm\_09084)

<span id="page-102-1"></span>**[SWS\_ComM\_91002]**⌈

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*[hex]* 0x6a

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*(inout)* None

*(inout)* None

*Return value* Std\_ReturnType

*(in)* User Handle of the user who requests a mode

State Manager

Manager failed

Function to query the current Communication Mode. ComM shall use the corresponding interfaces of the Bus State Managers to get the current

**[SWS\_ComM\_00176]** ⌈If more than one channel is linked to one user request and the modes of the channels are different, the function ComM\_GetCurrentComMode shall return the lowest mode (see [SWS\\_ComM\\_00867](#page-29-2) and

<span id="page-102-3"></span>**[SWS\_ComM\_00798]** ⌈Configuration of ComM\_GetCurrentComMode: Relationship between users and channels. A user is statically mapped to one or more

Std\_ReturnType ComM\_GetCurrentPNCComMode (

 ComM\_UserHandleType User, ComM\_ModeType\* ComMode

*(in)* User Handle of the user who requests a mode

Communication Mode of the network. (Call to Bus State Manager API: <Bus>SM \_

*(out)* ComMode See ComM\_ModeType

GetCurrentComMode(...))

[SWS\\_ComM\\_00868\)](#page-29-3).⌋(SRS\_ModeMgm\_09172)

<span id="page-102-0"></span>channels.⌋(SRS\_ModeMgm\_09090)

)

**8.3.9 ComM\_GetCurrentPNCComMode**

*Service Name* ComM\_GetCurrentPNCComMode

103 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

E\_OK: Successfully returned the state of the PNC referenced by the

E\_NOT\_OK: Return of the PNC state referenced by the given Com

COMM\_E\_NO\_PNC\_ASSIGNED: Function could not provide the current mode of the PNC, since no PNC is assigned to the affected

COMM\_E\_MULTIPLE\_PNC\_ASSIGNED: Function could not provide the current mode of the PNC, since multiple PNCs are assigned to the

*Parameters* 

*Return value*

⌋()

modes.

*Available via* ComM.h

*(out)* ComMode See ComM\_ModeType

given ComMUser

MUser failed

affected user

*Description* The function returns the current Communication Mode of the corresponding PNC

<span id="page-103-0"></span>**[SWS\_ComM\_01022]** ⌈If more than one PNC is assigned to the affected user, the function ComM\_GetCurrentPNCComMode shall return COMM\_E\_MULTIPLE\_PNC\_ASSIGNED as ComMode. ⌋(SRS\_ModeMgm\_09149)

*Comment to* **[\[SWS\\_ComM\\_01022\]](#page-103-0)***:* For multiple PNCs it is not possible to return a consistent communication mode since the PNCs could have different communication

<span id="page-103-1"></span>**[SWS\_ComM\_01023]** ⌈If no PNC is assigned to the affected user, the function ComM\_GetCurrentPNCComMode shall return COMM\_E\_NO\_PNC\_ASSIGNED as

**[SWS\_ComM\_01024]** ⌈If **[\[SWS\\_ComM\\_01022\]](#page-103-0)** and **[\[SWS\\_ComM\\_01023\]](#page-103-1)** do not apply, the function shall query for the current communication mode of the corresponding PNC statemachine the user is assigned to. If the corresponding PNC statemachine is in main state COMM\_PNC\_FULL\_COMMUNICATION, then the function shall return COMM\_FULL\_COMMUNICATION as ComMode. If the corresponding PNC statemachine is main state COMM\_PNC\_NO\_COMMUNCATION, then the function shall return

Note: The service interface ComM\_UserRequest provides the possibility among others to query for the current mode of a channel and to query for the current mode of a PNC. Since the service interface has ComM\_ModeType as a return value type, the main state of the ComM PNC statemachine has to be mapped to the main state

COMM\_NO\_COMMUNICATION as ComMode.⌋(SRS\_ModeMgm\_09149)

PNCs.⌋(SRS\_ModeMgm\_09090, SRS\_ModeMgm\_09246)

user

the affected user is assigned to.

Std\_- Return-Type

ComMode.⌋(SRS\_ModeMgm\_09149)

of the ComM channel statemachine

104 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

**[SWS\_ComM\_01025]** ⌈Configuration of ComM\_GetCurrentPNCComMode: Relationship between users and PNCs. A user is statically mapped to one or more

<span id="page-104-0"></span>**8.3.10 ComM\_GetPncToChannelMapping**

*Service Name* ComM\_GetPncToChannelMapping

 boolean\* MappingTable, uint8\* ChannelCnt, uint8\* PncCnt

Table parameter.

parameter.

COMM\_E\_LEARNING\_ACTIVE. ⌋(SRS\_ModeMgm\_09259)

Std\_ReturnType ComM\_GetPncToChannelMapping (

Pointer to two-dimensional array with the current Pnc-to-channelmapping of the PNC Gateway where the first dimension covers all

Pointer to number of ComM channels that are passed in the Mapping

relevant channels and the second all relevant PNCs.

PncCnt Pointer to number of PNCs, that are passed in the MappingTable

because PNC learning phase is active.

**[SWS\_ComM\_01034]** ⌈Function ComM\_GetPncMappingTable shall be only available if ComMPncGatewayEnabled and ComMDynamicPncToChannelMappingSupport are set to TRUE. ⌋(

**[SWS\_ComM\_01035]** ⌈If ComMDynamicPncToChannelMappingEnabled is set to TRUE on at least one channel and when PNC learning phase is active, then the function ComM\_GetPncMappingTable shall return with

*Description* This function returns the current configuration of the ECUs PNC-to-channel-

E\_OK: Successfully get PNC-to-channel-mapping entry E\_NOT\_OK: Getting of PNC-to-channel-mapping entry failed COMM\_E\_LEARNING\_ACTIVE: Functionality cannot be executed

**[SWS\_ComM\_91013]**⌈

)

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Return value*

*Available via* ComM.h

⌋(SRS\_ModeMgm\_09259)

SRS\_ModeMgm\_09258)

*(out)*

*[hex]* 0x68

*(in)* None

*(inout)* None

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

Mapping Table

Channel Cnt

Std\_- Return-Type

mapping.

105 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

**[SWS\_ComM\_01036]** ⌈If ComMDynamicPncToChannelMappingEnabled is set to TRUE on at least one channel and when PNC learning phase is not active, then the function ComM\_GetPncMappingTable shall provide within MappingTable the current PNC-to-channel mapping as a two-dimensional array where on first dimension all ComM channels where ComMPncGatewayType is set are handled according to their derived order in ComM and on second dimension all configured ComMPnc according to their order given by their ComMPncId. ComM shall also set the parameter ChannelCnt and PncCnt accordingly and return with E\_OK.

*Note:* The content of this MappingTable can only be interpreted correctly by application or tester correctly if the number of Channels and PNCs and their order is

Std\_ReturnType ComM\_UpdatePncToChannelMapping (

Pointer to two-dimensional array with the current Pnc-to-channelmapping of the PNC Gateway where the first dimension covers all

relevant channels and the second all relevant PNCs.

E\_OK: Successfully set PNC-to-channel-mapping entry E\_NOT\_OK: Set of PNC-to-channel-mapping entry failed

COMM\_E\_LEARNING\_ACTIVE: Functionality cannot be executed

Cnt Number of physical channels passed in the MappingTable

PncCnt Number of PNCs passed in the MappingTable

⌋(SRS\_ModeMgm\_09259)

**[SWS\_ComM\_91015]**⌈

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

Mapping Table

channel

Std\_- Return-Type

mapping

**8.3.11 ComM\_UpdatePncToChannelMapping**

*Name* ComM\_UpdatePncToChannelMapping

 uint8 channelCnt, uint8 PncCnt

const boolean\* MappingTable,

<span id="page-105-0"></span>known.

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Return value*

*(inout)* None

*(out)* None

*(in)*

*[hex]* 0x62

106 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

because PNC learning phase is active.

*Description* This function can be used to set entries within the the ECUs PNC-to-channel-

*Available via* ComM.h

⌋(SRS\_ModeMgm\_09259)

⌋(SRS\_ModeMgm\_09258)

<span id="page-106-0"></span>E\_OK.⌋(SRS\_ModeMgm\_09259)

**[SWS\_ComM\_91017]**⌈

*[hex]* 0x63

*Sync/Async* Synchronous

*Syntax*

*Service ID* 

**8.3.12 ComM\_ResetPncToChannelMapping**

*Service Name* ComM\_ResetPncToChannelMapping

 void )

return with E\_NOT\_OK. ⌋(SRS\_ModeMgm\_09259)

COMM\_E\_LEARNING\_ACTIVE.⌋(SRS\_ModeMgm\_09259)

107 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

Std\_ReturnType ComM\_ResetPncToChannelMapping (

**[SWS\_ComM\_01037]** ⌈Function ComM\_UpdatePncMappingTable shall be only available if ComMPncGatewayEnabled and ComMDynamicPncToChannelMappingSupport are set to TRUE.

<span id="page-106-1"></span>**[SWS\_ComM\_01038]** ⌈If ComMDynamicPncToChannelMappingEnabled is set to TRUE on at least one channel and the function ComM\_UpdatePncMappingTable is called, ComM shall check if ChannelCnt matches the number of ComM channels where ComMPncGatewayType is set and PncCnt matches the number of configured ComMPnc. If one parameter does not match and ComMDevErrorDetect is set to TRUE ComM shall call Det\_ReportError with COMM\_E\_WRONG\_PARAMETERS. If one parameter does not match ComM shall

**[SWS\_ComM\_01039]** ⌈If ComMDynamicPncToChannelMappingEnabled is set to TRUE on at least one channel, when passed parameters match (see **[\[SWS\\_ComM\\_01038\]](#page-106-1)**) and when PNC learning phase is active, then the function ComM\_UpdatePncMappingTable shall return with

<span id="page-106-2"></span>**[SWS\_ComM\_01040]** ⌈If ComMDynamicPncToChannelMappingEnabled is set to TRUE on at least one channel, when passed parameters match (see **[\[SWS\\_ComM\\_01038\]](#page-106-1)**) and PNC learning phase is not active, then the function ComM\_UpdatePncMappingTable shall merge for all PNCs the provided information with their current PNC-to-channel mappings whereby MappingTable shall be interpreted as a two-dimensional array with on first dimension all ComM channels where ComMPncGatewayType is set are handled according to their derived order in ComM and on second dimension all configured ComMPnc according to their order given by their ComMPncId. Additionally it shall return with

E\_OK: Successfully reset PNC-to-channel-mapping to default E\_NOT\_OK: Reset of PNC-to-channel-mapping to default failed COMM\_E\_LEARNING\_ACTIVE: Functionality cannot be executed

because PNC learning phase is active.

*Description* This function resets dynamic entries within the ECUs PNC-to-channel-mapping to

**[SWS\_ComM\_01041]** ⌈Function ComM\_ResetPncToChannelMapping shall be only available if ComMPncGatewayEnabled and ComMDynamicPncToChannelMappingSupport are set to TRUE.

**[SWS\_ComM\_01042]** ⌈If ComMDynamicPncToChannelMappingEnabled is set to TRUE on at least one channel and when PNC learning phase is active, then the function ComM\_ResetPncToChannelMapping shall return with

**[SWS\_ComM\_01043]** ⌈If ComMDynamicPncToChannelMappingEnabled is set to TRUE on at least one channel and when PNC learning phase is not active, then the function ComM\_ResetPncToChannelMapping shall set the PNC-to-channel mappings to the default values from the original configuration (i.e. static entries) and

COMM\_E\_LEARNING\_ACTIVE. ⌋(SRS\_ModeMgm\_09259)

return with E\_OK.⌋(SRS\_ModeMgm\_09259)

<span id="page-107-0"></span>**8.3.13 ComM\_PnLearningRequest**

*Name* ComM\_PnLearningRequest

 void )

**[SWS\_ComM\_91019]**⌈

*Service* 

*Syntax*

*Service ID* 

*[hex]* 0x64

*Reentrancy* Non Reentrant

*Parameters (in)* None

*(inout)* None

*(out)* None

*Return value* Std\_Return-

*Available via* ComM.h

⌋(SRS\_ModeMgm\_09259)

⌋(SRS\_ModeMgm\_09258)

Type

default values

*Parameters* 

*Parameters* 

108 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

Std\_ReturnType ComM\_PnLearningRequest (

E\_OK: Successfully started PNC Learning algorithm E\_NOT\_OK: PNC Learning algorithm could not be started

because PNC learning phase is active.

**[SWS\_ComM\_01044]** ⌈Function ComM\_PnLearningRequest shall be only available if ComMDynamicPncToChannelMappingSupport is set to TRUE.

**[SWS\_ComM\_01045]** ⌈If ComMDynamicPncToChannelMappingSupport is set to TRUE on at least one channel and when PNC learning phase is active, then the function ComM\_PnLearningRequest shall return with

Note: When ComM\_PnLearningRequest is called, all relevant communication channels need to be already in COMM\_FULL\_COMMUNICATION state. This could be achieved by requesting an active diagnostic session via call of ComM\_DCM\_ActiveDiagnostic(). The learning phase may be triggered by a

**[SWS\_ComM\_01046]** ⌈If ComMDynamicPncToChannelMappingSupport is set to TRUE on at least one channel and when the PNC learning phase is not active, then the function ComM\_PnLearningRequest shall call the API Nm\_PnLearningRequest on all channels where

**[SWS\_ComM\_01058]** ⌈If ComM\_PnLearningRequest is called, PNC learning phase is inactive and at least one ComMChannel resides in another state than COMM\_FULL\_COMMUNICATION, then the function ComM\_PnLearningRequest

COMM\_E\_LEARNING\_ACTIVE.⌋(SRS\_ModeMgm\_09260)

shall return with E\_NOT\_OK.⌋(SRS\_ModeMgm\_09260)

Triggers the NM to return into NM Repeat Message State and send the Partial Network Learning Bit (in order for receiving nodes to respond) together with the Repeat Message Request Bit (in order for receiving nodes to return into NM Repeat Message State). This function is used for the optional Dynamic PNC-to-channel-

COMM\_E\_LEARNING\_ACTIVE: Functionality cannot be executed

*Sync/Async* Asynchronous

*Reentrancy* Non Reentrant

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

*(in)* None

*(inout)* None

*(out)* None

*Return value* Std\_Return-

*Available via* ComM.h

⌋(SRS\_ModeMgm\_09260)

⌋(SRS\_ModeMgm\_09258)

diagnostic tester.

Type

mapping feature.

109 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

ComMDynamicPncToChannelMappingEnabled is set to TRUE and return with

Std\_ReturnType ComM\_UpdatePncMembership (

membership.

Control Boolean Parameter: 0 = Unset the corresponding Bits in PncBit Mask 1 = Set the corresponding Bits in PncBitMask

PncMembership Array of uint8 with <PNC Vector Length> Elements that holds the

E\_OK: ComM\_PncMembership successfully updated E\_NOT\_OK: Error occurred while updating the PNC

executed because PNC learning phase is active.

This function is used by SWCs to update the PNC membership which is transmitted during PNC Learning. This function is used for the optional Dynamic PNC-to-

COMM\_E\_LEARNING\_ACTIVE: Functionality cannot be

current PNC Membership of the node

E\_OK.⌋(SRS\_ModeMgm\_09260)

**[SWS\_ComM\_91021]**⌈

)

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

*(inout)* None

*(out)* None

*Return value* Std\_Return-

*Available via* ComM.h

⌋(SRS\_ModeMgm\_09263)

TRUE.⌋(SRS\_ModeMgm\_09258)

Type

channel-mapping feature.

*(in)*

*[hex]* 0x65

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

<span id="page-109-0"></span>**8.3.14 ComM\_UpdatePncMembership**

*Service Name* ComM\_UpdatePncMembership

boolean Control,

const uint8\* PncMembership

110 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

**[SWS\_ComM\_01047]** ⌈Function ComM\_UpdatePncMembership shall be only available if ComMDynamicPncToChannelMappingSupport is set to

**[SWS\_ComM\_01048]** ⌈If ComMDynamicPncToChannelMappingSupport is set to TRUE on at least on channel and when PNC learning phase is active, then the

function ComM\_UpdatePncMembership shall return with

<span id="page-110-1"></span>**[SWS\_ComM\_01049]** ⌈If ComMDynamicPncToChannelMappingEnabled is set to TRUE on at least on channel and PNC Learning phase is not active, then the

 When Control = 0, then the current PNC membership shall be applied with logical AND (conjunction) operation on the parameter PncMembership (This

 When Control = 1, then the current PNC membership shall be applied with logical OR (disjunction) operation on the parameter PncMembership (This

function ComM\_UpdatePncMembership shall perform the following actions:

COMM\_E\_LEARNING\_ACTIVE.⌋(SRS\_ModeMgm\_09260)

would only unset the bits out of the PncBitMask)

would only set the bits out of the PncBitMask)

Std\_ReturnType ComM\_PreventWakeUp (

NetworkHandleType Channel,

Channel See NetworkHandleType

is switched on

ComM\_00563)

boolean Status

 Return with E\_OK. ⌋(SRS\_ModeMgm\_09260)

<span id="page-110-0"></span>**8.3.15 ComM\_PreventWakeUp**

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

Std\_- Return-Type

*(in)*

*[hex]* 0x09

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

111 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

*Description* Changes the inhibition status COMM\_NO\_WAKEUP for the corresponding channel.

Status FALSE: Wake up inhibition is switched off TRUE: Wake up inhibition

E\_OK: Successfully changed wake up status for the channel E\_NOT\_OK: Change of wake up status for the channel failed, e.g. ComMEcuGroupClassification disables the functionality (see ECUC\_

⌋(SRS\_ModeMgm\_09157)

<span id="page-111-1"></span>**[SWS\_ComM\_00163]**⌈

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

*(inout)* None

*(out)* None

*Return value* Std\_Return-

*Available via* ComM.h

⌋(SRS\_ModeMgm\_09157)

[ECUC\\_ComM\\_00558\)](#page-166-0).⌋(SRS\_ModeMgm\_09071)

Type

*(in)*

*[hex]* 0x0b

<span id="page-111-0"></span>[ECUC\\_ComM\\_00559\)](#page-168-0).⌋(SRS\_ModeMgm\_09089)

**8.3.16 ComM\_LimitChannelToNoComMode**

*Name* ComM\_LimitChannelToNoComMode

boolean Status

NetworkHandleType Channel,

Channel See NetworkHandleType

ComM\_00563)

112 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

**[SWS\_ComM\_00800]** ⌈Configuration of ComM\_LimitChannelToNoComMode: Configurable with ComMModeLimitationEnabled (see [ECUC\\_ComM\\_00560\)](#page-164-1) and ComMResetAfterForcingNoComm (see

**[SWS\_ComM\_00799]** ⌈Configuration of ComM\_PreventWakeUp: Configurable with ComMWakeupInhibitionEnabled (see

Std\_ReturnType ComM\_LimitChannelToNoComMode (

Status FALSE: Limit channel to COMM\_NO\_COMMUNICATION disabled

TRUE: Limit channel to COMM\_NO\_COMMUNICATION enabled

E\_OK: Successfully changed inhibition status for the channel E\_NOT\_OK: Change of inhibition status for the channel failed, e.g. ComMEcuGroupClassification disables the functionality (see ECUC\_

Changes the inhibition status for the channel for changing from COMM\_NO\_ COMMUNICATION to a higher Communication Mode. (See also ComM\_Limit

ECUToNoComMode, same functionality but for all channels)

<span id="page-112-0"></span>**8.3.17 ComM\_LimitECUToNoComMode**

*Name* ComM\_LimitECUToNoComMode

boolean Status

Std\_ReturnType ComM\_LimitECUToNoComMode (

*(in)* Status FALSE: Limit ECU to COMM\_NO\_COMMUNICATION disabled

TRUE: Limit ECU to COMM\_NO\_COMMUNICATION enabled

E\_OK: Successfully changed inhibition status for the ECU

Changes the inhibition status for the ECU (=all channels) for changing from COMM\_ NO\_COMMUNICATION to a higher Communication Mode. (See also ComM\_Limit

ChannelToNoComMode, same functionality but for a specific channels)

**[SWS\_ComM\_00801]** ⌈Configuration of ComM\_LimitECUToNoComMode: Configurable with ComMModeLimitationEnabled (see [ECUC\\_ComM\\_00560\)](#page-164-1) and ComMResetAfterForcingNoComm (see

E\_NOT\_OK: Change of inhibition status for the ECU failed, e.g. Com MEcuGroupClassification disables the functionality (see ECUC\_Com

<span id="page-112-2"></span>**[SWS\_ComM\_00124]**⌈

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

*(inout)* None

*(out)* None

*Return value* Std\_-

*Available via* ComM.h

⌋(SRS\_ModeMgm\_09157)

<span id="page-112-3"></span>**[SWS\_ComM\_00224]**⌈

*Service ID [hex]* 0x0d

*Sync/Async* Synchronous

*Syntax*

ReturnType

<span id="page-112-1"></span>[ECUC\\_ComM\\_00558\)](#page-166-0).⌋(SRS\_ModeMgm\_09071)

uint16\* CounterValue

**8.3.18 ComM\_ReadInhibitCounter**

*Service Name* ComM\_ReadInhibitCounter

)

M\_00563)

*[hex]* 0x0c

113 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

Std\_ReturnType ComM\_ReadInhibitCounter (

*Reentrancy* Non Reentrant

*Parameters (in)* None

*(inout)* None

*Return value* Std\_Return-

*Available via* ComM.h

⌋(SRS\_ModeMgm\_09156)

<span id="page-113-1"></span>**[SWS\_ComM\_00108]**⌈

*Service ID [hex]* 0x0e

*Parameters (in)* None

*(inout)* None

*Parameters (out)* None

*Return value* Std\_Return-

Type

Counter.

*Parameters* 

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

Type

<span id="page-113-0"></span>configured.⌋(SRS\_ModeMgm\_09156)

**8.3.19 ComM\_ResetInhibitCounter**

*Service Name* ComM\_ResetInhibitCounter

 void )

user requests.

*Parameters* 

114 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

*Description* This function resets the Inhibited COMM\_FULL\_COMMUNICATION request

COMMUNICATION Counter

Counter failed

E\_OK: Successfully reset of Inhibit COMM\_FULL\_

E\_NOT\_OK: Reset of Inhibit COMM\_FULL\_COMMUNICATION

*Parameters (out)* CounterValue Amount of rejected COMM\_FULL\_COMMUNICATION user

*Description* This function returns the amount of rejected COMM\_FULL\_COMMUNICATION

**[SWS\_ComM\_00802]** ⌈Configuration of ComM\_ReadInhibitCounter: Configurable with ComMModeLimitationEnabled (see [ECUC\\_ComM\\_00560\)](#page-164-1). Function will only be available if ComMModeLimitationEnabled (see [ECUC\\_ComM\\_00560\)](#page-164-1) is enabled and ComMGlobalNvMBlockDescriptor is

Std\_ReturnType ComM\_ResetInhibitCounter (

E\_OK: Successfully returned Inhibition Counter E\_NOT\_OK: Return of Inhibition Counter failed

requests.

*Available via* ComM.h

⌋(SRS\_ModeMgm\_09156)

<span id="page-114-3"></span>**[SWS\_ComM\_00552]**⌈

*Service ID [hex]* 0x0f

*(inout)* None

*Parameters (out)* None

*Return value* Std\_Return-

*Available via* ComM.h

**8.3.21 ComM\_GetVersionInfo**

*Service ID [hex]* 0x10

<span id="page-114-2"></span>**[SWS\_ComM\_00370]**⌈

Type

*Service Name* ComM\_GetVersionInfo

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

*Parameters* 

<span id="page-114-1"></span>⌋()

*Syntax*

<span id="page-114-0"></span>configured.⌋(SRS\_ModeMgm\_09155)

)

**8.3.20 ComM\_SetECUGroupClassification**

*Service Name* ComM\_SetECUGroupClassification

115 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

Std\_VersionInfoType\* Versioninfo

void ComM\_GetVersionInfo (

**[SWS\_ComM\_00803]** ⌈Configuration of ComM\_ResetInhibitCounter: Configurable with ComMModeLimitationEnabled (see [ECUC\\_ComM\\_00560\)](#page-164-1). Function will only be available if ComMModeLimitationEnabled (see [ECUC\\_ComM\\_00560\)](#page-164-1) is enabled and ComMGlobalNvMBlockDescriptor is

Std\_ReturnType ComM\_SetECUGroupClassification (

E\_OK: Successfully change the ECU Group Classification

E\_NOT\_OK: Change of the ECU Group Classification Status

ComM\_InhibitionStatusType Status

*Parameters (in)* Status See ComM\_InhibitionStatusType

Status

failed

*Description* Changes the ECU Group Classification status (see chapter 10.2.2)

*Sync/Async* Synchronous

*Parameters (out)* Versioninfo See Std\_VersionInfoType

*Description* This function returns the version information of this module

**[SWS\_ComM\_00620]** ⌈All the provided indication functions shall be implemented

*Note:* All functions in this chapter requires that the ComM module is initialized

void ComM\_Nm\_NetworkStartIndication (

NetworkHandleType Channel

*(in)* Channel See NetworkHandleType

*Reentrancy* Reentrant

*Parameters (in)* None

*Parameters (inout)* None

*Return value* None

*Available via* ComM.h

**8.4 Callback notifications**

**8.4.1 AUTOSAR Network Management Interface**

**8.4.1.1 ComM\_Nm\_NetworkStartIndication**

*Service Name* ComM\_Nm\_NetworkStartIndication

<span id="page-115-0"></span>⌋(SRS\_BSW\_00407)

pre-compile time.⌋()

<span id="page-115-2"></span>**[SWS\_ComM\_00383]**⌈

*[hex]* 0x15

)

*Sync/Async* Asynchronous

*Reentrancy* Reentrant

*(inout)* None

*(out)* None

*Return value* None

<span id="page-115-1"></span>correctly.

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

116 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

*Description* Indication that a NM-message has been received in the Bus Sleep Mode, what

*Available via* ComM\_Nm.h

⌋()

indicates that some nodes in the network have already entered the Network Mode.

117 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

**8.4.1.2 ComM\_Nm\_NetworkMode**

*Service Name* ComM\_Nm\_NetworkMode

)

void ComM\_Nm\_NetworkMode ( NetworkHandleType Channel

*Description* Notification that the network management has entered Network Mode.

void ComM\_Nm\_PrepareBusSleepMode (

NetworkHandleType Channel

*(in)* Channel Channel

*Parameters (in)* Channel Channel

<span id="page-117-0"></span>**[SWS\_ComM\_00390]**⌈

*Service ID [hex]* 0x18

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

<span id="page-117-1"></span>**[SWS\_ComM\_00391]**⌈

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

118 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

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

**8.4.1.4 ComM\_Nm\_BusSleepMode**

*Service Name* ComM\_Nm\_BusSleepMode

)

*Sync/Async* Asynchronous

*Reentrancy* Reentrant

*(inout)* None

*(out)* None

*Return value* None

*Available via* ComM\_Nm.h

<span id="page-118-0"></span>**[SWS\_ComM\_00792]**⌈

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

<span id="page-118-1"></span>**[SWS\_ComM\_00392]**⌈

*[hex]* 0x1a

119 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

Notification that the network management has entered Bus-Sleep Mode. This callback function should perform a transition of the hardware and transceiver to

If NmIf has started to shut down the coordinated busses, AND not all coordinated busses have indicated bus sleep state, AND on at least on one of the coordinated busses NM is restarted, THEN the NM Interface shall call the callback function Com M\_Nm\_RestartIndication with the nmNetworkHandle of the channels which have

*(inout)*

*Parameters* 

*Description*

⌋()

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

*[hex]* 0x66

*(out)* None

*Return value* None

*Available via* ComM\_Nm.h

**[SWS\_ComM\_91024]**⌈

)

*Sync/Async* Asynchronous

*Reentrancy* Reentrant

*(inout)* None

*(out)* None

*Return value* None

*Available via* ComM\_Nm.h

⌋(SRS\_ModeMgm\_09265)

**[SWS\_ComM\_91026]**⌈

already indicated bus sleep state.

**8.4.1.6 ComM\_Nm\_RepeatMessageLeftIndication**

*Service Name* ComM\_Nm\_RepeatMessageLeftIndication

NetworkHandleType Channel

*(in)* Channel See NetworkHandleType

indicate that learning phase ends.

**8.4.1.7 ComM\_Nm\_PncLearningBitIndication**

*Service Name* ComM\_Nm\_PncLearningBitIndication

*Syntax* void ComM\_Nm\_PncLearningBitIndication (

void ComM\_Nm\_RepeatMessageLeftIndication (

120 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

Notification that the state of all <Bus>Nm has left RepeatMessage. This interface is used to indicate by the optional Dynamic PNC-to-channel-mapping feature to

NetworkHandleType Channel

*Description* Service to indicate that an NM message with set PNC Learning Bit has been

void ComM\_Nm\_ForwardSynchronizedPncShutdown (

*Parameters (in)* Channel See NetworkHandleType

**8.4.1.8 ComM\_Nm\_ForwardSynchronizedPncShutdown**

 NetworkHandleType Channel, const uint8\* PncBitVectorPtr

*Name* ComM\_Nm\_ForwardSynchronizedPncShutdown

Channel Channel

PncBitVector

Ptr

)

received.

*Service ID [hex]* 0x69

*Parameters* 

*Sync/Async* Asynchronous

*Reentrancy* Reentrant

*(inout)* None

*Parameters (out)* None

*Return value* None

*Available via* ComM\_Nm.h

⌋(SRS\_ModeMgm\_09261)

)

*Sync/Async* Synchronous

*Reentrancy* Reentrant

**[SWS\_ComM\_91030]**⌈

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

*(inout)* None

*(out)* None

*Return value* None

*(in)*

*[hex]* 0x6b

121 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

Pointer to PNC Bit vector with all PNC bits set to "1" which are

indicated for a synchronized PNC shutdown

If an ECU in role of an intermediate PNC coordinator receives a PN shutdown message via a <Bus>Nm, then ComM is immediately indicated via ComM\_Nm\_ ForwardSynchronizedPncShutdown to forward the request for a synchronized PNC shutdown of the affected PNCs given by PncBitVectorPtr. Therefore, ComM will

immediately release the affected PNC state machines and forward the PNC bit vector to the affected ComM Channels and the corresponding NM channels, respectively. Note: This supports a nearly synchronized PNC shutdown across the PN topology

Pointer to the PNC bit vector which contain the current aggregated

internal and external PNC requests (EIRA)

*Description* Function to indicate the current aggregated external / internal PNC request called

from the top-level PNC coordinator down to the subordinated PNC node.

*Available via* ComM\_Nm.h

⌋(SRS\_ModeMgm\_09269)

**[SWS\_ComM\_91028]**⌈

*[hex]* 0x6c

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (in)* PncBit

*(inout)* None

*(out)* None

*Return value* None

*Available via* ComM\_Nm.h

**[SWS\_ComM\_91029]**⌈

*Service ID [hex]* 0x6d

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Syntax*

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

**8.4.1.9 ComM\_Nm\_UpdateEIRA**

)

*Service Name* ComM\_Nm\_UpdateEIRA

VectorPtr

by Nm.

**8.4.1.10 ComM\_Nm\_UpdateERA**

*Service Name* ComM\_Nm\_UpdateERA

)

⌋(SRS\_ModeMgm\_09248, SRS\_ModeMgm\_09250)

void ComM\_Nm\_UpdateERA ( NetworkHandleType Channel, const uint8\* PncBitVectorPtr

void ComM\_Nm\_UpdateEIRA ( const uint8\* PncBitVectorPtr

122 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

PNC bit vector which contain the current external PNC requests

(ERA) received on the given channel

*Description* Function to indicate the current external PNC request per channel called by Nm.

void ComM\_DCM\_ActiveDiagnostic ( NetworkHandleType Channel

*Parameters (in)* Channel Channel needed for Diagnostic communication

*Description* Indication of active diagnostic by the DCM.

*Syntax* void ComM\_DCM\_InactiveDiagnostic (

*Parameters (in)*

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* None

<span id="page-122-1"></span>**[SWS\_ComM\_00873]**⌈

*Service ID [hex]* 0x1f

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

<span id="page-122-2"></span>**[SWS\_ComM\_00874]**⌈

*Available via* ComM\_Dcm.h

**8.4.2.2 ComM\_DCM\_InactiveDiagnostic**

*Service Name* ComM\_DCM\_InactiveDiagnostic

*Syntax*

⌋()

*Available via* ComM\_Nm.h

Channel Channel

<span id="page-122-0"></span>⌋(SRS\_ModeMgm\_09248, SRS\_ModeMgm\_09250)

*Service Name* ComM\_DCM\_ActiveDiagnostic

)

**8.4.2.1 ComM\_DCM\_ActiveDiagnostic**

**8.4.2 AUTOSAR Diagnostic Communication Manager Interface**

PncBitVector

Ptr

123 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

NetworkHandleType Channel

*Parameters (in)* Channel Channel no longer needed for Diagnostic communication

*Description* Indication of inactive diagnostic by the DCM.

**8.4.3 AUTOSAR ECU State Manager Interface**

*Service Name* ComM\_EcuM\_WakeUpIndication

)

*Parameters (in)* Channel Channel

*Description* Notification of a wake up on the corresponding channel.

**8.4.3.1 ComM\_EcuM\_WakeUpIndication**

)

*Service ID [hex]* 0x20

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

<span id="page-123-1"></span>**[SWS\_ComM\_00275]**⌈

*Service ID [hex]* 0x2a

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

**[SWS\_ComM\_91001]**⌈

*Available via* ComM\_EcuM.h

**8.4.3.2 ComM\_EcuM\_PNCWakeUpIndication**

<span id="page-123-0"></span>⌋()

*Syntax*

⌋()

*Available via* ComM\_Dcm.h

124 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

void ComM\_EcuM\_WakeUpIndication (

NetworkHandleType Channel

*Service Name* ComM\_EcuM\_PNCWakeUpIndication

)

*Service ID [hex]* 0x37

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

**Interface**

<span id="page-124-1"></span>**[SWS\_ComM\_00871]**⌈

*Service ID [hex]* 0x35

*(inout)* None

*Parameters (out)* None

*Return value* None

*Parameters (in)*

*Parameters* 

*Sync/Async* Asynchronous

*Reentrancy* Non Reentrant

*Available via* ComM\_EcuM.h

**8.4.4.1 ComM\_CommunicationAllowed**

)

*Service Name* ComM\_CommunicationAllowed

boolean Allowed

Channel Channel

allowed

*Sync/Async* Synchronous

*Reentrancy* Reentrant

PNCHandleType PNCid

*Parameters (in)* PNCid Identifier of the partial network cluster

void ComM\_EcuM\_PNCWakeUpIndication (

*Description* Notification of a wake up on the corresponding partial network cluster.

**8.4.4 AUTOSAR ECU State Manager and Basic Software Mode Manager** 

void ComM\_CommunicationAllowed ( NetworkHandleType Channel,

*Syntax*

<span id="page-124-0"></span>⌋()

*Syntax*

125 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

Allowed TRUE: Communication is allowed FALSE: Communication is not

*Description* EcuM or BswM shall indicate to ComM when communication is allowed. If EcuM/

Flex is used: BswM

*Available via* ComM\_BswM.h

<span id="page-125-0"></span>**8.4.5 Bus State Manager Interface**

)

*Sync/Async* Asynchronous

*Reentrancy* Reentrant

**8.4.5.1 ComM\_BusSM\_ModeIndication**

*Service Name* ComM\_BusSM\_ModeIndication

void ComM\_BusSM\_ModeIndication ( NetworkHandleType Channel, ComM\_ModeType ComMode

Channel See NetworkHandleType

ComMode See ComM\_ModeType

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

*Service ID* 0x34

)

**8.4.5.2 ComM\_BusSM\_BusSleepMode**

*Name* ComM\_BusSM\_BusSleepMode

void ComM\_BusSM\_BusSleepMode ( NetworkHandleType Channel

*(in)*

⌋()

*Service* 

*Syntax*

*[hex]* 0x33

126 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

*Description* Indication of the actual bus mode by the corresponding Bus State Manager. ComM

shall propagate the indicated state to the users with means of the RTE and BswM.

*[hex]*

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

<span id="page-126-0"></span>⌋()

<span id="page-126-1"></span>reentrant.

*Service* 

*Syntax*

*Service ID* 

*Description*

*[hex]* 0x60

*(inout)* None

*(out)* None

*Return value* None

*Available via* ComM.h

Bus-Sleep.

TRUE)

**8.5 Scheduled functions**

**8.5.1 ComM\_MainFunction**

 void )

*Name* ComM\_MainFunction\_<ComMChannel.ShortName>

Main Function for each channel of ComM. Precondition: ComM shall be initialized

**[SWS\_ComM\_00429]**⌈

SLAVE\_PASSIVE.

*Sync/Async* Synchronous

*(in)* Channel Identification of the channel

Notification of the corresponding Bus State Manager that the actual bus mode is

Only applicable for ComM channels with ComMNmVariant set to SLAVE\_ACTIVE or

E.g. LIN slaves (ComMNMVariant = SLAVE\_ACTIVE) or Ethernet channels with OA TC10 compliant Ethernet hardware which act as passive communication slave (Com MNMVariant = SLAVE\_PASSIVE and EthTrcvActAsSlavePassiveEnabled set to

*Reentrancy* Reentrant

127 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

This function shall perform the processing of the AUTOSAR ComM activities that are not directly initiated by the calls e.g. from the RTE. There shall be one dedicated

void ComM\_MainFunction\_<ComMChannel.ShortName> (

These functions are directly called by Basic Software Scheduler. The following functions shall have no return value and no parameter. All functions shall be non

*Available via* SchM\_ComM.h

**8.6 Expected interfaces**

**8.6.1 Mandatory Interfaces**

**[SWS\_ComM\_00828]**⌈

<span id="page-127-1"></span>the required interfaces is shown in [Figure 1](#page-17-4).

*API Function Header File Description*

BswM\_Com

Dcm\_Com M.h

Dcm\_Com M.h

Dcm\_Com M.h

M.h

⌋(SRS\_BSW\_00373)

<span id="page-127-0"></span>function

the module.

<Bus>SM\_Get-CurrentCom-

<Bus>SM\_- RequestCom-

BswM\_ComM\_- CurrentMode

Dcm\_ComM\_- FullComMode-Entered

Dcm\_ComM\_- NoComMode-Entered

Dcm\_ComM\_- SilentCom-ModeEntered

Nm\_Network-

Release Nm.h

Mode

Mode

128 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

configured as CAN).

**[SWS\_ComM\_00818]** ⌈Channel.ShortName shall be used to configure

*Note:* ComMChannel.ShortName is the short name of the ComMChannel container that will be managed by the ComM\_MainFunction\_<ComMChannel.ShortName>

In this chapter all interfaces required from other modules are shown. An overview of

This chapter defines all interfaces which are required to fulfil the core functionality of

State Manager.

mode of a ComM channel.

COMM\_FULL\_COMMUNICATION.

COMM\_NO\_COMMUNICATION.

COMM\_SILENT\_COMMUNICATION.

Manager.

<Bus>SM.h Function to query the actual communication mode from the <Bus>

<Bus>SM.h Function to request a communication mode from the <Bus> State

Function called by ComM to indicate the current communication

This call informs the Dcm module about a ComM mode change to

This call informs the Dcm module about a ComM mode change to

This call informs the Dcm module about a ComM mode change to

This function calls the <Bus>Nm\_NetworkRelease bus specific function in case NmBusType is not set to NM\_BUSNM\_LOCALNM (e.g. CanNm\_NetworkRelease function is called if channel is

ComM\_MainFunction\_<ComMChannel.ShortName> (see section 10.2.2) .⌋()

This function calls the <Bus>Nm\_NetworkRequest (e.g. CanNm\_ NetworkRequest function is called if channel is configured as CAN) function in case NmBusType is not set to NM\_BUSNM\_LOCALNM.

This function calls the <Bus>Nm\_PassiveStartUp function in case NmBusType is not set to NM\_BUSNM\_LOCALNM (e.g. CanNm\_ PassiveStartUp function is called for NM\_BUSNM\_CANNM).

Status NvM.h Service to read the block dependent error/status information.

block.

block.

<span id="page-128-0"></span>**8.6.1.1 AUTOSAR NVRAM Manager module**

**[\[SWS\\_ComM\\_01049\]](#page-110-1)**). ⌋()

data shall be read and stored

**8.6.1.2 AUTOSAR Bus State Manager**

communication mode if necessary.⌋()

"ComMCDDBusPrefix".⌋(SRS\_ModeMgm\_09207)

RAM block.

Block NvM.h Service to copy the data of the NV block to its corresponding RAM

Block NvM.h Service to copy the data of the RAM block to its corresponding NV

[**SWS\_ComM\_00103]** ⌈The ComM module shall use the corresponding standardized services of the NVRAM Manager module (see SWS\_ComM\_00828) for storing and reading non-volatile configuration data ComMNoWakeup (see [ECUC\\_ComM\\_00569\)](#page-178-0), ComMEcuGroupClassification (see [ECUC\\_ComM\\_00563\)](#page-163-0), inhibition status (see [SWS\\_ComM\\_00157\)](#page-75-1), the Inhibit counter (see [SWS\\_ComM\\_00140\)](#page-78-7), the PNCto-channel Mapping (see **[\[SWS\\_ComM\\_01040\]](#page-106-2)**) and the PNC membership (see

*Comment:* See [SWS\\_ComM\\_00864](#page-96-4) and [SWS\\_ComM\\_00865](#page-97-3) when configuration

**[SWS\_ComM\_00962]**⌈ The prefix for the StateManager APIs ("<Bus>SM") shall be CanSM, LinSM, FrSM, EthSM if the Parameter ComMBusType is COMM\_BUS\_TYPE\_CAN, COMM\_BUS\_TYPE\_LIN, COMM\_BUS\_TYPE\_FR or

**[SWS\_ComM\_00957]**⌈ If ComMBusType = "COMM\_BUS\_TYPE\_CDD" the API prefix ("<Bus>SM") shall be configured in the Parameter

**[SWS\_ComM\_00963]**⌈ The Communication Manager module shall use <Bus>SM\_GetCurrentComMode() from the State Manager to query the current

For details refer to the AUTOSAR NVRAM Manager module Specification [7].

COMM\_BUS\_TYPE\_ETH accordingly.⌋(SRS\_ModeMgm\_09155)

NvM.h Service to restore the default data to its corresponding permanent

Nm\_Network-

Nm\_Passive-

NvM\_GetError-

NvM\_RestoreP-RAMBlock-Defaults

NvM\_Read-

NvM\_Write-

⌋()

Request Nm.h

StartUp Nm.h

129 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

**[SWS\_ComM\_00958]**⌈ The Communication Manager module shall use <BusSm>\_RequestComMode() from the State Manager to request a dedicated

When it is necessary to request a dedicated communication mode depends on the

For details of the functionality of the Bus State Manager modules refer to their

*Comment:* Those APIs can be called re-entrant, as long as different channel &

**[SWS\_ComM\_00261]** ⌈The ComM module shall use the corresponding functions to synchronize the bus start-up and shutdown of the Network Management (see

**[SWS\_ComM\_00266]** ⌈The ComM module shall use the corresponding functions

*Comment*: DCM provides no functions to start/stop transmission and reception. DCM

**[SWS\_ComM\_00091]** ⌈The ComM module shall use the corresponding function

**[SWS\_ComM\_00663]** ⌈If more than one channel is linked to one user request and

<span id="page-129-1"></span>**[SWS\_ComM\_00662]** ⌈The sequence of users shall start with user 0 up to user N

the lowest mode to the user.⌋(SRS\_ModeMgm\_09085)

<span id="page-129-0"></span>**8.6.1.5 AUTOSAR RTE interface provided by RTE to ComM for the SW-C**

provided by DCM (see SWS\_ComM\_00828) to control the communication

ensures to control communication according the indicated Communication

provided by RTE to indicate modes to the users. There shall be one indication per user. Fan-out in case of a mode indication related to more than one user shall be done by the Communication Manager

the modes of the channels are different, the ComM module shall indicate

and the name of the mode ports shall be UM000, UM001, ...

current status of each instance of the channel state machine (see above).

communication mode.⌋()

Specification [\[23\]](#page-14-0), [\[24\]](#page-14-1), [\[25\]](#page-14-2), [\[28\]](#page-14-3).

**8.6.1.3 AUTOSAR Network Management Interface**

capabilities of the DCM module.⌋()

For details refer to the AUTOSAR DCM Specification [11].

Module.⌋(SRS\_ModeMgm\_09085)

UM<N>.⌋(SRS\_ModeMgm\_09090)

Manager Module states.

For details refer to the AUTOSAR NM Interface Specification [9].⌋()

**8.6.1.4 AUTOSAR Diagnostic Communication Manager Module**

controller numbers are used.

SWS\_ComM\_00828).

130 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

*Rationale for* [SWS\\_ComM\\_00662:](#page-129-1) It shall be possible to use the port based API also

**[SWS\_ComM\_00778]** ⌈The ComM module shall explicitly indicate changes in modes

*Comment*: There is one such port per configured user to which a SW-C is connected.

*Implementation Hint:* An implementation of the ComM module could use any of the

An implementation of the Communication Manager Module can use the "Rte\_Ports"

/\* Return an array of all ports that provide the interface ComM\_CurrentMode.

The number of such userModePorts can be obtained through the call

To signal that a user n is in a new mode, the Communication Manager Module should: userModePorts[n].Switch\_currentMode(newMode)

For details refer to the AUTOSAR RTE specification [8] and AUTOSAR Services

**[SWS\_ComM\_00861]** ⌈The ComM module shall use the corresponding function provided by BswM to report the states of Communication Manager Module channels

For details refer to AUTOSAR Basic Software Mode Manager module [\[29\] .](#page-14-4)

to each individual user, to which a SW-C is connected. The ComM module shall do this by calling the right API on the RTE through the ports

For users not used by SW-Cs (e.g. the users created due to

normal RTE-mechanisms to signal changes in the mode to the users. Given the specific configurability of the Communication Manager Module, using the RTE "Indirect API" seems most appropriate. This works as follows

Because of the specific naming conventions chosen, the element n in this array of ports will reference to the port UM<nnn>. For example

Rte\_NPorts\_ComM\_CurrentMode\_P(). This value corresponds to the

*Comment*: Within the array of ports, the ports are named alphabetically.

[ECUC\\_ComM\\_00840\)](#page-162-0) no mode port will be created.

API to obtain an array of the "UMnnn" ports at run-time:

userModePorts[1] will be a handle on port UM001 \*/

to address specific users directly.

"UMnnn".⌋(SRS\_ModeMgm\_09085)

(consult the RTE specification for details).

userModePorts = Rte\_Ports\_ComM\_CurrentMode\_P();

size of the COMM\_USER\_LIST array.

Mode Management specification [21].

<span id="page-130-0"></span>**8.6.1.6 Basic Software Mode Manager (BswM)**

(see SWS\_ComM\_00828).⌋()

131 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

This chapter defines all interfaces which are required to fulfill an optional functionality

ComM.h Function is called by ComM to signal a shutdown.

in the context of the Nm\_Mainfunction.

transmit the PNC shutdown requests.

The Communication Manager module shall use Det\_ReportError from the Default

Nm\_UpdateIRA Nm.h Indication by ComM of internal PNC requests. This is used to aggregate the internal PNC requests.

to-channel-mapping feature.

ComM.h Function is called by ComM to indicate the current mode of the PNC.

Set Repeat Message Request Bit and Partial Network Learning Bit for NM messages transmitted next on the bus. For that purpose <Bus>Nm\_PnLearningRequest shall be called (e.g. CanNm\_Pn LearningRequest function if channel is configured as CAN). This will force all nodes to enter the PNC Learning Phase and re-enter Repeat Message Stat. This is needed for the optional Dynamic PNC-

This function store the request for a synchronized PNC shutdown of a particular PNC given by PncId per given NM-Channel. The

handling of the synchronized PNC shutdown process is mainly done

The function call is only valid if NmStandardBusType is not set to NM\_BUSNM\_LOCALNM as a <Bus>Nm like CanNm is needed to

<span id="page-131-0"></span>**8.6.2 Optional Interfaces**

**[SWS\_ComM\_00829]**⌈

*API Function Header* 

*File Description*

BswM\_

BswM\_

Nm.h

<span id="page-131-1"></span>Error Tracer Module to report development errors.

of the module.

BswM\_ComM\_- CurrentPNCMode

BswM\_ComM\_- InitiateReset

Nm\_PnLearning-

Nm\_Request-SynchronizedPnc-

Shutdown

⌋()

<span id="page-131-2"></span>None.

Request Nm.h

**8.6.2.1 AUTOSAR DET**

**8.6.3 Configurable Interfaces**

**8.7 Service Interfaces**

**[SWS\_ComM\_00904]**⌈

<span id="page-131-3"></span>**8.7.1 Sender-Receiver-interfaces**

<span id="page-131-4"></span>**8.7.1.1 ComM\_CurrentChannelRequest**

*Name* ComM\_CurrentChannelRequest\_{channel\_name}

132 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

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

E\_NOT\_OK

*Comment* returns the inhibition status of a channel

Status

0 E\_OK Operation successful

Communication Manager Module to inhibit communication mode for a given channel.

*Comment*

*Variation*

*Data Elements*

<span id="page-132-0"></span>⌋()

*IsService* true

PER\_CHANNEL

Enabled)} == true

fullComRequestors

**8.7.2 Client-Server-interfaces**

**[SWS\_ComM\_00743]**⌈

*IsService* true

*Possible Errors*

*Parameters*

<span id="page-132-1"></span>**8.7.2.1 ComM\_ChannelLimitation**

*Name* ComM\_ChannelLimitation

*Operation* GetInhibitionStatus

*Variation* --

*Possible Errors* E\_OK

*Mapped to API* ComM\_GetInhibitionStatus

133 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

*Type* ComM\_InhibitionStatusType

Changes the inhibition status for the channel for changing from COMM\_NO\_

(See also ComM\_LimitECUToNoComMode, same functionality but for all channels)

*Comment* FALSE: Limit channel to COMM\_NO\_COMMUNICATION disabled

A SW-C playing the role of a "Mode Manager" can use this interface to configure the Communication Manager Module to take precautions against awakening other ECU's

TRUE: Limit channel to COMM\_NO\_COMMUNICATION enabled

COMMUNICATION to a higher Communication Mode.

*Operation* LimitChannelToNoComMode

Status

E\_OK E\_NOT\_OK

<span id="page-133-0"></span>**8.7.2.2 ComM\_ChannelWakeup**

*Name* ComM\_ChannelWakeup

**[SWS\_ComM\_00742]**⌈

*API* ComM\_LimitChannelToNoComMode

*Type* boolean

*Direction* IN

*Variation* --

by starting the communication.

*Operation* GetInhibitionStatus

*Variation* --

*Mapped to API* ComM\_GetInhibitionStatus

*Variation* {ecuc(ComM/ComMGeneral.ComMWakeupInhibitionEnabled)} == true

1 E\_NOT\_OK Operation failed

*Comment* returns the inhibition status of a channel

Status

0 E\_OK Operation successful

*Comment*

*Mapped to* 

*Parameters*

*Possible Errors*

*Comment*

*Possible Errors*

*Parameters*

*IsService* true

⌋()

*Variation* --

134 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

*Direction* OUT

*Type* ComM\_InhibitionStatusType

*Comment* --

*Variation* --

*Comment* Changes the inhibition status COMM\_NO\_WAKEUP for the corresponding

*Type* boolean

*Direction* IN

*Comment* --

*Variation* --

*Variation* {ecuc(ComM/ComMGeneral.ComMModeLimitationEnabled)} == true

1 E\_NOT\_OK Operation failed

0 E\_OK Operation successful

NO\_COMMUNICATION to a higher Communication Mode.

E\_NOT\_OK

*Possible Errors* E\_OK

*Operation* PreventWakeUp

*Variation* --

*Parameters*

*Possible Errors*

⌋()

channel.

*Mapped to API* ComM\_PreventWakeUp

Status

E\_OK E\_NOT\_OK

<span id="page-134-0"></span>**8.7.2.3 ComM\_ECUModeLimitation**

*Name* ComM\_ECUModeLimitation

*Operation* LimitECUToNoComMode

channels)

*API* ComM\_LimitECUToNoComMode

the behavior of the entire ECU.

**[SWS\_ComM\_00741]**⌈

*IsService* true

*Possible Errors*

*Comment*

*Mapped to* 

*Variation* --

135 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

Changes the inhibition status for the ECU (=all channels) for changing from COMM\_

(See also ComM\_LimitChannelToNoComMode, same functionality but for a specific

*Comment* A SW-C which plays the role of a "Mode Manager" can use this interface to change

*Comment* FALSE: Limit ECU to COMM\_NO\_COMMUNICATION disabled

*Comment* returns the value of the 'inhibited full communication request counter'

*Variation* {ecuc(ComM/ComMGeneral.ComMGlobalNvMBlockDescriptor)} != NULL

*Type* uint16

*Direction* OUT

*Comment* --

*Variation* --

*Variation* {ecuc(ComM/ComMGeneral.ComMGlobalNvMBlockDescriptor)} != NULL

*Comment* reset the "inhibited full communication request counter"

*Comment* changes the ECU group classification status

*Mapped to API* ComM\_SetECUGroupClassification

Status

TRUE: Limit ECU to COMM\_NO\_COMMUNICATION enabled

136 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

*Type* ComM\_InhibitionStatusType

*Parameters*

*Possible Errors*

*Parameters*

*Possible Errors* E\_OK

*Possible Errors* E\_OK

*Variation* --

*Parameters*

Status

E\_OK E\_NOT\_OK

*Operation* ReadInhibitCounter

*Mapped to API* ComM\_ReadInhibitCounter

CounterValue

E\_NOT\_OK

*Operation* ResetInhibitCounter

*Mapped to API* ComM\_ResetInhibitCounter

E\_NOT\_OK

*Operation* SetECUGroupClassification

*Type* boolean

*Direction* IN

*Variation* --

*Direction* IN

*Comment* --

*Variation* --

A SW-C that wants to explicitly direct the local Communication Manager Module of the ECU towards a certain state requires the client-server interface ComM\_UserRequest. Through this interface, the SW-C could either set the desired state of all communication channels (if the user is mapped to one or more channels) or of all PNCs (if the user is

<sup>2</sup> E\_MODE\_LIMITATION ComMMode cannot be granted because of Com MMode inhibition

<sup>4</sup> E\_NO\_PNC\_ASSIGNED Operation is not possible since no PNC is assigned

Returns the current Communication Manager Module mode for the SW-C-Return the current Communication Manager Modul channel mode to the SW-C. Please note: the channel mode is returned. Even though the affected user is assigned to a PNC. (see

to the affected ComMUser

Operation is not possible since multiple PNCs are

assigned to the affected ComMUser

mapped to one or more PNCs) that are relevant for that component to "No

E\_NOT\_OK

Communication" or "Full Communication".

E\_MULTIPLE\_PNC\_

ComM\_GetCurrentComMode)

ASSIGNED

0 E\_OK Operation successful

1 E\_NOT\_OK Operation failed

*Possible Errors* E\_OK

<span id="page-136-0"></span>**8.7.2.4 ComM\_UserRequest**

*Name* ComM\_UserRequest

**[SWS\_ComM\_01000]**⌈

⌋()

*Comment*

*IsService* true

*Variation* --

*Possible Errors*

*Comment*

*Mapped to* 

*Parameters*

*Variation* --

3

*Operation* GetCurrentComMode

*API* ComM\_GetCurrentComMode

ComMode

137 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

*Type* ComM\_ModeType

*Direction* OUT

*Comment* --

Return the current Communication Manager Modul PNC mode to the SW-C. Please

COMMUNICATION == COMM\_PNC\_FULL\_COMMUNICATION). If the affected Com M user is mapped to multiple PNCs than the operation shall return E\_MULTIPLE\_ PNC\_ASSIGNED. If the affected ComM user is mapped to no PNC than the operation

COMMUNICATION == COMM\_PNC\_NO\_COMMUNICATIO, COMM\_FULL\_

note: the PNC mode is returned as ComM\_ModeType (COMM\_NO\_

*Type* ComM\_ModeType

*Comment* Returns the current Communication Manager Module mode for the SW-C

*Type* ComM\_ModeType

*Direction* OUT

*Comment* --

*Variation* --

*Direction* OUT

*Comment* --

*Variation* --

E\_MULTIPLE\_PNC\_ASSIGNED

E\_NO\_PNC\_ASSIGNED

*Variation* --

shall return E\_NO\_PNC\_ASSIGNED.

*Possible Errors*

*Comment*

*Mapped to* 

*Parameters*

*Possible Errors*

*Variation* --

E\_OK E\_NOT\_OK

*Operation* GetCurrentPNCComMode

*API* ComM\_GetCurrentPNCComMode

ComMode

E\_OK E\_NOT\_OK

*Operation* GetMaxComMode

*Variation* --

*Possible Errors* E\_OK

*Parameters*

*Mapped to API* ComM\_GetMaxComMode

ComMode

E\_NOT\_OK

*Operation* GetRequestedComMode

138 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

*Comment* Returns that last Communication Manager Module Mode requested by the SW-C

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

*Possible* 0 E\_OK Operation successful

E\_MODE\_LIMITATION

*Mapped to API* ComM\_RequestComMode

ComMode

E\_NOT\_OK

*API* ComM\_GetRequestedComMode

ComMode

E\_OK E\_NOT\_OK

**8.7.2.5 ComM\_PncToChannelMapping**

*Name* ComM\_PncToChannelMapping

true

**[SWS\_ComM\_91102]**⌈

*IsService* true

*Variation* --

*Possible Errors* E\_OK

*Operation* RequestComMode

*Parameters*

*Mapped to* 

*Parameters*

*Possible Errors*

⌋()

*Variation* --

139 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

*Variation* {ecuc(ComM/ComMGeneral/ComMDynamicPncToChannelMappingSupport)} ==

*Comment* Client-server interface to get, update or clear the PNC-to-channel-mapping

Operation not possible as PNC Learning Phase is

*Errors* 1 E\_NOT\_OK Operation failed

active

Pointer to two-dimensional array with the current Pnc-to-channelmapping of the PNC Gateway where the first dimension covers all

relevant channels and the second all relevant PNCs.

E\_LEARNING\_

*Comment* Returns the current PNC-to-channel-mapping **Tags:** atp.Status=draft

ACTIVE

*API* ComM\_GetPncToChannelMapping

*Type* boolean\*

*Direction* OUT

*Comment*

*Variation* --

*Type* uint8

*Direction* OUT

*Comment* --

*Variation* --

*Type* uint8

*Direction* OUT

*Comment* --

*Variation* --

E\_LEARNING\_ACTIVE

**Tags:** atp.Status=draft

*Mapped to API* ComM\_ResetPncToChannelMapping

*Operation* ResetPncToChannelMapping

E\_OK E\_NOT\_OK

PncCnt

ChannelCnt

MappingTable

5

*Mapped to* 

*Parameters*

*Possible Errors*

*Variation* --

*Operation* GetPncToChannelMapping

140 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

*Comment* Resets the current PNC-to-channel mapping to its static configured default

Pointer to two-dimensional array with the current Pnc-to-channelmapping of the PNC Gateway where the first dimension covers all

relevant channels and the second all relevant PNCs.

*Variation* --

E\_OK E\_NOT\_OK

*Operation* UpdatePncToChannelMapping

MappingTable

*Direction* IN

*Comment*

*Variation* --

*Type* uint8

*Direction* IN

*Comment* --

*Variation* --

*Type* uint8

*Direction* IN

*Comment* --

*Variation* --

E\_LEARNING\_ACTIVE

**8.7.2.6 ComM\_DynamicPncToChannelMapping**

*Name* ComM\_DynamicPncToChannelMapping

E\_OK E\_NOT\_OK

⌋(SRS\_ModeMgm\_09259)

**[SWS\_ComM\_91108]**⌈

PncCnt

channelCnt

E\_LEARNING\_ACTIVE

*Comment* Updates the current PNC-to-channel-mapping **Tags:** atp.Status=draft

*API* ComM\_UpdatePncToChannelMapping

*Type* const boolean\*

*Possible Errors*

*Mapped to* 

*Parameters*

*Possible Errors*

*Variation* --

141 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

A SW-C can use this interface in order to update during runtime the PNC membership and trigger a learning request by sending NM messages with Partial Network Learning

<sup>5</sup> E\_LEARNING\_ACTIVE Operation not possible as PNC Learning Phase is

active

E\_LEARNING\_ACTIVE

*Comment* Used by SWCs to update the PNC membership which is transmitted during PNC

*Variation* {ecuc(ComM/ComMGeneral/ComMDynamicPncToChannelMappingSupport)} == true

0 E\_OK Operation successful

E\_OK E\_NOT\_OK

1 E\_NOT\_OK Operation failed

and Repeat Message Request bits set.

*Operation* ComM\_PnLearningRequest

*Comment* Triggers a learning request

*Mapped to API* ComM\_PnLearningRequest

*Variation* --

*Operation* ComM\_UpdatePncMembership

*API* ComM\_UpdatePncMembership

*Type* boolean

*Direction* IN

*Comment* --

*Variation* --

PncMembership

*Direction* IN

*Variation* --

*Type* const uint8\*

Learning

Control

*Comment*

*Possible Errors*

*Possible Errors*

*Mapped to* 

*Parameters*

*Variation* --

*IsService* true

142 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

current PNC Membership of the node.

*Comment* Array of uint8 with <PNC Vector Length> Elements that holds the

*Possible Errors*

<span id="page-142-0"></span>⌋()

E\_OK E\_NOT\_OK

**8.7.3 Mode-Switch-Interfaces**

<span id="page-142-2"></span>**8.7.3.1 ComM\_CurrentMode**

*Name* ComM\_CurrentMode

**8.7.4 Implementation Data Types**

**[SWS\_ComM\_00669]**⌈

*Kind* Bitfield

*from* uint8

*Derived* 

*Elements*

*Description*

*Available* 

*Variation* --

*via* Rte\_ComM\_Type.h

**8.7.4.1 ComM\_InhibitionStatusType**

*Name* ComM\_InhibitionStatusType

bit WakeupInhibition

Inhibition status of ComM.

COMMUNICATION mode active

**[SWS\_ComM\_01001]**⌈

*IsService* true

*Variation* --

*Mode*

<span id="page-142-1"></span>⌋()

E\_LEARNING\_ACTIVE

143 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

bit LimitedToNoCom 0x02 Bit 1: Limit to COMM\_NO\_

e.g. status=00000011 -> Wake up inhibition and limitation to COMM\_NO\_

Active 0x01 Bit 0 (LSB): Wake Up inhibition active

COMMUNICATION mode

*Comment* A SW-C that wants to get informed about its current Communication Manager Module

Mode requires the ModeSwitchInterface ComM\_CurrentMode.

*Group* currentMode ComMMode

*Kind Name Mask Description*

Defines whether a mode inhibition is active or not.

ComM state machine is in "No Communication" mode. Configured channel shall have no transmission or reception capability.

ComM state machine is in "Silent Communication" mode. Configured channel shall have only reception

ComM state machine is in "Full Communication" mode. Configured channel shall have both transmission and reception capability.

ComM state machine is in "Full Communication" mode. Configured channel shall have both

transmission and reception towards the lower layer (e.g. Ethernet hardware compliant to OA TC10). This is only for internal use within the ComM channel

capability, no transmission capability.

⌋()

**8.7.4.2 ComM\_ModeType [SWS\_ComM\_00672]**⌈

*Name* ComM\_ModeType

COMM\_NO\_

COMM\_SILENT\_

COMM\_FULL\_

COMM\_FULL\_ COMMUNICATION\_ WITH\_WAKEUP\_ REQUEST

COMMUNICATION <sup>0</sup>

COMMUNICATION <sup>1</sup>

COMMUNICATION <sup>2</sup>

3

*Description* Current mode of the Communication Manager (main state of the state machine).

statemachine.

Handle to identify a user. For each user, a unique value must be defined at system generation time. Maximum number of users is 255. Legal user IDs are in the range 0 .. 254; user ID 255 is reserved and shall have the symbolic representation COMM\_

*Kind* Type

*from* uint8

*Derived* 

*Range*

*Variation* --

*via* Rte\_ComM\_Type.h

**[SWS\_ComM\_00670]**⌈

*Kind* Type

*from* uint8

*Derived* 

*Description*

*Available* 

*Variation* --

**8.7.4.3 ComM\_UserHandleType**

*Name* ComM\_UserHandleType

*via* Rte\_ComM\_Type.h

NOT\_USED\_USER\_ID.

*Available* 

⌋()

144 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

⌋()

<span id="page-144-0"></span>**8.7.4.4 ComM\_UserHandleArrayType**

numberOfRequesters

*Type* uint8

*Comment* --

*Comment* --

**8.7.4.5 ComM\_UserHandleSubArrayType**

*Name* ComM\_UserHandleSubArrayType\_{channel\_name}

handleArray

*via* Rte\_ComM\_Type.h

Elements

*via* Rte\_ComM\_Type.h

**[SWS\_ComM\_01005]**⌈

*Name* ComM\_UserHandleArrayType\_{channel\_name}

**[SWS\_ComM\_00906]**⌈

*Kind* Structure

*Elements*

*Description*

*Available* 

*Description*

*Available* 

⌋()

⌋()

145 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

*Type* ComM\_UserHandleSubArrayType\_{channel\_name}

*Variation* channel\_name = {ecuc(ComM/ComMConfigSet/Com MChannel.SHORT-NAME)}

LIMIT=0, UPPER-LIMIT= MAX\_CHANNEL\_REQUESTER }

*Kind* Array *Element type* ComM\_UserHandleType

*Size* COUNT{ecuc(ComM/ComMConfigSet/ComMChannel/ComMUserPerChannel)}

*Variation* channel\_name = {ecuc(ComM/ComMConfigSet/ComMChannel.SHORT-NAME)}

This element contains the user handles of the users which keep the channel requested (if any), starting in its first entries. The size of the array MAX\_CHANNEL\_ REQUESTERS is the maximum of the number of users requesting a channel.

*Variation* channel\_name = {ecuc(ComM/ComMConfigSet/ComMChannel.SHORT-NAME)}

numberOfRequesters contains the number of valid user handle entries in the "handle Array" member. If no user keeps the channel requested, this is zero {LOWER-

Port *Interface* ComM\_ChannelLimitation

*Value* {ecuc(ComM/ComMConfigSet/ComMChannel/Com

channel\_name = {ecuc(ComM/ComMConfigSet/ComMChannel)}

*Type* NetworkHandleType

*Variation* {ecuc(ComM/ComMGeneral.ComMModeLimitationEnabled)} == true

*Kind* ProvidedPort *Interface* ComM\_CurrentChannelRequest\_{channel\_name}

{ecuc(ComM/ComMConfigSet/ComMChannel/ComMFullCommRequestNotification

Port *Interface* ComM\_ChannelWakeup

*Value* {ecuc(ComM/ComMConfigSet/ComMChannel/Com

channel\_name = {ecuc(ComM/ComMConfigSet/ComMChannel)}

channel\_name = {ecuc(ComM/ComMConfigSet/ComMChannel.SHORT-NAME)}

MChannelId.value)}

<span id="page-145-0"></span>**8.7.5 Ports**

**8.7.5.1 ComM\_CL [SWS\_ComM\_01006]**⌈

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

*Name* CW\_{channel\_name}

*Kind* Provided

**8.7.5.4 ComM\_modeLimitation**

*Name* modeLimitation

*Description* --

*Port Defined Argument* 

**[SWS\_ComM\_01009]**⌈

*Value(s)*

⌋()

*Value(s)*

⌋()

146 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

*Variation* {ecuc(ComM/ComMGeneral.ComMWakeupInhibitionEnabled)} == true

*Type* NetworkHandleType

MChannelId.value)}

*Kind* ProvidedPort *Interface* ComM\_ECUModeLimitation

*Variation* {ecuc(ComM/ComMGeneral.ComMModeLimitationEnabled)} == true

*Kind* ProvidedPort *Interface* ComM\_CurrentMode

*Variation* user\_name = {ecuc(ComM/ComMConfigSet/ComMUser.SHORT-NAME)}

Port *Interface* ComM\_UserRequest

*Value* ecuc(ComM/ComMConfigSet/ComMUser/ComMUser

*Type* ComM\_UserHandleType

*Variation* user\_name = {ecuc(ComM/ComMConfigSet/ComMUser.SHORT-

*Kind* ProvidedPort *Interface* ComM\_PncToChannelMapping

NAME)}

Identifier.value)}

*Description* --

**8.7.5.5 ComM\_UM [SWS\_ComM\_01010]**⌈

*Description* --

**8.7.5.6 ComM\_UR [SWS\_ComM\_01011]**⌈

*Name* UM\_{user\_name}

*Name* UR\_{user\_name}

**8.7.5.7 ComM\_PncToChannelMapping**

**8.7.5.8 ComM\_DynamicPncToChannelMapping**

*Name* ComM\_DynamicPncToChannelMapping

*Name* PncToChannelMapping

*Kind* Provided

*Description* --

*Port Defined Argument* 

**[SWS\_ComM\_91107]**⌈

⌋(SRS\_ModeMgm\_09259)

**[SWS\_ComM\_91109]**⌈

*Description* --

*Value(s)*

⌋()

⌋()

⌋()

147 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

*Kind* ProvidedPort *Interface* ComM\_DynamicPncToChannelMapping

*Variation* {ecuc(ComM/ComMGeneral/ComMDynamicPncToChannelMappingSupport)} == true

COMM\_FULL\_COMMUNICATION --

COMM\_NO\_COMMUNICATION --

COMM\_SILENT\_COMMUNICATION --

*Variation* {ecuc(ComM/ComMGeneral/ComMDynamicPncToChannelMappingSupport)} == true

*Description* --

**8.7.6 ModeDeclarationGroups**

*On transition value* --

*Description* --

*Name* ComMMode

*Kind* ModeDeclarationGroup

*Category* ALPHABETIC\_ORDER

*Initial mode* COMM\_NO\_COMMUNICATION

**8.7.6.1 ComMMode [SWS\_ComM\_01012]**⌈

<span id="page-147-0"></span>⌋()

*Modes*

⌋()

148 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

«module» Nm

<span id="page-148-0"></span>**9 Sequence diagrams**

names.

Status: Proposed Description: Successful COMM\_FULL\_COMMUNICATION request to bus state manager and

alt NM variant [Active startup]

[Passive startup]

<span id="page-148-2"></span>request to NM. Comment: - none - «module» ComM

<span id="page-148-1"></span>**9.1 Transmission and Reception start (CAN)**

=COMM\_FULL\_COMMUNICATION)

[Figure 13](#page-148-2) shows the sequence for starting transmission and reception on CAN. The

COMM\_FULL\_COMMUNICATION

COMM\_FULL\_COMMUNICATION

CanSM\_RequestComMode(...)=E\_OK

Request

Std\_ReturnType:=CanSM\_RequestComMode(NetworkHandle,ComM\_Mode:

indication

ComM\_BusSM\_ModeIndication(Channel,ComMode:

=COMM\_FULL\_COMMUNICATION)

Std\_ReturnType:=Nm\_NetworkRequest(NetworkHandle)

Nm\_NetworkRequest(...)=E\_OK

Nm\_PassiveStartUp(...)=E\_OK

Std\_ReturnType:=Nm\_PassiveStartUp(NetworkHandle)

ComM\_Nm\_NetworkMode(...)

ComM\_Nm\_NetworkMode(Channel)

behaviour is equal for LIN, FlexRay and Ethernet just with different API

149 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

**Figure 13: Starting transmission and reception on CAN**

AUTOSAR CP R22-11

«module» CanSM

«module» Nm

CanSM\_RequestComMode(...)=E\_OK

CanSM\_RequestComMode(NetworkHandle, ComM\_Mode:=COMM\_FULL\_COMMUNICATION)

ComM\_BusSM\_ModeIndication(Channel, ComMode:=COMM\_FULL\_COMMUNICATION)

ComMTMinFullComModeDuration

ComM\_Nm\_NetworkMode(Channel)

ComM\_Nm\_NetworkMode(...)

Start timer

Nm\_PassiveStartUp(...)=E\_OK Nm\_PassiveStartUp(Std\_ReturnType, NetworkHandleType)

Wait for CommunicationAllowed =

ComM\_Nm\_NetworkStartIndication(NetworkHandleType)

ComM\_Nm\_RestartIndication(NetworkHandleType)

True

<span id="page-149-0"></span>**9.2 Passive Wake-up (CAN)**

«module» Dcm

«module» EcuM

alt Passive start up [ECUM Wake up indication]

[EcuM PNC Wakeup indication]

[NM restart indication]

[NM Network Start Indication]

150 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

<span id="page-149-1"></span>**Figure 14: Reaction on a wake-up indicated by the ECU State Manager module**

[Figure 14](#page-149-1) shows the behaviour after a wake-up indicated by the ECU State Manager

LIN, FlexRay and Ethernet just with different API names.

«module» Rte

ComM\_EcuM\_WakeUpIndication(NetworkHandleType)

ComM\_EcuM\_PNCWakeUpIndication(PNCHandleType)

Request

COMM\_FULL\_COMMUNICATION

alt NM Variant [Full/Passive]

[None/Light]

module, or the Nm module for a CAN channel. The behaviour is equal for

«module» ComM

COMM\_NO\_COM\_NO\_PENDING\_REQUEST

COMM\_NO\_COM\_REQUEST\_PENDING

COMM\_FULL\_COM\_NETWORK\_REQUESTED

AUTOSAR CP R22-11

«module» CanSM

<span id="page-150-0"></span>**9.3 Network shutdown (CAN)**

151 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

[Figure 15](#page-151-0) shows the possibilities to shutdown the CAN network. It can be either initiated if the last user releases his COMM\_FULL\_COMMUNICATION request or ComM\_LimitChannelToNoComMode(…) (see [SWS\\_ComM\\_00163\)](#page-111-1) is called. The

behaviour is equal for LIN, FlexRay and Ethernet just with different API names.

«module» Rte

Release last COMM\_FULL\_COMMUNICATION request

«module» VehicleModeManager

«module» BswM

COMM\_SILENT\_COMMUNICATION

CanSM\_RequestComMode(...)=E\_OK

Rte\_Ports\_UserMode\_P()[n].Switch\_currentMode(RTE\_MODE\_ComModes\_SILENT\_COMMUNICATION)

Std\_ReturnType:=CanSM\_RequestComMode(NetworkHandle, ComM\_Mode:

=COMM\_SILENT\_COMMUNICATION)

Rte\_Ports\_UserMode\_P()[n].Switch\_currentMode

BswM\_ComM\_CurrentMode() BswM\_ComM\_CurrentMode(Network, COMM\_SILENT\_COMMUNICATION)

CanSM\_RequestComMode(...)=E\_OK

Rte\_Ports\_UserMode\_P()[n].Switch\_currentMode(RTE\_MODE\_ComModes\_NO\_COMMUNICATION)

ComM\_BusSM\_ModeIndication(NetworkHandle, ComM\_Mode:

Std\_ReturnType:=CanSM\_RequestComMode(NetworkHandle, ComM\_Mode:

BswM\_ComM\_CurrentMode(Network, COMM\_NO\_COMMUNICATION)

Rte\_Ports\_UserMode\_P()[n].Switch\_currentMode

=COMM\_NO\_COMMUNICATION)

BswM\_ComM\_CurrentMode()

=COMM\_NO\_COMMUNICATION)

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

ComM\_Nm\_PrepareBusSleepMode(Channel)

Nm\_NetworkRelease(...)=E\_OK

Switch to

state()

Std\_ReturnType:=Nm\_NetworkRelease

(NetworkHandle)

ComM\_Nm\_PrepareBusSleepMode(...)

Switch to

ComM\_Nm\_BusSleepMode(Channel)

Dcm\_ComM\_SilentComModeEntered(uint8)

Dcm\_ComM\_SilentComModeEntered()

COMM\_NO\_COMMUNICATION()

COMM\_SILENT\_COMMUNICATION()

ComM\_Nm\_BusSleepMode()

Switch to

«module» EcuM

«module» ComM

[Forcing to COMM\_NO\_COMMUNICATION state]

alt Shutdown initiation

If EcuM - Flex is used:

<span id="page-151-0"></span>BswM should use BswM\_ComM\_RequestMode() indications to know when ECU can be shutdown

Dcm\_ComM\_NoComModeEntered()

Dcm\_ComM\_NoComModeEntered(uint8)

152 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

**Figure 15: Network shutdown (CAN)**

Status: Proposed. Description: Release of network for CAN. Similar sequence for LIN, FlexRay and Ethernet Comments: - none -

AUTOSAR CP R22-11

«module» CanSM

«module» Nm

<span id="page-152-0"></span>**9.4 Communication request**

«module» Dcm

alt Active start up [User request]

[Active diagnostic]

ComM\_ModeType)

ComM\_DCM\_ActiveDiagnostic (NetworkHandleType)

«module» EcuM

Ethernet just with different API names.

«module» Rte

ComM\_RequestComMode(Std\_ReturnType, ComM\_UserHandleType,

<span id="page-152-1"></span>153 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

[Figure 16](#page-152-1) shows the possibilities to start COMM\_FULL\_COMMUNICATION on CAN. It

«module» ComM

COMM\_NO\_COM\_NO\_PENDING\_REQUEST

COMM\_NO\_COM\_REQUEST\_PENDING

COMM\_FULL\_COM\_NETWORK\_REQUESTED

Request

true

alt NM Variant [Full]

[Passive]

[None/Light]

COMM\_FULL\_COMMUNICATION

ComM\_BusSM\_ModeIndication(Channel, ComMode:

Start timer

ComM\_Nm\_NetworkMode(Channel)

NM\_NetworkRequest(...)=E\_OK

ComM\_Nm\_NetworkMode(...)

ComM\_Nm\_NetworkMode(Channel)

ComMTMinFullComModeDuration

=COMM\_FULL\_COMMUNICATION)

**Figure 16: Request Communication**

CanSM\_RequestComMode(...)=E\_OK

=COMM\_FULL\_COMMUNICATION)

Nm\_NetworkRequest(NetworkHandle)

Wait for Communication Allowed =

CanSM\_RequestComMode(NetworkHandle, ComM\_Mode:

can be either initiated if a user requests COMM\_FULL\_COMMUNICATION request or DCM indicates *ComM\_DCM\_ActiveDiagnostic* (see [SWS\\_ComM\\_00873](#page-122-1) ). The behaviour is equal for LIN, FlexRay and

AUTOSAR CP R22-11

«module» CanSM

<span id="page-153-0"></span>**9.5 Synchronized PNC shutdown**

of a top-level PNC coordinator detects a release of a PNC.

implementation

*Note:* The sequence diagrams shows the expected behaviour, but not the

[Figure 17](#page-155-0) shows the request for a synchronized PNC shutdown if an ECU in the role

154 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

<Bus>If

«module» <Bus>Nm

Network Mode Normal Operation

«module» ComM

COMM\_PNC\_REQUESTED

PNC statemachine()

Detect PNC release()

ComM\_MainFunction<Channel>()

Nm\_RequestSynchronizedPncShutdown (NetworkHandleType, PNCHandleType)

COMM\_PNC\_READY\_SLEEP

«module» Nm

Store the request for synchronized PNC shutdown per given channel

155 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

pending PNC shutdown request ...)

Nm\_PncBitVectorTxConfirmation(NetworkHandleType, const uint8\*, Std\_ReturnType)

> Provide the result of the tx confirmation and the affected PNC bit vector to Nm, to enable Nm for further actions (e.g. remove

opt Create a NM-PDU

- store the fetched PNC bit vector

- store the fetched PNC bit vector

- set the PNSR bit and PNI bit to 1

- set the PNSR bit to 0 and PNI bit to 1

alt Requests for synchronized PNC shutdown pending

Nm\_Mainfunction()

given channel

<Bus>Nm\_ActivateTxPnShutdownMsg(NetworkHandleType)

[Transmission of PN shutdown message has been activated]

- set the PNSR bit to '1' within the CBV

[Transmission of PN shutdown message has been de-activated and request to transmit a cycle NM-PDU is available]

- transfer the PNC bit vector to the NM-PDU with respect to NmPncBitVectorOffset and NmPncBitVectorLength

<Bus>Nm\_Mainfuntion()

- transfer the PNC bit vector to the NM-PDU with respect to NmPncBitVectorOffset and NmPncBitVectorLength

opt NM-PDU is configured for immediate transmission

Provide the NM-PDU to be transmitted

<Bus>If\_Transmit(PduIdType, const PduInfoType\*)

<Bus>\_TxConfirmation(PduIdType, Std\_ReturnType)

alt Transmit NM-PDU either as PN shutdown message or as typical cyclic NM message

- fetch the unfiltered PNC bit vector from Nm by calling Nm\_PncBitVectorTxIndication

- fetch the unfiltered PNC bit vector from Nm by calling Nm\_PncBitVectorTxIndication

- activate the transmission of PN shutdown message on the

<span id="page-155-0"></span>**Figure 17: Request for a synchronized PNC shutdown in the role of a top-level PNC coordinator (TLPC)** [Figure 18](#page-157-0) shows the request to forward a received synchronized PNC shutdown if an ECU in role of an intermediate PNC coordinator receives a PN shutdown message.

156 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

«module» ComM

COMM\_PNC\_REQUESTED

Store the request to forward a synchronized PNC shutdown per channel

assert Pending requests for synchronized PNC shutdown available consider Check if synchronized PNC shutdown could be performed

PNC statemachine()

ComM\_Mainfunction<channel>()

Nm\_RequestSynchronizedPncShutdown (NetworkHandleType, PNCHandleType)

ComM\_Nm\_ForwardSynchronizedPncShutdown(NetworkHandleType)

COMM\_PNC\_READY\_SLEEP

«module» Nm

[Alll ComM user assigned to this PNC request No Com and ERAn of all active coordinated channel this PNC is assigned are set to 0]

Store the request for synchronized PNC shutdown per given channel

It seems a PNC request is pending, while a synchronized PNC shutdown was requested by the top-level PNC coordinator. Therefore reject the request for synchronized PNC shutdown for this PNC.

opt Create an NM-PDU

[Transmission of PN shutdown message has been activated]

- store the fetched PNC bit vector

- set the PNSR bit and PNI bit to 1

- store the fetched PNC bit vector

- set the PNSR bit to 0 and PNI bit to 1

alt Requests for synchronized PNC shutdown pending

Nm\_Mainfunction()

<Bus>Nm\_ActivateTxPnShutdownMsg (NetworkHandleType)

«module» <Bus>Nm Network Mode Normal Operation

opt Qualify NM message

Nm\_ForwardSynchronizedPncShutdown(NetworkHandleType)

[NM message qualified as "PN shutdown message"]

Set the PN bits in the ERA PDU to 0 which where received in the NM message as PN bits set to 1.

<Bus>\_RxIndication()

<Bus>If

157 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

Provide the NM-PDU to be transmitted

<Bus>\_TxConfirmation(PduIdType, StdReturnType)

<Bus>If\_Transmit(PduIdType, const PduInfoType\*)

<Bus>Nm\_Mainfuntion()

opt NM-PDU is configured for immediate transmission

[Transmission of PN shutdown message has been de-activated and request to transmit a cycle NM-PDU is available]

- transfer the PNC bit vector to the NM-PDU with respect to NmPncBitVectorOffset and NmPncBitVectorLength

- transfer the PNC bit vector to the NM-PDU with respect to NmPncBitVectorOffset and NmPncBitVectorLength

- activate the transmission of PN shutdown message

on the given channel - set the PNSR bit to '1' within the CBV

opt Transmit NM-PDU either as PN shutdown message or as typical cyclic NM message

Provide the result of the tx confirmation and the affected PNC bit vector to Nm, to enable Nm for further actions (e.g. remove pending

PNC shutdown request ...)

Nm\_PncBitVectorTxConfirmation(NetworkHandleType, const uint8\*, Std\_ReturnType)

- fetch the unfiltered PNC bit vector from Nm by calling Nm\_PncBitVectorTxIndication

- fetch the unfiltered PNC bit vector from Nm by calling Nm\_PncBitVectorTxIndication

<span id="page-157-0"></span>**Figure 18: Request to forward a synchronized PNC shutdown in the role of an intermediate PNC coordinator**

158 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

<span id="page-158-0"></span>**10 Configuration specification**

Communication Manager Module.

fundamentals.

Module.

*SWS\_BSWGeneral.*

**10.1How to read this chapter**

In general, this chapter defines configuration parameters and their clustering into

Chapter [10.2](#page-159-0) specifies the structure (containers) and the parameters of the module

<span id="page-158-1"></span>Chapter [10.3](#page-191-0) specifies published information of the Communication Manager

For details refer to the chapter 10.1 "Introduction to configuration specification" in

containers. In order to support the specification Chapter [10.1](#page-158-1) describes

159 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

<span id="page-159-0"></span>**10.2Containers and configuration parameters**

of bus type for each channel.⌋()

depends on the bus type.

implementation.⌋()

time) for correctness.⌋(SRS\_BSW\_00167)

Rationale for *[SWS\\_ComM\\_00464](#page-159-2)*: Easy and clear configuration.

**[SWS\_ComM\_00419]** ⌈The ComM module pre-compile time and link time

<span id="page-159-1"></span>**[SWS\_ComM\_00322]** ⌈The ComM module configuration shall support configuration

*Rationale for [SWS\\_ComM\\_00322:](#page-159-1)* Interfaces for controlling the communication stack

<span id="page-159-2"></span>**[SWS\_ComM\_00464]** ⌈The ComM module shall strictly separate configuration from

configuration parameters shall be checked statically (at the latest during link

160 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

<span id="page-160-1"></span>161 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

**Figure 19: Configuration ComM**

+subContainer

+parameter

<span id="page-160-0"></span>**10.2.1 ComM**

**Included Containers**

**Container** 

ComMConfig-Set <sup>1</sup>

> ComM: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

+container

+container

+module

AUTOSARParameterDefinition: EcucDefinitionCollection

ComM-

**SWS Item** [ECUC\_ComM\_00890]

**Name Multiplicity Scope / Dependency**

ComMGeneral: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

ComMConfigSet: EcucParamConfContainerDef

**Description** Configuration of the ComM (Communications Manager) module.

This container contains the configuration parameters and sub

ComMChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 256

ComMPncEnabled: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

ComMPnc: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 504

ComMUser: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 65635

containers of the AUTOSAR ComM module.

+subContainer

+subContainer

General <sup>1</sup> General configuration parameters of the Communication Manager.

**Supported Config Variants** VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

**Module Name** ComM

**Post-Build Variant Support** true

AUTOSAR CP R22-11

ComMNetworkManagement: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

ComMManageReference: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

+parameter

+reference

+subContainer

+destination

ComMUserPerChannel: EcucParamConfContainerDef upperMultiplicity = 255 lowerMultiplicity = 0

ComMWakeupSleepRequestEnabled: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

162 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

<span id="page-161-0"></span>**10.2.2 ComMGeneral**

**Parent Container** ComM

**Configuration Parameters**

**Multiplicity** 0..1

**Default value** false

**Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_ComM\_00555]

**Parameter Name** ComMDevErrorDetect

**Type** EcucBooleanParamDef

**Parent Container** ComMGeneral

**Multiplicity** 1

**Post-Build Variant** 

**Value Configuration** 

**Class**

**Description**

**SWS Item** [ECUC\_ComM\_00554]

**SWS Item** [ECUC\_ComM\_00892]

**Type** EcucBooleanParamDef

**Parent Container** ComMGeneral

**Parameter Name** ComM0PncVectorAvoidance

**Description** General configuration parameters of the Communication Manager.

**Description** This parameter avoids sending of 0-PNC-Vectors in case ComMPnc

**Link time** --

**Post-build time** --

<span id="page-161-1"></span>dependency: ComMPncGatewayEnabled is enabled

**Pre-compile time** X All Variants

Switches the development error detection and notification on or off.

 true: detection and notification is enabled. false: detection and notification is disabled.

GatewayEnabled is enabled.

**Container Name** ComMGeneral

**Pre-compile time** X All Variants

<span id="page-162-0"></span>If this parameter is set to true the configuration tool shall automatically create

a ComMUser per ComMPnc and a ComMUser per ComMChannel. The shortName of the generated ComMUsers shall follow the following naming convention: PNCUser\_ComMPncId, e.g. PNCUser\_13 ChannelUser\_

Restriction: ComMUser, which are created due to this configuration parameter, shall not be used by SWCs (only available for BswM).

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Parameter Name** ComMDynamicPncToChannelMappingSupport

ComMChannelId, e.g. ChannelUser\_25

**Link time** --

**Post-build time** --

**Default value** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_ComM\_00840]

**Type** EcucBooleanParamDef

**Parent Container** ComMGeneral

**Description**

**Multiplicity** 0..1

**Default value** false

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Multiplicity Configuration** 

**Class**

**Value** 

**Class**

**Scope /** 

**Configuration** 

**Dependency** scope: local

**SWS Item** [ECUC\_ComM\_00895]

**Parent Container** ComMGeneral

**Parameter Name** ComMDirectUserMapping

**Value Configuration Class**

163 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

Precompile time switch to enable the dynamic PNC-to-channel-mapping

False: Dynamic PNC-to-channel-mapping is disabled True: Dynamic PNC-

**Pre-compile time** X All Variants

<span id="page-163-0"></span>dependency: shall only be TRUE if ComMPncSupport = TRUE

**Link time** --

**Post-build time** --

Defines whether a mode inhibition affects the ECU or not.

000: No mode inhibition can be activated 001: Wake up inhibition can be enabled

**Link time** --

**Post-build time** --

only once (first ECU initialization).

**Description**

**Multiplicity** 1

**Default value** false

**Value** false

**Scope / Dependency** scope: ECU

**Container** ComMGeneral

**SWS Item** [ECUC\_ComM\_00563]

**Parameter Name** ComMEcuGroupClassification

Examples:

scope: local

**Type** EcucIntegerParamDef

**Post-Build Variant** 

**Value Configuration** 

**Class**

**Parent** 

**Description**

**Multiplicity** 1

**Default value** 3

**Variant Value** false

**Post-Build** 

**Configuration** 

**Value** 

**Class**

**Scope / Dependency**

**Range** 0 .. 255

handling.

**Type** EcucBooleanParamDef

to-channel-mapping is enabled

164 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

**Pre-compile time** X All Variants

dependency: Shall be stored non volatile (value must be kept during a reset) at least if Wake up inhibition is enabled/allowed. Can be changed during runtime with ComM\_SetECUGroupClassification() thus the default values shall be set

**SWS Item** [ECUC\_ComM\_00560]

**Type** EcucBooleanParamDef

**Parent Container** ComMGeneral

**Multiplicity** 1

**Default value** false

**Value** false

**Scope / Dependency** scope: local

**Parent Container** ComMGeneral

**Multiplicity** 0..1

**Default value** false

**Multiplicity** false

**Post-Build Variant Value** false

**Multiplicity Configuration** 

**Value Configuration Class**

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_ComM\_00887]

**Type** EcucBooleanParamDef

**Parameter Name** ComMPncGatewayEnabled

Gateway is enabled

**Post-Build Variant** 

**Value Configuration** 

**Class**

**Description**

**Post-Build Variant** 

**Class**

**Parameter Name** ComMModeLimitationEnabled

<span id="page-164-1"></span>Disabled

**Description** true if mode limitation functionality shall be enabled. true: Enabled false:

**Link time** --

<span id="page-164-0"></span>**Post-build time** --

**Pre-compile time** X All Variants

Enables or disables support of Partial Network Gateway.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

False: Partial Networking Gateway is disabled True: Partial Networking

165 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**SWS Item** [ECUC\_ComM\_00841]

**Parent Container** ComMGeneral

**Multiplicity** 0..1

**Range** [0 .. 63]

**Default value** --

**Variant Value** false

**Post-Build Variant Multiplicity**

**Post-Build** 

**Multiplicity Configuration** 

**Class**

**Value** 

**Class**

**Scope / Dependency**

**Description**

**Configuration** 

**Parameter Name** ComMPncPrepareSleepTimer

<span id="page-165-1"></span>SLEEP.

**Type** EcucFloatParamDef

false

scope: local

**SWS Item** [ECUC\_ComM\_00839]

**Type** EcucBooleanParamDef

**Parameter Name** ComMPncSupport

**Parent Container** ComMGeneral

**Multiplicity** 1

**Default value** false

<span id="page-165-0"></span>< UdpNmTimeoutTime

enabled

**Description** Time in seconds the PNC state machine shall wait in COMM\_PNC\_PREPARE\_

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: #CanNm: (NmPnResetTime + ComMPncPrepareSleepTimer) < CanNmTimeoutTime # FrNm: (NmPnResetTime + ComMPncPrepareSleep Timer) < ( (FrNmReadySleepCnt +1) \* FrNmRepetitionCycle \* "Duration of one FlexRay Cycle" ) # UdpNm: (NmPnResetTime + ComMPncPrepareSleepTimer)

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

166 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

Enables or disables support of partial networking.

False: Partial Networking is disabled True: Partial Networking is

**Pre-compile time** X All Variants

ComM shall perform a reset after entering "No Communication" mode because of an active mode limitation to "No Communication" mode.

**Pre-compile time** X All Variants

Enables or disables support of synchronized PNC shutdown.

coordinator or intermediate PNC within the PNC network

NOTE: This is only possible for ECU that has the role of an top-level PNC

FALSE: synchronized PNC shutdown is disabled TRUE: synchronized PNC shutdown is enabled

**Link time** --

**Post-build time** --

**Link time** --

<span id="page-166-0"></span>**Post-build time** --

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** ComMGeneral

**SWS Item** [ECUC\_ComM\_00558]

**Type** EcucBooleanParamDef

**Parameter Name** ComMResetAfterForcingNoComm

true: Enabled false: Disabled

**Value Configuration** 

**Class**

**Description**

**Multiplicity** 1

**Default value** false

**Dependency** scope: local

**SWS Item** [ECUC\_ComM\_00897]

**Type** EcucBooleanParamDef

**Parent Container** ComMGeneral

**Multiplicity** 0..1

**Default value** false

**Multiplicity** false

**Post-Build Variant** 

**Parameter Name** ComMSynchronizedPncShutdownEnabled

**Post-Build Variant Value** false

**Value** 

**Class**

**Scope /** 

**Description**

**Configuration** 

167 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: Parameter can only be set to TRUE if ComMPncGateway

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Description** Wake up of one channel shall lead to a wake up of all channels if true.

**Link time** --

<span id="page-167-1"></span>**Post-build time** --

true: Enabled false: Disabled

scope: local

**SWS Item** [ECUC\_ComM\_00695]

**Type** EcucBooleanParamDef

**Parent Container** ComMGeneral

**Multiplicity** 1

**Default value** true

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** ComMGeneral

**Type** EcucFloatParamDef

**Range** [0.001 .. 65]

**Description**

**Multiplicity** 1

**SWS Item** [ECUC\_ComM\_00557]

**Parameter Name** ComMTMinFullComModeDuration

REQUESTED.

**Value Configuration Class**

**Parameter Name** ComMSynchronousWakeUp

<span id="page-167-0"></span>Enabled is set to TRUE.

**Post-Build Variant** 

**Configuration Class**

**Value Configuration** 

**Scope / Dependency**

**Multiplicity** 

**Class**

**Value** false

168 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

Minimum time duration in seconds, spent in the COMM\_FULL\_ COMMUNICATION sub-state COMM\_FULL\_COM\_NETWORK\_

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Description** Switches the possibility to read the version information with the service Com M\_GetVersionInfo(). true: Enabled false: Disabled

**Pre-compile time** X All Variants

<span id="page-168-0"></span>true: Enabled false: Disabled

**Link time** --

**Post-build time** --

**Description** true if wake up inhibition functionality enabled.

**Default value** 5

**Dependency** scope: local

**SWS Item** [ECUC\_ComM\_00622]

**Parameter Name** ComMVersionInfoApi

**Type** EcucBooleanParamDef

**Parent Container** ComMGeneral

**Multiplicity** 1

**Default value** false

**Value** false

**Dependency** scope: local

**Multiplicity** 1

**Default value** false

**Post-Build Variant Value** false

**SWS Item** [ECUC\_ComM\_00559]

**Type** EcucBooleanParamDef

**Parent Container** ComMGeneral

**Parameter Name** ComMWakeupInhibitionEnabled

**Post-Build Variant** 

**Value Configuration** 

**Class**

**Scope /** 

**Post-Build Variant Value** false

**Value** 

**Class**

**Scope /** 

**Configuration** 

169 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

**Value Configuration Class Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

parameter is not configured it means that no NVRam is used at all.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Description** Reference to NVRAM block containing the none volatile data. If this

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

dependency: Derived from NvM configuration

**Type** Symbolic name reference to NvMBlockDescriptor

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_ComM\_00783]

**Parent Container** ComMGeneral

**Multiplicity** 0..1

**Multiplicity** false

**Value** false

**Post-Build Variant** 

**Post-Build Variant** 

**Configuration Class**

**Value Configuration** 

**No Included Containers**

**Scope / Dependency** scope: ECU

**Multiplicity** 

**Class**

**Parameter Name** ComMGlobalNvMBlockDescriptor

170 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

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

ComMDynamicPncToChannelMappingSupport: EcucBooleanParamDef

**Figure 20: Configuration ComMGeneral**

defaultValue = false

defaultValue = false

+parameter

+reference

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

<span id="page-170-1"></span><span id="page-170-0"></span>**10.2.3 ComMConfigSet**

**Name** ComMConfigSet

**Container** 

**SWS Item** [ECUC\_ComM\_00879]

lowerMultiplicity = 0 upperMultiplicity = 1

defaultValue = false

defaultValue = false lowerMultiplicity = 0

defaultValue = false lowerMultiplicity = 1

defaultValue = true

defaultValue = false

ComMGeneral: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

171 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

AUTOSAR CP R22-11

EcucFloatParamDef

ComMEcuGroupClassification: EcucIntegerParamDef

ComMResetAfterForcingNoComm: EcucBooleanParamDef

NvMBlockDescriptor: EcucParamConfContainerDef upperMultiplicity = 65536 lowerMultiplicity = 1

min = 0 max = 63 lowerMultiplicity = 0 upperMultiplicity = 1

upperMultiplicity = 1 ComMDirectUserMapping:

+parameter

upperMultiplicity = 1 ComMSynchronizedPncShutdownEnabled:

+parameter

+parameter

+parameter

+destination

ComMPncPrepareSleepTimer: EcucFloatParamDef

EcucBooleanParamDef

EcucBooleanParamDef

defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-171-0"></span>Defines whether in this configuration set the partial networking is

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Post-build time** X VARIANT-POST-BUILD

This container contains the configuration (parameters) of the bus channel(s). The channel parameters shall be harmonized within the

user in the system which is designated to request Communication

**Pre-compile time** X VARIANT-PRE-COMPILE

**Parent** 

**Description**

**Post-Build Variant** 

**Class**

**Container** ComM

**Configuration Parameters**

172 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

ComMPnc 0..504 This container contains the configuration of the partial network cluster

ComMUser 0..65635 This container contains a list of identifiers that are needed to refer to a

whole communication stack.

**Description** This container contains the configuration parameters and sub containers of the

true: Enabled false: Disabled

**Link time** --

**Link time** --

dependency: ComMPncSupport

AUTOSAR ComM module.

enabled.

**SWS Item** [ECUC\_ComM\_00878]

**Type** EcucBooleanParamDef

**Parameter Name** ComMPncEnabled

**Parent Container** ComMConfigSet

**Multiplicity** 0..1

**Default value** false

**Multiplicity** true

**Post-Build Variant Value** true

**Multiplicity Configuration** 

**Value Configuration Class**

**Included Containers**

Channel 1..256

**Container** 

ComM-

**Scope / Dependency** scope: ECU

**Name Multiplicity Scope / Dependency**

(PNC).

modes.

<span id="page-172-0"></span>**10.2.4 ComMUser**

**Name** ComMUser

**Configuration Parameters**

**Container** ComMConfigSet

**Container** 

**Description**

**Post-Build** 

**Configuration** 

**Value** 

**Class**

**Scope / Dependency**

**Multiplicity** 1

**Default value** --

**Variant Value** false

**Range** 0 .. 254

**Parent** 

**SWS Item** [ECUC\_ComM\_00653]

**SWS Item** [ECUC\_ComM\_00654]

**Parameter Name** ComMUserIdentifier

**Parent Container** ComMUser

173 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

**Pre-compile time** X All Variants

**Description** This container contains a list of identifiers that are needed to refer to a user in the system which is designated to request Communication modes.

to request Communication Modes.

ImplementationType: ComM\_UserHandleType

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** --

**Post-build time** --

be harmonized during the configuration process.

scope: local

**SWS Item** [ECUC\_ComM\_00786]

**Parent Container** ComMUser

**Parameter Name** ComMUserEcucPartitionRef

An identifier that is needed to refer to a user in the system which is designated

dependency: EcuMUser: The concept of users is very similar to the concept of requestors in the ECU State Manager specification. These two parameters shall

Denotes in which "EcucPartition" the requester is executed. When the partition is stopped, the communication request shall be cancelled in the ComM to

avoid a stay-awake situation of the bus due to a stopped partition.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

ComMUserIdentifier: EcucIntegerParamDef

symbolicNameValue = true

ComMUserEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

min = 0

+reference

+parameter

+reference

+destination

max = 254

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Description**

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Multiplicity Configuration** 

**Class**

**Value** 

**Class**

**Scope /** 

**Configuration** 

**Dependency** scope: ECU

**No Included Containers**

ComMUser: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 65635

> ComMUserPerChannel: EcucParamConfContainerDef upperMultiplicity = 255 lowerMultiplicity = 0

**Type** Reference to EcucPartition

<span id="page-173-0"></span>174 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

**Figure 21: Configuration ComMUser**

ComMUserChannel: EcucReferenceDef

AUTOSAR CP R22-11

EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

175 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

**Description** This container contains the configuration (parameters) of the bus channel(s). The

<span id="page-174-1"></span>channel parameters shall be harmonized within the whole communication stack.

COMM\_BUS\_TYPE\_CAN --

COMM\_BUS\_TYPE\_CDD --

COMM\_BUS\_TYPE\_ETH --

COMM\_BUS\_TYPE\_FR --

COMM\_BUS\_TYPE\_INTERNAL --

COMM\_BUS\_TYPE\_LIN --

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

<span id="page-174-0"></span>**10.2.5 ComMChannel**

**Name** ComMChannel

**Container** ComMConfigSet

**Configuration Parameters**

**Container** 

**Parent** 

**Range**

**SWS Item** [ECUC\_ComM\_00565]

**SWS Item** [ECUC\_ComM\_00567]

**Description** Identifies the bus type of the channel.

**Type** EcucEnumerationParamDef

**Parameter Name** ComMBusType

**Parent Container** ComMChannel

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**SWS Item** [ECUC\_ComM\_00888]

**Parameter Name** ComMCDDBusPrefix

**Parent Container** ComMChannel

**Value Configuration Class**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: Only applicable if ComMBusType equals COMM\_BUS\_

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

scope: local

TYPE\_CDD.

**Description** Channel identification number of the corresponding channel.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** --

**Post-build time** --

networkmanagement and the bus interfaces.

scope: ECU

**Description** Prefix to be used for API calls to CDD.

**Multiplicity** 0..1

**Default value** --

**Regular Expression** --

**Multiplicity** false

**Post-Build Variant Value** false

**Multiplicity Configuration** 

**Value Configuration Class**

**SWS Item** [ECUC\_ComM\_00635]

**Parameter Name** ComMChannelId

**Parent Container** ComMChannel

**Scope / Dependency**

**Multiplicity** 1

**Default value** --

**Value** false

**Post-Build Variant** 

**Value Configuration** 

**Scope / Dependency**

**Class**

**Range** 0 .. 255

**Post-Build Variant** 

**Class**

**Type** EcucStringParamDef

176 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

dependency: Shall be harmonized with channel IDs of

**Pre-compile time** X All Variants

Channel-specific parameter to enable the dynamic PNC-to-channel-mapping

False: Dynamic PNC-to-channel-mapping is disabled True: Dynamic PNC-

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

dependency: Shall only be TRUE if ComMDynamicPncToChannelMapping

Support is TRUE and ComMNmVariant is set to FULL for this Com

Defines if the optional SenderReceiver Port of Interface ComM\_Current ChannelRequest will be provided for this channel. True means enabled. False

**Link time** X VARIANT-POST-BUILD

**Link time** X VARIANT-POST-BUILD

**SWS Item** [ECUC\_ComM\_00896]

**Type** EcucBooleanParamDef

feature.

**Parent Container** ComMChannel

**Multiplicity** 0..1

**Default value** false

**Multiplicity** false

**Value** false

**Post-Build Variant** 

**Post-Build Variant** 

**Configuration Class**

**Value Configuration** 

**Scope / Dependency**

**Description**

**Multiplicity** 1

**Default value** false

**Post-Build Variant Value** false

**Multiplicity** 

**Class**

**Description**

**Parameter Name** ComMDynamicPncToChannelMappingEnabled

to-channel-mapping is enabled

**Post-build time** --

**Post-build time** --

scope: local

<span id="page-176-0"></span>MChannel.

means disabled

**Parameter Name** ComMFullCommRequestNotificationEnabled

**SWS Item** [ECUC\_ComM\_00787]

**Type** EcucBooleanParamDef

**Parent Container** ComMChannel

177 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

**Value Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

dependency: Shall be stored none volatile (value must be kept during a reset).

Specifies the period in seconds that the MainFunction has to be triggered with. Comment: ComM scheduling shall be at least as fast as the communication stack and a schedule longer than 100ms makes no sense for communication.

**Pre-compile time** X All Variants

<span id="page-177-0"></span>Not allowed to change state of ComM channel to COMM\_SILENT\_

true: Enabled - Not allowed to switch to Communication Modes above. false:

Shall be possible to change parameter during runtime with ComM API's. ECU/ All channels: ComM\_LimitECUToNoComMode(). Separate channels: ComM\_

COMMUNICATION or COMM\_FULL\_COMMUNICATION.

Disabled - Allowed to switch Communication Modes above.

LimitChannelToNoComMode().

**Link time** --

**Post-build time** --

scope: local

**SWS Item** [ECUC\_ComM\_00556]

**Parent Container** ComMChannel

**Type** EcucFloatParamDef

**Parameter Name** ComMMainFunctionPeriod

**Configuration** 

**Class**

**Scope / Dependency**

**Description**

**Multiplicity** 1

**Range** ]0 .. INF[

**Dependency** scope: ECU

**Parameter Name** ComMNoCom

**Parent Container** ComMChannel

**SWS Item** [ECUC\_ComM\_00571]

**Type** EcucBooleanParamDef

**Default value** 0.02

**Post-Build Variant Value** false

**Value** 

**Class**

**Scope /** 

**Description**

**Multiplicity** 1

**Default value** false

**Post-Build** false

**Configuration** 

178 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

**Pre-compile time** X All Variants

Defines if an ECU is not allowed to wake-up the channel. true: Enabled (not

This is the default/init value of a runtime variable that can be changed during

**Pre-compile time** X All Variants

dependency: Shall be stored none volatile (value must be kept during a

If this parameter is set to "true", the NoWakeUp inhibition state of the channel shall be stored (in some implementation specific way) in the block pointed to by

**Link time** --

**Post-build time** --

<span id="page-178-0"></span>dependency: ComMModeLimitationEnabled

allowed to wake-up)) false: Disabled

runtime using ComM\_PreventWakeUp().

**Link time** --

**Post-build time** --

scope: local

**SWS Item** [ECUC\_ComM\_00569]

**Type** EcucBooleanParamDef

scope: local

**Parameter Name** ComMNoWakeUpInhibitionNvmStorage

ComMGlobalNvmBlockDescriptor.

reset).

**SWS Item** [ECUC\_ComM\_00789]

**Type** EcucBooleanParamDef

**Parent Container** ComMChannel

**Parameter Name** ComMNoWakeup

**Parent Container** ComMChannel

**Variant Value**

**Configuration** 

**Value** 

**Class**

**Scope / Dependency**

**Description**

**Multiplicity** 1

**Default value** false

**Value** false

**Post-Build Variant** 

**Value Configuration** 

**Scope / Dependency**

**Description**

**Multiplicity** 1

**Default value** --

**Post-Build** false

**Class**

179 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

**Pre-compile time** X All Variants

dependency: If the parameter is set to true, a valid Nvm block reference must be given in the (existing, i.e. multiplicity 1) ComMGlobalNvmBlockDescriptor

**Link time** --

**Post-build time** --

**Description** Identifies the Partial Network Gateway behaviour of a ComMChannel.

COMM\_GATEWAY\_TYPE\_ACTIVE --

COMM\_GATEWAY\_TYPE\_PASSIVE --

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: Parameter shall not be used for managed channel (shall neither be set to COMM\_GATEWAY\_TYPE\_ACTIVE nor COMM\_GATEWAY\_

<span id="page-179-0"></span>pointing to a sufficiently big Nvm block.

scope: local

**SWS Item** [ECUC\_ComM\_00842]

**Parameter Name** ComMPncGatewayType

**Type** EcucEnumerationParamDef

**Default value** COMM\_GATEWAY\_TYPE\_ACTIVE

scope: ECU

**Parameter Name** ComMWakeupSleepRequestEnabled

**SWS Item** [ECUC\_ComM\_00898]

TYPE\_PASSIVE).

**Parent Container** ComMChannel

**Multiplicity** 0..1

**Post-Build Variant** 

**Post-Build Variant** 

**Configuration Class**

**Value Configuration** 

**Multiplicity** 

**Class**

**Scope / Dependency**

**Multiplicity** false

**Value** false

**Variant Value**

**Configuration** 

**Value** 

**Class**

**Scope / Dependency**

**Range**

180 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

Used for communication channels where the corresponding hardware support

wake-up and/or sleep request capability on the network, e.g. OA TC10

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: Only applicable if ComMBusType equals COMM\_BUS\_TYPE\_

**Pre-compile time** X All Variants

ETH and the used Ethernet hardware (e.g. PHY, Ethernet switch) is

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

compatible with the OA TC10 specification.

assigned to.

**Description** Reference to EcucPartition, where the according ComMChannel is

scope: local

**SWS Item** [ECUC\_ComM\_00894]

**Parent Container** ComMChannel

**Multiplicity** 0..1

**Multiplicity** false

**Post-Build Variant Value** false

**Multiplicity Configuration** 

**Post-Build Variant** 

**Class**

**Parameter Name** ComMChannelPartitionRef

**Type** Reference to EcucPartition

compatible PHYs for Ethernet.

**Parent Container** ComMChannel

**Type** EcucBooleanParamDef

**Multiplicity** 0..1

**Default value** false

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Multiplicity Configuration** 

**Class**

**Value** 

**Class**

**Scope / Dependency**

**Configuration** 

**Description**

181 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

**Value Configuration Class Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

<span id="page-181-0"></span>**Post-build time** --

**Description** Represents the reference between a ComMChannel with role managing

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

networkmanagement.

Channel 0..255 This container contains a list of identifiers that are needed to

channel and a ComMChannel with role managed channel.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

This container contains the configuration parameters of the

refer to a user in the system which is linked to a channel.

**Scope / Dependency** scope: local

**Parent Container** ComMChannel

**Multiplicity** 0..\*

**Multiplicity** false

**Value** false

**Post-Build Variant** 

**Post-Build Variant** 

**Configuration Class**

**Value Configuration** 

**Included Containers**

ComMNetwork-Management <sup>1</sup>

ComMUserPer-

**Scope / Dependency** scope: local

**Container Name Multiplicity Scope / Dependency**

reduce/optimize the configuration.⌋()

**Multiplicity** 

**Class**

**SWS Item** [ECUC\_ComM\_00893]

**Parameter Name** ComMManageReference

**Type** Reference to ComMChannel

182 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

**[SWS\_ComM\_00690]** ⌈Configuration parameter ComMNoCom (see

[ECUC\\_ComM\\_00571\)](#page-177-0) need not to be evaluated in case ComMModeLimitationEnabled = FALSE = Disabled (see [ECUC\\_ComM\\_00560\)](#page-164-1) thus it can be removed in that case to

COMM\_BUS\_TYPE\_CAN: EcucEnumerationLiteralDef

COMM\_BUS\_TYPE\_FR: EcucEnumerationLiteralDef

COMM\_BUS\_TYPE\_INTERNAL: EcucEnumerationLiteralDef

COMM\_BUS\_TYPE\_LIN: EcucEnumerationLiteralDef

COMM\_BUS\_TYPE\_ETH: EcucEnumerationLiteralDef

COMM\_BUS\_TYPE\_CDD: EcucEnumerationLiteralDef

ComMCDDBusPrefix: EcucStringParamDef lowerMultiplicity = 0 upperMultiplicity = 1

> COMM\_GATEWAY\_TYPE\_ACTIVE: EcucEnumerationLiteralDef

ComMDynamicPncToChannelMappingEnabled: EcucBooleanParamDef

> COMM\_GATEWAY\_TYPE\_PASSIVE: EcucEnumerationLiteralDef

EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+literal

+literal

defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+destination

+parameter

+parameter

ComMWakeupSleepRequestEnabled: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-182-0"></span>183 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

**Figure 22: Configuration ComMChannel**

ComMNoWakeup: EcucBooleanParamDef defaultValue = false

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

+parameter

+parameter

+parameter

+subContainer

+subContainer

+parameter

+parameter

+parameter

+reference

+parameter

+parameter

defaultValue = false

ComMChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 256

<span id="page-183-0"></span>**10.2.6 ComMNetworkManagement**

**Container Name** ComMNetworkManagement

**SWS Item** [ECUC\_ComM\_00606]

**Parameter Name** ComMNmLightTimeout

**Type** EcucFloatParamDef

**Parent Container** ComMNetworkManagement

**Description** This container contains the configuration parameters of the

than 0.0 and less or equal to 255.0.

Defines the timeout (in seconds) after COMM\_FULL\_COMMUNICATION substate COMM\_FULL\_COM\_READY\_SLEEP is left. The range shall be greater

<span id="page-183-2"></span>networkmanagement.

**SWS Item** [ECUC\_ComM\_00607]

**Container** ComMChannel

**Configuration Parameters**

**Multiplicity** 0..1

**Default value** 10

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Multiplicity Configuration** 

**Class**

**Value** 

**Class**

**Scope / Dependency**

**Configuration** 

**Range** [0 .. 255]

**Parent** 

**Description**

184 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-183-1"></span>dependency: Only used if ComMNmVariant is configured as ComMLight

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

scope: local

**SWS Item** [ECUC\_ComM\_00568]

**Parent Container** ComMNetworkManagement

**Parameter Name** ComMNmVariant

**Description** Defines the functionality of the networkmanagement.

**Multiplicity** 1

**Default value** FULL

**Variant Value** false

**Range**

**Post-Build** 

**Configuration** 

**Value** 

**Class**

**Scope / Dependency**

**Parameter** 

**Description**

**Post-Build** 

**Multiplicity** 1

**Default value** false

**Variant Value** false

**Parent** 

**Type** EcucEnumerationParamDef

SLAVE\_PASSIVE

**Link time** --

**Post-build time** --

request of the same PNC

scope: local

**SWS Item** [ECUC\_ComM\_00886]

**Name** ComMPncNmRequest

**Type** EcucBooleanParamDef

**Container** ComMNetworkManagement

Shall be harmonized with NM configuration.

NONE No NM available

FULL AUTOSAR NM is available (default).

hardware.

**Pre-compile time** X All Variants

down a channel.

LIGHT No AUTOSAR NM is available, but functionality to shut

PASSIVE AUTOSAR NM running in passive mode available.

SLAVE\_ACTIVE No NM is available. This is used for e.g. LIN slaves.

<span id="page-184-0"></span>dependency: ComMNmVariant shall be NONE if ComMBusType = COMM\_ BUS\_TYPE\_INTERNAL. ComMNmVariant shall be LIGHT for managed channels. ComMNmVariant shall be FULL for managing channels.

If this parameter equals true, then Nm shall be requested again by calling Nm\_ NetworkRequest under either the following conditions: - every time a FULL Communication is requested due to a change in the PNC state machine to COMM\_PNC\_REQUESTED - if a shutdown for a PNC coincides with a PNC

No NM is available. This used for e.g. Ethernet communication channels with OA TC10 compliant

185 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

**Pre-compile time** X All Variants

ComMNmVariant: EcucEnumerationParamDef defaultValue = FULL

dependency: It shall only be possible to set ComMPncNmRequest to TRUE, if

**Link time** --

**Post-build time** --

scope: local

ComMNmVariant is FULL.

+parameter

+parameter

+parameter

**Value** 

**Class**

**Scope / Dependency**

**Configuration** 

**No Included Containers**

ComMNetworkManagement: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

+subContainer

ComMChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 256

<span id="page-185-0"></span>186 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

**Figure 23: Configuration ComMNetworkManagement**

ComMNmLightTimeout: EcucFloatParamDef

ComMPncNmRequest: EcucBooleanParamDef defaultValue = false

max = 255 min = 0 defaultValue = 10 upperMultiplicity = 1 lowerMultiplicity = 0

AUTOSAR CP R22-11

NONE: EcucEnumerationLiteralDef

LIGHT: EcucEnumerationLiteralDef

PASSIVE: EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

+literal

+literal

FULL: EcucEnumerationLiteralDef

SLAVE\_ACTIVE: EcucEnumerationLiteralDef

SLAVE\_PASSIVE: EcucEnumerationLiteralDef

<span id="page-186-0"></span>**10.2.7 ComMUserPerChannel**

**SWS Item** [ECUC\_ComM\_00657]

**Name** ComMUserPerChannel

**Container** ComMChannel

**Configuration Parameters**

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**No Included Containers**

**Container** 

**Parent** 

187 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

**Description** This container contains a list of identifiers that are needed to refer to a user in the

**Description** Reference to the ComMUser that corresponds to this channel user.

**Link time** --

**Post-build time** --

ImplementationType: COMM\_UserHandleType

**Pre-compile time** X All Variants

<span id="page-186-1"></span>system which is linked to a channel.

**SWS Item** [ECUC\_ComM\_00658]

**Parent Container** ComMUserPerChannel

**Type** Reference to ComMUser

**Parameter Name** ComMUserChannel

188 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

ComMUserChannel:

ComMChannelPerPnc: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 255

+destination +reference

**Figure 24: Configuration ComMUserPerChannel and ComUserPerPNC**

**Description** This container contains the configuration of the partial network cluster (PNC).

ComMUser: EcucParamConfContainerDef

+destination +destination

EcucReferenceDef

lowerMultiplicity = 0 upperMultiplicity = 65635

ComMUserPerChannel: EcucParamConfContainerDef upperMultiplicity = 255 lowerMultiplicity = 0

+reference

+subContainer

ComMChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 256

<span id="page-187-1"></span><span id="page-187-0"></span>**10.2.8 ComMPnc**

**Container Name** ComMPnc

**Configuration Parameters**

**Parent Container** ComMConfigSet

**SWS Item** [ECUC\_ComM\_00843]

**SWS Item** [ECUC\_ComM\_00874]

**Description** Partial network cluster identification number.

**Parameter Name** ComMPncId

**Parent Container** ComMPnc

**Multiplicity** 1

**Range** 8 .. 511

AUTOSAR CP R22-11

ComMUserPerPnc: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 255

+reference

ComMPnc: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 504

**Pre-compile time** X All Variants

Used for PNCs where a requested PNC shall report an active communication request towards the BswM. The BswM forward the active communication request to the lower layer communication channels where the used hardware support wake-up and/or sleep request capability on the network, e.g. OA TC10

compatible PHYs for Ethernet. This is used e.g. for Ethernet Switch port group

**Link time** --

**Post-build time** --

**Default value** --

**Value Configuration Class**

**Container** ComMPnc

**Multiplicity** 0..1

**Default value** false

**Variant Value** false

**Parent** 

**Description**

**Post-Build Variant Multiplicity**

**Post-Build** 

**Multiplicity Configuration** 

**Class**

**Value** 

**Class**

**Scope /** 

**Configuration** 

**Dependency** scope: local

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**SWS Item** [ECUC\_ComM\_00899]

switching.

**Type** EcucBooleanParamDef

false

**Parameter Name** ComMPncWakeupSleepRequestEnabled

189 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

<span id="page-188-0"></span>**Post-build time** --

**SWS Item** [ECUC\_ComM\_00880]

**Parameter Name** ComMChannelPerPnc

**Parent Container** ComMPnc

**Multiplicity** 0..255

**Post-Build Variant Multiplicity** true

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_ComM\_00900]

**Parent Container** ComMPnc

**Multiplicity** 0..255

**Multiplicity** true

**Value** true

**Description**

**Post-Build Variant** 

**Post-Build Variant** 

**Configuration Class**

**Value Configuration** 

**Scope / Dependency** scope: local

**Multiplicity** 

**Class**

**Parameter Name** ComMChannelPerTxOnlyPnc

**Type** Reference to ComMChannel

**Multiplicity Configuration Class**

**Value Configuration Class**

**Type** Reference to ComMChannel

**Description** Reference to the ComMChannel that is required for this PNC.

**Link time** --

**Link time** --

ImplementationType: NetworkHandleType

**Link time** --

**Link time** --

ImplementationType: NetworkHandleType

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Post-build time** X VARIANT-POST-BUILD

<span id="page-189-0"></span>Reference to the ComMChannel that is required for this PNC. This PNC is considered to be only transmitted on this channel as internal PNC request.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

190 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

**SWS Item** [ECUC\_ComM\_00891]

**Parent Container** ComMPnc

**Multiplicity** 0..255

**Multiplicity** true

**Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**SWS Item** [ECUC\_ComM\_00876]

**Type** Reference to ComMUser

**Parameter Name** ComMUserPerPnc

**Parent Container** ComMPnc

**Multiplicity** 0..255

**Post-Build Variant Multiplicity** true

**Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity Configuration** 

**Value Configuration** 

**Post-Build Variant** 

**Class**

**Class**

**Parameter Name** ComMPncEthIfSwitchPortGroupRef

**Description** Reference to the PortGroups that correspond to this PNC. Note: This is

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

ImplementationType: COMM\_UserHandleType

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-POST-BUILD

**Link time** X VARIANT-POST-BUILD

only for documentation.

**Type** Symbolic name reference to EthIfSwitchPortGroup

**Post-build time** --

<span id="page-190-0"></span>**Post-build time** --

**Description** Reference to the ComMUsers that correspond to this PNC.

191 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

**Link time** --

**Link time** --

ComMChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 256

ComMPncGatewayType: EcucEnumerationParamDef defaultValue = COMM\_GATEWAY\_TYPE\_ACTIVE

+parameter

EthIfSwitchPortGroup: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

lowerMultiplicity = 0 upperMultiplicity = 1

+destination

**Post-build time** X VARIANT-POST-BUILD

**Scope / Dependency** scope: local

+parameter

+reference

+parameter

macro).⌋(SRS\_BSW\_00004)

<span id="page-191-1"></span><span id="page-191-0"></span>**10.3Published information**

ComMPncId: EcucIntegerParamDef symbolicNameValue = true

ComMChannelPerTxOnlyPnc: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 255

+destination +reference

ComMChannelPerPnc: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 255

ComMPncEthIfSwitchPortGroupRef: EcucReferenceDef

+reference +destination

requiresSymbolicNameValue = true

ComMPncWakeupSleepRequestEnabled: EcucBooleanParamDef

**Figure 25: Configuration ComMPnc**

lowerMultiplicity = 0 upperMultiplicity = 255

defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

min = 8 max = 511

**No Included Containers**

ComMPnc: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 504

192 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager

**[SWS\_ComM\_00418]** ⌈The version information in the module header and source

files shall be validated and consistent (e.g. by comparing the version information in the module header and source files with a pre-processor

<span id="page-192-0"></span>**11 Not applicable requirements**

**[SWS\_ComM\_NA\_00499]** ⌈ These requirements are not applicable to this specification. ⌋ (SRS\_BSW\_00005, SRS\_BSW\_00009, SRS\_BSW\_00010, SRS\_BSW\_00161, SRS\_BSW\_00162, SRS\_BSW\_00164, SRS\_BSW\_00168, SRS\_BSW\_00170, SRS\_BSW\_00314, SRS\_BSW\_00325, SRS\_BSW\_00341, SRS\_BSW\_00343, SRS\_BSW\_00344, SRS\_BSW\_00353, SRS\_BSW\_00375, SRS\_BSW\_00378, SRS\_BSW\_00398, SRS\_BSW\_00404, SRS\_BSW\_00405, SRS\_BSW\_00413, SRS\_BSW\_00416, SRS\_BSW\_00417, SRS\_BSW\_00422, SRS\_BSW\_00423, SRS\_BSW\_00424, SRS\_BSW\_00425, SRS\_BSW\_00426, SRS\_BSW\_00427, SRS\_BSW\_00428, SRS\_BSW\_00429, SRS\_BSW\_00432, SRS\_BSW\_00433, SRS\_BSW\_00437, SRS\_BSW\_00438, SRS\_BSW\_00439)

193 of 193 Document ID 79: AUTOSAR\_SWS\_COMManager