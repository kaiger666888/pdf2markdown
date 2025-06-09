1 of 39 Document ID 000: AUTOSAR\_TR\_ClassicPlatformReleaseOverview - AUTOSAR confidential -

**Document Title** Classic Platform Release

**Release Life Cycle Status** R4.4 is in Evolution, R4.4 supersedes R4.3

**Date Release Changed by Change Description**

Release Management

**Document Change History**

Initial release

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 000

**Document Status** Final

**Part of Standard Release** 4.4.0

2018-10-31 4.4.0 AUTOSAR

Overview

3 of 39 Document ID 000: AUTOSAR\_TR\_ClassicPlatformReleaseOverview - AUTOSAR confidential -

This document provides an overview of the complement of AUTOSAR specifications of the AUTOSAR standard "Classic Platform" comprising the initial Release 4.4.0 and

This release of the Classic Platform depends on the standard "Foundation" in

These dependencies are refined in the trace information of the requirements in the respective specifications, i.e. requirement in SWS DLT refers to the protocol

Chapter [3](#page-4-0) provides a summary of changes that were implemented since the

 Chapter [4](#page-12-0) contains the overview of specifications comprising the Release 4.4.0 in its latest Revision . This chapter is structured according to the clusters being

Chapter [6](#page-23-0) contains the detailed revision history of all released specifications.

Chapter [7.1](#page-36-1) provides a set of definitions aimed to increase the understanding of

defines protocols implemented by Classic Platform and

Chapter [2](#page-3-0) provides a list of documentation references.

Chapter [5](#page-21-0) contains remarks about known technical deficiencies.

the content of this document and the Release 4.4.0.

contains main requirements to complete the trace hierarchy.

<span id="page-2-0"></span>**1 Introduction**

its latest Revision .

Release 1.5.0, which

<span id="page-2-1"></span>**1.1 Scope of this document**

<span id="page-2-2"></span>**1.2 Dependencies to other standards**

specification in the Foundation standard.

This document is structured as follows:

preceding Release 4.3

in use in AUTOSAR Release 4.4.0.

<span id="page-2-3"></span>**1.3 Content of chapters**

4 of 39 Document ID 000: AUTOSAR\_TR\_ClassicPlatformReleaseOverview - AUTOSAR confidential -

<span id="page-3-0"></span>**2 Related documentation**

2) AUTOSAR specifications in general

<span id="page-3-1"></span>3) Glossary

1) Release Overview and Revision History

5 of 39 Document ID 000: AUTOSAR\_TR\_ClassicPlatformReleaseOverview - AUTOSAR confidential -

This chapter contains a summary of changes which were implemented since the

In AUTOSAR R4.4.0, a broad variety of topics was introduced or improved by the concept work. Concepts focusing on the description in AUTOSAR artifacts (Formal Model Query and Blueprint Derivation Mechanisms, ASAM Units, Logical Execution Time) have been incorporated as well as concepts dealing with bus communication topics (LIN Slave Support, Bus Mirroring, Transport Layer Security). Large steps towards the possibility to build secure ECUs and with that secure cars are provided

By harmonizing technical content for end-to-end safety mechanisms, network management and time synchronization via communication busses between Classic Platform and Adaptive Platform the interoperability between ECUs built based on

Additionally, further improvements have been achieved by cleaning up the Classic

The concept defines a standardized collection of BluePrint-definitions of Physical

All definitions are synchronized between ASAM and AUTOSAR and should be used

The concept "AUTOSARRunTimeInterface" is released as draft and will be validated

The concept "ARTI" defines an interface between build tools and debugging/tracing tools to the AUTOSAR standard. It defines standardized hooks that AUTOSAR components shall contain and also defines a model to export information about the

Units and related to this a collection of Physical Dimension BluePrint-definitions.

Find an extensive description of the concepts in the following chapter [3.1.1.](#page-4-2)

The following concepts in 3.1.1.1.1 – 3.1.1.1.10 have been introduced.

whenever interfaces between SW and physical world are described.

internal representation of the components to ease debugging and tracing.

<span id="page-4-0"></span>**3 Summary of changes** 

by the concept Security Extensions.

Platform Header File Structure.

<span id="page-4-3"></span>**3.1.1.1 Introduced Concepts**

**3.1.1.1.2 AUTOSARRunTimeInterface**

<span id="page-4-2"></span>**3.1.1 Concepts**

**3.1.1.1.1 ASAMUnits**

in 2019.

these two standards is improved and gains stability.

previous Release 4.3.

<span id="page-4-1"></span>**3.1 Release 4.4.0**

6 of 39 Document ID 000: AUTOSAR\_TR\_ClassicPlatformReleaseOverview - AUTOSAR confidential -

**3.1.1.1.3 RTEImplementationPlugIns** 

Generator and specialized RTE Plug-Ins.

with a domain specific tool chain.

AUTOSAR LIN communication stack.

as draft and will be validated in 2019.

**3.1.1.1.4 LINSlaveSupport**

Formula Language.

2019.

**3.1.1.1.6 BusMirroring**

**3.1.1.1.7 SecurityExtensions** 

2019.

The concept "RTEImplementationPlugIns" is released as draft and will be validated in

The concept supports the modular implementation of the RTE with a standard RTE

This supports highly optimized implementations of specific communication scenarios

The concept introduces the modeling and implementation of LIN slave nodes into the

The concept "Formal Model Query and Blueprint Derivation Mechanisms" is released

The concept completes the extension of AUTOSAR Classic (CP) and Adaptive platforms (AP) with the AUTOSAR Model Query Language (ARMQL). This new language enables a highly efficient collaboration of AUTOSAR users due to resolving variation points in CP and AP by the same mechanism. It is published in textual form, not bound to a specific tool and significant better understandable as the existing

The concept enables an external tester to listen to the traffic on and check the status of internal communication busses which are not directly accessible to this tester. It introduces a new Mirroring component that can forward LIN and CAN traffic to CAN and can create serialized datagrams that reflect communication on LIN, CAN, and FlexRay busses for transmission over FlexRay or Ethernet. To avoid flooding of

The concept adds important security controls to the AUTOSAR framework which

The extensions include secure logging, vehicle key and certificate management,

The concept "MCALMulticoreDistribution" is released as draft and will be validated in

This concept describes, how different multicore capabilities of MCAL drivers can be realized and declared by those driver modules. These capabilities enable advanced multicore use cases for application and base software and improve reusability due to

**3.1.1.1.5 Formal Model Query and Blueprint Derivation Mechanisms**

intermediate networks, the traffic on monitored buses can be filtered.

support the efficient implementation of secure automotive systems.

authentic time and diagnostic policy management.

the well-known functional scope of the drivers.

**3.1.1.1.8 MCALMulticoreDistribution**

7 of 39 Document ID 000: AUTOSAR\_TR\_ClassicPlatformReleaseOverview - AUTOSAR confidential -

The concept extends the TIMEX with capabilities to specify that data exchange via

The essential properties of LET intervals (start, end, duration) are introduced as well

The concept "TransportLayerSecurity" is released as draft and will be validated in

The concept provides the ability to establish a secure ad-hoc session between two Ethernet nodes based on the well-known Transport Layer Security (TLS) standard. This allows to establish an authentic and confidential communication between two

sender-receiver communication is performed at predefined points in time.

as their timing behavior (trigger, offset between LET intervals).

**3.1.1.1.9 Logical Execution Time**

**3.1.1.1.10 TransportLayerSecurity**

ECUs or between an ECU and an external entities.

2019.

8 of 39 Document ID 000: AUTOSAR\_TR\_ClassicPlatformReleaseOverview - AUTOSAR confidential -

The introduced concepts had impact on several specifications. The following table

Specifications in **bold** font are completely new specifications originating from the

Specifications in *italic* font are affected indirectly as they provide artefacts for the

Specification of ECU Configuration Parameters

Analysis support of AUTOSAR Components Specification of AUTOSAR Run-Time Interface

Analysis support of AUTOSAR Components

Specification of ECU Configuration Parameters

Requirements on Bus Mirroring

Specification of FlexRay Interface

Requirements on CAN

System Template

System Template

Specification of CAN Driver Specification of CAN Interface Specification of FlexRay Driver Specification of LIN Interface

List of Basic Software Modules

Specification of RTE Software

Software Component Template

Requirements on Runtime Environment

Specification of Bus Mirroring Basic Software UML Model

Specification of Synchronized Time-Base Manager

Requirements Requirements on Tracing and Timing-

Requirements Requirements on Tracing and Timing-

FO Main Requirements

Main Requirements FO Glossary

**Concept Name Specification Long Name Standard**

Requirements on Operating System

Specification of Operating System

Please note that some of the specifications are marked by special text formatting:

<span id="page-7-0"></span>**3.1.1.2 Impacts of Concepts**

provides a detailed overview.

particular concept.

AUTOSAR Run Time Interface

Bus-Mirroring

Extended

Serialization for Data Structures in SOME/IP with

actually impacted specifications.

(XML)

Methodology

Glossary

(XML)

AUTOSAR CP Release 4.4.0

CP

CP

9 of 39 Document ID 000: AUTOSAR\_TR\_ClassicPlatformReleaseOverview - AUTOSAR confidential -

**Concept Name Specification Long Name Standard**

Requirements on Software Component Template

Collection of blueprints for AUTOSAR M1 models

Supplementary material of general blueprints for

Collection of blueprints for AUTOSAR M1 models

Main Requirements FO

Main Requirements FO

Glossary FO

XML Specification of Application Interfaces

Specification of Communication Manager

Specification of ECU Configuration Parameters

Specification of SOME/IP Transformer

Requirements on System Template

Basic Software UML Model Generic Structure Template Standardization Template

AUTOSAR Methodology

Glossary

(XML)

Glossary

Meta Model

Methodology

Software Component Template

Application Interface Examples

Layered Software Architecture

Basic Software UML Model Specification of LIN Driver Specification of LIN Interface

Specification of LIN State Manager

Requirements on Timing Extensions Specification of Timing Extensions

Requirements on LIN

System Template

Requirements on Transformer CP

tag/length/value

Formal Model

Derivation Mechanisms

Query and Blueprint

Harmonization of Physcial Units for ASW and BSW Based on ASAM

LIN-Support for LIN

Logical Execution

slave

Time

encoding

AUTOSAR CP Release 4.4.0

CP

CP

CP

10 of 39 Document ID 000: AUTOSAR\_TR\_ClassicPlatformReleaseOverview - AUTOSAR confidential -

**Concept Name Specification Long Name Standard**

Specification of CAN Transceiver Driver

Specification of Ethernet Transceiver Driver

Specification of LIN Transceiver Driver

Specification of SPI Handler/Driver

Specification of Crypto Driver Specification of EEPROM Driver Specification of Flash Driver Specification of Flash Test

Specification of Watchdog Driver

Specification of Port Driver

Specification of TTCAN Driver

Specification of RTE Software

Basic Software UML Model

(XML)

System Template

Specification of Ethernet Switch Driver

Specification of FlexRay Transceiver Driver

Specification of ECU Configuration Parameters

Specification of Wireless Ethernet Driver

Requirements on Runtime Environment Requirements on System Template

Specification of Wireless Ethernet Transceiver Driver

Glossary FO

Specification of ECU Configuration Parameters

Guide to BSW Distribution

Basic Software UML Model Specification of CAN Driver

Specification of Core Test Specification of DIO Driver Specification of Ethernet Driver

Specification of FlexRay Driver Specification of GPT Driver Specification of ICU Driver Specification of LIN Driver

Specification of MCU Driver Specification of OCU Driver Specification of PWM Driver Specification of RAM Test

(XML)

Layered Software Architecture Specification of ADC Driver

MCAL Multicore Distribution

RTE

Plug-Ins

Implementation

AUTOSAR CP Release 4.4.0

CP

11 of 39 Document ID 000: AUTOSAR\_TR\_ClassicPlatformReleaseOverview - AUTOSAR confidential -

**Concept Name Specification Long Name Standard**

Specification of Diagnostic Event Manager

Basic Software UML Model

Requirements on Crypto Stack

Specification of Key Manager List of Basic Software Modules

System Template

Main Requirements

System Template

Basic Software UML Model

Specification of Socket Adaptor

Glossary

(XML)

Glossary

(XML)

Specification of Diagnostic Communication Manager

Specification of ECU Configuration Parameters

General Requirements on Basic Software Modules

General Specification of Basic Software Modules

Collection of blueprints for AUTOSAR M1 models

Requirements on Ethernet Support in AUTOSAR

Specification of ECU Configuration Parameters

Specification of Synchronized Time-Base Manager

Specification of Crypto Service Manager

Requirements on Diagnostic FO

Main Requirements FO

Security Extensions

Transport Layer

Security

AUTOSAR CP Release 4.4.0

CP

12 of 39 Document ID 000: AUTOSAR\_TR\_ClassicPlatformReleaseOverview - AUTOSAR confidential -

<span id="page-11-0"></span>**3.1.2 Specifications**

<span id="page-11-1"></span>**3.1.2.1 New Specifications**

(see list above)

(UID 906, RS)

<span id="page-11-3"></span>**3.1.2.3 Obsolete Specifications**

<span id="page-11-4"></span>**3.1.2.4 Removed specifications**

<span id="page-11-5"></span>**3.1.2.5 Reworked specifications**

<span id="page-11-6"></span>**3.1.3 Release Documentation**

none

<span id="page-11-2"></span>**3.1.2.2 Migrated Specifications**

Platform to the AUTOSAR Foundation standard:

In addition to the above listed new specifications which were introduced via Concepts, the following documents and templates were added with R4.4.0:

None, all new specifications in Classic Platform were added through concepts

With this release, the following specifications were moved from AUTOSAR Classic

The following specification is set to status "obsolete" in this release:

Specification of LIN Network Management (UID 297, SWS)

The following specification is set to status "removed" in this release:

 Specification of Crypto Abstraction Library (UID 438, SWS) Technical Safety Concept Status Report (UID 233, TR)

The following documents have been changed fundamentally in R4.4.0:

There were no major changes regarding the Release Documentation.

Requirements on Interaction with Behavioral Models (UID 102, RS)

Requirements on Interoperability of AUTOSAR Tools (UID 101, RS)

Specification of ECU State Manager with fixed state machine (UID 444, SWS)

Requirements on AUTOSAR Features (UID 294, RS)

Interaction with Behavioral Models (UID 205, TR)

Interoperability of AUTOSAR Tools (UID 204, TR)

 Requirements on Synchronized Time-Base Manager (UID 420, SRS), where it was merged with the new document Requirements on Time Synchroinzation

13 of 39 Document ID 000: AUTOSAR\_TR\_ClassicPlatformReleaseOverview - AUTOSAR confidential -

AUTOSAR\_EXP\_ErrorDescription

Basic Software UML Model AUTOSAR\_MOD\_BSWUMLModel

ne

These clusters are then further structured by subcategories to provide a better orientation to the specification users. The assignment of the specifications to those

AUTOSAR\_TR\_ClassicPlatformReleaseOverview

AUTOSAR\_EXP\_AIBodyAndComfort

AUTOSAR\_TR\_ClassicPlatformSpecificationHashes

AUTOSAR\_EXP\_CDDDesignAndIntegrationGuideli

**Long Name File Name Life** 

<span id="page-12-0"></span>**4 Specification overview**

Methodology and Templates

Mode Management

System Services

clusters is shown below.

**Release Documentation** Classic Platform Release

AUTOSAR Classic Platform

Complex Driver design and

Description of the AUTOSAR

Specification Hashes

**Body and Comfort** Explanation of Application Interfaces of the Body and

integration guideline

Comfort Domain

**BSW General**

standard errors

Overview

Release Documentation

 Body and Comfort BSW General

Communication

Chassis

 Crypto Diagnostics General Global Time

 HMI IO

 Libraries MCAL Memory

Powertrain

 RTE Safety SWArch

Tools

The published specifications are divided up into the clusters

AUTOSAR CP Release 4.4.0

14 of 39 Document ID 000: AUTOSAR\_TR\_ClassicPlatformReleaseOverview - AUTOSAR confidential -

**Long Name File Name Life** 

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

Requirements on Bus Mirroring AUTOSAR\_SRS\_BusMirroring Initial

AUTOSAR\_SRS\_E2E

AUTOSAR\_SRS\_Ethernet

AUTOSAR\_SRS\_IPDUMultiplexer

AUTOSAR\_SRS\_NetworkManagement

AUTOSAR\_SRS\_SPIHandlerDriver

AUTOSAR\_SRS\_V2XCommunication

AUTOSAR\_SWS\_LargeDataCOM

AUTOSAR\_SRS\_SecureOnboardCommunication

Explanation of Error Handling on

Explanation of Interrupt Handling

General Requirements on Basic

General Specification of Basic

Modeling Guidelines of Basic Software EA UML Model

Specification of Compiler

Explanation of Application Interfaces of the Chassis Domain

General Specification on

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

**Communication**

Transformers

for SAE J1939

Specification of Communication

Application Level

within AUTOSAR

Software Modules

Software Modules

Stack Types

Abstraction

**Chassis**

AUTOSAR CP Release 4.4.0

**cycle changes**

release

15 of 39 Document ID 000: AUTOSAR\_TR\_ClassicPlatformReleaseOverview - AUTOSAR confidential -

AUTOSAR\_SWS\_LINStateManager

**Long Name File Name Life** 

Specification of Bus Mirroring AUTOSAR\_SWS\_BusMirroring Initial

Specification of CAN Driver AUTOSAR\_SWS\_CANDriver Specification of CAN Interface AUTOSAR\_SWS\_CANInterface

Specification of Communication AUTOSAR\_SWS\_COM

Specification of Ethernet Driver AUTOSAR\_SWS\_EthernetDriver

Specification of FlexRay Driver AUTOSAR\_SWS\_FlexRayDriver

Specification of I-PDU Multiplexer AUTOSAR\_SWS\_IPDUMultiplexer

Specification of LIN Driver AUTOSAR\_SWS\_LINDriver Specification of LIN Interface AUTOSAR\_SWS\_LINInterface

AUTOSAR\_SWS\_SAEJ1939RequestManager

AUTOSAR\_SWS\_SAEJ1939TransportLayer

AUTOSAR\_SWS\_CANNetworkManagement

AUTOSAR\_SWS\_CANStateManager

AUTOSAR\_SWS\_CANTransceiverDriver

AUTOSAR\_SWS\_COMBasedTransformer

AUTOSAR\_SWS\_DiagnosticLogAndTrace

AUTOSAR\_SWS\_DiagnosticOverIP

AUTOSAR\_SWS\_EthernetInterface

AUTOSAR\_SWS\_EthernetStateManager

AUTOSAR\_SWS\_EthernetSwitchDriver

AUTOSAR\_SWS\_FlexRayInterface

AUTOSAR\_SWS\_EthernetTransceiverDriver

AUTOSAR\_SWS\_FlexRayARTransportLayer

AUTOSAR\_SWS\_FlexRayISOTransportLayer

AUTOSAR\_SWS\_FlexRayStateManager

AUTOSAR\_SWS\_FlexRayTransceiverDriver

AUTOSAR\_SWS\_LINNetworkManagement Set to

AUTOSAR\_SWS\_FlexRayNetworkManagement

AUTOSAR\_SWS\_CANTransportLayer

Specification of a Request Manager for SAE J1939

Specification of a Transport Layer for SAE J1939

Specification of CAN Network

Specification of CAN Transceiver

Specification of CAN Transport

Specification of Diagnostic Log

Specification of Diagnostic over

Specification of Ethernet State

Specification of Ethernet Switch

Specification of Ethernet

Specification of Ethernet Transceiver Driver

Specification of FlexRay AUTOSAR Transport Layer

Specification of FlexRay

Specification of FlexRay ISO

Specification of FlexRay Network

Specification of FlexRay State

Specification of LIN Network

Specification of LIN State

Specification of FlexRay Transceiver Driver

Specification of COM Based

Specification of CAN State

Management

Manager

Driver

Layer

Transformer

and Trace

Interface

Manager

Interface

Transport Layer

Management

Management

Manager

Manager

Driver

IP

AUTOSAR CP Release 4.4.0

**cycle changes**

release

obsolete

16 of 39 Document ID 000: AUTOSAR\_TR\_ClassicPlatformReleaseOverview - AUTOSAR confidential -

Specification of Key Manager AUTOSAR\_SWS\_KeyManager Initial

Utilization of Crypto Services AUTOSAR\_EXP\_UtilizationOfCryptoServices

ionManager

Specification of Diagnostic AUTOSAR\_SWS\_DiagnosticCommunicationManag

**Long Name File Name Life** 

AUTOSAR\_SWS\_LINTransceiverDriver

AUTOSAR\_SWS\_SAEJ1939NetworkManagement

AUTOSAR\_SWS\_NetworkManagementInterface

AUTOSAR\_SWS\_SecureOnboardCommunication

AUTOSAR\_SWS\_E2ETransformer

AUTOSAR\_SWS\_ServiceDiscovery

AUTOSAR\_SWS\_SPIHandlerDriver

AUTOSAR\_SWS\_SOMEIPTransformer

AUTOSAR\_SWS\_UDPNetworkManagement

AUTOSAR\_SWS\_V2XBasicTransport

AUTOSAR\_SWS\_V2XGeoNetworking

AUTOSAR\_SWS\_WirelessEthernetDriver

AUTOSAR\_SWS\_SOMEIPTransportProtocol

AUTOSAR\_SWS\_CryptoServiceManager

AUTOSAR\_SWS\_WirelessEthernetTransceiverDriv

AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicat

AUTOSAR\_SWS\_V2XManagement

AUTOSAR\_SWS\_V2XFacilities

Specification of LIN Transceiver

Specification of Secure Onboard

Specification of Module XCP AUTOSAR\_SWS\_XCP

Specification of PDU Router AUTOSAR\_SWS\_PDURouter

Specification of Socket Adaptor AUTOSAR\_SWS\_SocketAdaptor

Specification of TTCAN Driver AUTOSAR\_SWS\_TTCANDriver Specification of TTCAN Interface AUTOSAR\_SWS\_TTCANInterface

er

Requirements on Crypto Stack AUTOSAR\_SRS\_CryptoStack Specification of Crypto Driver AUTOSAR\_SWS\_CryptoDriver Specification of Crypto Interface AUTOSAR\_SWS\_CryptoInterface

Specification of TCP/IP Stack AUTOSAR\_SWS\_TcpIp

Specification of Module E2E

Specification of Network Management for SAE J1939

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

Specification of Crypto Service

Specification of a Diagnostic Communication Manager for

Specification of Vehicle-2-X Geo

Specification of SPI Handler/Driver

Driver

Transformer

Communication

Discovery

Transformer

Management

Facilities

Networking

Management

Ethernet Driver

Transport Protocol

**Crypto**

Manager

**Diagnostics**

SAE J1939

Basic Transport

AUTOSAR CP Release 4.4.0

**cycle changes**

release

17 of 39 Document ID 000: AUTOSAR\_TR\_ClassicPlatformReleaseOverview - AUTOSAR confidential -

**Long Name File Name Life** 

Application Interface Examples AUTOSAR\_MOD\_AISpecificationExamples

Predefined Names in AUTOSAR AUTOSAR\_TR\_PredefinedNames

cs

Virtual Functional Bus AUTOSAR\_EXP\_VFB

Requirements on ADC Driver AUTOSAR\_SRS\_ADCDriver Requirements on DIO Driver AUTOSAR\_SRS\_DIODriver

Requirements on ICU Driver AUTOSAR\_SRS\_ICUDriver Requirements on OCU Driver AUTOSAR\_SRS\_OCUDriver Requirements on Port Driver AUTOSAR\_SRS\_PortDriver Requirements on PWM Driver AUTOSAR\_SRS\_PWMDriver Specification of ADC Driver AUTOSAR\_SWS\_ADCDriver Specification of DIO Driver AUTOSAR\_SWS\_DIODriver

Layered Software Architecture AUTOSAR\_EXP\_LayeredSoftwareArchitecture

AUTOSAR\_SWS\_DiagnosticEventManager

AUTOSAR\_TR\_AIDesignPatternsCatalogue

AUTOSAR\_RS\_Features Set to

AUTOSAR\_TR\_AIMeasurementCalibrationDiagnosti

AUTOSAR\_SWS\_SynchronizedTimeBaseManager

AUTOSAR\_EXP\_AIHMIMultimediaAndTelematics

AUTOSAR\_EXP\_AIUserGuide

AUTOSAR\_RS\_SWCModeling

AUTOSAR\_TR\_SWCModelingGuide

AUTOSAR\_MOD\_AISpecification

AUTOSAR\_SWS\_TimeSyncOverCAN

AUTOSAR\_SWS\_TimeSyncOverEthernet

AUTOSAR\_SWS\_TimeSyncOverFlexRay

AUTOSAR\_SRS\_IOHWAbstraction

AUTOSAR\_SWS\_IOHardwareAbstraction

Communication Manager er Specification of Diagnostic Event

Application Design Patterns

Application Interfaces User

Requirements on AUTOSAR

Requirements on SW-C and

SW-C and System Modeling

Documentation, Measurement and Calibration: Modeling and Naming Aspects including Automatic Generation

XML Specification of Application

Specification of Synchronized

Synchronization over Ethernet

Synchronization over FlexRay

Requirements on I/O Hardware

Specification of I/O Hardware

Explanation of Application Interfaces of the HMI, Multimedia

and Telematics Domain

Manager

**General**

Catalogue

Guide

Features

Guide

Interfaces

**HMI**

**IO**

Abstraction

Abstraction

**Global Time**

Time-Base Manager

Specification of Time Synchronization over CAN

Specification of Time

Specification of Time

System Modeling

Unique Names for

AUTOSAR CP Release 4.4.0

**cycle changes**

obsolete

18 of 39 Document ID 000: AUTOSAR\_TR\_ClassicPlatformReleaseOverview - AUTOSAR confidential -

**Long Name File Name Life** 

AUTOSAR\_SWS\_BFXLibrary

AUTOSAR\_SWS\_EFXLibrary

AUTOSAR\_SWS\_IFXLibrary

AUTOSAR\_SWS\_MFXLibrary

AUTOSAR\_SWS\_IFLLibrary

AUTOSAR\_SWS\_MFLLibrary

AUTOSAR\_SWS\_E2ELibrary

AUTOSAR\_SRS\_EEPROMDriver

AUTOSAR\_SRS\_MemoryServices

AUTOSAR\_SWS\_EEPROMAbstraction

AUTOSAR\_SWS\_FlashEEPROMEmulation

AUTOSAR\_SRS\_MemoryHWAbstractionLayer

AUTOSAR\_EXP\_MacroEncapsulationofInterpolation

Specification of ICU Driver AUTOSAR\_SWS\_ICUDriver Specification of OCU Driver AUTOSAR\_SWS\_OCUDriver Specification of Port Driver AUTOSAR\_SWS\_PortDriver Specification of PWM Driver AUTOSAR\_SWS\_PWMDriver

Requirements on Libraries AUTOSAR\_SRS\_Libraries

Specification of CRC Routines AUTOSAR\_SWS\_CRCLibrary

General Requirements on SPAL AUTOSAR\_SRS\_SPALGeneral Requirements on Core Test AUTOSAR\_SRS\_CoreTest Requirements on GPT Driver AUTOSAR\_SRS\_GPTDriver Requirements on MCU Driver AUTOSAR\_SRS\_MCUDriver Specification of Core Test AUTOSAR\_SWS\_CoreTest Specification of GPT Driver AUTOSAR\_SWS\_GPTDriver Specification of MCU Driver AUTOSAR\_SWS\_MCUDriver

NV Data Handling Guideline AUTOSAR\_EXP\_NVDataHandling

Requirements on Flash Driver AUTOSAR\_SRS\_FlashDriver Requirements on Flash Test AUTOSAR\_SRS\_FlashTest

Requirements on RAM Test AUTOSAR\_SRS\_RAMTest

Specification of Flash Test AUTOSAR\_SWS\_FlashTest

Specification of EEPROM Driver AUTOSAR\_SWS\_EEPROMDriver Specification of Flash Driver AUTOSAR\_SWS\_FlashDriver

Calls

**Libraries**

Routines

Routines

Library

**MCAL**

**Memory**

Driver

Services

Abstraction

Emulation

Point Routines

Math Routines

Calls

Macro Encapsulation of Library

Specification of Bit Handling

Specification of Fixed Point Interpolation Routines

Specification of Extended Fixed

Specification of Fixed Point Math

Specification of Floating Point

Specification of Floating Point

Specification of SW-C End-to-End Communication Protection

Requirements on EEPROM

Requirements on Memory Hardware Abstraction Layer

Requirements on Memory

Specification of EEPROM

Specification of Flash EEPROM

Interpolation Routines

AUTOSAR CP Release 4.4.0

19 of 39 Document ID 000: AUTOSAR\_TR\_ClassicPlatformReleaseOverview - AUTOSAR confidential -

Software Component Template AUTOSAR\_TPS\_SoftwareComponentTemplate

**Long Name File Name Life** 

Specification of Memory Mapping AUTOSAR\_SWS\_MemoryMapping

ARXML Serialization Rules AUTOSAR\_TPS\_ARXMLSerializationRules

Diagnostic Extract Template AUTOSAR\_TPS\_DiagnosticExtractTemplate

Generic Structure Template AUTOSAR\_TPS\_GenericStructureTemplate

ement

Modeling Show Cases Examples AUTOSAR\_EXP\_ModelingShowCases Modeling Show Cases Report AUTOSAR\_TR\_ModelingShowCases

Meta Model AUTOSAR\_MMOD\_MetaModel

Methodology AUTOSAR\_TR\_Methodology

Specification of RAM Test AUTOSAR\_SWS\_RAMTest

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

AUTOSAR\_RS\_SystemTemplate

AUTOSAR\_RS\_TimingExtensions

AUTOSAR\_SWS\_NVRAMManager

AUTOSAR\_MOD\_MiscSupport

AUTOSAR\_MOD\_GeneralBlueprints

AUTOSAR\_TR\_FrancaIntegration

AUTOSAR\_MMOD\_XMLSchema

AUTOSAR\_TR\_AutosarModelConstraints

Specification of Memory Abstraction Interface

Specification of NVRAM

**Methodology and Templates**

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

Requirements on System

Requirements on Timing

Extract Template

Configuration

Template

Template

Template

Extensions

Requirements on ECU

Meta Model-generated XML

Basic Software Module Description Template

Exchange Format

Support Files

Descriptions

Supplement

Schema

Manager

AUTOSAR CP Release 4.4.0

20 of 39 Document ID 000: AUTOSAR\_TR\_ClassicPlatformReleaseOverview - AUTOSAR confidential -

**Long Name File Name Life** 

Standardization Template AUTOSAR\_TPS\_StandardizationTemplate

XML Schema Production Rules AUTOSAR\_TPS\_XMLSchemaProductionRules

Guide to Mode Management AUTOSAR\_EXP\_ModeManagementGuide

System Template AUTOSAR\_TPS\_SystemTemplate

Specification of RTE Software AUTOSAR\_SWS\_RTE

Safety Use Case Example AUTOSAR\_EXP\_SafetyUseCase Specification of Watchdog Driver AUTOSAR\_SWS\_WatchdogDriver

AUTOSAR\_TPS\_ECUConfiguration

AUTOSAR\_TPS\_TimingExtensions

AUTOSAR\_MOD\_GeneralDefinitions

AUTOSAR\_TR\_GeneralBlueprintsSupplement

AUTOSAR\_TR\_XMLSchemaSupplement

AUTOSAR\_SRS\_ModeManagement

AUTOSAR\_SWS\_BSWModeManager

AUTOSAR\_SWS\_ECUStateManager

AUTOSAR\_EXP\_AIOccupantAndPedestrianSafety

AUTOSAR\_EXP\_FunctionalSafetyMeasures

AUTOSAR\_RS\_SafetyExtensions

AUTOSAR\_SRS\_WatchdogDriver

AUTOSAR\_SWS\_WatchdogInterface

AUTOSAR\_SWS\_WatchdogManager

AUTOSAR\_TPS\_SafetyExtensions

AUTOSAR\_EXP\_AIPowertrain

AUTOSAR\_SRS\_RTE

AUTOSAR\_MOD\_ECUConfigurationParameters

AUTOSAR\_TPS\_ECUResourceTemplate

Specification of ECU

Specification of ECU

Specification of Timing

Configuration Parameters (XML)

Specification of ECU Resource

Standardized M1 Models used for the Definition of AUTOSAR

Supplementary material of the AUTOSAR XML Schema

Supplementary material of general blueprints for AUTOSAR

**Mode Management**

Management

Mode Manager

Engine Domain

Environment

Manager

**RTE**

**Safety**

Domain

Extensions

Driver

Interface

Manager

Extensions

**Powertrain**

Requirements on Mode

Specification of Basic Software

Specification of ECU State

Explanation of Application Interfaces of the Powertrain

Requirements on Runtime

Explanation of Application Interfaces of Occupant and Pedestrian Safety Systems

Overview of Functional Safety Measures in AUTOSAR

Requirements on Safety

Requirements on Watchdog

Specification of Watchdog

Specification of Watchdog

Specifications of Safety

Configuration

Template

Extensions

AUTOSAR CP Release 4.4.0

AUTOSAR\_RS\_ClassicPlatformDebugTraceProfile Initial

AUTOSAR\_SWS\_ClassicPlatformARTI Initial

21 of 39 Document ID 000: AUTOSAR\_TR\_ClassicPlatformReleaseOverview - AUTOSAR confidential -

**Long Name File Name Life** 

AUTOSAR\_TR\_TimingAnalysis

AUTOSAR\_SRS\_FreeRunningTimer

AUTOSAR\_SRS\_HWTestManager

AUTOSAR\_SWS\_COMManager

AUTOSAR\_SWS\_DefaultErrorTracer

AUTOSAR\_SWS\_HWTestManager

AUTOSAR\_SWS\_FunctionInhibitionManager

AUTOSAR\_TR\_InteractionWithBehavioralModels Set to

AUTOSAR\_TR\_InteroperabilityOfAutosarTools Set to

AUTOSAR\_RS\_InteractionWithBehavioralModels Set to

AUTOSAR\_RS\_InteroperabilityOfAutosarTools Set to

AUTOSAR\_SRS\_OS

AUTOSAR\_SWS\_OS

Requirements on Time Service AUTOSAR\_SRS\_TimeService

Specification of Time Service AUTOSAR\_SWS\_TimeService

de

AUTOSAR\_SRS\_FunctionInhibitionManager

AUTOSAR\_TR\_HWTestManagementIntegrationGui

**SWArch**

Timer

shutdown

System

Manager

shutdown

System

**Tools**

Models

Tools

Tracer

Time Interface

**System Services**

Inhibition Manager

Requirements on Debugging, Tracing and Profiling support of

Specification of AUTOSAR Run-

Recommended Methods and Practices for Timing Analysis and Design within the AUTOSAR Development Process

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

Behavioral Models

of AUTOSAR Tools

Interoperability of AUTOSAR

Requirements on Interaction with

Requirements on Interoperability

AUTOSAR Components

AUTOSAR CP Release 4.4.0

**cycle changes**

release

release

obsolete

obsolete

obsolete

obsolete

22 of 39 Document ID 000: AUTOSAR\_TR\_ClassicPlatformReleaseOverview - AUTOSAR confidential -

<span id="page-21-0"></span>**5 Remarks to known technical deficiencies**

**Specification of Diagnostic Event Manager (UID 019, SWS)**

Diagnostic Event Manager is obsolete and shall be ignored.

**Specification of FlexRay ISO Transport Layer (UID 589, SWS)**

layer (FrTp) only covers FlexRay transport protocol specifics. **Specification of FlexRay ISO Transport Layer (UID 589, SWS)**

Interface Layer and a single upper PDU Router module.

**Specification of SOME/IP Transformer (UID 660, SWS)**

o a part is implemented by SWS Service Discovery

o a part is implemented by SWS Socket Adaptor

Appendix B of SWS SOME/IP Transformer

**General Specification of Transformers (UID 658, ASWS)**

General, it is not possible to transform whole PDUs.

**Specification of Large Data COM (UID 655, SWS)**

event based non-cyclic communication.

conversion to the data it transports. Prerequisites for usage of Efficient COM:

**Specification of Crypto Interface (UID 806, SWS)**

the table of contents.

to a specific specification:

The technical deficiencies per specification are – if applicable – mentioned inside the respective specification in a chapter called "Known Limitations" which is located after

There are the following technical deficiencies to be mentioned which are not related

The parameter DemOperationCycleAutostart [ECUC\_Dem\_00805] in SWS

The AUTOSAR architecture defines communication system specific transport protocol layers (FrTp, CanTp, LinTp etc.). Thus, the FlexRay Transport Protocol

The FlexRay Transport Protocol has an interface to a single underlying FlexRay

The Crypto Interface is specifically designed to operate with one or multiple underlying Crypto Drivers. Several Crypto Driver modules covering different HW

processing units or cores are represented by just one generic interface as specified in the Crypto Driver specification. Any software based Crypto Driver shall be implemented as a CDD represented by the same interface above.

The SOME/IP transformer doesn't implement the whole SOME/IP protocol:

o a part is currently not implemented in AUTOSAR. This is documented in

With transformers specified and implemented according to ASWS Transformer

 Efficient COM supports communication of linear opaque byte wise data in a very resource-saving way. It does so by skipping all functionality not required for

o The Signal is of type byte array with either fixed or dynamic length o Transmission mode is either triggered or triggered without repetition

Efficient COM does not apply any changes like for instance endianness

o PDU contains only 1 Signal and no ISignalGroup

23 of 39 Document ID 000: AUTOSAR\_TR\_ClassicPlatformReleaseOverview - AUTOSAR confidential -

o Transmission mode selection is not used

Power State Control APIs are implementable only if the MCAL driver owns the complete underlying HW peripheral i.e. the HW peripheral is not accessed by

There are major changes or major extension on/of specifications which shall be

The Specification of Crypto Interface was enhanced significantly by modifying

 **Specification of Diagnostic Communication Manager (UID 018, SWS)** The Specification of Diagnostic Communication Manager is currently not correctly supporting the two UDS services RequestFileTransfer and UploadDownloadManagement. This shall be corrected in release 4.5.0.

o No update bit is used

o No Rx/Tx Filtering o No Signal Invalidation

other MCAL modules.

the handling of Crypto jobs.

pointed out here:

o No minimum delay time is used o No timeout supervision is used o No byte order conversion is used

**Specification of ADC Driver (UID 010, SWS)**

**Specification of Crypto Interface (UID 806, SWS)**

24 of 39 Document ID 000: AUTOSAR\_TR\_ClassicPlatformReleaseOverview - AUTOSAR confidential -

<span id="page-23-0"></span>**6 Revision history**

Revision 0 of Release 4.4.0. has been released on the 31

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

Initial release

 Added support for Structuring of Measurement and Calibration Added Use-Case description for Upload and download of data Added Use-Case description for Hardware Test Manager

Completion of constraint context by adding tables and class tables

minor corrections / clarifications / editorial changes; For details

referenced by model constraints to this document

Remove SWS\_EcuMfixed in Chapters 4.1 & 7.3.2

please refer to the ChangeDocumentation

The following deliverables had major changes.

ARXML Serialization Rules Editorial changes

**Name Specification history entry**

<span id="page-23-1"></span>**6.1 Release 4.4.0**

Application Design Patterns Catalogue

Exchange Format Requirements

Exchange Format

Overview

Template

Domain

Domain

Domain

Guide

Application Interfaces User

AUTOSAR Feature Model

AUTOSAR Feature Model

Basic Software Module Description Template

Classic Platform Release

Collection of constraints on AUTOSAR M1 models

AUTOSAR standard errors

Explanation of Application Interfaces of Occupant and Pedestrian Safety Systems

Explanation of Application Interfaces of the Body and

Explanation of Application Interfaces of the Chassis

Explanation of Application Interfaces of the HMI, Multimedia and Telematics

Complex Driver design and integration guideline

Description of the

Diagnostic Extract

Comfort Domain

AUTOSAR CP Release 4.4.0

st of October 2017.

Update of figures concerning Skype meeting of Mr. Graf, Mr. Dr.

 Chapter 7 deleted as agreed in WebEx 13.9.2017/ RfC 76437 Chapter 3.5: Note to obsolete inter-faces deleted as agreed with

 Figure 2: Torque Reserve concept with Fast and Slow torque requests: update picture – but no content change Chapter 7: Correction of Correction of wrong Short Name of

Chapter 5.2: Update of figure "Example of signal flow of gear

- Figure 1: Modification of "Torque at engine clutch" to "Torque

- More detailed description of section "Ancillary torque losses". Chapter 6.3.6: Extension of the table by "Special rules for WP-

 Chapter 5.3.4 added: Timing- and Accuracy requirements to the signal "Engine Speed Including Start Stop", necessary for

PtEngTqCrksftMinFast -> PtEngTqCluMinFast

signals during a single upshift or downshift".

at crankshaft reduced by ancillary losses"

Figure 4: Correction of the wrong Short Name

PtEngTqCrksftMinFast => PtEngTqCluMinFast.

Added requirement for classification of security events

Added requirement for errors for module initialization

minor corrections / clarifications / editorial changes; For details

please refer to the ChangeDocumentation

Geiger, W. Bieg, 14.9.2017.

Mr. Graf, 14.9.2017.

TRSM specific signals".

transmission.

Editorial changes

Editorial changes

Editorial Changes

editorial changes

Editorial changes

Editorial changes

 Update Splitable Include ARMQL Refine atp.Status Guide to BSW Distribution Incorporation of concept "MCAL Multicore Distribution"

EcuMFixed removed

Editorial changes

(SRS\_BSW\_00488)

(SRS\_BSW\_00487) Header File Cleanup

Obsolete references removed

Chapter 3.2:

25 of 39 Document ID 000: AUTOSAR\_TR\_ClassicPlatformReleaseOverview - AUTOSAR confidential -

Marked the specification as obsolete

**Name Specification history entry**

Explanation of Application

Powertrain Engine Domain

Interfaces of the

Explanation of Error Handling on Application

Explanation of Interrupt Handling within AUTOSAR

General Requirements on Basic Software Modules

General Requirements on

General Requirements on

General Specification of Basic Software Modules

General Specification on

Integration of Franca IDL Software Component

Interaction with Behavioral

Methodology and

Templates

Transformers

Template

Generic Structure

Guide to Mode Management

Descriptions

Models

SPAL

Level

26 of 39 Document ID 000: AUTOSAR\_TR\_ClassicPlatformReleaseOverview - AUTOSAR confidential -

 Adding Coverage of Key Manager Removed Secure Counter functionality

**Name Specification history entry**

Marked the specification as obsolete

Distribution Editorial changes

Editorial changes

Methodology Removal of references to obsolete requirements Editorial changes

Editorial changes

Editorial changes

Editorial changes

AP concepts

Editorial changes

Editorial changes

Initial release

Editorial changes

Editorial changes

Editorial changes

Editorial changes

Requirements on CAN Added requirements for BusMirroring

 Added Bus Mirroring Added Key Manager Removed LinNm

Adopting LIN Slave Support, LinNm removed

New Concepts: Key Management, 1st draft of MCAL Multicore

minor corrections / clarifications / editorial changes; For details

please refer to the ChangeDocumentation

Removed reference to TR\_SafetyConceptStatusReport

Reworked chapter structure for better readability

LIN specification reference adopted to ISO

Removed half-duplex mode from CanTp

Support for Request/Ack routing

Added chapter 9 including timing tasks and elements

Extended section 1.4 to show interaction of AUTOSAR CP and

 Added description of AUTOSAR CP task states and extended timing parameter table in section 8.1.1.1 and section 8.1.1.2

Interoperability of AUTOSAR Tools

Layered Software Architecture

Modules

Model

Report

Guideline

AUTOSAR

AUTOSAR

the AUTOSAR Development Process

Requirements on AUTOSAR Features

Driver

Mirroring

Test

Stack

Template

Library Calls

List of Basic Software

Macro Encapsulation of

Modeling Guidelines of Basic Software EA UML

Modeling Show Cases

Overview of Functional Safety Measures in

Predefined Names in

Recommended Methods and Practices for Timing Analysis and Design within

Requirements on ADC

Requirements on Basic Software Module Description Template

Requirements on BSW Modules for SAE J1939

Requirements on Bus

Requirements on Core

Requirements on Crypto

Requirements on Communication

Requirements on Diagnostic Extract

NV Data Handling

27 of 39 Document ID 000: AUTOSAR\_TR\_ClassicPlatformReleaseOverview - AUTOSAR confidential -

**Name Specification history entry**

Editorial changes

Editorial changes

Editorial changes

Editorial changes

Editorial changes

Editorial changes

Editorial changes

Editorial Changes

Editorial changes

Editorial changes

Editorial changes

Editorial changes

Editorial changes

Editorial changes

Editorial changes

Editorial changes

used

Marked the specification as obsolete

LIN Slave Support (CONC\_631)

functional modification)

position of I-PDUs inside a Container are dynamic when priority is

 Added [SRS\_Lin\_01593] to make TP timer to connection specific Replaced references to LIN 2.1 by ISO 17987:2016 (with no

Minor corrections / clarifications / editorial changes; For details

please refer to the ChangeDocumentation

Migration of document to standard "Classic Platform"

Introduction of Transport Layer Security - TLS (DRAFT)

please refer to the ChangeDocumentation

minor corrections / clarifications / editorial changes; For details

Requirements on DIO

Requirements on E2E Communication Protection

Requirements on ECU

Requirements on ECU Resource Template

Requirements on Ethernet Support in AUTOSAR

Requirements on Flash

Requirements on Flash

Requirements on Free

Requirements on GPT

Requirements on Function

Running Timer

Inhibition Manager

Requirements on Hardware Test Manager on start up and shutdown

Requirements on I/O Hardware Abstraction

Requirements on ICU

Interaction with Behavioral

Requirements on I-PDU

Requirements on LIN

Requirements on MCU

Requirements on Memory Hardware Abstraction

Requirements on Memory

Requirements on

Requirements on Interoperability of AUTOSAR Tools

Requirements on FlexRay Editorial changes

Requirements on Gateway Editorial changes

Requirements on Libraries Editorial changes

Requirements on EEPROM Driver

Configuration

Driver

Driver

Test

Driver

Driver

Models

Multiplexer

Driver

Layer

Services

28 of 39 Document ID 000: AUTOSAR\_TR\_ClassicPlatformReleaseOverview - AUTOSAR confidential -

tag/length/value encoding

**Name Specification history entry**

EcuMFixed is obsolete

Editorial changes

Editorial changes

Editorial changes

Editorial changes

Editorial changes

Editorial changes

Editorial changes

[SRS\_Rte\_00261]

communication.

Editorial changes

Editorial changes

Editorial changes

Editorial changes

and MAPEM

Editorial changes

Inital release

Incorporation of concept "AUTOSAR Run-Time Interface"

 Added support for RTE Implementation Plug-ins: [SRS\_Rte\_00300] - [SRS\_Rte\_00317]

SOME/IP with tag/length/value encoding (TLV):

Added requirement to handle Dynamic length PDUs

please refer to the Change Documentation.

please refer to the ChangeDocumentation

please refer to the ChangeDocumentation

Added support for Extended Serialization for Data Structures in

Added requirement to send wrong Authentication Information

Minor corrections / clarifications / editorial changes; For details

minor corrections / clarifications / editorial changes; For details

Added requirements RS\_TIMEX\_00022 and RS\_TIMEX\_00023.

Extended Serialization for Data Structures in SOME/IP with

Minor corrections / clarifications / editorial changes; For details

Adding requirements for the C-Roads messages IVIM, SPATEM

Added requirement for definition of optional elements for

Requirements on Mode

Requirements on Module

Requirements on Network

Requirements on OCU

Requirements on Port

Requirements on PWM

Requirements on RAM

Requirements on Runtime

Requirements on Safety

Requirements on Secure Onboard Communication

Requirements on Software Component Template

Requirements on SPI

Standardization Template

Requirements on System

Requirements on Time

Requirements on Timing

Requirements on Vehicle-2-X Communication

Requirements on Tracing and Timing-Analysis support of AUTOSAR

Requirements on TTCAN Editorial changes

Requirements on SW-C and System Modeling

Handler/Driver

Template

Service

Extensions

Requirements on Transformer

Requirements on Watchdog Driver

Requirements

Components

Requirements on

Requirements on Operating System

Management

Management

XCP

Driver

Driver

Driver

Test

Environment

Extensions

Support for optional elements in structured data types

minor corrections / clarifications / editorial changes; For details

minor corrections / clarifications / editorial changes; For details

Minor corrections / clarifications / editorial changes; For details

Improved description of service use cases

Minor corrections

RTE Implementation Plug-Ins

 Changed header file structure Separate buffer for DM35

Changed header file structure

 Changed header file structure Fixed reference to protocol type Harmonized J1939TP\_E\_UNINIT

Header file structure removed

BswMEcuMGoDownHaltPoll) Removed dependency to EcuM-fixed

Addition of 64bit handling requirement

Clarifications of timeouts

Editorial changes

Initial release

 BusMirroring (CONC\_634) Header file cleanup

BusMirroring (CONC\_634)

Header File Cleanup

Fixed API towards DEM

Fixed "SPN support type" bit value

 Harmonized J1939RM\_E\_UNINIT Routing of RQST/RQST2/ACKM

please refer to the ChangeDocumentation

please refer to the ChangeDocumentation

please refer to the ChangeDocumentation

Improved name of J1939Rm\_ComRxIpduCallout

Sequence chart and state diagram updated

BswM\_UserType and Det error codes

Minor modification in API for input parameter passing

Reworked handling of EcuM API for shutdown (e.g.

MCALMulticoreDistribution (CONC\_639) as DRAFT

([SWS\_Can\_00441] and [SWS\_Can\_00442])

please refer to the ChangeDocumentation

Changes to BswM\_NvM\_CurrentJobMode, BswM\_ModeType,

Replaced ChannelId with ShortName for multiple main functions

Minor corrections / clarifications / editorial changes; For details

Remove dummy implementations for Cancel Transmit APIs

Support for optional elements in structured data types

29 of 39 Document ID 000: AUTOSAR\_TR\_ClassicPlatformReleaseOverview - AUTOSAR confidential -

Receive Data Length Check per Pdu

**Name Specification history entry**

Safety Use Case Example Editorial changes

Software Component

Specification and Integration of Hardware Test Management at start

up and shutdown

Data COM

Software

Specification of Large

Specification of RTE

Diagnostic Communication Manager for SAE J1939

Specification of a Request Manager for SAE J1939

Specification of a

Specification of a Transport Layer for SAE

Specification of ADC

Specification of Basic Software Mode Manager

Specification of Bit Handling Routines

Specification of Bus

Specification of CAN

Specification of CAN

Mirroring

Driver

Interface

Specification of AUTOSAR

Run-Time Interface Inital release

J1939

Driver

Template

30 of 39 Document ID 000: AUTOSAR\_TR\_ClassicPlatformReleaseOverview - AUTOSAR confidential -

**Name Specification history entry**

Header File Cleanup

Editorial changes

Minor corrections

Minor corrections

Editorial changes

Editorial changes

Editorial changes

Remove secure counter

Remove secure counter

corrected CS interfaces

 Adapted Specification Small bug fixes

located in crypto driver.

located in crypto driver.

Harmonized Parameter Structures

(Draft)

Specification of Core Test Incorporated changes to support MCALMulticoreDistribution

 Updated buffer handling Removed include file structure

 Removed obsolete elements Fixed documentation structure

Reclassification of some errors

during un-initialized state.

Removed DET reporting behavior for the APIs

please refer to the ChangeDocumentation

Remove relations to EcuMfixed completely

Align return values of interface functions.

Align return values of interface functions.

Introduce "managing" and "managed" ComM channels

Introduction of a new CRC-16 with the polynomial 0x8005

Support source and destination buffers for crypto operations

Support key management operation in asynchronous mode

Support source and destination buffers for crypto operations

Support key management operation in asynchronous mode

Rework of SenderReceiver interface support for DIDs: Atomic

via service InputOutputControlByIdentifier (0x2F)

Rework of SenderReceiver interface support for controlling DIDs

 Support added for input signals for the RequestRoutineResults (0x03) subfunction of the RoutineControl (0x31) service minor corrections / clarifications / editorial changes; For details

Client-Server-Interfaces Csm<Service>\_{Config}

removal of references to ryptoAbstractionLibrary

Incorporation of Concept "Security Extensions"

please refer to the ChangeDocumentation

SenderReceiver interfaces added.

Removed some limitations for Half-duplex

CanTrcv\_MainFunctionDiagnostics and CanTrcv\_MainFunction

minor corrections / clarifications / editorial changes; For details

Specification of CAN Network Management

Specification of CAN Transceiver Driver

Specification of CAN Transport Layer

Specification of COM Based Transformer

Communication Manager

Specification of Compiler

Specification of CRC

Specification of Crypto

Specification of Crypto

Specification of Crypto Service Manager

Specification of Default

Specification of Diagnostic Communication Manager

Specification of Communication

Specification of

Specification of Communication Stack

Types

Abstraction

Routines

Driver

Interface

Error Tracer

Manager

Specification of CAN State

31 of 39 Document ID 000: AUTOSAR\_TR\_ClassicPlatformReleaseOverview - AUTOSAR confidential -

**Name Specification history entry**

Specification of DIO Driver Introduced MaskedWritePort API

Clarified asynchronous API behavior

Support of typed C/S interfaces

 Tracing to RS LogAndTrace Interaction DLT <> DEM removed

DoIP header file clean-up

Minor corrections

Editorial changes

Editorial changes

Editorial changes

Editorial changes

Editorial changes

Modified:

MCAL Multicore Distribution

Timestamp improvements

Asynchronous frame transmission

Error classification has been fixed

Clarified Port Mirroring concepts

Explicite transceiver link control

Introduced timeout for ARL table entries

Support of host controllers with multiple cores

SWS\_EFX\_00253,SWS\_EFX\_00256

Added support for MCALMulticoreDistribution

Updated the range and resolution of requirements

IUMPR denominators are locked at operation cycle start

please refer to the ChangeDocumentation

please refer to the ChangeDocumentation

please refer to the ChangeDocumentation

Introduced postBuildVariantsUsed flag to improve the

Removed EcucSymbolic-NameReferenceDef

configuration of postBuild variants

Removed EcuM fixed version references

Support of host controllers with multiple cores

Multicast MAC address handling in Switches

please refer to the ChangeDocumentation

Added counter synchronization for cascaded switches

Explicite link control in Ethernet transceiver

minor corrections / clarifications / editorial changes; For details

 Updated the functionality to receive vehicle announcements Support to add an increased number of DoIP target addresses

Minor corrections / clarifications / editorial changes; for details

Minor corrections / clarifications / editorial changes; For details

Reworked BswM interface through EcuM\_GoDownHaltPoll

minor corrections / clarifications / editorial changes; For details

SWS\_EFX\_00220,SWS\_EFX\_00223,SWS\_EFX\_00226,SWS\_ EFX\_00229,SWS\_EFX\_00232,SWS\_EFX\_00235,SWS\_EFX\_0 0240,SWS\_EFX\_00243,SWS\_EFX\_00246,SWS\_EFX\_00250,

Specification of Diagnostic

Specification of Diagnostic

Specification of Diagnostic

Specification of ECU

Specification of ECU Resource Template

Specification of ECU State

Specification of EEPROM

Specification of EEPROM

Specification of Ethernet

Specification of Ethernet

Specification of Ethernet

Specification of Ethernet

Specification of Ethernet Transceiver Driver

Specification of Extended Fixed Point Routines

Specification of Fixed Point Interpolation

Specification of Fixed Point Math Routines

Specification of Flash

Routines

Driver

Configuration

Manager

Driver

Driver

Interface

State Manager

Switch Driver

Abstraction

Event Manager

Log and Trace

over IP

32 of 39 Document ID 000: AUTOSAR\_TR\_ClassicPlatformReleaseOverview - AUTOSAR confidential -

Limitations on Container PDU with MDT

please refer to the ChangeDocumentation

**Name Specification history entry**

Fixed typo in sequence diagram

Supports BusMirror concept

 Added bus mirroring support Changed behavior for TxConflict

Enhanced multi core usage (DRAFT)

Introduced Reliable TxConfirmation

Removed CBV configuration

Added new Nm notification call for Synchronization

please refer to the ChangeDocumentation

Renaming of initialization error to FRTRCV\_E\_UNINIT

removed;

Editorial changes

Minor corrections

state

Header File Cleanup

Header File Cleanup

Editorial changes

Editorial changes

Header File Cleanup

Header File Cleanup

Debugging section removed

collection se-mantics Header File Cleanup

Headerfile cleanup

Added:

Modified:

Specification of ICU Driver MCAL Multicore Distribution (Draft)

Removed obsolete elements

FlsTstBlockBgndConfigSet and FlsTstBlockFgndConfigSet

SWS\_FrArTp\_00292 removed as it is covered by BSW General

Resolved inconsistent behavior of BSW modules in un-initialized

Multiple function instance updated to use shortname instead of Ids

Minor corrections / clarifications / editorial changes; for details

Incorporation of concept 639 MCALMulticoreDistribution (Draft)

o Added description for Mfl\_Pow\_f32 function

o Updated name of parameter dT\_f32 in the

SWS\_Mfl\_00301 & SWS\_Mfl\_00303

corrections regarding Dem and Fim interaction during start-up

Incorporation of concept MCAL Multicore Distribution (Draft)

Introduce priority for Tx ContainedI-Pdus with LastIsBest

minor corrections / clarifications / editorial changes; For details

requirements SWS\_Mfl\_00045, SWS\_Mfl\_00047,

FlsTstEcucPartitionRef configuration parameter added

Specification of Flash EEPROM Emulation

Specification of Flash Test

Specification of FlexRay AUTOSAR Transport

Specification of FlexRay

Specification of FlexRay

Specification of FlexRay ISO Transport Layer

Specification of FlexRay Network Management

Specification of FlexRay

Specification of FlexRay Transceiver Driver

Specification of Floating Point Interpolation

Specification of Floating Point Math Routines

Specification of Function Inhibition Manager

Specification of Hardware Test Manager on start up

Specification of GPT

State Manager

Routines

Driver

and shutdown

Multiplexer

Specification of I/O Hardware Abstraction

Specification of I-PDU

Specification of Key

Manager Initial release

Layer

Driver

Interface

33 of 39 Document ID 000: AUTOSAR\_TR\_ClassicPlatformReleaseOverview - AUTOSAR confidential -

**Name Specification history entry**

LIN Slave support (CONC\_634)

functional modification)

functional modification) LIN Slave Support (CONC\_631)

Marked the specification as obsolete

LIN Slave support (CONC\_631)

Debugging support was removed

Clarify handling of configuration data

Corrected reentrancy of E2EXf interfaces.

Update XCP on CAN version to support CAN FD

Header file cleanup

Header file cleanup

Editorial changes

Editorial changes

profiles 2 and 22

END-CHECK:TRUE.

 Changed header file structure Harmonized J1939NM\_E\_UNINIT

Removed obsolete elements

Header File Cleanup

Removed LinNM from the architecture

 Removed NvM\_GetActiveService API Remove EcuMfixed completely

Changed single and multi block callbacks

please refer to the ChangeDocumentation

MCALMulticoreDistribution (CONC\_639) as DRAFT

please refer to the ChangeDocumentation

ChannelId with LinIfChannel.ShortName

please refer to the ChangeDocumentation

Replaced references to Lin 2.1 by ISO 17987:2016

please refer to the ChangeDocumentation

Support splitting of modules in allocatable memory parts

details please refer to the Change Documentation

 Fix routine prototypes to correctly list optional parameters. correction applicable configuration parameter for datalength for

Introduced support for Multicore distribution

Changed TP Timers to channel specific

Replace references to LIN 2.1 by ISO 17987:2016 (with no

Minor corrections / clarifications / editorial changes; For details

Removed dummy APIs (LinIf\_CancelTransmit etc.) and replaced

Replaced references to LIN 2.1 by ISO 17987:2016 (with no

Minor corrections / clarifications / editorial changes; For details

Minor corrections / clarifications / editorial changes; For details

Additional minor corrections / clarifications / editorial changes; For

Clarification of behavior and return value for DISABLE-END-TO-

minor corrections / clarifications / editorial changes; For details

Specification of LIN Driver

Specification of LIN

Specification of LIN Network Management

Specification of LIN Transceiver Driver

Specification of MCU

Specification of Memory Abstraction Interface

Specification of Memory

Specification of Module E2E Transformer

Specification of Module

Specification of Network Management for SAE

Specification of Network Management Interface

Specification of NVRAM

Specification of LIN State

Interface

Manager

Driver

Mapping

XCP

J1939

Manager

OcuGroup removed (ECUC\_Ocu\_00161, ECUC\_Ocu\_00162,

SWS\_Ocu\_CONSTR\_00001, SWS\_Ocu\_CONSTR\_00002)

 Remove dummy implementations for CancelTransmit APIs minor corrections / clarifications / editorial changes; For details

please refer to the ChangeDocumentation

MCALMulticoreDistribution (CONC\_639) as DRAFT

Added option to send wrong Authentication Information

 Introduction of Transport Layer Security - TLS (DRAFT) minor corrections / clarifications / editorial changes

 Checking for length of received dynamic length strings Extended Serialization for Data Structures in SOME/IP with

please refer to the ChangeDocumentation

Header File Cleanup (no impact on behavior)

detection capabilities in annex A.

Minor corrections / clarifications / editorial changes; For details

Minor corrections / clarifications / editorial changes; For details

Added clarification regarding assumptions on failure modes and

Fixed inconsistent definition of length in E2E header for P04, P05,

Additional minor corrections / clarifications / editorial changes; For

Clarification of parameters CounterOffset and CRCOffset in

Modifications to enhance the precision of Global Time

details please refer to the ChangeDocumentation

Introduction of Transport Layer Security - TLS (DRAFT)

minor corrections / clarifications / editorial changes

Minor corrections; For details please refer to the

Provide failed verification status to application.

please refer to the Change Documentation.

34 of 39 Document ID 000: AUTOSAR\_TR\_ClassicPlatformReleaseOverview - AUTOSAR confidential -

**Name Specification history entry**

ECUC\_Ocu\_00163) Updated Header File Structure Multicore feature (SWS\_Ocu\_00170,

 New asynchronous services ARTI support (DRAFT)

Editorial changes / clarifications

Removal of obsolete elements

 Editorial changes. Clarifications.

Editorial changes

Minor bugfixes

Editorial changes

and P06

E2E\_P01ConfigType

ARP timing improvements

Synchronization

Header File Cleanup

ChangeDocumentation

Handle Dynamic length PDUs

 Retry subscription feature added Load Balancing Option added

tag/length/value encoding

Specification of Port Driver MCAL Multicore Distribution (Draft)

Specification of OCU

Specification of PDU

Specification of Platform

Specification of PWM

Specification of RAM Test

Specification of Secure Onboard Communication

Specification of Service

Specification of Socket

Specification of SOME/IP

Specification of Standard

Specification of SW-C

Communication Protection

Synchronized Time-Base

Specification of TCP/IP

Specification of SPI Handler/Driver

Discovery

Adaptor

Types

Library

Manager

Stack

End-to-End

Specification of

Transformer

Specification of Operating

Driver

System

Router

Types

Driver

35 of 39 Document ID 000: AUTOSAR\_TR\_ClassicPlatformReleaseOverview - AUTOSAR confidential -

**Name Specification history entry**

Header File Cleanup

Synchronization

Synchronization

Synchronization

Header File Cleanup

Header File Cleanup

 Header file cleanup Minor corrections

Editorial changes

Editorial changes

Editorial changes

Header file clean-up

 Header File Cleanup Editorial changes

Header File Cleanup

Editorial changes

 Minor corrections Editorial changes

Editorial change

EcuPartition vs. OSApplication

 Added IVIM support Added SPATEM support Added MAPEM support

MCAL Multicore Distribution

Modifications to enhance the precision of Global Time

details please refer to the ChangeDocumentation

Modifications to enhance the precision of Global Time

details please refer to the Change Documentation

Inconsistent behavior of BSW modules in un-initialized state

Modifications to enhance precision of Global Time

Split into FO Protocol Spec and CP SWS.

 Added support for Logical Execution Time Added element SynchronizationPointConstraint Removed constraint [constr\_4535] from specification.

Added element BswCompositionTiming

 Corrections on init and configuration Update to ETSI EN 302 636-5-1 V2.1.1

 Update ETSI EN 302 636-4-1 v1.3.1 Corrections on init and configuration Corrections in Tx and Rx flows

Fixed position and time parameter names

Added ECUC\_Wdg\_00353: WdgEcucPartitionRef

please refer to the ChangeDocumentation

Basic Software Multicore Distribution (DRAFT)

Basic Software Multicore Distribution (DRAFT)

minor corrections / clarifications / editorial changes; For details

Additional minor corrections / clarifications / editorial changes; For

Additional minor corrections / clarifications / editorial changes; For

Specification of Time

Specification of Time Synchronization over CAN

Specification of Time Synchronization over

Specification of Time Synchronization over

Specification of Timing

Specification of TTCAN

Specification of TTCAN

Specification of Vehicle-2-

Specification of Vehicle-2-

Specification of Vehicle-2-

Specification of Vehicle-2-

Specification of Watchdog

Specification of Watchdog

Specification of Watchdog

Specification of Wireless

Specification of Wireless Ethernet Transceiver

Specification on SOME/IP

Specifications of Safety

Specification of UDP Network Management

X Basic Transport

X Geo Networking

X Management

Driver

Interface

Manager

Driver

Extensions

Ethernet Driver

Transport Protocol

X Facilities

Service

Ethernet

FlexRay

Extensions

Driver

Interface

36 of 39 Document ID 000: AUTOSAR\_TR\_ClassicPlatformReleaseOverview - AUTOSAR confidential -

**Name Specification history entry**

 uptraces wrt. life cycles include ARMQL relevant parts harmonize Blueprint parts

Editorial changes

Editorial changes

 Editorial changes Virtual Functional Bus Add product abbreviations e.g. CP in page header

Editorial changes

Multi dimensional ValueBlock

 Added support for BusMirorring Reworked the modeling of LinSlaves

Include Physical Dimensions and Units

Introduced Crypto Infrastructure for SecuredIPdu

please refer to the ChangeDocumentation

Removed Crypto Abstraction Library references

Removed references to EcuMfixed

Minor corrections / clarifications / editorial changes; For details

Standardization Template

Supplementary material of general blueprints for

AUTOSAR

SW-C and System Modeling Guide

System Template

Unique Names for Documentation, Measurement and

Utilization of Crypto

Services

Rules

Calibration: Modeling and Naming Aspects including Automatic Generation

XML Schema Production

37 of 39 Document ID 000: AUTOSAR\_TR\_ClassicPlatformReleaseOverview - AUTOSAR confidential -

As far as not explained in this chapter, a collection of AUTOSAR definitions is

AUTOSAR applies a two-digit numbering scheme Rx.y to identify Releases. Its primary purpose is to identify a Release as a major (upgrade, can contain nonbackward-compatible extensions) or as a minor (update, backward compatible extensions) Release. Referring to previous Releases (e.g. R2.0), incrementing the first digit "x" does identify a Release as major, whereas incrementing "y" will mark a

The Revision Number was first time introduced with Release 2.1 and extends the Release Numbering scheme as explained in section [7.1.1.](#page-36-2) Combined with the

1) Precisely identify the actual content (set of specifications) of a given

2) As depicted in every specification, precisely identify a given specification (with its unique name and three-digit version ID) as being part of the

Item 1) addresses the fact that the set of specifications comprising a Release (in the meaning of a baseline) is rarely established once at a certain point in time ("Big Bang"), but rather evolves and/or varies over a certain timeframe. The maximum duration, which is limited by the timeframe, a Release is declared as "valid"

Hence with Item 1), a major prerequisite will be put in place to enable the Standard Maintenance as planned by the AUTOSAR Partnership. In general, the primary objective is to avoid the provision of an additional – previously not planned – Release in case only one or a few specifications were to be modified as part of the Standard Maintenance. Conversely, without the application of a Revision Number, if the AUTOSAR partnership wants to avoid the provision of (an) additional intermediate Release(s), one would have to defer the introduction of any changes until the next planned Release – even in case of changes urgently needed by the applicants of the

Item 2) is complementary to Item 1) in that for every specification a unique identifier is provided upon which Revision a) a specification was either 1st time added to/removed from a Release or b) a specification was modified as being part of one and the same Release, as long the latter is valid and therefore subject to Standard

