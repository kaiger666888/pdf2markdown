• Updated the xml representation of bool and float such that typeEmitter is set to FUNDAMENTAL\_TYPE.

• Changed Document Status from

• minor corrections / clarifications /

CppImplementationDataTypes

• editorial changes;

• No content changes

Final to published

editorial changes;

• Editorial changes

• Initial release

1 of 21 Document ID 875: AUTOSAR\_SWS\_AdaptivePlatformTypes

• Rework to

**Document Title** Specification of Platform Types

**Document Change History**

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R21-11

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

**Document Identification No** 875

for Adaptive Platform

Platform

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 21 Document ID 875: AUTOSAR\_SWS\_AdaptivePlatformTypes

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

Platform

[1 Introduction and functional overview](#page-4-0) 5

[2 Acronyms and Abbreviations](#page-4-1) 5

[3 Related documentation](#page-4-2) 5

[4 Constraints and assumptions](#page-5-1) 6

[5 Dependencies to other Functional Clusters](#page-5-4) 6

[6 Requirements Tracing](#page-5-5) 6

[7 Functional specification](#page-6-0) 7

[A Mentioned Manifest Elements](#page-10-3) 11

[B History of Specification Items](#page-15-0) 16

[to AUTOSAR Release 17-10](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . 16 [B.1.1 Added Traceables in 17-10](#page-15-2) . . . . . . . . . . . . . . . . . . . 16 [B.1.2 Changed Traceables in 17-10](#page-16-0) . . . . . . . . . . . . . . . . . . 17 [B.1.3 Deleted Traceables in 17-10](#page-17-0) . . . . . . . . . . . . . . . . . . 18

[to AUTOSAR Release 18-03](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . 18 [B.2.1 Added Traceables in 18-03](#page-17-2) . . . . . . . . . . . . . . . . . . . 18 [B.2.2 Changed Traceables in 18-03](#page-17-3) . . . . . . . . . . . . . . . . . . 18

[B.1 Constraint and Specification Item History of this document according](#page-15-1)

[B.2 Constraint and Specification Item History of this document according](#page-17-1)

3 of 21 Document ID 875: AUTOSAR\_SWS\_AdaptivePlatformTypes

[7.1 Primitive ImplementationDataTypes and their mapping to C++ datatypes](#page-6-1) 7 [7.1.1 Bool](#page-6-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [7.1.2 Signed Integer](#page-7-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [7.1.2.1 int8\\_t](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [7.1.2.2 int16\\_t](#page-7-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [7.1.2.3 int32\\_t](#page-7-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [7.1.2.4 int64\\_t](#page-8-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [7.1.3 Unsigned Integer](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . 9 [7.1.3.1 uint8\\_t](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [7.1.3.2 uint16\\_t](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . . . 10 [7.1.3.3 uint32\\_t](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . 10 [7.1.3.4 uint64\\_t](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . . 10 [7.1.4 Floating point types](#page-10-0) . . . . . . . . . . . . . . . . . . . . . . . 11 [7.1.4.1 float](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [7.1.4.2 double](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 11

[3.1 Input documents & related standards and norms](#page-4-3) . . . . . . . . . . . . 5 [3.2 Related specification](#page-5-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6

[4.1 Limitations](#page-5-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [4.2 Applicability to car domains](#page-5-3) . . . . . . . . . . . . . . . . . . . . . . . . 6

**Table of Contents**

Platform

[B.2.3 Deleted Traceables in 18-03](#page-17-4) . . . . . . . . . . . . . . . . . . 18

[to AUTOSAR Release 18-10](#page-17-5) . . . . . . . . . . . . . . . . . . . . . . . . 18 [B.3.1 Added Traceables in 18-10](#page-17-6) . . . . . . . . . . . . . . . . . . . 18 [B.3.2 Changed Traceables in 18-10](#page-18-0) . . . . . . . . . . . . . . . . . . 19 [B.3.3 Deleted Traceables in 18-10](#page-18-1) . . . . . . . . . . . . . . . . . . 19

[to AUTOSAR Release 19-03](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . 20 [B.4.1 Added Traceables in 19-03](#page-19-1) . . . . . . . . . . . . . . . . . . . 20 [B.4.2 Changed Traceables in 19-03](#page-19-2) . . . . . . . . . . . . . . . . . . 20 [B.4.3 Deleted Traceables in 19-03](#page-19-3) . . . . . . . . . . . . . . . . . . 20

[to AUTOSAR R19-11](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [B.5.1 Added Traceables in R19-11](#page-20-1) . . . . . . . . . . . . . . . . . . 21 [B.5.2 Changed Traceables in R19-11](#page-20-2) . . . . . . . . . . . . . . . . . 21 [B.5.3 Deleted Traceables in R19-11](#page-20-3) . . . . . . . . . . . . . . . . . 21

[to AUTOSAR R20-11](#page-20-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [B.6.1 Added Traceables in R20-11](#page-20-5) . . . . . . . . . . . . . . . . . . 21 [B.6.2 Changed Traceables in R20-11](#page-20-6) . . . . . . . . . . . . . . . . . 21 [B.6.3 Deleted Traceables in R20-11](#page-20-7) . . . . . . . . . . . . . . . . . 21

[B.3 Constraint and Specification Item History of this document according](#page-17-5)

[B.4 Constraint and Specification Item History of this document according](#page-19-0)

[B.5 Constraint and Specification Item History of this document according](#page-20-0)

[B.6 Constraint and Specification Item History of this document according](#page-20-4)

4 of 21 Document ID 875: AUTOSAR\_SWS\_AdaptivePlatformTypes

Platform

<span id="page-4-0"></span>**1 Introduction and functional overview**

<span id="page-4-1"></span>**2 Acronyms and Abbreviations**

are not included in the [\[2,](#page-4-5) AUTOSAR glossary].

2's complement method of signed number representation.

<span id="page-4-3"></span>**3.1 Input documents & related standards and norms**

**Terms: Description:**

<span id="page-4-2"></span>**3 Related documentation**

AUTOSAR\_TPS\_ManifestSpecification

<span id="page-4-6"></span>[3] Specification of Communication Management

<span id="page-4-9"></span>[6] Specification of Adaptive Platform Core AUTOSAR\_SWS\_AdaptivePlatformCore

AUTOSAR\_SWS\_CommunicationManagement

<span id="page-4-7"></span>[4] General Requirements specific to Adaptive Platform

<span id="page-4-4"></span>[1] Specification of Manifest

AUTOSAR\_TR\_Glossary

AUTOSAR\_RS\_General

<http://www.iso.org>

<span id="page-4-5"></span>[2] Glossary

TPS\_ManifestSpecification [\[1\]](#page-4-4).

cation.

This document defines primitive [CppImplementationDataType](#page-11-0)s that can be used in [ServiceInterface](#page-14-0) descriptions provided in ARXML as defined in

The definition of common used [CppImplementationDataType](#page-11-0)s increases the portability of applications and prevents from re-defining the same types for each appli-

The glossary below includes acronyms and abbreviations used in this document that

<span id="page-4-8"></span>[5] ISO/IEC 14882:2014, Information technology – Programming languages – C++

5 of 21 Document ID 875: AUTOSAR\_SWS\_AdaptivePlatformTypes

Platform

The TPS Manifest specification [\[1\]](#page-4-4) defines the meta-model that is used for the descrip-

The specification SWS CommunicationManagement [\[3\]](#page-4-6) defines the language binding

tion of primitive datatypes that are presented in this document.

<span id="page-5-4"></span>**5 Dependencies to other Functional Clusters**

This document is dependent on the language binding rules defined in SWS Communi-

Requirements against this document are exclusively stated in the corresponding re-

The following table references the requirements specified in the corresponding requirements document and provides information about individual specification items that fulfill

6 of 21 Document ID 875: AUTOSAR\_SWS\_AdaptivePlatformTypes

<span id="page-5-1"></span>**4 Constraints and assumptions**

<span id="page-5-3"></span>**4.2 Applicability to car domains**

<span id="page-5-5"></span>**6 Requirements Tracing**

<span id="page-5-0"></span>**3.2 Related specification**

rules for model artifacts.

<span id="page-5-2"></span>**4.1 Limitations**

No limitations known.

No restrictions to applicability.

cationManagement [\[3\]](#page-4-6).

quirements document [\[4\]](#page-4-7).

a given requirement.

Platform

[\[SWS\\_APT\\_00001\]](#page-7-4) [\[SWS\\_APT\\_00004\]](#page-7-5) [\[SWS\\_APT\\_00007\]](#page-7-6) [\[SWS\\_APT\\_00010\]](#page-8-3) [\[SWS\\_APT\\_00022\]](#page-8-4) [\[SWS\\_APT\\_00025\]](#page-9-3) [\[SWS\\_APT\\_00028\]](#page-9-4) [\[SWS\\_APT\\_00031\]](#page-9-5) [\[SWS\\_APT\\_00043\]](#page-10-4) [\[SWS\\_APT\\_00046\]](#page-10-5)

[\[SWS\\_APT\\_00049\]](#page-6-3)

**Table 6.1: RequirementsTracing**

<span id="page-6-1"></span>**7.1 Primitive ImplementationDataTypes and their mapping to C++**

This chapter describes diverse primitive [StdCppImplementationDataType](#page-15-3)s that are predefined by AUTOSAR for the usage in the Adaptive Platform and defines their

The mapping of a primitive [StdCppImplementationDataType](#page-15-3) that is used in a [ServiceInterface](#page-14-0) to a C++ datatype is defined in

Please note that [RS\_AP\_00114] in [\[4\]](#page-4-7) defines that interfaces of AUTOSAR Adaptive platform are designed to be compatible with C++14 [\[5\]](#page-4-8) but at the same time it is allowed to use newer C++ versions like C++17. In addition the Adaptive Core document [\[6\]](#page-4-9) defines common classes and functionality that is used by multiple AUTOSAR functional

<span id="page-6-3"></span>**[SWS\_APT\_00049] primitive Implementation Data Type** *bool* dThe primitive Implementation Data Type *bool* is defined by the [StdCppImplementationDataType](#page-15-3) with

**Listing 7.1: Boolean ImplementationDataType**

The *bool* [StdCppImplementationDataType](#page-15-3) will be mapped to the bool-type in C++, that is capable of holding one of the two values: true or false. Please note that in

7 of 21 Document ID 875: AUTOSAR\_SWS\_AdaptivePlatformTypes

the [category](#page-12-0) VALUE and the [shortName](#page-13-0) bool.c*[\(RS\\_AP\\_00111\)](#page-6-4)*

**<TYPE-EMITTER>**FUNDAMENTAL\_TYPE**</TYPE-EMITTER>**

**Requirement Description Satisfied by**

support source code portability for AUTOSAR Adaptive applications.

<span id="page-6-4"></span>**[RS\_AP\_00111]** The AUTOSAR Adaptive Platform shall

<span id="page-6-0"></span>**7 Functional specification**

SWS\_CommunicationManagement [\[3\]](#page-4-6).

clusters as part of their public interfaces.

**<STD-CPP-IMPLEMENTATION-DATA-TYPE> <SHORT-NAME>**bool**</SHORT-NAME> <CATEGORY>**VALUE**</CATEGORY>**

**</STD-CPP-IMPLEMENTATION-DATA-TYPE>**

C++ sizeof(bool) is implementation-defined.

**datatypes**

mapping to C++ datatypes.

<span id="page-6-2"></span>**7.1.1 Bool**

Platform

Please note that according to [TPS\_MANI\_01177] if the [typeEmitter](#page-11-1) is set to any value other than TYPE\_EMITTER\_ARA, the ARA generator shall not generate the

<span id="page-7-4"></span>**[SWS\_APT\_00001] primitive Implementation Data Type** *int8\_t* dThe signed integer type of 8 bits is defined by the [StdCppImplementationDataType](#page-15-3) with the [cate-](#page-12-0)

**Listing 7.2: int8\_t StdCppImplementationDataType**

The *int8\_t* [StdCppImplementationDataType](#page-15-3) will be mapped to int8\_t of the C++

<span id="page-7-5"></span>**[SWS\_APT\_00004] primitive Implementation Data Type** *int16\_t* dThe signed integer type of 16 bits is defined by the [StdCppImplementationDataType](#page-15-3) with the

**Listing 7.3: int16\_t StdCppImplementationDataType**

The *int16\_t* [StdCppImplementationDataType](#page-15-3) will be mapped to int16\_t of the C++

<span id="page-7-6"></span>**[SWS\_APT\_00007] primitive Implementation Data Type** *int32\_t* dThe signed integer type of 32 bits is defined by the [StdCppImplementationDataType](#page-15-3) with the

8 of 21 Document ID 875: AUTOSAR\_SWS\_AdaptivePlatformTypes

[category](#page-12-0) VALUE and the [shortName](#page-13-0) int16\_t.c*[\(RS\\_AP\\_00111\)](#page-6-4)*

[category](#page-12-0) VALUE and the [shortName](#page-13-0) int32\_t.c*[\(RS\\_AP\\_00111\)](#page-6-4)*

[gory](#page-12-0) VALUE and the [shortName](#page-13-0) int8\_t.c*[\(RS\\_AP\\_00111\)](#page-6-4)*

**<STD-CPP-IMPLEMENTATION-DATA-TYPE> <SHORT-NAME>**int8\_t**</SHORT-NAME> <CATEGORY>**VALUE**</CATEGORY>**

standard library with width of exactly 8 bit.

**<STD-CPP-IMPLEMENTATION-DATA-TYPE> <SHORT-NAME>**int16\_t**</SHORT-NAME>**

standard library with width of exactly 16 bit.

**<HEADER-FILE>**cstdint**</HEADER-FILE> </STD-CPP-IMPLEMENTATION-DATA-TYPE>**

**<CATEGORY>**VALUE**</CATEGORY>**

**<HEADER-FILE>**cstdint**</HEADER-FILE> </STD-CPP-IMPLEMENTATION-DATA-TYPE>**

corresponding data type definition.

<span id="page-7-0"></span>**7.1.2 Signed Integer**

<span id="page-7-1"></span>**7.1.2.1 int8\_t**

<span id="page-7-2"></span>**7.1.2.2 int16\_t**

<span id="page-7-3"></span>**7.1.2.3 int32\_t**

Platform

**Listing 7.4: int32\_t StdCppImplementationDataType**

The *int32\_t* [StdCppImplementationDataType](#page-15-3) will be mapped to int32\_t of the C++

<span id="page-8-3"></span>**[SWS\_APT\_00010] primitive Implementation Data Type** *int64\_t* dThe signed integer type of 64 bits is defined by the [StdCppImplementationDataType](#page-15-3) with the

**Listing 7.5: int64\_t StdCppImplementationDataType**

The *int64\_t* [StdCppImplementationDataType](#page-15-3) will be mapped to int64\_t of the C++

<span id="page-8-4"></span>**[SWS\_APT\_00022] primitive Implementation Data Type** *uint8\_t* dThe unsigned integer type of 8 bits is defined by the [StdCppImplementationDataType](#page-15-3) with the

**Listing 7.6: uint8\_t StdCppImplementationDataType**

The *uint8\_t* [StdCppImplementationDataType](#page-15-3) will be mapped to uint8\_t of the C++

9 of 21 Document ID 875: AUTOSAR\_SWS\_AdaptivePlatformTypes

[category](#page-12-0) VALUE and the [shortName](#page-13-0) int64\_t.c*[\(RS\\_AP\\_00111\)](#page-6-4)*

[category](#page-12-0) VALUE and the [shortName](#page-13-0) uint8\_t.c*[\(RS\\_AP\\_00111\)](#page-6-4)*

**<STD-CPP-IMPLEMENTATION-DATA-TYPE> <SHORT-NAME>**int32\_t**</SHORT-NAME>**

standard library with width of exactly 32 bit.

**<STD-CPP-IMPLEMENTATION-DATA-TYPE> <SHORT-NAME>**int64\_t**</SHORT-NAME>**

standard library with width of exactly 64 bit.

**<STD-CPP-IMPLEMENTATION-DATA-TYPE> <SHORT-NAME>**uint8\_t**</SHORT-NAME>**

**<HEADER-FILE>**cstdint**</HEADER-FILE> </STD-CPP-IMPLEMENTATION-DATA-TYPE>**

**<CATEGORY>**VALUE**</CATEGORY>**

standard library with width of exactly 8 bit.

<span id="page-8-1"></span>**7.1.3 Unsigned Integer**

<span id="page-8-2"></span>**7.1.3.1 uint8\_t**

**<HEADER-FILE>**cstdint**</HEADER-FILE> </STD-CPP-IMPLEMENTATION-DATA-TYPE>**

**<CATEGORY>**VALUE**</CATEGORY>**

<span id="page-8-0"></span>**7.1.2.4 int64\_t**

**<HEADER-FILE>**cstdint**</HEADER-FILE> </STD-CPP-IMPLEMENTATION-DATA-TYPE>**

**<CATEGORY>**VALUE**</CATEGORY>**

Platform

<span id="page-9-3"></span>**[SWS\_APT\_00025] primitive Implementation Data Type** *uint16\_t* dThe unsigned integer type of 16 bits is defined by the [StdCppImplementationDataType](#page-15-3) with the

**Listing 7.7: uint16\_t StdCppImplementationDataType**

The *uint16\_t* [StdCppImplementationDataType](#page-15-3) will be mapped to uint16\_t of the

<span id="page-9-4"></span>**[SWS\_APT\_00028] primitive Implementation Data Type** *uint32\_t* dThe unsigned integer type of 32 bits is defined by the [StdCppImplementationDataType](#page-15-3) with the

**Listing 7.8: uint32\_t StdCppImplementationDataType**

The *uint32\_t* [StdCppImplementationDataType](#page-15-3) will be mapped to uint32\_t of the

<span id="page-9-5"></span>**[SWS\_APT\_00031] primitive Implementation Data Type** *uint64\_t* dThe unsigned integer type of 64 bits is defined by the [StdCppImplementationDataType](#page-15-3) with the

**Listing 7.9: uint64\_t StdCppImplementationDataType**

The *uint64\_t* [StdCppImplementationDataType](#page-15-3) will be mapped to uint64\_t of the

10 of 21 Document ID 875: AUTOSAR\_SWS\_AdaptivePlatformTypes

[category](#page-12-0) VALUE and the [shortName](#page-13-0) uint16\_t.c*[\(RS\\_AP\\_00111\)](#page-6-4)*

[category](#page-12-0) VALUE and the [shortName](#page-13-0) uint32\_t.c*[\(RS\\_AP\\_00111\)](#page-6-4)*

[category](#page-12-0) VALUE and the [shortName](#page-13-0) uint64\_t.c*[\(RS\\_AP\\_00111\)](#page-6-4)*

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

<span id="page-9-0"></span>**7.1.3.2 uint16\_t**

<span id="page-9-1"></span>**7.1.3.3 uint32\_t**

<span id="page-9-2"></span>**7.1.3.4 uint64\_t**

Platform

<span id="page-10-4"></span>**[SWS\_APT\_00043] primitive Implementation Data Type** *float* dThe single precision floating point type is defined by the [StdCppImplementationDataType](#page-15-3) with the

**Listing 7.10: float StdCppImplementationDataType**

The *float* [StdCppImplementationDataType](#page-15-3) will be mapped in C++ to float that

Please note that according to [TPS\_MANI\_01177] if the [typeEmitter](#page-11-1) is set to any value other than TYPE\_EMITTER\_ARA, the ARA generator shall not generate the

<span id="page-10-5"></span>**[SWS\_APT\_00046] primitive Implementation Data Type** *double* dThe double precision floating point type is defined by the [StdCppImplementationDataType](#page-15-3) with

**Listing 7.11: double StdCppImplementationDataType**

The *double* [StdCppImplementationDataType](#page-15-3) will be mapped in C++ to double

Please note that according to [TPS\_MANI\_01177] if the [typeEmitter](#page-11-1) is set to any value other than TYPE\_EMITTER\_ARA, the ARA generator shall not generate the

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

11 of 21 Document ID 875: AUTOSAR\_SWS\_AdaptivePlatformTypes

the [category](#page-12-0) VALUE and the [shortName](#page-13-0) double.c*[\(RS\\_AP\\_00111\)](#page-6-4)*

**<TYPE-EMITTER>**FUNDAMENTAL\_TYPE**</TYPE-EMITTER>**

[category](#page-12-0) VALUE and the [shortName](#page-13-0) float.c*[\(RS\\_AP\\_00111\)](#page-6-4)*

**<TYPE-EMITTER>**FUNDAMENTAL\_TYPE**</TYPE-EMITTER>**

**<STD-CPP-IMPLEMENTATION-DATA-TYPE> <SHORT-NAME>**float**</SHORT-NAME> <CATEGORY>**VALUE**</CATEGORY>**

**</STD-CPP-IMPLEMENTATION-DATA-TYPE>**

**<STD-CPP-IMPLEMENTATION-DATA-TYPE> <SHORT-NAME>**double**</SHORT-NAME> <CATEGORY>**VALUE**</CATEGORY>**

**</STD-CPP-IMPLEMENTATION-DATA-TYPE>**

<span id="page-10-3"></span>**A Mentioned Manifest Elements**

directly in the scope of describing specific meta-model semantics.

that is the 64 bit floating point type.

corresponding data type definition.

<span id="page-10-0"></span>**7.1.4 Floating point types**

is the 32 bit floating point type.

<span id="page-10-2"></span>**7.1.4.2 double**

corresponding data type definition.

<span id="page-10-1"></span>**7.1.4.1 float**

Platform

enclosing CppImplementationDataType has array

namespace for the enclosing CppImplementationData

CppImplementationDataType is contributed to the

0..1 ref This reference shall be defined to define a type reference

*Class CppImplementationDataType* (abstract)

<span id="page-11-0"></span>C++ language binding **Tags:**atp.Status=draft

CppImplementation DataTypeElement

typeReference [CppImplementation](#page-11-0) [DataType](#page-11-0)

*Class Identifiable* (abstract)

*Base ARObject*, *MultilanguageReferrable*, *[Referrable](#page-13-1)*

namespace (ordered)

subElement (ordered)

template Argument (ordered)

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::CppImplementationDataType

*[Identifiable](#page-11-2)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-13-1)*

*Subclasses* CustomCppImplementationDataType, [StdCppImplementationDataType](#page-15-3)

*Note* This meta-class represents the way to specify a reusable data type definition taken as a the basis for a

*Base ARElement*, *ARObject*, *AbstractImplementationDataType*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *AutosarDataType*, *CollectableElement*, *CppImplementationDataTypeContextTarget*,

arraySize PositiveInteger 0..1 attr This attribute can be used to specify the array size if the

headerFile String 0..1 attr Configuration of the Header File with the custom class

<span id="page-11-1"></span>typeEmitter NameToken 0..1 attr This attribute can be taken to control how the respective

<span id="page-11-2"></span>**Table A.1: CppImplementationDataType**

*Note* Instances of this class can be referred to by their identifier (within the namespace borders). In addition to

*Subclasses* ARPackage, *AbstractDoIpLogicAddressProps*, *AbstractEvent*, *AbstractImplementationDataTypeElement*,

5

12 of 21 Document ID 875: AUTOSAR\_SWS\_AdaptivePlatformTypes

this, Identifiables are objects which contribute significantly to the overall structure of an AUTOSAR

*AbstractSecurityEventFilter*, *AbstractSecurityIdsmInstanceFilter*, *AbstractServiceInstance*, *Abstract SignalBasedToISignalTriggeringMapping*, *AdaptiveModuleInstantiation*, AdaptiveSwcInternalBehavior, ApApplicationEndpoint, ApplicationEndpoint, ApplicationError, ArtifactChecksum, *AtpBlueprint*, *Atp Blueprintable*, *AtpClassifier*, *AtpFeature*, AutosarOperationArgumentInstance, AutosarVariableInstance, *BuildActionEntity*, BuildActionEnvironment, Chapter, CheckpointTransition, ClassContentConditional, 5

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

description. In particular, Identifiables might contain Identifiables.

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

4

VehicleRolloutStep, ViewMap, VlanConfig, WaitPoint

adminData AdminData 0..1 aggr This represents the administrative data for the identifiable

annotation Annotation \* aggr Possibility to provide additional notes while defining a

<span id="page-12-0"></span>category CategoryString 0..1 attr The category is a keyword that specializes the semantics

5

13 of 21 Document ID 875: AUTOSAR\_SWS\_AdaptivePlatformTypes

object.

**Tags:**

**Stereotypes:** atpSplitable

model element (e.g. the ECU Configuration Parameter Values). These are not intended as documentation but

of the Identifiable. It affects the expected existence of attributes and the applicability of constraints.

atp.Splitkey=adminData xml.sequenceOffset=-40

are mere design notes. **Tags:**xml.sequenceOffset=-25

**Tags:**xml.sequenceOffset=-50

*Attribute Type Mult. Kind Note*

4 ClientIdDefinition, ClientServerOperation, Code, *CollectableElement*, ComManagementMapping, *Comm ConnectorPort*, *CommunicationConnector*, *CommunicationController*, Compiler, ConsistencyNeeds, ConsumedEventGroup, CouplingPort, *CouplingPortStructuralElement*, CryptoCertificate, CryptoKeySlot, CryptoProvider, *CryptoServiceMapping*, DataPrototypeGroup, DataTransformation, DdsDomainRange, DependencyOnArtifact, DeterministicClientResourceNeeds, *DiagEventDebounceAlgorithm*, Diagnostic ConnectedIndicator, DiagnosticDataElement, DiagnosticDebounceAlgorithmProps, DiagnosticFunction InhibitSource, *DiagnosticRoutineSubfunction*, DltApplication, DltArgument, DltMessage, DoIpInterface, DoIpLogicAddress, DoIpRoutingActivation, E2EProfileConfiguration, End2EndEventProtectionProps, End2EndMethodProtectionProps, EndToEndProtection, EthernetWakeupSleepOnDatalineConfig, Event Handler, EventMapping, ExclusiveArea, *ExecutableEntity*, *ExecutionTime*, FMAttributeDef, FMFeature MapAssertion, FMFeatureMapCondition, FMFeatureMapElement, FMFeatureRelation, FMFeature Restriction, FMFeatureSelection, FieldMapping, FireAndForgetMapping, FlexrayArTpNode, FlexrayTp PduPool, *FrameTriggering*, GeneralParameter, GlobalSupervision, GlobalTimeGateway, *GlobalTime Master*, *GlobalTimeSlave*, *HealthChannel*, *HeapUsage*, HwAttributeDef, HwAttributeLiteralDef, HwPin, HwPinGroup, IPSecRule, IPv6ExtHeaderFilterList, ISignalToIPduMapping, ISignalTriggering, *Ident Caption*, InternalTriggeringPoint, Keyword, LifeCycleState, Linker, MacMulticastGroup, McDataInstance, MemorySection, MethodMapping, ModeDeclaration, ModeDeclarationMapping, ModeSwitchPoint, NetworkEndpoint, *NmCluster*, *NmNode*, *PackageableElement*, ParameterAccess, PduActivationRouting Group, PduToFrameMapping, PduTriggering, PerInstanceMemory, *PersistencyDeploymentElement*, *PersistencyInterfaceElement*, *PhmSupervision*, *PhysicalChannel*, PortGroup, *PortInterfaceMapping*, PossibleErrorReaction, ProcessToMachineMapping, Processor, ProcessorCore, PskIdentityToKeySlot Mapping, RecoveryNotification, ResourceConsumption, ResourceGroup, RootSwClusterDesign ComponentPrototype, RootSwComponentPrototype, RootSwCompositionPrototype, RptComponent, Rpt Container, RptExecutableEntity, RptExecutableEntityEvent, RptExecutionContext, RptProfile, RptService Point, RunnableEntityGroup, *SdgAttribute*, SdgClass, SecOcJobMapping, SecOcJobRequirement, SecureCommunicationAuthenticationProps, *SecureCommunicationDeployment*, SecureCommunication FreshnessProps, SecurityEventContextProps, *ServiceEventDeployment*, *ServiceFieldDeployment*, ServiceInterfaceElementSecureComConfig, *ServiceMethodDeployment*, *ServiceNeeds*, SignalService TranslationEventProps, SignalServiceTranslationProps, SocketAddress, SoftwarePackageStep, Someip EventGroup, SomeipProvidedEventGroup, SomeipTpChannel, *SpecElementReference*, *StackUsage*, StaticSocketConnection, StructuredReq, SupervisionCheckpoint, SupervisionMode, SupervisionMode Condition, SwGenericAxisParamType, SwServiceArg, SwcServiceDependency, SystemMapping, SystemMemoryUsage, *TimeBaseResource*, TimingCondition, *TimingConstraint*, *TimingDescription*, TimingExtensionResource, TimingModeInstance, TlsCryptoCipherSuite, TlsCryptoCipherSuiteProps, Tls JobMapping, Topic1, TpAddress, TraceableTable, TraceableText, *TracedFailure*, *TransformationProps*, TransformationTechnology, Trigger, UcmDescription, UcmStep, VariableAccess, VariationPointProxy,

*Class Identifiable* (abstract)

Platform

description what the object in question is about. It is only one paragraph! Desc is intended to be collected into overview tables. This property helps a human reader to

More elaborate documentation, (in particular how the object is built or used) should go to "introduction".

unique identifier for an instance of a meta-class. The values of this attribute should be globally unique strings prefixed by the type of identifier. For example, to include a DCE UUID as defined by The Open Group, the UUID would be preceded by "DCE:". The values of this attribute may be used to support merging of different AUTOSAR models. The form of the UUID (Universally Unique Identifier) is taken from a standard defined by the Open Group (was Open Software Foundation). This standard is widely used, including by Microsoft for COM (GUIDs) and by many companies for DCE, which is based on CORBA. The method for generating these 128-bit IDs is published in the standard and the effectiveness and uniqueness of the IDs is not in practice disputed. If the id namespace is

question is built or is used. Therefore it is a

omitted, DCE is assumed. An example is

manage the timestamp. **Tags:**xml.attribute=true

"DCE:2fac1234-31f8-11b4-a222-08002b34c003". The uuid attribute has no semantic meaning for an AUTOSAR model and there is no requirement for AUTOSAR tools to

needs to be unique within its context and is intended for humans but even more for technical reference.

**Stereotypes:** atpIdentityContributor

xml.enforceMinMultiplicity=true xml.sequenceOffset=-100

0..1 aggr This represents a general but brief (one paragraph)

identify the object in question.

**Tags:**xml.sequenceOffset=-60

**Tags:**xml.sequenceOffset=-30

DocumentationBlock.

4

introduction DocumentationBlock 0..1 aggr This represents more information about how the object in

<span id="page-13-1"></span>**Table A.2: Identifiable**

*Note* Instances of this class can be referred to by their identifier (while adhering to namespace borders).

*Subclasses AtpDefinition*, BswDistinguishedPartition, *BswModuleCallPoint*, BswModuleClientServerEntry, Bsw

<span id="page-13-0"></span>shortName Identifier 1 attr This specifies an identifying shortName for the object. It

5

14 of 21 Document ID 875: AUTOSAR\_SWS\_AdaptivePlatformTypes

RequiredEventGroup, TimeSyncServerConfiguration, TpConnectionIdent

VariableAccess, CouplingPortTrafficClassAssignment, *CppImplementationDataTypeContextTarget*, *DiagnosticEnvModeElement*, EthernetPriorityRegeneration, ExclusiveAreaNestingOrder, *HwDescription Entity*, *ImplementationProps*, ModeTransition, *MultilanguageReferrable*, NmNetworkHandle, Pnc MappingIdent, *SingleLanguageReferrable*, SoConIPduIdentifier, SocketConnectionBundle, Someip

**Tags:**

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

*Attribute Type Mult. Kind Note*

uuid String 0..1 attr The purpose of this attribute is to provide a globally

*Class Identifiable* (abstract) desc MultiLanguageOverview Paragraph

*Class Referrable* (abstract)

*Base ARObject*

Platform

composed of several shortNameFragments.

**Tags:**xml.sequenceOffset=-90

context of a ServiceInterface. **Stereotypes:** atpVariation

vh.latestBindingTime=blueprintDerivationTime

vh.latestBindingTime=blueprintDerivationTime

vh.latestBindingTime=blueprintDerivationTime

vh.latestBindingTime=blueprintDerivationTime

4

<span id="page-14-0"></span>**Table A.3: Referrable**

*Note* This represents the ability to define a PortInterface that consists of a heterogeneous collection of

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *[Identifiable](#page-11-2)*, *MultilanguageReferrable*, *PackageableElement*, *PortInterface*, *[Referrable](#page-13-1)*

event VariableDataPrototype \* aggr This represents the collection of events defined in the

field Field \* aggr This represents the collection of fields defined in the

method ClientServerOperation \* aggr This represents the collection of methods defined in the

trigger Trigger \* aggr This represents the collection of triggers defined in the

**Table A.4: ServiceInterface**

15 of 21 Document ID 875: AUTOSAR\_SWS\_AdaptivePlatformTypes

majorVersion PositiveInteger 0..1 attr Major version of the service contract.

minorVersion PositiveInteger 0..1 attr Minor version of the service contract.

**Tags:**

**Tags:**

**Tags:**

**Tags:**

**Tags:**

**Tags:**

atp.Status=draft

atp.Status=draft

atp.Status=draft xml.sequenceOffset=10

atp.Status=draft

atp.Status=draft xml.sequenceOffset=20

atp.Status=draft

xml.sequenceOffset=60

xml.sequenceOffset=50

context of a ServiceInterface. **Stereotypes:** atpVariation

xml.sequenceOffset=30

xml.sequenceOffset=40

context of a ServiceInterface. **Stereotypes:** atpVariation

context of a ServiceInterface. **Stereotypes:** atpVariation

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface

atp.recommendedPackage=ServiceInterfaces

methods, events and fields.

*Attribute Type Mult. Kind Note*

ShortNameFragment \* aggr This specifies how the Referrable.shortName is

*Class Referrable* (abstract)

*Class* **ServiceInterface**

**Tags:**

atp.Status=draft

shortName Fragment

Platform

*Class* **StdCppImplementationDataType**

atp.Status=draft

<span id="page-15-2"></span>**B.1.1 Added Traceables in 17-10**

[SWS\_APT\_00002] SwBaseType *sint8*

[SWS\_APT\_00005] SwBaseType *sint16*

[SWS\_APT\_00008] SwBaseType *sint32*

[SWS\_APT\_00011] SwBaseType *sint64*

[SWS\_APT\_00014] SwBaseType *sint8\_least*

**Number Heading**

*Attribute Type Mult. Kind Note* – – – – –

<span id="page-15-0"></span>**B History of Specification Items**

**according to AUTOSAR Release 17-10**

[\[SWS\\_APT\\_00001\]](#page-7-4) primitive Implementation Data Type *sint8*

[SWS\_APT\_00003] Platform specific settings in SwBaseType *sint8* [\[SWS\\_APT\\_00004\]](#page-7-5) primitive Implementation Data Type *sint16*

[SWS\_APT\_00006] Platform specific settings in SwBaseType *sint16*

[SWS\_APT\_00009] Platform specific settings in SwBaseType *sint32*

[SWS\_APT\_00012] Platform specific settings in SwBaseType *sint64* [SWS\_APT\_00013] primitive Implementation Data Type *sint8\_least*

[SWS\_APT\_00015] Platform specific settings in SwBaseType *sint8\_least* [SWS\_APT\_00016] primitive Implementation Data Type *sint16\_least*

5

16 of 21 Document ID 875: AUTOSAR\_SWS\_AdaptivePlatformTypes

[\[SWS\\_APT\\_00007\]](#page-7-6) primitive Implementation Data Type *sint32*

[\[SWS\\_APT\\_00010\]](#page-8-3) primitive Implementation Data Type *sint64*

**Tags:**

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::CppImplementationDataType

<span id="page-15-3"></span>language binding to a C++ Standard Library feature.

atp.recommendedPackage=CppImplementationDataTypes

*Note* This meta-class represents the way to specify a data type definition that is taken as the basis for a C++

*Base ARElement*, *ARObject*, *AbstractImplementationDataType*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*,

**Table A.5: StdCppImplementationDataType**

<span id="page-15-1"></span>**B.1 Constraint and Specification Item History of this document**

*TypeContextTarget*, *[Identifiable](#page-11-2)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-13-1)*

*AtpType*, *AutosarDataType*, *CollectableElement*, *[CppImplementationDataType](#page-11-0)*, *CppImplementationData*

Platform

4

[SWS\_APT\_00018] Platform specific settings in SwBaseType *sint16\_least*

[SWS\_APT\_00021] Platform specific settings in SwBaseType *sint32\_least*

[SWS\_APT\_00019] primitive Implementation Data Type *sint32\_least*

[SWS\_APT\_00024] Platform specific settings in SwBaseType *uint8* [\[SWS\\_APT\\_00025\]](#page-9-3) primitive Implementation Data Type *uint16*

[SWS\_APT\_00027] Platform specific settings in SwBaseType *uint16*

[SWS\_APT\_00030] Platform specific settings in SwBaseType *uint32*

[SWS\_APT\_00033] Platform specific settings in SwBaseType *uint64* [SWS\_APT\_00034] primitive Implementation Data Type *uint8\_least*

[SWS\_APT\_00036] Platform specific settings in SwBaseType *uint8\_least* [SWS\_APT\_00037] primitive Implementation Data Type *uint16\_least*

[SWS\_APT\_00039] Platform specific settings in SwBaseType *uint16\_least*

[SWS\_APT\_00042] Platform specific settings in SwBaseType *uint32\_least*

[SWS\_APT\_00040] primitive Implementation Data Type *uint32\_least*

[SWS\_APT\_00045] Platform specific settings in SwBaseType *float32*

[SWS\_APT\_00048] Platform specific settings in SwBaseType *float64* [\[SWS\\_APT\\_00049\]](#page-6-3) primitive Implementation Data Type *boolean*

[SWS\_APT\_00051] Platform specific settings in SwBaseType *boolean*

**Table B.1: Added Traceables in 17-10**

17 of 21 Document ID 875: AUTOSAR\_SWS\_AdaptivePlatformTypes

[\[SWS\\_APT\\_00043\]](#page-10-4) primitive Implementation Data Type *float32*

[\[SWS\\_APT\\_00046\]](#page-10-5) primitive Implementation Data Type *float64*

[\[SWS\\_APT\\_00028\]](#page-9-4) primitive Implementation Data Type *uint32*

[\[SWS\\_APT\\_00031\]](#page-9-5) primitive Implementation Data Type *uint64*

[\[SWS\\_APT\\_00022\]](#page-8-4) primitive Implementation Data Type *uint8*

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

<span id="page-16-0"></span>**B.1.2 Changed Traceables in 17-10**

none

Platform

<span id="page-17-1"></span>**B.2 Constraint and Specification Item History of this document**

**Table B.2: Changed Traceables in 18-03**

<span id="page-17-5"></span>**B.3 Constraint and Specification Item History of this document**

18 of 21 Document ID 875: AUTOSAR\_SWS\_AdaptivePlatformTypes

**according to AUTOSAR Release 18-03**

[SWS\_APT\_00003] Platform specific settings in SwBaseType *sint8*

[SWS\_APT\_00024] Platform specific settings in SwBaseType *uint8*

**according to AUTOSAR Release 18-10**

[SWS\_APT\_00015] Platform specific settings in SwBaseType *sint8\_least*

[SWS\_APT\_00036] Platform specific settings in SwBaseType *uint8\_least*

<span id="page-17-0"></span>**B.1.3 Deleted Traceables in 17-10**

<span id="page-17-2"></span>**B.2.1 Added Traceables in 18-03**

<span id="page-17-3"></span>**B.2.2 Changed Traceables in 18-03**

<span id="page-17-4"></span>**B.2.3 Deleted Traceables in 18-03**

<span id="page-17-6"></span>**B.3.1 Added Traceables in 18-10**

**Number Heading**

none

none

none

none

Platform

<span id="page-18-0"></span>**B.3.2 Changed Traceables in 18-10**

<span id="page-18-1"></span>**B.3.3 Deleted Traceables in 18-10**

[SWS\_APT\_00002] SwBaseType *sint8*

[SWS\_APT\_00005] SwBaseType *sint16*

[SWS\_APT\_00008] SwBaseType *sint32*

[SWS\_APT\_00011] SwBaseType *sint64*

[SWS\_APT\_00014] SwBaseType *sint8\_least*

[SWS\_APT\_00017] SwBaseType *sint16\_least*

[SWS\_APT\_00020] SwBaseType *sint32\_least*

[SWS\_APT\_00023] SwBaseType *uint8*

[SWS\_APT\_00003] Platform specific settings in SwBaseType *sint8*

[SWS\_APT\_00006] Platform specific settings in SwBaseType *sint16*

[SWS\_APT\_00009] Platform specific settings in SwBaseType *sint32*

[SWS\_APT\_00012] Platform specific settings in SwBaseType *sint64* [SWS\_APT\_00013] primitive Implementation Data Type *sint8\_least*

[SWS\_APT\_00015] Platform specific settings in SwBaseType *sint8\_least* [SWS\_APT\_00016] primitive Implementation Data Type *sint16\_least*

[SWS\_APT\_00018] Platform specific settings in SwBaseType *sint16\_least*

[SWS\_APT\_00021] Platform specific settings in SwBaseType *sint32\_least*

5

19 of 21 Document ID 875: AUTOSAR\_SWS\_AdaptivePlatformTypes

[SWS\_APT\_00019] primitive Implementation Data Type *sint32\_least*

[SWS\_APT\_00024] Platform specific settings in SwBaseType *uint8*

**Number Heading**

[\[SWS\\_APT\\_00001\]](#page-7-4) primitive Implementation Data Type *int8\_t* [\[SWS\\_APT\\_00004\]](#page-7-5) primitive Implementation Data Type *int16\_t* [\[SWS\\_APT\\_00007\]](#page-7-6) primitive Implementation Data Type *int32\_t* [\[SWS\\_APT\\_00010\]](#page-8-3) primitive Implementation Data Type *int64\_t* [\[SWS\\_APT\\_00022\]](#page-8-4) primitive Implementation Data Type *uint8\_t* [\[SWS\\_APT\\_00025\]](#page-9-3) primitive Implementation Data Type *uint16\_t* [\[SWS\\_APT\\_00028\]](#page-9-4) primitive Implementation Data Type *uint32\_t* [\[SWS\\_APT\\_00031\]](#page-9-5) primitive Implementation Data Type *uint64\_t* [\[SWS\\_APT\\_00043\]](#page-10-4) primitive Implementation Data Type *float* [\[SWS\\_APT\\_00046\]](#page-10-5) primitive Implementation Data Type *double* [\[SWS\\_APT\\_00049\]](#page-6-3) primitive Implementation Data Type *bool*

**Table B.3: Changed Traceables in 18-10**

**Number Heading**

Platform

4

**Number Heading**

[SWS\_APT\_00026] SwBaseType *uint16*

[SWS\_APT\_00029] SwBaseType *uint32*

[SWS\_APT\_00032] SwBaseType *uint64*

[SWS\_APT\_00035] SwBaseType *uint8\_least*

[SWS\_APT\_00038] SwBaseType *uint16\_least*

[SWS\_APT\_00041] SwBaseType *uint32\_least*

[SWS\_APT\_00044] SwBaseType *float32*

[SWS\_APT\_00047] SwBaseType *float64*

[SWS\_APT\_00050] SwBaseType *boolean*

<span id="page-19-1"></span>**B.4.1 Added Traceables in 19-03**

<span id="page-19-2"></span>**B.4.2 Changed Traceables in 19-03**

<span id="page-19-3"></span>**B.4.3 Deleted Traceables in 19-03**

none

none

none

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

<span id="page-19-0"></span>**B.4 Constraint and Specification Item History of this document**

20 of 21 Document ID 875: AUTOSAR\_SWS\_AdaptivePlatformTypes

Platform

<span id="page-20-0"></span>**B.5 Constraint and Specification Item History of this document**

<span id="page-20-4"></span>**B.6 Constraint and Specification Item History of this document**

21 of 21 Document ID 875: AUTOSAR\_SWS\_AdaptivePlatformTypes

**according to AUTOSAR R19-11**

**according to AUTOSAR R20-11**

<span id="page-20-1"></span>**B.5.1 Added Traceables in R19-11**

<span id="page-20-2"></span>**B.5.2 Changed Traceables in R19-11**

<span id="page-20-3"></span>**B.5.3 Deleted Traceables in R19-11**

<span id="page-20-5"></span>**B.6.1 Added Traceables in R20-11**

<span id="page-20-6"></span>**B.6.2 Changed Traceables in R20-11**

<span id="page-20-7"></span>**B.6.3 Deleted Traceables in R20-11**

none

none

none

none

none

none

Platform