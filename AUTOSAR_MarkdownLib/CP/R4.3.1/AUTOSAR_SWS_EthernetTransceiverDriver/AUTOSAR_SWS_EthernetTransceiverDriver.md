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

1 of 60 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

**Document Change History**

Transceiver Driver

**Document Title** Specification of Ethernet

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

Administration

Administration

2017-12-08 4.3.1 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 431

**Document Status** Final

**Part of Standard Release** 4.3.1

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

2 of 60 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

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

3 of 60 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

Currently, chapter [5](#page-12-0) [Dependencies to other modules](#page-12-0) does not describe the versions

of dependent modules. Thus, a version check will extend the chapter.

**Known Limitations**

6 of 60 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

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

7 of 60 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

Note: The Ethernet Transceiver Driver is specified in a way that allows for object code delivery of the code module, following the "one-fits-all" principle, i.e. the entire configuration of the Ethernet Interface can be carried out without modifying any source code. Thus, the configuration of the Ethernet Transceiver Driver can be carried out largely without detailed knowledge of the Ethernet Transceiver Driver

software.

8 of 60 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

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

9 of 60 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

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

10 of 60 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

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

11 of 60 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

AUTOSAR provides a General Specification on Basic Software modules [19] (SWS

Thus, the specification SWS BSW General shall be considered as additional and

BSW General), which is also valid for Ethernet Transceiver Driver.

<span id="page-11-0"></span>**4 Constraints and assumptions**

**4.2 Applicability to car domains**

demanding use cases, i.e. for low data rates.

<span id="page-11-2"></span>execution. The execution must not be pre-empted by itself.

The Ethernet Transceiver Driver module is only able to handle a single thread of

The [Ethernet BSW stack](#page-15-1) is intended to be used wherever high data rates are required but no hard real-time is required. Of course, it can also be used for less-

<span id="page-11-1"></span>**4.1 Limitations**

12 of 60 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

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

13 of 60 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

<span id="page-13-0"></span>**5.1 File structure**

<span id="page-13-1"></span>**5.1.1 Header file structure**

14 of 60 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

**Figure 5.1: Ethernet Transceiver Driver file structure**

SWS\_EthTrcv\_00124, SWS\_EthTrcv\_00139

SWS\_EthTrcv\_00147, SWS\_EthTrcv\_00149, SWS\_EthTrcv\_91001, SWS\_EthTrcv\_91002, SWS\_EthTrcv\_91003, SWS\_EthTrcv\_91004, SWS\_EthTrcv\_91005, SWS\_EthTrcv\_91006, SWS\_EthTrcv\_91007, SWS\_EthTrcv\_91008, SWS\_EthTrcv\_91009, SWS\_EthTrcv\_91010

SWS\_EthTrcv\_00135

SWS\_EthTrcv\_00118

<span id="page-14-0"></span>**6 Requirements traceability**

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

15 of 60 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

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

16 of 60 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

Users of the Ethernet Transceiver Driver identify transceiver resources using an

AUTOSAR CP Release 4.3.1

Software

Hardware

17 of 60 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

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

parameters can be found in chapter [10](#page-42-0) of this document.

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

found in chapter [10.](#page-42-0)

initialization (see chapter [8.3.1\)](#page-23-3). ⌋()

at runtime. ⌋()

Driver module configuration description. ⌋()

<span id="page-17-0"></span>**7.1.3 Configuration description**

variables. ⌋()

values. ⌋()

18 of 60 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

<span id="page-18-0"></span>**7.1.4 Wake-up support**

[SWS\_EthTrcv\_00110] ⌈

during Power On)

[SWS\_EthTrcv\_00111] ⌈

[SWS\_EthTrcv\_00112] ⌈

[SWS\_EthTrcv\_00146] ⌈

calling Icu\_DisableNotification. ⌋()

<span id="page-18-1"></span>wake up reason and store it. ⌋()

**7.2 Error classification**

<span id="page-18-2"></span>**7.2.1 Development Errors**

[SWS\_EthTrcv\_00017] ⌈

Invalid transceiver

not initialized

Invalid pointer in parameter list

EthTrcv module was

index

<span id="page-18-3"></span>⌋()

(ETHTRCV\_WAKEUP\_BY\_POLLING). ⌋()

The Ethernet Transceiver driver shall support wake up depending on the

Note: If the Ethernet Transceiver driver detects a wakeup it will map the wake-up reason provided by the transceiver hardware to wake-up events defined by EcuM.

- Sleeping ECU and sleeping bus -> wake up detection via EthTrcv\_Init (called

- Awake ECU and sleeping bus -> wake up detection via EthTrcv\_MainFunction

If the wake-up mode of the corresponding transceiver is ETHTRCV\_WUM\_ENABLE and transceiver is requested to low power mode (ETHTRCV\_MODE\_DOWN), the

If the wake-up mode of the corresponding transceiver is ETHTRCV\_WUM\_ENABLE and transceiver is requested to active (ETHTRCV\_MODE\_ACTIVE), the transceiver driver shall disable the corresponding ICU channel (see EthTrcvIcuChannelRef) by

The Wake up interrupt handler (if present) shall clear the interrupt and identify the

*Type or error Relevance Related error code Value* 

configuration parameter EthTrcvWakeUpSupport either not at all (ETHTRCV\_WAKEUP\_NOT\_SUPPORTED) or by Interrupt (ETHTRCV\_WAKEUP\_BY\_INTERRUPT) or by polling

The Ethernet Transceiver driver will support the following scenarios:

or Wake up interrupt handler (checked by EcuM within CheckWakeup)

transceiver driver shall enable the corresponding ICU channel (see

EthTrcvIcuChannelRef) by calling Icu\_EnableNotification. ⌋()

Development

Development

Development

error

error

error

19 of 60 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

AUTOSAR CP Release 4.3.1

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

20 of 60 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

Extended production errors are handled as events of the Diagnostic Event Manager.

Fail When access to the Ethernet Transceiver fails the module

Pass When access to the Ethernet Transceiver succeds the

shall report the extended production error with event status DEM\_EVENT\_STATUS\_PREFAILED to DEM.

module shall report the extended production error with event status DEM\_EVENT\_STATUS\_PREPASSED to

assigned externally by the configuration of the Diagnostic Event Manager, and are

The event IDs are defined in the following tables, while the actual values are

DEM.

<span id="page-20-0"></span>**8 API specification**

This chapter lists all types included from the following files:

Dem\_EventStatusType

EthTrcv\_ConfigType EthTrcv\_DuplexModeType EthTrcv\_LinkStateType EthTrcv\_ModeType

Std\_VersionInfoType

EthTrcv\_CableDiagResultType

EthTrcv\_PhyLoopbackModeType EthTrcv\_PhyTestModeType EthTrcv\_PhyTxModeType EthTrcv\_WakeupModeType

<span id="page-20-1"></span>**8.1 Imported types** 

**[SWS\_EthTrcv\_00027]** ⌈

*Module Imported Type* Dem Dem\_EventIdType

Icu Icu\_ChannelType Std\_Types Std\_ReturnType

**8.2 Type definitions**

[SWS\_EthTrcv\_00095] ⌈

[SWS\_EthTrcv\_00096] ⌈

Eth\_GeneralTypes.h. ⌋()

**[SWS\_EthTrcv\_00098]** ⌈

<span id="page-20-3"></span>**8.2.1 EthTrcv\_ConfigType**

*Type:* Structure

<span id="page-20-4"></span>**8.2.2 EthTrcv\_ModeType**

**[SWS\_EthTrcv\_00099]** ⌈

*Name:* EthTrcv\_ConfigType

*Range:* Implementation specific.

*Name:* EthTrcv\_ModeType

declarations. ⌋()

<span id="page-20-2"></span>⌋ ()

⌋ ()

EcuM EcuM\_WakeupSourceType Eth\_GeneralTypes EthTrcv\_BaudRateType

21 of 60 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

EthTrcv.h shall include Eth\_GeneralTypes.h for include of general EthTrcv type

The types specified in SWS\_EthernetTransceiverDriver shall be declared in

*Description:* Implementation specific structure of the post build configuration

established

ETHTRCV\_LINK\_STATE\_ACTIVE 0x01Physical Ethernet connection established

cable gets plugged in and the transceivers on both ends negotiated the

*Type:* Enumeration

<span id="page-21-0"></span>**8.2.3 EthTrcv\_LinkStateType**

*Type:* Enumeration

<span id="page-21-1"></span>**8.2.4 EthTrcv\_StateType**

**[SWS\_EthTrcv\_00101]** ⌈

*Type:* Enumeration

<span id="page-21-2"></span>**8.2.5 EthTrcv\_BaudRateType**

*Type:* Enumeration

<span id="page-21-3"></span>**8.2.6 EthTrcv\_DuplexModeType**

*Name:* EthTrcv\_DuplexModeType

*Name:* EthTrcv\_BaudRateType

**[SWS\_EthTrcv\_00102]** ⌈

**[SWS\_EthTrcv\_00103]** ⌈

*Type:* Enumeration

*Name:* EthTrcv\_StateType

*Name:* EthTrcv\_LinkStateType

**[SWS\_EthTrcv\_00100]** ⌈

⌋ ()

⌋ ()

⌋ ()

⌋ ()

⌋ ()

*Range:* ETHTRCV\_MODE\_DOWN 0x00 Transceiver disabled

*Description:* This type defines the transceiver modes

ETHTRCV\_MODE\_ACTIVE 0x01 Transceiver enabled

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

22 of 60 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

<span id="page-22-0"></span>**8.2.7 EthTrcv\_ WakeupModeType**

*Name:* EthTrcv\_WakeupModeType

<span id="page-22-1"></span>**8.2.8 EthTrcv\_ WakeupReasonType**

*Name:* EthTrcv\_WakeupReasonType

*Range:* ETHTRCV\_WUM\_DISABLE 0x00 Transceiver wake up disabled

*Range:* ETHTRCV\_WUR\_NONE 0x00 No wake up reason detected.

*Description:* This type defines the transceiver wake up reasons.

*Range:* ETHTRCV\_PHYTESTMODE\_NONE 0x00 normal operation

<span id="page-22-2"></span>**8.2.9 EthTrcv\_ PhyTestModeType**

*Name:* EthTrcv\_PhyTestModeType

*Description:* Describes the possible PHY test modes

*Name:* EthTrcv\_PhyLoopbackModeType

<span id="page-22-3"></span>**8.2.10EthTrcv\_ PhyLoopbackModeType**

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

ETHTRCV\_PHYTESTMODE\_5 0x05 test power spectral density (PSD) mask

supported by hardware.

**[SWS\_EthTrcv\_00113]** ⌈

**[SWS\_EthTrcv\_00114]** ⌈

*Type:* Enumeration

⌋ ()

⌋ ()

*Type:* Enumeration

23 of 60 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

*Range:* ETHTRCV\_PHYLOOPBACK\_NONE 0x00 normal operation

ETHTRCV\_PHYTESTMODE\_1 0x01 test transmitter droop ETHTRCV\_PHYTESTMODE\_2 0x02 test master timing jitter ETHTRCV\_PHYTESTMODE\_3 0x03 test slave timing jitter ETHTRCV\_PHYTESTMODE\_4 0x04 test transmitter distortion

ETHTRCV\_PHYLOOPBACK\_INTERNAL 0x01 internal loopback ETHTRCV\_PHYLOOPBACK\_EXTERNAL 0x02 external loopback ETHTRCV\_PHYLOOPBACK\_REMOTE 0x03 remote loopback

ETHTRCV\_PHYTXMODE\_TX\_OFF 0x01 transmitter disabled ETHTRCV\_PHYTXMODE\_SCRAMBLER\_OFF 0x02 scrambler disabled

*Description:* Describes the possible PHY loopback modes

*Description:* Describes the possible PHY transmit modes

*Description:* Describes the results of the cable diagnostics.

This is a list of functions provided for upper layer modules.

*Parameters (in):* CfgPtr Points to the implementation specific structure

*Range:* ETHTRCV\_CABLEDIAG\_OK 0x00 Cable diagnostic ok

ETHTRCV\_CABLEDIAG\_ERROR 0x01 Cable diagnostic failed ETHTRCV\_CABLEDIAG\_SHORT 0x02 Short circuit detected ETHTRCV\_CABLEDIAG\_OPEN 0x03 Open circuit detected

*Range:* ETHTRCV\_PHYTXMODE\_NORMAL 0x00 normal operation

⌋ (SRS\_Eth\_00117)

⌋ (SRS\_Eth\_00117)

<span id="page-23-2"></span>⌋ (SRS\_Eth\_00117)

<span id="page-23-3"></span>**8.3.1 EthTrcv\_Init**

**[SWS\_EthTrcv\_00028]** ⌈ *Service name:* EthTrcv\_Init

*Service ID[hex]:* 0x01

*Parameters (out):* None *Return value:* None

[SWS\_EthTrcv\_00029] ⌈

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

**[SWS\_EthTrcv\_91008]** ⌈

*Type:* Enumeration

**8.3 Function definitions**

*Syntax:* void EthTrcv\_Init(

None

*Description:* Initializes the Ethernet Transceiver Driver

)

**[SWS\_EthTrcv\_91006]** ⌈

<span id="page-23-0"></span>**8.2.11EthTrcv\_ PhyTxModeType**

*Type:* Enumeration

*Name:* EthTrcv\_PhyTxModeType

<span id="page-23-1"></span>**8.2.12EthTrcv\_ CableDiagResultType**

*Name:* EthTrcv\_CableDiagResultType

24 of 60 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

const EthTrcv\_ConfigType\* CfgPtr

The function shall store the access to the configuration structure for subsequent API

Configure all transceiver configuration parameters (e.g. baud rate, duplex

If the wake-up mode of the corresponding transceiver is ETHTRCV\_WUM\_ENABLE the function shall check for wake-up reasons and propagate the corresponding wake-

The function shall check the access to the Ethernet transceiver. If the check fails, the

E\_NOT\_OK, otherwise pass the production error ETHTRCV\_E\_ACCESS and return

up source (see EthTrcvWakeupMap configuration) to the EcuM by calling

function shall raise the production error ETHTRCV\_E\_ACCESS and return

calls. ⌋()

[SWS\_EthTrcv\_00035] ⌈

[SWS\_EthTrcv\_00030] ⌈

[SWS\_EthTrcv\_00115] ⌈

EcuM\_SetWakeupEvent. ⌋()

[SWS\_EthTrcv\_00040] ⌈

[SWS\_EthTrcv\_00032] ⌈

**[SWS\_EthTrcv\_00042]** ⌈

*Service ID[hex]:* 0x03

*Parameters (out):* None

[SWS\_EthTrcv\_00043] ⌈

*Parameters (in):*

*Parameters (inout):*

⌋ ()

<span id="page-24-0"></span>**8.3.2 EthTrcv\_SetTransceiverMode**

)

None

*Return value:* Std\_ReturnType E\_OK: Service accepted

*Description:* Enables / disables the indexed transceiver

*Sync/Async:* Asynchronous *Reentrancy:* Non Reentrant

*Service name:* EthTrcv\_SetTransceiverMode

E\_OK. ⌋()

mode, automatic negotiation, ...) ⌋()

The function shall change the state of the component from ETHTRCV\_STATE\_UNINIT to ETHTRCV\_STATE\_INIT. ⌋()

Caveat: The API has to be called during initialization. ⌋()

*Syntax:* Std\_ReturnType EthTrcv\_SetTransceiverMode( uint8 TrcvIdx,

EthTrcv\_ModeType CtrlMode

Transceiver Driver

The function shall:

25 of 60 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

E\_NOT\_OK: Service denied

TrcvIdx Index of the transceiver within the context of the Ethernet

ETHTRCV\_MODE\_ACTIVE: enable the transceiver

CtrlMode ETHTRCV\_MODE\_DOWN: disable the transceiver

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

The function shall check the access to the Ethernet transceiver. If the check fails, the

E\_NOT\_OK, otherwise pass the production error ETHTRCV\_E\_ACCESS and return

Caveat: The function requires previous transceiver initialization (EthTrcv\_Init). ⌋()

function shall raise the production error ETHTRCV\_E\_ACCESS and return

error ETHTRCV\_E\_INV\_TRCV\_IDX otherwise (if DET is disabled) return

(\*) Invoke the call-out <EthTrcvWakeUpCallout> function if configured.

If EthTrcv\_SetTransceiverMode() is called with parameter

send a wake-up symbol on the bus if configured.

parameter: EthTrcvSetTransceiverModeApi. ⌋()

development error shall be raised. ⌋()

<span id="page-25-0"></span>**8.3.3 EthTrcv\_GetTransceiverMode**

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

[SWS\_EthTrcv\_00047] ⌈

**[SWS\_EthTrcv\_00048]** ⌈

E\_OK. ⌋()

26 of 60 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

*Service name:* EthTrcv\_GetTransceiverMode

)

None

*Return value:* Std\_ReturnType E\_OK: success

*Description:* Obtains the state of the indexed transceiver

The function shall read the current transceiver mode. ⌋()

*Service ID[hex]:* 0x04

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

⌋ () [SWS\_EthTrcv\_00049] ⌈

[SWS\_EthTrcv\_00050] ⌈

[SWS\_EthTrcv\_00051] ⌈

[SWS\_EthTrcv\_00052] ⌈

return E\_NOT\_OK. ⌋()

[SWS\_EthTrcv\_00053] ⌈

[SWS\_EthTrcv\_00054] ⌈

**[SWS\_EthTrcv\_00119]** ⌈

parameter: EthTrcvGetTransceiverModeApi. ⌋()

<span id="page-26-0"></span>**8.3.4 EthTrcv\_ SetTransceiverWakeupMode**

*Service name:* EthTrcv\_SetTransceiverWakeupMode

uint8 TrcvIdx,

E\_NOT\_OK. ⌋()

E\_NOT\_OK. ⌋()

*Syntax:* Std\_ReturnType EthTrcv\_GetTransceiverMode( uint8 TrcvIdx,

EthTrcv\_ModeType\* TrcvModePtr

*Parameters (in):* TrcvIdx Index of the transceiver within the context of the Ethernet Transceiver Driver

*Parameters (out):* TrcvModePtr ETHTRCV\_MODE\_DOWN: the transceiver is disabled

If development error detection is enabled: the function shall check that the service EthTrcv\_Init was previously called. If the check fails, the function shall raise the development error ETHTRCV\_E\_UNINIT otherwise (if DET is disabled) return

If development error detection is enabled: the function shall check the parameter TrcvIdx for being valid. If the check fails, the function shall raise the development

If development error detection is enabled: the function shall check the parameter

The function shall be pre compile time configurable On/Off by the configuration

Caveat: The function requires previous transceiver initialization (EthTrcv\_Init). ⌋()

*Syntax:* Std\_ReturnType EthTrcv\_SetTransceiverWakeupMode(

development error ETHTRCV\_E\_PARAM\_POINTER otherwise (if DET is disabled)

error ETHTRCV\_E\_INV\_TRCV\_IDX otherwise (if DET is disabled) return

TrcvModePtr for being valid. If the check fails, the function shall raise the

ETHTRCV\_MODE\_ACTIVE: the transceiver is enable

E\_NOT\_OK: transceiver could not be initialized

27 of 60 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

EthTrcv\_WakeupModeType TrcvWakeupMode

TrcvIdx Index of the transceiver within the context of the Ethernet

TrcvWakeupMode ETHTRCV\_WUM\_DISABLE: disable transceiver wake up

Std\_ReturnType E\_OK: transceiver wake up mode has been changed.

*Description:* Enables / disables the wake-up mode or clear the wake-up reason of the indexed

ETHTRCV\_WUM\_DISABLE or ETHTRCV\_WUM\_ENABLE it shall put the indexed

EthTrcv\_SetTransceiverWakeupMode() shall check that the service EthTrcv\_Init was previously called. If the check fails, the function shall raise the development error

EthTrcv\_SetTransceiverWakeupMode() shall check the parameter TrcvIdx for being

ETHTRCV\_E\_INV\_TRCV\_IDX otherwise (if DET is disabled) return E\_NOT\_OK. ⌋()

The function EthTrcv\_SetTransceiverWakeupMode() shall be only available if

ETHTRCV\_WUM\_CLEAR it shall clear stored wakeup events on the indexed

ETHTRCV\_E\_UNINIT otherwise (if DET is disabled) return E\_NOT\_OK. ⌋()

valid. If the check fails, the function shall raise the development error

ETHTRCV\_WAKEUP\_NOT\_SUPPORTED). ⌋ (SRS\_Eth\_00106)

or the wake-up reason could not be cleared.

ETHTRCV\_WUM\_ENABLE: enable transceiver wake up ETHTRCV\_WUM\_CLEAR: clears transceiver wake up reason

E\_NOT\_OK: transceiver wake up mode could not be changed

Transceiver Driver

)

None

transceiver

transceiver in the specified wake up mode. ⌋()

If function EthTrcv\_SetTransceiverWakeupMode() is called with

If function EthTrcv\_SetTransceiverWakeupMode() is called with

If development error detection is enabled: The function

If development error detection is enabled: The function

EthTrcvWakeUpSupport is not disabled (set to

and no development error shall be raised. ⌋()

transceiver initialization (EthTrcv\_Init). ⌋()

*Service ID[hex]:* 0x0d

*Parameters (out):* None

[SWS\_EthTrcv\_00120] ⌈

[SWS\_EthTrcv\_00121] ⌈

[SWS\_EthTrcv\_00122] ⌈

[SWS\_EthTrcv\_00123] ⌈

[SWS\_EthTrcv\_00124] ⌈

[SWS\_EthTrcv\_00125] ⌈

[SWS\_EthTrcv\_00126] ⌈

transceiver. ⌋()

*Parameters (in):*

*Parameters (inout):*

*Return value:*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

28 of 60 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

Caveat: The function EthTrcv\_SetTransceiverWakeupMode() requires previous

If the transceiver is already in the requested wake-up mode, E\_OK shall be returned

ETHTRCV\_WUM\_ENABLE: transceiver wake up is enabled

E\_NOT\_OK: transceiver wake up mode could not be

<span id="page-28-0"></span>**8.3.5 EthTrcv\_GetTransceiverWakeupMode**

*Service name:* EthTrcv\_GetTransceiverWakeupMode

uint8 TrcvIdx,

Std\_ReturnType E\_OK: success

*Description:* Returns the wake up mode of the indexed transceiver

If development error detection is enabled: The function

If development error detection is enabled: The function

If development error detection is enabled: The function

EthTrcvGetTransceiverWakeupModeApi is set to TRUE. ⌋()

*Syntax:* Std\_ReturnType EthTrcv\_GetTransceiverWakeupMode(

EthTrcv\_WakeupModeType\* TrcvWakeupModePtr

*Parameters (in):* TrcvIdx Index of the transceiver within the context of the Ethernet Transceiver Driver

*Parameters (out):* TrcvWakeupModePtr ETHTRCV\_WUM\_DISABLE: transceiver wake up is disabled

EthTrcv\_GetTransceiverWakeupMode() shall check that the service EthTrcv\_Init was previously called. If the check fails, the function shall raise the development error

EthTrcv\_GetTransceiverWakeupMode() shall check the parameter TrcvIdx for being

ETHTRCV\_E\_INV\_TRCV\_IDX otherwise (if DET is disabled) return E\_NOT\_OK. ⌋()

TrcvWakeupModePtr for being valid. If the check fails, the function shall raise the development error ETHTRCV\_E\_PARAM\_POINTER otherwise (if DET is disabled)

The function EthTrcv\_GetTransceiverWakeupMode() shall be only available if

Caveat: The function EthTrcv\_GetTransceiverWakeupMode() requires previous

obtained

The function EthTrcv\_GetTransceiverWakeupMode() shall read the current transceiver wake up mode and provide it into TrcvWakeupModePtr. ⌋()

ETHTRCV\_E\_UNINIT otherwise (if DET is disabled) return E\_NOT\_OK. ⌋()

valid. If the check fails, the function shall raise the development error

EthTrcv\_GetTransceiverWakeupMode() shall check the parameter

**[SWS\_EthTrcv\_00127]** ⌈

*Service ID[hex]:* 0x0e

[SWS\_EthTrcv\_00128] ⌈

[SWS\_EthTrcv\_00129] ⌈

[SWS\_EthTrcv\_00130] ⌈

[SWS\_EthTrcv\_00131] ⌈

return E\_NOT\_OK. ⌋()

[SWS\_EthTrcv\_00132] ⌈

[SWS\_EthTrcv\_00133] ⌈

transceiver initialization (EthTrcv\_Init). ⌋()

*Parameters (inout):*

*Return value:*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

)

None

29 of 60 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

E\_NOT\_OK: The function could not be successfully executed

<span id="page-29-0"></span>**8.3.6 EthTrcv\_CheckWakeup**

*Service name:* EthTrcv\_CheckWakeup

)

None

*Syntax:* Std\_ReturnType EthTrcv\_CheckWakeup( uint8 TrcvIdx

*Parameters (in):* TrcvIdx Index of the transceiver within the context of the Ethernet Transceiver Driver

*Return value:* Std\_ReturnType E\_OK: The function has been successfully executed

If the wake-up mode of the corresponding transceiver is ETHTRCV\_WUM\_ENABLE the function EthTrcv\_CheckWakeup() shall check if a wake up has been detected and if yes propagate the corresponding wake up source (see EthTrcvWakeupMap configuration) to the EcuM by calling EcuM\_SetWakeupEvent. ⌋(SRS\_Eth\_00107)

ETHTRCV\_WUM\_ENABLE, the function EthTrcv\_CheckWakeup() shall return

If development error detection is enabled: The function EthTrcv\_CheckWakeup() shall check that the service EthTrcv\_Init was previously called. If the check fails, the function shall raise the development error ETHTRCV\_E\_UNINIT otherwise (if DET is

If development error detection is enabled: The function EthTrcv\_CheckWakeup() shall check the parameter TrcvIdx for being valid. If the check fails, the function shall raise the development error ETHTRCV\_E\_INV\_TRCV\_IDX otherwise (if DET is

*Description:* Service is called by EthIf in case a wake-up interrupt is detected.

If the wake-up mode of the corresponding transceiver is not

The function EthTrcv\_CheckWakeup() shall be only available if

ETHTRCV\_WAKEUP\_NOT\_SUPPORTED. ⌋(SRS\_Eth\_00106)

EthTrcvWakeUpSupport is something else than

**[SWS\_EthTrcv\_00134]** ⌈

*Service ID[hex]:* 0x0f

*Parameters (out):* None

[SWS\_EthTrcv\_00135] ⌈

[SWS\_EthTrcv\_00136] ⌈

[SWS\_EthTrcv\_00137] ⌈

[SWS\_EthTrcv\_00138] ⌈

[SWS\_EthTrcv\_00139] ⌈

[SWS\_EthTrcv\_00140] ⌈

initialization (EthTrcv\_Init). ⌋()

disabled) return E\_NOT\_OK. ⌋()

disabled) return E\_NOT\_OK. ⌋()

*Parameters (inout):*

⌋ ()

E\_OK. ⌋()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

30 of 60 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

Caveat: The function EthTrcv\_CheckWakeup() requires previous transceiver

<span id="page-30-0"></span>**8.3.7 EthTrcv\_StartAutoNegotiation**

)

None

*Return value:* Std\_ReturnType E\_OK: success

transceiver

parameter: EthTrcvStartAutoNegotiationApi. ⌋()

*Service name:* EthTrcv\_StartAutoNegotiation

*Syntax:* Std\_ReturnType EthTrcv\_StartAutoNegotiation(

*Parameters (in):* TrcvIdx Index of the transceiver within the context of the Ethernet Transceiver Driver

*Description:* Restarts the negotiation of the transmission parameters used by the indexed

The function shall restart the automatic negotiation of the transmission parameters

If development error detection is enabled: the function shall check that the service EthTrcv\_Init was previously called. If the check fails, the function shall raise the development error ETHTRCV\_E\_UNINIT otherwise (if DET is disabled) return

If development error detection is enabled: the function shall check the parameter TrcvIdx for being valid. If the check fails, the function shall raise the development

The function shall be pre compile time configurable On/Off by the configuration

Caveat: The function requires previous transceiver initialization (EthTrcv\_Init). ⌋()

Caveat: The function is not required or called by an upper layer BSW software

error ETHTRCV\_E\_INV\_TRCV\_IDX otherwise (if DET is disabled) return

E\_NOT\_OK: transceiver could not be initialized

uint8 TrcvIdx

**[SWS\_EthTrcv\_00055]** ⌈

*Service ID[hex]:* 0x05

*Parameters (out):* None

⌋ () [SWS\_EthTrcv\_00056] ⌈

[SWS\_EthTrcv\_00057] ⌈

[SWS\_EthTrcv\_00058] ⌈

[SWS\_EthTrcv\_00059] ⌈

[SWS\_EthTrcv\_00060] ⌈

[SWS\_EthTrcv\_00088] ⌈

<span id="page-30-1"></span>**8.3.8 EthTrcv\_GetLinkState**

*Service name:* EthTrcv\_GetLinkState

**[SWS\_EthTrcv\_00061]** ⌈

component. ⌋()

E\_NOT\_OK. ⌋()

E\_NOT\_OK. ⌋()

used by the indexed transceiver. ⌋()

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

31 of 60 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

ETHTRCV\_LINK\_STATE\_ACTIVE: transceiver is connected

E\_NOT\_OK: transceiver could not be initialized

*Syntax:* Std\_ReturnType EthTrcv\_GetLinkState( uint8 TrcvIdx,

)

None

*Return value:* Std\_ReturnType E\_OK: success

*Description:* Obtains the link state of the indexed transceiver

The function shall read the current transceiver link state. ⌋()

*Service ID[hex]:* 0x06

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

⌋ () [SWS\_EthTrcv\_00062] ⌈

[SWS\_EthTrcv\_00063] ⌈

[SWS\_EthTrcv\_00064] ⌈

[SWS\_EthTrcv\_00065] ⌈

return E\_NOT\_OK. ⌋()

[SWS\_EthTrcv\_00066] ⌈

[SWS\_EthTrcv\_00067] ⌈

**[SWS\_EthTrcv\_00068]** ⌈

<span id="page-31-0"></span>**8.3.9 EthTrcv\_GetBaudRate**

*Service name:* EthTrcv\_GetBaudRate

)

*Syntax:* Std\_ReturnType EthTrcv\_GetBaudRate( uint8 TrcvIdx,

parameter: EthTrcvGetLinkStateApi. ⌋()

E\_NOT\_OK. ⌋()

E\_NOT\_OK. ⌋()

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

32 of 60 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

EthTrcv\_BaudRateType\* BaudRatePtr

*Service ID[hex]:* 0x07

*Parameters (inout):*

*Parameters (out):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

⌋ () [SWS\_EthTrcv\_00069] ⌈

[SWS\_EthTrcv\_00070] ⌈

[SWS\_EthTrcv\_00071] ⌈

[SWS\_EthTrcv\_00072] ⌈

return E\_NOT\_OK. ⌋()

[SWS\_EthTrcv\_00073] ⌈

[SWS\_EthTrcv\_00074] ⌈

[SWS\_EthTrcv\_00089] ⌈

**[SWS\_EthTrcv\_00075]** ⌈

<span id="page-32-0"></span>**8.3.10EthTrcv\_GetDuplexMode**

*Service name:* EthTrcv\_GetDuplexMode

*Syntax:* Std\_ReturnType EthTrcv\_GetDuplexMode( uint8 TrcvIdx,

component. ⌋()

parameter: EthTrcvGetBaudRateApi. ⌋()

E\_NOT\_OK. ⌋()

E\_NOT\_OK. ⌋()

None

*Return value:* Std\_ReturnType E\_OK: success

*Description:* Obtains the baud rate of the indexed transceiver

The function shall read the current transceiver baud rate. ⌋()

*Parameters (in):* TrcvIdx Index of the transceiver within the context of the Ethernet Transceiver Driver

If development error detection is enabled: the function shall check that the service EthTrcv\_Init was previously called. If the check fails, the function shall raise the development error ETHTRCV\_E\_UNINIT otherwise (if DET is disabled) return

If development error detection is enabled: the function shall check the parameter TrcvIdx for being valid. If the check fails, the function shall raise the development

If development error detection is enabled: the function shall check the parameter

The function shall be pre compile time configurable On/Off by the configuration

Caveat: The function requires previous transceiver initialization (EthTrcv\_Init). ⌋()

Caveat: The function is not required or called by an upper layer BSW software

development error ETHTRCV\_E\_PARAM\_POINTER otherwise (if DET is disabled)

error ETHTRCV\_E\_INV\_TRCV\_IDX otherwise (if DET is disabled) return

BaudRatePtr for being valid. If the check fails, the function shall raise the

BaudRatePtr ETHTRCV\_BAUD\_RATE\_10MBIT: 10MBit connection

ETHTRCV\_BAUD\_RATE\_100MBIT: 100MBit connection ETHTRCV\_BAUD\_RATE\_1000MBIT: 1000MBit connection

E\_NOT\_OK: transceiver could not be initialized

33 of 60 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

ETHTRCV\_DUPLEX\_MODE\_FULL: full duplex connection

E\_NOT\_OK: transceiver could not be initialized

EthTrcv\_DuplexModeType\* DuplexModePtr

*Parameters (in):* TrcvIdx Index of the transceiver within the context of the Ethernet Transceiver Driver

*Parameters (out):* DuplexModePtr ETHTRCV\_DUPLEX\_MODE\_HALF: half duplex connections

If development error detection is enabled: the function shall check that the service EthTrcv\_Init was previously called. If the check fails, the function shall raise the development error ETHTRCV\_E\_UNINIT otherwise (if DET is disabled) return

If development error detection is enabled: the function shall check the parameter TrcvIdx for being valid. If the check fails, the function shall raise the development

If development error detection is enabled: the function shall check the parameter DuplexModePtr for being valid. If the check fails, the function shall raise the

The function shall be pre compile time configurable On/Off by the configuration

Caveat: The function requires previous transceiver initialization (EthTrcv\_Init). ⌋()

Caveat: The function is not required or called by an upper layer BSW software

development error ETHTRCV\_E\_PARAM\_POINTER otherwise (if DET is disabled)

error ETHTRCV\_E\_INV\_TRCV\_IDX otherwise (if DET is disabled) return

)

None

*Return value:* Std\_ReturnType E\_OK: success

*Description:* Obtains the duplex mode of the indexed transceiver

The function shall read the current transceiver duplex mode. ⌋()

*Service ID[hex]:* 0x08

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

⌋ () [SWS\_EthTrcv\_00076] ⌈

[SWS\_EthTrcv\_00077] ⌈

[SWS\_EthTrcv\_00078] ⌈

[SWS\_EthTrcv\_00079] ⌈

return E\_NOT\_OK. ⌋()

[SWS\_EthTrcv\_00080] ⌈

[SWS\_EthTrcv\_00081] ⌈

[SWS\_EthTrcv\_00090] ⌈

**[SWS\_EthTrcv\_91003]** ⌈

<span id="page-33-0"></span>**8.3.11EthTrcv\_SetPhyTestMode**

*Service name:* EthTrcv\_SetPhyTestMode

*Syntax:* Std\_ReturnType EthTrcv\_SetPhyTestMode(

component. ⌋()

parameter: EthTrcvGetDuplexModeApi. ⌋()

E\_NOT\_OK. ⌋()

E\_NOT\_OK. ⌋()

34 of 60 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

uint8 TrcvIdx,

)

None

*Description:* Activates a given test mode.

<span id="page-34-0"></span>**8.3.12EthTrcv\_SetPhyLoopbackMode**

)

None

<span id="page-34-1"></span>**8.3.13EthTrcv\_GetPhySignalQuality**

*Description:* Activates a given loopback mode.

If development error detection is enabled: the function

ETHTRCV\_E\_NOT\_SUPPORTED.⌋ ( SRS\_Eth\_00117)

*Service name:* EthTrcv\_SetPhyLoopbackMode

fails, the function shall raise the development error ETHTRCV\_E\_NOT\_SUPPORTED.⌋ (SRS\_Eth\_00117)

*Service ID[hex]:* 0x11

*Parameters (out):* None

⌋ (SRS\_Eth\_00117)

[SWS\_EthTrcv\_00147]⌈

**[SWS\_EthTrcv\_91005]** ⌈

*Service ID[hex]:* 0x12

*Parameters (out):* None

⌋ (SRS\_Eth\_00117)

[SWS\_EthTrcv\_00149]⌈

**[SWS\_EthTrcv\_91001]** ⌈

*Parameters (in):*

*Parameters (inout):*

*Sync/Async:* Synchronous

*Parameters (in):*

*Parameters (inout):*

*Sync/Async:* Synchronous

EthTrcv\_PhyTestModeType Mode

*Reentrancy:* Reentrant for different TrcvIdx. Non reentrant for the same TrcvIdx.

Mode Test mode to be activated

*Return value:* Std\_ReturnType E\_OK: The request has been accepted

*Syntax:* Std\_ReturnType EthTrcv\_SetPhyLoopbackMode( uint8 TrcvIdx,

*Return value:* Std\_ReturnType E\_OK: The request has been accepted

Transceiver Driver

If development error detection is enabled: the function EthTrcv\_SetPhyTestMode shall check the parameter Mode for being supported by the hardware. If the check

EthTrcv\_PhyLoopbackModeType Mode

TrcvIdx Index of the transceiver within the context of the Ethernet

E\_NOT\_OK: The request has not been accepted.

*Reentrancy:* Reentrant for different TrcvIdx. Non reentrant for the same TrcvIdx.

Transceiver Driver Mode Loopback mode to be activated

TrcvIdx Index of the transceiver within the context of the Ethernet

E\_NOT\_OK: The request has not been accepted.

35 of 60 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

EthTrcv\_SetPhyLoopbackMode shall check the parameter Mode for being supported by the hardware. If the check fails, the function shall raise the development error

*Service name:* EthTrcv\_GetPhySignalQuality

)

None

*Service ID[hex]:* 0x10

⌋ (SRS\_Eth\_00117)

**[SWS\_EthTrcv\_91007]** ⌈

*Service ID[hex]:* 0x13

*Parameters (out):* None

⌋ (SRS\_Eth\_00117) [SWS\_EthTrcv\_00148]⌈

**[SWS\_EthTrcv\_91009]** ⌈

*Service ID[hex]:* 0x14

*Sync/Async:* Synchronous

*Parameters (in):*

*Parameters (inout):*

*Sync/Async:* Synchronous

<span id="page-35-0"></span>**8.3.14EthTrcv\_SetPhyTxMode**

*Service name:* EthTrcv\_SetPhyTxMode

)

None

*Description:* Activates a given transmission mode.

<span id="page-35-1"></span>**8.3.15EthTrcv\_GetCableDiagnosticsResult**

)

*Service name:* EthTrcv\_GetCableDiagnosticsResult

uint8 TrcvIdx,

*Parameters (inout):*

*Sync/Async:* Synchronous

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

36 of 60 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

EthTrcv\_CableDiagResultType\* ResultPtr

*Syntax:* Std\_ReturnType EthTrcv\_GetCableDiagnosticsResult(

*Reentrancy:* Reentrant for different TrcvIdx. Non reentrant for the same TrcvIdx.

If development error detection is enabled: the function EthTrcv\_SetPhyTxMode shall check the parameter Mode for being supported by the hardware. If the check fails, the function shall raise the development error ETHTRCV\_E\_NOT\_SUPPORTED.⌋ ()

*Parameters (in):* TrcvIdx Index of the transceiver within the context of the Ethernet Transceiver Driver

stored *Return value:* Std\_ReturnType E\_OK: The request has been accepted

*Description:* Retrieves the cable diagnostics result of a given transceiver.

*Syntax:* Std\_ReturnType EthTrcv\_GetPhyIdentifier( uint8 TrcvIdx,

> uint32\* OrgUniqueIdPtr, uint8\* ModelNrPtr, uint8\* RevisionNrPtr

*Reentrancy:* Reentrant for different TrcvIdx. Non reentrant for the same TrcvIdx.

*Parameters (in):* TrcvIdx Index of the transceiver within the context of the Ethernet Transceiver Driver

shall be stored.

stored.

*Return value:* Std\_ReturnType E\_OK: The request has been accepted

2015 chapter 22.2.4.3.1 PHY Identifer.

*Parameters (out):* VersionInfoPtr Version information of this module

Identifier shall be stored.

*Description:* Obtains the PHY identifier of the Ethernet Transceiver according to IEEE 802.3-

Std\_VersionInfoType\* VersionInfoPtr

OrgUniqueIdPtr Pointer to the memory where the Organizationally Unique

RevisionNrPtr Pointer to the memory where the Revision Number shall be

ModelNrPtr Pointer to the memory where the Manufacturer's Model Number

E\_NOT\_OK: The request has not been accepted

*Parameters (out):* ResultPtr Pointer to the location where the cable diagnostics result shall be

E\_NOT\_OK: The request has not been accepted

*Parameters (inout):*

⌋ (SRS\_Eth\_00117)

**[SWS\_EthTrcv\_91010]** ⌈

*Service ID[hex]:* 0x15

*Parameters (inout):*

*Parameters (out):*

⌋ (SRS\_Eth\_00117)

<span id="page-36-1"></span>**8.3.17EthTrcv\_GetVersionInfo**

*Service name:* EthTrcv\_GetVersionInfo

)

None

*Syntax:* void EthTrcv\_GetVersionInfo(

**[SWS\_EthTrcv\_00082]** ⌈

*Service ID[hex]:* 0x0b

*Return value:* None

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant *Parameters (in):* None

*Sync/Async:* Synchronous

None

<span id="page-36-0"></span>**8.3.16EthTrcv\_GetPhyIdentifier**

*Service name:* EthTrcv\_GetPhyIdentifier

)

None

37 of 60 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

*Description:* Returns the version information of this module

<span id="page-37-0"></span>development error ETHTRCV\_E\_PARAM\_POINTER. ⌋()

If development error detection is enabled: the function shall check the parameter

VersionInfoPtr for being valid. If the check fails, the function shall raise the

⌋ ()

[SWS\_EthTrcv\_00093] ⌈

**[SWS\_EthTrcv\_00108]** ⌈

*Service ID[hex]:* 0x09

*Parameters (out):* None *Return value:* None

**[SWS\_EthTrcv\_00109]** ⌈

*Service ID[hex]:* 0x0a

*Parameters (out):* None

*Parameters (in):*

*Parameters (inout):*

*Sync/Async:* Synchronous

*Parameters (in):*

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous

**8.4 Callback notifications**

<span id="page-37-1"></span>**8.4.1 EthTrcv\_ReadMiiIndication**

*Service name:* EthTrcv\_ReadMiiIndication

)

None

<span id="page-37-2"></span>**8.4.2 EthTrcv\_WriteMiiIndication**

*Service name:* EthTrcv\_WriteMiiIndication

)

None

*Syntax:* void EthTrcv\_WriteMiiIndication( uint8 CtrlIdx, uint8 TrcvIdx, uint8 RegIdx

*Reentrancy:* Non Reentrant for the same CtrlIdx, reentrant for different

TrcvIdx Index of the transceiver on the MII

RegIdx Index of the transceiver register on the MII

*Syntax:* void EthTrcv\_ReadMiiIndication(

uint8 CtrlIdx, uint8 TrcvIdx, uint8 RegIdx, uint8 RegVal

*Reentrancy:* Non Reentrant for the same CtrlIdx, reentrant for different

TrcvIdx Index of the transceiver on the MII

RegIdx Index of the transceiver register on the MII RegVal Value contained in the indexed register

*Description:* Called when information has been read out via MII interface. Triggered by

CtrlIdx Index of the controller within the context of the Ethernet Driver

previous Eth\_ReadMii call. Can directly be called within Eth\_ReadMii.

CtrlIdx Index of the controller within the context of the Ethernet Driver

38 of 60 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

*Description:* Called when information has been written via MII interface. Triggered by previous Eth\_WriteMii call. Can directly be called within Eth\_WriteMii.

<span id="page-38-1"></span>The Ethernet Transceiver Driver does not provide any interrupt service routines.

*Return value:* None

**8.5 Interrupt service routines**

**8.6 Scheduled functions**

<span id="page-38-2"></span>**8.6.1 EthTrcv\_MainFunction**

*Service name:* EthTrcv\_MainFunction

)

*Syntax:* void EthTrcv\_MainFunction( void

wakeup events if EthTrcvWakeUpSupport is set to

ETHTRCV\_WAKEUP\_BY\_POLLING. ⌋()

*Description:* Used for polling state changes and wakeup reasons. Calls

EthIf\_TrcvModeIndication when the transceiver mode changed. Stores wakeup events if EthTrcvWakeUpSupport is set to ETHTRCV\_WAKEUP\_BY\_POLLING.

Used for polling state changes. Calls EthIf\_TrcvModeIndication when the transceiver

The function EthTrcv\_MainFunction() shall check for wake up reasons and shall store

If development error detection is enabled: The function EthTrcv\_MainFunction() shall

check that the service EthTrcv\_Init was previously called. If the check fails, the

This chapter defines all interfaces required to fulfill the core functionality of the

<span id="page-38-3"></span>function shall raise the development error ETHTRCV\_E\_UNINIT. ⌋()

This chapter lists all interfaces required from other modules.

**[SWS\_EthTrcv\_00106]** ⌈

*Service ID[hex]:* 0x0c

mode changed. ⌋()

[SWS\_EthTrcv\_00141] ⌈

[SWS\_EthTrcv\_00142] ⌈

**8.7 Expected Interfaces**

<span id="page-38-4"></span>**8.7.1 Mandatory Interfaces**

**[SWS\_EthTrcv\_00085]** ⌈

*API function Description*

module.

⌋ () [SWS\_EthTrcv\_00107] ⌈

<span id="page-38-0"></span>⌋ ()

39 of 60 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

Dem\_SetEventStatus Called by SW-Cs or BSW modules to report monitor status information

to the Dem. BSW modules calling Dem\_SetEventStatus can safely

function is triggered by previous call of EthTrcv\_SetTransceiverMode it

ignore the return value.

SchM\_Exit\_EthTrcv Invokes the SchM\_Exit function to exit an exclusive area.

area.

Det\_ReportError Service to report development errors.

receiver

⌋ ()

module.

⌋ ()

<span id="page-39-0"></span>**8.7.2 Optional Interfaces**

**[SWS\_EthTrcv\_00086]** ⌈

*API function Description*

<span id="page-39-1"></span>**8.7.3 Configurable interfaces**

*Service name:* <EthTrcvWakeUpCallout>

)

*Reentrancy:* Non Reentrant Dont care

None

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

EcuM\_SetWakeupEvent Sets the wakeup event. Eth\_ReadMii Reads a transceiver register

EthIf\_TrcvModeIndication Called asynchronously when a mode change has been read out. If the

SchM\_Enter\_EthTrcv Invokes the SchM\_Enter function to enter a module local exclusive

This chapter defines all interfaces required to fulfill an optional functionality of the

Eth\_WriteMii Configures a transceiver register or triggers a function offered by the

This chapter lists all interfaces with configurable target functions. The target function

EthSwt\_ReadTrcvRegister Generic API for reading the content of a transceiver register EthSwt\_WriteTrcvRegister Generic API for writing the content of a transceiver register

Icu\_EnableNotification This function enables the notification on the given channel.

Icu\_DisableNotification This function disables the notification of a channel.

is usually a callback function. The function names are configurable.

can directly be called within the trigger function.

40 of 60 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

The callback function shall be configurable by the configuration parameter:

*Description:* Indicates an wake-up request for the specified Ethernet Transceiver. Can be used to trigger integrator code that initiates a remote wake-up.

41 of 60 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

The usage of the Ethernet Transceiver Driver is depicted in the sequence diagrams

<span id="page-41-0"></span>**9 Sequence diagrams**

of the Ethernet Interface.

42 of 60 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

<span id="page-42-0"></span>**10 Configuration specification**

comprehension.

Driver.

Ethernet Transceiver Driver.

In general, this chapter defines configuration parameters and their clustering into

fundamentals. It also specifies a template (table) you shall use for the parameter specification. We intend to leave Chapter 10.1 in the specification to guarantee

Chapter 10.2 specifies the structure (containers) and the parameters of the module

Chapter 10.3 specifies published information of the module Ethernet Transceiver

containers. In order to support the specification Chapter 10.1 describes

43 of 60 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

<span id="page-43-0"></span>**10.1 Containers and configuration parameters**

+parameter

+parameter

+parameter

+parameter

+parameter

**Figure 10.1: Ethernet Transceiver Driver configuration structure**

+parameter

EthTrcv :EcucModuleDef

lowerMultiplicity = 0 upperMultiplicity = \*

EthTrcvGeneral : EcucParamConfContainerDef

+container

meanings of the parameters describe Chapters [7](#page-15-0) and Chapter [10.](#page-18-3)

The following chapters summarize all configuration parameters. The detailed

EthTrcvMaxTrcvsSupported : EcucIntegerParamDef

defaultValue = 1 max = 255 min = 0

EthTrcvVersionInfoApi : EcucBooleanParamDef

EthTrcvSetTransceiverModeApi : EcucBooleanParamDef

+parameter

+parameter

+parameter

+parameter

+parameter

EthTrcvStartAutoNegotiationApi : EcucBooleanParamDef

EthTrcvGetBaudRateApi : EcucBooleanParamDef

EthTrcvIndex : EcucIntegerParamDef

> min = 0 max = 255

44 of 60 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

AUTOSAR CP Release 4.3.1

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

45 of 60 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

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

<span id="page-45-1"></span>**10.1.2 EthTrcvConfigSet**

*Configuration Parameters* 

*Included Containers* 

<span id="page-45-2"></span>**10.1.3 EthTrcvConfig**

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

<span id="page-45-0"></span>**10.1.1 EthTrcv**

*Included Containers* 

46 of 60 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

*Description* Specifies if Auto-Negotiation is enabled (TRUE) or disabled (FALSE) for determination of the Ethernet transceiver speed.

> *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Specifies the connection negotiation of the Ethernet transceiver link.

*Multiplicity* 1

*Post-Build Variant Value* true

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_EthTrcv\_00014 :** 

*Type* EcucIntegerParamDef

*Name* EthTrcvCtrlIdx *Parent Container* EthTrcvConfig

*Multiplicity* 1

*Multiplicity* 1

*Post-Build Variant Value* true

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_EthTrcv\_00023 :**  *Name* EthTrcvDuplexMode *Parent Container* EthTrcvConfig

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_EthTrcv\_00013 :** 

*Name* EthTrcvIdx *Parent Container* EthTrcvConfig

*Multiplicity* 1

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* false

*Range* TRCV\_CONN\_NEG\_AUTO Automatic Negotiation TRCV\_CONN\_NEG\_MASTER Master TRCV\_CONN\_NEG\_SLAVE Slave

*Description* Specifies the controller used for MII access to the transceiver

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Specifies the duplex mode of the Ethernet transceiver link if Auto-Negotiation is disabled. This parameter is ignored if Auto-Negotiation is enabled.

ETHTRCV\_DUPLEX\_MODE\_HALF Half duplex.

*Range* ETHTRCV\_DUPLEX\_MODE\_FULL Full duplex.

dependency: EthTrcvAutoNegotiationEnabled

*Description* Specifies the instance ID of the configured transceiver.

*Value Configuration Class Pre-compile time* X All Variants

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

> *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

47 of 60 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Link time* -- *Post-build time* --

*Scope / Dependency* scope: ECU

*Parent Container* EthTrcvConfig

*Multiplicity* 0..1

*Post-Build Variant Multiplicity* 

*Post-Build* 

*Multiplicity Configuration* 

*Configuration* 

*Class* 

*Value* 

*Class* 

*Scope / Dependency* 

*Variant Value* true

*SWS Item* **ECUC\_EthTrcv\_00024 :**  *Name* EthTrcvPhysLayerType

*Type* EcucEnumerationParamDef

true

scope: local

*Description* Defines the baud rate of the MAC layer.

*Range* ETH\_MAC\_LAYER\_SPEED\_100M --

ETH\_MAC\_LAYER\_SPEED\_10G -- ETH\_MAC\_LAYER\_SPEED\_10M -- ETH\_MAC\_LAYER\_SPEED\_1G --

*Post-build time* --

*SWS Item* **ECUC\_EthTrcv\_00044 :**  *Name* EthTrcvPortMacLayerSpeed

*Type* EcucEnumerationParamDef

*Parent Container* EthTrcvConfig

*Multiplicity* 0..1

*Post-Build Variant Multiplicity* true *Post-Build Variant Value* true

*Multiplicity Configuration* 

*Configuration* 

*Class* 

*Value* 

*Class* 

*Description* Specifies the physical layer type of the Ethernet transceiver link.

*Range* TRCV\_PHYS\_LAYER\_TYPE\_1000BASE\_T physical layer interface

TRCV\_PHYS\_LAYER\_TYPE\_1000BASE\_T1 physical layer interface

TRCV\_PHYS\_LAYER\_TYPE\_100BASE\_T1 physical layer interface

TRCV\_PHYS\_LAYER\_TYPE\_100BASE\_TX physical layer interface

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME,

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME,

48 of 60 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

AUTOSAR CP Release 4.3.1

1000BASE-T (1Gbit/s, 4 pairs). Used for consumer

1000BASE-T1 (1Gbit/s, 1 pair). Used for automotive.

100BASE-T1 (100Mbit/s, 1 pair). Used for automotive.

100BASE-TX (100Mbit/s, 2 pairs). Used for consumer

VARIANT-POST-BUILD

VARIANT-POST-BUILD

electronic.

electronic.

POST-BUILD

POST-BUILD

bandwith class 1Gbit/s (e.g. GMII, RGMII, SGMII, RvGMII, USGMII)

bandwith class 100Mbit/s (e.g. RMII, RvMII, SMII, RvMII)

bandwith class 10Gbit/s

*Post-build time* --

REVERSED -- SERIAL -- STANDARD -- UNIVERSAL\_SERIAL --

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

scope: ECU

*Description* Defines the MAC layer subtype of a switch port

*Range* REDUCED --

*SWS Item* **ECUC\_EthTrcv\_00043 :**  *Name* EthTrcvPortMacLayerSubType

*Type* EcucEnumerationParamDef

scope: ECU

*SWS Item* **ECUC\_EthTrcv\_00035 :**  *Name* EthTrcvPortMacLayerType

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

*Scope / Dependency* 

49 of 60 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

*Description* Specifies the speed of the Ethernet transceiver link in [MBit/s]. If AutoNegotiation is enabled this is the maximum speed advertised for Auto-Negotiation.

> *Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

TRCV\_SPEED\_100 100 MBit/s TRCV\_SPEED\_1000 1000 MBit/s

dependency: EthTrcvAutoNegotiationEnabled

*SWS Item* **ECUC\_EthTrcv\_00022 :** 

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_EthTrcv\_00028 :**  *Name* EthTrcvWakeUpCallout

*Type* EcucFunctionNameDef

*SWS Item* **ECUC\_EthTrcv\_00026 :**  *Name* EthTrcvIcuChannelRef

*Parent Container* EthTrcvConfig

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity Configuration* 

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

*Range* TRCV\_SPEED\_10 10 MBit/s

*Name* EthTrcvSpeed *Parent Container* EthTrcvConfig

*Multiplicity* 1

*Post-Build Variant Value* true

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

50 of 60 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

*Pre-compile time* X All Variants

ETHTRCV\_WAKEUP\_NOT\_SUPPORTED.

*Description* Reference to the IcuChannel to enable/disable the interrupts for wakeups.

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* -- *Scope / Dependency* dependency: Only valid if EthTrcvWakeUpSupport is not

*Value Configuration Class Pre-compile time* X All Variants

*Type* Symbolic name reference to [ IcuChannel ]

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

EthTrcvWakeUpSupport is not

error occurs. The EventId is taken from the referenced

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Included Containers* 

s

*Description* 

*Configuration Parameters* 

*Multiplicity* 0..1

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_EthTrcv\_00036 :**  *Choice container Name* EthTrcvMgmtInterface

<span id="page-50-1"></span>**10.1.5 EthTrcvMgmtInterface**

*No Included Containers* 

*Post-Build Variant* 

*Class* 

EthTrcvDemEventParameterRef

EthTrcvWakeupMap 0..7

<span id="page-50-0"></span>**10.1.4 EthTrcvDemEventParameterRefs**

*SWS Item* **ECUC\_EthTrcv\_00017 :** 

*SWS Item* **ECUC\_EthTrcv\_00018 :**  *Name* ETHTRCV\_E\_ACCESS

*Parent Container* EthTrcvDemEventParameterRefs

*Container Name* EthTrcvDemEventParameterRefs

specific error references.

*Type* Symbolic name reference to [ DemEventParameter ]

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Reference to the DemEventParameter which shall be issued when the error "Transceiver access failed" has occurred.

*Container Name Multiplicity Scope / Dependency* 

0..1

EthTrcvMgmtInterface 0..1 The choice container allow to configure either the EthTrcv

51 of 60 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

*Description* The choice container allow to configure either the EthTrcv is accessed by a

This container includes the MII interface configuration between an Ethernet Controller and the Ethernet Transceiver. If this container is configured the EthTrcv shall call Eth\_WriteMii / Eth\_ReadMii API to access the hardware ethernet tranceiver.

This container includes the Switch interface configuration between an Ethernet Switch and an Ethernet Transceiver. If

EthSwt\_WriteTrcvRegister / EthSwt\_WriteTrcvRegister API to

this container is configured the EthTrcv shall call

This container includes the MII interface configuration between an Ethernet Controller and the Ethernet Transceiver. If this container is configured the EthTrcv shall call Eth\_WriteMii / Eth\_ReadMii API to access the hardware

access the hardware ethernet transceiver.

MII interface or Switch interface.

*Link time* -- *Post-build time* --

*Container Name Multiplicity Scope / Dependency* 

*Pre-compile time* X All Variants

*Post-Build Variant* 

*Container Choices* 

*Class* 

*Multiplicity* false

EthTrcvMiiInterface 0..1

EthTrcvSwitchInterface 0..1

<span id="page-51-0"></span>**10.1.6 EthTrcvMiiInterface**

*Multiplicity* false

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 1

*Multiplicity* 1

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_EthTrcv\_00039 :**  *Name* EthTrcvMiiSelection *Parent Container* EthTrcvMiiInterface

*Type* EcucEnumerationParamDef

*Description* 

*Class* 

*Post-Build Variant* 

*SWS Item* **ECUC\_EthTrcv\_00037 :**  *Container Name* EthTrcvMiiInterface

*SWS Item* **ECUC\_EthTrcv\_00038 :** 

*Type* EcucIntegerParamDef

*Name* EthTrcvMiiIdx *Parent Container* EthTrcvMiiInterface

ethernet tranceiver.

*Value Configuration Class Pre-compile time* X All Variants

is either MII, Light-MII or RGMII.

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* Specifies the transceiver index used for MII access to the transceiver.

*Link time* -- *Post-build time* --

*Multiplicity Configuration* 

52 of 60 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

*Description* This parameter specifies the type of transceiver / controller interface. The interface

*Range* LIGHT\_MII --

scope: local

*SWS Item* **ECUC\_EthTrcv\_00040 :**  *Container Name* EthTrcvSwitchInterface

*SWS Item* **ECUC\_EthTrcv\_00042 :**  *Name* EthTrcvSwitchPortRef *Parent Container* EthTrcvSwitchInterface *Description* Reference to a switch port.

*SWS Item* **ECUC\_EthTrcv\_00041 :** 

*Name* EthTrcvSwitchRef *Parent Container* EthTrcvSwitchInterface

transceiver.

*Type* Symbolic name reference to [ EthSwtPort ]

*Value Configuration Class Pre-compile time* X All Variants

*Description* Reference to a switch configuration container.

*Type* Symbolic name reference to [ EthSwtConfig ]

*Value Configuration Class Pre-compile time* X All Variants

*Post-Build Variant Value* false

*No Included Containers* 

<span id="page-52-0"></span>**10.1.7 EthTrcvSwitchInterface**

*Multiplicity* false

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 1

*Multiplicity* 1

*No Included Containers* 

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*Description* 

*Class* 

*Post-Build Variant* 

MII -- RGMII --

*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

This container includes the Switch interface configuration between an Ethernet Switch and an Ethernet Transceiver. If this container is configured

EthSwt\_WriteTrcvRegister API to access the hardware ethernet

the EthTrcv shall call EthSwt\_WriteTrcvRegister /

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

53 of 60 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

<span id="page-53-0"></span>**10.1.8 EthTrcvGeneral**

*Configuration Parameters* 

*Multiplicity* 1

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* --

*Multiplicity Configuration* 

*Multiplicity* false *Post-Build Variant Value* false

*Post-Build Variant* 

*Class* 

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* EthTrcvGeneral

*Scope / Dependency* scope: local

*Parent Container* EthTrcvGeneral

*SWS Item* **ECUC\_EthTrcv\_00001 :** 

*SWS Item* **ECUC\_EthTrcv\_00003 :**  *Name* EthTrcvDevErrorDetect

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthTrcv\_00010 :**  *Name* EthTrcvGetBaudRateApi

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthTrcv\_00049 :** 

*Type* EcucBooleanParamDef

*Name* EthTrcvGetCableDiagnosticsResultApi

*Value Configuration Class Pre-compile time* X All Variants

*Description* Enables / Disables EthTrcv\_GetBaudRate API

*Value Configuration Class Pre-compile time* X All Variants

*Description* General configuration of Ethernet Transceiver Driver module

*Description* Switches the development error detection and notification on or off.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Enables / Disables EthTrcv\_GetCableDiagnosticsResult API.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

true: detection and notification is enabled.

false: detection and notification is disabled.

*Container Name* EthTrcvGeneral

*Parent Container* EthTrcvGeneral

54 of 60 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

*Pre-compile time* X All Variants

*Scope / Dependency* scope: local

*Parent Container* EthTrcvGeneral

*Scope / Dependency* scope: local

*Parent Container* EthTrcvGeneral

*Scope / Dependency* scope: local

*Parent Container* EthTrcvGeneral

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* --

*Multiplicity Configuration* 

*Multiplicity* 1

*Default value* --

*Multiplicity* false *Post-Build Variant Value* false

*Post-Build Variant* 

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* EthTrcvGeneral

*SWS Item* **ECUC\_EthTrcv\_00045 :**  *Name* EthTrcvGetPhySignalQualityApi

*Type* EcucBooleanParamDef

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_EthTrcv\_00011 :**  *Name* EthTrcvGetDuplexModeApi

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthTrcv\_00009 :** *Name* EthTrcvGetLinkStateApi

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthTrcv\_00046 :**  *Name* EthTrcvGetPhyIdentifierApi

*Type* EcucBooleanParamDef

*Description* Enables / Disables EthTrcv\_GetDuplexMode API

*Value Configuration Class Pre-compile time* X All Variants

*Description* Enables / Disables EthTrcv\_GetLinkState API

*Value Configuration Class Pre-compile time* X All Variants

*Description* Enables / Disables EthTrcv\_GetPhyIdentifier API.

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

55 of 60 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Enables / Disables EthTrcv\_GetPhySignalQuality API.

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Enables / Disables EthTrcv\_GetTransceiverWakeupMode API

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Pre-compile time* X All Variants

ETHTRCV\_WAKEUP\_NOT\_SUPPORTED

*Description* Specifies the InstanceId of this module instance. If only one instance is

present it shall have the Id 0.

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

dependency: Only valid if EthTrcvWakeUpSupport is not

*Value Configuration Class Pre-compile time* X All Variants

*Description* Enables / Disables EthTrcv\_GetTransceiverMode API

*Value Configuration Class Pre-compile time* X All Variants

*Name* EthTrcvGetTransceiverWakeupModeApi

*Multiplicity Configuration* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* EthTrcvGeneral

*Scope / Dependency* scope: local

*Parent Container* EthTrcvGeneral

*Multiplicity* 0..1

*Default value* --

*Multiplicity Configuration* 

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Name* EthTrcvIndex *Parent Container* EthTrcvGeneral

*Multiplicity* 1

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_EthTrcv\_00020 :** 

*Type* EcucIntegerParamDef

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_EthTrcv\_00007 :**  *Name* EthTrcvGetTransceiverModeApi

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthTrcv\_00031 :** 

*Type* EcucBooleanParamDef

*Class* 

56 of 60 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

*SWS Item* **ECUC\_EthTrcv\_00032 :**  *Name* EthTrcvMainFunctionPeriod

*Description* Specifies the period of main function EthTrcv\_MainFunction in seconds.

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Description* Enables / Disables EthTrcv\_SetPhyTestMode API.

*Value Configuration Class Pre-compile time* X All Variants

*Description* Enables / Disables EthTrcv\_SetPhyTxMode API.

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

*Default value* --

*Multiplicity Configuration* 

*Multiplicity* 1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* EthTrcvGeneral

*SWS Item* **ECUC\_EthTrcv\_00048 :**  *Name* EthTrcvSetPhyTxModeApi

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_EthTrcv\_00002 :**  *Name* EthTrcvMaxTrcvsSupported

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_EthTrcv\_00047 :**  *Name* EthTrcvSetPhyTestModeApi

*Type* EcucBooleanParamDef

57 of 60 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Description* Enables / Disables EthTrcv\_SetTransceiverMode API

*Description* Enables / Disables EthTrcv\_StartAutoNegotiation API

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Type* EcucBooleanParamDef

*Default value* --

*Multiplicity Configuration* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* EthTrcvGeneral

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* EthTrcvGeneral

*Scope / Dependency* scope: local

*Parent Container* EthTrcvGeneral

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_EthTrcv\_00006 :**  *Name* EthTrcvSetTransceiverModeApi

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthTrcv\_00008 :**  *Name* EthTrcvStartAutoNegotiationApi

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthTrcv\_00004 :**  *Name* EthTrcvVersionInfoApi *Parent Container* EthTrcvGeneral

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthTrcv\_00005 :**  *Name* EthTrcvVersionInfoApiMacro

*Description* Enables / Disables version info API

*Post-Build Variant* 

*Class* 

58 of 60 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

*Description* Enables / Disables version info API macro implementation

*Link time* -- *Post-build time* --

*Description* Configures wake-up to polling or interrupt or to not used/not supported. In case no

ETHTRCV\_WAKEUP\_BY\_POLLING Wake up by polling ETHTRCV\_WAKEUP\_NOT\_SUPPORTED Wake up is not supported

*Pre-compile time* X All Variants

*Range* ETHTRCV\_WAKEUP\_BY\_INTERRUPT Wake up by interrupt

*Link time* -- *Post-build time* --

wake up is supported by the hardware, the BSWMD pre-configuration shall be set to

*Value Configuration Class Pre-compile time* X All Variants

ETHTRCV\_WAKEUP\_NOT\_SUPPORTED.

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* EthTrcvGeneral

*Multiplicity* 1

*Variant Value* false

*No Included Containers* 

*Post-Build* 

*Configuration* 

*Value* 

*Class* 

.

*Scope / Dependency* 

*SWS Item* **ECUC\_EthTrcv\_00030 :**  *Name* EthTrcvWakeUpSupport

*Type* EcucEnumerationParamDef

scope: local

*Type* EcucBooleanParamDef

59 of 60 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -

<span id="page-59-0"></span>**11 Not applicable requirements**

These requirements are not applicable to this specification (BSW00170).

**[SWS\_EthTrcv\_00999]** 

60 of 60 Document ID 431: AUTOSAR\_SWS\_EthernetTransceiverDriver - AUTOSAR confidential -