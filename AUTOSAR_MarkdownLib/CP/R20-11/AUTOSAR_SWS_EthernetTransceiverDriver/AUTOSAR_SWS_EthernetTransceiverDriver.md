EthTrcvGetTransceiverModeApi and EthTrcvSetTransceiverModeApi

Eth\_GeneralTypes removed from

 Introduction WakeOnDataLine Introduction 10BASE-T1S

 Uniformatisation Eth\_Mode Type Changed Document Status from

 Explicite transceiver link control Support of host controllers with

Minor corrections and adaptions

Improved Switch integration

 Configuration via Switch or Mii 100BASE-T1 test mode support

EthTrcv\_TransceiverInit functionality

merged into EthTrcv\_Init API Development Error Tracer renamed

to Default Error Tracer

Asynchronous API Ethernet Wakeup Support

Change from Synchronous to

2500Mbit Ethernet Support

Cable Diagnostic

Final to published

multiple cores

imported module list

1 of 89 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver

**Document Change History**

Transceiver Driver

**Document Title** Specification of Ethernet

obsolete

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

2020-11-30 R20-11 AUTOSAR

**Document Identification No** 431

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R20-11

**Part of AUTOSAR Standard** Classic Platform

2019-11-28 R19-11 AUTOSAR

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

Introduction of Eth\_GeneralTypes.h

asynchronous implementation

Removed chapter(s) on change

EthTrcv\_GetVersionInfo revised

Further post-build configurable

'Instance ID' removed from Version

EthTrcv\_GetVersionInfo API) Additional development error in EthTrcv\_GetVersionInfo API Improved description of 'XxxCtrlIdx'

 Specification of behaviour for state switch into already active state

 Configuration enhanced by additional parameter EthTrcvWaitCount

Support of API deviation for

1000 kbit Ethernet Support

Editorial changes

documentation

parameters

