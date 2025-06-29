Clarification of metadata provision Extend data length for CAN-FD

Parallel handling of CAN 2.0 and

Clarification of addressing in Upper

Rollout of Runtime errors

Harmonized API functions

CAN-FD clarification Introduction of reliable TxConfirmation

Layers using MetaData

DET Renaming and Extension

 Revised padding behaviour. Clarified relation between

Introduced support for CAN Flexible

CanTpMainFunctionPeriod and

Revised CanTp\_RxIndication()

receive cancellation.

Extended parameter CanTpTc for

 File structure correction FC\_OVFL clarification

Incorporation

Minor corrections

other timers.

prototype.

Data rate

Clarifications

Minor corrections

description

**Document Title** Specification of CAN Transport

**Document Change History**

Layer

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

**Document Identification No** 014

**Document Status** Final

**Part of Standard Release** 4.3.1

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2014-03-31 4.1.3 AUTOSAR

1 of 94 Document ID 014: AUTOSAR\_SWS\_CANTransportLayer - AUTOSAR confidential -

NTFRSLT\_OK/NTFRSLT\_<other>

Handling of unexpected arrival of N-

Removed chapter(s) on change

 Error handling has been improved PostBuild concept has been refined

CanTp does not report production

Harmonization with the new buffer

statically configurable instead a

Corrections and improvement in

Clarifications in relation with buffer

Updated table in Ch.6 for half and

 Added Mixed Addressing Mode CanTp supports Full Duplex Mode

Added possibility to change CanTp

Metamodel structure changed

Change the BlockSize to be

**Document Change History**

Replace

E\_OK/E\_NOT\_OK

Editorial changes

documentation

errors anymore

maximum value

errors description; API services correction;

full duplex support

New buffering concept

Legal disclaimer revised

parameters

concept

handling

PDU table clarification

 Introduction of HDV support Clarifications of buffer handling

**Date Release Changed by Change Description**

Administration

Administration

Administration

Administration

Release Management

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2011-04-15 4.0.2 AUTOSAR

2009-12-18 4.0.1 AUTOSAR

2 of 94 Document ID 014: AUTOSAR\_SWS\_CANTransportLayer - AUTOSAR confidential -

Addition of transmit cancellation

Restriction on mapping of N-Pdu

Small layout adaptations made

Clarification and correction of error

production/development error and

 Addition of SWS\_CanTp\_00166 and SWS\_CanTp\_00167 to avoid blocking situation in case of no buffer provided by upper layer Remove of CanTpRxWftMax of container CanTpTxNSdu

1 parameter added for the call of

Addition of CanTpNSa container in

 Document structure adapted to common Release 2.0 SWS

Det\_ReportError

Template.

Initial Release

Add header files inclusions

configuration chapter Legal disclaimer revised

DataLength check only for too small

feature

extended

DLC (CanTp220)

(SWS\_CanTp\_00248) Document meta information

 "Advice for users" revised "Revision Information" added

management: list of

behavior in case of error

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

Administration

Administration

Administration

2007-12-21 3.0.1 AUTOSAR

2007-07-24 2.1.16 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

2006-11-28 2.1 AUTOSAR

2005-05-31 1.0 AUTOSAR

3 of 94 Document ID 014: AUTOSAR\_SWS\_CANTransportLayer - AUTOSAR confidential -

**Disclaimer**

in writing from the publisher.

work.

4 of 94 Document ID 014: AUTOSAR\_SWS\_CANTransportLayer - AUTOSAR confidential -

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the companies that have contributed to it shall not be liable for any use of the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission

The work has been developed for automotive applications only. It has neither been

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

this work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

<span id="page-7-0"></span>**1 Introduction and functional overview**

functionality, when there is no rate conversion.

to CanTp or PduR.

AUTOSAR Basic Software module CAN Transport Layer (CanTp).

This specification defines the functionality, API and the configuration of the

The PDU Router deploys AUTOSAR COM and DCM I-PDUs onto different communication protocols. The routing through a network system type (e.g. CAN, LIN and FlexRay) depends on the I-PDU identifier. The PDU Router also determines if a transport protocol has to be used or not. Lastly, this module carries out gateway

CAN Interface (CanIf) provides equal mechanisms to access a CAN bus channel regardless of its location (µC internal/external). From the location of CAN controllers (on chip / onboard), it extracts the ECU hardware layout and the number of CAN drivers. Because CanTp only handles transport protocol frames (i.e. SF, FF, CF and FC PDUs), depending on the N-PDU ID, the CAN Interface has to forward an I-PDU

