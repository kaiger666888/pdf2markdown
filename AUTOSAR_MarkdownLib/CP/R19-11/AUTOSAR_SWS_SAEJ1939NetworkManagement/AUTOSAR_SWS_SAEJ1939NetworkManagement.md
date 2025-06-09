Management for SAE J1939

 Clarification of AC transmission Constraint regarding detection of

Changed Document Status from

Harmonized J1939NM\_E\_UNINIT

Removed multiple configuration

 Address coordination for gateways Improved handling of meta data Reliable TxConfirmation replaces

Changed header file structure

address conflicts

Final to published

Fixed include hierarchy

 SetEventStatus replaces ReportErrorStatus

address claiming

production error

General

Support for networks without

 Fixed state notifications to BswM Introduction of further error classes

Enhanced description of extended

J1939NM\_E\_ADDRESS\_LOST Fixed usage of 'const' in NM APIs

Harmonized with SWS BSW

container

timeout

1 of 57 Document ID 612:AUTOSAR\_SWS\_SAEJ1939NetworkManagement - AUTOSAR confidential -

**Document Change History**

**Document Title** Specification of Network

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

2019-11-28 R19-11 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 612

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

Fixed state diagram

Initial Release

Introduction of random delays

Removed configurable dummy APIs

 Additional development errors for function parameter checks Removed change documentation

**Document Change History**

**Date Release Changed by Change Description**

Release Management

Release Management

Administration

2014-03-31 4.1.3 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2 of 57 Document ID 612:AUTOSAR\_SWS\_SAEJ1939NetworkManagement - AUTOSAR confidential -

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

3 of 57 Document ID 612:AUTOSAR\_SWS\_SAEJ1939NetworkManagement - AUTOSAR confidential -

<span id="page-5-0"></span>**1 Introduction and functional overview**

unique address to each ECU.

J1939 Request Manager).

<span id="page-5-1"></span>AUTOSAR Basic Software module J1939 Network Management.

**1.1 Network Management according to SAE J1939**

<span id="page-5-2"></span>address). The AddressClaimed PG must also be sent upon request.

does not send any messages during startup or after address loss.

**1.2 J1939 Network Management BSW Module**

This specification specifies the functionality, API and the configuration of the

In contrast to other AUTOSAR network management approaches, the task of J1939 network management is not to handle sleep and wake-up of ECUs, but to assign a

This is achieved by sending the AddressClaimed (AC, 0x0EE00) parameter group (PG) at start-up, which announces the desired address. If another ECU claims the same address, and has higher priority, the ECU has to go silent after sending the CannotClaimAddress parameter group (AC with null address 0xFE as source

The J1939 Network Management module (J1939Nm) handles received and transmitted AddressClaimed (AC) PGs. It supports transmission of AC on start-up, after a contending AC received from another node, and on request (triggered by the

Besides this, the J1939 Network Management module also ensures that the ECU

6 of 57 Document ID 612:AUTOSAR\_SWS\_SAEJ1939NetworkManagement - AUTOSAR confidential -

<span id="page-6-0"></span>**2 Acronyms and abbreviations**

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

7 of 57 Document ID 612:AUTOSAR\_SWS\_SAEJ1939NetworkManagement - AUTOSAR confidential -

<span id="page-7-0"></span>**3 Related documentation**

[1] List of Basic Software Modules AUTOSAR\_TR\_BSWModuleList.pdf

[2] Layered Software Architecture

AUTOSAR\_SRS\_BSWGeneral.pdf

AUTOSAR\_SWS\_BSWGeneral.pdf

AUTOSAR\_SRS\_J1939.pdf

AUTOSAR\_SRS\_J1939.pdf

[8] System Template

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

[3] General Requirements on Basic Software Modules

<span id="page-7-2"></span>[4] General Specification of Basic Software Modules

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

<span id="page-7-1"></span>**3.1 Input documents**

8 of 57 Document ID 612:AUTOSAR\_SWS\_SAEJ1939NetworkManagement - AUTOSAR confidential -

[16] Specification of ECU Configuration AUTOSAR\_TPS\_ECUConfiguration.pdf

[17] Specification of Memory Mapping AUTOSAR\_SWS\_MemoryMapping.pdf

<span id="page-8-0"></span>**3.2 Related standards and norms**

**3.3 Related specification**

<span id="page-8-2"></span><span id="page-8-1"></span>[18] J1939-81 JUN2011, Network Management

required specification for SAE J1939 Transport Layer.

9 of 57 Document ID 612:AUTOSAR\_SWS\_SAEJ1939NetworkManagement - AUTOSAR confidential -

AUTOSAR provides a General Specification on Basic Software modules [\[4\]](#page-7-2) (SWS BSW General), which is also valid for the SAE J1939 Network Management module.

Thus, the specification SWS BSW General shall be considered as additional and

The J1939 Network Management module does not support all features defined in

J1939 is developed by the SAE as a standard for heavy-duty on-highway, farming,

and construction vehicles. It is not applicable to passenger cars or light trucks.

 Changing the NAME of a node using the Name Management protocol. Detection of address violations by messages other than AddressClaimed.

Changing the address of a node after reception of CommandedAddress or

<span id="page-9-0"></span>**4 Constraints and assumptions**

after an address loss.

<span id="page-9-2"></span>**4.2 Applicability to car domains**

<span id="page-9-1"></span>**4.1 Limitations**

[\[18\],](#page-8-2) especially:

10 of 57 Document ID 612:AUTOSAR\_SWS\_SAEJ1939NetworkManagement - AUTOSAR confidential -

The J1939 Network Management module (J1939Nm) has interfaces towards the CAN Interface (CanIf), the J1939 Request Manager (J1939Rm), the Network Management Interface (Nm), the Diagnostic Event Manager (DEM), and the Default

The J1939 Network Management module includes header files of the CAN Interface, the Network Management Interface, the J1939 Request Manager, the Diagnostic

For details, refer to the section 5.1.6 "Code file structure" of the SWS BSW General

For details, refer to the section 5.1.7 "Header file structure" of the SWS BSW General

<span id="page-10-0"></span>**5 Dependencies to other modules**

<span id="page-10-1"></span>Event Manager, and the Default Error Tracer.

Error Tracer (DET).

**5.1 File structure**

<span id="page-10-3"></span>[\[4\].](#page-7-2)

[\[4\].](#page-7-2)

<span id="page-10-2"></span>**5.1.1 Code file structure**

**5.1.2 Header file structure**

11 of 57 Document ID 612:AUTOSAR\_SWS\_SAEJ1939NetworkManagement - AUTOSAR confidential -

SWS\_J1939Nm\_00002, SWS\_J1939Nm\_00007,

SWS\_J1939Nm\_00003, SWS\_J1939Nm\_00032

SWS\_J1939Nm\_00009, SWS\_J1939Nm\_00016, SWS\_J1939Nm\_00017, SWS\_J1939Nm\_00019,

SWS\_J1939Nm\_00014, SWS\_J1939Nm\_00016, SWS\_J1939Nm\_00017, SWS\_J1939Nm\_00018, SWS\_J1939Nm\_00019, SWS\_J1939Nm\_00020, SWS\_J1939Nm\_00021, SWS\_J1939Nm\_00062

SWS\_J1939Nm\_00016, SWS\_J1939Nm\_00017, SWS\_J1939Nm\_00018, SWS\_J1939Nm\_00019, SWS\_J1939Nm\_00022, SWS\_J1939Nm\_00023, SWS\_J1939Nm\_00043, SWS\_J1939Nm\_00062

SWS\_J1939Nm\_00010, SWS\_J1939Nm\_00011, SWS\_J1939Nm\_00015, SWS\_J1939Nm\_00021, SWS\_J1939Nm\_00044, SWS\_J1939Nm\_00045, SWS\_J1939Nm\_00063, SWS\_J1939Nm\_00064, SWS\_J1939Nm\_00065, SWS\_J1939Nm\_00066

SWS\_J1939Nm\_00010, SWS\_J1939Nm\_00013, SWS\_J1939Nm\_00061, SWS\_J1939Nm\_00063

SWS\_J1939Nm\_00033

SWS\_J1939Nm\_00031

SWS\_J1939Nm\_00012

SWS\_J1939Nm\_00062

<span id="page-11-0"></span>**6 Requirements traceability**

SRS\_BSW\_00407 Each BSW module shall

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

Management module shall provide an interface for module initialization

Management module shall provide an interface for module shutdown

Management module shall report a failed address claim to the Diagnostic Event

Management module shall perform an initial address

Management module shall react correctly to contending

Management module shall react to requests for the AddressClaimed PG

Management module shall only allow communication after a successful address

Management module shall delay communication after initial address claim

implementation

12 of 57 Document ID 612:AUTOSAR\_SWS\_SAEJ1939NetworkManagement - AUTOSAR confidential -

This chapter defines the behavior of the J1939 Network Management module. The API of the module is defined in chapter [8,](#page-22-0) while the configuration is defined in chapter

The J1939 Network Management module supports transmission and reception of AddressClaimed PGs, and handling of requests for the AddressClaimed PG. It also ensures that the ECU does not send messages during the initial address claiming phase or after the ECU sent a CannotClaimAddress PG because it lost its address to

This section contains description of auxiliary functionality of the J1939 Network

The J1939 Network Management module is initialized via J1939Nm\_Init, and deinitialized via J1939Nm\_DeInit. Except for J1939Nm\_GetVersionInfo and J1939Nm\_Init, the API functions of the J1939 Network Management module may

[SWS\_J1939Nm\_00002] ⌈A call to J1939Nm\_Init initializes all internal variables and sets the J1939 Network Management module to the initialized state.⌋

[SWS\_J1939Nm\_00003] ⌈A call to J1939Nm\_DeInit sets the J1939 Network

[SWS\_J1939Nm\_00005] ⌈When J1939Nm\_Init is called in initialized state, the J1939 Network Management module shall not re-initialize its internal variables. It shall instead call Det\_ReportError with the error code J1939NM\_E\_REINIT if DET

To be able to measure times, the J1939 Network Management module is triggered

[SWS\_J1939Nm\_00006] ⌈The J1939 Network Management module shall use the

The recovery after a bus off must be delayed by a random time to avoid repeating bus offs when two nodes try to claim the same address. This random delay is also

Management module back to the uninitialized state.⌋ (SRS\_J1939\_00031)

only be called after the module has been properly initialized.

<span id="page-12-4"></span>reporting is enabled via J1939NmDevErrorDetect.⌋ ()

J1939Nm\_MainFunction for timing related purposes.⌋ ()

**7.2.2 Timing Related Functionality**

cyclically via the J1939Nm\_MainFunction.

<span id="page-12-0"></span>**7 Functional specification**

<span id="page-12-1"></span>[10.](#page-36-0)

**7.1 Overview**

<span id="page-12-2"></span>a contending address claim.

**7.2 Module Handling**

<span id="page-12-3"></span>Management module.

**7.2.1 Initialization**

(SRS\_J1939\_00030)

13 of 57 Document ID 612:AUTOSAR\_SWS\_SAEJ1939NetworkManagement - AUTOSAR confidential -

required when sending a CannotClaimAddress PG after a contending address claim

<span id="page-13-1"></span>[SWS\_J1939Nm\_00068] ⌈The J1939Nm shall calculate a random number for delaying bus off recovery and transmission of a CannotClaimAddress PG. The

[SWS\_J1939Nm\_00069] ⌈When J1939Nm\_GetBusOffDelay is called, J1939Nm shall return a random number based on the NAMEs of all nodes attached to the reported channel. This random number gives the delay time, based on the ticktime configured

While the NM Interface handles network management states on channel level, the J1939 Network Management module needs a finer granularity, because several nodes can be attached to each channel. The connection of a node to one channel is

The following picture shows the internal NM related states of the J1939 Network Management module for one of its NodeChannels (i.e. one channel of a single node),

> SleepMode (NM\_MODE\_BUS\_SLEEP)

NetworkMode (NM\_MODE\_NETWORK) Offline (NM\_STATE\_OFFLINE)

J1939Nm\_NetworkRequest() /CanIf\_Transmit(AC) Nm\_NetworkMode()

BswM\_J1939Nm\_StateChangeNotification(NM\_STATE\_OFFLINE)

/BswM\_J1939Nm\_StateChangeNotification(NM\_STATE\_NORMAL\_OPERATION)

AcLost Claiming

J1939Nm\_RxIndication(AC)

NormalOperation (NM\_STATE\_NORMAL\_OPERATION)

250ms

or after a request for the AddressClaimed PG.

<span id="page-13-0"></span>via J1939NmBusOffDelayTickPeriod.⌋ ()

and the transitions between these states:

/BswM\_J1939Nm\_StateChangeNotification(NM\_STATE\_OFFLINE)

and to the Basic Software Mode Manager (BswM).

J1939Nm\_Init()

called NodeChannel hereafter.

PowerOff

BswM\_J1939Nm\_StateChangeNotification

J1939Nm\_NetworkRelease() /Nm\_BusSleepMode()

(NM\_STATE\_BUS\_SLEEP)

J1939Nm\_RxIndication(AC)

calculation shall use the NAME of a node as seed.⌋ ()

**7.3 Network Management States of the J1939Nm**

14 of 57 Document ID 612:AUTOSAR\_SWS\_SAEJ1939NetworkManagement - AUTOSAR confidential -

**Figure 1: Internal states of J1939Nm with startup delay**

The J1939 Network Management module reports state changes to the NM Interface

While the states reported to the NM Interface are accumulated states of all NodeChannels of a CAN channel, the J1939 Network Management module reports

The J1939 Network Management module starts all NodeChannels in 'SleepMode' (corresponding to NM\_MODE\_BUS\_SLEEP). The CAN channels will be switched to 'NetworkMode' (corresponding to NM\_MODE\_NETWORK) immediately afterwards

[SWS\_J1939Nm\_00007] ⌈During initialization via J1939Nm\_Init, the J1939 Network Management module shall silently assume the 'SleepMode' for all NodeChannels.⌋

[SWS\_J1939Nm\_00009] ⌈A call to J1939Nm\_NetworkRequest shall set all NodeChannels of the reported channel to 'NetworkMode'. The J1939 Network Management module shall notify this mode change to the NM Interface via Nm\_NetworkMode, and shall trigger transmission of an AddressClaimed PG for each NodeChannel where J1939NmChannelUsesAddressArbitration is enabled.⌋

The transmission of the AddressClaimed PG is described in detail in section [7.4.](#page-16-1)

When entering the network mode, the behavior of the J1939 Network Management module depends on the configuration parameter J1939NmNodeStartupDelay. Controlled by this parameter, the J1939 Network Management module switches the state of the affected NodeChannels either to the sub state 'Claiming' of the state 'Offline' (corresponding to NM\_STATE\_OFFLINE), or to the state 'NormalOperation'

[SWS\_J1939Nm\_00010] ⌈If a node of the J1939 Network Management module is configured for deferred online state (J1939NmNodeStartUpDelay enabled), its NodeChannels shall enter the sub state 'Claiming' of the state 'Offline' immediately after the switch from 'SleepMode' to 'NetworkMode'. The J1939 Network Management module shall report this state change to the Basic Software Mode Manager via BswM\_J1939Nm\_StateChangeNotification(NM\_STATE\_OFFLINE).⌋

[SWS\_J1939Nm\_00011] ⌈If a node of the J1939 Network Management module is configured for immediate online state (J1939NmNodeStartUpDelay disabled), its NodeChannels shall enter the state 'NormalOperation' immediately after the switch from 'SleepMode' to 'NetworkMode'. The J1939 Network Management module shall report this state change to the Basic Software Mode Manager via BswM\_J1939Nm\_StateChangeNotification(NM\_STATE\_NORMAL\_OPERATION).⌋

<span id="page-14-0"></span>states to the BswM separately for each NodeChannel.

by a network request issued from the ComM via NM Interface.

(corresponding to NM\_STATE\_NORMAL\_OPERATION).

The NM Interface expects an accumulated channel state.

(SRS\_J1939\_00036, SRS\_J1939\_00037)

**7.3.1 ECU Startup**

(SRS\_J1939\_00030)

(SRS\_J1939\_00033)

(SRS\_J1939\_00036)

15 of 57 Document ID 612:AUTOSAR\_SWS\_SAEJ1939NetworkManagement - AUTOSAR confidential -

[SWS\_J1939Nm\_00063] ⌈When all NodeChannels of a channel are configured for deferred online state (J1939NmNodeStartUpDelay enabled), the J1939 Network Management module shall report the state change of these NodeChannels to the 'Offline' state immediately to the NM Interface via Nm\_StateChangeNotification(NM\_STATE\_OFFLINE).⌋ (SRS\_J1939\_00036,

[SWS\_J1939Nm\_00064] ⌈When the first NodeChannel of a channel changes its state to 'NormalOperation', the J1939 Network Management module shall report this state change immediately to the NM Interface via

When a NodeChannel has stayed for 250ms in state 'Claiming' after transmission of

[SWS\_J1939Nm\_00061] ⌈When J1939Nm\_TxConfirmation is called with result E\_OK for the initial AddressClaimed PG of a NodeChannel (transmitted during the transition to the 'Claiming' sub state), the J1939 Network Management module shall start the

[SWS\_J1939Nm\_00013] ⌈When the delay timer of a NodeChannel expires in sub state 'Claiming', the J1939 Network Management module shall switch that NodeChannel to state 'NormalOperation' and shall report this state change to the Basic Software Mode Manager via BswM\_J1939Nm\_StateChangeNotification(NM\_STATE\_NORMAL\_OPERATION).⌋

When a node of the J1939 Network Management module loses its claimed address on one of its channels (see section [7.5\)](#page-17-0), it will switch that NodeChannel to the sub state 'AcLost' of state 'Offline', notifying the NM Interface and the BswM of this state change and sending a CannotClaimAddress PG for the losing node on that channel

[SWS\_J1939Nm\_00014] ⌈When a NodeChannel loses its address in 'NetworkMode', it shall switch to the sub state 'AcLost' of state 'Offline' and, after a delay calculated according to [\[SWS\\_J1939Nm\\_00068\],](#page-13-1) trigger transmission of a CannotClaimAddress

[SWS\_J1939Nm\_00065] ⌈When a NodeChannel switches from state 'NormalOperation' to the sub state 'AcLost' of state 'Offline', the J1939 Network Management module shall notify the Basic Software Mode Manager via

BswM\_J1939Nm\_StateChangeNotification(NM\_STATE\_OFFLINE).⌋

Nm\_StateChangeNotification(NM\_STATE\_NORMAL\_OPERATION).⌋

the initial AddressClaimed PG, it will switch to state 'NormalOperation'.

delay timer for this NodeChannel.⌋ (SRS\_J1939\_00037)

SRS\_J1939\_00037)

(SRS\_J1939\_00036)

<span id="page-15-0"></span>(SRS\_J1939\_00037)

**7.3.2 Address Loss**

(see section [7.4\)](#page-16-1).

PG.⌋ (SRS\_J1939\_00034)

(SRS\_J1939\_00036)

16 of 57 Document ID 612:AUTOSAR\_SWS\_SAEJ1939NetworkManagement - AUTOSAR confidential -

[SWS\_J1939Nm\_00066] ⌈When the last NodeChannel of a channel changes its state to 'Offline', the J1939 Network Management module shall report this state change immediately to the NM Interface via

To shut down the network, ComM calls the Nm\_NetworkRelease API of the NM Interface, which in turn calls J1939Nm\_NetworkRelease. The J1939 Network Management module will then switch to 'SleepMode', and notify this to the NM

[SWS\_J1939Nm\_00015] ⌈A call to J1939Nm\_NetworkRelease shall set all NodeChannels of the reported channel to 'SleepMode'. The J1939 Network Management module shall notify this mode change to the NM Interface via Nm\_BusSleepMode, and shall report a state change to 'SleepMode' to the NM Interface via Nm\_StateChangeNotification(NM\_STATE\_BUS\_SLEEP) and to BswM via BswM\_J1939Nm\_StateChangeNotification(NM\_STATE\_BUS\_SLEEP).⌋

For each NodeChannel, the J1939 Network Management module needs to ensure that a contending AddressClaimed PG or a request for AddressClaimed is answered by at least one AddressClaimed PG. If an AddressClaimed PG is still pending for that NodeChannel, but now a CannotClaimAddress PG must be sent, it suffices to send the CannotClaimAddress. Therefore, a single buffer per NodeChannel that stores

For the transmission of both the AddressClaimed and the CannotClaimAddress PG, the J1939 Network Management module uses just one PDU per channel with

[SWS\_J1939Nm\_00016] ⌈When the J1939 Network Management module needs to send an AddressClaimed (or CannotClaimAddress) PG, and no previous transmission is pending, it shall directly forward the corresponding PDU to the CAN Interface via CanIf\_Transmit.⌋ (SRS\_J1939\_00033, SRS\_J1939\_00034,

[SWS\_J1939Nm\_00073] ⌈The J1939 Network Management module shall use a meta data item of type CAN\_ID\_32 to provide the source address of transmitted AddressClaimed and CannotClaimAddress PGs. The source address resides in the

[SWS\_J1939Nm\_00017] ⌈When the J1939 Network Management module needs to send an AddressClaimed (or CannotClaimAddress) PG, and the CAN Interface has not yet called J1939Nm\_TxConfirmation for the previous transmission, the J1939 Network Management module shall buffer this PG for later transmission.⌋

<span id="page-16-0"></span>Nm\_StateChangeNotification(NM\_STATE\_OFFLINE).⌋ (SRS\_J1939\_00036)

**7.3.3 ECU Shutdown**

<span id="page-16-1"></span>(SRS\_J1939\_00036)

SRS\_J1939\_00035)

**7.4 Transmission of AddressClaimed**

only the last transmission request is sufficient.

last (least significant) byte of the meta data item.⌋ ()

(SRS\_J1939\_00033, SRS\_J1939\_00034, SRS\_J1939\_00035)

variable source address contained in the meta data of the PDU.

Interface.

17 of 57 Document ID 612:AUTOSAR\_SWS\_SAEJ1939NetworkManagement - AUTOSAR confidential -

[SWS\_J1939Nm\_00018] ⌈Apart from the initial AddressClaimed PG, the J1939 Network Management module shall buffer only the latest AddressClaimed or

Rationale: The initial AddressClaimed PG must be transmitted before any CannotClaimAddress PG according to [\[18\].](#page-8-2) Otherwise, the J1939 Network Management module should report current state even if the original request

[SWS\_J1939Nm\_00019] ⌈A call to J1939Nm\_TxConfirmation with result E\_OK shall trigger transmission of a buffered AddressClaimed or CannotClaimAddress PG via

[SWS\_J1939Nm\_00062] ⌈When CanIf\_Transmit returns with E\_NOT\_OK or when J1939Nm\_TxConfirmation is called with result E\_NOT\_OK, the transmission of that PG shall be triggered again.⌋ (SRS\_J1939\_00033, SRS\_J1939\_00034,

The source address of received AddressClaimed PGs must be immediately compared to the source addresses of all NodeChannels attached to the same channel (see J1939NmNodePreferredAddress). If any of these matches, the payload of the received PG must be compared to the configured NAME for the matching source address (see J1939NmNodeNameXxx), and depending on the relative priority, the J1939 Network Management module must send an AddressClaimed or a CannotClaimAddress PG. The priority is determined by the numerical value of the

To be able to identify the source address, the PDU associated with the AddressClaimed PG shall have a variable source address contained in the meta data

[SWS\_J1939Nm\_00074] ⌈The J1939 Network Management module shall use a meta data item of type CAN\_ID\_32 to determine the source address of received AddressClaimed and CannotClaimAddress PGs. The source address resides in the

[SWS\_J1939Nm\_00020] ⌈If J1939NmChannelUsesAddressArbitration is enabled, a call to J1939Nm\_RxIndication indicating reception of an AddressClaimed PG with one of the source addresses configured via J1939NmNodePreferredAddress and a payload that has a higher numerical value than the NAME for this source address configured via J1939NmNodeNameXxx shall trigger transmission of an AddressClaimed PG for the according NodeChannel (see section [7.4\)](#page-16-1).⌋

of the PDU. In addition, the priority needs to be ignored for this PDU.

last (least significant) byte of the meta data item.⌋ ()

CanIf\_Transmit.⌋ (SRS\_J1939\_00033, SRS\_J1939\_00034, SRS\_J1939\_00035)

CannotClaimAddress PG.⌋ (SRS\_J1939\_00034, SRS\_J1939\_00035)

preceded a state change.

<span id="page-17-0"></span>SRS\_J1939\_00035)

(SRS\_J1939\_00034)

NAME.

**7.5 Reception of AddressClaimed**

18 of 57 Document ID 612:AUTOSAR\_SWS\_SAEJ1939NetworkManagement - AUTOSAR confidential -

[SWS\_J1939Nm\_00021] ⌈If J1939NmChannelUsesAddressArbitration is enabled, a call to J1939Nm\_RxIndication indicating reception of an AddressClaimed PG with

one of the source addresses configured via J1939NmNodePreferredAddress and a payload that has a lower numerical value than the NAME for this source address configured via J1939NmNodeNameXxx shall induce a state change of the according NodeChannel to the sub state 'AcLost' of state 'Offline'.⌋ (SRS\_J1939\_00034,

The state change to 'Offline' will be notified to the NM Interface and the Basic Software Mode Manager and will trigger transmission of a CannotClaimAddress PG

Sometimes, the application needs to know the content of all address claimed messages on the bus, e.g. to build up a table that maps functions to addresses. The J1939 Network Management module shall support this use case via a generic call-

[SWS\_J1939Nm\_00060] ⌈If enabled via J1939NmUserCallout, the J1939Nm shall forward the source address and the content of each AddressClaimed PG to the callout function <User\_AddressClaimedIndication> (see [SWS\\_J1939Nm\\_00028\)](#page-32-2).⌋ ()

When the J1939 Network Management module receives a request for the AddressClaimed PGN from the J1939 Request Manager, it will answer either with an AddressClaimed or with a CannotClaimAddress PG, depending on the current state

Independent of the request being global or specific, the transmitted PG is always

[SWS\_J1939Nm\_00022] ⌈A call to J1939Nm\_RequestIndication shall trigger transmission of an AddressClaimed PG when the addressed NodeChannel is in state

[SWS\_J1939Nm\_00023] ⌈A call to J1939Nm\_RequestIndication shall trigger transmission of a CannotClaimAddress PG after a delay calculated according to [\[SWS\\_J1939Nm\\_00068\]](#page-13-1) when the addressed NodeChannel is in sub state 'AcLost'

The J1939Nm\_RequestIndication will never be triggered in state 'SleepMode',

The J1939 Network Management module is able to coordinate the addresses of different J1939 channels connected to a gateway, so that routed messages have

'NormalOperation' or sub state 'Claiming' of state 'Offline'.⌋ (SRS\_J1939\_00035)

SRS\_J1939\_00036)

(see section [7.3.2\)](#page-15-0).

(see below).

global.

out function (see section [8.6.3.1\)](#page-32-2).

<span id="page-18-0"></span>**7.6 Request for AddressClaimed**

of state 'Offline'.⌋ (SRS\_J1939\_00035)

**7.7 Address Coordination**

There are two basic strategies:

<span id="page-18-1"></span>because then no CAN messages can be received.

valid addresses on every bus on which they appear.

19 of 57 Document ID 612:AUTOSAR\_SWS\_SAEJ1939NetworkManagement - AUTOSAR confidential -

1. Several J1939 channels form one common address space. In this scenario, the J1939 Network Management module replicates all AddressClaimed messages appearing on one of the networks on all other networks of the same address space. Nodes connected via the gateway perform a direct arbitration

2. Selected nodes of one channel appear also on one or more other channels. In this scenario, the J1939 Network Management Module claims the addresses of configured external nodes. Address arbitration is performed between the

A single gateway can combine both strategies for different sets of channels. The main difference of the strategies is that addresses are not shared in the second

[SWS\_J1939Nm\_00071] ⌈If gateway support is enabled via J1939NmGatewaySupport, and the configuration contains a J1939NmSharedAddressSpace, the J1939Nm shall transmit all AddressClaimed messages received on one of the channels referenced by J1939NmSharedAddressSpace on all other channels referenced by the same

[SWS\_J1939Nm\_00072] ⌈If gateway support is enabled via J1939NmGatewaySupport, and the configuration contains a J1939NmExternalNode, the channels referenced by J1939NmExternalNodeGatewayedChannelRef shall be treated like internal node channels, with the difference that the state transition from SleepMode to NetworkMode is triggered by the reception of an AddressClaimed message from the external node and enters NormalOperation immediately, and the transition to SleepMode is triggered by the reception of a CannotClaimAddress

The J1939 Network Management module supports reporting of development,

[SWS\_J1939Nm\_00024] ⌈Table of development errors used by the J1939 Network

*Type or error Related error code Value [hex]*

The Init API was called twice J1939NM\_E\_REINIT 0x02

J1939NM\_E\_UNINIT 0x01

J1939NM\_E\_INIT\_FAILED 0x03

The supported development errors are defined in the following table.

strategy, and therefore more than 254 nodes can be present within one system.

of addresses.

J1939NmSharedAddressSpace.⌋ ()

<span id="page-19-0"></span>message from the same node.⌋ ()

<span id="page-19-1"></span>runtime, and extended production errors.

An API was called while the module

J1939Nm\_Init was called with an

invalid configuration pointer

**7.8 Error Classification**

**7.8.1 Development Errors**

Management module:

was uninitialized

gateway and the nodes on one channel.

20 of 57 Document ID 612:AUTOSAR\_SWS\_SAEJ1939NetworkManagement - AUTOSAR confidential -

J1939NM\_E\_PARAM\_POINTER 0x10

J1939NM\_E\_INVALID\_PDU\_SDU\_ID 0x11

J1939NM\_E\_INVALID\_NETWORK\_ID 0x12

J1939NM\_E\_INVALID\_PGN 0x13

J1939NM\_E\_INVALID\_PRIO 0x14

J1939NM\_E\_INVALID\_ADDRESS 0x15

J1939NM\_E\_INVALID\_NODE 0x16

An API service was called with a

An API service was called with a

An API was called with an illegal

An API was called with an illegal

An API was called with an illegal

Development error values are of type uint8.

<span id="page-20-1"></span>Runtime errors have not yet been classified.

An API was called with an

**7.8.2 Runtime Errors**

**7.8.3 Transient Faults**

<span id="page-20-2"></span>There are no transient faults.

**7.8.4 Production Errors**

[SWS\_J1939Nm\_00012] ⌈

*Detection Criteria:*

<span id="page-20-3"></span>There are no production errors.

**7.8.5 Extended Production Errors**

An API service was called with wrong

NULL pointer

network handle

node address

unsupported PGN

wrong ID

priority

node ID

<span id="page-20-0"></span>⌋ ()

21 of 57 Document ID 612:AUTOSAR\_SWS\_SAEJ1939NetworkManagement - AUTOSAR confidential -

Fail When address claiming failed, because an

Extended production errors are handled as events of the Diagnostic Event Manager.

assigned externally by the configuration of the Diagnostic Event Manager, and are

*Long Description:* During start-up of the ECU, all J1939Nm nodes need to send an address

claim to the bus and wait for acceptance of the claimed address. If another ECU claims the same address and has a higher priority, the ECU loses its address and stops communication. This is a critical problem, because J1939Nm was not specified for networks where this

> AddressClaimed message with higher priority was received (see [SWS\_J1939Nm\_00021]), the J1939

The event IDs are defined in the following tables, while the actual values are

included in the J1939 Network Management module via Dem.h.

*Short Description:* The desired address could not be claimed.

can happen.

*Error Name:* J1939NM\_E\_ADDRESS\_LOST

Network Management module shall report the extended production error J1939NM\_E\_ADDRESS\_LOST with event status DEM\_EVENT\_STATUS\_PREFAILED to

Network Management entered the state 'NormalOperation'

Management module shall report the extended production error J1939NM\_E\_ADDRESS\_LOST with event status

Pass When address claiming succeeded, because the J1939

[SWS\_J1939Nm\_00013]), the J1939 Network

DEM\_EVENT\_STATUS\_PREPASSED to DEM.

Typically 250ms after changing to NetworkMode, but possible during entire run time when addresses can change at run time or ECUs are

(see [SWS\_J1939Nm\_00011] and

DEM.

*Secondary Parameters:* Address claiming is started when a node enters NetworkMode for a

*Monitor Frequency* The bus is continuously monitored for AddressClaimed messages.

The J1939 Network Management module performs parameter checks for all called APIs. It reports the development error J1939NM\_E\_INVALID\_PDU\_SDU\_ID when a check of a PDU/SDU ID fails, J1939NM\_E\_INVALID\_NETWORK\_ID when a check of a network handle fails, and J1939NM\_E\_PARAM\_POINTER when a call provides

[SWS\_J1939Nm\_00025] ⌈If DET reporting is enabled via J1939NmDevErrorDetect, the J1939 Network Management module shall check PduIdType parameters (SDU/PDU IDs) of its API functions against the configured IDs, and shall report the development error J1939NM\_E\_INVALID\_PDU\_SDU\_ID when an unknown ID is

[SWS\_J1939Nm\_00026] ⌈If DET reporting is enabled via J1939NmDevErrorDetect, the J1939 Network Management module shall check NetworkHandleType parameters (network handles) of its API functions against the referenced network handles of ComM, and shall report the development error J1939NM\_E\_INVALID\_NETWORK\_ID when an unknown handle is provided by the

J1939NM\_E\_PARAM\_POINTER shall be reported as specified in [\[4\]](#page-7-2) by

attached later (or wake up later).

channel.

*Time Required:*

a NULL pointer.

call.⌋ ()

provided by the call.⌋ ()

SWS\_BSW\_00212.

<span id="page-21-0"></span>⌋ (SRS\_J1939\_00032)

**7.9 API Parameter Checking**

22 of 57 Document ID 612:AUTOSAR\_SWS\_SAEJ1939NetworkManagement - AUTOSAR confidential -

In this section, all types used by the J1939 Network Management module are listed

ComStack\_Types.h NetworkHandleType

ComStack\_Types.h PduIdType

ComStack\_Types.h PduInfoType

ComStack\_Types.h PduLengthType

Rte\_Dem\_Type.h Dem\_EventIdType

Rte\_Dem\_Type.h Dem\_EventStatusType

Rte\_J1939Rm\_Type.h J1939Rm\_ExtIdInfoType

Rte\_J1939Rm\_Type.h J1939Rm\_ExtIdType

NmStack\_types.h Nm\_ModeType

NmStack\_types.h Nm\_StateType

Std\_Types.h Std\_ReturnType

Std\_Types.h Std\_VersionInfoType

*Module Header File Imported Type*

<span id="page-22-0"></span>**8 API specification**

<span id="page-22-1"></span>**8.1 Imported types**

**[SWS\_J1939Nm\_00029]**⌈

ComStack\_Types

Dem

Nm

Std

<span id="page-22-2"></span>⌋()

**8.2 Type definitions**

**[SWS\_J1939Nm\_00030]**⌈

*Kind* Structure

*Elements*

<span id="page-22-3"></span>**8.2.1 J1939Nm\_ConfigType**

*Name* J1939Nm\_ConfigType

implementation specific

J1939Rm

together with the defining module:

23 of 57 Document ID 612:AUTOSAR\_SWS\_SAEJ1939NetworkManagement - AUTOSAR confidential -

*Type* --

*Comment* --

*Description* This is the base type for the configuration of the J1939 Network Management module.

A pointer to an instance of this structure will be used in the initialization of the J1939

The content of this structure is defined in chapter 10 Configuration specification.

Network Management module.

<span id="page-23-1"></span>This is a list of functions provided for upper layer modules.

void J1939Nm\_Init (

*Parameters (in)* configPtr Pointer to selected configuration structure

*Description* This function initializes the J1939 Network Management module.

J1939NM\_E\_INIT\_FAILED shall be reported as specified in [\[4\]](#page-7-2) by

const J1939Nm\_ConfigType\* configPtr

*Available* 

<span id="page-23-0"></span>⌋()

*Syntax*

*via* J1939Nm.h

**8.3.1 J1939Nm\_Init**

**[SWS\_J1939Nm\_00031]**⌈

*Service ID [hex]* 0x01

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

⌋(SRS\_J1939\_00030)

<span id="page-23-2"></span>SWS\_BSW\_00050.

**8.3.2 J1939Nm\_DeInit**

**[SWS\_J1939Nm\_00032]**⌈

*Available via* J1939Nm.h

See section [7.2.1](#page-12-3) for details.

See section [7.9](#page-21-0) for parameter checks.

*Service Name* J1939Nm\_Init

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

)

**8.3 Function definitions**

24 of 57 Document ID 612:AUTOSAR\_SWS\_SAEJ1939NetworkManagement - AUTOSAR confidential -

*Service Name* J1939Nm\_DeInit

*Service ID [hex]* 0x02

*Parameters (in)* None

*(inout)* None

*Parameters (out)* None

*Return value* None

⌋(SRS\_J1939\_00031)

*Available via* J1939Nm.h

<span id="page-24-0"></span>See section [7.2.1](#page-12-3) for details.

**[SWS\_J1939Nm\_00033]**⌈

*Service ID [hex]* 0x03

*Parameters (in)* None

*Parameters (inout)* None

*Return value* None

*Available via* J1939Nm.h

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

**8.3.3 J1939Nm\_GetVersionInfo**

*Service Name* J1939Nm\_GetVersionInfo

)

*Parameters* 

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

)

state.

void

void J1939Nm\_DeInit (

*Syntax*

25 of 57 Document ID 612:AUTOSAR\_SWS\_SAEJ1939NetworkManagement - AUTOSAR confidential -

*Parameters (out)* versionInfo Pointer to where to store the version information of this module.

*Description* This function resets the J1939 Network Management module to the uninitialized

void J1939Nm\_GetVersionInfo (

*Description* Returns the version information of this module.

Std\_VersionInfoType\* versionInfo

E\_NOT\_OK: Requesting of network has failed

⌋(SRS\_BSW\_00407)

<span id="page-25-0"></span>See section [7.9](#page-21-0) for parameter checks.

**8.3.4 J1939Nm\_NetworkRequest**

*Service Name* J1939Nm\_NetworkRequest

)

**[SWS\_J1939Nm\_00044]**⌈

*Service ID [hex]* 0x05

*Parameters (inout)* None

*Parameters (out)* None

*Available via* J1939Nm.h

See section [7.3.1](#page-14-0) for details.

**[SWS\_J1939Nm\_00045]**⌈

*Service ID [hex]* 0x06

*Sync/Async* Asynchronous

*Syntax*

**8.3.5 J1939Nm\_NetworkRelease**

*Service Name* J1939Nm\_NetworkRelease

)

⌋(SRS\_J1939\_00036)

*Sync/Async* Synchronous

*Syntax*

See section 8.3.4 "Get Version Information" of [\[4\]](#page-7-2) for details.

*Reentrancy* Reentrant (but not for the same NM-Channel)

*Return value* Std\_ReturnType E\_OK: No error

*Parameters (in)* nmChannelHandle Identification of the NM-channel

*Description* Request the network, since ECU needs to communicate on the bus.

<span id="page-25-1"></span>See section [7.2.1](#page-12-3) for error handling and section [7.9](#page-21-0) for parameter checks.

Std\_ReturnType J1939Nm\_NetworkRequest ( NetworkHandleType nmChannelHandle

26 of 57 Document ID 612:AUTOSAR\_SWS\_SAEJ1939NetworkManagement - AUTOSAR confidential -

Std\_ReturnType J1939Nm\_NetworkRelease ( NetworkHandleType nmChannelHandle

E\_NOT\_OK: Releasing of network has failed

*Reentrancy* Reentrant (but not for the same NM-Channel)

*Return value* Std\_ReturnType E\_OK: No error

*Parameters (inout)* None

*Parameters (out)* None

*Available via* J1939Nm.h

See section [7.3.3](#page-16-0) for details.

**8.3.6 J1939Nm\_GetState**

**[SWS\_J1939Nm\_00052]**⌈

*Service ID [hex]* 0x0d

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (in)* Network

*(inout)* None

*Return value* Std\_Return-

*Available via* J1939Nm.h

Type

*Syntax*

*Parameters* 

*Parameters (out)*

*Service Name* J1939Nm\_GetState

)

⌋(SRS\_J1939\_00036)

*Parameters (in)* nmChannelHandle Identification of the NM-channel

*Description* Release the network, since ECU doesn't have to communicate on the bus.

<span id="page-26-0"></span>See section [7.2.1](#page-12-3) for error handling and section [7.9](#page-21-0) for parameter checks.

Std\_ReturnType J1939Nm\_GetState ( NetworkHandleType NetworkHandle,

Handle Identification of the NM-channel

copied to.

copied to.

*Description* Returns the state and the mode of the network management.

E\_OK: No error

Nm\_StateType\* nmStatePtr, Nm\_ModeType\* nmModePtr

27 of 57 Document ID 612:AUTOSAR\_SWS\_SAEJ1939NetworkManagement - AUTOSAR confidential -

nmStatePtr Pointer where state of the network management shall be

nmModePtr Pointer where the mode of the network management shall be

E\_NOT\_OK: Getting of NM state has failed

Number of CanSM base cycles to wait additionally to L1/L2 after

<span id="page-27-0"></span>See section [7.2.1](#page-12-3) for error handling and section [7.9](#page-21-0) for parameter checks.

void J1939Nm\_GetBusOffDelay ( NetworkHandleType network, uint8\* delayCyclesPtr

*Parameters (in)* network CAN network where a BusOff occurred.

to L1/L2 after a BusOff occurred.

a BusOff occurred.

<span id="page-27-1"></span>See section [7.2.1](#page-12-3) for error handling and section [7.9](#page-21-0) for parameter checks.

Std\_ReturnType J1939Nm\_PassiveStartUp ( NetworkHandleType nmChannelHandle

*Description* This callout function returns the number of CanSM base cycles to wait additionally

⌋()

*Syntax*

*Parameters* 

*Parameters* 

*(out)*

⌋()

*Syntax*

*Service ID* 

*[hex]* 0x0f

*Sync/Async* Synchronous

**8.3.7 J1939Nm\_GetBusOffDelay**

)

*Service Name* J1939Nm\_GetBusOffDelay

*Reentrancy* Reentrant for different networks

delayCycles

Ptr

**[SWS\_J1939Nm\_00070]**⌈

*Service ID [hex]* 0x10

*(inout)* None

*Return value* None

*Available via* J1939Nm.h

**8.3.8 J1939Nm\_PassiveStartUp**

)

*Service Name* J1939Nm\_PassiveStartUp

*Reentrancy* Reentrant (but not for the same NM-Channel)

**[SWS\_J1939Nm\_00054]**⌈

*Sync/Async* Synchronous

28 of 57 Document ID 612:AUTOSAR\_SWS\_SAEJ1939NetworkManagement - AUTOSAR confidential -

E\_NOT\_OK: Passive startup of network management has

*Parameters (in)* nmChannelHandle Identification of the NM-channel

E\_OK: No error

*Description* Passive startup of the NM. It triggers the transition from Bus-Sleep Mode to the

This API is just a dummy to satisfy NM interface linkage. It shall always return

failed

Network Mode without requesting the network.

<span id="page-28-0"></span>See section [7.2.1](#page-12-3) for error handling and section [7.9](#page-21-0) for parameter checks.

*Parameters* 

*Parameters* 

⌋()

E\_NOT\_OK.

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*(inout)* None

*(in)*

*[hex]* 0x42

*Sync/Async* Synchronous

*(inout)* None

*(out)* None

*Return value* Std\_ReturnType

*Available via* J1939Nm.h

**8.4 Call-back notifications**

**8.4.1 J1939Nm\_RxIndication**

*Service Name* J1939Nm\_RxIndication

)

RxPdu

Pdu InfoPtr

**[SWS\_J1939Nm\_00036]**⌈

<span id="page-28-1"></span>This is a list of functions provided for other modules.

void J1939Nm\_RxIndication ( PduIdType RxPduId,

Id ID of the received PDU.

PDU.

const PduInfoType\* PduInfoPtr

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

29 of 57 Document ID 612:AUTOSAR\_SWS\_SAEJ1939NetworkManagement - AUTOSAR confidential -

Contains the length (SduLength) of the received PDU, a pointer to a buffer (SduDataPtr) containing the PDU, and the MetaData related to this

*Description* Indication of a received PDU from a lower layer communication interface module.

<span id="page-29-0"></span>See section [7.2.1](#page-12-3) for error handling and section [7.9](#page-21-0) for parameter checks.

void J1939Nm\_TxConfirmation (

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

PDU failed.

PDU, or the failure to transmit a PDU.

TxPduId ID of the PDU that has been transmitted.

result E\_OK: The PDU was transmitted. E\_NOT\_OK: Transmission of the

PduIdType TxPduId, Std\_ReturnType result

*Parameters* 

⌋()

*Syntax*

*(out)* None

*Return value* None

*Available via* J1939Nm.h

See section [7.5](#page-17-0) for details.

**[SWS\_J1939Nm\_00037]**⌈

*Service ID [hex]* 0x40

*(inout)* None

*(out)* None

*Return value* None

*Available via* J1939Nm.h

See section [7.4](#page-16-1) for details.

*Parameters (in)*

*Parameters* 

*Parameters* 

⌋()

*Sync/Async* Synchronous

**8.4.2 J1939Nm\_TxConfirmation**

)

*Service Name* J1939Nm\_TxConfirmation

30 of 57 Document ID 612:AUTOSAR\_SWS\_SAEJ1939NetworkManagement - AUTOSAR confidential -

See section [7.2.1](#page-12-3) for error handling and section [7.9](#page-21-0) for parameter checks.

*Description* The lower layer communication interface module confirms the transmission of a

<span id="page-30-0"></span>**8.4.3 J1939Nm\_RequestIndication**

*Service Name* J1939Nm\_RequestIndication

)

uint8 node,

void J1939Nm\_RequestIndication (

const J1939Rm\_ExtIdInfoType\* extIdInfo,

node Node by which the request was received.

requestedPgn PGN of the requested PG.

extIdInfo Extended identifier bytes.

priority Priority of the Request PG.

*Description* Indicates reception of a Request or Request2 PG.

channel Channel on which the request was received.

sourceAddress Address of the node that sent the Request PG.

destAddress Address of this node or 0xFF for broadcast.

NetworkHandleType channel,

uint32 requestedPgn,

uint8 sourceAddress, uint8 destAddress, uint8 priority

**[SWS\_J1939Nm\_00043]**⌈

*Service ID [hex]* 0x47

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

⌋(SRS\_J1939\_00035)

See section [7.6](#page-18-0) for details.

*Available via* J1939Nm.h

*Parameters (in)*

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Syntax*

31 of 57 Document ID 612:AUTOSAR\_SWS\_SAEJ1939NetworkManagement - AUTOSAR confidential -

[SWS\_J1939Nm\_00067] ⌈The J1939 Network Management module shall ignore the request indication when the 'sourceAddress' or the 'priority' are not in the valid range, or when 'node' is not one of the configured node IDs (see J1939NmNodeId), or when 'requestedPgn' is not the PGN of AC, or when 'destAddress' is not 0xFF or the address of the reported node. If DET reporting is enabled via J1939NmDevErrorDetect, the J1939 Network Management module shall report the corresponding development error: J1939NM\_E\_INVALID\_NODE for 'node', J1939NM\_E\_INVALID\_PGN for 'requestedPgn', J1939NM\_E\_INVALID\_ADDRESS

for 'sourceAddress' or 'destAddress', and J1939NM\_E\_INVALID\_PRIO for 'priority'.⌋

See section [7.2.1](#page-12-3) for further error handling and section [7.9](#page-21-0) for further parameter

*Description* Main function of the J1939 Network Management module. Used for scheduling

[SWS\_J1939Nm\_00039] ⌈The frequency of invocations of J1939Nm\_MainFunction is

This section defines all interfaces that are required to fulfill the core functionality of

<span id="page-31-2"></span>determined by the configuration parameter J1939NmMainFunctionPeriod.⌋ ()

<span id="page-31-3"></span>In this section, all interfaces required from other modules are listed.

<span id="page-31-1"></span>This function is directly called by the Basic Software Scheduler (SchM).

void J1939Nm\_MainFunction (

purposes and timeout supervision.

()

<span id="page-31-0"></span>checks.

*Syntax*

⌋()

*Service ID* 

*[hex]* 0x04

**8.5 Scheduled functions**

**8.5.1 J1939Nm\_MainFunction**

)

*Available via* SchM\_J1939Nm.h

**8.6 Expected Interfaces**

**8.6.1 Mandatory Interfaces**

**[SWS\_J1939Nm\_00040]**⌈

*API Function Header File Description*

BswM\_

CanIf\_Transmit CanIf.h Requests transmission of a PDU.

the module.

BswM\_J1939Nm\_- StateChange-Notification

*Service Name* J1939Nm\_MainFunction

void

**[SWS\_J1939Nm\_00038]**⌈

32 of 57 Document ID 612:AUTOSAR\_SWS\_SAEJ1939NetworkManagement - AUTOSAR confidential -

J1939Nm.h Notification of current J1939Nm state after state changes.

Called by SW-Cs or BSW modules to report monitor status information to the Dem. BSW modules calling Dem\_SetEvent

Status can safely ignore the return value.

Nm\_BusSleepMode Nm.h Notification that the network management has entered Bus-Sleep Mode.

Nm\_NetworkMode Nm.h Notification that the network management has entered Network Mode.

changed.

Det\_ReportError Det.h Service to report development errors.

Notification Nm.h Notification that the state of the lower layer <BusNm> has

This section defines all interfaces that are required to fulfill an optional functionality of

In this section, all interfaces are listed where the target function could be configured. The target function is usually a call-back function. The name of this kind of interfaces

void < User\_AddressClaimedIndication > (

NetworkHandleType channel,

uint8 sourceAddress, const uint8\* name

*Parameters (in)* channel Channel on which the AC was received.

Dem\_SetEvent-

Nm\_StateChange-

the module.

<span id="page-32-0"></span>⌋()

<span id="page-32-1"></span>⌋()

*Syntax*

Status Dem.h

**8.6.2 Optional Interfaces**

**[SWS\_J1939Nm\_00041]**⌈

**8.6.3 Configurable interfaces**

**[SWS\_J1939Nm\_00028]**⌈

*Service ID [hex]* 0x20

*Sync/Async* Synchronous

*Reentrancy* Reentrant

is not fixed because they are configurable.

)

<span id="page-32-2"></span>**8.6.3.1 <User\_AddressClaimedIndication>**

*Service Name* < User\_AddressClaimedIndication >

*API Function Header File Description*

33 of 57 Document ID 612:AUTOSAR\_SWS\_SAEJ1939NetworkManagement - AUTOSAR confidential -

Address of the node that sent the AC or NULL address (0x

name Pointer to the byte array containing the 64bit NAME.

source Address

*Available via* J1939Nm\_Externals.h

be available if J1939NmUserCallout is configured.⌋ ()

*Parameters* 

⌋()

*(inout)* None

*Parameters (out)* None

*Return value* None

See section [7.5](#page-17-0) for details.

FE).

*Description* Provides the content of received AddressClaimed (AC) PGs.

[SWS\_J1939Nm\_00059] ⌈The <User\_AddressClaimedIndication> function shall only

34 of 57 Document ID 612:AUTOSAR\_SWS\_SAEJ1939NetworkManagement - AUTOSAR confidential -

The following sequence diagrams shall give an impression of the way the J1939 Network Management module shall behave and interoperate with other BSW

The following diagram shows the interaction with CanIf when an AddressClaimed is

CanIf\_Transmit()

J1939Nm\_TxConfirmation()

CanIf\_Transmit()

J1939Nm\_TxConfirmation()

**Figure 2: Transmission of AddressClaimed PG**

The following diagram shows the interaction with CanIf when an AddressClaimed is

<span id="page-34-1"></span>modules. They are not complete and not binding for the implementation.

<span id="page-34-0"></span>**9 Sequence diagrams**

transmitted.

«module» J1939Nm

opt AddressClaimed Pending

<span id="page-34-2"></span>**9.2 Reception of AddressClaimed**

opt Tx Pdu State

[idle]

[true]

received.

**9.1 Transmission of AddressClaimed**

35 of 57 Document ID 612:AUTOSAR\_SWS\_SAEJ1939NetworkManagement - AUTOSAR confidential -

AUTOSAR CP R19-11

«module» CanIf

J1939Nm AC Transmission

J1939Nm\_RxIndication()

J1939Nm AC Transmission

**Figure 3: Reception of AddressClaimed PG**

The following diagram shows the interaction with J1939Rm and CanIf when a

«module» J1939Nm

ref

ref

J1939Nm AC Transmission

J1939Nm AC Transmission

J1939Nm\_RxIndication()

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

<span id="page-35-0"></span>**9.3 Request for AddressClaimed**

request for AddressClaimed is handled.

J1939Nm\_RequestIndication()

J1939Nm\_RequestIndication()

36 of 57 Document ID 612:AUTOSAR\_SWS\_SAEJ1939NetworkManagement - AUTOSAR confidential -

**Figure 4: Request for the AddressClaimed PG**

AUTOSAR CP R19-11

AddressClaimed

CannotClaimAddress

«module» CanIf

«module» CanIf

CannotClaimAddress

AddressClaimed

<span id="page-36-0"></span>**10 Configuration specification**

the SWS BSW General [\[4\].](#page-7-2)

<span id="page-36-1"></span>module.

chapters [7](#page-12-0) and [8.](#page-22-0)

J1939Nm:

Network Management module.

In general, this chapter defines configuration parameters and their clustering into

parameters, refer to the chapter 10.1 "Introduction to configuration specification" in

Section [10.1](#page-36-1) specifies the structure (containers) and the parameters of the J1939

Section [10.2](#page-55-0) gives hints on how to configure the NM interface to support J1939Nm.

The following sections summarize all configuration parameters of the J1939 Network

The following pictures show an overview of the configuration parameters available for

Management module. The detailed meaning of the parameters is described in

Section [10.3](#page-56-0) specifies published information of the J1939 Network Management

**10.1Containers and configuration parameters**

containers. For general information about the definition of containers and

37 of 57 Document ID 612:AUTOSAR\_SWS\_SAEJ1939NetworkManagement - AUTOSAR confidential -

+parameter

J1939NmDevErrorDetect: EcucBooleanParamDef defaultValue = false

J1939NmMainFunctionPeriod: EcucFloatParamDef max = INF min = 0 defaultValue = 0.01

J1939NmBusOffDelayTickPeriod: EcucFloatParamDef

J1939NmGatewaySupport: EcucBooleanParamDef

min = 0 max = INF defaultValue = 0.02 lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

+subContainer

**Figure 5: Configuration container J1939Nm**

+subContainer

+subContainer

+parameter

+parameter

+parameter

+parameter

+parameter

J1939NmChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

J1939NmNode: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

J1939NmSharedAddressSpace: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

J1939NmExternalNode: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

J1939NmVersionInfoApi: EcucBooleanParamDef defaultValue = false

J1939Nm: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

J1939NmGeneral: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

+container

+container

J1939NmConfigSet: EcucParamConfContainerDef

38 of 57 Document ID 612:AUTOSAR\_SWS\_SAEJ1939NetworkManagement - AUTOSAR confidential -

AUTOSAR CP R19-11

J1939NmSharedChannelRef: EcucReferenceDef lowerMultiplicity = 2 upperMultiplicity = \*

+reference

+destination

J1939NmUserCallout: EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = 1

ComMChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 256

J1939NmTxPduId: EcucIntegerParamDef min = 0 max = 65535 symbolicNameValue = true

+destination

J1939NmTxPduRef: EcucReferenceDef

J1939NmRxPduRef: EcucReferenceDef

+reference

+reference

**Figure 6: Configuration container J1939NmChannel**

+reference

+parameter

+reference

+parameter

J1939NmRxPduId: EcucIntegerParamDef min = 0 max = 65535 symbolicNameValue = true

> J1939NM\_E\_ADDRESS\_LOST: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1 requiresSymbolicNameValue = true

+destination

+destination

+destination

+destination

J1939NmNodeRef: EcucReferenceDef

J1939NmChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

J1939NmComMNetworkHandleRef: EcucReferenceDef requiresSymbolicNameValue = true J1939NmTxPdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

J1939NmRxPdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+subContainer

+subContainer

+reference

+parameter

+subContainer

J1939NmChannelUsesAddressArbitration: EcucBooleanParamDef defaultValue = True lowerMultiplicity = 1 upperMultiplicity = 1

J1939NmNodeSpecificDemEventParameterRefs: EcucParamConfContainerDef

lowerMultiplicity = 0 upperMultiplicity = \*

39 of 57 Document ID 612:AUTOSAR\_SWS\_SAEJ1939NetworkManagement - AUTOSAR confidential -

AUTOSAR CP R19-11

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

> DemEventParameter: EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 1

J1939NmNode: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

J1939NmChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

> J1939NmNodeId: EcucIntegerParamDef

symbolicNameValue = true

min = 0 max = 255

J1939NmNode: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

40 of 57 Document ID 612:AUTOSAR\_SWS\_SAEJ1939NetworkManagement - AUTOSAR confidential -

J1939NmNodePreferredAddress: EcucIntegerParamDef

J1939NmNodeChannelRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = \*

J1939NmNodeStartUpDelay: EcucBooleanParamDef defaultValue = True

EcucIntegerParamDef

EcucIntegerParamDef

EcucIntegerParamDef

EcucIntegerParamDef

**Figure 7: Configuration container J1939NmNode**

max = 7 J1939NmNodeNameVehicleSystem:

J1939NmNodeNameFunction: max = 15

max = 31 J1939NmNodeNameECUInstance:

J1939NmNodeNameIdentityNumber: max = 2047

+parameter

+parameter

min = 0 max = 253

+parameter

+parameter

+parameter

+parameter

+reference

min = 0

min = 0 max = 255

min = 0 max = 7

+parameter

+parameter

min = 0 max = 2097151 AUTOSAR CP R19-11

J1939NmNodeNameArbitraryAddressCapable: EcucBooleanParamDef

EcucIntegerParamDef

J1939NmNodeNameFunctionInstance: EcucIntegerParamDef

J1939NmNodeNameManufacturerCode: EcucIntegerParamDef

J1939NmNodeNameIndustryGroup: EcucIntegerParamDef

min = 0

min = 0

min = 0

min = 0

max = 127 J1939NmNodeNameVehicleSystemInstance:

+parameter

+parameter

+parameter

+destination

+parameter

J1939NmExternalNodeId: EcucIntegerParamDef

J1939NmExternalNodeNameECUInstance: EcucIntegerParamDef

EcucIntegerParamDef

J1939NmExternalNodeNameIndustryGroup: EcucIntegerParamDef

J1939NmExternalNodeNameVehicleSystem: EcucIntegerParamDef

J1939NmExternalNodeNameVehicleSystemInstance: EcucIntegerParamDef

J1939NmExternalNodeGatewayedChannelRef: EcucReferenceDef

J1939NmExternalNodeChannelRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = \*

> lowerMultiplicity = 0 upperMultiplicity = \*

**Figure 8: Configuration container J1939NmExternalNode**

max = 255 J1939NmExternalNodeNameFunctionInstance:

min = 0 max = 65535 symbolicNameValue = true

+parameter

min = 0 max = 7

min = 0 max = 31

min = 0 max = 7

> min = 0 max = 127

min = 0 max = 15

+parameter

+parameter

+reference

+reference

*SWS Item* **ECUC\_J1939Nm\_00028 :** 

*Module Name J1939Nm*

+parameter

+parameter

+parameter

J1939NmExternalNode: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

<span id="page-40-0"></span>**10.1.1 J1939Nm**

41 of 57 Document ID 612:AUTOSAR\_SWS\_SAEJ1939NetworkManagement - AUTOSAR confidential -

*Module Description* Configuration of the J1939 Network Management module.

AUTOSAR CP R19-11

J1939NmExternalNodeNameArbitraryAddressCapable: EcucBooleanParamDef

J1939NmExternalNodeNameFunction: EcucIntegerParamDef

J1939NmExternalNodeNameIdentityNumber: EcucIntegerParamDef

J1939NmExternalNodeNameManufacturerCode: EcucIntegerParamDef

J1939NmExternalNodePreferredAddress: EcucIntegerParamDef

> J1939NmChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+destination

min = 0

min = 0 max = 2097151

+parameter

+parameter

+parameter

+parameter

+parameter

min = 0 max = 2047

> min = 0 max = 253

+destination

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

*Parent Container* J1939Nm

*Included Containers* 

<span id="page-41-0"></span>**10.1.2 J1939NmGeneral**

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

*SWS Item* **ECUC\_J1939Nm\_00003 :**  *Name* J1939NmDevErrorDetect

*Multiplicity* false *Post-Build Variant Value* false

*Multiplicity Configuration* 

42 of 57 Document ID 612:AUTOSAR\_SWS\_SAEJ1939NetworkManagement - AUTOSAR confidential -

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Description* Call cycle in seconds of J1939Nm\_MainFunction.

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

*SWS Item* **ECUC\_J1939Nm\_00002 :** 

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*Parent Container* J1939NmGeneral

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_J1939Nm\_00004 :**  *Name* J1939NmMainFunctionPeriod

*SWS Item* **ECUC\_J1939Nm\_00032 :**  *Name* J1939NmUserCallout *Parent Container* J1939NmGeneral

*Type* EcucFunctionNameDef

*SWS Item* **ECUC\_J1939Nm\_00036 :**  *Name* J1939NmGatewaySupport

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Pre-processor switch for enabling the <User\_AddressClaimedIndication> and defining the name of the callout function.

*Description* Enables/disables support for claiming the addresses of routed messages.

43 of 57 Document ID 612:AUTOSAR\_SWS\_SAEJ1939NetworkManagement - AUTOSAR confidential -

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

Logical node implemented in another ECU. Configures potential communication partners. If this container is connected to more than one channel, the external ECU is

Set of J1939NmChannels that share a common address space. Address claims will be routed between these

linked to the local ECU by each of these channels.

*Name* J1939NmVersionInfoApi *Parent Container* J1939NmGeneral

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_J1939Nm\_00027 :**  *Container Name* J1939NmConfigSet

*Container Name Multiplicity Scope / Dependency* 

0..\*

*Multiplicity* 1

*No Included Containers* 

<span id="page-43-0"></span>**10.1.3 J1939NmConfigSet**

*Configuration Parameters* 

J1939NmSharedAddressSpac

*Post-Build Variant* 

*Class* 

*Multiplicity* true

*Multiplicity Configuration* 

*Configuration Parameters* 

e

*Included Containers* 

*Parent Container* J1939Nm

J1939NmExternalNode 0..\*

<span id="page-43-1"></span>**10.1.4 J1939NmSharedAddressSpace**

*Parent Container* J1939NmConfigSet

*SWS Item* **ECUC\_J1939Nm\_00037 :**  *Container Name* J1939NmSharedAddressSpace

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Description* Pre-processor switch for enabling version info API support.

*Link time* -- *Post-build time* --

*Description* This container contains the configuration parameters and sub containers of

the AUTOSAR J1939Nm module.

J1939NmChannel 1..\* Physical CAN channel handled by J1939Nm.

J1939NmNode 1..\* Logical node representing one function handled by J1939Nm.

channels.

*Value Configuration Class Pre-compile time* X All Variants

44 of 57 Document ID 612:AUTOSAR\_SWS\_SAEJ1939NetworkManagement - AUTOSAR confidential -

*Description* Set of J1939NmChannels that share a common address space. Address claims will be routed between these channels.

> *Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*SWS Item* **ECUC\_J1939Nm\_00038 :**  *Name* J1939NmSharedChannelRef *Parent Container* J1939NmSharedAddressSpace

*Type* Reference to [ J1939NmChannel ]

*Multiplicity* 2..\*

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_J1939Nm\_00005 :** 

*SWS Item* **ECUC\_J1939Nm\_00035 :** 

*Parent Container* J1939NmChannel

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_J1939Nm\_00008 :** 

*Name* J1939NmComMNetworkHandleRef

*Description* Physical CAN channel handled by J1939Nm.

*Name* J1939NmChannelUsesAddressArbitration

claims of other nodes.

react to other address claims.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

nodes.

*Container Name* J1939NmChannel *Parent Container* J1939NmConfigSet

*No Included Containers* 

<span id="page-44-0"></span>**10.1.5 J1939NmChannel**

*Multiplicity* true

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* true *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Post-Build Variant* 

*Class* 

*Post-Build Variant* 

*Class* 

*Description* Reference to a channel that belongs to the shared address space.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

claim, and whether they react to contending address claims of other

True: The initial address claim is sent, and the node reacts to address

False: The node only sends an address claim upon request, and does not

45 of 57 Document ID 612:AUTOSAR\_SWS\_SAEJ1939NetworkManagement - AUTOSAR confidential -

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Description* Defines whether the nodes attached to this channel use an initial address

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

references.

CAN\_ID\_32.

CAN\_ID\_32.

Contains the configuration of the PDU used to transmit the

AddressClaimed PG. This PDU produces a meta data item of type

Container for the references to

DemEventParameter elements related to one J1939NmNode which shall be invoked using the API Dem\_SetEventStatus in case

Contains the configuration of the PDU used to receive the AddressClaimed PG. This PDU consumes a meta data item of type

Contains the configuration of the PDU used to transmit the AddressClaimed PG. This PDU produces a meta data item of type

the corresponding error occurs. The EventId is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can be extended by vendor-specific error

*Description* Reference to the channel defined by the ComMChannel providing access to the unique channel index ComMChannelId.

0..\*

*Type* Symbolic name reference to [ ComMChannel ]

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Container Name Multiplicity Scope / Dependency* 

*Parent Container* J1939NmChannel

*Multiplicity* 1

*Included Containers* 

<span id="page-45-0"></span>**10.1.6 J1939NmTxPdu**

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Range* 0 .. 65535

*Description* 

s

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

J1939NmNodeSpecificDemEventParameterRef

J1939NmRxPdu 1

J1939NmTxPdu 1

*SWS Item* **ECUC\_J1939Nm\_00009 :** 

*SWS Item* **ECUC\_J1939Nm\_00011 :** 

CAN\_ID\_32.

*Description* The PDU identifier used for TxConfirmation from CanIf.

*Value Configuration Class Pre-compile time* X All Variants

*Container Name* J1939NmTxPdu *Parent Container* J1939NmChannel

*Name* J1939NmTxPduId *Parent Container* J1939NmTxPdu

46 of 57 Document ID 612:AUTOSAR\_SWS\_SAEJ1939NetworkManagement - AUTOSAR confidential -

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Contains the configuration of the PDU used to receive the AddressClaimed

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

PG. This PDU consumes a meta data item of type CAN\_ID\_32.

*Description* Reference to the Pdu object representing the PDU.

*Scope / Dependency* scope: ECU

*Multiplicity* 1

*No Included Containers* 

<span id="page-46-0"></span>**10.1.7 J1939NmRxPdu**

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Post-Build Variant Value* false

*Range* 0 .. 65535

*Scope / Dependency* scope: ECU

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_J1939Nm\_00012 :** 

*SWS Item* **ECUC\_J1939Nm\_00010 :** 

*SWS Item* **ECUC\_J1939Nm\_00014 :** 

*SWS Item* **ECUC\_J1939Nm\_00013 :** 

*Name* J1939NmRxPduRef *Parent Container* J1939NmRxPdu

*Type* Reference to [ Pdu ]

*Description* The PDU identifier used for RxIndication from CanIf.

*Value Configuration Class Pre-compile time* X All Variants

*Description* Reference to the Pdu object representing the PDU.

*Container Name* J1939NmRxPdu *Parent Container* J1939NmChannel

*Name* J1939NmRxPduId *Parent Container* J1939NmRxPdu

*Name* J1939NmTxPduRef *Parent Container* J1939NmTxPdu

*Type* Reference to [ Pdu ]

47 of 57 Document ID 612:AUTOSAR\_SWS\_SAEJ1939NetworkManagement - AUTOSAR confidential -

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

Container for the references to DemEventParameter elements related to

Dem\_SetEventStatus in case the corresponding error occurs. The EventId is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can be

one J1939NmNode which shall be invoked using the API

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

extended by vendor-specific error references.

*Description* Reference to the DemEventParameter which shall be issued when the ECU failed to claim one of its addresses.

*Scope / Dependency* scope: local

<span id="page-47-0"></span>**10.1.8 J1939NmNodeSpecificDemEventParameterRefs**

*Container Name* J1939NmNodeSpecificDemEventParameterRefs

*Parent Container* J1939NmNodeSpecificDemEventParameterRefs

*Type* Symbolic name reference to [ DemEventParameter ]

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X All Variants

*Parent Container* J1939NmNodeSpecificDemEventParameterRefs

*SWS Item* **ECUC\_J1939Nm\_00006 :** 

*SWS Item* **ECUC\_J1939Nm\_00007 :**  *Name* J1939NM\_E\_ADDRESS\_LOST

*SWS Item* **ECUC\_J1939Nm\_00053 :** 

*Description* Reference to J1939NmNode.

*Type* Reference to [ J1939NmNode ]

*Name* J1939NmNodeRef

*Parent Container* J1939NmChannel

*No Included Containers* 

*Description* 

*Class* 

*Post-Build Variant* 

*Multiplicity* true

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 1

*Multiplicity* 1

*No Included Containers* 

*Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

48 of 57 Document ID 612:AUTOSAR\_SWS\_SAEJ1939NetworkManagement - AUTOSAR confidential -

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

<span id="page-48-0"></span>**10.1.9 J1939NmNode**

*Post-Build Variant* 

*Class* 

*Multiplicity* true

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 1

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Range* 0 .. 7 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Parent Container* J1939NmNode

*Scope / Dependency* scope: local

*Parent Container* J1939NmNode

*SWS Item* **ECUC\_J1939Nm\_00015 :** 

*SWS Item* **ECUC\_J1939Nm\_00030 :** 

*Description* Unique identifier of this node.

*SWS Item* **ECUC\_J1939Nm\_00018 :** 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_J1939Nm\_00024 :** 

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_J1939Nm\_00022 :** 

*Name* J1939NmNodeNameECUInstance

*Value Configuration Class Pre-compile time* X All Variants

*Name* J1939NmNodeNameArbitraryAddressCapable

*Value Configuration Class Pre-compile time* X All Variants

*Description* ECU Instance field of the NAME of this node.

*Name* J1939NmNodeId *Parent Container* J1939NmNode

*Description* Logical node representing one function handled by J1939Nm.

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Link time* -- *Post-build time* --

*Description* Arbitrary Address Capable field of the NAME of this node.

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Container Name* J1939NmNode *Parent Container* J1939NmConfigSet

49 of 57 Document ID 612:AUTOSAR\_SWS\_SAEJ1939NetworkManagement - AUTOSAR confidential -

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Name* J1939NmNodeNameFunction

*Description* Function field of the NAME of this node.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Parent Container* J1939NmNode

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_J1939Nm\_00023 :** 

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_J1939Nm\_00026 :** 

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_J1939Nm\_00019 :** 

*Type* EcucIntegerParamDef

*Name* J1939NmNodeNameIndustryGroup

*Description* Industry Group field of the NAME of this node.

*Name* J1939NmNodeNameIdentityNumber

*Description* Identity Number field of the NAME of this node.

*Name* J1939NmNodeNameFunctionInstance

*Description* Function Instance field of the NAME of this node.

*Multiplicity* 1

*Multiplicity* 1

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Range* 0 .. 7 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Range* 0 .. 31 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Parent Container* J1939NmNode

*Range* 0 .. 2097151

*Scope / Dependency* scope: local

*Parent Container* J1939NmNode

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Parent Container* J1939NmNode

50 of 57 Document ID 612:AUTOSAR\_SWS\_SAEJ1939NetworkManagement - AUTOSAR confidential -

*SWS Item* **ECUC\_J1939Nm\_00025 :** 

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_J1939Nm\_00021 :** 

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_J1939Nm\_00020 :** 

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_J1939Nm\_00016 :**  *Name* J1939NmNodePreferredAddress

*Type* EcucIntegerParamDef

*Name* J1939NmNodeNameVehicleSystem

*Description* Vehicle System field of the NAME of this node.

*Name* J1939NmNodeNameVehicleSystemInstance

*Description* Vehicle System Instance field of the NAME of this node.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Source address of this node used for address claiming.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Parent Container* J1939NmNode

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Multiplicity* 1

*Multiplicity* 1

*Range* 0 .. 253 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: ECU

*Range* 0 .. 15 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Parent Container* J1939NmNode

*Range* 0 .. 127 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Parent Container* J1939NmNode

*Range* 0 .. 2047

*Scope / Dependency* scope: local

*Parent Container* J1939NmNode

*Name* J1939NmNodeNameManufacturerCode

*Description* Manufacturer Code field of the NAME of this node.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

51 of 57 Document ID 612:AUTOSAR\_SWS\_SAEJ1939NetworkManagement - AUTOSAR confidential -

transmission of the initial AddressClaimed, depending on the configured

Please note: According to J1939/81, the 250ms delay is not required for single address CAs with desired source addresses in the ranges 0..127 or

J1939NmNodePreferredAddress. If disabled, the node will start

*Pre-compile time* X VARIANT-PRE-COMPILE

Logical node implemented in another ECU. Configures potential

communication partners. If this container is connected to more than one channel, the external ECU is linked to the local ECU by each of these

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Description* If enabled, the node will start communication after a delay of 250ms after

communication immediately at network start-up.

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

*Parent Container* J1939NmNode

*Multiplicity* 1

*Default value* true *Post-Build Variant Value* false

*Multiplicity* 1..\*

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

<span id="page-51-0"></span>**10.1.10 J1939NmExternalNode**

*SWS Item* **ECUC\_J1939Nm\_00039 :**  *Container Name* J1939NmExternalNode *Parent Container* J1939NmConfigSet

channels.

*Multiplicity Configuration* 

*No Included Containers* 

*Description* 

*Class* 

*Post-Build Variant* 

*Multiplicity* false

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*Scope / Dependency* scope: local

*Parent Container* J1939NmNode

52 of 57 Document ID 612:AUTOSAR\_SWS\_SAEJ1939NetworkManagement - AUTOSAR confidential -

*Link time* --

*Pre-compile time* X All Variants

*Post-build time* --

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Link time* -- *Post-build time* --

*Description* Arbitrary Address Capable field of the NAME of this external node.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME

*Name* J1939NmExternalNodeNameArbitraryAddressCapable

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Multiplicity* 1

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* true

*Range* 0 .. 7 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Range* 0 .. 65535

*Scope / Dependency* scope: ECU

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_J1939Nm\_00040 :**  *Name* J1939NmExternalNodeId *Parent Container* J1939NmExternalNode

*SWS Item* **ECUC\_J1939Nm\_00041 :** 

*Parent Container* J1939NmExternalNode

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_J1939Nm\_00042 :** 

*Parent Container* J1939NmExternalNode

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_J1939Nm\_00043 :** 

*Parent Container* J1939NmExternalNode

*Type* EcucIntegerParamDef

*Name* J1939NmExternalNodeNameFunction

*Description* Function field of the NAME of this external node.

*Name* J1939NmExternalNodeNameECUInstance

*Description* ECU Instance field of the NAME of this external node.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Unique identifier of this external node.

*Value Configuration Class Pre-compile time* X All Variants

53 of 57 Document ID 612:AUTOSAR\_SWS\_SAEJ1939NetworkManagement - AUTOSAR confidential -

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Scope / Dependency* scope: local

*Multiplicity* 1

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Range* 0 .. 2047

*Range* 0 .. 7 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Range* 0 .. 31 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Range* 0 .. 2097151

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_J1939Nm\_00044 :** 

*Parent Container* J1939NmExternalNode

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_J1939Nm\_00045 :** 

*Parent Container* J1939NmExternalNode

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_J1939Nm\_00046 :** 

*Parent Container* J1939NmExternalNode

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_J1939Nm\_00047 :** 

*Parent Container* J1939NmExternalNode

*Type* EcucIntegerParamDef

*Name* J1939NmExternalNodeNameFunctionInstance

*Name* J1939NmExternalNodeNameIdentityNumber

*Name* J1939NmExternalNodeNameIndustryGroup

*Description* Industry Group field of the NAME of this external node.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Manufacturer Code field of the NAME of this external node.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Name* J1939NmExternalNodeNameManufacturerCode

*Description* Identity Number field of the NAME of this external node.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Function Instance field of the NAME of this external node.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

54 of 57 Document ID 612:AUTOSAR\_SWS\_SAEJ1939NetworkManagement - AUTOSAR confidential -

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Scope / Dependency* scope: local

*Multiplicity* 1

*Multiplicity* 1

*Multiplicity* 1

*Range* 0 .. 253 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: ECU

*Multiplicity* 1..\*

*Multiplicity* true *Post-Build Variant Value* true

*Post-Build Variant* 

*Range* 0 .. 15 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Range* 0 .. 127 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_J1939Nm\_00048 :** 

*Parent Container* J1939NmExternalNode

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_J1939Nm\_00050 :** 

*Parent Container* J1939NmExternalNode

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_J1939Nm\_00049 :** 

*Parent Container* J1939NmExternalNode

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_J1939Nm\_00051 :** 

*Parent Container* J1939NmExternalNode

*Name* J1939NmExternalNodeChannelRef

to.

*Type* Reference to [ J1939NmChannel ]

*Name* J1939NmExternalNodePreferredAddress

*Description* Source address of this external node.

*Name* J1939NmExternalNodeNameVehicleSystem

*Description* Vehicle System field of the NAME of this external node.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Vehicle System Instance field of the NAME of this external node.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Name* J1939NmExternalNodeNameVehicleSystemInstance

55 of 57 Document ID 612:AUTOSAR\_SWS\_SAEJ1939NetworkManagement - AUTOSAR confidential -

*Description* Reference to the channels of the local ECU this external node has access

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

shall be gatewayed. The address claim from the external node will be

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Description* Reference to the channels on which messages to/from this external node

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

replicated on these channels.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Multiplicity* 0..\*

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

<span id="page-55-0"></span>**10.2Configuration of NM Interface**

NmActiveCoordinator: False

NmNodeIdEnabled: False

 NmPassiveModeEnabled: False NmRemoteSleepIndEnabled: False

 NmSynchronizingNetwork: False NmUserDataEnabled: False

NmStateReportSignalRef: <undefined>

 NmShutdownDelayTimer: 0.0 NmStateReportEnabled: False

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

*Class* 

56 of 57 Document ID 612:AUTOSAR\_SWS\_SAEJ1939NetworkManagement - AUTOSAR confidential -

The J1939 Network Management module relies on the following channel

For details, refer to the chapter 10.3 "Published Information" in the SWS BSW

<span id="page-56-0"></span>**10.3Published Information**

General [\[4\].](#page-7-2)

57 of 57 Document ID 612:AUTOSAR\_SWS\_SAEJ1939NetworkManagement - AUTOSAR confidential -