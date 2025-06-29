Removed HIS from acronym table in Section 2 and reference to HIS MISRA subset from Section 3.2

> FRTP\_E\_SEG\_ERROR and FRTP\_E\_NO\_CHANNEL are moved to new section called

 Removed configuration parameters FrTpMaxBufferSize, FrTpMaxAs,

FrTpTimeFrIf, FrTpTimeoutBr,

Addressing in Upper Layers using

Introduced reliable TxConfirmation.

Updated the SWS requirements for

SWS\_FrTp\_01047 and added a note for the Tx Pdu processing.

Updated the SWS requirement

FrTpMaxAr, FrTpMaxFrIf,

FrTpTimeoutCs.

MetaData.

Editorial changes.

DET renaming.

For Rollout of Runtime errors:

'Runtime Errors' (SWS\_FrTp\_01208). b. Updated requirements SWS\_FrTp\_01187, SWS\_FrTp\_01068, SWS\_FrTp\_01185, SWS\_FrTp\_01186.

a. DET errors

1 of 112 Document ID 589: AUTOSAR\_SWS\_FlexRayISOTransportLayer - AUTOSAR confidential -

**Document Change History**

**Document Title** Specification of FlexRay ISO

Transport Layer

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

2017-12-08 4.3.1 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 589

**Document Status** Final

**Part of Standard Release** 4.3.1

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

Added FRTP\_TIME\_CS in table 2,

FRTP\_TIMEOUT\_CS in table3.

NULL\_PTR in CopyRxData and CopyTxData should be allowed".

FRTP\_TIMEOUT\_BR and

Updated for "Use cases for

Updated SWS\_FrTp\_01132,

FRTP\_E\_PARAM\_POINTER. Added FRTP\_E\_INIT\_FAILED in the

SWS\_FrTp\_01132 (table).

Modified ECUC\_FrTp\_00024,

Added description in the section

 Modified chapter 8.6.2.1 name to Development Error Tracer.

Removed chapter 8.2.1, 8.2.1.1

the layout of BC parameter

Removed chapter(s) on change

Added new requirement describing

7.5.4 Buffer Handling.

Editorial changes.

Editorial changes

documentation

 Removed requirement SWS\_FrTp\_01166

 Removed chapter 7.5.4.2 Modified SWS\_FrTp\_01149

SWS\_FrTp\_00150, SWS\_FrTp\_00152, SWS\_FrTp\_00153, SWS\_FrTp\_01092, SWS\_FrTp\_01141, SWS\_FrTp\_01147, SWS\_FrTp\_01148, SWS\_FrTp\_01149.

SWS\_FrTp\_01140, SWS\_FrTp\_01146, SWS\_FrTp\_01148, SWS\_FrTp\_01150 for

**Document Change History**

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

2014-10-31 4.2.1 AUTOSAR

2014-03-31 4.1.3 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

2 of 112 Document ID 589: AUTOSAR\_SWS\_FlexRayISOTransportLayer - AUTOSAR confidential -

Corrected Retry Handling

BUFREQ\_E\_BUSY Removed references to

NotifResultType

(029=>589)

payload

Counter\_TX\_RN

Legal disclaimer revised

Legal disclaimer revised

Tables generated from UML-

models, UML-diagrams linked to UML-model, general improvements of requirements in preparation of CT-development. No changes in

the technical contents of the

New PduR API

specification.

API Names modified

Removed private values in

 Updated scope value of configuration parameters

Renaming (ISO) and new UID

Time\_CS removed from table 2

 Add FrTp051 and Figure 24, Table 4 and Table 5 modified, renamed

COUNTER\_RX\_BUFREQ and COUNTER\_TX\_BUFREQ removed

 Transport Protocol supports data transfers of up to 2^16-1 Bytes

 Remove Chapter 7.5.4.3 with FrTp-1086 and FrTp-1087, remove COUNTER\_BS, COUNTER\_CR,

FrTp according to ISO 10681-2

FrTpMaxBufReq to FrTpMaxFcWait,

ChangeParameterConfirmation

 Changes to support Harmonization of ECU Parameters concept

Mechanism Clarified usage of

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

Administration

Administration

Administration

Administration

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2008-02-01 3.0.2 AUTOSAR

3 of 112 Document ID 589: AUTOSAR\_SWS\_FlexRayISOTransportLayer - AUTOSAR confidential -

Clarified the role and purpose of the

PduR\_FrTpChangeParameterConfir

PduR\_FrTpCancelTransmitConfirm ation() with respect to the PDU

Document meta information

Small layout adaptations made

 Document structure adapted to common Release 2.0 SWS

functions

Router.

extended

Template.

Initial Release

mation() and

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

Administration

2007-12-21 3.0.1 AUTOSAR

2006-05-16 2.0 AUTOSAR

2005-05-31 1.0 AUTOSAR

4 of 112 Document ID 589: AUTOSAR\_SWS\_FlexRayISOTransportLayer - AUTOSAR confidential -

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

5 of 112 Document ID 589: AUTOSAR\_SWS\_FlexRayISOTransportLayer - AUTOSAR confidential -

<span id="page-7-0"></span>**1 Introduction and functional overview**

assigned FlexRay L-PDUs.

AUTOSAR basic software module FlexRay Transport Protocol (FrTp).

This specification describes the functionality, API, and the configuration of the

According to the AUTOSAR layered software architecture [\[2\]](#page-12-2) (see [Figure 1\)](#page-7-1), the FlexRay Transport Protocol (FrTp) is placed between the PDU Router module and the FlexRay Interface module. The main purpose of the FlexRay Transport Protocol is segmentation and reassembly of messages (I-PDUs) that do not fit in one of the

8 of 112 Document ID 589: AUTOSAR\_SWS\_FlexRayISOTransportLayer - AUTOSAR confidential -

FlexRay Interface (FrIf) provides standardized mechanisms to access a FlexRay bus channel via a FlexRay Communication Controller regardless of its location (µC

Figure 1: AUTOSAR FlexRay Layered Architecture

<span id="page-7-1"></span>[Figure 2](#page-8-0) depicts the different PDU names in AUTOSAR nomenclature and the signal

The PDU Router deploys upper Layers (e.g. COM, DCM etc) I-PDUs onto different communication protocols. The routing through a network system type (e.g. FlexRay, CAN, LIN etc.) depends on the I-PDU identifier. The PDU Router also determines (by configuration) if a transport protocol shall be used or not. Finally, this module carries

dependencies between the different AUTOSAR modules.

out gateway functionality, when there is no rate conversion.

Signals Manager

DCM Diagnostic Communication Manager

I-PDU

internal/external). Depending on the PDU ID, the FlexRay Interface has to forward an N-PDU to FrTp or an I-PDU to PduR. The FrTp handles only transport protocol N-

**RTE**

AUTOSAR COM

PDUs (i.e. SF, CF, LF and FC PDUs).

9 of 112 Document ID 589: AUTOSAR\_SWS\_FlexRayISOTransportLayer - AUTOSAR confidential -

Figure 2 : AUTOSAR Signal Nomenclature

Communication HW Abstraction

CAN TP

Communication Drivers

PDU Router

I-PDU

FlexRay Interface CAN Interface LIN Interface

N-PDU

I-PDU

Í-PDU I-PDU I-PDU

FlexRay Driver CAN Driver LIN Low Level Driver

L-PDU L-PDU L-PDU

architecture, the FlexRay Transport Protocol provides methods for

- Segmentation of data in transmit direction - Reassembling of data in receive direction

N-PDU

I-PDU

FlexRay TP

PDU multiplexer

I-PDU

- Error detection in segmentation sessions

- Control of data flow

<span id="page-8-0"></span>The main purpose of FlexRay Transport Protocol is to perform a transfer of a message (I-PDU) that e.g. might or might not fit in a single FlexRay L-PDU. I-PDUs that do not fit into a single FlexRay L-PDU are segmented into multiple parts, where each can be transmitted in a FlexRay L-PDU. According to AUTOSAR basic software

AUTOSAR CP Release 4.3.1

Generic NM

Generic NM Generic NM

Communi cation

NM Data

NM Module

NM Module NM Module

(incl. LIN TP)

It is an AUTOSAR decision to base basic software module specifications on existing standards, thus this AUTOSAR FlexRay Transport Layer specification is based on

FlexRay Transport Protocol is mainly used for vehicle diagnostic systems. Nevertheless, it was developed to deal with requirements from other FlexRay based systems requiring a Transport Protocol Layer protocol (e.g. Diagnostic

the international standard ISO 10681-2 [\[16\].](#page-13-2) This standard provides - Transmission of a message with known message length

The FlexRay Transport Protocol supports 1:1 and 1:n connections.

The FlexRay Transport Protocol supports data transfers of up to 2

communication, Inter-ECU communication, XCP communication etc.).

- Acknowledgement of transmission with retry mechanism

- Transmission of a message with unknown but finite message length

- Transmit cancellation

10 of 112 Document ID 589: AUTOSAR\_SWS\_FlexRayISOTransportLayer - AUTOSAR confidential -

AUTOSAR CP Release 4.3.1

16

-1 Bytes payload.

<span id="page-10-0"></span>**2 Acronyms and abbreviations**

*Prefix: Description:*

*Acronym: Description:*

following:

The prefix notation used in this document, is as follows:

L- Relative to the FlexRay Interface module.

I- Relative to upper AUTOSAR Layer (e.g. COM, DCM etc.)

the FlexRay Interface module point of view.

referencing L-SDU's routing properties.

set of data coming from the PDU Router.

and the corresponding length (in bytes).

SDU's routing properties.

communication nodes

e.g. lat. 'exempli gratia' – engl. for example

DCM Diagnostic Communication Manager module

PCI Protocol Control Information

CF Consecutive Frame Fr N-PDU COM AUTOSAR Communications module

FrTp FlexRay Transport Protocol Layer

i.e. lat. 'id est' – engl. that is CanTp CAN Transport Protocol LinTp LIN Transport Protocol

DET Default Error Tracer FC Flow Control Fr N-PDU Fr FlexRay Driver module FrIf FlexRay Interface module

SF Start Frame Fr N-PDU LF Last Frame Fr N-PDU TP Transport Protocol Layer

PduR PDU Router

FrTp N-SDU.

information.

1)-SDU).

All acronyms and abbreviations, which are specific to the FlexRay Transport Layer and are therefore not contained in the AUTOSAR glossary are described in the

Fr L-SDU This is the SDU of the FlexRay Interface module. It is similar to Fr N-PDU but from

Fr L-SduId This is the unique identifier of a Fr-L-SDU within the FlexRay Interface. It is used for

protocol control information and data (the whole Fr N-SDU or a part of it). Fr N-SDU This is the SDU of the FlexRay Transport Layer. In the AUTOSAR architecture, it is a

data transfer via FlexRay Transport Protocol is configured, I-PDU is similar to an

layer. This contains user data of that layer (SDU) plus possible protocol control

Furthermore, the PDU of layer X is the SDU of its lower layer X-1 (i.e. (X)-PDU = (X-

transmission\reception of a PDU (or a SDU), namely a pointer to its payload in RAM

from FrTp's point of view. A connection defines the sender / receiver relation of

Fr N-SduId Unique N-SDU identifier within the FlexRay Transport Layer. It is used to reference N-

I-PDU This is the PDU of the upper AUTOSAR Layers modules (e.g. COM, DCM etc.). If

PDU In layered systems, it refers to a data unit that is specified in the protocol of a given

Channel A channel is a resource of the FrTp module to handle communication links to other communication nodes from FrTp's point of view (transferring Fr N-PDUs). Connection A connection specifies a communication link between different communication nodes

PduInfoType This type refers to a structure used to store basic information to process the

Fr N-PDU This is the PDU of the FlexRay Transport Layer. It contains address information,

N- Relative to the FlexRay Transport Protocol Layer.

11 of 112 Document ID 589: AUTOSAR\_SWS\_FlexRayISOTransportLayer - AUTOSAR confidential -

SDU In layered systems, this refers to a set of data that is sent by a user of the services of

FrTp\_As Timer Parameter for a sender. Time for transmission of the FlexRay frame (any N\_PDU) on the sender side. (please refer to ISO 10681-2) FrTp\_Ar Timer Parameter for a receiver. Time for transmission of the FlexRay frame (any N\_PDU) on the receiver side (please refer to ISO 10681-2)

FrTp\_Br Timer Parameter for a receiver. Time until transmission of the next FlowControl

N\_PDU/LastFrame N\_PDU. (please refer to ISO 10681-2)

FrTp\_BS Timer Parameter for a sender. Time until reception of the next FlowControl N\_PDU.

FrTp\_Cs Timer Parameter for a sender. Time until transmission of the next ConsecutiveFrame

FrTp\_Cr Timer Parameter for a receiver. Time until reception of the next ConsecutiveFrame

a given layer, and is transmitted to a peer service user, whilst remaining semantically

*Acronym: Description:*

ID Identifier

unchanged.

SWS Software Specification

OS Operating System

CPU Central Processing Unit ROM Read Only Memory RAM Random Access Memory

AUTOSAR Automotive Open System Architecture

ISO International Standard Organisation

MCAL Microcontroller Abstraction Layer

MISRA Motor Industry Software Reliability Association

STF Start Frame (please refer to ISO 10681-2)

(please refer to ISO 10681-2)

N\_PDU. (please refer to ISO 10681-2)

N\_PDU (please refer to ISO 10681-2)

AF Acknowledge Frame (please refer to ISO 10681-2) SN Sequence Number (please refer to ISO 10681-2)

12 of 112 Document ID 589: AUTOSAR\_SWS\_FlexRayISOTransportLayer - AUTOSAR confidential -

<span id="page-12-0"></span>**3 Related documentation**

AUTOSAR\_TR\_BSWModuleList.pdf

AUTOSAR\_SRS\_FlexRay.pdf

[5] Specification of FlexRay Interface

<span id="page-12-5"></span>[3] General Requirements of Basic Software Modules AUTOSAR\_SRS\_BSWGeneral.pdf

AUTOSAR\_SWS\_FlexRayInterface.pdf

AUTOSAR\_SWS\_PDURouter.pdf

[7] Specification of Communication Stack Types

AUTOSAR\_SWS\_StandardTypes.pdf

AUTOSAR\_SWS\_PlatformTypes.pdf

[10] Basic Software Module Description Template,

AUTOSAR\_TPS\_ECUConfiguration.pdf

AUTOSAR\_SWS\_DefaultErrorTracer.pdf

<span id="page-12-3"></span>[14] General Specification of Basic Software Modules

AUTOSAR\_SWS\_BSWGeneral.pdf

AUTOSAR\_SWS\_DiagnosticEventManager.pdf

[12] Specification of Diagnostic Event Manager,

[11] Specification of ECU Configuration,

[13] Specification of Default Error Tracer,

AUTOSAR\_SWS\_CommunicationStackTypes.pdf

AUTOSAR\_TPS\_BSWModuleDescriptionTemplate.pdf

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf.pdf

<span id="page-12-1"></span>**3.1 Input documents** 

[1] List of Basic Software Modules

<span id="page-12-2"></span>[2] Layered Software Architecture

[4] Requirements on FlexRay

<span id="page-12-4"></span>[6] Specification of PDU Router

[8] Specification of Standard Types

[9] Specification of Platform Types

13 of 112 Document ID 589: AUTOSAR\_SWS\_FlexRayISOTransportLayer - AUTOSAR confidential -

<span id="page-13-0"></span>**3.2 Related standards and norms**

Communication Layer services

<span id="page-13-1"></span>**3.3 Related specification**

[15] FlexRay Communications System Protocol Specification Version 2.1

<span id="page-13-2"></span>[16] ISO10681-2, Road vehicles – Communication on FlexRay – Part 2:

BSW General), which is also valid for FlexRay ISO Trnasport Layer.

required specification for FlexRay ISO Trnasport Layer.

AUTOSAR provides a General Specification on Basic Software modules [\[14\]](#page-12-3) (SWS

Thus, the specification SWS BSW General shall be considered as additional and

14 of 112 Document ID 589: AUTOSAR\_SWS\_FlexRayISOTransportLayer - AUTOSAR confidential -

<span id="page-14-0"></span>**4 Constraints and assumptions**

(FrTp) only covers FlexRay transport protocol specifics.

Interface Layer and a single upper PDU Router module.

<span id="page-14-2"></span>**4.2 Applicability to car domains**

<span id="page-14-3"></span>**4.3 Restriction to ISO 10681-2**

**Functionality Description**

<span id="page-14-4"></span>Read Communication Parameter values

The AUTOSAR architecture defines communication system specific transport protocol layers (FrTp, CanTp, LinTp etc.). Thus, the FlexRay Transport Protocol layer

The FlexRay Transport Protocol has an interface to a single underlying FlexRay

The FlexRay module can always be used for applications if the FlexRay protocol was

The AUTOSAR FrTp module does not support ISO 10681-2 functionalities as listed

Status monitoring ISO 10681-2 provides the functionality to monitor the

2 API provides the service primitives

C\_GetParameters.request and C\_GetParameters.confirm. **Table 1: Limitation of AUTOSAR FrTp vs. ISO 10681-2**

status of an active data transfer. Thus, the ISO-10681-

C\_GetStatus.request and C\_GetStatus.confirm.

ISO 10681-2 provides the functionality to read out current communication parameter values. Thus, the ISO-10681-2 API provides the service primitives

<span id="page-14-1"></span>**4.1 Limitations**

used.

below:

15 of 112 Document ID 589: AUTOSAR\_SWS\_FlexRayISOTransportLayer - AUTOSAR confidential -

<span id="page-15-0"></span>**5 Dependencies to other modules**

<span id="page-15-1"></span>**5.1 FlexRay Transport Layer interactions**

other modules from the FrTp.

between FrTp, PduR and FrIf modules.

This section sets out relations between the FlexRay Transport Protocol (FrTp) and other AUTOSAR basic software modules. It contains brief descriptions of the services, which are required by the FrTp from other modules or which are required by

The FrTp's upper interface offers the PduR module global access, to transmit and receive data (Fr N-SDU). FlexRay N-SDU identifiers (Fr N-SDU-ID) achieve this access. FlexRay N- SDU-ID refers to a constant data structure that consists of attributes describing FlexRay N-SDU. The figure below shows the interactions

16 of 112 Document ID 589: AUTOSAR\_SWS\_FlexRayISOTransportLayer - AUTOSAR confidential -

Figure 3: FrTp interactions

The FrTp module requests different services primitives provided by the PDU Router module. The requested services primitives of the PDU-Router module are listed

By this API service primitive, the FrTp indicates the start of reception of a

By this API service primitive, the FrTp initiates the copy process of the received FrTp N-PDU payload data to a provided <Upper Layer> Rx buffer

By this API service primitive, the FrTp indicates the completed (un)successful

By this API service primitive, the FrTp initiates the copy process of the FrTp N-

By this API service primitive, the FrTp module confirms the (un)successful sending of the complete Fr N-SDU to the corresponding sender module (e.g.

By this API service primitive, a upper layer initiates a I-PDU data transfer via

By this API service primitive, sending of an Fr N-SDU is cancelled on sender

By this API service primitive, some communication parameters of the FrTp

By this API service primitive, an ongoing reception could be canceled.

The following services primitives of the FrTp module are called by the PDU-Router:

below. For further details please refer to chapter [8.6](#page-82-2) and specification [\[6\]:](#page-12-4)

PDU payload data from the provided <Upper Layer> Tx buffer

<span id="page-16-0"></span>**5.2 PDU Router**

FrTp-I-PDU.

*PduR\_FrTpStartOfReception*

*PduR\_FrTpCopyRxData* 

*PduR\_FrTpRxIndication*

*PduR\_FrTpCopyTxData*

*PduR\_FrTpTxConfirmation*

COM, DCM etc).

*FrTp\_Transmit*

PDU-Router

site.

*FrTp\_CancelTransmit*

*FrTp\_ChangeParameter*

*FrTp\_CancelReceive*

module could be changed.

reception of an FrTp-I-PDU.

17 of 112 Document ID 589: AUTOSAR\_SWS\_FlexRayISOTransportLayer - AUTOSAR confidential -

The following services primitives of the FlexRay Interface (FrIf) module are called by

By this API service primitive, the transfer of an Fr N-PDU is initiated.

frame) to the FrTp. The FrTp then processes this frame.

The following services primitives of the FrTp module are called by the FlexRay

By this API service primitive, the FlexRay Interface module indicates the reception of an FrTp frame (Fr N-PDU, not to be confused with a FlexRay

By this API service primitive, the FlexRay Interface module confirms the sending of the frame containing the Fr N-PDU with result (E\_OK if the transmission was successful, E\_NOT\_OK if the transmission failed) over the

By this API service primitive, the FlexRay Interface get access to the Fr N-

The following services primitives of the FrTp module are called by the ECU State

By this API service primitive, all active communication links are closed,

By this API service primitive, the FrTp module is initialized.

resources are freed and the module is stopped.

<span id="page-17-0"></span>**5.3 FlexRay Interface** 

*FrIf\_Transmit*

*FrTp\_RxIndication*

*FrTp\_TxConfirmation*

FlexRay network.

PDU data.<sup>1</sup>

*FrTp\_Init*

the FrTp module:

*FrTp\_Shutdown*

<span id="page-17-2"></span>**5.5 Default Error Tracing** 

<sup>1</sup> Depending on the configured buffer access mode.

*FrTp\_TriggerTransmit*

<span id="page-17-1"></span>**5.4 ECU State Manager**

Manager module (SWS\_EcuM\_02859):

Interface module:

the FrTp:

18 of 112 Document ID 589: AUTOSAR\_SWS\_FlexRayISOTransportLayer - AUTOSAR confidential -

The following services primitives of the Default Error Tracing module are called by

By this API service primitive, the FrTp module reports development errors.

*Det\_ReportError*

19 of 112 Document ID 589: AUTOSAR\_SWS\_FlexRayISOTransportLayer - AUTOSAR confidential -

<span id="page-19-0"></span>**5.6 File structure**

<span id="page-19-1"></span>**5.6.1 Code file structure**

**5.6.2 Header file structure**

**Det.h**

**FrTp\_MemMap.h**

**SchM\_FrTp.h**

⌋ ()

include the following files:

<span id="page-19-3"></span>20 of 112 Document ID 589: AUTOSAR\_SWS\_FlexRayISOTransportLayer - AUTOSAR confidential -

Diagram 1: File Structure

**FrTp\_Cfg.h FrTp.c**

includes **FrTp\_Cbk.h** (1)

<span id="page-19-2"></span>For details refer to the chapter 5.1.6 "Code file structure" in SWS\_BSWGeneral.

**[SWS\_FrTp\_01157]** ⌈ FrTp.h shall contain all data exported from the FrTp –

**[SWS\_FrTp\_01004]** ⌈ The header file structure of the FrTp module shall

- FrTp\_MemMap.h – header file for Memory Mapping,

- SchM\_FrTp.h – header file of SchM declarations,

- FrTp\_Cfg.h – header file for configuration parameters

**FrTp.h**

**FrTp\_Types.h**

**Std\_Types.h**

**ComStack\_ Types.h**

- Std\_Types.h – header file for standard types - ComStack\_Types.h – header file for ComStack types - FrTp\_Types.h – header file for FrTp specific types

- FrIf.h – header file of FrIf,

- Det.h – header file of Det,

**PduR\_FrTp.h**

**FrIf.h**

(1) … only if development error detection is enabled

- PduR\_FrTp.h – header file of PduR,

API declarations (except callbacks), extern types and global data.⌋ ()

The structure as depict in [Diagram 1](#page-19-3) allows the separation between platform, compiler and implementation specific definitions and declarations from general

**[SWS\_FrTp\_00200]** ⌈ Each code (\*.c) file of the FrTp module shall provide

**[SWS\_FrTp\_01158]** ⌈ Each header (\*.h) file of the FrTp module shall provide data of version identification as defined in chapter [10.3.](#page-105-0)⌋ ()

**[SWS\_FrTp\_00209]** ⌈ The source code of the FrTp module shall be neither

**[SWS\_FrTp\_01129]** ⌈ The FlexRay Transport Layer module architecture shall

support configuration modification by a dedicated update process (e.g.

compiler (tool) nor platform (processor) dependent.<sup>2</sup>

flash reprogramming)⌋ (SRS\_Fr\_05123)

data of version identification as defined in chapter [10.3.](#page-105-0) ⌋

definitions as well as the separation of source code and configuration.

<span id="page-20-0"></span>**5.6.3 Module Files Consistency**

<span id="page-20-1"></span>**5.6.4 Design rules**

<sup>2</sup> No compiler specific keywords shall be used.

(SRS\_BSW\_00004)

21 of 112 Document ID 589: AUTOSAR\_SWS\_FlexRayISOTransportLayer - AUTOSAR confidential -

AUTOSAR CP Release 4.3.1

⌋ ()

<span id="page-21-0"></span>**6 Requirements traceability**

SRS\_BSW\_00004 All Basic SW Modules shall perform a pre-processor

SRS\_BSW\_00005 Modules of the µC Abstraction Layer (MCAL) may not have hard coded horizontal interfaces

SRS\_BSW\_00006 The source code of software modules above the µC

SRS\_BSW\_00009 All Basic SW Modules shall be documented according

SRS\_BSW\_00010 The memory consumption of all Basic SW Modules

SRS\_BSW\_00101 The Basic Software Module shall be able to initialize

SRS\_BSW\_00159 All modules of the AUTOSAR Basic Software shall support a tool based configuration

SRS\_BSW\_00161 The AUTOSAR Basic Software shall provide a

SRS\_BSW\_00162 The AUTOSAR Basic Software shall provide a hardware abstraction layer

SRS\_BSW\_00164 The Implementation of interrupt service routines shall

SRS\_BSW\_00167 All AUTOSAR Basic Software Modules shall provide

SRS\_BSW\_00168 SW components shall be tested by a function defined in a common API in the Basis-SW

SRS\_BSW\_00172 The scheduling strategy that is built inside the Basic

SRS\_BSW\_00306 AUTOSAR Basic Software Modules shall be compiler

SRS\_BSW\_00314 All internal driver modules shall separate the interrupt frame definition from the service routine

SRS\_BSW\_00323 All AUTOSAR Basic Software Modules shall check passed API parameters for validity

SRS\_BSW\_00325 The runtime of interrupt service routines and functions

and platform independent

used in the system

SRS\_BSW\_00160 Configuration files of AUTOSAR Basic SW module shall be readable for human beings

compiler dependent.

to a common standard.

supported platforms.

function

modules

checks

**Requirement Description Satisfied by**

check of the versions of all imported include files

Abstraction Layer (MCAL) shall not be processor and

shall be documented for a defined configuration for all

variables and hardware in a separate initialization

microcontroller abstraction layer which provides a standardized interface to higher software layers

be done by the Operating System, complex drivers or

configuration rules and constraints to enable plausibility

Software Modules shall be compatible with the strategy

SRS\_BSW\_00305 Data types naming convention SWS\_FrTp\_01133

SRS\_BSW\_00312 Shared code shall be reentrant SWS\_FrTp\_09999

22 of 112 Document ID 589: AUTOSAR\_SWS\_FlexRayISOTransportLayer - AUTOSAR confidential -

that are running in interrupt context shall be kept short

AUTOSAR CP Release 4.3.1

SWS\_FrTp\_00200

SWS\_FrTp\_09999

SWS\_FrTp\_09999

SWS\_FrTp\_09999

SWS\_FrTp\_09999

SWS\_FrTp\_00147

SWS\_FrTp\_09999

SWS\_FrTp\_09999

SWS\_FrTp\_09999

SWS\_FrTp\_09999

SWS\_FrTp\_09999

SWS\_FrTp\_09999

SWS\_FrTp\_09999

SWS\_FrTp\_09999

SWS\_FrTp\_09999

SWS\_FrTp\_09999

SWS\_FrTp\_09999

SWS\_FrTp\_09999

SRS\_BSW\_00328 All AUTOSAR Basic Software Modules shall avoid the

SRS\_BSW\_00330 It shall be allowed to use macros instead of functions

SRS\_BSW\_00331 All Basic Software Modules shall strictly separate error

SRS\_BSW\_00333 For each callback function it shall be specified if it is called from interrupt context or not

SRS\_BSW\_00341 Module documentation shall contains all needed

SRS\_BSW\_00343 The unit of time for specification and configuration of

SRS\_BSW\_00347 A Naming seperation of different instances of BSW

SRS\_BSW\_00358 The return type of init() functions implemented by

SRS\_BSW\_00371 The passing of function pointers as API parameter is

SRS\_BSW\_00373 The main processing function of each AUTOSAR Basic

SRS\_BSW\_00377 A Basic Software Module can return a module specific

SRS\_BSW\_00386 The BSW shall specify the configuration for detecting

SRS\_BSW\_00401 Documentation of multiple instances of configuration parameters shall be available

SRS\_BSW\_00407 Each BSW module shall provide a function to read out

SRS\_BSW\_00409 All production code error ID symbols are defined by the

modules from Dem configuration

SRS\_BSW\_00413 An index-based accessing of the instances of BSW

SRS\_BSW\_00414 Init functions shall have a pointer to a configuration structure as single parameter

SRS\_BSW\_00415 Interfaces which are provided exclusively for one

modules shall be done

SRS\_BSW\_00350 All AUTOSAR Basic Software Modules shall allow the

drivers shall be in place

development errors.

convention

types

an error

implementation

where source code is used and runtime is critical

SRS\_BSW\_00335 Status values naming convention SWS\_FrTp\_09999

Basic SW modules shall be preferably in physical time

SRS\_BSW\_00345 BSW Modules shall support pre-compile configuration SWS\_FrTp\_09999

enabling/disabling of detection and reporting of

AUTOSAR Basic Software Modules shall be void

forbidden for all AUTOSAR Basic Software Modules

Software Module shall be named according the defined

SRS\_BSW\_00375 Basic Software Modules shall report wake-up reasons SWS\_FrTp\_09999

SRS\_BSW\_00405 BSW Modules shall support multiple configuration sets SWS\_FrTp\_09999

Dem module and shall be retrieved by the other BSW

SRS\_BSW\_00410 Compiler switches shall have defined values SWS\_FrTp\_09999

the version information of a dedicated module

duplication of code

and status information

informations

unit

23 of 112 Document ID 589: AUTOSAR\_SWS\_FlexRayISOTransportLayer - AUTOSAR confidential -

module shall be separated into a dedicated header file

AUTOSAR CP Release 4.3.1

SWS\_FrTp\_09999

SWS\_FrTp\_09999

SWS\_FrTp\_09999

SWS\_FrTp\_09999

SWS\_FrTp\_09999

SWS\_FrTp\_09999

SWS\_FrTp\_09999

SWS\_FrTp\_09999

SWS\_FrTp\_09999

SWS\_FrTp\_09999

SWS\_FrTp\_09999

SWS\_FrTp\_09999

SWS\_FrTp\_09999

SWS\_FrTp\_09999

SWS\_FrTp\_00215

SWS\_FrTp\_09999

SWS\_FrTp\_09999

SWS\_FrTp\_09999

SWS\_FrTp\_09999

SRS\_BSW\_00417 Software which is not part of the SW-C shall report

SRS\_BSW\_00423 BSW modules with AUTOSAR interfaces shall be

SRS\_BSW\_00424 BSW module main processing functions shall not be allowed to enter a wait state

SRS\_BSW\_00425 The BSW module description template shall provide

SRS\_BSW\_00426 BSW Modules shall ensure data consistency of data which is shared between BSW modules

SRS\_BSW\_00427 ISR functions shall be defined and documented in the BSW module description template

SRS\_BSW\_00428 A BSW module shall state if its main processing

SRS\_BSW\_00432 Modules should have separate main processing

SRS\_BSW\_00433 Main processing functions are only allowed to be called

SRS\_Fr\_05073 The FlexRay Transport Layer shall be configured to be

SRS\_Fr\_05089 The FlexRay Transport Layer services shall not be

SRS\_Fr\_05093 A cancellation service of transmission shal be provided

SRS\_Fr\_05095 The FlexRay Transport Layer shall support the dynamic bandwidth control mechanism

SRS\_Fr\_05123 The Configuration shall be modifiable by a Flashing

schedulable objects

sequence

at any time

Process

error events only after the DEM is fully operational.

describable with the means of the SW-C Template

means to model the defined trigger conditions of

function(s) has to be executed in a specific order or

SRS\_BSW\_00429 Access to OS is restricted SWS\_FrTp\_09999

functions for read/receive and write/transmit data path

SRS\_Fr\_05077 Each N-SDU shall have a unique identifier SWS\_FrTp\_01018 SRS\_Fr\_05088 FlexRay Transport Layer's variables shall be initialized SWS\_FrTp\_01034,

from task bodies provided by the BSW Scheduler

compliant with the ISO 10681-2 specification

operational before initializing the module.

24 of 112 Document ID 589: AUTOSAR\_SWS\_FlexRayISOTransportLayer - AUTOSAR confidential -

AUTOSAR CP Release 4.3.1

SWS\_FrTp\_09999

SWS\_FrTp\_09999

SWS\_FrTp\_09999

SWS\_FrTp\_09999

SWS\_FrTp\_09999

SWS\_FrTp\_09999

SWS\_FrTp\_09999

SWS\_FrTp\_09999

SWS\_FrTp\_09999

SWS\_FrTp\_01005, SWS\_FrTp\_01006

SWS\_FrTp\_01035

SWS\_FrTp\_01037

SWS\_FrTp\_01005, SWS\_FrTp\_01006

SWS\_FrTp\_01005, SWS\_FrTp\_01006

SWS\_FrTp\_01129

This section provides a description of the FlexRay Transport Protocol Layer functionality. It explains the services provided to the upper and lower layers and the

The main purpose of the FlexRay Transport Protocol (FrTp) Layer is transferring messages (I-PDUs) that may or may not fit in a single FlexRay frame (L-PDU). The FrTp Layer module provides services for segmentation and reassembly of upperlayer messages (Fr N-SDUs). Hence FrTp module offers services for segmentation,

While reading this document, it is necessary to bear in mind, that the Transport Protocol functionality (e.g. frame assembly, frame handling, error handling etc.) is according to [ISO10681-2, Road vehicles –](#page-13-2) Communication on FlexRay – Part 2:

**[SWS\_FrTp\_01005]** ⌈ If no explicit recommendation or requirement is defined,

Transport protocol facilities will be used to transport AUTOSAR I-PDUs from different source modules (e.g. COM, DCM etc.). Therefore, the FrTp module is able to deal with multiple connections simultaneously (i.e. multiple segmentation sessions in

The maximum number of simultaneous active connections is statically configured. This configuration has an important impact on complexity and resource consumption (CPU, ROM and RAM) of the code generated, because resources (e.g. Rx and Tx state machines, variables used to work on N-PCI data and so on) have to be

As depict in [Figure 4,](#page-25-3) the FrTp module is usable within single Electronic Control Units (ECUs) as well as in Gateways. In both cases FrTp modules are responsible to handle communication via FlexRay but for gateway purpose some additional

Note: Each time a special usage scenario has to be taken into account, a foot

the FrTp module shall follow the specification [ISO10681-2, Road](#page-13-2) 

vehicles – Communication on FlexRay – [Part 2: Communication Layer](#page-13-2)  [services](#page-13-2) [\[16\].](#page-13-2)⌋ (SRS\_Fr\_05073, SRS\_Fr\_05093, SRS\_Fr\_05095)

<span id="page-24-0"></span>**7 Functional specification**

internal behavior of the FrTp Layer module.

[Communication Layer services](#page-13-2) [\[16\].](#page-13-2)

reserved for each simultaneous access.

<span id="page-24-1"></span>**7.1 FrTp usage scenarios**

requirements have to be taken into account.

node is given within the document.

parallel).

transmission with flow control, and reassembly of messages.

25 of 112 Document ID 589: AUTOSAR\_SWS\_FlexRayISOTransportLayer - AUTOSAR confidential -

**Gateway ECU 1 ECU 2 ECU <sup>n</sup>**

Figure 4: FrTp usage scenarios

This chapter gives a small overview about the Transport Protocol behaviour and data transmission szenarios according to ISO 10681-2. This chapter is only for a better understanding of the software solution to fullfill ISO 10681-2 and specifies no

**[SWS\_FrTp\_01006]** ⌈ The FrTp module shall support the Fr N-PDU formats as

This chapter describes the data transfer modes based on Transport Protocol Layer frame (N-PDU) sequences according to ISO10681-2. This is only for a better understanding of the FrTp internal work and shall not be an additional specification. For a final implementation only the figures in [\[16\]](#page-13-2) [ISO10681-2, Road vehicles –](#page-13-2) Communication on FlexRay – [Part 2: Communication Layer services](#page-13-2) are relevant.

**7.2.2.1 Unsegmented unacknowledged data transfer with known message** 

message length as depict in [Figure 5.](#page-26-0)

**[SWS\_FrTp\_01007]** ⌈ According to ISO 10681-2 [\[16\]](#page-13-2) the FrTp module shall

support an unsegmented unacknowledged data transfer with known

defined in [\[16\]](#page-13-2) [ISO10681-2, Road vehicles –](#page-13-2) Communication on FlexRay – [Part 2: Communication Layer services](#page-13-2)⌋ (SRS\_Fr\_05073,

LIN

... FlexRay

<span id="page-25-3"></span><span id="page-25-0"></span>**7.2 FrTp behavior according to ISO10681-2**

SRS\_Fr\_05093, SRS\_Fr\_05095)

FlexRay

CAN

Ethernet

<span id="page-25-1"></span>additional requirement.

**7.2.1 Protocol Data Unit (PDU)**

<span id="page-25-2"></span>**7.2.2 Frame Sequence charts**

**length**

FrTp FrTp FrTp FrTp

26 of 112 Document ID 589: AUTOSAR\_SWS\_FlexRayISOTransportLayer - AUTOSAR confidential -

StartFrame (STFU)

FrTp\_Sender FrTp\_Receiver

**t t**

<span id="page-26-0"></span>**Figure 5: Frame sequence of an unsegmented unacknowledged data transfer with known message length**⌋ ()

**7.2.2.2 Unsegmented acknowledged data transfer with known message length**

**[SWS\_FrTp\_01008]** ⌈ According to ISO 10681-2 [\[16\]](#page-13-2) the FrTp module supports

StartFrame\_ACK (STFA)

FrTp\_Sender FrTp\_Receiver

FlowControl\_ACK (FC.ACK)

**t t**

<span id="page-26-1"></span>**Figure 6: Frame sequence of an unsegmented acknowledged data transfer with known message length**⌋ ()

**7.2.2.3 Segmented unacknowledged data transfer with known message length**

**[SWS\_FrTp\_01009]** ⌈ According to ISO 10681-2 [\[16\]](#page-13-2) the FrTp module shall

message length as depict in [Figure 7.](#page-27-0)

support a segmented unacknowledged data transfer with known

length as depict in [Figure 6.](#page-26-1)

an unsegmented acknowledged data transfer with known message

27 of 112 Document ID 589: AUTOSAR\_SWS\_FlexRayISOTransportLayer - AUTOSAR confidential -

StartFrame (STFU)

FrTp\_Sender FrTp\_Receiver

FlowControl\_CTS (FC.CTS)

ConsecutiveFrame (CF) ConsecutiveFrame (CF) ConsecutiveFrame\_EOB (CFEOB)

> FlowControl\_CTS (FC.CTS)

ConsecutiveFrame (CF) LastFrame (LF)

**t t**

<span id="page-27-0"></span>**Figure 7: Frame sequence a segmented unacknowledged data transfer with known message length**⌋ ()

**7.2.2.4 Segmented acknowledged data transfer with known message length**

length as depict in [Figure 8.](#page-28-0)

**[SWS\_FrTp\_01010]** ⌈ According to ISO 10681-2 [\[16\]](#page-13-2) the FrTp module shall

support a segmented acknowledged data transfer with known message

28 of 112 Document ID 589: AUTOSAR\_SWS\_FlexRayISOTransportLayer - AUTOSAR confidential -

StartFrame\_ACK (STFA)

FrTp\_Sender FrTp\_Receiver

ConsecutiveFrame (CF) ConsecutiveFrame (CF) ConsecutiveFrame\_EOB (CFEOB)

FlowControl\_CTS (FC.CTS)

FlowControl\_CTS (FC.CTS)

ConsecutiveFrame (CF) LastFrame (LF)

FlowControl\_ACK (FC.ACK)

**t t**

<span id="page-28-0"></span>**Figure 8: Frame sequence of a segmented acknowledged data transfer with known message length**⌋ ()

**[SWS\_FrTp\_01011]** ⌈ According to ISO 10681-2 [\[16\]](#page-13-2) the FrTp module shall

support a segmented unacknowledged data transfer with unknown

**7.2.2.5 Segmented unacknowledged data transfer with unknown message** 

message length as depict in [Figure 9.](#page-29-0)

**length**

29 of 112 Document ID 589: AUTOSAR\_SWS\_FlexRayISOTransportLayer - AUTOSAR confidential -

StartFrame\_ACK (STFU)

FrTp\_Sender FrTp\_Receiver

FlowControl\_CTS (FC.CTS)

ConsecutiveFrame (CF) ConsecutiveFrame (CF) ConsecutiveFrame\_EOB (CF.EOB)

> FlowControl\_CTS (FC.CTS)

ConsecutiveFrame\_EOB (CF.EOB)

> ConsecutiveFrame (CF) LastFrame (LF)

**t t**

<span id="page-29-0"></span>**Figure 9: Frame sequence of a segmented unacknowledged data transfer with unknown message length**⌋ ()

**7.2.2.6 Segmented acknowledged data transfer with unknown message length**

**[SWS\_FrTp\_01012]** ⌈ According to ISO 10681-2 [\[16\]](#page-13-2) the FrTp module shall

message length as depict in [Figure 10.](#page-30-1)

support a segmented acknowledged data transfer with unknown

ConsecutiveFrame (CF) ConsecutiveFrame (CF) ConsecutiveFrame (CF)

FlowControl\_CTS (FC.CTS)

30 of 112 Document ID 589: AUTOSAR\_SWS\_FlexRayISOTransportLayer - AUTOSAR confidential -

StartFrame\_ACK (STFA)

FrTp\_Sender FrTp\_Receiver

FlowControl\_CTS (FC.CTS)

ConsecutiveFrame (CF) ConsecutiveFrame (CF) ConsecutiveFrame\_EOB (CFEOB)

> FlowControl\_CTS (FC.CTS)

ConsecutiveFrame\_EOB (CFEOB)

> ConsecutiveFrame (CF) LastFrame (LF)

FlowControl\_CTS (FC.ACK)

**t t**

<span id="page-30-1"></span>**Figure 10: Frame sequence of a segmented acknowledged data transfer with unknown message length**⌋ ()

<span id="page-30-0"></span>**7.2.3 Limitation to ISO10681-2**

ConsecutiveFrame (CF) ConsecutiveFrame (CF) ConsecutiveFrame (CF)

FlowControl\_CTS (FC.CTS)

31 of 112 Document ID 589: AUTOSAR\_SWS\_FlexRayISOTransportLayer - AUTOSAR confidential -

The limitations to ISO 10681-2 are described in chapter [4.3](#page-14-3) - [Table 1.](#page-14-4)

I-PDU I-PDU Transmit Receive

**Connection Handler**

Reference FrTpRuntime

includes all parameters to identify a connection link between different communication nodes uniquely. A connection has a fixed assignment between a sender node (representing by a source address), one or more receiver node(s) (representing by a target address), the upper Layer I-PDU source (representing by an I-PDU-ID). Additionally a connection has a reference to a set of N-PDUs (PDU-Pool) which are defined for sending data via FrTp. A reference to connection specific parameters (e.g.

N\_PDU N\_PDU

Transmit Receive

FlexRay

FlexRay Interface

Transport

Protocol

PDU Router

<span id="page-31-0"></span>**7.3 Internal Module behavior specification**

<span id="page-31-1"></span>**7.3.1 Overview**

FrTpConnection Control

Reference

**Term Description**

to fullfill the protocol behaviour according to ISO 10681-2 [\[14\]](#page-13-2).

FrTpConnection

different parts being involved in FrTp layer handling procedure.

FrTpTxPduPool FrTpChannel Reference to current Connection **Connection Handler**

This chapter specifies the internal behaviour of the FlexRay Transport Layer module

**Configuration Runtime**

<span id="page-31-2"></span>Figure 11: FlexRay Transport Module overview [Figure 11](#page-31-2) depicts a division between configuration parts and runtime parts. After the module is initialized it is able to transmit I-PDUs from an upper layer (PDUR) or receive N-PDUs from a lower layer (FrIf). Below there is a short describes of the

FrTpConnection A connection is a configuration parameter set which

[Figure 11](#page-31-2) depicts an abstract overview of the FrTp layer module architecture.

32 of 112 Document ID 589: AUTOSAR\_SWS\_FlexRayISOTransportLayer - AUTOSAR confidential -

timings and timeouts etc.) is defined too.

A connection configuration is a parameter set which includes configuration specific parameter (e.g. timings, timeouts, default parameters etc.). It is referenced by a

implements all communication control mechanisms (e.g. state machine etc.) to handle a communication link via FlexRay. A channel could be allocated by the connection handler to process a required connection. Therefore a channel has a reference to the connection which is currently handled by this channel. If a data transfer has been finished the assignment between the channel and the connection is cleared and the channel could be

module and is responsible for the (re-)allocation of channels and the (re-)assignment of channels and

FrTpConnection

connection.

connections.

free the channel and also the reference to the connection is reset.

the corresponding PDUR-module API.

<span id="page-32-0"></span>**7.3.2 Configuration data**

FrTp sending purpose.

FrTpTxPduPool A Tx-N-PduPool is a set of N-PDUs which are defined for

FrTpChannel A channel is a runtime resource of the FrTp module which

reallocated by another connection. FrTpRuntime FrTpRuntime is a set of runtime parameters which is necessary to control active connections.

If an upper layer module (e.g. COM, DCM etc) wants to transmit data (I-PDU) the PduR module executes the corresponding FrTp layer module API call. The connection handler evaluates the I-PDU-ID (equal to N-SDU-ID from FrTp's point of view) for the corresponding connection. The connection handler allocates a free channel and set channel's connection reference to the selected connection. The channel could now initialize with the connection control parameter set which is access able via the references. The channel process the communication until all data have been transmitted. After the last N-PDU was send the connection handler will

If an N-PDU is received via FlexRay the FrIf executes the corresponding FrTp API call. The connection handler evaluates the target address and the source address of the N-PDU which is part of the Protocol Control Information (PCI). The connection handler search for the corresponding connection, allocates a channel, set the reference to the selected connection and initialize them. Until the last N-PDU was received the connection handler reallocates the channel, skips the reference to the selected connection and delivers the I-PDU to the addressed upper layer by calling

(please refer to chapter [7.3.3.1\)](#page-34-1) Connection Handler The connection handler is an abstract part of the FrTp

Control

33 of 112 Document ID 589: AUTOSAR\_SWS\_FlexRayISOTransportLayer - AUTOSAR confidential -

A connection identifies the sender and the receiver(s) of this particular

For the internal handling of different PDUs across the FlexRay communication stack the I-PDU-ID (N-SDU-ID) identifies the data link to upper layer's sender or receiver

Additionally a connection has a reference to a set of N-PDUs (FrTpTxPduPool) which are defined for sending data via this particular connection. A reference to connection specific parameters, e.g. timings and timeouts etc is defined too

**[SWS\_FrTp\_01013]** ⌈ An FrTpConnection container shall implement all

**[SWS\_FrTp\_01014]** ⌈ For each connection link the FrTp module shall handle,

**[SWS\_FrTp\_01015]** ⌈ The FrTp module shall support a post build time

**[SWS\_FrTp\_01018]** ⌈ Each FrTpConnection shall have a module wide unique

The FrTpTxPduPool contains a list of N-PDUs configured for sending FrTp N-PDUs. An FrTpTxPduPool could be referenced by different FrTpConnections but each FrTpConnection has exactly one reference to one FrTpTxPduPool. (see also [Figure 17\)](#page-59-0). The FrTpTxPduPools are necessary to support dynamic bandwidth

**[SWS\_FrTp\_01017]** ⌈ Each FrTpConnection shall have a module wide

a new instance of FrTpConnection container shall be created. ⌋ ()

unique RemoteAddress / LocalAddress pair (see section

FRTP\_SDUID (N-SDU ID) (see section [10.2](#page-87-0)).⌋ (SRS\_Fr\_05077)

. ⌋ ()

parameters as defined in chapter [10.2.](#page-87-0)⌋ ()

configurable number of connections<sup>3</sup>

**7.3.2.1 FrTpConnection**

modules (see [Figure 2\)](#page-8-0).

(FrTpConnectionConfig).

[10.2](#page-87-0)). 4 ⌋ ()

<span id="page-33-0"></span>**7.3.2.2 FrTpTxPduPool**

assignment for connections.

 3

4

and target address.

An FrTp connection link is defined by

b) a source address of the sender node.

a) a target address of the receiver node(s) and

communication link.

34 of 112 Document ID 589: AUTOSAR\_SWS\_FlexRayISOTransportLayer - AUTOSAR confidential -

The AUTOSAR local address and remote address is mapped to the ISO 10681-2 source address

Post-build time configurable number of connections is required e.g. for gateways. If new connections

are defined during vehicle lifecycle only the connection's parameter set has to be updated.

.

Chapter [7.5.5](#page-58-0) describes the dynamic bandwidth assignment in detail. At this position in specification only the term FrTpTxPduPool shall be introduced and some basic

**[SWS\_FrTp\_01019]** ⌈ An FrTpTxPduPool container shall implement all

**[SWS\_FrTp\_01020]** ⌈ A single FrTpTxPduPool can be referenced by

Note: Configuration of PDU Pools to limit bandwidth to an ECU is described

An FrTpConnectionControl container contains all static (not runtime) parameters, which are necessary to control a connection e.g. initial timer values, timeout control values etc. Each FrTpConnection has an exclusive link to an FrTpConnectionControl container. FrTpConnections with equal control

**[SWS\_FrTp\_01021]** ⌈ An FrTpConnectionControl Container shall implement

As depict in [Figure 11](#page-31-2) also some runtime information are required. All runtime information are encapsulated in containers. This chapter defines all the runtime containers with the corresponding variables in that scope as it necessary to

It's recommended to place all runtime data required for implementation into the

parameters as defined in chapter 10.2.9⌋ ()

different FrTpConnections.⌋ ()

parameters can reference the same FrTpConnectionControl<sup>5</sup>

all parameters as defined in chapter [10.2.](#page-87-0)⌋ ()

**[SWS\_FrTp\_01022]** ⌈ An FrTpConnectionControl container can be referenced by different FrTpConnections.⌋ ()

requirements to FrTpTxPduPools are specified.

in chapter [10.4.4.](#page-106-1)

**7.3.2.3 FrTpConnectionControl**

<span id="page-34-0"></span>**7.3.3 Runtime data**

understand FrTp's work.

<span id="page-34-1"></span>**7.3.3.1 FrTpRuntime**

global FrTpRuntime container too.

**Module Name FrTpRuntime**

<sup>5</sup> Use case: Reducing configuration control container instances

35 of 112 Document ID 589: AUTOSAR\_SWS\_FlexRayISOTransportLayer - AUTOSAR confidential -

**Module Description** This container contains the runtime parameters / variables which

are necessary to handle FlexRay Transport Protocol

This container contains the runtime parameters

This container contains the runtime parameters

This container contains the runtime parameters

/ variables to handle an FrTpConnection.

/ variables to handle an FrTpPduPool.

This parameter implements the current state of the Tx connection (Tx communication state machine according to ISO 10681-2 protocol

This is the reference (pointer to connection) to the current Tx *FrTpConnection*, the channel

This counter counts the number of currently transmitted but not confirmed Fr N-PDUs of the

This counter shall be incremented each time an

This counter shall be decremented each time an transmitted FrTp Tx N-PDU is confirmed by

This is the reference (pointer to

active TxConnection (e.g. SF, CF, LF)

FrTp Tx N-PDU is send by the FrTp.

/ variables for an FrTpChannel.

communication according to ISO 10681-2.

**Container Name Multiplicity Scope / Dependency**

FrTp\_PduPoolRuntime 1..\* FrTp Pdu Pool Runtime:

channel without implementation specific information (e.g. types etc).

FlexRay channel

FrTpChannelNumber Number of that channel

FrTpTxConState FrTp Tx Connection State:

FrTpTxConRef FrTp Tx Connection Reference:

FrTp\_ConCtrlRuntime 1..\* FrTp Connection Control Runtime:

As described above a channel is a runtime resource of the FrTp. A channel could be allocated to handle a connection. This chapter describes the relevant information of a

Description This container contains the parameters and variables of a

FrTpTxChannelState Current state of the Tx channel (idle = 0 or busy = 1)

handling).

FrTpTxConTxPduPendingCounter FrTp Tx Connection Tx Pdu Pending Counter:

is currently processing.

FrTp\_Channel 1..\* FrTp Channel:

**Included Containers**

<span id="page-35-0"></span>**7.3.3.2 FrTpChannel**

Name FrTpChannel

Container parameters and variables

Information Description

36 of 112 Document ID 589: AUTOSAR\_SWS\_FlexRayISOTransportLayer - AUTOSAR confidential -

the FrIf. FrTpTxConTxPduPoolRuntimeRef FrTp TxConnection Tx PDU Pool Runtime Reference:

FrTp\_TxPduPoolRuntime) to the runtime

Note: The runtime container of the PDU Pool

This is the reference (pointer to FrTp\_ConConfigRuntime) to the runtime container of the corresponding Tx connection

Note: The runtime container of the Tx connection configuration controls the connection parameters, which are changeable

This parameter implements the current state of the Rx connection (Rx communication state machine according to ISO 10681-2 protocol

This is the reference (pointer to connection) to the current Rx *FrTpConnection*, the channel

This counter counts the number of currently transmitted but not confirmed Fr N-PDUs of the

This counter shall be incremented each time an

This counter shall be decremented each time a transmitted FrTp Tx N-PDU is confirmed by the FrIf. Therefore that FrTp Rx Connection Tx Pdu Pending Counter toggles only between 0 and 1.

This is the reference (pointer to FrTpTxPduPoolRuntime) to the runtime

Note: The runtime container of the PDU Pool controls the TxConfirmation signals. This reference is required for the transmission control of FlowControl N-PDU during an

container of the corresponding PDU-Pool.

Note: For a full duplex channel configuration (see chapter [7.3.3.2.1\)](#page-38-0) the FrTpTxConTxPduPoolRuntimeRef and the FrTpRxConTxPduPoolRuntimeRef are equal.

ongoing reception on that channel.

active RxConnection (FlowControl).

FrTp Tx N-PDU is send by the FrTp.

container of the corresponding PDU-Pool.

controls the TxConfirmation signals.

FrTpTxConConfigRuntimeRef FrTp Tx Connection Configuration Runtime Reference:

configuration.

during runtime.

FrTpRxChannelState Current state of the Rx channel (idle or busy)

handling).

FrTpRxConTxPduPendingCounter FrTp Rx Connection Tx Pdu Pending Counter:

FrTpRxConTxPduPoolRuntimeRef FrTp Rx Connection Tx PDU Pool Runtime Reference:

is currently processing.

FrTpRxConState FrTp Rx Connection State:

FrTpRxConRef FrTp Rx Connection Reference:

37 of 112 Document ID 589: AUTOSAR\_SWS\_FlexRayISOTransportLayer - AUTOSAR confidential -

This is the reference (pointer to FrTpConConfigRuntime) to the runtime container of the corresponding Rx connection

Note: The runtime container of the Rx connection configuration controls the connection parameters, which are changeable

FrTpRxConConfigRuntimeRef FrTp Rx Connection Configuration Runtime Reference:

configuration.

during runtime.

**[SWS\_FrTp\_00228]** ⌈ The FrTp module shall support concurrently work of

**[SWS\_FrTp\_00088]** ⌈ The exact number of provided channels shall be

**[SWS\_FrTp\_01025]** ⌈ The runtime variable *FrTpRxChannelState* shall be

**[SWS\_FrTp\_01026]** ⌈ The runtime variable *FrTpRxChannelState* shall be

**[SWS\_FrTp\_01117]** ⌈ The runtime variable *FrTpTxChannelState* shall be

**[SWS\_FrTp\_01118]** ⌈ The runtime variable *FrTpTxChannelState* shall be

**Note:** The error handling for the case if no FrTpChannel resource is available

configurable by the parameter FrTpChanNum (see section [10.2\)](#page-87-0)⌋ ()

switched from "idle" state to "busy" state if the channel is allocated

switched from "busy" state to "idle" state if the channel is free after an

switched from "idle" state to "busy" state if the channel is allocated

switched from "busy" state to "idle" state if the channel is free after an

(*FrTpTxChannelState* ≠ idle) for data transmission is specified in

.⌋ ()

No included containers

multiple FrTpChannels<sup>6</sup>

for an Rx connection.⌋ ()

Rx connection is closed.⌋ ()

for an Tx connection.⌋ ()

Tx connection is closed.⌋ ()

**[\[SWS\\_FrTp\\_01041](#page-45-0)**.

38 of 112 Document ID 589: AUTOSAR\_SWS\_FlexRayISOTransportLayer - AUTOSAR confidential -

concurrent connections. Hence the number of supported channels shall be configurable.

6 The number of channels represents the number of connections, which could be handled concurrently for the same direction. Therefore it is an indication of the performance of the FrTp. On the other hand a Gateway requires more channels than normal ECUs because a gateway handles more

connection. [Figure 12](#page-38-1) depicts a Full Duplex

Normally a Full Duplex channel supports concurrent transmission and reception of Fr

**FC SF, CF, LF**

**FC**

Figure 12: Full Duplex Overview

<span id="page-38-1"></span>On the other hand a Half Duplex channel supports only a data transfer for one direction. The fact that an Rx transmission has also to send a FlowControl or a Tx transmission has to receive a FlowControl is not similar to a full duplex connection. [Figure 13](#page-38-2) depicts a half duplex FrTp\_Channel, where either a Tx or a Rx Connection

FrTpTxConRef FrTpRxConRef **FrTpChannel**

Reference Reference

**Tx Rx**

**FC SF, CF, LF**

**FC**

<span id="page-38-2"></span>Figure 13: Half Duplex Overview The final functionality of FrTpChannels depends on implementation and therefore it is

**SF, CF, LF**

FrTpTxConRef FrTpRxConRef **FrTpChannel Tx Rx**

Reference Reference

**SF, CF, LF**

<span id="page-38-0"></span>**7.3.3.2.1 Full Duplex and Half Duplex**

Reference

**FrTp**

**FrIf**

implementation.

FrTpConnection Control

FrTpTxPduPool

is processed.

FrTpConnection Control

FrTpTxPduPool

 7 FrTpConnection

Reference

not specified in this document.

**FrTp**

**FrIf**

FrTpConnection

N-PDUs at the same time for the same<sup>7</sup>

39 of 112 Document ID 589: AUTOSAR\_SWS\_FlexRayISOTransportLayer - AUTOSAR confidential -

Theoretically it is possible that two ECUs transferring data to each other at the same time. That means that each ECU is sender and receiver concurrently. If both ECUs have only one Remote Address and one Local Address the FrTp shall evaluate the PCI to distinguish whether a PDU for Rx-Direction (CF or LF) or a PDU for Tx-direction (FC) was received. This is a full duplex mechanism.

AUTOSAR CP Release 4.3.1

FrTpConnection Control FrTpConnection

Reference

FrTpTxPduPool

Runtime value of FrTpSCexp parameter. This parameter could be changed via API-Call "FrTp\_ChangeParameter" and differs

Runtime value of FrTpMaxNbrOfNPduPerCycle parameter. This parameter could be changed via API-Call "FrTp\_ChangeParameter" and differs

than from the configured default value.

than from the configured default value.

This container contains the ConnectionControl runtime data.

<span id="page-39-1"></span>**7.3.3.3 FrTpConnectionControlRuntime**

implementation specific information (e.g. types etc).

Information Description

Description FrTp Connection Control Runtime:

Name FrTpConCtrlRuntime

Container parameters and variables

No included containers

not<sup>8</sup>

power up.⌋ ()

 8

FrTp\_Init().⌋ ()

.⌋ ()

This variable is used for development error detection.

<span id="page-39-0"></span>**7.4 Initialization and shutdown**

FRTP\_OFF and FRTP\_ON.⌋ ()

This chapter describes the relevant information of Connection Control without

FrTpSCexpRuntime FRTP\_SEPARATION\_CYCLE\_EXPONEN T

FrTpMaxNbrOfNPduPerCycleRuntime FRTP\_MAX\_NUMBER\_OF\_NPDU\_PER\_C YCLE

**[SWS\_FrTp\_01028]** ⌈ The FrTp module shall have two internal states,

**[SWS\_FrTp\_01029]** ⌈ The FrTp module shall implement a static status

**[SWS\_FrTp\_01030]** ⌈ The FrTp module shall be in the FRTP\_OFF state after

**[SWS\_FrTp\_01032]** ⌈ The FrTp module shall change to the internal state FRTP\_ON when the FrTp has been successfully initialized by the service primitive

variable *FrTpState* to denote whether the FrTp module is initialized or

40 of 112 Document ID 589: AUTOSAR\_SWS\_FlexRayISOTransportLayer - AUTOSAR confidential -

**[SWS\_FrTp\_01033]** ⌈ The FrTp module shall performed normal FrTp

**[SWS\_FrTp\_01034]** ⌈ The service primitive FrTp\_Init shall initialize all

**[SWS\_FrTp\_01035]** ⌈ If the FrTp module is in the global state FRTP\_ON, a

**[SWS\_FrTp\_01036]** ⌈ The FrTp module shall change to the internal state

**[SWS\_FrTp\_01037]** ⌈ The FrTp module shall raise an development error

a) development error detection for the FrTp module is enabled and b) any function (except FrTp\_GetVersionInfo) is called before the

function FrTp\_Init has been called. ⌋ (SRS\_Fr\_05089)

nor receptions are in progress. ⌋ (SRS\_Fr\_05088)

FrTp module is in the FRTP\_ON state<sup>9</sup>

connections.⌋ (SRS\_Fr\_05088)

executed successfully.⌋ ()

FRTP\_E\_UNINIT when

 9

Stack.

operation tasks (e.g. segmentation, reassembly etc.) only when the

global variables of the module and sets all transport protocol connections in a sub-state of FRTP\_ON, in which neither transmissions

call of the service primitive FrTp\_Init shall return the module to an uncritical idle state (idle state = FRTP\_ON, but neither transmission nor reception are in progress) and the module shall loose all current

FRTP\_OFF when the service primitive FrTp\_Shutdown() has been

.⌋ ()

41 of 112 Document ID 589: AUTOSAR\_SWS\_FlexRayISOTransportLayer - AUTOSAR confidential -

This requires that FrTp\_Init() is called before the normal FrTp functionality is used by the COM-

PowerDown FRTP\_OFF

42 of 112 Document ID 589: AUTOSAR\_SWS\_FlexRayISOTransportLayer - AUTOSAR confidential -

The FrTp module uses several flags to signal internal states. (see also sequence diagrams in Chapter [9\)](#page-84-0). This chapter describes the flags required for inter-module

FRTP\_ON

Diagram 2: FrTp Initialization and shutdown state diagram

This chapter covers all topics of FrTp module data transfer processing if transmission of data (Fr N-SDU) is requested by an upper layer (e.g. COM, DCM etc.) via PduR module or if data (Fr N-PDUs) have been received via FrIf module. For a better understanding the different topics are encapsulated in several sub-clauses starting with the basic definition of data transfer and reception. Buffer handling is described

The FlexRay protocol stack supports two different buffer access modes for data

<span id="page-41-1"></span>Due to this fact there are two different sequences for data transfer processing.

**FrTp\_Shutdown() FrTp\_Init()** [without Error(s) ]

**FrTp\_Init()** [with Error(s) ]

**FrTp\_Init()** [without Error(s) ]

<span id="page-41-0"></span>**7.5 Data Transfer Processing**

a) Immediate Buffer Access Mode b) Decoupled Buffer Access Mode

within an additional chapter.

transmission:

**7.5.1 Flags**

state handling.

PowerUp

AUTOSAR CP Release 4.3.1

PowerDown

The TX\_SDU\_AVAILABLE flag is set by the service primitive *FrTp\_Transmit* to

**[SWS\_FrTp\_00415]** ⌈ The TX\_SDU\_AVAILABLE flag shall exist for every

**[SWS\_FrTp\_00416]** ⌈ The TX\_SDU\_AVAILABLE flag shall indicate an Fr N-

**Note:** For detailed information about set and reset conditions and behaviour please refer to chapter [7.5.2](#page-43-0) and **[\[SWS\\_FrTp\\_01057](#page-48-0)**].

The TX\_SDU\_UNKNOWN\_MSG\_LENGTH flag is set by the service primitive *FrTp\_Transmit* to indicate the N-SDU transmit request with an unknown message length. Depending on the status of that flag the FrTp module will recall the service

**[SWS\_FrTp\_01101]** ⌈ The TX\_SDU\_UNKNOWN\_MSG\_LENGTH flag shall indicate

**[SWS\_FrTp\_01102]** ⌈ The TX\_SDU\_UNKNOWN\_MSG\_LENGTH flag shall exist

**Note:** For detailed information about set and reset conditions and behaviour please refer to chapter [7.5.2](#page-43-0) and **[\[SWS\\_FrTp\\_01124](#page-49-0)**].

The RX\_PDU\_AVAILABLE flag is set by the service primitive *FrTp\_RxIndication* to

**[SWS\_FrTp\_00418]** ⌈ The RX\_PDU\_AVAILABLE flag shall exist for every Fr

**Note:** For detailed information about set and reset conditions and behaviour please refer to chapter [7.5.3](#page-53-0) and **[\[SWS\\_FrTp\\_01074](#page-55-0)**].

N-PDU, which is configured to be received by the FrTp module.⌋ ()

<span id="page-42-0"></span>an Fr N-SDU transmit request with unknown message length.⌋ ()

primitive *PduR\_FrTpCopyTxData* several times until all data are transmitted.

SDU transmit request for a configured connection on an allocated

<span id="page-42-2"></span>**7.5.1.1 TX\_SDU\_AVAILABLE** 

indicate the N-SDU transmit request.

channel.⌋ ()

channel.⌋ ()

<span id="page-42-1"></span>**7.5.1.2 TX\_SDU\_UNKNOWN\_MSG\_LENGTH** 

for every channel.⌋ ()

**7.5.1.3 RX\_PDU\_AVAILABLE** 

**7.5.1.4 RX\_ERROR**

indicate the reception of an N-PDU.

43 of 112 Document ID 589: AUTOSAR\_SWS\_FlexRayISOTransportLayer - AUTOSAR confidential -

The RX\_ERROR<sup>10</sup> flag is required in case transmission with acknowledgement and retry is configured. During a segmented data reception an error could occur but sending FlowControl is currently not possible. In that case the information about an

**[SWS\_FrTp\_00428]** ⌈ The RX\_ERROR flag shall exist for every

**[SWS\_FrTp\_00429]** ⌈ The RX\_ERROR flag shall indicate that an error

**[SWS\_FrTp\_00430]** ⌈ The RX\_ERROR flag shall be cleared after the reaction

SOURCE\_ADDRESS\_16 and TARGET\_ADDRESS\_16 as local address and remote address of the transmitted N-PDUs and to identify received flow control N-PDUs.⌋ ()

**[SWS\_FrTp\_01205]** ⌈ If FrTpLa and/or FrTpRa are configured for a transmitted N-SDU, they are used even when the addressing information is the provided by the upper layer. If not, the address information in the N-PDUs shall be set according to

This chapter defines a data transfer requested by an upper layer (e.g. COM, DCM

(Retry, Negative Acknowledgement, abortion).⌋ ()

**[SWS\_FrTp\_01204]** ⌈ During transmission, the FrTp shall use addressing

information provided by the upper layer via the meta data items

<span id="page-43-1"></span>**7.5.2.1 Transmit Data via 'Immediate Buffer Access' Mode**

occurred during a segmented reception.⌋ ()

error has to be stored until sending a FlowControl is allowed.

FrTpChannel.⌋ ()

<span id="page-43-0"></span>**7.5.2 Transmit Data**

the provided address information.⌋ ()

etc.) via 'Immediate Buffer Access' Mode.

<sup>10</sup> Refer ISO 10681-2 – chapter 7.5.7.2.3.

44 of 112 Document ID 589: AUTOSAR\_SWS\_FlexRayISOTransportLayer - AUTOSAR confidential -

06. Call routine PduR\_FrTpCopyTxData(TxSDU-ID,..)

08. Call routine PduR\_FrTpCopyTxData(TxSDU-ID,..)

03. Allocate free channel and set connection 04. Set Flag TX\_SDU\_AVAILABLE (TxSDU-ID)

09. Prepare Address Information and PCI 10. Call routine FrIf\_Transmit (TxPDU-ID)

07. Allocate free TxPDU-ID

**IF:** 14. FlowControl reception is expected **THEN:** 15. Wait until FlowControl is received

12. Set TxPduState <sup>=</sup> "Idle"

19. Reset Flag TX\_SDU\_AVAILABLE

Figure 14: Transmit data overview in 'Immediate Buffer Access' mode

20. Call PduR\_TxConfirmation(TxSDU-ID,..)

**ELSE:** 16. Continue at step 17

**ELSE:** 21. Continue at step 06

<span id="page-44-0"></span>[Figure 14](#page-44-0) depicts the internal processing for data transmission in principle <sup>11</sup> if "Immediate Buffer Access" mode is configured<sup>12</sup>. Below there is a description of the

**[SWS\_FrTp\_00136]** ⌈ Sending Fr N-SDU data shall always be initiated by the

<span id="page-44-1"></span>**[SWS\_FrTp\_01043]** ⌈ The FrTp module shall evaluate the value of

requested

requested.⌋ ()

**[SWS\_FrTp\_01044]** ⌈ If support unknown message length is configured the

service primitive call of FrTp*\_*Transmit (see chapter [8.3.3.1\)](#page-77-1). ⌋ ()

**SduLength = 0:** Transmission with unknown message length is

**SduLength ≠ 0:** Transmission with known message length is

FrTp module shall set the flag [TX\\_SDU\\_UNKNOWN\\_MSG\\_LENGTH](#page-42-0) according to the result of **[\[SWS\\_FrTp\\_01043](#page-44-1)** (see also chapter

**THEN:** 18. Free Channel

**IF:** 17. All SDU data transmitted

**11. FrTp\_TxConfirmation**

**01. FrTp\_Transmit (TxSDU-ID,..)** 02. Evaluate TxSDU-ID

**05. FrTp\_Main**

**13. FrTp\_Main**

PduR

FrTp

FrIf

t

**Step 1 - 4**

t

t

PduInfoType.SduLength:

[7.5.1.2\)](#page-42-1).⌋ ()

different steps which are necessary to transmit data via FrTp.

45 of 112 Document ID 589: AUTOSAR\_SWS\_FlexRayISOTransportLayer - AUTOSAR confidential -

functionality (e.g. transmit cancellation) or internal behaviour (e.g. internal control data handling, return

<sup>11</sup> [Figure 14](#page-44-0) depicts only the overview of data transmission for a single channel without further

values etc.). Also a schedule for data transfer in concurrent channels is not described here. <sup>12</sup> Buffer access mode is configured for each N-PDU and is referenced via the PDU-Pool.

**[SWS\_FrTp\_01134]** ⌈ The FRTP module shall raise an development error

The service primitive parameter TxPduId shall be used to select the correct connection. This shall be done by searching for the correct entry within the FrTpConnection container (FrTpConnection.FrTpTxSduId). If a valid parameter TxPduId is given, the FrTp module shall search for a free channel resource (FrTpTxChannelState = Idle) and allocate them to control the

**[SWS\_FrTp\_01038]** ⌈ An ongoing data transfer shall be signalled by the flag

**[SWS\_FrTp\_01039]** ⌈ The service primitive shall set the flag

**[SWS\_FrTp\_01040]** ⌈ If the current parameter TxPduId is not supported the

<span id="page-45-0"></span>**[SWS\_FrTp\_01041]** ⌈ If no free channel is available (FrTpTxChannelState

**[SWS\_FrTp\_01185]** ⌈ The FrTp module shall raise a runtime error

**[SWS\_FrTp\_01200]** ⌈ If the request for a message transmission has not been

b) a free channel resource is available (FrTpTxChannelState =

a) shall be terminated and the return value shall be set to E\_NOT\_OK

b) the FrTp module shall raise an development error [FRTP\\_E\\_INVALID\\_PDU\\_SDU\\_ID](#page-73-0) when development error detection for

≠ Idle) the service primitive FrTp\_Transmit shall be terminated and the return value shall be set to E\_NOT\_OK (see also chapter

accepted due to another transmission for the specified address information is active; then FrTp\_Transmit shall return E\_NOT\_OK.⌋

TX\_SDU\_AVAILABLE (see also chapter [7.5.1.1\)](#page-42-2).⌋ ()

1. a transmission with unknown message length is detected and 2. support of unknown message legth is not configured and

3. development error detection is enabled for the FrTp module.⌋

FRTP\_E\_UMSG\_LENGTH\_ERROR when

TX\_SDU\_AVAILABLE only, if a) the requested TxPduId is valid

service primitive FrTp\_Transmit

(see also chapter 8.2.1) and

the FrTp module is enabled.⌋ ()

Idle)⌋ ()

8.2.1)<sup>13</sup>

()

channels resources are configured.

.⌋ ()

FRTP\_E\_NO\_CHANNEL.⌋ ()

()

requested Tx data transfer.

46 of 112 Document ID 589: AUTOSAR\_SWS\_FlexRayISOTransportLayer - AUTOSAR confidential -

<sup>13</sup> This scenario could occur on gateways, if communication via more connections is requested than

If the TX\_SDU\_AVAILABLE flag is set, the FrTp module has to evaluate the length of the currently available FrTp N-SDU data by calling the service primitive PduR\_FrTpCopyTxData()<sup>14</sup> a first time. With knowledge of the available data size FrTp module scans the FrTpTxPduPool and allocates the first free FrTpPdu for that data transfer. Depending on the available FrTp-N-SDU length and the FrTpTxPduPool's free FrTpPdu length the FrTp module decides whether segmentation is necessary or not for that N-SDU transfer. By calling the service primitive PduR\_FrTpCopyTxData() the data shall be copied to the corresponding buffer. In a next step the corresponding Address Information and PCI are prepared and the service primitive FrIf\_Transmit is called with the corresponding TxPduId.

**[SWS\_FrTp\_01042]** ⌈ If the TX\_SDU\_AVAILABLE flag is set, the FrTp module

**[SWS\_FrTp\_01045]** ⌈ The FrTp module shall always allocate the first free

**[SWS\_FrTp\_01046]** ⌈ If a free FrTpTxPdu is identified, the FrTp module shall

**[SWS\_FrTp\_01047]** ⌈ If no free FrTpTxPdu is identified, the FrTp module shall

Note: FrTp module shall postpone the processing for the corresponding

SWS\_FrTp\_01046 or a timeout occurs (see section 7.5.8).

<span id="page-46-0"></span>**[SWS\_FrTp\_01048]** ⌈ The FrTp module shall decide whether segmentation for

<sup>14</sup> The available data length evaluation depends on different scenarios the FrTp is used in.

parameter of the FrTp\_Transmit service primitive. An additional evaluation by calling PduR\_FrTpCopyTxData(..) is possible to have equal evaluation sequences for known and unknown message length transfers but could be skipped by runtime optimisation (implementation

use this FrTpTxPdu to continue current transmission process.⌋ ()

currently available FrTp N-SDU Length information.⌋ ()

also chapter [7.3.2.2\)](#page-33-0).⌋ ()

function call.⌋ ()

also [Diagram 3\)](#page-47-0). ⌋ ()

evaluate the length of the currently stored FrTp-N-SDU.

currently available (received) data length in the gateway buffer.

dependency).

shall call the service primitive PduR\_FrTpCopyTxData() to get the

FrTpTxPdu while scanning the corresponding FrTpTxPduPool (see

postpone processing for the corresponding connection till the next main

connection until either free FrTpTxPdu is identified according to

the requested N-SDU transfer is required or not depending on the length information of the first allocated FrTpTxPdu from an FrTpTxPduPool for the currently processed FrTpConnection (see

**Step 5 - 10**

47 of 112 Document ID 589: AUTOSAR\_SWS\_FlexRayISOTransportLayer - AUTOSAR confidential -

- In case of a Gateway which routes N-SDUs of different bus systems it is necessary to get the

- In case of a normal ECU which transfers data with unknown message lengths it is necessary to

- In case an ECU transmits data with known message length the Tx data length is given by the

48 of 112 Document ID 589: AUTOSAR\_SWS\_FlexRayISOTransportLayer - AUTOSAR confidential -

<sup>15</sup> FrTp transmits always the real amount of data stored in the corresponding buffer. FrTp is not responsible for fill bytes. Fill up N-SDUs to a configured frame size is done within lower layers (e.g. FrIf or FlexRay Driver). The FrTp only decides whether segmentation is necessary or not and to segment N-PDU Consecutive Frames to the maximum length of the corresponding PDU of the

FrTpTxSdu.Length > ( FrTpTxPdu.Length - AI.Length - PCI.Length )

the connection mode (1:1 or 1:n).

specification ISO 10681-2 [\[16\].](#page-13-2)⌋ ()

the recently allocated FrTpTxPdu.⌋ ()

transmit buffer.⌋ ()

**Step 11 - 12**

FrTpTxPdu.

PduPool.

Segmentation is required Segmentation is not required **yes no**

Diagram 3: Segmentation decision

<span id="page-47-0"></span>Note: The decision whether segmentation is possible or not depends also on

**[SWS\_FrTp\_01123]** ⌈ The FrTp module shall call the service primitive

**[SWS\_FrTp\_01049]** ⌈ The FrTp module shall prepare the Address Information

**[SWS\_FrTp\_01050]** ⌈ The FrTp module shall initiate an N-PDU data transfer

**[SWS\_FrTp\_01051]** ⌈ The FrTp shall set the corresponding data length

If the N-PDU was successfully transmitted by the FrIf module, the FrIf module shall call the service primitive FrTp\_TxConfirmation with result E\_OK. Within this service primitive the FrTp module shall reset the state of the corresponding

PduInfoType to the exact data length of the buffer<sup>15</sup>

PduR\_FrTpCopyTxData() to copy the currently available FrTp N-SDU data with a length of FrTpTxPdu length to the corresponding

and PCI according to the result of **[\[SWS\\_FrTp\\_01048](#page-46-0)** as defined in

by calling the service primitive FrIf\_Transmit() with the TxPduId of

referenced by the service primitive FrIf\_Transmit's parameter

.⌋ ()

Initial processing of FrTpTxSdu

**[SWS\_FrTp\_01052]** ⌈ The service primitive FrTp\_TxConfirmation shall be

**[SWS\_FrTp\_01053]** ⌈ The service primitive FrTp\_TxConfirmation shall be

**[SWS\_FrTp\_01054]** ⌈ The service primitive FrTp\_TxConfirmation shall

Depending on ISO-10681-2 protocol handling in some cases a response N-PDU (Flow Control) from the receiver is expected by the sender. Hence the sender has to wait until the response N-PDU (Flow Control) is received and continue processing

**[SWS\_FrTp\_01055]** ⌈ The FrTp module shall implement a timing and timeout

If all N-SDU data are transmitted the FrTp module shall free all allocated resources

If the data transmission is pending, the FrTp module shall continue the data transfer

**[SWS\_FrTp\_01056]** ⌈ The FrTp module shall free the allocated channel

b) FrTp\_TxConfirmation was given with result E\_OK and

d) FrTp\_TxConfirmation was given with result E\_NOT\_OK.

<span id="page-48-0"></span>**[SWS\_FrTp\_01057]** ⌈ The FrTp module shall reset the flag

b) FrTp\_TxConfirmation was given with result E\_OK and

c) the final acknowledge is received in case acknowledge is configured.

c) the final acknowledge is received in case acknowledge is configured.

and reset all flags which signals an ongoing data transfer for this connection.

behaviour as defined in chapter [7.5.8](#page-65-0)⌋ ()

(FrTpTxChannelState = Idle) if a) all Tx N-SDU data are transmitted and

a) all N-SDU data are transmitted and

TX\_SDU\_AVAILABLE, if:

transmission of the corresponding N-PDU.⌋ ()

()

**Step 13 - 16**

after reception.

**Step 17 - 21**

at step 6.

Or

⌋ ()

Or

⌋ ()

called by the underlying layer module after a successful or failed

called by the underlying layer module with the corresponding FrTpTxConfirmationPduId of the successful transmitted PDU.⌋ ()

reset the state of the corresponding FrTpTxPdu (N-PDU) to "idle". ⌋

49 of 112 Document ID 589: AUTOSAR\_SWS\_FlexRayISOTransportLayer - AUTOSAR confidential -

d) FrTp\_TxConfirmation was given with result E\_NOT\_OK.

<span id="page-49-0"></span>**[SWS\_FrTp\_01124]** ⌈ The FrTp module shall reset the flag

b) FrTp\_TxConfirmation was given with result E\_OK and

**[SWS\_FrTp\_01058]** ⌈ The FrTp module shall always call the service primitive

b) FrTp\_TxConfirmation was given with result E\_OK and

**[SWS\_FrTp\_01198]** ⌈ If an FC frame is received with an invalid FS or with FS

**[SWS\_FrTp\_01199]** ⌈ If an FC frame is received with the FS set to ACK\_RET,

PduR\_FrTpTxConfirmation with the result E\_NOT\_OK.⌋ ()

PduR\_FrTpTxConfirmation with the result E\_NOT\_OK.⌋ ()

[Figure 15](#page-50-0) depicts the internal processing for data transmission in principle <sup>16</sup> if "Decoupled Buffer Access" mode is configured<sup>17</sup>. Below there is a description of the

after the transmission request was accepted.

a) all N-SDU data are transmitted and

Otherwise the result shall be E\_NOT\_OK.

**7.5.2.2 Transmit Data via 'Decoupled Buffer Access' Mode**

different steps which are necessary to transmit data via FrTp.

c) the final acknowledge is received in case acknowledge is configured

d) if transmission was aborted or FrTp\_TxConfirmation was given with

PduR\_FrTpTxConfirmation for the corresponding FrTpTxSdu ID

c) the final acknowledge is received in case acknowledge is configured.

set to OVFLW or ABT, the FrTp module shall abort the transmission of this message and notify the upper layer by calling the callback function

where the BP points to a position outside the buffer of the sender, then the FrTp module shall abort the transmission of this message and notify the upper layer by calling the callback function

[TX\\_SDU\\_UNKNOWN\\_MSG\\_LENGTH](#page-42-0), if: a) all N-SDU data are transmitted and

result E\_NOT\_OK.⌋ ()

The result shall be E\_OK if

or

⌋ ()

17

Pool.

50 of 112 Document ID 589: AUTOSAR\_SWS\_FlexRayISOTransportLayer - AUTOSAR confidential -

Buffer access mode is configured for each N-PDU (refer to FrIf) and is referenced via the PDU-

functionality (e.g. transmit cancellation) or internal behaviour (e.g. internal control data handling, return values etc.). Also a schedule for data transfer in concurrent channels is not described here.

<sup>16</sup> [Figure 15](#page-50-0) depicts only the overview of data transmission for a single channel without further

06. Call routine PduR\_FrTpCopyTxData(TxSDU-ID,..)

12. Copy N-PDU to provided buffer 08. Call routine PduR\_FrTpCopyTxData(TxSDU-ID,..) 09. Prepare Address Information and PCI 10. Call routine FrIf\_Transmit (TxPDU-ID)

03. Allocate free channel and set connection 04. Set Flag TX\_SDU\_AVAILABLE (TxSDU-ID)

07. Allocate free TxPDU-ID

**IF:** 16. FlowControl reception is expected **THEN:** 17. Wait until FlowControl is received

21. Reset Flag TX\_SDU\_AVAILABLE

\_TxConfirmation(TxSDU-ID,..)

14. Set TxPduState <sup>=</sup> "Idle"

**ELSE:** 18. Continue at step 18

**THEN:** 20. Free Channel

Step 01 - 10 in 'decoupled access mode' are equal to step 01 – 10 in 'immediate

For step 09 it is recommended to set the address information and PCI to a local buffer because the service primitive *FrTp\_TriggerTransmit* is called in interrupt mode and therefore the processing time to copy the complete N-PDU (Address

**[SWS\_FrTp\_01059]** ⌈ The service primitive *FrTp\_TriggerTransmit* shall

**[SWS\_FrTp\_01060]** ⌈ The service primitive *FrTp\_TriggerTransmit* shall

be called by the FrIf module to propagate FrTp N-PDUs to the lower

copy the Address Information, PCI and N-SDU data to the corresponding buffer, which is referenced by the service primitive

Information, PCI and (part of) SDU data) shall be as short as possible.

layers (e.g. FlexRay Driver).⌋ ()

parameter PduInfoType.⌋ ()

22. Call PduR

**ELSE:** 23. Continue at step 6

Figure 15: Transmit data overview in 'Decoupled Buffer Access' mode

**IF:** 19. All SDU data transmitted

**13. FrTp\_TxConfirmation**

**11. FrTp\_TriggerTransmit**

**15. FrTp\_Main**

**01. FrTp\_Transmit (TxSDU-ID,..)** 02. Evaluate TxSDU-ID

**05. FrTp\_Main**

PduR

FrTp

FrIf

t

<span id="page-50-0"></span>**Step 01 - 10**

**Step 11 - 12**

t

access mode'. Please refer chapter [7.5.2.1.](#page-43-1)

t

51 of 112 Document ID 589: AUTOSAR\_SWS\_FlexRayISOTransportLayer - AUTOSAR confidential -

**[SWS\_FrTp\_01061]** ⌈ The service primitive *FrTp\_TriggerTransmit* shall

Steps 13 - 23 in 'decoupled access mode' are equal to step 10 – 20 in 'immediate

ISO10681-2 supports the possibility to transmit data with an unknown message

**[SWS\_FrTp\_01062]** ⌈ The functionality to support data transmission with

**[SWS\_FrTp\_01063]** ⌈ If a 1:n connection is configured (parameter

**[SWS\_FrTp\_01187]** ⌈ The FrTp module shall raise a runtime error

**[SWS\_FrTp\_01064]** ⌈ An upper layer's data transmission with unknown

**[SWS\_FrTp\_01065]** ⌈ During an ongoing data transfer with unknown message

**[SWS\_FrTp\_01066]** ⌈ An ongoing upper layer's data transmission with

within the service primitive is set to 0 ('zero').⌋ ()

unknown message length shall be configurable by compiler switch.⌋ ()

FRTP\_MULTIPLE\_RECEIVER\_CON is set), a Data transfer with unknown message length shall not be processed<sup>18</sup> and the service primitive call FrTp\_Transmit shall be rejected with the return value

a) a 1:n connection is requested as described in SWS\_FrTp\_01063.

message length shall be initiated by an calling the service primitive FrTp\_Transmit with the service primitive parameter PduLength = 0

length the service primitive parameter Length of the service primitive PduR\_FrTpCopyTxData() shall be set to the value of the currently

unknown message length shall be finished, if the parameter length

**Step 13 - 23**

length.

access mode'. Please refer chapter [7.5.2.1.](#page-43-1)

E\_NOT\_OK.⌋ ()

⌋ ()

('zero') ⌋ ()

a LastFrame have to be transmitted.

FRTP\_E\_SEG\_ERROR when

stored Tx-Buffer's data bytes.⌋ ()

**7.5.2.3 Data Transfer with unknown message length**

set the corresponding data length referenced by the service primitive

parameter PduInfoType to the exact data length of the buffer.⌋ ()

52 of 112 Document ID 589: AUTOSAR\_SWS\_FlexRayISOTransportLayer - AUTOSAR confidential -

<sup>18</sup> Unknown message length data transfer requires segmentation because at least a StartFrame and

**[SWS\_FrTp\_01067]** ⌈ The FrTp module shall add all

**[SWS\_FrTp\_01068]** ⌈ If the FrTpConnectionControl parameter

a) shall raise a runtime error FRTP\_E\_SEG\_ERROR and

length which is transmitted by the LastFrame (LF).⌋ ()

**7.5.2.4 Segmentation condition for data transfer**

the result E\_NOT\_OK.⌋ ()

actions:

PduInfoType.PduLength values to calculate the total message

FRTP\_MULTIPLE\_RECEIVER\_CON (see section [10.2\)](#page-87-0) for the corresponding FrTpConnection is set, the communication handler shall not process a segmentation of an N-SDU and take the following

b) shall abort the transmission of this message and notify the upper layer by calling the callback function PduR\_FrTpTxConfirmation with

53 of 112 Document ID 589: AUTOSAR\_SWS\_FlexRayISOTransportLayer - AUTOSAR confidential -

This chapter defines a data reception on FrTp module requested by the lower layer

**[SWS\_FrTp\_01206]** ⌈ During reception, the FrTp shall forward addressing information received as local address and remote address in the N-PDU to the upper layer via the meta data items SOURCE\_ADDRESS\_16 and TARGET\_ADDRESS\_16, and shall use the same address information when

**[SWS\_FrTp\_01207]** ⌈ If FrTpLa and/or FrTpRa are not configured for a received N-SDU, any received addressing information can be assigned to this N-SDU. N-SDUs with configured FrTpLa and/or FrTpRa shall be preferred during reception over those

Note: The service routine PduR\_FrTpStartOfReception() shall be called in either

[Figure 16](#page-54-0) depicts the internal processing for data reception in principle<sup>19</sup>. Below there is a description of the different steps which are necessary to receive data via FrTp.

<span id="page-53-0"></span>**7.5.3 Receive Data**

FlexRay Interface (FrIf).

transmitting flow control N-PDUs.⌋ ()

without these configuration parameters.⌋ ()

FrTp\_MainFunction() or FrTp\_RxIndication().

54 of 112 Document ID 589: AUTOSAR\_SWS\_FlexRayISOTransportLayer - AUTOSAR confidential -

etc.). Also a schedule for data transfer in concurrent channels is also not described here.

<sup>19</sup> [Figure 16](#page-54-0) depicts only an overview of data reception for a single channel without further functionality (e.g. transmit cancellation) or internal behaviour (e.g. internal control data handling, return values

11. Reset RX\_PDU\_AVAILABLE (RxPduId)

**THEN:** 14. Send FC via FrIf\_Transmit(TxPduId,..)

22. Call PduR\_FrTpRxIndication(RxSduID,..)

**NEXT:** 15. Call routine PduR\_FrTpCopyRxData(RxSduId,..)

**IF:** 16. Not all Rx N-Pdus have been received **THEN:** 17. Wait for next N-PDU(s) and continue at step 01 **ELSE:** 18. **IF:** 19. FlowControl.ACK is required **THEN:** 20. Continoue at step 14

**THEN:** 05. Allocate free channel and set connection 06. Copy data into local buffer

**ELSE:** 08. Search for corresponding channel **NEXT:** 09. Set Flag RX\_PDU\_AVAILABLE (RxPduId)

03. Evaluate Target and Source Address and PCI

07. Call routine PduR\_FrTpStartOfReception(RxSduId,..)

12. Evaluate PCI

**IF:** 13. FlowControl is required

21. Free Channel

<span id="page-54-0"></span>**Figure 16: Receive data overview (FrTp\_RxIndication() shall call PduR\_FrTpStartOfReception() routine)**

**[SWS\_FrTp\_00137]** ⌈ Receiving shall be initiated by the service primitive call

The FrTp module shall validate the RxPduId. If an invalid RxPduId is received, the service primitive FrTp\_RxIndication is terminated. For a valid RxPduId the FrTp module evaluates the target and source address and selects the corresponding FrTpConnection. If a Startframe (STF) is received a free FrTpChannel resource (FrTpRxChannelState = Idle) has to be allocated for that connection. A call of the service primitive PduR\_FrTpStartOfReception signals a new data reception

If a consecutive frame (CF) or a last frame (LF) has been received, the corresponding channel has to be evaluated and the Rx\_PDU\_AVAILABLE flag shall

**[SWS\_FrTp\_01069]** ⌈ The FrTp module shall process a received FrTp N-PDU

b) the FrTp N-PDU's address information matches to the configured

⌋()

a) a valid RxPduId is received and

**10. FrTp\_Main**

**01. FrTp\_RxIndication (PDU-ID)** 02. Evaluate PDU-ID

**IF:** 04. **STF** is received:

PduR

FrTp

FrIf

t

**Step 1 - 9**

to the upper layer.

only if

be set.

t

t

*FrTp\_RxIndication.* 

55 of 112 Document ID 589: AUTOSAR\_SWS\_FlexRayISOTransportLayer - AUTOSAR confidential -

FrTpConnection address information.⌋ ()

**[SWS\_FrTp\_01070]** ⌈ If an invalid (undefined) RxPduId is received the FrTp

**[SWS\_FrTp\_01072]** ⌈ If the address check doesn't match to any configured

<span id="page-55-0"></span>**[SWS\_FrTp\_01074]** ⌈ The service primitive shall set the flag

**[SWS\_FrTp\_01075]** ⌈ If the current parameter RxPduId is not supported the

**[SWS\_FrTp\_01076]** ⌈ If no free channel is available (FrTpRxChannelState

**[SWS\_FrTp\_01186]** ⌈ The FrTp module shall raise a runtime error

**[SWS\_FrTp\_01077]** ⌈ Within the service primitive *FrTp\_RxIndication* the

FrTpConnection the received FrTp N-PDU shall be ignored.⌋ ()

b) the address check matches to a configured FrTpConnection and c) a free channel resource is available (FrTpRxChannelState =

service primitive FrTp\_RxIndication shall be terminated without any

≠ Idle) the service primitive FrTp\_RxIndication shall be

FrTp module shall copy the received StartFrame PDU into a local

**[SWS\_FrTp\_01071]** ⌈ A matching FrTpConnection is only identified if

b) shall raise an development error [FRTP\\_E\\_INVALID\\_PDU\\_SDU\\_ID](#page-73-0) when development error detection for the FrTp module is enabled.⌋ ()

c) the received FrTp N-PDU's "Target Address" (see ISO 10681-2) is equal to the configured FrTpConnection's Local Address

d) the received FrTp N-PDU's "Source Address" (see ISO 10681-2) is equal to the configured FrTpConnection's Remote Address

module shall

a) ignore the FrTp N-PDU and

(FrTpLa, see section [10.2\)](#page-87-0) and

(FrTpRa, see section [10.2\)](#page-87-0).⌋ ()

a) the requested RxPduId is valid and

terminated without any further action.<sup>21</sup>⌋ ()

<sup>21</sup> It is not possible to signal that temporary resource lack to the upper layer because

"PduR\_FrTpStartOfReception" provide no parameter fort hat case.

RX\_PDU\_AVAILABLE only, if

Idle)⌋ ()

further action.<sup>20</sup>⌋ ()

buffer<sup>22</sup>

FRTP\_E\_NO\_CHANNEL.()

. ⌋ ()

<sup>20</sup> If DET is active a corresponding error shall be set.

56 of 112 Document ID 589: AUTOSAR\_SWS\_FlexRayISOTransportLayer - AUTOSAR confidential -

<sup>22</sup> Only the received StartFrame PDU shall be stored temporarry in a local buffer. This is necessray in case of a gateway has temporarry no free resources to process that frame. The correct protocol and timing behavour is ensured if FrTp sends a FlowControl PDU after a free channel was allocated.

**[SWS\_FrTp\_01078]** ⌈ If a new connection is established, the FrTp module

**[SWS\_FrTp\_01193]** ⌈ With the call of *PduR\_FrTpStartOfReception*, the FrTp

According to ISO 10681-2 protocol (evaluate PCI) it is possible that a received N-PDU requires an N-PDU response (e.g. FlowControl). In that case the FrTp module shall allocate the first free N-PDU from the referenced PDU pool, prepare the response and initiate the transmission process by a service primitive call *FrIf\_Transmit* with the corresponding TxPduId. After transmission the FrTp module shall wait for reception of consecutive N-PDUs. If no N-PDU response is

**[SWS\_FrTp\_01080]** ⌈ If transmission of an N-PDU response is required by

**[SWS\_FrTp\_01079]** ⌈ The FrTp module shall extract the N-SDU data from the

**[SWS\_FrTp\_01138]** ⌈ The FrTp module shall initiate the copy process of the

.⌋ ()

**[SWS\_FrTp\_00421]** ⌈ The RX\_PDU\_AVAILABLE flag shall be cleared when

The FrTp module could calculate whether all N-PDUs of an N-SDU are received. If the communication is still ongoing the FrTp module shall continue data reception at

received N-PDU data according to ISO 10681-2⌋ ()

PduR\_FrTpCopyRxData<sup>23</sup>

finished processing the Fr N-PDU.⌋ ()

ISO10681-2 protocol handling, the FrTp module shall send the corresponding N-PDU (e.g. FlowControl) to the initial sender node.⌋ ()

received N-SDU (fragment) by calling the service primitive

indicate start of data reception for an upper layer.⌋ ()

parameter of PduR\_FrTpStartOfReception.⌋ ()

required by protocol the FrTp module shall continue reception handling.

**Step 10 - 14**

**Step 15**

**Step 16 - 17**

**Step 18 - 22**

step 01.

shall call the service primitive *PduR\_FrTpStartOfReception* with the corresponding FrTpRxSdu ID and the expected data length to

shall provide the data and size of STF to the upper layer via *info*

57 of 112 Document ID 589: AUTOSAR\_SWS\_FlexRayISOTransportLayer - AUTOSAR confidential -

<sup>23</sup> The procedure is also used for the "Routing-On-The-Fly" behaviour for gateways.

If all FrTp Rx-PDUs of a complete N-SDU transmission have been received the FrTp module shall send an Acknowledgement if required and free the allocated channel ressource. In a next step the FrTp module shall call the service primitive PduR\_FrTpRxIndication with the corresponding FrTpRxSdu ID to signal upper

**[SWS\_FrTp\_01081]** ⌈ The FrTp module shall free the allocated channel

**[SWS\_FrTp\_01083]** ⌈ The FrTp module shall always call the service primitive

The FrTp according to ISO 10681-2 provides a method to receive data with unknown

**[SWS\_FrTp\_01184]** ⌈ If a data reception with unknown message length shall

**Note:** If the API PduR\_FrTpStartOfReception () is called with a data length of

() with an expected data length of zero ("0").⌋ ()

The FrTp module handles received/transmitted data one frame at a time.

TxConfirmation was given with result E\_OK.

b) all required response N-PDUs (FlowControl) are transmitted and

*PduR\_FrTpRxIndication* after *PduR\_FrTpStartOfReception*

b) all required response N-PDUs (FlowControl) are transmitted and

be established, the FrTp shall call the API PduR\_FrTpStartOfReception

zero ("0") the upper modul shall provide the maximum buffer size that is

Upper layer, e.g. DCM, shall provide the currently available maximum

PduR module shall provide the currently available maximum buffer size.

c) FrTp\_TxConfirmation was given with result E\_NOT\_OK.⌋ ()

(FrTpRxChannelState = Idle) if a) all N-SDU data are received and

succeeded. The result shall be E\_OK if

TxConfirmation was given.⌋ ()

a) all N-SDU data are received and

**7.5.3.1 Receive with unknown message length**

currently available. ECU szenario:

Gateway szenario:

buffer size.

<span id="page-57-0"></span>**7.5.4 Buffer Handling**

buffering is involved.

layers that an N-SDU has been received.

Or

message length.

58 of 112 Document ID 589: AUTOSAR\_SWS\_FlexRayISOTransportLayer - AUTOSAR confidential -

During transmission in case of immediate buffer access mode it must provide a temporary buffer to the upper layer which is then directly forwarded to FrIf.

During reception it forwards data received from the FrIf directly to the upper layer, no

In case of decoupled buffer access mode a static buffer per connection has to be

The service primitives used to request the upper layer to copy the data from/to the buffers provided by FrTp are: PduR\_FrTpCopyTxData and PduR\_FrTpCopyRxData.

**[SWS\_FrTp\_01196]** ⌈ If the call for a TxBuffer (service primitive PduR\_FrTpCopyTxData) does not provide a valid buffer and if service primitive notification result type value is BUFREQ\_E\_BUSY, then FrTp module shall try up to

**[SWS\_FrTp\_01197]** ⌈ If the call for a TxBuffer (service primitive PduR\_FrTpCopyTxData) does not provide a valid buffer (when FrTpTimeCs expired) and if service primitive notification result type value is BUFREQ\_E\_NOT\_OK, then the transfer shall be aborted by calling

**[SWS\_FrTp\_01084]** ⌈ For Tx direction the FlexRay Transport Protocol Layer

From FrTp's point of view physical FlexRay bandwidth is represented by N-PDUs. As depict in [Figure 17](#page-59-0) there is a direct mapping between N-PDUs and L-PDUs (done

a) "Immediate Buffer Access" mode and b) "Decoupled Buffer Access" mode.⌋ ()

provided to the upper layer and be kept until TriggerTransmit occurs.

FrTpTimeCs times to get a valid buffer.⌋ ()

**7.5.4.1 Buffer Access Mode**

shall support

<span id="page-58-0"></span>**7.5.5 Dynamic Bandwidth Assignment** 

within FrIf module's frame construction plan).

PduR\_FrTpTxConfirmation with E\_NOT\_OK.⌋ ()

59 of 112 Document ID 589: AUTOSAR\_SWS\_FlexRayISOTransportLayer - AUTOSAR confidential -

*N-PDU-ID Reference*

60 of 112 Document ID 589: AUTOSAR\_SWS\_FlexRayISOTransportLayer - AUTOSAR confidential -

<sup>24</sup> Scenario: e.g. gateway communication: For diagnostic communication it is necessary to define a connection to each ECU. In some cases it is required to have a maximum communication in parallel on the other hand it is required to have maximum bandwidth to exactly on ECU (e.g. reprogramming purpose). If dynamic bandwidth assignment is possible, both scenarios are educible with a minimum

L-PDU <sup>0</sup> L-PDU <sup>1</sup> L-PDU <sup>2</sup> N-PDU <sup>0</sup> N-PDU <sup>1</sup> N-PDU <sup>2</sup> N-PDU <sup>3</sup> Channel <sup>n</sup>

are possible:

ECU 2)

a) single connection communication

b) multiple connection communication

ECUs (e.g. ECU 1-3).

amount of FlexRay resources ("slots").

*N-PDU-ID*

FlexRay static or dynamic segment

Figure 17: Mapping of N-PDUs to N-PDU-Pools

<span id="page-59-0"></span>An FrTpTxPduPool could be referenced by different FrTpConnections (see also chapter [7.3.2.2\)](#page-33-0). Depending on the number of currently active FrTpConnections the bandwidth (N-PDUs) is shared between them <sup>24</sup> . By supporting dynamic bandwidth assignment, a support of different communication scenarios is possible. [Figure 18](#page-60-0) depicts two different scenarios which could be supported with only one FrTp configuration. From gateway's point of view different communication scenarios

Complete bandwidth (slots) is assigned to one communication link (e.g. to

Bandwidth (slots) is shared between different communication links to different

FrTpTxPduPool <sup>0</sup> FrTpTxPduPool <sup>1</sup> *Reference*

FrTpConnection 0 FrTpConnection 1 FrTpConnection 2

AUTOSAR CP Release 4.3.1

L-PDU 3

**End of segment**

N-PDU 4

**t**

FrTp

FrIf

Gateway ECU-1 ECU-2 ECU-3

FlexRay bus system

**Connection 2** Gateway ECU-2

**Gateway FrTp Configuration**

N-PDU-Pool <sup>1</sup> **Connection <sup>1</sup>** Gateway ECU-1 **Connection <sup>3</sup>** Gateway ECU-3

N-PDU 1 N-PDU 2 N-PDU 3

FlexRay static or dynamic segment

**"burst mode" "parallel mode"**

TA: ECU-2 TA: ECU-2 TA: ECU-2 TA: ECU-1 TA: ECU-2 TA: ECU-3

FlexRay static or dynamic segment FlexRay static or dynamic segment

<span id="page-60-0"></span>The connection handler controls the partitioning of bandwidth (see [Figure 19\)](#page-60-1).

**Connection 1 Connection 2 Connection 3 Connection 4**

**Counter Channel <sup>2</sup> Tx-Pdu Pending- Counter Channel <sup>3</sup> Tx-Pdu Pending- Counter Channel <sup>4</sup> Tx-Pdu Pending- Counter**

**ConnectionHandler**

2A

TxBuffer

4A 4B 4C 4D TxBuffer

Figure 18: PDU-Pool sharing by different connections

3A 3B

TxBuffer

Gateway ECU-1 ECU-2 ECU-3

FlexRay bus system

1A 1B 1C

1D

TxBuffer

**Channel 1**

**Tx-Pdu Pending-**

FrTp N-PDU

**FlexRay**

**FlexRay Interface**

**Upper Layer**

> **Transport**

**Protocol**

**FlexRay** 1A 2A 3A 1B 3B 1C

L-PDU

**FrIf\_Transmit(..)**

4A 4B 4C 4D 1D

TA: Target Address TA: Target Address

61 of 112 Document ID 589: AUTOSAR\_SWS\_FlexRayISOTransportLayer - AUTOSAR confidential -

<span id="page-60-1"></span>The bandwidth assignment can change each communication cycle depending on the active communication links. Especially a gateway could have multiple active communication links in parallel. Hence there are some additional requirements for

dynamic segment dynamic segment Cycle <sup>n</sup> Cycle n+1 static segment static segment **<sup>t</sup>**

Figure 19: Connection Handler for different connections

**FrTp\_TxConfirmation(..)**

the FrTp module to handle concurrent connections. Especially for a segmented data transfer it is necessary to ensure that the connection handler could not swap the

**[SWS\_FrTp\_01088]** ⌈ All FrTp Tx N-PDUs within an FrTpTxPduPool shall be

**[SWS\_FrTp\_01089]** ⌈ Each FrTp Tx N-PDU within an FrTpTxPduPool could

If more than one FrTp Tx N-PDU is used for data transmission within one connection the number of currently used FrTp Tx N-PDUs has to be controlled. Hence a counter is defined to track all initiated but currently not confirmed FrTp Tx N-PDU

**[SWS\_FrTp\_01090]** ⌈ Each FrTpChannel shall implement a runtime variable

**[SWS\_FrTp\_01091]** ⌈ The TxPduPendingCounter shall be incremented

**[SWS\_FrTp\_01092]** ⌈ The TxPduPendingCounter shall be decremented

**[SWS\_FrTp\_01093]** ⌈ A TxConfirmation shall be given for each transmitted N-

The communication handler task shall process an active FrTpConnection (referenced by an FrTpChannel) only if the corresponding TxPduPendingCounter

consecutive frame) is skipped for the current communication cycle and within the next communication

<sup>26</sup> ECU specific N-PDU plan means that each N-PDU (uniquely identified by its N-PDU-ID) is mapped to an L-PDU. Each L-PDU is uniquely identified by its parameter set "slot-ID", "cycle counter" and

<sup>25</sup> This could occure within the dynamic segment if the transfer of the last L-PDU (including a

FrTpTxConfirmationPduId.⌋ ()

cycle other consecutive frames are sent in front of the skiped one.

"cycle offset". Hence all N-PDUs have an implicit order too.

length to prevent waste of bandwidth.

each time the service primitive FrIf\_Transmit was terminated with the return value E\_OK for the corresponding FrTp Tx N-PDU

each time the service primitive FrTp\_TxConfirmation was called with the corresponding parameter FrTpTxConfirmationPduId.⌋ ()

PDU by the underlying layer module by calling the corresponding service primitive FrTp\_TxConfirmation with the corresponding

TxPduPendingCounter (see chapter [7.3.3.2\)](#page-35-0).⌋ ()

.⌋ ()

listed in ascending order depending on their position within the global

order of consecutive frames.<sup>25</sup>

*Note: See also chapter [7.3.2.2](#page-33-0)*

transmissions.

N-PDU network plan<sup>26</sup>

(TxPduId).⌋ ()

have an individual length.<sup>27</sup>⌋ ()

62 of 112 Document ID 589: AUTOSAR\_SWS\_FlexRayISOTransportLayer - AUTOSAR confidential -

<sup>27</sup> As depict in [Figure 17,](#page-59-0) at the end of a segment it could occure that only an L-PDU with less payload could be placed in the schedule. Hence the mapped FrTp N-PDU should have the corresponding

is zero at begin of the task. If the TxPduPendingCounter is unequal to zero an FrTp Tx N-PDU confirmation is pending and the processing for the corresponding

**[SWS\_FrTp\_01094]** ⌈ An active FrTpConnection (referenced by

**[SWS\_FrTp\_01095]** ⌈ If the TxPduPendingCouter is unequal to zero ("0")

**[SWS\_FrTp\_01096]** ⌈ A communication handler task shall process all active

According to ISO 10681-2 the FrTp module supports "Transmit Cancellation" for an ongoing FrTp N-SDU transfer. This functionality could disable by a global compiler

**[SWS\_FrTp\_01097]** ⌈ The "Transmit Cancellation" feature shall be

*FrTpTransmitCancellation* (see section [10.2\)](#page-87-0).⌋ ()

**[SWS\_FrTp\_00384]** ⌈ A Transmit Cancellation request shall be done by the

**[SWS\_FrTp\_01116]** ⌈ When a transmission is still in progress,

the FrIf, *FrTp\_CancelTransmit* shall return E\_NOT\_OK.⌋ ()

**[SWS\_FrTp\_00385]** ⌈ If the transmit request is pending but the transmission

available within the referenced FrTpTxPduPool.⌋ ()

FrTpCannel) shall only processed if the TxPduPendingCouter of the corresponding FrTpChannel is zero ("0") at begin of a

the processing for the corresponding FrTpConnection shall skipped

FrTpConnections alternately<sup>28</sup> as long as free FrTp Tx N-PDUs are

(de)activated by static configuration of the FrTp parameter

call of the service primitive *FrTp\_CancelTransmit()* (see

*FrTp\_CancelTransmit* shall stop the transmission and shall return E\_OK. When a connection is not active, or when the last N-PDU of a transmission without acknowledgement has already been forwarded to

has not started, *FrTp\_CancelTransmit* (see SWS\_FrTp\_00150) shall

FrTpConnection is skipped for the current communication handler task.

for the current communication handler task.⌋ ()

communication handler task.⌋ ()

<span id="page-62-0"></span>**7.5.6 Transmit Cancellation**

SWS\_FrTp\_00150).⌋ ()

method but other schedules are also possible.

immediately free the connection.⌋ ()

<sup>28</sup> Alternate means that a schedule has to be implemented which processes all active

switch. )

63 of 112 Document ID 589: AUTOSAR\_SWS\_FlexRayISOTransportLayer - AUTOSAR confidential -

FrTpConnections with one N-PDU per instance. It is recommended to use a simple round-robin

**7.5.6.1 Transmit Cancellation for unsegmented data transfer**

two different positions within FrTp module's processing:

The Transmit Cancellation Request is effective.

FrTp Sender

FrTp\_Transmit

**7.5.6.2 Transmit Cancellation for segmented data transfer**

The Transmit Cancellation Request is effective.

The Transmit Cancellation Request is effective.

different positions within FrTp module's processing:

a) Before sending the StartFrame (STF)

b) Within an ongoing data transfer

c) After sending the LastFrame (LF)

a) Before sending the StartFrame (STF)

b) After sending the StartFrame (STF)

t

was sent.

transfer.

.

recognized.

A Transmit Cancellation request for an unsegmented data transfer could occur on

[Figure 20](#page-63-0) depicts the transmit cancellation behavior of an unsegmented data

The Transmit Cancellation Request is not effective because of the StartFrame

FrTp\_TransmitCancel FrTp Receiver

t

Figure 20: Transmit Cancellation at unsegmented data transfer

<span id="page-63-0"></span>If a requested but currently not started data transfer shall be cancelled the service primitive *FrTp\_CancelTransmit()* is called. *FrTp\_CancelTransmit()* shall cancel the requested data transfer. On receiver side no data transfer is recognized.

A Transmit Cancellation request for a segmented data transfer could occur on three

The Transmit Cancellation Request is not effective because of because after

[Figure 21](#page-64-1) depicts the transmit cancellation behavior of a segmented data transfer. If a requested but currently not started data transfer shall be cancelled the service primitive *FrTp\_CancelTransmit* is called. On receiver side no data transfer is

having transmitted the LastFrame (LF) the transmission is finished

64 of 112 Document ID 589: AUTOSAR\_SWS\_FlexRayISOTransportLayer - AUTOSAR confidential -

AUTOSAR CP Release 4.3.1

t t

t t

FrTp\_MainFunction

PduR\_FrTpProvideRxBuffer FlowControl FrTp\_CancelTransmit

FrTp\_MainFunction

Timeout

65 of 112 Document ID 589: AUTOSAR\_SWS\_FlexRayISOTransportLayer - AUTOSAR confidential -

<sup>29</sup> Note: On sender site the additional FlowControl is received as an unexpected N-PDU and is

t

receiver side.

result error code.

ignored.

<span id="page-64-0"></span>notification result error code.

**7.5.7 Change FrTp Parameter**

t

Figure 21: Transmit Cancellation at segmented data transfer

<span id="page-64-1"></span>If an ongoing data transfer shall be cancelled, the service primitive *FrTp\_CancelTransmit()* is called. *FrTp\_CancelTransmit()* shall cancel the current data transfer process. On receiver side an initial data reception is recognized and processed (e.g. call of service primitive *PduR\_FrTpStartOfReception*, send FlowControl N-PDU etc.). If the sender cancels data transfer a timeout occurs on

If no retry is configured, this timeout is used to cancel the current reception by calling the service primitive *PduR\_FrTpRxIndication* with the corresponding notification

If retry is configured, the receiver sends an additional FlowControl <sup>29</sup> . After a configured amount of retries the final timeout is used to cancel the current reception by calling the service primitive *PduR\_FrTpRxIndication* with the corresponding

**[SWS\_FrTp\_00242]** ⌈ The FrTp module shall change the [ISO10681-2](#page-13-2) FlowControl PDU parameter(s) of BandwidthControl (BC)

**[SWS\_FrTp\_01195]** ⌈ The layout of the BC parameter shall be identical to the

b) FrTpMaxNbrOfNPduPerCycle (please refer to ISO 10681-2)

during runtime if the corresponding API service primitive

layout in the FC(CTS) frame: The FrTpMaxNbrOfNPduPerCycle shall be placed in bits 0..2, the FrTpSCexp in the bits 3…7. The upper byte

a) FrTpSCexp (please refer to ISO 10681-2)

*FrTp\_ChangeParameter* is called.⌋ ()

of the parameter is not used.⌋ ()

FrTp\_RxIndication FrTp\_MainFunction FrTp Receiver

StartFrame

FrTp Sender

FrTp\_Transmit

FrTp\_MainFunction

FrTp\_RxIndication Std\_ReturnType <sup>=</sup> E\_OK

AUTOSAR CP Release 4.3.1

PduR\_FrTpRxIndication NotifResultType <sup>=</sup> E\_Timeout

**[SWS\_FrTp\_01115]** ⌈ A change parameter request during an ongoing

**[SWS\_FrTp\_01156]** ⌈ The FrTp module shall use the new BandwidthControl

Note: Bandwidth Control is part of the runtime parameter set. For details

The FrTp module requires different timing parameters for communication handling.

**[SWS\_FrTp\_01099]** ⌈ The FrTp module shall support the different timers and

their start/stop conditions for communication handling as defined in

successfully executed. ⌋ ()

<span id="page-65-0"></span>**7.5.8 Timing parameter and timeout behaviour**

This chapter defines the timing and timeout behaviour.

[Figure 22,](#page-66-0) [Figure 23](#page-67-0) and [Table 2.](#page-68-0)⌋ ()

please refer to chapter [7.3.3.3.](#page-39-1)

reception shall be terminated with return value of E\_NOT\_OK.⌋ ()

parameters for the corresponding connection if the change was

66 of 112 Document ID 589: AUTOSAR\_SWS\_FlexRayISOTransportLayer - AUTOSAR confidential -

FRTP\_TIME\_BR

FRTP\_TIME\_AR

FRTP\_TIME\_AR

FRTP\_TIME\_AR

FRTP\_TIME\_BR

FRTP\_TIME\_AR

FRTP\_TIME\_BR

FRTP\_TIME\_BR

StartFrame\_ACK

**(Sender) FrTp (Receiver)**

FrTp\_TxConfirmation(FC N-PDU) FRTP\_TIME\_BS FrTp\_RxIndication(FC N-PDU) FlowControl

FrTp\_TxConfirmation(CF N-PDU) FrTp\_RxIndication(CF N-PDU) FRTP\_TIME\_CS FRTP\_TIME\_AS FRTP\_TIME\_CR

ConsecutiveFrame

FrTp\_TxConfirmation(CF N-PDU) FrTp\_RxIndication(CF N-PDU) FRTP\_TIME\_CS FRTP\_TIME\_AS FRTP\_TIME\_CR

FrTp\_TxConfirmation(FC N-PDU) FRTP\_TIME\_BS FrTp\_RxIndication(FC N-PDU) FlowControl

FrTp\_TxConfirmation(FC N-PDU) FRTP\_TIME\_BS FrTp\_RxIndication(FC N-PDU) FlowControl

FrTp\_TxConfirmation(CF N-PDU) FrTp\_RxIndication(CF N-PDU) FRTP\_TIME\_CS FRTP\_TIME\_AS FRTP\_TIME\_CR

ConsecutiveFrame

FrTp\_TxConfirmation(LF N-PDU) FrTp\_RxIndication(LF N-PDU) FRTP\_TIME\_CS FRTP\_TIME\_AS FRTP\_TIME\_CR

LastFrame

FrTp\_TxConfirmation(FC N-PDU) FRTP\_TIME\_BS FrTp\_RxIndication(FC N-PDU) FlowControl

Figure 22: Timing parameter definition for one PDU transmission per Main-

As described above it is possible to transmit more than one N-PDU per connection within on FlexRay Communication Cycle. Hence the communication handler shall be able to call FrIf\_Transmit API several times (depending on available N-PDUs within the Tx-PDU-Pool) independent whether FrTp\_TxConfirmation for the previously

transmitted N-PDUs is given. Due to that, timing behavior (e.g. Start FRTP\_Time\_AS etc.) is different too. If more than one N-PDU shall be transmitted within one Main-

Function call the timing behaviour is depict in [Figure 23.](#page-67-0)

 (ACK)

 (WT)

 (CTS)

ConsecutiveFrame\_EOB

 (CTS)

FRTP\_TIME\_AS

FrIf\_Transmit(STF N-PDU)

**FrTp**

FrIf\_Transmit(CF N-PDU)

FrIf\_Transmit(CF N-PDU)

FrIf\_Transmit(CF N-PDU)

FrIf\_Transmit(CF N-PDU)

FrTp\_TxConfirmation(STF N-PDU)

FrTp\_Transmit

PduR\_FrTpTxConfirmation

<span id="page-66-0"></span>Function call

(SDU-ID,..)

(SDU-ID, ..)

67 of 112 Document ID 589: AUTOSAR\_SWS\_FlexRayISOTransportLayer - AUTOSAR confidential -

AUTOSAR CP Release 4.3.1

FrTp\_RxIndication(STF N-PDU)

FrIf\_Transmit(FC N-PDU)

FrIf\_Transmit(FC N-PDU)

FrIf\_Transmit(FC N-PDU)

FrIf\_Transmit(FC N-PDU)

PduR\_FrTpRxIndication

(SDU-ID,..)

PduR\_FrTpProvideRxBuffer

(SDU-ID, ..

)

*FRTP\_TIME\_BR*

*FRTP\_TIME\_AR*

FrIf\_Transmit(FC N-PDU)

*FRTP\_TIME\_AR*

*FRTP\_TIME\_AR*

*FRTP\_TIME\_CR*

 FrIf\_Transmit(FC N-PDU) *FRTP\_TIME\_AR*

*FRTP\_TIME\_BR*

StartFrame\_ACK

*FR Communication Cycle n+1*

**(Sender) FrTp (Receiver)**

*FR Communication Cycle <sup>n</sup>*

FrTp\_TxConfirmation(FC N-PDU) *FRTP\_TIME\_BS* FrTp\_RxIndication(FC N-PDU) FlowControl

*FR Communication Cycle n+2*

onsecutiveFrame

FrTp\_TxConfirmation(CF N-PDU) FrTp\_RxIndication(CF N-PDU)

*FR Communication Cycle n+3*

FrTp\_RxIndication(CF N-PDU) FrTp\_RxIndication(CF N-PDU) FrTp\_TxConfirmation(CF N-PDU) FrTp\_TxConfirmation(CF N-PDU)

ConsecutiveFrame\_EOB

ConsecutiveFrame

FrTp\_RxIndication(FC N-PDU) FrTp\_TxConfirmation(FC N-PDU)

FlowControl

 (WT)

FrIf\_Transmit(FC N-PDU) *FRTP\_TIME\_BS*

 (CTS)

*FR Communication Cycle n+4*

FrTp\_TxConfirmation(FC N-PDU) *FRTP\_TIME\_BS* FrTp\_RxIndication(FC N-PDU) *FRTP\_TIME\_BR*

FlowControl

FrTp\_TxConfirmation(LF N-PDU) FrTp\_RxIndication(LF N-PDU)

FrTp\_TxConfirmation(FC N-PDU) *FRTP\_TIME\_BS* FrTp\_RxIndication(FC N-PDU) *FRTP\_TIME\_BR FR Communication Cycle n+6* FlowControl

<span id="page-67-0"></span>Figure 23: Timing parameter definition for multiple PDU transmission per Main-

Note: Bandwidth Control restricts the number of N-PDUs per Flexray-Cycle.

This has an impact to FrTp\_Time\_CS and. Hence that time depends on implementation (task schedule of FrTp\_Main() and the corresponding FlowControl Parameters) For details please refer to chapter [7.3.3.3.](#page-39-1)

 (ACK)

FrTp\_RxIndication(CF N-PDU) FrTp\_RxIndication(CF N-PDU) FrTp\_TxConfirmation(CF N-PDU) FrTp\_TxConfirmation(CF N-PDU)

LastFrame

*FR Communication Cycle n+5*

ConsecutiveFrame

ConsecutiveFrame

C

 (CTS)

*FRTP\_TIME\_CR*

*FRTP\_TIME\_AS*

FrIf\_Transmit(STF N-PDU)

FrIf\_Transmit(CF N-PDU)

FrIf\_Transmit(CF N-PDU) FrIf\_Transmit(CF N-PDU)

FrIf\_Transmit(CF N-PDU)

FrIf\_Transmit(LF N-PDU)

FrTp\_Transmit

PduR\_FrTpTxConfirmation

Function call

(SDU-ID,..)

(SDU-ID, ..)

FrTp\_TxConfirmation(STF N-PDU)

**FrTp**

*FRTP\_TIME\_CS*

*FRTP\_TIME\_AS*

*FRTP\_TIME\_A*

*S*

FrIf\_Transmit(CF N-PDU)

*FRTP\_TIME\_CS*

68 of 112 Document ID 589: AUTOSAR\_SWS\_FlexRayISOTransportLayer - AUTOSAR confidential -

AUTOSAR CP Release 4.3.1

FrTp\_RxIndication(STF N-PDU)

PduR\_FrTpRxIndication

(SDU-ID,..)

PduR\_FrTpProvideRxBuffer

(SDU-ID, ..)

FrIf\_Transmit(FC N-PDU)

FrIf\_Transmit() FrTp\_TxConfirmation()

FrIf\_Transmit() FrTp\_TxConfirmation

FrTp\_TxConfirmation (STF), FrTp\_RxIndication (FC), FrTp\_TxConfirmation (CF), FrTp\_TxConfirmation (LF)

FrTp\_RxIndication (STF), FrTp\_TxConfirmation (FC), FrTp\_RxIndication (CF), FrTp\_RxIndication (LF)

FrTp\_TxConfirmation (FC), FrTp\_RxIndication (CF)

FrTp\_TxConfirmation (CF), FrTp\_RxIndication (FC)

**Timing Parameter Description Timer Start Condition Timer Stop Condition**

FRTP\_TIME\_AS Time for transmission of any FrTp

FRTP\_TIME\_AR Time for transmission of

N-PDU on the sender side. This is a performance requirement.

The maximum time is controlled by the FRTP\_TIMEOUT\_AS.

FlowControl FrTp N-PDU on the

This is a performance requirement.

The maximum time is controlled by the FRTP\_TIMEOUT\_AR.

The maximum time is controlled by the FRTP\_TIMEOUT\_BS.

ConsecutiveFrame N-PDU. The maximum time is controlled by the FRTP\_TIMEOUT\_CR.

transmission of the next ConsecutiveFrame N-PDU / LastFrame N-PDU.

The time depends on implementation and the global

The time depends on implementation and the global

FlexRay schedule.

FlowControl N-PDU.

FlexRay schedule.

receiver side.

FRTP\_TIME\_BS Time until reception of the next

FRTP\_TIME\_BR Time until transmission of the next FlowControl N-PDU.

FRTP\_TIME\_CR Time until reception of the next

FRTP\_TIME\_CS Time (in seconds) until

<span id="page-68-0"></span>S/s … sender R/r … receiver

69 of 112 Document ID 589: AUTOSAR\_SWS\_FlexRayISOTransportLayer - AUTOSAR confidential -

**Table 2: Timing parameter for the FrTp module**

**[SWS\_FrTp\_01100]** ⌈ The FrTp module shall support the communication

timeout behavior as defined in [Table 3.](#page-69-0)⌋ ()

AUTOSAR CP Release 4.3.1

FrTp\_RxIndication (FC)

FrIf\_Transmit (FC)

FrTp\_RxIndication (CF) FrTp\_RxIndication (LF)

FrIf\_Transmit (CF)

Abort message transmission.<sup>31</sup>

FrTpTxPdu.

E\_NOT\_OK.

E\_NOT\_OK.

E\_NOT\_OK.

E\_NOT\_OK.

**Timeout Parameter Cause Action**

FRTP\_TIMEOUT\_AS Any FrTp N-PDU not transmitted in time on the sender side.<sup>30</sup>

FRTP\_TIMEOUT\_AR Any FrTp FC N-PDU not transmitted in

FRTP\_TIMEOUT\_BS FlowControl N-PDU not received (lost,

FRTP\_TIMEOUT\_CR ConsecutiveFrame or Last Frame N-

the receiver side.<sup>33</sup>

control (WT) frame.

<span id="page-69-0"></span>FRTP\_TIMEOUT\_CS Any FrTp CF N-PDU transmission is not

in the meanwhile.

sender side.

FRTP\_TIMEOUT\_BR Any FrTp FC N-PDU transmission is not

time on the receiver side.<sup>32</sup>

overwritten) on the sender side.

PDU not received (lost, overwritten) on

initiated on the sender side in time after receiving the flow control frame (CTS).

<sup>30</sup> This could occur if an N-PDU was suspended several times within the dynamic segment.

<sup>32</sup> This could occur if an N-PDU is suspended several times within the dynamic segment.

**Table 3: Timeout behaviour for FrTp module**

initiated on the receiver side after receiving the next consecutive frame (STF or last CF of a block or LF) or after the transmit confirmation for the flow

70 of 112 Document ID 589: AUTOSAR\_SWS\_FlexRayISOTransportLayer - AUTOSAR confidential -

33 This could occur in case preceding FlowControl N-PDU not received (lost, overwritten) on overall

31 NOTE: In FlexRay the transmission confirmation doesn't provide an End-To-End confirmation as on other bus protocols (e.g. CAN). This means that a transmission confirmation is provided as soon/only if the L-PDU was passed over to the network. Hence, if no confirmation occurs, the L-PDU is still stuck within the message buffer of the FlexRay controller, which is occupied and cannot be used

AUTOSAR CP Release 4.3.1

a) Call FrIf\_CancelTransmit() and free the

b) issue PduR\_FrTpTxConfirmation with the corresponding FrTpTxSdu ID and

Abort message reception and issue PduR\_FrTpRxIndication with the corresponding FrTpRxSdu ID.

Abort message transmission and issue PduR\_FrTpTxConfirmation with the corresponding FrTpTxSdu ID and

Abort message reception and issue PduR\_FrTpRxIndication with the corresponding FrTpRxSdu ID and

Abort message reception and issue PduR\_FrTpRxIndication with the corresponding FrTpRxSdu ID.

Abort message transmission and issue PduR\_FrTpTxConfirmation with the corresponding FrTpTxSdu ID and

*Timeout\_CR*

*Counter MaxFcWait*

**FC.WAIT** SOR() No Buffer SOR() Buffer Transmit()

Transmit()

**CF** RxInd()

**SF** RxInd() StartOf

Transmit()

**FC.WAIT** SOR() No Buffer

Several counters are used to handle the different retry attempts. This chapter defines these different counters and their increasing and decreasing behaviour. Each counter

is limited by a specified value. The figure below shows the different interactions

PduR FrTp FrIf FR FrIf FrTp PduR

**Cycle <sup>n</sup>**

*Timeout\_BS Counter MaxFcWait*

**Cycle n+2**

**Cycle n+1**

**FC.CTS**

**Cycle n+4**

**Cycle n+3**

Slot

**[SWS\_FrTp\_01105]** ⌈ The FrTp module shall support the counters and corresponding limits as defined in [Table 4: FrTp Counter.](#page-71-0)⌋ ()

**[SWS\_FrTp\_01114]** ⌈ Each FrTp Counter shall be limited by a max value as

Figure 24: Counter, timer and function call interaction

**t t t t t t t t**

<span id="page-70-0"></span>**7.6 Counters**

Transmit()

between timer, counter and function calls.

Transmit()

RxInd()

RxInd()

RxInd()

Transmit()

defines in [Table 4.](#page-71-0)⌋ ()

71 of 112 Document ID 589: AUTOSAR\_SWS\_FlexRayISOTransportLayer - AUTOSAR confidential -

AUTOSAR CP Release 4.3.1

Reception()

CRxD

SOR .. StartOfReception() CRxD .. CopyRxData() RxInd .. RxIndication()

No Buffer

**Counter Name Counter Description Limit**

<span id="page-71-0"></span>Counter\_RX\_RN Counts the transmission retry requests

react as defined in [Table 5.](#page-71-1)⌋ ()

**Counter Name Handling if counter has been reached**

<span id="page-71-1"></span>COUNTER\_RX\_RN **Case a) Segmented – Acknowledged transmission**

FlowControl.Wait frames<sup>34</sup>

Counts the number of transmittes

on receiver site initiated due to a frame error, e.g. bad SN in a CF.

**Table 4: FrTp Counter**

**[SWS\_FrTp\_01113]** ⌈ If a counter of has been reached, the FrTp module shall

1) Abort reception by calling service primitive PduR\_FrTpRxIndication with E\_NOT\_OK

**Table 5: FrTp module reaction if counters reached**

2) Send FlowControl.ABT (if aFlowControl is possible)

COUNTER\_FCWT On receiver site:

COUNTER\_FCWT Abort transmission

72 of 112 Document ID 589: AUTOSAR\_SWS\_FlexRayISOTransportLayer - AUTOSAR confidential -

<sup>34</sup> The limit of COUNTER\_FCWT shall be in relation to the task to get an RxBuffer (service primitive call PduR\_FrTpCopyRxData). The frequency of buffer request retries must be

equal/higher than the FC.WAIT transmission frequency.

AUTOSAR CP Release 4.3.1

FrTpMaxFCWait

FrTpMaxRn

<span id="page-72-1"></span><span id="page-72-0"></span>**7.7 Error Handling**

**7.7.1 Error Detection**

<span id="page-72-3"></span><span id="page-72-2"></span>**7.7.2 Error Notification**

**7.7.3 Error Classification**

- Development errors:

- Production errors:

**7.7.3.1 Development Errors**

()

**Development Error Types**

API service call without module

**[SWS\_FrTp\_01201]**⌈

initialization:

[Table 6.](#page-73-1)⌋ ()

types:

73 of 112 Document ID 589: AUTOSAR\_SWS\_FlexRayISOTransportLayer - AUTOSAR confidential -

**Type of error Relevance Related error code Value**

**[SWS\_FrTp\_01106]** ⌈ The *FrTpState* shall be checked to detect whether

This section describes how the FrTp module has to manage the several error classes

According to the general requirements on basic software modules [\[3\]](#page-12-5) all basic software modules must distinguish (according to the product life cycle) two error

These errors should be detected and fixed during development phase. In most cases, these errors are software errors. The detection of errors that should only occur during development can be switched off for production code (by

These errors are hardware errors and software exceptions that cannot be avoided and are expected to occur in the production (i.e. series) code.

This chapter shall list all Development Errors that can be detected within this

**[SWS\_FrTp\_01132]** ⌈ All errors which are listed within [Table 6](#page-73-1) and marked as

development errors (Dev.) and production errors (Prod.) as defined in

"*Dev."* in the column *Relevance* are classified as development errors.⌋

Dev. FRTP\_E\_UNINIT 0x01

**[hex]**

**[SWS\_FrTp\_01111]** ⌈ The FrTp module shall support the error codes for

FrTp module is initialized or not.⌋ ()

that may occur during the life cycle of this basic software.

static configuration, namely preprocessor switches).

software module. For each error, a value shall be defined.

<span id="page-73-0"></span>Dev. FRTP\_E\_INVALID\_PDU\_SDU\_ID 0x03

<span id="page-73-2"></span>Dev. FRTP\_E\_UMSG\_LENGTH\_ERROR 0x06

Dev. FRTP\_E\_INIT\_FAILED 0x08

Run. FRTP\_E\_SEG\_ERROR 0x05

NULL-Pointer on any API call Dev. FRTP\_E\_PARAM\_POINTER 0x02

API call with invalid Parameter Dev. FRTP\_E\_INVALID\_PARAMETER 0x04

Table 6: Module error classification

**Type of error Relevance Related error code Value**

No free channel available<sup>35</sup> Run. FRTP\_E\_NO\_CHANNEL 0x07

Exception: a) FrTp\_Init()

or PDU-ID (FrIf)

configured.

doesn't exist.

connection

⌋()

Run. .. Runtime Error

**7.7.3.3 Transient Faults** There are no transient faults.

**7.7.3.4 Production Errors** There are no production errors.

**7.7.3.5 Extended Production Errors** There are no extended production errors.

error shall indicate architecture/configuration problems.

Dev. Prod.

<span id="page-73-1"></span>⌋ ()

b) FrTp\_GetVersionInfo()

length is detected but not

.. Development .. Production

**7.7.3.2 Runtime Errors [SWS\_FrTp\_01208]**⌈

Segmentation is required for a 1:n

API call with invalid SDU-ID (PduR)

Transmission of unknown message

FrTp initialization has been failed; e.g. selected configuration set

74 of 112 Document ID 589: AUTOSAR\_SWS\_FlexRayISOTransportLayer - AUTOSAR confidential -

<sup>35</sup> No free channel could occure for each ECU in principle, but especially for gateway configuration this

AUTOSAR CP Release 4.3.1

**[hex]**

<span id="page-74-0"></span>**8 API specification**

<span id="page-74-1"></span>**8.1 Imported types** 

corresponding header files.

⌋ ()

⌋ ()

Std\_Types.h.⌋ ()

ComStack\_Types.h.⌋ ()

ComStack\_Types.h.⌋ ()

ComStack\_Types.h.⌋ ()

ComStack\_Types.h.⌋ ()

ComStack\_Types.h.

ComStack\_Types.h.

PduIdType PduInfoType PduLengthType RetryInfoType TPParameterType

Std\_VersionInfoType

FrTp\_Types.h.⌋ (SRS\_BSW\_00305)

*Module Imported Type* ComStack\_Types BufReq\_ReturnType

Std\_Types Std\_ReturnType

<span id="page-74-2"></span>**8.2 Type definitions**

75 of 112 Document ID 589: AUTOSAR\_SWS\_FlexRayISOTransportLayer - AUTOSAR confidential -

**[SWS\_FrTp\_01133]** ⌈ The following FrTp specific types shall be defined in

This chapter lists all included types for FlexRay Transport Layer and their

**[SWS\_FrTp\_00141]** ⌈ *Std\_ReturnType* shall be imported from *Std\_Types.h.*

**[SWS\_FrTp\_01164]** ⌈ Std\_VersionInfoType shall be imported from

**[SWS\_FrTp\_01165]** ⌈ BufReq\_ReturnType shall be imported from

**[SWS\_FrTp\_01167]** ⌈ PduIdType shall be imported from

**[SWS\_FrTp\_01168]** ⌈ PduInfoType shall be imported from

**[SWS\_FrTp\_01169]** ⌈ PduLengthType shall be imported from

**[SWS\_FrTp\_01170]** ⌈ RetryInfoType shall be imported from

**[SWS\_FrTp\_01178]** ⌈ TPParameterType shall be imported from

⌋()

<span id="page-75-0"></span>**8.2.1 FrTp\_ConfigType**

**[SWS\_FrTp\_01194]** ⌈

⌋ ()

The post-build-time configuration fulfills two functionalities:

and one is selected at init of the FrTp module

FlexRay Transport Protocol.

without affecting other modules/applications.

specific

*Name:* FrTp\_ConfigType

*Range:* implementation

<span id="page-75-2"></span><span id="page-75-1"></span>**8.3 Function definitions**

**8.3.1 Standard functions**

**[SWS\_FrTp\_00215]** ⌈

*Service ID[hex]:* 0x27

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant *Parameters (in):* None

**8.3.1.1 FrTp\_GetVersionInfo**

*Service name:* FrTp\_GetVersionInfo

)

None

*Syntax:* void FrTp\_GetVersionInfo(

*Type:* Structure

configuration may be reprogrammed after compile-time

--

Post-build selctable, where more than one configuration is located in the ECU,

Post-build loadable, where one configuration is located in the ECU. This

Basically there is no restriction to mix both selectable and loadable. Typically the post-build loadable is located in its own flash sector where it can be reprogrammed

*Description:* This is the base type for the configuration of the FlexRay Transport Protocol

**[SWS\_FrTp\_01137]** ⌈ The type FrTp\_ConfigType is an external data structure

A pointer to an instance of this structure will be used in the initialization of the

The outline of the structure is defined in chapter 10 Configuration Specification

containing post-build-time configuration data of the FrTp module which

shall be implemented in FrTp\_PBcfg.c (see chapter [5.6.1\)](#page-19-1). ⌋ ()

76 of 112 Document ID 589: AUTOSAR\_SWS\_FlexRayISOTransportLayer - AUTOSAR confidential -

Std\_VersionInfoType\* versioninfo

*Parameters (out):* versioninfo Pointer to where to store the version information of this module.

**[SWS\_FrTp\_00498]** ⌈ The function FrTp\_GetVersionInfo shall be pre compile time

**[SWS\_FrTp\_01150]** ⌈ If development error detection for the

const FrTp\_ConfigType\* configPtr

*Description:* This service initializes all global variables of a FlexRay Transport Layer instance

and set it in the idle state. It has no return value because software errors in initialisation data shall be detected during configuration time (e.g. by configuration

*Parameters (in):* configPtr Pointer to FlexRay Transport Protocol configuration.

FrTp\_GetVersionInfo is enabled: the function FrTp\_GetVersionInfo shall check the parameter versioninfo for being valid. If the check for FrTpRxPduInfoPtr fails, the function FrTp\_GetVersionInfo shall raise the development error FRTP\_E\_PARAM\_POINTER and return E\_NOT\_OK.

configurable On/Off by the configuration parameter:

⌋()

*Return value:* None

⌋ (SRS\_BSW\_00407)

⌋ ()

**8.3.2.1 FrTp\_Init**

**[SWS\_FrTp\_00147]** ⌈ *Service name:* FrTp\_Init

*Service ID[hex]:* 0x00

*Parameters (out):* None *Return value:* None

⌋ (SRS\_BSW\_00101)

**[SWS\_FrTp\_00148]** ⌈

*Service ID[hex]:* 0x01

*Parameters (in):* None

*Parameters (inout):*

**8.3.2.2 FrTp\_Shutdown**

*Service name:* FrTp\_Shutdown

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

<span id="page-76-0"></span>**8.3.2 Initialization and Shutdown**

*Syntax:* void FrTp\_Init(

)

None

tool).

*Syntax:* void FrTp\_Shutdown(

None

)

void

*Description:* Returns the version information.

*FrTpVersionInfoApi*

77 of 112 Document ID 589: AUTOSAR\_SWS\_FlexRayISOTransportLayer - AUTOSAR confidential -

*Description:* This service closes all pending transport protocol connections by simply stopping operation, frees all resources and stops the FrTp Module

*Parameters (out):* None *Return value:* None

<span id="page-77-0"></span>**8.3.3 Normal Operation**

<span id="page-77-1"></span>**8.3.3.1 FrTp\_Transmit**

**[SWS\_FrTp\_00149]** ⌈

*Service ID[hex]:* 0x49

*Parameters (out):* None

*Parameters (inout):*

⌋*()* 

*Service name:* FrTp\_Transmit

*Sync/Async:* Synchronous

**8.3.3.2 FrTp\_CancelTransmit**

*Service name:* FrTp\_CancelTransmit

*Syntax:* Std\_ReturnType FrTp\_CancelTransmit(

**[SWS\_FrTp\_00150]** ⌈

)

None

*Description:* Requests transmission of a PDU.

are available for transmission.

*Syntax:* Std\_ReturnType FrTp\_Transmit(

PduIdType TxPduId,

*Parameters (in):* TxPduId Identifier of the PDU to be transmitted

const PduInfoType\* PduInfoPtr

PduInfoPtr Length of and pointer to the PDU data and pointer to MetaData.

E\_NOT\_OK: Transmit request has not been accepted.

*Reentrancy:* Reentrant for different PduIds. Non reentrant for the same PduId.

*Return value:* Std\_ReturnType E\_OK: Transmit request has been accepted.

Note: The service primitive FrTp\_Transmit sets the flag TX\_SDU\_AVAILABLE if new data

**[SWS\_FrTp\_01139]** ⌈ If development error detection for the FrTp\_Transmit is

[FRTP\\_E\\_INVALID\\_PDU\\_SDU\\_ID](#page-73-0) and return E\_NOT\_OK.⌋ ()

FRTP\_E\_PARAM\_POINTER and return E\_NOT\_OK.⌋ ()

**[SWS\_FrTp\_01140]** ⌈ If development error detection for the FrTp\_Transmit is

enabled: the function FrTp\_Transmit shall check the parameter TxPduId for being valid. If the check for TxPduId fails, the function FrTp\_Transmit shall raise the development error

enabled: the function FrTp\_Transmit shall check the parameter PduInfoPtr for being valid. If the check for PduInfoPtr fails, the function FrTp\_Transmit shall raise the development error

⌋ ()

78 of 112 Document ID 589: AUTOSAR\_SWS\_FlexRayISOTransportLayer - AUTOSAR confidential -

PduIdType TxPduId

*Reentrancy:* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in):* TxPduId Identification of the PDU to be cancelled.

module.

communication module.

*Syntax:* Std\_ReturnType FrTp\_ChangeParameter( PduIdType id,

uint16 value

TPParameterType parameter,

Std\_ReturnType E\_OK: Cancellation was executed successfully by the

FrTp\_CancelTransmit is enabled: the function FrTp\_CancelTransmit shall check the parameter TxPduId for being valid. If the check for TxPduId fails, the function FrTp\_CancelTransmit shall raise the development error [FRTP\\_E\\_INVALID\\_PDU\\_SDU\\_ID](#page-73-0) and return E\_NOT\_OK.

id Identification of the PDU which the parameter change shall affect.

E\_NOT\_OK: The parameter change was rejected.

FrTp\_ChangeParameter is enabled: the function FrTp\_ChangeParameter shall check the parameter Id for being valid. If the check for Id fails, the function FrTp\_ChangeParameter shall raise

E\_NOT\_OK: Cancellation was rejected by the destination

destination module.

*Description:* Requests cancellation of an ongoing transmission of a PDU in a lower layer

**[SWS\_FrTp\_01141]** ⌈ If development error detection for the

)

None

*Service ID[hex]:* 0x4a

*Parameters (out):* None

*Parameters (inout):*

*Return value:*

⌋ ()

*Sync/Async:* Synchronous

⌋ ()

**8.3.3.3 FrTp\_ChangeParameter**

*Service name:* FrTp\_ChangeParameter

)

None

parameter Bandwidth Control (BC).

**[SWS\_FrTp\_00151]** ⌈

*Service ID[hex]:* 0x4b

*Parameters (out):* None

*Parameters (in):*

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

79 of 112 Document ID 589: AUTOSAR\_SWS\_FlexRayISOTransportLayer - AUTOSAR confidential -

**[SWS\_FrTp\_01143]** ⌈ If development error detection for the

parameter ID of the parameter that shall be changed.

value The new value of the parameter.

*Return value:* Std\_ReturnType E\_OK: The parameter was changed successfully.

*Description:* Request to change a specific transport protocol parameter (e.g. block size).

Note: The service FrTp\_ChangeParameter is used to change the transport protocol

the development error [FRTP\\_E\\_INVALID\\_PDU\\_SDU\\_ID](#page-73-0) and return

FrTp\_ChangeParameter is enabled: the function FrTp\_ChangeParameter shall check the parameter for being valid. If the check for parameter fails, the function FrTp\_ChangeParameter shall raise the development error [FRTP\\_E\\_INVALID\\_PARAMETER](#page-73-2) and

Std\_ReturnType E\_OK: Cancellation was executed successfully by the

The function FrTp\_CancelReceive shall check the parameter RxPduId for being valid. If the check for RxPduId fails, the function shall raise the development error FRTP\_E\_INVALID\_PDU\_SDU\_ID and return

b) in case the FrTp is in the process of receiving the LastFrame of the

E\_NOT\_OK: Cancellation was rejected by the destination

destination module.

*Description:* Requests cancellation of an ongoing reception of a PDU in a lower layer transport

**[SWS\_FrTp\_01181]** ⌈ The FrTp shall abort the reception of the current N-PDU if the service FrTp\_CancelReceive provides a valid RxPduId.⌋ ()

**[SWS\_FrTp\_01182]** ⌈ The FrTp shall reject the request for receive cancellation in

module.

**[SWS\_FrTp\_01180]** ⌈ If development error detection is enabled:

**[SWS\_FrTp\_01144]** ⌈ If development error detection for the

E\_NOT\_OK.⌋ ()

return E\_NOT\_OK.⌋ ()

*Syntax:* Std\_ReturnType FrTp\_CancelReceive(

PduIdType RxPduId

*Parameters (in):* RxPduId Identification of the PDU to be cancelled.

**8.3.3.4 FrTp\_CancelReceive**

*Service name:* FrTp\_CancelReceive

)

None

protocol module.

E\_NOT\_OK.⌋ ()

case of an

N-SDU

a) unsegmented reception or

and shall return E\_NOT\_OK.⌋ ()

**[SWS\_FrTp\_01172]** ⌈

*Service ID[hex]:* 0x4c

*Parameters (out):* None

*Parameters (inout):*

*Return value:*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

80 of 112 Document ID 589: AUTOSAR\_SWS\_FlexRayISOTransportLayer - AUTOSAR confidential -

Executed, FrTp\_CancelReceive shall return with result E\_OK.⌋ ()

**[SWS\_FrTp\_01183]** ⌈ If the FrTp\_CancelReceive service has been successfully

<span id="page-80-1"></span><span id="page-80-0"></span>**8.4 Call-back notifications**

*Service name:* FrTp\_TriggerTransmit

)

*Syntax:* Std\_ReturnType FrTp\_TriggerTransmit( PduIdType TxPduId, PduInfoType\* PduInfoPtr

*Reentrancy:* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in):* TxPduId ID of the SDU that is requested to be transmitted.

data.

data in SduLength.

number of copied bytes.

*Description:* Within this API, the upper layer module (called module) shall check whether the

If not, it returns E\_NOT\_OK without changing PduInfoPtr.

**[SWS\_FrTp\_01145]** ⌈ If development error detection for the

**[SWS\_FrTp\_01146]** ⌈ If development error detection for the

PduInfoPtr Contains a pointer to a buffer (SduDataPtr) to where the SDU

Std\_ReturnType E\_OK: SDU has been copied and SduLength indicates the

available data fits into the buffer size reported by PduInfoPtr->SduLength. If it fits, it shall copy its data into the buffer provided by PduInfoPtr->SduDataPtr and update the length of the actual copied data in PduInfoPtr->SduLength.

FrTp\_TriggerTransmit is enabled: the function FrTp\_TriggerTransmit shall check the parameter TxPduId for being valid. If the check for TxPduId fails, the function FrTp\_TriggerTransmit shall raise the development error [FRTP\\_E\\_INVALID\\_PDU\\_SDU\\_ID](#page-73-0) and return E\_NOT\_OK.

FrTp\_TriggerTransmit is enabled: the function FrTp\_TriggerTransmit shall check the parameter PduInfoPtr for being valid. If the check for PduInfoPtr fails, the function FrTp\_TriggerTransmit shall raise the development error FRTP\_E\_PARAM\_POINTER and return E\_NOT\_OK.⌋ ()

data shall be copied, and the available buffer size in SduLengh. On return, the service will indicate the length of the copied SDU

E\_NOT\_OK: No SDU data has been copied. PduInfoPtr must not be used since it may contain a NULL pointer or point to invalid

**8.4.1 FrTp\_TriggerTransmit**

**[SWS\_FrTp\_00154]** ⌈

*Service ID[hex]:* 0x41

*Parameters (out):* None

⌋ ()

<span id="page-80-2"></span>**8.4.2 FrTp\_RxIndication**

*Service name:* FrTp\_RxIndication

)

*Syntax:* void FrTp\_RxIndication(

PduIdType RxPduId,

**[SWS\_FrTp\_00152]** ⌈

*Service ID[hex]:* 0x42

*Parameters (inout):*

*Return value:*

⌋ ()

*Sync/Async:* Synchronous

81 of 112 Document ID 589: AUTOSAR\_SWS\_FlexRayISOTransportLayer - AUTOSAR confidential -

const PduInfoType\* PduInfoPtr

PduInfoPtr Contains the length (SduLength) of the received PDU, a pointer to a

is enabled: the function FrTp\_RxIndication shall check the parameter RxPduId for being valid. If the check for RxPduId fails, the function FrTp\_RxIndication shall raise the development error

is enabled: the function FrTp\_RxIndication shall check the parameter PduInfoPtr for being valid. If the check for PduInfoPtr fails, the function FrTp\_RxIndication shall raise the development error

buffer (SduDataPtr) containing the PDU, and the MetaData related to

*Sync/Async:* Synchronous

None

*Parameters (in):*

*Parameters (out):* None *Return value:* None

<span id="page-81-0"></span>**8.4.3 FrTp\_TxConfirmation**

*Service name:* FrTp\_TxConfirmation

)

None

*Syntax:* void FrTp\_TxConfirmation(

**[SWS\_FrTp\_00153]** ⌈

*Service ID[hex]:* 0x40

*Parameters (out):* None *Return value:* None

*Parameters (in):*

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous

*Parameters (inout):*

⌋ ()

*Reentrancy:* Reentrant for different PduIds. Non reentrant for the same PduId.

*Description:* Indication of a received PDU from a lower layer communication interface module.

**[SWS\_FrTp\_01147]** ⌈ If development error detection for the FrTp\_RxIndication

**[SWS\_FrTp\_01148]** ⌈ If development error detection for the FrTp\_RxIndication

RxPduId ID of the received PDU.

this PDU.

[FRTP\\_E\\_INVALID\\_PDU\\_SDU\\_ID](#page-73-0).⌋ ()

FRTP\_E\_PARAM\_POINTER.⌋ ()

PduIdType TxPduId, Std\_ReturnType result

*Reentrancy:* Reentrant for different PduIds. Non reentrant for the same PduId.

PDU, or the failure to transmit a PDU.

result E\_OK: The PDU was transmitted.

TxPduId ID of the PDU that has been transmitted.

*Description:* The lower layer communication interface module confirms the transmission of a

**[SWS\_FrTp\_01149]** ⌈ If development error detection for the

E\_NOT\_OK: Transmission of the PDU failed.

FrTp\_TxConfirmation is enabled: the function FrTp\_TxConfirmation shall check the parameter TxPduId for being valid. If the check for TxPduId fails, the function FrTp\_TxConfirmation shall raise the

82 of 112 Document ID 589: AUTOSAR\_SWS\_FlexRayISOTransportLayer - AUTOSAR confidential -

development error [FRTP\\_E\\_INVALID\\_PDU\\_SDU\\_ID](#page-73-0).⌋ ()

The function FrTp\_TxConfirmation shall check the parameter result for

If the check for result fails, the function FrTp\_TxConfirmation shall raise

the development error FRTP\_E\_INVALID\_PARAMETER.⌋ ()

**[SWS\_FrTp\_00203]** ⌈ The FrTp\_MainFunction shall be used to schedule

**[SWS\_FrTp\_00580]** ⌈ The FrTp\_MainFunction shall be the entry point for

**[SWS\_FrTp\_01152]** ⌈ The FrTp\_MainFunction shall be called at least one

The FrTp\_MainFunction shall follow the service primitive definition as described

**[SWS\_FrTp\_01203]** ⌈ If development error detection is enabled:

<span id="page-82-1"></span>Basic Software Scheduler directly calls these functions.

the FrTp module.⌋ ()

FrTp processing tasks.⌋ ()

time per FlexRay cycle.<sup>36</sup>⌋ ()

*Description:* Schedules the FlexRay TP. (Entry point for scheduling)

This chapter describes all expected APIs from other modules.

segments are asymetic the different segment lengths have to be considered.

being valid.

<span id="page-82-0"></span>**8.5 Scheduled functions**

below:

*Service name:* FrTp\_MainFunction

)

<span id="page-82-2"></span>**8.6 Expected Interfaces**

reconfigure the buffers for the corresponding cycle.

*Syntax:* void FrTp\_MainFunction( void

**[SWS\_FrTp\_00162]** ⌈

*Service ID[hex]:* 0x10

⌋ ()

**8.5.1 FrTp\_MainFunction**

83 of 112 Document ID 589: AUTOSAR\_SWS\_FlexRayISOTransportLayer - AUTOSAR confidential -

<sup>36</sup> The number of MainFunction calls depends on the global Flexray communication cycle length, the

transmission and reception could be implemented in interrupt mode). At least one call is necessary to

If more than one call is necessary it is recommended to call MainFunction at the start of the static segment and at the start of the dynamic segment within the communication cycle. If the length of that

available reveive buffers of the FlexRay driver and the implementation (which functionality of

This chapter defines all mandatory interfaces (API service primitives), which are

Det\_ReportRuntimeError Service to report runtime errors. If a callout has been configured then

PduR\_FrTpCopyRxData This function is called to provide the received data of an I-PDU segment

PduR\_FrTpCopyTxData This function is called to acquire the transmit data of an I-PDU segment

PduR\_FrTpRxIndication Called after an I-PDU has been received via the TP API, the result

with TpSduLength equal to 0. PduR\_FrTpTxConfirmation This function is called after the I-PDU has been transmitted on its

PduR\_FrTpStartOfReception This function is called at the start of receiving an N-SDU. The N-SDU

Table 7: FrTp\_MandatoryInterfaces

This chapter defines the interfaces, which are required, in order to fulfill the optional

**Table 8: FrTp\_OptionalInterfaces**

FrIf\_CancelTransmit Wraps the FlexRay Driver API function Fr\_CancelTxLPdu

written to the position indicated by availableDataPtr.

indicates whether the transmission was successful or not.

might be fragmented into multiple N-PDUs (FF with one or more following CFs) or might consist of a single N-PDU (SF). The service shall provide the currently available maximum buffer size when invoked

network, the result indicates whether the transmission was successful or

Each call to this function provides the next part of the I-PDU data. The size of the remaining buffer is written to the position indicated by

Each call to this function provides the next part of the I-PDU data unless retry->TpDataState is TP\_DATARETRY. In this case the function restarts to copy the data beginning at the offset from the current position indicated by retry->TxTpDataCnt. The size of the remaining data is

this callout shall be called.

(N-PDU) to the upper layer.

required in order to fulfill the core functionality of the FrTp module.

bufferSizePtr.

(N-PDU).

not.

Det\_ReportError Service to report development errors.

FrIf\_Transmit Requests transmission of a PDU.

<span id="page-83-0"></span>**8.6.1 Mandatory Interfaces** 

*API function Description*

**[SWS\_FrTp\_00577]** ⌈

<span id="page-83-1"></span>⌋ ()

**8.6.2 Optional Interfaces**

functionality of the module.

*API function Description*

<span id="page-83-2"></span>**8.6.3 Configurable interfaces**

No interfaces are defined.

**[SWS\_FrTp\_00579]**

84 of 112 Document ID 589: AUTOSAR\_SWS\_FlexRayISOTransportLayer - AUTOSAR confidential -

Although the following sequence diagrams are quite detailed, they do not depict

The flow chart below depicts the sending process' API calls and flag handling. The flow chart shows segmented/unsegmented transfer, Transfer with and without

every detail. Thus they should be seen as an addendum to this specification.

acknowledgement and immediate / decoubled buffer access.

**Set Flag**

**Check Flag TC\_REQUEST**

**Check Flag TX\_PDU\_AVAILABLE**

**Build an appropriate N-PDU** FrIf\_Transmit() FrIf\_Transmit()

FrTp\_TriggerTransmit()

FrTp\_TxConfirmation() FrTp\_TxConfirmation()

FrTp\_RxIndication() FrTp\_RxIndication()

**Reset Flag**

**TX\_PDU\_AVAILABLE** PduR\_TxConfirmation()

PdUR\_TxConfirmation()

PduR FrTp FrIf

**TX\_PDU\_AVAILABLE** FrTp\_Transmit()

<span id="page-84-0"></span>**9 Sequence diagrams**

<span id="page-84-1"></span>**9.1 Sending of N-Pdus**

FrTp\_Transmit()

**FrTp\_Main**

**TX\_PDU\_AVAILABLE <sup>=</sup> True**

**If N-PDU.FC is expected**

**If complete SDU is transmitted**

**or ACK is configured** PduR\_FrTpCopyTxData() PduR\_FrTpCopyTxData() PduR\_FrTpCopyTxData()

FrTp\_TriggerTransmit() **If Decoubled Buffer Access is configured**

**Copy data** PduR\_FrTpCopyTxData()

PduR\_TxConfirmation() **TC\_REQUEST <sup>=</sup> True**

85 of 112 Document ID 589: AUTOSAR\_SWS\_FlexRayISOTransportLayer - AUTOSAR confidential -

**Figure 25: Sending of N-Pdus**

The flow chart below depicts the receiving process' API calls and flag handling. The

FrTp\_RxIndication()

**RX\_PDU\_AVAILABLE**

FrTp\_RxIndication()

**RX\_PDU\_AVAILABLE**

FrIf\_Transmit()

FrTp\_TxConfirmation()

FrTp\_TxConfirmation()

**Set Flag**

**Copy data**

flow chart shows segmented/unsegmented transfer, Transfer with and without

PduR FrTp FrIf

acknowledgement and immediate / decoubled buffer access.

PduR\_FrTpCopyRxData()

**FrTp\_Main Check Flag**

PduR\_FrTpCopyRxData()

**N-Pdu.Ack is required** FrIf\_Transmit()

FrTp\_TriggerTransmit() FrTp\_TriggerTransmit() **If Decoubled Buffer Access is configured**

PdUR\_RxIndication()

**Copy data**

PduR\_StartOfReception() **RX\_PDU\_AVAILABLE <sup>=</sup> True** PduR\_StartOfReception() **If SF received**

**If complete SDU is received**

**If N-Pdu.FC or**

<span id="page-85-0"></span>**9.2 Receiving of N-Pdus**

86 of 112 Document ID 589: AUTOSAR\_SWS\_FlexRayISOTransportLayer - AUTOSAR confidential -

**Figure 26: Receiving of N-Pdus (FrTp\_MainFunction() shall call PduR\_FrTpStartOfReception() routine)**

**Reset Flag**

**TX\_PDU\_AVAILABLE** PduR\_RxIndication()

<span id="page-86-0"></span>**10 Configuration specification**

<span id="page-86-1"></span>**10.1 How to read this chapter**

Transport Layer module.

*SWS\_BSWGeneral.*

module.

This chapter defines configuration parameters and their clustering into containers. In

Chapter [10.2](#page-87-0) specifies the structure (containers) and the parameters of the FlexRay

Chapter [10.3](#page-105-0) specifies published information for the module FlexRay Transport Layer

**[SWS\_FrTp\_00569]** ⌈ The configuration tool should extract all information to

For details refer to the chapter 10.1 "Introduction to configuration specification" in

order to support the specification, Chapter [10.1](#page-86-1) describes fundamentals.

configure the FlexRay Transport Protocol.⌋ ()

87 of 112 Document ID 589: AUTOSAR\_SWS\_FlexRayISOTransportLayer - AUTOSAR confidential -

<span id="page-87-0"></span>**10.2 Containers and configuration parameters**

10681-2.

*Container Name Multiplicity Scope / Dependency* 

+container

+container

*Supported Config Variants* VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

*SWS Item* **ECUC\_FrTp\_00001 :** 

*Module Name FrTp*

*Post-Build Variant Support* true

*Included Containers* 

FrTp :EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

**10.2.1 FrTp**

<span id="page-87-1"></span>The following chapters summarize all configuration parameters for the FrTp module.

*Module Description* Configuration of the FlexRay Transport Protocol module according to ISO

FrTpGeneral 1 This container contains the general configuration parameters

FrTpMultipleConfig 1 This container contains the configuration parameters and sub

FrTpGeneral : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

FrTpMultipleConfig : EcucParamConfContainerDef

of the FlexRay Transport Protocol module.

containers of the AUTOSAR FrTp module.

88 of 112 Document ID 589: AUTOSAR\_SWS\_FlexRayISOTransportLayer - AUTOSAR confidential -

AUTOSAR CP Release 4.3.1

FrTpConnectionControl : EcucParamConfContainerDef

FrTpTxPduPool : EcucParamConfContainerDef

FrTpRxPduPool : EcucParamConfContainerDef

FrTpMaxConnectionCnt : EcucIntegerParamDef lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

+parameter

+subContainer

+subContainer

+subContainer

lowerMultiplicity = 0 upperMultiplicity = \*

FrTpConnection : EcucParamConfContainerDef

lowerMultiplicity = 1 upperMultiplicity = \*

lowerMultiplicity = 1 upperMultiplicity = \*

<span id="page-88-0"></span>**10.2.2 FrTpGeneral**

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Range* 1 .. 32 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_FrTp\_00009 :** 

*SWS Item* **ECUC\_FrTp\_00002 :** 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_FrTp\_00052 :**  *Name* FrTpChangeParamApi

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_FrTp\_00004 :** 

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_FrTp\_00008 :** 

*Description* This container contains the general configuration parameters of the FlexRay Transport Protocol module.

*Description* Preprocessor switch for enabling the Acknowledgement and retry

*Link time* -- *Post-build time* --

True: Acknowledge and Retry is enabled False: Acknowledge and Retry is disabled

*Description* Preprocessor switch for enabling the API to change FrTp communication

True: ChangeParameter API is enabled False: ChangeParameter API is disabled.

*Link time* -- *Post-build time* --

mechanisms.

*Value Configuration Class Pre-compile time* X All Variants

parameters.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Container Name* FrTpGeneral

*Name* FrTpAckRt *Parent Container* FrTpGeneral

*Scope / Dependency* scope: local

*Parent Container* FrTpGeneral

*Scope / Dependency* scope: local

*Name* FrTpChanNum *Parent Container* FrTpGeneral

89 of 112 Document ID 589: AUTOSAR\_SWS\_FlexRayISOTransportLayer - AUTOSAR confidential -

*Description* Preprocessor switch for defining the number of concurrent channels the

module supports. Up to 32 channels shall be definable here.

*Name* FrTpDevErrorDetect

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_FrTp\_00051 :**  *Name* FrTpFullDuplexEnable

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_FrTp\_00011 :**  *Name* FrTpMainFuncCycle

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_FrTp\_00036 :**  *Name* FrTpTransmitCancellation

*Type* EcucBooleanParamDef

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

Cancellation.

*Description* Switches the development error detection and notification on or off.

*Link time* -- *Post-build time* --

True: Full duplex is enabled

*Link time* -- *Post-build time* --

*Description* Preprocessor switch for enabling full duplex mechanisms for all channels.

*Description* This parameter contains the calling period of the TPs Main Function. The

parameter is specified in seconds.

*Link time* -- *Post-build time* --

False: Fullduplex is disabled (Half duplex is enabled)

true: detection and notification is enabled.

false: detection and notification is disabled.

*Parent Container* FrTpGeneral

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* FrTpGeneral

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* FrTpGeneral

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* false

*Range* ]0 .. INF[

*Scope / Dependency* scope: local

*Parent Container* FrTpGeneral

90 of 112 Document ID 589: AUTOSAR\_SWS\_FlexRayISOTransportLayer - AUTOSAR confidential -

*Description* Preprocessor switch for enabling Transmit Cancellation and Receive

True: Transmit/Receive Cancellation is enabled False: Transmit/Receive Cancellation is disabled

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* FrTpGeneral

*Scope / Dependency* scope: local

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*No Included Containers* 

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_FrTp\_00044 :**  *Name* FrTpUnknownMsgLength

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_FrTp\_00045 :**  *Name* FrTpVersionInfoApi *Parent Container* FrTpGeneral

*Type* EcucBooleanParamDef

length.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

True: Version Info API is enabled False: Version Info API is disabled

*Link time* -- *Post-build time* --

*Description* Preprocessor switch for enabling the Version info API.

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* Preprocessor switch to support data transfer with unknown message

True: Transmission with unknown message length is enabled False: Transmission with unknown message length is disabled

91 of 112 Document ID 589: AUTOSAR\_SWS\_FlexRayISOTransportLayer - AUTOSAR confidential -

FrTpChanNum : EcucIntegerParamDef

FrTpMainFuncCycle : EcucFloatParamDef

FrTpDevErrorDetect : EcucBooleanParamDef

defaultValue = false

FrTpAckRt : EcucBooleanParamDef

FrTpTransmitCancellation : EcucBooleanParamDef

defaultValue = false

FrTpVersionInfoApi : EcucBooleanParamDef

defaultValue = false FrTpUnknownMsgLength : EcucBooleanParamDef

FrTpFullDuplexEnable : EcucBooleanParamDef

defaultValue = false

FrTpChangeParamApi : EcucBooleanParamDef

max = 32 min = 1

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

min = 0 max = INF

FrTpGeneral : EcucParamConfContainerDef

> lowerMultiplicity = 1 upperMultiplicity = 1

<span id="page-91-0"></span>**10.2.3 FrTpMultipleConfig**

*Configuration Parameters* 

*SWS Item* **ECUC\_FrTp\_00018 :**  *Container Name* FrTpMultipleConfig

*SWS Item* **ECUC\_FrTp\_00054 :**  *Name* FrTpMaxConnectionCnt

92 of 112 Document ID 589: AUTOSAR\_SWS\_FlexRayISOTransportLayer - AUTOSAR confidential -

*Description* This container contains the configuration parameters and sub containers of

the AUTOSAR FrTp module.

case of post-build loadable implementation using static memory allocation.

*Parent Container* FrTpMultipleConfig

*Type* EcucIntegerParamDef

*Multiplicity* 0..1

*Range* 0 ..

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Default value* --

*Multiplicity Configuration* 

*Post-Build Variant* 

*Included Containers* 

<span id="page-92-0"></span>**10.2.4 FrTpConnection**

*Multiplicity* true

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* --

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_FrTp\_00006 :**  *Container Name* FrTpConnection

*SWS Item* **ECUC\_FrTp\_00050 :**  *Name* FrTpBandwidthLimitation

*Type* EcucBooleanParamDef

*Parent Container* FrTpConnection

*Class* 

*Description* Maximum number of TP connections. This parameter is needed only in

*Pre-compile time* X All Variants

FrTpConnection 1..\* This container contains the connection specific parameters to

FrTpConnectionControl 1..\* This container contains the configuration parameters to control a FlexRay TP connection. FrTpRxPduPool 0..\* This container contains all Pdus that are assigned to that Pdu

FrTpTxPduPool 0..\* This container contains all Pdus that are assigned to that Pdu

*Description* This container contains the connection specific parameters to transfer N-

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

limitation or not. If FrTpBandwidthLimitation=True the sender shall send a

transfer N-PDUs via FlexRay TP.

18446744073709551615

*Value Configuration Class Pre-compile time* X All Variants

*Container Name Multiplicity Scope / Dependency* 

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

Pool.

Pool.

PDUs via FlexRay TP.

*Link time* --

93 of 112 Document ID 589: AUTOSAR\_SWS\_FlexRayISOTransportLayer - AUTOSAR confidential -

*Description* This parameter indicates whether the connection requires a bandwidth

StartFrame always on the first PDU of a PDU-Pool.

*Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Name* FrTpLa

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Name* FrTpRa

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Value* true

*Range* 0 .. 65535

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_FrTp\_00010 :** 

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_FrTp\_00019 :**  *Name* FrTpMultipleReceiverCon

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_FrTp\_00021 :** 

*Type* EcucIntegerParamDef

*Parent Container* FrTpConnection

*Parent Container* FrTpConnection

*Parent Container* FrTpConnection

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Description* This parameter defines the Local Address for the respective connection.

*Post-build time* X VARIANT-POST-BUILD

Rx N-SDUs must be configured to use the meta data item

*Post-build time* X VARIANT-POST-BUILD

*Description* This parameter defines, whether this connection is an 1:1 ('false') or an 1:n

segmentation is not possible and an error will occur.

*Post-build time* X VARIANT-POST-BUILD

Rx N-SDUs must be configured to use the meta data item

to use the meta data item TARGET\_ADDRESS\_16.

to use the meta data item SOURCE\_ADDRESS\_16.

When the local instance is the sender, this is the Source Address within the TP frame. When the local instance is the receiver, this is the Target Address within the TP frame. If this parameter is not configured, all related

TARGET\_ADDRESS\_16, and all related Tx-N-SDUs must be configured

('true') connection. If data segmentation is required this parameter is used to check whether segmentation is possible or not. If the connection is 1:n

When the local instance is the sender, this is the Target Address within the TP frame. When the local instance is the receiver, this is the Source Address within the TP frame. If this parameter is not configured, all related

SOURCE\_ADDRESS\_16, and all related Tx-N-SDUs must be configured

94 of 112 Document ID 589: AUTOSAR\_SWS\_FlexRayISOTransportLayer - AUTOSAR confidential -

*Description* This parameter defines the Remote Address for the respective connection.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Description* This parameter defines a reference to a TxPduPool.

*Description* This parameter defines a reference to a RxPduPool.

*Scope / Dependency* scope: local

*Multiplicity* 1

*Post-Build Variant Value* true

*Multiplicity* 0..1

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Post-Build Variant* 

*Included Containers* 

*Class* 

*SWS Item* **ECUC\_FrTp\_00039 :**  *Name* FrTpTxPduPoolRef *Parent Container* FrTpConnection

*Type* Reference to [ FrTpTxPduPool ]

*Container Name Multiplicity Scope / Dependency* 

*Post-Build Variant* 

*Class* 

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_FrTp\_00025 :**  *Name* FrTpRxPduPoolRef *Parent Container* FrTpConnection

*Type* Reference to [ FrTpRxPduPool ]

*SWS Item* **ECUC\_FrTp\_00005 :**  *Name* FrTpConCtrlRef *Parent Container* FrTpConnection

*Description* FrTpConnectionControlReference:

*Type* Reference to [ FrTpConnectionControl ]

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

(Sdu Id) which uniquely identifies a data transfer (inter-module

This parameter defines a reference to a connection control container.

95 of 112 Document ID 589: AUTOSAR\_SWS\_FlexRayISOTransportLayer - AUTOSAR confidential -

FrTpRxSdu 0..1 This parameter defines the Rx Service Data Unit Identifier

communication) between FrTp and PDUR. This N-SDU can produce meta data items of type SOURCE\_ADDRESS\_16 and

This parameter defines the Tx Service Data Unit Identifier (Sdu Id) which uniquely identifies a data transfer (inter-module communication) between FrTp and PDUR. This N-SDU can consume meta data items of type SOURCE\_ADDRESS\_16

+destination

+destination

TARGET\_ADDRESS\_16.

and TARGET\_ADDRESS\_16.

+reference

+parameter

+parameter

+reference

+destination

+destination

+parameter

+parameter

FrTpRa :EcucIntegerParamDef

FrTpConnectionControl : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

FrTpTxPduPool : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

FrTpRxPduPool : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

min = 0 max = 65535

FrTpRxSduRef : EcucReferenceDef upperMultiplicity = 1 lowerMultiplicity = 1

FrTpRxSduId : EcucIntegerParamDef symbolicNameValue = true

FrTpTxSduRef : EcucReferenceDef upperMultiplicity = 1 lowerMultiplicity = 1

min = 0 max = 65535

FrTpTxSduId : EcucIntegerParamDef symbolicNameValue = true

FrTpMultipleReceiverCon : EcucBooleanParamDef

uniquely identifies a data transfer (inter-module communication) between

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

FrTpTxSdu 0..1

FrTpConnection : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

96 of 112 Document ID 589: AUTOSAR\_SWS\_FlexRayISOTransportLayer - AUTOSAR confidential -

*Description* This parameter defines the Tx Service Data Unit Identifier (Sdu Id) which

FrTpLa :EcucIntegerParamDef

FrTpTxPduPoolRef : EcucReferenceDef upperMultiplicity = 1 lowerMultiplicity = 0

FrTpRxPduPoolRef : EcucReferenceDef upperMultiplicity = 1 lowerMultiplicity = 0

+reference

+subContainer

+subContainer

+reference

+parameter

+parameter

*SWS Item* **ECUC\_FrTp\_00041 :** 

*Container Name* FrTpTxSdu

<span id="page-95-0"></span>**10.2.5 FrTpTxSdu**

FrTpRxSdu : EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

FrTpTxSdu : EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

> FrTpConCtrlRef : EcucReferenceDef upperMultiplicity = 1 lowerMultiplicity = 1

+reference +destination

FrTpBandwidthLimitation : EcucBooleanParamDef

min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1 AUTOSAR CP Release 4.3.1

Pdu : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

*(from EcucPdu)*

FrTp and PDUR. This N-SDU can consume meta data items of type

SOURCE\_ADDRESS\_16 and TARGET\_ADDRESS\_16.

*Description* This is a unique identifier for a to be transmitted message from the PduR

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

ImplementationType: PduIdType

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Post-build time* X VARIANT-POST-BUILD

SOURCE\_ADDRESS\_16 and TARGET\_ADDRESS\_16.

This parameter defines the Rx Service Data Unit Identifier (Sdu Id) which uniquely identifies a data transfer (inter-module communication) between FrTp and PDUR. This N-SDU can produce meta data items of type

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Scope / Dependency* 

<span id="page-96-0"></span>**10.2.6 FrTpRxSdu**

*Configuration Parameters* 

*Multiplicity* 1

*Range* 0 .. 65535

*Description* 

*No Included Containers* 

*Post-Build Variant Value* true

*SWS Item* **ECUC\_FrTp\_00042 :** 

to the FrTp.

*Value Configuration Class Pre-compile time* X All Variants

*Description* Reference to a PDU in the global PDU structure.

*Name* FrTpTxSduId *Parent Container* FrTpTxSdu

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*Name* FrTpTxSduRef *Parent Container* FrTpTxSdu

*SWS Item* **ECUC\_FrTp\_00043 :** 

*Type* Reference to [ Pdu ]

*SWS Item* **ECUC\_FrTp\_00027 :** 

*SWS Item* **ECUC\_FrTp\_00053 :** 

*Name* FrTpRxSduId *Parent Container* FrTpRxSdu

*Container Name* FrTpRxSdu

97 of 112 Document ID 589: AUTOSAR\_SWS\_FlexRayISOTransportLayer - AUTOSAR confidential -

*Description* This unique identifier is used for change parameter request or receive

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

cancellation from PduR to FrTp. ImplementationType: PduIdType

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Scope / Dependency* 

*Post-Build Variant* 

*Class* 

*No Included Containers* 

*Post-Build Variant Value* true

<span id="page-97-0"></span>**10.2.7 FrTpConnectionControl**

*Multiplicity* true

*Name* FrTpAckType

*SWS Item* **ECUC\_FrTp\_00003 :** 

*Parent Container* FrTpConnectionControl

channel.

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_FrTp\_00014 :** 

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 1

*Post-Build Variant Value* true

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*SWS Item* **ECUC\_FrTp\_00007 :**  *Container Name* FrTpConnectionControl

TP connection.

*Scope / Dependency* scope: local

*Name* FrTpRxSduRef *Parent Container* FrTpRxSdu

*SWS Item* **ECUC\_FrTp\_00028 :** 

*Type* Reference to [ Pdu ]

*Value Configuration Class Pre-compile time* X All Variants

*Description* Reference to a PDU in the global PDU structure.

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Description* This container contains the configuration parameters to control a FlexRay

*Description* This parameter defines the type of acknowledgement which is used for the specific

FRTP\_NO No acknowledgement

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

*Link time* --

*Range* FRTP\_ACK\_WITH\_RT Acknowledgement with retry

*Link time* --

*Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

98 of 112 Document ID 589: AUTOSAR\_SWS\_FlexRayISOTransportLayer - AUTOSAR confidential -

*Description* This parameter defines the maximum number of FlowControl N-PDUs with

*Post-build time* X VARIANT-POST-BUILD

sender is allowed to transmit within a FlexRay cycle.

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

parameter "Bandwidth Control (BC)". It represents the exponent to calculate the minimum number of "Separation Cycles" the sender has to

parameter "Bandwidth Control (BC)". It limits the number of N-Pdus the

FlowState "WAIT"

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Description* This parameter is part of the ISO 10681-2 protocol's FlowControl

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Description* This parameter defines the maximum number of retries (if retry is

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Description* This parameter is part of the ISO 10681-2 protocol's FlowControl

*Name* FrTpMaxFCWait *Parent Container* FrTpConnectionControl

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_FrTp\_00029 :** 

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_FrTp\_00017 :** 

*Parent Container* FrTpConnectionControl

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_FrTp\_00020 :** 

*Parent Container* FrTpConnectionControl

*Type* EcucIntegerParamDef

configured).

*Name* FrTpMaxNbrOfNPduPerCycle *Parent Container* FrTpConnectionControl

*Multiplicity* 1

*Multiplicity* 1

*Range* 0 .. 31 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Name* FrTpMaxRn

*Multiplicity* 1

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Name* FrTpSCexp

*Multiplicity* 1

*Range* 0 .. 7 *Default value* --

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

99 of 112 Document ID 589: AUTOSAR\_SWS\_FlexRayISOTransportLayer - AUTOSAR confidential -

wait for the next transmission of an FrTp N-Pdu.

*Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Name* FrTpTimeBr

*Range* [0 .. 0.255]

*Scope / Dependency* scope: local

*Name* FrTpTimeCs

*Range* [0 .. 65.535]

*Scope / Dependency* scope: local

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*SWS Item* **ECUC\_FrTp\_00047 :** 

*Parent Container* FrTpConnectionControl

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_FrTp\_00056 :** 

*Parent Container* FrTpConnectionControl

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_FrTp\_00032 :**  *Name* FrTpTimeoutAr

*Parent Container* FrTpConnectionControl

*Type* EcucFloatParamDef

*Range* [0 .. 65.535]

*Scope / Dependency* scope: local

(for FC or AF).

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Post-build time* X VARIANT-POST-BUILD

corresponding FlowControl Frame. According to ISO 10681-2 this

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

request of the Transport Layer to the FlexRay Interface and the

*Post-build time* X VARIANT-POST-BUILD

corresponding confirmation of the FlexRay Interface on the receiver side

dependency: It is obvious that FRTP\_TIME\_BR + FRTP\_TIMEOUT\_AR < FRTP\_TIMEOUT\_BS must hold (because the transmission duration on the

CFs or between the sending of a CF and LF or between the reception of a

*Description* This parameter defines the time in seconds the FrTp requires to transmit a

parameter is a performance requirement.

*Description* This parameter defines the time in seconds between the sending of two

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

FC and sending of the next CF.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

100 of 112 Document ID 589: AUTOSAR\_SWS\_FlexRayISOTransportLayer - AUTOSAR confidential -

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Description* This parameter states the timeout in seconds between the PDU transmit

bus has also to be considered).

transmitted Pdu to the FrTp.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

bus has also to be considered).

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

bus has also to be considered).

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

bus has also to be considered).

for a CF or a LF.

*Description* This parameter defines the timeout value in seconds a receiver is waiting

*Description* This parameter defines the timeout in seconds for waiting for an FC or AF on the sender side in a 1:1 connection.

*Description* This parameter specifies the timeout in seconds the FrIf shall confirm a

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

dependency: It is obvious that FRTP\_TIME\_CS + FRTP\_TIMEOUT\_AS < FRTP\_TIMEOUT\_CR must hold (because the transmission duration on the

dependency: It is obvious that FRTP\_TIME\_BR + FRTP\_TIMEOUT\_AR < FRTP\_TIMEOUT\_BS must hold (because the transmission duration on the

dependency: It is obvious that FRTP\_TIME\_CS + FRTP\_TIMEOUT\_AS < FRTP\_TIMEOUT\_CR must hold (because the transmission duration on the

*SWS Item* **ECUC\_FrTp\_00033 :**  *Name* FrTpTimeoutAs

*Parent Container* FrTpConnectionControl

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_FrTp\_00034 :**  *Name* FrTpTimeoutBs

*Parent Container* FrTpConnectionControl

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_FrTp\_00035 :**  *Name* FrTpTimeoutCr

*Parent Container* FrTpConnectionControl

*Type* EcucFloatParamDef

*Range* [0 .. 65.535]

*Scope / Dependency* scope: local

*Range* [0 .. 65.535]

*Scope / Dependency* scope: local

*Range* [0 .. 65.535]

*Scope / Dependency* scope: local

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

101 of 112 Document ID 589: AUTOSAR\_SWS\_FlexRayISOTransportLayer - AUTOSAR confidential -

FrTpConnectionControl : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

*No Included Containers* 

FRTP\_NO : EcucEnumerationLiteralDef

FrTpMaxRn : EcucIntegerParamDef max = 255 min = 0

EcucFloatParamDef min = 0 max = 65.535

FRTP\_ACK\_WITH\_RT : EcucEnumerationLiteralDef

FrTpAckType : EcucEnumerationParamDef

+parameter

+parameter

+parameter

*Description* This container contains all Pdus that are assigned to that Pdu Pool.

*Link time* --

FrTpTxPdu 1..\* Container to hold the PDU parameters.

*Container Name Multiplicity Scope / Dependency* 

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

ImplementationType: PduInfoType

+parameter

FrTpMaxFCWait : EcucIntegerParamDef max = 255 min = 0

FrTpTimeBr : EcucFloatParamDef min = 0

FrTpMaxNbrOfNPduPerCycle : EcucIntegerParamDef

max = 31 min = 0

*SWS Item* **ECUC\_FrTp\_00038 :**  *Container Name* FrTpTxPduPool

*SWS Item* **ECUC\_FrTp\_00024 :**  *Container Name* FrTpRxPduPool

max = 0.255 FrTpTimeCs :

+parameter

<span id="page-101-0"></span>**10.2.8 FrTpTxPduPool**

*Multiplicity* true

*Multiplicity Configuration* 

*Configuration Parameters* 

<span id="page-101-1"></span>**10.2.9 FrTpRxPduPool**

*Multiplicity* true

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*Included Containers* 

*Post-Build Variant* 

*Class* 

+parameter

+literal

+literal

102 of 112 Document ID 589: AUTOSAR\_SWS\_FlexRayISOTransportLayer - AUTOSAR confidential -

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

*Description* This container contains all Pdus that are assigned to that Pdu Pool.

*Link time* --

AUTOSAR CP Release 4.3.1

min = 0 FrTpTimeoutBs :

+parameter

+parameter

EcucFloatParamDef max = 65.535 min = 0

FrTpTimeoutCr : EcucFloatParamDef max = 65.535 min = 0

FrTpTimeoutAs : EcucFloatParamDef max = 65.535 min = 0

+parameter

+parameter

+parameter

FrTpSCexp : EcucIntegerParamDef max = 7 min = 0

FrTpTimeoutAr : EcucFloatParamDef max = 65.535

ImplementationType: PduInfoType

FrTpTxPduRef : EcucReferenceDef upperMultiplicity = 1 lowerMultiplicity = 1

min = 0 max = 65535

FrTpTxConfirmationPduId : EcucIntegerParamDef symbolicNameValue = true

FrTpRxPduRef : EcucReferenceDef upperMultiplicity = 1 lowerMultiplicity = 1

FrTpRxPduId : EcucIntegerParamDef symbolicNameValue = true

min = 0 max = 65535

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

FrTpTxPdu to the FrIf module (FrTp\_TxConfirmation) and for

+reference

+reference

+parameter

+parameter

Container to hold the PDU parameters.

ImplementationType: PduInfoType

*Link time* --

*Description* Handle Id to be used by the FrIf to confirm the transmission of the

TriggerTransmit (FrTp\_TriggerTransmit).

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Value Configuration Class Pre-compile time* X All Variants

*Configuration Parameters* 

*Container Name Multiplicity Scope / Dependency* 

FrTpRxPdu 1..\* Container to hold the PDU parameters.

FrTpTxPdu : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

FrTpRxPdu : EcucParamConfContainerDef lowerMultiplicity = 1

FrTpRxPduPool : upperMultiplicity = \*

+subContainer

*SWS Item* **ECUC\_FrTp\_00037 :** 

*SWS Item* **ECUC\_FrTp\_00049 :**  *Name* FrTpTxConfirmationPduId

*Parent Container* FrTpTxPdu

*Range* 0 .. 65535

*Container Name* FrTpTxPdu

*Multiplicity* true

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

+subContainer

*Included Containers* 

FrTpTxPduPool : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

<span id="page-102-0"></span>**10.2.10 FrTpTxPdu**

*Description* 

*Class* 

*Post-Build Variant* 

103 of 112 Document ID 589: AUTOSAR\_SWS\_FlexRayISOTransportLayer - AUTOSAR confidential -

*Link time* --

AUTOSAR CP Release 4.3.1

Pdu : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

+destination

*(from EcucPdu)*

*Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

Container to hold the PDU parameters.

*Description* This is a unique identifier for a received message which is forwarded from

ImplementationType: PduInfoType

*Link time* --

ImplementationType: PduIdType

*Link time* -- *Post-build time* --

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

the FrIf to the FrTp.

*Value Configuration Class Pre-compile time* X All Variants

*Description* Reference to a PDU in the global PDU structure.

*Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

*Description* Reference to a PDU in the global PDU structure.

*Scope / Dependency* scope: local

*Name* FrTpTxPduRef *Parent Container* FrTpTxPdu

*Multiplicity* 1

*No Included Containers* 

<span id="page-103-0"></span>**10.2.11 FrTpRxPdu**

*Multiplicity* true

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*Name* FrTpRxPduRef *Parent Container* FrTpRxPdu

*SWS Item* **ECUC\_FrTp\_00026 :** 

*Type* Reference to [ Pdu ]

*Description* 

*Class* 

*Post-Build Variant* 

*Post-Build Variant Value* true

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_FrTp\_00040 :** 

*Type* Reference to [ Pdu ]

*SWS Item* **ECUC\_FrTp\_00022 :** 

*SWS Item* **ECUC\_FrTp\_00023 :** 

*Name* FrTpRxPduId *Parent Container* FrTpRxPdu

*Container Name* FrTpRxPdu

104 of 112 Document ID 589: AUTOSAR\_SWS\_FlexRayISOTransportLayer - AUTOSAR confidential -

*Post-Build Variant Value* true

*Scope / Dependency* 

*No Included Containers* 

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Post-build time* X VARIANT-POST-BUILD

105 of 112 Document ID 589: AUTOSAR\_SWS\_FlexRayISOTransportLayer - AUTOSAR confidential -

<span id="page-105-0"></span>**10.3Published Information**

<span id="page-105-2"></span>configuration tools.

behaviours:

**10.4.1 Retry behaviour**

**(a)**

**(a)**

For details refer to the chapter 10.3 "Published Information" in SWS\_BSWGeneral.

The FrTp module functionality is based on several configuration parameters. To guarantee a well working software module this chapter gives some recommendation to the configuration parameter set. These rules shall be part of consistency checks of

The term of retry is used several times within this document but always with different

**(b)**

Figure 27: FrTp Retry Scenarios

<span id="page-105-4"></span>Only for case (b) Retry of PDU transfer a global switch for enabling and disabling is defined (FrTpAckType). All other cases depend on the configuration of the different

Acknowledgement and retry is only possible on 1:1 connections because the communication nodes have to deal with the FlowControl N-PDU parameters.

**[SWS\_FrTp\_00598]** ⌈ If configuration parameter

*FrTpMultipleReceiverCon* is set for a connection, no Acknowledgement and retry shall be supported irrespective whether the

focus. As depict in [Figure 27](#page-105-4) the FrTp module has basically two different retry

b) Retry of PDU transfer depending on transport protocol conditions.

a) Multiple API calls in case of an error or a busy system

FrTp

PduR Multiple API-Calls

Multiple

**10.4.2 TP-Acknowledgement and Retry** 

FlowControl is not allowed for 1:n connections.

FrIf

<span id="page-105-3"></span>counters for the API calls: FRTP\_MAX\_FCWAIT, FRTP\_MAX\_AR.

API-Calls FrTp

FrIf

API-Calls **Retry of PDU transfer**

PduR Multiple API-Calls

**(a)**

**(a)**

Multiple

<span id="page-105-1"></span>**10.4Configuration dependencies and recommendation**

106 of 112 Document ID 589: AUTOSAR\_SWS\_FlexRayISOTransportLayer - AUTOSAR confidential -

configuration parameter *FrTpAckType* is set or not.⌋ ()

<span id="page-106-0"></span>**10.4.3 Timing and Timeout Parameters** 

*Hinweise Configurationshinweis*

10681-2 [\[16\]](#page-13-2)

2 SeparationCycleExponent

<span id="page-106-1"></span>**10.4.4 Bandwidth Control Configuration**

FRTP\_TIMEOUT\_AS > FRTP\_TIME\_AS ⌋()

FRTP\_TIMEOUT\_AR > FRTP\_TIME\_AR ⌋ ()

link:

Ecu.

Timing and timeout behaviour depends on the global FlexRay schedule.

account. The timeout behaviour is defined in chapter [7.5.8.](#page-65-0)

To guarantee a stable system some timing and timeout relations shall be taken into

**[SWS\_FrTp\_01154]** ⌈ For timeout As configuration it shall be considered that

**[SWS\_FrTp\_01155]** ⌈ For timeout Ar configuration it shall be considered that

**[SWS\_FrTp\_00599]** ⌈ For timeout Bs configuration it shall be considered that

**[SWS\_FrTp\_01153]** ⌈ For timeout Cr configuration it shall be considered that

FRTP\_TIME\_CS are performance timing values and depend on the global FlexRay

**[SWS\_FrTp\_00180]** ⌈ The FrTp configuration shall ensure that

It could occur that an ECU is not able to receive as much PDUs as defined within the PDU-Pool referenced by a connection<sup>38</sup>. In that case the bandwidth has to be limited by the receiver. There are three possibilities to limit the bandwidth for a connection

a) Limit Bandwidth by Parameter FlowControl.BandwidthControl.MaxPduPerCycle in

b) Limit Bandwidth by Parameter FlowControl.BandwidthControl.MaxPduPerCycle to

c) Limit Bandwidth by using a dedicated PDU-Pool for the connection to the affected

reduce the number of allowed PDUs of the currently selected PDU-Pool.

combination with Hardware FIFO buffer mechanisms.<sup>39</sup>

<sup>37</sup> This is to prevent a timeouts. Please refer to ISO 10681-2.

reconfiguration at the end of a cycle is not possible or desired. <sup>39</sup> This is an esential mechanism of FlexRay 3.0 protocol.

schedule. To calculate that values please refer to the formulas at ISO

-1 x tCycleTime **≤** FRTP\_TIMEOUT\_CR .<sup>37</sup> ⌋ ()

FRTP\_TIMEOUT\_BS > FRTP\_TIME\_BR + FRTP\_TIME\_AR ⌋ ()

FRTP\_TIMEOUT\_CR > FRTP\_TIME\_CS + FRTP\_TIME\_AS ⌋ () Note: FRTP\_TIME\_AR, FRTP\_TIME\_AS, FRTP\_TIME\_BR and

107 of 112 Document ID 589: AUTOSAR\_SWS\_FlexRayISOTransportLayer - AUTOSAR confidential -

<sup>38</sup> This is possible if a Flexray Communication Controller only supports less Rx buffers and buffer

Limit: MPPC <sup>=</sup> 4

**Receiver**

**ECU 3**

**3**

**ECU 3**

HW-FIFO

**ECU 3**

**ECU 3**

**<sup>2</sup> ECU**

**10.4.4.1 BandwidthControl by FlowControl Parameter in combination with** 

If BandwidthControl by FlowControl Parameter in combination with Hardware FIFO

GW1 GW2 GW3 GW4

**<sup>3</sup> ECU**

**2**

**ECU**

HW-FIFO

**<sup>3</sup> ECU 3**

Limit: MPPC <sup>=</sup> 4

**Receiver**

**ECU 3**

**ECU 1 ECU <sup>2</sup> ECU 2**

**<sup>1</sup> ECU**

**ECU <sup>3</sup> ECU**

Figure 28: BandwidthControl by FlowControl Parameters in combination with HW

If BandwidthControl by FlowControl Parameter is used some configuration restictions

have to be taken into account. The figure below shows the dependencies.

buffer mechanisms is used no additional configuration restictions occur. This szenario implements "pure" ISO 10681-2 behaviour with focus on FlexRay 3.0 Hardware FIFO buffer mechanisms. The figure below shows the dependencies.

**Hardware FIFO buffer mechanisms**

**GW ECU**

**Receiver**

**1**

**10.4.4.2 BandwidthControl by FlowControl Parameter**

**GW ECU**

**Receiver**

**1**

True **ECU**

**<sup>2</sup> Sender Receiver** Limit: MPPC <sup>=</sup> <sup>2</sup> **ECU**

Limit: MPPC <sup>=</sup> 1

FIFO buffer

Connection\_ECU1 Connection\_ECU2

Connection\_ECU3 Connection Limmited BW PduPoolRef False True

**<sup>2</sup> Sender Receiver** Limit: MPPC <sup>=</sup> <sup>2</sup> **ECU**

**ECU**

HW-FIFO

Limit: MPPC <sup>=</sup> 1

108 of 112 Document ID 589: AUTOSAR\_SWS\_FlexRayISOTransportLayer - AUTOSAR confidential -

PduPool\_1 PduPool\_1 PduPool\_1 GW1 GW2 GW3 GW4

**ECU <sup>3</sup> ECU**

**ECU 1**

> **<sup>2</sup> ECU 2**

Figure 29: BandwidthControl by FlowControl Parameters

**<sup>3</sup> ECU**

**<sup>3</sup> ECU 3**

In a network four FlexRay nodes are connected. 4 PDUs are defined for the sender

**[SWS\_FrTp\_01173]** ⌈ If bandwidth limitation in a connection to a certain ECU is

**[SWS\_FrTp\_01174]** ⌈ If bandwidth limitation is realized by FlowControl

the pool (the ones with the lowest numbers).⌋ ()

transmit data within that connection.⌋ ()

communication link.⌋ ()

occur.

in the figure below:

**10.4.4.3 BandwidthControl via different PDU Pools**

**10.4.4.3.1BandwidthControl via non-overlapping Tx-Pdu-Pools**

**[SWS\_FrTp\_01175]** ⌈ If an ECU responds with a FlowControl-Parameter

**[SWS\_FrTp\_01177]** ⌈ If the attribute "FrTpBandwidthLimitation" is set to

If BandwidthControl is realized by different PDU Pools two different szenarios could

In case an ECU is not capable of receiving all Tx-Pdus sent for TP-communication in the FlexRay-cluster then non-overlapping Tx-Pdu-Pools can be configured as shown

realized by FlowControl parameter BC (without HW-FIFO mechanism),

parameter BC and if the attribute "FrTpBandwidthLimitation" is True, a Start Frame to initiate a communication link shall always be send in the first PDU of the referenced PDU-Pool. This is valid for both 1:1 and 1:n

the attribute "FrTpBandwidthLimitation"within the corresponding

Note: The reason for using the first frame of the pool in case of

Bandwidth limitation is only required for FlexRay controllers with a limited number of buffers, which are then assigned to the first slots of

BandwidthControl. MPPC ≠ 0 ("zero") the sender shall use only the number of BC.MPPC PDUs of the PDU-Pool in ascending order to

"TRUE", a Rx-connection shall use the first Pdu of the referenced Tx-Pdu-Pool for sending the required FlowControl frame to continue a

node. Two of the receivers have bandwidth limitations (ECU1 and ECU2).

connection shall be set to "TRUE".⌋ ()

bandwidth limitation is historical.

The configuration restrictions are:

connections.

109 of 112 Document ID 589: AUTOSAR\_SWS\_FlexRayISOTransportLayer - AUTOSAR confidential -

**GW ECU <sup>2</sup> Sender Receiver** Limit: MPPC <sup>=</sup> <sup>2</sup> **ECU**

**Receiver**

Limit: MPPC <sup>=</sup> 1

**1**

110 of 112 Document ID 589: AUTOSAR\_SWS\_FlexRayISOTransportLayer - AUTOSAR confidential -

<sup>40</sup> Reduced pools have to be taken into account for configuring the FlexRay-driver of "weak Ecus".

PDU GW4 PduPool\_3 PduPool\_2 PduPool\_1

**<sup>1</sup>** Connection\_ECU1 Connection\_ECU2 Connection\_ECU3 Connection Limmited BW PduPoolRef False **ECU**

**<sup>3</sup>** False False PDU GW1 PduPool\_1 PduPool\_2 PduPool\_3 PDU GW2 PDU GW3

Figure 30: BandwidthControl by non-overlapping PDU Pools

In case an Ecu is not capable of receiving all Tx-Pdus sent for TP- communication in the FlexRay-cluster then dedicated overlapping Tx-Pdu-Pools can be configured as

**<sup>3</sup>** False False PDU GW1 PduPool\_1 PduPool\_2 PduPool\_3 PDU GW2 PDU GW3 PDU GW4

In the figure above ECU1 and ECU2 are not capable of receiving all Pdus GW1-GW4 shown above in their Rx-buffers ("Weak Ecu") and dedicated overlapping Pdu-Pools are configured and used. One Tx-Pdu can belong to more than one Tx-PDU-Pool at

**[SWS\_FrTp\_01176]** ⌈ It shall be possible to have overlapping PDU-Pools⌋ ()

Figure 31: BandwidthControl by multiple PDU Pools

**GW ECU <sup>2</sup> Sender Receiver** Limit: MPPC <sup>=</sup> <sup>2</sup> **ECU**

**Receiver**

Limit: MPPC <sup>=</sup> 1

**1**

**<sup>1</sup>** Connection\_ECU1 Connection\_ECU2 Connection\_ECU3 Connection Limmited BW PduPoolRef False **ECU**

**10.4.4.3.2BandwidthControl via overlapping Tx-Pdu-Pools**

PduPool\_3 PduPool\_2 PduPool\_1

shown in the figure below:

the same time<sup>40</sup>

.

AUTOSAR CP Release 4.3.1

Limit: MPPC <sup>=</sup> 4 **ECU 3**

**Receiver**

GW1 GW2 GW3 GW4

GW1 GW2 GW3 GW4

**<sup>3</sup> ECU**

**<sup>2</sup> ECU 2**

**<sup>3</sup> ECU**

**ECU**

**ECU <sup>3</sup> ECU** **<sup>2</sup> ECU**

**<sup>2</sup> ECU**

Limit: MPPC <sup>=</sup> 4 **ECU 3**

**Receiver**

**ECU**

<span id="page-110-0"></span>**10.4.5 Configuration Requirements on the FlexRay Interface** 

necessary to avoid CFs coming out of order in a segmented transfer.

retry is necessary due to an timeout of the AS / AR timer.

activated.

module.

If more than one Fr N-PDU is used for one Fr N-SDU within a connection, the FrIf shall guarantee that the Fr N-PDUs (Fr L-SDUs) are scheduled (sent over the bus) in the same order the FlexRay Transport Protocol Layer uses them, i.e. in ascending order regarding the Fr N-PDU IDs used in the FlexRay Transport Protocol Layer. Furthermore these PDUs shall be scheduled with the same frequency and within one Job (concerning the Joblist) in the FlexRay Interface module (since the reading of the PDU-Available Information for all PDUs of a connection has to be atomic.) This is

For every FrTp L-SDU the PDU-Update/Valid Information of the FrIf shall be

For each transmitted N-Pdu a TransmitConfirmations shall be given by the FrIf

For every FrTp L-SDU no FrIf Trigger Transmit counter shall be utilized, i.e. the limit of the respective counter shall be 1. This is necessary in order to avoid multiple service primitive calls of *FrTp\_TriggerTransmit* for the same Fr N-PDU in case e. g. a

111 of 112 Document ID 589: AUTOSAR\_SWS\_FlexRayISOTransportLayer - AUTOSAR confidential -

<span id="page-111-0"></span>**11 Not applicable requirements**

SRS\_BSW\_00168, SRS\_BSW\_00172)

**[SWS\_FrTp\_09999]** ⌈ These requirements are not applicable to this specification.⌋ (SRS\_BSW\_00306, SRS\_BSW\_00312, SRS\_BSW\_00314, SRS\_BSW\_00323, SRS\_BSW\_00325, SRS\_BSW\_00328, SRS\_BSW\_00330, SRS\_BSW\_00331, SRS\_BSW\_00333, SRS\_BSW\_00335, SRS\_BSW\_00341, SRS\_BSW\_00343, SRS\_BSW\_00345, SRS\_BSW\_00347, SRS\_BSW\_00350, SRS\_BSW\_00358, SRS\_BSW\_00371, SRS\_BSW\_00373, SRS\_BSW\_00375, SRS\_BSW\_00377, SRS\_BSW\_00386, SRS\_BSW\_00401, SRS\_BSW\_00405, SRS\_BSW\_00409, SRS\_BSW\_00410, SRS\_BSW\_00413, SRS\_BSW\_00414, SRS\_BSW\_00415, SRS\_BSW\_00417, SRS\_BSW\_00423, SRS\_BSW\_00424, SRS\_BSW\_00425, SRS\_BSW\_00426, SRS\_BSW\_00427, SRS\_BSW\_00428, SRS\_BSW\_00429, SRS\_BSW\_00432, SRS\_BSW\_00433, SRS\_BSW\_00005, SRS\_BSW\_00006, SRS\_BSW\_00009, SRS\_BSW\_00010, SRS\_BSW\_00159, SRS\_BSW\_00160, SRS\_BSW\_00161, SRS\_BSW\_00162, SRS\_BSW\_00164, SRS\_BSW\_00167,

112 of 112 Document ID 589: AUTOSAR\_SWS\_FlexRayISOTransportLayer - AUTOSAR confidential -