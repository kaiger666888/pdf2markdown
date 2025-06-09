• Removed all HandleId configuration

• Improve the structure of the 'error

• Changed Document Status from Final to

• Update XCP on CAN version to support

parameters

sections'

published

CAN FD

• Editorial changes

XcpChannel

5

1 of 70 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

• Update development errors

• Adapt XCP with CAN return types

• Add new configuration container

• Editorial changes

• No content changes

• No content changes

**Document Title** Specification of Module XCP

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R23-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 412

• Harmonize descriptions of identical API

• Debugging support marked as obsolete

XcpEventChannelTriggeredDaqListRef

• Remove limitation "Flash Programming for ECU development purposes"

• Editorial correction for faulty references

SWS\_Xcp\_00841, SWS\_Xcp\_00844

• Changed Xcp\_RxIndication argument from PduInfoType \* to const PduInfoType

• Removed chapter(s) on change

• Reclassify XCP\_E\_INIT\_FAILED from class production error to development

• Removal of unused artifacts and

• Modifications in some parameters multiplicity of XcpDaqlist container

4

• Editorial changes

obsolete elements

• Editorial changes

• Editorial changes

• Minor corrections

links

\*

5

2 of 70 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

• Minor corrections

• Editorial changes

documentation

• Changed the multiplicity of

• Minor editorial correction for

functions

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

Administration

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2014-03-31 4.1.3

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

• Added parameters for Event Channel

• Added possibility to calculate memory consumption for ODT (DAQ & STIM)

• Restructuring configuration parameters

• Add chapter 7.8 (Version check), RTE

• Remove InstanceID and known limitation

and Timestamp configuration

for static & dynamic ODT

transmission capabilities

limitation, OS Counter Ref

(OS)

Administration • Initial Release

3 of 70 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

• Added support for deactivation of

4

Administration

Administration

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

4 of 70 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-7-0) 8

