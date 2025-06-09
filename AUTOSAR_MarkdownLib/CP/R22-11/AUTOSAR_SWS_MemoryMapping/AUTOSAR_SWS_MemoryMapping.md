• Correction of inconsistent MAKW

• POWER\_ON\_INIT behaviour does

ComputerRuntimeInitialization • Deprecate compiler abstraction • Description regarding alignment is

• Clarify caseness of VendorApiInfix

too strict for some targets

• Clarify usage of core scope • Update of referenced pictures • Changed Document Status from

• No content changes

• Clarify NO-INIT policy

Final to published

1 of 108 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

patterns and examples • Resolve incompatibility to

• Add 64bit alignment support • Deprecate compiler abstraction

[constr\_4103]

not match

**Document Title** Specification of Memory Mapping

**Document Change History**

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R22-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 128

• Support splitting of modules in allocatable memory parts

• Additional minor corrections /

• Support dedicated allocation of

• Remove obsolete specification

• Clean up requirement tracing

• Support partitioning of BSW for

• Remove obsolete memory sections

• Clarifications about the handling of

• Clarify usage of <X> in recovery and

• Clarify usage of default section

• Support core scope specific memory

Documentation

• Editorial changes

pointer variables

• Amend examples • Editorial changes

• editorial changes

safety systems

• editorial changes

saved data zone • editorial changes

in Recommendation A

SIZE and ALIGNMENT

content

allocation

• Amend explanatory text

• Clarify handling of configuration data

clarifications / editorial changes; For details please refer to the Change

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2014-03-31 4.1.3

2013-10-31 4.1.2

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2 of 108 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

• Consistent naming pattern for memory allocation keywords • pre-define M1 values for the option attribute of MemorySection and

• added configuration for Compiler

• recommended memory allocation

• Refine definition the <PREFIX> part in memory allocation keywords

• ECU Configuration Parameters for

initialisation policy CLEARED added

**–** Define MemorySectionType and SectionInitializationPolicy for the standardised Memory Allocation

**–** Define that <NAME> used for Memory Allocation Keywords is the MemorySection shortName

• Application hint for usage of INLINE

• Handling structs, arrays and unions

and LOCAL\_INLINE added

• Define generation of MemMap

• Refinement of <SIZE> suffix of Memory Allocation Keywords to

• Clarify link MetaModel attribute

• New standardised Memory Allocation Keywords for new

<ALIGNMENT> suffix,

Keywords

• support BSW module specific

• Consistent naming pattern for memory allocation keywords is

MemMap header files

keywords are reworked

SwAddrMethod

Abstraction

introduced

MemMap defined

header files

values,

redefined

3 of 108 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2009-12-18 4.0.1 AUTOSAR

Administration

Administration

Administration

• Typo errors are corrected throughout

• Memory Mapping section has been extended for application SWC • Common Published information has

• In MEMMAP004,all size postfixes for memory segment names were listed, the keyword 'BOOLEAN was added, taking into account the particular cases where boolean data need to be mapped in a particular segment.

SWS\_MemMap\_00021,tables are defining the mapping segments

associated to #pragmas instructions, adding some new segments to take into account some implementation

the document

been updated

Administration Legal disclaimer revised

cases

Administration Initial Release

4 of 108 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

extended

• Legal disclaimer revised

• In MEMMAP004 and

• Document meta information

• Small layout adaptations made

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2006-11-28 2.1 AUTOSAR

2006-05-16 2.0 AUTOSAR

Administration

Administration

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

5 of 108 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-7-0) 8

