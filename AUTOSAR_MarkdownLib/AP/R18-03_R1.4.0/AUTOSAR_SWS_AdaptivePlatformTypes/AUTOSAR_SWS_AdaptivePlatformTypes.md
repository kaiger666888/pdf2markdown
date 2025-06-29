**Document Title** Specification of Platform Types

**Document Change History**

— AUTOSAR CONFIDENTIAL —

Document ID 875: AUTOSAR\_SWS\_AdaptivePlatformTypes

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 875

**Document Status** Final

**Part of Standard Release** 18-03

2018-03-29 18-03

2017-10-27 17-10

1 of 39

for Adaptive Platform

• Editorial changes

• Initial release

AUTOSAR AP Release 18-03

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

2 of 39

writing from the publisher.

AUTOSAR AP Release 18-03

[1 Introduction](#page-4-0) 5

[2 Primitive ImplementationDataTypes and their mapping to C++ datatypes](#page-6-0) 7

[A Mentioned Class Tables](#page-23-0) 24

[B History of Specification Items](#page-36-0) 37

[to AUTOSAR Release 17-10](#page-36-1) . . . . . . . . . . . . . . . . . . . . . . . . 37 [B.1.1 Added Traceables in 17-10](#page-36-2) . . . . . . . . . . . . . . . . . . . 37 [B.1.2 Changed Traceables in 17-10](#page-37-0) . . . . . . . . . . . . . . . . . . 38 [B.1.3 Deleted Traceables in 17-10](#page-37-1) . . . . . . . . . . . . . . . . . . 38

[to AUTOSAR Release 18-03](#page-37-2) . . . . . . . . . . . . . . . . . . . . . . . . 38 [B.2.1 Added Traceables in 18-03](#page-37-3) . . . . . . . . . . . . . . . . . . . 38 [B.2.2 Changed Traceables in 18-03](#page-37-4) . . . . . . . . . . . . . . . . . . 38 [B.2.3 Deleted Traceables in 18-03](#page-38-0) . . . . . . . . . . . . . . . . . . 39

[B.1 Constraint and Specification Item History of this document according](#page-36-1)

[B.2 Constraint and Specification Item History of this document according](#page-37-2)

— AUTOSAR CONFIDENTIAL —

Document ID 875: AUTOSAR\_SWS\_AdaptivePlatformTypes

[1.1 Requirements Tracing](#page-5-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 6

[2.1 Boolean](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [2.2 Signed Integer](#page-7-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [2.2.1 sint8](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [2.2.2 sint16](#page-8-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [2.2.3 sint32](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [2.2.4 sint64](#page-10-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [2.2.5 sint8\\_least](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [2.2.6 sint16\\_least](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [2.2.7 sint32\\_least](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [2.3 Unsigned Integer](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [2.3.1 uint8](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [2.3.2 uint16](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [2.3.3 uint32](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [2.3.4 uint64](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [2.3.5 uint8\\_least](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [2.3.6 uint16\\_least](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [2.3.7 uint32\\_least](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [2.4 Float](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [2.4.1 float32](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [2.4.2 float64](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23

**Table of Contents**

3 of 39

AUTOSAR AP Release 18-03

**References**

4 of 39

<span id="page-3-0"></span>[1] Specification of Manifest

AUTOSAR\_RS\_General

AUTOSAR\_TPS\_ManifestSpecification

AUTOSAR\_MOD\_GeneralBlueprints

<span id="page-3-1"></span>[2] Collection of blueprints for AUTOSAR M1 models

<span id="page-3-2"></span>[3] General Requirements specific to Adaptive Platform

AUTOSAR\_SWS\_CommunicationManagement

<span id="page-3-4"></span>[5] IEEE Standard for Floating-Point Arithmetic (IEEE Std 754-2008)

— AUTOSAR CONFIDENTIAL —

Document ID 875: AUTOSAR\_SWS\_AdaptivePlatformTypes

<span id="page-3-3"></span>[4] Specification of Communication Management

AUTOSAR AP Release 18-03

This document defines primitive [ImplementationDataType](#page-28-0)s that can be used in [ServiceInterface](#page-30-0) descriptions provided in ARXML as defined in

The definition of common used [ImplementationDataType](#page-28-0)s increases the portability of applications and prevents from re-defining the same types for each application.

Please note that AUTOSAR provides a Blueprint file AUTOSAR\_MOD\_CommonDataTypes\_Blueprint.arxml in [\[2\]](#page-3-1) that is released in the Classic Platform that can be used as basis for creation of a file that contains such

— AUTOSAR CONFIDENTIAL —

Document ID 875: AUTOSAR\_SWS\_AdaptivePlatformTypes

<span id="page-4-0"></span>**1 Introduction**

5 of 39

TPS\_ManifestSpecification [\[1\]](#page-3-0).

common used [ImplementationDataType](#page-28-0)s.

AUTOSAR AP Release 18-03

Requirements against this document are exclusively stated in the corresponding re-

The following table [1.1](#page-5-1) references the requirements specified in the corresponding requirements document and provides information about individual specification items

**Table 1.1: RequirementsTracing**

— AUTOSAR CONFIDENTIAL —

<span id="page-5-1"></span>**Requirement Description Satisfied by**

shall support source code portability for AUTOSAR Adaptive applications.

<span id="page-5-2"></span>**[RS\_AP\_00111]** The AUTOSAR Adaptive platform

<span id="page-5-0"></span>**1.1 Requirements Tracing**

quirements document [\[3\]](#page-3-2).

6 of 39

that fulfill a given requirement.

AUTOSAR AP Release 18-03

[\[SWS\\_APT\\_00001\]](#page-7-2) [\[SWS\\_APT\\_00002\]](#page-7-3) [\[SWS\\_APT\\_00003\]](#page-8-1) [\[SWS\\_APT\\_00004\]](#page-8-2) [\[SWS\\_APT\\_00005\]](#page-8-3) [\[SWS\\_APT\\_00006\]](#page-9-1) [\[SWS\\_APT\\_00007\]](#page-9-2) [\[SWS\\_APT\\_00008\]](#page-9-3) [\[SWS\\_APT\\_00009\]](#page-9-4) [\[SWS\\_APT\\_00010\]](#page-10-1) [\[SWS\\_APT\\_00011\]](#page-10-2) [\[SWS\\_APT\\_00012\]](#page-10-3) [\[SWS\\_APT\\_00013\]](#page-11-1) [\[SWS\\_APT\\_00014\]](#page-11-2) [\[SWS\\_APT\\_00015\]](#page-11-3) [\[SWS\\_APT\\_00016\]](#page-12-1) [\[SWS\\_APT\\_00017\]](#page-12-2) [\[SWS\\_APT\\_00018\]](#page-12-3) [\[SWS\\_APT\\_00019\]](#page-13-1) [\[SWS\\_APT\\_00020\]](#page-13-2) [\[SWS\\_APT\\_00021\]](#page-13-3) [\[SWS\\_APT\\_00022\]](#page-14-2) [\[SWS\\_APT\\_00023\]](#page-14-3) [\[SWS\\_APT\\_00024\]](#page-14-4) [\[SWS\\_APT\\_00025\]](#page-15-1) [\[SWS\\_APT\\_00026\]](#page-15-2) [\[SWS\\_APT\\_00027\]](#page-15-3) [\[SWS\\_APT\\_00028\]](#page-16-1) [\[SWS\\_APT\\_00029\]](#page-16-2) [\[SWS\\_APT\\_00030\]](#page-16-3) [\[SWS\\_APT\\_00031\]](#page-17-1) [\[SWS\\_APT\\_00032\]](#page-17-2) [\[SWS\\_APT\\_00033\]](#page-17-3) [\[SWS\\_APT\\_00034\]](#page-18-2) [\[SWS\\_APT\\_00035\]](#page-18-3) [\[SWS\\_APT\\_00036\]](#page-18-4) [\[SWS\\_APT\\_00037\]](#page-18-5) [\[SWS\\_APT\\_00038\]](#page-19-1) [\[SWS\\_APT\\_00039\]](#page-19-2) [\[SWS\\_APT\\_00040\]](#page-19-3) [\[SWS\\_APT\\_00041\]](#page-20-0) [\[SWS\\_APT\\_00042\]](#page-20-1) [\[SWS\\_APT\\_00043\]](#page-21-2) [\[SWS\\_APT\\_00044\]](#page-21-3) [\[SWS\\_APT\\_00045\]](#page-21-4) [\[SWS\\_APT\\_00046\]](#page-22-1) [\[SWS\\_APT\\_00047\]](#page-22-2) [\[SWS\\_APT\\_00048\]](#page-22-3) [\[SWS\\_APT\\_00049\]](#page-6-2) [\[SWS\\_APT\\_00050\]](#page-6-3)

[\[SWS\\_APT\\_00051\]](#page-7-4)

Document ID 875: AUTOSAR\_SWS\_AdaptivePlatformTypes

<span id="page-6-0"></span>**2 Primitive ImplementationDataTypes and their**

This chapter describes diverse primitive [ImplementationDataType](#page-28-0)s that are predefined by AUTOSAR for the usage in the Adaptive Platform and defines their mapping

The mapping of a primitive [ImplementationDataType](#page-28-0) that is used in a [Servi](#page-30-0)[ceInterface](#page-30-0) to a C++ datatype is defined in SWS\_CommunicationManagement [\[4\]](#page-3-3) in [SWS\_CM\_00402]. According to this rule the [symbol](#page-29-0) or the [shortName](#page-29-1) of the [ImplementationDataType](#page-28-0) will be used as alias for the [nativeDeclaration](#page-24-0).

<span id="page-6-2"></span>**[SWS\_APT\_00049] primitive Implementation Data Type** *boolean* d The primitive Implementation Data Type *boolean* is classified by the [category](#page-27-0) VALUE and directly

**Listing 2.1: Boolean ImplementationDataType**

<span id="page-6-3"></span>**[SWS\_APT\_00050] [SwBaseType](#page-31-0)** *boolean* d The *boolean* [SwBaseType](#page-31-0) is classified by the [category](#page-27-0) FIXED\_LENGTH and has the [nativeDeclaration](#page-24-0) set to *bool*.

**Listing 2.2: Boolean SwBaseType**

— AUTOSAR CONFIDENTIAL —

Document ID 875: AUTOSAR\_SWS\_AdaptivePlatformTypes

**<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/AUTOSAR\_Platform/BaseTypes/

refers the *boolean* [SwBaseType](#page-31-0) in its [SwDataDefProps](#page-31-1). c*[\(RS\\_AP\\_00111\)](#page-5-2)*

**mapping to C++ datatypes**

to C++ datatypes.

<span id="page-6-1"></span>**2.1 Boolean**

**<IMPLEMENTATION-DATA-TYPE>**

**<SW-DATA-DEF-PROPS>**

**</SW-DATA-DEF-PROPS>**

**<SW-BASE-TYPE>**

**</SW-BASE-TYPE>**

7 of 39

**</IMPLEMENTATION-DATA-TYPE>**

**<CATEGORY>**VALUE**</CATEGORY>**

**<SHORT-NAME>**boolean**</SHORT-NAME>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**<SHORT-NAME>**boolean**</SHORT-NAME> <CATEGORY>**FIXED\_LENGTH**</CATEGORY> <BASE-TYPE-SIZE>**32**</BASE-TYPE-SIZE>**

**<MEM-ALIGNMENT>**32**</MEM-ALIGNMENT> <BYTE-ORDER>**OPAQUE**</BYTE-ORDER>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

boolean**</BASE-TYPE-REF> </SW-DATA-DEF-PROPS-CONDITIONAL>**

**<TYPE-EMITTER>**Platform\_Types.h**</TYPE-EMITTER>**

The [baseTypeEncoding](#page-23-1) is set to BOOLEAN. c*[\(RS\\_AP\\_00111\)](#page-5-2)*

**<BASE-TYPE-ENCODING>**BOOLEAN**</BASE-TYPE-ENCODING>**

**<NATIVE-DECLARATION>**bool**</NATIVE-DECLARATION>**

AUTOSAR AP Release 18-03

The *boolean* [ImplementationDataType](#page-28-0) will be mapped to the bool-type in C++,

<span id="page-7-4"></span>**[SWS\_APT\_00051] Platform specific settings in [SwBaseType](#page-31-0)** *boolean* d The setting of [baseTypeSize](#page-23-2), [memAlignment](#page-23-3) and [byteOrder](#page-23-4) in [SwBaseType](#page-31-0) *boolean* is

It means that the values for [baseTypeSize](#page-23-2), [memAlignment](#page-23-3) and [byteOrder](#page-23-4) that

Please note that in C++ sizeof(bool) is implementation-defined. With the setting of the [category](#page-27-0) to FIXED\_LENGTH and with the [baseTypeSize](#page-23-2) set to a value the

The [baseTypeEncoding](#page-23-1) that is set to BOOLEAN defines that an unsigned integer

<span id="page-7-2"></span>**[SWS\_APT\_00001] primitive Implementation Data Type** *sint8* d The primitive Implementation Data Type *sint8* is classified by the [category](#page-27-0) VALUE and directly refers

**Listing 2.3: sint8 ImplementationDataType**

<span id="page-7-3"></span>**[SWS\_APT\_00002] [SwBaseType](#page-31-0)** *sint8* d The *sint8* [SwBaseType](#page-31-0) is classified by the [category](#page-27-0) FIXED\_LENGTH and has the [nativeDeclaration](#page-24-0) set to *std::int8\_t*. The [baseTypeSize](#page-23-2) is set to 8 bit and the [baseTypeEncoding](#page-23-1) to 2C (2's complement).

**Listing 2.4: sint8 SwBaseType**

— AUTOSAR CONFIDENTIAL —

Document ID 875: AUTOSAR\_SWS\_AdaptivePlatformTypes

**<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/AUTOSAR\_Platform/BaseTypes/

the *sint8* [SwBaseType](#page-31-0) in its [SwDataDefProps](#page-31-1). c*[\(RS\\_AP\\_00111\)](#page-5-2)*

that is capable of holding one of the two values: true or false.

platform-specific. c*[\(RS\\_AP\\_00111\)](#page-5-2)*

sizeof(bool) would be fixed to 32 bit.

**<IMPLEMENTATION-DATA-TYPE>**

**<SW-DATA-DEF-PROPS>**

**</SW-DATA-DEF-PROPS>**

c*[\(RS\\_AP\\_00111\)](#page-5-2)*

8 of 39

**<SW-BASE-TYPE>**

**</IMPLEMENTATION-DATA-TYPE>**

**<SHORT-NAME>**sint8**</SHORT-NAME> <CATEGORY>**VALUE**</CATEGORY>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**<SHORT-NAME>**sint8**</SHORT-NAME> <CATEGORY>**FIXED\_LENGTH**</CATEGORY> <BASE-TYPE-SIZE>**8**</BASE-TYPE-SIZE>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

sint8**</BASE-TYPE-REF> </SW-DATA-DEF-PROPS-CONDITIONAL>**

**<TYPE-EMITTER>**cstdint.h**</TYPE-EMITTER>**

<span id="page-7-0"></span>**2.2 Signed Integer**

<span id="page-7-1"></span>**2.2.1 sint8**

are shown in the listing above are only exemplary.

value will be interpreted as true (1) or false (0).

AUTOSAR AP Release 18-03

**<BASE-TYPE-ENCODING>**2C**</BASE-TYPE-ENCODING>**

**<NATIVE-DECLARATION>**std::int8\_t**</NATIVE-DECLARATION>**

the *sint16* [SwBaseType](#page-31-0) in its [SwDataDefProps](#page-31-1). c*[\(RS\\_AP\\_00111\)](#page-5-2)*

The *sint8* [ImplementationDataType](#page-28-0) will be mapped to signed integer type of the C++ standard library with width of exactly 8 bit. Negative values are represented using

**[SWS\_APT\_00003] Platform specific settings in [SwBaseType](#page-31-0)** *sint8* d The setting

It means that the value for [memAlignment](#page-23-3) that is shown in the listing above is only

<span id="page-8-2"></span>**[SWS\_APT\_00004] primitive Implementation Data Type** *sint16* d The primitive Implementation Data Type *sint16* is classified by the [category](#page-27-0) VALUE and directly refers

**Listing 2.5: sint16 ImplementationDataType**

<span id="page-8-3"></span>**[SWS\_APT\_00005] [SwBaseType](#page-31-0)** *sint16* d The *sint16* [SwBaseType](#page-31-0) is classified by the [category](#page-27-0) FIXED\_LENGTH and has the [nativeDeclaration](#page-24-0) set to *std::int16\_t*. The [baseTypeSize](#page-23-2) is set to 16 bit and the [baseTypeEncoding](#page-23-1) to 2C (2's comple-

**Listing 2.6: sint16 SwBaseType**

— AUTOSAR CONFIDENTIAL —

Document ID 875: AUTOSAR\_SWS\_AdaptivePlatformTypes

**<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/AUTOSAR\_Platform/BaseTypes/

of [memAlignment](#page-23-3) in [SwBaseType](#page-31-0) *sint8* is platform-specific. c*[\(RS\\_AP\\_00111\)](#page-5-2)*

**<MEM-ALIGNMENT>**8**</MEM-ALIGNMENT>**

<span id="page-8-1"></span>2's complement. No padding bits are defined.

**<IMPLEMENTATION-DATA-TYPE>**

**<SW-DATA-DEF-PROPS>**

**</SW-DATA-DEF-PROPS>**

ment). c*[\(RS\\_AP\\_00111\)](#page-5-2)*

**<SW-BASE-TYPE>**

**</SW-BASE-TYPE>**

9 of 39

**</IMPLEMENTATION-DATA-TYPE>**

**<SHORT-NAME>**sint16**</SHORT-NAME> <CATEGORY>**VALUE**</CATEGORY>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**<SHORT-NAME>**sint16**</SHORT-NAME> <CATEGORY>**FIXED\_LENGTH**</CATEGORY> <BASE-TYPE-SIZE>**16**</BASE-TYPE-SIZE>**

**<MEM-ALIGNMENT>**16**</MEM-ALIGNMENT>**

**<BASE-TYPE-ENCODING>**2C**</BASE-TYPE-ENCODING>**

**<BYTE-ORDER>**MOST-SIGNIFICANT-BYTE-LAST**</BYTE-ORDER> <NATIVE-DECLARATION>**std::int16\_t**</NATIVE-DECLARATION>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**<TYPE-EMITTER>**cstdint.h**</TYPE-EMITTER>**

sint16**</BASE-TYPE-REF> </SW-DATA-DEF-PROPS-CONDITIONAL>**

**</SW-BASE-TYPE>**

exemplary.

<span id="page-8-0"></span>**2.2.2 sint16**

AUTOSAR AP Release 18-03

The *sint16* [ImplementationDataType](#page-28-0) will be mapped to signed integer type of the C++ standard library with width of exactly 16 bit. Negative values are represented

**[SWS\_APT\_00006] Platform specific settings in [SwBaseType](#page-31-0)** *sint16* d The setting of [memAlignment](#page-23-3) and [byteOrder](#page-23-4) in [SwBaseType](#page-31-0) *sint16* is platform-specific. c

It means that the values for [memAlignment](#page-23-3) and [byteOrder](#page-23-4) that are shown in the

<span id="page-9-2"></span>**[SWS\_APT\_00007] primitive Implementation Data Type** *sint32* d The primitive Implementation Data Type *sint32* is classified by the [category](#page-27-0) VALUE and directly refers

**Listing 2.7: sint32 ImplementationDataType**

<span id="page-9-3"></span>**[SWS\_APT\_00008] [SwBaseType](#page-31-0)** *sint32* d The *sint32* [SwBaseType](#page-31-0) is classified by the [category](#page-27-0) FIXED\_LENGTH and has the [nativeDeclaration](#page-24-0) set to *std::int32\_t*. The [baseTypeSize](#page-23-2) is set to 32 bit and the [baseTypeEncoding](#page-23-1) to 2C (2's comple-

**Listing 2.8: sint32 SwBaseType**

The *sint32* [ImplementationDataType](#page-28-0) will be mapped to signed integer type of the C++ standard library with width of exactly 32 bit. Negative values are represented

— AUTOSAR CONFIDENTIAL —

Document ID 875: AUTOSAR\_SWS\_AdaptivePlatformTypes

**<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/AUTOSAR\_Platform/BaseTypes/

the *sint32* [SwBaseType](#page-31-0) in its [SwDataDefProps](#page-31-1). c*[\(RS\\_AP\\_00111\)](#page-5-2)*

<span id="page-9-1"></span>using 2's complement. No padding bits are defined.

*[\(RS\\_AP\\_00111\)](#page-5-2)*

<span id="page-9-0"></span>**2.2.3 sint32**

listing above are only exemplary.

**<IMPLEMENTATION-DATA-TYPE>**

**<SW-DATA-DEF-PROPS>**

**</SW-DATA-DEF-PROPS>**

ment). c*[\(RS\\_AP\\_00111\)](#page-5-2)*

**<SW-BASE-TYPE>**

**</SW-BASE-TYPE>**

10 of 39

**</IMPLEMENTATION-DATA-TYPE>**

**<SHORT-NAME>**sint32**</SHORT-NAME> <CATEGORY>**VALUE**</CATEGORY>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**<SHORT-NAME>**sint32**</SHORT-NAME> <CATEGORY>**FIXED\_LENGTH**</CATEGORY> <BASE-TYPE-SIZE>**32**</BASE-TYPE-SIZE>**

**<MEM-ALIGNMENT>**32**</MEM-ALIGNMENT>**

<span id="page-9-4"></span>using 2's complement. No padding bits are defined.

**<BASE-TYPE-ENCODING>**2C**</BASE-TYPE-ENCODING>**

**<BYTE-ORDER>**MOST-SIGNIFICANT-BYTE-LAST**</BYTE-ORDER> <NATIVE-DECLARATION>**std::int32\_t**</NATIVE-DECLARATION>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**<TYPE-EMITTER>**cstdint.h**</TYPE-EMITTER>**

sint32**</BASE-TYPE-REF> </SW-DATA-DEF-PROPS-CONDITIONAL>** AUTOSAR AP Release 18-03

**[SWS\_APT\_00009] Platform specific settings in [SwBaseType](#page-31-0)** *sint32* d The setting of [memAlignment](#page-23-3) and [byteOrder](#page-23-4) in [SwBaseType](#page-31-0) *sint32* is platform-specific. c

It means that the values for [memAlignment](#page-23-3) and [byteOrder](#page-23-4) that are shown in the

<span id="page-10-1"></span>**[SWS\_APT\_00010] primitive Implementation Data Type** *sint64* d The primitive Implementation Data Type *sint64* is classified by the [category](#page-27-0) VALUE and directly refers

**Listing 2.9: sint64 ImplementationDataType**

<span id="page-10-2"></span>**[SWS\_APT\_00011] [SwBaseType](#page-31-0)** *sint64* d The *sint64* [SwBaseType](#page-31-0) is classified by the [category](#page-27-0) FIXED\_LENGTH and has the [nativeDeclaration](#page-24-0) set to *std::int64\_t*. The [baseTypeSize](#page-23-2) is set to 64 bit and the [baseTypeEncoding](#page-23-1) to 2C (2's comple-

**Listing 2.10: sint64 SwBaseType**

The *sint64* [ImplementationDataType](#page-28-0) will be mapped to signed integer type of the C++ standard library with width of exactly 64 bit. Negative values are represented

<span id="page-10-3"></span>**[SWS\_APT\_00012] Platform specific settings in [SwBaseType](#page-31-0)** *sint64* d The setting of [memAlignment](#page-23-3) and [byteOrder](#page-23-4) in [SwBaseType](#page-31-0) *sint64* is platform-specific. c

— AUTOSAR CONFIDENTIAL —

Document ID 875: AUTOSAR\_SWS\_AdaptivePlatformTypes

**<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/AUTOSAR\_Platform/BaseTypes/

the *sint64* [SwBaseType](#page-31-0) in its [SwDataDefProps](#page-31-1). c*[\(RS\\_AP\\_00111\)](#page-5-2)*

*[\(RS\\_AP\\_00111\)](#page-5-2)*

<span id="page-10-0"></span>**2.2.4 sint64**

listing above are only exemplary.

**<IMPLEMENTATION-DATA-TYPE>**

**<SW-DATA-DEF-PROPS>**

**</SW-DATA-DEF-PROPS>**

ment). c*[\(RS\\_AP\\_00111\)](#page-5-2)*

**<SW-BASE-TYPE>**

**</SW-BASE-TYPE>**

*[\(RS\\_AP\\_00111\)](#page-5-2)*

11 of 39

**</IMPLEMENTATION-DATA-TYPE>**

**<SHORT-NAME>**sint64**</SHORT-NAME> <CATEGORY>**VALUE**</CATEGORY>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**<SHORT-NAME>**sint64**</SHORT-NAME> <CATEGORY>**FIXED\_LENGTH**</CATEGORY> <BASE-TYPE-SIZE>**64**</BASE-TYPE-SIZE>**

**<MEM-ALIGNMENT>**64**</MEM-ALIGNMENT>**

using 2's complement. No padding bits are defined.

**<BASE-TYPE-ENCODING>**2C**</BASE-TYPE-ENCODING>**

**<BYTE-ORDER>**MOST-SIGNIFICANT-BYTE-LAST**</BYTE-ORDER> <NATIVE-DECLARATION>**std::int64\_t**</NATIVE-DECLARATION>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**<TYPE-EMITTER>**cstdint.h**</TYPE-EMITTER>**

sint64**</BASE-TYPE-REF> </SW-DATA-DEF-PROPS-CONDITIONAL>** AUTOSAR AP Release 18-03

It means that the values for [memAlignment](#page-23-3) and [byteOrder](#page-23-4) that are shown in the

<span id="page-11-1"></span>**[SWS\_APT\_00013] primitive Implementation Data Type** *sint8\_least* d The primitive Implementation Data Type *sint8\_least* is classified by the [category](#page-27-0) VALUE and directly refers the *sint8\_least* [SwBaseType](#page-31-0) in its [SwDataDefProps](#page-31-1). c*[\(RS\\_AP\\_00111\)](#page-5-2)*

**Listing 2.11: sint8\_least ImplementationDataType**

<span id="page-11-2"></span>**[SWS\_APT\_00014] [SwBaseType](#page-31-0)** *sint8\_least* d The *sint8\_least* [SwBaseType](#page-31-0) is classified by the [category](#page-27-0) FIXED\_LENGTH and has the [nativeDeclaration](#page-24-0) set to *std::int\_least8\_t*. The [baseTypeEncoding](#page-23-1) is set to 2C (2's complement). c

**Listing 2.12: sint8\_least SwBaseType**

The *sint8\_least* [ImplementationDataType](#page-28-0) will be mapped to signed integer type of

<span id="page-11-3"></span>**[SWS\_APT\_00015] Platform specific settings in [SwBaseType](#page-31-0)** *sint8\_least* d The setting of [baseTypeSize](#page-23-2) and [memAlignment](#page-23-3) in [SwBaseType](#page-31-0) *sint8\_least* is

It means that the values for [baseTypeSize](#page-23-2) and [memAlignment](#page-23-3) that are shown in

— AUTOSAR CONFIDENTIAL —

Document ID 875: AUTOSAR\_SWS\_AdaptivePlatformTypes

**<NATIVE-DECLARATION>**std::int\_least8\_t**</NATIVE-DECLARATION>**

**<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/AUTOSAR\_Platform/BaseTypes/

listing above are only exemplary.

**<IMPLEMENTATION-DATA-TYPE>**

**<SW-DATA-DEF-PROPS>**

**</SW-DATA-DEF-PROPS>**

*[\(RS\\_AP\\_00111\)](#page-5-2)*

**<SW-BASE-TYPE>**

**</SW-BASE-TYPE>**

12 of 39

**</IMPLEMENTATION-DATA-TYPE>**

**<CATEGORY>**VALUE**</CATEGORY>**

**<SHORT-NAME>**sint8\_least**</SHORT-NAME>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**</SW-DATA-DEF-PROPS-CONDITIONAL>**

**<TYPE-EMITTER>**cstdint.h**</TYPE-EMITTER>**

**<SHORT-NAME>**sint8\_least**</SHORT-NAME> <CATEGORY>**FIXED\_LENGTH**</CATEGORY> <BASE-TYPE-SIZE>**32**</BASE-TYPE-SIZE>**

**<MEM-ALIGNMENT>**32**</MEM-ALIGNMENT>**

the C++ standard library with a minimum of 8 bits.

platform-specific. c*[\(RS\\_AP\\_00111\)](#page-5-2)*

the listing above are only exemplary.

**<BASE-TYPE-ENCODING>**2C**</BASE-TYPE-ENCODING>**

sint8\_least**</BASE-TYPE-REF>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

<span id="page-11-0"></span>**2.2.5 sint8\_least**

AUTOSAR AP Release 18-03

<span id="page-12-1"></span>**[SWS\_APT\_00016] primitive Implementation Data Type** *sint16\_least* d The primitive Implementation Data Type *sint16\_least* is classified by the [category](#page-27-0) VALUE and directly refers the *sint16\_least* [SwBaseType](#page-31-0) in its [SwDataDefProps](#page-31-1). c

**Listing 2.13: sint16\_least ImplementationDataType**

<span id="page-12-2"></span>**[SWS\_APT\_00017] [SwBaseType](#page-31-0)** *sint16\_least* d The *sint16\_least* [SwBaseType](#page-31-0) is classified by the [category](#page-27-0) FIXED\_LENGTH and has the [nativeDeclaration](#page-24-0) set to *std::int\_least16\_t*. The [baseTypeEncoding](#page-23-1) is set to 2C (2's complement). c

**Listing 2.14: sint16\_least SwBaseType**

The *sint16\_least* [ImplementationDataType](#page-28-0) will be mapped to signed integer type

**[SWS\_APT\_00018] Platform specific settings in [SwBaseType](#page-31-0)** *sint16\_least* d The setting of [baseTypeSize](#page-23-2), [memAlignment](#page-23-3) and [byteOrder](#page-23-4) in [SwBaseType](#page-31-0)

It means that the values for [baseTypeSize](#page-23-2), [memAlignment](#page-23-3) and [byteOrder](#page-23-4) that

— AUTOSAR CONFIDENTIAL —

Document ID 875: AUTOSAR\_SWS\_AdaptivePlatformTypes

**<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/AUTOSAR\_Platform/BaseTypes/

<span id="page-12-0"></span>**2.2.6 sint16\_least**

*[\(RS\\_AP\\_00111\)](#page-5-2)*

*[\(RS\\_AP\\_00111\)](#page-5-2)*

**<SW-BASE-TYPE>**

**</SW-BASE-TYPE>**

13 of 39

**<IMPLEMENTATION-DATA-TYPE>**

**<SW-DATA-DEF-PROPS>**

**</SW-DATA-DEF-PROPS>**

**</IMPLEMENTATION-DATA-TYPE>**

**<CATEGORY>**VALUE**</CATEGORY>**

**<SHORT-NAME>**sint16\_least**</SHORT-NAME>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**</SW-DATA-DEF-PROPS-CONDITIONAL>**

**<TYPE-EMITTER>**cstdint.h**</TYPE-EMITTER>**

**<SHORT-NAME>**sint16\_least**</SHORT-NAME> <CATEGORY>**FIXED\_LENGTH**</CATEGORY> <BASE-TYPE-SIZE>**32**</BASE-TYPE-SIZE>**

<span id="page-12-3"></span>of the C++ standard library with a minimum of 16 bits.

*sint16\_least* is platform-specific. c*[\(RS\\_AP\\_00111\)](#page-5-2)*

are shown in the listing above are only exemplary.

**<MEM-ALIGNMENT>**32**</MEM-ALIGNMENT>**

**<BASE-TYPE-ENCODING>**2C**</BASE-TYPE-ENCODING>**

**<BYTE-ORDER>**MOST-SIGNIFICANT-BYTE-LAST**</BYTE-ORDER>**

**<NATIVE-DECLARATION>**std::int\_least16\_t**</NATIVE-DECLARATION>**

sint16\_least**</BASE-TYPE-REF>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

AUTOSAR AP Release 18-03

<span id="page-13-1"></span>**[SWS\_APT\_00019] primitive Implementation Data Type** *sint32\_least* d The primitive Implementation Data Type *sint32\_least* is classified by the [category](#page-27-0) VALUE and directly refers the *sint32\_least* [SwBaseType](#page-31-0) in its [SwDataDefProps](#page-31-1). c

**Listing 2.15: sint32\_least ImplementationDataType**

<span id="page-13-2"></span>**[SWS\_APT\_00020] [SwBaseType](#page-31-0)** *sint32\_least* d The *sint32\_least* [SwBaseType](#page-31-0) is classified by the [category](#page-27-0) FIXED\_LENGTH and has the [nativeDeclaration](#page-24-0) set to *std::int\_least32\_t*. The [baseTypeEncoding](#page-23-1) is set to 2C (2's complement). c

**Listing 2.16: sint32\_least SwBaseType**

The *sint32\_least* [ImplementationDataType](#page-28-0) will be mapped to signed integer type

**[SWS\_APT\_00021] Platform specific settings in [SwBaseType](#page-31-0)** *sint32\_least* d The setting of [baseTypeSize](#page-23-2), [memAlignment](#page-23-3) and [byteOrder](#page-23-4) in [SwBaseType](#page-31-0)

It means that the values for [baseTypeSize](#page-23-2), [memAlignment](#page-23-3) and [byteOrder](#page-23-4) that

— AUTOSAR CONFIDENTIAL —

Document ID 875: AUTOSAR\_SWS\_AdaptivePlatformTypes

**<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/AUTOSAR\_Platform/BaseTypes/

<span id="page-13-0"></span>**2.2.7 sint32\_least**

*[\(RS\\_AP\\_00111\)](#page-5-2)*

*[\(RS\\_AP\\_00111\)](#page-5-2)* .

**<SW-BASE-TYPE>**

**</SW-BASE-TYPE>**

14 of 39

**<IMPLEMENTATION-DATA-TYPE>**

**<SW-DATA-DEF-PROPS>**

**</SW-DATA-DEF-PROPS>**

**</IMPLEMENTATION-DATA-TYPE>**

**<CATEGORY>**VALUE**</CATEGORY>**

**<SHORT-NAME>**sint32\_least**</SHORT-NAME>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**</SW-DATA-DEF-PROPS-CONDITIONAL>**

**<TYPE-EMITTER>**cstdint.h**</TYPE-EMITTER>**

**<SHORT-NAME>**sint32\_least**</SHORT-NAME> <CATEGORY>**FIXED\_LENGTH**</CATEGORY> <BASE-TYPE-SIZE>**32**</BASE-TYPE-SIZE>**

<span id="page-13-3"></span>of the C++ standard library with a minimum of 32 bits.

*sint32\_least* is platform-specific. c*[\(RS\\_AP\\_00111\)](#page-5-2)*

are shown in the listing above are only exemplary.

**<MEM-ALIGNMENT>**32**</MEM-ALIGNMENT>**

**<BASE-TYPE-ENCODING>**2C**</BASE-TYPE-ENCODING>**

**<BYTE-ORDER>**MOST-SIGNIFICANT-BYTE-LAST**</BYTE-ORDER>**

**<NATIVE-DECLARATION>**std::int\_least32\_t**</NATIVE-DECLARATION>**

sint32\_least**</BASE-TYPE-REF>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

AUTOSAR AP Release 18-03

<span id="page-14-2"></span>**[SWS\_APT\_00022] primitive Implementation Data Type** *uint8* d The primitive Implementation Data Type *uint8* is classified by the [category](#page-27-0) VALUE and directly refers

**Listing 2.17: uint8 ImplementationDataType**

<span id="page-14-3"></span>**[SWS\_APT\_00023] [SwBaseType](#page-31-0)** *uint8* d The *uint8* [SwBaseType](#page-31-0) is classified by the [category](#page-27-0) FIXED\_LENGTH and has the [nativeDeclaration](#page-24-0) set to *std::uint8\_t*. The [baseTypeSize](#page-23-2) is set to 8 bit and the [baseTypeEncoding](#page-23-1) to NONE. c

**Listing 2.18: uint8 SwBaseType**

The *uint8* [ImplementationDataType](#page-28-0) will be mapped to unsigned integer type of the

**[SWS\_APT\_00024] Platform specific settings in [SwBaseType](#page-31-0)** *uint8* d The setting

It means that the value for [memAlignment](#page-23-3) that is shown in the listing above is only

— AUTOSAR CONFIDENTIAL —

Document ID 875: AUTOSAR\_SWS\_AdaptivePlatformTypes

**<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/AUTOSAR\_Platform/BaseTypes/

the *uint8* [SwBaseType](#page-31-0) in its [SwDataDefProps](#page-31-1). c*[\(RS\\_AP\\_00111\)](#page-5-2)*

<span id="page-14-0"></span>**2.3 Unsigned Integer**

**<IMPLEMENTATION-DATA-TYPE>**

**<SW-DATA-DEF-PROPS>**

**</SW-DATA-DEF-PROPS>**

*[\(RS\\_AP\\_00111\)](#page-5-2)*

**<SW-BASE-TYPE>**

**</SW-BASE-TYPE>**

exemplary.

15 of 39

**</IMPLEMENTATION-DATA-TYPE>**

**<SHORT-NAME>**uint8**</SHORT-NAME> <CATEGORY>**VALUE**</CATEGORY>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**<SHORT-NAME>**uint8**</SHORT-NAME> <CATEGORY>**FIXED\_LENGTH**</CATEGORY> <BASE-TYPE-SIZE>**8**</BASE-TYPE-SIZE>**

**<MEM-ALIGNMENT>**8**</MEM-ALIGNMENT>**

**<BASE-TYPE-ENCODING>**NONE**</BASE-TYPE-ENCODING>**

**<NATIVE-DECLARATION>**std::uint8\_t**</NATIVE-DECLARATION>**

<span id="page-14-4"></span>C++ standard library with width of exactly 8 bit. No padding bits are defined.

of [memAlignment](#page-23-3) in [SwBaseType](#page-31-0) *uint8* is platform-specific. c*[\(RS\\_AP\\_00111\)](#page-5-2)*

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

uint8**</BASE-TYPE-REF> </SW-DATA-DEF-PROPS-CONDITIONAL>**

**<TYPE-EMITTER>**cstdint.h**</TYPE-EMITTER>**

<span id="page-14-1"></span>**2.3.1 uint8**

AUTOSAR AP Release 18-03

<span id="page-15-1"></span>**[SWS\_APT\_00025] primitive Implementation Data Type** *uint16* d The primitive Implementation Data Type *uint16* is classified by the [category](#page-27-0) VALUE and directly refers

**Listing 2.19: uint16 ImplementationDataType**

<span id="page-15-2"></span>**[SWS\_APT\_00026] [SwBaseType](#page-31-0)** *uint16* d The *uint16* [SwBaseType](#page-31-0) is classified by the [category](#page-27-0) FIXED\_LENGTH and has the [nativeDeclaration](#page-24-0) set to *std::uint16\_t*. The [baseTypeSize](#page-23-2) is set to 16 bit and the [baseTypeEncoding](#page-23-1) to

**Listing 2.20: uint16 SwBaseType**

The *uint16* [ImplementationDataType](#page-28-0) will be mapped to unsigned integer type of the C++ standard library with width of exactly 16 bit. No padding bits are defined.

<span id="page-15-3"></span>**[SWS\_APT\_00027] Platform specific settings in [SwBaseType](#page-31-0)** *uint16* d The setting of [memAlignment](#page-23-3) and [byteOrder](#page-23-4) in [SwBaseType](#page-31-0) *uint16* is platform-specific. c

It means that the values for [memAlignment](#page-23-3) and [byteOrder](#page-23-4) that are shown in the

— AUTOSAR CONFIDENTIAL —

Document ID 875: AUTOSAR\_SWS\_AdaptivePlatformTypes

**<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/AUTOSAR\_Platform/BaseTypes/

the *uint16* [SwBaseType](#page-31-0) in its [SwDataDefProps](#page-31-1). c*[\(RS\\_AP\\_00111\)](#page-5-2)*

<span id="page-15-0"></span>**2.3.2 uint16**

**<IMPLEMENTATION-DATA-TYPE>**

**<SW-DATA-DEF-PROPS>**

**</SW-DATA-DEF-PROPS>**

NONE. c*[\(RS\\_AP\\_00111\)](#page-5-2)*

**<SW-BASE-TYPE>**

**</SW-BASE-TYPE>**

*[\(RS\\_AP\\_00111\)](#page-5-2)*

16 of 39

listing above are only exemplary.

**</IMPLEMENTATION-DATA-TYPE>**

**<SHORT-NAME>**uint16**</SHORT-NAME> <CATEGORY>**VALUE**</CATEGORY>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**<SHORT-NAME>**uint16**</SHORT-NAME> <CATEGORY>**FIXED\_LENGTH**</CATEGORY> <BASE-TYPE-SIZE>**16**</BASE-TYPE-SIZE>**

**<MEM-ALIGNMENT>**16**</MEM-ALIGNMENT>**

**<BASE-TYPE-ENCODING>**NONE**</BASE-TYPE-ENCODING>**

**<BYTE-ORDER>**MOST-SIGNIFICANT-BYTE-LAST**</BYTE-ORDER> <NATIVE-DECLARATION>**std::uint16\_t**</NATIVE-DECLARATION>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**<TYPE-EMITTER>**cstdint.h**</TYPE-EMITTER>**

uint16**</BASE-TYPE-REF> </SW-DATA-DEF-PROPS-CONDITIONAL>** AUTOSAR AP Release 18-03

<span id="page-16-1"></span>**[SWS\_APT\_00028] primitive Implementation Data Type** *uint32* d The primitive Implementation Data Type *uint32* is classified by the [category](#page-27-0) VALUE and directly refers

**Listing 2.21: uint32 ImplementationDataType**

<span id="page-16-2"></span>**[SWS\_APT\_00029] [SwBaseType](#page-31-0)** *uint32* d The *uint32* [SwBaseType](#page-31-0) is classified by the [category](#page-27-0) FIXED\_LENGTH and has the [nativeDeclaration](#page-24-0) set to *std::uint32\_t*. The [baseTypeSize](#page-23-2) is set to 32 bit and the [baseTypeEncoding](#page-23-1) to

**Listing 2.22: uint32 SwBaseType**

The *uint32* [ImplementationDataType](#page-28-0) will be mapped to unsigned integer type of the C++ standard library with width of exactly 32 bit. No padding bits are defined.

<span id="page-16-3"></span>**[SWS\_APT\_00030] Platform specific settings in [SwBaseType](#page-31-0)** *uint32* d The setting of [memAlignment](#page-23-3) and [byteOrder](#page-23-4) in [SwBaseType](#page-31-0) *uint32* is platform-specific. c

It means that the values for [memAlignment](#page-23-3) and [byteOrder](#page-23-4) that are shown in the

— AUTOSAR CONFIDENTIAL —

Document ID 875: AUTOSAR\_SWS\_AdaptivePlatformTypes

**<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/AUTOSAR\_Platform/BaseTypes/

the *uint32* [SwBaseType](#page-31-0) in its [SwDataDefProps](#page-31-1). c*[\(RS\\_AP\\_00111\)](#page-5-2)*

<span id="page-16-0"></span>**2.3.3 uint32**

**<IMPLEMENTATION-DATA-TYPE>**

**<SW-DATA-DEF-PROPS>**

**</SW-DATA-DEF-PROPS>**

NONE. c*[\(RS\\_AP\\_00111\)](#page-5-2)*

**<SW-BASE-TYPE>**

**</SW-BASE-TYPE>**

*[\(RS\\_AP\\_00111\)](#page-5-2)*

17 of 39

listing above are only exemplary.

**</IMPLEMENTATION-DATA-TYPE>**

**<SHORT-NAME>**uint32**</SHORT-NAME> <CATEGORY>**VALUE**</CATEGORY>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**<SHORT-NAME>**uint32**</SHORT-NAME> <CATEGORY>**FIXED\_LENGTH**</CATEGORY> <BASE-TYPE-SIZE>**32**</BASE-TYPE-SIZE>**

**<MEM-ALIGNMENT>**32**</MEM-ALIGNMENT>**

**<BASE-TYPE-ENCODING>**NONE**</BASE-TYPE-ENCODING>**

**<BYTE-ORDER>**MOST-SIGNIFICANT-BYTE-LAST**</BYTE-ORDER> <NATIVE-DECLARATION>**std::uint32\_t**</NATIVE-DECLARATION>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**<TYPE-EMITTER>**cstdint.h**</TYPE-EMITTER>**

uint32**</BASE-TYPE-REF> </SW-DATA-DEF-PROPS-CONDITIONAL>** AUTOSAR AP Release 18-03

<span id="page-17-1"></span>**[SWS\_APT\_00031] primitive Implementation Data Type** *uint64* d The primitive Implementation Data Type *uint64* is classified by the [category](#page-27-0) VALUE and directly refers

**Listing 2.23: uint64 ImplementationDataType**

<span id="page-17-2"></span>**[SWS\_APT\_00032] [SwBaseType](#page-31-0)** *uint64* d The *uint64* [SwBaseType](#page-31-0) is classified by the [category](#page-27-0) FIXED\_LENGTH and has the [nativeDeclaration](#page-24-0) set to *std::uint64\_t*. The [baseTypeSize](#page-23-2) is set to 64 bit and the [baseTypeEncoding](#page-23-1) to

**Listing 2.24: uint64 SwBaseType**

The *uint64* [ImplementationDataType](#page-28-0) will be mapped to unsigned integer type of the C++ standard library with width of exactly 64 bit. No padding bits are defined.

<span id="page-17-3"></span>**[SWS\_APT\_00033] Platform specific settings in [SwBaseType](#page-31-0)** *uint64* d The setting of [memAlignment](#page-23-3) and [byteOrder](#page-23-4) in [SwBaseType](#page-31-0) *uint64* is platform-specific. c

It means that the values for [memAlignment](#page-23-3) and [byteOrder](#page-23-4) that are shown in the

— AUTOSAR CONFIDENTIAL —

Document ID 875: AUTOSAR\_SWS\_AdaptivePlatformTypes

**<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/AUTOSAR\_Platform/BaseTypes/

the *uint64* [SwBaseType](#page-31-0) in its [SwDataDefProps](#page-31-1). c*[\(RS\\_AP\\_00111\)](#page-5-2)*

<span id="page-17-0"></span>**2.3.4 uint64**

**<IMPLEMENTATION-DATA-TYPE>**

**<SW-DATA-DEF-PROPS>**

**</SW-DATA-DEF-PROPS>**

NONE. c*[\(RS\\_AP\\_00111\)](#page-5-2)*

**<SW-BASE-TYPE>**

**</SW-BASE-TYPE>**

*[\(RS\\_AP\\_00111\)](#page-5-2)*

18 of 39

listing above are only exemplary.

**</IMPLEMENTATION-DATA-TYPE>**

**<SHORT-NAME>**uint64**</SHORT-NAME> <CATEGORY>**VALUE**</CATEGORY>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**<SHORT-NAME>**uint64**</SHORT-NAME> <CATEGORY>**FIXED\_LENGTH**</CATEGORY> <BASE-TYPE-SIZE>**64**</BASE-TYPE-SIZE>**

**<MEM-ALIGNMENT>**64**</MEM-ALIGNMENT>**

**<BASE-TYPE-ENCODING>**NONE**</BASE-TYPE-ENCODING>**

**<BYTE-ORDER>**MOST-SIGNIFICANT-BYTE-LAST**</BYTE-ORDER> <NATIVE-DECLARATION>**std::uint64\_t**</NATIVE-DECLARATION>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**<TYPE-EMITTER>**cstdint.h**</TYPE-EMITTER>**

uint64**</BASE-TYPE-REF> </SW-DATA-DEF-PROPS-CONDITIONAL>** AUTOSAR AP Release 18-03

<span id="page-18-2"></span>**[SWS\_APT\_00034] primitive Implementation Data Type** *uint8\_least* d The primitive Implementation Data Type *uint8\_least* is classified by the [category](#page-27-0) VALUE and directly refers the *uint8\_least* [SwBaseType](#page-31-0) in its [SwDataDefProps](#page-31-1). c*[\(RS\\_AP\\_00111\)](#page-5-2)*

**Listing 2.25: uint8\_least ImplementationDataType**

<span id="page-18-3"></span>**[SWS\_APT\_00035] [SwBaseType](#page-31-0)** *uint8\_least* d The *uint8\_least* [SwBaseType](#page-31-0) is classified by the [category](#page-27-0) FIXED\_LENGTH and has the [nativeDeclaration](#page-24-0) set to

**Listing 2.26: uint8\_least SwBaseType**

The *uint8\_least* [ImplementationDataType](#page-28-0) will be mapped to unsigned integer type

<span id="page-18-4"></span>**[SWS\_APT\_00036] Platform specific settings in [SwBaseType](#page-31-0)** *uint8\_least* d The setting of [baseTypeSize](#page-23-2) and [memAlignment](#page-23-3) in [SwBaseType](#page-31-0) *uint8\_least* is

It means that the values for [baseTypeSize](#page-23-2) and [memAlignment](#page-23-3) that are shown in

<span id="page-18-5"></span>**[SWS\_APT\_00037] primitive Implementation Data Type** *uint16\_least* d The primitive Implementation Data Type *uint16\_least* is classified by the [category](#page-27-0) VALUE

— AUTOSAR CONFIDENTIAL —

Document ID 875: AUTOSAR\_SWS\_AdaptivePlatformTypes

*std::uint\_least8\_t*. The [baseTypeEncoding](#page-23-1) is set to NONE. c*[\(RS\\_AP\\_00111\)](#page-5-2)*

**<NATIVE-DECLARATION>**std::uint\_least8\_t**</NATIVE-DECLARATION>**

**<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/AUTOSAR\_Platform/BaseTypes/

<span id="page-18-0"></span>**2.3.5 uint8\_least**

**<IMPLEMENTATION-DATA-TYPE>**

**<SW-DATA-DEF-PROPS>**

**</SW-DATA-DEF-PROPS>**

**<SW-BASE-TYPE>**

**</SW-BASE-TYPE>**

<span id="page-18-1"></span>**2.3.6 uint16\_least**

19 of 39

platform-specific. c*[\(RS\\_AP\\_00111\)](#page-5-2)*

the listing above are only exemplary.

**</IMPLEMENTATION-DATA-TYPE>**

**<CATEGORY>**VALUE**</CATEGORY>**

**<SHORT-NAME>**uint8\_least**</SHORT-NAME>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**</SW-DATA-DEF-PROPS-CONDITIONAL>**

**<TYPE-EMITTER>**cstdint.h**</TYPE-EMITTER>**

**<SHORT-NAME>**uint8\_least**</SHORT-NAME> <CATEGORY>**FIXED\_LENGTH**</CATEGORY> <BASE-TYPE-SIZE>**32**</BASE-TYPE-SIZE>**

**<MEM-ALIGNMENT>**32**</MEM-ALIGNMENT>**

of the C++ standard library with a minimum of 8 bits.

**<BASE-TYPE-ENCODING>**NONE**</BASE-TYPE-ENCODING>**

uint8\_least**</BASE-TYPE-REF>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

AUTOSAR AP Release 18-03

and directly refers the *uint16\_least* [SwBaseType](#page-31-0) in its [SwDataDefProps](#page-31-1). c

**Listing 2.27: uint16\_least ImplementationDataType**

<span id="page-19-1"></span>**[SWS\_APT\_00038] [SwBaseType](#page-31-0)** *uint16\_least* d The *uint16\_least* [SwBaseType](#page-31-0) is classified by the [category](#page-27-0) FIXED\_LENGTH and has the [nativeDeclaration](#page-24-0) set to *std::uint\_least16\_t*. The [baseTypeEncoding](#page-23-1) is set to NONE. c*[\(RS\\_AP\\_00111\)](#page-5-2)*

**Listing 2.28: uint16\_least SwBaseType**

The *uint16\_least* [ImplementationDataType](#page-28-0) will be mapped to unsigned integer

**[SWS\_APT\_00039] Platform specific settings in [SwBaseType](#page-31-0)** *uint16\_least* d The setting of [baseTypeSize](#page-23-2), [memAlignment](#page-23-3) and [byteOrder](#page-23-4) in [SwBaseType](#page-31-0)

It means that the values for [baseTypeSize](#page-23-2), [memAlignment](#page-23-3) and [byteOrder](#page-23-4) that

<span id="page-19-3"></span>**[SWS\_APT\_00040] primitive Implementation Data Type** *uint32\_least* d The primitive Implementation Data Type *uint32\_least* is classified by the [category](#page-27-0) VALUE and directly refers the *uint32\_least* [SwBaseType](#page-31-0) in its [SwDataDefProps](#page-31-1). c

**Listing 2.29: uint32\_least ImplementationDataType**

— AUTOSAR CONFIDENTIAL —

Document ID 875: AUTOSAR\_SWS\_AdaptivePlatformTypes

**<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/AUTOSAR\_Platform/BaseTypes/

*[\(RS\\_AP\\_00111\)](#page-5-2)*

**<IMPLEMENTATION-DATA-TYPE>**

**<SW-DATA-DEF-PROPS>**

**</SW-DATA-DEF-PROPS>**

**<SW-BASE-TYPE>**

**</SW-BASE-TYPE>**

<span id="page-19-0"></span>**2.3.7 uint32\_least**

*[\(RS\\_AP\\_00111\)](#page-5-2)*

20 of 39

**</IMPLEMENTATION-DATA-TYPE>**

**<CATEGORY>**VALUE**</CATEGORY>**

**<SHORT-NAME>**uint16\_least**</SHORT-NAME>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**</SW-DATA-DEF-PROPS-CONDITIONAL>**

**<TYPE-EMITTER>**cstdint.h**</TYPE-EMITTER>**

**<SHORT-NAME>**uint16\_least**</SHORT-NAME> <CATEGORY>**FIXED\_LENGTH**</CATEGORY> <BASE-TYPE-SIZE>**32**</BASE-TYPE-SIZE>**

**<MEM-ALIGNMENT>**32**</MEM-ALIGNMENT>**

**<BASE-TYPE-ENCODING>**NONE**</BASE-TYPE-ENCODING>**

<span id="page-19-2"></span>type of the C++ standard library with a minimum of 16 bits.

*uint16\_least* is platform-specific. c*[\(RS\\_AP\\_00111\)](#page-5-2)*

are shown in the listing above are only exemplary.

**<BYTE-ORDER>**MOST-SIGNIFICANT-BYTE-LAST**</BYTE-ORDER>**

**<NATIVE-DECLARATION>**std::uint\_least16\_t**</NATIVE-DECLARATION>**

uint16\_least**</BASE-TYPE-REF>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

AUTOSAR AP Release 18-03

**<IMPLEMENTATION-DATA-TYPE>**

**<SW-DATA-DEF-PROPS>**

**</SW-DATA-DEF-PROPS>**

**<SW-BASE-TYPE>**

**</SW-BASE-TYPE>**

21 of 39

**</IMPLEMENTATION-DATA-TYPE>**

**<CATEGORY>**VALUE**</CATEGORY>**

**<SHORT-NAME>**uint32\_least**</SHORT-NAME>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

**</SW-DATA-DEF-PROPS-CONDITIONAL>**

**<TYPE-EMITTER>**cstdint.h**</TYPE-EMITTER>**

**<SHORT-NAME>**uint32\_least**</SHORT-NAME> <CATEGORY>**FIXED\_LENGTH**</CATEGORY> <BASE-TYPE-SIZE>**32**</BASE-TYPE-SIZE>**

**<MEM-ALIGNMENT>**32**</MEM-ALIGNMENT>**

**<BASE-TYPE-ENCODING>**NONE**</BASE-TYPE-ENCODING>**

<span id="page-20-1"></span>type of the C++ standard library with a minimum of 32 bits.

*uint32\_least* is platform-specific. c*[\(RS\\_AP\\_00111\)](#page-5-2)*

are shown in the listing above are only exemplary.

**<BYTE-ORDER>**MOST-SIGNIFICANT-BYTE-LAST**</BYTE-ORDER>**

**<NATIVE-DECLARATION>**std::uint\_least32\_t**</NATIVE-DECLARATION>**

uint32\_least**</BASE-TYPE-REF>**

**<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/AUTOSAR\_Platform/BaseTypes/

<span id="page-20-0"></span>**[SWS\_APT\_00041] [SwBaseType](#page-31-0)** *uint32\_least* d The *uint32\_least* [SwBaseType](#page-31-0) is classified by the [category](#page-27-0) FIXED\_LENGTH and has the [nativeDeclaration](#page-24-0) set to *std::uint\_least32\_t*. The [baseTypeEncoding](#page-23-1) is set to NONE. c*[\(RS\\_AP\\_00111\)](#page-5-2)*

**Listing 2.30: uint32\_least SwBaseType**

The *uint32\_least* [ImplementationDataType](#page-28-0) will be mapped to unsigned integer

**[SWS\_APT\_00042] Platform specific settings in [SwBaseType](#page-31-0)** *uint32\_least* d The setting of [baseTypeSize](#page-23-2), [memAlignment](#page-23-3) and [byteOrder](#page-23-4) in [SwBaseType](#page-31-0)

It means that the values for [baseTypeSize](#page-23-2), [memAlignment](#page-23-3) and [byteOrder](#page-23-4) that

— AUTOSAR CONFIDENTIAL —

Document ID 875: AUTOSAR\_SWS\_AdaptivePlatformTypes

**<SW-DATA-DEF-PROPS-VARIANTS>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

AUTOSAR AP Release 18-03

<span id="page-21-2"></span>**[SWS\_APT\_00043] primitive Implementation Data Type** *float32* d The primitive Implementation Data Type *float32* is classified by the [category](#page-27-0) VALUE and directly

**Listing 2.31: Float32 ImplementationDataType**

<span id="page-21-3"></span>**[SWS\_APT\_00044] [SwBaseType](#page-31-0)** *float32* d The *float32* [SwBaseType](#page-31-0) is classified by the [category](#page-27-0) FIXED\_LENGTH and has the [nativeDeclaration](#page-24-0) set to *float*. The [baseTypeSize](#page-23-2) is set to 32 bit and the [baseTypeEncoding](#page-23-1) to IEEE754 [\[5\]](#page-3-4). c

**Listing 2.32: Float32 SwBaseType**

The *float32* [ImplementationDataType](#page-28-0) will be mapped in C++ to the single precision

**[SWS\_APT\_00045] Platform specific settings in [SwBaseType](#page-31-0)** *float32* d The setting of [memAlignment](#page-23-3) and [byteOrder](#page-23-4) in [SwBaseType](#page-31-0) *float32* is platform-specific. c

It means that the values for [memAlignment](#page-23-3) and [byteOrder](#page-23-4) that are shown in the

— AUTOSAR CONFIDENTIAL —

Document ID 875: AUTOSAR\_SWS\_AdaptivePlatformTypes

**<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/AUTOSAR\_Platform/BaseTypes/

refers the *float32* [SwBaseType](#page-31-0) in its [SwDataDefProps](#page-31-1). c*[\(RS\\_AP\\_00111\)](#page-5-2)*

<span id="page-21-0"></span>**2.4 Float**

<span id="page-21-1"></span>**2.4.1 float32**

**<IMPLEMENTATION-DATA-TYPE>**

**<SW-DATA-DEF-PROPS>**

**</SW-DATA-DEF-PROPS>**

*[\(RS\\_AP\\_00111\)](#page-5-2)*

**<SW-BASE-TYPE>**

**</SW-BASE-TYPE>**

*[\(RS\\_AP\\_00111\)](#page-5-2)*

22 of 39

<span id="page-21-4"></span>IEEE754 32 bit floating point type.

listing above are only exemplary.

**</IMPLEMENTATION-DATA-TYPE>**

**<CATEGORY>**VALUE**</CATEGORY>**

**<SHORT-NAME>**float32**</SHORT-NAME>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**<SHORT-NAME>**float32**</SHORT-NAME> <CATEGORY>**FIXED\_LENGTH**</CATEGORY> <BASE-TYPE-SIZE>**32**</BASE-TYPE-SIZE>**

**<MEM-ALIGNMENT>**32**</MEM-ALIGNMENT>**

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

float32**</BASE-TYPE-REF> </SW-DATA-DEF-PROPS-CONDITIONAL>**

**<TYPE-EMITTER>**Platform\_Types.h**</TYPE-EMITTER>**

**<BASE-TYPE-ENCODING>**IEEE754**</BASE-TYPE-ENCODING>**

**<BYTE-ORDER>**MOST-SIGNIFICANT-BYTE-LAST**</BYTE-ORDER> <NATIVE-DECLARATION>**float**</NATIVE-DECLARATION>**

AUTOSAR AP Release 18-03

<span id="page-22-1"></span>**[SWS\_APT\_00046] primitive Implementation Data Type** *float64* d The primitive Implementation Data Type *float64* is classified by the [category](#page-27-0) VALUE and directly

**Listing 2.33: Float64 ImplementationDataType**

<span id="page-22-2"></span>**[SWS\_APT\_00047] [SwBaseType](#page-31-0)** *float64* d The *float64* [SwBaseType](#page-31-0) is classified by the [category](#page-27-0) FIXED\_LENGTH and has the [nativeDeclaration](#page-24-0) set to *double*. The [baseTypeSize](#page-23-2) is set to 64 bit and the [baseTypeEncoding](#page-23-1) to IEEE754 [\[5\]](#page-3-4). c

**Listing 2.34: Float64 SwBaseType**

The *float64* [ImplementationDataType](#page-28-0) will be mapped in C++ to the double preci-

**[SWS\_APT\_00048] Platform specific settings in [SwBaseType](#page-31-0)** *float64* d The setting of [memAlignment](#page-23-3) and [byteOrder](#page-23-4) in [SwBaseType](#page-31-0) *float64* is platform-specific. c

It means that the values for [memAlignment](#page-23-3) and [byteOrder](#page-23-4) that are shown in the

— AUTOSAR CONFIDENTIAL —

Document ID 875: AUTOSAR\_SWS\_AdaptivePlatformTypes

**<BASE-TYPE-REF DEST=**"SW-BASE-TYPE"**>**/AUTOSAR\_Platform/BaseTypes/

refers the *float64* [SwBaseType](#page-31-0) in its [SwDataDefProps](#page-31-1). c*[\(RS\\_AP\\_00111\)](#page-5-2)*

<span id="page-22-0"></span>**2.4.2 float64**

**<IMPLEMENTATION-DATA-TYPE>**

**<SW-DATA-DEF-PROPS>**

**</SW-DATA-DEF-PROPS>**

*[\(RS\\_AP\\_00111\)](#page-5-2)*

**<SW-BASE-TYPE>**

**</SW-BASE-TYPE>**

*[\(RS\\_AP\\_00111\)](#page-5-2)*

23 of 39

**</IMPLEMENTATION-DATA-TYPE>**

**<CATEGORY>**VALUE**</CATEGORY>**

**<SHORT-NAME>**float64**</SHORT-NAME>**

**<SW-DATA-DEF-PROPS-VARIANTS>**

**</SW-DATA-DEF-PROPS-VARIANTS>**

**<SHORT-NAME>**float64**</SHORT-NAME> <CATEGORY>**FIXED\_LENGTH**</CATEGORY> <BASE-TYPE-SIZE>**64**</BASE-TYPE-SIZE>**

**<MEM-ALIGNMENT>**64**</MEM-ALIGNMENT>**

<span id="page-22-3"></span>sion IEEE754 64 bit floating point type.

listing above are only exemplary.

**<SW-DATA-DEF-PROPS-CONDITIONAL>**

float64**</BASE-TYPE-REF> </SW-DATA-DEF-PROPS-CONDITIONAL>**

**<TYPE-EMITTER>**Platform\_Types.h**</TYPE-EMITTER>**

**<BASE-TYPE-ENCODING>**IEEE754**</BASE-TYPE-ENCODING>**

**<BYTE-ORDER>**MOST-SIGNIFICANT-BYTE-LAST**</BYTE-ORDER> <NATIVE-DECLARATION>**double**</NATIVE-DECLARATION>**

AUTOSAR AP Release 18-03

<span id="page-23-0"></span>**A Mentioned Class Tables**

*Class* **BaseTypeDirectDefinition** *Package* M2::MSR::AsamHdo::BaseTypes

*Base ARObject*, *BaseTypeDefinition*

BaseTypeEnco dingString

<span id="page-23-1"></span>baseTypeE ncoding

<span id="page-23-2"></span>baseTypeSi

maxBaseTy peSize

<span id="page-23-3"></span>memAlignm

ent

24 of 39

<span id="page-23-4"></span>byteOrder ByteOrderEnu m

ze

*Attribute Type Mul. Kind Note*

For the sake of completeness, this chapter contains a set of class tables representing meta-classes mentioned in the context of this document but which are not contained

1 attr This specifies, how an object of the current

**Tags:** xml.sequenceOffset=90

**Tags:** xml.sequenceOffset=70

0..1 attr This attribute specifies the byte order of the base

**Tags:** xml.sequenceOffset=110

**Tags:** xml.sequenceOffset=100

**Tags:** atp.Status=obsolete xml.sequenceOffset=80

message sequence.

PositiveInteger 0..1 attr Describes the length of the data type specified in the container in bits.

PositiveInteger 0..1 attr Describes the maximum length of the BaseType in

type.

bits.

PositiveInteger 0..1 attr This attribute describes the alignment of the

"unspecified".

— AUTOSAR CONFIDENTIAL —

BaseType is encoded, e.g. in an ECU within a

memory object in bits. E.g. "8" specifies, that the object in question is aligned to a byte while "32" specifies that it is aligned four byte. If the value is set to "0" the meaning shall be interpreted as

Document ID 875: AUTOSAR\_SWS\_AdaptivePlatformTypes

directly in the scope of describing specific meta-model semantics.

*Note* This BaseType is defined directly (as opposite to a derived BaseType)

AUTOSAR AP Release 18-03

base type in the native programming language, primarily in the Programming language C. This can then be used by a code generator to include the necessary declarations into a header file. For

0..1 attr This attribute describes the declaration of such a

shortName: "MyUnsignedInt"

nativeDeclaration: "unsigned short"

typedef unsigned short MyUnsignedInt;

If the attribute is not defined the referring ImplementationDataTypes will not be generated

If a nativeDeclaration type is given it shall fulfill the characteristic given by basetypeEncoding and

This is required to ensure the consistent handling and interpretation by software components, RTE,

Document ID 875: AUTOSAR\_SWS\_AdaptivePlatformTypes

example

Results in

as a typedef by RTE.

COM and MCM systems.

**Tags:** xml.sequenceOffset=120

baseTypeSize.

**Table A.1: BaseTypeDirectDefinition**

— AUTOSAR CONFIDENTIAL —

BaseType with

*Attribute Type Mul. Kind Note*

NativeDeclarati onString

<span id="page-24-0"></span>nativeDecla ration

25 of 39

AUTOSAR AP Release 18-03

26 of 39

— AUTOSAR CONFIDENTIAL —

Document ID 875: AUTOSAR\_SWS\_AdaptivePlatformTypes

AUTOSAR AP Release 18-03

*Attribute Type Mul. Kind Note*

contain Identifiables.

*Base ARObject*, *MultilanguageReferrable*, *[Referrable](#page-29-2)*

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable *Note* Instances of this class can be referred to by their identifier (within the namespace

*Subclasses* ARPackage, *AbstractEvent*, *AbstractServiceInstance*, Action, *ActionItem*, ActionList,

*CollectableElement*, *CommConnectorPort*, *CommunicationConnector*,

*CommunicationController*, Compiler, ConsistencyNeeds, ConsumedEventGroup, CouplingPort, *CouplingPortStructuralElement*, CppImplementationDataTypeElement, CryptoJob, CryptoKeySlot, CryptoNeedToCryptoJobMapping, CryptoPrimitive, Data PrototypeGroup, DataTransformation, DeadlineSupervision, DependencyOnArtifact, *DiagEventDebounceAlgorithm*, DiagnosticConnectedIndicator, DiagnosticData Element, DiagnosticFunctionInhibitSource, *DiagnosticRoutineSubfunction*, DoIpLogic Address, E2EProfileConfiguration, ECUMapping, *EOCExecutableEntityRefAbstract*, EcuPartition, EcucContainerValue, *EcucDefinitionElement*, EcucDestinationUriDef, EcucEnumerationLiteralDef, EcucQuery, EcucValidationCondition, End2EndEvent ProtectionProps, EndToEndProtection, EventMapping, ExclusiveArea, *Executable Entity*, *ExecutionTime*, FMAttributeDef, FMFeatureMapAssertion, FMFeatureMap Condition, FMFeatureMapElement, FMFeatureRelation, FMFeatureRestriction, FM FeatureSelection, FieldMapping, FireAndForgetMapping, FlatInstanceDescriptor, FlexrayArTpNode, FlexrayTpConnectionControl, FlexrayTpNode, FlexrayTpPduPool, *FrameTriggering*, GeneralParameter, GlobalSupervision, GlobalTimeGateway, *Global TimeMaster*, *GlobalTimeSlave*, *HealthChannel*, *HeapUsage*, HwAttributeDef, Hw AttributeLiteralDef, HwPin, HwPinGroup, IPv6ExtHeaderFilterList, ISignalToIPdu Mapping, ISignalTriggering, *IdentCaption*, ImplementationDataTypeElement, InterfaceMapping, InternalTriggeringPoint, J1939SharedAddressCluster, J1939Tp Node, Keyword, LifeCycleState, LinScheduleTable, LinTpNode, Linker, Local Supervision, LogicalExpression, LogicalSupervision, MacMulticastGroup, McData Instance, MemorySection, MethodMapping, ModeDeclaration, ModeDeclaration Mapping, ModeSwitchPoint, NetworkEndpoint, *NmCluster*, *NmNode*, NvBlock Descriptor, *PackageableElement*, ParameterAccess, PduToFrameMapping, Pdu Triggering, PerInstanceMemory, PersistencyFileProxy, PersistencyKeyValuePair, *PhysicalChannel*, PortGroup, *PortInterfaceMapping*, PossibleErrorReaction,

PresharedKeyIdentity, ProcessToMachineMapping, Processor, ProcessorCore, Psk IdentityToKeySlotMapping, ResourceConsumption, ResourceGroup, *RestAbstract Endpoint*, RestElementDef, RestResourceDef, RootSwComponentPrototype, Root SwCompositionPrototype, RptComponent, RptContainer, RptExecutableEntity, Rpt ExecutableEntityEvent, RptExecutionContext, RptProfile, RptServicePoint, Rule, RunnableEntityGroup, *SdgAttribute*, SdgClass, SecOcJobMapping, SecOcJob Requirement, *SecureComProps*, SecureCommunicationAuthenticationProps, *Secure CommunicationDeployment*, SecureCommunicationFreshnessProps, *ServerCall Point*, *ServiceEventDeployment*, *ServiceFieldDeployment*, ServiceInstanceToSignal Mapping, *ServiceInterfaceElementMapping*, ServiceInterfaceElementSecureCom Config, ServiceInterfaceMapping, *ServiceMethodDeployment*, *ServiceNeeds*, Signal BasedFieldToISignalTriggeringMapping, SocketAddress, SomeipEventGroup, Someip

ProvidedEventGroup, *SpecElementReference*, *StackUsage*, StartupConfig,

— AUTOSAR CONFIDENTIAL —

VariationPointProxy, ViewMap, VlanConfig, WaitPoint

*Attribute Type Mul. Kind Note*

27 of 39

StructuredReq, SupervisionCheckpoint, SwGenericAxisParamType, SwServiceArg, SwcServiceDependency, SwcToApplicationPartitionMapping, SwcToEcuMapping, SwcToImplMapping, SystemMapping, TcpOptionFilterList, *TimeBaseResource*, TimingCondition, *TimingConstraint*, *TimingDescription*, TimingExtensionResource, TimingModeInstance, TlsJobMapping, TlsJobRequirement, Topic1, TpAddress, TraceableText, *TracedFailure*, *TransformationProps*, TransformationPropsToService InterfaceElementMapping, TransformationTechnology, Trigger, VariableAccess,

Document ID 875: AUTOSAR\_SWS\_AdaptivePlatformTypes

*AdaptiveModuleInstantiation*, AdaptiveSwcInternalBehavior, AliveSupervision, ApplicationEndpoint, ApplicationError, ApplicationPartitionToEcuPartitionMapping, Arbitration, AsynchronousServerCallResultPoint, *AtpBlueprint*, *AtpBlueprintable*, *Atp Classifier*, *AtpFeature*, AutosarOperationArgumentInstance, AutosarVariableInstance, BswInternalTriggeringPoint, BswModuleDependency, *BuildActionEntity*, BuildAction Environment, CanTpAddress, CanTpChannel, CanTpNode, Chapter, Checkpoint Transition, ClassContentConditional, ClientIdDefinition, ClientServerOperation, Code,

<span id="page-26-0"></span>borders). In addition to this, Identifiables are objects which contribute significantly to the overall structure of an AUTOSAR description. In particular, Identifiables might

*Class Identifiable* **(abstract)**

AUTOSAR AP Release 18-03

paragraph) description what the object in question

intended to be collected into overview tables. This property helps a human reader to identify the

More elaborate documentation, (in particular how

is about. It is only one paragraph! Desc is

the object is built or used) should go to

semantics of the Identifiable. It affects the expected existence of attributes and the

**Tags:** xml.sequenceOffset=-60

**Tags:** xml.sequenceOffset=-50

**Tags:** xml.sequenceOffset=-40

**Tags:** xml.sequenceOffset=-25

**Tags:** xml.sequenceOffset=-30

a DocumentationBlock.

0..1 aggr This represents more information about how the

defining a model element (e.g. the ECU

Configuration Parameter Values). These are not intended as documentation but are mere design

object in question is built or is used. Therefore it is

Document ID 875: AUTOSAR\_SWS\_AdaptivePlatformTypes

applicability of constraints.

identifiable object.

0..1 aggr This represents a general but brief (one

object in question.

"introduction".

<span id="page-27-0"></span>category CategoryString 0..1 attr The category is a keyword that specializes the

adminData AdminData 0..1 aggr This represents the administrative data for the

annotation Annotation \* aggr Possibility to provide additional notes while

notes.

— AUTOSAR CONFIDENTIAL —

*Attribute Type Mul. Kind Note*

OverviewPara

desc MultiLanguage

introduction Documentation Block

28 of 39

graph

AUTOSAR AP Release 18-03

globally unique identifier for an instance of a meta-class. The values of this attribute should be globally unique strings prefixed by the type of identifier. For example, to include a DCE UUID as defined by The Open Group, the UUID would be preceded by "DCE:". The values of this attribute may be used to support merging of different AUTOSAR models. The form of the UUID (Universally Unique Identifier) is taken from a standard defined by the Open Group (was Open Software Foundation). This standard is widely used, including by Microsoft for COM (GUIDs) and by many companies for DCE, which is based on CORBA. The method for generating these 128-bit

IDs is published in the standard and the

DCE is assumed. An example is

**Tags:** xml.attribute=true

<span id="page-28-0"></span>**Table A.2: Identifiable**

*Blueprintable*, *AtpClassifier*, *AtpType*, *AutosarDataType*, *CollectableElement*, *[Identifiable](#page-26-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-29-2)*

String 0..1 attr Specifies the profile which the array will follow in

data type.

— AUTOSAR CONFIDENTIAL —

The aggregation of

**Stereotypes:** atpVariation

case this data type is a variable size array.

ImplementionDataTypeElement is subject to variability with the purpose to support the conditional existence of elements inside a

ImplementationDataType representing a structure.

**Tags:** vh.latestBindingTime=preCompileTime

Document ID 875: AUTOSAR\_SWS\_AdaptivePlatformTypes

\* aggr Specifies an element of an array, struct, or union

*Package* M2::AUTOSARTemplates::CommonStructure::ImplementationDataTypes *Note* Describes a reusable data type on the implementation level. This will typically

**Tags:** atp.recommendedPackage=ImplementationDataTypes *Base ARElement*, *ARObject*, *AbstractImplementationDataType*, *AtpBlueprint*, *Atp*

correspond to a typedef in C-code.

*Attribute Type Mul. Kind Note*

Implementatio nDataTypeEle

ment

effectiveness and uniqueness of the IDs is not in practice disputed. If the id namespace is omitted,

"DCE:2fac1234-31f8-11b4-a222-08002b34c003". The uuid attribute has no semantic meaning for an AUTOSAR model and there is no requirement for AUTOSAR tools to manage the timestamp.

*Attribute Type Mul. Kind Note*

*Class* **ImplementationDataType**

dynamicArr aySizeProfil

subElement (ordered)

e

29 of 39

uuid String 0..1 attr The purpose of this attribute is to provide a

AUTOSAR AP Release 18-03

AUTOSAR toolchain is supposed to trigger data

concrete case) either a complete replacement or a

object. It needs to be unique within its context and is intended for humans but even more for technical

**Tags:** xml.enforceMinMultiplicity=true;

composed of several shortNameFragments.

Document ID 875: AUTOSAR\_SWS\_AdaptivePlatformTypes

\* aggr This specifies how the Referrable.shortName is

**Tags:** xml.sequenceOffset=-90

xml.sequenceOffset=-100

*Attribute Type Mul. Kind Note*

*Class ImplementationProps* **(abstract)**

*Base ARObject*, *[Referrable](#page-29-2)*

*Class Referrable* **(abstract)**

*Base ARObject*

shortName Fragment

30 of 39

SymbolProps 0..1 aggr This represents the SymbolProps for the

typeEmitter NameToken 0..1 attr This attribute is used to control which part of the

<span id="page-29-3"></span>**Table A.3: ImplementationDataType**

*Note* Defines a symbol to be used as (depending on the concrete case) either a complete

*Subclasses* BswSchedulerNamePrefix, ExecutableEntityActivationReason, SectionNamePrefix,

prefix.

<span id="page-29-2"></span>**Table A.4: ImplementationProps**

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

*Subclasses AtpDefinition*, BswDistinguishedPartition, *BswModuleCallPoint*, BswModuleClient

<span id="page-29-1"></span>shortName Identifier 1 attr This specifies an identifying shortName for the

— AUTOSAR CONFIDENTIAL —

DebounceAlgorithmProps, *DiagnosticEnvModeElement*, EthernetPriority Regeneration, EventHandler, ExclusiveAreaNestingOrder, *HwDescriptionEntity*, *[ImplementationProps](#page-29-3)*, LinSlaveConfigIdent, ModeTransition, *Multilanguage*

ServerEntry, BswVariableAccess, CouplingPortTrafficClassAssignment, Diagnostic

*Referrable*, PncMappingIdent, *SingleLanguageReferrable*, SocketConnectionBundle, SomeipRequiredEventGroup, TimeSyncServerConfiguration, TpConnectionIdent

reference.

*Note* Instances of this class can be referred to by their identifier (while adhering to

<span id="page-29-0"></span>symbol CIdentifier 1 attr The symbol to be used as (depending on the

*Package* M2::AUTOSARTemplates::CommonStructure::Implementation

SymbolProps, SymbolicNameProps

*Attribute Type Mul. Kind Note*

namespace borders).

*Attribute Type Mul. Kind Note*

ShortNameFra

gment

replacement or a prefix when generating code artifacts.

ImplementationDataType.

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=shortName

type definitions.

symbolProp

s

AUTOSAR AP Release 18-03

*Attribute Type Mul. Kind Note*

*PortInterface*, *[Referrable](#page-29-2) Attribute Type Mul. Kind Note*

*Class* **ServiceInterface**

event VariableDataPr ototype

method ClientServerO

optionalEle ment

possibleErr

or

31 of 39

peration

ServiceInterfac eSubElement

ApplicationErro

r

<span id="page-30-0"></span>**Table A.5: Referrable**

**Tags:** atp.Status=draft; atp.recommendedPackage=ServiceInterfaces *Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*,

field Field \* aggr This represents the collection of fields defined in

*CollectableElement*, *[Identifiable](#page-26-0)*, *MultilanguageReferrable*, *PackageableElement*,

\* aggr This represents the collection of events defined in the context of a ServiceInterface.

the context of a ServiceInterface.

\* aggr This represents the collection of methods defined in the context of a ServiceInterface.

vh.latestBindingTime=blueprintDerivationTime

vh.latestBindingTime=blueprintDerivationTime

vh.latestBindingTime=blueprintDerivationTime

vh.latestBindingTime=blueprintDerivationTime

Document ID 875: AUTOSAR\_SWS\_AdaptivePlatformTypes

optional elements within the scope of the

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=optionalElement, variation

Point.shortLabel; atp.Status=draft

\* aggr This represents the collection of ApplicationErrors defined in the context of the enclosing

**Stereotypes:** atpVariation **Tags:** atp.Status=draft

**Stereotypes:** atpVariation **Tags:** atp.Status=draft

**Stereotypes:** atpVariation **Tags:** atp.Status=draft

\* aggr This aggregation represents the collectionof

enclosing ServiceInterface.

ServiceInterface.

**Table A.6: ServiceInterface**

— AUTOSAR CONFIDENTIAL —

**Tags:** atp.Status=draft

*Package* M2::AUTOSARTemplates::AdaptivePlatform::ApplicationDesign::PortInterface *Note* This represents the ability to define a PortInterface that consists of a heterogeneous

collection of methods, events and fields.

AUTOSAR AP Release 18-03

*Class* **SwBaseType**

*Package* M2::MSR::AsamHdo::BaseTypes

*Attribute Type Mul. Kind Note* – – – – –

*Class* **atpVariation SwDataDefProps** *Package* M2::MSR::DataDictionary::DataDefProperties

aggregated.

*Base ARObject*

32 of 39

*Note* This meta-class represents a base type used within ECU software.

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *BaseType*, *Collectable*

<span id="page-31-1"></span>**Table A.7: SwBaseType**

*Note* This class is a collection of properties relevant for data objects under various aspects.

• Implementation aspects, mainly expressed by swImplPolicy,

implementationDataType and additionalNativeTypeQualifier

• Code generation policy provided by swRecordLayout

— AUTOSAR CONFIDENTIAL —

Document ID 875: AUTOSAR\_SWS\_AdaptivePlatformTypes

Instance MSR-DCI) has the task of implementing limitations.

SwDataDefProps covers various aspects:

unit, dataConstr, invalidValue

**Tags:** vh.latestBindingTime=codeGenerationTime

swCalprmAxisSet

*Attribute Type Mul. Kind Note*

One could consider this class as a "pattern of inheritance by aggregation". The properties can be applied to all objects of all classes in which SwDataDefProps is

Note that not all of the attributes or associated elements are useful all of the time. Hence, the process definition (e.g. expressed with an OCL or a Document Control

• Structure of the data element for calibration use cases: is it a single value, a curve, or a map, but also the recordLayouts which specify how such elements are mapped/converted to the DataTypes in the programming language (or in AUTOSAR). This is mainly expressed by properties like swRecordLayout and

swVariableAccessImplPolicy, swAddrMethod, swPointerTagetProps, baseType,

• Access policy for the MCD system, mainly expressed by swCalibrationAccess • Semantics of the data element, mainly expressed by compuMethod and/or

*Element*, *[Identifiable](#page-26-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-29-2)*

<span id="page-31-0"></span>**Tags:** atp.recommendedPackage=BaseTypes

AUTOSAR AP Release 18-03

the programming language which can neither be deduced from the baseType (e.g. because the data object describes a pointer) nor from other more abstract attributes. Examples are qualifiers like "volatile", "strict" or "enum" of the C-language. All such declarations have to be put into one

0..1 attr This attribute is used to declare native qualifiers of

**Tags:** xml.sequenceOffset=235

**Tags:** xml.sequenceOffset=50

semantics of this data object.

**Tags:** xml.sequenceOffset=180

**Tags:** xml.sequenceOffset=190

0..1 attr This property describes how a number is to be

**Tags:** xml.sequenceOffset=210

and calibration system.

rendered e.g. in documents or in a measurement

Document ID 875: AUTOSAR\_SWS\_AdaptivePlatformTypes

pads ...) related to the current data object.

**Tags:** xml.roleElement=true; xml.roleWrapper Element=true; xml.sequenceOffset=20; xml.type Element=false; xml.typeWrapperElement=false

string.

annotation Annotation \* aggr This aggregation allows to add annotations (yellow

baseType [SwBaseType](#page-31-0) 0..1 ref Base type associated with the containing data

dataConstr DataConstr 0..1 ref Data constraint for this data object.

object.

CompuMethod 0..1 ref Computation method associated with the

— AUTOSAR CONFIDENTIAL —

*Attribute Type Mul. Kind Note*

NativeDeclarati onString

DisplayFormat

String

additionalN ativeTypeQ ualifier

compuMeth

displayForm

od

at

33 of 39

AUTOSAR AP Release 18-03

ImplementationDataType of a data declaration via its aggregated SwDataDefProps. It is used whenever a data declaration is not directly referring to a base type. Especially

• redefinition of an ImplementationDataType

SwPointerTargetProps), if it does not refer

• the data type of an array or record element within an ImplementationDataType, if it does not refer to a base type directly

• the data type of an SwServiceArg, if it does

via a "typedef" to another ImplementationDatatype

to a base type directly

**Tags:** xml.sequenceOffset=215

0..1 aggr Optional value to express invalidity of the actual

**Tags:** xml.sequenceOffset=255

0..1 ref Addressing method related to this data object. Via

specifying the memory section itself.

**Tags:** xml.sequenceOffset=30

the referenced SwAddrMethod.

**Tags:** xml.sequenceOffset=33

**Tags:** xml.sequenceOffset=60

**Tags:** xml.sequenceOffset=70

Document ID 875: AUTOSAR\_SWS\_AdaptivePlatformTypes

0..1 attr Specifies the read or write access by MCD tools

0..1 aggr Description of the binary representation in case of

data element.

calibrating.

AlignmentType 0..1 attr The attribute describes the intended alignment of

a bit variable.

— AUTOSAR CONFIDENTIAL —

for this data object.

stepSize Float 0..1 attr This attribute can be used to define a value which

• the target type of a pointer (see

not refer to a base type directly

is added to or subtracted from the value of a DataPrototype when using up/down keys while

an association to the same SwAddrMethod it can be specified that several DataPrototypes shall be located in the same memory without already

the DataPrototype. If the attribute is not defined the alignment is determined by the swBaseType size and the memoryAllocationKeywordPolicy of

0..1 ref This association denotes the

*Attribute Type Mul. Kind Note*

AbstractImple mentationData

Type

invalidValue ValueSpecifica tion

d

SwAddrMetho

SwBitReprese

SwCalibration AccessEnum

ntation

swAddrMet

swAlignmen

swBitRepre sentation

swCalibratio nAccess

34 of 39

hod

t

implementat ionDataTyp

e

AUTOSAR AP Release 18-03

0..1 aggr This specifies the properties of the axes in case of

**Tags:** xml.sequenceOffset=90

\* aggr Variables used for comparison in an MCD

calibration parameters.

process.

Element=false

to bit objects.

Element=false

Numerical 0..1 attr The purpose of this element is to describe the

formula).

Identifier 0..1 attr This is a keyword identifying the mathematical

— AUTOSAR CONFIDENTIAL —

the design process.

a curve or map etc. This is mainly applicable to

**Tags:** xml.sequenceOffset=170; xml.type

be calculated from the value of another data

a host-variable for a bit variable. Only applicable

requested quantization of data objects early on in

The resolution ultimately occurs via the conversion formula present (compuMethod), which specifies the transition from the physical world to the standardized world (and vice-versa) (here, "the slope per bit" is present implicitly in the conversion

In the case of a development phase without a fixed conversion formula, a pre-specification can

The resolution is specified in the physical domain

method to be applied for interpolation. The keyword needs to be related to the interpolation

Document ID 875: AUTOSAR\_SWS\_AdaptivePlatformTypes

occur through swIntendedResolution.

according to the property "unit".

**Tags:** xml.sequenceOffset=240

routine which needs to be invoked.

**Tags:** xml.sequenceOffset=250

**Tags:** xml.sequenceOffset=220; xml.type

0..1 aggr Describes how the value of the data object has to

object (by the MCD system).

0..1 attr Implementation policy for this data object.

**Tags:** xml.sequenceOffset=230

**Tags:** xml.sequenceOffset=200

0..1 aggr Contains a reference to a variable which serves as

*Attribute Type Mul. Kind Note*

SwCalprmAxis

SwVariableRef

SwDataDepen

SwVariableRef

SwImplPolicyE

Set

Proxy

dency

Proxy

num

swCalprmA xisSet

swCompari sonVariable

swDataDep endency

swHostVari able

swImplPolic

swIntended Resolution

swInterpolat ionMethod

35 of 39

y

AUTOSAR AP Release 18-03

objects do not appear in the memory, their derivation is much more dependent on other

objects and hence they shall have a

**Tags:** xml.sequenceOffset=260

**Tags:** xml.sequenceOffset=280

**Tags:** xml.sequenceOffset=290

specify the real refresh timing.

**Tags:** xml.sequenceOffset=300

**Tags:** xml.sequenceOffset=120

**Stereotypes:** atpVariation

xml.sequenceOffset=80

shall be compatible.

SwTextProps 0..1 aggr the specific properties if the data object is a text object.

Numerical 0..1 attr This represents the size of a Value Block

unit Unit 0..1 ref Physical unit associated with the semantics of this

**Table A.8: SwDataDefProps**

— AUTOSAR CONFIDENTIAL —

0..1 aggr This element specifies the frequency in which the

object involved shall be or is called or calculated. This timing can be collected from the task in which write access processes to the variable run. But this cannot be done by the MCD system.

So this attribute can be used in an early phase to express the desired refresh timing and later on to

**Tags:** vh.latestBindingTime=preCompileTime

compuMethod is specified. If both units (this as well as via compuMethod) are specified the units

represents the primitive data type of the value axis within a compound primitive (e.g. curve, map). It supersedes CompuMethod, Unit, and BaseType.

Document ID 875: AUTOSAR\_SWS\_AdaptivePlatformTypes

data object. This attribute applies if no

**Tags:** xml.sequenceOffset=350

**Tags:** xml.sequenceOffset=355

0..1 ref The referenced ApplicationPrimitiveDataType

0..1 aggr Specifies that the containing data object is a pointer to another data object.

swDataDependency .

0..1 ref Record layout for this data object.

*Attribute Type Mul. Kind Note*

SwPointerTarg etProps

SwRecordLayo

Multidimension

ApplicationPri mitiveDataTyp

e

ut

alTime

swPointerT argetProps

swRecordL ayout

swRefreshT iming

swTextProp

swValueBlo ckSize

valueAxisD ataType

36 of 39

s

swIsVirtual Boolean 0..1 attr This element distinguishes virtual objects. Virtual

AUTOSAR AP Release 18-03

<span id="page-36-0"></span>**B History of Specification Items**

<span id="page-36-2"></span>**B.1.1 Added Traceables in 17-10**

[\[SWS\\_APT\\_00002\]](#page-7-3) [SwBaseType](#page-31-0) *sint8*

[\[SWS\\_APT\\_00005\]](#page-8-3) [SwBaseType](#page-31-0) *sint16*

[\[SWS\\_APT\\_00008\]](#page-9-3) [SwBaseType](#page-31-0) *sint32*

[\[SWS\\_APT\\_00011\]](#page-10-2) [SwBaseType](#page-31-0) *sint64*

[\[SWS\\_APT\\_00014\]](#page-11-2) [SwBaseType](#page-31-0) *sint8\_least*

[\[SWS\\_APT\\_00017\]](#page-12-2) [SwBaseType](#page-31-0) *sint16\_least*

[\[SWS\\_APT\\_00020\]](#page-13-2) [SwBaseType](#page-31-0) *sint32\_least*

[\[SWS\\_APT\\_00023\]](#page-14-3) [SwBaseType](#page-31-0) *uint8*

[\[SWS\\_APT\\_00026\]](#page-15-2) [SwBaseType](#page-31-0) *uint16*

[\[SWS\\_APT\\_00029\]](#page-16-2) [SwBaseType](#page-31-0) *uint32*

[\[SWS\\_APT\\_00032\]](#page-17-2) [SwBaseType](#page-31-0) *uint64*

37 of 39

**Number Heading**

**according to AUTOSAR Release 17-10**

[\[SWS\\_APT\\_00001\]](#page-7-2) primitive Implementation Data Type *sint8*

[\[SWS\\_APT\\_00003\]](#page-8-1) Platform specific settings in [SwBaseType](#page-31-0) *sint8* [\[SWS\\_APT\\_00004\]](#page-8-2) primitive Implementation Data Type *sint16*

[\[SWS\\_APT\\_00006\]](#page-9-1) Platform specific settings in [SwBaseType](#page-31-0) *sint16*

[\[SWS\\_APT\\_00009\]](#page-9-4) Platform specific settings in [SwBaseType](#page-31-0) *sint32*

[\[SWS\\_APT\\_00012\]](#page-10-3) Platform specific settings in [SwBaseType](#page-31-0) *sint64* [\[SWS\\_APT\\_00013\]](#page-11-1) primitive Implementation Data Type *sint8\_least*

[\[SWS\\_APT\\_00015\]](#page-11-3) Platform specific settings in [SwBaseType](#page-31-0) *sint8\_least* [\[SWS\\_APT\\_00016\]](#page-12-1) primitive Implementation Data Type *sint16\_least*

[\[SWS\\_APT\\_00018\]](#page-12-3) Platform specific settings in [SwBaseType](#page-31-0) *sint16\_least*

[\[SWS\\_APT\\_00021\]](#page-13-3) Platform specific settings in [SwBaseType](#page-31-0) *sint32\_least*

[\[SWS\\_APT\\_00019\]](#page-13-1) primitive Implementation Data Type *sint32\_least*

[\[SWS\\_APT\\_00024\]](#page-14-4) Platform specific settings in [SwBaseType](#page-31-0) *uint8* [\[SWS\\_APT\\_00025\]](#page-15-1) primitive Implementation Data Type *uint16*

[\[SWS\\_APT\\_00027\]](#page-15-3) Platform specific settings in [SwBaseType](#page-31-0) *uint16*

[\[SWS\\_APT\\_00030\]](#page-16-3) Platform specific settings in [SwBaseType](#page-31-0) *uint32*

[\[SWS\\_APT\\_00033\]](#page-17-3) Platform specific settings in [SwBaseType](#page-31-0) *uint64*

— AUTOSAR CONFIDENTIAL —

Document ID 875: AUTOSAR\_SWS\_AdaptivePlatformTypes

[\[SWS\\_APT\\_00028\]](#page-16-1) primitive Implementation Data Type *uint32*

[\[SWS\\_APT\\_00031\]](#page-17-1) primitive Implementation Data Type *uint64*

[\[SWS\\_APT\\_00022\]](#page-14-2) primitive Implementation Data Type *uint8*

[\[SWS\\_APT\\_00007\]](#page-9-2) primitive Implementation Data Type *sint32*

[\[SWS\\_APT\\_00010\]](#page-10-1) primitive Implementation Data Type *sint64*

<span id="page-36-1"></span>**B.1 Constraint and Specification Item History of this document**

AUTOSAR AP Release 18-03

**Number Heading**

[\[SWS\\_APT\\_00035\]](#page-18-3) [SwBaseType](#page-31-0) *uint8\_least*

[\[SWS\\_APT\\_00038\]](#page-19-1) [SwBaseType](#page-31-0) *uint16\_least*

[\[SWS\\_APT\\_00041\]](#page-20-0) [SwBaseType](#page-31-0) *uint32\_least*

[\[SWS\\_APT\\_00044\]](#page-21-3) [SwBaseType](#page-31-0) *float32*

[\[SWS\\_APT\\_00047\]](#page-22-2) [SwBaseType](#page-31-0) *float64*

[\[SWS\\_APT\\_00050\]](#page-6-3) [SwBaseType](#page-31-0) *boolean*

<span id="page-37-0"></span>**B.1.2 Changed Traceables in 17-10**

<span id="page-37-1"></span>**B.1.3 Deleted Traceables in 17-10**

<span id="page-37-3"></span>**B.2.1 Added Traceables in 18-03**

<span id="page-37-4"></span>**B.2.2 Changed Traceables in 18-03**

**Number Heading**

none

none

none

38 of 39

[\[SWS\\_APT\\_00034\]](#page-18-2) primitive Implementation Data Type *uint8\_least*

[\[SWS\\_APT\\_00036\]](#page-18-4) Platform specific settings in [SwBaseType](#page-31-0) *uint8\_least* [\[SWS\\_APT\\_00037\]](#page-18-5) primitive Implementation Data Type *uint16\_least*

[\[SWS\\_APT\\_00039\]](#page-19-2) Platform specific settings in [SwBaseType](#page-31-0) *uint16\_least*

[\[SWS\\_APT\\_00042\]](#page-20-1) Platform specific settings in [SwBaseType](#page-31-0) *uint32\_least*

[\[SWS\\_APT\\_00040\]](#page-19-3) primitive Implementation Data Type *uint32\_least*

[\[SWS\\_APT\\_00045\]](#page-21-4) Platform specific settings in [SwBaseType](#page-31-0) *float32*

[\[SWS\\_APT\\_00048\]](#page-22-3) Platform specific settings in [SwBaseType](#page-31-0) *float64* [\[SWS\\_APT\\_00049\]](#page-6-2) primitive Implementation Data Type *boolean*

[\[SWS\\_APT\\_00051\]](#page-7-4) Platform specific settings in [SwBaseType](#page-31-0) *boolean*

**according to AUTOSAR Release 18-03**

**Table B.1: Added Traceables in 17-10**

<span id="page-37-2"></span>**B.2 Constraint and Specification Item History of this document**

— AUTOSAR CONFIDENTIAL —

Document ID 875: AUTOSAR\_SWS\_AdaptivePlatformTypes

[\[SWS\\_APT\\_00043\]](#page-21-2) primitive Implementation Data Type *float32*

[\[SWS\\_APT\\_00046\]](#page-22-1) primitive Implementation Data Type *float64*

AUTOSAR AP Release 18-03

**Number Heading**

<span id="page-38-0"></span>**B.2.3 Deleted Traceables in 18-03**

none

39 of 39

[\[SWS\\_APT\\_00003\]](#page-8-1) Platform specific settings in [SwBaseType](#page-31-0) *sint8*

[\[SWS\\_APT\\_00024\]](#page-14-4) Platform specific settings in [SwBaseType](#page-31-0) *uint8*

[\[SWS\\_APT\\_00015\]](#page-11-3) Platform specific settings in [SwBaseType](#page-31-0) *sint8\_least*

[\[SWS\\_APT\\_00036\]](#page-18-4) Platform specific settings in [SwBaseType](#page-31-0) *uint8\_least*

**Table B.2: Changed Traceables in 18-03**

— AUTOSAR CONFIDENTIAL —

Document ID 875: AUTOSAR\_SWS\_AdaptivePlatformTypes

AUTOSAR AP Release 18-03