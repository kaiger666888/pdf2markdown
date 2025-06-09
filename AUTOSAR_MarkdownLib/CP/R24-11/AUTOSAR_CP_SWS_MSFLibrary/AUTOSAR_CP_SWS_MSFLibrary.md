**Document Title** Specification of MSFLibrary

**Document Change History**

1 of 24 Document ID 1085: AUTOSAR\_CP\_SWS\_MSFLibrary

• Initial release

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

**Document Identification No** 1085

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 24 Document ID 1085: AUTOSAR\_CP\_SWS\_MSFLibrary

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-4-0) 5

[2 Acronyms and Abbreviations](#page-5-0) 6

[3 Related documentation](#page-6-0) 7

[4 Constraints and assumptions](#page-7-0) 8

[5 Dependencies to other modules](#page-8-0) 9

[6 Requirements Tracing](#page-9-0) 10

[7 Functional specification](#page-10-0) 11

[8 API specification](#page-12-0) 13

[9 Sequence diagrams](#page-19-0) 20

3 of 24 Document ID 1085: AUTOSAR\_CP\_SWS\_MSFLibrary

[8.1 Imported types](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [8.2 Type definitions](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [8.3 Function definitions](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [8.3.1 Memory Copy Routine](#page-13-2) . . . . . . . . . . . . . . . . . . . . . . . 14 [8.3.2 Aligned Memory Copy Routine](#page-14-0) . . . . . . . . . . . . . . . . . . 15 [8.3.3 Memory Move Routine](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . 16 [8.3.4 Memory Filling Routine](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . 17 [8.4 Callback notifications](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [8.5 Scheduled functions](#page-16-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [8.6 Expected interfaces](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [8.6.1 Mandatory interfaces](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . 18 [8.6.2 Optional interfaces](#page-17-2) . . . . . . . . . . . . . . . . . . . . . . . . . 18 [8.6.3 Configurable interfaces](#page-17-3) . . . . . . . . . . . . . . . . . . . . . . 18 [8.7 Version API](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [8.7.1 Msf\\_GetVersionInfo](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . 19

[7.1 API behavior](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [7.2 Initialization and shutdown](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [7.3 Using Library API](#page-10-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [7.4 Error Classification](#page-10-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [7.4.1 Development Errors](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . . . 12 [7.4.2 Runtime Errors](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [7.4.3 Production Errors](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . . 12 [7.4.4 Extended Production Errors](#page-11-3) . . . . . . . . . . . . . . . . . . . . 12 [7.5 Security Events](#page-11-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12

[3.1 Input documents & related standards and norms](#page-6-1) . . . . . . . . . . . . . 7 [3.2 Related specification](#page-6-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7

[4.1 Limitations](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [4.2 Applicability to car domains](#page-7-2) . . . . . . . . . . . . . . . . . . . . . . . . . 8

**Contents**

[10 Configuration specification](#page-20-0) 21

[A Not applicable requirements](#page-21-0) 22

[B Change history of AUTOSAR traceable items](#page-22-0) 23

4 of 24 Document ID 1085: AUTOSAR\_CP\_SWS\_MSFLibrary

[lease R24-11](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [B.1.1 Added Specification Items in R24-11](#page-22-2) . . . . . . . . . . . . . . . 23 [B.1.2 Changed Specification Items in R24-11](#page-22-3) . . . . . . . . . . . . . 23 [B.1.3 Deleted Specification Items in R24-11](#page-22-4) . . . . . . . . . . . . . . 23 [B.1.4 Added Constraints in R24-11](#page-22-5) . . . . . . . . . . . . . . . . . . . 23 [B.1.5 Changed Constraints in R24-11](#page-23-0) . . . . . . . . . . . . . . . . . 24 [B.1.6 Deleted Constraints in R24-11](#page-23-1) . . . . . . . . . . . . . . . . . . 24

[B.1 Traceable item history of this document according to AUTOSAR Re-](#page-22-1)

<span id="page-4-0"></span>**1 Introduction and functional overview**

depend on the existing <string.h> provided by compiler vendors.

dard Function Library (Msf).

This specification defines the functionality and the API of the AUTOSAR Memory Stan-

The functionallity provided by this specification is similar to existing standard functions which are provided by C environments (see [\[1,](#page-6-3) ISO-IEC-9899-1999]). AUTOSAR provides this specification in order to harmonize existing similar functions and to not

5 of 24 Document ID 1085: AUTOSAR\_CP\_SWS\_MSFLibrary

<span id="page-5-0"></span>**2 Acronyms and Abbreviations**

that are not included in the [\[2,](#page-6-4) AUTOSAR glossary].

Msf Memory Standard Functions

Abbreviation / Acronym: Description:

The glossary below includes acronyms and abbreviations relevant to the Msf module

6 of 24 Document ID 1085: AUTOSAR\_CP\_SWS\_MSFLibrary

<span id="page-6-0"></span>**3 Related documentation**

AUTOSAR\_FO\_TR\_Glossary

AUTOSAR\_CP\_RS\_Libraries

AUTOSAR\_CP\_RS\_BSWGeneral

AUTOSAR\_CP\_SWS\_PlatformTypes

<span id="page-6-6"></span>[4] Requirements on Libraries

<span id="page-6-2"></span>**3.2 Related specification**

AUTOSAR\_CP\_SWS\_BSWGeneral

<span id="page-6-5"></span>[3] General Specification of Basic Software Modules

<span id="page-6-7"></span>[5] General Requirements on Basic Software Modules

<span id="page-6-8"></span>[6] Specification of Platform Types for Classic Platform

AUTOSAR provides a General Specification on Basic Software modules [\[3,](#page-6-5) SWS BSW

7 of 24 Document ID 1085: AUTOSAR\_CP\_SWS\_MSFLibrary

General], which applies also to BSW modules and (in parts) to libraries.

<span id="page-6-3"></span>[1] ISO/IEC 9899:1999 <https://www.iso.org>

<span id="page-6-4"></span>[2] Glossary

<span id="page-6-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-7-0"></span>**4 Constraints and assumptions**

<span id="page-7-2"></span>**4.2 Applicability to car domains**

8 of 24 Document ID 1085: AUTOSAR\_CP\_SWS\_MSFLibrary

<span id="page-7-1"></span>**4.1 Limitations**

No limitations

No restrictions

<span id="page-8-0"></span>**5 Dependencies to other modules**

9 of 24 Document ID 1085: AUTOSAR\_CP\_SWS\_MSFLibrary

No dependencies to other modules.

<span id="page-9-0"></span>**6 Requirements Tracing**

<span id="page-9-2"></span>**[SRS\_BSW\_00003]** All software modules shall provide

<span id="page-9-3"></span>**[SRS\_BSW\_00318]** Each AUTOSAR Basic Software

<span id="page-9-4"></span>**[SRS\_BSW\_00321]** The version numbers of AUTOSAR

<span id="page-9-1"></span>**[SRS\_BSW\_00407]** Each BSW module shall provide a

implementation

**Requirement Description Satisfied by**

version and identification information

Module file shall provide version numbers in the header file

Basic Software Modules shall be enumerated according specific rules

function to read out the version information of a dedicated module

fulfillment of these.

The following tables reference the requirements specified in [\[4\]](#page-6-6) and [\[5\]](#page-6-7) and links to the

**Table 6.1: Requirements Tracing**

10 of 24 Document ID 1085: AUTOSAR\_CP\_SWS\_MSFLibrary

[\[CP\\_SWS\\_Msf\\_00011\]](#page-18-2)

[\[CP\\_SWS\\_Msf\\_00011\]](#page-18-2)

[\[CP\\_SWS\\_Msf\\_00011\]](#page-18-2)

[\[CP\\_SWS\\_Msf\\_00011\]](#page-18-2)

<span id="page-10-0"></span>**7 Functional specification**

(see [\[1,](#page-6-3) ISO-IEC-9899-1999]) <string.h>:

<span id="page-10-2"></span>**7.2 Initialization and shutdown**

The library provides various runtime optimized memory handling functions.

Memory block copy function: string.h/memcpy -> [Msf\\_MemCopy](#page-13-3)

Memory filling function: string.h/memset -> [Msf\\_MemSet\\_TypeMn](#page-16-3)

Additionally there is an optimized memcopy for 32bit aligned areas:

The following functions shall be replacements for the ones of the C standard library

Memory block copy function for overlapping memory regions: string.h/memmove ->

As Msf is a library no initialization is required. There is also no shutdown functionality.

Msf API can be directly called from BSW modules or SWC. No port definition is re-

Using a library shall be documented. If a BSW module or a SWC uses a Library, the developer shall add an Implementation.DependencyOnArtifact in the BSWMDT/

Section "Error Handling" of the document [\[3\]](#page-6-5) "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in

11 of 24 Document ID 1085: AUTOSAR\_CP\_SWS\_MSFLibrary

As libraries do not depend on other BSW modules, they do not report errors.

<span id="page-10-1"></span>**7.1 API behavior**

[Msf\\_MemMove](#page-15-1)

[Msf\\_MemCopyAligned\\_u32](#page-14-1)

<span id="page-10-3"></span>**7.3 Using Library API**

quired. It is a pure function call.

<span id="page-10-4"></span>**7.4 Error Classification**

SWCT.

BSW modules.

<span id="page-11-0"></span>**7.4.1 Development Errors**

<span id="page-11-1"></span>**7.4.2 Runtime Errors**

There are no runtime errors.

<span id="page-11-2"></span>**7.4.3 Production Errors**

<span id="page-11-4"></span>**7.5 Security Events**

There are no production errors.

<span id="page-11-3"></span>**7.4.4 Extended Production Errors**

There are no extended production errors.

The module does not report security events.

12 of 24 Document ID 1085: AUTOSAR\_CP\_SWS\_MSFLibrary

There are no development errors.

<span id="page-12-0"></span>**8 API specification**

In this chapter all types included from the following files are listed.

*Module Header File Imported Type* Std Std\_Types.h Std\_VersionInfoType

the integer types will vary between implementations.

as \_u8 which shall be interpreted as \_b. (Boolean)

As a convention in the rest of the document:

means Type Mnemonic for Input 1)

(using <InType> or <OutType>).

shall be interpreted as \_u8 only.

The following mnemonic are used in the library routine names.

**Size Platform Type Mnemonic**

unsigned 8-Bit boolean u8 signed 8-Bit sint8 s8 signed 16-Bit sint16 s16 signed 32-Bit sint32 s32 unsigned 8-Bit uint8 u8 unsigned 16-Bit uint16 u16 unsigned 32-Bit uint32 u32

<span id="page-12-2"></span>**[CP\_SWS\_Msf\_00012] Definition of imported datatypes of module Msf**

It is observed that since the sizes of the integer types provided by the C language are implementation-defined, the range of values that may be represented within each of

Thus, in order to improve the portability of the software, these types are defined in [\[6\]](#page-6-8).

The naming convention for the API's with boolean return type/parameter type is given

If there is no boolean data type present in the return type/parameter type then \_u8

**Table 8.1: Base Types**

• Mnemonics will be used in the name of the routines (using <InTypeMn1> that

• The real type will be used in the description of the prototypes of the routines

13 of 24 Document ID 1085: AUTOSAR\_CP\_SWS\_MSFLibrary

<span id="page-12-1"></span>**8.1 Imported types**

*Status:* DRAFT

d

c

Note:

<span id="page-13-0"></span>**8.2 Type definitions**

<span id="page-13-1"></span>**8.3 Function definitions**

<span id="page-13-2"></span>**8.3.1 Memory Copy Routine**

*Service Name* Msf\_MemCopy (draft) *Syntax* void\* Msf\_MemCopy (

*Service ID [hex]* 0x100 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None

*Available via* Msf.h

[Msf\\_MemCopyAligned\\_u32](#page-14-1).

*Status:* DRAFT

)

*Status:* DRAFT

<span id="page-13-5"></span>**[CP\_SWS\_Msf\_00003] Definition of API function Msf\_MemCopy**

<span id="page-13-3"></span>void\* Dest, const void\* Src, uint32 NrOfBytes

*Parameters (in)* Src Pointer to source input data

*Parameters (out)* Dest Pointer to destination data *Return value* void\* Copy of Dest address

**Tags:** atp.Status=draft

copy operation of 32 bit aligned 32 bit double words use

<span id="page-13-4"></span>**[CP\_SWS\_Msf\_CONSTR\_00001] Array size restrictions**

applies to [Msf\\_MemCopy](#page-13-3) and [Msf\\_MemCopyAligned\\_u32](#page-14-1).c

NrOfBytes Block size

memory block pointed to by destination Dest.

*Description* Copies the values of NrOfBytes bytes from the location pointed to by source Src directly to the

The underlying type of the objects pointed to by both the source and destination pointers are irrelevant for this function. The result is a binary copy of the data. For faster

dTo avoid undefined behavior, the size of the arrays pointed to by both the destination and source parameters shall be at least NrOfBytes bytes and shall not overlap. This

14 of 24 Document ID 1085: AUTOSAR\_CP\_SWS\_MSFLibrary

None

d

c

<span id="page-14-0"></span>**8.3.2 Aligned Memory Copy Routine**

*Service Name* Msf\_MemCopyAligned\_u32 (draft)

<span id="page-14-1"></span>)

*Service ID [hex]* 0x101 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None

*Available via* Msf.h

*Syntax* uint32\* Msf\_MemCopyAligned\_u32 ( uint32\* Dest, const uint32\* Src, uint32 NrOfDWords

*Parameters (in)* Src Pointer to source input data

*Parameters (out)* Dest Pointer to destination data *Return value* uint32\* Pointer to destination data

> region shall not overlap. **Tags:** atp.Status=draft

Please also consider [\[CP\\_SWS\\_Msf\\_CONSTR\\_00001\]](#page-13-4).

fines the 32 bit double words, not bytes.

*Status:* DRAFT

d

c

<span id="page-14-2"></span>**[CP\_SWS\_Msf\_00005] Definition of API function Msf\_MemCopyAligned\_u32**

NrOfDWords Number of 32 bit double word elements

*Description* Copies the values of NrOfElements 32 bit words from the location pointed to by source pointer

The source and data memory addresses shall be aligned to 32 bit boundaries. The function shall not perform any run-in for unaligned pointer access. Use [Msf\\_MemCopy](#page-13-3)

Contrary to [Msf\\_MemCopy](#page-13-3) and [Msf\\_MemMove](#page-15-1) the size parameter NrOfElements de-

15 of 24 Document ID 1085: AUTOSAR\_CP\_SWS\_MSFLibrary

for data, which are not aligned to 32 bit or have 8 or 16 bit word width.

Src directly to the memory block pointed to by destination pointer Dest. The source and data memory addresses shall be aligned according to the data type. Source and destination data

<span id="page-15-0"></span>**8.3.3 Memory Move Routine**

*Service Name* Msf\_MemMove (draft) *Syntax* void\* Msf\_MemMove (

*Service ID [hex]* 0x30

*Parameters (inout)* None

*Available via* Msf.h

from left to right.

*Sync/Async* Synchronous *Reentrancy* Reentrant

)

*Status:* DRAFT

d

c

<span id="page-15-2"></span>**[CP\_SWS\_Msf\_00007] Definition of API function Msf\_MemMove**

<span id="page-15-1"></span>void\* Dest, const void\* Src, uint32 NrOfBytes

*Parameters (in)* Src Pointer to source input data

*Parameters (out)* Dest Pointer to destination data *Return value* void\* Copy of Dest address

**Tags:** atp.Status=draft

NrOfBytes Block size

*Description* Copies the values of NrOfBytes bytes from the location pointed to by source pointer Src directly

The underlying type of the objects pointed to by both the source and destination pointers are irrelevant for this function. The result is a binary copy of the data. The function implementation shall copy without any temporary buffer. If the destination address is greater than the source address, the copy loop direction is from right to left, otherwise

16 of 24 Document ID 1085: AUTOSAR\_CP\_SWS\_MSFLibrary

to the memory block pointed to by destination pointer Dest. Copying takes place as if an

intermediate buffer were used, allowing the destination and source to overlap.

<span id="page-16-0"></span>**8.3.4 Memory Filling Routine**

*Service Name* Msf\_MemSet\_<TypeMn> (draft) *Syntax* <Type>\* Msf\_MemSet\_<TypeMn> (

)

*Parameters (in)* Pattern Fill pattern

*Service ID [hex]* 0x40 to 0x42 *Sync/Async* Synchronous *Reentrancy* Reentrant

*Parameters (inout)* None

*Available via* Msf.h

Function ID[hex] Function prototype

<span id="page-16-1"></span>**8.4 Callback notifications**

<span id="page-16-2"></span>**8.5 Scheduled functions**

List of functions:

<span id="page-16-3"></span><Type>\* Dest, <Type> Pattern, uint32 NrOfElements

*Parameters (out)* Dest Pointer to destination data *Return value* <Type>\* Pointer to destination data

> Dest to the specified value. **Tags:** atp.Status=draft

0x40 uint8 \*Msf\_MemSet\_u8(uint8 \*Dest, uint8 Pattern, uint32 NrOfElements) 0x41 uint16 \*Msf\_MemSet\_u16(uint16 \*Dest, uint16 Pattern, uint32 NrOfElements) 0x42 uint32 \*Msf\_MemSet\_u32(uint32 \*Dest, uint32 Pattern, uint32 NrOfElements)

*Status:* DRAFT

d

c

None

None

<span id="page-16-4"></span>**[CP\_SWS\_Msf\_00009] Definition of API function Msf\_MemSet\_<TypeMn>**

NrOfElements Number of elements

*Description* Sets the first NrOfElements words with the API type <Type> of the block of memory pointed by

17 of 24 Document ID 1085: AUTOSAR\_CP\_SWS\_MSFLibrary

<span id="page-17-0"></span>**8.6 Expected interfaces**

<span id="page-17-1"></span>**8.6.1 Mandatory interfaces**

<span id="page-17-4"></span>**[CP\_SWS\_Msf\_00013] Definition of mandatory interfaces required by module**

<span id="page-17-5"></span>**[CP\_SWS\_Msf\_00014] Definition of optional interfaces requested by module Msf**

18 of 24 Document ID 1085: AUTOSAR\_CP\_SWS\_MSFLibrary

*API Function Header File Description*

*API Function Header File Description*

None

**Msf**

d

c

d

c

None

*Status:* DRAFT

*Status:* DRAFT

There are no optional interfaces.

<span id="page-17-3"></span>**8.6.3 Configurable interfaces**

There are no mandatory interfaces.

<span id="page-17-2"></span>**8.6.2 Optional interfaces**

<span id="page-18-0"></span>**8.7 Version API**

d

c

<span id="page-18-1"></span>**8.7.1 Msf\_GetVersionInfo**

*Status:* DRAFT

*Service ID [hex]* 0xff

*Return value* None

*Available via* Msf.h

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Service Name* Msf\_GetVersionInfo (draft) *Syntax* void Msf\_GetVersionInfo (

)

[00321](#page-9-4)

*Description* Returns the version information of this library. **Tags:** atp.Status=draft

<span id="page-18-2"></span>**[CP\_SWS\_Msf\_00011] Definition of API function Msf\_GetVersionInfo**

Std\_VersionInfoType\* versioninfo

*Upstream requirements:* [SRS\\_BSW\\_00407,](#page-9-1) [SRS\\_BSW\\_00003,](#page-9-2) [SRS\\_BSW\\_00318,](#page-9-3) [SRS\\_BSW\\_-](#page-9-4)

*Parameters (out)* versioninfo Pointer to where to store the version information of this module.

19 of 24 Document ID 1085: AUTOSAR\_CP\_SWS\_MSFLibrary

Format according to SRS\_BSW\_00321.

<span id="page-19-0"></span>**9 Sequence diagrams**

20 of 24 Document ID 1085: AUTOSAR\_CP\_SWS\_MSFLibrary

None

<span id="page-20-0"></span>**10 Configuration specification**

In general, this chapter defines configuration parameters and their clustering into con-

21 of 24 Document ID 1085: AUTOSAR\_CP\_SWS\_MSFLibrary

tainers. As libraries do not have a configuration this chapter is empty.

<span id="page-21-0"></span>**A Not applicable requirements**

SRS\_BSW\_00472

dThe uptraces of this spec item are not applicable to this specification.c

22 of 24 Document ID 1085: AUTOSAR\_CP\_SWS\_MSFLibrary

*Upstream requirements:* SRS\_BSW\_00448, SRS\_BSW\_00344, SRS\_BSW\_00404, SRS\_BSW\_-

00405, SRS\_BSW\_00345, SRS\_BSW\_00159, SRS\_BSW\_00167, SRS\_BSW\_00171, SRS\_BSW\_00170, SRS\_BSW\_00380, SRS\_BSW\_- 00419, SRS\_BSW\_00383, SRS\_BSW\_00384, SRS\_BSW\_00388, SRS\_BSW\_00389, SRS\_BSW\_00390, SRS\_BSW\_00392, SRS\_BSW\_- 00393, SRS\_BSW\_00394, SRS\_BSW\_00395, SRS\_BSW\_00396, SRS\_BSW\_00403, SRS\_BSW\_00397, SRS\_BSW\_00398, SRS\_BSW\_- 00399, SRS\_BSW\_00400, SRS\_BSW\_00438, SRS\_BSW\_00375, SRS\_BSW\_00101, SRS\_BSW\_00416, SRS\_BSW\_00406, SRS\_BSW\_- 00467, SRS\_BSW\_00437, SRS\_BSW\_00168, SRS\_BSW\_00423, SRS\_BSW\_00424, SRS\_BSW\_00425, SRS\_BSW\_00426, SRS\_BSW\_- 00427, SRS\_BSW\_00428, SRS\_BSW\_00429, SRS\_BSW\_00432, SRS\_BSW\_00433, SRS\_BSW\_00450, SRS\_BSW\_00461, SRS\_BSW\_- 00451, SRS\_BSW\_00478, SRS\_BSW\_00336, SRS\_BSW\_00337, SRS\_BSW\_00369, SRS\_BSW\_00339, SRS\_BSW\_00422, SRS\_BSW\_- 00417, SRS\_BSW\_00323, SRS\_BSW\_00004, SRS\_BSW\_00409, SRS\_BSW\_00385, SRS\_BSW\_00386, SRS\_BSW\_00452, SRS\_BSW\_- 00458, SRS\_BSW\_00466, SRS\_BSW\_00488, SRS\_BSW\_00489, SRS\_BSW\_00490, SRS\_BSW\_00491, SRS\_BSW\_00492, SRS\_BSW\_- 00493, SRS\_BSW\_00469, SRS\_BSW\_00470, SRS\_BSW\_00471,

**[CP\_SWS\_Msf\_NA\_00999]** *Status:* DRAFT

<span id="page-22-0"></span>**B Change history of AUTOSAR traceable items**

links in the document.

none

none

**TOSAR Release R24-11**

**Number Heading**

<span id="page-22-2"></span>**B.1.1 Added Specification Items in R24-11**

<span id="page-22-3"></span>**B.1.2 Changed Specification Items in R24-11**

<span id="page-22-4"></span>**B.1.3 Deleted Specification Items in R24-11**

<span id="page-22-5"></span>**B.1.4 Added Constraints in R24-11**

**Number Heading**

[\[CP\\_SWS\\_Msf\\_CONSTR\\_00001\]](#page-13-4) Array size restrictions

[\[CP\\_SWS\\_Msf\\_00003\]](#page-13-5) Definition of API function Msf\_MemCopy

[\[CP\\_SWS\\_Msf\\_00007\]](#page-15-2) Definition of API function Msf\_MemMove

[\[CP\\_SWS\\_Msf\\_00005\]](#page-14-2) Definition of API function Msf\_MemCopyAligned\_u32

[\[CP\\_SWS\\_Msf\\_00009\]](#page-16-4) Definition of API function Msf\_MemSet\_<TypeMn> [\[CP\\_SWS\\_Msf\\_00011\]](#page-18-2) Definition of API function Msf\_GetVersionInfo [\[CP\\_SWS\\_Msf\\_00012\]](#page-12-2) Definition of imported datatypes of module Msf

[\[CP\\_SWS\\_Msf\\_00013\]](#page-17-4) Definition of mandatory interfaces required by module Msf [\[CP\\_SWS\\_Msf\\_00014\]](#page-17-5) Definition of optional interfaces requested by module Msf

**Table B.1: Added Specification Items in R24-11**

**Table B.2: Added Constraints in R24-11**

23 of 24 Document ID 1085: AUTOSAR\_CP\_SWS\_MSFLibrary

Please note that the lists in this chapter also include traceable items that have been removed from the specification in a later version. These items do not appear as hyper-

<span id="page-22-1"></span>**B.1 Traceable item history of this document according to AU-**

<span id="page-23-0"></span>**B.1.5 Changed Constraints in R24-11**

<span id="page-23-1"></span>**B.1.6 Deleted Constraints in R24-11**

24 of 24 Document ID 1085: AUTOSAR\_CP\_SWS\_MSFLibrary

none

none