[2 Acronyms and Abbreviations](#page-8-0) 9

[3 Related documentation](#page-9-0) 10

[4 Constraints and assumptions](#page-11-0) 12

[5 Dependencies to other modules](#page-12-0) 13

[6 Requirements traceability](#page-14-0) 15

[7 Functional specification](#page-23-0) 24

[8 API specification](#page-60-0) 61

[9 Sequence diagrams](#page-61-0) 62

[10 Configuration specification](#page-62-0) 63

6 of 108 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

[10.1 How to read this chapter](#page-62-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 63 [10.2 Containers and configuration parameters](#page-62-2) . . . . . . . . . . . . . . . . . 63 [10.2.1 MemMap](#page-62-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 63

[7.1 General issues](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.2 Mapping of variables and code](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . 25 [7.2.1 Requirements on implementations using memory mapping](#page-24-1)

[header files for BSW Modules and Software Components](#page-24-1) . . 25

[7.2.1.1 Splitting of modules in allocatable memory parts](#page-30-0) . . 31 [7.2.1.2 config constants versus non-config constants](#page-30-1) . . . . 31 [7.2.1.3 Data Sections](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . 32 [7.2.1.4 Code Sections](#page-35-0) . . . . . . . . . . . . . . . . . . . . . 36 [7.2.2 Requirements on memory mapping header files](#page-40-0) . . . . . . . 41 [7.3 Examples](#page-44-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 45 [7.3.1 Code Section](#page-44-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 45 [7.3.2 Fast Variable Section](#page-47-0) . . . . . . . . . . . . . . . . . . . . . . 48 [7.3.3 Code Section in ICC2 cluster](#page-53-0) . . . . . . . . . . . . . . . . . . 54 [7.3.4 Callout sections](#page-55-0) . . . . . . . . . . . . . . . . . . . . . . . . . 56 [7.3.5 Allocatable Memory Parts](#page-57-0) . . . . . . . . . . . . . . . . . . . . 58

[4.1 Limitations](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.2 Applicability to car domains](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . 12

[5.1 File structure](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [5.1.1 Code file structure](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . . 13 [5.1.2 Header file structure](#page-12-3) . . . . . . . . . . . . . . . . . . . . . . . 13

[3.1 Input documents](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [3.2 Related standards and norms](#page-10-0) . . . . . . . . . . . . . . . . . . . . . . . 11 [3.3 Related specification](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11

**Contents**

[10.2.2 MemMapAddressingModeSet](#page-63-0) . . . . . . . . . . . . . . . . . 64 [10.2.3 MemMapAddressingMode](#page-67-0) . . . . . . . . . . . . . . . . . . . 68 [10.2.4 MemMapAllocation](#page-68-0) . . . . . . . . . . . . . . . . . . . . . . . 69 [10.2.5 MemMapGenericMapping](#page-70-0) . . . . . . . . . . . . . . . . . . . . 71 [10.2.6 MemMapSectionSpecificMapping](#page-72-0) . . . . . . . . . . . . . . . 73 [10.2.7 MemMapMappingSelector](#page-73-0) . . . . . . . . . . . . . . . . . . . 74 [10.3 Published Information](#page-73-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 74

[11 Analysis](#page-74-0) 75

[A Appendix](#page-78-0) 79

7 of 108 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

[A.1 Referenced Meta Classes](#page-78-1) . . . . . . . . . . . . . . . . . . . . . . . . . 79 [A.2 Not applicable requirements](#page-106-0) . . . . . . . . . . . . . . . . . . . . . . . . 107

[11.1 Memory allocation of variables](#page-74-1) . . . . . . . . . . . . . . . . . . . . . . 75 [11.2 Memory allocation of constant variables](#page-75-0) . . . . . . . . . . . . . . . . . 76 [11.3 Memory allocation of code](#page-77-0) . . . . . . . . . . . . . . . . . . . . . . . . . 78

<span id="page-7-0"></span>**1 Introduction and functional overview**

wise to specific memory sections. Selection of important use cases:

alignment. So an according mean is provided where required.

**Avoidance of waste of RAM**

**Usage of specific RAM properties**

**Usage of specific ROM properties**

**Support of Memory Protection and Partitioning**

the compiler.

has slower access.

has to be specified.

This document specifies mechanisms for the mapping of code and data to specific memory sections via memory mapping files. For many ECUs and microcontroller platforms it is of utmost necessity to be able to map code, variables and constants module

Besides symbols with defined alignment (e.g. code) further symbols of different alignment (e.g. 8, 16 and 64 bit) and size have to be allocated. If unsorted, the linker will leave gaps in the memory in between those symbols. This is because the microcontroller platform requires a specific alignment of those symbols and the linkers usually do not offer an optimization of variable allocation. This wastage of memory can be circumvented if the symbol are mapped to specific memory sections depending on their

Some variables (e.g. the RAM mirrors of the NVRAM Manager) must not be initialized after a non cold-power-on resets. It shall be possible to map them to a RAM section that is not initialized at any reset except cold-power-on-reset. For some variables (e.g. variables that are accessed via bit masks) it improves both performance and code size if these are located within a RAM section that allows bit manipulation instructions of

In large ECUs with external flash memory there is the requirement to map modules with functions that are called very often to the internal flash memory that allows for fast access and thus higher performance. Modules with functions that are called rarely or that have lower performance requirements are mapped to external flash memory that

**Usage of the same source code of a module for boot loader and application** If a module shall be used both in different contexts (e.g. boot loader and application), it is necessary to allow the mapping of symbols to different memory sections. A mechanism for mapping of code and data to memory sections that is supported by all compilers listed in chapter 3.1 is the usage of pragmas. As #pragmas are very compiler specific, a mechanism that makes use of those #pragmas in a standardized way

The usage of hardware memory protection requires an assignment of symbols to partitions. Therefore an additional separation of symbols into different memory (partition) areas is needed. Such shall be realized by identifying the BSW module or SWC MSN

8 of 108 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

or additional feature prefixes as well as related software addressing methods.

<span id="page-8-0"></span>**2 Acronyms and Abbreviations**

ISR Interrupt Service Routine

**Abbreviation / Acronym: Description:** BSW Basic Software

NVRAM Non-Volatile RAM

The glossary below includes acronyms and abbreviations relevant to the Memory Map-

**Table 2.1: Abbreviations and Acronyms**

9 of 108 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

ping specification that are not included in the [\[1,](#page-9-2) AUTOSAR glossary].

<span id="page-9-0"></span>**3 Related documentation**

<span id="page-9-1"></span>**3.1 Input documents**

AUTOSAR\_TR\_Glossary

AUTOSAR\_SWS\_BSWGeneral

AUTOSAR\_SRS\_BSWGeneral

<span id="page-9-5"></span>[4] Software Component Template

<span id="page-9-7"></span>[6] Methodology for Classic Platform AUTOSAR\_TR\_Methodology

<span id="page-9-8"></span>[7] Specification of RTE Software AUTOSAR\_SWS\_RTE

[9] ARM ADS compiler manual

<span id="page-9-12"></span>[11] TASKING for ST10 V8.5

<span id="page-9-13"></span>[12] TASKING for ST10 V8.5

V5.16

<span id="page-9-11"></span>[10] GreenHills MULTI for V850 V4.0.5

<span id="page-9-3"></span>[2] General Specification of Basic Software Modules

<span id="page-9-4"></span>[3] General Requirements on Basic Software Modules

AUTOSAR\_TPS\_SoftwareComponentTemplate

AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

<span id="page-9-10"></span><span id="page-9-9"></span>[8] Cosmic C Cross Compiler User's Guide for Motorola MC68HC12, V4.5

C166/ST10 v8.5 C Cross-Assembler, Linker/Locator, Utilities User's Manual,

10 of 108 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

Building Applications for Embedded V800, V4.0, 30.1.2004

C166/ST10 v8.5 C Cross-Compiler User's Manual, V5.16

<span id="page-9-6"></span>[5] Basic Software Module Description Template

**References**

<span id="page-9-2"></span>[1] Glossary

<span id="page-10-0"></span>**3.2 Related standards and norms**

General], which is also valid for SWS Memory Mapping.

AUTOSAR provides a General Specification on Basic Software modules [\[2,](#page-9-3) SWS BSW

11 of 108 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

<span id="page-10-1"></span>**3.3 Related specification**

Not applicable.

<span id="page-11-0"></span>**4 Constraints and assumptions**

need to reflect this limitation to be able to map to it accordingly.

The user interface of the memory allocation mechanisms is assumed to be supported by any ANSI-C compiler. Instead the implementation of the abstraction inside the memory mapping header files is hardware, compiler and compiler version specific and results in specific #pragmas. So the mode sets made available to the mechanism

A dedicated pack-control of structures is not supported. Hence global set-up passed via compiler / linker parameters has to be used. A dedicated alignment control of code, variables and constants is not supported. Hence affected objects shall be assigned to different sections or a global setting passed via compiler / linker

Originally during specification of abstraction and validation of concept the compilers listed in chapter 3.1 have been considered. The mechanism is limited to those and other compilers supporting the user interface and according #pragma abstraction.

12 of 108 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

<span id="page-11-1"></span>**4.1 Limitations**

parameters has to be used.

No restrictions.

<span id="page-11-2"></span>**4.2 Applicability to car domains**

<span id="page-12-0"></span>**5 Dependencies to other modules**

<span id="page-12-1"></span>**5.1 File structure**

Not applicable.

ter.

For instance:

MemMap.h

<span id="page-12-2"></span>**5.1.1 Code file structure**

<span id="page-12-3"></span>**5.1.2 Header file structure**

[\[SWS\\_MemMap\\_00001\]](#page-23-2).c*[\(SRS\\_BSW\\_00384,](#page-18-0) [SRS\\_BSW\\_00351\)](#page-17-0)*

*[00465,](#page-21-0) [SRS\\_BSW\\_00415,](#page-19-0) [SRS\\_BSW\\_00351,](#page-17-0) [SRS\\_BSW\\_00464\)](#page-21-1)*

<span id="page-12-5"></span>**[SWS\_MemMap\_00020]** dThe SWS Memory Mapping is applicable for each AUTOSAR basic software module and software component. Therefore the implementation of memory mapping files shall fulfill the implementation and configuration specific needs of each software module in a specific build scenario. See also [\[SWS\\_MemMap\\_00038\]](#page-24-2), [\[SWS\\_MemMap\\_00003\]](#page-38-0), [\[SWS\\_MemMap\\_00018\]](#page-39-0) and

<span id="page-12-4"></span>**[SWS\_MemMap\_00028]** dThe Memory Mapping shall provide a BSW memory mapping header file if any of the BSW Module Descriptions is describing a [Depen](#page-83-0)[dencyOnArtifact](#page-83-0) as [requiredArtifact](#page-88-0).[DependencyOnArtifact](#page-83-0).[category](#page-87-0) = MEMMAP In this case the file name of the BSW memory mapping header file name is defined by the attribute value [requiredArtifact](#page-88-0).[DependencyOnArtifact](#page-83-0).[ar](#page-83-1)[tifactDescriptor](#page-83-1).[shortLabel](#page-85-0) in the BSW Module Description.c*[\(SRS\\_BSW\\_-](#page-21-0)*

Please note that [\[SWS\\_MemMap\\_00028\]](#page-12-4) does support that either several BSW Module Descriptions contributing to the same file (e.g MemMap.h for legacy code) or that the same BSW Module Description specifies a set of memory mapping header files with differnt names for example in case of a BSW Module Description of an ICC2 clus-

**<REQUIRED-ARTIFACTS>**

**</REQUIRED-ARTIFACTS>**

Results in the generation of the requested Memory Allocation Key Words in the file

13 of 108 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

**<DEPENDENCY-ON-ARTIFACT>**

**<ARTIFACT-DESCRIPTOR>**

**</ARTIFACT-DESCRIPTOR> </DEPENDENCY-ON-ARTIFACT>**

**<SHORT-NAME>**MemMap**</SHORT-NAME> <CATEGORY>**MEMMAP**</CATEGORY>**

**<CATEGORY>**SWHDR**</CATEGORY>**

**<SHORT-LABEL>**MemMap.h**</SHORT-LABEL>**

<span id="page-13-0"></span>**[SWS\_MemMap\_00032]** dFor each basic software module description which is part of the input configuration a basic software module specific memory mapping header file {Mip}\_MemMap.h shall be provided by the Memory Mapping if the BSW Module Descriptions is NOT describing a [DependencyOnArtifact](#page-83-0) as [requiredArtifact](#page-88-0)[.](#page-83-0) [DependencyOnArtifact](#page-83-0).[category](#page-87-0) = MEMMAP. Hereby {Mip} is composed accord-

• <Msn> is the [shortName](#page-92-0) (case sensitive) of the [BswModuleDescription](#page-80-0)

The sub part in squared brackets [\_<vi>\_<ai>] is omitted if no vendorApiInfix is defined for the Basic Software Module which indicates that it does not use multiple instantiation.c*[\(SRS\\_BSW\\_00465,](#page-21-0) [SRS\\_BSW\\_00415,](#page-19-0) [SRS\\_BSW\\_00351,](#page-17-0) [SRS\\_BSW\\_-](#page-21-1)*

«includes»

**Figure 5.1: Basic Software Module specific memory mapping header file**

The approach of basic software module specific memory mapping header files implements the pattern of a user specific file split as specified in [\[SRS\\_BSW\\_00415\]](#page-19-0). The concrete name pattern defined in [\[SWS\\_MemMap\\_00032\]](#page-13-0) is deviating from the naming scheme of [\[SRS\\_BSW\\_00415\]](#page-19-0) since the module and user relationship is interpreted

<span id="page-13-1"></span>**[SWS\_MemMap\_00029]** dFor each software component type which is part of the input configuration a software component type specific memory mapping header file {componentTypeName}\_MemMap.h shall be provided by the Memory Mapping.c*[\(SRS\\_-](#page-21-0)*

«header» SWC

**Figure 5.2: Software Component type specific memory mapping header file**

14 of 108 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

«includes»

*[BSW\\_00465,](#page-21-0) [SRS\\_BSW\\_00415,](#page-19-0) [SRS\\_BSW\\_00351,](#page-17-0) [SRS\\_BSW\\_00464\)](#page-21-1)*

ing <Msn>[\_<vi>\_<ai>] for basic software modules where

• <ai> is the [vendorApiInfix](#page-80-1) of the BSW module

• <vi> is the [vendorId](#page-89-0) of the BSW module

*[00464\)](#page-21-1)*

Please note:

«header» {Mip}\_MemMap.h

from the opposite way around.

{componentTypeName}\_MemMap.h

AUTOSAR CP R22-11

BSW module

<span id="page-14-0"></span>**6 Requirements traceability**

The following tables references the requirements specified in [\[3\]](#page-9-4) and links to the fulfillment of these. Please note that if column 'Satisfied by' is empty for a specific require-

ment this means that this requirement is not fulfilled by this document.

and identification information

(MCAL) may not have hard coded

<span id="page-14-2"></span>**[RS\_Arti\_00028]** The locating process shall allow grouping of

<span id="page-14-15"></span>**[SRS\_BSW\_00003]** All software modules shall provide version

imported include files

horizontal interfaces

<span id="page-14-6"></span>**[SRS\_BSW\_00004]** All Basic SW Modules shall perform a

<span id="page-14-9"></span>**[SRS\_BSW\_00005]** Modules of the µC Abstraction Layer

<span id="page-14-1"></span>**[SRS\_BSW\_00006]** The source code of software modules

dependent.

2012 Standard.

<span id="page-14-13"></span>**[SRS\_BSW\_00009]** All Basic SW Modules shall be documented

<span id="page-14-14"></span>**[SRS\_BSW\_00010]** The memory consumption of all Basic SW

<span id="page-14-5"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall be able to

<span id="page-14-3"></span>**[SRS\_BSW\_00159]** All modules of the AUTOSAR Basic

configuration

<span id="page-14-7"></span>**[SRS\_BSW\_00161]** The AUTOSAR Basic Software shall

<span id="page-14-8"></span>**[SRS\_BSW\_00162]** The AUTOSAR Basic Software shall

<span id="page-14-10"></span>**[SRS\_BSW\_00164]** The Implementation of interrupt service

<span id="page-14-4"></span>**[SRS\_BSW\_00167]** All AUTOSAR Basic Software Modules

<span id="page-14-11"></span>**[SRS\_BSW\_00160]** Configuration files of AUTOSAR Basic SW

higher software layers

<span id="page-14-12"></span>**[SRS\_BSW\_00007]** All Basic SW Modules written in C

**Requirement Description Satisfied by**

"traceables" into separate memory regions.

pre-processor check of the versions of all

above the µC Abstraction Layer (MCAL) shall not be processor and compiler

language shall conform to the MISRA C

Modules shall be documented for a defined configuration for all supported platforms.

module shall be readable for human beings

provide a microcontroller abstraction layer which provides a standardized interface to

provide a hardware abstraction layer

shall provide configuration rules and constraints to enable plausibility checks

15 of 108 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

routines shall be done by the Operating System, complex drivers or modules

according to a common standard.

initialize variables and hardware in a separate initialization function

Software shall support a tool based

AUTOSAR CP R22-11

[\[SWS\\_MemMap\\_00038\]](#page-24-2)

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

[\[SWS\\_MemMap\\_00003\]](#page-38-0) [\[SWS\\_MemMap\\_00005\]](#page-40-1) [\[SWS\\_MemMap\\_00006\]](#page-42-0) [\[SWS\\_MemMap\\_00010\]](#page-23-3) [\[SWS\\_MemMap\\_00036\]](#page-23-4)

**Requirement Description Satisfied by**

function defined in a common API in the

provide information about their dependency from faults, signal qualities, driver demands

component that is not required in the ECU shall be configurable at pre-compile-time

the Basic Software Modules shall be compatible with the strategy used in the

be identified by an unambiguous name

shall only export information needed by

shall use only AUTOSAR data types instead of native C data types

be compiler and platform independent

shall only import the necessary information

<span id="page-15-14"></span>**[SRS\_BSW\_00305]** Data types naming convention [\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

<span id="page-15-5"></span>**[SRS\_BSW\_00307]** Global variables naming convention [\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

<span id="page-15-10"></span><span id="page-15-6"></span>**[SRS\_BSW\_00310]** API naming convention [\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1) **[SRS\_BSW\_00312]** Shared code shall be reentrant [\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

not define global data in their header files,

shall indicate all global data with read-only purposes by explicitly assigning the const

the interrupt frame definition from the

shall provide version numbers in the header

16 of 108 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

Software Modules shall be enumerated

<span id="page-15-3"></span>**[SRS\_BSW\_00168]** SW components shall be tested by a

Basis-SW

<span id="page-15-1"></span>**[SRS\_BSW\_00171]** Optional functionality of a Basic-SW

system

<span id="page-15-13"></span>**[SRS\_BSW\_00172]** The scheduling strategy that is built inside

<span id="page-15-4"></span>**[SRS\_BSW\_00300]** All AUTOSAR Basic Software Modules shall

<span id="page-15-8"></span>**[SRS\_BSW\_00301]** All AUTOSAR Basic Software Modules

<span id="page-15-9"></span>**[SRS\_BSW\_00302]** All AUTOSAR Basic Software Modules

other modules

<span id="page-15-0"></span>**[SRS\_BSW\_00306]** AUTOSAR Basic Software Modules shall

<span id="page-15-11"></span>**[SRS\_BSW\_00308]** AUTOSAR Basic Software Modules shall

but in the C file

<span id="page-15-7"></span>**[SRS\_BSW\_00314]** All internal driver modules shall separate

service routine

<span id="page-15-17"></span>**[SRS\_BSW\_00321]** The version numbers of AUTOSAR Basic

according specific rules

<span id="page-15-16"></span>**[SRS\_BSW\_00318]** Each AUTOSAR Basic Software Module file

<span id="page-15-12"></span>**[SRS\_BSW\_00309]** All AUTOSAR Basic Software Modules

keyword

file

<span id="page-15-15"></span>**[SRS\_BSW\_00304]** All AUTOSAR Basic Software Modules

<span id="page-15-2"></span>**[SRS\_BSW\_00170]** The AUTOSAR SW Components shall

AUTOSAR CP R22-11

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

[\[SWS\\_MemMap\\_00003\]](#page-38-0) [\[SWS\\_MemMap\\_00005\]](#page-40-1) [\[SWS\\_MemMap\\_00006\]](#page-42-0) [\[SWS\\_MemMap\\_00010\]](#page-23-3) [\[SWS\\_MemMap\\_00015\]](#page-41-0) [\[SWS\\_MemMap\\_00016\]](#page-41-1) [\[SWS\\_MemMap\\_00018\]](#page-39-0) [\[SWS\\_MemMap\\_00023\]](#page-39-1) [\[SWS\\_MemMap\\_00036\]](#page-23-4)

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

**Requirement Description Satisfied by**

shall avoid the duplication of code

context shall be kept short

check passed API parameters for validity

and functions that are running in interrupt

functions where source code is used and

specified if it is called from interrupt context

<span id="page-16-12"></span><span id="page-16-3"></span>**[SRS\_BSW\_00335]** Status values naming convention [\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1) **[SRS\_BSW\_00336]** Basic SW module shall be able to shutdown [\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1) **[SRS\_BSW\_00337]** Classification of development errors [\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

separate error and status information

XML file that contains the meta data

ECU out of modules provided as source code and modules provided as object code,

configuration of Basic SW modules shall be

provide at least a basic set of module files

constants shall be placed and organized in

allow the enabling/disabling of detection and reporting of development errors.

17 of 108 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

preferably in physical time unit

of BSW drivers shall be in place

a standard type header file

<span id="page-16-11"></span>**[SRS\_BSW\_00327]** Error values naming convention [\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

<span id="page-16-6"></span>**[SRS\_BSW\_00323]** All AUTOSAR Basic Software Modules shall

<span id="page-16-7"></span>**[SRS\_BSW\_00325]** The runtime of interrupt service routines

<span id="page-16-0"></span>**[SRS\_BSW\_00328]** All AUTOSAR Basic Software Modules

<span id="page-16-16"></span>**[SRS\_BSW\_00330]** It shall be allowed to use macros instead of

runtime is critical

<span id="page-16-20"></span>**[SRS\_BSW\_00334]** All Basic Software Modules shall provide an

<span id="page-16-17"></span>**[SRS\_BSW\_00331]** All Basic Software Modules shall strictly

<span id="page-16-18"></span>**[SRS\_BSW\_00333]** For each callback function it shall be

<span id="page-16-5"></span><span id="page-16-4"></span>**[SRS\_BSW\_00339]** Reporting of production relevant error status

even mixed

<span id="page-16-9"></span>**[SRS\_BSW\_00343]** The unit of time for specification and

<span id="page-16-2"></span>**[SRS\_BSW\_00344]** BSW Modules shall support link-time configuration

<span id="page-16-1"></span>**[SRS\_BSW\_00345]** BSW Modules shall support pre-compile configuration

<span id="page-16-14"></span>**[SRS\_BSW\_00346]** All AUTOSAR Basic Software Modules shall

<span id="page-16-10"></span>**[SRS\_BSW\_00347]** A Naming seperation of different instances

<span id="page-16-13"></span>**[SRS\_BSW\_00350]** All AUTOSAR Basic Software Modules shall

<span id="page-16-15"></span>**[SRS\_BSW\_00348]** All AUTOSAR standard types and

<span id="page-16-19"></span>**[SRS\_BSW\_00341]** Module documentation shall contains all needed informations

<span id="page-16-8"></span>**[SRS\_BSW\_00342]** It shall be possible to create an AUTOSAR

or not

AUTOSAR CP R22-11

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

[\[SWS\\_MemMap\\_00001\]](#page-23-2) [\[SWS\\_MemMap\\_00005\]](#page-40-1)

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

[\[SWS\\_MemMap\\_00003\]](#page-38-0)

**Requirement Description Satisfied by**

<span id="page-17-0"></span>**[SRS\_BSW\_00351]** Encapsulation of compiler specific methods to map objects

<span id="page-17-4"></span>**[SRS\_BSW\_00353]** All integer type definitions of target and

<span id="page-17-7"></span>**[SRS\_BSW\_00359]** All AUTOSAR Basic Software Modules

<span id="page-17-8"></span>**[SRS\_BSW\_00360]** AUTOSAR Basic Software Modules

parameters

<span id="page-17-2"></span>**[SRS\_BSW\_00369]** All AUTOSAR Basic Software Modules

<span id="page-17-3"></span>**[SRS\_BSW\_00373]** The main processing function of each

<span id="page-17-1"></span>**[SRS\_BSW\_00375]** Basic Software Modules shall report wake-up reasons

codes via the API

<span id="page-17-9"></span>**[SRS\_BSW\_00374]** All Basic Software Modules shall provide a

Modules shall be void

other than void if possible

<span id="page-17-5"></span>**[SRS\_BSW\_00357]** For success/failure of an API call a

<span id="page-17-6"></span>**[SRS\_BSW\_00358]** The return type of init() functions

compiler specific scope shall be placed and

implemented by AUTOSAR Basic Software

callback functions shall avoid return types

shall not return specific development error

AUTOSAR Basic Software Module shall be named according the defined convention

18 of 108 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

readable module vendor identification

callback functions are allowed to have

organized in a single type header

standard return type shall be defined

AUTOSAR CP R22-11

[\[SWS\\_MemMap\\_00002\]](#page-23-5) [\[SWS\\_MemMap\\_00003\]](#page-38-0) [\[SWS\\_MemMap\\_00005\]](#page-40-1) [\[SWS\\_MemMap\\_00006\]](#page-42-0) [\[SWS\\_MemMap\\_00007\]](#page-42-1) [\[SWS\\_MemMap\\_00010\]](#page-23-3) [\[SWS\\_MemMap\\_00011\]](#page-43-0) [\[SWS\\_MemMap\\_00013\]](#page-43-1) [\[SWS\\_MemMap\\_00015\]](#page-41-0) [\[SWS\\_MemMap\\_00016\]](#page-41-1) [\[SWS\\_MemMap\\_00018\]](#page-39-0) [\[SWS\\_MemMap\\_00020\]](#page-12-5) [\[SWS\\_MemMap\\_00022\]](#page-28-0) [\[SWS\\_MemMap\\_00023\]](#page-39-1) [\[SWS\\_MemMap\\_00026\]](#page-40-2) [\[SWS\\_MemMap\\_00027\]](#page-41-2) [\[SWS\\_MemMap\\_00028\]](#page-12-4) [\[SWS\\_MemMap\\_00029\]](#page-13-1) [\[SWS\\_MemMap\\_00032\]](#page-13-0) [\[SWS\\_MemMap\\_00033\]](#page-40-3) [\[SWS\\_MemMap\\_00034\]](#page-40-4) [\[SWS\\_MemMap\\_00035\]](#page-40-5) [\[SWS\\_MemMap\\_00036\]](#page-23-4) [\[SWS\\_MemMap\\_00037\]](#page-28-1) [\[SWS\\_MemMap\\_00038\]](#page-24-2) [\[SWS\\_MemMap\\_00039\]](#page-28-2) [\[SWS\\_MemMap\\_00040\]](#page-30-2) [\[SWS\\_MemMap\\_00041\]](#page-30-3) [\[SWS\\_MemMap\\_00042\]](#page-29-0)

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

**Requirement Description Satisfied by**

the module XML description file.

<span id="page-18-17"></span>**[SRS\_BSW\_00378]** AUTOSAR shall provide a boolean type [\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

module identifier in the header file and in

memory shall be placed into separate

shall specify at least in the description which other modules they require

and conditions for detecting an error

configuration parameters that are defined

shall specify which other configuration files from other modules they use at least in the

<span id="page-18-14"></span>**[SRS\_BSW\_00385]** List possible error notifications [\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

<span id="page-18-3"></span>**[SRS\_BSW\_00389]** Containers shall have names [\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

<span id="page-18-6"></span><span id="page-18-5"></span>**[SRS\_BSW\_00392]** Parameters shall have a type [\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1) **[SRS\_BSW\_00393]** Parameters shall have a range [\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

shall specify the scope of the configuration

shall list all configuration parameter

classes for changing values and

pre-compile time are fixed before

object code basis in the stage after compiling and before linking

shall specify the supported configuration

multiplicities for each parameter/container

separate segment and shall be loaded after

sets of parameters after code has been

configuration parameters shall be available

19 of 108 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

<span id="page-18-16"></span>**[SRS\_BSW\_00377]** A Basic Software Module can return a

<span id="page-18-20"></span>**[SRS\_BSW\_00379]** All software modules shall provide a

c-files

<span id="page-18-19"></span>**[SRS\_BSW\_00380]** Configuration parameters being stored in

<span id="page-18-1"></span>**[SRS\_BSW\_00383]** The Basic Software Module specifications

<span id="page-18-0"></span>**[SRS\_BSW\_00384]** The Basic Software Module specifications

<span id="page-18-15"></span>**[SRS\_BSW\_00386]** The BSW shall specify the configuration

for the same object

<span id="page-18-4"></span>**[SRS\_BSW\_00390]** Parameter content shall be unique within the module

<span id="page-18-7"></span>**[SRS\_BSW\_00394]** The Basic Software Module specifications

<span id="page-18-8"></span>**[SRS\_BSW\_00395]** The Basic Software Module specifications

dependencies

<span id="page-18-10"></span>**[SRS\_BSW\_00397]** The configuration parameters in

<span id="page-18-9"></span>**[SRS\_BSW\_00396]** The Basic Software Module specifications

compilation starts

<span id="page-18-11"></span>**[SRS\_BSW\_00398]** The link-time configuration is achieved on

<span id="page-18-13"></span>**[SRS\_BSW\_00400]** Parameter shall be selected from multiple

<span id="page-18-18"></span>**[SRS\_BSW\_00401]** Documentation of multiple instances of

loaded and started

<span id="page-18-12"></span>**[SRS\_BSW\_00399]** Parameter-sets shall be located in a

the code

parameters

<span id="page-18-2"></span>**[SRS\_BSW\_00388]** Containers shall be used to group

description

module specific types

AUTOSAR CP R22-11

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

[\[SWS\\_MemMap\\_00020\]](#page-12-5)

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

**Requirement Description Satisfied by**

shall specify for each parameter/container whether it supports different values or multiplicity in different configuration sets

module is initialized shall be initialized with value 0 before any APIs of the BSW

to read out the version information of a dedicated module implementation

configuration parameters shall be named according to a specific naming rule

defined by the Dem module and shall be retrieved by the other BSW modules from

shall apply a naming rule for enabling/ disabling the existence of the API

configuration structure as single parameter

shall report error events only after the Dem

parameter is implemented as const it should be placed into a separate c-file

shall be describable with the means of the

shall not be allowed to enter a wait state

20 of 108 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

for one module shall be separated into a

of BSW modules shall be done

<span id="page-19-18"></span>**[SRS\_BSW\_00402]** Each module shall provide version information

<span id="page-19-1"></span>**[SRS\_BSW\_00403]** The Basic Software Module specifications

<span id="page-19-2"></span>**[SRS\_BSW\_00404]** BSW Modules shall support post-build configuration

<span id="page-19-3"></span>**[SRS\_BSW\_00405]** BSW Modules shall support multiple

configuration sets

<span id="page-19-6"></span>**[SRS\_BSW\_00406]** A static status variable denoting if a BSW

module is called

<span id="page-19-7"></span>**[SRS\_BSW\_00407]** Each BSW module shall provide a function

<span id="page-19-14"></span>**[SRS\_BSW\_00408]** All AUTOSAR Basic Software Modules

<span id="page-19-12"></span>**[SRS\_BSW\_00409]** All production code error ID symbols are

<span id="page-19-15"></span>**[SRS\_BSW\_00410]** Compiler switches shall have defined values

<span id="page-19-16"></span>**[SRS\_BSW\_00411]** All AUTOSAR Basic Software Modules

<span id="page-19-17"></span>**[SRS\_BSW\_00414]** Init functions shall have a pointer to a

<span id="page-19-0"></span>**[SRS\_BSW\_00415]** Interfaces which are provided exclusively

<span id="page-19-5"></span>**[SRS\_BSW\_00416]** The sequence of modules to be initialized shall be configurable

is fully operational.

<span id="page-19-10"></span>**[SRS\_BSW\_00422]** Pre-de-bouncing of error status information is done within the Dem

<span id="page-19-8"></span>**[SRS\_BSW\_00423]** BSW modules with AUTOSAR interfaces

SW-C Template

<span id="page-19-9"></span>**[SRS\_BSW\_00424]** BSW module main processing functions

<span id="page-19-11"></span>**[SRS\_BSW\_00417]** Software which is not part of the SW-C

<span id="page-19-4"></span>**[SRS\_BSW\_00419]** If a pre-compile time configuration

dedicated header file

<span id="page-19-13"></span>**[SRS\_BSW\_00413]** An index-based accessing of the instances

Dem configuration

AUTOSAR CP R22-11

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

[\[SWS\\_MemMap\\_00028\]](#page-12-4) [\[SWS\\_MemMap\\_00029\]](#page-13-1) [\[SWS\\_MemMap\\_00032\]](#page-13-0)

**Requirement Description Satisfied by**

consistency of data which is shared

documented in the BSW module

in a specific order or sequence

between BSW modules

description template

write/transmit data path

<span id="page-20-8"></span>**[SRS\_BSW\_00433]** Main processing functions are only allowed

the BSW Scheduler

shall provide means to model the defined trigger conditions of schedulable objects

processing function(s) has to be executed

processing functions for read/receive and

to be called from task bodies provided by

possibility to define RAM segments which are not to be initialized during startup

BSW module shall follow the signature provided by RTE to invoke servers via

Modules Implementing Autosar Service

Application Software shall return a Std\_

concurrent access to these registers occur

of category DATA\_REFERENCE shall be

components shall be invoked by the Basis

21 of 108 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

<span id="page-20-18"></span><span id="page-20-17"></span>**[SRS\_BSW\_00452]** Classification of runtime errors [\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1) **[SRS\_BSW\_00453]** BSW Modules shall be harmonized [\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

requirements from other modules

<span id="page-20-10"></span>**[SRS\_BSW\_00439]** Enable BSW modules to handle interrupts [\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

<span id="page-20-6"></span>**[SRS\_BSW\_00429]** Access to OS is restricted [\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

<span id="page-20-2"></span>**[SRS\_BSW\_00425]** The BSW module description template

<span id="page-20-3"></span>**[SRS\_BSW\_00426]** BSW Modules shall ensure data

<span id="page-20-4"></span>**[SRS\_BSW\_00427]** ISR functions shall be defined and

<span id="page-20-5"></span>**[SRS\_BSW\_00428]** A BSW module shall state if its main

<span id="page-20-7"></span>**[SRS\_BSW\_00432]** Modules should have separate main

<span id="page-20-0"></span>**[SRS\_BSW\_00437]** Memory mapping shall provide the

<span id="page-20-9"></span>**[SRS\_BSW\_00438]** Configuration data shall be defined in a structure

<span id="page-20-11"></span>**[SRS\_BSW\_00440]** The callback function invocation by the

Rte\_Call API

<span id="page-20-12"></span>**[SRS\_BSW\_00447]** Standardizing Include file structure of BSW

<span id="page-20-1"></span>**[SRS\_BSW\_00441]** Naming convention for type, macro and function

<span id="page-20-13"></span>**[SRS\_BSW\_00448]** Module SWS shall not contain

<span id="page-20-14"></span>**[SRS\_BSW\_00449]** BSW Service APIs used by Autosar

ReturnType

<span id="page-20-15"></span>**[SRS\_BSW\_00450]** A Main function of a un-initialized module

<span id="page-20-16"></span>**[SRS\_BSW\_00451]** Hardware registers shall be protected if

<span id="page-20-19"></span>**[SRS\_BSW\_00454]** An alternative interface without a parameter

available.

SW

<span id="page-20-20"></span>**[SRS\_BSW\_00456]** A Header file shall be defined in order to

<span id="page-20-21"></span>**[SRS\_BSW\_00457]** Callback functions of Application software

shall return immediately

harmonize BSW Modules

AUTOSAR CP R22-11

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

[\[SWS\\_MemMap\\_00022\]](#page-28-0)

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

[\[SWS\\_MemMap\\_00006\]](#page-42-0) [\[SWS\\_MemMap\\_00038\]](#page-24-2)

**Requirement Description Satisfied by**

a service offered by a BSW module in

satisfy all interfaces requested by the

have unique requirement Id / number

sensitive regardless of the filesystem in

errors and extended production errors

production errors - the ability to heal from previously detected production errors

BSW modules shall be specified in C99

<span id="page-21-19"></span>**[SRS\_BSW\_00473]** Classification of transient faults [\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

<span id="page-21-20"></span>**[SRS\_BSW\_00478]** Timing limits of main functions [\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

<span id="page-21-22"></span>**[SRS\_BSW\_00480]** Null pointer errors shall follow a naming rule [\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

so that they only differ by the cases of their

<span id="page-21-8"></span>**[SRS\_BSW\_00459]** It shall be possible to concurrently execute

different partitions

<span id="page-21-10"></span>**[SRS\_BSW\_00461]** Modules called by generic modules shall

generic module

<span id="page-21-11"></span>**[SRS\_BSW\_00462]** All Standardized Autosar Interfaces shall

which they are used

<span id="page-21-0"></span>**[SRS\_BSW\_00465]** It shall not be allowed to name any two files

<span id="page-21-14"></span>**[SRS\_BSW\_00467]** The init / deinit services shall only be called by BswM or EcuM

<span id="page-21-15"></span>**[SRS\_BSW\_00469]** Fault detection and healing of production

<span id="page-21-16"></span>**[SRS\_BSW\_00470]** Execution frequency of production error detection

<span id="page-21-17"></span>**[SRS\_BSW\_00471]** Do not cause dead-locks on detection of

<span id="page-21-18"></span>**[SRS\_BSW\_00472]** Avoid detection of two production errors

<span id="page-21-2"></span>**[SRS\_BSW\_00477]** The functional interfaces of AUTOSAR

<span id="page-21-21"></span>**[SRS\_BSW\_00479]** Interfaces for handling request from external devices

<span id="page-21-6"></span>**[SRS\_BSW\_00483]** BSW Modules shall handle buffer

structure

base type

<span id="page-21-3"></span>**[SRS\_BSW\_00486]** Input parameters of array type shall be

<span id="page-21-23"></span>**[SRS\_BSW\_00481]** Invalid configuration set selection errors

<span id="page-21-24"></span>**[SRS\_BSW\_00482]** Get version information function shall follow a naming rule

alignments internally

<span id="page-21-5"></span>**[SRS\_BSW\_00484]** Input parameters of scalar and enum types

<span id="page-21-4"></span>**[SRS\_BSW\_00485]** Input parameters of structure type shall be

with the same root cause.

shall follow a naming rule

shall be passed as a value.

passed as a reference to a constant

passed as a reference to the constant array

22 of 108 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

<span id="page-21-1"></span>**[SRS\_BSW\_00464]** File names shall be considered case

letters

<span id="page-21-7"></span>**[SRS\_BSW\_00458]** Classification of production errors [\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

<span id="page-21-9"></span>**[SRS\_BSW\_00460]** Reentrancy Levels [\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

<span id="page-21-12"></span>**[SRS\_BSW\_00463]** Naming convention of callout prototypes [\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

<span id="page-21-13"></span>**[SRS\_BSW\_00466]** Classification of extended production errors [\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

AUTOSAR CP R22-11

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

[\[SWS\\_MemMap\\_00028\]](#page-12-4) [\[SWS\\_MemMap\\_00029\]](#page-13-1) [\[SWS\\_MemMap\\_00032\]](#page-13-0)

[\[SWS\\_MemMap\\_00028\]](#page-12-4) [\[SWS\\_MemMap\\_00029\]](#page-13-1) [\[SWS\\_MemMap\\_00032\]](#page-13-0)

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

[\[SWS\\_MemMap\\_00003\]](#page-38-0) [\[SWS\\_MemMap\\_00018\]](#page-39-0) [\[SWS\\_MemMap\\_00023\]](#page-39-1)

**Requirement Description Satisfied by**

Software Modules should allow tracing its

23 of 108 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

<span id="page-22-2"></span>**[SRS\_BSW\_00487]** Errors for module initialization shall follow a naming rule

<span id="page-22-1"></span>**[SRS\_BSW\_00494]** ServiceInterface argument with a pointer datatype

<span id="page-22-0"></span>**[SRS\_BSW\_00495]** If tracing is enabled, all AUTOSAR Basic

entry and exit points.

AUTOSAR CP R22-11

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

[\[SWS\\_MemMap\\_NA\\_00999\]](#page-106-1)

<span id="page-23-0"></span>**7 Functional specification**

file and is typically done via linker control files.

The memory mapping files include the compiler and linker specific keywords for memory allocation into header and source files. These keywords control the assignment of variables and functions to specific sections. Thereby implementations are independent from compiler and microcontroller specific properties. The assignment of the sections to dedicated memory areas / address ranges is not the scope of the memory mapping

<span id="page-23-2"></span>**[SWS\_MemMap\_00001]** dFor each build scenario (e.g. Boot loader, ECU Application)

<span id="page-23-5"></span>**[SWS\_MemMap\_00002]** dThe memory mapping file name shall be {Mip}\_MemMap.h for basic software modules and {componentTypeName}\_MemMap.h for software components where {Mip} is the Module implementation prefix and {component-

Please note that the information of {Mip} is taken from the Basic Software Module Description of the related BSW module as described in [\[SWS\\_MemMap\\_00028\]](#page-12-4) and

<span id="page-23-3"></span>**[SWS\_MemMap\_00010]** dIf a compiler/linker does not require specific commands to implement the functionality of SWS Memory Mapping, the Memory Allocation Keyword defines might be undefined without further effect.c*[\(SRS\\_BSW\\_00006,](#page-14-1) [SRS\\_BSW\\_-](#page-15-0)*

<span id="page-23-4"></span>**[SWS\_MemMap\_00036]** dIf a compiler/linker does not support mandatory functionality for the kind of MemorySection used by the BSW module or software component the Memory Allocation Keyword shall be defined to raise an error.c*[\(SRS\\_BSW\\_00006,](#page-14-1)*

As described in [\[SWS\\_MemMap\\_00029\]](#page-13-1) the number of files depends on the number of [SwComponentType](#page-97-0)s in the input configuration. To determine the number of [Mem](#page-90-0)[orySection](#page-90-0)s the applicable [SwcImplementation](#page-98-0)s have to be known. These are described in an AUTOSAR environment with the [SwcToImplMapping](#page-102-0) in the [Sys](#page-103-0)[temMapping](#page-103-0) and / or via ECU Configuration values RteImplementationRef in a

Knowing the [SwcImplementation](#page-98-0)s provides as well the number of [MemorySec](#page-90-0)[tion](#page-90-0)s which have to be identified for [\[SWS\\_MemMap\\_00027\]](#page-41-2). For more details about

24 of 108 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

the content of a [SwcImplementation](#page-98-0) see document [\[4\]](#page-9-5) and [\[5\]](#page-9-6).

an own set of memory mapping files has to be provided.c*[\(SRS\\_BSW\\_00328\)](#page-16-0)*

TypeName} is the name of the software component type.c*[\(SRS\\_BSW\\_00351\)](#page-17-0)*

<span id="page-23-1"></span>**7.1 General issues**

[\[SWS\\_MemMap\\_00032\]](#page-13-0).

*[00306,](#page-15-0) [SRS\\_BSW\\_00351\)](#page-17-0)*

**Example 7.1**

<sup>3</sup> #endif

*[SRS\\_BSW\\_00306,](#page-15-0) [SRS\\_BSW\\_00351\)](#page-17-0)*

RteSwComponentType container.

<sup>1</sup> #ifdef EEP\_START\_SEC\_VAR\_CLEARED\_16 <sup>2</sup> #undef EEP\_START\_SEC\_VAR\_CLEARED\_16

Further on the total number of used [MemorySection](#page-90-0)s depends as well on the number of used BSW modules. These can be determined by the M1 instance of the [EcucValueCollection](#page-85-1) which refers to the [MemMap](#page-62-4)'s [EcucModuleConfigura](#page-84-0)[tionValues](#page-84-0). This [EcucValueCollection](#page-85-1) refers as well to [EcucModuleCon](#page-84-0)[figurationValues](#page-84-0) of other Bsw Modules which refer again to [BswImplementa](#page-79-0)[tion](#page-79-0)s via [moduleDescription](#page-84-1) references. Knowing the [BswImplementation](#page-79-0)s provides as well the number of [MemorySection](#page-90-0)s which have to be identified for [\[SWS\\_MemMap\\_00026\]](#page-40-2). For more details about the content of a [BswImplementa-](#page-79-0)

In [\[6\]](#page-9-7) further information is provided how Memory Mapping is used in the AUTOSAR

<span id="page-24-1"></span>**7.2.1 Requirements on implementations using memory mapping header files**

[\[SWS\\_MemMap\\_00038\]](#page-24-2) gives a recommendation to the granularity in which the different types of variables and code should be allocated in a C implementation. The referenced subsection [7.2.1.3](#page-31-0) and subsection [7.2.1.4](#page-35-0) defines the recommended names for those memory allocation keywords. Nevertheless a implementation may deviate from

Each AUTOSAR basic software module and software component should support the

25 of 108 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

[tion](#page-79-0) see document [\[5\]](#page-9-6).

<span id="page-24-2"></span>**[SWS\_MemMap\_00038]** d

• Table [7.3:](#page-31-1) Section Type VAR

• Table [7.4:](#page-31-2) Section Type VAR\_FAST

• Table [7.5:](#page-32-0) Section Type VAR\_SLOW

• Table [7.9:](#page-34-0) Section Type CONST

• Table [7.10:](#page-34-1) Section Type CALIB

• Table [7.12:](#page-35-1) Section Type CODE

• Table [7.6:](#page-32-1) Section Type INTERNAL\_VAR

• Table [7.11:](#page-34-2) Section Type CONFIG\_DATA

• Table [7.13:](#page-36-0) Section Type CALLOUT\_CODE

• Table [7.7:](#page-33-0) Section Type VAR\_SAVED\_ZONE

<span id="page-24-0"></span>**7.2 Mapping of variables and code**

**for BSW Modules and Software Components**

this recommendations, e.g. to implement supplementary requirements.

• Table [7.8:](#page-33-1) Section Type CONST\_SAVED\_RECOVERY\_ZONE

configuration of at least the following different memory types as described in

Methodology.

• Table [7.14:](#page-36-1) Section Type CODE\_FAST

• Table [7.15:](#page-37-0) Section Type CODE\_SLOW

BOOLEAN, used for variables and constants of size 1 bit

urable within the module's configuration file.

as described below.

so called pointers.

variables and constants of unknown size

It is allowed to add module specific sections as they are mapped and thus are config-

The shortcut {ALIGNMENT} means the typical variable alignment. In order to avoid memory gaps variables are allocated separately according their size for the kind of memory sections where a high amount of variables is expected, e.g. VAR. Hereby it is the task of the implementer to ensure the proper granularity by defining memory sections with different {ALIGNMENT} postfixes for variables of different element sizes

It is the integrator's job to ensure via appropriate memory mapping configuration (i.e. using the proper alignment #pragmas or omitting them at all to let the compiler decide) that the platform specific alignment requirements of objects of the respective *size* are honored. Thereby the effective alignment can deviate from the {ALIGNMENT} post-fix.

8, used for variables and constants which typically have to be aligned to 8 bit. For instance used for variables and constants of size 8 bit or used for composite data

16, used for variables and constants which typically have to be aligned to 16 bit. For instance used for variables and constants of size 16 bit or used for composite data

32, used for variables and constants which typically have to be aligned to 32 bit. For instance used for variables and constants of size 32 bit or used for composite data

64, used for variables and constants which typically have to be aligned to 64 bit. For instance used for variables and constants of size 64 bit or used for composite data

PTR, used for variables and constants whose value is the address of another variable,

UNSPECIFIED, used for variables, constants, structure, array and unions when *size* (alignment) does not fit the criteria of 8,16, 32, 64 bit or PTR. For instance used for

In case structures and unions, it shall be allowed to use an alignment larger than the bit size of the elements. For instance to facilitate copy instruction a structure may have minimum 2 byte alignment, even if members are byte aligned. In this case, it should be

Note: The (embedded) application binary interface ((E)ABI) of some target architectures (e.g., TriCore) imposes additional alignment requirements on aggregate types type (e.g., structs) depending on the size of the structure. Those additional constraints

26 of 108 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

types: arrays, structs and unions containing elements of maximum 8 bits.

types: arrays, structs and unions containing elements of maximum 16 bits.

types: arrays, structs and unions containing elements of maximum 32 bits.

types: arrays, structs and unions containing elements of maximum 64 bits.

possible to use alignment 16 bit instead of 8 bit for this structure.

do not need to be taken in consideration when selecting the {ALIGNMENT} post-fix of the Memory Allocation Keyword for variables and constants of those aggregate types.

The shortcut {INIT\_POLICY} means the initialization policy of variables. Possible

• INIT, used for initialized variables. This are typically explicitly initialized variables, but it can be also used for not explicitly initialized variables to be able to

• POWER\_ON\_CLEARED, used for variables that are not explicitly initialized (cleared) during normal start-up. Instead these are cleared only after either a power on reset of the microcontroller or a power on reset of a battery backup memory itself

Note: The postfixes NO\_INIT and POWER\_ON\_INIT are still supported but deprecated

Use INIT or CLEARED also for those variables which might be initialized at a later time in the program flow, e.g. by an initialization routine. POWER\_ON\_CLEARED shall be

For optimizing the initialization at start-up, it is possible for any software vendor to apply

• <PREFIX>\_SEC\_VAR\_POWER\_ON\_CLEARED\_RSTSAFE\_QM\_8, used to express

• <PREFIX>\_SEC\_VAR\_POWER\_ON\_CLEARED\_NVRAM\_QM\_8, used to express

• <PREFIX>\_SEC\_VAR\_POWER\_ON\_CLEARED\_BATTERY\_BACKUP\_QM\_8, used

• <PREFIX>\_SEC\_VAR\_INIT\_INDETERMINATE\_QM\_8, used to express that the

• <PREFIX>\_SEC\_VAR\_INIT\_SELFINIT\_QM\_8, used to express that the mem-

Depending on the used SwAddrMethod one can derive options to map to individual

Note 1: For microcontrollers / processors which are equipped with Error Correction Codes (ECC), the hardware needs to initialize the according memory in case of under

27 of 108 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

an initialization policy refinement inside the SwAddrMethod name, e.g.:

to express that the memory is a special battery backup device.

ModeSets and so to different memory devices in the target project.

• CLEARED, used for not explicitly initialized variables.

For more details and examples please refer to the table below.

mix up both types to deal with legacy code.

and will be removed in one of the next releases.

used for variables which shall survive resets only.

that the section contains NVRAM buffers.

section contains NVRAM buffers.

voltage due to lost ECC. This includes:

ory is a special battery backup device.

INIT\_POLICY postfixes are:

after battery loss.

reset safe variables.

**Behavior Note**

0 or null pointer as per C standard (6.7.8 Initialization clause 10).

All objects are initialized to 0 or null pointer as per C standard (6.7.8 Initialization clause 10).

All objects are initialized to 0 or null pointer, but only on Cold PowerOn reset or brownout reset. They are not overwritten on a regular warm reset (e.g. software reset, watchdog reset, external reset).

according to their initializer.

• Any 'normal' system RAM without external supply, which needs to be initialized when the microcontroller voltage drops below a threshold as the ECC codes be-

• Any 'standby' supplied RAM, which needs to be initialized when the standby volt-

As a consequence POWER\_ON\_CLEARED symbols cannot be stored inside of those

Note 2: Please consider that microcontrollers / processors with embedded LBIST (Logical Build In Self Test), MBIST (Memory Build In Self Test) will initialize a specified amount of memory when those tests are executed. So these memory devices shall not be used for POWER\_ON\_CLEARED.c*[\(SRS\\_BSW\\_00437,](#page-20-0) [SRS\\_BSW\\_00351,](#page-17-0) [RS\\_-](#page-14-2)*

> **tion Time**

BSS uint8 my\_bss; /\* =0 \*/ any reset All objects are initialized to

DATA uint8 my\_data=5; All objects are initialized

any reset, copytable execution

PowerOn reset

come invalid. This usually happens in case of a cold power on reset.

age drops below a threshold and the ECC codes become invalid.

**Init Policy Allowed for Type Example Initializa-**

BSS uint8 my\_bss; /\* =0 \*/

BSS uint8 my\_bss; Cold

**Table 7.1: Summary of Init Behavior**

28 of 108 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

memory areas.

*[Arti\\_00028\)](#page-14-2)*

POWER\_ON\_ CLEARED

CLEARED Not explicitly

INIT Initialized

initialized variables

variables

Power-on cleared variables

AUTOSAR CP R22-11

This is typically used for not explicitly initialized objects with a static storage duration.

This is typically used for either initialized or not explicitly initialized objects with a static storage duration.

Note: Depending on the used compiler it might not be possible to combine DATA and BSS initialization due to limited

This deviates from the C standard as all objects with a static storage duration shall be initialized before program startup (5.1.2 Execution environments).

#pragmas.

<span id="page-28-0"></span>**[SWS\_MemMap\_00022]** dThe keywords to be used before inclusion of the memory mapping header file shall use the templates <PREFIX>\_START\_SEC\_<NAME> or

• <PREFIX> is the <MIP> for BSW modules, if no [SectionNamePrefix](#page-96-0) is defined for the [MemorySection](#page-90-0). <MIP> is the capitalized module implementation

• <PREFIX> is the [symbol](#page-91-0) (case sensitive) of the [SectionNamePrefix](#page-96-0) for BSW

• <PREFIX> is the [shortName](#page-92-0) (case sensitive) of the [AtomicSwComponentType](#page-78-2)

• <NAME> is the [shortName](#page-92-0) of the [MemorySection](#page-90-0) described in Basic Software Module Description or a Software Component Description (case sensitive) if the

• <NAME> is the [symbol](#page-91-0) of the [MemorySection](#page-90-0) described in Basic Software Module Description or a Software Component Description (case sensitive) if the [Mem-](#page-90-0)

Please note if the Memory Allocation Keywords shall appear in capital letters in the code the related [MemorySection](#page-90-0)s in the Basic Software Module Description or Soft-

<span id="page-28-1"></span>**[SWS\_MemMap\_00037]** dThe part <NAME> from [\[SWS\\_MemMap\\_00022\]](#page-28-0) may contain the following ASIL keywords to indicate the restriction/qualifications: {safety} =

The {safety} tag is optional and indicates the maximum possible safety level. Downscaling in the project is possible inside memory mapping header files. If no {safety} keyword is added the default shall be treated as QM (without any ASIL qualification).c

<span id="page-28-2"></span>**[SWS\_MemMap\_00039]** dThe part <NAME> from [\[SWS\\_MemMap\\_00022\]](#page-28-0) shall contain the following core scope keywords to indicate the restriction/qualifications:

• GLOBAL is code/data which can be executed/accessed by any core in case of

29 of 108 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

modules, if a [SectionNamePrefix](#page-96-0) is defined for the [MemorySection](#page-90-0).

<PREFIX>\_STOP\_SEC\_<NAME>

for software components.

c*[\(SRS\\_BSW\\_00441,](#page-20-1) [SRS\\_BSW\\_00351\)](#page-17-0)*

QM, ASIL\_A, ASIL\_B, ASIL\_C, ASIL\_D

prefix built according to [SWS\_BSW\_00102].

[MemorySection](#page-90-0) has no [symbol](#page-91-0) attribute defined.

[orySection](#page-90-0) has a [symbol](#page-91-0) attribute defined.

ware Component Description have to be named with capital letters.

Where:

OR

OR

AND

OR

*[\(SRS\\_BSW\\_00351\)](#page-17-0)*

{coreScope} =

multi-core ECUs.

• LOCAL code/data must be mapped by the integrator to a specific core (Core 0,

The {coreScope} tag can be considered optional in case it is GLOBAL. Means in case no {coreScope} keyword is added the default shall be treated as GLOBAL. Instead

Background: Scope of LOCAL SwAddrMethod is visible and can not be mixed up with

<span id="page-29-0"></span>**[SWS\_MemMap\_00042]** dFor all section types, the part <NAME> from [\[SWS\\_MemMap\\_00022\]](#page-28-0) may contain an optional vendor specific {refinement} tag. It shall be used to refine the allocation or initialization behavior (variables only). The

The usage of {coreScope} LOCAL is limited to the section types it is specified for. In addition for section types VAR, VAR\_FAST, VAR\_SLOW, INTERNAL\_VAR the usage of {coreScope} is only perrmitted for {INIT\_POLICY} equal to CLEARED or INIT. This restriction shall reduce the complexity of memory layouts and reduce the amount of memory holes due to typical allocation restrictions non initialized memory sections.

Application hint: It's an integrator decision to map memory section with the GLOBAL property to a core specific memory section. For instance this can be utilized to optimize the performance if the majority of memory accesses occur from a specific core. Nevertheless such a mapping prerequisites, that the core specific memory is also ac-

Please note that the name part <NAME> according [\[SWS\\_MemMap\\_00022\]](#page-28-0) is provided either by [MemorySection](#page-90-0).[shortName](#page-92-0) or [MemorySection](#page-90-0).[symbol](#page-91-0). In order to provide the safety information the name part according [\[SWS\\_MemMap\\_00037\]](#page-28-1) needs to be part of the [MemorySection](#page-90-0).[shortName](#page-92-0) or [MemorySection](#page-90-0).[sym](#page-91-0)[bol](#page-91-0) respectively. To provide the core scope qualification the name part according [\[SWS\\_MemMap\\_00039\]](#page-28-2) needs to be part of the [MemorySection](#page-90-0).[shortName](#page-92-0) or

Core 1, ...) in case of multi-core ECUs.

GLOBAL SwAddrMethods.

cessible by the other cores.

[MemorySection](#page-90-0).[symbol](#page-91-0).

c*[\(SRS\\_BSW\\_00351\)](#page-17-0)*

the {coreScope} tag LOCAL shall be considered as mandatory.

used values are vendor specific and free of choice.c*[\(SRS\\_BSW\\_00351\)](#page-17-0)*

In this regard the [constr\_1402] in the document [\[4\]](#page-9-5) is defined.

Therefore the usual patterns for Memory Allocation Keywords are

{PREFIX}\_START\_SEC\_CONFIG\_DATA\_{configClass}[\_{refinement}][\_{safety}]\_{ALIGNMENT} {PREFIX}\_STOP\_SEC\_CONFIG\_DATA\_{configClass}[\_{refinement}][\_{safety}]\_{ALIGNMENT}

{PREFIX}\_START\_SEC\_VAR\_{INIT\_POLICY}[\_{refinement}][\_{safety}][\_{coreScope}]\_{ALIGNMENT} {PREFIX}\_STOP\_SEC\_VAR\_{INIT\_POLICY}[\_{refinement}][\_{safety}][\_{coreScope}]\_{ALIGNMENT}

30 of 108 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

{PREFIX}\_START\_SEC\_CONST[\_{refinement}][\_{safety}][\_{coreScope}]\_{ALIGNMENT} {PREFIX}\_STOP\_SEC\_CONST[\_{refinement}][\_{safety}][\_{coreScope}]\_{ALIGNMENT}

{PREFIX}\_START\_SEC\_CALIB[\_{refinement}][\_{safety}]\_{ALIGNMENT} {PREFIX}\_STOP\_SEC\_CALIB[\_{refinement}][\_{safety}]\_{ALIGNMENT} {PREFIX}\_START\_SEC\_CODE[\_{refinement}][\_{safety}][\_{coreScope}] {PREFIX}\_STOP\_SEC\_CODE[\_{refinement}][\_{safety}][\_{coreScope}]

**Resulting Prefix**

Those are applied in the recommendations provided in subsection [7.2.1.3](#page-31-0) and subsec-

To increase the performance some multi core architectures work with core local memory areas. As a consequence the access speed to specific memory areas depends on the core where the code is executed. For instance a BSW module which is multi core capable by implementation of the Master/Satellite-approach is usually beneficial to split the interface of the BSW module from the "Master" functionality implementation. Another use case is to split a BSW module with several distinct features in different memory parts. Those memory parts are typically composed out of a set of sections (CODE, CONST, VAR) used or the implementation of the feature. This support that those memory parts can be assigned to set of physical controller memories

<span id="page-30-2"></span>**[SWS\_MemMap\_00040]** dWhen a BSW module is split into allocatable memory parts the <PREFIX> as described in [\[SWS\\_MemMap\\_00022\]](#page-28-0) shall be build up according to

<span id="page-30-3"></span>**[SWS\_MemMap\_00041]** dWhen a BSW module is split into allocatable memory parts all belonging [MemorySection](#page-90-0)s.[prefix](#page-91-1) needs to reference a [SectionNamePre-](#page-96-0)

**fix.Symbol**

defined)

Fls 142 Ext *undefined* FLS\_142\_EXT Adc *don't care undefined* ADC\_FEATURE ADC\_FEATURE

Adc *don't care undefined undefined* ADC

<span id="page-30-1"></span>**7.2.1.2 config constants versus non-config constants**

(if SectionNamePrefix is

Fls 142 Ext FLS\_142\_EXT\_FEATURE FLS\_142\_EXT\_FEATURE

**Table 7.2: Summary of Section Name Prefix for BSW Modules**

There are basically two different kinds of constants in the implementation of an

1. Constants which are used to implement a configurable behavior. For the different config classes of config data (i.e. everything that is placed in <Mip>\_Lcfg.c

and <Mip>\_PBcfg.c) the syntax of Memory Allocation Keywords are:

31 of 108 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

<span id="page-30-0"></span>**7.2.1.1 Splitting of modules in allocatable memory parts**

being close to the main user of the feature.

[constr\_4103] of [\[5\]](#page-9-6).c*[\(SRS\\_BSW\\_00351\)](#page-17-0)*

Please note the example given in [7.3.5.](#page-57-0)

**<Msn> <vi> <ai> SectionNamePre-**

[fix](#page-96-0).c*[\(SRS\\_BSW\\_00351\)](#page-17-0)*

AUTOSAR BSW Module.

tion [7.2.1.4.](#page-35-0)

{PREFIX}\_START\_SEC\_CONFIG\_DATA\_{configClass}[\_{refinement}][\_{safety}]\_{ALIGNMENT} {PREFIX}\_STOP\_SEC\_CONFIG\_DATA\_{configClass}[\_{refinement}][\_ {safety}]\_{ALIGNMENT}

data.

See table [7.11.](#page-34-2)

See table [7.9.](#page-34-0)

<span id="page-31-0"></span>**7.2.1.3 Data Sections**

<span id="page-31-1"></span>*Syntax of Memory Allocation*

*Memory Section Type* VAR

*Status* –

<span id="page-31-2"></span>*Syntax of Memory Allocation*

*Keyword*

*Section Initialization Policy* {INIT\_POLICY}

*Keyword*

Note: {configClass} may only be PREBUILD or POSTBUILD. Thereby PRE-BUILD represents both Pre-Compile time and Link time configuration

2. Constants which are used to implement a fixed value which is not related to the configuration methodology of AUTOSAR. For non-config constants (i.e. everything that is placed in <Mip>.[ch] or <Mip>\_<Implementation Exten-

sion>.[ch]) the Syntax of Memory Allocation Keywords are:

Scope}]\_{ALIGNMENT}

Scope}]\_{ALIGNMENT}

QM the attribute may be omitted.

[\_{coreScope}]\_{ALIGNMENT}

[\_{coreScope}]\_{ALIGNMENT}

may be omitted.

*Description* To be used for all global or static variables.

{PREFIX}\_START\_SEC\_CONST[\_{refinement}][\_{safety}][\_{coreScope}]\_{ALIGNMENT} {PREFIX}\_STOP\_SEC\_CONST[\_{refinement}][\_{safety}][\_{coreScope}]\_{ALIGNMENT}

The table below defines recommended keywords for variable and constant sections:

{PREFIX}\_START\_SEC\_VAR\_{INIT\_POLICY}[\_{refinement}][\_{safety}][\_{core

{PREFIX}\_STOP\_SEC\_VAR\_{INIT\_POLICY}[\_{refinement}][\_{safety}][\_{core

The name part \_{refinement} shall be used to refine the allocation or initialization behavior. The name part \_{safety} shall contain the safety integrity level with at most one of the strings QM, ASIL\_A, ASIL\_B, ASIL\_C, ASIL\_D. In case of QM the name part may be omitted. The name part \_{coreScope} shall contain the core scope qualification with at most one of the

In the related SwAddrMethod one option attribute shall describe the safety integrity level with the possible values {safetyQM, safetyAsilA, safetyAsilB, safetyAsilC, safetyAsilD}. In case of safety

In the related SwAddrMethod one option attribute shall describe the core scope qualification with at most one of the possible values {coreGlobal, coreLocal}. In case of coreGlobal the attribute

{PREFIX}\_START\_SEC\_VAR\_FAST\_{INIT\_POLICY}[\_{refinement}][\_{safety}]

{PREFIX}\_STOP\_SEC\_VAR\_FAST\_{INIT\_POLICY}[\_{refinement}][\_{safety}]

strings GLOBAL, LOCAL. In case of GLOBAL the name part may be omitted.

**Table 7.3: Section Type VAR**

5

32 of 108 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

4

• high number of accesses in source code

well as shorter addressing instructions. This saves code and runtime.

**Table 7.4: Section Type VAR\_FAST**

strings GLOBAL, LOCAL. In case of GLOBAL the name part may be omitted.

To be used for all global or static variables that have at least one of the following properties:

Some platforms allow the use of bit instructions for variables located in this specific RAM area as

In the related SwAddrMethod one option attribute shall describe the safety integrity level with the possible values {safetyQM, safetyAsilA, safetyAsilB, safetyAsilC, safetyAsilD}. In case of safety

In the related SwAddrMethod one option attribute shall describe the core scope qualification with at most one of the possible values {coreGlobal, coreLocal}. In case of coreGlobal the attribute

{PREFIX}\_START\_SEC\_VAR\_SLOW\_{INIT\_POLICY}[\_{refinement}][\_{safety}]

{PREFIX}\_STOP\_SEC\_VAR\_SLOW\_{INIT\_POLICY}[\_{refinement}][\_{safety}]

The name part \_{refinement} shall be used to refine the allocation or initialization behavior. The name part \_{safety} shall contain the safety integrity level with at most one of the strings QM, ASIL\_A, ASIL\_B, ASIL\_C, ASIL\_D. In case of QM the name part may be omitted. The name part \_{coreScope} shall contain the core scope qualification with at most one of the

In the related SwAddrMethod one option attribute shall describe the safety integrity level with the possible values {safetyQM, safetyAsilA, safetyAsilB, safetyAsilC, safetyAsilD}. In case of safety

In the related SwAddrMethod one option attribute shall describe the core scope qualification with at most one of the possible values {coreGlobal, coreLocal}. In case of coreGlobal the attribute

{PREFIX}\_START\_SEC\_INTERNAL\_VAR\_{INIT\_POLICY}[\_{refinement}][\_{safety}]

{PREFIX}\_STOP\_SEC\_INTERNAL\_VAR\_{INIT\_POLICY}[\_{refinement}][\_{safety}]

strings GLOBAL, LOCAL. In case of GLOBAL the name part may be omitted.

**Table 7.5: Section Type VAR\_SLOW**

5

33 of 108 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

The name part \_{refinement} shall be used to refine the allocation or initialization behavior. The name part \_{safety} shall contain the safety integrity level with at most one of the strings QM, ASIL\_A, ASIL\_B, ASIL\_C, ASIL\_D. In case of QM the name part may be omitted. The name part \_{coreScope} shall contain the core scope qualification with at most one of the

*Description* To be used for all global or static variables.

• accessed bitwise • frequently used

QM the attribute may be omitted.

[\_{coreScope}]\_{ALIGNMENT}

[\_{coreScope}]\_{ALIGNMENT} *Description* To be used for all infrequently accessed global or static variables.

QM the attribute may be omitted.

[\_{coreScope}]\_{ALIGNMENT}

[\_{coreScope}]\_{ALIGNMENT}

may be omitted.

may be omitted.

*Memory Section Type* VAR

*Status* –

<span id="page-32-0"></span>*Syntax of Memory Allocation*

*Memory Section Type* VAR

*Status* –

<span id="page-32-1"></span>*Syntax of Memory Allocation*

*Keyword*

*Section Initialization Policy* {INIT\_POLICY}

*Keyword*

*Section Initialization Policy* {INIT\_POLICY}

4

**Table 7.6: Section Type INTERNAL\_VAR**

**Table 7.7: Section Type VAR\_SAVED\_ZONE**

**Table 7.8: Section Type CONST\_SAVED\_RECOVERY\_ZONE**

34 of 108 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

{PREFIX}\_START\_SEC\_CONST\_SAVED\_RECOVERY\_ ZONE\_{refinement}[\_{safety}]\_{ALIGNMENT} {PREFIX}\_STOP\_SEC\_CONST\_SAVED\_RECOVERY\_ ZONE\_{refinement}[\_{safety}]\_{ALIGNMENT}

The name part \_{refinement} shall be used to refine the allocation or initialization behavior. The name part \_{safety} shall contain the safety integrity level with at most one of the strings QM, ASIL\_A, ASIL\_B, ASIL\_C, ASIL\_D. In case of QM the name part may be omitted. The name part \_{coreScope} shall contain the core scope qualification with at most one of the

In the related SwAddrMethod one option attribute shall describe the safety integrity level with the possible values {safetyQM, safetyAsilA, safetyAsilB, safetyAsilC, safetyAsilD}. In case of safety

In the related SwAddrMethod one option attribute shall describe the core scope qualification with at most one of the possible values {coreGlobal, coreLocal}. In case of coreGlobal the attribute

{PREFIX}\_START\_SEC\_VAR\_SAVED\_ZONE\_{refinement}[\_{safety}]\_{ALIGNMENT} {PREFIX}\_STOP\_SEC\_VAR\_SAVED\_ZONE\_{refinement}[\_{safety}]\_{ALIGNMENT}

The name part \_{refinement} shall denote at least the specific content of the saved zone. In the related SwAddrMethod the sectionInitializationPolicy attribute shall be set to

The name part \_{safety} shall contain the safety integrity level with at most one of the strings QM, ASIL\_A, ASIL\_B, ASIL\_C, ASIL\_D. In case of QM the name part may be omitted.

The name part \_{refinement} shall denote at least the specific content of the recovery zone. The name part \_{safety} shall contain the safety integrity level with at most one of the strings QM, ASIL\_A, ASIL\_B, ASIL\_C, ASIL\_D. In case of QM the name part may be omitted.

In the related SwAddrMethod one option attribute shall describe the safety integrity level with the possible values {safetyQM, safetyAsilA, safetyAsilB, safetyAsilC, safetyAsilD}. In case of safety

In the related SwAddrMethod one option attribute shall describe the safety integrity level with the possible values {safetyQM, safetyAsilA, safetyAsilB, safetyAsilC, safetyAsilD}. In case of safety

strings GLOBAL, LOCAL. In case of GLOBAL the name part may be omitted.

*Description* To be used for global or static variables those are accessible from a calibration tool.

QM the attribute may be omitted.

*Description* To be used for RAM buffers of variables saved in non volatile memory.

QM the attribute may be omitted.

*Description* To be used for ROM buffers of variables saved in non volatile memory.

QM the attribute may be omitted.

POWER-ON-CLEARED.

may be omitted.

*Memory Section Type* VAR

*Status* –

<span id="page-33-0"></span>*Syntax of Memory Allocation*

*Memory Section Type* VAR

*Status* –

<span id="page-33-1"></span>*Syntax of Memory Allocation*

*Memory Section Type* CONST *Section Initialization Policy* - *Status* –

*Keyword*

*Section Initialization Policy* POWER-ON-CLEARED

*Keyword*

*Section Initialization Policy* {INIT\_POLICY}

{PREFIX}\_START\_SEC\_CONST[\_{refinement}][\_{safety}]\_{ALIGNMENT} {PREFIX}\_STOP\_SEC\_CONST[\_{refinement}][\_{safety}]\_{ALIGNMENT}

this MemorySection. The name part \_{refinement} is optional. Units are:

For example: 100US, 400US, 1MS, 5MS, 10MS, 20MS, 100MS, 1S

**Table 7.9: Section Type CONST**

**Table 7.10: Section Type CALIB**

5

35 of 108 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

{PREFIX}\_START\_SEC\_CONFIG\_DATA\_{configClass}[\_{refinement}]

{PREFIX}\_STOP\_SEC\_CONFIG\_DATA\_{configClass}[\_{refinement}]

The name part \_{refinement} is the typical period time value and unit of the ExecutableEntitys in

Please note that deviations from this typical period time are possible due to integration decisions (e.g. RTEEvent To Task Mapping). Further on in special modes of the ECU the code may be

In the related SwAddrMethod one option attribute shall describe the safety integrity level with the possible values {safetyQM, safetyAsilA, safetyAsilB, safetyAsilC, safetyAsilD}. In case of safety

The name part \_{safety} shall contain the safety integrity level with at most one of the strings QM, ASIL\_A, ASIL\_B, ASIL\_C, ASIL\_D. In case of QM the name part may be omitted.

{PREFIX}\_START\_SEC\_CALIB[\_{refinement}][\_{safety}]\_{ALIGNMENT} {PREFIX}\_STOP\_SEC\_CALIB[\_{refinement}][\_{safety}]\_{ALIGNMENT}

The name part \_{refinement} shall be used to refine the memory allocation keyword to allow

The name part \_{safety} shall contain the safety integrity level with at most one of the strings QM, ASIL\_A, ASIL\_B, ASIL\_C, ASIL\_D. In case of QM the name part may be omitted.

In the related SwAddrMethod one option attribute shall describe the safety integrity level with the possible values {safetyQM, safetyAsilA, safetyAsilB, safetyAsilC, safetyAsilD}. In case of safety

<span id="page-34-0"></span>*Syntax of Memory Allocation*

*Memory Section Type* CONST *Section Initialization Policy* - *Status* –

*Memory Section Type* CALPRM *Section Initialization Policy* - *Status* –

<span id="page-34-1"></span>*Syntax of Memory Allocation*

<span id="page-34-2"></span>*Syntax of Memory Allocation*

*Keyword*

*Keyword*

*Description* To be used for global or static constants.

*Description* To be used for calibration constants.

individual allocation.

QM the attribute may be omitted.

[\_{safety}]\_{ALIGNMENT}

[\_{safety}]\_{ALIGNMENT}

• US microseconds • MS milli second • S second

scheduled with a higher or lower period.

QM the attribute may be omitted.

*Keyword*

4 *Description* Constants with attributes that show that they reside in one segment for module configuration.

possible values {configClassPreBuild, configClassPostBuild}.

**Table 7.11: Section Type CONFIG\_DATA**

There are different kinds of execution code sections. This code sections shall be identified with dedicated keywords. If a section is not supported by the integrator and micro controller then be aware that the keyword is ignored. The table below defines recom-

*Description* To be used for mapping code to application block, boot block, external flash etc.

scheduled with a higher or lower period.

QM the attribute may be omitted.

may be omitted.

• US microseconds • MS milli second • S second

POSTBUILD.

*Memory Section Type* CONFIG-DATA

mended keywords for code sections:

*Section Initialization Policy* - *Status* –

<span id="page-35-0"></span>**7.2.1.4 Code Sections**

<span id="page-35-1"></span>*Syntax of Memory Allocation*

*Memory Section Type* CODE

*Keyword*

individual allocation.

QM the attribute may be omitted.

The name part \_{configClass} shall contain the configClass with one of the strings PREBUILD or

The name part \_{refinement} shall be used to refine the memory allocation keyword to allow

The name part \_{safety} shall contain the safety integrity level with at most one of the strings QM, ASIL\_A, ASIL\_B, ASIL\_C, ASIL\_D. In case of QM the name part may be omitted.

In the related SwAddrMethod one option attribute shall describe the configClass with the

{PREFIX}\_START\_SEC\_CODE[\_{refinement}][\_{safety}][\_{coreScope}] {PREFIX}\_STOP\_SEC\_CODE[\_{refinement}][\_{safety}][\_{coreScope}]

this MemorySection. The name part \_{refinement} is optional. Units are:

For example: 100US, 400US, 1MS, 5MS, 10MS, 20MS, 100MS, 1S

5

36 of 108 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

The name part \_{refinement} is the typical period time value and unit of the ExecutableEntitys in

Please note that deviations from this typical period time are possible due to integration decisions (e.g. RTEEvent To Task Mapping). Further on in special modes of the ECU the code may be

In the related SwAddrMethod one option attribute shall describe the safety integrity level with the possible values {safetyQM, safetyAsilA, safetyAsilB, safetyAsilC, safetyAsilD}. In case of safety

In the related SwAddrMethod one option attribute shall describe the core scope qualification with at most one of the possible values {coreGlobal, coreLocal}. In case of coreGlobal the attribute

The name part \_{safety} shall contain the safety integrity level with at most one of the strings QM, ASIL\_A, ASIL\_B, ASIL\_C, ASIL\_D. In case of QM the name part may be omitted. The name part \_{coreScope} shall contain the core scope qualification with at most one of the

strings GLOBAL, LOCAL. In case of GLOBAL the name part may be omitted.

In the related SwAddrMethod one option attribute shall describe the safety integrity level with the possible values {safetyQM, safetyAsilA, safetyAsilB, safetyAsilC, safetyAsilD}. In case of safety

4

**Table 7.12: Section Type CODE**

*Description* To be used for mapping callouts of the BSW Modules which shall typically use the global linker

**Table 7.13: Section Type CALLOUT\_CODE**

settings for callouts.

individual allocation.

may be omitted.

QM the attribute may be omitted.

*Description* To be used for code that shall go into fast code memory segments.

callback for a frequent notification.

QM the attribute may be omitted.

individual allocation.

may be omitted.

{PREFIX}\_START\_SEC\_CALLOUT\_CODE[\_{refinement}][\_{safety}][\_{coreScope}] {PREFIX}\_STOP\_SEC\_CALLOUT\_CODE[\_{refinement}][\_{safety}][\_{coreScope}]

The name part \_{refinement} shall be used to refine the memory allocation keyword to allow

The name part \_{safety} shall contain the safety integrity level with at most one of the strings QM, ASIL\_A, ASIL\_B, ASIL\_C, ASIL\_D. In case of QM the name part may be omitted. The name part \_{coreScope} shall contain the core scope qualification with at most one of the

In the related SwAddrMethod one option attribute shall describe the safety integrity level with the possible values {safetyQM, safetyAsilA, safetyAsilB, safetyAsilC, safetyAsilD}. In case of safety

In the related SwAddrMethod one option attribute shall describe the core scope qualification with at most one of the possible values {coreGlobal, coreLocal}. In case of coreGlobal the attribute

{PREFIX}\_START\_SEC\_CODE\_FAST[\_{refinement}][\_{safety}][\_{coreScope}] {PREFIX}\_STOP\_SEC\_CODE\_FAST[\_{refinement}][\_{safety}][\_{coreScope}]

The FAST sections should be used when the execution does not happen in a well defined period times but with the knowledge of high frequent access and /or high execution time. For example, a

The name part \_{refinement} shall be used to refine the memory allocation keyword to allow

The name part \_{safety} shall contain the safety integrity level with at most one of the strings QM, ASIL\_A, ASIL\_B, ASIL\_C, ASIL\_D. In case of QM the name part may be omitted. The name part \_{coreScope} shall contain the core scope qualification with at most one of the

In the related SwAddrMethod one option attribute shall describe the safety integrity level with the possible values {safetyQM, safetyAsilA, safetyAsilB, safetyAsilC, safetyAsilD}. In case of safety

In the related SwAddrMethod one option attribute shall describe the core scope qualification with at most one of the possible values {coreGlobal, coreLocal}. In case of coreGlobal the attribute

strings GLOBAL, LOCAL. In case of GLOBAL the name part may be omitted.

**Table 7.14: Section Type CODE\_FAST**

37 of 108 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

strings GLOBAL, LOCAL. In case of GLOBAL the name part may be omitted.

*Section Initialization Policy* - *Status* –

<span id="page-36-0"></span>*Syntax of Memory Allocation*

*Memory Section Type* CODE *Section Initialization Policy* - *Status* –

*Memory Section Type* CODE *Section Initialization Policy* - *Status* –

<span id="page-36-1"></span>*Syntax of Memory Allocation*

*Keyword*

*Keyword*

{PREFIX}\_START\_SEC\_CODE\_SLOW[\_{refinement}][\_{safety}][\_{coreScope}] {PREFIX}\_STOP\_SEC\_CODE\_SLOW[\_{refinement}][\_{safety}][\_{coreScope}]

The SLOW sections should be used when the execution does not happen in a well defined period times but with the knowledge of low frequent access. For example, a callback in case of

The name part \_{refinement} shall be used to refine the memory allocation keyword to allow

The name part \_{safety} shall contain the safety integrity level with at most one of the strings QM, ASIL\_A, ASIL\_B, ASIL\_C, ASIL\_D. In case of QM the name part may be omitted. The name part \_{coreScope} shall contain the core scope qualification with at most one of the

In the related SwAddrMethod one option attribute shall describe the safety integrity level with the possible values {safetyQM, safetyAsilA, safetyAsilB, safetyAsilC, safetyAsilD}. In case of safety

In the related SwAddrMethod one option attribute shall describe the core scope qualification with at most one of the possible values {coreGlobal, coreLocal}. In case of coreGlobal the attribute

strings GLOBAL, LOCAL. In case of GLOBAL the name part may be omitted.

**Table 7.15: Section Type CODE\_SLOW**

38 of 108 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

*Description* To be used for code that shall go into slow code memory segments.

QM the attribute may be omitted.

seldom error.

individual allocation.

may be omitted.

<span id="page-37-0"></span>*Syntax of Memory Allocation*

*Memory Section Type* CODE *Section Initialization Policy* - *Status* –

*Keyword*

<span id="page-38-0"></span>**[SWS\_MemMap\_00003]** dEach AUTOSAR basic software module and software component shall wrap declaration and definition of code, variables and constants using the

3. Declaration/definition of code, variables or constants belonging to the specified

Note: In between 1 to 5 there shall be no other preprocessor code added. This would prevent correct interpretation of source code and cause later preprocessor errors.

Note: For code which is invariably implemented as inline function the wrapping with Memory Allocation Keywords is not required.c*[\(SRS\\_BSW\\_00006,](#page-14-1) [SRS\\_BSW\\_-](#page-15-0)*

The implementations of AUTOSAR basic software modules or AUTOSAR software components are not allowed to rely on an implicit assignment of objects to default sections because properties of default sections are platform and tool dependent. There-

For code which is implemented with the LOCAL\_INLINE macro of the "Compiler.h" the wrapping with Memory Allocation Keywords is required. In the case that the LOCAL\_INLINE is set to the inline keyword of the compiler the related Memory Allocation Keywords shall not define any linker section assignments or change the addressing behavior because this is already set by the environment of the calling function where the code is inlined. In the case that the LOCAL\_INLINE is set to empty the related Memory Allocation Keywords shall be configured like for regular code. For code which his implemented with the INLINE macro of the "Compiler.h" the wrapping with Memory Allocation Keywords is required at least for the code which is remaining if INLINE is set

Please note as well that in the Basic Software Module Description the [MemorySec](#page-90-0)[tion](#page-90-0) related to the used Memory Allocation Keywords has to document the usage of INLINE and LOCAL\_INLINE in the option attribute. For further information see [\[5\]](#page-9-6).

Additional option attribute values are predefined in document [\[4\]](#page-9-5), [TPS\_SWCT\_-

The inclusion of the memory mapping header files within the code is a MISRA violation. As neither executable code nor symbols are included (only pragmas) this violation is

39 of 108 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

1. Definition of start symbol for module memory section

4. Definition of stop symbol for module memory section

*[00306,](#page-15-0) [SRS\\_BSW\\_00345,](#page-16-1) [SRS\\_BSW\\_00351,](#page-17-0) [SRS\\_BSW\\_00477\)](#page-21-2)*

fore this style of code implementation is not platform independent.

2. Inclusion of the memory mapping header file

5. Inclusion of the memory mapping header file

following mechanism:

section

**Application hint:**

**Application hint:**

to empty.

01456].

an approved exception without side effects.

The start and stop symbols for section control are configured with section identifiers defined in the inclusion of memory mapping header file. For details on configuring

<span id="page-39-0"></span>**[SWS\_MemMap\_00018]** dEach AUTOSAR basic software module and software component shall support, for all C-objects, the configuration of the assignation to one of the memory types (code, variables and constants).c*[\(SRS\\_BSW\\_00306,](#page-15-0) [SRS\\_BSW\\_-](#page-17-0)*

<span id="page-39-1"></span>**[SWS\_MemMap\_00023]** dMemory mapping header files shall not be included inside the body of a function.c*[\(SRS\\_BSW\\_00306,](#page-15-0) [SRS\\_BSW\\_00351,](#page-17-0) [SRS\\_BSW\\_00477\)](#page-21-2)*

The goal of this requirement is to support compiler which do not support #pragma inside the body of a function. To force a special memory mapping of a function's static

According [SWS\_BSW\_00135] an individual set of memory allocation keywords per callout function shall be used. This provides on one hand a high flexibility for the configuration of memory allocation. On the other hand this bears the risk of high configuration effort for the [MemMap](#page-62-4) module because all individual memory sections have to be configured for the MemMap header file generation. To ease the integration of such callout sections it is recommended that in the Basic Software Module Description all [MemorySection](#page-90-0)s which are describing callouts and which typically are treated with the same linker properties should refer to the identical [SwAddrMethod](#page-96-1). According the recommended memory sections in section [7.2.1.4](#page-35-0) "code sections" the [SwAddrMethod](#page-96-1)

40 of 108 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

sections see " [Configuration specification"](#page-62-0).

<sup>1</sup> #define EEP\_START\_SEC\_VAR\_INIT\_16

<sup>4</sup> static uint16 EepRemainingBytes = 16; <sup>5</sup> #define EEP\_STOP\_SEC\_VAR\_INIT\_16

variable, this variable must be moved to file static scope.

defined by AUTOSAR would have the reference path:

/AUTOSAR\_MemMap/SwAddrMethods/CALLOUT\_CODE

**Application hint concerning callout sections:**

<sup>3</sup> static uint16 EepTimer = 100;

For example (BSW Module):

<sup>2</sup> #include "Eep\_MemMap.h"

<sup>6</sup> #include "Eep\_MemMap.h"

 #define Abc\_START\_SEC\_CODE #include "Abc\_MemMap.h" /\* --- Write a Code here \*/ #define Abc\_STOP\_SEC\_CODE #include "Abc\_MemMap.h"

**Example 7.2**

**Example 7.3**

For example (SWC):

*[00351,](#page-17-0) [SRS\\_BSW\\_00477\)](#page-21-2)*

For instance:

**<MEMORY-SECTION>**

**</MEMORY-SECTION>**

<span id="page-40-0"></span>**7.2.2 Requirements on memory mapping header files**

as well the example [7.3.4](#page-55-0) [Callout sections](#page-55-0)

Please note also [\[SWS\\_MemMap\\_00032\]](#page-13-0).

Please note also [\[SWS\\_MemMap\\_00028\]](#page-12-4).

*[00306,](#page-15-0) [SRS\\_BSW\\_00351\)](#page-17-0)*

*[\(SRS\\_BSW\\_00351\)](#page-17-0)*

**ADDRMETHOD-REF>**

**<SHORT-NAME>**COM\_SOMECALLOUT\_CODE**</SHORT-NAME> <SW-ADDRMETHOD-REF DEST=**"SW-ADDR-METHOD"**>**/

This enables the integrater either to configer all of the memory sections identical with the means of the [MemMapGenericMapping](#page-70-1) and additionally to handle the special cases individually with the means of the [MemMapSectionSpecificMapping](#page-72-1). See

<span id="page-40-1"></span>**[SWS\_MemMap\_00005]** dThe memory mapping header files shall provide a mechanism to select different code, variable or constant sections by checking the definition of the module specific Memory Allocation Key Words for starting a section (see [\[SWS\\_MemMap\\_00038\]](#page-24-2)). Code, variables or constants declared after this selection shall be mapped to this section.c*[\(SRS\\_BSW\\_00328,](#page-16-0) [SRS\\_BSW\\_00006,](#page-14-1) [SRS\\_BSW\\_-](#page-15-0)*

<span id="page-40-2"></span>**[SWS\_MemMap\_00026]** dEach BSW memory mapping header file shall support the Memory Allocation Keywords to start and to stop a section for each belonging [Memory-](#page-90-0)[Section](#page-90-0) defined in a [BswImplementation](#page-79-0) which is part of the input configuration.c

<span id="page-40-3"></span>**[SWS\_MemMap\_00033]** dAll [MemorySection](#page-90-0)s defined in a [BswImplementation](#page-79-0) belong to the {Mip}\_MemMap.h memory mapping header file if the [BswImplementa](#page-79-0)[tion](#page-79-0) does NOT contain a [DependencyOnArtifact](#page-83-0) as [requiredArtifact](#page-88-0).[De-](#page-83-0)

<span id="page-40-4"></span>**[SWS\_MemMap\_00034]** dAll [MemorySection](#page-90-0) defined in a [BswImplementation](#page-79-0) belong to the memory mapping header file defined by the attribute [requiredArti](#page-88-0)[fact](#page-88-0).[artifactDescriptor](#page-83-1).[shortLabel](#page-85-0) if the [BswImplementation](#page-79-0) does contain exactly one [DependencyOnArtifact](#page-83-0) as [requiredArtifact](#page-88-0).[Dependency-](#page-83-0)

<span id="page-40-5"></span>**[SWS\_MemMap\_00035]** dAll [MemorySection](#page-90-0) defined in a [BswImplementation](#page-79-0) and associated with the identical [SectionNamePrefix](#page-96-0) belong to the memory mapping header file defined by the attribute [requiredArtifact](#page-88-0).[artifactDescrip](#page-83-1)[tor](#page-83-1).[shortLabel](#page-85-0) of the [DependencyOnArtifact](#page-83-0) which is referenced by the [Sec-](#page-96-0)

41 of 108 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

[tionNamePrefix](#page-96-0) with a [implementedIn](#page-96-2) reference.c*[\(SRS\\_BSW\\_00351\)](#page-17-0)*

[pendencyOnArtifact](#page-83-0).[category](#page-87-0) = MEMMAPc*[\(SRS\\_BSW\\_00351\)](#page-17-0)*

[OnArtifact](#page-83-0).[category](#page-87-0) = MEMMAPc*[\(SRS\\_BSW\\_00351\)](#page-17-0)*

AUTOSAR\_MemMap/SwAddrMethods/CALLOUT\_CODE**</SW-**

In this case the if the BswImplementation may contain several [DependencyOnArti](#page-83-0)[fact](#page-83-0) as with [requiredArtifact](#page-88-0). [DependencyOnArtifact](#page-83-0).[category](#page-87-0) = MEMMAP This will be used to describe an ICC2 cluster with one [BswModuleDescription](#page-80-0).

<span id="page-41-2"></span>**[SWS\_MemMap\_00027]** dThe software component type specific memory mapping header file {componentTypeName}\_MemMap.h shall support the Memory Allocation Keywords to start and to stop a section for each [MemorySection](#page-90-0) defined in a [SwcIm](#page-98-0)[plementation](#page-98-0) associated of this software component type.c*[\(SRS\\_BSW\\_00351\)](#page-17-0)*

<span id="page-41-0"></span>**[SWS\_MemMap\_00015]** dThe selected section shall be activated, if the section macro is defined before include of the memory mapping header file.c*[\(SRS\\_BSW\\_00306,](#page-15-0)*

<span id="page-41-1"></span>**[SWS\_MemMap\_00016]** dThe selection of a section shall only influence the linker's behavior for one of the three different object types code, variables or constants con-

On one side the creation of combined sections (for instance code and constants) is not allowed. For the other side the set-up of the compiler / linker must be done in a way, that only the settings of the selected section type is changed. For instance the set-up of the code section shall not influence the configuration of the constant section and

<sup>6</sup> additional mappings of modules sections into project

<sup>19</sup> additional statements for switching the project sections

Those code or variables sections can be used for the allocation of objects from more

42 of 108 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

Please note also [\[SWS\\_MemMap\\_00028\]](#page-12-4).

currently.c*[\(SRS\\_BSW\\_00306,](#page-15-0) [SRS\\_BSW\\_00351\)](#page-17-0)*

<sup>1</sup> #ifdef EEP\_START\_SEC\_VAR\_INIT\_16 <sup>2</sup> #undef EEP\_START\_SEC\_VAR\_INIT\_16 <sup>3</sup> #define START\_SECTION\_DATA\_INIT\_16

<sup>13</sup> #ifdef START\_SECTION\_DATA\_INIT\_16 <sup>14</sup> #pragma section data "sect\_data16" <sup>15</sup> #undef START\_SECTION\_DATA\_INIT\_16

<sup>16</sup> #undef MEMMAP\_ERROR

*[SRS\\_BSW\\_00351\)](#page-17-0)*

**Application hint**:

other way around.

**Example 7.4**

<sup>4</sup> #elif <sup>5</sup> /\*

<sup>8</sup> \*/ <sup>9</sup> ... <sup>10</sup> #endif

<sup>17</sup> #elif <sup>18</sup> /\*

**Application hint**:

<sup>20</sup> \*/ <sup>21</sup> ... <sup>22</sup> #endif

11 12

<sup>7</sup> sections

Those code or variables sections can be used for the allocation of objects from different

<span id="page-42-0"></span>**[SWS\_MemMap\_00006]** dThe memory mapping header files shall provide a mechanism to deselect different code and variable sections by checking the definition of the module specific Memory Allocation Key Words for stopping a section (see

The selected section shall be deactivated if the section macro is defined before include of the memory mapping header file. Code or variables declared after this selection shall be mapped to an section collecting those inaccurate non-handled ob-

module specific code or variable sections of one module.

jects from BSW Module or software component implementation.[1](#page-42-2)

<sup>6</sup> additional mappings of modules sections into project

<sup>22</sup> additional statements for switching the project sections

<span id="page-42-1"></span>**[SWS\_MemMap\_00007]** dThe memory mapping header files shall check if they have been included with a valid memory mapping symbol and in a valid sequence (no START preceded by a START, no STOP without the corresponding START). This shall be done

<span id="page-42-2"></span><sup>1</sup>Since its error prone to determined expected properties for memory which is not explicitly handled by Memory Allocation Key Words usually those objects are treated in away to cause linker errors. The

43 of 108 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

*[SRS\\_BSW\\_00306,](#page-15-0) [SRS\\_BSW\\_00437,](#page-20-0) [SRS\\_BSW\\_00351\)](#page-17-0)*

than one module.

**Example 7.5**

<sup>4</sup> #elif <sup>5</sup> /\*

<sup>8</sup> \*/ <sup>9</sup> ... <sup>10</sup> #endif

<sup>14</sup> ... 15

<sup>20</sup> #elif <sup>21</sup> /\*

<sup>23</sup> \*/ <sup>24</sup> #endif

**Example 7.6**

11 12

<sup>7</sup> sections

[\[SWS\\_MemMap\\_00038\]](#page-24-2)).

<sup>1</sup> #ifdef EEP\_STOP\_SEC\_CODE <sup>2</sup> #undef EEP\_STOP\_SEC\_CODE

<sup>3</sup> #define STOP\_SECTION\_COMMON\_CODE

<sup>13</sup> /\* additional module specific mappings \*/

<sup>16</sup> #ifdef STOP\_SECTION\_COMMON\_CODE <sup>17</sup> #pragma section code restore <sup>18</sup> #undef STOP\_SECTION\_COMMON\_CODE

by a preprocessor check.c*[\(SRS\\_BSW\\_00351\)](#page-17-0)*

default sections might be used to catch those non-handled objects.

<sup>19</sup> #undef MEMMAP\_ERROR

AUTOSAR CP R22-11

c*[\(SRS\\_BSW\\_00006,](#page-14-1)*

#define MEMMAP\_ERROR

 #elif STOP\_SECTION\_COMMON\_CODE #pragma section code restore #undef STOP\_SECTION\_COMMON\_CODE

#undef MEMMAP\_ERROR

ping a section.c*[\(SRS\\_BSW\\_00351\)](#page-17-0)*

 #ifdef EEP\_STOP\_SEC\_CODE #undef EEP\_STOP\_SEC\_CODE

#define MEMMAP\_ERROR

#pragma section ftext

#pragma section code text

#undef MEMMAP\_ERROR

#undef MEMMAP\_ERROR

#elif defined ...

#ifdef MEMMAP\_ERROR

mappings of modules sections into project sections and

<span id="page-43-0"></span>**[SWS\_MemMap\_00011]** dThe memory mapping header files shall undefine the module or software component specific Memory Allocation Key Words for starting or stop-

<span id="page-43-1"></span>**[SWS\_MemMap\_00013]** dThe memory mapping header files shall use if-else struc-

44 of 108 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

statements for switching the project sections

#error "Eep\_MemMap.h, wrong pragma command"

tures to reduce the compilation effort.c*[\(SRS\\_BSW\\_00351\)](#page-17-0)*

/\* module and ECU specific section mappings \*/

#if defined START\_SECTION\_COMMON\_CODE

#undef START\_SECTION\_COMMON\_CODE

#undef START\_SECTION\_UNBANKED\_CODE

#elif defined START\_SECTION\_UNBANKED\_CODE

 /\*

 \*/ ...

#endif

#endif

**Example 7.7**

**Example 7.8**

For instance:

...

 ... 

#endif

CODE: SwAddrMethod

CODE: MemorySection

sectionType = code

+swAddrmethod +swAddrmethod

Run1: RunnableEntity symbol = Run1

The examples in this section shall illustrate the relationship between the Basic Software Module Descriptions, Software Component Descriptions, the ECU configuration of the

The following example shows [ApplicationSwComponentType](#page-78-3) "MySwc" which contains in its [SwcInternalBehavior](#page-99-0) a [RunnableEntity](#page-93-0) "Run1". The [RunnableEn](#page-93-0)[tity](#page-93-0) "Run1" references the [SwAddrMethod](#page-96-1) "CODE" which [sectionType](#page-97-1) attribute is set to [code](#page-92-1). This expresses the request to allocate the [RunnableEntity](#page-93-0) code into

RTE contract relevant

MemMap relevant

**Figure 7.1: Example of [ApplicationSwComponentType](#page-78-3) with code section**

According the SWS RTE [\[7\]](#page-9-8) the Runnable Entity prototype in the Application Header

Runnable Entity prototype in Application Header File Rte\_MySwc.h according

45 of 108 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

+runnable

MySwcResources: ResourceConsumption

+resourceConsumption +memorySection

Memory Mapping and the Memory Mapping header files.

<span id="page-44-0"></span>**7.3 Examples**

<span id="page-44-1"></span>**7.3.1 Code Section**

a code section with the name "CODE".

IB\_MySwc: SwcInternalBehavior

+internalBehavior

**Example 7.9**

SWS\_Rte\_7194

+behavior

Impl\_MySwc: SwcImplementation

File of the software component is emitted as:

<sup>1</sup> #define MySwc\_START\_SEC\_CODE

MySwc: ApplicationSwComponentType

<sup>2</sup> #include "MySwc\_MemMap.h"

<sup>6</sup> #define MySwc\_STOP\_SEC\_CODE <sup>7</sup> #include "MySwc\_MemMap.h"

egy defined by [SwAddrMethod](#page-96-1) "CODE".

which shall be located to same [MemorySection](#page-90-0).

Please note that the same Memory Allocation Keywords have to be used for the function definition of "MySwc\_Run1" and all other functions of the Software Component

The [SwcImplementation](#page-98-0) "Impl\_MySwc" associated with the [ApplicationSwCom](#page-78-3)[ponentType](#page-78-3) "MySwc" defines that it uses a [MemorySection](#page-90-0) named CODE. The [MemorySection](#page-90-0) "CODE" refers to [SwAddrMethod](#page-96-1) "CODE". This indicates that the module specific (abstract) memory section CODE share a common addressing strat-

46 of 108 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

<sup>4</sup> void MySwc\_Run1(void);

3

5

:EcucTextualParamValue value = #pragma section code "fls\_code" CR LF #pragma ....

definition = MemMapAddressingModeStart

:EcucTextualParamValue value = #pragma section code "illegal" CR LF #pragma ....

+parameterValue

definition = MemMapAddressingModeStop

SWC / BSWM Description

**Figure 7.2: Example of [MemMap](#page-62-4) configuration for a code section**

47 of 108 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

CNF\_SEC\_CODE: EcucContainerValue definition = MemMapGenericMapping

+subContainer

CNF\_DEFAULT: EcucContainerValue definition = MemMapAllocation

+container

lowerMultiplicity = 0 upperMultiplicity = 1

implementationConfigVariant = VariantPreCompile

A

+referenceValue

+referenceValue

A

MemMap Ecuc Parameter Value Description

MemMap: EcucModuleDef

(from MemMap)

+definition

MemMap: EcucModuleConfigurationValues

+value

CODE\_INTERNAL: EcucContainerValue definition = MemMapAddressingModeSet

+subContainer

+parameterValue

+container

CODE\_INTERNAL: EcucContainerValue definition = MemMapAddressingMode

:EcucReferenceValue definition = MemMapAddressingModeSelection

:EcucReferenceValue definition = EcucMemoryMappingSwAddrMethodRef

CODE: SwAddrMethod

sectionType = code

+value

With the means of the [MemMapGenericMapping](#page-70-1) "CNF\_SEC\_CODE" Memory Mapping is configured that all module specific (abstract) memory sections referring to [SwAddrMethod](#page-96-1) "CODE" are using the [MemMapAddressingModeSet](#page-63-1) "CODE\_INTERNAL". [MemMapAddressingModeSet](#page-63-1) "CODE\_INTERNAL" defines the proper statements to start and to stop the mapping of code to the specific linker sec-

With this information of the Memory Allocation Header for the Software Component

The following example shows [ApplicationSwComponentType](#page-78-3) "MySwc" which contains in its [SwcInternalBehavior](#page-99-0) two [VariableDataPrototype](#page-106-2)s "FooBar"

The [VariableDataPrototype](#page-106-2) "FooBar" references a [ImplementationDataType](#page-89-1) which is associated to a [SwBaseType](#page-97-2) defining [baseTypeSize](#page-79-1) = 8. This denotes a

The [VariableDataPrototype](#page-106-2) "EngSpd" references a [Implementation-](#page-89-1)[DataType](#page-89-1) which is associated to a [SwBaseType](#page-97-2) defining [baseTypeSize](#page-79-1) = 16. This

Both [VariableDataPrototype](#page-106-2)s references the [SwAddrMethod](#page-96-1) "VAR\_FAST\_INIT" which [sectionType](#page-97-1) attribute is set to "var" and the [memoryAllocationKeyword-](#page-96-3)

This denotes that the variables implementing the associated [VariableDataProto-](#page-106-2)

48 of 108 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

[type](#page-106-2)s have to be sorted according their size into different [MemorySection](#page-90-0)s.

tions by the usage of the related Memory Allocation Keywords.

Header file MySwc\_MemMap.h according [\[SWS\\_MemMap\\_00022\]](#page-28-0)

can be generated like:

<sup>4</sup> #pragma ...

<sup>2</sup> #ifdef MySwc\_START\_SEC\_CODE <sup>3</sup> #pragma section\_code "fls\_code"

<sup>7</sup> #ifdef MySwc\_STOP\_SEC\_CODE <sup>8</sup> #pragma section\_code "illegal" <sup>9</sup> #undef MySwc\_STOP\_SEC\_CODE

<span id="page-47-0"></span>**7.3.2 Fast Variable Section**

and "EngSpd"'.

<sup>5</sup> #undef MySwc\_START\_SEC\_CODE

variable size of 8 bit for the data implementing "FooBar".

[Policy](#page-96-3) is set to [addrMethodShortNameAndAlignment](#page-90-1).

denotes a variable size of 16 bit for the data implementing "EngSpd".

**Example 7.10**

1

6

VAR\_FAST\_INIT: SwAddrMethod

memoryAllocationKeywordPolicy = AddrMethodShortNameAndAlignment

+swAddrMethod

uint8: ImplementationDataType

«atpVariation» :SwDataDefProps

uint8: BaseType baseTypeSize = 8

uint16: ImplementationDataType

+swDataDefProps

«atpVariation» :SwDataDefProps

«atpVariation» :SwDataDefProps

+swDataDefProps

+baseType

uint16: BaseType baseTypeSize = 16

«atpVariation» :SwDataDefProps

+swDataDefProps

+baseType

SWC Description

FooBar: VariableDataPrototype

EngSpd: VariableDataPrototype

+implicitInterRunnableVariable

ables according their size and to allocate additional buffers.

+explicitInterRunnableVariable

IB\_MySwc: SwcInternalBehavior

+internalBehavior

Impl\_MySwc: SwcImplementation

+behavior

**[type](#page-106-2)s**

MySwc: ApplicationSwComponentType

sectionType = var

+swDataDefProps

+type

+type

**Figure 7.3: Example of [ApplicationSwComponentType](#page-78-3) with [VariableDataProto-](#page-106-2)**

Please note that in this example both [VariableDataPrototype](#page-106-2)s have to be implemented by RTE. The RTE again has to provide a BSW Module description defining the used [MemorySection](#page-90-0)s. Further on the RTE might allocate additional buffer for instance to implement implicit communication behavior. In this example the RTE uses four different [MemorySection](#page-90-0)s "VAR\_FAST\_INIT\_8", "VAR\_FAST\_INIT\_16"', "VAR\_FAST\_INIT\_TASK\_BUF\_8" and "VAR\_FAST\_INIT\_TASK\_BUF\_16" to sort vari-

49 of 108 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

sectionInitializationPolicy = init

+swAddrMethod

VAR\_FAST\_INIT\_8: MemorySection

VAR\_FAST\_INIT\_16: MemorySection

VAR\_FAST\_INIT\_TASK\_BUF\_16: MemorySection

VAR\_FAST\_INIT\_TASK\_BUF\_8: MemorySection

alignment = 16

alignment = 8

alignment = 16

alignment = 8

VAR\_FAST\_INIT: SwAddrMethod

memoryAllocationKeywordPolicy = AddrMethodShortNameAndAlignment

SWC Description

sectionType = var

sectionInitializationPolicy = init

+memorySection

+memorySection

+memorySection

+memorySection

RTE BSWM Description

**Figure 7.4: Example of Basic Software Module Description of RTE**

All of these [MemorySection](#page-90-0)s are associated with the [SwAddrMethod](#page-96-1) "VAR\_FAST\_INIT" This indicates that the module specific (abstract) memory sections "VAR\_FAST\_INIT\_8", "VAR\_FAST\_INIT\_16", "VAR\_FAST\_INIT\_TASK\_BUF\_8" and "VAR\_FAST\_INIT\_TASK\_BUF\_16" share a common addressing strategy defined by

50 of 108 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

RTE\_xyz\_resources: ResourceConsumption

RTE: BswModuleDescription

RTE\_xyz: BswInternalBehavior

+internalBehavior

+behavior

RTE\_xyz: BswImplementation

[SwAddrMethod](#page-96-1) "VAR\_FAST\_INIT".

+resourceConsumption

AUTOSAR CP R22-11

+swAddrmethod

:EcucTextualParamValue

:EcucTextualParamValue

:EcucTextualParamValue

definition = MemMapSupportedMemoryAllocationKeywordPolicy

definition = MemMapSupportedSectionInitializationPolicy

value = AddrMethodShortNameAndAlignment

MemMap Ecuc Parameter Value Description

MemMap: EcucModuleDef

(from MemMap)

MemMap: EcucModuleConfigurationValues implementationConfigVariant = VariantPreCompile

:EcucTextualParamValue value = #pragma section nearbss "data\_near\_fast\_8" CR LF #pragma section neardata "data\_near\_fast\_8" ....

:EcucTextualParamValue value = #pragma section nearbss "data\_near\_fast\_16" CR LF #pragma section neardata "data\_near\_fast\_16" ....

value = var

value = init

definition = MemMapSectionType

:EcucTextualParamValue value = #pragma section nearbss "illegal" CR LF #pragma section neardata "illegal" ....

:EcucTextualParamValue

:EcucTextualParamValue value = #pragma section nearbss "illegal" CR LF #pragma section neardata "illegal" ....

:EcucTextualParamValue

**Figure 7.5: Example of [MemMap](#page-62-4) configuration for a data section**

51 of 108 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

definition = MemMapAddressingModeStart

+parameterValue

+parameterValue

+parameterValue

definition = MemMapAddressingModeStop

definition = MemMapAlignmentSelector

definition = MemMapAddressingModeStart

definition = MemMapAddressingModeStop

definition = MemMapAlignmentSelector

value = 8

value = 16

VAR\_NEAR\_INIT: EcucContainerValue

+container

+definition

VAR\_INIT\_NEAR\_8: EcucContainerValue definition = MemMapAddressingMode

definition = MemMapAddressingModeSet

lowerMultiplicity = 0 upperMultiplicity = 1

VAR\_INIT\_NEAR\_16: EcucContainerValue definition = MemMapAddressingMode

+subContainer

+parameterValue

+parameterValue

+subContainer

+parameterValue

+parameterValue

+parameterValue

+parameterValue

The ECU Configuration of Memory Mapping defines a [MemMapAddressingModeSet](#page-63-1) "VAR\_NEAR\_INIT" This supports the [sectionType](#page-97-1) = [var](#page-92-2), [sectionInitializa](#page-97-3)[tionPolicy](#page-97-3) = "INIT" and [memoryAllocationKeywordPolicy](#page-96-3) = [addrMethod-](#page-90-1)[ShortNameAndAlignment](#page-90-1). In this example [MemMapAddressingMode](#page-67-1)s are shown for the alignment 8 and 16 ([MemMapAlignmentSelector](#page-67-2) = 8 and [MemMapAlign-](#page-67-2)

MemMap Ecuc Parameter Value Description

VAR\_NEAR\_INIT: EcucContainerValue definition = MemMapAddressingModeSet

+container

:EcucReferenceValue definition = MemMapAddressingModeSelection

VAR\_FAR\_INIT: EcucContainerValue definition = MemMapAddressingModeSet

+value

:EcucReferenceValue definition = EcucMemoryMappingSwAddrMethodRef

VAR\_FAST\_INIT: SwAddrMethod

+value

memoryAllocationKeywordPolicy = AddrMethodShortNameAndAlignment

SWC Description

**Figure 7.6: Example of [MemMap](#page-62-4) configuration for a [MemMapGenericMapping](#page-70-1)**

With the means of the [MemMapGenericMapping](#page-70-1) "CNF\_VAR\_FAST\_INIT" Memory Mapping is configured that all module specific (abstract) memory sections referring to [SwAddrMethod](#page-96-1) "VAR\_FAST\_INIT" are using the [MemMapAddressingModeSet](#page-63-1) "VAR\_NEAR\_INIT". [MemMapAddressingModeSet](#page-63-1) "VAR\_NEAR\_INIT" defines the proper statements to start and to stop the mapping of variables with different alignments (in this example 8 and 16) to the specific linker sections by the usage of the

52 of 108 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

sectionInitializationPolicy = init

sectionType = var

MemMap: EcucModuleConfigurationValues

+container

(from MemMap)

+definition

MemMap: EcucModuleDef

[mentSelector](#page-67-2) = 16).

lowerMultiplicity = 0 upperMultiplicity = 1

implementationConfigVariant = VariantPreCompile

CNF\_VAR\_FAST\_INIT: EcucContainerValue definition = MemMapGenericMapping

related Memory Allocation Keywords.

+container

+container

CNF\_DEFAULT: EcucContainerValue definition = MemMapAllocation A

A

+referenceValue

+referenceValue

With this information of the Memory Allocation Header for the BSW can be generated

like:

**Example 7.11**

....

....

#pragma ...

....

#pragma ...

....

#pragma ...

#pragma ...

MemMap Header file Rte\_MemMap.h

#ifdef RTE\_START\_SEC\_VAR\_FAST\_INIT\_8

#undef RTE\_START\_SEC\_VAR\_FAST\_INIT\_8

#undef RTE\_STOP\_SEC\_VAR\_FAST\_INIT\_8

#undef RTE\_START\_SEC\_VAR\_FAST\_INIT\_16

#undef RTE\_STOP\_SEC\_VAR\_FAST\_INIT\_16

 #ifdef RTE\_START\_SEC\_VAR\_FAST\_INIT\_TASK\_BUF\_8 #pragma section nearbss "data\_near\_fast\_8" #pragma section neardata "data\_near\_fast\_8"

#undef RTE\_START\_SEC\_VAR\_FAST\_INIT\_TASK\_BUF\_8

#undef RTE\_STOP\_SEC\_VAR\_FAST\_INIT\_TASK\_BUF\_8

#undef RTE\_START\_SEC\_VAR\_FAST\_INIT\_TASK\_BUF\_16

#undef RTE\_STOP\_SEC\_VAR\_FAST\_INIT\_TASK\_BUF\_16

53 of 108 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

#ifdef RTE\_STOP\_SEC\_VAR\_FAST\_INIT\_TASK\_BUF\_16

 #ifdef RTE\_START\_SEC\_VAR\_FAST\_INIT\_TASK\_BUF\_16 #pragma section nearbss "data\_near\_fast\_16" #pragma section neardata "data\_near\_fast\_16"

#ifdef RTE\_STOP\_SEC\_VAR\_FAST\_INIT\_TASK\_BUF\_8

#ifdef RTE\_START\_SEC\_VAR\_FAST\_INIT\_16

#ifdef RTE\_STOP\_SEC\_VAR\_FAST\_INIT\_16

#pragma section\_code "illegal"

#pragma section\_code "illegal"

#pragma section\_code "illegal"

 #ifdef RTE\_STOP\_SEC\_VAR\_FAST\_INIT\_8 #pragma section\_code "illegal"

 #pragma section nearbss "data\_near\_fast\_8" #pragma section neardata "data\_near\_fast\_8"

 #pragma section nearbss "data\_near\_fast\_16" #pragma section neardata "data\_near\_fast\_16"

<span id="page-53-0"></span>**7.3.3 Code Section in ICC2 cluster**

Memory Allocation Keywords in the MemMap header file:

The following Basic Software Module Description would result in the support of the

54 of 108 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

+implementedEntry

+implementedEntry

+implementedEntry

NvM\_MainFunction: BswSchedulableEntity

NvM\_MainFunction: BswModuleEntry

NvM\_WriteBlock: BswModuleEntry

MemIf\_SetMode: BswModuleEntry

+implementedEntry

+implementedEntry

+executableEntity

+executableEntity

+executableEntity

+entity

+entity

+entity

+implementedEntry

NvM\_WriteBlock: BswCalledEntity

MemIf\_SetMode: BswCalledEntity

+swAddrMethod

+swAddrmethod

CODE\_MEMIF: MemorySection symbol = CODE

CODE\_NVM: MemorySection symbol = CODE

+prefix

**Figure 7.7: Example of BSW Module Description of an ICC2 cluster**

55 of 108 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

+memorySection

+memorySection

+prefix

CODE: SwAddrMethod sectionType = code

+swAddrMethod

-

- 

 

 

+swAddrmethod

+swAddrMethod

 

 

 

 

MemIf: BswSchedulerNamePrefix symbol = MemIf

+schedulerNamePrefix

MEMIF\_PART: SectionNamePrefix symbol = MEMIF

NVM\_PART: SectionNamePrefix symbol = NVM

NvM: BswSchedulerNamePrefix symbol = NvM

+schedulerNamePrefix

+schedulerNamePrefix

+schedulerNamePrefix

+sectionNamePrefix

+sectionNamePrefix

+schedulerNamePrefix

MEM: BswModuleDescription category = BSW\_CLUSTER

> MEM: BswInternalBehavior

+internalBehavior

MEM: BswImplementation

+behavior

MEM: ResourceConsumption

+resourceConsumption

**Example 7.12**

MemMap Header file

<span id="page-55-0"></span>**7.3.4 Callout sections**

<sup>2</sup> ...

<sup>4</sup> ...

<sup>6</sup> ...

<sup>1</sup> #ifdef NVM\_START\_SEC\_CODE

<sup>3</sup> #ifdef NVM\_STOP\_SEC\_CODE

<sup>5</sup> #ifdef MEMIF\_START\_SEC\_CODE

<sup>7</sup> #ifdef MEMIF\_STOP\_SEC\_CODE

Memory Allocation Keywords in the MemMap header file:

The following Basic Software Module Description would result in the support of the

56 of 108 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

CALLOUT\_CODE: SwAddrMethod sectionType = code

+value

:EcucReferenceValue definition = MemMapAddressingModeSelection

+swAddrMethod

+swAddrMethod

:EcucReferenceValue definition = EcucMemoryMappingSwAddrMethodRef

CODE\_INTERNAL: EcucContainerValue definition = MemMapAddressingMode

+value

Com\_TxIpduCallout: BswModuleEntry

Bsw Module Description

+outgoingCallback

+outgoingCallback

+memorySection

+memorySection

Com\_RxIpduCallout: BswModuleEntry

COM\_TXIPDUCALLOUT\_CODE: MemorySection

COM\_RXIPDUCALLOUT\_CODE: MemorySection

MemMap Ecu Configuration Values

+referenceValue

<span id="page-56-0"></span>**Figure 7.8: Example of description and configuration for callout code**

MemMap Header file containing CALLOUT\_CODE examples. These are build according to SEC\_CALLOUT\_CODE\_<CN> where <CN> is derived from BswMod-

57 of 108 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

+subContainer

+referenceValue

COM: BswModuleDescription category = BSW\_MODULE

COM: BswInternalBehavior

+behavior

+internalBehavior

+resourceConsumption

COM: BswImplementation

COM: ResourceConsumption

> CNF\_SEC\_CALLOUT\_CODE: EcucContainerValue definition = MemMapGenericMapping

CODE\_INTERNAL: EcucContainerValue definition = MemMapAddressingModeSet

+container

**Example 7.13**

CNF\_DEFAULT: EcucContainerValue definition = MemMapAllocation A

MemMap: EcucModuleConfigurationValues implementationConfigVariant = VariantPreCompile

+container

+subContainer

A

uleEntry.ShortName defined on [Figure](#page-56-0) [7.8.](#page-56-0)

<sup>2</sup> 2 ...

<sup>4</sup> 4 ...

<sup>6</sup> 6 ...

configure the [MemMap](#page-62-4) module.

<span id="page-57-0"></span>**7.3.5 Allocatable Memory Parts**

<sup>1</sup> 1 #ifdef COM\_START\_SEC\_CALLOUT\_CODE\_COM\_TXIPDUCALLOUT

<sup>3</sup> 3 #ifdef COM\_STOP\_SEC\_CALLOUT\_CODE\_COM\_TXIPDUCALLOUT

<sup>5</sup> 5 #ifdef COM\_START\_SEC\_CALLOUT\_CODE\_COM\_RXIPDUCALLOUT

<sup>7</sup> 7 #ifdef COM\_STOP\_SEC\_CALLOUT\_CODE\_COM\_RXIPDUCALLOUT

Nevertheless both memory sections are implemented identical since both are referencing the identical [SwAddrMethod](#page-96-1) and the [MemMapGenericMapping](#page-70-1) is used to

The following example shows an Adc driver which is internally split into an interface part and a kernel part. Usually the kernel part is allocated to memory with high performance for the micro controller core handling the interrupts. In opposite the interface part is usually allocated to memory with a good average performance for all micro controller cores using the Adc module. The shown configuration would result in the support of

58 of 108 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

following Memory Allocation Keywords in the Adc\_MemMap.h header file:

Adc: BswModuleDescription category = BSW\_MODULE

BswInternalBehavior

+internalBehavior

Adc: BswImplementation

rcAdc:

+resourceConsumption

**Example 7.14**

Adc\_MemMap.h header file

+behavior

Adc\_ReadGroup:

Adc\_IsrGroupScanCompleted: BswInterruptEntity

symbol = CODE\_QM\_LOCAL

+prefix

ADC\_USERIF: SectionNamePrefix

VAR\_INIT\_QM\_GLOBAL\_8: MemorySection symbol = VAR\_INIT\_QM\_GLOBAL\_8

+prefix

VAR\_INIT\_QM\_GLOBAL: SwAddrMethod

+swAddrmethod

memoryAllocationKeywordPolicy = AddrMethodShortNameAndAlignment

+prefix

symbol = ADC\_USERIF

CODE\_QM\_LOCAL: MemorySection symbol = CODE\_QM\_LOCAL

ADC\_AUTOSCANKERNEL: SectionNamePrefix symbol = ADC\_AUTOSCANKERNEL

+memorySection

VAR\_INIT\_QM\_LOCAL: SwAddrMethod

VAR\_INIT\_QM\_LOCAL\_8: MemorySection symbol = VAR\_INIT\_QM\_LOCAL\_8

+prefix

+swAddrmethod

memoryAllocationKeywordPolicy = AddrMethodShortNameAndAlignment

**Figure 7.9: Example of description and configuration for allocatable memory parts**

59 of 108 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

sectionType = var option = safetyQM,coreLocal

+memorySection

+sectionNamePrefix

sectionType = var option = safetyQM,coreGlobal

+memorySection

+memorySection

BswCalledEntity IbAdc:

+entity

+entity

ResourceConsumption CODE\_QM\_GLOBAL: MemorySection

+memorySection

+sectionNamePrefix

VAR\_INIT\_QM\_LOCAL\_16: MemorySection symbol = VAR\_INIT\_QM\_LOCAL\_16

+swAddrmethod

+swAddrmethod

+prefix

CODE\_QM\_LOCAL: SwAddrMethod sectionType = code option = safetyQM,coreLocal

+swAddrMethod

CODE\_QM\_GLOBAL: SwAddrMethod sectionType = code option = safetyQM,coreGlobal

+swAddrmethod

+swAddrmethod

+executableEntity

+executableEntity

#ifdef ADC\_USERIF\_START\_SEC\_CODE\_QM\_GLOBAL

#ifdef ADC\_USERIF\_STOP\_SEC\_CODE\_QM\_GLOBAL

#ifdef ADC\_USERIF\_START\_SEC\_VAR\_INIT\_QM\_GLOBAL\_8

#ifdef ADC\_USERIF\_STOP\_SEC\_VAR\_INIT\_QM\_GLOBAL\_8

#ifdef ADC\_AUTOSCANKERNEL\_START\_SEC\_CODE\_QM\_LOCAL

#ifdef ADC\_AUTOSCANKERNEL\_STOP\_SEC\_CODE\_QM\_LOCAL

#ifdef ADC\_AUTOSCANKERNEL\_START\_SEC\_VAR\_INIT\_QM\_LOCAL\_8

#ifdef ADC\_AUTOSCANKERNEL\_STOP\_SEC\_VAR\_INIT\_QM\_LOCAL\_8

#ifdef ADC\_AUTOSCANKERNEL\_START\_SEC\_VAR\_INIT\_QM\_LOCAL\_16

#ifdef ADC\_AUTOSCANKERNEL\_STOP\_SEC\_VAR\_INIT\_QM\_LOCAL\_16

Nevertheless both memory sections are implemented identical since both are referencing the identical [SwAddrMethod](#page-96-1) and the [MemMapGenericMapping](#page-70-1) is used to

60 of 108 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

...

...

...

...

...

...

...

...

...

configure the [MemMap](#page-62-4) module.

<span id="page-60-0"></span>**8 API specification**

61 of 108 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

Not applicable.

<span id="page-61-0"></span>**9 Sequence diagrams**

62 of 108 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

Not applicable.

<span id="page-62-0"></span>**10 Configuration specification**

<span id="page-62-1"></span>**10.1 How to read this chapter**

SWS\_BSWGeneral [\[2\]](#page-9-3).

<span id="page-62-3"></span>**10.2.1 MemMap**

**Included Containers**

[MemMap](#page-62-4).

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification [section](#page-62-1) [10.1](#page-62-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-62-2) specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in

The following chapters summarize all configuration parameters. The detailed meanings

[MemMapAddressingModeSet](#page-63-1) 0..\* Defines a set of addressing modes which might apply to a Sw

[MemMapAllocation](#page-68-1) 0..\* Defines which MemorySection of a BSW Module or a Software

63 of 108 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

<span id="page-62-4"></span>AddrMethod.

ModeSet.

GenericMapping.

Component is implemented with which MemMapAddressing

This can either be specified for a set of MemorySections which refer to an identical SwAddrMethod (MemMapGenericMapping) or for individual MemorySections (MemMapSectionSpecific Mapping). If both are defined for the same MemorySection the MemMapSectionSpecificMapping overrules the MemMap

intend to leave [section](#page-62-1) [10.1](#page-62-1) in the specification to guarantee comprehension.

Chapter [10.3](#page-73-1) specifies published information of the module [MemMap](#page-62-4).

<span id="page-62-2"></span>**10.2 Containers and configuration parameters**

of the parameters describe [chapter](#page-23-0) [7](#page-23-0) [Functional specification.](#page-23-0)

**Description** Configuration of the Memory Mapping module.

**Container Name Multiplicity Scope / Dependency**

**SWS Item [ECUC\_MemMap\_00001]**

**Supported Config Variants** VARIANT-PRE-COMPILE

**Module Name** MemMap

**Post-Build Variant Support** false

MemMapAddressingModeSet: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+container

+container

<span id="page-63-1"></span>**Figure 10.1: Overview about MemMap**

**Description** Defines a set of addressing modes which might apply to a SwAddrMethod.

SupportedAddressMethodOption's

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

64 of 108 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

**Description** This constrains the usage of this addressing mode set for Generic Mappings to swAddr

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

The attribute option of a swAddrMethod mapped via MemMapGenericMapping to this MemMapAddressingModeSet shall be equal to one of the configured MemMap

MemMapAllocation: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

MemMap: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-63-0"></span>**10.2.2 MemMapAddressingModeSet**

**Parent Container** [MemMap](#page-62-4)

**Multiplicity** 0..\*

**Default value** –

**Multiplicity Configuration Class**

**Value Configuration Class**

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Configuration Parameters**

**SWS Item [ECUC\_MemMap\_00002] Container Name** MemMapAddressingModeSet

**SWS Item [ECUC\_MemMap\_00009]**

**Type** EcucStringParamDef

**Regular Expression** [a-zA-Z]([a-zA-Z0-9]|\_[a-zA-Z0-9])\*\_?

**Parent Container** [MemMapAddressingModeSet](#page-63-1)

**Parameter Name** MemMapSupportedAddressingMethodOption

Methods.

The Memory Allocation Keyword is build with the short name of the SwAddrMethod. This is the default value if the atttribute does not exist in the

The Memory Allocation Keyword is build with the the short name of the SwAddrMethod and the alignment attribute of the MemorySection. This requests a separation of objects in memory dependent from the alignment and is not applicable for RunnableEntitys and Bsw

**SWS Item [ECUC\_MemMap\_00017]**

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity** 0..\*

**Type** EcucStringParamDef

**SWS Item [ECUC\_MemMap\_00008]**

**Parent Container** [MemMapAddressingModeSet](#page-63-1)

**Parameter Name** MemMapSupportedSectionInitializationPolicy

Methods.

MemorySections.

• INIT • CLEARED

• POWER-ON-CLEARED

and will be removed in one of the next releases.

XML schema to ensure backward compatibility.

5

65 of 108 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range**

**Parent Container** [MemMapAddressingModeSet](#page-63-1)

**Type** EcucEnumerationParamDef

**Parameter Name** MemMapSupportedMemoryAllocationKeywordPolicy

MEMMAP\_ALLOCATION\_ KEYWORD\_POLICY\_ADDR\_ METHOD\_SHORT\_NAME

MEMMAP\_ALLOCATION\_ KEYWORD\_POLICY\_ADDR\_ METHOD\_SHORT\_NAME\_AND\_

ALIGNMENT

Methods.

**Description** This constrains the usage of this addressing mode set for Generic Mappings to swAddr

The attribute MemoryAllocationKeywordPolicy of a swAddrMethod mapped via Mem MapGenericMapping to this MemMapAddressingModeSet shall be equal to one of the

SwAddrMethod.

SchedulableEntitys.

The sectionIntializationPolicy attribute value of a swAddrMethod mapped via MemMap GenericMapping to this MemMapAddressingModeSet shall be equal to one of the

Please note that SectionInitializationPolicyType describes the intended initialization of

The following values are standardized in AUTOSAR Methodology (see chapter 7.2.1):

Note: The values NO-INIT and POWER-ON-INIT are still supported but deprecated

Note: The values are defined similar to the representation of enumeration types in the

configured MemMapSupportedMemoryAllocationKeywordPolicy's

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** This constrains the usage of this addressing mode set for Generic Mappings to swAddr

configured MemMapSupportedSectionIntializationPolicy's.

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

MEMMAP\_SECTION\_TYPE\_

MEMMAP\_SECTION\_TYPE\_

MEMMAP\_SECTION\_TYPE\_

MEMMAP\_SECTION\_TYPE\_

MEMMAP\_SECTION\_TYPE\_ EXCLUDE\_FROM\_FLASH

MEMMAP\_SECTION\_TYPE\_

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

66 of 108 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

**Description** This constrains the usage of this addressing mode set for Generic Mappings to swAddr

to one of the configured MemMapSupportedSectionType's.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

The attribute sectionType of a swAddrMethod mapped via MemMapGenericMapping or MemMapSectionSpecificMapping to this MemMapAddressingModeSet shall be equal

ECU-functions.

the executable.

To be used for calibratable constants of

To be used for mapping code to application block, boot block, external flash etc.

Constants with attributes that show that they reside in one segment for module configuration.

Values existing in the ECU but not dropped down in the binary file. No upload should be needed to obtain access to the ECU data. The ECU will never be touched by the instrumentation tool, with the exception of upload. These are memory areas which are not overwritten by downloading

To be used for global or static variables. The expected initialization is specified with the attribute sectionInitializationPolicy.

To be used for global or static constants.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: ECU

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**Range**

**SWS Item [ECUC\_MemMap\_00007] Parameter Name** MemMapSupportedSectionType **Parent Container** [MemMapAddressingModeSet](#page-63-1)

**Type** EcucEnumerationParamDef

Methods.

CAL\_PRM

CONFIG\_DATA

CODE

CONST

VAR

**Value Configuration Class**

Software Component Template, BSW Module Description Template, Generic Structure Template

> «enumeration» MemorySectionType

«primitive» SectionInitializationPolicyType

«primitive» Identifier + blueprintValue: String [0..1] + namePattern: String [0..1]

«enumeration» MemoryAllocationKeywordPolicyType

 addrMethodShortName addrMethodShortNameAndAlignment

implementing the start and the stop of a section.

 var code const calprm configData excludeFromFlash calibrationVariables varFast varNoInit varPowerOnInit calibrationOffline calibrationOnline userDefined

MemMapAddressingModeStart: EcucMultilineStringParamDef

MemMapAddressingModeStop: EcucMultilineStringParamDef

MemMapAlignmentSelector: EcucStringParamDef

regularExpression = [1-9][0-9]\*|0x[0-9a-f]\*|0[0-7]\*|0b[0-1]\*|UNSPECIFIED|UNKNOWN|BOOLEAN|PTR

Generic Structure Template

«primitive» AlignmentType tags

xml.xsd.pattern = [1-9][0-9]\*|0[xX][0-9a-fA-F]\*|0[bB][0-1]+|0[0-7]\*|UNSPECIFIED|UNKNOWN|BOOLEAN|PTR

upperMultiplicity = 1 lowerMultiplicity = 1

upperMultiplicity = 1 lowerMultiplicity = 1

upperMultiplicity = \* lowerMultiplicity = 1

xml.xsd.type = string

xml.xsd.customType = ALIGNMENT-TYPE

**Figure 10.2: Overview about MemMapAddressingModeSet**

67 of 108 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

**Included Containers**

MemMapAddressingModeSet: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

MemMapAddressingMode: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

**Container Name Multiplicity Scope / Dependency**

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

[MemMapAddressingMode](#page-67-1) 1..\* Defines a addressing mode with a set of #pragma statements

MemMapSupportedSectionType: EcucEnumerationParamDef

MemMapSupportedSectionInitializationPolicy: EcucStringParamDef

MemMapSupportedAddressingMethodOption: EcucStringParamDef

regularExpression = [a-zA-Z]([a-zA-Z0-9]|\_[a-zA-Z0-9])\*\_?

MemMapSupportedMemoryAllocationKeywordPolicy: EcucEnumerationParamDef

upperMultiplicity = \* lowerMultiplicity = 0

upperMultiplicity = \* lowerMultiplicity = 0

upperMultiplicity = \* lowerMultiplicity = 0

upperMultiplicity = \* lowerMultiplicity = 0

<span id="page-67-0"></span>**10.2.3 MemMapAddressingMode**

**Configuration Parameters**

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1..\*

**Value Configuration Class**

**Scope / Dependency** scope: local

**Value Configuration Class**

**SWS Item [ECUC\_MemMap\_00003] Container Name** MemMapAddressingMode **Parent Container** [MemMapAddressingModeSet](#page-63-1)

**SWS Item [ECUC\_MemMap\_00004] Parameter Name** MemMapAddressingModeStart **Parent Container** [MemMapAddressingMode](#page-67-1)

**Type** EcucMultilineStringParamDef

**SWS Item [ECUC\_MemMap\_00005] Parameter Name** MemMapAddressingModeStop **Parent Container** [MemMapAddressingMode](#page-67-1)

**Type** EcucMultilineStringParamDef

**SWS Item [ECUC\_MemMap\_00006] Parameter Name** MemMapAlignmentSelector **Parent Container** [MemMapAddressingMode](#page-67-1)

**Description** Defines a addressing mode with a set of #pragma statements implementing the start

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-67-1"></span>and the stop of a section.

**Description** Defines a set of #pragma statements implementing the start of a section.

**Link time** –

**Post-build time** –

**Description** Defines a set of #pragma statements implementing the start of a section.

**Link time** –

**Post-build time** –

**Description** Defines a the alignments for which the MemMapAddressingMode applies. The to be

alignments, e.g. "8" bit and "UNSPECIFIED".

5

68 of 108 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

and the stop of a section.

<span id="page-67-2"></span>used alignment is defined in the alignment attribute of the MemorySection. If the Mem MapAlignmentSelector fits to alignment attribute of the MemorySection the set of #pragmas of the related MemMapAddressingMode shall be used to implement the start

Please note that the same MemMapAddressingMode can be applicable for several

4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Regular Expression** [1-9][0-9]\*|0x[0-9a-f]\*|0[0-7]\*|0b[0-1]\*|UNSPECIFIED|UNKNOWN|BOOLEAN|PTR

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Defines which MemorySection of a BSW Module or a Software Component is

<span id="page-68-1"></span>implemented with which MemMapAddressingModeSet.

[MemMapGenericMapping](#page-70-1) 0..\* Defines which SwAddrMethod is implemented with which Mem

Option's.

GenericMappings.

[MemMapMappingSelector](#page-73-2) 0..\* The container holds a section criteria reusable for MemMap

5

69 of 108 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

MapSectionSpecificMapping overrules the MemMapGenericMapping.

MapAddressingModeSet.

This can either be specified for a set of MemorySections which refer to an identical Sw AddrMethod (MemMapGenericMapping) or for individual MemorySections (MemMap SectionSpecificMapping). If both are defined for the same MemorySection the Mem

> The pragmas for the implementation of the MemorySelector Keywords are taken from the MemMapAddressingModeStart and MemMapAddressingModeStop parameters of the MemMap

That this mapping becomes valid requires matching MemMap SupportedSectionType's, MemMapSupportedSection

InitializationPolicy's and MemMapSupportedAddressingMethod

The MemMapGenericMapping applies only if it is not overruled

AddressingModeSet for the individual alignments.

by an MemMapSectionSpecificMapping

**Type** EcucStringParamDef

**Default value** –

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**Configuration Parameters**

**Included Containers**

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_MemMap\_00010] Container Name** MemMapAllocation

**Container Name Multiplicity Scope / Dependency**

<span id="page-68-0"></span>**10.2.4 MemMapAllocation**

**Parent Container** [MemMap](#page-62-4)

Component is implemented with which MemMapAddressing

The pragmas for the implementation of the MemorySelector Keywords are taken from the MemMapAddressingModeStart and MemMapAddressingModeStop parameters of the MemMap AddressingModeSet for the specific alignment of the Memory

The MemMapSectionSpecificMapping precedes a mapping

defined by MemMapGenericMapping.

4

[MemMapSectionSpecificMapping](#page-72-1) 0..\* Defines which MemorySection of a BSW Module or a Software

ModeSet.

Section.

70 of 108 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

**Container Name Multiplicity Scope / Dependency**

**Included Containers**

MemMapAddressingModeSetRef: EcucReferenceDef

MemMapSwAddressMethodRef: EcucForeignReferenceDef

destinationType = SW-ADDR-METHOD

MemMapAddressingModeSetRef: EcucReferenceDef

MemMapMemorySectionRef: EcucForeignReferenceDef

destinationType = MEMORY-SECTION

upperMultiplicity = 1 lowerMultiplicity = 1

upperMultiplicity = 1 lowerMultiplicity = 1

upperMultiplicity = 1 lowerMultiplicity = 1

MemMapMappingSelectorRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

MemMapAllocation: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

MemMapGenericMapping: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

MemMapSectionSpecificMapping: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

+subContainer

+subContainer

<span id="page-70-0"></span>**10.2.5 MemMapGenericMapping**

**SWS Item [ECUC\_MemMap\_00011] Container Name** MemMapGenericMapping **Parent Container** [MemMapAllocation](#page-68-1)

MemMapMappingSelector: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**Figure 10.3: Overview about MemMapAllocation**

<span id="page-70-1"></span>5

71 of 108 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

+ option: Identifier [0..\*]

+ sectionType: MemorySectionType [0..1]

+reference

+reference

+reference

+reference

+reference

AUTOSAR CP R22-11

ARElement AtpBlueprint AtpBlueprintable

+swAddrmethod 0..1

Identifiable

MemorySection

MemMapPrefixSelector: EcucStringParamDef lowerMultiplicity = 0 upperMultiplicity = 1

SwAddrMethod + memoryAllocationKeywordPolicy: MemoryAllocationKeywordPolicyType [0..1]

upperMultiplicity = 1 lowerMultiplicity = 1

+ sectionInitializationPolicy: SectionInitializationPolicyType [0..1]

+ alignment: AlignmentType [0..1] + memClassSymbol: CIdentifier [0..1] + option: Identifier [0..\*] + size: PositiveInteger [0..1] + symbol: Identifier [0..1]

+destination

+parameter

4 **Description** Defines which SwAddrMethod is implemented with which MemMapAddressingMode

**Description** Reference to the MemMapAddressingModeSet which applies to the MemMapGeneric

**Link time** –

**Post-build time** –

**Description** Reference to a MemMapPrefixSelector. The owning MemMapGenericMapping is only

**Link time** –

**Post-build time** –

**Description** Reference to the SwAddrMethod which applies to the MemMapGenericMapping.

**Link time** –

**Post-build time** –

5

72 of 108 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

effective for those memories where the MemMapMappingSelector matches.

**Pre-compile time** X All Variants

the MemMapAddressingModeSet for the individual alignments.

The pragmas for the implementation of the MemorySelectorKeywords are taken from the MemMapAddressingModeStart and MemMapAddressingModeStop parameters of

That this mapping becomes valid requires matching MemMapSupportedSectionType's, MemMapSupportedSectionInitializationPolicy's and MemMapSupportedAddressing

The MemMapGenericMapping applies only if it is not overruled by an MemMapSection

Set.

**SWS Item [ECUC\_MemMap\_00012] Parameter Name** MemMapAddressingModeSetRef **Parent Container** [MemMapGenericMapping](#page-70-1)

**Configuration Parameters**

**Value Configuration Class**

**Multiplicity** 1

**Post-Build Variant Value** false

**Multiplicity** 0..1

**Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_MemMap\_00013] Parameter Name** MemMapSwAddressMethodRef **Parent Container** [MemMapGenericMapping](#page-70-1)

**Value Configuration Class**

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_MemMap\_00023] Parameter Name** MemMapMappingSelectorRef **Parent Container** [MemMapGenericMapping](#page-70-1)

**Type** Reference to [MemMapMappingSelector](#page-73-2)

**Type** Foreign reference to SW-ADDR-METHOD

MethodOption's.

SpecificMapping

Mapping.

**Type** Reference to [MemMapAddressingModeSet](#page-63-1)

4

**Description** Defines which MemorySection of a BSW Module or a Software Component is

GenericMapping.

SectionSpecificMapping.

**Type** Reference to [MemMapAddressingModeSet](#page-63-1)

Mapping.

**Type** Foreign reference to MEMORY-SECTION

<span id="page-72-1"></span>implemented with which MemMapAddressingModeSet.

**Description** Reference to the MemMapAddressingModeSet which applies to the MemMapModule

**Link time** –

**Post-build time** –

**Description** Reference to the MemorySection which applies to the MemMapSectionSpecific

**Link time** –

**Post-build time** –

73 of 108 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

The pragmas for the implementation of the MemorySelectorKeywords are taken from the MemMapAddressingModeStart and MemMapAddressingModeStop parameters of the MemMapAddressingModeSet for the specific alignment of the MemorySection. The MemMapSectionSpecificMapping precedes a mapping defined by MemMap

**Scope / Dependency** scope: ECU

<span id="page-72-0"></span>**10.2.6 MemMapSectionSpecificMapping**

**SWS Item [ECUC\_MemMap\_00014] Container Name** MemMapSectionSpecificMapping

**SWS Item [ECUC\_MemMap\_00015] Parameter Name** MemMapAddressingModeSetRef **Parent Container** [MemMapSectionSpecificMapping](#page-72-1)

**Parent Container** [MemMapAllocation](#page-68-1)

**No Included Containers**

**Configuration Parameters**

**Value Configuration Class**

**Multiplicity** 1

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_MemMap\_00016] Parameter Name** MemMapMemorySectionRef **Parent Container** [MemMapSectionSpecificMapping](#page-72-1)

<span id="page-73-0"></span>**10.2.7 MemMapMappingSelector**

**Configuration Parameters**

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Value** false

**Value Configuration Class**

**No Included Containers**

**Type** EcucStringParamDef

**Scope / Dependency** scope: ECU

<span id="page-73-1"></span>**10.3 Published Information**

**SWS Item [ECUC\_MemMap\_00021] Container Name** MemMapMappingSelector **Parent Container** [MemMapAllocation](#page-68-1)

**SWS Item [ECUC\_MemMap\_00022] Parameter Name** MemMapPrefixSelector **Parent Container** [MemMapMappingSelector](#page-73-2)

**Description** The container holds a section criteria reusable for MemMapGenericMappings.

**Description** The parameter MemMapPrefixSelector defines a regular expression which shall be

memory allocation keyword matches the regular expression.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

For details refer to the chapter 10.3 Published Information in SWS\_BSWGeneral [\[2\]](#page-9-3).

74 of 108 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

<span id="page-73-2"></span>applied to the <PREFIX> part of the memory allocation keywords. The mapping using this selector is only effective for those memories where the <PREFIX> part of the

Note: This is in particular intended the restrict the usage of of a MemMapAddressing ModeSet for a sub set of BSW Modules or Software Components or a subset of allocatable memory parts inside BSW Modules or Software Components.

This chapter does not contain requirements. It just gives an overview to used keywords and their syntax within different compilers. This analysis is required for a correct and complete specification of methods and keywords and is based on the documents [\[8\]](#page-9-9),

Compiler analysis for starting/stopping a memory section for variables:

#pragma section {name} #pragma section {}

#pragma section {[name]}

Metrowerks, S12X #pragma DATA\_SEG (<Modif> <Name> | "DEFAULT")

#pragma combine mem=ctype #pragma align mem=atype

#pragma default\_attributes

atype is one of the following align types:

ctype is one of the following combine types:

75 of 108 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

#pragma noclear

#pragma clear

B Byte alignment W Word alignment P Page alignment S Segment alignment C PEC addressable I IRAM addressable

L private ('Local')

P Public C Common G Global S Sysstack

<Modif>: Some of the following strings may be used:

Pragma shall be used in definition and declaration.

Non Initialized variables:

#pragma section []

SHORT, \_\_SHORT\_SEG, DIRECT, \_\_DIRECT\_SEG, NEAR, \_\_NEAR\_SEG, FAR, \_\_FAR\_SEG, DPAGE, \_\_DPAGE\_SEG, RPAGE, \_\_RPAGE\_SEG

<span id="page-74-0"></span>**11 Analysis**

[\[9\]](#page-9-10), [\[10\]](#page-9-11), [\[11\]](#page-9-12) and [\[12\]](#page-9-13).

<span id="page-74-1"></span>**11.1 Memory allocation of variables**

Tasking, ST10 #pragma class mem=name

**Compiler Required syntax** Cosmic, S12X Initialized variables:

**Compiler Required syntax**

Tasking, TC1796 #pragma pack 0 / 2

GreenHills, V850 #pragma align (n)

U Usrstack

#pragma noclear #pragma clear

#pragma alignvar (n)

ADS, ST30 #pragma arm section [sort\_type[[=]"name"]] [,sort\_type="name"]\* sort\_type="rwdata, zidata Alignment control via key words: \_\_packed, \_\_align()

> [address\_mode] [access] #pragma section class\_name Pragma shall be used before declaration.

class\_name for variables: BSS, DATA, SDATA

<span id="page-75-0"></span>**11.2 Memory allocation of constant variables**

PPAGE, \_\_PPAGE\_SEG, GPAGE, \_\_GPAGE\_SEG,

**Compiler Required syntax** Cosmic, S12X Initialized variables:

Section Keyword:

A address Absolute section AT constant address

Packing of structs. Shall be visible at type declaration

data, sdata, tdata, zdata, bss, sbss, zbss

(decimal, octal or hexadecimal number)

#pragma section type "string"

#pragma for\_extern\_data\_use\_memory #pragma for\_initialized\_data\_use\_memory #pragma for\_uninitialized\_data\_use\_memory

#pragma ghs section sect="name" #pragma ghs section sect =default

DIABDATA, MPC5554 #pragma section class\_name [init\_name] [uninit\_name]

**Table 11.1: Memory allocation of variables**

Compiler analysis for starting/stopping a memory section for constant variables:

#pragma section const {name} #pragma section const {} Metrowerks, S12X #pragma CONST\_SEG (<Modif> <Name> | "DEFAULT")

<Modif>: Some of the following strings may be used:

Pragma shall be used in definition and declaration.

76 of 108 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

**Compiler Required syntax**

Tasking, ST10 #pragma class mem=name

B Byte alignment W Word alignment P Page alignment S Segment alignment C PEC addressable I IRAM addressable

L private ('Local')

GreenHills, V850 #pragma ghs section sect="name"

Section Keyword:

P Public C Common G Global S Sysstack U Usrstack

Tasking, TC1796 #pragma pack 0 / 2

#pragma align mem=atype #pragma combine mem=ctype #pragma default\_attributes

atype is one of the following align types:

ctype is one of the following combine types:

A address Absolute section AT constant address

#pragma for\_constant\_data\_use\_memory

[uninit\_name] [address\_mode] [access]

**Table 11.2: Memory allocation of constant variables**

77 of 108 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

#pragma ghs section sect =default

Packing of structs. Shall be visible at type declaration

(decimal, octal or hexadecimal number)

#pragma section type "string"

rodata, rozdata, rosdata ADS, ST30 #pragma arm section [sort\_type[[=]"name"]] [,sort\_type="name"]\* sort\_type="rodata

Alignment control via key words: \_\_packed, \_\_align() DIABDATA, MPC5554 #pragma section class\_name [init\_name]

> #pragma section class\_name Pragma shall be used before declaration.

class\_name for constant variables:

CONST, SCONST, STRING

<span id="page-77-0"></span>**11.3 Memory allocation of code**

**Compiler Required syntax** Cosmic, S12X Initialized variables:

Tasking, ST10 #pragma class mem=name

L private ('Local')

Tasking, TC1796 #pragma section code "string"

GreenHills, V850 #pragma ghs section sect="name"

P Public C Common G Global S Sysstack U Usrstack

Compiler analysis for starting/stopping a memory section for code:

#pragma section ()

DIRECT, \_\_DIRECT\_SEG, NEAR, \_\_NEAR\_SEG, CODE, \_\_CODE\_SEG, FAR, \_\_FAR\_SEG, PPAGE, \_\_PPAGE\_SEG, PIC, \_\_PIC\_SEG,

#pragma section ( name )

Metrowerks, S12X #pragma CODE\_SEG (<Modif> <Name> | "DEFAULT")

#pragma combine mem=ctype #pragma default\_attributes

#pragma section code\_init #pragma section const\_init #pragma section vector\_init #pragma section data\_overlay #pragma section type[=]"name"

#pragma section all

Section Keyword: text

sort\_type="code DIABDATA, MPC5554 #pragma section class\_name [init\_name]

class\_name for code:

CODE

ADS, ST30 #pragma arm section [sort\_type[[=]"name"]] [,sort\_type="name"]\*

> #pragma section class\_name Pragma shall be used before declaration.

<Modif>: Some of the following strings may be used:

Pragma shall be used in definition and declaration.

ctype is one of the following combine types:

A address Absolute section AT constant address

#pragma ghs section sect =default

[uninit\_name] [address\_mode] [access]

**Table 11.3: Memory allocation of code**

78 of 108 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

<span id="page-78-0"></span>**A Appendix**

<span id="page-78-1"></span>**A.1 Referenced Meta Classes**

*Class* **ApplicationSwComponentType**

*[ComponentType](#page-97-0)*

*Class AtomicSwComponentType* (abstract)

*Attribute Type Mult. Kind Note* – – – – –

distributed across multiple ECUs.

<span id="page-78-4"></span>Type, ServiceSwComponentType

*Attribute Type Mult. Kind Note*

*Aggregated by* ARPackage.element

*Aggregated by* ARPackage.element

*Class* **BaseTypeDirectDefinition** *Package* M2::MSR::AsamHdo::BaseTypes

*Base ARObject*, *BaseTypeDefinition Aggregated by BaseType*.baseTypeDefinition

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Note* This BaseType is defined directly (as opposite to a derived BaseType)

*Attribute Type Mult. Kind Note*

*Note* The ApplicationSwComponentType is used to represent the application software. **Tags:**atp.recommendedPackage=SwComponentTypes

*Base ARElement*, *ARObject*, *[AtomicSwComponentType](#page-78-2)*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *Atp*

<span id="page-78-2"></span>**Table A.1: ApplicationSwComponentType**

*Note* An atomic software component is atomic in the sense that it cannot be further decomposed and

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

internalBehavior [SwcInternalBehavior](#page-99-0) 0..1 aggr The SwcInternalBehaviors owned by an AtomicSw

symbolProps SymbolProps 0..1 aggr This represents the SymbolProps for the AtomicSw

**Table A.2: AtomicSwComponentType**

5

79 of 108 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

*[Identifiable](#page-86-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-92-3)*, *[SwComponentType](#page-97-0) Subclasses* [ApplicationSwComponentType,](#page-78-3) ComplexDeviceDriverSwComponentType, EcuAbstractionSwComponent

Type, NvBlockSwComponentType, SensorActuatorSwComponentType, ServiceProxySwComponent

**Tags:**

ComponentType.

**Stereotypes:** atpSplitable

ComponentType can be located in a different physical file.

Therefore the aggregation is <<atpSplitable>>. **Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=internalBehavior.shortName, internal

**Tags:**atp.Splitkey=symbolProps.shortName

Behavior.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

<span id="page-78-3"></span>*Type*, *CollectableElement*, *[Identifiable](#page-86-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-92-3)*, *[Sw](#page-97-0)*

0..1 attr This specifies, how an object of the current BaseType is

**Tags:**xml.sequenceOffset=90

**Tags:**xml.sequenceOffset=70

**Tags:**xml.sequenceOffset=110

shall be interpreted as "unspecified". **Tags:**xml.sequenceOffset=100

a header file. For example

Declaration: "unsigned short"

**Tags:**xml.sequenceOffset=120

typedef unsigned short MyUnsignedInt;

container in bits.

NativeDeclarationString 0..1 attr This attribute describes the declaration of such a base

Results in

Size.

Description and BswBehavior). It is possible to have several different BswImplementations referring to

RevisionLabelString 0..1 attr Version of the AUTOSAR Release on which this

5

80 of 108 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

AUTOSAR.

<span id="page-79-0"></span>**Table A.3: BaseTypeDirectDefinition**

*Note* Contains the implementation specific information in addition to the generic specification (BswModule

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-86-0)*, *[Implementation](#page-87-1)*, *MultilanguageReferrable*,

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswImplementation

**Tags:**atp.recommendedPackage=BswImplementations

MCM systems.

encoded, e.g. in an ECU within a message sequence.

object in bits. E.g. "8" specifies, that the object in question is aligned to a byte while "32" specifies that it is aligned four byte. If the value is set to "0" the meaning

type in the native programming language, primarily in the Programming language C. This can then be used by a code generator to include the necessary declarations into

If the attribute is not defined the referring Implementation DataTypes will not be generated as a typedef by RTE. If a nativeDeclaration type is given it shall fulfill the characteristic given by basetypeEncoding and baseType

This is required to ensure the consistent handling and interpretation by software components, RTE, COM and

implementation is based. The numbering contains three levels (major, minor, revision) which are defined by

BaseType with shortName: "MyUnsignedInt" native

4

baseTypeSize PositiveInteger 0..1 attr Describes the length of the data type specified in the

byteOrder ByteOrderEnum 0..1 attr This attribute specifies the byte order of the base type.

memAlignment PositiveInteger 0..1 attr This attribute describes the alignment of the memory

*Class* **BaseTypeDirectDefinition**

<span id="page-79-1"></span>String

*Class* **BswImplementation**

*Aggregated by* ARPackage.element

arRelease Version

the same BswBehavior.

*PackageableElement*, *[Referrable](#page-92-3)*

*Attribute Type Mult. Kind Note*

BaseTypeEncoding

baseType Encoding

native Declaration

This relation is made as an association because • it follows the pattern of the SWCT

configuration values for this BswImplementation. If the BswImplementation represents a cluster of several modules, more than one EcucModuleConfigurationValues element can be referred (at most one per module), otherwise at most one such element can be referred.

configuration values for this module or module cluster.

on a single ECU, SRS\_BSW\_00347 requires that the names of files, APIs, published parameters and memory allocation keywords are extended by the vendorId and a vendor specific name. This parameter is used to specify the vendor specific name. In total, the implementation specific API name is generated as follows: <Module Name>\_<vendorId>\_ <vendorApiInfix>\_<API name from

E.g. assuming that the vendorId of the implementer is 123 and the implementer chose a vendorApiInfix of "v11r456" an API name Can\_Write defined in the SWS

This attribute is mandatory for all modules with upper multiplicity > 1. It shall not be used for modules with

> • the vendor specific EcucModuleDef used in this BswImplementation if it represents a single

• several EcucModuleDefs used in this Bsw Implementation if it represents a cluster of

• one or no EcucModuleDefs used in this Bsw Implementation if it represents a library

will translate to Can\_123\_v11r456\_Write.

\* ref Reference to the set of preconfigured (i.e. fixed)

**Tags:**xml.roleWrapperElement=true

\* ref Reference to one or more sets of recommended

• since ARElement cannot be splitted, but we want supply the implementation later, the Bsw Implementation is not aggregated in BswBehavior

4

vendorApiInfix Identifier 0..1 attr In driver modules which can be instantiated several times

<span id="page-80-0"></span>**Table A.4: BswImplementation**

*Note* Root element for the description of a single BSW module or BSW cluster. In case it describes a BSW module, the short name of this element equals the name of the BSW module.

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *CollectableElement*, *[Identifiable](#page-86-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-92-3)* 5

81 of 108 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

SWS>.

upper multiplicity =1.

module

modules

**Tags:**xml.roleWrapperElement=true

See also SWS\_BSW\_00102.

behavior BswInternalBehavior 0..1 ref The behavior of this implementation.

EcucModuleDef \* ref Reference to

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswOverview

**Tags:**atp.recommendedPackage=BswModuleDescriptions

*Class* **BswImplementation**

[EcucModule](#page-84-0) [ConfigurationValues](#page-84-0)

<span id="page-80-1"></span>[EcucModule](#page-84-0) [ConfigurationValues](#page-84-0)

preconfigured Configuration

recommended Configuration

vendorSpecific ModuleDef

*Class* **BswModuleDescription**

4

BswModuleDependency \* aggr Describes the dependency to another BSW module.

**Tags:**

**Tags:**

**Tags:**

BswModuleEntry \* ref Specifies an entry provided by this module which can be

**Tags:**

Splitable>>.

Scheduler.

**Tags:**

5

82 of 108 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

**Tags:**

**Stereotypes:** atpSplitable

xml.sequenceOffset=65

**Tags:**xml.sequenceOffset=5

internalBehavior BswInternalBehavior \* aggr The various BswInternalBehaviors associated with a Bsw

moduleId PositiveInteger 0..1 attr Refers to the BSW Module Identifier defined by the

expectedEntry BswModuleEntry \* ref Indicates an entry which is required by this module.

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

Documentation.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

Entry.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

providedEntry / expectedCallback. **Stereotypes:** atpSplitable; atpVariation

xml.sequenceOffset=20

xml.sequenceOffset=6

0..1 aggr This adds a documentation to the BSW module.

atp.Splitkey=bswModuleDependency.shortName, bsw ModuleDependency.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

atp.Splitkey=bswModuleDocumentation, bswModule

Replacement of outgoingCallback / requiredEntry.

atp.Splitkey=expectedEntry.bswModuleEntry, expected

called by other modules. This includes "main" functions, interrupt routines, and callbacks. Replacement of

atp.Splitkey=implementedEntry.bswModuleEntry, implementedEntry.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

ModuleDescription can be distributed over several physical files. Therefore the aggregation is <<atp

AUTOSAR standard. For non-standardized modules, a proprietary identifier can be optionally chosen.

which can be called from another partition or core.This entry is declared locally to this context and will be connected to the requiredClientServerEntry of another or the same module via the configuration of the BSW

atp.Splitkey=providedClientServerEntry.shortName, providedClientServerEntry.variationPoint.shortLabel

atp.Splitkey=internalBehavior.shortName

\* aggr Specifies that this module provides a client server entry

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

xml.sequenceOffset=45

*Class* **BswModuleDescription**

SwComponent Documentation

bswModule Dependency

bswModule Documentation

implemented Entry

providedClient ServerEntry

BswModuleClientServer

Entry

*Aggregated by* ARPackage.element, *AtpClassifier*.atpFeature *Attribute Type Mult. Kind Note*

order to be read from another partition or core.The providedData is declared locally to this context and will be connected to the requiredData of another or the same module via the configuration of the BSW Scheduler.

atp.Splitkey=providedData.shortName, provided

module or cluster. It can be connected to the required ModeGroups of other modules or clusters via the configuration of the BswScheduler. It can also be synchronized with modes provided via ports by an associated ServiceSwComponentType, EcuAbstraction SwComponentType or ComplexDeviceDriverSw

atp.Splitkey=providedModeGroup.shortName, provided

connected to the requiredTriggers of other modules or clusters via the configuration of the BswScheduler. It can also be synchronized with Triggers provided via ports by an associated ServiceSwComponentType, Ecu AbstractionSwComponentType or ComplexDeviceDriver

**Stereotypes:** atpSplitable; atpVariation

Data.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

\* aggr A set of modes which is owned and provided by this

**Stereotypes:** atpSplitable; atpVariation

ModeGroup.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

\* aggr Specifies that this module requires a client server entry

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

Trigger.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

xml.sequenceOffset=35

xml.sequenceOffset=50

atp.Splitkey=releasedTrigger.shortName, released

which can be implemented on another partition or core.This entry is declared locally to this context and will be connected to the providedClientServerEntry of another or the same module via the configuration of the BSW

atp.Splitkey=requiredClientServerEntry.shortName, requiredClientServerEntry.variationPoint.shortLabel

xml.sequenceOffset=55

ComponentType.

xml.sequenceOffset=25

SwComponentType.

**Tags:**

**Tags:**

Scheduler.

**Tags:**

5

83 of 108 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

releasedTrigger Trigger \* aggr A Trigger released by this module or cluster. It can be

4

**Tags:**

<span id="page-82-0"></span>providedData [VariableDataPrototype](#page-106-2) \* aggr Specifies a data prototype provided by this module in

*Class* **BswModuleDescription**

ModeDeclarationGroup

BswModuleClientServer

Entry

Prototype

providedMode Group

requiredClient ServerEntry

to be provided from another partition or core.The required Data is declared locally to this context and will be connected to the providedData of another or the same module via the configuration of the BswScheduler.

**Stereotypes:** atpSplitable; atpVariation

\* aggr Specifies that this module or cluster depends on a certain

**Stereotypes:** atpSplitable; atpVariation

ModeGroup.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

Trigger.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

xml.sequenceOffset=40

0..1 aggr The specified artifact needs to exist.

required.

\* attr Specification for which process step(s) this dependency is

atp.Splitkey=requiredTrigger.shortName, required

Data.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

xml.sequenceOffset=60

xml.sequenceOffset=30

BswScheduler.

BswScheduler.

**Tags:**

**Tags:**

requiredTrigger Trigger \* aggr Specifies that this module or cluster reacts upon an

<span id="page-83-0"></span>**Table A.5: BswModuleDescription**

*Aggregated by [Implementation](#page-87-1)*[.generatedArtifact,](#page-88-1) *[Implementation](#page-87-1)*[.requiredArtifact,](#page-88-0) *[Implementation](#page-87-1)*[.requiredGenerator](#page-88-2)

**Table A.6: DependencyOnArtifact**

84 of 108 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

atp.Splitkey=requiredData.shortName, required

mode group. The requiredModeGroup is local to this context and will be connected to the providedModeGroup of another module or cluster via the configuration of the

atp.Splitkey=requiredModeGroup.shortName, required

external trigger.This requiredTrigger is declared locally to this context and will be connected to the providedTrigger of another module or cluster via the configuration of the

4

<span id="page-83-2"></span>requiredData [VariableDataPrototype](#page-106-2) \* aggr Specifies a data prototype required by this module in oder

**Tags:**

*Class* **BswModuleDescription**

ModeDeclarationGroup

Prototype

*Class* **DependencyOnArtifact**

[Tool](#page-88-2)

<span id="page-83-1"></span>Object

usage DependencyUsage Enum

artifact Descriptor

*Package* M2::AUTOSARTemplates::CommonStructure::Implementation *Note* Dependency on the existence of another artifact, e.g. a library. *Base ARObject*, *[Identifiable](#page-86-0)*, *MultilanguageReferrable*, *[Referrable](#page-92-3)*

*Attribute Type Mult. Kind Note*

AutosarEngineering

requiredMode Group

*Class* **EcucModuleConfigurationValues**

<span id="page-84-0"></span>Infrastructure.

*Element*, *[Referrable](#page-92-3)*

EcucConfiguration VariantEnum

*Attribute Type Mult. Kind Note*

roles:

*Aggregated by* ARPackage.element

implementation ConfigVariant

postBuildVariant

Used

module Description

*Package* M2::AUTOSARTemplates::ECUCDescriptionTemplate

implementation and cannot be changed.

*Note* Head of the configuration of one Module. A Module can be a BSW module as well as the RTE and ECU

As part of the BSW module description, the EcucModuleConfigurationValues element has two different

The recommendedConfiguration contains parameter values recommended by the BSW module vendor.

These two EcucModuleConfigurationValues are used when the base EcucModuleConfigurationValues

configuration.

Point.shortLabel

**Tags:**

based on.

<span id="page-84-1"></span>[BswImplementation](#page-79-0) 0..1 ref Referencing the BSW module description, which this

information.

Boolean 0..1 attr Indicates whether a module implementation has or plans

**Table A.7: EcucModuleConfigurationValues**

85 of 108 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

atpVariation: [RS\_ECUC\_00078] **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=postBuild xml.sequenceOffset=10

specific module configuration. **Tags:**xml.sequenceOffset=-10

0..1 attr Specifies the kind of deliverable this EcucModule

Time, VariantPostBuild.

semantics shall be assumed.

atp.Splitkey=container.shortName, container.variation

ConfigurationValues element. Typically, this is a vendor

Parameter definition to which this values conform to / are

For the Definition of ModuleDef ECUC Parameters the AdminData shall be used to express the semantic changes. The compatibility rules between the definition and value revision labels is up to the module's vendor.

ConfigurationValues element provides. If this element is not used in a particular role (e.g. preconfigured Configuration or recommendedConfiguration) then the value shall be one of VariantPreCompile, VariantLink

EcucModuleConfigurationValues element is configuring. This is optional because the EcucModuleConfiguration Values element is also used to configure the ECU infrastructure (memory map) or Application SW-Cs. However in case the EcucModuleConfigurationValues are used to configure the module, the reference is mandatory in order to fetch module specific "common" published

to have (i.e., introduced at link or post-build time) new post-build variation points. TRUE means yes, FALSE means no. If the attribute is not defined, FALSE

The preconfiguredConfiguration contains values for those parameters which are fixed by the

(as part of the base ECU configuration) is created to fill parameters with initial values.

**Tags:**atp.recommendedPackage=EcucModuleConfigurationValuess

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-86-0)*, *MultilanguageReferrable*, *Packageable*

container EcucContainerValue \* aggr Aggregates all containers that belong to this module

definition EcucModuleDef 0..1 ref Reference to the definition of this EcucModule

ecucDefEdition RevisionLabelString 0..1 attr This is the version info of the ModuleDef ECUC

\* ref References to the configuration of individual software modules that are present on this ECU. atpVariation: [RS\_ECUC\_00079] **Stereotypes:** atpSplitable; atpVariation

> ecucValue.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

Configuration Description.

relevant for the ECU configured with that ECU

development cycle. Categories are such as • SWSRC for source code • SWOBJ for object code • SWHDR for a C-header file

**Tags:**xml.sequenceOffset=20

**Tags:**xml.sequenceOffset=40

**Tags:**xml.sequenceOffset=30

**Tags:**xml.sequenceOffset=10

engineering object.

Further roles need to be defined via Methodology.

Attribute is optional to support a default domain.

that it is modeled as NameToken and not as Identifier

since in ASAM-CC it is also a NameToken.

is stored. This allows to indicate various segments in the repository keeping the engineering objects. The domain may segregate companies, as well as automotive domains. Details need to be defined by the Methodology.

atp.Splitkey=ecucValue.ecucModuleConfigurationValues,

*Class* **EcucValueCollection**

*Aggregated by* ARPackage.element

ecucValue [EcucModule](#page-84-0)

*Package* M2::AUTOSARTemplates::ECUCDescriptionTemplate

*Attribute Type Mult. Kind Note*

<span id="page-85-1"></span>*Element*, *[Referrable](#page-92-3)*

[ConfigurationValues](#page-84-0)

*Class EngineeringObject* (abstract)

*Base ARObject*

*Note* This represents the anchor point of the ECU configuration description. **Tags:**atp.recommendedPackage=EcucValueCollections

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-86-0)*, *MultilanguageReferrable*, *Packageable*

**Tags:**

properties of engineering object are such that the artifact can be found by querying an ASAM catalog file.

ecuExtract System 0..1 ref Represents the extract of the System Configuration that is

**Table A.8: EcucValueCollection**

*Note* This class specifies an engineering object. Usually such an object is represented by a file artifact. The

category NameToken 1 attr This denotes the role of the engineering object in the

domain NameToken 0..1 attr This denotes the domain in which the engineering object

revisionLabel RevisionLabelString \* attr This is a revision label denoting a particular version of the

<span id="page-85-0"></span>shortLabel NameToken 1 attr This is the short name of the engineering object. Note

**Table A.9: EngineeringObject**

86 of 108 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

The engineering object is uniquely identified by domain+category+shortLabel+revisionLabel.

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::EngineeringObject

*Subclasses* AutosarEngineeringObject, BuildEngineeringObject, Graphic

*Attribute Type Mult. Kind Note*

*Class Identifiable* (abstract)

*Base ARObject*, *MultilanguageReferrable*, *[Referrable](#page-92-3)*

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

description. In particular, Identifiables might contain Identifiables.

VariationPointProxy, ViewMap, VlanConfig, WaitPoint

adminData AdminData 0..1 aggr This represents the administrative data for the identifiable

5

87 of 108 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

object.

**Tags:**

**Stereotypes:** atpSplitable

atp.Splitkey=adminData xml.sequenceOffset=-40

*Attribute Type Mult. Kind Note*

*Note* Instances of this class can be referred to by their identifier (within the namespace borders). In addition to

*Subclasses* ARPackage, *AbstractDoIpLogicAddressProps*, *AbstractEvent*, *AbstractImplementationDataTypeElement*,

<span id="page-86-0"></span>this, Identifiables are objects which contribute significantly to the overall structure of an AUTOSAR

*AbstractSecurityEventFilter*, *AbstractSecurityIdsmInstanceFilter*, *AbstractServiceInstance*, AppOsTask ProxyToEcuTaskProxyMapping, ApplicationEndpoint, ApplicationError, ApplicationPartitionToEcuPartition Mapping, AsynchronousServerCallResultPoint, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *Atp Feature*, AutosarOperationArgumentInstance, AutosarVariableInstance, *BinaryManifestAddressable Object*, BinaryManifestItemDefinition, *BinaryManifestResource*, BinaryManifestResourceDefinition, BlockState, BswInternalTriggeringPoint, BswModuleDependency, *BuildActionEntity*, BuildAction Environment, CanTpAddress, CanTpChannel, CanTpNode, Chapter, ClassContentConditional, ClientId Definition, ClientServerOperation, Code, *CollectableElement*, ComManagementMapping, *Comm ConnectorPort*, *CommunicationConnector*, *CommunicationController*, Compiler, ConsistencyNeeds, ConsumedEventGroup, CouplingPort, *CouplingPortStructuralElement*, *CpSoftwareClusterResource*, Cp SoftwareClusterResourceToApplicationPartitionMapping, CpSoftwareClusterToEcuInstanceMapping, Cp SoftwareClusterToResourceMapping, *CryptoServiceMapping*, DataPrototypeGroup, DataTransformation, [DependencyOnArtifact,](#page-83-0) *DiagEventDebounceAlgorithm*, DiagnosticConnectedIndicator, DiagnosticData Element, DiagnosticDebounceAlgorithmProps, DiagnosticFunctionInhibitSource, DiagnosticParameter Element, *DiagnosticRoutineSubfunction*, DltApplication, DltArgument, DltLogChannel, DltMessage, DoIp Interface, DoIpLogicAddress, DoIpRoutingActivation, ECUMapping, *EOCExecutableEntityRefAbstract*, EcuPartition, EcucContainerValue, *EcucDefinitionElement*, EcucDestinationUriDef, EcucEnumeration LiteralDef, EcucQuery, EcucValidationCondition, EndToEndProtection, EthernetWakeupSleepOnDataline Config, EventHandler, ExclusiveArea, *ExecutableEntity*, *ExecutionTime*, FMAttributeDef, FMFeatureMap Assertion, FMFeatureMapCondition, FMFeatureMapElement, FMFeatureRelation, FMFeatureRestriction, FMFeatureSelection, FlatInstanceDescriptor, FlexrayArTpNode, FlexrayTpConnectionControl, FlexrayTp Node, FlexrayTpPduPool, *FrameTriggering*, GeneralParameter, GlobalTimeGateway, *GlobalTimeMaster*, *GlobalTimeSlave*, *HeapUsage*, HwAttributeDef, HwAttributeLiteralDef, HwPin, HwPinGroup, IPSecRule, IPv6ExtHeaderFilterList, ISignalToIPduMapping, ISignalTriggering, *IdentCaption*, InternalTriggeringPoint, J1939SharedAddressCluster, J1939TpNode, Keyword, LifeCycleState, LinScheduleTable, LinTpNode, Linker, MacMulticastGroup, MacSecKayParticipant, McDataInstance, [MemorySection,](#page-90-0) ModeDeclaration, ModeDeclarationMapping, ModeSwitchPoint, NetworkEndpoint, *NmCluster*, NmEcu, *NmNode*, NvBlock Descriptor, *PackageableElement*, ParameterAccess, PduActivationRoutingGroup, PduToFrameMapping, PduTriggering, PerInstanceMemory, *PhysicalChannel*, PortElementToCommunicationResourceMapping, PortGroup, *PortInterfaceMapping*, PossibleErrorReaction, ResourceConsumption, RootSwComposition Prototype, RptComponent, RptContainer, RptExecutableEntity, RptExecutableEntityEvent, RptExecution Context, RptProfile, RptServicePoint, RteEventInCompositionSeparation, RteEventInCompositionToOs TaskProxyMapping, RteEventInSystemSeparation, RteEventInSystemToOsTaskProxyMapping, RunnableEntityGroup, *SdgAttribute*, SdgClass, SecureCommunicationAuthenticationProps, Secure CommunicationFreshnessProps, SecurityEventContextProps, *ServerCallPoint*, *ServiceNeeds*, Signal ServiceTranslationElementProps, SignalServiceTranslationEventProps, SignalServiceTranslationProps, SocketAddress, SomeipTpChannel, *SpecElementReference*, *StackUsage*, StaticSocketConnection, StructuredReq, SwGenericAxisParamType, SwServiceArg, SwcServiceDependency, SwcToApplication PartitionMapping, SwcToEcuMapping, [SwcToImplMapping,](#page-102-0) [SystemMapping,](#page-103-0) TDCpSoftwareCluster Mapping, TDCpSoftwareClusterResourceMapping, TcpOptionFilterList, *TimingClock*, TimingClockSync Accuracy, TimingCondition, *TimingConstraint*, *TimingDescription*, TimingExtensionResource, Timing ModeInstance, TlsCryptoCipherSuite, TlsCryptoCipherSuiteProps, Topic1, TpAddress, TraceableTable, TraceableText, *TracedFailure*, *TransformationProps*, TransformationTechnology, Trigger, VariableAccess,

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

<span id="page-87-0"></span>category CategoryString 0..1 attr The category is a keyword that specializes the semantics

introduction DocumentationBlock 0..1 aggr This represents more information about how the object in

<span id="page-87-1"></span>**Table A.10: Identifiable**

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-86-0)*, *MultilanguageReferrable*, *Packageable*

5

88 of 108 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

uuid String 0..1 attr The purpose of this attribute is to provide a globally

*Class Identifiable* (abstract)

desc MultiLanguageOverview Paragraph

*Class Implementation* (abstract)

*Aggregated by* ARPackage.element

*Element*, *[Referrable](#page-92-3) Subclasses* [BswImplementation,](#page-79-0) [SwcImplementation](#page-98-0)

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::Implementation

*Note* Description of an implementation a single software component or module.

software delivered with this implementation. **Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=buildActionManifest.buildActionManifest, buildActionManifest.variationPoint.shortLabel vh.latestBindingTime=codeGenerationTime

integration of this Implementation by an associated generator tool. Note that this is an optional information since it might not always be in the scope of a single module or component to provide this information.

atp.Splitkey=generatedArtifact.shortName, generated

this implementation. The aggregtion is <<atpSplitable>>

Implementation model, this description will be added later

because in case of an already exisiting BSW

0..1 attr Programming language the implementation was created

in the process, namely at code generation time.

existance of another artifact (e.g. a library). This aggregation of DependencyOnArtifact is subject to variability with the purpose to support variability in the

atp.Splitkey=requiredArtifact.shortName, required

generate additional artifacts during integration. **Stereotypes:** atpSplitable; atpVariation

GeneratorTool.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

implementation might cause different dependencies, e.g.

atp.Splitkey=requiredGeneratorTool.shortName, required

are described within the ResourceConsumption class.

**Tags:**atp.Splitkey=resourceConsumption.shortName

implementations. Different algorithms in the

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

Artifact.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

this implementation.

**Stereotypes:** atpSplitable **Tags:**atp.Splitkey=mcSupport

the number of used libraries.

Artifact.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

been released.

4

codeDescriptor Code \* aggr Specifies the provided implementation code.

compiler Compiler \* aggr Specifies the compiler for which this implementation has

hwElement HwElement \* ref The hardware elements (e.g. the processor) required for

mcSupport McSupportData 0..1 aggr The measurement & calibration support data belonging to

in.

**Tags:**

<span id="page-88-2"></span>[DependencyOnArtifact](#page-83-0) \* aggr Relates this Implementation to a generator tool in order to

ResourceConsumption 0..1 aggr All static and dynamic resources for each implementation

5

89 of 108 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

**Stereotypes:** atpSplitable

**Tags:**

linker Linker \* aggr Specifies the linker for which this implementation has

requiredArtifact [DependencyOnArtifact](#page-83-0) \* aggr Specifies that this Implementation depends on the

BuildActionManifest 0..1 ref A manifest specifying the intended build actions for the

**Tags:**

been released

[DependencyOnArtifact](#page-83-0) \* aggr Relates to an artifact that will be generated during the

**Tags:**

*Class Implementation* (abstract)

buildAction Manifest

<span id="page-88-1"></span>generated Artifact

programming Language

required GeneratorTool

resource Consumption Programminglanguage

<span id="page-88-0"></span>Enum

behavior to be attached to an implementation description (for AUTOSAR Service, ECU Abstraction and Complex Driver Components). It is up to the methodology to define whether this reference has to be set for the Swc- or Bsw

contains three levels (like major, minor, patch), its values

4

swVersion RevisionLabelString 0..1 attr Software version of this implementation. The numbering

<span id="page-89-1"></span>**Table A.11: Implementation**

*Note* Describes a reusable data type on the implementation level. This will typically correspond to a typedef in

*Base ARElement*, *ARObject*, *AbstractImplementationDataType*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*,

*AtpType*, *AutosarDataType*, *CollectableElement*, *[Identifiable](#page-86-0)*, *MultilanguageReferrable*, *Packageable*

String 0..1 attr Specifies the profile which the array will follow in case this

Boolean 0..1 attr This attribute is only valid if the attribute category is set to STRUCTURE.

optional.

type.

**Tags:**

DataType.

definitions.

**Stereotypes:** atpSplitable

symbolProps SymbolProps 0..1 aggr This represents the SymbolProps for the Implementation

**Table A.12: ImplementationDataType**

90 of 108 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

typeEmitter NameToken 0..1 attr This attribute is used to control which part of the

data type is a variable size array.

If set to true, this attribute indicates that the ImplementationDataType has been created with the intention to define at least one element of the structure as

The aggregation of ImplementionDataTypeElement is subject to variability with the purpose to support the conditional existence of elements inside a Implementation

\* aggr Specifies an element of an array, struct, or union data

DataType representing a structure. **Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=subElement.shortName, sub Element.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

**Tags:**atp.Splitkey=symbolProps.shortName

AUTOSAR toolchain is supposed to trigger data type

String 0..1 attr Optional: code generator used.

<span id="page-89-0"></span>vendorId PositiveInteger 0..1 attr Vendor ID of this Implementation according to the

*Package* M2::AUTOSARTemplates::CommonStructure::ImplementationDataTypes

**Tags:**atp.recommendedPackage=ImplementationDataTypes

SwcBswMapping 0..1 ref This allows a mapping between an SWC and a BSW

Implementtion or for both.

are vendor specific.

AUTOSAR vendor list

*Class Implementation* (abstract)

*Class* **ImplementationDataType**

C-code.

*Aggregated by* ARPackage.element

*Element*, *[Referrable](#page-92-3)*

ImplementationData TypeElement

*Attribute Type Mult. Kind Note*

swcBsw Mapping

usedCode Generator

dynamicArray SizeProfile

isStructWith Optional Element

subElement (ordered)

*Enumeration* **MemoryAllocationKeywordPolicyType** *Package* M2::MSR::DataDictionary::AuxillaryObjects

alignment postfix.

MemorySection.

*Literal Description*

*Class* **MemorySection**

where

header files.

*Aggregated by* ResourceConsumption.memorySection

addrMethodShort

addrMethodShort NameAndAlignment

Name

*Aggregated by* [SwAddrMethod.](#page-96-1)[memoryAllocationKeywordPolicy](#page-96-3)

*Note* Enumeration to specify the name pattern of the Memory Allocation Keyword.

default value if the attribute does not exist. **Tags:**atp.EnumerationLiteralIndex=0

**Tags:**atp.EnumerationLiteralIndex=1

<span id="page-90-2"></span>The MemorySection shortNames of referring MemorySections and therefore the belonging Memory Allocation Keywords in the code are build with the shortName of the SwAddrMethod. This is the

<span id="page-90-1"></span>The MemorySection shortNames of referring MemorySections and therefore the belonging Memory Allocation Keywords in the code are build with the shortName of the SwAddrMethod and a variable

Thereby the alignment postfix needs to be consistent with the alignment attribute of the related

be declared by the Implementation Description of the module or component, which actually allocates the memory in its code. This means in case of data prototypes which are allocated by the RTE, that the generated Implementation Description of the RTE shall contain the corresponding MemorySections. The attribute "symbol" (if symbol is missing: "shortName") defines the module or component specific section name used in the code. For details see the document "Specification of Memory Mapping".

• **[<SwAddrMethod shortName>]** is the shortName of the referenced SwAddrMethod

• **[\_<further specialization nominator>]** is an optional infix to indicate the specialization in the case that several MemorySections for different purpose of the same Implementation Description

• **[\_<alignment>]** is the alignment attributes value and is only applicable in the case that the memoryAllocationKeywordPolicy value of the referenced SwAddrMethod is set to addrMethod

MemorySection used to Implement the code of RunnableEntitys and BswSchedulableEntitys shall have a symbol (if missing: shortName) identical to the referred SwAddrMethod to conform to the generated RTE

within this memory section.

Addrmethod is the same.

section. This allows to locate different Executable Entitities in different sections even if the associated Sw

This is applicable to code sections only.

In addition to the section name described above, a prefix is used in the corresponding macro code in order to define a name space. This prefix is by default given by the shortName of the BswModule

Description resp. the SwComponentType. It can be superseded by the prefix attribute.

alignment AlignmentType 0..1 attr The attribute describes the typical alignment of objects

5

91 of 108 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

executableEntity ExecutableEntity \* ref Reference to the ExecutableEntitites located in this

<span id="page-90-0"></span>**Table A.13: MemoryAllocationKeywordPolicyType**

*Note* Provides a description of an abstract memory section used in the Implementation for code or data. It shall

<SwAddrMethod shortName>[\_<further specialization nominator>][\_<alignment>]

referring to the same or equally named SwAddrMethods.

*Package* M2::AUTOSARTemplates::CommonStructure::ResourceConsumption::MemorySectionUsage

Typically the section name is build according the pattern:

ShortNameAndAlignment

*Base ARObject*, *[Identifiable](#page-86-0)*, *MultilanguageReferrable*, *[Referrable](#page-92-3)*

*Attribute Type Mult. Kind Note*

implemented in a way that it either resolves to aninline function or to a standard function depending on

The following two values are standardized (to be used for code sections only and exclusively to each other):

• INLINE - The code section is declared with the

• LOCAL\_INLINE - The code section is declared

with the keyword "static inline". In both cases (INLINE and LOCAL\_INLINE) the inline expansion depends on the compiler. Depending on this, the code section either corresponds to an actual section in memory or is put into the section of the caller.

in the code. The existence of a prefix element supersedes rules for a default prefix (such as the Bsw ModuleDescription's shortName). This allows the user to define several name spaces for memory sections within

the scope of one module, cluster or SWC.

(abstract) memory section is part of an overall SwAddr Method, referred by the upstream declarations (e.g. calibration parameters, data element prototypes, code entities) which share a common addressing strategy. This can be evaluated for the ECU configuration of the build

This association shall always be declared by the Implementation description of the module or component, which allocates the memory in its code. This means in case of data prototypes which are allocated by the RTE, that the software components only declare the grouping of its data prototypes to SwAddrMethods, and the generated Implementation Description of the RTE actually

description. By using this attribute for code generation (instead of the shortName) it is possible to define several different MemorySections having the same name - e.g. symbol = CODE - but using different sectionName

conditions set at a later point in time.

keyword "inline".

4

<span id="page-91-1"></span>prefix [SectionNamePrefix](#page-96-0) 0..1 ref The prefix used to set the memory section's namespace

swAddrmethod [SwAddrMethod](#page-96-1) 0..1 ref This association indicates that this module specific

<span id="page-91-0"></span>symbol Identifier 0..1 attr Defines the section name as explained in the main

<span id="page-91-2"></span>**Table A.14: MemorySection**

*Note* Enumeration to specify the essential nature of the data which can be allocated in a common memory

calibrationVariables This memory section is reserved for "virtual variables" that are computed by an MCD system during a

5

92 of 108 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

class by the means of the AUTOSAR Memory Mapping.

measurement session but do not exist in the ECU memory.

**Tags:**atp.EnumerationLiteralIndex=2

support.

Prefixes.

sets up this association.

size PositiveInteger 0..1 attr The size in bytes of the section.

option Identifier \* attr The service (in AUTOSAR: BswModuleEntry) is

*Class* **MemorySection**

*Enumeration* **MemorySectionType**

*Literal Description*

*Aggregated by* [SwAddrMethod.](#page-96-1)[sectionType](#page-97-1)

*Package* M2::MSR::DataDictionary::AuxillaryObjects

4

*Enumeration* **MemorySectionType**

*Class Referrable* (abstract)

*Base ARObject*

shortName Fragment

calprm To be used for calibratable constants of ECU-functions. **Tags:**atp.EnumerationLiteralIndex=3

**Tags:**atp.EnumerationLiteralIndex=4

**Tags:**atp.EnumerationLiteralIndex=5

**Tags:**atp.EnumerationLiteralIndex=6

**Tags:**atp.EnumerationLiteralIndex=7

**Tags:**atp.EnumerationLiteralIndex=9

sectionInitializationPolicy.

*Attribute Type Mult. Kind Note*

const To be used for global or static constants.

<span id="page-92-1"></span>code To be used for mapping code to application block, boot block, external flash etc.

time "virtual parameters" are allocated in the ECU memory.

parameters) during an offline-calibration session.

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

configData Constants with attributes that show that they reside in one segment for module configuration.

excludeFromFlash This memory section is reserved for "virtual parameters" that are taken for computing the values of

<span id="page-92-2"></span>var To be used for global or static variables. The expected initialization is specified with the attribute

*Note* Instances of this class can be referred to by their identifier (while adhering to namespace borders).

*Subclasses AtpDefinition*, BswDistinguishedPartition, *BswModuleCallPoint*, BswModuleClientServerEntry, Bsw

VariableAccess, CouplingPortTrafficClassAssignment, *DiagnosticEnvModeElement*, EthernetPriority Regeneration, ExclusiveAreaNestingOrder, *HwDescriptionEntity*, *ImplementationProps*, LinSlaveConfig Ident, ModeTransition, *MultilanguageReferrable*, PncMappingIdent, *SingleLanguageReferrable*, SoConI

**Tags:**

ShortNameFragment \* aggr This specifies how the Referrable.shortName is

**Table A.16: Referrable**

93 of 108 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

needs to be unique within its context and is intended for humans but even more for technical reference.

**Stereotypes:** atpIdentityContributor

composed of several shortNameFragments.

xml.enforceMinMultiplicity=true xml.sequenceOffset=-100

**Tags:**xml.sequenceOffset=-90

PduIdentifier, SocketConnectionBundle, TimeSyncServerConfiguration, TpConnectionIdent

<span id="page-92-0"></span>shortName Identifier 1 attr This specifies an identifying shortName for the object. It

<span id="page-92-3"></span>**Table A.15: MemorySectionType**

so-called dependent parameter of an MCD system. Dependent Parameters that are not at the same

Virtual parameters, on the other hand, are not allocated in the ECU memory. Virtual parameters exist in the ECU Hex file for the purpose of being considered (for computing the values of dependent

*Class* **RunnableEntity**

argument (ordered)

asynchronous ServerCall ResultPoint

canBeInvoked Concurrently

dataRead Access

dataReceive PointBy Argument

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior

data reception or operation invocation on a server.

*Referrable*, *[Referrable](#page-92-3)*

RunnableEntity Argument

AsynchronousServer CallResultPoint

*Aggregated by AtpClassifier*.atpFeature, [SwcInternalBehavior.](#page-99-0)[runnable](#page-101-0) *Attribute Type Mult. Kind Note*

*Note* A RunnableEntity represents the smallest code-fragment that is provided by an AtomicSwComponent

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *ExecutableEntity*, *[Identifiable](#page-86-0)*, *Multilanguage*

<span id="page-93-0"></span>Type and are executed under control of the RTE. RunnableEntities are for instance set up to respond to

a RunnableEntity.

implementation.

Point.shortLabel

form of concurrency.

**Tags:**

Boolean 0..1 attr If the value of this attribute is set to "true" the enclosing

VariableAccess \* aggr RunnableEntity has implicit read access to dataElement

**Tags:**

VariableAccess \* aggr RunnableEntity has explicit read access to dataElement

signature.

**Tags:**

5

94 of 108 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

implementation.

PortPrototype.

\* aggr This represents the formal definition of a an argument to

\* aggr The server call result point admits a runnable to fetch the result of an asynchronous server call.

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

The aggregation of AsynchronousServerCallResultPoint is subject to variability with the purpose to support the conditional existence of client server PortPrototypes and the variant existence of server call result points in the

atp.Splitkey=asynchronousServerCallResultPoint.short Name, asynchronousServerCallResultPoint.variation

RunnableEntity can be invoked concurrently (even for one instance of the corresponding AtomicSwComponent Type). This implies that it is the responsibility of the implementation of the RunnableEntity to take care of this

of a sender-receiver PortPrototype or nv data of a nv data

The aggregation of dataReadAccess is subject to variability with the purpose to support the conditional existence of sender receiver ports or the variant existence

atp.Splitkey=dataReadAccess.shortName, dataRead

PortPrototype. The result is passed back to the application by means of an argument in the function

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

The aggregation of dataReceivePointByArgument is subject to variability with the purpose to support the conditional existence of sender receiver PortPrototype or the variant existence of data receive points in the

atp.Splitkey=dataReceivePointByArgument.shortName, dataReceivePointByArgument.variationPoint.shortLabel

of a sender-receiver PortPrototype or nv data of a nv data

of dataReadAccess in the implementation. **Stereotypes:** atpSplitable; atpVariation

Access.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

of a sender-receiver PortPrototype or nv data of a nv data

The result is passed back to the application by means of the return value. The aggregation of dataReceivePointBy Value is subject to variability with the purpose to support the conditional existence of sender receiver ports or the

atp.Splitkey=dataReceivePointByValue.shortName, data ReceivePointByValue.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

of a sender-receiver PortPrototype or nv data of a nv data

The aggregation of dataSendPoint is subject to variability with the purpose to support the conditional existence of sender receiver PortPrototype or the variant existence of

atp.Splitkey=dataSendPoint.shortName, dataSend

The aggregation of dataWriteAccess is subject to variability with the purpose to support the conditional existence of sender receiver ports or the variant existence

atp.Splitkey=dataWriteAccess.shortName, dataWrite

variability with the purpose to support the conditional existence of trigger ports or the variant existence of external triggering points in the implementation.

atp.Splitkey=externalTriggeringPoint.ident.shortName, externalTriggeringPoint.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

atp.Splitkey=internalTriggeringPoint.shortName, internal

variability with the purpose to support the variant existence of internal triggering points in the

of dataWriteAccess in the implementation. **Stereotypes:** atpSplitable; atpVariation

Access.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

TriggeringPoint.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

of a sender-receiver PortPrototype or nv data of a nv data

variant existence of data receive points in the

**Stereotypes:** atpSplitable; atpVariation

data send points in the implementation. **Stereotypes:** atpSplitable; atpVariation

Point.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

4

VariableAccess \* aggr RunnableEntity has explicit read access to dataElement

PortPrototype.

implementation.

PortPrototype.

**Tags:**

**Tags:**

VariableAccess \* aggr RunnableEntity has implicit write access to dataElement

**Tags:**

ExternalTriggeringPoint \* aggr The aggregation of ExternalTriggeringPoint is subject to

**Tags:**

InternalTriggeringPoint \* aggr The aggregation of InternalTriggeringPoint is subject to

**Tags:**

5

95 of 108 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

implementation.

PortPrototype.

dataSendPoint VariableAccess \* aggr RunnableEntity has explicit write access to dataElement

*Class* **RunnableEntity**

dataReceive PointByValue

dataWrite Access

external TriggeringPoint

internal TriggeringPoint

of ModeAccessPoint is subject to variability with the purpose to support the conditional existence of mode ports or the variant existence of mode access points in

atp.Splitkey=modeAccessPoint.ident.shortName, mode

of ModeSwitchPoint is subject to variability with the purpose to support the conditional existence of mode ports or the variant existence of mode switch points in the

atp.Splitkey=modeSwitchPoint.shortName, modeSwitch

RunnableEntity needs read only access to a Parameter DataPrototype which may either be local or within a Port

The aggregation of ParameterAccess is subject to variability with the purpose to support the conditional existence of parameter ports and component local parameters as well as the variant existence of Parameter

atp.Splitkey=parameterAccess.shortName, parameter

RunnableEntity needs read access to a VariableData Prototype in the role of implicitInterRunnableVariable or

The aggregation of readLocalVariable is subject to variability with the purpose to support the conditional existence of implicitInterRunnableVariable and explicit InterRunnableVariable or the variant existence of read LocalVariable (points) in the implementation. **Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=readLocalVariable.shortName, readLocal

aggregation of ServerCallPoint is subject to variability with the purpose to support the conditional existence of client server PortPrototypes or the variant existence of server

atp.Splitkey=serverCallPoint.shortName, serverCall

Access (points) in the implementation. **Stereotypes:** atpSplitable; atpVariation

Access.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

explicitInterRunnableVariable.

Variable.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

call points in the implementation. **Stereotypes:** atpSplitable; atpVariation

Point.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

AccessPoint.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

Point.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

4

ModeAccessPoint \* aggr The runnable has a mode access point. The aggregation

**Tags:**

ModeSwitchPoint \* aggr The runnable has a mode switch point. The aggregation

**Tags:**

ParameterAccess \* aggr The presence of a ParameterAccess implies that a

Prototype.

**Tags:**

VariableAccess \* aggr The presence of a readLocalVariable implies that a

**Tags:**

**Tags:**

5

96 of 108 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

serverCallPoint ServerCallPoint \* aggr The RunnableEntity has a ServerCallPoint. The

implementation.

the implementation.

*Class* **RunnableEntity**

modeAccess Point

modeSwitch Point

parameter Access

readLocal Variable

This is considered the API of the RunnableEntity and is

RunnableEntity needs write access to a VariableData Prototype in the role of implicitInterRunnableVariable or

The aggregation of writtenLocalVariable is subject to variability with the purpose to support the conditional existence of implicitInterRunnableVariable and explicit InterRunnableVariable or the variant existence of written

atp.Splitkey=writtenLocalVariable.shortName, written

(header file) containing the preprocessor implementation

The usage of this link supersedes the usage of a memory mapping header with the default name (derived from the

of memory sections with this prefix.

BswModuleDescription's shortName).

0..1 attr Enumeration to specify the name pattern of the Memory

Allocation Keyword.

LocalVariable (points) in the implementation. **Stereotypes:** atpSplitable; atpVariation

LocalVariable.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

required during the RTE contract phase.

explicitInterRunnableVariable.

4

symbol CIdentifier 0..1 attr The symbol describing this RunnableEntity's entry point.

VariableAccess \* aggr The presence of a writtenLocalVariable implies that a

**Tags:**

<span id="page-96-0"></span>**Table A.17: RunnableEntity**

*Note* A prefix to be used for generated code artifacts defining a memory section name in the source code of

<span id="page-96-2"></span>implementedIn [DependencyOnArtifact](#page-83-0) 0..1 ref Optional reference that allows to Indicate the code artifact

<span id="page-96-1"></span>**Table A.18: SectionNamePrefix**

*Note* Used to assign a common addressing method, e.g. common memory section, to data or code objects.

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *CollectableElement*, *[Identifiable](#page-86-0)*, *Multilanguage*

5

97 of 108 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

These objects could actually live in different modules or components.

**Tags:**atp.recommendedPackage=SwAddrMethods

*Referrable*, *PackageableElement*, *[Referrable](#page-92-3)*

*Attribute Type Mult. Kind Note*

<span id="page-96-3"></span>[MemoryAllocation](#page-90-2) [KeywordPolicyType](#page-90-2)

*Package* M2::AUTOSARTemplates::CommonStructure::ResourceConsumption::MemorySectionUsage

waitPoint WaitPoint \* aggr The WaitPoint associated with the RunnableEntity.

*Class* **RunnableEntity**

*Class* **SectionNamePrefix**

*Class* **SwAddrMethod**

*Aggregated by* ARPackage.element

memory Allocation KeywordPolicy

the using module or SWC. *Base ARObject*, *ImplementationProps*, *[Referrable](#page-92-3) Aggregated by* ResourceConsumption.sectionNamePrefix

*Package* M2::MSR::DataDictionary::AuxillaryObjects

*Attribute Type Mult. Kind Note*

writtenLocal Variable

intended properties of the MemorySection in with the

These properties are handled as to be selected. The

In the Memory Mapping configuration, this option list is used to determine an appropriate MemMapAddressing

(inclusive those which are implementing VariableData Prototypes). Therefore this is an implementation constraint for initialization code of BSW modules (especially RTE) as well as the start-up code which initializes the memory segment to which the AutosarData Prototypes referring to the SwAddrMethod's are later on

If the attribute is not defined it has the identical semantic

intended options are mentioned in the list.

related objects shall be placed.

0..1 attr Specifies the expected initialization of the variables

as the attribute value "INIT"

associated with this addressing method.

ModeSet.

mapped.

4

option Identifier \* attr This attribute introduces the ability to specify further

<span id="page-97-1"></span>sectionType [MemorySectionType](#page-91-2) 0..1 attr Defines the type of memory sections which can be

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *BaseType*, *CollectableElement*, *[Identifiable](#page-86-0)*,

<span id="page-97-0"></span>**Table A.20: SwBaseType**

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *[Identifiable](#page-86-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-92-3) Subclasses [AtomicSwComponentType](#page-78-2)*, CompositionSwComponentType, ParameterSwComponentType

ConsistencyNeeds \* aggr This represents the collection of ConsistencyNeeds

**Tags:**

5

98 of 108 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

owned by the enclosing SwComponentType. **Stereotypes:** atpSplitable; atpVariation

Needs.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

atp.Splitkey=consistencyNeeds.shortName, consistency

<span id="page-97-2"></span>**Table A.19: SwAddrMethod**

*Class* **SwAddrMethod**

*Class* **SwBaseType**

*Aggregated by* ARPackage.element

*Aggregated by* ARPackage.element

consistency Needs

*Package* M2::MSR::AsamHdo::BaseTypes

*Class SwComponentType* (abstract)

*Note* This meta-class represents a base type used within ECU software. **Tags:**atp.recommendedPackage=BaseTypes

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Attribute Type Mult. Kind Note* – – – – –

*Note* Base class for AUTOSAR software components.

*Attribute Type Mult. Kind Note*

*MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-92-3)*

SectionInitialization PolicyType

<span id="page-97-3"></span>section Initialization Policy

The aggregation of PortPrototype is subject to variability with the purpose to support the conditional existence of

atp.Splitkey=port.shortName, port.variationPoint.short

atp.Splitkey=portGroup.shortName, portGroup.variation

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

\* ref Reference to constraints that are valid for this Sw

0..1 aggr This adds a documentation to the SwComponentType. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

xml.sequenceOffset=-10

Implementation.

**Tags:**

5

99 of 108 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

\* aggr Allows a definition of the size of the per-instance memory

objects, in this case PerInstanceMemory. **Stereotypes:** atpSplitable; atpVariation

MemorySize.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

atp.Splitkey=perInstanceMemorySize, perInstance

for this implementation. The aggregation of PerInstance MemorySize is subject to variability with the purpose to support variability in the software components implementations. Typically different algorithms in the implementation are requiring different number of memory

atp.Splitkey=swComponentDocumentation, sw ComponentDocumentation.variationPoint.shortLabel

relevant in the context of referencing SwComponentType.

4

Type can communicate.

PortPrototypes.

**Tags:**

Label

**Tags:**

**Tags:**

unitGroup UnitGroup \* ref This allows for the specification of which UnitGroups are

<span id="page-98-0"></span>**Table A.21: SwComponentType**

*Note* This meta-class represents a specialization of the general Implementation meta-class with respect to the

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-86-0)*, *[Implementation](#page-87-1)*, *MultilanguageReferrable*,

behavior [SwcInternalBehavior](#page-99-0) 0..1 ref The internal behavior implemented by this

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcImplementation

**Tags:**atp.recommendedPackage=SwcImplementations

usage in application software.

*PackageableElement*, *[Referrable](#page-92-3)*

*Attribute Type Mult. Kind Note*

PerInstanceMemory

Point.shortLabel

ComponentType.

port PortPrototype \* aggr The PortPrototypes through which this SwComponent

portGroup PortGroup \* aggr A port group being part of this component.

*Class SwComponentType* (abstract)

SwComponentMapping

Constraints

*Class* **SwcImplementation**

*Aggregated by* ARPackage.element

Size

SwComponent Documentation

swcMapping Constraint

swComponent Documentation

perInstance MemorySize

potentially important at the time of integrating (in particular: linking) the application code with the RTE. The

be available for each instance of the SW-component. This is typically only useful if supportsMultipleInstantiation is set to "true" or if the component defines NVRAM

The aggregation of arTypedPerInstanceMemory is subject to variability with the purpose to support variability in the software component's implementations. Typically different algorithms in the implementation are requiring different

atp.Splitkey=arTypedPerInstanceMemory.shortName, ar TypedPerInstanceMemory.variationPoint.shortLabel

The aggregation of RTEEvent is subject to variability with the purpose to support the conditional existence of RTE events. Note: the number of RTE events might vary due to the conditional existence of PortPrototypes using Data ReceivedEvents or due to different scheduling needs of

atp.Splitkey=event.shortName, event.variationPoint.short

semantics is that (if the association exists) the corresponding code has been created to fit to the vendor-mode RTE provided by this specific vendor. Attempting to integrate the code with another RTE generated in vendor mode is in general not possible.

4

<span id="page-99-0"></span>**Table A.22: SwcImplementation**

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-86-0)*, *InternalBehavior*, *Multilanguage*

*Note* The SwcInternalBehavior of an AtomicSwComponentType describes the relevant aspects of the

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior

*Aggregated by [AtomicSwComponentType](#page-78-2)*[.internalBehavior,](#page-78-4) *AtpClassifier*.atpFeature

String 0..1 attr Identify a specific RTE vendor. This information is

software-component with respect to the RTE, i.e. the RunnableEntities and the RTEEvents they respond

[VariableDataPrototype](#page-106-2) \* aggr Defines an AUTOSAR typed memory-block that needs to

**Tags:**

InternalBehavior.

algorithms.

**Tags:**

Label

5

100 of 108 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

event RTEEvent \* aggr This is a RTEEvent specified for the particular Swc

access via permanent blocks.

number of memory objects.

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

*Class* **SwcImplementation**

*Class* **SwcInternalBehavior**

to.

*Referrable*, *[Referrable](#page-92-3)*

*Attribute Type Mult. Kind Note*

required RTEVendor

<span id="page-99-1"></span>arTypedPer Instance Memory

\* aggr Options how to generate the ExclusiveArea related APIs.

ExclusiveArea the default values apply. **Stereotypes:** atpSplitable; atpVariation

Policy.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

When no SwcExclusiveAreaPolicy is specified for an

atp.Splitkey=exclusiveAreaPolicy, exclusiveArea

communication among runnables of the same component. The aggregation of explicitInterRunnable Variable is subject to variability with the purpose to support variability in the software components implementations. Typically different algorithms in the implementation are requiring different number of memory

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

0..1 attr This attribute controls the behavior with respect to

atp.Splitkey=explicitInterRunnableVariable.shortName, explicitInterRunnableVariable.variationPoint.shortLabel

stopping and restarting. The corresponding AtomicSw ComponentType may either not support stop and restart, or support only stop, or support both stop and restart.

atp.Splitkey=implicitInterRunnableVariable.shortName, implicitInterRunnableVariable.variationPoint.shortLabel

**Tags:**atp.Splitkey=includedModeDeclarationGroupSet

SwComponentType some data def properties of individual instantiations can be modified. The aggregation of InstantiationDataDefProps is subject to variability with the purpose to support the conditional existence of Port Prototypes and component local memories like "per InstanceParameter" or "arTypedPerInstanceMemory".

atp.Splitkey=instantiationDataDefProps, instantiationData

communication among runnables of the same component. The aggregation of implicitInterRunnable Variable is subject to variability with the purpose to support variability in the software components implementations. Typically different algorithms in the implementation are requiring different number of memory

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Tags:**atp.Splitkey=includedDataTypeSet

\* aggr The purpose of this is that within the context of a given

**Stereotypes:** atpSplitable; atpVariation

DefProps.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

component for its implementation. **Stereotypes:** atpSplitable

\* aggr This aggregation represents the included Mode

DeclarationGroups **Stereotypes:** atpSplitable

4

**Tags:**

[VariableDataPrototype](#page-106-2) \* aggr Implement state message semantics for establishing

objects.

**Tags:**

[VariableDataPrototype](#page-106-2) \* aggr Implement state message semantics for establishing

objects.

**Tags:**

**Tags:**

5

101 of 108 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

IncludedDataTypeSet \* aggr The includedDataTypeSet is used by a software

*Class* **SwcInternalBehavior**

Policy

SwcExclusiveArea

HandleTerminationAnd RestartEnum

IncludedMode DeclarationGroupSet

Props

InstantiationDataDef

exclusiveArea Policy

<span id="page-100-0"></span>explicitInter Runnable Variable

handle TerminationAnd Restart

<span id="page-100-1"></span>implicitInter Runnable Variable

includedData TypeSet

includedMode Declaration GroupSet

instantiation DataDefProps

software component. The aggregation of PerInstance Memory is subject to variability with the purpose to support variability in the software components implementations. Typically different algorithms in the implementation are requiring different number of memory

atp.Splitkey=perInstanceMemory.shortName, perInstance

**Stereotypes:** atpSplitable; atpVariation

\* aggr Defines parameter(s) or characteristic value(s) that needs to be available for each instance of the

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

scheduling needs of algorithms. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

software-component. This is typically only useful if supportsMultipleInstantiation is set to "true". The aggregation of perInstanceParameter is subject to variability with the purpose to support variability in the software components implementations. Typically different algorithms in the implementation are requiring different

atp.Splitkey=perInstanceParameter.shortName, per InstanceParameter.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

from a runnable to the RTE and vice versa. The aggregation of PortPrototypes is subject to variability with the purpose to support the conditional existence of ports.

atp.Splitkey=portAPIOption, portAPIOption.variation

The aggregation of RunnableEntity is subject to variability with the purpose to support the conditional existence of RunnableEntities. Note: the number of RunnableEntities might vary due to the conditional existence of Port Prototypes using DataReceivedEvents or due to different

atp.Splitkey=runnable.shortName, runnable.variation

Memory.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

number of memory objects.

4

PerInstanceMemory \* aggr Defines a per-instance memory object needed by this

objects.

**Tags:**

**Tags:**

**Tags:**

**Tags:**

Point.shortLabel

InternalBehavior.

Point.shortLabel

portAPIOption PortAPIOption \* aggr Options for generating the signature of port-related calls

<span id="page-101-0"></span>runnable [RunnableEntity](#page-93-0) \* aggr This is a RunnableEntity specified for the particular Swc

5

102 of 108 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

*Class* **SwcInternalBehavior**

ParameterData Prototype

perInstance Memory

perInstance Parameter

\* aggr Defines the requirements on AUTOSAR Services for a

**Stereotypes:** atpSplitable; atpVariation

Dependency.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

\* aggr Defines parameter(s) or characteristic value(s) shared

different number of memory objects. **Stereotypes:** atpSplitable; atpVariation

Parameter.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

The aggregation of SwcServiceDependency is subject to variability with the purpose to support the conditional existence of ports as well as the conditional existence of

The SwcServiceDependency owned by an SwcInternal Behavior can be located in a different physical file in order to support that SwcServiceDependency might be provided in later development steps or even by different expert domain (e.g OBD expert for Obd related Service Needs) tools. Therefore the aggregation is <<atp

atp.Splitkey=serviceDependency.shortName, service

between SwComponentPrototypes of the same Sw ComponentType The aggregation of sharedParameter is subject to variability with the purpose to support variability in the software components implementations. Typically different algorithms in the implementation are requiring

atp.Splitkey=sharedParameter.shortName, shared

**Tags:**atp.Splitkey=variationPointProxy.shortName

1..\* iref Reference to the software component instances that are

Implementation.

InstanceRef

being mapped to the specified Implementation. The targeted SwComponentPrototype needs be of the Atomic SwComponentType being implemented by the referenced

**InstanceRef implemented by:**ComponentInSystem

can be multiply instantiated on one ECU. In this case the attribute will result in an appropriate component API on programming language level (with or without instance

particular item.

ServiceNeeds.

Splitable>>.

**Tags:**

**Tags:**

Boolean 0..1 attr Indicate whether the corresponding software-component

handle).

VariationPointProxy \* aggr Proxy of a variation points in the C/C++ implementation.

<span id="page-102-0"></span>**Table A.23: SwcInternalBehavior**

5

103 of 108 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

**Stereotypes:** atpSplitable

4

*Class* **SwcInternalBehavior**

SwcService Dependency

ParameterData Prototype

service Dependency

shared Parameter

supports Multiple Instantiation

variationPoint Proxy

*Class* **SwcToImplMapping**

component SwComponent

*Aggregated by* [SystemMapping.](#page-103-0)[swImplMapping](#page-105-0)

Prototype

*Package* M2::AUTOSARTemplates::SystemTemplate::SWmapping

*Base ARObject*, *[Identifiable](#page-86-0)*, *MultilanguageReferrable*, *[Referrable](#page-92-3)*

*Attribute Type Mult. Kind Note*

*Note* Map instances of an AtomicSwComponentType to a specific Implementation.

Implementation to be used by the specified SW

\* aggr Mapping of ApplicationPartitions to EcuPartitions **Stereotypes:** atpSplitable; atpVariation

> Mapping.variationPoint.shortLabel vh.latestBindingTime=postBuild

\* aggr Mapping of an OsTaskProxy that was created in the

\* aggr Mappings between Mode Management PortGroups and

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

ServiceMapping.variationPoint.shortLabel

**Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=dataMapping, dataMapping.variation

vh.latestBindingTime=postBuild

vh.latestBindingTime=postBuild

created in the context of an Ecu.

communication channels.

atp.Splitkey=applicationPartitionToEcuPartition Mapping.shortName, applicationPartitionToEcuPartition

context of a SwComponent to an OsTaskProxy that was

atp.Splitkey=comManagementMapping.shortName, com ManagementMapping.variationPoint.shortLabel vh.latestBindingTime=systemDesignTime

service mappings in the context of the enclosing System

atp.Splitkey=cryptoServiceMapping.shortName, crypto

component instance. This allows to achieve more precise estimates for the resource consumption that results from mapping the instance of an atomic SW component onto

4

<span id="page-103-0"></span>**Table A.24: SwcToImplMapping**

*Note* The system mapping aggregates all mapping aspects (mapping of SW components to ECUs, mapping of

[SwcImplementation](#page-98-0) 1 ref Reference to a specific Implementation description.

an ECU.

**Tags:**

**Tags:**

CryptoServiceMapping \* aggr This aggregation represents the collection of crypto

Mapping.

**Tags:**

**Tags:**

5

104 of 108 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

Point.shortLabel

*Class* **SwcToImplMapping**

*Class* **SystemMapping**

*Aggregated by* System.mapping

*Package* M2::AUTOSARTemplates::SystemTemplate

ApplicationPartitionTo EcuPartitionMapping

AppOsTaskProxyToEcu TaskProxyMapping

ComManagement Mapping

data elements to signals, and mapping constraints).

dataMapping DataMapping \* aggr The data mappings defined.

*Base ARObject*, *[Identifiable](#page-86-0)*, *MultilanguageReferrable*, *[Referrable](#page-92-3)*

*Attribute Type Mult. Kind Note*

component Implementation

application PartitionToEcu Partition Mapping

appOsTask ProxyToEcu TaskProxy Mapping

cryptoService Mapping

com Management Mapping

counterpart definitions in the ECU Resource Template. atpVariation: The ECU Resource type might be variable.

atp.Splitkey=ecuResourceMapping.shortName, ecu ResourceMapping.variationPoint.shortLabel vh.latestBindingTime=systemDesignTime

**Stereotypes:** atpSplitable; atpVariation

\* aggr Mapping of a J1939ControllerApplication to a J1939Nm

mapping of SW components to ECUs. **Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=mappingConstraint, mapping Constraint.variationPoint.shortLabel vh.latestBindingTime=systemDesignTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=systemDesignTime

\* aggr maps a communication resource to CP Software Clusters **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=postBuild

atpVariation: Used ECUs are variable. **Stereotypes:** atpSplitable; atpVariation

\* aggr Maps a Software Cluster resource to an Application Partition to restrict the usage.

Mapping.variationPoint.shortLabel

**Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=resourceToApplicationPartition Mapping.shortName, resourceToApplicationPartition

vh.latestBindingTime=systemDesignTime

\* aggr Separation constraint that limits the mapping freedom for

the mapping of RteEvents to OsTasks in the System

atp.Splitkey=resourceEstimation, resource Estimation.variationPoint.shortLabel vh.latestBindingTime=systemDesignTime

atp.Splitkey=pncMapping, pncMapping.variation

atp.Splitkey=portElementToComResourceMapping.short Name, portElementToComResourceMapping.variation

4

ECUMapping \* aggr Mapping of hardware related topology elements onto their

**Tags:**

Node.

MappingConstraint \* aggr Constraints that limit the mapping freedom for the

**Tags:**

**Tags:**

**Tags:**

EcuResourceEstimation \* aggr Resource estimations for this set of mappings, zero or

**Tags:**

**Tags:**

context.

5

105 of 108 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

atp.Status=draft

Network Clusters.

Point.shortLabel

Point.shortLabel atp.Status=draft

one per ECU instance.

pncMapping PncMapping \* aggr Mappings between Virtual Function Clusters and Partial

*Class* **SystemMapping**

J1939Controller ApplicationToJ1939Nm NodeMapping

PortElementTo Communication ResourceMapping

CpSoftwareCluster ResourceToApplication PartitionMapping

RteEventInSystem Separation

ecuResource Mapping

j1939Controller ApplicationTo J1939NmNode Mapping

portElementTo ComResource Mapping

resource Estimation

resourceTo Application Partition Mapping

rteEvent Separation

mapping Constraint

\* aggr Constraint that enforces a mapping of RteEvent to a particular OsTask in the System context.

> mapping of data elements to signals. **Stereotypes:** atpSplitable; atpVariation

\* aggr maps a service resource to CP Software Clusters **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=systemDesignTime

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

Mapping.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

Mapping.variationPoint.shortLabel

\* aggr Allows to map a given SwComponentPrototype to a

vh.latestBindingTime=postBuild

atp.Splitkey=signalPathConstraint, signalPath Constraint.variationPoint.shortLabel vh.latestBindingTime=systemDesignTime

atp.Splitkey=softwareClusterToResourceMapping.short Name, softwareClusterToResourceMapping.variation

atp.Splitkey=swClusterMapping.shortName, swCluster

formally defined partition at a point in time when the corresponding EcuInstance is not yet known or defined.

atp.Splitkey=swcToApplicationPartitionMapping.short Name, swcToApplicationPartitionMapping.variation

atpVariation: Derived, because SwcToEcuMapping is

atp.Splitkey=swImplMapping.shortName, swImpl

atpVariation: SWC shall be mapped to other ECUs.

atp.Splitkey=swMapping.shortName, swMapping.variation

4

SignalPathConstraint \* aggr Constraints that limit the mapping freedom for the

**Tags:**

**Tags:**

**Tags:**

**Tags:**

<span id="page-105-0"></span>swImplMapping [SwcToImplMapping](#page-102-0) \* aggr The mappings of AtomicSoftwareComponent Instances to

swMapping SwcToEcuMapping \* aggr The mappings of SW components to ECUs.

Point.shortLabel atp.Status=draft

atp.Status=draft

Point.shortLabel

Implementations.

variable.

**Tags:**

**Tags:**

**Table A.25: SystemMapping**

106 of 108 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

Point.shortLabel

\* aggr The mappings of SW cluster to ECUs.

*Class* **SystemMapping**

RteEventInSystemToOs TaskProxyMapping

CpSoftwareClusterTo ResourceMapping

CpSoftwareClusterTo EcuInstanceMapping

SwcToApplication PartitionMapping

rteEventToOs TaskProxy Mapping

signalPath Constraint

softwareCluster ToResource Mapping

swCluster Mapping

swcTo Application Partition Mapping

*Class* **VariableDataPrototype**

*Referrable*, *[Referrable](#page-92-3)*

[RunnableVariable](#page-100-1)

<span id="page-106-0"></span>**A.2 Not applicable requirements**

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::DataPrototypes

*Note* A VariableDataPrototype represents a formalized generic piece of information that is typically mutable by

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *AutosarDataPrototype*, *DataPrototype*, *[Identifiable](#page-86-0)*, *Multilanguage*

*Aggregated by* ApplicationInterface.indication, *AtpClassifier*.atpFeature, BswInternalBehavior.arTypedPerInstance

initValue ValueSpecification 0..1 aggr Specifies initial value(s) of the VariableDataPrototype **Table A.26: VariableDataPrototype**

<span id="page-106-1"></span>**[SWS\_MemMap\_NA\_00999]** dThese requirements are not applicable to this specification.c*[\(SRS\\_BSW\\_00495,](#page-22-0) [SRS\\_BSW\\_00494,](#page-22-1) [SRS\\_BSW\\_00487,](#page-22-2) [SRS\\_BSW\\_00486,](#page-21-3) [SRS\\_BSW\\_00485,](#page-21-4) [SRS\\_BSW\\_00484,](#page-21-5) [SRS\\_BSW\\_00483,](#page-21-6) [SRS\\_BSW\\_00403,](#page-19-1) [SRS\\_-](#page-19-2) [BSW\\_00404,](#page-19-2) [SRS\\_BSW\\_00405,](#page-19-3) [SRS\\_BSW\\_00344,](#page-16-2) [SRS\\_BSW\\_00159,](#page-14-3) [SRS\\_-](#page-14-4) [BSW\\_00167,](#page-14-4) [SRS\\_BSW\\_00171,](#page-15-1) [SRS\\_BSW\\_00170,](#page-15-2) [SRS\\_BSW\\_00419,](#page-19-4) [SRS\\_-](#page-18-1) [BSW\\_00383,](#page-18-1) [SRS\\_BSW\\_00388,](#page-18-2) [SRS\\_BSW\\_00389,](#page-18-3) [SRS\\_BSW\\_00390,](#page-18-4) [SRS\\_-](#page-18-5) [BSW\\_00392,](#page-18-5) [SRS\\_BSW\\_00393,](#page-18-6) [SRS\\_BSW\\_00394,](#page-18-7) [SRS\\_BSW\\_00395,](#page-18-8) [SRS\\_-](#page-18-9) [BSW\\_00396,](#page-18-9) [SRS\\_BSW\\_00397,](#page-18-10) [SRS\\_BSW\\_00398,](#page-18-11) [SRS\\_BSW\\_00399,](#page-18-12) [SRS\\_-](#page-18-13) [BSW\\_00400,](#page-18-13) [SRS\\_BSW\\_00375,](#page-17-1) [SRS\\_BSW\\_00101,](#page-14-5) [SRS\\_BSW\\_00416,](#page-19-5) [SRS\\_-](#page-19-6) [BSW\\_00406,](#page-19-6) [SRS\\_BSW\\_00168,](#page-15-3) [SRS\\_BSW\\_00407,](#page-19-7) [SRS\\_BSW\\_00423,](#page-19-8) [SRS\\_-](#page-19-9) [BSW\\_00424,](#page-19-9) [SRS\\_BSW\\_00425,](#page-20-2) [SRS\\_BSW\\_00426,](#page-20-3) [SRS\\_BSW\\_00427,](#page-20-4) [SRS\\_-](#page-20-5) [BSW\\_00428,](#page-20-5) [SRS\\_BSW\\_00429,](#page-20-6) [SRS\\_BSW\\_00432,](#page-20-7) [SRS\\_BSW\\_00433,](#page-20-8) [SRS\\_-](#page-16-3) [BSW\\_00336,](#page-16-3) [SRS\\_BSW\\_00337,](#page-16-4) [SRS\\_BSW\\_00369,](#page-17-2) [SRS\\_BSW\\_00339,](#page-16-5) [SRS\\_-](#page-19-10) [BSW\\_00422,](#page-19-10) [SRS\\_BSW\\_00417,](#page-19-11) [SRS\\_BSW\\_00323,](#page-16-6) [SRS\\_BSW\\_00004,](#page-14-6) [SRS\\_-](#page-19-12) [BSW\\_00409,](#page-19-12) [SRS\\_BSW\\_00385,](#page-18-14) [SRS\\_BSW\\_00386,](#page-18-15) [SRS\\_BSW\\_00161,](#page-14-7) [SRS\\_-](#page-14-8) [BSW\\_00162,](#page-14-8) [SRS\\_BSW\\_00005,](#page-14-9) [SRS\\_BSW\\_00164,](#page-14-10) [SRS\\_BSW\\_00325,](#page-16-7) [SRS\\_-](#page-16-8) [BSW\\_00342,](#page-16-8) [SRS\\_BSW\\_00343,](#page-16-9) [SRS\\_BSW\\_00160,](#page-14-11) [SRS\\_BSW\\_00007,](#page-14-12) [SRS\\_-](#page-15-4) [BSW\\_00300,](#page-15-4) [SRS\\_BSW\\_00413,](#page-19-13) [SRS\\_BSW\\_00347,](#page-16-10) [SRS\\_BSW\\_00307,](#page-15-5) [SRS\\_-](#page-15-6) [BSW\\_00310,](#page-15-6) [SRS\\_BSW\\_00373,](#page-17-3) [SRS\\_BSW\\_00327,](#page-16-11) [SRS\\_BSW\\_00335,](#page-16-12) [SRS\\_-](#page-16-13) [BSW\\_00350,](#page-16-13) [SRS\\_BSW\\_00408,](#page-19-14) [SRS\\_BSW\\_00410,](#page-19-15) [SRS\\_BSW\\_00411,](#page-19-16) [SRS\\_-](#page-16-14) [BSW\\_00346,](#page-16-14) [SRS\\_BSW\\_00314,](#page-15-7) [SRS\\_BSW\\_00348,](#page-16-15) [SRS\\_BSW\\_00353,](#page-17-4) [SRS\\_-](#page-15-8) [BSW\\_00301,](#page-15-8) [SRS\\_BSW\\_00302,](#page-15-9) [SRS\\_BSW\\_00312,](#page-15-10) [SRS\\_BSW\\_00357,](#page-17-5) [SRS\\_-](#page-18-16) [BSW\\_00377,](#page-18-16) [SRS\\_BSW\\_00378,](#page-18-17) [SRS\\_BSW\\_00308,](#page-15-11) [SRS\\_BSW\\_00309,](#page-15-12) [SRS\\_-](#page-17-6) [BSW\\_00358,](#page-17-6) [SRS\\_BSW\\_00414,](#page-19-17) [SRS\\_BSW\\_00359,](#page-17-7) [SRS\\_BSW\\_00360,](#page-17-8) [SRS\\_-](#page-16-16) [BSW\\_00330,](#page-16-16) [SRS\\_BSW\\_00331,](#page-16-17) [SRS\\_BSW\\_00009,](#page-14-13) [SRS\\_BSW\\_00401,](#page-18-18) [SRS\\_-](#page-15-13) [BSW\\_00172,](#page-15-13) [SRS\\_BSW\\_00010,](#page-14-14) [SRS\\_BSW\\_00333,](#page-16-18) [SRS\\_BSW\\_00341,](#page-16-19) [SRS\\_-](#page-16-20) [BSW\\_00334,](#page-16-20) [SRS\\_BSW\\_00305,](#page-15-14) [SRS\\_BSW\\_00380,](#page-18-19) [SRS\\_BSW\\_00438,](#page-20-9) [SRS\\_-](#page-20-10) [BSW\\_00439,](#page-20-10) [SRS\\_BSW\\_00440,](#page-20-11) [SRS\\_BSW\\_00447,](#page-20-12) [SRS\\_BSW\\_00448,](#page-20-13) [SRS\\_-](#page-20-14)*

107 of 108 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

gives the otherwise generic VariableDataPrototype a dedicated semantics.

<span id="page-106-2"></span>the application software layer. VariableDataPrototype is used in various contexts and the specific context

Memory, [BswModuleDescription](#page-80-0)[.providedData,](#page-82-0) [BswModuleDescription](#page-80-0)[.requiredData,](#page-83-2) BulkNvData Descriptor.bulkNvBlock, *InternalBehavior*.staticMemory, NvBlockDescriptor.ramBlock, NvDataInterface. nvData, SenderReceiverInterface.dataElement, ServiceInterface.event, [SwcInternalBehavior](#page-99-0)[.arTypedPer](#page-99-1) [InstanceMemory,](#page-99-1) [SwcInternalBehavior.](#page-99-0)[explicitInterRunnableVariable,](#page-100-0) [SwcInternalBehavior.](#page-99-0)[implicitInter](#page-100-1)

*[BSW\\_00449,](#page-20-14) [SRS\\_BSW\\_00450,](#page-20-15) [SRS\\_BSW\\_00451,](#page-20-16) [SRS\\_BSW\\_00452,](#page-20-17) [SRS\\_-](#page-20-18) [BSW\\_00453,](#page-20-18) [SRS\\_BSW\\_00454,](#page-20-19) [SRS\\_BSW\\_00456,](#page-20-20) [SRS\\_BSW\\_00457,](#page-20-21) [SRS\\_-](#page-21-7) [BSW\\_00458,](#page-21-7) [SRS\\_BSW\\_00459,](#page-21-8) [SRS\\_BSW\\_00460,](#page-21-9) [SRS\\_BSW\\_00461,](#page-21-10) [SRS\\_-](#page-21-11) [BSW\\_00462,](#page-21-11) [SRS\\_BSW\\_00003,](#page-14-15) [SRS\\_BSW\\_00304,](#page-15-15) [SRS\\_BSW\\_00318,](#page-15-16) [SRS\\_-](#page-15-17) [BSW\\_00321,](#page-15-17) [SRS\\_BSW\\_00374,](#page-17-9) [SRS\\_BSW\\_00379,](#page-18-20) [SRS\\_BSW\\_00402,](#page-19-18) [SRS\\_-](#page-21-12) [BSW\\_00463,](#page-21-12) [SRS\\_BSW\\_00466,](#page-21-13) [SRS\\_BSW\\_00467,](#page-21-14) [SRS\\_BSW\\_00469,](#page-21-15) [SRS\\_-](#page-21-16) [BSW\\_00470,](#page-21-16) [SRS\\_BSW\\_00471,](#page-21-17) [SRS\\_BSW\\_00472,](#page-21-18) [SRS\\_BSW\\_00473,](#page-21-19) [SRS\\_-](#page-21-20) [BSW\\_00478,](#page-21-20) [SRS\\_BSW\\_00479,](#page-21-21) [SRS\\_BSW\\_00480,](#page-21-22) [SRS\\_BSW\\_00481,](#page-21-23) [SRS\\_-](#page-21-24)*

108 of 108 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

*[BSW\\_00482\)](#page-21-24)*