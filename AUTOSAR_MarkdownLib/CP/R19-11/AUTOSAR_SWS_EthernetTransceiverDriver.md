2500Mbit Ethernet Support

 Uniformatisation Eth\_Mode Type Changed Document Status from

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

Cable Diagnostic

Final to published

multiple cores

1 of 71 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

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

Release Management

Administration

2019-11-28 R19-11 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 431

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

EthTrcv\_GetVersionInfo revised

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

Administration

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

2 of 71 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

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

3 of 71 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

Currently, chapter [5](#page-12-0) [Dependencies to other modules](#page-12-0) does not describe the versions

of dependent modules. Thus, a version check will extend the chapter.

**Known Limitations**

6 of 71 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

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

7 of 71 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

Note: The Ethernet Transceiver Driver is specified in a way that allows for object code delivery of the code module, following the "one-fits-all" principle, i.e. the entire configuration of the Ethernet Interface can be carried out without modifying any source code. Thus, the configuration of the Ethernet Transceiver Driver can be carried out largely without detailed knowledge of the Ethernet Transceiver Driver

software.

8 of 71 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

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

9 of 71 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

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

10 of 71 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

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

11 of 71 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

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

12 of 71 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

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

13 of 71 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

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

14 of 71 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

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

15 of 71 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

Users of the Ethernet Transceiver Driver identify transceiver resources using an

AUTOSAR CP R19-11

Software

Hardware

16 of 71 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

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

parameters can be found in chapter [10](#page-51-0) of this document.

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

found in chapter [10.](#page-51-0)

initialization (see chapter [8.3.1\)](#page-25-1). ⌋()

at runtime. ⌋()

Driver module configuration description. ⌋()

<span id="page-16-0"></span>**7.1.3 Configuration description**

variables. ⌋()

values. ⌋()

17 of 71 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

<span id="page-17-0"></span>**7.1.4 Wake-up support**

[SWS\_EthTrcv\_00110] ⌈

during Power On)

[SWS\_EthTrcv\_00111] ⌈

[SWS\_EthTrcv\_00112] ⌈

Icu\_DisableNotification. ⌋()

wake up reason and store it. ⌋()

<span id="page-17-1"></span>**7.1.5 Handling of cable diagnostic**

returning ETHTRCV\_CABLEDIAG\_ERROR.

ETHTRCV\_LINK\_STATE\_DOWN

- the corresponding Ethernet transceiver is in state

[SWS\_EthTrcv\_00146] ⌈

has finished.

following points:

[SWS\_EthTrcv\_00159]⌈

(ETHTRCV\_WAKEUP\_BY\_POLLING). ⌋()

The Ethernet Transceiver driver shall support wake up depending on the

Note: If the Ethernet Transceiver driver detects a wakeup it will map the wake-up reason provided by the transceiver hardware to wake-up events defined by EcuM.

- Sleeping ECU and sleeping bus -> wake up detection via EthTrcv\_Init (called

- Awake ECU and sleeping bus -> wake up detection via EthTrcv\_MainFunction

If the wake-up mode of the corresponding transceiver is ETHTRCV\_WUM\_ENABLE

If the wake-up mode of the corresponding transceiver is ETHTRCV\_WUM\_ENABLE and transceiver is requested to active (ETH\_MODE\_ACTIVE), the transceiver driver shall disable the corresponding ICU channel (see EthTrcvIcuChannelRef) by calling

The Wake up interrupt handler (if present) shall clear the interrupt and identify the

Cable diagnostic measurement is triggered by calling EthTrcv\_RunCableDiagnostic.

EthTrcv\_GetCableDiagnosticsResult. If EthTrcv\_GetCableDiagnosticsResult return with other value then ETHTRCV\_CABLEDIAG\_PENDING, then the cable diagnostic

It is up to the caller to re-trigger cable diagnostic again, if the measurement failed by

If EthTrcv\_RunPortCableDiagnostic is called, EthTrcv has to ensure that the Ethernet hardware (PHY) is in a state to run the cable diagnostic by considering at least the

The current state of the cable diagnostic measurement is polled by calling

and transceiver is requested to low power mode (ETH\_MODE\_DOWN), the

configuration parameter EthTrcvWakeUpSupport either not at all (ETHTRCV\_WAKEUP\_NOT\_SUPPORTED) or by Interrupt (ETHTRCV\_WAKEUP\_BY\_INTERRUPT) or by polling

The Ethernet Transceiver driver will support the following scenarios:

or Wake up interrupt handler (checked by EcuM within CheckWakeup)

transceiver driver shall enable the corresponding ICU channel (see

EthTrcvIcuChannelRef) by calling Icu\_EnableNotification. ⌋()

18 of 71 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

- the corresponding Ethernet transceiver is in state ETH\_MODE\_ACTIVE

If all pre conditions are fullfilled to run the cable diagnostic measurement, EthTrcv shall trigger the cable diagnostic measurement and set the state internally to ETHTRCV\_CABLEDIAG\_PENDING of the affected Ethernet transceiver. ⌋()

If EthTrcv\_GetCableDiagnosticsResult is called, the current state of the cable diagnostic measurement of the affected Ethernet transceiver shall be returned and

As long as the cable diagnostic measurement is running (internal cable diagnostic

state is ETHTRCV\_CABLEDIAG\_PENDING), a mode request (indicated by

EthTrcv\_TransceiverLinkStateRequest), respectively, shall be stored and not

As soon as the cable diagnostic meassurement has finished (internal cable

diagnostic state is different from ETHTRCV\_CABLEDIAG\_PENDING), EthTrcv shall execute the last mode request and link request, respectively, of the affected Ethernet

Note: Cable diagnostic measurement is triggered by a CDD that maintain the cable diagnostic result. The CDD should use the dedicated APIs of EthIf to execute the

- EthIf\_RunCableDiagnostic: For a single Ethernet transceiver which is not

- EthIf\_RunPortCableDiagnostic: For an Ethernet transceiver which is

*Type or error Relevance Related error code Value* 

<span id="page-18-0"></span>Thus, the upper layer of the EthTrcv is either EthIf or an Ethernet switch.

stored per Ethernet transceiver as internal cable diagnostic state. ⌋()

EthTrcv\_SetTransceiverMode) and link request (indicated by

[SWS\_EthTrcv\_00160]⌈

[SWS\_EthTrcv\_00161]⌈

<span id="page-18-2"></span>[SWS\_EthTrcv\_00162]⌈

cable diagnostic measurement:

**7.2 Error classification**

<span id="page-18-1"></span>**7.2.1 Development Errors**

[SWS\_EthTrcv\_00017] ⌈

Invalid transceiver

not initialized

Invalid pointer in parameter list

EthTrcv module was

index

<span id="page-18-3"></span>⌋()

referenced by an Ethernet switch port;

referenced by an Ethernet switch port.

Development

Development

Development

error

error

error

executed. ⌋ ()

transceiver. ⌋ ()

19 of 71 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

AUTOSAR CP R19-11

*[hex]*

ETHTRCV\_E\_INV\_TRCV\_IDX 0x01

ETHTRCV\_E\_UNINIT 0x02

ETHTRCV\_E\_PARAM\_POINTER 0x03

<span id="page-19-0"></span>**7.2.2 Runtime Errors**

<span id="page-19-1"></span>**7.2.3 Transient Faults**

There are no runtime errors.

There are no transient faults.

There are no production errors.

<span id="page-19-3"></span>**7.2.5 Extended Production Errors**

included in the module via Dem.h.

*Error Name:* ETHTRCV\_E\_ACCESS

*Short Description:* Ethernet Transceiver Access Failure.

*Long Description:* Monitors the access to the Ethernet Transceiver.

[SWS\_EthTrcv\_00105] ⌈

*Secondary Parameters:* None. *Time Required:* None. *Monitor Frequency* None.

*Detection Criteria:*

⌋()

<span id="page-19-2"></span>**7.2.4 Production Errors**

20 of 71 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

Extended production errors are handled as events of the Diagnostic Event Manager.

Fail When access to the Ethernet Transceiver fails the module

Pass When access to the Ethernet Transceiver succeds the

shall report the extended production error with event status DEM\_EVENT\_STATUS\_PREFAILED to DEM.

module shall report the extended production error with event status DEM\_EVENT\_STATUS\_PREPASSED to

assigned externally by the configuration of the Diagnostic Event Manager, and are

The event IDs are defined in the following tables, while the actual values are

DEM.

<span id="page-20-0"></span>**8 API specification**

This chapter lists all types included from the following modules:

*Module Header File Imported Type*

EcuM EcuM.h EcuM\_WakeupSourceType

Rte\_Dem\_Type.h Dem\_EventIdType

Rte\_Dem\_Type.h Dem\_EventStatusType

Eth\_GeneralTypes.h EthTrcv\_BaudRateType

Eth\_GeneralTypes.h EthTrcv\_ConfigType

Eth\_GeneralTypes.h EthTrcv\_DuplexModeType

Eth\_GeneralTypes.h EthTrcv\_PhyTestModeType

Eth\_GeneralTypes.h EthTrcv\_PhyTxModeType

Eth\_GeneralTypes.h EthTrcv\_WakeupModeType

Eth\_GeneralTypes.h Eth\_ModeType

Std\_Types.h Std\_ReturnType

Std\_Types.h Std\_VersionInfoType

Icu Icu.h Icu\_ChannelType

Eth\_GeneralTypes.h EthTrcv\_LinkStateType

Eth\_GeneralTypes.h EthTrcv\_CableDiagResultType

Eth\_GeneralTypes.h EthTrcv\_PhyLoopbackModeType

<span id="page-20-1"></span>**8.1 Imported types** 

**[SWS\_EthTrcv\_00027]**⌈

Eth\_GeneralTypes

Std

<span id="page-20-2"></span>⌋()

**8.2 Type definitions**

<span id="page-20-3"></span>**8.2.1 EthTrcv\_ConfigType**

*Name* EthTrcv\_ConfigType

**[SWS\_EthTrcv\_00098]**⌈

*Kind* Structure

Dem

21 of 71 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

*Description* Implementation specific structure of the post build configuration

*Available via* Eth\_GeneralTypes.h

<span id="page-21-0"></span>**8.2.2 EthTrcv\_LinkStateType**

*Name* EthTrcv\_LinkStateType

*via* Eth\_GeneralTypes.h

<span id="page-21-1"></span>**8.2.3 EthTrcv\_StateType**

*Name* EthTrcv\_StateType

for debugging.

*via* Eth\_GeneralTypes.h

<span id="page-21-2"></span>**8.2.4 EthTrcv\_BaudRateType**

*Name* EthTrcv\_BaudRateType

**[SWS\_EthTrcv\_00102]**⌈

*Kind* Enumeration

**[SWS\_EthTrcv\_00101]**⌈

*Kind* Enumeration

ETHTRCV\_LINK\_STATE\_

ETHTRCV\_LINK\_STATE\_

parameters (i.e. baud rate and duplex mode)

DOWN 0x00 No physical Ethernet connection

This type defines the Ethernet link state. The link state changes after an Ethernet cable gets plugged in and the transceivers on both ends negotiated the transmission

ETHTRCV\_STATE\_UNINIT 0x00 Driver is not yet configured

ETHTRCV\_STATE\_INIT 0x01 Driver is configured

*Description* Status supervision used for Development Error Detection. The state shall be available

ACTIVE 0x01 Physical Ethernet connection

established

established

**[SWS\_EthTrcv\_00100]**⌈

*Kind* Enumeration

⌋()

*Range*

*Description*

*Available* 

⌋()

*Range*

*Available* 

⌋()

22 of 71 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

*Range* ETHTRCV\_BAUD\_RATE\_10MBIT 0x00 10MBIT Ethernet connection

ETHTRCV\_BAUD\_RATE\_100MBIT 0x01 100MBIT Ethernet connection

ETHTRCV\_BAUD\_RATE\_1000MBIT 0x02 1000MBIT Ethernet connection

ETHTRCV\_BAUD\_RATE\_2500MBIT 0x03 2500MBIT Ethernet Connection

ETHTRCV\_DUPLEX\_MODE\_HALF 0x00 Half duplex Ethernet connection

ETHTRCV\_DUPLEX\_MODE\_FULL 0x01 Full duplex Ethernet connection

*Description* This type defines the Ethernet duplex mode. The duplex mode gets either negotiated

ETHTRCV\_WUM\_DISABLE 0x00 Transceiver wake up disabled

ETHTRCV\_WUM\_ENABLE 0x01 Transceiver wake up enabled

*Description* This type controls the transceiver wake up modes and/or clears the wake-up reason.

ETHTRCV\_WUM\_CLEAR 0x02 Transceiver wake up reason cleared.

between the connected transceivers or has to be configured.

*Description* This type defines the Ethernet baud rate. The baud rate gets either negotiated between the connected transceivers or has to be configured.

*Available* 

⌋()

*Range*

*Available* 

⌋()

*Range*

⌋()

*via* Eth\_GeneralTypes.h

<span id="page-22-0"></span>**8.2.5 EthTrcv\_DuplexModeType**

*Name* EthTrcv\_DuplexModeType

**[SWS\_EthTrcv\_00103]**⌈

*Kind* Enumeration

*via* Eth\_GeneralTypes.h

**[SWS\_EthTrcv\_00113]**⌈

*Kind* Enumeration

*Available via* Eth\_GeneralTypes.h

**[SWS\_EthTrcv\_00114]**⌈

<span id="page-22-2"></span>**8.2.7 EthTrcv\_ WakeupReasonType**

*Name* EthTrcv\_WakeupReasonType

<span id="page-22-1"></span>**8.2.6 EthTrcv\_ WakeupModeType**

*Name* EthTrcv\_WakeupModeType

23 of 71 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

ETHTRCV\_WUR\_NONE 0x00 No wake up reason detected.

GENERAL 0x01 General wake up detected, no distinct reason

ETHTRCV\_WUR\_BUS 0x02 Bus wake up detected. Available if supported by hardware.

INTERNAL 0x03 Internal wake up detected. Available if supported by hardware.

RESET 0x04 Reset wake up detected. Available if supported by hardware.

POWER\_ON 0x05 Power on wake up detected. Available if supported by hardware.

supported by hardware.

ETHTRCV\_WUR\_PIN 0x06 Pin wake up detected. Available if supported by hardware.

SYSERR 0x07 System error wake up detected. Available if

supported by hardware.

*Kind* Enumeration

ETHTRCV\_WUR\_

ETHTRCV\_WUR\_

ETHTRCV\_WUR\_

ETHTRCV\_WUR\_

ETHTRCV\_WUR\_

*via* Eth\_GeneralTypes.h

**[SWS\_EthTrcv\_91002]**⌈

*Kind* Enumeration

<span id="page-23-0"></span>**8.2.8 EthTrcv\_ PhyTestModeType**

*Name* EthTrcv\_PhyTestModeType

*Description* This type defines the transceiver wake up reasons.

ETHTRCV\_PHYTESTMODE\_

*Description* Describes the possible PHY test modes

*via* Eth\_GeneralTypes.h

*Range*

*Available* 

⌋()

*Range*

*Available* 

⌋(SRS\_Eth\_00117)

24 of 71 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

NONE 0x00 normal operation

ETHTRCV\_PHYTESTMODE\_1 0x01 test transmitter droop

ETHTRCV\_PHYTESTMODE\_2 0x02 test master timing jitter

ETHTRCV\_PHYTESTMODE\_3 0x03 test slave timing jitter

ETHTRCV\_PHYTESTMODE\_4 0x04 test transmitter distortion

ETHTRCV\_PHYTESTMODE\_5 0x05 test power spectral density (PSD)

mask

ETHTRCV\_PHYLOOPBACK\_NONE 0x00 normal operation

ETHTRCV\_PHYLOOPBACK\_INTERNAL 0x01 internal loopback

ETHTRCV\_PHYLOOPBACK\_EXTERNAL 0x02 external loopback

ETHTRCV\_PHYLOOPBACK\_REMOTE 0x03 remote loopback

ETHTRCV\_PHYTXMODE\_NORMAL 0x00 normal operation

ETHTRCV\_PHYTXMODE\_TX\_OFF 0x01 transmitter disabled

ETHTRCV\_PHYTXMODE\_SCRAMBLER\_OFF 0x02 scrambler disabled

<span id="page-24-0"></span>**8.2.9 EthTrcv\_ PhyLoopbackModeType**

*Name* EthTrcv\_PhyLoopbackModeType

*Description* Describes the possible PHY loopback modes

*Description* Describes the possible PHY transmit modes

**[SWS\_EthTrcv\_91004]**⌈

*Range*

*Range*

*Range*

*Kind* Enumeration

*Available via* Eth\_GeneralTypes.h

<span id="page-24-1"></span>**8.2.10EthTrcv\_ PhyTxModeType**

*Name* EthTrcv\_PhyTxModeType

*Available via* Eth\_GeneralTypes.h

<span id="page-24-2"></span>**8.2.11EthTrcv\_ CableDiagResultType**

*Name* EthTrcv\_CableDiagResultType

ETHTRCV\_CABLEDIAG\_

ETHTRCV\_CABLEDIAG\_

ETHTRCV\_CABLEDIAG\_

⌋(SRS\_Eth\_00117)

**[SWS\_EthTrcv\_91008]**⌈

*Kind* Enumeration

⌋(SRS\_Eth\_00117)

**[SWS\_EthTrcv\_91006]**⌈

*Kind* Enumeration

25 of 71 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

OK 0x00 Cable diagnostic ok

ERROR 0x01 Cable diagnostic failed

SHORT 0x02 Short circuit detected

ETHTRCV\_CABLEDIAG\_ 0x03 Open circuit detected

cable diagnostics has detected wrong polarity of the "Ethernet physical+" or "Ethernet physical-"

OPEN

*via* Eth\_GeneralTypes.h

**8.3 Function definitions**

*Service Name* EthTrcv\_Init

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Service ID [hex]* 0x01

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

[SWS\_EthTrcv\_00029] ⌈

[SWS\_EthTrcv\_00035] ⌈

The function shall:

*Available via* EthTrcv.h

*Available* 

<span id="page-25-0"></span>⌋(SRS\_Eth\_00117)

<span id="page-25-1"></span>**8.3.1 EthTrcv\_Init**

*Syntax*

⌋()

calls. ⌋()

**[SWS\_EthTrcv\_00028]**⌈

ETHTRCV\_CABLEDIAG\_

ETHTRCV\_CABLEDIAG\_

WRONG\_POLARITY 0x05

This is a list of functions provided for upper layer modules.

)

void EthTrcv\_Init (

*Parameters (in)* CfgPtr Points to the implementation specific structure

*Description* Initializes the Ethernet Transceiver Driver

const EthTrcv\_ConfigType\* CfgPtr

*Description* Describes the results of the cable diagnostics.

PENDING 0x04 cable diagnostic is still running

lines

26 of 71 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

The function shall store the access to the configuration structure for subsequent API

Configure all transceiver configuration parameters (e.g. baud rate, duplex

If the wake-up mode of the corresponding transceiver is ETHTRCV\_WUM\_ENABLE the function shall check for wake-up reasons and propagate the corresponding wake-

The function shall check the access to the Ethernet transceiver. If the check fails, the

E\_NOT\_OK, otherwise pass the production error ETHTRCV\_E\_ACCESS and return

Std\_ReturnType EthTrcv\_SetTransceiverMode (

Transceiver Driver

TrcvIdx Index of the transceiver within the context of the Ethernet

TrcvMode ETH\_MODE\_DOWN: disable the transceiver ETH\_MODE\_

ACTIVE: enable the transceiver

up source (see EthTrcvWakeupMap configuration) to the EcuM by calling

function shall raise the production error ETHTRCV\_E\_ACCESS and return

mode, automatic negotiation, ...) ⌋()

The function shall change the state of the component from ETHTRCV\_STATE\_UNINIT to ETHTRCV\_STATE\_INIT. ⌋()

Caveat: The API has to be called during initialization. ⌋()

uint8 TrcvIdx,

Eth\_ModeType TrcvMode

[SWS\_EthTrcv\_00030] ⌈

[SWS\_EthTrcv\_00115] ⌈

EcuM\_SetWakeupEvent. ⌋()

[SWS\_EthTrcv\_00040] ⌈

[SWS\_EthTrcv\_00032] ⌈

**[SWS\_EthTrcv\_00042]**⌈

*Service ID [hex]* 0x03

*Parameters (in)*

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* Std\_Return-

Type

*Description* Enables / disables the indexed transceiver

<span id="page-26-0"></span>**8.3.2 EthTrcv\_SetTransceiverMode**

)

*Sync/Async* Asynchronous

*Reentrancy* Non Reentrant

*Service Name* EthTrcv\_SetTransceiverMode

E\_OK. ⌋()

*Syntax*

27 of 71 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

E\_OK: Service accepted E\_NOT\_OK: Service denied

*Available via* EthTrcv.h

[SWS\_EthTrcv\_00043] ⌈

EthTrcv\_MainFunction. ⌋()

[SWS\_EthTrcv\_00117] ⌈

[SWS\_EthTrcv\_00118] ⌈

⌋ (SRS\_Eth\_00108)

[SWS\_EthTrcv\_00163] ⌈

[\[SWS\\_EthTrcv\\_00162\].](#page-18-2) ⌋ ()

[SWS\_EthTrcv\_00044] ⌈

[SWS\_EthTrcv\_00045] ⌈

[SWS\_EthTrcv\_00046] ⌈

[SWS\_EthTrcv\_00094] ⌈

parameter: EthTrcvSetTransceiverModeApi. ⌋()

development error shall be raised. ⌋()

E\_NOT\_OK. ⌋()

E\_NOT\_OK. ⌋()

⌋()

28 of 71 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

If the transceiver is already in the requested mode E\_OK shall be returned and no

The function shall put the index transceiver in the specified mode and indicate the

If the wake up mode of the corresponding transceiver is ETHTRCV\_WUM\_ENABLE and the function is called with ETH\_MODE\_DOWN, it shall set the transceiver into a

If EthTrcv\_SetTransceiverMode() is called with parameter ETH\_MODE\_ACTIVE and

- Check for wake-up reasons when entering the transceiver's active mode.

If EthTrcv\_SetTransceiverMode() is called and the internal cable diagnostic state is equal to ETHTRCV\_CABLEDIAG\_PENDING, the Ethernet Transceiver driver shall

If development error detection is enabled: the function shall check that the service EthTrcv\_Init was previously called. If the check fails, the function shall raise the development error ETHTRCV\_E\_UNINIT otherwise (if DET is disabled) return

If development error detection is enabled: the function shall check the parameter TrcvIdx for being valid. If the check fails, the function shall raise the development

The function shall be pre compile time configurable On/Off by the configuration

error ETHTRCV\_E\_INV\_TRCV\_IDX otherwise (if DET is disabled) return

- If no wake-up reason has been detected, the Ethernet transceiver shall send a

ETHTRCV\_CABLEDIAG\_PENDING, the Ethernet Transceiver driver shall:

- Invoke the call-out <EthTrcvWakeUpCallout> function if configured.

store the mode request per Ethernet transceiver and proceed as specified in

new mode by the API EthIf\_TrcvModeIndication latest during the next

mode (e.g. sleep mode) where wakeups can be detected. ⌋()

the internal cable diagnostic state is different from

wake-up symbol on the bus if configured.

The function shall check the access to the Ethernet transceiver. If the check fails, the

E\_NOT\_OK, otherwise pass the production error ETHTRCV\_E\_ACCESS and return

Caveat: The function requires previous transceiver initialization (EthTrcv\_Init). ⌋()

Std\_ReturnType EthTrcv\_GetTransceiverMode (

*Parameters (in)* TrcvIdx Index of the transceiver within the context of the Ethernet Transceiver Driver

*(out)* TrcvModePtr ETH\_MODE\_DOWN: the transceiver is disabled ETH\_MODE\_ ACTIVE: the transceiver is enable

E\_NOT\_OK: transceiver could not be initialized

E\_OK: success

function shall raise the production error ETHTRCV\_E\_ACCESS and return

[SWS\_EthTrcv\_00104] ⌈

[SWS\_EthTrcv\_00047] ⌈

**[SWS\_EthTrcv\_00048]**⌈

*Service ID [hex]* 0x04

*(inout)* None

*Return value* Std\_Return-

*Available via* EthTrcv.h

[SWS\_EthTrcv\_00049] ⌈

[SWS\_EthTrcv\_00050] ⌈

[SWS\_EthTrcv\_00051] ⌈

E\_NOT\_OK. ⌋()

Type

*Description* Obtains the state of the indexed transceiver

The function shall read the current transceiver mode. ⌋()

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

<span id="page-28-0"></span>**8.3.3 EthTrcv\_GetTransceiverMode**

)

*Service Name* EthTrcv\_GetTransceiverMode

uint8 TrcvIdx,

Eth\_ModeType\* TrcvModePtr

E\_OK. ⌋()

*Syntax*

*Parameters* 

*Parameters* 

⌋()

29 of 71 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

If development error detection is enabled: the function shall check the parameter TrcvIdx for being valid. If the check fails, the function shall raise the development

If development error detection is enabled: the function shall check that the service EthTrcv\_Init was previously called. If the check fails, the function shall raise the development error ETHTRCV\_E\_UNINIT otherwise (if DET is disabled) return

error ETHTRCV\_E\_INV\_TRCV\_IDX otherwise (if DET is disabled) return

TrcvModePtr for being valid. If the check fails, the function shall raise the

If development error detection is enabled: the function shall check the parameter

The function shall be pre compile time configurable On/Off by the configuration

Caveat: The function requires previous transceiver initialization (EthTrcv\_Init). ⌋()

Std\_ReturnType EthTrcv\_SetTransceiverWakeupMode (

TrcvIdx Index of the transceiver within the context of the Ethernet Transceiver

ETHTRCV\_WUM\_DISABLE: disable transceiver wake up

WUM\_CLEAR: clears transceiver wake up reason

E\_OK: transceiver wake up mode has been changed.

ETHTRCV\_WUM\_ENABLE: enable transceiver wake up ETHTRCV\_

E\_NOT\_OK: transceiver wake up mode could not be changed or the

EthTrcv\_WakeupModeType TrcvWakeupMode

development error ETHTRCV\_E\_PARAM\_POINTER otherwise (if DET is disabled)

E\_NOT\_OK. ⌋()

[SWS\_EthTrcv\_00052] ⌈

return E\_NOT\_OK. ⌋()

[SWS\_EthTrcv\_00053] ⌈

[SWS\_EthTrcv\_00054] ⌈

**[SWS\_EthTrcv\_00119]**⌈

)

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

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

parameter: EthTrcvGetTransceiverModeApi. ⌋()

<span id="page-29-0"></span>**8.3.4 EthTrcv\_ SetTransceiverWakeupMode**

*Service Name* EthTrcv\_SetTransceiverWakeupMode

uint8 TrcvIdx,

Driver

30 of 71 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

wake-up reason could not be cleared.

*Description* Enables / disables the wake-up mode or clear the wake-up reason of the indexed

⌋()

[SWS\_EthTrcv\_00120] ⌈

[SWS\_EthTrcv\_00121] ⌈

[SWS\_EthTrcv\_00164]⌈

[SWS\_EthTrcv\_00122] ⌈

[SWS\_EthTrcv\_00123] ⌈

[SWS\_EthTrcv\_00124] ⌈

[SWS\_EthTrcv\_00125] ⌈

[SWS\_EthTrcv\_00126] ⌈

**[SWS\_EthTrcv\_00127]**⌈

If function EthTrcv\_SetTransceiverWakeupMode() is called with

If function EthTrcv\_SetTransceiverWakeupMode() is called with

EthTrcv\_SetTransceiverWakeupMode shall return E\_NOT\_OK. ⌋ ()

stored wakeup events on the indexed transceiver. ⌋()

If development error detection is enabled: The function

If development error detection is enabled: The function

EthTrcvWakeUpSupport is not disabled (set to

and no development error shall be raised. ⌋()

transceiver initialization (EthTrcv\_Init). ⌋()

<span id="page-30-0"></span>**8.3.5 EthTrcv\_GetTransceiverWakeupMode**

*Service Name* EthTrcv\_GetTransceiverWakeupMode

ETHTRCV\_WUM\_DISABLE or ETHTRCV\_WUM\_ENABLE and the internal cable diagnostic state is different from ETHTRCV\_CABLEDIAG\_PENDING, the Ethernet Transceiver shall put the indexed transceiver in the specified wake up mode. ⌋()

ETHTRCV\_WUM\_CLEAR and the internal cable diagnostic state is different from ETHTRCV\_CABLEDIAG\_PENDING, the Ethernet Transceiver driver shall clear

If the internal cable diagnostic state is ETHTRCV\_CABLEDIAG\_PENDING, the

ETHTRCV\_E\_UNINIT otherwise (if DET is disabled) return E\_NOT\_OK. ⌋()

valid. If the check fails, the function shall raise the development error

ETHTRCV\_WAKEUP\_NOT\_SUPPORTED). ⌋ (SRS\_Eth\_00106)

EthTrcv\_SetTransceiverWakeupMode() shall check that the service EthTrcv\_Init was previously called. If the check fails, the function shall raise the development error

EthTrcv\_SetTransceiverWakeupMode() shall check the parameter TrcvIdx for being

ETHTRCV\_E\_INV\_TRCV\_IDX otherwise (if DET is disabled) return E\_NOT\_OK. ⌋()

If the transceiver is already in the requested wake-up mode, E\_OK shall be returned

Caveat: The function EthTrcv\_SetTransceiverWakeupMode() requires previous

The function EthTrcv\_SetTransceiverWakeupMode() shall be only available if

31 of 71 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

*Syntax* Std\_ReturnType EthTrcv\_GetTransceiverWakeupMode (

ETHTRCV\_WUM\_DISABLE: transceiver wake up is disabled ETHTRCV\_WUM\_ENABLE: transceiver wake up is enabled

E\_NOT\_OK: transceiver wake up mode could not be obtained

uint8 TrcvIdx,

)

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(out)*

⌋()

*[hex]* 0x0e

*(inout)* None

*Return value* Std\_Return-

*Available via* EthTrcv.h

[SWS\_EthTrcv\_00128] ⌈

[SWS\_EthTrcv\_00129] ⌈

[SWS\_EthTrcv\_00130] ⌈

[SWS\_EthTrcv\_00131] ⌈

return E\_NOT\_OK. ⌋()

[SWS\_EthTrcv\_00132] ⌈

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

TrcvWakeup ModePtr

Type

EthTrcv\_WakeupModeType\* TrcvWakeupModePtr

*(in)* TrcvIdx Index of the transceiver within the context of the Ethernet Transceiver Driver

E\_OK: success

The function EthTrcv\_GetTransceiverWakeupMode() shall read the current transceiver wake up mode and provide it into TrcvWakeupModePtr. ⌋()

ETHTRCV\_E\_UNINIT otherwise (if DET is disabled) return E\_NOT\_OK. ⌋()

valid. If the check fails, the function shall raise the development error

EthTrcv\_GetTransceiverWakeupMode() shall check the parameter

EthTrcv\_GetTransceiverWakeupMode() shall check that the service EthTrcv\_Init was previously called. If the check fails, the function shall raise the development error

EthTrcv\_GetTransceiverWakeupMode() shall check the parameter TrcvIdx for being

ETHTRCV\_E\_INV\_TRCV\_IDX otherwise (if DET is disabled) return E\_NOT\_OK. ⌋()

TrcvWakeupModePtr for being valid. If the check fails, the function shall raise the development error ETHTRCV\_E\_PARAM\_POINTER otherwise (if DET is disabled)

*Description* Returns the wake up mode of the indexed transceiver

If development error detection is enabled: The function

If development error detection is enabled: The function

If development error detection is enabled: The function

32 of 71 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

The function EthTrcv\_GetTransceiverWakeupMode() shall be only available if

Caveat: The function EthTrcv\_GetTransceiverWakeupMode() requires previous

Std\_ReturnType EthTrcv\_CheckWakeup (

*Parameters (in)* TrcvIdx Index of the transceiver within the context of the Ethernet Transceiver Driver

*Description* Service is called by EthIf in case a wake-up interrupt is detected.

If the wake-up mode of the corresponding transceiver is not

E\_OK: The function has been successfully executed

E\_NOT\_OK: The function could not be successfully executed

EthTrcvGetTransceiverWakeupModeApi is set to TRUE. ⌋()

uint8 TrcvIdx

[SWS\_EthTrcv\_00133] ⌈

**[SWS\_EthTrcv\_00134]**⌈

*Service ID [hex]* 0x0f

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*(inout)* None

*Parameters (out)* None

*Return value* Std\_Return-

*Available via* EthTrcv.h

[SWS\_EthTrcv\_00135] ⌈

[SWS\_EthTrcv\_00136] ⌈

[SWS\_EthTrcv\_00137] ⌈

E\_OK. ⌋()

Type

*Syntax*

*Parameters* 

⌋()

<span id="page-32-0"></span>**8.3.6 EthTrcv\_CheckWakeup**

transceiver initialization (EthTrcv\_Init). ⌋()

*Service Name* EthTrcv\_CheckWakeup

)

33 of 71 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

If the wake-up mode of the corresponding transceiver is ETHTRCV\_WUM\_ENABLE the function EthTrcv\_CheckWakeup() shall check if a wake up has been detected and if yes propagate the corresponding wake up source (see EthTrcvWakeupMap configuration) to the EcuM by calling EcuM\_SetWakeupEvent. ⌋(SRS\_Eth\_00107)

ETHTRCV\_WUM\_ENABLE, the function EthTrcv\_CheckWakeup() shall return

If development error detection is enabled: The function EthTrcv\_CheckWakeup() shall check that the service EthTrcv\_Init was previously called. If the check fails, the

function shall raise the development error ETHTRCV\_E\_UNINIT otherwise (if DET is

If development error detection is enabled: The function EthTrcv\_CheckWakeup() shall check the parameter TrcvIdx for being valid. If the check fails, the function shall raise the development error ETHTRCV\_E\_INV\_TRCV\_IDX otherwise (if DET is

Caveat: The function EthTrcv\_CheckWakeup() requires previous transceiver

Std\_ReturnType EthTrcv\_StartAutoNegotiation (

*Parameters (in)* TrcvIdx Index of the transceiver within the context of the Ethernet Transceiver Driver

E\_OK: success

*Description* Restarts the negotiation of the transmission parameters used by the indexed

E\_NOT\_OK: transceiver could not be initialized

The function EthTrcv\_CheckWakeup() shall be only available if

ETHTRCV\_WAKEUP\_NOT\_SUPPORTED. ⌋(SRS\_Eth\_00106)

EthTrcvWakeUpSupport is something else than

disabled) return E\_NOT\_OK. ⌋()

disabled) return E\_NOT\_OK. ⌋()

[SWS\_EthTrcv\_00138] ⌈

[SWS\_EthTrcv\_00139] ⌈

[SWS\_EthTrcv\_00140] ⌈

**[SWS\_EthTrcv\_00055]**⌈

*Service ID [hex]* 0x05

*(inout)* None

*Parameters (out)* None

*Return value* Std\_Return-

*Available via* EthTrcv.h

[SWS\_EthTrcv\_00056] ⌈

Type

transceiver

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

*Parameters* 

⌋()

initialization (EthTrcv\_Init). ⌋()

<span id="page-33-0"></span>**8.3.7 EthTrcv\_StartAutoNegotiation**

)

*Service Name* EthTrcv\_StartAutoNegotiation

uint8 TrcvIdx

34 of 71 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

The function shall restart the automatic negotiation of the transmission parameters used by the indexed transceiver if the internal cable diagnostic state is different from

ETHTRCV\_CABLEDIAG\_PENDING. Otherwise, the API shall return with

If development error detection is enabled: the function shall check that the service EthTrcv\_Init was previously called. If the check fails, the function shall raise the development error ETHTRCV\_E\_UNINIT otherwise (if DET is disabled) return

If development error detection is enabled: the function shall check the parameter TrcvIdx for being valid. If the check fails, the function shall raise the development

The function shall be pre compile time configurable On/Off by the configuration

Caveat: The function requires previous transceiver initialization (EthTrcv\_Init). ⌋()

Caveat: The function is not required or called by an upper layer BSW software

EthTrcv\_LinkStateType LinkState

*Reentrancy* Reentrant for different TrcvIdx. Non reentrant for the same TrcvIdx.

Transceiver Driver

Std\_ReturnType EthTrcv\_TransceiverLinkStateRequest (

TrcvIdx Index of the transceiver within the context of the Ethernet

LinkState The Ethernet link state of a physical Ethernet connection.

error ETHTRCV\_E\_INV\_TRCV\_IDX otherwise (if DET is disabled) return

E\_NOT\_OK. ⌋()

E\_NOT\_OK. ⌋()

E\_NOT\_OK. ⌋()

[SWS\_EthTrcv\_00057] ⌈

[SWS\_EthTrcv\_00058] ⌈

[SWS\_EthTrcv\_00059] ⌈

[SWS\_EthTrcv\_00060] ⌈

[SWS\_EthTrcv\_00088] ⌈

**[SWS\_EthTrcv\_91025]**⌈

)

*Sync/Async* Asynchronous

component. ⌋()

*Syntax*

*Service ID [hex]*

*Parameters (in)*

*Parameters* 

*(inout)* None

*Parameters (out)* None

parameter: EthTrcvStartAutoNegotiationApi. ⌋()

<span id="page-34-0"></span>**8.3.8 EthTrcv\_TransceiverLinkStateRequest**

*Service Name* EthTrcv\_TransceiverLinkStateRequest

uint8 TrcvIdx,

35 of 71 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

E\_OK: The request has been accepted

*Description* Request the given link state for the given Ethernet transceiver

The function shall start link training of the indexed transceiver if:

- the internal cable diagnostic state is different from ETHTRCV\_CABLEDIAG\_PENDING and

- the requested link state is ETHTRCV\_LINK\_STATE\_ACTIVE and

If EthTrcvConnNeg is set to TRCV\_CONN\_NEG\_SLAVE, the indexed transceiver

If EthTrcv\_TransceiverLinkStateRequest() is called and the internal cable diagnostic state is ETHTRCV\_CABLEDIAG\_PENDING, the Ethernet Transceiver driver shall store the link state request per Ethernet transceiver and proceed as specified in

The function shall stop link training of the indexed transceiver, if the requested link

The function shall put the link down of the indexed transceiver, if the requested link

If the Ethernet transceiver is already in the requested link state, E\_OK shall be

Std\_ReturnType EthTrcv\_GetLinkState (

EthTrcv\_LinkStateType\* LinkStatePtr

state is ETHTRCV\_LINK\_STATE\_DOWN and EthTrcvConnNeg is set to

TRCV\_CONN\_NEG\_MASTER or TRCV\_CONN\_NEG\_AUTO. ⌋()

- EthTrcvConnNeg is set to TRCV\_CONN\_NEG\_MASTER or

shall be put in a state to wait for the link training of the link partner.

E\_NOT\_OK: The request has not been accepted

*Return value* Std\_Return-

*Available via* EthTrcv.h

[SWS\_EthTrcv\_00151] ⌈

[SWS\_EthTrcv\_00165]⌈

[SWS\_EthTrcv\_00162]. ⌋ ()

[SWS\_EthTrcv\_00152]⌈

[SWS\_EthTrcv\_00153] ⌈

[SWS\_EthTrcv\_00154]⌈

<span id="page-35-0"></span>**8.3.9 EthTrcv\_GetLinkState**

*Service Name* EthTrcv\_GetLinkState

)

**[SWS\_EthTrcv\_00061]**⌈

*Service ID* 0x06

*Syntax*

⌋()

⌋()

Type

TRCV\_CONN\_NEG\_AUTO.

state is ETHTRCV\_LINK\_STATE\_DOWN. ⌋()

returned and no development error shall be raised. ⌋()

uint8 TrcvIdx,

36 of 71 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

ETHTRCV\_LINK\_STATE\_DOWN: transceiver is disconnected ETHTRCV\_LINK\_STATE\_ACTIVE: transceiver is connected

E\_NOT\_OK: transceiver could not be initialized

If development error detection is enabled: the function shall check that the service EthTrcv\_Init was previously called. If the check fails, the function shall raise the development error ETHTRCV\_E\_UNINIT otherwise (if DET is disabled) return

If development error detection is enabled: the function shall check the parameter TrcvIdx for being valid. If the check fails, the function shall raise the development

If development error detection is enabled: the function shall check the parameter

The function shall be pre compile time configurable On/Off by the configuration

Caveat: The function requires previous transceiver initialization (EthTrcv\_Init). ⌋()

development error ETHTRCV\_E\_PARAM\_POINTER otherwise (if DET is disabled)

error ETHTRCV\_E\_INV\_TRCV\_IDX otherwise (if DET is disabled) return

LinkStatePtr for being valid. If the check fails, the function shall raise the

*[hex]*

*Parameters* 

*Parameters* 

*Parameters* 

*(out)*

⌋()

*(inout)* None

*Return value* Std\_-

*Available via* EthTrcv.h

[SWS\_EthTrcv\_00062] ⌈

[SWS\_EthTrcv\_00063] ⌈

[SWS\_EthTrcv\_00064] ⌈

[SWS\_EthTrcv\_00065] ⌈

return E\_NOT\_OK. ⌋()

[SWS\_EthTrcv\_00066] ⌈

[SWS\_EthTrcv\_00067] ⌈

parameter: EthTrcvGetLinkStateApi. ⌋()

E\_NOT\_OK. ⌋()

E\_NOT\_OK. ⌋()

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

LinkState Ptr

ReturnType

*(in)* TrcvIdx Index of the transceiver within the context of the Ethernet Transceiver Driver

E\_OK: success

*Description* Obtains the link state of the indexed transceiver

The function shall read the current transceiver link state. ⌋()

37 of 71 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

<span id="page-37-0"></span>**8.3.10EthTrcv\_GetBaudRate**

*Name* EthTrcv\_GetBaudRate

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

Baud RatePtr

Std\_- Return-Type

uint8 TrcvIdx,

Driver

E\_OK: success

*Description* Obtains the baud rate of the indexed transceiver

The function shall read the current transceiver baud rate. ⌋()

Std\_ReturnType EthTrcv\_GetBaudRate (

EthTrcv\_BaudRateType\* BaudRatePtr

*(in)* TrcvIdx Index of the transceiver within the context of the Ethernet Transceiver

RATE\_2500MBIT: 2500MBit connection

If development error detection is enabled: the function shall check that the service EthTrcv\_Init was previously called. If the check fails, the function shall raise the development error ETHTRCV\_E\_UNINIT otherwise (if DET is disabled) return

If development error detection is enabled: the function shall check the parameter TrcvIdx for being valid. If the check fails, the function shall raise the development

error ETHTRCV\_E\_INV\_TRCV\_IDX otherwise (if DET is disabled) return

E\_NOT\_OK: transceiver could not be initialized

ETHTRCV\_BAUD\_RATE\_10MBIT: 10MBit connection ETHTRCV\_ BAUD\_RATE\_100MBIT: 100MBit connection ETHTRCV\_BAUD\_ RATE\_1000MBIT: 1000MBit connection ETHTRCV\_BAUD\_

**[SWS\_EthTrcv\_00068]**⌈

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Return value*

*Available via* EthTrcv.h

[SWS\_EthTrcv\_00069] ⌈

[SWS\_EthTrcv\_00070] ⌈

[SWS\_EthTrcv\_00071] ⌈

[SWS\_EthTrcv\_00072] ⌈

E\_NOT\_OK. ⌋()

E\_NOT\_OK. ⌋()

*(out)*

⌋()

*(inout)* None

*[hex]* 0x07

38 of 71 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

If development error detection is enabled: the function shall check the parameter

The function shall be pre compile time configurable On/Off by the configuration

Caveat: The function requires previous transceiver initialization (EthTrcv\_Init). ⌋()

Caveat: The function is not required or called by an upper layer BSW software

Std\_ReturnType EthTrcv\_GetDuplexMode (

EthTrcv\_DuplexModeType\* DuplexModePtr

*(in)* TrcvIdx Index of the transceiver within the context of the Ethernet Transceiver Driver

E\_OK: success

*Description* Obtains the duplex mode of the indexed transceiver

The function shall read the current transceiver duplex mode. ⌋()

ETHTRCV\_DUPLEX\_MODE\_HALF: half duplex connections ETHTRCV\_DUPLEX\_MODE\_FULL: full duplex connection

E\_NOT\_OK: transceiver could not be initialized

development error ETHTRCV\_E\_PARAM\_POINTER otherwise (if DET is disabled)

BaudRatePtr for being valid. If the check fails, the function shall raise the

return E\_NOT\_OK. ⌋()

[SWS\_EthTrcv\_00073] ⌈

[SWS\_EthTrcv\_00074] ⌈

[SWS\_EthTrcv\_00089] ⌈

**[SWS\_EthTrcv\_00075]**⌈

<span id="page-38-0"></span>**8.3.11EthTrcv\_GetDuplexMode**

)

*Service Name* EthTrcv\_GetDuplexMode

uint8 TrcvIdx,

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

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

Duplex ModePtr

ReturnType

parameter: EthTrcvGetBaudRateApi. ⌋()

39 of 71 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

If development error detection is enabled: the function shall check that the service EthTrcv\_Init was previously called. If the check fails, the function shall raise the development error ETHTRCV\_E\_UNINIT otherwise (if DET is disabled) return

If development error detection is enabled: the function shall check the parameter TrcvIdx for being valid. If the check fails, the function shall raise the development

If development error detection is enabled: the function shall check the parameter DuplexModePtr for being valid. If the check fails, the function shall raise the

The function shall be pre compile time configurable On/Off by the configuration

Caveat: The function requires previous transceiver initialization (EthTrcv\_Init). ⌋()

Caveat: The function is not required or called by an upper layer BSW software

Std\_ReturnType EthTrcv\_SetPhyTestMode (

EthTrcv\_PhyTestModeType Mode

*Reentrancy* Reentrant for different TrcvIdx. Non reentrant for the same TrcvIdx.

Mode Test mode to be activated

Transceiver Driver

development error ETHTRCV\_E\_PARAM\_POINTER otherwise (if DET is disabled)

error ETHTRCV\_E\_INV\_TRCV\_IDX otherwise (if DET is disabled) return

[SWS\_EthTrcv\_00077] ⌈

[SWS\_EthTrcv\_00078] ⌈

[SWS\_EthTrcv\_00079] ⌈

return E\_NOT\_OK. ⌋()

[SWS\_EthTrcv\_00080] ⌈

[SWS\_EthTrcv\_00081] ⌈

[SWS\_EthTrcv\_00090] ⌈

**[SWS\_EthTrcv\_91003]**⌈

*Service ID [hex]* 0x11

*(inout)* None

*Parameters (in)*

*Parameters* 

*Sync/Async* Synchronous

<span id="page-39-0"></span>**8.3.12EthTrcv\_SetPhyTestMode**

*Service Name* EthTrcv\_SetPhyTestMode

)

uint8 TrcvIdx,

component. ⌋()

*Syntax*

parameter: EthTrcvGetDuplexModeApi. ⌋()

E\_NOT\_OK. ⌋()

E\_NOT\_OK. ⌋()

40 of 71 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

TrcvIdx Index of the transceiver within the context of the Ethernet

E\_OK: The request has been accepted

If the internal cable diagnostic state is ETHTRCV\_CABLEDIAG\_PENDING, the

If development error detection is enabled: the function EthTrcv\_SetPhyTestMode shall check the parameter Mode for being supported by the hardware. If the check

Std\_ReturnType EthTrcv\_SetPhyLoopbackMode (

TrcvIdx Index of the transceiver within the context of the Ethernet

E\_OK: The request has been accepted

E\_NOT\_OK: The request has not been accepted.

EthTrcv\_PhyLoopbackModeType Mode

*Reentrancy* Reentrant for different TrcvIdx. Non reentrant for the same TrcvIdx.

Transceiver Driver

Mode Loopback mode to be activated

E\_NOT\_OK: The request has not been accepted.

*Parameters (out)* None

*Return value* Std\_Return-

*Available via* EthTrcv.h

⌋(SRS\_Eth\_00117)

[SWS\_EthTrcv\_00166]⌈

[SWS\_EthTrcv\_00147]⌈

**[SWS\_EthTrcv\_91005]**⌈

*Service ID [hex]* 0x12

*(inout)* None

*Parameters (out)* None

*Return value* Std\_Return-

*Available via* EthTrcv.h

⌋(SRS\_Eth\_00117)

Type

*Description* Activates a given loopback mode.

*Parameters (in)*

*Parameters* 

*Sync/Async* Synchronous

*Syntax*

Type

*Description* Activates a given test mode.

EthTrcv\_SetPhyTestMode shall return E\_NOT\_OK. ⌋ ()

fails, the function shall raise the development error ETHTRCV\_E\_NOT\_SUPPORTED.⌋ (SRS\_Eth\_00117)

<span id="page-40-0"></span>**8.3.13EthTrcv\_SetPhyLoopbackMode**

)

*Service Name* EthTrcv\_SetPhyLoopbackMode

uint8 TrcvIdx,

41 of 71 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

If the internal cable diagnostic state is ETHTRCV\_CABLEDIAG\_PENDING, the

EthTrcv\_SetPhyLoopbackMode shall check the parameter Mode for being supported by the hardware. If the check fails, the function shall raise the development error

Std\_ReturnType EthTrcv\_GetPhySignalQuality (

EthTrcv\_SetPhyLoopbackMode shall return E\_NOT\_OK. ⌋ ()

If development error detection is enabled: the function

ETHTRCV\_E\_NOT\_SUPPORTED.⌋ ( SRS\_Eth\_00117)

uint8 TrcvIdx,

uint32\* SignalQualityPtr

*Reentrancy* Reentrant for different TrcvIdx. Non reentrant for the same TrcvIdx.

*Description* Obtains the current signal quality of the link of the indexed transceiver

Std\_ReturnType EthTrcv\_SetPhyTxMode (

EthTrcv\_PhyTxModeType Mode

*Parameters (in)* TrcvIdx Index of the transceiver within the context of the Ethernet Transceiver Driver

Ptr Pointer to the memory where the signal quality shall be stored.

E\_NOT\_OK: The request has not been accepted.

E\_OK: The request has been accepted

<span id="page-41-0"></span>**8.3.14EthTrcv\_GetPhySignalQuality**

)

*Service Name* EthTrcv\_GetPhySignalQuality

[SWS\_EthTrcv\_00167]⌈

[SWS\_EthTrcv\_00149]⌈

**[SWS\_EthTrcv\_91001]**⌈

*Service ID [hex]* 0x10

*(inout)* None

*Parameters (out)* SignalQuality

*Return value* Std\_Return-

*Available via* EthTrcv.h

**[SWS\_EthTrcv\_91007]**⌈

*Service ID [hex]* 0x13

<span id="page-41-1"></span>**8.3.15EthTrcv\_SetPhyTxMode**

*Service Name* EthTrcv\_SetPhyTxMode

)

uint8 TrcvIdx,

⌋(SRS\_Eth\_00117)

*Syntax*

Type

*Sync/Async* Synchronous

*Syntax*

*Parameters* 

42 of 71 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

*Sync/Async* Synchronous

*Parameters (in)*

*Parameters* 

*(inout)* None

*Parameters (out)* None

*Return value* Std\_Return-

*Available via* EthTrcv.h

⌋(SRS\_Eth\_00117)

[SWS\_EthTrcv\_00168]⌈

[SWS\_EthTrcv\_00148]⌈

**[SWS\_EthTrcv\_91011]**⌈

*Service ID [hex]* 0x16

*(inout)* None

*(out)* None

*Syntax*

*Parameters* 

*Parameters* 

Type

<span id="page-42-0"></span>**8.3.16EthTrcv\_ RunCableDiagnostic**

)

*Sync/Async* Asynchronous

*Service Name* EthTrcv\_RunCableDiagnostic

*Description* Activates a given transmission mode.

EthTrcv\_SetPhyTxMode shall return E\_NOT\_OK. ⌋ ()

uint8 TrcvIdx

*Reentrancy* Reentrant for different TrcvIdx. Non reentrant for the same TrcvIdx.

Transceiver Driver

Mode Transmission mode to be activated

If the internal cable diagnostic state is ETHTRCV\_CABLEDIAG\_PENDING, the

If development error detection is enabled: the function EthTrcv\_SetPhyTxMode shall check the parameter Mode for being supported by the hardware. If the check fails, the function shall raise the development error ETHTRCV\_E\_NOT\_SUPPORTED.⌋ ()

Std\_ReturnType EthTrcv\_RunCableDiagnostic (

*Reentrancy* Reentrant for different TrcvIdx. Non reentrant for the same TrcvIdx.

*Parameters (in)* TrcvIdx Index of the Ethernet transceiver within the context of the Ethernet Transceiver Driver.

TrcvIdx Index of the transceiver within the context of the Ethernet

E\_OK: The request has been accepted

E\_NOT\_OK: The request has not been accepted

43 of 71 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

E\_OK: The trigger has been accepted.

Std\_ReturnType EthTrcv\_GetCableDiagnosticsResult (

EthTrcv\_CableDiagResultType\* ResultPtr

*Reentrancy* Reentrant for different TrcvIdx. Non reentrant for the same TrcvIdx.

be stored

*Description* Retrieves the cable diagnostics result of a given transceiver.

*Parameters (in)* TrcvIdx Index of the transceiver within the context of the Ethernet Transceiver Driver

*Parameters (out)* ResultPtr Pointer to the location where the cable diagnostics result shall

E\_OK: The request has been accepted

E\_NOT\_OK: The request has not been accepted

*Description* Trigger the cable diagnostics for the given Ethernet transceiver.

E\_NOT\_OK: The trigger has not been accepted.

*Return value* Std\_Return-

*Available via* EthTrcv.h

**[SWS\_EthTrcv\_91009]**⌈

*Service ID [hex]* 0x14

*(inout)* None

*Return value* Std\_Return-

*Available via* EthTrcv.h

**[SWS\_EthTrcv\_91010]**⌈

*Service ID [hex]* 0x15

<span id="page-43-1"></span>**8.3.18EthTrcv\_GetPhyIdentifier**

*Service Name* EthTrcv\_GetPhyIdentifier

)

uint8 TrcvIdx,

uint32\* OrgUniqueIdPtr, uint8\* ModelNrPtr, uint8\* RevisionNrPtr

⌋(SRS\_Eth\_00117)

*Syntax*

Type

*Sync/Async* Synchronous

⌋()

*Syntax*

*Parameters* 

Type

<span id="page-43-0"></span>**8.3.17EthTrcv\_GetCableDiagnosticsResult**

*Service Name* EthTrcv\_GetCableDiagnosticsResult

)

uint8 TrcvIdx,

44 of 71 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

Std\_ReturnType EthTrcv\_GetPhyIdentifier (

Pointer to the memory where the Organizationally Unique

ModelNrPtr Pointer to the memory where the Manufacturer's Model Number

E\_NOT\_OK: The request has not been accepted

RevisionNrPtr Pointer to the memory where the Revision Number shall be

E\_OK: The request has been accepted

*Sync/Async* Synchronous

*Parameters* 

*Parameters* 

*(out)*

*(inout)* None

OrgUniqueId

Ptr

Type

*Return value* Std\_Return-

*Available via* EthTrcv.h

**[SWS\_EthTrcv\_00082]**⌈

<span id="page-44-0"></span>**8.3.19EthTrcv\_GetVersionInfo**

*Service ID [hex]* 0x0b

*Parameters (in)* None

*Parameters (inout)* None

*Return value* None

*Available via* EthTrcv.h

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Service Name* EthTrcv\_GetVersionInfo

)

⌋(SRS\_Eth\_00117)

*Syntax*

⌋()

*Reentrancy* Reentrant for different TrcvIdx. Non reentrant for the same TrcvIdx.

*Parameters (in)* TrcvIdx Index of the transceiver within the context of the Ethernet Transceiver Driver

Identifier shall be stored.

*Description* Obtains the PHY identifier of the Ethernet Transceiver according to IEEE 802.3-

void EthTrcv\_GetVersionInfo (

Std\_VersionInfoType\* VersionInfoPtr

shall be stored.

stored.

2015 chapter 22.2.4.3.1 PHY Identifer.

45 of 71 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

*Parameters (out)* VersionInfoPtr Version information of this module

*Description* Returns the version information of this module

If development error detection is enabled: the function shall check the parameter

VersionInfoPtr for being valid. If the check fails, the function shall raise the

void EthTrcv\_ReadMiiIndication (

*Reentrancy* Non Reentrant for the same CtrlIdx, reentrant for different

TrcvIdx Index of the transceiver on the MII

RegIdx Index of the transceiver register on the MII

RegVal Value contained in the indexed register

CtrlIdx Index of the controller within the context of the Ethernet Driver

<span id="page-45-0"></span>development error ETHTRCV\_E\_PARAM\_POINTER. ⌋()

[SWS\_EthTrcv\_00093] ⌈

**[SWS\_EthTrcv\_00108]**⌈

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* None

*Available via* EthTrcv.h

**[SWS\_EthTrcv\_00109]**⌈

<span id="page-45-2"></span>**8.4.2 EthTrcv\_WriteMiiIndication**

*Service Name* EthTrcv\_WriteMiiIndication

*(in)*

⌋()

*[hex]* 0x09

*Sync/Async* Synchronous

**8.4 Callback notifications**

<span id="page-45-1"></span>**8.4.1 EthTrcv\_ReadMiiIndication**

*Service Name* EthTrcv\_ReadMiiIndication

)

uint8 CtrlIdx, uint8 TrcvIdx, uint8 RegIdx, uint8 RegVal

46 of 71 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

*Description* Called when information has been read out via MII interface. Triggered by previous Eth\_ReadMii call. Can directly be called within Eth\_ReadMii.

void EthTrcv\_WriteMiiIndication (

*Reentrancy* Non Reentrant for the same CtrlIdx, reentrant for different

TrcvIdx Index of the transceiver on the MII

RegIdx Index of the transceiver register on the MII

*Description* Called when information has been written via MII interface. Triggered by previous Eth\_WriteMii call. Can directly be called within Eth\_WriteMii.

<span id="page-46-1"></span>The Ethernet Transceiver Driver does not provide any interrupt service routines.

CtrlIdx Index of the controller within the context of the Ethernet Driver

uint8 CtrlIdx, uint8 TrcvIdx, uint8 RegIdx

)

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* None

*Available via* EthTrcv.h

**8.5 Interrupt service routines**

**8.6 Scheduled functions**

<span id="page-46-2"></span>**8.6.1 EthTrcv\_MainFunction**

*Name* EthTrcv\_MainFunction

)

void

void EthTrcv\_MainFunction (

**[SWS\_EthTrcv\_00106]**⌈

*Service* 

*Syntax*

*Service ID* 

*[hex]* 0x0c

*(in)*

<span id="page-46-0"></span>⌋()

*[hex]* 0x0a

*Sync/Async* Synchronous

47 of 71 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

*Description* Used for polling state changes and wakeup reasons. Calls EthIf\_TrcvModeIndication

when the transceiver mode changed. Stores wakeup events if EthTrcvWakeUp

Support is set to ETHTRCV\_WAKEUP\_BY\_POLLING.

Used for polling state changes. Calls EthIf\_TrcvModeIndication when the transceiver

The function EthTrcv\_MainFunction() shall check for wake up reasons and shall store

This chapter defines all interfaces required to fulfill the core functionality of the

can safely ignore the return value.

M\_<Mip>.h Invokes the SchM\_Exit function to exit an exclusive area.

Called by SW-Cs or BSW modules to report monitor status

Mode it can directly be called within the trigger function.

information to the Dem. BSW modules calling Dem\_SetEventStatus

Called asynchronously when a mode change has been read out. If the function is triggered by previous call of EthTrcv\_SetTransceiver

Invokes the SchM\_Enter function to enter a module local exclusive

*Available via* SchM\_EthTrcv.h

[SWS\_EthTrcv\_00107] ⌈

[SWS\_EthTrcv\_00141] ⌈

wakeup events if EthTrcvWakeUpSupport is set to

This chapter lists all interfaces required from other modules.

area.

*File Description*

<span id="page-47-0"></span>ETHTRCV\_WAKEUP\_BY\_POLLING. ⌋()

**8.7 Expected Interfaces**

<span id="page-47-1"></span>**8.7.1 Mandatory Interfaces**

**[SWS\_EthTrcv\_00085]**⌈

EventStatus Dem.h

*API Function Header File Description*

EthIf.h

Sch

Sch

<span id="page-47-2"></span>**8.7.2 Optional Interfaces**

**[SWS\_EthTrcv\_00086]**⌈

*API Function Header* 

M\_<Mip>.h

module.

Dem\_Set-

EthIf\_Trcv-Mode-Indication

SchM\_Enter\_- EthTrcv

SchM\_Exit\_- EthTrcv

⌋()

module.

mode changed. ⌋()

⌋()

48 of 71 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

This chapter defines all interfaces required to fulfill an optional functionality of the

Det\_ReportError Det.h Service to report development errors.

Eth\_WriteMii Eth.h Configures a transceiver register or triggers a function offered

Register EthSwt.h Generic API for reading the content of a transceiver register

Register EthSwt.h Generic API for writing the content of a transceiver register

Icu\_EnableNotification Icu.h This function enables the notification on the given channel.

This chapter lists all interfaces with configurable target functions. The target function

Icu\_DisableNotification Icu.h This function disables the notification of a channel.

is usually a callback function. The function names are configurable.

void <EthTrcvWakeUpCallout> (

*(in)* TrcvIdx Index of the Ethernet Transceiver

uint8 TrcvIdx

by the receiver

Event EcuM.h Sets the wakeup event.

Eth\_ReadMii Eth.h Reads a transceiver register

EcuM\_SetWakeup-

EthSwt\_ReadTrcv-

EthSwt\_WriteTrcv-

<span id="page-48-0"></span>**8.7.3 Configurable interfaces**

*Service Name* <EthTrcvWakeUpCallout>

*Reentrancy* Non Reentrant Dont care

)

*Sync/Async* Asynchronous

**[SWS\_EthTrcv\_00144]**⌈

⌋()

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

⌋()

*[hex]* 0x11

*(inout)* None

*(out)* None

*Return value* None

*Available via* EthTrcv\_Externals.h

49 of 71 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

*Description* Indicates an wake-up request for the specified Ethernet Transceiver. Can be used to trigger integrator code that initiates a remote wake-up.

[SWS\_EthTrcv\_00145] ⌈

EthTrcvWakeUpCallout. ⌋()

The callback function shall be configurable by the configuration parameter:

50 of 71 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

The usage of the Ethernet Transceiver Driver is depicted in the sequence diagrams

<span id="page-50-0"></span>**9 Sequence diagrams**

of the Ethernet Interface.

51 of 71 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

<span id="page-51-0"></span>**10 Configuration specification**

comprehension.

Driver.

Ethernet Transceiver Driver.

In general, this chapter defines configuration parameters and their clustering into

fundamentals. It also specifies a template (table) you shall use for the parameter specification. We intend to leave Chapter 10.1 in the specification to guarantee

Chapter 10.2 specifies the structure (containers) and the parameters of the module

Chapter 10.3 specifies published information of the module Ethernet Transceiver

containers. In order to support the specification Chapter 10.1 describes

52 of 71 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

<span id="page-52-0"></span>**10.1 Containers and configuration parameters**

[SWS\_EthTrcv\_00155] ⌈

meanings of the parameters describe Chapters [7](#page-14-0) and Chapter [10.](#page-18-3)

mappings which are not supported by the implementation.⌋ ()

The following chapters summarize all configuration parameters. The detailed

The Ethernet Transceiver Driver module shall reject configurations with partition

53 of 71 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

EthTrcv :EcucModuleDef

lowerMultiplicity = 0 upperMultiplicity = \*

EthTrcvGeneral : EcucParamConfContainerDef

+container

54 of 71 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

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

AUTOSAR CP R19-11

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

55 of 71 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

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

*Description* Specifies the connection negotiation of the Ethernet transceiver link.

*Range* TRCV\_CONN\_NEG\_AUTO Automatic Negotiation TRCV\_CONN\_NEG\_MASTER Master TRCV\_CONN\_NEG\_SLAVE Slave

containers of the AUTOSAR EthTrcv module.

*SWS Item* **ECUC\_EthTrcv\_00034 :** 

*SWS Item* **ECUC\_EthTrcv\_00016 :** 

*SWS Item* **ECUC\_EthTrcv\_00012 :** 

*Container Name* EthTrcvConfig *Parent Container* EthTrcvConfigSet

*SWS Item* **ECUC\_EthTrcv\_00025 :** 

*Type* EcucEnumerationParamDef

scope: local

*Name* EthTrcvConnNeg *Parent Container* EthTrcvConfig

*Container Name* EthTrcvConfigSet

*Container Name Multiplicity Scope / Dependency* 

*Container Name Multiplicity Scope / Dependency* 

*Description* Configuration of the individual transceiver

*Module Name EthTrcv*

*Post-Build Variant Support* true

<span id="page-55-1"></span>**10.1.2 EthTrcvConfigSet**

*Configuration Parameters* 

*Included Containers* 

<span id="page-55-2"></span>**10.1.3 EthTrcvConfig**

*Configuration Parameters* 

*Multiplicity* 1

*Post-Build Variant Value* true

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*Parent Container* EthTrcv

<span id="page-55-0"></span>**10.1.1 EthTrcv**

*Included Containers* 

56 of 71 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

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

*Post-Build Variant Multiplicity* true *Post-Build Variant Value* true

*Multiplicity Configuration* 

*Configuration* 

*Class* 

*Value* 

*Class* 

*SWS Item* **ECUC\_EthTrcv\_00044 :**  *Name* EthTrcvMacLayerSpeed

*Type* EcucEnumerationParamDef

*Description* Defines the baud rate of the MAC layer.

*Range* ETH\_MAC\_LAYER\_SPEED\_100M --

*Multiplicity* 1

*Post-Build Variant Value* true

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*Description* Specifies the duplex mode of the Ethernet transceiver link if Auto-Negotiation is disabled. This parameter is ignored if Auto-Negotiation is enabled

ETHTRCV\_DUPLEX\_MODE\_HALF Half duplex.

dependency: EthTrcvConnNeg=TRCV\_CONN\_NEG\_AUTO

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Link time* -- *Post-build time* --

ETH\_MAC\_LAYER\_SPEED\_10G -- ETH\_MAC\_LAYER\_SPEED\_10M -- ETH\_MAC\_LAYER\_SPEED\_1G -- ETH\_MAC\_LAYER\_SPEED\_2500M --

*Post-build time* --

*Post-build time* --

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

(EthTrcvConnNeg=TRCV\_CONN\_NEG\_AUTO).

*Range* ETHTRCV\_DUPLEX\_MODE\_FULL Full duplex.

*Description* Specifies the instance ID of the configured transceiver.

*Value Configuration Class Pre-compile time* X All Variants

57 of 71 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME,

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME,

VARIANT-POST-BUILD

VARIANT-POST-BUILD

POST-BUILD

POST-BUILD

bandwith class 1Gbit/s (e.g. GMII, RGMII, SGMII, RvGMII, USGMII)

bandwith class 100Mbit/s (e.g. RMII, RvMII, SMII, RvMII)

bandwith class 10Gbit/s

*Scope / Dependency*  scope: ECU

*Description* Defines the MAC layer subtype of a switch port

*Range* LIGHT --

REDUCED -- REVERSED -- SERIAL -- STANDARD -- UNIVERSAL\_SERIAL --

*Post-build time* --

*Post-build time* --

*Range* TRCV\_MAC\_LAYER\_TYPE\_XGMII MAC layer interface (data)

*Description* Defines the MAC layer type of the ethernet transceiver.

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME, VARIANT-

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME, VARIANT-

TRCV\_MAC\_LAYER\_TYPE\_XMII MAC layer interface (data)

TRCV\_MAC\_LAYER\_TYPE\_XXGMII MAC layer interface (data)

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*SWS Item* **ECUC\_EthTrcv\_00043 :**  *Name* EthTrcvMacLayerSubType

*Type* EcucEnumerationParamDef

scope: ECU

*SWS Item* **ECUC\_EthTrcv\_00035 :**  *Name* EthTrcvMacLayerType

*Type* EcucEnumerationParamDef

scope: ECU

*Parent Container* EthTrcvConfig

*Multiplicity* 0..1

*Post-Build Variant Multiplicity* true *Post-Build Variant Value* true

*Multiplicity Configuration* 

*Configuration* 

*Class* 

*Value* 

*Class* 

*Scope / Dependency* 

*Parent Container* EthTrcvConfig

*Multiplicity* 0..1

*Post-Build Variant Multiplicity* true *Post-Build Variant Value* true

*Multiplicity Configuration* 

*Configuration* 

*Class* 

*Value* 

*Class* 

*Scope / Dependency* 

58 of 71 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

*SWS Item* **ECUC\_EthTrcv\_00024 :**  *Name* EthTrcvPhysLayerType

*Type* EcucEnumerationParamDef

true

scope: local

advertised for Auto-Negotiation.

*Range* TRCV\_SPEED\_10 10 MBit/s

*SWS Item* **ECUC\_EthTrcv\_00022 :** 

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_EthTrcv\_00028 :**  *Name* EthTrcvWakeUpCallout

*Description* Configuration of the call-out name.

*Parent Container* EthTrcvConfig

*Name* EthTrcvSpeed *Parent Container* EthTrcvConfig

*Description* Specifies the physical layer type of the Ethernet transceiver link.

*Range* TRCV\_PHYS\_LAYER\_TYPE\_1000BASE\_T physical layer interface

TRCV\_PHYS\_LAYER\_TYPE\_1000BASE\_T1 physical layer interface

TRCV\_PHYS\_LAYER\_TYPE\_100BASE\_T1 physical layer interface

TRCV\_PHYS\_LAYER\_TYPE\_100BASE\_TX physical layer interface

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

enabled (EthTrcvConnNeg=TRCV\_CONN\_NEG\_AUTO) this is the maximum speed

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Parent Container* EthTrcvConfig

*Multiplicity* 0..1

*Post-Build Variant Multiplicity* 

*Post-Build* 

*Multiplicity Configuration* 

*Configuration* 

*Multiplicity* 1

*Post-Build Variant Value* true

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*Class* 

*Value* 

*Class* 

*Scope / Dependency* 

*Variant Value* true

59 of 71 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

dependency: EthTrcvConnNeg=TRCV\_CONN\_NEG\_AUTO

*Description* Specifies the speed of the Ethernet transceiver link in [MBit/s]. If AutoNegotiation is

TRCV\_SPEED\_100 100 MBit/s TRCV\_SPEED\_1000 1000 MBit/s

AUTOSAR CP R19-11

1000BASE-T (1Gbit/s, 4 pairs). Used for consumer

1000BASE-T1 (1Gbit/s, 1 pair). Used for automotive.

100BASE-T1 (100Mbit/s, 1 pair). Used for automotive.

100BASE-TX (100Mbit/s, 2 pairs). Used for consumer

electronic.

electronic.

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* --

*Multiplicity* false *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*Type* EcucFunctionNameDef

*SWS Item* **ECUC\_EthTrcv\_00051 :**  *Name* EthTrcvConfigEcucPartitionRef

*Type* Reference to [ EcucPartition ]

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

*Class* 

*SWS Item* **ECUC\_EthTrcv\_00026 :**  *Name* EthTrcvIcuChannelRef

*Post-Build Variant* 

*Class* 

60 of 71 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

*Pre-compile time* X All Variants

ETHTRCV\_WAKEUP\_NOT\_SUPPORTED.

*Pre-compile time* X All Variants

*Description* Reference to the IcuChannel to enable/disable the interrupts for wakeups.

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

partitions. The ECUC partition referenced is a subset of the ECUC partitions where the Ethernet transceiver driver is mapped to.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* -- *Scope / Dependency* dependency: Only valid if EthTrcvWakeUpSupport is not

*Description* Maps the Ethernet transceiver configuration to zero or one ECUC

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Type* Symbolic name reference to [ IcuChannel ]

*Value Configuration Class Pre-compile time* X All Variants

*Container Name Multiplicity Scope / Dependency* 

*Value Configuration Class Pre-compile time* X All Variants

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

EthTrcvDemEventParameterRef

[SWS\_EthTrcv\_00157] ⌈

[SWS\_EthTrcv\_00158] ⌈

EthTrcvWakeupMap 0..7

[SWS\_EthTrcv\_CONSTR\_00001] ⌈

these ECUC partitions as well. ⌋ ()

<span id="page-60-0"></span>**10.1.4 EthTrcvDemEventParameterRefs**

*Parent Container* EthTrcvConfig

*Description* 

*Configuration Parameters* 

*Multiplicity* 0..1

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_EthTrcv\_00017 :** 

*SWS Item* **ECUC\_EthTrcv\_00018 :**  *Name* ETHTRCV\_E\_ACCESS

*Parent Container* EthTrcvDemEventParameterRefs

*Container Name* EthTrcvDemEventParameterRefs

0..1

of the ECUC partitions referenced by EthTrcvEcucPartitionRef.⌋ ()

communication channel shall all reference the same ECUC partition.⌋ ()

specific error references.

*Type* Symbolic name reference to [ DemEventParameter ]

EthTrcvMgmtInterface 0..1 The choice container allow to configure either the EthTrcv

The ECUC partitions referenced by EthTrcvConfigEcucPartitionRef shall be a subset

EthTrcvConfig, EthCtrlConfig and EthSwtConfig (if existent in configuration) of one

If EthTrcvEcucPartitionRef references one or more ECUC partitions, EthTrcvConfigEcucPartitionRef shall have a multiplicity of one and reference one of

s

61 of 71 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Description* Reference to the DemEventParameter which shall be issued when the error "Transceiver access failed" has occurred.

This container includes the MII interface configuration between an Ethernet Controller and the Ethernet Transceiver. If this container is configured the EthTrcv shall call Eth\_WriteMii / Eth\_ReadMii API to access the hardware ethernet tranceiver.

This container includes the Switch interface configuration between an Ethernet Switch and an Ethernet Transceiver. If

EthSwt\_WriteTrcvRegister / EthSwt\_WriteTrcvRegister API to

this container is configured the EthTrcv shall call

This container includes the MII interface configuration between an Ethernet Controller and the Ethernet Transceiver. If this container is configured the EthTrcv shall call Eth\_WriteMii / Eth\_ReadMii API to access the hardware

access the hardware ethernet transceiver.

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Description* The choice container allow to configure either the EthTrcv is accessed by a

*Pre-compile time* X All Variants

MII interface or Switch interface.

*Link time* -- *Post-build time* --

*Scope / Dependency* scope: local

*Parent Container* EthTrcvConfig

*SWS Item* **ECUC\_EthTrcv\_00036 :**  *Choice container Name* EthTrcvMgmtInterface

*Container Name Multiplicity Scope / Dependency* 

<span id="page-61-0"></span>**10.1.5 EthTrcvMgmtInterface**

*Multiplicity* false

EthTrcvMiiInterface 0..1

EthTrcvSwitchInterface 0..1

<span id="page-61-1"></span>**10.1.6 EthTrcvMiiInterface**

*Multiplicity* false

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 1

*Range* 0 .. 255

*Description* 

*Class* 

*Post-Build Variant* 

*SWS Item* **ECUC\_EthTrcv\_00037 :**  *Container Name* EthTrcvMiiInterface *Parent Container* EthTrcvMgmtInterface

*SWS Item* **ECUC\_EthTrcv\_00014 :** 

*Type* EcucIntegerParamDef

*Name* EthTrcvCtrlIdx *Parent Container* EthTrcvMiiInterface

ethernet tranceiver.

*Multiplicity Configuration* 

*No Included Containers* 

*Post-Build Variant* 

*Container Choices* 

*Class* 

62 of 71 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* Specifies the controller used for MII access to the transceiver

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*No Included Containers* 

*Description* 

*Class* 

*Post-Build Variant* 

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

<span id="page-62-0"></span>**10.1.7 EthTrcvSwitchInterface**

*Multiplicity* false

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 1

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_EthTrcv\_00040 :**  *Container Name* EthTrcvSwitchInterface *Parent Container* EthTrcvMgmtInterface

*SWS Item* **ECUC\_EthTrcv\_00042 :**  *Name* EthTrcvSwitchPortRef *Parent Container* EthTrcvSwitchInterface *Description* Reference to a switch port.

*SWS Item* **ECUC\_EthTrcv\_00041 :** 

*Name* EthTrcvSwitchRef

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

63 of 71 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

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

*Container Name* EthTrcvGeneral

*Parent Container* EthTrcvGeneral

*Parent Container* EthTrcv

*Multiplicity* 1

*No Included Containers* 

<span id="page-63-0"></span>**10.1.8 EthTrcvGeneral**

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

64 of 71 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

*Description* Enables / Disables EthTrcv\_GetBaudRate API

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

*SWS Item* **ECUC\_EthTrcv\_00046 :** 

*Post-Build Variant* 

*Class* 

*Scope / Dependency* scope: local

*Parent Container* EthTrcvGeneral

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthTrcv\_00052 :** 

*Type* EcucBooleanParamDef

*Name* EthTrcvGetCableDiagnosticsResultApi

65 of 71 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

*Name* EthTrcvGetPhyIdentifierApi

*Type* EcucBooleanParamDef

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

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant* false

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

66 of 71 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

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

*Multiplicity* 

*Class* 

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

67 of 71 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

*Link time* -- *Post-build time* --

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

68 of 71 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

*Description* Enables / Disables EthTrcv\_StartAutoNegotiation API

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

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

ETHTRCV\_WAKEUP\_NOT\_SUPPORTED.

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

*SWS Item* **ECUC\_EthTrcv\_00050 :** 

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

69 of 71 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

make the modules API available in this partition. The Ethernet transceiver driver will operate as an independent instance in each of the partitions.

*Name* EthTrcvEcucPartitionRef

*Type* Reference to [ EcucPartition ]

*Description* Maps the Ethernet transceiver driver to zero or multiple ECUC partitions to

*Pre-compile time* X All Variants

The module will operate as an independent instance in each of the partitions, means

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

the called API will only target the partition it is called in.⌋ ()

*Parent Container* EthTrcvGeneral

*Multiplicity* 0..\*

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: ECU

*Post-Build Variant* 

*No Included Containers* 

[SWS\_EthTrcv\_00156] ⌈

*Class* 

70 of 71 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

<span id="page-70-0"></span>**11 Not applicable requirements**

These requirements are not applicable to this specification (BSW00170).

**[SWS\_EthTrcv\_00999]** 

71 of 71 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -