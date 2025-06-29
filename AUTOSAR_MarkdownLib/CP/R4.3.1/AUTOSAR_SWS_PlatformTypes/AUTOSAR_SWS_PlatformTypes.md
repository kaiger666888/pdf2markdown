1 of 37 Document ID 048: AUTOSAR\_SWS\_PlatformTypes - AUTOSAR confidential -

**Document Change History**

**Document Title** Specification of Platform Types

Editorial changes.

Editorial changes.

Editorial changes

Support for 64 bit MCU's added.

appropriate binary interchange

 removed SWS\_Platform\_00063 as the influence of Post-build time

configuration parameters on header

Float types shall follow the

format of IEEE 754-2008.

files is already specified in

Types uint64 and sint64 added

Removed chapter(s) on change

Clarified use of operators for

Implemented new traceability

SWS\_BswGeneral

Editorial changes

Editorial changes

documentation

Editorial changes

mechanism

boolean variables

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

Administration

Administration

2017-12-08 4.3.1 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 048

**Document Status** Final

**Part of Standard Release** 4.3.1

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2014-03-31 4.1.3 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

Detailed published parameter

 Changed "Module Short Name" (MSN) to "Module Abbreviation" (MAB) for the use of API service

Clarified support for variable register

Chapter 8.2: "AUTOSAR supports

 Chapter 12.10: changed the basic type for \*\_least types (optimized types) from 'int' to 'long' for SHx

 Removal the explicit cast to boolean in the precompile definition (#define)

("#define TRUE ((boolean) 1)" has

for macros TRUE and FALSE

become "#define TRUE 1") Document meta information

Small layout adaptations made

 Legal disclaimer revised Release Notes added "Advice for users" revised "Revision Information" added

Second release

 Boolean type has been defined as an eight bit long unsigned integer

implementation only 2 complement

prefixes such as "CanIf"

 Restored PLATFORM012 Clarified endian support

width architectures Legal disclaimer revised

Legal disclaimer revised

for compiler and target

arithmetic"

processors

extended

names (module names) in chapter 10. The previous definition was ambiguous across several releases

2 of 37 Document ID 048: AUTOSAR\_SWS\_PlatformTypes - AUTOSAR confidential -

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

Administration

Administration

Administration

Administration

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

2006-05-16 2.0 AUTOSAR

3 of 37 Document ID 048: AUTOSAR\_SWS\_PlatformTypes - AUTOSAR confidential -

**Document Change History**

Initial Release

**Date Release Changed by Change Description**

Administration

2005-05-31 1.0 AUTOSAR

4 of 37 Document ID 048: AUTOSAR\_SWS\_PlatformTypes - AUTOSAR confidential -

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

7 of 37 Document ID 048: AUTOSAR\_SWS\_PlatformTypes - AUTOSAR confidential -

<span id="page-6-0"></span>**1 Introduction and functional overview**

become platform and compiler independent.

software module from platform A to B.

This document specifies the AUTOSAR platform types header file. It contains all platform dependent types and symbols. Those types must be abstracted in order to

It is required that all platform types files are unique within the AUTOSAR community to guarantee unique types per platform and to avoid type changes when moving a

8 of 37 Document ID 048: AUTOSAR\_SWS\_PlatformTypes - AUTOSAR confidential -

<span id="page-7-0"></span>**2 Acronyms and abbreviations**

*Acronym: Description:*

*Abbreviation: Description:*

int Integer

Rollover mechanism

AUTOSAR glossary. These must appear in a local glossary.

It is incremented by 1

The result is 0

SDU Service Data Unit (payload)

Acronyms and abbreviations that have a local scope are not contained in the

The following example sequence is called 'rollover': An unsigned char has the value of 255

9 of 37 Document ID 048: AUTOSAR\_SWS\_PlatformTypes - AUTOSAR confidential -

<span id="page-8-0"></span>**3 Related documentation**

[3] List of Basic Software Modules

[5] ARM ADS compiler manual

[7] TASKING for ST10 V8.5:

[6] Greenhills MULTI for V850 V4.0.5:

Utilities User's Manual, V5.16

[9] TASKING for TriCore TC1796 V2.1R1:

Smart Linker, 2.4.2004

Motorola HC12 Assembler, 2.6.2004 Motorola HC12 Compiler, 2.6.2004

AUTOSAR\_SWS\_BSWGeneral.pdf

**3.2 Related standards and norms**

<span id="page-8-3"></span><span id="page-8-2"></span>[11] General Specification of Basic Software Modules

[12] ISO/IEC 9899:1990 Programming Language – C

[8] Wind River (Diab Data) for PowerPC Version 5.2.1:

[1] General Requirements on Basic Software Modules,

AUTOSAR\_TPS\_BSWModuleDescriptionTemplate.pdf

[4] Cosmic C Cross Compiler User's Guide for Motorola MC68HC12, V4.5

Building Applications for Embedded V800, V4.0, 30.1.2004

C166/ST10 v8.5 C Cross-Compiler User's Manual, V5.16 C166/ST10 v8.5 C Cross-Assembler, Linker/Locator,

Wind River Compiler for Power PC - Getting Started, Edition 2, 8.5.2004 Wind River Compiler for Power PC - User's Guide, Edition 2, 11.5.2004

TriCore v2.0 C Cross-Compiler, Assembler, Linker User's Guide, V1.2

[10] Metrowerks CodeWarrior 4.0 for Freescale HC9S12X/XGATE (V5.0.25):

AUTOSAR\_SRS\_BSWGeneral.pdf

[2] Basic Software Module Description Template,

AUTOSAR\_TR\_BSWModuleList.pdf

<span id="page-8-1"></span>**3.1 Input documents** 

10 of 37 Document ID 048: AUTOSAR\_SWS\_PlatformTypes - AUTOSAR confidential -

AUTOSAR provides a General Specification on Basic Software modules [\[11\]](#page-8-3) (SWS

Thus, the specification SWS BSW General shall be considered as additional and

<span id="page-9-0"></span>**3.3 Related specification**

required specification for Platform Types.

BSW General), which is also valid for Platform Types.

11 of 37 Document ID 048: AUTOSAR\_SWS\_PlatformTypes - AUTOSAR confidential -

<span id="page-10-0"></span>**4 Constraints and assumptions**

**4.2 Applicability to car domains**

**4.3 Applicability to safety related environments**

The AUTOSAR boolean type may be used if the correct usage (see

[SWS\\_Platform\\_00027\)](#page-17-2) is proven by a formal code review or a static analysis by a

The optimized AUTOSAR integer data types (\*\_least) may be used if the correct usage (see chapter [7.4\)](#page-17-0) is proven by a formal code review or a static analysis by a

<span id="page-10-1"></span>**4.1 Limitations**

<span id="page-10-2"></span>No limitations.

<span id="page-10-3"></span>No restrictions.

validated static analysis tool.

validated static analysis tool.

12 of 37 Document ID 048: AUTOSAR\_SWS\_PlatformTypes - AUTOSAR confidential -

<span id="page-11-0"></span>**5 Dependencies to other modules**

Two header file structures are applicable. One is depending on communication

related basic software modules and the second is depending on non-communication

<span id="page-11-1"></span>None.

<span id="page-11-3"></span>None

**5.1 File structure** 

<span id="page-11-2"></span>**5.1.1 Code file structure**

**5.1.2 Header file structure** 

related basic software modules.

13 of 37 Document ID 048: AUTOSAR\_SWS\_PlatformTypes - AUTOSAR confidential -

**5.1.2.1 Communication related basic software modules**

Platform\_Types.h

**5.1.2.2 Non-communication related basic software modules**

Platform\_Types.h

Com, PduR, Can…).

Mcu, WdgM ...)

SWS document.

includes

Communication related basic software modules

ComStack\_Types.h

Std\_Types.h

**Figure 1: Include File Structure for communication related basic software modules**

The existence and purpose of <mab>\_Types.h is specified in the module specific

Non-communication related basic software modules

Std\_Types.h

**Figure 2: Include File Structure for non-communication related basic software modules**

abbreviation) is a non-communication related basic software module (e.g.

<mab>\_Types.h shall include Std\_Types.h where <mab> (module

include

includes

 If existing, <mab>\_Types.h shall include ComStack\_Types.h where <mab> (module abbreviation) is a communication related basic software module (e.g.

include

includes

Compiler.h

Compiler.h

includes

includes

SWS\_Platform\_00013, SWS\_Platform\_00014, SWS\_Platform\_00015, SWS\_Platform\_00016, SWS\_Platform\_00017, SWS\_Platform\_00018, SWS\_Platform\_00020, SWS\_Platform\_00021, SWS\_Platform\_00022, SWS\_Platform\_00023, SWS\_Platform\_00024, SWS\_Platform\_00025

SWS\_Platform\_00026, SWS\_Platform\_00027,

SWS\_Platform\_00034

14 of 37 Document ID 048: AUTOSAR\_SWS\_PlatformTypes - AUTOSAR confidential -

<span id="page-13-0"></span>**6 Requirements traceability**

C data types

a boolean type

SRS\_BSW\_00378 AUTOSAR shall provide

SRS\_BSW\_00304 All AUTOSAR Basic

**Requirement Description Satisfied by**

Software Modules shall use the following data types instead of native

15 of 37 Document ID 048: AUTOSAR\_SWS\_PlatformTypes - AUTOSAR confidential -

<span id="page-14-0"></span>**7 Functional specification**

be indicated by defining CPU\_TYPE. ⌋ ( )

<span id="page-14-3"></span>CPU\_TYPE\_32 or CPU\_TYPE\_64. ⌋ ( )

<span id="page-14-2"></span>extension invalidates the AUTOSAR conformity. ⌋ ( )

**[SWS\_Platform\_00002]** ⌈It is not allowed to add any extension to this file. Any

**[SWS\_Platform\_00045]** ⌈According to the register width of the CPU used,

shall be indicated in the platform types header file using the symbol

be assigned to MSB\_FIRST in the platform types header file. ⌋ ( )

be assigned to LSB\_FIRST in the platform types header file. ⌋ ( )

level shall be indicated in the platform types header file using the symbol

**[SWS\_Platform\_00044]** ⌈For each platform the register width of the CPU used shall

CPU\_TYPE shall be assigned to one of the symbols CPU\_TYPE\_8, CPU\_TYPE\_16,

The pattern for bit, byte and word ordering in native types, such as integers, is called

**[SWS\_Platform\_00043]** ⌈For each platform the appropriate bit order on register level

**[SWS\_Platform\_00046]** ⌈For each platform the appropriate byte order on memory

**[SWS\_Platform\_00048]** ⌈In case of big endian bit ordering CPU\_BIT\_ORDER shall

**[SWS\_Platform\_00049]** ⌈In case of little endian bit ordering CPU\_BIT\_ORDER shall

<span id="page-14-1"></span>**7.1 General issues**

**7.2 CPU Type**

**7.3 Endianess**

CPU\_BIT\_ORDER. ⌋ ( )

<span id="page-14-4"></span>CPU\_BYTE\_ORDER. ⌋ ( )

**7.3.1 Bit Ordering (Register)**

endianess.

16 of 37 Document ID 048: AUTOSAR\_SWS\_PlatformTypes - AUTOSAR confidential -

The *naming* convention Bit0, Bit1, etc. and the bit's *significance* within a byte, word, etc. are different topics and shall not be mixed. The counting scheme of bits in

Motorola µC-architecture's (Big Endian Bit Order) starts with Bit0 indicating the Most Significant Bit, whereas all other µC using Little Endian Bit Order assign Bit0 to be

The MSB in an accumulator is always stored as the left-most bit regardless of the CPU type. Hence, big and little endianess bit orders imply different bit-naming

**[SWS\_Platform\_00050]** ⌈In case of big endian byte ordering CPU\_BYTE\_ORDER shall be assigned to HIGH\_BYTE\_FIRST in the platform types header file. ⌋ ( )

**[SWS\_Platform\_00051]** ⌈In case of little endian byte ordering CPU\_BYTE\_ORDER shall be assigned to LOW\_BYTE\_FIRST in the platform types header file. ⌋ ( )

The Most Significant Byte within a 16 bit wide data is named Byte1. The Least Significant Byte within a 16 bit wide data is named Byte0.

Illustrations:

**Important Note:**

conventions.

the Least Significant Bit!

<span id="page-15-0"></span>**7.3.2 Byte Ordering (Memory)**

Naming convention for illustration:

17 of 37 Document ID 048: AUTOSAR\_SWS\_PlatformTypes - AUTOSAR confidential -

n Byte0 Least Significant Byte (LOW\_BYTE\_FIRST)

The naming convention Byte0 and Byte1 is not unique and may be different in the

n Byte1 Most Significant Byte (HIGH\_BYTE\_FIRST)

**Big Endian**(HIGH\_BYTE\_FIRST)

Address Data Order

Address Data Order

**Important Note:**

n+1 Byte1 Most Significant Byte

manufacturer's reference documentation for a particular µC.

**Little Endian**(LOW\_BYTE\_FIRST)

n+1 Byte0 Least Significant Byte

18 of 37 Document ID 048: AUTOSAR\_SWS\_PlatformTypes - AUTOSAR confidential -

<span id="page-17-0"></span>**7.4 Optimized integer data types**

in SWS\_BSWGeneral

uint8\_least)

<span id="page-17-1"></span>**7.5 Boolean data type**

boolean var = TRUE;

boolean var = FALSE;

if (var == TRUE) … if (var == FALSE) … if (var != TRUE) … if (var != FALSE) …

⌋ (SRS\_BSW\_00378)

if (var) … if (!var) …

var = TRUE; var = FALSE;

…

…

Examples of usage:

For details refer to the Chapter 7.1.19.2.1 "AUTOSAR Integer Data Types"

<span id="page-17-2"></span>**[SWS\_Platform\_00027]** ⌈The standard AUTOSAR type boolean shall be

supported by the platform (in general 8 bits). ⌋ (SRS\_BSW\_00378)

>>, ~, &) must be used. The only allowed form of assignment is

var = (a < b) /\* same for ">", "<=", ">=" \*/

var = (c && d) /\* same for "!", "||" \*/

var = (e != f) /\* same for "==" \*/

The only allowed forms of comparison are

implemented as an unsigned integer with a bit length that is the shortest one natively

**[SWS\_Platform\_00034]** ⌈The standard AUTOSAR type boolean shall only be used in conjunction with the standard symbols TRUE and FALSE. For value assignments of variables of type boolean no arithmetic or logical operators (+, ++, -, --, \*, /, %, <<,

 Loop counters (e.g. maximum loop count = 124 use uint8\_least) Switch case arguments (e.g. maximum number of states = 17 use

19 of 37 Document ID 048: AUTOSAR\_SWS\_PlatformTypes - AUTOSAR confidential -

**[SWS\_Platform\_00061]** ⌈Concerning the signed integer types, AUTOSAR supports for compiler and target implementation only 2 complement arithmetic. This directly

Description This standard AUTOSAR type shall only be used together with the definitions TRUE

FALSE 0 --

TRUE 1 --

**[SWS\_Platform\_00060]** ⌈The boolean type shall always be mapped to a platform specific type where pointers can be applied to in order to enable a passing of

There are specific BIT types of some HW platforms which are very efficient but where

<span id="page-18-0"></span>**8 API specification**

<span id="page-18-1"></span>**8.1 Imported types**

**8.2 Type definitions**

**[SWS\_Platform\_00026]** ⌈

and FALSE.

See [SWS\\_Platform\\_00027](#page-17-2) for implementation and usage.

Name boolean

Kind Type

from uint

Variation --

⌋ (SRS\_BSW\_00378)

parameters via API.

no pointers can point to. ⌋ ( )

Derived

Range

<span id="page-18-3"></span>impacts the chosen ranges for these types. ⌋ ( )

<span id="page-18-2"></span>Not applicable.

**8.2.1 boolean**

20 of 37 Document ID 048: AUTOSAR\_SWS\_PlatformTypes - AUTOSAR confidential -

0x00000000..0xFFFFFFFF

<span id="page-19-0"></span>**8.2.2 uint8**

**[SWS\_Platform\_00013]** ⌈ Name uint8

Kind Type

Derived from uint

Variation -- ⌋ (SRS\_BSW\_00304)

**[SWS\_Platform\_00014]** ⌈ Name uint16

Kind Type

Derived from uint

Variation -- ⌋ (SRS\_BSW\_00304)

**[SWS\_Platform\_00015]** ⌈ Name uint32

Kind Type

Derived from uint

Variation -- ⌋ (SRS\_BSW\_00304)

<span id="page-19-2"></span>**8.2.4 uint32**

<span id="page-19-1"></span>**8.2.3 uint16**

Description This standard AUTOSAR type shall be of 8 bit unsigned.

Description This standard AUTOSAR type shall be of 16 bit unsigned.

Description This standard AUTOSAR type shall be 32 bit unsigned.

Range 32 bit 0..4294967295

Range 16 bit 0..65535

0x00..0xFF

0x0000..0xFFFF

Range 8 bit 0..255

0x80..0x7F

0x8000..0x7FFF

21 of 37 Document ID 048: AUTOSAR\_SWS\_PlatformTypes - AUTOSAR confidential -

<span id="page-20-0"></span>**8.2.5 uint64**

**[SWS\_Platform\_00066]** ⌈ Name uint64

Kind Type

Derived from uint

Variation --

**[SWS\_Platform\_00016]** ⌈ Name sint8

Kind Type

Derived from sint

Variation -- ⌋ (SRS\_BSW\_00304)

**[SWS\_Platform\_00017]** ⌈ Name sint16

Kind Type

Derived from sint

Variation -- ⌋ (SRS\_BSW\_00304)

<span id="page-20-2"></span>**8.2.7 sint16**

⌋ ()

<span id="page-20-1"></span>**8.2.6 sint8**

Description This standard AUTOSAR type shall be 64 bit unsigned.

Description This standard AUTOSAR type shall be of 8 bit signed.

Description This standard AUTOSAR type shall be of 16 bit signed.

Range 15 bit + 1 bit sign -32768..+32767

Range 7 bit + 1 bit sign -128..+127

0x0000000000000000..0xFFFFFFFFFFFFFFFF

Range 64 bit 0..18446744073709551615

0x80000000..0x7FFFFFFF

-- -9223372036854775808..9223372036854775807 0x8000000000000000..0x7FFFFFFFFFFFFFFF

22 of 37 Document ID 048: AUTOSAR\_SWS\_PlatformTypes - AUTOSAR confidential -

<span id="page-21-0"></span>**8.2.8 sint32**

**[SWS\_Platform\_00018]** ⌈ Name sint32

Kind Type

Derived from sint

Variation -- ⌋ (SRS\_BSW\_00304)

**[SWS\_Platform\_00067]** ⌈ *Name:* sint64 *Type:* sint

*Range:* 63 bit + 1 bit sign

<span id="page-21-1"></span>**8.2.9 sint64**

**8.2.10 uint8\_least**

**[SWS\_Platform\_00020]** ⌈ *Name:* uint8\_least

*Type:* uint

⌋ (SRS\_BSW\_00304)

<span id="page-21-2"></span>⌋ ()

Description This standard AUTOSAR type shall be 32 bit signed.

*Description:* This standard AUTOSAR type shall be 64 bit signed.

*Range:* At least 8 bit -- At least 0..255

See chapter [7.4](#page-17-0) for implementation and usage.

*Description:* This optimized AUTOSAR type shall be at least 8 bit unsigned.

Range 31 bit + 1 bit sign -2147483648..+2147483647

23 of 37 Document ID 048: AUTOSAR\_SWS\_PlatformTypes - AUTOSAR confidential -

<span id="page-22-0"></span>**8.2.11 uint16\_least**

**[SWS\_Platform\_00021]** ⌈

*Type:* uint

⌋ (SRS\_BSW\_00304)

**8.2.12 uint32\_least**

**[SWS\_Platform\_00022]** ⌈

*Type:* uint

⌋ (SRS\_BSW\_00304)

**8.2.13 sint8\_least**

**[SWS\_Platform\_00023]** ⌈ *Name:* sint8\_least

*Type:* sint

⌋ (SRS\_BSW\_00304)

**8.2.14 sint16\_least**

**[SWS\_Platform\_00024]** ⌈

*Type:* sint

⌋ (SRS\_BSW\_00304)

*Name:* sint16\_least

*Range:* At least 15 bit

*Range:* At least 7 bit

*Name:* uint32\_least

*Name:* uint16\_least

*Range:* At least 16 bit -- At least 0..65535

*Range:* At least 32 bit -- At least 0..4294967295

<span id="page-22-1"></span>See chapter [7.4](#page-17-0) for implementation and usage.

<span id="page-22-2"></span>See chapter [7.4](#page-17-0) for implementation and usage.

+ 1 bit sign

<span id="page-22-3"></span>See chapter [7.4](#page-17-0) for implementation and usage.

+ 1 bit sign

*Description:* This optimized AUTOSAR type shall be at least 16 bit unsigned.

*Description:* This optimized AUTOSAR type shall be at least 32 bit unsigned.

*Description:* This optimized AUTOSAR type shall be at least 8 bit signed.

*Description:* This optimized AUTOSAR type shall be at least 16 bit signed.

0x0000..0xFFFF

0x00000000..0xFFFFFFFF

-- At least -128..+127 0x80..0x7F

-- At least -32768..+32767 0x8000..0x7FFF

-- At least -2147483648..+2147483647 0x80000000..0x7FFFFFFF

This standard AUTOSAR type shall follow the 32-bit binary interchange format according to IEEE 754-2008 with encoding parameters specified in chapter 3.6, table

1.7976931348623157e+308..+1.7976931348623157e+308

24 of 37 Document ID 048: AUTOSAR\_SWS\_PlatformTypes - AUTOSAR confidential -

*Description:* This standard AUTOSAR type shall follow the 64-bit binary interchange format

according to IEEE 754-2008 with encoding parameters specified in chapter 3.6,

<span id="page-23-0"></span>**8.2.15 sint32\_least**

**[SWS\_Platform\_00025]** ⌈

*Type:* sint

⌋ (SRS\_BSW\_00304)

**[SWS\_Platform\_00041]** ⌈

**8.2.16 float32**

Name float32

Kind Type

from float

Derived

Description

Variation --

<span id="page-23-2"></span>**8.2.17 float64**

**[SWS\_Platform\_00042]** ⌈ *Name:* float64 *Type:* double

*Range:* 64 bit -- -

⌋ ()

⌋ ()

*Name:* sint32\_least

*Range:* At least 31 bit

+ 1 bit sign

<span id="page-23-1"></span>See chapter [7.4](#page-17-0) for implementation and usage.

3.5, column "binary32".

Range 32 bit -3.4028235e+38..+3.4028235e+38

table 3.5, column "binary64".

*Description:* This optimized AUTOSAR type shall be at least 32 bit signed.

25 of 37 Document ID 048: AUTOSAR\_SWS\_PlatformTypes - AUTOSAR confidential -

<span id="page-24-0"></span>**8.3 Symbol definitions**

**[SWS\_Platform\_00064]** ⌈ *Name:* CPU\_TYPE *Type:* Enumeration

<span id="page-24-2"></span>**8.3.2 CPU\_BIT\_ORDER**

**[SWS\_Platform\_00038]** ⌈

**8.3.3 CPU\_BYTE\_ORDER**

*Name:* CPU\_BYTE\_ORDER *Type:* Enumeration

**[SWS\_Platform\_00039]** ⌈

*Name:* CPU\_BIT\_ORDER *Type:* Enumeration

*Range:* CPU\_TYPE\_8 -- Indicating a 8 bit processor

CPU\_TYPE\_16 -- Indicating a 16 bit processor CPU\_TYPE\_32 -- Indicating a 32 bit processor CPU\_TYPE\_64 -- Indicating a 64 bit processor

*Description:* This symbol shall be defined as #define having one of the values CPU\_TYPE\_8,

*Range:* MSB\_FIRST -- The most significant bit is the first bit of the bit sequence.

*Description:* This symbol shall be defined as #define having one of the values MSB\_FIRST or

*Range:* HIGH\_BYTE\_FIRST -- Within uint16, the high byte is located before the low byte.

HIGH\_BYTE\_FIRST or LOW\_BYTE\_FIRST according to the platform.

*Description:* This symbol shall be defined as #define having one of the values

LSB\_FIRST according to the platform.

CPU\_TYPE\_16, CPU\_TYPE\_32 or CPU\_TYPE\_64 according to the platform.

LSB\_FIRST -- The least significant bit is the first bit of the bit sequence.

LOW\_BYTE\_FIRST -- Within uint16, the low byte is located before the high byte.

<span id="page-24-1"></span>**8.3.1 CPU\_TYPE**

⌋ ()

<span id="page-24-3"></span>⌋ ()

⌋ ()

26 of 37 Document ID 048: AUTOSAR\_SWS\_PlatformTypes - AUTOSAR confidential -

<span id="page-25-0"></span>**8.3.4 TRUE, FALSE**

⌋ ()

**[SWS\_Platform\_00056]** ⌈ *Name:* TRUE\_FALSE *Type:* Enumeration

*Range:* FALSE 0x00 --

**[SWS\_Platform\_00054]** ⌈In case of in-built compiler support of the symbols,

**[SWS\_Platform\_00055]** ⌈These symbols shall only be used in conjunction with the

*Description:* The symbols TRUE and FALSE shall be defined as follows:

#ifndef TRUE #define TRUE 1

#ifndef FALSE #define FALSE 0

boolean type defined in Platform\_Types.h. ⌋ ( )

redefinitions shall be avoided using a conditional check. ⌋ ( )

#endif

#endif

TRUE 0x01 --

27 of 37 Document ID 048: AUTOSAR\_SWS\_PlatformTypes - AUTOSAR confidential -

<span id="page-26-0"></span>**8.4 Function definitions**

**8.5 Call-back notifications**

**8.6 Scheduled functions**

**8.7 Expected Interfaces**

<span id="page-26-1"></span>Not applicable.

<span id="page-26-2"></span>Not applicable.

<span id="page-26-3"></span>Not applicable.

Not applicable.

28 of 37 Document ID 048: AUTOSAR\_SWS\_PlatformTypes - AUTOSAR confidential -

<span id="page-27-0"></span>**9 Sequence diagrams**

Not applicable.

29 of 37 Document ID 048: AUTOSAR\_SWS\_PlatformTypes - AUTOSAR confidential -

<span id="page-28-0"></span>**10 Configuration specification**

For details refer to the chapter 10.3 "Published Information" in *SWS\_BSWGeneral*

<span id="page-28-1"></span>**10.1Published parameters**

30 of 37 Document ID 048: AUTOSAR\_SWS\_PlatformTypes - AUTOSAR confidential -

<span id="page-29-0"></span>**11 Annex**

C types:

Symbols:

Types:

<span id="page-29-1"></span>**11.1Type definitions – general**

#define CPU\_TYPE\_8 8 #define CPU\_TYPE\_16 16 #define CPU\_TYPE\_32 32 #define CPU\_TYPE\_64 64

#define MSB\_FIRST 0 #define LSB\_FIRST 1

#define HIGH\_BYTE\_FIRST 0 #define LOW\_BYTE\_FIRST 1

<span id="page-29-2"></span>**11.2Type definitions – S12X**

#define CPU\_TYPE CPU\_TYPE\_16 #define CPU\_BIT\_ORDER LSB\_FIRST

typedef unsigned char boolean;

typedef signed char sint8\_least; typedef unsigned char uint8\_least; typedef signed short sint16\_least; typedef unsigned short uint16\_least; typedef signed long sint32\_least; typedef unsigned long uint32\_least;

typedef float float32; typedef double float64;

typedef signed char sint8; typedef unsigned char uint8; typedef signed short sint16; typedef unsigned short uint16; typedef signed long sint32; typedef signed long long sint64; typedef unsigned long uint32; typedef unsigned long long uint64;

#define CPU\_BYTE\_ORDER HIGH\_BYTE\_FIRST

The platform type files for all platforms could contain the following symbols:

The platform types for Freescale S12X could have the following mapping to the ANSI

31 of 37 Document ID 048: AUTOSAR\_SWS\_PlatformTypes - AUTOSAR confidential -

The platform types for STMicroelectronics ST30 could have the following mapping to

The platform types for ST Microelectronics ST10 could have the following mapping to

<span id="page-30-0"></span>**11.3Type definitions – ST10**

#define CPU\_TYPE CPU\_TYPE\_16 #define CPU\_BIT\_ORDER LSB\_FIRST

typedef unsigned char boolean;

typedef unsigned short uint8\_least; typedef unsigned short uint16\_least; typedef unsigned long uint32\_least; typedef signed short sint8\_least; typedef signed short sint16\_least; typedef signed long sint32\_least;

<span id="page-30-1"></span>typedef float float32; typedef double float64;

#define CPU\_TYPE CPU\_TYPE\_32 #define CPU\_BIT\_ORDER LSB\_FIRST

typedef unsigned char boolean;

typedef signed char sint8; typedef unsigned char uint8; typedef signed short sint16; typedef unsigned short uint16; typedef signed long sint32;

#define CPU\_BYTE\_ORDER LOW\_BYTE\_FIRST

**11.4Type definitions – ST30**

the ANSI C types:

Symbols:

Types:

typedef signed char sint8; typedef unsigned char uint8; typedef signed short sint16; typedef unsigned short uint16; typedef signed long sint32; typedef signed long long sint64; typedef unsigned long uint32; typedef unsigned long long uint64;

#define CPU\_BYTE\_ORDER LOW\_BYTE\_FIRST

the ANSI C types:

Symbols:

Types:

32 of 37 Document ID 048: AUTOSAR\_SWS\_PlatformTypes - AUTOSAR confidential -

The platform types for NEC V850 could have the following mapping to the ANSI C

typedef signed long long sint64; typedef unsigned long uint32; typedef unsigned long long uint64;

typedef unsigned long uint8\_least; typedef unsigned long uint16\_least; typedef unsigned long uint32\_least; typedef signed long sint8\_least; typedef signed long sint16\_least; typedef signed long sint32\_least;

<span id="page-31-0"></span>typedef float float32; typedef double float64;

#define CPU\_TYPE CPU\_TYPE\_32 #define CPU\_BIT\_ORDER LSB\_FIRST

typedef unsigned char boolean;

typedef unsigned long uint8\_least; typedef unsigned long uint16\_least; typedef unsigned long uint32\_least; typedef signed long sint8\_least; typedef signed long sint16\_least; typedef signed long sint32\_least;

typedef float float32; typedef double float64;

typedef signed char sint8; typedef unsigned char uint8; typedef signed short sint16; typedef unsigned short uint16; typedef signed long sint32; typedef signed long long sint64; typedef unsigned long uint32; typedef unsigned long long uint64;

#define CPU\_BYTE\_ORDER LOW\_BYTE\_FIRST

**11.5Type definitions – V850**

types:

Symbols:

Types:

33 of 37 Document ID 048: AUTOSAR\_SWS\_PlatformTypes - AUTOSAR confidential -

The platform types for Infineon TC1796/TC1766 could have the following mapping to

<span id="page-32-0"></span>**11.6Type definitions – MPC5554**

#define CPU\_TYPE CPU\_TYPE\_32 #define CPU\_BIT\_ORDER MSB\_FIRST

typedef unsigned char boolean;

typedef unsigned long uint8\_least; typedef unsigned long uint16\_least; typedef unsigned long uint32\_least; typedef signed long sint8\_least; typedef signed long sint16\_least; typedef signed long sint32\_least;

<span id="page-32-1"></span>typedef float float32; typedef double float64;

**11.7Type definitions – TC1796/TC1766**

#define CPU\_TYPE CPU\_TYPE\_32 #define CPU\_BIT\_ORDER LSB\_FIRST

typedef unsigned char boolean;

typedef signed char sint8; typedef unsigned char uint8; typedef signed short sint16; typedef unsigned short uint16; typedef signed long sint32;

#define CPU\_BYTE\_ORDER LOW\_BYTE\_FIRST

the ANSI C types:

Symbols:

Types:

typedef signed char sint8; typedef unsigned char uint8; typedef signed short sint16; typedef unsigned short uint16; typedef signed long sint32; typedef signed long long sint64; typedef unsigned long uint32; typedef unsigned long long uint64;

#define CPU\_BYTE\_ORDER HIGH\_BYTE\_FIRST

ANSI C types:

Symbols:

Types:

The platform types for Freescale MPC5554 could have the following mapping to the

34 of 37 Document ID 048: AUTOSAR\_SWS\_PlatformTypes - AUTOSAR confidential -

The platform types for Fujitsu MB91F could have the following mapping to the ANSI

typedef signed long long sint64; typedef unsigned long uint32; typedef unsigned long long uint64;

typedef unsigned long uint8\_least; typedef unsigned long uint16\_least; typedef unsigned long uint32\_least; typedef signed long sint8\_least; typedef signed long sint16\_least; typedef signed long sint32\_least;

<span id="page-33-0"></span>typedef float float32; typedef double float64;

#define CPU\_TYPE CPU\_TYPE\_32 #define CPU\_BIT\_ORDER LSB\_FIRST

typedef unsigned char boolean;

typedef unsigned long uint8\_least; typedef unsigned long uint16\_least; typedef unsigned long uint32\_least; typedef signed long sint8\_least; typedef signed long sint16\_least; typedef signed long sint32\_least;

typedef float float32; typedef double float64;

typedef signed char sint8; typedef unsigned char uint8; typedef signed short sint16; typedef unsigned short uint16; typedef signed long sint32; typedef signed long long sint64; typedef unsigned long uint32; typedef unsigned long long uint64;

#define CPU\_BYTE\_ORDER HIGH\_BYTE\_FIRST

**11.8Type definitions – MB91F**

C types:

Symbols:

Types:

35 of 37 Document ID 048: AUTOSAR\_SWS\_PlatformTypes - AUTOSAR confidential -

The platform types for Renesas SHx could have the following mapping to the ANSI C

<span id="page-34-0"></span>**11.9Type definitions – M16C/M32C**

#define CPU\_TYPE CPU\_TYPE\_16 #define CPU\_BIT\_ORDER LSB\_FIRST

typedef unsigned char boolean;

typedef unsigned short uint8\_least; typedef unsigned short uint16\_least; typedef unsigned long uint32\_least; typedef signed short sint8\_least; typedef signed short sint16\_least; typedef signed long sint32\_least;

<span id="page-34-1"></span>typedef float float32; typedef double float64;

#define CPU\_TYPE CPU\_TYPE\_32 #define CPU\_BIT\_ORDER LSB\_FIRST

typedef unsigned char boolean;

typedef signed char sint8; typedef unsigned char uint8; typedef signed short sint16; typedef unsigned short uint16; typedef signed int sint32;

#define CPU\_BYTE\_ORDER HIGH\_BYTE\_FIRST

**11.10Type definitions – SHx**

typedef signed char sint8; typedef unsigned char uint8; typedef signed short sint16; typedef unsigned short uint16; typedef signed long sint32; typedef signed long long sint64; typedef unsigned long uint32; typedef unsigned long long uint64;

#define CPU\_BYTE\_ORDER LOW\_BYTE\_FIRST

to the ANSI C types:

Symbols:

Types:

types:

Symbols:

Types:

The platform types for Renesas M16C and M32C could have the following mapping

36 of 37 Document ID 048: AUTOSAR\_SWS\_PlatformTypes - AUTOSAR confidential -

typedef signed long long sint64; typedef unsigned int uint32; typedef unsigned long long uint64;

typedef unsigned long uint8\_least; typedef unsigned long uint16\_least; typedef unsigned long uint32\_least; typedef signed long sint8\_least; typedef signed long sint16\_least; typedef signed long sint32\_least;

<span id="page-35-0"></span>typedef float float32; typedef double float64;

**11.11Type definitions - ARM Cortex A53**

#define CPU\_TYPE CPU\_TYPE\_64 #define CPU\_BIT\_ORDER LSB\_FIRST

typedef unsigned char boolean;

typedef unsigned char uint8; typedef unsigned short uint16; typedef unsigned int uint32; typedef unsigned long long uint64;

typedef signed char sint8; typedef signed short sint16; typedef signed int sint32; typedef signed long long sint64;

typedef unsigned int uint8\_least; typedef unsigned int uint16\_least; typedef unsigned int uint32\_least; typedef signed int sint8\_least; typedef signed int sint16\_least; typedef signed int sint32\_least;

typedef float float32; typedef double float64;

#define CPU\_BYTE\_ORDER LOW\_BYTE\_FIRST

mapping to the ANSI C types:

Symbols:

Types:

The platform types for ARM Cortex A53 in Little Endian could have the following

37 of 37 Document ID 048: AUTOSAR\_SWS\_PlatformTypes - AUTOSAR confidential -

<span id="page-36-0"></span>**12 Not applicable requirements**

SRS\_BSW\_00341, SRS\_BSW\_00334⌋ ( )

**[SWS\_Platform\_00063]** ⌈These requirements are not applicable to this specification. ⌋ (SRS\_BSW\_00344, SRS\_BSW\_00404, SRS\_BSW\_00405, SRS\_BSW\_00345, SRS\_BSW\_00159, SRS\_BSW\_00167, SRS\_BSW\_00171, SRS\_BSW\_00170, SRS\_BSW\_00419, SRS\_BSW\_00381, SRS\_BSW\_00412, SRS\_BSW\_00383, SRS\_BSW\_00384, SRS\_BSW\_00387, SRS\_BSW\_00388, SRS\_BSW\_00389, SRS\_BSW\_00390, SRS\_BSW\_00391, SRS\_BSW\_00392, SRS\_BSW\_00393, SRS\_BSW\_00394, SRS\_BSW\_00395, SRS\_BSW\_00396, SRS\_BSW\_00397, SRS\_BSW\_00398, SRS\_BSW\_00399, SRS\_BSW\_00400, SRS\_BSW\_00375, SRS\_BSW\_00101, SRS\_BSW\_00416, SRS\_BSW\_00406, SRS\_BSW\_00168, SRS\_BSW\_00407, SRS\_BSW\_00423, SRS\_BSW\_00429, SRS\_BSW\_00432, SRS\_BSW\_00336, SRS\_BSW\_00337, SRS\_BSW\_00338, SRS\_BSW\_00369, SRS\_BSW\_00339, SRS\_BSW\_00422, SRS\_BSW\_00420, SRS\_BSW\_00417, SRS\_BSW\_00323, SRS\_BSW\_00409, SRS\_BSW\_00385, SRS\_BSW\_00386, SRS\_BSW\_00161, SRS\_BSW\_00162, SRS\_BSW\_00005, SRS\_BSW\_00415, SRS\_BSW\_00164, SRS\_BSW\_00325, SRS\_BSW\_00326, SRS\_BSW\_00342, SRS\_BSW\_00343, SRS\_BSW\_00160, SRS\_BSW\_00007, SRS\_BSW\_00300, SRS\_BSW\_00413, SRS\_BSW\_00347, SRS\_BSW\_00305, SRS\_BSW\_00307, SRS\_BSW\_00310, SRS\_BSW\_00373, SRS\_BSW\_00327, SRS\_BSW\_00335, SRS\_BSW\_00350, SRS\_BSW\_00408, SRS\_BSW\_00410, SRS\_BSW\_00411, SRS\_BSW\_00346, SRS\_BSW\_00158, SRS\_BSW\_00314, SRS\_BSW\_00370, SRS\_BSW\_00348, SRS\_BSW\_00361, SRS\_BSW\_00301, SRS\_BSW\_00302, SRS\_BSW\_00328, SRS\_BSW\_00312, SRS\_BSW\_00357, SRS\_BSW\_00377, SRS\_BSW\_00355, SRS\_BSW\_00306, SRS\_BSW\_00308, SRS\_BSW\_00309, SRS\_BSW\_00371, SRS\_BSW\_00358, SRS\_BSW\_00414, SRS\_BSW\_00376, SRS\_BSW\_00359, SRS\_BSW\_00360, SRS\_BSW\_00329, SRS\_BSW\_00330, SRS\_BSW\_00331, SRS\_BSW\_00009, SRS\_BSW\_00401, SRS\_BSW\_00172, SRS\_BSW\_00010, SRS\_BSW\_00333, SRS\_BSW\_00374, SRS\_BSW\_00379, SRS\_BSW\_00321,