[2 Acronyms and Abbreviations](#page-8-0) 9

[3 Related documentation](#page-9-0) 10

[4 Constraints and assumptions](#page-10-0) 11

[5 Dependencies to other modules](#page-11-0) 12

[6 Requirements Tracing](#page-13-0) 14

[7 Functional specification](#page-16-0) 17

[8 API specification](#page-22-0) 23

5 of 70 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

[8.1 Imported types](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [8.2 Type definitions](#page-22-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [8.2.1 Xcp\\_ConfigType](#page-22-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [8.2.2 Xcp\\_Transmission Mode Type](#page-23-0) . . . . . . . . . . . . . . . . . . 24

[7.1 XCP on CAN](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.2 XCP on FlexRay](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.3 XCP on Ethernet](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.4 General Requirements](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.5 Error Classification](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.5.1 Development Errors](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.5.2 Runtime Errors](#page-20-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.5.3 Transient Faults](#page-20-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.5.4 Production Errors](#page-20-4) . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.5.5 Extended Production Errors](#page-20-5) . . . . . . . . . . . . . . . . . . . . 21 [7.6 Version checking](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.7 Security Events](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22

[3.1 Input documents & related standards and norms](#page-9-1) . . . . . . . . . . . . . 10 [3.2 Related specification](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10

[4.1 Limitations](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [4.2 Applicability to car domains](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . . 11

[5.1 AUTOSAR RTE \(BSW Scheduler\)](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . 12 [5.2 AUTOSAR FlexRay Interface](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . 12 [5.3 AUTOSAR CAN Interface](#page-11-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [5.4 AUTOSAR SocketAdaptor](#page-11-4) . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [5.5 AUTOSAR RTE](#page-11-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [5.6 AUTOSAR OS](#page-11-6) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [5.7 AUTOSAR Diagnostic Event Manager](#page-12-0) . . . . . . . . . . . . . . . . . . . 13 [5.8 AUTOSAR Default Error Tracer](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . 13 [5.9 File structure](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [5.9.1 Code file structure](#page-12-3) . . . . . . . . . . . . . . . . . . . . . . . . . 13

**Contents**

[8.3 Function definitions](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [8.3.1 Xcp\\_Init](#page-23-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [8.3.2 Xcp\\_GetVersionInfo](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . 25 [8.3.3 Xcp\\_SetTransmissionMode](#page-24-1) . . . . . . . . . . . . . . . . . . . . 25 [8.4 Callback notifications](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [8.4.1 Xcp\\_<Lo>RxIndication](#page-25-1) . . . . . . . . . . . . . . . . . . . . . . 26 [8.4.2 Xcp\\_<Lo>TxConfirmation](#page-26-0) . . . . . . . . . . . . . . . . . . . . . 27 [8.4.3 Xcp\\_<Lo>TriggerTransmit](#page-27-0) . . . . . . . . . . . . . . . . . . . . . 28 [8.5 Scheduled functions](#page-27-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [8.5.1 Xcp\\_MainFunction](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . . . 29 [8.6 Expected interfaces](#page-28-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [8.6.1 Mandatory interfaces](#page-28-2) . . . . . . . . . . . . . . . . . . . . . . . 29 [8.6.2 Optional interfaces](#page-28-3) . . . . . . . . . . . . . . . . . . . . . . . . . 29 [8.6.3 Configurable interfaces](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . 30

[9 Sequence diagrams](#page-30-0) 31

[10 Configuration specification](#page-33-0) 34

[A Not applicable requirements](#page-63-0) 64

6 of 70 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

[10.1 How to read this chapter](#page-33-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [10.2 Containers and configuration parameters](#page-33-2) . . . . . . . . . . . . . . . . . . 34 [10.2.1 Xcp](#page-33-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [10.2.2 XcpGeneral](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 35 [10.2.3 XcpConfig](#page-43-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 44 [10.2.4 XcpDaqList](#page-44-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 45 [10.2.5 XcpDto](#page-45-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 46 [10.2.6 XcpOdt](#page-46-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 47 [10.2.7 XcpOdtEntry](#page-47-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 48 [10.2.8 XcpEventChannel](#page-50-0) . . . . . . . . . . . . . . . . . . . . . . . . . 51 [10.2.9 XcpPdu](#page-55-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 56 [10.2.10 XcpRxPdu](#page-55-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 56 [10.2.11 XcpTxPdu](#page-56-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 57 [10.2.12 XcpCommunicationChannel](#page-57-0) . . . . . . . . . . . . . . . . . . . 58 [10.2.13 XcpPageSwitching](#page-59-0) . . . . . . . . . . . . . . . . . . . . . . . . . 60 [10.2.14 XcpSegment](#page-60-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 61 [10.2.15 XcpPage](#page-61-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 62 [10.3 Published Information](#page-62-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 63

[9.1 XCP on FlexRay](#page-30-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [9.1.1 Xcp on FlexRay Transmit](#page-30-2) . . . . . . . . . . . . . . . . . . . . . 31 [9.1.2 Xcp on FlexRay Receive Indication](#page-30-3) . . . . . . . . . . . . . . . 31 [9.2 XCP on CAN](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [9.2.1 Xcp on CAN Transmit](#page-31-1) . . . . . . . . . . . . . . . . . . . . . . . 32 [9.2.2 Xcp on CAN Transmit Confirmation](#page-31-2) . . . . . . . . . . . . . . . 32 [9.2.3 Xcp on CAN Receive Indication](#page-32-0) . . . . . . . . . . . . . . . . . 33 [9.3 XCP on Ethernet](#page-32-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [9.3.1 Xcp on Ethernet Receive Indication](#page-32-2) . . . . . . . . . . . . . . . 33

[B Change history of AUTOSAR traceable items](#page-64-0) 65

[lease R22-11](#page-64-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 65 [B.1.1 Added Specification Items in R22-11](#page-64-2) . . . . . . . . . . . . . . . 65 [B.1.2 Changed Specification Items in R22-11](#page-66-0) . . . . . . . . . . . . . 67 [B.1.3 Deleted Specification Items in R22-11](#page-66-1) . . . . . . . . . . . . . . 67

[lease R23-11](#page-67-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 68 [B.2.1 Added Specification Items in R23-11](#page-67-1) . . . . . . . . . . . . . . . 68 [B.2.2 Changed Specification Items in R23-11](#page-69-0) . . . . . . . . . . . . . 70 [B.2.3 Deleted Specification Items in R23-11](#page-69-1) . . . . . . . . . . . . . . 70

[B.1 Traceable item history of this document according to AUTOSAR Re-](#page-64-1)

[B.2 Traceable item history of this document according to AUTOSAR Re-](#page-67-0)

7 of 70 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

<span id="page-7-0"></span>**1 Introduction and functional overview**

(device), which provides the following basic features:

• Synchronous data acquisition (measurement)

• Online memory calibration (read / write access)

• Calibration data page initialization and switching

• Various communications busses are supported

XCP was designed according to the following principles:

• Synchronous data stimulation (for rapid prototyping)

• Flash Programming for ECU development purposes

• Every feature is optional and the access can be restricted

• Minimal Slave resource consumption (RAM, ROM, runtime)

Basic Software module XCP

• Efficient communication

• Simple Slave implementation

This specification specifies the functionality, API and the configuration of the AUTOSAR

XCP is a protocol description (ASAM standard) between a master (tool) and a slave

8 of 70 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

<span id="page-8-0"></span>**2 Acronyms and Abbreviations**

AUTOSAR AUTomotive Open System ARchitecture A2L File Extension for an ASAM 2MC Language File

DAQ Data AcQuisition, Data AcQuisition Packet

MCD Measurement Calibration and Diagnostics MISRA Motor Industry Software Reliability Association

SRS Software Requirements Specification

TCP/IP Transfer Control Protocol / Internet Protocol

UDP/IP User Datagram Protocol / Internet Protocol

DET Default Error Tracer (AUTOSAR BSW module)

**Table 2.1: Acronyms used in the scope of this Document**

9 of 70 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

not included in the [\[1,](#page-9-3) AUTOSAR glossary].

**Acronym: Description:**

BSW Basic Software

CanIf CAN Interface

CAN Controller Area Network

CTO Command Transfer Object

DTO Data Transfer Object ECU Electronic Control Unit FrIf FlexRay Interface LPDU Data Link Layer PDU

ODT Object Descriptor Table PDU Protocol Data Unit RAM Random Access Memory ROM Read Only Memory SchM Schedule Manager SVN Subversion

STIM Data Stimulation packet

SWS Software Specification

URL Uniform Resource Locator XCP Universal Calibration Protocol XML Extensible Markup Language ISR Interrupt Service Routine

SW Software

TS Time Stamp

The glossary below includes acronyms and abbreviations relevant to the XCP that are

ASAM Association for Standardization of Automation and Measuring Systems

<span id="page-9-0"></span>**3 Related documentation**

AUTOSAR\_FO\_TR\_Glossary

Part1-Overview - Version 1.1

<span id="page-9-7"></span>[5] Requirements on Module XCP AUTOSAR\_CP\_SRS\_XCP

<span id="page-9-9"></span>[7] Specification of CAN Interface

<span id="page-9-11"></span>[9] Specification of FlexRay Interface

<http://www.asam.net>

<http://www.asam.net>

<http://www.asam.net>

<http://www.asam.net>

<span id="page-9-13"></span>[11] Specification of Socket Adaptor

<span id="page-9-2"></span>**3.2 Related specification**

General], which is also valid for XCP.

quired specification for XCP.

AUTOSAR\_CP\_SWS\_BSWGeneral

AUTOSAR\_CP\_SRS\_BSWGeneral

AUTOSAR\_CP\_SWS\_CANInterface

AUTOSAR\_CP\_SWS\_FlexRayInterface

AUTOSAR\_CP\_SWS\_SocketAdaptor

<span id="page-9-4"></span>[2] General Specification of Basic Software Modules

<span id="page-9-6"></span>[4] General Requirements on Basic Software Modules

Transport-Layer-Specification\_XCPonCAN - Version 1.2

Transport-Layer-Specification\_XCPonFlexRay-Version 1.1

<span id="page-9-3"></span>[1] Glossary

<span id="page-9-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-9-5"></span>[3] ASAM XCP - The Universal Measurement and Calibration Protocol:ASAM\_XCP\_

<span id="page-9-8"></span>[6] ASAM XCP - Transport Layer Specification XCP on CAN:ASAM\_XCP\_Part3

<span id="page-9-10"></span>[8] ASAM XCP - Transport Layer Specification XCP on FlexRay:ASAM\_XCP\_Part3-

<span id="page-9-12"></span>[10] ASAM XCP - Transport Layer Specification XCP on Ethernet:ASAM\_XCP\_Part3- Transport-Layer-Specification\_XCPonEthernet (TCP\_IP&UDP\_IP) - Version 1.1

AUTOSAR provides a General Specification on Basic Software modules [\[2,](#page-9-4) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

10 of 70 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

<span id="page-10-0"></span>**4 Constraints and assumptions**

The following XCP features are currently out of scope:

fication is not part of the AUTOSAR XCP module

For the communications bus LIN, no ASAM XCP is specified.

<span id="page-10-2"></span>**4.2 Applicability to car domains**

• The SET\_DAQ\_ID command according to the XCP CAN Transport Layer Speci-

• Currently, the AUTOSAR RTE does not offer APIs for direct communication with

• For further details concerning the supported feature set, please refer to [\[3\]](#page-9-5)

11 of 70 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

• NAX is only configurable through the ASAM configuration file A2L.

<span id="page-10-1"></span>**4.1 Limitations**

XCP

Please note:

n/a

<span id="page-11-0"></span>**5 Dependencies to other modules**

<span id="page-11-1"></span>**5.1 AUTOSAR RTE (BSW Scheduler)**

<span id="page-11-2"></span>**5.2 AUTOSAR FlexRay Interface**

<span id="page-11-3"></span>**5.3 AUTOSAR CAN Interface**

<span id="page-11-4"></span>**5.4 AUTOSAR SocketAdaptor**

<span id="page-11-5"></span>**5.5 AUTOSAR RTE**

<span id="page-11-6"></span>**5.6 AUTOSAR OS**

is used.

use the double pointered method

cyclic processes of the Xcp.

This section describes the relations to other modules and files within the AUTOSAR basic software architecture. It contains brief descriptions of configuration information

The BSW Scheduler calls the main functions of the Xcp, which are necessary for the

The FlexRay Interface is used to transmit and receive XCP PDUs via FlexRay.

The CAN Interface is used to transmit and receive XCP PDUs via CAN.

The SocketAdaptor is used to transmit and receive XCP PDUs via Ethernet.

The RTE is used for copying calibration parameters from ROM/FLASH to RAM and to

In order to be able to use the time stamped feature of XCP, an AUTOSAR OS Counter

12 of 70 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

and services, which are required by the XCP module from other modules.

<span id="page-12-0"></span>**5.7 AUTOSAR Diagnostic Event Manager**

• Xcp.c - general source code file of the module XCP

• Xcp\_Cfg.c - for pre-compile time configurable parameters

• Xcp\_PBcfg.c - for post build time configurable parameters.

c*[\(SRS\\_BSW\\_00419,](#page-14-0) [SRS\\_BSW\\_00383,](#page-13-1) [SRS\\_BSW\\_00346,](#page-13-2) [SRS\\_BSW\\_00380\)](#page-13-3)*

These files shall contain all link time and post-build time configurable parameters.

13 of 70 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

• Xcp\_Lcfg.c - for link time configurable parameters and

<span id="page-12-1"></span>**5.8 AUTOSAR Default Error Tracer**

Diagnostic Event Manager.

hook of the Default Error Tracer.

<span id="page-12-2"></span>**5.9 File structure**

<span id="page-12-3"></span>**5.9.1 Code file structure**

include the following files named:

In order to be able to report production errors, the XCP has to have access to the

In order to be able to report default errors, the XCP has to have access to the error

<span id="page-12-4"></span>**[SWS\_Xcp\_00501]** dThe code file structure shall not be defined within this specification completely. At this point it shall be pointed out that the code-file structure shall

<span id="page-13-0"></span>**6 Requirements Tracing**

<span id="page-13-13"></span>**[SRS\_BSW\_00003]** All software modules shall provide

<span id="page-13-8"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall be

function

<span id="page-13-16"></span>**[SRS\_BSW\_00159]** All modules of the AUTOSAR Basic

<span id="page-13-17"></span>**[SRS\_BSW\_00167]** All AUTOSAR Basic Software

<span id="page-13-14"></span>**[SRS\_BSW\_00318]** Each AUTOSAR Basic Software

<span id="page-13-4"></span>**[SRS\_BSW\_00344]** BSW Modules shall support link-time configuration

<span id="page-13-6"></span>**[SRS\_BSW\_00345]** BSW Modules shall support

<span id="page-13-2"></span>**[SRS\_BSW\_00346]** All AUTOSAR Basic Software

<span id="page-13-9"></span>**[SRS\_BSW\_00358]** The return type of init() functions

<span id="page-13-15"></span>**[SRS\_BSW\_00373]** The main processing function of each

convention

identification

separate c-files

description

post-build configuration

<span id="page-13-10"></span>**[SRS\_BSW\_00402]** Each module shall provide version information

<span id="page-13-12"></span>**[SRS\_BSW\_00379]** All software modules shall provide a

file.

<span id="page-13-3"></span>**[SRS\_BSW\_00380]** Configuration parameters being

<span id="page-13-1"></span>**[SRS\_BSW\_00383]** The Basic Software Module

<span id="page-13-5"></span>**[SRS\_BSW\_00404]** BSW Modules shall support

<span id="page-13-11"></span>**[SRS\_BSW\_00374]** All Basic Software Modules shall

configuration

plausibility checks

The following tables reference the requirements specified in [\[4\]](#page-9-6) and [\[5\]](#page-9-7) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific

[\[SWS\\_Xcp\\_00807\]](#page-24-2)

[\[SWS\\_Xcp\\_00803\]](#page-23-3)

[\[SWS\\_Xcp\\_00102\]](#page-33-4)

[\[SWS\\_Xcp\\_00105\]](#page-33-7)

[\[SWS\\_Xcp\\_00807\]](#page-24-2)

[\[SWS\\_Xcp\\_00741\]](#page-19-2)

[\[SWS\\_Xcp\\_00742\]](#page-20-7)

[\[SWS\\_Xcp\\_00501\]](#page-12-4)

[\[SWS\\_Xcp\\_00803\]](#page-23-3)

[\[SWS\\_Xcp\\_00823\]](#page-28-4)

[\[SWS\\_Xcp\\_00807\]](#page-24-2)

[\[SWS\\_Xcp\\_00807\]](#page-24-2)

[\[SWS\\_Xcp\\_00501\]](#page-12-4)

[\[SWS\\_Xcp\\_00501\]](#page-12-4)

[\[SWS\\_Xcp\\_00807\]](#page-24-2)

[\[SWS\\_Xcp\\_00742\]](#page-20-7)

5

14 of 70 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

[\[SWS\\_Xcp\\_00103\]](#page-33-5) [\[SWS\\_Xcp\\_00104\]](#page-33-6)

requirement this means that this requirement is not fulfilled by this document.

**Requirement Description Satisfied by**

able to initialize variables and hardware in a separate initialization

version and identification information

Software shall support a tool based

Modules shall provide configuration rules and constraints to enable

Module file shall provide version numbers in the header file

<span id="page-13-7"></span>**[SRS\_BSW\_00327]** Error values naming convention [\[SWS\\_Xcp\\_00763\]](#page-20-6)

Modules shall provide at least a basic

implemented by AUTOSAR Basic Software Modules shall be void

AUTOSAR Basic Software Module shall be named according the defined

provide a readable module vendor

module identifier in the header file and in the module XML description

stored in memory shall be placed into

specifications shall specify which other configuration files from other modules they use at least in the

pre-compile configuration

set of module files

4

[\[SWS\\_Xcp\\_00803\]](#page-23-3)

[\[SWS\\_Xcp\\_00807\]](#page-24-2)

[\[SWS\\_Xcp\\_00807\]](#page-24-2)

[\[SWS\\_Xcp\\_00803\]](#page-23-3)

[\[SWS\\_Xcp\\_00501\]](#page-12-4)

[\[SWS\\_Xcp\\_00823\]](#page-28-4)

[\[SWS\\_Xcp\\_00823\]](#page-28-4)

[\[SWS\\_Xcp\\_00701\]](#page-16-1)

[\[SWS\\_Xcp\\_00702\]](#page-16-2)

[\[SWS\\_Xcp\\_00703\]](#page-16-3)

[\[SWS\\_Xcp\\_00853\]](#page-17-4)

[\[SWS\\_Xcp\\_00705\]](#page-16-4)

[\[SWS\\_Xcp\\_00707\]](#page-16-5)

[\[SWS\\_Xcp\\_00710\]](#page-19-5)

[\[SWS\\_Xcp\\_00706\]](#page-16-6)

[\[SWS\\_Xcp\\_00709\]](#page-17-5)

[\[SWS\\_Xcp\\_00712\]](#page-17-1) [\[SWS\\_Xcp\\_00714\]](#page-17-2) [\[SWS\\_Xcp\\_00720\]](#page-18-1) [\[SWS\\_Xcp\\_00734\]](#page-19-3)

**Requirement Description Satisfied by**

function to read out the version information of a dedicated module

Modules shall apply a naming rule for enabling/disabling the existence of

configuration structure as single

parameter is implemented as const it should be placed into a separate

functions shall not be allowed to enter

allowed to be called from task bodies provided by the BSW Scheduler

located above the bus interfaces /

be identified by unique PDU-IDs

<span id="page-14-11"></span><span id="page-14-10"></span>**[SRS\_Xcp\_29005]** XCP on CAN shall be supported [\[SWS\\_Xcp\\_00713\]](#page-17-3) **[SRS\_Xcp\_29006]** XCP on FlexRay shall be supported [\[SWS\\_Xcp\\_00719\]](#page-18-2) **[SRS\_Xcp\_29007]** XCP on Ethernet shall be supported [\[SWS\\_Xcp\\_00733\]](#page-19-4)

Module shall generate the A2L IF\_

of the elements defined in each ODT of the DAQ-list to the master

be the inverse mode of Synchronous

the next request before having received the response on the

timestamp within the XCP packet

5

15 of 70 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

of the data transmit- and receive APIs

<span id="page-14-14"></span>**[SRS\_BSW\_00405]** BSW Modules shall support multiple configuration sets

<span id="page-14-16"></span>**[SRS\_BSW\_00407]** Each BSW module shall provide a

<span id="page-14-17"></span>**[SRS\_BSW\_00411]** All AUTOSAR Basic Software

the API

<span id="page-14-15"></span>**[SRS\_BSW\_00414]** Init functions shall have a pointer to a

parameter

a wait state

<span id="page-14-19"></span>**[SRS\_BSW\_00433]** Main processing functions are only

<span id="page-14-1"></span>**[SRS\_Xcp\_29001]** The AUTOSAR XCP module shall be

<span id="page-14-8"></span>**[SRS\_Xcp\_29002]** The AUTOSAR XCP shall make use

<span id="page-14-2"></span>**[SRS\_Xcp\_29003]** The AUTOSAR XCP messages shall

<span id="page-14-3"></span>**[SRS\_Xcp\_29004]** The XCP Specification Version 1.1 shall be used

<span id="page-14-12"></span><span id="page-14-9"></span>**[SRS\_Xcp\_29008]** The code generator of the XCP

DATA section

Data Acquisition

previous request

DAQ Lists dynamically

<span id="page-14-4"></span>**[SRS\_Xcp\_29009]** The slave shall transfer the contents

<span id="page-14-6"></span>**[SRS\_Xcp\_29010]** Synchronous Data Stimulation shall

<span id="page-14-13"></span>**[SRS\_Xcp\_29012]** The XCP master shall already send

<span id="page-14-5"></span>**[SRS\_Xcp\_29013]** It shall be possible to configure the

<span id="page-14-7"></span>**[SRS\_Xcp\_29014]** It shall be possible to transmit a

Socket Adaptor

of the Bus Interfaces

<span id="page-14-0"></span>**[SRS\_BSW\_00419]** If a pre-compile time configuration

c-file

<span id="page-14-18"></span>**[SRS\_BSW\_00424]** BSW module main processing

implementation

4

**Table 6.1: RequirementsTracing**

16 of 70 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

[\[SWS\\_Xcp\\_00761\]](#page-17-6)

[\[SWS\\_Xcp\\_00766\]](#page-17-7)

[\[SWS\\_Xcp\\_00803\]](#page-23-3)

[\[SWS\\_Xcp\\_00854\]](#page-17-9)

[\[SWS\\_Xcp\\_00855\]](#page-17-10) [\[SWS\\_Xcp\\_00856\]](#page-17-11)

**Requirement Description Satisfied by**

implement an interface for

development purposes

<span id="page-15-2"></span>**[SRS\_Xcp\_29018]** Page switching shall be supported [\[SWS\\_Xcp\\_00852\]](#page-17-8)

power-up data transfer (RESUME mode) shall be supported

making use of Synchronous Data Acquisition and Synchronous Data Stimulation simultaneously

used for protection handling purpose

<span id="page-15-0"></span>**[SRS\_Xcp\_29015]** It shall be possible to bypass data by

<span id="page-15-1"></span>**[SRS\_Xcp\_29016]** The feature "Seed&Key" shall be

<span id="page-15-5"></span>**[SRS\_Xcp\_29017]** The AUTOSAR XCP module shall

<span id="page-15-3"></span>**[SRS\_Xcp\_29019]** DAQ configuration storing with

<span id="page-15-4"></span>**[SRS\_Xcp\_29020]** Flash Programming for ECU

initialization.

<span id="page-16-0"></span>**7 Functional specification**

ment.

**Figure 7.1: Description**

Black arrows: Data Path (Signals/Pdus)

IDs shall be used.c*[\(SRS\\_Xcp\\_29003\)](#page-14-2)*

1.2 shall be supported.c*[\(SRS\\_Xcp\\_29004\)](#page-14-3)*

Orange arrows: Control Path (FlexRay Interface)

shall be located above the Socket Adaptor.c*[\(SRS\\_Xcp\\_29001\)](#page-14-1)*

DAQ Configuration". according to [\[3\]](#page-9-5)c*[\(SRS\\_Xcp\\_29013\)](#page-14-5)*

chronous data stimulation" according to [\[3\]](#page-9-5)c*[\(SRS\\_Xcp\\_29010\)](#page-14-6)*

The specification of the module XCP shall define all parameters and interfaces, which are required to use the ASAM XCP protocol specification within an AUTOSAR environ-

<span id="page-16-1"></span>**[SWS\_Xcp\_00701]** dThe AUTOSAR XCP Module be located above the bus specific Interfaces in case of FlexRay and Can. In case of Ethernet, the AUTOSAR XCP module

<span id="page-16-2"></span>**[SWS\_Xcp\_00702]** dFor transmitting and receiving of XCP messages, unique PDU-

<span id="page-16-3"></span>**[SWS\_Xcp\_00703]** dThe AUTOSAR XCP Module shall support the ASAM XCP Specification Version 1.1, except for XCP on CAN where ASAM XCP Specification Version

<span id="page-16-4"></span>**[SWS\_Xcp\_00705]** dThe AUTOSAR XCP Module shall support the basic feature "Synchronous data acquisition (measurement) ". Please refer to [\[3\]](#page-9-5)c*[\(SRS\\_Xcp\\_29009\)](#page-14-4)*

<span id="page-16-6"></span>**[SWS\_Xcp\_00706]** dThe AUTOSAR XCP Module shall support the feature "Dynamic

<span id="page-16-5"></span>**[SWS\_Xcp\_00707]** dThe AUTOSAR XCP Module shall support the basic feature "Syn-

17 of 70 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

<span id="page-17-12"></span>**[SWS\_Xcp\_00708]** dThe AUTOSAR XCP Module shall support the basic feature "On-

<span id="page-17-5"></span>**[SWS\_Xcp\_00709]** dThe AUTOSAR XCP Module shall support the feature "Times-

<span id="page-17-14"></span>**[SWS\_Xcp\_00768]** dThe ECU local time shall be derived from the AUTOSAR OS.c*()*

<span id="page-17-13"></span>**[SWS\_Xcp\_00711]** dThe AUTOSAR XCP Module shall support the feature "Block

<span id="page-17-6"></span>**[SWS\_Xcp\_00761]** dThe AUTOSAR XCP Module shall support the feature "Bypass-

<span id="page-17-7"></span>**[SWS\_Xcp\_00766]** dThe AUTOSAR XCP Module shall support the feature "Seed &

<span id="page-17-1"></span>**[SWS\_Xcp\_00712]** dFor sending and receiving of calibration data, the sending and receiving APIs specified within the AUTOSAR BSW Bus Interfaces (FlexRay Interface, CAN Interface, TCP/IP Socket Adaptor) shall be used. Please refer to chapter 7.1, 7.2

<span id="page-17-8"></span>**[SWS\_Xcp\_00852]** dThe AUTOSAR XCP Module shall support the feature "Page

<span id="page-17-4"></span>**[SWS\_Xcp\_00853]** dThe code generator of the XCP Module shall generate the A2L

<span id="page-17-9"></span>**[SWS\_Xcp\_00854]** dThe AUTOSAR XCP Module shall support the feature "Power-Up

<span id="page-17-10"></span>**[SWS\_Xcp\_00855]** dThe AUTOSAR XCP Module shall support the flash programming

<span id="page-17-11"></span>**[SWS\_Xcp\_00856]** dIndication the end of a programming sequence is supported using the optional command "PROGRAM\_RESET", where the slave will go to disconnected

<span id="page-17-15"></span>**[SWS\_Xcp\_00859]** dThe XCP module shall wait for the Xcp\_<Lo>TxConfirmation (positive or negative) after each call to <Lo>\_Transmit to avoid overwriting previously

<span id="page-17-3"></span>**[SWS\_Xcp\_00713]** dThe AUTOSAR XCP Module shall support the CAN communica-

<span id="page-17-2"></span>**[SWS\_Xcp\_00714]** dXCP data sent and received via CAN, the PDUs have to be transmitted and received using the transmitting and receive APIs provided by the AUTOSAR

18 of 70 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

IF\_DATA section, based on the configuration of XCPc*[\(SRS\\_Xcp\\_29008\)](#page-14-9)*

data transfer (RESUME MODE)", according to [\[3\]](#page-9-5)c*[\(SRS\\_Xcp\\_29019\)](#page-15-3)*

state but without forcing a device resetc*[\(SRS\\_Xcp\\_29020\)](#page-15-4)*

line memory calibration (read / write access) ", according to [\[3\]](#page-9-5)c*()*

tamped Data Transfer", according to [\[3\]](#page-9-5)c*[\(SRS\\_Xcp\\_29014\)](#page-14-7)*

communication mode", according to [\[3\]](#page-9-5)c*()*

ing", according to [\[3\]](#page-9-5)c*[\(SRS\\_Xcp\\_29015\)](#page-15-0)*

Key" according to [\[3\]](#page-9-5)c*[\(SRS\\_Xcp\\_29016\)](#page-15-1)*

switching", according to [\[3\]](#page-9-5)c*[\(SRS\\_Xcp\\_29018\)](#page-15-2)*

(PGM) according to [\[3\]](#page-9-5)c*[\(SRS\\_Xcp\\_29020\)](#page-15-4)*

tions bus according to [\[6\]](#page-9-8)c*[\(SRS\\_Xcp\\_29005\)](#page-14-10)*

CAN Interface, according to [\[7\]](#page-9-9)c*[\(SRS\\_Xcp\\_29002\)](#page-14-8)*

and 7.3.c*[\(SRS\\_Xcp\\_29002\)](#page-14-8)*

transmitted datac*()*

<span id="page-17-0"></span>**7.1 XCP on CAN**

<span id="page-18-3"></span>**[SWS\_Xcp\_00715]** dFor sending and receiving XCP data via CAN, at least two differ-

<span id="page-18-4"></span>**[SWS\_Xcp\_00716]** dPerformance information shall be exchanged between the XCP

<span id="page-18-5"></span>**[SWS\_Xcp\_00718]** dThe XCP Module shall support the GET\_SLAVE\_ID command

<span id="page-18-2"></span>**[SWS\_Xcp\_00719]** dThe AUTOSAR XCP Module shall support the FlexRay commu-

<span id="page-18-1"></span>**[SWS\_Xcp\_00720]** dXCP data sent and received via FlexRay, the PDUs have to be transmitted and received using the transmit and receive APIs provided by the AU-

<span id="page-18-6"></span>**[SWS\_Xcp\_00721]** dAll XCP on FlexRay LPDUs always are event driven. Please refer

<span id="page-18-7"></span>**[SWS\_Xcp\_00722]** dThe hardware buffers (of the FlexRay Communication Controller) XCP uses for data transmission and reception are assigned exclusively to the XCP

<span id="page-18-8"></span>**[SWS\_Xcp\_00723]** dThe usage of FlexRay Communication Controller's hardware

<span id="page-18-9"></span>**[SWS\_Xcp\_00724]** dThe FlexRay PDU length used by the AUTOSAR XCP module

<span id="page-18-10"></span>**[SWS\_Xcp\_00725]** dLPDU\_IDs which shall be routed to the AUTOSAR XCP module (using the AUTOSAR Bus Interface) have to be defined by the system designer.c*()*

<span id="page-18-11"></span>**[SWS\_Xcp\_00726]** dThe ASAM MCD 2MC description file (i.e. A2L file) describes to which extent the XCP-dedicated buffers of a specific slave can be configured for XCP

<span id="page-18-12"></span>**[SWS\_Xcp\_00728]** dThe XCP master gets the information about the XCP dedicated FlexRay Communication Controller buffers from the ASAM MCD 2MC description file.c

<span id="page-18-13"></span>**[SWS\_Xcp\_00729]** dLimitations due to the usage of multiple XCP slaves on the Flex Ray communications bus shall be taken into consideration by the system designer.

19 of 70 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

This restriction prevents disturbances of ongoing FlexRay communication.

shall be set using the corresponding parameters according to [\[8\]](#page-9-10)c*()*

buffers shall be configured by the corresponding parameters according to [\[8\]](#page-9-10)c*()*

ent CAN identifiers have to be configured to be used by XCP.c*()*

master and XCP slave using the parameters according to [\[6\]](#page-9-8)c*()*

TOSAR FlexRay Interface according to [\[9\]](#page-9-11).c*[\(SRS\\_Xcp\\_29002\)](#page-14-8)*

nications bus according to [\[8\]](#page-9-10)c*[\(SRS\\_Xcp\\_29006\)](#page-14-11)*

to Chapter 1.1.2 "FlexRay Frame Type" of [\[8\]](#page-9-10)c*()*

according to [\[6\]](#page-9-8)c*()*

module.c*()*

communication.c*()*

Please refer to [\[8\]](#page-9-10).c*()*

*()*

Note:

<span id="page-18-0"></span>**7.2 XCP on FlexRay**

<span id="page-19-6"></span>**[SWS\_Xcp\_00730]** dDepending upon the requirements on sequencing correctness, alignment and net data throughput, different header types are possible. Please refer

<span id="page-19-7"></span>**[SWS\_Xcp\_00731]** dFor XCP on FlexRay, the Tail consists of a Control Field containing

<span id="page-19-8"></span>**[SWS\_Xcp\_00732]** dThe AUTOSAR XCP module shall be able to pack multiple XCP

<span id="page-19-4"></span>**[SWS\_Xcp\_00733]** dThe AUTOSAR XCP Module shall support the Ethernet commu-

<span id="page-19-3"></span>**[SWS\_Xcp\_00734]** dXCP data sent and received via Ethernet, the PDUs have to be transmitted and received using the transmitting and receive APIs provided by the AU-

<span id="page-19-9"></span>**[SWS\_Xcp\_00735]** dThe AUTOSAR XCP slave connected by Ethernet and TCP/IP or

<span id="page-19-10"></span>**[SWS\_Xcp\_00736]** dThe AUTOSAR XCP slave only accepts one connection at the

<span id="page-19-11"></span>**[SWS\_Xcp\_00737]** dIf the socket is closed while in XCP connected state, the slave device will perform an XCP disconnect, which means that all data acquisition will be

<span id="page-19-13"></span>**[SWS\_Xcp\_00739]** dThe header and tail of an XCP on Ethernet message have to be

<span id="page-19-14"></span>**[SWS\_Xcp\_00740]** dThe upper performance limit depends on the protocol stack of the host system. The corresponding parameters defined according to [\[10\]](#page-9-12) have to be set.c

<span id="page-19-5"></span>**[SWS\_Xcp\_00710]** dThe AUTOSAR XCP Module shall support the feature "Inter-

<span id="page-19-2"></span>**[SWS\_Xcp\_00741]** dLink-time and post-build-time configuration data shall be implemented as read-only data structures. Link-time configuration data shall be immediately

20 of 70 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

leaved communication mode", according to according to [\[3\]](#page-9-5)c*[\(SRS\\_Xcp\\_29012\)](#page-14-13)*

<span id="page-19-12"></span>**[SWS\_Xcp\_00738]** dThe addressing scheme is defined according to [\[10\]](#page-9-12)c*()*

to Chapter 1.4.1 "Header" of [\[8\]](#page-9-10)c*()*

<span id="page-19-0"></span>**7.3 XCP on Ethernet**

time.c*()*

stopped.c*()*

set according to [\[10\]](#page-9-12)c*()*

<span id="page-19-1"></span>**7.4 General Requirements**

.

*()*

optional FILL bytes according to [\[8\]](#page-9-10).c*()*

messages into one FlexRay Frame according to [\[8\]](#page-9-10).c*()*

nications bus according to [\[10\]](#page-9-12)c*[\(SRS\\_Xcp\\_29007\)](#page-14-12)*

TOSAR Socket Adaptor according to [\[11\]](#page-9-13).c*[\(SRS\\_Xcp\\_29002\)](#page-14-8)*

UDP/IP is addressed by its IP Address and Port number.c*()*

referenced by the implementation, the start-address of post-build-time configuration

<span id="page-20-7"></span>**[SWS\_Xcp\_00742]** dThe XCP module shall support pre-compile time, link-time and

<span id="page-20-6"></span>**[SWS\_Xcp\_00763]** dThe error values and EventIds are named in capital letters according to the scheme XCP\_E\_<NAME>, where NAME describes the error/EventId and may consist of several words separated by underscores.c*[\(SRS\\_BSW\\_00327\)](#page-13-7)*

data shall be passed during module initializationc*[\(SRS\\_BSW\\_00344\)](#page-13-4)*

post-build-time configuration.c*[\(SRS\\_BSW\\_00404,](#page-13-5) [SRS\\_BSW\\_00345\)](#page-13-6)*

<span id="page-20-8"></span>**[SWS\_Xcp\_00857] Definiton of development errors in module Xcp** d

*Type of error Related error code Error value* Module not initialized XCP\_E\_UNINIT 0x02 API call with wrong PDU ID CP\_E\_INVALID\_PDUID 0x03 Initialization of XCP failed XCP\_E\_INIT\_FAILED 0x04 Null pointer has been passed as an argument XCP\_E\_PARAM\_POINTER 0x12

21 of 70 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

<span id="page-20-0"></span>**7.5 Error Classification**

<span id="page-20-1"></span>**7.5.1 Development Errors**

<span id="page-20-2"></span>**7.5.2 Runtime Errors**

<span id="page-20-3"></span>**7.5.3 Transient Faults**

There are no runtime errors.

There are no transient faults.

<span id="page-20-4"></span>**7.5.4 Production Errors**

There are no production errors.

<span id="page-20-5"></span>**7.5.5 Extended Production Errors**

There are no extended production errors.

c*()*

<span id="page-21-0"></span>**7.6 Version checking**

<span id="page-21-1"></span>**7.7 Security Events**

The module does not report security events.

For details refer to the chapter 5.1.8 "Version Check" in SWS\_BSWGeneral.

22 of 70 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

<span id="page-22-0"></span>**8 API specification**

In this chapter all types included from the following modules are listed:

ComStack\_Types.h PduIdType ComStack\_Types.h PduInfoType

Os.h StatusType Os.h TickRefType Os.h TickType

Rte\_Os\_Type.h CounterType

<span id="page-22-6"></span>**[SWS\_Xcp\_00845] Definition of datatype Xcp\_ConfigType** d

<span id="page-22-4"></span>implementation specific *Type* –

Std\_Types.h Std\_VersionInfoType

*Comment* The content of the initialization data structure is implementation

specific

23 of 70 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

*Description* This is the type of the data structure containing the initialization data for XCP.

ComStack\_Types.h PduLengthType

*Module Header File Imported Type*

Fr Fr\_GeneralTypes.h Fr\_ChannelType

Std Std\_Types.h Std\_ReturnType

<span id="page-22-5"></span>**[SWS\_Xcp\_00801] Definition of imported datatypes of module Xcp** d

ComStack\_Types.h NetworkHandleType

<span id="page-22-1"></span>**8.1 Imported types**

<span id="page-22-2"></span>**8.2 Type definitions**

<span id="page-22-3"></span>**8.2.1 Xcp\_ConfigType**

*Available via* Xcp.h

*Name* Xcp\_ConfigType *Kind* Structure

ComStack\_Types

Os

c*()*

*Elements*

c*()*

<span id="page-23-0"></span>**8.2.2 Xcp\_Transmission Mode Type**

*Name* Xcp\_TransmissionModeType

*Kind* Enumeration

<span id="page-23-1"></span>**8.3 Function definitions**

*Service Name* Xcp\_Init

*Service ID [hex]* 0x00

*Parameters (inout)* None *Parameters (out)* None

*Available via* Xcp.h

*[SRS\\_Xcp\\_29017\)](#page-15-5)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void Xcp\_Init (

)

*Return value* void –

*Available via* Xcp.h

<span id="page-23-2"></span>**8.3.1 Xcp\_Init**

c*()*

<span id="page-23-7"></span>**[SWS\_Xcp\_00846] Definition of datatype Xcp\_TransmissionModeType** d

<span id="page-23-5"></span>XCP\_TX\_ON 0x01 Transmission Enabled

*Range* XCP\_TX\_OFF 0x00 Transmission Disabled

*Description* Handles the enabling and disabling of the transmission mode

This is a list of functions provided for upper layer modules.

<span id="page-23-3"></span>**[SWS\_Xcp\_00803] Definition of API function Xcp\_Init** d

<span id="page-23-4"></span>[const Xcp\\_ConfigType\\*](#page-22-4) Xcp\_ConfigPtr

*Parameters (in)* Xcp\_ConfigPtr Pointer to a selected configuration structure

*Description* This service initializes interfaces and variables of the AUTOSAR XCP layer.

address to enable subsequent API calls to access the configurationc*()*

c*[\(SRS\\_BSW\\_00405,](#page-14-14) [SRS\\_BSW\\_00101,](#page-13-8) [SRS\\_BSW\\_00358,](#page-13-9) [SRS\\_BSW\\_00414,](#page-14-15)*

<span id="page-23-6"></span>**[SWS\_Xcp\_00802]** dThe function [Xcp\\_Init](#page-23-4) shall internally store the configuration

24 of 70 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

<span id="page-24-0"></span>**8.3.2 Xcp\_GetVersionInfo**

*Service ID [hex]* 0x01

*Available via* Xcp.h

and return.c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Service Name* Xcp\_GetVersionInfo

*Syntax* void Xcp\_GetVersionInfo (

)

*Return value* void –

<span id="page-24-1"></span>**8.3.3 Xcp\_SetTransmissionMode**

*Service Name* Xcp\_SetTransmissionMode

)

*Service ID [hex]* 0x05

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Xcp.h

c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void Xcp\_SetTransmissionMode (

XCP module.

*Description* Returns the version information of this module.

*[SRS\\_BSW\\_00379,](#page-13-12) [SRS\\_BSW\\_00003,](#page-13-13) [SRS\\_BSW\\_00318\)](#page-13-14)*

<span id="page-24-2"></span>**[SWS\_Xcp\_00807] Definition of API function Xcp\_GetVersionInfo** d

<span id="page-24-3"></span>Std\_VersionInfoType\* versioninfo

*Parameters (out)* versioninfo Pointer to where to store the version information of this module.

c*[\(SRS\\_BSW\\_00402,](#page-13-10) [SRS\\_BSW\\_00407,](#page-14-16) [SRS\\_BSW\\_00411,](#page-14-17) [SRS\\_BSW\\_00374,](#page-13-11)*

<span id="page-24-5"></span>**[SWS\_Xcp\_00825]** dIf development error detection for the Xcp module is enabled, then the function [Xcp\\_GetVersionInfo](#page-24-3) shall check whether the parameter VersioninfoPtr is a NULL pointer (NULL\_PTR). If VersioninfoPtr is a NULL pointer, then the function [Xcp\\_GetVersionInfo](#page-24-3) shall raise the development error XCP\_E\_PARAM\_POINTER

<span id="page-24-6"></span>**[SWS\_Xcp\_00844] Definition of callback function Xcp\_SetTransmissionMode** d

<span id="page-24-4"></span>NetworkHandleType Channel, [Xcp\\_TransmissionModeType](#page-23-5) Mode

*Parameters (in)* Channel The Network channel for the used bus communication

*Description* This API is used to turn on and off of the TX capabilities of used communication bus channel in

25 of 70 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

Mode Enabled or disabled Transmission mode Parameters

<span id="page-25-6"></span>**[SWS\_Xcp\_00848]** dThe XCP module shall provide this service only if XCP\_SUP-

<span id="page-25-7"></span>**[SWS\_Xcp\_00849]** dIf [Xcp\\_SetTransmissionMode](#page-24-4)(Channel, Mode) is called and parameter Mode equals XCP\_TX\_OFF, all TxPDUs which are assigned to Channel

Note: It could be derived from <Bus>If configuration and the global PDU parameter, to

<span id="page-25-8"></span>**[SWS\_Xcp\_00850]** dIf [Xcp\\_SetTransmissionMode](#page-24-4)(Channel, Mode) is called and parameter Mode equals XCP\_TX\_ON, all TxPDUs which are assigned to Channel

<span id="page-25-4"></span>**[SWS\_Xcp\_00836]** dThis is a list of functions provided for other modules.c*()*

<span id="page-25-3"></span>**[SWS\_Xcp\_00813] Definition of callback function Xcp\_<Lo>RxIndication** d

PduInfoPtr Contains the length (SduLength) of the received PDU, a pointer

related to this PDU.

to a buffer (SduDataPtr) containing the PDU, and the MetaData

PRESS\_TX\_SUPPORT (see [\[ECUC\\_Xcp\\_00169\]](#page-40-0)) equals TRUE.c*()*

which specific communication channel the PDU is assigned to.

shall not be transmitted.c*()*

shall be able to be transmitted.c*()*

<span id="page-25-0"></span>**8.4 Callback notifications**

<span id="page-25-1"></span>**8.4.1 Xcp\_<Lo>RxIndication**

*Service ID [hex]* 0x42

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Xcp.h

*Sync/Async* Synchronous

*Service Name* Xcp\_<Lo>RxIndication

*Syntax* void Xcp\_<Lo>RxIndication (

)

<span id="page-25-2"></span>PduIdType RxPduId,

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*Parameters (in)* RxPduId ID of the received PDU.

const PduInfoType\* PduInfoPtr

*Description* Indication of a received PDU from a lower layer communication interface module.

Ethernet Socket Adaptor or CDD and is implemented by the Xcp module.

TRUE) and if function call has failed because of the following reasons:

• Xcp was not initialized (XCP\_E\_UNINIT)

c*()* The callback function [Xcp\\_<Lo>RxIndication](#page-25-2) is called by the Bus Interfaces,

<span id="page-25-5"></span>**[SWS\_Xcp\_00847]** dThe callback function [Xcp\\_<Lo>RxIndication](#page-25-2) shall inform the DET, if development error detection is enabled (XCP\_DEV\_ERROR\_DETECT is set to

26 of 70 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

• PduInfoPtr equals NULL\_PTR (XCP\_E\_PARAM\_POINTER)

The function [Xcp\\_<Lo>RxIndication](#page-25-2) shall be called by the Xcp module's environ-

<span id="page-26-2"></span>**[SWS\_Xcp\_00814] Definition of callback function Xcp\_<Lo>TxConfirmation** d

result E\_OK: The PDU was transmitted. E\_NOT\_OK: Transmission of

the PDU failed.

*Description* The lower layer communication interface module confirms the transmission of a PDU, or the

The callback function [Xcp\\_<Lo>TxConfirmation](#page-26-1) is called by the Bus Interfaces,

<span id="page-26-3"></span>**[SWS\_Xcp\_00840]** dIf development error detection for the XCP module is enabled: if the function [Xcp\\_<Lo>TxConfirmation](#page-26-1) is called before the XCP was initialized successfully, the function [Xcp\\_<Lo>TxConfirmation](#page-26-1) shall raise the development

• The call context is either on interrupt level (interrupt mode) or on task level

27 of 70 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

Ethernet Socket Adaptor or CDD and is implemented by the Xcp module.

<span id="page-26-4"></span>**[SWS\_Xcp\_00841]** dCaveats of [Xcp\\_<Lo>TxConfirmation](#page-26-1):

• Invalid PDUID (XCP\_E\_INVALID\_PDUID)

ment in an interrupt context.

*Service ID [hex]* 0x40

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Xcp.h

error XCP\_E\_UNINIT and return.c*()*

• The Xcp module is initialized correctly.

c*()* Note:

c*()*

*Sync/Async* Synchronous

<span id="page-26-0"></span>**8.4.2 Xcp\_<Lo>TxConfirmation**

*Service Name* Xcp\_<Lo>TxConfirmation

)

*Syntax* void Xcp\_<Lo>TxConfirmation (

<span id="page-26-1"></span>PduIdType TxPduId, Std\_ReturnType result

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId ID of the PDU that has been transmitted.

failure to transmit a PDU.

c*()*

data shall be copied, and the available buffer size in SduLengh. On return, the service will indicate the length of the copied SDU

E\_NOT\_OK: No SDU data has been copied. PduInfoPtr must not be used since it may contain a NULL pointer or point to invalid

<span id="page-27-0"></span>**8.4.3 Xcp\_<Lo>TriggerTransmit**

*Service ID [hex]* 0x41

*Parameters (out)* None

*Available via* Xcp.h

UNINIT and return E\_NOT\_OK.c*()*

<span id="page-27-1"></span>**8.5 Scheduled functions**

• The Xcp module is initialized correctly.

c*()* Note:

the function

c*()*

*Sync/Async* Synchronous

*Service Name* Xcp\_<Lo>TriggerTransmit

<span id="page-27-2"></span>)

*Syntax* Std\_ReturnType Xcp\_<Lo>TriggerTransmit ( PduIdType TxPduId, PduInfoType\* PduInfoPtr

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*Parameters (in)* TxPduId ID of the SDU that is requested to be transmitted.

*Parameters (inout)* PduInfoPtr Contains a pointer to a buffer (SduDataPtr) to where the SDU

*Return value* Std\_ReturnType E\_OK: SDU has been copied and SduLength indicates the

data. *Description* Within this API, the upper layer module (called module) shall check whether the available data

The callback function [Xcp\\_<Lo>TriggerTransmit](#page-27-2) is called by the Bus Interfaces,

<span id="page-27-4"></span>**[SWS\_Xcp\_00842]** dIf development error detection for the XCP module is enabled: if

[Xcp\\_<Lo>TriggerTransmit](#page-27-2) is called before the XCP was initialized successfully, the function [Xcp\\_<Lo>TriggerTransmit](#page-27-2) shall raise the development error XCP\_E\_

• The call context is either on interrupt level (interrupt mode) or on task level

The functions are called directly by Basic Software Scheduler. The following functions shall have no return value and no parameter. All functions shall be non reentrant.

28 of 70 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

Ethernet Socket Adaptor or CDD and is implemented by the Xcp module.

<span id="page-27-5"></span>**[SWS\_Xcp\_00843]** dCaveats of [Xcp\\_<Lo>TriggerTransmit](#page-27-2):

data in SduLength.

number of copied bytes.

PduInfoPtr->SduLength. If not, it returns E\_NOT\_OK without changing PduInfoPtr.

fits into the buffer size reported by PduInfoPtr->SduLength. If it fits, it shall copy its data into the buffer provided by PduInfoPtr->SduDataPtr and update the length of the actual copied data in

<span id="page-27-3"></span>**[SWS\_Xcp\_00835] Definition of callback function Xcp\_<Lo>TriggerTransmit** d

<span id="page-28-0"></span>**8.5.1 Xcp\_MainFunction**

*Service ID [hex]* 0x04

*Available via* SchM\_Xcp.h

<span id="page-28-1"></span>**8.6 Expected interfaces**

<span id="page-28-2"></span>**8.6.1 Mandatory interfaces**

There are no mandatory interfaces.

<span id="page-28-3"></span>**8.6.2 Optional interfaces**

c*()*

*Service Name* Xcp\_MainFunction

*Syntax* void Xcp\_MainFunction ( void )

*Description* Scheduled function of the XCP module

c*[\(SRS\\_BSW\\_00424,](#page-14-18) [SRS\\_BSW\\_00433,](#page-14-19) [SRS\\_BSW\\_00373\)](#page-13-15)*

<span id="page-28-5"></span>**[SWS\_Xcp\_00824]** dThe XCP Main Function shall be called cyclically.c*()*

In this chapter all interfaces required from other modules are listed.

*API Function Header File Description*

*API Function Header File Description*

<span id="page-28-7"></span>**[SWS\_Xcp\_91001] Definition of mandatory interfaces in module Xcp** d

<span id="page-28-6"></span>**[SWS\_Xcp\_00832] Definition of optional interfaces in module Xcp** d

CanIf\_Transmit CanIf.h Requests transmission of a PDU. Det\_ReportError Det.h Service to report development errors.

FrIf\_Transmit FrIf.h Requests transmission of a PDU.

FrIf\_DisableLPdu FrIf.h Wraps the FlexRay Driver Function Fr\_DisableLPdu.

FrIf\_ReconfigLPdu FrIf.h Calls the FlexRay Driver's API Fr\_ReconfigLPdu.

5

29 of 70 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

It disables the hardware resource of an LPdu for

The enum value "FR\_CHANNEL\_AB" shall not be

transmission/reception.

used.

<span id="page-28-4"></span>**[SWS\_Xcp\_00823] Definition of scheduled function Xcp\_MainFunction** d

counter (returning either the hardware timer ticks if counter is driven by hardware or the software ticks

current tick value and a previously read tick value.

when user drives counter).

4

GetCounterValue Os.h This service reads the current count value of a

GetElapsedValue Os.h This service gets the number of ticks between the

In this chapter, all interfaces are listed where the target function could be configured. The target function is usually a call-back function. The names of these kind of inter-

30 of 70 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

The XCP module offers configurable interfaces to be used by Complex Driver(s).

SoAd\_IfTransmit SoAd.h Requests transmission of a PDU.

*API Function Header File Description*

c*()*

<span id="page-29-0"></span>**8.6.3 Configurable interfaces**

faces is not fixed because they are configurable.

<span id="page-30-0"></span>**9 Sequence diagrams**

<span id="page-30-2"></span>**9.1.1 Xcp on FlexRay Transmit**

Copy PDU to location \*FrSduPtr()

Xcp\_FrIfTriggerTransmit()

Xcp\_FrIfTriggerTransmit(PduIdType, uint8\*\*)

FrIf\_Transmit(Std\_ReturnType, PduIdType,

FrIf\_Transmit()

const PduInfoType \*)

<span id="page-30-3"></span>**9.1.2 Xcp on FlexRay Receive Indication**

XcpOnFr: Xcp FrIf: FrIf Fr: Fr

Fr\_TransmitTxLSdu()

Fr\_TransmitTxLPdu(Std\_ReturnType, uint8,

uint16, const uint8\*, uint8, Fr\_SlotAssignmentType\*\*)

**Figure 9.1: Xcp On FlexRay Transmit**

XcpOnFr: Xcp FrIf: FrIf

Xcp\_FrIfRxIndication(PduIdType, const uint8\*)

Xcp\_FrIfRxIndication()

**Figure 9.2: Xcp on FlexRay Receive Indication**

31 of 70 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

Copy PDU to internal location and process PDU()

<span id="page-30-1"></span>**9.1 XCP on FlexRay**

<span id="page-31-0"></span>**9.2 XCP on CAN**

<span id="page-31-1"></span>**9.2.1 Xcp on CAN Transmit**

CanIf\_Transmit(Std\_ReturnType, PduIdType,

CanIf\_Transmit()

Xcp\_CanIfTxConfirmation()

Xcp\_CanIfTxConfirmation(PduIdType,

const PduInfoType\*)

<span id="page-31-2"></span>**9.2.2 Xcp on CAN Transmit Confirmation**

Std\_ReturnType)

XCPonCAN: Xcp CanIf: CanIf Can: Can

**Figure 9.3: Xcp on Can Transmit**

XCPonCAN: Xcp CanIf: CanIf Can: Can

**Figure 9.4: Xcp on CAN Transmit Confirmation**

32 of 70 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

Can\_Write()

CanIf\_TxConfirmation(PduIdType)

CanIf\_TxConfirmation()

Can\_Write(Std\_ReturnType, Can\_HwHandleType,

const Can\_PduType\*)

CanIf\_RxIndication(const Can\_HwType\*, const PduInfoType\*)

CanIf\_RxIndication()

<span id="page-32-0"></span>**9.2.3 Xcp on CAN Receive Indication**

Xcp\_CanIfRxIndication(PduIdType, const uint8\*\*)

Xcp\_CanIfRxIndication()

<span id="page-32-1"></span>**9.3 XCP on Ethernet**

<span id="page-32-2"></span>**9.3.1 Xcp on Ethernet Receive Indication**

XCPonCAN: Xcp CanIf: CanIf Can: Can

Copy Data()

Copy Data()

**Figure 9.5: Xcp on CAN Receive Indication**

XCPonEth: Xcp SoAd: SoAd

Xcp\_SoAdIfRxIndication()

**Figure 9.6: Xcp on Ethernet Receive Indication**

33 of 70 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

<span id="page-33-0"></span>**10 Configuration specification**

<span id="page-33-1"></span>**10.1 How to read this chapter**

XCP.

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-33-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-33-2) specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in [\[2\]](#page-9-4).

The following chapters summarize all configuration parameters. The detailed meanings

<span id="page-33-4"></span>**[SWS\_Xcp\_00102]** dThe listed configuration items can be derived from a network description database, which is based on the EcuConfigurationTemplate. The configura-

<span id="page-33-5"></span>**[SWS\_Xcp\_00103]** dThe configuration tool must check the consistency of the configu-

<span id="page-33-6"></span>**[SWS\_Xcp\_00104]** dConfiguration rules and constraints for plausibility checks shall be

<span id="page-33-7"></span>**[SWS\_Xcp\_00105]** dThese dependencies between FlexRay Interface and FlexRay Driver configuration must be provided at configuration time by the configuration tools.c

34 of 70 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

tion tool shall extract all information to configure the XCP.c*[\(SRS\\_BSW\\_00159\)](#page-13-16)*

performed during configuration time, wherever possible.c*[\(SRS\\_BSW\\_00167\)](#page-13-17)*

intend to leave Chapter [10.1](#page-33-1) in the specification to guarantee comprehension.

Chapter [10.3](#page-62-0) specifies published information of the module XCP.

<span id="page-33-2"></span>**10.2 Containers and configuration parameters**

of the parameters describe Chapter [7](#page-16-0) and Chapter [8.](#page-22-0)

ration at configuration time.c*[\(SRS\\_BSW\\_00167\)](#page-13-17)*

**SWS Item [ECUC\_Xcp\_00182]**

**Description** Configuration of the XCP module

**Supported Config Variants** VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

<span id="page-33-8"></span>**Module Name** Xcp

**Post-Build Variant Support** true

*[\(SRS\\_BSW\\_00167\)](#page-13-17)*

<span id="page-33-3"></span>**10.2.1 Xcp**

**Included Containers**

<span id="page-34-0"></span>**10.2.2 XcpGeneral**

**Configuration Parameters**

**Range**

**Multiplicity** 1

**Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Xcp\_00012] Parameter Name** XcpDaqCount **Parent Container** [XcpGeneral](#page-34-1)

**Type** EcucIntegerParamDef

**Value Configuration Class**

**SWS Item [ECUC\_Xcp\_00001]**

**SWS Item [ECUC\_Xcp\_00164] Parameter Name** XcpDaqConfigType **Parent Container** [XcpGeneral](#page-34-1)

**Type** EcucEnumerationParamDef

COUNT.

**Description** Indicates the number of DAQ lists for dynamic configuration.

**Container Name** XcpGeneral **Parent Container** [Xcp](#page-33-8)

**Container Name Multiplicity Scope / Dependency**

[XcpConfig](#page-43-1) 1 This container contains the configuration parameters and sub

[XcpGeneral](#page-34-1) 1 This container contains the general configuration parameters of the XCP.

**Description** This container contains the general configuration parameters of the XCP.

**Description** Sets the DAQ\_CONFIG\_TYPE bit within the DAQ\_PROPERTIES parameter to "static"

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

5

35 of 70 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

<span id="page-34-1"></span>containers of the AUTOSAR Xcp module.

or to "dynamic". If DAQ\_STATIC is selected, the DAQ\_CONFIG\_TYPE bit is set to "0".

DAQ\_STATIC If DAQ\_STATIC is selected, the DAQ\_CONFIG\_

dependency: If DAQ\_CONFIG\_TYPE = dynamic, MAX\_DAQ equals MIN\_DAQ+DAQ\_

**Pre-compile time** X VARIANT-PRE-COMPILE

TYPE bit is set to '0'

CONFIG\_TYPE bit is set to '1'

If DAQ\_DYNAMIC is selected, the DAQ\_CONFIG\_TYPE bit is set to "1".

DAQ\_DYNAMIC If DAQ\_DYNAMIC is selected, the DAQ\_

4

DAQ\_DYNAMIC

**Description** Switches the development error detection and notification on or off.

• true: detection and notification is enabled. • false: detection and notification is disabled.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Type of Identification Field the slave will use when transferring DAQ Packets to the

STIM Packets to the slave.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

ABSOLUTE Absolute ODT number

5

36 of 70 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

master. The master has to use the same Type of Identification Field when transferring

RELATIVE\_BYTE Relative ODT number, absolute DAQ list number (BYTE) RELATIVE\_WORD Relative ODT number, absolute DAQ list number (WORD)

RELATIVE\_WORD\_ALIGNED Relative ODT number, absolute DAQ list number (WORD, aligned).

dependency: This parameter is available only if XcpDaqConfigType is set to "1" i.e

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [XcpGeneral](#page-34-1)

**Scope / Dependency** scope: local

**Parent Container** [XcpGeneral](#page-34-1)

**Multiplicity** 1

**Post-Build Variant Value** false

**Range**

**SWS Item [ECUC\_Xcp\_00170] Parameter Name** XcpIdentificationFieldType

**Type** EcucEnumerationParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**SWS Item [ECUC\_Xcp\_00181]**

**Type** EcucBooleanParamDef

**Parameter Name** XcpFlashProgrammingEnabled

**Description** Enabling of XCP Flash programming functionality

**SWS Item [ECUC\_Xcp\_00003] Parameter Name** XcpDevErrorDetect **Parent Container** [XcpGeneral](#page-34-1)

**Type** EcucBooleanParamDef

4

**Description** The XCP does not require this information but the BSW scheduler, which invokes the main function, needs it in order to plan its tasks.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

37 of 70 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

**Description** MAX\_DTO shows the maximum length of a DTO packet in bytes.

**Description** MAX\_CTO shows the maximum length of a CTO packet in bytes.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Value Configuration Class**

**Scope / Dependency** scope: local

**Parent Container** [XcpGeneral](#page-34-1)

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** XcpMaxCto **Parent Container** [XcpGeneral](#page-34-1)

**Multiplicity** 1

**Value Configuration Class**

**Range** 8 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** XcpMaxDto **Parent Container** [XcpGeneral](#page-34-1)

**Range** 8 .. 65535

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**SWS Item [ECUC\_Xcp\_00005]**

**Type** EcucIntegerParamDef

**SWS Item [ECUC\_Xcp\_00004]**

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**SWS Item [ECUC\_Xcp\_00014] Parameter Name** XcpMainFunctionPeriod

**Type** EcucFloatParamDef

**Pre-compile time** X All Variants

**SWS Item [ECUC\_Xcp\_00011] Parameter Name** XcpMaxEventChannel

**Type** EcucIntegerParamDef

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: This parameter is available only if XcpDaqConfigType is set to "1" i.e

**Link time** –

**Post-build time** –

**Description** Indicates the number of predefined, read only DAQ lists on the XCP slave.

**Link time** –

**Post-build time** –

**Description** This parameter indicates the amount of ODTs of a DAQ list using dynamic DAQ list

**Link time** –

**Post-build time** –

38 of 70 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

configuration.

DAQ\_DYNAMIC

**Parent Container** [XcpGeneral](#page-34-1)

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Parameter Name** XcpMinDaq **Parent Container** [XcpGeneral](#page-34-1)

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 252 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Xcp\_00054] Parameter Name** XcpOdtCount **Parent Container** [XcpGeneral](#page-34-1)

**Type** EcucIntegerParamDef

**SWS Item [ECUC\_Xcp\_00013]**

**Type** EcucIntegerParamDef

**Description** – **Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**SWS Item [ECUC\_Xcp\_00059] Parameter Name** XcpOdtEntriesCount

**Type** EcucIntegerParamDef

**Description** Indicates the amount of entries into an ODT using dynamic DAQ list configuration.

**Link time** –

**Post-build time** –

**Description** Indicates the size of an element described by an ODT entry to the DaqListType for a

**Link time** –

**Post-build time** –

**Description** Indicates the size of an element described by an ODT entry to the DaqListType for a

**Link time** –

**Post-build time** –

39 of 70 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

DAQ\_DYNAMIC

DAQ.

stim.

**Pre-compile time** X All Variants

dependency: This parameter is available only if XcpDaqConfigType is set to "1" i.e

**Parent Container** [XcpGeneral](#page-34-1)

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [XcpGeneral](#page-34-1)

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [XcpGeneral](#page-34-1)

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Xcp\_00178] Parameter Name** XcpOdtEntrySizeStim

**Type** EcucIntegerParamDef

**SWS Item [ECUC\_Xcp\_00177] Parameter Name** XcpOdtEntrySizeDaq

**Type** EcucIntegerParamDef

**SWS Item [ECUC\_Xcp\_00006] Parameter Name** XcpOnCanEnabled **Parent Container** [XcpGeneral](#page-34-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [XcpGeneral](#page-34-1)

**Scope / Dependency** scope: local

**Parent Container** [XcpGeneral](#page-34-1)

**Multiplicity** 1

**Default value** –

**SWS Item [ECUC\_Xcp\_00007] Parameter Name** XcpOnFlexRayEnabled

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**SWS Item [ECUC\_Xcp\_00008] Parameter Name** XcpOnEthernetEnabled

**Type** EcucBooleanParamDef

**Description** Enabling of XCPonEthernet functionality

**Description** Enabling of XCPonFlexRay functionality

**Value Configuration Class**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Xcp\_00009] Parameter Name** XcpOnCddEnabled **Parent Container** [XcpGeneral](#page-34-1)

**Type** EcucBooleanParamDef

**Description** Enabling of XCPonCdd functionality

**Value Configuration Class**

**Description** Enabling of XCPonCAN functionality

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

5

40 of 70 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

4

**Link time** –

<span id="page-40-0"></span>**Post-build time** –

**Description** This parameter enables and disables the support for Prescaler support. True is

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** This parameter defines the timestamp that will increment based TIMESTAMP\_TICKS per unit and wrap around if an overflow occurs.

**Link time** –

**Post-build time** –

5

41 of 70 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

**Pre-compile time** X All Variants

**Description** Switches the support of suppressing transmission of PDUs per communication channel

**Pre-compile time** X All Variants

on or off. TRUE: Suppressing of TxPDUs supported FALSE: Suppressing of TxPDUs

Enabled, False is disabled

not supported

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [XcpGeneral](#page-34-1)

**Scope / Dependency** scope: local

**Parent Container** [XcpGeneral](#page-34-1)

**Scope / Dependency** scope: local

**Parent Container** [XcpGeneral](#page-34-1)

**Range** 0 .. 65535

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**SWS Item [ECUC\_Xcp\_00167] Parameter Name** XcpTimestampTicks

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**SWS Item [ECUC\_Xcp\_00176] Parameter Name** XcpSuppressTxSupport

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**SWS Item [ECUC\_Xcp\_00169] Parameter Name** XcpPrescalerSupported

**Type** EcucBooleanParamDef

**Value Configuration Class**

4

**Description** This parameter indicates the number of bytes used for the timestamp field. In case No\_

TIME\_STAMP is selected the timestamp field is not available.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** This parameter indicates the resolution of the data acquisition clock of the slave when

TIMESTAMP\_UNIT\_100MS Unit is 100 millisecond. TIMESTAMP\_UNIT\_100NS Unit is 100 nanosecond. TIMESTAMP\_UNIT\_100PS Unit is 100 picosecond. TIMESTAMP\_UNIT\_100US Unit is 100 microsecond. TIMESTAMP\_UNIT\_10MS Unit is 10 millisecond. TIMESTAMP\_UNIT\_10NS Unit is 10 nanosecond. TIMESTAMP\_UNIT\_10PS Unit is 10 picosecond. TIMESTAMP\_UNIT\_10US Unit is 10 microsecond. TIMESTAMP\_UNIT\_1MS Unit is 1 millisecond. TIMESTAMP\_UNIT\_1NS Unit is 1 nonasecond. TIMESTAMP\_UNIT\_1PS Unit is 1 picosecond. TIMESTAMP\_UNIT\_1S Unit is 1 second.

TIMESTAMP\_UNIT\_1US Unit is 1 microsecond.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

42 of 70 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

transferring data to master.

FOUR\_BYTE timestamp field has the size of four byte.

ONE\_BYTE timestamp field has the size of one byte.

TWO\_BYTE timestamp field has the size of two byte.

NO\_TIME\_STAMP timestamp field is not available.

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant Value** false

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Xcp\_00168] Parameter Name** XcpTimestampUnit **Parent Container** [XcpGeneral](#page-34-1)

**Type** EcucEnumerationParamDef

**Value Configuration Class**

**Range**

**Range**

**SWS Item [ECUC\_Xcp\_00166] Parameter Name** XcpTimestampType **Parent Container** [XcpGeneral](#page-34-1)

**Type** EcucEnumerationParamDef

**SWS Item [ECUC\_Xcp\_00002] Parameter Name** XcpVersionInfoApi **Parent Container** [XcpGeneral](#page-34-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [XcpGeneral](#page-34-1)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**SWS Item [ECUC\_Xcp\_00180] Parameter Name** XcpNvRamBlockIdRef

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Xcp\_00162] Parameter Name** XcpCounterRef **Parent Container** [XcpGeneral](#page-34-1)

**Type** Reference to OsCounter

**Description** Enables/disables the existence of the XCP\_GetVersionInfo() API service.

**Link time** –

**Post-build time** –

**Description** This parameter contains a reference to the counter, which is used by XCP.

**Link time** –

**Post-build time** –

**Description** This reference contains the link to a non-volatile memory block to be used in the

available directly after start-up of the ECU.

**Link time** –

**Link time** –

43 of 70 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

**Type** Symbolic name reference to NvMBlockDescriptor

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

feature "RESUME MODE" so this information has to be stored non volatile to be

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

service does not exist

TRUE: XCP\_GetVersionInfo() API service exists FALSE: XCP\_GetVersionInfo() API

XcpOdt: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

XcpDto: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

XcpSegment: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

+subContainer

+subContainer

<span id="page-43-0"></span>**10.2.3 XcpConfig**

**Configuration Parameters**

**Included Containers**

**SWS Item [ECUC\_Xcp\_00020]**

**Description** This container contains the configuration parameters and sub containers of the

[XcpCommunicationChannel](#page-57-1) 0..\* This container represents the configuration of the communication

[XcpPageSwitching](#page-59-1) 0..1 This container represents configuration of the page switching feature. [XcpPdu](#page-55-2) 1..\* Contains PDU information. A PDU may be either a transmission

[XcpDaqList](#page-44-1) 1..\* This container contains the configuration of the DAQs. [XcpEventChannel](#page-50-1) 1..\* This container contains the configuration of event channels on

channel of XCP.

the XCP slave.

XcpEventChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

XcpDaqList: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

XcpCommunicationChannel: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

+subContainer

+subContainer

+subContainer

+subContainer

+subContainer

XcpPageSwitching: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 10.1: Diagram XcpConfig**

44 of 70 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

XcpPdu: EcucChoiceContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

PDU or a reception PDU.

<span id="page-43-1"></span>AUTOSAR Xcp module.

**Container Name Multiplicity Scope / Dependency**

**Container Name** XcpConfig **Parent Container** [Xcp](#page-33-8)

> Xcp: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

XcpConfig: EcucParamConfContainerDef

+container

<span id="page-44-0"></span>**10.2.4 XcpDaqList**

**Configuration Parameters**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parameter Name** XcpMaxOdt **Parent Container** [XcpDaqList](#page-44-1)

**Multiplicity** 1

**Range** 0 .. 252 **Default value** – **Post-Build Variant Value** false

**SWS Item [ECUC\_Xcp\_00053]**

**Type** EcucIntegerParamDef

**Value Configuration Class**

**Range**

**Value Configuration Class**

**Range** 0 .. 65534

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Xcp\_00052] Parameter Name** XcpDaqListType **Parent Container** [XcpDaqList](#page-44-1)

**Type** EcucEnumerationParamDef

**SWS Item [ECUC\_Xcp\_00050]**

**SWS Item [ECUC\_Xcp\_00051] Parameter Name** XcpDaqListNumber **Parent Container** [XcpDaqList](#page-44-1)

**Description** Index number of the DAQ list

**Description** This container contains the configuration of the DAQs.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**Description** This indicates whether this DAQ list represents a DAQ or a STIM.

**Pre-compile time** X All Variants

DAQ This DAQ list is a DAQ.

STIM This DAQ list is a STIM.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** MAX\_ODT indicates the maximum amount of ODTs in this DAQ list (STATIC

5

45 of 70 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

configuration)

DAQ\_STIM This DAQ list can be DAQ or STIM.

<span id="page-44-1"></span>**Container Name** XcpDaqList **Parent Container** [XcpConfig](#page-43-1)

4

**Link time** –

**Post-build time** –

**Description** This parameter indicates the maximum amount of entries in an ODT of this DAQ list

**Link time** –

**Post-build time** –

[XcpDto](#page-45-1) 0..\* This container collects data transfer object specific parameters

[XcpOdt](#page-46-1) 0..\* This container contains ODT-specific parameter for the DAQ list.

**Description** This container collects data transfer object specific parameters for the DAQ list.

**Description** Packet identifier (PID) of the DTO that identifies the ODT the content of the DTO.

5

46 of 70 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

<span id="page-45-1"></span>for the DAQ list.

**Pre-compile time** X All Variants

(STATIC configuration).

**Container Name Multiplicity Scope / Dependency**

**Value Configuration Class**

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Value Configuration Class**

**Included Containers**

<span id="page-45-0"></span>**10.2.5 XcpDto**

**Configuration Parameters**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Xcp\_00065]**

**SWS Item [ECUC\_Xcp\_00066]**

**Parameter Name** XcpDtoPid **Parent Container** [XcpDto](#page-45-1)

**Multiplicity** 1

**Range** 0 .. 251 **Default value** –

**Container Name** XcpDto **Parent Container** [XcpDaqList](#page-44-1)

**SWS Item [ECUC\_Xcp\_00058] Parameter Name** XcpMaxOdtEntries **Parent Container** [XcpDaqList](#page-44-1)

**Type** EcucIntegerParamDef

**Pre-compile time** X All Variants

dependency: only available if XcpDaqConfigType is "DAQ\_STATIC" (bit set to '0')

dependency: only available if XcpDaqConfigType is "DAQ\_STATIC" (bit set to '0')

4

**Link time** –

**Post-build time** –

**Description** This reference specifies the mapping of the DTO to the PDUs from the lower-layer interfaces (CanIf, FrIf, SoAd and Cdd).

**Link time** –

**Post-build time** –

**Description** This container contains ODT-specific parameter for the DAQ list.

**Description** This parameter indicates the upper limit for the size of the element described by an

**Link time** –

**Post-build time** –

5

47 of 70 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

**Pre-compile time** X All Variants

<span id="page-46-1"></span>ODT entry. Depending on the DaqListType this ODT belongs to it describes the limit for a DAQ (MAX\_ODT\_ENTRY\_SIZE\_DAQ) or a STIM (MAX\_ODT\_ENTRY\_SIZE\_STIM).

**Pre-compile time** X All Variants

A reference to a XcpRxPdu is only feasible if the the DaqListType is DAQ\_STIM. A

reference to a XcpTxPdu is only feasible if the DaqListType is DAQ.

**Pre-compile time** X All Variants

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [XcpDto](#page-45-1)

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

<span id="page-46-0"></span>**10.2.6 XcpOdt**

**Configuration Parameters**

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Xcp\_00055]**

**SWS Item [ECUC\_Xcp\_00060] Parameter Name** XcpOdtEntryMaxSize

**Type** EcucIntegerParamDef

**Container Name** XcpOdt **Parent Container** [XcpDaqList](#page-44-1)

**Parent Container** [XcpOdt](#page-46-1)

**Range** 0 .. 254 **Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**SWS Item [ECUC\_Xcp\_00067] Parameter Name** XcpDto2PduMapping

**Type** Choice reference to [ [XcpRxPdu,](#page-55-3) [XcpTxPdu](#page-56-1) ]

**Value Configuration Class**

4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-47-1"></span>comprise an ODT entry.

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 251 **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [XcpOdt](#page-46-1)

**Multiplicity** 0..1

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**Included Containers**

<span id="page-47-0"></span>**10.2.7 XcpOdtEntry**

**Configuration Parameters**

**SWS Item [ECUC\_Xcp\_00056] Parameter Name** XcpOdt2DtoMapping

**Type** Reference to [XcpDto](#page-45-1)

**SWS Item [ECUC\_Xcp\_00061] Container Name** XcpOdtEntry **Parent Container** [XcpOdt](#page-46-1)

**Container Name Multiplicity Scope / Dependency**

**SWS Item [ECUC\_Xcp\_00057] Parameter Name** XcpOdtNumber **Parent Container** [XcpOdt](#page-46-1)

**Description** Index number of this ODT within the DAQ list.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** This reference maps the ODT to the according DTO in which it will be transmitted.

**Link time** –

**Post-build time** –

[XcpOdtEntry](#page-47-1) 1..\* This container collects all configuration parameters that

**Description** This container collects all configuration parameters that comprise an ODT entry.

48 of 70 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

**SWS Item [ECUC\_Xcp\_00063] Parameter Name** XcpOdtEntryAddress

**Type** EcucLinkerSymbolDef

**Description** Memory address that the ODT entry is referencing to.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Length of the referenced memory area that is referenced by the ODT entry.

5

49 of 70 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Represent the bit offset in case of the element represents status bit.

**Parent Container** [XcpOdtEntry](#page-47-1)

**Multiplicity** 0..1

**Default value** – **maxLength** – **minLength** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: ECU

**Parent Container** [XcpOdtEntry](#page-47-1)

**Multiplicity** 0..1

**Range** 0 .. 31 **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Range** 0 .. 255 **Default value** –

**SWS Item [ECUC\_Xcp\_00064] Parameter Name** XcpOdtEntryLength **Parent Container** [XcpOdtEntry](#page-47-1)

**Type** EcucIntegerParamDef

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Xcp\_00179] Parameter Name** XcpOdtEntryBitOffset

**Type** EcucIntegerParamDef

**Value Configuration Class**

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

50 of 70 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**Range** 0 .. 254 **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Xcp\_00062] Parameter Name** XcpOdtEntryNumber **Parent Container** [XcpOdtEntry](#page-47-1)

**Type** EcucIntegerParamDef

**Description** Index number of the ODT entry

**Multiplicity Configuration Class**

**Value Configuration Class**

XcpOdtEntryNumber: EcucIntegerParamDef min = 0 max = 254 lowerMultiplicity = 0 upperMultiplicity = 1

XcpOdtEntryAddress: EcucLinkerSymbolDef lowerMultiplicity = 0 upperMultiplicity = 1

XcpOdtEntryLength: EcucIntegerParamDef min = 0 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1

XcpOdtEntryBitOffset: EcucIntegerParamDef min = 0 max = 31 lowerMultiplicity = 0 upperMultiplicity = 1

XcpOdtEntryMaxSize: EcucIntegerParamDef min = 0 max = 254

+parameter

+parameter

+parameter

+parameter

XcpDto: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

XcpOdtNumber: EcucIntegerParamDef

XcpOdt2DtoMapping: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

XcpDaqList: EcucParamConfContainerDef

symbolicNameValue = true lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+destination

XcpOdtEntry: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

<span id="page-50-1"></span>**Figure 10.2: Diagram XcpOdtEntry**

**Description** This container contains the configuration of event channels on the XCP slave.

51 of 70 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

min = 0 max = 251

+reference

+parameter

+subContainer

XcpOdt: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

<span id="page-50-0"></span>**10.2.8 XcpEventChannel**

**Configuration Parameters**

**SWS Item [ECUC\_Xcp\_00150] Container Name** XcpEventChannel **Parent Container** [XcpConfig](#page-43-1)

lowerMultiplicity = 1 upperMultiplicity = \*

**SWS Item [ECUC\_Xcp\_00171]**

**Parent Container** [XcpEventChannel](#page-50-1)

**Multiplicity** 1

**Default value** [ODT](#page-51-0) **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Xcp\_00153]**

**Parent Container** [XcpEventChannel](#page-50-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65534

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Xcp\_00152] Parameter Name** XcpEventChannelNumber **Parent Container** [XcpEventChannel](#page-50-1)

**Description** Index number of the event channel.

**Parameter Name** XcpEventChannelMaxDaqList

**Value Configuration Class**

**Range**

**Parameter Name** XcpEventChannelConsistency

**Type** EcucEnumerationParamDef

**Description** Type of consistency used by event channel

DAQ Consistency on DAQ list level EVENT Consistency on Event Channel Level

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** Maximum amount of DAQ lists that are handled by this event channel.

**Link time** –

**Post-build time** –

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

52 of 70 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

<span id="page-51-0"></span>ODT Consistency on ODT level (default value).

**SWS Item [ECUC\_Xcp\_00154] Parameter Name** XcpEventChannelPriority **Parent Container** [XcpEventChannel](#page-50-1)

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Xcp\_00173] Parameter Name** XcpEventChannelTimeCycle

**Parent Container** [XcpEventChannel](#page-50-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Xcp\_00174] Parameter Name** XcpEventChannelTimeUnit

**Parent Container** [XcpEventChannel](#page-50-1)

**Type** EcucEnumerationParamDef

**Multiplicity** 0..1

**Range**

**Description** Priority of the event channel

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** The event channel time cycle indicates which sampling period is used to process this event channel. A value of 0 means 'Not cyclic'.

**Link time** –

**Post-build time** –

**Description** This configuration parameter indicates the unit of the event channel time cycle.

**Pre-compile time** X All Variants

TIMESTAMP\_UNIT\_100MS Unit is 100 millisecond. TIMESTAMP\_UNIT\_100NS Unit is 100 nanosecond. TIMESTAMP\_UNIT\_100PS Unit is 100 picosecond. TIMESTAMP\_UNIT\_100US Unit is 100 microsecond. TIMESTAMP\_UNIT\_10MS Unit is 10 millisecond. TIMESTAMP\_UNIT\_10NS Unit is 10 nanosecond. TIMESTAMP\_UNIT\_10PS Unit is 10 picosecond. TIMESTAMP\_UNIT\_10US Unit is 10 microsecond. TIMESTAMP\_UNIT\_1MS Unit is 1 millisecond. TIMESTAMP\_UNIT\_1NS Unit is 1 nonasecond.

TIMESTAMP\_UNIT\_1PS Unit is 1 picosecond.

5

53 of 70 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

**Type** EcucIntegerParamDef

4 TIMESTAMP\_UNIT\_1S Unit is 1 second. TIMESTAMP\_UNIT\_1US Unit is 1 microsecond.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** This configuration parameter indicates what kind of DAQ list can be allocated to this

event channel.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: Dependent on the Parameter EventChannelTimeCycle. When this parameter is set to 0, the entire event channel time unit parameter shall be ignored.

<span id="page-53-0"></span>DAQ only DAQ supported (default value).

STIM only STIM supported

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

54 of 70 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

**Description** References all DAQ lists that are trigged by this event channel.

DAQ\_STIM Both DAQ and STIM supported (Simultaneously).

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** [DAQ](#page-53-0) **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Xcp\_00151]**

**Parent Container** [XcpEventChannel](#page-50-1)

**Type** Reference to [XcpDaqList](#page-44-1)

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**Parameter Name** XcpEventChannelTriggeredDaqListRef

**Value Configuration Class**

**Range**

**SWS Item [ECUC\_Xcp\_00172] Parameter Name** XcpEventChannelType **Parent Container** [XcpEventChannel](#page-50-1)

**Type** EcucEnumerationParamDef

**Multiplicity Configuration Class**

**Value Configuration Class**

XcpEventChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

+container

XcpEventChannelType: EcucEnumerationParamDef lowerMultiplicity = 1 upperMultiplicity = 1 defaultValue = DAQ

+parameter

XcpEventChannelMaxDaqList: EcucIntegerParamDef

> DAQ: EcucEnumerationLiteralDef

DAQ\_STIM: EcucEnumerationLiteralDef

**Figure 10.3: Diagram XcpChannel**

55 of 70 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

STIM: EcucEnumerationLiteralDef

XcpEventChannelPriority: EcucIntegerParamDef

XcpEventChannelNumber: EcucIntegerParamDef

+parameter

+parameter

XcpEventChannelTimeCycle: EcucIntegerParamDef

XcpEventChannelTriggeredDaqListRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

XcpDaqList: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

XcpEventChannelConsistency: EcucEnumerationParamDef lowerMultiplicity = 1 upperMultiplicity = 1 defaultValue = ODT

XcpEventChannelTimeUnit: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 255

min = 0 max = 255

min = 0 max = 65534 symbolicNameValue = true

+parameter

+subContainer

+reference

+parameter

+parameter

+parameter

+literal

+literal

+literal

min = 0 max = 255 lowerMultiplicity = 1 upperMultiplicity = 1

XcpConfig: EcucParamConfContainerDef

Xcp: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1 AUTOSAR CP R23-11

ODT: EcucEnumerationLiteralDef

DAQ: EcucEnumerationLiteralDef

EVENT: EcucEnumerationLiteralDef

TIMESTAMP\_UNIT\_1PS: EcucEnumerationLiteralDef

TIMESTAMP\_UNIT\_10PS: EcucEnumerationLiteralDef

TIMESTAMP\_UNIT\_1NS: EcucEnumerationLiteralDef

TIMESTAMP\_UNIT\_100PS: EcucEnumerationLiteralDef

TIMESTAMP\_UNIT\_10NS: EcucEnumerationLiteralDef

TIMESTAMP\_UNIT\_100NS: EcucEnumerationLiteralDef

TIMESTAMP\_UNIT\_1US: EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

TIMESTAMP\_UNIT\_10US: EcucEnumerationLiteralDef

TIMESTAMP\_UNIT\_100US: EcucEnumerationLiteralDef

TIMESTAMP\_UNIT\_1MS: EcucEnumerationLiteralDef

TIMESTAMP\_UNIT\_10MS: EcucEnumerationLiteralDef

TIMESTAMP\_UNIT\_100MS: EcucEnumerationLiteralDef

TIMESTAMP\_UNIT\_1S: EcucEnumerationLiteralDef

XcpRxPduRef: EcucReferenceDef

+destination

+destination

min = 0 max = 65535 withAuto = true symbolicNameValue = true

+parameter

+reference

XcpRxPduId: EcucIntegerParamDef

XcpTxPduRef: EcucReferenceDef

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

min = 0 max = 65535 withAuto = true symbolicNameValue = true

+parameter

+reference

XcpTxPduId: EcucIntegerParamDef

<span id="page-55-0"></span>**10.2.9 XcpPdu**

**Container Choices**

<span id="page-55-1"></span>**10.2.10 XcpRxPdu**

**Configuration Parameters**

**SWS Item [ECUC\_Xcp\_00100]**

XcpConfig: EcucParamConfContainerDef

+container

Xcp: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

XcpPdu: EcucChoiceContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

**SWS Item [ECUC\_Xcp\_00105]**

**Description** This container specifies received PDUs.

**Container Name** XcpRxPdu **Parent Container** [XcpPdu](#page-55-2)

<span id="page-55-2"></span>PDU.

**Container Name Multiplicity Scope / Dependency**

+subContainer +choice

[XcpRxPdu](#page-55-3) 0..1 This container specifies received PDUs. [XcpTxPdu](#page-56-1) 0..1 This container specifies transmission PDUs.

**Description** Contains PDU information. A PDU may be either a transmission PDU or a reception

XcpTxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

XcpRxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-55-3"></span>**Figure 10.4: Diagram XcpPdu**

56 of 70 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

+choice

**Choice Container Name** XcpPdu **Parent Container** [XcpConfig](#page-43-1)

**SWS Item [ECUC\_Xcp\_00106]**

**Description** ID of the PDU that will be received via a Xcp\_<module>RxIndication.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**Link time** –

**Description** The PDU identifier, which has to be used by the lower layer BSW module for Tx Confirmations or TriggerTransmits.

5

57 of 70 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

withAuto = true

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-56-1"></span>**Post-build time** X VARIANT-POST-BUILD

**Parameter Name** XcpRxPduId **Parent Container** [XcpRxPdu](#page-55-3)

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Xcp\_00107] Parameter Name** XcpRxPduRef **Parent Container** [XcpRxPdu](#page-55-3)

**Type** Reference to Pdu

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Xcp\_00101]**

**SWS Item [ECUC\_Xcp\_00103]**

**Parameter Name** XcpTxPduId **Parent Container** [XcpTxPdu](#page-56-1)

**Multiplicity** 1

**Description** This container specifies transmission PDUs.

**Container Name** XcpTxPdu **Parent Container** [XcpPdu](#page-55-2)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Description** – **Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**No Included Containers**

<span id="page-56-0"></span>**10.2.11 XcpTxPdu**

**Configuration Parameters**

**Value Configuration Class**

4

**Link time** –

**Post-build time** –

**Link time** –

**Description** This container represents the configuration of the communication channel of XCP.

**Link time** –

58 of 70 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

withAuto = true

**Description** Reference to the external PDU definition.

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-57-1"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Xcp\_00104] Parameter Name** XcpTxPduRef **Parent Container** [XcpTxPdu](#page-56-1)

**Type** Reference to Pdu

**Scope / Dependency** scope: ECU

<span id="page-57-0"></span>**10.2.12 XcpCommunicationChannel**

**SWS Item [ECUC\_Xcp\_00183] Container Name** XcpCommunicationChannel

**SWS Item [ECUC\_Xcp\_00185] Parameter Name** XcpChannelRxPduRef **Parent Container** [XcpCommunicationChannel](#page-57-1)

**Type** Reference to [XcpRxPdu](#page-55-3)

**Description** Optional reference to the XCP Rx PDU.

**Parent Container** [XcpConfig](#page-43-1)

**Multiplicity** 0..1

**Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**Value Configuration Class**

**Value Configuration Class**

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Link time** –

**Link time** –

59 of 70 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

**Description** Reference to the ComM channel the PDUs belong to.

**SWS Item [ECUC\_Xcp\_00184] Parameter Name** XcpChannelTxPduRef **Parent Container** [XcpCommunicationChannel](#page-57-1) **Description** Reference to the XCP Tx PDU.

**Type** Reference to [XcpTxPdu](#page-56-1)

**Multiplicity** 1

**Post-Build Variant Value** true

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**No Included Containers**

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Xcp\_00186] Parameter Name** XcpComMChannelRef **Parent Container** [XcpCommunicationChannel](#page-57-1)

**Type** Reference to ComMChannel

**Value Configuration Class**

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

+destination

Xcp: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

XcpConfig: EcucParamConfContainerDef

+container

XcpCommunicationChannel: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

<span id="page-59-0"></span>**10.2.13 XcpPageSwitching**

**Configuration Parameters**

**Included Containers**

**SWS Item [ECUC\_Xcp\_00187] Container Name** XcpPageSwitching

**Parent Container** [XcpConfig](#page-43-1)

+subContainer

XcpChannelTxPduRef: EcucReferenceDef

XcpComMChannelRef:

+reference

+reference

+reference

EcucReferenceDef ComMChannel:

+destination

+destination

**Figure 10.5: Diagram XcpCommunicationChannel**

+destination

XcpChannelRxPduRef: EcucReferenceDef upperMultiplicity = 1 lowerMultiplicity = 0

**Description** This container represents configuration of the page switching feature.

[XcpSegment](#page-60-1) 0..\* This container represents configuration of the page switching

60 of 70 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

<span id="page-59-1"></span>segment element.

**Container Name Multiplicity Scope / Dependency**

XcpTxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

XcpTxPduRef: EcucReferenceDef

+reference

XcpRxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

XcpRxPduRef: EcucReferenceDef

+reference

EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 256

XcpWorkingPageAddress: EcucLinkerSymbolDef lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

<span id="page-60-1"></span>**Figure 10.6: Diagram XcpPageSwitching**

**Description** This container represents configuration of the page switching segment element.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

61 of 70 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

**Description** Memory address of the reference page (Page ID = 0).

+parameter

XcpSegmentLength: EcucIntegerParamDef lowerMultiplicity = 1 upperMultiplicity = 1

XcpPage: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 254

+subContainer +parameter

XcpReferencePageAddress: EcucLinkerSymbolDef lowerMultiplicity = 1 upperMultiplicity = 1

XcpSegment: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

XcpPageSwitching: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-60-0"></span>**10.2.14 XcpSegment**

**Configuration Parameters**

**SWS Item [ECUC\_Xcp\_00188] Container Name** XcpSegment **Parent Container** [XcpPageSwitching](#page-59-1)

**SWS Item [ECUC\_Xcp\_00189] Parameter Name** XcpReferencePageAddress

**Type** EcucLinkerSymbolDef

**Parent Container** [XcpSegment](#page-60-1)

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **maxLength** – **minLength** – **Regular Expression** –

**Value Configuration Class**

+subContainer

+subContainer

XcpConfig: EcucParamConfContainerDef

+container

Xcp: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1 AUTOSAR CP R23-11

XcpPageAddress: EcucLinkerSymbolDef lowerMultiplicity = 1 upperMultiplicity = 1

**SWS Item [ECUC\_Xcp\_00191] Parameter Name** XcpSegmentLength **Parent Container** [XcpSegment](#page-60-1)

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Multiplicity** 1

**Default value** –

**Scope / Dependency** scope: local

**Parent Container** [XcpSegment](#page-60-1)

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Xcp\_00192]**

**SWS Item [ECUC\_Xcp\_00193] Parameter Name** XcpPageAddress

**Container Name** XcpPage **Parent Container** [XcpSegment](#page-60-1)

**Parent Container** [XcpPage](#page-61-1)

**Multiplicity** 1

**Default value** – **maxLength** – **minLength** – **Regular Expression** –

**Value Configuration Class**

**Included Containers**

<span id="page-61-0"></span>**10.2.15 XcpPage**

**Configuration Parameters**

**SWS Item [ECUC\_Xcp\_00190] Parameter Name** XcpWorkingPageAddress

**Type** EcucLinkerSymbolDef

**Value Configuration Class**

**Description** Length of the segment in bytes.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

[XcpPage](#page-61-1) 0..254 This container represents configuration of the optional page element.

**Description** This container represents configuration of the optional page element.

<span id="page-61-1"></span>5

62 of 70 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

**Link time** –

**Post-build time** –

**Description** Memory address address of the working page (Page ID = 1).

**Container Name Multiplicity Scope / Dependency**

4

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

63 of 70 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

**Description** Memory address of the optional page (Page ID = 2 ... 255).

For details refer to the chapter 10.3 "Published Information" in [\[2\]](#page-9-4).

**Multiplicity** 1

**Default value** – **maxLength** – **minLength** – **Regular Expression** –

**Scope / Dependency** scope: local

<span id="page-62-0"></span>**10.3 Published Information**

**Value Configuration Class**

**No Included Containers**

**Type** EcucLinkerSymbolDef

<span id="page-63-0"></span>**A Not applicable requirements**

*[29008\)](#page-14-9)*

<span id="page-63-1"></span>**[SWS\_Xcp\_NA\_00999]** dThese requirements are not applicable to this specification.c*(SRS\_BSW\_00171, SRS\_BSW\_00170, SRS\_BSW\_00375, SRS\_BSW\_00416, SRS\_BSW\_00168, SRS\_BSW\_00423, SRS\_BSW\_00425, SRS\_BSW\_00426, SRS\_- BSW\_00427, SRS\_BSW\_00428, SRS\_BSW\_00432, SRS\_BSW\_00336, SRS\_- BSW\_00417, SRS\_BSW\_00161, SRS\_BSW\_00162, SRS\_BSW\_00005, SRS\_- BSW\_00415, SRS\_BSW\_00164, SRS\_BSW\_00325, SRS\_BSW\_00413, SRS\_- BSW\_00347, SRS\_BSW\_00335, SRS\_BSW\_00410, SRS\_BSW\_00314, SRS\_- BSW\_00328, SRS\_BSW\_00312, SRS\_BSW\_00006, SRS\_BSW\_00377, SRS\_- BSW\_00306, SRS\_BSW\_00309, SRS\_BSW\_00360, SRS\_BSW\_00330, SRS\_- BSW\_00331, SRS\_BSW\_00009, SRS\_BSW\_00401, SRS\_BSW\_00172, SRS\_- BSW\_00010, SRS\_BSW\_00333, SRS\_BSW\_00321, SRS\_BSW\_00341, [SRS\\_Xcp\\_-](#page-14-9)*

64 of 70 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

<span id="page-64-0"></span>**B Change history of AUTOSAR traceable items**

links in the document.

**TOSAR Release R22-11**

**Number Heading**

[\[SWS\\_Xcp\\_00102\]](#page-33-4) [\[SWS\\_Xcp\\_00103\]](#page-33-5) [\[SWS\\_Xcp\\_00104\]](#page-33-6) [\[SWS\\_Xcp\\_00105\]](#page-33-7) [\[SWS\\_Xcp\\_00501\]](#page-12-4) [\[SWS\\_Xcp\\_00701\]](#page-16-1) [\[SWS\\_Xcp\\_00702\]](#page-16-2) [\[SWS\\_Xcp\\_00703\]](#page-16-3) [\[SWS\\_Xcp\\_00705\]](#page-16-4) [\[SWS\\_Xcp\\_00706\]](#page-16-6) [\[SWS\\_Xcp\\_00707\]](#page-16-5) [\[SWS\\_Xcp\\_00708\]](#page-17-12) [\[SWS\\_Xcp\\_00709\]](#page-17-5) [\[SWS\\_Xcp\\_00710\]](#page-19-5) [\[SWS\\_Xcp\\_00711\]](#page-17-13) [\[SWS\\_Xcp\\_00712\]](#page-17-1) [\[SWS\\_Xcp\\_00713\]](#page-17-3) [\[SWS\\_Xcp\\_00714\]](#page-17-2) [\[SWS\\_Xcp\\_00715\]](#page-18-3) [\[SWS\\_Xcp\\_00716\]](#page-18-4) [\[SWS\\_Xcp\\_00718\]](#page-18-5) [\[SWS\\_Xcp\\_00719\]](#page-18-2) [\[SWS\\_Xcp\\_00720\]](#page-18-1) [\[SWS\\_Xcp\\_00721\]](#page-18-6) [\[SWS\\_Xcp\\_00722\]](#page-18-7) [\[SWS\\_Xcp\\_00723\]](#page-18-8) [\[SWS\\_Xcp\\_00724\]](#page-18-9)

<span id="page-64-2"></span>**B.1.1 Added Specification Items in R22-11**

Please note that the lists in this chapter also include traceable items that have been removed from the specification in a later version. These items do not appear as hyper-

<span id="page-64-1"></span>**B.1 Traceable item history of this document according to AU-**

5

65 of 70 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

4

[\[SWS\\_Xcp\\_00801\]](#page-22-5) Definition of imported datatypes of module Xcp

[\[SWS\\_Xcp\\_00807\]](#page-24-2) Definition of API function Xcp\_GetVersionInfo

[\[SWS\\_Xcp\\_00832\]](#page-28-6) Definition of optional interfaces in module Xcp

[\[SWS\\_Xcp\\_00835\]](#page-27-3) Definition of callback function Xcp\_<Lo>TriggerTransmit

[\[SWS\\_Xcp\\_00844\]](#page-24-6) Definition of callback function Xcp\_SetTransmissionMode

5

66 of 70 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

[\[SWS\\_Xcp\\_00813\]](#page-25-3) Definition of callback function Xcp\_<Lo>RxIndication [\[SWS\\_Xcp\\_00814\]](#page-26-2) Definition of callback function Xcp\_<Lo>TxConfirmation [\[SWS\\_Xcp\\_00823\]](#page-28-4) Definition of scheduled function Xcp\_MainFunction

[\[SWS\\_Xcp\\_00803\]](#page-23-3) Definition of API function Xcp\_Init

**Number Heading**

[\[SWS\\_Xcp\\_00725\]](#page-18-10) [\[SWS\\_Xcp\\_00726\]](#page-18-11) [\[SWS\\_Xcp\\_00728\]](#page-18-12) [\[SWS\\_Xcp\\_00729\]](#page-18-13) [\[SWS\\_Xcp\\_00730\]](#page-19-6) [\[SWS\\_Xcp\\_00731\]](#page-19-7) [\[SWS\\_Xcp\\_00732\]](#page-19-8) [\[SWS\\_Xcp\\_00733\]](#page-19-4) [\[SWS\\_Xcp\\_00734\]](#page-19-3) [\[SWS\\_Xcp\\_00735\]](#page-19-9) [\[SWS\\_Xcp\\_00736\]](#page-19-10) [\[SWS\\_Xcp\\_00737\]](#page-19-11) [\[SWS\\_Xcp\\_00738\]](#page-19-12) [\[SWS\\_Xcp\\_00739\]](#page-19-13) [\[SWS\\_Xcp\\_00740\]](#page-19-14) [\[SWS\\_Xcp\\_00741\]](#page-19-2) [\[SWS\\_Xcp\\_00742\]](#page-20-7) [\[SWS\\_Xcp\\_00761\]](#page-17-6) [\[SWS\\_Xcp\\_00763\]](#page-20-6) [\[SWS\\_Xcp\\_00766\]](#page-17-7) [\[SWS\\_Xcp\\_00768\]](#page-17-14)

[\[SWS\\_Xcp\\_00802\]](#page-23-6)

[\[SWS\\_Xcp\\_00824\]](#page-28-5) [\[SWS\\_Xcp\\_00825\]](#page-24-5)

[\[SWS\\_Xcp\\_00836\]](#page-25-4) [\[SWS\\_Xcp\\_00840\]](#page-26-3) [\[SWS\\_Xcp\\_00841\]](#page-26-4) [\[SWS\\_Xcp\\_00842\]](#page-27-4) [\[SWS\\_Xcp\\_00843\]](#page-27-5)

4

**Table B.1: Added Specification Items in R22-11**

67 of 70 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

**Number Heading**

[\[SWS\\_Xcp\\_00847\]](#page-25-5) [\[SWS\\_Xcp\\_00848\]](#page-25-6) [\[SWS\\_Xcp\\_00849\]](#page-25-7) [\[SWS\\_Xcp\\_00850\]](#page-25-8) [\[SWS\\_Xcp\\_00852\]](#page-17-8) [\[SWS\\_Xcp\\_00853\]](#page-17-4) [\[SWS\\_Xcp\\_00854\]](#page-17-9) [\[SWS\\_Xcp\\_00855\]](#page-17-10) [\[SWS\\_Xcp\\_00856\]](#page-17-11)

[\[SWS\\_Xcp\\_00859\]](#page-17-15)

[\[SWS\\_Xcp\\_NA\\_-](#page-63-1)

[00999\]](#page-63-1)

none

none

[\[SWS\\_Xcp\\_00845\]](#page-22-6) Definition of datatype Xcp\_ConfigType

[\[SWS\\_Xcp\\_00846\]](#page-23-7) Definition of datatype Xcp\_TransmissionModeType

[\[SWS\\_Xcp\\_00857\]](#page-20-8) Definiton of development errors in module Xcp

[\[SWS\\_Xcp\\_91001\]](#page-28-7) Definition of mandatory interfaces in module Xcp

<span id="page-66-0"></span>**B.1.2 Changed Specification Items in R22-11**

<span id="page-66-1"></span>**B.1.3 Deleted Specification Items in R22-11**

<span id="page-67-0"></span>**B.2 Traceable item history of this document according to AU-**

5

68 of 70 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

**TOSAR Release R23-11**

**Number Heading**

[\[SWS\\_Xcp\\_00102\]](#page-33-4) [\[SWS\\_Xcp\\_00103\]](#page-33-5) [\[SWS\\_Xcp\\_00104\]](#page-33-6) [\[SWS\\_Xcp\\_00105\]](#page-33-7) [\[SWS\\_Xcp\\_00501\]](#page-12-4) [\[SWS\\_Xcp\\_00701\]](#page-16-1) [\[SWS\\_Xcp\\_00702\]](#page-16-2) [\[SWS\\_Xcp\\_00703\]](#page-16-3) [\[SWS\\_Xcp\\_00705\]](#page-16-4) [\[SWS\\_Xcp\\_00706\]](#page-16-6) [\[SWS\\_Xcp\\_00707\]](#page-16-5) [\[SWS\\_Xcp\\_00708\]](#page-17-12) [\[SWS\\_Xcp\\_00709\]](#page-17-5) [\[SWS\\_Xcp\\_00710\]](#page-19-5) [\[SWS\\_Xcp\\_00711\]](#page-17-13) [\[SWS\\_Xcp\\_00712\]](#page-17-1) [\[SWS\\_Xcp\\_00713\]](#page-17-3) [\[SWS\\_Xcp\\_00714\]](#page-17-2) [\[SWS\\_Xcp\\_00715\]](#page-18-3) [\[SWS\\_Xcp\\_00716\]](#page-18-4) [\[SWS\\_Xcp\\_00718\]](#page-18-5) [\[SWS\\_Xcp\\_00719\]](#page-18-2) [\[SWS\\_Xcp\\_00720\]](#page-18-1) [\[SWS\\_Xcp\\_00721\]](#page-18-6) [\[SWS\\_Xcp\\_00722\]](#page-18-7) [\[SWS\\_Xcp\\_00723\]](#page-18-8) [\[SWS\\_Xcp\\_00724\]](#page-18-9) [\[SWS\\_Xcp\\_00725\]](#page-18-10) [\[SWS\\_Xcp\\_00726\]](#page-18-11) [\[SWS\\_Xcp\\_00728\]](#page-18-12) [\[SWS\\_Xcp\\_00729\]](#page-18-13) [\[SWS\\_Xcp\\_00730\]](#page-19-6) [\[SWS\\_Xcp\\_00731\]](#page-19-7)

<span id="page-67-1"></span>**B.2.1 Added Specification Items in R23-11**

4

[\[SWS\\_Xcp\\_00801\]](#page-22-5) Definition of imported datatypes of module Xcp

[\[SWS\\_Xcp\\_00807\]](#page-24-2) Definition of API function Xcp\_GetVersionInfo

[\[SWS\\_Xcp\\_00832\]](#page-28-6) Definition of optional interfaces in module Xcp

[\[SWS\\_Xcp\\_00845\]](#page-22-6) Definition of datatype Xcp\_ConfigType

[\[SWS\\_Xcp\\_00835\]](#page-27-3) Definition of callback function Xcp\_<Lo>TriggerTransmit

[\[SWS\\_Xcp\\_00844\]](#page-24-6) Definition of callback function Xcp\_SetTransmissionMode

5

69 of 70 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

[\[SWS\\_Xcp\\_00846\]](#page-23-7) Definition of datatype Xcp\_TransmissionModeType

[\[SWS\\_Xcp\\_00813\]](#page-25-3) Definition of callback function Xcp\_<Lo>RxIndication [\[SWS\\_Xcp\\_00814\]](#page-26-2) Definition of callback function Xcp\_<Lo>TxConfirmation [\[SWS\\_Xcp\\_00823\]](#page-28-4) Definition of scheduled function Xcp\_MainFunction

[\[SWS\\_Xcp\\_00803\]](#page-23-3) Definition of API function Xcp\_Init

**Number Heading**

[\[SWS\\_Xcp\\_00732\]](#page-19-8) [\[SWS\\_Xcp\\_00733\]](#page-19-4) [\[SWS\\_Xcp\\_00734\]](#page-19-3) [\[SWS\\_Xcp\\_00735\]](#page-19-9) [\[SWS\\_Xcp\\_00736\]](#page-19-10) [\[SWS\\_Xcp\\_00737\]](#page-19-11) [\[SWS\\_Xcp\\_00738\]](#page-19-12) [\[SWS\\_Xcp\\_00739\]](#page-19-13) [\[SWS\\_Xcp\\_00740\]](#page-19-14) [\[SWS\\_Xcp\\_00741\]](#page-19-2) [\[SWS\\_Xcp\\_00742\]](#page-20-7) [\[SWS\\_Xcp\\_00761\]](#page-17-6) [\[SWS\\_Xcp\\_00763\]](#page-20-6) [\[SWS\\_Xcp\\_00766\]](#page-17-7) [\[SWS\\_Xcp\\_00768\]](#page-17-14)

[\[SWS\\_Xcp\\_00802\]](#page-23-6)

[\[SWS\\_Xcp\\_00824\]](#page-28-5) [\[SWS\\_Xcp\\_00825\]](#page-24-5)

[\[SWS\\_Xcp\\_00836\]](#page-25-4) [\[SWS\\_Xcp\\_00840\]](#page-26-3) [\[SWS\\_Xcp\\_00841\]](#page-26-4) [\[SWS\\_Xcp\\_00842\]](#page-27-4) [\[SWS\\_Xcp\\_00843\]](#page-27-5)

[\[SWS\\_Xcp\\_00847\]](#page-25-5) [\[SWS\\_Xcp\\_00848\]](#page-25-6) [\[SWS\\_Xcp\\_00849\]](#page-25-7) [\[SWS\\_Xcp\\_00850\]](#page-25-8)

4

**Table B.2: Added Specification Items in R23-11**

70 of 70 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

[\[SWS\\_Xcp\\_00857\]](#page-20-8) Definiton of development errors in module Xcp

[\[SWS\\_Xcp\\_91001\]](#page-28-7) Definition of mandatory interfaces in module Xcp

<span id="page-69-0"></span>**B.2.2 Changed Specification Items in R23-11**

<span id="page-69-1"></span>**B.2.3 Deleted Specification Items in R23-11**

**Number Heading**

[\[SWS\\_Xcp\\_00852\]](#page-17-8) [\[SWS\\_Xcp\\_00853\]](#page-17-4) [\[SWS\\_Xcp\\_00854\]](#page-17-9) [\[SWS\\_Xcp\\_00855\]](#page-17-10) [\[SWS\\_Xcp\\_00856\]](#page-17-11)

[\[SWS\\_Xcp\\_00859\]](#page-17-15)

[\[SWS\\_Xcp\\_NA\\_-](#page-63-1)

[00999\]](#page-63-1)

none

none