<span id="page-36-0"></span>**7 Appendix**

<span id="page-36-1"></span>**7.1 Definitions**

<span id="page-36-2"></span>**7.1.1 Release number**

<span id="page-36-3"></span>**7.1.2 Revision number**

Release.

Release.

AUTOSAR Standard.

Maintenance.

Release as only minor by nature.

Release Number, the Revision Number shall:

by the AUTOSAR Partnership (see section [7.1.3\)](#page-37-0).

provided in [3\).](#page-3-1)

38 of 39 Document ID 000: AUTOSAR\_TR\_ClassicPlatformReleaseOverview - AUTOSAR confidential -

Hence with item 2), the combination of Release and Revision Number in a specification can be interpreted either as a) "specification was (1st time) added to the Release x.y Rev n" or b) as "specification was modified as part of Release x.y

Conversely, the Revision number will only change for specifications subject to addition or modification of a valid Release (baseline). After their 1st time addition to the Release (baseline), it will not change for specifications which are not modified.

In the light of the above provided background, as an additional remark, the Revision Number will only be applied for each specification's Release version, i.e. it will not be

1. Development: Between start of life cycle and the initial release (e.g. R4.0.1) 2. Evolution: Following the initial release with zero, one or several minor releases

3. Maintenance: No new contents is added to a major release but only maintenance of the existing content with zero, one or several revisions (e.g.

4. Issue Notice: No more revisions but zero, one or several issue notices, i.e.

**Valid**: This indicates that the related entity is a valid part of the document. This

 **Draft:** This indicates that the related entity is newly introduced but still experimental. This information is published but is subject to change without

**Obsolete:** This indicates that the related entity is obsolete and will be removed

**The life cycle state of a requirement** is found in the attribute "type". The states are

**The life cycle state of a specification item** is found after the specification item ID

Each major release goes through four consecutive steps within its lifecycle:

updates of the list of known issues until end of life cycle.

If there is no life cycle state information stated then the state is Valid.

<span id="page-37-1"></span>**7.1.4 Specification item and requirement life cycle states**

Rev m", with m > n.

applied to working versions.

R3.2.2) is provided

is the default.

in the next release.

<span id="page-37-0"></span>**7.1.3 Release life cycle of a major release**

and/or revisions (e.g. R4.0.2, R4.1.1)

surrounded by curly brackets. The states are:

backward compatibility guarantee.

the same as the specification item states.

39 of 39 Document ID 000: AUTOSAR\_TR\_ClassicPlatformReleaseOverview - AUTOSAR confidential -

<span id="page-38-0"></span>**7.1.5 History information in AUTOSAR**

The following diagram shows where which changes are documented.