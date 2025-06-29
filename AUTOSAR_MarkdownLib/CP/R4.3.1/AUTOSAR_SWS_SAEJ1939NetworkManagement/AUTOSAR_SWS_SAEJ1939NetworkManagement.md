Management for SAE J1939

Fixed include hierarchy

 SetEventStatus replaces ReportErrorStatus

address claiming

production error

Fixed state diagram

General

Initial Release

Support for networks without

 Fixed state notifications to BswM Introduction of further error classes

Enhanced description of extended

J1939NM\_E\_ADDRESS\_LOST Fixed usage of 'const' in NM APIs

Removed configurable dummy APIs

 Additional development errors for function parameter checks Removed change documentation

Harmonized with SWS BSW

Introduction of random delays

container

timeout

Removed multiple configuration

 Address coordination for gateways Improved handling of meta data Reliable TxConfirmation replaces

1 of 55 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement - AUTOSAR confidential -

**Document Change History**

**Document Title** Specification of Network

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

Administration

2017-12-08 4.3.1 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 612

**Document Status** Final

**Part of Standard Release** 4.3.1

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2014-03-31 4.1.3 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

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

2 of 55 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement - AUTOSAR confidential -

<span id="page-4-0"></span>**1 Introduction and functional overview**

unique address to each ECU.

J1939 Request Manager).

<span id="page-4-1"></span>AUTOSAR Basic Software module J1939 Network Management.

**1.1 Network Management according to SAE J1939**

<span id="page-4-2"></span>address). The AddressClaimed PG must also be sent upon request.

does not send any messages during startup or after address loss.

**1.2 J1939 Network Management BSW Module**

This specification specifies the functionality, API and the configuration of the

In contrast to other AUTOSAR network management approaches, the task of J1939 network management is not to handle sleep and wake-up of ECUs, but to assign a

This is achieved by sending the AddressClaimed (AC, 0x0EE00) parameter group (PG) at start-up, which announces the desired address. If another ECU claims the same address, and has higher priority, the ECU has to go silent after sending the CannotClaimAddress parameter group (AC with null address 0xFE as source

The J1939 Network Management module (J1939Nm) handles received and transmitted AddressClaimed (AC) PGs. It supports transmission of AC on start-up, after a contending AC received from another node, and on request (triggered by the

Besides this, the J1939 Network Management module also ensures that the ECU

5 of 55 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement - AUTOSAR confidential -

<span id="page-5-0"></span>**2 Acronyms and abbreviations**

BSW Basic Software (module)

PGN Parameter Group Number

PG Parameter Group

*Description:*

AC J1939 AddressClaimed PG (PGN = 0x0EE00)

NodeChannel The connection of a node to one channel

RQST J1939 Request PG (PGN = 0x0EA00)

Node J1939 node – can be attached to more than one channel

DET Default Error Tracer, supports development and runtime error reporting

*Abbreviation / Acronym:*

6 of 55 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement - AUTOSAR confidential -

<span id="page-6-0"></span>**3 Related documentation**

[1] List of Basic Software Modules AUTOSAR\_TR\_BSWModuleList.pdf

[2] Layered Software Architecture

AUTOSAR\_SRS\_BSWGeneral.pdf

AUTOSAR\_SWS\_BSWGeneral.pdf

AUTOSAR\_SRS\_J1939.pdf

AUTOSAR\_SRS\_J1939.pdf

[8] System Template

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

[3] General Requirements on Basic Software Modules

<span id="page-6-2"></span>[4] General Specification of Basic Software Modules

[5] Requirements on BSW Modules for SAE J1939

[6] Requirements on Network Management

AUTOSAR\_TPS\_SystemTemplate.pdf

[9] Specification of CAN Interface AUTOSAR\_SWS\_CANInterface.pdf

[7] Specification of Communication Stack Types AUTOSAR\_SWS\_CommunicationStackTypes.pdf

[10] Specification of Network Management Interface AUTOSAR\_SWS\_NetworkManagementInterface.pdf

[11] Specification of Basic Software Mode Manager

AUTOSAR\_SWS\_SAEJ1939RequestManager.pdf

[14] Specification of Diagnostic Event Manager AUTOSAR\_SWS\_DiagnosticEventManager.pdf

[12] Specification of a Request Manager for SAE J1939

AUTOSAR\_SWS\_BSWModeManager.pdf

[13] Specification of Default Error Tracer AUTOSAR\_SWS\_DefaultErrorTracer.pdf

[15] Specification of BSW Scheduler AUTOSAR\_SWS\_BSWScheduler.pdf

<span id="page-6-1"></span>**3.1 Input documents** 

7 of 55 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement - AUTOSAR confidential -

[16] Specification of ECU Configuration AUTOSAR\_TPS\_ECUConfiguration.pdf

[17] Specification of Memory Mapping AUTOSAR\_SWS\_MemoryMapping.pdf

<span id="page-7-0"></span>**3.2 Related standards and norms**

**3.3 Related specification**

<span id="page-7-2"></span><span id="page-7-1"></span>[18] J1939-81 JUN2011, Network Management

required specification for SAE J1939 Transport Layer.

8 of 55 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement - AUTOSAR confidential -

AUTOSAR provides a General Specification on Basic Software modules [\[4\]](#page-6-2) (SWS BSW General), which is also valid for the SAE J1939 Network Management module.

Thus, the specification SWS BSW General shall be considered as additional and

The J1939 Network Management module does not support changing of the address, neither after a CommandedAddress PG, nor after address loss. It also does not

J1939 is developed by the SAE as a standard for heavy-duty on-highway, farming,

and construction vehicles. It is not applicable to passenger cars or light trucks.

<span id="page-8-0"></span>**4 Constraints and assumptions**

<span id="page-8-1"></span>**4.1 Limitations**

<span id="page-8-2"></span>support for Name Management.

**4.2 Applicability to car domains**

9 of 55 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement - AUTOSAR confidential -

The J1939 Network Management module (J1939Nm) has interfaces towards the CAN Interface (CanIf), the J1939 Request Manager (J1939Rm), the Network Management Interface (Nm), the Diagnostic Event Manager (DEM), and the Default

The J1939 Network Management module includes header files of the CAN Interface, the Network Management Interface, the J1939 Request Manager, the Diagnostic

For details, refer to the section 5.1.6 "Code file structure" of the SWS BSW General

Besides the files defined in section 5.1.7 "Header file structure" of the SWS BSW General [\[4\],](#page-6-2) the J1939 Network Management module needs to include the files

[SWS\_J1939Nm\_00001] ⌈The implementation and callback header files (J1939Nm.h and J1939Nm\_Cbk.h) shall include the file J1939Nm\_Types.h.⌋ (SRS\_BSW\_00415)

[SWS\_J1939Nm\_00008] ⌈The header file J1939Nm\_Types.h shall include the file

[SWS\_J1939Nm\_00075] ⌈The implementation (J1939Nm.c) shall include the file

The following picture shows the include hierarchy of the J1939 Network Management

<span id="page-9-0"></span>**5 Dependencies to other modules**

<span id="page-9-1"></span>Event Manager, and the Default Error Tracer.

Error Tracer (DET).

**5.1 File structure**

<span id="page-9-3"></span>[\[4\].](#page-6-2)

<span id="page-9-2"></span>**5.1.1 Code file structure**

**5.1.2 Header file structure**

ComStack\_Types.h.⌋ (SRS\_BSW\_00415)

BswM\_J1939Nm.h.⌋ (SRS\_BSW\_00415)

defined below.

module.

10 of 55 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement - AUTOSAR confidential -

11 of 55 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement - AUTOSAR confidential -

**Figure 1: Include hierarchy of J1939Nm**

SWS\_J1939Nm\_00001, SWS\_J1939Nm\_00008,

SWS\_J1939Nm\_00002, SWS\_J1939Nm\_00007,

SWS\_J1939Nm\_00003, SWS\_J1939Nm\_00032

SWS\_J1939Nm\_00009, SWS\_J1939Nm\_00016, SWS\_J1939Nm\_00017, SWS\_J1939Nm\_00019,

SWS\_J1939Nm\_00014, SWS\_J1939Nm\_00016, SWS\_J1939Nm\_00017, SWS\_J1939Nm\_00018, SWS\_J1939Nm\_00019, SWS\_J1939Nm\_00020, SWS\_J1939Nm\_00021, SWS\_J1939Nm\_00062

SWS\_J1939Nm\_00016, SWS\_J1939Nm\_00017, SWS\_J1939Nm\_00018, SWS\_J1939Nm\_00019, SWS\_J1939Nm\_00022, SWS\_J1939Nm\_00023, SWS\_J1939Nm\_00043, SWS\_J1939Nm\_00062

SWS\_J1939Nm\_00010, SWS\_J1939Nm\_00011, SWS\_J1939Nm\_00015, SWS\_J1939Nm\_00021, SWS\_J1939Nm\_00044, SWS\_J1939Nm\_00045, SWS\_J1939Nm\_00063, SWS\_J1939Nm\_00064, SWS\_J1939Nm\_00065, SWS\_J1939Nm\_00066

SWS\_J1939Nm\_00010, SWS\_J1939Nm\_00013, SWS\_J1939Nm\_00061, SWS\_J1939Nm\_00063

SWS\_J1939Nm\_00033

SWS\_J1939Nm\_00075

SWS\_J1939Nm\_00031

SWS\_J1939Nm\_00012

SWS\_J1939Nm\_00062

<span id="page-11-0"></span>**6 Requirements traceability**

SRS\_BSW\_00407 Each BSW module shall

SRS\_BSW\_00415 Interfaces which are

SRS\_J1939\_00030 The J1939 Network

SRS\_J1939\_00031 The J1939 Network

SRS\_J1939\_00032 The J1939 Network

SRS\_J1939\_00033 The J1939 Network

SRS\_J1939\_00034 The J1939 Network

SRS\_J1939\_00035 The J1939 Network

SRS\_J1939\_00036 The J1939 Network

SRS\_J1939\_00037 The J1939 Network

claim

Manager

claim at startup

address claims

**Requirement Description Satisfied by**

provide a function to read out the version information of a dedicated module

provided exclusively for one module shall be separated into a dedicated header file

Management module shall provide an interface for module initialization

Management module shall provide an interface for module shutdown

Management module shall report a failed address claim to the Diagnostic Event

Management module shall perform an initial address

Management module shall react correctly to contending

Management module shall react to requests for the AddressClaimed PG

Management module shall only allow communication after a successful address

Management module shall delay communication after initial address claim

implementation

12 of 55 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement - AUTOSAR confidential -

This chapter defines the behavior of the J1939 Network Management module. The API of the module is defined in chapter [8,](#page-23-0) while the configuration is defined in chapter

The J1939 Network Management module supports transmission and reception of AddressClaimed PGs, and handling of requests for the AddressClaimed PG. It also ensures that the ECU does not send messages during the initial address claiming phase or after the ECU sent a CannotClaimAddress PG because it lost its address to

This section contains description of auxiliary functionality of the J1939 Network

The J1939 Network Management module is initialized via J1939Nm\_Init, and deinitialized via J1939Nm\_DeInit. Except for J1939Nm\_GetVersionInfo and J1939Nm\_Init, the API functions of the J1939 Network Management module may

[SWS\_J1939Nm\_00002] ⌈A call to J1939Nm\_Init initializes all internal variables and sets the J1939 Network Management module to the initialized state.⌋

[SWS\_J1939Nm\_00003] ⌈A call to J1939Nm\_DeInit sets the J1939 Network

[SWS\_J1939Nm\_00004] ⌈If DET reporting is enabled via J1939NmDevErrorDetect, the J1939 Network Management module shall call Det\_ReportError with the error code J1939NM\_E\_UNINIT when any API other than J1939Nm\_Init or

[SWS\_J1939Nm\_00005] ⌈When J1939Nm\_Init is called in initialized state, the J1939 Network Management module shall not re-initialize its internal variables. It shall instead call Det\_ReportError with the error code J1939NM\_E\_REINIT if DET

Management module back to the uninitialized state.⌋ (SRS\_J1939\_00031)

only be called after the module has been properly initialized.

J1939Nm\_GetVersionInfo is called in uninitialized state.⌋ ()

<span id="page-12-4"></span>reporting is enabled via J1939NmDevErrorDetect.⌋ ()

**7.2.2 Timing Related Functionality**

cyclically via the J1939Nm\_MainFunction.

<span id="page-12-0"></span>**7 Functional specification**

<span id="page-12-1"></span>[10.](#page-34-0)

**7.1 Overview**

<span id="page-12-2"></span>a contending address claim.

**7.2 Module Handling**

<span id="page-12-3"></span>Management module.

**7.2.1 Initialization**

(SRS\_J1939\_00030)

13 of 55 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement - AUTOSAR confidential -

To be able to measure times, the J1939 Network Management module is triggered

[SWS\_J1939Nm\_00006] ⌈The J1939 Network Management module shall use the

The recovery after a bus off must be delayed by a random time to avoid repeating bus offs when two nodes try to claim the same address. This random delay is also required when sending a CannotClaimAddress PG after a contending address claim

<span id="page-13-1"></span>[SWS\_J1939Nm\_00068] ⌈The J1939Nm shall calculate a random number for delaying bus off recovery and transmission of a CannotClaimAddress PG. The

[SWS\_J1939Nm\_00069] ⌈When J1939Nm\_GetBusOffDelay is called, J1939Nm shall return a random number based on the NAMEs of all nodes attached to the reported channel. This random number gives the delay time, based on the ticktime configured

While the NM Interface handles network management states on channel level, the J1939 Network Management module needs a finer granularity, because several nodes can be attached to each channel. The connection of a node to one channel is

The following picture shows the internal NM related states of the J1939 Network Management module for one of its NodeChannels (i.e. one channel of a single node),

J1939Nm\_MainFunction for timing related purposes.⌋ ()

or after a request for the AddressClaimed PG.

<span id="page-13-0"></span>via J1939NmBusOffDelayTickPeriod.⌋ ()

and the transitions between these states:

called NodeChannel hereafter.

calculation shall use the NAME of a node as seed.⌋ ()

**7.3 Network Management States of the J1939Nm**

14 of 55 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement - AUTOSAR confidential -

BswM\_J1939Nm\_StateChangeNotification(NM\_STATE\_OFFLINE)

/BswM\_J1939Nm\_StateChangeNotification(NM\_STATE\_NORMAL\_OPERATION)

SleepMode (NM\_MODE\_BUS\_SLEEP)

NetworkMode (NM\_MODE\_NETWORK) Offline (NM\_STATE\_OFFLINE)

J1939Nm\_NetworkRequest() /CanIf\_Transmit(AC) Nm\_NetworkMode()

AcLost Claiming

J1939Nm\_RxIndication(AC)

NormalOperation (NM\_STATE\_NORMAL\_OPERATION)

**Figure 2: Internal states of J1939Nm with startup delay**

The J1939 Network Management module reports state changes to the NM Interface

While the states reported to the NM Interface are accumulated states of all NodeChannels of a CAN channel, the J1939 Network Management module reports

The J1939 Network Management module starts all NodeChannels in 'SleepMode' (corresponding to NM\_MODE\_BUS\_SLEEP). The CAN channels will be switched to 'NetworkMode' (corresponding to NM\_MODE\_NETWORK) immediately afterwards

[SWS\_J1939Nm\_00007] ⌈During initialization via J1939Nm\_Init, the J1939 Network Management module shall silently assume the 'SleepMode' for all NodeChannels.⌋

[SWS\_J1939Nm\_00009] ⌈A call to J1939Nm\_NetworkRequest shall set all NodeChannels of the reported channel to 'NetworkMode'. The J1939 Network Management module shall notify this mode change to the NM Interface via Nm\_NetworkMode, and shall trigger transmission of an AddressClaimed PG for each NodeChannel where J1939NmChannelUsesAddressArbitration is enabled.⌋

250ms

PowerOff

J1939Nm\_NetworkRelease() /Nm\_BusSleepMode()

/BswM\_J1939Nm\_StateChangeNotification(NM\_STATE\_OFFLINE)

and to the Basic Software Mode Manager (BswM).

<span id="page-14-0"></span>states to the BswM separately for each NodeChannel.

by a network request issued from the ComM via NM Interface.

J1939Nm\_RxIndication(AC)

**7.3.1 ECU Startup**

(SRS\_J1939\_00030)

(SRS\_J1939\_00033)

J1939Nm\_Init()

BswM\_J1939Nm\_StateChangeNotification(NM\_STATE\_BUS\_SLEEP)

15 of 55 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement - AUTOSAR confidential -

The transmission of the AddressClaimed PG is described in detail in section [7.4.](#page-16-2)

(corresponding to NM\_STATE\_NORMAL\_OPERATION).

The NM Interface expects an accumulated channel state.

(SRS\_J1939\_00036, SRS\_J1939\_00037)

(SRS\_J1939\_00036)

SRS\_J1939\_00037)

(SRS\_J1939\_00036)

When entering the network mode, the behavior of the J1939 Network Management module depends on the configuration parameter J1939NmNodeStartupDelay. Controlled by this parameter, the J1939 Network Management module switches the state of the affected NodeChannels either to the sub state 'Claiming' of the state 'Offline' (corresponding to NM\_STATE\_OFFLINE), or to the state 'NormalOperation'

[SWS\_J1939Nm\_00010] ⌈If a node of the J1939 Network Management module is configured for deferred online state (J1939NmNodeStartUpDelay enabled), its NodeChannels shall enter the sub state 'Claiming' of the state 'Offline' immediately after the switch from 'SleepMode' to 'NetworkMode'. The J1939 Network Management module shall report this state change to the Basic Software Mode Manager via BswM\_J1939Nm\_StateChangeNotification(NM\_STATE\_OFFLINE).⌋

[SWS\_J1939Nm\_00011] ⌈If a node of the J1939 Network Management module is configured for immediate online state (J1939NmNodeStartUpDelay disabled), its NodeChannels shall enter the state 'NormalOperation' immediately after the switch from 'SleepMode' to 'NetworkMode'. The J1939 Network Management module shall report this state change to the Basic Software Mode Manager via BswM\_J1939Nm\_StateChangeNotification(NM\_STATE\_NORMAL\_OPERATION).⌋

[SWS\_J1939Nm\_00063] ⌈When all NodeChannels of a channel are configured for deferred online state (J1939NmNodeStartUpDelay enabled), the J1939 Network Management module shall report the state change of these NodeChannels to the 'Offline' state immediately to the NM Interface via Nm\_StateChangeNotification(NM\_STATE\_OFFLINE).⌋ (SRS\_J1939\_00036,

[SWS\_J1939Nm\_00064] ⌈When the first NodeChannel of a channel changes its state to 'NormalOperation', the J1939 Network Management module shall report this state change immediately to the NM Interface via

When a NodeChannel has stayed for 250ms in state 'Claiming' after transmission of

[SWS\_J1939Nm\_00061] ⌈When J1939Nm\_TxConfirmation is called with result E\_OK for the initial AddressClaimed PG of a NodeChannel (transmitted during the transition to the 'Claiming' sub state), the J1939 Network Management module shall start the

Nm\_StateChangeNotification(NM\_STATE\_NORMAL\_OPERATION).⌋

the initial AddressClaimed PG, it will switch to state 'NormalOperation'.

delay timer for this NodeChannel.⌋ (SRS\_J1939\_00037)

16 of 55 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement - AUTOSAR confidential -

[SWS\_J1939Nm\_00013] ⌈When the delay timer of a NodeChannel expires in sub state 'Claiming', the J1939 Network Management module shall switch that

NodeChannel to state 'NormalOperation' and shall report this state change to the Basic Software Mode Manager via BswM\_J1939Nm\_StateChangeNotification(NM\_STATE\_NORMAL\_OPERATION).⌋

When a node of the J1939 Network Management module loses its claimed address on one of its channels (see section [7.5\)](#page-17-0), it will switch that NodeChannel to the sub state 'AcLost' of state 'Offline', notifying the NM Interface and the BswM of this state change and sending a CannotClaimAddress PG for the losing node on that channel

[SWS\_J1939Nm\_00014] ⌈When a NodeChannel loses its address in 'NetworkMode', it shall switch to the sub state 'AcLost' of state 'Offline' and, after a delay calculated according to [\[SWS\\_J1939Nm\\_00068\],](#page-13-1) trigger transmission of a CannotClaimAddress

[SWS\_J1939Nm\_00065] ⌈When a NodeChannel switches from state 'NormalOperation' to the sub state 'AcLost' of state 'Offline', the J1939 Network Management module shall notify the Basic Software Mode Manager via

[SWS\_J1939Nm\_00066] ⌈When the last NodeChannel of a channel changes its state to 'Offline', the J1939 Network Management module shall report this state change immediately to the NM Interface via

To shut down the network, ComM calls the Nm\_NetworkRelease API of the NM Interface, which in turn calls J1939Nm\_NetworkRelease. The J1939 Network Management module will then switch to 'SleepMode', and notify this to the NM

[SWS\_J1939Nm\_00015] ⌈A call to J1939Nm\_NetworkRelease shall set all NodeChannels of the reported channel to 'SleepMode'. The J1939 Network Management module shall notify this mode change to the NM Interface via Nm\_BusSleepMode, and shall report a state change to 'SleepMode' to the NM Interface via Nm\_StateChangeNotification(NM\_STATE\_BUS\_SLEEP) and to BswM via BswM\_J1939Nm\_StateChangeNotification(NM\_STATE\_BUS\_SLEEP).⌋

<span id="page-16-1"></span>Nm\_StateChangeNotification(NM\_STATE\_OFFLINE).⌋ (SRS\_J1939\_00036)

BswM\_J1939Nm\_StateChangeNotification(NM\_STATE\_OFFLINE).⌋

<span id="page-16-0"></span>(SRS\_J1939\_00037)

**7.3.2 Address Loss**

(see section [7.4\)](#page-16-2).

PG.⌋ (SRS\_J1939\_00034)

(SRS\_J1939\_00036)

**7.3.3 ECU Shutdown**

<span id="page-16-2"></span>(SRS\_J1939\_00036)

**7.4 Transmission of AddressClaimed**

Interface.

17 of 55 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement - AUTOSAR confidential -

For each NodeChannel, the J1939 Network Management module needs to ensure that a contending AddressClaimed PG or a request for AddressClaimed is answered

by at least one AddressClaimed PG. If an AddressClaimed PG is still pending for that NodeChannel, but now a CannotClaimAddress PG must be sent, it suffices to send the CannotClaimAddress. Therefore, a single buffer per NodeChannel that stores

For the transmission of both the AddressClaimed and the CannotClaimAddress PG, the J1939 Network Management module uses just one PDU per channel with

[SWS\_J1939Nm\_00016] ⌈When the J1939 Network Management module needs to send an AddressClaimed (or CannotClaimAddress) PG, and no previous transmission is pending, it shall directly forward the corresponding PDU to the CAN Interface via CanIf\_Transmit.⌋ (SRS\_J1939\_00033, SRS\_J1939\_00034,

[SWS\_J1939Nm\_00073] ⌈The J1939 Network Management module shall use a meta data item of type CAN\_ID\_32 to provide the source address of transmitted AddressClaimed and CannotClaimAddress PGs. The source address resides in the

[SWS\_J1939Nm\_00017] ⌈When the J1939 Network Management module needs to send an AddressClaimed (or CannotClaimAddress) PG, and the CAN Interface has not yet called J1939Nm\_TxConfirmation for the previous transmission, the J1939 Network Management module shall buffer this PG for later transmission.⌋

[SWS\_J1939Nm\_00018] ⌈Apart from the initial AddressClaimed PG, the J1939 Network Management module shall buffer only the latest AddressClaimed or

Rationale: The initial AddressClaimed PG must be transmitted before any CannotClaimAddress PG according to [\[18\].](#page-7-2) Otherwise, the J1939 Network Management module should report current state even if the original request

[SWS\_J1939Nm\_00019] ⌈A call to J1939Nm\_TxConfirmation with result E\_OK shall trigger transmission of a buffered AddressClaimed or CannotClaimAddress PG via

[SWS\_J1939Nm\_00062] ⌈When J1939Nm\_TxConfirmation is called with result E\_NOT\_OK, the transmission of that PG shall be triggered again.⌋

CanIf\_Transmit.⌋ (SRS\_J1939\_00033, SRS\_J1939\_00034, SRS\_J1939\_00035)

only the last transmission request is sufficient.

last (least significant) byte of the meta data item.⌋ ()

(SRS\_J1939\_00033, SRS\_J1939\_00034, SRS\_J1939\_00035)

<span id="page-17-0"></span>(SRS\_J1939\_00033, SRS\_J1939\_00034, SRS\_J1939\_00035)

**7.5 Reception of AddressClaimed**

CannotClaimAddress PG.⌋ (SRS\_J1939\_00034, SRS\_J1939\_00035)

SRS\_J1939\_00035)

preceded a state change.

variable source address contained in the meta data of the PDU.

18 of 55 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement - AUTOSAR confidential -

The source address of received AddressClaimed PGs must be immediately compared to the source addresses of all NodeChannels attached to the same channel (see J1939NmNodePreferredAddress). If any of these match, the payload of the received PG must be compared to the configured NAME for the matching source

address (see J1939NmNodeNameXxx), and depending on the relative priority, the J1939 Network Management module must send an AddressClaimed or a CannotClaimAddress PG. The priority is determined by the numerical value of the

To be able to identify the source address, the PDU associated with the AddressClaimed PG shall have a variable source address contained in the meta data

[SWS\_J1939Nm\_00074] ⌈The J1939 Network Management module shall use a meta data item of type CAN\_ID\_32 to determine the source address of received AddressClaimed and CannotClaimAddress PGs. The source address resides in the

[SWS\_J1939Nm\_00020] ⌈If J1939NmChannelUsesAddressArbitration is enabled, a call to J1939Nm\_RxIndication indicating reception of an AddressClaimed PG with one of the source addresses configured via J1939NmNodePreferredAddress and a payload that has a higher numerical value than the NAME for this source address configured via J1939NmNodeNameXxx shall trigger transmission of an AddressClaimed PG for the according NodeChannel (see section [7.4\)](#page-16-2).⌋

[SWS\_J1939Nm\_00021] ⌈If J1939NmChannelUsesAddressArbitration is enabled, a call to J1939Nm\_RxIndication indicating reception of an AddressClaimed PG with one of the source addresses configured via J1939NmNodePreferredAddress and a payload that has a lower numerical value than the NAME for this source address configured via J1939NmNodeNameXxx shall induce a state change of the according NodeChannel to the sub state 'AcLost' of state 'Offline'.⌋ (SRS\_J1939\_00034,

The state change to 'Offline' will be notified to the NM Interface and the Basic Software Mode Manager and will trigger transmission of a CannotClaimAddress PG

Sometimes, the application needs to know the content of all address claimed messages on the bus, e.g. to build up a table that maps functions to addresses. The J1939 Network Management module shall support this use case via a generic call-

[SWS\_J1939Nm\_00060] ⌈If enabled via J1939NmUserCallout, the J1939Nm shall forward the source address and the content of each AddressClaimed PG to the callout function <User\_AddressClaimedIndication> (see [SWS\\_J1939Nm\\_00028\)](#page-30-4).⌋ ()

of the PDU. In addition, the priority needs to be ignored for this PDU.

last (least significant) byte of the meta data item.⌋ ()

NAME.

(SRS\_J1939\_00034)

SRS\_J1939\_00036)

(see section [7.3.2\)](#page-16-0).

(see below).

out function (see section [8.6.3.1\)](#page-30-4).

<span id="page-18-0"></span>**7.6 Request for AddressClaimed**

19 of 55 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement - AUTOSAR confidential -

When the J1939 Network Management module receives a request for the AddressClaimed PGN from the J1939 Request Manager, it will answer either with an AddressClaimed or with a CannotClaimAddress PG, depending on the current state

Independent of the request being global or specific, the transmitted PG is always

[SWS\_J1939Nm\_00022] ⌈A call to J1939Nm\_RequestIndication shall trigger transmission of an AddressClaimed PG when the addressed NodeChannel is in state

[SWS\_J1939Nm\_00023] ⌈A call to J1939Nm\_RequestIndication shall trigger transmission of a CannotClaimAddress PG after a delay calculated according to [\[SWS\\_J1939Nm\\_00068\]](#page-13-1) when the addressed NodeChannel is in sub state 'AcLost'

The J1939Nm\_RequestIndication will never be triggered in state 'SleepMode',

The J1939 Network Management module is able to coordinate the addresses of different J1939 channels connected to a gateway, so that routed messages have

1. Several J1939 channels form one common address space. In this scenario, the J1939 Network Management module replicates all AddressClaimed messages appearing on one of the networks on all other networks of the same address space. Nodes connected via the gateway perform a direct arbitration

2. Selected nodes of one channel appear also on one or more other channels. In this scenario, the J1939 Network Management Module claims the addresses of configured external nodes. Address arbitration is performed between the

A single gateway can combine both strategies for different sets of channels. The main difference of the strategies is that addresses are not shared in the second

[SWS\_J1939Nm\_00071] ⌈If gateway support is enabled via J1939NmGatewaySupport, and the configuration contains a J1939NmSharedAddressSpace, the J1939Nm shall transmit all AddressClaimed messages received on one of the channels referenced by J1939NmSharedAddressSpace on all other channels referenced by the same

strategy, and therefore more than 254 nodes can be present within one system.

'NormalOperation' or sub state 'Claiming' of state 'Offline'.⌋ (SRS\_J1939\_00035)

global.

of state 'Offline'.⌋ (SRS\_J1939\_00035)

**7.7 Address Coordination**

There are two basic strategies:

of addresses.

J1939NmSharedAddressSpace. ⌋ ()

<span id="page-19-0"></span>because then no CAN messages can be received.

valid addresses on every bus on which they appear.

gateway and the nodes on one channel.

20 of 55 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement - AUTOSAR confidential -

[SWS\_J1939Nm\_00072] ⌈If gateway support is enabled via J1939NmGatewaySupport, and the configuration contains a J1939NmExternalNode, the channels referenced by J1939NmExternalNodeGatewayedChannelRef shall be treated like internal node channels, with the difference that the state transition from SleepMode to NetworkMode is triggered by the reception of an AddressClaimed

J1939NM\_E\_UNINIT 0x01

J1939NM\_E\_INIT\_FAILED 0x03

J1939NM\_E\_PARAM\_POINTER 0x10

J1939NM\_E\_INVALID\_PDU\_SDU\_ID 0x11

J1939NM\_E\_INVALID\_NETWORK\_ID 0x12

J1939NM\_E\_INVALID\_PGN 0x13

J1939NM\_E\_INVALID\_PRIO 0x14

J1939NM\_E\_INVALID\_ADDRESS 0x15

J1939NM\_E\_INVALID\_NODE 0x16

message from the external node and enters NormalOperation immediately, and the transition to SleepMode is triggered by the reception of a CannotClaimAddress

The J1939 Network Management module supports reporting of development,

[SWS\_J1939Nm\_00024] ⌈Table of development errors used by the J1939 Network

*Type or error Related error code Value [hex]*

The Init API was called twice J1939NM\_E\_REINIT 0x02

The supported development errors are defined in the following table.

<span id="page-20-0"></span>message from the same node.⌋ ()

<span id="page-20-1"></span>runtime, and extended production errors.

An API was called while the module

J1939Nm\_Init was called with an

An API service was called with a

An API service was called with a

An API was called with an illegal

An API was called with an illegal

An API was called with an illegal

Development error values are of type uint8.

<span id="page-20-3"></span>Runtime errors have not yet been classified.

An API service was called with wrong

invalid configuration pointer

An API was called with an

**7.8.2 Runtime Errors**

**7.8.3 Transient Faults**

There are no transient faults.

**7.8 Error Classification**

**7.8.1 Development Errors**

Management module:

was uninitialized

NULL pointer

network handle

node address

unsupported PGN

wrong ID

priority

node ID

<span id="page-20-2"></span>⌋ ()

21 of 55 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement - AUTOSAR confidential -

Extended production errors are handled as events of the Diagnostic Event Manager.

assigned externally by the configuration of the Diagnostic Event Manager, and are

*Long Description:* During start-up of the ECU, all J1939Nm nodes need to send an address

claim to the bus and wait for acceptance of the claimed address. If another ECU claims the same address and has a higher priority, the ECU loses its address and stops communication. This is a critical problem, because J1939Nm was not specified for networks where this

> AddressClaimed message with higher priority was received (see [SWS\_J1939Nm\_00021]), the J1939 Network Management module shall report the extended production error J1939NM\_E\_ADDRESS\_LOST with event status DEM\_EVENT\_STATUS\_PREFAILED to

Network Management entered the state 'NormalOperation'

Management module shall report the extended production error J1939NM\_E\_ADDRESS\_LOST with event status

Pass When address claiming succeeded, because the J1939

[SWS\_J1939Nm\_00013]), the J1939 Network

DEM\_EVENT\_STATUS\_PREPASSED to DEM.

Typically 250ms after changing to NetworkMode, but possible during entire run time when addresses can change at run time or ECUs are

(see [SWS\_J1939Nm\_00011] and

Fail When address claiming failed, because an

The event IDs are defined in the following tables, while the actual values are

DEM.

*Secondary Parameters:* Address claiming is started when a node enters NetworkMode for a

*Monitor Frequency* The bus is continuously monitored for AddressClaimed messages.

attached later (or wake up later).

included in the J1939 Network Management module via Dem.h.

*Short Description:* The desired address could not be claimed.

can happen.

channel.

*Error Name:* J1939NM\_E\_ADDRESS\_LOST

<span id="page-21-0"></span>**7.8.4 Production Errors**

[SWS\_J1939Nm\_00012] ⌈

*Detection Criteria:*

*Time Required:*

a NULL pointer.

<span id="page-21-2"></span>⌋ (SRS\_J1939\_00032)

**7.9 API Parameter Checking**

<span id="page-21-1"></span>There are no production errors.

**7.8.5 Extended Production Errors**

22 of 55 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement - AUTOSAR confidential -

[SWS\_J1939Nm\_00025] ⌈If DET reporting is enabled via J1939NmDevErrorDetect, the J1939 Network Management module shall check PduIdType parameters (SDU/PDU IDs) of its API functions against the configured IDs, and shall report the

The J1939 Network Management module performs parameter checks for all called APIs. It reports the development error J1939NM\_E\_INVALID\_PDU\_SDU\_ID when a check of a PDU/SDU ID fails, J1939NM\_E\_INVALID\_NETWORK\_ID when a check of a network handle fails, and J1939NM\_E\_PARAM\_POINTER when a call provides

development error J1939NM\_E\_INVALID\_PDU\_SDU\_ID when an unknown ID is

[SWS\_J1939Nm\_00026] ⌈If DET reporting is enabled via J1939NmDevErrorDetect, the J1939 Network Management module shall check NetworkHandleType parameters (network handles) of its API functions against the referenced network handles of ComM, and shall report the development error J1939NM\_E\_INVALID\_NETWORK\_ID when an unknown handle is provided by the

J1939NM\_E\_PARAM\_POINTER shall be reported as specified in [\[4\]](#page-6-2) by

provided by the call.⌋ ()

SWS\_BSW\_00212.

call.⌋ ()

23 of 55 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement - AUTOSAR confidential -

In this section, all types used by the J1939 Network Management module are listed

<span id="page-23-0"></span>**8 API specification**

<span id="page-23-1"></span>**8.1 Imported types**

**[SWS\_J1939Nm\_00029]** ⌈ *Module Imported Type* ComStack\_Types NetworkHandleType

together with the defining module:

Dem Dem\_EventIdType

Nm Nm\_ModeType

Std\_Types Std\_ReturnType

**8.2 Type definitions**

<span id="page-23-3"></span>**8.2.1 J1939Nm\_ConfigType**

*Name:* J1939Nm\_ConfigType

module.

*Range:* implementation specific --

Network Management module.

<span id="page-23-5"></span>This is a list of functions provided for upper layer modules.

**[SWS\_J1939Nm\_00030]** ⌈

*Type:* Structure

**8.3 Function definitions**

**8.3.1 J1939Nm\_Init**

**[SWS\_J1939Nm\_00031]** ⌈ *Service name:* J1939Nm\_Init

*Syntax:* void J1939Nm\_Init(

<span id="page-23-2"></span>⌋ ()

<span id="page-23-4"></span>⌋ ()

J1939Rm J1939Rm\_ExtIdInfoType

PduIdType PduInfoType

Nm\_StateType

Dem\_EventStatusType

Std\_VersionInfoType

24 of 55 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement - AUTOSAR confidential -

const J1939Nm\_ConfigType\* configPtr

*Description:* This is the base type for the configuration of the J1939 Network Management

A pointer to an instance of this structure will be used in the initialization of the J1939

The content of this structure is defined in chapter 10 Configuration specification.

)

None

See section [7.9](#page-21-2) for parameter checks.

*Parameters (in):* configPtr Pointer to selected configuration structure

J1939NM\_E\_INIT\_FAILED shall be reported as specified in [\[4\]](#page-6-2) by

*Description:* This function initializes the J1939 Network Management module.

*Service ID[hex]:* 0x01

*Parameters (out):* None *Return value:* None

⌋ (SRS\_J1939\_00030)

<span id="page-24-0"></span>SWS\_BSW\_00050.

**8.3.2 J1939Nm\_DeInit**

*Service ID[hex]:* 0x02

*Parameters (in):* None

*Parameters (out):* None *Return value:* None

⌋ (SRS\_J1939\_00031)

<span id="page-24-1"></span>See section [7.2.1](#page-12-3) for details.

**[SWS\_J1939Nm\_00033]** ⌈

*Service ID[hex]:* 0x03

*Parameters (in):* None

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

**8.3.3 J1939Nm\_GetVersionInfo**

*Service name:* J1939Nm\_GetVersionInfo

)

*Syntax:* void J1939Nm\_GetVersionInfo(

*Parameters (inout):*

**[SWS\_J1939Nm\_00032]** ⌈

*Service name:* J1939Nm\_DeInit

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Syntax:* void J1939Nm\_DeInit(

None

state.

)

void

See section [7.2.1](#page-12-3) for details.

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

25 of 55 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement - AUTOSAR confidential -

Std\_VersionInfoType\* versionInfo

*Description:* This function resets the J1939 Network Management module to the uninitialized

E\_NOT\_OK: Requesting of network has failed

E\_NOT\_OK: Releasing of network has failed

*Parameters (out):* versionInfo Pointer to where to store the version information of this module.

NetworkHandleType nmChannelHandle

*Parameters (inout):*

*Return value:* None

⌋ (SRS\_BSW\_00407)

None

<span id="page-25-0"></span>See section [7.9](#page-21-2) for parameter checks.

**8.3.4 J1939Nm\_NetworkRequest**

)

None

*Service name:* J1939Nm\_NetworkRequest

**[SWS\_J1939Nm\_00044]** ⌈

*Service ID[hex]:* 0x05

*Parameters (out):* None

⌋ (SRS\_J1939\_00036)

See section [7.3.1](#page-14-0) for details.

**[SWS\_J1939Nm\_00045]** ⌈

*Service ID[hex]:* 0x06

*Parameters (out):* None

⌋ (SRS\_J1939\_00036)

*Parameters (inout):*

**8.3.5 J1939Nm\_NetworkRelease**

*Service name:* J1939Nm\_NetworkRelease

)

None

*Sync/Async:* Asynchronous

*Parameters (inout):*

*Sync/Async:* Synchronous

*Description:* Returns the version information of this module.

See section 8.3.4 "Get Version Information" of [\[4\]](#page-6-2) for details.

*Syntax:* Std\_ReturnType J1939Nm\_NetworkRequest(

*Parameters (in):* nmChannelHandle Identification of the NM-channel

*Description:* Request the network, since ECU needs to communicate on the bus.

<span id="page-25-1"></span>See section [7.2.1](#page-12-3) for error handling and section [7.9](#page-21-2) for parameter checks.

*Syntax:* Std\_ReturnType J1939Nm\_NetworkRelease(

*Parameters (in):* nmChannelHandle Identification of the NM-channel

*Reentrancy:* Reentrant (but not for the same NM-Channel)

*Return value:* Std\_ReturnType E\_OK: No error

*Reentrancy:* Reentrant (but not for the same NM-Channel)

*Return value:* Std\_ReturnType E\_OK: No error

26 of 55 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement - AUTOSAR confidential -

*Description:* Release the network, since ECU doesn't have to communicate on the bus.

NetworkHandleType nmChannelHandle

See section [7.3.3](#page-16-1) for details.

**8.3.6 J1939Nm\_GetState**

**[SWS\_J1939Nm\_00052]** ⌈

*Service ID[hex]:* 0x0d

*Parameters (inout):*

⌋ ()

*Parameters (out):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Service name:* J1939Nm\_GetState

)

None

*Return value:* Std\_ReturnType E\_OK: No error

**8.3.7 J1939Nm\_GetBusOffDelay**

*Service name:* J1939Nm\_GetBusOffDelay

*Reentrancy:* Reentrant for different networks

None

)

*Syntax:* void J1939Nm\_GetBusOffDelay(

**[SWS\_J1939Nm\_00070]** ⌈

*Service ID[hex]:* 0x10

*Return value:* None

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous

*Syntax:* Std\_ReturnType J1939Nm\_GetState(

*Parameters (in):* NetworkHandle Identification of the NM-channel

to.

copied to.

*Description:* Returns the state and the mode of the network management.

<span id="page-26-1"></span>See section [7.2.1](#page-12-3) for error handling and section [7.9](#page-21-2) for parameter checks.

NetworkHandleType network, uint8\* delayCyclesPtr

*Parameters (in):* network CAN network where a BusOff occurred.

to L1/L2 after a BusOff occurred.

<span id="page-26-0"></span>See section [7.2.1](#page-12-3) for error handling and section [7.9](#page-21-2) for parameter checks.

NetworkHandleType NetworkHandle,

nmStatePtr Pointer where state of the network management shall be copied

nmModePtr Pointer where the mode of the network management shall be

E\_NOT\_OK: Getting of NM state has failed

Nm\_StateType\* nmStatePtr, Nm\_ModeType\* nmModePtr

27 of 55 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement - AUTOSAR confidential -

*Parameters (out):* delayCyclesPtr Number of CanSM base cycles to wait additionally to L1/L2 after

*Description:* This callout function returns the number of CanSM base cycles to wait additionally

a BusOff occurred.

E\_NOT\_OK: Passive startup of network management has

<span id="page-27-0"></span>See section [7.2.1](#page-12-3) for error handling and section [7.9](#page-21-2) for parameter checks.

NetworkHandleType nmChannelHandle

failed *Description:* Passive startup of the NM. It triggers the transition from Bus-Sleep Mode to the

This API is just a dummy to satisfy NM interface linkage. It shall always return

This is a list of functions provided for other modules. The function prototypes of the

Network Mode without requesting the network.

<span id="page-27-1"></span>See section [7.2.1](#page-12-3) for error handling and section [7.9](#page-21-2) for parameter checks.

<span id="page-27-2"></span>callback functions shall be provided in the file J1939Nm\_Cbk.h

PduIdType RxPduId,

RxPduId ID of the received PDU.

this PDU.

const PduInfoType\* PduInfoPtr

*Reentrancy:* Reentrant for different PduIds. Non reentrant for the same PduId.

*Syntax:* Std\_ReturnType J1939Nm\_PassiveStartUp(

*Parameters (in):* nmChannelHandle Identification of the NM-channel

Std\_ReturnType E\_OK: No error

*Reentrancy:* Reentrant (but not for the same NM-Channel)

**8.3.8 J1939Nm\_PassiveStartUp**

*Service name:* J1939Nm\_PassiveStartUp

None

**8.4 Call-back notifications**

**8.4.1 J1939Nm\_RxIndication**

*Service name:* J1939Nm\_RxIndication

)

None

*Syntax:* void J1939Nm\_RxIndication(

**[SWS\_J1939Nm\_00036]** ⌈

*Service ID[hex]:* 0x42

*Parameters (out):* None

*Parameters (in):*

*Parameters (inout):*

*Sync/Async:* Synchronous

)

**[SWS\_J1939Nm\_00054]** ⌈

*Service ID[hex]:* 0x0f

*Parameters (out):* None

*Parameters (inout):*

*Return value:*

E\_NOT\_OK.

⌋ ()

*Sync/Async:* Synchronous

28 of 55 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement - AUTOSAR confidential -

PduInfoPtr Contains the length (SduLength) of the received PDU, a pointer to a

buffer (SduDataPtr) containing the PDU, and the MetaData related to

*Description:* Indication of a received PDU from a lower layer communication interface module.

<span id="page-28-0"></span>See section [7.2.1](#page-12-3) for error handling and section [7.9](#page-21-2) for parameter checks.

*Return value:* None

See section [7.5](#page-17-0) for details.

**[SWS\_J1939Nm\_00037]** ⌈

*Service ID[hex]:* 0x40

*Parameters (out):* None *Return value:* None

See section [7.4](#page-16-2) for details.

**[SWS\_J1939Nm\_00043]** ⌈

*Service ID[hex]:* 0x47

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Parameters (in):*

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous

**8.4.2 J1939Nm\_TxConfirmation**

*Service name:* J1939Nm\_TxConfirmation

)

None

**8.4.3 J1939Nm\_RequestIndication**

)

*Service name:* J1939Nm\_RequestIndication

*Syntax:* void J1939Nm\_RequestIndication( uint8 node,

*Syntax:* void J1939Nm\_TxConfirmation(

PduIdType TxPduId, Std\_ReturnType result

*Reentrancy:* Reentrant for different PduIds. Non reentrant for the same PduId.

PDU, or the failure to transmit a PDU.

<span id="page-28-1"></span>See section [7.2.1](#page-12-3) for error handling and section [7.9](#page-21-2) for parameter checks.

NetworkHandleType channel,

uint32 requestedPgn,

uint8 sourceAddress, uint8 destAddress, uint8 priority

*Parameters (in):* node Node by which the request was received.

result E\_OK: The PDU was transmitted.

TxPduId ID of the PDU that has been transmitted.

*Description:* The lower layer communication interface module confirms the transmission of a

E\_NOT\_OK: Transmission of the PDU failed.

⌋ ()

29 of 55 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement - AUTOSAR confidential -

channel Channel on which the request was received.

const J1939Rm\_ExtIdInfoType\* extIdInfo,

requestedPgn PGN of the requested PG. extIdInfo Extended identifier bytes.

priority Priority of the Request PG.

*Description:* Indicates reception of a Request or Request2 PG.

*Parameters (inout):*

()

<span id="page-29-0"></span>checks.

⌋ ()

*Parameters (out):* None *Return value:* None

⌋ (SRS\_J1939\_00035)

See section [7.6](#page-18-0) for details.

**8.5 Scheduled functions**

**8.5.1 J1939Nm\_MainFunction**

*Service name:* J1939Nm\_MainFunction

)

*Syntax:* void J1939Nm\_MainFunction( void

**[SWS\_J1939Nm\_00038]** ⌈

*Service ID[hex]:* 0x04

None

sourceAddress Address of the node that sent the Request PG. destAddress Address of this node or 0xFF for broadcast.

[SWS\_J1939Nm\_00067] ⌈The J1939 Network Management module shall ignore the request indication when the 'sourceAddress' or the 'priority' are not in the valid range, or when 'node' is not one of the configured node IDs (see J1939NmNodeId), or when 'requestedPgn' is not the PGN of AC, or when 'destAddress' is not 0xFF or the address of the reported node. If DET reporting is enabled via J1939NmDevErrorDetect, the J1939 Network Management module shall report the corresponding development error: J1939NM\_E\_INVALID\_NODE for 'node', J1939NM\_E\_INVALID\_PGN for 'requestedPgn', J1939NM\_E\_INVALID\_ADDRESS for 'sourceAddress' or 'destAddress', and J1939NM\_E\_INVALID\_PRIO for 'priority'.⌋

See section [7.2.1](#page-12-3) for further error handling and section [7.9](#page-21-2) for further parameter

<span id="page-29-1"></span>This function is directly called by the Basic Software Scheduler (SchM).

purposes and timeout supervision.

30 of 55 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement - AUTOSAR confidential -

*Description:* Main function of the J1939 Network Management module. Used for scheduling

[SWS\_J1939Nm\_00039] ⌈The frequency of invocations of J1939Nm\_MainFunction is

determined by the configuration parameter J1939NmMainFunctionPeriod.⌋ ()

information to the Dem. BSW modules calling

Dem\_SetEventStatus can safely ignore the return value.

<span id="page-30-0"></span>**8.6 Expected Interfaces**

**8.6.1 Mandatory Interfaces**

**[SWS\_J1939Nm\_00040]** ⌈

**8.6.2 Optional Interfaces**

**[SWS\_J1939Nm\_00041]** ⌈

*API function Description*

**8.6.3 Configurable interfaces**

**[SWS\_J1939Nm\_00028]** ⌈

is not fixed because they are configurable.

)

<span id="page-30-4"></span>**8.6.3.1 <User\_AddressClaimedIndication>**

*Service name:* < User\_AddressClaimedIndication >

*Syntax:* void < User\_AddressClaimedIndication >(

uint8 sourceAddress, const uint8\* name

NetworkHandleType channel,

Det\_ReportError Service to report development errors.

*API function Description*

the module.

<span id="page-30-2"></span>⌋ ()

<span id="page-30-3"></span>⌋ ()

the module.

<span id="page-30-1"></span>In this section, all interfaces required from other modules are listed.

CanIf\_Transmit Requests transmission of a PDU.

This section defines all interfaces that are required to fulfill the core functionality of

BswM\_J1939Nm\_StateChangeNotification Notification of current J1939Nm state after state changes.

Dem\_SetEventStatus Called by SW-Cs or BSW modules to report monitor status

Nm\_BusSleepMode Notification that the network management has entered Bus-Sleep Mode. Nm\_NetworkMode Notification that the network management has entered Network Mode. Nm\_StateChangeNotification Notification that the state of the lower layer <BusNm> has changed.

This section defines all interfaces that are required to fulfill an optional functionality of

In this section, all interfaces are listed where the target function could be configured. The target function is usually a call-back function. The name of this kind of interfaces

31 of 55 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement - AUTOSAR confidential -

channel Channel on which the AC was received.

[SWS\_J1939Nm\_00059] ⌈The <User\_AddressClaimedIndication> function shall only

*Description:* Provides the content of received AddressClaimed (AC) PGs.

be available if J1939NmUserCallout is configured.⌋ ()

sourceAddress Address of the node that sent the AC or NULL address (0xFE).

name Pointer to the byte array containing the 64bit NAME.

*Service ID[hex]:* 0x20

*Parameters (out):* None *Return value:* None

See section [7.5](#page-17-0) for details.

*Parameters (in):*

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

None

32 of 55 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement - AUTOSAR confidential -

The following sequence diagrams shall give an impression of the way the J1939 Network Management module shall behave and interoperate with other BSW

The following diagram shows the interaction with CanIf when an AddressClaimed is

CanIf\_Transmit()

J1939Nm\_TxConfirmation()

CanIf\_Transmit()

J1939Nm\_TxConfirmation()

**Figure 3: Transmission of AddressClaimed PG**

The following diagram shows the interaction with CanIf when an AddressClaimed is

<span id="page-32-1"></span>modules. They are not complete and not binding for the implementation.

<span id="page-32-0"></span>**9 Sequence diagrams**

transmitted.

«module» J1939Nm

opt AddressClaimed Pending

<span id="page-32-2"></span>**9.2 Reception of AddressClaimed**

opt Tx Pdu State

[idle]

[true]

received.

**9.1 Transmission of AddressClaimed**

33 of 55 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement - AUTOSAR confidential -

AUTOSAR CP Release 4.3.1

«module» CanIf

J1939Nm AC Transmission

J1939Nm\_RxIndication()

J1939Nm AC Transmission

J1939Nm\_RxIndication()

**Figure 4: Reception of AddressClaimed PG**

The following diagram shows the interaction with J1939Rm and CanIf when a

«module» J1939Nm

ref

ref

J1939Nm AC Transmission

J1939Nm AC Transmission

«module» J1939Nm

ref

ref

«module» J1939Rm

[Claiming || NormalOperation]

alt NM State

[AcLost]

[higher]

[lower]

alt Priority of Received AddressClaimed

<span id="page-33-0"></span>**9.3 Request for AddressClaimed**

request for AddressClaimed is handled.

J1939Nm\_RequestIndication()

J1939Nm\_RequestIndication()

34 of 55 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement - AUTOSAR confidential -

**Figure 5: Request for the AddressClaimed PG**

AUTOSAR CP Release 4.3.1

AddressClaimed

CannotClaimAddress

«module» CanIf

«module» CanIf

CannotClaimAddress

AddressClaimed

<span id="page-34-0"></span>**10 Configuration specification**

the SWS BSW General [\[4\].](#page-6-2)

<span id="page-34-1"></span>module.

chapters [7](#page-12-0) and [8.](#page-23-0)

J1939Nm:

Network Management module.

In general, this chapter defines configuration parameters and their clustering into

parameters, refer to the chapter 10.1 "Introduction to configuration specification" in

Section [10.1](#page-34-1) specifies the structure (containers) and the parameters of the J1939

Section [10.2](#page-53-0) gives hints on how to configure the NM interface to support J1939Nm.

The following sections summarize all configuration parameters of the J1939 Network

The following pictures show an overview of the configuration parameters available for

Management module. The detailed meaning of the parameters is described in

Section [10.3](#page-54-0) specifies published information of the J1939 Network Management

**10.1Containers and configuration parameters**

containers. For general information about the definition of containers and

35 of 55 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement - AUTOSAR confidential -

+parameter

+parameter

J1939NmDevErrorDetect : EcucBooleanParamDef defaultValue = false

> max = INF min = 0 defaultValue = 0.01

min = 0 max = INF defaultValue = 0.02 lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

+subContainer

+parameter

+parameter

+parameter

+parameter

+parameter

+subContainer

**Figure 6: Configuration container J1939Nm**

J1939NmGatewaySupport : EcucBooleanParamDef

J1939NmMainFunctionPeriod : EcucFloatParamDef

J1939NmBusOffDelayTickPeriod : EcucFloatParamDef

> J1939NmChannel : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

J1939NmNode : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

J1939NmSharedAddressSpace : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+reference +subContainer

J1939NmExternalNode : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

J1939NmVersionInfoApi : EcucBooleanParamDef defaultValue = false

J1939Nm :EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

J1939NmGeneral : EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

> J1939NmConfigSet : EcucParamConfContainerDef

+container

+container

36 of 55 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement - AUTOSAR confidential -

AUTOSAR CP Release 4.3.1

J1939NmUserCallout : EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = 1

+destination

J1939NmUserCalloutHeaderFile : EcucStringParamDef lowerMultiplicity = 0 upperMultiplicity = 1

> J1939NmSharedChannelRef : EcucReferenceDef lowerMultiplicity = 2 upperMultiplicity = \*

ComMChannel : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 256 *(from ComM)*

+destination

+destination

J1939NmTxPduId : EcucIntegerParamDef

J1939NmTxPduRef : EcucReferenceDef

J1939NmRxPduRef : EcucReferenceDef

> min = 0 max = 65535 symbolicNameValue = true

+reference

J1939NmRxPduId : EcucIntegerParamDef

> J1939NM\_E\_ADDRESS\_LOST : EcucSymbolicNameReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

J1939NmNodeRef : EcucReferenceDef

+reference +destination

min = 0 max = 65535 symbolicNameValue = true

+parameter

+reference

+reference

+parameter

**Figure 7: Configuration container J1939NmChannel**

+destination

J1939NmChannel : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

J1939NmComMNetworkHandleRef : EcucSymbolicNameReferenceDef

J1939NmTxPdu : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+subContainer

+reference

+subContainer

+parameter

+subContainer

J1939NmRxPdu : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

J1939NmChannelUsesAddressArbitration : EcucBooleanParamDef defaultValue = True lowerMultiplicity = 1 upperMultiplicity = 1

J1939NmNodeSpecificDemEventParameterRefs : EcucParamConfContainerDef

lowerMultiplicity = 0 upperMultiplicity = \*

37 of 55 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement - AUTOSAR confidential -

AUTOSAR CP Release 4.3.1

Pdu :EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

*(from EcucPdu)*

+destination

DemEventParameter : EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 1 *(from Dem)*

J1939NmNode : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

J1939NmChannel : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

> J1939NmNodeId : EcucIntegerParamDef

symbolicNameValue = true

min = 0 max = 255

J1939NmNode : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

38 of 55 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement - AUTOSAR confidential -

J1939NmNodePreferredAddress : EcucIntegerParamDef

J1939NmNodeChannelRef : EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = \*

J1939NmNodeStartUpDelay : EcucBooleanParamDef defaultValue = True

J1939NmNodeNameVehicleSystem : EcucIntegerParamDef

EcucIntegerParamDef

EcucIntegerParamDef

EcucIntegerParamDef

**Figure 8: Configuration container J1939NmNode**

max = 15 J1939NmNodeNameFunction :

J1939NmNodeNameECUInstance : max = 31

max = 2047 J1939NmNodeNameIdentityNumber :

min = 0 max = 253

min = 0

min = 0

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+reference

min = 0

min = 0 max = 2097151 AUTOSAR CP Release 4.3.1

J1939NmNodeNameArbitraryAddressCapable : EcucBooleanParamDef

EcucIntegerParamDef

EcucIntegerParamDef

EcucIntegerParamDef

J1939NmNodeNameIndustryGroup : EcucIntegerParamDef

> min = 0 max = 7

min = 0

min = 0

min = 0

max = 127 J1939NmNodeNameVehicleSystemInstance :

max = 255 J1939NmNodeNameFunctionInstance :

+parameter

+parameter

+parameter

+parameter

+parameter

+destination

max = 7 J1939NmNodeNameManufacturerCode :

+parameter

max = 7 J1939NmExternalNodeNameFunction :

+parameter

+parameter

J1939NmExternalNodeNameFunctionInstance : max = 255

max = 2097151 J1939NmExternalNodeNameIndustryGroup :

J1939NmExternalNodeId : EcucIntegerParamDef

J1939NmExternalNodeNameECUInstance : EcucIntegerParamDef

EcucIntegerParamDef

EcucIntegerParamDef

J1939NmExternalNodeNameVehicleSystem : EcucIntegerParamDef

J1939NmExternalNodeNameVehicleSystemInstance : EcucIntegerParamDef

J1939NmExternalNodeGatewayedChannelRef : EcucReferenceDef

+reference +destination

J1939NmExternalNodeChannelRef : EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = \*

> lowerMultiplicity = 0 upperMultiplicity = \*

**Figure 9: Configuration container J1939NmExternalNode**

min = 0 max = 65535 symbolicNameValue = true

min = 0

min = 0 max = 31

min = 0 max = 7

> min = 0 max = 127

min = 0 max = 15

+parameter

+reference

*SWS Item* **ECUC\_J1939Nm\_00028 :** 

*Module Name J1939Nm*

+parameter

+parameter

+parameter

+parameter

+parameter

J1939NmExternalNode : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

<span id="page-38-0"></span>**10.1.1 J1939Nm**

39 of 55 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement - AUTOSAR confidential -

*Module Description* Configuration of the J1939 Network Management module.

AUTOSAR CP Release 4.3.1

J1939NmExternalNodeNameArbitraryAddressCapable : EcucBooleanParamDef

EcucIntegerParamDef

J1939NmExternalNodeNameIdentityNumber : EcucIntegerParamDef

J1939NmExternalNodeNameManufacturerCode : EcucIntegerParamDef

J1939NmExternalNodePreferredAddress : EcucIntegerParamDef

> J1939NmChannel : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+destination

min = 0

min = 0

min = 0 max = 2047

> min = 0 max = 253

+parameter

+parameter

+parameter

containers of the AUTOSAR J1939Nm module.

address claims. This parameter must be synchronized with the main

*Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Supported Config Variants* VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

J1939NmConfigSet 1 This container contains the configuration parameters and sub

J1939NmGeneral 1 Contains the general configuration parameters of the module.

*Description* Contains the general configuration parameters of the module.

*Description* Duration of ticks that are used to time BusOff delays after conflicting

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Switches the development error detection and notification on or off.

 true: detection and notification is enabled. false: detection and notification is disabled.

function period of the CAN State Manager.

*Post-Build Variant Support* true

*Container Name Multiplicity Scope / Dependency* 

*SWS Item* **ECUC\_J1939Nm\_00001 :** 

*SWS Item* **ECUC\_J1939Nm\_00034 :**  *Name* J1939NmBusOffDelayTickPeriod

*Container Name* J1939NmGeneral

*Parent Container* J1939NmGeneral

*Type* EcucFloatParamDef

*Included Containers* 

<span id="page-39-0"></span>**10.1.2 J1939NmGeneral**

*Configuration Parameters* 

*Multiplicity* 0..1

*Post-Build Variant* 

*Class* 

*Range* ]0 .. INF[ *Default value* 0.02

*Scope / Dependency* scope: local

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Parent Container* J1939NmGeneral

*Type* EcucBooleanParamDef

*Value Configuration Class Pre-compile time* X All Variants

*SWS Item* **ECUC\_J1939Nm\_00003 :**  *Name* J1939NmDevErrorDetect

*Multiplicity* false *Post-Build Variant Value* false

*Multiplicity Configuration* 

40 of 55 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement - AUTOSAR confidential -

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Pre-processor switch for enabling the <User\_AddressClaimedIndication> and defining the name of the callout function.

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Description* Enables/disables support for claiming the addresses of routed messages.

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Parent Container* J1939NmGeneral

*Type* EcucFloatParamDef

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Range* ]0 .. INF[ *Default value* 0.01 *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* --

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_J1939Nm\_00033 :**  *Name* J1939NmUserCalloutHeaderFile

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*Parent Container* J1939NmGeneral

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_J1939Nm\_00004 :**  *Name* J1939NmMainFunctionPeriod

*SWS Item* **ECUC\_J1939Nm\_00032 :**  *Name* J1939NmUserCallout *Parent Container* J1939NmGeneral

*Type* EcucFunctionNameDef

*Value Configuration Class Pre-compile time* X All Variants

*Description* Call cycle in seconds of J1939Nm\_MainFunction.

*SWS Item* **ECUC\_J1939Nm\_00036 :**  *Name* J1939NmGatewaySupport

41 of 55 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement - AUTOSAR confidential -

*Description* Header file which is included by J1939Nm when J1939NmUserCallout is

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Pre-processor switch for enabling version info API support.

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

enabled. This header file must provide the prototype of the

<User\_AddressClaimedIndication> defined in J1939NmUserCallout.

*Parent Container* J1939NmGeneral

*Type* EcucStringParamDef

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* --

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_J1939Nm\_00002 :**  *Name* J1939NmVersionInfoApi *Parent Container* J1939NmGeneral

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_J1939Nm\_00027 :**  *Container Name* J1939NmConfigSet

*Container Name Multiplicity Scope / Dependency* 

*Multiplicity Configuration* 

*Multiplicity* 1

*No Included Containers* 

<span id="page-41-0"></span>**10.1.3 J1939NmConfigSet**

*Configuration Parameters* 

J1939NmExternalNode 0..\*

*Included Containers* 

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Post-Build Variant* 

*Class* 

42 of 55 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement - AUTOSAR confidential -

J1939NmNode 1..\* Logical node representing one function handled by J1939Nm.

*Description* This container contains the configuration parameters and sub containers of

Logical node implemented in another ECU. Configures potential communication partners. If this container is connected to more than one channel, the external ECU is

linked to the local ECU by each of these channels.

the AUTOSAR J1939Nm module.

J1939NmChannel 1..\* Physical CAN channel handled by J1939Nm.

Set of J1939NmChannels that share a common address space. Address claims will be routed between these

J1939NmSharedAddressSpac

*Post-Build Variant* 

*Post-Build Variant* 

*Class* 

*Class* 

*Multiplicity* true

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 2..\*

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_J1939Nm\_00005 :** 

*SWS Item* **ECUC\_J1939Nm\_00035 :** 

*Description* Physical CAN channel handled by J1939Nm.

*Name* J1939NmChannelUsesAddressArbitration

*Container Name* J1939NmChannel

*No Included Containers* 

<span id="page-42-1"></span>**10.1.5 J1939NmChannel**

*Multiplicity* true

*Multiplicity Configuration* 

*Configuration Parameters* 

*Post-Build Variant* 

*Class* 

<span id="page-42-0"></span>**10.1.4 J1939NmSharedAddressSpace**

*SWS Item* **ECUC\_J1939Nm\_00037 :**  *Container Name* J1939NmSharedAddressSpace

*SWS Item* **ECUC\_J1939Nm\_00038 :**  *Name* J1939NmSharedChannelRef *Parent Container* J1939NmSharedAddressSpace

*Type* Reference to [ J1939NmChannel ]

0..\*

channels.

*Description* Set of J1939NmChannels that share a common address space. Address claims will be routed between these channels.

*Description* Reference to a channel that belongs to the shared address space.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

e

43 of 55 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement - AUTOSAR confidential -

claim, and whether they react to contending address claims of other

True: The initial address claim is sent, and the node reacts to address

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Description* Reference to the channel defined by the ComMChannel providing access to the unique channel index ComMChannelId.

0..\*

False: The node only sends an address claim upon request, and does not

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

references.

CAN\_ID\_32.

CAN\_ID\_32.

Container for the references to

DemEventParameter elements related to one J1939NmNode which shall be invoked using the API Dem\_SetEventStatus in case

Contains the configuration of the PDU used to receive the AddressClaimed PG. This PDU consumes a meta data item of type

Contains the configuration of the PDU used to transmit the AddressClaimed PG. This PDU produces a meta data item of type

the corresponding error occurs. The EventId is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can be extended by vendor-specific error

*Description* Defines whether the nodes attached to this channel use an initial address

*Parent Container* J1939NmChannel

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_J1939Nm\_00008 :** 

*Name* J1939NmComMNetworkHandleRef

*Type* Symbolic name reference to [ ComMChannel ]

*Multiplicity* 1

*Multiplicity* 1

*Included Containers* 

s

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

J1939NmNodeSpecificDemEventParameterRef

J1939NmRxPdu 1

J1939NmTxPdu 1

*Default value* true *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Parent Container* J1939NmChannel

nodes.

claims of other nodes.

react to other address claims.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Container Name Multiplicity Scope / Dependency* 

44 of 55 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement - AUTOSAR confidential -

Contains the configuration of the PDU used to transmit the

AddressClaimed PG. This PDU produces a meta data item of type

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

<span id="page-44-0"></span>**10.1.6 J1939NmTxPdu**

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*No Included Containers* 

<span id="page-44-1"></span>**10.1.7 J1939NmRxPdu**

*Configuration Parameters* 

*Multiplicity* 1

*Range* 0 .. 65535

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Range* 0 .. 65535

*Scope / Dependency* scope: ECU

*Description* 

*SWS Item* **ECUC\_J1939Nm\_00009 :** 

*SWS Item* **ECUC\_J1939Nm\_00011 :** 

*SWS Item* **ECUC\_J1939Nm\_00012 :** 

*SWS Item* **ECUC\_J1939Nm\_00010 :** 

*SWS Item* **ECUC\_J1939Nm\_00014 :** 

*Container Name* J1939NmRxPdu

*Name* J1939NmRxPduId *Parent Container* J1939NmRxPdu

*Name* J1939NmTxPduRef *Parent Container* J1939NmTxPdu

*Type* Reference to [ Pdu ]

CAN\_ID\_32.

*Description* The PDU identifier used for TxConfirmation from CanIf.

*Value Configuration Class Pre-compile time* X All Variants

*Description* Reference to the Pdu object representing the PDU.

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Container Name* J1939NmTxPdu

*Name* J1939NmTxPduId *Parent Container* J1939NmTxPdu

45 of 55 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement - AUTOSAR confidential -

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Description* The PDU identifier used for RxIndication from CanIf.

*Description* Contains the configuration of the PDU used to receive the AddressClaimed

PG. This PDU consumes a meta data item of type CAN\_ID\_32.

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

Container for the references to DemEventParameter elements related to

Dem\_SetEventStatus in case the corresponding error occurs. The EventId is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can be

one J1939NmNode which shall be invoked using the API

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

extended by vendor-specific error references.

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*No Included Containers* 

*Description* 

*Class* 

*Post-Build Variant* 

*Multiplicity* true

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 1

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_J1939Nm\_00013 :** 

*Name* J1939NmRxPduRef *Parent Container* J1939NmRxPdu

*Type* Reference to [ Pdu ]

*Value Configuration Class Pre-compile time* X All Variants

*Description* Reference to the Pdu object representing the PDU.

<span id="page-45-0"></span>**10.1.8 J1939NmNodeSpecificDemEventParameterRefs**

*Container Name* J1939NmNodeSpecificDemEventParameterRefs

*Parent Container* J1939NmNodeSpecificDemEventParameterRefs

*Type* Symbolic name reference to [ DemEventParameter ]

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*SWS Item* **ECUC\_J1939Nm\_00006 :** 

*SWS Item* **ECUC\_J1939Nm\_00007 :**  *Name* J1939NM\_E\_ADDRESS\_LOST

*SWS Item* **ECUC\_J1939Nm\_00053 :** 

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

46 of 55 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement - AUTOSAR confidential -

*Description* Reference to the DemEventParameter which shall be issued when the ECU failed to claim one of its addresses.

*Name* J1939NmNodeRef

*Multiplicity* 1

*No Included Containers* 

<span id="page-46-0"></span>**10.1.9 J1939NmNode**

*Multiplicity* true

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 1

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Parent Container* J1939NmNode

*Scope / Dependency* scope: local

*Post-Build Variant* 

*Class* 

*Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Description* Reference to J1939NmNode.

*Type* Reference to [ J1939NmNode ]

*SWS Item* **ECUC\_J1939Nm\_00015 :** 

*SWS Item* **ECUC\_J1939Nm\_00030 :** 

*Description* Unique identifier of this node.

*SWS Item* **ECUC\_J1939Nm\_00018 :** 

*Type* EcucBooleanParamDef

*Value Configuration Class Pre-compile time* X All Variants

*Name* J1939NmNodeNameArbitraryAddressCapable

*Value Configuration Class Pre-compile time* X All Variants

*Name* J1939NmNodeId *Parent Container* J1939NmNode

*Container Name* J1939NmNode

*Parent Container* J1939NmNodeSpecificDemEventParameterRefs

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Logical node representing one function handled by J1939Nm.

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Link time* -- *Post-build time* --

*Description* Arbitrary Address Capable field of the NAME of this node.

*Link time* -- *Post-build time* --

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

47 of 55 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement - AUTOSAR confidential -

*SWS Item* **ECUC\_J1939Nm\_00024 :** 

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_J1939Nm\_00022 :**  *Name* J1939NmNodeNameFunction

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_J1939Nm\_00023 :** 

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_J1939Nm\_00026 :** 

*Type* EcucIntegerParamDef

*Name* J1939NmNodeNameIdentityNumber

*Description* Identity Number field of the NAME of this node.

*Name* J1939NmNodeNameFunctionInstance

*Description* Function Instance field of the NAME of this node.

*Description* Function field of the NAME of this node.

*Parent Container* J1939NmNode

*Multiplicity* 1

*Multiplicity* 1

*Multiplicity* 1

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Range* 0 .. 31 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Parent Container* J1939NmNode

*Range* 0 .. 2097151

*Scope / Dependency* scope: local

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Parent Container* J1939NmNode

*Range* 0 .. 7 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Parent Container* J1939NmNode

*Name* J1939NmNodeNameECUInstance

*Description* ECU Instance field of the NAME of this node.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

48 of 55 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement - AUTOSAR confidential -

*SWS Item* **ECUC\_J1939Nm\_00019 :** 

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_J1939Nm\_00025 :** 

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_J1939Nm\_00021 :** 

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_J1939Nm\_00020 :** 

*Type* EcucIntegerParamDef

*Name* J1939NmNodeNameVehicleSystem

*Description* Vehicle System field of the NAME of this node.

*Name* J1939NmNodeNameVehicleSystemInstance

*Description* Vehicle System Instance field of the NAME of this node.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Name* J1939NmNodeNameManufacturerCode

*Description* Manufacturer Code field of the NAME of this node.

*Parent Container* J1939NmNode

*Multiplicity* 1

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Multiplicity* 1

*Range* 0 .. 15 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Range* 0 .. 127 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Parent Container* J1939NmNode

*Range* 0 .. 2047

*Scope / Dependency* scope: local

*Parent Container* J1939NmNode

*Range* 0 .. 7 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Parent Container* J1939NmNode

*Name* J1939NmNodeNameIndustryGroup

*Description* Industry Group field of the NAME of this node.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

49 of 55 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement - AUTOSAR confidential -

*SWS Item* **ECUC\_J1939Nm\_00016 :**  *Name* J1939NmNodePreferredAddress

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_J1939Nm\_00017 :**  *Name* J1939NmNodeStartUpDelay

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_J1939Nm\_00029 :**  *Name* J1939NmNodeChannelRef

*Type* Reference to [ J1939NmChannel ]

248..253.

*Value Configuration Class Pre-compile time* X All Variants

*Description* Reference to the channels this node has access to.

*Link time* -- *Post-build time* --

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Source address of this node used for address claiming.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* If enabled, the node will start communication after a delay of 250ms after

communication immediately at network start-up.

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

transmission of the initial AddressClaimed, depending on the configured

Please note: According to J1939/81, the 250ms delay is not required for single address CAs with desired source addresses in the ranges 0..127 or

J1939NmNodePreferredAddress. If disabled, the node will start

*Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Parent Container* J1939NmNode

*Multiplicity* 1

*Multiplicity* 1

*Default value* true *Post-Build Variant Value* false

*Multiplicity* 1..\*

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity Configuration* 

*No Included Containers* 

*Post-Build Variant* 

*Class* 

*Scope / Dependency* scope: local

*Parent Container* J1939NmNode

*Range* 0 .. 253 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: ECU

*Parent Container* J1939NmNode

50 of 55 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement - AUTOSAR confidential -

Logical node implemented in another ECU. Configures potential

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Link time* -- *Post-build time* --

*Description* Arbitrary Address Capable field of the NAME of this external node.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Name* J1939NmExternalNodeNameArbitraryAddressCapable

communication partners. If this container is connected to more than one channel, the external ECU is linked to the local ECU by each of these

<span id="page-50-0"></span>**10.1.10 J1939NmExternalNode**

*Description* 

*Class* 

*Post-Build Variant* 

*Multiplicity* false

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Range* 0 .. 7 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Range* 0 .. 65535

*Scope / Dependency* scope: ECU

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_J1939Nm\_00039 :**  *Container Name* J1939NmExternalNode

*SWS Item* **ECUC\_J1939Nm\_00040 :**  *Name* J1939NmExternalNodeId *Parent Container* J1939NmExternalNode

*SWS Item* **ECUC\_J1939Nm\_00041 :** 

*Parent Container* J1939NmExternalNode

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_J1939Nm\_00042 :** 

*Parent Container* J1939NmExternalNode

*Type* EcucIntegerParamDef

*Name* J1939NmExternalNodeNameECUInstance

*Description* ECU Instance field of the NAME of this external node.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

channels.

*Description* Unique identifier of this external node.

*Value Configuration Class Pre-compile time* X All Variants

51 of 55 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement - AUTOSAR confidential -

*SWS Item* **ECUC\_J1939Nm\_00043 :** 

*Parent Container* J1939NmExternalNode

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_J1939Nm\_00044 :** 

*Parent Container* J1939NmExternalNode

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_J1939Nm\_00045 :** 

*Parent Container* J1939NmExternalNode

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_J1939Nm\_00046 :** 

*Parent Container* J1939NmExternalNode

*Type* EcucIntegerParamDef

*Multiplicity* 1

*Multiplicity* 1

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Range* 0 .. 7 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Range* 0 .. 31 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Range* 0 .. 2097151

*Scope / Dependency* scope: local

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Name* J1939NmExternalNodeNameFunction

*Description* Function field of the NAME of this external node.

*Name* J1939NmExternalNodeNameFunctionInstance

*Name* J1939NmExternalNodeNameIdentityNumber

*Name* J1939NmExternalNodeNameIndustryGroup

*Description* Industry Group field of the NAME of this external node.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Identity Number field of the NAME of this external node.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Function Instance field of the NAME of this external node.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

52 of 55 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement - AUTOSAR confidential -

*SWS Item* **ECUC\_J1939Nm\_00047 :** 

*Parent Container* J1939NmExternalNode

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_J1939Nm\_00048 :** 

*Parent Container* J1939NmExternalNode

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_J1939Nm\_00050 :** 

*Parent Container* J1939NmExternalNode

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_J1939Nm\_00049 :** 

*Parent Container* J1939NmExternalNode

*Type* EcucIntegerParamDef

*Name* J1939NmExternalNodePreferredAddress

*Description* Source address of this external node.

*Name* J1939NmExternalNodeNameVehicleSystem

*Description* Vehicle System field of the NAME of this external node.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Vehicle System Instance field of the NAME of this external node.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Name* J1939NmExternalNodeNameVehicleSystemInstance

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Multiplicity* 1

*Multiplicity* 1

*Range* 0 .. 253 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: ECU

*Range* 0 .. 15 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Range* 0 .. 127 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Range* 0 .. 2047

*Scope / Dependency* scope: local

*Name* J1939NmExternalNodeNameManufacturerCode

*Description* Manufacturer Code field of the NAME of this external node.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

53 of 55 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement - AUTOSAR confidential -

*SWS Item* **ECUC\_J1939Nm\_00051 :** 

*Parent Container* J1939NmExternalNode

*Multiplicity* 1..\*

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Multiplicity* 0..\*

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

<span id="page-53-0"></span>**10.2Configuration of NM Interface**

NmActiveCoordinator: False

 NmChannelSleepMaster: True NmComControlEnabled: False

configuration in the NM Interface to be operational:

NmBusSynchronizationEnabled: False

 NmCoordClusterIndex: <undefined> NmCoordinatorSyncSupport: False NmNodeDetectionEnabled: False

*No Included Containers* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_J1939Nm\_00052 :** 

*Type* Reference to [ J1939NmChannel ]

*Parent Container* J1939NmExternalNode

*Name* J1939NmExternalNodeGatewayedChannelRef

*Post-Build Variant* 

*Class* 

*Name* J1939NmExternalNodeChannelRef

to.

*Type* Reference to [ J1939NmChannel ]

*Description* Reference to the channels of the local ECU this external node has access

*Description* Reference to the channels on which messages to/from this external node

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

replicated on these channels.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

shall be gatewayed. The address claim from the external node will be

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

54 of 55 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement - AUTOSAR confidential -

The J1939 Network Management module relies on the following channel

NmNodeIdEnabled: False

<span id="page-54-0"></span>**10.3Published Information**

General [\[4\].](#page-6-2)

 NmPassiveModeEnabled: False NmRemoteSleepIndEnabled: False

 NmSynchronizingNetwork: False NmUserDataEnabled: False

NmStateReportSignalRef: <undefined>

 NmShutdownDelayTimer: 0.0 NmStateReportEnabled: False

55 of 55 Document ID 612: AUTOSAR\_SWS\_SAEJ1939NetworkManagement - AUTOSAR confidential -

For details, refer to the chapter 10.3 "Published Information" in the SWS BSW