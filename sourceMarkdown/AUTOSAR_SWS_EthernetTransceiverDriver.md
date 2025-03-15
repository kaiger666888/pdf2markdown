Explicite transceiver link control Support of host controllers with

Minor corrections and adaptions

Improved Switch integration

 Configuration via Switch or Mii 100BASE-T1 test mode support

EthTrcv\_TransceiverInit functionality

merged into EthTrcv\_Init API Development Error Tracer renamed

to Default Error Tracer

Asynchronous API Ethernet Wakeup Support

Editorial changes

documentation

Change from Synchronous to

Support of API deviation for

1000 kbit Ethernet Support

Introduction of Eth\_GeneralTypes.h

asynchronous implementation

Removed chapter(s) on change

EthTrcv\_GetVersionInfo revised

multiple cores

1 of 63 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

**Document Change History**

Transceiver Driver

**Document Title** Specification of Ethernet

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

Administration

Administration

2018-10-31 4.4.0 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 431

**Document Status** Final

**Part of Standard Release** 4.4.0

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

Further post-build configurable

'Instance ID' removed from Version

EthTrcv\_GetVersionInfo API) Additional development error in EthTrcv\_GetVersionInfo API Improved description of 'XxxCtrlIdx'

 Specification of behaviour for state switch into already active state

 Configuration enhanced by additional parameter EthTrcvWaitCount

parameters

