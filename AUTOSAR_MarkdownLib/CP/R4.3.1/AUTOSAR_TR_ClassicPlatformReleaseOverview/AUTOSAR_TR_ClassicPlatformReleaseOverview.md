Updated according to R4.3.1

Initial release

1 of 59 Document ID 000: AUTOSAR\_TR\_ClassicPlatformReleaseOverview - AUTOSAR confidential -

**Document Title** Classic Platform Release

**Release Life Cycle Status** R4.3 is in Evolution, R4.3 supersedes R4.2

**Date Release Changed by Change Description**

Release Management

Release Management

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 000

**Document Status** Final

**Part of Standard Release** 4.3.1

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

Overview

3 of 59 Document ID 000: AUTOSAR\_TR\_ClassicPlatformReleaseOverview - AUTOSAR confidential -

This document provides an overview of the complement of AUTOSAR specifications of the AUTOSAR standard "Classic Platform" comprising the initial Release 4.3.1 and

This release of the Classic Platform depends on the standard "Foundation" in

These dependencies are refined in the trace information of the requirements in the respective specifications, i.e. requirement in SWS DLT refers to the protocol

Chapter [3](#page-4-0) provides a summary of changes that were implemented since the

 Chapter [4](#page-11-0) contains the overview of specifications comprising the Release 4.3.1 in its latest Revision . This chapter is structured according to the clusters

 Chapter [6](#page-22-0) contains the detailed revision history of all released specifications. Chapter [7.1](#page-56-1) provides a set of definitions aimed to increase the understanding

defines protocols implemented by Classic Platform and

Chapter [2](#page-3-0) provides a list of documentation references.

Chapter [5](#page-20-0) contains remarks about known technical deficiencies.

of the content of this document and the Release 4.3.1.

being in use in AUTOSAR Release 4.3.1.

contains main requirements to complete the trace hierarchy.

<span id="page-2-0"></span>**1 Introduction**

its latest Revision .

Release 1.3.0, which

<span id="page-2-1"></span>**1.1 Scope of this document**

<span id="page-2-2"></span>**1.2 Dependencies to other standards**

specification in the Foundation standard.

This document is structured as follows:

preceding Release 4.2

<span id="page-2-3"></span>**1.3 Content of chapters**

4 of 59 Document ID 000: AUTOSAR\_TR\_ClassicPlatformReleaseOverview - AUTOSAR confidential -

<span id="page-3-0"></span>**2 Related documentation**

2) AUTOSAR specifications in general

3) Change Documentation

4) Glossary

1) Release Overview and Revision History

5 of 59 Document ID 000: AUTOSAR\_TR\_ClassicPlatformReleaseOverview - AUTOSAR confidential -

This chapter contains a summary of changes which were implemented since the

In AUTOSAR R4.3.0, the concept work focused on improving the sustainability of the AUTOSAR standard by introducing the first-time support of Vehicle2X communication and by extending the cryptographic faculties of AUTOSAR towards a complete cryptographic protection stack. The SOME/IP data handling has been

Additionally, further improvements have been applied to the Diagnostic information

The following concepts in 3.1.1.1.1 – 3.1.1.1.7 have been introduced.

**3.1.1.1.1 Hardware Test Management on Startup and Shutdown**

shutdown hardware tests on a running AUTOSAR system.

**3.1.1.1.4 Decentralized Configuration Extension 01**

of the DEXT e.g. "Roles&Rights Management".

The concept introduces interfaces that allow the monitoring of the startup and

The concept completes the AUTOSAR crypto stack by adding Crypto Interface and Crypto Driver. These new modules allow the integration of heterogeneous hardware

Together with the concept, the Crypto Service Manager has been reworked to provide a unique interface, meeting all requirements of today's automotive security.

The concept V2X Support adds support of Vehicle2X communication mechanisms to the AUTOSAR standard, especially the support of wireless ITS-G5 message handling and support of V2X applications distributed over multiple ECUs in a vehicle

Based on the already implemented concept "Decentralized Configuration", the concept Extension 01 extends the functional capabilities of the Diagnostic Extract (OBD / WWH-OBD, FIM, J1939 ) and adds capabilities for creation and maintenance

<span id="page-4-0"></span>**3 Summary of changes** 

extended to newly support large messages.

handling and Rapid Prototyping.

<span id="page-4-3"></span>**3.1.1.1 Introduced Concepts**

**3.1.1.1.2 Crypto Interface**

and software solutions.

**3.1.1.1.3 V2X Support**

network.

previous Release 4.2.

<span id="page-4-1"></span>**3.1 Release 4.3.0**

<span id="page-4-2"></span>**3.1.1 Concepts**

6 of 59 Document ID 000: AUTOSAR\_TR\_ClassicPlatformReleaseOverview - AUTOSAR confidential -

**3.1.1.1.5 Profile for Data Exchange Points**

expected for a given data exchange point.

**3.1.1.1.6 Extended Buffer Access for Rapid Prototyping**

**3.1.1.1.7 SOME/IP Transport Protocol (Segmenter)**

SOME/IP messages bigger than 127kByte.

<span id="page-5-0"></span>**3.1.1.2 Impacts of Concepts**

provides a detailed overview.

the particular concept.

the actually impacted specifications.

modification of existing ECU images to insert such memory interfaces.

The concept "Profile for Data Exchange Points" aims for improving the interoperability between AUTOSAR tools by providing means for describing which data is

The "Extended Buffer Access Method for Rapid Prototyping" concept enhances the existing AUTOSAR rapid prototyping (RP) methods by adding support for the use case of a quick validation of a software algorithm in the context of an ECU environment before final integration into a production ECU build. This is achieved by providing a well-defined memory interface that ensures that all communicated AUTOSAR signals are accessible by rapid prototyping tools (RPT) and to support the

The concept introduces a SOME/IP segmenter module to enable handling of

The introduced concepts had impact on several specifications. The following table

Specifications in **bold** font are completely new specifications originating from

Specifications in *italic* font are affected indirectly as they provide artefacts for

Please note that some of the specifications are marked by special text formatting:

7 of 59 Document ID 000: AUTOSAR\_TR\_ClassicPlatformReleaseOverview - AUTOSAR confidential -

**Affected specifications**

**and shutdown**

**up and shutdown**

Hardware Test Management on Startup and Shutdown

Crypto Interface

V2X Support

**Concept Name Specification Long Name Class. Standard**

**Specification and Integration of Hardware Test** 

Specification of Secure Onboard Communication

**Specification of Vehicle-2-X Geo Networking**

**Specification of Vehicle-2-X Basic Transport**

**Specification of Wireless Ethernet Transceiver** 

*Specification of ECU Configuration Parameters (XML)*

**Requirements on Vehicle-2-X Communication**

**Specification of Vehicle-2-X Facilities Specification of Vehicle-2-X Management Specification of Wireless Ethernet Driver**

Specification of Ethernet Interface Predefined Names in AUTOSAR

*Software Component Template*

*Basic Software UML Model* Layered Software Architecture List of Basic Software Modules

Requirements on AUTOSAR Features

*Specification of ECU Configuration Parameters (XML)*

**Management at start up and shutdown**

Specification of Crypto Service Manager

Requirements on AUTOSAR Features

**Specification of Crypto Interface**

**Specification of Crypto Driver Specification of Crypto Interface**

*Software Component Template* Requirements on Crypto Stack

*Basic Software UML Model* Layered Software Architecture List of Basic Software Modules

Glossary

**Driver**

Glossary

*System Template*

**Specification of Hardware Test Manager on start up** 

aux CP **Requirements on Hardware Test Manager on start** 

Main Requirements FO

Main Requirements FO

AUTOSAR CP Release 4.3.1

std CP

CP

aux

std CP

aux

CP

8 of 59 Document ID 000: AUTOSAR\_TR\_ClassicPlatformReleaseOverview - AUTOSAR confidential -

**Affected specifications**

Standardization Template Generic Structure Template

*Meta Model*

Methodology

Schema

Template

Methodology

*System Template*

Profile for Data Exchange Points

Decentralized Configuration Extension 01

Extended Buffer

Rework of DLT for Classic- and Adaptive Platform

Access

**Concept Name Specification Long Name Class. Standard**

**Interoperability Of Autosar Tools Supplement** Requirements on Interoperability of AUTOSAR Tools

Requirements on Standardization Template

Supplementary material of the AUTOSAR XML

Basic Software Module Description Template

Requirements on Runtime Environment

Requirements on AUTOSAR Features

Specification of Diagnostic Log and Trace

Requirements on Diagnostic Log and Trace

*Specification of ECU Configuration Parameters (XML)*

Requirements on Basic Software Module Description

**Diagnostic, Log and Trace Protocol Specification**

Specification of Diagnostic Communication Manager

*Specification of ECU Configuration Parameters (XML)*

Requirements on Software Component Template

Main Requirements FO

*System Template* CP

Requirements on Diagnostic Extract Template aux

*Meta Model-generated XML Schema*

Interoperability of AUTOSAR Tools Requirements on Methodology

Predefined Names in AUTOSAR

Diagnostic Extract Template

Specification of RTE Software

*Software Component Template*

*Basic Software UML Model*

Specification of PDU Router

*Software Component Template Basic Software UML Model*

Layered Software Architecture List of Basic Software Modules AUTOSAR CP Release 4.3.1

std

aux

std

std

aux

std

aux

CP

CP

FO

CP

9 of 59 Document ID 000: AUTOSAR\_TR\_ClassicPlatformReleaseOverview - AUTOSAR confidential -

**Affected specifications**

SOME/IP Transport

<span id="page-8-0"></span>**3.1.2 Specifications**

<span id="page-8-1"></span>**3.1.2.1 New Specifications**

<span id="page-8-2"></span>**3.1.2.2 Migrated Specifications**

Glossary (UID 055, TR, aux)

<span id="page-8-3"></span>**3.1.2.3 Obsolete Specifications**

<span id="page-8-4"></span>**3.1.2.4 Reworked specifications**

Platform to the AUTOSAR Foundation standard:

Main Requirements (UID 054, RS, aux)

Project Objectives (UID 599, RS, aux)

Protocol

**Concept Name Specification Long Name Class. Standard**

SOME/IP Protocol Specification FO

aux CP *Specification of ECU Configuration Parameters (XML)*

**Specification on SOME/IP Transport Protocol**

General Specification on Transformers Specification of COM Based Transformer

Specification of SOME/IP Transformer

Specification of E2E Transformer

Specification of Socket Adaptor

*Basic Software UML Model*

Layered Software Architecture List of Basic Software Modules

In addition to the above listed new specifications which were introduced via Concepts, the following documents and templates were added with R4.3.0:

With this release, the following specifications were moved from AUTOSAR Classic

*System Template*

 ARXML Serialization Rules (UID 779, TPS, std) Modeling Show Cases Report (UID 789, TR, aux)

NV Data Handling Guideline (UID 810, EXP, aux)

Requirements on Diagnostic (UID 004, SRS, aux)

The following specification is set to status "obsolete" in this release:

Specification of Crypto Abstraction Library (UID 438, SWS, std)

The following documents have been changed fundamentally in R4.3.0:

Modeling Show Cases Examples (UID 790, EXP, aux)

Macro Encapsulation of Library Calls (UID 808, EXP, aux)

AUTOSAR CP Release 4.3.1

std

CP

10 of 59 Document ID 000: AUTOSAR\_TR\_ClassicPlatformReleaseOverview - AUTOSAR confidential -

 Requirements on Synchronized Time-Base Manager (UID 420, SRS, aux) Specification of Synchronized Time-Base Manager (UID 421, SWS, std) Specification of Time Synchronization over CAN (UID 674, SWS, std) Specification of Time Synchronization over FlexRay (UID 675, SWS, std) Specification of Time Synchronization over Ethernet (UID 676, SWS, std)

The following main aspects have been addressed to fulfill user needs for improved precision of Global Time Synchronization and better support of automotive use

Additionally, the Diagnostic Log and Trace has been reworked in the course of the

Specification of Diagnostic Log and Trace (UID 351, SWS, std)

There were no major changes regarding the Release Documentation.

The AUTOSAR Release 4.3.1 focuses on bug fixing according to the objective of

cases:

Rate Correction added

<span id="page-9-0"></span>**3.1.3 Release Documentation**

revisions in the AUTOSAR release strategy.

No concepts have been incorporated in this revision.

No new specifications have been added with R4.3.1.

<span id="page-9-1"></span>**3.2 Release 4.3.1**

<span id="page-9-2"></span>**3.2.1 Concepts**

<span id="page-9-3"></span>**3.2.2 Specifications**

<span id="page-9-4"></span>**3.2.2.1 New Specifications**

 Time precision measurement support added Time/status notification mechanism added

AUTOSAR specific TLV for Ethernet added

Harmonization of <Bus>TSyn interface to StbM

Resident time compensation for Ethernet switches added

 Offset message formats changed (for CAN / FlexRay) Support for immediate Time Synchronization added

"Rework of DLT for Classic- and Adaptive Platform" concept:

11 of 59 Document ID 000: AUTOSAR\_TR\_ClassicPlatformReleaseOverview - AUTOSAR confidential -

<span id="page-10-0"></span>**3.2.2.2 Migrated Specifications**

<span id="page-10-1"></span>**3.2.2.3 Obsolete Specifications**

<span id="page-10-2"></span>**3.2.2.4 Reworked specifications**

<span id="page-10-3"></span>**3.2.3 Release Documentation**

Platform to the AUTOSAR Foundation standard:

Requirements on Methodology (UID 362, RS)

No specifications have been reworked fundamentally.

With this release, the following specifications were moved from AUTOSAR Classic

Specification of ECU State Manager with fixed state machine (UID 444, SWS)

Requirements on Diagnostic Log and Trace (UID 350, SRS)

The following specification is set to status "obsolete" in this release:

 Technical Safety Concept Status Report (UID 233, TR) Requirements on AUTOSAR Features (UID 294, RS)

There were no major changes regarding the Release Documentation.

12 of 59 Document ID 000: AUTOSAR\_TR\_ClassicPlatformReleaseOverview - AUTOSAR confidential -

AUTOSAR\_EXP\_AIBodyAndComfort

AUTOSAR\_EXP\_CDDDesignAndIntegrationGuideli

These clusters are then further structured by subcategories to provide a better orientation to the specification users. The assignment of the specifications to those

**Long Name File Name Life** 

Change Documentation AUTOSAR\_TR\_ChangeDocumentation

AUTOSAR Specification Hashes AUTOSAR\_TR\_SpecificationHashes

Basic Software UML Model AUTOSAR\_MOD\_BSWUMLModel

ne

History AUTOSAR\_TR\_ReleaseOverviewAndRevHistory

<span id="page-11-0"></span>**4 Specification overview**

 Methodology and Manifests Methodology and Templates

Mode Management

System Services

clusters is shown below.

**Cluster: Release Documentation**

Release Overview and Revision

**Cluster: Body and Comfort** Explanation of Application Interfaces of the Body and

Comfort Domain

**Cluster: BSW General**

integration guideline

Complex Driver design and

Release Documentation

 Body and Comfort BSW General

 Communication Communication

Chassis

 Crypto Diagnostics General Global Time

 HMI IO

 Libraries MCAL Memory

Powertrain

 RTE Safety

Tools

The published specifications are divided up into the clusters

AUTOSAR CP Release 4.3.1

**cycle changes**

13 of 59 Document ID 000: AUTOSAR\_TR\_ClassicPlatformReleaseOverview - AUTOSAR confidential -

**Long Name File Name Life** 

AUTOSAR\_EXP\_ErrorDescription

AUTOSAR\_SRS\_BSWGeneral

AUTOSAR\_SWS\_BSWGeneral

Guide to BSW Distribution AUTOSAR\_EXP\_BSWDistributionGuide

List of Basic Software Modules AUTOSAR\_TR\_BSWModuleList

Specification of Platform Types AUTOSAR\_SWS\_PlatformTypes Specification of Standard Types AUTOSAR\_SWS\_StandardTypes

Requirements on CAN AUTOSAR\_SRS\_CAN Requirements on Communication AUTOSAR\_SRS\_COM

Requirements on FlexRay AUTOSAR\_SRS\_FlexRay Requirements on Gateway AUTOSAR\_SRS\_Gateway

Requirements on Transformer AUTOSAR\_SRS\_Transformer Requirements on TTCAN AUTOSAR\_SRS\_TTCAN

Requirements on LIN AUTOSAR\_SRS\_LIN Requirements on Module XCP AUTOSAR\_SRS\_XCP

AUTOSAR\_EXP\_ApplicationLevelErrorHandling

AUTOSAR\_EXP\_InterruptHandlingExplanation

AUTOSAR\_TR\_BSWUMLModelModelingGuide

AUTOSAR\_SWS\_CommunicationStackTypes

AUTOSAR\_SWS\_CompilerAbstraction

AUTOSAR\_ASWS\_TransformerGeneral

AUTOSAR\_EXP\_AIChassis

AUTOSAR\_SRS\_SAEJ1939

AUTOSAR\_SRS\_E2E

AUTOSAR\_SRS\_Ethernet

AUTOSAR\_SRS\_IPDUMultiplexer

AUTOSAR\_SRS\_NetworkManagement

AUTOSAR\_SRS\_SPIHandlerDriver

AUTOSAR\_SWS\_LargeDataCOM

AUTOSAR\_SRS\_SecureOnboardCommunication

AUTOSAR\_SRS\_V2XCommunication New in

R4.3.0

Description of the AUTOSAR

Explanation of Error Handling on

Explanation of Interrupt Handling

General Requirements on Basic

General Specification of Basic

Modeling Guidelines of Basic Software EA UML Model

Specification of Compiler

Explanation of Application Interfaces of the Chassis Domain

**Cluster: Communication** General Specification on

Requirements on E2E Communication Protection

Requirements on Ethernet Support in AUTOSAR

Requirements on I-PDU

Requirements on Network

Requirements on Secure Onboard Communication

Requirements on Vehicle-2-X

Specification of Large Data

Requirements on SPI

Multiplexer

Management

Handler/Driver

Communication

COM

Requirements on BSW Modules

Specification of Communication

standard errors

Application Level

within AUTOSAR

Software Modules

Software Modules

Stack Types

Abstraction

**Cluster: Chassis**

Transformers

for SAE J1939

AUTOSAR CP Release 4.3.1

**cycle changes**

14 of 59 Document ID 000: AUTOSAR\_TR\_ClassicPlatformReleaseOverview - AUTOSAR confidential -

**Long Name File Name Life** 

Specification of CAN Driver AUTOSAR\_SWS\_CANDriver Specification of CAN Interface AUTOSAR\_SWS\_CANInterface

Specification of Communication AUTOSAR\_SWS\_COM

Specification of Ethernet Driver AUTOSAR\_SWS\_EthernetDriver

Specification of I-PDU Multiplexer AUTOSAR\_SWS\_IPDUMultiplexer

Specification of LIN Driver AUTOSAR\_SWS\_LINDriver Specification of LIN Interface AUTOSAR\_SWS\_LINInterface

Specification of Module XCP AUTOSAR\_SWS\_XCP

AUTOSAR\_SWS\_SAEJ1939RequestManager

AUTOSAR\_SWS\_SAEJ1939TransportLayer

AUTOSAR\_SWS\_CANNetworkManagement

AUTOSAR\_SWS\_CANStateManager

AUTOSAR\_SWS\_CANTransceiverDriver

AUTOSAR\_SWS\_COMBasedTransformer

AUTOSAR\_SWS\_CANTransportLayer

AUTOSAR\_SWS\_DiagnosticOverIP

AUTOSAR\_SWS\_EthernetInterface

AUTOSAR\_SWS\_FlexRayInterface

AUTOSAR\_SWS\_EthernetStateManager

AUTOSAR\_SWS\_EthernetTransceiverDriver

AUTOSAR\_SWS\_FlexRayARTransportLayer

AUTOSAR\_SWS\_FlexRayISOTransportLayer

AUTOSAR\_SWS\_FlexRayStateManager

AUTOSAR\_SWS\_FlexRayTransceiverDriver

AUTOSAR\_SWS\_LINNetworkManagement

AUTOSAR\_SWS\_LINStateManager

AUTOSAR\_SWS\_E2ETransformer

AUTOSAR\_SWS\_LINTransceiverDriver

AUTOSAR\_SWS\_SAEJ1939NetworkManagement

AUTOSAR\_SWS\_FlexRayNetworkManagement

Specification of a Request Manager for SAE J1939

Specification of a Transport Layer for SAE J1939

Specification of CAN Network

Specification of CAN Transceiver

Specification of CAN Transport

Specification of Diagnostic over

Specification of Ethernet State

Specification of Ethernet

Specification of Ethernet Transceiver Driver

Specification of FlexRay AUTOSAR Transport Layer

Specification of FlexRay

Specification of FlexRay ISO

Specification of FlexRay Network

Specification of FlexRay State

Specification of LIN Network

Specification of LIN Transceiver

Specification of Module E2E

Specification of Network Management for SAE J1939

Specification of LIN State

Specification of FlexRay Transceiver Driver

Specification of COM Based

Specification of CAN State

Management

Manager

Driver

Layer

IP

Interface

Manager

Interface

Transport Layer

Management

Management

Transformer

Manager

Driver

Manager

Transformer

AUTOSAR CP Release 4.3.1

**cycle changes**

15 of 59 Document ID 000: AUTOSAR\_TR\_ClassicPlatformReleaseOverview - AUTOSAR confidential -

**Long Name File Name Life** 

Specification of PDU Router AUTOSAR\_SWS\_PDURouter

Specification of Socket Adaptor AUTOSAR\_SWS\_SocketAdaptor

Specification of TTCAN Driver AUTOSAR\_SWS\_TTCANDriver Specification of TTCAN Interface AUTOSAR\_SWS\_TTCANInterface

er

Requirements on Crypto Stack AUTOSAR\_SRS\_CryptoStack

Specification of TCP/IP Stack AUTOSAR\_SWS\_TcpIp

AUTOSAR\_SWS\_NetworkManagementInterface

AUTOSAR\_SWS\_SecureOnboardCommunication

AUTOSAR\_SWS\_ServiceDiscovery

AUTOSAR\_SWS\_SPIHandlerDriver

AUTOSAR\_SWS\_SOMEIPTransformer

AUTOSAR\_SWS\_UDPNetworkManagement

AUTOSAR\_SWS\_V2XBasicTransport New in

AUTOSAR\_SWS\_V2XFacilities New in

AUTOSAR\_SWS\_V2XGeoNetworking New in

AUTOSAR\_SWS\_V2XManagement New in

AUTOSAR\_SWS\_WirelessEthernetDriver New in

AUTOSAR\_SWS\_SOMEIPTransportProtocol New in

AUTOSAR\_SWS\_WirelessEthernetTransceiverDriv

AUTOSAR\_SWS\_EthernetSwitchDriver

AUTOSAR\_SWS\_CryptoServiceManager

AUTOSAR\_SWS\_DiagnosticCommunicationManag

AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicat

AUTOSAR\_SWS\_DiagnosticEventManager

AUTOSAR\_SWS\_DiagnosticLogAndTrace

Specification of Crypto Driver AUTOSAR\_SWS\_CryptoDriver New in

Specification of Crypto Interface AUTOSAR\_SWS\_CryptoInterface New in

Utilization of Crypto Services AUTOSAR\_EXP\_UtilizationOfCryptoServices

ionManager

er

Specification of Network Management Interface

Specification of Service

Specification of SOME/IP

Specification of UDP Network

Specification of Vehicle-2-X

Specification of Vehicle-2-X

Specification of Vehicle-2-X

Specification of Wireless

Specification of Wireless Ethernet Transceiver Driver

Specification on SOME/IP

Transport Protocol

**Cluster: Crypto**

Specification of Vehicle-2-X Geo

Specification on Ethernet Switch

Specification of Crypto Service

Specification of a Diagnostic Communication Manager for

Specification of Diagnostic Event

Specification of Diagnostic Log

**Cluster: Diagnostics** Specification of Diagnostic Communication Manager

Specification of SPI Handler/Driver

Communication

Discovery

Transformer

Management

Facilities

Driver

Manager

SAE J1939

Manager

and Trace

Networking

Management

Ethernet Driver

Basic Transport

Specification of Secure Onboard

AUTOSAR CP Release 4.3.1

**cycle changes**

R4.3.0

R4.3.0

R4.3.0

R4.3.0

R4.3.0

New in R4.3.0

R4.3.0

R4.3.0

R4.3.0

16 of 59 Document ID 000: AUTOSAR\_TR\_ClassicPlatformReleaseOverview - AUTOSAR confidential -

**Long Name File Name Life** 

AUTOSAR\_EXP\_AIUserGuide

AUTOSAR\_RS\_SWCModeling

AUTOSAR\_TR\_SWCModelingGuide

AUTOSAR\_MOD\_AISpecification

AUTOSAR\_SWS\_TimeSyncOverCAN

AUTOSAR\_SWS\_TimeSyncOverFlexRay

AUTOSAR\_SWS\_TimeSyncOverEthernet

AUTOSAR\_SRS\_IOHWAbstraction

AUTOSAR\_SWS\_IOHardwareAbstraction

AUTOSAR\_TR\_AIMeasurementCalibrationDiagnosti

AUTOSAR\_SRS\_SynchronizedTimeBaseManager

AUTOSAR\_SWS\_SynchronizedTimeBaseManager

AUTOSAR\_EXP\_AIHMIMultimediaAndTelematics

Application Interface Examples AUTOSAR\_MOD\_AISpecificationExamples

Predefined Names in AUTOSAR AUTOSAR\_TR\_PredefinedNames

cs

Virtual Functional Bus AUTOSAR\_EXP\_VFB

Requirements on ADC Driver AUTOSAR\_SRS\_ADCDriver Requirements on DIO Driver AUTOSAR\_SRS\_DIODriver

Requirements on ICU Driver AUTOSAR\_SRS\_ICUDriver Requirements on OCU Driver AUTOSAR\_SRS\_OCUDriver Requirements on Port Driver AUTOSAR\_SRS\_PortDriver Requirements on PWM Driver AUTOSAR\_SRS\_PWMDriver Specification of ADC Driver AUTOSAR\_SWS\_ADCDriver Specification of DIO Driver AUTOSAR\_SWS\_DIODriver

Specification of ICU Driver AUTOSAR\_SWS\_ICUDriver

Layered Software Architecture AUTOSAR\_EXP\_LayeredSoftwareArchitecture

AUTOSAR\_TR\_AIDesignPatternsCatalogue

AUTOSAR\_RS\_Features Obsolete

**Cluster: General**

Catalogue

Guide

Features

Guide

Interfaces

System Modeling

Unique Names for

**Cluster: Global Time**

Time-Base Manager

Time-Base Manager

Specification of Time Synchronization over CAN

Specification of Time

Specification of Time

**Cluster: HMI**

**Cluster: IO**

Abstraction

Abstraction

Application Design Patterns

Application Interfaces User

Requirements on AUTOSAR

Requirements on SW-C and

SW-C and System Modeling

Documentation, Measurement and Calibration: Modeling and Naming Aspects including Automatic Generation

XML Specification of Application

Requirements on Synchronized

Specification of Synchronized

Synchronization over FlexRay

Synchronization over Ethernet

Requirements on I/O Hardware

Specification of I/O Hardware

Explanation of Application Interfaces of the HMI, Multimedia

and Telematics Domain

AUTOSAR CP Release 4.3.1

**cycle changes**

in R4.3.1

17 of 59 Document ID 000: AUTOSAR\_TR\_ClassicPlatformReleaseOverview - AUTOSAR confidential -

**Long Name File Name Life** 

AUTOSAR\_SWS\_BFXLibrary

AUTOSAR\_SWS\_EFXLibrary

AUTOSAR\_SWS\_IFXLibrary

AUTOSAR\_SWS\_MFXLibrary

AUTOSAR\_SWS\_IFLLibrary

AUTOSAR\_SWS\_MFLLibrary

AUTOSAR\_SWS\_E2ELibrary

NV Data Handling Guideline AUTOSAR\_EXP\_NVDataHandling New in

AUTOSAR\_SRS\_EEPROMDriver

AUTOSAR\_SRS\_MemoryServices

AUTOSAR\_SWS\_EEPROMAbstraction

AUTOSAR\_SWS\_FlashEEPROMEmulation

AUTOSAR\_SRS\_MemoryHWAbstractionLayer

AUTOSAR\_EXP\_MacroEncapsulationofInterpolation

AUTOSAR\_SWS\_CryptoAbstractionLibrary Obsolete

Specification of OCU Driver AUTOSAR\_SWS\_OCUDriver Specification of Port Driver AUTOSAR\_SWS\_PortDriver Specification of PWM Driver AUTOSAR\_SWS\_PWMDriver

Requirements on Libraries AUTOSAR\_SRS\_Libraries

Specification of CRC Routines AUTOSAR\_SWS\_CRCLibrary

General Requirements on SPAL AUTOSAR\_SRS\_SPALGeneral Requirements on Core Test AUTOSAR\_SRS\_CoreTest Requirements on GPT Driver AUTOSAR\_SRS\_GPTDriver Requirements on MCU Driver AUTOSAR\_SRS\_MCUDriver Specification of Core Test AUTOSAR\_SWS\_CoreTest Specification of GPT Driver AUTOSAR\_SWS\_GPTDriver Specification of MCU Driver AUTOSAR\_SWS\_MCUDriver

Requirements on Flash Driver AUTOSAR\_SRS\_FlashDriver Requirements on Flash Test AUTOSAR\_SRS\_FlashTest

Requirements on RAM Test AUTOSAR\_SRS\_RAMTest

Specification of EEPROM Driver AUTOSAR\_SWS\_EEPROMDriver Specification of Flash Driver AUTOSAR\_SWS\_FlashDriver

Calls

**Cluster: Libraries**

Calls

Routines

Routines

Library

Driver

Services

Abstraction

Emulation

Point Routines

Math Routines

**Cluster: MCAL**

**Cluster: Memory**

Requirements on EEPROM

Requirements on Memory Hardware Abstraction Layer

Requirements on Memory

Specification of EEPROM

Specification of Flash EEPROM

Macro Encapsulation of Library

Specification of Bit Handling

Specification of Extended Fixed

Specification of Fixed Point Math

Specification of Floating Point

Specification of Floating Point

Specification of SW-C End-to-End Communication Protection

Interpolation Routines

Specification of Fixed Point Interpolation Routines

Specification of Crypto Abstraction Library

AUTOSAR CP Release 4.3.1

**cycle changes**

New in R4.3.0

in R4.3.0

R4.3.0

18 of 59 Document ID 000: AUTOSAR\_TR\_ClassicPlatformReleaseOverview - AUTOSAR confidential -

**Long Name File Name Life** 

AUTOSAR\_SWS\_MemoryAbstractionInterface

AUTOSAR\_RS\_FeatureModelExchangeFormat

AUTOSAR\_TPS\_FeatureModelExchangeFormat

AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

AUTOSAR\_RS\_MethodologyAndTemplatesGeneral

AUTOSAR\_TR\_InteroperabilityOfAutosarToolsSuppl

AUTOSAR\_RS\_BSWModuleDescriptionTemplate

AUTOSAR\_RS\_DiagnosticExtractTemplate

AUTOSAR\_RS\_ECUResourceTemplate

AUTOSAR\_RS\_StandardizationTemplate

AUTOSAR\_RS\_SoftwareComponentTemplate

AUTOSAR\_RS\_ECUConfiguration

AUTOSAR\_SWS\_NVRAMManager

ARXML Serialization Rules AUTOSAR\_TPS\_ARXMLSerializationRules New in

AUTOSAR\_MOD\_MiscSupport

AUTOSAR\_MOD\_GeneralBlueprints

AUTOSAR\_TR\_FrancaIntegration

AUTOSAR\_MMOD\_XMLSchema

Modeling Show Cases Examples AUTOSAR\_EXP\_ModelingShowCases New in

Modeling Show Cases Report AUTOSAR\_TR\_ModelingShowCases New in

AUTOSAR\_TR\_AutosarModelConstraints

Specification of Flash Test AUTOSAR\_SWS\_FlashTest Specification of FlexRay Driver AUTOSAR\_SWS\_FlexRayDriver

Specification of RAM Test AUTOSAR\_SWS\_RAMTest

Specification of Memory Mapping AUTOSAR\_SWS\_MemoryMapping

Diagnostic Extract Template AUTOSAR\_TPS\_DiagnosticExtractTemplate

Generic Structure Template AUTOSAR\_TPS\_GenericStructureTemplate

ement

Meta Model AUTOSAR\_MMOD\_MetaModel

Methodology AUTOSAR\_TR\_Methodology

Specification of Memory Abstraction Interface

Specification of NVRAM

AUTOSAR Feature Model Exchange Format Requirements

AUTOSAR Feature Model

AUTOSAR Miscellaneous

Collection of blueprints for AUTOSAR M1 models

Collection of constraints on AUTOSAR M1 models

General Requirements on Methodology and Templates

Integration of Franca IDL Software Component

Interoperability Of Autosar Tools

Requirements on Basic Software Module Description Template

Requirements on ECU Resource

Requirements on Standardization

Requirements on Diagnostic

Requirements on Software Component Template

Extract Template

Configuration

Template

Template

Requirements on ECU

Meta Model-generated XML

Descriptions

Supplement

Schema

Basic Software Module Description Template

Exchange Format

Support Files

**Cluster: Methodology and Templates**

Manager

AUTOSAR CP Release 4.3.1

**cycle changes**

R4.3.0

R4.3.0

R4.3.0

19 of 59 Document ID 000: AUTOSAR\_TR\_ClassicPlatformReleaseOverview - AUTOSAR confidential -

AUTOSAR\_RS\_SafetyExtensions

AUTOSAR\_SRS\_WatchdogDriver

**Long Name File Name Life** 

Software Component Template AUTOSAR\_TPS\_SoftwareComponentTemplate

Standardization Template AUTOSAR\_TPS\_StandardizationTemplate

XML Schema Production Rules AUTOSAR\_TPS\_XMLSchemaProductionRules

Guide to Mode Management AUTOSAR\_EXP\_ModeManagementGuide

System Template AUTOSAR\_TPS\_SystemTemplate

AUTOSAR\_RS\_SystemTemplate

AUTOSAR\_RS\_TimingExtensions

AUTOSAR\_TPS\_ECUConfiguration

AUTOSAR\_TPS\_TimingExtensions

AUTOSAR\_MOD\_GeneralDefinitions

AUTOSAR\_TR\_GeneralBlueprintsSupplement

AUTOSAR\_TR\_XMLSchemaSupplement

AUTOSAR\_SRS\_ModeManagement

AUTOSAR\_SWS\_BSWModeManager

AUTOSAR\_SWS\_ECUStateManager

AUTOSAR\_EXP\_AIPowertrain

AUTOSAR\_SRS\_RTE

AUTOSAR\_SWS\_ECUStateManagerFixed Obsolete

AUTOSAR\_EXP\_AIOccupantAndPedestrianSafety

AUTOSAR\_EXP\_FunctionalSafetyMeasures

AUTOSAR\_MOD\_ECUConfigurationParameters

AUTOSAR\_TPS\_ECUResourceTemplate

Requirements on System

Requirements on Timing

Specification of ECU

Specification of ECU

Specification of Timing

Configuration Parameters (XML)

Specification of ECU Resource

Standardized M1 Models used for the Definition of AUTOSAR

Supplementary material of the AUTOSAR XML Schema

**Cluster: Mode Management**

Specification of Basic Software

Specification of ECU State

Specification of ECU State Manager with fixed state

Requirements on Runtime

Explanation of Application Interfaces of Occupant and Pedestrian Safety Systems

Overview of Functional Safety Measures in AUTOSAR

Requirements on Safety

Requirements on Watchdog

Specification of RTE Software AUTOSAR\_SWS\_RTE

**Cluster: Powertrain** Explanation of Application Interfaces of the Powertrain

Engine Domain

**Cluster: RTE**

Environment

Domain

Extensions

Driver

**Cluster: Safety**

Requirements on Mode

Management

Mode Manager

Manager

machine

Supplementary material of general blueprints for AUTOSAR

Template

Extensions

Configuration

Template

Extensions

AUTOSAR CP Release 4.3.1

**cycle changes**

in R4.3.1

20 of 59 Document ID 000: AUTOSAR\_TR\_ClassicPlatformReleaseOverview - AUTOSAR confidential -

**Long Name File Name Life** 

AUTOSAR\_SWS\_WatchdogInterface

AUTOSAR\_SWS\_WatchdogManager

AUTOSAR\_TR\_SafetyConceptStatusReport Obsolete

AUTOSAR\_SRS\_HWTestManager New in

AUTOSAR\_SWS\_HWTestManager New in

AUTOSAR\_TPS\_SafetyExtensions

AUTOSAR\_TR\_TimingAnalysis

AUTOSAR\_SRS\_OS

AUTOSAR\_SWS\_OS

AUTOSAR\_SWS\_COMManager

AUTOSAR\_SWS\_DefaultErrorTracer

AUTOSAR\_SWS\_FunctionInhibitionManager

AUTOSAR\_TR\_InteractionWithBehavioralModels

AUTOSAR\_RS\_InteractionWithBehavioralModels

AUTOSAR\_TR\_InteroperabilityOfAutosarTools

AUTOSAR\_RS\_InteroperabilityOfAutosarTools

Requirements on Time Service AUTOSAR\_SRS\_TimeService

Specification of Time Service AUTOSAR\_SWS\_TimeService

de

AUTOSAR\_SRS\_FreeRunningTimer

AUTOSAR\_SRS\_FunctionInhibitionManager

AUTOSAR\_TR\_HWTestManagementIntegrationGui

Safety Use Case Example AUTOSAR\_EXP\_SafetyUseCase Specification of Watchdog Driver AUTOSAR\_SWS\_WatchdogDriver

Specification of Watchdog

Specification of Watchdog

**Cluster: System Services** Recommended Methods and Practices for Timing Analysis and Design within the AUTOSAR Development Process

Technical Safety Concept Status

Requirements on Free Running

Requirements on Hardware Test

Requirements on Function

Manager on start up and

start up and shutdown

Requirements on Operating

Specification and Integration of Hardware Test Management at

Specification of Communication

Specification of Default Error

Specification of Hardware Test Manager on start up and

Specification of Function Inhibition Manager

Specification of Operating

Interaction with Behavioral

Interoperability of AUTOSAR

Requirements on Interaction with

Requirements on Interoperability

Inhibition Manager

Specifications of Safety

Interface

Manager

Report

Timer

shutdown

System

Manager

shutdown

**Cluster: Tools**

Behavioral Models

of AUTOSAR Tools

System

Models

Tools

Tracer

Extensions

AUTOSAR CP Release 4.3.1

**cycle changes**

in R4.3.1

R4.3.0

New in R4.3.0

R4.3.0

21 of 59 Document ID 000: AUTOSAR\_TR\_ClassicPlatformReleaseOverview - AUTOSAR confidential -

<span id="page-20-0"></span>**5 Remarks to known technical deficiencies**

the table of contents.

none

pointed out here:

to a specific specification:

**V2X-Modules:** 

**TR\_Methodology (UID 068, TR):** 

AUTOSAR standard.

AUTOSAR standard.

**AUTOSAR\_SWS\_ServiceDiscovery (UID 616):**

**AUTOSAR\_SWS\_TimeSyncOverCAN (UID 674), AUTOSAR\_SWS\_TimeSyncOverFlexRay (UID 675), AUTOSAR\_SWS\_TimeSyncOverEthernet (UID 676), AUTOSAR\_SWS\_DiagnosticLogAndTrace (UID 351):**

 **AUTOSAR\_SRS\_SynchronizedTimeBaseManager (UID 420), AUTOSAR\_SWS\_SynchronizedTimeBaseManager (UID 421),**

Consortium.

the trace table is empty.

above.

The technical deficiencies per specification are – if applicable – mentioned inside the respective specification in a chapter called "Known Limitations" which is located after

There are the following technical deficiencies to be mentioned which are not related

There are major changes or major extension on/of specifications which shall be

not exist anymore. This will be resolved with the release R4.4.0.

o Wireless Communication supports IEEE 802.11p only.

**AUTOSAR\_EXP\_UtilizationOfCryptoServices (UID 602):**

This document contains specification items which refer to requirements that do

This document was impacted by the Crypto Interface concept released with R4.3.0 but not yet updated accordingly. The update is planned for R4.3.1.

Other 802.11 standards (e. g. for infrastructure networks and integration with TCP/IP) can be extended in future releases of the

o The V2X modules follow the guidance regarding the Day-1 scenarios defined by the Basic System Standards Profile from Car-2-Car-

o The Car-2-Car-Consortium supports also American and Japanese regional versions of C2C. AUTOSAR R4.3.0 only focuses on the European version of car-to-car communication as defined by ETSI. Extensions to other regions are planned for future releases of the

This document does not yet contain trace links to the SRS Ethernet, therefore,

Due to the major changes which were applied to these documents (see 3.1.2.4 ["Reworked specifications"](#page-8-4)), existing implementations need to be thoroughly checked regarding their conformance to the updated specifications listed

22 of 59 Document ID 000: AUTOSAR\_TR\_ClassicPlatformReleaseOverview - AUTOSAR confidential -

 **An incompatibility** exists between **CP R4.3.1 and AP 17-10 in cases an AUTOSAR AP server inter-operates with an AUTOSAR CP client** (and both make use of the same modeling of the ClientServerOperation) in case an

ApplicationError is raised by the ClientServerOperation since the AUTOSAR CP client expects a SOME/IP Message Type of RESPONSE

ClientServerOperation which have direction INOUT or OUT in the serialized payload, but this expectation is not met by the AUTOSAR CP

(0x80) containing all ArgumentDataPrototypes of the

server.

23 of 59 Document ID 000: AUTOSAR\_TR\_ClassicPlatformReleaseOverview - AUTOSAR confidential -

Revision 0 of Release 4.3.1. has been released on the 30th of November 2016.

 generalization of arbitration pattern, three examples: several setpoint requesters, several providers of estimated values, several providers

Add chapter about implementation of data types as integer or

floating point data types – Chapter ID 4.2.3.3.

Standarization of Rapid Prototyping Support

please refer to the ChangeDocumentation

Add chapter to interface with StbM module

Extended Uses-Case descriptions for BSW modules

minor corrections / clarifications / editorial changes; For details

Minor corrections / clarifications / editorial changes; For details

of consolidated values

minor changes

Initial Release

Editorial changes

Editorial changes

Editorial changes

Update for Module ID

Editorial changes

 Support for OBD Support for J1939

Support for Fim configuration

Support for environmental conditions

please refer to the ChangeDocumentation

Improve Callout handling

<span id="page-22-0"></span>**6 Revision history**

The following deliverables had major changes.

**Name Specification history entry**

<span id="page-22-1"></span>**6.1 Release 4.3.0**

Application Design Patterns Catalogue

Application Interfaces

ARXML Serialization

AUTOSAR Feature Model Exchange Format

AUTOSAR Feature Model Exchange Format

Basic Software Module Description Template

Collection of constraints

Complex Driver design and integration guideline

on AUTOSAR M1

Description of the AUTOSAR standard

Diagnostic Extract

models

errors

Template

Requirements

User Guide

Rules

24 of 59 Document ID 000: AUTOSAR\_TR\_ClassicPlatformReleaseOverview - AUTOSAR confidential -

**Name Specification history entry**

Editorial changes

Editorial changes

Editorial changes

Editorial changes

inside.

Editorial changes

Editorial Changes

Editorial changes

Editorial changes

Meta Data handling

Extension of number of ports of Body composition

 Chapters "Terminology – Torque within the Powertrain Domain" and "Overview of AUTOSAR torque application interfaces" updated by new torque signals requested by WP-I-TRSM. Update Chapter "Appendix: Mapping Ports to Display Names - Powertrain Domain" according Sensor/Actuator Pattern Definitions. Keep elements from earlier AUTOSAR Releases

minor corrections / clarifications / editorial changes; For details

minor corrections / clarifications / editorial changes; For details

Minor corrections / clarifications / editorial changes; For details

please refer to the ChangeDocumentation

 Interfaces for C90 has been added Support for MISRA 2012 updated Obsolete references removed

 Changed to MISRA C 2012 Standard Debugging support was removed

please refer to the ChangeDocumentation

please refer to the ChangeDocumentation

Explanation of

Occupant and Pedestrian Safety Systems Domain

Explanation of

Explanation of

Explanation of

Explanation of

Domain

Level

Modules

Templates

on SPAL

Transformers

Domain

Application Interfaces of

Application Interfaces of the Body and Comfort

Application Interfaces of the Chassis Domain

Application Interfaces of the HMI, Multimedia and

Application Interfaces of the Powertrain Engine

Telematics Domain

Explanation of Error Handling on Application

Explanation of Interrupt

General Requirements on Basic Software

General Requirements on Methodology and

General Requirements

General Specification of Basic Software Modules

General Specification on

Handling within AUTOSAR

Extend AttributeValuePattern for enumeration

Explanation of multicore BswM interaction

please refer to the ChangeDocumentation

please refer to the ChangeDocumentation

Corrected DLT layer assignment after DLT rework

Introduced modules for Vehicle-2-X communication

 Deprecated Debugging module removed Added SOME/IP-Transport Protocol

Introduced modules for new Crypto stack

please refer to the ChangeDocumentation

Removed obsolete Dbg module

 Control the production of specification documents Added section on Special Data Group Definitions

Minor corrections / clarifications / editorial changes; For details

Reference to AUTOSAR\_TR\_Methodology.pdf corrected

Minor corrections / clarifications / editorial changes; For details

 Incorporated new 4.3 concepts for Crypto Stack, Vehicle-2-X Communication, SOME/IP Transport Protocol, DLT rework

Minor corrections / clarifications / editorial changes; For details

New Chapter: "Use of AUTOSAR features for functional safety"

Minor corrections / clarifications / editorial changes; For details

is based on Chapters 4.2 and 4.3 from document

"TR\_SafetyConceptStatusReport\_233"

please refer to the ChangeDocumentation.

25 of 59 Document ID 000: AUTOSAR\_TR\_ClassicPlatformReleaseOverview - AUTOSAR confidential -

**Name Specification history entry**

Editorial changes

Editorial changes

editorial changes

Editorial changes

Initial Release

Editorial changes

Initial Release

Initial Release

Initial Release

Methodology Support for Data Exchange Points added

Clean-up

Generic Structure

Guide to BSW Distribution

Guide to Mode Management

IDL Software

Interaction with Behavioral Models

Interoperability of AUTOSAR Tools

Layered Software

List of Basic Software

Macro Encapsulation of

Modeling Guidelines of Basic Software EA UML

Modeling Show Cases

Modeling Show Cases

Overview of Functional Safety Measures in

NV Data Handling

Architecture

Modules

Library Calls

Model

Report

Guideline

AUTOSAR

Examples

Integration of Franca

Component Descriptions

Template

26 of 59 Document ID 000: AUTOSAR\_TR\_ClassicPlatformReleaseOverview - AUTOSAR confidential -

Update requirements tracing

**Name Specification history entry**

Include abbreviations for PDEP

Improved timing tasks in section 6.3

Obsolete Debugging features removed

[RS\_BSWMD\_00061].

 Added traceability matrix Support for Request2 Requirements on CAN Added method to obtain error active/passive state of a CAN

direction

the document

Editorial changes

document

chapter 6

5.1)

Section 1.9 added roles and their benefits from reading this

New figure for overview of E2E Use-cases is improved (figures

References to methods and properties are consolidated in

 Section 2.6 introduced function-level Use-cases Some ECU UCs are consolidated in chapter 3

Chapter 5 added with requirements tracing table

Incorporation of features for new R4.3 concepts

Removed Debugging support requirement

Added further rapid prototyping support with

please refer to the ChangeDocumentation

Added Requirements Tracing section

Introduced key management concept

Add section 5 Requirements Tracing

 Add requirements for the support of Fim Add requirements for the support of J1939

please refer to the ChangeDocumentation

Introduced crypto job concept

Add requirements for OBD

[RS\_BSWMD\_00070] and [RS\_BSWMD\_00071].

restricted I-PDU groups to contain only PDUs with the same

minor corrections / clarifications / editorial changes; For details

Added requirements for the whole Crypto Stack and renamed

Minor corrections / clarifications / editorial changes; For details

Update requirements considering new profiles 7, 11, 22

Predefined Names in

Recommended Methods and Practices for Timing Analysis and Design within the AUTOSAR Development Process

Requirements on ADC

Requirements on Basic

Requirements on BSW Modules for SAE J1939

Requirements on Core

Requirements on Crypto

Requirements on AUTOSAR Features

Software Module Description Template

Requirements on Communication

Requirements on Diagnostic Extract

Requirements on Diagnostic Log and

Requirements on DIO

Requirements on E2E

Communication

Protection

AUTOSAR

Driver

Test

Stack

Template

Trace

Driver

27 of 59 Document ID 000: AUTOSAR\_TR\_ClassicPlatformReleaseOverview - AUTOSAR confidential -

**Name Specification history entry**

Updated title of [RS\_ECUC\_00066]

 Improvements of switch related requirements Introduction of testing and diagnostics features

Layout update

Editorial changes

Editorial changes

Editorial changes

Editorial changes

Minor corrections

Editorial changes

Editorial Changes

Editorial changes

Editorial changes

Editorial changes

exchange points

Requirements on LIN Added requirement tracing section

Initial Release

FIFO shall be enabled for TP Gateway

Requirement Tracing section added

added use case and requirements for the description of data

minor corrections / clarifications / editorial changes; For details

please refer to the ChangeDocumentation

 Removal of the requirement SRS\_LIBS\_00006 Addition of Requirements Tracing section Addition of details about 64-bit CRC

Requirements on ECU

Requirements on ECU Resource Template

Requirements on Flash

Requirements on Flash

Requirements on Free

Requirements on EEPROM Driver

Requirements on Ethernet Support in

Requirements on

Running Timer

Requirements on Function Inhibition

Requirements on

Requirements on

on start up and

shutdown

Driver

Requirements on GPT

Hardware Test Manager

Requirements on I/O Hardware Abstraction

Requirements on ICU

Requirements on Interaction with Behavioral Models

Requirements on Interoperability of AUTOSAR Tools

Requirements on

Multiplexer

Libraries

Requirements on I-PDU

AUTOSAR

Driver

Test

FlexRay

Manager

Gateway

Driver

Configuration

Added "Chapter 5 – Requirement Tracing" to trace against

Minor corrections / clarifications / editorial changes; For details

minor corrections / clarifications / editorial changes; For details

minor corrections / clarifications / editorial changes; For details

Minor corrections / clarifications / editorial changes; For details

please refer to the ChangeDocumentation

please refer to the ChangeDocumentation

Added requirements for rapid prototyping support.

28 of 59 Document ID 000: AUTOSAR\_TR\_ClassicPlatformReleaseOverview - AUTOSAR confidential -

**Name Specification history entry**

AUTOSAR features.

Added requirements tracing

Editorial changes

Editorial changes

 Added support for ExtendedBufferAccess: [SRS\_Rte\_00254], [SRS\_Rte\_00255], [SRS\_Rte\_00256], [SRS\_Rte\_00257], [SRS\_Rte\_00258], [SRS\_Rte\_00259], [SRS\_Rte\_00260]

Added Requirements Tracing section

Add section 3 Requirements Tracing

Added requirements tracing section

Add section 5 Requirements Tracing

Added Requirements Tracing chapter

Added Requirements Tracing chapter

Support for Data Exchange Points added

please refer to the ChangeDocumentation

please refer to the ChangeDocumentation

 Clarification of Network Management requirements Introduced Requirements Tracing information

Editorial changes

Requirements on MCU

Requirements on Memory Hardware Abstraction Layer

Requirements on Memory Services

Requirements on Methodology

Requirements on Module XCP

Requirements on Network Management

Requirements on Operating System

Management

Driver

Driver

Driver

Test

Requirements on Mode

Requirements on OCU

Requirements on Port

Requirements on PWM

Requirements on RAM

Requirements on Safety

Extensions

Template

Requirements on Secure Onboard Communication

Requirements on Software Component

Requirements on Runtime Environment

Driver

29 of 59 Document ID 000: AUTOSAR\_TR\_ClassicPlatformReleaseOverview - AUTOSAR confidential -

Introduced reliable TxConfirmation

Service-based bypass support

**Name Specification history entry**

New chapter "Requirements tracing"

Profiles for Data Exchange Points

switches added for Ethernet

Add section 5 Requirements Tracing

Update Requirements Tracing

 Improved support for Unions Improved upstream mapping

Time precision measurement support added

AUTOSAR specific TLV and resident time compensation for

minor corrections / clarifications / editorial changes; For details

Minor corrections / clarifications / editorial changes; For details

Minor corrections / clarifications / editorial changes; For details

Minor corrections / clarifications / editorial changes; For details

Various enhancements and corrections (e.g. support for

immediate Timesync message transmission)

please refer to the ChangeDocumentation

please refer to the ChangeDocumentation

Added chapter 5: Requirements Tracing

Improved description of service use cases

please refer to the ChangeDocumentation

please refer to the ChangeDocumentation

 restructure chapters editorial changes

Rate Correction added

Editorial changes

Editorial changes

Initial Release

Editorial changes

Initial Release

Minor corrections

Requirements on SPI

Requirements on SW-C and System Modeling

Handler/Driver

Template

Requirements on Standardization

Requirements on Synchronized Time-Base Manager

Requirements on System Template

Requirements on Transformer

Requirements on

Requirements on Vehicle-2-X Communication

Requirements on Watchdog Driver

Safety Use Case

Specification and

Integration of Hardware Test Management at start up and shutdown

Specification of Large

Specification of RTE

Software Component

Service

TTCAN

Example

Template

Data COM

Software

Extensions

Requirements on Time

Requirements on Timing

30 of 59 Document ID 000: AUTOSAR\_TR\_ClassicPlatformReleaseOverview - AUTOSAR confidential -

**Name Specification history entry**

Clarifications, Corrections and Optimization

 Reliable TxConfirmation replaces timeout Separate configuration of different users

 Reliable TxConfirmation replaces timeout Clarification on concurrent connections Support of link time configuration variant

Variant-Post-Build requirements removed

Some mode requests are now modeled using

 Removal of the requirement SWS\_Bfx\_00204 Updation of MISRA violation comment format

changes to configuration containers/parameters

Added API's Can\_GetControllerErrorState Can\_DeInit,

and replaced Word "DLC" by "Data Length".

Small improvements and minor bug-fixes.

Variant specific requirements for initialization API removed

 Added some actions/indications to allow for more BswM interaction with following BSW Modules: EthIf, EcuM

Waiting functionality added using the BswMTimer mode request

BswMEventRequestPort, instead of BswMModeRequestPort Editorial changes, increased requirement traceability and minor

Updation of unspecified value range for BitPn, BitStartPn, BitLn

Can\_GetControllerMode, Types Can\_ControllerStateType, Can\_ErrorStateType and new requirements Can\_91002 to

Modified minimum range of MainFunctionPeriod parameters

 Removed unresolved BSW SRS references, definition of the "configuration variants", Can\_StateTransitionType, WAKEUP related, Can\_ChangeBaudrate API support, MISRA references,

requirements related to module initialization check for

Support of DM53, DM54, and DM55

Improved handling of meta data

Improved handling of meta data

Error classification table update

Request2 support

Editorial changes

and ShiftCnt Clarifications

SWS\_Can\_91018.

scheduled functions.

 Rework MetaData handling Reliable TxConfirmation Error Active/Passive State API

Remove CCMSM

source

DM1 max number of DTC to be set to configurable

Extend J1939DcmBusType with new enumerators

Specification of a

Specification of a Request Manager for

Specification of a

Manager for SAE J1939

Transport Layer for SAE

Specification of ADC

Specification of Basic Software Mode Manager

Specification of Bit Handling Routines

Specification of CAN

Specification of CAN

Interface

Driver

Diagnostic Communication

SAE J1939

J1939

Driver

31 of 59 Document ID 000: AUTOSAR\_TR\_ClassicPlatformReleaseOverview - AUTOSAR confidential -

**Name Specification history entry**

API Harmonizations

Provide DeInit-API

Editorial changes

Ready Sleep Bit change

 Added CanTrcv\_DeInit API Sequence diagram updated

Introduction of Reliable TX Confirmation

ECU passive mode clarified and fixed

Harmonized API functions description

Introduction of reliable TxConfirmation

Updated include file structure figure 5.1.

available in [SWS\_ComXf\_00035]

ComM channel request / release

Minor corrections

MetaData

 Removed chapter 'Variants' Removed obsolete elements

Removed Variants section

Editorial changes

Initial Release

Initial Release

Removed Debugging Support section

Introduction of a new CRC-64 for E2E Profile 7

please refer to the ChangeDocumentation

 updated TX-confirmation handling revised Signal Based Gateway Com-Stack API harmonization

Minor corrections in the MainFunction periods

 Improved post-build parameter support and dependencies Transmission of additional NM message on NM Coordinator

 CanTrcvGetVersionInfo renamed to CanTrcvVersionInfoApi Updated Configuration class for configuration parameters

Parallel handling of CAN 2.0 and CAN-FD clarification

Clarification on postBuild configuration in chapter 10.

Clarification of addressing in Upper Layers using MetaData

Added support for unqueued communication when no data is

minor corrections / clarifications / editorial changes; For details

Added the possiblity to switch ehternet switch ports according to

 Removed Type BusTrcvErrorType because it is not used at all Updated PduInfoType for addressing in Upper Layers using

Update of SWS document as per BSW General document

Replaced Development Error Tracer with Default Error Tracer

 Added the wake up handling in case of a ECU which is controlling a Ethernet switch and using PNCs.

Specification of CAN Network Management

Specification of CAN

Specification of CAN Transceiver Driver

Specification of CAN Transport Layer

Specification of COM Based Transformer

Specification of Communication

Specification of Communication

Specification of

Specification of

Communication Stack

Compiler Abstraction

Specification of Core

Specification of CRC

Specification of Crypto

Specification of Crypto

Manager

Types

Test

Routines

Interface

Driver

State Manager

32 of 59 Document ID 000: AUTOSAR\_TR\_ClassicPlatformReleaseOverview - AUTOSAR confidential -

**Name Specification history entry**

Introduced crypto job concept

Crypto Driver (Crypto)

Improved traceability

protocols

 Improved Sequence Diagrams Added Description of Callouts (8.1.5)

Introduced key management concept

Changed Port Defined Arguments in Service

 Redesign interfaces between Dem and Dcm Rework Security Access management

Add management for parallel support for OBD and UDS

Removal of context workarounds and reworked callback

 Introduced client concept for multiple access to the Dem. Optimized APIs for better runtime performance and aligned return values to allow the Dcm mapping to return values

 Supporting event memories for multiple diagnostic servers Clarified thresholds and operation cycle handling

please refer to the ChangeDocumentation

Dlt Protocol moved to PRS Dlt Protocol specification

Support for UDP multicast vehicle announcement

Harmonization of identical APIs functions within BSW

Replaced content of "7.6.2 Runtime Errors" by "There are no

Replaced content of "7.6.3 Transient Faults" by "There are no

Minor corrections / clarifications / editorial changes; For details

Removed the definition of the "configuration variants" from

minor corrections / clarifications / editorial changes; For details

minor corrections / clarifications / editorial changes; For details

behaviour. Introduced monitor status and updated point in time

 Added DetModuleInstance parameter Made TransientFaults an BSW-Service

Clarify usage of Diagnosis scaling

according to ISO 14229-1 [1].

Major rework of the SWS Dlt

Removed SWS\_Dio\_00065

runtime errors."

transient faults

10.1.1

Removed interaction with DCM

Support for DoIP Activation line switch

Introduction of reliable TxConfirmation

Changed Figure 2: Include File Structure

please refer to the ChangeDocumentation

of callback processing.

please refer to the BWCStatement

 Removed Cry\_XXX functions from the Csm and introduced two new layers in the crypto stack: Crypto Interface (CryIf) and

Specification of Crypto

Specification of Default

Service Manager

Error Tracer

Specification of Diagnostic Communication

Specification of Diagnostic Event

Specification of Diagnostic Log and

Specification of Diagnostic over IP

Specification of DIO

Specification of ECU

Configuration

Trace

Driver

Manager

Manager

33 of 59 Document ID 000: AUTOSAR\_TR\_ClassicPlatformReleaseOverview - AUTOSAR confidential -

controller routines.

**Name Specification history entry**

Layout update

 Partial Network Cluster Support Initialization BSW scheduler slipt Added a driver initialization list Removed EcuM\_StateType

reporting updated Updated tracing information

Minor corrections / clarifications / editorial changes; For details

Obsolete chapter "7.11 Support for Debugging" and sub chapter

Rules for request acceptance/rejection and related error

please refer to the ChangeDocumentation

Range / limits on main function changed

 Byte-wise read/write/erase access adaptation Alignment of DataBuffers passed to functions

Ethernet Switch enhancements (Port Groups)

 Remove Set and Get Transceiver mode functionality Correct EthSM\_TcpIpModeIndication callback return value Harmonize main function period with the other modules

 Updated the correct reference to SRS\_BSW\_General (SRS\_BSW\_00437) & (SRS\_BSW\_00448) for SWS\_Efx\_00810 & SWS\_Efx\_00822 requirements. Updated EFX document to support MISRA 2012 standard. (Removed redundant statements in SWS\_Efx\_00809 which already exist in SWS\_BSW document and SWS\_SRS

Updated SWS\_Efx\_00275 & SWS\_Efx\_00276 to provide more

 Updated SWS\_Efx\_00278 & SWS\_Efx\_00279 to provide more clarity on rounding and minimum value of Param\_cpcst- >SlopeXXX\_u32 \* dT\_s32. Provided the correct IT number.

Updated the section 8.5.3.1 for Structure definitions for

"10.2.1 Variants" are removed

 Quality of Service (QoS) support Ethernet statistics counter access

Diagnostics access APIs added

Remove Get current internal mode

clarity on resolution of parameters.

 Configuration via Switch or Mii 100BASE-T1 test mode support

Modified:

document)

gPTP Timestamp rework

Wireless Ethernet support

Specification of ECU Resource Template

Specification of ECU

Specification of ECU State Manager with fixed state machine

EEPROM Abstraction

Specification of Ethernet

Specification of Ethernet

Specification of Ethernet

Specification of Ethernet

Transceiver Driver

Extended Fixed Point

Specification of

Routines

State Manager

Specification of

Specification of EEPROM Driver

Driver

Interface

State Manager

Added a new requirement (SWS\_Ifx\_00250) to provide info on

A note has been added in SWS\_Ifx\_00016 as a suggestion to

Section 2 has been updated to include abbreviation for (DET)

(SRS\_BSW\_00437) & (SRS\_BSW\_00448) for SWS\_Ifx\_00436

The renaming of "Development Error Tracer" to "Default Error

Error handling refined, new configuration parameters added

Behaviour during MEMIF\_BUSY\_INTERNAL reworked

ECUC\_FlsTst\_00172: FlsTstMainFunctionPeriod added;

SRS\_BSW\_00326, SRS\_BSW\_00435, SRS\_BSW\_00436

Development Error Tracer has been replaced by Default Error

Requirements about handling negative TxConfirmations has

Chapters Runtime Errors, and Transient Faults have been

Unresolved references BSW00431, BSW00434,

Meta Data handling has been introduced

Added TX conflict detectionsupport

 New feature to get the "TxConflictState" Introduce reliable TxConfirmation Unused bit handling reworked

 Updated IFX document to support MISRA 2012 standard. (Removed redundant statements in SWS\_Ifx\_00809 which already exist in SWS\_BSW document and SWS\_SRS

symmetricity for interpolation services.

Default Error tracer.

document)

Clarifications

deleted

Tracer

established

been added.

Editorial changes

Several bug fixes

provide hardware independent solution too.

Modified the reference to SRS\_BSW\_General

 Removal of the requirement SWS\_Mfx\_00204 Maximum shift value updated for SWS\_Mfx\_00064 Updated SWS\_Mfx\_00073 for clarity in min/max handling

& SWS\_Ifx\_00999 requirements.

Tracer" is done in abbreviations

 Updated tracing information Internal buffer alignment clarified

Updated tracing information

Range of main function adapted

SWS\_FlsTst\_00081 removed;

34 of 59 Document ID 000: AUTOSAR\_TR\_ClassicPlatformReleaseOverview - AUTOSAR confidential -

**Name Specification history entry**

Added:

Modified:

Modified

Specification of Fixed Point Interpolation

Specification of Fixed Point Math Routines

Specification of Flash

Specification of Flash EEPROM Emulation

Specification of Flash

Specification of FlexRay AUTOSAR Transport

Specification of FlexRay

Specification of FlexRay

Driver

Test

Layer

Driver

Interface

Routines

 Removed configuration parameters FrTpMaxBufferSize, FrTpMaxAs, FrTpMaxAr, FrTpMaxFrIf, FrTpTimeFrIf,

 Added wakeup forwarding for dual channel FlexRay networks Minor corrections / clarifications / editorial changes; for details

Icu APIs are used to activate/de-activate the ISR that indicates

Section 2 has been revisited to update Default Error Tracer

 Updated IFL document to support MISRA 2012 standard. (Removed redundant statements in SWS\_Ifl\_00209 which already exist in SWS\_BSW document and SWS\_SRS

Updated the correct reference to SRS\_BSW\_General

Section 2 has been revisited to update Default Error Tracer

SWS\_Mfl\_00362 has been updated to provide clarity in

SWS\_Mfl\_00363 has been modified to provide clear

Updated the parameters in SWS\_Mfl\_00360 for

provide better clarity on input parameter limits.

Modified the reference to SRS\_BSW\_General

(SRS\_BSW\_00437) & (SRS\_BSW\_00448) for SWS\_Ifl\_00210

Mfl\_ArcTan2\_f32 service to be in sync with standard C library. Updated SWS\_Mfl\_00122 to provide better clarity on the input

(Removed Reference related to MISRA 2004 from chapter 3.2 ans redundant statements in SWS\_Mfl\_00809 which already exist in SWS\_BSW document and SWS\_SRS document)

(SRS\_BSW\_00437) & (SRS\_BSW\_00448) for SWS\_Mfl\_00810

Verified that the spec SWS\_Mfl\_00122 has been updated to

Updated MFL document to support MISRA 2012 standard.

FrTpTimeoutBr, FrTpTimeoutCs.

Introduced reliable TxConfirmation.

 Clarification on initiatlization of FrNm Introduction of Reliable TX Confirmation

Editorial changes.

Minor corrections

a wakeup

document)

requirements.

requirements.

parameter limits.

Modified:

Modified:

API Harmonizations

Update in TriggerTransmit

Addressing in Upper Layers using MetaData.

please refer to the ChangeDocumentation

Clarification in configuration of SPI sequence

instead of Development Error tracer.

& SWS\_Ifl\_00224 requirements.

instead of Development Error tracer.

Correction of mainfunction period

35 of 59 Document ID 000: AUTOSAR\_TR\_ClassicPlatformReleaseOverview - AUTOSAR confidential -

& SWS\_Mfl\_00822 requirements.

**Name Specification history entry**

Specification of FlexRay ISO Transport Layer

Specification of FlexRay Network Management

Specification of FlexRay

Specification of FlexRay

Specification of Floating

Specification of Floating Point Math Routines

State Manager

Transceiver Driver

Point Interpolation

Routines

 Variant chapter reworked. Remove redundant requirement SWS\_Gpt\_00342. Remove any reference to Dem.

minor corrections / clarifications / editorial changes; For details

Changed upper multiplicity of the ICU\_EcuModuleDef to 1 in

 Removed config parameter IcuIndex(ECUC\_Icu\_00221) from IcuGeneral section 10.2.3 and in figure of section 10.2.3 Requirement ID SWS\_Icu\_00383 given to additional test "EcuM\_WakeupSourceType shall be imported from

minor corrections / clarifications / editorial changes; For details

minor corrections / editorial changes; For details please refer to

Changed the call of MainFunction\_<ChannelId> of each

 Added the new function for schedule table change Changed the signature of User\_TxConfirmation

 Updated requirement ECUC\_LinNm\_00028 for LinNm\_MainFunction calling period (0..INF). Harmonize descriptions of identical API functions.

Cleaned up unresolved references in traceability

Introduced reliable TxConfirmation.

Change in GetVersionInfo API

the ChangeDocumentation

Removed chapter "Variants"

please refer to the ChangeDocumentation

Removed chapter "10.2.1 Variants"

Removed requirement SWS\_Icu\_00346

please refer to the ChangeDocumentation

 updated TX-confirmation handling added support for MetaData Com-Stack API harmonization

 Updated tracing information Removed chapter 'Variants'

figure of section 10.2.2

EcuM\_Types.h"

Editorial changes

channel

Editorial changes.

Editorial changes

36 of 59 Document ID 000: AUTOSAR\_TR\_ClassicPlatformReleaseOverview - AUTOSAR confidential -

**Name Specification history entry**

Editorial changes

Initial Release

Specification of Function

Hardware Test Manager

Inhibition Manager

Specification of

on start up and

Specification of I/O Hardware Abstraction

Specification of ICU

Specification of I-PDU

Specification of LIN

Specification of LIN

Specification of LIN Network Management

Specification of LIN State Manager

Specification of LIN Transceiver Driver

Specification of MCU

Driver

Multiplexer

Driver

Interface

shutdown

Driver

Driver

Specification of GPT

37 of 59 Document ID 000: AUTOSAR\_TR\_ClassicPlatformReleaseOverview - AUTOSAR confidential -

**Name Specification history entry**

Updated tracing information

Various minor improvements

respect to NMVariants

synchronization blocks

Removed SRS\_BSW\_0431

Editorial changes

gateway

Editorial changes.

Reliable TxConfirmation

Added support for n:1 routing

Support for 64 bit MCU's added.

Other small clarifications and updates.

 Added new API for peripheral access Added new API for interrupt handling Minor updates/clarification of descriptions

Addressing in Upper Layers using MetaData

Added support for FIFO for TP messages

functionalities

 Address coordination for gateways Improved handling of meta data

 Reliable TxConfirmation replaces timeout SetEventStatus replaces ReportErrorStatus

please refer to the ChangeDocumentation

Added NvM\_FirstInitAll and NvM\_GetActiveService

The interaction between NvM and BswM is clarified.

 Removed SWS\_Ocu\_00134 and SWS\_Ocu\_00135 Renamed "SRS\_BSW\_000386" to "SRS\_BSW\_00386" Removed SRS\_BSW\_00157, SRS\_BSW\_00326,

Changed "SRS\_SPAL12448" to "SRS\_SPAL\_12448"

NvM\_SetRamBlockStatus works also for explicit

Support dedicated allocation of pointer variables

 Harmonize descriptions of identical API functions. Removal of unused artifacts and obsolete elements.

 Add functionality for synchronizing channel A and channel B removed dependencies of ComMChannels to each other in

minor corrections / clarifications / editorial changes; For details

SRS\_BSW\_00329, SRS\_BSW\_00338, SRS\_BSW\_00355, SRS\_BSW\_00370, SRS\_BSW\_00376, SRS\_BSW\_00434

Clarification on unknown message length handling for the TP

Removed module specific dependencies when calling DET

Remove obsolete specification content

Added support for Profiles P7, P11, P22

Editorial changes

 Amend examples Editorial changes

Editorial corrections.

Specification of Memory Abstraction Interface

Specification of Memory

Specification of Module

Specification of Module

Specification of Network Management for SAE

Specification of Network Management Interface

Specification of NVRAM

Specification of OCU

Specification of Operating System

Specification of PDU

Specification of Platform

E2E Transformer

Mapping

XCP

J1939

Manager

Driver

Router

Types

38 of 59 Document ID 000: AUTOSAR\_TR\_ClassicPlatformReleaseOverview - AUTOSAR confidential -

**Name Specification history entry**

Removed remaining references to DEM

SWS\_Pwm\_30051 and its references

Updated Header file structure diagram

 Removed subsection 7.5 Debugging Renamed "RamTstGetVersionInfoApi" to

"RamTstVersionInfoApi"

module definition in 10.2.1

Secured diagnostic communication

SecOC\_AssociateKey() to uint16

Major improvement (SoAd interaction)

 Support for decoupled data transmission Optimization for Client/Server communication Introduction of reliable TxConfirmations Clarifications and corrections of requirements

please refer to the ChangeDocumentation

SWS\_Spi\_00076, SWS\_Spi\_00148

Corrected editorial traceability issues

Faults

 Several bugfixes Editorial changes

each other

requirements Editorial changes

Support of union data types

 Updated Configuration Class for PwmChannelID Removed definition of Configuration variants

Updated Pwm\_GetOutputState return value requirement

Removed Unresolved References of BSW requirements

 Removed SWS\_RamTst\_00167 and SWS\_RamTst\_00168 Added line "Supported Config Variants" to the table of the

Added sections 7.2.2 Runtime Errors and 7.2.3 Transient

SRS\_BSW\_00370, SRS\_BSW\_00435, SRS\_BSW\_00436

New feature to send authenticator in an additional message

 Increase minimum value of parameter AuthInfoTxLength to 1 Changed the type of the parameter keyID of the interface

Sizes of length fields can be configured independently from

Minor corrections / clarifications / editorial changes; For details

 Requirements removed: SWS\_Spi\_00339, SWS\_Spi\_00191, SWS\_Spi\_00367, SWS\_Spi\_00239, SWS\_Spi\_00056,

 Requirements updated: SWS\_Spi\_00999, SWS\_Spi\_00092 Improvement of the traceability with SRS BSW General

 Renamed "RS\_SPAL\_12448" to "SRS\_SPAL\_12448" Removed BSW00434, BSW00443, BSW00444,

Handle freshness in external freshness manager

Removed section "Variants"

Specification of Port

Specification of PWM

Specification of RAM

Specification of Secure

Specification of Service

Specification of Socket

SOME/IP Transformer

Specification of SPI

Handler/Driver

Specification of Standard Types

Onboard

Discovery

Adaptor

Specification of

Communication

Driver

Driver

Test

39 of 59 Document ID 000: AUTOSAR\_TR\_ClassicPlatformReleaseOverview - AUTOSAR confidential -

**Name Specification history entry**

Added new Profiles 7, 11 and 22.

Rate Correction added

Editorial changes

10.2.1 Variants

 Improvements for robustness Introduction of diagnostic features

module definition in 10.2.2 Tm

Offset message formats changed

AUTOSAR specific TLV added

Offset message formats changed

Various enhancements and corrections

Added support for conditional timing

configuration)

communications

 Remove CCMSM Editorial changes

 Remove CCMSM Dem API update Editorial changes

Extended Offset message formats added

Various enhancements and corrections

Removed SWS\_Tm\_00058

properly sets WaitForFirstData to TRUE.

marked obsolete since several releases.

 Time precision measurement support added Time/status notification mechanism added Various enhancements and corrections

Clarifications and corrections of requirements

Fixed initialization of profile 1 and 2 in the init function. Now

 Corrected/unified initialization of Counter state variable and bit/byte conversion in configuration data in profiles 4, 5, and 6. Removed chapter 8.3.7 elementary protocol functions that were

Removed the definition of the "configuration variants" from

Added line "Supported Config Variants" to the table of the

SRS\_BSW\_00376, SRS\_BSW\_00435, SRS\_BSW\_00436

Immediate Time Synchronization message transmission

 Interface to StbM and EthIf reworked (incl. support for immediate Timesync message transmission) Various enhancements and corrections (e.g. postbuild

Immediate Time Synchronization message transmission

Added support for timing constraints for Ethernet

Added timing function to support mode dependency

please refer to the ChangeDocumentation

Minor corrections / clarifications / editorial changes; For details

Removed SRS\_BSW\_00326, SRS\_BSW\_00338,

Resident time compensation for switches added

Specification of SW-C

End-to-End Communication Protection Library

Specification of Synchronized Time-Base Manager

Stack

Service

CAN

Ethernet

FlexRay

Driver

Interface

Extensions

Specification of TCP/IP

Specification of Time

Specification of Time Synchronization over

Specification of Time Synchronization over

Specification of Time Synchronization over

Specification of Timing

Specification of TTCAN

Specification of TTCAN

40 of 59 Document ID 000: AUTOSAR\_TR\_ClassicPlatformReleaseOverview - AUTOSAR confidential -

according to VLAN or PNC.

Time Synchronization

**Name Specification history entry**

 Added Trigger Transmit feature Car Wakeup support completed Immediate TX Transmission corrected

Removed chapter 10.2.1 "Variants" including req

please refer to the ChangeDocumentation

please refer to the ChangeDocumentation

Removed Chapter "7.8 Debugging"

Deprecated features removed

Several minor fixes.

Initial Release

Initial Release

parameter

interface

 Service interfaces modified/corrected Removed duplicate type definitions

SWS\_Wdg\_00157, SWS\_Wdg\_00158 SWS\_Wdg\_00159

In table ECUC\_Wdg\_00073 added row for "Supported Config

minor corrections / clarifications / editorial changes; For details

Minor corrections / clarifications / editorial changes; For details

Restructured VLAN-membership as a port-related configuration

Introduced Compensation of Ethernet switch delays for Global

Add / update elements to describe MAC interface and physical

Introduced interfaces for verification of switch configuration

 Added testing functionality for diagnostic use cases Added Possibility to switch off ports and switch instances

 Introduced configuration of rate policers on ingress side Introduced filter configuration for double tagged frames Introduced configuration of minimum buffer size for FIFOS Introduced Types to read HW-statistic by List pointer; reorganized interfaces to read HW-statistics.

Editorial changes

Initial Release

Initial Release

Initial Release

Initial Release

Variants"

Specification of UDP Network Management

Specification of Vehicle-2-X Basic Transport

Specification of Vehicle-

Specification of Vehicle-2-X Geo Networking

Specification of Vehicle-

2-X Management

Specification of Watchdog Driver

Specification of Watchdog Interface

Specification of Watchdog Manager

Ethernet Driver

Specification on

Ethernet Switch Driver

Driver

Specification of Wireless

Specification of Wireless Ethernet Transceiver

2-X Facilities

41 of 59 Document ID 000: AUTOSAR\_TR\_ClassicPlatformReleaseOverview - AUTOSAR confidential -

More specifications might have been changed, which are not listed here. Those specifications have then only "minor corrections, clarifications or editorial changes;

**Name Specification history entry**

Initial Release

 extend Blueprintables update specification levels

elements.

7, 11 and 22

Editorial changes

Editorial changes

Renamed Document

chapter 7

for details please refer to the Change Documentation" [3].

Virtual Functional Bus minor corrections / clarifications / editorial changes; For details

please refer to the ChangeDocumentation

 Removed chapter "6 XML description production rules" Removed section about XML description conformance from

Switch Ports

System Template Added support for new E2E Profiles

 improved modeling of decomposition relation of safety requirements; minor corrections / clarifications / editorial changes; For details please refer to the ChangeDocumentation

convert constraints in specification items

Improved configuration of Ethernet

editorial changes; For details please refer to the ChangeDocumentation

 Introduced Security Profiles Minor corrections / clarifications /

 introduction of platform based document structure introduction of Profiles for Data Exchange Points

New modeling rules for Units and Physical Dimensions

Aligning coverage justification with SWS requirements

Extended formulas expression for Units in Display names.

Specification on SOME/IP Transport

Standardization

SW-C and System Modeling Guide

Technical Safety Concept Status Report

Unique Names for Documentation, Measurement and Calibration: Modeling and Naming Aspects including Automatic

Utilization of Crypto

Generation

XML Schema Production Rules

Services

Specifications of Safety

Protocol

Extensions

Template

42 of 59 Document ID 000: AUTOSAR\_TR\_ClassicPlatformReleaseOverview - AUTOSAR confidential -

<span id="page-41-0"></span>**6.2 Release 4.3.1**

Application Interfaces

ARXML Serialization

AUTOSAR Feature Model Exchange Format Requirements

AUTOSAR Feature Model Exchange

AUTOSAR M1 models

design and integration

Basic Software Module Description

User Guide

Rules

Format

Template

guideline

errors

Template

Collection of constraints on

Complex Driver

Description of the AUTOSAR standard

Diagnostic Extract

Application Interfaces of Occupant and Pedestrian Safety Systems Domain

Application Interfaces

Application Interfaces

Application Interfaces of the HMI, Multimedia

Explanation of

Explanation of

of the Body and Comfort Domain

Explanation of

of the Chassis

Explanation of

and Telematics

Domain

Domain

Revision 1 of Release 4.3.1. has been released on the 8

Editorial changes

Editorial changes

Editorial changes

Editorial changes

Editorial changes

Editorial changes

Editorial changes

Editorial changes

adapt the 7.3.9 chapter title

update of pattern for AUTOSAR XML Schema location hint

Minor corrections / clarifications / editorial changes; For details

Removed the reference to obsolete requirements Updated the

Minor corrections / clarifications / editorial changes; For details

 Added Use-Case description for OBD services Extended Use-Case descrpitions for BSW modules

please refer to the ChangeDocumentation

communication errors reporting flow.

please refer to the ChangeDocumentation

The following deliverables had major changes.

**Name Specification history entry**

AUTOSAR CP Release 4.3.1

th of December 2017.

Life cycle change for header files Related standards and norms

minor corrections / clarifications / editorial changes; for details

Minor corrections / clarifications / editorial changes; For details

Minor corrections / clarifications / editorial changes; For details

Minor corrections / clarifications / editorial changes; For details

 Minor corrections / clarifications / editorial changes; For details please refer to the ChangeDocumentation

details please refer to the ChangeDocumentation

43 of 59 Document ID 000: AUTOSAR\_TR\_ClassicPlatformReleaseOverview - AUTOSAR confidential -

**Name Specification history entry**

Editorial changes

Editorial changes

Editorial changes

are updated Editorial changes

Removed references to HIS

Signatures improved

Ordered collections

Editorial changes

Editorial changes

Editorial changes

Editorial changes

Editorial changes

Editorial changes

Methodology Minor corrections / clarifications / editorial changes; For

SRS requirements refer to BMW specifications

please refer to the ChangeDocumentation

please refer to the ChangeDocumentation

please refer to the ChangeDocumentation

Naming conventions in variant handling patterns

please refer to the ChangeDocumentation

Introduction of FileInfoCmmment

Clarifed rules of initialzation

Explanation of Error

Handling on Application Level

General

Modules

General

Templates

General

Modules

Template

SPAL

Explanation of Interrupt Handling within AUTOSAR

Requirements on Basic Software

Requirements on Methodology and

Requirements on

General Specification of Basic Software

General Specification

on Transformers

Generic Structure

Guide to BSW Distribution

Guide to Mode Management

Interaction with Behavioral Models

Interoperability of AUTOSAR Tools

Layered Software

List of Basic Software

Macro Encapsulation

Modeling Show Cases

Architecture

of Library Calls

Modules

Report

44 of 59 Document ID 000: AUTOSAR\_TR\_ClassicPlatformReleaseOverview - AUTOSAR confidential -

Removed obsolete references

**Name Specification history entry**

Editorial changes

Editorial changes

Editorial changes"

Editorial changes

Editorial changes

Editorial changes

Editorial changes

Editorial changes

Editorial changes

Editorial changes

Editorial changes

Editorial changes

Editorial changes

Layout update

Include abbreviations for Name Spaces

References to not applicable documents removed

Default error detection renamed to development error detection

Minor corrections / clarifications / editorial changes; For details

Removed references to BMW and HIS documents

please refer to the ChangeDocumentation

Include Mentioned Class Tables

Scope of ADC driver clarified

Marked the document as obsolete

NV Data Handling

Predefined Names in

Practices for Timing Analysis and Design within the AUTOSAR Development Process

Requirements on ADC

Requirements on AUTOSAR Features

Requirements on Basic Software Module Description

Requirements on BSW Modules for

Requirements on Communication

Requirements on

Requirements on Crypto Stack

Requirements on Diagnostic Extract

Requirements on DIO

Requirements on E2E

Requirements on ECU

Requirements on ECU Resource Template

Requirements on EEPROM Driver

Requirements on Ethernet Support in

AUTOSAR

Communication

Requirements on CAN Editorial changes

Guideline

AUTOSAR

Driver

Template

SAE J1939

Core Test

Template

Protection

Configuration

Driver

Recommended Methods and

45 of 59 Document ID 000: AUTOSAR\_TR\_ClassicPlatformReleaseOverview - AUTOSAR confidential -

**Name Specification history entry**

Removed references to HIS

Removed references to HIS

Editorial changes

Editorial changes

Editorial changes

Editorial changes

Editorial changes

Editorial changes

Editorial changes

Editorial changes

Editorial changes

Editorial changes

Editorial changes

Editorial changes

Editorial changes

Editorial changes

Editorial changes

Renamed "default error" to "development error"

please refer to the ChangeDocumentation

Related standards and norms was removed

instead of Development Error tracer

Requirements on LIN Changed [SRS\_Lin\_01514] to solve inconsistency on channel state upon initialization

LIN Schedule Table

Removed references to HIS

Section 3 has been revisited to update Default Error Tracer

Corrected [SRS\_Lin\_01564] to fit to current priority handling of

minor corrections / clarifications / editorial changes; for details

Requirements on

Requirements on

Requirements on

Running Timer

Requirements on Function Inhibition

Requirements on

Requirements on Hardware Test Manager on start up

Requirements on I/O Hardware Abstraction

Requirements on ICU

Requirements on Interaction with Behavioral Models

Requirements on Interoperability of AUTOSAR Tools

Requirements on I-PDU Multiplexer

Requirements on

Requirements on

Requirements on Memory Hardware Abstraction Layer

Requirements on Memory Services

MCU Driver

Libraries

and shutdown

Requirements on Free

Requirements on GPT

Flash Driver

Flash Test

FlexRay

Manager

Gateway

Driver

Driver

46 of 59 Document ID 000: AUTOSAR\_TR\_ClassicPlatformReleaseOverview - AUTOSAR confidential -

**Name Specification history entry**

Editorial changes

Editorial changes

Editorial changes

Editorial changes

Editorial changes

Editorial changes

Editorial changes

Editorial changes

Editorial changes

Editorial changes

Editorial changes

Editorial changes

Editorial changes

Editorial changes

Removed obsolete references

Removed section 7.2.2 HIS

Replaced OSEK references to ISO

please refer to the ChangeDocumentation

please refer to the ChangeDocumentation

please refer to the ChangeDocumentation

please refer to the ChangeDocumentation

Minor corrections / clarifications / editorial changes; For details

Minor corrections / clarifications / editorial changes; For details

Minor corrections / clarifications / editorial changes; For details

Minor corrections / clarifications / editorial changes; For details

Minor corrections / clarifications / editorial changes; For details

please refer to the ChangeDocumentation

Requirements on Mode Management

Requirements on Module XCP

Requirements on Network Management

Requirements on

Requirements on Operating System

Requirements on

Requirements on

Requirements on Runtime Environment

Requirements on Safety Extensions

Requirements on Secure Onboard Communication

Requirements on Software Component

Requirements on SPI

Requirements on SW-

Template

Template

Modeling

Handler/Driver

C and System

Requirements on Synchronized Time-Base Manager

Requirements on System Template

Requirements on Time Service

Requirements on Timing Extensions

Requirements on

Requirements on

Transformer

TTCAN

Requirements on Standardization

PWM Driver

RAM Test

Requirements on Port

OCU Driver

Driver

Minor corrections / clarifications / editorial changes; For details

Minor corrections / clarifications / editorial changes; For details

Minor corrections / clarifications / editorial changes; for details

Minor corrections / clarifications / editorial changes; for details

Fixed instance reference to application data elements used for

please refer to the ChangeDocumentation

please refer to the ChangeDocumentation

please refer to the ChangeDocumentation

please refer to the ChangeDocumentation

Clarified availability of J1939Rm\_ComRxIpduCallout

Clarification of extIdInfo parameter and underlying standard

Runtime error introduced; part of development errors changed

 Exclude delta sigma ADC hardware from scope of ADC driver Minor modifications in API Adc\_SetupResultBuffer and

 Rework of BswM-Com interaction for Pdu group switching and deadline monitoring control. BswM-internal group vectors no

BswMNmIfCarWakeUpIndication reclassified as event request

Added new dedicated actions for Rte Start/Stop

Addition on mnemonic for boolean as "u8".

47 of 59 Document ID 000: AUTOSAR\_TR\_ClassicPlatformReleaseOverview - AUTOSAR confidential -

**Name Specification history entry**

Editorial changes

Editorial changes

Editorial changes

environmental checks Retry of failed transmissions Introduction of runtime errors

Added internal feedback of ACKM

Clarified reception with identical channels

Improved parameter checks

Introduction of runtime errors

into runtime errors

Adc\_ReadGroup

Editorial changes

longer used

Editorial changes

Editorial changes

port

Header file structure update

Requirements on

Requirements on Watchdog Driver

Safety Use Case

Specification and Integration of Hardware Test

Software Component

Management at start up and shutdown

Specification of Large

Specification of RTE

Specification of a

Specification of a Request Manager for

Specification of a Transport Layer for

Specification of ADC

Specification of Basic

Software Mode

Specification of Bit Handling Routines

Manager

Vehicle-2-X Communication

Example

Template

Data COM

Software

J1939

Diagnostic Communication Manager for SAE

SAE J1939

SAE J1939

Driver

Added Support to Tx/RxProcessing per Controller

Can\_StateTransitionType is removed

Node Detection Configuration per channel

Editorial changes 'Runtime errors' added

 Clarification of metadata provision Extend data length for CAN-FD Rollout of Runtime errors

Clarification on parameter passing.

"development error"

 Minor corrections Editorial changes

Minor corrections

up inhibition

Editorial changes

Editorial changes

Minor corrections

Editorial changes

Editorial changes

indication is triggered

global memory classes

Rollout of 'Runtime Errors'

group.

style

Error

Introduction of Runtime errors

Runtime Errors introduced

Incompatible return types are corrected to E\_NOT\_OK and

Runtime error is added and Rephrased from "default error" to

Moved CANSM\_E\_MODE\_REQUEST\_TIMEOUT to Runtime

Updated handling of gaps in the array representation of a signal

reverted I-PDU group control APIs to AUTOSAR Release 3

please refer to the ChangeDocu-mentation

minor corrections / clarifications / editorial changes; For details

Clarification regarding communication inhibition and bus wake

Handling of ComM channel state machine if PNC wake-up-

Clarification regarding module specific memory classes and

 Minor corrections, clarifications and editorial changes; For details please refer to the ChangeDocumentation

CanTrcv\_DeInit API added in state machine diagram

SWS\_CAN\_00504 and SWS\_Can\_00416 is modified

Replace Can\_ReturnType with Std\_ReturnType overlay

48 of 59 Document ID 000: AUTOSAR\_TR\_ClassicPlatformReleaseOverview - AUTOSAR confidential -

**Name Specification history entry**

E\_OK

Specification of CAN

Specification of CAN

Specification of CAN Network Management

Specification of CAN

Specification of CAN Transceiver Driver

Specification of CAN Transport Layer

Specification of COM Based Transformer

Specification of Communication

Specification of Communication

Specification of

Specification of Compiler Abstraction

Communication Stack

Specification of Core

Specification of CRC

Specification of Crypto Abstraction Library

Specification of Crypto

Manager

Types

Test

Routines

Driver

State Manager

Driver

Interface

 Minor corrections, clarifications and editorial changes; For details please refer to the ChangeDocumentation

 Added definition for asymmetric key formats Error fixing and consistency improvements

Removed some DET errors from DET itself.

Fix Dcm/Dem interactions inconsistencies

Made many functions asynchronous

informative text in ECUC tables

Added APIs regarding Rx data path

Introduced use of StbM

Editorial changes

Editorial changes

Editorial changes

Layout update

addresses

Removed redundant items

and vehicle announcement

 Adapt API Can\_CheckWakeup Removed ConfigPtr parameter

 Removed Default error Removed unused DIO driver

Removed unused artifacts

please refer to the ChangeDocumentation

please refer to the ChangeDocumentation

please refer to the ChangeDocumentation

Removal of unused artifacts of SWS\_DIODriver

Set MEMIF\_BUSY in Ea\_InvalidateBlock and in

Marked the specification as obsolete

Cleanup SRS\_Diagnostic requirement traceability

 Add constraints requirements for parameter configuration minor corrections / clarifications / editorial changes; For details

Update and optimized interaction between Dcm and Dem

Shifted constraint handling to explicit requirements instead of

minor corrections / clarifications / editorial changes; For details

Support for DoIP UDP Connections with limited broadcast IP

Alignment of routing activation confirmation with ISO 13400

Support for Further Action Code values for vehicle identification

Minor corrections / clarifications / editorial changes; For details

EcuM AUTOSAR service configure on service partition only

Editorial changes

 Clarified signature of callbacks Clarification in Error handling

49 of 59 Document ID 000: AUTOSAR\_TR\_ClassicPlatformReleaseOverview - AUTOSAR confidential -

Introduction of runtime errors

Ea\_EraseImmediateBlock

**Name Specification history entry**

Specification of Crypto

Specification of Crypto

Service Manager

Specification of Default Error Tracer

Specification of Diagnostic Communication

Specification of Diagnostic Event

Specification of Diagnostic Log and

Specification of Diagnostic over IP

Specification of DIO

Specification of ECU

Specification of ECU Resource Template

Specification of ECU

Specification of ECU State Manager with fixed state machine

EEPROM Abstraction

Configuration

State Manager

Specification of

Manager

Manager

Trace

Driver

Interface

Changed EEP\_E\_TIMEOUT and EEP\_E\_BUSY from

Enhanced sequence charts (Ethernet switch handling)

 A note has been added in Section 8.1 of EFX specification to provide clarity in usage of mnemonic for Boolean data types.

The data type for Boolean has been updated in the UML of

SWS\_Efx\_00355, SWS\_Efx\_00309, SWS\_Efx\_00307 & SWS\_Efx\_00193 and proper categorization of Parameters as

 A new requirement (SWS\_Ifx\_00251) has been added under Section 7.6 to provide clarity on the rounding mechanism for in-

A requirement (SWS\_Ifx\_00250) has been removed as it is not

 Added requirement tracing information for SWS\_Mfx\_00024 Removal of (\*\*) from Mul variants in SWS\_Mfx\_00024

Renamed "Development Error Tracer" to "Default Error Tracer"

minor corrections / clarifications / editorial changes; for details

Renamed "default error" to "development error"

please refer to the ChangeDocumentation

Configuration of instance ID for instantiated modules

Inclusion of Pointer to Constant (P2CONST) for

Development error to Runtime error Changed description of ECUC\_Eep\_00189

Improved transceiver tests (Signal quality)

Minor adaptions and corrections

 Minor corrections and adaptions Improved Switch integration

Default error is removed

SWS\_Efx\_00355.

InOut for SWS\_Efx\_00376.

termediate result calculation.

real-izable for all the scenarios.

Addition of (\*) for 0x078

Removed references to HIS

Introduction of runtime errors

Introduction of runtime errors

in abbreviations

Adjusted references

Numeric value definition

Editorial changes

50 of 59 Document ID 000: AUTOSAR\_TR\_ClassicPlatformReleaseOverview - AUTOSAR confidential -

**Name Specification history entry**

Added:

Modified:

Added:

Removed:

Modified

Specification of EEPROM Driver

Specification of Ethernet Driver

Specification of Ethernet Interface

Specification of Ethernet State

Specification of

Specification of

Ethernet Transceiver

Extended Fixed Point

Specification of Fixed Point Interpolation

Specification of Fixed Point Math Routines

Specification of Flash

Specification of Flash EEPROM Emulation

Specification of Flash

Manager

Driver

Routines

Routines

Driver

Test

51 of 59 Document ID 000: AUTOSAR\_TR\_ClassicPlatformReleaseOverview - AUTOSAR confidential -

**Name Specification history entry**

Editorial changes

Runtime error rollout

affected requirements

For Rollout of Runtime errors:

Removed references to HIS

Renamed "default error" to "development error"

please refer to the ChangeDocumentation

HIS MISRA subset from Section 3.2

a. DET errors FRTP\_E\_SEG\_ERROR and

'Runtime Errors' (SWS\_FrTp\_01208). b. Updated requirements SWS\_FrTp\_01187,

Node Detetcion Configuration per channel

please refer to the ChangeDocumentation

Inclusion of Pointer to Constant (P2CONST) for

please refer to the ChangeDocumentation

GPT\_E\_MODE and GPT\_E\_BUSY.

 Introduction of Default Error Tracer Introduction of runtime errors

Editorial changes

SWS\_Mfl\_00037.

development errors.

Added:

Modified:

 Minor corrections with respect to Default Error Tracer FrNmActiveWakeupBitEnabled dependency updated

minor corrections / clarifications / editorial changes; for details

Removed HIS from acronym table in Section 2 and reference to

FRTP\_E\_NO\_CHANNEL are moved to new section called

SWS\_FrTp\_01068, SWS\_FrTp\_01185, SWS\_FrTp\_01186.

Minor corrections / clarifications / editorial changes; for details

 A note has been added in Section 8.1 of MFL specification to provide clarity in usage of mnemonic for Boolean data types.

SWS\_Mfl\_00260, SWS\_Mfl\_00246, SWS\_Mfl\_00225 & SWS\_Mfl\_00223 and proper categorization of Parameters as

Minor corrections / clarifications / editorial changes; For details

Out/InOut for SWS\_Mfl\_00266, SWS\_Mfl\_00285 &

Ensure consistency between default error tracer and

Add support of runtime errors and change type of errors

UL\_TxConfirmation replaced with UL\_TriggerTransmit in

Specification of FlexRay AUTOSAR Transport Layer

Specification of FlexRay Driver

Specification of FlexRay Interface

Specification of FlexRay ISO Transport Layer

Specification of FlexRay Network Management

Specification of FlexRay State

Specification of FlexRay Transceiver

Specification of Floating Point

Specification of Floating Point Math

Specification of Function Inhibition

Specification of GPT

Manager

Driver

Routines

Interpolation Routines

Manager

Driver

 Removed SWS\_Icu\_00116 and SWS\_Icu\_00190 Added SRS\_BSW\_00450 to the list of non applicable

Renamed "default error" to "development error"

please refer to the ChangeDocu-mentation

Minor corrections / clarifications / editorial changes

Clarification of LIN schedule table switch behavior

Renamed "default error" to "developement error".

Resolve inconsistency on channel state upon initialization

Changed DET error name from "LINNM\_E\_NO\_INIT" to

 The configuration parameters LinNmNodeIdEnabled and LinNmNodeDetectionEnabled are moved from

LinNmGlobalConfig container to LinNmChannelConfig.

LINSM\_E\_CONFIRMATION\_TIMEOUT changed to Runtime

Restricted initial state to LINTRCV\_TRCV\_MODE\_SLEEP

Changed reentrancy of API Mcu\_SetMode to Reentrant

Introduced new configuration parameter –

McuRamSectionWriteSize

 Clarification of SRF handling for Node Configuration Request Resolve inconsistency on channel state upon initialization

SWS\_Icu\_00201: Icu\_StartTimestamp: Parameter (IN):

Icu\_ValueType\* BufferPtr changed to Parameters (out) type Changed ICU\_E\_NOT\_STARTED from development error to

introduced static multiple-PDU-to-Container handling as draft

minor corrections / clarifications / editorial changes; For details

52 of 59 Document ID 000: AUTOSAR\_TR\_ClassicPlatformReleaseOverview - AUTOSAR confidential -

**Name Specification history entry**

requirements

runtime error Editorial Changes

revised error definitions

Rollout of Runtime Errors

"LINNM\_E\_UNINIT".

Editorial changes.

Editorial changes

Editorial changes

Editorial changes

Editorial changes

 Amend explanatory text Editorial changes

 Update development errors Adapt XCP with CAN return types

Add new configuration container XcpChannel

Error

Specification of ICU

Specification of I-PDU

Specification of LIN

Specification of LIN

Specification of LIN Network Management

Specification of LIN State Manager

Specification of LIN Transceiver Driver

Specification of MCU

Specification of Memory Abstraction

Specification of Memory Mapping

Specification of Module E2E Transformer

Specification of Module XCP

Driver

Interface

Multiplexer

Driver

Interface

Driver

53 of 59 Document ID 000: AUTOSAR\_TR\_ClassicPlatformReleaseOverview - AUTOSAR confidential -

**Name Specification history entry**

Fixed include hierarchy

Editorial changes

Removed multiple configuration container

NvMWriteBlockOnce blocks

please refer to the ChangeDocumentation

please refer to the ChangeDocumentation

please refer to the ChangeDocumentation

const in PduR\_<User:LoTp>CopyTxData

Correction for write protection and erase requests for

Clarification regarding implicit recovery of dataset blocks

Minor corrections / clarifications / editorial changes; For details

minor corrections / clarifications / editorial changes; For details

Minor corrections / clarifications / editorial changes; For details

DET Runtime Errors PDUR\_E\_TP\_TX\_REQ\_REJECTED and

Det\_ReportRuntimeError has become a Mandatory Interface

Minor corrections / clarifications / editorial changes; For details

minor corrections / clarifications / editorial changes; For details

 Clarify new authentication data layout with optional parameters. Clarified the details for SW-C Freshness Value Manager

Minor corrections / clarifications / editorial changes; For details

API parameter RetryInfoType\* retry has become pointer to

The ChangeParameter API has been rendered obsolete

Corrections in description of PduRDestTxBufferRef and

PDUR\_E\_PDU\_INSTANCES\_LOST introduced

and inclusion of DET is not optional anymore Clarification of the disabled APIs and their behavior if

please refer to the ChangeDocumentation

please refer to the ChangeDocumentation

please refer to the Change Documentation.

Clarifications and corrections of requirements

Removed SWS\_Pwm\_20069, SWS\_Pwm\_10120 and

Added classification for Runtime error

PduR\_DisableRouting called

PduRTxBuffer Editorial changes

Editorial changes

SWS\_Pwm\_20120

Updated traceability

(Section 11).

Editorial changes

 Several minor bugfixes Editorial changes

Rollout of Runtime Errors

Specification of

for SAE J1939

Interface

Driver

Router

Specification of

Specification of NVRAM Manager

Specification of Operating System

Specification of Platform Types

Driver

Driver

Test

Specification of Port

Specification of PWM

Specification of RAM

Specification of Secure Onboard Communication

Specification of Service Discovery

Specification of Socket Adaptor

Network Management

Network Management

Specification of OCU

Specification of PDU

Bugfixes in serialization of strings and data with variable size

Minor corrections / clarifications / editorial changes; For details

SPI\_E\_SEQ\_IN\_PROCESS and SPI\_E\_SEQ\_PENDING are

The notion of prearranged bus is removed to simplify the use

Fixed enumeration literals for E2E\_PxxCheckStatusType for

Various clarifications in configuration and routine parameters,

 Corrections and clarification on how to apply rate correction Clarifications on Time Base Status and Time Leap behavior Additional minor corrections / clarifications / editorial changes; For details please refer to the ChangeDocumentation

Changed TM\_E\_HARDWARE\_TIMER to Runtime Error

Minor corrections / clarifications / editorial changes; For details

Minor corrections / clarifications / editorial changes; For details

Replace Can\_ReturnType with Std\_ReturnType overlay

Replace Can\_ReturnType with Std\_ReturnType overlay

Clarifications and corrections of requirements

Renamed "default error" to "development error"

please refer to the ChangeDocumentation

please refer to the ChangeDocumentation

 Clarification for configuration parameter Clarification of handling FUP messages

Editorial changes in chapter 6 and 7.

Node Detection Configuration per channel

Clarification of handling of unexpected Sub-TLVs

 Corrected name of step E2E\_SMClearProfileStatus to E2E\_SMClearStatus in Routine E2E\_SM\_checkinit

Modified or removed requirements: SWS\_Spi\_00135,

please refer to the ChangeDocumentation

SWS\_Spi\_00324, SWS\_Spi\_00039 Restored requirement: SWS\_Spi\_00035

Updated OSEK reference (editorial)

Updated traceability to SRS E2E.

mainly of profile 2 and 7.

profiles 1 and 2.

Editorial changes

Editorial changes

Editorial changes

54 of 59 Document ID 000: AUTOSAR\_TR\_ClassicPlatformReleaseOverview - AUTOSAR confidential -

 Det error handling corrected Bug fixes and editorial changes

**Name Specification history entry**

Signatures improved

migra-ted to runtime errors

Specification of

Handler/Driver

Specification of Standard Types

Specification of Synchronized Time-Base Manager

Specification of TCP/IP Stack

Service

CAN

Ethernet

FlexRay

Specification of Timing Extensions

Specification of TTCAN Driver

Specification of TTCAN Interface

Specification of UDP Network Management

Specification of Time

Specification of Time Synchronization over

Specification of Time Synchronization over

Specification of Time Synchronization over

End-to-End Communication Protection Library

Specification of SW-C

SOME/IP Transformer

Specification of SPI

Minor corrections / clarifications / editorial changes; For details

Minor corrections / clarifications / editorial changes; For details

Minor corrections / clarifications / editorial changes; For details

Renaming – default errors changed to development errors

please refer to the ChangeDocumentation

Renaming of default error to development errors.

please refer to the ChangeDocumentation

please refer to the ChangeDocumentation

please refer to the ChangeDocumentation

Clarification of timeout to monitor successful reception

Correction in development errors.

55 of 59 Document ID 000: AUTOSAR\_TR\_ClassicPlatformReleaseOverview - AUTOSAR confidential -

**Name Specification history entry**

Editorial changes

Editorial changes

Editorial changes

Editorial changes

Editorial changes

Editorial changes

Editorial changes

Editorial changes

Editorial changes

 Extend description of FIX\_AXIS Include Mentioned Class Tables

System Template Minor corrections / clarifications / editorial changes; For details

Marked the document as obsolete

Specification of Vehicle-2-X Basic

Specification of Vehicle-2-X Facilities

Specification of Vehicle-2-X Geo

Specification of Vehicle-2-X Management

Specification of Watchdog Driver

Specification of Watchdog Interface

Specification of Watchdog Manager

Specification of Wireless Ethernet

Specification of Wireless Ethernet Transceiver Driver

Specification on

Specification on SOME/IP Transport

Specifications of Safety Extensions

Standardization

Supplementary material of general

SW-C and System Modeling Guide

Technical Safety Concept Status

Report

blueprints for AUTOSAR

Protocol

Template

Ethernet Switch Driver

Driver

Networking

Transport

56 of 59 Document ID 000: AUTOSAR\_TR\_ClassicPlatformReleaseOverview - AUTOSAR confidential -

**Name Specification history entry**

for details please refer to the Change Documentation" [3].

Editorial changes

Editorial changes

Virtual Functional Bus Minor corrections / clarifications / editorial changes; For details

More specifications might have been changed, which are not listed here. Those specifications have then only "minor corrections, clarifications or editorial changes;

please refer to the ChangeDocumentation

please refer to the ChangeDocumentation

Minor corrections / clarifications / editorial changes; For details

Unique Names for Documentation, Measurement and Calibration: Modeling and Naming Aspects including Automatic

Utilization of Crypto

Generation

XML Schema Production Rules

Services

57 of 59 Document ID 000: AUTOSAR\_TR\_ClassicPlatformReleaseOverview - AUTOSAR confidential -

As far as not explained in this chapter, a collection of AUTOSAR definitions is

AUTOSAR applies a two-digit numbering scheme Rx.y to identify Releases. Its primary purpose is to identify a Release as a major (upgrade, can contain nonbackward-compatible extensions) or as minor (update, backward compatible extensions) Release. Referring to previous Releases (e.g. R2.0), incrementing the first digit "x" does identify a Release as major, whereas incrementing "y" will mark a

The Revision Number was first time introduced with Release 2.1 and extends the Release Numbering scheme as explained in section [7.1.1.](#page-56-2) Combined with the

1) Precisely identify the actual content (set of specifications) of a given

2) As depicted in every specification, precisely identify a given specification (with its unique name and three-digit version ID) as being part of the

Item 1) addresses the fact that the set of specifications comprising a Release (in the meaning of a baseline) is rarely established once at a certain point in time ("Big Bang"), but rather evolves and/or varies over a certain timeframe. The maximum duration, which is limited by the timeframe, a Release is declared as "valid"

Hence with Item 1), a major prerequisite will be put in place to enable the Standard Maintenance as planned by the AUTOSAR Partnership. In general, the primary objective is to avoid the provision of an additional – previously not planned – Release in case only one or a few specifications were to be modified as part of the Standard Maintenance. Conversely, without the application of a Revision Number, if the AUTOSAR partnership wants to avoid the provision of (an) additional intermediate Release(s), one would have to defer the introduction of any changes until the next planned Release – even in case of changes urgently needed by the applicants of the

Item 2) is complementary to Item 1) in that for every specification a unique identifier is provided upon which Revision a) a specification was either 1st time added to/removed from a Release or b) a specification was modified as being part of one and the same Release, as long the latter is valid and therefore subject to Standard

<span id="page-56-0"></span>**7 Appendix**

<span id="page-56-1"></span>**7.1 Definitions**

<span id="page-56-2"></span>**7.1.1 Release number**

<span id="page-56-3"></span>**7.1.2 Revision number**

Release.

Release.

AUTOSAR Standard.

Maintenance.

Release as only minor by nature.

Release Number, the Revision Number shall:

by the AUTOSAR Partnership (see section [7.1.3\)](#page-57-0).

provided in 4.

58 of 59 Document ID 000: AUTOSAR\_TR\_ClassicPlatformReleaseOverview - AUTOSAR confidential -

Hence with item 2), the combination of Release and Revision Number in a specification can be interpreted either as a) "specification was (1st time) added to the Release x.y Rev n" or b) as "specification was modified as part of Release x.y

Conversely, the Revision number will only change for specifications subject to addition or modification of a valid Release (baseline). After their 1st time addition to the Release (baseline), it will not change for specifications which are not modified.

In the light of the above provided background, as an additional remark, the Revision Number will only be applied for each specification's Release version, i.e. it will not be

