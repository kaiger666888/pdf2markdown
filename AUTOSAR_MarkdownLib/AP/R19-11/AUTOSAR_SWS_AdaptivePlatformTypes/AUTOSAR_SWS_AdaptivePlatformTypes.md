**Document Title** Specification of Platform Types

**Document Change History**

— AUTOSAR CONFIDENTIAL —

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

2019-11-28 R19-11

2019-03-29 19-03

2018-10-31 18-10

2018-03-29 18-03

2017-10-27 17-10

1 of 25

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 875

for Adaptive Platform

• No content changes

Final to published

editorial changes;

• Editorial changes

• Initial release

• Rework to

• Changed Document Status from

• minor corrections / clarifications /

CppImplementationDataTypes

Document ID 875: AUTOSAR\_SWS\_AdaptivePlatformTypes

Platform

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 875: AUTOSAR\_SWS\_AdaptivePlatformTypes

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

2 of 25

writing from the publisher.

Platform

[1 Introduction and functional overview](#page-4-0) 5

[2 Acronyms and Abbreviations](#page-5-0) 6

[3 Related documentation](#page-6-0) 7

[4 Constraints and assumptions](#page-7-0) 8

[5 Dependencies to other modules](#page-8-0) 9

[6 Requirements Tracing](#page-9-0) 10

[7 Primitive ImplementationDataTypes and their mapping to C++ datatypes](#page-10-0) 11

[A Mentioned Class Tables](#page-15-0) 16

[B History of Specification Items](#page-19-0) 20

[to AUTOSAR Release 17-10](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . 20 [B.1.1 Added Traceables in 17-10](#page-19-2) . . . . . . . . . . . . . . . . . . . 20 [B.1.2 Changed Traceables in 17-10](#page-21-0) . . . . . . . . . . . . . . . . . . 22 [B.1.3 Deleted Traceables in 17-10](#page-21-1) . . . . . . . . . . . . . . . . . . 22

[to AUTOSAR Release 18-03](#page-21-2) . . . . . . . . . . . . . . . . . . . . . . . . 22 [B.2.1 Added Traceables in 18-03](#page-21-3) . . . . . . . . . . . . . . . . . . . 22 [B.2.2 Changed Traceables in 18-03](#page-21-4) . . . . . . . . . . . . . . . . . . 22 [B.2.3 Deleted Traceables in 18-03](#page-21-5) . . . . . . . . . . . . . . . . . . 22

Document ID 875: AUTOSAR\_SWS\_AdaptivePlatformTypes

[B.1 Constraint and Specification Item History of this document according](#page-19-1)

[B.2 Constraint and Specification Item History of this document according](#page-21-2)

— AUTOSAR CONFIDENTIAL —

[7.1 Bool](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [7.2 Signed Integer](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [7.2.1 int8\\_t](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [7.2.2 int16\\_t](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [7.2.3 int32\\_t](#page-11-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [7.2.4 int64\\_t](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [7.3 Unsigned Integer](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [7.3.1 uint8\\_t](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [7.3.2 uint16\\_t](#page-12-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [7.3.3 uint32\\_t](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [7.3.4 uint64\\_t](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [7.4 Floating point types](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.4.1 float](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.4.2 double](#page-14-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15

[3.1 Input documents & related standards and norms](#page-6-1) . . . . . . . . . . . . 7 [3.2 Related specification](#page-6-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7

[4.1 Limitations](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [4.2 Applicability to car domains](#page-7-2) . . . . . . . . . . . . . . . . . . . . . . . . 8

**Table of Contents**

3 of 25

Platform

[B.3 Constraint and Specification Item History of this document according](#page-22-0)

[B.4 Constraint and Specification Item History of this document according](#page-23-0)

[B.5 Constraint and Specification Item History of this document according](#page-24-2)

— AUTOSAR CONFIDENTIAL —

Document ID 875: AUTOSAR\_SWS\_AdaptivePlatformTypes

4 of 25

[to AUTOSAR Release 18-10](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . 23 [B.3.1 Added Traceables in 18-10](#page-22-1) . . . . . . . . . . . . . . . . . . . 23 [B.3.2 Changed Traceables in 18-10](#page-22-2) . . . . . . . . . . . . . . . . . . 23 [B.3.3 Deleted Traceables in 18-10](#page-22-3) . . . . . . . . . . . . . . . . . . 23

[to AUTOSAR Release 19-03](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . 24 [B.4.1 Added Traceables in 19-03](#page-23-1) . . . . . . . . . . . . . . . . . . . 24 [B.4.2 Changed Traceables in 19-03](#page-24-0) . . . . . . . . . . . . . . . . . . 25 [B.4.3 Deleted Traceables in 19-03](#page-24-1) . . . . . . . . . . . . . . . . . . 25

[to AUTOSAR Release 19-11](#page-24-2) . . . . . . . . . . . . . . . . . . . . . . . . 25 [B.5.1 Added Traceables in 19-11](#page-24-3) . . . . . . . . . . . . . . . . . . . 25 [B.5.2 Changed Traceables in 19-11](#page-24-4) . . . . . . . . . . . . . . . . . . 25 [B.5.3 Deleted Traceables in 19-11](#page-24-5) . . . . . . . . . . . . . . . . . . 25

Platform

<span id="page-4-0"></span>**1 Introduction and functional overview**

TPS\_ManifestSpecification [\[1\]](#page-6-3).

cation.

5 of 25

This document defines primitive [CppImplementationDataType](#page-15-1)s that can be used in [ServiceInterface](#page-18-0) descriptions provided in ARXML as defined in

The definition of common used [CppImplementationDataType](#page-15-1)s increases the portability of applications and prevents from re-defining the same types for each appli-

— AUTOSAR CONFIDENTIAL —

Document ID 875: AUTOSAR\_SWS\_AdaptivePlatformTypes

Platform

<span id="page-5-0"></span>**2 Acronyms and Abbreviations**

are not included in the [\[2,](#page-6-4) AUTOSAR glossary].

2's complement method of signed number representation.

**Terms: Description:**

6 of 25

The glossary below includes acronyms and abbreviations used in this document that

— AUTOSAR CONFIDENTIAL —

Document ID 875: AUTOSAR\_SWS\_AdaptivePlatformTypes

Platform

<span id="page-6-0"></span>**3 Related documentation**

AUTOSAR\_TPS\_ManifestSpecification

<span id="page-6-5"></span>[3] Specification of Communication Management

AUTOSAR\_SWS\_CommunicationManagement

<span id="page-6-6"></span>[4] General Requirements specific to Adaptive Platform

<span id="page-6-9"></span>[7] Specification of Core Types for Adaptive Platform

tion of primitive datatypes that are presented in this document.

<span id="page-6-3"></span>[1] Specification of Manifest

AUTOSAR\_TR\_Glossary

AUTOSAR\_RS\_General

AUTOSAR\_RS\_CPP14Guidelines

AUTOSAR\_SWS\_CoreTypes

<span id="page-6-2"></span>**3.2 Related specification**

rules for model artifacts.

7 of 25

<http://www.iso.org>

<span id="page-6-4"></span>[2] Glossary

tems

<span id="page-6-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-6-7"></span>[5] ISO/IEC 14882:2011, Information technology – Programming languages – C++

<span id="page-6-8"></span>[6] Guidelines for the use of the C++14 language in critical and safety-related sys-

The TPS Manifest specification [\[1\]](#page-6-3) defines the meta-model that is used for the descrip-

The specification SWS CommunicationManagement [\[3\]](#page-6-5) defines the language binding

— AUTOSAR CONFIDENTIAL —

Document ID 875: AUTOSAR\_SWS\_AdaptivePlatformTypes

Platform

<span id="page-7-0"></span>**4 Constraints and assumptions**

<span id="page-7-2"></span>**4.2 Applicability to car domains**

<span id="page-7-1"></span>**4.1 Limitations**

No limitations known.

8 of 25

— AUTOSAR CONFIDENTIAL —

Document ID 875: AUTOSAR\_SWS\_AdaptivePlatformTypes

No restrictions to applicability.

Platform

<span id="page-8-0"></span>**5 Dependencies to other modules**

cationManagement [\[3\]](#page-6-5).

9 of 25

This document is dependent on the language binding rules defined in SWS Communi-

— AUTOSAR CONFIDENTIAL —

Document ID 875: AUTOSAR\_SWS\_AdaptivePlatformTypes

Platform

[\[SWS\\_APT\\_00001\]](#page-11-4) [\[SWS\\_APT\\_00004\]](#page-11-5) [\[SWS\\_APT\\_00007\]](#page-11-6) [\[SWS\\_APT\\_00010\]](#page-12-4) [\[SWS\\_APT\\_00022\]](#page-12-5) [\[SWS\\_APT\\_00025\]](#page-12-6) [\[SWS\\_APT\\_00028\]](#page-13-2) [\[SWS\\_APT\\_00031\]](#page-13-3) [\[SWS\\_APT\\_00043\]](#page-14-3)

[\[SWS\\_APT\\_00046\]](#page-14-4) [\[SWS\\_APT\\_00049\]](#page-10-2)

<span id="page-9-0"></span>**6 Requirements Tracing**

**Requirement Description Satisfied by**

support source code portability for AUTOSAR Adaptive applications.

<span id="page-9-1"></span>**[RS\_AP\_00111]** The AUTOSAR Adaptive Platform shall

quirements document [\[4\]](#page-6-6).

a given requirement.

10 of 25

Requirements against this document are exclusively stated in the corresponding re-

The following table references the requirements specified in the corresponding requirements document and provides information about individual specification items that fulfill

**Table 6.1: RequirementsTracing**

— AUTOSAR CONFIDENTIAL —

Document ID 875: AUTOSAR\_SWS\_AdaptivePlatformTypes

Platform

<span id="page-10-0"></span>**7 Primitive ImplementationDataTypes and their**

This chapter describes diverse primitive [StdCppImplementationDataType](#page-19-3)s that are predefined by AUTOSAR for the usage in the Adaptive Platform and defines their

The mapping of a primitive [StdCppImplementationDataType](#page-19-3) that is used in a [ServiceInterface](#page-18-0) to a C++ datatype is defined in

Please note that [RS\_AP\_00114] in [\[4\]](#page-6-6) defines that interfaces of AUTOSAR Adaptive platform are designed to be compatible with C++11 [\[5\]](#page-6-7) but at the same time it is allowed to use newer C++ versions like C++14. Guidelines for the use of the C++14 language in critical and safety-related systems are defined in [\[6\]](#page-6-8). In addition the Adaptive Core Types document [\[7\]](#page-6-9) defines common classes and functionality that is used by multiple

<span id="page-10-2"></span>**[SWS\_APT\_00049] primitive Implementation Data Type** *bool* dThe primitive Implementation Data Type *bool* is defined by the [StdCppImplementationDataType](#page-19-3) with

**Listing 7.1: Boolean ImplementationDataType**

The *bool* [StdCppImplementationDataType](#page-19-3) will be mapped to the bool-type in C++, that is capable of holding one of the two values: true or false. Please note that in

Please note that according to [TPS\_MANI\_01176] the [typeEmitter](#page-15-2) is not defined for fundamental data types like *bool* which means that the ARA generator shall not generate the corresponding data type definition for a [StdCppImplementationDataType](#page-19-3)

— AUTOSAR CONFIDENTIAL —

Document ID 875: AUTOSAR\_SWS\_AdaptivePlatformTypes

**mapping to C++ datatypes**

AUTOSAR functional clusters as part of their public interfaces.

the [category](#page-17-0) VALUE and the [shortName](#page-18-1) bool.c*[\(RS\\_AP\\_00111\)](#page-9-1)*

mapping to C++ datatypes.

<span id="page-10-1"></span>**7.1 Bool**

11 of 25

SWS\_CommunicationManagement [\[3\]](#page-6-5).

**<STD-CPP-IMPLEMENTATION-DATA-TYPE> <SHORT-NAME>**bool**</SHORT-NAME> <CATEGORY>**VALUE**</CATEGORY> </STD-CPP-IMPLEMENTATION-DATA-TYPE>**

C++ sizeof(bool) is implementation-defined.

with the [category](#page-17-0) VALUE and the [shortName](#page-18-1) bool.

Platform

<span id="page-11-4"></span>**[SWS\_APT\_00001] primitive Implementation Data Type** *int8\_t* dThe signed integer type of 8 bits is defined by the [StdCppImplementationDataType](#page-19-3) with the [cate-](#page-17-0)

**Listing 7.2: int8\_t StdCppImplementationDataType**

The *int8\_t* [StdCppImplementationDataType](#page-19-3) will be mapped to int8\_t of the C++

<span id="page-11-5"></span>**[SWS\_APT\_00004] primitive Implementation Data Type** *int16\_t* dThe signed integer type of 16 bits is defined by the [StdCppImplementationDataType](#page-19-3) with the

**Listing 7.3: int16\_t StdCppImplementationDataType**

The *int16\_t* [StdCppImplementationDataType](#page-19-3) will be mapped to int16\_t of the C++

<span id="page-11-6"></span>**[SWS\_APT\_00007] primitive Implementation Data Type** *int32\_t* dThe signed integer type of 32 bits is defined by the [StdCppImplementationDataType](#page-19-3) with the

**Listing 7.4: int32\_t StdCppImplementationDataType**

— AUTOSAR CONFIDENTIAL —

Document ID 875: AUTOSAR\_SWS\_AdaptivePlatformTypes

[category](#page-17-0) VALUE and the [shortName](#page-18-1) int16\_t.c*[\(RS\\_AP\\_00111\)](#page-9-1)*

[category](#page-17-0) VALUE and the [shortName](#page-18-1) int32\_t.c*[\(RS\\_AP\\_00111\)](#page-9-1)*

[gory](#page-17-0) VALUE and the [shortName](#page-18-1) int8\_t.c*[\(RS\\_AP\\_00111\)](#page-9-1)*

**<STD-CPP-IMPLEMENTATION-DATA-TYPE> <SHORT-NAME>**int8\_t**</SHORT-NAME> <CATEGORY>**VALUE**</CATEGORY>**

standard library with width of exactly 8 bit.

**<STD-CPP-IMPLEMENTATION-DATA-TYPE> <SHORT-NAME>**int16\_t**</SHORT-NAME>**

standard library with width of exactly 16 bit.

**<STD-CPP-IMPLEMENTATION-DATA-TYPE> <SHORT-NAME>**int32\_t**</SHORT-NAME>**

**<TYPE-EMITTER>**cstdint**</TYPE-EMITTER> </STD-CPP-IMPLEMENTATION-DATA-TYPE>**

**<CATEGORY>**VALUE**</CATEGORY>**

**<TYPE-EMITTER>**cstdint**</TYPE-EMITTER> </STD-CPP-IMPLEMENTATION-DATA-TYPE>**

**<CATEGORY>**VALUE**</CATEGORY>**

**<TYPE-EMITTER>**cstdint**</TYPE-EMITTER> </STD-CPP-IMPLEMENTATION-DATA-TYPE>**

<span id="page-11-0"></span>**7.2 Signed Integer**

<span id="page-11-1"></span>**7.2.1 int8\_t**

<span id="page-11-2"></span>**7.2.2 int16\_t**

<span id="page-11-3"></span>**7.2.3 int32\_t**

12 of 25

Platform

The *int32\_t* [StdCppImplementationDataType](#page-19-3) will be mapped to int32\_t of the C++

<span id="page-12-4"></span>**[SWS\_APT\_00010] primitive Implementation Data Type** *int64\_t* dThe signed integer type of 64 bits is defined by the [StdCppImplementationDataType](#page-19-3) with the

**Listing 7.5: int64\_t StdCppImplementationDataType**

The *int64\_t* [StdCppImplementationDataType](#page-19-3) will be mapped to int64\_t of the C++

<span id="page-12-5"></span>**[SWS\_APT\_00022] primitive Implementation Data Type** *uint8\_t* dThe unsigned integer type of 8 bits is defined by the [StdCppImplementationDataType](#page-19-3) with the

**Listing 7.6: uint8\_t StdCppImplementationDataType**

The *uint8\_t* [StdCppImplementationDataType](#page-19-3) will be mapped to uint8\_t of the C++

<span id="page-12-6"></span>**[SWS\_APT\_00025] primitive Implementation Data Type** *uint16\_t* dThe unsigned integer type of 16 bits is defined by the [StdCppImplementationDataType](#page-19-3) with the

**Listing 7.7: uint16\_t StdCppImplementationDataType**

— AUTOSAR CONFIDENTIAL —

Document ID 875: AUTOSAR\_SWS\_AdaptivePlatformTypes

[category](#page-17-0) VALUE and the [shortName](#page-18-1) uint16\_t.c*[\(RS\\_AP\\_00111\)](#page-9-1)*

[category](#page-17-0) VALUE and the [shortName](#page-18-1) uint8\_t.c*[\(RS\\_AP\\_00111\)](#page-9-1)*

[category](#page-17-0) VALUE and the [shortName](#page-18-1) int64\_t.c*[\(RS\\_AP\\_00111\)](#page-9-1)*

standard library with width of exactly 32 bit.

**<STD-CPP-IMPLEMENTATION-DATA-TYPE> <SHORT-NAME>**int64\_t**</SHORT-NAME>**

standard library with width of exactly 64 bit.

**<STD-CPP-IMPLEMENTATION-DATA-TYPE> <SHORT-NAME>**uint8\_t**</SHORT-NAME>**

**<TYPE-EMITTER>**cstdint**</TYPE-EMITTER> </STD-CPP-IMPLEMENTATION-DATA-TYPE>**

**<CATEGORY>**VALUE**</CATEGORY>**

standard library with width of exactly 8 bit.

**<STD-CPP-IMPLEMENTATION-DATA-TYPE>**

<span id="page-12-1"></span>**7.3 Unsigned Integer**

<span id="page-12-2"></span>**7.3.1 uint8\_t**

<span id="page-12-3"></span>**7.3.2 uint16\_t**

13 of 25

**<TYPE-EMITTER>**cstdint**</TYPE-EMITTER> </STD-CPP-IMPLEMENTATION-DATA-TYPE>**

**<CATEGORY>**VALUE**</CATEGORY>**

<span id="page-12-0"></span>**7.2.4 int64\_t**

Platform

**<SHORT-NAME>**uint16\_t**</SHORT-NAME>**

C++ standard library with width of exactly 16 bit.

**<STD-CPP-IMPLEMENTATION-DATA-TYPE> <SHORT-NAME>**uint32\_t**</SHORT-NAME>**

**<TYPE-EMITTER>**cstdint**</TYPE-EMITTER> </STD-CPP-IMPLEMENTATION-DATA-TYPE>**

C++ standard library with width of exactly 32 bit.

**<STD-CPP-IMPLEMENTATION-DATA-TYPE> <SHORT-NAME>**uint64\_t**</SHORT-NAME>**

**<TYPE-EMITTER>**cstdint**</TYPE-EMITTER> </STD-CPP-IMPLEMENTATION-DATA-TYPE>**

C++ standard library with width of exactly 64 bit.

**<CATEGORY>**VALUE**</CATEGORY>**

**<CATEGORY>**VALUE**</CATEGORY>**

**<TYPE-EMITTER>**cstdint**</TYPE-EMITTER> </STD-CPP-IMPLEMENTATION-DATA-TYPE>**

The *uint16\_t* [StdCppImplementationDataType](#page-19-3) will be mapped to uint16\_t of the

<span id="page-13-2"></span>**[SWS\_APT\_00028] primitive Implementation Data Type** *uint32\_t* dThe unsigned integer type of 32 bits is defined by the [StdCppImplementationDataType](#page-19-3) with the

**Listing 7.8: uint32\_t StdCppImplementationDataType**

The *uint32\_t* [StdCppImplementationDataType](#page-19-3) will be mapped to uint32\_t of the

<span id="page-13-3"></span>**[SWS\_APT\_00031] primitive Implementation Data Type** *uint64\_t* dThe unsigned integer type of 64 bits is defined by the [StdCppImplementationDataType](#page-19-3) with the

**Listing 7.9: uint64\_t StdCppImplementationDataType**

The *uint64\_t* [StdCppImplementationDataType](#page-19-3) will be mapped to uint64\_t of the

— AUTOSAR CONFIDENTIAL —

Document ID 875: AUTOSAR\_SWS\_AdaptivePlatformTypes

[category](#page-17-0) VALUE and the [shortName](#page-18-1) uint32\_t.c*[\(RS\\_AP\\_00111\)](#page-9-1)*

[category](#page-17-0) VALUE and the [shortName](#page-18-1) uint64\_t.c*[\(RS\\_AP\\_00111\)](#page-9-1)*

**<CATEGORY>**VALUE**</CATEGORY>**

<span id="page-13-0"></span>**7.3.3 uint32\_t**

<span id="page-13-1"></span>**7.3.4 uint64\_t**

14 of 25

Platform

<span id="page-14-3"></span>**[SWS\_APT\_00043] primitive Implementation Data Type** *float* dThe single precision floating point type is defined by the [StdCppImplementationDataType](#page-19-3) with the

**Listing 7.10: float StdCppImplementationDataType**

The *float* [StdCppImplementationDataType](#page-19-3) will be mapped in C++ to float that

Please note that according to [TPS\_MANI\_01176] the [typeEmitter](#page-15-2) is not defined for fundamental data types like *float* which means that the ARA generator shall not generate the corresponding data type definition for a [StdCppImplementationDataType](#page-19-3)

<span id="page-14-4"></span>**[SWS\_APT\_00046] primitive Implementation Data Type** *double* dThe double precision floating point type is defined by the [StdCppImplementationDataType](#page-19-3) with

**Listing 7.11: double StdCppImplementationDataType**

The *double* [StdCppImplementationDataType](#page-19-3) will be mapped in C++ to double

Please note that according to [TPS\_MANI\_01176] the [typeEmitter](#page-15-2) is not defined for fundamental data types like *double* which means that the ARA generator shall not generate the corresponding data type definition for a [StdCppImplementation-](#page-19-3)

— AUTOSAR CONFIDENTIAL —

Document ID 875: AUTOSAR\_SWS\_AdaptivePlatformTypes

the [category](#page-17-0) VALUE and the [shortName](#page-18-1) double.c*[\(RS\\_AP\\_00111\)](#page-9-1)*

[DataType](#page-19-3) with the [category](#page-17-0) VALUE and the [shortName](#page-18-1) double.

[category](#page-17-0) VALUE and the [shortName](#page-18-1) float.c*[\(RS\\_AP\\_00111\)](#page-9-1)*

<span id="page-14-0"></span>**7.4 Floating point types**

is the 32 bit floating point type.

<span id="page-14-2"></span>**7.4.2 double**

15 of 25

**<STD-CPP-IMPLEMENTATION-DATA-TYPE> <SHORT-NAME>**float**</SHORT-NAME> <CATEGORY>**VALUE**</CATEGORY> </STD-CPP-IMPLEMENTATION-DATA-TYPE>**

**<STD-CPP-IMPLEMENTATION-DATA-TYPE> <SHORT-NAME>**double**</SHORT-NAME> <CATEGORY>**VALUE**</CATEGORY> </STD-CPP-IMPLEMENTATION-DATA-TYPE>**

that is the 64 bit floating point type.

with the [category](#page-17-0) VALUE and the [shortName](#page-18-1) float.

<span id="page-14-1"></span>**7.4.1 float**

Platform

enclosing CppImplementationDataType has array

namespace for the enclosing CppImplementationData

CppImplementationDataType is contributed to the

0..1 ref This reference shall be defined to define a type reference

Document ID 875: AUTOSAR\_SWS\_AdaptivePlatformTypes

**Tags:**vh.latestBindingTime=preCompileTime

<span id="page-15-0"></span>**A Mentioned Class Tables**

*Class CppImplementationDataType* (abstract)

<span id="page-15-1"></span>C++ language binding **Tags:**atp.Status=draft

namespace

subElement

template Argument (ordered)

16 of 25

(ordered) CppImplementation

typeReference [CppImplementation](#page-15-1) [DataType](#page-15-1)

*Class Identifiable* (abstract)

*Base ARObject*, *MultilanguageReferrable*, *[Referrable](#page-17-1)*

DataTypeElement

*Attribute Type Mult. Kind Note*

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::CppImplementationDataType

*[Identifiable](#page-15-3)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-17-1)*

*Note* This meta-class represents the way to specify a reusable data type definition taken as a the basis for a

*Base ARElement*, *ARObject*, *AbstractImplementationDataType*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *AutosarDataType*, *CollectableElement*, *CppImplementationDataTypeContextTarget*,

arraySize PositiveInteger 0..1 attr This attribute can be used to specify the array size if the

<span id="page-15-2"></span>typeEmitter NameToken 0..1 attr This attribute can be taken to control how the respective

<span id="page-15-3"></span>**Table A.1: CppImplementationDataType**

*Note* Instances of this class can be referred to by their identifier (within the namespace borders). In addition to

5

— AUTOSAR CONFIDENTIAL —

this, Identifiables are objects which contribute significantly to the overall structure of an AUTOSAR

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

description. In particular, Identifiables might contain Identifiables.

(ordered) SymbolProps \* aggr This aggregation allows for the definition an own

semantics.

Type.

CppTemplateArgument \* aggr This aggreation allows for the specification of properties

**Stereotypes:** atpVariation

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

of template arguments **Tags:**atp.Status=draft

language binding.

(a.k.a. typedef). **Tags:**atp.Status=draft

\* aggr This represents the collection of sub-elements of the enclosing CppImplementationDataType

directly in the scope of describing specific meta-model semantics.

*Subclasses* CustomCppImplementationDataType, [StdCppImplementationDataType](#page-19-3)

Platform

4

*AbstractSignalBasedToISignalTriggeringMapping*, *AdaptiveModuleInstantiation*, AdaptiveSwcInternal Behavior, ApplicationEndpoint, ApplicationError, ApplicationPartitionToEcuPartitionMapping,

AsynchronousServerCallResultPoint, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpFeature*, Autosar OperationArgumentInstance, AutosarVariableInstance, BswInternalTriggeringPoint, BswModule Dependency, *BuildActionEntity*, BuildActionEnvironment, CanTpAddress, CanTpChannel, CanTpNode, Chapter, CheckpointTransition, ClassContentConditional, ClientIdDefinition, ClientServerOperation, Code, *CollectableElement*, ComManagementMapping, *CommConnectorPort*, *Communication Connector*, *CommunicationController*, Compiler, ConsistencyNeeds, ConsumedEventGroup, Coupling Port, *CouplingPortStructuralElement*, CryptoKeySlot, *CryptoServiceMapping*, DataPrototypeGroup, Data Transformation, DdsRpcServiceDeployment, DependencyOnArtifact, DeterministicClientResourceNeeds, *DiagEventDebounceAlgorithm*, DiagnosticConnectedIndicator, DiagnosticDataElement, Diagnostic FunctionInhibitSource, DiagnosticMasterToSlaveEventMapping, *DiagnosticRoutineSubfunction*, Dlt Argument, DltLogChannel, DltMessage, DoIpInterface, DoIpLogicAddress, E2EProfileConfiguration, EC UMapping, *EOCExecutableEntityRefAbstract*, EcuPartition, EcucContainerValue, *EcucDefinition Element*, EcucDestinationUriDef, EcucEnumerationLiteralDef, EcucQuery, EcucValidationCondition, End2EndEventProtectionProps, EndToEndProtection, EventMapping, ExclusiveArea, *ExecutableEntity*, *ExecutionTime*, FMAttributeDef, FMFeatureMapAssertion, FMFeatureMapCondition, FMFeatureMap Element, FMFeatureRelation, FMFeatureRestriction, FMFeatureSelection, FieldMapping, FireAndForget Mapping, FlatInstanceDescriptor, FlexrayArTpNode, FlexrayTpConnectionControl, FlexrayTpNode, FlexrayTpPduPool, *FrameTriggering*, GeneralParameter, GlobalTimeGateway, *GlobalTimeMaster*, *GlobalTimeSlave*, *HealthChannel*, *HeapUsage*, HwAttributeDef, HwAttributeLiteralDef, HwPin, HwPin Group, IPSecRule, IPv6ExtHeaderFilterList, ISignalToIPduMapping, ISignalTriggering, *IdentCaption*, InterfaceMapping, InternalTriggeringPoint, J1939SharedAddressCluster, J1939TpNode, Keyword, Life CycleState, LinScheduleTable, LinTpNode, Linker, MacMulticastGroup, McDataInstance, Memory Section, MethodMapping, ModeDeclaration, ModeDeclarationMapping, ModeSwitchPoint, Network Endpoint, *NmCluster*, *NmNode*, NvBlockDescriptor, *PackageableElement*, ParameterAccess, PduTo FrameMapping, PduTriggering, PerInstanceMemory, PersistencyFileProxy, PersistencyKeyValuePair, *PhmActionItem*, PhmActionList, PhmLogicalExpression, PhmRule, *PhmSupervision*, *PhysicalChannel*, PortGroup, *PortInterfaceMapping*, PossibleErrorReaction, ProcessDesignToMachineDesignMapping, ProcessToMachineMapping, Processor, ProcessorCore, PskIdentityToKeySlotMapping, RawDataStream MethodDeployment, ResourceConsumption, ResourceGroup, *RestAbstractEndpoint*, RestElementDef, RestResourceDef, RootSwClusterDesignComponentPrototype, RootSwComponentPrototype, RootSw CompositionPrototype, RptComponent, RptContainer, RptExecutableEntity, RptExecutableEntityEvent, RptExecutionContext, RptProfile, RptServicePoint, RunnableEntityGroup, *SdgAttribute*, SdgClass, Sec OcJobMapping, SecOcJobRequirement, *SecureComProps*, SecureCommunicationAuthenticationProps, *SecureCommunicationDeployment*, SecureCommunicationFreshnessProps, *ServerCallPoint*, *Service EventDeployment*, *ServiceFieldDeployment*, ServiceInstanceToSignalMapping, *ServiceInterfaceElement Mapping*, ServiceInterfaceElementSecureComConfig, ServiceInterfaceMapping, *ServiceMethod Deployment*, *ServiceNeeds*, SignalServiceTranslationEventProps, SignalServiceTranslationProps, SocketAddress, SoftwarePackageStep, SomeipEventGroup, SomeipProvidedEventGroup, SomeipTp Channel, *SpecElementReference*, *StackUsage*, StartupConfig, StaticSocketConnection, StructuredReq, SupervisionCheckpoint, SwGenericAxisParamType, SwServiceArg, SwcServiceDependency, SwcTo ApplicationPartitionMapping, SwcToEcuMapping, SwcToImplMapping, SystemMapping, SystemMemory Usage, TcpOptionFilterList, *TimeBaseResource*, TimingCondition, *TimingConstraint*, *TimingDescription*, TimingExtensionResource, TimingModeInstance, TlsCryptoCipherSuite, TlsJobMapping, Topic1, Tp Address, TraceableTable, TraceableText, *TracedFailure*, *TransformationProps*, TransformationPropsTo ServiceInterfaceElementMapping, TransformationTechnology, Trigger, UcmDescription, UcmStep, VariableAccess, VariationPointProxy, VehicleRolloutStep, ViewMap, VlanConfig, WaitPoint

*Subclasses* ARPackage, *AbstractEvent*, *AbstractImplementationDataTypeElement*, *AbstractServiceInstance*,

*Class Identifiable* (abstract)

*Attribute Type Mult. Kind Note*

17 of 25

adminData AdminData 0..1 aggr This represents the administrative data for the identifiable

annotation Annotation \* aggr Possibility to provide additional notes while defining a

5

— AUTOSAR CONFIDENTIAL —

object.

**Tags:**xml.sequenceOffset=-40

are mere design notes. **Tags:**xml.sequenceOffset=-25

model element (e.g. the ECU Configuration Parameter Values). These are not intended as documentation but

Document ID 875: AUTOSAR\_SWS\_AdaptivePlatformTypes

Platform

of the Identifiable. It affects the expected existence of attributes and the applicability of constraints.

description what the object in question is about. It is only one paragraph! Desc is intended to be collected into overview tables. This property helps a human reader to

More elaborate documentation, (in particular how the object is built or used) should go to "introduction".

unique identifier for an instance of a meta-class. The values of this attribute should be globally unique strings prefixed by the type of identifier. For example, to include a DCE UUID as defined by The Open Group, the UUID would be preceded by "DCE:". The values of this attribute may be used to support merging of different AUTOSAR models. The form of the UUID (Universally Unique Identifier) is taken from a standard defined by the Open Group (was Open Software Foundation). This standard is widely used, including by Microsoft for COM (GUIDs) and by many companies for DCE, which is based on CORBA. The method for generating these 128-bit IDs is published in the standard and the effectiveness and uniqueness of the IDs is not in practice disputed. If the id namespace is

question is built or is used. Therefore it is a

omitted, DCE is assumed. An example is

Document ID 875: AUTOSAR\_SWS\_AdaptivePlatformTypes

manage the timestamp. **Tags:**xml.attribute=true

"DCE:2fac1234-31f8-11b4-a222-08002b34c003". The uuid attribute has no semantic meaning for an AUTOSAR model and there is no requirement for AUTOSAR tools to

**Tags:**xml.sequenceOffset=-50

identify the object in question.

**Tags:**xml.sequenceOffset=-60

**Tags:**xml.sequenceOffset=-30

DocumentationBlock.

0..1 aggr This represents a general but brief (one paragraph)

4

<span id="page-17-0"></span>category CategoryString 0..1 attr The category is a keyword that specializes the semantics

introduction DocumentationBlock 0..1 aggr This represents more information about how the object in

<span id="page-17-1"></span>**Table A.2: Identifiable**

*Note* Instances of this class can be referred to by their identifier (while adhering to namespace borders).

*Subclasses AtpDefinition*, BswDistinguishedPartition, *BswModuleCallPoint*, BswModuleClientServerEntry, Bsw

VariableAccess, CouplingPortTrafficClassAssignment, *CppImplementationDataTypeContextTarget*, DiagnosticDebounceAlgorithmProps, *DiagnosticEnvModeElement*, EthernetPriorityRegeneration, Event Handler, ExclusiveAreaNestingOrder, *HwDescriptionEntity*, *ImplementationProps*, LinSlaveConfigIdent, ModeTransition, *MultilanguageReferrable*, *NetworkConfiguration*, NmNetworkHandle, PduActivation RoutingGroup, PncMappingIdent, *SingleLanguageReferrable*, SoConIPduIdentifier, SocketConnection

Bundle, SomeipRequiredEventGroup, TimeSyncServerConfiguration, TpConnectionIdent

5

— AUTOSAR CONFIDENTIAL —

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

*Attribute Type Mult. Kind Note*

uuid String 0..1 attr The purpose of this attribute is to provide a globally

*Class Identifiable* (abstract)

desc MultiLanguageOverview Paragraph

*Class Referrable* (abstract)

*Base ARObject*

18 of 25

Platform

needs to be unique within its context and is intended for humans but even more for technical reference.

4

<span id="page-18-1"></span>shortName Identifier <sup>1</sup> attr This specifies an identifying shortName for the object. It

<span id="page-18-0"></span>**Table A.3: Referrable**

Fragment ShortNameFragment \* aggr This specifies how the Referrable.shortName is

*Note* This represents the ability to define a PortInterface that consists of a heterogeneous collection of

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *[Identifiable](#page-15-3)*, *MultilanguageReferrable*, *PackageableElement*, *PortInterface*, *[Referrable](#page-17-1)*

event VariableDataPrototype \* aggr This represents the collection of events defined in the

field Field \* aggr This represents the collection of fields defined in the

method ClientServerOperation \* aggr This represents the collection of methods defined in the

5

— AUTOSAR CONFIDENTIAL —

majorVersion PositiveInteger 0..1 attr Major version of the service contract.

**Tags:**

**Tags:**

**Tags:**

**Tags:**

atp.Status=draft

atp.Status=draft

atp.Status=draft xml.sequenceOffset=10

atp.Status=draft

xml.sequenceOffset=50

xml.sequenceOffset=30

xml.sequenceOffset=40

context of a ServiceInterface. **Stereotypes:** atpVariation

context of a ServiceInterface. **Stereotypes:** atpVariation

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface

atp.recommendedPackage=ServiceInterfaces

methods, events and fields.

*Attribute Type Mult. Kind Note*

**Tags:**

xml.enforceMinMultiplicity=true xml.sequenceOffset=-100

**Tags:**xml.sequenceOffset=-90

context of a ServiceInterface. **Stereotypes:** atpVariation

vh.latestBindingTime=blueprintDerivationTime

vh.latestBindingTime=blueprintDerivationTime

vh.latestBindingTime=blueprintDerivationTime

Document ID 875: AUTOSAR\_SWS\_AdaptivePlatformTypes

composed of several shortNameFragments.

*Class Referrable* (abstract)

*Class* **ServiceInterface**

**Tags:**

atp.Status=draft

shortName

19 of 25

Platform

4

<span id="page-19-3"></span>**Table A.4: ServiceInterface**

*Note* This meta-class represents the way to specify a data type definition that is taken as the basis for a C++

*Base ARElement*, *ARObject*, *AbstractImplementationDataType*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*,

**Table A.5: StdCppImplementationDataType**

<span id="page-19-1"></span>**B.1 Constraint and Specification Item History of this document**

5

— AUTOSAR CONFIDENTIAL —

Document ID 875: AUTOSAR\_SWS\_AdaptivePlatformTypes

*TypeContextTarget*, *[Identifiable](#page-15-3)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-17-1)*

*AtpType*, *AutosarDataType*, *CollectableElement*, *[CppImplementationDataType](#page-15-1)*, *CppImplementationData*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::CppImplementationDataType

language binding to a C++ Standard Library feature.

atp.recommendedPackage=CppImplementationDataTypes

**Tags:**

atp.Status=draft xml.sequenceOffset=20

minorVersion PositiveInteger 0..1 attr Minor version of the service contract.

*Class* **ServiceInterface**

*Class* **StdCppImplementationDataType**

atp.Status=draft

*Attribute Type Mult. Kind Note* – – – – –

<span id="page-19-0"></span>**B History of Specification Items**

**according to AUTOSAR Release 17-10**

[\[SWS\\_APT\\_00001\]](#page-11-4) primitive Implementation Data Type *sint8*

[SWS\_APT\_00003] Platform specific settings in SwBaseType *sint8* [\[SWS\\_APT\\_00004\]](#page-11-5) primitive Implementation Data Type *sint16*

[SWS\_APT\_00006] Platform specific settings in SwBaseType *sint16*

[SWS\_APT\_00009] Platform specific settings in SwBaseType *sint32*

[\[SWS\\_APT\\_00007\]](#page-11-6) primitive Implementation Data Type *sint32*

**Tags:**

<span id="page-19-2"></span>**B.1.1 Added Traceables in 17-10**

[SWS\_APT\_00002] SwBaseType *sint8*

[SWS\_APT\_00005] SwBaseType *sint16*

[SWS\_APT\_00008] SwBaseType *sint32*

20 of 25

**Number Heading**

Platform

4

**Number Heading**

[SWS\_APT\_00011] SwBaseType *sint64*

[SWS\_APT\_00014] SwBaseType *sint8\_least*

[SWS\_APT\_00017] SwBaseType *sint16\_least*

[SWS\_APT\_00020] SwBaseType *sint32\_least*

[SWS\_APT\_00023] SwBaseType *uint8*

[SWS\_APT\_00026] SwBaseType *uint16*

[SWS\_APT\_00029] SwBaseType *uint32*

[SWS\_APT\_00032] SwBaseType *uint64*

[SWS\_APT\_00035] SwBaseType *uint8\_least*

[SWS\_APT\_00038] SwBaseType *uint16\_least*

[SWS\_APT\_00041] SwBaseType *uint32\_least*

[SWS\_APT\_00044] SwBaseType *float32*

21 of 25

[\[SWS\\_APT\\_00010\]](#page-12-4) primitive Implementation Data Type *sint64*

[SWS\_APT\_00012] Platform specific settings in SwBaseType *sint64* [SWS\_APT\_00013] primitive Implementation Data Type *sint8\_least*

[SWS\_APT\_00015] Platform specific settings in SwBaseType *sint8\_least* [SWS\_APT\_00016] primitive Implementation Data Type *sint16\_least*

[SWS\_APT\_00018] Platform specific settings in SwBaseType *sint16\_least*

[SWS\_APT\_00021] Platform specific settings in SwBaseType *sint32\_least*

[SWS\_APT\_00019] primitive Implementation Data Type *sint32\_least*

[SWS\_APT\_00024] Platform specific settings in SwBaseType *uint8* [\[SWS\\_APT\\_00025\]](#page-12-6) primitive Implementation Data Type *uint16*

[SWS\_APT\_00027] Platform specific settings in SwBaseType *uint16*

[SWS\_APT\_00030] Platform specific settings in SwBaseType *uint32*

[SWS\_APT\_00033] Platform specific settings in SwBaseType *uint64* [SWS\_APT\_00034] primitive Implementation Data Type *uint8\_least*

[SWS\_APT\_00036] Platform specific settings in SwBaseType *uint8\_least* [SWS\_APT\_00037] primitive Implementation Data Type *uint16\_least*

[SWS\_APT\_00039] Platform specific settings in SwBaseType *uint16\_least*

[SWS\_APT\_00042] Platform specific settings in SwBaseType *uint32\_least*

5

— AUTOSAR CONFIDENTIAL —

Document ID 875: AUTOSAR\_SWS\_AdaptivePlatformTypes

[SWS\_APT\_00040] primitive Implementation Data Type *uint32\_least*

[SWS\_APT\_00045] Platform specific settings in SwBaseType *float32*

[\[SWS\\_APT\\_00043\]](#page-14-3) primitive Implementation Data Type *float32*

[\[SWS\\_APT\\_00046\]](#page-14-4) primitive Implementation Data Type *float64*

[\[SWS\\_APT\\_00028\]](#page-13-2) primitive Implementation Data Type *uint32*

[\[SWS\\_APT\\_00031\]](#page-13-3) primitive Implementation Data Type *uint64*

[\[SWS\\_APT\\_00022\]](#page-12-5) primitive Implementation Data Type *uint8*

Platform

4

**Table B.1: Added Traceables in 17-10**

<span id="page-21-2"></span>**B.2 Constraint and Specification Item History of this document**

**Table B.2: Changed Traceables in 18-03**

— AUTOSAR CONFIDENTIAL —

Document ID 875: AUTOSAR\_SWS\_AdaptivePlatformTypes

**Number Heading**

[SWS\_APT\_00047] SwBaseType *float64*

[SWS\_APT\_00050] SwBaseType *boolean*

<span id="page-21-0"></span>**B.1.2 Changed Traceables in 17-10**

<span id="page-21-1"></span>**B.1.3 Deleted Traceables in 17-10**

<span id="page-21-3"></span>**B.2.1 Added Traceables in 18-03**

<span id="page-21-4"></span>**B.2.2 Changed Traceables in 18-03**

<span id="page-21-5"></span>**B.2.3 Deleted Traceables in 18-03**

**Number Heading**

none

none

none

none

22 of 25

[SWS\_APT\_00048] Platform specific settings in SwBaseType *float64* [\[SWS\\_APT\\_00049\]](#page-10-2) primitive Implementation Data Type *boolean*

[SWS\_APT\_00051] Platform specific settings in SwBaseType *boolean*

**according to AUTOSAR Release 18-03**

[SWS\_APT\_00003] Platform specific settings in SwBaseType *sint8*

[SWS\_APT\_00024] Platform specific settings in SwBaseType *uint8*

[SWS\_APT\_00015] Platform specific settings in SwBaseType *sint8\_least*

[SWS\_APT\_00036] Platform specific settings in SwBaseType *uint8\_least*

Platform

<span id="page-22-0"></span>**B.3 Constraint and Specification Item History of this document**

**Table B.3: Changed Traceables in 18-10**

5

— AUTOSAR CONFIDENTIAL —

Document ID 875: AUTOSAR\_SWS\_AdaptivePlatformTypes

**according to AUTOSAR Release 18-10**

[\[SWS\\_APT\\_00001\]](#page-11-4) primitive Implementation Data Type *int8\_t* [\[SWS\\_APT\\_00004\]](#page-11-5) primitive Implementation Data Type *int16\_t* [\[SWS\\_APT\\_00007\]](#page-11-6) primitive Implementation Data Type *int32\_t* [\[SWS\\_APT\\_00010\]](#page-12-4) primitive Implementation Data Type *int64\_t* [\[SWS\\_APT\\_00022\]](#page-12-5) primitive Implementation Data Type *uint8\_t* [\[SWS\\_APT\\_00025\]](#page-12-6) primitive Implementation Data Type *uint16\_t* [\[SWS\\_APT\\_00028\]](#page-13-2) primitive Implementation Data Type *uint32\_t* [\[SWS\\_APT\\_00031\]](#page-13-3) primitive Implementation Data Type *uint64\_t* [\[SWS\\_APT\\_00043\]](#page-14-3) primitive Implementation Data Type *float* [\[SWS\\_APT\\_00046\]](#page-14-4) primitive Implementation Data Type *double* [\[SWS\\_APT\\_00049\]](#page-10-2) primitive Implementation Data Type *bool*

<span id="page-22-1"></span>**B.3.1 Added Traceables in 18-10**

<span id="page-22-2"></span>**B.3.2 Changed Traceables in 18-10**

<span id="page-22-3"></span>**B.3.3 Deleted Traceables in 18-10**

[SWS\_APT\_00002] SwBaseType *sint8*

[SWS\_APT\_00005] SwBaseType *sint16*

[SWS\_APT\_00008] SwBaseType *sint32*

[SWS\_APT\_00011] SwBaseType *sint64*

[SWS\_APT\_00014] SwBaseType *sint8\_least*

[SWS\_APT\_00003] Platform specific settings in SwBaseType *sint8*

[SWS\_APT\_00006] Platform specific settings in SwBaseType *sint16*

[SWS\_APT\_00009] Platform specific settings in SwBaseType *sint32*

[SWS\_APT\_00012] Platform specific settings in SwBaseType *sint64* [SWS\_APT\_00013] primitive Implementation Data Type *sint8\_least*

[SWS\_APT\_00015] Platform specific settings in SwBaseType *sint8\_least*

**Number Heading**

23 of 25

**Number Heading**

none

Platform

4

[SWS\_APT\_00016] primitive Implementation Data Type *sint16\_least*

[SWS\_APT\_00019] primitive Implementation Data Type *sint32\_least*

[SWS\_APT\_00024] Platform specific settings in SwBaseType *uint8*

[SWS\_APT\_00027] Platform specific settings in SwBaseType *uint16*

[SWS\_APT\_00030] Platform specific settings in SwBaseType *uint32*

[SWS\_APT\_00033] Platform specific settings in SwBaseType *uint64* [SWS\_APT\_00034] primitive Implementation Data Type *uint8\_least*

[SWS\_APT\_00036] Platform specific settings in SwBaseType *uint8\_least* [SWS\_APT\_00037] primitive Implementation Data Type *uint16\_least*

[SWS\_APT\_00039] Platform specific settings in SwBaseType *uint16\_least*

[SWS\_APT\_00042] Platform specific settings in SwBaseType *uint32\_least*

[SWS\_APT\_00040] primitive Implementation Data Type *uint32\_least*

[SWS\_APT\_00045] Platform specific settings in SwBaseType *float32*

[SWS\_APT\_00048] Platform specific settings in SwBaseType *float64*

[SWS\_APT\_00051] Platform specific settings in SwBaseType *boolean*

**according to AUTOSAR Release 19-03**

**Table B.4: Deleted Traceables in 18-10**

<span id="page-23-0"></span>**B.4 Constraint and Specification Item History of this document**

— AUTOSAR CONFIDENTIAL —

Document ID 875: AUTOSAR\_SWS\_AdaptivePlatformTypes

[SWS\_APT\_00018] Platform specific settings in SwBaseType *sint16\_least*

[SWS\_APT\_00021] Platform specific settings in SwBaseType *sint32\_least*

**Number Heading**

[SWS\_APT\_00017] SwBaseType *sint16\_least*

[SWS\_APT\_00020] SwBaseType *sint32\_least*

[SWS\_APT\_00023] SwBaseType *uint8*

[SWS\_APT\_00026] SwBaseType *uint16*

[SWS\_APT\_00029] SwBaseType *uint32*

[SWS\_APT\_00032] SwBaseType *uint64*

[SWS\_APT\_00035] SwBaseType *uint8\_least*

[SWS\_APT\_00038] SwBaseType *uint16\_least*

[SWS\_APT\_00041] SwBaseType *uint32\_least*

[SWS\_APT\_00044] SwBaseType *float32*

[SWS\_APT\_00047] SwBaseType *float64*

[SWS\_APT\_00050] SwBaseType *boolean*

<span id="page-23-1"></span>**B.4.1 Added Traceables in 19-03**

none

24 of 25

Platform

<span id="page-24-0"></span>**B.4.2 Changed Traceables in 19-03**

<span id="page-24-1"></span>**B.4.3 Deleted Traceables in 19-03**

<span id="page-24-3"></span>**B.5.1 Added Traceables in 19-11**

<span id="page-24-4"></span>**B.5.2 Changed Traceables in 19-11**

<span id="page-24-5"></span>**B.5.3 Deleted Traceables in 19-11**

<span id="page-24-2"></span>**B.5 Constraint and Specification Item History of this document**

— AUTOSAR CONFIDENTIAL —

Document ID 875: AUTOSAR\_SWS\_AdaptivePlatformTypes

**according to AUTOSAR Release 19-11**

none

none

none

none

none

25 of 25

Platform