CanTp is the module between the PDU Router and the CAN Interface module (se[e](#page-8-0) [Figure 1](#page-8-0)). The main purpose of the CAN TP module is to segment and reassemble

CAN I-PDUs longer than 8 bytes or longer than 64 bytes in case of CAN FD.

8 of 94 Document ID 014: AUTOSAR\_SWS\_CANTransportLayer - AUTOSAR confidential -

Signals Manager

DCM Diagnostic Communication Manager

I-PDU

9 of 94 Document ID 014: AUTOSAR\_SWS\_CANTransportLayer - AUTOSAR confidential -

ISO 15765 (containing four sections) describes two applicable CAN Transport Layer specifications: ISO 15765-2 for OEM enhanced diagnostics [\[14\]](#page-14-2) and ISO 15765-4 for

It is an AUTOSAR decision to base basic software module specifications on existing standards, thus this AUTOSAR CAN Transport Layer specification is based on the international standard ISO 15765, which is the most used standard in the automotive

Figure 1 : AUTOSAR Communication Stack

Communication Drivers

Communication HW Abstraction

CAN TP

PDU Router

I-PDU

FlexRay Interface CAN Interface LIN Interface

N-PDU

I-PDU

Í-PDU I-PDU I-PDU

FlexRay Driver CAN Driver LIN Low Level Driver

L-PDU L-PDU L-PDU

According to AUTOSAR basic software architecture, CanTp provides services for:

AUTOSAR COM

- Segmentation of data in transmit direction; - Reassembling of data in receive direction;

N-PDU

I-PDU

FlexRay TP

PDU multiplexer

I-PDU

- Detection of errors in segmentation sessions.

- Control of data flow;

- Transmit cancellation - Receive cancellation

domain.

AUTOSAR CP Release 4.3.1

Generic NM

Generic NM Generic NM

<span id="page-8-0"></span>Communi cation

NM Data

NM Module

NM Module NM Module

(incl. LIN TP)

OBD diagnostics [\[16\].](#page-14-3) Concerning the transport layer, ISO 15765-4 (the section of ISO 15765 which also covers the data link layer and physical layer) is in accordance with ISO 15765-2 with some restrictions/additions. In order that there is no incompatibility problem between ISO 15765-2 and ISO 15765-4, differences will be

Although CAN transport protocol is mainly used for vehicle diagnostic systems, it has also been developed to deal with requirements from other CAN based systems

solved by the CAN Transport Layer configuration.

requiring a transport layer protocol.

10 of 94 Document ID 014: AUTOSAR\_SWS\_CANTransportLayer - AUTOSAR confidential -

<span id="page-10-0"></span>**2 Acronyms and abbreviations**

Access Control)

Layer.

*Prefix: Description:*

*Acronym: Description:*

it).

CAN N-SDU Info

Structure

The prefix notation used in this document, is as follows:

I- Relative to AUTOSAR COM **I**nteraction Layer

L- Relative to the CAN Interface module which is equivalent to the **L**ogical Link

N- Relative to the CAN Transport Layer which is equivalent to the OSI **N**etwork

CAN L-SDU This is the SDU of the CAN Interface module. It is similar to CAN N-PDU but

CAN LSduId This is the unique identifier of a SDU within the CAN Interface. It is used for

CAN N-PDU This is the PDU of the CAN Transport Layer. It contains a unique identifier, data

CAN N-SDU This is the SDU of the CAN Transport Layer. In the AUTOSAR architecture, it is

segmentation and reassembly of the related CAN N-SDU. CAN NSduId Unique SDU identifier within the CAN Transport Layer. It is used to reference N-

PDU In layered systems, it refers to a data unit that is specified in the protocol of a

PduInfoType This type refers to a structure used to store basic information to process the

SDU In layered systems, this refers to a set of data that is sent by a user of the

RAM and the corresponding length (in bytes).

remaining semantically unchanged.

layer uses CAN NSduId to refer to a CAN N-SDU Info Structure.

from the CAN Interface module point of view.

referencing L-SDU's routing properties.

a set of data coming from the PDU Router.

SDU's routing properties.

I-PDU This is the PDU of the AUTOSAR COM module.

control information.

(X-1)-SDU).

CAN CF CAN Consecutive Frame N-PDU CAN FC CAN Flow Control N-PDU CAN FF CAN First Frame N-PDU CAN SF CAN Single Frame N-PDU

*Abbreviation: Description:* BS Block Size

Can CAN Driver module

All acronyms and abbreviations, which are specific to the CAN Transport Layer and are therefore not contained in the AUTOSAR glossary, are described in the following:

Control (the upper part of the Data Link Layer – the lower part is called Media

Consequently, in order to interact with the CAN Interface through its API, an upper layer uses CAN LSduId to refer to a CAN L-SDU Info Structure.

length and data (protocol control information plus the whole N-SDU or a part of

This is a CAN Transport Layer internal constant structure that contains specific

Consequently, to interact with the CAN Transport Layer via its API, an upper

given layer. This contains user data of that layer (SDU) plus possible protocol

Furthermore, the PDU of layer X is the SDU of its lower layer X-1 (i.e. (X)-PDU =

transmission\reception of a PDU (or a SDU), namely a pointer to its payload in

services of a given layer, and is transmitted to a peer service user, whilst

CAN Transport Layer information to process transmission, reception,

11 of 94 Document ID 014: AUTOSAR\_SWS\_CANTransportLayer - AUTOSAR confidential -

*Abbreviation: Description:* CanIf CAN Interface CanTp CAN Transport Layer CanTrcv CAN Transceiver module

CF See "CAN CF"

FC See "CAN FC" FF See "CAN FF"

Com AUTOSAR COM module

DEM Diagnostic Event Manager DET Default Error Tracer

FIM Function Inhibition Manager

ISO 15765-2).

ISO 15765-2).

N\_Data Data information of the transport layer

OBD On-Board Diagnostic PDU Protocol Data Unit PduR PDU Router SDU Service Data Unit FS Flow Status

CAN FD CAN flexible data rate CAN\_DL CAN frame data length

*Definitions: Description:*

Default Error Tracer

Diagnostic Event Manager

Extended addressing format

TX\_DL Transmit data link layer data length RX\_DL Received data link layer data length SF\_DL SingleFrame data length in bytes

specific needs.

bytes of the CAN frame data field.

project.

Dcm Diagnostic Communication Manager module

N\_AI Network Address Information (see ISO 15765-2).

N\_PCI Protocol Control Information of the transport layer N\_SA Network Source Address (see ISO 15765-2).

N\_TAtype Network Target Address type (see ISO 15765-2).

DLC Data Length Code (part of CAN PDU that describes the SDU length)

Mtype Message Type (possible value: diagnostics, remote diagnostics)

N\_Ar Time for transmission of the CAN frame (any N-PDU) on the receiver side (see

N\_As Time for transmission of the CAN frame (any N-PDU) on the sender side (see

N\_Br Time until transmission of the next flow control N-PDU (see ISO 15765-2). N\_Bs Time until reception of the next flow control N-PDU (see ISO 15765-2). N\_Cr Time until reception of the next consecutive frame N-PDU (see ISO 15765-2). N\_Cs Time until transmission of the next consecutive frame N-PDU (see ISO 15765-2).

N\_TA Network Target Address (see ISO 15765-2). It might already contain the

The following table contains some of the concepts, which are useful in this work:

The Default Error Tracer is merely a support to SW development and integration

functionality can be chosen and implemented by the developer according to his

A unique CAN identifier is assigned to each combination of N\_SA and Mtype. A unique address is filed to each combination of N\_TA and N\_TAtype in the first data byte of the CAN frame data field. N\_PCI and N\_Data are filed in the remaining

The Diagnostic Event Manager is a standard AUTOSAR module which is available in the production code and whose functionality is specified in the AUTOSAR

and is not contained in the production code. The API is defined, but the

N\_TAtype(physical/function) in case of ExtendedAddressing.

12 of 94 Document ID 014: AUTOSAR\_SWS\_CANTransportLayer - AUTOSAR confidential -

*Definitions: Description:*

Function Inhibition Manager

Functional addressing

Mixed addressing format

Multiple connection

Normal addressing format

Physical addressing

Single connection

Connection channel

any one time.

part of the DEM.

communication.

communication).

at a time.

"CommunicationControl"

communication sessions at a time.

N\_TAtype and Mtype. N\_PCI and

place (1 to 1 communication).

"InputOutputControlByIdentifier"

session at a time.

SDU.

N\_Data are filed in the CAN frame data field.

communication model) has the value *physical*.

will be supported for all types of network layer messages.

13 of 94 Document ID 014: AUTOSAR\_SWS\_CANTransportLayer - AUTOSAR confidential -

by this connection will be unavailable for other connections. Connection A transport protocol session, either is a transmission or a reception session on a N-

Full-duplex Point-to-point communication between two nodes is possible in both directions at

communication model) has the value *functional*.

The Function Inhibition Manager (FIM) stands for the evaluation and assignment of events to the required actions for Software Components (e.g. inhibition of specific "monitoring functions"). The DEM informs and updates the Function Inhibition Manager (FIM) upon changes of the event status in order to stop or release functional entities according to assigned dependencies. An interface to the functional entities is defined and supported by the Mode Manager. The FIM is not

In the transport layer, functional addressing refers to N-SDU, of which parameter N\_TAtype (which is an extension to the N\_TA parameter [\[14\]](#page-14-2) used to encode the

This means the N-SDU is used in 1 to n communications. Thus with the CAN protocol, functional addressing will only be supported for Single Frame

In terms of application, functional addressing is used by the external (or internal) tester if it does not know the physical address of an ECU that should respond to a service request or if the functionality of the ECU is implemented as a distributed server over several ECUs. When functional addressing is used, the communication is a communication broadcast from the external tester to one or more ECUs (1 to n

Use cases are (for example) broadcasting messages, such as "ECUReset" or

OBD communication will always be performed as part of functional addressing.

N\_TAtype. N\_AE is placed in the first data byte of the CAN frame data field. N\_PCI

A unique CAN identifier is assigned to each combination of N\_SA, N\_TA,

and N\_Data are placed in the remaining bytes of the CAN frame data field.

A unique CAN identifier is assigned to each combination of N\_SA, N\_TA,

In the transport layer, physical addressing refers to N-SDU, of which parameter N\_TAtype (which is an extension of the N\_TA parameter [\[14\]](#page-14-2) used to encode the

This means the N-SDU is used in 1 to 1 communication, thus physical addressing

In terms of application, physical addressing is used by the external (or internal) tester if it knows the physical address of an ECU that should respond to a service request. When physical addressing is used, a point to point communication takes

Use cases are (for example) messages, such as "ReadDataByIdentifier" or

The CAN Transport Layer will only manage one transport protocol communication

The CAN Transport Layer is handling resources used by multiple connections in order to save RAM. When a connection becames active, the channel that is used

The CAN Transport Layer should manage several transport protocol

Half-duplex Point-to-point communication between two nodes is only possible in one direction

<span id="page-13-0"></span>**3 Related documentation**

[1] List of Basic Software Modules,

AUTOSAR\_TR\_BSWModuleList.pdf

AUTOSAR\_SRS\_BSWGeneral.pdf

AUTOSAR\_TPS\_ECUConfiguration.pdf

[4] Specification of ECU Configuration,

AUTOSAR\_TR\_Glossary.pdf

AUTOSAR\_SRS\_CAN.pdf

<span id="page-13-3"></span>[7] Specification of CAN Interface

<span id="page-13-2"></span>[10] Specification of PDU Router

AUTOSAR\_SWS\_CANInterface.pdf

[8] API Specification of Default Error Tracer

AUTOSAR\_SWS\_PDURouter.pdf

AUTOSAR\_SWS\_DefaultErrorTracer.pdf

AUTOSAR\_SWS\_FunctionInhibitionManager.pdf

[9] Specification of Function Inhibition Manager

[6] Requirements on CAN

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

[3] General Requirements on Basic Software Modules,

[2] Layered Software Architecture,

<span id="page-13-1"></span>**3.1 Input documents** 

[5] Glossary

14 of 94 Document ID 014: AUTOSAR\_SWS\_CANTransportLayer - AUTOSAR confidential -

[11] Specification of Diagnostic Event Manager

[12] Basic Software Module Description Template,

AUTOSAR\_SWS\_BSWGeneral.pdf

<span id="page-14-0"></span>**3.2 Related standards and norms**

layer services

related systems

<span id="page-14-1"></span>**3.3 Related specification**

<span id="page-14-4"></span>[13] General Specification of Basic Software Modules

AUTOSAR\_SWS\_DiagnosticEventManager.pdf

AUTOSAR\_TPS\_BSWModuleDescriptionTemplate.pdf

*—* Part 1: Data link layer and physical signalling

BSW General), which is also valid for CAN Transport Layer.

required specification for CAN Transport Layer.

<span id="page-14-2"></span>[14] ISO 15765-2 (2016-04-01), Road vehicles *—* Diagnostic communication over

[15] ISO 15765-3 (2004-10-06), Road vehicles *—* Diagnostics on Controller Area

<span id="page-14-3"></span>[16] ISO 15765-4 (2016-04-01), Road vehicles *—* Diagnostic communication over

[17] ISO 11898-1 (2015-12-15), Road vehicles *—* Controller area network (CAN)

AUTOSAR provides a General Specification on Basic Software modules [\[13\]](#page-14-4) (SWS

Thus, the specification SWS BSW General shall be considered as additional and

Controller Area Network (DoCAN) *—* Part 4: Requirements for emissions-

Networks (CAN) *—* Part3: Implementation of diagnostic services

Controller Area Networks (DoCAN) *—* Part 2: Transport protocol and network

15 of 94 Document ID 014: AUTOSAR\_SWS\_CANTransportLayer - AUTOSAR confidential -

<span id="page-15-0"></span>**4 Constraints and assumptions**

covers CAN transport protocol specifics.

Layer and a single upper PDU Router module.

<span id="page-15-2"></span>**4.2 Applicability in automotive domain**

communication system is connected to the appropriate ECU.

The AUTOSAR architecture defines communication system specific transport layers (CanTp, LinTp including LinIf, FlexRayTp). Thus the CAN Transport Layer only

The CAN Transport Layer has an interface to a single underlying CAN Interface

According to the AUTOSAR release plan, this CAN Transport Layer specification has

This CAN Transport Layer implementation supports half and full-duplex communication; support for full-duplex communication is configurable on channel

The CAN Transport Layer can be used for all domains whenever the CAN

- CAN Transport Layer runs only in an event triggered mode

<span id="page-15-1"></span>**4.1 Limitations**

the following restriction:

base (see Chapter 10).

16 of 94 Document ID 014: AUTOSAR\_SWS\_CANTransportLayer - AUTOSAR confidential -

<span id="page-16-0"></span>**5 Dependencies on other modules**

<span id="page-16-1"></span>**5.1 AUTOSAR architecture basic concepts**

simultaneously (i.e. multiple segmentation sessions in parallel).

<span id="page-16-2"></span>**5.1.1 CAN Transport Layer connection(s)** 

reserved for each simultaneous access.

<span id="page-16-3"></span>**5.1.2 CAN Transport Layer interactions**

or other attributes that are useful for implementation.

addressing format, and so on).

statically defined.

modules.

This section sets out relations between the CanTp and other AUTOSAR basic software modules. It contains short descriptions of some AUTOSAR basic concepts, configuration information and services, which are required by the CanTp from other

In the AUTOSAR architecture final release, transport protocol facilities will be used to transport both diagnostic (e.g. OBD and UDS protocols) and AUTOSAR COM I-PDUs. Therefore, the CanTp module is able to deal with multiple connections

The maximum number of simultaneous connections is statically configured. This configuration has an important impact on complexity and resource consumption (CPU, ROM and RAM) of the code generated, because resources (e.g. Rx and Tx state machines, variables used to work on N-PCI data and so on) have to be

To allow the user to choose which I-PDUs could be received (or sent) simultaneously, each N-SDU identifier will be internally routed through a configured CanTp "connection channel". Since a "connection channel" is not accessible externally, all necessary information (see chapter [10.2\)](#page-74-0) to transfer an N-SDU will be linked to the N-SDU identifier (e.g. "connection channel" number, timeouts,

Depending on the Meta Data configuration, an N-SDU acts either as a specific connection with defined N\_AI, or as a generic connection, where the N\_TA, N\_SA, and N\_AE vary at runtime, while N\_TAtype, MType, and the addressing format are

The figure below shows the interactions between CanTp, PduR and CanIf modules.

The CanTp's upper interface offers the PduR module global access, to transmit and receive data. This access is achieved by CAN N-SDU identifier (CAN NSduId). CAN NSduId refers to a constant data structure which consists of attributes describing CAN N-SDU. Each CAN N-SDU specific data structure may contain attributes such as: type of N-SDU (Tx or Rx), its addressing format, L-SDU identifier of this message

17 of 94 Document ID 014: AUTOSAR\_SWS\_CANTransportLayer - AUTOSAR confidential -

CanTp

**N-PDU**

**N-SDU**

PduR

CanIf

**L-SDU**

18 of 94 Document ID 014: AUTOSAR\_SWS\_CANTransportLayer - AUTOSAR confidential -

**Figure 2: CAN Transport Layer interactions**

**N-PDU N-PCI**

The AUTOSAR communication stack supports both polling and event triggering mode. Therefore, each communication layer can receive information from its lower

In the case of the CAN Transport Layer, only the event triggering mode is supported.

To optimize the communication stack, AUTOSAR limits the CAN Transport Layer buffering capacity. Therefore, the CanTp copies N-SDU payload directly from the upper layer (DCM, COM or PDU Router – in the case of 1:1 TP routing) to the CAN driver and vice-versa. Thus to guarantee data consistency, the upper layer will

- At transmission time, the N-SDU data payload will remain unchanged, from

- At reception time, the N-SDU data access will be locked, from start of

At runtime the CAN Transport module must have all information required to manage transport connection. Therefore, the following properties should be statically

layer and propagate information to its upper layer by different mechanisms.

CanTp

**N-SDU**

PduR

CanIf

**L-SDU**

**N-PDU**

**N-PCI**

transmit request until transmit confirmation has been received

reception until the reception indication has been received.

 Communication direction of each CAN N-SDU (Tx or Rx) Communication type on each channel – half or full-duplex

<span id="page-17-0"></span>**5.1.3 Processing mode**

<span id="page-17-1"></span>**5.1.4 Data consistency**

observe the following rules:

<span id="page-17-2"></span>**5.1.5 Static configuration**

Number of CAN N-SDU

Unique identifier of each CAN N-SDU

configured:

 Addressing format of each connection (normal, extended, mixed 11bit, normal fixed, or mixed 29 bit) and, depending on the addressing format, additionally:

The static addressing information may be omitted for generic connections that

 Addressing format of each connection (normal, extended or mixed) and, in the case of extended addressing format, the N\_TA value or in case of mixed

 Associated CAN L-SDU identifier of each CAN N-SDU identifier and if necessary (multiple frame segmentation session) the CAN L-SDU identifier

The configuration of the CAN Transport Layer can be performed during compilation

The CAN Transport Layer uses callback functions of the PDU Router to copy transmit data and to confirm transmission, to initiate reception, copy received data

For more information about these functions, refer to the PDU Router module

The CAN Transport Layer uses the following services of the CAN Interface to

For more information about this function, refer to the CAN Interface module

 Normal: none Extended: N\_TA Mixed 11 bit: N\_AE

use N-SDUs with MetaData.

or post-build (See chapter [10\)](#page-73-0).

<span id="page-18-0"></span>**5.1.6 PDU Router services**

specification [\[10\].](#page-13-2)

and to indicate reception of a message:

 *PduR\_CanTpRxIndication PduR\_CanTpStartOfReception PduR\_CanTpCopyRxData PduR\_CanTpCopyTxData PduR\_CanTpTxConfirmation*

<span id="page-18-1"></span>**5.1.7 CAN Interface services**

transmit CAN N-PDUs:

specification [\[7\].](#page-13-3)

<span id="page-18-2"></span>**5.2 File structure**

*CanIf\_Transmit*

addressing format the N\_AE value.

used to transmit the CAN FC N-PDU Classic CAN frames and CAN FD frames

Normal fixed: N\_TA, N\_SA

Mixed 29 bit: N\_TA, N\_SA, N\_AE

19 of 94 Document ID 014: AUTOSAR\_SWS\_CANTransportLayer - AUTOSAR confidential -

<span id="page-19-0"></span>**5.2.1 Code file structure**

<span id="page-19-1"></span>**5.2.2 Header file structure**

source code.

shown in Figure 3.

includes

ComStack\_Types.h and Det.h.⌋ ( )

includes

includes

CanTp\_Cfg.h

CanTp.c

SchM\_CanTp.h MemMap.h

code, source code (generated or not) and even mixed.

For details refer to the chapter 5.1.6 "Code file structure" in *SWS\_BSWGeneral.*

AUTOSAR specifies that an ECU can be created from modules provided as object

The decision to provide a module as object code or source code is based on a compromise between IP protection, test coverage, code efficiency and configurability at system generation time. Thus depending on the configurability requirements of the OEM, suppliers may deliver the CanTp module as object code, generated code or

The header file structure defined in this section allows the separation of platform, compiler and implementation specific definitions and declarations from general

CanTp.h

includes

Det.h

**[SWS\_CanTp\_00156]** ⌈The CanTp module shall implement the file structure as

includes

definitions, as well as the separation of source code and configuration.

CanTp\_Cbk.h

includes

includes

20 of 94 Document ID 014: AUTOSAR\_SWS\_CANTransportLayer - AUTOSAR confidential -

**Figure 3: File Structure**

**[SWS\_CanTp\_00264]** ⌈The file structure of the CanTp module shall include

⌋ (SRS\_BSW\_00412, SRS\_BSW\_00346, SRS\_BSW\_00158, SRS\_BSW\_00301)

AUTOSAR CP Release 4.3.1

ComStack\_Types.h

includes

Std\_Types.h

**[SWS\_CanTp\_00001]** ⌈CanTp\_Cfg.h shall define constant and customizable data for module configuration at pre-compile time. ⌋ (SRS\_BSW\_00345, SRS\_BSW\_00381,

**[SWS\_CanTp\_00267]** ⌈Version number macros can be used for checking and reading out the software version of a software module, during compile-time and run-

For details refer to the chapters 7.1.4, 7.1.8, 7.1.9 in *SWS\_BSWGeneral.*

**[SWS\_CanTp\_00221]** ⌈CanTp.c shall include CanTp\_Cfg.h. ⌋ ( )

SRS\_BSW\_00158)

<span id="page-20-0"></span>**5.2.3 Version check**

<span id="page-20-1"></span>**5.2.4 Design Rules**

time. ⌋ ( )

21 of 94 Document ID 014: AUTOSAR\_SWS\_CANTransportLayer - AUTOSAR confidential -

SWS\_CanTp\_00208

SWS\_CanTp\_00001, SWS\_CanTp\_00156

SWS\_CanTp\_00146

SWS\_CanTp\_00147

SWS\_CanTp\_00156

SWS\_CanTp\_00010

SWS\_CanTp\_00008

SWS\_CanTp\_00001

SWS\_CanTp\_00156

SWS\_CanTp\_00002

SWS\_CanTp\_00208

SWS\_CanTp\_00164

SWS\_CanTp\_00001

SWS\_CanTp\_00161

SWS\_CanTp\_00156

<span id="page-21-0"></span>**6 Requirements traceability**

function

SRS\_BSW\_00101 The Basic Software Module shall be

SRS\_BSW\_00158 All modules of the AUTOSAR Basic

SRS\_BSW\_00159 All modules of the AUTOSAR Basic

plausibility checks

necessary information

configuration

SRS\_BSW\_00167 All AUTOSAR Basic Software

SRS\_BSW\_00301 All AUTOSAR Basic Software

status

SRS\_BSW\_00336 Basic SW module shall be able to shutdown

SRS\_BSW\_00345 BSW Modules shall support pre-

SRS\_BSW\_00346 All AUTOSAR Basic Software

header

SRS\_BSW\_00339 Reporting of production relevant error

compile configuration

set of module files

SRS\_BSW\_00353 All integer type definitions of target

SRS\_BSW\_00358 The return type of init() functions

convention

SRS\_BSW\_00412 References to c-configuration

separate h-file

SRS\_BSW\_00373 The main processing function of each

SRS\_BSW\_00381 The pre-compile time parameters shall be placed into a separate configuration header file

SRS\_BSW\_00406 A static status variable denoting if a

able to initialize variables and hardware in a separate initialization

Software shall strictly separate configuration from implementation

Software shall support a tool based

Modules shall provide configuration rules and constraints to enable

Modules shall provide at least a basic

and compiler specific scope shall be placed and organized in a single type

implemented by AUTOSAR Basic Software Modules shall be void

AUTOSAR Basic Software Module shall be named according the defined

BSW module is initialized shall be initialized with value 0 before any APIs

parameters shall be placed into a

of the BSW module is called

Modules shall only import the

**Requirement Description Satisfied by**

22 of 94 Document ID 014: AUTOSAR\_SWS\_CANTransportLayer - AUTOSAR confidential -

SWS\_CanTp\_00208

SWS\_CanTp\_00164

SWS\_CanTp\_00033, SWS\_CanTp\_00350

SWS\_CanTp\_00096, SWS\_CanTp\_00120, SWS\_CanTp\_00121, SWS\_CanTp\_00122, SWS\_CanTp\_00123, SWS\_CanTp\_00124

SWS\_CanTp\_00035

SWS\_CanTp\_00035

SWS\_CanTp\_00035, SWS\_CanTp\_00231, SWS\_CanTp\_00232

SWS\_CanTp\_00116, SWS\_CanTp\_00344, SWS\_CanTp\_00345, SWS\_CanTp\_00346, SWS\_CanTp\_00348, SWS\_CanTp\_00351

SWS\_CanTp\_00231, SWS\_CanTp\_00232

SWS\_CanTp\_00030, SWS\_CanTp\_00170

SWS\_CanTp\_00031

SWS\_CanTp\_00035

SWS\_CanTp\_00086

SWS\_CanTp\_00057, SWS\_CanTp\_00290

SWS\_CanTp\_00057, SWS\_CanTp\_00290

SRS\_BSW\_00414 Init functions shall have a pointer to a

SRS\_Can\_01065 The AUTOSAR CAN Transport Layer

SRS\_Can\_01066 The AUTOSAR CAN Transport Layer

15765-4 specifications

parameter

SRS\_BSW\_00424 BSW module main processing

a wait state

SRS\_Can\_01068 The CAN Transport Layer shall

SRS\_Can\_01071 The CAN Transport Layer shall

SRS\_Can\_01073 The CAN Transport Layer shall be

bytes of PDU

SRS\_Can\_01074 The Transport connection properties

SRS\_Can\_01075 The CAN Transport Layer shall

SRS\_Can\_01076 The CAN Transport Layer services

initializing the module

SRS\_Can\_01078 The AUTOSAR CAN Transport Layer

addressing formats

module notifications

SRS\_Can\_01079 The CAN Transport Layer shall be

SRS\_Can\_01117 The CAN Transport Layer shall

TP channels

SRS\_Can\_01149 The CAN Transport Layer shall

TP channels

shall be statically configured

shall not be operational before

shall support the ISO 15765-2

compliant with the CAN Interface

SRS\_Can\_01082 Error handling SWS\_CanTp\_00057 SRS\_Can\_01086 Data padding value of unused bytes SWS\_CanTp\_00059

support half-duplex communication for

support full-duplex communication for

SRS\_Can\_01163 The AUTOSAR CAN Transport Layer SWS\_CanTp\_00354

SRS\_Can\_01069 CAN address information and N-SDU identifier mapping

identifier.

configuration structure as single

functions shall not be allowed to enter

shall be based on ISO 15765-2 and

shall be statically configurable to support either single or multiple connections in an optimizing way

identify each N-SDU with a unique

identify each N-PDU (also called L-SDU) with a unique identifier

statically configured to pad unused

implement an interface for initialization

23 of 94 Document ID 014: AUTOSAR\_SWS\_CANTransportLayer - AUTOSAR confidential -

shall support classic CAN and CAN FD communication as specified by

ISO 15765-2

24 of 94 Document ID 014: AUTOSAR\_SWS\_CANTransportLayer - AUTOSAR confidential -

<span id="page-24-0"></span>**7 Functional specification**

behavior of the CAN Transport Layer.

single CAN frame.

(SRS\_Can\_01065)

categories:

ISO 15765-2 specification [\[14\].](#page-14-2)

chapter [10, Configuration specification,](#page-73-0) for details.

<span id="page-24-1"></span>**7.1 Services provided to upper layer**

 Initialization and shutdown Communication services

<span id="page-24-2"></span>**7.1.1 Initialization and shutdown**

CANTP\_OFF and CANTP\_ON. ⌋ ( )

[\[16\]\)](#page-14-3).

This section provides a description of the CAN Transport Layer functionality. It explains the services provided to the upper and lower layers and the internal

The CanTp module offers services for segmentation, transmission with flow control, and reassembly of messages. Its main purpose is to transmit and receive messages that may or may not fit into a single CAN frame. Messages that do not fit into a single CAN frame are segmented into multiple parts, such that each can be transmitted in a

While reading this document, it is necessary to bear in mind, that this module will follow the recommendations ISO 15765-2 (OEM enhanced diagnostics [\[14\]\)](#page-14-2) and should be able to fulfill ISO 15765-4 (Requirements for emissions-related systems

**[SWS\_CanTp\_00033]** ⌈If a recommendation of ISO 15765-2 is not explicitly excluded in the SWS, the CanTp module shall follow this recommendation. ⌋

For further descriptions of SF, FF, CF and FC frames, network layer timing parameters, and further functionalities of CAN Transport Layer please refer to the

ISO 15765-4 is a particular case of ISO-15765-2. Therefore, the CAN Transport Layer will be configurable in order to be able to adapt the module to all ISO 15765-4 use cases (e.g. specific timing, padding configuration, addressing mode). See

The service interface of the CanTp module can be divided into the following main

The following paragraphs describe the functionality of each services category.

25 of 94 Document ID 014: AUTOSAR\_SWS\_CANTransportLayer - AUTOSAR confidential -

**[SWS\_CanTp\_00027]** ⌈The CanTp module shall have two internal states,

**[SWS\_CanTp\_00253]** ⌈The CANTP\_OFF and CANTP\_ON states shall be available for

<span id="page-25-0"></span>**[SWS\_CanTp\_00168]** ⌈The CanTp module shall be in the CANTP\_OFF state after

**[SWS\_CanTp\_00169]** ⌈In the state CANTP\_OFF, the CanTp shall allow an update

<span id="page-25-1"></span>**[SWS\_CanTp\_00170]** ⌈The CanTp module shall change to the internal state CANTP\_ON when the CanTp has been successfully initialized with CanTp\_Init().⌋

**[SWS\_CanTp\_00238]** ⌈The CanTp module shall perform segmentation and

<span id="page-25-2"></span>**[SWS\_CanTp\_00030]** ⌈The function CanTp\_Init shall initialize all global variables of the module and sets all transport protocol connections in a sub-state of CANTP\_ON, in which neither segmented transmission nor segmented reception are in progress (Rx thread in state CANTP\_RX\_WAIT and Tx thread in state

**[SWS\_CanTp\_00031]** ⌈If development error detection for the CanTp module is enabled the CanTp module shall raise an error (CANTP\_E\_UNINIT) when the PDU Router or CAN Interface tries to use any function (except CanTp\_GetVersionInfo)

**[SWS\_CanTp\_00111]** ⌈If called when the CanTp module is in the global state CANTP\_ON, the function CanTp\_Init shall return the module to state Idle (state =

**[SWS\_CanTp\_00273]** ⌈The CanTp module shall loose all current connections if CanTp\_Init is called when CanTp module is in the global state CANTP\_ON. ⌋ ( )

**[SWS\_CanTp\_00010]** ⌈The function CanTp\_Shutdown shall stop the CanTp

reassembly tasks only when the CanTp is in the CANTP\_ON state. ⌋ ( )

before the function CanTp\_Init has been called. ⌋ (SRS\_Can\_01076)

CANTP\_ON, but neither transmission nor reception are in progress). ⌋ ( )

The following figure summarizes all of the above requirements:

debugging (chapter 7.7 details implementation of debugging concept). ⌋ ( )

power up. ⌋ ( )

(SRS\_Can\_01075)

of the postbuild configuration. ⌋ ( )

CANTP\_TX\_WAIT). ⌋ (SRS\_Can\_01075)

module properly. ⌋ (SRS\_BSW\_00336)

26 of 94 Document ID 014: AUTOSAR\_SWS\_CANTransportLayer - AUTOSAR confidential -

**stm CanTp Life Cycle**

[Rx Connection Channel]

[Tx Connection Channel]

Init

Init

<span id="page-26-3"></span><span id="page-26-2"></span><span id="page-26-0"></span>**7.1.2 Transmit request**

<span id="page-26-1"></span>**7.1.3 Transmit cancellation**

diagnostic protocol with higher priority.

format and so on).

not). ⌋ ( )

progress.

[Other Connection Channel]

27 of 94 Document ID 014: AUTOSAR\_SWS\_CANTransportLayer - AUTOSAR confidential -

The transmit cancellation feature allows the upper layer to cancel a transmission in

**Use case:** Cancel a diagnostic transmission due to the reception of another

**CANTP\_ON**

CanTp\_Shutdown()

Receive N-PDU

[no more N-PDU expected]

Transmit N-SDU [no more N-SDU to transmit]

**Figure 4: CAN Transport Layer life cycle**

The transmit operation, CanTp\_Transmit(), will allow upper layers to ask for data transfer using CAN transport protocol facilities (segmentation, extended addressing

**[SWS\_CanTp\_00176]** ⌈The function CanTp\_Transmit() shall be asynchronous. ⌋ ( )

**[SWS\_CanTp\_00177]**⌈After the transmit request was accepted, the CanTp module shall notify its upper layer if the N-SDU transfer is fully processed (successfully or

**CANTP\_OFF**

CanTp\_Init ( ) [with error]

CanTp\_Init ( ) [without error]

PowerUp

- Based on the same substates: CANTP\_Xx\_WAIT and CANTP\_Xx\_PROCESSING,

- Based on the same transitions: Receive/transmit and no more N-PDU.

**CANTP\_RX\_WAIT CANTP\_RX\_PROCESSING**

CanTp\_Shutdown ( )

PowerDown

PowerDown

**CANTP\_TX\_WAIT CANTP\_TX\_PROCESSING**

AUTOSAR CP Release 4.3.1

CanTp\_Init ( )

**[SWS\_CanTp\_00242]** ⌈This feature shall be (de)activated by static configuration

**[SWS\_CanTp\_00243]** ⌈After the call of the service CanTp\_CancelTransmit(), the

Note that if a transfer is in progress, that will generate a time-out error on the receiver

According to the AUTOSAR specification of the communication stack, the CAN Transport Layer provides the following two callback functions to the Can interface:

The CanIf module shall call the transmit confirmation function to notify the CAN Transport Layer that a CAN frame transmission, requested by the CanTp, has been performed successfully or not. The L-PDU identifier is associated with the call in

**[SWS\_CanTp\_00075]** ⌈When the transmit confirmation is not received after a maximum time (equal to N\_As), the CanTp module shall abort the corresponding session. The N-PDU remains unavailable to other concurrent sessions until the

**[SWS\_CanTp\_00076]** ⌈For confirmation calls, the CanTp module shall provide the

**[SWS\_CanTp\_00355]** ⌈ CanTp shall abort the corrensponding session, when

CanTp\_TxConfirmation() is called with the result E\_NOT\_OK.⌋ ()

**Note:** The Api PduR\_CanTpTxConfirmation() shall be called after a transmit

cancellation with value E\_NOT\_OK.(see also **[SWS\\_CanTp\\_00255](#page-55-1)**)

**[SWS\_CanTp\_00274]** ⌈Transmit Cancellation is triggered by the call of

(parameter CanTpTc). ⌋ ( )

CanTp\_CancelTransmit().⌋ ( )

<span id="page-27-1"></span>**7.2.1 Transmit confirmation**

side.

transfer on this connection shall be aborted. ⌋ ( )

<span id="page-27-0"></span>**7.2 Services provided to the lower layer**

order to identify the corresponding transmission.

TxConfirmation is received, successful or not.⌋ ( )

function CanTp\_TxConfirmation().⌋ ( )

<span id="page-27-2"></span>**7.2.2 Reception indication**

received.

CanTp\_TxConfirmation() and CanTp\_RxIndication().

28 of 94 Document ID 014: AUTOSAR\_SWS\_CANTransportLayer - AUTOSAR confidential -

The CanIf module shall call the reception indication function to notify the CanTp module that a new CAN N-PDU frame (i.e. a transport protocol frame) has been

The reception indication can be performed in ISR context according to CanIf

**[SWS\_CanTp\_00078]** ⌈For reception indication, the CanTp module shall provide

The internal operation of the CAN Transport Layer provides basic mechanisms in order to perform the main purpose of this module, which is to transfer messages in a

The entire behavior of the CAN Transport Layer will be event triggered, so that CanTp can processes transfer of N-SDU (respectively L-SDU) coming from the PDU

**[SWS\_CanTp\_00079]** ⌈When receiving an SF or an FF N-PDU, the CanTp module shall notify the upper layer (PDU Router) about this reception using the

**[SWS\_CanTp\_00329]** ⌈CanTp shall provide the content of the FF/SF to PduR using

**[SWS\_CanTp\_00350]** ⌈ The received data link layer data length (RX\_DL) shall be derived from the first received payload length of the CAN frame/PDU (CAN\_DL) as

For CAN\_DL values less than or equal to eight bytes the RX\_DL value shall

For CAN\_DL values greater than eight bytes the RX\_DL value equals the

Note: The upper layer will reserve and lock a buffer for reception of the N-SDU.

the parameter TpSduInfoPtr of PduR\_CanTpStartOfReception(). ⌋ ()

configuration.

CanTp\_RxIndication().⌋ ( )

single CAN frame or in multiple CAN frames.

Router (respectively CAN Interface) directly.

PduR\_CanTpStartOfReception function. ⌋ ( )

CAN\_DL value.⌋ (SRS\_Can\_01065)

<span id="page-28-0"></span>**7.3 Internal behavior**

<span id="page-28-1"></span>**7.3.1 N-SDU Reception**

follows:

be eight.

Note: ISO frame overview table:

29 of 94 Document ID 014: AUTOSAR\_SWS\_CANTransportLayer - AUTOSAR confidential -

30 of 94 Document ID 014: AUTOSAR\_SWS\_CANTransportLayer - AUTOSAR confidential -

Normal fixed, Mixed 29 bit: N\_SA (saved N\_TA), N\_TA (saved N\_SA) ⌋ ()

**[SWS\_CanTp\_00332]** ⌈ When calling CanIf\_Transmit() for an FC on a generic connection (N-PDU with MetaData), the CanTp module shall provide the stored addressing information via the MetaData of the N-PDU. The addressing information

**Figure 5: Summary of N\_PCI bytes**

**[SWS\_CanTp\_00330]** ⌈ When CanTp\_RxIndication is called for a SF or FF N-PDU with MetaData (indicating a generic connection), the CanTp module shall store the addressing information contained in the MetaData of the PDU and use this information for the initiation of the connection to the upper layer, for transmission of FC N-PDUs and for identification of CF N-PDUs. The addressing information in the

**[SWS\_CanTp\_00331]** ⌈ When calling PduR\_CanTpStartOfReception() for a generic connection (N-SDU with MetaData), the CanTp module shall forward the extracted addressing information via the MetaData of the N-SDU. The addressing

MetaData depends on the addressing format: Normal, Extended, Mixed 11 bit: none

 Normal: none Extended: N\_TA Mixed 11 bit: N\_AE

Normal fixed: N\_SA, N\_TA

Mixed 29 bit: N\_SA, N\_TA, N\_AE⌋ ()

in the MetaData depends on the addressing format: Normal, Extended, Mixed 11 bit: none

Normal fixed, Mixed 29 bit: N\_SA, N\_TA⌋ ()

information in the MetaData depends on the addressing format:

**[SWS\_CanTp\_00333]** ⌈ When CanTp\_RxIndication is called for a CF on a generic connection (N-PDU with MetaData), the CanTp module shall check the addressing information contained in the MetaData of the N-PDU against the stored values from

**[SWS\_CanTp\_00166]** ⌈At the reception of a FF or last CF of a block, the CanTp module shall start a time-out N\_Br before calling PduR\_CanTpStartOfReception

**[SWS\_CanTp\_00080]** ⌈The available Rx buffer size is reported to the CanTp in the output pointer parameter of the PduR\_CanTpStartOfReception() service. The

Note: If the upper layer cannot make a buffer available because of an error (e.g. in the gateway case it may indicate that the transport session to the destination network has been broken) or a resource limitation (e.g. N-SDU length exceeds the maximum buffer size of the upper layer), the PduR\_CanTpStartOfReception() function

**[SWS\_CanTp\_00081]** ⌈After the reception of a First Frame or Single Frame, if the function PduR\_CanTpStartOfReception()returns BUFREQ\_E\_NOT\_OK to the CanTp module, the CanTp module shall abort the reception of this N-SDU. No Flow Control will be sent and PduR\_CanTpRxIndication() will not be called in this

**[SWS\_CanTp\_00318]** ⌈After the reception of a First Frame, if the function PduR\_CanTpStartOfReception()returns BUFREQ\_E\_OVFL to the CanTp module, the CanTp module shall send a Flow Control N-PDU with overflow status

**[SWS\_CanTp\_00353]** ⌈ After the reception of a Single Frame, if the function PduR\_CanTpStartOfReception()returns BUFREQ\_E\_OVFL to the CanTp module,

**[SWS\_CanTp\_00339]** ⌈After the reception of a First Frame or Single Frame, if the function PduR\_CanTpStartOfReception() returns BUFREQ\_OK with a smaller available buffer size than needed for the already received data, the CanTp module shall abort the reception of the N-SDU and call PduR\_CanTpRxIndication() with

available Rx buffer can be smaller than the expected N-SDU data length. ⌋ ( )

the FF. ⌋ ()

case. ⌋ ( )

or PduR\_CanTpCopyRxData. ⌋ ( )

returns BUFREQ\_E\_NOT\_OK or BUFREQ\_E\_OVFL.

(FC(OVFLW)) and abort the N-SDU reception.⌋ ( )

the result E\_NOT\_OK. ⌋ ( )

N\_Br.⌋ ( )

the CanTp module shall abort the N-SDU reception.⌋ ()

31 of 94 Document ID 014: AUTOSAR\_SWS\_CANTransportLayer - AUTOSAR confidential -

**[SWS\_CanTp\_00082]** ⌈After the reception of a First Frame, if the function PduR\_CanTpStartOfReception() returns BUFREQ\_OK with a smaller available buffer size than needed for the next block, the CanTp module shall start the timer

**[SWS\_CanTp\_00325]** ⌈If the function PduR\_CanTpCopyRxData() called after reception of the last Consecutive Frame of a block returns BUFREQ\_OK, but the remaining buffer is not sufficient for the reception of the next block, the CanTp

<span id="page-31-0"></span>**[SWS\_CanTp\_00222]** ⌈ While the timer N\_Br is active, the CanTp module shall call the service PduR\_CanTpCopyRxData() with a data length 0 (zero) and NULL\_PTR

Note: ISO 15765-2 specification defines the following performance requirement:

[**SWS\_CanTp\_00341**]⌈ If the N\_Br timer expires and the available buffer size is still not big enough, the CanTp module shall send a new FC(WAIT) to suspend the N-

**[SWS\_CanTp\_00223]** ⌈The CanTp module shall send a maximum of WFTmax consecutive FC(WAIT) N-PDU. If this number is reached, the CanTp module shall abort the reception of this N-SDU (the receiver did not send any FC N-PDU, so the N\_Bs timer expires on the sender side and then the transmission is aborted) and a

**[SWS\_CanTp\_00311]** ⌈In case of N\_Ar timeout occurrence (no confirmation from CAN driver for any of the FC frame sent) the CanTp module shall abort reception and

**[SWS\_CanTp\_00224]** ⌈When the Rx buffer is large enough for the next block (directly after the First Frame or the last Consecutive Frame of a block, or after repeated calls to PduR\_CanTpCopyRxData() according to [SWS\\_CanTp\\_00222\)](#page-31-0), the CanTp module shall send a Flow Control N-PDU with ClearToSend status

(FC(CTS)) and shall then expect the reception of Consecutive Frame N-PDUs.⌋ ( )

**[SWS\_CanTp\_00269]** ⌈After reception of each Consecutive Frame the CanTp module shall call the PduR\_CanTpCopyRxData() function with a PduInfo pointer

- DLC-1 or DLC-2 bytes for CAN FD frames (see Figure 5 and SWS\_CanTp\_00351). The output pointer parameter provides CanTp with available Rx buffer size after data

notify the upper layer of this failure by calling the indication function PduR\_CanTpRxIndication() with the result E\_NOT\_OK. ⌋ ( )

- 6 or 7 bytes or less in case of the last CF for CAN 2.0 frames

as data buffer during each processing of the MainFunction. ⌋ ( )

module shall start the timer N\_Br.⌋ ( )

(N\_Br + N\_Ar) < 0.9 \* N\_Bs timeout.

SDU reception and reload the N\_Br timer.⌋ ()

receiving indication with E\_NOT\_OK occurs. ⌋ ( )

containing data buffer and data length:

have been copied.⌋ ( )

FS=CTS). ⌋ ( )

32 of 94 Document ID 014: AUTOSAR\_SWS\_CANTransportLayer - AUTOSAR confidential -

**[SWS\_CanTp\_00312]** ⌈The CanTp module shall start a time-out N\_Cr at each indication of CF reception (except the last one in a block) and at each confirmation of a FC transmission that initiate a CF transmission on the sender side (FC with

33 of 94 Document ID 014: AUTOSAR\_SWS\_CANTransportLayer - AUTOSAR confidential -

As described in chapter [0,](#page-26-2) the upper layer asks for the transmission of a N-SDU by calling CanTp\_Transmit(). The parameters of CanTp\_Transmit()describe the

**[SWS\_CanTp\_00313]** ⌈In case of N\_Cr timeout occurrence the CanTp module shall abort reception and notify the upper layer of this failure by calling the indication

**[SWS\_CanTp\_00271]** ⌈If the PduR\_CanTpCopyRxData() returns BUFREQ\_E\_NOT\_OK after reception of a Consecutive Frame in a block the CanTp shall abort the reception of N-SDU and notify the PduR module by calling the

**[SWS\_CanTp\_00314]** ⌈The CanTp shall check the correctness of each SN received during a segmented reception. In case of wrong SN received the CanTp module shall abort reception and notify the upper layer of this failure by calling the indication

**[SWS\_CanTp\_00084]** ⌈When the transport reception session is completed (successfully or not) the CanTp module shall call the upper layer notification service

**[SWS\_CanTp\_00277]** ⌈With regard to FF N-PDU reception, the content of the Flow Control N-PDU depends on the PduR\_CanTpStartOfReception() service result.

**[SWS\_CanTp\_00064]** ⌈Furthermore, it should be noted that when receiving a FF N-PDU, the Flow Control shall only be sent after having the result of the

**[SWS\_CanTp\_00278]** ⌈It is important to note that FC N-PDU will only be sent after

**[SWS\_CanTp\_00067]** ⌈The CanTp shall use the same value for the BS and STmin parameters on each FC sent during a segmented reception. Different values of these

every block, composed of a number BS (Block Size) of consecutive frames. ⌋ ( )

**[SWS\_CanTp\_00342]**⌈ CanTp shall terminate the current reception connection when CanIf\_Transmit() returns E\_NOT\_OK when transmitting an FC⌋ ()

function PduR\_CanTpRxIndication() with the result E\_NOT\_OK. ⌋ ( )

function PduR\_CanTpRxIndication() with the result E\_NOT\_OK. ⌋ ( )

PduR\_CanTpRxIndication() with the result E\_NOT\_OK. ⌋ ( )

PduR\_CanTpRxIndication().⌋ ( )

<span id="page-32-0"></span>**7.3.2 N-SDU Transmission**

PduR\_CanTpStartOfReception() service. ⌋ ( )

parameters can be used on different N-SDUs reception. ⌋ ( )

CAN NSduId and the full Tx N-SDU length to be sent .

⌋ ( )

**[SWS\_CanTp\_00225]** ⌈For specific connections that do not use MetaData, the function CanTp\_Transmit shall only use the full SduLength information and shall not use the available N-SDU data buffer in order to prepare Single Frame or First Frame

**[SWS\_CanTp\_00334]** ⌈ When CanTp\_Transmit is called for an N-SDU with MetaData, the CanTp module shall store the addressing information contained in the MetaData of the N-SDU and use this information for transmission of SF, FF, and CF N-PDUs and for identification of FC N-PDUs. The addressing information in the

**[SWS\_CanTp\_00335]** ⌈ When calling CanIf\_Transmit() for an SF, FF, or CF of a generic connection (N-PDU with MetaData), the CanTp module shall provide the stored addressing information via MetaData of the N-PDU. The addressing

**[SWS\_CanTp\_00336]** ⌈ When CanTp\_RxIndication is called for an FC on a generic connection (N-PDU with MetaData), the CanTp module shall check the addressing

**[SWS\_CanTp\_00167]** ⌈After a transmission request from upper layer, the CanTp module shall start time-out N\_Cs before the call of PduR\_CanTpCopyTxData. If no data is available before the timer elapsed, the CanTp module shall abort the

**[SWS\_CanTp\_00086]** ⌈The CanTp module shall call the PduR\_CanTpCopyTxData service for each segment that is sent (SF, FF and CF). The upper layer copy the transmit data on the PduInfoType structure. ⌋

**[SWS\_CanTp\_00272]** ⌈The API PduR\_CanTpCopyTxData() contains a parameter used for the recovery mechanism – 'retry'. Because ISO 15765-2 does not support such a mechanism, the CAN Transport Layer does not implement any kind of

MedataData depends on the addressing format:

Mixed 29 bit: N\_SA, N\_TA, N\_AE.⌋ ()

Normal, Extended, Mixed 11 bit: none

Normal fixed, Mixed 29 bit: N\_SA, N\_TA.⌋ ()

information in the MetaData depends on the addressing format:

information contained in the MetaData against the stored values. ⌋ ()

recovery. Thus, the parameter is always set to NULL pointer. ⌋ ( )

Normal fixed: N\_SA, N\_TA

PCI. ⌋ ( )

 Normal: none Extended: N\_TA Mixed 11 bit: N\_AE

communication. ⌋ ( )

(SRS\_Can\_01079)

34 of 94 Document ID 014: AUTOSAR\_SWS\_CANTransportLayer - AUTOSAR confidential -

If the upper layer cannot make Tx data available because of an error (e.g. in gateway case it may indicate that the transport session from the source network was terminated), the PduR\_CanTpCopyTxData() function returns BUFREQ\_E\_NOT\_OK.

35 of 94 Document ID 014: AUTOSAR\_SWS\_CANTransportLayer - AUTOSAR confidential -

**[SWS\_CanTp\_00087]** ⌈If PduR\_CanTpCopyTxData() returns BUFREQ\_E\_NOT\_OK, the CanTp module shall abort the transmit request and notify the upper layer of this failure by calling the callback function PduR\_CanTpTxConfirmation() with the

**Note:** If upper layer temporarily has no Tx buffer available, the

**[SWS\_CanTp\_00184]** ⌈If the PduR\_CanTpCopyTxData() function returns BUFREQ\_E\_BUSY, the CanTp module shall later (implementation specific) retry to

Note: If no data is available before the expiration of the N\_Cs timer (ISO 15765-2 specification defines the following performance requirement: (N\_Cs+N\_As) <

**[SWS\_CanTp\_00280]** ⌈If data is not available within N\_Cs timeout the CanTp module shall notify the upper layer of this failure by calling the callback function

**[SWS\_CanTp\_00089]** ⌈When Tx data is available, the CanTp module shall resume

**[SWS\_CanTp\_00310]** ⌈In case of N\_As timeout occurrence (no confirmation from CAN driver) the CanTp module shall notify the upper layer by calling the callback

**[SWS\_CanTp\_00309]** ⌈If a FC frame is received with the FS set to OVFLW the CanTp module shall abort the transmit request and notify the upper layer by calling the callback function PduR\_CanTpTxConfirmation() with the result E\_NOT\_OK.

**[SWS\_CanTp\_00317]** ⌈If a FC frame is received with an invalid FS the CanTp module shall abort the transmission of this message and notify the upper layer by calling the callback function PduR\_CanTpTxConfirmation() with the result

**[SWS\_CanTp\_00315]** ⌈The CanTp module shall start a timeout observation for N\_Bs time at confirmation of the FF transmission, last CF of a block transmission and

at each indication of FC with FS=WT (i.e. time until reception of the next FC). ⌋ ( )

function PduR\_CanTpTxConfirmation() with the result E\_NOT\_OK. ⌋ ( )

0.9\*N\_Cr timeout), the CanTp module shall abort this transmission session.

PduR\_CanTpCopyTxData() function returns BUFREQ\_E\_BUSY.

PduR\_CanTpTxConfirmation with the result E\_NOT\_OK. ⌋ ( )

result E\_NOT\_OK. ⌋ ( )

copy the data. ⌋ ( )

⌋ ( )

E\_NOT\_OK. ⌋ ( )

the transmission of the N-SDU. ⌋ ( )

**[SWS\_CanTp\_00316]** ⌈In case of N\_Bs timeout occurrence the CanTp module shall abort transmission of this message and notify the upper layer by calling the callback

**[SWS\_CanTp\_00090]** ⌈When the transport transmission session is successfully completed, the CanTp module shall call a notification service of the upper layer,

**[SWS\_CanTp\_00343]**⌈ CanTp shall terminate the current transmission connection when CanIf\_Transmit() returns E\_NOT\_OK when transmitting an SF, FF, of CF.

Because CanTp has no buffering capability, the N-SDU payload, which is to be transmitted, is not copied internally and the N-PDU received is not reassembled

The CAN Transport Layer works directly on the memory area of the upper layers (e.g. PduR, DCM, or COM). To access these memory areas, the CAN Transport Layer uses the PduR\_CanTpCopyTxData() or PduR\_CanTpCopyRxData()

Thus, to guarantee data consistency, the upper layer should lock this memory area

When a transmit buffer is locked, the upper layer must not write data inside the buffer

When a receiving buffer is locked the CAN Transport Layer does not guarantee data consistency of the buffer. The upper layer should neither read nor write data in the

**Transmit Buffer Receiving Buffer**

**LOCK**

**UNLOCK**

call of PduR\_CanTpRxIndication

function PduR\_CanTpTxConfirmation() with the result E\_NOT\_OK. ⌋ ( )

PduR\_CanTpTxConfirmation(), with the result E\_OK. ⌋ ( )

⌋ ()

internally.

functions.

buffer area.

CanTp\_Transmit() return = E\_OK

**sm Buffer lock**

area.

<span id="page-35-0"></span>**7.3.3 Buffer strategy**

until an indication occurs.

**LOCK**

**UNLOCK**

36 of 94 Document ID 014: AUTOSAR\_SWS\_CANTransportLayer - AUTOSAR confidential -

It is assumed that upper layer module has locked the buffer when it returns a status

BUFREQ\_OK to a PduR\_CanTpStartOfReception() call or when

call of PduR\_CanTpTxConfirmation

**Figure 6: Tx and Rx Buffer locking**

PduR\_CanTpStartOfReception return = BUFREQ\_OK

CanTp\_Transmit() returns E\_OK and shall keep the buffer locked until a

The following figure provides an example, to summarize the process of sending a

Start sending data.

Sending CF

N\_Cs

confirmation or indication (PduR\_CanTpTxConfirmation() or

frame, with a length of 50 bytes utilizing CAN 2.0 frames.

CanTp

PduR\_CanTpRxIndication() call) occurs.

PduR\_CanTpCopyTxData (id, \*(\*(buf, length)), state, \*TxCnt )

CanTp\_Transmit (id, \*(data, length=50), TxCnt)

PduR\_CanTpCopyTxData (id, \*(\*(buf, length)), state, \*TxCnt )

Confirmation PduR\_CanTpTxConfirmation (id, OK)

PduR

1

2

3

4

37 of 94 Document ID 014: AUTOSAR\_SWS\_CANTransportLayer - AUTOSAR confidential -

**Figure 7: Example of transmit process**

PduR\_CanTpStartOfReception (id, length=49, \*RemainingRxBuff)

PduR\_CanTpCopyRxData (id, \*(\*data, 7), \*RemainingRxBuff)

PduR\_CanTpCopyRxData (id, \*(NULL\_PTR, 0), \*RemainingRxBuff)

PduR\_CanTpCopyRxData (id, \*(\*data, 7), \*RemainingRxBuff)

1

2

4

3

5

6

7

8

PduR\_CanTpRxIndication (id, OK)

PduR\_CanTpCopyRxData (id, \*(\*data, 7), \*RemainingRxBuff)

PduR\_CanTpCopyRxData (id, \*(NULL\_PTR, 0), \*RemainingRxBuff)

**1:** The PduR asks for the transmission of 50 data bytes;

**4:** The CanTp confirms transmission of the payload data.

reports 25 bytes as available Rx buffer.

No receiving, waiting for available buffer.

in the SDU

CF / 7 bytes 29 5 CF / 7 bytes 36 12 FF / 6 bytes 43 19

available 3

CF / 7 bytes 22 18

No receiving, waiting for available buffer.

CF / 7 bytes 15

FlowControl, CTS with BS=x

<sup>2</sup> CF / 7 bytes <sup>8</sup>

FlowControl, Wait

received frame and length

2

2

x

2

CF / 1 byte 0 10 CF / 7 bytes 1 11

1

forwards this notification to the PduR;

CTS to the originator;

or 7 payload data bytes are copied by the upper layer on each CF;

**2:** The CanTp asks the PduR for the payload data; the CanTp send the First Frame; **3:** The CanTp send the rest of payload data as sequences of Consecutive Frames; 6

The next figure is an example of an N-SDU receiving 49 bytes; the upper layer

CanIf CanTp PduR

38 of 94 Document ID 014: AUTOSAR\_SWS\_CANTransportLayer - AUTOSAR confidential -

**Figure 8: Example of receiving process**

**1:** The CanIf notifies a new reception with CanTp\_RxIndication().The CanTp

**2:** The PduR returns an available buffer size of 25 bytes, CanTp sends a FlowControl

**3:** The CanTp provides the data of each received frame to the PduR and monitors the remaining buffer size. After the second consecutive frame, the remaining buffer

**4:** The CanTp asks the PduR for the remaining buffer size by calling PduR\_CanTpCopyRxData() with 0 as data length and NULL\_PTR as data, and

size is not enough for the next block (two Consecutive Frames);

18

11

No buffer

No buffer

in the provided buffer

CanTp\_RxIndication (id, \*(data, length))

Remaining bytes

sends a FlowControl Wait to the originator. This is done until sufficient buffer for the

**5:** When the buffer size is finally sufficient for the next block, the CanTp will send a FlowControl CTS to the originator and continues the reception of the next

**6:** After copying the last consecutive frame of the block, the remaining buffer is too low for the next block, so CanTp again sends wait frames and monitors the remaining

**7:** When the buffer for the last block is available, CanTp will continue the reception; **8:** The CanTp informs the PduR of the end of reception by a call to

**[SWS\_CanTp\_00091]** ⌈The CanTp module shall support optional primitives (proposed in ISO 15765-2 specification) for the dynamic setting of some transport

The BS value is only a maximum value. For reasons of buffer length, the CAN Transport Layer can adapt the BS value within the limit of the configured maximum

The following figures show examples of an un-segmented message transmission and

**Figure 9: Example of single part message**

next block is available;

buffer size;

value. ⌋ ( )

Consecutive Frames block;

PduR\_CanTpRxIndication().

<span id="page-38-1"></span>**7.3.5 Tx and Rx data flow**

a segmented one.

<span id="page-38-0"></span>**7.3.4 Protocol parameter setting services**

protocol internal parameters (STmin and BS) by application.

39 of 94 Document ID 014: AUTOSAR\_SWS\_CANTransportLayer - AUTOSAR confidential -

40 of 94 Document ID 014: AUTOSAR\_SWS\_CANTransportLayer - AUTOSAR confidential -

**[SWS\_CanTp\_00281]** ⌈However, if the message is configured to use an extended or a mixed addressing format, the CanTp module must fill the first byte of each transmitted segment (SF, FF and CF) with the N\_TA (in case of extended

**Figure 10: Example of multiple parts message**

Flow control is used to adjust the sender to the capabilities of the receiver. The main

**[SWS\_CanTp\_00092]** ⌈The CanTp module shall provide 1 to n communication (i.e. functional addressing [\[14\]\)](#page-14-2), in the form of functionality to SF N-PDUs (and only SF N-

The configuration tool shall check whether it is only SF N-PDUs that have been

**[SWS\_CanTp\_00093]** ⌈If a multiple segmented session occurs (on both receiver and sender side) with a handle whose communication type is functional, the CanTp module shall reject the request and report the runtime error code

This chapter describes the connection that exists between CAN NSduId and CAN LSduId, in order to make transmission and reception of transport protocol data units

**[SWS\_CanTp\_00035]** ⌈A CAN NSduId shall only be linked to one CAN LSduId that is used to transmit SF, FF, FC and CF frames. ⌋ (SRS\_Can\_01068, SRS\_Can\_01069,

usage of this transport protocol is peer-to-peer communication (i.e. 1 to 1

communication – physical addressing [\[14\]\)](#page-14-2).

configured with a functional addressing property.

CANTP\_E\_INVALID\_TATYPE to the Default Error Tracer. ⌋ ( )

<span id="page-39-0"></span>**7.3.6 Relationship between CAN NSduId and CAN LSduId**

SDU). ⌋ ( )

possible.

SRS\_Can\_01071, SRS\_Can\_01078)

addressing) or N\_AE (in case of mixed addressing) value. Therefore a CAN NSduId

**[SWS\_CanTp\_00282]** ⌈FC protocol data units give receivers the possibility of controlling senders' data flow by authorizing or delaying transmission of subsequent

**[SWS\_CanTp\_00283]** ⌈For extended addressing format, the first data byte of the FC also contains the N\_TA value or a unique combination of N\_TA and N\_TAtype value. For mixed addressing format, the first data byte of the FC contains the N\_AE value. ⌋

**[SWS\_CanTp\_00094]** ⌈Thus the CAN LSduId of a FC frame combined with its N\_TA

**[SWS\_CanTp\_00284]** ⌈In the reception direction, the first data byte value of each (SF, FF or CF) transport protocol data unit will be used to determine the relevant N-

**[SWS\_CanTp\_00095]** ⌈Therefore, in extended addressing N-PDU reception, the CanTp module shall extract the N\_TA value to establish the related N-SDU. The same process shall be applied for mixed addressing mode in relation with N\_AE

**N-SDU NSduId N\_AI**

1 1 1 1

**L-SDU LSduId**

1 1

value (e.g. the N\_AI) or with N\_AE value shall only identify one CAN NSduId. ⌋ ( )

may also be related to a N\_TA or N\_AE value. ⌋ ( )

The following figure summarizes these discussions.

**FC SF FF CF**

CF N-PDUs. ⌋ ( )

( )

SDU. ⌋ ( )

value. ⌋ ( )

**cd Data Model**

41 of 94 Document ID 014: AUTOSAR\_SWS\_CANTransportLayer - AUTOSAR confidential -

**Figure 11: Possible links between NSduId and LSduId**

Constraint:

**N\_TA** 1

0..1

0..1

1..\* 1

> - SF, FF and CF use the same LSduId - FC uses a different LSduId

**N\_AE** 1

<span id="page-41-0"></span>**7.3.7 Concurrent connection**

simultaneously. ⌋ (SRS\_Can\_01066)

the CanTp module. ⌋ (SRS\_Can\_01066)

(SRS\_Can\_01066)

process.

( )

internal use, so they are not accessible externally. ⌋ ( )

The CAN Transport Layer is able to manage several connections simultaneously

**[SWS\_CanTp\_00096]** ⌈The CanTp module shall support several connections

**[SWS\_CanTp\_00120]** ⌈It shall be possible to configure concurrent connections in

**[SWS\_CanTp\_00285]** ⌈The connection channels are only destined for CAN TP

**[SWS\_CanTp\_00286]** ⌈All the necessary information (Channel number, Timing

**[SWS\_CanTp\_00121]** ⌈Each N-SDU is statically linked to one connection channel. This connection channel represents an internal path, for the transmission or receiving of the N-SDU. A connection channel is attached to one or more N-SDU. ⌋

**[SWS\_CanTp\_00122]** ⌈Each connection channel is independent of the other connection channels. This means that a connection channel uses its own resources,

**[SWS\_CanTp\_00190]** ⌈The CanTp module shall route the N-SDU through the

**[SWS\_CanTp\_00287]** ⌈ The CanTp module shall not accept the receiving or the transmission of N-SDU with the same identifier in parallel, because otherwise the received frames cannot be assigned to the correct connection. When only specific connections (without MetaData) are used, this requirement is enforced by the

If a user wants to dedicate a specific connection channel to only one N-SDU, they should assign this connection channel to one N-SDU only during the configuration

**[SWS\_CanTp\_00288]** ⌈If a connection channel is assigned to multiple N-SDUs, then resources are shared between different N-SDUs, and the CAN Transport Layer will reject transmission or abort receiving, if no free connection channels are available. ⌋

configuration, because each N-SDU is linked to only one connection channel.⌋ ( )

parameter …) is configured inside the CAN Transport Layer module. ⌋ ( )

such as internal buffer, timer, or state machine. ⌋ (SRS\_Can\_01066)

correctly configured connection channel. ⌋ ( )

(e.g. a UDS and an OBD request can be received at the same time).

42 of 94 Document ID 014: AUTOSAR\_SWS\_CANTransportLayer - AUTOSAR confidential -

**[SWS\_CanTp\_00289]** ⌈The number of connection channels is not directly configurable. It will be determined by the configuration tools during the configuration

**[SWS\_CanTp\_00123]** ⌈If the configured transmit connection channel is in use (state CANTP\_TX\_PROCESSING), the CanTp module shall reject new transmission requests linked to this channel. To reject a transmission, CanTp returns E\_NOT\_OK when the upper layer asks for a transmission with the CanTp\_Transmit() function.⌋

**[SWS\_CanTp\_00124]** ⌈When an SF or FF N-PDU without MetaData is received, and the corresponding connection channel is currently receiving the same connection (state CANTP\_RX\_PROCESSING, same N\_AI), the CanTp module shall abort the reception in progress and shall process the received frame as the start of a new

When an SF or FF N-PDU without MetaData is received for another connection (different N\_AI) on an active connection channel, the SF or FF shall be ignored.⌋

**[SWS\_CanTp\_00337]** ⌈When an SF or FF N-PDU with MetaData (indicating a generic connection) is received, and the corresponding connection channel is

**[SWS\_CanTp\_00248]** ⌈When a Tx N-PDU is used by two or more different connections on different channels, access to this N-PDU shall be serialized by using the TxConfirmation. An Rx N-PDU can only be used on two or more different connection channels if extended or mixed addressing is used in relation with this N-

Note: CAN FD and CAN frames will be mapped to different PDUs by CanIf depending on the frame format (CAN FD or CAN 2.0). Therefore, it is possible to

To guarantee complete compatibility with all upper layer requirements concerning the frame data length (e.g. OBD requires data length to always be set to 8 bytes, however UDS does not), the padding activation is configurable at pre-compile time per N-SDU by using either CanTpRxPaddingActivation for a Rx N-SDU or

PDU or when it has MetaData (and thus belongs to a generic connection).⌋ ( )

distinguish between CAN FD and classic CAN communication.

CanTpTxPaddingActivation for a Tx N-SDU.

process, by analyzing the N-SDU/Channel routing table. ⌋ ( )

currently receiving, the SF or FF shall be ignored. ⌋ ()

(SRS\_Can\_01066)

reception.

(SRS\_Can\_01066)

<span id="page-42-0"></span>**7.3.8 N-PDU padding**

43 of 94 Document ID 014: AUTOSAR\_SWS\_CANTransportLayer - AUTOSAR confidential -

**[SWS\_CanTp\_00116]** ⌈In both padding and no padding modes, the CanTp module

shall only transfer used data bytes to the upper layer. ⌋ (SRS\_Can\_01073)

**[SWS\_CanTp\_00059]** ⌈The value used for padding bytes is configurable via configuration parameter CANTP\_PADDING\_BYTE (see ECUC\_CanTp\_00298). ⌋

**[SWS\_CanTp\_00344]** ⌈ If frames with a payload <= 8 (either CAN 2.0 frames or small CAN FD frames) are used for a Rx N-SDU and CanTpRxPaddingActivation is equal to CANTP\_ON, then CanTp shall only accept SF Rx N-PDUs or last CF Rx N-PDUs, belonging to that N-SDU, with a length of

**[SWS\_CanTp\_00345]** ⌈ If frames with a payload <= 8 (either CAN 2.0 frames or small CAN FD frames) are used for a Rx N-SDU and CanTpRxPaddingActivation is equal to CANTP\_ON, then CanTp receives by means of CanTp\_RxIndication() call an SF Rx N-PDU belonging to that N-SDU, with a length smaller than eight bytes (i.e. PduInfoPtr.SduLength < 8), CanTp shall reject the reception. The runtime error code CANTP\_E\_PADDING shall be

**[SWS\_CanTp\_00346]** ⌈ If frames with a payload <= 8 (either CAN 2.0 frames or small CAN FD frames) are used for a Rx N-SDU and CanTpRxPaddingActivation is equal to CANTP\_ON, and CanTp receives by means of CanTp\_RxIndication() call a last CF Rx N-PDU belonging to that N-SDU, with a length smaller than eight bytes (i.e. PduInfoPtr. SduLength != 8), CanTp shall abort the ongoing reception by calling PduR\_CanTpRxIndication() with the result E\_NOT\_OK. The runtime error code CANTP\_E\_PADDING shall be

**[SWS\_CanTp\_00347]** ⌈If CanTpRxPaddingActivation is equal to CANTP\_ON for an Rx N-SDU, the CanTp module shall transmit FC N-PDUs with a length of eight bytes. Unused bytes in N-PDU shall be updated with CANTP\_PADDING\_BYTE (see

**[SWS\_CanTp\_00348]** ⌈ If frames with a payload <= 8 (either CAN 2.0 frames or small CAN FD frames) are used for a Tx N-SDU and if CanTpTxPaddingActivation is equal to CANTP\_ON, CanTp shall transmit by means of CanIf\_Transmit() call, SF Tx N-PDU or last CF Tx N-PDU that belongs to that Tx N-SDU with the length of eight bytes(i.e. PduInfoPtr.SduLength = 8). Unused bytes in N-PDU shall be updated with CANTP\_PADDING\_BYTE (see

eight bytes (i.e. PduInfoPtr.SduLength = 8). ⌋ (SRS\_Can\_01073)

reported to the Default Error Tracer. ⌋ (SRS\_Can\_01073)

reported to the Default Error Tracer.⌋ (SRS\_Can\_01073)

[ECUC\\_CanTp\\_00298\)](#page-77-1). ⌋ ( )

[ECUC\\_CanTp\\_00298\)](#page-77-1). ⌋ (SRS\_Can\_01073)

(SRS\_Can\_01086)

44 of 94 Document ID 014: AUTOSAR\_SWS\_CANTransportLayer - AUTOSAR confidential -

**[SWS\_CanTp\_00349]** ⌈If CanTpTxPaddingActivation is equal to CANTP\_ON for a Tx N-SDU, and if a FC N-PDU is received for that Tx N-SDU on a ongoing transmission, by means of CanTp\_RxIndication() call, and the length of this FC is smaller than eight bytes (i.e. PduInfoPtr.SduLength <8) the CanTp module shall abort the transmission session by calling PduR\_CanTpTxConfirmation() with the

result E\_NOT\_OK. The runtime error code CANTP\_E\_PADDING shall be reported to

CanIf\_Transmit() does not match possible DLC values (0..8, 12, 16, 20, 24, 32,

Rationale: The ISO 11898-1:2015 DLC values from 9 to 15 are assigned to nonlinear discrete values for CAN frame payload length up to 64 byte. To prevent the transmission of uninitialized data the padding of CAN frame data is mandatory for DLC values greater than eight when the length of the N\_PDU size to be transmitted is not equal to one of the discrete length values defined in the ISO 11898-1:2015 DLC table. For DLC values from 9 to 15 only the mandatory padding should be used.

**[SWS\_CanTp\_00351]** ⌈ If the data length which shall be transmitted via

48, or 64), CanTp shall use the next higher valid DLC for transmission with initialization of unused bytes to the value of CANTP\_PADDING\_BYTE (see

the Default Error Tracer. ⌋ ( )

[ECUC\\_CanTp\\_00298\)](#page-77-1).⌋ (SRS\_Can\_01073)

The following picture represents an ISO frame:

<span id="page-44-0"></span>**7.3.9 Handling of unexpected N-PDU arrival**

SRS\_Can\_01149)

SRS\_Can\_01149)

45 of 94 Document ID 014: AUTOSAR\_SWS\_CANTransportLayer - AUTOSAR confidential -

**Figure 12: ISO frame construction**

The behavior of the CAN Transport Layer on unexpected N-PDU arrival is greatly

**[SWS\_CanTp\_00057]** ⌈If unexpected frames are received, the CanTp module shall

**[SWS\_CanTp\_00290]** ⌈Those tables consider the actual CanTp internal status (CanTp status). Table 1 specifies the behavior on the half duplex implementation while table 2 defines the behavior for full duplex channels. ⌋ (SRS\_Can\_01117,

dependent on the communication direction type of the processing N-SDU.

behave according to the tables below. ⌋ (SRS\_Can\_01082, SRS\_Can\_01117,

It must be understood, that the received N-PDU contains the same address information (N\_AI) as the reception or transmission, which may be in progress at the

**status SF N-PDU FF N-PDU CF N-PDU FC N-PDU Unknow**

If awaited,process the CF N-PDU in the on-going reception and perform the required checks (e.g. SN in right

order)

**Table 1: Handling of N-PDU arrivals for half duplex channels**

Ignore Ignore Ignore If awaited,

time the N\_PDU is received.

Terminate the current reception, report an indication, with parameter Result set to E\_NOT\_OK, to the upper layer, and process the SF N-PDU as the start of a new reception

Process the SF N-PDU as the start of a new reception

Segment ed Transmit in progress

Segment ed Receive in progress

Idle<sup>1</sup>

 2 *CanTp Reception of*

Terminate the current reception,

E\_NOT\_OK, to the upper layer, and process the FF N-PDU as the start of a new reception

Process the FF N-PDU as the start of a new reception

report an indication, with parameter Result

set to

46 of 94 Document ID 014: AUTOSAR\_SWS\_CANTransportLayer - AUTOSAR confidential -

Idle = CANTP\_ON.CANTP\_RX\_WAIT and CANTP\_ON.CANTP\_TX\_WAIT

AUTOSAR CP Release 4.3.1

process the FC

Ignore Ignore

N-PDU, otherwise ignore it.

Ignore Ignore Ignore

**n N-PDU**

Ignore

If awaited, process the FC

N-PDU, otherwise ignore it.

If a

Ignore Ignore Ignore

transmission is in progress process it according to the cell above, otherwise ignore it.

*CanTp Reception of*

If a reception is in progress process it according to the cell below, otherwise process the FF N-PDU as the start of a new reception

Terminate the current reception,

E\_NOT\_OK, to the upper layer, and process the FF N-PDU as the start of a new reception

Process the FF N-PDU as the start of a new reception

classes that may occur during the life cycle of this basic software.

Idle = CANTP\_ON.CANTP\_RX\_WAIT and CANTP\_ON.CANTP\_TX\_WAIT

simply report the error event. ⌋ (SRS\_BSW\_00339)

status modification of the calling module). ⌋ ( )

report an indication, with parameter Result

set to

If a reception is in progress process it according to the cell below, otherwise process the SF N-PDU as the start of a new reception

Terminate the current reception, report an indication, with parameter Result set to E\_NOT\_OK, to the upper layer, and process the SF N-PDU as the start of a new reception

Process the SF N-PDU as the start of a new reception

<span id="page-46-0"></span>**7.4 Error classification**

Segment ed Transmit in progress

Segment ed Receive in progress

Idle<sup>2</sup>

 2 **status SF N-PDU FF N-PDU CF N-PDU FC N-PDU Unknow**

If a reception is in progress process it according to the cell below, otherwise

Process the CF N-PDU in the ongoing reception and

perform the required checks (e.g. SN in right

order)

**Table 2: Handling of N-PDU arrivals for full duplex channels**

This section describes how the CanTp module has to manage the several error

**[SWS\_CanTp\_00008]** ⌈On errors and exceptions, the CanTp module shall not modify its current module state (see **[Figure 4: CAN Transport Layer life cycle](#page-26-3)**) but shall

**[SWS\_CanTp\_00291]** ⌈In case of production error, the Diagnostic Event Manager module (via the Function Inhibition Manager) will perform the appropriate action (e.g.

ignore it.

47 of 94 Document ID 014: AUTOSAR\_SWS\_CANTransportLayer - AUTOSAR confidential -

AUTOSAR CP Release 4.3.1

**n N-PDU**

Ignore

Ignore

<span id="page-47-0"></span>**7.4.1 Development Errors**

errors: ⌋ ( )

API service called with wrong parameter(s): When CanTp\_Transmit is

configured PDU identifier or with an identifier for a

API service called with a NULL pointer. In case of this error, the API service shall return immediately without any further action, besides reporting this development error.

Module initialization has failed, e.g. CanTp\_Init() called with an invalid pointer in postbuild.

API service used without module initialization : On any API call except CanTp\_Init() and

CanTp\_GetVersionInfo() if

(e.g. a service is called with an inexistent Tx PDU

(e.g. a service is called with an inexistent Rx PDU

CanTp is in state CANTP\_OFF"

identifier

identifier)

identifier

identifier)

Invalid Transmit PDU

Invalid Receive PDU

called for a none

received PDU.

48 of 94 Document ID 014: AUTOSAR\_SWS\_CANTransportLayer - AUTOSAR confidential -

**[SWS\_CanTp\_00293]** ⌈The CanTp module shall be able to detect the following

Could be a combination of: CANTP\_E\_PARAM\_CONFIG CANTP\_E\_PARAM\_ID

Development CANTP\_E\_PARAM\_POINTER 0x03

Development CANTP\_E\_INIT\_FAILED 0x04

Development CANTP\_E\_UNINIT 0x20

Development CANTP\_E\_INVALID\_TX\_ID 0x30

Development CANTP\_E\_INVALID\_RX\_ID 0x40

*Type or error Relevance Related error code Value* 

Development

AUTOSAR CP Release 4.3.1

*[hex]*

0x01 0x02

<span id="page-48-0"></span>**7.4.2 Runtime Errors**

PDU received with a length smaller than 8 bytes. (i.e. PduInfoPtr.SduLength

CanTp\_Transmit() is called for a configured Tx I-Pdu

addressing and the length parameter indicates, that the message can not be

Requested operation is not supported – a cancel transmission/reception request for an N-SDU that it

transmission/reception

Event reported in case of an implementation specific error other than a protocol timeout error during a reception or a transmission

Event reported in case of a protocol timeout error during reception

Event reported in case of a protocol timeout error during transmission

<span id="page-48-1"></span>**7.4.3 Transient Faults**

There are no transient faults.

There are no production errors.

<span id="page-48-3"></span>**7.4.5 Extended Production Errors**

There are no extended production errors.

<span id="page-48-2"></span>**7.4.4 Production Errors**

runtime errors:⌋ ()

< 8)

with functional

sent with a SF

is not on

process

49 of 94 Document ID 014: AUTOSAR\_SWS\_CANTransportLayer - AUTOSAR confidential -

**[SWS\_CanTp\_00352]**⌈ The CanTp module shall be able to detect the following

Runtime CANTP\_E\_PADDING 0x70

Runtime CANTP\_E\_INVALID\_TATYPE 0x90

Runtime CANTP\_E\_OPER\_NOT\_SUPPORTED 0xA0

Runtime CANTP\_E\_COM 0xB0

Runtime CANTP\_E\_RX\_COM 0xC0

Runtime CANTP\_E\_TX\_COM 0xD0

*Type or error Relevance Related error code Value* 

AUTOSAR CP Release 4.3.1

*[hex]*

50 of 94 Document ID 014: AUTOSAR\_SWS\_CANTransportLayer - AUTOSAR confidential -

**[SWS\_CanTp\_00161]** ⌈A static status variable, denoting whether a BSW module is initialized, should be initialized with value 0 before any APIs of the BSW module are

The initialization function of the BSW modules will set the static status variable to a

This variable is used to check if the module has been initialized before calling an API.

**[SWS\_CanTp\_00294]** ⌈If a development error occurs, the CanTp module shall return the value E\_NOT\_OK and report the error via the Default Error Tracer module (if

**[SWS\_CanTp\_00229]** ⌈If the task was aborted due to As, Bs, Cs, Ar, Br, Cr timeout, the CanTp module shall raise the DET error CANTP\_E\_RX\_COM (in case of a reception operation) or CANTP\_E\_TX\_COM (in case of a transmission operation). If the task was aborted due to any other protocol error, the CanTp module shall raise

For details refer to the chapter 7.1.17 "Debugging support" in *SWS\_BSWGeneral.*

the runtime error code CANTP\_E\_COM to the Default Error Tracer. ⌋ ( )

<span id="page-49-0"></span>**7.5 Error detection**

value not equal to 0.

⌋ (SRS\_BSW\_00406)

<span id="page-49-1"></span>**7.6 Error notification**

development error detection is enabled). ⌋ ( )

<span id="page-49-2"></span>**7.7 AUTOSAR debugging concept**

called.

<span id="page-50-0"></span>**8 API specification**

<span id="page-50-1"></span>**8.1 Imported types** 

**[SWS\_CanTp\_00209]** ⌈

⌋ ()

the rules:

*Module Imported Type* ComStack\_Types BufReq\_ReturnType

Std\_Types Std\_ReturnType

COM stack API specification.

- No underscore usage

architecture would be corrupted. ⌋ ( )

*Name:* CanTp\_ConfigType

*Range:* Implementation specific.

⌋ (SRS\_BSW\_00353)

<span id="page-50-2"></span>**8.2 Type definitions**

<span id="page-50-3"></span>**8.2.1 CanTp\_ConfigType**

*Type:* Structure

**[SWS\_CanTp\_00340]** ⌈

⌋ ()

PduIdType PduInfoType PduLengthType RetryInfoType TPParameterType

Std\_VersionInfoType

In this chapter, all types included from the following files are listed:

communicate with the Pdu-Router and with the CAN Interface Layer.

These AUTOSAR standard types will be used without any type redefinition.

- First letter of each word upper case, consecutive letters lower case.

In order to receive a consistent API for the AUTOSAR communication stack, basic types have been defined. These types are used by the CAN Transport Layer to

For more information, these basic types are presented in depth in the AUTOSAR

**[SWS\_CanTp\_00002]** ⌈If, for implementation reasons, some additional types have to be defined, the CanTp module shall label these types as follows: CanTp\_<TypeName>Type, where <TypeName> is the name of this type adhering to

**[SWS\_CanTp\_00296]** ⌈The CanTp module shall ensure that implementationspecific types are not "visible" outside of CanTp. Otherwise, the complete

51 of 94 Document ID 014: AUTOSAR\_SWS\_CANTransportLayer - AUTOSAR confidential -

*Description:* Data structure type for the post-build configuration parameters.

Implementation specific data structure type for the post-build configuration

const CanTp\_ConfigType\* CfgPtr

After power up, CanTp is in a state called CANTP\_OFF (see [SWS\\_CanTp\\_00168\)](#page-25-0). In this state, the CanTp is not yet configured and therefore cannot perform any

The function CanTp\_Init initializes all global variables of the CAN Transport Layer with the given configuration set and set it in the idle state (state = CANTP\_ON but neither transmission nor reception are in progress) (see [SWS\\_CanTp\\_00170](#page-25-1) and

The function CanTp\_Init has no return value because configuration data errors should be detected during configuration time (e.g. by the configuration tools). Furthermore, if a hardware error occurs, it will be reported via the error manager

**[SWS\_CanTp\_00199]** ⌈The CanTp module's environment shall call CanTp\_Init

Parameter checking for the initialization function is specified within BSW General

*Parameters (in):* CfgPtr Pointer to the CanTp post-build configuration data.

parameters.

<span id="page-51-1"></span>**8.3.1 CanTp\_Init**

**[SWS\_CanTp\_00208]** ⌈ *Service name:* CanTp\_Init

*Service ID[hex]:* 0x01

*Parameters (out):* None *Return value:* None

communication task.

[SWS\\_CanTp\\_00030\)](#page-25-2).

<span id="page-51-2"></span>**8.3.2 CanTp\_ GetVersionInfo**

*Service name:* CanTp\_GetVersionInfo

*Syntax:* void CanTp\_GetVersionInfo(

**[SWS\_CanTp\_00210]** ⌈

modules.

[\[13\].](#page-14-4)

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Syntax:* void CanTp\_Init(

)

None

*Description:* This function initializes the CanTp module.

⌋ (SRS\_BSW\_00101, SRS\_BSW\_00358, SRS\_BSW\_00414)

before using the CanTp module for further processing. ⌋ ( )

<span id="page-51-0"></span>**8.3 Function definitions**

This is a list of functions provided for upper layer modules

52 of 94 Document ID 014: AUTOSAR\_SWS\_CANTransportLayer - AUTOSAR confidential -

Std\_VersionInfoType\* versioninfo

)

None

*Service ID[hex]:* 0x07

*Return value:* None

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant *Parameters (in):* None

return without any action. ⌋ ( )

*Service name:* CanTp\_Shutdown

*Syntax:* void CanTp\_Shutdown(

None

)

void

*Description:* This function is called to shutdown the CanTp module.

about the pending frame transmission or reception. ⌋ ( )

*Syntax:* Std\_ReturnType CanTp\_Transmit(

PduIdType TxPduId,

<span id="page-52-0"></span>**8.3.3 CanTp\_Shutdown**

**[SWS\_CanTp\_00211]** ⌈

*Service ID[hex]:* 0x02

*Parameters (in):* None

*Parameters (out):* None *Return value:* None

CANTP\_OFF state. ⌋ ( )

<span id="page-52-1"></span>**8.3.4 CanTp\_Transmit**

**[SWS\_CanTp\_00212]** ⌈

*Service ID[hex]:* 0x49

*Service name:* CanTp\_Transmit

)

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

53 of 94 Document ID 014: AUTOSAR\_SWS\_CANTransportLayer - AUTOSAR confidential -

const PduInfoType\* PduInfoPtr

**[SWS\_CanTp\_00202]** ⌈The function CanTp\_Shutdown shall close all pending transport protocol connections, free all resources and set the CanTp module into the

**[SWS\_CanTp\_00200]** ⌈The function CanTp\_Shutdown shall not raise a notification

*Parameters (out):* versioninfo Indicator as to where to store the version information of this module.

**[SWS\_CanTp\_00319]** ⌈If DET is enabled the function CanTp\_GetVersionInfo shall rise CANTP\_E\_PARAM\_POINTER error if the argument is a NULL pointer and

*Description:* This function returns the version information of the CanTp module.

*Sync/Async:* Synchronous

(SRS\_Can\_01071, SRS\_Can\_01074)

TX\_DL of ISO 15765-2.⌋ (SRS\_Can\_01163)

(AUTOSAR\_SWS\_ComStackTypes, Chapter 8.1.5).

currently running CAN Transport Layer session. ⌋ ( )

*Parameters (out):* None

None

*Description:* Requests transmission of a PDU.

*Parameters (inout):*

completed. ⌋ ( )

service. ⌋ ( )

occurs.

( )

⌋ ()

*Reentrancy:* Reentrant for different PduIds. Non reentrant for the same PduId.

*Return value:* Std\_ReturnType E\_OK: Transmit request has been accepted.

[**SWS\_CanTp\_00231**] ⌈ If data does fit into the associated N-PDU, the function CanTp\_Transmit() shall send a SF N-PDU. ⌋ (SRS\_Can\_01071, SRS\_Can\_01074)

**[SWS\_CanTp\_00232]** ⌈ If data does not fit into the associated N-PDU, the function CanTp\_Transmit() shall initiate a multiple frame transmission session. ⌋

**[SWS\_CanTp\_00354]**⌈ The maximum Tx length of the N-PDU shall be derived from the PduLength configuration parameter of EcuC. This parameter is equivalent to

**[SWS\_CanTp\_00204]** ⌈The CanTp module shall notify the upper layer by calling the PduR\_CanTpTxConfirmation callback when the transmit request has been

**[SWS\_CanTp\_00205]** ⌈The CanTp module shall abort the transmit request and call the PduR\_CanTpTxConfirmation callback function with the appropriate error result value if an error occurred (over flow, N\_As timeout, N\_Bs timeout and so on). ⌋

The error result values are defined according to the ISO 15765 and definition of this type is depicted in the ComStackTypes document

**[SWS\_CanTp\_00206]** ⌈The function CanTp\_Transmit shall reject a request if the CanTp\_Transmit service is called for a N-SDU identifier which is being used in a

**[SWS\_CanTp\_00298]** ⌈CanTp has limited buffering capability, and hence the N-SDU payload to be transmitted is not copied internally. The CAN Transport Layer obtains the data directly from the upper layer via the PduR\_CanTpCopyTxData

PduInfoPtr Length of and pointer to the PDU data and pointer to MetaData.

E\_NOT\_OK: Transmit request has not been accepted.

*Parameters (in):* TxPduId Identifier of the PDU to be transmitted

54 of 94 Document ID 014: AUTOSAR\_SWS\_CANTransportLayer - AUTOSAR confidential -

Thus, to guarantee the data consistency, the upper layer (e.g. DCM, PduRouter or AUTOSAR COM) must lock this memory area until the confirmation notification

**[SWS\_CanTp\_00299]** ⌈When the upper layer calls this function for an N-SDU without MetaData, only the data length information of the structure indicated by PduInfoPtr has to be used. Its value indicates the payload length of the N-SDU,

For an N-SDU with MetaData, besides the length information also the MetaData provided via the PduInfoPtr is relevant. To obtain actual Tx data, the CAN Transport

**[SWS\_CanTp\_00321]** ⌈If DET is enabled the function CanTp\_Transmit shall rise CANTP\_E\_PARAM\_POINTER error if the argument *PduInfoPtr* is a NULL pointer

Layer shall call the PduR\_CanTpCopyTxData service. ⌋ ( )

*Syntax:* Std\_ReturnType CanTp\_CancelTransmit( PduIdType TxPduId

communication module.

transmission by calling CanTp\_Transmit service.

*Reentrancy:* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in):* TxPduId Identification of the PDU to be cancelled.

module.

Std\_ReturnType E\_OK: Cancellation was executed successfully by the

E\_NOT\_OK: Cancellation was rejected by the destination

destination module.

*Description:* Requests cancellation of an ongoing transmission of a PDU in a lower layer

This service cancels the transmission of an N-SDU that has already requested for

**[SWS\_CanTp\_00254]** ⌈If development error detection is enabled the function CanTp\_CancelTransmit shall check the validity of TxPduId parameter. If the parameter value is invalid, the CanTp\_CancelTransmit function shall raise the development error CANTP\_E\_PARAM\_ID and return E\_NOT\_OK (see

If the parameter value indicates a cancel transmission request for an N-SDU that it is not on transmission process the CanTp module shall report a runtime error code CANTP\_E\_OPER\_NOT\_SUPPORTED to the Default Error Tracer and the service

which is to be transmitted.

and return without any action. ⌋ ( )

*Service name:* CanTp\_CancelTransmit

)

None

<span id="page-54-0"></span>**8.3.5 CanTp\_CancelTransmit**

**[SWS\_CanTp\_00246]** ⌈

*Service ID[hex]:* 0x4a

*Parameters (out):* None

SWS\_CanTp\_00294).

shall return E\_NOT\_OK.⌋ ( )

SDU if the service returns E\_OK. ⌋ ( )

*Parameters (inout):*

*Return value:*

⌋ ()

*Sync/Async:* Synchronous

55 of 94 Document ID 014: AUTOSAR\_SWS\_CANTransportLayer - AUTOSAR confidential -

**[SWS\_CanTp\_00256]** ⌈The CanTp shall abort the transmission of the current N-

<span id="page-55-1"></span>**[SWS\_CanTp\_00255]** ⌈If the CanTp\_CancelTransmit service has been successfully executed the CanTp shall call the PduR\_CanTpTxConfirmation with notification result

Std\_ReturnType E\_OK: Cancellation was executed successfully by the

E\_NOT\_OK: Cancellation was rejected by the destination

destination module.

The service CanTp\_CancelReceive cancels the reception of an N-SDU initiated by the reception of a First Frame and consequently calls of PduR\_StartOfReception. When the function returns, no reception is in progress anymore with the given N-SDU

**[SWS\_CanTp\_00260]** ⌈If development error detection is enabled the function CanTp\_CancelReceive shall check the validity of RxPduId parameter. If the parameter value is invalid, the CanTp\_CancelReceive function shall raise the development error CANTP\_E\_PARAM\_ID and return E\_NOT\_OK (see

If the parameter value indicates a cancel reception request for an N-SDU that it is not on reception process the CanTp module shall report the runtime error code CANTP\_E\_OPER\_NOT\_SUPPORTED to the Default Error Tracer and the service

**[SWS\_CanTp\_00261]** ⌈The CanTp shall abort the reception of the current N-SDU if

**[SWS\_CanTp\_00262]** ⌈The CanTp shall reject the request for receive cancellation in case of a Single Frame reception or if the CanTp is in the process of receiving the last Consecutive Frame of the N-SDU (i.e. the service is called after N-Cr timeout is

*Description:* Requests cancellation of an ongoing reception of a PDU in a lower layer transport

module.

E\_NOT\_OK. ⌋ ( )

<span id="page-55-0"></span>**8.3.6 CanTp\_CancelReceive**

*Service name:* CanTp\_CancelReceive

)

None

protocol module.

*Syntax:* Std\_ReturnType CanTp\_CancelReceive( PduIdType RxPduId

*Parameters (in):* RxPduId Identification of the PDU to be cancelled.

**[SWS\_CanTp\_00257]** ⌈

*Service ID[hex]:* 0x4c

*Parameters (out):* None

SWS\_CanTp\_00294).

shall return E\_NOT\_OK. ⌋ ( )

the service returns E\_OK. ⌋ ( )

*Parameters (inout):*

*Return value:*

⌋ ()

identifier.

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

56 of 94 Document ID 014: AUTOSAR\_SWS\_CANTransportLayer - AUTOSAR confidential -

started for the last Consecutive Frame). In this case the CanTp shall return

**[SWS\_CanTp\_00263]** ⌈If the CanTp\_CancelReceive service has been successfully executed the CanTp shall call the PduR\_CanTpRxIndication with notification result

E\_NOT\_OK. ⌋ ( )

E\_NOT\_OK. ⌋ ( )

**[SWS\_CanTp\_00302]** ⌈

*Service ID[hex]:* 0x4b

*Parameters (out):* None

parameter is set to TRUE).

*Parameters (in):*

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

<span id="page-56-0"></span>**8.3.7 CanTp\_ChangeParameter**

*Service name:* CanTp\_ChangeParameter

)

None

*Syntax:* Std\_ReturnType CanTp\_ChangeParameter( PduIdType id,

uint16 value

TPParameterType parameter,

parameter ID of the parameter that shall be changed.

value The new value of the parameter.

*Return value:* Std\_ReturnType E\_OK: The parameter was changed successfully.

Implementation of this service depends on the configuration parameter

*CanTpChangeParameterApi* (i.e. the service shall be implemented when the

parameter BS and STmin associated to each received N-SDU.

E\_NOT\_OK and no parameter value is changed ⌋ ( )

*Description:* Request to change a specific transport protocol parameter (e.g. block size).

The service CanTp\_ChangeParameter is used to change the value of the reception

**[SWS\_CanTp\_00303]** ⌈A parameter change is only possible if the related N-SDU is not in the process of reception – i.e. a change of parameter value it is not possible after reception of FF until indication for last CF reception of the related N-SDU. ⌋ ( )

**[SWS\_CanTp\_00304]** ⌈If the change of a parameter is requested for an N-SDU that is on reception process the service CanTp\_ChangeParameter immediately returns

**[SWS\_CanTp\_00338]** ⌈ When CanTp\_ChangeParameter is called for an N-SDU with MetaData (indicating a generic connection), the change shall be applied to all

generic connections, so that it is used for all following receptions. ⌋ ()

id Identification of the PDU which the parameter change shall affect.

E\_NOT\_OK: The parameter change was rejected.

57 of 94 Document ID 014: AUTOSAR\_SWS\_CANTransportLayer - AUTOSAR confidential -

**[SWS\_CanTp\_00305]** ⌈If development error detection is enabled, the function CanTp\_ChangeParameter shall check the validity of function parameters (Identifier, Parameter and requested value). If any of the parameter value is invalid, the CanTp\_ChangeParameter function shall raise the development error

CANTP\_E\_PARAM\_ID and return E\_NOT\_OK (see SWS\_CanTp\_00294). ⌋ ( )

TPParameterType parameter,

STmin).

Implementation of this service depends on the configuration parameter

*Parameters (out):* value Pointer where the parameter value will be provided.

id Identifier of the received N-SDU on which the reception

E\_NOT\_OK: request is not accepted.

parameter Specify the parameter to which the value has to be read (BS or

parameter are read.

*Description:* This service is used to read the current value of reception parameters BS and

*CanTpReadParameterApi* (i.e. the service shall be implemented when the parameter

**[SWS\_CanTp\_00324]** ⌈If development error detection is enabled the function CanTp\_ReadParameter shall check the validity of function parameters (Id and Parameter). If any of the parameter value is invalid, the CanTp\_ReadParameter function shall raise the development error CANTP\_E\_PARAM\_ID and return

<span id="page-57-0"></span>**8.3.8 CanTp\_ReadParameter**

*Service name:* CanTp\_ReadParameter

)

None

E\_NOT\_OK (see SWS\_CanTp\_00294). ⌋ ( )

*Syntax:* Std\_ReturnType CanTp\_ReadParameter( PduIdType id,

uint16\* value

*Return value:* Std\_ReturnType E\_OK: request is accepted.

STmin for a specified N-SDU.

**[SWS\_CanTp\_00323]** ⌈

*Service ID[hex]:* 0x0b

*Parameters (in):*

is set to TRUE).

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

58 of 94 Document ID 014: AUTOSAR\_SWS\_CANTransportLayer - AUTOSAR confidential -

59 of 94 Document ID 014: AUTOSAR\_SWS\_CANTransportLayer - AUTOSAR confidential -

*Description:* Indication of a received PDU from a lower layer communication interface module.

PduInfoPtr Contains the length (SduLength) of the received PDU, a pointer to a

buffer (SduDataPtr) containing the PDU, and the MetaData related to

<span id="page-58-0"></span>**8.3.9 Main Function**

**[SWS\_CanTp\_00213]** ⌈

*Service ID[hex]:* 0x06

⌋ ()

scheduling)

*Service name:* CanTp\_MainFunction

)

<span id="page-58-1"></span>**8.4 Call-back notifications**

<span id="page-58-2"></span>**8.4.1 CanTp\_RxIndication**

*Service name:* CanTp\_RxIndication

)

None

*Syntax:* void CanTp\_RxIndication(

**[SWS\_CanTp\_00214]** ⌈

*Service ID[hex]:* 0x42

*Parameters (out):* None *Return value:* None

*Parameters (in):*

*Parameters (inout):*

*Sync/Async:* Synchronous

*Syntax:* void CanTp\_MainFunction( void

*Description:* The main function for scheduling the CAN TP.

N\_Cr and STMmin. ⌋ (SRS\_BSW\_00424, SRS\_BSW\_00373)

configuration parameter CanTpMainFunctionPeriod. ⌋ ( )

in handling of CAN TP timeouts N\_As, N\_Bs, N\_Cs, N\_Ar, N\_Br,

The following is a list of functions provided for lower layer modules.

PduIdType RxPduId,

RxPduId ID of the received PDU.

this PDU.

const PduInfoType\* PduInfoPtr

*Reentrancy:* Reentrant for different PduIds. Non reentrant for the same PduId.

**[SWS\_CanTp\_00300]** ⌈The function CanTp\_MainFunction is affected by

**[SWS\_CanTp\_00164]** ⌈The main function for scheduling the CAN TP (Entry point for

The main function will be called by the Schedule Manager or by the Free Running Timer module according of the call period needed. CanTp\_MainFunction is involved

⌋ ()

PDU.

corresponding CAN Transport Layer.

and return without any action. ⌋ ( )

<span id="page-59-0"></span>**8.4.2 CanTp\_TxConfirmation**

*Service name:* CanTp\_TxConfirmation

)

None

*Syntax:* void CanTp\_TxConfirmation(

PduIdType TxPduId, Std\_ReturnType result

*Reentrancy:* Reentrant for different PduIds. Non reentrant for the same PduId.

PDU, or the failure to transmit a PDU.

result E\_OK: The PDU was transmitted.

TxPduId ID of the PDU that has been transmitted.

*Description:* The lower layer communication interface module confirms the transmission of a

The CanIf module shall call the function CanTp\_TxConfirmation after the TP related

**[SWS\_CanTp\_00236]** ⌈The function CanTp\_TxConfirmation shall be callable in

CAN Frame (SF, FF, CF, FC) has been transmitted through the CAN network.

interrupt context (it could be called from the CAN transmit interrupt). ⌋ ( )

In this chapter, all interfaces required from other modules are listed.

E\_NOT\_OK: Transmission of the PDU failed.

**[SWS\_CanTp\_00215]** ⌈

*Service ID[hex]:* 0x40

*Parameters (out):* None *Return value:* None

<span id="page-59-1"></span>**8.5 Expected Interfaces**

*Parameters (in):*

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous

60 of 94 Document ID 014: AUTOSAR\_SWS\_CANTransportLayer - AUTOSAR confidential -

The CanIf module shall call this function after a successful reception of a Rx CAN L-

The data will be copied by the CanTp via the PDU structure PduInfoType. In this

Note that PduInfoPtr contains also the MetaData in case of dynamic Rx N-PDUs.

**[SWS\_CanTp\_00322]** ⌈If DET is enabled the function CanTp\_RxIndication shall rise CANTP\_E\_PARAM\_POINTER error if the argument PduInfoPtr is a NULL pointer

**[SWS\_CanTp\_00235]** ⌈The function CanTp\_RxIndication shall be callable in

interrupt context (it could be called from the CAN receive interrupt). ⌋ ( )

case the L-PDU buffers are not global and are therefore distributed in the

<span id="page-60-0"></span>**8.5.1 Mandatory Interfaces**

functionality of the module.

*API function Description*

CanIf\_Transmit Requests transmission of a PDU.

**[SWS\_CanTp\_00216]** ⌈

⌋ ()

⌋ ()

<span id="page-60-1"></span>**8.5.2 Optional Interfaces**

functionality of the module.

*API function Description*

**[SWS\_CanTp\_00217]** ⌈

This chapter defines all interfaces, which are required, in order to fulfill the core

Det\_ReportRuntimeError Service to report runtime errors. If a callout has been configured then

PduR\_CanTpCopyRxData This function is called to provide the received data of an I-PDU segment

PduR\_CanTpCopyTxData This function is called to acquire the transmit data of an I-PDU segment

PduR\_CanTpRxIndication Called after an I-PDU has been received via the TP API, the result

with TpSduLength equal to 0. PduR\_CanTpTxConfirmation This function is called after the I-PDU has been transmitted on its

This chapter defines the interface, which is required, in order to fulfill the optional

PduR\_CanTpStartOfReception This function is called at the start of receiving an N-SDU. The N-SDU

Each call to this function provides the next part of the I-PDU data. The size of the remaining buffer is written to the position indicated by

data is written to the position indicated by availableDataPtr.

indicates whether the transmission was successful or not.

might be fragmented into multiple N-PDUs (FF with one or more following CFs) or might consist of a single N-PDU (SF). The service shall provide the currently available maximum buffer size when invoked

network, the result indicates whether the transmission was successful

Each call to this function provides the next part of the I-PDU data unless retry->TpDataState is TP\_DATARETRY. In this case the function restarts to copy the data beginning at the offset from the current position indicated by retry->TxTpDataCnt. The size of the remaining

this callout shall be called.

(N-PDU) to the upper layer.

bufferSizePtr.

(N-PDU).

or not.

Det\_ReportError Service to report development errors.

61 of 94 Document ID 014: AUTOSAR\_SWS\_CANTransportLayer - AUTOSAR confidential -

<span id="page-61-0"></span>**9 Sequence diagrams**

- All input parameters are OK;

API possibilities.

<span id="page-61-2"></span>**9.1.1 Assumptions**

<span id="page-61-3"></span>**9.1.2 Sequence diagram**

Comment:

Upper layer can not provide any buffer. So the BUFREQ\_E\_NOT\_OK value is returned. The CanTp ends the CanTp\_RxIndication function without copying any data.

<span id="page-61-4"></span>**9.1.3 Transition description**

62 of 94 Document ID 014: AUTOSAR\_SWS\_CANTransportLayer - AUTOSAR confidential -

**Note**: This sequence diagram demonstrates the working of the CAN\_Tp module only. However, if the whole system is considered during such reception, more modules are involved. Since this reception can be triggered in the context of CAN ISR, the

The goal of this chapter is to make it easier to understand the CAN Transport Layer by describing most of the more frequent and complicated use cases. Thus, the following diagram sequences are not exhaustive and do not reflect all the specified

:CanTp

Comment:

datalength.

When the lower layer receives a frame (here a single frame), it notifies CanTp with CanTp\_RxIndication callback. CanTpRxPduId represents the ID of L-PDU that has been received, and CanTpRxPduPtr point to the L-PDU payload and the L-PDU

CanTp\_RxIndication(PduIdType, const PduInfoType\*)

<span id="page-61-1"></span>**9.1 SF N-SDU received and no buffer available.**

- Upper layer can not make an Rx buffer available.

«interface» «module»

PduR\_CanTpStartOfReception(PduIdType, PduLengthType, PduLengthType\*)

CAN\_Tp operation should be as short as possible.

- The N-SDU data length fits into the associated N-PDU;

Comment:

The CAN Transport Layer does an ID translation and extract the useful data length

from the N-PDU payload. Then it asks its upper layer to provide a buffer for this incoming data with PduR\_CanTpStartOfReception call. TpSduLength is set to SF\_DL (extract from the N-PCI field). It indicates the overall amount of bytes to be received.

AUTOSAR CP Release 4.3.1

«module» CanIf

When the lower layer receives a frame (here a single frame), it notifies CanTp by means of a CanTp\_RxIndication callback. RxPduId represents the ID of L-PDU that has been received, and PduInfoPtr indicates the L-PDU payload and the L-PDU data length.

The CAN Transport Layer performs an ID translation and extracts the useful data length from the N-PDU payload. It then asks its upper layer to make a buffer available for this incoming data with a PduR\_CanTpStartOfReception

TpSduLength is set to SF\_DL (extracted from the N-PCI field). It indicates the overall amount of bytes to be

The upper layer cannot make any buffer available, so the

The CanTp ends the CanTp\_RxIndication function without

BUFREQ\_E\_NOT\_OK value is returned.

*Transition Name Description*

callback.

received.

copying any data.

CanTp\_RxIndication

PduR\_CanTpStartOfRe

 TpSduLength, bufferSizePtr

 RxPduId, PduInfoPtr

ception( id, info,

(

)

)

3 BUFREQ\_E\_NOT\_OK

1

2

63 of 94 Document ID 014: AUTOSAR\_SWS\_CANTransportLayer - AUTOSAR confidential -

64 of 94 Document ID 014: AUTOSAR\_SWS\_CANTransportLayer - AUTOSAR confidential -

**Note**: This sequence diagram demonstrates the working of the CAN\_Tp module only. However, if the whole system is considered during such reception, more modules are involved. Since this reception can be triggered in the context of CAN ISR, the

CAN\_Tp operation should be as short as possible.

<span id="page-63-0"></span>**9.2 Successful SF N-PDU reception**

- The SF N-PDU is successfully received.

- The N-SDU data length fits into the associated N-PDU;

- All input parameters are OK;

<span id="page-63-1"></span>**9.2.1 Assumptions**

<span id="page-63-2"></span>**9.2.2 Sequence diagram**

When the lower layer receives a frame (here a single frame), it notifies CanTp by means of a CanTp\_RxIndication callback. RxPduId represents the ID of the L-PDU that has been received, and PduInfoPtr indicates the L-PDU payload and the L-PDU data length.

The CAN Transport Layer performs an ID translation and extracts the useful data length from the N-PDU payload. It then asks its upper layer to make a buffer available for this incoming data with a PduR\_CanTpStartOfReception

TpSduLength is set to SF\_DL (extracted from the N-PCI field). It indicates the overall amount of bytes to be

The upper layer copies the received N-PDU payload into

When the copy is complete, an Rx indication is sent to the

<span id="page-64-0"></span>**9.2.3 Transition description**

(

)

)

a( id, info,

)

)

<span id="page-64-2"></span>**9.3.1 Assumptions**

ion ( id, result

CanTp\_RxIndication

PduR\_CanTpStartOfRe

PduR\_CanTpCopyRxDat

bufferSizePtr

<span id="page-64-1"></span>**9.3 Transmit request of SF N-SDU**

- All input parameters are OK;

PduR\_CanTpRxIndicat

 TpSduLength, bufferSizePtr

 RxPduId, PduInfoPtr

ception( id, info,

1

2

4

5

*Transition Name Description*

callback.

received. <sup>3</sup> BUFREQ\_OK Upper layer allocates and locks the required Rx buffer.

the buffer.

6 CanTp ends the CanTp\_RxIndication function.

- The N-SDU data length fits into the associated N-PDU;

- The transmission is successfully processed.

Then returns BUFREQ\_OK.

upper layer. The result is set to E\_OK.

65 of 94 Document ID 014: AUTOSAR\_SWS\_CANTransportLayer - AUTOSAR confidential -

<span id="page-65-0"></span>**9.3.2 Sequence diagram**

66 of 94 Document ID 014: AUTOSAR\_SWS\_CANTransportLayer - AUTOSAR confidential -

The PDU Router needs to transmit an I-PDU that requires transport protocol functionality and whose data can be refers to with the data structure information PduInfoPtr

So the PduR translates the I-PDU identifier to find which transport layer to use (CanTp, LinTp or FrTp), and what the associate N-SDU identifier is (identifier translation). Then PduR calls the CanTp's primitive CanTp\_Transmit.

- Launches an internal transmit task with parameters:

Note: only the length information within the PduInfoPtr structure shall be analyzed. The pointer to the payload

The value E\_OK is returned to indicate to the upper layer

The PduR\_CanTpCopyTxData is called to copy segment

The CanTp performs a translation of the TxPduId. In case of extended addressing format, it concatenates the N-SDU payload with the N\_TA value, to perform a transmit

Notifies the PDU Router that the N-SDU has been successfully transmitted. Consequently, the PduInfoType

(see definition of type: Std\_PduInfoType).

identifier, N\_TA value, and so on)

that the transmit request is accepted.

request on the CanIf module.

structure has to be unlocked. Result is set to E\_OK.

The N-PDU is successfully transmitted.

The upper layer locks the required Tx buffer.

TxPduId and PduInfoPtr.

data shall be discarded.

data.

4 BUFREQ\_OK Upper layer copy data, then returns BUFREQ\_OK.

6 E\_OK The CanIf module can process the transmit request.

This function shall perform these following steps: - Validates input parameters and resource availability - Searches out the useful information to process the transmit request in the configuration set of this CanTp entity (e.g. SF/FF/CF N-PDU identifier, FC N-PDU

67 of 94 Document ID 014: AUTOSAR\_SWS\_CANTransportLayer - AUTOSAR confidential -

<span id="page-66-0"></span>**9.3.3 Transition description**

)

a ( id, info, retry,

)

)

n(

)

2 E\_OK

CanTp\_Transmit( TxPduId, PduInfoPtr

PduR\_CanTpCopyTxdat

availableDataPtr

CanTp\_TxConfirmatio

PduR\_CanTpTxConfirm

CanIf\_Transmit( TxPduId, PduInfoPtr

 TxPduId, result )

ation ( id, result

1

3

5

7

8

*Transition Name Description*

68 of 94 Document ID 014: AUTOSAR\_SWS\_CANTransportLayer - AUTOSAR confidential -

<span id="page-67-0"></span>**9.4 Transmit request of larger N-SDU**

- The transmission is successfully processed.

- The N-SDU data length does not fit into the associated N-PDU;

- All input parameters are OK;

<span id="page-67-1"></span>**9.4.1 Assumptions**

<span id="page-68-0"></span>**9.4.2 Sequence diagram**

69 of 94 Document ID 014: AUTOSAR\_SWS\_CANTransportLayer - AUTOSAR confidential -

The PDU Router needs to transmit an I-PDU that requires transport protocol functionality and whose data refers to with the data structure information PduInfoPtr (see

So the PduR translates the I-PDU identifier to find which transport layer to use (CanTp, LinTp or FrTp), and what the associate N-SDU identifier is (identifier translation). Then PduR calls the CanTp's primitive CanTp\_Transmit.

- Launches an internal transmit task with parameters:

Note: only the length information within the PduInfoPtr structure shall be analyzed. The pointer to the payload

Upon successful return of the call, the upper layer locks

The PduR\_CanTpCopyTxData is called. The upper layer

Within the task, CanTp calls the CAN Interface by using CanIf\_Transmit, where TxPduId identifies the L-SDU (a translation has to be preformed between the N-SDU Id used by CanTp and the L-SDU Id used by CAN Interface),

CanTp awaits a confirmation from the CAN Interface

For each consecutive frame CanTp asks the PDU Router

When all data have been sent, or when an error occurs,

transmission is confirmed, and result indicates if

transmission has been completed or not.

PduR\_CanTpTxConfirmation. Id identify the N-SDU which

copies segment data into the destination buffer.

and PduInfoPtr indicator data and their length.

This function shall perform these following steps: - Validates input parameters and resource availability - Searches out the useful information to process the transmit request in the configuration set of this CanTp entity (e.g. SF/FF/CF N-PDU identifier, FC N-PDU

definition of type: PduInfoType).

identifier, N\_TA value, and so on)

TxPduId and PduInfoPtr.

data shall be discarded.

the required Tx buffer.

(CanTp\_TxConfirmation)

to provide new data to be sent.

CanTp notifies PDU Router with

<sup>2</sup> E\_OK The upper layer allocates and locks the required Tx buffer. Then returns E\_OK.

70 of 94 Document ID 014: AUTOSAR\_SWS\_CANTransportLayer - AUTOSAR confidential -

<span id="page-69-0"></span>**9.4.3 Transition description**

)

a ( id, info, retry,

)

)

n(

)

)

)

ation ( id, result

a ( id, info, retry,

CanTp\_Transmit ( TxPduId, PduInfoPtr

PduR\_CanTpCopyTxDat

availableDataPtr

CanTp\_TxConfirmatio

PduR\_CanTpCopyTxDat

availableDataPtr

PduR\_CanTpTxConfirm

 TxPduId, result

CanIf\_Transmit ( TxPduId, PduInfoPtr

1

3

4

5

6

7

*Transition Name Description*

71 of 94 Document ID 014: AUTOSAR\_SWS\_CANTransportLayer - AUTOSAR confidential -

<span id="page-70-0"></span>**9.5 Large N-SDU Reception**

- All input parameters are OK;

- Reception is successfully processed.

- The N-SDU data length does not fit into the associated N-PDU;

<span id="page-70-1"></span>**9.5.1 Assumptions**

<span id="page-71-0"></span>**9.5.2 Sequence diagram**

72 of 94 Document ID 014: AUTOSAR\_SWS\_CANTransportLayer - AUTOSAR confidential -

CAN Tp operation should be as short as possible.

**Note** : This sequence diagram demonstrates the working of the CAN\_Tp module only. However, if the whole system is considered in such reception, more modules are involved. Since this reception can be triggered in the context of a CAN ISR, the

When the CAN Interface receives a frame (here a first frame), it notifies CanTp by means of a CanTp\_RxIndication callback. RxPduId represents the ID of L-PDU that has been received and PduInfoPtr indicates

CanTp ask PDU Router to make a buffer available for incoming data with PduR\_CanTpStartOfReception

Check connection acceptance and prepare FC

CanTp activates a task for sending an FC with a Flow

When the CAN Interface receives a frame (here a consecutive frame), CAN Interface notifies CanTp by means of a CanTp\_RxIndication callback. RxPduId represents the ID of the CAN frame that has been received and PduInfoPtr indicates payload to the L-SDU.

CanTp shall verify the sequence number and if correct, it

- Normal Case: the received consecutive frame is not the last one. CanTp forwards received data to the upper layer.

When flow control needs to be sent, the CanTp cyclical task should call the CAN Interface by using CanIf\_Transmit and wait confirmation from the CAN

Flow control can be either ContinueToSend or Wait, depending on the available buffer in the upper layer.

- Last CF Received: this consecutive frame is the last (Total length information was, as parameter, in the first

frame). CanTp shall notify PDU Router with

PduR\_CanTpRxIndication callback.

payload and L-SDU datalength to the L-SDU.

Status set to ContinueToSend. (see step 8.)

asks the PduR to copy the data.

Three cases can apply :

73 of 94 Document ID 014: AUTOSAR\_SWS\_CANTransportLayer - AUTOSAR confidential -

Interface.

<span id="page-72-0"></span>**9.5.3 Transition description**

(

)

)

(

)

a( id, info,

)

Or

)

ion ( id, result

CanTp\_RxIndication

PduR\_CanTpStartOfRe

CanTp\_RxIndication

PduR\_CanTpCopyRxDat

bufferSizePtr

PduR\_CanTpRxIndicat

 RxPduId, PduInfoPtr

 TpSduLength, bufferSizePtr

 RxPduId, PduInfoPtr

ception( id, info,

1

2

3

4

5

6

7

8

*Transition Name Description*

callback.

parameters.

<span id="page-73-0"></span>**10 Configuration specification**

CAN Transport Layer.

Protocol. ⌋ (SRS\_BSW\_00159)

*SWS\_BSWGeneral.*

<span id="page-73-1"></span>**10.1 How to read this chapter**

This chapter defines configuration parameters and their clustering into containers. In

Chapter [10.2](#page-74-0) specifies the structure (containers) and the parameters of the module

Chapter [10.3](#page-92-0) specifies published information for the module CAN Transport Layer

**[SWS\_CanTp\_00146]** ⌈The listed configuration items can be derived from a network description database, which is based on the EcuConfigurationTemplate. The configuration tool should extract all information to configure the CAN Transport

**[SWS\_CanTp\_00147]** ⌈The consistency of the configuration must be checked by the

For details refer to the chapter 10.1 "Introduction to configuration specification" in

order to support the specification, Chapter [10.1](#page-73-1) describes fundamentals.

configuration tool at configuration time. ⌋ (SRS\_BSW\_00167)

74 of 94 Document ID 014: AUTOSAR\_SWS\_CANTransportLayer - AUTOSAR confidential -

75 of 94 Document ID 014: AUTOSAR\_SWS\_CANTransportLayer - AUTOSAR confidential -

<span id="page-74-0"></span>**10.2 Containers and configuration parameters**

(29 or 11 bit), or when the NPdu has MetaData. ⌋ ()

*Container Name Multiplicity Scope / Dependency* 

*SWS Item* **ECUC\_CanTp\_00306 :** 

*SWS Item* **ECUC\_CanTp\_00290 :** 

*SWS Item* **ECUC\_CanTp\_00240 :**  *Name* CanTpMainFunctionPeriod

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_CanTp\_00304 :**  *Name* CanTpMaxChannelCnt

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Container Name* CanTpConfig

*Parent Container* CanTpConfig

*Module Name CanTp*

*Post-Build Variant Support* true

<span id="page-74-1"></span>**10.2.1 CanTp**

*Included Containers* 

<span id="page-74-2"></span>**10.2.2 CanTpConfig**

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Range* ]0 .. INF[

*Scope / Dependency* scope: ECU

meanings of the parameters are described in Chapters [7](#page-24-0) and [8.](#page-50-0)

The following chapters summarize all configuration parameters. The detailed

**[SWS\_CanTp\_00328]** ⌈The same NPdu may only be referenced by more than one NSdu (RxNSdu or TxNSdu, via CanTpRxNPdu, CanTpTxFcNPdu, CanTpTxNPdu, or CanTpRxFcNPdu), when either the NSdu has addressing format extended or mixed

*Module Description* Configuration of the CanTp (CAN Transport Protocol) module.

CanTpConfig 1 This container contains the configuration parameters and sub

CanTpGeneral 1 This container contains the general configuration parameters of the CanTp module.

*Description* This container contains the configuration parameters and sub containers of

*Description* Allow to configure the time for the MainFunction (as float in seconds). The

the periodic task were CanTp Main function is called.

the AUTOSAR CanTp module.

containers of the AUTOSAR CanTp module.

CanTpMainFunctionPeriod should be assigned a value which is optimal regarding all of the timers configured for CanTp in TX and RX data transfer i.e. the differences from the configured timing should be as small as possible. Please note: This period shall be the same as call cycle time of

*Supported Config Variants* VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

*Parent Container* CanTpConfig

*Type* EcucIntegerParamDef

*Multiplicity* 0..1

*Range* 0 ..

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Default value* --

*Multiplicity Configuration* 

*Post-Build Variant* 

*Included Containers* 

<span id="page-75-0"></span>**10.2.3 CanTpGeneral**

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* false

*Class* 

*Description* Maximum number of channels. This parameter is needed only in case of

*Pre-compile time* X All Variants

CanTpChannel 1..\* This container contains the configuration parameters of the CanTp channel.

*Description* This container contains the general configuration parameters of the CanTp

CanTp\_ChangeParameterRequest Api for this Module.

 true: detection and notification is enabled. false: detection and notification is disabled.

18446744073709551615

*Value Configuration Class Pre-compile time* X All Variants

*Container Name Multiplicity Scope / Dependency* 

module.

*Description* This parameter, if set to true, enables the

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* Switches the development error detection and notification on or off.

*SWS Item* **ECUC\_CanTp\_00278 :** 

*SWS Item* **ECUC\_CanTp\_00299 :**  *Name* CanTpChangeParameterApi

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_CanTp\_00239 :**  *Name* CanTpDevErrorDetect

*Type* EcucBooleanParamDef

*Container Name* CanTpGeneral

*Parent Container* CanTpGeneral

*Scope / Dependency* scope: local

*Parent Container* CanTpGeneral

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

post-build loadable implementation using static memory allocation.

76 of 94 Document ID 014: AUTOSAR\_SWS\_CANTransportLayer - AUTOSAR confidential -

*Post-Build Variant Value* false

*Multiplicity* 0..1

*Default value* false

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* CanTpGeneral

*Scope / Dependency* scope: local

*Parent Container* CanTpGeneral

*Multiplicity* 0..1

*Default value* true

*Multiplicity* 0..1

*Default value* false

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_CanTp\_00305 :** 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_CanTp\_00303 :** 

*Type* EcucBooleanParamDef

*Name* CanTpGenericConnectionSupport

*Name* CanTpFlexibleDataRateSupport

*Description* Enable support for CAN FD frames.

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_CanTp\_00302 :**  *Name* CanTpDynIdSupport *Parent Container* CanTpGeneral

*Type* EcucBooleanParamDef

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* Enable support for dynamic ID handling via N-PDU MetaData.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Enable support for the handling of generic connections using N-SDUs with MetaData. Requires CanTpDynIdSupport.

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Pre-compile time* X All Variants

77 of 94 Document ID 014: AUTOSAR\_SWS\_CANTransportLayer - AUTOSAR confidential -

dependency: Requires CanTpDynIdSupport.

*SWS Item* **ECUC\_CanTp\_00298 :**  *Name* CanTpPaddingByte *Parent Container* CanTpGeneral

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_CanTp\_00300 :**  *Name* CanTpReadParameterApi

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_CanTp\_00283 :**  *Name* CanTpVersionInfoApi *Parent Container* CanTpGeneral

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_CanTp\_00288 :** 

channel.

*Container Name* CanTpChannel

*Multiplicity* 1

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* CanTpGeneral

*Scope / Dependency* scope: local

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Scope / Dependency* 

*No Included Containers* 

<span id="page-77-0"></span>**10.2.4 CanTpChannel**

*Multiplicity* true

*Multiplicity Configuration* 

*Configuration Parameters* 

*Post-Build Variant* 

*Class* 

*Default value* false *Post-Build Variant Value* false

*Description* Used for the initialization of unused bytes with a certain value

<span id="page-77-1"></span>*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* The function CanTp\_GetVersionInfo is configurable (On/Off) by this

*Link time* -- *Post-build time* --

configuration parameter.

*Value Configuration Class Pre-compile time* X All Variants

*Description* This parameter, if set to true, enables the CanTp\_ReadParameterApi for

*Value Configuration Class Pre-compile time* X All Variants

this module.

*Value Configuration Class Pre-compile time* X All Variants

78 of 94 Document ID 014: AUTOSAR\_SWS\_CANTransportLayer - AUTOSAR confidential -

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

*Description* This container contains the configuration parameters of the CanTp

*Link time* --

79 of 94 Document ID 014: AUTOSAR\_SWS\_CANTransportLayer - AUTOSAR confidential -

*Description* Sets the number of N-PDUs the CanTp receiver allows the sender to send,

*Link time* --

*SWS Item* **ECUC\_CanTp\_00289 :**  *Name* CanTpChannelMode *Parent Container* CanTpChannel

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_CanTp\_00137 :** 

*SWS Item* **ECUC\_CanTp\_00276 :** 

*Type* EcucIntegerParamDef

specification.

*Container Name* CanTpRxNSdu

*Container Name Multiplicity Scope / Dependency* 

*Multiplicity* 1

*Post-Build Variant Value* false

*Included Containers* 

CanTpRxNSdu 0..\*

CanTpTxNSdu 0..\*

<span id="page-78-0"></span>**10.2.5 CanTpRxNSdu**

*Description* 

*Class* 

*Post-Build Variant* 

*Multiplicity* true

*Name* CanTpBs *Parent Container* CanTpRxNSdu

*Multiplicity* 0..1

*Range* 0 .. 255 *Default value* -- *Post-Build Variant* true

*Multiplicity Configuration* 

*Configuration Parameters* 

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*Description* The CAN Transport Layer supports half and full duplex channel modes.

*Range* CANTP\_MODE\_FULL\_DUPLEX Full duplex channel.

*Link time* -- *Post-build time* --

CANTP\_MODE\_HALF\_DUPLEX Half duplex channel.

ADDRESS\_EXTENSION\_8.

ADDRESS\_EXTENSION\_8.

The following parameters needs to be configured for each CAN N-SDU that the CanTp module receives via the

The following parameters needs to be configured for each CAN N-SDU that the CanTp module transmits via the CanTpChannel. This N-SDU consumes meta data items of type SOURCE\_ADDRESS\_16, TARGET\_ADDRESS\_16 and

The following parameters needs to be configured for each CAN N-SDU that the CanTp module receives via the CanTpChannel. This N-SDU

before waiting for an authorization to continue transmission of the following N-PDUs.For further details on this parameter value see ISO 15765-2

produces meta data items of type SOURCE\_ADDRESS\_16, TARGET\_ADDRESS\_16 and ADDRESS\_EXTENSION\_8.

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

CanTpChannel. This N-SDU produces meta data items of type SOURCE\_ADDRESS\_16, TARGET\_ADDRESS\_16 and

*Pre-compile time* X All Variants

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

is the elapsed time between the receiving indication of a FF or CF or the transmit confirmation of a FC, until the transmit request of the next FC.

*Description* Value in seconds of the performance requirement for (N\_Br + N\_Ar). N\_Br

*Description* Value in seconds of the N\_Ar timeout. N\_Ar is the time for transmission of a CAN frame (any N\_PDU) on the receiver side.

*Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Multiplicity* 

*Class* 

*Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Name* CanTpNar *Parent Container* CanTpRxNSdu

*Multiplicity* 0..1

*Default value* --

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*Range* [0 .. INF]

*Scope / Dependency* scope: local

*Name* CanTpNbr *Parent Container* CanTpRxNSdu

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Value* true

*Range* [0 .. INF]

*Scope / Dependency* scope: local

*Name* CanTpNcr *Parent Container* CanTpRxNSdu

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant* true

*Range* [0 .. INF]

*SWS Item* **ECUC\_CanTp\_00245 :** 

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_CanTp\_00279 :** 

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_CanTp\_00277 :** 

*Type* EcucFloatParamDef

80 of 94 Document ID 014: AUTOSAR\_SWS\_CANTransportLayer - AUTOSAR confidential -

*Description* Value in seconds of the N\_Cr timeout. N\_Cr is the time until reception of the next Consecutive Frame N\_PDU.

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

CANTP\_MIXED Mixed 11 bit addressing format CANTP\_MIXED29BIT Mixed 29 bit addressing format CANTP\_NORMALFIXED Normal fixed addressing format CANTP\_STANDARD Normal addressing format

*Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

Definition of Enumeration values:

*Description* Declares which communication addressing mode is supported for this RxNSdu.

CanTpNormalFixed to use normal fixed addressing format. CanTpMixed29Bit to use mixed 29 bit addressing format.

*Pre-compile time* X All Variants

*Description* Unique identifier user by the upper layer to call CanTp\_CancelReceive,

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

Definition of enumeration values:

CanTp\_ChangeParameter and CanTp\_ReadParameter.

*Range* CANTP\_EXTENDED Extended addressing format

*Link time* -- *Post-build time* --

CanTpStandard to use normal addressing format. CanTpExtended to use extended addressing format. CanTpMixed to use mixed 11 bit addressing format.

*Multiplicity* 

*Class* 

*Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Parent Container* CanTpRxNSdu

*Multiplicity* 1

*Post-Build Variant Value* false

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*SWS Item* **ECUC\_CanTp\_00281 :**  *Name* CanTpRxAddressingFormat

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_CanTp\_00301 :** 

*Name* CanTpRxNSduId *Parent Container* CanTpRxNSdu

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*Parent Container* CanTpRxNSdu

*SWS Item* **ECUC\_CanTp\_00249 :**  *Name* CanTpRxPaddingActivation

byte N-PDUs.

81 of 94 Document ID 014: AUTOSAR\_SWS\_CANTransportLayer - AUTOSAR confidential -

*Description* Defines if the receive frame uses padding or not. This parameter is restricted to 8

The N-PDU received uses padding for SF, FC and the last CF. (N-PDU length is

The N-PDU received does not use padding for SF, CF and the last CF. (N-PDU

Note: The mandatory mapping to the next higher valid DLC value for N-PDUs with

82 of 94 Document ID 014: AUTOSAR\_SWS\_CANTransportLayer - AUTOSAR confidential -

*Link time* --

CanTpOn:

CanTpOff:

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_CanTp\_00250 :**  *Name* CanTpRxTaType *Parent Container* CanTpRxNSdu

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_CanTp\_00251 :**  *Name* CanTpRxWftMax *Parent Container* CanTpRxNSdu

*Type* EcucIntegerParamDef

*Multiplicity* 0..1

*Default value* --

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*Range* 0 .. 65535

*Multiplicity* 1

*Post-Build Variant Value* true

*Multiplicity* 1

*Post-Build Variant Value* false

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency*  always ≥ 8 bytes in case of CAN 2.0)

length is dynamic - any valid DLC value).

*Range* CANTP\_OFF Padding is not used

*Link time* --

*Range* CANTP\_FUNCTIONAL Functional request type

*Link time* -- *Post-build time* --

*Description* Declares the communication type of this Rx N-SDU.

a length > 8 bytes is not affected by this parameter.

CANTP\_ON Padding is used

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

CANTP\_PHYSICAL Physical request type

*Pre-compile time* X All Variants

*Description* This parameter indicates how many Flow Control wait N-PDUs can be

transmitted inside the FC protocol data unit.

nodes, whereby the sender could be waiting continuously.

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

consecutively transmitted by the receiver. It is local to the node and is not

CanTpRxWftMax is used to avoid sender nodes being potentially hookedup in case of a temporarily reception inability on the part of the receiver

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Description* Sets the duration of the minimum time the CanTp sender shall wait

*Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

between the transmissions of two CF N-PDUs.

*Scope / Dependency* scope: local

*Name* CanTpSTmin *Parent Container* CanTpRxNSdu

*Multiplicity* 0..1

*Default value* --

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*Range* [0 .. INF]

*Scope / Dependency* scope: local

*Multiplicity* 1

*Scope / Dependency* 

*Included Containers* 

*Post-Build Variant Value* true

CanTpNSa 0..1

CanTpNTa 0..1

*SWS Item* **ECUC\_CanTp\_00241 :**  *Name* CanTpRxNSduRef *Parent Container* CanTpRxNSdu

*Type* Reference to [ Pdu ]

*Description* Reference to a Pdu in the COM-Stack.

*Container Name Multiplicity Scope / Dependency* 

*SWS Item* **ECUC\_CanTp\_00252 :** 

*Type* EcucFloatParamDef

*Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

AddressingFormat CANTP\_MIXED or CANTP\_MIXED29BIT.

This container is required for each RxNSdu and TxNSdu with RxTaType CANTP\_PHYSICAL and CanTpAddressingFormat CANTP\_EXTENDED. When DynIdSupport is enabled, this

CANTP\_MIXED29BIT. When DynIdSupport is enabled and GenericConnectionSupport is not enabled, this container is also required for each RxNSdu with AddressingFormat CANTP\_NORMALFIXED or CANTP\_MIXED29BIT.

This container is required for each RxNSdu and TxNSdu with AddressingFormat CANTP\_EXTENDED. When DynIdSupport is enabled, this container is also required for each RxNSdu with AddressingFormat CANTP\_NORMALFIXED or

CANTP\_MIXED29BIT. When DynIdSupport is enabled and GenericConnectionSupport is not enabled, this container is

container is also required for each TxNSdu with AddressingFormat CANTP\_NORMALFIXED or

For further details on this parameter value see ISO 15765-2 specification.

83 of 94 Document ID 014: AUTOSAR\_SWS\_CANTransportLayer - AUTOSAR confidential -

CanTpNAe 0..1 This container is required for each RxNSdu and TxNSdu with

also required for each TxNSdu with AddressingFormat CANTP\_NORMALFIXED or CANTP\_MIXED29BIT.

PDU. This N-PDU produces a meta data item of type

Each RxNsdu identifier is linked to only one SF/FF/CF N-PDU identifier. Nevertheless, in the case of extended or mixed addressing format, the same N-PDU identifier can be used for several N-SDU identifiers. The

distinction is made by the N\_TA or N\_AE value (first data byte

*Post-build time* X VARIANT-POST-BUILD

CAN\_ID\_32.

CAN\_ID\_32.

*Description* The N-PDU identifier attached to the RxNsdu is identified by

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

CanTpRxNSduId.

of SF or FF frames).

*Value Configuration Class Pre-compile time* X All Variants

*Description* Reference to a Pdu in the COM-Stack.

*Description* Used for grouping of the ID of a PDU and the Reference to a PDU. This N-

PDU consumes a meta data item of type CAN\_ID\_32.

Used for grouping of the ID of a PDU and the Reference to a PDU. This N-PDU consumes a meta data item of type

Used for grouping of the ID of a PDU and the Reference to a

CanTpRxNPdu 1

CanTpTxFcNPdu 0..1

*SWS Item* **ECUC\_CanTp\_00256 :** 

*SWS Item* **ECUC\_CanTp\_00258 :** 

*Container Name* CanTpRxNPdu

*Name* CanTpRxNPduId *Parent Container* CanTpRxNPdu

<span id="page-83-0"></span>**10.2.6 CanTpRxNPdu**

*Configuration Parameters*

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Scope / Dependency* 

*No Included Containers* 

<span id="page-83-1"></span>**10.2.7 CanTpTxFcNPdu**

*Configuration Parameters* 

*Post-Build Variant Value* true

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_CanTp\_00257 :**  *Name* CanTpRxNPduRef *Parent Container* CanTpRxNPdu

*Type* Reference to [ Pdu ]

*SWS Item* **ECUC\_CanTp\_00259 :**  *Container Name* CanTpTxFcNPdu

84 of 94 Document ID 014: AUTOSAR\_SWS\_CANTransportLayer - AUTOSAR confidential -

*Description* Used for grouping of the ID of a PDU and the Reference to a PDU. This N-PDU produces a meta data item of type CAN\_ID\_32.

85 of 94 Document ID 014: AUTOSAR\_SWS\_CANTransportLayer - AUTOSAR confidential -

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Value in second of the N\_As timeout. N\_As is the time for transmission of

a CAN frame (any N\_PDU) on the part of the sender.

*SWS Item* **ECUC\_CanTp\_00287 :** 

*Parent Container* CanTpTxFcNPdu

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Scope / Dependency* 

*No Included Containers* 

<span id="page-84-0"></span>**10.2.8 CanTpTxNSdu**

*Description* 

*Class* 

*Post-Build Variant* 

*Multiplicity* true

*Name* CanTpNas *Parent Container* CanTpTxNSdu

*Range* [0 .. INF]

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Post-Build Variant Value* true

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_CanTp\_00260 :**  *Name* CanTpTxFcNPduRef *Parent Container* CanTpTxFcNPdu

*Type* Reference to [ Pdu ]

*SWS Item* **ECUC\_CanTp\_00138 :** 

*SWS Item* **ECUC\_CanTp\_00263 :** 

*Type* EcucFloatParamDef

*Container Name* CanTpTxNSdu

*Name* CanTpTxFcNPduConfirmationPduId

*Value Configuration Class Pre-compile time* X All Variants

*Description* Reference to a Pdu in the COM-Stack.

*Description* Handle Id to be used by the CanIf to confirm the transmission of the CanTpTxFcNPdu to the CanIf module.

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Link time* --

*Post-build time* X VARIANT-POST-BUILD

The following parameters needs to be configured for each CAN N-SDU that the CanTp module transmits via the CanTpChannel. This N-SDU

consumes meta data items of type SOURCE\_ADDRESS\_16, TARGET\_ADDRESS\_16 and ADDRESS\_EXTENSION\_8.

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

*Link time* --

*Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

Consecutive Frame N\_PDU.

*Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Description* Value in seconds of the N\_Bs timeout. N\_Bs is the time of transmission until reception of the next Flow Control N\_PDU.

*Scope / Dependency* scope: local

*Name* CanTpNbs *Parent Container* CanTpTxNSdu

*Multiplicity* 0..1

*Default value* --

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*Range* [0 .. INF]

*Scope / Dependency* scope: local

*Name* CanTpNcs *Parent Container* CanTpTxNSdu

*Multiplicity* 0..1

*Default value* --

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*Range* [0 .. INF]

*Scope / Dependency* scope: local

*Name* CanTpTc *Parent Container* CanTpTxNSdu

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*SWS Item* **ECUC\_CanTp\_00282 :** 

*Type* EcucBooleanParamDef

*Description* Switch for enabling Transmit Cancellation.

*Value Configuration Class Pre-compile time* X All Variants

*SWS Item* **ECUC\_CanTp\_00265 :** 

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_CanTp\_00264 :** 

*Type* EcucFloatParamDef

*Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

is the time in which CanTp is allowed to request the Tx data of a

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

*Description* Value in seconds of the performance requirement of (N\_Cs + N\_As). N\_Cs

86 of 94 Document ID 014: AUTOSAR\_SWS\_CANTransportLayer - AUTOSAR confidential -

*Link time* -- *Post-build time* --

*Scope / Dependency* scope: local

*Parent Container* CanTpTxNSdu

*Multiplicity* 1

*Post-Build Variant Value* false

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*SWS Item* **ECUC\_CanTp\_00262 :**  *Name* CanTpTxAddressingFormat

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_CanTp\_00268 :** 

*Name* CanTpTxNSduId *Parent Container* CanTpTxNSdu

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*Parent Container* CanTpTxNSdu

*SWS Item* **ECUC\_CanTp\_00269 :**  *Name* CanTpTxPaddingActivation

byte N-PDUs.

CanTpOn

CanTpOff

87 of 94 Document ID 014: AUTOSAR\_SWS\_CANTransportLayer - AUTOSAR confidential -

*Description* Defines if the transmit frame use padding or not. This parameter is restricted to 8

The transmit N-PDU uses padding for SF, FC and the last CF. (N-PDU length is

The transmit N-PDU does not use padding for SF, CF and the last CF. (N-PDU

Note: The mandatory mapping to the next higher valid DLC value for N-PDUs with

*Description* Declares which communication addressing format is supported for this TxNSdu.

CanTpStandard to use normal addressing format. CanTpExtended to use extended addressing format. CanTpMixed to use mixed 11 bit addressing format. CanTpNormalFixed to use normal fixed addressing format. CanTpMixed29Bit to use mixed 29 bit addressing format.

*Range* CANTP\_EXTENDED Extended addressing format

*Link time* -- *Post-build time* --

*Description* Unique identifier to a structure that contains all useful information to process the transmission of a TxNsdu.

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

Definition of Enumeration values:

always 8 bytes in case of CAN 2.0)

length is dynamic - any valid DLC value).

*Pre-compile time* X All Variants

CANTP\_MIXED Mixed 11 bit addressing format CANTP\_MIXED29BIT Mixed 29 bit addressing format CANTP\_NORMALFIXED Normal fixed addressing format CANTP\_STANDARD Normal addressing format

Definition of Enumeration values:

a length > 8 bytes is not affected by this parameter.

CANTP\_ON Padding is used

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

CANTP\_PHYSICAL Physical request type

*Post-build time* X VARIANT-POST-BUILD

AddressingFormat CANTP\_MIXED or CANTP\_MIXED29BIT.

This container is required for each RxNSdu and TxNSdu with RxTaType CANTP\_PHYSICAL and CanTpAddressingFormat CANTP\_EXTENDED. When DynIdSupport is enabled, this

CANTP\_MIXED29BIT. When DynIdSupport is enabled and GenericConnectionSupport is not enabled, this container is also required for each RxNSdu with AddressingFormat CANTP\_NORMALFIXED or CANTP\_MIXED29BIT.

container is also required for each TxNSdu with AddressingFormat CANTP\_NORMALFIXED or

*Pre-compile time* X All Variants

*Range* CANTP\_OFF Padding is not used

*Link time* --

CanTpPhysical. Used for 1:1 communication. CanTpFunctional. Used for 1:n communication.

*Range* CANTP\_FUNCTIONAL Functional request type

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Multiplicity* 1

*Post-Build Variant Value* true

*Multiplicity* 1

*Post-Build Variant Value* false

*Multiplicity* 1

*Scope / Dependency* 

*Included Containers* 

*Post-Build Variant Value* true

CanTpNSa 0..1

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

*Description* Declares the communication type of this TxNsdu. Enumeration values:

*SWS Item* **ECUC\_CanTp\_00270 :** 

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_CanTp\_00261 :**  *Name* CanTpTxNSduRef *Parent Container* CanTpTxNSdu

*Type* Reference to [ Pdu ]

*Description* Reference to a Pdu in the COM-Stack.

*Container Name Multiplicity Scope / Dependency* 

*Name* CanTpTxTaType *Parent Container* CanTpTxNSdu

88 of 94 Document ID 014: AUTOSAR\_SWS\_CANTransportLayer - AUTOSAR confidential -

CanTpNAe 0..1 This container is required for each RxNSdu and TxNSdu with

This container is required for each RxNSdu and TxNSdu with AddressingFormat CANTP\_EXTENDED. When DynIdSupport is enabled, this container is also required for each RxNSdu with AddressingFormat CANTP\_NORMALFIXED or

CANTP\_MIXED29BIT. When DynIdSupport is enabled and GenericConnectionSupport is not enabled, this container is also required for each TxNSdu with AddressingFormat CANTP\_NORMALFIXED or CANTP\_MIXED29BIT.

Used for grouping of the ID of a PDU and the Reference to a PDU. This N-PDU consumes a meta data item of type

Used for grouping of the ID of a PDU and the Reference to a

PDU. This N-PDU produces a meta data item of type

CAN\_ID\_32.

CAN\_ID\_32.

*Description* Used for grouping of the ID of a PDU and the Reference to a PDU. This N-PDU produces a meta data item of type CAN\_ID\_32.

*Description* Handle Id to be used by the CanIf to confirm the transmission of the CanTpTxNPdu to the CanIf module.

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

89 of 94 Document ID 014: AUTOSAR\_SWS\_CANTransportLayer - AUTOSAR confidential -

*Description* Used for grouping of the ID of a PDU and the Reference to a PDU. This N-

PDU consumes a meta data item of type CAN\_ID\_32.

*Post-build time* X VARIANT-POST-BUILD

CanTpNTa 0..1

CanTpRxFcNPdu 0..1

CanTpTxNPdu 1

*SWS Item* **ECUC\_CanTp\_00274 :** 

*SWS Item* **ECUC\_CanTp\_00286 :** 

*Name* CanTpTxNPduConfirmationPduId

*Value Configuration Class Pre-compile time* X All Variants

*Description* Reference to a Pdu in the COM-Stack.

*Container Name* CanTpTxNPdu

*Parent Container* CanTpTxNPdu

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_CanTp\_00275 :**  *Name* CanTpTxNPduRef *Parent Container* CanTpTxNPdu

*Type* Reference to [ Pdu ]

*SWS Item* **ECUC\_CanTp\_00271 :**  *Container Name* CanTpRxFcNPdu

<span id="page-88-0"></span>**10.2.9 CanTpTxNPdu**

*Configuration Parameters*

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Scope / Dependency* 

*No Included Containers* 

*Post-Build Variant Value* true

<span id="page-88-1"></span>**10.2.10 CanTpRxFcNPdu**

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Scope / Dependency* 

*Description* 

*No Included Containers* 

<span id="page-89-0"></span>**10.2.11 CanTpNTa**

*Configuration Parameters* 

*Multiplicity* 1

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* false

*Post-Build Variant Value* true

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_CanTp\_00272 :**  *Name* CanTpRxFcNPduRef *Parent Container* CanTpRxFcNPdu

*Type* Reference to [ Pdu ]

*SWS Item* **ECUC\_CanTp\_00139 :** 

*SWS Item* **ECUC\_CanTp\_00255 :** 

*Type* EcucIntegerParamDef

*Container Name* CanTpNTa

*Name* CanTpNTa *Parent Container* CanTpNTa

*SWS Item* **ECUC\_CanTp\_00273 :**  *Name* CanTpRxFcNPduId *Parent Container* CanTpRxFcNPdu

*Description* N-PDU identifier attached to the FC N-PDU of this TxNsdu identified by

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Post-build time* X VARIANT-POST-BUILD

This container is required for each RxNSdu and TxNSdu with

also required for each TxNSdu with AddressingFormat CANTP\_NORMALFIXED or CANTP\_MIXED29BIT.

AddressingFormat CANTP\_EXTENDED. When DynIdSupport is enabled, this container is also required for each RxNSdu with AddressingFormat CANTP\_NORMALFIXED or CANTP\_MIXED29BIT. When DynIdSupport is enabled and GenericConnectionSupport is not enabled, this container is

Each TxNsdu identifier is linked to one Rx FC N-PDU identifier only. However, in the case of extended addressing format, the same FC N-PDU identifier can be used for several N-SDU identifiers. The distinction is made by means of the N\_TA value (first data byte of FC frames).

CanTpTxNSduId.

*Value Configuration Class Pre-compile time* X All Variants

*Description* Reference to a Pdu in the COM-Stack.

90 of 94 Document ID 014: AUTOSAR\_SWS\_CANTransportLayer - AUTOSAR confidential -

*Description* This parameter contains the transport protocol target address value.

This container is required for each RxNSdu and TxNSdu with RxTaType CANTP\_PHYSICAL and CanTpAddressingFormat CANTP\_EXTENDED. When DynIdSupport is enabled, this container is also required for each

GenericConnectionSupport is not enabled, this container is also required for each RxNSdu with AddressingFormat CANTP\_NORMALFIXED or

TxNSdu with AddressingFormat CANTP\_NORMALFIXED or CANTP\_MIXED29BIT. When DynIdSupport is enabled and

*Value Configuration Class Pre-compile time* X All Variants

CANTP\_MIXED29BIT.

*Value Configuration Class Pre-compile time* X All Variants

*Description* This parameter contains the transport protocol source address value.

*Link time* -- *Post-build time* --

*Description* This container is required for each RxNSdu and TxNSdu with

AddressingFormat CANTP\_MIXED or CANTP\_MIXED29BIT.

*Scope / Dependency* scope: local

*Container Name* CanTpNSa

*Name* CanTpNSa *Parent Container* CanTpNSa

*SWS Item* **ECUC\_CanTp\_00253 :** 

*SWS Item* **ECUC\_CanTp\_00254 :** 

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_CanTp\_00284 :** 

*SWS Item* **ECUC\_CanTp\_00285 :** 

*Type* EcucIntegerParamDef

*No Included Containers* 

*Description* 

<span id="page-90-0"></span>**10.2.12 CanTpNSa**

*Configuration Parameters* 

*Multiplicity* 1

*No Included Containers* 

<span id="page-90-1"></span>**10.2.13 CanTpNAe**

*Configuration Parameters* 

*Multiplicity* 1

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* false

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Container Name* CanTpNAe

*Name* CanTpNAe *Parent Container* CanTpNAe

*Link time* -- *Post-build time* --

91 of 94 Document ID 014: AUTOSAR\_SWS\_CANTransportLayer - AUTOSAR confidential -

*Link time* --

*Value Configuration Class Pre-compile time* X All Variants

*Description* This parameter contains the transport protocol address extension value.

*Post-build time* --

*Scope / Dependency* scope: local

*No Included Containers* 

92 of 94 Document ID 014: AUTOSAR\_SWS\_CANTransportLayer - AUTOSAR confidential -

93 of 94 Document ID 014: AUTOSAR\_SWS\_CANTransportLayer - AUTOSAR confidential -

<span id="page-92-0"></span>**10.3 Published Information**

For details refer to the chapter 10.3 "Published Information" in *SWS\_BSWGeneral.*

94 of 94 Document ID 014: AUTOSAR\_SWS\_CANTransportLayer - AUTOSAR confidential -

<span id="page-93-0"></span>**11 Not applicable requirements**

SRS\_BSW\_00321, SRS\_BSW\_00341, SRS\_BSW\_00334)

**[SWS\_CanTp\_00327]** ⌈These requirements are not applicable to this specification.⌋ (SRS\_BSW\_00344, SRS\_BSW\_00404, SRS\_BSW\_00405, SRS\_BSW\_00170, SRS\_BSW\_00419, SRS\_BSW\_00383, SRS\_BSW\_00397, SRS\_BSW\_00398, SRS\_BSW\_00399 SRS\_BSW\_00400, SRS\_BSW\_00375, SRS\_BSW\_00416, SRS\_BSW\_00168, SRS\_BSW\_00423, SRS\_BSW\_00427, SRS\_BSW\_00428, SRS\_BSW\_00429, SRS\_BSW\_00432, SRS\_BSW\_00433, SRS\_BSW\_00422, SRS\_BSW\_00417, SRS\_BSW\_00161, SRS\_BSW\_00162, SRS\_BSW\_00415, SRS\_BSW\_00325, SRS\_BSW\_00342, SRS\_BSW\_00413, SRS\_BSW\_00347, SRS\_BSW\_00307, SRS\_BSW\_00314, SRS\_BSW\_00361, SRS\_BSW\_00328, SRS\_BSW\_00378, SRS\_BSW\_00172, SRS\_BSW\_00010,