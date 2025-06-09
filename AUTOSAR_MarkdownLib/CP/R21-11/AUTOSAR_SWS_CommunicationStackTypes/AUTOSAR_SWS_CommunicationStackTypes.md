Communication Stack Types

Added CbkHandleIdType in Type

 Removed IcomConfigIdType and IcomSwitch\_ErrorType from Type

 Renamed of general types headers Changed Document Status from

 Removed Type BusTrcvErrorType because it is not used at all

addressing in Upper Layers using

Update of SWS document as per

Updated PduInfoType for

BSW General document

definitions

definitions

Final to published

Editorial changes

Editorial changes

MetaData

Editorial Changes

1 of 26 Document ID 50: AUTOSAR\_SWS\_CommunicationStackTypes

**Document Change History**

**Date Release Changed by Change Description**

**Document Title** Specification of

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R21-11

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 50

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

2021-11-25 R21-11 AUTOSAR

2020-11-30 R20-11 AUTOSAR

2019-11-28 R19-11 AUTOSAR

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

MetaData information is added in

Removed the published information

Removed chapter(s) on change

Added support for Partial network

(SWS\_BSW\_General) added for SWS\_CommunicationStackTypes

Enumeration value TP\_NORETRY

Revised Notification type and

 ComStack Artifacts have been generated from BSW Model Update of SWS document for new

traceability mechanism

in RetryInfoType

ComStack\_Cfg.h

Add TPParameterType and

 ComStack\_Types.h divided into ComStack\_Types.h and

 PduIdType and PduLengthType defined in ComStack\_Cfg.h file

Added support for Pretended

PduInfoType

network data type

Editorial changes

documentation

RetryInfo type Additional input

data type

**Document Change History**

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Administration

Administration

Administration

2014-10-31 4.2.1 AUTOSAR

2014-03-31 4.1.3 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2 of 26 Document ID 50: AUTOSAR\_SWS\_CommunicationStackTypes

 Typo errors are corrected throughout the document General return codes for

TpDataStateType and

support

information

corrected

established

extended

changed

changed to

abstraction added Legal disclaimer revised

been updated

Legal disclaimer revised

Legal disclaimer revised

NotifResultType has been added to

Tp\_ChangeParameterRequest

store the Tp buffer status

RetryInfoType has been added to

Common Published information has

Chapter numbers in chapter 8.1

 New data type NetworkHandleType created according item Comtype026

Syntax correction in PduInfoType

Document meta information

 "Advice for users" revised "Revision Information" added

Small layout adaptations made

 Changed "sender" to "receiver" at NTFRSLT\_E\_WFT\_OVRN

NTFRSLT\_E\_TIMEOUT\_Bs

NTFRSLT\_E\_TIMEOUT\_BS NTFRSLT\_E\_TIMEOUT\_Cr

NTFRSLT\_E\_TIMEOUT\_CR Definitions according to compiler

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

Administration

Administration

Administration

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-07-24 2.1.16 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

2006-11-28 2.1.2 AUTOSAR

3 of 26 Document ID 50: AUTOSAR\_SWS\_CommunicationStackTypes

 Initial release (The V1.0.0 was only as Pre-Release available within

Release 1.0)

**Document Change History**

**Date Release Changed by Change Description**

Administration

2006-11-28 2.1.1 AUTOSAR

4 of 26 Document ID 50: AUTOSAR\_SWS\_CommunicationStackTypes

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

5 of 26 Document ID 50: AUTOSAR\_SWS\_CommunicationStackTypes

<span id="page-6-0"></span>**1 Introduction and functional overview**

changes when changing from supplier A to B.

compiler independent.

This document specifies the AUTOSAR communication stack type header file. It contains all types that are used across several modules of the communication stack of the basic software and all types of all basic software modules that are platform and

It is strongly recommended that those communication stack type files are unique within the AUTOSAR community to guarantee unique types and to avoid type

7 of 26 Document ID 50: AUTOSAR\_SWS\_CommunicationStackTypes

<span id="page-7-0"></span>**2 Acronyms and abbreviations**

**Acronym: Description:**

AUTOSAR glossary. These must appear in a local glossary.

API Application Programming Interface DCM Diagnostic Communication Manager

Acronyms and abbreviations that have a local scope are not contained in the

I-PDU Interaction Layer PDU. In AUTOSAR the Interaction Layer is equivalent to the Communication Services Layer.

L-PDU Data Link Layer PDU. In AUTOSAR the Data Link Layer is

N-PDU Network Layer PDU. In AUTOSAR the Network Layer is equivalent

Electronics). Initial project partners were BMW, Bosch,

OSEK/VDX In May 1993 OSEK has been founded as a joint project in the

Microcontroller Abstraction Layer.

to the Transport Protocol.

specifications were published.

SDU Service Data Unit - Payload of PDU

e.g. [lat.] exempli gratia = [eng.] for example

PDU Protocol Data Unit

TP Transport Protocol

i.e. [lat.] it est = [eng.] that is

**Abbreviation: Description:** Com Communication EcuC ECU Configuration

equivalent to the Communication Hardware Abstraction and

German automotive industry aiming at an industry standard for an open-ended architecture for distributed control units in vehicles. OSEK is an abbreviation for the German term "Offene Systeme und deren Schnittstellen für die Elektronik im Kraftfahrzeug" (English: Open Systems and the Corresponding Interfaces for Automotive

DaimlerChrysler, Opel, Siemens, VW and the IIIT of the University of Karlsruhe as co-ordinator. The French car manufacturers PSA and Renault joined OSEK in 1994 introducing their VDX-approach (Vehicle Distributed eXecutive) which is a similar project within the French automotive industry. At the first workshop on October 1995 the OSEK/VDX group presented the results of the harmonised specification between OSEK and VDX. After the 2nd international OSEK/VDX Workshop in October 1997 the 2nd versions of the

8 of 26 Document ID 50: AUTOSAR\_SWS\_CommunicationStackTypes

<span id="page-8-0"></span>**3 Related documentation**

AUTOSAR\_SRS\_BSWGeneral.pdf

[2] [SRSSPAL] General Requirements on

<span id="page-8-5"></span>AUTOSAR\_SWS\_Std\_Types.pdf

SPAL AUTOSAR\_SRS\_SPALGeneral.pdf

[3] [StdTypes] Specification of Standard Types

<span id="page-8-3"></span>[4] [PltfTypes] Specification of Platform Types AUTOSAR\_SWS\_Platform\_Types.pdf

<span id="page-8-4"></span>[5] [CompTypes] Specification of Compiler Abstraction AUTOSAR\_SWS\_CompilerAbstraction.pdf

[7] [FlexRayTP] Specification of FlexRay Transport Layer AUTOSAR\_SWS\_FlexRayTransportLayer.pdf

[8] [CANTRCV] Specification of CAN Transceiver Driver AUTOSAR\_SWS\_CANTransceiverDriver.pdf

[9] [FRTRCV] Specification of FlexRay Transceiver Driver AUTOSAR\_SWS\_FlexRayTransceiverDriver.pdf

[11] [BSWModule]List of Basic Software Modules

AUTOSAR\_TR\_BSWModuleList

AUTOSAR\_SWS\_BSWGeneral.pdf

<span id="page-8-2"></span>**3.2 Related standards and norms**

Network layer services

[10] [BSMDT]Basic Software Module Description Template,

[CProgLang] ISO/IEC 9899:1990 Programming Language – C

AUTOSAR\_TPS\_BSWModuleDescriptionTemplate.pdf

[12] [BSWGeneral]General Specification of Basic Software Modules

[6] [CANTP] Specification of CAN Transport Layer AUTOSAR\_SWS\_CANTransportLayer.pdf

[1] [GeneralSRS] General Requirements on Basic Software Modules

<span id="page-8-1"></span>**3.1 Input documents** 

9 of 26 Document ID 50: AUTOSAR\_SWS\_CommunicationStackTypes

[ISONM] ISO/IEC 15765-2; 2003 Diagnostics on Controller Area Networks (CAN) –

<span id="page-9-0"></span>**3.3 Related specification**

10 of 26 Document ID 50: AUTOSAR\_SWS\_CommunicationStackTypes

AUTOSAR provides a General Specification on Basic Software modules ( chapter

[3.1\)](#page-8-1) (SWS BSW General), which is also valid for Communication Stack Types.

required specification for Communication Stack Types.

Thus, the specification SWS BSW General shall be considered as additional and

<span id="page-10-0"></span>**4 Constraints and assumptions**

**4.2 Applicability to car domains**

**4.3 Applicability to safety related environments**

types. It does not include or implement any functionality.

No restrictions, because the subject of this specification is a header file specifying

<span id="page-10-1"></span>**4.1 Limitations**

<span id="page-10-2"></span>No limitations.

<span id="page-10-3"></span>No limitations.

11 of 26 Document ID 50: AUTOSAR\_SWS\_CommunicationStackTypes

<span id="page-11-0"></span>**5 Software Architecture**

both other files.

<span id="page-11-1"></span>**5.1 Dependencies to other modules**

The communication stack type header file defines communication types based on the platform types [\[PltfTypes\]](#page-8-3) (Platform\_Types.h) and Compiler (Compiler.h) header file [\[CompTypes\]](#page-8-4). To prevent multiple includes of header files, the communication stack header file includes the standard types header file [\[StdTypes\]](#page-8-5) which already includes

12 of 26 Document ID 50: AUTOSAR\_SWS\_CommunicationStackTypes

SWS\_Comtype\_00004, SWS\_Comtype\_00006, SWS\_Comtype\_00007, SWS\_Comtype\_00010, SWS\_Comtype\_00014, SWS\_Comtype\_00015, SWS\_Comtype\_00017, SWS\_Comtype\_00030

SWS\_Comtype\_00004, SWS\_Comtype\_00006, SWS\_Comtype\_00007, SWS\_Comtype\_00010, SWS\_Comtype\_00014, SWS\_Comtype\_00015, SWS\_Comtype\_00017, SWS\_Comtype\_00030

SWS\_Comtype\_00004, SWS\_Comtype\_00006, SWS\_Comtype\_00007, SWS\_Comtype\_00010, SWS\_Comtype\_00014, SWS\_Comtype\_00015, SWS\_Comtype\_00017, SWS\_Comtype\_00030

SWS\_COMTYPE\_91001

<span id="page-12-0"></span>**6 Requirements traceability**

SRS\_Com\_02043 AUTOSAR COM and

SRS\_Com\_02045 AUTOSAR COM and

SRS\_Com\_02095 AUTOSAR COM and

SRS\_Com\_02114 AUTOSAR COM and

large signals

Software Clusters

**Requirement Description Satisfied by**

LargeDataCOM shall provide a receive indication function

LargeDataCOM shall provide a function to request the transmit buffer data for lower layer triggered transmission

LargeDataCOM shall use the TP to fragment and reassemble

LargeDataCOM shall support independent development of CP

13 of 26 Document ID 50: AUTOSAR\_SWS\_CommunicationStackTypes

<span id="page-13-0"></span>**7 Functional specification**

SRS\_Com\_02045, SRS\_Com\_02095)

<span id="page-13-1"></span>**7.1 General issues**

SRS\_Com\_02095)

<span id="page-13-2"></span>**7.2 Error classification**

<span id="page-13-3"></span>**7.2.1 Development Errors**

<span id="page-13-4"></span>**7.2.2 Runtime Errors**

<span id="page-13-5"></span>**7.2.3 Transient Faults**

There are no runtime errors.

There are no transient faults.

<span id="page-13-6"></span>**7.2.4 Production Errors**

There are no production errors.

There are no development errors.

14 of 26 Document ID 50: AUTOSAR\_SWS\_CommunicationStackTypes

**[SWS\_Comtype\_00004]** ⌈It is not allowed to add any project or supplier specific

**[SWS\_Comtype\_00015]** ⌈Because many of the communication stack type are depending on the appropriate ECU, this file shall be generated dependent on the specific ECU configuration for each ECU independently. ⌋ (SRS\_Com\_02043,

**[SWS\_Comtype\_00030]** ⌈The value of PduIdType and PduLengthType shall be

EcuCPduCollection container respectively. ⌋ (SRS\_Com\_02043, SRS\_Com\_02045,

derived from the 'PduIdTypeEnum' and 'PduLengthTypeEnum' of the

extension to this file. Any extension invalidates the AUTOSAR conformity. ⌋

(SRS\_Com\_02043, SRS\_Com\_02045, SRS\_Com\_02095)

<span id="page-14-0"></span>**7.2.5 Extended Production Errors**

There are no extended production errors.

15 of 26 Document ID 50: AUTOSAR\_SWS\_CommunicationStackTypes

<span id="page-15-0"></span>**8 API specification**

<span id="page-15-1"></span>**8.1 Type definitions**

**[SWS\_COMTYPE\_00005]**⌈

*Basetype Variation*

Idmax> --

*via* ComStack\_Types.h

*Name* PduIdType

*Kind* Type

*Range* 0...<Pdu

*Derived from*

*Available* 

referencing.

⌋()

<span id="page-15-2"></span>**8.1.1 PduIdType**

16 of 26 Document ID 50: AUTOSAR\_SWS\_CommunicationStackTypes

There might be several ranges of PduIds in a module, one for each type of operation

uint16 The size of this global type depends on the maximum number of PDUs

uint8 The size of this global type depends on the maximum number of PDUs

Zero-based integer number The size of this global type depends on the maximum number of PDUs used within one software module. This parameter shall be generated by the generator tool depending on the value configured in EcuC virtual layer. This parameter shall be generated in ComStack\_Cfg.h file Example : If **no** software module deals with more PDUs that 256, this type can be set to uint8. If at least one software module handles more than 256 PDUs, this type

used within one software module.

used within one software module.

must globally be set to uint16.

*Description* This type is used within the entire AUTOSAR Com Stack except for bus drivers.

**[SWS\_Comtype\_00006]**⌈ Variables of this type serve as a unique identifier of a PDU

within a software module or a set thereof, and also for interaction of two software modules where the PduId of the corresponding target module is being used for

**[SWS\_Comtype\_00007]**⌈ In order to be able to perform table-indexing within a software module, variables of this type shall be zero-based and consecutive.

⌋(SRS\_Com\_02043, SRS\_Com\_02045, SRS\_Com\_02095)

performed within that module (e.g. sending and receiving). ⌋(SRS\_Com\_02043, SRS\_Com\_02045, SRS\_Com\_02095)

**[SWS\_Comtype\_00014]**⌈ PduIdmax, the maximum number of a PduId range, is the

uint16 The size of this global type depends on the maximum length of PDUs

uint32 The size of this global type depends on the maximum length of PDUs

uint8 The size of this global type depends on the maximum length of PDUs

Zero-based integer number The size of this global type depends on the maximum length of PDUs to be sent by an ECU. This parameter shall be generated by the generator tool depending on the value configured in EcuC virtual layer. This parameter shall be generated in ComStack\_Cfg.h file Example : If no segmentation is used the length depends on the maximum payload size of a frame of the underlying communication system (for FlexRay maximum size is 255, therefore uint8). If segmentation is used it depends on the maximum length of a segmented N-PDU (in general uint16 is

number -1 of PDUs dealt with in the corresponding type of operation within that

to be sent by an ECU.

to be sent by an ECU.

to be sent by an ECU.

used)

⌋(SRS\_Com\_02043, SRS\_Com\_02045, SRS\_Com\_02095)

⌋(SRS\_Com\_02043, SRS\_Com\_02045, SRS\_Com\_02095)

largest (possibly segmented) PDU to be sent by the ECU.

<span id="page-16-0"></span>⌋( SRS\_Com\_02043, SRS\_Com\_02045, SRS\_Com\_02095)

*Basetype Variation*

Lengthmax> --

bus drivers.

information is provided in number of bytes.

*via* ComStack\_Types.h

module.

**8.1.2 PduLengthType**

**[SWS\_COMTYPE\_00008]**⌈ *Name* PduLengthType

*Kind* Type

*Range* 0...<Pdu

*Available* 

⌋()

*Derived from*

17 of 26 Document ID 50: AUTOSAR\_SWS\_CommunicationStackTypes

**[SWS\_Comtype\_00017]**⌈ PduLengthmax, the maximum length of a Pdu, is the length of the

*Description* This type shall be used within the entire AUTOSAR Com Stack of an ECU except for

**[SWS\_Comtype\_00010]**⌈ Variables of this type serve as length information of a PDU. The length

*Comment* Pointer to the SDU (i.e. payload data) of the PDU. The type of this pointer depends on the memory model being used at compile time.

data items with more than 8 bits use platform byte order.

Variables of this type shall be used to store the basic information about a PDU of any type, namely a pointer variable pointing to its SDU (payload), a pointer to Meta Data of

Pointer to the meta data (e.g. CAN ID, socket ID, diagnostic addresses) of the PDU, consisting of a sequence of meta data items. The length and type of the meta data items is statically configured for each PDU. Meta

<span id="page-17-0"></span>**8.1.3 PduInfoType**

*Kind* Structure

*Elements*

*Description*

*Available* 

<span id="page-17-1"></span>⌋()

⌋()

**[SWS\_COMTYPE\_00011]**⌈ *Name* PduInfoType

SduDataPtr

MetaDataPtr

*Comment*

SduLength

*via* ComStack\_Types.h

**8.1.4 PNCHandleType**

**[SWS\_COMTYPE\_00036]**⌈

*Kind* Type

*Derived from* uint8

*Name* PNCHandleType

*Available via* ComStack\_Types.h

*Type* uint8\*

*Type* uint8\*

*Type* PduLengthType

*Comment* Length of the SDU in bytes.

*Description* Used to store the identifier of a partial network cluster.

the PDU, and the corresponding length of the SDU in bytes.

18 of 26 Document ID 50: AUTOSAR\_SWS\_CommunicationStackTypes

<span id="page-18-0"></span>**8.1.5 TPParameterType**

**[SWS\_COMTYPE\_00031]**⌈ *Name* TPParameterType

*Kind* Enumeration

TP\_

*via* ComStack\_Types.h

**8.1.6 BufReq\_ReturnType**

*Name* BufReq\_ReturnType

BUFREQ\_E\_

BUFREQ\_E\_

BUFREQ\_E\_

*via* ComStack\_Types.h

<span id="page-18-2"></span>**8.1.7 TpDataStateType**

**[SWS\_COMTYPE\_00027]**⌈

**[SWS\_COMTYPE\_00012]**⌈

*Kind* Enumeration

STMIN 0x00 Separation Time

TP\_BC 0x02 The Band width control parameter used in FlexRay transport

BUFREQ\_OK 0x00 Buffer request accomplished successful. This status shall

NOT\_OK 0x01 Buffer request not successful. Buffer cannot be accessed. This status shall have the value 1.

BUSY 0x02 Temporarily no buffer available. It's up the requester to retry

OVFL 0x03 No Buffer of the required length can be provided. This status

shall have the value 3.

*Description* Variables of this type shall be used to store the result of a buffer request.

request for a certain time. This status shall have the value 2.

have the value 0.

protocol module.

*Description* Specify the parameter to which the value has to be changed (BS or STmin).

TP\_BS 0x01 Block Size

*Range*

*Available* 

<span id="page-18-1"></span>⌋()

*Range*

*Available* 

⌋()

19 of 26 Document ID 50: AUTOSAR\_SWS\_CommunicationStackTypes

TP\_DATACONF indicates that all data, that have been copied so far, are confirmed and can be removed from the TP buffer. Data copied by this API call are excluded and

TP\_DATARETRY indicates that this API call shall

copyalready copied data in order to recover from an error. In this case TxTpDataCnt specifies the offset of the first

will be confirmed later.

byte to be copied by the API call.

CONFPENDING 0x02 TP\_CONFPENDING indicates that the previously copied data must remain in the TP.

*Name* TpDataStateType

TP\_

TP\_

*via* ComStack\_Types.h

**8.1.8 RetryInfoType**

*Kind* Structure

**[SWS\_COMTYPE\_00037]**⌈ *Name* RetryInfoType

TpDataState

TxTpDataCnt

*via* ComStack\_Types.h

**8.1.9 NetworkHandleType**

**[SWS\_COMTYPE\_00038]**⌈

*Type* TpDataStateType

*Type* PduLengthType

be retransmitted.

TP\_DATACONF 0x00

DATARETRY 0x01

*Description* Variables of this type shall be used to store the state of TP buffer.

*Kind* Enumeration

*Range*

*Available* 

*Elements*

*Available* 

<span id="page-19-1"></span>⌋()

<span id="page-19-0"></span>⌋()

20 of 26 Document ID 50: AUTOSAR\_SWS\_CommunicationStackTypes

*Comment* The enum type to be used to store the state of Tp buffer.

*Description* Variables of this type shall be used to store the information about Tp buffer handling.

*Comment* Offset from the current position which identifies the number of bytes to

*Name* NetworkHandleType

*via* ComStack\_Types.h

**8.1.10 CbkHandleIdType**

**[SWS\_COMTYPE\_91001]**{DRAFT} ⌈ *Name* CbkHandleIdType (draft)

*Available via* ComStack\_Types.h

*Kind* Type

*Derived from* uint16

⌋(SRS\_Com\_02114)

*Range* 0..255 -- Zero-based integer number

*Description* Used for the handle Ids of Com and LdCom user callbacks.

**Tags:** atp.Status=draft

communication channel.

*Description* Variables of the type NetworkHandleType shall be used to store the identifier of a

*Kind* Type

*from* uint8

*Variation* --

*Available* 

<span id="page-20-0"></span>⌋()

*Derived* 

21 of 26 Document ID 50: AUTOSAR\_SWS\_CommunicationStackTypes

<span id="page-21-0"></span>**8.2 Function definitions**

Not applicable.

22 of 26 Document ID 50: AUTOSAR\_SWS\_CommunicationStackTypes

<span id="page-22-0"></span>**9 Sequence diagrams**

Not applicable.

23 of 26 Document ID 50: AUTOSAR\_SWS\_CommunicationStackTypes

<span id="page-23-0"></span>**10 Configuration specification**

<span id="page-23-1"></span>**10.1Published parameters**

[12].

24 of 26 Document ID 50: AUTOSAR\_SWS\_CommunicationStackTypes

For details refer to the chapter 10.3 "Published Information" in "SWS\_BSWGeneral"

<span id="page-24-0"></span>**11 Not applicable requirements**

[SWS\_COMTYPE\_00042]⌈ These requirements are not applicable to this

specification.⌋( SRS\_BSW\_00344, SRS\_BSW\_00404, SRS\_BSW\_00405,

SRS\_BSW\_00345, SRS\_BSW\_00159, SRS\_BSW\_00167, SRS\_BSW\_00171, SRS\_BSW\_00380, SRS\_BSW\_00383, SRS\_BSW\_00388, SRS\_BSW\_00389, SRS\_BSW\_00390, SRS\_BSW\_00392, SRS\_BSW\_00393, SRS\_BSW\_00394, SRS\_BSW\_00395, SRS\_BSW\_00396, SRS\_BSW\_00397, SRS\_BSW\_00398, SRS\_BSW\_00399, SRS\_BSW\_00400, SRS\_BSW\_00342, SRS\_BSW\_00343, SRS\_BSW\_00160, SRS\_BSW\_00408, SRS\_BSW\_00346, SRS\_BSW\_00401, SRS\_BSW\_00168, SRS\_BSW\_00423, SRS\_BSW\_00101, SRS\_BSW\_00406, SRS\_BSW\_00416, SRS\_BSW\_00424, SRS\_BSW\_00425, SRS\_BSW\_00426, SRS\_BSW\_00427, SRS\_BSW\_00428, SRS\_BSW\_00429, SRS\_BSW\_00161, SRS\_BSW\_00162, SRS\_BSW\_00005, SRS\_BSW\_00164, SRS\_BSW\_00325, SRS\_BSW\_00413, SRS\_BSW\_00347, SRS\_BSW\_00314, SRS\_BSW\_00410, SRS\_BSW\_00361, SRS\_BSW\_00172, SRS\_BSW\_00323, SRS\_BSW\_00415, SRS\_BSW\_00007, SRS\_BSW\_00300, SRS\_BSW\_00307, SRS\_BSW\_00310, SRS\_BSW\_00373, SRS\_BSW\_00335, SRS\_BSW\_00411, SRS\_BSW\_00348, SRS\_BSW\_00353, SRS\_BSW\_00301, SRS\_BSW\_00302, SRS\_BSW\_00328, SRS\_BSW\_00312, SRS\_BSW\_00006, SRS\_BSW\_00357, SRS\_BSW\_00377, SRS\_BSW\_00304, SRS\_BSW\_00378, SRS\_BSW\_00306, SRS\_BSW\_00308, SRS\_BSW\_00309, SRS\_BSW\_00358, SRS\_BSW\_00407, SRS\_BSW\_00432, SRS\_BSW\_00433, SRS\_BSW\_00414, SRS\_BSW\_00359, SRS\_BSW\_00360, SRS\_BSW\_00330, SRS\_BSW\_00331, SRS\_BSW\_00009, SRS\_BSW\_00010, SRS\_BSW\_00333, SRS\_BSW\_00374, SRS\_BSW\_00379, SRS\_BSW\_00321, SRS\_BSW\_00341, SRS\_BSW\_00334, SRS\_BSW\_00336, SRS\_BSW\_00337, SRS\_BSW\_00369, SRS\_BSW\_00339, SRS\_BSW\_00422, SRS\_BSW\_00417, SRS\_BSW\_00409, SRS\_BSW\_00385, SRS\_BSW\_00386, SRS\_BSW\_00327, SRS\_BSW\_00350, SRS\_BSW\_00447, SRS\_BSW\_00456, SRS\_BSW\_00493, SRS\_BSW\_00488, SRS\_BSW\_00489, SRS\_BSW\_00490, SRS\_BSW\_00491, SRS\_BSW\_00492, SRS\_BSW\_00464, SRS\_BSW\_00465, SRS\_BSW\_00003, SRS\_BSW\_00004, SRS\_BSW\_00305, SRS\_BSW\_00318, SRS\_BSW\_00351, SRS\_BSW\_00384, SRS\_BSW\_00402, SRS\_BSW\_00403, SRS\_BSW\_00419, SRS\_BSW\_00437, SRS\_BSW\_00438, SRS\_BSW\_00439, SRS\_BSW\_00440, SRS\_BSW\_00441, SRS\_BSW\_00448, SRS\_BSW\_00449, SRS\_BSW\_00450, SRS\_BSW\_00451, SRS\_BSW\_00452, SRS\_BSW\_00453, SRS\_BSW\_00454, SRS\_BSW\_00457, SRS\_BSW\_00458, SRS\_BSW\_00459, SRS\_BSW\_00460, SRS\_BSW\_00461, SRS\_BSW\_00462, SRS\_BSW\_00463, SRS\_BSW\_00466, SRS\_BSW\_00467, SRS\_BSW\_00469, SRS\_BSW\_00470, SRS\_BSW\_00471, SRS\_BSW\_00472, SRS\_BSW\_00473, SRS\_BSW\_00477, SRS\_BSW\_00478, SRS\_BSW\_00479, SRS\_BSW\_00480, SRS\_BSW\_00481, SRS\_BSW\_00482, SRS\_BSW\_00483, SRS\_BSW\_00484, SRS\_BSW\_00485, SRS\_BSW\_00486, SRS\_BSW\_00487, SRS\_BSW\_00494, , SWS\_BSW\_00001, SWS\_BSW\_00002, SWS\_BSW\_00003, SWS\_BSW\_00004, SWS\_BSW\_00005, SWS\_BSW\_00006, SWS\_BSW\_00007, SWS\_BSW\_00008, SWS\_BSW\_00009, SWS\_BSW\_00010, SWS\_BSW\_00013, SWS\_BSW\_00014, SWS\_BSW\_00015, SWS\_BSW\_00016,

25 of 26 Document ID 50: AUTOSAR\_SWS\_CommunicationStackTypes

SWS\_BSW\_00017, SWS\_BSW\_00018, SWS\_BSW\_00019, SWS\_BSW\_00020, SWS\_BSW\_00021, SWS\_BSW\_00023, SWS\_BSW\_00024, SWS\_BSW\_00025, SWS\_BSW\_00029, SWS\_BSW\_00036, SWS\_BSW\_00037, SWS\_BSW\_00038, SWS\_BSW\_00039, SWS\_BSW\_00040, SWS\_BSW\_00041, SWS\_BSW\_00042, SWS\_BSW\_00043, SWS\_BSW\_00045, SWS\_BSW\_00046, SWS\_BSW\_00048, SWS\_BSW\_00049, SWS\_BSW\_00050, SWS\_BSW\_00051, SWS\_BSW\_00052, SWS\_BSW\_00054, SWS\_BSW\_00056, SWS\_BSW\_00057, SWS\_BSW\_00059, SWS\_BSW\_00060, SWS\_BSW\_00061, SWS\_BSW\_00063, SWS\_BSW\_00064, SWS\_BSW\_00065, SWS\_BSW\_00066, SWS\_BSW\_00068, SWS\_BSW\_00069, SWS\_BSW\_00071, SWS\_BSW\_00072, SWS\_BSW\_00073, SWS\_BSW\_00101, SWS\_BSW\_00102, SWS\_BSW\_00103, SWS\_BSW\_00104, SWS\_BSW\_00105, SWS\_BSW\_00110, SWS\_BSW\_00115, SWS\_BSW\_00116, SWS\_BSW\_00117, SWS\_BSW\_00119, SWS\_BSW\_00120, SWS\_BSW\_00121, SWS\_BSW\_00123, SWS\_BSW\_00124, SWS\_BSW\_00125, SWS\_BSW\_00126, SWS\_BSW\_00127, SWS\_BSW\_00129, SWS\_BSW\_00130, SWS\_BSW\_00131, SWS\_BSW\_00132, SWS\_BSW\_00133, SWS\_BSW\_00134, SWS\_BSW\_00135, SWS\_BSW\_00136, SWS\_BSW\_00137, SWS\_BSW\_00138, SWS\_BSW\_00142, SWS\_BSW\_00143, SWS\_BSW\_00144, SWS\_BSW\_00146, SWS\_BSW\_00147, SWS\_BSW\_00150, SWS\_BSW\_00152, SWS\_BSW\_00153, SWS\_BSW\_00154, SWS\_BSW\_00156, SWS\_BSW\_00157, SWS\_BSW\_00158, SWS\_BSW\_00160, SWS\_BSW\_00161, SWS\_BSW\_00162, SWS\_BSW\_00164, SWS\_BSW\_00167, SWS\_BSW\_00170, SWS\_BSW\_00171, SWS\_BSW\_00172, SWS\_BSW\_00173, SWS\_BSW\_00178, SWS\_BSW\_00179, SWS\_BSW\_00180, SWS\_BSW\_00181, SWS\_BSW\_00182, SWS\_BSW\_00183, SWS\_BSW\_00184, SWS\_BSW\_00186, SWS\_BSW\_00187, SWS\_BSW\_00188, SWS\_BSW\_00190, SWS\_BSW\_00191, SWS\_BSW\_00192, SWS\_BSW\_00200, SWS\_BSW\_00201, SWS\_BSW\_00202, SWS\_BSW\_00203, SWS\_BSW\_00204, SWS\_BSW\_00205, SWS\_BSW\_00206, SWS\_BSW\_00207, SWS\_BSW\_00208, SWS\_BSW\_00209, SWS\_BSW\_00210, SWS\_BSW\_00212, SWS\_BSW\_00218, SWS\_BSW\_00219, SWS\_BSW\_00222, SWS\_BSW\_00223, SWS\_BSW\_00224, SWS\_BSW\_00225, SWS\_BSW\_00226, SWS\_BSW\_00227, SWS\_BSW\_00228, SWS\_BSW\_00230, SWS\_BSW\_00231, SWS\_BSW\_00232, SWS\_BSW\_00233, SWS\_BSW\_00234, SWS\_BSW\_00235, SWS\_BSW\_00236, SWS\_BSW\_00237, SWS\_BSW\_00238, SWS\_BSW\_00239, SWS\_BSW\_00240, SWS\_BSW\_00241, SWS\_BSW\_00242, SWS\_BSW\_00243, SWS\_BSW\_00244, SWS\_BSW\_00249, SWS\_BSW\_00250, SWS\_BSW\_00251, SWS\_BSW\_00252, SWS\_BSW\_00253, SWS\_BSW\_00254, SRS\_Com\_00177, SRS\_Com\_00192, SRS\_Com\_00218, SRS\_Com\_02030, SRS\_Com\_02037, SRS\_Com\_02040, SRS\_Com\_02041, SRS\_Com\_02042, SRS\_Com\_02044, SRS\_Com\_02046, SRS\_Com\_02058, SRS\_Com\_02067, SRS\_Com\_02077, SRS\_Com\_02078, SRS\_Com\_02079, SRS\_Com\_02080, SRS\_Com\_02082, SRS\_Com\_02083, SRS\_Com\_02084, SRS\_Com\_02086, SRS\_Com\_02087, SRS\_Com\_02088, SRS\_Com\_02089, SRS\_Com\_02090, SRS\_Com\_02091, SRS\_Com\_02092, SRS\_Com\_02093, SRS\_Com\_02094, SRS\_Com\_02096, SRS\_Com\_02097, SRS\_Com\_02098, SRS\_Com\_02107, SRS\_Com\_02108, SRS\_Com\_02109, SRS\_Com\_02110, SRS\_Com\_02111, SRS\_Com\_02112, SRS\_Com\_02113,

26 of 26 Document ID 50: AUTOSAR\_SWS\_CommunicationStackTypes

SRS\_Com\_02114)