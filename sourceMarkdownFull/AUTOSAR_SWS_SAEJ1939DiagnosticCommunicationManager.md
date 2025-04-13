Clarification of LampStatus in DM1

Limited retransmission of messages

Fixed description of return values

 Unification of DM01 configuration Improved structure of error sections Replaced error descriptions with

Fixed ACK code for DM19

generated tables

Final to published

tables

 Added generic DMx support Fixed tracing to RS Diagnostics Improved API and service port

Changed Document Status from

Fixed "SPN support type" bit value

application data elements used for

Changed header file structure

Separate buffer for DM35

Fixed API towards DEM

Fixed instance reference to

environmental checks Retry of failed transmissions Introduction of runtime errors

Communication Manager for

**Document Title** Specification of a Diagnostic

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R22-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

**Document Identification No** 610

2022-11-24 R22-11 AUTOSAR

2021-11-25 R21-11 AUTOSAR

2020-11-30 R20-11 AUTOSAR

2019-11-28 R19-11 AUTOSAR

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

SAE J1939

**Document Change History**

1 of 114 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager

Clarifications, Corrections and

DM1 max number of DTC to be set

 Support of DM53, DM54, and DM55 Extend J1939DcmBusType with

 DM01 handling on multiple networks DM19 updated negative response

J1939Dcm\_DemTriggerOnDTCStat

Introduction of formal descriptions of

Optimization

to configurable

new enumerators

Clarifications

 Optimizations Editorial changes

Refinement of

 Smaller corrections Editorial changes

service interfaces

Revised DEM interface

messages

Initial Release

Editorial changes

Configuration of further DMx

code

us

**Document Change History**

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

Administration

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2014-03-31 4.1.3 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2 of 114 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager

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

3 of 114 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager

8.7 Service Interfaces [.........................................................................................67](#page-66-0) 8.7.1 Client-Server-Interfaces [........................................................................67](#page-66-1) 8.7.2 Implementation Data Types [..................................................................69](#page-68-0) 8.7.3 Ports [......................................................................................................69](#page-68-1)

9 [Sequence diagrams............................................................................................70](#page-69-0)

10 Configuration specification [.................................................................................71](#page-70-0)

10.1 [How to read this chapter...............................................................................71](#page-70-1) 10.2 [Containers and configuration parameters](#page-70-2) ....................................................71 10.2.1 J1939Dcm [.............................................................................................73](#page-72-0) 10.2.2 J1939DcmConfigSet [.............................................................................74](#page-73-0) 10.2.3 J1939DcmGeneral [................................................................................74](#page-73-1) 10.2.4 [J1939DcmChannel................................................................................82](#page-81-0) 10.2.5 [J1939DcmNode.....................................................................................86](#page-85-0) 10.2.6 [J1939DcmDiagnosticMessageSupport.................................................94](#page-93-0) 10.2.7 [J1939DcmRxPdu...................................................................................98](#page-97-0) 10.2.8 [J1939DcmTxPdu.................................................................................100](#page-99-0) 10.2.9 J1939DcmProcessingConditions [........................................................101](#page-100-0) 10.2.10 [J1939DcmModeCondition...................................................................102](#page-101-0) 10.2.11 [J1939DcmSwcSRDataElementValue](#page-104-0) .................................................105 10.2.12 [J1939DcmSwcSRDataElementArray..................................................106](#page-105-0) 10.2.13 [J1939DcmSwcSRDataElementArrayElement](#page-105-1) ....................................106 10.2.14 [J1939DcmSwcSRDataElementPrimitive](#page-106-0) ............................................107 10.2.15 [J1939DcmModeRule...........................................................................108](#page-107-0) 10.2.16 [J1939DcmDspExternalSRDataElementClass](#page-110-0) ....................................111 10.2.17 [J1939DcmDataElementInstance.........................................................111](#page-110-1) 10.2.18 [J1939DcmSubElementInDataElementInstance..................................112](#page-111-0) 10.2.19 [J1939DcmSubElementInImplDataElementInstance...........................113](#page-112-0) 10.3 Published Information [.................................................................................114](#page-113-0)

6 of 114 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager

<span id="page-6-0"></span>**1 Introduction and functional overview**

**1.1 Diagnostics according to SAE J1939**

the driver status of the vehicle using different lamp status.

This specification specifies the functionality, API and the configuration of the

SAE J1939-73 defines the message structures and behavior of so-called 'Diagnostic messages' (DMs) which are used for diagnostic communication in J1939 networks.

Beside the communication when the vehicle is being repaired, it is also used during vehicle operation to report immediate diagnostic information into the vehicle like periodically broadcasting active DTCs to the instrument cluster to communicate to

<span id="page-6-1"></span>AUTOSAR Basic Software module J1939 Diagnostic Communication Manager.

7 of 114 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager

<span id="page-7-0"></span>**2 Acronyms and abbreviations**

*Description:*

DEM Diagnostic Event Manager

SPN Suspect Parameter Number

DET Default Error Tracer DM Diagnostic messages PGN Parameter Group Number

ACKM Acknowledgement Message, J1939 PGN 0E800<sup>16</sup>

SAE Society of Automotive Engineers (in charge of J1939 specification)

*Abbreviation / Acronym:*

8 of 114 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager

<span id="page-8-0"></span>**3 Related documentation**

[1] List of Basic Software Modules AUTOSAR\_TR\_BSWModuleList.pdf

[2] Layered Software Architecture

AUTOSAR\_SRS\_BSWGeneral.pdf

AUTOSAR\_SWS\_BSWGeneral.pdf

[5] Requirements on Diagnostics AUTOSAR\_RS\_Diagnostics.pdf

AUTOSAR\_TPS\_SystemTemplate.pdf

[9] Specification of PDU Router AUTOSAR\_SWS\_PDURouter.pdf

[10] Specification of Default Error Tracer AUTOSAR\_SWS\_DefaultErrorTracer.pdf

[13] Specification of BSW Scheduler AUTOSAR\_SWS\_BSWScheduler.pdf

[14] Specification of ECU Configuration AUTOSAR\_TPS\_ECUConfiguration.pdf

[15] Specification of Memory Mapping AUTOSAR\_SWS\_MemoryMapping.pdf

[7] System Template

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

[3] General Requirements on Basic Software Modules

<span id="page-8-2"></span>[4] General Specification for Basic Software Modules

[6] Specification of Communication Stack Types AUTOSAR\_SWS\_CommunicationStackTypes.pdf

[8] Specification of Diagnostic Event Manager AUTOSAR\_SWS\_DiagnosticEventManager.pdf

[11] Specification of a Request Manager for SAE J1939

<span id="page-8-3"></span>[12] Specification of Network Management for SAE J1939 AUTOSAR\_SWS\_SAEJ1939NetworkManagement.pdf

AUTOSAR\_SWS\_SAEJ1939RequestManager.pdf

<span id="page-8-1"></span>**3.1 Input documents** 

9 of 114 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager

<span id="page-9-2"></span>[16] General Specification of Basic Software Modules

<span id="page-9-3"></span><span id="page-9-1"></span>[17] J1939-73 FEB2010, Application Layer – Diagnostics

BSW General), which is also valid for SAE J1939 Transport Layer.

required specification for SAE J1939 Diagnostic Communication Manager.

AUTOSAR provides a General Specification on Basic Software modules [\[16\]](#page-9-2) (SWS

Thus, the specification SWS BSW General shall be considered as additional and

<span id="page-9-0"></span>AUTOSAR\_SWS\_BSWGeneral.pdf

**3.3 Related specification**

**3.2 Related standards and norms**

10 of 114 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager

<span id="page-10-0"></span>**4 Constraints and assumptions**

**4.2 Applicability to car domains**

The J1939 Diagnostic Communication Manager implements only a subset of 'Diagnostic messages' as defined in [Table 1: Supported DMx messages.](#page-16-1)

NACK is not provided for received DMx messages that are not supported or not

J1939 is developed by the SAE as a standard for heavy duty on-highway, farming, and construction vehicles. It is not applicable to passenger cars or light trucks. The J1939 Diagnostic Communication Manager will only be used in heavy duty onhighway vehicles, because other domains are currently excluded by AUTOSAR.

The DM13 does not support "Suspend Signal" "Suspend Duration".

<span id="page-10-2"></span>configured. This restriction mainly affects handling of DM07 and DM13.

<span id="page-10-1"></span>**4.1 Limitations**

11 of 114 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager

<span id="page-11-0"></span>**5 Dependencies to other modules**

Tracer (DET).

The J1939 Diagnostic Communication Manager (J1939Dcm) has interfaces towards the PDU Router (PduR, upper and lower), the J1939 Request Management module (J1939Rm), the Diagnostic Event Manager module (DEM) and the Default Error

12 of 114 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager

Det\_ReportError

«derived\_generic\_interface» PduR\_J1939DcmTransmit

«derived\_generic\_interface» PduR\_J1939DcmCancelTransmit

Dem\_J1939DcmClearDTC

Dem\_J1939DcmFirstDTCwithLampStatus

Dem\_J1939DcmGetNextFilteredDTC

Dem\_J1939DcmGetNextFilteredRatio

Dem\_J1939DcmGetNextFreezeFrame

Dem\_J1939DcmGetNextSPNInFreezeFrame

Dem\_J1939DcmGetNumberOfFilteredDTC

Dem\_J1939DcmReadDiagnosticReadiness1

Dem\_J1939DcmGetNextDTCwithLampStatus

J1939Rm\_SendAck

Dem\_J1939DcmReadDiagnosticReadiness2

Dem\_J1939DcmReadDiagnosticReadiness3

Dem\_J1939DcmSetDTCFilter

«optional»

«optional»

«optional»

«optional»

«optional»

«optional»

«optional»

«mandatory»

«optional»

«optional»

«optional»

«optional»

«optional»

«optional»

«optional»

«optional»

«optional»

«optional»

«optional»

«optional»

«optional»

Dem\_J1939DcmSetFreezeFrameFilter

Dem\_J1939DcmSetRatioFilter

BswM\_J1939DcmBroadcastStatus

Det\_ReportRuntimeError

«derived\_generic\_interface» PduR\_J1939DcmCancelReceive

«module» J1939Dcm

J1939Dcm\_Types

«derived\_generic\_interface» J1939Dcm\_TpTxConfirmation

«derived\_generic\_interface» J1939Dcm\_TpRxIndication

«derived\_generic\_interface» J1939Dcm\_StartOfReception

<GenericDMxCopyTxData>

<GenericDMxCopyRxData>

<GenericDMxRequestIndication>

<GenericDMxRxIndication>

<GenericDMxStartOfReception>

<GenericDMxTxConfirmation>

J1939Dcm\_GenericDMxTransmit

«configurable»

«configurable»

«configurable»

«configurable»

«realize»

J1939Dcm\_DeInit

J1939Dcm\_Init

«derived\_generic\_interface» J1939Dcm\_RequestIndication

«derived\_generic\_interface» J1939Dcm\_TxConfirmation

«derived\_generic\_interface» J1939Dcm\_RxIndication

«derived\_generic\_interface» J1939Dcm\_CopyTxData

«derived\_generic\_interface» J1939Dcm\_CopyRxData

J1939Dcm\_GetVersionInfo

«realize»

«realize»

«realize»

«realize»

«realize»

«realize»

«realize»

«realize»

«realize»

«realize»

«realize»

«realize»

«realize»

«realize»

«configurable»

«configurable»

J1939Dcm\_MainFunction

J1939Dcm\_SetState

13 of 114 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager

**Figure 1: Module dependencies of the J1939Dcm module**

<span id="page-13-0"></span>interfaces are provided via generated header files.

<span id="page-13-1"></span>**5.1 File structure**

<span id="page-13-2"></span>[\[4\].](#page-8-2)

[\[4\].](#page-8-2)

5.1.1 **Code file structure**

5.1.2 **Header file structure**

The J1939 Diagnostic Communication Manager just includes header files of the PDU Router, the J1939 Request Manager, the DEM, the Default Error Tracer. The other

For details, refer to the section 5.1.6 "Code file structure" of the SWS BSW General

For details, refer to the section 5.1.7 "Header file structure" of the SWS BSW General

14 of 114 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager

SWS\_J1939Dcm\_00048, SWS\_J1939Dcm\_00049, SWS\_J1939Dcm\_00177, SWS\_J1939Dcm\_00178, SWS\_J1939Dcm\_00179, SWS\_J1939Dcm\_00180, SWS\_J1939Dcm\_00181, SWS\_J1939Dcm\_00182, SWS\_J1939Dcm\_00183, SWS\_J1939Dcm\_00184,

SWS\_J1939Dcm\_00204, SWS\_J1939Dcm\_00205, SWS\_J1939Dcm\_00206, SWS\_J1939Dcm\_00207, SWS\_J1939Dcm\_00208, SWS\_J1939Dcm\_91001, SWS\_J1939Dcm\_91002, SWS\_J1939Dcm\_91003, SWS\_J1939Dcm\_91004, SWS\_J1939Dcm\_91005, SWS\_J1939Dcm\_91006, SWS\_J1939Dcm\_91007

<span id="page-14-0"></span>**6 Requirements traceability**

shall support DTCs according to SAE

SAE J1939 DMmessages

unsupported SAE J1939 DMmessages

RS\_Diag\_04112 The DEM module

RS\_Diag\_04113 Support a set of

RS\_Diag\_04241 Support for

J1939

**Requirement Description Satisfied by**

SWS\_J1939Dcm\_00197

SWS\_J1939Dcm\_00209

15 of 114 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager

**Description**

This chapter defines the behavior of the J1939 Diagnostic Communication Manager. The API of the module is defined in chapter [8,](#page-42-0) while the configuration is defined in

The J1939 Diagnostic Communication Manager is responsible to process the diagnostic request messages and the sending of the appropriate response ACKM

**[SWS\_J1939Dcm\_00209]**⌈The diagnostic (DMx) messages that are supported by

the J1939 Diagnostic Communication Manager are listed in [Table 1.](#page-16-1)⌋

**Transmitted**

DM01 FECA Var. - Cyclic 1s Active Diagnostic Trouble Codes

DM06 FECF Var. - On Request Emission Related Pending DTCs

DM12 FED4 Var. - On Request Emissions Related Active DTCs

DM04 FECD Var. - On Request Freeze Frame Parameters

DM05 FECE 8 - On Request Diagnostic Readiness 1

DM13 DF00 8 **X** - Stop Start Broadcast

DM19 D300 Var. - On Request Calibration Information

DM21 C100 8 - On Request Diagnostic Readiness 2

DM24 FDB6 8 - On Request SPN Support

DM02 FECB Var. - On Request Previously Active Diagnostic Trouble Codes

DM11 FED3 - - On Request Diagnostic Data Clear/Reset for Active DTCs

DM23 FDB5 Var. - On Request Previously Active Emission Related Faults

DM03 FECC - - On Request Diagnostic Data Clear/Reset for Previously Active DTCs

<span id="page-15-0"></span>**7 Functional specification**

<span id="page-15-2"></span>7.1.1 **Supported diagnostic messages**

<span id="page-15-1"></span>chapter [10.](#page-70-0)

PGs.

**7.1 Overview**

(RS\_Diag\_04113)

**PGN (Hexadecimal)**

**Size**

**Received**

**Name**

16 of 114 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager

DM20 C200 Var. - On Request Monitor Performance Ratio SAE J1939-73 Revised SEP2006

DM25 FDB7 Var. - On Request Expanded Freeze Frame

DM26 FDB8 Var. - On Request Diagnostic Readiness 3

DM31 A300 Var. - On Request DTC to Lamp Association

DM53 FCD1 Var. - On Request Active Service Only DTCs

DM54 FCD2 Var. - On Request Previously Active Service Only DTCs

J1939DcmGenericDMxTxConfirmationFunction.⌋(RS\_Diag\_04241)

J1939DcmGenericDMxRxIndicationFunction.⌋(RS\_Diag\_04241)

DM55 FCD3 Var. - On Request Diagnostic Data Clear/Reset for All Service Only DTCs

**[SWS\_J1939Dcm\_00204]**⌈If J1939DcmGenericDMxSupport is enabled, Requests for DMx messages that are not listed in [Table 1](#page-16-1) shall be forwarded via the callout configured as J1939DcmGenericDMxRequestFunction. They can be answered using J1939Dcm\_GenericDMxTransmit, which will trigger the callbacks configured via

**[SWS\_J1939Dcm\_00205]**⌈If J1939DcmGenericDMxSupport is enabled, received DMx messages that are not listed in [Table 1](#page-16-1) shall be forwarded to the application using the callbacks configured via J1939DcmGenericDMxStartOfReceptionFunction,

**[SWS\_J1939Dcm\_00193]**⌈DMx message with variable size are exchanged with the J1939Tp, using the TP API (PduR\_J1939DcmTransmit, J1939Dcm\_CopyTxData, J1939Dcm\_TpTxConfirmation for transmission and J1939Dcm\_StartOfReception, J1939Dcm\_CopyRxData, J1939Dcm\_TpRxIndication for reception). DMx message

with a fixed size of 8 bytes are exchanged with the CanIf, using the IF API (PduR\_J1939DcmTransmit, J1939Dcm\_TxConfirmation for transmission and

DM35 9F00 Var. - On Request Immediate Fault Status

J1939DcmGenericDMxCopyTxDataFunction and

J1939DcmGenericDMxCopyRxDataFunction, and

<span id="page-16-0"></span>J1939Dcm\_RxIndication for reception).⌋()

**7.2 Module Handling**

Communication Manager.

<span id="page-16-1"></span>**Table 1: Supported DMx messages**

DM29 9E00 8 - On Request Regulated DTC Counts (Pending, Permanent, MIL-On, PMIL-On)

DM28 FD80 Var. - On Request Permanent DTCs

17 of 114 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager

This section contains description of auxiliary functionality of the J1939 Diagnostic

The J1939 Diagnostic Communication Manager is initialized via J1939Dcm\_Init, and de-initialized via J1939Dcm\_DeInit. Except for J1939Dcm\_GetVersionInfo and J1939Dcm\_Init, the API functions of the J1939 Diagnostic Communication Manager

**[SWS\_J1939Dcm\_00002]**⌈A call to J1939Dcm\_Init initializes all internal variables

and sets the J1939 Diagnostic Communication Manager to the initialized state.⌋()

**[SWS\_J1939Dcm\_00003]**⌈A call to J1939Dcm\_DeInit sets the J1939 Diagnostic

[**SWS\_J1939Dcm\_00005**]⌈When J1939Dcm\_Init is called in initialized state, the J1939 Diagnostic Communication Manager shall not re-initialize its internal variables. It shall instead call Det\_ReportError with the error code J1939DCM\_E\_REINIT if DET

On errors and exceptions, the J1939Dcm module shall not modify its current module

The J1939 Diagnostic Communication Manager receives most requests for the DMx PGs (DM01 to DM52) via J1939Dcm\_RequestIndication from the J1939 Request Manager. Exceptions are the command messages (marked in "received" column in

<span id="page-17-4"></span>**[SWS\_J1939Dcm\_00091]**⌈ The configured DMx messages in J1939Dcm shall

match the *J1939RmUserPGN* configured for *J1939RmUserType*

may only be called when the module has been properly initialized.

Communication Manager back to the uninitialized state.⌋()

<span id="page-17-1"></span>reporting is enabled (see J1939DcmDevErrorDetect).⌋()

<span id="page-17-2"></span>state but shall simply report the error event. ⌋ ( )

<span id="page-17-0"></span>7.2.1 **Initialization**

7.2.2 **Error handling**

**[SWS\_J1939Dcm\_00089]** ⌈

<span id="page-17-3"></span>**7.3 Message processing**

7.3.1 **Reception of Requests**

[Table 1: Supported DMx messages\)](#page-16-1).

J1939RM\_USER\_J1939DCM in J1939Rm. ⌋()

18 of 114 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager

**[SWS\_J1939Dcm\_00006]**⌈ If the configuration parameter J1939DcmDevErrorDetect [\[ECUC\\_J1939Dcm\\_00003\]](#page-74-0) is enabled, the function J1939Dcm\_RequestIndication shall check if the requestedPgn parameter address a configured DMx message (J1939DcmDiagnosticMessageSupport and the corresponding PGN could be found in [Table 1](#page-16-1) column "PGN (Hexadecimal)"). In case of an error, the function

J1939Dcm\_RequestIndication shall return without any effect and shall report the error to the Default Error Tracer with the error code J1939DCM\_E\_INVALID\_PGN.⌋()

<span id="page-18-3"></span>**[SWS\_J1939Dcm\_00007]**⌈ When J1939Dcm\_RequestIndication is called and the requested diagnostic message is supported (configured via DMx specific configuration switch in container J1939DcmDiagnosticMessageSupport); the J1939 Diagnostic Communication Manager shall, except for DM01 and DM35 messages (see [7.7.1](#page-27-1) for DM01 and [7.7.20](#page-38-0) for DM35 handling), lock the common buffer (of **[\[SWS\\_J1939Dcm\\_00115\]](#page-18-1)**) and start to process it with next execution of

Note: a NACK by J1939Dcm\_RequestIndication will not be called because the J1939Rm will send the NACK for not supported DMx messages due to

**[SWS\_J1939DCM\_00173]** ⌈ If the newly received Diagnostic Message is not allowed

<span id="page-18-1"></span>**[SWS\_J1939Dcm\_00115]**⌈The J1939Dcm shall provide a buffer in size of *J1939DcmCommonBufferSize* for the common DMx message processing including a

**[SWS\_J1939Dcm\_00008]**⌈ When J1939Dcm\_RequestIndication is called and any other diagnostic message (apart from DM01 and DM35) is currently processed, the J1939 Diagnostic Communication Manager shall call J1939Rm\_SendAck with parameters 'ackCode' set to J1939RM\_ACK\_CANNOT\_RESPOND to send a

J1939 diagnostic do not require positive or negative acknowledgement after request

destination address (destAddress) is set to the global address (0xff), the J1939Dcm

<span id="page-18-2"></span>**[SWS\_J1939Dcm\_00113]**⌈ When J1939Dcm\_RequestIndication is called with

in the current mode condition (according to the configuration parameter

semaphore to lock the buffer to prevent a multiple usage of this buffer.

negative acknowledgement (considering **[\[SWS\\_J1939Dcm\\_00113\]](#page-18-2)**).⌋()

<span id="page-18-0"></span>shall not call J1939Rm\_SendAck to send an acknowledgement. ⌋()

7.3.2 **Failed message transmission**

J1939DcmDiagnosticMessageModeRuleRef), the J19393Dcm shall ignore the

J1939Dcm\_MainFunction.⌋()

**[\[SWS\\_J1939Dcm\\_00091\]](#page-17-4)**.

current request. ⌋()

to the global address

⌋()

19 of 114 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager

**[SWS\_J1939Dcm\_00197]**⌈ When PduR\_J1939DcmTransmit returns anything but E\_OK, or when J1939Dcm\_TpTxConfirmation or J1939Dcm\_TxConfirmation reports E\_NOT\_OK, the J1939Dcm shall retry the failed transmission from the next main

function up to J1939DcmMaxTransmitRetries ([\[ECUC\\_J1939Dcm\\_00088\]](#page-79-0)) times. ⌋

Manager shall then release the buffer of **[\[SWS\\_J1939Dcm\\_00115\]](#page-18-1)**.⌋()

<span id="page-19-1"></span>Manager shall then release the buffer of **[\[SWS\\_J1939Dcm\\_00115\]](#page-18-1)**.⌋()

**[SWS\_J1939Dcm\_00164]**⌈ For messages sent via IF (Size in [Table](#page-16-1) is 8), the transmission is terminated when J1939Dcm\_TxConfirmation is called after transmission of a requested message which has been accepted and processed according to **[\[SWS\\_J1939Dcm\\_00007\]](#page-18-3)**. The J1939 Diagnostic Communication

**[SWS\_J1939Dcm\_00194]**⌈ Meta data items of type CAN\_ID\_32 contain the source

**[SWS\_J1939Dcm\_00195]** ⌈ Meta data items of type CAN\_ID\_32 contain the

**[SWS\_J1939Dcm\_00196]**⌈ Meta data items of type CAN\_ID\_32 contain the priority in the bits 2-4 of the first (most significant) byte, where bit 0 is the least significant bit

In general, diagnostics is only active and available when the ECU is online (see [\[12\]](#page-8-3) for details). The J1939 Diagnostic Communication Manager provides an API that is used by the BSW Mode Manager (BswM) to notify the J1939 communication state.

[**SWS\_J1939Dcm\_00126**]⌈A call to J1939Dcm\_SetState sets the J1939 Diagnostic

[**SWS\_J1939Dcm\_00127**]⌈In the offline state, the J1939 Diagnostic Communication

[**SWS\_J1939Dcm\_00125**]⌈During initialization via J1939Dcm\_Init, the J1939

Diagnostic Communication Manager assumes the offline state.⌋()

Communication Manager to online or offline state.⌋()

Manager shall not progress any periodic messages.⌋()

**[SWS\_J1939Dcm\_00009]**⌈ For messages sent via TP (Size in [Table](#page-16-1) is variable), the transmission is terminated when J1939Dcm\_TpTxConfirmation is called after transmission of a requested message which has been accepted and processed according to **[\[SWS\\_J1939Dcm\\_00007\]](#page-18-3)**, the J1939 Diagnostic Communication

<span id="page-19-0"></span>(RS\_Diag\_04112)

7.3.3 **Termination of message**

7.3.4 **Handling of Meta Data**

address in the fourth (least significant) byte.⌋()

**7.4 Communication State Handling**

destination address in the third byte.⌋()

<span id="page-19-2"></span>of a byte.⌋()

20 of 114 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager

Note: The J1939Rm does not forward mode any request message to J1939Dcm

The execution of a request can be limited depending on mode condition. This

J1939DcmLogicalOperator shall not be present and therefore not be used. ⌋()

J1939DcmBswModeRef of J1939DcmModeConditions shall evaluate if the referenced Mode-Declaration is set in case of J1939DcmConditionType is set to J1939DCM\_EQUALS or is not set in case of J1939DcmConditionType is set to

**[SWS\_J1939DCM\_00170]** ⌈ The J1939DcmSwcSRDataElementRef of

case of J1939DcmConditionType is set to J1939DCM\_EQUALS\_NOT

case of J1939DcmConditionType is set to J1939DCM\_LESS\_THAN

J1939DCM\_LESS\_THAN shall not be used with a Mode reference

case of J1939DcmConditionType is set to J1939DCM\_GREATER\_THAN

case of J1939DcmConditionType is set to J1939DCM\_EQUALS

• is greater than or equal to the value represented by the

• is less than or equal to the value represented by the

(J1939DcmBswModeRef or J1939DcmSwcModeRef). ⌋()

J1939DcmModeCondition shall be evaluated if the referenced data element (by

• is equal to the value represented by the J1939DcmSwcSRDataElementValue in

• is unequal to the value represented by the J1939DcmSwcSRDataElementValue in

• is greater than the value represented by the J1939DcmSwcSRDataElementValue in

J1939DcmSwcSRDataElementValue in case of J1939DcmConditionType is set to

• is less than the value represented by the J1939DcmSwcSRDataElementValue in

J1939DcmSwcSRDataElementValue in case of J1939DcmConditionType is set to

**[SWS\_J1939Dcm\_CONSTR\_06202]**⌈The values J1939DCM\_GREATER\_THAN,

J1939DCM\_GREATER\_OR\_EQUAL, J1939DCM\_LESS\_OR\_EQUAL and

**[SWS\_J1939DCM\_00168]** ⌈ The J1939DcmModeRule shall evaluate all referenced J1939DcmModeConditions and/or nested J1939DcmModeRules either by a logical AND in case J1939DcmLogicalOperator is set to J1939DCM\_AND or by a logical OR in case the J1939DcmLogicalOperator is set to J1939DCM\_OR. In case only a single

**[SWS\_J1939Dcm\_CONSTR\_06201]** ⌈J1939DcmModeCondition shall have either a

<span id="page-20-0"></span>when it assumes J1939RM\_STATE\_OFFLINE.

**7.5 Mode dependent request execution**

enables the J1939Dcm to formalize environmental checks.

J1939DcmBswModeRef or a J1939DcmSwcModeRef or a J1939DcmSwcSRDataElementRef as external reference. ⌋()

J1939DCM\_EQUALS\_NOT. ⌋()

J1939DcmExternalSRDataElementClass):

J1939DCM\_GREATER\_OR\_EQUAL

J1939DCM\_LESS\_OR\_EQUAL. ⌋()

**[SWS\_J1939DCM\_00169]**⌈The J1939DcmSwcModeRef and

J1939DcmModeCondition or J1939DcmModeRule is referenced the

21 of 114 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager

Note: The current mode of the referenced ModeDeclarationGroupPrototypes could be read by either the API SchM\_Mode (in case of J1939DcmBswModeRef) or by the

referenced within a J1939DcmModeRule they shall be evaluated in order of the index

**[SWS\_J1939DCM\_00171]** ⌈ In case multiple J1939DcmModeConditions are

**[SWS\_J1939DCM\_00172]** ⌈ The J1939Dcm shall create for commonly used

ModeDeclarationGroupPrototype. The name pattern of this port prototype shall be

ModeDeclarationGroupPrototype short name is unique. Otherwise, the name pattern is implementation specific, except the required prefix "J1939DcmModeUser\_". ⌋()

Note: ModeDeclarationGroupPrototypes are not necessarily unique, wherefore the

Many diagnostic messages report DTC information from Diagnostic Event Manger.

**[SWS\_J1939Dcm\_00133]**⌈ The J1939Dcm shall ensure that access to the DEM is

**[\[SWS\\_J1939Dcm\\_00007\]](#page-18-3)**) for all diagnostic messages apart from DM01, DM03, DM11, and DM35. Thus, the implementation must take care that DM01, DM03, DM11, and DM35 execution does not start while the global buffer is locked, and vice

<span id="page-21-0"></span>exception is required to avoid name clashes in the J1939Dcm Service-SWC.

Most of these messages are structured identically, wherefore the same API

strictly serialized, i.e. that only one DEM sequence is executed in parallel.⌋()

Note: This is implicitly achieved by locking the global buffer (see

**DTCStatusFilter**

DEM\_J1939DTC\_

DEM\_J1939DTC\_ PREVIOUSLY\_ACTIVE

PERMANENT

attributes of the EcucReferenceValues for J1939DcmArgumentRef. ⌋()

ModeDeclarationGroupPrototype of each J1939DcmSwcModeRef of J1939DcmModeConditions a required mode switch port referencing this

J1939DcmModeUser\_<ModeDeclarationGroupPrototype>" in case the

API Rte\_Mode (in case of J1939DcmSwcModeRef).

**7.6 J1939Dcm – DEM interaction**

sequences are used.

7.6.1 **DTC status**

**Diagnostic message**

DM01 Active Diagnostic

Codes

DM23 Previously Active

Previously Active Diagnostic Trouble

Emission Related

DM12 Emissions Related Active

Emission Related Faults

DM28 Permanent DTCs DEM\_J1939DTC\_

<span id="page-21-1"></span>versa.

DM02

DM06

22 of 114 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager

Pending DTCs DEM\_J1939DTC\_PENDING DEM\_DTC\_KIND\_EMISSION

DTCs DEM\_J1939DTC\_ACTIVE DEM\_DTC\_KIND\_EMISSION

**Parameter DTCKind DTCOrigin**

\_ REL\_DTCS

\_ REL\_DTCS

\_ REL\_DTCS

\_ REL\_DTCS

DEM\_DTC\_KIND\_EMISSION

DEM\_DTC\_KIND\_EMISSION

PRIMARY\_MEMORY

DEM\_DTC\_ORIGIN\_ PRIMARY\_MEMORY

DEM\_DTC\_ORIGIN\_ PRIMARY\_MEMORY

DEM\_DTC\_ORIGIN\_ PRIMARY\_MEMORY

DEM\_DTC\_ORIGIN\_ PRIMARY\_MEMORY

DEM\_DTC\_ORIGIN\_ PRIMARY\_MEMORY

Trouble Codes DEM\_J1939DTC\_ACTIVE DEM\_DTC\_KIND\_ALL\_DTCS DEM\_DTC\_ORIGIN\_

PREVIOUSLY\_ACTIVE DEM\_DTC\_KIND\_ALL\_DTCS

LY\_ACTIVE DEM\_DTC\_KIND\_ALL\_DTCS DEM\_DTC\_ORIGIN\_

DM35 Immediate Fault Status DEM\_J1939DTC\_CURRENT

<span id="page-22-0"></span>**Table 2: Filter criteria for diagnostic messages**

message layout according to SAE J1939-73.

DTCs DEM\_J1939DTC\_ACTIVE DEM\_DTC\_KIND\_ALL\_DTCS

**[SWS\_J1939Dcm\_00010]**⌈ On start of DTC status sequence, the J1939 Diagnostic Communication Manager shall call the Dem\_J1939DcmSetDTCFilter with the parameters 'DTCStatusFilter' and 'DTCKind' defined by the DMx message that triggered the sequence, as well as the assigned 'DemClient' of the requested

**[SWS\_J1939Dcm\_00011]**⌈In case the Dem\_J1939DcmSetRatioFilter, Dem\_J1939DcmSetDTCFilter or Dem\_J1939DcmSetFreezeFrameFilter returns E\_OK, the values in parameter 'LampStatus' shall be encoded into the response

The high byte is the Byte 1 in the response message. The low byte is the Byte 2 of

Note: The bit-structure of parameter 'LampStatus' is already structured according SAE J1939-73 by DEM module, wherefore no rearrangement is required by

**[SWS\_J1939Dcm\_00012]**⌈ In case the Dem\_J1939DcmSetRatioFilter, Dem\_J1939DcmSetDTCFilter or Dem\_J1939DcmSetFreezeFrameFilter returns E\_NOT\_OK, the J1939 Diagnostic Communication Manager shall call J1939Rm\_SendAck with parameters 'ackCode' set to J1939RM\_ACK\_NEGATIVE to send a negative acknowledgement (NACK) (considering

The J1939 Diagnostic Communication Manager shall continue the sequence by subsequent calling the Dem\_J1939DcmGetNextFilteredDTC, till the returned value is

**[SWS\_J1939Dcm\_00014]**⌈ If the returned value is DEM\_FILTERED\_OK, the parameter 'J1939DTC' and 'OccurenceCounter' shall be copied to the response

The calls may be distributed over several calls of J1939Dcm\_MainFunction.

message defined by the DMx message that triggered the sequence.⌋()

SLY\_ACTIVE DEM\_DTC\_KIND\_ALL\_DTCS

DEM\_J1939DTC\_PREVIOU

DM53 Active Service Only

the response message.

**[\[SWS\\_J1939Dcm\\_00113\]](#page-18-2)**).⌋()

'DEM\_NO\_SUCH\_ELEMENT'.

node.⌋()

⌋()

J1939Dcm.

DM54 Previously Active Service Only DTCs

23 of 114 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager

Manager for SAE J1939 AUTOSAR CP R22-11

PRIMARY\_MEMORY

Origin definition from J1939DcmServiceOnl yDTCsMemoryDestin

Origin definition from J1939DcmServiceOnl yDTCsMemoryDestin

ationRef

ationRef

**[SWS\_J1939Dcm\_00015]**⌈ The J1939 Diagnostic Communication Manager shall continue the sequence by subsequent calling the Dem\_J1939DcmGetNextFilteredDTC, except the maximum sequence counter threshold per MainFunction is reached (see *J1939DcmMaxDTCsPerMainFunction*) or the returned value is 'DEM\_PENDING'. In this case, the execution is postponed to

**[SWS\_J1939Dcm\_00016]**⌈If the returned value is 'DEM\_NO\_SUCH\_ELEMENT' the J1939 Diagnostic Communication Manager shall call PduR\_J1939DcmTransmit with the PduId of the requested message and set the destination address (via MetaData) according to the source address of the request, or to 0xFF when the destination of

the request was 0xFF, or to 0xFF (broadcast) for spontaneous DM1 messages.⌋()

Note: In case the same DTC needs to be reported from different nodes, each node

**[SWS\_J1939Dcm\_00017]**⌈ On start of FreezeFrame sequence, the J1939 Diagnostic Communication Manager shall call the Dem\_J1939DcmSetFreezeFrameFilter with the parameters 'FreezeFrameKind' defined by the DMx message that triggered the sequence, as well as the assigned

**[SWS\_J1939Dcm\_00018]**⌈ In case the Dem\_J1939DcmSetRatioFilter, Dem\_J1939DcmSetDTCFilter or Dem\_J1939DcmSetFreezeFrameFilter returns E\_NOT\_OK, the J1939 Diagnostic Communication Manager shall call J1939Rm\_SendAck with parameters 'ackCode' set to J1939RM\_ACK\_NEGATIVE to send a negative acknowledgement (NACK) (considering

**7.6.2.1 'FreezeFrameKind' is set to 'DEM\_J1939DCM\_FREEZEFRAME' or** 

**'DEM\_J1939DCM\_EXPANDED\_FREEZEFRAME'**

This FreezeFrameKind is used by DM04 and DM25

the next J1939Dcm\_MainFunction call. ⌋()

<span id="page-23-0"></span>would require its own EventId.

'DemClient' of the requested 'node'.⌋()

**[\[SWS\\_J1939Dcm\\_00113\]](#page-18-2)**).⌋()

'DEM\_NO\_SUCH\_ELEMENT'.

7.6.2 **FreezeFrame**

24 of 114 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager

The calls may spread over several calls of J1939Dcm\_MainFunction. ⌋()

**[SWS\_J1939Dcm\_00201]**⌈ In case the Dem\_J1939DcmSetRatioFilter, Dem\_J1939DcmSetDTCFilter or Dem\_J1939DcmSetFreezeFrameFilter returns E\_OK and the 'FreezeFrameKind' is set to 'DEM\_J1939DCM\_FREEZEFRAME' or 'DEM\_J1939DCM\_EXPANDED\_FREEZEFRAME', the J1939 Diagnostic Communication Manager shall continue the sequence by subsequent calling the Dem\_J1939DcmGetNextFreezeFrame, till the returned value is

**[SWS\_J1939Dcm\_00020]**⌈ If the returned value is DEM\_FILTERED\_OK and the 'FreezeFrameKind' is set to 'DEM\_J1939DCM\_FREEZEFRAME' or 'DEM\_J1939DCM\_EXPANDED\_FREEZEFRAME', the parameter 'BufSize', 'DestBuffer, 'J1939DTC' and 'OccurenceCounter' shall be encoded into the response

**[SWS\_J1939Dcm\_00021]**⌈The J1939 Diagnostic Communication Manager shall continue the sequence by subsequent calling the Dem\_J1939DcmGetNextFreezeFrame, except the maximum sequence counter threshold per MainFunction is reached (see *J1939DcmMaxFreezeFramesPerMainFunction*) or the returned value is

**[SWS\_J1939Dcm\_00022]**⌈If the returned value is 'DEM\_NO\_SUCH\_ELEMENT' and the 'FreezeFrameKind' is set to 'DEM\_J1939DCM\_FREEZEFRAME' or 'DEM\_J1939DCM\_EXPANDED\_FREEZEFRAME' the J1939 Diagnostic Communication Manager shall trigger PduR\_J1939DcmTransmit with the PduId of the requested message and set the destination address (via MetaData) according to the source address of the request, or to 0xFF when the destination of the request

**'DEM\_J1939DCM\_SPNS\_IN\_EXPANDED\_FREEZEFRAME'**

The calls may spread over several calls of J1939Dcm\_MainFunction.⌋()

**[SWS\_J1939Dcm\_00202]**⌈In case the Dem\_J1939DcmSetRatioFilter, Dem\_J1939DcmSetDTCFilter or Dem\_J1939DcmSetFreezeFrameFilter returns E\_OK and the 'FreezeFrameKind' is set to 'DEM\_J1939DCM\_SPNS\_IN\_EXPANDED\_FREEZEFRAME', the J1939 Diagnostic Communication Manager shall continue the sequence by subsequent calling the Dem\_J1939DcmGetNextSPNInFreezeFrame, till the returned value is

message layout according to SAE J1939-73.⌋()

'DEM\_PENDING'.⌋()

was 0xFF.⌋()

**7.6.2.2 'FreezeFrameKind' is set to** 

This FreezeFrameKind is used by DM24

Frame' in 'SPN support type' shall be set to 0.⌋()

'DEM\_NO\_SUCH\_ELEMENT'.

25 of 114 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager

<span id="page-24-0"></span>**[SWS\_J1939Dcm\_00094]**⌈If the returned value is DEM\_FILTERED\_OK and the 'FreezeFrameKind' is set to 'DEM\_J1939DCM\_SPNS\_IN\_EXPANDED\_FREEZEFRAME', the parameter 'SPNSupported' and 'SPNDataLength' shall be encoded into the response message layout according to SAE J1939-73 and the bit 1 'Supported in Expanded Freeze

**[SWS\_J1939Dcm\_00095]**⌈In addition to **[\[SWS\\_J1939Dcm\\_00094\]](#page-24-0)** the bit 2 'Supported in Data Stream' in 'SPN support type' shall be set to 0 in case the SPN is also contained in the list of configuration parameters J1939DcmSPNsInDataStream.

**[SWS\_J1939Dcm\_00096]**⌈If the returned value is 'DEM\_NO\_SUCH\_ELEMENT' and the 'FreezeFrameKind' is set to 'DEM\_J1939DCM\_SPNS\_IN\_EXPANDED\_FREEZEFRAME' the J1939 Diagnostic Communication Manager shall add to the response message all SPNs which are only supported in J1939DcmSPNsInDataStream and not in the ExpandedFreezFrame

The bit 2 'Supported in Data Stream' in 'SPN support type' shall be set to 0 and the

Afterwards PduR\_J1939DcmTransmit shall be triggered with the PduId of the requested message and set the destination address (via MetaData) according to the source address of the request, or to 0xFF when the destination of the request was

**[SWS\_J1939Dcm\_00165]**⌈ If the returned value is DEM\_BUFFER\_TOO\_SMALL, the J1939Dcm shall report this error to the Default Error Tracer with the error code J1939DCM\_E\_BUFFER\_TOO\_SMALL, and shall call J1939Rm\_SendAck with parameters 'ackCode' set to J1939RM\_ACK\_NEGATIVE to send a negative

**[SWS\_J1939Dcm\_00023]**⌈ On start of Ratio sequence, the J1939 Diagnostic Communication Manager shall call the Dem\_J1939DcmSetRatioFilter with the

**[SWS\_J1939Dcm\_00024]**⌈ In case the Dem\_J1939DcmSetRatioFilter, Dem\_J1939DcmSetDTCFilter or Dem\_J1939DcmSetFreezeFrameFilter returns E\_OK, the values in parameter 'Ignition\_Cycle\_Counter' and 'OBD\_Monitoring\_Conditions\_Encountered' shall be encoded into the response

**[SWS\_J1939Dcm\_00025]**⌈ In case the Dem\_J1939DcmSetRatioFilter, Dem\_J1939DcmSetDTCFilter or Dem\_J1939DcmSetFreezeFrameFilter returns E\_NOT\_OK, the J1939 Diagnostic Communication Manager shall call J1939Rm\_SendAck with parameters 'ackCode' set to J1939RM\_ACK\_NEGATIVE to send a negative acknowledgement (NACK) (considering

<span id="page-25-0"></span>acknowledgement (NACK) (considering **[\[SWS\\_J1939Dcm\\_00113\]](#page-18-2)**). ⌋()

⌋()

0xFF.⌋()

7.6.3 **Ratio**

(returned by **[\[SWS\\_J1939Dcm\\_00094\]](#page-24-0)**).

assigned 'DemClient' of the requested 'node'.⌋()

message layout according to SAE J1939-73.⌋()

**[\[SWS\\_J1939Dcm\\_00113\]](#page-18-2)**).⌋()

'SPN Data Length' shall be set to 0x00.

26 of 114 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager

**[SWS\_J1939Dcm\_00203]**⌈ The J1939 Diagnostic Communication Manager shall continue the sequence by subsequent calling the Dem\_J1939DcmGetNextFilteredRatio, till the returned value is

**[SWS\_J1939Dcm\_00027]**⌈ If the returned value is DEM\_FILTERED\_OK, the parameter 'SPN', 'Numerator' and 'Denumerator' shall be copied to the response

**[SWS\_J1939Dcm\_00028]**⌈ The J1939 Diagnostic Communication Manager shall continue the sequence by subsequent calling the Dem\_J1939DcmGetNextFilteredRatio, except the maximum sequence counter threshold per MainFunction is reached (see *J1939DcmMaxRatiosPerMainFunction*)

**[SWS\_J1939Dcm\_00029]**⌈ If the returned value is 'DEM\_NO\_SUCH\_ELEMENT' the J1939 Diagnostic Communication Manager shall call PduR\_J1939DcmTransmit with the PduId of the requested message and set the destination address (via MetaData) according to the source address of the request, or to 0xFF when the destination of

J1939 has the concept of 'Service only DTCs'. These DTCs are considered to be stored in any of the user defined fault memories of the Dem (Dem\_DTCOriginType with DEM\_DTC\_ORIGIN\_USERDEFINED\_MEMORY\_<Name>). All other DTCs are considered to be stored in the primary fault memory (Dem\_DTCOriginType with

**[SWS\_J1939Dcm\_00177]**⌈ While processing DM53, DM54 or DM55, the SAEJ1939Dcm shall call the Dem APIs Dem\_J1939DcmClearDTC and J1939DcmSetDTCFilter with the Dem\_DTCOriginType corresponding to the DemUserDefinedMemory referenced by

**[SWS\_J1939Dcm\_CONSTR\_06203]**⌈ The J1939DcmServiceOnlyDTCsMemoryDestinationRef shall reference an event memory

assigned to the DemEventMemorySet of the current J1939DcmDemClientRef.⌋()

J1939DcmServiceOnlyDTCsMemoryDestinationRef.⌋(RS\_Diag\_04112)

The calls may spread over several calls of J1939Dcm\_MainFunction.⌋()

message defined by the DMx message that triggered the sequence. ⌋()

'DEM\_NO\_SUCH\_ELEMENT'.

or the returned value is 'DEM\_PENDING'.⌋()

DEM\_DTC\_ORIGIN\_PRIMARY\_MEMORY).

J1939 Dcm/Dem interaction in the J1939Dcm:

<span id="page-26-0"></span>the request was 0xFF.⌋()

7.6.4 **Service Only DTCs**

27 of 114 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager

<span id="page-27-1"></span><span id="page-27-0"></span>**7.7 Diagnostic messages**

7.7.1 **Diagnostic message 1 (DM01)**

summarized lamp status of this ECU.

**[\[SWS\\_J1939Dcm\\_00031\]](#page-27-5)**.⌋()

[2.](#page-22-0)⌋()

The DM01 is used to broadcast periodically and on change the active DTCs and the

**[SWS\_J1939Dcm\_00030]**⌈ On reception of request for DM01 (call of J1939Dcm\_RequestIndication with parameter requestedPgn set according [Table](#page-16-1)  column "PGN (Hexadecimal)") the J1939 Diagnostic Communication Manager shall lock the dedicated DM01 buffer and use the common sequence of chapter [7.6.1](#page-21-1) ['DTC status'](#page-21-1) with the parameters 'DTCStatusFilter' and 'DTCKind' according to [Table](#page-22-0) 

<span id="page-27-5"></span>**[SWS\_J1939Dcm\_00031]**⌈ The J1939 Diagnostic Communication Manager shall lock the dedicated DM01 buffer, collect all active DTCs and the lamp status in this buffer according to SAEJ1939-73 [\[17\],](#page-9-3) and transmit the DM01 message with a period of 1s as defined by **[\[SWS\\_J1939Dcm\\_00033\]](#page-27-2)**, **[\[SWS\\_J1939Dcm\\_00032\]](#page-27-3)**,

<span id="page-27-4"></span>**[SWS\_J1939Dcm\_00114]**⌈The J1939Dcm shall provide a buffer in size of *J1939DcmDM01BufferSize* for the parallel DM01 processing to support

<span id="page-27-3"></span>**[SWS\_J1939Dcm\_00032]**⌈ When DEM calls [J1939Dcm\\_DemTriggerOnDTCStatus,](#page-58-1) the DM01 message shall be transmitted (additionally to the regular periodic transmission) for the corresponding 'node' of the reported 'DemClient' for all configured channels, except J1939Dcm\_DemTriggerOnDTCStatus for the same DTC is triggered more than once per second. The separate DM01 buffer shall be used. ⌋()

<span id="page-27-2"></span>**[SWS\_J1939Dcm\_00033]**⌈ The DM01 shall use for all configured DM1 messages (J1939DcmDmxSupport == J1939DCM\_DM01\_SUPPORT) on all nodes (J1939DcmNode) and on all channels

common sequence of chapter [7.6.1](#page-21-1) ['DTC status'](#page-21-1) with the parameters

Note: The periodic DM1 messages is broadcasted on all configured networks for all configured nodes. Example: Node\_A will transmit periodically DTC\_A and DTC\_B on

**7.7.1.1 Periodic collection and transmission of DM01 message**

**[\[SWS\\_J1939Dcm\\_00114\]](#page-27-4)** and **[\[SWS\\_J1939Dcm\\_00034\]](#page-28-2)**.⌋()

Note: The exception prevents a too high busload.

(J1939DcmDiagnosticMessageSupportChannelRef) the

'DTCStatusFilter' and 'DTCKind' according to [Table 2.](#page-22-0)⌋()

28 of 114 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager

channel\_1 and channel\_2, but node\_B will only transmit DTC\_C on channel\_2.

The requested DM1 message is only transmitted on the requested channel for the

<span id="page-28-2"></span>**[SWS\_J1939Dcm\_00034]**⌈The return values 'J1939DTC' and 'OccurenceCounter'

To enable the ECU to use BAM for anything else than cyclic DM01 transmission, the maximum number of DTCs shall be restricted. 20 DTCs require about 2/3 of the

**[SWS\_J1939Dcm\_00035]**⌈ On reception of request for DM02 (call of J1939Dcm\_RequestIndication with parameter requestedPgn set according [Table](#page-16-1)  column "PGN (Hexadecimal)") the J1939 Diagnostic Communication Manager shall use the common sequence of chapter [7.6.1](#page-21-1) ['DTC status'](#page-21-1) with the parameters

**[SWS\_J1939Dcm\_00036]**⌈ The return values 'J1939DTC' and 'OccurenceCounter'

**[SWS\_J1939Dcm\_00037]**⌈ On reception of request for DM03 (call of J1939Dcm\_RequestIndication with parameter requestedPgn set according [Table](#page-16-1)  column "PGN (Hexadecimal)") the J1939 Diagnostic Communication Manager shall trigger Dem\_J1939DcmClearDTC with parameter DTCTypeFilter set to

**[SWS\_J1939Dcm\_00116]**⌈ After transmission of configured DTCs in parameter J1939DcmDM01MaxDTCs [**[ECUC\\_J1939Dcm\\_00050](#page-75-0) :** ] the transmission shall be

<span id="page-28-0"></span>Note: The transmit request to PduR is covered by the common sequence

shall be encoded into the DM01 layout according to SAE J1939-73.⌋()

requested node.

stopped.⌋()

available bandwidth of BAM.

7.7.2 **Diagnostic message 2 (DM02)**

7.7.3 **Diagnostic message 3 (DM03)**

The DM03 message clears previously active DTCs

DEM\_J1939DTC\_CLEAR\_PREVIOUSLY\_ACTIVE.⌋()

The DM02 message reports previously active DTCs.

'DTCStatusFilter' and 'DTCKind' according to table [Table 2](#page-22-0)⌋()

<span id="page-28-1"></span>shall be encoded into the DM02 layout according to SAE J1939-73.⌋()

29 of 114 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager

**[SWS\_J1939Dcm\_00038]**⌈ If the return value of the function Dem\_J1939DcmClearDTC is DEM\_PENDING, the J1939 Diagnostic Communication Manager shall retrigger Dem\_J1939DcmClearDTC (with parameter DTCTypeFilter

set to DEM\_J1939DTC\_CLEAR\_PREVIOUSLY\_ACTIVE) in the next call of

**[SWS\_J1939Dcm\_00039]**⌈ If the return value of the function Dem\_J1939DcmClearDTC is E\_OK, the J1939 Diagnostic Communication Manager shall send a positive acknowledgement (PACK) by J1939Rm\_SendAck with

**[SWS\_J1939Dcm\_00040]**⌈ If return value Std\_ReturnType is other than E\_OK or DEM\_PENDING, the J1939 Diagnostic Communication Manager shall send a negative acknowledgement (NACK) by J1939Rm\_SendAck with parameters

Note: In case the destination address of the request was broadcast (0xFF), no acknowledgement shall be send according to SAE J1939-73 (refer

**[SWS\_J1939Dcm\_00041]**⌈ On reception of request for DM04 (call of J1939Dcm\_RequestIndication with parameter requestedPgn set according [Table](#page-16-1)  column "PGN (Hexadecimal)") the J1939 Diagnostic Communication Manager shall use the common sequence of chapter ["7.6.2](#page-23-0) [FreezeFrame"](#page-23-0) with the parameters

**[SWS\_J1939Dcm\_00042]**⌈ On reception of request for DM05 (call of J1939Dcm\_RequestIndication with parameter requestedPgn set according [Table](#page-16-1)  column "PGN (Hexadecimal)") the J1939 Diagnostic Communication Manager shall call Dem\_J1939DcmReadDiagnosticReadiness1 with the assigned 'DemClient' of the

parameters 'ackCode' set to J1939RM\_ACK\_POSITIVE.⌋()

'ackCode' set to J1939RM\_ACK\_NEGATIVE.⌋()

7.7.4 **Diagnostic message 4 (DM04)**

<span id="page-29-1"></span>7.7.5 **Diagnostic message 5 (DM05)**

The DM05 message reports the diagnostic readiness.

requested 'node' latest on next J1939Dcm\_MainFunction.⌋()

The DM04 message reports the stored FreezeFrame(s).

'FreezeFrameKind' set to 'DEM\_J1939DCM\_FREEZEFRAME'.⌋()

J1939Dcm\_MainFunction.⌋()

<span id="page-29-0"></span>**[\[SWS\\_J1939Dcm\\_00113\]](#page-18-2)**).

30 of 114 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager

**[SWS\_J1939Dcm\_00043]**⌈ If the return value of Dem\_J1939DcmReadDiagnosticReadiness1 is E\_OK, the return parameter

'DataValue' shall be encoded into the DM05 layout according to SAE J1939-73.

Afterwards PduR\_J1939DcmTransmit with the PduId of the requested message shall be called with the destination address (via MetaData) set according to the source address of the request, or to 0xFF when the destination of the request was 0xFF.⌋()

**[SWS\_J1939Dcm\_00045]**⌈ If the return value of Dem\_J1939DcmReadDiagnosticReadiness1 is unequal E\_OK, the J1939 Diagnostic Communication Manager shall call J1939Rm\_SendAck with parameters 'ackCode' set to J1939RM\_ACK\_NEGATIVE to send a negative acknowledgement (NACK)

**[SWS\_J1939Dcm\_00046]**⌈ On reception of request for DM06 (call of J1939Dcm\_RequestIndication with parameter requestedPgn set according [Table](#page-16-1)  column "PGN (Hexadecimal)") the J1939 Diagnostic Communication Manager shall use the common sequence of chapter [7.6.1](#page-21-1) ['DTC status'](#page-21-1) with the parameters

**[SWS\_J1939Dcm\_00047]**⌈ The return values 'J1939DTC' and 'OccurenceCounter'

The DM11 message should at least clear all applicable diagnostic data pertaining to

**[SWS\_J1939Dcm\_00048]**⌈ On reception of request for DM11 (call of J1939Dcm\_RequestIndication with parameter requestedPgn set according [Table 1](#page-16-1) column "PGN (Hexadecimal)") the J1939 Diagnostic Communication Manager shall trigger Dem\_J1939DcmClearDTC with parameter DTCTypeFilter set to

**[SWS\_J1939Dcm\_00049]**⌈ If return value of the function Dem\_J1939DcmClearDTC is DEM\_PENDING, the J1939 Diagnostic Communication Manager shall retrigger Dem\_J1939DcmClearDTC (with parameter DTCTypeFilter set to 'DEM\_J1939DTC\_CLEAR\_ACTIVE') in the next call of

(considering **[\[SWS\\_J1939Dcm\\_00113\]](#page-18-2)**).⌋()

<span id="page-30-0"></span>7.7.6 **Diagnostic message 6 (DM06)**

7.7.7 **Diagnostic message 11 (DM11)**

The DM06 message reports OBD-relevant pending DTCs.

'DTCStatusFilter' and 'DTCKind' according to [Table 2.](#page-22-0)⌋()

<span id="page-30-1"></span>shall be encoded into the DM06 layout according to SAE J1939-73.⌋()

active DTCs (further affected diagnostic data refer SAE J1939-73).

'DEM\_J1939DTC\_CLEAR\_ACTIVE'.⌋(RS\_Diag\_04112)

J1939Dcm\_MainFunction.⌋(RS\_Diag\_04112)

31 of 114 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager

**[SWS\_J1939Dcm\_00050]**⌈ If the return value of the function Dem\_J1939DcmClearDTC is E\_OK, the J1939 Diagnostic Communication Manager shall send a positive acknowledgement (PACK) by J1939Rm\_SendAck with

**[SWS\_J1939Dcm\_00051]**⌈If return value of the function Dem\_J1939DcmClearDTC is other than E\_OK, the J1939 Diagnostic Communication Manager shall send a negative acknowledgement (NACK) by J1939Rm\_SendAck with parameters

Note: In case the destination address of the request was broadcast (0xFF), no acknowledgement shall be sent according to SAE J1939-73 (refer

**[SWS\_J1939Dcm\_00052]**⌈ On reception of request for DM12 (call of J1939Dcm\_RequestIndication with parameter requestedPgn set according [Table](#page-16-1)  column "PGN (Hexadecimal)") the J1939 Diagnostic Communication Manager shall use the common sequence of chapter [7.6.1](#page-21-1) ['DTC status'](#page-21-1) with the parameters

**[SWS\_J1939Dcm\_00053]**⌈ The return values 'J1939DTC' and 'OccurenceCounter'

The DM13 message stops and starts the broadcast of messages to certain networks.

parameters 'ackCode' set to J1939RM\_ACK\_POSITIVE.⌋()

'ackCode' set to J1939RM\_ACK\_NEGATIVE.⌋()

7.7.8 **Diagnostic message 12 (DM12)**

7.7.9 **Diagnostic message 13 (DM13)**

7. Other, Manufacture Specified Port

3. J1939 Network #1, Primary vehicle network

1. J1587 2. J1922

5. ISO 9141 6. J1850

4. J1939 Network #2

8. SAE J1939 Network #3 9. Proprietary Network #1 10. Proprietary Network #2 11. J1939 Network #4

The DM12 message reports OBD-relevant active DTCs.

'DTCStatusFilter' and 'DTCKind' according to [Table 2.](#page-22-0)⌋()

<span id="page-31-1"></span>shall be encoded into the DM12 layout according to SAE J1939-73.⌋()

The following networks are available: (see also J1939DcmBusType)

<span id="page-31-0"></span>**[\[SWS\\_J1939Dcm\\_00113\]](#page-18-2)**).

32 of 114 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager

**[SWS\_J1939Dcm\_00129]**⌈The J1939Dcm shall maintain the *broadcast status information* of the DM13 command message. The initial value of the *broadcast status* 

<span id="page-32-4"></span>**[SWS\_J1939Dcm\_00054]**⌈ On reception of DM13 command message via call of J1939Dcm\_RxIndication with parameter RxPduId set to the configured J1939DcmRxPduId and the hold signal set to 'not available', the J1939 Diagnostic Communication Manager shall start timeout supervision and call BswM\_J1939DcmBroadcastStatus with the updated *broadcast status information*; see also **[\[SWS\\_J1939Dcm\\_00055\]](#page-32-0)**, **[\[SWS\\_J1939Dcm\\_00056\]](#page-32-1)**,

<span id="page-32-0"></span>**[SWS\_J1939Dcm\_00055]**⌈ For network "Current Data Link", the corresponding ComMChannelId of received DM13 command message determines the network bit

**[SWS\_J1939Dcm\_00092]**⌈ For other bus types in the DM13 command message, if there is an adequate J1939DcmBusType the corresponding referenced ComMChannelId of J1939DcmComMChannelRef shall represent the network bit in

<span id="page-32-1"></span>**[SWS\_J1939Dcm\_00056]**⌈ A 'Stop Broadcast' shall result in a '0' in the bit

associated with the network in the *broadcast status information* provided to BswM.⌋()

<span id="page-32-2"></span>**[SWS\_J1939Dcm\_00057]**⌈ A 'Start Broadcast' shall result in a '1' in the bit

associated with the network in the *broadcast status information* provided to BswM.⌋()

<span id="page-32-3"></span>**[SWS\_J1939Dcm\_00058]**⌈A 'Don't Care/take no action (leave as is)' in the bit

associated with the network in the *broadcast status information* shall not update the

**[SWS\_J1939Dcm\_00134]**⌈On reception of DM13 command message via call of J1939Dcm\_RxIndication with parameter RxPduId set to the configured J1939DcmRxPduId and the hold signal set to 'all devices' or to 'devices whose broadcast state has been modified', the J1939 Diagnostic Communication Manager shall restart timeout

the NetworkMask reported to BswM. Otherwise the request is ignored.⌋()

J1939Dcm internal broadcast status information.⌋()

'devices whose broadcast state has been modified'.

*information* is the normal broadcasting mode for all networks.⌋()

**[\[SWS\\_J1939Dcm\\_00057\]](#page-32-2)**, and **[\[SWS\\_J1939Dcm\\_00058\]](#page-32-3)**.⌋()

reported to BswM.⌋()

supervision.⌋()

33 of 114 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager

Note: Timeout supervision is only started when the node has been addressed as described by **[\[SWS\\_J1939Dcm\\_00054\]](#page-32-4)**. When the node was not addressed by a DM13 message without hold signal, it will therefore not be affected by the hold signal

**[SWS\_J1939Dcm\_00135]** ⌈When timeout occurs after 6 seconds without another DM13 message, all buses shall be set back to broadcast mode by calling BswM\_J1939DcmBroadcastStatus with a *broadcast status information* where all

Note: It's up to the application to use the broadcast state reported to BswM in order to avoid setting diagnostic trouble codes because some signals where not received in

**[SWS\_J1939Dcm\_00059]**⌈ On reception of request for DM19 (call of J1939Dcm\_RequestIndication with parameter requestedPgn set according [Table](#page-16-1)  column "PGN (Hexadecimal)") the J1939 Diagnostic Communication Manager shall trigger the operation GetCalibrationVerificationNumber of port prototype

J1939Dcm\_CalibrationInformation to collect the CVN (see also chapter [8.7.3.1\)](#page-68-2).⌋()

**[SWS\_J1939Dcm\_00060]**⌈ If the returned value is E\_NOT\_READY, the J1939 Diagnostic Communication Manager shall send the acknowledgement by J1939Rm\_SendAck with parameters 'ackCode' set to J1939RM\_ACK\_CANNOT\_RESPOND (considering **[\[SWS\\_J1939Dcm\\_00113\]](#page-18-2)**).⌋()

**[SWS\_J1939Dcm\_00210]**⌈If the returned value is E\_NOT\_OK, the J1939 Diagnostic Communication Manager shall ignore the return parameters and report 'CalibrationVerificationNumber' with zeros (0x00) and 'CalibrationID' with high values

Afterwards PduR\_J1939DcmTransmit with the PduId of the requested message shall be triggered and set the destination address (via MetaData) according to the source address of the request, or to 0xFF when the destination of the request was

Note: Some regulations require that the last computed value be stored and reported while a current cycle calculation is underway. For this case, the application needs to

**[SWS\_J1939Dcm\_00061]**⌈ If the returned value is E\_NEXT, the J1939 Diagnostic Communication Manager shall encode the return parameter 'CalibrationVerificationNumber' and 'CalibrationID' into the DM19 layout according to SAE J1939-73. Afterwards the operation GetCalibrationVerificationNumber of port prototype J1939Dcm\_CalibrationInformation shall be re-triggered to collect the next

buses are set to '1'.⌋()

7.7.10 **Diagnostic message 19 (DM19)**

(i.e. 0xFF) according to SAE J1939-73.

store the last calculated CVN(s).

part of the CVN.⌋()

The DM19 message reports the Calibration Verification Number.

<span id="page-33-0"></span>time.

0xFF.⌋()

34 of 114 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager

**[SWS\_J1939Dcm\_00062]**⌈If the returned value is E\_OK, the J1939 Diagnostic Communication Manager shall encode the return parameter 'CalibrationVerificationNumber' and 'CalibrationID' into the DM19 layout according to

Afterwards PduR\_J1939DcmTransmit with the PduId of the requested message shall be triggered and set the destination address (via MetaData) according to the source address of the request, or to 0xFF when the destination of the request was 0xFF.⌋()

**[SWS\_J1939Dcm\_00063]**⌈On reception of request for DM20 (call of J1939Dcm\_RequestIndication with parameter requestedPgn set according [Table](#page-16-1)  column "PGN (Hexadecimal)") the J1939 Diagnostic Communication Manager shall

**[SWS\_J1939Dcm\_00064]**⌈ On reception of request for DM21 (call of J1939Dcm\_RequestIndication with parameter requestedPgn set according [Table](#page-16-1)  column "PGN (Hexadecimal)") the J1939 Diagnostic Communication Manager shall call Dem\_J1939DcmReadDiagnosticReadiness2 with the assigned 'DemClient' of the

**[SWS\_J1939Dcm\_00065]**⌈If the return value of Dem\_J1939DcmReadDiagnosticReadiness2 is E\_OK, the return parameter

Afterwards PduR\_J1939DcmTransmit with the PduId of DM21 shall be triggered and the destination address shall be set (via MetaData) to the source address of the

**[SWS\_J1939Dcm\_00067]**⌈If the return value of Dem\_J1939DcmReadDiagnosticReadiness2 is unequal E\_OK, the J1939 Diagnostic Communication Manager shall call J1939Rm\_SendAck with parameters 'ackCode' set to J1939RM\_ACK\_NEGATIVE to send a negative acknowledgement (NACK)

'DataValue' shall be encoded into the DM21 layout according to SAE J1939-73.

The DM20 message reports the In-Use-Monitor Performance Ratio (IUMPR).

<span id="page-34-0"></span>7.7.11 **Diagnostic message 20 (DM20)**

<span id="page-34-1"></span>use the common sequence of chapter ["7.6.3](#page-25-0) [Ratio"](#page-25-0).⌋()

7.7.12 **Diagnostic message 21 (DM21)**

(considering **[\[SWS\\_J1939Dcm\\_00113\]](#page-18-2)**).⌋()

The DM21 message reports the diagnostic readiness.

requested 'node' latest on next J1939Dcm\_MainFunction cycle.⌋()

request, or to 0xFF when the destination of the request was 0xFF.⌋()

SAE J1939-73.

35 of 114 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager

<span id="page-35-0"></span>7.7.13 **Diagnostic message 23 (DM23)**

'DTCStatusFilter' and 'DTCKind' according to [Table 2.](#page-22-0)⌋()

7.7.14 **Diagnostic message 24 (DM24)**

7.7.15 **Diagnostic message 25 (DM25)**

<span id="page-35-3"></span>7.7.16 **Diagnostic message 26 (DM26)**

The DM26 message reports the diagnostic readiness.

The DM25 reports the data of the expanded Freeze Frame

The DM23 message reports OBD-relevant previously-active DTCs.

<span id="page-35-1"></span>shall be encoded into the DM23 layout according to SAE J1939-73.⌋()

The DM24 message reports supported SPNs of DM25 and DataStream.

<span id="page-35-2"></span>'DEM\_J1939DCM\_SPNS\_IN\_EXPANDED\_FREEZEFRAME'.⌋()

**[SWS\_J1939Dcm\_00068]**⌈ On reception of request for DM23 (call of J1939Dcm\_RequestIndication with parameter requestedPgn set according [Table](#page-16-1)  column "PGN (Hexadecimal)") the J1939 Diagnostic Communication Manager shall use the common sequence of chapter [7.6.1](#page-21-1) ['DTC status'](#page-21-1) with the parameters

**[SWS\_J1939Dcm\_00069]**⌈The return values 'J1939DTC' and 'OccurenceCounter'

**[SWS\_J1939Dcm\_00118]**⌈On reception of request for DM24 (call of J1939Dcm\_RequestIndication with parameter requestedPgn set according [Table](#page-16-1)  column "PGN (Hexadecimal)") the J1939 Diagnostic Communication Manager shall use the common sequence of chapter ["7.6.2](#page-23-0) [FreezeFrame"](#page-23-0) with the parameters 'FreezeFrameKind' set to

**[SWS\_J1939Dcm\_00117]**⌈On reception of request for DM25 (call of J1939Dcm\_RequestIndication with parameter requestedPgn set according [Table](#page-16-1)  column "PGN (Hexadecimal)") the J1939 Diagnostic Communication Manager shall use the common sequence of chapter ["7.6.2](#page-23-0) [FreezeFrame"](#page-23-0) with the parameters

'FreezeFrameKind' set to 'DEM\_J1939DCM\_EXPANDED\_FREEZEFRAME'.⌋()

36 of 114 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager

**[SWS\_J1939Dcm\_00070]**⌈ On reception of request for DM26 (call of J1939Dcm\_RequestIndication with parameter requestedPgn set according [Table](#page-16-1)  column "PGN (Hexadecimal)") the J1939 Diagnostic Communication Manager shall

call Dem\_J1939DcmReadDiagnosticReadiness3 with the assigned 'DemClient' of the

**[SWS\_J1939Dcm\_00071]**⌈If the return value of Dem\_J1939DcmReadDiagnosticReadiness3 is E\_OK, the return parameter

Afterwards PduR\_J1939DcmTransmit with the PduId of DM26 shall be triggered and the destination address (via MetaData) set according to the source address of the

**[SWS\_J1939Dcm\_00073]**⌈If the return value of Dem\_J1939DcmReadDiagnosticReadiness3 is unequal E\_OK, the J1939 Diagnostic Communication Manager shall call J1939Rm\_SendAck with parameters 'ackCode' set to J1939RM\_ACK\_NEGATIVE to send a negative acknowledgement (NACK)

**[SWS\_J1939Dcm\_00074]**⌈ On reception of request for DM28 (call of J1939Dcm\_RequestIndication with parameter requestedPgn set according [Table](#page-16-1)  column "PGN (Hexadecimal)") the J1939 Diagnostic Communication Manager shall use the common sequence of chapter [7.6.1](#page-21-1) ['DTC status'](#page-21-1) with the parameters

**[SWS\_J1939Dcm\_00075]**⌈The return values 'J1939DTC' and 'OccurenceCounter'

**[SWS\_J1939Dcm\_00076]**⌈On reception of request for DM29 (call of J1939Dcm\_RequestIndication with parameter requestedPgn set according [Table](#page-16-1)  column "PGN (Hexadecimal)") the J1939 Diagnostic Communication Manager shall call for each byte in the response message the Dem\_J1939DcmSetDTCFilter with

'DataValue' shall be encoded into the DM26 layout according to SAE J1939-73.

requested 'node' latest on next J1939Dcm\_MainFunction cycle.⌋()

request, or to 0xFF when the destination of the request was 0xFF.⌋()

<span id="page-36-0"></span>(considering **[\[SWS\\_J1939Dcm\\_00113\]](#page-18-2)**).⌋()

7.7.17 **Diagnostic message 28 (DM28)**

The DM28 message reports OBD-relevant permanent DTCs.

'DTCStatusFilter' and 'DTCKind' according to [Table 2.](#page-22-0)⌋()

7.7.18 **Diagnostic message 29 (DM29)**

**Byte-**

**position Count of:**

<span id="page-36-1"></span>shall be encoded into the DM28 layout according to SAE J1939-73.⌋()

The DM29 message reports the count of DTCs in each category.

the parameters 'DTCStatusFilter' and 'DTCKind' as defined by [Table 3.](#page-37-1)⌋()

37 of 114 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager

Byte 1 Pending DTCs DEM\_J1939DTC\_PENDING DEM\_DTC\_KIND\_EMISSION\_

**Dem\_J1939DcmSetDTCFilter parameters DTCStatusFilter DTCKind**

REL\_DTCS

REL\_DTCS

REL\_DTCS

REL\_DTCS

Byte 2 All Pending DTCs DEM\_J1939DTC\_PENDING DEM\_DTC\_KIND\_ALL\_DTCS Byte 3 MIL-On DTCs DEM\_J1939DTC\_ACTIVE DEM\_DTC\_KIND\_EMISSION\_

Byte 5 Permanent DTCs DEM\_J1939DTC\_PERMANENT DEM\_DTC\_KIND\_EMISSION\_

**[SWS\_J1939Dcm\_00077]**⌈After each call of Dem\_J1939DcmSetDTCFilter, the J1939 Diagnostic Communication Manager shall call Dem\_J1939DcmGetNumberOfFilteredDTC to get the current count of matching

**[SWS\_J1939Dcm\_00078]**⌈If the returned value is DEM\_NUMBER\_OK, the J1939 Diagnostic Communication Manager shall copy the value of return parameter NumberOfFilteredDTC to the corresponding byte in the response message of

**[SWS\_J1939Dcm\_00079]**⌈If the returned value is DEM\_NUMBER\_PENDING, the J1939 Diagnostic Communication Manager shall retrigger Dem\_J1939DcmGetNumberOfFilteredDTC in the next call of

**[SWS\_J1939Dcm\_00080]**⌈On reception of request for DM31 (call of J1939Dcm\_RequestIndication with parameter requestedPgn set according [Table](#page-16-1)  column "PGN (Hexadecimal)") the J1939 Diagnostic Communication Manager shall call the function Dem\_J1939DcmFirstDTCwithLampStatus to start the data

**[SWS\_J1939Dcm\_00120]**⌈The J1939 Diagnostic Communication Manager shall continue the sequence by subsequent calling the Dem\_J1939DcmGetNextDTCwithLampStatus, except the maximum sequence counter threshold per MainFunction is reached (see

DEM\_J1939DTC\_ PREVIOUSLY\_ACTIVE

Byte 4 Previously MIL-On DTCs

<span id="page-37-1"></span>**Table 3: Response message structure of DM29**

Byte 6 0xFF Byte 7 0xFF Byte 8 0xFF

DTCs.⌋()

DM29.⌋()

streaming.⌋()

J1939Dcm\_MainFunction.

<span id="page-37-0"></span>The unused bytes 6 to 8 shall be set to 0xFF.⌋()

7.7.19 **Diagnostic message 31 (DM31)**

The DM31 message reports DTC to Lamp Association.

38 of 114 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager

Manager for SAE J1939 AUTOSAR CP R22-11

DEM\_DTC\_KIND\_EMISSION\_

*J1939DcmMaxDTCsPerMainFunction*) or the returned value is 'DEM\_PENDING'. In

**[SWS\_J1939Dcm\_00081]**⌈The return values 'J1939DTC', 'OccurenceCounter' and 'LampStatus' of each function call Dem\_J1939DcmGetNextDTCwithLampStatus shall be subsequently encoded into the DM31 layout according to SAE J1939-73.⌋()

**[SWS\_J1939Dcm\_00121]**⌈ If the returned value is 'DEM\_NO\_SUCH\_ELEMENT' the J1939 Diagnostic Communication Manager shall call PduR\_J1939DcmTransmit with the PduId of the requested message and set the destination address (via MetaData) according to the source address of the request, or to 0xFF when the destination of

<span id="page-38-2"></span>**[SWS\_J1939Dcm\_00082]**⌈On reception of request for DM35 (call of J1939Dcm\_RequestIndication with parameter requestedPgn set according [Table](#page-16-1)  column "PGN (Hexadecimal)") the J1939 Diagnostic Communication Manager shall start to collect all immediate DTCs and the summarized lamp status using the separate DM35 buffer and transmit the DM35 message with a period of 1s until

Note: AUTOSAR has chosen the option to transmit this message only once per

**[SWS\_J1939Dcm\_00200]** ⌈The J1939Dcm shall provide a buffer in size of J1939DcmDM35BufferSize for the parallel DM35 processing to support

**[SWS\_J1939Dcm\_00083]**⌈The DM35 shall use the common sequence of chapter [7.6.1](#page-21-1) ['DTC status'](#page-21-1) with the parameters 'DTCStatusFilter' and 'DTCKind' according to

**[SWS\_J1939Dcm\_00084]**⌈The return values 'J1939DTC' and 'OccurenceCounter'

<span id="page-38-1"></span>shall be encoded into the DM35 layout according to SAE J1939-73.⌋()

7.7.21 **Active Service Only DTCs (DM53)**

The DM53 message reports active service only DTCs.

the request was 0xFF.⌋()

module shutdown. ⌋()

**[\[SWS\\_J1939Dcm\\_00082\]](#page-38-2)**.⌋()

second.

table [Table 2.](#page-22-0)⌋()

<span id="page-38-0"></span>7.7.20 **Diagnostic message 35 (DM35)**

The DM35 message reports the immediate fault status.

this case, the execution is postponed to the next J1939Dcm\_MainFunction call.⌋()

39 of 114 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager

**[SWS\_J1939Dcm\_00178]** ⌈ On reception of request for DM53 (call of J1939Dcm\_RequestIndication with parameter requestedPgn set according [Table 1](#page-16-1) column "PGN (Hexadecimal)") the J1939 Diagnostic Communication Manager shall use the common sequence of chapter 7.5.1 'DTC status' with the parameters 'DTCStatusFilter', 'DTCOrigin' and 'DTCKind' according to table [Table 2](#page-22-0) ⌋

**[SWS\_J1939Dcm\_00179]**⌈ The return values 'J1939DTC' and 'OccurrenceCounter'

shall be encoded into the DM53 layout according to SAE J1939-73. ⌋

**[SWS\_J1939Dcm\_00180]** ⌈ On reception of request for DM54 (call of J1939Dcm\_RequestIndication with parameter requestedPgn set according [Table 1](#page-16-1) column "PGN (Hexadecimal)") the J1939 Diagnostic Communication Manager shall use the common sequence of chapter 7.5.1 'DTC status' with the parameters 'DTCStatusFilter', 'DTCOrigin' and 'DTCKind' according to table [Table 2.](#page-22-0) ⌋

**[SWS\_J1939Dcm\_00181]**⌈ The return values 'J1939DTC' and 'OccurrenceCounter'

shall be encoded into the DM54 layout according to SAE J1939-73. ⌋

**[SWS\_J1939Dcm\_00182]** ⌈ On reception of request for DM55 (call of J1939Dcm\_RequestIndication with parameter requestedPgn set according [Table 1](#page-16-1) column "PGN (Hexadecimal)") the J1939 Diagnostic Communication Manager shall trigger Dem\_J1939DcmClearDTC with parameter DTCTypeFilter set to DEM\_J1939DTC\_CLEAR\_ACTIVE\_AND\_PREVIOUSLY\_ACTIVE and DTCOrigin set to definition from J1939DcmServiceOnlyDTCsMemoryDestinationRef. ⌋

7.7.23 **Diagnostic Data Clear/Reset for All Service Only DTCs** 

7.7.22 **Previously Active Service Only DTCs (DM54)**

The DM54 message reports previously active service only DTCs.

(RS\_Diag\_04112)

<span id="page-39-0"></span>(RS\_Diag\_04112)

(RS\_Diag\_04112)

<span id="page-39-1"></span>(RS\_Diag\_04112)

**(DM55)**

(RS\_Diag\_04112)

The DM55 message clears all service only DTCs.

40 of 114 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager

**[SWS\_J1939Dcm\_00183]** ⌈ If the return value of the function Dem\_J1939DcmClearDTC is DEM\_PENDING, the J1939 Diagnostic Communication Manager shall retrigger Dem\_J1939DcmClearDTC (with parameter DTCTypeFilter

set to DEM\_J1939DTC\_CLEAR\_ACTIVE\_AND\_PREVIOUSLY\_ACTIVE) in the next

**[SWS\_J1939Dcm\_00184]** ⌈ If the return value of the function Dem\_J1939DcmClearDTC is E\_OK or DEM\_PENDING, the J1939 Diagnostic Communication Manager shall send a positive acknowledgement (PACK) by J1939Rm\_SendAck with parameters 'ackCode' set to J1939RM\_ACK\_POSITIVE.⌋

**[SWS\_J1939Dcm\_00185]**⌈ If return value is other than E\_OK or DEM\_PENDING, the J1939 Diagnostic Communication Manager shall send a negative acknowledgement (NACK) by J1939Rm\_SendAck with parameters 'ackCode' set to

Note: In case the destination address of the request was broadcast (0xFF), no acknowledgement shall be send according to SAE J1939-73 (refer

Section 7.2 "Error Handling" of the document "General Specification of Basic Software Modules" [\[4\]](#page-8-2) describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which

Based on this foundation, this section specifies particular errors arranged in the

*Type of error Related error code Error* 

API service called with or in a wrong state J1939DCM\_E\_INVALID\_STATE 0x06

API service called with wrong node parameter J1939DCM\_E\_INVALID\_NODE 0x08

parameter J1939DCM\_E\_INVALID\_CHANNEL 0x0B

API service called with wrong PGN parameter J1939DCM\_E\_INVALID\_PGN 0x0D

API function called with a NULL Pointer J1939DCM\_E\_PARAM\_POINTER 0x11

J1939Dcm initialisation failed J1939DCM\_E\_INIT\_FAILED 0x14

API service called with wrong PDU or SDU. J1939DCM\_E\_INVALID\_PDU\_SDU\_

call of J1939Dcm\_MainFunction.⌋(RS\_Diag\_04112)

(RS\_Diag\_04112)

J1939RM\_ACK\_NEGATIVE.⌋()

<span id="page-40-0"></span>**[\[SWS\\_J1939Dcm\\_00113\]](#page-18-2)**).

**7.8 Error Classification**

may occur in BSW modules.

<span id="page-40-1"></span>respective subsections below.

7.8.1 **Development Errors**

API service called with wrong channel

**[SWS\_J1939Dcm\_00090]**⌈

41 of 114 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager

Manager for SAE J1939 AUTOSAR CP R22-11

*value*

ID 0x01

API service used in un-initialized state J1939DCM\_E\_UNINIT 0x20

J1939Dcm\_Init used in initialized state J1939DCM\_E\_REINIT 0x21

*Type of error Related error code Error value*

Buffer too small J1939DCM\_E\_BUFFER\_TOO\_SMALL 0x0E

<span id="page-41-0"></span>⌋()

<span id="page-41-1"></span>⌋()

7.8.2 **Runtime Errors**

**[SWS\_J1939Dcm\_00198]**⌈

7.8.3 **Transient Faults**

<span id="page-41-2"></span>There are no transient faults.

7.8.4 **Production Errors**

<span id="page-41-3"></span>There are no production errors.

7.8.5 **Extended Production Errors**

There are no extended production errors.

42 of 114 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager

<span id="page-42-0"></span>**8 API specification**

<span id="page-42-1"></span>**8.1 Imported types** 

**[SWS\_J1939Dcm\_00085]**⌈

ComStack\_Types

Dem

J1939Rm

Std

⌋()

In this chapter, all types included from the following modules are listed:

ComStack\_Types.h PduIdType

ComStack\_Types.h PduInfoType

ComStack\_Types.h PduLengthType

ComStack\_Types.h RetryInfoType

ComStack\_Types.h TpDataStateType

Dem\_J1939Dcm.h Dem\_DTCKindType

Rte\_Dem\_Type.h Dem\_DTCOriginType

Rte\_J1939Rm\_Type.h J1939Rm\_AckCode

Rte\_J1939Rm\_Type.h J1939Rm\_ExtIdType

Std\_Types.h Std\_VersionInfoType

Std\_Types.h Std\_ReturnType

Rte\_J1939Rm\_Type.h J1939Rm\_ExtIdInfoType

Dem.h Dem\_J1939DcmDTCStatusFilterType

Dem.h Dem\_J1939DcmLampStatusType

Dem.h Dem\_J1939DcmSetClearFilterType

Dem.h Dem\_J1939DcmDiagnosticReadiness1Type

Dem.h Dem\_J1939DcmDiagnosticReadiness2Type

Dem.h Dem\_J1939DcmDiagnosticReadiness3Type

Dem.h Dem\_J1939DcmSetFreezeFrameFilterType

ComStack\_Types.h BufReq\_ReturnType

ComStack\_Types.h NetworkHandleType

*Module Header File Imported Type*

43 of 114 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager

«enumeration» J1939Dcm\_Types::J1939Dcm\_StateType J1939DCM\_STATE\_ONLINE = 0x00 J1939DCM\_STATE\_OFFLINE = 0x01

*Type* --

*Comment* --

This is the base type for the configuration of the J1939 Diagnostic Communication

A pointer to an instance of this structure will be used in the initialization of the J1939

The content of this structure is defined in chapter 10 Configuration specification.

<span id="page-43-0"></span>**8.2 Type definitions**

«structure» J1939Dcm\_Types:: J1939Dcm\_ConfigType «bswNoModeledType» + implementation specific

**Figure 2: Overview of type definitions**

<span id="page-43-1"></span>8.2.1 **J1939Dcm\_ConfigType**

*Name* J1939Dcm\_ConfigType

Manager.

8.2.2 **J1939Dcm\_StateType**

*Name* J1939Dcm\_StateType

Communication Manager.

**[SWS\_J1939Dcm\_00123]**⌈

*Kind* Enumeration

*via* J1939Dcm.h

*via* J1939Dcm.h

implementation specific

Diagnostic Communication Manager.

**[SWS\_J1939Dcm\_00111]**⌈

*Kind* Structure

*Elements*

*Description*

*Available* 

<span id="page-43-2"></span>⌋()

*Range*

*Available* 

44 of 114 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager

*Description* This type represents the communication state of the J1939 Diagnostic

J1939DCM\_STATE\_ONLINE 0x00 Normal communication

J1939DCM\_STATE\_OFFLINE 0x01 No diagnostic communication

<span id="page-44-0"></span>⌋()

*Syntax*

⌋()

*Syntax*

**8.3 Function definitions**

8.3.1 **J1939Dcm\_Init**

**[SWS\_J1939Dcm\_00098]**⌈

*Service ID [hex]* 0x01

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

<span id="page-44-2"></span>See section [7.2.1](#page-17-0) for details.

8.3.2 **J1939Dcm\_DeInit**

**[SWS\_J1939Dcm\_00099]**⌈

*Service ID [hex]* 0x02

*Parameters (in)* None

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Service Name* J1939Dcm\_DeInit

)

void

*Available via* J1939Dcm.h

*Service Name* J1939Dcm\_Init

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

)

<span id="page-44-1"></span>This is a list of functions provided for upper layer modules.

void J1939Dcm\_Init (

*Parameters (in)* configPtr Pointer to selected configuration structure

void J1939Dcm\_DeInit (

*Description* This function initializes the J1939 Diagnostic Communication Manager.

const J1939Dcm\_ConfigType\* configPtr

45 of 114 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager

*Parameters* 

⌋()

*Syntax*

<span id="page-45-1"></span>⌋()

*Syntax*

*(inout)* None

*Parameters (out)* None

*Return value* None

*Available via* J1939Dcm.h

<span id="page-45-0"></span>See section [7.2.1](#page-17-0) for details

**[SWS\_J1939Dcm\_00100]**⌈

*Service ID [hex]* 0x03

*Parameters (in)* None

*Parameters (inout)* None

*Return value* None

*Available via* J1939Dcm.h

8.3.4 **J1939Dcm\_SetState**

*Service Name* J1939Dcm\_SetState

uint8 node,

**[SWS\_J1939Dcm\_00124]**⌈

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

8.3.3 **J1939Dcm\_GetVersionInfo**

*Service Name* J1939Dcm\_GetVersionInfo

)

46 of 114 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager

Std\_ReturnType J1939Dcm\_SetState ( NetworkHandleType channel,

J1939Dcm\_StateType newState

*Description* This function resets the J1939 Diagnostic Communication Manager to the

void J1939Dcm\_GetVersionInfo (

Std\_VersionInfoType \* versioninfo

*Parameters (out)* versioninfo Pointer to where to store the version information of this module.

*Description* Returns the version information of this module.

uninitialized state.

)

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* Std\_-

*Available via* J1939Dcm.h

J1939DCM\_E\_INVALID\_NODE. ⌋()

code J1939DCM\_E\_INVALID\_CHANNEL⌋()

ReturnType

J1939DCM\_E\_INVALID\_STATE shall be reported.⌋()

*(in)*

⌋()

*[hex]* 0x0b

*Sync/Async* Synchronous

*Reentrancy* Reentrant

47 of 114 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager

channel Channel for which the state shall be changed.

newState New state the J1939Dcm shall enter, see definition of J1939Dcm\_

E\_NOT\_OK: Communication state was not changed due to wrong value in NewState or wrong initialization state of the module.

E\_OK: New communication state was set

**[SWS\_J1939Dcm\_00130]**⌈The J1939 Diagnostic Manager shall reject the state change by returning E\_NOT\_OK when the 'newState' is not in the valid range. If DET is enabled via J1939DcmDevErrorDetect, the DET error

**[SWS\_J1939Dcm\_00147]**⌈ If the configuration parameter J1939DcmDevErrorDetect [\[ECUC\\_J1939Dcm\\_00003\]](#page-74-0) is enabled, the function J1939Dcm\_SetState shall check if the node parameter is configured (J1939DcmNmNodeRef [\[ECUC\\_J1939Dcm\\_00013\]](#page-90-0)). In case of an error, the function J1939Dcm\_SetState shall return without any effect and shall report the error to the Default Error Tracer with the error code

**[SWS\_J1939Dcm\_00148]**⌈If the configuration parameter J1939DcmDevErrorDetect [\[ECUC\\_J1939Dcm\\_00003\]](#page-74-0) is enabled, the function J1939Dcm\_SetState shall check if the channel parameter is configured (J1939DcmNodeChannelRef) for the requested node parameter. In case of an error, the function J1939Dcm\_SetState shall return without any effect and shall report the error to the Default Error Tracer with the error

node Node for which the state shall be changed.

StateType for available states.

*Description* Changes the communication state of J1939Dcm to offline or online.

<span id="page-47-0"></span>8.3.5 **J1939Dcm\_GenericDMxTransmit**

*Service Name* J1939Dcm\_GenericDMxTransmit

)

uint8 dmId, uint8 node,

Std\_ReturnType J1939Dcm\_GenericDMxTransmit (

dmId Number of the J1939 diagnostic message.

node Node by which the message shall be sent.

or 0xFF for broadcast.

priority Priority of the diagnostic message.

channel Channel on which the message shall be transmitted

destAddress Address of the node that shall receive the diagnostic message

E\_OK: Transmit request has been accepted.

E\_NOT\_OK: Transmit request has not been accepted.

NetworkHandleType channel,

uint8 destAddress, uint8 priority

**[SWS\_J1939Dcm\_91007]**⌈

*Service ID [hex]* 0x49

*Parameters (in)*

*Parameters* 

*Parameters* 

⌋(RS\_Diag\_04241)

*(inout)* None

*(out)* None

*Return value* Std\_Return-

*Available via* J1939Dcm.h

Type

*Description* Requests transmission of a diagnostic message

J1939DCM\_E\_INVALID\_PGN.⌋ (RS\_Diag\_04241)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

48 of 114 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager

**[SWS\_J1939Dcm\_00207]**⌈ If the configuration parameter J1939DcmDevErrorDetect

[\[ECUC\\_J1939Dcm\\_00003\]](#page-74-0) is enabled, the function J1939Dcm\_GenericDMxTransmit

**[SWS\_J1939Dcm\_00206]**⌈ If the configuration parameter J1939DcmDevErrorDetect

[\[ECUC\\_J1939Dcm\\_00003\]](#page-74-0) is enabled, the function J1939Dcm\_GenericDMxTransmit shall check if the dmId parameter addresses a configured but unsupported DMx message (J1939DcmDiagnosticMessageSupport that cannot be found in [Table 1\)](#page-16-1). In case of an error, the function J1939Dcm\_GenericDMxTransmit shall return without any effect and shall report the error to the Default Error Tracer with the error code

shall check if the node parameter is configured (J1939DcmNmNodeRef

J1939Dcm\_GenericDMxTransmit shall return without any effect and shall report the error to the Default Error Tracer with the error code J1939DCM\_E\_INVALID\_NODE.⌋

**[SWS\_J1939Dcm\_00208]**⌈If the configuration parameter J1939DcmDevErrorDetect

J1939Dcm\_GenericDMxTransmit shall return without any effect and shall report the

void J1939Dcm\_RequestIndication (

const J1939Rm\_ExtIdInfoType\* extIdInfo,

node Node by which the request was received.

channel Channel on which the request was received.

sourceAddress Address of the node that sent the Request PG.

destAddress Address of this node or 0xFF for broadcast.

NetworkHandleType channel,

uint32 requestedPgn,

uint8 sourceAddress, uint8 destAddress, uint8 priority

[\[ECUC\\_J1939Dcm\\_00003\]](#page-74-0) is enabled, the function J1939Dcm\_GenericDMxTransmit shall check if the channel parameter is configured (J1939DcmNodeChannelRef) for

[\[ECUC\\_J1939Dcm\\_00013\]](#page-90-0)). In case of an error, the function

the requested node parameter. In case of an error, the function

error to the Default Error Tracer with the error code

<span id="page-48-1"></span>This is a list of functions provided for other modules.

8.4.1 **J1939Dcm\_RequestIndication**

*Service Name* J1939Dcm\_RequestIndication

)

uint8 node,

**8.4 Call-back notifications**

**[SWS\_J1939Dcm\_00101]**⌈

*Service ID [hex]* 0x47

*Parameters (in)*

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Syntax*

<span id="page-48-0"></span>J1939DCM\_E\_INVALID\_CHANNEL.⌋ (RS\_Diag\_04241)

(RS\_Diag\_04241)

49 of 114 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager

requestedPgn PGN of the requested PG.

extIdInfo Extended identifier bytes.

priority Priority of the Request PG.

**[SWS\_J1939Dcm\_00138]**⌈When the interface J1939Dcm\_RequestIndication is called while the J1939Dcm is in offline state (refer API [J1939Dcm\\_SetState\)](#page-45-1), the J1939 Diagnostic Communication Manager shall ignore the request message. Further a call to DET with parameter J1939DCM\_E\_INVALID\_STATE shall be

**[SWS\_J1939Dcm\_00149]**⌈If the configuration parameter J1939DcmDevErrorDetect [\[ECUC\\_J1939Dcm\\_00003\]](#page-74-0) is enabled, the function J1939Dcm\_RequestIndication shall

J1939Dcm\_RequestIndication shall return without any effect and shall report the

**[SWS\_J1939Dcm\_00150]**⌈If the configuration parameter J1939DcmDevErrorDetect [\[ECUC\\_J1939Dcm\\_00003\]](#page-74-0) is enabled, the function J1939Dcm\_RequestIndication shall check if the channel parameter is configured (J1939DcmNodeChannelRef) for the

J1939Dcm\_RequestIndication shall return without any effect and shall report the

The parameter *destAddress* is only used to determine the broadcast address and

The parameter *sourceAddress* is used to set the destAddress for the transmission,

The parameter *priority* needs not to be verified, because it is not considered at all.

*Description* Indicates reception of a Request or Request2 PG.

triggered if the configuration parameter J1939DcmDevErrorDetect

check if the node parameter is configured (J1939DcmNmNodeRef

[ECUC\_J1939Dcm\_00013]). In case of an error, the function

requested node parameter. In case of an error, the function

The parameter *requestedPgn* is verified in SWS\_J1939Dcm\_00006.

error to the Default Error Tracer with the error code

error to the Default Error Tracer with the error code

J1939DCM\_E\_INVALID\_CHANNEL.⌋()

requires therefore no special verification

but is already verified in J1939Rm.

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

⌋()

*Available via* J1939Dcm.h

[\[ECUC\\_J1939Dcm\\_00003\]](#page-74-0) is enabled.⌋()

J1939DCM\_E\_INVALID\_NODE.⌋()

50 of 114 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager

<span id="page-50-0"></span>8.4.2 **J1939Dcm\_RxIndication**

*Service Name* J1939Dcm\_RxIndication

RxPdu

Pdu InfoPtr

)

void J1939Dcm\_RxIndication (

const PduInfoType\* PduInfoPtr

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

Contains the length (SduLength) of the received PDU, a pointer to a buffer (SduDataPtr) containing the PDU, and the MetaData related to this

PduIdType RxPduId,

Id ID of the received PDU.

PDU.

**[SWS\_J1939Dcm\_00128]**⌈

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* None

*Available via* J1939Dcm.h

*(in)*

⌋()

enabled.⌋()

*[hex]* 0x42

*Sync/Async* Synchronous

51 of 114 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager

**[SWS\_J1939Dcm\_00151]**⌈If the configuration parameter J1939DcmDevErrorDetect [\[ECUC\\_J1939Dcm\\_00003\]](#page-74-0) is enabled, the function J1939Dcm\_RxIndication shall check if the RxPduId parameter is not configured (J1939DcmRxPduId) on any DMx message

J1939Dcm\_RxIndication shall return without any effect and shall report the error to

*Description* Indication of a received PDU from a lower layer communication interface module.

**[SWS\_J1939Dcm\_00139]**⌈ When the interface J1939Dcm\_RxIndication is called while the J1939Dcm is in offline state (refer API [J1939Dcm\\_SetState\)](#page-45-1), the J1939 Diagnostic Communication Manager shall ignore the command message. Further a call to DET with parameter J1939DCM\_E\_INVALID\_STATE shall be triggered if the

configuration parameter J1939DcmDevErrorDetect [\[ECUC\\_J1939Dcm\\_00003\]](#page-74-0) is

(J1939DcmDiagnosticMessageSupport). In case of an error, the function

the Default Error Tracer with the error code J1939DCM\_E\_INVALID\_PDU\_SDU\_ID.⌋()

<span id="page-51-0"></span>8.4.3 **J1939Dcm\_TxConfirmation**

*Service Name* J1939Dcm\_TxConfirmation

)

void J1939Dcm\_TxConfirmation (

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

PDU failed.

PDU, or the failure to transmit a PDU.

Diagnostic Communication Manager shall release the buffer (of **[\[SWS\\_J1939Dcm\\_00115\]](#page-18-1)**). Further a call to DET with parameter

J1939DcmDevErrorDetect [\[ECUC\\_J1939Dcm\\_00003\]](#page-74-0) is enabled.⌋()

the Default Error Tracer with the error code J1939DCM\_E\_INVALID\_PDU\_SDU\_ID.⌋()

TxPduId ID of the PDU that has been transmitted.

*Description* The lower layer communication interface module confirms the transmission of a

**[SWS\_J1939Dcm\_00146]**⌈When the interface J1939Dcm\_TxConfirmation is called while the J1939Dcm is in offline state (refer API [J1939Dcm\\_SetState\)](#page-45-1), the J1939

J1939DCM\_E\_INVALID\_STATE shall be triggered if the configuration parameter

**[SWS\_J1939Dcm\_00162]**⌈If the configuration parameter J1939DcmDevErrorDetect

[\[ECUC\\_J1939Dcm\\_00003\]](#page-74-0) is enabled, the function J1939Dcm\_TxConfirmation shall check if the id parameter is not configured (J1939DcmTxPduId) on any DMx

message (J1939DcmDiagnosticMessageSupport). In case of an error, the function J1939Dcm\_TxConfirmation shall return without any effect and shall report the error to

result E\_OK: The PDU was transmitted. E\_NOT\_OK: Transmission of the

PduIdType TxPduId, Std\_ReturnType result

**[SWS\_J1939Dcm\_00145]**⌈

*Service ID [hex]* 0x40

*(inout)* None

*(out)* None

*Return value* None

*Available via* J1939Dcm.h

*Parameters (in)*

*Parameters* 

*Parameters* 

⌋()

*Sync/Async* Synchronous

*Syntax*

52 of 114 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager

**[SWS\_J1939Dcm\_00163]**⌈ The function J1939Dcm\_TxConfirmation shall check if it

is called out of context i.e. if the J1939Dcm is currently transmitting a response

BufReq\_ReturnType J1939Dcm\_StartOfReception (

Pointer to a PduInfoType structure containing the payload data (without protocol information) and payload length of the first frame or single frame of a transport protocol I-PDU reception, and the MetaData related to this PDU. If neither first/single frame data nor MetaData are available, this

Available receive buffer in the receiving module. This parameter will be used to compute the Block Size (BS) in the transport protocol module.

BUFREQ\_OK: Connection has been accepted. bufferSizePtr indicates the available receive buffer; reception is continued. If no buffer of the requested size is available, a receive buffer size of 0 shall be indicated

BUFREQ\_E\_NOT\_OK: Connection has been rejected; reception is

BUFREQ\_E\_OVFL: No buffer of the required length can be provided;

J1939Dcm\_TxConfirmation shall return return without any effect. Further a call to DET with parameter J1939DCM\_E\_INVALID\_STATE shall be triggered if the configuration parameter J1939DcmDevErrorDetect [\[ECUC\\_J1939Dcm\\_00003\]](#page-74-0) is

message over TP protocol. In case of an error, the function

<span id="page-52-0"></span>8.4.4 **J1939Dcm\_StartOfReception**

*Name* J1939Dcm\_StartOfReception

PduIdType id,

const PduInfoType\* info, PduLengthType TpSduLength, PduLengthType\* bufferSizePtr

id Identification of the I-PDU.

by bufferSizePtr.

parameter is set to NULL\_PTR.

Length Total length of the N-SDU to be received.

**[SWS\_J1939Dcm\_00102]**⌈

)

*Sync/Async* Synchronous

info

TpSdu

buffer SizePtr

BufReq\_- Return-Type

*Reentrancy* Reentrant

enabled.⌋()

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Return value*

*(out)*

*(inout)* None

*(in)*

*[hex]* 0x46

53 of 114 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager

aborted. bufferSizePtr remains unchanged.

reception is aborted. bufferSizePtr remains unchanged.

This function is called at the start of receiving an N-SDU. The N-SDU might be fragmented into multiple N-PDUs (FF with one or more following CFs) or might consist of a single N-PDU (SF). The service shall provide the currently available

maximum buffer size when invoked with TpSduLength equal to 0.

**[SWS\_J1939Dcm\_00140]**⌈ When the interface J1939Dcm\_StartOfReception is called while the J1939Dcm is in offline state (refer API [J1939Dcm\\_SetState\)](#page-45-1), the J1939 Diagnostic Communication Manager shall reject this command message by

J1939DCM\_E\_INVALID\_STATE shall be triggered if the configuration parameter

**[SWS\_J1939Dcm\_00152]**⌈If the configuration parameter J1939DcmDevErrorDetect [\[ECUC\\_J1939Dcm\\_00003\]](#page-74-0) is enabled, the function J1939Dcm\_StartOfReception shall check if the id parameter is not configured (J1939DcmRxPduId) on any DMx

message (J1939DcmDiagnosticMessageSupport). In case of an error, the function J1939Dcm\_StartOfReception shall return with BUFREQ\_E\_NOT\_OK and without any effect and shall report the error to the Default Error Tracer with the error code

[**SWS\_J1939Dcm\_00153**]⌈The function J1939Dcm\_StartOfReception shall check if

[**SWS\_J1939Dcm\_00155**]⌈If the configuration parameter J1939DcmDevErrorDetect [\[ECUC\\_J1939Dcm\\_00003\]](#page-74-0) is enabled, the function J1939Dcm\_StartOfReception shall check if the J1939Dcm is the right state to receive a command message over TP protocol. In case of an error, the function J1939Dcm\_StartOfReception shall return with BUFREQ\_E\_NOT\_OK and without any effect and shall report the error to the

**[SWS\_J1939Dcm\_00186]** ⌈When the API J1939Dcm\_StartOfReception is invoked with TpSduLength equal to 0, the value BUFREQ\_E\_NOT\_OK shall be returned and

the TpSduLength parameter is smaller or equal as the configured buffer size

Default Error Tracer with the error code J1939DCM\_E\_INVALID\_STATE.⌋()

(J1939DcmCommonBufferSize). In case of an error, the function J1939Dcm\_StartOfReception shall return with BUFREQ\_E\_OVFL.⌋()

returning BUFREQ\_E\_NOT\_OK. Further a call to DET with parameter

J1939DcmDevErrorDetect [\[ECUC\\_J1939Dcm\\_00003\]](#page-74-0) is enabled.⌋()

J1939DCM\_E\_INVALID\_PDU\_SDU\_ID.⌋()

<span id="page-53-0"></span>no further action shall be taken.⌋()

8.4.5 **J1939Dcm\_CopyRxData**

*Name* J1939Dcm\_CopyRxData

**[SWS\_J1939Dcm\_00103]**⌈

*Service* 

*Description*

⌋()

*Available via* J1939Dcm.h

54 of 114 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager

Provides the source buffer (SduDataPtr) and the number of bytes to be copied (SduLength). An SduLength of 0 can be used to query the current amount of available buffer in the upper layer module. In this

BUFREQ\_E\_NOT\_OK: Data was not copied because an error

This function is called to provide the received data of an I-PDU segment (N-PDU) to the upper layer. Each call to this function provides the next part of the I-PDU data. The size of the remaining buffer is written to the position indicated by bufferSizePtr.

BufReq\_ReturnType J1939Dcm\_CopyRxData (

id Identification of the received I-PDU.

case, the SduDataPtr may be a NULL\_PTR.

Ptr Available receive buffer after data has been copied.

BUFREQ\_OK: Data copied successfully

**[SWS\_J1939Dcm\_00141]**⌈The function J1939Dcm\_CopyRxData shall check if it is called out of context i.e. if the J1939Dcm is currently receiving a command message over TP protocol. In case of an error, the function J1939Dcm\_CopyRxData shall

J1939DCM\_E\_INVALID\_STATE shall be triggered if the configuration parameter

**[SWS\_J1939Dcm\_00154]**⌈If the configuration parameter J1939DcmDevErrorDetect [\[ECUC\\_J1939Dcm\\_00003\]](#page-74-0) is enabled, the function J1939Dcm\_CopyRxData shall check if the id parameter is not configured (J1939DcmRxPduId) on any DMx message

J1939Dcm\_CopyRxData shall return with BUFREQ\_E\_NOT\_OK and without any effect and shall report the error to the Default Error Tracer with the error code

return BUFREQ\_E\_NOT\_OK. Further a call to DET with parameter

(J1939DcmDiagnosticMessageSupport). In case of an error, the function

J1939DcmDevErrorDetect [\[ECUC\\_J1939Dcm\\_00003\]](#page-74-0) is enabled.⌋()

J1939DCM\_E\_INVALID\_PDU\_SDU\_ID.⌋()

PduIdType id,

)

*Sync/Async* Synchronous

info

bufferSize

BufReq\_- Return-Type

occurred.

*Reentrancy* Reentrant

const PduInfoType\* info, PduLengthType\* bufferSizePtr

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Return value*

*Description*

*Available via* J1939Dcm.h

*(out)*

⌋()

*(inout)* None

*(in)*

*[hex]* 0x44

55 of 114 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager

<span id="page-55-0"></span>8.4.6 **J1939Dcm\_TpRxIndication**

*Service Name* J1939Dcm\_TpRxIndication

)

PduIdType id,

failed.

void J1939Dcm\_TpRxIndication (

id Identification of the received I-PDU.

*Description* Called after an I-PDU has been received via the TP API, the result indicates

**[SWS\_J1939Dcm\_00142]**⌈ The function J1939Dcm\_ TpRxIndication shall check if it

TpRxIndication shall return without any effect. Further a call to DET with parameter J1939DCM\_E\_INVALID\_STATE shall be triggered if the configuration parameter

[**SWS\_J1939Dcm\_00156**]⌈If the configuration parameter J1939DcmDevErrorDetect

message (J1939DcmDiagnosticMessageSupport). In case of an error, the function J1939Dcm\_TpRxIndication shall return and without any effect and shall report the

[\[ECUC\\_J1939Dcm\\_00003\]](#page-74-0) is enabled, the function J1939Dcm\_TpRxIndication shall check if the id parameter is not configured (J1939DcmRxPduId) on any DMx

is called out of context i.e. if the J1939Dcm is currently receiving a response message over TP protocol. In case of an error, the function J1939Dcm\_

J1939DcmDevErrorDetect [\[ECUC\\_J1939Dcm\\_00003\]](#page-74-0) is enabled.⌋()

error to the Default Error Tracer with the error code

J1939DCM\_E\_INVALID\_PDU\_SDU\_ID.⌋()

whether the transmission was successful or not.

result E\_OK: The PDU was received. E\_NOT\_OK: Reception of the PDU

Std\_ReturnType result

**[SWS\_J1939Dcm\_00104]**⌈

*Syntax*

*Service ID* 

*Parameters (in)*

*Parameters* 

*Parameters* 

⌋()

*[hex]* 0x45

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*(inout)* None

*(out)* None

*Return value* None

*Available via* J1939Dcm.h

56 of 114 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager

Provides the destination buffer (SduDataPtr) and the number of bytes to be copied (SduLength). If not enough transmit data is available, no data is copied by the upper layer module and BUFREQ\_E\_BUSY is returned. The lower layer module may retry the call. An SduLength of 0 can be used to indicate state changes in the retry parameter or to query the current amount of available data in the upper layer module. In this case,

This parameter is used to acknowledge transmitted data or to retransmit

If the retry parameter is a NULL\_PTR, it indicates that the transmit data can be removed from the buffer immediately after it has been copied. Otherwise, the retry parameter must point to a valid RetryInfoType

If TpDataState indicates TP\_CONFPENDING, the previously copied data must remain in the TP buffer to be available for error recovery. TP\_ DATACONF indicates that all data that has been copied before this call is confirmed and can be removed from the TP buffer. Data copied by this API call is excluded and will be confirmed later. TP\_DATARETRY indicates that this API call shall copy previously copied data in order to recover from an error. In this case TxTpDataCnt specifies the offset in

Indicates the remaining number of bytes that are available in the upper layer module's Tx buffer. availableDataPtr can be used by TP modules that support dynamic payload lengths (e.g. FrIsoTp) to determine the

BUFREQ\_OK: Data has been copied to the transmit buffer completely

BUFREQ\_E\_NOT\_OK: Data has not been copied. Request failed.

BUFREQ\_E\_BUSY: Request could not be fulfilled, because the required amount of Tx data is not available. The lower layer module may retry

<span id="page-56-0"></span>8.4.7 **J1939Dcm\_CopyTxData**

*Name* J1939Dcm\_CopyTxData

PduIdType id,

const PduInfoType\* info, const RetryInfoType\* retry, PduLengthType\* availableDataPtr

BufReq\_ReturnType J1939Dcm\_CopyTxData (

id Identification of the transmitted I-PDU.

the SduDataPtr may be a NULL\_PTR.

data after transmission problems.

element.

**[SWS\_J1939Dcm\_00105]**⌈

)

*Sync/Async* Synchronous

info

retry

available DataPtr

BufReq\_- Return-Type

*Reentrancy* Reentrant

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(out)*

*Return value*

*(inout)* None

*(in)*

*[hex]* 0x43

57 of 114 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager

this call later on. No data has been copied.

bytes from the current data copy position.

size of the following CFs.

as requested.

This function is called to acquire the transmit data of an I-PDU segment (N-PDU). Each call to this function provides the next part of the I-PDU data unless retry->Tp DataState is TP\_DATARETRY. In this case the function restarts to copy the data beginning at the offset from the current position indicated by retry->TxTpDataCnt. The size of the remaining data is written to the position indicated by availableDataPtr.

**[SWS\_J1939Dcm\_00143]**⌈The function J1939Dcm\_CopyTxData shall check if it is

message over TP protocol. In case of an error, the function J1939Dcm\_CopyTxData

**[SWS\_J1939Dcm\_00158]**⌈If the configuration parameter J1939DcmDevErrorDetect [\[ECUC\\_J1939Dcm\\_00003\]](#page-74-0) is enabled, the function J1939Dcm\_CopyTxData shall check if

the id parameter is not configured (J1939DcmTxPduId) on any DMx message (J1939DcmDiagnosticMessageSupport). In case of an error, the function

J1939Dcm\_CopyTxData shall return with BUFREQ\_E\_NOT\_OK and without any effect and shall report the error to the Default Error Tracer with the error code

J1939DCM\_E\_INVALID\_STATE shall be triggered if the configuration parameter

called out of context i.e. if the J1939Dcm is currently transmiting a response

shall return BUFREQ\_E\_NOT\_OK. Further a call to DET with parameter

J1939DcmDevErrorDetect [\[ECUC\\_J1939Dcm\\_00003\]](#page-74-0) is enabled.⌋()

void J1939Dcm\_TpTxConfirmation (

id Identification of the transmitted I-PDU.

Std\_ReturnType result

PDU failed.

<span id="page-57-0"></span>J1939DCM\_E\_INVALID\_PDU\_SDU\_ID.⌋()

8.4.8 **J1939Dcm\_TpTxConfirmation**

*Service Name* J1939Dcm\_TpTxConfirmation

PduIdType id,

**[SWS\_J1939Dcm\_00106]**⌈

)

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*(inout)* None

*(in)*

*[hex]* 0x48

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Description*

*Available* 

⌋()

*via* J1939Dcm.h

58 of 114 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager

result E\_OK: The PDU was transmitted. E\_NOT\_OK: Transmission of the

*Parameters* 

⌋()

<span id="page-58-0"></span>enabled.⌋()

*Syntax*

*(out)* None

*Return value* None

*Available via* J1939Dcm.h

59 of 114 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager

DemClientId value that references the fault memory assigned to the

*Description* This function is called after the I-PDU has been transmitted on its network, the result indicates whether the transmission was successful or not.

**[SWS\_J1939Dcm\_00160]**⌈If the configuration parameter J1939DcmDevErrorDetect [\[ECUC\\_J1939Dcm\\_00003\]](#page-74-0) is enabled, the function J1939Dcm\_TpTxConfirmation shall

message (J1939DcmDiagnosticMessageSupport). In case of an error, the function J1939Dcm\_TpTxConfirmation shall return and without any effect and shall report the

**[SWS\_J1939Dcm\_00161]**⌈The function J1939Dcm\_TpTxConfirmation shall check if it is called out of context i.e. if the J1939Dcm is currently transmitting a response

J1939Dcm\_TpTxConfirmation shall return and without any effect. Further a call to DET with parameter J1939DCM\_E\_INVALID\_STATE shall be triggered if the configuration parameter J1939DcmDevErrorDetect [\[ECUC\\_J1939Dcm\\_00003\]](#page-74-0) is

void J1939Dcm\_DemTriggerOnDTCStatus (

*Reentrancy* Re-entrant for different ClientIDs, Non re-entrant for same ClientId.

DTC Diagnostic Trouble Code in UDS format.

check if the id parameter is not configured (J1939DcmTxPduId) on any DMx

error to the Default Error Tracer with the error code

message over TP protocol. In case of an error, the function

J1939DCM\_E\_INVALID\_PDU\_SDU\_ID.⌋()

8.4.9 **Call-back notifications from DEM** 

<span id="page-58-1"></span>**8.4.9.1 J1939Dcm\_DemTriggerOnDTCStatus**

)

Client Id

*Service Name* J1939Dcm\_DemTriggerOnDTCStatus

uint32 DTC, uint8 ClientId

DTC.

**[SWS\_J1939Dcm\_00122]**⌈

*Service ID [hex]* 0x0a

*(inout)* None

*Parameters (in)*

*Parameters* 

*Sync/Async* Synchronous

*Parameters (out)* None

*Return value* None

<span id="page-59-0"></span>⌋()

<span id="page-59-1"></span>reentrant.

*Syntax*

⌋()

*Service ID* 

*[hex]* 0x04

*Available via* J1939Dcm\_Dem.h

**8.5 Scheduled functions**

8.5.1 **J1939Dcm\_MainFunction**

*Service Name* J1939Dcm\_MainFunction

void

)

*Available via* SchM\_J1939Dcm.h

**8.6 Expected Interfaces**

8.6.1 **Mandatory Interfaces**

functionality of the module.

**[SWS\_J1939Dcm\_00199]**⌈

*API Function Header* 

void J1939Dcm\_MainFunction (

*Description* Main function of the J1939 Diagnostic Communication Manager. Used for

**[SWS\_J1939Dcm\_00108]**⌈The frequency of invocations of J1939Dcm\_MainFunction

<span id="page-59-2"></span>is determined by the configuration parameter J1939DcmMainFunctionPeriod. ⌋()

<span id="page-59-3"></span>In this chapter all external interfaces required from other modules are listed.

*File Description*

scheduling purposes and timeout supervision.

**[SWS\_J1939Dcm\_00107]**⌈

*Description* Trigger for DM01 message that a UDS status change has happened.

These functions are directly called by Basic Software Scheduler. The following functions shall have no return value and no parameters. All functions shall be non-

60 of 114 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager

This chapter defines all external interfaces which are required to fulfill a mandatory

This API tells the BswM the desired communication status of the available networks. The status will typically be

Clears the status of all event(s) related to the specified DTC(s), as well as all associated event memory entries for

Gets the next filtered J1939 DTC for DM31 including

The function sets the filter to the first applicable DTC for the

Gets next freeze frame data. The function stores the data in

Gets the number of currently filtered DTCs set by the

Service to report the value of Diagnostic Readiness 1

Service to report the value of Diagnostic Readiness 2

Service to report the value of Diagnostic Readiness 3

function Dem\_J1939DcmSetDTCFilter.

(DM05) computed by the Dem.

(DM21) computed by the Dem.

(DM26) computed by the Dem.

activated via COM I-PDU group switches.

DM31 response for a specific node.

RuntimeError Det.h Service to report runtime errors. If a callout has been configured then this callout shall be called.

This chapter defines all external interfaces which are required to fulfill an optional

these event(s).

current LampStatus.

the provided DestBuffer.

J1939Dcm.h Gets the next filtered J1939 DTC.

J1939Dcm.h Gets the next filtered Ratio.

J1939Dcm.h Gets next SPN.

Det\_Report-

8.6.2 **Optional Interfaces**

functionality of the module.

**[SWS\_J1939Dcm\_00132]**⌈

BswM\_J1939Dcm-BroadcastStatus

Dem\_J1939Dcm-

Dem\_J1939DcmFirst-DTCwithLampStatus

Dem\_J1939DcmGet-NextDTCwithLamp-

Dem\_J1939DcmGet-NextFilteredDTC

Dem\_J1939DcmGet-NextFilteredRatio

Dem\_J1939DcmGet-NextFreezeFrame

Dem\_J1939DcmGet-NextSPNInFreeze-

Dem\_J1939DcmGet-NumberOfFilteredDT-

Dem\_J1939Dcm-ReadDiagnostic-Readiness1

Dem\_J1939Dcm-ReadDiagnostic-Readiness2

Dem\_J1939Dcm-ReadDiagnostic-Readiness3

ClearDTC

Status

Frame

C

*API Function Header File Description*

BswM\_ J1939Dcm.h

Dem\_ J1939Dcm.h

Dem\_ J1939Dcm.h

Dem\_ J1939Dcm.h

Dem\_

Dem\_

Dem\_ J1939Dcm.h

Dem\_

Dem\_ J1939Dcm.h

Dem\_ J1939Dcm.h

Dem\_ J1939Dcm.h

Dem\_ J1939Dcm.h

<span id="page-60-0"></span>⌋()

61 of 114 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager

The function sets the DTC filter for a specific node and returns the composite lamp status of the filtered DTCs.

The function sets the Ratio filter for a specific node and returns the corresponding Ignition Cycle Counter and

Requests cancellation of an ongoing reception of a PDU in

Requests cancellation of an ongoing transmission of a PDU

J1939Dcm.h The function sets the FreezeFrame filter for a specific node.

a lower layer transport protocol module.

in a lower layer communication module.

General Denominator.

J1939Rm\_SendAck J1939Rm.h Requests transmission of an Acknowledgement PG.

J1939Dcm.h Requests transmission of a PDU.

**[SWS\_J1939Dcm\_00167]**⌈The parameter "broadcast" of J1939Rm\_SendAck shall

⌈The parameter "extIdInfo" of J1939Rm\_SendAck shall always be set to NULL\_PTR.

Background: The ACKM message is never sent as response to a broadcast request. This is precluded by SAE J1939-21 for negative acknowledgements, and by SAE

This section lists all interfaces where the target function can be configured. The target function is usually a call-back function. The name of this kind of interfaces is

void <GenericDMxRequestIndication> (

NetworkHandleType channel,

uint8 sourceAddress, uint8 destAddress,

<span id="page-61-0"></span>J1939-73 for positive acknowledgements of DM3, DM11, and DM55.

Dem\_J1939DcmSet-

Dem\_J1939DcmSet-FreezeFrameFilter

Dem\_J1939DcmSet-

PduR\_J1939Dcm-CancelReceive

PduR\_J1939Dcm-CancelTransmit

PduR\_J1939Dcm-

always be set to FALSE.⌋()

**[SWS\_J1939Dcm\_00187]**

8.6.3 **Configurable interfaces**

**[SWS\_J1939Dcm\_91001]**⌈

*Syntax*

not fixed because they are configurable.

**8.6.3.1 <GenericDMxRequestIndication>**

*Service Name* <GenericDMxRequestIndication>

uint8 dmId,

Transmit

⌋()

⌋()

Dem\_ J1939Dcm.h

Dem\_

Dem\_ J1939Dcm.h

PduR\_ J1939Dcm.h

PduR\_ J1939Dcm.h

PduR\_

Det\_ReportError Det.h Service to report development errors.

DTCFilter

RatioFilter

62 of 114 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager

dmId Number of the requested J1939 diagnostic message.

channel Channel on which the request was received.

destAddress Address of this node or 0xFF for broadcast.

*Description* Indicates reception of a Request or Request2 PG for an unsupported diagnostic

priority Priority of the Request PG.

BufReq\_ReturnType <GenericDMxCopyTxData> (

dmId Number of the J1939 diagnostic message

channel Channel on which the message is transmitted

NetworkHandleType channel, const PduInfoType info, const RetryInfoType\* retry, PduLengthType\* availableDataPtr

sourceAddress Address of the node that sent the Request PG.

uint8 priority

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Parameters (in)*

*Parameters* 

*(inout)* None

*Parameters (out)* None

*Return value* None

⌋(RS\_Diag\_04241)

*Service* 

*Syntax*

*Parameters* 

*(in)*

*Available via* J1939Dcm.h

**[SWS\_J1939Dcm\_91005]**⌈

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

info

**8.6.3.2 <GenericDMxCopyTxData>**

*Name* <GenericDMxCopyTxData>

uint8 dmId,

message.

63 of 114 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager

Provides the destination buffer (SduDataPtr) and the number of bytes to be copied (SduLength). If not enough transmit data is available, no data is copied by the upper layer module and BUFREQ\_E\_BUSY is returned. The lower layer module may retry the call. An SduLength of 0 can be used to indicate state changes in the retry parameter or to query the

current amount of available data in the upper layer module. In this case,

This parameter is used to acknowledge transmitted data or to retransmit

If the retry parameter is a NULL\_PTR, it indicates that the transmit data can be removed from the buffer immediately after it has been copied. Otherwise, the retry parameter must point to a valid RetryInfoType

If TpDataState indicates TP\_CONFPENDING, the previously copied data must remain in the TP buffer to be available for error recovery. TP\_ DATACONF indicates that all data that has been copied before this call is confirmed and can be removed from the TP buffer. Data copied by this API call is excluded and will be confirmed later. TP\_DATARETRY indicates that this API call shall copy previously copied data in order to recover from an error. In this case TxTpDataCnt specifies the offset in

Indicates the remaining number of bytes that are available in the upper layer module's Tx buffer. availableDataPtr can be used by TP modules that support dynamic payload lengths (e.g. FrIsoTp) to determine the

BUFREQ\_OK: Data has been copied to the transmit buffer completely

BUFREQ\_E\_NOT\_OK: Data has not been copied. Request failed.

This function is called to acquire the transmit data of a diagnostic message segment. Each call to this function provides the next part of the diagnostic message data unless retry->TpDataState is TP\_DATARETRY. In this case the function restarts to copy the data beginning at the offset from the current position indicated by retry->Tx TpDataCnt. The size of the remaining data is written to the position indicated by

BUFREQ\_E\_BUSY: Request could not be fulfilled, because the required amount of Tx data is not available. The lower layer module may retry

the SduDataPtr may be a NULL\_PTR.

bytes from the current data copy position.

this call later on. No data has been copied.

size of the following CFs.

as requested.

data after transmission problems.

element.

retry

available DataPtr

BufReq\_- Return-Type

availableDataPtr.

**8.6.3.3 <GenericDMxTxConfirmation>**

*Service Name* <GenericDMxTxConfirmation>

uint8 dmId,

*Parameters* 

*Parameters* 

*(out)*

*Return value*

*Description*

*Available* 

*Syntax*

*via* J1939Dcm.h

**[SWS\_J1939Dcm\_91003]**⌈

)

*Sync/Async* Synchronous

⌋(RS\_Diag\_04241)

*(inout)* None

64 of 114 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager

void <GenericDMxTxConfirmation> (

NetworkHandleType channel, Std\_ReturnType result

*Reentrancy* Non Reentrant

dmId Number of the J1939 diagnostic message.

PDU failed.

channel Channel on which the message is transmitted.

*Description* Called after a diagnostic message has been transmitted, the result indicates

BufReq\_ReturnType <GenericDMxStartOfReception> (

whether the transmission was successful or not.

result E\_OK: The PDU was transmitted. E\_NOT\_OK: Transmission of the

*Parameters (in)*

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* None

⌋(RS\_Diag\_04241)

*Service* 

*Syntax*

*Parameters* 

*Parameters* 

*(inout)* None

*(in)*

*Available via* J1939Dcm.h

**[SWS\_J1939Dcm\_91004]**⌈

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

source

*Parameters* bufferSize Available receive buffer.

**8.6.3.4 <GenericDMxStartOfReception>**

*Name* <GenericDMxStartOfReception>

uint8 mId,

NetworkHandleType channel, PduLengthType length,

uint8 sourceAddress,

uint8 priority

PduLengthType bufferSizePtr,

mId Number of the J1939 diagnostic message.

channel Channel on which the message is received.

priority Priority of the diagnostic message.

length Total length of the diagnostic message to be received.

Address Address of the node that sent the diagnostic message.

65 of 114 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager

BUFREQ\_OK: Connection has been accepted. bufferSizePtr indicates the available receive buffer; reception is continued. If no buffer of the requested size is available, a receive buffer size of 0 shall be indicated by bufferSizePtr. BUFREQ\_E\_NOT\_OK: Connection has been rejected; reception is aborted. bufferSizePtr remains unchanged. BUFREQ\_E\_ OVFL: No buffer of the required length can be provided; reception is

Provides the source buffer (SduDataPtr) and the number of bytes to be copied (SduLength). An SduLength of 0 can be used to query the current amount of available buffer in the upper layer module. In this

BUFREQ\_OK: Data copied successfully BUFREQ\_E\_NOT\_OK: Data

This function is called to provide the received data of a diagnostic message segment to the upper layer. Each call to this function provides the next part of the diagnostic message data. The size of the remaining buffer is written to the position indicated by

aborted. bufferSizePtr remains unchanged.

*Description* This function is called at the start of receiving an diagnostic message.

BufReq\_ReturnType <GenericDMxCopyRxData> (

dmId Number of the J1939 diagnostic message.

channel Channel on which the message is received.

case, the SduDataPtr may be a NULL\_PTR.

Ptr Available receive buffer after data has been copied.

was not copied because an error occurred.

NetworkHandleType channel, const PduInfoType\* info, PduLengthType\* bufferSizePtr

*(out)* Ptr

BufReq\_- Return-Type

**8.6.3.5 <GenericDMxCopyRxData>**

*Name* <GenericDMxCopyRxData>

uint8 dmId,

*Available via* J1939Dcm.h

**[SWS\_J1939Dcm\_91002]**⌈

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

info

bufferSize

BufReq\_- Return-Type

bufferSizePtr.

*Available via* J1939Dcm.h

⌋(RS\_Diag\_04241)

*Service* 

*Syntax*

*Parameters* 

*Parameters* 

*Parameters* 

*Return value*

*Description*

*(out)*

*(inout)* None

*(in)*

*Return value*

66 of 114 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager

⌋(RS\_Diag\_04241)

*Syntax*

*Parameters (in)*

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* None

<span id="page-66-0"></span>⌋(RS\_Diag\_04241)

*Available via* J1939Dcm.h

<span id="page-66-1"></span>**8.7 Service Interfaces**

8.7.1 **Client-Server-Interfaces**

**8.7.1.1 J1939Dcm\_CalibrationInformation**

**8.6.3.6 <GenericDMxRxIndication>**

*Service Name* <GenericDMxRxIndication>

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

uint8\* dmId,

void <GenericDMxRxIndication> (

NetworkHandleType channel, Std\_ReturnType result

result Result of the reception.

the reception was successful or not.

The *J1939Dcm Service Component* shall provide the port interface *J1939Dcm\_CalibrationInformation*, if DM19 is configured (refer

[\[ECUC\\_J1939Dcm\\_00042\]](#page-93-1) J1939DcmDmxSupport == J1939DcmDm19Support).

dmId Number of the J1939 diagnostic message.

channel Channel on which the message is received.

*Description* Called after a diagnostic message has been received, the result indicates whether

**[SWS\_J1939Dcm\_91006]**⌈

67 of 114 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager

E\_NOT\_READY is used if the CVN calculation is not finished yet.

**[SWS\_J1939Dcm\_00097]**⌈

1

*Comment* --

*Mapped to API* --

*Variation* --

*Comment* --

*Possible Errors*

*Parameters*

*Possible Errors*

⌋()

*IsService* true

*Name* J1939Dcm\_CalibrationInformation

E\_NOT\_ READY

*Variation* {ecuc(J1939Dcm/J1939DcmConfigSet/J1939DcmNode/J1939DcmDiagnostic

CVNs returned yet.

CalibrationVerificationNumber

*Type* uint32

*Direction* OUT

*Comment* --

*Variation* --

*Direction* OUT

*Comment* --

*Variation* --

E\_NOT\_READY

*Type* CalibrationIDArrayType

CalibrationID

E\_OK

E\_NEXT

0 E\_OK Operation successful

*Operation* GetCalibrationVerificationNumber

MessageSupport.J1939DcmDmxSupport)} == J1939DcmDm19Support

The tool needs to send the request again.

<sup>2</sup> E\_NEXT E\_NEXT is used if the CVN calculation is finished, but not all

68 of 114 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager

<span id="page-68-0"></span>8.7.2 **Implementation Data Types**

J1939DcmDmxSupport == J1939DcmDm19Support).

*Name* CalibrationIDArrayType

*Available via* Rte\_J1939Dcm\_Type.h

<span id="page-68-2"></span>**8.7.3.1 J1939Dcm\_CalibrationInformation**

*Name* J1939Dcm\_CalibrationInformation

The J1939Dcm Service Component shall provide the port prototype J1939Dcm\_CalibrationInformation, if DM19 is configured (refer

[\[ECUC\\_J1939Dcm\\_00042\]](#page-93-1) J1939DcmDmxSupport == J1939DcmDm19Support).

*Kind* RequiredPort *Interface* J1939Dcm\_CalibrationInformation

Support.J1939DcmDmxSupport)} == J1939DcmDm19Support

*Description* Port to retrieve the Calibration Verification Numbers (CVNs) from the application.

*Variation* {ecuc(J1939Dcm/J1939DcmConfigSet/J1939DcmNode/J1939DcmDiagnosticMessage

*Size* 16 Elements

The *J1939Dcm Service Component* shall provide the implementation data type CalibrationIDArrayType, if DM19 is configured (refer [\[ECUC\\_J1939Dcm\\_00042\]](#page-93-1)

*Kind* Array *Element type* uint8

**8.7.2.1 CalibrationIDArrayType**

**[SWS\_J1939Dcm\_00136]**⌈

*Description* --

*Variation* --

**[SWS\_J1939Dcm\_00137]**⌈

<span id="page-68-1"></span>⌋()

⌋()

8.7.3 **Ports**

69 of 114 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager

<span id="page-69-0"></span>**9 Sequence diagrams**

This version of the J1939 SWS does not include sequence diagrams.

70 of 114 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager

<span id="page-70-0"></span>**10 Configuration specification**

Diagnostic Communication Manager.

**10.1How to read this chapter**

described in chapters [7](#page-15-0) and [7.](#page-15-0)

**10.2Containers and configuration parameters**

<span id="page-70-1"></span>Manager

<span id="page-70-2"></span>SWS\_BSWGeneral.

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification section 10.1 describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Section 10.2 specifies the structure (containers) and the parameters of the J1939

For details refer to the chapter 10.1 "Introduction to configuration specification" in

The following sections summarize all configuration parameters of the J1939 Diagnostic Communication Manager. The detailed meaning of the parameters is

Section 10.3 specifies published information of the J1939 Diagnostic Communication

intend to leave section 10.1 in the specification to guarantee comprehension.

71 of 114 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager

defaultValue = false J1939DcmDevErrorDetect:

+parameter

J1939DcmMaxDTCsPerMainFunction: EcucIntegerParamDef

+parameter

J1939DcmMaxFreezeFramesPerMainFunction: EcucIntegerParamDef

J1939DcmMaxRatiosPerMainFunction: EcucIntegerParamDef

> J1939DcmCommonBufferSize: EcucIntegerParamDef

J1939DcmDM01BufferSize: EcucIntegerParamDef

J1939DcmDM01MaxDTCs: EcucIntegerParamDef

J1939DcmDM35BufferSize: EcucIntegerParamDef

EcucBooleanParamDef defaultValue = false

> min = 1 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1

> min = 1 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1

> min = 1 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1

min = 1 max = 65535

min = 1 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

min = 1 max = 255 defaultValue = 20 lowerMultiplicity = 0 upperMultiplicity = 1

min = 1 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 255 defaultValue = 10

+parameter

+parameter

+parameter

J1939DcmGenericDMxSupport: EcucBooleanParamDef defaultValue = false J1939DcmMaxTransmitRetries: EcucIntegerParamDef

J1939Dcm: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

J1939DcmConfigSet: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+container

J1939DcmGeneral: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

+container

72 of 114 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager

Manager for SAE J1939 AUTOSAR CP R22-11

> J1939DcmVersionInfoApi: EcucBooleanParamDef

J1939DcmMainFunctionPeriod: EcucFloatParamDef

> max = INF min = 0

VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-

This container contains the configuration parameters and sub

J1939DcmNode: EcucParamConfContainerDef

J1939DcmChannel: EcucParamConfContainerDef

J1939DcmProcessingConditions: EcucParamConfContainerDef

J1939DcmDspExternalSRDataElementClass: EcucChoiceContainerDef

lowerMultiplicity = 1 upperMultiplicity = \*

lowerMultiplicity = 1 upperMultiplicity = \*

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

containers of the AUTOSAR J1939Dcm module.

General <sup>1</sup> Contains the general configuration parameters of the module.

+subContainer

+subContainer

+subContainer

+subContainer

<span id="page-72-0"></span>10.2.1 **J1939Dcm**

**Post-Build Variant** 

**Supported Config** 

**Included Containers**

ConfigSet <sup>1</sup>

**Variants**

**Container** 

J1939Dcm-

J1939Dcm-

**Module Name** J1939Dcm

**Support** true

J1939DcmConfigSet: EcucParamConfContainerDef

lowerMultiplicity = 1 upperMultiplicity = 1

**SWS Item** [ECUC\_J1939Dcm\_00005]

**Description** The SAE J1939 Dcm module

**Name Multiplicity Scope / Dependency**

COMPILE

73 of 114 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager

This container defines the source of data in a provided port which shall be read respectively the target of data in a required

0..1 This container contains the configuration for mode arbitration

This container shall contain either one J1939DcmSubElementIn DataElementInstance OR J1939DcmDataElementInstance OR J1939DcmSubElementInImplDataElementInstance reference.

<span id="page-73-0"></span>10.2.2 **J1939DcmConfigSet**

**SWS Item** [ECUC\_J1939Dcm\_00009]

**Name** J1939DcmConfigSet

**Container** J1939Dcm

**Configuration Parameters**

**Included Containers**

J1939DcmDsp-ExternalSRData-ElementClass

J1939Dcm-Processing-Conditions

**Container** 

**Parent** 

74 of 114 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager

**Description** Contains the general configuration parameters of the module.

**Description** This container contains the configuration parameters and sub containers of the

port which shall be written.

functionality of the J1939Dcm

J1939DcmNode 1..\* Contains the parameters for the support of a logical J1939

AUTOSAR J1939Dcm module.

J1939DcmChannel 1..\* Contains the J1939DcmChannel parameters.

node.

**Container Name Multiplicity Scope / Dependency**

0..1

<span id="page-73-1"></span>10.2.3 **J1939DcmGeneral**

**Container Name** J1939DcmGeneral

**Parent Container** J1939Dcm

**Configuration Parameters**

**SWS Item** [ECUC\_J1939Dcm\_00001]

**SWS Item** [ECUC\_J1939Dcm\_00040]

**Parameter Name** J1939DcmCommonBufferSize

**Description** Size of common buffer (in Bytes). The buffer size should be as large as the

**Pre-compile time** X All Variants

Switches the development error detection and notification on or off.

true: detection and notification is enabled.

false: detection and notification is disabled.

**Pre-compile time** X All Variants

longest command or response message.

**Link time** --

<span id="page-74-0"></span>**Post-build time** --

**Parent Container** J1939DcmGeneral

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default value** --

**Value** false

**Post-Build Variant** 

**Value Configuration** 

**Class**

**Description**

**Range** 1 .. 65535

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** J1939DcmGeneral

**SWS Item** [ECUC\_J1939Dcm\_00041]

**Parameter Name** J1939DcmDM01BufferSize

**Value Configuration Class**

**SWS Item** [ECUC\_J1939Dcm\_00003]

**Parameter Name** J1939DcmDevErrorDetect

**Parent Container** J1939DcmGeneral

**Type** EcucBooleanParamDef

75 of 114 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager

**Link time** --

**Post-build time** --

**Description** Size of DM01 buffer (in Bytes). The buffer size should be as large as the

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: Shall be present if J1939DcmDmxSupport is set to J1939DCM\_DM01\_SUPPORT for at least one J1939DcmDiagnostic

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

scope: local

**SWS Item** [ECUC\_J1939Dcm\_00050]

**Parameter Name** J1939DcmDM01MaxDTCs

message.

**Parent Container** J1939DcmGeneral

**Type** EcucIntegerParamDef

<span id="page-75-0"></span>MessageSupport.

longest DM01 response message.

**Multiplicity** 0..1

**Default value** --

**Multiplicity** false

**Value** false

**Post-Build Variant** 

**Post-Build Variant** 

**Configuration Class**

**Value Configuration** 

**Scope / Dependency**

**Multiplicity** 0..1

**Range** 1 .. 255

**Default value** 20

**Post-Build Variant Value** false

**Value** 

**Class**

**Configuration** 

**Multiplicity** 

**Class**

**Range** 1 .. 65535

**Type** EcucIntegerParamDef

76 of 114 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Description** Configuration value of limitation of maximum DTCs to be reported in the DM01

dependency: Shall be present if J1939DcmDmxSupport is set to J1939DCM\_ DM01\_SUPPORT for at least one J1939DcmDiagnosticMessageSupport.

**Description** Size of DM35 buffer (in Bytes). The buffer size should be as large as the

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

Switches the support for all DMx messages that are not directly implemented in J1939Dcm. True: Unsupported DMx messages are handled by a CDD. False:

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

longest DM35 response message.

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_J1939Dcm\_00073]

**Parameter Name** J1939DcmDM35BufferSize

**Parent Container** J1939DcmGeneral

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Default value** --

**Multiplicity** false

**Value** false

**Scope / Dependency** scope: local

**Parent Container** J1939DcmGeneral

**Type** EcucBooleanParamDef

**SWS Item** [ECUC\_J1939Dcm\_00081]

**Parameter Name** J1939DcmGenericDMxSupport

**Post-Build Variant** 

**Post-Build Variant** 

**Configuration Class**

**Value Configuration** 

**Multiplicity** 

**Class**

**Description**

**Multiplicity** 1

**Default value** false

**Post-Build** false

**Range** 1 .. 65535

77 of 114 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager

Unsupported DMx messages are ignored/rejected.

VARIANT-LINK-TIME, VARIANT-POST-

**Pre-compile time** X All Variants

**time** <sup>X</sup> VARIANT-PRE-COMPILE

BUILD

**Link time** --

**Post-build time** --

**Description** Call cycle in seconds of J1939Dcm\_MainFunction.

**Pre-compile** 

**SWS Item** [ECUC\_J1939Dcm\_00006]

**Parent Container** J1939DcmGeneral

**Type** EcucIntegerParamDef

**Parameter Name** J1939DcmMaxDTCsPerMainFunction

cycle.

**Link time** X

**Post-build time** --

**Variant Value**

**Configuration** 

**Dependency** scope: local

**Multiplicity** 1

**Default value** --

**Value Configuration** 

**Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Range** 1 .. 255

**Default value** --

**Post-Build Variant Multiplicity** false

**Range** ]0 .. INF[

**SWS Item** [ECUC\_J1939Dcm\_00004]

**Parent Container** J1939DcmGeneral

**Type** EcucFloatParamDef

**Parameter Name** J1939DcmMainFunctionPeriod

**Value** 

**Class**

**Scope /** 

78 of 114 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager

**Description** Maximum threshold of DTCs filtered in a single MainFunction

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** J1939DcmGeneral

**Type** EcucIntegerParamDef

**Multiplicity** 0..1

**Range** 1 .. 255

**Default value** --

**Multiplicity** false

**Post-Build Variant Value** false

**Multiplicity Configuration** 

**Value Configuration Class**

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_J1939Dcm\_00008]

**Parent Container** J1939DcmGeneral

**Parameter Name** J1939DcmMaxRatiosPerMainFunction

**Post-Build Variant** 

**Class**

**SWS Item** [ECUC\_J1939Dcm\_00007]

**Parameter Name** J1939DcmMaxFreezeFramesPerMainFunction

Function cycle.

**Description** Maximum threshold of FreezeFrames filtered in a single Main

**Multiplicity Configuration** 

**Value Configuration Class**

**Class**

79 of 114 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager

**Description** Maximum threshold of Ratios filtered in a single MainFunction

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

<span id="page-79-0"></span>**Post-build time** --

**Description** Maximum number of retries to send a diagnostic message in case PduR\_ J1939DcmTransmit returns E\_NOT\_OK.

cycle.

**Multiplicity** 0..1

**Range** 1 .. 255

**Default value** --

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** J1939DcmGeneral

**Type** EcucIntegerParamDef

**SWS Item** [ECUC\_J1939Dcm\_00088]

**Parameter Name** J1939DcmMaxTransmitRetries

**Multiplicity Configuration** 

**Value Configuration Class**

**Multiplicity** 1

**Range** 0 .. 255

**Default value** 10

**Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_J1939Dcm\_00002]

**Post-Build Variant** 

**Value Configuration** 

**Class**

**Class**

**Type** EcucIntegerParamDef

80 of 114 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Parameter Name** J1939DcmVersionInfoApi

**Type** EcucBooleanParamDef

**Description** Pre-processor switch for enabling version info API support.

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Parent Container** J1939DcmGeneral

**Multiplicity** 1

**Default value** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**No Included Containers**

81 of 114 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager

+parameter

ComMChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 256

EcucEnumerationLiteralDef

J1939DCM\_J1922: EcucEnumerationLiteralDef

J1939DCM\_J1939\_NETWORK\_1: EcucEnumerationLiteralDef

J1939DCM\_J1939\_NETWORK\_2: EcucEnumerationLiteralDef

J1939DCM\_ISO9141: EcucEnumerationLiteralDef

J1939DCM\_J1850: EcucEnumerationLiteralDef

J1939DCM\_OTHER: EcucEnumerationLiteralDef

J1939DCM\_J1939\_NETWORK\_3: EcucEnumerationLiteralDef

J1939DCM\_J1939\_NETWORK\_4: EcucEnumerationLiteralDef

J1939DCM\_PROPRIETARY\_NETWORK\_1: EcucEnumerationLiteralDef

J1939DCM\_PROPRIETARY\_NETWORK\_2: EcucEnumerationLiteralDef

J1939DcmChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

J1939DcmComMChannelRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1 requiresSymbolicNameValue = true

EcucEnumerationParamDef J1939DCM\_J1587:

+literal

+literal

+literal

+literal

+destination

+literal

+literal

+literal

+literal

+literal

+literal

+literal

J1939DcmBusType:

+reference

+parameter

<span id="page-81-0"></span>10.2.4 **J1939DcmChannel**

**Configuration Parameters**

**SWS Item** [ECUC\_J1939Dcm\_00011]

**Description** Contains the J1939DcmChannel parameters.

**Container Name** J1939DcmChannel

**Parent Container** J1939DcmConfigSet

**SWS Item** [ECUC\_J1939Dcm\_00039]

**Parameter Name** J1939DcmBusType

**Parent Container** J1939DcmChannel

82 of 114 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager

Manager for SAE J1939 AUTOSAR CP R22-11

> ComMChannelId: EcucIntegerParamDef symbolicNameValue = true max = 255 min = 0

Identifies the J1939 Network #1, Primary Vehicle Network communication port.

Identifies the J1939 Network #2

Identifies the J1939 Network #3

Identifies the J1939 Network #4

Identifies the Proprietary Network #1

Identifies the Proprietary Network #2

communication port.

communication port.

communication port.

communication port.

communication port.

Port" communication port.

J1939DCM\_OTHER Identifies the "Other, Manufacture Specified

J1939DCM\_ISO9141 Identifies the ISO 9141 communications port.

J1939DCM\_J1587 Identifies the J1587 communication port.

J1939DCM\_J1850 Identifies the J1850 communication port.

J1939DCM\_J1922 Identifies the J1922 communication port.

**Description** Identifies the communication port

J1939DCM\_J1939\_ NETWORK\_1

J1939DCM\_J1939\_ NETWORK\_2

J1939DCM\_J1939\_ NETWORK\_3

J1939DCM\_J1939\_ NETWORK\_4

NETWORK\_1

NETWORK\_2

**SWS Item** [ECUC\_J1939Dcm\_00038]

**Parent Container** J1939DcmChannel

**Parameter Name** J1939DcmComMChannelRef

**Description** Reference to the ComMChannel.

**Type** Symbolic name reference to ComMChannel

J1939DCM\_PROPRIETARY\_

J1939DCM\_PROPRIETARY\_

**Link time** --

**Post-build time** --

**Type** EcucEnumerationParamDef

**Multiplicity** 1

**Range**

**Post-Build Variant Value** false

**Value** 

**Class**

**Scope /** 

**Configuration** 

**Dependency** scope: local

**Multiplicity** 1

83 of 114 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**No Included Containers**

84 of 114 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager

J1939DcmChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

J1939DcmRxPduId: EcucIntegerParamDef

J1939DcmTxPduId: EcucIntegerParamDef

J1939DcmRxPduRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

J1939DcmTxPduRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

min = 0 max = 65535 symbolicNameValue = true

min = 0 max = 65535 symbolicNameValue = true

+reference

+parameter

+destination

+reference

+parameter

J1939NmNodeId: EcucIntegerParamDef min = 0 max = 255 symbolicNameValue = true

J1939NmNode: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+destination

+destination

+reference

J1939DcmTxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

J1939DcmDiagnosticMessageSupportChannelRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

DemUserDefinedMemory: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 30

+parameter

J1939DcmRxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

J1939RmDcmUser: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

DemClient: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 255

J1939DcmGenericDMxCopyTxDataFunction: EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = 1

J1939DcmGenericDMxStartOfReceptionFunction: EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = 1

J1939DcmGenericDMxRxIndicationFunction: EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = 1

J1939DcmNmNodeRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1 requiresSymbolicNameValue = true

J1939DcmSPNsInDataStream: EcucIntegerParamDef lowerMultiplicity = 0 upperMultiplicity = \* min = 0 max = 524287

+parameter

+reference

+reference

J1939DcmDiagnosticMessageSupport: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

J1939DcmServiceOnlyDTCsMemoryDestinationRef: EcucReferenceDef

J1939DcmNodeRmUserRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1 requiresSymbolicNameValue = true

J1939DcmDemClientRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1 requiresSymbolicNameValue = true J1939DcmGenericDMxRequestFunction: EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

+reference

+reference

+subContainer

J1939DcmGenericDMxTxConfirmationFunction: EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = 1

J1939DcmGenericDMxCopyRxDataFunction: EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

+subContainer

+subContainer

+destination

+destination

J1939DcmNode: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

85 of 114 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager

Manager for SAE J1939 AUTOSAR CP R22-11

> Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

+destination

<span id="page-85-0"></span>10.2.5 **J1939DcmNode**

**Container Name** J1939DcmNode

**Configuration Parameters**

**Multiplicity** 0..1

**Default value** --

**Regular Expression** --

**Multiplicity** false

**Value** false

**Scope / Dependency** scope: local

**Parent Container** J1939DcmNode

**SWS Item** [ECUC\_J1939Dcm\_00083]

**Parameter Name** J1939DcmGenericDMxCopyTxDataFunction

GenericDMxSupport is enabled.

**Post-Build Variant** 

**Post-Build Variant** 

**Configuration Class**

**Value Configuration** 

**Multiplicity** 

**Class**

**Description**

**Parent Container** J1939DcmConfigSet

**Parent Container** J1939DcmNode

**Type** EcucFunctionNameDef

**SWS Item** [ECUC\_J1939Dcm\_00010]

**SWS Item** [ECUC\_J1939Dcm\_00086]

**Parameter Name** J1939DcmGenericDMxCopyRxDataFunction

**Description** Contains the parameters for the support of a logical J1939 node.

**Description** Provides part of the data of an unsupported DMx message. Required if J1939DcmGenericDMxSupport is enabled.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

Requests to provide part of the data of an unsupported DMx message, following a call to J1939Dcm\_GenericDMxTransmit. Required if J1939Dcm

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

86 of 114 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager

**Multiplicity** 0..1

**Default value** --

**Regular Expression** --

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Multiplicity Configuration** 

**Class**

**Value** 

**Class**

**Scope /** 

**Configuration** 

**Dependency** scope: local

**Parent Container** J1939DcmNode

**Type** EcucFunctionNameDef

**Multiplicity** 0..1

**Default value** --

**Regular Expression** --

**Multiplicity** false

**Value** false

**Post-Build Variant** 

**Post-Build Variant** 

**Configuration Class**

**Multiplicity** 

**SWS Item** [ECUC\_J1939Dcm\_00082]

**Parameter Name** J1939DcmGenericDMxRequestFunction

**Type** EcucFunctionNameDef

87 of 114 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager

**Link time** --

**Post-build time** --

**Value Configuration Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Description** Indicates the reception of a request for an unsupported DMx message.

Required if J1939DcmGenericDMxSupport is enabled.

**Class Link time** --

**Parameter Name** J1939DcmGenericDMxRxIndicationFunction

**Scope / Dependency** scope: local

**Parent Container** J1939DcmNode

**Type** EcucFunctionNameDef

**Multiplicity** 0..1

**Default value** --

**Regular Expression** --

**Multiplicity** false

**Value** false

**Post-Build Variant** 

**Post-Build Variant** 

**Configuration Class**

**Value Configuration** 

**Scope / Dependency** scope: local

**Parent Container** J1939DcmNode

**Type** EcucFunctionNameDef

**Multiplicity** 0..1

**Default value** --

**SWS Item** [ECUC\_J1939Dcm\_00085]

**Parameter Name** J1939DcmGenericDMxStartOfReceptionFunction

**Multiplicity** 

**Class**

**SWS Item** [ECUC\_J1939Dcm\_00087]

**Post-build time** --

**Description** Confirms complete reception of an unsupported DMx message. Required if J1939DcmGenericDMxSupport is enabled.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Description** Indicates reception of an unsupported DMx message. Required if J1939DcmGenericDMxSupport is enabled.

88 of 114 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Description** Confirms transmission of an unsupported DMx message. Required if J1939DcmGenericDMxSupport is enabled.

**Regular Expression** --

**Multiplicity** false

**Value** false

**Scope / Dependency** scope: local

**Parent Container** J1939DcmNode

**Type** EcucFunctionNameDef

**Multiplicity** 0..1

**Default value** --

**Regular Expression** --

**Multiplicity** false

**Value** false

**Scope / Dependency** scope: local

**Post-Build Variant** 

**Post-Build Variant** 

**Configuration Class**

**Value Configuration** 

**Multiplicity** 

**Class**

**SWS Item** [ECUC\_J1939Dcm\_00084]

**Parameter Name** J1939DcmGenericDMxTxConfirmationFunction

**Post-Build Variant** 

**Post-Build Variant** 

**Configuration Class**

**Value Configuration** 

**Multiplicity** 

**Class**

89 of 114 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**SWS Item** [ECUC\_J1939Dcm\_00047]

**Parent Container** J1939DcmNode

**Type** EcucIntegerParamDef

**Multiplicity** 0..\*

**Default value** --

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration** 

**Class**

**Range** 0 .. 524287

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_J1939Dcm\_00072]

**Description** Reference to the corresponding Dem Client.

**Pre-compile** 

**Link time** X

**Post-build time** --

**Type** Symbolic name reference to DemClient

**Parameter Name** J1939DcmDemClientRef

**Parent Container** J1939DcmNode

**Parameter Name** J1939DcmSPNsInDataStream

**Description** Defines the SPNs available in data stream for use in DM24.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

90 of 114 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager

**time** <sup>X</sup> VARIANT-PRE-COMPILE

BUILD

VARIANT-LINK-TIME, VARIANT-POST-

VARIANT-LINK-TIME, VARIANT-POST-

<span id="page-90-0"></span>**SWS Item** [ECUC\_J1939Dcm\_00013]

**Description** Reference to the corresponding J1939Nm node.

**Type** Symbolic name reference to J1939NmNode

**Pre-compile** 

**SWS Item** [ECUC\_J1939Dcm\_00049]

**Parameter Name** J1939DcmNodeRmUserRef

**Parent Container** J1939DcmNode

**Link time** X

**Post-build time** --

**Description** Reference to the J1939RmUser used by J1939Dcm.

**Type** Symbolic name reference to J1939RmDcmUser

**Parameter Name** J1939DcmServiceOnlyDTCsMemoryDestinationRef

**time** <sup>X</sup> VARIANT-PRE-COMPILE

BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Parameter Name** J1939DcmNmNodeRef

**Parent Container** J1939DcmNode

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_J1939Dcm\_00051]

**Parent Container** J1939DcmNode

**Multiplicity** 0..1

**Value Configuration Class**

**Value Configuration** 

**Class**

91 of 114 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager

**Description** Reference to the user defined memory used for the Service Only DTCs

handled by DM53, DM54, and DM55.

**Type** Symbolic name reference to DemUserDefinedMemory

**Pre-compile time** X All Variants

dependency: The referenced event memory shall be assigned to the Dem EventMemorySet of the DemClient referenced by J1939DcmDemClientRef.

message support

**Link time** --

**Post-build time** --

Support 1..\* Contains parameters to configure the diagnostic

DemUserDefinedMemory is changed to DemEventMemory. If the RFC#72884 is

Remark for implementation: According to RFC#72884, the reference to

scope: local

**Container Name Multiplicity Scope / Dependency**

**Post-Build Variant Value** false

**Value** 

**Class**

**Scope / Dependency**

**Configuration** 

**Included Containers**

J1939DcmDiagnosticMessage-

implemented, this should be renamed.

92 of 114 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager

J1939DcmDiagnosticMessageSupport: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

J1939DCM\_DM01\_SUPPORT: EcucEnumerationLiteralDef

J1939DcmDmxSupport: EcucEnumerationParamDef

> J1939DCM\_DM03\_SUPPORT: EcucEnumerationLiteralDef

> J1939DCM\_DM05\_SUPPORT: EcucEnumerationLiteralDef

> J1939DCM\_DM07\_SUPPORT: EcucEnumerationLiteralDef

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

J1939DCM\_DM09\_SUPPORT: EcucEnumerationLiteralDef

J1939DCM\_DM11\_SUPPORT: EcucEnumerationLiteralDef

J1939DCM\_DM13\_SUPPORT: EcucEnumerationLiteralDef

J1939DCM\_DM15\_SUPPORT: EcucEnumerationLiteralDef

J1939DCM\_DM17\_SUPPORT: EcucEnumerationLiteralDef

J1939DCM\_DM19\_SUPPORT: EcucEnumerationLiteralDef

J1939DCM\_DM21\_SUPPORT: EcucEnumerationLiteralDef J1939DCM\_DM23\_SUPPORT: EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

J1939DCM\_DM25\_SUPPORT: EcucEnumerationLiteralDef

J1939DCM\_DM27\_SUPPORT: EcucEnumerationLiteralDef

J1939DCM\_DM29\_SUPPORT: EcucEnumerationLiteralDef J1939DCM\_DM31\_SUPPORT: EcucEnumerationLiteralDef

J1939DCM\_DM35\_SUPPORT: EcucEnumerationLiteralDef

J1939DCM\_DM37\_SUPPORT: EcucEnumerationLiteralDef

J1939DCM\_DM39\_SUPPORT: EcucEnumerationLiteralDef J1939DCM\_DM41\_SUPPORT: EcucEnumerationLiteralDef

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

J1939DCM\_DM43\_SUPPORT: EcucEnumerationLiteralDef

J1939DCM\_DM45\_SUPPORT: EcucEnumerationLiteralDef

J1939DCM\_DM47\_SUPPORT: EcucEnumerationLiteralDef

J1939DCM\_DM49\_SUPPORT: EcucEnumerationLiteralDef

J1939DCM\_DM51\_SUPPORT: EcucEnumerationLiteralDef

J1939DCM\_DM53\_SUPPORT: EcucEnumerationLiteralDef

J1939DCM\_DM55\_SUPPORT: EcucEnumerationLiteralDef

J1939DCM\_DM57\_SUPPORT: EcucEnumerationLiteralDef

+destination

J1939DcmDiagnosticMessageModeRuleRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

+reference

+parameter

J1939DCM\_DM33\_SUPPORT: EcucEnumerationLiteralDef

J1939DCM\_DM02\_SUPPORT: EcucEnumerationLiteralDef

J1939DCM\_DM04\_SUPPORT: EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

+literal

J1939DCM\_DM06\_SUPPORT: EcucEnumerationLiteralDef

J1939DCM\_DM08\_SUPPORT: EcucEnumerationLiteralDef

J1939DCM\_DM10\_SUPPORT: EcucEnumerationLiteralDef

J1939DCM\_DM12\_SUPPORT: EcucEnumerationLiteralDef

J1939DCM\_DM14\_SUPPORT: EcucEnumerationLiteralDef

J1939DCM\_DM16\_SUPPORT: EcucEnumerationLiteralDef

J1939DCM\_DM18\_SUPPORT: EcucEnumerationLiteralDef

J1939DCM\_DM20\_SUPPORT: EcucEnumerationLiteralDef

J1939DCM\_DM22\_SUPPORT: EcucEnumerationLiteralDef

J1939DCM\_DM24\_SUPPORT: EcucEnumerationLiteralDef

J1939DCM\_DM26\_SUPPORT: EcucEnumerationLiteralDef J1939DCM\_DM28\_SUPPORT: EcucEnumerationLiteralDef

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

J1939DCM\_DM30\_SUPPORT: EcucEnumerationLiteralDef J1939DCM\_DM32\_SUPPORT: EcucEnumerationLiteralDef

J1939DCM\_DM34\_SUPPORT: EcucEnumerationLiteralDef J1939DCM\_DM36\_SUPPORT: EcucEnumerationLiteralDef

J1939DCM\_DM38\_SUPPORT: EcucEnumerationLiteralDef J1939DCM\_DM40\_SUPPORT: EcucEnumerationLiteralDef

J1939DCM\_DM42\_SUPPORT: EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

+literal

J1939DCM\_DM44\_SUPPORT: EcucEnumerationLiteralDef

J1939DCM\_DM46\_SUPPORT: EcucEnumerationLiteralDef

J1939DCM\_DM48\_SUPPORT: EcucEnumerationLiteralDef

J1939DCM\_DM50\_SUPPORT: EcucEnumerationLiteralDef

J1939DCM\_DM52\_SUPPORT: EcucEnumerationLiteralDef

J1939DCM\_DM54\_SUPPORT: EcucEnumerationLiteralDef

J1939DCM\_DM56\_SUPPORT: EcucEnumerationLiteralDef

93 of 114 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager

+literal

+literal

+literal

+literal

+literal

+literal

J1939DcmModeRule: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

<span id="page-93-0"></span>10.2.6 **J1939DcmDiagnosticMessageSupport**

**Description** Contains parameters to configure the diagnostic message support

**Description** This parameter is used to identify the actual DMx message.

SUPPORT DM01: Active Diagnostic Trouble Codes

Codes

SUPPORT DM04: Freeze Frame Parameters

SUPPORT DM05: Diagnostic Readiness 1

SUPPORT DM06: Emission Related Pending DTCs

SUPPORT DM09: Oxygen Sensor Test Results

Monitored Test

Monitored Systems

Test Identifiers Support

J1939DCM\_DM11\_ DM11: Diagnostic Data Clear/Reset for Active

DM02: Previously Active Diagnostic Trouble

DM03: Diagnostic Data Clear/Reset for

DM07: Command Non-continuously

DM08: Test Results for Non-continuously

DM10: Non-continuously Monitored System

Previously Active DTCs

**Container Name** J1939DcmDiagnosticMessageSupport

**Parent Container** J1939DcmDiagnosticMessageSupport

J1939DCM\_DM01\_

J1939DCM\_DM02\_

J1939DCM\_DM03\_

J1939DCM\_DM04\_

J1939DCM\_DM05\_

J1939DCM\_DM06\_

J1939DCM\_DM07\_

J1939DCM\_DM08\_

J1939DCM\_DM09\_

J1939DCM\_DM10\_

SUPPORT

SUPPORT

SUPPORT

SUPPORT

SUPPORT

**SWS Item** [ECUC\_J1939Dcm\_00014]

<span id="page-93-1"></span>**SWS Item** [ECUC\_J1939Dcm\_00042]

**Type** EcucEnumerationParamDef

**Parameter Name** J1939DcmDmxSupport

**Parent Container** J1939DcmNode

**Configuration Parameters**

**Multiplicity** 1

**Range**

94 of 114 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager

DM22: Individual Clear/Reset of Active and

DM23: Emission Related Previously Active

Previously Active DTC

SUPPORT DTCs

SUPPORT DM12: Emissions Related Active DTCs

SUPPORT DM13: Stop Start Broadcast

SUPPORT DM14: Memory Access Request

SUPPORT DM15: Memory Access Response

SUPPORT DM16: Binary Data Transfer

SUPPORT DM19: Calibration Information

SUPPORT DM20: Monitor Performance Ratio

DTCs

SUPPORT DM25: Expanded Freeze Frame

SUPPORT DM26: Diagnostic Readiness 3

SUPPORT DM27: All Pending DTCs

SUPPORT DM28: Permanent DTCs

SUPPORT DM29: Regulated DTC Counts

J1939DCM\_DM31\_ DM31: DTC to Lamp Association

SUPPORT DM30: Scaled Test Results

SUPPORT DM21: Diagnostic Readiness 2

SUPPORT DM17: Boot Load Data

SUPPORT DM18: Data Security

SUPPORT DM24: SPN Support

J1939DCM\_DM12\_

J1939DCM\_DM13\_

J1939DCM\_DM14\_

J1939DCM\_DM15\_

J1939DCM\_DM16\_

J1939DCM\_DM17\_

J1939DCM\_DM18\_

J1939DCM\_DM19\_

J1939DCM\_DM20\_

J1939DCM\_DM21\_

J1939DCM\_DM22\_

J1939DCM\_DM23\_

J1939DCM\_DM24\_

J1939DCM\_DM25\_

J1939DCM\_DM26\_

J1939DCM\_DM27\_

J1939DCM\_DM28\_

J1939DCM\_DM29\_

J1939DCM\_DM30\_

SUPPORT

SUPPORT

95 of 114 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager

DM32: Regulated Exhaust Emission Level

DM36: Harmonized Roadworthiness - Vehicle

DM37: Harmonized Roadworthiness - System

DM38: Harmonized Global Regulation

DM39: Harmonized Cumulative Continuous Malfunction Indicator - System (HCMI)

DM33: Emission Increasing Auxiliary Emission Control Device Active Time

Exceedance

SUPPORT DM34: NTE Status

SUPPORT iDM35: Immediate Fault Status

SUPPORT DM41: DTCs - A, Pending

SUPPORT DM44: DTCs - B1, Pending

SUPPORT DM47: DTCs - B2, Pending

(HRWV)

(HRWS)

Description (HGRD)

SUPPORT DM40: Harmonized B1 Failure Counts (HB1C)

SUPPORT DM42: DTCs - A, Confirmed and Active

SUPPORT DM45: DTCs - B1, Confirmed and Active

SUPPORT DM48: DTCs - B2, Confirmed and Active

SUPPORT DM49: DTCs - B2, Previously Active

J1939DCM\_DM51\_ DM51: DTCs - C, Confirmed and Active

SUPPORT DM46: DTCs - B1, Previously Active

SUPPORT DM43: DTCs - A, Previously Active

SUPPORT

SUPPORT

SUPPORT

SUPPORT

SUPPORT

SUPPORT

SUPPORT

J1939DCM\_DM32\_

J1939DCM\_DM33\_

J1939DCM\_DM34\_

J1939DCM\_DM35\_

J1939DCM\_DM36\_

J1939DCM\_DM37\_

J1939DCM\_DM38\_

J1939DCM\_DM39\_

J1939DCM\_DM40\_

J1939DCM\_DM41\_

J1939DCM\_DM42\_

J1939DCM\_DM43\_

J1939DCM\_DM44\_

J1939DCM\_DM45\_

J1939DCM\_DM46\_

J1939DCM\_DM47\_

J1939DCM\_DM48\_

J1939DCM\_DM49\_

J1939DCM\_DM50\_

96 of 114 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager

SUPPORT DM50: DTCs - C, Pending

DM56: Engine Emissions Certification

VARIANT-PRE-COMPILE, VARIANT-POST-

VARIANT-PRE-COMPILE, VARIANT-POST-

SUPPORT DM52: DTCs - C, Previously Active

SUPPORT DM53: Active Service Only DTCs

SUPPORT DM55: Clear All Service Only DTCs

SUPPORT DM57: OBD Information

**Pre-compile time** X All Variants

**Description** Reference to a J1939DcmModeRule which controls the execution of a

SUPPORT DM54: Previously Active Service Only DTCs

Information

SUPPORT

J1939DCM\_DM52\_

J1939DCM\_DM53\_

J1939DCM\_DM54\_

J1939DCM\_DM55\_

J1939DCM\_DM56\_

J1939DCM\_DM57\_

**Link time** --

**Post-build time** --

**Parameter Name** J1939DcmDiagnosticMessageModeRuleRef

DiagnosticMessage.

**Parent Container** J1939DcmDiagnosticMessageSupport

**Type** Reference to J1939DcmModeRule

**Pre-compile** 

**Pre-compile** 

**time** <sup>X</sup>

**Post-build time** --

**time** <sup>X</sup>

SUPPORT

**SWS Item** [ECUC\_J1939Dcm\_00070]

**Post-Build Variant Value** false

**Value** 

**Class**

**Scope /** 

**Configuration** 

**Dependency** scope: local

**Multiplicity** 0..1

**Multiplicity** false

**Post-Build Variant Value** false

**Post-Build Variant** 

**Configuration Class**

**Value Configuration** 

**Multiplicity** 

**Class**

97 of 114 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager

**Link time** X VARIANT-LINK-TIME

BUILD

BUILD

**Link time** X VARIANT-LINK-TIME

**Description** Reference to J1939DcmChannel for which this diagnostic message is

**Pre-compile time** X VARIANT-PRE-COMPILE

Contains parameters to configure the J1939DcmRxPdu.

Contains parameters to configure the J1939DcmTxPdu.

This PDU consumes meta data items of type CAN\_ID\_32 for PDUs received from CanIf, and of type SOURCE\_ADDRESS\_16, TARGET\_ ADDRESS\_16, and PRIORITY\_8 for PDUs received from J1939Tp.

This PDU produces meta data items of type CAN\_ID\_32 for PDUs transmitted via CanIf, and of type SOURCE\_ADDRESS\_16, TARGET\_ ADDRESS\_16, and PRIORITY\_8 for PDUs transmitted via J1939Tp.

**Link time** X VARIANT-LINK-TIME, VARIANT-POST-BUILD

**Post-build time** --

**Parameter Name** J1939DcmDiagnosticMessageSupportChannelRef

**Post-build time** --

**Parent Container** J1939DcmDiagnosticMessageSupport

supported.

**Type** Reference to J1939DcmChannel

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Value** false

**Scope / Dependency** scope: local

<span id="page-97-0"></span>10.2.7 **J1939DcmRxPdu**

**Name** J1939DcmRxPdu

**SWS Item** [ECUC\_J1939Dcm\_00046]

**Parent** J1939DcmDiagnosticMessageSupport

**Name Multiplicity Scope / Dependency**

**Post-Build Variant** 

**Value Configuration** 

**Included Containers**

**Container** 

J1939Dcm-RxPdu 0..1

J1939Dcm-TxPdu 0..1

**Container** 

**Class**

**SWS Item** [ECUC\_J1939Dcm\_00048]

98 of 114 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager

Contains parameters to configure the J1939DcmRxPdu.

**Description** The I-PDU identifier used for communication with PduR.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** --

**Post-build time** --

**Description** Reference to the global Pdu element in the Ecuc module.

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

PRIORITY\_8 for PDUs received from J1939Tp.

**SWS Item** [ECUC\_J1939Dcm\_00016]

**Parameter Name** J1939DcmRxPduId

**Parent Container** J1939DcmRxPdu

This PDU consumes meta data items of type CAN\_ID\_32 for PDUs received from CanIf, and of type SOURCE\_ADDRESS\_16, TARGET\_ADDRESS\_16, and

**Container**

**Description**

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

**SWS Item** [ECUC\_J1939Dcm\_00017]

**Parameter Name** J1939DcmRxPduRef

**Parent Container** J1939DcmRxPdu

**Type** Reference to Pdu

**Scope / Dependency** scope: local

99 of 114 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager

**No Included Containers**

**Container** 

**Description**

**Parent** 

<span id="page-99-0"></span>10.2.8 **J1939DcmTxPdu**

**Name** J1939DcmTxPdu

**Configuration Parameters**

**Multiplicity** 1

**Default value** --

**Value Configuration Class**

**Post-Build Variant Value** false

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**SWS Item** [ECUC\_J1939Dcm\_00043]

**Parameter Name** J1939DcmTxPduRef

**Parent Container** J1939DcmTxPdu

**SWS Item** [ECUC\_J1939Dcm\_00045]

**Container** J1939DcmDiagnosticMessageSupport

**SWS Item** [ECUC\_J1939Dcm\_00044]

**Parameter Name** J1939DcmTxPduId

**Parent Container** J1939DcmTxPdu

Contains parameters to configure the J1939DcmTxPdu.

PRIORITY\_8 for PDUs transmitted via J1939Tp.

**Description** The I-PDU identifier used to identify the Tx message.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

This PDU produces meta data items of type CAN\_ID\_32 for PDUs transmitted via CanIf, and of type SOURCE\_ADDRESS\_16, TARGET\_ADDRESS\_16, and

100 of 114 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager

**Description** Reference to the global Pdu element in the Ecuc module.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

J1939DCM\_AND: EcucEnumerationLiteralDef J1939DCM\_OR: EcucEnumerationLiteralDef

J1939DcmModeRuleNrcValue: EcucIntegerParamDef lowerMultiplicity = 0 upperMultiplicity = 1 min = 1 max = 255

J1939DCM\_EQUALS: EcucEnumerationLiteralDef

J1939DCM\_GREATER\_THAN: EcucEnumerationLiteralDef J1939DCM\_GREATER\_OR\_EQUAL: EcucEnumerationLiteralDef

+literal

+literal +literal

+literal

+parameter

+literal

J1939DcmSwcModeRef: EcucInstanceReferenceDef

+literal

+literal +literal

destinationContext = ROOT-SW-COMPOSITION-PROTOTYPE SW-COMPONENT-PROTOTYPE P-PORT-PROTOTYPE MODE-DECLARATION-GROUP-PROTOTYPE J1939DcmBswModeRef: EcucInstanceReferenceDef

> J1939DcmDspExternalSRDataElementClass: EcucChoiceContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

> > +parameter

+subContainer

J1939DcmSwcSRDataElementPrimitive: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1 J1939DcmSwcSRDataElementArray: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+choice

+choice

**Post-build time** X VARIANT-POST-BUILD

J1939DCM\_EQUALS\_NOT: EcucEnumerationLiteralDef

J1939DCM\_LESS\_OR\_EQUAL: EcucEnumerationLiteralDef J1939DCM\_LESS\_THAN: EcucEnumerationLiteralDef

J1939DcmSwcSRDataElementPrimitiveValue: EcucIntegerParamDef

J1939DcmSwcSRDataElementArrayElement: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

J1939DcmSwcSRDataElementArrayElementIndex: EcucIntegerParamDef J1939DcmSwcSRDataElementArrayElementValue: EcucIntegerParamDef

+parameter +parameter

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**No Included Containers**

+subContainer

+subContainer

J1939DcmProcessingConditions: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**Parent** 

**Type** Reference to Pdu

**Scope / Dependency** scope: local

J1939DcmLogicalOperator: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

J1939DcmArgumentRef: EcucChoiceReferenceDef upperMultiplicity = \* lowerMultiplicity = 1 requiresIndex = true

J1939DcmConditionType: EcucEnumerationParamDef lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1 destinationType = MODE-DECLARATION

lowerMultiplicity = 0 upperMultiplicity = 1 destinationType = MODE-DECLARATION destinationContext = MODE-DECLARATION-GROUP-PROTOTYPE

J1939DcmSwcSRDataElementRef: EcucReferenceDef upperMultiplicity = 1 lowerMultiplicity = 0

+destination +reference

J1939DcmSwcSRDataElementValue: EcucChoiceContainerDef

+subContainer

<span id="page-100-0"></span>10.2.9 **J1939DcmProcessingConditions**

**SWS Item** [ECUC\_J1939Dcm\_00052]

**Container** J1939DcmConfigSet

**Configuration Parameters**

**Container Name** J1939DcmProcessingConditions

J1939Dcm

J1939DcmModeCondition: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+destination

+destination

+reference

+reference

+reference

+parameter

+parameter

J1939DcmModeRule: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

101 of 114 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager

**Description** This container contains the configuration for mode arbitration functionality of the

This container contains the configuration of a mode condition or an environmental conditions which can be used as argument in J1939Dcm

Please note that the J1939Dcm acts as well as mode manager. Therefore the references J1939DcmSwcModeRef or one J1939Dcm BswModeRef might point to provided ModeDeclarationGroupPrototypes of the J1939Dcm itself as well as to provided ModeDeclarationGroup

Ref only the J1939DcmConditionType J1939DCM\_EQUALS or

This container contains the configuration of a mode rule which represents a logical expression with J1939DcmModeConditions or

Prototypes of other Bsw Modules or software components.

J1939DCM\_EQUALS\_NOT are applicable.

other J1939DcmModeRules as arguments.

ConditionType are possible.

One J1939DcmModeCondition shall contain either one J1939DcmSwc ModeRef or one J1939DcmBswModeRef or one J1939DcmSwcSRData

In case of a configured J1939DcmSwcModeRef or J1939DcmBswMode

In case of J1939DcmSwcSRDataElementRef all literals of J1939Dcm

All arguments are processed with the operator defined by DcmLogical Operator, for instance: Argument\_A AND Argument\_B AND Argument\_

**Included Containers**

**Name Multiplicity Scope / Dependency**

ModeRules.

ElementRef.

C

<span id="page-101-0"></span>10.2.10 **J1939DcmModeCondition**

**SWS Item** [ECUC\_J1939Dcm\_00071]

**Name** J1939DcmModeCondition

**Container** J1939DcmProcessingConditions

components.

applicable.

are possible.

**Container** 

J1939Dcm-Mode-Condition

J1939Dcm-ModeRule 1..\*

**Container** 

**Description**

**Parent** 

1..\*

102 of 114 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager

This container contains the configuration of a mode condition or an environmental

One J1939DcmModeCondition shall contain either one J1939DcmSwcModeRef or

In case of a configured J1939DcmSwcModeRef or J1939DcmBswModeRef only the J1939DcmConditionType J1939DCM\_EQUALS or J1939DCM\_EQUALS\_NOT are

In case of J1939DcmSwcSRDataElementRef all literals of J1939DcmConditionType

conditions which can be used as argument in J1939DcmModeRules.

one J1939DcmBswModeRef or one J1939DcmSwcSRDataElementRef. Please note that the J1939Dcm acts as well as mode manager. Therefore the references J1939DcmSwcModeRef or one J1939DcmBswModeRef might point to provided ModeDeclarationGroupPrototypes of the J1939Dcm itself as well as to provided ModeDeclarationGroupPrototypes of other Bsw Modules or software

**Configuration Parameters**

**Multiplicity** 1

**Range**

**Class**

**Description**

**Multiplicity** 0..1

**Multiplicity** false

**Post-Build Variant** false

**Post-Build Variant** 

**Post-Build Variant** 

**Value Configuration** 

**Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_J1939Dcm\_00059]

**Parameter Name** J1939DcmBswModeRef

**Parent Container** J1939DcmModeCondition

**SWS Item** [ECUC\_J1939Dcm\_00057]

**Parameter Name** J1939DcmConditionType

**Parent Container** J1939DcmModeCondition

**Type** EcucEnumerationParamDef

**Description** This parameter specifies what kind of comparison that is made for the

J1939DCM\_EQUALS --

J1939DCM\_EQUALS\_NOT --

J1939DCM\_GREATER\_OR\_EQUAL --

J1939DCM\_GREATER\_THAN --

J1939DCM\_LESS\_OR\_EQUAL --

J1939DCM\_LESS\_THAN --

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

This parameter references a mode of a ModeDeclarationGroupPrototype

Please note that such ModeDeclarationGroupPrototype are owned by a Basic Software Module Description in the role providedModeGroup.

provided by a Basic Software Module used for the condition.

evaluation of the mode condition.

103 of 114 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager

**Type** Instance reference to MODE-DECLARATION context: MODE-DECLARATION-GROUP-PROTOTYPE

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

Instance reference to MODE-DECLARATION context: ROOT-SW-

PROTOTYPE MODE-DECLARATION-GROUP-PROTOTYPE

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

COMPOSITION-PROTOTYPE SW-COMPONENT-PROTOTYPE P-PORT-

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Description** This parameter references a mode in a particular mode request port of a software component that is used for the condition.

**Value**

**Class**

**Type**

**Multiplicity** 

**Configuration Class**

**Value Configuration** 

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Multiplicity Configuration** 

**Class**

**Value** 

**Class**

**Scope /** 

**Configuration** 

**Dependency** scope: local

**SWS Item** [ECUC\_J1939Dcm\_00060]

**Parent Container** J1939DcmModeCondition

**Parameter Name** J1939DcmSwcSRDataElementRef

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_J1939Dcm\_00058]

**Parameter Name** J1939DcmSwcModeRef

**Parent Container** J1939DcmModeCondition

104 of 114 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager

This container contains the configuration of a S/R

Reference to environmental conditions. It is possible to reference a S/R Receiver-Port to read physical values and compare (equal, greater, less,...) them with a configured value that is defined by J1939DcmSwcSRDataElement

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

compare value.

**Description**

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Multiplicity Configuration** 

**Class**

**Value** 

**Class**

**Scope /** 

**Configuration** 

**Included Containers**

J1939DcmSwcSRData-

**Container Choices**

J1939DcmSwcSRData-

**Dependency** scope: local

ElementValue <sup>1</sup>

Value.

**Type** Reference to J1939DcmDspExternalSRDataElementClass

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Container Name Multiplicity Scope / Dependency**

<span id="page-104-0"></span>10.2.11 **J1939DcmSwcSRDataElementValue**

**Choice Container Name** J1939DcmSwcSRDataElementValue

**Container Name Multiplicity Scope / Dependency**

**SWS Item** [ECUC\_J1939Dcm\_00074]

**Parent Container** J1939DcmModeCondition

105 of 114 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager

data element compare value.

ElementArray 0..1 This container contains the configuration of a array SR

**Description** This container contains the configuration of a S/R compare value.

ElementPrimitive 0..1 This container contains the configuration of a primitive

**Description** This container contains the configuration of a array SR data element compare

ElementArrayElement 0..\* This container contains the configuration of a array

**Description** This container contains the configuration of a array element SR data element

**Parameter Name** J1939DcmSwcSRDataElementArrayElementIndex

**Parent Container** J1939DcmSwcSRDataElementArrayElement

**Description** Index to an array SR data element.

element SR data element compare value.

<span id="page-105-0"></span>10.2.12 **J1939DcmSwcSRDataElementArray**

**Container Name Multiplicity Scope / Dependency**

**Name** J1939DcmSwcSRDataElementArrayElement

**SWS Item** [ECUC\_J1939Dcm\_00078]

**Container** J1939DcmSwcSRDataElementArray

compare value.

<span id="page-105-1"></span>10.2.13 **J1939DcmSwcSRDataElementArrayElement**

**SWS Item** [ECUC\_J1939Dcm\_00076]

value.

**SWS Item** [ECUC\_J1939Dcm\_00080]

**Configuration Parameters**

**Included Containers**

J1939DcmSwcSRData-

**Configuration Parameters**

**Multiplicity** 1

**Container** 

**Parent** 

**Container Name** J1939DcmSwcSRDataElementArray

**Container** J1939DcmSwcSRDataElementValue

SR data element compare value.

J1939DcmSwcSRData-

**Parent** 

106 of 114 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Type** EcucIntegerParamDef

**Default value** --

**Multiplicity** 1

**Default value** --

**Value Configuration Class**

**Scope / Dependency**

**No Included Containers**

**Parent** 

**Post-Build Variant Value** false

**SWS Item** [ECUC\_J1939Dcm\_00075]

**Container Name** J1939DcmSwcSRDataElementPrimitive

**Container** J1939DcmSwcSRDataElementValue

**Value Configuration Class**

**Scope / Dependency**

**Post-Build Variant Value** false

**Range** 0 .. 18446744073709551615

**SWS Item** [ECUC\_J1939Dcm\_00079]

**Type** EcucIntegerParamDef

**Range** 0 .. 18446744073709551615

<span id="page-106-0"></span>10.2.14 **J1939DcmSwcSRDataElementPrimitive**

**Parameter Name** J1939DcmSwcSRDataElementArrayElementValue

**Description** Value of an array SR data element compare value.

**Parent Container** J1939DcmSwcSRDataElementArrayElement

107 of 114 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

This container contains the configuration of a mode rule which represents a logical expression with J1939DcmModeConditions or other J1939DcmModeRules as

All arguments are processed with the operator defined by DcmLogicalOperator, for

**Description** This container contains the configuration of a primitive SR data element compare

value.

**SWS Item** [ECUC\_J1939Dcm\_00077]

**Type** EcucIntegerParamDef

**Range** 0 .. 18446744073709551615

**Parameter Name** J1939DcmSwcSRDataElementPrimitiveValue

**Description** Reference to a primitive SR data element compare value.

**Parent Container** J1939DcmSwcSRDataElementPrimitive

**Configuration Parameters**

**Multiplicity** 1

**Default value** --

**Value Configuration Class**

**Scope / Dependency**

**No Included Containers**

**Container** 

**Description**

**Configuration Parameters**

**Parent** 

**Post-Build Variant Value** false

<span id="page-107-0"></span>10.2.15 **J1939DcmModeRule**

**SWS Item** [ECUC\_J1939Dcm\_00053]

**Container** J1939DcmProcessingConditions

**SWS Item** [ECUC\_J1939Dcm\_00054]

arguments.

**Name** J1939DcmModeRule

108 of 114 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager

instance: Argument\_A AND Argument\_B AND Argument\_C

This parameter specifies the logical operator to be used in the logical expression. If the expression only consists of a single condition this

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Parameter Name** J1939DcmLogicalOperator

**Type** EcucEnumerationParamDef

parameter shall not be used.

J1939DCM\_AND --

J1939DCM\_OR --

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Parent Container** J1939DcmModeRule

**Description**

**Range**

**Multiplicity** 0..1

**Post-Build Variant** 

**Post-Build Variant** 

**Configuration Class**

**Value Configuration** 

**Dependency** scope: local

**Multiplicity** 0..1

**Range** 1 .. 255

**Default value** --

**Multiplicity** false

**Post-Build Variant Value** false

**Post-Build Variant** 

**SWS Item** [ECUC\_J1939Dcm\_00056]

**Parent Container** J1939DcmModeRule

**Type** EcucIntegerParamDef

**Parameter Name** J1939DcmModeRuleNrcValue

**Multiplicity** 

**Class**

**Scope /** 

**Multiplicity** false

**Value** false

109 of 114 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager

**Description** Optional parameter which defines the NRC to be sent in case the mode

rule condition is not valid.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

This is a choice reference either to a mode condition or a an other mode

**Link time** X VARIANT-LINK-TIME

**Link time** X VARIANT-LINK-TIME

**Post-build time** --

**Post-build time** --

rule serving as sub-expression. **Attributes:** requiresIndex=true

**Type** Choice reference to [ J1939DcmModeCondition, J1939DcmModeRule ]

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Multiplicity** 

**Class**

**Description**

**Post-Build Variant** 

**Post-Build Variant** 

**Configuration Class**

**Value Configuration** 

**No Included Containers**

**Multiplicity** 

**Class**

**Multiplicity** 1..\*

**Multiplicity** false

**Value** false

**Scope / Dependency** scope: local

**Configuration Class**

**Value Configuration** 

**Scope / Dependency** scope: ECU

**SWS Item** [ECUC\_J1939Dcm\_00055]

**Parameter Name** J1939DcmArgumentRef

**Parent Container** J1939DcmModeRule

110 of 114 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager

J1939DcmSubElementInDataElementInstanceRef: EcucInstanceReferenceDef

destinationContext = ROOT-SW-COMPOSITION-PROTOTYPE SW-COMPONENT-PROTOTYPE PORT-PROTOTYPE AUTOSAR-DATA-PROTOTYPE APPLICATION-COMPOSITE-ELEMENT-DATA-PROTOTYPE\*

J1939DcmSubElementInImplDataElementInstanceRef: EcucInstanceReferenceDef

destinationContext = ROOT-SW-COMPOSITION-PROTOTYPE SW-COMPONENT-PROTOTYPE PORT-PROTOTYPE AUTOSAR-DATA-PROTOTYPE IMPLEMENTATION-DATA-TYPE-ELEMENT\*

Instance Reference to the primitive data in a port where the data element is typed with an ApplicationPrimitveDataType or

Instance Reference to the primitve sub-element (at any level) of composite data in a port where the data element is typed

Instance Reference to the primitve sub-element (at any level) of composite data in a port where the data element is typed

J1939DcmDataElementInstanceRef: EcucInstanceReferenceDef

destinationContext = ROOT-SW-COMPOSITION-PROTOTYPE SW-COMPONENT-PROTOTYPE PORT-PROTOTYPE

This container defines the source of data in a provided port which shall be read

respectively the target of data in a required port which shall be written. This container shall contain either one J1939DcmSubElementInDataElement Instance OR J1939DcmDataElementInstance OR J1939DcmSubElementInImpl

an ImplementationDataType.

with an ApplicationCompositeDataType.

with an ImplementationDataType.

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

<span id="page-110-0"></span>10.2.16 **J1939DcmDspExternalSRDataElementClass**

J1939DcmDspExternalSRDataElementClass

DataElementInstance reference.

**Container Name Multiplicity Scope / Dependency**

0..1

0..1

<span id="page-110-1"></span>10.2.17 **J1939DcmDataElementInstance**

**Container** J1939DcmDspExternalSRDataElementClass

**SWS Item** [ECUC\_J1939Dcm\_00064]

**Name** J1939DcmDataElementInstance

lowerMultiplicity = 1 upperMultiplicity = 1

J1939DcmSubElementInDataElementInstance: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+choice +reference

+choice +reference

+reference +choice

J1939DcmDspExternalSRDataElementClass: EcucChoiceContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**Choice Container Name**

**Parent** 

**Description**

**Container Choices**

J1939DcmData-

J1939DcmSub-ElementInData-ElementInstance

J1939DcmSub-ElementInImplData-ElementInstance

**Container** 

**Parent** 

ElementInstance 0..1

J1939DcmDataElementInstance: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

J1939DcmSubElementInImplDataElementInstance: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**SWS Item** [ECUC\_J1939Dcm\_00062]

**Container** J1939DcmConfigSet

destinationType = AUTOSAR-DATA-PROTOTYPE

destinationType = IMPLEMENTATION-DATA-TYPE-ELEMENT

destinationType = APPLICATION-COMPOSITE-ELEMENT-DATA-PROTOTYPE

111 of 114 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager

**Description** Instance Reference to the primitive data in a port where the data element is typed with an ApplicationPrimitveDataType or an ImplementationDataType.

> Instance Reference to the primitive data which shall be read or written. Supported are VariableDataPrototypes in SenderReceiverInterfaces and NvDataInterfaces and ParameterDataPrototypes in ParameterInterfaces (read only). This reference is applicable if the AutosarDataPrototype is typed with a ApplicationPrimitiveData Type of category VALUE or BOOLEAN or if the AutosarDataPrototype is typed with a ImplementationDataType of category VALUE or TYPE\_REFERENCE that

Instance reference to AUTOSAR-DATA-PROTOTYPE context: ROOT-SW-COMPOSITION-PROTOTYPE SW-COMPONENT-PROTOTYPE PORT-

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

<span id="page-111-0"></span>10.2.18 **J1939DcmSubElementInDataElementInstance**

**Configuration Parameters**

**Parameter** 

**Description**

**Type**

**Value** 

**Class**

**Scope / Dependency**

**Container** 

**Parent** 

**Post-Build** 

**Configuration** 

**Multiplicity** 1

**Variant Value** false

**No Included Containers**

**SWS Item** [ECUC\_J1939Dcm\_00063]

**Name** J1939DcmSubElementInDataElementInstance

**Container** J1939DcmDspExternalSRDataElementClass

**Parent** 

**SWS Item** [ECUC\_J1939Dcm\_00067]

**Name** J1939DcmDataElementInstanceRef

in turn boils down to VALUE

**Container** J1939DcmDataElementInstance

PROTOTYPE

112 of 114 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager

**Description** Instance Reference to the primitve sub-element (at any level) of composite data in a

port where the data element is typed with an ApplicationCompositeDataType.

Instance Reference to the primitve sub-element (at any level) of composite data in a port which shall be read. Supported are VariableDataPrototypes in Sender ReceiverInterfaces and NvDataInterfaces and ParameterDataPrototypes in ParameterInterfaces (read only). This reference is applicable if the AutosarData

Prototype is typed with a ApplicationCompositeDataType.

Instance reference to APPLICATION-COMPOSITE-ELEMENT-DATA-PROTOTYPE context: ROOT-SW-COMPOSITION-PROTOTYPE SW-COMPONENT-PROTOTYPE PORT-PROTOTYPE AUTOSAR-DATA-

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

<span id="page-112-0"></span>10.2.19 **J1939DcmSubElementInImplDataElementInstance**

**Name** J1939DcmSubElementInImplDataElementInstance

**Container** J1939DcmDspExternalSRDataElementClass

PROTOTYPE APPLICATION-COMPOSITE-ELEMENT-DATA-PROTOTYPE\*

**Configuration Parameters**

**Parameter** 

**Description**

**Type**

**Value** 

**Class**

**Scope / Dependency**

**Container** 

**Parent** 

**Post-Build** 

**Configuration** 

**Multiplicity** 1

**Variant Value** false

**No Included Containers**

**Configuration Parameters**

**SWS Item** [ECUC\_J1939Dcm\_00065]

**Parent** 

**SWS Item** [ECUC\_J1939Dcm\_00066]

**Name** J1939DcmSubElementInDataElementInstanceRef

**Container** J1939DcmSubElementInDataElementInstance

113 of 114 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager

**Description** Instance Reference to the primitve sub-element (at any level) of composite data in a port where the data element is typed with an ImplementationDataType.

Instance Reference to the primitve sub-element (at any level) of composite data in a port which shall be read. Supported are VariableDataPrototypes in Sender ReceiverInterfaces and NvDataInterfaces and ParameterDataPrototypes in ParameterInterfaces (read only). This reference is applicable if the AutosarData Prototype is typed with a ImplementationDataType of category STRUCTURE or ARRAY. Please note that in case of ARRAY the index attribute in the target

Instance reference to IMPLEMENTATION-DATA-TYPE-ELEMENT context: ROOT-SW-COMPOSITION-PROTOTYPE SW-COMPONENT-PROTOTYPE PORT-PROTOTYPE AUTOSAR-DATA-PROTOTYPE IMPLEMENTATION-DATA-

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**SWS Item** [ECUC\_J1939Dcm\_00068]

**Name** J1939DcmSubElementInImplDataElementInstanceRef

reference has to be set to select a single array element.

**Container** J1939DcmSubElementInImplDataElementInstance

TYPE-ELEMENT\*

false

**Parameter** 

**Description**

**Type**

**Value** 

**Class**

**Scope / Dependency**

**Post-Build Variant Value**

**Configuration** 

**No Included Containers**

<span id="page-113-0"></span>**10.3Published Information**

**Multiplicity** 1

**Parent** 

114 of 114 Document ID 610: AUTOSAR\_SWS\_SAEJ1939DiagnosticCommunicationManager

For details, refer to the chapter 10.3 "Published Information" in *SWS\_BSWGeneral.*