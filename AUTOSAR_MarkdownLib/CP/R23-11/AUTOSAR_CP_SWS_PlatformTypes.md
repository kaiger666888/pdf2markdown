**Document Title** Specification of Platform Types

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R23-11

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

**Document Identification No** 48

for Classic Platform

• No content changes.

build-in type \_Bool.

float types.

LaTeX

published.

• Clarifications.

5

1 of 30 Document ID 48: AUTOSAR\_CP\_SWS\_PlatformTypes

• Editorial changes.

• Editorial changes.

• Editorial changes.

• The standard AUTOSAR type boolean shall now be implemented using the C99

• Introduced limit macros for integer and

• Chapter 7.6 "Error classification added"

• Editorial changes and clarifications.

• "VoidPtr" and "ConstVoidPtr" added

• Document converted from Word to

• Wrong "Available via" references fixed.

• Changed Document Status from Final to

• Requirements tracing improved.

• Support for 64 bit MCU's added.

• Float types shall follow the appropriate binary interchange format of IEEE

• Removed SWS\_Platform\_00063 as the influence of Post-build time configuration parameters on header files is already specified in SWS\_BSWGeneral.

• Types [uint64](#page-18-0) and [sint64](#page-20-0) added.

• Clarified use of operators for [boolean](#page-17-0)

• Detailed published parameter names (module names) in chapter 10. The previous definition was ambigous across

• Changed "Module Short Name" (MSN) to "Module Abbreviation" (MAB) for the use of API service prefixes such as

• Clarified support for variable register

• Removed chapter(s) on change

• Implemented new traceability

• Editorial changes.

• Editorial changes.

• Editorial changes.

• Editorial changes.

documentation.

• Editorial changes.

variables.

mechanism.

"CanIf".

several releases.

• Restored PLATFORM012.

• Clarified endian support.

• Legal disclaimer revised.

• Legal disclaimer revised.

width architectures.

754-2008.

4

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

5

2 of 30 Document ID 48: AUTOSAR\_CP\_SWS\_PlatformTypes

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2014-03-31 4.1.3

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2 complement arithmetic".

#define TRUE 1").

• Legal disclaimer revised.

• "Advice for users" revised.

• "Revision Information" added.

• Release Notes added.

• Chapter 8.2: "AUTOSAR supports for compiler and target implementation only

• Chapter 12.10: Changed the basic type for \*\_least types (optimized types) from int to long for SHx processors.

• Removal the explicit cast to [boolean](#page-17-0) in the precompile definition (#define) for macros TRUE and FALSE ("#define TRUE ((boolean) 1)" has become "

• Document meta information extended.

• [boolean](#page-17-0) type has been defined as an eight bit long unsigned integer.

• Small layout adaptations made.

4

Administration

Administration

Administration • Second release.

Administration • First release.

3 of 30 Document ID 48: AUTOSAR\_CP\_SWS\_PlatformTypes

2007-12-21 3.0.1 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

2006-05-16 2.0 AUTOSAR

2005-05-31 1.0 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

4 of 30 Document ID 48: AUTOSAR\_CP\_SWS\_PlatformTypes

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

[8 API specification](#page-17-1) 18

5 of 30 Document ID 48: AUTOSAR\_CP\_SWS\_PlatformTypes

[8.1 Imported types](#page-17-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [8.2 Type definitions](#page-17-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [8.2.1 boolean](#page-17-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [8.2.2 uint8](#page-17-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [8.2.3 uint16](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [8.2.4 uint32](#page-18-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [8.2.5 uint64](#page-18-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [8.2.6 sint8](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [8.2.7 sint16](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20

[7.1 General issues](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [7.2 CPU Type](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [7.3 Endianess](#page-12-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [7.3.1 Bit Ordering \(Register\)](#page-12-4) . . . . . . . . . . . . . . . . . . . . . . 13 [7.3.2 Byte Ordering \(Memory\)](#page-13-0) . . . . . . . . . . . . . . . . . . . . . 14 [7.4 Optimized integer data types](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.5 Boolean data type](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.6 Error classification](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [7.6.1 Development Errors](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . 17 [7.6.2 Runtime Errors](#page-16-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [7.6.3 Transient Faults](#page-16-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [7.6.4 Production Errors](#page-16-4) . . . . . . . . . . . . . . . . . . . . . . . . . 17 [7.6.5 Extended Production Errors](#page-16-5) . . . . . . . . . . . . . . . . . . . . 17

[5.1 File structure](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [5.1.1 Code file structure](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . . 11 [5.1.2 Header file structure](#page-10-3) . . . . . . . . . . . . . . . . . . . . . . . . 11

[3.1 Input documents & related standards and norms](#page-8-1) . . . . . . . . . . . . . 9 [3.2 Related specification](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9

[4.1 Limitations](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.2 Applicability to car domains](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.3 Applicability to safety related environments](#page-9-3) . . . . . . . . . . . . . . . . . 10

**Contents**

[8.2.8 sint32](#page-19-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [8.2.9 sint64](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [8.2.10 uint8\\_least](#page-20-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [8.2.11 uint16\\_least](#page-20-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [8.2.12 uint32\\_least](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [8.2.13 sint8\\_least](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [8.2.14 sint16\\_least](#page-21-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [8.2.15 sint32\\_least](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [8.2.16 float32](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [8.2.17 float64](#page-22-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [8.2.18 VoidPtr](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [8.2.19 ConstVoidPtr](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [8.3 Symbol definitions](#page-23-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [8.3.1 CPU\\_TYPE](#page-23-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [8.3.2 CPU\\_BIT\\_ORDER](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . . 25 [8.3.3 CPU\\_BYTE\\_ORDER](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . . 25 [8.3.4 TRUE, FALSE](#page-24-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [8.4 Function definitions](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [8.5 Call-back notifications](#page-25-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [8.6 Scheduled functions](#page-25-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [8.7 Expected Interfaces](#page-25-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26

[9 Sequence diagrams](#page-26-0) 27

[10 Configuration specification](#page-27-0) 28

[A Not applicable requirements](#page-28-0) 29

[B Change history of AUTOSAR traceable items](#page-29-0) 30

[lease R22-11](#page-29-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [B.1.1 Added Specification Items in R22-11](#page-29-2) . . . . . . . . . . . . . . . 30 [B.1.2 Changed Specification Items in R22-11](#page-29-3) . . . . . . . . . . . . . 30 [B.1.3 Deleted Specification Items in R22-11](#page-29-4) . . . . . . . . . . . . . . 30

[lease R23-11](#page-29-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [B.2.1 Added Specification Items in R23-11](#page-29-6) . . . . . . . . . . . . . . . 30 [B.2.2 Changed Specification Items in R23-11](#page-29-7) . . . . . . . . . . . . . 30 [B.2.3 Deleted Specification Items in R23-11](#page-29-8) . . . . . . . . . . . . . . 30

[B.1 Traceable item history of this document according to AUTOSAR Re-](#page-29-1)

[B.2 Traceable item history of this document according to AUTOSAR Re-](#page-29-5)

6 of 30 Document ID 48: AUTOSAR\_CP\_SWS\_PlatformTypes

[10.1 Published parameters](#page-27-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28

<span id="page-6-0"></span>**1 Introduction and functional overview**

come platform and compiler independent.

software module from platform A to B.

This document specifies the AUTOSAR platform types header file. It contains all platform dependent types and symbols. Those types must be abstracted in order to be-

It is required that all platform types files are unique within the AUTOSAR community to guarantee unique types per platform and to avoid type changes when moving a

7 of 30 Document ID 48: AUTOSAR\_CP\_SWS\_PlatformTypes

<span id="page-7-0"></span>**2 Acronyms and Abbreviations**

glossary. These must appear in a local glossary.

SDU Service Data Unit (payload)

*Acronym Description*

*Abbreviation Description*

int Integer

Acronyms and abbreviations that have a local scope are not contained in the AUTOSAR

• An unsigned char has the value of 255.

Rollover mechanism The following example sequence is called 'rollover':

• It is incremented by 1.

8 of 30 Document ID 48: AUTOSAR\_CP\_SWS\_PlatformTypes

• The result is 0.

<span id="page-8-0"></span>**3 Related documentation**

<span id="page-8-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-8-6"></span><span id="page-8-5"></span>[3] Cosmic C Cross Compiler User's Guide for Motorola MC68HC12, V4.5

AUTOSAR provides a General Specification on Basic Software modules (see [\[1\]](#page-8-3)), which is also valid for Platform Types. Thus, the specification "General Specification on Basic Software modules" [\[1\]](#page-8-3) shall be considered as additional and required specifi-

9 of 30 Document ID 48: AUTOSAR\_CP\_SWS\_PlatformTypes

<span id="page-8-3"></span>[1] General Specification of Basic Software Modules

<span id="page-8-4"></span>[2] General Requirements on Basic Software Modules

AUTOSAR\_CP\_SWS\_BSWGeneral

AUTOSAR\_CP\_SRS\_BSWGeneral

[4] ISO/IEC 9899:1999 <https://www.iso.org>

cation for Platform Types.

<span id="page-8-2"></span>**3.2 Related specification**

<span id="page-9-0"></span>**4 Constraints and assumptions**

<span id="page-9-2"></span>**4.2 Applicability to car domains**

<span id="page-9-3"></span>**4.3 Applicability to safety related environments**

The AUTOSAR [boolean](#page-17-0) type may be used if the correct usage (see [\[SWS\\_Platform\\_00027\]](#page-15-2)) is proven by a formal code review or a static analysis by a

The optimized AUTOSAR integer data types (\*\_least) may be used if the correct usage (see chapter [7.4\)](#page-15-0) is proven by a formal code review or a static analysis by a

10 of 30 Document ID 48: AUTOSAR\_CP\_SWS\_PlatformTypes

<span id="page-9-1"></span>**4.1 Limitations**

No limitations.

No restrictions.

validated static analysis tool.

validated static analysis tool.

<span id="page-10-0"></span>**5 Dependencies to other modules**

Two header file structures are applicable. One is depending on communication related basic software modules and the second is depending on non-communication related

11 of 30 Document ID 48: AUTOSAR\_CP\_SWS\_PlatformTypes

None.

None

<span id="page-10-1"></span>**5.1 File structure**

<span id="page-10-2"></span>**5.1.1 Code file structure**

<span id="page-10-3"></span>**5.1.2 Header file structure**

basic software modules.

[\[SWS\\_Platform\\_00013\]](#page-17-6) [\[SWS\\_Platform\\_00014\]](#page-18-4) [\[SWS\\_Platform\\_00015\]](#page-18-5) [\[SWS\\_Platform\\_00016\]](#page-19-3) [\[SWS\\_Platform\\_00017\]](#page-19-4) [\[SWS\\_Platform\\_00018\]](#page-19-5) [\[SWS\\_Platform\\_00020\]](#page-20-4) [\[SWS\\_Platform\\_00021\]](#page-20-5) [\[SWS\\_Platform\\_00022\]](#page-21-3) [\[SWS\\_Platform\\_00023\]](#page-21-4) [\[SWS\\_Platform\\_00024\]](#page-21-5) [\[SWS\\_Platform\\_00025\]](#page-22-3)

[\[SWS\\_Platform\\_00026\]](#page-17-7) [\[SWS\\_Platform\\_00027\]](#page-15-2)

[\[SWS\\_Platform\\_00034\]](#page-15-3)

The following tables reference the requirements specified in General Requirements on Basic Software Modules [\[2\]](#page-8-4) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific requirement this means that this requirement

**Table 6.1: RequirementsTracing**

12 of 30 Document ID 48: AUTOSAR\_CP\_SWS\_PlatformTypes

<span id="page-11-0"></span>**6 Requirements Tracing**

<span id="page-11-2"></span>**[SRS\_BSW\_00304]** All AUTOSAR Basic Software

types

<span id="page-11-1"></span>**[SRS\_BSW\_00378]** AUTOSAR shall provide a boolean type

**Requirement Description Satisfied by**

Modules shall use only AUTOSAR data types instead of native C data

is not fulfilled by this document.

**[SWS\_Platform\_00002]** dAll platform specific abstracted AUTOSAR data types and symbols shall be defined in the Platform\_Types.h header file. It is not allowed to add any extension to this file. Any extension invalidates the AUTOSAR conformity.c*()*

**[SWS\_Platform\_00044]** dFor each platform the register width of the CPU used shall

**[SWS\_Platform\_00045]** dAccording to the register width of the CPU used, [CPU\\_TYPE](#page-23-4) shall be assigned to one of the symbols [CPU\\_TYPE\\_8](#page-23-5), [CPU\\_TYPE\\_16](#page-23-6), [CPU\\_TYPE\\_32](#page-23-7)

The pattern for bit, byte and word ordering in native types, such as integers, is called

**[SWS\_Platform\_00043]** dFor each platform the appropriate bit order on register level shall be indicated in the platform types header file using the symbol [CPU\\_BIT\\_ORDER](#page-24-3).c

**[SWS\_Platform\_00046]** dFor each platform the appropriate byte order on memory level shall be indicated in the platform types header file using the symbol [CPU\\_BYTE\\_-](#page-24-4)

**[SWS\_Platform\_00048]** dIn case of Big Endian bit ordering [CPU\\_BIT\\_ORDER](#page-24-3) shall be

**[SWS\_Platform\_00049]** dIn case of Little Endian bit ordering [CPU\\_BIT\\_ORDER](#page-24-3) shall

13 of 30 Document ID 48: AUTOSAR\_CP\_SWS\_PlatformTypes

assigned to [MSB\\_FIRST](#page-24-5) in the platform types header file.c*()*

be assigned to [LSB\\_FIRST](#page-24-6) in the platform types header file.c*()*

<span id="page-12-0"></span>**7 Functional specification**

be indicated by defining [CPU\\_TYPE](#page-23-4).c*()*

<span id="page-12-1"></span>**7.1 General issues**

<span id="page-12-2"></span>**7.2 CPU Type**

or [CPU\\_TYPE\\_64](#page-23-8).c*()*

<span id="page-12-3"></span>**7.3 Endianess**

*endianess*.

[ORDER](#page-24-4).c*()*

<span id="page-12-4"></span>**7.3.1 Bit Ordering (Register)**

*()*

**Figure 7.1: Big Endian bit ordering versus Little Endian bit ordering**

The *naming* convention Bit0, Bit1, etc. and the bit's *significance* within a byte, word, etc. are different topics and shall not be mixed. The counting scheme of bits in Motorola[\[3\]](#page-8-5) µC-architecture's (Big Endian Bit Order) starts with Bit0 indicating the Most Significant Bit, whereas all other µC using Little Endian Bit Order assign Bit0 to be the Least

The MSB in an accumulator is always stored as the left-most bit regardless of the CPU type. Hence, Big and Little Endianess bit orders imply different bit-naming conventions.

**[SWS\_Platform\_00050]** dIn case of Big Endian byte ordering [CPU\\_BYTE\\_ORDER](#page-24-4) shall

14 of 30 Document ID 48: AUTOSAR\_CP\_SWS\_PlatformTypes

be assigned to [HIGH\\_BYTE\\_FIRST](#page-24-7) in the platform types header file.c*()*

**Important Note:**

Significant Bit!

<span id="page-13-0"></span>**7.3.2 Byte Ordering (Memory)**

**Figure 7.2: Big Endian ([HIGH\\_BYTE\\_FIRST](#page-24-7)) byte ordering**

n Byte1 Most Significant Byte [\(](#page-24-7)

n+1 Byte0 Least Significant Byte

shall be assigned to [LOW\\_BYTE\\_FIRST](#page-24-8) in the platform types header file.c*()*

**[SWS\_Platform\_00051]** dIn case of Little Endian byte ordering [CPU\\_BYTE\\_ORDER](#page-24-4)

**Figure 7.3: Little Endian ([LOW\\_BYTE\\_FIRST](#page-24-8)) byte ordering**

15 of 30 Document ID 48: AUTOSAR\_CP\_SWS\_PlatformTypes

*Address Data Order*

AUTOSAR CP R23-11

[HIGH\\_BYTE\\_FIRST](#page-24-7))

*Address Data Order*

*Byte0*.

Examples of usage:

[least](#page-20-6)

<span id="page-15-1"></span>**7.5 Boolean data type**

<sup>1</sup> boolean var = TRUE;

<sup>2</sup> ...

<sup>3</sup> var = TRUE; <sup>4</sup> var = FALSE;

n Byte0 Least Significant Byte [\(](#page-24-8)

n+1 Byte1 Most Significant Byte

**Naming convention for illustration:** The Most Significant Byte within a 16 bit wide data is named *Byte1*. The Least Significant Byte within a 16 bit wide data is named

**Important Note:** The naming convention *Byte0* and *Byte1* is not unique and may be

For details refer to the chapter "AUTOSAR Integer Data Types" of the document "Gen-

• Switch case arguments (e.g. maximum number of states = 17 ⇒ use [uint8\\_-](#page-20-6)

<span id="page-15-2"></span>**[SWS\_Platform\_00027]** dThe standard AUTOSAR type [boolean](#page-17-0) shall be imple-

Note: According to [\[4\]](#page-8-6), chapter 6.2.5 (page 33), line 2, an object declared as type \_Bool is large enough to store the values 0 and 1. Thus, the exact size of an object of

<span id="page-15-3"></span>**[SWS\_Platform\_00034]** dThe standard AUTOSAR type [boolean](#page-17-0) shall only be used in conjunction with the standard symbols [TRUE](#page-24-9) and [FALSE](#page-24-10). For value assignments of variables of type [boolean](#page-17-0) no arithmetic or logical operators (+, ++, -, --, \*, /, %, <<,

16 of 30 Document ID 48: AUTOSAR\_CP\_SWS\_PlatformTypes

mented using the C99 build-in type \_Bool.c*[\(SRS\\_BSW\\_00378\)](#page-11-1)*

>>, ~, &) must be used. The only allowed forms of assignment are:

<sup>5</sup> var = (a < b) /\* same for ">", "<=", ">=" \*/

<sup>6</sup> var = (c && d) /\* same for "!", "||" \*/ <sup>7</sup> var = (e != f) /\* same for "==" \*/

The only allowed forms of comparison are:

type [boolean](#page-17-0) is NOT defined by AUTOSAR anymore.

• Loop counters (e.g. maximum loop count = 124 ⇒ use [uint8\\_least](#page-20-6)

different in the manufacturer's reference documentation for a particular µC.

<span id="page-15-0"></span>**7.4 Optimized integer data types**

eral Requirements on Basic Software Modules" [\[1\]](#page-8-3).

AUTOSAR CP R23-11

[LOW\\_BYTE\\_FIRST](#page-24-8))

Section 7.2 "Error Handling" of the document "General Specification of Basic Software Modules" [\[1\]](#page-8-3) describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, the following section specifies particular errors arranged in

17 of 30 Document ID 48: AUTOSAR\_CP\_SWS\_PlatformTypes

<sup>1</sup> boolean var = FALSE;

 if (var == TRUE) ... if (var == FALSE) ... if (var != TRUE) ... if (var != FALSE) ...

<span id="page-16-0"></span>**7.6 Error classification**

the respective subsections below.

There are no development errors.

<span id="page-16-1"></span>**7.6.1 Development Errors**

<span id="page-16-2"></span>**7.6.2 Runtime Errors**

<span id="page-16-3"></span>**7.6.3 Transient Faults**

There are no runtime errors.

There are no transient faults.

<span id="page-16-4"></span>**7.6.4 Production Errors**

There are no production errors.

<span id="page-16-5"></span>**7.6.5 Extended Production Errors**

There are no extended production errors.

<sup>7</sup> if (var) ... <sup>8</sup> if (!var) ...

c*[\(SRS\\_BSW\\_00378\)](#page-11-1)*

BSW modules.

<sup>2</sup> ...

**[SWS\_Platform\_00061]** dConcerning the signed integer types, AUTOSAR supports for compiler and target implementation only 2 complement arithmetic. This directly

<span id="page-17-7"></span>**[SWS\_Platform\_00026] Definition of ImplementationDataType boolean** d

TRUE true – *Description* This standard AUTOSAR type shall only be used together with the definitions TRUE and FALSE.

*Range* FALSE false –

See [\[SWS\\_Platform\\_00027\]](#page-15-2) for implementation and usage.

*Description* This standard AUTOSAR type shall be of 8 bit unsigned.

<span id="page-17-6"></span>**[SWS\_Platform\_00013] Definition of ImplementationDataType uint8** d

*Range* UINT8\_MIN 0 Minimum possible uint8 value

18 of 30 Document ID 48: AUTOSAR\_CP\_SWS\_PlatformTypes

UINT8\_MAX 255 Maximum possible uint8 value

<span id="page-17-1"></span>**8 API specification**

<span id="page-17-2"></span>**8.1 Imported types**

<span id="page-17-3"></span>**8.2 Type definitions**

impacts the chosen ranges for these types.c*()*

Not applicable.

<span id="page-17-4"></span>**8.2.1 boolean**

<span id="page-17-0"></span>*Name* boolean *Kind* Type

*Variation* –

c*[\(SRS\\_BSW\\_00378\)](#page-11-1)*

*Name* uint8 *Kind* Type

*Variation* –

c*[\(SRS\\_BSW\\_00304\)](#page-11-2)*

*Available via* Platform\_Types.h

<span id="page-17-5"></span>**8.2.2 uint8**

*Available via* Platform\_Types.h

<span id="page-18-4"></span>**[SWS\_Platform\_00014] Definition of ImplementationDataType uint16** d

<span id="page-18-5"></span>**[SWS\_Platform\_00015] Definition of ImplementationDataType uint32** d

<span id="page-18-6"></span>**[SWS\_Platform\_00066] Definition of ImplementationDataType uint64** d

*Range* UINT64\_MIN 0 Minimum possible uint64 value

19 of 30 Document ID 48: AUTOSAR\_CP\_SWS\_PlatformTypes

*Range* UINT32\_MIN 0 Minimum possible uint32 value

*Description* This standard AUTOSAR type shall be of 16 bit unsigned.

*Description* This standard AUTOSAR type shall be 32 bit unsigned.

*Description* This standard AUTOSAR type shall be 64 bit unsigned.

*Range* UINT16\_MIN 0 Minimum possible uint16 value

UINT16\_MAX 65535 Maximum possible uint16 value

UINT32\_MAX 4294967295 Maximum possible uint32 value

<span id="page-18-0"></span>UINT64\_MAX 18446744073709551615 Maximum possible uint64 value

<span id="page-18-1"></span>**8.2.3 uint16**

*Name* uint16 *Kind* Type

*Variation* –

c*[\(SRS\\_BSW\\_00304\)](#page-11-2)*

*Name* uint32 *Kind* Type

*Variation* –

c*[\(SRS\\_BSW\\_00304\)](#page-11-2)*

*Name* uint64 *Kind* Type

*Variation* –

c*()*

*Available via* Platform\_Types.h

<span id="page-18-3"></span>**8.2.5 uint64**

*Available via* Platform\_Types.h

<span id="page-18-2"></span>**8.2.4 uint32**

*Available via* Platform\_Types.h

<span id="page-19-3"></span>**[SWS\_Platform\_00016] Definition of ImplementationDataType sint8** d

<span id="page-19-4"></span>**[SWS\_Platform\_00017] Definition of ImplementationDataType sint16** d

<span id="page-19-5"></span>**[SWS\_Platform\_00018] Definition of ImplementationDataType sint32** d

*Range* SINT32\_MIN -2147483648 Minimum possible sint32 value

20 of 30 Document ID 48: AUTOSAR\_CP\_SWS\_PlatformTypes

*Range* SINT16\_MIN -32768 Minimum possible sint16 value

*Description* This standard AUTOSAR type shall be of 8 bit signed.

*Description* This standard AUTOSAR type shall be of 16 bit signed.

*Description* This standard AUTOSAR type shall be 32 bit signed.

*Range* SINT8\_MIN -128 Minimum possible sint8 value

SINT8\_MAX 127 Maximum possible sint8 value

SINT16\_MAX 32767 Maximum possible sint16 value

SINT32\_MAX 2147483647 Maximum possible sint32 value

<span id="page-19-0"></span>**8.2.6 sint8**

*Name* sint8 *Kind* Type

*Variation* –

c*[\(SRS\\_BSW\\_00304\)](#page-11-2)*

*Name* sint16 *Kind* Type

*Variation* –

c*[\(SRS\\_BSW\\_00304\)](#page-11-2)*

*Name* sint32 *Kind* Type

*Variation* –

c*[\(SRS\\_BSW\\_00304\)](#page-11-2)*

*Available via* Platform\_Types.h

<span id="page-19-2"></span>**8.2.8 sint32**

*Available via* Platform\_Types.h

<span id="page-19-1"></span>**8.2.7 sint16**

*Available via* Platform\_Types.h

<span id="page-20-7"></span>**[SWS\_Platform\_00067] Definition of ImplementationDataType sint64** d

*Description* This standard AUTOSAR type shall be 64 bit signed.

<span id="page-20-4"></span>**[SWS\_Platform\_00020] Definition of datatype uint8\_least** d

*Description* This optimized AUTOSAR type shall be at least 8 bit unsigned.

<span id="page-20-5"></span>**[SWS\_Platform\_00021] Definition of datatype uint16\_least** d

*Description* This optimized AUTOSAR type shall be at least 16 bit unsigned.

*Range* At least 0..65535 – 0x0000..0xFFFF

21 of 30 Document ID 48: AUTOSAR\_CP\_SWS\_PlatformTypes

*Range* At least 0..255 – 0x00..0xFF

*Range* SINT64\_MIN -9223372036854775808 Minimum possible sint64 value

<span id="page-20-0"></span>SINT64\_MAX 9223372036854775807 Maximum possible sint64 value

<span id="page-20-1"></span>**8.2.9 sint64**

*Name* sint64 *Kind* Type

*Variation* –

<span id="page-20-2"></span>**8.2.10 uint8\_least**

c*[\(SRS\\_BSW\\_00304\)](#page-11-2)*

<span id="page-20-3"></span>**8.2.11 uint16\_least**

c*[\(SRS\\_BSW\\_00304\)](#page-11-2)*

*Name* uint16\_least *Kind* Type *Derived from* uint

*Available via* Platform\_Types.h

<span id="page-20-6"></span>*Name* uint8\_least *Kind* Type *Derived from* uint

*Available via* Platform\_Types.h

See chapter [7.4](#page-15-0) for implementation and usage.

See chapter [7.4](#page-15-0) for implementation and usage.

c*()*

*Available via* Platform\_Types.h

<span id="page-21-0"></span>**8.2.12 uint32\_least**

c*[\(SRS\\_BSW\\_00304\)](#page-11-2)*

<span id="page-21-1"></span>**8.2.13 sint8\_least**

c*[\(SRS\\_BSW\\_00304\)](#page-11-2)*

<span id="page-21-2"></span>**8.2.14 sint16\_least**

c*[\(SRS\\_BSW\\_00304\)](#page-11-2)*

*Name* sint16\_least *Kind* Type *Derived from* sint

*Available via* Platform\_Types.h

*Name* sint8\_least *Kind* Type *Derived from* sint

*Available via* Platform\_Types.h

*Name* uint32\_least *Kind* Type *Derived from* uint

*Available via* Platform\_Types.h

See chapter [7.4](#page-15-0) for implementation and usage.

See chapter [7.4](#page-15-0) for implementation and usage.

See chapter [7.4](#page-15-0) for implementation and usage.

<span id="page-21-3"></span>**[SWS\_Platform\_00022] Definition of datatype uint32\_least** d

*Description* This optimized AUTOSAR type shall be at least 32 bit unsigned.

<span id="page-21-4"></span>**[SWS\_Platform\_00023] Definition of datatype sint8\_least** d

*Description* This optimized AUTOSAR type shall be at least 8 bit signed.

<span id="page-21-5"></span>**[SWS\_Platform\_00024] Definition of datatype sint16\_least** d

*Description* This optimized AUTOSAR type shall be at least 16 bit signed.

*Range* At least -32768..+32767 – 0x8000..0x7FFF

22 of 30 Document ID 48: AUTOSAR\_CP\_SWS\_PlatformTypes

*Range* At least -128..+127 – 0x80..0x7F

*Range* At least 0..4294967295 – 0x00000000..0xFFFFFFFF

– 0x80000000..0x7FFFFFFF

<span id="page-22-0"></span>**8.2.15 sint32\_least**

c*[\(SRS\\_BSW\\_00304\)](#page-11-2)*

*Name* float32 *Kind* Type

*Variation* –

<span id="page-22-2"></span>**8.2.17 float64**

*Name* float64 *Kind* Type

*Available via* Platform\_Types.h

*Available via* Platform\_Types.h

<span id="page-22-1"></span>**8.2.16 float32**

*Range*

c*()*

*Range*

c*()*

*Name* sint32\_least *Kind* Type *Derived from* sint *Range* At least

*Available via* Platform\_Types.h

<span id="page-22-3"></span>**[SWS\_Platform\_00025] Definition of datatype sint32\_least** d

-2147483648..+2147483647

<span id="page-22-5"></span>**[SWS\_Platform\_00042] Definition of datatype float64** d

See chapter [7.4](#page-15-0) for implementation and usage.

*Description* This optimized AUTOSAR type shall be at least 32 bit signed.

<span id="page-22-4"></span>**[SWS\_Platform\_00041] Definition of ImplementationDataType float32** d

FLOAT32\_MIN 1.17549435e-38 Smallest positive value of float32

FLOAT32\_EPSILON 1.19209290e-07 Smallest increment between two

FLOAT64\_MIN 2.2250738585072014e-308 Smallest positive value of float64

FLOAT64\_EPSILON 2.2204460492503131e-16 Smallest increment between two

FLOAT64\_MAX 1.7976931348623157e+308 Largest value of float64

754-2008 with encoding parameters specified in chapter 3.6, table 3.5, column "binary64".

*Description* This standard AUTOSAR type shall follow the 64-bit binary interchange format according to IEEE

23 of 30 Document ID 48: AUTOSAR\_CP\_SWS\_PlatformTypes

values of float32

values of float64

FLOAT32\_MAX 3.40282347e+38 Largest value of float32

754-2008 with encoding parameters specified in chapter 3.6, table 3.5, column "binary32".

*Description* This standard AUTOSAR type shall follow the 32-bit binary interchange format according to IEEE

<span id="page-23-10"></span>**[SWS\_Platform\_91001] Definition of ImplementationDataType VoidPtr** d

Note: This type shall be used for buffers that contain data returned to the caller.

<span id="page-23-11"></span>**[SWS\_Platform\_91002] Definition of ImplementationDataType ConstVoidPtr** d

Note: This type shall be used for buffers that are passed to the callee.

<span id="page-23-6"></span><span id="page-23-5"></span><span id="page-23-4"></span>CPU\_TYPE\_8 – Indicating a 8 bit processor CPU\_TYPE\_16 – Indicating a 16 bit processor CPU\_TYPE\_32 – Indicating a 32 bit processor

<span id="page-23-8"></span><span id="page-23-7"></span>CPU\_TYPE\_64 – Indicating a 64 bit processor

*Description* This symbol shall be defined as #define having one of the values CPU\_TYPE\_8, CPU\_TYPE\_16,

24 of 30 Document ID 48: AUTOSAR\_CP\_SWS\_PlatformTypes

CPU\_TYPE\_32 or CPU\_TYPE\_64 according to the platform.

*Description* This standard AUTOSAR type shall be a void pointer

*Description* This standard AUTOSAR type shall be a void pointer to const.

<span id="page-23-9"></span>**[SWS\_Platform\_00064] Definition of datatype CPU\_TYPE** d

<span id="page-23-0"></span>**8.2.18 VoidPtr**

*Name* VoidPtr *Kind* Pointer *Type* void\*

*Variation* –

<span id="page-23-1"></span>**8.2.19 ConstVoidPtr**

*Variation* –

<span id="page-23-3"></span>**8.3.1 CPU\_TYPE**

*Name* ConstVoidPtr *Kind* Const Pointer *Type* const void\*

*Available via* Platform\_Types.h

<span id="page-23-2"></span>**8.3 Symbol definitions**

*Name* CPU\_TYPE *Kind* Enumeration

*Available via* Platform\_Types.h

c*()*

c*()*

*Range*

c*()*

*Available via* Platform\_Types.h

<span id="page-24-5"></span><span id="page-24-3"></span>MSB\_FIRST – The most significant bit is the first bit of the bit

<span id="page-24-6"></span>LSB\_FIRST – The least significant bit is the first bit of the bit

<span id="page-24-7"></span><span id="page-24-4"></span>HIGH\_BYTE\_FIRST – Within uint16, the high byte is located before

<span id="page-24-8"></span>LOW\_BYTE\_FIRST – Within uint16, the low byte is located before

the low byte.

the high byte.

sequence.

sequence.

<span id="page-24-0"></span>**8.3.2 CPU\_BIT\_ORDER**

*Range*

c*()*

*Range*

c*()*

c*()*

*Name* CPU\_BIT\_ORDER *Kind* Enumeration

*Available via* Platform\_Types.h

<span id="page-24-1"></span>**8.3.3 CPU\_BYTE\_ORDER**

*Kind* Enumeration

*Available via* Platform\_Types.h

*Name* TRUE\_FALSE *Kind* Enumeration

<span id="page-24-2"></span>**8.3.4 TRUE, FALSE**

*Name* CPU\_BYTE\_ORDER

<span id="page-24-11"></span>**[SWS\_Platform\_00038] Definition of datatype CPU\_BIT\_ORDER** d

<span id="page-24-12"></span>**[SWS\_Platform\_00039] Definition of datatype CPU\_BYTE\_ORDER** d

BYTE\_FIRST according to the platform.

<span id="page-24-13"></span>**[SWS\_Platform\_00056] Definition of datatype TRUE\_FALSE** d

<span id="page-24-10"></span><span id="page-24-9"></span>TRUE true –

25 of 30 Document ID 48: AUTOSAR\_CP\_SWS\_PlatformTypes

*Range* FALSE false –

#ifndef TRUE #define TRUE true

#ifndef FALSE #define FALSE false

#endif

#endif

*Available via* Platform\_Types.h

*Description* The symbols TRUE and FALSE shall be defined as follows:

according to the platform.

*Description* This symbol shall be defined as #define having one of the values MSB\_FIRST or LSB\_FIRST

*Description* This symbol shall be defined as #define having one of the values HIGH\_BYTE\_FIRST or LOW\_

**[SWS\_Platform\_00054]** dIn case of in-built compiler support of the symbols, redefini-

**[SWS\_Platform\_00055]** dThese symbols shall only be used in conjunction with the

26 of 30 Document ID 48: AUTOSAR\_CP\_SWS\_PlatformTypes

tions shall be avoided using a conditional check.c*()*

[boolean](#page-17-0) type defined in Platform\_Types.h.c*()*

<span id="page-25-0"></span>**8.4 Function definitions**

<span id="page-25-1"></span>**8.5 Call-back notifications**

<span id="page-25-2"></span>**8.6 Scheduled functions**

<span id="page-25-3"></span>**8.7 Expected Interfaces**

Not applicable.

Not applicable.

Not applicable.

Not applicable.

27 of 30 Document ID 48: AUTOSAR\_CP\_SWS\_PlatformTypes

<span id="page-26-0"></span>**9 Sequence diagrams**

Not applicable.

<span id="page-27-0"></span>**10 Configuration specification**

For details refer to the chapter 10.3 "Published Information" in [\[1\]](#page-8-3).

28 of 30 Document ID 48: AUTOSAR\_CP\_SWS\_PlatformTypes

<span id="page-27-1"></span>**10.1 Published parameters**

<span id="page-28-0"></span>**A Not applicable requirements**

*BSW\_00492, SRS\_BSW\_00493, SRS\_BSW\_00494)*

<span id="page-28-1"></span>**[SWS\_Platform\_NA\_00063]** dThese requirements are not applicable to this specification.c*(SRS\_BSW\_00003, SRS\_BSW\_00004, SRS\_BSW\_00006, SRS\_BSW\_00318, SRS\_BSW\_00351, SRS\_BSW\_00353, SRS\_BSW\_00380, SRS\_BSW\_00402, SRS\_- BSW\_00403, SRS\_BSW\_00424, SRS\_BSW\_00425, SRS\_BSW\_00426, SRS\_- BSW\_00427, SRS\_BSW\_00428, SRS\_BSW\_00433, SRS\_BSW\_00437, SRS\_- BSW\_00438, SRS\_BSW\_00439, SRS\_BSW\_00440, SRS\_BSW\_00441, SRS\_- BSW\_00447, SRS\_BSW\_00448, SRS\_BSW\_00449, SRS\_BSW\_00450, SRS\_- BSW\_00451, SRS\_BSW\_00452, SRS\_BSW\_00453, SRS\_BSW\_00454, SRS\_- BSW\_00456, SRS\_BSW\_00457, SRS\_BSW\_00458, SRS\_BSW\_00459, SRS\_- BSW\_00460, SRS\_BSW\_00461, SRS\_BSW\_00462, SRS\_BSW\_00463, SRS\_- BSW\_00464, SRS\_BSW\_00465, SRS\_BSW\_00466, SRS\_BSW\_00467, SRS\_- BSW\_00469, SRS\_BSW\_00470, SRS\_BSW\_00471, SRS\_BSW\_00472, SRS\_- BSW\_00473, SRS\_BSW\_00477, SRS\_BSW\_00478, SRS\_BSW\_00479, SRS\_- BSW\_00480, SRS\_BSW\_00481, SRS\_BSW\_00482, SRS\_BSW\_00483, SRS\_- BSW\_00484, SRS\_BSW\_00485, SRS\_BSW\_00486, SRS\_BSW\_00487, SRS\_- BSW\_00488, SRS\_BSW\_00489, SRS\_BSW\_00490, SRS\_BSW\_00491, SRS\_-*

29 of 30 Document ID 48: AUTOSAR\_CP\_SWS\_PlatformTypes

<span id="page-29-0"></span>**B Change history of AUTOSAR traceable items**

**TOSAR Release R22-11**

[\[SWS\\_Platform\\_NA\\_00063\]](#page-28-1)

<span id="page-29-2"></span>**B.1.1 Added Specification Items in R22-11**

<span id="page-29-3"></span>**B.1.2 Changed Specification Items in R22-11**

<span id="page-29-4"></span>**B.1.3 Deleted Specification Items in R22-11**

[SWS\_Platform\_00060] [SWS\_Platform\_00063]

**TOSAR Release R23-11**

none

none

none

<span id="page-29-6"></span>**B.2.1 Added Specification Items in R23-11**

<span id="page-29-7"></span>**B.2.2 Changed Specification Items in R23-11**

<span id="page-29-8"></span>**B.2.3 Deleted Specification Items in R23-11**

<span id="page-29-1"></span>**B.1 Traceable item history of this document according to AU-**

[\[SWS\\_Platform\\_00013\]](#page-17-6) [\[SWS\\_Platform\\_00014\]](#page-18-4) [\[SWS\\_Platform\\_00015\]](#page-18-5) [\[SWS\\_Plat](#page-19-3)[form\\_00016\]](#page-19-3) [\[SWS\\_Platform\\_00017\]](#page-19-4) [\[SWS\\_Platform\\_00018\]](#page-19-5) [\[SWS\\_Platform\\_00020\]](#page-20-4) [\[SWS\\_Platform\\_00021\]](#page-20-5) [\[SWS\\_Platform\\_00022\]](#page-21-3) [\[SWS\\_Platform\\_00023\]](#page-21-4) [\[SWS\\_Plat](#page-21-5)[form\\_00024\]](#page-21-5) [\[SWS\\_Platform\\_00025\]](#page-22-3) [\[SWS\\_Platform\\_00026\]](#page-17-7) [\[SWS\\_Platform\\_00027\]](#page-15-2) [\[SWS\\_Platform\\_00038\]](#page-24-11) [\[SWS\\_Platform\\_00039\]](#page-24-12) [\[SWS\\_Platform\\_00041\]](#page-22-4) [\[SWS\\_Plat](#page-22-5)[form\\_00042\]](#page-22-5) [\[SWS\\_Platform\\_00056\]](#page-24-13) [\[SWS\\_Platform\\_00064\]](#page-23-9) [\[SWS\\_Platform\\_00066\]](#page-18-6)

<span id="page-29-5"></span>**B.2 Traceable item history of this document according to AU-**

30 of 30 Document ID 48: AUTOSAR\_CP\_SWS\_PlatformTypes

[\[SWS\\_Platform\\_00067\]](#page-20-7) [\[SWS\\_Platform\\_91001\]](#page-23-10) [\[SWS\\_Platform\\_91002\]](#page-23-11)