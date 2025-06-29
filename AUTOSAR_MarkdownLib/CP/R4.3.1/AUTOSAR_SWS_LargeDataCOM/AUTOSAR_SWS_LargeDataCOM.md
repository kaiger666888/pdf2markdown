Minor corrections / clarifications /

Introduced reliable TxConfirmation

Fixed TriggerTransmit for dynamic

 Added PreCompile configuration class for all symbolicNameValue

Minor corrections

length PDUs

parameters

Initial Release

editorial changes; for details please refer to the ChangeDocumentation

1 of 43 Document ID 655: AUTOSAR\_SWS\_LargeDataCOM - AUTOSAR confidential -

**Document Title** Specification of Large Data

**Document Change History**

COM

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

**Document Identification No** 655

**Document Status** Final

**Part of Standard Release** 4.3.1

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2 of 43 Document ID 655: AUTOSAR\_SWS\_LargeDataCOM - AUTOSAR confidential -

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

5 of 43 Document ID 655: AUTOSAR\_SWS\_LargeDataCOM - AUTOSAR confidential -

<span id="page-4-0"></span>**1 Introduction and functional overview**

Provision of signal oriented data interface for the RTE

Provision of PDU oriented data interface towards PduR

 Support of large and dynamic length data types Support of IF- and TP-based communication

AUTOSAR Basic Software module LdCom.

between RTE and the PDU Router, see [1].

Provision of received signals to RTE

achieved.

Main Features:

This specification specifies the functionality, API and the configuration of the

Within the AUTOSAR Layered Architecture the AUTOSAR LdCom module is placed

The AUTOSAR LdCom module provides an alternative Interaction Layer Mechanism. By focusing on spontaneous, non-cyclic communication without serializing, filtering and conversion an efficient implementation of the module without local buffers is

6 of 43 Document ID 655: AUTOSAR\_SWS\_LargeDataCOM - AUTOSAR confidential -

<span id="page-5-0"></span>**2 Acronyms and abbreviations**

DEM Diagnostic Event Manager

DET Default Error Tracer

*Description:*

*Abbreviation / Acronym:*

7 of 43 Document ID 655: AUTOSAR\_SWS\_LargeDataCOM - AUTOSAR confidential -

AUTOSAR provides a General Specification on Basic Software (SWS BSW General)

Thus, the specification SWS BSW General [\[3\]](#page-6-4) shall be considered as additional and

<span id="page-6-0"></span>**3 Related documentation**

[1] AUTOSAR Layered Software Architecture

AUTOSAR\_SRS\_BSWGeneral.pdf

AUTOSAR\_SWS\_BSWGeneral.pdf

AUTOSAR\_SWS\_PDURouter.pdf

<span id="page-6-2"></span>AUTOSAR\_RS\_SystemTemplate.pdf

**3.2 Related standards and norms**

[6] Specification of System Template

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

[2] AUTOSAR General Requirements on Basic Software Modules

<span id="page-6-4"></span>[3] AUTOSAR General Specification for Basic Software Modules

<span id="page-6-1"></span>**3.1 Input documents** 

<span id="page-6-5"></span>[4] Specification of RTE

AUTOSAR\_SWS\_RTE.pdf

[5] Specification of PDU Router

<span id="page-6-3"></span>**3.3 Related specification**

[\[3\],](#page-6-4) which is also valid for this SWS.

required specification for this SWS.

8 of 43 Document ID 655: AUTOSAR\_SWS\_LargeDataCOM - AUTOSAR confidential -

<span id="page-7-0"></span>**4 Constraints and assumptions**

Efficient COM supports communication of linear opaque byte wise data in a very resource-saving way. It does so by skipping all functionality not required for event

- The Signal is of type byte array with either fixed or dynamic length - Transmission mode is either triggered or triggered without repetition

Efficient COM does not apply any changes like for instance endianness conversion to

<span id="page-7-1"></span>**4.1 Limitations**

the data it transports.

based non-cyclic communication.

- No update bit is used

- No Rx/Tx Filtering - No Signal Invalidation

No restrictions.

Prerequisites for usage of Efficient COM:

- No minimum delay time is used - No timeout supervision is used - No byte order conversion is used

<span id="page-7-2"></span>**4.2 Applicability to car domains**

- PDU contains only 1 Signal and no ISignalGroup

- Transmission mode selection is not used

9 of 43 Document ID 655: AUTOSAR\_SWS\_LargeDataCOM - AUTOSAR confidential -

• LdCom\_PBcfg.h⌋ (SRS\_BSW\_00346, SRS\_BSW\_00381, SRS\_BSW\_00412)

<span id="page-8-0"></span>**5 Dependencies to other modules**

For RTE the AUTOSAR LdCom module is an additional mean to send and receive signals. In AUTOSAR, the RTE is the higher layer above the LdCom module. For

The AUTOSAR LdCom module uses both sets of PDU Router's upper layer module APIs. That is the APIs for upper layer modules that use TP and the APIs for upper layer modules that do not use TP. This is necessary since the LdCom module

The following summarizes the functionality of the AUTOSAR LdCom module needs

Sending interface for outgoing I-PDUs including the confirmation if an I-PDU

Trigger interface to enable the PDU router to cause a transmission from the

forwards I-PDUs either unfragmented via simple L-PDUs or fragmented via TP.

<span id="page-8-4"></span>The DET provides services to store development errors (see Section [7.6\)](#page-14-1).

<span id="page-8-1"></span>**5.1 RTE**

<span id="page-8-2"></span>further information, see [\[4\].](#page-6-5)

from the underlying layer PDU Router:

Indication of incoming I-PDUs

AUTOSAR LdCom module

**5.3 Default Error Tracer (DET)**

**5.4 File structure**

• PduR\_LdCom.h

LdCom\_Lcfg.h

• Rte\_Cbk.h

• LdCom\_Cfg.h

• ComStack\_Types.h • LdCom\_Types.h

•

•

• • <span id="page-8-3"></span>Data forwarding for TP communication

**[SWS\_LDCOM\_00001]** ⌈The LdCom.c file shall include:

**[SWS\_LDCOM\_00002]** ⌈The LdCom.h file shall include:

has been sent by the communication controller

**5.2 PDU Router**

10 of 43 Document ID 655: AUTOSAR\_SWS\_LargeDataCOM - AUTOSAR confidential -

⌋ (SRS\_BSW\_00346, SRS\_BSW\_00381, SRS\_BSW\_00412)

LdComDevErrorDetect is enabled. ⌋ (SRS\_BSW\_00350)

SRS\_BSW\_00345)

**[SWS\_LDCOM\_00050]** ⌈The LdCom implementation shall include Det.h if

**[SWS\_LDCOM\_00051]** ⌈The LdCom implementation shall additionally provide LdCom\_Lcfg.c and LdComPBcfg.c. ⌋ (SRS\_BSW\_00344, SRS\_BSW\_00405,

SWS\_LDCOM\_00024, SWS\_LDCOM\_00045

SWS\_LDCOM\_00007, SWS\_LDCOM\_00008,

SWS\_LDCOM\_00022, SWS\_LDCOM\_00051

SWS\_LDCOM\_00001, SWS\_LDCOM\_00002

SWS\_LDCOM\_00001, SWS\_LDCOM\_00002

SWS\_LDCOM\_00020, SWS\_LDCOM\_00035

SWS\_LDCOM\_00022

SWS\_LDCOM\_00052

SWS\_LDCOM\_00023

SWS\_LDCOM\_00018

SWS\_LDCOM\_00051

SWS\_LDCOM\_00050

SWS\_LDCOM\_00022

SWS\_LDCOM\_00052

11 of 43 Document ID 655: AUTOSAR\_SWS\_LargeDataCOM - AUTOSAR confidential -

SRS\_BSW\_00404 BSW Modules shall SWS\_LDCOM\_00022, SWS\_LDCOM\_00052

<span id="page-10-0"></span>**6 Requirements traceability**

SRS\_BSW\_00003 All software modules shall

SRS\_BSW\_00101 The Basic Software Module

function

SRS\_BSW\_00336 Basic SW module shall be

convention

able to shutdown

development errors

support link-time configuration

support pre-compile

Software Modules shall provide at least a basic set

Software Modules shall allow the enabling/disabling of detection and reporting of development errors.

functions implemented by AUTOSAR Basic Software Modules shall be void

parameters shall be placed

specifications shall specify at least in the description which other modules they

selected from multiple sets of parameters after code has been loaded and

configuration header file

into a separate

SRS\_BSW\_00384 The Basic Software Module

require

started

SRS\_BSW\_00400 Parameter shall be

configuration

of module files

SRS\_BSW\_00305 Data types naming

SRS\_BSW\_00337 Classification of

SRS\_BSW\_00344 BSW Modules shall

SRS\_BSW\_00345 BSW Modules shall

SRS\_BSW\_00346 All AUTOSAR Basic

SRS\_BSW\_00350 All AUTOSAR Basic

SRS\_BSW\_00358 The return type of init()

SRS\_BSW\_00381 The pre-compile time

provide version and identification information

shall be able to initialize variables and hardware in a separate initialization

<span id="page-10-1"></span>**Requirement Description Satisfied by**

SWS\_LDCOM\_00022, SWS\_LDCOM\_00051

SWS\_LDCOM\_00024, SWS\_LDCOM\_00045

SWS\_LDCOM\_00001, SWS\_LDCOM\_00002

SWS\_LDCOM\_00046, SWS\_LDCOM\_00053

SWS\_LDCOM\_00005, SWS\_LDCOM\_00009, SWS\_LDCOM\_00035, SWS\_LDCOM\_00046

SWS\_LDCOM\_00012, SWS\_LDCOM\_00013, SWS\_LDCOM\_00015, SWS\_LDCOM\_00016, SWS\_LDCOM\_00017, SWS\_LDCOM\_00027, SWS\_LDCOM\_00028, SWS\_LDCOM\_00029, SWS\_LDCOM\_00030, SWS\_LDCOM\_00031, SWS\_LDCOM\_00035, SWS\_LDCOM\_00036, SWS\_LDCOM\_00037, SWS\_LDCOM\_00038, SWS\_LDCOM\_00039, SWS\_LDCOM\_00040, SWS\_LDCOM\_00048, SWS\_LDCOM\_00049

SWS\_LDCOM\_00010, SWS\_LDCOM\_00014, SWS\_LDCOM\_00026, SWS\_LDCOM\_00032, SWS\_LDCOM\_00035, SWS\_LDCOM\_00041, SWS\_LDCOM\_00046, SWS\_LDCOM\_00054, SWS\_LDCOM\_00055, SWS\_LDCOM\_00056

SWS\_LDCOM\_00011, SWS\_LDCOM\_00033, SWS\_LDCOM\_00042, SWS\_LDCOM\_00047

SWS\_LDCOM\_00041

SWS\_LDCOM\_00022

SWS\_LDCOM\_00052

12 of 43 Document ID 655: AUTOSAR\_SWS\_LargeDataCOM - AUTOSAR confidential -

support post-build configuration

support multiple configuration sets

implementation

separate h-file

SRS\_BSW\_00414 Init functions shall have a

parameter

SRS\_BSW\_00438 Configuration data shall be

SRS\_Com\_02044 AUTOSAR COM and

SRS\_Com\_02108 Support of Large Data COM

SRS\_Com\_02109 Large Data COM shall

SRS\_Com\_02110 Large Data COM shall

SRS\_Com\_02111 Large Data COM shall

SRS\_Rte\_00246 Support of Efficient COM

for large data

provide a function to read out the version information of a dedicated module

configuration parameters shall be placed into a

pointer to a configuration structure as single

defined in a structure

LargeDataCOM shall provide a transmit confirmation function

support Transport Protocol-

like communication

support Interface-like communication

support Transmission Triggered by lower layer

SRS\_BSW\_00405 BSW Modules shall

SRS\_BSW\_00412 References to c-

SRS\_BSW\_00407 Each BSW module shall

13 of 43 Document ID 655: AUTOSAR\_SWS\_LargeDataCOM - AUTOSAR confidential -

**[SWS\_LDCOM\_00009]** ⌈ When called by the RTE, LdCom shall use the Signal Id ("id" parameter in the call) as LdComHandleId [\(ECUC\\_LdCom\\_00005](#page-35-0) ) to look-up the correct LdComIPdu in the LdCom configuration. Using the LdComPduRef configuration parameter [\(ECUC\\_LdCom\\_00010](#page-39-0) ) the corresponding PDU Id in the PduR'S configuration shall be derived. This PDU Id shall then be used when

<span id="page-12-0"></span>**7 Functional specification**

**[SWS\_LDCOM\_00007]** ⌈The AUTOSAR LdCom module's initialization function

**[SWS\_LDCOM\_00008]** ⌈The AUTOSAR LdCom module shall provide the API function LdCom\_DeInit for de-initialization of the AUTOSAR LdCom module. Inside

**[SWS\_LDCOM\_00005]** ⌈When called by PduR LdCom shall use the passed PDU Id as Handle Id (LdComHandleId [ECUC\\_LdCom\\_00005](#page-35-0) ), to derive the actual API from

See Table 1: [API to Parameter mapping](#page-12-4) for a mapping of API names used in this document to the ECUC Parameter containing the actual name configured for this API

per signal. As per naming convention of the RTE <sn> is the name of the

<span id="page-12-3"></span>this function call all de-initialization shall take place.⌋ (SRS\_BSW\_00101)

<span id="page-12-2"></span>LdCom\_Init shall initialize all internal data. ⌋ (SRS\_BSW\_00101)

configuration and use it when passing the call towards RTE. ⌋

**API-Name ECUC Parameter** Rte\_LdComCbkCopyTxData\_<sn> LdComTxCopyTxData Rte\_LdComCbkTpTxConfirmation\_<sn> LdComTpTxConfirmation Rte\_LdComCbkRxIndication\_<sn> LdComRxIndication

<span id="page-12-4"></span>**Table 1: API to Parameter mapping**

Rte\_LdComCbkStartOfReception\_<sn> LdComRxStartOfReception Rte\_LdComCbkCopyRxData\_<sn> LdComRxCopyRxData Rte\_LdComCbkTpRxIndication\_<sn> LdComTpRxIndication Rte\_LdComCbkTriggerTransmit\_<sn> LdComTxTriggerTransmit Rte\_LdComCbkTxConfirmation\_<sn> LdComTxConfirmation

forwarding the call towards the PduR. ⌋ (SRS\_Com\_02108)

<span id="page-12-1"></span>**7.1 Initialization**

**7.2 De-initialization**

**7.3 Overall**

LdComIPdu.

(SRS\_Com\_02108)

14 of 43 Document ID 655: AUTOSAR\_SWS\_LargeDataCOM - AUTOSAR confidential -

**[SWS\_LDCOM\_00014]** ⌈When LdCom\_RxIndication is invoked, LdCom shall call the corresponding Rte\_LdComCbkRxIndication\_<sn> based on the PDU Id passed to of

Transmission is initiated by RTE (LdCom\_Transmit) or PduR (TriggerTransmit) but

**[SWS\_LDCOM\_00010]** ⌈When LdCom\_Transmit is invoked, LdCom shall invoke PduR\_LdComTransmit by replacing the Signal Id by the according PDU Id. ⌋

**[SWS\_LDCOM\_00011]** ⌈When LdCom\_TriggerTransmit is invoked, LdCom shall invoke Rte\_LdComCbkTriggerTransmit\_<sn> based on the PDU Id passed to of

**[SWS\_LDCOM\_00046]** ⌈When LdCom\_TxConfirmation is invoked, LdCom shall invoke Rte\_LdComCbkTxConfirmation\_<sn> based on the PDU Id passed to of LdCom\_TxConfirmation as parameter ⌋ (SRS\_Com\_02044, SRS\_Com\_02108,

**[SWS\_LDCOM\_00012]** ⌈LdCom shall pass invocations of LdCom\_Transmit to PduR\_LdComTransmit by replacing the Signal Id by the according PDU Id. ⌋

**[SWS\_LDCOM\_00013]** ⌈LdCom shall forward invocations of LdCom\_CopyTxData

Rte\_LdComCbkCopyTxData\_<sn> or Rte\_LdComCbkTpTxConfirmation\_<sn> based on the PDU Id passed to LdCom\_CopyTxData and LdCom\_TpTxConfirmation as

and LdCom\_TpTxConfirmation to RTE by invoking the corresponding

LdCom\_RxIndication as parameter.⌋ (SRS\_Com\_02110)

LdCom\_TriggerTransmit as parameter.⌋ (SRS\_Com\_02111)

<span id="page-13-0"></span>**7.4 Transmission**

<span id="page-13-1"></span>not by LdCom on its own.

(SRS\_Com\_02110)

SRS\_Com\_02110)

(SRS\_Com\_02109)

**7.5 Reception**

<span id="page-13-4"></span>**7.5.1 IF**

<span id="page-13-3"></span>parameter.⌋ (SRS\_Com\_02109)

<span id="page-13-2"></span>**7.4.2 TP**

**7.4.1 IF**

15 of 43 Document ID 655: AUTOSAR\_SWS\_LargeDataCOM - AUTOSAR confidential -

Invalid configuration set selection LDCOM\_E\_INIT\_FAILED 0x06

**[SWS\_LDCOM\_00015]** ⌈When LdCom\_StartOfReception is invoked by PduR,

on the PDU Id passed to of LdCom\_StartOfReception as parameter.⌋

LdCom\_CopyRxData as parameter.⌋ (SRS\_Com\_02109)

**[SWS\_LDCOM\_00018]** ⌈Development Error Types

LdCom shall call the corresponding Rte\_LdComCbkStartOfReception\_<sn>> based

**[SWS\_LDCOM\_00016]** ⌈When LdCom\_CopyRxData is invoked by PduR, LdCom shall call Rte\_LdComCbkCopyRxData\_<sn> based on the PDU Id passed to of

**[SWS\_LDCOM\_00017]** ⌈When LdCom\_TpRxIndication is invoked by PduR, LdCom shall call the corresponding Rte\_LdComTpRxIndication\_<sn> based on the PDU Id

*Type of error Related error code Value [hex]*

LDCOM\_E\_UNINIT 0x02

LDCOM\_E\_PARAM\_POINTER 0x03

LDCOM\_E\_INVALID\_PDU\_SDU\_ID 0x04

LDCOM\_E\_INVALID\_SIGNAL\_ID 0x05

passed to of LdCom\_TpRxIndication as parameter.⌋ (SRS\_Com\_02109)

<span id="page-14-0"></span>**7.5.2 TP**

(SRS\_Com\_02109)

<span id="page-14-1"></span>**7.6 Development Errors**

module was initialized with LdCom\_Init or after a call to

API service called with a NULL pointer. In case of this error, the API service shall return immediately without any further action, except for reporting this development error.

API service called with wrong PDU-

API service called with wrong Signal-

No production errors are specified in LdCom.

<span id="page-14-2"></span>⌋ (SRS\_BSW\_00337 )

**7.7 Production Errors**

LdCom\_Deinit

ID

ID

Error code if any other API service, except LdCom\_GetVersionInfo is called before the AUTOSAR LdCom

16 of 43 Document ID 655: AUTOSAR\_SWS\_LargeDataCOM - AUTOSAR confidential -

<span id="page-15-0"></span>**7.8 Extended Production Errors**

**7.9 Error notification**

<span id="page-15-2"></span>Defined in SWS BSW General.

**7.10 Error classification**

<span id="page-15-4"></span>There are no runtime errors.

There are no transient faults.

<span id="page-15-3"></span>**7.10.1 Runtime Errors**

**7.10.2 Transient Faults**

<span id="page-15-1"></span>No extended production errors are specified LdCom.

17 of 43 Document ID 655: AUTOSAR\_SWS\_LargeDataCOM - AUTOSAR confidential -

const LdCom\_ConfigType\* config

Note: All functions in this chapter requires previous initialization (LdCom\_Init), except

The contents of the initialization data structure are

implementation specific *Description:* This type contains the implementation-specific post build configuration structure. ⌋ (SRS\_BSW\_00400, SRS\_BSW\_00438, SRS\_BSW\_00404, SRS\_BSW\_00305)

<span id="page-16-0"></span>**8 API specification**

<span id="page-16-1"></span>**8.1 Imported types** 

**[SWS\_LDCOM\_00020]** ⌈

*Module Imported Type* ComStack\_Types BufReq\_ReturnType

Std\_Types Std\_ReturnType

<span id="page-16-2"></span>⌋ (SRS\_BSW\_00384)

**8.2 Type definitions**

<span id="page-16-3"></span>**8.2.1 LdCom\_ConfigType**

*Type:* Structure

<span id="page-16-4"></span>**8.3 Function definitions**

<span id="page-16-5"></span>LdCom\_GetVersionInfo

*Syntax:* void LdCom\_Init(

)

the following ones: LdCom\_Init

**8.3.1 LdCom\_Init**

**[SWS\_LDCOM\_00022]** ⌈ *Service name:* LdCom\_Init

*Name:* LdCom\_ConfigType

*Range:* implementation

specific

This is a list of functions provided for upper layer modules.

**[SWS\_LDCOM\_00052]** ⌈

PduIdType PduInfoType PduLengthType RetryInfoType

Std\_VersionInfoType

Imported Types

In this chapter, all types included from the following modules are listed:

18 of 43 Document ID 655: AUTOSAR\_SWS\_LargeDataCOM - AUTOSAR confidential -

*Service ID[hex]:* 0x01

*Parameters (out):* None *Return value:* None

<span id="page-17-0"></span>**8.3.2 LdCom\_DeInit**

**[SWS\_LDCOM\_00023]** ⌈

*Service ID[hex]:* 0x02

*Parameters (in):* None

*Parameters (out):* None *Return value:* None

<span id="page-17-1"></span>⌋ (SRS\_BSW\_00336)

**[SWS\_LDCOM\_00024]** ⌈

*Service ID[hex]:* 0x03

*Parameters (in):* None

*Return value:* None

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

**8.3.3 LdCom\_GetVersionInfo**

*Service name:* LdCom\_GetVersionInfo

)

None

⌋ (SRS\_BSW\_00407, SRS\_BSW\_00003)

*Parameters (inout):*

*Service name:* LdCom\_DeInit

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

None

SRS\_BSW\_00358, SRS\_BSW\_00414)

*Syntax:* void LdCom\_DeInit(

None

)

void

initialized state.

*Syntax:* void LdCom\_GetVersionInfo(

*Description:* Returns the version information of this module.

*Parameters (in):* config Pointer to the AUTOSAR LdCom module's configuration data.

*Description:* This service initializes internal and external interfaces and variables of the AUTOSAR LdCom module for the further processing. ⌋ (SRS\_BSW\_00344, SRS\_BSW\_00404, SRS\_BSW\_00405, SRS\_BSW\_00101,

*Description:* With a call to LdCom\_DeInit the AUTOSAR LdCom module is put into an not

Std\_VersionInfoType\* versioninfo

*Parameters (out):* versioninfo Pointer to where to store the version information of this module.

19 of 43 Document ID 655: AUTOSAR\_SWS\_LargeDataCOM - AUTOSAR confidential -

**[SWS\_LDCOM\_00045]** ⌈The API LdCom\_GetVersionInfo shall be configured by

LdComVersionInfoAPI.⌋ (SRS\_BSW\_00407, SRS\_BSW\_00003)

*Syntax:* Std\_ReturnType LdCom\_Transmit(

PduIdType Id,

*Reentrancy:* Reentrant for different Ids. Non reentrant for the same Id. *Parameters (in):* Id Identifier of the signal to be transmitted.

*Return value:* Std\_ReturnType E\_OK: Transmit request has been accepted.

This is a list of functions provided for other modules. The function prototypes of the

**[SWS\_LDCOM\_00048]** ⌈LdCom\_CopyTxData, LdCom\_TpTxConfirmation shall only

LDCOM\_SEND and LdComApiType configured to LDCOM\_TP.⌋ (SRS\_Com\_02109)

**[SWS\_LDCOM\_00054]** ⌈LdCom\_TxConfirmation shall only be available if at least one LdComIPdu has LdComIPduDirection configured to LDCOM\_SEND and

be available if at least one LdComIPdu has LdComIPduDirection configured to

**[SWS\_LDCOM\_00049]** ⌈LdCom\_StartOfReception, LdCom\_CopyRxData, LdCom\_TpRxIndication shall only be available if at least one LdComIPdu has LdComIPduDirection configured to LDCOM\_RECEIVE and LdComApiType

LdCom\_RxIndication shall only be available if at least one LdComIPdu has LdComIPduDirection configured to LDCOM\_RECEIVE and LdComApiType

const PduInfoType\* InfoPtr

InfoPtr Length of and pointer to the signal data and pointer to MetaData.

E\_NOT\_OK: Transmit request has not been accepted.

<span id="page-18-0"></span>**8.3.4 LdCom\_Transmit**

**[SWS\_LDCOM\_00026]** ⌈

*Service ID[hex]:* 0x05

*Parameters (out):* None

⌋ (SRS\_Com\_02110)

**[SWS\_LDCOM\_00055]**

⌈

*Parameters (inout):*

*Sync/Async:* Synchronous

*Service name:* LdCom\_Transmit

)

None

*Description:* Requests transmission of a signal.

<span id="page-18-1"></span>**8.4 Call-back functions and notifications**

configured to LDCOM\_TP.⌋ (SRS\_Com\_02109)

configured to LDCOM\_IF.⌋ (SRS\_Com\_02110)

callback functions shall be provided in the file LdCom\_Cbk.h.

LdComApiType configured to LDCOM\_IF.⌋ (SRS\_Com\_02110)

20 of 43 Document ID 655: AUTOSAR\_SWS\_LargeDataCOM - AUTOSAR confidential -

copied.

Note: All functions in this chapter requires that the LdCom module is initialized

<span id="page-19-0"></span>correctly.

**8.4.1 LdCom\_CopyTxData**

*Service name:* LdCom\_CopyTxData

)

*Syntax:* BufReq\_ReturnType LdCom\_CopyTxData( PduIdType id,

> const PduInfoType\* info, const RetryInfoType\* retry, PduLengthType\* availableDataPtr

id Identification of the transmitted I-PDU.

error recovery.

be confirmed later.

current data copy position.

completely as requested.

availableDataPtr Indicates the remaining number of bytes that are available in

BufReq\_ReturnType BUFREQ\_OK: Data has been copied to the transmit buffer

info Provides the destination buffer (SduDataPtr) and the number of bytes to be copied (SduLength).

The lower layer module may retry the call.

to retransmit data after transmission problems.

must point to a valid RetryInfoType element.

SduDataPtr may be a NULL\_PTR. retry This parameter is used to acknowledge transmitted data or

If not enough transmit data is available, no data is copied by the upper layer module and BUFREQ\_E\_BUSY is returned.

An SduLength of 0 can be used to indicate state changes in the retry parameter or to query the current amount of available data in the upper layer module. In this case, the

If the retry parameter is a NULL\_PTR, it indicates that the transmit data can be removed from the buffer immediately after it has been copied. Otherwise, the retry parameter

If TpDataState indicates TP\_CONFPENDING, the previously copied data must remain in the TP buffer to be available for

TP\_DATACONF indicates that all data that has been copied before this call is confirmed and can be removed from the TP buffer. Data copied by this API call is excluded and will

TP\_DATARETRY indicates that this API call shall copy previously copied data in order to recover from an error. In this case TxTpDataCnt specifies the offset in bytes from the

the upper layer module's Tx buffer. availableDataPtr can be used by TP modules that support dynamic payload lengths (e.g. FrIsoTp) to determine the size of the following CFs.

BUFREQ\_E\_BUSY: Request could not be fulfilled, because the required amount of Tx data is not available. The lower layer module may retry this call later on. No data has been

**[SWS\_LDCOM\_00027]** ⌈

*Service ID[hex]:* 0x43

*Parameters (in):*

*Parameters (inout):*

*Parameters (out):*

*Return value:*

None

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

BUFREQ\_E\_NOT\_OK: Data has not been copied. Request

failed.

by availableDataPtr.

⌋ (SRS\_Com\_02109)

**[SWS\_LDCOM\_00028]** ⌈

*Service ID[hex]:* 0x48

*Parameters (out):* None *Return value:* None

⌋ (SRS\_Com\_02109)

**[SWS\_LDCOM\_00029]** ⌈

*Service ID[hex]:* 0x46

*Parameters (in):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

<span id="page-20-0"></span>**8.4.2 LdCom\_TpTxConfirmation**

*Service name:* LdCom\_TpTxConfirmation

)

None

<span id="page-20-1"></span>**8.4.3 LdCom\_StartOfReception**

*Service name:* LdCom\_StartOfReception

)

*Syntax:* void LdCom\_TpTxConfirmation(

PduIdType id,

*Parameters (in):* id Identification of the transmitted I-PDU.

*Syntax:* BufReq\_ReturnType LdCom\_StartOfReception( PduIdType id,

> const PduInfoType\* info, PduLengthType TpSduLength, PduLengthType\* bufferSizePtr

id Identification of the I-PDU.

Std\_ReturnType result

result Result of the transmission of the I-PDU.

*Description:* This function is called after the I-PDU has been transmitted on its network, the result indicates whether the transmission was successful or not.

*Description:* This function is called to acquire the transmit data of an I-PDU segment (N-PDU).

Each call to this function provides the next part of the I-PDU data unless retry- >TpDataState is TP\_DATARETRY. In this case the function restarts to copy the

>TxTpDataCnt. The size of the remaining data is written to the position indicated

data beginning at the offset from the current position indicated by retry-

21 of 43 Document ID 655: AUTOSAR\_SWS\_LargeDataCOM - AUTOSAR confidential -

info Pointer to a PduInfoType structure containing the payload

data (without protocol information) and payload length of the first frame or single frame of a transport protocol I-PDU reception, and the MetaData related to this PDU. If neither first/single frame data nor MetaData are available, this

parameter will be used to compute the Block Size (BS) in the

indicates the available receive buffer; reception is continued. If no buffer of the requested size is available, a receive buffer

BUFREQ\_E\_NOT\_OK: Connection has been rejected; reception is aborted. bufferSizePtr remains unchanged. BUFREQ\_E\_OVFL: No buffer of the required length can be provided; reception is aborted. bufferSizePtr remains

parameter is set to NULL\_PTR.

bufferSizePtr Available receive buffer in the receiving module. This

BufReq\_ReturnTypeBUFREQ\_OK: Connection has been accepted. bufferSizePtr

fragmented into multiple N-PDUs (FF with one or more following CFs) or might consist of a single N-PDU (SF). The service shall provide the currently available

maximum buffer size when invoked with TpSduLength equal to 0.

size of 0 shall be indicated by bufferSizePtr.

transport protocol module.

TpSduLength Total length of the N-SDU to be received.

unchanged. *Description:* This function is called at the start of receiving an N-SDU. The N-SDU might be

*Parameters (inout):*

*Parameters (out):*

*Return value:*

⌋ (SRS\_Com\_02109)

<span id="page-21-0"></span>**8.4.4 LdCom\_CopyRxData**

*Service name:* LdCom\_CopyRxData

)

None

to the upper layer.

bufferSizePtr.

*Syntax:* BufReq\_ReturnType LdCom\_CopyRxData( PduIdType id,

> const PduInfoType\* info, PduLengthType\* bufferSizePtr

id Identification of the received I-PDU.

*Parameters (out):* bufferSizePtr Available receive buffer after data has been copied.

BufReq\_ReturnTypeBUFREQ\_OK: Data copied successfully

Each call to this function provides the next part of the I-PDU data. The size of the remaining buffer is written to the position indicated by

error occurred. *Description:* This function is called to provide the received data of an I-PDU segment (N-PDU)

info Provides the source buffer (SduDataPtr) and the number of bytes to be copied (SduLength).

SduDataPtr may be a NULL\_PTR.

An SduLength of 0 can be used to query the current amount of available buffer in the upper layer module. In this case, the

BUFREQ\_E\_NOT\_OK: Data was not copied because an

**[SWS\_LDCOM\_00030]** ⌈

*Service ID[hex]:* 0x44

*Parameters (in):*

*Parameters (inout):*

*Return value:*

⌋ (SRS\_Com\_02109)

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

None

22 of 43 Document ID 655: AUTOSAR\_SWS\_LargeDataCOM - AUTOSAR confidential -

23 of 43 Document ID 655: AUTOSAR\_SWS\_LargeDataCOM - AUTOSAR confidential -

*Description:* Indication of a received PDU from a lower layer communication interface module.

<span id="page-22-0"></span>**8.4.5 LdCom\_TpRxIndication**

*Service name:* LdCom\_TpRxIndication

)

None

*Syntax:* void LdCom\_TpRxIndication(

PduIdType id,

*Parameters (in):* id Identification of the received I-PDU.

result Result of the reception.

PduIdType RxPduId,

RxPduId ID of the received PDU.

this PDU.

const PduInfoType\* PduInfoPtr

PduInfoPtr Contains the length (SduLength) of the received PDU, a pointer to a

buffer (SduDataPtr) containing the PDU, and the MetaData related to

*Reentrancy:* Reentrant for different PduIds. Non reentrant for the same PduId.

*Description:* Called after an I-PDU has been received via the TP API, the result indicates

whether the transmission was successful or not.

Std\_ReturnType result

**[SWS\_LDCOM\_00031]** ⌈

*Service ID[hex]:* 0x45

*Parameters (out):* None *Return value:* None

⌋ (SRS\_Com\_02109)

<span id="page-22-1"></span>**8.4.6 LdCom\_RxIndication**

*Service name:* LdCom\_RxIndication

)

None

*Syntax:* void LdCom\_RxIndication(

**[SWS\_LDCOM\_00032]** ⌈

*Service ID[hex]:* 0x42

*Parameters (out):* None *Return value:* None

⌋ (SRS\_Com\_02110)

*Parameters (in):*

*Parameters (inout):*

*Sync/Async:* Synchronous

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

24 of 43 Document ID 655: AUTOSAR\_SWS\_LargeDataCOM - AUTOSAR confidential -

<span id="page-23-0"></span>**8.4.7 LdCom\_TxConfirmation**

*Service name:* LdCom\_TxConfirmation

)

None

*Syntax:* void LdCom\_TxConfirmation(

PduIdType TxPduId, Std\_ReturnType result

*Reentrancy:* Reentrant for different PduIds. Non reentrant for the same PduId.

PDU, or the failure to transmit a PDU.

*Syntax:* Std\_ReturnType LdCom\_TriggerTransmit( PduIdType TxPduId, PduInfoType\* PduInfoPtr

*Reentrancy:* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in):* TxPduId ID of the SDU that is requested to be transmitted.

data.

data in SduLength.

number of copied bytes.

*Description:* Within this API, the upper layer module (called module) shall check whether the

If not, it returns E\_NOT\_OK without changing PduInfoPtr.

result E\_OK: The PDU was transmitted.

TxPduId ID of the PDU that has been transmitted.

*Description:* The lower layer communication interface module confirms the transmission of a

E\_NOT\_OK: Transmission of the PDU failed.

PduInfoPtr Contains a pointer to a buffer (SduDataPtr) to where the SDU

Std\_ReturnType E\_OK: SDU has been copied and SduLength indicates the

available data fits into the buffer size reported by PduInfoPtr->SduLength. If it fits, it shall copy its data into the buffer provided by PduInfoPtr->SduDataPtr and update the length of the actual copied data in PduInfoPtr->SduLength.

data shall be copied, and the available buffer size in SduLengh. On return, the service will indicate the length of the copied SDU

E\_NOT\_OK: No SDU data has been copied. PduInfoPtr must not be used since it may contain a NULL pointer or point to invalid

**[SWS\_LDCOM\_00056]** ⌈

*Service ID[hex]:* 0x40

*Parameters (out):* None *Return value:* None

⌋ (SRS\_Com\_02110)

<span id="page-23-1"></span>**8.4.8 LdCom\_TriggerTransmit**

*Service name:* LdCom\_TriggerTransmit

)

**[SWS\_LDCOM\_00033]** ⌈

*Service ID[hex]:* 0x41

*Parameters (out):* None

⌋ (SRS\_Com\_02111)

*Parameters (inout):*

*Return value:*

*Sync/Async:* Synchronous

*Parameters (in):*

*Parameters (inout):*

*Sync/Async:* Synchronous

25 of 43 Document ID 655: AUTOSAR\_SWS\_LargeDataCOM - AUTOSAR confidential -

**[SWS\_LDCOM\_00047]** ⌈LdCom\_TriggerTransmit shall only be available if at least one LdComIPdu has LdComTxTriggerTransmit configured.⌋ (SRS\_Com\_02111 )

<span id="page-24-2"></span>In this chapter all external interfaces required from other modules are listed.

This chapter defines all external interfaces which are required to fulfill an optional

⌋ (SRS\_BSW\_00384, SRS\_Com\_02108, SRS\_Com\_02109, SRS\_Com\_02110)

In this chapter all interfaces are listed where the target function could be configured.

The target function is usually a call-back function. The names of these kind of

See Table 1: [API to Parameter mapping](#page-12-4) for the configuration of the actual API

*Syntax:* BufReq\_ReturnType Rte\_LdComCbkCopyTxData\_<sn>( const PduInfoType\* info, const RetryInfoType\* retry, PduLengthType\* availableDataPtr

<span id="page-24-0"></span>**8.5 Scheduled functions**

**8.6 Expected Interfaces**

**8.6.1 Mandatory Interfaces**

<span id="page-24-3"></span>**8.6.2 Optional Interfaces**

functionality of the module. **[SWS\_LDCOM\_00035]** ⌈

*API function Description*

<span id="page-24-4"></span>**8.6.3 Configurable interfaces**

names.

**[SWS\_LDCOM\_00036]** ⌈

Det\_ReportError Service to report development errors. PduR\_LdComTransmit Requests transmission of a PDU.

interfaces are not fixed because they are configurable.

**8.6.3.1 Rte\_LdComCbkCopyTxData\_<sn>**

)

*Service name:* Rte\_LdComCbkCopyTxData\_<sn>

The following Callbacks can be configured for each signal .

<span id="page-24-1"></span>None.

info Provides the destination buffer (SduDataPtr) and the number of bytes to be copied (SduLength).

The lower layer module may retry the call.

SduDataPtr may be a NULL\_PTR. retry Will not be handled by LdCom and its upper layer.

availableDataPtr Indicates the remaining number of bytes that are available in

BufReq\_ReturnType BUFREQ\_OK: Data has been copied to the transmit buffer

Each call to this function provides the next part of the I-PDU data unless retry- >TpDataState is TP\_DATARETRY. In this case the function restarts to copy the

>TxTpDataCnt. The size of the remaining data is written to the position indicated

data beginning at the offset from the current position indicated by retry-

completely as requested.

copied.

failed.

*Description:* This function is called to acquire the transmit data of an I-PDU segment (N-PDU).

If not enough transmit data is available, no data is copied by the upper layer module and BUFREQ\_E\_BUSY is returned.

An SduLength of 0 can be used to indicate state changes in the retry parameter or to query the current amount of available data in the upper layer module. In this case, the

the upper layer module's Tx buffer. availableDataPtr can be used by TP modules that support dynamic payload lengths (e.g. FrIsoTp) to determine the size of the following CFs.

BUFREQ\_E\_BUSY: Request could not be fulfilled, because the required amount of Tx data is not available. The lower layer module may retry this call later on. No data has been

BUFREQ\_E\_NOT\_OK: Data has not been copied. Request

26 of 43 Document ID 655: AUTOSAR\_SWS\_LargeDataCOM - AUTOSAR confidential -

E\_NOT\_OK - transmission not successful

*Description:* This function is called after a Signal has been transmitted via the TP-API on its

*Sync/Async:* Synchronous

None

by availableDataPtr

**8.6.3.2 Rte\_LdComCbkTpTxConfirmation\_<sn>**

*Service name:* Rte\_LdComCbkTpTxConfirmation\_<sn>

*Syntax:* void Rte\_LdComCbkTpTxConfirmation\_<sn>( Std\_ReturnType result

*Reentrancy:* Non Reentrant for same sn, otherwise Reentrant

*Parameters (in):* result E\_OK - transmission successful

*Parameters (in):*

*Parameters (inout):*

*Parameters (out):*

*Return value:*

⌋ (SRS\_Com\_02109)

**[SWS\_LDCOM\_00037]** ⌈

)

None

network.

**8.6.3.3 Rte\_LdComCbkStartOfReception\_<sn>**

*Sync/Async:* Synchronous

*Parameters (out):* None *Return value:* None

⌋ (SRS\_Com\_02109)

**[SWS\_LDCOM\_00038]** ⌈

*Parameters (inout):*

*Reentrancy:* Non Reentrant for same sn, otherwise Reentrant

27 of 43 Document ID 655: AUTOSAR\_SWS\_LargeDataCOM - AUTOSAR confidential -

error occurred. *Description:* This function is called to provide the received data of an I-PDU segment (N-PDU)

BufReq\_ReturnTypeBUFREQ\_OK: Data copied successfully

*Parameters (out):* bufferSizePtr Available receive buffer after data has been copied.

*Service name:* Rte\_LdComCbkStartOfReception\_<sn>

*Reentrancy:* Non Reentrant for same sn, otherwise Reentrant

)

None

**8.6.3.4 Rte\_LdComCbkCopyRxData\_<sn>**

)

None

*Sync/Async:* Synchronous

*Parameters (in):*

*Parameters (inout):*

*Return value:*

*Service name:* Rte\_LdComCbkCopyRxData\_<sn>

*Sync/Async:* Synchronous

*Parameters (in):*

*Parameters (inout):*

*Parameters (out):*

*Return value:*

⌋ (SRS\_Com\_02109)

**[SWS\_LDCOM\_00039]** ⌈

*Syntax:* BufReq\_ReturnType Rte\_LdComCbkStartOfReception\_<sn>( const PduInfoType\* info, PduLengthType TpSduLength, PduLengthType\* bufferSizePtr

info Pointer to a PduInfoType structure containing the payload

parameter is set to NULL\_PTR.

bufferSizePtr Available receive buffer in the receiving module. This

BufReq\_ReturnTypeBUFREQ\_OK: Connection has been accepted. bufferSizePtr

fragmented into multiple N-PDUs (FF with one or more following CFs) or might consist of a single N-PDU (SF). The service shall provide the currently available

info Provides the source buffer (SduDataPtr) and the number of bytes to be copied (SduLength).

SduDataPtr may be a NULL\_PTR.

An SduLength of 0 can be used to query the current amount of available buffer in the upper layer module. In this case, the

BUFREQ\_E\_NOT\_OK: Data was not copied because an

maximum buffer size when invoked with TpSduLength equal to 0.

size of 0 shall be indicated by bufferSizePtr.

transport protocol module.

TpSduLength Total length of the N-SDU to be received.

unchanged. *Description:* This function is called at the start of receiving an N-SDU. The N-SDU might be

*Syntax:* BufReq\_ReturnType Rte\_LdComCbkCopyRxData\_<sn>( const PduInfoType\* info, PduLengthType\* bufferSizePtr

*Reentrancy:* Non Reentrant for same sn, otherwise Reentrant

data (without protocol information) and payload length of the first frame or single frame of a transport protocol I-PDU reception, and the MetaData related to this PDU. If neither first/single frame data nor MetaData are available, this

parameter will be used to compute the Block Size (BS) in the

indicates the available receive buffer; reception is continued. If no buffer of the requested size is available, a receive buffer

BUFREQ\_E\_NOT\_OK: Connection has been rejected; reception is aborted. bufferSizePtr remains unchanged. BUFREQ\_E\_OVFL: No buffer of the required length can be provided; reception is aborted. bufferSizePtr remains

28 of 43 Document ID 655: AUTOSAR\_SWS\_LargeDataCOM - AUTOSAR confidential -

PduInfoPtr Contains a pointer to a buffer (SduDataPtr) to where the SDU

data shall be copied, and the available buffer size in SduLengh.

*Syntax:* Std\_ReturnType Rte\_LdComCbkTriggerTransmit\_<sn>( PduInfoType\* PduInfoPtr

*Description:* Indication of a received PDU from a lower layer communication interface module.

to the upper layer.

**8.6.3.5 Rte\_LdComCbkTpRxIndication\_<sn>**

*Service name:* Rte\_LdComCbkTpRxIndication\_<sn>

)

None

**8.6.3.6 Rte\_LdComCbkRxIndication\_<sn>**

)

None

⌋ (SRS\_Rte\_00246, SRS\_Com\_02110)

)

*Sync/Async:* Synchronous

*Parameters (in):* None

*Parameters (inout):*

**8.6.3.7 Rte\_LdComCbkTriggerTransmit\_<sn>**

*Service name:* Rte\_LdComCbkTriggerTransmit\_<sn>

*Reentrancy:* Non Reentrant for same sn, otherwise Reentrant

*Sync/Async:* Synchronous

*Parameters (in):*

*Parameters (out):* None *Return value:* None

**[SWS\_LDCOM\_00042]** ⌈

*Parameters (inout):*

*Service name:* Rte\_LdComCbkRxIndication\_<sn>

*Syntax:* void Rte\_LdComCbkRxIndication\_<sn>(

*Reentrancy:* Non Reentrant for same sn, otherwise Reentrant

this PDU.

*Sync/Async:* Synchronous

*Parameters (out):* None *Return value:* None

⌋ (SRS\_Com\_02109)

**[SWS\_LDCOM\_00041]** ⌈

*Parameters (inout):*

*Syntax:* void Rte\_LdComCbkTpRxIndication\_<sn>(

*Reentrancy:* Non Reentrant for same sn, otherwise Reentrant *Parameters (in):* result Result of the reception.

Std\_ReturnType result

*Description:* Called after an I-PDU has been received via the TP API, the result indicates

whether the transmission was successful or not.

const PduInfoType\* PduInfoPtr

PduInfoPtr Contains the length (SduLength) of the received PDU, a pointer to a

buffer (SduDataPtr) containing the PDU, and the MetaData related to

⌋ (SRS\_Com\_02109)

**[SWS\_LDCOM\_00040]** ⌈

Each call to this function provides the next part of the I-PDU data.

The size of the remaining data is written to the position indicated by bufferSizePtr.

On return, the service will indicate the length of the copied SDU

E\_NOT\_OK: No SDU data has been copied. PduInfoPtr must not be used since it may contain a NULL pointer or point to invalid

Std\_ReturnType E\_OK: SDU has been copied and SduLength indicates the

available data fits into the buffer size reported by PduInfoPtr->SduLength. If it fits, it shall copy its data into the buffer provided by PduInfoPtr->SduDataPtr and update the length of the actual copied data in PduInfoPtr->SduLength.

data in SduLength.

data.

**8.6.3.8 Rte\_LdComCbkTxConfirmation\_<sn>**

*Service name:* Rte\_LdComCbkTxConfirmation\_<sn>

*Syntax:* void Rte\_LdComCbkTxConfirmation\_<sn>(

*Reentrancy:* Non Reentrant for same sn, otherwise Reentrant *Parameters (in):* result E\_OK: The PDU was transmitted.

Std\_ReturnType result

PDU, or the failure to transmit a PDU.

number of copied bytes.

*Description:* Within this API, the upper layer module (called module) shall check whether the

If not, it returns E\_NOT\_OK without changing PduInfoPtr.

E\_NOT\_OK: Transmission of the PDU failed.

*Description:* The lower layer communication interface module confirms the transmission of a

*Parameters (out):* None

⌋ (SRS\_Com\_02111)

**[SWS\_LDCOM\_00053]** ⌈

)

None

*Sync/Async:* Synchronous

*Parameters (out):* None *Return value:* None

<span id="page-28-0"></span>⌋ (SRS\_Com\_02044)

**8.7 Service Interfaces**

*Return value:*

*Parameters (inout):*

None.

29 of 43 Document ID 655: AUTOSAR\_SWS\_LargeDataCOM - AUTOSAR confidential -

PduR\_LdComTransmit(Std\_ReturnType, PduIdType,

E\_OK()

LdCom\_CopyTxData(BufReq\_ReturnType, PduIdType, const

BUFREQ\_OK()

LdCom\_TpTxConfirmation(PduIdType, Std\_ReturnType)

const PduInfoType\*)

«module» PduR

30 of 43 Document ID 655: AUTOSAR\_SWS\_LargeDataCOM - AUTOSAR confidential -

<span id="page-29-0"></span>**9 Sequence diagrams**

**9.1 Transmission**

loop until all segments transmitted

const RetryInfoType\*, PduLengthType\*)

**Figure 1 - Transmission via TP-API**

<span id="page-29-2"></span>**9.1.1 TP-API**

«module» Rte

<span id="page-29-1"></span>interactions between RTE and PduR.

LdCom\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

E\_OK()

BUFREQ\_OK()

Rte\_LdComCbkTpTxConfirmation\_<sn>(Std\_ReturnType)

This chapter contains sequence charts showing the involvement of LdCom into

«module» LdCom

Rte\_LdComCbkCopyTxData\_<sn>(BufReq\_ReturnType, const PduInfoType\*, PduInfoType\*, RetryInfoType\*, PduLengthType\*)

> «module» PduR

> > «module» PduR

31 of 43 Document ID 655: AUTOSAR\_SWS\_LargeDataCOM - AUTOSAR confidential -

«module» LdCom

PduInfoType\*)

«module» LdCom

LdCom\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*) PduR\_LdComTransmit(Std\_ReturnType, PduIdType, const

E\_OK()

Rte\_LdComCbkTxConfirmation\_<sn>(Std\_ReturnType)

LdCom\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

E\_OK()

Rte\_LdComCbkTriggerTransmit\_<sn>(Std\_ReturnType, PduInfoType\*) E\_OK()

Rte\_LdComCbkTxConfirmation\_<sn>(Std\_ReturnType)

PduInfoType\*)

E\_OK()

LdComTxConfirmation(PduIdType, Std\_ReturnType)

PduR\_LdComTransmit(Std\_ReturnType, PduIdType, const

E\_OK()

LdCom\_TriggerTransmit(Std\_ReturnType, PduIdType, PduInfoType\*)

E\_OK()

LdCom\_TxConfirmation(PduIdType, Std\_ReturnType)

<span id="page-30-0"></span>**9.1.2 IF-API**

«module» Rte

opt TxConfirmation

<span id="page-30-1"></span>**Figure 2 - Transmission via IF-API**

**9.1.3 TriggerTransmit**

«module» Rte

opt

opt

LdCom\_StartOfReception(BufReq\_ReturnType, PduIdType, const PduInfoType\*,

BUFREQ\_OK()

BUFREQ\_OK()

LdCom\_TpRxIndication(PduIdType, Std\_ReturnType)

LdCom\_RxIndication(PduIdType, const PduInfoType\*)

LdCom\_CopyRxData(BufReq\_ReturnType, PduIdType, const PduInfoType\*, PduLengthType\*)

PduLengthType, PduLengthType\*)

«module» PduR

> «module» PduR

32 of 43 Document ID 655: AUTOSAR\_SWS\_LargeDataCOM - AUTOSAR confidential -

«module» LdCom

«module» LdCom

<span id="page-31-0"></span>**Figure 3 – TriggerTransmit**

**9.2 Reception**

<span id="page-31-1"></span>**9.2.1 TP-API**

«module» Rte

loop until all segments received

**Figure 4 - Reception via TP-API**

**Figure 5 - Reception via IF-API**

<span id="page-31-2"></span>**9.2.2 IF-API**

«module» Rte

Rte\_LdComCbkStartOfReception\_<sn>(BufReq\_ReturnType, const PduInfoType\*, PduLengthType, PduLengthType\*)

BUFREQ\_OK()

Rte\_LdComCbkCopyRxData\_<sn>(BufReq\_ReturnType,

BUFREQ\_OK()

Rte\_LdComCbkTpRxIndication\_<sn>(Std\_ReturnType)

Rte\_LdComCbkRxIndication\_<sn>(const PduInfoType\*)

const PduInfoType\*, PduLengthType\*)

33 of 43 Document ID 655: AUTOSAR\_SWS\_LargeDataCOM - AUTOSAR confidential -

<span id="page-32-0"></span>**10 Configuration specification**

**10.1.1 LdCom**

*Included Containers* 

Chapter 10.1 specifies the structure (containers) and the parameters of LdCom.

The following chapters summarize all configuration parameters. The detailed

*Supported Config Variants* VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

LdComConfig 1 This container contains the configuration parameters and sub

LdComGeneral 1 Contains the general configuration parameters of the LdCom

module.

containers of the AUTOSAR LdCom module.

<span id="page-32-1"></span>Chapter 10.2 specifies additionally published information of LdCom.

<span id="page-32-2"></span>meanings of the parameters describe Chapters [0](#page-10-1) and Chapter [8.](#page-16-0)

*Module Description* Configuration of the AUTOSAR LdCom module.

**10.1Containers and configuration parameters**

*SWS Item* **ECUC\_LdCom\_00001 :** 

*Container Name Multiplicity Scope / Dependency* 

*Module Name LdCom*

*Post-Build Variant Support* true

> LdComVersionInfoApi : EcucBooleanParamDef defaultValue = false

> LdComDevErrorDetect : EcucBooleanParamDef defaultValue = false

+parameter

+parameter

34 of 43 Document ID 655: AUTOSAR\_SWS\_LargeDataCOM - AUTOSAR confidential -

*Description* Contains the general configuration parameters of the LdCom module.

*Description* This container contains the configuration parameters and sub containers of

LdComIPdu 0..\* Contains the configuration parameters of the IPdu inside LdCom.

the AUTOSAR LdCom module.

LdComGeneral : EcucParamConfContainerDef

+container

AUTOSARParameterDefinition : EcucDefinitionCollection *(from ECUCParameterDefinitions)*

LdCom :EcucModuleDef

LdComConfig : EcucParamConfContainerDef

LdComIPdu : EcucParamConfContainerDef

<span id="page-33-0"></span>**Figure 6 : Configuration LdCom**

*SWS Item* **ECUC\_LdCom\_00003 :** 

*SWS Item* **ECUC\_LdCom\_00004 :** 

*SWS Item* **ECUC\_LdCom\_00020 :**  *Name* LdComDevErrorDetect

*Container Name* LdComGeneral

*Parent Container* LdComGeneral

*Container Name Multiplicity Scope / Dependency* 

*Container Name* LdComConfig

lowerMultiplicity = 0 upperMultiplicity = \*

**10.1.2 LdComConfig**

*Configuration Parameters* 

<span id="page-33-1"></span>**10.1.3 LdComGeneral**

*Configuration Parameters* 

*Included Containers* 

+subContainer

upperMultiplicity = 1 lowerMultiplicity = 0

+module

+container

35 of 43 Document ID 655: AUTOSAR\_SWS\_LargeDataCOM - AUTOSAR confidential -

This setting is used by RTE to invoke the proper API.

*Description* Defines if this I-PDU is a normal I-PDU that shall be sent unfragmented or if this is

*Description* Switches the development error detection and notification on or off.

*Multiplicity* 1

*Multiplicity* 1

*No Included Containers* 

<span id="page-34-0"></span>**10.1.4 LdComIPdu**

*Post-Build Variant* 

*Class* 

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Container Name* LdComIPdu

*SWS Item* **ECUC\_LdCom\_00002 :** 

*Name* LdComApiType *Parent Container* LdComIPdu

*Multiplicity* true

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_LdCom\_00012 :**  *Name* LdComVersionInfoApi *Parent Container* LdComGeneral

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_LdCom\_00006 :** 

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* Contains the configuration parameters of the IPdu inside LdCom.

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

a large I-PDU that shall be sent via the Transport Protocol of the underlying bus.

*Link time* -- *Post-build time* --

*Description* Activate/Deactivate the version information API (LdCom\_GetVersionInfo).

 True: version information API activated False: version information API deactivated

 true: detection and notification is enabled. false: detection and notification is disabled.

36 of 43 Document ID 655: AUTOSAR\_SWS\_LargeDataCOM - AUTOSAR confidential -

*Description* Only on receiver side: Name of Rte\_LdComCbkCopyRxData callback

*Type* EcucEnumerationParamDef

<span id="page-35-0"></span>scope: ECU

*SWS Item* **ECUC\_LdCom\_00005 :** 

*Name* LdComHandleId *Parent Container* LdComIPdu

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Parent Container* LdComIPdu

*Multiplicity* 1

*Post-Build Variant Value* false

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*Range* 0 .. 65535

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_LdCom\_00007 :**  *Name* LdComIPduDirection

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_LdCom\_00013 :**  *Name* LdComRxCopyRxData

*Type* EcucFunctionNameDef

*Parent Container* LdComIPdu

*Multiplicity* 0..1

*Default value* --

sent or received.

*Range* LDCOM\_RECEIVE --

*Post-Build Variant Value* false

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*Range* LDCOM\_IF sent or received via interface API.

*Post-build time* --

*Description* This is the ID used by RTE to invoke LdCom.

*Value Configuration Class Pre-compile time* X All Variants

the RTE.

LDCOM\_TP sent or received via transport protocol

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME, VARIANT-

The same ID is used for invocations by PduR.

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Description* The direction defines if this IPdu, and therefore the contributing signal, shall be

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME, VARIANT-

POST-BUILD

*Link time* -- *Post-build time* --

LDCOM\_SEND --

*Post-build time* --

function to be called.

API.

A corresponding shortName is created, which is used for the invocations of

POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE

*Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

function to be called.

function to be called.

*Description* Only on receiver side: Name of Rte\_LdComCbkRxIndication callback

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

37 of 43 Document ID 655: AUTOSAR\_SWS\_LargeDataCOM - AUTOSAR confidential -

*Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-

*Description* Only on receiver side: Name of Rte\_LdComCbkStartOfReception callback

*maxLength* - *minLength* - *regularExpression* --

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Parent Container* LdComIPdu

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* --

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Parent Container* LdComIPdu

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* --

*Multiplicity* false *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_LdCom\_00015 :**  *Name* LdComRxStartOfReception

*Type* EcucFunctionNameDef

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_LdCom\_00014 :**  *Name* LdComRxIndication

*Type* EcucFunctionNameDef

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

function to be called.

*Description* Only on sender side: Name of Rte\_LdComCbkTpTxConfirmation callback

function to be called.

*Description* Only on receiver side: Name of Rte\_LdComCbkTpRxIndication callback

*Pre-compile time* X VARIANT-PRE-COMPILE

*Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Scope / Dependency* scope: ECU

*Parent Container* LdComIPdu

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* --

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Parent Container* LdComIPdu

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* --

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_LdCom\_00017 :**  *Name* LdComTpTxConfirmation

*Type* EcucFunctionNameDef

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_LdCom\_00016 :**  *Name* LdComTpRxIndication

*Type* EcucFunctionNameDef

38 of 43 Document ID 655: AUTOSAR\_SWS\_LargeDataCOM - AUTOSAR confidential -

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

39 of 43 Document ID 655: AUTOSAR\_SWS\_LargeDataCOM - AUTOSAR confidential -

*Description* Only on sender side: Name of Rte\_LdComCbkTriggerTransmit callback

*SWS Item* **ECUC\_LdCom\_00021 :**  *Name* LdComTxConfirmation

*Type* EcucFunctionNameDef

*Description* Only on sender side: Name of Rte\_LdComCbkTxConfirmation callback

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Only on sender side: Name of Rte\_LdComCbkCopyTxData callback

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

function to be called.

*Pre-compile time* X VARIANT-PRE-COMPILE

*Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

function to be called. If defined TriggerTransmit has to be supported for

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

function to be called.

*Parent Container* LdComIPdu

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* --

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Parent Container* LdComIPdu

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* --

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Parent Container* LdComIPdu

*Multiplicity* 0..1

*SWS Item* **ECUC\_LdCom\_00019 :**  *Name* LdComTxTriggerTransmit

*Type* EcucFunctionNameDef

this signal.

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_LdCom\_00018 :**  *Name* LdComTxCopyTxData

*Type* EcucFunctionNameDef

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

<span id="page-39-0"></span>*Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

ISignal (System Template).

*Type* Foreign reference to [ I-SIGNAL-TO-I-PDU-MAPPING ]

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Reference to the ISignalToIPduMapping that contains a reference to the

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

40 of 43 Document ID 655: AUTOSAR\_SWS\_LargeDataCOM - AUTOSAR confidential -

*Default value* - *maxLength* - *minLength* - *regularExpression* --

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Name* LdComPduRef *Parent Container* LdComIPdu

*Type* Reference to [ Pdu ]

*SWS Item* **ECUC\_LdCom\_00011 :** 

*Name* LdComSystemTemplateSignalRef

*Multiplicity* 1

*Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Parent Container* LdComIPdu

*Scope / Dependency* scope: ECU

*Multiplicity* 0..1

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Post-Build Variant* 

*No Included Containers* 

*Class* 

*SWS Item* **ECUC\_LdCom\_00010 :** 

*Description* Reference to the global Pdu.

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

> PduLength : EcucIntegerParamDef min = 0 max = 4294967295 *(from EcucPdu)*

Pdu : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

*(from EcucPdu)*

CoreCommunication::ISignalToIPduMapping + packingByteOrder :ByteOrderEnum [0..1]

System Template

+ transferProperty :TransferPropertyEnum [0..1] + updateIndicationBitPosition :Integer [0..1]

+ startPosition :Integer [0..1]

LDCOM\_RECEIVE :EcucEnumerationLiteralDef

LDCOM\_TP :EcucEnumerationLiteralDef

LdComTxCopyTxData : EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = 1

LdComRxStartOfReception : EcucFunctionNameDef lowerMultiplicity = 0

EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = 1

EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = 1

LDCOM\_IF :EcucEnumerationLiteralDef

LDCOM\_SEND :EcucEnumerationLiteralDef

+parameter

+destination

*Identifiable*

41 of 43 Document ID 655: AUTOSAR\_SWS\_LargeDataCOM - AUTOSAR confidential -

LdComRxCopyRxData : upperMultiplicity = 1

upperMultiplicity = 1 LdComTpTxConfirmation :

+literal

+literal

+literal

+literal

+parameter

+parameter

+parameter

upperMultiplicity = 1 LdComTpRxIndication :

+parameter

LdComConfig : EcucParamConfContainerDef

LdComIPdu : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

LdComHandleId : EcucIntegerParamDef symbolicNameValue = true

LdComPduRef : EcucReferenceDef

lowerMultiplicity = 0 upperMultiplicity = 1

LdComIPduDirection : EcucEnumerationParamDef

LdComApiType : EcucEnumerationParamDef

LdComTxConfirmation : EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

**Figure 7 : Configuration LdComIPdu**

LdComTxTriggerTransmit : EcucFunctionNameDef lowerMultiplicity = 0

LdComRxIndication : EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = 1

EcucFunctionNameDef lowerMultiplicity = 0

LdComSystemTemplateSignalRef : EcucForeignReferenceDef destinationType = I-SIGNAL-TO-I-PDU-MAPPING

min = 0 max = 65535

+parameter

+reference

+reference

42 of 43 Document ID 655: AUTOSAR\_SWS\_LargeDataCOM - AUTOSAR confidential -

<span id="page-41-0"></span>**10.2Published Information**

Published information contains data defined by the implementer of the SW module that does not change when the module is adapted (i.e. configured) to the actual HW/SW environment. It thus contains version and manufacturer information.

43 of 43 Document ID 655: AUTOSAR\_SWS\_LargeDataCOM - AUTOSAR confidential -

<span id="page-42-0"></span>**11 Not applicable requirements**

None at this point in time.