Info (concerns

semantics

Initial Release

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

Administration

Administration

Release Management

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

2 of 89 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver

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

3 of 89 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver

Currently, chapter [5](#page-12-0) [Dependencies to other modules](#page-12-0) does not describe the versions

of dependent modules. Thus, a version check will extend the chapter.

**Known Limitations**

6 of 89 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver

<span id="page-6-0"></span>**1 Introduction and functional overview**

*Communication Drivers*.

communication transceiver.

AUTOSAR Basic Software module Ethernet Transceiver Driver.

This indicates the main task of the Ethernet Transceiver Driver:

configuration parameter of the Ethernet Interface.

<span id="page-6-1"></span>**Figure 1.1: Ethernet stack module overview**

This specification specifies the functionality, API and the configuration of the

belongs to the *Microcontroller Abstraction Layer*, or more precisely, to the

In the AUTOSAR Layered Software Architecture, the Ethernet Transceiver Driver

Provide to the upper layer (Ethernet Interface) a hardware independent interface comprising multiple equal transceivers. This interface shall be uniform for all

transceivers. Thus, the upper layer (Ethernet Interface) may access the underlying bus system in a uniform manner. The configuration of the Ethernet Transceiver Driver however is bus specific, since it takes into account the specific features of the

A single Ethernet Transceiver Driver module supports only one type of transceiver hardware, but several transceivers of the same type. The Ethernet Transceiver Driver's prefix requires a unique namespace. The Ethernet Interface can access different Ethernet controller types using different Ethernet Transceiver Drivers using this prefix. The decision which driver to use to access a particular transceiver is a

[Figure 1.1](#page-6-1) depicts the lower part of the Ethernet stack. One Ethernet Interface accesses several transceivers using one or several Ethernet Transceiver Drivers.

7 of 89 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver

Note: The Ethernet Transceiver Driver is specified in a way that allows for object code delivery of the code module, following the "one-fits-all" principle, i.e. the entire configuration of the Ethernet Interface can be carried out without modifying any source code. Thus, the configuration of the Ethernet Transceiver Driver can be carried out largely without detailed knowledge of the Ethernet Transceiver Driver

software.

8 of 89 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver

<span id="page-8-0"></span>**2 Acronyms and abbreviations**

*Description:*

MCG Module Configuration Generator

PLCA Physical Layer Collision Avoidance

OA TC10 Open Alliance TC10 (see [23])

Eth Ethernet Controller Driver (AUTOSAR BSW module)

EthTrcv Ethernet Transceiver Driver (AUTOSAR BSW module)

MII Media Independent Interface (standardized Interface provided by

Ethernet controllers to access Ethernet transceivers, see [\[21\]](#page-10-2))

EthIf Ethernet Interface (AUTOSAR BSW module)

EC Ethernet controller ET Ethernet transceiver

P2P Point-to-Point

TO Transmit Opportunity

*Abbreviation / Acronym:*

9 of 89 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver

<span id="page-9-0"></span>**3 Related documentation**

[1] List of Basic Software Modules AUTOSAR\_TR\_BSWModuleList.pdf

[2] Layered Software Architecture

AUTOSAR\_SRS\_BSWGeneral.pdf

AUTOSAR\_SWS\_COM.pdf

AUTOSAR\_SRS\_Ethernet.pdf

[4] Specification of Communication

[6] Specification of Ethernet Interface AUTOSAR\_SWS\_EthernetInterface.pdf

[9] Specification of Socket Adapter AUTOSAR\_SWS\_SocketAdapter.pdf

[11] Specification of PDU Router AUTOSAR\_SWS\_PDURouter.pdf

[12] BSW Scheduler Specification AUTOSAR\_SWS\_Scheduler.pdf

[13] Specification of ECU Configuration AUTOSAR\_TPS\_ECUConfiguration.pdf

[14] Specification of Memory Mapping AUTOSAR\_SWS\_MemoryMapping.pdf

[15] Specification of Standard Types AUTOSAR\_SWS\_StandardTypes.pdf

<span id="page-9-2"></span>[16] Specification of Default Error Tracer AUTOSAR\_SWS\_ DefaultErrorTracer.pdf

[7] Specification of Ethernet State Manager AUTOSAR\_SWS\_EthernetStateManager.pdf

[10] Specification of UDP Network Management AUTOSAR\_SWS\_UDPNetworkManagement.pdf

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

[5] Requirements on Ethernet Support in AUTOSAR

[3] AUTOSAR General Requirements on Basic Software Modules

<span id="page-9-1"></span>**3.1 Input documents** 

10 of 89 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver

[17] Specification of Diagnostics Event Manager

[19] General Specification of Basic Software Modules

AUTOSAR\_SWS\_DiagnosticEventManager

[18] Specification of ECU State Manager AUTOSAR\_SWS\_ECUStateManager.pdf

**3.2 Related standards and norms**

[20] IEC 7498-1 The Basic Model, IEC Norm, 1994

<span id="page-10-1"></span><http://www.opensig.org/Automotive-Ethernet-Specifications/>

BSW General), which is also valid for Ethernet Transceiver Driver.

required specification for Ethernet Transceiver Driver.

<span id="page-10-0"></span>AUTOSAR\_SWS\_BSWGeneral.pdf

<span id="page-10-2"></span>[21] IEEE 802.3-2006

[22] IEEE 802.3cg-2019

**3.3 Related specification**

11 of 89 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver

[23] OPEN ALLIANCE Sleep/Wake-up Specification Version 2.0 (Rel Feb 21, 2017),

AUTOSAR provides a General Specification on Basic Software modules [19] (SWS

Thus, the specification SWS BSW General shall be considered as additional and

<span id="page-11-0"></span>**4 Constraints and assumptions**

**4.2 Applicability to car domains**

demanding use cases, i.e. for low data rates.

<span id="page-11-2"></span>execution. The execution must not be pre-empted by itself.

The Ethernet Transceiver Driver module is only able to handle a single thread of

The [Ethernet BSW stack](#page-15-1) is intended to be used wherever high data rates are required but no hard real-time is required. Of course, it can also be used for less-

<span id="page-11-1"></span>**4.1 Limitations**

12 of 89 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver

<span id="page-12-0"></span>**5 Dependencies to other modules**

Modules that use Ethernet Transceiver Driver module:

Modules used by the Ethernet Transceiver Driver module:

Ethernet Interface (EthIf)

Interface (MII).

initialization.

Dependencies to other Modules:

module.

This chapter lists the modules interacting with the Ethernet Transceiver Driver

On certain systems the transceiver might share resources with other

care of configuring those components but requires their preceding

Ethernet Controller Driver (Eth) for transceiver access via Media Independent

components (e.g. the MCU, Port), and may depend on their configuration. If those resources are within scope of the other modules (e.g. PLL configuration, memory mapping, etc.) the Ethernet Transceiver Driver module does not take

13 of 89 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver

SWS\_EthTrcv\_00029, SWS\_EthTrcv\_00030,

SWS\_EthTrcv\_00124, SWS\_EthTrcv\_00139

SWS\_EthTrcv\_00135, SWS\_EthTrcv\_00146, SWS\_EthTrcv\_00185, SWS\_EthTrcv\_00186,

SWS\_EthTrcv\_00110, SWS\_EthTrcv\_00114, SWS\_EthTrcv\_00115, SWS\_EthTrcv\_00118, SWS\_EthTrcv\_00183, SWS\_EthTrcv\_00184, SWS\_EthTrcv\_00185, SWS\_EthTrcv\_00191

SWS\_EthTrcv\_00147, SWS\_EthTrcv\_00149, SWS\_EthTrcv\_91001, SWS\_EthTrcv\_91002, SWS\_EthTrcv\_91003, SWS\_EthTrcv\_91004, SWS\_EthTrcv\_91005, SWS\_EthTrcv\_91006, SWS\_EthTrcv\_91007, SWS\_EthTrcv\_91008, SWS\_EthTrcv\_91009, SWS\_EthTrcv\_91010

SWS\_EthTrcv\_00059, SWS\_EthTrcv\_00174

SWS\_EthTrcv\_00180, SWS\_EthTrcv\_00181, SWS\_EthTrcv\_00182, SWS\_EthTrcv\_00193

SWS\_EthTrcv\_00042, SWS\_EthTrcv\_00184,

SWS\_EthTrcv\_00035

SWS\_EthTrcv\_00062

SWS\_EthTrcv\_91012

SWS\_EthTrcv\_00192

SWS\_EthTrcv\_00196

<span id="page-13-0"></span>**6 Requirements traceability**

SRS\_Eth\_00039 The Ethernet

SRS\_Eth\_00040 The Ethernet

SRS\_Eth\_00106 The Ethernet

SRS\_Eth\_00107 The Ethernet

SRS\_Eth\_00108 The Ethernet

SRS\_Eth\_00117 The Ethernet

SRS\_Eth\_00149 The Ethernet

SRS\_Eth\_00151 The Ethernet

SRS\_Eth\_00152 The Ethernet

SRS\_Eth\_00154 The Ethernet

**Requirement Description Satisfied by**

Transceiver Driver shall provide hardware configuration and intitialization.

Transceiver Driver shall provide access to

Transceiver Driver shall switch on/off wake up functionality at pre compile time.

Transceiver Driver shall support access to the wake up reason.

Transceiver Driver shall be able to wakeup an Ethernet network.

Transceiver Driver shall provide access to standardized hardware

Transceiver Driver shall provide 10BASE-

Transceiver Driver shall support a controlled link shutdown (sleep

Transceiver Driver shall be able to react on sleep request received from the

Transceiver Driver shall provide a

possibility to re-trigger

T1S support

request)

network.

features

the link state.

14 of 89 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver

SWS\_EthTrcv\_00194, SWS\_EthTrcv\_00195

a wake-up request.

Transceiver Driver shall provide a

possibility to re-trigger a sleep request.

SRS\_ModeMgm\_09267 - SWS\_EthTrcv\_00192

SRS\_Eth\_00155 The Ethernet

15 of 89 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver

**Ethernet Transceiver Driver Vendor C**

<span id="page-15-0"></span>**7 Functional specification**

several Ethernet Transceiver Drivers modules.

<span id="page-15-3"></span>**Figure 7.1: Basic Structure of the [Ethernet BSW stack](#page-15-1)**

indexing scheme as depicted in [Figure 7.2.](#page-16-1)

<span id="page-15-2"></span>**7.1.1 Indexing scheme**

As part of the AUTOSAR Layered Software Architecture according to [Figure 7.1,](#page-15-3) the Ethernet BSW modules also form a layered software stack. [Figure 7.1](#page-15-3) depicts the basic structure of this Ethernet BSW stack. The EthIf module accesses several transceivers using the Ethernet Transceiver Driver layer, which can be made up of

> **Ethernet Transceiver Driver Vendor B**

**Ethernet Interface**

ET Type A ET Type A ET Type B ET Type C ET Type C

Ethernet physical medium

<span id="page-15-1"></span>**7.1 Ethernet BSW stack**

**Ethernet Transceiver Driver Vendor A**

16 of 89 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver

Users of the Ethernet Transceiver Driver identify transceiver resources using an

AUTOSAR CP R20-11

Software

Hardware

17 of 89 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver

The Ethernet Transceiver Driver is using a zero-based index to abstract the access

This chapter lists requirements that shall be fulfilled by Ethernet Transceiver Driver

The Ethernet Interface module environment comprises all modules which are calling

The Ethernet Transceiver Driver module shall support pre-compile time, link time and

The header file *EthTrcv.h* shall include a software and specification version number.

The Ethernet Transceiver Driver module shall perform a consistency check between code files and header files based on pre-process-checking the version numbers of

for upper software layers. The parameter EthTrcv\_CtrlIdx within configuration

<span id="page-16-1"></span>**Figure 7.2: Ethernet Transceiver Driver indexing scheme**

corresponds to parameter TrcvIdx used in the API. ⌋()

interfaces of the Ethernet Interface module.

[SWS\_EthTrcv\_00003] ⌈

<span id="page-16-0"></span>**7.1.2 Requirements**

module implementations.

[SWS\_EthTrcv\_00004] ⌈

[SWS\_EthTrcv\_00005] ⌈

[SWS\_EthTrcv\_00006] ⌈

[SWS\_EthTrcv\_00007] ⌈

⌋()

post-build time configuration. ⌋()

related code files and header files. ⌋()

In case development error detection is enabled for the Ethernet Transceiver Driver module: The Ethernet Transceiver Driver module shall check API parameters for

The Ethernet Transceiver Driver module shall implement the API functions specified by the Ethernet Transceiver Driver SWS as real C-code functions and shall not

None of the Ethernet Transceiver Driver module header files shall define global

The Ethernet Transceiver Driver module shall provide an XML file that contains the

data, which is required for the SW identification (it shall contain the vendor identification, module ID and software version information), configuration and integration process. This file should describe vendor specific configuration parameters as well as it should contain recommended configuration parameter

The MCG shall read the ECU configuration description of the Ethernet Driver module(s). Ethernet Driver related configuration data is contained in the Ethernet

The MCG shall ensure the consistency of the generated configuration data. ⌋()

The configuration of the Ethernet Transceiver Driver module shall be calculated at ECU configuration time. None of the communication parameters shall be calculated

The start address of post-build time configuration data shall be passed during module

An assignment of those configuration classes to configuration parameters can be

A detailed description of all Ethernet Transceiver Driver related configuration

parameters can be found in chapter [10](#page-62-0) of this document.

validity and report detected errors to the DET. ⌋()

implement the API as macros for object code deliveries. ⌋()

DET API functions are specified in [\[16\].](#page-9-2)

[SWS\_EthTrcv\_00009] ⌈

[SWS\_EthTrcv\_00010] ⌈

[SWS\_EthTrcv\_00011] ⌈

[SWS\_EthTrcv\_00012] ⌈

[SWS\_EthTrcv\_00013] ⌈

[SWS\_EthTrcv\_00014] ⌈

[SWS\_EthTrcv\_00015] ⌈

found in chapter [10.](#page-62-0)

initialization (see chapter [8.3.1\)](#page-28-1). ⌋()

at runtime. ⌋()

Driver module configuration description. ⌋()

<span id="page-17-0"></span>**7.1.3 Configuration description**

variables. ⌋()

values. ⌋()

18 of 89 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver

<span id="page-18-0"></span>**7.1.4 Wake-up support**

(called during Power On)

[SWS\_EthTrcv\_00111]{DRAFT} ⌈

[SWS\_EthTrcv\_00112]{DRAFT} ⌈

wake up reason and store it. ⌋(SRS\_Eth\_00107)

**7.1.4.1 Wake-up and Sleep on dataline**

upper layer requests ETH\_MODE\_DOWN.

regarding the forwarding of a received wake-up:

[SWS\_EthTrcv\_00146] ⌈

manner.

the configuration.

CheckWakeup)

[SWS\_EthTrcv\_00110]{DRAFT} ⌈

The Ethernet Transceiver driver shall support wake up detection depending on the

**Note**: If the Ethernet Transceiver driver detects a wakeup it will map the wake-up reason provided by the Ethernet hardware (PHY) to wake-up events defined by EcuM. The Ethernet Transceiver driver will support the following scenarios:

- Sleeping ECU and sleeping network -> wake up detection via EthTrcv\_Init

EthTrcv\_MainFunction or wake up interrupt handler (checked by EcuM within

If the EthTrcv is requested with ETH\_MODE\_DOWN (e.g. low power mode), the Ethernet Transceiver driver shall enable the corresponding ICU channel (see EthTrcvIcuChannelRef) by calling Icu\_EnableNotification if configured. ⌋()

If the EthTrcv is requested with ETH\_MODE\_ACTIVE (e.g. normal mode), the Ethernet Transceiver driver shall disable the corresponding ICU channel (see EthTrcvIcuChannelRef) by calling Icu\_DisableNotification if configured. ⌋()

The wake up interrupt handler (if present) shall clear the interrupt and identify the

AUTOSAR supports OA TC10 compliant Ethernet hardware (PHY) (see [\[23\]](#page-10-0)). Such PHYs have the capability to transmit wake-up and sleep signals on the dataline. Wake-up on dataline will bring the connected communication partners from a lowpower sleep mode to a normal mode. Sleep on dataline will bring the connected communication partners from a normal mode to a low-power mode in a synchronized

The Ethernet Transceiver driver is requested to trigger a wake-up on the network if

The Ethernet transceiver driver is requested to trigger a sleep on the network if the

A wake-up on the network could be propagated to neighboring PHYs according to

the upper layer requests ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_REQUEST.

configuration parameter EthTrcvWakeUpSupport either not at all (ETHTRCV\_WAKEUP\_NOT\_SUPPORTED) or by interrupt

(ETHTRCV\_WAKEUP\_BY\_POLLING). ⌋(SRS\_Eth\_00108)

(ETHTRCV\_WAKEUP\_BY\_INTERRUPT) or by asynchronous check (ETHTRCV\_WAKEUP\_BY\_ASYNCHRONOUS\_CHECK) or by polling

- Awake ECU and sleeping network -> wake up detection via

19 of 89 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver

Therefore, the configuration contains particular parameter to configure the behaviour

- Forward a locally received wake-up from a neighboring PHY to the network

- Forward a received wake-up from the network to the neighboring PHY.

(EthTrcvWakeupLocalDetectionTime). Please note, local wake-up is triggered

- Define the time duration how long a wake-up is present on the used wake-up detection connection (e.g. I/O pins) for the connected neighboring PHYs

**Note**: If using OA TC10 compliant PHYs, then the ECU needs its own control of the power supply and should not rely on the PHY, since the INH will be switched off per

Physical Layer Collision Avoidance (PLCA) media access control specified by IEEE

This media access control mode is meant to be used in half-duplex and requires to be supported by the HW. This feature supported by specific HW (i.e. 10BASE-T1S) can be deactivated and in that case CSMA/CD is used for multidrop topologies. In this case, autonegociation is configured the same way as the others Ethernet PHY

Cable diagnostic measurement is triggered by calling EthTrcv\_RunCableDiagnostic.

EthTrcv\_GetCableDiagnosticsResult. If EthTrcv\_GetCableDiagnosticsResult return with other value then ETHTRCV\_CABLEDIAG\_PENDING, then the cable diagnostic

It is up to the caller to re-trigger cable diagnostic again, if the measurement failed by

If EthTrcv\_RunPortCableDiagnostic is called, EthTrcv has to ensure that the Ethernet hardware (PHY) is in a state to run the cable diagnostic by considering at least the

- the corresponding Ethernet transceiver is in state ETH\_MODE\_ACTIVE

If all pre conditions are fullfilled to run the cable diagnostic measurement, EthTrcv

The current state of the cable diagnostic measurement is polled by calling

Addtionally timing parameters are available to define the timing behaviour of used

- Define the time when a local wake-up on the used wake-up detection

connection (e.g. I/O pins) is evaluated and detected as valid

(EthTrcvWakeupForwardLocalEnabled);

by a connected neighboring PHY;

(EthTrcvWakeupLocalDurationTime).

specification (see [\[23\]](#page-10-0) Figure 1: PHY power mode sequence)

(see [\[22\]](#page-10-0)) allows several nodes to share the same medium.

Ethernet hardware (PHY):

<span id="page-19-0"></span>**7.1.5 PLCA support**

<span id="page-19-1"></span>**7.1.6 Handling of cable diagnostic**

returning ETHTRCV\_CABLEDIAG\_ERROR.

ETHTRCV\_LINK\_STATE\_DOWN

- the corresponding Ethernet transceiver is in state

types.

has finished.

following points:

[SWS\_EthTrcv\_00159] ⌈

(EthTrcvWakeupForwardRemoteEnabled).

20 of 89 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver

shall trigger the cable diagnostic measurement and set the state internally to ETHTRCV\_CABLEDIAG\_PENDING of the affected Ethernet transceiver. ⌋()

If EthTrcv\_GetCableDiagnosticsResult is called, the current state of the cable diagnostic measurement of the affected Ethernet transceiver shall be returned and

As long as the cable diagnostic measurement is running (internal cable diagnostic

state is ETHTRCV\_CABLEDIAG\_PENDING), a mode request (indicated by

EthTrcv\_TransceiverLinkStateRequest), respectively, shall be stored and not

As soon as the cable diagnostic meassurement has finished (internal cable

diagnostic state is different from ETHTRCV\_CABLEDIAG\_PENDING), EthTrcv shall execute the last mode request and link request, respectively, of the affected Ethernet

**Note**: Cable diagnostic measurement is triggered by a CDD that maintain the cable diagnostic result. The CDD should use the dedicated APIs of EthIf to execute the

- EthIf\_RunCableDiagnostic: For a single Ethernet transceiver which is not

- EthIf\_RunPortCableDiagnostic: For an Ethernet transceiver which is

Section 7.2 "Error Handling" of the document "General Specification of Basic

Software Modules" [19] describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which

Based on this foundation, the following section specifies particular errors arranged in

<span id="page-20-0"></span>Thus, the upper layer of the EthTrcv is either EthIf or an Ethernet switch.

stored per Ethernet transceiver as internal cable diagnostic state. ⌋()

EthTrcv\_SetTransceiverMode) and link request (indicated by

[SWS\_EthTrcv\_00160] ⌈

[SWS\_EthTrcv\_00161] ⌈

<span id="page-20-2"></span>[SWS\_EthTrcv\_00162] ⌈

cable diagnostic measurement:

**7.2 Error classification**

may occur in BSW modules.

<span id="page-20-1"></span>**7.2.1 Development Errors**

**[SWS\_EthTrcv\_00017]**⌈

the respective subsections below.

referenced by an Ethernet switch port;

referenced by an Ethernet switch port.

executed. ⌋()

transceiver. ⌋()

21 of 89 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver

*Type of error Related error code Error value*

Invalid transceiver index ETHTRCV\_E\_INV\_TRCV\_IDX 0x01

EthTrcv module was not initialized ETHTRCV\_E\_UNINIT 0x02

Invalid pointer in parameter list ETHTRCV\_E\_PARAM\_POINTER 0x03

Extended production errors are handled as events of the Diagnostic Event Manager.

Fail When access to the Ethernet Transceiver fails the module

Pass When access to the Ethernet Transceiver succeds the

shall report the extended production error with event status DEM\_EVENT\_STATUS\_PREFAILED to DEM.

module shall report the extended production error with event status DEM\_EVENT\_STATUS\_PREPASSED to

assigned externally by the configuration of the Diagnostic Event Manager, and are

The event IDs are defined in the following tables, while the actual values are

DEM.

⌋()

<span id="page-21-0"></span>**7.2.2 Runtime Errors**

<span id="page-21-1"></span>**7.2.3 Transient Faults**

There are no runtime errors.

There are no transient faults.

There are no production errors.

<span id="page-21-3"></span>**7.2.5 Extended Production Errors**

included in the module via Dem.h.

*Error Name:* ETHTRCV\_E\_ACCESS

*Short Description:* Ethernet Transceiver Access Failure.

*Long Description:* Monitors the access to the Ethernet Transceiver.

[SWS\_EthTrcv\_00105] ⌈

*Secondary Parameters:* None. *Time Required:* None. *Monitor Frequency* None.

*Detection Criteria:*

⌋()

<span id="page-21-2"></span>**7.2.4 Production Errors**

22 of 89 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver

<span id="page-22-0"></span>**8 API specification**

This chapter lists all types included from the following modules:

*Module Header File Imported Type*

Eth Eth\_GeneralTypes.h Eth\_ModeType

Icu Icu.h Icu\_ChannelType

Rte\_Dem\_Type.h Dem\_EventIdType

EcuM EcuM.h EcuM\_WakeupSourceType

Std\_Types.h Std\_ReturnType

*Description* Implementation specific structure of the post build configuration

Std\_Types.h Std\_VersionInfoType

Rte\_Dem\_Type.h Dem\_EventStatusType

<span id="page-22-1"></span>**8.1 Imported types** 

**[SWS\_EthTrcv\_00027]**⌈

**8.2 Type definitions**

<span id="page-22-3"></span>**8.2.1 EthTrcv\_ConfigType**

*Name* EthTrcv\_ConfigType

**[SWS\_EthTrcv\_00098]**⌈

*Kind* Structure

*Available via* EthTrcv.h

**[SWS\_EthTrcv\_00100]**⌈

*Kind* Enumeration

<span id="page-22-4"></span>**8.2.2 EthTrcv\_LinkStateType**

*Name* EthTrcv\_LinkStateType

*Range* ETHTRCV\_LINK\_STATE\_

Dem

Std

<span id="page-22-2"></span>⌋()

⌋()

23 of 89 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver

DOWN 0x00 No physical Ethernet connection

established

established

ETHTRCV\_LINK\_STATE\_

parameters (i.e. baud rate and duplex mode)

*Description*

*Available* 

⌋()

*Range*

*Available* 

⌋()

*Range*

*Available* 

⌋()

*via* Eth\_GeneralTypes.h

<span id="page-23-0"></span>**8.2.3 EthTrcv\_StateType**

*Name* EthTrcv\_StateType

for debugging.

*via* Eth\_GeneralTypes.h

<span id="page-23-1"></span>**8.2.4 EthTrcv\_BaudRateType**

*Name* EthTrcv\_BaudRateType

*via* Eth\_GeneralTypes.h

**[SWS\_EthTrcv\_00102]**⌈

*Kind* Enumeration

**[SWS\_EthTrcv\_00101]**⌈

*Kind* Enumeration

ACTIVE 0x01 Physical Ethernet connection

This type defines the Ethernet link state. The link state changes after an Ethernet cable gets plugged in and the transceivers on both ends negotiated the transmission

ETHTRCV\_STATE\_UNINIT 0x00 Driver is not yet configured

ETHTRCV\_BAUD\_RATE\_10MBIT 0x00 10MBIT Ethernet connection

ETHTRCV\_BAUD\_RATE\_100MBIT 0x01 100MBIT Ethernet connection

ETHTRCV\_BAUD\_RATE\_1000MBIT 0x02 1000MBIT Ethernet connection

ETHTRCV\_BAUD\_RATE\_2500MBIT 0x03 2500MBIT Ethernet Connection

ETHTRCV\_STATE\_INIT 0x01 Driver is configured

*Description* Status supervision used for Development Error Detection. The state shall be available

24 of 89 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver

*Description* This type defines the Ethernet baud rate. The baud rate gets either negotiated between the connected transceivers or has to be configured.

ETHTRCV\_DUPLEX\_MODE\_HALF 0x00 Half duplex Ethernet connection

ETHTRCV\_DUPLEX\_MODE\_FULL 0x01 Full duplex Ethernet connection

*Description* This type defines the Ethernet duplex mode. The duplex mode gets either negotiated

DISABLE 0x00 Transceiver wake up disabled

ENABLE 0x01 Transceiver wake up enabled (default wakeup mode)

ETHTRCV\_WUM\_CLEAR 0x02 Transceiver wake up reason cleared.

*Description* This type controls the transceiver wake up modes and/or clears the wake-up reason.

between the connected transceivers or has to be configured.

<span id="page-24-0"></span>**8.2.5 EthTrcv\_DuplexModeType**

*Name* EthTrcv\_DuplexModeType

**[SWS\_EthTrcv\_00103]**⌈

*Kind* Enumeration

*via* Eth\_GeneralTypes.h

*Kind* Enumeration

*via* Eth\_GeneralTypes.h

**[SWS\_EthTrcv\_00114]**⌈

*Kind* Enumeration

<span id="page-24-2"></span>**8.2.7 EthTrcv\_ WakeupReasonType**

*Name* EthTrcv\_WakeupReasonType

ETHTRCV\_

ETHTRCV\_ WUR\_ GENERAL

<span id="page-24-1"></span>**8.2.6 EthTrcv\_ WakeupModeType**

**[SWS\_EthTrcv\_00113]**{OBSOLETE} ⌈

*Name* EthTrcv\_WakeupModeType (obsolete)

ETHTRCV\_WUM\_

ETHTRCV\_WUM\_

**Tags:**atp.Status=obsolete

*Range*

*Available* 

⌋()

*Range*

*Available* 

⌋()

*Range*

25 of 89 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver

0x01 General wake up detected, no distinct reason supported by

WUR\_NONE 0x00 No wake up reason detected.

hardware.

WUR\_BUS 0x02 Bus wake up detected. Available if supported by hardware. **Tags:**atp.Status=obsolete

WUR\_RESET 0x04 Reset wake up detected. Available if supported by hardware.

WUR\_PIN 0x06 Pin wake up detected. Available if supported by hardware.

WUR\_SYSERR 0x07 System error wake up detected. Available if supported by

Enabled is set to TRUE. **Tags:**atp.Status=draft

**Tags:**atp.Status=draft

compliant to OA TC10. **Tags:**atp.Status=draft

hardware.

hardware.

hardware.

set to TRUE.

0x08

0x09

0xA

*Description* This type defines the transceiver wake up reasons.

ETHTRCV\_PHYTESTMODE\_

0x03 Internal wake up detected. Available if supported by

0x05 Power on wake up detected. Available if supported by

Wake-up on data line (WUP = wake up pulse) detected while link is down of the corresponding Ethernet hardware (e.g. PHY). Only available if EthTrcvWakeupSleepOnDataline

Wake-up on data line (WUR = wake up request) detected while link is active of the used Ethernet hardware (e.g. PHY). Only available if EthTrcvWakeupSleepOnDatalineEnabled is

Device internal transfer of wake-up on data line from a neighboring PHY. Only possible if Ethernet hardware is

ETHTRCV\_

ETHTRCV\_ WUR\_ INTERNAL

ETHTRCV\_

ETHTRCV\_ WUR\_ POWER\_ON

ETHTRCV\_

ETHTRCV\_

ETHTRCV\_ WUR\_WODL\_

ETHTRCV\_ WUR\_WODL\_

ETHTRCV\_ WUR\_ TRANSFER

WUP

WUR

*via* Eth\_GeneralTypes.h

<span id="page-25-0"></span>**8.2.8 EthTrcv\_ PhyTestModeType**

*Name* EthTrcv\_PhyTestModeType

*Available* 

*Range*

⌋(SRS\_Eth\_00108)

**[SWS\_EthTrcv\_91002]**⌈

*Kind* Enumeration

26 of 89 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver

ETHTRCV\_PHYTESTMODE\_2 0x02 test master timing jitter

ETHTRCV\_PHYTESTMODE\_1 0x01 test transmitter droop

NONE 0x00 normal operation

ETHTRCV\_PHYTESTMODE\_3 0x03 test slave timing jitter

*Description* Describes the possible PHY test modes

<span id="page-26-0"></span>**8.2.9 EthTrcv\_ PhyLoopbackModeType**

*Name* EthTrcv\_PhyLoopbackModeType

*Description* Describes the possible PHY loopback modes

*Description* Describes the possible PHY transmit modes

*via* Eth\_GeneralTypes.h

*Available* 

*Range*

*Range*

⌋(SRS\_Eth\_00117)

**[SWS\_EthTrcv\_91004]**⌈

*Kind* Enumeration

*Available via* Eth\_GeneralTypes.h

<span id="page-26-1"></span>**8.2.10 EthTrcv\_ PhyTxModeType**

*Name* EthTrcv\_PhyTxModeType

*Available via* Eth\_GeneralTypes.h

⌋(SRS\_Eth\_00117)

⌋(SRS\_Eth\_00117)

**[SWS\_EthTrcv\_91006]**⌈

*Kind* Enumeration

ETHTRCV\_PHYTESTMODE\_4 0x04 test transmitter distortion

ETHTRCV\_PHYTESTMODE\_5 0x05 test power spectral density (PSD)

ETHTRCV\_PHYLOOPBACK\_NONE 0x00 normal operation

ETHTRCV\_PHYLOOPBACK\_INTERNAL 0x01 internal loopback

ETHTRCV\_PHYLOOPBACK\_EXTERNAL 0x02 external loopback

ETHTRCV\_PHYLOOPBACK\_REMOTE 0x03 remote loopback

ETHTRCV\_PHYTXMODE\_NORMAL 0x00 normal operation

ETHTRCV\_PHYTXMODE\_TX\_OFF 0x01 transmitter disabled

ETHTRCV\_PHYTXMODE\_SCRAMBLER\_OFF 0x02 scrambler disabled

mask

27 of 89 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver

cable diagnostics has detected wrong polarity of the "Ethernet physical+" or "Ethernet physical-"

<span id="page-27-0"></span>**8.2.11 EthTrcv\_ CableDiagResultType**

ETHTRCV\_CABLEDIAG\_

ETHTRCV\_CABLEDIAG\_

ETHTRCV\_CABLEDIAG\_

ETHTRCV\_CABLEDIAG\_

ETHTRCV\_CABLEDIAG\_

ETHTRCV\_CABLEDIAG\_

WRONG\_POLARITY 0x05

*Description* Describes the results of the cable diagnostics.

OK 0x00 Cable diagnostic ok

ERROR 0x01 Cable diagnostic failed

SHORT 0x02 Short circuit detected

OPEN 0x03 Open circuit detected

PENDING 0x04 cable diagnostic is still running

lines

CSMA\_CD 0x00 Carrier sence multiple access with

ETHTRCV\_MAC\_TYPE\_PLCA 0x01 Physical layer collision avoidance

This type defines the media access control type in half duplex. If ETHTRCV\_MAC\_ TYPE\_PLCA is configured, PLCA is supported and the parameters listed in ECUC\_

collision detection

*Name* EthTrcv\_CableDiagResultType

**[SWS\_EthTrcv\_91008]**⌈

*Kind* Enumeration

*Range*

*Available* 

*Range*

*Description*

*Available* 

⌋()

⌋(SRS\_Eth\_00117)

*via* Eth\_GeneralTypes.h

<span id="page-27-1"></span>**8.2.12 EthTrcv\_MacMethodType**

*Name* EthTrcv\_MacMethodType (draft)

ETHTRCV\_MAC\_TYPE\_

**Tags:**atp.Status=draft

*via* Eth\_GeneralTypes.h

EthTrcv\_00055 have to be configured.

**[SWS\_EthTrcv\_91013]**{DRAFT} ⌈

*Kind* Enumeration

28 of 89 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver

<span id="page-28-0"></span>**8.3 Function definitions**

*Service Name* EthTrcv\_Init

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Service ID [hex]* 0x01

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

[SWS\_EthTrcv\_00029] ⌈

calls. ⌋(SRS\_Eth\_00039)

[SWS\_EthTrcv\_00035] ⌈

configuration parameters:

*Available via* EthTrcv.h

<span id="page-28-1"></span>**8.3.1 EthTrcv\_Init**

*Syntax*

⌋()

**[SWS\_EthTrcv\_00028]**⌈

This is a list of functions provided for upper layer modules.

)

void EthTrcv\_Init (

*Parameters (in)* CfgPtr Points to the implementation specific structure

*Description* Initializes the Ethernet Transceiver Driver

- EthTrcvConnNeg (see ECUC\_EthTrcv\_00025)

- EthTrcvDuplexMode (see ECUC\_EthTrcv\_00023)

- EthTrcvMacLayerSpeed (see ECUC\_EthTrcv\_00044)

- EthTrcvMacLayerType (see ECUC\_EthTrcv\_00035)

- EthTrcvPhysLayerType (see ECUC\_EthTrcv\_00024)

- EthTrcvSpeed (see ECUC\_EthTrcv\_00022).

- EthTrcvMacLayerSubType (see ECUC\_EthTrcv\_00043)

const EthTrcv\_ConfigType\* CfgPtr

29 of 89 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver

The function shall store the access to the configuration structure for subsequent API

The function shall initialize the Ethernet hardware (PHY) with all available

**Note**: Only available configuration parameter of Ethernet hardware (PHY) are

ETHTRCV\_STATE\_UNINIT to ETHTRCV\_STATE\_INIT. ⌋(SRS\_Eth\_00039)

The function shall check for wake-up reasons and propagate the corresponding wake-up source (see EthTrcvWakeupMap configuration) to the EcuM by calling

Std\_ReturnType EthTrcv\_SetTransceiverMode (

The function shall check the access to the Ethernet transceiver. If the check fails, the function shall raise the production error ETHTRCV\_E\_ACCESS otherwise pass the

considered by the EthTcrv initialization. The remaining configuration parameter may

⌋(SRS\_Eth\_00039)

[SWS\_EthTrcv\_00030] ⌈

[SWS\_EthTrcv\_00040] ⌈

[SWS\_EthTrcv\_00032] ⌈

**[SWS\_EthTrcv\_00042]**⌈

)

*Sync/Async* Asynchronous

*Reentrancy* Non Reentrant

Trcv Mode

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*(inout)* None

*(in)*

*[hex]* 0x03

[SWS\_EthTrcv\_00115]{DRAFT} ⌈

be hardware-configured (e.g. pin strapping).

EcuM\_SetWakeupEvent. ⌋(SRS\_Eth\_00108)

production error ETHTRCV\_E\_ACCESS. ⌋()

<span id="page-29-0"></span>**8.3.2 EthTrcv\_SetTransceiverMode**

*Name* EthTrcv\_SetTransceiverMode

uint8 TrcvIdx,

Eth\_ModeType TrcvMode

Driver

Caveat: The API has to be called during initialization. ⌋()

The function shall change the state of the component from

30 of 89 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver

for PHYs compliant to OA TC10

TrcvIdx Index of the transceiver within the context of the Ethernet Transceiver

ETH\_MODE\_DOWN: disable the transceiver ETH\_MODE\_ACTIVE: enable the transceiver ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_ REQUEST: enable the transceiver and request to trigger a wake-up on the network, if the used Ethernet PHY support such a feature. E.g. used

*Parameters* 

*Return value*

*(out)* None

*Available via* EthTrcv.h

[SWS\_EthTrcv\_00163] ⌈

⌋(SRS\_Eth\_00154)

Std\_- Return-Type

*Description* Enables / disables the indexed transceiver

store the mode request per EthTrcv (TrcvIdx).⌋()

finished, see [SWS\\_EthTrcv\\_00162.](#page-20-2)

[SWS\_EthTrcv\_00043]{DRAFT} ⌈

[SWS\_EthTrcv\_00179]{DRAFT} ⌈

function:

and the new mode is ETH\_MODE\_ACTIVE. ⌋()

E\_OK: Service accepted E\_NOT\_OK: Service denied

If EthTrcv\_SetTransceiverMode() is called and the internal cable diagnostic state is equal to ETHTRCV\_CABLEDIAG\_PENDING, the Ethernet Transceiver driver shall

The function shall put the indexed transceiver in the specified mode according to the following specified requirements. Each time a new mode is entered which was previously requested by EthTrcv\_SetTransceiverMode, EthTrcv shall call

A new requested EthTrcv mode shall overwrite the last requested EthTrcv mode, except in case the last mode is ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_REQUEST

**Note**: The Ethernet Transceiver driver store the requested mode per EthTrcv. The stored mode is used to re-trigger the requested mode in the context of the main

- A stored wake-up is repeated according to the available configuration (see

- A stored sleep request is repeated according the available configuration

**Note**: Furhter processing of the mode will be done when cable diagnostic has

EthIf\_TrcvModeIndication latest during the next EthTrcv\_MainFunction. ⌋()

EthTrcvWakeupRequestNumberOfRepetitions and

(EthTrcvSleepRequestNumberOfRepetitions and

EthTrcvWakeUpRequestRepetitionPeriod).

EthTrcvSleepRequestRepetitionPeriod).

**8.3.2.1 ETH\_MODE\_DOWN request**

[SWS\_EthTrcv\_00117]{DRAFT} ⌈

31 of 89 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver

If the function is called with ETH\_MODE\_DOWN and EthTrcvWakeupSleepOnDatalineEnabled is set to FALSE or not configured, it shall

set the corresponding Ethernet Hardware (PHY) into a mode (e.g. sleep mode)

If the function is called with ETH\_MODE\_DOWN, EthTrcvWakeupSleepOnDatalineEnabled is set to TRUE, the Ethernet Transceiver driver has detected a pending wake-up and a corresponding delay timer with EthTrcvSleepModeExecutionDelay is not running, the Ethernet Transceiver driver shall start a delay timer with EthTrcvSleepModeExecutionDelay and return with

**Note**: The further processing of the ETH\_MODE\_DOWN is done in the main

(ETH\_MODE\_DOWN) should avoid the race condition, if a ETH\_MODE\_DOWN was requested while a wake-up of a neighboring PHY was received via a local wake-up connection (e.g. I/O pin). The EthSM shall be able to finish the shutdown process (transition from ETHSM\_STATE\_WAIT\_OFFLINE to ETHSM\_STATE\_OFFLINE), but

If the function is called with ETH\_MODE\_DOWN, EthTrcvWakeupSleepOnDatalineEnabled is set to TRUE, the Ethernet Transceiver driver has detected a pending wake-up and a corresponding delay timer with EthTrcvSleepModeExecutionDelay is running, then the Ethernet Transceiver driver

**Note**: A running delay timer with EthTrcvSleepModeExecutionDelay inidicate that a sleep (ETH\_MODE\_DOWN) was already requested. Therefor no further handling for

If the function is called with ETH\_MODE\_DOWN, EthTrcvWakeupSleepOnDatalineEnabled is set to TRUE and the EthTrcv has not detected a pending wake-up (see SWS\_EthTrcv\_00180), the Ethernet hardware (PHY) is in another mode than sleep mode and has not already triggered a sleep request, the Ethernet Transceiver driver shall trigger a sleep request according to the

the EthTrcv should delay the sleep processing, because it could be that EthSM request the network with COMM\_FULL\_COMMUNICATION again, due the pending wake-up, received via a local wake-up connection. An immediate execution of a sleep could bring the Ethernet hardware (PHY) to sleep, while the local wake-up request needs the Ethernet hardware (PHY) in normal state. A local received wakeup is handled as a passive communication request and will not bring the Ethernet

Rational for SWS\_EthTrcv\_00180: The delay of the execution for a sleep

where wakeups can be detected. ⌋()

[SWS\_EthTrcv\_00180]{DRAFT} ⌈

function, see SWS\_EthTrcv\_00193

hardware back to normal mode.

[SWS\_EthTrcv\_00181]{DRAFT} ⌈

the sleep request is needed.

[SWS\_EthTrcv\_00182]{DRAFT} ⌈

shall return with E\_OK. ⌋ (SRS\_Eth\_00151)

specification of OA TC10 (see [\[23\]](#page-10-0)).⌋( SRS\_Eth\_00151)

E\_OK. ⌋ (SRS\_Eth\_00151)

⌋()

32 of 89 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver

**Note**: The Ethernet Transceiver driver is checking if the Ethernet hardware (PHY) has already entered the sleep mode to avoid to trigger the affected Ethernet

hardware (PHY) again with a sleep request. This is needed, because the connected Ethernet ECUs trigger a sleep request may be in a different point in time (e.g. if using Ethernet switch port switching the executing of sleep request is delayed by EthIfSwitchOffPortTimeDelay). The Ethernet ECU which shutdown a bit earlier trigger the sleep request and bring the own Ethernet hardware (PHY) and the Ethernet hardware of the connected Ethernet ECUs to sleep mode. The Ethernet Transceiver driver of the ECU which shutdown a bit later detect that the affected Ethernet hardware (PHY) has already reached sleep mode. In this case, the Ethernet

If EthTrcv\_SetTransceiverMode() is called with parameter ETH\_MODE\_ACTIVE or

- Check for wake-up reasons when entering the transceiver's active mode;

- Invoke the call-out <EthTrcvWakeUpCallout> function if configured.

EthTrcvWakeupSleepOnDatalineEnabled set to FALSE or not configured and the internal cable diagnostic state is different from ETHTRCV\_CABLEDIAG\_PENDING,

- If no wake-up reason has been detected, the Ethernet transceiver shall send a

EthTrcvWakeupSleepOnDatalineEnabled is TRUE and the internal cable diagnostic state is different from ETHTRCV\_CABLEDIAG\_PENDING, the Ethernet Transceiver

automatically by the statemachine of the Ethernet hardware (PHY), - Invoke the call-out <EthTrcvWakeUpCallout> function if configured.

**Note**: A requested mode with ETH\_MODE\_ACTIVE indicate a passive wake-up.

communication partner. In this case no wake-up shall be transmitted on the network. The Ethernet hardware (PHY) should be put to normal mode, due to a received wake-up according to the OA TC10 (see [\[23\]](#page-10-0)). But to increase the robustness for the communication, the Ethernet Transciever Driver shall check the current mode and bring the Ethernet hardware (PHY) to normal mode, if not done by the statemachine

Thus, the Ethernet hardware was remotely woken up by the connected

- Put the Ethernet hardware (PHY) to normal mode, if not already switched

hardware (PHY) shall be left as it is and return from the function call.

**8.3.2.2 ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_REQUEST or** 

**ETH\_MODE\_ACTIVE request**

ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_REQUEST,

wake-up symbol on the bus if configured;

If the function is called with ETH\_MODE\_ACTIVE,

[SWS\_EthTrcv\_00118]{DRAFT} ⌈

the Ethernet Transceiver driver shall:

[SWS\_EthTrcv\_00183]{DRAFT} ⌈

⌋(SRS\_Eth\_00108)

⌋(SRS\_Eth\_00108)

Ethernet hardware (PHY).

[SWS\_EthTrcv\_00184]{DRAFT} ⌈

driver shall:

33 of 89 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver

If the function is called with ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_REQUEST, EthTrcvWakeupSleepOnDatalineEnabled is TRUE, the internal cable diagnostic state is different from ETHTRCV\_CABLEDIAG\_PENDING and EthTrcv does not currently

perform wakeup repetition algorithm (see SWS\_EthTrcv\_00196), the Ethernet

- invoke the call-out <EthTrcvWakeUpCallout> function if configured.

according to the specification of OA TC10 (see [\[23\]](#page-10-0)),

and putting the Ethernet hardware (PHY) implicitely to normal mode.

- trigger the Ethernet hardware (PHY) to transmit a wake-up on the network

**Note**: A requested mode with ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_REQUEST indicate an active wake-up. This would result in a trigger of a wake-up on the network

Comment on **[SWS\_EthTrcv\_00183]** and **[SWS\_EthTrcv\_00184]**: In case of former requested mode was ETH\_MODE\_DOWN and new mode is ETH\_MODE\_ACTIVE or ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_REQUEST all actions regarding sleep handling will no longer be processed (refer to SWS\_EthTrcv\_00193 /

Independent of the former mode when ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_REQUEST is requested also the number of

If development error detection is enabled: the function shall check that the service EthTrcv\_Init was previously called. If the check fails, the function shall raise the development error ETHTRCV\_E\_UNINIT otherwise (if DET is disabled) return

If development error detection is enabled: the function shall check the parameter TrcvIdx for being valid. If the check fails, the function shall raise the development

If the transceiver is already in the requested mode E\_OK shall be returned and no

The function shall check the access to the Ethernet transceiver. If the check fails, the

E\_NOT\_OK, otherwise pass the production error ETHTRCV\_E\_ACCESS and return

Caveat: The function requires previous transceiver initialization (EthTrcv\_Init). ⌋()

function shall raise the production error ETHTRCV\_E\_ACCESS and return

error ETHTRCV\_E\_INV\_TRCV\_IDX otherwise (if DET is disabled) return

wakeup repetions will start from beginning (refer to SWS\_EthTrcv\_00196).

Transceiver driver shall:

**8.3.2.3 Error handling**

[SWS\_EthTrcv\_00044]⌈

[SWS\_EthTrcv\_00045]⌈

[SWS\_EthTrcv\_00094] ⌈

[SWS\_EthTrcv\_00104] ⌈

[SWS\_EthTrcv\_00047] ⌈

**8.3.2.4 Configuration hints**

[SWS\_EthTrcv\_00046] {OBSOLETE}⌈

development error shall be raised. ⌋()

E\_NOT\_OK. ⌋()

E\_NOT\_OK. ⌋()

E\_OK. ⌋()

⌋(SRS\_Eth\_00108, SRS\_Eth\_00154)

SWS\_EthTrcv\_00194 / SWS\_EthTrcv\_00195).

34 of 89 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver

The function shall be pre compile time configurable On/Off by the configuration

Std\_ReturnType EthTrcv\_GetTransceiverMode (

*Parameters (in)* TrcvIdx Index of the transceiver within the context of the Ethernet Transceiver Driver

*(out)* TrcvModePtr ETH\_MODE\_DOWN: the transceiver is disabled ETH\_MODE\_ ACTIVE: the transceiver is enable

The function shall read the current transceiver mode of the Ethernet hardware (PHY),

whereby ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_REQUEST shall always be

If development error detection is enabled: the function shall check that the service EthTrcv\_Init was previously called. If the check fails, the function shall raise the development error ETHTRCV\_E\_UNINIT otherwise (if DET is disabled) return

If development error detection is enabled: the function shall check the parameter TrcvIdx for being valid. If the check fails, the function shall raise the development

error ETHTRCV\_E\_INV\_TRCV\_IDX otherwise (if DET is disabled) return

E\_NOT\_OK: transceiver could not be initialized

E\_OK: success

parameter: EthTrcvSetTransceiverModeApi. ⌋()

<span id="page-34-0"></span>**8.3.3 EthTrcv\_GetTransceiverMode**

)

*Service Name* EthTrcv\_GetTransceiverMode

uint8 TrcvIdx,

Eth\_ModeType\* TrcvModePtr

**[SWS\_EthTrcv\_00048]**⌈

*Service ID [hex]* 0x04

*(inout)* None

*Return value* Std\_Return-

*Available via* EthTrcv.h

[SWS\_EthTrcv\_00050] ⌈

[SWS\_EthTrcv\_00051] ⌈

E\_NOT\_OK. ⌋()

E\_NOT\_OK. ⌋()

[SWS\_EthTrcv\_00049]{DRAFT} ⌈

returned as ETH\_MODE\_ACTIVE. ⌋()

Type

*Description* Obtains the state of the indexed transceiver

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

*Parameters* 

*Parameters* 

⌋()

35 of 89 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver

If development error detection is enabled: the function shall check the parameter

The function shall be pre compile time configurable On/Off by the configuration

Caveat: The function requires previous transceiver initialization (EthTrcv\_Init). ⌋()

Std\_ReturnType EthTrcv\_SetTransceiverWakeupMode (

TrcvIdx Index of the transceiver within the context of the Ethernet Transceiver

E\_OK: transceiver wake up mode has been changed.

Enables / disables the wake-up mode or clear the wake-up reason of the indexed

CLEAR: clears transceiver wake up reason

ETHTRCV\_WUM\_DISABLE: disable transceiver wake up ETHTRCV\_ WUM\_ENABLE: enable transceiver wake up ETHTRCV\_WUM\_

E\_NOT\_OK: transceiver wake up mode could not be changed or the

EthTrcv\_WakeupModeType TrcvWakeupMode

development error ETHTRCV\_E\_PARAM\_POINTER otherwise (if DET is disabled)

TrcvModePtr for being valid. If the check fails, the function shall raise the

[SWS\_EthTrcv\_00052] ⌈

return E\_NOT\_OK. ⌋()

[SWS\_EthTrcv\_00054] ⌈

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

⌋()

*(inout)* None

*(out)* None

*Return value* Std\_-

*Available via* EthTrcv.h

*(in)*

*[hex]* 0x0d

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

Trcv Wakeup Mode

ReturnType

transceiver

**Tags:**atp.Status=obsolete

[SWS\_EthTrcv\_00053]{OBSOLETE} ⌈

parameter: EthTrcvGetTransceiverModeApi. ⌋()

<span id="page-35-0"></span>**8.3.4 EthTrcv\_ SetTransceiverWakeupMode**

*Service Name* EthTrcv\_SetTransceiverWakeupMode (obsolete)

Driver

uint8 TrcvIdx,

**[SWS\_EthTrcv\_00119]**{OBSOLETE} ⌈

)

36 of 89 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver

wake-up reason could not be cleared.

[SWS\_EthTrcv\_00128]{OBSOLETE} ⌈

[SWS\_EthTrcv\_00129]{OBSOLETE} ⌈

[SWS\_EthTrcv\_00130]{OBSOLETE} ⌈

[SWS\_EthTrcv\_00131]{OBSOLETE} ⌈

[SWS\_EthTrcv\_00132]{OBSOLETE} ⌈

[SWS\_EthTrcv\_00133]{OBSOLETE} ⌈

transceiver initialization (EthTrcv\_Init). ⌋()

**[SWS\_EthTrcv\_00127]**{OBSOLETE} ⌈

)

<span id="page-36-0"></span>**8.3.5 EthTrcv\_GetTransceiverWakeupMode**

return E\_NOT\_OK. ⌋()

*Syntax*

*Service ID* 

*Parameters* 

*[hex]* 0x0e

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

If development error detection is enabled: The function

If development error detection is enabled: The function

If development error detection is enabled: The function

EthTrcvGetTransceiverWakeupModeApi is set to TRUE. ⌋()

*Service Name* EthTrcv\_GetTransceiverWakeupMode (obsolete)

uint8 TrcvIdx,

The function EthTrcv\_GetTransceiverWakeupMode() shall read the current transceiver wake up mode and provide it into TrcvWakeupModePtr. ⌋()

ETHTRCV\_E\_UNINIT otherwise (if DET is disabled) return E\_NOT\_OK. ⌋()

valid. If the check fails, the function shall raise the development error

EthTrcv\_GetTransceiverWakeupMode() shall check the parameter

EthTrcv\_GetTransceiverWakeupMode() shall check that the service EthTrcv\_Init was previously called. If the check fails, the function shall raise the development error

EthTrcv\_GetTransceiverWakeupMode() shall check the parameter TrcvIdx for being

ETHTRCV\_E\_INV\_TRCV\_IDX otherwise (if DET is disabled) return E\_NOT\_OK. ⌋()

TrcvWakeupModePtr for being valid. If the check fails, the function shall raise the development error ETHTRCV\_E\_PARAM\_POINTER otherwise (if DET is disabled)

The function EthTrcv\_GetTransceiverWakeupMode() shall be only available if

Caveat: The function EthTrcv\_GetTransceiverWakeupMode() requires previous

37 of 89 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver

*(in)* TrcvIdx Index of the transceiver within the context of the Ethernet Transceiver Driver

Std\_ReturnType EthTrcv\_GetTransceiverWakeupMode (

EthTrcv\_WakeupModeType\* TrcvWakeupModePtr

ETHTRCV\_WUM\_DISABLE: transceiver wake up is disabled ETHTRCV\_WUM\_ENABLE: transceiver wake up is enabled

E\_NOT\_OK: transceiver wake up mode could not be obtained

*Parameters* 

*Parameters* 

*(out)*

⌋()

*(inout)* None

*Return value* Std\_Return-

*Available via* EthTrcv.h

TrcvWakeup ModePtr

E\_OK: success

*Description* Returns the wake up mode of the indexed transceiver

If function EthTrcv\_SetTransceiverWakeupMode() is called with

If function EthTrcv\_SetTransceiverWakeupMode() is called with

EthTrcv\_SetTransceiverWakeupMode shall return E\_NOT\_OK. ⌋()

stored wakeup events on the indexed transceiver. ⌋()

If development error detection is enabled: The function

If development error detection is enabled: The function

ETHTRCV\_WUM\_DISABLE or ETHTRCV\_WUM\_ENABLE and the internal cable diagnostic state is different from ETHTRCV\_CABLEDIAG\_PENDING, the Ethernet Transceiver shall put the indexed transceiver in the specified wake up mode. ⌋()

ETHTRCV\_WUM\_CLEAR and the internal cable diagnostic state is different from ETHTRCV\_CABLEDIAG\_PENDING, the Ethernet Transceiver driver shall clear

If the internal cable diagnostic state is ETHTRCV\_CABLEDIAG\_PENDING, the

ETHTRCV\_E\_UNINIT otherwise (if DET is disabled) return E\_NOT\_OK. ⌋()

valid. If the check fails, the function shall raise the development error

ETHTRCV\_WAKEUP\_NOT\_SUPPORTED). ⌋(SRS\_Eth\_00106)

EthTrcv\_SetTransceiverWakeupMode() shall check that the service EthTrcv\_Init was previously called. If the check fails, the function shall raise the development error

EthTrcv\_SetTransceiverWakeupMode() shall check the parameter TrcvIdx for being

ETHTRCV\_E\_INV\_TRCV\_IDX otherwise (if DET is disabled) return E\_NOT\_OK. ⌋()

The function EthTrcv\_SetTransceiverWakeupMode() shall be only available if

**Tags:**atp.Status=obsolete

Type

[SWS\_EthTrcv\_00120]{OBSOLETE} ⌈

[SWS\_EthTrcv\_00121]{OBSOLETE} ⌈

[SWS\_EthTrcv\_00164]{OBSOLETE} ⌈

[SWS\_EthTrcv\_00122]{OBSOLETE} ⌈

[SWS\_EthTrcv\_00123]{OBSOLETE} ⌈

[SWS\_EthTrcv\_00124]{OBSOLETE} ⌈

[SWS\_EthTrcv\_00125]{OBSOLETE} ⌈

EthTrcvWakeUpSupport is not disabled (set to

38 of 89 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver

If the transceiver is already in the requested wake-up mode, E\_OK shall be returned

Std\_ReturnType EthTrcv\_EthTrcv\_GetBusWuReason (

EthTrcv\_WakeupReasonType\* WakeupReasonPtr

*Parameters (in)* TrcvIdx Index of the transceiver within the context of the Ethernet Transceiver Driver

been accepted.

been accepted.

*Description* This function returns the least recent wakeup reasons.

provide the information in WakeupReasonPtr. ⌋(SRS\_Eth\_00107)

**Tags:**atp.Status=draft

detected by the Ethernet PHY

E\_OK: PHY wake up reason request has

E\_NOT\_OK: PHY wake up reason request has not

Pointer to structure of least recent wakeup event, which was

Caveat: The function EthTrcv\_SetTransceiverWakeupMode() requires previous

and no development error shall be raised. ⌋()

[SWS\_EthTrcv\_00126]{OBSOLETE} ⌈

<span id="page-38-0"></span>**8.3.6 EthTrcv\_GetBusWuReason**

**[SWS\_EthTrcv\_91012]**{DRAFT} ⌈

)

Wakeup ReasonPtr

Type

*Service ID [hex]* 0x17

*(inout)* None

*Return value* Std\_Return-

*Available via* EthTrcv.h

[SWS\_EthTrcv\_00186] {DRAFT}⌈

[SWS\_EthTrcv\_00187]{DRAFT} ⌈

⌋(SRS\_Eth\_00107)

E\_NOT\_OK. ⌋()

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Syntax*

*Parameters* 

*Parameters* 

*(out)*

transceiver initialization (EthTrcv\_Init). ⌋()

*Service Name* EthTrcv\_EthTrcv\_GetBusWuReason (draft)

uint8 TrcvIdx,

39 of 89 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver

The function EthTrcv\_GetBusWuReason shall read the stored wake-up reason and

If development error detection is enabled: the function shall check that the service EthTrcv\_Init was previously called. If the check fails, the function shall raise the development error ETHTRCV\_E\_UNINIT otherwise (if DET is disabled) return

[SWS\_EthTrcv\_00188]{DRAFT} ⌈

[SWS\_EthTrcv\_00189]{DRAFT} ⌈

[SWS\_EthTrcv\_00190]{DRAFT} ⌈

<span id="page-39-0"></span>**8.3.7 EthTrcv\_CheckWakeup**

*Service Name* EthTrcv\_CheckWakeup

)

**[SWS\_EthTrcv\_00134]**⌈

*Service ID [hex]* 0x0f

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*(inout)* None

*Parameters (out)* None

*Return value* Std\_Return-

*Available via* EthTrcv.h

Type

[SWS\_EthTrcv\_00136]{OBSOLETE} ⌈

*Syntax*

*Parameters* 

⌋()

E\_OK. ⌋()

parameter: EthTrcvGetBusWuReasonApi. ⌋()

uint8 TrcvIdx

E\_NOT\_OK. ⌋()

return E\_NOT\_OK. ⌋()

If development error detection is enabled: the function shall check the parameter TrcvIdx for being valid. If the check fails, the function shall raise the development

If development error detection is enabled: the function shall check the parameter

The function shall be pre compile time configurable On/Off by the configuration

Std\_ReturnType EthTrcv\_CheckWakeup (

*Parameters (in)* TrcvIdx Index of the transceiver within the context of the Ethernet Transceiver Driver

*Description* Service is called by EthIf in case a wake-up interrupt is detected.

If the wake-up mode of the corresponding transceiver is not

E\_OK: The function has been successfully executed

E\_NOT\_OK: The function could not be successfully executed

development error ETHTRCV\_E\_PARAM\_POINTER otherwise (if DET is disabled)

error ETHTRCV\_E\_INV\_TRCV\_IDX otherwise (if DET is disabled) return

TrcvModePtr for being valid. If the check fails, the function shall raise the

40 of 89 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver

ETHTRCV\_WUM\_ENABLE, the function EthTrcv\_CheckWakeup() shall return

[SWS\_EthTrcv\_00135]{DRAFT} ⌈

[SWS\_EthTrcv\_00185]{DRAFT} ⌈

the host ECU.

[SWS\_EthTrcv\_00137] ⌈

[SWS\_EthTrcv\_00138] ⌈

[SWS\_EthTrcv\_00139] ⌈

[SWS\_EthTrcv\_00140] ⌈

**[SWS\_EthTrcv\_00055]**⌈

initialization (EthTrcv\_Init). ⌋()

<span id="page-40-0"></span>**8.3.8 EthTrcv\_StartAutoNegotiation**

disabled) return E\_NOT\_OK. ⌋()

disabled) return E\_NOT\_OK. ⌋()

If EthTrcvWakeUpSupport is set to ETHTRCV\_WAKEUP\_BY\_INTERRUPT, the function EthTrcv\_CheckWakeup() shall check if a wake up has been detected and if

configuration) to the EcuM by calling EcuM\_SetWakeupEvent. ⌋(SRS\_Eth\_00107)

If the function EthTrcv\_CheckWakeup() is called and EthTrcvWakeUpSupport is set to ETHTRCV\_WAKEUP\_BY\_ASYNCHRONOUS\_CHECK, the Ethernet Transceiver Driver shall store the request to asynchronously check for a wake-up of used Ethernet hardware (e.g. the OA TC10 compliant PHY) in the context of the

**Note**: Asychronous check for a wake-up could be used for Ethernet switches, due to the time consumption to read out all Ethernet switch ports of an Ethernet switch. E.g. the Ethernet switch is signaled that an interrupt of one or more of its Ethernet switch ports occurred. The corresponding host ECU (ECU that maintain an Ethernet switch) has to read out all registers of the cooresponding PHYs, to check which PHYs signaled the interrupt and the reason for the interrupt. This could be done in the context of the EthTrcv\_MainFunction asynchronously (and NOT synchronously in the context of EthTrcv\_CheckWakeup) to support timing constraints regarding runtime of

If development error detection is enabled: The function EthTrcv\_CheckWakeup() shall check that the service EthTrcv\_Init was previously called. If the check fails, the function shall raise the development error ETHTRCV\_E\_UNINIT otherwise (if DET is

If development error detection is enabled: The function EthTrcv\_CheckWakeup() shall check the parameter TrcvIdx for being valid. If the check fails, the function shall raise the development error ETHTRCV\_E\_INV\_TRCV\_IDX otherwise (if DET is

Caveat: The function EthTrcv\_CheckWakeup() requires previous transceiver

The function EthTrcv\_CheckWakeup() shall be only available if

ETHTRCV\_WAKEUP\_NOT\_SUPPORTED. ⌋(SRS\_Eth\_00106)

EthTrcvWakeUpSupport is something else than

yes propagate the corresponding wake up source (see EthTrcvWakeupMap

EthTrcv\_MainFunction. ⌋(SRS\_Eth\_00108, SRS\_Eth\_00107)

41 of 89 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver

*Service Name* EthTrcv\_StartAutoNegotiation

)

*Service ID [hex]* 0x05

*(inout)* None

*Parameters (out)* None

*Return value* Std\_Return-

*Available via* EthTrcv.h

[SWS\_EthTrcv\_00056] ⌈

[SWS\_EthTrcv\_00057]⌈

[SWS\_EthTrcv\_00058] ⌈

[SWS\_EthTrcv\_00059] ⌈

⌋(SRS\_Eth\_00149)

E\_NOT\_OK. ⌋()

E\_NOT\_OK. ⌋()

E\_NOT\_OK.⌋()

Type

transceiver

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

uint8 TrcvIdx

Std\_ReturnType EthTrcv\_StartAutoNegotiation (

*Parameters (in)* TrcvIdx Index of the transceiver within the context of the Ethernet Transceiver Driver

E\_OK: success

*Description* Restarts the negotiation of the transmission parameters used by the indexed

The function shall restart the automatic negotiation of the transmission parameters used by the indexed transceiver if the internal cable diagnostic state is different from

If development error detection is enabled: the function shall check that the service EthTrcv\_Init was previously called. If the check fails, the function shall raise the development error ETHTRCV\_E\_UNINIT otherwise (if DET is disabled) return

If development error detection is enabled: the function shall check the parameter TrcvIdx for being valid. If the check fails, the function shall raise the development

The function shall be pre compile time configurable On/Off by the configuration

error ETHTRCV\_E\_INV\_TRCV\_IDX otherwise (if DET is disabled) return

parameter: EthTrcvStartAutoNegotiationApi and EthTrcvEnablePLCA.

ETHTRCV\_CABLEDIAG\_PENDING. Otherwise, the API shall return with

E\_NOT\_OK: transceiver could not be initialized

*Syntax*

*Parameters* 

⌋()

42 of 89 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver

Caveat: The function requires previous transceiver initialization (EthTrcv\_Init). ⌋()

Caveat: The function is not required or called by an upper layer BSW software

EthTrcv\_LinkStateType LinkState

*Reentrancy* Reentrant for different TrcvIdx. Non reentrant for the same TrcvIdx.

*Description* Request the given link state for the given Ethernet transceiver

The function shall start link training of the indexed transceiver if:

- the internal cable diagnostic state is different from ETHTRCV\_CABLEDIAG\_PENDING and

- the requested link state is ETHTRCV\_LINK\_STATE\_ACTIVE and

- EthTrcvConnNeg is set to TRCV\_CONN\_NEG\_MASTER or

shall be put in a state to wait for the link training of the link partner. ⌋()

Transceiver Driver

Std\_ReturnType EthTrcv\_TransceiverLinkStateRequest (

TrcvIdx Index of the transceiver within the context of the Ethernet

LinkState The Ethernet link state of a physical Ethernet connection.

E\_OK: The request has been accepted

E\_NOT\_OK: The request has not been accepted

[SWS\_EthTrcv\_00060] ⌈

[SWS\_EthTrcv\_00088] ⌈

**[SWS\_EthTrcv\_91025]**⌈

*Service ID [hex]* 0x02

*(inout)* None

*Parameters (out)* None

*Return value* Std\_Return-

*Available via* EthTrcv.h

[SWS\_EthTrcv\_00151] ⌈

[SWS\_EthTrcv\_00165] ⌈

Type

TRCV\_CONN\_NEG\_AUTO.

*Parameters (in)*

*Parameters* 

⌋()

*Sync/Async* Asynchronous

<span id="page-42-0"></span>**8.3.9 EthTrcv\_TransceiverLinkStateRequest**

*Service Name* EthTrcv\_TransceiverLinkStateRequest

)

uint8 TrcvIdx,

component. ⌋()

*Syntax*

43 of 89 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver

If EthTrcvConnNeg is set to TRCV\_CONN\_NEG\_SLAVE, the indexed transceiver

If EthTrcv\_TransceiverLinkStateRequest() is called and the internal cable diagnostic state is ETHTRCV\_CABLEDIAG\_PENDING, the Ethernet Transceiver driver shall store the link state request per Ethernet transceiver and proceed as specified in

The function shall stop link training of the indexed transceiver, if the requested link

The function shall put the link down of the indexed transceiver, if the requested link

If the Ethernet transceiver is already in the requested link state, E\_OK shall be

Std\_ReturnType EthTrcv\_GetLinkState (

EthTrcv\_LinkStateType\* LinkStatePtr

*(in)* TrcvIdx Index of the transceiver within the context of the Ethernet Transceiver Driver

E\_OK: success

*Description* Obtains the link state of the indexed transceiver

state is ETHTRCV\_LINK\_STATE\_DOWN and EthTrcvConnNeg is set to

TRCV\_CONN\_NEG\_MASTER or TRCV\_CONN\_NEG\_AUTO. ⌋()

SWS\_EthTrcv\_00162. ⌋()

[SWS\_EthTrcv\_00152] ⌈

[SWS\_EthTrcv\_00153] ⌈

[SWS\_EthTrcv\_00154] ⌈

**[SWS\_EthTrcv\_00061]**⌈

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(out)*

⌋()

*[hex]* 0x06

*(inout)* None

*Return value* Std\_-

*Available via* EthTrcv.h

[SWS\_EthTrcv\_00062]{DRAFT} ⌈

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

LinkState Ptr

ReturnType

state is ETHTRCV\_LINK\_STATE\_DOWN. ⌋()

<span id="page-43-0"></span>**8.3.10 EthTrcv\_GetLinkState**

*Service Name* EthTrcv\_GetLinkState

)

returned and no development error shall be raised. ⌋()

uint8 TrcvIdx,

44 of 89 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver

ETHTRCV\_LINK\_STATE\_DOWN: transceiver is disconnected ETHTRCV\_LINK\_STATE\_ACTIVE: transceiver is connected

E\_NOT\_OK: transceiver could not be initialized

The function shall read the current transceiver link state, expect for the following

Transceiver Driver detect that a sleep process is performed for the given TrcvIdx, then ETHTRCV\_LINK\_STATE\_DOWN shall be returned. ⌋(SRS\_Eth\_00040)

**Note**: OA TC10 compliant Ethernet hardware is not able to transfer data on the date line, if a sleep process is performed. In that case a link down is reported to the upper

If development error detection is enabled: the function shall check that the service EthTrcv\_Init was previously called. If the check fails, the function shall raise the development error ETHTRCV\_E\_UNINIT otherwise (if DET is disabled) return

If development error detection is enabled: the function shall check the parameter TrcvIdx for being valid. If the check fails, the function shall raise the development

If development error detection is enabled: the function shall check the parameter

The function shall be pre compile time configurable On/Off by the configuration

Caveat: The function requires previous transceiver initialization (EthTrcv\_Init). ⌋()

Std\_ReturnType EthTrcv\_GetBaudRate (

EthTrcv\_BaudRateType\* BaudRatePtr

development error ETHTRCV\_E\_PARAM\_POINTER otherwise (if DET is disabled)

error ETHTRCV\_E\_INV\_TRCV\_IDX otherwise (if DET is disabled) return

LinkStatePtr for being valid. If the check fails, the function shall raise the

If EthTrcvWakeupSleepOnDatalineEnabled set to TRUE and the Ethernet

layer, to indicate that communication is not possible on data line

condition:

[SWS\_EthTrcv\_00063] ⌈

[SWS\_EthTrcv\_00064]⌈

[SWS\_EthTrcv\_00065]⌈

return E\_NOT\_OK. ⌋()

[SWS\_EthTrcv\_00066]⌈

[SWS\_EthTrcv\_00067] ⌈

**[SWS\_EthTrcv\_00068]**⌈

*Service* 

*Syntax*

*Service ID* 

*[hex]* 0x07

parameter: EthTrcvGetLinkStateApi. ⌋()

<span id="page-44-0"></span>**8.3.11 EthTrcv\_GetBaudRate**

*Name* EthTrcv\_GetBaudRate

)

*Sync/Async* Synchronous

uint8 TrcvIdx,

E\_NOT\_OK. ⌋()

E\_NOT\_OK.⌋()

45 of 89 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver

*(in)* TrcvIdx Index of the transceiver within the context of the Ethernet Transceiver

RATE\_2500MBIT: 2500MBit connection

If development error detection is enabled: the function shall check that the service EthTrcv\_Init was previously called. If the check fails, the function shall raise the development error ETHTRCV\_E\_UNINIT otherwise (if DET is disabled) return

If development error detection is enabled: the function shall check the parameter TrcvIdx for being valid. If the check fails, the function shall raise the development

If development error detection is enabled: the function shall check the parameter

The function shall be pre compile time configurable On/Off by the configuration

Caveat: The function requires previous transceiver initialization (EthTrcv\_Init). ⌋()

development error ETHTRCV\_E\_PARAM\_POINTER otherwise (if DET is disabled)

error ETHTRCV\_E\_INV\_TRCV\_IDX otherwise (if DET is disabled) return

BaudRatePtr for being valid. If the check fails, the function shall raise the

E\_NOT\_OK: transceiver could not be initialized

ETHTRCV\_BAUD\_RATE\_10MBIT: 10MBit connection ETHTRCV\_ BAUD\_RATE\_100MBIT: 100MBit connection ETHTRCV\_BAUD\_ RATE\_1000MBIT: 1000MBit connection ETHTRCV\_BAUD\_

*Reentrancy* Non Reentrant

Baud RatePtr

Std\_- Return-Type

Driver

E\_OK: success

*Description* Obtains the baud rate of the indexed transceiver

The function shall read the current transceiver baud rate. ⌋()

*Parameters* 

*Parameters* 

*Parameters* 

*Return value*

*Available via* EthTrcv.h

[SWS\_EthTrcv\_00069] ⌈

[SWS\_EthTrcv\_00070]⌈

[SWS\_EthTrcv\_00071]⌈

[SWS\_EthTrcv\_00072]⌈

return E\_NOT\_OK. ⌋()

[SWS\_EthTrcv\_00073]⌈

[SWS\_EthTrcv\_00074] ⌈

[SWS\_EthTrcv\_00089] ⌈

parameter: EthTrcvGetBaudRateApi. ⌋()

E\_NOT\_OK.⌋()

E\_NOT\_OK. ⌋()

*(out)*

⌋()

*(inout)* None

46 of 89 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver

Caveat: The function is not required or called by an upper layer BSW software

Std\_ReturnType EthTrcv\_GetDuplexMode (

EthTrcv\_DuplexModeType\* DuplexModePtr

*(in)* TrcvIdx Index of the transceiver within the context of the Ethernet Transceiver Driver

E\_OK: success

*Description* Obtains the duplex mode of the indexed transceiver

The function shall read the current transceiver duplex mode. ⌋()

ETHTRCV\_DUPLEX\_MODE\_HALF: half duplex connections ETHTRCV\_DUPLEX\_MODE\_FULL: full duplex connection

E\_NOT\_OK: transceiver could not be initialized

component. ⌋()

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(out)*

⌋()

*[hex]* 0x08

*(inout)* None

*Return value* Std\_-

*Available via* EthTrcv.h

[SWS\_EthTrcv\_00076] ⌈

[SWS\_EthTrcv\_00077] ⌈

[SWS\_EthTrcv\_00078]⌈

[SWS\_EthTrcv\_00079]⌈

E\_NOT\_OK.⌋()

E\_NOT\_OK.⌋()

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

Duplex ModePtr

ReturnType

**[SWS\_EthTrcv\_00075]**⌈

<span id="page-46-0"></span>**8.3.12 EthTrcv\_GetDuplexMode**

*Service Name* EthTrcv\_GetDuplexMode

)

uint8 TrcvIdx,

47 of 89 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver

If development error detection is enabled: the function shall check that the service EthTrcv\_Init was previously called. If the check fails, the function shall raise the development error ETHTRCV\_E\_UNINIT otherwise (if DET is disabled) return

If development error detection is enabled: the function shall check the parameter TrcvIdx for being valid. If the check fails, the function shall raise the development

error ETHTRCV\_E\_INV\_TRCV\_IDX otherwise (if DET is disabled) return

If development error detection is enabled: the function shall check the parameter DuplexModePtr for being valid. If the check fails, the function shall raise the

The function shall be pre compile time configurable On/Off by the configuration

Caveat: The function requires previous transceiver initialization (EthTrcv\_Init). ⌋()

Caveat: The function is not required or called by an upper layer BSW software

Std\_ReturnType EthTrcv\_SetPhyTestMode (

EthTrcv\_PhyTestModeType Mode

*Reentrancy* Reentrant for different TrcvIdx. Non reentrant for the same TrcvIdx.

Mode Test mode to be activated

Transceiver Driver

TrcvIdx Index of the transceiver within the context of the Ethernet

E\_OK: The request has been accepted

E\_NOT\_OK: The request has not been accepted.

return E\_NOT\_OK. ⌋()

[SWS\_EthTrcv\_00080] ⌈

[SWS\_EthTrcv\_00081] ⌈

[SWS\_EthTrcv\_00090] ⌈

**[SWS\_EthTrcv\_91003]**⌈

*Service ID [hex]* 0x11

*(inout)* None

*Parameters (out)* None

*Return value* Std\_Return-

*Available via* EthTrcv.h

[SWS\_EthTrcv\_00166] ⌈

⌋(SRS\_Eth\_00117)

Type

*Description* Activates a given test mode.

EthTrcv\_SetPhyTestMode shall return E\_NOT\_OK. ⌋()

*Parameters (in)*

*Parameters* 

*Sync/Async* Synchronous

component. ⌋()

*Syntax*

parameter: EthTrcvGetDuplexModeApi. ⌋()

<span id="page-47-0"></span>**8.3.13 EthTrcv\_SetPhyTestMode**

*Service Name* EthTrcv\_SetPhyTestMode

)

uint8 TrcvIdx,

development error ETHTRCV\_E\_PARAM\_POINTER otherwise (if DET is disabled)

48 of 89 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver

If the internal cable diagnostic state is ETHTRCV\_CABLEDIAG\_PENDING, the

If development error detection is enabled: the function EthTrcv\_SetPhyTestMode shall check the parameter Mode for being supported by the hardware. If the check

The function shall be pre compile time configurable On/Off by the configuration

Std\_ReturnType EthTrcv\_SetPhyLoopbackMode (

TrcvIdx Index of the transceiver within the context of the Ethernet

E\_OK: The request has been accepted

E\_NOT\_OK: The request has not been accepted.

EthTrcv\_PhyLoopbackModeType Mode

*Reentrancy* Reentrant for different TrcvIdx. Non reentrant for the same TrcvIdx.

Transceiver Driver

Mode Loopback mode to be activated

parameter EthTrcvSetPhyTestModeApi (ECUC\_EthTrcv\_00047). ⌋()

[SWS\_EthTrcv\_00147] ⌈

[SWS\_EthTrcv\_00169] ⌈

**[SWS\_EthTrcv\_91005]**⌈

*Service ID [hex]* 0x12

*(inout)* None

*Parameters (out)* None

*Return value* Std\_Return-

*Available via* EthTrcv.h

[SWS\_EthTrcv\_00167] ⌈

[SWS\_EthTrcv\_00149] ⌈

⌋(SRS\_Eth\_00117)

Type

*Description* Activates a given loopback mode.

*Parameters (in)*

*Parameters* 

*Sync/Async* Synchronous

*Syntax*

fails, the function shall raise the development error ETHTRCV\_E\_NOT\_SUPPORTED.⌋(SRS\_Eth\_00117)

<span id="page-48-0"></span>**8.3.14 EthTrcv\_SetPhyLoopbackMode**

*Service Name* EthTrcv\_SetPhyLoopbackMode

)

uint8 TrcvIdx,

49 of 89 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver

EthTrcv\_SetPhyLoopbackMode shall check the parameter Mode for being supported

If the internal cable diagnostic state is ETHTRCV\_CABLEDIAG\_PENDING, the

EthTrcv\_SetPhyLoopbackMode shall return E\_NOT\_OK. ⌋()

If development error detection is enabled: the function

by the hardware. If the check fails, the function shall raise the development error

Std\_ReturnType EthTrcv\_GetPhySignalQuality (

ETHTRCV\_E\_NOT\_SUPPORTED.⌋(SRS\_Eth\_00117)

uint8 TrcvIdx,

uint32\* SignalQualityPtr

*Reentrancy* Reentrant for different TrcvIdx. Non reentrant for the same TrcvIdx.

*Parameters (in)* TrcvIdx Index of the transceiver within the context of the Ethernet Transceiver Driver

*Description* Obtains the current signal quality of the link of the indexed transceiver

Std\_ReturnType EthTrcv\_SetPhyTxMode (

EthTrcv\_PhyTxModeType Mode

*Reentrancy* Reentrant for different TrcvIdx. Non reentrant for the same TrcvIdx.

Transceiver Driver

Mode Transmission mode to be activated

Ptr Pointer to the memory where the signal quality shall be stored.

E\_NOT\_OK: The request has not been accepted.

E\_OK: The request has been accepted

<span id="page-49-0"></span>**8.3.15 EthTrcv\_GetPhySignalQuality**

*Service Name* EthTrcv\_GetPhySignalQuality

)

**[SWS\_EthTrcv\_91001]**⌈

*Service ID [hex]* 0x10

*(inout)* None

*Parameters (out)* SignalQuality

*Return value* Std\_Return-

*Available via* EthTrcv.h

**[SWS\_EthTrcv\_91007]**⌈

*Service ID [hex]* 0x13

*Parameters (in)*

*Sync/Async* Synchronous

⌋(SRS\_Eth\_00117)

*Syntax*

Type

<span id="page-49-1"></span>**8.3.16 EthTrcv\_SetPhyTxMode**

*Service Name* EthTrcv\_SetPhyTxMode

)

uint8 TrcvIdx,

*Sync/Async* Synchronous

*Syntax*

*Parameters* 

50 of 89 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver

TrcvIdx Index of the transceiver within the context of the Ethernet

E\_OK: The request has been accepted

If the internal cable diagnostic state is ETHTRCV\_CABLEDIAG\_PENDING, the

If development error detection is enabled: the function EthTrcv\_SetPhyTxMode shall check the parameter Mode for being supported by the hardware. If the check fails, the function shall raise the development error ETHTRCV\_E\_NOT\_SUPPORTED.⌋()

Std\_ReturnType EthTrcv\_RunCableDiagnostic (

*Reentrancy* Reentrant for different TrcvIdx. Non reentrant for the same TrcvIdx.

*Description* Trigger the cable diagnostics for the given Ethernet transceiver.

*Parameters (in)* TrcvIdx Index of the Ethernet transceiver within the context of the Ethernet Transceiver Driver.

E\_NOT\_OK: The request has not been accepted

*Parameters* 

*(inout)* None

*Parameters (out)* None

*Return value* Std\_Return-

*Available via* EthTrcv.h

[SWS\_EthTrcv\_00168] ⌈

[SWS\_EthTrcv\_00148] ⌈

**[SWS\_EthTrcv\_91011]**⌈

*Service ID [hex]* 0x16

*(inout)* None

*(out)* None

*Return value* Std\_Return-

*Available via* EthTrcv.h

Type

*Syntax*

*Parameters* 

*Parameters* 

⌋()

⌋(SRS\_Eth\_00117)

Type

*Description* Activates a given transmission mode.

EthTrcv\_SetPhyTxMode shall return E\_NOT\_OK. ⌋()

<span id="page-50-0"></span>**8.3.17 EthTrcv\_ RunCableDiagnostic**

*Service Name* EthTrcv\_RunCableDiagnostic

)

*Sync/Async* Asynchronous

uint8 TrcvIdx

51 of 89 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver

E\_OK: The trigger has been accepted.

E\_NOT\_OK: The trigger has not been accepted.

The function shall be pre compile time configurable On/Off by the configuration

Std\_ReturnType EthTrcv\_GetCableDiagnosticsResult (

EthTrcv\_CableDiagResultType\* ResultPtr

*Reentrancy* Reentrant for different TrcvIdx. Non reentrant for the same TrcvIdx.

be stored

*Description* Retrieves the cable diagnostics result of a given transceiver.

*Parameters (in)* TrcvIdx Index of the transceiver within the context of the Ethernet Transceiver Driver

*Parameters (out)* ResultPtr Pointer to the location where the cable diagnostics result shall

The function shall be pre compile time configurable On/Off by the configuration

Std\_ReturnType EthTrcv\_GetPhyIdentifier (

parameter EthTrcvEnableCableDiagnosticApi (ECUC\_EthTrcv\_00054).⌋()

E\_OK: The request has been accepted

E\_NOT\_OK: The request has not been accepted

parameter EthTrcvEnableCableDiagnosticApi (ECUC\_EthTrcv\_00054).

<span id="page-51-0"></span>**8.3.18 EthTrcv\_GetCableDiagnosticsResult**

*Service Name* EthTrcv\_GetCableDiagnosticsResult

)

uint8 TrcvIdx,

[SWS\_EthTrcv\_00170] ⌈

**[SWS\_EthTrcv\_91009]**⌈

*Service ID [hex]* 0x14

*(inout)* None

*Return value* Std\_Return-

*Available via* EthTrcv.h

[SWS\_EthTrcv\_00171] ⌈

**[SWS\_EthTrcv\_91010]**⌈

*Syntax*

⌋(SRS\_Eth\_00117)

Type

<span id="page-51-1"></span>**8.3.19 EthTrcv\_GetPhyIdentifier**

*Service Name* EthTrcv\_GetPhyIdentifier

)

uint8 TrcvIdx,

uint32\* OrgUniqueIdPtr, uint8\* ModelNrPtr, uint8\* RevisionNrPtr

*Sync/Async* Synchronous

⌋()

*Syntax*

*Parameters* 

52 of 89 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver

Pointer to the memory where the Organizationally Unique

ModelNrPtr Pointer to the memory where the Manufacturer's Model Number

E\_NOT\_OK: The request has not been accepted

RevisionNrPtr Pointer to the memory where the Revision Number shall be

E\_OK: The request has been accepted

*Service ID [hex]* 0x15

*(inout)* None

OrgUniqueId

Ptr

Type

<span id="page-52-0"></span>**8.3.20 EthTrcv\_GetMacMethod**

*Service Name* EthTrcv\_GetMacMethod (draft)

uint8\* TrcvIdx,

**[SWS\_EthTrcv\_91014]**{DRAFT} ⌈

)

*Return value* Std\_Return-

*Available via* EthTrcv.h

[SWS\_EthTrcv\_00172] ⌈

⌋(SRS\_Eth\_00117)

*Syntax*

*Service ID* 

*[hex]* 0x18

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Parameters* 

*Parameters* 

*(out)*

*Sync/Async* Synchronous

*Reentrancy* Reentrant for different TrcvIdx. Non reentrant for the same TrcvIdx.

*Parameters (in)* TrcvIdx Index of the transceiver within the context of the Ethernet Transceiver Driver

Identifier shall be stored.

*Description* Obtains the PHY identifier of the Ethernet Transceiver according to IEEE 802.3-

The function shall be pre compile time configurable On/Off by the configuration

Std\_ReturnType EthTrcv\_GetMacMethod (

EthTrcv\_MacMethodType\* MacModePtr

shall be stored.

stored.

2015 chapter 22.2.4.3.1 PHY Identifer.

parameter EthTrcvGetPhyIdentifierApi (ECUC\_EthTrcv\_00046).⌋()

53 of 89 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver

*Parameters (in)* TrcvIdx Index of the transceiver within the context of the Ethernet Transceiver Driver

ETHTRCV\_MAC\_TYPE\_CSMA\_CD: Carrier-sense multiple

ETHTRCV\_MAC\_TYPE\_PLCA: Physical layer collision

E\_NOT\_OK: MacType could not be returned

Obtains the media access mode of the transceiver when EthTrcvDuplexMode is

access with collicion detection

If the parameter EthTrcvDuplexMode is set to ETHTRCV\_DUPLEX\_MODE\_HALF the function shall return the current transceiver media access mode. Otherwise, it

If development error detection is enabled: the function shall check that the service EthTrcv\_Init was previously called. If the check fails, the function shall raise the development error ETHTRCV\_E\_UNINIT otherwise (if DET is disabled) return

If development error detection is enabled: the function shall check the parameter TrcvIdx for being valid. If the check fails, the function shall raise the development error ETHTRCV\_E\_INV\_TRCV\_IDX otherwise (if DET is disabled) return

If development error detection is enabled: the function shall check the parameter MacModePtr for being valid. If the check fails, the function shall raise the development error ETHTRCV\_E\_PARAM\_POINTER otherwise (if DET is disabled)

Caveat: The function requires previous transceiver initialization (EthTrcv\_Init). ⌋()

avoidance

E\_OK: success

configured as ETHTRCV\_DUPLEX\_MODE\_HALF

*Parameters* 

*Parameters* 

*Description*

E\_NOT\_OK. ⌋()

E\_NOT\_OK. ⌋()

return E\_NOT\_OK. ⌋()

**[SWS\_EthTrcv\_00082]**⌈

⌋()

*(inout)* None

*(out)* MacModePtr

*Return value* Std\_Return-

*Available via* EthTrcv.h

[SWS\_EthTrcv\_00174]{DRAFT} ⌈

[SWS\_EthTrcv\_00175]{DRAFT} ⌈

[SWS\_EthTrcv\_00176]{DRAFT} ⌈

[SWS\_EthTrcv\_00177]{DRAFT} ⌈

[SWS\_EthTrcv\_00178]{DRAFT} ⌈

<span id="page-53-0"></span>**8.3.21 EthTrcv\_GetVersionInfo**

*Service Name* EthTrcv\_GetVersionInfo

*Syntax* void EthTrcv\_GetVersionInfo (

shall return E\_NOT\_OK. ⌋(SRS\_Eth\_00149)

Type

**Tags:**atp.Status=draft

54 of 89 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver

Std\_VersionInfoType\* VersionInfoPtr

)

*Parameters (out)* VersionInfoPtr Version information of this module

If development error detection is enabled: the function shall check the parameter

The function shall be pre compile time configurable On/Off by the configuration

VersionInfoPtr for being valid. If the check fails, the function shall raise the

*Description* Returns the version information of this module

development error ETHTRCV\_E\_PARAM\_POINTER. ⌋()

<span id="page-54-0"></span>parameter EthTrcvVersionInfoApi (ECUC\_EthTrcv\_00004). ⌋()

void EthTrcv\_ReadMiiIndication (

*Reentrancy* Non Reentrant for the same CtrlIdx, reentrant for different

*Service ID [hex]* 0x0b

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (in)* None

*Parameters (inout)* None

*Return value* None

[SWS\_EthTrcv\_00093]⌈

[SWS\_EthTrcv\_00173] ⌈

**[SWS\_EthTrcv\_00108]**⌈

*Syntax*

*Service ID* 

*[hex]* 0x09

*Sync/Async* Synchronous

**8.4 Callback notifications**

<span id="page-54-1"></span>**8.4.1 EthTrcv\_ReadMiiIndication**

*Service Name* EthTrcv\_ReadMiiIndication

)

uint8 CtrlIdx, uint8 TrcvIdx, uint8 RegIdx, uint8 RegVal

⌋()

*Available via* EthTrcv.h

55 of 89 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver

CtrlIdx Index of the controller within the context of the Ethernet Driver

TrcvIdx Index of the transceiver on the MII

void EthTrcv\_WriteMiiIndication (

*Reentrancy* Non Reentrant for the same CtrlIdx, reentrant for different

TrcvIdx Index of the transceiver on the MII

RegIdx Index of the transceiver register on the MII

RegIdx Index of the transceiver register on the MII

*Description* Called when information has been read out via MII interface. Triggered by previous Eth\_ReadMii call. Can directly be called within Eth\_ReadMii.

RegVal Value contained in the indexed register

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* None

*Available via* EthTrcv.h

**[SWS\_EthTrcv\_00109]**⌈

<span id="page-55-0"></span>**8.4.2 EthTrcv\_WriteMiiIndication**

)

*Service Name* EthTrcv\_WriteMiiIndication

uint8 CtrlIdx, uint8 TrcvIdx, uint8 RegIdx

*(in)*

⌋()

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* None

*Available via* EthTrcv.h

*(in)*

*[hex]* 0x0a

*Sync/Async* Synchronous

56 of 89 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver

*Description* Called when information has been written via MII interface. Triggered by previous Eth\_WriteMii call. Can directly be called within Eth\_WriteMii.

CtrlIdx Index of the controller within the context of the Ethernet Driver

<span id="page-56-0"></span>⌋()

**8.5 Interrupt service routines**

**8.6 Scheduled functions**

<span id="page-56-2"></span>**8.6.1 EthTrcv\_MainFunction**

*Name* EthTrcv\_MainFunction

)

*Available via* SchM\_EthTrcv.h

[SWS\_EthTrcv\_00107] ⌈

[SWS\_EthTrcv\_00141] ⌈

mode changed. ⌋()

void

void EthTrcv\_MainFunction (

wakeup events if EthTrcvWakeUpSupport is set to

ETHTRCV\_WAKEUP\_BY\_POLLING. ⌋()

[SWS\_EthTrcv\_00191]{DRAFT} ⌈ If EthTrcvWakeUpSupport is set to

WakeupSource. ⌋(SRS\_Eth\_00108)

[SWS\_EthTrcv\_00192]{DRAFT} ⌈

Support is set to ETHTRCV\_WAKEUP\_BY\_POLLING.

Used for polling state changes. Calls EthIf\_TrcvModeIndication when the transceiver

The function EthTrcv\_MainFunction() shall check for wake up reasons and shall store

ETHTRCV\_WAKEUP\_BY\_ASYNCHRONOUS\_CHECK, the EthTrcv\_MainFunction

Wakeup.Indication of those EthTrcvs where the check for wake-up was requested by EthTrcv\_CheckWakeup. If a wake-up is detected, the Ethernet Transceiver Driver shall inform the EcuM by calling EcuM\_SetWakeupEvent with the corresponding

shall check the maintained Ethernet hardware (PHY) for a signaled

**[SWS\_EthTrcv\_00106]**⌈

*Service* 

*Syntax*

*Service ID* 

*Description*

⌋()

*[hex]* 0x0c

<span id="page-56-1"></span>The Ethernet Transceiver Driver does not provide any interrupt service routines.

Used for polling state changes and wakeup reasons. Calls EthIf\_TrcvModeIndication when the transceiver mode changed. Stores wakeup events if EthTrcvWakeUp

57 of 89 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver

If EthTrcvWakeupSleepOnDatalineEnabled is set to TRUE and

If EthTrcvWakeupSleepOnDatalineEnabled is set to TRUE, the

specification of OA TC10 (see [\[23\]](#page-10-0)). ⌋(SRS\_Eth\_00151)

rejected by the counter part of the Ethernet connection.

SRS\_Eth\_00152)

[SWS\_EthTrcv\_00193]{DRAFT} ⌈

[SWS\_EthTrcv\_00194]{DRAFT} ⌈

[SWS\_EthTrcv\_00195]{DRAFT} ⌈

[SWS\_EthTrcv\_00196]{DRAFT} ⌈

EthTrcv. ⌋(SRS\_Eth\_00154)

EthTrcvActAsSlavePassiveEnabled is set to TRUE, the EthTrcv\_MainFunction shall evaluate the maintained Ethernet hardware (PHY) for a signaled Sleep.Indication (see [\[23\]](#page-10-0)). If a Sleep.Indication is detected, the Ethernet Transceiver Driver shall

inform the EthIf by calling EthIf\_SleepIndication.⌋(SRS\_ModeMgm\_09267,

EthTrcv\_MainFunction shall process running delay timers. If a sleep delay timer exceeds and the requested transceiver mode is still ETH\_MODE\_DOWN, the Ethernet Transceiver driver shall trigger a sleep request according to the

The following requirements specify the procedure in case a sleep request was

If EthTrcvWakeupSleepOnDatalineEnabled is set to TRUE, the requested transceiver mode is still ETH\_MODE\_DOWN and SleepFail.Indication was reported less than EthTrcvSleepRequestNumberOfRepetitions, the Ethernet Transceiver driver shall trigger a sleep request according to the specification of OA TC10 (see [\[23\]](#page-10-0)) after EthTrcvSleepRequestRepetitionPeriod has been elapsed. ⌋(SRS\_Eth\_00155)

If EthTrcvWakeupSleepOnDatalineEnabled is set to TRUE, the requested transceiver

After each call of EthTrcv\_SetTransceiverMode with ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_REQUEST for a particular EthTrcv the EthTrcv\_MainFunction shall repeat a wake-up request EthTrcvWakeupRequestNumberOfRepetitions times with a delay of EthTrcvWakeUpRequestRepetitionPeriod in between as long as no EthTrcv\_SetTransceiverMode with ETH\_MODE\_DOWN occurs for the same

EthTrcvSleepRequestNumberOfRepetitions times, the Ethernet Transceiver driver

EthTrcvForceSleepEnabled is set to true the Ethernet Transceiver driver shall additionally force the Ehternet hardware (PHY) to go to sleep. ⌋(SRS\_Eth\_00155)

mode is still ETH\_MODE\_DOWN and SleepFail.Indication was reported

shall call EthIf\_TrcvModeIndication(ETH\_MODE\_DOWN). If

The EthTrcv\_MainFunction checks all EthTrcvs with EthTrcvWakeupSleepOnDatalineEnabled is set to TRUE where the sleep request was triggered (requested mode ETH\_MODE\_DOWN): If no SleepFail.Indication was signaled within the configured time period specified by EthTrcvSleepRequestRepetitionPeriod, then the sleep request was confirmed by the connected Ethernet hardware (PHY). Thus, the Ethernet hardware transit to sleep.

58 of 89 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver

Called by SW-Cs or BSW modules to report monitor status information to the Dem. BSW modules calling Dem\_SetEventStatus can safely ignore the return value. This API will be available only if ({Dem/Dem ConfigSet/DemEventParameter/DemEventReportingType} ==

Called asynchronously when a mode change has been read out. If the function is triggered by previous call of EthTrcv\_SetTransceiverMode it

Invokes the SchM\_Enter function to enter a module local exclusive

<span id="page-58-0"></span>**8.7 Expected Interfaces**

<span id="page-58-1"></span>**8.7.1 Mandatory Interfaces**

**[SWS\_EthTrcv\_00085]**⌈

*Header* 

EthIf.h

Sch M\_<Mip>.h

Sch

<span id="page-58-2"></span>**8.7.2 Optional Interfaces**

**[SWS\_EthTrcv\_00086]**⌈

*Header* 

*File Description*

Eth\_ReadMii Eth.h Reads a transceiver register

receiver

Error Det.h Service to report development errors.

EcuM.h Sets the wakeup event.

*File Description*

area.

module.

*API Function*

Dem\_Set-

EthIf\_Trcv-Mode-Indication

SchM\_- Enter\_Eth-Trcv

⌋()

module.

*API Function*

Det\_Report-

EcuM\_Set-Wakeup-Event

EthIf\_Sleep-

Indication EthIf.h

SchM\_Exit\_- EthTrcv

EventStatus Dem.h

This chapter lists all interfaces required from other modules.

This chapter defines all interfaces required to fulfill the core functionality of the

STANDARD\_REPORTING)

can directly be called within the trigger function.

M\_<Mip>.h Invokes the SchM\_Exit function to exit an exclusive area.

This chapter defines all interfaces required to fulfill an optional functionality of the

59 of 89 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver

This API is called by the corresponding EthTrcv, if a sleep indication was detected on the network. This could be used e.g. for Ethernet hardware which is compliant to the OA TC10. In this case the Ethernet hardware

Eth\_WriteMii Eth.h Configures a transceiver register or triggers a function offered by the

(PHY) detect an Sleep.Indication which was triggered by a Sleep.Request

of the connected link partner. **Tags:**atp.Status=draft

Notification Icu.h This function disables the notification of a channel.

is usually a callback function. The function names are configurable.

void <EthTrcvWakeUpCallout> (

Idx Index of the Ethernet Transceiver

Eth\_ModeType TrcvMode

Notification Icu.h This function enables the notification on the given channel.

Swt.h Generic API for reading the content of a transceiver register

Swt.h Generic API for writing the content of a transceiver register

This chapter lists all interfaces with configurable target functions. The target function

EthSwt\_- ReadTrcv-Register

EthSwt\_- WriteTrcv-Register

Icu\_Disable-

Icu\_Enable-

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* None

*(in)*

*[hex]* 0x11

⌋()

Eth

Eth

<span id="page-59-0"></span>**8.7.3 Configurable interfaces**

**[SWS\_EthTrcv\_00144]**{DRAFT} ⌈

)

*Sync/Async* Asynchronous

*Reentrancy* Non Reentrant Dont care

Trcv

Trcv Mode

*Name* <EthTrcvWakeUpCallout> (draft)

uint8 TrcvIdx,

60 of 89 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver

*Description* Indicates an wake-up request for the specified Ethernet Transceiver. The given Trcv

E.g. used for PHYs with a compliant to OA TC10.

ETH\_MODE\_ACTIVE: enable the transceiver ETH\_MODE\_ACTIVE\_ WITH\_WAKEUP\_REQUEST: enable the transceiver and request to trigger a wake-up on the network, if the used Ethernet PHY support such a feature.

Mode indicates if the request is based on a remote request from the network (ETH\_ MODE\_ACTIVE) or if the request is based on active user request (ETH\_MODE\_ ACTIVE\_WITH\_WAKEUP\_REQUEST). The callback function Ccan be used to trigger integrator code that initiates a remote wake-up .(e.g. trigger a wake-up line for

The callback function shall be configurable by the configuration parameter:

an active user request). **Tags:**atp.Status=draft

*Available via* EthTrcv\_Externals.h

[SWS\_EthTrcv\_00145] ⌈

EthTrcvWakeUpCallout. ⌋()

⌋()

61 of 89 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver

The usage of the Ethernet Transceiver Driver is depicted in the sequence diagrams

<span id="page-61-0"></span>**9 Sequence diagrams**

of the Ethernet Interface.

62 of 89 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver

<span id="page-62-0"></span>**10 Configuration specification**

comprehension.

Driver.

Ethernet Transceiver Driver.

In general, this chapter defines configuration parameters and their clustering into

fundamentals. It also specifies a template (table) you shall use for the parameter specification. We intend to leave Chapter 10.1 in the specification to guarantee

Chapter 10.2 specifies the structure (containers) and the parameters of the module

Chapter 10.3 specifies published information of the module Ethernet Transceiver

containers. In order to support the specification Chapter 10.1 describes

63 of 89 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver

<span id="page-63-0"></span>**10.1 Containers and configuration parameters**

mappings which are not supported by the implementation. ⌋()

[SWS\_EthTrcv\_00155] ⌈

The following chapters summarize all configuration parameters. The detailed

The Ethernet Transceiver Driver module shall reject configurations with partition

meanings of the parameters describe Chapters [7](#page-15-0) and Chapter [17.2.2.](#page-21-0)

64 of 89 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver

EthTrcv :EcucModuleDef

lowerMultiplicity = 0 upperMultiplicity = \*

EthTrcvGeneral : EcucParamConfContainerDef

+container

65 of 89 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver

EthTrcvMaxTrcvsSupported : EcucIntegerParamDef

defaultValue = 1 max = 255 min = 0

EthTrcvVersionInfoApi : EcucBooleanParamDef

EthTrcvSetTransceiverModeApi : EcucBooleanParamDef

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

**Figure 10.1: Ethernet Transceiver Driver configuration structure**

+parameter

EthTrcvStartAutoNegotiationApi : EcucBooleanParamDef

EthTrcvGetBaudRateApi : EcucBooleanParamDef

EthTrcvIndex : EcucIntegerParamDef

> min = 0 max = 255

AUTOSAR CP R20-11

EthTrcvDevErrorDetect : EcucBooleanParamDef

EthTrcvVersionInfoApiMacro : EcucBooleanParamDef

EthTrcvGetTransceiverModeApi : EcucBooleanParamDef

> EthTrcvGetLinkStateApi : EcucBooleanParamDef

EthTrcvGetDuplexModeApi : EcucBooleanParamDef

EthTrcv :EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = \*

EthTrcvConfig : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

EthTrcvConfigSet : EcucParamConfContainerDef

+container

+subContainer

EthTrcvIdx :EcucIntegerParamDef

EthTrcvDemEventParameterRefs : EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

EthTrcvMgmtInterface : EcucChoiceContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

EthTrcvAutoNegotiationEnabled : EcucBooleanParamDef EthTrcvSpeed : EcucEnumerationParamDef

EthTrcvDuplexMode : EcucEnumerationParamDef

EthTrcvPhysLayerType : EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

EthTrcvConnNeg : EcucEnumerationParamDef lowerMultiplicity = 1 upperMultiplicity = 1

EthTrcvPortMacLayerType : EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

EthTrcvIcuChannelRef : EcucSymbolicNameReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

EthTrcvWakeUpCallout : EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = 1

+reference

+parameter

+subContainer

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

EthTrcvWakeupMap : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 7

ETHTRCV\_E\_ACCESS : EcucSymbolicNameReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

TRCV\_SPEED\_10 :EcucEnumerationLiteralDef TRCV\_SPEED\_100 :EcucEnumerationLiteralDef TRCV\_SPEED\_1000 :EcucEnumerationLiteralDef

+destination

+reference

ETHTRCV\_DUPLEX\_MODE\_HALF : EcucEnumerationLiteralDef ETHTRCV\_DUPLEX\_MODE\_FULL : EcucEnumerationLiteralDef

> TRCV\_CONN\_NEG\_MASTER : EcucEnumerationLiteralDef TRCV\_CONN\_NEG\_SLAVE : EcucEnumerationLiteralDef TRCV\_CONN\_NEG\_AUTO : EcucEnumerationLiteralDef

TRCV\_MAC\_LAYER\_TYPE\_XXGMII :EcucEnumerationLiteralDef TRCV\_MAC\_LAYER\_TYPE\_XGMII :EcucEnumerationLiteralDef TRCV\_MAC\_LAYER\_TYPE\_XMII :EcucEnumerationLiteralDef

TRCV\_PHYS\_LAYER\_TYPE\_1000BASE\_T1 : EcucEnumerationLiteralDef TRCV\_PHYS\_LAYER\_TYPE\_100BASE\_T1 : EcucEnumerationLiteralDef TRCV\_PHYS\_LAYER\_TYPE\_1000BASE\_T : EcucEnumerationLiteralDef TRCV\_PHYS\_LAYER\_TYPE\_100BASE\_TX : EcucEnumerationLiteralDef

> IcuChannel : EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1 *(from ICU)*

+literal

+destination

+literal

+literal

+literal +literal +literal

+literal

+literal +literal +literal +literal +literal

+literal

+literal +literal

+parameter

+reference

EthTrcvWakeupSourceRef : EcucSymbolicNameReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

EthTrcvWakeupReason : EcucEnumerationParamDef lowerMultiplicity = 1 upperMultiplicity = 1

DemEventParameter : EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 1 *(from Dem)*

min = 0 max = 255 symbolicNameValue = true EthTrcvCtrlIdx :EcucIntegerParamDef

min = 0 max = 255

+subContainer

+subContainer

+parameter

+parameter

66 of 89 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver

+literal

+literal

+literal

+literal +literal

+literal +literal

+destination

IcuChannelId : EcucIntegerParamDef min = 0 max = 65535 symbolicNameValue = true *(from ICU)*

> EcuMWakeupSource :EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 32 *(from EcuM)*

+parameter

ETHTRCV\_WUR\_GENERAL : EcucEnumerationLiteralDef ETHTRCV\_WUR\_BUS : EcucEnumerationLiteralDef ETHTRCV\_WUR\_INTERNAL : EcucEnumerationLiteralDef ETHTRCV\_WUR\_RESET : EcucEnumerationLiteralDef ETHTRCV\_WUR\_POWER\_ON : EcucEnumerationLiteralDef ETHTRCV\_WUR\_PIN : EcucEnumerationLiteralDef ETHTRCV\_WUR\_SYSERR : EcucEnumerationLiteralDef

EcuMWakeupSourceId : EcucIntegerParamDef symbolicNameValue = true min = 0 max = 31 *(from EcuM)*

**Figure 10.2: Ethernet Transceiver Driver Transceiver configuration structure**

*Module Description* Configuration of Ethernet Transceiver Driver module

*Supported Config Variants* VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

EthTrcvConfigSet 1 This container contains the configuration parameters and sub

EthTrcvGeneral 1 General configuration of Ethernet Transceiver Driver module

*Description* This container contains the configuration parameters and sub containers of

the AUTOSAR EthTrcv module.

EthTrcvConfig 1..\* Configuration of the individual transceiver

containers of the AUTOSAR EthTrcv module.

<span id="page-66-0"></span>**10.1.1 EthTrcv**

*Included Containers* 

*Module Name EthTrcv*

<span id="page-66-1"></span>**10.1.2 EthTrcvConfigSet**

*Parent Container* EthTrcv

*Configuration Parameters* 

<span id="page-66-2"></span>**10.1.3 EthTrcvConfig**

*Configuration Parameters* 

*Multiplicity* 0..1

*Multiplicity* false

*Default value* --

*Post-Build Variant* 

*Included Containers* 

*Post-Build Variant Support* true

*SWS Item* **ECUC\_EthTrcv\_00034 :** 

*SWS Item* **ECUC\_EthTrcv\_00016 :** 

*SWS Item* **ECUC\_EthTrcv\_00012 :** 

*SWS Item* **ECUC\_EthTrcv\_00071 :** 

*Type* EcucBooleanParamDef

*Container Name* EthTrcvConfig *Parent Container* EthTrcvConfigSet

*Parent Container* EthTrcvConfig

*Container Name* EthTrcvConfigSet

*Container Name Multiplicity Scope / Dependency* 

*Container Name Multiplicity Scope / Dependency* 

*Description* Configuration of the individual transceiver

*Name* EthTrcvActAsSlavePassiveEnabled

**Tags:**

atp.Status=draft

67 of 89 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver

*Description* Specifies if the ECU is acting as a passive communication slave on the

ComMNMVariant set to SLAVE\_PASSIVE).

corresponding ComM channel (corresponding ComM channel has

If the parameter is set to TRUE, the Ethernet transceiver driver shall poll the maintained Ethernet hardware for a signaled Sleep.Indication (according to OA TC10) in the context of the EthTrcv\_MainFunction.

*Pre-compile time* X All Variants

dependency: This parameter is only valid, if

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

dependency: If EthTrcvEnablePLCA is TRUE this parameter shall be set to

TRCV\_PHYS\_LAYER\_TYPE\_10BASE\_T1S this parameter shall be configured

If EthTrcvEnablePLCA is FALSE and EthTrcvPhysLayerType is set to

Note: 10BASE-T1S can be used with PLCA or CSMA/CD media access.

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Description* Specifies the duplex mode of the Ethernet transceiver link if Auto-Negotiation is disabled. This parameter is ignored if Auto-Negotiation is enabled

(EthTrcvConnNeg=TRCV\_CONN\_NEG\_AUTO).

ETHTRCV\_DUPLEX\_MODE\_HALF Half duplex.

*Range* ETHTRCV\_DUPLEX\_MODE\_FULL Full duplex.

EthTrcvWakeupSleepOnDatalineEnabled is set to TRUE and the corresponding ComM channel has set ComMNMVariant to

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Specifies the connection negotiation of the Ethernet transceiver link.

*Range* TRCV\_CONN\_NEG\_AUTO Automatic Negotiation TRCV\_CONN\_NEG\_MASTER Master TRCV\_CONN\_NEG\_NONE PLCA TRCV\_CONN\_NEG\_SLAVE Slave

*Value Configuration Class Pre-compile time* X All Variants

SLAVE\_PASSIVE.

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_EthTrcv\_00025 :** 

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_EthTrcv\_00023 :**  *Name* EthTrcvDuplexMode *Parent Container* EthTrcvConfig

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_EthTrcv\_00074 :**  *Name* EthTrcvForceSleepEnabled

*Parent Container* EthTrcvConfig

(master or slave).

TRCV\_CONN\_NEG\_NONE.

*Name* EthTrcvConnNeg *Parent Container* EthTrcvConfig

*Multiplicity* 1

*Post-Build Variant Value* true

*Multiplicity* 1

*Post-Build Variant Value* true

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*Multiplicity Configuration* 

*Class* 

68 of 89 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver

dependency: EthTrcvConnNeg=TRCV\_CONN\_NEG\_AUTO

*Description* Specifies if the Ethernet hardware (PHY) support to go to sleep without the

repetitions on Sleep.Request (see

**Tags:**

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthTrcv\_00013 :** 

*Multiplicity* 1

*Default value* --

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Name* EthTrcvIdx *Parent Container* EthTrcvConfig

*Multiplicity* 1

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Parent Container* EthTrcvConfig

*Multiplicity* 0..1

*Post-Build Variant Multiplicity* true

*Post-Build Variant Value* true

*Multiplicity Configuration* 

*SWS Item* **ECUC\_EthTrcv\_00044 :**  *Name* EthTrcvMacLayerSpeed

*Type* EcucEnumerationParamDef

*Description* Defines the baud rate of the MAC layer.

*Range* ETH\_MAC\_LAYER\_SPEED\_100M --

*Post-Build Variant* 

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* Specifies the instance ID of the configured transceiver.

*Value Configuration Class Pre-compile time* X All Variants

dependency: This parameter is only valid, if

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Link time* -- *Post-build time* --

ETH\_MAC\_LAYER\_SPEED\_10G -- ETH\_MAC\_LAYER\_SPEED\_10M -- ETH\_MAC\_LAYER\_SPEED\_1G -- ETH\_MAC\_LAYER\_SPEED\_2500M --

EthTrcvWakeupSleepOnDatalineEnabled is set to TRUE.

communication partner according to the OA TC10.

EthTrcvSleepRequestNumberOfRepetitions). If

state after the first unsuccessful Sleep.Request.

confirmation of the Ethernet hardware (PHY) of the linked Ethernet

EthTrcvSleepRequestNumberOfRepetitions is not available, the EthTransceiver driver shall force the Ethernet hardware (PHY) to sleep

If the parameter is set to TRUE, the Ethernet hardware (PHY) support to force its hardware state to the sleep state. This is used, if the Ethernet communication partner do not accept the Sleep.Request after the specified

69 of 89 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME, VARIANT-

POST-BUILD

POST-BUILD

POST-BUILD

1Gbit/s (e.g. GMII, RGMII, SGMII,

10-100Mbit/s (e.g. RMII, RvMII, SMII, MII)

RvGMII, USGMII)

TRCV\_MAC\_LAYER\_TYPE\_XMII MAC layer interface (data) bandwith class

TRCV\_MAC\_LAYER\_TYPE\_XXGMII MAC layer interface (data) bandwith class 10Gbit/s

*Class* POST-BUILD *Post-build time* --

scope: ECU

*Description* Defines the MAC layer subtype of a switch port

*Range* LIGHT --

*SWS Item* **ECUC\_EthTrcv\_00043 :**  *Name* EthTrcvMacLayerSubType

*Type* EcucEnumerationParamDef

scope: ECU

*SWS Item* **ECUC\_EthTrcv\_00035 :**  *Name* EthTrcvMacLayerType

*Type* EcucEnumerationParamDef

*Parent Container* EthTrcvConfig

*Multiplicity* 0..1

*Post-Build Variant Multiplicity* true

*Post-Build Variant Value* true

*Multiplicity Configuration* 

*Class* 

*Parent Container* EthTrcvConfig

*Multiplicity* 0..1

*Post-Build Variant Multiplicity* true

*Post-Build Variant Value* true

*Multiplicity Configuration* 

*Configuration* 

*Class* 

*Value* 

*Class* 

*Scope / Dependency*  *Post-build time* --

REDUCED -- REVERSED -- SERIAL -- STANDARD -- UNIVERSAL\_SERIAL --

*Post-build time* --

*Post-build time* --

*Description* Defines the MAC layer type of the ethernet transceiver.

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME, VARIANT-

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME, VARIANT-

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME, VARIANT-

*Value* 

*Class* 

*Scope / Dependency* 

*Configuration* 

70 of 89 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Range* TRCV\_MAC\_LAYER\_TYPE\_XGMII MAC layer interface (data) bandwith class

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Description* Configuration parameter for the transceiver node ID when the PLCA mode

*Pre-compile time* X All Variants

dependency: This parameter is only relevant in case that

If the value is set to 0, the transceiver is configured as head-node. Note: Within a PLCA cluster the head-node ID shall be unique. A headnode schedules the transmission cycles and the node ID at the client level

maximum burst count could differ per ECU within a PLCA mixed segment.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

EthTrcvEnablePLCA is set to true.

defines the transmission order.

*Description* Defines maximum packets allowed to be transmitted within a TO. The

for 10BASE-T1S is used.

*Value* 

*Class* 

*Class* 

*Scope / Dependency* 

*Configuration* 

scope: ECU

*SWS Item* **ECUC\_EthTrcv\_00056 :** 

*Type* EcucIntegerParamDef

*Parent Container* EthTrcvConfig

*Multiplicity* 0..1

*Multiplicity Configuration* 

*Range* 0 .. 255 *Default value* 255 *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* EthTrcvConfig

*Multiplicity* 0..1

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* EthTrcvConfig

*SWS Item* **ECUC\_EthTrcv\_00059 :** 

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_EthTrcv\_00060 :** 

*Name* EthTrcvPhysLayerPlcaMaxBurstTimer

*Name* EthTrcvPhysLayerPlcaMaxBurstCount

**Tags:**

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

EthTrcvEnablePLCA is set to true.

*Name* EthTrcvPhysLayerPlcaLocalNodeId

**Tags:**

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

71 of 89 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver

*Description* Limits the burst frames in bit time. The maximum burst time could differ per

one ethernet frame per TO shall be transmitted.

dependency: This parameter is only relevant in case that

If EthTrcvPhysLayerPlcaMaxBurstCount is set to 0 (default value), only

ECU within a PLCA mixed segment.

*Link time* -- *Post-build time* --

EthTrcvEnablePLCA is set to true.

*Description* Defines the number of communication participants on the mixed segment.

*Pre-compile time* X All Variants

dependency: This parameter is only relevant in case that

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

EthTrcvEnablePLCA is set to true.

*Description* Timer for the transmission in bit time to evaluate if a Transmission

This value is relevant for the head-node transceiver

dependency: This parameter is only relevant in case that

Note: For PLCA burst mode to work properly this time should be set

(EthTrcvPhysLayerNodeID = 0) in order to know when the BEACON has to

**Tags:**

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_EthTrcv\_00058 :** 

*Type* EcucIntegerParamDef

*Name* EthTrcvPhysLayerPlcaNodeCount

**Tags:**

*Multiplicity* 0..1

*Range* 0 .. 255 *Default value* 128 *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* EthTrcvConfig

*Multiplicity* 0..1

*Multiplicity Configuration* 

*Class* 

*Range* 0 .. 255 *Default value* 8 *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* EthTrcvConfig

*Multiplicity* 0..1

*Multiplicity Configuration* 

*Class* 

*Range* 1 .. 255 *Default value* 32 *Post-Build Variant Value* false

*SWS Item* **ECUC\_EthTrcv\_00057 :** 

*Type* EcucIntegerParamDef

**Tags:**

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

greater than one IPG.

be transmitted.

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

*Name* EthTrcvPhysLayerPlcaTransmitOpportunityTimer

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

Opportunity is yield or not.

72 of 89 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver

*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

EthTrcvEnablePLCA is set to true.

*Description* Specifies the physical layer type of the Ethernet transceiver link.

TRCV\_PHYS\_LAYER\_TYPE\_-

TRCV\_PHYS\_LAYER\_TYPE\_-

TRCV\_PHYS\_LAYER\_TYPE\_-

TRCV\_PHYS\_LAYER\_TYPE\_10BASE\_-

dependency: This parameter is only relevant in case that

This parameter shall be set identical within a PLCA cluster.

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

a Ethernet hardware (PHY), if a pending wake-up was detected while a

The value shall be an integral multiple of EthTrcvMainFunctionPeriod.

*Scope / Dependency* scope: local

*Parent Container* EthTrcvConfig

*Multiplicity* 0..1

*Post-Build Variant Multiplicity* true

*Post-Build Variant Value* true

*Multiplicity Configuration* 

*Configuration* 

*Class* 

*Value* 

*Class* 

*Scope / Dependency* 

*SWS Item* **ECUC\_EthTrcv\_00024 :**  *Name* EthTrcvPhysLayerType

*Type* EcucEnumerationParamDef *Range* TRCV\_PHYS\_LAYER\_TYPE\_- 1000BASE\_T

1000BASE\_T1

100BASE\_T1

100BASE\_TX

scope: local

*SWS Item* **ECUC\_EthTrcv\_00063 :** 

*Parent Container* EthTrcvConfig

*Type* EcucFloatParamDef

*Multiplicity* 0..1

*Default value* --

*Multiplicity Configuration* 

*Multiplicity* false *Post-Build Variant Value* false

*Post-Build Variant* 

*Class* 

*Range* ]0 .. INF[

*Name* EthTrcvSleepModeExecutionDelay

**Tags:**

atp.Status=draft

T1S

73 of 89 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver

*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

*Description* Specifies the time delay in seconds to execute a sleep (see OA TC10) for

ETH\_MODE\_DOWN was requested.

AUTOSAR CP R20-11

physical layer interface 1000BASE-T (1Gbit/s, 4 pairs). Used for consumer

physical layer interface 1000BASE-T1 (1Gbit/s, 1 pair). Used for automotive.

physical layer interface 100BASE-T1 (100Mbit/s, 1 pair). Used for automotive.

physical layer interface 100BASE-TX (100Mbit/s, 2 pairs). Used for consumer

Physical layer interface 10BASE-T1S (10Mbit/s, 2 pairs). Used for automotive.

electronic.

electronic.

*Value Configuration Class Pre-compile time* X All Variants

*Name* EthTrcvSleepRequestNumberOfRepetitions

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

dependency: This parameter is only valid, if

*Description* Specifies the repetition period in seconds of repetitions for a Sleep Request (according to OA TC10).

EthTrcvWakeupSleepOnDatalineEnabled is set to TRUE.

The value shall be a integral multiple of EthTrcvMainFunctionPeriod.

**Tags:**

*Scope / Dependency* scope: local

*Parent Container* EthTrcvConfig

*Multiplicity* 1

*Range* 0 .. 255 *Default value* 0 *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* EthTrcvConfig

*Type* EcucFloatParamDef

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Range* ]0 .. INF[

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_EthTrcv\_00022 :** 

*Name* EthTrcvSpeed *Parent Container* EthTrcvConfig

*Multiplicity* 1

*SWS Item* **ECUC\_EthTrcv\_00072 :** 

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_EthTrcv\_00073 :** 

*Name* EthTrcvSleepRequestRepetitionPeriod

**Tags:**

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

advertised for Auto-Negotiation.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

dependency: This parameter is only valid, if

*Description* Specifies the repetitions to trigger a Sleep.Request (according to OA

EthTrcvWakeupSleepOnDatalineEnabled is set to TRUE.

TC10) if a release of the communication channel was triggered by the upper layer (ETH\_MODE\_DOWN) and a SleepFail.Indication was signaled. Thus, the Ethernet hardware (PHY) of the connected communication partner did not accept the Sleep.Request.

74 of 89 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver

*Description* Specifies the speed of the Ethernet transceiver link in [MBit/s]. If AutoNegotiation is

dependency: This parameter is only valid, if

EthTrcvWakeupSleepOnDatalineEnabled is set to TRUE and EthTrcvSleepRequestNumberOfRepetitions is set greater than 0.

enabled (EthTrcvConnNeg=TRCV\_CONN\_NEG\_AUTO) this is the maximum speed

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_EthTrcv\_00028 :**  *Name* EthTrcvWakeUpCallout

*Type* EcucFunctionNameDef

*SWS Item* **ECUC\_EthTrcv\_00067 :** 

*Type* EcucBooleanParamDef

*Parent Container* EthTrcvConfig

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Name* EthTrcvWakeupForwardLocalEnabled

**Tags:**

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* Configuration of the call-out name.

*Parent Container* EthTrcvConfig

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Default value* - *maxLength* - *minLength* - *regularExpression* --

*Post-Build Variant* 

*Class* 

*Post-Build Variant Value* true

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*Range* TRCV\_SPEED\_10 10 MBit/s

TRCV\_SPEED\_100 100 MBit/s TRCV\_SPEED\_1000 1000 MBit/s

dependency: EthTrcvConnNeg=TRCV\_CONN\_NEG\_AUTO

*Pre-compile time* X All Variants

ETHTRCV\_WAKEUP\_NOT\_SUPPORTED.

*Description* Specifies if remote wake up forwarding is enabled (TRUE) or disabled

(FALSE) for OA TC10 compliant Ethernet Transceiver.

100Base-T1) was received (either WUP or WUR).

If the parameter is set to TRUE, the Ethernet hardware (PHY) activate a local wake up (e.g. via I/O pin), if a remote wake-up on data line (e.g.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* -- *Scope / Dependency* dependency: Only valid if EthTrcvWakeUpSupport is not

*Value Configuration Class Pre-compile time* X All Variants

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

75 of 89 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver

dependency: This parameter is only valid, if

EthTrcvWakeupLocalEnabled is set to TRUE.

EthTrcvWakeupSleepOnDatalineEnabled is set to TRUE and if

*SWS Item* **ECUC\_EthTrcv\_00068 :** 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthTrcv\_00069 :** 

*Name* EthTrcvWakeupLocalDetectionTime

**Tags:**

atp.Status=draft

*Parent Container* EthTrcvConfig

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* EthTrcvConfig

*Type* EcucFloatParamDef

*Range* [1E-6 .. 0.1]

*Scope / Dependency* scope: local

*Parent Container* EthTrcvConfig

*SWS Item* **ECUC\_EthTrcv\_00070 :** 

*Name* EthTrcvWakeupLocalDurationTime

**Tags:**

atp.Status=draft

*Multiplicity* 0..1

*Default value* --

*Multiplicity Configuration* 

*Multiplicity* false *Post-Build Variant Value* false

*Post-Build Variant* 

*Class* 

*Name* EthTrcvWakeupForwardRemoteEnabled

**Tags:**

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

*Description* Specifies if local wake up forwarding is enabled (TRUE) or disabled

Ethernet hardware (PHY).

*Link time* -- *Post-build time* --

dependency: This parameter is only valid, if

EthTrcvWakeupRemoteEnabled set to TRUE.

*Description* Defines the time in seconds when a local wake-up (e.g. via I/O pin)

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

dependency: This parameter is only valid, if

*Description* Defines the duration time in seconds how long a local wake-up should be

neighboring PHYs about a wake-up.

EthTrcvWakeupSleepOnDatalineEnabled is set to TRUE.

EthTrcvWakeupSleepOnDatalineEnabled is set to TRUE and if

triggered by a neighboring PHY is evalutated as a valid wake-up.

*Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

present on the local wake-up connection (e.g. via I/O pin) to indicate the

(FALSE) for OA TC10 compliant Ethernet Transceiver.

If the parameter is set to TRUE, the Ethernet hardware (PHY) transmit a wake-up (WUP or WUR on the data line (e.g. 100Base-T1), when a local wake-up occurred (e.g. via I/O pin), which was triggered by neighboring

76 of 89 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

dependency: This parameter is only valid, if

*Description* Specifies if local wake-up is enabled (TRUE) or disabled (FALSE) for OA TC10 compliant Ethernet hardware (PHY).

EthTrcvWakeupSleepOnDatalineEnabled is set to TRUE.

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

If the parameter is set to TRUE, the Ethernet hardware (PHY) is able to detect and react on a wake-up received by a neighboring PHY (e.g. via I/O

*Multiplicity* 0..1

*Default value* --

*Multiplicity Configuration* 

*Multiplicity* false *Post-Build Variant Value* false

*Post-Build Variant* 

*Class* 

*Type* EcucFloatParamDef

*Range* [1E-6 .. 0.1]

*Scope / Dependency* scope: local

*Parent Container* EthTrcvConfig

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* EthTrcvConfig

*SWS Item* **ECUC\_EthTrcv\_00065 :**  *Name* EthTrcvWakeupLocalEnabled

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthTrcv\_00066 :**  *Name* EthTrcvWakeupRemoteEnabled

*Type* EcucBooleanParamDef

**Tags:**

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

pin). **Tags:**

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

dependency: This parameter is only valid, if

*Description* Specifies if remote wake-up is enabled (TRUE) or disabled (FALSE) for OA TC10 compliant Ethernet hardware (PHY).

by the connected communication partner.

EthTrcvWakeupSleepOnDatalineEnabled is set to TRUE.

If the parameter is set to TRUE, the Ethernet hardware (PHY) wake up when receiving a remote wake-up (e.g. via 100Base-T1 data line) triggered

77 of 89 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver

*Link time* -- *Post-build time* --

dependency: This parameter is only valid, if

*Description* Specifies the repetitions to trigger a wake-up request (according to OA TC10), if an active communication request

EthTrcvWakeupSleepOnDatalineEnabled is set to TRUE.

(ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_REQUEST) was triggered by the

(ETH\_MODE\_ACTIVE\_WITH\_WAKEUP\_REQUEST) was triggered by the

The value shall be an integral multiple of EthTrcvMainFunctionPeriod.

*Scope / Dependency* scope: local

*Parent Container* EthTrcvConfig

*Multiplicity* 1

*Range* 0 .. 255 *Default value* 0 *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* EthTrcvConfig

*Type* EcucFloatParamDef

*Multiplicity* 0..1

*Default value* --

*Multiplicity Configuration* 

*Multiplicity* false *Post-Build Variant Value* false

*Post-Build Variant* 

*Class* 

*Range* ]0 .. INF[

*Scope / Dependency* scope: local

*Parent Container* EthTrcvConfig

*SWS Item* **ECUC\_EthTrcv\_00064 :** 

*SWS Item* **ECUC\_EthTrcv\_00075 :** 

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_EthTrcv\_00062 :** 

*Name* EthTrcvWakeupRequestNumberOfRepetitions

upperlayer. **Tags:**

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

*Name* EthTrcvWakeUpRequestRepetitionPeriod

upperlayer.

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

*Name* EthTrcvWakeupSleepOnDatalineEnabled

**Tags:**

communication request

*Link time* -- *Post-build time* --

dependency: This parameter is only valid, if

*Description* Specifies the repetition period in seconds of a wake-up request, if an active

*Pre-compile time* X All Variants

dependency: This parameter is only valid, if

EthTrcvWakeupSleepOnDatalineEnabled is set to TRUE and EthTrcvSleepRequestNumberOfRepetitions is set greater than 0.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

EthTrcvWakeupSleepOnDatalineEnabled is set to TRUE.

78 of 89 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver

*Description* Specifies if wake-up on data line according to OA TC10 is supported by

If the parameter is set to TRUE, wake-up on data line is supported

partitions. The ECUC partition referenced is a subset of the ECUC partitions where the Ethernet transceiver driver is mapped to.

the used Ethernet hardware (PHY).

*Link time* -- *Post-build time* --

*Description* Maps the Ethernet transceiver configuration to zero or one ECUC

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Type* Symbolic name reference to [ IcuChannel ]

*Value Configuration Class Pre-compile time* X All Variants

0..1

*Container Name Multiplicity Scope / Dependency* 

*Pre-compile time* X All Variants

*Description* Reference to the IcuChannel to enable/disable the interrupts for wakeups.

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

according to OA TC10.

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

**Tags:**

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthTrcv\_00051 :**  *Name* EthTrcvConfigEcucPartitionRef

*Type* Reference to [ EcucPartition ]

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* EthTrcvConfig

*Multiplicity* 0..1

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: ECU

*Parent Container* EthTrcvConfig

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity Configuration* 

*Post-Build Variant* 

*Included Containers* 

EthTrcvDemEventParameterRef

*Class* 

s

*SWS Item* **ECUC\_EthTrcv\_00026 :**  *Name* EthTrcvIcuChannelRef

*Post-Build Variant* 

*Class* 

79 of 89 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver

Container for the references to DemEventParameter elements which shall be invoked using the API Dem\_SetEventStatus in case the corresponding error occurs. The EventId is taken from the referenced

DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can

Container for the mapping of wake up reasons to wake up

be extended by vendor-specific error references.

is accessed by a MII interface or Switch interface.

sources. At least one container is needed if

ETHTRCV\_WAKEUP\_NOT\_SUPPORTED.

Container for the references to DemEventParameter elements which shall be invoked using the API Dem\_SetEventStatus in case the corresponding

DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can be extended by vendor-

error occurs. The EventId is taken from the referenced

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME

EthTrcvWakeUpSupport is not

EthTrcvMgmtInterface 0..1 The choice container allow to configure either the EthTrcv

The ECUC partitions referenced by EthTrcvConfigEcucPartitionRef shall be a subset

EthTrcvConfig, EthCtrlConfig and EthSwtConfig (if existent in configuration) of one

If EthTrcvEcucPartitionRef references one or more ECUC partitions, EthTrcvConfigEcucPartitionRef shall have a multiplicity of one and reference one of

of the ECUC partitions referenced by EthTrcvEcucPartitionRef.⌋()

communication channel shall all reference the same ECUC partition.⌋()

specific error references.

*Type* Symbolic name reference to [ DemEventParameter ]

EthTrcvWakeupMap 0..7

[SWS\_EthTrcv\_CONSTR\_00001] ⌈

these ECUC partitions as well. ⌋()

*Parent Container* EthTrcvConfig

*Description* 

*Configuration Parameters* 

*Multiplicity* 0..1

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

<span id="page-79-0"></span>**10.1.4 EthTrcvDemEventParameterRefs**

*Container Name* EthTrcvDemEventParameterRefs

*SWS Item* **ECUC\_EthTrcv\_00017 :** 

*SWS Item* **ECUC\_EthTrcv\_00018 :**  *Name* ETHTRCV\_E\_ACCESS

*Parent Container* EthTrcvDemEventParameterRefs

[SWS\_EthTrcv\_00157] ⌈

[SWS\_EthTrcv\_00158] ⌈

80 of 89 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Reference to the DemEventParameter which shall be issued when the error "Transceiver access failed" has occurred.

This container includes the MII interface configuration between an Ethernet Controller and the Ethernet Transceiver. If this container is configured the EthTrcv shall call Eth\_WriteMii / Eth\_ReadMii API to access the hardware ethernet tranceiver.

This container includes the Switch interface configuration between an Ethernet Switch and an Ethernet Transceiver. If

EthSwt\_WriteTrcvRegister / EthSwt\_WriteTrcvRegister API to

this container is configured the EthTrcv shall call

This container includes the MII interface configuration between an Ethernet Controller and the Ethernet Transceiver. If this container is configured the EthTrcv shall call Eth\_WriteMii / Eth\_ReadMii API to access the hardware

access the hardware ethernet transceiver.

*Post-build time* X VARIANT-POST-BUILD

*Description* The choice container allow to configure either the EthTrcv is accessed by a

*Pre-compile time* X All Variants

MII interface or Switch interface.

*Link time* -- *Post-build time* --

*Scope / Dependency* scope: local

<span id="page-80-0"></span>**10.1.5 EthTrcvMgmtInterface**

*Parent Container* EthTrcvConfig

*Multiplicity* false

EthTrcvMiiInterface 0..1

EthTrcvSwitchInterface 0..1

<span id="page-80-1"></span>**10.1.6 EthTrcvMiiInterface**

*SWS Item* **ECUC\_EthTrcv\_00037 :**  *Container Name* EthTrcvMiiInterface *Parent Container* EthTrcvMgmtInterface

*SWS Item* **ECUC\_EthTrcv\_00014 :** 

*Type* EcucIntegerParamDef

*Name* EthTrcvCtrlIdx *Parent Container* EthTrcvMiiInterface

ethernet tranceiver.

*Multiplicity Configuration* 

*SWS Item* **ECUC\_EthTrcv\_00036 :**  *Choice container Name* EthTrcvMgmtInterface

*Container Name Multiplicity Scope / Dependency* 

*No Included Containers* 

*Post-Build Variant* 

*Container Choices* 

*Description* 

*Class* 

*Post-Build Variant* 

*Multiplicity* false

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 1

*Range* 0 .. 255 *Default value* --

*Class* 

81 of 89 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* Specifies the controller used for MII access to the transceiver

*Post-Build Variant Value* true

*Multiplicity* 1

*No Included Containers* 

*Description* 

*Class* 

*Post-Build Variant* 

*Multiplicity* false

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 1

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

<span id="page-81-0"></span>**10.1.7 EthTrcvSwitchInterface**

*SWS Item* **ECUC\_EthTrcv\_00040 :**  *Container Name* EthTrcvSwitchInterface *Parent Container* EthTrcvMgmtInterface

*SWS Item* **ECUC\_EthTrcv\_00042 :**  *Name* EthTrcvSwitchPortRef *Parent Container* EthTrcvSwitchInterface *Description* Reference to a switch port.

*SWS Item* **ECUC\_EthTrcv\_00041 :** 

*Name* EthTrcvSwitchRef *Parent Container* EthTrcvSwitchInterface

transceiver.

*Type* Symbolic name reference to [ EthSwtPort ]

*Value Configuration Class Pre-compile time* X All Variants

*Scope / Dependency* scope: local

*Name* EthTrcvMiiIdx *Parent Container* EthTrcvMiiInterface

*SWS Item* **ECUC\_EthTrcv\_00038 :** 

*Type* EcucIntegerParamDef

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Specifies the transceiver index used for MII access to the transceiver.

*Link time* -- *Post-build time* --

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

This container includes the Switch interface configuration between an Ethernet Switch and an Ethernet Transceiver. If this container is configured

EthSwt\_WriteTrcvRegister API to access the hardware ethernet

the EthTrcv shall call EthSwt\_WriteTrcvRegister /

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

82 of 89 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver

*Description* Reference to a switch configuration container.

*Type* Symbolic name reference to [ EthSwtConfig ]

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* General configuration of Ethernet Transceiver Driver module

*Description* Switches the development error detection and notification on or off.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

true: detection and notification is enabled.

false: detection and notification is disabled.

EthTrcv\_RunCableDiagnostic, EthTrcv\_GetCableDiagnosticsResult

*Multiplicity* 1

*No Included Containers* 

*Post-Build Variant Value* false

<span id="page-82-0"></span>**10.1.8 EthTrcvGeneral**

*Parent Container* EthTrcv

*Configuration Parameters* 

*Multiplicity* 1

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* EthTrcvGeneral

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_EthTrcv\_00001 :** 

*SWS Item* **ECUC\_EthTrcv\_00003 :**  *Name* EthTrcvDevErrorDetect

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthTrcv\_00054 :** 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthTrcv\_00055 :**  *Name* EthTrcvEnablePLCA *Parent Container* EthTrcvGeneral

*Name* EthTrcvEnableCableDiagnosticApi

*Value Configuration Class Pre-compile time* X All Variants

*Description* Enable/disable the APIs for cable diagnostic:

*Value Configuration Class Pre-compile time* X All Variants

*Container Name* EthTrcvGeneral

*Parent Container* EthTrcvGeneral

*Scope / Dependency* scope: local

83 of 89 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver

*Description* Enables the transmission with PLCA (Physical Layer Collision Avoidance)

TRUE: PLCA enabled FALSE: PLCA disabled

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

*Description* Enables / Disables EthTrcv\_GetBaudRate API

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* Enables / Disables API to obtain the recent wake-up reason detected by the used Ethernet hardware (e.g. PHY).

*Link time* -- *Post-build time* --

following parameter must be configured: • EthTrcvPhysLayerPlcaLocalNodeID,

• EthTrcvPhysLayerPlcaNodeCount, • EthTrcvPhysLayerPlcaMaxBurstTime, • EthTrcvPhysLayerPlcaMaxBurstCount.

dependency: This parameter is relevant in case that

• EthTrcvPhysLayerPlcaTransmitOpportunityTime,

EthTrcvPhysLayerType = TRCV\_PHYS\_LAYER\_TYPE\_10BASE\_T1S. If PLCA mode is enabled via the parameter EthTrcvEnablePLCA the

**Tags:**

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthTrcv\_00010 :**  *Name* EthTrcvGetBaudRateApi

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthTrcv\_00061 :**  *Name* EthTrcvGetBusWuReasonApi

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthTrcv\_00011 :**  *Name* EthTrcvGetDuplexModeApi

*Type* EcucBooleanParamDef

**Tags:**

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

*Description* Enables / Disables EthTrcv\_GetDuplexMode API

*Link time* -- *Post-build time* --

*Parent Container* EthTrcvGeneral

*Scope / Dependency* scope: local

*Parent Container* EthTrcvGeneral

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* EthTrcvGeneral

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

84 of 89 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* --

*Multiplicity Configuration* 

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* EthTrcvGeneral

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Default value* --

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_EthTrcv\_00031 :** 

*Type* EcucBooleanParamDef

*Post-Build Variant* 

*Class* 

*Scope / Dependency* scope: local

*Parent Container* EthTrcvGeneral

*Scope / Dependency* scope: local

*Parent Container* EthTrcvGeneral

*SWS Item* **ECUC\_EthTrcv\_00009 :**  *Name* EthTrcvGetLinkStateApi

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthTrcv\_00046 :**  *Name* EthTrcvGetPhyIdentifierApi

*Type* EcucBooleanParamDef

*Value Configuration Class Pre-compile time* X All Variants

*Description* Enables / Disables EthTrcv\_GetLinkState API

*Value Configuration Class Pre-compile time* X All Variants

*Description* Enables / Disables EthTrcv\_GetPhyIdentifier API.

*Value Configuration Class Pre-compile time* X All Variants

*Name* EthTrcvGetTransceiverWakeupModeApi

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Enables / Disables EthTrcv\_GetTransceiverWakeupMode API

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

85 of 89 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver

dependency: Only valid if EthTrcvWakeUpSupport is not

*Pre-compile time* X All Variants

ETHTRCV\_WAKEUP\_NOT\_SUPPORTED

*Description* Specifies the InstanceId of this module instance. If only one instance is

*Description* Specifies the period of main function EthTrcv\_MainFunction in seconds.

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Description* Enables / Disables EthTrcv\_SetPhyTestMode API.

present it shall have the Id 0.

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*SWS Item* **ECUC\_EthTrcv\_00020 :** 

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_EthTrcv\_00032 :**  *Name* EthTrcvMainFunctionPeriod

*Name* EthTrcvIndex *Parent Container* EthTrcvGeneral

*Multiplicity* 1

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* EthTrcvGeneral

*Type* EcucFloatParamDef

*Multiplicity* 0..1

*Default value* --

*Multiplicity Configuration* 

*Multiplicity* false *Post-Build Variant Value* false

*Post-Build Variant* 

*Class* 

*Range* ]0 .. INF[

*Scope / Dependency* scope: local

*Parent Container* EthTrcvGeneral

*Description* -- *Multiplicity* 1

*Range* 0 .. 255 *Default value* 1 *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* EthTrcvGeneral

*Multiplicity* 1

*SWS Item* **ECUC\_EthTrcv\_00002 :**  *Name* EthTrcvMaxTrcvsSupported

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_EthTrcv\_00047 :**  *Name* EthTrcvSetPhyTestModeApi

*Type* EcucBooleanParamDef

86 of 89 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Enables / Disables version info API macro implementation

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Description* Enables / Disables EthTrcv\_StartAutoNegotiation API

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Default value* --

*Multiplicity Configuration* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* EthTrcvGeneral

*SWS Item* **ECUC\_EthTrcv\_00030 :**  *Name* EthTrcvWakeUpSupport

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* EthTrcvGeneral

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* EthTrcvGeneral

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_EthTrcv\_00008 :**  *Name* EthTrcvStartAutoNegotiationApi

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthTrcv\_00004 :**  *Name* EthTrcvVersionInfoApi *Parent Container* EthTrcvGeneral

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthTrcv\_00005 :**  *Name* EthTrcvVersionInfoApiMacro

*Type* EcucBooleanParamDef

*Description* Enables / Disables version info API

*Post-Build Variant* 

*Class* 

87 of 89 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver

check via signal, interrupt or to not used/not supported. In case detection of a wake-

*Description* Configures how to detect a signaled wake-up by hardware: polling, asychronous

up is not support (e.g. wake-up detection not needed or Ethernet hardware does not

support wake-up detection), the BSWMD pre-configuration shall be set to

ETHTRCV\_WAKEUP\_BY\_INTERRUPT Wake-up detection is signaled by

ETHTRCV\_WAKEUP\_NOT\_SUPPORTED Wake up is not supported

*Pre-compile time* X All Variants

*Description* Maps the Ethernet transceiver driver to zero or multiple ECUC partitions to

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

the called API will only target the partition it is called in.⌋()

*Link time* -- *Post-build time* --

ETHTRCV\_WAKEUP\_BY\_POLLING Wake-up detection is done by polling

interrupt

make the modules API available in this partition. The Ethernet transceiver driver will operate as an independent instance in each of the partitions.

ETHTRCV\_WAKEUP\_NOT\_SUPPORTED.

ASYNCHRONOUS\_CHECK

*Multiplicity* 1

*Post-Build Variant Value* false

*Configuration* 

*Value* 

*Class* 

*Class*

*Scope / Dependency* 

*Type* EcucEnumerationParamDef *Range* ETHTRCV\_WAKEUP\_BY\_-

scope: local

*SWS Item* **ECUC\_EthTrcv\_00050 :**  *Name* EthTrcvEcucPartitionRef

*Type* Reference to [ EcucPartition ]

*Parent Container* EthTrcvGeneral

*Multiplicity* 0..\*

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: ECU

*Post-Build Variant* 

*No Included Containers* 

[SWS\_EthTrcv\_00156] ⌈

88 of 89 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver

The module will operate as an independent instance in each of the partitions, means

AUTOSAR CP R20-11

Wake-up detection is done within the main function. Polling of the Ethernet hardware is only done, if a wake-up was signaled. Otherwise the Ethernet hardware is not checked for wakeup.Used e.g. if Ethernet hardware is OA TC10 compliant and the ECU maintain an Ethernet switch.

continuouslly within the main function

<span id="page-88-0"></span>**11 Not applicable requirements**

These requirements are not applicable to this specification (BSW00170).

**[SWS\_EthTrcv\_00999]** 

89 of 89 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver