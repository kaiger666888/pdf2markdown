minor corrections / clarifications /

editorial changes; For details please refer to the ChangeDocumentation

Restructured VLAN-membership as

a port-related configuration

Introduced configuration of rate

Introduced filter configuration for

Introduced configuration of minimum

statistic by List pointer; reorganized interfaces to read HW-statistics.

Ethernet switch delays for Global

 Add / update elements to describe MAC interface and physical

 Added Possibility to switch off ports and switch instances according to

Introduced interfaces for verification

Added testing functionality for

policers on ingress side

double tagged frames

buffer size for FIFOS

Introduced Types to read HW-

Introduced Compensation of

Time Synchronization

diagnostic use cases

of switch configuration

VLAN or PNC.

interface

parameter

**Document Title** Specification of Ethernet

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Change Description**

Release Management

Release Management

**Document Identification No** 656

**Document Status** Final

**Part of Standard Release** 4.3.1

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

Switch Driver

**Document Change History**

1 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

minor corrections / clarifications /

Initial Release

editorial changes; For details please refer to the Change Documentation

**Document Change History**

**Date Release Changed by Change Description**

Release Management

Release Management

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

**Disclaimer**

in writing from the publisher.

work.

3 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the companies that have contributed to it shall not be liable for any use of the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission

The work has been developed for automotive applications only. It has neither been

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

this work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

