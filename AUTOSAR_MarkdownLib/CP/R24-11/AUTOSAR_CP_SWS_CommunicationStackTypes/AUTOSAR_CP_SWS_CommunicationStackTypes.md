**Document Title** Specification of Communication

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

**Document Identification No** 50

Stack Types

**Document Change History**

• No content changes

• Added ListElemStructType

TimeStampQualType

• Removed reference to CompilerAbstraction

definitions

definitions

published

• Editorial changes

• Editorial changes

5

1 of 27 Document ID 50: AUTOSAR\_CP\_SWS\_CommunicationStackTypes

• Added TimeTupleType, TimeStampType,

• Changed the size of PNCHandleType

• Added CbkHandleIdType in Type

• Removed IcomConfigIdType and IcomSwitch\_ErrorType from Type

• Renamed of general types headers

• Changed Document Status from Final to

• Removed Type BusTrcvErrorType because it is not used at all

Upper Layers using MetaData

• MetaData information is added in

• Added support for Pretended network

• Removed the published information

• Added support for Partial network data

• Revised Notfication type and RetryInfo

• Additional input (SWS\_BSW\_General)

SWS\_CommunicationStackTypes

• Update of SWS document for new

• ComStack\_Types.h divided into ComStack\_Types.h and

• Add TPParameterType and Enumeration value TP\_NORETRY in RetryInfoType

• PduIdType and PduLengthType defined

• ComStack Artifacts have been generated from BSW Model

traceability mechanism

ComStack\_Cfg.h

in ComStack\_Cfg.h file

• Removed chapter(s) on change

General document

• Editorial changes

PduInfoType

data type

• Editorial changes

documentation

type

type

added for

• Updated PduInfoType for addressing in

• Update of SWS document as per BSW

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

Administration

Administration

Administration

5

2 of 27 Document ID 50: AUTOSAR\_CP\_SWS\_CommunicationStackTypes

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2014-03-31 4.1.3

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

• Typo errors are corrected throughout the

NotifResultType has been added to support Tp\_ChangeParameterRequest

• Common Published information has

• TpDataStateType and RetryInfoType has been added to store the Tp buffer status

4

document

information

been updated

corrected

established

• Legal disclaimer revised

• Legal disclaimer revised

• Chapter numbers in chapter 8.1

• New data type NetworkHandleType created according item Comtype026

• Syntax correction in PduInfoType

• Small layout adaptations made

• "Revision Information" added

NTFRSLT\_E\_TIMEOUT\_BS

NTFRSLT\_E\_TIMEOUT\_CR

abstraction added

1.0)

3 of 27 Document ID 50: AUTOSAR\_CP\_SWS\_CommunicationStackTypes

• Legal disclaimer revised

• Definitions according to compiler

• Changed "sender" to "receiver" at NTFRSLT\_E\_WRT\_OVRN

• NTFRSLT\_E\_TIMEOUT\_Bs changed

• NTFRSLT\_E\_TIMEOUT\_Cr changed to

• Initial release (The V1.0.0 was only as Pre-Release availabel within Release

• "Advice for users" revised

• Document meta information extended

• General return codes for

Administration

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

2006-11-28 2.1.1 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

4 of 27 Document ID 50: AUTOSAR\_CP\_SWS\_CommunicationStackTypes

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-6-0) 7

[2 Acronyms and Abbreviations](#page-7-0) 8

[3 Related documentation](#page-8-0) 9

[4 Constraints and assumptions](#page-9-0) 10

[5 Dependencies to other modules](#page-10-0) 11

[6 Requirements Tracing](#page-11-0) 12

[7 Functional specification](#page-12-0) 13

[8 API specification](#page-14-0) 15

[9 Sequence diagrams](#page-23-0) 24

5 of 27 Document ID 50: AUTOSAR\_CP\_SWS\_CommunicationStackTypes

[8.1 Type definitions](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [8.1.1 PduIdType](#page-14-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [8.1.2 PduLengthType](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [8.1.3 PduInfoType](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [8.1.4 PNCHandleType](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [8.1.5 TPParameterType](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . 18 [8.1.6 BufReq\\_ReturnType](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . 18 [8.1.7 TpDataStateType](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . 19 [8.1.8 RetryInfoType](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [8.1.9 NetworkHandleType](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . 20 [8.1.10 CbkHandleIdType](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . . 20 [8.1.11 TimeTupleType](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [8.1.12 TimeStampType](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [8.1.13 TimeStampQualType](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . 22 [8.1.14 ListElemStructType](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . 23 [8.2 Function definitions](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23

[7.1 General issues](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [7.2 Error Classification](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [7.2.1 Development Errors](#page-12-3) . . . . . . . . . . . . . . . . . . . . . . . . 13 [7.2.2 Runtime Errors](#page-12-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [7.2.3 Production Errors](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . . 14 [7.2.4 Extended Production Errors](#page-13-1) . . . . . . . . . . . . . . . . . . . . 14 [7.3 Security Events](#page-13-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14

[3.1 Input documents & related standards and norms](#page-8-1) . . . . . . . . . . . . . 9 [3.2 Related specification](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9

[4.1 Limitations](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.2 Applicability to car domains](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.3 Applicability to safety related environments](#page-9-3) . . . . . . . . . . . . . . . . . 10

**Contents**

[10 Configuration specification](#page-24-0) 25

[A Not applicable requirements](#page-25-0) 26

[B Change history of AUTOSAR traceable items](#page-26-0) 27

6 of 27 Document ID 50: AUTOSAR\_CP\_SWS\_CommunicationStackTypes

[lease R24-11](#page-26-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [B.1.1 Added Specification Items in R24-11](#page-26-2) . . . . . . . . . . . . . . . 27 [B.1.2 Changed Specification Items in R24-11](#page-26-3) . . . . . . . . . . . . . 27 [B.1.3 Deleted Specification Items in R24-11](#page-26-4) . . . . . . . . . . . . . . 27

[B.1 Traceable item history of this document according to AUTOSAR Re-](#page-26-1)

[10.1 Published Information](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25

<span id="page-6-0"></span>**1 Introduction and functional overview**

compiler independent.

changing from supplier A to B.

This document specifies the AUTOSAR communication stack type header file. It contains all types that are used across several modules of the communication stack of the basic software and all types of all basic software modules that are platform and

It is strongly recommended that those communication stack type files are unique within the AUTOSAR community to guarantee unique types and to avoid type changes when

7 of 27 Document ID 50: AUTOSAR\_CP\_SWS\_CommunicationStackTypes

Communication Hardware Abstraction and Microcontroller Abstraction Layer.

automotive industry aiming at an industry standard for an open-ended architecture for distributed control units in vehicles. OSEK is an abbreviation for the German term "Offene Systeme und deren Schnittstellen für die Elektronik im Kraftfahrzeug" (English: Open Systems and the Corresponding Interfaces for Automotive Electronics). Initial project partners were BMW, Bosch, Daimler Chrysler, Opel, Siemens, VW and the IIIT of the University of Karlsruhe as co-ordinator. The French car manufacturers PSA and Renault joined OSEK in 1994 introducing their VDX-approach (Vehicle Distributed eXecutive) which is a similar project within the French automotive industry. At the first workshop on October 1995 the OSEK/VDX group presented the results of the harmonised specification between OSEK and VDX. After the 2nd international OSEK/VDX Workshop in October 1997 the 2nd versions of the specifications were published.

<span id="page-7-0"></span>**2 Acronyms and Abbreviations**

API Application Programming Interface DCM Diagnostic Communication Manager

**Acronym: Description:**

PDU Protocol Data Unit

TP Transport Protocol

**Abbreviation: Description:** Com Communication EcuC ECU Configuration

SDU Service Data Unit - Payload of PDU

e.g. [lat.] exempli gratia = [eng.] for example

i.e. [lat.] it est = [eng.] that is

The glossary below includes acronyms and abbreviations relevant to the Communica-

I-PDU Interaction Layer PDU. In AUTOSAR the Interaction Layer is equivalent to the Communication Services Layer. L-PDU Data Link Layer PDU. In AUTOSAR the Data Link Layer is equivalent to the

N-PDU Network Layer PDU. In AUTOSAR the Network Layer is equivalent to the Transport Protocol. OSEK/VDX In May 1993 OSEK has been founded as a joint project in the German

**Table 2.1: Acronyms used in the scope of this Document**

**Table 2.2: Abbreviations used in the scope of this Document**

8 of 27 Document ID 50: AUTOSAR\_CP\_SWS\_CommunicationStackTypes

tion Stack Types that are not included in the [\[1,](#page-8-3) AUTOSAR glossary].

<span id="page-8-0"></span>**3 Related documentation**

AUTOSAR\_FO\_TR\_Glossary

<span id="page-8-5"></span>[3] Requirements on Communication AUTOSAR\_CP\_RS\_COM

<span id="page-8-2"></span>**3.2 Related specification**

AUTOSAR\_CP\_SWS\_BSWGeneral

<span id="page-8-4"></span>[2] General Specification of Basic Software Modules

General], which is also valid for Communication Stack Types.

quired specification for Communication Stack Types.

<span id="page-8-3"></span>[1] Glossary

<span id="page-8-1"></span>**3.1 Input documents & related standards and norms**

AUTOSAR provides a General Specification on Basic Software modules [\[2,](#page-8-4) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

9 of 27 Document ID 50: AUTOSAR\_CP\_SWS\_CommunicationStackTypes

<span id="page-9-0"></span>**4 Constraints and assumptions**

<span id="page-9-2"></span>**4.2 Applicability to car domains**

<span id="page-9-3"></span>**4.3 Applicability to safety related environments**

types. It does not include or implement any functionality.

No restrictions, because the subject of this specification is a header file specifying

10 of 27 Document ID 50: AUTOSAR\_CP\_SWS\_CommunicationStackTypes

<span id="page-9-1"></span>**4.1 Limitations**

No limitations.

No restrictions.

<span id="page-10-0"></span>**5 Dependencies to other modules**

file [StdTypes] which already includes both other files.

The communication stack type header file defines communication types based on the platform types [PltfTypes] (Platform\_Types.h) header file. To prevent multiple includes of header files, the communication stack header file includes the standard types header

11 of 27 Document ID 50: AUTOSAR\_CP\_SWS\_CommunicationStackTypes

[\[SWS\\_Comtype\\_00004\]](#page-12-5) [\[SWS\\_Comtype\\_00006\]](#page-14-3) [\[SWS\\_Comtype\\_00007\]](#page-14-4) [\[SWS\\_Comtype\\_00010\]](#page-15-1) [\[SWS\\_Comtype\\_00014\]](#page-15-2) [\[SWS\\_Comtype\\_00015\]](#page-12-6) [\[SWS\\_Comtype\\_00017\]](#page-16-2) [\[SWS\\_Comtype\\_00030\]](#page-12-7)

[\[SWS\\_Comtype\\_00004\]](#page-12-5) [\[SWS\\_Comtype\\_00006\]](#page-14-3) [\[SWS\\_Comtype\\_00007\]](#page-14-4) [\[SWS\\_Comtype\\_00010\]](#page-15-1) [\[SWS\\_Comtype\\_00014\]](#page-15-2) [\[SWS\\_Comtype\\_00015\]](#page-12-6) [\[SWS\\_Comtype\\_00017\]](#page-16-2) [\[SWS\\_Comtype\\_00030\]](#page-12-7)

[\[SWS\\_Comtype\\_00004\]](#page-12-5) [\[SWS\\_Comtype\\_00006\]](#page-14-3) [\[SWS\\_Comtype\\_00007\]](#page-14-4) [\[SWS\\_Comtype\\_00010\]](#page-15-1) [\[SWS\\_Comtype\\_00014\]](#page-15-2) [\[SWS\\_Comtype\\_00015\]](#page-12-6) [\[SWS\\_Comtype\\_00017\]](#page-16-2) [\[SWS\\_Comtype\\_00030\]](#page-12-7)

[\[SWS\\_COMTYPE\\_91005\]](#page-22-2)

[\[SWS\\_COMTYPE\\_91001\]](#page-19-2)

[\[SWS\\_COMTYPE\\_91004\]](#page-21-1)

[\[SWS\\_COMTYPE\\_91005\]](#page-22-2)

The following tables reference the requirements specified in [\[3\]](#page-8-5) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific require-

<span id="page-11-6"></span>**[SRS\_Eth\_00105]** Support of time stamping in hardware [\[SWS\\_COMTYPE\\_91002\]](#page-20-2) [\[SWS\\_COMTYPE\\_91003\]](#page-20-3)

**Table 6.1: Requirements Tracing**

12 of 27 Document ID 50: AUTOSAR\_CP\_SWS\_CommunicationStackTypes

ment this means that this requirement is not fulfilled by this document.

**Requirement Description Satisfied by**

triggered transmission

shall support independent

shall provide a receive indication

shall provide a function to request the transmit buffer data for lower layer

development of CP Software Clusters

<span id="page-11-5"></span>**[SRS\_Eth\_00167]** PTP Physical Clock Adjustment [\[SWS\\_COMTYPE\\_91002\]](#page-20-2)

shall use the TP to fragment and reassemble large signals

<span id="page-11-0"></span>**6 Requirements Tracing**

<span id="page-11-7"></span>**[SRS\_BSW\_00441]** Naming convention for type, macro and function

<span id="page-11-1"></span>**[SRS\_Com\_02043]** AUTOSAR COM and LargeDataCOM

function

<span id="page-11-2"></span>**[SRS\_Com\_02045]** AUTOSAR COM and LargeDataCOM

<span id="page-11-3"></span>**[SRS\_Com\_02095]** AUTOSAR COM and LargeDataCOM

<span id="page-11-4"></span>**[SRS\_Com\_02114]** AUTOSAR COM and LargeDataCOM

<span id="page-11-8"></span>**[SRS\_Eth\_00172]** Ethernet Driver hardware supported data transfer

<span id="page-12-0"></span>**7 Functional specification**

extension invalidates the AUTOSAR conformity.c

*Upstream requirements:* [SRS\\_Com\\_02043,](#page-11-1) [SRS\\_Com\\_02045,](#page-11-2) [SRS\\_Com\\_02095](#page-11-3)

*Upstream requirements:* [SRS\\_Com\\_02043,](#page-11-1) [SRS\\_Com\\_02045,](#page-11-2) [SRS\\_Com\\_02095](#page-11-3)

*Upstream requirements:* [SRS\\_Com\\_02043,](#page-11-1) [SRS\\_Com\\_02045,](#page-11-2) [SRS\\_Com\\_02095](#page-11-3)

dIt is not allowed to add any project or supplier specific extension to this file. Any

dBecause many of the communication stack type are depending on the appropriate ECU, this file shall be generated dependent on the specific ECU configuration for each

dThe value of [PduIdType](#page-14-5) and [PduLengthType](#page-15-3) shall be derived from the 'PduIdType Enum' and 'PduLengthTypeEnum' of the EcuCPduCollection container respectively.c

Section "Error Handling" of the document [\[2\]](#page-8-4) "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, the following section specifies particular errors arranged in

13 of 27 Document ID 50: AUTOSAR\_CP\_SWS\_CommunicationStackTypes

<span id="page-12-1"></span>**7.1 General issues**

<span id="page-12-5"></span>**[SWS\_Comtype\_00004]**

<span id="page-12-6"></span>**[SWS\_Comtype\_00015]**

ECU independently.c

<span id="page-12-7"></span>**[SWS\_Comtype\_00030]**

<span id="page-12-2"></span>**7.2 Error Classification**

the respective subsections below.

There are no development errors.

<span id="page-12-3"></span>**7.2.1 Development Errors**

<span id="page-12-4"></span>**7.2.2 Runtime Errors**

There are no runtime errors.

BSW modules.

<span id="page-13-0"></span>**7.2.3 Production Errors**

<span id="page-13-2"></span>**7.3 Security Events**

There are no production errors.

<span id="page-13-1"></span>**7.2.4 Extended Production Errors**

There are no extended production errors.

The module does not report security events.

14 of 27 Document ID 50: AUTOSAR\_CP\_SWS\_CommunicationStackTypes

<span id="page-14-0"></span>**8 API specification**

**[SWS\_COMTYPE\_00005] Definition of datatype PduIdType** d

<span id="page-14-5"></span>*Basetype Variation*

uint16 The size of this global type depends on the maximum number of PDUs used within one software module.

uint8 The size of this global type depends on the maximum number of PDUs used within one software module.

*Range* 0...<PduIdmax> – Zero-based integer number The

*Description* This type is used within the entire AUTOSAR Com Stack except for bus drivers.

*Upstream requirements:* [SRS\\_Com\\_02043,](#page-11-1) [SRS\\_Com\\_02045,](#page-11-2) [SRS\\_Com\\_02095](#page-11-3)

*Upstream requirements:* [SRS\\_Com\\_02043,](#page-11-1) [SRS\\_Com\\_02045,](#page-11-2) [SRS\\_Com\\_02095](#page-11-3)

the corresponding target module is being used for referencing.c

performed within that module (e.g. sending and receiving).c

this type shall be zero-based and consecutive.

dVariables of this type serve as a unique identifier of a PDU within a software module or a set thereof, and also for interaction of two software modules where the PduId of

dIn order to be able to perform table-indexing within a software module, variables of

There might be several ranges of PduIds in a module, one for each type of operation

15 of 27 Document ID 50: AUTOSAR\_CP\_SWS\_CommunicationStackTypes

<span id="page-14-1"></span>**8.1 Type definitions**

*Name* PduIdType *Kind* Type

*Available via* ComStack\_Types.h

<span id="page-14-3"></span>**[SWS\_Comtype\_00006]**

<span id="page-14-4"></span>**[SWS\_Comtype\_00007]**

<span id="page-14-2"></span>**8.1.1 PduIdType**

*Derived from*

c

AUTOSAR CP R24-11

size of this global type depends on the maximum number of PDUs used within one software module. This parameter shall be generated by the generator tool depending on the value configured in EcuC virtual layer. This parameter shall be generated in ComStack\_Cfg.h file Example : If **no** software module deals with more PDUs that 256, this type can be set to uint8. If at least one software module handles more than 256 PDUs, this type must globally be

set to uint16.

<span id="page-15-2"></span>**[SWS\_Comtype\_00014]**

<span id="page-15-0"></span>**8.1.2 PduLengthType**

*Kind* Type

*Derived from*

*Name* PduLengthType

*Available via* ComStack\_Types.h

<span id="page-15-1"></span>**[SWS\_Comtype\_00010]**

provided in number of bytes.c

c

*Upstream requirements:* [SRS\\_Com\\_02043,](#page-11-1) [SRS\\_Com\\_02045,](#page-11-2) [SRS\\_Com\\_02095](#page-11-3)

**[SWS\_COMTYPE\_00008] Definition of datatype PduLengthType** d

<span id="page-15-3"></span>*Basetype Variation*

with in the corresponding type of operation within that module.c

dPduIdmax, the maximum number of a PduId range, is the number -1 of PDUs dealt

uint16 The size of this global type depends on the maximum length of PDUs to be sent by an ECU. uint32 The size of this global type depends on the maximum length of PDUs to be sent by an ECU.

uint8 The size of this global type depends on the maximum length of PDUs to be sent by an ECU.

*Range* 0...<PduLengthmax> – Zero-based integer number The

*Description* This type shall be used within the entire AUTOSAR Com Stack of an ECU except for bus drivers.

dVariables of this type serve as length information of a PDU. The length information is

16 of 27 Document ID 50: AUTOSAR\_CP\_SWS\_CommunicationStackTypes

*Upstream requirements:* [SRS\\_Com\\_02043,](#page-11-1) [SRS\\_Com\\_02045,](#page-11-2) [SRS\\_Com\\_02095](#page-11-3)

AUTOSAR CP R24-11

size of this global type depends on the maximum length of PDUs to be sent by an ECU. This parameter shall be generated by the generator tool depending on the value configured in EcuC virtual layer. This parameter shall be generated in ComStack\_Cfg.h file Example : If no segmentation is used the length depends on the maximum payload size of a frame of the underlying communication system (for FlexRay maximum size is 255, therefore uint8). If segmentation is used it depends on the maximum length of a segmented N-PDU (in general

uint16 is used)

<span id="page-16-2"></span>**[SWS\_Comtype\_00017]**

<span id="page-16-0"></span>**8.1.3 PduInfoType**

*Elements*

c

c

*Name* PduInfoType *Kind* Structure

segmented) PDU to be sent by the ECU.c

SduDataPtr

MetaDataPtr

SduLength

*Available via* ComStack\_Types.h

<span id="page-16-1"></span>**8.1.4 PNCHandleType**

*Kind* Type *Derived from* uint16

*Name* PNCHandleType

*Available via* ComStack\_Types.h

*Upstream requirements:* [SRS\\_Com\\_02043,](#page-11-1) [SRS\\_Com\\_02045,](#page-11-2) [SRS\\_Com\\_02095](#page-11-3)

**[SWS\_COMTYPE\_00011] Definition of datatype PduInfoType** d

*Type* uint8\*

*Type* uint8\*

*Type* [PduLengthType](#page-15-3)

the corresponding length of the SDU in bytes.

**[SWS\_COMTYPE\_00036] Definition of datatype PNCHandleType** d

17 of 27 Document ID 50: AUTOSAR\_CP\_SWS\_CommunicationStackTypes

*Description* Used to store the identifier of a partial network cluster.

*Comment* Length of the SDU in bytes.

*Description* Variables of this type shall be used to store the basic information about a PDU of any type,

dPduLengthmax, the maximum length of a Pdu, is the length of the largest (possibly

*Comment* Pointer to the SDU (i.e. payload data) of the PDU. The type of this

*Comment* Pointer to the meta data (e.g. CAN ID, socket ID, diagnostic addresses)

namely a pointer variable pointing to its SDU (payload), a pointer to Meta Data of the PDU, and

pointer depends on the memory model being used at compile time.

of the PDU, consisting of a sequence of meta data items. The length and type of the meta data items is statically configured for each PDU. Meta data items with more than 8 bits use platform byte order.

FlexRay transport protocol module.

status shall have the value 0.

be accessed. This status shall have the value

requester to retry request for a certain time. This status shall have the value 2.

provided. This status shall have the value 3.

<span id="page-17-0"></span>**8.1.5 TPParameterType**

*Range*

c

*Range*

c

*Name* TPParameterType *Kind* Enumeration

*Available via* ComStack\_Types.h

<span id="page-17-1"></span>**8.1.6 BufReq\_ReturnType**

*Name* BufReq\_ReturnType *Kind* Enumeration

*Available via* ComStack\_Types.h

**[SWS\_COMTYPE\_00031] Definition of datatype TPParameterType** d

*Description* Specify the parameter to which the value has to be changed (BS or STmin).

**[SWS\_COMTYPE\_00012] Definition of datatype BufReq\_ReturnType** d

*Description* Variables of this type shall be used to store the result of a buffer request.

TP\_STMIN 0x00 Separation Time TP\_BS 0x01 Block Size

TP\_BC 0x02 The Band width control parameter used in

BUFREQ\_OK 0x00 Buffer request accomplished successful. This

BUFREQ\_E\_NOT\_OK 0x01 Buffer request not successful. Buffer cannot

BUFREQ\_E\_BUSY 0x02 Temporarily no buffer available. It's up the

BUFREQ\_E\_OVFL 0x03 No Buffer of the required length can be

18 of 27 Document ID 50: AUTOSAR\_CP\_SWS\_CommunicationStackTypes

1.

have been copied so far, are confirmed and can be removed from the TP buffer. Data copied by this API call are excluded and will

shall copyalready copied data in order to recover from an error. In this case TxTpData Cnt specifies the offset of the first byte to be

previously copied data must remain in the TP.

be confirmed later.

copied by the API call.

<span id="page-18-0"></span>**8.1.7 TpDataStateType**

*Range*

c

*Elements*

c

*Name* TpDataStateType *Kind* Enumeration

*Available via* ComStack\_Types.h

<span id="page-18-1"></span>**8.1.8 RetryInfoType**

*Name* RetryInfoType *Kind* Structure

*Available via* ComStack\_Types.h

TpDataState

TxTpDataCnt

**[SWS\_COMTYPE\_00027] Definition of datatype TpDataStateType** d

*Description* Variables of this type shall be used to store the state of TP buffer.

**[SWS\_COMTYPE\_00037] Definition of datatype RetryInfoType** d

*Type* [TpDataStateType](#page-18-2)

*Type* [PduLengthType](#page-15-3)

<span id="page-18-2"></span>TP\_DATACONF 0x00 TP\_DATACONF indicates that all data, that

TP\_DATARETRY 0x01 TP\_DATARETRY indicates that this API call

TP\_CONFPENDING 0x02 TP\_CONFPENDING indicates that the

*Comment* The enum type to be used to store the state of Tp buffer.

be retransmitted.

19 of 27 Document ID 50: AUTOSAR\_CP\_SWS\_CommunicationStackTypes

*Description* Variables of this type shall be used to store the information about Tp buffer handling.

*Comment* Offset from the current position which identifies the number of bytes to

**[SWS\_COMTYPE\_00038] Definition of ImplementationDataType NetworkHandle**

*Range* 0..255 – Zero-based integer number *Description* Variables of the type NetworkHandleType shall be used to store the identifier of a communication

<span id="page-19-2"></span>**[SWS\_COMTYPE\_91001] Definition of datatype CbkHandleIdType**

20 of 27 Document ID 50: AUTOSAR\_CP\_SWS\_CommunicationStackTypes

*Description* Used for the handle Ids of Com and LdCom user callbacks.

**Tags:** atp.Status=draft

<span id="page-19-0"></span>**8.1.9 NetworkHandleType**

*Name* NetworkHandleType

*Available via* ComStack\_Types.h

<span id="page-19-1"></span>**8.1.10 CbkHandleIdType**

*Status:* DRAFT

*Kind* Type *Derived from* uint16

*Upstream requirements:* [SRS\\_Com\\_02114](#page-11-4)

*Name* CbkHandleIdType (draft)

*Available via* ComStack\_Types.h

channel.

*Kind* Type *Derived from* uint8

*Variation* –

**Type** d

c

d

c

<span id="page-20-0"></span>**8.1.11 TimeTupleType**

d

c

d

*Elements*

*Elements*

*Status:* DRAFT

*Name* TimeTupleType (draft)

*Available via* ComStackTypes.h

<span id="page-20-1"></span>**8.1.12 TimeStampType**

*Status:* DRAFT

*Kind* Structure

*Upstream requirements:* [SRS\\_Eth\\_00105](#page-11-6)

*Name* TimeStampType (draft)

<span id="page-20-4"></span>nanoseconds

seconds

*Type* uint32

*Type* uint32

*Comment* Nanoseconds part of the time

*Comment* 32 bit LSB of the 48 bits Seconds part of the time 5

21 of 27 Document ID 50: AUTOSAR\_CP\_SWS\_CommunicationStackTypes

*Kind* Structure

<span id="page-20-2"></span>**[SWS\_COMTYPE\_91002] Definition of datatype TimeTupleType**

*Type* [TimeStampType](#page-20-4)

*Type* [TimeStampType](#page-20-4)

*Type* [TimeStampQualType](#page-21-2)

*Comment* Status of time tuple *Description* The Time Tuple represents the clock values of two related HW clocks

<span id="page-20-3"></span>**[SWS\_COMTYPE\_91003] Definition of datatype TimeStampType**

*Comment* Value of the adjustable HW clock

• the value of the clock used for timestamping of frames

*Comment* Value of the clock, which is used of ingress/egress timestamping

• and the corresponding value of the adjustable HW clock, derived by cross-timestamping

*Upstream requirements:* [SRS\\_Eth\\_00167,](#page-11-5) [SRS\\_Eth\\_00105](#page-11-6)

timestampClockValue

disciplinedClockValue

**Tags:** atp.Status=draft

timeQuality

4

*Description* Variables of this type are used for expressing time stamps including relative time and absolute

• invalid value in nanoseconds: [0x3B9ACA00] to [0x3FFFFFFF]

calendar time. The absolute time starts at 1970-01-01.

<span id="page-21-1"></span>**[SWS\_COMTYPE\_91004] Definition of datatype TimeStampQualType**

<span id="page-21-2"></span>VALID 0 Timestamp is valid INVALID 1 Timestamp is invalid

*Description* Depending on the HW, quality information regarding the evaluated timestamp might be supported.

22 of 27 Document ID 50: AUTOSAR\_CP\_SWS\_CommunicationStackTypes

UNCERTAIN 2 Status of timestamp is uncertain

If not supported, the value shall be always Valid. For Uncertain and Invalid values, the upper layer

• 0 .. (2 <sup>48</sup> -1), i.e. 0 to 3257812230d [0xFFFF FFFF FFFF]

*Comment* 16 bit MSB of the 48 bits Seconds part of the time

secondsHi

*Type* uint16

Value range of Seconds part:

Value range of Nanoseconds part: • 0 to 999999999ns [0x3B9AC9FF]

• Bit 30 and 31 reserved, default: 0

**Tags:** atp.Status=draft

*Available via* ComStackTypes.h

<span id="page-21-0"></span>**8.1.13 TimeStampQualType**

*Status:* DRAFT

*Kind* Enumeration

*Available via* ComStackTypes.h

*Upstream requirements:* [SRS\\_Eth\\_00105](#page-11-6)

*Name* TimeStampQualType (draft)

shall discard the time stamp. **Tags:** atp.Status=draft

c

d

c

*Range*

<span id="page-22-0"></span>**8.1.14 ListElemStructType**

*Status:* DRAFT

*Kind* Structure

*Name* ListElemStructType (draft)

<span id="page-22-3"></span>DataLength

DataPtr

NextListElemPtr

**Tags:** atp.Status=draft

*Available via* ComStack\_Types.h

<span id="page-22-1"></span>**8.2 Function definitions**

Not applicable.

d

c

*Elements*

<span id="page-22-2"></span>**[SWS\_COMTYPE\_91005] Definition of datatype ListElemStructType**

*Comment* Represents length of data

*Comment* Represents pointer to data

*Comment* Pointer to next list element

*Description* This type defines one element of a single linked list. Each element represents on part of an

the most significiant part of the data block (e.g. Ethernet frame)

23 of 27 Document ID 50: AUTOSAR\_CP\_SWS\_CommunicationStackTypes

associated data block. The data block could form for example an Ethernet frame. Each element addresses a data location, the data length and a pointer to the next element. The last node (tail) has NextListElemPtr set to NUL\_PTR. The re-construction process of a data block (e.g. Ethernet frame) is performed by traversing from the first data element (head) to the last data element (tail). The single linked list is linked in network order (big-endian). Thus, the head element represents

*Type* [ListElemStructType\\*](#page-22-3)

*Upstream requirements:* [SRS\\_BSW\\_00441,](#page-11-7) [SRS\\_Eth\\_00172](#page-11-8)

*Type* uint16

*Type* uint8\*

24 of 27 Document ID 50: AUTOSAR\_CP\_SWS\_CommunicationStackTypes

<span id="page-23-0"></span>**9 Sequence diagrams**

Not applicable.

<span id="page-24-0"></span>**10 Configuration specification**

For details refer to the chapter 10.3 "Published Information" in [\[2\]](#page-8-4).

25 of 27 Document ID 50: AUTOSAR\_CP\_SWS\_CommunicationStackTypes

<span id="page-24-1"></span>**10.1 Published Information**

<span id="page-25-0"></span>**A Not applicable requirements**

*Upstream requirements:* SRS\_BSW\_00004, SRS\_BSW\_00101, SRS\_BSW\_00159, SRS\_BSW\_-

SRS\_Com\_02111, SRS\_Com\_02112, SRS\_Com\_02113

26 of 27 Document ID 50: AUTOSAR\_CP\_SWS\_CommunicationStackTypes

dThese requirements are not applicable to this specification.c

00167, SRS\_BSW\_00168, SRS\_BSW\_00171, SRS\_BSW\_00323, SRS\_BSW\_00336, SRS\_BSW\_00337, SRS\_BSW\_00339, SRS\_BSW\_- 00344, SRS\_BSW\_00345, SRS\_BSW\_00369, SRS\_BSW\_00380, SRS\_BSW\_00383, SRS\_BSW\_00384, SRS\_BSW\_00385, SRS\_BSW\_- 00386, SRS\_BSW\_00388, SRS\_BSW\_00389, SRS\_BSW\_00390, SRS\_BSW\_00392, SRS\_BSW\_00393, SRS\_BSW\_00394, SRS\_BSW\_- 00395, SRS\_BSW\_00396, SRS\_BSW\_00397, SRS\_BSW\_00398, SRS\_BSW\_00399, SRS\_BSW\_00400, SRS\_BSW\_00402, SRS\_BSW\_- 00403, SRS\_BSW\_00404, SRS\_BSW\_00405, SRS\_BSW\_00406, SRS\_BSW\_00407, SRS\_BSW\_00409, SRS\_BSW\_00416, SRS\_BSW\_- 00417, SRS\_BSW\_00419, SRS\_BSW\_00422, SRS\_BSW\_00423, SRS\_BSW\_00424, SRS\_BSW\_00425, SRS\_BSW\_00426, SRS\_BSW\_- 00427, SRS\_BSW\_00428, SRS\_BSW\_00429, SRS\_BSW\_00432, SRS\_BSW\_00433, SRS\_BSW\_00437, SRS\_BSW\_00438, SRS\_BSW\_- 00450, SRS\_BSW\_00451, SRS\_BSW\_00452, SRS\_BSW\_00458, SRS\_BSW\_00461, SRS\_BSW\_00466, SRS\_BSW\_00467, SRS\_BSW\_- 00469, SRS\_BSW\_00470, SRS\_BSW\_00471, SRS\_BSW\_00472, SRS\_BSW\_00478, SRS\_BSW\_00488, SRS\_BSW\_00489, SRS\_BSW\_- 00490, SRS\_BSW\_00491, SRS\_BSW\_00492, SRS\_BSW\_00493, SRS\_Com\_00177, SRS\_Com\_00192, SRS\_Com\_00218, SRS\_Com\_- 02030, SRS\_Com\_02037, SRS\_Com\_02040, SRS\_Com\_02041, SRS\_Com\_02042, SRS\_Com\_02044, SRS\_Com\_02046, SRS\_Com\_- 02058, SRS\_Com\_02067, SRS\_Com\_02077, SRS\_Com\_02078, SRS\_Com\_02079, SRS\_Com\_02080, SRS\_Com\_02082, SRS\_Com\_- 02083, SRS\_Com\_02084, SRS\_Com\_02086, SRS\_Com\_02087, SRS\_Com\_02088, SRS\_Com\_02089, SRS\_Com\_02090, SRS\_Com\_- 02091, SRS\_Com\_02092, SRS\_Com\_02093, SRS\_Com\_02094, SRS\_Com\_02096, SRS\_Com\_02097, SRS\_Com\_02098, SRS\_Com\_- 02107, SRS\_Com\_02108, SRS\_Com\_02109, SRS\_Com\_02110,

**[SWS\_Comtype\_NA]**

<span id="page-26-0"></span>**B Change history of AUTOSAR traceable items**

links in the document.

none

none

none

**TOSAR Release R24-11**

<span id="page-26-2"></span>**B.1.1 Added Specification Items in R24-11**

<span id="page-26-3"></span>**B.1.2 Changed Specification Items in R24-11**

<span id="page-26-4"></span>**B.1.3 Deleted Specification Items in R24-11**

Please note that the lists in this chapter also include traceable items that have been removed from the specification in a later version. These items do not appear as hyper-

<span id="page-26-1"></span>**B.1 Traceable item history of this document according to AU-**

27 of 27 Document ID 50: AUTOSAR\_CP\_SWS\_CommunicationStackTypes