1. Development: Between start of life cycle and the initial release (e.g. R4.0.1) 2. Evolution: Following the initial release with zero, one or several minor releases

3. Maintenance: No new contents is added to a major release but only maintenance of the existing content with zero, one or several revisions (e.g.

4. Issue Notice: No more revisions but zero, one or several issue notices, i.e.

**Valid**: This indicates that the related entity is a valid part of the document. This

 **Draft:** This indicates that the related entity is newly introduced but still experimental. This information is published but is subject to change without

**Obsolete:** This indicates that the related entity is obsolete and will be

**The life cycle state of a requirement** is found in the attribute "type". The states are

**The life cycle state of a specification item** is found after the specification item ID

Each major release goes through four consecutive steps within its lifecycle:

updates of the list of known issues until end of life cycle.

If there is no life cycle state information stated then the state is Valid.

<span id="page-57-1"></span>**7.1.4 Specification item and requirement life cycle states**

Rev m", with m > n.

applied to working versions.

R3.2.2) is provided

is the default.

<span id="page-57-0"></span>**7.1.3 Release life cycle of a major release**

and/or revisions (e.g. R4.0.2, R4.1.1)

surrounded by curly brackets. The states are:

backward compatibility guarantee.

removed in the next release.

the same as the specification item states.

59 of 59 Document ID 000: AUTOSAR\_TR\_ClassicPlatformReleaseOverview - AUTOSAR confidential -

<span id="page-58-0"></span>**7.1.5 History information in AUTOSAR**

The following diagram shows where which changes are documented.