8.3.11 EthSwt\_GetBufferLevel [.....................................................................](#page-44-0) 45 8.3.12 [EthSwt\\_GetCounterValues................................................................](#page-44-1) 45 8.3.13 [EthSwt\\_GetRxStats...........................................................................](#page-45-0) 46 8.3.14 EthSwt\_GetTxStats [...........................................................................](#page-45-1) 46 8.3.15 [EthSwt\\_GetTxErrorCounterValues....................................................](#page-46-0) 47 8.3.16 EthSwt\_GetSwitchReg [......................................................................](#page-47-0) 48 8.3.17 [EthSwt\\_SetSwitchReg.......................................................................](#page-47-1) 48 8.3.18 EthSwt\_ReadTrcvRegister [................................................................](#page-48-0) 49 8.3.19 [EthSwt\\_WriteTrcvRegister.................................................................](#page-49-0) 50 8.3.20 [EthSwt\\_EnableVlan...........................................................................](#page-49-1) 50 8.3.21 EthSwt\_StoreConfiguration [...............................................................](#page-50-0) 51 8.3.22 [EthSwt\\_ResetConfiguration...............................................................](#page-51-0) 52 8.3.23 EthSwt\_SetMacLearningMode [..........................................................](#page-52-0) 53 8.3.24 [EthSwt\\_GetMacLearningMode..........................................................](#page-52-1) 53 8.3.25 [EthSwt\\_NvmSingleBlockCallback](#page-53-0) ..................................................... 54 8.3.26 EthSwt\_GetVersionInfo [.....................................................................](#page-54-0) 55 8.3.27 EthSwt\_MgmtInit [...............................................................................](#page-55-0) 56 8.3.28 EthSwt\_EthRxProcessFrame [............................................................](#page-55-1) 56 8.3.29 [EthSwt\\_EthRxFinishedIndication.......................................................](#page-56-0) 57 8.3.30 [EthSwt\\_EthTxPrepareFrame.............................................................](#page-56-1) 57 8.3.31 EthSwt\_EthTxAdaptBufferLength [......................................................](#page-57-0) 58 8.3.32 [EthSwt\\_SetMgmtInfo.........................................................................](#page-58-0) 59 8.3.33 [EthSwt\\_EthTxProcessFrame.............................................................](#page-58-1) 59 8.3.34 EthSwt\_EthTxFinishedIndication [.......................................................](#page-59-0) 60 8.3.35 EthSwt\_EnableTimeStamping [...........................................................](#page-60-0) 61 8.3.36 EthSwt\_PortEnableTimeStamp [.........................................................](#page-60-1) 61 8.3.37 [EthSwt\\_VerifyConfig..........................................................................](#page-61-0) 62 8.3.38 EthSwt\_SetForwardingMode [.............................................................](#page-61-1) 62 8.3.39 [EthSwt\\_GetPortSignalQuality............................................................](#page-62-0) 63 8.3.40 EthSwt\_GetPortIdentifier [...................................................................](#page-63-0) 64 8.3.41 EthSwt\_GetSwitchIdentifier [...............................................................](#page-63-1) 64 8.3.42 [EthSwt\\_WritePortMirrorConfiguration................................................](#page-64-0) 65 8.3.43 [EthSwt\\_ReadPortMirrorConfiguration................................................](#page-65-0) 66 8.3.44 EthSwt\_GetPortMirrorState [...............................................................](#page-65-1) 66 8.3.45 [EthSwt\\_SetPortMirrorState................................................................](#page-66-0) 67 8.3.46 EthSwt\_SetPortTestMode [.................................................................](#page-67-0) 68 8.3.47 [EthSwt\\_SetPortLoopbackMode.........................................................](#page-67-1) 68 8.3.48 EthSwt\_SetPortTxMode [....................................................................](#page-68-0) 69 8.3.49 EthSwt\_GetCfgDataRaw [...................................................................](#page-69-0) 70 8.3.50 EthSwt\_GetCfgDataInfo [....................................................................](#page-70-0) 71 8.4 [Call-back notifications..................................................................................](#page-71-0) 72 8.4.1 [<user>\\_PersistentConfigurationResult](#page-71-1) ................................................. 72 8.5 Scheduled functions [....................................................................................](#page-72-0) 73 8.6 [Expected Interfaces.....................................................................................](#page-72-1) 73 8.6.1 Mandatory Interfaces [............................................................................](#page-72-2) 73 8.6.2 [Optional Interfaces................................................................................](#page-72-3) 73 8.6.3 Configurable interfaces [.........................................................................](#page-73-0) 74 8.7 [Service Interfaces........................................................................................](#page-75-0) 76

5 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

9 Sequence diagrams [..........................................................................................](#page-76-0) 77

<span id="page-6-0"></span>**1 Introduction and functional overview**

This indicates the main task of the Ethernet Switch Driver:

directly done via the Ethernet Driver or the SPI driver.

<span id="page-6-1"></span>**Figure 1 Ethernet Switch Driver in layer architecture**

to the Communication Hardware Abstraction.

technology in a uniform manner.

In the AUTOSAR Layered Software Architecture, the Ethernet Switch Driver belongs

Provide to the upper layers (e.g. Ethernet Interface) a hardware independent interface comprising a switch with several ports. This interface shall be uniform for all Ethernet switches. Thus, the upper layers may access the underlying communication

A single Ethernet Switch Driver module supports only one type of switch hardware. The Ethernet physical layer ports are configured by the Ethernet Transceiver Driver. The Ethernet Switch Driver's prefix generates a unique namespace. The Ethernet Interface can access different Ethernet controller types using different Ethernet Switch Drivers using this prefix. The decision which driver to use to access a

[Figure](#page-6-1) 1 depicts the lower part of the Ethernet stack. Accesses via an SPI- and MII/MDIO-Hardware-Interface for switch specific configuration or functions are

particular transceiver is a configuration parameter of the Ethernet Interface.

7 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

<span id="page-7-0"></span>**2 Acronyms and abbreviations**

*Description:*

MDIO Management Data Input/Output

Eth Ethernet Controller Driver (AUTOSAR BSW module)

EthTrcv Ethernet Transceiver Driver (AUTOSAR BSW module)

controllers to access Ethernet transceivers)

MII Media Independent Interface (standardized interface provided by Ethernet

EthIf Ethernet Interface (AUTOSAR BSW module)

*Abbreviation / Acronym:*

8 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

<span id="page-8-0"></span>**3 Related documentation**

[1] AUTOSAR Layered Software Architecture

AUTOSAR\_SRS\_BSWGeneral.pdf

AUTOSAR\_SWS\_BSWGeneral.pdf

[5] AUTOSAR Specification of Ethernet Interface AUTOSAR\_SWS\_EthernetInterface.pdf [6] AUTOSAR Specification of Transceiver Driver AUTOSAR\_SWS\_TransceiverDriver.pdf [7] AUTOSAR Specification of Ethernet Driver AUTOSAR\_SWS\_EthernetDriver.pdf

AUTOSAR\_SWS\_TimeSyncOverEthernet.pdf [9] AUTOSAR Specification of ECU State Manager AUTOSAR\_SWS\_ECUStateManager.pdf [10] AUTOSAR Specification of NVRAM Manager AUTOSAR\_SWS\_NVRAMManager.pdf [11] AUTOSAR Specification of SPI Handler / Driver AUTOSAR\_SWS\_SPIHandlerDriver.pdf

[12] AUTOSAR Specification of Diagnostic Event Manager AUTOSAR\_SWS\_DiagnosticEventManager.pdf

<span id="page-8-2"></span>[16] IEEE 802.3,<http://standards.ieee.org/about/get/802/802.3.html> [17] IEEE 802.1,<http://standards.ieee.org/about/get/802/802.1.html>

[13] AUTOSAR Specification of Default Error Tracer AUTOSAR\_SWS\_DefaultErrorTracer.pdf

<span id="page-8-1"></span>[14] AUTOSAR Glossary

**3.2 Related specification**

AUTOSAR\_TR\_Glossary.pdf

**3.1 Related standards and norms**

[\[3\]](#page-8-3) which is also valid for Ethernet Switch Driver.

AUTOSAR\_SRS\_Ethernet.pdf

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

[2] AUTOSAR General Requirements on Basic Software Modules

<span id="page-8-3"></span>[3] AUTOSAR General Specification for Basic Software Modules

<span id="page-8-4"></span>[4] AUTOSAR Requirements on Ethernet Support in AUTOSAR

<span id="page-8-7"></span><span id="page-8-6"></span>[8] AUTOSAR Specification of Global Time Synchronization over Ethernet

9 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

<span id="page-8-5"></span>[15] IEEE 802.1Q, <http://standards.ieee.org/getieee802/download/802.1Q-2011.pdf>

AUTOSAR provides a General Specification on Basic Software (SWS\_BSWGeneral)

Thus, the specifications SWS\_BSWGeneral [\[3\],](#page-8-3) SRS\_Ethernet [\[4\]](#page-8-4) shall be considered as additional and required specification for Ethernet Switch Driver.

<span id="page-9-0"></span>**4 Constraints and assumptions**

asynchronous/synchronous behavior.

MAC-addresses is supported.

<span id="page-9-2"></span>**4.2 Applicability to car domains**

demanding use cases, i.e. for low data rates.

execution. The execution must not be pre-empted by itself.

The switch driver does not support the following features:

The Ethernet Switch Driver module is only able to handle a single thread of

The implementation is limited to 10Mbit/s, 100MBit/s and 1000Mbit/s Ethernet and

Depending on the Ethernet hardware, it may become necessary that implementations deviate from API specifications in respect to the

MAC-based Ingress Filtering: No filtering options for Ethernet frames based on

The Ethernet BSW stack is intended to be used wherever high data rates are required but no hard real-time is required. Of course, it can also be used for less-

transceivers connected via (gigabit) Media Independent Interface (xMII).

<span id="page-9-1"></span>**4.1 Limitations**

10 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

<span id="page-10-0"></span>**5 Dependencies to other modules**

Modules that use the Ethernet Switch Driver module:

Modules used by the Ethernet Switch Driver module:

accessing the switch device.

controlling/checking the ports.

Interface (MII).

Dependencies to other Modules:

This chapter lists the modules interacting with the Ethernet Switch Driver module.

Ethernet Interface (EthIf) calls the Ethernet Switch driver for initializing and

Ethernet Controller Driver (Eth) for transceiver access via Media Independent

The configuration of the Ethernet Switch device can be either via MDIO or SPI.

components, and may depend on their configuration. If those resources are within the scope of other modules (e.g. PLL configuration, memory mapping, etc.) the Ethernet Switch Driver module does not take care of configuring

Ethernet Transceiver Driver (EthTrcv) for configuring the PHY ports and

On certain systems the Ethernet switch might share resources with other

In case of an SPI interface access to SPI module is necessary.

those components but requires their preceding initialization.

11 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

<span id="page-11-0"></span>**5.1 File structure**

<span id="page-11-1"></span>**5.1.1 Header file structure**

**Figure 2 Ethernet Switch Driver file structure**

12 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

SWS\_EthSwt\_00006, SWS\_EthSwt\_00007, SWS\_EthSwt\_00008, SWS\_EthSwt\_00011,

SWS\_EthSwt\_00099, SWS\_EthSwt\_00130

SWS\_EthSwt\_00099, SWS\_EthSwt\_00130

SWS\_EthSwt\_00029, SWS\_EthSwt\_00035, SWS\_EthSwt\_00042, SWS\_EthSwt\_00049, SWS\_EthSwt\_00056, SWS\_EthSwt\_00058, SWS\_EthSwt\_00084, SWS\_EthSwt\_00090, SWS\_EthSwt\_00095, SWS\_EthSwt\_00109, SWS\_EthSwt\_00124, SWS\_EthSwt\_00129, SWS\_EthSwt\_00177, SWS\_EthSwt\_00186, SWS\_EthSwt\_00191, SWS\_EthSwt\_00195, SWS\_EthSwt\_00202, SWS\_EthSwt\_00210, SWS\_EthSwt\_00215, SWS\_EthSwt\_00220, SWS\_EthSwt\_00225, SWS\_EthSwt\_00229, SWS\_EthSwt\_00230, SWS\_EthSwt\_00240, SWS\_EthSwt\_00243, SWS\_EthSwt\_00246, SWS\_EthSwt\_00249, SWS\_EthSwt\_00253, SWS\_EthSwt\_00257, SWS\_EthSwt\_00261, SWS\_EthSwt\_00264, SWS\_EthSwt\_00268, SWS\_EthSwt\_00273, SWS\_EthSwt\_00277, SWS\_EthSwt\_00287, SWS\_EthSwt\_00291, SWS\_EthSwt\_00297, SWS\_EthSwt\_00303, SWS\_EthSwt\_00308, SWS\_EthSwt\_00312, SWS\_EthSwt\_00317, SWS\_EthSwt\_00322, SWS\_EthSwt\_00327, SWS\_EthSwt\_00332, SWS\_EthSwt\_00338, SWS\_EthSwt\_00344, SWS\_EthSwt\_00350, SWS\_EthSwt\_00362, SWS\_EthSwt\_00370, SWS\_EthSwt\_00379,

noname, SWS\_EthSwt\_00022,

<span id="page-12-0"></span>**6 Requirements traceability**

SRS\_BSW\_00003 All software modules shall

SRS\_BSW\_00101 The Basic Software Module

function

SRS\_BSW\_00161 The AUTOSAR Basic

SRS\_BSW\_00162 The AUTOSAR Basic

SRS\_BSW\_00171 Optional functionality of a

SRS\_BSW\_00347 A Naming seperation of

SRS\_BSW\_00350 All AUTOSAR Basic

different instances of BSW drivers shall be in place

Software Modules shall allow the enabling/disabling of detection and reporting of

compile-time

provide version and identification information

shall be able to initialize variables and hardware in a separate initialization

Software shall provide a microcontroller abstraction layer which provides a standardized interface to higher software layers

Software shall provide a hardware abstraction layer

Basic-SW component that is not required in the ECU shall be configurable at pre-

**Requirement Description Satisfied by**

SWS\_EthSwt\_00131

SWS\_EthSwt\_00012

13 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

SWS\_EthSwt\_00405

SWS\_EthSwt\_00131

SWS\_EthSwt\_00393

SWS\_EthSwt\_00386, SWS\_EthSwt\_00387, SWS\_EthSwt\_00389, SWS\_EthSwt\_00390, SWS\_EthSwt\_00391, SWS\_EthSwt\_00392,

SWS\_EthSwt\_00128, SWS\_EthSwt\_00164

SWS\_EthSwt\_00001, SWS\_EthSwt\_00113,

SWS\_EthSwt\_00016, SWS\_EthSwt\_00164

SWS\_EthSwt\_00116, SWS\_EthSwt\_00123

SWS\_EthSwt\_00120, SWS\_EthSwt\_00154, SWS\_EthSwt\_00156, SWS\_EthSwt\_00157,

SWS\_EthSwt\_00114, SWS\_EthSwt\_00115

SWS\_EthSwt\_00156, SWS\_EthSwt\_00157,

SWS\_EthSwt\_00156, SWS\_EthSwt\_00157,

SWS\_EthSwt\_00060, SWS\_EthSwt\_00061, SWS\_EthSwt\_00086, SWS\_EthSwt\_00087, SWS\_EthSwt\_00091, SWS\_EthSwt\_00092, SWS\_EthSwt\_00098, SWS\_EthSwt\_00111, SWS\_EthSwt\_00117, SWS\_EthSwt\_00118, SWS\_EthSwt\_00125, SWS\_EthSwt\_00126, SWS\_EthSwt\_00127, SWS\_EthSwt\_00136, SWS\_EthSwt\_00162, SWS\_EthSwt\_00181, SWS\_EthSwt\_00182, SWS\_EthSwt\_00183, SWS\_EthSwt\_00187, SWS\_EthSwt\_00188, SWS\_EthSwt\_00193, SWS\_EthSwt\_00194, SWS\_EthSwt\_00196, SWS\_EthSwt\_00197, SWS\_EthSwt\_00203, SWS\_EthSwt\_00204, SWS\_EthSwt\_00226, SWS\_EthSwt\_00227, SWS\_EthSwt\_00228, SWS\_EthSwt\_00235

SWS\_EthSwt\_00098

SWS\_EthSwt\_00395

SWS\_EthSwt\_00165

SWS\_EthSwt\_00180

SWS\_EthSwt\_00003

SWS\_EthSwt\_00180

SWS\_EthSwt\_00180

development errors.

Software Modules shall not return specific development error codes via the API

shall report wake-up reasons

configuration for detecting an

specifications shall list all configuration parameter

denoting if a BSW module is initialized shall be initialized with value 0 before any APIs of the BSW module is called

are only allowed to be called from task bodies provided by

defined in order to harmonize

SRS\_BSW\_323 - SWS\_EthSwt\_00009, SWS\_EthSwt\_00154,

SRS\_BSW\_369 - SWS\_EthSwt\_00009, SWS\_EthSwt\_00154,

SRS\_ETH\_00087 - SWS\_EthSwt\_00031, SWS\_EthSwt\_00032,

the instances of BSW modules shall be done

the BSW Scheduler

BSW Modules

SRS\_BSW\_00369 All AUTOSAR Basic

SRS\_BSW\_00375 Basic Software Modules

notifications

SRS\_BSW\_00386 The BSW shall specify the

SRS\_BSW\_00395 The Basic Software Module

SRS\_BSW\_00413 An index-based accessing of

SRS\_BSW\_00433 Main processing functions

SRS\_BSW\_00456 - A Header file shall be

dependencies

error

SRS\_BSW\_00406 A static status variable

SRS\_BSW\_00385 List possible error

14 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

SWS\_EthSwt\_00023, SWS\_EthSwt\_00025, SWS\_EthSwt\_00026, SWS\_EthSwt\_00038, SWS\_EthSwt\_00044, SWS\_EthSwt\_00045, SWS\_EthSwt\_00051, SWS\_EthSwt\_00052, SWS\_EthSwt\_00098, SWS\_EthSwt\_00154, SWS\_EthSwt\_00156, SWS\_EthSwt\_00157, SWS\_EthSwt\_00164, SWS\_EthSwt\_00217,

SWS\_EthSwt\_00079, SWS\_EthSwt\_00080, SWS\_EthSwt\_00098, SWS\_EthSwt\_00117, SWS\_EthSwt\_00118, SWS\_EthSwt\_00154, SWS\_EthSwt\_00203, SWS\_EthSwt\_00204

SWS\_EthSwt\_00206, SWS\_EthSwt\_00207, SWS\_EthSwt\_00211, SWS\_EthSwt\_00212, SWS\_EthSwt\_00216, SWS\_EthSwt\_00221

SWS\_EthSwt\_00134, SWS\_EthSwt\_00135, SWS\_EthSwt\_00172, SWS\_EthSwt\_00173, SWS\_EthSwt\_00178, SWS\_EthSwt\_00179,

SWS\_EthSwt\_00091, SWS\_EthSwt\_00092, SWS\_EthSwt\_00125, SWS\_EthSwt\_00126, SWS\_EthSwt\_00127, SWS\_EthSwt\_00136, SWS\_EthSwt\_00182, SWS\_EthSwt\_00183, SWS\_EthSwt\_00193, SWS\_EthSwt\_00194,

SWS\_EthSwt\_00098, SWS\_EthSwt\_00192

SWS\_EthSwt\_00293, SWS\_EthSwt\_00299, SWS\_EthSwt\_00305, SWS\_EthSwt\_00309, SWS\_EthSwt\_00313, SWS\_EthSwt\_00318, SWS\_EthSwt\_00323, SWS\_EthSwt\_00328, SWS\_EthSwt\_00334, SWS\_EthSwt\_00340, SWS\_EthSwt\_00346, SWS\_EthSwt\_91014, SWS\_EthSwt\_91015, SWS\_EthSwt\_91016, SWS\_EthSwt\_91018, SWS\_EthSwt\_91019, SWS\_EthSwt\_91021, SWS\_EthSwt\_91022, SWS\_EthSwt\_91023, SWS\_EthSwt\_91024, SWS\_EthSwt\_91025, SWS\_EthSwt\_91026, SWS\_EthSwt\_91027, SWS\_EthSwt\_91029, SWS\_EthSwt\_91030, SWS\_EthSwt\_91031,

SWS\_EthSwt\_00241, SWS\_EthSwt\_00242,

SRS\_ETH\_00114 - SWS\_EthSwt\_00134, SWS\_EthSwt\_00172,

SRS\_ETH\_00118 - SWS\_EthSwt\_00018, SWS\_EthSwt\_00019,

SRS\_ETH\_00119 - SWS\_EthSwt\_00037, SWS\_EthSwt\_00038,

SRS\_ETH\_00120 - SWS\_EthSwt\_00098, SWS\_EthSwt\_00217,

SRS\_ETH\_00121 - SWS\_EthSwt\_00132, SWS\_EthSwt\_00133,

SRS\_ETH\_00122 - SWS\_EthSwt\_00086, SWS\_EthSwt\_00087,

SRS\_ETH\_00123 - SWS\_EthSwt\_91017, SWS\_EthSwt\_91020

SRS\_Eth\_00114 Ethernet Switch Filtering and Policing

SRS\_Eth\_00120 Hardware access via MII and/or SPI

SRS\_Eth\_00122 Persistent storage of

SRS\_Eth\_00123 Testing and diagnostic of switch ports

configurations

SWS\_EthSwt\_00173

SWS\_EthSwt\_00233

SWS\_EthSwt\_00222

SWS\_EthSwt\_00222

SWS\_EthSwt\_00234

SWS\_EthSwt\_00196

SWS\_EthSwt\_91032

15 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

SRS\_ETH\_00125 - SWS\_EthSwt\_00098, SWS\_EthSwt\_00240,

SWS\_EthSwt\_00243, SWS\_EthSwt\_00244, SWS\_EthSwt\_00245, SWS\_EthSwt\_00282,

SWS\_EthSwt\_91002, SWS\_EthSwt\_91003, SWS\_EthSwt\_91004, SWS\_EthSwt\_91005, SWS\_EthSwt\_91006, SWS\_EthSwt\_91007, SWS\_EthSwt\_91008, SWS\_EthSwt\_91009, SWS\_EthSwt\_91010, SWS\_EthSwt\_91011,

SWS\_EthSwt\_00372, SWS\_EthSwt\_00373

SWS\_EthSwt\_00198, SWS\_EthSwt\_00231, SWS\_EthSwt\_91000, SWS\_EthSwt\_91001

SWS\_EthSwt\_00378

SWS\_EthSwt\_91028

SWS\_EthSwt\_91013

SWS\_EthSwt\_00292

SRS\_ETH\_00126 - SWS\_EthSwt\_00181, SWS\_EthSwt\_91012,

SRS\_ETH\_00128 - SWS\_EthSwt\_00106, SWS\_EthSwt\_00199,

SRS\_Eth\_00125 The Ethernet Switch Driver

SRS\_Eth\_00126 Independent reset of host

SRS\_Eth\_00128 The Ethernet Switch Driver

values per port

management

shall support switch frame

ECU and switch hardware

shall provide statistic counter

SRS\_ETH\_00458 - SWS\_EthSwt\_00128

16 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

<span id="page-16-0"></span>**7 Functional specification**

Ethernet BSW modules also form a layered software stack.

chapter [10](#page-80-0) in some parts has to be written to the switch device.

<span id="page-16-1"></span>**7.1 Ethernet BSW stack**

to the addressed transceiver driver.

transceiver drivers might occur.

17 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

<span id="page-16-2"></span>**Figure 3 Basic Structure of the Ethernet BSW stack. (Note: The different hardware variants are alternative setups)**

As part of the AUTOSAR Layered Software Architecture according to [Figure 3,](#page-16-2) the

[Figure 3d](#page-16-2)epicts the basic Ethernet BSW stack. The EthIf module accesses several switches using one or more Ethernet Switch Driver modules. The role of the Ethernet transceiver driver is to configure and control the physical layer ports (PHY) integrated into or connected to a switch. Whereas, the role of the Ethernet switch driver is the configuration and control of the switch. In case the Ethernet interface wants to access a PHY, it has to use the APIs of the switch driver which forward the API call

By separating the transceiver driver from the switch driver, different hardware architectures will be supported. In HW-Variant 1, the PHYs are separate devices from different vendors. They are connected via MII and MDIO to a switch which is integrated in to a µC. In HW-Variant 2, the switch has integrated PHYs. In HW-Variant 3, the µC can control the switch via MDIO or SPI and the switch has three external PHYs which can be controlled via MDIO. In this case, different Ethernet

Please note that the functional behavior of the ingress and egress port of a switch is implemented in hardware in the switch devices (see [0\)](#page-8-5). Thus, the configuration from

<span id="page-17-0"></span>**7.1.1 Indexing scheme**

SRS\_BSW\_00162)

SRS\_BSW\_00347)

scheme as depicted in Figure 7.2.

**Figure 4 Ethernet Switch Driver indexing scheme**

(SRS\_BSW\_00161, SRS\_BSW\_00162)

SRS\_BSW\_323, SRS\_BSW\_369)

<span id="page-17-1"></span>**7.1.2 Functional Description**

**7.1.2.1 Learning Phase at Start-up**

18 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

[SWS\_EthSwt\_00226] ⌈ The switch driver shall support a learning phase which can

Users of the Ethernet Switch Driver identify switch resources using an indexing

[SWS\_EthSwt\_00099] ⌈The Ethernet Switch Driver shall use a zero-based index to

[SWS\_EthSwt\_00130] ⌈The SwitchPortIdx is an index for a port at the switch.⌋

[SWS\_EthSwt\_00120] ⌈The parameter EthSwtIdx within the configuration shall

[SWS\_EthSwt\_00180] ⌈The parameter EthSwtIndex shall be used to distinguish different instances of a switch driver module in case the API Det\_ReportError(uint16 ModuleId, uint8 InstanceId, uint8 ApiId, uint8 ErrorId) is called.⌋ ( SRS\_BSW\_00413,

[SWS\_EthSwt\_00131] ⌈In case different Switch devices are used in one ECU, the function names of the different Ethernet Switch drivers must be modified such that no two functions with the same names are generated. It is the responsibility of the user to take care that no two functions with the same names are configured. The names

abstract the access for upper software layers.⌋ (SRS\_BSW\_00161,

correspond to the argument used in the API.⌋ (SRS\_BSW\_00413)

may be extended with a vendor ID or a type ID.⌋ (SRS\_BSW\_00003,

be divided into several sequential steps. ⌋(SRS\_ETH\_00087)

**Note:** After assembly and initial power-up of the network, three learning phases follow which include MAC-Learning and IP-Address Assignment. Afterwards the learned parameters are stored to one or several non-volatile memories to make them available for subsequent start-ups. This process is shown in [Figure 5.](#page-18-0) As an example for triggering this process, the DCM receives a diagnostic request via a bus system or a broadcast message in the Ethernet network. This diagnostic request can be forwarded to an SWC or CCD which triggers the auto-configuration process.

> Assembly/Exchange of components

Power-up network and switch to Semi-static Auto- Configuration

MAC-Learning

IP-Address Assignment

Persistent storage of addresses and switch back to normal operation

**MAC-Learning (Optional Step)**: In this phase, messages need to be sent through the network and the switch will learn new MAC addresses (cf. [Figure 6\)](#page-19-0). These MACaddresses will be stored in addition to predefined addresses, e.g. multicast MAC addresses which are configured during the vehicle network design. If static learning is executed, i.e. MAC address will be persistently stored, it might be possible to add

If software MAC learning is supported by switch hardware and the switch hardware expects an external µC (see Variant 2 and 3 in [Figure 3\)](#page-16-2), packets with unknown MAC Source Address will be routed to this µC. The MAC learning is done by integration code. It is intentionally not defined where this algorithm is located within the

AUTOSAR stack as this might need a very time-optimized solution.

However, the trigger is not part of this specification.

<span id="page-18-0"></span>**Figure 5 Learning Process**

dynamically learned entries in the tables.

19 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

20 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

**IP-Address Assignment:** In this phase, ECUs without a predefined IP-address will start to acquire an IP-address via DHCP (cf. [Figure 7\)](#page-19-1). Thus, these ECUs will run a DHCP-client while the ECU with the switch will run a DHCP server. In order to be able to assign always the same IP-address to a certain node, the DHCP server needs the information at which port the MAC address has been received. This port information can be interpreted as a "domain name" in the internet which is resolved to an IP address using a domain name server (DNS). With this port information the DHCP-server will assign the IP-address according to the IP-Assignment Table to the node. As mentioned above, this allows the assignment of MAC addresses by the Tier 1 and assignment of IP addresses by the OEM. With this mechanism it is also possible to assign different IP addresses to several VLANs at the same port. For this purpose, the IP-Assignment Table needs to be extended with a VLAN-column.

Please note that the MAC-Learning-Phase can be combined with this phase.

<span id="page-19-0"></span>**Figure 6 MAC-learning within the switch**

<span id="page-19-1"></span>**Figure 7 IP-address assignment via DHCP**

21 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

The configuration of the Schedulers is done with the container EthSwtPortEgress and its sub-container EthSwtPortScheduler with multiplicity 1 to \*. As depicted in Figure

As Switch HW has very vendor specific structure a more specific description of the applying algorithms is not feasible here. The Routing takes place inside the Switch

[SWS\_EthSwt\_00136] ⌈The Ethernet Switch driver shall support an API which allows to store learned parameters like address resolution tables in a persistent manner by using the API EthSwt\_StoreConfiguration. This persistent storage can be done in an NVRAM of the host CPU which runs the Ethernet Switch driver. Alternatively, this can

[SWS\_EthSwt\_00181] ⌈The Ethernet Switch driver shall support an API which allows

[SWS\_EthSwt\_00162] ⌈The switch driver shall provide APIs to read the MAC-address to switch port mapping from the switch device to support the IP-address assignment

As shown in [Figure 8,](#page-20-0) the switch consists of a certain number of ports. Each port has its own set of egress FIFOs in which the incoming packets will be buffered. How the messages in the FIFOs will be forwarded depends mainly on the shaping and port scheduling mechanisms. Thus, the parameterization of the egress port influences the latency of messages within the network. Please note that the egress port structures in [Figure 8](#page-20-0) are meant as an example. Other structures with different FIFO numbers

> Credit Based Shaper Credit Based Shaper

Considering the limitations of the hardware, such port structures shall be configurable

[SWS\_EthSwt\_00132] ⌈ The configuration of the Ethernet switch driver shall support

within e.g. an initialization phase of the Ethernet Switch (see Section 10.1.6ff.)

different Ethernet egress port structures by the configuration EthSwtPortEgress.

Port Scheduler FIFO 1

FIFO 2

Port Scheduler

(Strict Prio, WRR)

FIFO 3

FIFO 4

(Strict Prio, WRR)

be done in a memory of the switch itself. The trigger for storing the learned configuration or resetting the stored configuration can be done e.g. by a

to reset learned parameters like address resolution tables by using the API

EthSwt\_ResetConfiguration.⌋(SRS\_ETH\_00126, SRS\_ETH\_00087)

FIFO 1

FIFO 2

FIFO 3

FIFO 4

by using the API GetPortMacAddr().⌋(SRS\_ETH\_00087)

**7.1.2.2 Configuration of Egress Port Structure**

Port Scheduler

(Strict Prio, WRR)

Port Scheduler (Strict Prio, WRR)

<span id="page-20-0"></span>**Figure 8 Ethernet Egress Port Structure**

are possible.

FIFO 1

FIFO 2

FIFO 3

FIFO n

...

HW.

Switch

⌋ (SRS\_ETH\_00121)

Implementation note:

Credit Based Shaper Credit Based Shaper

DCM.⌋(SRS\_ETH\_00122, SRS\_ETH\_00087)

7-6 multiple schedulers on one port are possible. The Scheduler link which points from Predecessor to Predecessor is done with the references EthSwtPortEgressPredecessorRef. Shaper Algorithms are configured with the container EthSwtPortShaper and are linked to their FIFO through the EthSwtPortEgressPredecessorFifoRef. One FIFO can have multiple schedulers

EthSwtPortSchedulerPredecessorOrder could be used to define the service weight of a FIFO if EthSwtPortSchedulerAlgorithm is configured to ETHSWT\_SCHEDULER\_DEFICIT\_ROUND\_ROBIN or ETHSWT\_SCHEDULER\_STRICT\_PRIORITY. In case of EthSwtPortSchedulerAlgorithm is ETHSWT\_SCHEDULER\_STRICT\_PRIORITY the

The FIFO which is referenced (via Shaper or directly) by the Scheduler with the highest value of EthSwtPortSchedulerPredecessorOrder is the FIFO with the highest

Besides the modeling of egress ports, it is necessary to specify how incoming packets are forwarded to the egress ports. For this purpose, different assignment policies of packets to egress port FIFOs are implemented in switches. As an example, the Ethernet priority field can be evaluated and mapped to a so-called traffic class. Such a traffic class is again mapped to an egress FIFO. Other header information of the Ethernet frame can be also used for the assignment of Ethernet frames to egress FIFOs. For the mapping to a certain traffic class, the following tables are necessary. While the first table shows the mapping of ingress-ports to traffic classes, the second table shows the priority-based mapping which can be defined per ingress port. Both tables are in conflict with each other, i.e. it has to be

**Port-based Mapping Traffic Class**

e.g. Port1 6 - 5 - 4 - 3 - 2 - 1 - 0

**PCP-based Mapping Traffic Class** Prio 0 7 Prio 1 6 Prio 2-7 5 - 4 - 3 - 2 - 1

e.g. Port2, Port3, Port4 7

EthSwtPortSchedulerPredecessorOrder defines the order of the schedulers,

additionally to a shaper algorithm and the port-scheduler.

priority.

decided which mapping is applied.

1. Ingress-Port to Traffic Class Mapping

22 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

2. PCP-field (Priority Code Point) to Traffic Class Mapping

- 0

**Traffic Class FIFO (if 4 FIFOs available)**

7 3 6 2 5-0 1 - 0

After mapping the packets to a traffic class, they will be mapped to a certain FIFO at the egress side of the switch. This mapping can vary from egress port to egress port.

While the frame forwarding is a hardware mechanism of the switch, the tables how

Please note that the traffic class assignment is done after the priority regeneration.

[SWS\_EthSwt\_00234]⌈ The Parameter EthSwtPortFifoMinimumLength shall define the minimum length for one dedicated FIFO on one Switch.⌋ ( SRS\_ETH\_00121) **Note**: The actual length can be longer. The decision on the length is very likely to be taken by the Switch HW or fixed by the Switch design. To define the minimum in

ECUC is supposed to guarantee that some priorities have enough egress buffer.

look like the following example where T stands for tagging and U for untagging:

VLAN-ID Port Number

Every Port holds the list of Vlan-Memberships. This Membership describe ingress and egress behavior in terms of filtering, and rate policing and tagging or untagging. For each VLAN identifier a table is necessary which stores at which egress port the corresponding VLAN is tagged or untagged. For an 8-port switch, this table could

VLAN Forwarding Table

1 T T - U - - - T 2 T U - T - - - T

1 2 3 4 5 6 7 8

[SWS\_EthSwt\_00133] ⌈ The switch configuration shall support to configure the Ethernet frame forwarding mechanisms of a switch by the configuration parameters

EthSwtPortTrafficClassAssignment , EthSwtPriorityTrafficClassAssignment,

the frames will be forwarded shall be configurable (see Section 10.1.12ff.).

3. Traffic Class to FIFO Mapping

EthSwtPortFifoTrafficClassAssignment.

**7.1.2.3 Vlan-Membership on Switch-ports**

⌋ (SRS\_ETH\_00121)

… 4094

23 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

Incoming packets which contain a VLAN-ID of e.g. 1 can be forwarded to the ports 1, 2, 4, and 8. At ports 1, 2, and 8 these packets will be transmitted with the VLAN tag and at port 4 the tag will be removed. If a broadcast message with e.g. VLAN-ID 2 will be received at port 2. It will be forwarded to port 1, 4, and 8. The other ports 3, 5, 6, and 7 are not in the same VLAN. Thus, the packet will not be forwarded to these

egress ports. The table considers only messages, which contain a VLAN-ID within

forwarded with respect to configured VLANs by using the configuration parameters of

**Note**: VLAN-Memberships of a port are modeled with the container EthSwtPort:EthSwtPortVlanMembership where the EthSwtPortVlanDefaultPriority

If HW supports Rate Policing a policer can be configured using the parameters EthSwtPortRatePolicedTimeInterval, EthSwtPortRatePolicedByteCount,

An example of a rate limit definition might be a maximum number of data Bytes

The policer can either drop the violating frame or block the violating Source based on the MAC-Address depending on the configuration parameter

Another table specifies a port-based modification of the VLAN-ID or an insertion of

Ingress VLAN Modification/Insertion Table

VLAN-ID 2 - - 6 - - - -

In this example, all incoming messages at port one will get the VLAN-ID 2 no matter they already had one before. At port 4, all incoming messages will get a 6 as their VLAN-ID. At the remaining ports, no VLAN-IDs will be inserted and an existing

[SWS\_EthSwt\_00135] ⌈The switch configuration shall support the configuration how

VLANs will be inserted into packets or existing VLANs will be modified by the

VLAN-ID in the Ethernet-message will remain without modification.

configuration EthSwtPortIngressVlanModification.

**7.1.2.6 Priority-Code-Point-Regeneration**

priority regeneration table has to be defined:

1 2 3 4 5 6 7 8

EthSwtPortRatePolicedPriority and EthSwtPortRateVlanMembershipRef.

policing shall only check the Vlan, the Priority can be omitted.

inside the payload allowed to pass over a 5 ms period.

**7.1.2.5 VLAN-modification at ingress side**

the VLAN-ID into the Ethernet message:

It is possible to rate only on Priority configuring no membership reference. If the

The switch configuration shall support the configuration how packets will be

the switch. (see also 10.1.12).

the subcontainer EthSwtPortVlanMembership.

and EthSwtPortVlanForwardingType are configured.

⌋ (SRS\_ETH\_00121, SRS\_ETH\_00114)

**7.1.2.4 Rate Policing on Ingress Side**

EthSwtPortRateViolationAction.

Port Number

⌋ (SRS\_ETH\_00121)

[SWS\_EthSwt\_00134] ⌈

24 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

Within the VLAN-tag, the PCP-field (priority code point) is another parameter which can be modified at an ingress port of an Ethernet switch. For this purpose a so-called

Priority Regeneration Table Ingress PCP 0 1 2 3 4 5 6 7

[SWS\_EthSwt\_00178] ⌈ The switch configuration shall support the configuration how the PCP field of incoming packets will be modified before they are forwarded to the egress port, i.e. a priority regeneration table can be configured (Please also refer to

[SWS\_EthSwt\_00179] ⌈ The switch configuration shall support the configuration of a default traffic class for incoming frames (Please also refer to ECUC\_EthSwt\_00023).

To drop all untagged frames at the ingress side of the port the parameter EthSwtPortIngressDropUntagged need be set to TRUE and the parameters EthSwtPortIngressDefaultVlan and EthSwtPortIngressDefaultPriority need not be set by setting the multiplicity of both parameters to 0. To add a Default Tag to the untagged frame the parameter EthSwtPortIngressDropUntagged need be set to FALSE and the parameters EthSwtPortIngressDefaultVlan and

To forward untagged frames from ingress to egress side the parameter EthSwtPortIngressDropUntagged need be set to FALSE and the parameters EthSwtPortIngressDefaultVlan and if EthSwtPortIngressDefaultPriority can be set according to internal forwarding rules. This Default Vlan than needs to be configured to be untagged on the egress port by EthSwtPortVlanForwardingType set to

**Note**: The handling of untagged frames by the HW is expected to be located before all other modifications of the VLan and the Priority and before the Traffic Class

**7.1.2.9 Behavior in case of double tagged frames in a VLAN network** [SWS\_EthSwt\_00233]⌈ The Switch Driver shall support the configuration of

EthSwtDropDoubleTagged if the Switch hardware supports dropping of double

dropping double tagged frames via the configuration parameter

**Table 1In this table, the "Ingress PCP" is mapped to the "Regenerated PCP".**

**7.1.2.8 Behavior in case of untagged frames in a VLAN network**

 tag all untagged frames with a default Vlan and default priority. **Implementation Hint**: If there is a Vlan-Tag there is also a priority.

Drop all untagged frames at ingreess side of the port

EthSwtPortIngressDefaultPriority need be set to the intended tag.

ECUC\_EthSwt\_00057 to ECUC\_EthSwt\_00059.

There are three ways to handle untagged frames:

**7.1.2.7 Direct Traffic Class Assignement**

0 1 2 3 4 5 6 7

Regenerated

⌋ (SRS\_ETH\_00121)

⌋ (SRS\_ETH\_00121)

forward untagged

ETHSWT\_SENT\_UNTAGGED.

tagged frames. ⌋ (SRS\_Eth\_00114)

assignement.

PCP

25 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

26 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

**7.1.2.10 Switch Management support**

EthSwt\_EthRxProcessFrame(),

EthSwt\_EthTxPrepareFrame(),

 EthSwt\_EthTxProcessFrame() and EthSwt\_EthTxFinishedIndication()

EthSwt\_SetMgmtInfo(),

specific communication attributes.

EthSwt\_EthRxProcessFrame(),

EthSwt\_EthTxPrepareFrame(),

 EthSwt\_EthTxProcessFrame() and EthSwt\_EthTxFinishedIndication()

EthSwt\_SetMgmtInfo(),

 EthSwt\_EthRxFinishedIndication(), EthSwt\_EthTxAdaptBufferLength(),

SRS\_ETH\_00125 )

⌋ (SRS\_ETH\_00125)

(SRS\_ETH\_00125)

synchronization or path-delay measurement frame.

 EthSwt\_EthRxFinishedIndication(), EthSwt\_EthTxAdaptBufferLength(),

Switch Management enables the possibility to control an Ethernet frame regarding a Switch-Port specific ingress and egress handling as well as providing a Switch-Port specific timestamp. This functionality is essential for other BSW modules, in particular for EthTSyn, which requires Port specific information associated to a time

For an introduction of the basic HW architecture and interaction, please refer to [\[7\]](#page-8-6) .

[SWS\_EthSwt\_00240]⌈ The Switch driver shall offer Switch management APIs

if EthSwtManagementSupportApi is set to TRUE .⌋ ( SRS\_BSW\_00171,

[SWS\_EthSwt\_00241]⌈ The Switch Driver management APIs

[SWS\_EthSwt\_00242]⌈ The Switch Driver management APIs

call of EthSwt\_EthTxProcessFrame().⌋ (SRS\_ETH\_00125)

available within the time specified in the configuration parameter

**Note:** Switch management APIs support the EthIf to gather / modify Switch-Port

shall support the Ethernet Driver to gather the Switch specific management information out of an Ethernet frame for reception or to prepare an Ethernet frame for management mode conformant frame transmission, e.g. the egress route of a frame.

EthSwt\_EthTxProcessFrame() and EthSwt\_EthTxFinishedIndication() shall return immediately, if EthSwt\_SetMgmtInfo() has not been called before a

[SWS\_EthSwt\_00282]⌈ If the management information for reception will not be

NULL before calling the function EthIf\_SwitchMgmtInfoIndication().⌋

EthSwtMgmtInfoIndicationTimeout , the pointer MgmtInfoPtr shall be set to

**7.1.2.11 Global Time support**

SRS\_BSW\_00171, SRS\_ETH\_00125)

is set to TRUE.⌋( SRS\_ETH\_00125)

configuration.

(SRS\_Eth\_00126)

**7.1.2.12 Verification of Configuration**

2. Verify the switch configuration

reconfigured.

of the host controller.

**For more details regarding time measurement with Switches, please refer to [\[8\].](#page-8-7)**

time stamps if EthSwtPortTimeStampSupport of the port is set to TRUE.⌋ (

switch driver shall enable the time-stamping for all his ports where EthSwtPortTimeStampSupport is set to TRUE.⌋( SRS\_ETH\_00125)

switch driver shall enable the time-stamping for this port if

of port specific ingress and egress timestamps using the APIs EthIf\_SwitchIngressTimeStampIndication and

management support functionality within the Switch device.

the steps inside the function are implementation specific.

using the optional function EthSwt\_SetForwardingMode.

[SWS\_EthSwt\_00243]⌈ The Switch driver shall access the port specific hardware

[SWS\_EthSwt\_00244]⌈ If EthSwt\_EnableTimeStamp is called for a SwitchIdx, the

[SWS\_EthSwt\_00378]⌈ If EthSwt\_PortEnableTimeStamp is called for a PortIdx, the

[SWS\_EthSwt\_00245]⌈ The Switch driver shall inform the EthIf about the availability

EthIf\_SwitchEgressTimeStampIndication, if EthSwtGlobalTimeSupportApi

**Note:** Global Time support typically requires the activation of the Switch

There are some situations where the Host controller needs to verify the Switch

[SWS\_EthSwt\_00292]⌈ If the parameter EthSwtVerifyConfigApi is set to TRUE the

**Implementation hint:** As Switch configuration is highly HW-Architecture dependent

In some use cases, it is necessary to stop frame forwarding during the verification

1. Stop frame forwarding by calling EthSwt\_SetForwardingMode(FALSE).

3. In case the switch configuration is valid then frame forwarding shall be

enabled by calling EthSwt\_SetForwardingMode(TRUE).(if disabled in step 1) 4. In case the switch configuration is not valid then the switch shall be reset and

The function EthSwt\_VerifyConfig could for example do the following steps:

function EthSwt\_VerifyConfig shall be used to verify switch configuration.⌋

EthSwtPortTimeStampSupport is set to TRUE for this port.⌋ ( SRS\_ETH\_00125)

27 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

**Note**: Please note that a reset of the Host Controller does not necessarily need a reset of the connected Switch HW. This needs to be evaluated individually very carefully as a reset raises the risk of uncontrolled communication during reset phase

**Note**: The Verification of the Switch Configuration as described above is just an example how and when this Verification may be done. It is very dependent on the used switch HW as well as the individual HW-Architecture and even Power supply and Reset strategy of the Switch of the ECU how the Configuration is verified or even how it can be verified. The only thing what this Module specifies is the interface to the

If configured, the Ethernet Switch Driver provides following interfaces to apply

The Availabiliy of these functions is strongly depending on the possibilities of the

[SWS\_EthSwt\_00376]⌈ If EthSwtLowPowerModeSupport is set to TRUE and at least one EthSwtPort of a Ethernet switch is enabled and the corresponding Ethernet switch HW is in an inactive or low power mode the Ethernet switch HW shall be set to

[SWS\_EthSwt\_00377]⌈ If EthSwtLowPowerModeSupport is set to TRUE and no EthSwtPort for a certain Ethernet switch is enabled, the corresponding Ethernet

Section 7.2 "Error Handling" of the document "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which

Based on this foundation, the following section specifies particular errors arranged in

an active mode in which forwarding of Ethernet frames is possible.⌋ ()

<span id="page-27-0"></span>switch HW shall be set to an inactive or low power mode.⌋ ()

upper layer to apply some verification on the switch configuration.

**7.1.2.13 Testing and Diagnostic of Switch Ports**

Testing and diagnostic functionalities EthSwt\_GetPortSignalQuality EthSwt\_GetPortIdentifier EthSwt\_GetSwitchIdentifier

 EthSwt\_GetPortMirrorState EthSwt\_SetPortMirrorState EthSwt\_SetPortTestMode

EthSwt\_SetPortTxMode

 EthSwt\_GetCfgDataRaw EthSwt\_GetCfgDataInfo

**7.2 Error Classifications**

may occur in BSW modules.

**7.2.1 Development Errors**

<span id="page-27-1"></span>the respective subsections below

**[SWS\_EthSwt\_00001]** Development Error Types⌈

used Transceiver-(Phy)-HW.

EthSwt\_SetPortLoopbackMode

**7.1.2.14 Low Power Mode Support**

 EthSwt\_WritePortMirrorConfiguration EthSwt\_ReadPortMirrorConfiguration

EthSwt\_GetPortCableDiagnosticsResult

28 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

ETHSWT\_E\_INV\_API 0x05

*Type or error Related error code Value* 

Invalid switch index ETHSWT\_E\_INV\_SWITCH\_IDX 0x01 EthSwt module was not initialized ETHSWT\_E\_UNINIT 0x02 Invalid pointer in parameter list ETHSWT\_E\_PARAM\_POINTER 0x03

Invalid switch port index ETHSWT\_E\_INV\_SWITCHPORT\_IDX 0x06 Invalid Controller Index ETHSWT\_E\_INV\_CTRL\_IDX 0x07 Invalid input parameter ETHSWT\_E\_INV\_PARAM 0x08 Invalid configuration ETHSWT\_E\_INIT\_FAILED 0x09

If development error detection is enabled, the function EthSwt\_Init shall check the parameter CfgPtr for being valid. If the check fails, EthSwt\_Init shall raise the development error ETHSWT\_E\_INIT\_FAILED. Note: Please note that in case of variant pre-compile NULL\_PTR is allowed.⌋( SRS\_BSW\_323, SRS\_BSW\_369)

[SWS\_EthSwt\_00164] ⌈The switch driver shall check whether the lower layer driver, i.e. the EthTrcv provides the APIs which can be called by an upper layer module

(EthIf) of the switch driver and will be forwarded to the lower layer. In case of missing APIs, the switch driver shall raise the development error ETHSWT\_E\_INV\_API if APIs are missing in the lower layer module.⌋(SRS\_BSW\_00369, SRS\_BSW\_00386,

**Note**: This check will be performed upon calling a certain API. For this check the input parameter SwitchPortIdx and a configuration table which needs to be derived from the configuration of the Ethernet transceiver drivers which are attached to the Ethernet switch driver are necessary. This functionality is necessary if development error tracing is activated. This check is necessary because an Ethernet switch driver API can be called by an upper layer module with the argument SwitchPortIdx. This value of this SwitchPortIdx can be in a valid range, but some Ethernet transceiver driver which are used by the switch driver support the API and some do not support

this API. In order to resolve this conflict, this check has been implemented.

EthTrcv\_SetTransceiverMode() API of the indexed transceiver driver is available by checking whether for this SwitchPortIdx the corresponding EthTrcv API is available. If this is not the case, the function shall return E\_NOT\_OK and if development error tracing is activated by EthSwtDevErrorDetect the ETHSWT\_E\_INV\_API shall be raised.⌋ (SRS\_BSW\_00413, SRS\_BSW\_323, SRS\_BSW\_369, SRS\_ETH\_00118)

The function EthSwt\_SetSwitchPortMode shall check whether the

The function EthSwt\_GetSwitchPortMode shall check whether the

Invalid API which is not available by

another module

⌋ (SRS\_BSW\_00385 )

[SWS\_EthSwt\_00009] ⌈

SRS\_ETH\_00118)

[SWS\_EthSwt\_00156] ⌈

[SWS\_EthSwt\_00157] ⌈

29 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

EthTrcv\_GetTransceiverMode() API of the indexed transceiver driver is available by checking whether for this SwitchPortIdx the corresponding EthTrcv API is available. If this is not the case, the function shall return E\_NOT\_OK and if development error

AUTOSAR CP Release 4.3.1

*[hex]*

tracing is activated by EthSwtDevErrorDetect the ETHSWT\_E\_INV\_API shall be raised.⌋ (SRS\_BSW\_00413, SRS\_BSW\_323, SRS\_BSW\_369, SRS\_ETH\_00118)

[SWS\_EthSwt\_00386] ⌈ If development error detection is enabled, all functions except EthSwt\_Init shall check that the service EthSwt\_Init was previously called. If the check fails, the function shall raise the development error ETHSWT\_E\_UNINIT.

[SWS\_EthSwt\_00387] ⌈ If development error detection is enabled, all functions with input parameter SwitchIdx shall check the parameter for being valid. If the check

[SWS\_EthSwt\_00389]⌈ If development error detection is enabled, all functions with input parameter SwitchPortIdx or PortIdx shall check the parameter for being valid. If

[SWS\_EthSwt\_00390]⌈ If development error detection is enabled, all functions with input parameter CtrlIdx shall check the parameter for being valid. If the check fails, the functions shall raise the development error ETHSWT\_E\_INV\_CTRL\_IDX. ⌋

[SWS\_EthSwt\_00391]⌈ If development error detection is enabled, all functions with input parameter BufIdx shall check the parameter for being valid. If the check fails,

[SWS\_EthSwt\_00392]⌈ If development error detection is enabled, all functions with inout or output pointer parameter shall check the parameter for being valid. If the

EthSwtDevErrorDetect, the functions which call an Ethernet Transceiver API and do not obtain the functionality directly from the switch port interface shall check whether

the API of the indexed transceiver driver is available. If this is not the case, the

the functions shall raise the development error ETHSWT\_E\_INV\_PARAM. ⌋

⌋ ( SRS\_BSW\_00350)

(SRS\_BSW\_00350)

(SRS\_BSW\_00350)

SRS\_BSW\_00350)

[SWS\_EthSwt\_00154] ⌈

fails, the functions shall raise the development error ETHSWT\_E\_INV\_SWITCH\_IDX.⌋ ( SRS\_BSW\_00350)

the check fails, the functions shall raise the development error ETHSWT\_E\_INV\_SWITCHPORT\_IDX⌋ (SRS\_BSW\_00350)

check fails, the functions shall raise the development error ETHSWT\_E\_PARAM\_POINTER.⌋ ( SRS\_BSW\_00350)

[SWS\_EthSwt\_00393]⌈ If development error tracing is activated by

functions shall raise the development error ETHSWT\_E\_INV\_API.⌋ (

EthSwtDevErrorDetect the ETHSWT\_E\_INV\_API shall be raised.⌋

30 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

The function EthSwt\_GetLinkState shall check whether the EthTrcv\_GetLinkState()

SwitchPortIdx the corresponding EthTrcv API is available. If this is not the case, the function shall return E\_NOT\_OK and if development error tracing is activated by

API of the indexed transceiver driver is available by checking whether for this

(SRS\_ETH\_00118, SRS\_ETH\_00119, SRS\_BSW\_00413, SRS\_BSW\_323,

SRS\_BSW\_369)

<span id="page-30-0"></span>**7.2.2 Runtime Errors**

**7.2.3 Transient Faults**

<span id="page-30-1"></span>There are no runtime errors.

<span id="page-30-2"></span>There are no transient errors.

<span id="page-30-3"></span>There are no production errors.

**7.2.5 Extended Production Errors**

*Error Name:* ETHSWT\_E\_ACCESS

*Short Description:* Ethernet Switch Access Failure

accessible.

*Error Name:* ETHSWT\_E\_SYNCPORT2PHY

Mode.

**7.2.4 Production Errors**

**[SWS\_EthSwt\_00113]**⌈

*Recommended DTC:* N/A

*Secondary Parameters:* N/A *Time Required:* N/A *Monitor Frequency* N/A *MIL illumination:* N/A ⌋ (SRS\_BSW\_00385)

[SWS\_EthSwt\_00395]⌈

*Recommended DTC:* N/A

*Detection Criteria:*

31 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

*Detection Criteria:* Fail When getting the Ethernet switch port mode together with

*Short Description:* Ethernet switch port and the referenced Ethernet transceiver

switch driver detected an inconsistent state between

Ethernet switch port and the referenced Ethernet transceiver

*Long Description:* While getting the Ethernet switch port mode, the Ethernet

are in contradicting modes.

*Long Description:* This production error shall be issued when the switch is not

Fail When access to the Ethernet Switch fails the module shall

DEM\_EVENT\_STATUS\_PREFAILED to DEM. Pass When access to the Ethernet Switch succeeds the module

report the extended production error with event status

shall report the extended production error with event status DEM\_EVENT\_STATUS\_PREPASSED to DEM.

the Ethernet transceiver mode and the mode of the two referenced modules was found inconsistent the module shall report the extended production error with event status DEM\_EVENT\_STATUS\_PREFAILED to DEM.

the Ethernet transceiver mode and the mode of the two referenced modules was found consistent the module shall report the extended production error with event status DEM\_EVENT\_STATUS\_PREPASSED to DEM.

Pass When getting the Ethernet switch port mode together with

*Secondary Parameters:* N/A *Time Required:* N/A *Monitor Frequency* N/A *MIL illumination:* N/A ⌋ (SRS\_BSW\_00385)

32 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

<span id="page-32-0"></span>**8 API specification**

<span id="page-32-1"></span>**8.1 Imported types** 

**[SWS\_EthSwt\_00002]** ⌈

*Module Imported Type* Dem Dem\_EventIdType

Eth\_GeneralTypes EthTrcv\_BaudRateType

This chapter lists all types included from the following files:

Dem\_EventStatusType

Eth\_BufIdxType Eth\_CounterType Eth\_DataType Eth\_MacVlanType Eth\_RxStatsType Eth\_TimeStampType

Eth\_TxStatsType

Spi\_ChannelType Spi\_DataBufferType Spi\_NumberOfDataType Spi\_SequenceType

Std\_VersionInfoType

NvM NvM\_BlockIdType

Std\_Types Std\_ReturnType

**8.2 Type definitions**

<span id="page-32-3"></span>declarations. ⌋( SRS\_BSW\_00456)

*Name:* EthSwt\_StateType *Type:* Enumeration

[SWS\_EthSwt\_00003] ⌈

**8.2.1 EthSwt\_StateType**

**[SWS\_EthSwt\_00123]** ⌈

<span id="page-32-2"></span>⌋ ()

Spi Spi\_AsyncModeType

EthTrcv\_CableDiagResultType EthTrcv\_DuplexModeType EthTrcv\_LinkStateType EthTrcv\_ModeType

EthTrcv\_PhyLoopbackModeType EthTrcv\_PhyTestModeType EthTrcv\_PhyTxModeType

Eth\_TxErrorCounterValuesType

NvM\_RequestResultType

33 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

*Range:* ETHSWT\_STATE\_UNINIT 0x00 Switch is not yet configured

EthSwt.h shall include Eth\_GeneralTypes.h for include of general Ethernet stack type

must not learn new MAC addresses

hardware learning is disabled and the switch forwards packets with an unknown

learns new MAC addresses

source address to a host CPU

configuration, 0x01 - 0x0FF == set

ETHSWT\_STATE\_INIT 0x01 Switch is configured ETHSWT\_STATE\_ACTIVE 0x02 Switch is active

available for debugging.

*Element:* void implementation

<span id="page-33-0"></span>⌋ (SRS\_BSW\_00406)

**8.2.2 EthSwt\_ConfigType**

*Type:* Structure

*Name:* EthSwt\_ConfigType

**8.2.3 EthSwt\_MacLearningType**

*Name:* EthSwt\_MacLearningType

*Description:* The interpretation of this value

*Name:* EthSwt\_MgmtInfoType

(ports).

*Name:* EthSwt\_PortMirrorCfgType

**8.2.5 EthSwt\_PortMirrorCfgType**

*Element:* uint8 SwitchIdx Switch index

**[SWS\_EthSwt\_00165]** ⌈

<span id="page-33-1"></span>⌋ (SRS\_BSW\_00395)

**[SWS\_EthSwt\_00227]** ⌈

<span id="page-33-2"></span>⌋ (SRS\_ETH\_00087)

**[SWS\_EthSwt\_91002]** ⌈

<span id="page-33-3"></span>⌋ (SRS\_Eth\_00125)

**[SWS\_EthSwt\_91017]** ⌈

*Type:* Structure

*Type:* Structure

**8.2.4 EthSwt\_MgmtInfoType**

*Type:* Enumeration

*Description:* Status supervision used for Development Error Detection. The state shall be

specific

*Range:* ETHSWT\_MACLEARNING\_HWDISABLED --If hardware learning disabled, the switch

*Description:* Implementation specific structure of the post build configuration.

--

ETHSWT\_MACLEARNING\_HWENABLED --If hardware learning enabled, the switch

ETHSWT\_MACLEARNING\_SWENABLED --If software learning enabled, the

34 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

*Element:* uint8 SetSelection specifies the type selection 0x00== free

uint8 SwitchPortIdx Port index of the switch *Description:* Type for holding the management information received/transmitted on Switches

number

(0) or Egress (1)

that should be mirrored

that should be mirrored

should be mirrored. E.g.

second frames is mirrored

not endlessly active).

should be mirrored

uint8 TrafficDirection specifies whether the direction is Ingress

uint16 VlanIdFilter Specifies the VLAN address 0..65535 that

uint8 MirroringPacketDivider Divider if only a subset of received frames

uint8 MirroringMode specifies the mode how the mirrored

*Description:* In case of port mirroring it shall be possible to set up port mirroring configurations. It

configuration.

**8.2.6 EthSwt\_PortMirrorStateType**

port.

**8.3 Function definitions**

*Syntax:* void EthSwt\_Init(

)

*Name:* EthSwt\_PortMirrorStateType

*Range:* PORT\_MIRROR\_DISABLED 0x00 port mirroring disabled

<span id="page-34-2"></span>This is a list of functions provided for upper layer modules.

PORT\_MIRROR\_ENABLED 0x01 port mirroring enabled *Description:* It shall be possible to set and get the state (enable / disable) of the ehternet switch

<span id="page-34-0"></span>⌋ (SRS\_ETH\_00123)

**[SWS\_EthSwt\_91020]** ⌈

<span id="page-34-1"></span>⌋ (SRS\_ETH\_00123)

**8.3.1 EthSwt\_Init**

**[SWS\_EthSwt\_00006]** ⌈ *Service name:* EthSwt\_Init

*Service ID[hex]:* 0x01

*Type:* Enumeration

uint16 MirroringTimeout specifies a time constant in seconds after

shall be possible to store different filter packages in the Ethernet switch. The parameter SetSelection set the index for the filter package (0x01 .. 0xFF). Filter packages are accessible by the index. In case SetSelection is set to 0x00, the package use the a free

uint8[6] srcMacAddrFilter Specifies the source MAC address

uint8[6] dstMacAddrFilter Specifies the source MAC address

35 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

const EthSwt\_ConfigType\* CfgPtr

AUTOSAR CP Release 4.3.1

[0..255,0..255,0..255,0..255,0..255,0..255]

[0..255,0..255,0..255,0..255,0..255,0..255]

MirroringPacketDivider = 2 means every

traffic should be tagged : 0x00 == No VLAN retagging; 0x01 == VLAN

the mirroring configuration should be resumed (e.g. ensuring that mirroring is

retagging; 0x03 == VLAN Double tagging

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Parameters (out):* None *Return value:* None

⌋ (SRS\_BSW\_00101)

[SWS\_EthSwt\_00007] ⌈

[SWS\_EthSwt\_00008] ⌈

(SRS\_BSW\_00101)

<span id="page-35-0"></span>**8.3.2 EthSwt\_SwitchInit**

**[SWS\_EthSwt\_00010]** ⌈

*Service ID[hex]:* 0x02

*Parameters (out):* None

[SWS\_EthSwt\_00011]⌈ EthSwt\_SwitchInit shall:

all switch devices.

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Service name:* EthSwt\_SwitchInit

)

None

*Return value:* Std\_ReturnType E\_OK: success

switch shall enter an active state

*Syntax:* Std\_ReturnType EthSwt\_SwitchInit( uint8 SwitchIdx

None

*Description:* Initializes the Ethernet Switch Driver

subsequent API calls. ⌋ (SRS\_BSW\_00101)

*Parameters (inout):*

*Parameters (in):* CfgPtr Points to the implementation specific structure

The function EthSwt\_Init shall store the access to the configuration structure for

The function EthSwt\_Init shall change the state of all switches controlled by this

*Parameters (in):* SwitchIdx Index of the switch within the context of the Ethernet Switch

*Description:* Initializes the indexed swtich with a given configuration for the switch index

configuration, ...) at all ports of the switch and the switch itself.

Ethernet switch shall enter an inactive or low power mode. If

E\_NOT\_OK: switch could not be initialized

Driver

Switch Driver from ETHSWT\_STATE\_UNINIT to ETHSWT\_STATE\_INIT. ⌋

36 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

if necessary configure all configuration parameters (e.g. port structure, VLAN

if necessary perform a soft reset, i.e. resetting the switch via register setting

not via a reset pin. This is hardware dependent and might not be supported by

After resetting the switch and EthSwtLowPowerModeSupport set to TRUE, the

EthSwtLowPowerModeSupport is not defined or set to FALSE the Ethernet

⌋ (SRS\_BSW\_00101)

shall never be switched on during runtime⌋ ()

background task.

during initialization.⌋ ()

[SWS\_EthSwt\_00012]⌈

[SWS\_EthSwt\_00016]⌈

**[SWS\_EthSwt\_00018]** ⌈

*Service ID[hex]:* 0x03

*Parameters (out):* None

*Parameters (in):*

*Parameters (inout):*

*Return value:*

**8.3.3 EthSwt\_SetSwitchPortMode**

)

*Reentrancy:* Non Reentrant

*Service name:* EthSwt\_SetSwitchPortMode

*Sync/Async:* Synchronous /Asynchronous

None

37 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

SwitchPortIdx Index of the port at the addressed switch

SwitchIdx Index of the switch within the context of the Ethernet Switch

PortMode ETHTRCV\_MODE\_DOWN: disable the addressed port at the

ETHTRCV\_MODE\_ACTIVE: enable the addressed port at the

E\_NOT\_OK: The indexed switch port could not be set to

NOTE: Please Note that this function can take a very long time to complete and in this case can not be called by EcuM or BswM. Instead it e.g. could be called from a

[SWS\_EthSwt\_00374]⌈ All Ethernet switch HW ports which are not configured as a EthSwtPort shall be switched off during initialization. This Ethernet switch HW ports

[SWS\_EthSwt\_00375]⌈ All EthSwtPorts shall be set to "ETHTRCV\_MODE\_DOWN"

EthSwt\_SwitchInit shall change the state of the indexed switch from

<span id="page-36-0"></span>through the Ethernet Controller Mii, access through SPI, ... etc.

*Syntax:* Std\_ReturnType EthSwt\_SetSwitchPortMode( uint8 SwitchIdx, uint8 SwitchPortIdx, EthTrcv\_ModeType PortMode

Driver

switch

switch

PortMode

Std\_ReturnType E\_OK: success

ETHSWT\_STATE\_INIT to ETHSWT\_STATE\_ACTIVE. ⌋ (SRS\_BSW\_00101)

The function EthSwt\_SwitchInit shall check the access to the Ethernet Switch hardware, i.e. by trying to read or write registers during the configuration of the switch. If the access to the registers fails, the function shall raise the extended

production error ETHSWT\_E\_ACCESS and return E\_NOT\_OK.⌋( SRS\_BSW\_00386) Note: Access to the Ethernet Switch hardware is device dependent, e.g. access

*Description:* Enables/disables the indexed switch port

the next EthSwt\_MainFunction.(SRS\_ETH\_00118)⌋ ()

development error shall be raised. ⌋ (SRS\_ETH\_00118)

*Syntax:* Std\_ReturnType EthSwt\_GetSwitchPortMode( uint8 SwitchIdx, uint8 SwitchPortIdx,

The function EthSwt\_SetSwitchPortMode() shall put the indexed port of the switch into the specified mode. If EthSwtPort references an EthTrcv then the function EthTrcv\_SetTransceiverMode() of the Ethernet Transceiver Driver shall additionally

[SWS\_EthSwt\_00396]⌈ When calling the function EthSwt\_SetSwitchPortMode() with mode ETHTRCV\_MODE\_DOWN, the EthSwt shall disable the Ethernet switch

[SWS\_EthSwt\_00397]⌈ When calling the function EthSwt\_SetSwitchPortMode(), the function shall check the access to the Ethernet switch driver. If the check fails, the function shall raise the extended production error ETHSWT\_E\_ACCESS and return E\_NOT\_OK, otherwise pass the extended production error ETHSWT\_E\_ACCESS

[SWS\_EthSwt\_00398]⌈ If EthSwtPort does not references an EthTrcv, EthSwt shall indicate a mode of the port by the API EthIf\_SwitchPortModeIndication latest during

The function EthSwt\_SetSwitchPortMode shall be pre compile time configurable

If the switch is already in the requested mode E\_OK shall be returned and no

On/Off by the configuration parameter: EthSwtSetSwitchPortModeApi. ⌋

be called with the corresponding transceiver mode. ⌋ ( SRS\_ETH\_00118)

port directly for reduction of power consumption, if it is possible.⌋ ()

⌋ (SRS\_ETH\_00118) [SWS\_EthSwt\_00019] ⌈

and return E\_OK.⌋ ()

[SWS\_EthSwt\_00022] ⌈

(SRS\_BSW\_00171)

[SWS\_EthSwt\_00023] ⌈

**[SWS\_EthSwt\_00025]** ⌈

*Service ID[hex]:* 0x04

<span id="page-37-0"></span>**8.3.4 EthSwt\_GetSwitchPortMode**

)

*Reentrancy:* Non Reentrant

*Service name:* EthSwt\_GetSwitchPortMode

*Sync/Async:* Synchronous /Asynchronous

38 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

*Parameters (in):* SwitchIdx Index of the switch within the context of the Ethernet Switch

EthTrcv\_ModeType\* SwitchModePtr

ETHTRCV\_MODE\_ACTIVE: the port of the switch is enabled

E\_NOT\_OK: The mode of the indexed switch port could not be

Driver

obtained.

EthSwt\_GetSwitchPortMode shall raise the extended production error

Std\_ReturnType E\_OK: success

*Description:* Obtains the mode of the indexed switch port

ETHSWT\_E\_SYNCPORT2PHY and return E\_NOT\_OK. If EthTrcv\_GetTransceiverMode returns E\_NOT\_OK, the

<span id="page-38-0"></span>**8.3.5 EthSwt\_StartSwitchPortAutoNegotiation**

*Service name:* EthSwt\_StartSwitchPortAutoNegotiation

uint8 SwitchIdx, uint8 SwitchPortIdx

*Parameters (inout):*

*Return value:*

⌋ (SRS\_ETH\_00118)

[SWS\_EthSwt\_00026] ⌈

[SWS\_EthSwt\_00399]⌈

[SWS\_EthSwt\_00029] ⌈

(SRS\_BSW\_00171)

**[SWS\_EthSwt\_00031]** ⌈

*Service ID[hex]:* 0x05

)

*Reentrancy:* Non Reentrant

*Sync/Async:* Asynchronous /Asynchronous

⌋()

E\_OK.⌋()

None

Transceiver Driver. ⌋ (SRS\_ETH\_00118)

SwitchPortIdx Index of the port at the addressed switch

*Parameters (out):* SwitchModePtr ETHTRCV\_MODE\_DOWN: the port of the switch is disabled

The function EthSwt\_GetSwitchPortMode shall read the mode of the indexed port of the switch. If EthSwtPort references an EthTrcv then the function shall additionally call the corresponding function EthTrcv\_GetTransceiverMode of the Ethernet

If the obtained modes of the EthSwtPort and the EthTrcv are not aligned, the function

EthSwt\_GetSwitchPortMode shall also return E\_NOT\_OK without raising an error.

[SWS\_EthSwt\_00400]⌈ If the function EthSwt\_GetSwitchPortMode() is called, the function shall check the access to the Ethernet Switch Driver. If the check fails, the function shall raise the extended production error ETHSWT\_E\_ACCESS and return E\_NOT\_OK, otherwise pass the production error ETHSWT\_E\_ACCESS and return

The function EthSwt\_GetSwitchPortMode shall be pre compile time configurable

*Syntax:* Std\_ReturnType EthSwt\_StartSwitchPortAutoNegotiation(

On/Off by the configuration parameter: EthSwtGetSwitchPortModeApi. ⌋

39 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

SwitchIdx Index of the switch within the context of the Ethernet Switch

E\_NOT\_OK: Automatic negotiation could not be started for the

Driver

Std\_ReturnType E\_OK: success

*Description:* Starts the auto-negotiation of the indexed switch port

configurable On/Off by the configuration parameter:

EthSwtStartSwitchPortAutoNegotiationApi. ⌋ (SRS\_BSW\_00171)

SwitchPortIdx Index of the port at the addressed switch

indexed switch port.

The function EthSwt\_StartSwitchPortAutoNegotiation shall restart the automatic negotiation of the used transmission parameters of the referenced Ethernet transceiver driver by calling the function EthTrcv\_StartAutoNegotiation().⌋

The function EthSwt\_StartSwitchPortAutoNegotiation shall be pre compile time

*Parameters (in):*

*Parameters (out):* None

⌋ (SRS\_ETH\_00087)

(SRS\_ETH\_00087)

[SWS\_EthSwt\_00035] ⌈

[SWS\_EthSwt\_00032] ⌈

None

*Parameters (inout):*

*Return value:*

40 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

41 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

EthTrcv\_BaudRateType\* BaudRatePtr

<span id="page-40-0"></span>**8.3.6 EthSwt\_GetLinkState**

*Service name:* EthSwt\_GetLinkState

)

*Reentrancy:* Non Reentrant

*Sync/Async:* Synchronous /Asynchronous

None

port. ⌋ (SRS\_ETH\_00118, SRS\_ETH\_00119)

*Syntax:* Std\_ReturnType EthSwt\_GetLinkState( uint8 SwitchIdx, uint8 SwitchPortIdx,

Driver

obtained

Std\_ReturnType E\_OK: success

*Description:* Obtains the link state of the indexed switch port

EthTrcv\_LinkStateType\* LinkStatePtr

SwitchPortIdx Index of the port at the addressed switch

*Parameters (out):* LinkStatePtr ETHSWT\_LINK\_STATE\_DOWN: Switch port is disconnected

The function EthSwt\_GetLinkState shall read the current (link) state of the indexed switch port. If the indexed Ethernet port references an Ethernet transceiver, the link state shall be obtained by calling the function EthTrcv\_GetLinkState() of the Ethernet

Ethernet transceiver, the state shall be obtained from the MAC interface of the Switch

The function EthSwt\_GetLinkState shall be pre compile time configurable On/Off by

Transceiver Driver. If the indexed Ethernet Switch port does not reference an

the configuration parameter: EthSwtGetLinkStateApi. ⌋ (SRS\_BSW\_00171)

SwitchIdx Index of the switch within the context of the Ethernet Switch

ETHSWT\_LINK\_STATE\_ACTIVE: Switch port is connected

E\_NOT\_OK: Link state of the indexed switch port could not be

**[SWS\_EthSwt\_00037]** ⌈

*Service ID[hex]:* 0x06

*Parameters (in):*

*Parameters (inout):*

*Return value:*

⌋ (SRS\_ETH\_00119)

[SWS\_EthSwt\_00038] ⌈

[SWS\_EthSwt\_00042] ⌈

<span id="page-40-1"></span>**8.3.7 EthSwt\_GetBaudRate**

*Service name:* EthSwt\_GetBaudRate

)

*Syntax:* Std\_ReturnType EthSwt\_GetBaudRate( uint8 SwitchIdx, uint8 SwitchPortIdx,

**[SWS\_EthSwt\_00044]** ⌈

*Service ID[hex]:* 0x07

SwitchIdx Index of the switch within the context of the Ethernet Switch

ETHTRCV\_BAUD\_RATE\_100MBIT: 100MBit connection ETHTRCV\_BAUD\_RATE\_1000MBIT: 1000MBit connection

E\_NOT\_OK: Baud rate of the indexed switch port could not be

BaudRatePtr ETHTRCV\_BAUD\_RATE\_10MBIT: 10MBit connection

*Sync/Async:* Synchronous /Asynchronous

None

Driver

Std\_ReturnType E\_OK: success

*Description:* Obtains the baud rate of the indexed switch port

obtained

SwitchPortIdx Index of the port at the addressed switch

The function EthSwt\_GetBaudRate() shall read the current baud rate of the indexed switch port. If the indexed Ethernet port reference an Ethernet transceiver, the baud

Ethernet transceiver, the baud rate shall be obtained from the MAC interface of the

The function EthSwt\_GetBaudRate shall be pre compile time configurable On/Off by

EthTrcv\_DuplexModeType\* DuplexModePtr

SwitchPortIdx Index of the port at the addressed switch

*Parameters (out):* DuplexModePtr ETHTRCV\_DUPLEX\_MODE\_HALF: half duplex connections

SwitchIdx Index of the switch within the context of the Ethernet Switch

ETHTRCV\_DUPLEXMODE\_FULL: full duplex connection

E\_NOT\_OK: duplex mode of the indexed switch port could not be

rate shall be obtained by the function EthTrcv\_GetBaudRate() of the Ethernet Transceiver Driver. If the indexed Ethernet Switch port does not reference an

the configuration parameter: EthSwtGetBaudRateApi. ⌋ (SRS\_BSW\_00171)

*Reentrancy:* Non Reentrant

*Parameters (in):*

*Parameters (out):*

⌋ (SRS\_ETH\_00118)

[SWS\_EthSwt\_00045] ⌈

[SWS\_EthSwt\_00049] ⌈

**[SWS\_EthSwt\_00051]** ⌈

*Service ID[hex]:* 0x08

*Parameters (in):*

*Parameters (inout):*

*Return value:*

⌋ (SRS\_ETH\_00118)

Switch port.⌋ (SRS\_ETH\_00118)

<span id="page-41-0"></span>**8.3.8 EthSwt\_GetDuplexMode**

*Service name:* EthSwt\_GetDuplexMode

)

*Reentrancy:* Non Reentrant

*Sync/Async:* Synchronous /Asynchronous

None

*Syntax:* Std\_ReturnType EthSwt\_GetDuplexMode( uint8 SwitchIdx, uint8 SwitchPortIdx,

Driver

obtained

Std\_ReturnType E\_OK: success

*Description:* Obtains the duplex mode of the indexed switch port

*Return value:*

*Parameters (inout):*

42 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

43 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

The function EthSwt\_GetPortMacAddr shall be pre compile time configurable On/Off by the configuration parameter: EthSwtGetPortMacAddrApi. ⌋ (SRS\_BSW\_00171)

The function EthSwt\_GetDuplexMode() shall read the current duplex mode of the indexed switch port. If the indexed Ethernet port reference an Ethernet transceiver, the duplex mode shall be obtained by calling the function EthTrcv\_ GetDuplexMode()

of the Ethernet Transceiver Driver. If the indexed Ethernet Switch port does not reference an Ethernet transceiver, the duplex mode shall be obtained from the MAC

The function EthSwt\_GetDuplexMode shall be pre compile time configurable On/Off by the configuration parameter: EthSwtGetDuplexModeApi. ⌋ (SRS\_BSW\_00171)

MacAddrPtr MAC-address for which a switch port is searched over which

E\_NOT\_OK: multiple ports were found

reached. The result might be used for a DHCP-server which will need the port/MAC-resolution. If for the PortIdxPtr the maximal possible value (255) is returned the given MAC address cannot be reached via a port of this switch. If

the node with this MAC-address can be reached.

[SWS\_EthSwt\_00052] ⌈

[SWS\_EthSwt\_00056] ⌈

**[SWS\_EthSwt\_00060]** ⌈

*Service ID[hex]:* 0x09

⌋ (SRS\_ETH\_00087)

[SWS\_EthSwt\_00061] ⌈

[SWS\_EthSwt\_00230] ⌈

*Parameters (in):*

*Parameters (inout):*

<span id="page-42-0"></span>**8.3.9 EthSwt\_GetPortMacAddr**

*Service name:* EthSwt\_GetPortMacAddr

)

*Reentrancy:* Non Reentrant

*Sync/Async:* Synchronous /Asynchronous

None

*Syntax:* Std\_ReturnType EthSwt\_GetPortMacAddr(

*Parameters (out):* PortIdxPtr Pointer to the port index

*Return value:* Std\_ReturnType E\_OK: success

uint8\* PortIdxPtr

const uint8\* MacAddrPtr, const uint8\* SwitchIdxPtr,

SwitchIdxPtr Pointer to the switch index

*Description:* Obtains the port over which this MAC-address at the indexed switch can be

multiple ports were found the API returns E\_NOT\_OK.

The function EthSwt\_GetPortMacAddr shall return the switch and port index over which the given MAC-address is reachable. If for the PortIdxPtr the maximal possible value (255) is returned the given MAC address cannot be reached via a port of this switch. If multiple ports were found the API returns E\_NOT\_OK. ⌋ (SRS\_ETH\_00087)

interface of the Switch port.⌋ (SRS\_ETH\_00118)

<span id="page-43-0"></span>**8.3.10 EthSwt\_GetArlTable**

*Service name:* EthSwt\_GetArlTable

)

*Reentrancy:* Non Reentrant

*Sync/Async:* Synchronous /Asynchronous

*Return value:* Std\_ReturnType E\_OK: success

NULL\_PTR in this case.

VLAN-ID and port for the indexed switch. ⌋ (SRS\_ETH\_00087)

*Syntax:* Std\_ReturnType EthSwt\_GetArlTable( uint8 switchIdx,

uint16\* numberOfElements,

Eth\_MacVlanType\* arlTableListPointer

*Parameters (in):* switchIdx Index of the switch within the context of the Ethernet Switch

the EthSwitch module.

the arlTable

*Description:* Obtains the address resolution table of a switch and copies the list into a user

The function EthSwt\_GetArlTable shall provide a list of structs with MAC-address,

If the numberOfElements is greater 0x00, the arlTableListPointer shall be filled with up to numberOfElements elements. numberOfElements shall return the number of

numberOfElements if the numberOfElements is set to 0x00. In this case no data will

The function EthSwt\_GetArlTable shall be pre compile time configurable On/Off by

the configuration parameter: EthSwtGetArlTableApi. ⌋ (SRS\_BSW\_00171)

[SWS\_EthSwt\_00235]⌈ The EthSwt\_GetArlTable API shall return only the

be copied and a NULLPTR can be used for the arlTableListPointer.⌋ (

numberOfElements In: Maximum number of elements which can be written into

arlTableListPointer Returns a pointer to the memory where the ARL table of

VLAN-ID and port shall be stored.

provided buffer. The function will copy all or numberOfElements into the output list. If input value of numberOfElements is 0 the function will not copy any data but only return the number of valid entries in the cache. arlTableListPointer may be

Out: Number of elements which are currently available in

the switch consisting of a list of structs with MAC-address,

E\_NOT\_OK: requested switchIdx is not valid or inactive

Driver

**[SWS\_EthSwt\_00111]** ⌈

*Service ID[hex]:* 0x0a

*Parameters (inout):*

*Parameters (out):*

⌋ (SRS\_ETH\_00087)

[SWS\_EthSwt\_00228] ⌈

[SWS\_EthSwt\_00197] ⌈

SRS\_ETH\_00087)

[SWS\_EthSwt\_00229] ⌈

copied elements. ⌋ (SRS\_ETH\_00087)

44 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

E\_NOT\_OK: buffer level could not be obtained

<span id="page-44-0"></span>**8.3.11 EthSwt\_GetBufferLevel**

*Service name:* EthSwt\_GetBufferLevel

)

*Reentrancy:* Non Reentrant

*Sync/Async:* Synchronous /Asynchronous

None

buffer of the switch. ⌋ (SRS\_ETH\_00119)

<span id="page-44-1"></span>**8.3.12 EthSwt\_GetCounterValues**

*Service name:* EthSwt\_GetCounterValues

)

None

*Return value:* Std\_ReturnType E\_OK: success

*Syntax:* Std\_ReturnType EthSwt\_GetCounterValues( uint8 SwitchIdx, uint8 SwitchPortIdx,

Eth\_CounterType\* CounterPtr

Driver

*Syntax:* Std\_ReturnType EthSwt\_GetBufferLevel( uint8 SwitchIdx,

*Return value:* Std\_ReturnType E\_OK: success

uint32\* SwitchBufferLevelPtr

*Parameters (in):* SwitchIdx Index of the switch within the context of the Ethernet

*Parameters (out):* SwitchBufferLevelPtr The interpretation of this value is switch dependent

*Description:* Reads the buffer level of the corresponding switch. Whether this buffer level is one

is technology dependent. This API will be called, e.g. by a CDD

The function EthSwt\_GetBufferLevel shall read the buffer level of the currently used

The function EthSwt\_GetBufferLevel shall be pre compile time configurable On/Off by the configuration parameter: EthSwtGetBufferLevelApi. ⌋ (SRS\_BSW\_00171)

Switch Driver

value for the entire switch (shared memory) or one value for each port at a switch

SwitchIdx Index of the switch within the context of the Ethernet Switch

E\_NOT\_OK: counter values read failure

**[SWS\_EthSwt\_00079]** ⌈

*Service ID[hex]:* 0x0b

⌋ (SRS\_ETH\_00119)

[SWS\_EthSwt\_00080] ⌈

[SWS\_EthSwt\_00084] ⌈

**[SWS\_EthSwt\_00231]** ⌈

*Service ID[hex]:* 0x0c

*Parameters (in):*

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Parameters (inout):*

45 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

*Description:* Reads a list with drop counter values of the corresponding port of the switch. The meaning of these values is described at Eth\_CounterType.

SwitchPortIdx Index of the port at the addressed switch

*Parameters (out):* CounterPtr counter values according to IETF RFC 1757, RFC 1643 and RFC 2233.

⌋ (SRS\_Eth\_00128)

[SWS\_EthSwt\_00106] ⌈

[SWS\_EthSwt\_00109] ⌈

<span id="page-45-0"></span>(SRS\_BSW\_00171)

**8.3.13 EthSwt\_GetRxStats**

*Service name:* EthSwt\_GetRxStats

)

*Reentrancy:* Non Reentrant

*Sync/Async:* Synchronous /Asynchronous

None

IETF RFC2819. ⌋( SRS\_ETH\_00128)

*Return value:* Std\_ReturnType E\_OK: success

**[SWS\_EthSwt\_00198]** ⌈

*Service ID[hex]:* 0x0d

*Parameters (in):*

⌋ (SRS\_Eth\_00128)

[SWS\_EthSwt\_00202] ⌈

**8.3.14 EthSwt\_GetTxStats**

*Service name:* EthSwt\_GetTxStats

**[SWS\_EthSwt\_91001]** ⌈

*Parameters (inout):*

Eth\_CounterType.⌋(SRS\_ETH\_00128)

EthSwt\_GetCounterValues shall read a list with drop counter values of the corresponding port of the switch. The meaning of these values is described at

The function EthSwt\_ GetCounterValues shall be pre compile time configurable

SwitchIdx Index of the switch within the context of the Ethernet Switch

Monitoring Management Information Base)

E\_NOT\_OK: drop counter could not be obtained

On/Off by the configuration parameter: EthSwtGetDropCountApi. ⌋

*Syntax:* Std\_ReturnType EthSwt\_GetRxStats(

uint8 SwitchIdx, uint8 SwitchPortIdx, Eth\_RxStatsType\* RxStats

Driver

SwitchPortIdx Index of the port at the addressed switch

*Parameters (out):* RxStats List of values according to IETF RFC 2819 (Remote Network

*Description:* Returns a list of statistic counters defined with Eth\_RxTatsType. The majority of these Counters are derived from the IETF RFC2819.

[SWS\_EthSwt\_00199] ⌈ EthSwt\_GetRxStats shall return a list of statistic counters defined with Eth\_RxStatsType. The majority of these Counters are derived from the

The function EthSwt\_GetRxStats shall be pre compile time configurable On/Off by

<span id="page-45-1"></span>the configuration parameter: EthSwtGetRxStatsApi. ⌋ (SRS\_BSW\_00171)

46 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

*Syntax:* Std\_ReturnType EthSwt\_GetTxStats(

)

None

**8.3.15 EthSwt\_GetTxErrorCounterValues**

)

None

*Return value:* Std\_ReturnType E\_OK: success,

*Service name:* EthSwt\_GetTxErrorCounterValues

*Return value:* Std\_ReturnType E\_OK: success

e.g. this counter is not available.

*Service ID[hex]:* 0x20

*Parameters (in):*

⌋ (SRS\_Eth\_00128)

(SRS\_ETH\_00128)

<span id="page-46-0"></span>(SRS\_BSW\_00171)

**[SWS\_EthSwt\_91000]** ⌈

*Service ID[hex]:* 0x21

*Parameters (in):*

⌋ (SRS\_Eth\_00128)

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

uint8 SwitchIdx, uint8 SwitchPortIdx, Eth\_TxStatsType\* TxStats

SwitchIdx Index of the switch within the context of the Ethernet

E\_NOTOK: Tx-statistics could not be obtained

Eth\_TxStatsType, where the maximal possible value shall denote an invalid value,

Switch Driver SwitchPortIdx Index of the port at the addressed switch

*Parameters (out):* TxStats List of values to read statistic values for transmission.

*Description:* Returns the list of Transmission Statistics out of IETF RFC1213 defined with

[SWS\_EthSwt\_00372]⌈ EthSwt\_GetTxStats shall return the list of Transmission Statistics out of IETF RFC1213 defined with Eth\_TxStatsType, where the maximal possible value shall denote an invalid value, e.g. this counter is not available. ⌋

configurable On/Off by the configuration parameter: EthSwtGetTxStatsApi. ⌋

*Syntax:* Std\_ReturnType EthSwt\_GetTxErrorCounterValues(

uint8 SwitchIdx, uint8 SwitchPortIdx,

[SWS\_EthSwt\_00362]⌈ The function EthSwt\_GetTxStats shall be pre compile time

Eth\_TxErrorCounterValuesType\* TxStats

SwitchPortIdx Index of the port at the addressed switch

Drive

*Parameters (out):* TxStats List of values to read statistic error counter values for transmission.

*Description:* Returns the list of Transmission Error Counters out of IETF RFC1213 and

SwitchIdx Index of the switch within the context of the Ethernet Switch

E\_NOTOK: Tx-statistics could not be obtained

RFC1643 defined with Eth\_TxErrorCounterValuesType, where the maximal possible value shall denote an invalid value, e.g. this counter is not available.

47 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

[SWS\_EthSwt\_00373]⌈ EthSwt\_GetTxErrorCounterValues returns the list of Transmission Error Counters out of IETF RFC1213 and RFC1643 defined with Eth\_TxErrorCounterValuesType, where the maximal possible value shall denote an

[SWS\_EthSwt\_00370]⌈ The function EthSwt\_GetTxErrorCounterValues shall be

invalid value, e.g. this counter is not available.⌋ ( SRS\_ETH\_00128)

pre compile time configurable On/Off by the configuration parameter:

uint32\* registerContent

Driver page Address of a register page register Address of a register

*Parameters (out):* registerContent Content of the addresses register

*Syntax:* Std\_ReturnType EthSwt\_SetSwitchReg( uint8 SwitchIdx, uint32 page, uint32 register,

uint32 registerContent

*Description:* Generic API for reading the content of a switch register

The function EthSwt\_GetSwitchReg shall read the content of a switch register. ⌋(

<span id="page-47-1"></span>the configuration parameter: EthSwtGetSwitchRegApi. ⌋ (SRS\_BSW\_00171)

The function EthSwt\_GetSwitchReg shall be pre compile time configurable On/Off by

SwitchIdx Index of the switch within the context of the Ethernet Switch

E\_NOT\_OK: drop counter could not be obtained

<span id="page-47-0"></span>EthSwtGetTxErrorCounterValuesApi. ⌋ (SRS\_BSW\_00171)

*Syntax:* Std\_ReturnType EthSwt\_GetSwitchReg( uint8 SwitchIdx, uint32 page, uint32 register,

**8.3.16 EthSwt\_GetSwitchReg**

*Service name:* EthSwt\_GetSwitchReg

)

*Reentrancy:* Non Reentrant

*Sync/Async:* Synchronous /Asynchronous

None

*Return value:* Std\_ReturnType E\_OK: success

**[SWS\_EthSwt\_00206]** ⌈

*Service ID[hex]:* 0x0e

*Parameters (in):*

⌋ (SRS\_Eth\_00120)

SRS\_Eth\_00120)

[SWS\_EthSwt\_00207] ⌈

[SWS\_EthSwt\_00210] ⌈

**[SWS\_EthSwt\_00211]** ⌈

**8.3.17 EthSwt\_SetSwitchReg**

*Service name:* EthSwt\_SetSwitchReg

)

*Parameters (inout):*

48 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

SwitchIdx Index of the switch within the context of the Ethernet Switch

E\_NOT\_OK: drop counter could not be obtained

*Service ID[hex]:* 0x0f

*Parameters (out):* None

⌋ (SRS\_Eth\_00120)

SRS\_Eth\_00120)

[SWS\_EthSwt\_00212] ⌈

[SWS\_EthSwt\_00215] ⌈

**[SWS\_EthSwt\_00216]** ⌈

*Service ID[hex]:* 0x10

*Parameters (in):*

⌋ (SRS\_Eth\_00120)

[SWS\_EthSwt\_00217] ⌈

*Parameters (inout):*

**8.3.18 EthSwt\_ReadTrcvRegister**

*Service name:* EthSwt\_ReadTrcvRegister

)

*Reentrancy:* Non Reentrant

*Sync/Async:* Synchronous /Asynchronous

None

*Return value:* Std\_ReturnType E\_OK: success

*Parameters (in):*

*Parameters (inout):*

*Reentrancy:* Non Reentrant

*Sync/Async:* Synchronous /Asynchronous

None

*Return value:* Std\_ReturnType E\_OK: success

Driver page Address of a register page register Address of a register

*Description:* Generic API for writing the content of a switch register

*Syntax:* Std\_ReturnType EthSwt\_ReadTrcvRegister( uint8 SwitchIdx, uint8 SwitchPortIdx,

Driver

RegIdx Index of the register

*Description:* Generic API for reading the content of a transceiver register

*Parameters (out):* RegValPtr Pointer to the register content

uint8 RegIdx, uint16\* RegValPtr

registerContent Content of the addresses register

The function EthSwt\_SetSwitchReg shall write the content of a switch register. ⌋(

<span id="page-48-0"></span>the configuration parameter: EthSwtSetSwitchRegApi. ⌋ (SRS\_BSW\_00171)

The function EthSwt\_SetSwitchReg shall be pre compile time configurable On/Off by

49 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

SwitchPortIdx Index of the port at the addressed switch

SwitchIdx Index of the switch within the context of the Ethernet Switch

E\_NOT\_OK: drop counter could not be obtained

The function EthSwt\_ReadTrcvRegister shall read the specified transceiver register

The function EthSwt\_ReadTrcvRegister shall be pre compile time configurable

SwitchIdx Index of the switch within the context of the Ethernet Switch

E\_NOT\_OK: drop counter could not be obtained

through the MII or SPI of the indexed switch port. ⌋(SRS\_ETH\_00118,

On/Off by the configuration parameter: EthSwtReadTrcvRegisterApi. ⌋

*Syntax:* Std\_ReturnType EthSwt\_WriteTrcvRegister( uint8 SwitchIdx, uint8 SwitchPortIdx,

Driver

RegIdx Index of the register

*Description:* Generic API for writing the content of a transceiver register

through the MII or SPI of the indexed switch port. ⌋(SRS\_ETH\_00118,

On/Off by the configuration parameter: EthSwtWriteTrcvRegisterApi. ⌋

SwitchPortIdx Index of the port at the addressed switch

The function EthSwt\_WriteTrcvRegister shall write the specified transceiver register

The function EthSwt\_WriteTrcvRegister shall be pre compile time configurable

RegVal Content for the indexed register

uint8 RegIdx, uint16 RegVal

SRS\_ETH\_00120)

[SWS\_EthSwt\_00220] ⌈

<span id="page-49-0"></span>(SRS\_BSW\_00171)

**[SWS\_EthSwt\_00221]** ⌈

*Service ID[hex]:* 0x11

*Parameters (out):* None

⌋ (SRS\_Eth\_00120)

SRS\_ETH\_00120)

[SWS\_EthSwt\_00222] ⌈

[SWS\_EthSwt\_00225] ⌈

<span id="page-49-1"></span>(SRS\_BSW\_00171)

**8.3.20 EthSwt\_EnableVlan**

**[SWS\_EthSwt\_00172]** ⌈

*Parameters (in):*

*Parameters (inout):*

**8.3.19 EthSwt\_WriteTrcvRegister**

*Service name:* EthSwt\_WriteTrcvRegister

)

*Reentrancy:* Non Reentrant

*Sync/Async:* Synchronous /Asynchronous

None

*Return value:* Std\_ReturnType E\_OK: success

50 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

*Service name:* EthSwt\_EnableVlan

)

*Reentrancy:* Non Reentrant

*Sync/Async:* Synchronous /Asynchronous

None

⌋ (SRS\_ETH\_00121, SRS\_ETH\_00114)

**8.3.21 EthSwt\_StoreConfiguration**

)

*Reentrancy:* Non Reentrant

*Service name:* EthSwt\_StoreConfiguration

*Sync/Async:* Synchronous /Asynchronous

None

⌋ (SRS\_ETH\_00087, SRS\_ETH\_00122)

*Return value:* Std\_ReturnType E\_OK: success

*Return value:* Std\_ReturnType E\_OK: success

*Service ID[hex]:* 0x12

*Parameters (out):* None

[SWS\_EthSwt\_00173] ⌈

[SWS\_EthSwt\_00177] ⌈

**[SWS\_EthSwt\_00086]** ⌈

*Service ID[hex]:* 0x13

*Parameters (out):* None

*Parameters (inout):*

*Parameters (in):*

*Parameters (inout):*

*Syntax:* Std\_ReturnType EthSwt\_EnableVlan(

uint8 SwitchIdx, uint8 SwitchPortIdx,

Driver

port

certain port of a switch. ⌋(SRS\_ETH\_00121, SRS\_ETH\_00114)

*Syntax:* Std\_ReturnType EthSwt\_StoreConfiguration( uint8 SwitchIdx

SwitchPortIdx Index of the port at the addressed switch

Enable 1 = VLAN-configuration enabled

*Description:* Enables or disables a pre-configured VLAN at a certain port of a switch.

The function EthSwt\_EnableVlan shall enable or disable a pre-configured VLAN at a

The function EthSwt\_EnableVlan shall be pre compile time configurable On/Off by

<span id="page-50-0"></span>the configuration parameter: EthSwtEnableVlanApi. ⌋ (SRS\_BSW\_00171)

be dropped)

SwitchIdx Index of the switch within the context of the Ethernet Switch

VlanId VLAN-ID to a preconfigured configuration on the given ingress

E\_NOT\_OK: buffer level could not be obtained

0 = VLAN-configuration disabled (frames with given VLAN-ID will

E\_NOT\_OK: Configuration could not be persistently stored

uint16 VlanId, boolean Enable

51 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

*Description:* Stores the configuration of the learned MAC/Port tables of a switch in a persistent

*Parameters (in):* SwitchIdx Index of the switch within the context of the Ethernet Switch

Driver

manner and will be used by e.g. CDD.

52 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

The function EthSwt\_StoreConfiguration shall store the configuration of the learned MAC/Port tables of a switch in a persistent manner. This can be done in two ways: 1.) Reading out the parameters and storing them in the NV-RAM of the host CPU using the NV-RAM manager. 2.) Advising the switch to store the configuration data in

The function EthSwt\_StoreConfiguration shall be pre compile time configurable

*Parameters (in):* SwitchIdx Index of the switch within the context of the Ethernet Switch

*Description:* Resets the configuration of the learned MAC/Port tables of a switch in a persistent

The function EthSwt\_ResetConfiguration shall reset the configuration of the learned MAC/Port tables of a switch in a persistent manner. This can be done in two ways:

1.) Overwriting the learned parameters in the NV-RAM of the host CPU with preconfigured default values. 2.) Advising the switch to reset the learned

configuration data in its local NV-RAM. ⌋ (SRS\_ETH\_00122, SRS\_ETH\_00087)

The function EthSwt\_ResetConfiguration shall be pre compile time configurable

On/Off by the configuration parameter: EthSwtResetConfigurationApi. ⌋

manner and will be used by e.g. CDD. The statically configured entries shall still

E\_NOT\_OK: configuration could be persistently reset

Driver

On/Off by the configuration parameter: EthSwtStoreConfigurationApi. ⌋

*Syntax:* Std\_ReturnType EthSwt\_ResetConfiguration( uint8 SwitchIdx

its local NV-RAM.⌋ (SRS\_ETH\_00087, SRS\_ETH\_00122)

[SWS\_EthSwt\_00087] ⌈

[SWS\_EthSwt\_00090] ⌈

<span id="page-51-0"></span>(SRS\_BSW\_00171)

**[SWS\_EthSwt\_00091]** ⌈

*Service ID[hex]:* 0x14

*Parameters (out):* None

[SWS\_EthSwt\_00092] ⌈

[SWS\_EthSwt\_00095] ⌈

(SRS\_BSW\_00171)

*Parameters (inout):*

**8.3.22 EthSwt\_ResetConfiguration**

)

*Reentrancy:* Non Reentrant

*Service name:* EthSwt\_ResetConfiguration

*Sync/Async:* Synchronous /Asynchronous

None

remain. ⌋ (SRS\_ETH\_00087, SRS\_ETH\_00122)

*Return value:* Std\_ReturnType E\_OK: success

<span id="page-52-0"></span>**8.3.23 EthSwt\_SetMacLearningMode**

)

*Reentrancy:* Non Reentrant

*Sync/Async:* Synchronous /Asynchronous

None

⌋ (SRS\_ETH\_00087, SRS\_ETH\_00122)

<span id="page-52-1"></span>**8.3.24 EthSwt\_GetMacLearningMode**

)

*Sync/Async:* Synchronous /Asynchronous

*Service name:* EthSwt\_GetMacLearningMode

*Return value:* Std\_ReturnType E\_OK: success

learning modes.

*Service name:* EthSwt\_SetMacLearningMode

*Syntax:* Std\_ReturnType EthSwt\_SetMacLearningMode( uint8 SwitchIdx, uint8 SwitchPortIdx,

EthSwt\_MacLearningType MacLearningMode

Switch Driver SwitchPortIdx Index of the port at the addressed switch

*Description:* Sets the MAC learning mode in one of the tree modes: 1.) HW learning enabled,

**Note:** This feature is hardware dependent, i.e. the switch hardware needs to support

The function EthSwt\_SetMacLearningMode shall be pre compile time configurable

On/Off by the configuration parameter: EthSwtSetMacLearningModeAPI. ⌋ (

*Syntax:* Std\_ReturnType EthSwt\_GetMacLearningMode( uint8 SwitchIdx, uint8 SwitchPortIdx,

The function EthSwt\_SetMacLearningMode shall set the MAC learning mode according to EthSwt\_MacLearningType.⌋ (SRS\_ETH\_00122, SRS\_ETH\_00087)

SwitchIdx Index of the switch within the context of the Ethernet

MacLearningMode Defines whether MAC addresses shall be learned and if

2.) Hardware learning disabled, 3.) Software learning enabled. Note: This feature is hardware dependent, i.e. the switch hardware needs to support the different

they shall be learned in software or hardware.

E\_NOT\_OK: configuration could be persistently reset

**[SWS\_EthSwt\_00182]** ⌈

*Service ID[hex]:* 0x15

*Parameters (out):* None

[SWS\_EthSwt\_00183] ⌈

the different modes.

SRS\_BSW\_00171)

[SWS\_EthSwt\_00186] ⌈

**[SWS\_EthSwt\_00187]** ⌈

*Service ID[hex]:* 0x16

*Parameters (in):*

*Parameters (inout):*

53 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

EthSwt\_MacLearningType\* MacLearningMode

SwitchIdx Index of the switch within the context of the Ethernet

learning disabled, 3.) Software learning enabled. Note: This feature is hardware dependent, i.e. the switch hardware needs to support the different learning modes

they shall be learned in software or hardware.

E\_NOT\_OK: configuration could be persistently reset

Switch Driver SwitchPortIdx Index of the port at the addressed switch

*Parameters (out):* MacLearningMode Defines whether MAC addresses shall be learned and if

*Description:* Returns the MAC learning mode, i.e. 1.) HW learning enabled, 2.) Hardware

The function EthSwt\_GetMacLearningMode shall return the MAC learning mode

**Note**: This feature is hardware dependent, i.e. the switch hardware needs to support

The function EthSwt\_GetMacLearningMode shall be pre compile time configurable

On/Off by the configuration parameter: EthSwtGetMacLearningModeApi. ⌋

*Syntax:* Std\_ReturnType EthSwt\_NvmSingleBlockCallback(

job.

Std\_ReturnType E\_OK: success

been stored or resetted.

NvM\_RequestResultType JobResult

ServiceId Unique Service ID of NVRAM manager service

JobResult Covers the job result of the previous processed single block

E\_NOT\_OK: Callback function has not been processed

uint8 ServiceId,

according to EthSwt\_MacLearningType. ⌋ (SRS\_ETH\_00087)

*Reentrancy:* Non Reentrant

None

*Return value:* Std\_ReturnType E\_OK: success

*Parameters (in):*

⌋ (SRS\_ETH\_00087)

[SWS\_EthSwt\_00188] ⌈

the different learning modes.

<span id="page-53-0"></span>**8.3.25 EthSwt\_NvmSingleBlockCallback**

)

None

⌋ (SRS\_ETH\_00087, SRS\_ETH\_00122)

*Service name:* EthSwt\_NvmSingleBlockCallback

[SWS\_EthSwt\_00191] ⌈

(SRS\_BSW\_00171)

**[SWS\_EthSwt\_00125]** ⌈

*Service ID[hex]:* 0x17

*Parameters (out):* None

*Parameters (in):*

*Parameters (inout):*

*Return value:*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Parameters (inout):*

54 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

*Description:* Function will be called by the NVRAMManager after the switch configuration has

successfully

[SWS\_EthSwt\_00126] ⌈

[SWS\_EthSwt\_00196] ⌈

[SWS\_EthSwt\_00127] ⌈

[SWS\_EthSwt\_00128] ⌈

[SWS\_EthSwt\_00129] ⌈

**[SWS\_EthSwt\_00058]** ⌈

*Service ID[hex]:* 0x18

*Return value:* None

⌋ (SRS\_BSW\_00171)

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant *Parameters (in):* None

**8.3.26 EthSwt\_GetVersionInfo**

*Service name:* EthSwt\_GetVersionInfo

)

None

*Syntax:* void EthSwt\_GetVersionInfo(

*Description:* Returns the version information of this module.

SRS\_ETH\_00087)

The function EthSwt\_NvmSingleBlockCallback shall be called by the

The function EthSwt\_NvmSingleBlockCallback shall call the function

to SWS\_NvM\_00368. ⌋ (SRS\_ETH\_00122, SRS\_ETH\_00087)

successful. ⌋ (SRS\_BSW\_00369, SRS\_ETH\_00458)

<user>\_PersistentConfigurationResult to provide the JobResult to the caller of EthSwt\_StoreConfiguration or EthSwt\_ResetConfiguration. ⌋ (SRS\_ETH\_00122,

The function EthSwt\_NvmSingleBlockCallback shall always return E\_OK according

The function EthSwt\_NvmSingleBlockCallback shall raise a development error if the JobResult equals NVM\_REQ\_NOT\_OK, i.e. the write request has been finished unsuccessfully. Please note that a production error at this point is not necessary because the NvM will raise also a production error if the write to NV RAM was not

The function EthSwt\_NvmSingleBlockCallback shall be pre compile time configurable

Std\_VersionInfoType\* VersionInfoPtr

*Parameters (out):* VersionInfoPtr Pointer to where to store the version information of this module.

<span id="page-54-0"></span>On/Off by the existence of the container EthSwtNvm. ⌋ (SRS\_BSW\_00171)

RAM. ⌋ (SRS\_ETH\_00122, SRS\_ETH\_00087)

NVRAMManager after the switch configuration has been stored or reset in the the NV

55 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

56 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

Ethernet frame

management frame LengthPtr IN: Pointer to the length of the frame received

DataPtr IN: Pointer to the position of the EtherType of a common

OUT: Pointer to the position of the EtherType in the

OUT: Pointer to the length decreased by the management

The function EthSwt\_GetVersionInfo shall be pre compile time configurable On/Off

<span id="page-55-0"></span>by the configuration parameter: EthSwtVersionInfoApi. ⌋ (SRS\_BSW\_00171)

*Description:* Function initializes additional Switch Management handling.

time configurable ON/OFF by the configuration parameter: EthSwtManagementSupportApi.⌋ ( SRS\_BSW\_00171)

*Syntax:* Std\_ReturnType EthSwt\_EthRxProcessFrame( uint8 CtrlIdx,

> uint8\*\* DataPtr, uint16\* LengthPtr,

*Parameters (in):* CtrlIdx Ethernet Controller index

Eth\_BufIdxType BufIdx,

boolean\* IsMgmtFrameOnlyPtr

BufIdx Ethernet Rx Buffer index

[SWS\_EthSwt\_00246]⌈ The function EthSwt\_MgmtInit() shall be pre compile

[SWS\_EthSwt\_00124] ⌈

**8.3.27 EthSwt\_MgmtInit**

**[SWS\_EthSwt\_91003]** ⌈

*Service ID[hex]:* 0x22

*Parameters (in):* None

*Parameters (out):* None *Return value:* None

⌋ (SRS\_Eth\_00125)

**[SWS\_EthSwt\_91004]** ⌈

*Service ID[hex]:* 0x23

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Parameters (inout):*

*Service name:* EthSwt\_MgmtInit

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

)

None

<span id="page-55-1"></span>**8.3.28 EthSwt\_EthRxProcessFrame**

)

*Service name:* EthSwt\_EthRxProcessFrame

*Syntax:* void EthSwt\_MgmtInit(

void

FALSE: Frame is not only for management purpose, but

TRUE: Frame is only for management purpose and must

E\_NOT\_OK: Frame processing failed

not be processed in common receive process

E\_NOT\_OK: Frame processing failed

information length.

also for normal communication.

information and stores it for later use in EthSwt\_EthRxFinishedIndication().

IsMgmtFrameOnlyPtr Information about the kind of frame

*Description:* Function inspects the Ethernet frame passed by the data pointer for management

[SWS\_EthSwt\_00249]⌈ The function EthSwt\_EthRxProcessFrame() shall be pre

*Return value:* Std\_ReturnType E\_OK: Frame successfully processed

compile time configurable ON/OFF by the configuration parameter:

*Syntax:* Std\_ReturnType EthSwt\_EthRxFinishedIndication(

Eth\_BufIdxType BufIdx

*Parameters (in):* CtrlIdx Ethernet Controller index

EthSwt\_EthRxProcessFrame().

EthSwtManagementSupportApi .⌋ ( SRS\_BSW\_00171)

BufIdx Ethernet Rx Buffer index

*Description:* Indication for a finished receive process for a specific Ethernet frame, which

[SWS\_EthSwt\_00253]⌈ The function EthSwt\_EthRxFinishedIndication() shall be pre compile time configurable ON/OFF by the configuration parameter:

results in providing the management information retrieved during

*Return value:* Std\_ReturnType E\_OK: Frame successfully processed

uint8 CtrlIdx,

EthSwtManagementSupportApi .⌋ (SRS\_BSW\_00171)

<span id="page-56-0"></span>**8.3.29 EthSwt\_EthRxFinishedIndication**

)

None

<span id="page-56-1"></span>**8.3.30 EthSwt\_EthTxPrepareFrame**

*Service name:* EthSwt\_EthTxPrepareFrame

*Service name:* EthSwt\_EthRxFinishedIndication

*Parameters (out):*

⌋ (SRS\_Eth\_00125)

**[SWS\_EthSwt\_91005]** ⌈

*Service ID[hex]:* 0x24

*Parameters (out):* None

⌋ (SRS\_Eth\_00125)

**[SWS\_EthSwt\_91006]** ⌈

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

57 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

*Syntax:* Std\_ReturnType EthSwt\_EthTxPrepareFrame( uint8 CtrlIdx,

> uint8\*\* DataPtr, uint16\* LengthPtr

*Parameters (in):* CtrlIdx Ethernet Controller index

)

*Service ID[hex]:* 0x25

*Parameters (out):* None

⌋ (SRS\_Eth\_00125)

**[SWS\_EthSwt\_91007]** ⌈

*Service ID[hex]:* 0x26

*Parameters (in):* None

*Parameters (out):* None *Return value:* None

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

Eth\_BufIdxType BufIdx,

BufIdx Ethernet Rx Buffer index

*Return value:* Std\_ReturnType E\_OK: Frame successfully prepared

compile time configurable ON/OFF by the configuration parameter:

EthSwtManagementSupportApi .⌋ ( SRS\_BSW\_00171)

*Syntax:* void EthSwt\_EthTxAdaptBufferLength( uint16\* LengthPtr

information.

<span id="page-57-0"></span>**8.3.31 EthSwt\_EthTxAdaptBufferLength**

*Service name:* EthSwt\_EthTxAdaptBufferLength

)

Ethernet frame

information

management frame

*Description:* Prepares the Ethernet frame for common Ethernet communication (frame shall be

[SWS\_EthSwt\_00257]⌈ The function EthSwt\_EthTxPrepareFrame() shall be pre

management information

DataPtr IN: Pointer to the position of the EtherType of a common

LengthPtr IN: Pointer to the length of the buffer without management

E\_NOT\_OK: Frame preparation failed

handled by switch according to the common address resolution behavior) and stores the information for processing of EthSwt\_EthTxFinishedIndication().

OUT: Pointer to the position of the EtherType in the

OUT: Pointer to the modified length needed for buffer and

58 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

*Description:* Modifies the buffer length to be able to insert management information.

LengthPtrIN: Pointer to the length of the buffer without management information.

OUT: Pointer to the modified length needed for buffer and management

⌋ (SRS\_Eth\_00125)

<span id="page-58-0"></span>**8.3.32 EthSwt\_SetMgmtInfo**

*Service name:* EthSwt\_SetMgmtInfo

)

None

<span id="page-58-1"></span>**8.3.33 EthSwt\_EthTxProcessFrame**

)

*Service name:* EthSwt\_EthTxProcessFrame

**[SWS\_EthSwt\_91009]** ⌈

*Service ID[hex]:* 0x28

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

**[SWS\_EthSwt\_91008]** ⌈

*Service ID[hex]:* 0x27

*Parameters (out):* None

⌋ (SRS\_Eth\_00125)

*Parameters (in):*

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

59 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

[SWS\_EthSwt\_00261]⌈ The function EthSwt\_EthTxAdaptBufferLength() shall be pre compile time configurable ON/OFF by the configuration parameter:

EthSwtManagementSupportApi .⌋ ( SRS\_BSW\_00171)

*Syntax:* Std\_ReturnType EthSwt\_SetMgmtInfo( uint8 CtrlIdx,

Eth\_BufIdxType BufIdx,

const EthSwt\_MgmtInfoType\* MgmtInfoPtr

MgmtInfoPtr Pointer to the management information

*Description:* Extends the Ethernet frame prepared previously by EthSwt\_EthTxPrepareFrame()

with the management information to achieve transmission only on specific ports.

E\_NOT\_OK: Setting of management infos failed

CtrlIdx Ethernet Controller index BufIdx Ethernet Rx Buffer index

*Return value:* Std\_ReturnType E\_OK: Management infos successfully set

[SWS\_EthSwt\_00264]⌈ The function EthSwt\_SetMgmtInfo() shall be pre

compile time configurable ON/OFF by the configuration parameter:

EthSwtManagementSupportApi .⌋ ( SRS\_BSW\_00171)

*Syntax:* Std\_ReturnType EthSwt\_EthTxProcessFrame( uint8 CtrlIdx,

> uint8\*\* DataPtr, uint16\* LengthPtr

Eth\_BufIdxType BufIdx,

DataPtr IN: Pointer to the position of the EtherType of a common Ethernet

OUT: Pointer to the position of the EtherType in the management

OUT: Pointer to the length decreased by the management

E\_NOT\_OK: Frame processing failed

*Parameters (in):* CtrlIdx Ethernet Controller index

*Parameters (inout):*

*Parameters (out):* None

⌋ (SRS\_Eth\_00125)

⌋ (SRS\_BSW\_00171)

**[SWS\_EthSwt\_91010]** ⌈

*Service ID[hex]:* 0x29

*Parameters (out):* None

⌋ (SRS\_Eth\_00125)

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

EthSwtManagementSupportApi .

<span id="page-59-0"></span>**8.3.34 EthSwt\_EthTxFinishedIndication**

)

None

*Service name:* EthSwt\_EthTxFinishedIndication

BufIdx Ethernet Rx Buffer index

frame

frame

*Return value:* Std\_ReturnType E\_OK: Frame successfully processed

LengthPtr IN: Pointer to the length of the received frame

E\_NOT\_OK: Frame processing failed

information length

[SWS\_EthSwt\_00268]⌈ The function EthSwt\_EthTxProcessFrame() shall be

*Description:* Function inserts management information into the Ethernet frame.

pre compile time configurable ON/OFF by the configuration parameter:

*Syntax:* Std\_ReturnType EthSwt\_EthTxFinishedIndication(

BufIdx Ethernet Rx Buffer index

*Return value:* Std\_ReturnType E\_OK: Frame successfully processed

*Description:* Indication for a finished transmit process for a specific Ethernet frame.

[SWS\_EthSwt\_00273]⌈ The function EthSwt\_EthTxFinishedIndication() shall be pre compile time configurable ON/OFF by the configuration parameter:

Eth\_BufIdxType BufIdx

uint8 CtrlIdx,

*Parameters (in):* CtrlIdx Ethernet Controller index

EthSwtManagementSupportApi .⌋ ( SRS\_BSW\_00171)

60 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

<span id="page-60-0"></span>**8.3.35 EthSwt\_EnableTimeStamping**

)

None

**Tags:**

<span id="page-60-1"></span>**8.3.36 EthSwt\_PortEnableTimeStamp**

)

*Service name:* EthSwt\_PortEnableTimeStamp

*Service name:* EthSwt\_EnableTimeStamping (obsolete)

*Syntax:* Std\_ReturnType EthSwt\_EnableTimeStamping( uint8 SwitchIdx,

stamped" by network design.

*Syntax:* Std\_ReturnType EthSwt\_PortEnableTimeStamp( uint8 CtrlIdx,

*Parameters (in):* CtrlIdx Ethernet Controller index

Eth\_BufIdxType BufIdx,

atp.Status=obsolete

[SWS\_EthSwt\_00277]{OBSOLETE}⌈ The function

Eth\_BufIdxType BufIdx,

EthSwt\_MgmtInfoType\* MgmtInfoPtr

Switch Driver

been failed *Description:* Activates egress time stamping on a dedicated message object on all ports of a

EthSwt\_EnableTimeStamping() shall be pre compile time configurable ON/OFF by the configuration parameter: EthSwtGlobalTimeSupportApi .⌋ (SRS\_BSW\_00171)

MgmtInfoPtr Management information

egress time stamping

SwitchIdx Index of the switch within the context of the Ethernet

BufIdx Index of the message buffer, where Application expects

Std\_ReturnType E\_OK: Time stamping on egress successfully enabled

Switch where EthSwtPortTimeStampSupport is set to TRUE. The selective activation of dedicated message objects for time stamping reduces the number of notification calls only to the required calls. Some HW does store once the egress time stamp marker and some HW needs it always before transmission. There will be no disabled functionality, due to the fact, that the message type is always "time

E\_NOT\_OK: Enabling of time stamping on egress has

**[SWS\_EthSwt\_91011]** ⌈

*Service ID[hex]:* 0x30

*Parameters (out):* None

⌋ (SRS\_Eth\_00125)

**[SWS\_EthSwt\_91028]** ⌈

*Service ID[hex]:* 0x40

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Parameters (in):*

*Parameters (inout):*

*Return value:*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

61 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

EthSwt\_MgmtInfoType\* MgmtInfoPtr

BufIdx Ethernet Rx Buffer index

E\_NOT\_OK: Enabling of time stamping on egress has

MgmtInfoPtr Management information including SwitchIdx and

Std\_ReturnType E\_OK: Time stamping on egress successfully enabled

port of a Switch if EthSwtPortTimeStampSupport is set to TRUE for this port. The selective activation of dedicated message objects for time stamping reduces the number of notification calls only to the required calls. Some HW does store once the egress time stamp marker and some HW needs it always before transmission. There will be no disabled functionality, due to the fact, that the message type is

SwitchPortIdx

been failed *Description:* Activates egress time stamping on a dedicated message object on a dedicated

[SWS\_EthSwt\_00379]⌈ The function EthSwt\_PortEnableTimeStamp() shall be pre

*Parameters (in):* SwitchIdx Index of the switch within the context of the Ethernet Switch

*Parameters (out):* Result Result of verification, TRUE: configureation verified ok, FALSE:

*Description:* Verifies the Switch Configuration depending on the HW-Architecture, HWcapability and the intended accuracy of this verification.

[SWS\_EthSwt\_00287]⌈ The function EthSwt\_VerifyConfig shall be compile time configurable On/Off by the configuration parameter: EthSwtVerifyConfigApi.⌋ (

configuraton values found corrupted

E\_NOT\_OK: Configuration verification not succeeded.

Driver

*Return value:* Std\_ReturnType E\_OK: Configuration verificaton succeeded,

*Syntax:* Std\_ReturnType EthSwt\_SetForwardingMode( uint8 SwitchIdx,

always "time stamped" by network design.

compile time configurable ON/OFF by the configuration parameter:

<span id="page-61-0"></span>EthSwtGlobalTimeSupportApi .⌋ ( SRS\_BSW\_00171)

*Syntax:* Std\_ReturnType EthSwt\_VerifyConfig( uint8 SwitchIdx, boolean\* Result

*Parameters (inout):*

*Return value:*

⌋ (SRS\_Eth\_00125)

**8.3.37 EthSwt\_VerifyConfig**

*Service name:* EthSwt\_VerifyConfig

)

None

**8.3.38 EthSwt\_SetForwardingMode**

*Service name:* EthSwt\_SetForwardingMode

**[SWS\_EthSwt\_91012]** ⌈

*Service ID[hex]:* 0x31

*Parameters (inout):*

⌋ (SRS\_ETH\_00126)

<span id="page-61-1"></span>SRS\_BSW\_00171)

**[SWS\_EthSwt\_91013]** ⌈

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Parameters (out):* None

None

62 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

SwitchIdx Index of the switch within the context of the Ethernet Switch

E\_NOT\_OK: stopping of frame forwarding not succeeded.

mode True Forewarding enabled, False Forwarding disabled

SwitchIdx Index of the switch within the context of the Ethernet Switch

E\_NOT\_OK: signal quality could not be read (i.e. no Ethernet

transceiver is available for this Ethernet switch port)

port. If no transceiver is referenced the signal quality shall be set to 0xFFFFFFFF.

boolean mode

time configurable On/Off by the configuration parameter: EthSwtSetForwardingModeApi. ⌋ (SRS\_BSW\_00171)

Driver

*Return value:* Std\_ReturnType E\_OK: stopping of frame forwarding succeeded,

used during switch configuration verification.

*Syntax:* Std\_ReturnType EthSwt\_GetPortSignalQuality( uint8 SwitchIdx, uint8 PortIdx,

uint32\* SignalQualityPtr

Driver

quality shall be set to 0xFFFFFFFF. ⌋ ( SRS\_Eth\_00123)

EthSwt\_GetPortSignalQualityApi.⌋ ( SRS\_BSW\_00171)

compile time configurable On/Off by the configuration parameter:

PortIdx Index of the port at the addressed switch

*Parameters (out):* SignalQualityPtr Pointer to the memory where the signal quality shall be stored.

*Description:* The function retrieves the signal quality of the link of the indexed Ethernet switch

[SWS\_EthSwt\_00293]⌈ The function EthSwt\_GetPortSignalQuality() shall obtain the signal quality by calling the function EthTrcv\_GetPhySignalQuality() of the referenced Ethernet Transceiver Driver. If the current signal quality is not available, the signal

[SWS\_EthSwt\_00297]⌈ The function EthSwt\_GetPortSignalQuality shall be pre

Std\_ReturnType E\_OK: signal quality could be read.

*Description:* Configures switch to start or stop forwarding for all ports. This API call may be

[SWS\_EthSwt\_00291]⌈ The function EthSwt\_SetForwardingMode shall be compile

)

None

<span id="page-62-0"></span>**8.3.39 EthSwt\_GetPortSignalQuality**

)

None

*Service name:* EthSwt\_GetPortSignalQuality

*Service ID[hex]:* 0x32

*Parameters (out):* None

**[SWS\_EthSwt\_91014]** ⌈

*Service ID[hex]:* 0x33

*Parameters (in):*

*Parameters (inout):*

*Return value:*

⌋ (SRS\_Eth\_00123)

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

⌋ (SRS\_ETH\_00126)

*Parameters (in):*

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

63 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

<span id="page-63-0"></span>**8.3.40 EthSwt\_GetPortIdentifier**

*Service name:* EthSwt\_GetPortIdentifier

)

None

*Syntax:* Std\_ReturnType EthSwt\_GetPortIdentifier( uint8 SwitchIdx, uint8 PortIdx,

> uint32\* OrgUniqueIdPtr, uint8\* ModelNrPtr, uint8\* RevisionNrPtr

> > Driver

PortIdx Index of the port at the addressed switch

shall be stored.

stored.

Identifier (OUI) shall be stored.

transceiver could be read.

*Description:* This function retrieves the OUI (24 bit) of the indexed Ethernet switch port.

[SWS\_EthSwt\_00299]⌈ The function EthSwt\_GetPortIdentifier() shall return the value of the organizationally unique identifier (OUI 24 bit) of the indexed Ethernet switch port that is connected to the indexed Ethernet switch. It shall set the 8 most significant bits of the OUI to 0xFFxxxxxx. If the Ethernet switch port references an

Ethernet transceiver, the function shall obtain the OUI by calling the function EthTrcv\_GetPhyIdentifier() and set the 8 most significant bits of the OUI to

[SWS\_EthSwt\_00394]⌈ If neither the Ethernet switch port nor the Ethernet

time configurable On/Off by the configuration parameter:

*Syntax:* Std\_ReturnType EthSwt\_GetSwitchIdentifier(

<span id="page-63-1"></span>EthSwt\_GetPortIdentifierApi.⌋ ( SRS\_BSW\_00171)

Transceiver Driver can provide an OUI the function EthSwt\_GetPortIdentifier() shall

[SWS\_EthSwt\_00303]⌈ The function EthSwt\_GetPortIdentifier shall be pre compile

SwitchIdx Index of the switch within the context of the Ethernet Switch

OrgUniqueIdPtr Pointer to the memory where the Organizationally Unique

RevisionNrPtr Pointer to the memory where the Revision Number shall be

Std\_ReturnType E\_OK: organizationally unique identifier of the Ethernet

ModelNrPtr Pointer to the memory where the Manufacturer's Model Number

E\_NOT\_OK: organizationally unique identifier of the Ethernet transceiver could not be obtained (i.e. OUI is not available).

**[SWS\_EthSwt\_91015]** ⌈

*Service ID[hex]:* 0x34

*Parameters (in):*

*Parameters (out):*

*Return value:*

⌋ (SRS\_Eth\_00123)

return E\_NOT\_OK.⌋ ()

**[SWS\_EthSwt\_91016]** ⌈

0x00xxxxxx. ⌋ ( SRS\_Eth\_00123)

**8.3.41 EthSwt\_GetSwitchIdentifier**

*Service name:* EthSwt\_GetSwitchIdentifier

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

64 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

uint8 SwitchIdx,

)

None

*Service ID[hex]:* 0x35

*Parameters (inout):*

*Return value:*

⌋ (SRS\_Eth\_00123)

SRS\_Eth\_00123)

**[SWS\_EthSwt\_91018]** ⌈

*Service ID[hex]:* 0x36

*Parameters (out):* None

*Parameters (in):*

*Parameters (inout):*

*Return value:*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

uint32\* OrgUniqueIdPtr

Driver

*Parameters (in):* SwitchIdx Index of the switch within the context of the Ethernet Switch

*Parameters (out):* OrgUniqueIdPtr Pointer to the memory where the Organizationally Unique Identifier shall be stored.

could be read.

Ethernet switch) *Description:* Obtain the Organizationally Unique Identifier that is given by the IEEE of the

[SWS\_EthSwt\_00305]⌈ The function EthSwt\_GetSwitchIdentifier shall return the value of the organizationally unique identifier of the indexed Ethernet switch.⌋ (

[SWS\_EthSwt\_00308]⌈ The function EthSwt\_GetSwitchIdentifier shall be pre

*Syntax:* Std\_ReturnType EthSwt\_WritePortMirrorConfiguration(

EthSwt\_PortMirrorCfgType\* const

compile time configurable On/Off by the configuration parameter:

uint8 SwitchIdx, uint8 PortIdx,

PortMirrorConfigurationPtr

<span id="page-64-0"></span>EthSwt\_GetSwitchIdentifierApi.⌋ ( SRS\_BSW\_00171)

**8.3.42 EthSwt\_WritePortMirrorConfiguration**

*Service name:* EthSwt\_WritePortMirrorConfiguration

)

None

Std\_ReturnType E\_OK: organizationally unique identifier of the Ethernet switch

indexed Ethernet switch. This function shall provide the OUI of Ethernet switch. The OUI has a size of 24 bit. If a ethernet switch can provide the OUI the 8 most significant bits of the OUI shall be set to 0x00xxxxxx. If a Ethernet switch can not provide the OUI the 8 most significant bits of the OUI shall be set to 0xFFxxxxxx.

SwitchIdx Index of the switch within the context of the Ethernet

PortMirrorConfigurationPtr Pointer to the memory where the port configuration is

Std\_ReturnType E\_OK: the port mirror configuration for the indexed

Ethernet switch port was written.

E\_NOT\_OK: the port mirror configuration for the

Switch Driver PortIdx Index of the port at the addressed switch

E\_NOT\_OK: organizationally unique identifier of the Ethernet switch could not be read (i.e. no OUI is available for this

65 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

stored.

indexed Ethernet switch port was not written. (i.e.

indexed ethernet switch is not available)

EthSwt\_PortMirrorCfgType\* PortMirrorConfigurationPtr

SwitchIdx Index of the switch within the context of the Ethernet

Std\_ReturnType E\_OK: the port mirror configuration for the indexed

Ethernet switch port was red successfully. E\_NOT\_OK: the port mirror configuration for the indexed Ethernet switch was not red successfully. (i.e.

indexed Ethernet switch is not available)

Switch Driver PortIdx Index of the port at the addressed switch

shall be stored.

*Parameters (out):* PortMirrorConfigurationPtr Pointer to the memory where the port configuration

[SWS\_EthSwt\_00313]⌈ The function EthSwt\_ReadPortMirrorConfiguration shall

[SWS\_EthSwt\_00317]⌈ The function EthSwt\_ReadPortMirrorConfiguration shall be

*Description:* Obtain the mirror configuration of the given Ethernet switch port.

return the port mirror configuration of the indexed Ethernet switch port.⌋ (

pre compile time configurable On/Off by the configuration parameter: EthSwt\_ReadPortMirrorConfigurationApi.⌋ ( SRS\_BSW\_00171)

*Syntax:* Std\_ReturnType EthSwt\_GetPortMirrorState( uint8 SwitchIdx, uint8 PortIdx,

*Description:* The given mirror configuration shall be written to the given Ethernet switch port.

[SWS\_EthSwt\_00312]⌈ The function EthSwt\_WritePortMirrorConfiguration shall be

[SWS\_EthSwt\_00309]⌈ The function EthSwt\_WritePortMirrorConfiguration shall

write the port mirror configuration in the indexed Ethernet switch port.⌋ (

pre compile time configurable On/Off by the configuration parameter:

*Syntax:* Std\_ReturnType EthSwt\_ReadPortMirrorConfiguration(

<span id="page-65-0"></span>EthSwt\_WritePortMirrorConfigurationApi.⌋ ( SRS\_BSW\_00171)

uint8 SwitchIdx, uint8 PortIdx,

**8.3.43 EthSwt\_ReadPortMirrorConfiguration**

*Service name:* EthSwt\_ReadPortMirrorConfiguration

)

None

<span id="page-65-1"></span>**8.3.44 EthSwt\_GetPortMirrorState**

*Service name:* EthSwt\_GetPortMirrorState

**[SWS\_EthSwt\_91021]** ⌈

*Sync/Async:* Asynchronous *Reentrancy:* Non Reentrant

⌋ (SRS\_Eth\_00123)

SRS\_Eth\_00123)

**[SWS\_EthSwt\_91019]** ⌈

*Service ID[hex]:* 0x37

*Parameters (in):*

*Parameters (inout):*

*Return value:*

⌋ (SRS\_Eth\_00123)

SRS\_Eth\_00123)

66 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

EthSwt\_PortMirrorStateType\* PortMirrorStatePtr

SwitchIdx Index of the switch within the context of the Ethernet Switch

Std\_ReturnType E\_OK: the port mirroring state for the indexed Ethernet switch

const EthSwt\_PortMirrorStateType\* PortMirrorStatePtr

SwitchIdx Index of the switch within the context of the Ethernet Switch

PortMirrorStatePtr Pointer to the memory where the requested port state is stored.

Std\_ReturnType E\_OK: the port mirroring state for the indexed Ethernet switch

0x00 == port mirroring disabled, 0x01 == port mirroring enabled

E\_NOT\_OK: the port mirror configuration for the indexed Ethernet switch was not set successfully. (i.e. indexed Ethernet

0x00 == port mirroring disabled, 0x01 == port mirroring enabled

E\_NOT\_OK: the port mirror configuration for the indexed Ethernet switch returned not successfully. (i.e. indexed ethernet

Driver

PortIdx Index of the port at the addressed switch

*Parameters (out):* PortMirrorStatePtr Pointer to the memory where the port state shall be stored.

[SWS\_EthSwt\_00318]⌈ The function EthSwt\_GetPortMirrorState shall return the

port mirroring state of the indexed ethernet switch port.⌋ ( SRS\_Eth\_00123)

compile time configurable On/Off by the configuration parameter:

*Syntax:* Std\_ReturnType EthSwt\_SetPortMirrorState( uint8 SwitchIdx, uint8 PortIdx,

Driver

<span id="page-66-0"></span>EthSwt\_GetPortMirrorStateApi.⌋ ( SRS\_BSW\_00171)

**8.3.45 EthSwt\_SetPortMirrorState**

*Service name:* EthSwt\_SetPortMirrorState

)

None

**[SWS\_EthSwt\_91022]** ⌈

*Service ID[hex]:* 0x39

*Parameters (out):* None

⌋ (SRS\_Eth\_00123)

*Parameters (in):*

*Parameters (inout):*

*Return value:*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

[SWS\_EthSwt\_00322]⌈ The function EthSwt\_GetPortMirrorState shall be pre

port returned successfully.

switch port is not available) *Description:* Obtain the current status of the port mirroring for the indexed Ethernet switch port

)

None

*Service ID[hex]:* 0x38

*Parameters (in):*

*Parameters (inout):*

*Return value:*

⌋ (SRS\_Eth\_00123)

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

67 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

*Description:* Set the current state of port mirroring for the indexed Ethernet switch port

port was set successfully.

switch port is not available)

PortIdx Index of the port at the addressed switch

[SWS\_EthSwt\_00323]⌈ The function EthSwt\_SetPortMirrorState shall return if the setting of the port mirroring state of the indexed Ethernet switch port was sucessfully.

[SWS\_EthSwt\_00327]⌈ The function EthSwt\_SetPortMirrorState shall be pre

EthTrcv\_PhyTestModeType Mode

PortIdx Index of the port at the addressed switch

was set successfully.

[SWS\_EthSwt\_00328]⌈ The function EthSwt\_SetPortTestMode shall forward the call with the given test mode by calling the function EthTrcv\_SetPhyTestMode() of

[SWS\_EthSwt\_00332]⌈ The function EthSwt\_SetPortTestMode shall be pre

Driver

Mode Test mode to be activated

available) *Description:* Activates a given test mode of the indexed Ethernet switch port.

the referenced Ethernet Transceiver Driver.⌋ ( SRS\_Eth\_00123)

compile time configurable On/Off by the configuration parameter:

*Syntax:* Std\_ReturnType EthSwt\_SetPortLoopbackMode( uint8 SwitchIdx, uint8 PortIdx,

EthSwt\_SetPortTestModeApi.⌋ ( SRS\_BSW\_00171)

<span id="page-67-1"></span>**8.3.47 EthSwt\_SetPortLoopbackMode**

)

*Service name:* EthSwt\_SetPortLoopbackMode

SwitchIdx Index of the switch within the context of the Ethernet Switch

Std\_ReturnType E\_OK: the port test mode for the indexed Ethernet switch port

E\_NOT\_OK: the port test mode for the indexed Ethernet switch was not set successfully. (i.e. indexed Ethernet switch port is not

compile time configurable On/Off by the configuration parameter:

*Syntax:* Std\_ReturnType EthSwt\_SetPortTestMode( uint8 SwitchIdx, uint8 PortIdx,

<span id="page-67-0"></span>EthSwt\_SetPortMirrorStateApi.⌋ ( SRS\_BSW\_00171)

⌋ ( SRS\_Eth\_00123)

**[SWS\_EthSwt\_91029]** ⌈

*Service ID[hex]:* 0x3a

*Parameters (out):* None

⌋ (SRS\_Eth\_00123)

**[SWS\_EthSwt\_91023]** ⌈

*Service ID[hex]:* 0x3b

*Parameters (in):*

*Parameters (inout):*

*Return value:*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

**8.3.46 EthSwt\_SetPortTestMode**

*Service name:* EthSwt\_SetPortTestMode

)

None

68 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

EthTrcv\_PhyLoopbackModeType Mode

SwitchIdx Index of the switch within the context of the Ethernet Switch

Std\_ReturnType E\_OK: the port mirroring loop-back back mode for the indexed Ethernet switch port was activated successfully.

indexed Ethernet switch port is not available)

SwitchIdx Index of the switch within the context of the Ethernet Switch

Std\_ReturnType E\_OK: the port Tx mode for the indexed Ethernet switch port was

E\_NOT\_OK: the port Tx mode for the indexed Ethernet switch port was not activated successfully. (i.e. indexed Ethernet switch

E\_NOT\_OK: the port mirroring loop-back back mode for the indexed Ethernet switch port was not activated successfully. (i.e.

Driver

the call with the given loop-back mode by calling the function

compile time configurable On/Off by the configuration parameter:

<span id="page-68-0"></span>EthSwt\_SetPortLoopbackModeApi.⌋ ( SRS\_BSW\_00171)

*Syntax:* Std\_ReturnType EthSwt\_SetPortTxMode( uint8 SwitchIdx, uint8 PortIdx,

EthTrcv\_PhyTxModeType Mode

Driver

PortIdx Index of the port at the addressed switch

Mode Loop-back mode to be activated

*Description:* Activates a given test loop-back mode of the indexed Ethernet switch port.

[SWS\_EthSwt\_00334]⌈ The function EthSwt\_SetPortLoopbackMode() shall forward

EthTrcv\_SetPhyLoopbackMode() of the referenced Ethernet Transceiver Driver.⌋ (

[SWS\_EthSwt\_00338]⌈ The function EthSwt\_SetPortLoopbackMode shall be pre

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

None

*Parameters (in):*

*Parameters (out):* None

⌋ (SRS\_Eth\_00123)

SRS\_Eth\_00123)

**8.3.48 EthSwt\_SetPortTxMode**

*Service name:* EthSwt\_SetPortTxMode

)

None

**[SWS\_EthSwt\_91024]** ⌈

*Service ID[hex]:* 0x3c

*Parameters (out):* None

⌋ (SRS\_Eth\_00123)

*Parameters (in):*

*Parameters (inout):*

*Return value:*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Parameters (inout):*

*Return value:*

69 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

PortIdx Index of the port at the addressed switch Mode Transmission mode to be activated

activated successfully.

port is not available) *Description:* Activates a given transmission mode of the indexed Ethernet switch port.

[SWS\_EthSwt\_00340]⌈ The function EthSwt\_SetPortTxMode() shall forward the call with the given transmission mode by calling the function EthTrcv\_SetPhyTxMode() of

[SWS\_EthSwt\_00344]⌈ The function EthSwt\_SetPortTxMode shall be pre compile time configurable On/Off by the configuration parameter: EthSwt\_SetPortTxModeApi.

EthTrcv\_CableDiagResultType\* ResultPtr

PortIdx Index of the port at the addressed switch

*Description:* Retrieves the cable diagnostics result of the indexed Ethernet switch port respectively the referenced Ethernet Transceiver Driver.

[SWS\_EthSwt\_00346]⌈ The function EthSwt\_GetPortCableDiagnosticsResult() shall

EthTrcv\_GetCableDiagnosticsResult() of the referenced Ethernet Transceiver Driver. If no Ethernet transceiver is referenced by the Ethernet switch port and development

[SWS\_EthSwt\_00350]⌈ The function EthSwt\_GetPortCableDiagnosticsResult shall

error detection is not enabled, the cable diagnostic result shall be set to

be pre compile time configurable On/Off by the configuration parameter:

<span id="page-69-0"></span>EthSwt\_GetPortCableDiagnosticsResultApi.⌋ ( SRS\_BSW\_00171)

*Syntax:* Std\_ReturnType EthSwt\_GetCfgDataRaw(

*Parameters (out):* ResultPtr Pointer to the location where the cable diagnostics result shall be

SwitchIdx Index of the switch within the context of the Ethernet Switch

Std\_ReturnType E\_OK:the port cable diagnostic result for the indexed Ethernet

E\_NOT\_OK: the port cable diagnostic result for the indexed Ethernet switch port was not obtained successfully. (i.e. indexed

switch port was obtained successfully.

Ethernet switch port is not available)

*Syntax:* Std\_ReturnType EthSwt\_GetPortCableDiagnosticsResult(

the referenced Ethernet Transceiver Driver.⌋ ( SRS\_Eth\_00123)

**8.3.48.1 EthSwt\_GetPortCableDiagnosticsResult**

uint8 SwitchIdx, uint8 PortIdx,

Driver

stored

obtain the cable diagnostics result by calling the function

ETHTRCV\_CABLEDIAG\_OK.⌋ ( SRS\_Eth\_00123)

**8.3.49 EthSwt\_GetCfgDataRaw**

*Service name:* EthSwt\_GetCfgDataRaw

**[SWS\_EthSwt\_91030]** ⌈

*Service name:* EthSwt\_GetPortCableDiagnosticsResult

⌋ ( SRS\_BSW\_00171)

**[SWS\_EthSwt\_91025]** ⌈

*Service ID[hex]:* 0x3f

*Parameters (in):*

*Parameters (inout):*

*Return value:*

⌋ (SRS\_Eth\_00123)

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

)

None

70 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

SwitchIdx Index of the Ethernet switch within the context of the Ethernet

Offset Offset of the Ethernet switch memory from where the reading

E\_NOT\_OK: the data read was not triggered successfully (i.e.

uint8 SwitchIdx, uint32 Offset, uint16 Length, uint8\* BufferPtr

Switch Driver

*Parameters (out):* BufferPtr Pointer to the location where the data shall be copied

Length Length of data in bytes that shall be copied

*Description:* Retrieves the data in memory of the indexed Ethernet switch in variable length ⌋ (SRS\_Eth\_00123) ⌈ The function EthSwt\_GetCfgDataRaw() shall only be available

[SWS\_EthSwt\_00404]⌈ When calling the function EthSwt\_GetCfgDataRaw(), the function shall check the access to the Ethernet switch driver. If the check fails, the function shall raise the extended production error ETHSWT\_E\_ACCESS and return E\_NOT\_OK, otherwise pass the extended production error ETHSWT\_E\_ACCESS

Std\_ReturnType E\_OK: the data read was triggered successfully

indexed Ethernet switch is not available)

starts

if parameter EthSwtGetCfgRaw is set to TRUE.⌋ ( SRS\_BSW\_00171)

*Syntax:* Std\_ReturnType EthSwt\_GetCfgDataInfo( uint8 SwitchIdx, uint32\* DataSizePtr, uint32\* DataAdressPtr

)

None

*Sync/Async:* Asynchronous *Reentrancy:* Non Reentrant

*Service ID[hex]:* 0x41

*Parameters (in):*

*Parameters (inout):*

*Return value:*

<span id="page-70-0"></span>and return E\_OK.⌋ ()

**[SWS\_EthSwt\_91031]** ⌈

*Service ID[hex]:* 0x42

*Parameters (inout):*

*Parameters (out):*

⌋ (SRS\_Eth\_00123)

*Return value:*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

**8.3.50 EthSwt\_GetCfgDataInfo**

*Service name:* EthSwt\_GetCfgDataInfo

)

None

Ethernet Switch.

71 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

Std\_ReturnType E\_OK: the data was obtained successfully

*Description:* Retrieves the total size of data and the memory start address of the indexed

Ethernet switch is not available)

*Parameters (in):* SwitchIdx Index of the Ethernet switch within the context of the Ethernet

data shall be copied

DataSizePtr Pointer to the location where the total size of the configuration

E\_NOT\_OK: the data was not obtained successfully. (i.e. indexed

DataAdressPtr Pointer to the location where the start address of the configuration registers shall be copied

Switch Driver

72 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

[SWS\_EthSwt\_00405]⌈ The function EthSwt\_GetCfgDataInfo() shall only be available if parameter EthSwtGetCfgRaw is set to TRUE.⌋ ( SRS\_BSW\_00171)

and return E\_OK.⌋ ()

**[SWS\_EthSwt\_00193]** ⌈

*Service ID[hex]:* 0x1b

*Parameters (out):* None *Return value:* None

[SWS\_EthSwt\_00194] ⌈

[SWS\_EthSwt\_00195] ⌈

(SRS\_BSW\_00171)

SRS\_ETH\_00087)

*Parameters (inout):*

<span id="page-71-0"></span>**8.4 Call-back notifications**

)

*Reentrancy:* Non Reentrant

*Sync/Async:* Synchronous /Asynchronous

None

⌋ (SRS\_ETH\_00122, SRS\_ETH\_00087)

<span id="page-71-1"></span>**8.4.1 <user>\_PersistentConfigurationResult**

*Service name:* <User>\_PersistentConfigurationResult

*Syntax:* void <User>\_PersistentConfigurationResult(

*Description:* Shall be called by the EthSwt\_NvmSingleBlockCallback

The function <User>\_PersistentConfigurationResult shall be called by the NvmSingleBlockCallback to inform the caller of EthSwt\_StoreConfiguration or EthSwt\_ResetConfiguration about the state of the past calls.⌋ (SRS\_ETH\_00122,

The function <User>\_PersistentConfigurationResult shall be pre compile time configurable by the <user> with content of EthSwtPersistentConfigurationResult. ⌋

NvM\_RequestResultType JobResult

*Parameters (in):* JobResult Covers the job result of the previous processed single block job.

[SWS\_EthSwt\_00406]⌈ When calling the function EthSwt\_GetCfgDataInfo(), the function shall check the access to the Ethernet switch driver. If the check fails, the function shall raise the extended production error ETHSWT\_E\_ACCESS and return E\_NOT\_OK, otherwise pass the extended production error ETHSWT\_E\_ACCESS

<span id="page-72-0"></span>**8.5 Scheduled functions**

*Service name:* EthSwt\_MainFunction

)

None

*Description:* Service to support asynchronous behavior of API calls

is directly called by Basic Software Scheduler. ⌋ (SRS\_BSW\_00433)

EthSwt\_MainFunction shall raise the development error

If development error detection for the module EthSwt is enabled the function

<span id="page-72-2"></span>In this chapter all external interfaces required from other modules are listed.

ETHSWT\_E\_NOT\_INITIALIZED in case it was called before the EthSwt has been

This chapter defines all external interfaces which are required to fulfill the core

This chapter defines all external interfaces which are required to fulfill an optional

The EthSwt\_MainFunction support asynchronous behavior of API calls. This function

*Syntax:* void EthSwt\_MainFunction( void

**[SWS\_EthSwt\_00114]** ⌈

*Service ID[hex]:* 0x1c

*Parameters (in):* None

*Parameters (out):* None *Return value:* None

⌋ (SRS\_BSW\_00433)

[SWS\_EthSwt\_00115] ⌈

[SWS\_EthSwt\_00116] ⌈

<span id="page-72-1"></span>initialized. ⌋ (SRS\_BSW\_00406)

**8.6 Expected Interfaces**

**8.6.1 Mandatory Interfaces**

functionality of the module.

**8.6.2 Optional Interfaces**

functionality of the module.

**[SWS\_EthSwt\_00098]** ⌈

<span id="page-72-3"></span>No mandatory Interfaces defined.

*API function Description*

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

73 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

Dem\_SetEventStatus Called by SW-Cs or BSW modules to report monitor status

information to the Dem. BSW modules calling

Dem\_SetEventStatus can safely ignore the return value.

HW resolution is lower than the Eth\_TimeStampType resolution resp. range, than the remaining bits will be filled

HW resolution is lower than the Eth\_TimeStampType resolution resp. range, than the remaining bits will be filled

IB SPI Handler/Driver Channel specified by parameter.

upper layers who registered for the call.

Det\_ReportError Service to report development errors.

with 0.

with 0.

EthTrcv\_GetBaudRate Obtains the baud rate of the indexed transceiver EthTrcv\_GetDuplexMode Obtains the duplex mode of the indexed transceiver EthTrcv\_GetLinkState Obtains the link state of the indexed transceiver EthTrcv\_GetTransceiverMode Obtains the state of the indexed transceiver EthTrcv\_SetTransceiverMode Enables / disables the indexed transceiver

Eth\_WriteMii Configures a transceiver register or triggers a function offered by the receiver EthIf\_SwitchEgressTimeStampIndication Returns an egress timestamp value out of the Switch. If the

EthIf\_SwitchIngressTimeStampIndication Returns an ingress timestamp value out of the Switch. If the

EthIf\_SwitchMgmtInfoIndication Ingress Switch management info indication redirected call to

EthTrcv\_StartAutoNegotiation Restarts the negotiation of the transmission parameters used by the indexed transceiver

NvM\_GetErrorStatus Service to read the block dependent error/status information. NvM\_ReadBlock Service to copy the data of the NV block to its corresponding

Spi\_SetAsyncMode Service to set the asynchronous mechanism mode for SPI

Spi\_SetupEB Service to setup the buffers and the length of data for the EB

corresponding NV block.

busses handled asynchronously.

SPI Handler/Driver Channel specified.

Handler/Driver Channel specified by parameter.

RAM block. NvM\_WriteBlock Service to copy the data of the RAM block to its

Spi\_Cancel Service cancels the specified on-going sequence transmission. Spi\_ReadIB Service for reading synchronously one or more data from an

Spi\_WriteIB Service for writing one or more data to an IB SPI

⌋ (SRS\_Eth\_00122, SRS\_ETH\_00118, SRS\_ETH\_00119, SRS\_ETH\_00120,

⌈ The NvM APIs will only be used if the respective block is not configured for

Spi\_AsyncTransmit Service to transmit data on the SPI bus.

Spi\_SyncTransmit Service to transmit data on the SPI bus

SRS\_ETH\_00087, SRS\_ETH\_00125, SRS\_BSW\_00375)

[SWS\_EthSwt\_00192]

<span id="page-73-0"></span>⌋ (SRS\_Eth\_00122)

NvM\_ReadAll() and NvM\_WriteAll().

**8.6.3.1 <EthSwtLinkDownCallout>**

**8.6.3 Configurable interfaces**

Eth\_ReadMii Reads a transceiver register

74 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

In this chapter all interfaces are listed where the target function could be configured. The names of these kind of interfaces are not fixed because they are configurable.

**[SWS\_EthSwt\_00117]** ⌈

*Service ID[hex]:* 0x19

*Parameters (out):* None *Return value:* None

[SWS\_EthSwt\_00118] ⌈

**[SWS\_EthSwt\_00203]** ⌈

*Service ID[hex]:* 0x1a

*Parameters (out):* None *Return value:* None

[SWS\_EthSwt\_00204] ⌈

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

SRS\_ETH\_00087)

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Service name:* <EthSwtLinkDownCallout>

)

None

⌋ (SRS\_ETH\_00119, SRS\_ETH\_00087)

**8.6.3.2 <EthSwtLinkUpCallout>**

*Service name:* <EthSwtLinkUpCallout>

)

None

⌋ (SRS\_ETH\_00119, SRS\_ETH\_00087)

*Syntax:* void <EthSwtLinkUpCallout>(

uint8 SwitchIdx, uint8 PortIdx

*Description:* Is called, if a link which is configured goes up

*Syntax:* void <EthSwtLinkDownCallout>(

uint8 SwitchIdx, uint8 PortIdx

*Description:* Is called, if a link which is configured goes down.

*Parameters (in):* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver PortIdx Index of the port at the addressed switch

The function <EthSwtLinkDownCallout> shall be called if a link, which is configured, goes down (link loss). The function provides the Switch index and the Port index,

*Parameters (in):* SwitchIdx Index of the switch within the context of the Ethernet Switch Driver PortIdx Index of the port at the addressed switch

The function <EthSwtLinkUpCallout> shall be called if a link, which is configured, goes up. The function provides the Switch index and the Port index, such that the port which went up can be identified.⌋ (SRS\_ETH\_00119, SRS\_ETH\_00087)

Note: If the hardware cannot signal a link up with an interrupt, the status of the link

has to be determined in polling mode by checking the state of the link.

such that the port which went down can be identified.⌋ (SRS\_ETH\_00119,

75 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

**8.6.3.3 <GetCfgDataRawDone>**

*Service name:* <GetCfgDataRawDone>

)

None

*Syntax:* void <GetCfgDataRawDone>(

uint8 SwitchIdx

No direct access is necessary from the application layer.

*Parameters (in):* SwitchIdx Index of the Ethernet switch where the Configuration is read.

*Description:* The call of the function EthSwt\_GetCfgDataRaw() triggers a asynchrony read of a

configured callout function <GetCfgDataRawDone> shall be called]

certain memory section of the Ethernet switch driver. If the read is done, the

**[SWS\_EthSwt\_91032]** ⌈

*Service ID[hex]:* 0x43

*Parameters (out):* None *Return value:* None

<span id="page-75-0"></span>⌋ (SRS\_Eth\_00123)

**8.7 Service Interfaces**

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

76 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

EthSwt\_GetPortMacAddr(Std\_ReturnType, const uint8\*, const

EthTrcv\_SetTransceiverMode or EthTrcv\_GetTransceiverMode

> «module» EthTrcv

<span id="page-76-0"></span>**9 Sequence diagrams**

DHCP-Server in TCPIP Module

and the EthTrcv for API calls to the EthIf:

«module» EthIf

«module» EthIf

Upon receiving a DHCP-Discover message

TCP/IP-Stack: Check at which port the MAC-Address has been received and assign the IP-address according to IP-Assignment table

Sending of DHCP-offer

After calling one of the following APIs: EthIf\_SetTransceiverM

EthIf\_GetTransceiverM

If the EthIf wants to obtain the Duplex Mode, Link State, Baud Rate, or start the autonegotiation it calls an API of EthSwitch

ode,

ode,

the TCP/IP-module and the Ethernet Switch Driver:

EthIf\_GetPhysAddr(uint8, uint8\*)

77 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

The following sequence diagram shows the interaction between the EthIf, EthSwt,

«module» EthSwt

> EthTrcv\_GetDuplexMode, EthTrdv\_GetLinkState, EthTrcv\_GetBaudRate, EthTrcv\_StartAutoNegotiation

The following sequence diagram shows the interaction between the DHCP-Server in

The following sequence diagram shows the interaction between the EthIf, EthSwt

EthSwt\_SetSwitchPortMode or EthSwt\_GetSwitchPortMode

and the EthTrcv for API calls which are initiated by the EthIf:

EthSwt\_GetDuplexMode, EthSwt\_GetLinkState, EthSwt\_GetBaudRate,

EthSwt\_StartSwitchPortAutoNegotiation

«module» EthSwt

«module» EthIf

uint8\*, uint8\*)

AUTOSAR CP Release 4.3.1

«module» EthSwt

> «module» EthTrcv

<span id="page-77-0"></span>**9.1 Switch Management support**

78 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

«Module» :Eth

Switch-Port specific handling

EthSwt\_EthTxAdaptBufferLength(uint16\*)

EthSwt\_EthTxPrepareFrame(Std\_ReturnType, uint8, Eth\_BufIdxType, uint8\*\*, uint16\*)

«Module» :EthSwt

opt EthSwt Tx Switch management info preparation [EthSwtSwitchManagementSupport == ON]

Eth\_ProvideTxBuffer(BufReq\_ReturnType, uint8, uint8, Eth\_BufIdxType\*, uint8\*\*,

opt EthSwt Tx Switch management info processing [EthSwtSwitchManagementSupport == ON]

EthSwt\_EthTxProcessFrame(Std\_ReturnType, uint8, Eth\_BufIdxType, uint8\*\*, uint16\*)

Eth\_Transmit(Std\_ReturnType, uint8, Eth\_BufIdxType, Eth\_FrameType , boolean, uint16, const uint8\*)

EthSwt\_SetMgmtInfo(Std\_ReturnType, uint8, Eth\_BufIdxType, const EthSwt\_MgmtInfoType\*)

«Module» :EthIf

uint16\*)

opt EthSt Tx Switch management info activation [EthSwtSwitchManagementSupport == ON]

79 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

opt EthSwt Tx Switch management info indication [EthSwtSwitchManagementSupport == ON]

IsMgmtFrameOnly = TRUE / FALSE

EthSwt\_EthTxFinishedIndication(Std\_ReturnType, uint8, Eth\_BufIdxType)

[IsMgmtFrameOnly == FALSE]: EthIf\_TxConfirmation(uint8, Eth\_BufIdxType, Std\_ReturnType)

«Module» :Eth

Switch-Port specific handling

EthSwt\_EthRxFinishedIndication(Std\_ReturnType, uint8, Eth\_BufIdxType)

seq EthSwt Rx Switch management info indication [EthSwtSwitchManagementSupport == ON]

EthSwt\_EthRxProcessFrame(Std\_ReturnType, uint8, Eth\_BufIdxType, uint8\*\*, uint16\*, boolean\*)

IsMgmtFrameOnly = TRUE / FALSE

[IsMgmtFrameOnly == FALSE]:

**Figure 9 Switch Management support for transmission**

«Module» :EthIf

opt EthIf Rx Switch management info indication [EthIfSwitchManagementSupport == ON]

**Figure 10 Management support for reception**

«Module» :EthSwt

opt EthSwt Rx Switch management info processing [EthSwtSwitchManagementSupport == ON]

EthIf\_RxIndication(uint8, Eth\_FrameType, boolean, const uint8\*, const Eth\_DataType\*, uint16)

EthIf\_SwitchMgmtInfoIndication(uint8, Eth\_DataType\*, EthSwt\_MgmtInfoType\*)

80 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

AUTOSAR CP Release 4.3.1

Eth Rx frame()

EthRxFrame

<span id="page-80-0"></span>**10 Configuration specification**

*SWS Item* **ECUC\_EthSwt\_00046 :** 

*SWS Item* **ECUC\_EthSwt\_00001 :** 

*SWS Item* **ECUC\_EthSwt\_00073 :**  *Name* EthSwtDropDoubleTagged

*Container Name* EthSwtConfig

*Parent Container* EthSwtConfig

*Multiplicity* true

*Multiplicity Configuration* 

*Configuration Parameters* 

*Container Name Multiplicity Scope / Dependency* 

*Description* Configuration of one Ethernet Switch.

frames.

ports.

set to FALSE.

*Module Name EthSwt*

**10.1Containers and configuration parameters**

meanings of the parameters describe Chapters [7](#page-16-0) and Chapter [8.](#page-32-0)

*Module Description* Configuration of the EthSwt (Ethernet Switch Driver) module.

EthSwtConfig 1..\* Configuration of one Ethernet Switch.

<span id="page-80-1"></span>EthSwt.

<span id="page-80-2"></span>**10.1.1 EthSwt**

*Included Containers* 

<span id="page-80-3"></span>**10.1.2 EthSwtConfig**

*Post-Build Variant* 

*Class* 

Chapter 10.1 specifies the structure (containers) and the parameters of the module

The following chapters summarize all configuration parameters. The detailed

*Supported Config Variants* VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

If this parameter is set to TRUE double tagged frames are dropped at all

forwarded. If double tagging is used as a feature, this parameter must be

This parameter shall only be set to TRUE when Switch-HW supports the filtering of double tagged frames as filtering by SW is NOT possible!

If this parameter is set to FALSE, then double tagged frames are

EthSwtGeneral 1 General configuration of Ethernet Switch Driver module.

81 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

*Description* This parameter defines if a switch shall drop double tagged (Q in Q)

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Name* EthSwtIdx *Parent Container* EthSwtConfig

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Parent Container* EthSwtConfig

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* EthSwtConfig

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_EthSwt\_00111 :**  *Name* EthSwtManagementPortRef

*Type* Reference to [ EthSwtPort ]

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_EthSwt\_00110 :**  *Name* EthSwtManagementEthCtrlRef

*Multiplicity* 1

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthSwt\_00004 :** 

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Specifies the instance ID of the configured Ethernet Switch.

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Type* Symbolic name reference to [ EthCtrlConfig ]

*Value Configuration Class Pre-compile time* X All Variants

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Description* Reference to the Ethernet controller connected to the management port

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Reference to the port where the management CPU is connected to.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

where the management frames will be transmitted/received.

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

82 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

*Pre-compile time* X All Variants

Container for the references to DemEventParameter elements which shall be invoked using the API Dem\_SetEventStatus in case the corresponding error occurs. The EventId is taken from the referenced

DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can

Configuration of one Ethernet Switch Nvm usage in case the module requires non volatile memory in the Ecu to store

be extended by vendor-specific error references.

Container for the references to DemEventParameter elements which shall be invoked using the API Dem\_SetEventStatus in case the corresponding

DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can be extended by vendor-

switch configuration.

error occurs. The EventId is taken from the referenced

*Pre-compile time* X All Variants

*Description* Reference to the DemEventParameter which shall be issued when the

error "Ethernet Switch Access Failure" has occurred.

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

EthSwtSpi 0..1 Configuration of one Ethernet Switch SPI access (if SPI is used).

*Scope / Dependency* scope: local

EthSwtNvm 0..1

<span id="page-82-0"></span>**10.1.3 EthSwtDemEventParameterRefs**

*SWS Item* **ECUC\_EthSwt\_00016 :** 

*SWS Item* **ECUC\_EthSwt\_00006 :**  *Name* ETHSWT\_E\_ACCESS

*Parent Container* EthSwtDemEventParameterRefs

*Container Name* EthSwtDemEventParameterRefs

*Container Name Multiplicity Scope / Dependency* 

0..1

EthSwtPort 1..\* Configuration of one Ethernet Switch Port.

specific error references.

*Type* Symbolic name reference to [ DemEventParameter ]

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* -- *Post-build time* --

*Included Containers* 

s

*Description* 

*Class* 

*Class* 

*Post-Build Variant* 

*Multiplicity* true

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 0..1

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Post-Build Variant* 

EthSwtDemEventParameterRef

83 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

*SWS Item* **ECUC\_EthSwt\_00125 :** 

*Multiplicity* 0..1

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*No Included Containers* 

*Post-Build Variant* 

*Class* 

*Name* ETHSWT\_E\_SYNCPORT2PHY *Parent Container* EthSwtDemEventParameterRefs

*Description* Reference to the DemEventParameter which shall be issued when the

contradicting modes" has occurred.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Type* Symbolic name reference to [ DemEventParameter ]

error "Ethernet switch port and the referenced Ethernet transceiver are in

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

84 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

85 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

EthSwtGeneral : EcucParamConfContainerDef

EthSwtIdx :EcucIntegerParamDef

symbolicNameValue = true

EthSwtManagementEthCtrlRef : EcucSymbolicNameReferenceDef

EthSwtManagementPortRef : EcucReferenceDef

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

+destination

+reference

+reference

+subContainer

+subContainer

+subContainer

+reference

+container

+parameter

EthSwtPort : EcucParamConfContainerDef

EthSwtSpi : EcucParamConfContainerDef

EthSwtNvm : EcucParamConfContainerDef

ETHSWT\_E\_ACCESS : EcucSymbolicNameReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

ETHSWT\_E\_SYNCPORT2PHY : EcucSymbolicNameReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

+reference +destination

lowerMultiplicity = 1 upperMultiplicity = \*

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 255

EthSwt :EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = \*

EthSwtConfig : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+container

EthSwtDemEventParameterRefs : EcucParamConfContainerDef

> lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

**Figure 11: EthSwt**

AUTOSAR CP Release 4.3.1

EthSwtDropDoubleTagged : EcucBooleanParamDef defaultValue = false

+parameter

+destination

EthCtrlConfig : EcucParamConfContainerDef

*(from Eth)*

lowerMultiplicity = 1 upperMultiplicity = \*

DemEventParameter : EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 1

+destination

*(from Dem)*

<span id="page-85-0"></span>**10.1.4 EthSwtGeneral**

*Configuration Parameters* 

*Multiplicity* 1

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Parent Container* EthSwtGeneral

*Scope / Dependency* scope: local

*Parent Container* EthSwtGeneral

*SWS Item* **ECUC\_EthSwt\_00003 :** 

*SWS Item* **ECUC\_EthSwt\_00002 :**  *Name* EthSwtDevErrorDetect

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthSwt\_00055 :**  *Name* EthSwtEnableVlanApi *Parent Container* EthSwtGeneral

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthSwt\_00052 :**  *Name* EthSwtGetArlTableApi

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthSwt\_00121 :**  *Name* EthSwtGetBaudRateApi

*Description* General configuration of Ethernet Switch Driver module.

*Value Configuration Class Pre-compile time* X All Variants

*Description* Enables / Disables EthSwt\_EnableVLAN API.

*Value Configuration Class Pre-compile time* X All Variants

*Description* Enables / Disables EthSwt\_GetArlTable API.

*Value Configuration Class Pre-compile time* X All Variants

*Description* Enables / Disables EthSwt\_GetBaudRate API

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Switches the development error detection and notification on or off.

 true: detection and notification is enabled. false: detection and notification is disabled.

*Container Name* EthSwtGeneral

*Parent Container* EthSwtGeneral

86 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthSwt\_00040 :**  *Name* EthSwtGetBufferLevelApi

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthSwt\_00124 :**  *Name* EthSwtGetCfgDataRawDone

*Type* EcucFunctionNameDef

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* Enables / Disables API to fetch the switch buffer utilization.

*Link time* -- *Post-build time* --

*Description* Defines the function name for <GetCfgDataRawDone>

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* EthSwtGeneral

*Scope / Dependency* scope: local

*Parent Container* EthSwtGeneral

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* --

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* EthSwtGeneral

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

87 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

*Pre-compile time* X All Variants

parameter EthSwtGetCfgRaw is set to TRUE.

dependency: The function GetCfgDataRawDone shall only be configured if

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Description* Enables / Disables EthSwt\_GetCfgHexDump API

atp.Status=obsolete

*Value Configuration Class Pre-compile time* X All Variants

atp.StatusRevisionBegin=4.3.1

*SWS Item* **ECUC\_EthSwt\_00093 : (Obsolete)** 

**Tags:**

*Name* EthSwtGetCfgHexDumpApi

*Type* EcucBooleanParamDef

*Link time* -- *Post-build time* --

*Description* Enables / Disables EthSwt\_GetCfgHexDumpLength API

atp.StatusRevisionBegin=4.3.1

*Link time* -- *Post-build time* --

*Description* Disable /Enable support of reading raw data from switch memory

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

atp.Status=obsolete

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Description* Enables / Disables EthSwt\_GetCounterValues API

*Value Configuration Class Pre-compile time* X All Variants

*Description* Enables / Disables EthSwt\_GetDuplexMode API

*Value Configuration Class Pre-compile time* X All Variants

*Scope / Dependency* scope: local

*Parent Container* EthSwtGeneral

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthSwt\_00123 :**  *Name* EthSwtGetCfgRaw *Parent Container* EthSwtGeneral

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthSwt\_00053 :**  *Name* EthSwtGetDropCountApi

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthSwt\_00122 :**  *Name* EthSwtGetDuplexModeApi

*Type* EcucBooleanParamDef

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Parent Container* EthSwtGeneral

*Scope / Dependency* scope: local

*Parent Container* EthSwtGeneral

*SWS Item* **ECUC\_EthSwt\_00094 : (Obsolete)**  *Name* EthSwtGetCfgHexDumpLengthApi

**Tags:**

88 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

*Link time* --

*Post-build time* --

*Link time* -- *Post-build time* --

*Description* Enables / Disables EthSwt\_GetMacLearningMode API.

*Link time* -- *Post-build time* --

*Description* Enables / Disables EthSwt\_GetPortCableDiagnosticsResult API

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Name* EthSwtGetPortCableDiagnosticsResultApi

*Value Configuration Class Pre-compile time* X All Variants

*Description* Enables / Disables EthSwt\_GetPortIdentifier API

*Value Configuration Class Pre-compile time* X All Variants

*Scope / Dependency* scope: local

*Parent Container* EthSwtGeneral

*Scope / Dependency* scope: local

*Parent Container* EthSwtGeneral

*Scope / Dependency* scope: local

*Parent Container* EthSwtGeneral

*Scope / Dependency* scope: local

*Parent Container* EthSwtGeneral

*Scope / Dependency* scope: local

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*SWS Item* **ECUC\_EthSwt\_00120 :**  *Name* EthSwtGetLinkStateApi

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthSwt\_00061 :** 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthSwt\_00092 :** 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthSwt\_00083 :**  *Name* EthSwtGetPortIdentifierApi

*Type* EcucBooleanParamDef

*Name* EthSwtGetMacLearningModeApi

*Description* Enables / Disables EthSwt\_GetLinkState API

*Value Configuration Class Pre-compile time* X All Variants

89 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

*SWS Item* **ECUC\_EthSwt\_00051 :**  *Name* EthSwtGetPortMacAddrApi

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthSwt\_00087 :**  *Name* EthSwtGetPortMirrorStateApi

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthSwt\_00082 :**  *Name* EthSwtGetPortSignalQualityApi

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthSwt\_00065 :**  *Name* EthSwtGetRxStatsApi *Parent Container* EthSwtGeneral

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthSwt\_00084 :**  *Name* EthSwtGetSwitchIdentifierApi

*Description* Enables / Disables EthSwt\_GetPortMacAddr API.

*Value Configuration Class Pre-compile time* X All Variants

*Description* Enables / Disables EthSwt\_GetPortMirrorState API

*Value Configuration Class Pre-compile time* X All Variants

*Description* Enables / Disables EthSwt\_GetPortSignalQuality API

*Value Configuration Class Pre-compile time* X All Variants

*Description* Enables / Disables EthSwt\_GetEtherStats API.

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Parent Container* EthSwtGeneral

*Scope / Dependency* scope: local

*Parent Container* EthSwtGeneral

*Scope / Dependency* scope: local

*Parent Container* EthSwtGeneral

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Parent Container* EthSwtGeneral

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

90 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

*Description* Enables / Disables EthSwt\_GetSwitchIdentifier API

*Value Configuration Class Pre-compile time* X All Variants

*Description* Enables / Disables EthSwt\_GetSwitchPortMode API

*Value Configuration Class Pre-compile time* X All Variants

*Description* Enables / Disables EthSwt\_GetSwitchReg API.

*Value Configuration Class Pre-compile time* X All Variants

*Description* Enables/Disables Eth\_GetTxErrorCounterValues API.

*Value Configuration Class Pre-compile time* X All Variants

*Description* Enables/Disables Eth\_GetTxStats API.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Parent Container* EthSwtGeneral

*Scope / Dependency* scope: local

*Parent Container* EthSwtGeneral

*Scope / Dependency* scope: local

*Parent Container* EthSwtGeneral

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthSwt\_00118 :**  *Name* EthSwtGetSwitchPortModeApi

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthSwt\_00066 :**  *Name* EthSwtGetSwitchRegApi

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthSwt\_00100 :** 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthSwt\_00099 :**  *Name* EthSwtGetTxStatsApi *Parent Container* EthSwtGeneral

*Type* EcucBooleanParamDef

*Name* EthSwtGetTxErrorCounterValuesApi

91 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

*Default value* false *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* EthSwtGeneral

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* --

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*Scope / Dependency* scope: local

*Parent Container* EthSwtGeneral

*Scope / Dependency* scope: local

*Name* EthSwtIndex *Parent Container* EthSwtGeneral

*SWS Item* **ECUC\_EthSwt\_00107 :**  *Name* EthSwtGlobalTimeSupportApi

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthSwt\_00033 :** 

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_EthSwt\_00115 :**  *Name* EthSwtLinkDownCallout

*Type* EcucFunctionNameDef

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

present it shall have the Id 0.

*Link time* -- *Post-build time* --

*Description* Defines the function name for the <EthSwtLinkDownCallout> callout.

*Description* Enables/Disables the Global Time APIs used amongst others by Global Time Synchronization over Ethernet.

*Description* Specifies the InstanceId of this module instance. If only one instance is

92 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*SWS Item* **ECUC\_EthSwt\_00048 : (Obsolete)** 

**Tags:**

atp.Status=obsolete

atp.StatusRevisionBegin=4.3.1

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Defines the function name for the <EthSwtLinkUpCallout> callout.

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Defines the <User> function name for the <User>\_LinkUp callback.

atp.StatusRevisionBegin=4.3.1

*Value Configuration Class Pre-compile time* X All Variants

atp.Status=obsolete

*SWS Item* **ECUC\_EthSwt\_00068 : (Obsolete)** 

**Tags:**

*Value Configuration Class Pre-compile time* X All Variants

*Description* Defines the <User> function name for the <User>\_LinkDown callback.

*Pre-compile time* X All Variants

*Name* EthSwtLinkDownUser *Parent Container* EthSwtGeneral

*Type* EcucFunctionNameDef

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* --

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* --

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* --

*Name* EthSwtLinkUpUser *Parent Container* EthSwtGeneral

*Type* EcucFunctionNameDef

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_EthSwt\_00116 :**  *Name* EthSwtLinkUpCallout *Parent Container* EthSwtGeneral

*Type* EcucFunctionNameDef

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

93 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

*maxLength* - *minLength* - *regularExpression* --

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* EthSwtGeneral

*Multiplicity* 0..1

*Default value* false

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* EthSwtGeneral

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_EthSwt\_00108 :**  *Name* EthSwtManagementSupportApi

*Type* EcucBooleanParamDef

*Parent Container* EthSwtGeneral

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* 

*Range* ]0 .. INF[

*SWS Item* **ECUC\_EthSwt\_00071 :**  *Name* EthSwtMainFunctionPeriod

.

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_EthSwt\_00102 :**  *Name* EthSwtLowPowerModeSupport

*Type* EcucBooleanParamDef

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

94 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

*Description* Enables/Disables the Switch management APIs to support a Switch-port specific communication attribute access.

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Description* The cycle time of the periodic main function of EthSwt. Defined in seconds

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Description* Disable / Enable support of low power mode.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Scope / Dependency* scope: local

*Parent Container* EthSwtGeneral

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_EthSwt\_00062 :** 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthSwt\_00063 :** 

*Type* EcucFunctionNameDef

*Name* EthSwtPersistentConfigurationResult

*Description* Enables / Disables the callback API

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Range* [0 .. INF[

*Scope / Dependency* scope: local

*Parent Container* EthSwtGeneral

*Scope / Dependency* scope: local

*Parent Container* EthSwtGeneral

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* --

*Multiplicity* false *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_EthSwt\_00109 :** 

*Name* EthSwtMgmtInfoIndicationTimeout

Unit: seconds

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Name* EthSwtPersistentConfigurationResultUser

*Description* Defines the <User> function name for the

*Link time* -- *Post-build time* --

<User>\_PersistentConfigurationResult.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* This parameter specifies the timeout while the Switch driver is waiting for

The value 0 deactivates the timeout supervision.

management information out of the Switch for reception.

95 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

*Link time* -- *Post-build time* --

*Link time* --

*Value Configuration Class Pre-compile time* X All Variants

*Pre-compile time* X All Variants

<User>\_PersistentConfigurationResult callback.

*Post-build time* --

*Description* Defines header files for callback functions which shall be included in case

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Enables / Disables EthSwt\_ReadPortMirrorConfiguration API

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Description* Enables / Disables EthSwt\_ReadTrcvRegister API.

*Value Configuration Class Pre-compile time* X All Variants

*Description* Enables / Disables EthSwt\_ResetConfiguration API.

*Name* EthSwtReadPortMirrorConfigurationApi

*Scope / Dependency* scope: local

*Parent Container* EthSwtGeneral

*Type* EcucStringParamDef

*Multiplicity* 0..\*

*Default value* - *maxLength* 32 *minLength* 1 *regularExpression* --

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* EthSwtGeneral

*Scope / Dependency* scope: local

*Parent Container* EthSwtGeneral

*Scope / Dependency* scope: local

*Parent Container* EthSwtGeneral

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*SWS Item* **ECUC\_EthSwt\_00086 :** 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthSwt\_00069 :**  *Name* EthSwtReadTrcvRegisterApi

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthSwt\_00049 :**  *Name* EthSwtResetConfigurationApi

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_EthSwt\_00064 :**  *Name* EthSwtPublicCddHeaderFile

of CDDs.

96 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthSwt\_00104 :**  *Name* EthSwtSetForwardingModeApi

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthSwt\_00060 :** 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthSwt\_00090 :** 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthSwt\_00088 :**  *Name* EthSwtSetPortMirrorStateApi

*Type* EcucBooleanParamDef

*Name* EthSwtSetPortLoopbackModeApi

*Name* EthSwtSetMacLearningModeApi

*Value Configuration Class Pre-compile time* X All Variants

*Description* Enables /disables EthSwt\_SetForwardingMode API.

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Enables / Disables EthSwt\_SetMacLearningMode API.

*Link time* -- *Post-build time* --

*Description* Enables / Disables EthSwt\_SetPortLoopbackModeApi API

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Description* Enables / Disables EthSwt\_SetPortMirrorState API

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* EthSwtGeneral

*Scope / Dependency* scope: local

*Parent Container* EthSwtGeneral

*Scope / Dependency* scope: local

*Parent Container* EthSwtGeneral

*Scope / Dependency* scope: local

*Parent Container* EthSwtGeneral

97 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

*Value Configuration Class Pre-compile time* X All Variants

*Description* Enables / Disables EthSwt\_SetPortTestMode API

*Value Configuration Class Pre-compile time* X All Variants

*Description* Enables / Disables EthSwt\_SetPortTxModeApi API

*Value Configuration Class Pre-compile time* X All Variants

*Description* Enables / Disables EthSwt\_SetSwitchPortMode API

*Value Configuration Class Pre-compile time* X All Variants

*Description* Enables / Disables EthSwt\_SetSwitchReg API.

*Value Configuration Class Pre-compile time* X All Variants

*Scope / Dependency* scope: local

*Parent Container* EthSwtGeneral

*Scope / Dependency* scope: local

*Parent Container* EthSwtGeneral

*Scope / Dependency* scope: local

*Parent Container* EthSwtGeneral

*Scope / Dependency* scope: local

*Parent Container* EthSwtGeneral

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*SWS Item* **ECUC\_EthSwt\_00089 :**  *Name* EthSwtSetPortTestModeApi

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthSwt\_00091 :**  *Name* EthSwtSetPortTxModeApi

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthSwt\_00117 :**  *Name* EthSwtSetSwitchPortModeApi

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthSwt\_00067 :**  *Name* EthSwtSetSwitchRegApi

*Type* EcucBooleanParamDef

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

98 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

*Link time* -- *Post-build time* --

*Scope / Dependency* scope: local

*Parent Container* EthSwtGeneral

*Scope / Dependency* scope: local

*Parent Container* EthSwtGeneral

*Scope / Dependency* scope: local

*Parent Container* EthSwtGeneral

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_EthSwt\_00119 :** 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthSwt\_00050 :**  *Name* EthSwtStoreConfigurationApi

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthSwt\_00105 :**  *Name* EthSwtVerifyConfigApi

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthSwt\_00031 :**  *Name* EthSwtVersionInfoApi *Parent Container* EthSwtGeneral

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthSwt\_00085 :** 

*Description* Enables / Disables version info API.

*Name* EthSwtStartSwitchPortAutoNegotiationApi

*Value Configuration Class Pre-compile time* X All Variants

*Description* Enables / Disables EthSwt\_StoreConfiguration API.

*Value Configuration Class Pre-compile time* X All Variants

*Description* Enables /disables EthSwt\_VerifyConfig API.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Description* Enables / Disables EthSwt\_StartSwitchPortAutoNegotiation API

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

99 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

*Name* EthSwtWritePortMirrorConfigurationApi

*Value Configuration Class Pre-compile time* X All Variants

*Description* Enables / Disables EthSwt\_WriteTrcvRegister API.

*Value Configuration Class Pre-compile time* X All Variants

*Description* Enables / Disables EthSwt\_WritePortMirrorConfiguration API

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Parent Container* EthSwtGeneral

*Scope / Dependency* scope: local

*Parent Container* EthSwtGeneral

*Scope / Dependency* scope: local

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthSwt\_00070 :**  *Name* EthSwtWriteTrcvRegisterApi

*Type* EcucBooleanParamDef

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*No Included Containers* 

100 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

EthSwtGeneral : EcucParamConfContainerDef EthSwtIndex :EcucIntegerParamDef

EthSwtDevErrorDetect :EcucBooleanParamDef defaultValue = false

EthSwtVersionInfoApi :EcucBooleanParamDef defaultValue = false

> EthSwtGetBufferLevelApi : EcucBooleanParamDef

EthSwtGetArlTableApi :EcucBooleanParamDef

EthSwtSetMacLearningModeApi : EcucBooleanParamDef

EthSwtPersistentConfigurationResult : EcucBooleanParamDef

> EthSwtGetSwitchRegApi : EcucBooleanParamDef

EthSwtReadTrcvRegisterApi : EcucBooleanParamDef

EthSwtLinkDownCallout :EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = 1

EthSwtLinkUpCallout :EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = 1

EthSwtMainFunctionPeriod : EcucFloatParamDef min = 0 max = INF

> EthSwtGetPortSignalQualityApi : EcucBooleanParamDef

EthSwtGetSwitchIdentifierApi : EcucBooleanParamDef

EthSwtReadPortMirrorConfigurationApi : EcucBooleanParamDef

> EthSwtSetPortMirrorStateApi : EcucBooleanParamDef

EthSwtSetPortLoopbackModeApi : EcucBooleanParamDef

EthSwtGetPortCableDiagnosticsResultApi : EcucBooleanParamDef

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

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter +parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

EthSwtGetCfgHexDumpLengthApi : EcucBooleanParamDef EthSwtGetTxStatsApi : EcucBooleanParamDef defaultValue = false EthSwtLowPowerModeSupport : EcucBooleanParamDef defaultValue = false lowerMultiplicity = 0

EcucBooleanParamDef defaultValue = false

EthSwtManagementSupportApi : EcucBooleanParamDef

EthSwtSetSwitchPortModeApi : EcucBooleanParamDef

EthSwtGetBaudRateApi : EcucBooleanParamDef

> EthSwtGetCfgRaw : EcucBooleanParamDef

EthSwtStartSwitchPortAutoNegotiationApi : EcucBooleanParamDef

upperMultiplicity = 1 EthSwtSetForwardingModeApi :

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

defaultValue = false EthSwtVerifyConfigApi :

EthSwtResetConfigurationApi : EcucBooleanParamDef

EthSwtStoreConfigurationApi : EcucBooleanParamDef

EthSwtGetPortMacAddrApi : EcucBooleanParamDef

EthSwtGetDropCountApi : EcucBooleanParamDef

EthSwtEnableVlanApi :EcucBooleanParamDef

EthSwtGetMacLearningModeApi : EcucBooleanParamDef

EthSwtGetRxStatsApi :EcucBooleanParamDef

EthSwtSetSwitchRegApi : EcucBooleanParamDef

EthSwtWriteTrcvRegisterApi :

EthSwtPersistentConfigurationResultUser : EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = 1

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

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

EcucStringParamDef lowerMultiplicity = 0 upperMultiplicity = \* minLength = 1 maxLength = 32

> EthSwtGetPortIdentifierApi : EcucBooleanParamDef

EthSwtWritePortMirrorConfigurationApi : EcucBooleanParamDef

> EthSwtGetPortMirrorStateApi : EcucBooleanParamDef

EthSwtSetPortTestModeApi : EcucBooleanParamDef

EthSwtSetPortTxModeApi : EcucBooleanParamDef

EthSwtGetCfgHexDumpApi : EcucBooleanParamDef

EthSwtGetTxErrorCounterValuesApi : EcucBooleanParamDef defaultValue = false

EcucBooleanParamDef

EthSwtGlobalTimeSupportApi : EcucBooleanParamDef

EthSwtMgmtInfoIndicationTimeout : EcucFloatParamDef

EthSwtGetSwitchPortModeApi : EcucBooleanParamDef

> EthSwtGetLinkStateApi : EcucBooleanParamDef

EthSwtGetDuplexModeApi : EcucBooleanParamDef

min = 0 max = INF

EcucBooleanParamDef EthSwtLinkDownUser :EcucFunctionNameDef

+parameter

+parameter

upperMultiplicity = 1 EthSwtPublicCddHeaderFile :

lowerMultiplicity = 0 upperMultiplicity = 1

EthSwtLinkUpUser :EcucFunctionNameDef lowerMultiplicity = 0

min = 0 max = 255

101 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

EthSwtGetCfgDataRawDone : EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 12: EthSwtGeneral**

<span id="page-101-0"></span>**10.1.5 EthSwtPort**

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_EthSwt\_00005 :** 

*Description* Configuration of one Ethernet Switch Port.

*SWS Item* **ECUC\_EthSwt\_00047 : (Obsolete)**  *Name* EthSwtPortEnableLinkDownCallback

**Tags:**

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthSwt\_00013 :** 

atp.Status=obsolete

*Description* Enables the callback <User>\_LinkDown for this EthSwtPort if an IEEE802.1X link loss is detected.

atp.StatusRevisionBegin=4.3.1

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Specifies the instance ID of the configured Ethernet Switch Port.

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

<User> is defined by EthSwtLinkDownUser.

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

*Container Name* EthSwtPort

*Parent Container* EthSwtPort

*Scope / Dependency* scope: local

*Name* EthSwtPortIdx *Parent Container* EthSwtPort

*Multiplicity* true

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Parent Container* EthSwtPort

*Multiplicity* 0..1

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_EthSwt\_00114 :**  *Name* EthSwtPortMacLayerSpeed

*Type* EcucEnumerationParamDef

*Description* Defines the baud rate of the MAC layer.

102 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

*Range* ETH\_MAC\_LAYER\_SPEED\_100M --

*Description* Defines the MAC layer subtype of this EthSwtPort.

scope: ECU

*SWS Item* **ECUC\_EthSwt\_00113 :**  *Name* EthSwtPortMacLayerSubType

*Type* EcucEnumerationParamDef

scope: ECU

*Description* Defines the MAC layer type of this EthSwtPort.

*SWS Item* **ECUC\_EthSwt\_00072 :**  *Name* EthSwtPortMacLayerType

*Type* EcucEnumerationParamDef

*Parent Container* EthSwtPort

*Multiplicity* 0..1

*Parent Container* EthSwtPort

*Multiplicity* 0..1

*Post-Build Variant Multiplicity* true *Post-Build Variant Value* true

*Multiplicity Configuration* 

*Configuration* 

*Class* 

*Value* 

*Class* 

*Scope / Dependency* 

*Post-Build Variant Multiplicity* true *Post-Build Variant Value* true

*Multiplicity Configuration* 

*Configuration* 

*Class* 

*Value* 

*Class* 

*Scope / Dependency*  ETH\_MAC\_LAYER\_SPEED\_10G -- ETH\_MAC\_LAYER\_SPEED\_10M -- ETH\_MAC\_LAYER\_SPEED\_1G --

*Post-build time* --

*Post-build time* --

*Range* REDUCED Reduced media-independent interface

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME,

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME,

REVERSED reversed media-independent interface

SERIAL low-power and low pin-count serial

STANDARD standard media-independent interface UNIVERSAL\_SERIAL Universal low-power and low pin-count

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME, VARIANT-

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME, VARIANT-

103 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

*Post-build time* --

*Post-build time* --

AUTOSAR CP Release 4.3.1

VARIANT-POST-BUILD

VARIANT-POST-BUILD

(to provide direct connection between

8b/10b-coded media-independent

serial 8b/10b-coded mediaindependent interface

POST-BUILD

POST-BUILD

two Ethernet MACs)

interface

RvMII)

*Range* ETHSWT\_PORT\_MAC\_LAYER\_TYPE\_XGMII MAC layer interface (data)

*Post-build time* --

*Post-build time* --

*Range* ETHSWT\_PORT\_1000BASE\_T physical layer interface 1000BASE-

*Post-Build Variant Multiplicity* 

*Post-Build* 

*Multiplicity Configuration* 

*Configuration* 

*Class* 

*Value* 

*Class* 

*Scope / Dependency* 

*Variant Value* true

true

scope: ECU

*Description* Defines the physical layer type of this EthSwtPort.

*SWS Item* **ECUC\_EthSwt\_00054 :**  *Name* EthSwtPortPhysicalLayerType

*Type* EcucEnumerationParamDef

scope: ECU

*Parent Container* EthSwtPort

*Multiplicity* 0..1

*Post-Build Variant Multiplicity* true *Post-Build Variant Value* true

*Multiplicity Configuration* 

*Configuration* 

*Class* 

*Value* 

*Class* 

*Scope / Dependency*  ETHSWT\_PORT\_MAC\_LAYER\_TYPE\_XMII MAC layer interface (data)

ETHSWT\_PORT\_MAC\_LAYER\_TYPE\_XXGMII MAC layer interface (data)

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME,

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME,

ETHSWT\_PORT\_1000BASE\_T1 physical layer interface 1000BASE-

ETHSWT\_PORT\_100BASE\_T1 physical layer interface 100BASE-

ETHSWT\_PORT\_100BASE\_TX physical layer interface 100BASE-

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME,

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME,

dependency: If a EthSwtPort has an EthSwtPortPhysicalLayerType then EthSwtPort

104 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

*Post-build time* --

*Post-build time* --

AUTOSAR CP Release 4.3.1

bandwith class 1Gbit/s (e.g. GMII, RGMII, SGMII, RvGMII, USGMII)

bandwith class 100Mbit/s (e.g. RMII, RvMII, SMII,

bandwith class 10Gbit/s

VARIANT-POST-BUILD

VARIANT-POST-BUILD

T (1Gbit/s, 4 pairs). Used for

T1 (1Gbit/s, 1 pair). Used for

T1 (100Mbit/s, 1 pair). Used for

TX (100Mbit/s, 2 pairs). Used for

VARIANT-POST-BUILD

VARIANT-POST-BUILD

consumer electronic.

consumer electronic.

automotive.

automotive.

shall reference an EthTrcv.

*Name* EthSwtPortPredefinedMacAddresses

*regularExpression* [0-9a-fA-F]{2}[[:-][0-9a-fA-F]{2}]{5}

not configured it is a standard port.

*Description* Specifies a list of 48-bit physical addresses (MAC addresses) which can be reached via this port in network byte order.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

Note that further addresses can be learned during runtime.

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Description* Set a special role of the Ethernet switch port. It is either a host port or a up link port. If

*Range* ETHSWT\_HOST\_PORT The hostPort is connected to an ECU (host

ETHSWT\_UP\_LINK\_PORT A CouplingPort can be connected to

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

dependency: One Ethernet switch shall have either exactly one host port or at least one up link port. In case of having a host port also multiple up link port can exist.

*SWS Item* **ECUC\_EthSwt\_00032 :** 

*Type* EcucStringParamDef

*Parent Container* EthSwtPort

*Multiplicity* 0..\*

*Default value* - *maxLength* - *minLength* --

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Name* EthSwtPortRole *Parent Container* EthSwtPort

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

*SWS Item* **ECUC\_EthSwt\_00101 :** 

*Type* EcucEnumerationParamDef

true

scope: local

*Post-Build Variant* 

*Class*

105 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

A master switch shall be connected by one host port with the host ecu.

AUTOSAR CP Release 4.3.1

ecu). The host ECU controls the connected CouplingElement (e.g. Ethernet switch).

another CouplingPort of a CouplingElement

(CouplingElement.ecuInstance) using the CouplingPortConnection. This is used to

located on the same ECU

model a cascaded switch.

A slave switch shall be connected to a master switch by one up link port.

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

dependency: If EthSwtPortPhysicalLayerType is defined, then EthSwtPortTrcvRef holds the reference to the corresponding EthTrcv.

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

> Description Determines the membership of this port to the virtual network, i.e. frames with this VID can be received and

*Description* Reference to the Ethernet transceiver driver this EthSwtPort is connected

*Description* Enables/Disables the Switch-port specific timestamping.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

EthSwtPortEgress 1 Configuration of one Ethernet Switch Port Egress behavior. EthSwtPortIngress 1 Configuration of one Ethernet Switch Port ingress behavior.

transmitted via this port.

*SWS Item* **ECUC\_EthSwt\_00112 :**  *Name* EthSwtPortTimeStampSupport

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthSwt\_00041 :**  *Name* EthSwtPortTrcvRef

with.

*Container Name Multiplicity Scope / Dependency* 

*Type* Symbolic name reference to [ EthTrcvConfig ]

*Parent Container* EthSwtPort

*Scope / Dependency* scope: local

*Parent Container* EthSwtPort

*Scope / Dependency* scope: ECU

EthSwtPortVlanMembership 0..4095

*Multiplicity* 0..1

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Post-Build Variant* 

*Included Containers* 

*Class* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

106 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

EthSwtConfig : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

EthSwtPortIdx : EcucIntegerParamDef min = 0 max = 255 symbolicNameValue = true EthSwtPortTrcvRef : EcucSymbolicNameReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 EthSwtPortPhysicalLayerType : EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

EthSwtPortPredefinedMacAddresses :EcucStringParamDef

regularExpression = [0-9a-fA-F]{2}[[:-][0-9a-fA-F]{2}]{5}

lowerMultiplicity = 0 upperMultiplicity = \*

EthSwtPortVlanMembership : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 4095

EthSwtPortMacLayerType : EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

EthSwtPortIngress : EcucParamConfContainerDef

EthSwtPortRole : EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

+literal

+literal

+parameter

+parameter

+literal

+literal

+literal

+literal +literal

+literal +literal

+literal

+literal

+parameter

EthSwtPortEgress : EcucParamConfContainerDef

EthSwtPortMacLayerSubType : EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

**Figure 13: EthSwtPort**

+subContainer

+parameter

+parameter

+reference

+parameter

+parameter

+parameter

+subContainer

+subContainer

EthSwtPortMacLayerSpeed : EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

ETHSWT\_PORT\_100BASE\_TX :EcucEnumerationLiteralDef ETHSWT\_PORT\_1000BASE\_T :EcucEnumerationLiteralDef ETHSWT\_PORT\_100BASE\_T1 :EcucEnumerationLiteralDef ETHSWT\_PORT\_1000BASE\_T1 :EcucEnumerationLiteralDef

> ETHSWT\_PORT\_MAC\_LAYER\_TYPE\_XXGMII : EcucEnumerationLiteralDef

> > EthSwtPortTimeStampSupport : EcucBooleanParamDef

> > > +literal

+literal +literal

EthSwtPortVlanMembershipId : EcucIntegerParamDef min = 0 max = 4094

+parameter

EthSwtPortVlanForwardingType : EcucEnumerationParamDef

EthSwtPortVlanDefaultPriority : EcucIntegerParamDef min = 0 max = 7

ETHSWT\_HOST\_PORT :EcucEnumerationLiteralDef ETHSWT\_UP\_LINK\_PORT :EcucEnumerationLiteralDef

STANDARD : EcucEnumerationLiteralDef REDUCED :EcucEnumerationLiteralDef REVERSED : EcucEnumerationLiteralDef SERIAL :EcucEnumerationLiteralDef UNIVERSAL\_SERIAL : EcucEnumerationLiteralDef

ETH\_MAC\_LAYER\_SPEED\_10M : EcucEnumerationLiteralDef ETH\_MAC\_LAYER\_SPEED\_100M : EcucEnumerationLiteralDef ETH\_MAC\_LAYER\_SPEED\_1G : EcucEnumerationLiteralDef ETH\_MAC\_LAYER\_SPEED\_10G : EcucEnumerationLiteralDef

ETHSWT\_NOT\_SENT : EcucEnumerationLiteralDef ETHSWT\_SENT\_UNTAGGED : EcucEnumerationLiteralDef ETHSWT\_SENT\_TAGGED : EcucEnumerationLiteralDef

+parameter

ETHSWT\_PORT\_MAC\_LAYER\_TYPE\_XGMII : EcucEnumerationLiteralDef

ETHSWT\_PORT\_MAC\_LAYER\_TYPE\_XMII : EcucEnumerationLiteralDef

EthTrcvConfig : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+parameter

+destination

+literal

+literal +literal

+literal

+literal

+literal +literal

EthTrcvIdx : EcucIntegerParamDef min = 0 max = 255 symbolicNameValue = true

EthSwtPort : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

107 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

AUTOSAR CP Release 4.3.1

EthSwtPortEnableLinkDownCallback : EcucBooleanParamDef

Please note that the functional behavior of the ingress and egress port of a switch is implemented in hardware in the switch devices (see [0\)](#page-8-5). Thus, the configuration of **EthSwtPort** and described in the following has to be written to the switch device or is

> *Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

EthSwtPortIngressDropUntagged shall be set to FALSE.

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

If EthSwtPortIngressDefaultVlan is configured

dependency: If EthSwtPortIngressDefaultPriority is configured (multiplicity

set to 1) then EthSwtPortIngressDefaultVlan shall be configured.

*Description* Configuration of one Ethernet Switch Port ingress behavior.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

related to the switch configuration.

*SWS Item* **ECUC\_EthSwt\_00014 :**  *Container Name* EthSwtPortIngress

*SWS Item* **ECUC\_EthSwt\_00096 :** 

*Description* Default priority for ingress.

*Type* EcucIntegerParamDef

*Parent Container* EthSwtPortIngress

*Name* EthSwtPortIngressDefaultPriority

<span id="page-107-0"></span>**10.1.6 EthSwtPortIngress**

*Configuration Parameters* 

*Multiplicity* 0..1

*Range* 0 .. 7 *Default value* 0

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_EthSwt\_00095 :**  *Name* EthSwtPortIngressDefaultVlan

*Parent Container* EthSwtPortIngress *Description* Default VLAN for ingress.

*Type* EcucIntegerParamDef

*Multiplicity* 0..1

*Default value* 1

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*Range* 0 .. 4094

*Post-Build Variant* 

*Class* 

108 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

dependency: If EthSwtPortIngressDefaultVlan is configured (multiplicity set

to 1) then EthSwtPortIngressDefaultPriority shall be configured.

EthSwtPortIngressDropUntagged shall be set to FALSE.

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

dependency: If EthSwtPortIngressDropUntagged is set to TRUE then EthSwtPortIngressDefaultVlan and EthSwtPortIngressDefaultPriority

will be tagged with this VLAN Id. This tagging happen also if the arriving message already has a VLAN Id, it will be overwritten by the defined one. If this parameter is not defined no changes to the VLAN Id shall happen at

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

If this parameter is not defined no general port based traffic class

If EthSwtPortIngressDefaultVlan is configured

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_EthSwt\_00097 :** 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_EthSwt\_00015 :** 

*Parent Container* EthSwtPortIngress

*Type* EcucIntegerParamDef

*Name* EthSwtPortIngressVlanModification

this ingress port.

*Parent Container* EthSwtPortIngress

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* true

*Multiplicity* 0..1

*Default value* --

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*Range* 0 .. 4095

*Scope / Dependency* scope: ECU

*Multiplicity* 0..1

*Range* 0 .. 7 *Default value* --

*SWS Item* **ECUC\_EthSwt\_00023 :** 

*Parent Container* EthSwtPortIngress

*Type* EcucIntegerParamDef

*Name* EthSwtPortTrafficClassAssignment

*Scope / Dependency* scope: local

*Name* EthSwtPortIngressDropUntagged

*Description* Defines the ingress behavior for untagged frames.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

parameters shall not be configured.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

be assigned this traffic class.

assignment is done.

*Description* If this parameter is defined all messages which arrive at this ingress port

109 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

*Description* If this parameter is defined all arriving messages at this ingress port shall

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

Defines a priority regeneration where the

priority regeneration shall be performed.

messages with a specific priority

traffic class

EthSwtPriorityRegenerationIngressPriority is replaced by EthSwtPriorityRegenerationRegeneratedPriority. The EthSwtPriorityRegeneration is optional in case no

In case a EthSwtPriorityRegeneration is defined it shall have 8 mappings, one for each priority.

Defines a priority based traffic class assignment. All

(EthSwtPriorityTrafficClassAssignmentTrafficClass).

(EthSwtPriorityTrafficClassAssignmentPriority) arriving at this ingress port or, if enabled regenerated priorities (EthSwtPriorityRegeneration), shall be assigned to a

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

EthSwtPortPolicer 0..32760 Definition of Rate Policing parameters.

*Container Name Multiplicity Scope / Dependency* 

*Post-Build Variant* 

*Included Containers* 

*Class* 

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: ECU

EthSwtPriorityRegeneration 0..8

<sup>t</sup>0..8

EthSwtPriorityTrafficClassAssignmen

110 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

EthSwtPriorityRegenerationIngressPriority : EcucIntegerParamDef

EthSwtPriorityRegenerationRegeneratedPriority : EcucIntegerParamDef

EthSwtPortIngressDefaultVlan : EcucIntegerParamDef

EthSwtPortIngressDefaultPriority : EcucIntegerParamDef

EthSwtPriorityTrafficClassAssignmentPriority : EcucIntegerParamDef

EthSwtPriorityTrafficClassAssignmentTrafficClass : EcucIntegerParamDef

> BLOCK\_SOURCE : EcucEnumerationLiteralDef

+destination

+literal +literal

> EthSwtPortVlanMembership : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 4095

+subContainer

DROP\_FRAME : EcucEnumerationLiteralDef

min = 0 max = 7

+parameter

+parameter

+parameter

min = 0 max = 7

min = 0 max = 4094 lowerMultiplicity = 0 upperMultiplicity = 1 defaultValue = 1

min = 0 max = 7 lowerMultiplicity = 0 upperMultiplicity = 1 defaultValue = 0

min = 0 max = 7

min = 0 max = 7

EthSwtPortRatePolicedByteCount : EcucIntegerParamDef

EthSwtPortRatePolicedTimeInterval : EcucFloatParamDef

EthSwtPortRatePolicedPriority : EcucIntegerParamDef

EthSwtPortRateViolationAction : EcucEnumerationParamDef

EthSwtPortRateVlanMembershipRef : EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 4095

min = 1

+parameter

+parameter

+parameter

+parameter

+reference

+parameter

+parameter

+parameter

min = 0 max = INF

min = 0 max = 7 lowerMultiplicity = 0 upperMultiplicity = 1

EthSwtPort : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

EthSwtPriorityRegeneration : EcucParamConfContainerDef

EthSwtPortIngressVlanModification : EcucIntegerParamDef

EthSwtPortTrafficClassAssignment : EcucIntegerParamDef

EthSwtPriorityTrafficClassAssignment : EcucParamConfContainerDef

EthSwtPortIngressDropUntagged : EcucBooleanParamDef

lowerMultiplicity = 0 upperMultiplicity = 8

defaultValue = FALSE

EthSwtPortPolicer : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 32760

lowerMultiplicity = 0 upperMultiplicity = 8

min = 0 max = 4095 lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

+parameter

+parameter

+parameter

+subContainer

+subContainer

**Figure 14: EthSwtPortIngress**

min = 0 max = 7 lowerMultiplicity = 0 upperMultiplicity = 1

EthSwtPortIngress : EcucParamConfContainerDef

+subContainer

111 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

received in a configured EthSwtPortRatePolicedTimeInterval.

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

configured EthSwtPortRateVlanMembershipRef.

dependency: If no priority is configured the rate policing only applies to the

EthSwtPortRatePolicedByteCount can be received without a rate limitation.

*Description* Defines the priority which this rate policy shall be limited on. If no priority is given this rate policy is not considering priority.

*Description* Amount of Byte Counts (excluding Header information) which can be

18446744073709551615

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

<span id="page-111-0"></span>**10.1.7 EthSwtPortPolicer**

*Multiplicity* true

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 1

*Range* 1 ..

*Multiplicity* 0..1

*Range* 0 .. 7 *Default value* --

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_EthSwt\_00076 :** 

*Parent Container* EthSwtPortPolicer

*Multiplicity* 1

*Name* EthSwtPortRatePolicedTimeInterval

*Description* Time interval in seconds where a configured

*Post-Build Variant* 

*Class* 

*Scope / Dependency* scope: local

*Default value* -- *Post-Build Variant Value* true

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_EthSwt\_00074 :**  *Container Name* EthSwtPortPolicer

*SWS Item* **ECUC\_EthSwt\_00075 :** 

*Parent Container* EthSwtPortPolicer

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_EthSwt\_00077 :**  *Name* EthSwtPortRatePolicedPriority

*Parent Container* EthSwtPortPolicer

*Type* EcucIntegerParamDef

*Name* EthSwtPortRatePolicedByteCount

*Description* Definition of Rate Policing parameters.

112 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

*Type* EcucFloatParamDef

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Action to be taken when the rate policy criteria defined for this EthSwtPortPolicer

*Range* BLOCK\_SOURCE All incoming traffic from the violating

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Range* ]0 .. INF[

*Scope / Dependency* scope: local

*Parent Container* EthSwtPortPolicer

*Multiplicity* 1

*Post-Build Variant Value* true

*Post-Build Variant* 

*Configuration* 

*Value* 

*Class* 

*Class* 

*Scope / Dependency* 

*SWS Item* **ECUC\_EthSwt\_00078 :**  *Name* EthSwtPortRateViolationAction

are met.

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_EthSwt\_00081 :** 

*Parent Container* EthSwtPortPolicer

*Multiplicity* 0..4095

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

**10.1.8 EthSwtPriorityRegeneration**

*SWS Item* **ECUC\_EthSwt\_00057 :**  *Container Name* EthSwtPriorityRegeneration

<span id="page-112-0"></span>*No Included Containers* 

*Name* EthSwtPortRateVlanMembershipRef

*Description* References the Vlans this rate policy shall apply to.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Type* Reference to [ EthSwtPortVlanMembership ]

*Default value* -- *Post-Build Variant Value* true

113 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

AUTOSAR CP Release 4.3.1

Source based on the MAC-Address is

violation of the rate policy is dropped.

blocked.

If no EthSwtPortRateVlanMembershipRef is configured the rate policing

applies only on the configured EthSwtPortRatePolicedPriority.

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

DROP\_FRAME The received frame which led to the

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

Defines a priority regeneration where the

shall be performed.

one for each priority.

*Name* EthSwtPriorityRegenerationIngressPriority

*Description* Message priority of the incoming message.

*Name* EthSwtPriorityRegenerationRegeneratedPriority

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Message priority the incoming message will be tagged with.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

EthSwtPriorityRegenerationRegeneratedPriority.

EthSwtPriorityRegenerationIngressPriority is replaced by

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

The EthSwtPriorityRegeneration is optional in case no priority regeneration

In case a EthSwtPriorityRegeneration is defined it shall have 8 mappings,

114 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

specific priority (EthSwtPriorityTrafficClassAssignmentPriority) arriving at

*Description* Defines a priority based traffic class assignment. All messages with a

*Description* 

*Class* 

*Post-Build Variant* 

*Multiplicity* true

*SWS Item* **ECUC\_EthSwt\_00058 :** 

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_EthSwt\_00059 :** 

*Type* EcucIntegerParamDef

*Parent Container* EthSwtPriorityRegeneration

<span id="page-113-0"></span>**10.1.9 EthSwtPriorityTrafficClassAssignment**

*Container Name* EthSwtPriorityTrafficClassAssignment

*SWS Item* **ECUC\_EthSwt\_00027 :** 

*Parent Container* EthSwtPriorityRegeneration

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 1

*Multiplicity* 1

*No Included Containers* 

*Range* 0 .. 7 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: ECU

*Range* 0 .. 7 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: ECU

this ingress port or, if enabled regenerated priorities

(EthSwtPriorityTrafficClassAssignmentTrafficClass).

*Post-Build Variant* 

*Class* 

*Multiplicity* true

*SWS Item* **ECUC\_EthSwt\_00028 :** 

*Description* Message priority.

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_EthSwt\_00029 :** 

*Description* Traffic Class value.

*Type* EcucIntegerParamDef

*Name* EthSwtPriorityTrafficClassAssignmentPriority *Parent Container* EthSwtPriorityTrafficClassAssignment

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Configuration of one Ethernet Switch Port Egress behavior.

*Name* EthSwtPriorityTrafficClassAssignmentTrafficClass

*Parent Container* EthSwtPriorityTrafficClassAssignment

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 1

*Multiplicity* 1

*No Included Containers* 

*Configuration Parameters* 

*Range* 0 .. 7 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: ECU

<span id="page-114-0"></span>**10.1.10 EthSwtPortEgress**

*SWS Item* **ECUC\_EthSwt\_00007 :**  *Container Name* EthSwtPortEgress

*SWS Item* **ECUC\_EthSwt\_00008 :** 

*Parent Container* EthSwtPortEgress

*Name* EthSwtPortEgressLastSchedulerRef

*Range* 0 .. 7 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: ECU

(EthSwtPriorityRegeneration), shall be assigned to a traffic class

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

115 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

*Description* Reference to the port scheduler which is the last in the egress port

structure.

*Type* Reference to [ EthSwtPortScheduler ]

*Container Name Multiplicity Scope / Dependency* 

EthSwtPortEgressLastSchedulerRef : EcucReferenceDef

EthSwtPortScheduler : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+destination

EthSwtPortShaper : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

EthSwtPortFifo : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

EthSwtPortFifo 1..\* Represents a Fifo in the egress port. EthSwtPortScheduler 1..\* Represents a Scheduler in the egress port. EthSwtPortShaper 0..\* Represents a Shaper in the egress port.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

> EthSwtPortSchedulerAlgorithm : EcucEnumerationParamDef

+literal +literal

+literal

+parameter

+reference

EthSwtPortSchedulerPredecessor : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

EthSwtPortShaperIdleSlope : EcucIntegerParamDef lowerMultiplicity = 0 upperMultiplicity = 1

EthSwtPortEgressPredecessorFifoRef : EcucReferenceDef

EthSwtPortFifoTrafficClassAssignment : EcucIntegerParamDef

EthSwtPortFifoMinimumLength : EcucIntegerParamDef

min = 0 max = 7 lowerMultiplicity = 0 upperMultiplicity = 8

+parameter

+reference

+destination

+destination

+destination

+parameter

+subContainer

+destination

min = 0 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

*Multiplicity* 1

*Included Containers* 

EthSwtPortEgress : EcucParamConfContainerDef

*Post-Build Variant Value* true

*Scope / Dependency* scope: local

+subContainer

+reference

+subContainer

+subContainer

<span id="page-115-0"></span>**10.1.11 EthSwtPortScheduler**

*SWS Item* **ECUC\_EthSwt\_00017 :**  *Container Name* EthSwtPortScheduler

*Description* Represents a Scheduler in the egress port.

**Figure 15: EthSwtPortEgress**

*Post-Build Variant* true

116 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

AUTOSAR CP Release 4.3.1

ETHSWT\_SCHEDULER\_DEFICIT\_ROUND\_ROBIN : EcucEnumerationLiteralDef ETHSWT\_SCHEDULER\_WEIGHTED\_ROUND\_ROBIN : EcucEnumerationLiteralDef ETHSWT\_SCHEDULER\_STRICT\_PRIORITY : EcucEnumerationLiteralDef

> EthSwtPortSchedulerPredecessorOrder : EcucIntegerParamDef

EthSwtPortEgressPredecessorRef : EcucChoiceReferenceDef

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Range* ETHSWT\_SCHEDULER\_DEFICIT\_ROUND\_ROBIN deficit round robin

ETHSWT\_SCHEDULER\_STRICT\_PRIORITY strict priority

ETHSWT\_SCHEDULER\_WEIGHTED\_ROUND\_ROBIN weighted round robin

*Pre-compile time* X VARIANT-PRE-

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-

> *Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

This value has to be understood as a relative value, i.e. the value shows only the relative ordering of the elements. The highest value has the highest priority and gaps are allowed (not dense based). The values need

1..\* Defines an ordered list of predecessors for this scheduler.

*Multiplicity* 

*Class* 

*Parent* 

*Multiplicity* 1

*Variant Value* true

*Included Containers* 

*Post-Build Variant* 

*Class* 

*Multiplicity* true

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 1

EthSwtPortSchedulerPredecesso

*Post-Build* 

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

r

*Multiplicity Configuration* 

*Configuration Parameters* 

*SWS Item* **ECUC\_EthSwt\_00018 :**  *Name* EthSwtPortSchedulerAlgorithm

*Description* Defines the scheduler algorithm.

*Type* EcucEnumerationParamDef

scope: local

*Container Name Multiplicity Scope / Dependency* 

<span id="page-116-0"></span>**10.1.12 EthSwtPortSchedulerPredecessor**

*Container Name* EthSwtPortSchedulerPredecessor

*Description* Defines an ordered list of predecessors for this scheduler.

*SWS Item* **ECUC\_EthSwt\_00019 :** 

*SWS Item* **ECUC\_EthSwt\_00020 :** 

*Name* EthSwtPortSchedulerPredecessorOrder *Parent Container* EthSwtPortSchedulerPredecessor

*Description* Defines the order of the scheduler predecessors.

*Container* EthSwtPortScheduler

117 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

to be unique within one EthSwtPortScheduler.

AUTOSAR CP Release 4.3.1

COMPILE

BUILD

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_EthSwt\_00010 :** 

*Name* EthSwtPortEgressPredecessorRef *Parent Container* EthSwtPortSchedulerPredecessor

*Description* Choice reference to the scheduler predecessor.

EthSwtPortShaper ]

18446744073709551615

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Type* Choice reference to [ EthSwtPortFifo , EthSwtPortScheduler ,

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Range* 0 ..

*Scope / Dependency* scope: ECU

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Post-Build Variant Value* true

*No Included Containers* 

*Post-Build Variant* 

*Class* 

*Scope / Dependency* scope: local

<span id="page-117-0"></span>**10.1.13 EthSwtPortShaper**

*Multiplicity* true

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 0..1

*Range* 0 ..

*Scope / Dependency* scope: local

*Default value* -- *Post-Build Variant Value* true

*SWS Item* **ECUC\_EthSwt\_00021 :**  *Container Name* EthSwtPortShaper

*SWS Item* **ECUC\_EthSwt\_00042 :**  *Name* EthSwtPortShaperIdleSlope

*Parent Container* EthSwtPortShaper

*Type* EcucIntegerParamDef

*Description* Represents a Shaper in the egress port.

118 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Description* Defines the increase of credit in bits per second for the AVB shaper.

18446744073709551615

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*SWS Item* **ECUC\_EthSwt\_00009 :** 

*Parent Container* EthSwtPortShaper

*Multiplicity* 1

*No Included Containers* 

*Post-Build Variant* 

*Class* 

*Post-Build Variant Value* true

<span id="page-118-0"></span>**10.1.14 EthSwtPortFifo**

*Multiplicity* true

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 0..1

*Range* 0 ..

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: ECU

*Parent Container* EthSwtPortFifo

*SWS Item* **ECUC\_EthSwt\_00012 :** 

*Name* EthSwtPortFifoTrafficClassAssignment

*Default value* --

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_EthSwt\_00011 :** 

*SWS Item* **ECUC\_EthSwt\_00098 :**  *Name* EthSwtPortFifoMinimumLength

*Type* EcucIntegerParamDef

*Parent Container* EthSwtPortFifo

*Description* Represents a Fifo in the egress port.

*Container Name* EthSwtPortFifo

*Scope / Dependency* scope: local

*Name* EthSwtPortEgressPredecessorFifoRef

*Type* Reference to [ EthSwtPortFifo ]

*Description* Reference to the fifo which is the predecessor for this shaper.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

119 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

*Description* FIFO minimum length in Byte. This assignment is used to configure a guaranteed size of a configured FIFO.

18446744073709551615

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Defines which traffic classes are assigned to this Fifo.

*Multiplicity* 0..8

*Range* 0 .. 7 *Default value* -- *Post-Build Variant Value* true

*No Included Containers* 

*Post-Build Variant* 

*Class* 

*Multiplicity* true

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 1

*Multiplicity* 1

*Range* 0 .. 7 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_EthSwt\_00026 :** 

*Name* EthSwtPortVlanForwardingType *Parent Container* EthSwtPortVlanMembership

*Type* EcucEnumerationParamDef

*Scope / Dependency* scope: ECU

*Type* EcucIntegerParamDef

<span id="page-119-0"></span>**10.1.15 EthSwtPortVlanMembership**

*SWS Item* **ECUC\_EthSwt\_00079 :**  *Container Name* EthSwtPortVlanMembership

*SWS Item* **ECUC\_EthSwt\_00056 :**  *Name* EthSwtPortVlanDefaultPriority *Parent Container* EthSwtPortVlanMembership

*Type* EcucIntegerParamDef

with.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Description* Description Determines the membership of this port to the virtual network,

*Description* Determines the standard output-priority outgoing messages will be tagged

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

ETHSWT\_SENT\_TAGGED The message with the specific

ETHSWT\_SENT\_UNTAGGED The message with the specific

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Defines how the message with a specific VLAN Id shall be handled.

i.e. frames with this VID can be received and transmitted via this port.

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

120 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

*Range* ETHSWT\_NOT\_SENT The message with the specific

AUTOSAR CP Release 4.3.1

VLAN Id shall not be sent at this

VLAN Id shall be sent with its VLAN

port.

Id at this port.

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

> *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Description* Determines the VID of the virtual network this port belongs to.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Configuration of one Ethernet Switch SPI access (if SPI is used).

*Link time* -- *Post-build time* --

sequence.

*Pre-compile time* X All Variants

Container gives EthSwt driver information about one SPI

access one single EthSwt hardware chip.

One SPI sequence used by EthSwt driver is in exclusive use for it. No other driver is allowed to access this sequence. EthSwt driver may use one sequence to access n EthSwt hardware chips of the same type or n sequences are used to

If a EthSwt hardware has no SPI interface, there is no instance

*Post-Build Variant Value* true

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*No Included Containers* 

<span id="page-120-0"></span>**10.1.16 EthSwtSpi**

*Post-Build Variant* 

*Class* 

*Range* 0 .. 4094

*Scope / Dependency* scope: ECU

*Container Name* EthSwtSpi

*Multiplicity* true

EthSwtSpiSequence 1..\*

*Multiplicity Configuration* 

*Configuration Parameters* 

*Included Containers* 

scope: ECU

*SWS Item* **ECUC\_EthSwt\_00080 :**  *Name* EthSwtPortVlanMembershipId *Parent Container* EthSwtPortVlanMembership

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_EthSwt\_00030 :** 

*Container Name Multiplicity Scope / Dependency* 

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

121 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

of this container.

AUTOSAR CP Release 4.3.1

VLAN Id shall sent untagged.

Container gives EthSwt driver information about one SPI sequence. One SPI sequence used by EthSwt driver is in exclusive use for it. No other driver is allowed to access this sequence. EthSwt driver may use one

sequence to access n EthSwt hardware chips of the same type or n sequences are used to access one single EthSwt hardware chip. If a EthSwt hardware has no SPI interface, there is no instance of this

*Pre-compile time* X All Variants

*Description* This parameter is used to define whether the access to the Spi sequence

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

is synchronous or asynchronous. true: SPI access is synchronous. false: SPI access is asynchronous.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Description* Reference to a Spi sequence configuration container.

*Type* Symbolic name reference to [ SpiSequence ]

*Value Configuration Class Pre-compile time* X All Variants

<span id="page-121-0"></span>**10.1.17 EthSwtSpiSequence**

*Description* 

*Class* 

*Post-Build Variant* 

*Multiplicity* true

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 0..1

*Default value* --

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: ECU

*Multiplicity* 0..\*

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: ECU

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_EthSwt\_00035 :**  *Name* EthSwtSpiSequenceName *Parent Container* EthSwtSpiSequence

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_EthSwt\_00034 :**  *Container Name* EthSwtSpiSequence

*SWS Item* **ECUC\_EthSwt\_00036 :**  *Name* EthSwtSpiAccessSynchronous

*Parent Container* EthSwtSpiSequence

*Type* EcucBooleanParamDef

container.

122 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*No Included Containers* 

EthSwtConfig : EcucParamConfContainerDef

> lowerMultiplicity = 1 upperMultiplicity = \*

EthSwtSpiSequence : EcucParamConfContainerDef

+subContainer

lowerMultiplicity = 1 upperMultiplicity = \*

**Figure 16: EthSwt Spi interaction**

<span id="page-122-0"></span>**10.1.18 EthSwtNvm**

*Multiplicity* true

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 1

*Post-Build Variant Value* true

*Post-Build Variant* 

*Class* 

123 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

*Description* Reference to the Nvm block description in the Nvm module configuration.

EthSwtSpi : EcucParamConfContainerDef

> lowerMultiplicity = 0 upperMultiplicity = 1

EthSwtSpiSequenceName : EcucSymbolicNameReferenceDef

EthSwtSpiAccessSynchronous : EcucBooleanParamDef

*Description* Configuration of one Ethernet Switch Nvm usage in case the module

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Type* Symbolic name reference to [ NvMBlockDescriptor ]

*Value Configuration Class Pre-compile time* X All Variants

*Pre-compile time* X All Variants

requires non volatile memory in the Ecu to store switch configuration.

lowerMultiplicity = 0 upperMultiplicity = \*

+reference

+subContainer

+parameter

*SWS Item* **ECUC\_EthSwt\_00043 :** 

*SWS Item* **ECUC\_EthSwt\_00044 :**  *Name* EthSwtNvmBlockDescriptorRef

*Container Name* EthSwtNvm

*Parent Container* EthSwtNvm

*Scope / Dependency* scope: ECU

lowerMultiplicity = 0 upperMultiplicity = 1 AUTOSAR CP Release 4.3.1

SpiSequence : EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1 *(from SPI)*

+destination

SpiSequenceId : EcucIntegerParamDef symbolicNameValue = true

*(from Sequence)*

max = 255

+parameter

*No Included Containers* 

EthSwtConfig : EcucParamConfContainerDef

> lowerMultiplicity = 1 upperMultiplicity = \*

EthSwtNvmBlockDescriptorRef : EcucSymbolicNameReferenceDef

**Figure 17: EthSwt NvM interaction**

+reference

124 of 124 Document ID 656: AUTOSAR\_SWS\_EthernetSwitchDriver - AUTOSAR confidential -

NvMBlockDescriptor : EcucParamConfContainerDef

+destination

+subContainer

EthSwtNvm : EcucParamConfContainerDef

> lowerMultiplicity = 0 upperMultiplicity = 1

> > upperMultiplicity = 65536 lowerMultiplicity = 1 *(from Nvm)*

AUTOSAR CP Release 4.3.1

NvMNvramBlockIdentifier : EcucIntegerParamDef

symbolicNameValue = true

*(from Nvm)*

min = 2 max = 65535

+parameter