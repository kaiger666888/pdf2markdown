Fixed not applicable SWS items

 Improved structure of error sections Replaced error descriptions with

Changed Document Status from

 Changed header file structure Fixed reference to protocol type Harmonized J1939TP\_E\_UNINIT

Clarified reception with identical

 Improved handling of meta data Reliable TxConfirmation replaces

Support of link time configuration

Introduction of runtime errors

Clarification on concurrent

No content changes

generated tables

No content changes

Final to published

Clarifications of timeouts

channels

timeout

variant

connections

1 of 96 Document ID 425: AUTOSAR\_SWS\_SAEJ1939TransportLayer

**Document Change History**

**Document Title** Specification of a Transport

Layer for SAE J1939

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

2022-11-24 R22-11 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R22-11

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 425

2021-11-25 R21-11 AUTOSAR

2020-11-30 R20-11 AUTOSAR

2019-11-28 R19-11 AUTOSAR

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

Fixed retry behavior

SA/DA/Protocol

elements

General

parameters

StdReturnType

Editorial changes

documentation

MetaData

retry

protocol problems

channel configuration

Clarified effect of MetaData on

Introduction of further error classes

Removed obsolete configuration

Allow for parallel reception via TP

Clarified ambiguities regarding CTS

Additional development errors for

Connection parameters moved to

Removed chapter(s) on change

Support for dynamic CAN IDs via

Support for variable block size and

 TP API improvements and fixes Adapted to new BSW General

API changes: CancelTransmit,

Removed duplicate requirement

SWS\_J1939Tp\_00125 and

ChangeParameter were changed to

CancelReceive, and

synchronous behavior

Fixed service API IDs

Clarified requirements

SWS\_J1939Tp\_00189

J1939TP0099

Initial release

Harmonized with SWS BSW

(BAM/CMDT) and directly

NotifResultType replaced by

**Document Change History**

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Administration

Administration

Administration

Administration

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2014-03-31 4.1.3 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2011-04-15 4.0.2 AUTOSAR

2009-12-18 4.0.1 AUTOSAR

2 of 96 Document ID 425: AUTOSAR\_SWS\_SAEJ1939TransportLayer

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

3 of 96 Document ID 425: AUTOSAR\_SWS\_SAEJ1939TransportLayer

10.1.16 [J1939TpTxDirectNPdu.........................................................................93](#page-92-0) 10.1.17 J1939TpTxNSdu [..................................................................................94](#page-93-0) 10.2 [Published Information.................................................................................95](#page-94-0)

11 Not applicable requirements [............................................................................96](#page-95-0)

6 of 96 Document ID 425: AUTOSAR\_SWS\_SAEJ1939TransportLayer

<span id="page-6-0"></span>**1 Introduction and Functional Overview**

Layer module are used synonymously in this document.

and transport layer, which includes two transport protocol variants: BAM (Broadcast Announce Message) for broadcast messages, and CMDT (Connection Mode Data Transfer) for point-to-point connections.

have access to the original SAE J1939-21specification document.

in the following figure:

CAN Interface.

This specification describes the functionality, the API, and the configuration of the AUTOSAR Basic Software module J1939Tp, which implements an SAE J1939 compatible transport layer for AUTOSAR. The terms J1939Tp and J1939 Transport

SAE J1939 has a broad acceptance in the truck domain, and consists of several documents describing the layers of the communication protocol from the physical layer to diagnostics and the application layer. SAE J1939-21 describes the data link

This specification defines how the transport protocol of SAE J1939-21 can be implemented in the AUTOSAR architecture. It only describes those parts of the implementation that are relevant to the AUTOSAR architecture. Protocol specific details like exact timings are not part of this specification. Therefore, to be able to implement the J1939 Transport Layer module, the reader of this specification must

The module J1939Tp interfaces to the PDU Router and the CAN Interface, as shown

7 of 96 Document ID 425: AUTOSAR\_SWS\_SAEJ1939TransportLayer

**Figure 1-1 : AUTOSAR Communication Stack**

The purpose of J1939Tp is to segment and reassemble J1939 PGNs (N-SDUs) that are longer than 8 bytes. The segmented messages are sent and received via the

The PDU-Router (PduR) deploys AUTOSAR COM and DCM I-PDUs onto different communication protocols (e.g. CAN or J1939, segmented via transport layer or directly). At runtime, the PduR decides where to route I-PDUs based on the I-PDU (L-SDU or N-SDU) identifier. In the same way, the CanIf uses the L-SDU (I-PDU or N-PDU) identifier to decide whether a received message must be processed by one of the available transport layer modules or may be forwarded directly to the PduR.

J1939Tp supports fixed and variable size N-SDUs (I-PDUs) with more than 8 bytes. I-PDUs that do not exceed 8 bytes are exchanged directly between PduR and CanIf.

Fixed size N-SDUs are always segmented by the J1939Tp, while variable size N-SDUs are only segmented when they exceed 8 bytes. J1939Tp forwards variable size N-SDUs with an actual size of 8bytes or less and a configured maximum size of more than 8 bytes directly to the CanIf. The transport protocol variant (BAM or CMDT) is chosen based on received N-PDUs when a large N-SDU is received, and

J1939Tp supports handling of N-PDUs and N-SDUs with variable SA, DA, and Priority. In this case, the N-PDUs and N-SDUs will contain parts of the CAN ID in the

on the configuration and the actual DA when a large N-SDU is transmitted.

- Segmentation and direct transmission of data in transmit direction - Reassembling and direct reception of data in receive direction

In summary, J1939Tp provides the following functionality:

- Detection of errors during segmentation or reassembly

MetaData.

- Control of data flow - Timeout supervision

8 of 96 Document ID 425: AUTOSAR\_SWS\_SAEJ1939TransportLayer

<span id="page-8-0"></span>**2 Glossary, Acronyms, and Abbreviations**

(PGN 00EE00).

J1939/21).

emission relevant values.

are uniquely identified by the SPN.

Transport Protocol The SAE J1939 transport protocol is used for the segmented

uniquely identified by the PGN.

please check the AUTOSAR Glossary.

*Glossary Term Explanation*

The following table presents a glossary of J1939 specific terms. For all other terms,

defined in the standard document SAE J1939/81. Address claiming assigns a temporary 8-bit identifier to each ECU connected to one J1939 network. Within this network, the 8-bit identifier is unique. The 8 bit identifier is used as source and target address of parameter groups (messages) transferred via the J1939 network. The address claiming procedure is based on the exchange of AddressClaimed messages

SAE J1939/73. The J1939 diagnostics is functionally similar to the UDS

diagnostics, and has recently been extended to support OBD for

Each parameter group contains several parameters (signals), and is

protocol is defined in the network layer standard document (SAE

transmission of messages with more than 8 bytes of data. The transport

Address Claiming Address Claiming forms the network management of SAE J1939

J1939 Diagnostics The SAE J1939 diagnostic layer is defined in the standard document

Parameter A parameter is a signal of the SAE J1939 application layer. Parameters

Parameter Group A parameter group is a message of the SAE J1939 application layer.

9 of 96 Document ID 425: AUTOSAR\_SWS\_SAEJ1939TransportLayer

The following table lists acronyms and abbreviations that are specific to the J1939 transport layer. For all other abbreviations, please check the AUTOSAR Glossary

BAM Broadcast Announce Message, broadcast variant of SAE J1939

DA Destination Address, part of the 29 bit identifier of SAE J1939

NAME Unique 64 bit identifier of each ECU connected to an SAE J1939

PG Parameter Group, SAE J1939 term for a specific message layout,

SA Source Address, part of the 29 bit identifier of SAE J1939 messages SPN Suspect Parameter Number, unique identifier of an SAE J1939

corresponds to an N-SDU of J1939Tp

DMx Diagnostic messages of the SAE J1939 diagnostics layer

CMDT Connection Mode Data Transfer, peer-to-peer variant of SAE J1939

DET Default Error Tracer, supports development and runtime error reporting

PDUF PDU Format, part of the 29 bit identifier of SAE J1939 messages which

PDUS PDU Specific, part of the 29 bit identifier of SAE J1939 messages which

PGN Parameter Group Number, unique identifier of an SAE J1939 parameter

TP.CM Connection Management message (PGN 00EC00) used by SAE J1939 transport protocol, corresponds to an N-PDU of J1939Tp

TP.CM\_BAM Broadcast Announce Message, variant of TP.CM that initiates a BAM

TP.CM\_CTS Connection Mode Clear To Send, variant of TP.CM that is used for

TP.CM\_RTS Connection Mode Request To Send, variant of TP.CM that initiates a

TP.DT Data Transfer message (PGN 00EB00) used by SAE J1939 transport protocol, corresponds to an N-PDU of J1939Tp

handshake during CMDT transmission

correct reception of a CMDT transmission

TP.Conn\_Abort Connection Abort, variant of TP.CM that terminates a CMDT

identifies the message and determines the layout of the 29 bit identifier

identifies broadcast messages which do not have a destination address

End Of Message Acknowledge, variant of TP.CM that acknowledges

and the AUTOSAR BSW Module List.

*Description*

transport protocol

transport protocol

messages

network

group

parameter

transmission

transmission

CMDT transmission

*Acronym / Abbreviation*

TP.CM\_EndOfMsg

Ack

10 of 96 Document ID 425: AUTOSAR\_SWS\_SAEJ1939TransportLayer

<span id="page-10-0"></span>**3 Related Documentation**

[1] List of Basic Software Modules AUTOSAR\_TR\_BSWModuleList.pdf

[2] Layered Software Architecture

AUTOSAR\_SRS\_BSWGeneral.pdf

[6] Specification of CAN Interface AUTOSAR\_SWS\_CANInterface.pdf

[8] Specification of PDU Router AUTOSAR\_SWS\_PDURouter.pdf

[9] Specification of BSW Scheduler AUTOSAR\_SWS\_Scheduler.pdf

AUTOSAR\_SRS\_BSWGeneral.pdf

[10] Specification of Default Error Tracer AUTOSAR\_SWS\_DefaultErrorTracer.pdf

[12] Specification of ECU Configuration AUTOSAR\_TPS\_ECUConfiguration.pdf

[13] Specification of System Template AUTOSAR\_TPS\_SystemTemplate.pdf

[14] Specification of Memory Mapping AUTOSAR\_SWS\_MemoryMapping.pdf

AUTOSAR\_SWS\_BSWGeneral.pdf

[11] Basic Software Module Description Template

<span id="page-10-2"></span>[15] General Specification of Basic Software Modules

[4] Specification of COM AUTOSAR\_SWS\_COM.pdf

[5] Requirements on CAN AUTOSAR\_SRS\_CAN.pdf

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

[3] General Requirements on Basic Software Modules

[7] Requirements on a Transport Layer for SAE J1939

AUTOSAR\_SRS\_SAEJ1939TransportLayer.pdf

<span id="page-10-1"></span>**3.1 Input Documents**

11 of 96 Document ID 425: AUTOSAR\_SWS\_SAEJ1939TransportLayer

<span id="page-11-0"></span>**3.2 Related Standard Documents**

**3.3 Related specification**

<span id="page-11-2"></span>[16] SAE J1939-21(2006-12), Data Link Layer

<span id="page-11-1"></span>[17] SAE J1939-7x(2006-xx), Application Layer

required specification for SAE J1939 Transport Layer.

AUTOSAR provides a General Specification of Basic Software modules [\[15\]](#page-10-2) (SWS

Thus, the specification SWS BSW General shall be considered as additional and

BSW General), which is also valid for SAE J1939 Transport Layer.

12 of 96 Document ID 425: AUTOSAR\_SWS\_SAEJ1939TransportLayer

The AUTOSAR architecture contains several communication system specific transport layers (J1939Tp, CanTp, FrTp, etc.). All of these modules need to have identical APIs, with the exception of API functions for which the PduR has separate

The J1939Tp module does not implement the TriggerTransmit API, because it is only

The J1939 transport layer supports the implementation of ECUs that are designed to

<span id="page-12-0"></span>**4 Constraints and Assumptions**

<span id="page-12-2"></span>needed for time triggered bus architectures.

**4.2 Applicability to Automotive Domains**

<span id="page-12-1"></span>**4.1 Limitations**

configuration abilities.

operate in a J1939 network.

13 of 96 Document ID 425: AUTOSAR\_SWS\_SAEJ1939TransportLayer

<span id="page-13-0"></span>**5 Module Architecture**

8 bytes of data.

<span id="page-13-2"></span>PduR and CanIf.

**5.2 File Structure**

code, source code (generated or static), or both.

<span id="page-13-1"></span>**5.1 Dependencies on Other Modules**

This section describes the relations between the J1939Tp and other AUTOSAR basic software modules. Besides the standard modules DET, EcuM, and SchM, which have interfaces to all BSW modules, J1939Tp only interacts with the PduR and the

CanIf. The interfaces of J1939Tp are similar to the interfaces of CanTp.

The figure below shows the interactions between J1939Tp, PduR, and CanIf.

14 of 96 Document ID 425: AUTOSAR\_SWS\_SAEJ1939TransportLayer

AUTOSAR specifies that an ECU can be created from modules provided as object

**Figure 5-1: J1939 Transport Layer interactions**

The J1939Tp's upper interface offers the PduR module access to transmitted and received N-SDUs corresponding to J1939 PGs with a maximum length of more than

J1939 PGs with a maximum length of 8 bytes or less are exchanged directly between

The decision to provide a module as object code or source code is based on a compromise between IP protection, test coverage, code efficiency and configurability at system generation time. Depending on the configurability requirements of the

The file hierarchy defined in this section allows the separation of platform, compiler, and implementation specific definitions and declarations from general definitions, as

For details, refer to the chapter 5.1.6 "Code file structure" in SWS BSW General [\[15\].](#page-10-2)

Internally used data types and functions shall be defined locally in the implementation

For details, refer to the chapter 5.1.7 "Header file structure" in SWS BSW General

This prevents visibility of these symbols outside of the J1939Tp module.

OEM, suppliers may deliver the J1939Tp module as object code or source code.

well as the separation of source code and configuration.

<span id="page-14-0"></span>**5.2.1 Code File Structure**

**[SWS\_J1939Tp\_00007]** ⌈

<span id="page-14-1"></span>**5.2.2 Header File Structure**

source files. ⌋ ( )

[\[15\].](#page-10-2)

15 of 96 Document ID 425: AUTOSAR\_SWS\_SAEJ1939TransportLayer

SWS\_J1939Tp\_NA

SWS\_J1939Tp\_00087

SWS\_J1939Tp\_NA

SWS\_J1939Tp\_NA

SWS\_J1939Tp\_NA

SWS\_J1939Tp\_00084

SWS\_J1939Tp\_NA

SWS\_J1939Tp\_NA

SWS\_J1939Tp\_00125

SWS\_J1939Tp\_NA

SWS\_J1939Tp\_00188

SWS\_J1939Tp\_00110, SWS\_J1939Tp\_00114

SWS\_J1939Tp\_NA

SWS\_J1939Tp\_NA

SWS\_J1939Tp\_NA

<span id="page-15-0"></span>**6 Requirements Traceability**

SRS\_BSW\_00005 Modules of the \mu C Abstraction Layer

SRS\_BSW\_00101 The Basic Software Module shall be able to

SRS\_BSW\_00161 The AUTOSAR Basic Software shall provide a

SRS\_BSW\_00162 The AUTOSAR Basic Software shall provide a hardware abstraction layer

SRS\_BSW\_00167 All AUTOSAR Basic Software Modules shall

enable plausibility checks

SRS\_BSW\_00168 SW components shall be tested by a function

SRS\_BSW\_00314 All internal driver modules shall separate the

SRS\_BSW\_00323 All AUTOSAR Basic Software Modules shall

SRS\_BSW\_00325 The runtime of interrupt service routines and

SRS\_BSW\_00333 For each callback function it shall be specified

shall be kept short

SRS\_BSW\_00341 Module documentation shall contains all needed informations

SRS\_BSW\_00347 A Naming seperation of different instances of BSW drivers shall be in place

SRS\_BSW\_00170 The AUTOSAR SW Components shall

SRS\_BSW\_00171 Optional functionality of a Basic-SW

routine

initialization function

software layers

SRS\_BSW\_00164 The Implementation of interrupt service

interfaces

**Requirement Description Satisfied by**

(MCAL) may not have hard coded horizontal

initialize variables and hardware in a separate

microcontroller abstraction layer which provides a standardized interface to higher

routines shall be done by the Operating System, complex drivers or modules

provide configuration rules and constraints to

defined in a common API in the Basis-SW

provide information about their dependency from faults, signal qualities, driver demands

component that is not required in the ECU shall be configurable at pre-compile-time

interrupt frame definition from the service

check passed API parameters for validity

if it is called from interrupt context or not

functions that are running in interrupt context

SRS\_BSW\_00327 Error values naming convention SWS\_J1939Tp\_00115

SRS\_BSW\_00335 Status values naming convention SWS\_J1939Tp\_00019 SRS\_BSW\_00336 Basic SW module shall be able to shutdown SWS\_J1939Tp\_00093 SRS\_BSW\_00337 Classification of development errors SWS\_J1939Tp\_00115

SRS\_BSW\_00357 For success/failure of an API call a standard SWS\_J1939Tp\_00096

16 of 96 Document ID 425: AUTOSAR\_SWS\_SAEJ1939TransportLayer

return type shall be defined SRS\_BSW\_00358 The return type of init() functions implemented

other than void if possible

SRS\_BSW\_00360 AUTOSAR Basic Software Modules callback

SRS\_BSW\_00375 Basic Software Modules shall report wake-up

SRS\_BSW\_00377 A Basic Software Module can return a module

SRS\_BSW\_00400 Parameter shall be selected from multiple sets

be void

reasons

started

called

specific types

SRS\_BSW\_00405 BSW Modules shall support multiple configuration sets

SRS\_BSW\_00406 A static status variable denoting if a BSW

SRS\_BSW\_00407 Each BSW module shall provide a function to

SRS\_BSW\_00413 An index-based accessing of the instances of BSW modules shall be done

SRS\_BSW\_00415 Interfaces which are provided exclusively for

dedicated header file

SRS\_BSW\_00416 The sequence of modules to be initialized shall be configurable

SRS\_BSW\_00417 Software which is not part of the SW-C shall

SRS\_BSW\_00419 If a pre-compile time configuration parameter

SRS\_BSW\_00423 BSW modules with AUTOSAR interfaces shall

into a separate c-file

operational.

Template

template

SRS\_BSW\_00427 ISR functions shall be defined and

SRS\_BSW\_00414 Init functions shall have a pointer to a

SRS\_BSW\_00359 All AUTOSAR Basic Software Modules

SRS\_BSW\_00373 The main processing function of each

by AUTOSAR Basic Software Modules shall

callback functions shall avoid return types

functions are allowed to have parameters

AUTOSAR Basic Software Module shall be named according the defined convention

SRS\_BSW\_00385 List possible error notifications SWS\_J1939Tp\_00115

of parameters after code has been loaded and

module is initialized shall be initialized with value 0 before any APIs of the BSW module is

configuration structure as single parameter

report error events only after the Dem is fully

is implemented as const it should be placed

be describable with the means of the SW-C

documented in the BSW module description

one module shall be separated into a

read out the version information of a dedicated module implementation

17 of 96 Document ID 425: AUTOSAR\_SWS\_SAEJ1939TransportLayer

AUTOSAR CP R22-11

SWS\_J1939Tp\_00087

SWS\_J1939Tp\_00108, SWS\_J1939Tp\_00112

SWS\_J1939Tp\_00108, SWS\_J1939Tp\_00112

SWS\_J1939Tp\_00104

SWS\_J1939Tp\_NA

SWS\_J1939Tp\_NA

SWS\_J1939Tp\_00187

SWS\_J1939Tp\_00187

SWS\_J1939Tp\_00023

SWS\_J1939Tp\_00089

SWS\_J1939Tp\_NA

SWS\_J1939Tp\_NA

SWS\_J1939Tp\_NA

SWS\_J1939Tp\_NA

SWS\_J1939Tp\_NA

SWS\_J1939Tp\_NA

SWS\_J1939Tp\_NA

SWS\_J1939Tp\_00187

SWS\_J1939Tp\_NA

SWS\_J1939Tp\_NA

SWS\_J1939Tp\_00187

SWS\_J1939Tp\_NA

SWS\_J1939Tp\_NA

SWS\_J1939Tp\_NA

SWS\_J1939Tp\_00023

SWS\_J1939Tp\_00125

SWS\_J1939Tp\_NA

SWS\_J1939Tp\_NA

SWS\_J1939Tp\_NA

SWS\_J1939Tp\_00024

SWS\_J1939Tp\_00023

SWS\_J1939Tp\_NA

SWS\_J1939Tp\_NA

SWS\_J1939Tp\_NA

SWS\_J1939Tp\_NA

SWS\_J1939Tp\_NA

SWS\_J1939Tp\_00019, SWS\_J1939Tp\_00115

SRS\_BSW\_00433 Main processing functions are only allowed to

SRS\_BSW\_00437 Memory mapping shall provide the possibility

initialized during startup

SRS\_BSW\_00440 The callback function invocation by the BSW

SRS\_BSW\_00438 Configuration data shall be defined in a

SRS\_BSW\_00441 Naming convention for type, macro and

SRS\_BSW\_00449 BSW Service APIs used by Autosar

Std\_ReturnType

variant BAM

configurable

configurable

SRS\_BSW\_00450 A Main function of a un-initialized module shall return immediately

SRS\_J1939\_00001 The J1939 Transport Layer module shall be

SRS\_J1939\_00005 The local addresses of the ECU shall be

SRS\_J1939\_00009 The upper layers using J1939 Request

SRS\_J1939\_00010 The J1939 Transport Layer module shall

SRS\_J1939\_00011 The J1939 Transport Layer services shall not

SRS\_J1939\_00012 The J1939 Request Manager shall provide an interface for module initialization

SRS\_J1939\_00013 The J1939 Request Manager shall provide an interface for module shutdown

SRS\_J1939\_00014 The J1939 Request Manager shall forward

SRS\_J1939\_00015 The J1939 Request Manager shall forward

SRS\_J1939\_00016 The J1939 Request Manager shall provide an

destinations

messages

SRS\_J1939\_00007 The queue size for transmitted PGs shall be

SRS\_BSW\_00447 Standardizing Include file structure of BSW

structure

function

BSW Scheduler

be called from task bodies provided by the

to define RAM segments which are not to be

SRS\_BSW\_00439 Enable BSW modules to handle interrupts SWS\_J1939Tp\_NA

module shall follow the signature provided by RTE to invoke servers via Rte\_Call API

SRS\_BSW\_00453 BSW Modules shall be harmonized SWS\_J1939Tp\_NA

configurable to support only transport protocol

SRS\_J1939\_00008 Requestable PGNs shall be configurable SWS\_J1939Tp\_NA

Manager services shall be configurable

implement an interface for initialization

be operational before initializing the module

incoming requests to configured destinations

incoming acknowledgements to configured

interface for transmission of request

Modules Implementing Autosar Service

Application Software shall return a

18 of 96 Document ID 425: AUTOSAR\_SWS\_SAEJ1939TransportLayer

SWS\_J1939Tp\_NA

SWS\_J1939Tp\_00155

SWS\_J1939Tp\_00155

SWS\_J1939Tp\_00018, SWS\_J1939Tp\_00121, SWS\_J1939Tp\_00123

SWS\_J1939Tp\_00018, SWS\_J1939Tp\_00064

SWS\_J1939Tp\_00062

SWS\_J1939Tp\_NA

SWS\_J1939Tp\_NA

SWS\_J1939Tp\_NA

SWS\_J1939Tp\_NA

SWS\_J1939Tp\_NA

SWS\_J1939Tp\_NA

SWS\_J1939Tp\_NA

SWS\_J1939Tp\_NA

SWS\_J1939Tp\_NA

SWS\_J1939Tp\_NA

SWS\_J1939Tp\_NA

SWS\_J1939Tp\_NA

SRS\_J1939\_00017 The J1939 Request Manager shall provide an interface for transmission of acknowledgement messages

support the transport protocol variant BAM

module shall support the transport protocol

handle unexpected PDUs according to the

able to manage connections via BAM and

timeout supervision for outgoing requests

Management module is active shall be

configured address shall be configurable

shall provide an interface for module

shall provide an interface for module

shall report a failed address claim to the

shall perform an initial address claim at

shall react correctly to contending address

shall only allow communication after a

shall react to requests for the AddressClaimed

shall delay communication after initial address

SRS\_J1939\_00024 Unused Bytes in N-PDUs shall be padded SWS\_J1939Tp\_00068

protocol variants shall be supervised

SRS\_J1939\_00019 The J1939 Transport Layer module shall

SRS\_J1939\_00020 The AUTOSAR J1939 Transport Layer

SRS\_J1939\_00022 The timeout values of the J1939 transport

SRS\_J1939\_00023 The J1939 Transport Layer module shall

SAE J1939 specification

SRS\_J1939\_00025 The J1939 Transport Layer module shall be

SRS\_J1939\_00026 The J1939 Request Manager shall support

SRS\_J1939\_00027 The channels on which the J1939 Network

SRS\_J1939\_00028 The local addresses of the ECU shall be

SRS\_J1939\_00029 The NAMEs used for claiming of each

SRS\_J1939\_00030 The J1939 Network Management module

SRS\_J1939\_00031 The J1939 Network Management module

SRS\_J1939\_00032 The J1939 Network Management module

SRS\_J1939\_00033 The J1939 Network Management module

SRS\_J1939\_00034 The J1939 Network Management module

SRS\_J1939\_00035 The J1939 Network Management module

SRS\_J1939\_00036 The J1939 Network Management module

SRS\_J1939\_00037 The J1939 Network Management module

successful address claim

Diagnostic Event Manager

CMDT in parallel

configurable

configurable

initialization

shutdown

startup

claims

PG

variant CMDT

19 of 96 Document ID 425: AUTOSAR\_SWS\_SAEJ1939TransportLayer

claim

SRS\_J1939\_00040 The AUTOSAR J1939 Transport Layer

SRS\_J1939\_00042 The J1939 Transport Layer interface shall be

SRS\_J1939\_00050 The J1939 Request Manager shall route

connected channels

SRS\_J1939\_00051 The J1939 Network Management module

connected channels

specifications

module shall be based on SAE J1939

independent of its internal configuration

shall route received address claims to

incoming requests and acknowledgements to

SRS\_J1939\_NA - SWS\_J1939Tp\_NA

20 of 96 Document ID 425: AUTOSAR\_SWS\_SAEJ1939TransportLayer

AUTOSAR CP R22-11

SWS\_J1939Tp\_00018

SWS\_J1939Tp\_00157

SWS\_J1939Tp\_NA

SWS\_J1939Tp\_NA

This chapter describes the functionality of the AUTOSAR J1939 Transport Layer. It explains the services provided to the upper and lower layers and the internal

The SAE J1939 standard defines a set of Parameter Groups (PGs), each containing signals with defined content and semantics. The following information is provided for

- Parameter Group Number (PGN): 18 bit value containing the following fields:

PGNs with PDU-Format < 240 (format 1) identify point-to-point messages, while PGNs with PDU-Format >= 240 (format 2) identify broadcast messages. The PDU-Specific field is only relevant for broadcast messages (format 2); it is always zero for

J1939 uses 29-bit CAN identifiers to identify each message. The CAN identifier contains a 3-bit-priority, the PGN, the Source Address (SA), and the Destination

Usually, an ECU has just one node address, which is used as DA in received messages and as SA in transmitted messages. However, a single ECU can also implement several different J1939 nodes at once, each with its own node address. In this case, the ECU accepts any of these node addresses as DA and sends with any

The SAE J1939 transport layer uses two special point-to-point messages identified by PGNs of format 1 to transport segmented messages, both with a fixed length of 8 bytes. These messages are called transport frames in the context of this document.

TP.CM is used for connection management. The first byte of the payload identifies its

- Payload length type: maximal number of bytes, fixed or variable size.

o 2 bit data page information (DP and EDP)

<span id="page-20-0"></span>**7 Functional Specification**

**7.1 Basic Principles of SAE J1939**

o 8 bit PDU-Format (PF) o 8 bit PDU-Specific (PS)

Address (DA, only for point-to-point messages).

point-to-point messages (format 1).

of the defined node addresses as SA.

role, which may be one of the following:

TP.CM frames as specified in [\[16\].](#page-11-2)

TP.CM\_BAM is used to initiate a BAM transfer.

TP.CM\_RTS is transmitted to initiate a CMDT transfer.

TP.CM\_CTS is used for flow control during a CMDT transfer. TP.CM\_EndOfMsgAck indicates the end of a CMDT transfer.

TP.Conn\_Abort indicates an error and terminates the CMDT transfer.

TP.DT contains a sequence number in the first byte and 7 bytes of data.

<span id="page-20-1"></span>behavior of J1939Tp.

each PG:

21 of 96 Document ID 425: AUTOSAR\_SWS\_SAEJ1939TransportLayer

A single TP.CM or TP.DT frame, identified by a certain CAN Identifier, is used for different PGs. The PGN of the transported PG is contained in the payload of the

The destination address (DA) of CMDT related transport frames contains a legal node address and thus allows a point-to-point connection, while the DA of BAM

The J1939Tp module shall follow the recommendations of SAE J1939-21 [\[16\]](#page-11-2) if they are not explicitly excluded in this document. ⌋ (SRS\_J1939\_00022, SRS\_J1939\_00023,

This section describes aspects of the functionality of J1939Tp that are not related to

On errors and exceptions, the J1939Tp module shall not modify its current module state (see Figure 7-1: J1939 [Transport Layer life cycle\)](#page-22-1) but shall simply report the

To assure a unique PDU router handling of all J1939 PGs which is independent of the Payload Length type (variable or fixed), the J1939Tp is used for the transmission of all Parameter Groups that are longer than 8 Bytes, independent of their length

This means that PGs with variable length that have a configured maximum size of more than 8 bytes but do not exceed 8 bytes at runtime shall be transported using J1939Tp even though no segmentation is necessary and a direct transmission from

The J1939 transport layer shall implement the following two J1939 transport protocol

- CMDT for point-to-point transmission⌋ (SRS\_J1939\_00019, SRS\_J1939\_00020)

The J1939 Transport Layer shall be configurable to either use both BAM and CMDT transport protocol variants, or only BAM, or only CMDT. ⌋ (SRS\_BSW\_00171,

related transport frames is always set to FF<sup>16</sup> to create a broadcast connection.

**[SWS\_J1939Tp\_00018]** ⌈

**7.2 Basic Functionality of J1939Tp**

PDU router to CAN Interface would be possible.

- BAM for broadcast transmission

<span id="page-21-0"></span>SRS\_J1939\_00040)

neighboring modules.

error event. ⌋ ( )

being fixed or variable.

**[SWS\_J1939Tp\_00155]** ⌈

**[SWS\_J1939Tp\_00125]** ⌈

**[SWS\_J1939Tp\_00198]** ⌈

SRS\_J1939\_00001)

variants defined in [\[16\]:](#page-11-2)

**[SWS\_J1939Tp\_00071]** ⌈

22 of 96 Document ID 425: AUTOSAR\_SWS\_SAEJ1939TransportLayer

SDUs, and meta data items of type CAN\_ID\_32 for all N-PDUs. ⌋ ( )

The J1939 Transport Layer shall use meta data items of type SOURCE\_ADDRESS\_16, TARGET\_ADDRESS\_16, and PRIORITY\_8 of all N-

PowerDown

PowerDown

The J1939 Transport Layer module shall support several connections for the same

If several receiving connections are configured with identical PGNs and matching channel parameters, the J1939Tp shall allocate an arbitrary free connection with

Note: This scenario is typically only useful if all of these similar connections are

The following figure summarizes all the requirements concerning initialization and

EcuM: J1939Tp\_Shutdown

J1939Tp\_OFF

J1939Tp\_ON

J1939TP\_OFF. ⌋ (SRS\_BSW\_00335, SRS\_BSW\_00441)

PGN in parallel as long as they can be received or transmitted independently. ⌋ ( )

**[SWS\_J1939Tp\_00231]** ⌈

**[SWS\_J1939Tp\_00233]** ⌈

matching parameters. ⌋ ( )

PowerUp

<span id="page-22-2"></span><span id="page-22-1"></span>**[SWS\_J1939Tp\_00019]** ⌈

**[SWS\_J1939Tp\_00020]** ⌈

configuration.

shut down:

Initial

For the definition of connections see section 7.5.7.

<span id="page-22-0"></span>configured to end up at the same upper layer module.

**7.3 Initialization and Shutdown**

EcuM: J1939Tp\_Init (without error)

23 of 96 Document ID 425: AUTOSAR\_SWS\_SAEJ1939TransportLayer

In the state J1939TP\_OFF, the J1939Tp allows for an update of the post build

**Figure 7-1: J1939 Transport Layer life cycle**

The J1939Tp module shall have two global states, J1939TP\_ON and

The J1939Tp module shall be in the J1939TP\_OFF state after power up. ⌋ ( )

The J1939Tp module shall perform segmentation and reassembly tasks only when the J1939Tp is in the J1939TP\_ON state. ⌋ (SRS\_BSW\_00406, SRS\_BSW\_00450,

The global state (see **[SWS\\_J1939Tp\\_00019](#page-22-2)**) shall be used to check if the module

All service interfaces provided to the lower layer shall be independent of the internal communication configuration and implementation of the J1939Tp. ⌋

J1939Tp shall send the transport frames TP.CM and TP.DT and direct frames using

The transmission confirmation J1939Tp\_TxConfirmation() is called by CanIf to

When J1939Tp\_TxConfirmation() is called with result E\_NOT\_OK, the J1939Tp

For transmitting sessions, the session abort is defined in **[SWS\\_J1939Tp\\_00032](#page-24-7)**, while **[SWS\\_J1939Tp\\_00031](#page-24-8)** defines the behavior in case of a receiving session. The J1939Tp shall not try to send an abort frame (as defined by **[SWS\\_J1939Tp\\_00097](#page-24-9)**)

The J1939Tp module shall provide a J1939Tp\_RxIndication() API to allow the CanIf

CanIf shall perform the Reception Indication according to its configuration (i.e. in ISR

to notify that a new N-PDU has been received (see [SWS\\_J1939Tp\\_00108\)](#page-47-2).

notify J1939 TP of successful or failed transmission of an N-PDU.

**[SWS\_J1939Tp\_00023]** ⌈

**[SWS\_J1939Tp\_00076]** ⌈

**[SWS\_J1939Tp\_00157]** ⌈

**[SWS\_J1939Tp\_00041]** ⌈

**[SWS\_J1939Tp\_00035]** ⌈

**7.4.2 Reception Indication**

context if configured so).

<span id="page-23-2"></span>in this case.

(SRS\_J1939\_00042)

<span id="page-23-0"></span>has been initialized before calling an API. ⌋ ( )

<span id="page-23-1"></span>the service function CanIf\_Transmit().⌋ ( )

module shall abort the corresponding session. ⌋ ( )

**7.4.1 Transmission Confirmation**

**7.4 Communication with the Lower Layer**

SRS\_J1939\_00011)

24 of 96 Document ID 425: AUTOSAR\_SWS\_SAEJ1939TransportLayer

<span id="page-24-0"></span>**7.5 Internal Behavior**

<span id="page-24-1"></span>**7.5.1 Session Handling**

<span id="page-24-2"></span>**7.5.1.1 Close Transmission**

**7.5.1.2 Abort Transmission**

<span id="page-24-7"></span>**[SWS\_J1939Tp\_00032]** ⌈

**7.5.1.3 Close Reception**

**[SWS\_J1939Tp\_00118]** ⌈

<span id="page-24-5"></span>**7.5.1.4 Abort Reception**

<span id="page-24-8"></span>**[SWS\_J1939Tp\_00031]** ⌈

<span id="page-24-9"></span>**[SWS\_J1939Tp\_00097]** ⌈

**7.5.1.5 Abort CMDT Connection**

<span id="page-24-6"></span>E\_NOT\_OK.⌋ ( )

<span id="page-24-3"></span>transfer is successfully processed.⌋ ( )

<span id="page-24-4"></span>PduR\_J1939TpTxConfirmation with E\_NOT\_OK.⌋ ( )

indicate that the N-SDU reception is successfully processed.⌋ ( )

transmitted to the other ECU via CAN as specified by [\[16\].](#page-11-2) ⌋ ( )

<span id="page-24-10"></span>**[SWS\_J1939Tp\_00119]** ⌈

25 of 96 Document ID 425: AUTOSAR\_SWS\_SAEJ1939TransportLayer

Sending a TP.Conn\_Abort is necessary every time an error happens after TP.CM\_CTS has been successfully sent or received, and is advisable already after

When the transport transmission session is successfully completed, the J1939Tp module shall call a notification service of the upper layer, PduR\_J1939TpTxConfirmation, with the result E\_OK, to notify that the N-SDU

An Abort Transmission feature shall indicate the upper layer that the transmission of a given N-SDU has been aborted. It uses the callback function

A close connection feature shall indicate the upper layer that the transport reception session is completed. It uses the PduR\_J1939TpRxIndication() with E\_OK to

An Abort Reception feature shall indicate the upper layer that the reception of a given N-SDU has been aborted. It uses the PduR\_J1939TpRxIndication() with state

An Abort CMDT Connection feature shall indicate to the other ECU participating in the concerned connection that the current CMDT session (transmission or reception) cannot be completed successfully. A TP.Conn\_Abort abort message shall be

transmission or reception of TP.CM\_RTS. The connection abort reason of the

Reception of an N-SDU is always initiated by the reception of a TP.CM message. In

Depending on the control byte of the initializing TP.CM frame (BAM or RTS), the J1939Tp module shall use the variant BAM or CMDT of the J1939 transport protocol

When receiving an N-PDU containing a TP.CM\_BAM or a TP.CM\_RTS the J1939Tp module shall first notify the upper layer (PDU Router) before processing the frame reassembly. It uses the PduR\_J1939TpStartOfReception function with the

- depending on the configured meta data items: the SA, DA and Priority,

- a pointer to a location where the upper layer stores its currently available

After the reception of an N-PDU containing a TP.DT frame, the function

- a pointer to a location where the upper layer stores its currently available

The J1939Tp module shall abort the reception silently if any of the following

- The PduR\_J1939TpStartOfReception function returns

- the protocol chosen in **[SWS\\_J1939Tp\\_00043](#page-25-1)** does not match the transport protocol configured for the transported PGN (see [\[ECUC\\_J1939Tp\\_00029\]](#page-71-0)) or - the SA/DA of N-PDUs with MetaData do not match the configured SA/DA (see

PduR\_J1939TpCopyRxData shall be called with the following parameters:

case of CMDT, this is a TP.CM\_RTS, in case of BAM a TP.CM\_BAM.

<span id="page-25-0"></span>TP.Conn\_Abort shall be set according to [\[16\].](#page-11-2)

- the Identifier of the corresponding N-SDU,

- the Identifier of the corresponding N-SDU, - PduInfoPtr with max. 7 bytes of data,

BUFREQ\_E\_NOT\_OK or BUFREQ\_E\_OVFL or

[\[ECUC\\_J1939Tp\\_00179\]](#page-72-0)/[\[ECUC\\_J1939Tp\\_00178\]](#page-68-0)). In case of a BAM connection, no further activity is required.

- the total Data Length (after reassembly) and

**7.5.2 N-SDU Reception**

<span id="page-25-1"></span>**[SWS\_J1939Tp\_00043]** ⌈

<span id="page-25-2"></span>**[SWS\_J1939Tp\_00038]** ⌈

buffer size. ⌋ ( )

buffer size. ⌋ ( )

**[SWS\_J1939Tp\_00173]** ⌈

conditions occurs:

another). ⌋ ( )

**[SWS\_J1939Tp\_00162]** ⌈

following parameters:

to handle the data reception. ⌋ ( )

26 of 96 Document ID 425: AUTOSAR\_SWS\_SAEJ1939TransportLayer

In case of a CMDT connection, a CMDT Connection Abort shall be performed as described in **[SWS\\_J1939Tp\\_00097](#page-24-9)**, and the connection abort reason shall be set to 1 (Already in one or more connection managed sessions and cannot support

The J1939Tp module shall abort the reception like indicated in **[SWS\\_J1939Tp\\_00031](#page-24-8)** if any of

- the PduR\_J1939TpCopyRxData function returns BUFREQ\_E\_NOT\_OK, or

In case of a CMDT connection, a CMDT Connection Abort shall be performed as described in **[SWS\\_J1939Tp\\_00097](#page-24-9)**, and the connection abort reason shall be set to 1 (Already in one or more connection managed sessions and cannot support another) after the call to PduR\_J1939TpStartOfReception, and to 2 (System resources were needed for another task so this connection managed session was

As described in section 7.3.2, the upper layer (PDU Router) asks for the transmission of an N-SDU by calling J1939Tp\_Transmit(). The parameters of J1939Tp\_Transmit()describe the Identifier of the N-SDU (NSduId) and a reference to a PduInfoType that indicates the full length of the N-SDU to transmit (full Tx N-SDU data length) and a pointer to the payload N-SDU, which may contain MetaData with SA, DA and Priority depending on the meta data configuration of the

When configured, the transport protocol variant (BAM/CMDT, see [\[ECUC\\_J1939Tp\\_00137\]](#page-84-0)) and the SA/DA (see [\[ECUC\\_J1939Tp\\_00181\]](#page-85-0)/ [\[ECUC\\_J1939Tp\\_00180\]](#page-82-0)) shall be used for transmission. For N-SDUs with MetaInfo, these parameters are optional. If SA or DA is not configured, the value provided via the MetaData shall be used. If the transport protocol is not configured, it shall be

The function J1939Tp\_Transmit shall use the NSduId and the SduLength provided in the PduInfoType structure. It shall not use the payload of N-SDUs, only the contained

After a transmission request from the upper layer, the J1939Tp module shall initiate

chosen based on the actual DA: BAM when DA is 0xFF, CMDT otherwise. ⌋ ( )

- the J1939Tp\_CancelReceive function is called.

In case of a BAM connection, no further activity is required.

<span id="page-26-0"></span>terminated) in the other two cases. ⌋ ( )

**7.5.3 N-SDU Transmission**

**[SWS\_J1939Tp\_00039]** ⌈

**[SWS\_J1939Tp\_00045]** ⌈

**[SWS\_J1939Tp\_00047]** ⌈

**[SWS\_J1939Tp\_00046]** ⌈

the transmission by sending:

- For CMDT: a TP.CM\_RTS frame

- For BAM: a TP.CM\_BAM frame ⌋ ( )

MetaData. ⌋ ( )

N-SDU.

- The value returned by PduR\_J1939TpStartOfReception via bufferSizePtr is smaller than the total data length of the N-SDU when received via the direct

**[SWS\_J1939Tp\_00040]** ⌈

N-PDU,

the following conditions occurs:

27 of 96 Document ID 425: AUTOSAR\_SWS\_SAEJ1939TransportLayer

For each TP.DT frame to be sent, the J1939Tp module shall previously call

- a pointer to a location where the upper layer stores its currently available data.

When PduR\_J1939TpCopyTxData returns BUFREQ\_E\_BUSY, the J1939Tp shall retry the call to PduR\_J1939TpCopyTxData until the data is available or a timeout

If J1939TpTxRetrySupport is disabled, the parameter retry of

For BAM transmissions, the parameter retry of PduR\_J1939TpCopyTxData shall

If J1939TpTxRetrySupport is enabled, a valid RetryInfoType stuct shall be provided via the parameter retry of PduR\_J1939TpCopyTxData during CMDT transmissions.

See section [7.5.4.2](#page-28-2) for a description how the J1939 Transport Layer module uses the

The J1939Tp module shall abort the transmission session like specified in

In case of a CMDT connection, a CMDT Connection Abort shall be performed as described in **[SWS\\_J1939Tp\\_00097](#page-24-9)**, and the connection abort reason shall be set to 2 (System resources

were needed for another task so this connection managed session was terminated). ⌋ ( )

- The upper Layer returns the PduR\_J1939TpCopyTxData function call with

PduR\_J1939TpCopyTxData shall allways be set to the NULL\_PTR. ⌋ ( )

PduR\_J1939TpCopyTxData with the following parameters:

- PduInfoType structure with up to 7 bytes as SduLength,

- the Identifier of the corresponding N-SDU,

- the retry parameter, and

⌋ ( )

occurs. ⌋ ( )

⌋ ( )

**[SWS\_J1939Tp\_00228]** ⌈

**[SWS\_J1939Tp\_00218]** ⌈

**[SWS\_J1939Tp\_00219]** ⌈

**[SWS\_J1939Tp\_00220]** ⌈

**[SWS\_J1939Tp\_00048]** ⌈

allways be set to the NULL\_PTR. ⌋ ( )

RetryInfoType during CMDT transmission.

BUFREQ\_E\_NOT\_OK or

**[SWS\\_J1939Tp\\_00032](#page-24-7)** if any of the following conditions occur:

- the J1939Tp\_CancelTransmit function is called.

28 of 96 Document ID 425: AUTOSAR\_SWS\_SAEJ1939TransportLayer

Receiver

Tr

T2

T1

<span id="page-28-0"></span>**7.5.4 Data Flow on the CAN Bus**

<span id="page-28-2"></span>**7.5.4.2 Data Flow using CMDT**

Sender

T3

Tr

Tr

the number of packets per block.

<span id="page-28-1"></span>**7.5.4.1 Data Flow using Direct Transmission**

of the concerned PG, the CAN Identifier might contain the DA.

total length of 16 bytes, which corresponds to 3 blocks of 7 bytes.

The following figure shows an example of direct message transmission between two ECUs using J1939Tp. This is the only case of transmission of a J1939Tp N-SDU using no TP.CM or TP.DT frame. The SA is always included in the CAN identifier. Depending on the PDU-Format

**Figure 7-2: Example of direct data flow for PGs of variable length <= 8 Bytes**

Actual PG

Sender Receiver

The following figure shows an example of segmented message transmission between two ECUs using CMDT as transport protocol variant. The CMDT transport protocol variant is used for peer-to-peer communication (i.e. 1 to 1 communication, like physical addressing in diagnostics). In the example, the transmitted PG has a

TP.CM\_RTS.3 Packets, 16 Bytes

TP.CM\_CTS with 2 Packets

TP.DT

TP.DT

TP.CM\_CTS with 1 Packet

TP.CM\_EndOfMsgACK

TP.DT

29 of 96 Document ID 425: AUTOSAR\_SWS\_SAEJ1939TransportLayer

**Figure 7-3: Example of data flow without error using CMDT as transport protocol variant**

The J1939 transport protocol uses the initial sequence of RTS and CTS to determine

If J1939TpTxDynamicBlockCalculation is enabled, after J1939Tp\_Transmit has been called, the J1939Tp shall call PduR\_J1939TpCopyTxData once with info- >SduLength set to 0 and retry set to NULL\_PTR to obtain the available amount of

If J1939TpTxDynamicBlockCalculation and J1939TpTxMaxPacketsPerBlock are enabled, the J1939Tp shall compare the available amount of data returned by PduR\_J1939TpCopyTxData to J1939TpTxMaxPacketsPerBlock and use use the smaller of these two values to calculate the maximum number of packets field of the

If J1939TpTxDynamicBlockCalculation is enabled but J1939TpTxMaxPacketsPerBlock is disabled, the J1939Tp shall use the available amount of data returned by PduR\_J1939TpCopyTxData to calculate the maximum

If J1939TpTxDynamicBlockCalculation is disabled, the J1939Tp shall use J1939TpTxMaxPacketsPerBlock for the maximum number of packets field of the

If J1939TpRxDynamicBlockCalculation and J1939TpRxPacketsPerBlock are enabled, the J1939Tp shall compare the value returned by PduR\_J1939TpStartOfReception for the available buffer size to J1939TpRxPacketsPerBlock and use the lower value to calculate the number of

If J1939TpRxDynamicBlockCalculation is enabled but J1939TpRxPacketsPerBlock is disabled, the J1939Tp shall use the value returned by PduR\_J1939TpStartOfReception for the available buffer size to calculate the

After reception of the TP.CM\_RTS and after reception of the last N-PDU of a block, if the reported buffer size is large enough for the next block, the J1939Tp shall transmit a TP.CM\_CTS message requesting the next block. The number of packets requested by TP.CM\_CTS shall be constant during the complete reception of one N-SDU, only in the last TP.CM\_CTS this number shall be reduced to the number of remaining

number of packets field of the TP.CM\_RTS message. ⌋ ( )

packets field of the TP.CM\_CTS message. ⌋ ( )

number of packets field of the TP.CM\_CTS message. ⌋ ( )

**[SWS\_J1939Tp\_00165]** ⌈

data via availableDataPtr. ⌋ ( )

[**SWS\_J1939Tp\_00207**] ⌈

TP.CM\_RTS message. ⌋ ( )

[**SWS\_J1939Tp\_00208**] ⌈

[**SWS\_J1939Tp\_00209**] ⌈

TP.CM\_RTS message. ⌋ ( )

<span id="page-29-0"></span>[**SWS\_J1939Tp\_00210**] ⌈

<span id="page-29-1"></span>[**SWS\_J1939Tp\_00211**] ⌈

[**SWS\_J1939Tp\_00226]** ⌈

packets. ⌋ ( )

30 of 96 Document ID 425: AUTOSAR\_SWS\_SAEJ1939TransportLayer

When there is not enough buffer reported by PduR\_J1939TpStartOfReception or PduR\_J1939TpCopyRxData for the reception of a complete block, the J1939Tp shall call PduR\_J1939TpCopyRxData with info->SduLength set to 0 until the

Please note: A timeout can be a timeout of an expected message (e.g. T1) or a

While monitoring the buffer state as defined by **[SWS\\_J1939Tp\\_00227](#page-30-0)**, the J1939Tp shall send TP.CM\_CTS wait frames (number of packets set to 0, see also [\[16\]\)](#page-11-2)

If J1939TpRxRetrySupport is enabled, the J1939Tp shall adapt the value returned by PduR\_J1939TpStartOfReception for the available buffer size according to J1939TpRxDynamicBufferRatio before using it to calculate the number of packets field of the TP.CM\_CTS message as specified in **[SWS\\_J1939Tp\\_00210](#page-29-0)** and

If J1939TpRxDynamicBlockCalculation is disabled, the J1939Tp shall use J1939TpRxPacketsPerBlock to calculate the number of packets field of the

If J1939TpTxRetrySupport is enabled, the J1939Tp shall call

If a TP.CM\_CTS wait frame (number of packets set to 0, see also [\[16\]\)](#page-11-2) is received,

When the J1939Tp receives a TP.CM\_CTS frame that requests data beyond the current position or preceding the position where the last TP.CM\_CTS was received, it shall abort the transmission using the mechanisms described by

**[SWS\\_J1939Tp\\_00032](#page-24-7)** and **[SWS\\_J1939Tp\\_00097](#page-24-9)** with reason FF<sup>16</sup> (SNA). ⌋ ( )

- TpDataState set to TP\_CONFPENDING for the following calls. ⌋ ( )

the J1939Tp shall wait for another TP.CM\_CTS frame. ⌋ ( )

- TpDataState set to TP\_DATACONF for the first call after reception of a

buffer is large enough for one block, or a timeout occurs. ⌋ ( )

timeout during transmission of a message (e.g. Tr).

according to the timing requirements defined in [\[16\].](#page-11-2) ⌋ ( )

<span id="page-30-0"></span>[**SWS\_J1939Tp\_00227**] ⌈

[**SWS\_J1939Tp\_00229**] ⌈

[**SWS\_J1939Tp\_00212**] ⌈

**[SWS\\_J1939Tp\\_00211](#page-29-1)**. ⌋ ( )

[**SWS\_J1939Tp\_00213**] ⌈

TP.CM\_CTS message. ⌋ ( )

**[SWS\_J1939Tp\_00217]** ⌈

**[SWS\_J1939Tp\_00195]** ⌈

**[SWS\_J1939Tp\_00223]** ⌈

**[SWS\_J1939Tp\_00221]** ⌈

PduR\_J1939TpCopyTxData with

TP.CM\_CTS, and

31 of 96 Document ID 425: AUTOSAR\_SWS\_SAEJ1939TransportLayer

If J1939TpTxRetrySupport is enabled, when the J1939Tp receives a TP.CM\_CTS frame requesting already sent data, it shall call PduR\_J1939TpCopyTxData with TpDataState set to TP\_DATARETRY and TxTpDataCnt set to the number of bytes to

The number of bytes that need to be retransmitted is calculated from the position of

If J1939TpTxRetrySupport is disabled, when the J1939Tp receives a TP.CM\_CTS frame requesting already sent data, it shall abort the transmission using the mechanisms described by **[SWS\\_J1939Tp\\_00032](#page-24-7)** and **[SWS\\_J1939Tp\\_00097](#page-24-9)** with

If J1939TpRxRetrySupport is enabled, when a sequence error occurs during reception, the J1939Tp module shall, after the last TP.DT message of the block was received, send a TP.CM\_CTS frame requesting the packages that follow the last

The content of a TP.DT message with a sequence error and of the TP.DT messages

Note: This means that for such messages PduR\_J1939TpCopyRxData shall not be

If J1939TpRxRetrySupport is disabled, when a sequence error occurs during

- as specified in **[SWS\\_J1939Tp\\_00097](#page-24-9)** with connection abort reason FF<sup>16</sup>

J1939Tp shall implement all CMDT related timing constraints (Tr, Th, T1, T2, T3, T4)

If a timeout occurs during CMDT transmission (see [\[16\]](#page-11-2) for details) then the J1939Tp

- as specified in **[SWS\\_J1939Tp\\_00097](#page-24-9)** with connection abort reason 3 (A timeout occurred and this is the connection abort to close the session) when the timeout occurred after successful transmission of the TP.CM\_RTS frame.

as described in [\[16\].](#page-11-2) They supervise the CMDT data flow. ⌋ (SRS\_J1939\_00022)

following a sequence error in the same block shall be discarded. ⌋ ( )

reception, the J1939Tp module shall abort the reception session

- as specified in **[SWS\\_J1939Tp\\_00031](#page-24-8)** and

the requested package relative to the current package.

correctly received package of the current block. ⌋ ( )

be retransmitted. ⌋ ( )

**[SWS\_J1939Tp\_00194]** ⌈

reason 255 (unassigned). ⌋ ( )

**[SWS\_J1939Tp\_00222]** ⌈

**[SWS\_J1939Tp\_00232]** ⌈

**[SWS\_J1939Tp\_00216]** ⌈

(SNA). ⌋ ( )

**[SWS\_J1939Tp\_00123]** ⌈

**[SWS\_J1939Tp\_00100]** ⌈

⌋ ( )

module shall abort the transmission session

- as specified in **[SWS\\_J1939Tp\\_00032](#page-24-7)** and

called.

32 of 96 Document ID 425: AUTOSAR\_SWS\_SAEJ1939TransportLayer

If a timeout occurs during reception (see [\[16\]](#page-11-2) for details) then the J1939Tp module

If a TP.Conn\_Abort frame is received after a TP.CM\_RTS frame has been successfully sent by the ECU, the transmission shall be aborted like indicated in

If a TP.Conn\_Abort frame is received after a TP.CM\_RTS frame has been received, the reception shall be aborted like indicated in **[SWS\\_J1939Tp\\_00031](#page-24-8)**. No

J1939Tp shall implement the BAM related timing constraints (50ms, Tr, T1) as

If a timeout occurs during the BAM reception, the J1939Tp module shall abort the

After a sequence error, J1939Tp shall abort BAM connections as specified in

The following figure shows an example of segmented message transmission between two ECUs using BAM as transport protocol variant according to [\[16\].](#page-11-2) The BAM transport protocol variant is used for a broadcast communication (i.e. 1 to n communication, like functional addressing in diagnostics). In the example, the transmitted PG has a total length of 3 blocks of 7 bytes that have to be successively

described in [\[16\].](#page-11-2) They supervise the BAM data flow. ⌋ (SRS\_J1939\_00022)

reception session as specified in **[SWS\\_J1939Tp\\_00031](#page-24-8)**. ⌋ ( )

**[SWS\\_J1939Tp\\_00032](#page-24-7)**. No transmission of TP.Conn\_Abort is necessary. ⌋ ( )

- as specified in **[SWS\\_J1939Tp\\_00097](#page-24-9)** with connection abort reason 3 (A timeout occurred and this is the connection abort to close the session). ⌋ ( )

**[SWS\_J1939Tp\_00159]** ⌈

**[SWS\_J1939Tp\_00098]** ⌈

**[SWS\_J1939Tp\_00163]** ⌈

**7.5.4.3 Data Flow using BAM**

**[SWS\_J1939Tp\_00121]** ⌈

**[SWS\_J1939Tp\_00160]** ⌈

**[SWS\_J1939Tp\_00192]** ⌈

**[SWS\\_J1939Tp\\_00031](#page-24-8)**. ⌋ ( )

transmitted.

shall abort the reception session

- as specified in **[SWS\\_J1939Tp\\_00031](#page-24-8)** and

<span id="page-32-0"></span>transmission of TP.Conn\_Abort is necessary. ⌋ ( )

33 of 96 Document ID 425: AUTOSAR\_SWS\_SAEJ1939TransportLayer

Receiver

T1

34 of 96 Document ID 425: AUTOSAR\_SWS\_SAEJ1939TransportLayer

**Figure 7-4: Example of data flow using BAM as transport protocol variant**

TP.CM\_BAM total Byte Length= 16

TP.DT

TP.DT

TP.DT

J1939Tp shall have no internal PDU buffers. It requests data for sending directly from the upper layers via PduR\_J1939TpCopyTxData() and provides received data

To guarantee data consistency, the complete buffer of the upper layers must be

Data transmission is initialized when the PduR calls J1939Tp\_Transmit() and is active after J1939Tp executed this call successfully until J1939Tp calls

directly to the upper layers via PduR\_J1939TpCopyRxData().

locked during the whole data transmission or reception.

<span id="page-33-0"></span>**7.5.5 N-SDU Buffer Management**

Sender

50ms .. Tr

PduR\_J1939TpTxConfirmation():

LOCK

UNLOCK

call successfully until J1939Tp calls PduR\_J1939TpRxIndication():

=> E\_OK

J1939Tp\_Transmit PduR\_J1939TpTxConfirmation

**Figure 7-5: Tx Buffer locking**

Data reception is initialized when J1939Tp calls PduR\_J1939TpStartOfReception() and is active after the PduR executed this

35 of 96 Document ID 425: AUTOSAR\_SWS\_SAEJ1939TransportLayer

36 of 96 Document ID 425: AUTOSAR\_SWS\_SAEJ1939TransportLayer

**Figure 7-7: Relation between N-SDU and N-PDU**

**TP.CM Tx TP.DT J1939PGN**

<CMDT> <BAM> <BAM> <Direct> <CMDT> <CMDT>

The N-PDUs as well as the N-SDU may use MetaData. In that case, the N-SDU stands for a certain PGN, and the N-PDUs stand for TP.CM, TP.DT, and direct PG,

UNLOCK

**Figure 7-6: Rx Buffer locking**

This section describes the relation that exists between an N-SDU and the set of N-PDUs that is required to transport the N-SDU data, as shown in the following figure.

**N-SDU NSduId**

1 1

**N-PDU NPduId**

1 2 3 <Direct> <BAM> <CMDT>

1 1

<span id="page-35-0"></span>**7.5.6 Relationship between N-SDU and N-PDU in J1939Tp**

regardless of source and/or destination addresses.

**TP.CM Rx**

**[SWS\_J1939Tp\_00057]** ⌈

**cd Data Model**

PduR\_J1939TpStartOfReception PduR\_J1939TpRxIndication

=> E\_OK

LOCK

During reception, the N-SDU is identified by a combination of the PGN included in the payload of TP.CM and, when the N-SDU has no MetaData, from the addressing information implicitly encoded in the NPduIds or explicitly provided via the MetaData

During transmission, the relevant set of N-PDUs is identified by the configured SA/DA of N-SDUs without MetaData, or by the SA/DA explicitly provided in the

Connections only concern internal J1939Tp purposes. They are transparent for the

A J1939Tp connection is characterized by its direction (Receiving /Sending) and its type (BAM / CMDT / Direct). A J1939Tp connection of type BAM or CMDT uses the

The CAN-Identifier corresponding to those transport specific frames is the same for

The J1939Tp shall be able to handle connections in parallel for all N-SDUs that do not interfere in the usage of TP.DT frames with the same SA and DA. For channels with defined SA/DA and protocol type, only one TP connection and one direct connection for each PG can be open at any time. For channels with variable SA/DA, the maximum number of parallel connections is limited by the number of N-SDUs

J1939Tp shall only support concurrent connections as described in section 5.10.5 of [\[16\].](#page-11-2) Note that one AUTOSAR ECU can represent several J1939 nodes and thus

Each connection shall be independent of the other connections. ⌋ (SRS\_J1939\_00025)

This means that a connection shall use its own resources, such as timer or state

upper and lower layers of J1939Tp but influence the handling of J1939Tp.

of the N-PDUs. ⌋ ( )

**[SWS\_J1939Tp\_00199]** ⌈

<span id="page-36-0"></span>MetaData by the upper layer. ⌋ ( )

**7.5.7 Concurrent Connections**

following transport related frames:

all J1939 PGs longer than 8 bytes:

- sent from a given SA - in the BAM case

- sent from a given SA to a given DA - in the CMDT case

may have more than one address (used as SA or DA) assigned to it.

This reduces the possibility for J1939Tp to process concurrent connections.

- control (TP.CM) - data (TP.DT)

**[SWS\_J1939Tp\_00120]** ⌈

assigned to this channel. ⌋ ( )

**[SWS\_J1939Tp\_00062]** ⌈

machine.

37 of 96 Document ID 425: AUTOSAR\_SWS\_SAEJ1939TransportLayer

The J1939 Transport Layer module shall send TP.DT frames always with 8 bytes

According to [\[16\],](#page-11-2) all unused data bytes within the last TP.DT frame or the direct

The J1939Tp shall ignore unexpected N-PDUs that do not correspond to a currently

If J1939TpTxRetrySupport is disabled, when a TP.CM\_CTS is received while TP.DT messages are being transmitted, J1939Tp shall abort the connection as specified in **[SWS\\_J1939Tp\\_00032](#page-24-7)** and in **[SWS\\_J1939Tp\\_00097](#page-24-9)** with connection abort reason 4

When a TP.CM\_RTS is received for a currently active connection, the J1939Tp shall stop this connection as specified in **[SWS\\_J1939Tp\\_00031](#page-24-8)** and start a new

Section 7.2 "Error Handling" of the document "General Specification of Basic Software Modules" [\[15\]](#page-10-2) describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which

Based on this foundation, this section specifies particular errors arranged in the

(CTS messages received when data transfer is in progress). ⌋ ()

<span id="page-37-2"></span>connection as described in **[SWS\\_J1939Tp\\_00038](#page-25-2)**. ⌋ ()

<span id="page-37-0"></span>**7.5.8 N-PDU Padding**

according to [\[16\].](#page-11-2) ⌋ ( )

**[SWS\_J1939Tp\_00200]** ⌈

**[SWS\_J1939Tp\_00068]** ⌈

**[SWS\_J1939Tp\_00064]** ⌈

**[SWS\_J1939Tp\_00224]** ⌈

**[SWS\_J1939Tp\_00225]** ⌈

**7.6 Error Classification**

may occur in BSW modules.

<span id="page-37-3"></span>respective subsections below.

**7.6.1 Development Errors**

**[SWS\_J1939Tp\_00115]**⌈

active connection. ⌋ (SRS\_J1939\_00023)

<span id="page-37-1"></span>frame shall be set to 0xFF. ⌋ (SRS\_J1939\_00024)

**7.5.9 Handling of Unexpected N-PDU Arrivals**

38 of 96 Document ID 425: AUTOSAR\_SWS\_SAEJ1939TransportLayer

*Type of error Related error code Error* 

API service used in state J1939TP\_OFF J1939TP\_E\_UNINIT 0x01

AUTOSAR CP R22-11

*value*

SDU\_ID 0x11

J1939TP\_E\_

J1939TP\_E\_

J1939TP\_E\_

J1939TP\_E\_

J1939TP\_E\_

J1939TP\_E\_

J1939TP\_E\_

J1939TP\_E\_

J1939TP\_E\_

J1939TP\_E\_

J1939TP\_E\_

J1939TP\_E\_

TIMEOUT\_T1 0x30

TIMEOUT\_T2 0x31

TIMEOUT\_T3 0x32

TIMEOUT\_T4 0x33

TIMEOUT\_TR 0x34

TIMEOUT\_TH 0x35

INVALID\_TMS 0x40

INVALID\_TNOP 0x41

INVALID\_MNOP 0x42

INVALID\_PGN 0x43

INVALID\_NOP 0x44

INVALID\_NPN 0x45

INVALID\_CAR 0x46

J1939Tp\_Init() called in state J1939TP\_ON. J1939TP\_E\_REINIT 0x02

configuration pointer J1939TP\_E\_INIT\_FAILED 0x03

API service called with null pointer. J1939TP\_E\_PARAM\_POINTER 0x10

<span id="page-38-0"></span>⌋(SRS\_BSW\_00327, SRS\_BSW\_00337, SRS\_BSW\_00385, SRS\_BSW\_00441)

*Type of error Related error code Error* 

API service called with wrong ID. J1939TP\_E\_INVALID\_PDU\_

J1939Tp\_Init() was called with an invalid

**7.6.2 Runtime Errors**

CTS frame.

CTS(0) frame.

frame.

frame.

frame.

Abort frame.

TP.CM/RTS frame.

TP.DT frame of a block.

**[SWS\_J1939Tp\_00234]**⌈

intermediate TP.DT frame of a block.

send the next TP.DT or TP.CM frame.

does not match the "total message size".

TP.CM/CTS frame after a TP.CM/CTS(0) frame.

Timeout occurred on receiver side after reception of an

Timeout occurred on receiver side after transmission of a TP.CM/

Timeout occurred on transmitter side after transmission of the last

Timeout occurred on transmitter side after reception of a TP.CM/

Timeout occurred on transmitter or receiver side while trying to

Timeout occurred on receiver side while trying to send the next

Invalid value for "total message size" in received TP.CM/RTS

Invalid value for "maximum number of packets" in received

Invalid value for "number of packets" in received TP.CM/CTS

Invalid value for "next packet number" in received TP.CM/CTS

Invalid value for "connection abort reason" in received TP.Conn\_

Value for "total number of packets" in received TP.CM/RTS frame

Unexpected PGN in received TP.CM frame. J1939TP\_E\_

39 of 96 Document ID 425: AUTOSAR\_SWS\_SAEJ1939TransportLayer

Unexpected serial number in received TP.DT frame. J1939TP\_E\_ 0x47

AUTOSAR CP R22-11

*value*

<span id="page-39-0"></span>⌋()

**7.6.3 Transient Faults**

<span id="page-39-1"></span>There are no transient faults.

**7.6.4 Production Errors**

<span id="page-39-2"></span>There are no production errors.

**7.6.5 Extended Production Errors**

There are no extended production errors.

INVALID\_SN

40 of 96 Document ID 425: AUTOSAR\_SWS\_SAEJ1939TransportLayer

J1939TP\_E\_PARAM\_POINTER shall be reported as specified in [\[15\]](#page-10-2) by

If development error detection for the J1939Tp is enabled, all APIs using a SDU- or PDU-Identifier shall check the input Identifier and raise the development error: J1939TP\_E\_INVALID\_PDU\_SDU\_ID in case the API has been called for a not

This section lists all externally defined types that are used by J1939Tp. These types are included from the headers corresponding to the module names listed in the table

ComStack\_Types.h BufReq\_ReturnType

ComStack\_Types.h PduIdType

ComStack\_Types.h PduInfoType

ComStack\_Types.h PduLengthType

ComStack\_Types.h RetryInfoType

ComStack\_Types.h TPParameterType

ComStack\_Types.h TpDataStateType

Std\_Types.h Std\_ReturnType

Std\_Types.h Std\_VersionInfoType

*Module Header File Imported Type*

<span id="page-40-0"></span>**8 API Specification**

SWS\_BSW\_00212.

**[SWS\_J1939Tp\_00188]** ⌈

**8.2 Imported Types**

**[SWS\_J1939Tp\_00230]**⌈

**8.3 Type Definitions**

**[SWS\_J1939Tp\_00175]**⌈

*Name* J1939Tp\_ConfigType

This section lists the types defined by J1939Tp.

ComStack\_Types

Std

<span id="page-40-3"></span>⌋()

below.

<span id="page-40-1"></span>**8.1 API Parameter Checking**

<span id="page-40-2"></span>configured PDU or SDU. ⌋ (SRS\_BSW\_00323)

41 of 96 Document ID 425: AUTOSAR\_SWS\_SAEJ1939TransportLayer

*Comment* The content of the initialization data structure is implementation specific.

The J1939Tp\_ConfigType defines a structure that contains configuration parameters

This section defines a list of functions provided for upper layer modules. All these

const J1939Tp\_ConfigType\* ConfigPtr

*Kind* Structure

*Available via* J1939Tp.h

**8.4 Function Definitions**

<span id="page-41-1"></span>**8.4.1 J1939Tp\_Init**

*Syntax*

**[SWS\_J1939Tp\_00087]**⌈

*Service Name* J1939Tp\_Init

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Service ID [hex]* 0x01

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* J1939Tp.h

⌋(SRS\_BSW\_00101, SRS\_BSW\_00358)

implementation specific

APIs shall provide the following development errors:

)

*Description* Data structure containing post-build configuration data of J1939-TP.

<span id="page-41-0"></span>J1939Tp uses at run time. It is provided as an argument to J1939Tp\_Init().

void J1939Tp\_Init (

*Parameters (in)* ConfigPtr Pointer to configuration data structure.

*Description* This function initializes the J1939Tp module.

*Type* --

*Elements*

⌋()

42 of 96 Document ID 425: AUTOSAR\_SWS\_SAEJ1939TransportLayer

After power up, J1939Tp is in a state called J1939TP\_OFF. In this state, J1939Tp is not yet configured, and therefore cannot perform any communication task. The J1939Tp module's environment (usually the ECU Manager) will call

The function J1939Tp\_Init() shall initialize all global variables of the module and

J1939Tp\_Init() shall change to the internal state J1939TP\_ON after successful

If called when the J1939Tp module is in the global state J1939TP\_ON, the function J1939Tp\_Init() shall raise the development error J1939TP\_E\_REINIT and do

The provided ConfigPtr shall only be used, when post-build configuration is enabled, or when different configuration variants must be supported. Otherwise, the parameters should be accessed directly to avoid indirection via the ConfigPtr. ⌋

The structure of type J1939Tp\_ConfigType pointed to by the ConfigPtr contains postbuild parameters of the J1939Tp module. In link time or pre-compile configured environments, the structure may contain a set of post-build parameters that differ between several configuration variants. It is expected that link time and pre-compile

J1939Tp\_Init() has no return value because configuration data errors should be detected during configuration time (e.g. by the configuration tools). Furthermore, if a

J1939TP\_E\_INIT\_FAILED shall be reported as specified in [\[15\]](#page-10-2) by

(SRS\_BSW\_00400, SRS\_BSW\_00405, SRS\_BSW\_00414, SRS\_BSW\_00438)

parameters may not change for different configuration variants.

hardware error occurs, it will be reported via the error manager modules.

J1939Tp\_Init() before using the J1939Tp module for further processing.

reset all transport protocol connections. ⌋ (SRS\_J1939\_00010)

**[SWS\_J1939Tp\_00024]** ⌈

**[SWS\_J1939Tp\_00022]** ⌈

**[SWS\_J1939Tp\_00026]** ⌈

**[SWS\_J1939Tp\_00187]** ⌈

SWS\_BSW\_00050.

<span id="page-42-0"></span>**8.4.2 J1939Tp\_Shutdown**

*Service Name* J1939Tp\_Shutdown

**[SWS\_J1939Tp\_00093]**⌈

*Syntax*

initialization. ⌋ ( )

nothing. ⌋ ( )

43 of 96 Document ID 425: AUTOSAR\_SWS\_SAEJ1939TransportLayer

void J1939Tp\_Shutdown (

void

)

*Service ID [hex]* 0x02

*Parameters (in)* None

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

⌋(SRS\_BSW\_00336)

J1939Tp\_Shutdown().

**[SWS\_J1939Tp\_00094]** ⌈

**[SWS\_J1939Tp\_00095]** ⌈

transmission or reception. ⌋ ( )

<span id="page-43-0"></span>**8.4.3 J1939Tp\_GetVersionInfo**

*Service Name* J1939Tp\_GetVersionInfo

)

**[SWS\_J1939Tp\_00089]**⌈

*Service ID [hex]* 0x03

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (in)* None

*(inout)* None

*Parameters* 

⌋ ( )

*Syntax*

*Available via* J1939Tp.h

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Description* This function is used to shutdown the J1939Tp module.

To close down communication, the state handling (usually the ECU Manager) calls

J1939Tp\_Shutdown() shall close all pending transport protocol connections, free all resources and set the J1939Tp module into the global state J1939TP\_OFF state.

J1939Tp\_Shutdown() shall not raise a notification about the pending frame

void J1939Tp\_GetVersionInfo (

Std\_VersionInfoType\* VersionInfo

44 of 96 Document ID 425: AUTOSAR\_SWS\_SAEJ1939TransportLayer

Pointer to the location where the version information of J1939Tp

*Parameters (out)* Version

*Return value* None

⌋(SRS\_BSW\_00407)

*Available via* J1939Tp.h

**8.4.4 J1939Tp\_Transmit**

**[SWS\_J1939Tp\_00096]**⌈

*Service ID [hex]* 0x49

*(inout)* None

*Parameters (out)* None

*Return value* Std\_Return-

*Available via* J1939Tp.h

**[SWS\_J1939Tp\_00101]** ⌈

⌋(SRS\_BSW\_00357)

Type

*Description* Requests transmission of a PDU.

callback when the transmit request has been completed.

*Parameters (in)*

*Parameters* 

*Sync/Async* Synchronous

*Syntax*

*Service Name* J1939Tp\_Transmit

)

Info

shall be stored.

Note that the function J1939Tp\_GetVersionInfo may be called in global state

Std\_ReturnType J1939Tp\_Transmit (

const PduInfoType\* PduInfoPtr

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

Data.

TxPduId Identifier of the PDU to be transmitted

PduInfoPtr Length of and pointer to the PDU data and pointer to Meta

E\_OK: Transmit request has been accepted.

E\_NOT\_OK: Transmit request has not been accepted.

*Description* Returns the version information of J1939Tp.

<span id="page-44-0"></span>J1939TP\_OFF, i.e. before initialization of the J1939Tp module.

PduIdType TxPduId,

45 of 96 Document ID 425: AUTOSAR\_SWS\_SAEJ1939TransportLayer

As described in **[SWS\\_J1939Tp\\_00119](#page-24-10)** and **[SWS\\_J1939Tp\\_00032](#page-24-7)**, the J1939Tp module will notify the upper layer by calling the PduR\_J1939TpTxConfirmation

The function J1939Tp\_Transmit shall reject a request, if the J1939Tp\_Transmit service is called for an N-SDU identifier that is being used in a currently running

The function J1939Tp\_Transmit() shall reject the transmit request and return the status value E\_NOT\_OK if the transmission needs a transport protocol and the

<span id="page-45-0"></span>The term channel refers to a communication relation with identical SA and DA.

Std\_ReturnType J1939Tp\_CancelTransmit (

destination module.

*Description* Requests cancellation of an ongoing transmission of a PDU in a lower layer

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

module.

communication module.

*Parameters (in)* TxPduId Identification of the PDU to be cancelled.

PduIdType TxPduId

J1939 Transport Layer session. ⌋ ( )

channel is occupied (see also [7.5.7\)](#page-36-0). ⌋ ( )

**8.4.5 J1939Tp\_CancelTransmit**

*Service Name* J1939Tp\_CancelTransmit

)

**[SWS\_J1939Tp\_00177]**⌈

*Service ID [hex]* 0x4a

*(inout)* None

*Parameters (out)* None

*Return value* Std\_Return-

*Available via* J1939Tp.h

**[SWS\_J1939Tp\_00203]** ⌈

[SWS\_J1939Tp\_00214] ⌈

Type

*Sync/Async* Synchronous

*Syntax*

*Parameters* 

⌋()

**[SWS\_J1939Tp\_00030]** ⌈

46 of 96 Document ID 425: AUTOSAR\_SWS\_SAEJ1939TransportLayer

TP.CM\_EOMAck frame has already been received during CMDT transmission.⌋ ( )

J1939Tp\_CancelTransmit shall return E\_NOT\_OK if 'TxPduId' is invalid, if 'TxPduId' is currently not active, if currently a direct frame is transmitted, if the last TP.DT frame has already been transmitted during BAM transmission, or if the

E\_OK: Cancellation was executed successfully by the

E\_NOT\_OK: Cancellation was rejected by the destination

E\_OK: Cancellation was executed successfully by the

E\_NOT\_OK: Cancellation was rejected by the destination

The J1939Tp\_CancelTransmit API shall only be available when

Std\_ReturnType J1939Tp\_CancelReceive (

destination module.

*Description* Requests cancellation of an ongoing reception of a PDU in a lower layer

J1939Tp\_CancelReceive shall return E\_NOT\_OK if 'RxPduId' is invalid, if 'RxPduId' is currently not active, if currently a direct frame is received, if the last TP.DT frame has already been received during BAM reception, or if the

The J1939Tp\_CancelReceive API shall only be available when

TP.CM\_EOMAck frame has already been sent during CMDT reception.⌋ ( )

module.

transport protocol module.

PduIdType RxPduId

*Parameters (in)* RxPduId Identification of the PDU to be cancelled.

<span id="page-46-0"></span>J1939TpCancellationSupport is enabled. ⌋ ( )

**8.4.6 J1939Tp\_CancelReceive**

*Service Name* J1939Tp\_CancelReceive

)

**[SWS\_J1939Tp\_00176]**⌈

*Service ID [hex]* 0x4c

*(inout)* None

*Parameters (out)* None

*Return value* Std\_Return-

*Available via* J1939Tp.h

**[SWS\_J1939Tp\_00204]** ⌈

[SWS\_J1939Tp\_00215] ⌈

**[SWS\_J1939Tp\_00180]**⌈

<span id="page-46-1"></span>J1939TpCancellationSupport is enabled. ⌋ ( )

*Service Name* J1939Tp\_ChangeParameter

**8.4.7 J1939Tp\_ChangeParameter**

Type

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

*Parameters* 

⌋()

47 of 96 Document ID 425: AUTOSAR\_SWS\_SAEJ1939TransportLayer

Std\_ReturnType J1939Tp\_ChangeParameter (

id Identification of the PDU which the parameter change shall

E\_OK: The parameter was changed successfully. E\_NOT\_OK: The parameter change was rejected.

TPParameterType parameter,

affect.

parameter ID of the parameter that shall be changed.

value The new value of the parameter.

*Description* Request to change a specific transport protocol parameter (e.g. block size).

J1939Tp\_ChangeParameter shall return E\_NOT\_OK if 'id' is invalid, if 'parameter'

PduIdType id,

uint16 value

)

*Service ID [hex]* 0x4b

*(inout)* None

*Parameters (out)* None

*Return value* Std\_Return-

*Available via* J1939Tp.h

**[SWS\_J1939Tp\_00206]** ⌈

**8.5 Callback Notifications**

**8.5.1 J1939Tp\_RxIndication**

*Service Name* J1939Tp\_RxIndication

)

<span id="page-47-2"></span>**[SWS\_J1939Tp\_00108]**⌈

*Syntax*

*Service ID* 

*[hex]* 0x42

Type

<span id="page-47-0"></span>is not TP\_BS, or if 'value' is larger than 255. ⌋ ( )

<span id="page-47-1"></span>This is a list of functions provided for other modules.

void J1939Tp\_RxIndication ( PduIdType RxPduId,

const PduInfoType\* PduInfoPtr

*Parameters (in)*

*Parameters* 

⌋()

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

48 of 96 Document ID 425: AUTOSAR\_SWS\_SAEJ1939TransportLayer

Contains the length (SduLength) of the received PDU, a pointer to a buffer (SduDataPtr) containing the PDU, and the MetaData related to this

*Sync/Async* Synchronous

RxPdu

Pdu InfoPtr

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* None

*Available via* J1939Tp.h

**[SWS\_J1939Tp\_00110]** ⌈

**[SWS\_J1939Tp\_00112]**⌈

*Service ID [hex]* 0x40

*(inout)* None

*Parameters (in)*

*Parameters* 

*Sync/Async* Synchronous

*Syntax*

**8.5.2 J1939Tp\_TxConfirmation**

*Service Name* J1939Tp\_TxConfirmation

)

⌋(SRS\_BSW\_00359, SRS\_BSW\_00360)

notify that a new N-PDU has been received.

<span id="page-48-0"></span>called from the CAN receive interrupt). ⌋ (SRS\_BSW\_00333)

void J1939Tp\_TxConfirmation (

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

PDU failed.

TxPduId ID of the PDU that has been transmitted.

PduIdType TxPduId, Std\_ReturnType result

*(in)*

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*Description* Indication of a received PDU from a lower layer communication interface module.

The J1939Tp module provides the J1939Tp\_RxIndication() API to allow the CanIf to

The function J1939Tp\_RxIndication shall be callable in interrupt context (it could be

Id ID of the received PDU.

PDU.

49 of 96 Document ID 425: AUTOSAR\_SWS\_SAEJ1939TransportLayer

result E\_OK: The PDU was transmitted. E\_NOT\_OK: Transmission of the

*Description* The lower layer communication interface module confirms the transmission of a

The J1939Tp module implements the J1939Tp\_TxConfirmation API to allow the CanIf module to confirm that a TP related frame (TP.CM, TP.DT) or direct frame has

The function J1939Tp\_TxConfirmation shall be callable in interrupt context (it could

The Basic Software Scheduler directly calls the functions listed in this section. Scheduled functions shall have no return value and no parameter, and need not be

PDU, or the failure to transmit a PDU.

*Parameters* 

*(out)* None

*Return value* None

*Available via* J1939Tp.h

**[SWS\_J1939Tp\_00114]** ⌈

<span id="page-49-1"></span>reentrant.

*Syntax*

*Service ID* 

*[hex]* 0x04

⌋(SRS\_BSW\_00373)

**[SWS\_J1939Tp\_00106]** ⌈

**8.6 Scheduled Functions**

**8.6.1 J1939Tp\_MainFunction**

*Service Name* J1939Tp\_MainFunction

)

*Available via* SchM\_J1939Tp.h

void

supervision.

**[SWS\_J1939Tp\_00104]**⌈

⌋(SRS\_BSW\_00359, SRS\_BSW\_00360)

been successfully transmitted to the J1939 network.

<span id="page-49-0"></span>be called from the CAN transmit interrupt). ⌋ (SRS\_BSW\_00333)

void J1939Tp\_MainFunction (

50 of 96 Document ID 425: AUTOSAR\_SWS\_SAEJ1939TransportLayer

The calling frequency of the function J1939Tp\_MainFunction is determined by the

parameter J1939TpMainFunctionPeriod (see [\[ECUC\\_J1939Tp\\_00044\]](#page-65-0)). ⌋ ( )

*Description* Main function of the J1939Tp. Used for scheduling purposes and timeout

<span id="page-50-0"></span>**8.7 Expected Interfaces**

**8.7.1 Mandatory Interfaces**

**[SWS\_J1939Tp\_00116]**⌈

*Header* 

PduR\_ J1939Tp.h

PduR\_ J1939Tp.h

PduR\_ J1939Tp.h

PduR\_ J1939Tp.h

PduR\_ J1939Tp.h

*API Function Header File Description*

**8.7.2 Optional Interfaces**

**[SWS\_J1939Tp\_00060]**⌈

*File Description*

CanIf\_Transmit CanIf.h Requests transmission of a PDU.

DataPtr.

successful or not.

the module.

*API Function*

Det\_Report-

PduR\_J1939- TpCopyRxData

PduR\_J1939- TpCopyTxData

PduR\_J1939- TpRxIndication

PduR\_J1939- TpStartOf-Reception

PduR\_J1939-

the module.

TpTx-Confirmation

<span id="page-50-2"></span>⌋()

<span id="page-50-1"></span>In this section, all interfaces required from other modules are listed.

This section defines all interfaces, which are required to fulfill the core functionality of

RuntimeError Det.h Service to report runtime errors. If a callout has been configured then

This function is called to provide the received data of an I-PDU segment (N-PDU) to the upper layer. Each call to this function provides the next part of the I-PDU data. The size of the remaining

This function is called to acquire the transmit data of an I-PDU segment (N-PDU). Each call to this function provides the next part of the I-PDU data unless retry->TpDataState is TP\_DATARETRY. In this case the function restarts to copy the data beginning at the offset from the current position indicated by retry->TxTpDataCnt. The size of the remaining data is written to the position indicated by available

Called after an I-PDU has been received via the TP API, the result

This function is called at the start of receiving an N-SDU. The N-SDU might be fragmented into multiple N-PDUs (FF with one or more following CFs) or might consist of a single N-PDU (SF). The service shall provide the currently available maximum buffer size when

This function is called after the I-PDU has been transmitted on its network, the result indicates whether the transmission was

indicates whether the transmission was successful or not.

buffer is written to the position indicated by bufferSizePtr.

this callout shall be called.

51 of 96 Document ID 425: AUTOSAR\_SWS\_SAEJ1939TransportLayer

This section defines all interfaces that are required to fulfill an optional functionality of

invoked with TpSduLength equal to 0.

Det\_ReportError Det.h Service to report development errors.

⌋()

52 of 96 Document ID 425: AUTOSAR\_SWS\_SAEJ1939TransportLayer

The following sequence diagrams shall give an impression of the way the J1939 Transport Layer module shall behave and interoperate with other BSW modules. They are not

The following diagram shows the interaction of the J1939 Transport Layer module with the CAN Interface and the PDU Router during reception of a direct PG, i.e. an N-SDU with

J1939Tp\_RxIndication()

J1939Tp\_RxIndication()

«module» J1939Tp

<span id="page-52-0"></span>**9 Sequence Diagrams**

**9.1 Reception of Direct PG**

«module» PduR

<span id="page-52-1"></span>complete and not binding for the implementation.

dynamic length that is not larger than 8 bytes.

PduR\_J1939TpCopyRxData()

PduR\_J1939TpRxIndication()

larger than 8 bytes and is sent to the whole network.

<span id="page-52-2"></span>**9.2 Reception via BAM**

PduR\_J1939TpStartOfReception()

53 of 96 Document ID 425: AUTOSAR\_SWS\_SAEJ1939TransportLayer

**Figure 9-1: Reception of Direct PG**

The following diagram shows the interaction of the J1939 Transport Layer module with the CAN Interface and the PDU Router during reception of a PG via BAM, i.e. an N-SDU that is

AUTOSAR CP R22-11

«module» CanIf

Direct PG

J1939Tp\_RxIndication()

J1939Tp\_RxIndication()

J1939Tp\_RxIndication()

«module» J1939Tp

**Figure 9-2: Reception via BAM**

The following diagram shows the interaction of the J1939 Transport Layer module with the CAN Interface and the PDU Router during reception of a PG via CMDT, i.e. an N-SDU that is

«module» PduR

loop for Each Packet

opt Last Packet [YES]

<span id="page-53-0"></span>**9.3 Reception via CMDT**

PduR\_J1939TpRxIndication()

larger than 8 bytes and is sent directly to the receiving node.

PduR\_J1939TpCopyRxData()

PduR\_J1939TpStartOfReception()

54 of 96 Document ID 425: AUTOSAR\_SWS\_SAEJ1939TransportLayer

AUTOSAR CP R22-11

TP.CM\_BAM

TP.DT

«module» J1939Tp

SduSize = 0

J1939Tp\_MainFunction()

CanIf\_Transmit()

J1939Tp\_TxConfirmation()

J1939Tp\_TxConfirmation()

CanIf\_Transmit()

CanIf\_Transmit()

J1939Tp\_TxConfirmation()

J1939Tp\_RxIndication()

J1939Tp\_RxIndication()

«module» PduR

loop while Buffer too small for configured PacketsPerBlock

PduR\_J1939TpCopyRxData()

PduR\_J1939TpStartOfReception()

loop for Each Block

[YES]

opt Timer Th expired

loop for Each Packet

[YES]

opt Last Packet of last Block

PduR\_J1939TpRxIndication()

<span id="page-54-0"></span>**9.4 Transmission of Direct PG**

dynamic length that is not larger than 8 bytes.

PduR\_J1939TpCopyRxData()

55 of 96 Document ID 425: AUTOSAR\_SWS\_SAEJ1939TransportLayer

The following diagram shows the interaction of the J1939 Transport Layer module with the PDU Router and the CAN Interface during transmission of a direct PG, i.e. an N-SDU with

**Figure 9-3: Reception via CMDT**

AUTOSAR CP R22-11

TP.CM\_RTS

TP.CM\_CTS(0)

TP.CM\_CTS

TP.EOMACK

TP.DT

J1939Tp\_TxConfirmation()

CanIf\_Transmit()

J1939Tp\_TxConfirmation()

«module» J1939Tp

**Figure 9-4: Transmission of Direct PG**

The following diagram shows the interaction of the J1939 Transport Layer module with the PDU Router and the CAN Interface during transmission of a PG via BAM, i.e. an N-SDU that is

J1939Tp\_Transmit()

PduR\_J1939TpCopyTxData()

J1939Tp\_Transmit()

PduR\_J1939TpTxConfirmation()

<span id="page-55-0"></span>**9.5 Transmission via BAM**

larger than 8 bytes and is sent to the whole network.

«module» PduR

56 of 96 Document ID 425: AUTOSAR\_SWS\_SAEJ1939TransportLayer

AUTOSAR CP R22-11

Direct PG

J1939Tp\_TxConfirmation()

CanIf\_Transmit()

CanIf\_Transmit()

J1939Tp\_TxConfirmation()

J1939Tp\_MainFunction()

«module» J1939Tp

«module» PduR

loop for Each Packet

[YES]

opt Timer 50ms expired

PduR\_J1939TpCopyTxData()

J1939Tp\_Transmit()

J1939Tp\_Transmit()

PduR\_J1939TpTxConfirmation()

is larger than 8 bytes and is sent directly to the receiving node.

<span id="page-56-0"></span>**9.6 Transmission via CMDT**

opt Last Packet [YES]

57 of 96 Document ID 425: AUTOSAR\_SWS\_SAEJ1939TransportLayer

**Figure 9-5: Transmission via BAM**

The following diagram shows the interaction of the J1939 Transport Layer module with the PDU Router and the CAN Interface during transmission of a PG via CMDT, i.e. an N-SDU that

AUTOSAR CP R22-11

TP.CM\_BAM

TP.DT

J1939Tp\_TxConfirmation()

J1939Tp\_RxIndication()

CanIf\_Transmit()

J1939Tp\_RxIndication()

CanIf\_Transmit()

«module» J1939Tp

J1939Tp\_Transmit()

PduR\_J1939TpCopyTxData()

PduR\_J1939TpTxConfirmation()

<span id="page-57-0"></span>**9.7 Handling of Retry during CMDT Transmission**

a retry is performed because some data is lost.

«module» PduR

loop for Each Block

loop for Each Packet

58 of 96 Document ID 425: AUTOSAR\_SWS\_SAEJ1939TransportLayer

**Figure 9-6: Transmission via CMDT**

The following diagram shows the interaction of the J1939 Transport Layer module with the PDU Router in the sender and the receiver node during transmission of a PG via CMDT when

AUTOSAR CP R22-11

TP.CM\_RTS

TP.CM\_CTS

TP.DT

TP.EOMACK

«module» :J1939Tp

TpDataState = { TP\_DATACONF for first Packet of Block

TpDataState = TP\_DATARETRY

TP.CM\_CTS()

TP.DT()

TP.EOMACK()

**Figure 9-7: Retry Handling**

TP.DT()

TP.CM\_CTS()

TP.CM\_RTS()

TxTpDataCnt = Offset in bytes to start of Block

\ TP\_CONFPENDING for following Packets

Next Packet set to first Packet of Block

PduR\_J1939TpCopyRxData()

PduR\_J1939TpCopyRxData()

PduR\_J1939TpStartOfReception()

PduR\_J1939TpRxIndication()

«module» J1939Tp

«module» PduR

loop for Each Block

loop for Each Packet

PduR\_J1939TpCopyTxData()

J1939Tp\_Transmit()

PduR\_J1939TpCopyTxData()

PduR\_J1939TpTxConfirmation()

alt TP.DT lost [NO]

[YES]

59 of 96 Document ID 425: AUTOSAR\_SWS\_SAEJ1939TransportLayer

AUTOSAR CP R22-11

«module» :PduR

In general, this chapter defines configuration parameters and their clustering into containers. For general information about the definition of containers and parameters, refer to the chapter 10.1 "Introduction to configuration specification" in

The configuration parameters are derived from a network description database, which is based on the System Template. The configuration tool will extract all

The consistency of the configuration must be checked by the configuration tool at configuration time. Configuration rules and constraints for plausibility checks will be

The following sections summarize all configuration parameters. Additional

information on the usage of these parameters can be found in chapter [7](#page-20-0) and [8.](#page-40-0)

J1939TpConfiguration: EcucParamConfContainerDef

J1939TpGeneral: EcucParamConfContainerDef

Section [10.1](#page-59-1) specifies structure (containers) and parameters of J1939Tp.

<span id="page-59-1"></span>performed where possible, during configuration time. ⌋ (SRS\_BSW\_00167)

Section [10.2](#page-94-0) specifies published information of J1939Tp.

relevant information to configure the J1939 Transport Protocol.

**10.1Containers and Configuration Parameters**

+container

+container

<span id="page-59-0"></span>**10 Configuration Specification**

the SWS BSW General [\[15\].](#page-10-2)

**[SWS\_J1939Tp\_00084]** ⌈

J1939Tp: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

60 of 96 Document ID 425: AUTOSAR\_SWS\_SAEJ1939TransportLayer

**Figure 10-1: Module Configuration**

AUTOSAR CP R22-11

J1939TpRxChannel: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

J1939TpTxChannel: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

+subContainer

+subContainer

J1939TpDevErrorDetect: EcucBooleanParamDef defaultValue = false

J1939TpMainFunctionPeriod: EcucFloatParamDef

+parameter

+parameter

min = 0 max = INF

+parameter

**Figure 10-2: General Parameters**

+parameter

J1939TpGeneral: EcucParamConfContainerDef

+container

J1939Tp: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

61 of 96 Document ID 425: AUTOSAR\_SWS\_SAEJ1939TransportLayer

AUTOSAR CP R22-11

J1939TpCancellationSupport: EcucBooleanParamDef lowerMultiplicity = 0 upperMultiplicity = 1 defaultValue = false

> J1939TpVersionInfoApi: EcucBooleanParamDef defaultValue = false

J1939TpConfiguration: EcucParamConfContainerDef

+container

J1939TpRxRetrySupport: EcucBooleanParamDef lowerMultiplicity = 0 upperMultiplicity = 1 defaultValue = false J1939TpRxCancellationSupport: EcucBooleanParamDef lowerMultiplicity = 0 upperMultiplicity = 1 defaultValue = false

J1939TpRxDynamicBlockCalculation: EcucBooleanParamDef lowerMultiplicity = 0 upperMultiplicity = 1 defaultValue = false

+parameter

+parameter

+parameter

+parameter

+parameter

+subContainer

J1939TpRxDynamicBufferRatio: EcucIntegerParamDef

min = 0 max = 100 lowerMultiplicity = 0 upperMultiplicity = 1 defaultValue = 80 J1939TpRxPacketsPerBlock: EcucIntegerParamDef

min = 1 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1 defaultValue = 16

J1939Tp: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

J1939TpRxChannel: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

J1939TpRxPg: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

+subContainer

62 of 96 Document ID 425: AUTOSAR\_SWS\_SAEJ1939TransportLayer

**Figure 10-3: Configuration of Rx Channel**

+subContainer

+parameter

+subContainer

+subContainer

+subContainer

+parameter

+parameter

+parameter

+subContainer

J1939TpRxDirectNPdu: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

J1939TpRxNSdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

J1939TpRxPgDynLength: EcucBooleanParamDef

J1939TpRxPgPGN: EcucIntegerParamDef max = 262143 min = 0

J1939TpTxFcNPdu: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

J1939TpRxDa: EcucIntegerParamDef max = 253 min = 0 lowerMultiplicity = 0 upperMultiplicity = 1

J1939TpRxDtNPdu: EcucParamConfContainerDef

J1939TpRxCmNPdu: EcucParamConfContainerDef

J1939TpRxProtocolType: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

AUTOSAR CP R22-11

J1939TpRxCmNPduRef: EcucReferenceDef

J1939TpRxDtNPduId: EcucIntegerParamDef symbolicNameValue = true max = 65535 min = 0

J1939TpRxDtNPduRef: EcucReferenceDef

+reference

+parameter

+reference

+parameter

+reference

+parameter

+parameter

+literal

+literal

J1939TpTxFcNPduTxConfId: EcucIntegerParamDef symbolicNameValue = true max = 65535 min = 0

J1939TpTxFcNPduRef: EcucReferenceDef

J1939TpRxSa: EcucIntegerParamDef max = 253 min = 0 lowerMultiplicity = 0 upperMultiplicity = 1

J1939TpRxCmNPduId: EcucIntegerParamDef symbolicNameValue = true max = 65535 min = 0

J1939TP\_PROTOCOL\_CMDT: EcucEnumerationLiteralDef

J1939TP\_PROTOCOL\_BAM: EcucEnumerationLiteralDef

> J1939TpRxNSduRef: EcucReferenceDef

+reference

+parameter

+parameter

+reference

J1939TpRxNSduId: EcucIntegerParamDef symbolicNameValue = true max = 65535 min = 0

J1939TpRxDirectNPduRef: EcucReferenceDef

J1939TpRxDirectNPduId: EcucIntegerParamDef symbolicNameValue = true max = 65535 min = 0

J1939Tp: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

J1939TpTxChannel: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

+subContainer

J1939TpTxPg: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

+subContainer

J1939TpConfiguration: EcucParamConfContainerDef

+container

J1939TpTxMaxPacketsPerBlock: EcucIntegerParamDef

J1939TpTxRetrySupport: EcucBooleanParamDef lowerMultiplicity = 0 upperMultiplicity = 1 defaultValue = false

+parameter

+parameter

+parameter

+parameter

J1939TpTxCancellationSupport: EcucBooleanParamDef lowerMultiplicity = 0 upperMultiplicity = 1 defaultValue = false

J1939TpTxDynamicBlockCalculation: EcucBooleanParamDef lowerMultiplicity = 0 upperMultiplicity = 1 defaultValue = false

> min = 1 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1 defaultValue = 255

63 of 96 Document ID 425: AUTOSAR\_SWS\_SAEJ1939TransportLayer

**Figure 10-4: Configuration of Tx Channel**

+subContainer

+subContainer

+parameter

+parameter

+parameter

J1939TpTxDirectNPdu: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

J1939TpTxNSduRef: EcucReferenceDef

J1939TpTxDirectNPduTxConfId: EcucIntegerParamDef symbolicNameValue = true max = 65535 min = 0

J1939TpTxDirectNPduRef: EcucReferenceDef

J1939TpTxNSduId: EcucIntegerParamDef symbolicNameValue = true max = 65535 min = 0

J1939TpTxNSdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

J1939TpTxPgDynLength: EcucBooleanParamDef

J1939TpTxPgPGN: EcucIntegerParamDef max = 262143 min = 0

J1939TpRxFcNPdu: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

J1939TpTxDa: EcucIntegerParamDef max = 253 min = 0 lowerMultiplicity = 0

upperMultiplicity = 1 J1939TpTxSa:

+parameter

+reference

+parameter

+reference

+parameter

J1939TpTxDtNPdu: EcucParamConfContainerDef

+subContainer

+subContainer

+subContainer

+parameter

J1939TpTxCmNPdu: EcucParamConfContainerDef

J1939TpTxProtocolType: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

AUTOSAR CP R22-11

J1939TpTxCmNPduRef: EcucReferenceDef

J1939TpTxDtNPduTxConfId: EcucIntegerParamDef symbolicNameValue = true max = 65535 min = 0

J1939TP\_PROTOCOL\_CMDT: EcucEnumerationLiteralDef

J1939TpTxCmNPduTxConfId: EcucIntegerParamDef symbolicNameValue = true max = 65535 min = 0

+parameter

+reference

+literal

+literal

+reference

+parameter

+parameter

+reference

J1939TP\_PROTOCOL\_BAM: EcucEnumerationLiteralDef

> J1939TpTxDtNPduRef: EcucReferenceDef

J1939TpRxFcNPduId: EcucIntegerParamDef symbolicNameValue = true max = 65535 min = 0

J1939TpRxFcNPduRef: EcucReferenceDef

EcucIntegerParamDef max = 253 min = 0 lowerMultiplicity = 0 upperMultiplicity = 1

+destination

+destination

+destination

+destination

J1939TpRxCmNPduRef: EcucReferenceDef

J1939TpRxCmNPdu: EcucParamConfContainerDef

J1939TpRxNSdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

J1939TpRxDtNPdu: EcucParamConfContainerDef

J1939TpTxFcNPdu: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

J1939TpRxDirectNPdu: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

J1939TpTxCmNPdu: EcucParamConfContainerDef

J1939TpTxNSdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

J1939TpTxDtNPdu: EcucParamConfContainerDef

J1939TpRxFcNPdu: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

J1939TpTxDirectNPdu: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

J1939TpRxNSduRef: EcucReferenceDef

J1939TpRxDtNPduRef: EcucReferenceDef

J1939TpTxFcNPduRef: EcucReferenceDef

J1939TpRxDirectNPduRef: EcucReferenceDef

+reference

Shared Pdu for bidirectional CMDT channels

+reference

+reference

+reference

+reference

+reference

+reference

+reference

+reference

+reference

J1939TpTxCmNPduRef: EcucReferenceDef

J1939TpTxNSduRef: EcucReferenceDef

J1939TpTxDtNPduRef: EcucReferenceDef

J1939TpRxFcNPduRef: EcucReferenceDef

+destination

+destination

+destination

+destination

+destination

+destination

Shared Pdu for bidirectional CMDT channels

64 of 96 Document ID 425: AUTOSAR\_SWS\_SAEJ1939TransportLayer

J1939TpTxDirectNPduRef: EcucReferenceDef

**Figure 10-5: References to PDUs**

AUTOSAR CP R22-11

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

<span id="page-64-0"></span>**10.1.1 J1939Tp**

**Post-Build Variant** 

**Supported Config** 

**Included Containers**

Configuration <sup>1</sup>

J1939TpGeneral 1

<span id="page-64-1"></span>**10.1.2 J1939TpGeneral**

**Container Name** J1939TpGeneral

**Container** J1939Tp

**Configuration Parameters**

**Multiplicity** 0..1

**SWS Item** [ECUC\_J1939Tp\_00033]

module.

**SWS Item** [ECUC\_J1939Tp\_00174]

**Type** EcucBooleanParamDef

**Parent Container** J1939TpGeneral

**Parameter Name** J1939TpCancellationSupport

parameter is enabled.

**Variants**

J1939Tp-

**Parent** 

**Description**

**SWS Item** [ECUC\_J1939Tp\_00127]

**Container Name Multiplicity Scope / Dependency**

COMPILE

paths.

the J1939Tp module.

**Description** Configuration of the J1939Tp (J1939 Transport Protocol) module.

VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-

This container contains the configuration parameters and sub containers of the J1939Tp module that define the communication

This container describes the general configuration parameters of

**Module Name** J1939Tp

**Support** true

65 of 96 Document ID 425: AUTOSAR\_SWS\_SAEJ1939TransportLayer

Enable transmit and receive cancellation. The APIs J1939Tp\_Cancel Transmit() and J1939Tp\_CancelReceive() will only be available when this

**Description** This container describes the general configuration parameters of the J1939Tp

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

Switches the development error detection and notification on or off.

 true: detection and notification is enabled. false: detection and notification is disabled.

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Default value** false

**Multiplicity** false

**Value** false

**Post-Build Variant** 

**Post-Build Variant** 

**Configuration Class**

**Value Configuration** 

**Dependency** scope: local

**Multiplicity** 1

**Default value** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** J1939TpGeneral

**SWS Item** [ECUC\_J1939Tp\_00044]

**Parameter Name** J1939TpMainFunctionPeriod

**Value Configuration Class**

**SWS Item** [ECUC\_J1939Tp\_00042]

**Parameter Name** J1939TpDevErrorDetect

**Type** EcucBooleanParamDef

**Parent Container** J1939TpGeneral

**Multiplicity** 

**Class**

**Scope /** 

**Description**

66 of 96 Document ID 425: AUTOSAR\_SWS\_SAEJ1939TransportLayer

**Description** Allow to configure the time for the MainFunction (in seconds). Please note:

**Link time** --

<span id="page-65-0"></span>**Post-build time** --

This configuration value shall be equal to the value in the ScheduleManager

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Description** The function J1939Tp\_GetVersionInfo is configurable (On/Off) by this

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

configuration parameter.

module.

**Type** EcucFloatParamDef

**Multiplicity** 1

**Default value** --

**Post-Build Variant Value** false

**Value** 

**Class**

**Scope /** 

**Configuration** 

**Range** ]0 .. INF[

**Dependency** scope: ECU

**Multiplicity** 1

**Default value** false

**Value** false

**Scope / Dependency** scope: local

**Post-Build Variant** 

**Value Configuration** 

**No Included Containers**

**Class**

**SWS Item** [ECUC\_J1939Tp\_00051]

**Parameter Name** J1939TpVersionInfoApi

**Type** EcucBooleanParamDef

**Parent Container** J1939TpGeneral

67 of 96 Document ID 425: AUTOSAR\_SWS\_SAEJ1939TransportLayer

This container describes a reception channel of the J1939Tp module. A channel referencing N-PDUs without MetaData is used for all N-SDUs that share the same source address (SA) and the same destination address (BAM: DA = 0xFF, CMDT: DA != 0xFF). A channel with N-PDUs with MetaData is used for all possible source and destination addresses.

This container describes a transmission channel of the J1939Tp module. A channel referencing N-PDUs without MetaData is used for all N-SDUs that share the same source address (SA) and the same destination address (BAM: DA = 0xFF, CMDT: DA != 0xFF). A channel with N-PDUs with MetaData is used for all possible source and destination addresses.

<span id="page-67-0"></span>**10.1.3 J1939TpConfiguration**

**SWS Item** [ECUC\_J1939Tp\_00052]

**Name Multiplicity Scope / Dependency**

<span id="page-67-1"></span>**10.1.4 J1939TpRxChannel**

**SWS Item** [ECUC\_J1939Tp\_00053]

**Name** J1939TpRxChannel

**Container** J1939TpConfiguration

**Configuration Parameters**

and destination addresses.

**SWS Item** [ECUC\_J1939Tp\_00186]

**Parameter Name** J1939TpRxCancellationSupport

**Name** J1939TpConfiguration

**Container** J1939Tp

**Configuration Parameters**

**Included Containers**

**Container** 

J1939Tp-

J1939TpTx-Channel 0..\*

**Container** 

**Description**

**Parent** 

RxChannel 0..\*

**Container** 

**Parent** 

68 of 96 Document ID 425: AUTOSAR\_SWS\_SAEJ1939TransportLayer

This container describes a reception channel of the J1939Tp module. A channel referencing N-PDUs without MetaData is used for all N-SDUs that share the same source address (SA) and the same destination address (BAM: DA = 0xFF, CMDT: DA != 0xFF). A channel with N-PDUs with MetaData is used for all possible source

**Description** This container contains the configuration parameters and sub containers of the J1939Tp module that define the communication paths.

**Description** Enable receive cancellation using the API J1939Tp\_CancelReceive()

**Link time** --

**Post-build time** --

**Link time** --

<span id="page-68-0"></span>**Post-build time** --

**Description** Destination address (DA) of this channel. This parameter is only required for

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

channels with fixed DA which use N-PDUs with MetaData containing the DA.

for this channel.

**Parent Container** J1939TpRxChannel

**Type** EcucBooleanParamDef

**Multiplicity** 0..1

**Default value** false

**Multiplicity** false

**Post-Build Variant Value** false

**Multiplicity Configuration** 

**Value Configuration Class**

**Multiplicity** 0..1

**Range** 0 .. 253

**Default value** --

**Multiplicity** true

**Value** true

**Post-Build Variant** 

**Post-Build Variant** 

**Configuration Class**

**Multiplicity** 

**Scope / Dependency** scope: local

**Parameter Name** J1939TpRxDa

**Parent Container** J1939TpRxChannel

**Type** EcucIntegerParamDef

**SWS Item** [ECUC\_J1939Tp\_00178]

**Post-Build Variant** 

**Class**

69 of 96 Document ID 425: AUTOSAR\_SWS\_SAEJ1939TransportLayer

**Value Configuration Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Class Link time** X VARIANT-LINK-TIME

Reception and PduR\_J1939TpCopyRxData.

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

BlockCalculation" are enabled.

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_J1939Tp\_00187]

**Parent Container** J1939TpRxChannel

**Type** EcucBooleanParamDef

**Description**

**Multiplicity** 0..1

**Default value** false

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Multiplicity Configuration** 

**Class**

**Value** 

**Class**

**Scope /** 

**Description**

**Multiplicity** 0..1

**Range** 0 .. 100

**Configuration** 

**Dependency** scope: local

**SWS Item** [ECUC\_J1939Tp\_00188]

**Parent Container** J1939TpRxChannel

**Type** EcucIntegerParamDef

**Parameter Name** J1939TpRxDynamicBufferRatio

**Parameter Name** J1939TpRxDynamicBlockCalculation

**Post-build time** X VARIANT-POST-BUILD

Enable dynamic calculation of "number of packets that can be sent" value in TP.CM\_CTS, based on the size of buffers in upper layers reported via StartOf

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

Percentage of available buffer that shall be used for retry. This parameter is only applicable when "J1939TpRxRetrySupport" and "J1939TpRxDynamic

70 of 96 Document ID 425: AUTOSAR\_SWS\_SAEJ1939TransportLayer

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: Only applicable when "J1939TpRxRetrySupport" and "J1939Tp

Number of TP.DT frames the receiving J1939Tp module allows the sender to send before waiting for another TP.CM\_CTS. This parameter is transmitted in the TP.CM\_CTS frame, and is thus only relevant for reception of messages via CMDT. When J1939TpRxDynamicBlockCalculation is enabled, this parameter specifies a maximum for the calculated value. For further details on this

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

RxDynamicBlockCalculation" are enabled

parameter value see SAE J1939/21.

scope: local

**SWS Item** [ECUC\_J1939Tp\_00189]

**Container** J1939TpRxChannel

**Type** EcucIntegerParamDef

false

**Parameter Name** J1939TpRxPacketsPerBlock

**Default value** 80

**Value** false

**Post-Build Variant Multiplicity** false

**Post-Build Variant** 

**Multiplicity Configuration** 

**Class**

**Value** 

**Class**

**Scope / Dependency**

**Parent** 

**Description**

**Multiplicity** 0..1

**Range** 1 .. 255

**Default value** 16

**Variant Value** false

**Post-Build Variant Multiplicity**

**Post-Build** 

**Multiplicity Configuration** 

**Class**

**Configuration** 

71 of 96 Document ID 425: AUTOSAR\_SWS\_SAEJ1939TransportLayer

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Value Pre-compile time** X All Variants

**Link time** --

<span id="page-71-0"></span>**Post-build time** --

**Description** Protocol type used by this channel. This parameter is only required for channels with fixed destination address.

J1939TP\_PROTOCOL\_BAM

J1939TP\_PROTOCOL\_CMDT

**Configuration** 

**Dependency** scope: local

**Multiplicity** 0..1

**SWS Item** [ECUC\_J1939Tp\_00029]

**Parameter Name** J1939TpRxProtocolType

**Type** EcucEnumerationParamDef

**Parent Container** J1939TpRxChannel

**Class**

**Scope /** 

**Range**

**Post-Build Variant** 

**Post-Build Variant** 

**Configuration Class**

**Value Configuration** 

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_J1939Tp\_00185]

**Parameter Name** J1939TpRxRetrySupport

**Parent Container** J1939TpRxChannel

**Multiplicity** 

**Class**

**Multiplicity** false

**Value** false

72 of 96 Document ID 425: AUTOSAR\_SWS\_SAEJ1939TransportLayer

**Description** Enable support for triggering repetition of failed transmission using TP.CM\_

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

AUTOSAR CP R22-11

J1939 transport protocol type BAM (Broadcast Announce Message). This protocol uses two N-PDUs: The

J1939 transport protocol type CMDT (Connection Mode Data Transfer). This protocol uses three N-PDUs: The CmNPdu, the DtNPdu, and the Fc

CmNPdu and the DtNPdu.

NPdu.

CTS with a packet number that has already been sent. Retransmission is triggered when a sequence number is missing or a timeout occurs during

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

<span id="page-72-0"></span>**Post-build time** --

**Description** Source address (SA) of this channel. This parameter is only required for

channels with fixed SA which use N-PDUs with MetaData containing the SA.

reception.

**Type** EcucBooleanParamDef

**Multiplicity** 0..1

**Default value** false

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Multiplicity Configuration** 

**Class**

**Value** 

**Class**

**Scope /** 

**Configuration** 

**Dependency** scope: local

**Parameter Name** J1939TpRxSa

**Multiplicity** 0..1

**Range** 0 .. 253

**Default value** --

**Multiplicity** true

**Value** true

**Post-Build Variant** 

**Post-Build Variant** 

**Configuration Class**

**Multiplicity** 

**Parent Container** J1939TpRxChannel

**Type** EcucIntegerParamDef

**SWS Item** [ECUC\_J1939Tp\_00179]

73 of 96 Document ID 425: AUTOSAR\_SWS\_SAEJ1939TransportLayer

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

PDU consumes a meta data item of type CAN\_ID\_32.

PDU produces a meta data item of type CAN\_ID\_32.

This N-PDU represents the TP.CM frame of a J1939 transport protocol session. TP.CM is used both by BAM and CMDT to initialize the connection. For CMDT, it is also used to abort the connection. This N-

This N-PDU represents the TP.DT frame of a J1939 transport protocol session. TP.DT is used both by BAM and CMDT to transfer the contents of an N-SDU. This N-PDU consumes a meta data item of type CAN\_

This N-PDU represents the TP.CM frame that is used in reverse

Please note: This sub container is only required when J1939TpRx ProtocolType is J1939TP\_PROTOCOL\_CMDT or when it is not

direction for a J1939 transport protocol session using the CMDT protocol type. TP.CM in reverse direction is used for intermediate and final acknowledgement of received data and to abort the connection. This N-

**Value Configuration** 

**Included Containers**

**Container** 

J1939TpRx-CmNPdu <sup>1</sup>

J1939TpRx-DtNPdu <sup>1</sup>

J1939TpRx-

J1939TpTx-FcNPdu 0..1

**Container** 

**Description**

**Parent** 

**Scope / Dependency** scope: local

<span id="page-73-0"></span>**10.1.5 J1939TpRxCmNPdu**

**SWS Item** [ECUC\_J1939Tp\_00128]

**Name** J1939TpRxCmNPdu

**Container** J1939TpRxChannel

**Configuration Parameters**

CAN\_ID\_32.

**SWS Item** [ECUC\_J1939Tp\_00129]

**Name Multiplicity Scope / Dependency**

ID\_32.

Pg 1..\* Parameter group received by the J1939 transport layer.

configured at all.

**Class**

74 of 96 Document ID 425: AUTOSAR\_SWS\_SAEJ1939TransportLayer

This N-PDU represents the TP.CM frame of a J1939 transport protocol session. TP.CM is used both by BAM and CMDT to initialize the connection. For CMDT, it is also used to abort the connection. This N-PDU consumes a meta data item of type

**Parameter Name** J1939TpRxCmNPduId

**Parent Container** J1939TpRxCmNPdu

**Multiplicity** 1

**Default value** --

**Value Configuration Class**

**Post-Build Variant Value** false

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Post-Build Variant Value** true

<span id="page-74-0"></span>**10.1.6 J1939TpRxDtNPdu**

**Name** J1939TpRxDtNPdu

**SWS Item** [ECUC\_J1939Tp\_00117]

**Value Configuration Class**

**No Included Containers**

**Container** 

**SWS Item** [ECUC\_J1939Tp\_00158]

**Parameter Name** J1939TpRxCmNPduRef

**Parent Container** J1939TpRxCmNPdu

**Type** Reference to Pdu

**Scope / Dependency** scope: local

**Description** The N-PDU identifier used for communication with CanIf.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** --

**Post-build time** --

**Description** Reference to the Pdu object representing the N-PDU.

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

75 of 96 Document ID 425: AUTOSAR\_SWS\_SAEJ1939TransportLayer

This N-PDU represents the TP.DT frame of a J1939 transport protocol session. TP.DT is used both by BAM and CMDT to transfer the contents of an N-SDU. This

N-PDU consumes a meta data item of type CAN\_ID\_32.

**Description** The N-PDU identifier used for communication with CanIf.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** --

**Post-build time** --

**Description** Reference to the Pdu object representing the N-PDU.

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Parent** 

**Description**

**Container** J1939TpRxChannel

**SWS Item** [ECUC\_J1939Tp\_00133]

**Parameter Name** J1939TpRxDtNPduId

**Parent Container** J1939TpRxDtNPdu

**Configuration Parameters**

**Multiplicity** 1

**Default value** --

**Value Configuration Class**

**Post-Build Variant Value** false

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**SWS Item** [ECUC\_J1939Tp\_00134]

**Parameter Name** J1939TpRxDtNPduRef

**Parent Container** J1939TpRxDtNPdu

**Type** Reference to Pdu

**Scope / Dependency** scope: local

76 of 96 Document ID 425: AUTOSAR\_SWS\_SAEJ1939TransportLayer

This flag is set to TRUE when the N-SDU refers to a PGN with variable

Please note: When this attribute is TRUE, the sub container J1939TpRx

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**No Included Containers**

<span id="page-76-0"></span>**10.1.7 J1939TpRxPg**

**Configuration Parameters**

**Multiplicity** 1

**Default value** --

**Value** false

**Post-Build Variant** 

**Value Configuration** 

**Scope / Dependency**

**Class**

**Description**

**SWS Item** [ECUC\_J1939Tp\_00050]

**Description** Parameter group received by the J1939 transport layer.

**Container Name** J1939TpRxPg

**Parent Container** J1939TpRxChannel

**SWS Item** [ECUC\_J1939Tp\_00066]

**Parameter Name** J1939TpRxPgDynLength

**Type** EcucBooleanParamDef

length.

DirectNPdu is required.

**SWS Item** [ECUC\_J1939Tp\_00065]

**Description** PGN of the referenced N-SDUs.

**Parameter Name** J1939TpRxPgPGN

**Type** EcucIntegerParamDef

**Parent Container** J1939TpRxPg

**Multiplicity** 1

**Parent Container** J1939TpRxPg

77 of 96 Document ID 425: AUTOSAR\_SWS\_SAEJ1939TransportLayer

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

This N-PDU represents the short frame that is used for a dynamic length PGN when it has a length of less that 8 bytes. This N-PDU

This container describes the parameters that are relevant for the reception of a specific N-SDU. This N-SDU produces meta data items of type SOURCE\_ADDRESS\_16, TARGET\_ADDRESS\_16, and

This N-PDU represents the short frame that is used for a dynamic length PGN when it has a length of less that 8 bytes. This N-PDU consumes a meta data item of type

Please note: This sub container is only necessary when J1939TpRxPgDynLength is

Please note: This sub container is only necessary when J1939TpRxPg

consumes a meta data item of type CAN\_ID\_32.

DynLength is TRUE.

PRIORITY\_8.

**Range** 0 .. 262143

**Scope / Dependency** scope: local

**Name Multiplicity Scope / Dependency**

<span id="page-77-0"></span>**10.1.8 J1939TpRxDirectNPdu**

**SWS Item** [ECUC\_J1939Tp\_00130]

**Name** J1939TpRxDirectNPdu

CAN\_ID\_32.

**SWS Item** [ECUC\_J1939Tp\_00131]

**Parameter Name** J1939TpRxDirectNPduId

**Parent Container** J1939TpRxDirectNPdu

TRUE.

**Container** J1939TpRxPg

**Configuration Parameters**

**Default value** --

**Value Configuration Class**

**Included Containers**

**Container** 

J1939TpRx-DirectNPdu 0..1

J1939TpRxN-Sdu 1..\*

**Container** 

**Description**

**Parent** 

**Post-Build Variant Value** false

78 of 96 Document ID 425: AUTOSAR\_SWS\_SAEJ1939TransportLayer

**Description** The N-PDU identifier used for communication with CanIf.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** --

**Post-build time** --

**Description** Reference to the Pdu object representing the N-PDU.

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Multiplicity** 1

**Default value** --

**Value Configuration Class**

**Post-Build Variant Value** false

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**No Included Containers**

**Container** 

**Parent** 

<span id="page-78-0"></span>**10.1.9 J1939TpRxNSdu**

**Name** J1939TpRxNSdu

**Container** J1939TpRxPg

**SWS Item** [ECUC\_J1939Tp\_00063]

**SWS Item** [ECUC\_J1939Tp\_00132]

**Parameter Name** J1939TpRxDirectNPduRef

**Parent Container** J1939TpRxDirectNPdu

**Type** Reference to Pdu

**Scope / Dependency** scope: local

79 of 96 Document ID 425: AUTOSAR\_SWS\_SAEJ1939TransportLayer

This container describes the parameters that are relevant for the reception of a specific N-SDU. This N-SDU produces meta data items of type SOURCE\_

ADDRESS\_16, TARGET\_ADDRESS\_16, and PRIORITY\_8.

**Description** This is a unique identifier for a received N-SDU. This Id is used in the Cancel

**Pre-compile time** X All Variants

Receive and ChangeParameter API call.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** --

**Post-build time** --

**Description** Reference to the Pdu object representing the N-SDU.

**Description**

**Configuration Parameters**

**Multiplicity** 1

**Default value** --

**Value** false

**Post-Build Variant** 

**Value Configuration** 

**Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**No Included Containers**

**SWS Item** [ECUC\_J1939Tp\_00069]

**Parameter Name** J1939TpRxNSduRef

**Parent Container** J1939TpRxNSdu

**Type** Reference to Pdu

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_J1939Tp\_00184]

**Parameter Name** J1939TpRxNSduId

**Parent Container** J1939TpRxNSdu

80 of 96 Document ID 425: AUTOSAR\_SWS\_SAEJ1939TransportLayer

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

This N-PDU represents the TP.CM frame that is used in reverse direction for a J1939 transport protocol session using the CMDT protocol type. TP.CM in reverse direction is used for intermediate and final acknowledgement of received data and to abort the

Please note: This sub container is only required when J1939TpRxProtocolType is

connection. This N-PDU produces a meta data item of type CAN\_ID\_32.

J1939TP\_PROTOCOL\_CMDT or when it is not configured at all.

**Description** The N-PDU identifier used for Tx confirmation from CanIf.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

<span id="page-80-0"></span>**10.1.10 J1939TpTxFcNPdu**

**SWS Item** [ECUC\_J1939Tp\_00135]

**Name** J1939TpTxFcNPdu

**Container** J1939TpRxChannel

**Configuration Parameters**

**Multiplicity** 1

**Default value** --

**Value Configuration Class**

**Post-Build Variant Value** false

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**SWS Item** [ECUC\_J1939Tp\_00136]

**Parameter Name** J1939TpTxFcNPduRef

**Parent Container** J1939TpTxFcNPdu

**SWS Item** [ECUC\_J1939Tp\_00168]

**Parent Container** J1939TpTxFcNPdu

**Parameter Name** J1939TpTxFcNPduTxConfId

**Container** 

**Description**

**Parent** 

81 of 96 Document ID 425: AUTOSAR\_SWS\_SAEJ1939TransportLayer

Please note: When two channels have identical but exchanged source and

**Description** Reference to the Pdu object representing the N-PDU.

destination addresses, the Pdu referenced by this parameter is shared with

J1939TpTxCmNPduRef of the corresponding J1939TpTxChannel.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

This container describes a transmission channel of the J1939Tp module. A channel referencing N-PDUs without MetaData is used for all N-SDUs that share the same source address (SA) and the same destination address (BAM: DA = 0xFF, CMDT: DA != 0xFF). A channel with N-PDUs with MetaData is used for all possible source

**Multiplicity** 1

**Variant Value** true

**Dependency** scope: local

<span id="page-81-0"></span>**10.1.11 J1939TpTxChannel**

**SWS Item** [ECUC\_J1939Tp\_00059]

**Name** J1939TpTxChannel

**Container** J1939TpConfiguration

**Configuration Parameters**

**Multiplicity** 0..1

**Default value** false

and destination addresses.

**SWS Item** [ECUC\_J1939Tp\_00192]

**Parent Container** J1939TpTxChannel

**Type** EcucBooleanParamDef

**Parameter Name** J1939TpTxCancellationSupport

for this channel.

**No Included Containers**

**Post-Build** 

**Configuration** 

**Value** 

**Class**

**Scope /** 

**Container** 

**Description**

**Parent** 

**Type** Reference to Pdu

82 of 96 Document ID 425: AUTOSAR\_SWS\_SAEJ1939TransportLayer

**Description** Enable transmit cancellation using the API J1939Tp\_CancelTransmit()

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

channels with fixed DA which use N-PDUs with MetaData containing the DA.

**Link time** --

**Post-build time** --

**Link time** --

<span id="page-82-0"></span>**Post-build time** --

**Description** Destination address (DA) of this channel. This parameter is only required for

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-Build Variant** 

**Class**

**Multiplicity** false

**Post-Build Variant Value** false

**Multiplicity Configuration** 

**Value Configuration Class**

**Multiplicity** 0..1

**Range** 0 .. 253

**Default value** --

**Multiplicity** true

**Value** true

**Post-Build Variant** 

**Post-Build Variant** 

**Configuration Class**

**Value Configuration** 

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_J1939Tp\_00191]

**Parameter Name** J1939TpTxDynamicBlockCalculation

**Multiplicity** 

**Class**

**Scope / Dependency** scope: local

**Parameter Name** J1939TpTxDa

**Parent Container** J1939TpTxChannel

**Type** EcucIntegerParamDef

**SWS Item** [ECUC\_J1939Tp\_00180]

83 of 96 Document ID 425: AUTOSAR\_SWS\_SAEJ1939TransportLayer

Enable dynamic calculation of "maximum number of packets that can be sent" value in TP.CM\_RTS, based on the available amount of data in upper layers

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

Maximum number of TP.DT frames the transmitting J1939Tp module is ready to send before waiting for another TP.CM\_CTS. This parameter is transmitted in the TP.CM\_RTS frame, and is thus only relevant for transmission of messages

parameter specifies a maximum for the calculated value. For further details on

via CMDT. When J1939TpTxDynamicBlockCalculation is enabled, this

reported via PduR\_J1939TpCopyTxData.

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

this parameter value see SAE J1939/21.

**Parent Container** J1939TpTxChannel

**Type** EcucBooleanParamDef

**Description**

**Multiplicity** 0..1

**Default value** false

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Multiplicity Configuration** 

**Class**

**Value** 

**Class**

**Scope /** 

**Parent** 

**Description**

**Post-Build Variant Multiplicity**

**Multiplicity** 0..1

**Range** 1 .. 255

**Default value** 255

**Post-Build** false

**Configuration** 

**Dependency** scope: local

**SWS Item** [ECUC\_J1939Tp\_00190]

**Container** J1939TpTxChannel

**Type** EcucIntegerParamDef

false

**Parameter Name** J1939TpTxMaxPacketsPerBlock

84 of 96 Document ID 425: AUTOSAR\_SWS\_SAEJ1939TransportLayer

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

<span id="page-84-0"></span>**Post-build time** --

**Description** Protocol type used by this channel. This parameter is only required for channels with fixed destination address.

J1939TP\_PROTOCOL\_BAM

J1939TP\_PROTOCOL\_CMDT

**Variant Value**

**Multiplicity Configuration** 

**Class**

**Value** 

**Class**

**Scope /** 

**Range**

**Post-Build Variant** 

**Post-Build Variant** 

**Configuration Class**

**Value Configuration** 

**Scope / Dependency** scope: local

**Multiplicity** 

**Class**

**Multiplicity** false

**Value** false

**Configuration** 

**Dependency** scope: local

**Multiplicity** 0..1

**SWS Item** [ECUC\_J1939Tp\_00137]

**Parameter Name** J1939TpTxProtocolType

**Type** EcucEnumerationParamDef

**Parent Container** J1939TpTxChannel

85 of 96 Document ID 425: AUTOSAR\_SWS\_SAEJ1939TransportLayer

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

AUTOSAR CP R22-11

J1939 transport protocol type BAM (Broadcast Announce Message). This protocol uses two N-PDUs: The

J1939 transport protocol type CMDT (Connection Mode Data Transfer). This protocol uses three N-PDUs: The CmNPdu, the DtNPdu, and the Fc

CmNPdu and the DtNPdu.

NPdu.

Enable support for repetition of failed transmission using TP.CM\_CTS with a packet number that has already been sent. Retransmission is handled via the

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

retry feature of PduR\_J1939TpCopyTxData.

**Link time** --

**Post-build time** --

**Link time** --

<span id="page-85-0"></span>**Post-build time** --

**SWS Item** [ECUC\_J1939Tp\_00193]

**Parameter Name** J1939TpTxRetrySupport

**Type** EcucBooleanParamDef

**Parent Container** J1939TpTxChannel

**Description**

**Multiplicity** 0..1

**Default value** false

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Multiplicity Configuration** 

**Class**

**Value** 

**Class**

**Scope /** 

**Configuration** 

**Dependency** scope: local

**Parameter Name** J1939TpTxSa

**Multiplicity** 0..1

**Range** 0 .. 253

**Default value** --

**Multiplicity** true

**Value** true

**Post-Build Variant** 

**Post-Build Variant** 

**Parent Container** J1939TpTxChannel

**Type** EcucIntegerParamDef

**SWS Item** [ECUC\_J1939Tp\_00181]

86 of 96 Document ID 425: AUTOSAR\_SWS\_SAEJ1939TransportLayer

**Description** Source address (SA) of this channel. This parameter is only required for

channels with fixed SA which use N-PDUs with MetaData containing the SA.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

This N-PDU represents the TP.CM frame that is used in reverse

Please note: This sub container is only required when J1939TpTx ProtocolType is J1939TP\_PROTOCOL\_CMDT or when it is not

This N-PDU represents the TP.CM frame of a J1939 transport protocol session. TP.CM is used both by BAM and CMDT to initialize the connection. For CMDT, it is also used to abort the connection. This N-

This N-PDU represents the TP.DT frame of a J1939 transport protocol session. TP.DT is used both by BAM and CMDT to transfer the contents of an N-SDU. This N-PDU produces a meta data item of type CAN\_

PDU consumes a meta data item of type CAN\_ID\_32.

PDU produces a meta data item of type CAN\_ID\_32.

direction for a J1939 transport protocol session using the CMDT protocol type. TP.CM in reverse direction is used for intermediate and final acknowledgement of received data and to abort the connection. This N-

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Multiplicity** 

**Class**

**Configuration Class**

**Value Configuration** 

**Included Containers**

**Container** 

J1939Tp-

J1939TpTx-CmNPdu <sup>1</sup>

J1939TpTx-DtNPdu <sup>1</sup>

J1939TpTx-

**Container** 

**Description**

**Parent** 

<span id="page-86-0"></span>**10.1.12 J1939TpRxFcNPdu**

**SWS Item** [ECUC\_J1939Tp\_00144]

**Name** J1939TpRxFcNPdu

**Container** J1939TpTxChannel

RxFcNPdu 0..1

**Scope / Dependency** scope: local

**Name Multiplicity Scope / Dependency**

configured at all.

ID\_32.

Pg 1..\* Parameter group transmitted by the J1939 transport layer.

87 of 96 Document ID 425: AUTOSAR\_SWS\_SAEJ1939TransportLayer

This N-PDU represents the TP.CM frame that is used in reverse direction for a J1939 transport protocol session using the CMDT protocol type. TP.CM in reverse direction is used for intermediate and final acknowledgement of received data and to abort the

connection. This N-PDU consumes a meta data item of type CAN\_ID\_32.

J1939TP\_PROTOCOL\_CMDT or when it is not configured at all.

**Description** The N-PDU identifier used for communication with CanIf.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** --

**Post-build time** --

Reference to the Pdu object representing the N-PDU.

**Pre-compile time** X All Variants

Please note: When two channels have identical but exchanged source and destination addresses, the Pdu referenced by this parameter is shared with

J1939TpRxCmNPduRef of the corresponding J1939TpRxChannel.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Configuration Parameters**

**Multiplicity** 1

**Default value** --

**Value Configuration Class**

**Description**

**Post-Build** 

**Configuration** 

**Value** 

**Class**

**Scope /** 

**Multiplicity** 1

**Variant Value** true

**Dependency** scope: local

**Post-Build Variant Value** false

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**SWS Item** [ECUC\_J1939Tp\_00146]

**Parameter Name** J1939TpRxFcNPduRef

**Parent Container** J1939TpRxFcNPdu

**Type** Reference to Pdu

**SWS Item** [ECUC\_J1939Tp\_00145]

**Parameter Name** J1939TpRxFcNPduId

**Parent Container** J1939TpRxFcNPdu

Please note: This sub container is only required when J1939TpTxProtocolType is

88 of 96 Document ID 425: AUTOSAR\_SWS\_SAEJ1939TransportLayer

This N-PDU represents the TP.CM frame of a J1939 transport protocol session. TP.CM is used both by BAM and CMDT to initialize the connection. For CMDT, it is also used to abort the connection. This N-PDU produces a meta data item of type

**No Included Containers**

**Container** 

**Description**

**Parent** 

<span id="page-88-0"></span>**10.1.13 J1939TpTxCmNPdu**

**SWS Item** [ECUC\_J1939Tp\_00138]

**Name** J1939TpTxCmNPdu

**Container** J1939TpTxChannel

**Configuration Parameters**

**Multiplicity** 1

**Default value** --

**Value Configuration Class**

**Post-Build Variant Value** false

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**SWS Item** [ECUC\_J1939Tp\_00139]

**Parameter Name** J1939TpTxCmNPduRef

**Parent Container** J1939TpTxCmNPdu

CAN\_ID\_32.

**SWS Item** [ECUC\_J1939Tp\_00170]

**Parent Container** J1939TpTxCmNPdu

**Parameter Name** J1939TpTxCmNPduTxConfId

**Description** The N-PDU identifier used for Tx confirmation from CanIf.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

89 of 96 Document ID 425: AUTOSAR\_SWS\_SAEJ1939TransportLayer

**Description** Reference to the Pdu object representing the N-PDU.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

This N-PDU represents the TP.DT frame of a J1939 transport protocol session. TP.DT is used both by BAM and CMDT to transfer the contents of an N-SDU. This

N-PDU produces a meta data item of type CAN\_ID\_32.

**Description** The N-PDU identifier used for Tx confirmation from CanIf.

**Post-build time** X VARIANT-POST-BUILD

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**No Included Containers**

**Container** 

**Description**

**Parent** 

<span id="page-89-0"></span>**10.1.14 J1939TpTxDtNPdu**

**Name** J1939TpTxDtNPdu

**Container** J1939TpTxChannel

**SWS Item** [ECUC\_J1939Tp\_00171]

**Parent Container** J1939TpTxDtNPdu

**Parameter Name** J1939TpTxDtNPduTxConfId

**Configuration Parameters**

**Multiplicity** 1

**Default value** --

**Value Configuration Class**

**Post-Build Variant Value** false

**Range** 0 .. 65535

**SWS Item** [ECUC\_J1939Tp\_00142]

**Type** Reference to Pdu

**Scope / Dependency** scope: local

90 of 96 Document ID 425: AUTOSAR\_SWS\_SAEJ1939TransportLayer

**Link time** --

**Pre-compile time** X All Variants

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Post-build time** --

**Description** Reference to the Pdu object representing the N-PDU.

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**No Included Containers**

<span id="page-90-0"></span>**10.1.15 J1939TpTxPg**

**Configuration Parameters**

**Multiplicity** 1

**Description**

**SWS Item** [ECUC\_J1939Tp\_00143]

**Parameter Name** J1939TpTxDtNPduRef

**Parent Container** J1939TpTxDtNPdu

**Type** Reference to Pdu

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_J1939Tp\_00070]

**SWS Item** [ECUC\_J1939Tp\_00148]

**Parameter Name** J1939TpTxPgDynLength

length.

DirectNPdu is required.

**Parent Container** J1939TpTxPg

**Container Name** J1939TpTxPg

**Parent Container** J1939TpTxChannel

91 of 96 Document ID 425: AUTOSAR\_SWS\_SAEJ1939TransportLayer

This flag is set to TRUE when the N-SDU refers to a PGN with variable

Please note: When this attribute is TRUE, the sub container J1939TpTx

**Description** Parameter group transmitted by the J1939 transport layer.

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

This N-PDU represents the short frame that is used for a dynamic length PGN when it has a length of less that 8 bytes. This N-PDU

This container describes the parameters that are relevant for the transmission of a specific N-SDU. This N-SDU consumes meta data items of type SOURCE\_ADDRESS\_16, TARGET\_ADDRESS\_16, and

Please note: This sub container is only necessary when J1939TpTxPg

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**SWS Item** [ECUC\_J1939Tp\_00150]

**Description** PGN of the referenced N-SDUs.

**Parameter Name** J1939TpTxPgPGN

**Type** EcucIntegerParamDef

**Parent Container** J1939TpTxPg

**Range** 0 .. 262143

**Scope / Dependency** scope: local

**Name Multiplicity Scope / Dependency**

**Multiplicity** 1

**Default value** --

**Value Configuration Class**

**Included Containers**

**Container** 

J1939TpTx-DirectNPdu 0..1

J1939TpTxN-Sdu 1..\*

**Post-Build Variant Value** false

**Type** EcucBooleanParamDef

**Default value** --

**Value** false

**Scope / Dependency** scope: local

**Post-Build Variant** 

**Value Configuration** 

**Class**

92 of 96 Document ID 425: AUTOSAR\_SWS\_SAEJ1939TransportLayer

produces a meta data item of type CAN\_ID\_32.

DynLength is TRUE.

PRIORITY\_8.

This N-PDU represents the short frame that is used for a dynamic length PGN when it has a length of less that 8 bytes. This N-PDU produces a meta data item of type

Please note: This sub container is only necessary when J1939TpTxPgDynLength is

**Pre-compile time** X All Variants

<span id="page-92-0"></span>**10.1.16 J1939TpTxDirectNPdu**

**SWS Item** [ECUC\_J1939Tp\_00140]

**Name** J1939TpTxDirectNPdu

CAN\_ID\_32.

**SWS Item** [ECUC\_J1939Tp\_00169]

**Parent Container** J1939TpTxDirectNPdu

**Parameter Name** J1939TpTxDirectNPduTxConfId

**Description** The N-PDU identifier used for Tx confirmation from CanIf.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** --

**Post-build time** --

TRUE.

**Container** J1939TpTxPg

**Configuration Parameters**

**Multiplicity** 1

**Default value** --

**Value Configuration Class**

**Post-Build Variant Value** false

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Post-Build Variant Value** true

**SWS Item** [ECUC\_J1939Tp\_00141]

**Parameter Name** J1939TpTxDirectNPduRef

**Parent Container** J1939TpTxDirectNPdu

**Type** Reference to Pdu

**Container** 

**Description**

**Parent** 

93 of 96 Document ID 425: AUTOSAR\_SWS\_SAEJ1939TransportLayer

**Description** Reference to the Pdu object representing the N-PDU.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

This container describes the parameters that are relevant for the transmission of a

specific N-SDU. This N-SDU consumes meta data items of type SOURCE\_

ADDRESS\_16, TARGET\_ADDRESS\_16, and PRIORITY\_8.

**Description** The N-SDU identifier used for communication with PduR.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Pre-compile time** X All Variants

**Post-build time** X VARIANT-POST-BUILD

**Value Configuration Class**

**No Included Containers**

**Container** 

**Description**

**Parent** 

<span id="page-93-0"></span>**10.1.17 J1939TpTxNSdu**

**Name** J1939TpTxNSdu

**Container** J1939TpTxPg

**Configuration Parameters**

**Multiplicity** 1

**Default value** --

**Value Configuration Class**

**Post-Build Variant Value** false

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**SWS Item** [ECUC\_J1939Tp\_00147]

**SWS Item** [ECUC\_J1939Tp\_00149]

**Parameter Name** J1939TpTxNSduId

**Parent Container** J1939TpTxNSdu

**Scope / Dependency** scope: local

94 of 96 Document ID 425: AUTOSAR\_SWS\_SAEJ1939TransportLayer

**Link time** --

**Post-build time** --

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**SWS Item** [ECUC\_J1939Tp\_00151]

**Description** Reference to the Pdu object representing the N-SDU.

**Parameter Name** J1939TpTxNSduRef

**Parent Container** J1939TpTxNSdu

**Type** Reference to Pdu

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**No Included Containers**

<span id="page-94-0"></span>**10.2Published Information**

95 of 96 Document ID 425: AUTOSAR\_SWS\_SAEJ1939TransportLayer

For details, refer to the chapter 10.3 "Published Information" in the SWS BSW General [\[15\].](#page-10-2)

<span id="page-95-0"></span>**11 Not applicable requirements**

SRS\_BSW\_00453)

**[SWS\_J1939Tp\_NA]** ⌈These requirements are not applicable to this specification.⌋ (SRS\_J1939\_00005, SRS\_J1939\_00007, SRS\_J1939\_00008, SRS\_J1939\_00009, SRS\_J1939\_00012, SRS\_J1939\_00013, SRS\_J1939\_00014, SRS\_J1939\_00015, SRS\_J1939\_00016, SRS\_J1939\_00017, SRS\_J1939\_00026, SRS\_J1939\_00027, SRS\_J1939\_00028, SRS\_J1939\_00029, SRS\_J1939\_00030, SRS\_J1939\_00031, SRS\_J1939\_00032, SRS\_J1939\_00033, SRS\_J1939\_00034, SRS\_J1939\_00035, SRS\_J1939\_00036, SRS\_J1939\_00037, SRS\_J1939\_00050, SRS\_J1939\_00051, SRS\_J1939\_NA, SRS\_BSW\_00005, SRS\_BSW\_00161, SRS\_BSW\_00162, SRS\_BSW\_00164, SRS\_BSW\_00168, SRS\_BSW\_00170, SRS\_BSW\_00314, SRS\_BSW\_00325, SRS\_BSW\_00341, SRS\_BSW\_00347, SRS\_BSW\_00375, SRS\_BSW\_00377, SRS\_BSW\_00413, SRS\_BSW\_00415, SRS\_BSW\_00416, SRS\_BSW\_00417, SRS\_BSW\_00419, SRS\_BSW\_00423, SRS\_BSW\_00427, SRS\_BSW\_00433, SRS\_BSW\_00437, SRS\_BSW\_00439, SRS\_BSW\_00440, SRS\_BSW\_00447, SRS\_BSW\_00449,

96 of 96 Document ID 425: AUTOSAR\_SWS\_SAEJ1939TransportLayer