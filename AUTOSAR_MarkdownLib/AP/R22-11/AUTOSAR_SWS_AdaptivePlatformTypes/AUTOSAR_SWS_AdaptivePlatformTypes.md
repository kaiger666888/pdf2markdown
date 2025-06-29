**Document Title** Specification of Platform Types

**Document Change History**

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R22-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2019-03-29 19-03

2018-10-31 18-10

2018-03-29 18-03

2017-10-27 17-10

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 875

for Adaptive Platform

• editorial changes;

• editorial changes;

• No content changes

Final to published

editorial changes;

• Editorial changes

• Initial release

1 of 28 Document ID 875: AUTOSAR\_SWS\_AdaptivePlatformTypes

• Rework to

• Updated the xml representation of bool and float such that typeEmitter is set to FUNDAMENTAL\_TYPE.

• Changed Document Status from

• minor corrections / clarifications /

CppImplementationDataTypes

Platform

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 28 Document ID 875: AUTOSAR\_SWS\_AdaptivePlatformTypes

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

Platform

[1 Introduction and functional overview](#page-4-0) 5

[2 Acronyms and Abbreviations](#page-5-0) 6

[3 Related documentation](#page-6-0) 7

[4 Constraints and assumptions](#page-7-0) 8

[5 Dependencies to other Functional Clusters](#page-8-0) 9

[6 Requirements Tracing](#page-9-0) 10

[7 Functional specification](#page-11-0) 12

[A Mentioned Manifest Elements](#page-16-0) 17

[B History of Specification Items](#page-21-0) 22

[to AUTOSAR Release 17-10](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . . . 22 [B.1.1 Added Traceables in 17-10](#page-21-2) . . . . . . . . . . . . . . . . . . . 22 [B.1.2 Changed Traceables in 17-10](#page-22-0) . . . . . . . . . . . . . . . . . . 23 [B.1.3 Deleted Traceables in 17-10](#page-22-1) . . . . . . . . . . . . . . . . . . 23

[to AUTOSAR Release 18-03](#page-22-2) . . . . . . . . . . . . . . . . . . . . . . . . 23 [B.2.1 Added Traceables in 18-03](#page-22-3) . . . . . . . . . . . . . . . . . . . 23 [B.2.2 Changed Traceables in 18-03](#page-23-0) . . . . . . . . . . . . . . . . . . 24

[B.1 Constraint and Specification Item History of this document according](#page-21-1)

[B.2 Constraint and Specification Item History of this document according](#page-22-2)

3 of 28 Document ID 875: AUTOSAR\_SWS\_AdaptivePlatformTypes

[7.1 Primitive ImplementationDataTypes and their mapping to C++ datatypes](#page-11-1) 12 [7.1.1 Bool](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [7.1.2 Signed Integer](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [7.1.2.1 int8\\_t](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [7.1.2.2 int16\\_t](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [7.1.2.3 int32\\_t](#page-12-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [7.1.2.4 int64\\_t](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [7.1.3 Unsigned Integer](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . 14 [7.1.3.1 uint8\\_t](#page-13-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [7.1.3.2 uint16\\_t](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.1.3.3 uint32\\_t](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.1.3.4 uint64\\_t](#page-14-2) . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.1.4 Floating point types](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . 16 [7.1.4.1 float](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.1.4.2 double](#page-15-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 16

[3.1 Input documents & related standards and norms](#page-6-1) . . . . . . . . . . . . 7 [3.2 Related specification](#page-6-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7

[4.1 Limitations](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [4.2 Applicability to car domains](#page-7-2) . . . . . . . . . . . . . . . . . . . . . . . . 8

**Contents**

Platform

[B.2.3 Deleted Traceables in 18-03](#page-23-1) . . . . . . . . . . . . . . . . . . 24

[to AUTOSAR Release 18-10](#page-23-2) . . . . . . . . . . . . . . . . . . . . . . . . 24 [B.3.1 Added Traceables in 18-10](#page-23-3) . . . . . . . . . . . . . . . . . . . 24 [B.3.2 Changed Traceables in 18-10](#page-23-4) . . . . . . . . . . . . . . . . . . 24 [B.3.3 Deleted Traceables in 18-10](#page-24-0) . . . . . . . . . . . . . . . . . . 25

[to AUTOSAR Release 19-03](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . 26 [B.4.1 Added Traceables in 19-03](#page-25-1) . . . . . . . . . . . . . . . . . . . 26 [B.4.2 Changed Traceables in 19-03](#page-25-2) . . . . . . . . . . . . . . . . . . 26 [B.4.3 Deleted Traceables in 19-03](#page-25-3) . . . . . . . . . . . . . . . . . . 26

[to AUTOSAR R19-11](#page-25-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [B.5.1 Added Traceables in R19-11](#page-25-5) . . . . . . . . . . . . . . . . . . 26 [B.5.2 Changed Traceables in R19-11](#page-25-6) . . . . . . . . . . . . . . . . . 26 [B.5.3 Deleted Traceables in R19-11](#page-26-0) . . . . . . . . . . . . . . . . . 27

[to AUTOSAR R20-11](#page-26-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [B.6.1 Added Traceables in R20-11](#page-26-2) . . . . . . . . . . . . . . . . . . 27 [B.6.2 Changed Traceables in R20-11](#page-26-3) . . . . . . . . . . . . . . . . . 27 [B.6.3 Deleted Traceables in R20-11](#page-26-4) . . . . . . . . . . . . . . . . . 27

[to AUTOSAR R21-11](#page-26-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [B.7.1 Added Traceables in R21-11](#page-26-6) . . . . . . . . . . . . . . . . . . 27 [B.7.2 Changed Traceables in R21-11](#page-26-7) . . . . . . . . . . . . . . . . . 27 [B.7.3 Deleted Traceables in R21-11](#page-26-8) . . . . . . . . . . . . . . . . . 27

[to AUTOSAR R22-11](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [B.8.1 Added Traceables in R22-11](#page-27-1) . . . . . . . . . . . . . . . . . . 28 [B.8.2 Changed Traceables in R22-11](#page-27-2) . . . . . . . . . . . . . . . . . 28 [B.8.3 Deleted Traceables in R22-11](#page-27-3) . . . . . . . . . . . . . . . . . 28

[B.3 Constraint and Specification Item History of this document according](#page-23-2)

[B.4 Constraint and Specification Item History of this document according](#page-25-0)

[B.5 Constraint and Specification Item History of this document according](#page-25-4)

[B.6 Constraint and Specification Item History of this document according](#page-26-1)

[B.7 Constraint and Specification Item History of this document according](#page-26-5)

[B.8 Constraint and Specification Item History of this document according](#page-27-0)

4 of 28 Document ID 875: AUTOSAR\_SWS\_AdaptivePlatformTypes

Platform

<span id="page-4-0"></span>**1 Introduction and functional overview**

TPS\_ManifestSpecification [\[1\]](#page-6-3).

cation.

This document defines primitive [CppImplementationDataType](#page-16-1)s that can be used in [ServiceInterface](#page-19-0) descriptions provided in ARXML as defined in

The definition of common used [CppImplementationDataType](#page-16-1)s increases the portability of applications and prevents from re-defining the same types for each appli-

5 of 28 Document ID 875: AUTOSAR\_SWS\_AdaptivePlatformTypes

Platform

<span id="page-5-0"></span>**2 Acronyms and Abbreviations**

are not included in the [\[2,](#page-6-4) AUTOSAR glossary].

2's complement method of signed number representation.

**Terms: Description:**

The glossary below includes acronyms and abbreviations used in this document that

6 of 28 Document ID 875: AUTOSAR\_SWS\_AdaptivePlatformTypes

Platform

<span id="page-6-0"></span>**3 Related documentation**

AUTOSAR\_TPS\_ManifestSpecification

<span id="page-6-5"></span>[3] Specification of Communication Management

<span id="page-6-8"></span>[6] Specification of Adaptive Platform Core AUTOSAR\_SWS\_AdaptivePlatformCore

AUTOSAR\_SWS\_CommunicationManagement

<span id="page-6-6"></span>[4] General Requirements specific to Adaptive Platform

tion of primitive datatypes that are presented in this document.

<span id="page-6-3"></span>[1] Specification of Manifest

AUTOSAR\_TR\_Glossary

AUTOSAR\_RS\_General

<span id="page-6-2"></span>**3.2 Related specification**

rules for model artifacts.

<http://www.iso.org>

<span id="page-6-4"></span>[2] Glossary

<span id="page-6-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-6-7"></span>[5] ISO/IEC 14882:2014, Information technology – Programming languages – C++

The TPS Manifest specification [\[1\]](#page-6-3) defines the meta-model that is used for the descrip-

The specification SWS CommunicationManagement [\[3\]](#page-6-5) defines the language binding

7 of 28 Document ID 875: AUTOSAR\_SWS\_AdaptivePlatformTypes

Platform

<span id="page-7-0"></span>**4 Constraints and assumptions**

<span id="page-7-2"></span>**4.2 Applicability to car domains**

8 of 28 Document ID 875: AUTOSAR\_SWS\_AdaptivePlatformTypes

<span id="page-7-1"></span>**4.1 Limitations**

No limitations known.

No restrictions to applicability.

Platform

<span id="page-8-0"></span>**5 Dependencies to other Functional Clusters**

cationManagement [\[3\]](#page-6-5).

This document is dependent on the language binding rules defined in SWS Communi-

9 of 28 Document ID 875: AUTOSAR\_SWS\_AdaptivePlatformTypes

Platform

<span id="page-9-0"></span>**6 Requirements Tracing**

quirements document [\[4\]](#page-6-6).

a given requirement.

Requirements against this document are exclusively stated in the corresponding re-

The following table references the requirements specified in the corresponding requirements document and provides information about individual specification items that fulfill

10 of 28 Document ID 875: AUTOSAR\_SWS\_AdaptivePlatformTypes

Platform

[\[SWS\\_APT\\_00001\]](#page-12-4) [\[SWS\\_APT\\_00004\]](#page-12-5) [\[SWS\\_APT\\_00007\]](#page-12-6) [\[SWS\\_APT\\_00010\]](#page-13-3) [\[SWS\\_APT\\_00022\]](#page-13-4) [\[SWS\\_APT\\_00025\]](#page-14-3) [\[SWS\\_APT\\_00028\]](#page-14-4) [\[SWS\\_APT\\_00031\]](#page-14-5) [\[SWS\\_APT\\_00043\]](#page-15-3) [\[SWS\\_APT\\_00046\]](#page-15-4)

[\[SWS\\_APT\\_00049\]](#page-11-3)

**Table 6.1: RequirementsTracing**

11 of 28 Document ID 875: AUTOSAR\_SWS\_AdaptivePlatformTypes

**Requirement Description Satisfied by**

support source code portability for AUTOSAR Adaptive applications.

<span id="page-10-0"></span>**[RS\_AP\_00111]** The AUTOSAR Adaptive Platform shall

Platform

<span id="page-11-0"></span>**7 Functional specification**

SWS\_CommunicationManagement [\[3\]](#page-6-5).

clusters as part of their public interfaces.

**<STD-CPP-IMPLEMENTATION-DATA-TYPE> <SHORT-NAME>**bool**</SHORT-NAME> <CATEGORY>**VALUE**</CATEGORY>**

**</STD-CPP-IMPLEMENTATION-DATA-TYPE>**

C++ sizeof(bool) is implementation-defined.

corresponding data type definition.

**datatypes**

mapping to C++ datatypes.

<span id="page-11-2"></span>**7.1.1 Bool**

<span id="page-11-1"></span>**7.1 Primitive ImplementationDataTypes and their mapping to C++**

This chapter describes diverse primitive [StdCppImplementationDataType](#page-20-0)s that are predefined by AUTOSAR for the usage in the Adaptive Platform and defines their

The mapping of a primitive [StdCppImplementationDataType](#page-20-0) that is used in a [ServiceInterface](#page-19-0) to a C++ datatype is defined in

Please note that [RS\_AP\_00114] in [\[4\]](#page-6-6) defines that interfaces of AUTOSAR Adaptive platform are designed to be compatible with C++14 [\[5\]](#page-6-7) but at the same time it is allowed to use newer C++ versions like C++17. In addition the Adaptive Core document [\[6\]](#page-6-8) defines common classes and functionality that is used by multiple AUTOSAR functional

<span id="page-11-3"></span>**[SWS\_APT\_00049] primitive Implementation Data Type** *bool* dThe primitive Implementation Data Type *bool* is defined by the [StdCppImplementationDataType](#page-20-0) with

**Listing 7.1: Boolean ImplementationDataType**

The *bool* [StdCppImplementationDataType](#page-20-0) will be mapped to the bool-type in C++, that is capable of holding one of the two values: true or false. Please note that in

Please note that according to [TPS\_MANI\_01177] if the [typeEmitter](#page-16-2) is set to any value other than TYPE\_EMITTER\_ARA, the ARA generator shall not generate the

12 of 28 Document ID 875: AUTOSAR\_SWS\_AdaptivePlatformTypes

the [category](#page-18-0) VALUE and the [shortName](#page-19-1) bool.c*[\(RS\\_AP\\_00111\)](#page-10-0)*

**<TYPE-EMITTER>**FUNDAMENTAL\_TYPE**</TYPE-EMITTER>**

Platform

<span id="page-12-4"></span>**[SWS\_APT\_00001] primitive Implementation Data Type** *int8\_t* dThe signed integer type of 8 bits is defined by the [StdCppImplementationDataType](#page-20-0) with the [cate-](#page-18-0)

**Listing 7.2: int8\_t StdCppImplementationDataType**

The *int8\_t* [StdCppImplementationDataType](#page-20-0) will be mapped to int8\_t of the C++

<span id="page-12-5"></span>**[SWS\_APT\_00004] primitive Implementation Data Type** *int16\_t* dThe signed integer type of 16 bits is defined by the [StdCppImplementationDataType](#page-20-0) with the

**Listing 7.3: int16\_t StdCppImplementationDataType**

The *int16\_t* [StdCppImplementationDataType](#page-20-0) will be mapped to int16\_t of the C++

<span id="page-12-6"></span>**[SWS\_APT\_00007] primitive Implementation Data Type** *int32\_t* dThe signed integer type of 32 bits is defined by the [StdCppImplementationDataType](#page-20-0) with the

13 of 28 Document ID 875: AUTOSAR\_SWS\_AdaptivePlatformTypes

[category](#page-18-0) VALUE and the [shortName](#page-19-1) int16\_t.c*[\(RS\\_AP\\_00111\)](#page-10-0)*

[category](#page-18-0) VALUE and the [shortName](#page-19-1) int32\_t.c*[\(RS\\_AP\\_00111\)](#page-10-0)*

[gory](#page-18-0) VALUE and the [shortName](#page-19-1) int8\_t.c*[\(RS\\_AP\\_00111\)](#page-10-0)*

**<STD-CPP-IMPLEMENTATION-DATA-TYPE> <SHORT-NAME>**int8\_t**</SHORT-NAME> <CATEGORY>**VALUE**</CATEGORY>**

standard library with width of exactly 8 bit.

**<STD-CPP-IMPLEMENTATION-DATA-TYPE> <SHORT-NAME>**int16\_t**</SHORT-NAME>**

standard library with width of exactly 16 bit.

**<HEADER-FILE>**cstdint**</HEADER-FILE> </STD-CPP-IMPLEMENTATION-DATA-TYPE>**

**<CATEGORY>**VALUE**</CATEGORY>**

**<HEADER-FILE>**cstdint**</HEADER-FILE> </STD-CPP-IMPLEMENTATION-DATA-TYPE>**

<span id="page-12-0"></span>**7.1.2 Signed Integer**

<span id="page-12-1"></span>**7.1.2.1 int8\_t**

<span id="page-12-2"></span>**7.1.2.2 int16\_t**

<span id="page-12-3"></span>**7.1.2.3 int32\_t**

Platform

**<STD-CPP-IMPLEMENTATION-DATA-TYPE> <SHORT-NAME>**int32\_t**</SHORT-NAME>**

standard library with width of exactly 32 bit.

**<STD-CPP-IMPLEMENTATION-DATA-TYPE> <SHORT-NAME>**int64\_t**</SHORT-NAME>**

standard library with width of exactly 64 bit.

**<STD-CPP-IMPLEMENTATION-DATA-TYPE> <SHORT-NAME>**uint8\_t**</SHORT-NAME>**

**<HEADER-FILE>**cstdint**</HEADER-FILE> </STD-CPP-IMPLEMENTATION-DATA-TYPE>**

**<CATEGORY>**VALUE**</CATEGORY>**

standard library with width of exactly 8 bit.

<span id="page-13-1"></span>**7.1.3 Unsigned Integer**

<span id="page-13-2"></span>**7.1.3.1 uint8\_t**

**<HEADER-FILE>**cstdint**</HEADER-FILE> </STD-CPP-IMPLEMENTATION-DATA-TYPE>**

**<CATEGORY>**VALUE**</CATEGORY>**

<span id="page-13-0"></span>**7.1.2.4 int64\_t**

**<HEADER-FILE>**cstdint**</HEADER-FILE> </STD-CPP-IMPLEMENTATION-DATA-TYPE>**

**Listing 7.4: int32\_t StdCppImplementationDataType**

The *int32\_t* [StdCppImplementationDataType](#page-20-0) will be mapped to int32\_t of the C++

<span id="page-13-3"></span>**[SWS\_APT\_00010] primitive Implementation Data Type** *int64\_t* dThe signed integer type of 64 bits is defined by the [StdCppImplementationDataType](#page-20-0) with the

**Listing 7.5: int64\_t StdCppImplementationDataType**

The *int64\_t* [StdCppImplementationDataType](#page-20-0) will be mapped to int64\_t of the C++

<span id="page-13-4"></span>**[SWS\_APT\_00022] primitive Implementation Data Type** *uint8\_t* dThe unsigned integer type of 8 bits is defined by the [StdCppImplementationDataType](#page-20-0) with the

**Listing 7.6: uint8\_t StdCppImplementationDataType**

The *uint8\_t* [StdCppImplementationDataType](#page-20-0) will be mapped to uint8\_t of the C++

14 of 28 Document ID 875: AUTOSAR\_SWS\_AdaptivePlatformTypes

[category](#page-18-0) VALUE and the [shortName](#page-19-1) int64\_t.c*[\(RS\\_AP\\_00111\)](#page-10-0)*

[category](#page-18-0) VALUE and the [shortName](#page-19-1) uint8\_t.c*[\(RS\\_AP\\_00111\)](#page-10-0)*

**<CATEGORY>**VALUE**</CATEGORY>**

Platform

<span id="page-14-3"></span>**[SWS\_APT\_00025] primitive Implementation Data Type** *uint16\_t* dThe unsigned integer type of 16 bits is defined by the [StdCppImplementationDataType](#page-20-0) with the

**Listing 7.7: uint16\_t StdCppImplementationDataType**

The *uint16\_t* [StdCppImplementationDataType](#page-20-0) will be mapped to uint16\_t of the

<span id="page-14-4"></span>**[SWS\_APT\_00028] primitive Implementation Data Type** *uint32\_t* dThe unsigned integer type of 32 bits is defined by the [StdCppImplementationDataType](#page-20-0) with the

**Listing 7.8: uint32\_t StdCppImplementationDataType**

The *uint32\_t* [StdCppImplementationDataType](#page-20-0) will be mapped to uint32\_t of the

<span id="page-14-5"></span>**[SWS\_APT\_00031] primitive Implementation Data Type** *uint64\_t* dThe unsigned integer type of 64 bits is defined by the [StdCppImplementationDataType](#page-20-0) with the

**Listing 7.9: uint64\_t StdCppImplementationDataType**

The *uint64\_t* [StdCppImplementationDataType](#page-20-0) will be mapped to uint64\_t of the

15 of 28 Document ID 875: AUTOSAR\_SWS\_AdaptivePlatformTypes

[category](#page-18-0) VALUE and the [shortName](#page-19-1) uint16\_t.c*[\(RS\\_AP\\_00111\)](#page-10-0)*

[category](#page-18-0) VALUE and the [shortName](#page-19-1) uint32\_t.c*[\(RS\\_AP\\_00111\)](#page-10-0)*

[category](#page-18-0) VALUE and the [shortName](#page-19-1) uint64\_t.c*[\(RS\\_AP\\_00111\)](#page-10-0)*

**<STD-CPP-IMPLEMENTATION-DATA-TYPE> <SHORT-NAME>**uint16\_t**</SHORT-NAME>**

**<HEADER-FILE>**cstdint**</HEADER-FILE> </STD-CPP-IMPLEMENTATION-DATA-TYPE>**

C++ standard library with width of exactly 16 bit.

**<STD-CPP-IMPLEMENTATION-DATA-TYPE> <SHORT-NAME>**uint32\_t**</SHORT-NAME>**

**<HEADER-FILE>**cstdint**</HEADER-FILE> </STD-CPP-IMPLEMENTATION-DATA-TYPE>**

C++ standard library with width of exactly 32 bit.

**<STD-CPP-IMPLEMENTATION-DATA-TYPE> <SHORT-NAME>**uint64\_t**</SHORT-NAME>**

**<HEADER-FILE>**cstdint**</HEADER-FILE> </STD-CPP-IMPLEMENTATION-DATA-TYPE>**

C++ standard library with width of exactly 64 bit.

**<CATEGORY>**VALUE**</CATEGORY>**

**<CATEGORY>**VALUE**</CATEGORY>**

**<CATEGORY>**VALUE**</CATEGORY>**

<span id="page-14-0"></span>**7.1.3.2 uint16\_t**

<span id="page-14-1"></span>**7.1.3.3 uint32\_t**

<span id="page-14-2"></span>**7.1.3.4 uint64\_t**

Platform

<span id="page-15-3"></span>**[SWS\_APT\_00043] primitive Implementation Data Type** *float* dThe single precision floating point type is defined by the [StdCppImplementationDataType](#page-20-0) with the

**Listing 7.10: float StdCppImplementationDataType**

The *float* [StdCppImplementationDataType](#page-20-0) will be mapped in C++ to float that

Please note that according to [TPS\_MANI\_01177] if the [typeEmitter](#page-16-2) is set to any value other than TYPE\_EMITTER\_ARA, the ARA generator shall not generate the

<span id="page-15-4"></span>**[SWS\_APT\_00046] primitive Implementation Data Type** *double* dThe double precision floating point type is defined by the [StdCppImplementationDataType](#page-20-0) with

**Listing 7.11: double StdCppImplementationDataType**

The *double* [StdCppImplementationDataType](#page-20-0) will be mapped in C++ to double

Please note that according to [TPS\_MANI\_01177] if the [typeEmitter](#page-16-2) is set to any value other than TYPE\_EMITTER\_ARA, the ARA generator shall not generate the

16 of 28 Document ID 875: AUTOSAR\_SWS\_AdaptivePlatformTypes

the [category](#page-18-0) VALUE and the [shortName](#page-19-1) double.c*[\(RS\\_AP\\_00111\)](#page-10-0)*

**<TYPE-EMITTER>**FUNDAMENTAL\_TYPE**</TYPE-EMITTER>**

[category](#page-18-0) VALUE and the [shortName](#page-19-1) float.c*[\(RS\\_AP\\_00111\)](#page-10-0)*

**<TYPE-EMITTER>**FUNDAMENTAL\_TYPE**</TYPE-EMITTER>**

**<STD-CPP-IMPLEMENTATION-DATA-TYPE> <SHORT-NAME>**float**</SHORT-NAME> <CATEGORY>**VALUE**</CATEGORY>**

**</STD-CPP-IMPLEMENTATION-DATA-TYPE>**

<span id="page-15-0"></span>**7.1.4 Floating point types**

is the 32 bit floating point type.

<span id="page-15-2"></span>**7.1.4.2 double**

corresponding data type definition.

**<STD-CPP-IMPLEMENTATION-DATA-TYPE> <SHORT-NAME>**double**</SHORT-NAME> <CATEGORY>**VALUE**</CATEGORY>**

**</STD-CPP-IMPLEMENTATION-DATA-TYPE>**

that is the 64 bit floating point type.

corresponding data type definition.

<span id="page-15-1"></span>**7.1.4.1 float**

Platform

enclosing CppImplementationDataType has array

namespace for the enclosing CppImplementationData

CppImplementationDataType is contributed to the

0..1 ref This reference shall be defined to define a type reference

<span id="page-16-0"></span>**A Mentioned Manifest Elements**

*Class CppImplementationDataType* (abstract)

<span id="page-16-1"></span>C++ language binding **Tags:**atp.Status=draft

*Attribute Type Mult. Kind Note*

CppImplementation DataTypeElement

typeReference [CppImplementation](#page-16-1) [DataType](#page-16-1)

*Aggregated by* ARPackage.element

namespace (ordered)

subElement (ordered)

template Argument (ordered)

directly in the scope of describing specific meta-model semantics.

*Subclasses* CustomCppImplementationDataType, [StdCppImplementationDataType](#page-20-0)

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::CppImplementationDataType

*[Identifiable](#page-17-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-18-1)*

*Note* This meta-class represents the way to specify a reusable data type definition taken as a the basis for a

*Base ARElement*, *ARObject*, *AbstractImplementationDataType*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *AutosarDataType*, *CollectableElement*, *CppImplementationDataTypeContextTarget*,

arraySize PositiveInteger 0..1 attr This attribute can be used to specify the array size if the

headerFile String 0..1 attr Configuration of the Header File with the custom class

<span id="page-16-2"></span>typeEmitter NameToken 0..1 attr This attribute can be taken to control how the respective

**Table A.1: CppImplementationDataType**

17 of 28 Document ID 875: AUTOSAR\_SWS\_AdaptivePlatformTypes

semantics.

atp.Status=draft

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

**Tags:**atp.Status=draft

of template arguments **Tags:**atp.Status=draft

language binding. **Tags:**atp.Status=draft

(a.k.a. typedef). **Tags:**atp.Status=draft

declaration.

**Tags:**

SymbolProps \* aggr This aggregation allows for the definition an own

Type.

CppTemplateArgument \* aggr This aggregation allows for the specification of properties

**Stereotypes:** atpVariation

vh.latestBindingTime=preCompileTime

\* aggr This represents the collection of sub-elements of the enclosing CppImplementationDataType

Platform

*Class Identifiable* (abstract)

*Base ARObject*, *MultilanguageReferrable*, *[Referrable](#page-18-1)*

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

description. In particular, Identifiables might contain Identifiables.

*Note* Instances of this class can be referred to by their identifier (within the namespace borders). In addition to

*Subclasses* ARPackage, *AbstractDoIpLogicAddressProps*, *AbstractEvent*, *AbstractImplementationDataTypeElement*,

adminData AdminData 0..1 aggr This represents the administrative data for the identifiable

5

18 of 28 Document ID 875: AUTOSAR\_SWS\_AdaptivePlatformTypes

object.

**Tags:**

**Stereotypes:** atpSplitable

atp.Splitkey=adminData xml.sequenceOffset=-40

<span id="page-17-0"></span>this, Identifiables are objects which contribute significantly to the overall structure of an AUTOSAR

*AbstractSecurityEventFilter*, *AbstractSecurityIdsmInstanceFilter*, *AbstractServiceInstance*, *Abstract SignalBasedToISignalTriggeringMapping*, AdaptiveSwcInternalBehavior, ApApplicationEndpoint, ApplicationEndpoint, ApplicationError, ArtifactChecksum, ArtifactLocator, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpFeature*, AutosarOperationArgumentInstance, AutosarVariableInstance, *BuildAction Entity*, BuildActionEnvironment, Chapter, CheckpointTransition, ClassContentConditional, ClientId Definition, ClientServerOperation, Code, *CollectableElement*, ComManagementMapping, *Comm ConnectorPort*, *CommunicationConnector*, *CommunicationController*, Compiler, ConsistencyNeeds, ConsumedEventGroup, CouplingPort, *CouplingPortStructuralElement*, CryptoCertificate, CryptoKeySlot, CryptoProvider, *CryptoServiceMapping*, DataPrototypeGroup, DataTransformation, DdsDomainRange, DependencyOnArtifact, DeterministicClientResourceNeeds, *DiagEventDebounceAlgorithm*, Diagnostic ConnectedIndicator, DiagnosticDataElement, DiagnosticDebounceAlgorithmProps, DiagnosticFunction InhibitSource, DiagnosticParameterElement, *DiagnosticRoutineSubfunction*, DltApplication, DltArgument, DltMessage, DoIpInterface, DoIpLogicAddress, DoIpRoutingActivation, E2EProfileConfiguration, End2 EndEventProtectionProps, End2EndMethodProtectionProps, EndToEndProtection, EthernetWakeup SleepOnDatalineConfig, EventHandler, EventMapping, ExclusiveArea, *ExecutableEntity*, *ExecutionTime*, FMAttributeDef, FMFeatureMapAssertion, FMFeatureMapCondition, FMFeatureMapElement, FMFeature Relation, FMFeatureRestriction, FMFeatureSelection, FieldMapping, FireAndForgetMethodMapping, FlexrayArTpNode, FlexrayTpPduPool, *FrameTriggering*, GeneralParameter, GlobalSupervision, Global TimeGateway, *GlobalTimeMaster*, *GlobalTimeSlave*, *HealthChannel*, *HeapUsage*, HwAttributeDef, Hw AttributeLiteralDef, HwPin, HwPinGroup, IPSecRule, IPv6ExtHeaderFilterList, ISignalToIPduMapping, I SignalTriggering, *IdentCaption*, InternalTriggeringPoint, Keyword, LifeCycleState, Linker, MacMulticast Group, MacSecKayParticipant, McDataInstance, MemorySection, MemoryUsage, MethodMapping, ModeDeclaration, ModeDeclarationMapping, ModeSwitchPoint, NetworkEndpoint, *NmCluster*, *NmNode*, *PackageableElement*, ParameterAccess, PduActivationRoutingGroup, PduToFrameMapping, Pdu Triggering, PerInstanceMemory, *PersistencyDeploymentElement*, *PersistencyInterfaceElement*, *Phm Supervision*, *PhysicalChannel*, PortGroup, *PortInterfaceMapping*, PossibleErrorReaction, ProcessTo MachineMapping, Processor, ProcessorCore, PskIdentityToKeySlotMapping, ResourceConsumption, ResourceGroup, RootSwClusterDesignComponentPrototype, RootSwComponentPrototype, RootSw CompositionPrototype, RptComponent, RptContainer, RptExecutableEntity, RptExecutableEntityEvent, RptExecutionContext, RptProfile, RptServicePoint, RunnableEntityGroup, *SdgAttribute*, SdgClass, Sec OcJobMapping, SecOcJobRequirement, SecureCommunicationAuthenticationProps, *Secure CommunicationDeployment*, SecureCommunicationFreshnessProps, SecurityEventContextProps, *ServiceEventDeployment*, *ServiceFieldDeployment*, ServiceInterfaceElementSecureComConfig, *Service MethodDeployment*, *ServiceNeeds*, SignalServiceTranslationEventProps, SignalServiceTranslation Props, SocketAddress, SoftwarePackageStep, SomeipEventGroup, SomeipProvidedEventGroup, SomeipTpChannel, *SpecElementReference*, *StackUsage*, *StateManagementActionItem*, State ManagementActionList, StateManagementStateNotification, *StateManagementStateRequest*, Static SocketConnection, StructuredReq, SupervisionCheckpoint, SupervisionMode, SupervisionMode Condition, SwGenericAxisParamType, SwServiceArg, SwcServiceDependency, SystemMapping, *Time BaseResource*, *TimingClock*, TimingClockSyncAccuracy, TimingCondition, *TimingConstraint*, *Timing Description*, TimingExtensionResource, TimingModeInstance, TlsCryptoCipherSuite, TlsCryptoCipher SuiteProps, TlsJobMapping, Topic1, TpAddress, TraceableTable, TraceableText, *TracedFailure*, *TransformationProps*, TransformationTechnology, Trigger, UcmDescription, UcmRetryStrategy, Ucm Step, VariableAccess, VariationPointProxy, VehicleRolloutStep, ViewMap, VlanConfig, WaitPoint

Platform

model element (e.g. the ECU Configuration Parameter Values). These are not intended as documentation but

of the Identifiable. It affects the expected existence of attributes and the applicability of constraints.

description what the object in question is about. It is only one paragraph! Desc is intended to be collected into overview tables. This property helps a human reader to

More elaborate documentation, (in particular how the object is built or used) should go to "introduction".

unique identifier for an instance of a meta-class. The values of this attribute should be globally unique strings prefixed by the type of identifier. For example, to include a DCE UUID as defined by The Open Group, the UUID would be preceded by "DCE:". The values of this attribute may be used to support merging of different AUTOSAR models. The form of the UUID (Universally Unique Identifier) is taken from a standard defined by the Open Group (was Open Software Foundation). This standard is widely used, including by Microsoft for COM (GUIDs) and by many companies for DCE, which is based on CORBA. The method for generating these 128-bit IDs is published in the standard and the effectiveness and uniqueness of the IDs is not in practice disputed. If the id namespace is

question is built or is used. Therefore it is a

omitted, DCE is assumed. An example is

manage the timestamp. **Tags:**xml.attribute=true

"DCE:2fac1234-31f8-11b4-a222-08002b34c003". The uuid attribute has no semantic meaning for an AUTOSAR model and there is no requirement for AUTOSAR tools to

are mere design notes. **Tags:**xml.sequenceOffset=-25

**Tags:**xml.sequenceOffset=-50

identify the object in question.

**Tags:**xml.sequenceOffset=-60

**Tags:**xml.sequenceOffset=-30

DocumentationBlock.

0..1 aggr This represents a general but brief (one paragraph)

4

annotation Annotation \* aggr Possibility to provide additional notes while defining a

<span id="page-18-0"></span>category CategoryString 0..1 attr The category is a keyword that specializes the semantics

introduction DocumentationBlock 0..1 aggr This represents more information about how the object in

<span id="page-18-1"></span>**Table A.2: Identifiable**

*Note* Instances of this class can be referred to by their identifier (while adhering to namespace borders).

5

19 of 28 Document ID 875: AUTOSAR\_SWS\_AdaptivePlatformTypes

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

uuid String 0..1 attr The purpose of this attribute is to provide a globally

*Class Identifiable* (abstract)

desc MultiLanguageOverview Paragraph

*Class Referrable* (abstract)

*Base ARObject*

Platform

needs to be unique within its context and is intended for humans but even more for technical reference.

**Stereotypes:** atpIdentityContributor

composed of several shortNameFragments.

xml.enforceMinMultiplicity=true xml.sequenceOffset=-100

**Tags:**xml.sequenceOffset=-90

context of a ServiceInterface.

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=blueprintDerivationTime

vh.latestBindingTime=blueprintDerivationTime

atp.Splitkey=event.shortName, event.variationPoint.short

atp.Splitkey=field.shortName, field.variationPoint.short

4

VariableAccess, CouplingPortTrafficClassAssignment, *CppImplementationDataTypeContextTarget*, *DiagnosticEnvModeElement*, EthernetPriorityRegeneration, ExclusiveAreaNestingOrder, *HwDescription Entity*, *ImplementationProps*, ModeTransition, *MultilanguageReferrable*, NmNetworkHandle, Pnc MappingIdent, *SingleLanguageReferrable*, SoConIPduIdentifier, SocketConnectionBundle, Someip

**Tags:**

ShortNameFragment \* aggr This specifies how the Referrable.shortName is

<span id="page-19-0"></span>**Table A.3: Referrable**

*Note* This represents the ability to define a PortInterface that consists of a heterogeneous collection of

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *[Identifiable](#page-17-0)*, *MultilanguageReferrable*, *PackageableElement*, *PortInterface*, *[Referrable](#page-18-1)*

event VariableDataPrototype \* aggr This represents the collection of events defined in the

field Field \* aggr This represents the collection of fields defined in the

majorVersion PositiveInteger 0..1 attr Major version of the service contract.

**Tags:**

Label

**Tags:**

Label

**Tags:**

5

20 of 28 Document ID 875: AUTOSAR\_SWS\_AdaptivePlatformTypes

atp.Status=draft

atp.Status=draft

atp.Status=draft xml.sequenceOffset=10

xml.sequenceOffset=40

xml.sequenceOffset=30

context of a ServiceInterface.

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface

atp.recommendedPackage=ServiceInterfaces

*Subclasses AtpDefinition*, BswDistinguishedPartition, *BswModuleCallPoint*, BswModuleClientServerEntry, Bsw

<span id="page-19-1"></span>shortName Identifier 1 attr This specifies an identifying shortName for the object. It

RequiredEventGroup, TimeSyncServerConfiguration, TpConnectionIdent

*Class Referrable* (abstract)

*Class* **ServiceInterface**

**Tags:**

*Aggregated by* ARPackage.element

atp.Status=draft

shortName Fragment

*Attribute Type Mult. Kind Note*

methods, events and fields.

*Attribute Type Mult. Kind Note*

Platform

context of a ServiceInterface.

**Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=method.shortName, method.variation

vh.latestBindingTime=blueprintDerivationTime

4

method ClientServerOperation \* aggr This represents the collection of methods defined in the

trigger Trigger \* aggr This represents the collection of triggers defined in the

<span id="page-20-0"></span>**Table A.4: ServiceInterface**

*Note* This meta-class represents the way to specify a data type definition that is taken as the basis for a C++

*Base ARElement*, *ARObject*, *AbstractImplementationDataType*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*,

**Table A.5: StdCppImplementationDataType**

21 of 28 Document ID 875: AUTOSAR\_SWS\_AdaptivePlatformTypes

*TypeContextTarget*, *[Identifiable](#page-17-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-18-1)*

*AtpType*, *AutosarDataType*, *CollectableElement*, *[CppImplementationDataType](#page-16-1)*, *CppImplementationData*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::CppImplementationDataType

language binding to a C++ Standard Library feature.

atp.recommendedPackage=CppImplementationDataTypes

minorVersion PositiveInteger 0..1 attr Minor version of the service contract.

**Tags:**

**Tags:**

**Tags:**

Point.shortLabel atp.Status=draft

atp.Status=draft xml.sequenceOffset=20

Point.shortLabel atp.Status=draft

xml.sequenceOffset=60

xml.sequenceOffset=50

context of a ServiceInterface.

**Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=trigger.shortName, trigger.variation

vh.latestBindingTime=blueprintDerivationTime

*Class* **ServiceInterface**

*Class* **StdCppImplementationDataType**

atp.Status=draft

*Attribute Type Mult. Kind Note* – – – – –

**Tags:**

*Aggregated by* ARPackage.element

Platform

<span id="page-21-0"></span>**B History of Specification Items**

<span id="page-21-2"></span>**B.1.1 Added Traceables in 17-10**

[SWS\_APT\_00002] SwBaseType *sint8*

[SWS\_APT\_00005] SwBaseType *sint16*

[SWS\_APT\_00008] SwBaseType *sint32*

[SWS\_APT\_00011] SwBaseType *sint64*

[SWS\_APT\_00014] SwBaseType *sint8\_least*

[SWS\_APT\_00017] SwBaseType *sint16\_least*

[SWS\_APT\_00020] SwBaseType *sint32\_least*

[SWS\_APT\_00023] SwBaseType *uint8*

[SWS\_APT\_00026] SwBaseType *uint16*

[SWS\_APT\_00029] SwBaseType *uint32*

[SWS\_APT\_00032] SwBaseType *uint64*

**Number Heading**

**according to AUTOSAR Release 17-10**

[\[SWS\\_APT\\_00001\]](#page-12-4) primitive Implementation Data Type *sint8*

[SWS\_APT\_00003] Platform specific settings in SwBaseType *sint8* [\[SWS\\_APT\\_00004\]](#page-12-5) primitive Implementation Data Type *sint16*

[SWS\_APT\_00006] Platform specific settings in SwBaseType *sint16*

[SWS\_APT\_00009] Platform specific settings in SwBaseType *sint32*

[SWS\_APT\_00012] Platform specific settings in SwBaseType *sint64* [SWS\_APT\_00013] primitive Implementation Data Type *sint8\_least*

[SWS\_APT\_00015] Platform specific settings in SwBaseType *sint8\_least* [SWS\_APT\_00016] primitive Implementation Data Type *sint16\_least*

[SWS\_APT\_00018] Platform specific settings in SwBaseType *sint16\_least*

[SWS\_APT\_00021] Platform specific settings in SwBaseType *sint32\_least*

[SWS\_APT\_00019] primitive Implementation Data Type *sint32\_least*

[SWS\_APT\_00024] Platform specific settings in SwBaseType *uint8* [\[SWS\\_APT\\_00025\]](#page-14-3) primitive Implementation Data Type *uint16*

[SWS\_APT\_00027] Platform specific settings in SwBaseType *uint16*

[SWS\_APT\_00030] Platform specific settings in SwBaseType *uint32*

5

22 of 28 Document ID 875: AUTOSAR\_SWS\_AdaptivePlatformTypes

[\[SWS\\_APT\\_00028\]](#page-14-4) primitive Implementation Data Type *uint32*

[\[SWS\\_APT\\_00031\]](#page-14-5) primitive Implementation Data Type *uint64*

[\[SWS\\_APT\\_00022\]](#page-13-4) primitive Implementation Data Type *uint8*

[\[SWS\\_APT\\_00007\]](#page-12-6) primitive Implementation Data Type *sint32*

[\[SWS\\_APT\\_00010\]](#page-13-3) primitive Implementation Data Type *sint64*

<span id="page-21-1"></span>**B.1 Constraint and Specification Item History of this document**

Platform

4

[SWS\_APT\_00033] Platform specific settings in SwBaseType *uint64* [SWS\_APT\_00034] primitive Implementation Data Type *uint8\_least*

[SWS\_APT\_00036] Platform specific settings in SwBaseType *uint8\_least* [SWS\_APT\_00037] primitive Implementation Data Type *uint16\_least*

[SWS\_APT\_00039] Platform specific settings in SwBaseType *uint16\_least*

[SWS\_APT\_00042] Platform specific settings in SwBaseType *uint32\_least*

[SWS\_APT\_00040] primitive Implementation Data Type *uint32\_least*

[SWS\_APT\_00045] Platform specific settings in SwBaseType *float32*

[SWS\_APT\_00048] Platform specific settings in SwBaseType *float64* [\[SWS\\_APT\\_00049\]](#page-11-3) primitive Implementation Data Type *boolean*

[SWS\_APT\_00051] Platform specific settings in SwBaseType *boolean*

**according to AUTOSAR Release 18-03**

**Table B.1: Added Traceables in 17-10**

<span id="page-22-2"></span>**B.2 Constraint and Specification Item History of this document**

23 of 28 Document ID 875: AUTOSAR\_SWS\_AdaptivePlatformTypes

[\[SWS\\_APT\\_00043\]](#page-15-3) primitive Implementation Data Type *float32*

[\[SWS\\_APT\\_00046\]](#page-15-4) primitive Implementation Data Type *float64*

**Number Heading**

[SWS\_APT\_00035] SwBaseType *uint8\_least*

[SWS\_APT\_00038] SwBaseType *uint16\_least*

[SWS\_APT\_00041] SwBaseType *uint32\_least*

[SWS\_APT\_00044] SwBaseType *float32*

[SWS\_APT\_00047] SwBaseType *float64*

[SWS\_APT\_00050] SwBaseType *boolean*

<span id="page-22-0"></span>**B.1.2 Changed Traceables in 17-10**

<span id="page-22-1"></span>**B.1.3 Deleted Traceables in 17-10**

<span id="page-22-3"></span>**B.2.1 Added Traceables in 18-03**

none

none

none

Platform

<span id="page-23-0"></span>**B.2.2 Changed Traceables in 18-03**

<span id="page-23-1"></span>**B.2.3 Deleted Traceables in 18-03**

<span id="page-23-3"></span>**B.3.1 Added Traceables in 18-10**

<span id="page-23-4"></span>**B.3.2 Changed Traceables in 18-10**

**Number Heading**

none

none

[SWS\_APT\_00003] Platform specific settings in SwBaseType *sint8*

[SWS\_APT\_00024] Platform specific settings in SwBaseType *uint8*

**according to AUTOSAR Release 18-10**

[\[SWS\\_APT\\_00001\]](#page-12-4) primitive Implementation Data Type *int8\_t* [\[SWS\\_APT\\_00004\]](#page-12-5) primitive Implementation Data Type *int16\_t* [\[SWS\\_APT\\_00007\]](#page-12-6) primitive Implementation Data Type *int32\_t* [\[SWS\\_APT\\_00010\]](#page-13-3) primitive Implementation Data Type *int64\_t* [\[SWS\\_APT\\_00022\]](#page-13-4) primitive Implementation Data Type *uint8\_t* [\[SWS\\_APT\\_00025\]](#page-14-3) primitive Implementation Data Type *uint16\_t* [\[SWS\\_APT\\_00028\]](#page-14-4) primitive Implementation Data Type *uint32\_t* [\[SWS\\_APT\\_00031\]](#page-14-5) primitive Implementation Data Type *uint64\_t* [\[SWS\\_APT\\_00043\]](#page-15-3) primitive Implementation Data Type *float* [\[SWS\\_APT\\_00046\]](#page-15-4) primitive Implementation Data Type *double* [\[SWS\\_APT\\_00049\]](#page-11-3) primitive Implementation Data Type *bool*

[SWS\_APT\_00015] Platform specific settings in SwBaseType *sint8\_least*

[SWS\_APT\_00036] Platform specific settings in SwBaseType *uint8\_least*

**Table B.2: Changed Traceables in 18-03**

<span id="page-23-2"></span>**B.3 Constraint and Specification Item History of this document**

**Table B.3: Changed Traceables in 18-10**

24 of 28 Document ID 875: AUTOSAR\_SWS\_AdaptivePlatformTypes

**Number Heading**

Platform

<span id="page-24-0"></span>**B.3.3 Deleted Traceables in 18-10**

[SWS\_APT\_00002] SwBaseType *sint8*

[SWS\_APT\_00005] SwBaseType *sint16*

[SWS\_APT\_00008] SwBaseType *sint32*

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

[SWS\_APT\_00003] Platform specific settings in SwBaseType *sint8*

[SWS\_APT\_00006] Platform specific settings in SwBaseType *sint16*

[SWS\_APT\_00009] Platform specific settings in SwBaseType *sint32*

[SWS\_APT\_00012] Platform specific settings in SwBaseType *sint64* [SWS\_APT\_00013] primitive Implementation Data Type *sint8\_least*

[SWS\_APT\_00015] Platform specific settings in SwBaseType *sint8\_least* [SWS\_APT\_00016] primitive Implementation Data Type *sint16\_least*

[SWS\_APT\_00018] Platform specific settings in SwBaseType *sint16\_least*

[SWS\_APT\_00021] Platform specific settings in SwBaseType *sint32\_least*

[SWS\_APT\_00019] primitive Implementation Data Type *sint32\_least*

[SWS\_APT\_00024] Platform specific settings in SwBaseType *uint8*

[SWS\_APT\_00027] Platform specific settings in SwBaseType *uint16*

[SWS\_APT\_00030] Platform specific settings in SwBaseType *uint32*

[SWS\_APT\_00033] Platform specific settings in SwBaseType *uint64* [SWS\_APT\_00034] primitive Implementation Data Type *uint8\_least*

[SWS\_APT\_00036] Platform specific settings in SwBaseType *uint8\_least* [SWS\_APT\_00037] primitive Implementation Data Type *uint16\_least*

[SWS\_APT\_00039] Platform specific settings in SwBaseType *uint16\_least*

[SWS\_APT\_00042] Platform specific settings in SwBaseType *uint32\_least*

5

25 of 28 Document ID 875: AUTOSAR\_SWS\_AdaptivePlatformTypes

[SWS\_APT\_00040] primitive Implementation Data Type *uint32\_least*

[SWS\_APT\_00045] Platform specific settings in SwBaseType *float32*

**Number Heading**

Platform

4

**Table B.4: Deleted Traceables in 18-10**

<span id="page-25-0"></span>**B.4 Constraint and Specification Item History of this document**

<span id="page-25-4"></span>**B.5 Constraint and Specification Item History of this document**

26 of 28 Document ID 875: AUTOSAR\_SWS\_AdaptivePlatformTypes

**Number Heading**

[SWS\_APT\_00047] SwBaseType *float64*

[SWS\_APT\_00050] SwBaseType *boolean*

<span id="page-25-1"></span>**B.4.1 Added Traceables in 19-03**

<span id="page-25-2"></span>**B.4.2 Changed Traceables in 19-03**

<span id="page-25-3"></span>**B.4.3 Deleted Traceables in 19-03**

<span id="page-25-5"></span>**B.5.1 Added Traceables in R19-11**

<span id="page-25-6"></span>**B.5.2 Changed Traceables in R19-11**

**according to AUTOSAR R19-11**

none

none

none

none

none

[SWS\_APT\_00048] Platform specific settings in SwBaseType *float64*

[SWS\_APT\_00051] Platform specific settings in SwBaseType *boolean*

**according to AUTOSAR Release 19-03**

Platform

<span id="page-26-0"></span>**B.5.3 Deleted Traceables in R19-11**

<span id="page-26-2"></span>**B.6.1 Added Traceables in R20-11**

<span id="page-26-3"></span>**B.6.2 Changed Traceables in R20-11**

<span id="page-26-4"></span>**B.6.3 Deleted Traceables in R20-11**

<span id="page-26-6"></span>**B.7.1 Added Traceables in R21-11**

<span id="page-26-7"></span>**B.7.2 Changed Traceables in R21-11**

<span id="page-26-8"></span>**B.7.3 Deleted Traceables in R21-11**

**according to AUTOSAR R20-11**

**according to AUTOSAR R21-11**

<span id="page-26-1"></span>**B.6 Constraint and Specification Item History of this document**

<span id="page-26-5"></span>**B.7 Constraint and Specification Item History of this document**

27 of 28 Document ID 875: AUTOSAR\_SWS\_AdaptivePlatformTypes

none

none

none

none

none

none

none

Platform

<span id="page-27-0"></span>**B.8 Constraint and Specification Item History of this document**

28 of 28 Document ID 875: AUTOSAR\_SWS\_AdaptivePlatformTypes

**according to AUTOSAR R22-11**

<span id="page-27-1"></span>**B.8.1 Added Traceables in R22-11**

<span id="page-27-2"></span>**B.8.2 Changed Traceables in R22-11**

<span id="page-27-3"></span>**B.8.3 Deleted Traceables in R22-11**

none

none

none

Platform