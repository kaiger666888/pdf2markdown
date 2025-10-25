• adapted interaction with lower layer to

• Removed all HandleId configuration

• Improve the structure of the 'error

• Changed Document Status from Final to

• Update XCP on CAN version to support

**Document Title** Specification of Module XCP

**Document Change History**

LSduR

parameters

sections'

published

CAN FD

• Editorial changes

XcpChannel

5

1 of 88 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

• Update development errors

• Adapt XCP with CAN return types

• Add new configuration container

• Editorial changes

• No content changes

• No content changes

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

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

2 of 88 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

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

3 of 88 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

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

4 of 88 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-7-0) 8

[2 Acronyms and Abbreviations](#page-8-0) 9

[3 Related documentation](#page-9-0) 10

[4 Constraints and assumptions](#page-11-0) 12

[5 Dependencies to other modules](#page-12-0) 13

[6 Requirements Tracing](#page-14-0) 15

[7 Functional specification](#page-17-0) 18

[8 API specification](#page-27-0) 28

5 of 88 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

[8.1 Imported types](#page-27-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [8.2 Type definitions](#page-27-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [8.2.1 Xcp\\_ConfigType](#page-27-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 28

[7.1 XCP on CAN](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.2 XCP on FlexRay](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.3 XCP on Ethernet](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.4 General Requirements](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.5 Error Classification](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [7.5.1 Development Errors](#page-25-1) . . . . . . . . . . . . . . . . . . . . . . . . 26 [7.5.2 Runtime Errors](#page-25-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [7.5.3 Transient Faults](#page-25-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [7.5.4 Production Errors](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . . . 27 [7.5.5 Extended Production Errors](#page-26-1) . . . . . . . . . . . . . . . . . . . . 27 [7.6 Version checking](#page-26-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [7.7 Security Events](#page-26-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27

[3.1 Input documents & related standards and norms](#page-9-1) . . . . . . . . . . . . . 10 [3.2 Related specification](#page-10-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11

[4.1 Limitations](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.2 Applicability to car domains](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . . 12

[5.1 AUTOSAR RTE \(BSW Scheduler\)](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . 13 [5.2 AUTOSAR PDU Routing module \(PduR\)](#page-12-2) . . . . . . . . . . . . . . . . . . 13 [5.3 AUTOSAR FlexRay Interface](#page-12-3) . . . . . . . . . . . . . . . . . . . . . . . . 13 [5.4 AUTOSAR CAN Interface](#page-12-4) . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [5.5 AUTOSAR SocketAdaptor](#page-12-5) . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [5.6 AUTOSAR RTE](#page-12-6) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [5.7 AUTOSAR OS](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [5.8 AUTOSAR Diagnostic Event Manager](#page-13-1) . . . . . . . . . . . . . . . . . . . 14 [5.9 AUTOSAR Default Error Tracer](#page-13-2) . . . . . . . . . . . . . . . . . . . . . . . 14 [5.10 File structure](#page-13-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [5.10.1 Code file structure](#page-13-4) . . . . . . . . . . . . . . . . . . . . . . . . . 14

**Contents**

[8.2.2 Xcp\\_Transmission Mode Type](#page-28-0) . . . . . . . . . . . . . . . . . . 29 [8.3 Function definitions](#page-28-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [8.3.1 Xcp\\_Init](#page-28-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [8.3.2 Xcp\\_GetVersionInfo](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . . 30 [8.3.3 Xcp\\_SetTransmissionMode](#page-29-1) . . . . . . . . . . . . . . . . . . . . 30 [8.4 Callback notifications](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [8.4.1 Xcp\\_RxIndication](#page-30-1) . . . . . . . . . . . . . . . . . . . . . . . . . 31 [8.4.2 Xcp\\_TxConfirmation](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . . 33 [8.4.3 Xcp\\_TriggerTransmit](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . . . 34 [8.5 Scheduled functions](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [8.5.1 Xcp\\_MainFunction](#page-35-1) . . . . . . . . . . . . . . . . . . . . . . . . . 36 [8.6 Expected interfaces](#page-35-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [8.6.1 Mandatory interfaces](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . . 37 [8.6.2 Optional interfaces](#page-36-1) . . . . . . . . . . . . . . . . . . . . . . . . . 37 [8.6.3 Configurable interfaces](#page-36-2) . . . . . . . . . . . . . . . . . . . . . . 37

[9 Sequence diagrams](#page-37-0) 38

[10 Configuration specification](#page-40-0) 41

6 of 88 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

[10.1 How to read this chapter](#page-40-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 41 [10.2 Containers and configuration parameters](#page-40-2) . . . . . . . . . . . . . . . . . . 41 [10.2.1 Xcp](#page-41-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [10.2.2 XcpGeneral](#page-41-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [10.2.3 XcpConfig](#page-53-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 54 [10.2.4 XcpDaqList](#page-54-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 55 [10.2.5 XcpDto](#page-56-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 57 [10.2.6 XcpOdt](#page-58-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 59 [10.2.7 XcpOdtEntry](#page-59-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 60 [10.2.8 XcpEventChannel](#page-62-0) . . . . . . . . . . . . . . . . . . . . . . . . . 63 [10.2.9 XcpPdu](#page-69-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 70 [10.2.10 XcpRxPdu](#page-69-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 70 [10.2.11 XcpTxPdu](#page-71-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 72 [10.2.12 XcpCommunicationChannel](#page-72-0) . . . . . . . . . . . . . . . . . . . 73 [10.2.13 XcpPageSwitching](#page-74-0) . . . . . . . . . . . . . . . . . . . . . . . . . 75 [10.2.14 XcpSegment](#page-75-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 76 [10.2.15 XcpPage](#page-77-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 78 [10.3 Published Information](#page-78-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 79

[9.1 XCP on FlexRay](#page-37-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 38 [9.1.1 Xcp on FlexRay Transmit](#page-37-2) . . . . . . . . . . . . . . . . . . . . . 38 [9.1.2 Xcp on FlexRay Receive Indication](#page-37-3) . . . . . . . . . . . . . . . 38 [9.2 XCP on CAN](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 39 [9.2.1 Xcp on CAN Transmit](#page-38-1) . . . . . . . . . . . . . . . . . . . . . . . 39 [9.2.2 Xcp on CAN Receive Indication](#page-38-2) . . . . . . . . . . . . . . . . . 39 [9.3 XCP on Ethernet](#page-39-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 40 [9.3.1 Xcp on Ethernet Transmit](#page-39-1) . . . . . . . . . . . . . . . . . . . . . 40 [9.3.2 Xcp on Ethernet Receive Indication](#page-39-2) . . . . . . . . . . . . . . . 40

[A Not applicable requirements](#page-79-0) 80

[B Change history of AUTOSAR traceable items](#page-80-0) 81

[lease R22-11](#page-80-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 81 [B.1.1 Added Specification Items in R22-11](#page-80-2) . . . . . . . . . . . . . . . 81 [B.1.2 Changed Specification Items in R22-11](#page-82-0) . . . . . . . . . . . . . 83 [B.1.3 Deleted Specification Items in R22-11](#page-82-1) . . . . . . . . . . . . . . 83

[lease R23-11](#page-83-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 84 [B.2.1 Added Specification Items in R23-11](#page-83-1) . . . . . . . . . . . . . . . 84 [B.2.2 Changed Specification Items in R23-11](#page-85-0) . . . . . . . . . . . . . 86 [B.2.3 Deleted Specification Items in R23-11](#page-85-1) . . . . . . . . . . . . . . 86

[lease R24-11](#page-85-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 86 [B.3.1 Added Specification Items in R24-11](#page-85-3) . . . . . . . . . . . . . . . 86 [B.3.2 Changed Specification Items in R24-11](#page-86-0) . . . . . . . . . . . . . 87 [B.3.3 Deleted Specification Items in R24-11](#page-86-1) . . . . . . . . . . . . . . 87 [B.3.4 Added Constraints in R24-11](#page-86-2) . . . . . . . . . . . . . . . . . . . 87 [B.3.5 Changed Constraints in R24-11](#page-87-0) . . . . . . . . . . . . . . . . . 88 [B.3.6 Deleted Constraints in R24-11](#page-87-1) . . . . . . . . . . . . . . . . . . 88

[B.1 Traceable item history of this document according to AUTOSAR Re-](#page-80-1)

[B.2 Traceable item history of this document according to AUTOSAR Re-](#page-83-0)

[B.3 Traceable item history of this document according to AUTOSAR Re-](#page-85-2)

7 of 88 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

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

8 of 88 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

<span id="page-8-0"></span>**2 Acronyms and Abbreviations**

AUTOSAR AUTomotive Open System ARchitecture A2L File Extension for an ASAM 2MC Language File

DAQ Data AcQuisition, Data AcQuisition Packet

MCD Measurement Calibration and Diagnostics MISRA Motor Industry Software Reliability Association

SRS Software Requirements Specification

TCP/IP Transfer Control Protocol / Internet Protocol

UDP/IP User Datagram Protocol / Internet Protocol

DET Default Error Tracer (AUTOSAR BSW module)

**Table 2.1: Acronyms used in the scope of this Document**

9 of 88 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

not included in the [\[1,](#page-9-2) AUTOSAR glossary].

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

<http://www.asam.net>

<span id="page-9-5"></span>[4] Specification of PDU Router

AUTOSAR\_CP\_SWS\_BSWGeneral

AUTOSAR\_CP\_SWS\_PDURouter

AUTOSAR\_CP\_SWS\_LSduRouter

AUTOSAR\_CP\_RS\_BSWGeneral

<span id="page-9-8"></span>[7] Requirements on Module XCP AUTOSAR\_CP\_RS\_XCP

<span id="page-9-10"></span>[9] Specification of CAN Interface

<span id="page-9-12"></span>[11] Specification of FlexRay Interface

AUTOSAR\_CP\_SWS\_CANInterface

AUTOSAR\_CP\_SWS\_FlexRayInterface

AUTOSAR\_CP\_SWS\_SocketAdaptor

<http://www.asam.net>

<http://www.asam.net>

<http://www.asam.net>

<span id="page-9-14"></span>[13] Specification of Socket Adaptor

<span id="page-9-6"></span>[5] Specification of Linklayer Sdu Routing Module

<span id="page-9-7"></span>[6] General Requirements on Basic Software Modules

Transport-Layer-Specification\_XCPonCAN - Version 1.2

Transport-Layer-Specification\_XCPonFlexRay-Version 1.1

<span id="page-9-3"></span>[2] General Specification of Basic Software Modules

<span id="page-9-2"></span>[1] Glossary

<span id="page-9-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-9-4"></span>[3] ASAM XCP - The Universal Measurement and Calibration Protocol: ASAM\_XCP\_

<span id="page-9-9"></span>[8] ASAM XCP - Transport Layer Specification XCP on CAN: ASAM\_XCP\_Part3

<span id="page-9-11"></span>[10] ASAM XCP - Transport Layer Specification XCP on FlexRay: ASAM\_XCP\_Part3-

<span id="page-9-13"></span>[12] ASAM XCP - Transport Layer Specification XCP on Ethernet: ASAM\_XCP\_Part3- Transport-Layer-Specification\_XCPonEthernet (TCP\_IP&UDP\_IP) - Version 1.1

10 of 88 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

<span id="page-10-0"></span>**3.2 Related specification**

General], which is also valid for XCP.

quired specification for XCP.

AUTOSAR provides a General Specification on Basic Software modules [\[2,](#page-9-3) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

11 of 88 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

<span id="page-11-0"></span>**4 Constraints and assumptions**

The following XCP features are currently out of scope:

fication is not part of the AUTOSAR XCP module

For the communications bus LIN, no ASAM XCP is specified.

<span id="page-11-2"></span>**4.2 Applicability to car domains**

• The SET\_DAQ\_ID command according to the XCP CAN Transport Layer Speci-

• Currently, the AUTOSAR RTE does not offer APIs for direct communication with

• For further details concerning the supported feature set, please refer to [\[3\]](#page-9-4)

12 of 88 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

• NAX is only configurable through the ASAM configuration file A2L.

<span id="page-11-1"></span>**4.1 Limitations**

XCP

Please note:

n/a

<span id="page-12-0"></span>**5 Dependencies to other modules**

<span id="page-12-1"></span>**5.1 AUTOSAR RTE (BSW Scheduler)**

<span id="page-12-3"></span>**5.3 AUTOSAR FlexRay Interface**

<span id="page-12-4"></span>**5.4 AUTOSAR CAN Interface**

<span id="page-12-5"></span>**5.5 AUTOSAR SocketAdaptor**

<span id="page-12-6"></span>**5.6 AUTOSAR RTE**

use the double pointered method

<span id="page-12-2"></span>**5.2 AUTOSAR PDU Routing module (PduR)**

cyclic processes of the Xcp.

Bus interfaces.

This section describes the relations to other modules and files within the AUTOSAR basic software architecture. It contains brief descriptions of configuration information

The BSW Scheduler calls the main functions of the Xcp, which are necessary for the

The PDU Routing module (PduR) [\[4\]](#page-9-5) is the lower layer module of the XCP module for the data flow. Please note: The Linklayer Sdu Routing Module (LSduR) [\[5\]](#page-9-6) is the lower layer of the PduR. XCP data are excanged via the PduR and LSduR with the according

The FlexRay Interface is used to transmit and receive XCP PDUs via FlexRay.

The CAN Interface is used to transmit and receive XCP PDUs via CAN.

The SocketAdaptor is used to transmit and receive XCP PDUs via Ethernet.

The RTE is used for copying calibration parameters from ROM/FLASH to RAM and to

13 of 88 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

and services, which are required by the XCP module from other modules.

In order to be able to use the time stamped feature of XCP, an AUTOSAR OS Counter

In order to be able to report production errors, the XCP has to have access to the

In order to be able to report default errors, the XCP has to have access to the error

*Upstream requirements:* [SRS\\_BSW\\_00419,](#page-15-0) [SRS\\_BSW\\_00383,](#page-14-1) [SRS\\_BSW\\_00346,](#page-14-2) [SRS\\_BSW\\_-](#page-14-3)

dThe code file structure shall not be defined within this specification completely. At this point it shall be pointed out that the code-file structure shall include the following files

These files shall contain all link time and post-build time configurable parameters.

14 of 88 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

<span id="page-13-1"></span>**5.8 AUTOSAR Diagnostic Event Manager**

<span id="page-13-2"></span>**5.9 AUTOSAR Default Error Tracer**

[00380](#page-14-3)

• Xcp.c - general source code file of the module XCP

• Xcp\_Cfg.c - for pre-compile time configurable parameters

• Xcp\_PBcfg.c - for post build time configurable parameters.

• Xcp\_Lcfg.c - for link time configurable parameters and

<span id="page-13-0"></span>**5.7 AUTOSAR OS**

Diagnostic Event Manager.

hook of the Default Error Tracer.

<span id="page-13-3"></span>**5.10 File structure**

<span id="page-13-5"></span>**[SWS\_Xcp\_00501]**

named:

c

<span id="page-13-4"></span>**5.10.1 Code file structure**

is used.

<span id="page-14-0"></span>**6 Requirements Tracing**

<span id="page-14-13"></span>**[SRS\_BSW\_00003]** All software modules shall provide

<span id="page-14-8"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall be

function

<span id="page-14-16"></span>**[SRS\_BSW\_00159]** All modules of the AUTOSAR Basic

<span id="page-14-17"></span>**[SRS\_BSW\_00167]** All AUTOSAR Basic Software

<span id="page-14-14"></span>**[SRS\_BSW\_00318]** Each AUTOSAR Basic Software

<span id="page-14-4"></span>**[SRS\_BSW\_00344]** BSW Modules shall support link-time configuration

<span id="page-14-6"></span>**[SRS\_BSW\_00345]** BSW Modules shall support

<span id="page-14-2"></span>**[SRS\_BSW\_00346]** All AUTOSAR Basic Software

<span id="page-14-9"></span>**[SRS\_BSW\_00358]** The return type of init() functions

<span id="page-14-15"></span>**[SRS\_BSW\_00373]** The main processing function of each

convention

identification

separate c-files

description

post-build configuration

<span id="page-14-10"></span>**[SRS\_BSW\_00402]** Each module shall provide version information

<span id="page-14-12"></span>**[SRS\_BSW\_00379]** All software modules shall provide a

file.

<span id="page-14-3"></span>**[SRS\_BSW\_00380]** Configuration parameters being

<span id="page-14-1"></span>**[SRS\_BSW\_00383]** The Basic Software Module

<span id="page-14-5"></span>**[SRS\_BSW\_00404]** BSW Modules shall support

<span id="page-14-11"></span>**[SRS\_BSW\_00374]** All Basic Software Modules shall

configuration

plausibility checks

The following tables reference the requirements specified in [\[6\]](#page-9-7) and [\[7\]](#page-9-8) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific

[\[SWS\\_Xcp\\_00807\]](#page-29-2)

[\[SWS\\_Xcp\\_00803\]](#page-28-3)

[\[SWS\\_Xcp\\_00102\]](#page-40-3)

[\[SWS\\_Xcp\\_00105\]](#page-41-2)

[\[SWS\\_Xcp\\_00807\]](#page-29-2)

[\[SWS\\_Xcp\\_00741\]](#page-24-1)

[\[SWS\\_Xcp\\_00742\]](#page-25-5)

[\[SWS\\_Xcp\\_00501\]](#page-13-5)

[\[SWS\\_Xcp\\_00803\]](#page-28-3)

[\[SWS\\_Xcp\\_00823\]](#page-35-3)

[\[SWS\\_Xcp\\_00807\]](#page-29-2)

[\[SWS\\_Xcp\\_00807\]](#page-29-2)

[\[SWS\\_Xcp\\_00501\]](#page-13-5)

[\[SWS\\_Xcp\\_00501\]](#page-13-5)

[\[SWS\\_Xcp\\_00807\]](#page-29-2)

[\[SWS\\_Xcp\\_00742\]](#page-25-5)

5

15 of 88 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

[\[SWS\\_Xcp\\_00103\]](#page-40-4) [\[SWS\\_Xcp\\_00104\]](#page-40-5)

requirement this means that this requirement is not fulfilled by this document.

**Requirement Description Satisfied by**

able to initialize variables and hardware in a separate initialization

version and identification information

Software shall support a tool based

Modules shall provide configuration rules and constraints to enable

Module file shall provide version numbers in the header file

<span id="page-14-7"></span>**[SRS\_BSW\_00327]** Error values naming convention [\[SWS\\_Xcp\\_00763\]](#page-25-4)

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

[\[SWS\\_Xcp\\_00803\]](#page-28-3)

[\[SWS\\_Xcp\\_00807\]](#page-29-2)

[\[SWS\\_Xcp\\_00807\]](#page-29-2)

[\[SWS\\_Xcp\\_00803\]](#page-28-3)

[\[SWS\\_Xcp\\_00501\]](#page-13-5)

[\[SWS\\_Xcp\\_00823\]](#page-35-3)

[\[SWS\\_Xcp\\_00823\]](#page-35-3)

[\[SWS\\_Xcp\\_00862\]](#page-19-1)

[\[SWS\\_Xcp\\_00703\]](#page-18-3)

[\[SWS\\_Xcp\\_00853\]](#page-20-0)

[\[SWS\\_Xcp\\_00705\]](#page-18-4)

[\[SWS\\_Xcp\\_00707\]](#page-18-5)

[\[SWS\\_Xcp\\_00710\]](#page-24-2)

[\[SWS\\_Xcp\\_00706\]](#page-18-6)

[\[SWS\\_Xcp\\_00709\]](#page-19-2)

[\[SWS\\_Xcp\\_00701\]](#page-17-1) [\[SWS\\_Xcp\\_00860\]](#page-18-0)

[\[SWS\\_Xcp\\_00712\]](#page-19-0) [\[SWS\\_Xcp\\_00714\]](#page-21-1) [\[SWS\\_Xcp\\_00720\]](#page-22-1) [\[SWS\\_Xcp\\_00734\]](#page-23-1)

[\[SWS\\_Xcp\\_00702\]](#page-18-1) [\[SWS\\_Xcp\\_CONSTR\\_00861\]](#page-18-2)

**Requirement Description Satisfied by**

function to read out the version information of a dedicated module

Modules shall apply a naming rule for enabling/disabling the existence of

configuration structure as single

parameter is implemented as const it should be placed into a separate

functions shall not be allowed to enter

allowed to be called from task bodies provided by the BSW Scheduler

located above the bus interfaces /

be identified by unique PDU-IDs

<span id="page-15-11"></span><span id="page-15-10"></span>**[SRS\_Xcp\_29005]** XCP on CAN shall be supported [\[SWS\\_Xcp\\_00713\]](#page-21-2) **[SRS\_Xcp\_29006]** XCP on FlexRay shall be supported [\[SWS\\_Xcp\\_00719\]](#page-22-2) **[SRS\_Xcp\_29007]** XCP on Ethernet shall be supported [\[SWS\\_Xcp\\_00733\]](#page-23-2)

Module shall generate the A2L IF\_

of the elements defined in each ODT of the DAQ-list to the master

be the inverse mode of Synchronous

the next request before having received the response on the

timestamp within the XCP packet

5

16 of 88 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

of the data transmit- and receive APIs

<span id="page-15-14"></span>**[SRS\_BSW\_00405]** BSW Modules shall support multiple configuration sets

<span id="page-15-16"></span>**[SRS\_BSW\_00407]** Each BSW module shall provide a

<span id="page-15-17"></span>**[SRS\_BSW\_00411]** All AUTOSAR Basic Software

the API

<span id="page-15-15"></span>**[SRS\_BSW\_00414]** Init functions shall have a pointer to a

parameter

a wait state

<span id="page-15-19"></span>**[SRS\_BSW\_00433]** Main processing functions are only

<span id="page-15-1"></span>**[SRS\_Xcp\_29001]** The AUTOSAR XCP module shall be

<span id="page-15-8"></span>**[SRS\_Xcp\_29002]** The AUTOSAR XCP shall make use

<span id="page-15-2"></span>**[SRS\_Xcp\_29003]** The AUTOSAR XCP messages shall

<span id="page-15-3"></span>**[SRS\_Xcp\_29004]** The XCP Specification Version 1.1 shall be used

<span id="page-15-12"></span><span id="page-15-9"></span>**[SRS\_Xcp\_29008]** The code generator of the XCP

DATA section

Data Acquisition

previous request

DAQ Lists dynamically

<span id="page-15-4"></span>**[SRS\_Xcp\_29009]** The slave shall transfer the contents

<span id="page-15-6"></span>**[SRS\_Xcp\_29010]** Synchronous Data Stimulation shall

<span id="page-15-13"></span>**[SRS\_Xcp\_29012]** The XCP master shall already send

<span id="page-15-5"></span>**[SRS\_Xcp\_29013]** It shall be possible to configure the

<span id="page-15-7"></span>**[SRS\_Xcp\_29014]** It shall be possible to transmit a

Socket Adaptor

of the Bus Interfaces

<span id="page-15-0"></span>**[SRS\_BSW\_00419]** If a pre-compile time configuration

c-file

<span id="page-15-18"></span>**[SRS\_BSW\_00424]** BSW module main processing

implementation

4

**Table 6.1: Requirements Tracing**

17 of 88 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

[\[SWS\\_Xcp\\_00761\]](#page-19-3)

[\[SWS\\_Xcp\\_00766\]](#page-19-4)

[\[SWS\\_Xcp\\_00803\]](#page-28-3)

[\[SWS\\_Xcp\\_00854\]](#page-20-2)

[\[SWS\\_Xcp\\_00863\]](#page-21-3)

[\[SWS\\_Xcp\\_00866\]](#page-24-3)

[\[SWS\\_Xcp\\_00855\]](#page-20-3) [\[SWS\\_Xcp\\_00856\]](#page-20-4)

[\[SWS\\_Xcp\\_00864\]](#page-21-4) [\[SWS\\_Xcp\\_00865\]](#page-22-3)

**Requirement Description Satisfied by**

implement an interface for

development purposes

located above the PduR

<span id="page-16-2"></span>**[SRS\_Xcp\_29018]** Page switching shall be supported [\[SWS\\_Xcp\\_00852\]](#page-20-1)

power-up data transfer (RESUME mode) shall be supported

of the data transmit- and receive APIs

making use of Synchronous Data Acquisition and Synchronous Data Stimulation simultaneously

used for protection handling purpose

<span id="page-16-0"></span>**[SRS\_Xcp\_29015]** It shall be possible to bypass data by

<span id="page-16-1"></span>**[SRS\_Xcp\_29016]** The feature "Seed&Key" shall be

<span id="page-16-7"></span>**[SRS\_Xcp\_29017]** The AUTOSAR XCP module shall

<span id="page-16-3"></span>**[SRS\_Xcp\_29019]** DAQ configuration storing with

<span id="page-16-4"></span>**[SRS\_Xcp\_29020]** Flash Programming for ECU

<span id="page-16-5"></span>**[SRS\_Xcp\_29030]** The AUTOSAR XCP module shall be

<span id="page-16-6"></span>**[SRS\_Xcp\_29031]** The AUTOSAR XCP shall make use

of the PduR

initialization.

<span id="page-17-0"></span>**7 Functional specification**

ment.

**Figure 7.1: Description**

<span id="page-17-1"></span>**[SWS\_Xcp\_00701]**

Black arrows: Data Path (Signals/Pdus)

*Status:* OBSOLETE *Use instead:* [SWS\\_Xcp\\_00860](#page-18-0) *Upstream requirements:* [SRS\\_Xcp\\_29001](#page-15-1)

above the Socket Adaptor.c

Orange arrows: Control Path (FlexRay Interface)

The specification of the module XCP shall define all parameters and interfaces, which are required to use the ASAM XCP protocol specification within an AUTOSAR environ-

dThe AUTOSAR XCP Module be located above the bus specific Interfaces in case of FlexRay and Can. In case of Ethernet, the AUTOSAR XCP module shall be located

18 of 88 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

<span id="page-18-0"></span>**[SWS\_Xcp\_00860] Location of the XCP module in the AUTOSAR communication**

dThe AUTOSAR XCP Module and the bus specific Interfaces shall be located above

dFor transmitting and receiving of XCP messages, unique PDU-IDs shall be used.c

<span id="page-18-2"></span>**[SWS\_Xcp\_CONSTR\_00861] [XcpRxPdu](#page-70-0) and [XcpTxPdu](#page-71-1) constraint for keeping the**

dEach [XcpRxPdu](#page-70-0) and [XcpTxPdu](#page-71-1) shall refer to global PDU that has KeepLocalP-

dThe AUTOSAR XCP Module shall support the ASAM XCP Specification Version 1.1, except for XCP on CAN where ASAM XCP Specification Version 1.2 shall be sup-

dThe AUTOSAR XCP Module shall support the basic feature "Synchronous data ac-

dThe AUTOSAR XCP Module shall support the feature "Dynamic DAQ Configuration".

dThe AUTOSAR XCP Module shall support the basic feature "Synchronous data stim-

19 of 88 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

**stack**

*Status:* DRAFT

<span id="page-18-1"></span>**[SWS\_Xcp\_00702]**

**local buffer**

ported.c

*Replaces:* [SWS\\_Xcp\\_00701](#page-17-1) *Upstream requirements:* [SRS\\_Xcp\\_29001](#page-15-1)

*Upstream requirements:* [SRS\\_Xcp\\_29003](#page-15-2)

*Upstream requirements:* [SRS\\_Xcp\\_29003](#page-15-2)

*Upstream requirements:* [SRS\\_Xcp\\_29004](#page-15-3)

*Upstream requirements:* [SRS\\_Xcp\\_29009](#page-15-4)

*Upstream requirements:* [SRS\\_Xcp\\_29013](#page-15-5)

*Upstream requirements:* [SRS\\_Xcp\\_29010](#page-15-6)

quisition (measurement) ". Please refer to [\[3\]](#page-9-4)c

*Status:* DRAFT

duBuffer set to FALSE.c

<span id="page-18-3"></span>**[SWS\_Xcp\_00703]**

<span id="page-18-4"></span>**[SWS\_Xcp\_00705]**

<span id="page-18-6"></span>**[SWS\_Xcp\_00706]**

according to [\[3\]](#page-9-4)c

<span id="page-18-5"></span>**[SWS\_Xcp\_00707]**

ulation" according to [\[3\]](#page-9-4)c

the AUTOSAR PDU Routing module (PduR) [\[4\]](#page-9-5).c

<span id="page-19-5"></span>**[SWS\_Xcp\_00708]** dThe AUTOSAR XCP Module shall support the basic feature "On-

dThe AUTOSAR XCP Module shall support the feature "Timestamped Data Transfer",

<span id="page-19-7"></span>**[SWS\_Xcp\_00768]** dThe ECU local time shall be derived from the AUTOSAR OS.c

<span id="page-19-6"></span>**[SWS\_Xcp\_00711]** dThe AUTOSAR XCP Module shall support the feature "Block

dThe AUTOSAR XCP Module shall support the feature "Bypassing", according to [\[3\]](#page-9-4)c

dThe AUTOSAR XCP Module shall support the feature "Seed & Key" according to [\[3\]](#page-9-4)c

dFor sending and receiving of calibration data, the sending and receiving APIs specified within the AUTOSAR BSW Bus Interfaces (FlexRay Interface, CAN Interface, TCP/IP

dFor sending and receiving of calibration via CAN, FlexRay and Ethernet (i.e. TCP/IP), the sending and receiving APIs specified within the AUTOSAR PDU Routing module

Note: AUTOSAR PDU Routing module (PduR) [\[4\]](#page-9-5) and AUTOSAR BSW Linklayer Sdu Routing Module (LSduR) route the XCP data as PDU to the according AUTOSAR BSW Bus Interfaces (CAN Interface, FlexRay Interface and Ethernet Interface (via Socket Adapter and TcpIp module)). The transmission and reception paths differ slighlty.

20 of 88 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

Socket Adaptor) shall be used. Please refer to chapter 7.1, 7.2 and 7.3.c

<span id="page-19-1"></span>**[SWS\_Xcp\_00862] Sending and receiving of calibration data**

(PduR) [\[4\]](#page-9-5) shall be used. Please refer to chapter 7.1, 7.2 and 7.3.c

line memory calibration (read / write access) ", according to [\[3\]](#page-9-4)c

<span id="page-19-2"></span>**[SWS\_Xcp\_00709]**

according to [\[3\]](#page-9-4)c

<span id="page-19-3"></span>**[SWS\_Xcp\_00761]**

<span id="page-19-4"></span>**[SWS\_Xcp\_00766]**

<span id="page-19-0"></span>**[SWS\_Xcp\_00712]**

*Upstream requirements:* [SRS\\_Xcp\\_29014](#page-15-7)

communication mode", according to [\[3\]](#page-9-4)c

*Upstream requirements:* [SRS\\_Xcp\\_29015](#page-16-0)

*Upstream requirements:* [SRS\\_Xcp\\_29016](#page-16-1)

*Status:* OBSOLETE *Use instead:* [SWS\\_Xcp\\_00862](#page-19-1) *Upstream requirements:* [SRS\\_Xcp\\_29002](#page-15-8)

*Status:* DRAFT

*Replaces:* [SWS\\_Xcp\\_00712](#page-19-0) *Upstream requirements:* [SRS\\_Xcp\\_29002](#page-15-8)

For example the transmission path is denoted in the following items. Please refer

• XCP data transmitted on CAN or FlexRay: XCP -> PduR -> LSduR ->

• XCP data transmitted on Ethernet (via. TcpIp): XCP -> PduR -> SoAd ->

dThe AUTOSAR XCP Module shall support the feature "Page switching", according to

dThe code generator of the XCP Module shall generate the A2L IF\_DATA section,

dThe AUTOSAR XCP Module shall support the feature "Power-Up data transfer (RE-

dThe AUTOSAR XCP Module shall support the flash programming (PGM) according

dIndication the end of a programming sequence is supported using the optional command "PROGRAM\_RESET", where the slave will go to disconnected state but without

dThe XCP module shall wait for the Xcp\_<Lo>TxConfirmation (positive or negative) after each call to <Lo>\_Transmit to avoid overwriting previously transmitted datac

21 of 88 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

to [Chapter](#page-37-0) [9](#page-37-0) for more details:

TcpIp -> LSduR -> EthIf

*Upstream requirements:* [SRS\\_Xcp\\_29018](#page-16-2)

*Upstream requirements:* [SRS\\_Xcp\\_29008](#page-15-9)

*Upstream requirements:* [SRS\\_Xcp\\_29019](#page-16-3)

*Upstream requirements:* [SRS\\_Xcp\\_29020](#page-16-4)

*Upstream requirements:* [SRS\\_Xcp\\_29020](#page-16-4)

SUME MODE)", according to [\[3\]](#page-9-4)c

based on the configuration of XCPc

<Can|Fr>If

<span id="page-20-1"></span>**[SWS\_Xcp\_00852]**

<span id="page-20-0"></span>**[SWS\_Xcp\_00853]**

<span id="page-20-2"></span>**[SWS\_Xcp\_00854]**

<span id="page-20-3"></span>**[SWS\_Xcp\_00855]**

<span id="page-20-4"></span>**[SWS\_Xcp\_00856]**

forcing a device resetc

*Status:* OBSOLETE *Use instead:* [SWS\\_Xcp\\_00863](#page-21-3)

<span id="page-20-5"></span>**[SWS\_Xcp\_00859]**

to [\[3\]](#page-9-4)c

[\[3\]](#page-9-4)c

<span id="page-21-3"></span>**[SWS\_Xcp\_00863] Waiting for call of [Xcp\\_TxConfirmation](#page-32-1) to avoid overwritting**

dFThe XCP module shall wait for the [Xcp\\_TxConfirmation](#page-32-1) (positive or negative) after each call to [PduR\\_XcpTransmit](#page-36-3) to avoid overwriting previously transmitted data.c

dThe AUTOSAR XCP Module shall support the CAN communications bus according to

dXCP data sent and received via CAN, the PDUs have to be transmitted and received using the transmitting and receive APIs provided by the AUTOSAR CAN Interface,

dXCP data sent and received via CAN, the PDUs shall be transmitted and received using the transmit and receive APIs provided by the AUTOSAR PDU Routing module

<span id="page-21-5"></span>**[SWS\_Xcp\_00715]** dFor sending and receiving XCP data via CAN, at least two differ-

<span id="page-21-6"></span>**[SWS\_Xcp\_00716]** dPerformance information shall be exchanged between the XCP

<span id="page-21-7"></span>**[SWS\_Xcp\_00718]** dThe XCP Module shall support the GET\_SLAVE\_ID command

22 of 88 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

<span id="page-21-4"></span>**[SWS\_Xcp\_00864] Use APIs of PduR for exchanging data via CAN**

ent CAN identifiers have to be configured to be used by XCP.c

master and XCP slave using the parameters according to [\[8\]](#page-9-9)c

**previously transmitted data** *Status:* DRAFT

<span id="page-21-0"></span>**7.1 XCP on CAN**

<span id="page-21-2"></span>**[SWS\_Xcp\_00713]**

<span id="page-21-1"></span>**[SWS\_Xcp\_00714]**

according to [\[9\]](#page-9-10)c

(PduR) [\[4\]](#page-9-5).c

according to [\[8\]](#page-9-9)c

[\[8\]](#page-9-9)c

*Replaces:* [SWS\\_Xcp\\_00859](#page-20-5) *Upstream requirements:* [SRS\\_Xcp\\_29030](#page-16-5)

*Upstream requirements:* [SRS\\_Xcp\\_29005](#page-15-10)

*Status:* OBSOLETE *Use instead:* [SWS\\_Xcp\\_00864](#page-21-4) *Upstream requirements:* [SRS\\_Xcp\\_29002](#page-15-8)

*Status:* DRAFT

*Replaces:* [SWS\\_Xcp\\_00714](#page-21-1) *Upstream requirements:* [SRS\\_Xcp\\_29031](#page-16-6)

<span id="page-22-0"></span>**7.2 XCP on FlexRay**

*Upstream requirements:* [SRS\\_Xcp\\_29006](#page-15-11)

*Status:* OBSOLETE *Use instead:* [SWS\\_Xcp\\_00865](#page-22-3) *Upstream requirements:* [SRS\\_Xcp\\_29002](#page-15-8)

dThe AUTOSAR XCP Module shall support the FlexRay communications bus accord-

dXCP data sent and received via FlexRay, the PDUs have to be transmitted and received using the transmit and receive APIs provided by the AUTOSAR FlexRay Inter-

dXCP data sent and received via FlexRay, the PDUs shall be transmitted and received using the transmit and receive APIs provided by the AUTOSAR PDU Routing module

<span id="page-22-4"></span>**[SWS\_Xcp\_00721]** dAll XCP on FlexRay LPDUs always are event driven. Please refer

<span id="page-22-5"></span>**[SWS\_Xcp\_00722]** dThe hardware buffers (of the FlexRay Communication Controller) XCP uses for data transmission and reception are assigned exclusively to the XCP

<span id="page-22-6"></span>**[SWS\_Xcp\_00723]** dThe usage of FlexRay Communication Controller's hardware

<span id="page-22-7"></span>**[SWS\_Xcp\_00724]** dThe FlexRay PDU length used by the AUTOSAR XCP module

23 of 88 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

buffers shall be configured by the corresponding parameters according to [\[10\]](#page-9-11)c

This restriction prevents disturbances of ongoing FlexRay communication.

shall be set using the corresponding parameters according to [\[10\]](#page-9-11)c

<span id="page-22-3"></span>**[SWS\_Xcp\_00865] Use APIs of PduR for exchanging data via FlexRay**

<span id="page-22-2"></span>**[SWS\_Xcp\_00719]**

<span id="page-22-1"></span>**[SWS\_Xcp\_00720]**

face according to [\[11\]](#page-9-12).c

*Status:* DRAFT

*Replaces:* [SWS\\_Xcp\\_00720](#page-22-1) *Upstream requirements:* [SRS\\_Xcp\\_29031](#page-16-6)

to Chapter 1.1.2 "FlexRay Frame Type" of [\[10\]](#page-9-11)c

ing to [\[10\]](#page-9-11)c

(PduR) [\[4\]](#page-9-5).c

module.c

Note:

<span id="page-23-3"></span>**[SWS\_Xcp\_00725]** dLPDU\_IDs which shall be routed to the AUTOSAR XCP module (using the AUTOSAR Bus Interface) have to be defined by the system designer.c

<span id="page-23-4"></span>**[SWS\_Xcp\_00726]** dThe ASAM MCD 2MC description file (i.e. A2L file) describes to which extent the XCP-dedicated buffers of a specific slave can be configured for XCP

<span id="page-23-5"></span>**[SWS\_Xcp\_00728]** dThe XCP master gets the information about the XCP dedicated FlexRay Communication Controller buffers from the ASAM MCD 2MC description file.c

<span id="page-23-6"></span>**[SWS\_Xcp\_00729]** dLimitations due to the usage of multiple XCP slaves on the FlexRay communications bus shall be taken into consideration by the system designer.

<span id="page-23-7"></span>**[SWS\_Xcp\_00730]** dDepending upon the requirements on sequencing correctness, alignment and net data throughput, different header types are possible. Please refer

<span id="page-23-8"></span>**[SWS\_Xcp\_00731]** dFor XCP on FlexRay, the Tail consists of a Control Field contain-

<span id="page-23-9"></span>**[SWS\_Xcp\_00732]** dThe AUTOSAR XCP module shall be able to pack multiple XCP

dThe AUTOSAR XCP Module shall support the Ethernet communications bus accord-

dXCP data sent and received via Ethernet, the PDUs have to be transmitted and received using the transmitting and receive APIs provided by the AUTOSAR Socket

24 of 88 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

communication.c

Please refer to [\[10\]](#page-9-11).c

to Chapter 1.4.1 "Header" of [\[10\]](#page-9-11)c

<span id="page-23-0"></span>**7.3 XCP on Ethernet**

<span id="page-23-2"></span>**[SWS\_Xcp\_00733]**

<span id="page-23-1"></span>**[SWS\_Xcp\_00734]**

ing to [\[12\]](#page-9-13)c

ing optional FILL bytes according to [\[10\]](#page-9-11).c

*Upstream requirements:* [SRS\\_Xcp\\_29007](#page-15-12)

*Status:* OBSOLETE *Use instead:* [SWS\\_Xcp\\_00866](#page-24-3) *Upstream requirements:* [SRS\\_Xcp\\_29002](#page-15-8)

Adaptor according to [\[13\]](#page-9-14).c

messages into one FlexRay Frame according to [\[10\]](#page-9-11).c

<span id="page-24-3"></span>**[SWS\_Xcp\_00866] Use APIs of PduR for exchanging data via Ethernet (i.e. TcpIp)**

dXCP data sent and received via Ethernet, the PDUs have to be transmitted and received using the transmitting and receive APIs provided by the AUTOSAR PDU Router

<span id="page-24-4"></span>**[SWS\_Xcp\_00735]** dThe AUTOSAR XCP slave connected by Ethernet and TCP/IP or

<span id="page-24-5"></span>**[SWS\_Xcp\_00736]** dThe AUTOSAR XCP slave only accepts one connection at the

<span id="page-24-6"></span>**[SWS\_Xcp\_00737]** dIf the socket is closed while in XCP connected state, the slave device will perform an XCP disconnect, which means that all data acquisition will be

<span id="page-24-8"></span>**[SWS\_Xcp\_00739]** dThe header and tail of an XCP on Ethernet message have to be

<span id="page-24-9"></span>**[SWS\_Xcp\_00740]** dThe upper performance limit depends on the protocol stack of the host system. The corresponding parameters defined according to [\[12\]](#page-9-13) have to be set.c

dThe AUTOSAR XCP Module shall support the feature "Interleaved communication

dLink-time and post-build-time configuration data shall be implemented as read-only data structures. Link-time configuration data shall be immediately referenced by the

25 of 88 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

<span id="page-24-7"></span>**[SWS\_Xcp\_00738]** dThe addressing scheme is defined according to [\[12\]](#page-9-13)c

*Status:* DRAFT

according to [\[4\]](#page-9-5).c

time.c

stopped.c

set according to [\[12\]](#page-9-13)c

<span id="page-24-2"></span>**[SWS\_Xcp\_00710]**

<span id="page-24-1"></span>**[SWS\_Xcp\_00741]**

*Upstream requirements:* [SRS\\_Xcp\\_29012](#page-15-13)

mode", according to according to [\[3\]](#page-9-4)c

<span id="page-24-0"></span>**7.4 General Requirements**

*Upstream requirements:* [SRS\\_BSW\\_00344](#page-14-4)

.

*Replaces:* [SWS\\_Xcp\\_00734](#page-23-1) *Upstream requirements:* [SRS\\_Xcp\\_29031](#page-16-6)

UDP/IP is addressed by its IP Address and Port number.c

implementation, the start-address of post-build-time configuration data shall be passed

dThe XCP module shall support pre-compile time, link-time and post-build-time config-

dThe error values and EventIds are named in capital letters according to the scheme XCP\_E\_<NAME>, where NAME describes the error/EventId and may consist of sev-

<span id="page-25-6"></span>**[SWS\_Xcp\_00857] Definiton of development errors in module Xcp** d

*Type of error Related error code Error value* Module not initialized XCP\_E\_UNINIT 0x02 API call with wrong PDU ID CP\_E\_INVALID\_PDUID 0x03 Initialization of XCP failed XCP\_E\_INIT\_FAILED 0x04 Null pointer has been passed as an argument XCP\_E\_PARAM\_POINTER 0x12

26 of 88 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

during module initializationc

<span id="page-25-0"></span>**7.5 Error Classification**

*Upstream requirements:* [SRS\\_BSW\\_00327](#page-14-7)

eral words separated by underscores.c

<span id="page-25-1"></span>**7.5.1 Development Errors**

<span id="page-25-2"></span>**7.5.2 Runtime Errors**

<span id="page-25-3"></span>**7.5.3 Transient Faults**

There are no runtime errors.

There are no transient faults.

*Upstream requirements:* [SRS\\_BSW\\_00404,](#page-14-5) [SRS\\_BSW\\_00345](#page-14-6)

<span id="page-25-5"></span>**[SWS\_Xcp\_00742]**

<span id="page-25-4"></span>**[SWS\_Xcp\_00763]**

uration.c

c

<span id="page-26-0"></span>**7.5.4 Production Errors**

There are no production errors.

<span id="page-26-2"></span>**7.6 Version checking**

<span id="page-26-3"></span>**7.7 Security Events**

<span id="page-26-1"></span>**7.5.5 Extended Production Errors**

There are no extended production errors.

The module does not report security events.

For details refer to the chapter 5.1.8 "Version Check" in SWS\_BSWGeneral.

27 of 88 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

<span id="page-27-0"></span>**8 API specification**

In this chapter all types included from the following modules are listed:

*Module Header File Imported Type*

Fr Fr\_GeneralTypes.h Fr\_ChannelType

Std Std\_Types.h Std\_ReturnType

<span id="page-27-5"></span>**[SWS\_Xcp\_00801] Definition of imported datatypes of module Xcp** d

ComStack\_Types.h NetworkHandleType

ComStack\_Types.h PduIdType ComStack\_Types.h PduInfoType

Os.h StatusType Os.h TickRefType Os.h TickType

Rte\_Os\_Type.h CounterType

<span id="page-27-6"></span>**[SWS\_Xcp\_00845] Definition of datatype Xcp\_ConfigType** d

<span id="page-27-4"></span>implementation specific *Type* –

Std\_Types.h Std\_VersionInfoType

*Comment* The content of the initialization data structure is implementation

specific

28 of 88 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

*Description* This is the type of the data structure containing the initialization data for XCP.

ComStack\_Types.h PduLengthType

<span id="page-27-1"></span>**8.1 Imported types**

<span id="page-27-2"></span>**8.2 Type definitions**

<span id="page-27-3"></span>**8.2.1 Xcp\_ConfigType**

*Available via* Xcp.h

*Name* Xcp\_ConfigType *Kind* Structure

Comtype

Os

c

*Elements*

c

<span id="page-28-0"></span>**8.2.2 Xcp\_Transmission Mode Type**

*Name* Xcp\_TransmissionModeType

*Kind* Enumeration

<span id="page-28-1"></span>**8.3 Function definitions**

*Service Name* Xcp\_Init

*Service ID [hex]* 0x00

*Parameters (inout)* None *Parameters (out)* None

*Available via* Xcp.h

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void Xcp\_Init (

)

*Return value* void –

*Available via* Xcp.h

<span id="page-28-2"></span>**8.3.1 Xcp\_Init**

c

d

c

<span id="page-28-7"></span>**[SWS\_Xcp\_00846] Definition of datatype Xcp\_TransmissionModeType** d

<span id="page-28-5"></span>XCP\_TX\_ON 0x01 Transmission Enabled

*Upstream requirements:* [SRS\\_BSW\\_00405,](#page-15-14) [SRS\\_BSW\\_00101,](#page-14-8) [SRS\\_BSW\\_00358,](#page-14-9) [SRS\\_BSW\\_-](#page-15-15)

<span id="page-28-4"></span>[const Xcp\\_ConfigType\\*](#page-27-4) Xcp\_ConfigPtr

*Parameters (in)* Xcp\_ConfigPtr Pointer to a selected configuration structure

*Description* This service initializes interfaces and variables of the AUTOSAR XCP layer.

address to enable subsequent API calls to access the configurationc

<span id="page-28-6"></span>**[SWS\_Xcp\_00802]** dThe function [Xcp\\_Init](#page-28-4) shall internally store the configuration

29 of 88 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

*Range* XCP\_TX\_OFF 0x00 Transmission Disabled

*Description* Handles the enabling and disabling of the transmission mode

This is a list of functions provided for upper layer modules.

<span id="page-28-3"></span>**[SWS\_Xcp\_00803] Definition of API function Xcp\_Init**

[00414,](#page-15-15) [SRS\\_Xcp\\_29017](#page-16-7)

<span id="page-29-0"></span>**8.3.2 Xcp\_GetVersionInfo**

*Service Name* Xcp\_GetVersionInfo

*Service ID [hex]* 0x01

*Available via* Xcp.h

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Syntax* void Xcp\_GetVersionInfo (

)

*Return value* void –

XCP\_E\_PARAM\_POINTER and return.c

<span id="page-29-1"></span>**8.3.3 Xcp\_SetTransmissionMode**

*Service Name* Xcp\_SetTransmissionMode

)

*Service ID [hex]* 0x05

*Parameters (inout)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void Xcp\_SetTransmissionMode (

*Description* Returns the version information of this module.

d

c

<span id="page-29-2"></span>**[SWS\_Xcp\_00807] Definition of API function Xcp\_GetVersionInfo**

<span id="page-29-3"></span>Std\_VersionInfoType\* versioninfo

*Upstream requirements:* [SRS\\_BSW\\_00402,](#page-14-10) [SRS\\_BSW\\_00407,](#page-15-16) [SRS\\_BSW\\_00411,](#page-15-17) [SRS\\_BSW\\_-](#page-14-11)

*Parameters (out)* versioninfo Pointer to where to store the version information of this module.

<span id="page-29-5"></span>**[SWS\_Xcp\_00825]** dIf development error detection for the Xcp module is enabled, then the function [Xcp\\_GetVersionInfo](#page-29-3) shall check whether the parameter VersioninfoPtr is a NULL pointer (NULL\_PTR). If VersioninfoPtr is a NULL pointer, then the function [Xcp\\_GetVersionInfo](#page-29-3) shall raise the development error

<span id="page-29-6"></span>**[SWS\_Xcp\_00844] Definition of callback function Xcp\_SetTransmissionMode** d

<span id="page-29-4"></span>NetworkHandleType Channel, [Xcp\\_TransmissionModeType](#page-28-5) Mode

*Parameters (in)* Channel The Network channel for the used bus communication

5

30 of 88 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

Mode Enabled or disabled Transmission mode Parameters

[00374,](#page-14-11) [SRS\\_BSW\\_00379,](#page-14-12) [SRS\\_BSW\\_00003,](#page-14-13) [SRS\\_BSW\\_00318](#page-14-14)

4

*Description* This API is used to turn on and off of the TX capabilities of used communication bus channel in

<span id="page-30-5"></span>**[SWS\_Xcp\_00848]** dThe XCP module shall provide this service only if

<span id="page-30-6"></span>**[SWS\_Xcp\_00849]** dIf [Xcp\\_SetTransmissionMode](#page-29-4)(Channel, Mode) is called and parameter Mode equals XCP\_TX\_OFF, all TxPDUs which are assigned to Channel

Note: It could be derived from <Bus>If configuration and the global PDU parameter, to

<span id="page-30-7"></span>**[SWS\_Xcp\_00850]** dIf [Xcp\\_SetTransmissionMode](#page-29-4)(Channel, Mode) is called and parameter Mode equals XCP\_TX\_ON, all TxPDUs which are assigned to Channel

<span id="page-30-4"></span>**[SWS\_Xcp\_00836]** dThis is a list of functions provided for other modules.c

<span id="page-30-3"></span>**[SWS\_Xcp\_00813] Definition of callback function Xcp\_RxIndication** d

const PduInfoType\* PduInfoPtr

5

31 of 88 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

<span id="page-30-2"></span>PduIdType RxPduId,

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

XCP\_SUPPRESS\_TX\_SUPPORT (see [\[ECUC\\_Xcp\\_00169\]](#page-49-0)) equals TRUE.c

which specific communication channel the PDU is assigned to.

*Parameters (out)* None *Return value* None

*Available via* Xcp.h

shall not be transmitted.c

shall be able to be transmitted.c

<span id="page-30-0"></span>**8.4 Callback notifications**

<span id="page-30-1"></span>**8.4.1 Xcp\_RxIndication**

*Service ID [hex]* 0x42

*Sync/Async* Synchronous

*Service Name* Xcp\_RxIndication

*Syntax* void Xcp\_RxIndication (

)

c

XCP module.

4

The callback function [Xcp\\_RxIndication](#page-30-2) is called by the Bus Interfaces, Ethernet

dThe callback function Xcp\_<Lo>RxIndication shall inform the DET, if development error detection is enabled (XCP\_DEV\_ERROR\_DETECT is set to TRUE) and if func-

<span id="page-31-0"></span>**[SWS\_Xcp\_00867] Development error handling in context of [Xcp\\_RxIndication](#page-30-2)**

dThe callback function [Xcp\\_RxIndication](#page-30-2) shall inform the DET, if development error detection is enabled (XCP\_DEV\_ERROR\_DETECT is set to TRUE) and if function call

The function [Xcp\\_RxIndication](#page-30-2) shall be called by the Xcp module's environment in

32 of 88 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

*Description* Indication of a received PDU from a lower layer communication interface module.

PduInfoPtr Contains the length (SduLength) of the received PDU, a pointer

related to this PDU.

to a buffer (SduDataPtr) containing the PDU, and the MetaData

*Parameters (in)* RxPduId ID of the received PDU.

Socket Adaptor or CDD and is implemented by the Xcp module.

• PduInfoPtr equals NULL\_PTR (XCP\_E\_PARAM\_POINTER)

• PduInfoPtr equals NULL\_PTR (XCP\_E\_PARAM\_POINTER)

tion call has failed because of the following reasons:

• Xcp was not initialized (XCP\_E\_UNINIT)

• Invalid PDUID (XCP\_E\_INVALID\_PDUID)

has failed because of the following reasons:

• Xcp was not initialized (XCP\_E\_UNINIT)

• Invalid PDUID (XCP\_E\_INVALID\_PDUID)

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Xcp.h

<span id="page-31-1"></span>**[SWS\_Xcp\_00847]**

*Status:* DRAFT

an interrupt context.

*Replaces:* [SWS\\_Xcp\\_00847](#page-31-1)

*Status:* OBSOLETE *Use instead:* [SWS\\_Xcp\\_00867](#page-31-0)

c

c

c

<span id="page-32-0"></span>**8.4.2 Xcp\_TxConfirmation**

*Service ID [hex]* 0x40

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Xcp.h

<span id="page-32-3"></span>**[SWS\_Xcp\_00840]**

*Status:* DRAFT

*Replaces:* [SWS\\_Xcp\\_00840](#page-32-3)

and return.c

**[tion](#page-32-1)**

turn.c

*Status:* OBSOLETE *Use instead:* [SWS\\_Xcp\\_00868](#page-32-2)

c

Note:

*Sync/Async* Synchronous

*Service Name* Xcp\_TxConfirmation

*Syntax* void Xcp\_TxConfirmation (

)

<span id="page-32-1"></span>PduIdType TxPduId, Std\_ReturnType result

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId ID of the PDU that has been transmitted.

failure to transmit a PDU.

Socket Adaptor or CDD and is implemented by the Xcp module.

<span id="page-32-4"></span>**[SWS\_Xcp\_00814] Definition of callback function Xcp\_TxConfirmation** d

result E\_OK: The PDU was transmitted. E\_NOT\_OK: Transmission of

the PDU failed.

*Description* The lower layer communication interface module confirms the transmission of a PDU, or the

The callback function [Xcp\\_TxConfirmation](#page-32-1) is called by the Bus Interfaces, Ethernet

dIf development error detection for the XCP module is enabled: if the function Xcp\_- <Lo>TxConfirmation is called before the XCP was initialized successfully, the function Xcp\_<Lo>TxConfirmation shall raise the development error XCP\_E\_UNINIT

<span id="page-32-2"></span>**[SWS\_Xcp\_00868] Development error handling in context of [Xcp\\_TxConfirma-](#page-32-1)**

dIf development error detection for the XCP module is enabled: if the function [Xcp\\_-](#page-32-1) [TxConfirmation](#page-32-1) is called before the XCP was initialized successfully, the function [Xcp\\_TxConfirmation](#page-32-1) shall raise the development error XCP\_E\_UNINIT and re-

33 of 88 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

<span id="page-33-2"></span>**[SWS\_Xcp\_00841]**

*Status:* DRAFT

*Replaces:* [SWS\\_Xcp\\_00841](#page-33-2)

<span id="page-33-0"></span>**8.4.3 Xcp\_TriggerTransmit**

*Service ID [hex]* 0x41

*Parameters (out)* None

*Sync/Async* Synchronous

*Service Name* Xcp\_TriggerTransmit

)

*Syntax* Std\_ReturnType Xcp\_TriggerTransmit (

<span id="page-33-3"></span>PduIdType TxPduId, PduInfoType\* PduInfoPtr

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*Parameters (in)* TxPduId ID of the SDU that is requested to be transmitted.

*Parameters (inout)* PduInfoPtr Contains a pointer to a buffer (SduDataPtr) to where the SDU

*Return value* Std\_ReturnType E\_OK: SDU has been copied and SduLength indicates the

data. 5

34 of 88 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

data in SduLength.

number of copied bytes.

data shall be copied, and the available buffer size in SduLengh. On return, the service will indicate the length of the copied SDU

E\_NOT\_OK: No SDU data has been copied. PduInfoPtr must not be used since it may contain a NULL pointer or point to invalid

dCaveats of [Xcp\\_TxConfirmation](#page-32-1):

c

c

*Status:* OBSOLETE *Use instead:* [SWS\\_Xcp\\_00869](#page-33-1)

dCaveats of Xcp\_<Lo>TxConfirmation:

• The Xcp module is initialized correctly.

• The Xcp module is initialized correctly.

<span id="page-33-1"></span>**[SWS\_Xcp\_00869] Caveats on call of [Xcp\\_TxConfirmation](#page-32-1)**

• The call context is either on interrupt level (interrupt mode) or on task level

• The call context is either on interrupt level (interrupt mode) or on task level

<span id="page-33-4"></span>**[SWS\_Xcp\_00835] Definition of callback function Xcp\_TriggerTransmit** d

4 *Description* Within this API, the upper layer module (called module) shall check whether the available data

The callback function [Xcp\\_TriggerTransmit](#page-33-3) is called by the Bus Interfaces, Ether-

Xcp\_<Lo>TriggerTransmit is called before the XCP was initialized successfully, the function Xcp\_<Lo>TriggerTransmit shall raise the development error

<span id="page-34-0"></span>**[SWS\_Xcp\_00870] Development error handling in context of [Xcp\\_Trigger-](#page-33-3)**

[Xcp\\_TriggerTransmit](#page-33-3) is called before the XCP was initialized successfully, the function [Xcp\\_TriggerTransmit](#page-33-3) shall raise the development error XCP\_E\_UNINIT

• The call context is either on interrupt level (interrupt mode) or on task level

35 of 88 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

dIf development error detection for the XCP module is enabled: if the function

dIf development error detection for the XCP module is enabled: if the function

net Socket Adaptor or CDD and is implemented by the Xcp module.

*Available via* Xcp.h

<span id="page-34-1"></span>**[SWS\_Xcp\_00842]**

**[Transmit](#page-33-3)**

*Status:* DRAFT

*Replaces:* [SWS\\_Xcp\\_00842](#page-34-1)

and return E\_NOT\_OK.c

*Status:* OBSOLETE *Use instead:* [SWS\\_Xcp\\_00871](#page-35-4)

<span id="page-34-2"></span>**[SWS\_Xcp\_00843]**

c

*Status:* OBSOLETE *Use instead:* [SWS\\_Xcp\\_00870](#page-34-0)

XCP\_E\_UNINIT and return E\_NOT\_OK.c

dCaveats of Xcp\_<Lo>TriggerTransmit:

• The Xcp module is initialized correctly.

c

Note:

fits into the buffer size reported by PduInfoPtr->SduLength. If it fits, it shall copy its data into the buffer provided by PduInfoPtr->SduDataPtr and update the length of the actual copied data in

PduInfoPtr->SduLength. If not, it returns E\_NOT\_OK without changing PduInfoPtr.

<span id="page-35-4"></span>**[SWS\_Xcp\_00871] Caveats on call of [Xcp\\_TriggerTransmit](#page-33-3)**

• The call context is either on interrupt level (interrupt mode) or on task level

The functions are called directly by Basic Software Scheduler. The following functions shall have no return value and no parameter. All functions shall be non reentrant.

<span id="page-35-3"></span>**[SWS\_Xcp\_00823] Definition of scheduled function Xcp\_MainFunction** *Upstream requirements:* [SRS\\_BSW\\_00424,](#page-15-18) [SRS\\_BSW\\_00433,](#page-15-19) [SRS\\_BSW\\_00373](#page-14-15)

<span id="page-35-5"></span>**[SWS\_Xcp\_00824]** dThe XCP Main Function shall be called cyclically.c

In this chapter all interfaces required from other modules are listed.

36 of 88 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

*Status:* DRAFT

c

d

c

*Replaces:* [SWS\\_Xcp\\_00843](#page-34-2)

dCaveats of [Xcp\\_TriggerTransmit](#page-33-3):

<span id="page-35-0"></span>**8.5 Scheduled functions**

<span id="page-35-1"></span>**8.5.1 Xcp\_MainFunction**

*Service Name* Xcp\_MainFunction

*Service ID [hex]* 0x04

*Available via* SchM\_Xcp.h

<span id="page-35-2"></span>**8.6 Expected interfaces**

*Syntax* void Xcp\_MainFunction ( void )

*Description* Scheduled function of the XCP module

• The Xcp module is initialized correctly.

It disables the hardware resource of an LPdu for

The enum value "FR\_CHANNEL\_AB" shall not be

counter (returning either the hardware timer ticks if counter is driven by hardware or the software ticks

current tick value and a previously read tick value.

transmission/reception.

when user drives counter).

used.

<span id="page-36-0"></span>**8.6.1 Mandatory interfaces**

There are no mandatory interfaces.

<span id="page-36-1"></span>**8.6.2 Optional interfaces**

<span id="page-36-2"></span>**8.6.3 Configurable interfaces**

faces is not fixed because they are configurable.

c

<span id="page-36-8"></span><span id="page-36-7"></span><span id="page-36-6"></span><span id="page-36-5"></span><span id="page-36-4"></span><span id="page-36-3"></span>c

<span id="page-36-10"></span>**[SWS\_Xcp\_91001] Definition of mandatory interfaces required by module Xcp** d

<span id="page-36-9"></span>**[SWS\_Xcp\_00832] Definition of optional interfaces requested by module Xcp** d

[FrIf\\_DisableLPdu](#page-36-5) FrIf.h Wraps the FlexRay Driver Function Fr\_DisableLPdu.

[FrIf\\_ReconfigLPdu](#page-36-6) FrIf.h Calls the FlexRay Driver's API Fr\_ReconfigLPdu.

[GetCounterValue](#page-36-7) Os.h This service reads the current count value of a

[GetElapsedValue](#page-36-8) Os.h This service gets the number of ticks between the

In this chapter, all interfaces are listed where the target function could be configured. The target function is usually a call-back function. The names of these kind of inter-

37 of 88 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

The XCP module offers configurable interfaces to be used by Complex Driver(s).

[PduR\\_XcpTransmit](#page-36-3) PduR\_Xcp.h Requests transmission of a PDU.

[Det\\_ReportError](#page-36-4) Det.h Service to report development errors.

*API Function Header File Description*

*API Function Header File Description*

«module» Fr

<span id="page-37-0"></span>**9 Sequence diagrams**

<span id="page-37-2"></span>**9.1.1 Xcp on FlexRay Transmit**

Xcp\_TxConfirmation()

<span id="page-37-3"></span>**9.1.2 Xcp on FlexRay Receive Indication**

XcpOnFr: Xcp PduR - LSduR

Xcp\_RxIndication()

PduR\_XcpTransmit()

Xcp\_TriggerTransmit()

XcpOnFr: Xcp PduR - LSduR «module»

FrIf

Fr\_CheckTxLPduStatus()

«module» FrIf

LSduR\_FrIfRxIndication()

Fr\_TransmitTxLPdu()

LSduR\_FrIfTxConfirmation()

**Figure 9.1: Xcp On FlexRay Transmit**

**Figure 9.2: Xcp on FlexRay Receive Indication**

38 of 88 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

LSduR\_FrIfTriggerTransmit()

FrIf\_Transmit()

<span id="page-37-1"></span>**9.1 XCP on FlexRay**

Can

«module» Can

Can\_Write()

CanIf\_TxConfirmation()

CanIf\_RxIndication()

<span id="page-38-0"></span>**9.2 XCP on CAN**

<span id="page-38-1"></span>**9.2.1 Xcp on CAN Transmit**

PduR\_XcpTransmit()

Xcp\_TxConfirmation()

<span id="page-38-2"></span>**9.2.2 Xcp on CAN Receive Indication**

Xcp\_RxIndication()

XCPonCAN: Xcp PduR - LSduR «module»

XCPonCAN: Xcp PduR - LSduR «module»

CanIf\_Transmit()

LSduR\_CanIfTxConfirmation()

**Figure 9.3: Xcp on Can Transmit**

LSduR\_CanIfRxIndication()

**Figure 9.4: Xcp on CAN Receive Indication**

39 of 88 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

«module» CanIf

CanIf

«module» SoAd

«module» SoAd

<span id="page-39-0"></span>**9.3 XCP on Ethernet**

<span id="page-39-1"></span>**9.3.1 Xcp on Ethernet Transmit**

XCPonEth: Xcp «module»

Xcp\_TxConfirmation()

XCPonEth: Xcp «module»

Xcp\_RxIndication()

<span id="page-39-2"></span>**9.3.2 Xcp on Ethernet Receive Indication**

PduR\_XcpTransmit()

PduR

**Figure 9.5: Xcp on Ethernet Transmit**

PduR

**Figure 9.6: Xcp on Ethernet Receive Indication**

40 of 88 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

SoAd\_IfTransmit()

PduR\_SoAdlfTxConfirmation()

PduR\_SoAdIfRxIndication()

<span id="page-40-0"></span>**10 Configuration specification**

<span id="page-40-1"></span>**10.1 How to read this chapter**

*Upstream requirements:* [SRS\\_BSW\\_00159](#page-14-16)

all information to configure the XCP.c

*Upstream requirements:* [SRS\\_BSW\\_00167](#page-14-17)

*Upstream requirements:* [SRS\\_BSW\\_00167](#page-14-17)

configuration time, wherever possible.c

<span id="page-40-3"></span>**[SWS\_Xcp\_00102]**

<span id="page-40-4"></span>**[SWS\_Xcp\_00103]**

<span id="page-40-5"></span>**[SWS\_Xcp\_00104]**

time.c

XCP.

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-40-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-40-2) specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in [\[2\]](#page-9-3).

The following chapters summarize all configuration parameters. The detailed meanings

dThe listed configuration items can be derived from a network description database, which is based on the EcuConfigurationTemplate. The configuration tool shall extract

dThe configuration tool must check the consistency of the configuration at configuration

dConfiguration rules and constraints for plausibility checks shall be performed during

41 of 88 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

intend to leave Chapter [10.1](#page-40-1) in the specification to guarantee comprehension.

Chapter [10.3](#page-78-0) specifies published information of the module XCP.

<span id="page-40-2"></span>**10.2 Containers and configuration parameters**

of the parameters describe Chapter [7](#page-17-0) and Chapter [8.](#page-27-0)

<span id="page-41-2"></span>**[SWS\_Xcp\_00105]**

<span id="page-41-0"></span>**10.2.1 Xcp**

**Included Containers**

<span id="page-41-1"></span>**10.2.2 XcpGeneral**

**Configuration Parameters**

**Included Parameters**

<span id="page-41-3"></span>**Container Name** XcpGeneral **Parent Container** [Xcp](#page-41-4)

c

*Upstream requirements:* [SRS\\_BSW\\_00167](#page-14-17)

**Module Name** Xcp

**Post-Build Variant Support** true

dThese dependencies between FlexRay Interface and FlexRay Driver configuration

[XcpConfig](#page-53-1) 1 This container contains the configuration parameters and sub

[XcpGeneral](#page-41-3) 1 This container contains the general configuration parameters of the XCP.

**[ECUC\_Xcp\_00001] Definition of EcucParamConfContainerDef XcpGeneral** d

**Description** This container contains the general configuration parameters of the XCP.

[XcpDaqConfigType](#page-42-0) 1 [\[ECUC\\_Xcp\\_00164\]](#page-42-1) [XcpDaqCount](#page-43-0) 1 [\[ECUC\\_Xcp\\_00012\]](#page-43-1) [XcpDevErrorDetect](#page-43-2) 1 [\[ECUC\\_Xcp\\_00003\]](#page-43-3) [XcpFlashProgrammingEnabled](#page-44-0) 1 [\[ECUC\\_Xcp\\_00181\]](#page-44-1) [XcpIdentificationFieldType](#page-44-2) 1 [\[ECUC\\_Xcp\\_00170\]](#page-44-3) [XcpMainFunctionPeriod](#page-44-4) 1 [\[ECUC\\_Xcp\\_00014\]](#page-44-5)

5

42 of 88 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

**Parameter Name Multiplicity ECUC ID**

<span id="page-41-4"></span>containers of the AUTOSAR Xcp module.

must be provided at configuration time by the configuration tools.c

**[ECUC\_Xcp\_00182] Definition of EcucModuleDef Xcp** d

**Supported Config Variants** VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

**Description** Configuration of the XCP module

**Container Name Multiplicity Scope / Dependency**

4

<span id="page-42-1"></span>**[ECUC\_Xcp\_00164] Definition of EcucEnumerationParamDef XcpDaqConfigType**

**Description** Sets the DAQ\_CONFIG\_TYPE bit within the DAQ\_PROPERTIES parameter to "static"

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

5

43 of 88 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

<span id="page-42-0"></span>or to "dynamic". If DAQ\_STATIC is selected, the DAQ\_CONFIG\_TYPE bit is set to "0".

DAQ\_STATIC If DAQ\_STATIC is selected, the DAQ\_CONFIG\_

TYPE bit is set to '0'

CONFIG\_TYPE bit is set to '1'

If DAQ\_DYNAMIC is selected, the DAQ\_CONFIG\_TYPE bit is set to "1".

DAQ\_DYNAMIC If DAQ\_DYNAMIC is selected, the DAQ\_

**Parameter Name Multiplicity ECUC ID**

[XcpMaxCto](#page-45-0) 1 [\[ECUC\\_Xcp\\_00004\]](#page-45-1) [XcpMaxDto](#page-45-2) 1 [\[ECUC\\_Xcp\\_00005\]](#page-45-3) [XcpMaxEventChannel](#page-46-0) 1 [\[ECUC\\_Xcp\\_00011\]](#page-46-1) [XcpMinDaq](#page-46-2) 1 [\[ECUC\\_Xcp\\_00013\]](#page-46-3) [XcpOdtCount](#page-46-4) 1 [\[ECUC\\_Xcp\\_00054\]](#page-46-5) [XcpOdtEntriesCount](#page-47-0) 1 [\[ECUC\\_Xcp\\_00059\]](#page-47-1) [XcpOdtEntrySizeDaq](#page-47-2) 1 [\[ECUC\\_Xcp\\_00177\]](#page-47-3) [XcpOdtEntrySizeStim](#page-48-0) 1 [\[ECUC\\_Xcp\\_00178\]](#page-48-1) [XcpOnCanEnabled](#page-48-2) 1 [\[ECUC\\_Xcp\\_00006\]](#page-48-3) [XcpOnCddEnabled](#page-48-4) 1 [\[ECUC\\_Xcp\\_00009\]](#page-48-5) [XcpOnEthernetEnabled](#page-49-1) 1 [\[ECUC\\_Xcp\\_00008\]](#page-49-2) [XcpOnFlexRayEnabled](#page-49-3) 1 [\[ECUC\\_Xcp\\_00007\]](#page-49-4) [XcpPrescalerSupported](#page-49-5) 1 [\[ECUC\\_Xcp\\_00169\]](#page-49-0) [XcpSuppressTxSupport](#page-50-0) 1 [\[ECUC\\_Xcp\\_00176\]](#page-50-1) [XcpTimestampTicks](#page-50-2) 1 [\[ECUC\\_Xcp\\_00167\]](#page-50-3) [XcpTimestampType](#page-51-0) 1 [\[ECUC\\_Xcp\\_00166\]](#page-51-1) [XcpTimestampUnit](#page-51-2) 1 [\[ECUC\\_Xcp\\_00168\]](#page-51-3) [XcpVersionInfoApi](#page-52-0) 1 [\[ECUC\\_Xcp\\_00002\]](#page-52-1) [XcpCounterRef](#page-52-2) 1 [\[ECUC\\_Xcp\\_00162\]](#page-52-3) [XcpNvRamBlockIdRef](#page-52-4) 0..1 [\[ECUC\\_Xcp\\_00180\]](#page-52-5)

**Included Parameters**

**No Included Containers**

**Parameter Name** XcpDaqConfigType **Parent Container** [XcpGeneral](#page-41-3)

**Type** EcucEnumerationParamDef

**Multiplicity** 1

**Post-Build Variant Value** false

**Value Configuration Class**

c

d

**Range**

4

<span id="page-43-1"></span>**[ECUC\_Xcp\_00012] Definition of EcucIntegerParamDef XcpDaqCount** d

**Link time** –

**Post-build time** –

<span id="page-43-3"></span>**[ECUC\_Xcp\_00003] Definition of EcucBooleanParamDef XcpDevErrorDetect** d

<span id="page-43-2"></span>• true: detection and notification is enabled. • false: detection and notification is disabled.

**Link time** –

**Post-build time** –

44 of 88 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

**Pre-compile time** X All Variants

**Description** Switches the development error detection and notification on or off.

**Description** Indicates the number of DAQ lists for dynamic configuration.

DAQ\_DYNAMIC

dependency: If DAQ\_CONFIG\_TYPE = dynamic, MAX\_DAQ equals MIN\_DAQ+DAQ\_

**Pre-compile time** X VARIANT-PRE-COMPILE

dependency: This parameter is available only if XcpDaqConfigType is set to "1" i.e

**Scope / Dependency** scope: ECU

**Parameter Name** XcpDaqCount **Parent Container** [XcpGeneral](#page-41-3)

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Parameter Name** XcpDevErrorDetect **Parent Container** [XcpGeneral](#page-41-3)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

c

c

c

<span id="page-43-0"></span>COUNT.

<span id="page-44-1"></span>**[ECUC\_Xcp\_00181] Definition of EcucBooleanParamDef XcpFlashProgramming**

<span id="page-44-0"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-44-3"></span>**[ECUC\_Xcp\_00170] Definition of EcucEnumerationParamDef XcpIdentification**

**Description** Type of Identification Field the slave will use when transferring DAQ Packets to the

ABSOLUTE Absolute ODT number

**Pre-compile time** X All Variants

**Link time** –

<span id="page-44-4"></span>**Post-build time** –

<span id="page-44-5"></span>**[ECUC\_Xcp\_00014] Definition of EcucFloatParamDef XcpMainFunctionPeriod** d

**Description** The XCP does not require this information but the BSW scheduler, which invokes the main function, needs it in order to plan its tasks. 5

45 of 88 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

STIM Packets to the slave.

<span id="page-44-2"></span>master. The master has to use the same Type of Identification Field when transferring

RELATIVE\_BYTE Relative ODT number, absolute DAQ list number (BYTE) RELATIVE\_WORD Relative ODT number, absolute DAQ list number (WORD)

RELATIVE\_WORD\_ALIGNED Relative ODT number, absolute DAQ list number (WORD, aligned).

**Enabled** d

c

**FieldType** d

**Range**

c

**Parameter Name** XcpFlashProgrammingEnabled

**Type** EcucBooleanParamDef

**Parameter Name** XcpIdentificationFieldType

**Type** EcucEnumerationParamDef

**Description** Enabling of XCP Flash programming functionality

**Parent Container** [XcpGeneral](#page-41-3)

**Scope / Dependency** scope: local

**Parent Container** [XcpGeneral](#page-41-3)

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [XcpGeneral](#page-41-3)

**Parameter Name** XcpMainFunctionPeriod

**Value Configuration Class**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

46 of 88 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

**Link time** –

<span id="page-45-2"></span>**Post-build time** –

<span id="page-45-3"></span>**[ECUC\_Xcp\_00005] Definition of EcucIntegerParamDef XcpMaxDto** d

**Description** MAX\_DTO shows the maximum length of a DTO packet in bytes.

**Link time** –

<span id="page-45-0"></span>**Post-build time** –

<span id="page-45-1"></span>**[ECUC\_Xcp\_00004] Definition of EcucIntegerParamDef XcpMaxCto** d

**Description** MAX\_CTO shows the maximum length of a CTO packet in bytes.

**Multiplicity** 1

**Value Configuration Class**

c

c

c

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** XcpMaxCto **Parent Container** [XcpGeneral](#page-41-3)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** 8 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** XcpMaxDto **Parent Container** [XcpGeneral](#page-41-3)

**Range** 8 .. 65535

**Scope / Dependency** scope: local

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Type** EcucFloatParamDef

<span id="page-46-1"></span>**[ECUC\_Xcp\_00011] Definition of EcucIntegerParamDef XcpMaxEventChannel** d

<span id="page-46-0"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

<span id="page-46-2"></span>**Post-build time** –

<span id="page-46-3"></span>**[ECUC\_Xcp\_00013] Definition of EcucIntegerParamDef XcpMinDaq** d

**Description** Indicates the number of predefined, read only DAQ lists on the XCP slave.

**Link time** –

**Post-build time** –

<span id="page-46-5"></span>**[ECUC\_Xcp\_00054] Definition of EcucIntegerParamDef XcpOdtCount** d

<span id="page-46-4"></span>configuration.

**Value Configuration Class Pre-compile time** X All Variants

**Description** This parameter indicates the amount of ODTs of a DAQ list using dynamic DAQ list

**Link time** –

5

47 of 88 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

**Parameter Name** XcpMaxEventChannel

**Type** EcucIntegerParamDef

**Parent Container** [XcpGeneral](#page-41-3)

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Parameter Name** XcpMinDaq **Parent Container** [XcpGeneral](#page-41-3)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parameter Name** XcpOdtCount **Parent Container** [XcpGeneral](#page-41-3)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Range** 0 .. 252 **Default value** – **Post-Build Variant Value** false

**Description** – **Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

c

c

4

<span id="page-47-1"></span>**[ECUC\_Xcp\_00059] Definition of EcucIntegerParamDef XcpOdtEntriesCount** d

**Description** Indicates the amount of entries into an ODT using dynamic DAQ list configuration.

**Link time** –

**Post-build time** –

<span id="page-47-3"></span>**[ECUC\_Xcp\_00177] Definition of EcucIntegerParamDef XcpOdtEntrySizeDaq** d

**Description** Indicates the size of an element described by an ODT entry to the DaqListType for a

**Link time** –

**Post-build time** –

48 of 88 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

**Pre-compile time** X All Variants

DAQ\_DYNAMIC

<span id="page-47-2"></span>DAQ.

**Pre-compile time** X All Variants

dependency: This parameter is available only if XcpDaqConfigType is set to "1" i.e

dependency: This parameter is available only if XcpDaqConfigType is set to "1" i.e

**Post-build time** –

<span id="page-47-0"></span>DAQ\_DYNAMIC

**Scope / Dependency** scope: ECU

**Parameter Name** XcpOdtEntriesCount

**Type** EcucIntegerParamDef

**Parent Container** [XcpGeneral](#page-41-3)

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parameter Name** XcpOdtEntrySizeDaq

**Type** EcucIntegerParamDef

**Parent Container** [XcpGeneral](#page-41-3)

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

c

c

c

<span id="page-48-1"></span>**[ECUC\_Xcp\_00178] Definition of EcucIntegerParamDef XcpOdtEntrySizeStim** d

**Description** Indicates the size of an element described by an ODT entry to the DaqListType for a

**Link time** –

<span id="page-48-2"></span>**Post-build time** –

<span id="page-48-3"></span>**[ECUC\_Xcp\_00006] Definition of EcucBooleanParamDef XcpOnCanEnabled** d

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

49 of 88 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

**Link time** –

<span id="page-48-4"></span>**Post-build time** –

<span id="page-48-5"></span>**[ECUC\_Xcp\_00009] Definition of EcucBooleanParamDef XcpOnCddEnabled** d

**Parameter Name** XcpOdtEntrySizeStim

**Type** EcucIntegerParamDef

<span id="page-48-0"></span>stim.

**Parent Container** [XcpGeneral](#page-41-3)

**Multiplicity** 1

**Value Configuration Class**

c

c

c

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parameter Name** XcpOnCanEnabled **Parent Container** [XcpGeneral](#page-41-3)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Scope / Dependency** scope: local

**Parameter Name** XcpOnCddEnabled **Parent Container** [XcpGeneral](#page-41-3)

**Type** EcucBooleanParamDef

**Description** Enabling of XCPonCdd functionality

**Value Configuration Class**

**Description** Enabling of XCPonCAN functionality

<span id="page-49-2"></span>**[ECUC\_Xcp\_00008] Definition of EcucBooleanParamDef XcpOnEthernetEnabled**

<span id="page-49-1"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-49-4"></span>**[ECUC\_Xcp\_00007] Definition of EcucBooleanParamDef XcpOnFlexRayEnabled**

<span id="page-49-3"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-49-0"></span>**[ECUC\_Xcp\_00169] Definition of EcucBooleanParamDef XcpPrescalerSupported**

**Description** This parameter enables and disables the support for Prescaler support. True is

**Link time** –

5

50 of 88 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

<span id="page-49-5"></span>Enabled, False is disabled

**Value Configuration Class Pre-compile time** X All Variants

d

c

d

c

d

**Parameter Name** XcpOnEthernetEnabled

**Type** EcucBooleanParamDef

**Parameter Name** XcpOnFlexRayEnabled

**Type** EcucBooleanParamDef

**Parameter Name** XcpPrescalerSupported

**Type** EcucBooleanParamDef

**Description** Enabling of XCPonFlexRay functionality

**Parent Container** [XcpGeneral](#page-41-3)

**Scope / Dependency** scope: local

**Parent Container** [XcpGeneral](#page-41-3)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Description** Enabling of XCPonEthernet functionality

**Parent Container** [XcpGeneral](#page-41-3)

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

4

<span id="page-50-1"></span>**[ECUC\_Xcp\_00176] Definition of EcucBooleanParamDef XcpSuppressTxSupport**

**Description** Switches the support of suppressing transmission of PDUs per communication channel

**Pre-compile time** X All Variants

**Link time** –

<span id="page-50-2"></span>**Post-build time** –

<span id="page-50-3"></span>**[ECUC\_Xcp\_00167] Definition of EcucIntegerParamDef XcpTimestampTicks** d

**Description** This parameter defines the timestamp that will increment based TIMESTAMP\_TICKS per unit and wrap around if an overflow occurs.

**Link time** –

**Post-build time** –

51 of 88 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

**Pre-compile time** X All Variants

<span id="page-50-0"></span>on or off. TRUE: Suppressing of TxPDUs supported FALSE: Suppressing of TxPDUs

**Post-build time** –

**Scope / Dependency** scope: local

**Parent Container** [XcpGeneral](#page-41-3)

**Scope / Dependency** scope: local

**Parameter Name** XcpTimestampTicks

**Type** EcucIntegerParamDef

**Parent Container** [XcpGeneral](#page-41-3)

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Parameter Name** XcpSuppressTxSupport

**Type** EcucBooleanParamDef

not supported

c

d

c

c

<span id="page-51-1"></span>**[ECUC\_Xcp\_00166] Definition of EcucEnumerationParamDef XcpTimestamp**

**Description** This parameter indicates the number of bytes used for the timestamp field. In case No\_

<span id="page-51-0"></span>TIME\_STAMP is selected the timestamp field is not available.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-51-3"></span>**[ECUC\_Xcp\_00168] Definition of EcucEnumerationParamDef XcpTimestampUnit**

**Description** This parameter indicates the resolution of the data acquisition clock of the slave when

TIMESTAMP\_UNIT\_100MS Unit is 100 millisecond. TIMESTAMP\_UNIT\_100NS Unit is 100 nanosecond. TIMESTAMP\_UNIT\_100PS Unit is 100 picosecond. TIMESTAMP\_UNIT\_100US Unit is 100 microsecond. TIMESTAMP\_UNIT\_10MS Unit is 10 millisecond. TIMESTAMP\_UNIT\_10NS Unit is 10 nanosecond. TIMESTAMP\_UNIT\_10PS Unit is 10 picosecond. TIMESTAMP\_UNIT\_10US Unit is 10 microsecond. TIMESTAMP\_UNIT\_1MS Unit is 1 millisecond. TIMESTAMP\_UNIT\_1NS Unit is 1 nonasecond. TIMESTAMP\_UNIT\_1PS Unit is 1 picosecond. TIMESTAMP\_UNIT\_1S Unit is 1 second.

TIMESTAMP\_UNIT\_1US Unit is 1 microsecond.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

5

52 of 88 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

<span id="page-51-2"></span>transferring data to master.

FOUR\_BYTE timestamp field has the size of four byte.

ONE\_BYTE timestamp field has the size of one byte.

TWO\_BYTE timestamp field has the size of two byte.

NO\_TIME\_STAMP timestamp field is not available.

**Type** d

**Range**

c

d

**Range**

**Parameter Name** XcpTimestampType **Parent Container** [XcpGeneral](#page-41-3)

**Type** EcucEnumerationParamDef

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** XcpTimestampUnit **Parent Container** [XcpGeneral](#page-41-3)

**Type** EcucEnumerationParamDef

**Multiplicity** 1

**Post-Build Variant Value** false

**Value Configuration Class**

**Value Configuration Class**

4

<span id="page-52-1"></span>**[ECUC\_Xcp\_00002] Definition of EcucBooleanParamDef XcpVersionInfoApi** d

**Pre-compile time** X All Variants

<span id="page-52-2"></span>**Pre-compile time** X All Variants

<span id="page-52-0"></span>TRUE: XCP\_GetVersionInfo() API service exists FALSE: XCP\_GetVersionInfo() API

**Description** Enables/disables the existence of the XCP\_GetVersionInfo() API service.

**Link time** –

**Post-build time** –

<span id="page-52-3"></span>**[ECUC\_Xcp\_00162] Definition of EcucReferenceDef XcpCounterRef** d

**Description** This parameter contains a reference to the counter, which is used by XCP.

**Link time** –

**Post-build time** –

<span id="page-52-5"></span>**[ECUC\_Xcp\_00180] Definition of EcucReferenceDef XcpNvRamBlockIdRef** d

**Description** This reference contains the link to a non-volatile memory block to be used in the

available directly after start-up of the ECU.

5

53 of 88 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

**Type** Symbolic name reference to NvMBlockDescriptor

<span id="page-52-4"></span>feature "RESUME MODE" so this information has to be stored non volatile to be

service does not exist

**Scope / Dependency** scope: local

**Parameter Name** XcpVersionInfoApi **Parent Container** [XcpGeneral](#page-41-3)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** XcpCounterRef **Parent Container** [XcpGeneral](#page-41-3)

**Type** Reference to OsCounter

**Parameter Name** XcpNvRamBlockIdRef

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [XcpGeneral](#page-41-3)

**Multiplicity** 0..1

c

c

c

4

**Link time** –

**Link time** –

**[ECUC\_Xcp\_00020] Definition of EcucParamConfContainerDef XcpConfig** d

**Description** This container contains the configuration parameters and sub containers of the

[XcpCommunicationChannel](#page-72-1) 0..\* This container represents the configuration of the communication

[XcpPageSwitching](#page-74-1) 0..1 This container represents configuration of the page switching feature. [XcpPdu](#page-69-2) 1..\* Contains PDU information. A PDU may be either a transmission

54 of 88 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

[XcpDaqList](#page-54-1) 1..\* This container contains the configuration of the DAQs. [XcpEventChannel](#page-63-0) 1..\* This container contains the configuration of event channels on

channel of XCP.

the XCP slave.

PDU or a reception PDU.

<span id="page-53-1"></span>AUTOSAR Xcp module.

**Container Name Multiplicity Scope / Dependency**

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Container Name** XcpConfig **Parent Container** [Xcp](#page-41-4)

**Multiplicity Configuration Class**

**Value Configuration Class**

<span id="page-53-0"></span>**10.2.3 XcpConfig**

**Configuration Parameters**

**No Included Parameters**

**Included Containers**

c

c

XcpOdt: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

XcpDto: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

+subContainer

+subContainer

XcpSegment: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

Xcp: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

XcpConfig: EcucParamConfContainerDef

+container

<span id="page-54-0"></span>**10.2.4 XcpDaqList**

**Configuration Parameters**

**Included Parameters**

**Container Name** XcpDaqList **Parent Container** [XcpConfig](#page-53-1)

XcpEventChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

XcpDaqList: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

XcpCommunicationChannel: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

XcpPageSwitching: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-54-1"></span>**Figure 10.1: Diagram XcpConfig**

**[ECUC\_Xcp\_00050] Definition of EcucParamConfContainerDef XcpDaqList** d

+subContainer

**Description** This container contains the configuration of the DAQs.

**Parameter Name Multiplicity ECUC ID**

[XcpDaqListNumber](#page-55-0) 1 [\[ECUC\\_Xcp\\_00051\]](#page-55-1) [XcpDaqListType](#page-55-2) 1 [\[ECUC\\_Xcp\\_00052\]](#page-55-3) [XcpMaxOdt](#page-56-1) 1 [\[ECUC\\_Xcp\\_00053\]](#page-56-2) [XcpMaxOdtEntries](#page-56-3) 1 [\[ECUC\\_Xcp\\_00058\]](#page-56-4)

55 of 88 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

+subContainer

+subContainer

+subContainer

+subContainer

XcpPdu: EcucChoiceContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

**Included Containers**

c

c

**Range**

c

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** XcpDaqListNumber **Parent Container** [XcpDaqList](#page-54-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 0 .. 65534

**Scope / Dependency** scope: ECU

**Parameter Name** XcpDaqListType **Parent Container** [XcpDaqList](#page-54-1)

**Type** EcucEnumerationParamDef

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**Description** Index number of the DAQ list

[XcpDto](#page-56-5) 0..\* This container collects data transfer object specific parameters

[XcpOdt](#page-58-1) 0..\* This container contains ODT-specific parameter for the DAQ list.

<span id="page-55-1"></span>**[ECUC\_Xcp\_00051] Definition of EcucIntegerParamDef XcpDaqListNumber** d

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**Description** This indicates whether this DAQ list represents a DAQ or a STIM.

<span id="page-55-3"></span>**[ECUC\_Xcp\_00052] Definition of EcucEnumerationParamDef XcpDaqListType** d

<span id="page-55-2"></span>DAQ This DAQ list is a DAQ.

STIM This DAQ list is a STIM.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

56 of 88 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

DAQ\_STIM This DAQ list can be DAQ or STIM.

<span id="page-55-0"></span>for the DAQ list.

**Pre-compile time** X All Variants

<span id="page-56-2"></span>**[ECUC\_Xcp\_00053] Definition of EcucIntegerParamDef XcpMaxOdt** d

<span id="page-56-1"></span>configuration)

**Description** MAX\_ODT indicates the maximum amount of ODTs in this DAQ list (STATIC

**Link time** –

**Post-build time** –

<span id="page-56-4"></span>**[ECUC\_Xcp\_00058] Definition of EcucIntegerParamDef XcpMaxOdtEntries** d

**Description** This parameter indicates the maximum amount of entries in an ODT of this DAQ list

**Link time** –

**Post-build time** –

**[ECUC\_Xcp\_00065] Definition of EcucParamConfContainerDef XcpDto** d

**Description** This container collects data transfer object specific parameters for the DAQ list.

57 of 88 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

**Pre-compile time** X All Variants

<span id="page-56-5"></span>dependency: only available if XcpDaqConfigType is "DAQ\_STATIC" (bit set to '0')

<span id="page-56-3"></span>(STATIC configuration).

**Pre-compile time** X All Variants

dependency: only available if XcpDaqConfigType is "DAQ\_STATIC" (bit set to '0')

**Parameter Name** XcpMaxOdt **Parent Container** [XcpDaqList](#page-54-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

c

c

**Range** 0 .. 252 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parameter Name** XcpMaxOdtEntries **Parent Container** [XcpDaqList](#page-54-1)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

<span id="page-56-0"></span>**10.2.5 XcpDto**

**Configuration Parameters**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Container Name** XcpDto **Parent Container** [XcpDaqList](#page-54-1)

**Included Parameters**

**No Included Containers**

**Parameter Name** XcpDtoPid **Parent Container** [XcpDto](#page-56-5)

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 251 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parameter Name** XcpDto2PduMapping

**Type** Choice reference to [ [XcpRxPdu,](#page-70-0) [XcpTxPdu](#page-71-1) ]

**Parent Container** [XcpDto](#page-56-5)

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

c

c

d

c

**Parameter Name Multiplicity ECUC ID**

[XcpDtoPid](#page-57-0) 1 [\[ECUC\\_Xcp\\_00066\]](#page-57-1) [XcpDto2PduMapping](#page-57-2) 1 [\[ECUC\\_Xcp\\_00067\]](#page-57-3)

<span id="page-57-1"></span>**[ECUC\_Xcp\_00066] Definition of EcucIntegerParamDef XcpDtoPid** d

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Description** Packet identifier (PID) of the DTO that identifies the ODT the content of the DTO.

**Link time** –

**Post-build time** –

<span id="page-57-3"></span>**[ECUC\_Xcp\_00067] Definition of EcucChoiceReferenceDef XcpDto2PduMapping**

**Description** This reference specifies the mapping of the DTO to the PDUs from the lower-layer interfaces (CanIf, FrIf, SoAd and Cdd).

**Link time** –

**Post-build time** –

58 of 88 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

<span id="page-57-2"></span>A reference to a XcpRxPdu is only feasible if the the DaqListType is DAQ\_STIM. A

reference to a XcpTxPdu is only feasible if the DaqListType is DAQ.

**Pre-compile time** X All Variants

<span id="page-57-0"></span>**Pre-compile time** X All Variants

<span id="page-58-0"></span>**10.2.6 XcpOdt**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

c

<span id="page-58-1"></span>**Container Name** XcpOdt **Parent Container** [XcpDaqList](#page-54-1)

**[ECUC\_Xcp\_00055] Definition of EcucParamConfContainerDef XcpOdt** d

**Description** This container contains ODT-specific parameter for the DAQ list.

[XcpOdtEntryMaxSize](#page-58-2) 1 [\[ECUC\\_Xcp\\_00060\]](#page-58-3) [XcpOdtNumber](#page-58-4) 0..1 [\[ECUC\\_Xcp\\_00057\]](#page-58-5) [XcpOdt2DtoMapping](#page-59-1) 0..1 [\[ECUC\\_Xcp\\_00056\]](#page-59-2)

[XcpOdtEntry](#page-59-3) 1..\* This container collects all configuration parameters that

<span id="page-58-3"></span>**[ECUC\_Xcp\_00060] Definition of EcucIntegerParamDef XcpOdtEntryMaxSize** d

**Description** This parameter indicates the upper limit for the size of the element described by an

**Link time** –

**Post-build time** –

<span id="page-58-5"></span>**[ECUC\_Xcp\_00057] Definition of EcucIntegerParamDef XcpOdtNumber** d

<span id="page-58-4"></span>5

59 of 88 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

**Pre-compile time** X All Variants

comprise an ODT entry.

<span id="page-58-2"></span>ODT entry. Depending on the DaqListType this ODT belongs to it describes the limit for a DAQ (MAX\_ODT\_ENTRY\_SIZE\_DAQ) or a STIM (MAX\_ODT\_ENTRY\_SIZE\_STIM).

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** XcpOdtEntryMaxSize

**Type** EcucIntegerParamDef

**Parent Container** [XcpOdt](#page-58-1)

**Range** 0 .. 254 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parameter Name** XcpOdtNumber **Parent Container** [XcpOdt](#page-58-1)

**Description** Index number of this ODT within the DAQ list.

**Multiplicity** 1

**Value Configuration Class**

4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-59-2"></span>**[ECUC\_Xcp\_00056] Definition of EcucReferenceDef XcpOdt2DtoMapping** d

**Description** This reference maps the ODT to the according DTO in which it will be transmitted.

**Link time** –

<span id="page-59-3"></span>**Post-build time** –

**[ECUC\_Xcp\_00061] Definition of EcucParamConfContainerDef XcpOdtEntry** d

**Description** This container collects all configuration parameters that comprise an ODT entry.

60 of 88 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

<span id="page-59-1"></span>**Pre-compile time** X All Variants

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

**Range** 0 .. 251 **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parameter Name** XcpOdt2DtoMapping

**Type** Reference to [XcpDto](#page-56-5)

**Parent Container** [XcpOdt](#page-58-1)

**Multiplicity** 0..1

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Container Name** XcpOdtEntry **Parent Container** [XcpOdt](#page-58-1)

**Value Configuration Class**

<span id="page-59-0"></span>**10.2.7 XcpOdtEntry**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Parameter Name** XcpOdtEntryAddress

**Type** EcucLinkerSymbolDef

**Parent Container** [XcpOdtEntry](#page-59-3)

**Multiplicity** 0..1

**Default value** – **maxLength** – **minLength** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: ECU

**Parameter Name** XcpOdtEntryBitOffset

**Type** EcucIntegerParamDef

**Parent Container** [XcpOdtEntry](#page-59-3)

**Multiplicity** 0..1

**Range** 0 .. 31 **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Value Configuration Class**

c

c

**Parameter Name Multiplicity ECUC ID**

**Description** Memory address that the ODT entry is referencing to.

[XcpOdtEntryAddress](#page-60-0) 0..1 [\[ECUC\\_Xcp\\_00063\]](#page-60-1) [XcpOdtEntryBitOffset](#page-60-2) 0..1 [\[ECUC\\_Xcp\\_00179\]](#page-60-3) [XcpOdtEntryLength](#page-61-0) 0..1 [\[ECUC\\_Xcp\\_00064\]](#page-61-1) [XcpOdtEntryNumber](#page-61-2) 0..1 [\[ECUC\\_Xcp\\_00062\]](#page-61-3)

<span id="page-60-1"></span>**[ECUC\_Xcp\_00063] Definition of EcucLinkerSymbolDef XcpOdtEntryAddress** d

<span id="page-60-0"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-60-2"></span>**Post-build time** –

**Description** Represent the bit offset in case of the element represents status bit.

**Multiplicity Configuration Class Pre-compile time** X All Variants

<span id="page-60-3"></span>**[ECUC\_Xcp\_00179] Definition of EcucIntegerParamDef XcpOdtEntryBitOffset** d

5

61 of 88 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

5

62 of 88 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

**Value Configuration Class Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Link time** –

<span id="page-61-0"></span>**Post-build time** –

<span id="page-61-1"></span>**[ECUC\_Xcp\_00064] Definition of EcucIntegerParamDef XcpOdtEntryLength** d

**Description** Length of the referenced memory area that is referenced by the ODT entry.

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-61-2"></span>**Post-build time** –

<span id="page-61-3"></span>**[ECUC\_Xcp\_00062] Definition of EcucIntegerParamDef XcpOdtEntryNumber** d

**Value Configuration Class**

c

c

**Scope / Dependency** scope: ECU

**Parameter Name** XcpOdtEntryLength **Parent Container** [XcpOdtEntry](#page-59-3)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parameter Name** XcpOdtEntryNumber **Parent Container** [XcpOdtEntry](#page-59-3)

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Multiplicity Configuration Class**

**Range** 0 .. 254 **Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Description** Index number of the ODT entry

XcpOdtEntryNumber: EcucIntegerParamDef min = 0 max = 254 lowerMultiplicity = 0 upperMultiplicity = 1

XcpOdtEntryAddress: EcucLinkerSymbolDef lowerMultiplicity = 0 upperMultiplicity = 1

XcpOdtEntryLength: EcucIntegerParamDef min = 0 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1

XcpOdtEntryBitOffset: EcucIntegerParamDef min = 0 max = 31 lowerMultiplicity = 0 upperMultiplicity = 1

XcpOdtEntryMaxSize: EcucIntegerParamDef min = 0 max = 254

+parameter

+parameter

+parameter

+parameter

+destination

XcpDto: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

4

XcpOdtNumber: EcucIntegerParamDef

XcpOdt2DtoMapping: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

XcpDaqList: EcucParamConfContainerDef

symbolicNameValue = true lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

XcpOdtEntry: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

**Figure 10.2: Diagram XcpOdtEntry**

**[ECUC\_Xcp\_00150] Definition of EcucParamConfContainerDef XcpEventChan-**

63 of 88 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

min = 0 max = 251

+parameter

+subContainer

+reference

**Post-build time** –

**Scope / Dependency** scope: ECU

XcpOdt: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

<span id="page-62-0"></span>**10.2.8 XcpEventChannel**

**nel** d

lowerMultiplicity = 1 upperMultiplicity = \*

c

<span id="page-63-0"></span>**Container Name** XcpEventChannel **Parent Container** [XcpConfig](#page-53-1)

**Parameter Name** XcpEventChannelConsistency

**Type** EcucEnumerationParamDef

**Description** Type of consistency used by event channel

**Parent Container** [XcpEventChannel](#page-63-0)

**Multiplicity** 1

**Default value** [ODT](#page-63-3) **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Consistency** d

**Range**

c

c

**Description** This container contains the configuration of event channels on the XCP slave.

<span id="page-63-2"></span>**[ECUC\_Xcp\_00171] Definition of EcucEnumerationParamDef XcpEventChannel**

<span id="page-63-1"></span>DAQ Consistency on DAQ list level EVENT Consistency on Event Channel Level

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

64 of 88 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

<span id="page-63-3"></span>ODT Consistency on ODT level (default value).

**Parameter Name Multiplicity ECUC ID**

[XcpEventChannelConsistency](#page-63-1) 1 [\[ECUC\\_Xcp\\_00171\]](#page-63-2) [XcpEventChannelMaxDaqList](#page-64-0) 1 [\[ECUC\\_Xcp\\_00153\]](#page-64-1) [XcpEventChannelNumber](#page-64-2) 1 [\[ECUC\\_Xcp\\_00152\]](#page-64-3) [XcpEventChannelPriority](#page-64-4) 1 [\[ECUC\\_Xcp\\_00154\]](#page-64-5) [XcpEventChannelTimeCycle](#page-65-0) 1 [\[ECUC\\_Xcp\\_00173\]](#page-65-1) [XcpEventChannelTimeUnit](#page-65-2) 0..1 [\[ECUC\\_Xcp\\_00174\]](#page-65-3) [XcpEventChannelType](#page-66-0) 1 [\[ECUC\\_Xcp\\_00172\]](#page-66-1) [XcpEventChannelTriggeredDaqListRef](#page-66-2) 0..\* [\[ECUC\\_Xcp\\_00151\]](#page-66-3)

<span id="page-64-1"></span>**[ECUC\_Xcp\_00153] Definition of EcucIntegerParamDef XcpEventChannelMax**

<span id="page-64-0"></span>**Pre-compile time** X All Variants

**Description** Maximum amount of DAQ lists that are handled by this event channel.

**Link time** –

<span id="page-64-2"></span>**Post-build time** –

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

<span id="page-64-5"></span>**[ECUC\_Xcp\_00154] Definition of EcucIntegerParamDef XcpEventChannelPriority**

<span id="page-64-4"></span>5

65 of 88 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

<span id="page-64-3"></span>**[ECUC\_Xcp\_00152] Definition of EcucIntegerParamDef XcpEventChannelNum-**

**Pre-compile time** X All Variants

**DaqList** d

c

c

d

**ber** d

**Parameter Name** XcpEventChannelMaxDaqList

**Parent Container** [XcpEventChannel](#page-63-0)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Range** 0 .. 255 **Default value** –

**Value Configuration Class**

**Range** 0 .. 65534

**Scope / Dependency** scope: ECU

**Parameter Name** XcpEventChannelPriority **Parent Container** [XcpEventChannel](#page-63-0)

**Description** Priority of the event channel

**Type** EcucIntegerParamDef

**Parameter Name** XcpEventChannelNumber **Parent Container** [XcpEventChannel](#page-63-0)

**Description** Index number of the event channel.

4

<span id="page-65-1"></span>**[ECUC\_Xcp\_00173] Definition of EcucIntegerParamDef XcpEventChannelTime**

**Description** The event channel time cycle indicates which sampling period is used to process this event channel. A value of 0 means 'Not cyclic'.

**Link time** –

**Post-build time** –

<span id="page-65-3"></span>**[ECUC\_Xcp\_00174] Definition of EcucEnumerationParamDef XcpEventChannel**

<span id="page-65-2"></span>TIMESTAMP\_UNIT\_100MS Unit is 100 millisecond. TIMESTAMP\_UNIT\_100NS Unit is 100 nanosecond. TIMESTAMP\_UNIT\_100PS Unit is 100 picosecond. TIMESTAMP\_UNIT\_100US Unit is 100 microsecond. TIMESTAMP\_UNIT\_10MS Unit is 10 millisecond. TIMESTAMP\_UNIT\_10NS Unit is 10 nanosecond. TIMESTAMP\_UNIT\_10PS Unit is 10 picosecond. TIMESTAMP\_UNIT\_10US Unit is 10 microsecond. TIMESTAMP\_UNIT\_1MS Unit is 1 millisecond.

TIMESTAMP\_UNIT\_1NS Unit is 1 nonasecond.

5

66 of 88 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

**Description** This configuration parameter indicates the unit of the event channel time cycle.

**Pre-compile time** X All Variants

**Link time** –

<span id="page-65-0"></span>**Post-build time** –

**Pre-compile time** X All Variants

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parameter Name** XcpEventChannelTimeCycle

**Parent Container** [XcpEventChannel](#page-63-0)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** XcpEventChannelTimeUnit

**Type** EcucEnumerationParamDef

**Parent Container** [XcpEventChannel](#page-63-0)

**Multiplicity** 0..1

**Value Configuration Class**

c

c

**TimeUnit** d

**Range**

**Cycle** d

4

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** XcpEventChannelType **Parent Container** [XcpEventChannel](#page-63-0)

**Type** EcucEnumerationParamDef

**Parameter Name** XcpEventChannelTriggeredDaqListRef

**Description** References all DAQ lists that are trigged by this event channel.

**Multiplicity** 1

**Default value** [DAQ](#page-66-4) **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [XcpEventChannel](#page-63-0)

**Multiplicity** 0..\*

**Value Configuration Class**

**DaqListRef** d

**Multiplicity Configuration Class**

**Value Configuration Class**

c

**Type** d

**Range**

c

TIMESTAMP\_UNIT\_1PS Unit is 1 picosecond. TIMESTAMP\_UNIT\_1S Unit is 1 second. TIMESTAMP\_UNIT\_1US Unit is 1 microsecond.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: Dependent on the Parameter EventChannelTimeCycle. When this parameter is set to 0, the entire event channel time unit parameter shall be ignored.

<span id="page-66-4"></span>DAQ only DAQ supported (default value).

STIM only STIM supported

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-66-3"></span>**[ECUC\_Xcp\_00151] Definition of EcucReferenceDef XcpEventChannelTriggered**

<span id="page-66-2"></span>5

67 of 88 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

DAQ\_STIM Both DAQ and STIM supported (Simultaneously).

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-66-1"></span>**[ECUC\_Xcp\_00172] Definition of EcucEnumerationParamDef XcpEventChannel**

**Description** This configuration parameter indicates what kind of DAQ list can be allocated to this

<span id="page-66-0"></span>event channel.

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

68 of 88 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Type** Reference to [XcpDaqList](#page-54-1)

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

c

XcpEventChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

+container

XcpEventChannelType: EcucEnumerationParamDef lowerMultiplicity = 1 upperMultiplicity = 1 defaultValue = DAQ

XcpEventChannelMaxDaqList: EcucIntegerParamDef

> DAQ: EcucEnumerationLiteralDef

+parameter +literal

DAQ\_STIM: EcucEnumerationLiteralDef

**Figure 10.3: Diagram XcpChannel**

69 of 88 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

STIM: EcucEnumerationLiteralDef

XcpEventChannelPriority: EcucIntegerParamDef

XcpEventChannelNumber: EcucIntegerParamDef

+parameter

+parameter

XcpEventChannelTimeCycle: EcucIntegerParamDef

XcpEventChannelTriggeredDaqListRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

+subContainer

+reference

XcpDaqList: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

XcpEventChannelConsistency: EcucEnumerationParamDef lowerMultiplicity = 1 upperMultiplicity = 1 defaultValue = ODT

XcpEventChannelTimeUnit: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 255

+literal

+literal

+literal

min = 0 max = 255

min = 0 max = 65534 symbolicNameValue = true

+parameter

+parameter

+parameter

+parameter

min = 0 max = 255 lowerMultiplicity = 1 upperMultiplicity = 1

XcpConfig: EcucParamConfContainerDef

Xcp: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1 AUTOSAR CP R24-11

ODT: EcucEnumerationLiteralDef

DAQ: EcucEnumerationLiteralDef

+literal

+literal

+literal

EVENT: EcucEnumerationLiteralDef

TIMESTAMP\_UNIT\_1PS: EcucEnumerationLiteralDef

TIMESTAMP\_UNIT\_10PS: EcucEnumerationLiteralDef

TIMESTAMP\_UNIT\_1NS: EcucEnumerationLiteralDef

TIMESTAMP\_UNIT\_100PS: EcucEnumerationLiteralDef

TIMESTAMP\_UNIT\_10NS: EcucEnumerationLiteralDef

TIMESTAMP\_UNIT\_100NS: EcucEnumerationLiteralDef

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

TIMESTAMP\_UNIT\_1US: EcucEnumerationLiteralDef

TIMESTAMP\_UNIT\_10US: EcucEnumerationLiteralDef

TIMESTAMP\_UNIT\_100US: EcucEnumerationLiteralDef

TIMESTAMP\_UNIT\_1MS: EcucEnumerationLiteralDef

TIMESTAMP\_UNIT\_10MS: EcucEnumerationLiteralDef

TIMESTAMP\_UNIT\_100MS: EcucEnumerationLiteralDef

TIMESTAMP\_UNIT\_1S: EcucEnumerationLiteralDef

XcpRxPduRef: EcucReferenceDef

min = 0 max = 65535 withAuto = true symbolicNameValue = true

XcpRxPduId: EcucIntegerParamDef

XcpTxPduRef: EcucReferenceDef

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

min = 0 max = 65535 withAuto = true symbolicNameValue = true

+destination

+destination

+parameter

+reference

+reference

+parameter

XcpTxPduId: EcucIntegerParamDef

<span id="page-69-0"></span>**10.2.9 XcpPdu**

**No Included Parameters**

<span id="page-69-1"></span>**10.2.10 XcpRxPdu**

**Container Choices**

c

**Choice Container Name** XcpPdu **Parent Container** [XcpConfig](#page-53-1)

**[ECUC\_Xcp\_00100] Definition of EcucChoiceContainerDef XcpPdu** d

<span id="page-69-2"></span>PDU.

**Container Name Multiplicity Scope / Dependency**

XcpConfig: EcucParamConfContainerDef

+container

Xcp: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

XcpPdu: EcucChoiceContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer +choice

[XcpRxPdu](#page-70-0) 0..1 This container specifies received PDUs. [XcpTxPdu](#page-71-1) 0..1 This container specifies transmission PDUs.

**Description** Contains PDU information. A PDU may be either a transmission PDU or a reception

XcpTxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

XcpRxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 10.4: Diagram XcpPdu**

**[ECUC\_Xcp\_00105] Definition of EcucParamConfContainerDef XcpRxPdu** d

70 of 88 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

+choice

<span id="page-70-0"></span>**Container Name** XcpRxPdu **Parent Container** [XcpPdu](#page-69-2)

**Parameter Name** XcpRxPduId **Parent Container** [XcpRxPdu](#page-70-0)

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Parameter Name** XcpRxPduRef **Parent Container** [XcpRxPdu](#page-70-0)

**Type** Reference to Pdu

**Scope / Dependency** scope: ECU

**Description** – **Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

c

**Description** This container specifies received PDUs.

**Parameter Name Multiplicity ECUC ID**

[XcpRxPduId](#page-70-1) 1 [\[ECUC\\_Xcp\\_00106\]](#page-70-2) [XcpRxPduRef](#page-70-3) 1 [\[ECUC\\_Xcp\\_00107\]](#page-70-4)

<span id="page-70-2"></span>**[ECUC\_Xcp\_00106] Definition of EcucIntegerParamDef XcpRxPduId** d

**Description** ID of the PDU that will be received via a Xcp\_<module>RxIndication.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

<span id="page-70-4"></span>**[ECUC\_Xcp\_00107] Definition of EcucReferenceDef XcpRxPduRef** d

**Link time** –

71 of 88 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

<span id="page-70-3"></span>withAuto = true

<span id="page-70-1"></span>**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-71-0"></span>**10.2.11 XcpTxPdu**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

<span id="page-71-1"></span>**Container Name** XcpTxPdu **Parent Container** [XcpPdu](#page-69-2)

**Parameter Name** XcpTxPduId **Parent Container** [XcpTxPdu](#page-71-1)

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Parameter Name** XcpTxPduRef **Parent Container** [XcpTxPdu](#page-71-1)

**Type** Reference to Pdu

**Multiplicity** 1

**Post-Build Variant Value** true

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Description** This container specifies transmission PDUs.

**Parameter Name Multiplicity ECUC ID**

[XcpTxPduId](#page-71-2) 1 [\[ECUC\\_Xcp\\_00103\]](#page-71-3) [XcpTxPduRef](#page-71-4) 1 [\[ECUC\\_Xcp\\_00104\]](#page-71-5)

<span id="page-71-3"></span>**[ECUC\_Xcp\_00103] Definition of EcucIntegerParamDef XcpTxPduId** d

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Description** The PDU identifier, which has to be used by the lower layer BSW module for Tx Confirmations or TriggerTransmits.

**Link time** –

**Post-build time** –

<span id="page-71-5"></span>**[ECUC\_Xcp\_00104] Definition of EcucReferenceDef XcpTxPduRef** d

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

72 of 88 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

<span id="page-71-4"></span>withAuto = true

**Description** Reference to the external PDU definition.

<span id="page-71-2"></span>**Pre-compile time** X All Variants

**[ECUC\_Xcp\_00101] Definition of EcucParamConfContainerDef XcpTxPdu** d

4

**[ECUC\_Xcp\_00183] Definition of EcucParamConfContainerDef XcpCommunica-**

**Description** This container represents the configuration of the communication channel of XCP.

<span id="page-72-3"></span>**[ECUC\_Xcp\_00185] Definition of EcucReferenceDef XcpChannelRxPduRef** d

**Link time** –

73 of 88 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

<span id="page-72-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Parameter Name Multiplicity ECUC ID**

[XcpChannelRxPduRef](#page-72-2) 0..1 [\[ECUC\\_Xcp\\_00185\]](#page-72-3) [XcpChannelTxPduRef](#page-73-0) 1 [\[ECUC\\_Xcp\\_00184\]](#page-73-1) [XcpComMChannelRef](#page-73-2) 1 [\[ECUC\\_Xcp\\_00186\]](#page-73-3)

<span id="page-72-1"></span>**Post-build time** X VARIANT-POST-BUILD

**Link time** –

**Scope / Dependency** scope: ECU

<span id="page-72-0"></span>**10.2.12 XcpCommunicationChannel**

**Parent Container** [XcpConfig](#page-53-1)

**Container Name** XcpCommunicationChannel

**Parameter Name** XcpChannelRxPduRef **Parent Container** [XcpCommunicationChannel](#page-72-1)

**Type** Reference to [XcpRxPdu](#page-70-0)

**Multiplicity** 0..1

**Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**Description** Optional reference to the XCP Rx PDU.

c

**tionChannel** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

<span id="page-73-1"></span>**[ECUC\_Xcp\_00184] Definition of EcucReferenceDef XcpChannelTxPduRef** d

**Link time** –

<span id="page-73-3"></span>**[ECUC\_Xcp\_00186] Definition of EcucReferenceDef XcpComMChannelRef** d

**Link time** –

74 of 88 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

**Description** Reference to the ComM channel the PDUs belong to.

<span id="page-73-0"></span>**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-73-2"></span>**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Parameter Name** XcpChannelTxPduRef **Parent Container** [XcpCommunicationChannel](#page-72-1) **Description** Reference to the XCP Tx PDU.

**Type** Reference to [XcpTxPdu](#page-71-1)

**Parameter Name** XcpComMChannelRef **Parent Container** [XcpCommunicationChannel](#page-72-1)

**Type** Reference to ComMChannel

**Multiplicity** 1

**Post-Build Variant Value** true

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**Scope / Dependency** scope: ECU

**Value Configuration Class**

c

c

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

+destination

Xcp: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

XcpConfig: EcucParamConfContainerDef

+container

XcpCommunicationChannel: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

<span id="page-74-0"></span>**10.2.13 XcpPageSwitching**

**Container Name** XcpPageSwitching

**Parent Container** [XcpConfig](#page-53-1)

**Configuration Parameters**

**No Included Parameters**

**Included Containers**

**ing** d

c

+subContainer

XcpChannelTxPduRef: EcucReferenceDef

XcpComMChannelRef:

+reference

+reference

+reference

EcucReferenceDef ComMChannel:

+destination

+destination

+destination

**Figure 10.5: Diagram XcpCommunicationChannel**

**[ECUC\_Xcp\_00187] Definition of EcucParamConfContainerDef XcpPageSwitch-**

[XcpSegment](#page-75-1) 0..\* This container represents configuration of the page switching

75 of 88 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

<span id="page-74-1"></span>segment element.

**Description** This container represents configuration of the page switching feature.

**Container Name Multiplicity Scope / Dependency**

XcpChannelRxPduRef: EcucReferenceDef upperMultiplicity = 1 lowerMultiplicity = 0

XcpTxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

XcpTxPduRef: EcucReferenceDef

+reference

XcpRxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

XcpRxPduRef: EcucReferenceDef

+reference

EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 256

XcpWorkingPageAddress: EcucLinkerSymbolDef lowerMultiplicity = 1 upperMultiplicity = 1

XcpSegmentLength: EcucIntegerParamDef lowerMultiplicity = 1 upperMultiplicity = 1

XcpPage: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 254

+subContainer +parameter

XcpReferencePageAddress: EcucLinkerSymbolDef lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

<span id="page-75-1"></span>**Figure 10.6: Diagram XcpPageSwitching**

**[ECUC\_Xcp\_00188] Definition of EcucParamConfContainerDef XcpSegment** d

**Description** This container represents configuration of the page switching segment element.

[XcpPage](#page-77-1) 0..254 This container represents configuration of the optional page element.

76 of 88 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

[XcpReferencePageAddress](#page-76-0) 1 [\[ECUC\\_Xcp\\_00189\]](#page-76-1) [XcpSegmentLength](#page-76-2) 1 [\[ECUC\\_Xcp\\_00191\]](#page-76-3) [XcpWorkingPageAddress](#page-76-4) 1 [\[ECUC\\_Xcp\\_00190\]](#page-76-5)

+parameter

XcpSegment: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

XcpPageSwitching: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-75-0"></span>**10.2.14 XcpSegment**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

**Container Name** XcpSegment **Parent Container** [XcpPageSwitching](#page-74-1)

+subContainer

+subContainer

XcpConfig: EcucParamConfContainerDef

+container

Xcp: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1 AUTOSAR CP R24-11

XcpPageAddress: EcucLinkerSymbolDef lowerMultiplicity = 1 upperMultiplicity = 1

<span id="page-76-1"></span>**[ECUC\_Xcp\_00189] Definition of EcucLinkerSymbolDef XcpReferencePageAd-**

<span id="page-76-0"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

<span id="page-76-2"></span>**Post-build time** –

<span id="page-76-3"></span>**[ECUC\_Xcp\_00191] Definition of EcucIntegerParamDef XcpSegmentLength** d

**Link time** –

**Post-build time** –

**Description** Memory address address of the working page (Page ID = 1).

<span id="page-76-5"></span>**[ECUC\_Xcp\_00190] Definition of EcucLinkerSymbolDef XcpWorkingPageAd-**

<span id="page-76-4"></span>5

77 of 88 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

**dress** d

c

c

**dress** d

**Parameter Name** XcpReferencePageAddress

**Type** EcucLinkerSymbolDef

**Description** Memory address of the reference page (Page ID = 0).

**Parent Container** [XcpSegment](#page-75-1)

**Scope / Dependency** scope: local

**Parameter Name** XcpSegmentLength **Parent Container** [XcpSegment](#page-75-1)

**Type** EcucIntegerParamDef **Range** 0 .. 18446744073709551615

**Parameter Name** XcpWorkingPageAddress

**Type** EcucLinkerSymbolDef

**Multiplicity** 1

**Default value** –

**Scope / Dependency** scope: local

**Parent Container** [XcpSegment](#page-75-1)

**Multiplicity** 1

**Default value** – **maxLength** – **minLength** –

**Value Configuration Class**

**Description** Length of the segment in bytes.

**Multiplicity** 1

**Default value** – **maxLength** – **minLength** – **Regular Expression** –

**Value Configuration Class**

4

**Link time** –

<span id="page-77-1"></span>**Post-build time** –

**[ECUC\_Xcp\_00192] Definition of EcucParamConfContainerDef XcpPage** d

**Description** This container represents configuration of the optional page element.

[XcpPageAddress](#page-77-2) 1 [\[ECUC\\_Xcp\\_00193\]](#page-77-3)

<span id="page-77-3"></span>**[ECUC\_Xcp\_00193] Definition of EcucLinkerSymbolDef XcpPageAddress** d

**Link time** –

**Post-build time** –

78 of 88 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

<span id="page-77-2"></span>**Pre-compile time** X All Variants

**Parameter Name Multiplicity ECUC ID**

**Description** Memory address of the optional page (Page ID = 2 ... 255).

**Pre-compile time** X All Variants

**Regular Expression** –

**Scope / Dependency** scope: local

**Container Name** XcpPage **Parent Container** [XcpSegment](#page-75-1)

**Parameter Name** XcpPageAddress

**Type** EcucLinkerSymbolDef

**Parent Container** [XcpPage](#page-77-1)

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **maxLength** – **minLength** – **Regular Expression** –

**Value Configuration Class**

**Value Configuration Class**

<span id="page-77-0"></span>**10.2.15 XcpPage**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

c

<span id="page-78-0"></span>**10.3 Published Information**

For details refer to the chapter 10.3 "Published Information" in [\[2\]](#page-9-3).

79 of 88 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

<span id="page-79-0"></span>**A Not applicable requirements**

*Upstream requirements:* SRS\_BSW\_00171, SRS\_BSW\_00170, SRS\_BSW\_00375, SRS\_BSW\_-

00321, SRS\_BSW\_00341, [SRS\\_Xcp\\_29008](#page-15-9)

80 of 88 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

dThese requirements are not applicable to this specification.c

00416, SRS\_BSW\_00168, SRS\_BSW\_00423, SRS\_BSW\_00425, SRS\_BSW\_00426, SRS\_BSW\_00427, SRS\_BSW\_00428, SRS\_BSW\_- 00432, SRS\_BSW\_00336, SRS\_BSW\_00417, SRS\_BSW\_00161, SRS\_BSW\_00162, SRS\_BSW\_00005, SRS\_BSW\_00415, SRS\_BSW\_- 00164, SRS\_BSW\_00325, SRS\_BSW\_00413, SRS\_BSW\_00347, SRS\_BSW\_00335, SRS\_BSW\_00410, SRS\_BSW\_00314, SRS\_BSW\_- 00328, SRS\_BSW\_00312, SRS\_BSW\_00006, SRS\_BSW\_00377, SRS\_BSW\_00306, SRS\_BSW\_00309, SRS\_BSW\_00360, SRS\_BSW\_- 00330, SRS\_BSW\_00331, SRS\_BSW\_00009, SRS\_BSW\_00401, SRS\_BSW\_00172, SRS\_BSW\_00010, SRS\_BSW\_00333, SRS\_BSW\_-

<span id="page-79-1"></span>**[SWS\_Xcp\_NA\_00999]**

<span id="page-80-0"></span>**B Change history of AUTOSAR traceable items**

links in the document.

**TOSAR Release R22-11**

**Number Heading**

[\[SWS\\_Xcp\\_00102\]](#page-40-3) [\[SWS\\_Xcp\\_00103\]](#page-40-4) [\[SWS\\_Xcp\\_00104\]](#page-40-5) [\[SWS\\_Xcp\\_00105\]](#page-41-2) [\[SWS\\_Xcp\\_00501\]](#page-13-5) [\[SWS\\_Xcp\\_00701\]](#page-17-1) [\[SWS\\_Xcp\\_00702\]](#page-18-1) [\[SWS\\_Xcp\\_00703\]](#page-18-3) [\[SWS\\_Xcp\\_00705\]](#page-18-4) [\[SWS\\_Xcp\\_00706\]](#page-18-6) [\[SWS\\_Xcp\\_00707\]](#page-18-5) [\[SWS\\_Xcp\\_00708\]](#page-19-5) [\[SWS\\_Xcp\\_00709\]](#page-19-2) [\[SWS\\_Xcp\\_00710\]](#page-24-2) [\[SWS\\_Xcp\\_00711\]](#page-19-6) [\[SWS\\_Xcp\\_00712\]](#page-19-0) [\[SWS\\_Xcp\\_00713\]](#page-21-2) [\[SWS\\_Xcp\\_00714\]](#page-21-1) [\[SWS\\_Xcp\\_00715\]](#page-21-5) [\[SWS\\_Xcp\\_00716\]](#page-21-6) [\[SWS\\_Xcp\\_00718\]](#page-21-7) [\[SWS\\_Xcp\\_00719\]](#page-22-2) [\[SWS\\_Xcp\\_00720\]](#page-22-1) [\[SWS\\_Xcp\\_00721\]](#page-22-4) [\[SWS\\_Xcp\\_00722\]](#page-22-5) [\[SWS\\_Xcp\\_00723\]](#page-22-6) [\[SWS\\_Xcp\\_00724\]](#page-22-7)

<span id="page-80-2"></span>**B.1.1 Added Specification Items in R22-11**

Please note that the lists in this chapter also include traceable items that have been removed from the specification in a later version. These items do not appear as hyper-

<span id="page-80-1"></span>**B.1 Traceable item history of this document according to AU-**

5

81 of 88 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

4

[\[SWS\\_Xcp\\_00801\]](#page-27-5) Definition of imported datatypes of module Xcp

[\[SWS\\_Xcp\\_00807\]](#page-29-2) Definition of API function Xcp\_GetVersionInfo

[\[SWS\\_Xcp\\_00832\]](#page-36-9) Definition of optional interfaces in module Xcp

[\[SWS\\_Xcp\\_00835\]](#page-33-4) Definition of callback function Xcp\_<Lo>TriggerTransmit

[\[SWS\\_Xcp\\_00844\]](#page-29-6) Definition of callback function Xcp\_SetTransmissionMode

5

82 of 88 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

[\[SWS\\_Xcp\\_00813\]](#page-30-3) Definition of callback function Xcp\_<Lo>RxIndication [\[SWS\\_Xcp\\_00814\]](#page-32-4) Definition of callback function Xcp\_<Lo>TxConfirmation [\[SWS\\_Xcp\\_00823\]](#page-35-3) Definition of scheduled function Xcp\_MainFunction

[\[SWS\\_Xcp\\_00803\]](#page-28-3) Definition of API function Xcp\_Init

**Number Heading**

[\[SWS\\_Xcp\\_00725\]](#page-23-3) [\[SWS\\_Xcp\\_00726\]](#page-23-4) [\[SWS\\_Xcp\\_00728\]](#page-23-5) [\[SWS\\_Xcp\\_00729\]](#page-23-6) [\[SWS\\_Xcp\\_00730\]](#page-23-7) [\[SWS\\_Xcp\\_00731\]](#page-23-8) [\[SWS\\_Xcp\\_00732\]](#page-23-9) [\[SWS\\_Xcp\\_00733\]](#page-23-2) [\[SWS\\_Xcp\\_00734\]](#page-23-1) [\[SWS\\_Xcp\\_00735\]](#page-24-4) [\[SWS\\_Xcp\\_00736\]](#page-24-5) [\[SWS\\_Xcp\\_00737\]](#page-24-6) [\[SWS\\_Xcp\\_00738\]](#page-24-7) [\[SWS\\_Xcp\\_00739\]](#page-24-8) [\[SWS\\_Xcp\\_00740\]](#page-24-9) [\[SWS\\_Xcp\\_00741\]](#page-24-1) [\[SWS\\_Xcp\\_00742\]](#page-25-5) [\[SWS\\_Xcp\\_00761\]](#page-19-3) [\[SWS\\_Xcp\\_00763\]](#page-25-4) [\[SWS\\_Xcp\\_00766\]](#page-19-4) [\[SWS\\_Xcp\\_00768\]](#page-19-7)

[\[SWS\\_Xcp\\_00802\]](#page-28-6)

[\[SWS\\_Xcp\\_00824\]](#page-35-5) [\[SWS\\_Xcp\\_00825\]](#page-29-5)

[\[SWS\\_Xcp\\_00836\]](#page-30-4) [\[SWS\\_Xcp\\_00840\]](#page-32-3) [\[SWS\\_Xcp\\_00841\]](#page-33-2) [\[SWS\\_Xcp\\_00842\]](#page-34-1) [\[SWS\\_Xcp\\_00843\]](#page-34-2)

4

**Table B.1: Added Specification Items in R22-11**

83 of 88 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

**Number Heading**

[\[SWS\\_Xcp\\_00847\]](#page-31-1) [\[SWS\\_Xcp\\_00848\]](#page-30-5) [\[SWS\\_Xcp\\_00849\]](#page-30-6) [\[SWS\\_Xcp\\_00850\]](#page-30-7) [\[SWS\\_Xcp\\_00852\]](#page-20-1) [\[SWS\\_Xcp\\_00853\]](#page-20-0) [\[SWS\\_Xcp\\_00854\]](#page-20-2) [\[SWS\\_Xcp\\_00855\]](#page-20-3) [\[SWS\\_Xcp\\_00856\]](#page-20-4)

[\[SWS\\_Xcp\\_00859\]](#page-20-5)

[\[SWS\\_Xcp\\_NA\\_-](#page-79-1)

[00999\]](#page-79-1)

none

none

[\[SWS\\_Xcp\\_00845\]](#page-27-6) Definition of datatype Xcp\_ConfigType

[\[SWS\\_Xcp\\_00846\]](#page-28-7) Definition of datatype Xcp\_TransmissionModeType

[\[SWS\\_Xcp\\_00857\]](#page-25-6) Definiton of development errors in module Xcp

[\[SWS\\_Xcp\\_91001\]](#page-36-10) Definition of mandatory interfaces in module Xcp

<span id="page-82-0"></span>**B.1.2 Changed Specification Items in R22-11**

<span id="page-82-1"></span>**B.1.3 Deleted Specification Items in R22-11**

<span id="page-83-0"></span>**B.2 Traceable item history of this document according to AU-**

5

84 of 88 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

**TOSAR Release R23-11**

**Number Heading**

[\[SWS\\_Xcp\\_00102\]](#page-40-3) [\[SWS\\_Xcp\\_00103\]](#page-40-4) [\[SWS\\_Xcp\\_00104\]](#page-40-5) [\[SWS\\_Xcp\\_00105\]](#page-41-2) [\[SWS\\_Xcp\\_00501\]](#page-13-5) [\[SWS\\_Xcp\\_00701\]](#page-17-1) [\[SWS\\_Xcp\\_00702\]](#page-18-1) [\[SWS\\_Xcp\\_00703\]](#page-18-3) [\[SWS\\_Xcp\\_00705\]](#page-18-4) [\[SWS\\_Xcp\\_00706\]](#page-18-6) [\[SWS\\_Xcp\\_00707\]](#page-18-5) [\[SWS\\_Xcp\\_00708\]](#page-19-5) [\[SWS\\_Xcp\\_00709\]](#page-19-2) [\[SWS\\_Xcp\\_00710\]](#page-24-2) [\[SWS\\_Xcp\\_00711\]](#page-19-6) [\[SWS\\_Xcp\\_00712\]](#page-19-0) [\[SWS\\_Xcp\\_00713\]](#page-21-2) [\[SWS\\_Xcp\\_00714\]](#page-21-1) [\[SWS\\_Xcp\\_00715\]](#page-21-5) [\[SWS\\_Xcp\\_00716\]](#page-21-6) [\[SWS\\_Xcp\\_00718\]](#page-21-7) [\[SWS\\_Xcp\\_00719\]](#page-22-2) [\[SWS\\_Xcp\\_00720\]](#page-22-1) [\[SWS\\_Xcp\\_00721\]](#page-22-4) [\[SWS\\_Xcp\\_00722\]](#page-22-5) [\[SWS\\_Xcp\\_00723\]](#page-22-6) [\[SWS\\_Xcp\\_00724\]](#page-22-7) [\[SWS\\_Xcp\\_00725\]](#page-23-3) [\[SWS\\_Xcp\\_00726\]](#page-23-4) [\[SWS\\_Xcp\\_00728\]](#page-23-5) [\[SWS\\_Xcp\\_00729\]](#page-23-6) [\[SWS\\_Xcp\\_00730\]](#page-23-7) [\[SWS\\_Xcp\\_00731\]](#page-23-8)

<span id="page-83-1"></span>**B.2.1 Added Specification Items in R23-11**

4

[\[SWS\\_Xcp\\_00801\]](#page-27-5) Definition of imported datatypes of module Xcp

[\[SWS\\_Xcp\\_00807\]](#page-29-2) Definition of API function Xcp\_GetVersionInfo

[\[SWS\\_Xcp\\_00832\]](#page-36-9) Definition of optional interfaces in module Xcp

[\[SWS\\_Xcp\\_00845\]](#page-27-6) Definition of datatype Xcp\_ConfigType

[\[SWS\\_Xcp\\_00835\]](#page-33-4) Definition of callback function Xcp\_<Lo>TriggerTransmit

[\[SWS\\_Xcp\\_00844\]](#page-29-6) Definition of callback function Xcp\_SetTransmissionMode

5

85 of 88 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

[\[SWS\\_Xcp\\_00846\]](#page-28-7) Definition of datatype Xcp\_TransmissionModeType

[\[SWS\\_Xcp\\_00813\]](#page-30-3) Definition of callback function Xcp\_<Lo>RxIndication [\[SWS\\_Xcp\\_00814\]](#page-32-4) Definition of callback function Xcp\_<Lo>TxConfirmation [\[SWS\\_Xcp\\_00823\]](#page-35-3) Definition of scheduled function Xcp\_MainFunction

[\[SWS\\_Xcp\\_00803\]](#page-28-3) Definition of API function Xcp\_Init

**Number Heading**

[\[SWS\\_Xcp\\_00732\]](#page-23-9) [\[SWS\\_Xcp\\_00733\]](#page-23-2) [\[SWS\\_Xcp\\_00734\]](#page-23-1) [\[SWS\\_Xcp\\_00735\]](#page-24-4) [\[SWS\\_Xcp\\_00736\]](#page-24-5) [\[SWS\\_Xcp\\_00737\]](#page-24-6) [\[SWS\\_Xcp\\_00738\]](#page-24-7) [\[SWS\\_Xcp\\_00739\]](#page-24-8) [\[SWS\\_Xcp\\_00740\]](#page-24-9) [\[SWS\\_Xcp\\_00741\]](#page-24-1) [\[SWS\\_Xcp\\_00742\]](#page-25-5) [\[SWS\\_Xcp\\_00761\]](#page-19-3) [\[SWS\\_Xcp\\_00763\]](#page-25-4) [\[SWS\\_Xcp\\_00766\]](#page-19-4) [\[SWS\\_Xcp\\_00768\]](#page-19-7)

[\[SWS\\_Xcp\\_00802\]](#page-28-6)

[\[SWS\\_Xcp\\_00824\]](#page-35-5) [\[SWS\\_Xcp\\_00825\]](#page-29-5)

[\[SWS\\_Xcp\\_00836\]](#page-30-4) [\[SWS\\_Xcp\\_00840\]](#page-32-3) [\[SWS\\_Xcp\\_00841\]](#page-33-2) [\[SWS\\_Xcp\\_00842\]](#page-34-1) [\[SWS\\_Xcp\\_00843\]](#page-34-2)

[\[SWS\\_Xcp\\_00847\]](#page-31-1) [\[SWS\\_Xcp\\_00848\]](#page-30-5) [\[SWS\\_Xcp\\_00849\]](#page-30-6) [\[SWS\\_Xcp\\_00850\]](#page-30-7)

4

**Table B.2: Added Specification Items in R23-11**

<span id="page-85-2"></span>**B.3 Traceable item history of this document according to AU-**

[\[SWS\\_Xcp\\_00860\]](#page-18-0) Location of the XCP module in the AUTOSAR communication stack

[\[SWS\\_Xcp\\_00866\]](#page-24-3) Use APIs of PduR for exchanging data via Ethernet (i.e. TcpIp) [\[SWS\\_Xcp\\_00867\]](#page-31-0) Development error handling in context of [Xcp\\_RxIndication](#page-30-2) [\[SWS\\_Xcp\\_00868\]](#page-32-2) Development error handling in context of [Xcp\\_TxConfirmation](#page-32-1)

5

86 of 88 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

Waiting for call of [Xcp\\_TxConfirmation](#page-32-1) to avoid overwritting previously

[\[SWS\\_Xcp\\_00857\]](#page-25-6) Definiton of development errors in module Xcp

[\[SWS\\_Xcp\\_91001\]](#page-36-10) Definition of mandatory interfaces in module Xcp

<span id="page-85-0"></span>**B.2.2 Changed Specification Items in R23-11**

<span id="page-85-1"></span>**B.2.3 Deleted Specification Items in R23-11**

**TOSAR Release R24-11**

**Number Heading**

[\[SWS\\_Xcp\\_00863\]](#page-21-3)

<span id="page-85-3"></span>**B.3.1 Added Specification Items in R24-11**

[\[SWS\\_Xcp\\_00862\]](#page-19-1) Sending and receiving of calibration data

transmitted data [\[SWS\\_Xcp\\_00864\]](#page-21-4) Use APIs of PduR for exchanging data via CAN [\[SWS\\_Xcp\\_00865\]](#page-22-3) Use APIs of PduR for exchanging data via FlexRay

**Number Heading**

[\[SWS\\_Xcp\\_00852\]](#page-20-1) [\[SWS\\_Xcp\\_00853\]](#page-20-0) [\[SWS\\_Xcp\\_00854\]](#page-20-2) [\[SWS\\_Xcp\\_00855\]](#page-20-3) [\[SWS\\_Xcp\\_00856\]](#page-20-4)

[\[SWS\\_Xcp\\_00859\]](#page-20-5)

[\[SWS\\_Xcp\\_NA\\_-](#page-79-1)

[00999\]](#page-79-1)

none

none

4

**Table B.3: Added Specification Items in R24-11**

[\[SWS\\_Xcp\\_00870\]](#page-34-0) Development error handling in context of [Xcp\\_TriggerTransmit](#page-33-3)

**Number Heading**

**Number Heading**

[\[SWS\\_Xcp\\_00701\]](#page-17-1) [\[SWS\\_Xcp\\_00712\]](#page-19-0) [\[SWS\\_Xcp\\_00714\]](#page-21-1) [\[SWS\\_Xcp\\_00720\]](#page-22-1) [\[SWS\\_Xcp\\_00734\]](#page-23-1)

[\[SWS\\_Xcp\\_00840\]](#page-32-3) [\[SWS\\_Xcp\\_00841\]](#page-33-2) [\[SWS\\_Xcp\\_00842\]](#page-34-1) [\[SWS\\_Xcp\\_00843\]](#page-34-2) [\[SWS\\_Xcp\\_00847\]](#page-31-1) [\[SWS\\_Xcp\\_00859\]](#page-20-5)

none

[\[SWS\\_Xcp\\_00869\]](#page-33-1) Caveats on call of [Xcp\\_TxConfirmation](#page-32-1)

[\[SWS\\_Xcp\\_00871\]](#page-35-4) Caveats on call of [Xcp\\_TriggerTransmit](#page-33-3)

[\[SWS\\_Xcp\\_00813\]](#page-30-3) Definition of callback function Xcp\_RxIndication [\[SWS\\_Xcp\\_00814\]](#page-32-4) Definition of callback function Xcp\_TxConfirmation

[\[SWS\\_Xcp\\_00835\]](#page-33-4) Definition of callback function Xcp\_TriggerTransmit

[\[SWS\\_Xcp\\_00832\]](#page-36-9) Definition of optional interfaces requested by module Xcp

**Table B.4: Changed Specification Items in R24-11**

[\[SWS\\_Xcp\\_CONSTR\\_00861\]](#page-18-2) [XcpRxPdu](#page-70-0) and [XcpTxPdu](#page-71-1) constraint for keeping the local buffer **Table B.5: Added Constraints in R24-11**

87 of 88 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

<span id="page-86-0"></span>**B.3.2 Changed Specification Items in R24-11**

<span id="page-86-1"></span>**B.3.3 Deleted Specification Items in R24-11**

<span id="page-86-2"></span>**B.3.4 Added Constraints in R24-11**

**Number Heading**

<span id="page-87-0"></span>**B.3.5 Changed Constraints in R24-11**

<span id="page-87-1"></span>**B.3.6 Deleted Constraints in R24-11**

88 of 88 Document ID 412: AUTOSAR\_CP\_SWS\_XCP

none

none