Info (concerns

semantics

Initial Release

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

2 of 63 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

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

3 of 63 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

8.3.2 [EthTrcv\\_SetTransceiverMode...............................................................](#page-24-0) 25 8.3.3 EthTrcv\_GetTransceiverMode [..............................................................](#page-26-0) 27 8.3.4 [EthTrcv\\_ SetTransceiverWakeupMode](#page-27-0) ................................................ 28 8.3.5 [EthTrcv\\_GetTransceiverWakeupMode](#page-28-0) ................................................. 29 8.3.6 EthTrcv\_CheckWakeup [........................................................................](#page-29-0) 30 8.3.7 [EthTrcv\\_StartAutoNegotiation...............................................................](#page-30-0) 31 8.3.8 [EthTrcv\\_TransceiverLinkStateRequest.................................................](#page-31-0) 32 8.3.9 [EthTrcv\\_GetLinkState...........................................................................](#page-32-0) 33 8.3.10 [EthTrcv\\_GetBaudRate.......................................................................](#page-33-0) 34 8.3.11 EthTrcv\_GetDuplexMode [..................................................................](#page-34-0) 35 8.3.12 [EthTrcv\\_SetPhyTestMode.................................................................](#page-35-0) 36 8.3.13 EthTrcv\_SetPhyLoopbackMode [........................................................](#page-35-1) 36 8.3.14 EthTrcv\_GetPhySignalQuality [...........................................................](#page-36-0) 37 8.3.15 [EthTrcv\\_SetPhyTxMode....................................................................](#page-36-1) 37 8.3.16 [EthTrcv\\_ RunCableDiagnostic...........................................................](#page-37-0) 38 8.3.17 [EthTrcv\\_GetCableDiagnosticsResult.................................................](#page-37-1) 38 8.3.18 [EthTrcv\\_GetPhyIdentifier...................................................................](#page-37-2) 38 8.3.19 EthTrcv\_GetVersionInfo [....................................................................](#page-38-0) 39 8.4 [Callback notifications...................................................................................](#page-38-1) 39 8.4.1 EthTrcv\_ReadMiiIndication [...................................................................](#page-38-2) 39 8.4.2 EthTrcv\_WriteMiiIndication [...................................................................](#page-39-0) 40 8.5 Interrupt service routines [.............................................................................](#page-39-1) 40 8.6 Scheduled functions [....................................................................................](#page-40-0) 41 8.6.1 EthTrcv\_MainFunction [..........................................................................](#page-40-1) 41 8.7 [Expected Interfaces.....................................................................................](#page-40-2) 41 8.7.1 Mandatory Interfaces [............................................................................](#page-40-3) 41 8.7.2 [Optional Interfaces................................................................................](#page-40-4) 41 8.7.3 Configurable interfaces [.........................................................................](#page-41-0) 42

5 of 63 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

11 Not applicable requirements [..........................................................................](#page-62-0) 63

9 Sequence diagrams [..........................................................................................](#page-42-0) 43

10 [Configuration specification.............................................................................](#page-43-0) 44

10.1 [Containers and configuration parameters](#page-44-0) ................................................ 45 10.1.1 EthTrcv [..............................................................................................](#page-47-0) 48 10.1.2 EthTrcvConfigSet [..............................................................................](#page-47-1) 48 10.1.3 [EthTrcvConfig....................................................................................](#page-47-2) 48 10.1.4 EthTrcvDemEventParameterRefs [.....................................................](#page-52-0) 53 10.1.5 EthTrcvMgmtInterface [.......................................................................](#page-53-0) 54 10.1.6 [EthTrcvMiiInterface............................................................................](#page-53-1) 54 10.1.7 [EthTrcvSwitchInterface......................................................................](#page-54-0) 55 10.1.8 EthTrcvGeneral [.................................................................................](#page-55-0) 56

Currently, chapter [5](#page-12-0) [Dependencies to other modules](#page-12-0) does not describe the versions

of dependent modules. Thus, a version check will extend the chapter.

**Known Limitations**

6 of 63 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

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

7 of 63 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

Note: The Ethernet Transceiver Driver is specified in a way that allows for object code delivery of the code module, following the "one-fits-all" principle, i.e. the entire configuration of the Ethernet Interface can be carried out without modifying any source code. Thus, the configuration of the Ethernet Transceiver Driver can be carried out largely without detailed knowledge of the Ethernet Transceiver Driver

software.

8 of 63 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

<span id="page-8-0"></span>**2 Acronyms and abbreviations**

*Description:*

MCG Module Configuration Generator

Eth Ethernet Controller Driver (AUTOSAR BSW module)

EthTrcv Ethernet Transceiver Driver (AUTOSAR BSW module)

MII Media Independent Interface (standardized Interface provided by

Ethernet controllers to access Ethernet transceivers, see [\[21\]](#page-10-2))

EthIf Ethernet Interface (AUTOSAR BSW module)

EC Ethernet controller ET Ethernet transceiver

*Abbreviation / Acronym:*

9 of 63 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

<span id="page-9-0"></span>**3 Related documentation**

[1] List of Basic Software Modules AUTOSAR\_TR\_BSWModuleList.pdf

[2] Layered Software Architecture

AUTOSAR\_SRS\_BSWGeneral.pdf

AUTOSAR\_SWS\_COM.pdf

AUTOSAR\_SRS\_Ethernet.pdf

[4] Specification of Communication

[6] Specification of Ethernet Interface AUTOSAR\_SWS\_EthernetInterface.pdf

[8] Specification of Ethernet Interface AUTOSAR\_SWS\_EthernetInterface.pdf

[9] Specification of Socket Adapter AUTOSAR\_SWS\_SocketAdapter.pdf

[11] Specification of PDU Router AUTOSAR\_SWS\_PDURouter.pdf

[12] BSW Scheduler Specification AUTOSAR\_SWS\_Scheduler.pdf

[13] Specification of ECU Configuration AUTOSAR\_TPS\_ECUConfiguration.pdf

[14] Specification of Memory Mapping AUTOSAR\_SWS\_MemoryMapping.pdf

[15] Specification of Standard Types AUTOSAR\_SWS\_StandardTypes.pdf

[7] Specification of Ethernet State Manager AUTOSAR\_SWS\_EthernetStateManager.pdf

[10] Specification of UDP Network Management AUTOSAR\_SWS\_UDPNetworkManagement.pdf

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

[5] Requirements on Ethernet Support in AUTOSAR

[3] AUTOSAR General Requirements on Basic Software Modules

<span id="page-9-1"></span>**3.1 Input documents** 

10 of 63 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

<span id="page-10-3"></span>[16] Specification of Default Error Tracer AUTOSAR\_SWS\_ DefaultErrorTracer.pdf

AUTOSAR\_SWS\_DiagnosticEventManager

[18] Specification of ECU State Manager AUTOSAR\_SWS\_ECUStateManager.pdf

**3.2 Related standards and norms**

[20] IEC 7498-1 The Basic Model, IEC Norm, 1994

required specification for Ethernet Transceiver Driver.

<span id="page-10-0"></span>AUTOSAR\_SWS\_BSWGeneral.pdf

**3.3 Related specification**

<span id="page-10-2"></span><span id="page-10-1"></span>[21] IEEE 802.3-2006

[17] Specification of Diagnostics Event Manager

[19] General Specification of Basic Software Modules

11 of 63 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

AUTOSAR provides a General Specification on Basic Software modules [19] (SWS

Thus, the specification SWS BSW General shall be considered as additional and

BSW General), which is also valid for Ethernet Transceiver Driver.

<span id="page-11-0"></span>**4 Constraints and assumptions**

**4.2 Applicability to car domains**

demanding use cases, i.e. for low data rates.

<span id="page-11-2"></span>execution. The execution must not be pre-empted by itself.

The Ethernet Transceiver Driver module is only able to handle a single thread of

The [Ethernet BSW stack](#page-14-1) is intended to be used wherever high data rates are required but no hard real-time is required. Of course, it can also be used for less-

<span id="page-11-1"></span>**4.1 Limitations**

12 of 63 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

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

13 of 63 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

SWS\_EthTrcv\_00124, SWS\_EthTrcv\_00139

SWS\_EthTrcv\_00147, SWS\_EthTrcv\_00149, SWS\_EthTrcv\_91001, SWS\_EthTrcv\_91002, SWS\_EthTrcv\_91003, SWS\_EthTrcv\_91004, SWS\_EthTrcv\_91005, SWS\_EthTrcv\_91006, SWS\_EthTrcv\_91007, SWS\_EthTrcv\_91008, SWS\_EthTrcv\_91009, SWS\_EthTrcv\_91010

SWS\_EthTrcv\_00135

SWS\_EthTrcv\_00118

<span id="page-13-0"></span>**6 Requirements traceability**

Transceiver Driver shall switch on/off wake up functionality at pre compile time.

Transceiver Driver shall support access to the wake up reason.

Transceiver Driver shall be able to wake-up the

Transceiver Driver shall provide access to standardized hardware

SRS\_Eth\_00106 The Ethernet

SRS\_Eth\_00107 The Ethernet

SRS\_Eth\_00108 The Ethernet

SRS\_Eth\_00117 The Ethernet

bus.

features

**Requirement Description Satisfied by**

14 of 63 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

**Ethernet Transceiver Driver Vendor C**

<span id="page-14-0"></span>**7 Functional specification**

several Ethernet Transceiver Drivers modules.

<span id="page-14-3"></span>**Figure 7.1: Basic Structure of the [Ethernet BSW stack](#page-14-1)**

indexing scheme as depicted in [Figure 7.2.](#page-15-1)

<span id="page-14-2"></span>**7.1.1 Indexing scheme**

As part of the AUTOSAR Layered Software Architecture according to [Figure 7.1,](#page-14-3) the Ethernet BSW modules also form a layered software stack. [Figure 7.1](#page-14-3) depicts the basic structure of this Ethernet BSW stack. The EthIf module accesses several transceivers using the Ethernet Transceiver Driver layer, which can be made up of

> **Ethernet Transceiver Driver Vendor B**

**Ethernet Interface**

ET Type A ET Type A ET Type B ET Type C ET Type C

Ethernet physical medium

<span id="page-14-1"></span>**7.1 Ethernet BSW stack**

**Ethernet Transceiver Driver Vendor A**

15 of 63 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

Users of the Ethernet Transceiver Driver identify transceiver resources using an

AUTOSAR CP Release 4.4.0

Software

Hardware

16 of 63 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

The Ethernet Transceiver Driver is using a zero-based index to abstract the access

This chapter lists requirements that shall be fulfilled by Ethernet Transceiver Driver

The Ethernet Interface module environment comprises all modules which are calling

The Ethernet Transceiver Driver module shall support pre-compile time, link time and

The header file *EthTrcv.h* shall include a software and specification version number.

The Ethernet Transceiver Driver module shall perform a consistency check between code files and header files based on pre-process-checking the version numbers of

for upper software layers. The parameter EthTrcv\_CtrlIdx within configuration

<span id="page-15-1"></span>**Figure 7.2: Ethernet Transceiver Driver indexing scheme**

corresponds to parameter TrcvIdx used in the API. ⌋()

interfaces of the Ethernet Interface module.

[SWS\_EthTrcv\_00003] ⌈

<span id="page-15-0"></span>**7.1.2 Requirements**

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

parameters can be found in chapter [10](#page-43-0) of this document.

validity and report detected errors to the DET. ⌋()

implement the API as macros for object code deliveries. ⌋()

DET API functions are specified in [\[16\].](#page-10-3)

[SWS\_EthTrcv\_00009] ⌈

[SWS\_EthTrcv\_00010] ⌈

[SWS\_EthTrcv\_00011] ⌈

[SWS\_EthTrcv\_00012] ⌈

[SWS\_EthTrcv\_00013] ⌈

[SWS\_EthTrcv\_00014] ⌈

[SWS\_EthTrcv\_00015] ⌈

found in chapter [10.](#page-43-0)

initialization (see chapter [8.3.1\)](#page-23-3). ⌋()

at runtime. ⌋()

Driver module configuration description. ⌋()

<span id="page-16-0"></span>**7.1.3 Configuration description**

variables. ⌋()

values. ⌋()

17 of 63 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

<span id="page-17-0"></span>**7.1.4 Wake-up support**

[SWS\_EthTrcv\_00110] ⌈

during Power On)

[SWS\_EthTrcv\_00111] ⌈

[SWS\_EthTrcv\_00112] ⌈

[SWS\_EthTrcv\_00146] ⌈

has finished.

[SWS\_EthTrcv\_00159]⌈

[SWS\_EthTrcv\_00160]⌈

diagnostic measurement. ⌋()

calling Icu\_DisableNotification. ⌋()

wake up reason and store it. ⌋()

<span id="page-17-1"></span>**7.1.5 Handling of cable diagnostic**

returning ETHTRCV\_CABLEDIAG\_ERROR.

(ETHTRCV\_WAKEUP\_BY\_POLLING). ⌋()

The Ethernet Transceiver driver shall support wake up depending on the

Note: If the Ethernet Transceiver driver detects a wakeup it will map the wake-up reason provided by the transceiver hardware to wake-up events defined by EcuM.

- Sleeping ECU and sleeping bus -> wake up detection via EthTrcv\_Init (called

- Awake ECU and sleeping bus -> wake up detection via EthTrcv\_MainFunction

If the wake-up mode of the corresponding transceiver is ETHTRCV\_WUM\_ENABLE and transceiver is requested to low power mode (ETHTRCV\_MODE\_DOWN), the

If the wake-up mode of the corresponding transceiver is ETHTRCV\_WUM\_ENABLE and transceiver is requested to active (ETHTRCV\_MODE\_ACTIVE), the transceiver driver shall disable the corresponding ICU channel (see EthTrcvIcuChannelRef) by

The Wake up interrupt handler (if present) shall clear the interrupt and identify the

Cable diagnostic measurement is triggered by calling EthTrcv\_RunCableDiagnostic.

EthTrcv\_GetCableDiagnosticsResult. If EthTrcv\_GetCableDiagnosticsResult return with other value then ETHTRCV\_CABLEDIAG\_PENDING, then the cable diagnostic

Its up to the caller to re-trigger cable diagnostic again, if the measurement failed by

Calling EthTrcv\_RunCableDiagnostic shall trigger cable diagnostic measurement. ⌋()

The current state of the cable diagnostic measurement is polled by calling

configuration parameter EthTrcvWakeUpSupport either not at all (ETHTRCV\_WAKEUP\_NOT\_SUPPORTED) or by Interrupt (ETHTRCV\_WAKEUP\_BY\_INTERRUPT) or by polling

The Ethernet Transceiver driver will support the following scenarios:

or Wake up interrupt handler (checked by EcuM within CheckWakeup)

transceiver driver shall enable the corresponding ICU channel (see

EthTrcvIcuChannelRef) by calling Icu\_EnableNotification. ⌋()

18 of 63 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

Calling EthTrcv\_GetCableDiagnosticsResult shall return the current state of the cable

ETHTRCV\_E\_INV\_TRCV\_IDX 0x01

ETHTRCV\_E\_UNINIT 0x02

ETHTRCV\_E\_PARAM\_POINTER 0x03

Note: Cable diagnostic measurement is triggered by a CDD that maintain the cable diagnostic result. For a single Ethernet transceiver (not referenced by Ethernet switch port), the CDD directly calls the EthTrcv APIs. For a Ethernet transceiver which is referenced by a Ethernet switch port, the EthSwt forward the API calls to the EthTrcv.

*Type or error Relevance Related error code Value* 

<span id="page-18-0"></span>Thus, the upper layer is either a CDD or a Ethernet switch.

Development

Development

Development

error

error

error

**7.2 Error classification**

<span id="page-18-1"></span>**7.2.1 Development Errors**

[SWS\_EthTrcv\_00017] ⌈

Invalid transceiver

not initialized

Invalid pointer in parameter list

EthTrcv module was

<span id="page-18-2"></span>**7.2.2 Runtime Errors**

<span id="page-18-3"></span>**7.2.3 Transient Faults**

There are no runtime errors.

There are no transient faults.

There are no production errors.

<span id="page-18-5"></span>**7.2.5 Extended Production Errors**

included in the module via Dem.h.

*Error Name:* ETHTRCV\_E\_ACCESS

*Short Description:* Ethernet Transceiver Access Failure.

*Long Description:* Monitors the access to the Ethernet Transceiver.

[SWS\_EthTrcv\_00105] ⌈

*Secondary Parameters:* None.

*Detection Criteria:*

<span id="page-18-4"></span>**7.2.4 Production Errors**

index

<span id="page-18-6"></span>⌋()

19 of 63 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

DEM.

Fail When access to the Ethernet Transceiver fails the module

Pass When access to the Ethernet Transceiver succeds the

shall report the extended production error with event status DEM\_EVENT\_STATUS\_PREFAILED to DEM.

module shall report the extended production error with event status DEM\_EVENT\_STATUS\_PREPASSED to

Extended production errors are handled as events of the Diagnostic Event Manager.

assigned externally by the configuration of the Diagnostic Event Manager, and are

The event IDs are defined in the following tables, while the actual values are

AUTOSAR CP Release 4.4.0

*[hex]*

*Time Required:* None. *Monitor Frequency* None.

⌋()

20 of 63 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

<span id="page-20-0"></span>**8 API specification**

This chapter lists all types included from the following modules:

EcuM EcuM.h EcuM\_WakeupSourceType Eth\_GeneralTypes Eth\_GeneralTypes.h EthTrcv\_BaudRateType

Rte\_Dem\_Type.h Dem\_EventStatusType

Eth\_GeneralTypes.h EthTrcv\_ConfigType Eth\_GeneralTypes.h EthTrcv\_DuplexModeType Eth\_GeneralTypes.h EthTrcv\_LinkStateType Eth\_GeneralTypes.h EthTrcv\_ModeType

StandardTypes.h Std\_VersionInfoType

*Description:* Implementation specific structure of the post build configuration

*Range:* ETHTRCV\_MODE\_DOWN 0x00 Transceiver disabled

*Description:* This type defines the transceiver modes

Eth\_GeneralTypes.h EthTrcv\_CableDiagResultType

Eth\_GeneralTypes.h EthTrcv\_PhyLoopbackModeType Eth\_GeneralTypes.h EthTrcv\_PhyTestModeType Eth\_GeneralTypes.h EthTrcv\_PhyTxModeType Eth\_GeneralTypes.h EthTrcv\_WakeupModeType

*Module Header File Imported Type* Dem Rte\_Dem\_Type.h Dem\_EventIdType

Icu Icu.h Icu\_ChannelType Std\_Types StandardTypes.h Std\_ReturnType

<span id="page-20-1"></span>**8.1 Imported types** 

**[SWS\_EthTrcv\_00027]** ⌈

**8.2 Type definitions**

<span id="page-20-3"></span>**8.2.1 EthTrcv\_ConfigType**

*Type:* Structure

<span id="page-20-4"></span>**8.2.2 EthTrcv\_ModeType**

**[SWS\_EthTrcv\_00099]** ⌈

*Name:* EthTrcv\_ConfigType

*Range:* Implementation specific.

*Available via:* Eth\_GeneralTypes.h

*Name:* EthTrcv\_ModeType *Type:* Enumeration

*Available via:* Eth\_GeneralTypes.h

**[SWS\_EthTrcv\_00098]** ⌈

<span id="page-20-2"></span>⌋ ()

⌋ ()

⌋ ()

21 of 63 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

ETHTRCV\_MODE\_ACTIVE 0x01 Transceiver enabled

established

ETHTRCV\_LINK\_STATE\_ACTIVE 0x01Physical Ethernet connection established

cable gets plugged in and the transceivers on both ends negotiated the

<span id="page-21-0"></span>**8.2.3 EthTrcv\_LinkStateType**

*Type:* Enumeration

<span id="page-21-1"></span>**8.2.4 EthTrcv\_StateType**

**[SWS\_EthTrcv\_00101]** ⌈

*Type:* Enumeration

*Name:* EthTrcv\_LinkStateType

*Available via:* Eth\_GeneralTypes.h

*Name:* EthTrcv\_StateType

*Available via:* Eth\_GeneralTypes.h

*Name:* EthTrcv\_BaudRateType

*Available via:* Eth\_GeneralTypes.h

*Name:* EthTrcv\_DuplexModeType

*Available via:* Eth\_GeneralTypes.h

<span id="page-21-4"></span>**8.2.7 EthTrcv\_ WakeupModeType**

<span id="page-21-3"></span>**8.2.6 EthTrcv\_DuplexModeType**

**[SWS\_EthTrcv\_00103]** ⌈

**[SWS\_EthTrcv\_00113]** ⌈

*Type:* Enumeration

<span id="page-21-2"></span>**8.2.5 EthTrcv\_BaudRateType**

*Type:* Enumeration

**[SWS\_EthTrcv\_00102]** ⌈

*Range:* ETHTRCV\_LINK\_STATE\_DOWN 0x00 No physical Ethernet connection

*Range:* ETHTRCV\_STATE\_UNINIT 0x00 Driver is not yet configured

available for debugging.

ETHTRCV\_STATE\_INIT 0x01 Driver is configured *Description:* Status supervision used for Development Error Detection. The state shall be

*Range:* ETHTRCV\_BAUD\_RATE\_10MBIT 0x00 10MBIT Ethernet connection

*Range:* ETHTRCV\_DUPLEX\_MODE\_HALF 0x00 Half duplex Ethernet connection

*Description:* This type defines the Ethernet duplex mode. The duplex mode gets either

*Description:* This type defines the Ethernet baud rate. The baud rate gets either negotiated between the connected transceivers or has to be configured.

ETHTRCV\_BAUD\_RATE\_100MBIT 0x01 100MBIT Ethernet connection ETHTRCV\_BAUD\_RATE\_1000MBIT 0x02 1000MBIT Ethernet connection

ETHTRCV\_DUPLEX\_MODE\_FULL 0x01 Full duplex Ethernet connection

negotiated between the connected transceivers or has to be configured.

*Description:* This type defines the Ethernet link state. The link state changes after an Ethernet

transmission parameters (i.e. baud rate and duplex mode)

**[SWS\_EthTrcv\_00100]** ⌈

⌋ ()

⌋ ()

⌋ ()

⌋ ()

22 of 63 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

*Name:* EthTrcv\_WakeupModeType

*Available via:* Eth\_GeneralTypes.h

<span id="page-22-0"></span>**8.2.8 EthTrcv\_ WakeupReasonType**

*Name:* EthTrcv\_WakeupReasonType

*Range:* ETHTRCV\_WUM\_DISABLE 0x00 Transceiver wake up disabled

*Range:* ETHTRCV\_WUR\_NONE 0x00 No wake up reason detected.

*Description:* This type defines the transceiver wake up reasons.

*Range:* ETHTRCV\_PHYTESTMODE\_NONE 0x00 normal operation

*Available via:* Eth\_GeneralTypes.h

<span id="page-22-1"></span>**8.2.9 EthTrcv\_ PhyTestModeType**

*Available via:* Eth\_GeneralTypes.h

<span id="page-22-2"></span>**8.2.10EthTrcv\_ PhyLoopbackModeType**

*Name:* EthTrcv\_PhyTestModeType

*Description:* Describes the possible PHY test modes

*Name:* EthTrcv\_PhyLoopbackModeType

**[SWS\_EthTrcv\_91002]** ⌈

⌋ (SRS\_Eth\_00117)

**[SWS\_EthTrcv\_91004]** ⌈

*Type:* Enumeration

*Type:* Enumeration

ETHTRCV\_WUM\_ENABLE 0x01 Transceiver wake up enabled

ETHTRCV\_WUM\_CLEAR 0x02 Transceiver wake up reason cleared. *Description:* This type controls the transceiver wake up modes and/or clears the wake-up reason.

ETHTRCV\_WUR\_GENERAL 0x01General wake up detected, no distinct reason

hardware.

hardware.

ETHTRCV\_WUR\_BUS 0x02Bus wake up detected. Available if supported by hardware.

ETHTRCV\_WUR\_INTERNAL 0x03 Internal wake up detected. Available if supported by

ETHTRCV\_WUR\_RESET 0x04 Reset wake up detected. Available if supported by

ETHTRCV\_WUR\_POWER\_ON 0x05Power on wake up detected. Available if supported by hardware. ETHTRCV\_WUR\_PIN 0x06Pin wake up detected. Available if supported by hardware. ETHTRCV\_WUR\_SYSERR 0x07System error wake up detected. Available if

supported by hardware.

supported by hardware.

*Type:* Enumeration

**[SWS\_EthTrcv\_00114]** ⌈

*Type:* Enumeration

⌋ ()

⌋ ()

23 of 63 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

*Range:* ETHTRCV\_PHYLOOPBACK\_NONE 0x00 normal operation

ETHTRCV\_PHYTESTMODE\_1 0x01 test transmitter droop ETHTRCV\_PHYTESTMODE\_2 0x02 test master timing jitter ETHTRCV\_PHYTESTMODE\_3 0x03 test slave timing jitter ETHTRCV\_PHYTESTMODE\_4 0x04 test transmitter distortion

ETHTRCV\_PHYTESTMODE\_5 0x05 test power spectral density (PSD) mask

ETHTRCV\_PHYLOOPBACK\_INTERNAL 0x01 internal loopback ETHTRCV\_PHYLOOPBACK\_EXTERNAL 0x02 external loopback ETHTRCV\_PHYLOOPBACK\_REMOTE 0x03 remote loopback

ETHTRCV\_PHYTXMODE\_TX\_OFF 0x01 transmitter disabled ETHTRCV\_PHYTXMODE\_SCRAMBLER\_OFF 0x02 scrambler disabled

ETHTRCV\_CABLEDIAG\_ERROR 0x01 Cable diagnostic failed ETHTRCV\_CABLEDIAG\_SHORT 0x02Short circuit detected ETHTRCV\_CABLEDIAG\_OPEN 0x03Open circuit detected

ETHTRCV\_CABLEDIAG\_PENDING 0x04 cable diagnostic is still running ETHTRCV\_CABLEDIAG\_WRONG\_POLARITY 0x05 cable diagnostics has detected

lines

*Description:* Describes the possible PHY loopback modes

*Description:* Describes the possible PHY transmit modes

*Description:* Describes the results of the cable diagnostics.

This is a list of functions provided for upper layer modules.

*Parameters (in):* CfgPtr Points to the implementation specific structure

*Range:* ETHTRCV\_PHYTXMODE\_NORMAL 0x00 normal operation

*Range:* ETHTRCV\_CABLEDIAG\_OK 0x00 Cable diagnostic ok

*Available via:* Eth\_GeneralTypes.h

*Name:* EthTrcv\_PhyTxModeType

*Available via:* Eth\_GeneralTypes.h

<span id="page-23-1"></span>**8.2.12EthTrcv\_ CableDiagResultType**

*Available via:* Eth\_GeneralTypes.h

*Syntax:* void EthTrcv\_Init(

)

**8.3 Function definitions**

*Name:* EthTrcv\_CableDiagResultType

<span id="page-23-0"></span>**8.2.11EthTrcv\_ PhyTxModeType**

*Type:* Enumeration

⌋ (SRS\_Eth\_00117)

⌋ (SRS\_Eth\_00117)

<span id="page-23-2"></span>⌋ (SRS\_Eth\_00117)

<span id="page-23-3"></span>**8.3.1 EthTrcv\_Init**

**[SWS\_EthTrcv\_00028]** ⌈ *Service name:* EthTrcv\_Init

*Service ID[hex]:* 0x01

*Parameters* None

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

**[SWS\_EthTrcv\_91008]** ⌈

*Type:* Enumeration

**[SWS\_EthTrcv\_91006]** ⌈

24 of 63 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

const EthTrcv\_ConfigType\* CfgPtr

AUTOSAR CP Release 4.4.0

wrong polarity of the "Ethernet physical+" or "Ethernet physical-"

*(inout):*

⌋ ()

calls. ⌋()

*Parameters (out):* None *Return value:* None

[SWS\_EthTrcv\_00029] ⌈

[SWS\_EthTrcv\_00035] ⌈

[SWS\_EthTrcv\_00030] ⌈

[SWS\_EthTrcv\_00115] ⌈

EcuM\_SetWakeupEvent. ⌋()

[SWS\_EthTrcv\_00040] ⌈

[SWS\_EthTrcv\_00032] ⌈

**[SWS\_EthTrcv\_00042]** ⌈

*Service ID[hex]:* 0x03

*Parameters (in):*

*Parameters (inout):*

<span id="page-24-0"></span>**8.3.2 EthTrcv\_SetTransceiverMode**

)

None

*Sync/Async:* Asynchronous *Reentrancy:* Non Reentrant

*Service name:* EthTrcv\_SetTransceiverMode

E\_OK. ⌋()

The function shall:

*Available via:* EthTrcv.h

*Description:* Initializes the Ethernet Transceiver Driver

mode, automatic negotiation, ...) ⌋()

The function shall change the state of the component from ETHTRCV\_STATE\_UNINIT to ETHTRCV\_STATE\_INIT. ⌋()

Caveat: The API has to be called during initialization. ⌋()

*Syntax:* Std\_ReturnType EthTrcv\_SetTransceiverMode( uint8 TrcvIdx,

EthTrcv\_ModeType CtrlMode

The function shall store the access to the configuration structure for subsequent API

Configure all transceiver configuration parameters (e.g. baud rate, duplex

If the wake-up mode of the corresponding transceiver is ETHTRCV\_WUM\_ENABLE the function shall check for wake-up reasons and propagate the corresponding wake-

The function shall check the access to the Ethernet transceiver. If the check fails, the

E\_NOT\_OK, otherwise pass the production error ETHTRCV\_E\_ACCESS and return

up source (see EthTrcvWakeupMap configuration) to the EcuM by calling

function shall raise the production error ETHTRCV\_E\_ACCESS and return

25 of 63 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

Transceiver Driver

TrcvIdx Index of the transceiver within the context of the Ethernet

ETHTRCV\_MODE\_ACTIVE: enable the transceiver

CtrlMode ETHTRCV\_MODE\_DOWN: disable the transceiver

*Parameters (out):* None

⌋ ()

*Available via:* EthTrcv.h

[SWS\_EthTrcv\_00043] ⌈

EthTrcv\_MainFunction. ⌋()

[SWS\_EthTrcv\_00117] ⌈

[SWS\_EthTrcv\_00118] ⌈

⌋(SRS\_Eth\_00108)

E\_NOT\_OK. ⌋()

E\_NOT\_OK. ⌋()

[SWS\_EthTrcv\_00044] ⌈

[SWS\_EthTrcv\_00045] ⌈

[SWS\_EthTrcv\_00046] ⌈

[SWS\_EthTrcv\_00094] ⌈

[SWS\_EthTrcv\_00104] ⌈

E\_OK. ⌋()

*Return value:* Std\_ReturnType E\_OK: Service accepted

*Description:* Enables / disables the indexed transceiver

E\_NOT\_OK: Service denied

The function shall put the index transceiver in the specified mode and indicate the

If the wake up mode of the corresponding transceiver is ETHTRCV\_WUM\_ENABLE and the function is called with ETHTRCV\_MODE\_DOWN, it shall set the transceiver

new mode by the API EthIf\_TrcvModeIndication latest during the next

into a mode (e.g. sleep mode) where wakeups can be detected. ⌋()

ETHTRCV\_MODE\_ACTIVE, the Ethernet Transceiver driver shall

(\*) check for wake-up reasons when entering the transceiver's active mode. (\*) In case no wake-up reason has been detected, the Ethernet transceiver shall

If development error detection is enabled: the function shall check that the service EthTrcv\_Init was previously called. If the check fails, the function shall raise the development error ETHTRCV\_E\_UNINIT otherwise (if DET is disabled) return

If development error detection is enabled: the function shall check the parameter TrcvIdx for being valid. If the check fails, the function shall raise the development

The function shall be pre compile time configurable On/Off by the configuration

If the transceiver is already in the requested mode E\_OK shall be returned and no

error ETHTRCV\_E\_INV\_TRCV\_IDX otherwise (if DET is disabled) return

(\*) Invoke the call-out <EthTrcvWakeUpCallout> function if configured.

If EthTrcv\_SetTransceiverMode() is called with parameter

send a wake-up symbol on the bus if configured.

parameter: EthTrcvSetTransceiverModeApi. ⌋()

development error shall be raised. ⌋()

26 of 63 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

The function shall check the access to the Ethernet transceiver. If the check fails, the

E\_NOT\_OK, otherwise pass the production error ETHTRCV\_E\_ACCESS and return

function shall raise the production error ETHTRCV\_E\_ACCESS and return

Caveat: The function requires previous transceiver initialization (EthTrcv\_Init). ⌋()

EthTrcv\_ModeType\* TrcvModePtr

*Parameters (in):* TrcvIdx Index of the transceiver within the context of the Ethernet Transceiver Driver

*Parameters (out):* TrcvModePtr ETHTRCV\_MODE\_DOWN: the transceiver is disabled

If development error detection is enabled: the function shall check that the service EthTrcv\_Init was previously called. If the check fails, the function shall raise the development error ETHTRCV\_E\_UNINIT otherwise (if DET is disabled) return

If development error detection is enabled: the function shall check the parameter TrcvIdx for being valid. If the check fails, the function shall raise the development

If development error detection is enabled: the function shall check the parameter

The function shall be pre compile time configurable On/Off by the configuration

Caveat: The function requires previous transceiver initialization (EthTrcv\_Init). ⌋()

development error ETHTRCV\_E\_PARAM\_POINTER otherwise (if DET is disabled)

error ETHTRCV\_E\_INV\_TRCV\_IDX otherwise (if DET is disabled) return

TrcvModePtr for being valid. If the check fails, the function shall raise the

ETHTRCV\_MODE\_ACTIVE: the transceiver is enable

E\_NOT\_OK: transceiver could not be initialized

*Syntax:* Std\_ReturnType EthTrcv\_GetTransceiverMode( uint8 TrcvIdx,

[SWS\_EthTrcv\_00047] ⌈

**[SWS\_EthTrcv\_00048]** ⌈

*Service ID[hex]:* 0x04

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Available via:* EthTrcv.h ⌋ () [SWS\_EthTrcv\_00049] ⌈

[SWS\_EthTrcv\_00050] ⌈

[SWS\_EthTrcv\_00051] ⌈

[SWS\_EthTrcv\_00052] ⌈

return E\_NOT\_OK. ⌋()

[SWS\_EthTrcv\_00053] ⌈

[SWS\_EthTrcv\_00054] ⌈

parameter: EthTrcvGetTransceiverModeApi. ⌋()

E\_NOT\_OK. ⌋()

E\_NOT\_OK. ⌋()

<span id="page-26-0"></span>**8.3.3 EthTrcv\_GetTransceiverMode**

)

None

*Return value:* Std\_ReturnType E\_OK: success

*Description:* Obtains the state of the indexed transceiver

The function shall read the current transceiver mode. ⌋()

*Service name:* EthTrcv\_GetTransceiverMode

27 of 63 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

<span id="page-27-0"></span>**8.3.4 EthTrcv\_ SetTransceiverWakeupMode**

*Service name:* EthTrcv\_SetTransceiverWakeupMode

uint8 TrcvIdx,

*Syntax:* Std\_ReturnType EthTrcv\_SetTransceiverWakeupMode(

EthTrcv\_WakeupModeType TrcvWakeupMode

Transceiver Driver

TrcvIdx Index of the transceiver within the context of the Ethernet

TrcvWakeupMode ETHTRCV\_WUM\_DISABLE: disable transceiver wake up

Std\_ReturnType E\_OK: transceiver wake up mode has been changed.

*Description:* Enables / disables the wake-up mode or clear the wake-up reason of the indexed

ETHTRCV\_WUM\_DISABLE or ETHTRCV\_WUM\_ENABLE it shall put the indexed

EthTrcv\_SetTransceiverWakeupMode() shall check that the service EthTrcv\_Init was previously called. If the check fails, the function shall raise the development error

EthTrcv\_SetTransceiverWakeupMode() shall check the parameter TrcvIdx for being

ETHTRCV\_E\_INV\_TRCV\_IDX otherwise (if DET is disabled) return E\_NOT\_OK. ⌋()

ETHTRCV\_WUM\_CLEAR it shall clear stored wakeup events on the indexed

ETHTRCV\_E\_UNINIT otherwise (if DET is disabled) return E\_NOT\_OK. ⌋()

valid. If the check fails, the function shall raise the development error

or the wake-up reason could not be cleared.

ETHTRCV\_WUM\_ENABLE: enable transceiver wake up ETHTRCV\_WUM\_CLEAR: clears transceiver wake up reason

E\_NOT\_OK: transceiver wake up mode could not be changed

**[SWS\_EthTrcv\_00119]** ⌈

*Service ID[hex]:* 0x0d

*Parameters (out):* None

*Available via:* EthTrcv.h

[SWS\_EthTrcv\_00120] ⌈

[SWS\_EthTrcv\_00121] ⌈

[SWS\_EthTrcv\_00122] ⌈

[SWS\_EthTrcv\_00123] ⌈

[SWS\_EthTrcv\_00124] ⌈

transceiver. ⌋()

*Parameters (in):*

*Parameters (inout):*

*Return value:*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

)

None

transceiver

transceiver in the specified wake up mode. ⌋()

If function EthTrcv\_SetTransceiverWakeupMode() is called with

If function EthTrcv\_SetTransceiverWakeupMode() is called with

If development error detection is enabled: The function

If development error detection is enabled: The function

28 of 63 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

The function EthTrcv\_SetTransceiverWakeupMode() shall be only available if

If the transceiver is already in the requested wake-up mode, E\_OK shall be returned

EthTrcv\_WakeupModeType\* TrcvWakeupModePtr

*Parameters (in):* TrcvIdx Index of the transceiver within the context of the Ethernet Transceiver Driver

*Parameters (out):* TrcvWakeupModePtr ETHTRCV\_WUM\_DISABLE: transceiver wake up is disabled

obtained

The function EthTrcv\_GetTransceiverWakeupMode() shall read the current transceiver wake up mode and provide it into TrcvWakeupModePtr. ⌋()

ETHTRCV\_E\_UNINIT otherwise (if DET is disabled) return E\_NOT\_OK. ⌋()

valid. If the check fails, the function shall raise the development error

ETHTRCV\_WUM\_ENABLE: transceiver wake up is enabled

E\_NOT\_OK: transceiver wake up mode could not be

Caveat: The function EthTrcv\_SetTransceiverWakeupMode() requires previous

*Syntax:* Std\_ReturnType EthTrcv\_GetTransceiverWakeupMode(

ETHTRCV\_WAKEUP\_NOT\_SUPPORTED). ⌋ (SRS\_Eth\_00106)

EthTrcvWakeUpSupport is not disabled (set to

and no development error shall be raised. ⌋()

transceiver initialization (EthTrcv\_Init). ⌋()

)

None

<span id="page-28-0"></span>**8.3.5 EthTrcv\_GetTransceiverWakeupMode**

*Service name:* EthTrcv\_GetTransceiverWakeupMode

uint8 TrcvIdx,

Std\_ReturnType E\_OK: success

*Description:* Returns the wake up mode of the indexed transceiver

If development error detection is enabled: The function

If development error detection is enabled: The function

[SWS\_EthTrcv\_00125] ⌈

[SWS\_EthTrcv\_00126] ⌈

**[SWS\_EthTrcv\_00127]** ⌈

*Service ID[hex]:* 0x0e

*Parameters (inout):*

*Return value:*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Available via:* EthTrcv.h

[SWS\_EthTrcv\_00128] ⌈

[SWS\_EthTrcv\_00129] ⌈

[SWS\_EthTrcv\_00130] ⌈

[SWS\_EthTrcv\_00131] ⌈

29 of 63 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

EthTrcv\_GetTransceiverWakeupMode() shall check the parameter TrcvIdx for being

ETHTRCV\_E\_INV\_TRCV\_IDX otherwise (if DET is disabled) return E\_NOT\_OK. ⌋()

EthTrcv\_GetTransceiverWakeupMode() shall check that the service EthTrcv\_Init was previously called. If the check fails, the function shall raise the development error

If development error detection is enabled: The function

EthTrcvGetTransceiverWakeupModeApi is set to TRUE. ⌋()

*Syntax:* Std\_ReturnType EthTrcv\_CheckWakeup( uint8 TrcvIdx

return E\_NOT\_OK. ⌋()

[SWS\_EthTrcv\_00132] ⌈

[SWS\_EthTrcv\_00133] ⌈

**[SWS\_EthTrcv\_00134]** ⌈

*Service ID[hex]:* 0x0f

*Parameters (out):* None

*Available via:* EthTrcv.h

[SWS\_EthTrcv\_00135] ⌈

[SWS\_EthTrcv\_00136] ⌈

[SWS\_EthTrcv\_00137] ⌈

disabled) return E\_NOT\_OK. ⌋()

*Parameters (inout):*

⌋ ()

E\_OK. ⌋()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

transceiver initialization (EthTrcv\_Init). ⌋()

*Service name:* EthTrcv\_CheckWakeup

)

None

<span id="page-29-0"></span>**8.3.6 EthTrcv\_CheckWakeup**

EthTrcv\_GetTransceiverWakeupMode() shall check the parameter

TrcvWakeupModePtr for being valid. If the check fails, the function shall raise the development error ETHTRCV\_E\_PARAM\_POINTER otherwise (if DET is disabled)

The function EthTrcv\_GetTransceiverWakeupMode() shall be only available if

Caveat: The function EthTrcv\_GetTransceiverWakeupMode() requires previous

*Parameters (in):* TrcvIdx Index of the transceiver within the context of the Ethernet Transceiver Driver

*Return value:* Std\_ReturnType E\_OK: The function has been successfully executed

If the wake-up mode of the corresponding transceiver is ETHTRCV\_WUM\_ENABLE the function EthTrcv\_CheckWakeup() shall check if a wake up has been detected and if yes propagate the corresponding wake up source (see EthTrcvWakeupMap configuration) to the EcuM by calling EcuM\_SetWakeupEvent. ⌋(SRS\_Eth\_00107)

ETHTRCV\_WUM\_ENABLE, the function EthTrcv\_CheckWakeup() shall return

If development error detection is enabled: The function EthTrcv\_CheckWakeup() shall check that the service EthTrcv\_Init was previously called. If the check fails, the function shall raise the development error ETHTRCV\_E\_UNINIT otherwise (if DET is

*Description:* Service is called by EthIf in case a wake-up interrupt is detected.

If the wake-up mode of the corresponding transceiver is not

E\_NOT\_OK: The function could not be successfully executed

30 of 63 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

If development error detection is enabled: The function EthTrcv\_CheckWakeup() shall check the parameter TrcvIdx for being valid. If the check fails, the function shall raise the development error ETHTRCV\_E\_INV\_TRCV\_IDX otherwise (if DET is

Caveat: The function EthTrcv\_CheckWakeup() requires previous transceiver

*Parameters (in):* TrcvIdx Index of the transceiver within the context of the Ethernet Transceiver Driver

*Description:* Restarts the negotiation of the transmission parameters used by the indexed

The function shall restart the automatic negotiation of the transmission parameters

If development error detection is enabled: the function shall check that the service EthTrcv\_Init was previously called. If the check fails, the function shall raise the development error ETHTRCV\_E\_UNINIT otherwise (if DET is disabled) return

If development error detection is enabled: the function shall check the parameter TrcvIdx for being valid. If the check fails, the function shall raise the development

error ETHTRCV\_E\_INV\_TRCV\_IDX otherwise (if DET is disabled) return

E\_NOT\_OK: transceiver could not be initialized

The function EthTrcv\_CheckWakeup() shall be only available if

ETHTRCV\_WAKEUP\_NOT\_SUPPORTED. ⌋(SRS\_Eth\_00106)

*Syntax:* Std\_ReturnType EthTrcv\_StartAutoNegotiation(

uint8 TrcvIdx

EthTrcvWakeUpSupport is something else than

[SWS\_EthTrcv\_00138] ⌈

[SWS\_EthTrcv\_00139] ⌈

[SWS\_EthTrcv\_00140] ⌈

**[SWS\_EthTrcv\_00055]** ⌈

*Service ID[hex]:* 0x05

*Parameters (out):* None

*Available via:* EthTrcv.h ⌋ () [SWS\_EthTrcv\_00056] ⌈

[SWS\_EthTrcv\_00057] ⌈

[SWS\_EthTrcv\_00058] ⌈

E\_NOT\_OK. ⌋()

E\_NOT\_OK. ⌋()

used by the indexed transceiver. ⌋()

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

initialization (EthTrcv\_Init). ⌋()

<span id="page-30-0"></span>**8.3.7 EthTrcv\_StartAutoNegotiation**

)

None

*Return value:* Std\_ReturnType E\_OK: success

transceiver

*Service name:* EthTrcv\_StartAutoNegotiation

disabled) return E\_NOT\_OK. ⌋()

31 of 63 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

The function shall be pre compile time configurable On/Off by the configuration

Caveat: The function requires previous transceiver initialization (EthTrcv\_Init). ⌋()

Caveat: The function is not required or called by an upper layer BSW software

*Syntax:* Std\_ReturnType EthTrcv\_TransceiverLinkStateRequest(

*Reentrancy:* Reentrant for different TrcvIdx. Non reentrant for the same TrcvIdx.

EthTrcv\_LinkStateType LinkState

Transceiver Driver

The function shall start link training of the indexed transceiver if the requested link

The function shall stop link training of the indexed transceiver, if the requested link

The function shall put the link down of the indexed transceiver, if the requested link

If the Ethernet transceiver is already in the requested link state, E\_OK shall be

TRCV\_CONN\_NEG\_MASTER or TRCV\_CONN\_NEG\_AUTO. If EthTrcvConnNeg is set to TRCV\_CONN\_NEG\_SLAVE, the indexed transceiver shall be put in a state to

TrcvIdx Index of the transceiver within the context of the Ethernet

LinkState The Ethernet link state of a physical Ethernet connection.

E\_NOT\_OK: The request has not been accepted

[SWS\_EthTrcv\_00059] ⌈

[SWS\_EthTrcv\_00060] ⌈

[SWS\_EthTrcv\_00088] ⌈

**[SWS\_EthTrcv\_91025]** ⌈

*Service ID[hex]:* --

*Parameters (out):* None

[SWS\_EthTrcv\_00152]⌈

[SWS\_EthTrcv\_00153] ⌈

[SWS\_EthTrcv\_00154]⌈

*Available via:* EthTrcv.h ⌋ () [SWS\_EthTrcv\_00151] ⌈

*Parameters (in):*

*Parameters (inout):*

)

None

wait for the link training of the link partner. ⌋()

state is ETHTRCV\_LINK\_STATE\_DOWN. ⌋()

returned and no development error shall be raised. ⌋()

*Sync/Async:* Asynchronous

component. ⌋()

parameter: EthTrcvStartAutoNegotiationApi. ⌋()

<span id="page-31-0"></span>**8.3.8 EthTrcv\_TransceiverLinkStateRequest**

*Service name:* EthTrcv\_TransceiverLinkStateRequest

uint8 TrcvIdx,

*Return value:* Std\_ReturnType E\_OK: The request has been accepted

*Description:* Request the given link state for the given Ethernet transceiver

state is ETHTRCV\_LINK\_STATE\_ACTIVE and EthTrcvConnNeg is set to

state is ETHTRCV\_LINK\_STATE\_DOWN and EthTrcvConnNeg is set to

TRCV\_CONN\_NEG\_MASTER or TRCV\_CONN\_NEG\_AUTO. ⌋()

32 of 63 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

<span id="page-32-0"></span>**8.3.9 EthTrcv\_GetLinkState**

*Service name:* EthTrcv\_GetLinkState

)

None

*Return value:* Std\_ReturnType E\_OK: success

*Description:* Obtains the link state of the indexed transceiver

The function shall read the current transceiver link state. ⌋()

*Syntax:* Std\_ReturnType EthTrcv\_GetLinkState( uint8 TrcvIdx,

EthTrcv\_LinkStateType\* LinkStatePtr

*Parameters (in):* TrcvIdx Index of the transceiver within the context of the Ethernet Transceiver Driver

*Parameters (out):* LinkStatePtr ETHTRCV\_LINK\_STATE\_DOWN: transceiver is disconnected

If development error detection is enabled: the function shall check that the service EthTrcv\_Init was previously called. If the check fails, the function shall raise the development error ETHTRCV\_E\_UNINIT otherwise (if DET is disabled) return

If development error detection is enabled: the function shall check the parameter TrcvIdx for being valid. If the check fails, the function shall raise the development

If development error detection is enabled: the function shall check the parameter

The function shall be pre compile time configurable On/Off by the configuration

Caveat: The function requires previous transceiver initialization (EthTrcv\_Init). ⌋()

development error ETHTRCV\_E\_PARAM\_POINTER otherwise (if DET is disabled)

error ETHTRCV\_E\_INV\_TRCV\_IDX otherwise (if DET is disabled) return

LinkStatePtr for being valid. If the check fails, the function shall raise the

ETHTRCV\_LINK\_STATE\_ACTIVE: transceiver is connected

E\_NOT\_OK: transceiver could not be initialized

**[SWS\_EthTrcv\_00061]** ⌈

*Service ID[hex]:* 0x06

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Available via:* EthTrcv.h ⌋ () [SWS\_EthTrcv\_00062] ⌈

[SWS\_EthTrcv\_00063] ⌈

[SWS\_EthTrcv\_00064] ⌈

[SWS\_EthTrcv\_00065] ⌈

return E\_NOT\_OK. ⌋()

[SWS\_EthTrcv\_00066] ⌈

[SWS\_EthTrcv\_00067] ⌈

parameter: EthTrcvGetLinkStateApi. ⌋()

E\_NOT\_OK. ⌋()

E\_NOT\_OK. ⌋()

33 of 63 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

<span id="page-33-0"></span>**8.3.10EthTrcv\_GetBaudRate**

*Service name:* EthTrcv\_GetBaudRate

)

None

*Return value:* Std\_ReturnType E\_OK: success

*Description:* Obtains the baud rate of the indexed transceiver

The function shall read the current transceiver baud rate. ⌋()

*Syntax:* Std\_ReturnType EthTrcv\_GetBaudRate( uint8 TrcvIdx,

EthTrcv\_BaudRateType\* BaudRatePtr

*Parameters (in):* TrcvIdx Index of the transceiver within the context of the Ethernet Transceiver Driver

If development error detection is enabled: the function shall check that the service EthTrcv\_Init was previously called. If the check fails, the function shall raise the development error ETHTRCV\_E\_UNINIT otherwise (if DET is disabled) return

If development error detection is enabled: the function shall check the parameter TrcvIdx for being valid. If the check fails, the function shall raise the development

If development error detection is enabled: the function shall check the parameter

The function shall be pre compile time configurable On/Off by the configuration

Caveat: The function requires previous transceiver initialization (EthTrcv\_Init). ⌋()

development error ETHTRCV\_E\_PARAM\_POINTER otherwise (if DET is disabled)

error ETHTRCV\_E\_INV\_TRCV\_IDX otherwise (if DET is disabled) return

BaudRatePtr for being valid. If the check fails, the function shall raise the

BaudRatePtr ETHTRCV\_BAUD\_RATE\_10MBIT: 10MBit connection

ETHTRCV\_BAUD\_RATE\_100MBIT: 100MBit connection ETHTRCV\_BAUD\_RATE\_1000MBIT: 1000MBit connection

E\_NOT\_OK: transceiver could not be initialized

**[SWS\_EthTrcv\_00068]** ⌈

*Service ID[hex]:* 0x07

*Parameters (inout):*

*Parameters (out):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Available via:* EthTrcv.h ⌋ () [SWS\_EthTrcv\_00069] ⌈

[SWS\_EthTrcv\_00070] ⌈

[SWS\_EthTrcv\_00071] ⌈

[SWS\_EthTrcv\_00072] ⌈

return E\_NOT\_OK. ⌋()

[SWS\_EthTrcv\_00073] ⌈

[SWS\_EthTrcv\_00074] ⌈

[SWS\_EthTrcv\_00089] ⌈

parameter: EthTrcvGetBaudRateApi. ⌋()

E\_NOT\_OK. ⌋()

E\_NOT\_OK. ⌋()

34 of 63 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

Caveat: The function is not required or called by an upper layer BSW software

EthTrcv\_DuplexModeType\* DuplexModePtr

*Parameters (in):* TrcvIdx Index of the transceiver within the context of the Ethernet Transceiver Driver

*Parameters (out):* DuplexModePtr ETHTRCV\_DUPLEX\_MODE\_HALF: half duplex connections

If development error detection is enabled: the function shall check that the service EthTrcv\_Init was previously called. If the check fails, the function shall raise the development error ETHTRCV\_E\_UNINIT otherwise (if DET is disabled) return

If development error detection is enabled: the function shall check the parameter TrcvIdx for being valid. If the check fails, the function shall raise the development

If development error detection is enabled: the function shall check the parameter DuplexModePtr for being valid. If the check fails, the function shall raise the

The function shall be pre compile time configurable On/Off by the configuration

Caveat: The function requires previous transceiver initialization (EthTrcv\_Init). ⌋()

development error ETHTRCV\_E\_PARAM\_POINTER otherwise (if DET is disabled)

error ETHTRCV\_E\_INV\_TRCV\_IDX otherwise (if DET is disabled) return

ETHTRCV\_DUPLEX\_MODE\_FULL: full duplex connection

E\_NOT\_OK: transceiver could not be initialized

component. ⌋()

<span id="page-34-0"></span>**8.3.11EthTrcv\_GetDuplexMode**

*Service name:* EthTrcv\_GetDuplexMode

)

None

*Return value:* Std\_ReturnType E\_OK: success

*Syntax:* Std\_ReturnType EthTrcv\_GetDuplexMode( uint8 TrcvIdx,

*Description:* Obtains the duplex mode of the indexed transceiver

The function shall read the current transceiver duplex mode. ⌋()

**[SWS\_EthTrcv\_00075]** ⌈

*Service ID[hex]:* 0x08

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Available via:* EthTrcv.h ⌋ () [SWS\_EthTrcv\_00076] ⌈

[SWS\_EthTrcv\_00077] ⌈

[SWS\_EthTrcv\_00078] ⌈

[SWS\_EthTrcv\_00079] ⌈

return E\_NOT\_OK. ⌋()

[SWS\_EthTrcv\_00080] ⌈

[SWS\_EthTrcv\_00081] ⌈

parameter: EthTrcvGetDuplexModeApi. ⌋()

E\_NOT\_OK. ⌋()

E\_NOT\_OK. ⌋()

35 of 63 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

Caveat: The function is not required or called by an upper layer BSW software

EthTrcv\_PhyTestModeType Mode

*Reentrancy:* Reentrant for different TrcvIdx. Non reentrant for the same TrcvIdx.

Mode Test mode to be activated

*Return value:* Std\_ReturnType E\_OK: The request has been accepted

*Syntax:* Std\_ReturnType EthTrcv\_SetPhyLoopbackMode( uint8 TrcvIdx,

*Return value:* Std\_ReturnType E\_OK: The request has been accepted

Transceiver Driver

If development error detection is enabled: the function EthTrcv\_SetPhyTestMode shall check the parameter Mode for being supported by the hardware. If the check

EthTrcv\_PhyLoopbackModeType Mode

*Reentrancy:* Reentrant for different TrcvIdx. Non reentrant for the same TrcvIdx.

Transceiver Driver Mode Loopback mode to be activated

TrcvIdx Index of the transceiver within the context of the Ethernet

E\_NOT\_OK: The request has not been accepted.

[SWS\_EthTrcv\_00090] ⌈

**[SWS\_EthTrcv\_91003]** ⌈

*Service ID[hex]:* 0x11

*Parameters (out):* None

⌋ (SRS\_Eth\_00117)

[SWS\_EthTrcv\_00147]⌈

**[SWS\_EthTrcv\_91005]** ⌈

*Service ID[hex]:* 0x12

*Parameters (out):* None

*Parameters (in):*

*Parameters (inout):*

*Sync/Async:* Synchronous

*Available via:* EthTrcv.h

*Parameters (in):*

*Parameters (inout):*

*Sync/Async:* Synchronous

<span id="page-35-0"></span>**8.3.12EthTrcv\_SetPhyTestMode**

*Service name:* EthTrcv\_SetPhyTestMode

)

None

*Description:* Activates a given test mode.

<span id="page-35-1"></span>**8.3.13EthTrcv\_SetPhyLoopbackMode**

)

None

*Service name:* EthTrcv\_SetPhyLoopbackMode

fails, the function shall raise the development error ETHTRCV\_E\_NOT\_SUPPORTED.⌋ (SRS\_Eth\_00117)

*Syntax:* Std\_ReturnType EthTrcv\_SetPhyTestMode( uint8 TrcvIdx,

component. ⌋()

36 of 63 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

TrcvIdx Index of the transceiver within the context of the Ethernet

E\_NOT\_OK: The request has not been accepted.

*Description:* Activates a given loopback mode.

<span id="page-36-0"></span>**8.3.14EthTrcv\_GetPhySignalQuality**

)

None

*Service name:* EthTrcv\_GetPhySignalQuality

If development error detection is enabled: the function

ETHTRCV\_E\_NOT\_SUPPORTED.⌋ ( SRS\_Eth\_00117)

*Syntax:* Std\_ReturnType EthTrcv\_GetPhySignalQuality(

*Return value:* Std\_ReturnType E\_OK: The request has been accepted

*Syntax:* Std\_ReturnType EthTrcv\_SetPhyTxMode( uint8 TrcvIdx,

uint32\* SignalQualityPtr

*Reentrancy:* Reentrant for different TrcvIdx. Non reentrant for the same TrcvIdx.

*Description:* Obtains the current signal quality of the link of the indexed transceiver

EthTrcv\_PhyTxModeType Mode

*Reentrancy:* Reentrant for different TrcvIdx. Non reentrant for the same TrcvIdx.

*Return value:* Std\_ReturnType E\_OK: The request has been accepted

Transceiver Driver Mode Transmission mode to be activated

*Parameters (in):* TrcvIdx Index of the transceiver within the context of the Ethernet Transceiver Driver

*Parameters (out):* SignalQualityPtr Pointer to the memory where the signal quality shall be stored.

E\_NOT\_OK: The request has not been accepted.

TrcvIdx Index of the transceiver within the context of the Ethernet

E\_NOT\_OK: The request has not been accepted

uint8 TrcvIdx,

EthTrcv\_SetPhyLoopbackMode shall check the parameter Mode for being supported by the hardware. If the check fails, the function shall raise the development error

*Available via:* EthTrcv.h

⌋ (SRS\_Eth\_00117)

[SWS\_EthTrcv\_00149]⌈

**[SWS\_EthTrcv\_91001]** ⌈

*Service ID[hex]:* 0x10

*Parameters (inout):*

*Sync/Async:* Synchronous

*Available via:* EthTrcv.h

**[SWS\_EthTrcv\_91007]** ⌈

*Service ID[hex]:* 0x13

*Parameters (out):* None

⌋ (SRS\_Eth\_00117)

*Available via:* EthTrcv.h

*Parameters (in):*

*Parameters (inout):*

*Sync/Async:* Synchronous

<span id="page-36-1"></span>**8.3.15EthTrcv\_SetPhyTxMode**

*Service name:* EthTrcv\_SetPhyTxMode

)

None

*Description:* Activates a given transmission mode.

⌋ (SRS\_Eth\_00117)

37 of 63 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

If development error detection is enabled: the function EthTrcv\_SetPhyTxMode shall check the parameter Mode for being supported by the hardware. If the check fails, the function shall raise the development error ETHTRCV\_E\_NOT\_SUPPORTED.⌋ ()

[SWS\_EthTrcv\_00148]⌈

**[SWS\_EthTrcv\_91011]** ⌈

*Service ID[hex]:* 0x16

*Parameters (out):* None

*Available via:* EthTrcv.h

**[SWS\_EthTrcv\_91009]** ⌈

*Service ID[hex]:* 0x14

*Parameters (inout):*

*Sync/Async:* Synchronous

*Available via:* EthTrcv.h

**[SWS\_EthTrcv\_91010]** ⌈

<span id="page-37-2"></span>**8.3.18EthTrcv\_GetPhyIdentifier**

*Service name:* EthTrcv\_GetPhyIdentifier

⌋ (SRS\_Eth\_00117)

*Parameters (inout):*

⌋ ()

<span id="page-37-0"></span>**8.3.16EthTrcv\_ RunCableDiagnostic**

)

None

<span id="page-37-1"></span>**8.3.17EthTrcv\_GetCableDiagnosticsResult**

)

None

*Service name:* EthTrcv\_GetCableDiagnosticsResult

uint8 TrcvIdx,

*Sync/Async:* Asynchronous

*Service name:* EthTrcv\_RunCableDiagnostic

*Syntax:* Std\_ReturnType EthTrcv\_RunCableDiagnostic(

*Return value:* Std\_ReturnType E\_OK: The trigger has been accepted.

*Description:* Trigger the cable diagnostics for the given Ethernet transceiver.

*Syntax:* Std\_ReturnType EthTrcv\_GetCableDiagnosticsResult(

*Reentrancy:* Reentrant for different TrcvIdx. Non reentrant for the same TrcvIdx.

stored *Return value:* Std\_ReturnType E\_OK: The request has been accepted

*Description:* Retrieves the cable diagnostics result of a given transceiver.

*Syntax:* Std\_ReturnType EthTrcv\_GetPhyIdentifier( uint8 TrcvIdx,

*Parameters (in):* TrcvIdx Index of the transceiver within the context of the Ethernet Transceiver Driver

*Reentrancy:* Reentrant for different TrcvIdx. Non reentrant for the same TrcvIdx.

*Parameters (in):* TrcvIdx Index of the Ethernet transceiver within the context of the

Ethernet Transceiver Driver.

EthTrcv\_CableDiagResultType\* ResultPtr

*Parameters (out):* ResultPtr Pointer to the location where the cable diagnostics result shall be

E\_NOT\_OK: The request has not been accepted

E\_NOT\_OK: The trigger has not been accepted.

uint8 TrcvIdx

38 of 63 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

uint32\* OrgUniqueIdPtr, uint8\* ModelNrPtr, uint8\* RevisionNrPtr

*Reentrancy:* Reentrant for different TrcvIdx. Non reentrant for the same TrcvIdx.

*Parameters (in):* TrcvIdx Index of the transceiver within the context of the Ethernet Transceiver Driver

shall be stored.

stored.

*Return value:* Std\_ReturnType E\_OK: The request has been accepted

2015 chapter 22.2.4.3.1 PHY Identifer.

*Parameters (out):* VersionInfoPtr Version information of this module

*Description:* Returns the version information of this module

<span id="page-38-1"></span>development error ETHTRCV\_E\_PARAM\_POINTER. ⌋()

Identifier shall be stored.

*Description:* Obtains the PHY identifier of the Ethernet Transceiver according to IEEE 802.3-

Std\_VersionInfoType\* VersionInfoPtr

OrgUniqueIdPtr Pointer to the memory where the Organizationally Unique

RevisionNrPtr Pointer to the memory where the Revision Number shall be

ModelNrPtr Pointer to the memory where the Manufacturer's Model Number

E\_NOT\_OK: The request has not been accepted

)

None

*Service ID[hex]:* 0x15

*Parameters (inout):*

*Parameters (out):*

*Sync/Async:* Synchronous

*Available via:* EthTrcv.h

**[SWS\_EthTrcv\_00082]** ⌈

*Service ID[hex]:* 0x0b

*Return value:* None

[SWS\_EthTrcv\_00093] ⌈

**[SWS\_EthTrcv\_00108]** ⌈

*Available via:* EthTrcv.h

**8.4 Callback notifications**

<span id="page-38-2"></span>**8.4.1 EthTrcv\_ReadMiiIndication**

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant *Parameters (in):* None

<span id="page-38-0"></span>**8.3.19EthTrcv\_GetVersionInfo**

*Service name:* EthTrcv\_GetVersionInfo

)

None

*Syntax:* void EthTrcv\_GetVersionInfo(

⌋ (SRS\_Eth\_00117)

39 of 63 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

If development error detection is enabled: the function shall check the parameter

VersionInfoPtr for being valid. If the check fails, the function shall raise the

*Service name:* EthTrcv\_ReadMiiIndication

)

None

*Service ID[hex]:* 0x09

*Parameters (out):* None *Return value:* None

*Available via:* EthTrcv.h

**[SWS\_EthTrcv\_00109]** ⌈

*Service ID[hex]:* 0x0a

*Parameters (out):* None *Return value:* None

*Available via:* EthTrcv.h

*Parameters (in):*

*Parameters (inout):*

<span id="page-39-1"></span>⌋ ()

*Sync/Async:* Synchronous

<span id="page-39-0"></span>**8.4.2 EthTrcv\_WriteMiiIndication**

*Service name:* EthTrcv\_WriteMiiIndication

)

None

**8.5 Interrupt service routines**

*Syntax:* void EthTrcv\_WriteMiiIndication( uint8 CtrlIdx, uint8 TrcvIdx, uint8 RegIdx

*Reentrancy:* Non Reentrant for the same CtrlIdx, reentrant for different

TrcvIdx Index of the transceiver on the MII

RegIdx Index of the transceiver register on the MII

*Description:* Called when information has been written via MII interface. Triggered by previous Eth\_WriteMii call. Can directly be called within Eth\_WriteMii.

*Parameters (in):*

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous

*Syntax:* void EthTrcv\_ReadMiiIndication(

uint8 CtrlIdx, uint8 TrcvIdx, uint8 RegIdx, uint8 RegVal

*Reentrancy:* Non Reentrant for the same CtrlIdx, reentrant for different

TrcvIdx Index of the transceiver on the MII

RegIdx Index of the transceiver register on the MII RegVal Value contained in the indexed register

*Description:* Called when information has been read out via MII interface. Triggered by

CtrlIdx Index of the controller within the context of the Ethernet Driver

previous Eth\_ReadMii call. Can directly be called within Eth\_ReadMii.

CtrlIdx Index of the controller within the context of the Ethernet Driver

40 of 63 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

The Ethernet Transceiver Driver does not provide any interrupt service routines.

<span id="page-40-0"></span>**8.6 Scheduled functions**

<span id="page-40-1"></span>**8.6.1 EthTrcv\_MainFunction**

*Service name:* EthTrcv\_MainFunction

)

*Available via:* SchM\_EthTrcv.h

⌋ () [SWS\_EthTrcv\_00107] ⌈

*Syntax:* void EthTrcv\_MainFunction( void

wakeup events if EthTrcvWakeUpSupport is set to

*API function Header File Description*

This chapter lists all interfaces required from other modules.

<span id="page-40-2"></span>ETHTRCV\_WAKEUP\_BY\_POLLING. ⌋()

**8.7 Expected Interfaces**

<span id="page-40-3"></span>**8.7.1 Mandatory Interfaces**

**[SWS\_EthTrcv\_00085]** ⌈

<span id="page-40-4"></span>**8.7.2 Optional Interfaces**

module.

⌋ ()

module.

*Description:* Used for polling state changes and wakeup reasons. Calls

EthIf\_TrcvModeIndication when the transceiver mode changed. Stores wakeup events if EthTrcvWakeUpSupport is set to ETHTRCV\_WAKEUP\_BY\_POLLING.

Used for polling state changes. Calls EthIf\_TrcvModeIndication when the transceiver

The function EthTrcv\_MainFunction() shall check for wake up reasons and shall store

This chapter defines all interfaces required to fulfill the core functionality of the

Dem\_SetEventStatus Dem.h Called by SW-Cs or BSW modules to report monitor

EthIf\_TrcvModeIndication EthIf.h Called asynchronously when a mode change has been

SchM\_Enter\_EthTrcv SchM\_<Mip>.h Invokes the SchM\_Enter function to enter a module local exclusive area.

SchM\_Exit\_EthTrcv SchM\_<Mip>.h Invokes the SchM\_Exit function to exit an exclusive area.

This chapter defines all interfaces required to fulfill an optional functionality of the

within the trigger function.

status information to the Dem. BSW modules calling Dem\_SetEventStatus can safely ignore the return value.

read out. If the function is triggered by previous call of EthTrcv\_SetTransceiverMode it can directly be called

**[SWS\_EthTrcv\_00106]** ⌈

*Service ID[hex]:* 0x0c

mode changed. ⌋()

[SWS\_EthTrcv\_00141] ⌈

41 of 63 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

**[SWS\_EthTrcv\_00086]** ⌈

⌋ ()

*API function Header* 

<span id="page-41-0"></span>**8.7.3 Configurable interfaces**

*Service name:* <EthTrcvWakeUpCallout>

)

*Reentrancy:* Non Reentrant Dont care

None

*Available via:* EthTrcv\_Externals.h

*Sync/Async:* Asynchronous

*Syntax:* void <EthTrcvWakeUpCallout>(

uint8 TrcvIdx

*Parameters (in):* TrcvIdx Index of the Ethernet Transceiver

**[SWS\_EthTrcv\_00144]** ⌈

*Service ID[hex]:* 0x11

*Parameters (out):* None *Return value:* None

[SWS\_EthTrcv\_00145] ⌈

EthTrcvWakeUpCallout. ⌋()

*Parameters (inout):*

⌋ ()

*File*

EcuM\_SetWakeupEvent EcuM.h Sets the wakeup event. Eth\_ReadMii Eth.h Reads a transceiver register

Det\_ReportError Det.h Service to report development errors.

is usually a callback function. The function names are configurable.

*Description*

Eth\_WriteMii Eth.h Configures a transceiver register or triggers a function

Icu\_DisableNotification Icu.h This function disables the notification of a channel.

Icu\_EnableNotification Icu.h This function enables the notification on the given channel.

This chapter lists all interfaces with configurable target functions. The target function

*Description:* Indicates an wake-up request for the specified Ethernet Transceiver. Can be used to trigger integrator code that initiates a remote wake-up.

The callback function shall be configurable by the configuration parameter:

offered by the receiver EthSwt\_ReadTrcvRegister EthSwt.h Generic API for reading the content of a transceiver register EthSwt\_WriteTrcvRegister EthSwt.h Generic API for writing the content of a transceiver register

42 of 63 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

The usage of the Ethernet Transceiver Driver is depicted in the sequence diagrams

<span id="page-42-0"></span>**9 Sequence diagrams**

of the Ethernet Interface.

43 of 63 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

<span id="page-43-0"></span>**10 Configuration specification**

comprehension.

Driver.

Ethernet Transceiver Driver.

In general, this chapter defines configuration parameters and their clustering into

fundamentals. It also specifies a template (table) you shall use for the parameter specification. We intend to leave Chapter 10.1 in the specification to guarantee

Chapter 10.2 specifies the structure (containers) and the parameters of the module

Chapter 10.3 specifies published information of the module Ethernet Transceiver

containers. In order to support the specification Chapter 10.1 describes

44 of 63 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

<span id="page-44-0"></span>**10.1 Containers and configuration parameters**

[SWS\_EthTrcv\_00155] DRAFT ⌈

meanings of the parameters describe Chapters [7](#page-14-0) and Chapter [10.](#page-18-6)

mappings which are not supported by the implementation.⌋ ()

The following chapters summarize all configuration parameters. The detailed

The Ethernet Transceiver Driver module shall reject configurations with partition

45 of 63 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

EthTrcv :EcucModuleDef

lowerMultiplicity = 0 upperMultiplicity = \*

EthTrcvGeneral : EcucParamConfContainerDef

+container

46 of 63 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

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

AUTOSAR CP Release 4.4.0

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

47 of 63 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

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

*SWS Item* **ECUC\_EthTrcv\_00034 :** 

*SWS Item* **ECUC\_EthTrcv\_00016 :** 

*SWS Item* **ECUC\_EthTrcv\_00012 :** 

*SWS Item* **ECUC\_EthTrcv\_00021 :**  *Name* EthTrcvAutoNegotiationEnabled

*Type* EcucBooleanParamDef

*Container Name* EthTrcvConfig

*Parent Container* EthTrcvConfig

*Scope / Dependency* scope: local

*Name* EthTrcvConnNeg *Parent Container* EthTrcvConfig

*SWS Item* **ECUC\_EthTrcv\_00025 :** 

*Container Name* EthTrcvConfigSet

*Container Name Multiplicity Scope / Dependency* 

*Container Name Multiplicity Scope / Dependency* 

*Description* Configuration of the individual transceiver

*Module Name EthTrcv*

*Post-Build Variant Support* true

<span id="page-47-1"></span>**10.1.2 EthTrcvConfigSet**

*Configuration Parameters* 

*Included Containers* 

<span id="page-47-2"></span>**10.1.3 EthTrcvConfig**

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

<span id="page-47-0"></span>**10.1.1 EthTrcv**

*Included Containers* 

48 of 63 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

*Description* Specifies if Auto-Negotiation is enabled (TRUE) or disabled (FALSE) for determination of the Ethernet transceiver speed.

> *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Specifies the connection negotiation of the Ethernet transceiver link.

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

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_EthTrcv\_00023 :**  *Name* EthTrcvDuplexMode *Parent Container* EthTrcvConfig

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_EthTrcv\_00013 :** 

*Name* EthTrcvIdx *Parent Container* EthTrcvConfig

*Multiplicity* 1

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Parent Container* EthTrcvConfig

*Multiplicity* 0..1

*Post-Build Variant Multiplicity* true

*SWS Item* **ECUC\_EthTrcv\_00044 :**  *Name* EthTrcvMacLayerSpeed

*Type* EcucEnumerationParamDef

*Description* Defines the baud rate of the MAC layer.

*Range* ETH\_MAC\_LAYER\_SPEED\_100M --

*Range* TRCV\_CONN\_NEG\_AUTO Automatic Negotiation TRCV\_CONN\_NEG\_MASTER Master TRCV\_CONN\_NEG\_SLAVE Slave

*Description* Specifies the duplex mode of the Ethernet transceiver link if Auto-Negotiation is disabled. This parameter is ignored if Auto-Negotiation is enabled.

ETHTRCV\_DUPLEX\_MODE\_HALF Half duplex.

*Range* ETHTRCV\_DUPLEX\_MODE\_FULL Full duplex.

dependency: EthTrcvAutoNegotiationEnabled

*Description* Specifies the instance ID of the configured transceiver.

*Value Configuration Class Pre-compile time* X All Variants

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Link time* -- *Post-build time* --

ETH\_MAC\_LAYER\_SPEED\_10G -- ETH\_MAC\_LAYER\_SPEED\_10M -- ETH\_MAC\_LAYER\_SPEED\_1G --

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

49 of 63 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME,

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME,

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME, VARIANT-

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME, VARIANT-

TRCV\_MAC\_LAYER\_TYPE\_XMII MAC layer interface (data)

TRCV\_MAC\_LAYER\_TYPE\_XXGMII MAC layer interface (data)

POST-BUILD

POST-BUILD

bandwith class 1Gbit/s (e.g. GMII, RGMII, SGMII, RvGMII, USGMII)

bandwith class 100Mbit/s (e.g. RMII, RvMII, SMII, RvMII)

bandwith class 10Gbit/s

*Post-build time* --

*Post-build time* --

REDUCED -- REVERSED -- SERIAL -- STANDARD -- UNIVERSAL\_SERIAL --

*Post-build time* --

*Post-build time* --

*Description* Defines the MAC layer type of the ethernet transceiver.

*Post-Build Variant Value* true

*Multiplicity Configuration* 

*Configuration* 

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

*Post-Build Variant Multiplicity* true *Post-Build Variant* true

*Parent Container* EthTrcvConfig

*Multiplicity* 0..1

*Post-Build Variant Multiplicity* true *Post-Build Variant Value* true

*Multiplicity Configuration* 

*Configuration* 

*Class* 

*Value* 

*Class* 

*Scope / Dependency* 

*Class* 

*Value* 

*Class* 

*Scope / Dependency* 

50 of 63 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

*Range* TRCV\_MAC\_LAYER\_TYPE\_XGMII MAC layer interface (data)

AUTOSAR CP Release 4.4.0

VARIANT-POST-BUILD

VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

TRCV\_PHYS\_LAYER\_TYPE\_1000BASE\_T1 physical layer interface

TRCV\_PHYS\_LAYER\_TYPE\_100BASE\_T1 physical layer interface

TRCV\_PHYS\_LAYER\_TYPE\_100BASE\_TX physical layer interface

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Value Multiplicity Configuration* 

*Class* 

*Value* 

*Class* 

*Scope / Dependency* 

*Post-Build Variant Multiplicity* 

*Post-Build* 

*Multiplicity Configuration* 

*Configuration* 

*Class* 

*Value* 

*Class* 

*Scope / Dependency* 

*Variant Value* true

*Configuration* 

scope: ECU

*Description* Specifies the physical layer type of the Ethernet transceiver link.

*Range* TRCV\_PHYS\_LAYER\_TYPE\_1000BASE\_T physical layer interface

*SWS Item* **ECUC\_EthTrcv\_00024 :**  *Name* EthTrcvPhysLayerType

*Type* EcucEnumerationParamDef

true

scope: local

*SWS Item* **ECUC\_EthTrcv\_00022 :** 

*Type* EcucEnumerationParamDef

*Range* TRCV\_SPEED\_10 10 MBit/s

*Name* EthTrcvSpeed *Parent Container* EthTrcvConfig

*Multiplicity* 1

*Post-Build Variant Value* true

*Parent Container* EthTrcvConfig

*Multiplicity* 0..1

51 of 63 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

TRCV\_SPEED\_100 100 MBit/s TRCV\_SPEED\_1000 1000 MBit/s

*Value Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Specifies the speed of the Ethernet transceiver link in [MBit/s]. If AutoNegotiation is enabled this is the maximum speed advertised for Auto-Negotiation.

AUTOSAR CP Release 4.4.0

1000BASE-T (1Gbit/s, 4 pairs). Used for consumer

1000BASE-T1 (1Gbit/s, 1 pair). Used for automotive.

100BASE-T1 (100Mbit/s, 1 pair). Used for automotive.

100BASE-TX (100Mbit/s, 2 pairs). Used for consumer

electronic.

electronic.

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X All Variants

ETHTRCV\_WAKEUP\_NOT\_SUPPORTED.

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

partitions. The ECUC partition referenced is a subset of the ECUC partitions where the Ethernet transceiver driver is mapped to.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* -- *Scope / Dependency* dependency: Only valid if EthTrcvWakeUpSupport is not

*Description* Maps the Ethernet transceiver configuration to zero or one ECUC

*Value Configuration Class Pre-compile time* X All Variants

dependency: EthTrcvAutoNegotiationEnabled

*Configuration* 

scope: local

*SWS Item* **ECUC\_EthTrcv\_00028 :**  *Name* EthTrcvWakeUpCallout

*Type* EcucFunctionNameDef

*SWS Item* **ECUC\_EthTrcv\_00051 :**  *Name* EthTrcvConfigEcucPartitionRef

**Tags:**

*Type* Reference to [ EcucPartition ]

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

*Type* Symbolic name reference to [ IcuChannel ]

*Parent Container* EthTrcvConfig

*Multiplicity* 0..1

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: ECU

*Parent Container* EthTrcvConfig

*Multiplicity* 0..1

*Multiplicity* false

*Post-Build Variant* 

*SWS Item* **ECUC\_EthTrcv\_00026 :**  *Name* EthTrcvIcuChannelRef

*Post-Build Variant* 

*Class* 

*Description* Configuration of the call-out name.

*Parent Container* EthTrcvConfig

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* --

*Multiplicity* false *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*Class* 

*Scope / Dependency* 

52 of 63 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

*Description* Reference to the IcuChannel to enable/disable the interrupts for wakeups.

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

EthTrcvWakeUpSupport is not

*Pre-compile time* X All Variants

EthTrcvMgmtInterface 0..1 The choice container allow to configure either the EthTrcv

The ECUC partitions referenced by EthTrcvConfigEcucPartitionRef shall be a subset

EthTrcvConfig, EthCtrlConfig and EthSwtConfig (if existent in configuration) of one

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

0..1

of the ECUC partitions referenced by EthTrcvEcucPartitionRef.⌋ ()

communication channel shall all reference the same ECUC partition.⌋ ()

specific error references.

*Type* Symbolic name reference to [ DemEventParameter ]

*Container Name Multiplicity Scope / Dependency* 

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

EthTrcvWakeupMap 0..7

[SWS\_EthTrcv\_00157] DRAFT ⌈

[SWS\_EthTrcv\_00158] DRAFT ⌈

*Description* 

*Configuration Parameters* 

*Multiplicity* 0..1

*Multiplicity* true *Post-Build Variant Value* true

*Post-Build Variant* 

<span id="page-52-0"></span>**10.1.4 EthTrcvDemEventParameterRefs**

*SWS Item* **ECUC\_EthTrcv\_00017 :** 

*SWS Item* **ECUC\_EthTrcv\_00018 :**  *Name* ETHTRCV\_E\_ACCESS

*Parent Container* EthTrcvDemEventParameterRefs

*Container Name* EthTrcvDemEventParameterRefs

*Multiplicity Configuration* 

*Included Containers* 

EthTrcvDemEventParameterRef

*Class* 

s

53 of 63 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

*Multiplicity Configuration Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Reference to the DemEventParameter which shall be issued when the error "Transceiver access failed" has occurred.

This container includes the MII interface configuration between an Ethernet Controller and the Ethernet Transceiver. If this container is configured the EthTrcv shall call Eth\_WriteMii / Eth\_ReadMii API to access the hardware ethernet tranceiver.

This container includes the Switch interface configuration between an Ethernet Switch and an Ethernet Transceiver. If

EthSwt\_WriteTrcvRegister / EthSwt\_WriteTrcvRegister API to

this container is configured the EthTrcv shall call

This container includes the MII interface configuration between an Ethernet Controller and the Ethernet Transceiver. If this container is configured the EthTrcv shall call Eth\_WriteMii / Eth\_ReadMii API to access the hardware

access the hardware ethernet transceiver.

*Class Link time* X VARIANT-LINK-TIME

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_EthTrcv\_00036 :**  *Choice container Name* EthTrcvMgmtInterface

*Container Name Multiplicity Scope / Dependency* 

<span id="page-53-0"></span>**10.1.5 EthTrcvMgmtInterface**

*Multiplicity* false

EthTrcvMiiInterface 0..1

EthTrcvSwitchInterface 0..1

<span id="page-53-1"></span>**10.1.6 EthTrcvMiiInterface**

*Multiplicity* false

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 1

*Description* 

*Class* 

*Post-Build Variant* 

*SWS Item* **ECUC\_EthTrcv\_00037 :**  *Container Name* EthTrcvMiiInterface

*SWS Item* **ECUC\_EthTrcv\_00014 :** 

*Type* EcucIntegerParamDef

*Name* EthTrcvCtrlIdx *Parent Container* EthTrcvMiiInterface

ethernet tranceiver.

*Multiplicity Configuration* 

*No Included Containers* 

*Post-Build Variant* 

*Container Choices* 

*Class* 

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Description* The choice container allow to configure either the EthTrcv is accessed by a

*Pre-compile time* X All Variants

MII interface or Switch interface.

*Link time* -- *Post-build time* --

54 of 63 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* Specifies the controller used for MII access to the transceiver

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Name* EthTrcvMiiIdx *Parent Container* EthTrcvMiiInterface

*Multiplicity* 1

*No Included Containers* 

*Description* 

*Class* 

*Post-Build Variant* 

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

<span id="page-54-0"></span>**10.1.7 EthTrcvSwitchInterface**

*Multiplicity* false

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 1

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_EthTrcv\_00040 :**  *Container Name* EthTrcvSwitchInterface

*SWS Item* **ECUC\_EthTrcv\_00042 :**  *Name* EthTrcvSwitchPortRef *Parent Container* EthTrcvSwitchInterface *Description* Reference to a switch port.

*SWS Item* **ECUC\_EthTrcv\_00041 :** 

*Name* EthTrcvSwitchRef

transceiver.

*Type* Symbolic name reference to [ EthSwtPort ]

*Value Configuration Class Pre-compile time* X All Variants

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

55 of 63 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

*Parent Container* EthTrcvSwitchInterface

*SWS Item* **ECUC\_EthTrcv\_00001 :** 

*SWS Item* **ECUC\_EthTrcv\_00003 :**  *Name* EthTrcvDevErrorDetect

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthTrcv\_00054 :** 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthTrcv\_00010 :**  *Name* EthTrcvGetBaudRateApi

*Name* EthTrcvEnableCableDiagnosticApi

*Value Configuration Class Pre-compile time* X All Variants

*Description* Enable/disable the APIs for cable diagnostic:

*Value Configuration Class Pre-compile time* X All Variants

*Description* Enables / Disables EthTrcv\_GetBaudRate API

*Container Name* EthTrcvGeneral

*Parent Container* EthTrcvGeneral

*Multiplicity* 1

*No Included Containers* 

<span id="page-55-0"></span>**10.1.8 EthTrcvGeneral**

*Configuration Parameters* 

*Multiplicity* 1

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* EthTrcvGeneral

*Scope / Dependency* scope: local

*Parent Container* EthTrcvGeneral

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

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

56 of 63 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* --

*Multiplicity Configuration* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* EthTrcvGeneral

*Scope / Dependency* scope: local

*Parent Container* EthTrcvGeneral

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_EthTrcv\_00011 :**  *Name* EthTrcvGetDuplexModeApi

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthTrcv\_00009 :**  *Name* EthTrcvGetLinkStateApi

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthTrcv\_00046 :**  *Name* EthTrcvGetPhyIdentifierApi

*Post-Build Variant* 

*Class* 

*Scope / Dependency* scope: local

*Parent Container* EthTrcvGeneral

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthTrcv\_00052 :** 

*Type* EcucBooleanParamDef

*Name* EthTrcvGetCableDiagnosticsResultApi

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* Enables / Disables EthTrcv\_GetCableDiagnosticsResult API.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Description* Enables / Disables EthTrcv\_GetDuplexMode API

*Value Configuration Class Pre-compile time* X All Variants

*Description* Enables / Disables EthTrcv\_GetLinkState API

*Value Configuration Class Pre-compile time* X All Variants

*Pre-compile time* X All Variants

57 of 63 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

*Parent Container* EthTrcvGeneral

*Type* EcucBooleanParamDef

*Multiplicity* 1

*Default value* --

*Multiplicity Configuration* 

*Multiplicity* 1

*Default value* --

*Multiplicity Configuration* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* EthTrcvGeneral

*Scope / Dependency* scope: local

*Parent Container* EthTrcvGeneral

*Multiplicity* 0..1

*Default value* --

*Multiplicity* false

*Post-Build Variant* 

*SWS Item* **ECUC\_EthTrcv\_00007 :**  *Name* EthTrcvGetTransceiverModeApi

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthTrcv\_00031 :** 

*Type* EcucBooleanParamDef

*Post-Build Variant* 

*Class* 

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* EthTrcvGeneral

*SWS Item* **ECUC\_EthTrcv\_00045 :**  *Name* EthTrcvGetPhySignalQualityApi

*Type* EcucBooleanParamDef

*Post-Build Variant* 

*Class* 

*Description* Enables / Disables EthTrcv\_GetPhyIdentifier API.

*Value Configuration Class Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Enables / Disables EthTrcv\_GetTransceiverWakeupMode API

*Value Configuration Class Pre-compile time* X All Variants

*Description* Enables / Disables EthTrcv\_GetTransceiverMode API

*Value Configuration Class Pre-compile time* X All Variants

*Name* EthTrcvGetTransceiverWakeupModeApi

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Enables / Disables EthTrcv\_GetPhySignalQuality API.

58 of 63 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

*Pre-compile time* X All Variants

ETHTRCV\_WAKEUP\_NOT\_SUPPORTED

*Description* Specifies the InstanceId of this module instance. If only one instance is

*Description* Specifies the period of main function EthTrcv\_MainFunction in seconds.

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

present it shall have the Id 0.

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

dependency: Only valid if EthTrcvWakeUpSupport is not

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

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

*SWS Item* **ECUC\_EthTrcv\_00002 :**  *Name* EthTrcvMaxTrcvsSupported

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_EthTrcv\_00020 :** 

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_EthTrcv\_00032 :**  *Name* EthTrcvMainFunctionPeriod

*Multiplicity Configuration* 

*Class* 

59 of 63 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

*Link time* --

*Post-build time* --

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Enables / Disables EthTrcv\_SetPhyTestMode API.

*Value Configuration Class Pre-compile time* X All Variants

*Description* Enables / Disables EthTrcv\_SetPhyTxMode API.

*Value Configuration Class Pre-compile time* X All Variants

*Description* Enables / Disables EthTrcv\_SetTransceiverMode API

*Description* Enables / Disables EthTrcv\_StartAutoNegotiation API

*Value Configuration Class Pre-compile time* X All Variants

*Scope / Dependency* scope: local

*Parent Container* EthTrcvGeneral

*Multiplicity* 1

*Default value* --

*Multiplicity Configuration* 

*Multiplicity* 1

*Default value* --

*Multiplicity Configuration* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* EthTrcvGeneral

*Scope / Dependency* scope: local

*Parent Container* EthTrcvGeneral

*SWS Item* **ECUC\_EthTrcv\_00006 :**  *Name* EthTrcvSetTransceiverModeApi

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthTrcv\_00008 :**  *Name* EthTrcvStartAutoNegotiationApi

*Post-Build Variant* 

*Class* 

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* EthTrcvGeneral

*SWS Item* **ECUC\_EthTrcv\_00048 :**  *Name* EthTrcvSetPhyTxModeApi

*Type* EcucBooleanParamDef

*Post-Build Variant* 

*Class*

*SWS Item* **ECUC\_EthTrcv\_00047 :**  *Name* EthTrcvSetPhyTestModeApi

*Type* EcucBooleanParamDef

60 of 63 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* EthTrcvGeneral

*Multiplicity* 1

*Variant Value* false

*Post-Build* 

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*SWS Item* **ECUC\_EthTrcv\_00030 :**  *Name* EthTrcvWakeUpSupport

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_EthTrcv\_00050 :**  *Name* EthTrcvEcucPartitionRef

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* EthTrcvGeneral

*Scope / Dependency* scope: local

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthTrcv\_00004 :**  *Name* EthTrcvVersionInfoApi *Parent Container* EthTrcvGeneral

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthTrcv\_00005 :**  *Name* EthTrcvVersionInfoApiMacro

*Type* EcucBooleanParamDef

*Description* Enables / Disables version info API

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

ETHTRCV\_WAKEUP\_NOT\_SUPPORTED.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Enables / Disables version info API macro implementation

*Link time* -- *Post-build time* --

*Description* Configures wake-up to polling or interrupt or to not used/not supported. In case no

ETHTRCV\_WAKEUP\_BY\_POLLING Wake up by polling ETHTRCV\_WAKEUP\_NOT\_SUPPORTED Wake up is not supported

*Pre-compile time* X All Variants

*Range* ETHTRCV\_WAKEUP\_BY\_INTERRUPT Wake up by interrupt

*Link time* -- *Post-build time* --

wake up is supported by the hardware, the BSWMD pre-configuration shall be set to

61 of 63 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

make the modules API available in this partition. The Ethernet transceiver driver will operate as an independent instance in each of the partitions.

*Description* Maps the Ethernet transceiver driver to zero or multiple ECUC partitions to

*Pre-compile time* X All Variants

The module will operate as an independent instance in each of the partitions, means

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Parent Container* EthTrcvGeneral

*Multiplicity* 0..\*

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: ECU

[SWS\_EthTrcv\_00156] DRAFT ⌈

*Post-Build Variant* 

*No Included Containers* 

*Class* 

**Tags:**

*Type* Reference to [ EcucPartition ]

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

the called API will only target the partition it is called in.⌋ ()

62 of 63 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

<span id="page-62-0"></span>**11 Not applicable requirements**

These requirements are not applicable to this specification (BSW00170).

**[SWS\_EthTrcv\_00999]** 

63 of 63 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -