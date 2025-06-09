**Document Title** Specification of Standard Types

**Document Change History**

• Editorial Changes

• Editorial Changes

• Editorial Changes

• Editorial Changes

in [\[SWS\\_Std\\_00028\]](#page-18-0)

[\[SWS\\_Std\\_NA\\_00999\]](#page-26-0)

• Added Safety Transformer Error Codes

• Added Std\_TransformerForwardCode and removed [SWS\_Std\_00027]

• Introduced Not applicable requirement

• Removed use of deprecate "compiler abstraction" from [\[SWS\\_Std\\_00031\]](#page-23-0)

• Added SWS\_Std\_00031 (NULL\_PTR)

communication protection for methods

• Fixed Design issues with E2E

• Added TransformerError and

• Fixed missing Type definitions

TransformerForward

• Editorial Changes

5

1 of 29 Document ID 49: AUTOSAR\_CP\_SWS\_StandardTypes

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 49

• Added chapter Std\_TransformerError

• Changed Document Status from Final to

• Header File Cleanup (no impact on

• Updated OSEK reference (editorial)

• Corrected editorial traceability issues

• Harmonized traceability

• Removed chapter(s) on change

• Harmonized requirements according to

• Concretized the published parameters to

• Update of SWS documents for new

• Editorial changes

• Editorial changes

documentation

SWS\_General

StdVersionType

traceability mechanism

• Removed instanceID from

• Legal disclaimer revised

• Legal disclaimer revised

have the prefix STD\_TYPES

• Add Module ID for Complex Drivers

• Small layout adaptations made

• "Revision Information" added

• "Advice for users" revised

• Document meta information extended

• Editorial changes

published

behavior)

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

Administration

Administration

Administration

Administration

Administration

Administration

5

2 of 29 Document ID 49: AUTOSAR\_CP\_SWS\_StandardTypes

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

Standard\_ReturnType to match the RTE

• A complete overview of definitions and values has been performed to match the

requirements in the SRS General.

4

Administration • Initial Release

3 of 29 Document ID 49: AUTOSAR\_CP\_SWS\_StandardTypes

• Changed definition of

definition.

Administration

2006-11-28-

<sup>01</sup> 2.1.1 AUTOSAR

2006-05-16 2.0 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

4 of 29 Document ID 49: AUTOSAR\_CP\_SWS\_StandardTypes

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-6-0) 7

[2 Acronyms and abbreviations](#page-7-0) 8

[3 Related documentation](#page-8-0) 9

[4 Constraints and assumptions](#page-9-0) 10

[5 Software Architecture](#page-10-0) 11

[6 Requirements Tracing](#page-11-0) 12

[7 Functional specification](#page-12-0) 13

[8 API specification](#page-14-0) 15

[9 Sequence diagrams](#page-24-0) 25

5 of 29 Document ID 49: AUTOSAR\_CP\_SWS\_StandardTypes

[8.1 Type definitions](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [8.1.1 Std\\_ReturnType](#page-14-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [8.1.2 Std\\_VersionInfoType](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . 16 [8.1.3 Std\\_TransformerError](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . 17 [8.1.4 Std\\_TransformerForwardCode](#page-18-1) . . . . . . . . . . . . . . . . . . 19 [8.1.5 Std\\_MessageTypeType](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . 20 [8.1.6 Std\\_MessageResultType](#page-19-1) . . . . . . . . . . . . . . . . . . . . . 20 [8.1.7 Std\\_ExtractProtocolHeaderFieldsType](#page-20-0) . . . . . . . . . . . . . . 21 [8.2 Symbol definitions](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [8.2.1 E\\_OK, E\\_NOT\\_OK](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . . . 22 [8.2.2 STD\\_HIGH, STD\\_LOW](#page-21-2) . . . . . . . . . . . . . . . . . . . . . . 22 [8.2.3 STD\\_ACTIVE, STD\\_IDLE](#page-22-0) . . . . . . . . . . . . . . . . . . . . . 23 [8.2.4 STD\\_ON, STD\\_OFF](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . 23 [8.2.5 NULL\\_PTR](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [8.3 Function definitions](#page-23-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24

[7.1 General issues](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [7.2 Error Classification](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [7.2.1 Development Errors](#page-12-3) . . . . . . . . . . . . . . . . . . . . . . . . 13 [7.2.2 Runtime Errors](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [7.2.3 Production Errors](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . 14 [7.2.4 Extended Production Errors](#page-13-2) . . . . . . . . . . . . . . . . . . . . 14

[3.1 Input documents & related standards and norms](#page-8-1) . . . . . . . . . . . . . 9 [3.2 Related specification](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9

[4.1 Limitations](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.2 Applicability to car domains](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . . 10

[5.1 Dependencies to other modules](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . 11 [5.2 File structure](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [5.2.1 Communication related BSW modules](#page-10-3) . . . . . . . . . . . . . . 11

**Contents**

[10 Configuration specification](#page-25-0) 26

[A Not applicable requirements](#page-26-1) 27

[B History of Requirements](#page-27-0) 28

[lease R22-11](#page-27-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [B.1.1 Added Specification Items in R22-11](#page-27-2) . . . . . . . . . . . . . . . 28 [B.1.2 Changed Specification Items in R22-11](#page-27-3) . . . . . . . . . . . . . 28 [B.1.3 Deleted Specification Items in R22-11](#page-27-4) . . . . . . . . . . . . . . 28

[lease R23-11](#page-27-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [B.2.1 Added Specification Items in R23-11](#page-27-6) . . . . . . . . . . . . . . . 28 [B.2.2 Changed Specification Items in R23-11](#page-27-7) . . . . . . . . . . . . . 28 [B.2.3 Deleted Specification Items in R23-11](#page-27-8) . . . . . . . . . . . . . . 28

[lease R24-11](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [B.3.1 Added Specification Items in R24-11](#page-28-1) . . . . . . . . . . . . . . . 29 [B.3.2 Changed Specification Items in R24-11](#page-28-2) . . . . . . . . . . . . . 29 [B.3.3 Deleted Specification Items in R24-11](#page-28-3) . . . . . . . . . . . . . . 29

[B.1 Requirement History of this Document According to AUTOSAR Re-](#page-27-1)

[B.2 Requirement History of this Document According to AUTOSAR Re-](#page-27-5)

[B.3 Requirement History of this Document According to AUTOSAR Re-](#page-28-0)

6 of 29 Document ID 49: AUTOSAR\_CP\_SWS\_StandardTypes

<span id="page-6-0"></span>**1 Introduction and functional overview**

compiler independent.

changing from supplier A to B.

This document specifies the AUTOSAR standard types header file. It contains all types that are used across several modules of the basic software and that are platform and

It is strongly recommended that those standard types files are unique within the AUTOSAR community to guarantee unique types and to avoid types changes when

7 of 29 Document ID 49: AUTOSAR\_CP\_SWS\_StandardTypes

<span id="page-7-0"></span>**2 Acronyms and abbreviations**

glossary. These must appear in a local glossary.

Acronym: Description:

Abreviation: Description: STD Standard

API Application Programming Interface

Acronyms and abbreviations that have a local scope are not contained in the AUTOSAR

OSEK/VDX Offene Systeme und deren Schnittstellen fuer die Elektronik

8 of 29 Document ID 49: AUTOSAR\_CP\_SWS\_StandardTypes

im Kraftfahrzeug

<span id="page-8-0"></span>**3 Related documentation**

AUTOSAR\_CP\_RS\_BSWGeneral

AUTOSAR\_CP\_RS\_SPALGeneral

<span id="page-8-4"></span>[2] General Requirements on SPAL

<span id="page-8-5"></span>[3] Specification of RTE Software AUTOSAR\_CP\_SWS\_RTE

<span id="page-8-2"></span>**3.2 Related specification**

<span id="page-8-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-8-6"></span>[4] Requirements on Basic Software Module Description Template AUTOSAR\_CP\_RS\_BSWModuleDescriptionTemplate

tions – Part 3: OSEK/VDX Operating System (OS)

<span id="page-8-8"></span>[6] General Specification of Basic Software Modules

AUTOSAR\_CP\_SWS\_BSWGeneral

General], which is also valid for Standard Types.

quired specification for Standard Types.

Further specification:

System] [ISO/IEC 9899:1990]

<span id="page-8-7"></span>[5] ISO 17356-3: Road vehicles – Open interface for embedded automotive applica-

AUTOSAR provides a General Specification on Basic Software modules [\[1,](#page-8-3) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

[\[2,](#page-8-4) SRS SPALGeneral] [\[3,](#page-8-5) SWS RTE] [\[4,](#page-8-6) RS BSW General] [\[5,](#page-8-7) OSEK/VDX Operating

9 of 29 Document ID 49: AUTOSAR\_CP\_SWS\_StandardTypes

<span id="page-8-3"></span>[1] General Requirements on Basic Software Modules

<span id="page-9-0"></span>**4 Constraints and assumptions**

<span id="page-9-2"></span>**4.2 Applicability to car domains**

from this file instead.

Many symbols defined in this specification (like OK, NOT\_OK, ON, OFF) are already defined and used within legacy software. These conflicts ('redefinition of existing sym-

1. AUTOSAR has to maintain network compatibility with legacy ECUs, but no software architecture compatibility with legacy software Many types are defined and used exactly in the same way that legacy software does. Legacy software can keep on using the symbols, only the definitions have to be removed and taken

10 of 29 Document ID 49: AUTOSAR\_CP\_SWS\_StandardTypes

bol') are expected, but neglected, because of the following reasons:

<span id="page-9-1"></span>**4.1 Limitations**

No limitations.

<span id="page-10-0"></span>**5 Software Architecture**

<span id="page-10-2"></span>**5.2 File structure**

c

<span id="page-10-1"></span>**5.1 Dependencies to other modules**

<span id="page-10-3"></span>**5.2.1 Communication related BSW modules**

The include structures differ between BSW modules which are part of the COM-stack and other modules. BSW modules which is considered part of the COM stack shall

• Communication related basic software modules shall include ComStackTypes.h

11 of 29 Document ID 49: AUTOSAR\_CP\_SWS\_StandardTypes

include the ComStackTypes.h other modules shall include StandardTypes.h

**[SWS\_Std\_00030]** dThe include file structure shall be as follows:

• ComStackTypes.h shall include StandardTypes.h

[\[SWS\\_Std\\_00015\]](#page-15-1) [\[SWS\\_Std\\_91003\]](#page-20-1)

[\[SWS\\_Std\\_91001\]](#page-19-3) [\[SWS\\_Std\\_91002\]](#page-19-4)

[\[SWS\\_Std\\_00007\]](#page-21-3) [\[SWS\\_Std\\_00010\]](#page-22-2)

[\[SWS\\_Std\\_00005\]](#page-14-3) [\[SWS\\_Std\\_00006\]](#page-21-4)

[\[SWS\\_Std\\_00028\]](#page-18-0) [\[SWS\\_Std\\_00029\]](#page-18-2)

[\[SWS\\_Std\\_00021\]](#page-16-1) [\[SWS\\_Std\\_00022\]](#page-16-2) [\[SWS\\_Std\\_00024\]](#page-17-0) [\[SWS\\_Std\\_00025\]](#page-17-1)

[\[SWS\\_Std\\_00022\]](#page-16-2) [\[SWS\\_Std\\_00023\]](#page-17-2)

[\[SWS\\_Std\\_00004\]](#page-12-4)

[\[SWS\\_Std\\_00013\]](#page-22-3)

[\[SWS\\_Std\\_00011\]](#page-14-4)

[\[SWS\\_Std\\_00011\]](#page-14-4)

[\[SWS\\_Std\\_00031\]](#page-23-0)

[\[SWS\\_Std\\_00023\]](#page-17-2)

[\[SWS\\_Std\\_00024\]](#page-17-0)

[\[SWS\\_Std\\_00026\]](#page-17-3)

**Table 6.1: Requirements Tracing**

12 of 29 Document ID 49: AUTOSAR\_CP\_SWS\_StandardTypes

<span id="page-11-0"></span>**6 Requirements Tracing**

**Requirement Description Satisfied by**

pre-processor check of the versions of all imported include files

provide a microcontroller abstraction layer which provides a standardized interface to higher software layers

constants shall be placed and organized in a standard type header

standard return type shall be defined

<span id="page-11-11"></span>**[SRS\_BSW\_00305]** Data types naming convention [\[SWS\\_Std\\_00017\]](#page-19-2) [\[SWS\\_Std\\_00019\]](#page-20-2)

<span id="page-11-4"></span>**[SRS\_BSW\_00004]** All Basic SW Modules shall perform a

<span id="page-11-1"></span>**[SRS\_BSW\_00161]** The AUTOSAR Basic Software shall

<span id="page-11-12"></span>**[SRS\_BSW\_00348]** All AUTOSAR standard types and

file

<span id="page-11-2"></span>**[SRS\_BSW\_00357]** For success/failure of an API call a

<span id="page-11-3"></span>**[SRS\_BSW\_00441]** Naming convention for type, macro and function

<span id="page-11-13"></span>**[SRS\_BSW\_00480]** Null pointer errors shall follow a naming rule

<span id="page-11-10"></span>**[SRS\_Xfrm\_00002]** A transformer shall provide fixed interfaces

<span id="page-11-5"></span>**[SRS\_Xfrm\_00004]** A transformer shall support error handling

<span id="page-11-6"></span>**[SRS\_Xfrm\_00008]** A transformer shall specify its output format

<span id="page-11-8"></span>**[SRS\_Xfrm\_00010]** Each transformer class shall provide

a fixed set of abstract errors

specific transformer class

<span id="page-11-7"></span>**[SRS\_Xfrm\_00009]** A fixed set of transformer classes shall exist

<span id="page-11-9"></span>**[SRS\_Xfrm\_00011]** A transformer shall belong to a

The following tables reference the requirements specified in SRS BSW General [\[1\]](#page-8-3) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific requirement this means that this requirement is not fulfilled by this document.

<span id="page-12-0"></span>**7 Functional specification**

*Upstream requirements:* [SRS\\_BSW\\_00161](#page-11-1)

extension invalidates the AUTOSAR conformity.c

dIt is not allowed to add any project or supplier specific extension to this file. Any

**[SWS\_Std\_00014]** dThe standard types header file shall be protected against multiple

The section "Error Handling" of the document "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, the following section specifies particular errors arranged in

13 of 29 Document ID 49: AUTOSAR\_CP\_SWS\_StandardTypes

<span id="page-12-1"></span>**7.1 General issues**

<span id="page-12-4"></span>**[SWS\_Std\_00004]**

<sup>1</sup> #ifndef STD\_TYPES\_H

<sup>3</sup> #define STD\_TYPES\_H

<sup>9</sup> \* Contents of file

BSW modules.

<sup>15</sup> #endif /\* STD\_TYPES\_H \*/

<span id="page-12-2"></span>**7.2 Error Classification**

the respective subsections below.

There are no development errors.

<span id="page-12-3"></span>**7.2.1 Development Errors**

inclusion:

2

c

<span id="page-13-0"></span>**7.2.2 Runtime Errors**

There are no runtime errors.

<span id="page-13-1"></span>**7.2.3 Production Errors**

There are no production errors.

<span id="page-13-2"></span>**7.2.4 Extended Production Errors**

There are no extended production errors.

14 of 29 Document ID 49: AUTOSAR\_CP\_SWS\_StandardTypes

<span id="page-14-0"></span>**8 API specification**

*Upstream requirements:* [SRS\\_BSW\\_00357](#page-11-2)

*Name* Std\_ReturnType

*Available via* Std\_Types.h

<span id="page-14-4"></span>**[SWS\_Std\_00011]**

in SRS\_BSW\_00441

specific bits.

*Kind* Type *Derived from* uint8

<span id="page-14-3"></span>**[SWS\_Std\_00005] Definition of datatype Std\_ReturnType**

modules. It shall be defined as follows:

typedef uint8 Std\_ReturnType;

*Upstream requirements:* [SRS\\_BSW\\_00357,](#page-11-2) [SRS\\_BSW\\_00441](#page-11-3)

8 are reserved and defined by the RTE specification.

<span id="page-14-5"></span>E\_OK 0 see 8.2.1, SWS\_Std\_00006 E\_NOT\_OK 1 see 8.2.1, SWS\_Std\_00006

*Description* This type can be used as standard API return type which is shared between the RTE and the BSW

dThe Std\_ReturnType shall normally be used with value E\_OK or E\_NOT\_OK. If those return values are not sufficient user specific values can be defined by using the 6 least

For the naming of the user defined values the module prefix shall be used as requested

Layout of the Std\_ReturnType shall be as stated in the RTE specification. Bit 7 and Bit

15 of 29 Document ID 49: AUTOSAR\_CP\_SWS\_StandardTypes

0x02-0x3F 2 Available to user specific errors

<span id="page-14-1"></span>**8.1 Type definitions**

<span id="page-14-2"></span>**8.1.1 Std\_ReturnType**

d

c

c

*Range*

**Figure 8.1: Layout of Std\_Return\_Type**

<span id="page-15-1"></span>**[SWS\_Std\_00015] Definition of datatype Std\_VersionInfoType**

*Type* uint16 *Comment* –

*Type* uint16 *Comment* –

*Type* uint8 *Comment* –

*Type* uint8 *Comment* –

*Type* uint8

*Description* This type shall be used to request the version of a BSW module using the <Module name>\_Get

16 of 29 Document ID 49: AUTOSAR\_CP\_SWS\_StandardTypes

*Comment* –

VersionInfo() function.

<span id="page-15-0"></span>**8.1.2 Std\_VersionInfoType**

d

c

*Elements*

*Upstream requirements:* [SRS\\_BSW\\_00004](#page-11-4)

vendorID

moduleID

sw\_major\_version

sw\_minor\_version

sw\_patch\_version

*Name* Std\_VersionInfoType

*Kind* Structure

*Available via* Std\_Types.h

<span id="page-16-3"></span>transformer class in ASWS\_ TransformerGeneral.

<span id="page-16-0"></span>**8.1.3 Std\_TransformerError**

d

c

d

c

curred.

eral].

*Elements*

transformer class to which the error belongs.

*Upstream requirements:* [SRS\\_Xfrm\\_00004](#page-11-5)

errorCode

transformerClass

*Comment* –

*Upstream requirements:* [SRS\\_Xfrm\\_00004,](#page-11-5) [SRS\\_Xfrm\\_00008](#page-11-6)

*Name* Std\_TransformerErrorCode

*Description* The type of the Std\_TransformerError.

*Kind* Type *Derived from* uint8

*Available via* Std\_Types.h

*Name* Std\_TransformerError

*Kind* Structure

*Available via* Std\_Types.h

The data type Std\_TransformerError shall be defined as follows:

<span id="page-16-1"></span>**[SWS\_Std\_00021] Definition of datatype Std\_TransformerError**

*Type* [Std\\_TransformerErrorCode](#page-16-3)

*Type* [Std\\_TransformerClass](#page-17-4)

<span id="page-16-2"></span>**[SWS\_Std\_00022] Definition of datatype Std\_TransformerErrorCode**

*Comment* The specific meaning of the values of Std\_TransformerErrorCode is to

represents the transformer error.

*Description* Std\_TransformerError represents a transformer error in the context of a certain transformer chain.

The values are specified for each transformer class in [26, ASWS Transformer Gen-

*Range* - – The values are specified for each

The Std\_TransformerClass represents the transformer class in which the error oc-

17 of 29 Document ID 49: AUTOSAR\_CP\_SWS\_StandardTypes

be seen for the specific transformer chain for which the data type

The data type Std\_TransformerError is a struct which contains the error code and the

<span id="page-17-4"></span>0x00 Transformer of a unspecified

0x01 Transformer of a serializer class.

0x02 Transformer of a safety class.

0x03 Transformer of a security class.

0xFF Transformer of a custom class not

transformer class.

standardized by AUTOSAR.

<span id="page-17-2"></span>**[SWS\_Std\_00023]**

d

c

c

*Range*

*Upstream requirements:* [SRS\\_Xfrm\\_00009,](#page-11-7) [SRS\\_Xfrm\\_00008](#page-11-6)

where each element represents a transformer class:

*Name* Std\_TransformerClass

*Kind* Type *Derived from* uint8

*Available via* Std\_Types.h

transformer error occured.c

<span id="page-17-1"></span>**[SWS\_Std\_00025]**

<span id="page-17-3"></span>**[SWS\_Std\_00026]**

*Upstream requirements:* [SRS\\_Xfrm\\_00004,](#page-11-5) [SRS\\_Xfrm\\_00010](#page-11-8)

STD\_TRANSFORMER\_ UNSPECIFIED

STD\_TRANSFORMER\_

STD\_TRANSFORMER\_

STD\_TRANSFORMER\_

STD\_TRANSFORMER\_

SERIALIZER

SAFETY

SECURITY

CUSTOM

*Upstream requirements:* [SRS\\_Xfrm\\_00004](#page-11-5)

*Upstream requirements:* [SRS\\_Xfrm\\_00011](#page-11-9)

type Std\_TransformerClass shall be:

dThe underlying data type of the type Std\_TransformerClass shall be uint8.c

<span id="page-17-0"></span>**[SWS\_Std\_00024] Definition of datatype Std\_TransformerClass**

The type Std\_TransformerClass shall be an enumeration with the following elements

*Description* Std\_TransformerClass is an enumeration where each element represents a transformer class.

dThe transformer class STD\_TRANSFORMER\_UNSPECIFIED shall be used if no

dThe mapping from transformerClass of TransformationTechnology to value of data

18 of 29 Document ID 49: AUTOSAR\_CP\_SWS\_StandardTypes

• transformerClass serializer - STD\_TRANSFORMER\_SERIALIZER

• transformerClass safety - STD\_TRANSFORMER\_SAFETY

• transformerClass security - STD\_TRANSFORMER\_SECURITY

• transformerClass custom - STD\_TRANSFORMER\_CUSTOM

number.

<span id="page-18-1"></span>**8.1.4 Std\_TransformerForwardCode**

*Status:* DRAFT

*Status:* DRAFT

*Kind* Type *Derived from* uint8

*Description* –

*Available via* Std\_Types.h

*Upstream requirements:* [SRS\\_Xfrm\\_00002](#page-11-10)

*Name* Std\_TransformerForwardCode (draft)

**Tags:** atp.Status=draft

*Upstream requirements:* [SRS\\_Xfrm\\_00002](#page-11-10)

former status.

d

c

d

c

*Range*

in the context of a certain transformer chain (see [\[6\]](#page-8-8)).

<span id="page-18-0"></span>**[SWS\_Std\_00028] Safety Transformer Error Codes**

Error Name Error Code Description

E\_OK 0x00 No specific error to be injected E\_SAFETY\_INVALID\_REP 0x01 Repeat the last used sequence

E\_SAFETY\_INVALID\_CRC 0x03 Generate a deliberately wrong CRC. E\_SAFETY\_INVALID\_SEQ 0x02 Use a wrong sequence number.

The underlying data type of the type Std\_TransformerForwardCode shall be uint8:

E\_OK 0x00 – E\_SAFETY\_INVALID\_REP 0x01 – E\_SAFETY\_INVALID\_SEQ 0x02 –

E\_SAFETY\_INVALID\_CRC 0x03 –

19 of 29 Document ID 49: AUTOSAR\_CP\_SWS\_StandardTypes

<span id="page-18-2"></span>**[SWS\_Std\_00029] Definition of datatype Std\_TransformerForwardCode**

The data type Std\_TransformerForwardCode represents a forwarded transformer code

The specific meaning of the values of Std\_TransformerForwardCode is always to be seen for the specific transformer chain for which the data type represents the trans-

<span id="page-19-5"></span>0x00 Message type for a request

0x01 Message type for a response

<span id="page-19-6"></span>0x01 Messageresult for an ERROR

response

0x02-0x3F 0x02 reserverd for future message type

*Description* This type is used to encode the different type of messages. - Currently this encoding is limited to the distinction between requests and responses in C/S communication.

dThe Std\_MessageTypeType shall be used ot encode the different types of messages exchanged in AUTOSAR. - Currently this encoding is limited to the distinction between

Note: In future AUTOSAR release, the literals for this type may be extended with addi-

*Range* 0x00 STD\_MESSAGERESULT\_OK

5

20 of 29 Document ID 49: AUTOSAR\_CP\_SWS\_StandardTypes

<span id="page-19-4"></span>**[SWS\_Std\_91002] Definition of datatype Std\_MessageResultType**

message

message

<span id="page-19-0"></span>**8.1.5 Std\_MessageTypeType**

d

c

d

*Range*

*Upstream requirements:* [SRS\\_BSW\\_00305](#page-11-11)

STD\_MESSAGETYPE\_

STD\_MESSAGETYPE\_

REQUEST

RESPONSE

*Upstream requirements:* [SRS\\_BSW\\_00305](#page-11-11)

requests and responses in C/S communication.c

*Name* Std\_MessageTypeType

*Kind* Type *Derived from* uint8

*Available via* Std\_Types.h

<span id="page-19-2"></span>**[SWS\_Std\_00017]**

tional message types.

*Kind* Type *Derived from* uint8

<span id="page-19-1"></span>**8.1.6 Std\_MessageResultType**

*Upstream requirements:* [SRS\\_BSW\\_00305](#page-11-11)

STD\_MESSAGERESULT\_

STD\_MESSAGERESULT\_

*Name* Std\_MessageResultType

OK

ERROR

<span id="page-19-3"></span>**[SWS\_Std\_91001] Definition of datatype Std\_MessageTypeType**

results

4

dThe Std\_MessageResultType shall be used ot encode the different types of results for response messages. - Currently this encoding is limited to the distinction between

Note: In future AUTOSAR release, the literals for this type may be extended with addi-

<span id="page-20-1"></span>**[SWS\_Std\_91003] Definition of datatype Std\_ExtractProtocolHeaderFieldsType**

buffer Buffer allocated by the RTE, where the transformed data has to be stored by the transformer

messageType Canonical representation of the message type (extracted from the transformers protocol header).

messageResult Canonical representation of the message result type (extracted from the transformers protocol header).

the type of the message result of a transformer. - At the time being, this is limited to the types used for C/S communication (i.e., REQUEST and RESPONSE and OK and ERROR).

*Syntax* [Std\\_ReturnType](#page-14-5) (\*Std\_ExtractProtocolHeaderFieldsType) (

[Std\\_MessageTypeType\\*](#page-19-5) messageType, [Std\\_MessageResultType\\*](#page-19-6) messageResult

bufferLength Length of the buffer

*Description* Type for the function pointer to extract the relevant protocol header fields of the message and

21 of 29 Document ID 49: AUTOSAR\_CP\_SWS\_StandardTypes

const uint8\* buffer, uint32 bufferLength,

*Description* This type is used to encode different types of results for response messages. - Currently this encoding is limited to the distinction between OK and ERROR responses.

*Available via* Std\_Types.h

OK and ERROR responses.c

*Upstream requirements:* [SRS\\_BSW\\_00305](#page-11-11)

<span id="page-20-0"></span>**8.1.7 Std\_ExtractProtocolHeaderFieldsType**

*Name* Std\_ExtractProtocolHeaderFieldsType

)

*Return value* [Std\\_ReturnType](#page-14-5) –

*Upstream requirements:* [SRS\\_BSW\\_00004](#page-11-4)

*Kind* Function Pointer

<span id="page-20-2"></span>**[SWS\_Std\_00019]**

tional result types.

c

d

c

*Parameters (in)*

*Parameters (out)*

*Parameters (inout)* None

*Available via* Std\_Types.h

0x02-0x3F 0x02 reserverd for future message

<span id="page-21-0"></span>**8.2 Symbol definitions**

*Upstream requirements:* [SRS\\_BSW\\_00357](#page-11-2)

*Name* E\_OK, E\_NOT\_OK *Kind* Enumeration

<span id="page-21-4"></span>**[SWS\_Std\_00006] Definition of datatype E\_OK, E\_NOT\_OK**

E\_NOT\_OK 0x01u –

typedef unsigned char StatusType; /\* OSEK compliance \*/

<span id="page-21-3"></span>**[SWS\_Std\_00007] Definition of datatype STD\_HIGH, STD\_LOW**

STD\_HIGH 0x01u –

#define STD\_HIGH 0x01u /\* Physical state 5V or 3.3V \*/ #define STD\_LOW 0x00u /\* Physical state 0V \*/

22 of 29 Document ID 49: AUTOSAR\_CP\_SWS\_StandardTypes

*Description* The symbols STD\_HIGH and STD\_LOW shall be defined as follows:

*Range* STD\_LOW 0x00u –

*Description* Because E\_OK is already defined within OSEK, the symbol E\_OK has to be shared. To avoid

name clashes and redefinition problems, the symbols have to be defined in the following way

*Range* E\_OK 0x00u –

#define E\_OK 0x00u

#define E\_NOT\_OK 0x01u

#endif

*Available via* Std\_Types.h

<span id="page-21-2"></span>**8.2.2 STD\_HIGH, STD\_LOW**

*Upstream requirements:* [SRS\\_BSW\\_00348](#page-11-12)

*Name* STD\_HIGH, STD\_LOW

*Kind* Enumeration

*Available via* Std\_Types.h

(approved within implementation): #ifndef STATUSTYPEDEFINED #define STATUSTYPEDEFINED

<span id="page-21-1"></span>**8.2.1 E\_OK, E\_NOT\_OK**

d

c

d

c

<span id="page-22-0"></span>**8.2.3 STD\_ACTIVE, STD\_IDLE**

d

c

d

c

*Upstream requirements:* [SRS\\_BSW\\_00348](#page-11-12)

*Name* STD\_ACTIVE, STD\_IDLE

*Kind* Enumeration

*Available via* Std\_Types.h

<span id="page-22-1"></span>**8.2.4 STD\_ON, STD\_OFF**

*Upstream requirements:* [SRS\\_BSW\\_00348](#page-11-12)

*Name* STD\_ON, STD\_OFF *Kind* Enumeration

*Available via* Std\_Types.h

<span id="page-22-3"></span>**[SWS\_Std\_00013] Definition of datatype STD\_ACTIVE, STD\_IDLE**

STD\_ACTIVE 0x01u –

#define STD\_ACTIVE 0x01u /\* Logical state active \*/ #define STD\_IDLE 0x00u /\* Logical state idle \*/

*Description* The symbols STD\_ACTIVE and STD\_IDLE shall be defined as follows:

<span id="page-22-2"></span>**[SWS\_Std\_00010] Definition of datatype STD\_ON, STD\_OFF**

*Description* The symbols STD\_ON and STD\_OFF shall be defined as follows:

STD\_ON 0x01u –

23 of 29 Document ID 49: AUTOSAR\_CP\_SWS\_StandardTypes

*Range* STD\_OFF 0x00u –

#define STD\_ON 0x01u #define STD\_OFF 0x00u

*Range* STD\_IDLE 0x00u –

<sup>1</sup> ((void \*)0)

<span id="page-23-1"></span>**8.2.5 NULL\_PTR**

<span id="page-23-0"></span>**[SWS\_Std\_00031]**

d

c

*Upstream requirements:* [SRS\\_BSW\\_00480](#page-11-13)

*Description* The implementation shall provide the NULL\_PTR define with a void pointer to zero

24 of 29 Document ID 49: AUTOSAR\_CP\_SWS\_StandardTypes

definition.

*Define* NULL\_PTR *Range* void pointer

<span id="page-23-2"></span>**8.3 Function definitions**

Not applicable.

<span id="page-24-0"></span>**9 Sequence diagrams**

25 of 29 Document ID 49: AUTOSAR\_CP\_SWS\_StandardTypes

Not applicable.

<span id="page-25-0"></span>**10 Configuration specification**

26 of 29 Document ID 49: AUTOSAR\_CP\_SWS\_StandardTypes

Not applicable.

<span id="page-26-1"></span>**A Not applicable requirements**

*Upstream requirements:* SRS\_BSW\_00101, SRS\_BSW\_00159, SRS\_BSW\_00167, SRS\_BSW\_-

SRS\_BSW\_00458, SRS\_BSW\_00466

27 of 29 Document ID 49: AUTOSAR\_CP\_SWS\_StandardTypes

dThese requirements are not applicable to this specification.c

00168, SRS\_BSW\_00170, SRS\_BSW\_00171, SRS\_BSW\_00323, SRS\_BSW\_00336, SRS\_BSW\_00337, SRS\_BSW\_00339, SRS\_BSW\_- 00344, SRS\_BSW\_00345, SRS\_BSW\_00369, SRS\_BSW\_00375, SRS\_BSW\_00380, SRS\_BSW\_00383, SRS\_BSW\_00385, SRS\_BSW\_- 00386, SRS\_BSW\_00388, SRS\_BSW\_00389, SRS\_BSW\_00390, SRS\_BSW\_00392, SRS\_BSW\_00393, SRS\_BSW\_00394, SRS\_BSW\_- 00395, SRS\_BSW\_00396, SRS\_BSW\_00397, SRS\_BSW\_00398, SRS\_BSW\_00399, SRS\_BSW\_00400, SRS\_BSW\_00404, SRS\_BSW\_- 00405, SRS\_BSW\_00406, SRS\_BSW\_00407, SRS\_BSW\_00409, SRS\_BSW\_00416, SRS\_BSW\_00417, SRS\_BSW\_00419, SRS\_BSW\_- 00422, SRS\_BSW\_00423, SRS\_BSW\_00424, SRS\_BSW\_00425, SRS\_BSW\_00426, SRS\_BSW\_00427, SRS\_BSW\_00428, SRS\_BSW\_- 00429, SRS\_BSW\_00432, SRS\_BSW\_00433, SRS\_BSW\_00452,

<span id="page-26-0"></span>**[SWS\_Std\_NA\_00999]**

<span id="page-27-0"></span>**B History of Requirements**

**AUTOSAR Release R22-11**

<span id="page-27-2"></span>**B.1.1 Added Specification Items in R22-11**

<span id="page-27-3"></span>**B.1.2 Changed Specification Items in R22-11**

<span id="page-27-4"></span>**B.1.3 Deleted Specification Items in R22-11**

**AUTOSAR Release R23-11**

<span id="page-27-6"></span>**B.2.1 Added Specification Items in R23-11**

<span id="page-27-7"></span>**B.2.2 Changed Specification Items in R23-11**

<span id="page-27-8"></span>**B.2.3 Deleted Specification Items in R23-11**

[SWS\_Std\_00027] [SWS\_Std\_00999]

as hyperlinks in the document.

[\[SWS\\_Std\\_NA\\_00999\]](#page-26-0)

[\[SWS\\_Std\\_91003\]](#page-20-1)

none

none

[\[SWS\\_Std\\_00028\]](#page-18-0)

Please note that the lists in this chapter also include requirements that have been removed from the specification in a later version. These requirements do not appear

<span id="page-27-1"></span>**B.1 Requirement History of this Document According to**

[\[SWS\\_Std\\_00005\]](#page-14-3) [\[SWS\\_Std\\_00006\]](#page-21-4) [\[SWS\\_Std\\_00007\]](#page-21-3) [\[SWS\\_Std\\_00010\]](#page-22-2) [\[SWS\\_-](#page-22-3) [Std\\_00013\]](#page-22-3) [\[SWS\\_Std\\_00015\]](#page-15-1) [\[SWS\\_Std\\_00021\]](#page-16-1) [\[SWS\\_Std\\_00022\]](#page-16-2) [\[SWS\\_Std\\_-](#page-17-0) [00024\]](#page-17-0) [\[SWS\\_Std\\_00029\]](#page-18-2) [\[SWS\\_Std\\_00031\]](#page-23-0) [\[SWS\\_Std\\_91001\]](#page-19-3) [\[SWS\\_Std\\_91002\]](#page-19-4)

<span id="page-27-5"></span>**B.2 Requirement History of this Document According to**

28 of 29 Document ID 49: AUTOSAR\_CP\_SWS\_StandardTypes

<span id="page-28-0"></span>**B.3 Requirement History of this Document According to**

29 of 29 Document ID 49: AUTOSAR\_CP\_SWS\_StandardTypes

**AUTOSAR Release R24-11**

<span id="page-28-1"></span>**B.3.1 Added Specification Items in R24-11**

<span id="page-28-2"></span>**B.3.2 Changed Specification Items in R24-11**

<span id="page-28-3"></span>**B.3.3 Deleted Specification Items in R24-11**

none

none

none