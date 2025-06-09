**Document Title** Specification of Memory Mapping

**Document Change History**

• No content changes

• Clarify NO-INIT policy

Final to published

Documentation

• Editorial changes

pointer variables

• Amend examples • Editorial changes

content

1 of 110 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

• Amend explanatory text

• Clarify usage of core scope • Update of referenced pictures • Changed Document Status from

• Support splitting of modules in allocatable memory parts

• Additional minor corrections /

• Support dedicated allocation of

• Remove obsolete specification

• Clarify handling of configuration data

clarifications / editorial changes; For details please refer to the Change

• Clarify caseness of VendorApiInfix

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R20-11

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 128

• Support core scope specific memory

• Clean up requirement tracing

• Support partitioning of BSW for

• Remove obsolete memory sections

• Clarifications about the handling of

• Clarify usage of <X> in recovery and

• Clarify usage of default section

• Consistent naming pattern for memory allocation keywords • pre-define M1 values for the option attribute of MemorySection and

• added configuration for Compiler

• recommended memory allocation

• Refine definition the <PREFIX> part in memory allocation keywords

• support BSW module specific

• Consistent naming pattern for memory allocation keywords is

MemMap header files

keywords are reworked

allocation

• editorial changes

safety systems

• editorial changes

saved data zone • editorial changes

SwAddrMethod

Abstraction

introduced

in Recommendation A

SIZE and ALIGNMENT

2015-07-31 4.2.2

2014-10-31 4.2.1

2014-03-31 4.1.3

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

Administration

Administration

2 of 110 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

• ECU Configuration Parameters for

initialisation policy CLEARED added

**–** Define MemorySectionType and SectionInitializationPolicy for the standardised Memory Allocation

**–** Define that <NAME> used for Memory Allocation Keywords is the MemorySection shortName

• Application hint for usage of INLINE

• Handling structs, arrays and unions

• Typo errors are corrected throughout

• Memory Mapping section has been extended for application SWC • Common Published information has

and LOCAL\_INLINE added

• Define generation of MemMap

• Refinement of <SIZE> suffix of Memory Allocation Keywords to

• Clarify link MetaModel attribute

• New standardised Memory Allocation Keywords for new

<ALIGNMENT> suffix,

Keywords

MemMap defined

header files

values,

redefined

the document

been updated

Administration Legal disclaimer revised

3 of 110 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

• Legal disclaimer revised

2009-12-18 4.0.1 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

Administration

Administration

• In MEMMAP004,all size postfixes for memory segment names were listed, the keyword 'BOOLEAN was added, taking into account the particular cases where boolean data need to be mapped in a particular segment.

SWS\_MemMap\_00021,tables are defining the mapping segments

associated to #pragmas instructions, adding some new segments to take into account some implementation

• In MEMMAP004 and

• Document meta information

• Small layout adaptations made

cases

Administration Initial Release

4 of 110 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

extended

2006-11-28 2.1 AUTOSAR

2006-05-16 2.0 AUTOSAR

Administration

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

5 of 110 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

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

[7 Functional specification](#page-22-0) 23

[8 API specification](#page-60-0) 61

[9 Sequence diagrams](#page-61-0) 62

[10 Configuration specification](#page-62-0) 63

6 of 110 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

[10.1 How to read this chapter](#page-62-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 63 [10.2 Containers and configuration parameters](#page-62-2) . . . . . . . . . . . . . . . . . 63 [10.2.1 MemMap](#page-62-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 63

[7.1 General issues](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.2 Mapping of variables and code](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . 24 [7.2.1 Requirements on implementations using memory mapping](#page-23-1)

[header files for BSW Modules and Software Components](#page-23-1) . . 24

[7.2.1.1 Splitting of modules in allocatable memory parts](#page-28-0) . . 29 [7.2.1.2 config constants versus non-config constants](#page-28-1) . . . . 29 [7.2.1.3 Data Sections](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . 30 [7.2.1.4 Code Sections](#page-34-0) . . . . . . . . . . . . . . . . . . . . . 35 [7.2.2 Requirements on memory mapping header files](#page-40-0) . . . . . . . 41 [7.3 Examples](#page-44-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 45 [7.3.1 Code Section](#page-44-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 45 [7.3.2 Fast Variable Section](#page-47-0) . . . . . . . . . . . . . . . . . . . . . . 48 [7.3.3 Code Section in ICC2 cluster](#page-53-0) . . . . . . . . . . . . . . . . . . 54 [7.3.4 Callout sections](#page-55-0) . . . . . . . . . . . . . . . . . . . . . . . . . 56 [7.3.5 Allocatable Memory Parts](#page-57-0) . . . . . . . . . . . . . . . . . . . . 58

[4.1 Limitations](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.2 Applicability to car domains](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . 12

[5.1 File structure](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [5.1.1 Code file structure](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . . 13 [5.1.2 Header file structure](#page-12-3) . . . . . . . . . . . . . . . . . . . . . . . 13

[3.1 Input documents](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [3.2 Related standards and norms](#page-10-0) . . . . . . . . . . . . . . . . . . . . . . . 11 [3.3 Related specification](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11

**Table of Contents**

[10.2.2 MemMapAddressingModeSet](#page-63-0) . . . . . . . . . . . . . . . . . 64 [10.2.3 MemMapAddressingMode](#page-69-0) . . . . . . . . . . . . . . . . . . . 70 [10.2.4 MemMapAllocation](#page-70-0) . . . . . . . . . . . . . . . . . . . . . . . 71 [10.2.5 MemMapGenericMapping](#page-72-0) . . . . . . . . . . . . . . . . . . . . 73 [10.2.6 MemMapSectionSpecificMapping](#page-74-0) . . . . . . . . . . . . . . . 75 [10.2.7 MemMapMappingSelector](#page-75-0) . . . . . . . . . . . . . . . . . . . 76 [10.2.8 MemMapGenericCompilerMemClass](#page-76-0) . . . . . . . . . . . . . 77 [10.3 Published Information](#page-77-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 78

[11 Analysis](#page-78-0) 79

[A Referenced Meta Classes](#page-82-0) 83

[B Not applicable requirements](#page-108-0) 109

7 of 110 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

[11.1 Memory allocation of variables](#page-78-1) . . . . . . . . . . . . . . . . . . . . . . 79 [11.2 Memory allocation of constant variables](#page-79-0) . . . . . . . . . . . . . . . . . 80 [11.3 Memory allocation of code](#page-81-0) . . . . . . . . . . . . . . . . . . . . . . . . . 82

<span id="page-7-0"></span>**1 Introduction and functional overview**

wise to specific memory sections. Selection of important use cases:

and some linkers do not allow an optimization of variable allocation.

**Avoidance of waste of RAM**

**Usage of specific RAM properties**

**Usage of specific ROM properties**

**Support of Memory Protection**

**Support of partitioning**

initialized after a reset.

has slower access.

be specified.

'Near Page' or 'Zero Page'.

This document specifies mechanisms for the mapping of code and data to specific memory sections via memory mapping files. For many ECUs and microcontroller platforms it is of utmost necessity to be able to map code, variables and constants module

If different variables (8, 16 and 32 bit) are used within different modules on a 32 bit platform, the linker will leave gaps in RAM when allocating the variables in the RAM. This is because the microcontroller platform requires a specific alignment of variables

This wastage of memory can be circumvented if the variables are mapped to specific memory sections depending on their size. This minimizes unused space in RAM.

Some variables (e.g. the RAM mirrors of the NVRAM Manager) must not be initialized after a power-on reset. It shall be possible to map them to a RAM section that is not

For some variables (e.g. variables that are accessed via bit masks) it improves both performance and code size if they are located within a RAM section that allows for bit manipulation instructions of the compiler. Those RAM sections are usually known as

In large ECUs with external flash memory there is the requirement to map modules with functions that are called very often to the internal flash memory that allows for fast access and thus higher performance. Modules with functions that are called rarely or that have lower performance requirements are mapped to external flash memory that

**Usage of the same source code of a module for boot loader and application** If a module shall be used both in boot loader and application, it is necessary to allow

A mechanism for mapping of code and data to memory sections that is supported by all compilers listed in chapter 3.1 is the usage of pragmas. As pragmas are very compiler specific, a mechanism that makes use of those pragmas in a standardized way has to

The usage of hardware memory protection requires a separation of the modules variables into different memory areas. Internal variables are mapped into protected mem-

In some cases it is necessary to separate partition assigned memory. Therefore an additional separation of the module variables into different memory (partition-)areas is

8 of 110 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

the mapping of code and data to different memory sections.

ory, buffers for data exchange are mapped into unprotected memory.

needed if the BSW Module shall support a split over several Partitions.

<span id="page-8-0"></span>**2 Acronyms and Abbreviations**

ISR Interrupt Service Routine

**Abbreviation / Acronym: Description:** BSW Basic Software

NVRAM Non-Volatile RAM

The glossary below includes acronyms and abbreviations relevant to the Memory Map-

**Table 2.1: Abbreviations and Acronyms**

9 of 110 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

ping specification that are not included in the [\[1,](#page-9-2) AUTOSAR glossary].

<span id="page-9-0"></span>**3 Related documentation**

<span id="page-9-1"></span>**3.1 Input documents**

AUTOSAR\_TR\_Glossary

AUTOSAR\_SWS\_BSWGeneral

AUTOSAR\_SRS\_BSWGeneral

<span id="page-9-5"></span>[4] Software Component Template

AUTOSAR\_TR\_Methodology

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

10 of 110 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

Building Applications for Embedded V800, V4.0, 30.1.2004

C166/ST10 v8.5 C Cross-Compiler User's Manual, V5.16

<span id="page-9-6"></span>[5] Basic Software Module Description Template

**References**

<span id="page-9-2"></span>[1] Glossary

<span id="page-9-7"></span>[6] Methodology

<span id="page-10-0"></span>**3.2 Related standards and norms**

General], which is also valid for SWS Memory Mapping.

AUTOSAR provides a General Specification on Basic Software modules [\[2,](#page-9-3) SWS BSW

11 of 110 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

<span id="page-10-1"></span>**3.3 Related specification**

Not applicable.

<span id="page-11-0"></span>**4 Constraints and assumptions**

via compiler / linker parameters has to be used.

<span id="page-11-2"></span>**4.2 Applicability to car domains**

passed via compiler / linker parameters has to be used.

During specification of abstraction and validation of concept the compilers listed in chapter [3.1](#page-9-1) have been considered. If any other compiler requires keywords that cannot be mapped to the mechanisms described in this specification this compiler will not be supported by AUTOSAR. In this case, the compiler vendor has to adapt its compiler.

A dedicated pack-control of structures is not supported. Hence global set-up passed

A dedicated alignment control of code, variables and constants is not supported. Hence affected objects shall be assigned to different sections or a global setting

12 of 110 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

<span id="page-11-1"></span>**4.1 Limitations**

No restrictions.

<span id="page-12-0"></span>**5 Dependencies to other modules**

<span id="page-12-1"></span>**5.1 File structure**

Not applicable.

ter.

For instance:

MemMap.h

<span id="page-12-2"></span>**5.1.1 Code file structure**

<span id="page-12-3"></span>**5.1.2 Header file structure**

[\[SWS\\_MemMap\\_00001\]](#page-22-2).c*[\(SRS\\_BSW\\_00384,](#page-18-0) [SRS\\_BSW\\_00351\)](#page-17-0)*

*[00465,](#page-21-0) [SRS\\_BSW\\_00415,](#page-19-0) [SRS\\_BSW\\_00351,](#page-17-0) [SRS\\_BSW\\_00464\)](#page-21-1)*

<span id="page-12-5"></span>**[SWS\_MemMap\_00020]** dThe SWS Memory Mapping is applicable for each AUTOSAR basic software module and software component. Therefore the implementation of memory mapping files shall fulfill the implementation and configuration specific needs of each software module in a specific build scenario. See also [\[SWS\\_MemMap\\_00038\]](#page-23-2), [\[SWS\\_MemMap\\_00003\]](#page-38-0), [\[SWS\\_MemMap\\_00018\]](#page-39-0) and

<span id="page-12-4"></span>**[SWS\_MemMap\_00028]** dThe Memory Mapping shall provide a BSW memory mapping header file if any of the BSW Module Descriptions is describing a [Depen](#page-87-0)[dencyOnArtifact](#page-87-0) as [requiredArtifact](#page-91-0).[DependencyOnArtifact](#page-87-0).[category](#page-90-0) = MEMMAP In this case the file name of the BSW memory mapping header file name is defined by the attribute value [requiredArtifact](#page-91-0).[DependencyOnArtifact](#page-87-0).[ar](#page-87-1)[tifactDescriptor](#page-87-1).[shortLabel](#page-89-0) in the BSW Module Description.c*[\(SRS\\_BSW\\_-](#page-21-0)*

Please note that [\[SWS\\_MemMap\\_00028\]](#page-12-4) does support that either several BSW Module Descriptions contributing to the same file (e.g MemMap.h for legacy code) or that the same BSW Module Description specifies a set of memory mapping header files with differnt names for example in case of a BSW Module Description of an ICC2 clus-

**<REQUIRED-ARTIFACTS>**

**</REQUIRED-ARTIFACTS>**

Results in the generation of the requested Memory Allocation Key Words in the file

13 of 110 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

**<DEPENDENCY-ON-ARTIFACT>**

**<ARTIFACT-DESCRIPTOR>**

**</ARTIFACT-DESCRIPTOR> </DEPENDENCY-ON-ARTIFACT>**

**<SHORT-NAME>**MemMap**</SHORT-NAME> <CATEGORY>**MEMMAP**</CATEGORY>**

**<CATEGORY>**SWHDR**</CATEGORY>**

**<SHORT-LABEL>**MemMap.h**</SHORT-LABEL>**

<span id="page-13-0"></span>**[SWS\_MemMap\_00032]** dFor each basic software module description which is part of the input configuration a basic software module specific memory mapping header file {Mip}\_MemMap.h shall be provided by the Memory Mapping if the BSW Module Descriptions is NOT describing a [DependencyOnArtifact](#page-87-0) as [requiredArtifact](#page-91-0)[.](#page-87-0) [DependencyOnArtifact](#page-87-0).[category](#page-90-0) = MEMMAP. Hereby {Mip} is composed accord-

• <Msn> is the [shortName](#page-96-0) (case sensitive) of the [BswModuleDescription](#page-84-0)

The sub part in squared brackets [\_<vi>\_<ai>] is omitted if no vendorApiInfix is defined for the Basic Software Module which indicates that it does not use multiple instantiation.c*[\(SRS\\_BSW\\_00465,](#page-21-0) [SRS\\_BSW\\_00415,](#page-19-0) [SRS\\_BSW\\_00351,](#page-17-0) [SRS\\_BSW\\_-](#page-21-1)*

«includes»

**Figure 5.1: Basic Software Module specific memory mapping header file**

The approach of basic software module specific memory mapping header files implements the pattern of a user specific file split as specified in [\[SRS\\_BSW\\_00415\]](#page-19-0). The concrete name pattern defined in [\[SWS\\_MemMap\\_00032\]](#page-13-0) is deviating from the naming scheme of [\[SRS\\_BSW\\_00415\]](#page-19-0) since the module and user relationship is interpreted

<span id="page-13-1"></span>**[SWS\_MemMap\_00029]** dFor each software component type which is part of the input configuration a software component type specific memory mapping header file {componentTypeName}\_MemMap.h shall be provided by the Memory Mapping.c*[\(SRS\\_-](#page-21-0)*

«header» SWC

**Figure 5.2: Software Component type specific memory mapping header file**

14 of 110 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

«includes»

*[BSW\\_00465,](#page-21-0) [SRS\\_BSW\\_00415,](#page-19-0) [SRS\\_BSW\\_00351,](#page-17-0) [SRS\\_BSW\\_00464\)](#page-21-1)*

ing <Msn>[\_<vi>\_<ai>] for basic software modules where

• <ai> is the [vendorApiInfix](#page-83-0) of the BSW module

• <vi> is the [vendorId](#page-92-0) of the BSW module

*[00464\)](#page-21-1)*

Please note:

«header» {Mip}\_MemMap.h

from the opposite way around.

{componentTypeName}\_MemMap.h

AUTOSAR CP R20-11

BSW module

<span id="page-14-0"></span>**6 Requirements traceability**

The following tables references the requirements specified in [\[3\]](#page-9-4) and links to the fulfillment of these. Please note that if column 'Satisfied by' is empty for a specific require-

ment this means that this requirement is not fulfilled by this document.

<span id="page-14-17"></span>**[SRS\_BSW\_00003]** All software modules shall provide version and identification information

imported include files

<span id="page-14-10"></span>**[SRS\_BSW\_00005]** Modules of the µC Abstraction Layer (MCAL)

<span id="page-14-1"></span>**[SRS\_BSW\_00006]** The source code of software modules above

<span id="page-14-13"></span>**[SRS\_BSW\_00007]** All Basic SW Modules written in C language

<span id="page-14-15"></span>**[SRS\_BSW\_00009]** All Basic SW Modules shall be documented

<span id="page-14-16"></span>**[SRS\_BSW\_00010]** The memory consumption of all Basic SW

<span id="page-14-5"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall be able to

initialization function

<span id="page-14-2"></span>**[SRS\_BSW\_00159]** All modules of the AUTOSAR Basic Software

<span id="page-14-8"></span>**[SRS\_BSW\_00161]** The AUTOSAR Basic Software shall provide a

<span id="page-14-9"></span>**[SRS\_BSW\_00162]** The AUTOSAR Basic Software shall provide a

<span id="page-14-3"></span>**[SRS\_BSW\_00167]** All AUTOSAR Basic Software Modules shall

<span id="page-14-6"></span>**[SRS\_BSW\_00168]** SW components shall be tested by a function

<span id="page-14-4"></span>**[SRS\_BSW\_00170]** The AUTOSAR SW Components shall provide

hardware abstraction layer

enable plausibility checks

<span id="page-14-12"></span>**[SRS\_BSW\_00160]** Configuration files of AUTOSAR Basic SW

software layers

<span id="page-14-11"></span>**[SRS\_BSW\_00164]** The Implementation of interrupt service

<span id="page-14-7"></span>**[SRS\_BSW\_00004]** All Basic SW Modules shall perform a

**Requirement Description Satisfied by**

pre-processor check of the versions of all

may not have hard coded horizontal interfaces

the µC Abstraction Layer (MCAL) shall not be

shall conform to the MISRA C 2012 Standard.

Modules shall be documented for a defined configuration for all supported platforms.

initialize variables and hardware in a separate

<span id="page-14-14"></span>**[SRS\_BSW\_00158]** No description [\[SWS\\_MemMap\\_00999\]](#page-108-1)

shall support a tool based configuration

microcontroller abstraction layer which provides a standardized interface to higher

routines shall be done by the Operating System, complex drivers or modules

provide configuration rules and constraints to

defined in a common API in the Basis-SW

information about their dependency from faults, signal qualities, driver demands

15 of 110 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

module shall be readable for human beings

processor and compiler dependent.

according to a common standard.

AUTOSAR CP R20-11

[\[SWS\\_MemMap\\_00999\]](#page-108-1)

[\[SWS\\_MemMap\\_00999\]](#page-108-1)

[\[SWS\\_MemMap\\_00999\]](#page-108-1)

[\[SWS\\_MemMap\\_00003\]](#page-38-0) [\[SWS\\_MemMap\\_00005\]](#page-40-1) [\[SWS\\_MemMap\\_00006\]](#page-42-0) [\[SWS\\_MemMap\\_00010\]](#page-22-3) [\[SWS\\_MemMap\\_00036\]](#page-22-4)

[\[SWS\\_MemMap\\_00999\]](#page-108-1)

[\[SWS\\_MemMap\\_00999\]](#page-108-1)

[\[SWS\\_MemMap\\_00999\]](#page-108-1)

[\[SWS\\_MemMap\\_00999\]](#page-108-1)

[\[SWS\\_MemMap\\_00999\]](#page-108-1)

[\[SWS\\_MemMap\\_00999\]](#page-108-1)

[\[SWS\\_MemMap\\_00999\]](#page-108-1)

[\[SWS\\_MemMap\\_00999\]](#page-108-1)

[\[SWS\\_MemMap\\_00999\]](#page-108-1)

[\[SWS\\_MemMap\\_00999\]](#page-108-1)

[\[SWS\\_MemMap\\_00999\]](#page-108-1)

**Requirement Description Satisfied by**

with the strategy used in the system

be identified by an unambiguous name

only import the necessary information

only export information needed by other

compiler and platform independent

use the following data types instead of native

<span id="page-15-15"></span>**[SRS\_BSW\_00305]** Data types naming convention [\[SWS\\_MemMap\\_00999\]](#page-108-1)

<span id="page-15-5"></span>**[SRS\_BSW\_00307]** Global variables naming convention [\[SWS\\_MemMap\\_00999\]](#page-108-1)

define global data in their header files, but in

<span id="page-15-11"></span><span id="page-15-6"></span>**[SRS\_BSW\_00310]** API naming convention [\[SWS\\_MemMap\\_00999\]](#page-108-1) **[SRS\_BSW\_00312]** Shared code shall be reentrant [\[SWS\\_MemMap\\_00999\]](#page-108-1)

interrupt frame definition from the service

shall provide version numbers in the header

Software Modules shall be enumerated

check passed API parameters for validity

functions that are running in interrupt context

<span id="page-15-7"></span>**[SRS\_BSW\_00327]** Error values naming convention [\[SWS\\_MemMap\\_00999\]](#page-108-1)

16 of 110 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

indicate all global data with read-only purposes by explicitly assigning the const

component that is not required in the ECU shall be configurable at pre-compile-time

Basic Software Modules shall be compatible

<span id="page-15-1"></span>**[SRS\_BSW\_00171]** Optional functionality of a Basic-SW

<span id="page-15-14"></span>**[SRS\_BSW\_00172]** The scheduling strategy that is built inside the

<span id="page-15-4"></span>**[SRS\_BSW\_00300]** All AUTOSAR Basic Software Modules shall

<span id="page-15-9"></span>**[SRS\_BSW\_00301]** All AUTOSAR Basic Software Modules shall

<span id="page-15-10"></span>**[SRS\_BSW\_00302]** All AUTOSAR Basic Software Modules shall

<span id="page-15-16"></span>**[SRS\_BSW\_00304]** All AUTOSAR Basic Software Modules shall

<span id="page-15-0"></span>**[SRS\_BSW\_00306]** AUTOSAR Basic Software Modules shall be

<span id="page-15-12"></span>**[SRS\_BSW\_00308]** AUTOSAR Basic Software Modules shall not

<span id="page-15-13"></span>**[SRS\_BSW\_00309]** All AUTOSAR Basic Software Modules shall

<span id="page-15-8"></span>**[SRS\_BSW\_00314]** All internal driver modules shall separate the

<span id="page-15-17"></span>**[SRS\_BSW\_00318]** Each AUTOSAR Basic Software Module file

<span id="page-15-18"></span>**[SRS\_BSW\_00321]** The version numbers of AUTOSAR Basic

<span id="page-15-2"></span>**[SRS\_BSW\_00323]** All AUTOSAR Basic Software Modules shall

<span id="page-15-3"></span>**[SRS\_BSW\_00325]** The runtime of interrupt service routines and

shall be kept short

according specific rules

the C file

keyword

routine

file

C data types

modules

AUTOSAR CP R20-11

[\[SWS\\_MemMap\\_00999\]](#page-108-1)

[\[SWS\\_MemMap\\_00999\]](#page-108-1)

[\[SWS\\_MemMap\\_00999\]](#page-108-1)

[\[SWS\\_MemMap\\_00999\]](#page-108-1)

[\[SWS\\_MemMap\\_00999\]](#page-108-1)

[\[SWS\\_MemMap\\_00999\]](#page-108-1)

[\[SWS\\_MemMap\\_00003\]](#page-38-0) [\[SWS\\_MemMap\\_00005\]](#page-40-1) [\[SWS\\_MemMap\\_00006\]](#page-42-0) [\[SWS\\_MemMap\\_00010\]](#page-22-3) [\[SWS\\_MemMap\\_00015\]](#page-41-0) [\[SWS\\_MemMap\\_00016\]](#page-41-1) [\[SWS\\_MemMap\\_00018\]](#page-39-0) [\[SWS\\_MemMap\\_00023\]](#page-39-1) [\[SWS\\_MemMap\\_00036\]](#page-22-4)

[\[SWS\\_MemMap\\_00999\]](#page-108-1)

[\[SWS\\_MemMap\\_00999\]](#page-108-1)

[\[SWS\\_MemMap\\_00999\]](#page-108-1)

[\[SWS\\_MemMap\\_00999\]](#page-108-1)

[\[SWS\\_MemMap\\_00999\]](#page-108-1)

[\[SWS\\_MemMap\\_00999\]](#page-108-1)

**Requirement Description Satisfied by**

functions where source code is used and

separate error and status information

XML file that contains the meta data

if it is called from interrupt context or not

<span id="page-16-8"></span><span id="page-16-3"></span><span id="page-16-2"></span>**[SRS\_BSW\_00335]** Status values naming convention [\[SWS\\_MemMap\\_00999\]](#page-108-1) **[SRS\_BSW\_00336]** Basic SW module shall be able to shutdown [\[SWS\\_MemMap\\_00999\]](#page-108-1) **[SRS\_BSW\_00337]** Classification of development errors [\[SWS\\_MemMap\\_00999\]](#page-108-1) **[SRS\_BSW\_00339]** Reporting of production relevant error status [\[SWS\\_MemMap\\_00999\]](#page-108-1)

> ECU out of modules provided as source code and modules provided as object code, even

configuration of Basic SW modules shall be

provide at least a basic set of module files

shall be placed and organized in a standard

allow the enabling/disabling of detection and

17 of 110 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

preferably in physical time unit

BSW drivers shall be in place

reporting of development errors.

avoid the duplication of code

<span id="page-16-0"></span>**[SRS\_BSW\_00328]** All AUTOSAR Basic Software Modules shall

<span id="page-16-12"></span>**[SRS\_BSW\_00330]** It shall be allowed to use macros instead of

runtime is critical

<span id="page-16-14"></span>**[SRS\_BSW\_00333]** For each callback function it shall be specified

<span id="page-16-16"></span>**[SRS\_BSW\_00334]** All Basic Software Modules shall provide an

<span id="page-16-15"></span><span id="page-16-4"></span>**[SRS\_BSW\_00341]** Module documentation shall contains all

mixed

<span id="page-16-6"></span>**[SRS\_BSW\_00343]** The unit of time for specification and

<span id="page-16-1"></span>**[SRS\_BSW\_00344]** BSW Modules shall support link-time configuration

<span id="page-16-10"></span>**[SRS\_BSW\_00346]** All AUTOSAR Basic Software Modules shall

<span id="page-16-7"></span>**[SRS\_BSW\_00347]** A Naming seperation of different instances of

<span id="page-16-11"></span>**[SRS\_BSW\_00348]** All AUTOSAR standard types and constants

type header file

<span id="page-16-9"></span>**[SRS\_BSW\_00350]** All AUTOSAR Basic Software Modules shall

<span id="page-16-5"></span>**[SRS\_BSW\_00342]** It shall be possible to create an AUTOSAR

needed informations

<span id="page-16-13"></span>**[SRS\_BSW\_00331]** All Basic Software Modules shall strictly

AUTOSAR CP R20-11

[\[SWS\\_MemMap\\_00001\]](#page-22-2) [\[SWS\\_MemMap\\_00005\]](#page-40-1)

[\[SWS\\_MemMap\\_00999\]](#page-108-1)

[\[SWS\\_MemMap\\_00999\]](#page-108-1)

[\[SWS\\_MemMap\\_00999\]](#page-108-1)

[\[SWS\\_MemMap\\_00999\]](#page-108-1)

[\[SWS\\_MemMap\\_00999\]](#page-108-1)

[\[SWS\\_MemMap\\_00999\]](#page-108-1)

[\[SWS\\_MemMap\\_00999\]](#page-108-1)

[\[SWS\\_MemMap\\_00999\]](#page-108-1)

[\[SWS\\_MemMap\\_00999\]](#page-108-1)

[\[SWS\\_MemMap\\_00999\]](#page-108-1)

[\[SWS\\_MemMap\\_00999\]](#page-108-1)

**Requirement Description Satisfied by**

<span id="page-17-0"></span>**[SRS\_BSW\_00351]** Encapsulation of compiler specific methods to map objects

<span id="page-17-3"></span>**[SRS\_BSW\_00353]** All integer type definitions of target and

be void

<span id="page-17-7"></span>**[SRS\_BSW\_00359]** All AUTOSAR Basic Software Modules

<span id="page-17-4"></span>**[SRS\_BSW\_00357]** For success/failure of an API call a standard

<span id="page-17-6"></span>**[SRS\_BSW\_00358]** The return type of init() functions implemented

<span id="page-17-8"></span>**[SRS\_BSW\_00360]** AUTOSAR Basic Software Modules callback

<span id="page-17-1"></span>**[SRS\_BSW\_00361]** All mappings of not standardized keywords of

keyword header

<span id="page-17-2"></span>**[SRS\_BSW\_00369]** All AUTOSAR Basic Software Modules shall

Software Modules

via the API

<span id="page-17-5"></span>**[SRS\_BSW\_00371]** The passing of function pointers as API

compiler specific scope shall be placed and

by AUTOSAR Basic Software Modules shall

callback functions shall avoid return types

functions are allowed to have parameters

compiler specific scope shall be placed and organized in a compiler specific type and

not return specific development error codes

parameter is forbidden for all AUTOSAR Basic

18 of 110 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

organized in a single type header

return type shall be defined

other than void if possible

AUTOSAR CP R20-11

[\[SWS\\_MemMap\\_00002\]](#page-22-5) [\[SWS\\_MemMap\\_00003\]](#page-38-0) [\[SWS\\_MemMap\\_00005\]](#page-40-1) [\[SWS\\_MemMap\\_00006\]](#page-42-0) [\[SWS\\_MemMap\\_00007\]](#page-42-1) [\[SWS\\_MemMap\\_00010\]](#page-22-3) [\[SWS\\_MemMap\\_00011\]](#page-43-0) [\[SWS\\_MemMap\\_00013\]](#page-43-1) [\[SWS\\_MemMap\\_00015\]](#page-41-0) [\[SWS\\_MemMap\\_00016\]](#page-41-1) [\[SWS\\_MemMap\\_00018\]](#page-39-0) [\[SWS\\_MemMap\\_00020\]](#page-12-5) [\[SWS\\_MemMap\\_00022\]](#page-26-0) [\[SWS\\_MemMap\\_00023\]](#page-39-1) [\[SWS\\_MemMap\\_00026\]](#page-40-2) [\[SWS\\_MemMap\\_00027\]](#page-41-2) [\[SWS\\_MemMap\\_00028\]](#page-12-4) [\[SWS\\_MemMap\\_00029\]](#page-13-1) [\[SWS\\_MemMap\\_00032\]](#page-13-0) [\[SWS\\_MemMap\\_00033\]](#page-40-3) [\[SWS\\_MemMap\\_00034\]](#page-40-4) [\[SWS\\_MemMap\\_00035\]](#page-40-5) [\[SWS\\_MemMap\\_00036\]](#page-22-4) [\[SWS\\_MemMap\\_00037\]](#page-27-0) [\[SWS\\_MemMap\\_00038\]](#page-23-2) [\[SWS\\_MemMap\\_00039\]](#page-27-1) [\[SWS\\_MemMap\\_00040\]](#page-28-2) [\[SWS\\_MemMap\\_00041\]](#page-28-3)

[\[SWS\\_MemMap\\_00999\]](#page-108-1)

[\[SWS\\_MemMap\\_00999\]](#page-108-1)

[\[SWS\\_MemMap\\_00999\]](#page-108-1)

[\[SWS\\_MemMap\\_00999\]](#page-108-1)

[\[SWS\\_MemMap\\_00999\]](#page-108-1)

[\[SWS\\_MemMap\\_00002\]](#page-22-5)

[\[SWS\\_MemMap\\_00999\]](#page-108-1)

**Requirement Description Satisfied by**

readable module vendor identification

AUTOSAR Basic Software Module shall be named according the defined convention

<span id="page-18-19"></span>**[SRS\_BSW\_00378]** AUTOSAR shall provide a boolean type [\[SWS\\_MemMap\\_00999\]](#page-108-1)

identifier in the header file and in the module

memory shall be placed into separate c-files

shall specify which other configuration files from other modules they use at least in the

shall specify at least in the description which

<span id="page-18-15"></span>**[SRS\_BSW\_00385]** List possible error notifications [\[SWS\\_MemMap\\_00999\]](#page-108-1)

configuration parameters that are defined for

<span id="page-18-4"></span>**[SRS\_BSW\_00389]** Containers shall have names [\[SWS\\_MemMap\\_00999\]](#page-108-1)

<span id="page-18-7"></span><span id="page-18-6"></span>**[SRS\_BSW\_00392]** Parameters shall have a type [\[SWS\\_MemMap\\_00999\]](#page-108-1) **[SRS\_BSW\_00393]** Parameters shall have a range [\[SWS\\_MemMap\\_00999\]](#page-108-1)

shall specify the scope of the configuration

shall list all configuration parameter

for each parameter/container

shall specify the supported configuration classes for changing values and multiplicities

time are fixed before compilation starts

object code basis in the stage after compiling

segment and shall be loaded after the code

19 of 110 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

<span id="page-18-1"></span>**[SRS\_BSW\_00381]** No description [\[SWS\\_MemMap\\_00999\]](#page-108-1)

<span id="page-18-17"></span>**[SRS\_BSW\_00373]** The main processing function of each

reasons

<span id="page-18-21"></span>**[SRS\_BSW\_00374]** All Basic Software Modules shall provide a

<span id="page-18-14"></span>**[SRS\_BSW\_00375]** Basic Software Modules shall report wake-up

<span id="page-18-18"></span>**[SRS\_BSW\_00377]** A Basic Software Module can return a module specific types

<span id="page-18-22"></span>**[SRS\_BSW\_00379]** All software modules shall provide a module

<span id="page-18-20"></span>**[SRS\_BSW\_00380]** Configuration parameters being stored in

<span id="page-18-2"></span>**[SRS\_BSW\_00383]** The Basic Software Module specifications

<span id="page-18-0"></span>**[SRS\_BSW\_00384]** The Basic Software Module specifications

<span id="page-18-16"></span>**[SRS\_BSW\_00386]** The BSW shall specify the configuration for detecting an error

the same object

<span id="page-18-5"></span>**[SRS\_BSW\_00390]** Parameter content shall be unique within the

<span id="page-18-8"></span>**[SRS\_BSW\_00394]** The Basic Software Module specifications

<span id="page-18-9"></span>**[SRS\_BSW\_00395]** The Basic Software Module specifications

dependencies

<span id="page-18-10"></span>**[SRS\_BSW\_00396]** The Basic Software Module specifications

<span id="page-18-11"></span>**[SRS\_BSW\_00397]** The configuration parameters in pre-compile

and before linking

<span id="page-18-13"></span>**[SRS\_BSW\_00399]** Parameter-sets shall be located in a separate

<span id="page-18-12"></span>**[SRS\_BSW\_00398]** The link-time configuration is achieved on

parameters

<span id="page-18-3"></span>**[SRS\_BSW\_00388]** Containers shall be used to group

module

other modules they require

description

XML description file.

AUTOSAR CP R20-11

[\[SWS\\_MemMap\\_00999\]](#page-108-1)

[\[SWS\\_MemMap\\_00999\]](#page-108-1)

[\[SWS\\_MemMap\\_00999\]](#page-108-1)

[\[SWS\\_MemMap\\_00999\]](#page-108-1)

[\[SWS\\_MemMap\\_00999\]](#page-108-1)

[\[SWS\\_MemMap\\_00999\]](#page-108-1)

[\[SWS\\_MemMap\\_00999\]](#page-108-1)

[\[SWS\\_MemMap\\_00020\]](#page-12-5)

[\[SWS\\_MemMap\\_00999\]](#page-108-1)

[\[SWS\\_MemMap\\_00999\]](#page-108-1)

[\[SWS\\_MemMap\\_00999\]](#page-108-1)

[\[SWS\\_MemMap\\_00999\]](#page-108-1)

[\[SWS\\_MemMap\\_00999\]](#page-108-1)

[\[SWS\\_MemMap\\_00999\]](#page-108-1)

[\[SWS\\_MemMap\\_00999\]](#page-108-1)

[\[SWS\\_MemMap\\_00999\]](#page-108-1)

**Requirement Description Satisfied by**

of parameters after code has been loaded and

<span id="page-19-20"></span>**[SRS\_BSW\_00402]** Each module shall provide version information [\[SWS\\_MemMap\\_00999\]](#page-108-1)

configuration parameters shall be available

module is initialized shall be initialized with value 0 before any APIs of the BSW module is

read out the version information of a dedicated module implementation

configuration parameters shall be named according to a specific naming rule

defined by the Dem module and shall be retrieved by the other BSW modules from

<span id="page-19-16"></span>**[SRS\_BSW\_00410]** Compiler switches shall have defined values [\[SWS\\_MemMap\\_00999\]](#page-108-1)

apply a naming rule for enabling/disabling the

<span id="page-19-4"></span>**[SRS\_BSW\_00412]** No description [\[SWS\\_MemMap\\_00999\]](#page-108-1)

configuration structure as single parameter

report error events only after the DEM is fully

is implemented as "const" it should be placed

be describable with the means of the SW-C

20 of 110 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

not be allowed to enter a wait state

one module shall be separated into a

<span id="page-19-5"></span>**[SRS\_BSW\_00400]** Parameter shall be selected from multiple sets

started

<span id="page-19-19"></span>**[SRS\_BSW\_00401]** Documentation of multiple instances of

<span id="page-19-1"></span>**[SRS\_BSW\_00404]** BSW Modules shall support post-build configuration

<span id="page-19-2"></span>**[SRS\_BSW\_00405]** BSW Modules shall support multiple

called

configuration sets

<span id="page-19-8"></span>**[SRS\_BSW\_00407]** Each BSW module shall provide a function to

<span id="page-19-15"></span>**[SRS\_BSW\_00408]** All AUTOSAR Basic Software Modules

<span id="page-19-13"></span>**[SRS\_BSW\_00409]** All production code error ID symbols are

Dem configuration

<span id="page-19-17"></span>**[SRS\_BSW\_00411]** All AUTOSAR Basic Software Modules shall

existence of the API

<span id="page-19-14"></span>**[SRS\_BSW\_00413]** An index-based accessing of the instances of

<span id="page-19-0"></span>**[SRS\_BSW\_00415]** Interfaces which are provided exclusively for

<span id="page-19-6"></span>**[SRS\_BSW\_00416]** The sequence of modules to be initialized shall be configurable

operational.

Template

<span id="page-19-12"></span>**[SRS\_BSW\_00417]** Software which is not part of the SW-C shall

<span id="page-19-3"></span>**[SRS\_BSW\_00419]** If a pre-compile time configuration parameter

into a separate c-file

<span id="page-19-11"></span>**[SRS\_BSW\_00422]** Pre-de-bouncing of error status information is done within the DEM

<span id="page-19-9"></span>**[SRS\_BSW\_00423]** BSW modules with AUTOSAR interfaces shall

<span id="page-19-10"></span>**[SRS\_BSW\_00424]** BSW module main processing functions shall

dedicated header file

<span id="page-19-18"></span>**[SRS\_BSW\_00414]** Init functions shall have a pointer to a

BSW modules shall be done

<span id="page-19-7"></span>**[SRS\_BSW\_00406]** A static status variable denoting if a BSW

AUTOSAR CP R20-11

[\[SWS\\_MemMap\\_00999\]](#page-108-1)

[\[SWS\\_MemMap\\_00999\]](#page-108-1)

[\[SWS\\_MemMap\\_00999\]](#page-108-1)

[\[SWS\\_MemMap\\_00999\]](#page-108-1)

[\[SWS\\_MemMap\\_00999\]](#page-108-1)

[\[SWS\\_MemMap\\_00999\]](#page-108-1)

[\[SWS\\_MemMap\\_00999\]](#page-108-1)

[\[SWS\\_MemMap\\_00999\]](#page-108-1)

[\[SWS\\_MemMap\\_00999\]](#page-108-1)

[\[SWS\\_MemMap\\_00999\]](#page-108-1)

[\[SWS\\_MemMap\\_00999\]](#page-108-1)

[\[SWS\\_MemMap\\_00028\]](#page-12-4) [\[SWS\\_MemMap\\_00029\]](#page-13-1) [\[SWS\\_MemMap\\_00032\]](#page-13-0)

[\[SWS\\_MemMap\\_00999\]](#page-108-1)

[\[SWS\\_MemMap\\_00999\]](#page-108-1)

[\[SWS\\_MemMap\\_00999\]](#page-108-1)

[\[SWS\\_MemMap\\_00999\]](#page-108-1)

[\[SWS\\_MemMap\\_00999\]](#page-108-1)

**Requirement Description Satisfied by**

conditions of schedulable objects

specific order or sequence

write/transmit data path

initialized during startup

<span id="page-20-8"></span>**[SRS\_BSW\_00433]** Main processing functions are only allowed to

BSW Scheduler

<span id="page-20-9"></span>**[SRS\_BSW\_00438]** Configuration data shall be defined in a structure

<span id="page-20-1"></span>**[SRS\_BSW\_00441]** Naming convention for type, macro and function

<span id="page-20-14"></span>**[SRS\_BSW\_00449]** BSW Service APIs used by Autosar

ReturnType

<span id="page-20-16"></span>**[SRS\_BSW\_00451]** Hardware registers shall be protected if

available.

<span id="page-20-20"></span>**[SRS\_BSW\_00456]** A Header file shall be defined in order to

<span id="page-20-21"></span>**[SRS\_BSW\_00457]** Callback functions of Application software

<span id="page-20-12"></span>**[SRS\_BSW\_00447]** Standardizing Include file structure of BSW

<span id="page-20-13"></span>**[SRS\_BSW\_00448]** Module SWS shall not contain requirements from Other Modules

<span id="page-20-15"></span>**[SRS\_BSW\_00450]** A Main function of a un-initialized module shall return immediately

<span id="page-20-19"></span>**[SRS\_BSW\_00454]** An alternative interface without a parameter of

harmonize BSW Modules

<span id="page-20-0"></span>**[SRS\_BSW\_00437]** Memory mapping shall provide the possibility

<span id="page-20-11"></span>**[SRS\_BSW\_00440]** The callback function invocation by the BSW

of data which is shared between BSW

provide means to model the defined trigger

documented in the BSW module description

processing function(s) has to be executed in a

<span id="page-20-6"></span>**[SRS\_BSW\_00429]** Access to OS is restricted [\[SWS\\_MemMap\\_00999\]](#page-108-1)

processing functions for read/receive and

be called from task bodies provided by the

to define RAM segments which are not to be

<span id="page-20-10"></span>**[SRS\_BSW\_00439]** Enable BSW modules to handle interrupts [\[SWS\\_MemMap\\_00999\]](#page-108-1)

module shall follow the signature provided by RTE to invoke servers via Rte\_Call API

Modules Implementing Autosar Service

Application Software shall return a Std\_

concurrent access to these registers occur

category DATA\_REFERENCE shall be

<span id="page-20-18"></span><span id="page-20-17"></span>**[SRS\_BSW\_00452]** Classification of runtime errors [\[SWS\\_MemMap\\_00999\]](#page-108-1) **[SRS\_BSW\_00453]** BSW Modules shall be harmonized [\[SWS\\_MemMap\\_00999\]](#page-108-1)

components shall be invoked by the Basis SW

<span id="page-20-22"></span>**[SRS\_BSW\_00458]** Classification of production errors [\[SWS\\_MemMap\\_00999\]](#page-108-1)

21 of 110 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

<span id="page-20-2"></span>**[SRS\_BSW\_00425]** The BSW module description template shall

<span id="page-20-3"></span>**[SRS\_BSW\_00426]** BSW Modules shall ensure data consistency

modules

template

<span id="page-20-5"></span>**[SRS\_BSW\_00428]** A BSW module shall state if its main

<span id="page-20-7"></span>**[SRS\_BSW\_00432]** Modules should have separate main

<span id="page-20-4"></span>**[SRS\_BSW\_00427]** ISR functions shall be defined and

AUTOSAR CP R20-11

[\[SWS\\_MemMap\\_00999\]](#page-108-1)

[\[SWS\\_MemMap\\_00999\]](#page-108-1)

[\[SWS\\_MemMap\\_00999\]](#page-108-1)

[\[SWS\\_MemMap\\_00999\]](#page-108-1)

[\[SWS\\_MemMap\\_00999\]](#page-108-1)

[\[SWS\\_MemMap\\_00999\]](#page-108-1)

[\[SWS\\_MemMap\\_00006\]](#page-42-0) [\[SWS\\_MemMap\\_00038\]](#page-23-2)

[\[SWS\\_MemMap\\_00999\]](#page-108-1)

[\[SWS\\_MemMap\\_00999\]](#page-108-1)

[\[SWS\\_MemMap\\_00022\]](#page-26-0)

[\[SWS\\_MemMap\\_00999\]](#page-108-1)

[\[SWS\\_MemMap\\_00999\]](#page-108-1)

[\[SWS\\_MemMap\\_00999\]](#page-108-1)

[\[SWS\\_MemMap\\_00999\]](#page-108-1)

[\[SWS\\_MemMap\\_00999\]](#page-108-1)

[\[SWS\\_MemMap\\_00999\]](#page-108-1)

[\[SWS\\_MemMap\\_00999\]](#page-108-1)

**Requirement Description Satisfied by**

unique requirement Id / number

service offered by a BSW module in different

<span id="page-21-4"></span>**[SRS\_BSW\_00460]** Reentrancy Levels [\[SWS\\_MemMap\\_00999\]](#page-108-1)

satisfy all interfaces requested by the generic

<span id="page-21-7"></span>**[SRS\_BSW\_00463]** Naming convention of callout prototypes [\[SWS\\_MemMap\\_00999\]](#page-108-1)

regardless of the filesystem in which they are

that they only differ by the cases of their letters

<span id="page-21-8"></span>**[SRS\_BSW\_00466]** Classification of extended production errors [\[SWS\\_MemMap\\_00999\]](#page-108-1)

errors and extended production errors

production errors - the ability to heal from previously detected production errors

modules shall be specified in C90

<span id="page-21-14"></span>**[SRS\_BSW\_00473]** Classification of transient faults [\[SWS\\_MemMap\\_00999\]](#page-108-1)

<span id="page-21-15"></span>**[SRS\_BSW\_00478]** Timing limits of main functions [\[SWS\\_MemMap\\_00999\]](#page-108-1)

<span id="page-21-17"></span>**[SRS\_BSW\_00480]** NullPointer Errors shall follow a naming rule [\[SWS\\_MemMap\\_00999\]](#page-108-1)

22 of 110 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

<span id="page-21-3"></span>**[SRS\_BSW\_00459]** It shall be possible to concurrently execute a

partitions

module

used

<span id="page-21-5"></span>**[SRS\_BSW\_00461]** Modules called by generic modules shall

<span id="page-21-6"></span>**[SRS\_BSW\_00462]** All Standardized Autosar Interfaces shall have

<span id="page-21-1"></span>**[SRS\_BSW\_00464]** File names shall be considered case sensitive

<span id="page-21-0"></span>**[SRS\_BSW\_00465]** It shall not be allowed to name any two files so

<span id="page-21-9"></span>**[SRS\_BSW\_00467]** The init / deinit services shall only be called by BswM or EcuM

<span id="page-21-10"></span>**[SRS\_BSW\_00469]** Fault detection and healing of production

<span id="page-21-11"></span>**[SRS\_BSW\_00470]** Execution frequency of production error detection

<span id="page-21-12"></span>**[SRS\_BSW\_00471]** Do not cause dead-locks on detection of

<span id="page-21-13"></span>**[SRS\_BSW\_00472]** Avoid detection of two production errors with the same root cause.

<span id="page-21-2"></span>**[SRS\_BSW\_00477]** The functional interfaces of AUTOSAR BSW

<span id="page-21-16"></span>**[SRS\_BSW\_00479]** Interfaces for handling request from external

<span id="page-21-18"></span>**[SRS\_BSW\_00481]** Invalid configuration set selection errors shall follow a naming rule

<span id="page-21-19"></span>**[SRS\_BSW\_00482]** Get Version Informationfunction shall follow a naming rule

devices

AUTOSAR CP R20-11

[\[SWS\\_MemMap\\_00999\]](#page-108-1)

[\[SWS\\_MemMap\\_00999\]](#page-108-1)

[\[SWS\\_MemMap\\_00999\]](#page-108-1)

[\[SWS\\_MemMap\\_00028\]](#page-12-4) [\[SWS\\_MemMap\\_00029\]](#page-13-1) [\[SWS\\_MemMap\\_00032\]](#page-13-0)

[\[SWS\\_MemMap\\_00028\]](#page-12-4) [\[SWS\\_MemMap\\_00029\]](#page-13-1) [\[SWS\\_MemMap\\_00032\]](#page-13-0)

[\[SWS\\_MemMap\\_00999\]](#page-108-1)

[\[SWS\\_MemMap\\_00999\]](#page-108-1)

[\[SWS\\_MemMap\\_00999\]](#page-108-1)

[\[SWS\\_MemMap\\_00999\]](#page-108-1)

[\[SWS\\_MemMap\\_00999\]](#page-108-1)

[\[SWS\\_MemMap\\_00003\]](#page-38-0) [\[SWS\\_MemMap\\_00018\]](#page-39-0) [\[SWS\\_MemMap\\_00023\]](#page-39-1)

[\[SWS\\_MemMap\\_00999\]](#page-108-1)

[\[SWS\\_MemMap\\_00999\]](#page-108-1)

<span id="page-22-0"></span>**7 Functional specification**

file and is typically done via linker control files.

The memory mapping files include the compiler and linker specific keywords for memory allocation into header and source files. These keywords control the assignment of variables and functions to specific sections. Thereby implementations are independent from compiler and microcontroller specific properties. The assignment of the sections to dedicated memory areas / address ranges is not the scope of the memory mapping

<span id="page-22-2"></span>**[SWS\_MemMap\_00001]** dFor each build scenario (e.g. Boot loader, ECU Application)

<span id="page-22-5"></span>**[SWS\_MemMap\_00002]** dThe memory mapping file name shall be {Mip}\_MemMap.h for basic software modules and {componentTypeName}\_MemMap.h for software components where {Mip} is the Module implementation prefix and {component-TypeName} is the name of the software component type.c*[\(SRS\\_BSW\\_00361,](#page-17-1) [SRS\\_-](#page-17-0)*

Please note that the information of {Mip} is taken from the Basic Software Module Description of the related BSW module as described in [\[SWS\\_MemMap\\_00028\]](#page-12-4) and

<span id="page-22-3"></span>**[SWS\_MemMap\_00010]** dIf a compiler/linker does not require specific commands to implement the functionality of SWS Memory Mapping, the Memory Allocation Keyword defines might be undefined without further effect.c*[\(SRS\\_BSW\\_00006,](#page-14-1) [SRS\\_BSW\\_-](#page-15-0)*

<span id="page-22-4"></span>**[SWS\_MemMap\_00036]** dIf a compiler/linker does not support mandatory functionality for the kind of MemorySection used by the BSW module or software component the Memory Allocation Keyword shall be defined to raise an error.c*[\(SRS\\_BSW\\_00006,](#page-14-1)*

As described in [\[SWS\\_MemMap\\_00029\]](#page-13-1) the number of files depends on the number of [SwComponentType](#page-101-0)s in the input configuration. To determine the number of [Mem](#page-93-0)[orySection](#page-93-0)s the applicable [SwcImplementation](#page-101-1)s have to be known. These are described in an AUTOSAR environment with the [SwcToImplMapping](#page-105-0) in the [Sys](#page-106-0)[temMapping](#page-106-0) and / or via ECU Configuration values RteImplementationRef in a

[K](#page-93-0)nowing the [SwcImplementation](#page-101-1)s provides as well the number of [MemorySec-](#page-93-0)

23 of 110 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

an own set of memory mapping files has to be provided.c*[\(SRS\\_BSW\\_00328\)](#page-16-0)*

<span id="page-22-1"></span>**7.1 General issues**

*[BSW\\_00351\)](#page-17-0)*

**Example 7.1**

<sup>3</sup> #endif

[\[SWS\\_MemMap\\_00032\]](#page-13-0).

*[00306,](#page-15-0) [SRS\\_BSW\\_00351\)](#page-17-0)*

*[SRS\\_BSW\\_00306,](#page-15-0) [SRS\\_BSW\\_00351\)](#page-17-0)*

RteSwComponentType container.

<sup>1</sup> #ifdef EEP\_START\_SEC\_VAR\_CLEARED\_16 <sup>2</sup> #undef EEP\_START\_SEC\_VAR\_CLEARED\_16

[tion](#page-93-0)s which have to be identified for [\[SWS\\_MemMap\\_00027\]](#page-41-2). For more details about

Further on the total number of used [MemorySection](#page-93-0)s depends as well on the number of used BSW modules. These can be determined by the M1 instance of the [EcucValueCollection](#page-88-0) which refers to the [MemMap](#page-62-4)'s [EcucModuleConfigura](#page-87-2)[tionValues](#page-87-2). This [EcucValueCollection](#page-88-0) refers as well to [EcucModuleCon](#page-87-2)[figurationValues](#page-87-2) of other Bsw Modules which refer again to [BswImplementa](#page-83-1)[tion](#page-83-1)s via [moduleDescription](#page-88-1) references. Knowing the [BswImplementation](#page-83-1)s provides as well the number of [MemorySection](#page-93-0)s which have to be identified for [\[SWS\\_MemMap\\_00026\]](#page-40-2). For more details about the content of a [BswImplementa-](#page-83-1)

In [\[6\]](#page-9-7) further information is provided how Memory Mapping is used in the AUTOSAR

<span id="page-23-1"></span>**7.2.1 Requirements on implementations using memory mapping header files**

[\[SWS\\_MemMap\\_00038\]](#page-23-2) gives a recommendation to the granularity in which the different types of variables and code should be allocated in a C implementation. The referenced subsection [7.2.1.3](#page-29-0) and subsection [7.2.1.4](#page-34-0) defines the recommended names for those memory allocation keywords. Nevertheless a implementation may deviate from

Each AUTOSAR basic software module and software component should support the

24 of 110 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

the content of a [SwcImplementation](#page-101-1) see document [\[4\]](#page-9-5) and [\[5\]](#page-9-6).

[tion](#page-83-1) see document [\[5\]](#page-9-6).

<span id="page-23-2"></span>**[SWS\_MemMap\_00038]** d

• Table [7.1:](#page-29-1) Section Type VAR

• Table [7.2:](#page-30-0) Section Type VAR\_FAST

• Table [7.3:](#page-30-1) Section Type VAR\_SLOW

• Table [7.7:](#page-32-1) Section Type CONST

• Table [7.8:](#page-33-0) Section Type CALIB

• Table [7.4:](#page-31-0) Section Type INTERNAL\_VAR

• Table [7.9:](#page-33-1) Section Type CONFIG\_DATA

• Table [7.5:](#page-31-1) Section Type VAR\_SAVED\_ZONE

<span id="page-23-0"></span>**7.2 Mapping of variables and code**

**for BSW Modules and Software Components**

this recommendations, e.g. to implement supplementary requirements.

• Table [7.6:](#page-32-0) Section Type CONST\_SAVED\_RECOVERY\_ZONE

configuration of at least the following different memory types as described in

Methodology.

• Table [7.10:](#page-34-1) Section Type CODE

• Table [7.11:](#page-35-0) Section Type CALLOUT\_CODE

BOOLEAN, used for variables and constants of size 1 bit

structs and unions containing elements of maximum 8 bits.

structs and unions containing elements of maximum 16 bits

structs and unions containing elements of maximum 32 bits.

possible to use alignment 16 bit instead of 8 bit for this structure.

It is allowed to add module specific sections as they are mapped and thus are config-

The shortcut {ALIGNMENT} means the typical variable alignment. In order to avoid memory gaps variables are allocated separately according their size for the kind of memory sections where a high amount of variables is expected, e.g. VAR. Hereby it is the task of the implementer to ensure the proper granularity by defining memory sections with different {ALIGNMENT} postfixes for variables of different element sizes

It is the integrator's job to ensure via appropriate memory mapping configuration (i.e. using the proper alignment #pragmas or omitting them at all to let the compiler decide) that the platform specific alignment requirements of objects of the respective *size* are honored. Thereby the effective alignment can deviate from the {ALIGNMENT} post-fix.

8, used for variables and constants which have to be aligned to 8 bit. For instance used for variables and constants of size 8 bit or used for composite data types: arrays,

16, used for variables and constants which have to be aligned to 16 bit. For instance used for variables and constants of size 16 bit or used for composite data types: arrays,

32, used for variables and constants which have to be aligned to 32 bit. For instance used for variables and constants of size 32 bit or used for composite data types: arrays,

PTR, used for variables and constants whose value is the address of another variable,

UNSPECIFIED, used for variables, constants, structure, array and unions when *size* (alignment) does not fit the criteria of 8,16, 32 bit or PTR. For instance used for vari-

In case structures and unions, it shall be allowed to use an alignment larger than the bit size of the elements. For instance to facilitate copy instruction a structure may have minimum 2 byte alignment, even if members are byte aligned. In this case, it should be

The shortcut {INIT\_POLICY} means the initialization policy of variables. Possible

25 of 110 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

• NO\_INIT, used for variables that are never cleared and never initialized.

• Table [7.12:](#page-36-0) Section Type CODE\_FAST

• Table [7.13:](#page-36-1) Section Type CODE\_SLOW

urable within the module's configuration file.

as described below.

so called pointers.

ables and constants of unknown size

INIT\_POLICY postfixes are:

• CLEARED, used for variables that are cleared to zero after every reset.

• INIT, used for variables that are initialized with values after every reset.

on reset.

power on reset.

*[00437,](#page-20-0) [SRS\\_BSW\\_00351\)](#page-17-0)*

variables which shall survive resets only.

voltage due to lost ECC. This includes:

• POWER\_ON\_CLEARED, used for variables that are cleared to zero only after power

• POWER\_ON\_INIT, used for variables that are initialized with values only after

Use INIT or CLEARED also for those variables which might be initialized at a later time in the program flow, e.g. by an initialization routine. NO\_INIT shall be used for

Note 1: For microcontrollers / processors which are equipped with Error Correction Codes (ECC), the hardware needs to initialize the according memory in case of under

• Any 'normal' system RAM without external supply, which needs to be initialized when the microcontroller voltage drops below a threshold as the ECC codes be-

• Any 'standby' supplied RAM, which needs to be initialized when the standby volt-

As a consequence NO\_INIT symbols cannot be stored inside of those memory areas.

Note 2: Please consider that microcontrollers / processors with embedded LBIST (Logical Build In Self Test), MBIST (Memory Build In Self Test) will initialize a specified amount of memory when those tests are executed. So these memory devices shall not be used for NO\_INIT, POWER\_ON\_INIT, POWER\_ON\_CLEARED.c*[\(SRS\\_BSW\\_-](#page-20-0)*

26 of 110 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

come invalid. This usually happens in case of a cold power on reset.

age drops below a threshold and the ECC codes become invalid.

<span id="page-26-0"></span>**[SWS\_MemMap\_00022]** dThe keywords to be used before inclusion of the memory mapping header file shall use the templates <PREFIX>\_START\_SEC\_<NAME> or

• <PREFIX> is composed according <snp>[\_<vi>\_<ai>] for basic software

**–** <snp> is the Section Name Prefix which shall be the Module Abbreviation from the BSW Module list (e.g. "EEP" or "CAN") in upper case letters of the BSW module. For the generation of the MemMap.h file following rules apply:

∗ <snp> shall be the [BswModuleDescription](#page-84-0)'s [shortName](#page-96-0) converted in upper case letters if no [SectionNamePrefix](#page-100-0) is defined for the [Mem-](#page-93-0)

∗ <snp> shall be the symbol of the [SectionNamePrefix](#page-100-0) associated to the [MemorySection](#page-93-0) if a [SectionNamePrefix](#page-100-0) is defined for the [Mem-](#page-93-0)

**–** <vi> is the [vendorId](#page-92-0) of the BSW module, which shall be in upper case.

The sub part in squared brackets [\_<vi>\_<ai>] is omitted if no [vendorApi-](#page-83-0)[Infix](#page-83-0) is defined for the Basic Software Module which indicates that it does not

• <PREFIX> is the [shortName](#page-96-0) of the software component type for software components (case sensitive) if no [SectionNamePrefix](#page-100-0) is defined for the [Memory-](#page-93-0)

• <PREFIX> is the symbol of the [SectionNamePrefix](#page-100-0) if a [SectionNamePre-](#page-100-0)

• <NAME> is the [shortName](#page-96-0) of the [MemorySection](#page-93-0) described in Basic Software Module Description or a Software Component Description (case sensitive) if the

• <NAME> is the [symbol](#page-95-0) of the [MemorySection](#page-93-0) described in Basic Software Module Description or a Software Component Description (case sensitive) if the [Mem-](#page-93-0)

27 of 110 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

**–** <ai> is the [vendorApiInfix](#page-83-0) of the BSW module, which shall be in upper

<PREFIX>\_STOP\_SEC\_<NAME>

[orySection](#page-93-0).

[orySection](#page-93-0).

modules where

case.

OR

OR

AND

OR

[Section](#page-93-0).

use multiple instantiation.

[fix](#page-100-0) is defined for the [MemorySection](#page-93-0).

[MemorySection](#page-93-0) has no [symbol](#page-95-0) attribute defined.

[orySection](#page-93-0) has a [symbol](#page-95-0) attribute defined.

c*[\(SRS\\_BSW\\_00441,](#page-20-1) [SRS\\_BSW\\_00351\)](#page-17-0)*

Where:

Please note if the Memory Allocation Keywords shall appear in capital letters in the code the related [MemorySection](#page-93-0)s in the Basic Software Module Description or Soft-

<span id="page-27-0"></span>**[SWS\_MemMap\_00037]** dThe part <NAME> from [\[SWS\\_MemMap\\_00022\]](#page-26-0) may contain the following ASIL keywords to indicate the restriction/qualifications: {safety} =

The {safety} tag is optional and indicates the maximum possible safety level. Downscaling in the project is possible inside memory mapping header files. If no {safety} keyword is added the default shall be treated as QM (without any ASIL qualification).c

<span id="page-27-1"></span>**[SWS\_MemMap\_00039]** dThe part <NAME> from [\[SWS\\_MemMap\\_00022\]](#page-26-0) shall contain the following core scope keywords to indicate the restriction/qualifications:

• GLOBAL is code/data which can be executed/accessed by any core in case of

• LOCAL code/data must be mapped by the integrator to a specific core (Core 0,

The {coreScope} tag can be considered optional in case it is GLOBAL. Means in case no {coreScope} keyword is added the default shall be treated as GLOBAL. Instead

Background: Scope of LOCAL SwAddrMethod is visible and can not be mixed up with

The usage of {coreScope} LOCAL is limited to the section types it is specified for. In addition for section types VAR, VAR\_FAST, VAR\_SLOW, INTERNAL\_VAR the usage of {coreScope} is only perrmitted for {INIT\_POLICY} equal to CLEARED or INIT. This restriction shall reduce the complexity of memory layouts and reduce the amount of memory holes due to typical allocation restrictions non initialized memory sections.

Application hint: It's an integrator decision to map memory section with the GLOBAL property to a core specific memory section. For instance this can be utilized to optimize the performance if the majority of memory accesses occur from a specific core. Nevertheless such a mapping prerequisites, that the core specific memory is also ac-

Please note that the name part <NAME> according [\[SWS\\_MemMap\\_00022\]](#page-26-0) is provided either by [MemorySection](#page-93-0).[shortName](#page-96-0) or [MemorySection](#page-93-0).[symbol](#page-95-0). In order to provide the safety information the name part according [\[SWS\\_MemMap\\_00037\]](#page-27-0) needs to be part of the [MemorySection](#page-93-0).[shortName](#page-96-0) or [MemorySection](#page-93-0).[sym](#page-95-0)[bol](#page-95-0) respectively. To provide the core scope qualification the name part according

28 of 110 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

ware Component Description have to be named with capital letters.

QM, ASIL\_A, ASIL\_B, ASIL\_C, ASIL\_D

Core 1, ...) in case of multi-core ECUs.

the {coreScope} tag LOCAL shall be considered as mandatory.

In this regard the [constr\_1402] in the document [\[4\]](#page-9-5) is defined.

*[\(SRS\\_BSW\\_00351\)](#page-17-0)*

{coreScope} =

multi-core ECUs.

GLOBAL SwAddrMethods.

cessible by the other cores.

c*[\(SRS\\_BSW\\_00351\)](#page-17-0)*

[\[SWS\\_MemMap\\_00039\]](#page-27-1) needs to be part of the [MemorySection](#page-93-0).[shortName](#page-96-0) or

Those are applied in the recommendations provided in subsection [7.2.1.3](#page-29-0) and subsec-

To increase the performance some multi core architectures work with core local memory areas. As a consequence the access speed to specific memory areas depends on the core where the code is executed. For instance a BSW module which is multi core capable by implementation of the Master/Satellite-approach is usually beneficial to split the interface of the BSW module from the "Master" functionality implementation. Another use case is to split a BSW module with several distinct features in different memory parts. Those memory parts are typically composed out of a set of sections (CODE, CONST, VAR) used or the implementation of the feature. This support that those memory parts can be assigned to set of physical controller memories

<span id="page-28-2"></span>**[SWS\_MemMap\_00040]** dWhen a BSW module or Software Component is split into allocatable memory parts the <PREFIX> as described in [\[SWS\\_MemMap\\_00022\]](#page-26-0) shall

<span id="page-28-3"></span>**[SWS\_MemMap\_00041]** dWhen a BSW module or Software Component is split into allocatable memory parts the resulting <PREFIX> as specified in [\[SWS\\_MemMap\\_00040\]](#page-28-2) (inclusive [\_<vi>\_<ai>]) shall be described as a [Section-](#page-100-0)[NamePrefix](#page-100-0) and all belonging [MemorySection](#page-93-0)s.[prefix](#page-94-0) needs to reference the

There are basically two different kinds of constants in the implementation of an

29 of 110 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

<PREFIX> = <snp>[\_<vi>\_<ai>]\_<feature>c*[\(SRS\\_BSW\\_00351\)](#page-17-0)*

Therefore the usual patterns for Memory Allocation Keywords are {PREFIX}\\_START\\_SEC\\_CODE[\\_{codePeriode}][\\_{safety}][\\_{coreScope}] {PREFIX}\\_STOP\\_SEC\\_CODE[\\_{codePeriode}][\\_{safety}][\\_{coreScope}]

{PREFIX}\\_START\\_SEC\\_CONST[\\_{accessPeriod}][\\_{safety}][\\_{coreScope}] {PREFIX}\\_STOP\\_SEC\\_CONST[\\_{accessPeriod}][\\_{safety}][\\_{coreScope}]

<span id="page-28-0"></span>**7.2.1.1 Splitting of modules in allocatable memory parts**

being close to the main user of the feature.

[SectionNamePrefix](#page-100-0).c*[\(SRS\\_BSW\\_00351\)](#page-17-0)*

<span id="page-28-1"></span>**7.2.1.2 config constants versus non-config constants**

Please note the example given in [7.3.5.](#page-57-0)

AUTOSAR BSW Module.

be sub-structured in the following way:

{PREFIX}\\_START\\_SEC\\_VAR\\_{INIT\\_POLICY}[\\_{safety}][\\_{coreScope}]\\_{ALIGNMENT} {PREFIX}\\_STOP\\_SEC\\_VAR\\_{INIT\\_POLICY}[\\_{safety}][\\_{coreScope}]\\_{ALIGNMENT}

[MemorySection](#page-93-0).[symbol](#page-95-0).

tion [7.2.1.4.](#page-34-0)

1. Constants which are used to implement a configurable behavior. For the different config classes of config data (i.e. everything that is placed in <Mip>\_Lcfg.c

Note: {configClass} may only be PREBUILD or POSTBUILD. Thereby PRE-BUILD represents both Pre-Compile time and Link time configuration

2. Constants which are used to implement a fixed value which is not related to the configuration methodology of AUTOSAR. For non-config constants (i.e. everything that is placed in <Mip>.[ch] or <Mip>\_<Implementation Exten-

The table below defines recommended keywords for variable and constant sections:

[\_{coreScope}]\_{ALIGNMENT}

[\_{coreScope}]\_{ALIGNMENT}

name part may be omitted.

*Description* To be used for all global or static variables.

may be omitted.

{INIT\_POLICY}

{PREFIX}\_START\_SEC\_VAR\_{INIT\_POLICY}[\_{safety}]

{PREFIX}\_STOP\_SEC\_VAR\_{INIT\_POLICY}[\_{safety}]

Local}. In case of coreGlobal the attribute may be omitted.

30 of 110 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

The name part \_{safety} shall contain the safety integrity level with at most one of the strings QM, ASIL\_A, ASIL\_B, ASIL\_C, ASIL\_D. In case of QM the

The name part \_{coreScope} shall contain the core scope qualification with at most one of the strings GLOBAL, LOCAL. In case of GLOBAL the name part

In the related SwAddrMethod one option attribute shall describe the safety integrity level with the possible values {safetyQM, safetyAsilA, safetyAsilB, safetyAsilC, safetyAsilD}. In case of safetyQM the attribute may be omitted. In the related SwAddrMethod one option attribute shall describe the core scope qualification with at most one of the possible values {coreGlobal, core

sion>.[ch]) the Syntax of Memory Allocation Keywords are: {PREFIX}\\_START\\_SEC\\_CONST[\\_{accessPeriod}][\\_{safety}][\\_{coreScope}] {PREFIX}\\_STOP\\_SEC\\_CONST[\\_{accessPeriod}][\\_{safety}][\\_{coreScope}]

and <Mip>\_PBcfg.c) the syntax of Memory Allocation Keywords are: {PREFIX}\\_START\\_SEC\\_CONFIG\\_DATA\\_{configClass}[\\_{safety}]\\_{ALIGNMENT} {PREFIX}\\_STOP\\_SEC\\_CONFIG\\_DATA\\_{configClass}[\\_{safety}]\\_{ALIGNMENT}

data.

See table [7.9.](#page-33-1)

See table [7.7.](#page-32-1)

<span id="page-29-0"></span>**7.2.1.3 Data Sections**

<span id="page-29-1"></span>*Syntax of Memory Allo-*

*Memory Section Type* VAR

*Section Initialization*

*Status* –

*Policy*

*cation Keyword*

**Table 7.1: Section Type VAR**

• high number of accesses in source code

Local}. In case of coreGlobal the attribute may be omitted.

**Table 7.2: Section Type VAR\_FAST**

[\_{coreScope}]\_{ALIGNMENT}

[\_{coreScope}]\_{ALIGNMENT}

31 of 110 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

{PREFIX}\_START\_SEC\_VAR\_SLOW\_{INIT\_POLICY}[\_{safety}]

{PREFIX}\_STOP\_SEC\_VAR\_SLOW\_{INIT\_POLICY}[\_{safety}]

[\_{coreScope}]\_{ALIGNMENT}

[\_{coreScope}]\_{ALIGNMENT}

• accessed bitwise • frequently used

name part may be omitted.

*Description* To be used for all global or static variables.

ing properties:

and runtime.

may be omitted.

{INIT\_POLICY}

{PREFIX}\_START\_SEC\_VAR\_FAST\_{INIT\_POLICY}[\_{safety}]

{PREFIX}\_STOP\_SEC\_VAR\_FAST\_{INIT\_POLICY}[\_{safety}]

To be used for all global or static variables that have at least one of the follow-

Some platforms allow the use of bit instructions for variables located in this specific RAM area as well as shorter addressing instructions. This saves code

The name part \_{safety} shall contain the safety integrity level with at most one of the strings QM, ASIL\_A, ASIL\_B, ASIL\_C, ASIL\_D. In case of QM the

The name part \_{coreScope} shall contain the core scope qualification with at most one of the strings GLOBAL, LOCAL. In case of GLOBAL the name part

In the related SwAddrMethod one option attribute shall describe the safety integrity level with the possible values {safetyQM, safetyAsilA, safetyAsilB, safetyAsilC, safetyAsilD}. In case of safetyQM the attribute may be omitted. In the related SwAddrMethod one option attribute shall describe the core scope qualification with at most one of the possible values {coreGlobal, core

<span id="page-30-0"></span>*Syntax of Memory Allo-*

*Memory Section Type* VAR

*Section Initialization*

<span id="page-30-1"></span>*Syntax of Memory Allo-*

*cation Keyword*

*Status* –

*Policy*

*cation Keyword*

The name part \_{safety} shall contain the safety integrity level with at most one of the strings QM, ASIL\_A, ASIL\_B, ASIL\_C, ASIL\_D. In case of QM the

The name part \_{coreScope} shall contain the core scope qualification with at most one of the strings GLOBAL, LOCAL. In case of GLOBAL the name part

In the related SwAddrMethod one option attribute shall describe the safety integrity level with the possible values {safetyQM, safetyAsilA, safetyAsilB, safetyAsilC, safetyAsilD}. In case of safetyQM the attribute may be omitted. In the related SwAddrMethod one option attribute shall describe the core scope qualification with at most one of the possible values {coreGlobal, core

{PREFIX}\_START\_SEC\_INTERNAL\_VAR\_{INIT\_POLICY}[\_{safety}]

{PREFIX}\_STOP\_SEC\_INTERNAL\_VAR\_{INIT\_POLICY}[\_{safety}]

The name part \_{safety} shall contain the safety integrity level with at most one of the strings QM, ASIL\_A, ASIL\_B, ASIL\_C, ASIL\_D. In case of QM the

The name part \_{coreScope} shall contain the core scope qualification with at most one of the strings GLOBAL, LOCAL. In case of GLOBAL the name part

In the related SwAddrMethod one option attribute shall describe the safety integrity level with the possible values {safetyQM, safetyAsilA, safetyAsilB, safetyAsilC, safetyAsilD}. In case of safetyQM the attribute may be omitted. In the related SwAddrMethod one option attribute shall describe the core scope qualification with at most one of the possible values {coreGlobal, core

Local}. In case of coreGlobal the attribute may be omitted.

**Table 7.3: Section Type VAR\_SLOW**

*Description* To be used for global or static variables those are accessible from a calibration

Local}. In case of coreGlobal the attribute may be omitted.

**Table 7.4: Section Type INTERNAL\_VAR**

<span id="page-31-1"></span>32 of 110 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

[\_{coreScope}]\_{ALIGNMENT}

[\_{coreScope}]\_{ALIGNMENT}

name part may be omitted.

may be omitted.

{INIT\_POLICY}

*Description* To be used for all infrequently accessed global or static variables.

name part may be omitted.

may be omitted.

{INIT\_POLICY}

tool.

*Memory Section Type* VAR

*Section Initialization*

<span id="page-31-0"></span>*Syntax of Memory Allo-*

*Memory Section Type* VAR

*Section Initialization*

*Status* –

*Policy*

*cation Keyword*

*Status* –

*Policy*

{PREFIX}\_START\_SEC\_VAR\_SAVED\_ZONE{anyName

{PREFIX}\_STOP\_SEC\_VAR\_SAVED\_ZONE{anyName

{anyNamePart} denotes the specific content of the saved zone.

In the related SwAddrMethod the sectionInitializationPolicy attribute shall be

The name part \_{safety} shall contain the safety integrity level with at most one of the strings QM, ASIL\_A, ASIL\_B, ASIL\_C, ASIL\_D. In case of QM the

In the related SwAddrMethod one option attribute shall describe the safety integrity level with the possible values {safetyQM, safetyAsilA, safetyAsilB, safetyAsilC, safetyAsilD}. In case of safetyQM the attribute may be omitted.

{PREFIX}\_START\_SEC\_CONST\_SAVED\_RECOVERY\_ZONE{anyName

{PREFIX}\_STOP\_SEC\_CONST\_SAVED\_RECOVERY\_ZONE{anyName

{anyNamePart} denotes the specific content of the recovery zone.

The name part \_{safety} shall contain the safety integrity level with at most one of the strings QM, ASIL\_A, ASIL\_B, ASIL\_C, ASIL\_D. In case of QM the

In the related SwAddrMethod one option attribute shall describe the safety integrity level with the possible values {safetyQM, safetyAsilA, safetyAsilB, safetyAsilC, safetyAsilD}. In case of safetyQM the attribute may be omitted.

Part}[\_{safety}]\_{ALIGNMENT}

Part}[\_{safety}]\_{ALIGNMENT}

set to NO-INIT.

NO\_INIT

name part may be omitted.

*Description* To be used for RAM buffers of variables saved in non volatile memory.

**Table 7.5: Section Type VAR\_SAVED\_ZONE**

Part}[\_{safety}]\_{ALIGNMENT}

Part}[\_{safety}]\_{ALIGNMENT}

name part may be omitted.

*Description* To be used for ROM buffers of variables saved in non volatile memory.

**Table 7.6: Section Type CONST\_SAVED\_RECOVERY\_ZONE**

[\_{safety}]\_{ALIGNMENT}

[\_{safety}]\_{ALIGNMENT}

33 of 110 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

{PREFIX}\_START\_SEC\_CONST[\_{accessPeriod}]

{PREFIX}\_STOP\_SEC\_CONST[\_{accessPeriod}]

*Syntax of Memory Allo-*

*Memory Section Type* VAR

*Section Initialization*

<span id="page-32-0"></span>*Syntax of Memory Allo-*

*Memory Section Type* CONST

-

*Section Initialization*

<span id="page-32-1"></span>*Syntax of Memory Allo-*

*cation Keyword*

*Status* –

*Policy*

*cation Keyword*

*Status* –

*Policy*

*cation Keyword*

{accessPeriod} is the typical period time value and unit of the ExecutableEntitys in this MemorySection. The name part \_{accessPeriod} is optional. Units

Please note that deviations from this typical period time are possible due to integration decisions (e.g. RTEEvent To Task Mapping). Further on in special modes of the ECU the code may be scheduled with a higher or lower period. The name part \_{safety} shall contain the safety integrity level with at most one of the strings QM, ASIL\_A, ASIL\_B, ASIL\_C, ASIL\_D. In case of QM the

In the related SwAddrMethod one option attribute shall describe the safety integrity level with the possible values {safetyQM, safetyAsilA, safetyAsilB, safetyAsilC, safetyAsilD}. In case of safetyQM the attribute may be omitted.

The name part \_{safety} shall contain the safety integrity level with at most one of the strings QM, ASIL\_A, ASIL\_B, ASIL\_C, ASIL\_D. In case of QM the

In the related SwAddrMethod one option attribute shall describe the safety integrity level with the possible values {safetyQM, safetyAsilA, safetyAsilB, safetyAsilC, safetyAsilD}. In case of safetyQM the attribute may be omitted.

{PREFIX}\_START\_SEC\_CONFIG\_DATA\_{configClass}[\_{safety}]

{PREFIX}\_STOP\_SEC\_CONFIG\_DATA\_{configClass}[\_{safety}]

For example: 100US, 400US, 1MS, 5MS, 10MS, 20MS, 100MS, 1S

*Description* To be used for global or static constants.

• US microseconds • MS milli second

name part may be omitted.

name part may be omitted.

**Table 7.7: Section Type CONST**

**Table 7.8: Section Type CALIB**

34 of 110 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

{PREFIX}\_START\_SEC\_CALIB[\_{safety}]\_{ALIGNMENT} {PREFIX}\_STOP\_SEC\_CALIB[\_{safety}]\_{ALIGNMENT}

• S second

are:

-

*Description* To be used for calibration constants.

-

\_{ALIGNMENT}

\_{ALIGNMENT}

*Memory Section Type* CONST

*Memory Section Type* CALPRM

*Section Initialization*

<span id="page-33-0"></span>*Syntax of Memory Allo-*

*Section Initialization*

<span id="page-33-1"></span>*Syntax of Memory Allo-*

*cation Keyword*

*Status* –

*Policy*

*cation Keyword*

*Status* –

*Policy*

*Description* Constants with attributes that show that they reside in one segment for module

**Table 7.9: Section Type CONFIG\_DATA**

There are different kinds of execution code sections. This code sections shall be identified with dedicated keywords. If a section is not supported by the integrator and micro controller then be aware that the keyword is ignored. The table below defines recom-

35 of 110 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

[\_{coreScope}]

[\_{coreScope}]

{PREFIX}\_START\_SEC\_CODE[\_{codePeriod}][\_{safety}]

{PREFIX}\_STOP\_SEC\_CODE[\_{codePeriod}][\_{safety}]

The name part \_{safety} shall contain the safety integrity level with at most one of the strings QM, ASIL\_A, ASIL\_B, ASIL\_C, ASIL\_D. In case of QM the

The name part {configClass} shall contain the configClass with one of the

In the related SwAddrMethod one option attribute shall describe the safety integrity level with the possible values {safetyQM, safetyAsilA, safetyAsilB, safetyAsilC, safetyAsilD}. In case of safetyQM the attribute may be omitted. In the related SwAddrMethod one option attribute shall describe the config Class with the possible values {configClassPreBuild, configClassPostBuild}.

configuration.

*Memory Section Type* CONFIG-DATA

mended keywords for code sections:

-

*Section Initialization*

*Status* –

<span id="page-34-0"></span>**7.2.1.4 Code Sections**

<span id="page-34-1"></span>*Syntax of Memory Allo-*

*cation Keyword*

*Policy*

name part may be omitted.

strings PREBUILD or POSTBUILD.

*Description* To be used for mapping code to application block, boot block, external flash

• US microseconds • MS milli second

name part may be omitted.

may be omitted.

-

*Memory Section Type* CODE

*Section Initialization*

<span id="page-35-0"></span>*Syntax of Memory Allo-*

*Memory Section Type* CODE

*cation Keyword*

*Status* –

*Policy*

• S second

{codePeriod} is the typical period time value and unit of the ExecutableEntitys in this MemorySection. The name part \_{codePeriod} is optional. Units are:

Please note that deviations from this typical period time are possible due to integration decisions (e.g. RTEEvent To Task Mapping). Further on in special modes of the ECU the code may be scheduled with a higher or lower period. The name part \_{safety} shall contain the safety integrity level with at most one of the strings QM, ASIL\_A, ASIL\_B, ASIL\_C, ASIL\_D. In case of QM the

The name part \_{coreScope} shall contain the core scope qualification with at most one of the strings GLOBAL, LOCAL. In case of GLOBAL the name part

In the related SwAddrMethod one option attribute shall describe the safety integrity level with the possible values {safetyQM, safetyAsilA, safetyAsilB, safetyAsilC, safetyAsilD}. In case of safetyQM the attribute may be omitted. In the related SwAddrMethod one option attribute shall describe the core scope qualification with at most one of the possible values {coreGlobal, core

{PREFIX}\_START\_SEC\_CALLOUT\_CODE[\_{safety}][\_{coreScope}] {PREFIX}\_STOP\_SEC\_CALLOUT\_CODE[\_{safety}][\_{coreScope}]

The name part \_{safety} shall contain the safety integrity level with at most one of the strings QM, ASIL\_A, ASIL\_B, ASIL\_C, ASIL\_D. In case of QM the

The name part \_{coreScope} shall contain the core scope qualification with at most one of the strings GLOBAL, LOCAL. In case of GLOBAL the name part

In the related SwAddrMethod one option attribute shall describe the safety integrity level with the possible values {safetyQM, safetyAsilA, safetyAsilB, safetyAsilC, safetyAsilD}. In case of safetyQM the attribute may be omitted. In the related SwAddrMethod one option attribute shall describe the core scope qualification with at most one of the possible values {coreGlobal, core

Local}. In case of coreGlobal the attribute may be omitted.

**Table 7.10: Section Type CODE**

*Description* To be used for mapping callouts of the BSW Modules which shall typically use

Local}. In case of coreGlobal the attribute may be omitted.

36 of 110 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

the global linker settings for callouts.

name part may be omitted.

may be omitted.

For example: 100US, 400US, 1MS, 5MS, 10MS, 20MS, 100MS, 1S

etc.

*Section Initialization*

<span id="page-36-0"></span>*Syntax of Memory Allo-*

*Memory Section Type* CODE

*Section Initialization*

<span id="page-36-1"></span>*Syntax of Memory Allo-*

*cation Keyword*

*Status* –

*Policy*

*cation Keyword*

*Status* –

-

**Table 7.11: Section Type CALLOUT\_CODE**

*Description* To be used for code that shall go into fast code memory segments.

name part may be omitted.

may be omitted.

-

{PREFIX}\_START\_SEC\_CODE\_FAST[\_{safety}][\_{coreScope}] {PREFIX}\_STOP\_SEC\_CODE\_FAST[\_{safety}][\_{coreScope}]

The FAST sections should be used when the execution does not happen in a well defined period times but with the knowledge of high frequent access and /or high execution time. For example, a callback for a frequent notification. The name part \_{safety} shall contain the safety integrity level with at most one of the strings QM, ASIL\_A, ASIL\_B, ASIL\_C, ASIL\_D. In case of QM the

The name part \_{coreScope} shall contain the core scope qualification with at most one of the strings GLOBAL, LOCAL. In case of GLOBAL the name part

In the related SwAddrMethod one option attribute shall describe the safety integrity level with the possible values {safetyQM, safetyAsilA, safetyAsilB, safetyAsilC, safetyAsilD}. In case of safetyQM the attribute may be omitted. In the related SwAddrMethod one option attribute shall describe the core scope qualification with at most one of the possible values {coreGlobal, core

{PREFIX}\_START\_SEC\_CODE\_SLOW[\_{safety}][\_{coreScope}] {PREFIX}\_STOP\_SEC\_CODE\_SLOW[\_{safety}][\_{coreScope}]

Local}. In case of coreGlobal the attribute may be omitted.

**Table 7.12: Section Type CODE\_FAST**

37 of 110 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

*Policy*

The SLOW sections should be used when the execution does not happen in a well defined period times but with the knowledge of low frequent access. For

The name part \_{safety} shall contain the safety integrity level with at most one of the strings QM, ASIL\_A, ASIL\_B, ASIL\_C, ASIL\_D. In case of QM the

The name part \_{coreScope} shall contain the core scope qualification with at most one of the strings GLOBAL, LOCAL. In case of GLOBAL the name part

In the related SwAddrMethod one option attribute shall describe the safety integrity level with the possible values {safetyQM, safetyAsilA, safetyAsilB, safetyAsilC, safetyAsilD}. In case of safetyQM the attribute may be omitted. In the related SwAddrMethod one option attribute shall describe the core scope qualification with at most one of the possible values {coreGlobal, core

Local}. In case of coreGlobal the attribute may be omitted.

**Table 7.13: Section Type CODE\_SLOW**

38 of 110 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

*Description* To be used for code that shall go into slow code memory segments.

name part may be omitted.

may be omitted.

-

*Memory Section Type* CODE

*Section Initialization*

*Status* –

*Policy*

example, a callback in case of seldom error.

<span id="page-38-0"></span>**[SWS\_MemMap\_00003]** dEach AUTOSAR basic software module and software component shall wrap declaration and definition of code, variables and constants using the

3. Declaration/definition of code, variables or constants belonging to the specified

For code which is invariably implemented as inline function the wrapping with Memory Allocation Keywords is not required.c*[\(SRS\\_BSW\\_00006,](#page-14-1) [SRS\\_BSW\\_00306,](#page-15-0) [SRS\\_-](#page-17-0)*

The implementations of AUTOSAR basic software modules or AUTOSAR software components are not allowed to rely on an implicit assignment of objects to default sections because properties of default sections are platform and tool dependent. There-

For code which is implemented with the LOCAL\_INLINE macro of the "Compiler.h" the wrapping with Memory Allocation Keywords is required. In the case that the LOCAL\_INLINE is set to the inline keyword of the compiler the related Memory Allocation Keywords shall not define any linker section assignments or change the addressing behavior because this is already set by the environment of the calling function where the code is inlined. In the case that the LOCAL\_INLINE is set to empty the related Memory Allocation Keywords shall be configured like for regular code. For code which his implemented with the INLINE macro of the "Compiler.h" the wrapping with Memory Allocation Keywords is required at least for the code which is remaining if INLINE is set

Please note as well that in the Basic Software Module Description the [MemorySec](#page-93-0)[tion](#page-93-0) related to the used Memory Allocation Keywords has to document the usage of INLINE and LOCAL\_INLINE in the option attribute. For further information see [\[5\]](#page-9-6).

Additional option attribute values are predefined in document [\[4\]](#page-9-5), [TPS\_SWCT\_-

The inclusion of the memory mapping header files within the code is a MISRA violation. As neither executable code nor symbols are included (only pragmas) this violation is

39 of 110 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

1. Definition of start symbol for module memory section

4. Definition of stop symbol for module memory section

fore this style of code implementation is not platform independent.

2. Inclusion of the memory mapping header file

5. Inclusion of the memory mapping header file

following mechanism:

section

**Application hint:**

**Application hint:**

to empty.

01456].

*[BSW\\_00351,](#page-17-0) [SRS\\_BSW\\_00477\)](#page-21-2)*

an approved exception without side effects.

The start and stop symbols for section control are configured with section identifiers defined in the inclusion of memory mapping header file. For details on configuring

<span id="page-39-0"></span>**[SWS\_MemMap\_00018]** dEach AUTOSAR basic software module and software component shall support, for all C-objects, the configuration of the assignation to one of the memory types (code, variables and constants).c*[\(SRS\\_BSW\\_00306,](#page-15-0) [SRS\\_BSW\\_-](#page-17-0)*

<span id="page-39-1"></span>**[SWS\_MemMap\_00023]** dMemory mapping header files shall not be included inside the body of a function.c*[\(SRS\\_BSW\\_00306,](#page-15-0) [SRS\\_BSW\\_00351,](#page-17-0) [SRS\\_BSW\\_00477\)](#page-21-2)*

The goal of this requirement is to support compiler which do not support #pragma inside the body of a function. To force a special memory mapping of a function's static

According [SWS\_BSW\_00135] an individual set of memory allocation keywords per callout function shall be used. This provides on one hand a high flexibility for the configuration of memory allocation. On the other hand this bears the risk of high configuration effort for the [MemMap](#page-62-4) module because all individual memory sections have to be configured for the MemMap header file generation. To ease the integration of such callout sections it is recommended that in the Basic Software Module Description all [MemorySection](#page-93-0)s which are describing callouts and which typically are treated with the same linker properties should refer to the identical [SwAddrMethod](#page-100-1). According the recommended memory sections in section [7.2.1.4](#page-34-0) "code sections" the [SwAddrMethod](#page-100-1)

40 of 110 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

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

This enables the integrater either to configer all of the memory sections identical with the means of the [MemMapGenericMapping](#page-72-1) and additionally to handle the special cases individually with the means of the [MemMapSectionSpecificMapping](#page-74-1). See

<span id="page-40-1"></span>**[SWS\_MemMap\_00005]** dThe memory mapping header files shall provide a mechanism to select different code, variable or constant sections by checking the definition of the module specific Memory Allocation Key Words for starting a section (see [\[SWS\\_MemMap\\_00038\]](#page-23-2)). Code, variables or constants declared after this selection shall be mapped to this section.c*[\(SRS\\_BSW\\_00328,](#page-16-0) [SRS\\_BSW\\_00006,](#page-14-1) [SRS\\_BSW\\_-](#page-15-0)*

<span id="page-40-2"></span>**[SWS\_MemMap\_00026]** dEach BSW memory mapping header file shall support the Memory Allocation Keywords to start and to stop a section for each belonging [Memory-](#page-93-0)[Section](#page-93-0) defined in a [BswImplementation](#page-83-1) which is part of the input configuration.c

<span id="page-40-3"></span>**[SWS\_MemMap\_00033]** dAll [MemorySection](#page-93-0)s defined in a [BswImplementation](#page-83-1) belong to the {Mip}\_MemMap.h memory mapping header file if the [BswImplementa](#page-83-1)[tion](#page-83-1) does NOT contain a [DependencyOnArtifact](#page-87-0) as [requiredArtifact](#page-91-0).[De-](#page-87-0)

<span id="page-40-4"></span>**[SWS\_MemMap\_00034]** dAll [MemorySection](#page-93-0) defined in a [BswImplementation](#page-83-1) belong to the memory mapping header file defined by the attribute [requiredArti](#page-91-0)[fact](#page-91-0).[artifactDescriptor](#page-87-1).[shortLabel](#page-89-0) if the [BswImplementation](#page-83-1) does contain exactly one [DependencyOnArtifact](#page-87-0) as [requiredArtifact](#page-91-0).[Dependency-](#page-87-0)

<span id="page-40-5"></span>**[SWS\_MemMap\_00035]** dAll [MemorySection](#page-93-0) defined in a [BswImplementation](#page-83-1) and associated with the identical [SectionNamePrefix](#page-100-0) belong to the memory mapping header file defined by the attribute [requiredArtifact](#page-91-0).[artifactDescrip](#page-87-1)[tor](#page-87-1).[shortLabel](#page-89-0) of the [DependencyOnArtifact](#page-87-0) which is referenced by the [Sec-](#page-100-0)

41 of 110 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

[tionNamePrefix](#page-100-0) with a [implementedIn](#page-100-2) reference.c*[\(SRS\\_BSW\\_00351\)](#page-17-0)*

[pendencyOnArtifact](#page-87-0).[category](#page-90-0) = MEMMAPc*[\(SRS\\_BSW\\_00351\)](#page-17-0)*

[OnArtifact](#page-87-0).[category](#page-90-0) = MEMMAPc*[\(SRS\\_BSW\\_00351\)](#page-17-0)*

AUTOSAR\_MemMap/SwAddrMethods/CALLOUT\_CODE**</SW-**

In this case the if the BswImplementation may contain several [DependencyOnArti](#page-87-0)[fact](#page-87-0) as with [requiredArtifact](#page-91-0). [DependencyOnArtifact](#page-87-0).[category](#page-90-0) = MEMMAP This will be used to describe an ICC2 cluster with one [BswModuleDescription](#page-84-0).

<span id="page-41-2"></span>**[SWS\_MemMap\_00027]** dThe software component type specific memory mapping header file {componentTypeName}\_MemMap.h shall support the Memory Allocation Keywords to start and to stop a section for each [MemorySection](#page-93-0) defined in a [SwcIm](#page-101-1)[plementation](#page-101-1) associated of this software component type.c*[\(SRS\\_BSW\\_00351\)](#page-17-0)*

<span id="page-41-0"></span>**[SWS\_MemMap\_00015]** dThe selected section shall be activated, if the section macro is defined before include of the memory mapping header file.c*[\(SRS\\_BSW\\_00306,](#page-15-0)*

<span id="page-41-1"></span>**[SWS\_MemMap\_00016]** dThe selection of a section shall only influence the linker's behavior for one of the three different object types code, variables or constants con-

On one side the creation of combined sections (for instance code and constants) is not allowed. For the other side the set-up of the compiler / linker must be done in a way, that only the settings of the selected section type is changed. For instance the set-up of the code section shall not influence the configuration of the constant section and

<sup>6</sup> additional mappings of modules sections into project

<sup>19</sup> additional statements for switching the project sections

Those code or variables sections can be used for the allocation of objects from more

42 of 110 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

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

43 of 110 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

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

[\[SWS\\_MemMap\\_00038\]](#page-23-2)).

<sup>1</sup> #ifdef EEP\_STOP\_SEC\_CODE <sup>2</sup> #undef EEP\_STOP\_SEC\_CODE

<sup>3</sup> #define STOP\_SECTION\_COMMON\_CODE

<sup>13</sup> /\* additional module specific mappings \*/

<sup>16</sup> #ifdef STOP\_SECTION\_COMMON\_CODE <sup>17</sup> #pragma section code restore <sup>18</sup> #undef STOP\_SECTION\_COMMON\_CODE

by a preprocessor check.c*[\(SRS\\_BSW\\_00351\)](#page-17-0)*

default sections might be used to catch those non-handled objects.

<sup>19</sup> #undef MEMMAP\_ERROR

AUTOSAR CP R20-11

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

44 of 110 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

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

The following example shows [ApplicationSwComponentType](#page-82-1) "MySwc" which contains in its [SwcInternalBehavior](#page-102-0) a [RunnableEntity](#page-96-1) "Run1". The [RunnableEn](#page-96-1)[tity](#page-96-1) "Run1" references the [SwAddrMethod](#page-100-1) "CODE" which [sectionType](#page-100-3) attribute is set to [code](#page-95-1). This expresses the request to allocate the [RunnableEntity](#page-96-1) code into

RTE contract relevant

MemMap relevant

**Figure 7.1: Example of [ApplicationSwComponentType](#page-82-1) with code section**

According the SWS RTE [\[7\]](#page-9-8) the Runnable Entity prototype in the Application Header

Runnable Entity prototype in Application Header File Rte\_MySwc.h according

45 of 110 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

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

be located to same [MemorySection](#page-93-0).

egy defined by [SwAddrMethod](#page-100-1) "CODE".

<sup>4</sup> FUNC(void, MySwc\_CODE) Run1 (void);

Please note that the same Memory Allocation Keywords have to be used for the function definition of "Run1" and all other functions of the Software Component which shall

The [SwcImplementation](#page-101-1) "Impl\_MySwc" associated with the [ApplicationSwCom](#page-82-1)[ponentType](#page-82-1) "MySwc" defines that it uses a [MemorySection](#page-93-0) named CODE. The [MemorySection](#page-93-0) "CODE" refers to [SwAddrMethod](#page-100-1) "CODE". This indicates that the module specific (abstract) memory section CODE share a common addressing strat-

46 of 110 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

3

5

:EcucTextualParamValue value = #pragma section code "fls\_code" CR LF #pragma ....

definition = MemMapAddressingModeStart

:EcucTextualParamValue value = #pragma section code "illegal" CR LF #pragma ....

+parameterValue

definition = MemMapAddressingModeStop

SWC / BSWM Description

**Figure 7.2: Example of [MemMap](#page-62-4) configuration for a code section**

47 of 110 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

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

With the means of the [MemMapGenericMapping](#page-72-1) "CNF\_SEC\_CODE" Memory Mapping is configured that all module specific (abstract) memory sections referring to [SwAddrMethod](#page-100-1) "CODE" are using the [MemMapAddressingModeSet](#page-63-1) "CODE\_INTERNAL". [MemMapAddressingModeSet](#page-63-1) "CODE\_INTERNAL" defines the proper statements to start and to stop the mapping of code to the specific linker sec-

With this information of the Memory Allocation Header for the Software Component

The following example shows [ApplicationSwComponentType](#page-82-1) "MySwc" which contains in its [SwcInternalBehavior](#page-102-0) two [VariableDataPrototype](#page-108-2)s "FooBar"

The [VariableDataPrototype](#page-108-2) "FooBar" references a [ImplementationDataType](#page-92-1) which is associated to a [SwBaseType](#page-100-4) defining [baseTypeSize](#page-82-2) = 8. This denotes a

The [VariableDataPrototype](#page-108-2) "EngSpd" references a [Implementation-](#page-92-1)[DataType](#page-92-1) which is associated to a [SwBaseType](#page-100-4) defining [baseTypeSize](#page-82-2) = 16. This

Both [VariableDataPrototype](#page-108-2)s references the [SwAddrMethod](#page-100-1) "VAR\_FAST\_INIT" which [sectionType](#page-100-3) attribute is set to "var" and the [memoryAllocationKeyword-](#page-100-5)

This denotes that the variables implementing the associated [VariableDataProto-](#page-108-2)

48 of 110 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

[type](#page-108-2)s have to be sorted according their size into different [MemorySection](#page-93-0)s.

tions by the usage of the related Memory Allocation Keywords.

Header file MySwc\_MemMap.h according [\[SWS\\_MemMap\\_00022\]](#page-26-0)

can be generated like:

<sup>4</sup> #pragma ...

<sup>2</sup> #ifdef MySwc\_START\_SEC\_CODE <sup>3</sup> #pragma section\_code "fls\_code"

<sup>7</sup> #ifdef MySwc\_STOP\_SEC\_CODE <sup>8</sup> #pragma section\_code "illegal" <sup>9</sup> #undef MySwc\_STOP\_SEC\_CODE

<span id="page-47-0"></span>**7.3.2 Fast Variable Section**

and "EngSpd"'.

<sup>5</sup> #undef MySwc\_START\_SEC\_CODE

variable size of 8 bit for the data implementing "FooBar".

[Policy](#page-100-5) is set to [addrMethodShortNameAndAlignment](#page-93-1).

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

**[type](#page-108-2)s**

MySwc: ApplicationSwComponentType

sectionType = var

+swDataDefProps

+type

+type

**Figure 7.3: Example of [ApplicationSwComponentType](#page-82-1) with [VariableDataProto-](#page-108-2)**

Please note that in this example both [VariableDataPrototype](#page-108-2)s have to be implemented by RTE. The RTE again has to provide a BSW Module description defining the used [MemorySection](#page-93-0)s. Further on the RTE might allocate additional buffer for instance to implement implicit communication behavior. In this example the RTE uses four different [MemorySection](#page-93-0)s "VAR\_FAST\_INIT\_8", "VAR\_FAST\_INIT\_16"', "VAR\_FAST\_INIT\_TASK\_BUF\_8" and "VAR\_FAST\_INIT\_TASK\_BUF\_16" to sort vari-

49 of 110 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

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

All of these [MemorySection](#page-93-0)s are associated with the [SwAddrMethod](#page-100-1) "VAR\_FAST\_INIT" This indicates that the module specific (abstract) memory sections "VAR\_FAST\_INIT\_8", "VAR\_FAST\_INIT\_16", "VAR\_FAST\_INIT\_TASK\_BUF\_8" and "VAR\_FAST\_INIT\_TASK\_BUF\_16" share a common addressing strategy defined by

50 of 110 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

RTE\_xyz\_resources: ResourceConsumption

RTE: BswModuleDescription

RTE\_xyz: BswInternalBehavior

+internalBehavior

+behavior

RTE\_xyz: BswImplementation

[SwAddrMethod](#page-100-1) "VAR\_FAST\_INIT".

+resourceConsumption

AUTOSAR CP R20-11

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

51 of 110 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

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

The ECU Configuration of Memory Mapping defines a [MemMapAddressingModeSet](#page-63-1) "VAR\_NEAR\_INIT" This supports the [sectionType](#page-100-3) = [var](#page-95-2), [sectionInitializa](#page-100-6)[tionPolicy](#page-100-6) = "INIT" and [memoryAllocationKeywordPolicy](#page-100-5) = [addrMethod-](#page-93-1)[ShortNameAndAlignment](#page-93-1). In this example [MemMapAddressingMode](#page-69-1)s are shown for the alignment 8 and 16 ([MemMapAlignmentSelector](#page-70-1) = 8 and [MemMapAlign-](#page-70-1)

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

**Figure 7.6: Example of [MemMap](#page-62-4) configuration for a [MemMapGenericMapping](#page-72-1)**

With the means of the [MemMapGenericMapping](#page-72-1) "CNF\_VAR\_FAST\_INIT" Memory Mapping is configured that all module specific (abstract) memory sections referring to [SwAddrMethod](#page-100-1) "VAR\_FAST\_INIT" are using the [MemMapAddressingModeSet](#page-63-1) "VAR\_NEAR\_INIT". [MemMapAddressingModeSet](#page-63-1) "VAR\_NEAR\_INIT" defines the proper statements to start and to stop the mapping of variables with different alignments (in this example 8 and 16) to the specific linker sections by the usage of the

52 of 110 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

sectionInitializationPolicy = init

sectionType = var

MemMap: EcucModuleConfigurationValues

+container

(from MemMap)

+definition

MemMap: EcucModuleDef

[mentSelector](#page-70-1) = 16).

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

53 of 110 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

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

54 of 110 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

+implementedEntry

+implementedEntry

+implementedEntry

NvM\_MainFunction: BswSchedulableEntity

NvM\_MainFunction: BswModuleEntry

+implementedEntry

+implementedEntry

+implementedEntry

NvM\_WriteBlock: BswModuleEntry

MemIf\_SetMode: BswModuleEntry

NvM\_WriteBlock: BswCalledEntity

MemIf\_SetMode: BswCalledEntity

+swAddrMethod

+entity

+entity

+entity

+executableEntity

+executableEntity

+executableEntity

CODE\_MEMIF: MemorySection symbol = CODE

CODE\_NVM: MemorySection symbol = CODE

+prefix

+memorySection

+prefix

**Figure 7.7: Example of BSW Module Description of an ICC2 cluster**

55 of 110 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

+memorySection

CODE: SwAddrMethod sectionType = code

+swAddrmethod +swAddrmethod

+swAddrMethod

-

- 

 

 

+swAddrMethod

 

 

 

 

MemIf: BswSchedulerNamePrefix symbol = MemIf

+schedulerNamePrefix

MEMIF\_PART: SectionNamePrefix symbol = MEMIF

NVM\_PART: SectionNamePrefix symbol = NVM

NvM: BswSchedulerNamePrefix symbol = NvM

+schedulerNamePrefix

MEM: BswModuleDescription category = BSW\_CLUSTER

> MEM: BswInternalBehavior

+internalBehavior

+schedulerNamePrefix

+schedulerNamePrefix

+schedulerNamePrefix

+sectionNamePrefix

+sectionNamePrefix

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

56 of 110 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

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

**Figure 7.8: Example of description and configuration for callout code**

57 of 110 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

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

MemMap Header file

configure the [MemMap](#page-62-4) module.

<span id="page-57-0"></span>**7.3.5 Allocatable Memory Parts**

<sup>2</sup> ...

<sup>4</sup> ...

<sup>6</sup> ...

<sup>1</sup> #ifdef COM\_START\_SEC\_COM\_TXIPDUCALLOUT\_CODE

<sup>3</sup> #ifdef COM\_STOP\_SEC\_COM\_TXIPDUCALLOUT\_CODE

<sup>5</sup> #ifdef COM\_START\_SEC\_COM\_RXIPDUCALLOUT\_CODE

<sup>7</sup> #ifdef COM\_STOP\_SEC\_COM\_RXIPDUCALLOUT\_CODE

Nevertheless both memory sections are implemented identical since both are referencing the identical [SwAddrMethod](#page-100-1) and the [MemMapGenericMapping](#page-72-1) is used to

The following example shows an Adc driver which is internally split into an interface part and a kernel part. Usually the kernel part is allocated to memory with high performance for the micro controller core handling the interrupts. In opposite the interface part is usually allocated to memory with a good average performance for all micro controller cores using the Adc module. The shown configuration would result in the support of

58 of 110 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

following Memory Allocation Keywords in the Adc\_MemMap.h header file:

Adc: BswModuleDescription category = BSW\_MODULE

BswInternalBehavior

+internalBehavior

Adc: BswImplementation

rcAdc:

+resourceConsumption

+behavior

Adc\_ReadGroup:

Adc\_IsrGroupScanCompleted: BswInterruptEntity

symbol = CODE\_QM\_LOCAL

+prefix

ADC\_USERIF: SectionNamePrefix

VAR\_INIT\_QM\_GLOBAL\_8: MemorySection symbol = VAR\_INIT\_QM\_GLOBAL\_8

+prefix

symbol = ADC\_USERIF

CODE\_QM\_LOCAL: MemorySection symbol = CODE\_QM\_LOCAL

ADC\_AUTOSCANKERNEL: SectionNamePrefix

+memorySection

symbol = ADC\_AUTOSCANKERNEL

+prefix

VAR\_INIT\_QM\_LOCAL\_8: MemorySection symbol = VAR\_INIT\_QM\_LOCAL\_8

+prefix

+swAddrmethod

VAR\_INIT\_QM\_GLOBAL: SwAddrMethod

+swAddrmethod

memoryAllocationKeywordPolicy = AddrMethodShortNameAndAlignment

VAR\_INIT\_QM\_LOCAL: SwAddrMethod

memoryAllocationKeywordPolicy = AddrMethodShortNameAndAlignment

**Figure 7.9: Example of description and configuration for allocatable memory parts**

59 of 110 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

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

AUTOSAR CP R20-11

CODE\_QM\_GLOBAL: SwAddrMethod sectionType = code option = safetyQM,coreGlobal

+swAddrmethod

+swAddrmethod

+executableEntity

+executableEntity

**Example 7.14**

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

Adc\_MemMap.h header file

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

Nevertheless both memory sections are implemented identical since both are referencing the identical [SwAddrMethod](#page-100-1) and the [MemMapGenericMapping](#page-72-1) is used to

60 of 110 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

<span id="page-60-0"></span>**8 API specification**

61 of 110 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

Not applicable.

<span id="page-61-0"></span>**9 Sequence diagrams**

62 of 110 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

Not applicable.

<span id="page-62-0"></span>**10 Configuration specification**

<span id="page-62-1"></span>**10.1 How to read this chapter**

SWS\_BSWGeneral [\[2\]](#page-9-3).

<span id="page-62-3"></span>**10.2.1 MemMap**

**Post-Build Variant**

**Supported Config**

**Included Containers**

[MemMapAddressingMode](#page-63-1)

**Support**

**Variants**

[Set](#page-63-1)

[MemMap](#page-62-4).

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification [section](#page-62-1) [10.1](#page-62-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-62-2) specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in

The following chapters summarize all configuration parameters. The detailed meanings

**Module Description** Configuration of the Memory Mapping and Compiler Abstraction

0..\* Defines a set of addressing modes which might apply

to a SwAddrMethod.

63 of 110 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

VARIANT-PRE-COMPILE

intend to leave [section](#page-62-1) [10.1](#page-62-1) in the specification to guarantee comprehension.

Chapter [10.3](#page-77-0) specifies published information of the module [MemMap](#page-62-4).

<span id="page-62-2"></span>**10.2 Containers and configuration parameters**

of the parameters describe [chapter](#page-22-0) [7](#page-22-0) [Functional specification.](#page-22-0)

<span id="page-62-4"></span>module.

false

**Container Name Multiplicity Scope / Dependency**

**Module SWS Item** ECUC\_MemMap\_00001

**Module Name** MemMap

Software Component is implemented with which

(MemMapSectionSpecificMapping). If both are defined

the generic Compiler memclass which is global for all using modules, e.g. REGSPACE. The configures the

> MemMapGenericCompilerMemClassSymbolImpl: EcucStringParamDef

MemMapSectionSpecificMapping overrules the

0..\* The shortName of the container defines the name of

+parameter

MemMapAddressingModeSet.

individual MemorySections

MemMapGenericMapping.

Compiler Abstraction.

MemMapAddressingModeSet: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+container

+container

+container

<span id="page-63-0"></span>**10.2.2 MemMapAddressingModeSet**

**Parent Container** [MemMap](#page-62-4)

**Configuration Parameters**

**SWS Item** [ECUC\_MemMap\_00002] **Container Name** MemMapAddressingModeSet

MemMapAllocation: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

MemMapGenericCompilerMemClass: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**Description** Defines a set of addressing modes which might apply to a

<span id="page-63-1"></span>SwAddrMethod.

**Figure 10.1: Overview about MemMap**

64 of 110 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

for the same MemorySection the

This can either be specified for a set of MemorySections which refer to an identical SwAddrMethod (MemMapGenericMapping) or for

**Container Name Multiplicity Scope / Dependency**

[MemMapGenericCompiler](#page-76-1)

MemMap: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

[MemClass](#page-76-1)

[MemMapAllocation](#page-70-2) 0..\* Defines which MemorySection of a BSW Module or a

**Name** MemMapCompilerMemClassSymbolImpl [ECUC\_MemMap\_00018]

the Compiler Abstraction.

**Description** Defines the implementation behind a MemClassSymbol and configures

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Name** MemMapSupportedAddressingMethodOption

[ECUC\_MemMap\_00009]

Mappings to swAddrMethods.

be equal to one of the configured

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Description** This constrains the usage of this addressing mode set for Generic

The attribute option of a swAddrMethod mapped via

MemMapSupportedAddressMethodOption's

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

65 of 110 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

MemMapGenericMapping to this MemMapAddressingModeSet shall

**Parent Container** [MemMapAddressingModeSet](#page-63-1)

false

**Parent Container** [MemMapAddressingModeSet](#page-63-1)

**Type** EcucStringParamDef

**Scope / Dependency** scope: ECU

**Multiplicity** 0..\*

**Default Value**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency** scope: ECU

**Type** EcucStringParamDef

**Regular Expression** [a-zA-Z]([a-zA-Z0-9]|\_[a-zA-Z0-9])\*\_?

false

false

**Multiplicity** 1

**Default Value**

**Value**

**Class**

**Regular Expression Post-Build Variant**

**Value Configuration**

The Memory Allocation Keyword is build with the short name of the SwAddrMethod. This is the default value if the atttribute does not exist in

The Memory Allocation Keyword is build with the the short name of the SwAddrMethod and the alignment attribute of the MemorySection. This requests a separation of objects in memory dependent from the alignment

the SwAddrMethod.

and is not applicable for RunnableEntitys and BswSchedulableEntitys.

**Name** MemMapSupportedMemoryAllocationKeywordPolicy [ECUC\_MemMap\_00017]

**Description** This constrains the usage of this addressing mode set for Generic

mapped via MemMapGenericMapping to this

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

66 of 110 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

MemMapSupportedMemoryAllocationKeywordPolicy's

The attribute MemoryAllocationKeywordPolicy of a swAddrMethod

MemMapAddressingModeSet shall be equal to one of the configured

Mappings to swAddrMethods.

KEYWORD\_POLICY\_AD DR\_METHOD\_SHORT\_N

MEMMAP\_ALLOCATION\_ KEYWORD\_POLICY\_AD DR\_METHOD\_SHORT\_N AME\_AND\_ALIGNMENT

**Parent Container** [MemMapAddressingModeSet](#page-63-1)

**Type** EcucEnumerationParamDef **Range** MEMMAP\_ALLOCATION\_

AME

false

false

**Multiplicity** 0..\*

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency** scope: ECU

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Name** MemMapSupportedSectionInitializationPolicy

**Parent Container** [MemMapAddressingModeSet](#page-63-1)

[ECUC\_MemMap\_00008]

Mappings to swAddrMethods.

initialization of MemorySections.

specified value (initValue).

between power on resets.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

67 of 110 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

into it.

to zero.

compatibility.

false

false

**Multiplicity** 0..\*

**Default Value**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Regular Expression Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Scope / Dependency** scope: ECU

**Type** EcucStringParamDef

**Description** This constrains the usage of this addressing mode set for Generic

mapped via MemMapGenericMapping to this

MemMapSupportedSectionIntializationPolicy's

The sectionIntializationPolicy attribute value of a swAddrMethod

MemMapAddressingModeSet shall be equal to one of the configured

Please note that SectionInitializationPolicyType describes the intended

• **NO-INIT**: No initialization and no clearing is performed. Such data elements must not be read before one has written a value

• **INIT**: To be used for data that are initialized by every reset to the

• **CLEARED**: To be used for data that are initialized by every reset

• **POWER-ON-CLEARED**: To be used for data that are initialized by "Power On" to zero. Note: there might be several resets

Please note that the values are defined similar to the representation of

enumeration types in the XML schema to ensure backward

• **POWER-ON-INIT**: To be used for data that are initialized by "Power On" to the specified value (initValue). Note: there might

be several resets between power on resets.

The following values are standardized in AUTOSAR Methodology:

To be used for calibratable constants of

To be used for mapping code to application block, boot block, external

Constants with attributes that show that they reside in one segment for

Values existing in the ECU but not dropped down in the binary file. No upload should be needed to obtain access to the ECU data. The ECU will

instrumentation tool, with the exception of upload. These are memory areas

variables. The expected initialization is

To be used for global or static

**Name** MemMapSupportedSectionType [ECUC\_MemMap\_00007]

Mappings to swAddrMethods.

**Description** This constrains the usage of this addressing mode set for Generic

MemMapSupportedSectionType's.

The attribute sectionType of a swAddrMethod mapped via

MemMapGenericMapping or MemMapSectionSpecificMapping to this MemMapAddressingModeSet shall be equal to one of the configured

ECU-functions.

module configuration.

never be touched by the

which are not overwritten by downloading the executable.

To be used for global or static

specified with the attribute sectionInitializationPolicy.

flash etc.

constants.

**Parent Container** [MemMapAddressingModeSet](#page-63-1)

**Type** EcucEnumerationParamDef **Range** MEMMAP\_SECTION\_TY

PE\_CAL\_PRM

PE\_CODE

PE\_CONST

ASH

PE\_VAR

false

false

**Container Name Multiplicity Scope / Dependency**

MEMMAP\_SECTION\_TY

MEMMAP\_SECTION\_TY PE\_CONFIG\_DATA

MEMMAP\_SECTION\_TY

MEMMAP\_SECTION\_TY PE\_EXCLUDE\_FROM\_FL

MEMMAP\_SECTION\_TY

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

1..\* Defines a addressing mode with a set of #pragma

statements implementing the start and the stop of a

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

section.

68 of 110 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

**Multiplicity** 0..\*

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Included Containers**

[MemMapAddressing](#page-69-1)

**Scope / Dependency** scope: ECU

**Multiplicity**

**Multiplicity**

**Value**

**Class**

[Mode](#page-69-1)

 var code const calprm configData excludeFromFlash calibrationVariables varFast varNoInit varPowerOnInit calibrationOffline calibrationOnline userDefined

MemMapAddressingModeStart: EcucMultilineStringParamDef

MemMapAddressingModeStop: EcucMultilineStringParamDef

MemMapAlignmentSelector: EcucStringParamDef

regularExpression = [1-9][0-9]\*|0x[0-9a-f]\*|0[0-7]\*|0b[0-1]\*|UNSPECIFIED|UNKNOWN|BOOLEAN|PTR

«primitive» AlignmentType tags

xml.xsd.pattern = [1-9][0-9]\*|0[xX][0-9a-fA-F]\*|0[bB][0-1]+|0[0-7]\*|UNSPECIFIED|UNKNOWN|BOOLEAN|PTR

Generic Structure Template

upperMultiplicity = 1 lowerMultiplicity = 1

upperMultiplicity = 1 lowerMultiplicity = 1

MemMapSupportedSectionType: EcucEnumerationParamDef

MemMapSupportedSectionInitializationPolicy: EcucStringParamDef

MemMapSupportedAddressingMethodOption: EcucStringParamDef

regularExpression = [a-zA-Z]([a-zA-Z0-9]|\_[a-zA-Z0-9])\*\_?

MemMapSupportedMemoryAllocationKeywordPolicy: EcucEnumerationParamDef

> MemMapCompilerMemClassSymbolImpl: EcucStringParamDef

SWS Compiler Abstraction

upperMultiplicity = \* lowerMultiplicity = 0

upperMultiplicity = \* lowerMultiplicity = 0

upperMultiplicity = \* lowerMultiplicity = 0

upperMultiplicity = \* lowerMultiplicity = 0

upperMultiplicity = 1 lowerMultiplicity = 1

upperMultiplicity = \* lowerMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

xml.xsd.type = string

xml.xsd.customType = ALIGNMENT-TYPE

**Figure 10.2: Overview about MemMapAddressingModeSet**

69 of 110 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

MemMapAddressingModeSet: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

MemMapAddressingMode: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

AUTOSAR CP R20-11

Software Component Template, BSW Module Description Template, Generic Structure Template

> «enumeration» MemorySectionType

«primitive» SectionInitializationPolicyType

«primitive» Identifier + blueprintValue: String [0..1] + namePattern: String [0..1]

«enumeration» MemoryAllocationKeywordPolicyType

addrMethodShortNameAndAlignment

addrMethodShortName

<span id="page-69-0"></span>**10.2.3 MemMapAddressingMode**

**Configuration Parameters**

**Multiplicity** 1

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default Value**

**Value**

**Class**

**Regular Expression Post-Build Variant**

**Value Configuration**

**Default Value**

**Value**

**Class**

**Regular Expression Post-Build Variant**

**Value Configuration**

**SWS Item** [ECUC\_MemMap\_00003] **Container Name** MemMapAddressingMode **Parent Container** [MemMapAddressingModeSet](#page-63-1)

**Parent Container** [MemMapAddressingMode](#page-69-1)

**Type** EcucMultilineStringParamDef

**Parent Container** [MemMapAddressingMode](#page-69-1)

**Type** EcucMultilineStringParamDef

false

section.

false

section.

**Description** Defines a addressing mode with a set of #pragma statements

**Name** MemMapAddressingModeStart [ECUC\_MemMap\_00004]

**Description** Defines a set of #pragma statements implementing the start of a

**Link time** – **Post-build time** –

**Name** MemMapAddressingModeStop [ECUC\_MemMap\_00005]

**Description** Defines a set of #pragma statements implementing the start of a

**Link time** – **Post-build time** –

**Pre-compile time** X All Variants

70 of 110 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

<span id="page-69-1"></span>implementing the start and the stop of a section.

**Pre-compile time** X All Variants

**Name** MemMapAlignmentSelector [ECUC\_MemMap\_00006]

and the stop of a section.

**Description** Defines a the alignments for which the MemMapAddressingMode

<span id="page-70-1"></span>applies. The to be used alignment is defined in the alignment attribute of the MemorySection. If the MemMapAlignmentSelector fits to alignment attribute of the MemorySection the set of #pragmas of the related MemMapAddressingMode shall be used to implement the start

Please note that the same MemMapAddressingMode can be applicable for several alignments, e.g. "8" bit and "UNSPECIFIED".

1]\*|UNSPECIFIED|UNKNOWN|BOOLEAN|PTR

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Description** Defines which MemorySection of a BSW Module or a Software

MemMapGenericMapping.

are defined for the same MemorySection the MemMapSectionSpecificMapping overrules the

71 of 110 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

<span id="page-70-2"></span>Component is implemented with which MemMapAddressingModeSet.

This can either be specified for a set of MemorySections which refer to

individual MemorySections (MemMapSectionSpecificMapping). If both

an identical SwAddrMethod (MemMapGenericMapping) or for

**Parent Container** [MemMapAddressingMode](#page-69-1)

**Type** EcucStringParamDef

**Regular Expression** [1-9][0-9]\*|0x[0-9a-f]\*|0[0-7]\*|0b[0-

false

false

**Multiplicity** 1..\*

**Default Value**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**No Included Containers**

<span id="page-70-0"></span>**10.2.4 MemMapAllocation**

**Configuration Parameters**

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_MemMap\_00010]

**Container Name** MemMapAllocation

**Parent Container** [MemMap](#page-62-4)

0..\* Defines which SwAddrMethod is implemented with which MemMapAddressingModeSet.

> The pragmas for the implementation of the MemorySelectorKeywords are taken from the

MemMapAddressingModeStop parameters of the MemMapAddressingModeSet for the individual

That this mapping becomes valid requires matching

MemMapSupportedSectionInitializationPolicy's and MemMapSupportedAddressingMethodOption's.

The MemMapGenericMapping applies only if it is not overruled by an MemMapSectionSpecificMapping

MemMapAddressingModeStart and

MemMapSupportedSectionType's,

0..\* The container holds a section criteria reusable for

0..\* Defines which MemorySection of a BSW Module or a Software Component is implemented with which

> The pragmas for the implementation of the MemorySelectorKeywords are taken from the

MemMapAddressingModeStop parameters of the MemMapAddressingModeSet for the specific alignment

The MemMapSectionSpecificMapping precedes a mapping defined by MemMapGenericMapping.

MemMapAddressingModeStart and

MemMapGenericMappings.

MemMapAddressingModeSet.

of the MemorySection.

72 of 110 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

alignments.

**Included Containers**

[MemMapGeneric](#page-72-1)

[MemMapMapping](#page-75-1)

[MemMapSectionSpecific](#page-74-1)

[Selector](#page-75-1)

[Mapping](#page-74-1)

[Mapping](#page-72-1)

**Container Name Multiplicity Scope / Dependency**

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

**SWS Item** [ECUC\_MemMap\_00011] **Container Name** MemMapGenericMapping

**Parent Container** [MemMapAllocation](#page-70-2)

<span id="page-72-0"></span>**10.2.5 MemMapGenericMapping**

MemMapMappingSelector: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**Figure 10.3: Overview about MemMapAllocation**

73 of 110 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

+ option: Identifier [0..\*]

+ sectionType: MemorySectionType [0..1]

+reference

+reference

+reference

+reference

+reference

AUTOSAR CP R20-11

Identifiable

ARElement AtpBlueprint AtpBlueprintable

+swAddrmethod 0..1

MemorySection

MemMapPrefixSelector: EcucStringParamDef lowerMultiplicity = 0 upperMultiplicity = 1

SwAddrMethod + memoryAllocationKeywordPolicy: MemoryAllocationKeywordPolicyType [0..1]

upperMultiplicity = 1 lowerMultiplicity = 1

+ sectionInitializationPolicy: SectionInitializationPolicyType [0..1]

+ alignment: AlignmentType [0..1] + memClassSymbol: CIdentifier [0..1] + option: Identifier [0..\*] + size: PositiveInteger [0..1] + symbol: Identifier [0..1]

<span id="page-72-1"></span>+destination

+parameter

**Description** Defines which SwAddrMethod is implemented with which MemMapAddressingModeSet.

MemMapSupportedSectionType's,

MemMapSectionSpecificMapping

**Name** MemMapAddressingModeSetRef [ECUC\_MemMap\_00012]

**Link time** – **Post-build time** –

**Name** MemMapMappingSelectorRef [ECUC\_MemMap\_00023]

the MemMapMappingSelector matches.

**Pre-compile time** X All Variants

74 of 110 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

**Link time** – **Post-build time** –

**Description** Reference to a MemMapPrefixSelector. The owning

**Type** Reference to MemMapMappingSelector

false

MemMapGenericMapping.

**Type** Reference to MemMapAddressingModeSet

false

**Description** Reference to the MemMapAddressingModeSet which applies to the

**Pre-compile time** X All Variants

**Configuration Parameters**

**Multiplicity** 1

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Scope / Dependency** scope: ECU

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Parent Container** [MemMapGenericMapping](#page-72-1)

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Parent Container** [MemMapGenericMapping](#page-72-1)

The pragmas for the implementation of the MemorySelectorKeywords

The MemMapGenericMapping applies only if it is not overruled by an

MemMapGenericMapping is only effective for those memories where

are taken from the MemMapAddressingModeStart and MemMapAddressingModeStop parameters of the

That this mapping becomes valid requires matching

MemMapSupportedSectionInitializationPolicy's and MemMapSupportedAddressingMethodOption's.

MemMapAddressingModeSet for the individual alignments.

**Name** MemMapSwAddressMethodRef [ECUC\_MemMap\_00013]

**Link time** – **Post-build time** –

**Description** Defines which MemorySection of a BSW Module or a Software

<span id="page-74-1"></span>Component is implemented with which MemMapAddressingModeSet.

The pragmas for the implementation of the MemorySelectorKeywords

The MemMapSectionSpecificMapping precedes a mapping defined by

are taken from the MemMapAddressingModeStart and MemMapAddressingModeStop parameters of the

MemMapAddressingModeSet for the specific alignment of the

**Pre-compile time** X All Variants

**Description** Reference to the SwAddrMethod which applies to the MemMapGenericMapping.

**Type** Foreign reference to SW-ADDR-METHOD

false

**Parent Container** [MemMapGenericMapping](#page-72-1)

**Multiplicity** 1

**Scope / Dependency** scope: ECU

<span id="page-74-0"></span>**10.2.6 MemMapSectionSpecificMapping**

**Parent Container** [MemMapAllocation](#page-70-2)

**SWS Item** [ECUC\_MemMap\_00014]

**Container Name** MemMapSectionSpecificMapping

**Parent Container** [MemMapSectionSpecificMapping](#page-74-1)

false

**Type** Reference to MemMapAddressingModeSet

MemorySection.

MemMapGenericMapping.

**Name** MemMapAddressingModeSetRef [ECUC\_MemMap\_00015]

**Link time** – **Post-build time** –

**Description** Reference to the MemMapAddressingModeSet which applies to the MemMapModuleSectionSpecificMapping.

**Pre-compile time** X All Variants

75 of 110 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

**Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Configuration Parameters**

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Value**

**Class**

**Scope / Dependency** scope: ECU

**Scope / Dependency** scope: ECU

<span id="page-75-0"></span>**10.2.7 MemMapMappingSelector**

**SWS Item** [ECUC\_MemMap\_00021] **Container Name** MemMapMappingSelector

**Parent Container** [MemMapMappingSelector](#page-75-1)

**Description** The container holds a section criteria reusable for MemMapGenericMappings.

**Name** MemMapPrefixSelector [ECUC\_MemMap\_00022]

**Description** The parameter MemMapPrefixSelector defines a regular expression

BSW Modules or Software Components.

76 of 110 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

matches the regular expression.

which shall be applied to the <PREFIX> part of the memory allocation keywords. The mapping using this selector is only effective for those memories where the <PREFIX> part of the memory allocation keyword

Note: This is in particular intended the restrict the usage of of a MemMapAddressingModeSet for a sub set of BSW Modules or Software Components or a subset of allocatable memory parts inside

**Parent Container** [MemMapAllocation](#page-70-2)

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Configuration Parameters**

**Multiplicity** 0..1

**Default Value**

**Value**

**Regular Expression Post-Build Variant**

**Type** EcucStringParamDef

false

**Value**

**Class**

**Name** MemMapMemorySectionRef [ECUC\_MemMap\_00016]

**Description** Reference to the MemorySection which applies to the

MemMapSectionSpecificMapping.

<span id="page-75-1"></span>**Link time** – **Post-build time** –

**Pre-compile time** X All Variants

**Parent Container** [MemMapSectionSpecificMapping](#page-74-1)

false

**Type** Foreign reference to MEMORY-SECTION

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Description** The shortName of the container defines the name of the generic

**Description** Defines the implementation behind the generic MemClassSymbol and configures the Compiler Abstraction.

**Pre-compile time** X All Variants

77 of 110 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

**Link time** – **Post-build time** –

<span id="page-76-1"></span>Compiler memclass which is global for all using modules, e.g. REGSPACE. The configures the Compiler Abstraction.

**Value Configuration**

**No Included Containers**

**Scope / Dependency** scope: ECU

**Parent Container** [MemMap](#page-62-4)

**Configuration Parameters**

**Multiplicity** 1

**Default Value**

**Value**

**Class**

**Regular Expression Post-Build Variant**

**Value Configuration**

**No Included Containers**

<span id="page-76-0"></span>**10.2.8 MemMapGenericCompilerMemClass**

**SWS Item** [ECUC\_MemMap\_00019]

**Container Name** MemMapGenericCompilerMemClass

**Parent Container** [MemMapGenericCompilerMemClass](#page-76-1)

false

**Type** EcucStringParamDef

**Scope / Dependency** scope: ECU

**Name** MemMapGenericCompilerMemClassSymbolImpl [ECUC\_MemMap\_00020]

**Class**

MemMapGenericCompilerMemClassSymbolImpl: EcucStringParamDef

+parameter

MemMap: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

MemMapAddressingModeSet: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+container

+container

+container

<span id="page-77-0"></span>**10.3 Published Information**

MemMapAllocation: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

MemMapGenericCompilerMemClass: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**Figure 10.4: Overview about MemMapGenericCompilerMemClass**

For details refer to the chapter 10.3 Published Information in SWS\_BSWGeneral [\[2\]](#page-9-3).

78 of 110 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

This chapter does not contain requirements. It just gives an overview to used keywords and their syntax within different compilers. This analysis is required for a correct and complete specification of methods and keywords and is based on the documents [\[8\]](#page-9-9),

Compiler analysis for starting/stopping a memory section for variables:

#pragma section {name} #pragma section {}

#pragma section {[name]}

Metrowerks, S12X #pragma DATA\_SEG (<Modif> <Name> | "DEFAULT")

#pragma combine mem=ctype #pragma align mem=atype

#pragma default\_attributes

atype is one of the following align types:

ctype is one of the following combine types:

79 of 110 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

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

<span id="page-78-0"></span>**11 Analysis**

[\[9\]](#page-9-10), [\[10\]](#page-9-11), [\[11\]](#page-9-12) and [\[12\]](#page-9-13).

<span id="page-78-1"></span>**11.1 Memory allocation of variables**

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

<span id="page-79-0"></span>**11.2 Memory allocation of constant variables**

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

80 of 110 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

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

81 of 110 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

#pragma ghs section sect =default

Packing of structs. Shall be visible at type declaration

(decimal, octal or hexadecimal number)

#pragma section type "string"

rodata, rozdata, rosdata ADS, ST30 #pragma arm section [sort\_type[[=]"name"]] [,sort\_type="name"]\* sort\_type="rodata

Alignment control via key words: \_\_packed, \_\_align() DIABDATA, MPC5554 #pragma section class\_name [init\_name]

> #pragma section class\_name Pragma shall be used before declaration.

class\_name for constant variables:

CONST, SCONST, STRING

<span id="page-81-0"></span>**11.3 Memory allocation of code**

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

82 of 110 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

<span id="page-82-0"></span>**A Referenced Meta Classes**

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Note* This BaseType is defined directly (as opposite to a derived BaseType)

*Note* The ApplicationSwComponentType is used to represent the application software. **Tags:**atp.recommendedPackage=SwComponentTypes

*Base ARElement*, *ARObject*, *AtomicSwComponentType*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *Atp*

**Table A.1: ApplicationSwComponentType**

baseTypeSize PositiveInteger 0..1 attr Describes the length of the data type specified in the

byteOrder ByteOrderEnum 0..1 attr This attribute specifies the byte order of the base type.

memAlignment PositiveInteger 0..1 attr This attribute describes the alignment of the memory

<span id="page-82-1"></span>*Type*, *CollectableElement*, *[Identifiable](#page-89-1)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-96-2)*, *[Sw](#page-101-0)*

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

**Table A.2: BaseTypeDirectDefinition**

83 of 110 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

MCM systems.

encoded, e.g. in an ECU within a message sequence.

object in bits. E.g. "8" specifies, that the object in question is aligned to a byte while "32" specifies that it is aligned four byte. If the value is set to "0" the meaning

type in the native programming language, primarily in the Programming language C. This can then be used by a code generator to include the necessary declarations into

If the attribute is not defined the referring Implementation DataTypes will not be generated as a typedef by RTE. If a nativeDeclaration type is given it shall fulfill the characteristic given by basetypeEncoding and baseType

This is required to ensure the consistent handling and interpretation by software components, RTE, COM and

BaseType with shortName: "MyUnsignedInt" native

*Class* **ApplicationSwComponentType**

*[ComponentType](#page-101-0)*

*Class* **BaseTypeDirectDefinition** *Package* M2::MSR::AsamHdo::BaseTypes

*Base ARObject*, *BaseTypeDefinition*

<span id="page-82-2"></span>String

BaseTypeEncoding

baseType Encoding

native Declaration

*Attribute Type Mult. Kind Note* – – – – –

*Attribute Type Mult. Kind Note*

implementation is based. The numbering contains three levels (major, minor, revision) which are defined by

• since ARElement cannot be splitted, but we want supply the implementation later, the Bsw Implementation is not aggregated in BswBehavior

This relation is made as an association because • it follows the pattern of the SWCT

configuration values for this BswImplementation. If the BswImplementation represents a cluster of several modules, more than one EcucModuleConfigurationValues element can be referred (at most one per module), otherwise at most one such element can be referred.

configuration values for this module or module cluster.

on a single ECU, SRS\_BSW\_00347 requires that the names of files, APIs, published parameters and memory allocation keywords are extended by the vendorId and a vendor specific name. This parameter is used to specify the vendor specific name. In total, the implementation specific API name is generated as follows: <Module Name>\_<vendorId>\_ <vendorApiInfix>\_<API name from

E.g. assuming that the vendorId of the implementer is 123 and the implementer chose a vendorApiInfix of "v11r456" an API name Can\_Write defined in the SWS

This attribute is mandatory for all modules with upper multiplicity > 1. It shall not be used for modules with

> • the vendor specific EcucModuleDef used in this BswImplementation if it represents a single

> > 5

will translate to Can\_123\_v11r456\_Write.

\* ref Reference to the set of preconfigured (i.e. fixed)

**Tags:**xml.roleWrapperElement=true

\* ref Reference to one or more sets of recommended

*Class* **BswImplementation**

arRelease Version

preconfigured Configuration

recommended Configuration

vendorSpecific ModuleDef

the same BswBehavior.

[EcucModule](#page-87-2) [ConfigurationValues](#page-87-2)

<span id="page-83-0"></span>[EcucModule](#page-87-2) [ConfigurationValues](#page-87-2)

*PackageableElement*, *[Referrable](#page-96-2) Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswImplementation

**Tags:**atp.recommendedPackage=BswImplementations

behavior BswInternalBehavior 1 ref The behavior of this implementation.

EcucModuleDef \* ref Reference to

*Note* Contains the implementation specific information in addition to the generic specification (BswModule

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-89-1)*, *[Implementation](#page-91-1)*, *MultilanguageReferrable*,

vendorApiInfix Identifier 0..1 attr In driver modules which can be instantiated several times

5

84 of 110 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

SWS>.

upper multiplicity =1.

module

See also SWS\_BSW\_00102.

<span id="page-83-1"></span>Description and BswBehavior). It is possible to have several different BswImplementations referring to

RevisionLabelString 1 attr Version of the AUTOSAR Release on which this

AUTOSAR.

4 • several EcucModuleDefs used in this Bsw Implementation if it represents a cluster of

• one or no EcucModuleDefs used in this Bsw Implementation if it represents a library

modules

**Tags:**xml.roleWrapperElement=true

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

4

<span id="page-84-0"></span>**Table A.3: BswImplementation**

*Note* Root element for the description of a single BSW module or BSW cluster. In case it describes a BSW module, the short name of this element equals the name of the BSW module.

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *CollectableElement*, *[Identifiable](#page-89-1)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-96-2)*

expectedEntry BswModuleEntry \* ref Indicates an entry which is required by this module.

BswModuleDependency \* aggr Describes the dependency to another BSW module.

**Tags:**

**Tags:**

**Tags:**

BswModuleEntry \* ref Specifies an entry provided by this module which can be

**Tags:**

5

85 of 110 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

*Class* **BswImplementation**

*Class* **BswModuleDescription**

bswModule Dependency

bswModule Documentation

implemented Entry

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswOverview

*Attribute Type Mult. Kind Note*

SwComponent Documentation

**Tags:**atp.recommendedPackage=BswModuleDescriptions

ModuleDescription can be distributed over several physical files. Therefore the aggregation is <<atp

AUTOSAR standard. For non-standardized modules, a proprietary identifier can be optionally chosen.

which can be called from another parition or core.This entry is declared locally to this context and will be connected to the requiredClientServerEntry of another or the same module via the configuration of the BSW

atp.Splitkey=providedClientServerEntry.shortName, providedClientServerEntry.variationPoint.shortLabel

order to be read from another partition or core.The providedData is declared locally to this context and will be connected to the requiredData of another or the same module via the configuration of the BSW Scheduler.

atp.Splitkey=providedData.shortName, provided

module or cluster. It can be connected to the required ModeGroups of other modules or clusters via the configuration of the BswScheduler. It can also be synchronized with modes provided via ports by an associated ServiceSwComponentType, EcuAbstraction SwComponentType or ComplexDeviceDriverSw

atp.Splitkey=providedModeGroup.shortName, provided

connected to the requiredTriggers of other modules or clusters via the configuration of the BswScheduler. It can also be synchronized with Triggers provided via ports by an associated ServiceSwComponentType, Ecu AbstractionSwComponentType or ComplexDeviceDriver

5

atp.Splitkey=internalBehavior.shortName

\* aggr Specifies that this module provides a client server entry

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

Data.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

\* aggr A set of modes which is owned and provided by this

**Stereotypes:** atpSplitable; atpVariation

ModeGroup.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

xml.sequenceOffset=55

ComponentType.

xml.sequenceOffset=25

SwComponentType.

**Tags:**

releasedTrigger Trigger \* aggr A Trigger released by this module or cluster. It can be

5

86 of 110 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

xml.sequenceOffset=45

4

internalBehavior BswInternalBehavior \* aggr The various BswInternalBehaviors associated with a Bsw

moduleId PositiveInteger 0..1 attr Refers to the BSW Module Identifier defined by the

providedData [VariableDataPrototype](#page-108-2) \* aggr Specifies a data prototype provided by this module in

Splitable>>.

Scheduler.

**Tags:**

**Tags:**

**Tags:**

**Stereotypes:** atpSplitable

xml.sequenceOffset=65

**Tags:**xml.sequenceOffset=5

*Class* **BswModuleDescription**

Entry

BswModuleClientServer

ModeDeclarationGroup

Prototype

providedClient ServerEntry

providedMode Group

4

atp.Splitkey=releasedTrigger.shortName, released

which can be implemented on another parition or core.This entry is declared locally to this context and will be connected to the providedClientServerEntry of another or the same module via the configuration of the BSW

atp.Splitkey=requiredClientServerEntry.shortName, requiredClientServerEntry.variationPoint.shortLabel

to be provided from another partition or core.The required Data is declared locally to this context and will be connected to the providedData of another or the same module via the configuration of the BswScheduler.

**Stereotypes:** atpSplitable; atpVariation

\* aggr Specifies that this module requires a client server entry

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

\* aggr Specifies that this module or cluster depends on a certain

**Stereotypes:** atpSplitable; atpVariation

ModeGroup.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

Trigger.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

xml.sequenceOffset=40

atp.Splitkey=requiredTrigger.shortName, required

Data.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

xml.sequenceOffset=60

xml.sequenceOffset=30

BswScheduler.

BswScheduler.

**Tags:**

**Tags:**

requiredTrigger Trigger \* aggr Specifies that this module or cluster reacts upon an

**Table A.4: BswModuleDescription**

87 of 110 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

atp.Splitkey=requiredData.shortName, required

mode group. The requiredModeGroup is local to this context and will be connected to the providedModeGroup of another module or cluster via the configuration of the

atp.Splitkey=requiredModeGroup.shortName, required

external trigger.This requiredTrigger is declared locally to this context and will be connected to the providedTrigger of another module or cluster via the configuration of the

Trigger.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

xml.sequenceOffset=35

xml.sequenceOffset=50

4

**Tags:**

Scheduler.

**Tags:**

**Tags:**

requiredData [VariableDataPrototype](#page-108-2) \* aggr Specifies a data prototype required by this module in oder

*Class* **BswModuleDescription**

Entry

BswModuleClientServer

ModeDeclarationGroup

Prototype

requiredClient ServerEntry

requiredMode Group

<span id="page-87-0"></span>0..1 aggr The specified artifact needs to exist.

required.

As part of the BSW module description, the EcucModuleConfigurationValues element has two different

The recommendedConfiguration contains parameter values recommended by the BSW module vendor.

These two EcucModuleConfigurationValues are used when the base EcucModuleConfigurationValues

configuration.

**Tags:**

based on.

atpVariation: [RS\_ECUC\_00078] **Stereotypes:** atpSplitable; atpVariation

container.variationPoint.shortLabel vh.latestBindingTime=postBuild xml.sequenceOffset=10

specific module configuration. **Stereotypes:** atpIdentityContributor **Tags:**xml.sequenceOffset=-10

atp.Splitkey=container.definition, container.shortName,

ConfigurationValues element. Typically, this is a vendor

Parameter definition to which this values conform to / are

For the Definition of ModuleDef ECUC Parameters the AdminData shall be used to express the semantic changes. The compatibility rules between the definition and value revision labels is up to the module's vendor.

The preconfiguredConfiguration contains values for those parameters which are fixed by the

(as part of the base ECU configuration) is created to fill parameters with initial values.

**Tags:**atp.recommendedPackage=EcucModuleConfigurationValuess

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-89-1)*, *MultilanguageReferrable*, *Packageable*

container EcucContainerValue \* aggr Aggregates all containers that belong to this module

definition EcucModuleDef 0..1 ref Reference to the definition of this EcucModule

ecucDefEdition RevisionLabelString 0..1 attr This is the version info of the ModuleDef ECUC

5

88 of 110 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

**Table A.5: DependencyOnArtifact**

*Note* Head of the configuration of one Module. A Module can be a BSW module as well as the RTE and ECU

<span id="page-87-2"></span>1..\* attr Specification for which process step(s) this dependency is

*Class* **DependencyOnArtifact**

<span id="page-87-1"></span>Object

usage DependencyUsage Enum

AutosarEngineering

*Class* **EcucModuleConfigurationValues**

Infrastructure.

*Element*, *[Referrable](#page-96-2)*

*Attribute Type Mult. Kind Note*

roles:

*Package* M2::AUTOSARTemplates::ECUCDescriptionTemplate

implementation and cannot be changed.

artifact Descriptor

*Package* M2::AUTOSARTemplates::CommonStructure::Implementation *Note* Dependency on the existence of another artifact, e.g. a library. *Base ARObject*, *[Identifiable](#page-89-1)*, *MultilanguageReferrable*, *[Referrable](#page-96-2) Attribute Type Mult. Kind Note*

ConfigurationValues element provides. If this element is not used in a particular role (e.g. preconfigured Configuration or recommendedConfiguration) then the value shall be one of VariantPreCompile, VariantLink

EcucModuleConfigurationValues element is configuring. This is optional because the EcucModuleConfiguration Values element is also used to configure the ECU infrastructure (memory map) or Application SW-Cs. However in case the EcucModuleConfigurationValues are used to configure the module, the reference is mandatory in order to fetch module specific "common" published

to have (i.e., introduced at link or post-build time) new post-build variation points. TRUE means yes, FALSE means no. If the attribute is not defined, FALSE

4

0..1 attr Specifies the kind of deliverable this EcucModule

Time, VariantPostBuild.

semantics shall be assumed.

\* ref References to the configuration of individual software modules that are present on this ECU. atpVariation: [RS\_ECUC\_00079] **Stereotypes:** atpVariation

Configuration Description.

**Tags:**vh.latestBindingTime=preCompileTime

relevant for the ECU configured with that ECU

<span id="page-88-1"></span>[BswImplementation](#page-83-1) 0..1 ref Referencing the BSW module description, which this

information.

Boolean 0..1 attr Indicates whether a module implementation has or plans

<span id="page-88-0"></span>**Table A.6: EcucModuleConfigurationValues**

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-89-1)*, *MultilanguageReferrable*, *Packageable*

ecuExtract System 0..1 ref Represents the extract of the System Configuration that is

**Table A.7: EcucValueCollection**

*Note* This class specifies an engineering object. Usually such an object is represented by a file artifact. The

5

89 of 110 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

The engineering object is uniquely identified by domain+category+shortLabel+revisionLabel.

properties of engineering object are such that the artifact can be found by querying an ASAM catalog file.

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::EngineeringObject

*Class* **EcucModuleConfigurationValues**

EcucConfiguration VariantEnum

implementation ConfigVariant

postBuildVariant

*Class* **EcucValueCollection**

ecucValue [EcucModule](#page-87-2)

*Base ARObject*

*Package* M2::AUTOSARTemplates::ECUCDescriptionTemplate

*Attribute Type Mult. Kind Note*

*Subclasses* AutosarEngineeringObject, BuildEngineeringObject, Graphic

*Attribute Type Mult. Kind Note*

*Element*, *[Referrable](#page-96-2)*

[ConfigurationValues](#page-87-2)

*Class EngineeringObject* (abstract)

*Note* This represents the anchor point of the ECU configuration description. **Tags:**atp.recommendedPackage=EcucValueCollections

Used

module Description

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

4

category NameToken 1 attr This denotes the role of the engineering object in the

domain NameToken 0..1 attr This denotes the domain in which the engineering object

revisionLabel RevisionLabelString \* attr This is a revision label denoting a particular version of the

<span id="page-89-0"></span>shortLabel NameToken 1 attr This is the short name of the engineering object. Note

<span id="page-89-1"></span>**Table A.8: EngineeringObject**

*Note* Instances of this class can be referred to by their identifier (within the namespace borders). In addition to

*Subclasses* ARPackage, *AbstractDoIpLogicAddressProps*, *AbstractEvent*, *AbstractImplementationDataTypeElement*,

5

90 of 110 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

this, Identifiables are objects which contribute significantly to the overall structure of an AUTOSAR

*AbstractSecurityEventFilter*, *AbstractSecurityIdsmInstanceFilter*, *AbstractServiceInstance*, Application Endpoint, ApplicationError, ApplicationPartitionToEcuPartitionMapping, AsynchronousServerCallResult Point, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpFeature*, AutosarOperationArgumentInstance, AutosarVariableInstance, *BinaryManifestAddressableObject*, BinaryManifestItemDefinition, *Binary ManifestResource*, BinaryManifestResourceDefinition, BlockState, BswInternalTriggeringPoint, Bsw ModuleDependency, *BuildActionEntity*, BuildActionEnvironment, CanTpAddress, CanTpChannel, CanTp Node, Chapter, ClassContentConditional, ClientIdDefinition, ClientServerOperation, Code, *Collectable Element*, ComManagementMapping, *CommConnectorPort*, *CommunicationConnector*, *Communication Controller*, Compiler, ConsistencyNeeds, ConsumedEventGroup, CouplingPort, *CouplingPortStructural Element*, *CpSoftwareClusterResource*, CpSoftwareClusterResourceToApplicationPartitionMapping, Cp SoftwareClusterToEcuInstanceMapping, CpSoftwareClusterToResourceMapping, *CryptoService Mapping*, DataPrototypeGroup, DataTransformation, [DependencyOnArtifact,](#page-87-0) *DiagEventDebounce Algorithm*, DiagnosticConnectedIndicator, DiagnosticDataElement, DiagnosticFunctionInhibitSource, *DiagnosticRoutineSubfunction*, DltArgument, DltLogChannel, DltMessage, DoIpInterface, DoIpLogic Address, DoIpRoutingActivation, ECUMapping, *EOCExecutableEntityRefAbstract*, EcuPartition, Ecuc ContainerValue, *EcucDefinitionElement*, EcucDestinationUriDef, EcucEnumerationLiteralDef, Ecuc Query, EcucValidationCondition, EndToEndProtection, EthernetWakeupSleepOnDatalineConfig, ExclusiveArea, *ExecutableEntity*, *ExecutionTime*, FMAttributeDef, FMFeatureMapAssertion, FMFeature MapCondition, FMFeatureMapElement, FMFeatureRelation, FMFeatureRestriction, FMFeatureSelection, FlatInstanceDescriptor, FlexrayArTpNode, FlexrayTpConnectionControl, FlexrayTpNode, FlexrayTpPdu Pool, *FrameTriggering*, GeneralParameter, GlobalTimeGateway, *GlobalTimeMaster*, *GlobalTimeSlave*, *HeapUsage*, HwAttributeDef, HwAttributeLiteralDef, HwPin, HwPinGroup, IPSecRule, IPv6ExtHeader 5

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

description. In particular, Identifiables might contain Identifiables.

*Class EngineeringObject* (abstract)

*Class Identifiable* (abstract)

*Base ARObject*, *MultilanguageReferrable*, *[Referrable](#page-96-2)*

4

VariableAccess, VariationPointProxy, ViewMap, VlanConfig, WaitPoint

adminData AdminData 0..1 aggr This represents the administrative data for the identifiable

annotation Annotation \* aggr Possibility to provide additional notes while defining a

<span id="page-90-0"></span>category CategoryString 0..1 attr The category is a keyword that specializes the semantics

introduction DocumentationBlock 0..1 aggr This represents more information about how the object in

5

91 of 110 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

uuid String 0..1 attr The purpose of this attribute is to provide a globally

object.

**Tags:**xml.sequenceOffset=-40

**Tags:**xml.sequenceOffset=-50

identify the object in question.

**Tags:**xml.sequenceOffset=-60

**Tags:**xml.sequenceOffset=-30

DocumentationBlock.

0..1 aggr This represents a general but brief (one paragraph)

are mere design notes. **Tags:**xml.sequenceOffset=-25

model element (e.g. the ECU Configuration Parameter Values). These are not intended as documentation but

of the Identifiable. It affects the expected existence of attributes and the applicability of constraints.

description what the object in question is about. It is only one paragraph! Desc is intended to be collected into overview tables. This property helps a human reader to

More elaborate documentation, (in particular how the object is built or used) should go to "introduction".

unique identifier for an instance of a meta-class. The values of this attribute should be globally unique strings prefixed by the type of identifier. For example, to include a DCE UUID as defined by The Open Group, the UUID would be preceded by "DCE:". The values of this attribute may be used to support merging of different AUTOSAR models. The form of the UUID (Universally Unique Identifier) is taken from a standard defined by the Open Group (was Open Software Foundation). This standard is widely used, including by Microsoft for COM (GUIDs) and 5

question is built or is used. Therefore it is a

*Attribute Type Mult. Kind Note*

4 FilterList, ISignalToIPduMapping, ISignalTriggering, *IdentCaption*, InternalTriggeringPoint, J1939Shared AddressCluster, J1939TpNode, Keyword, LifeCycleState, LinScheduleTable, LinTpNode, Linker, Mac MulticastGroup, McDataInstance, [MemorySection,](#page-93-0) ModeDeclaration, ModeDeclarationMapping, Mode SwitchPoint, NetworkEndpoint, *NmCluster*, NmEcu, *NmNode*, NvBlockDescriptor, *PackageableElement*, ParameterAccess, PduToFrameMapping, PduTriggering, PerInstanceMemory, *PhysicalChannel*, Port ElementToCommunicationResourceMapping, PortGroup, *PortInterfaceMapping*, PossibleErrorReaction, ResourceConsumption, RootSwCompositionPrototype, RptComponent, RptContainer, RptExecutable Entity, RptExecutableEntityEvent, RptExecutionContext, RptProfile, RptServicePoint, RunnableEntity Group, *SdgAttribute*, SdgClass, SecureCommunicationAuthenticationProps, SecureCommunication FreshnessProps, SecurityEventContextProps, *ServerCallPoint*, *ServiceNeeds*, SignalServiceTranslation ElementProps, SignalServiceTranslationEventProps, SignalServiceTranslationProps, SocketAddress, SomeipTpChannel, *SpecElementReference*, *StackUsage*, StaticSocketConnection, StructuredReq, Sw GenericAxisParamType, SwServiceArg, SwcServiceDependency, SwcToApplicationPartitionMapping, SwcToEcuMapping, [SwcToImplMapping,](#page-105-0) [SystemMapping,](#page-106-0) TDCpSoftwareClusterMapping, TDCp SoftwareClusterResourceMapping, TcpOptionFilterList, TimingCondition, *TimingConstraint*, *Timing Description*, TimingExtensionResource, TimingModeInstance, TlsCryptoCipherSuite, Topic1, TpAddress, TraceableTable, TraceableText, *TracedFailure*, *TransformationProps*, TransformationTechnology, Trigger,

*Class Identifiable* (abstract)

desc MultiLanguageOverview Paragraph

4 by many companies for DCE, which is based on CORBA. The method for generating these 128-bit IDs is published in the standard and the effectiveness and uniqueness of the IDs is not in practice disputed. If the id namespace is

"DCE:2fac1234-31f8-11b4-a222-08002b34c003". The uuid attribute has no semantic meaning for an AUTOSAR model and there is no requirement for AUTOSAR tools to

omitted, DCE is assumed. An example is

software delivered with this implementation.

**Tags:**vh.latestBindingTime=codeGenerationTime

integration of this Implementation by an associated generator tool. Note that this is an optional information since it might not always be in the scope of a single module or component to provide this information.

this implementation. The aggregtion is <<atpSplitable>>

Implementation model, this description will be added later

5

**Tags:**vh.latestBindingTime=preCompileTime

because in case of an already exisiting BSW

0..1 attr Programming language the implementation was created

in the process, namely at code generation time.

existance of another artifact (e.g. a library). This aggregation of DependencyOnArtifact is subject to variability with the purpose to support variability in the

implementations. Different algorithms in the

**Stereotypes:** atpVariation

**Stereotypes:** atpVariation

**Stereotypes:** atpSplitable **Tags:**atp.Splitkey=mcSupport

this implementation.

been released.

manage the timestamp. **Tags:**xml.attribute=true

4

<span id="page-91-1"></span>**Table A.9: Identifiable**

BuildActionManifest 0..1 ref A manifest specifying the intended build actions for the

been released

[DependencyOnArtifact](#page-87-0) \* aggr Relates to an artifact that will be generated during the

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-89-1)*, *MultilanguageReferrable*, *Packageable*

codeDescriptor Code \* aggr Specifies the provided implementation code.

compiler Compiler \* aggr Specifies the compiler for which this implementation has

hwElement HwElement \* ref The hardware elements (e.g. the processor) required for

mcSupport McSupportData 0..1 aggr The measurement & calibration support data belonging to

in.

linker Linker \* aggr Specifies the linker for which this implementation has

requiredArtifact [DependencyOnArtifact](#page-87-0) \* aggr Specifies that this Implementation depends on the

5

92 of 110 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

*Class Identifiable* (abstract)

*Class Implementation* (abstract)

buildAction Manifest

generated Artifact

programming Language

*Element*, *[Referrable](#page-96-2) Subclasses* [BswImplementation,](#page-83-1) [SwcImplementation](#page-101-1)

Programminglanguage

<span id="page-91-0"></span>Enum

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::Implementation

*Note* Description of an implementation a single software component or module.

4 implementation might cause different dependencies, e.g.

**Tags:**vh.latestBindingTime=preCompileTime

generate additional artifacts during integration.

**Tags:**vh.latestBindingTime=preCompileTime

are described within the ResourceConsumption class.

**Tags:**atp.Splitkey=resourceConsumption.shortName

behavior to be attached to an implementation description (for AUTOSAR Service, ECU Abstraction and Complex Driver Components). It is up to the methodology to define whether this reference has to be set for the Swc- or Bsw

contains three levels (like major, minor, patch), its values

the number of used libraries. **Stereotypes:** atpVariation

**Stereotypes:** atpVariation

**Stereotypes:** atpSplitable

Implementtion or for both.

are vendor specific.

AUTOSAR vendor list

[DependencyOnArtifact](#page-87-0) \* aggr Relates this Implementation to a generator tool in order to

ResourceConsumption 0..1 aggr All static and dynamic resources for each implementation

SwcBswMapping 0..1 ref This allows a mapping between an SWC and a BSW

swVersion RevisionLabelString 0..1 attr Software version of this implementation. The numbering

<span id="page-92-1"></span>**Table A.10: Implementation**

*Note* Describes a reusable data type on the implementation level. This will typically correspond to a typedef in

*Base ARElement*, *ARObject*, *AbstractImplementationDataType*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*,

*AtpType*, *AutosarDataType*, *CollectableElement*, *[Identifiable](#page-89-1)*, *MultilanguageReferrable*, *Packageable*

String 0..1 attr Specifies the profile which the array will follow in case this

Boolean 0..1 attr This attribute is only valid if the attribute category is set to STRUCTURE.

optional.

type.

5

93 of 110 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

data type is a variable size array.

If set to True, this attribute indicates that the ImplementationDataType has been created with the intention to define at least one element of the structure as

The aggregation of ImplementionDataTypeElement is subject to variability with the purpose to support the 5

\* aggr Specifies an element of an array, struct, or union data

String 0..1 attr Optional: code generator used.

<span id="page-92-0"></span>vendorId PositiveInteger 0..1 attr Vendor ID of this Implementation according to the

*Package* M2::AUTOSARTemplates::CommonStructure::ImplementationDataTypes

**Tags:**atp.recommendedPackage=ImplementationDataTypes

4

*Class Implementation* (abstract)

*Class* **ImplementationDataType**

C-code.

*Element*, *[Referrable](#page-96-2)*

ImplementationData TypeElement

*Attribute Type Mult. Kind Note*

required GeneratorTool

resource Consumption

swcBsw Mapping

usedCode Generator

dynamicArray SizeProfile

isStructWith Optional Element

subElement (ordered)

4 conditional existence of elements inside a Implementation

DataType representing a structure.

**Tags:**vh.latestBindingTime=preCompileTime

**Tags:**atp.Splitkey=symbolProps.shortName

AUTOSAR toolchain is supposed to trigger data type

**Stereotypes:** atpVariation

**Stereotypes:** atpSplitable

DataType.

<span id="page-93-2"></span>definitions.

The MemorySection shortNames of referring MemorySections and therefore the belonging Memory Allocation Keywords in the code are build with the shortName of the SwAddrMethod. This is the

<span id="page-93-1"></span>The MemorySection shortNames of referring MemorySections and therefore the belonging Memory Allocation Keywords in the code are build with the shortName of the SwAddrMethod and a variable

Thereby the alignment postfix needs to be consistent with the alignment attribute of the related

be declared by the Implementation Description of the module or component, which actually allocates the memory in its code. This means in case of data prototypes which are allocated by the RTE, that the generated Implementation Description of the RTE shall contain the corresponding MemorySections. The attribute "symbol" (if symbol is missing: "shortName") defines the module or component specific section name used in the code. For details see the document "Specification of Memory Mapping".

<span id="page-93-0"></span>**Table A.12: MemoryAllocationKeywordPolicyType**

*Note* Provides a description of an abstract memory section used in the Implementation for code or data. It shall

<SwAddrMethod shortName>[\_<further specialization nominator>][\_<alignment>] where

5

94 of 110 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

• **[<SwAddrMethod shortName>]** is the shortName of the referenced SwAddrMethod

• **[\_<further specialization nominator>]** is an optional infix to indicate the specialization in the case that several MemorySections for different purpose of the same Implementation Description

• **[\_<alignment>]** is the alignment attributes value and is only applicable in the case that the memoryAllocationKeywordPolicy value of the referenced SwAddrMethod is set to addrMethod

5

*Package* M2::AUTOSARTemplates::CommonStructure::ResourceConsumption::MemorySectionUsage

referring to the same or equally named SwAddrMethods.

Typically the section name is build according the pattern:

ShortNameAndAlignment

4

symbolProps SymbolProps 0..1 aggr This represents the SymbolProps for the Implementation

**Table A.11: ImplementationDataType**

typeEmitter NameToken 0..1 attr This attribute is used to control which part of the

*Note* Enumeration to specify the name pattern of the Memory Allocation Keyword.

default value if the attribute does not exist. **Tags:**atp.EnumerationLiteralIndex=0

**Tags:**atp.EnumerationLiteralIndex=1

*Class* **ImplementationDataType**

*Enumeration* **MemoryAllocationKeywordPolicyType** *Package* M2::MSR::DataDictionary::AuxillaryObjects

alignment postfix.

MemorySection.

*Literal Description*

*Class* **MemorySection**

addrMethodShort

addrMethodShort NameAndAlignment

Name

4

Description resp. the SwComponentType. It can be superseded by the prefix attribute.

alignment AlignmentType 0..1 attr The attribute describes the alignment of objects within

executableEntity ExecutableEntity \* ref Reference to the ExecutableEntitites located in this

option Identifier \* attr This attribute introduces the ability to specify further

<span id="page-94-0"></span>prefix [SectionNamePrefix](#page-100-0) 0..1 ref The prefix used to set the memory section's namespace

swAddrmethod [SwAddrMethod](#page-100-1) 0..1 ref This association indicates that this module specific

5

95 of 110 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

support.

size PositiveInteger 0..1 attr The size in bytes of the section.

4 MemorySection used to Implement the code of RunnableEntitys and BswSchedulableEntitys shall have a symbol (if missing: shortName) identical to the referred SwAddrMethod to conform to the generated RTE

In addition to the section name described above, a prefix is used in the corresponding macro code in order to define a name space. This prefix is by default given by the shortName of the BswModule

CIdentifier 0..1 attr Defines a specific symbol in order to generate the

this memory section.

Addrmethod is the same.

section. This allows to locate different Executable Entitities in different sections even if the associated Sw

compiler abstraction "memclass" code for this Memory Section. The existence of this attribute supersedes the usage of swAddrmethod.shortName for this purpose. The complete name of the "memclass" preprocessor symbol is constructed as <prefix>\_<memClassSymbol> where prefix is defined in the same way as for the enclosing MemorySection. See also AUTOSAR\_SWS\_ CompilerAbstraction SWS\_COMPILER\_00040.

intended properties of this MemorySection. The following two values are standardized (to be used for code sections

• INLINE - The code section is declared with the compiler abstraction macro INLINE.

• LOCAL\_INLINE - The code section is declared with the compiler abstraction macro LOCAL\_

In both cases (INLINE and LOCAL\_INLINE) the inline expansion depends on the compiler specific

in the code. The existence of a prefix element supersedes rules for a default prefix (such as the Bsw ModuleDescription's shortName). This allows the user to define several name spaces for memory sections within

the scope of one module, cluster or SWC.

implementation of these macros. Depending on this, the code section either corresponds to an actual section in memory or is put into the section of the caller. See AUTOSAR\_SWS\_CompilerAbstraction for more details.

(abstract) memory section is part of an overall SwAddr Method, referred by the upstream declarations (e.g. calibration parameters, data element prototypes, code entities) which share a common addressing strategy. This can be evaluated for the ECU configuration of the build

5

This is applicable to code sections only.

only and exclusively to each other):

INLINE

*Class* **MemorySection**

memClass Symbol

header files.

*Base ARObject*, *[Identifiable](#page-89-1)*, *MultilanguageReferrable*, *[Referrable](#page-96-2) Attribute Type Mult. Kind Note*

4 This association shall always be declared by the Implementation description of the module or component, which allocates the memory in its code. This means in case of data prototypes which are allocated by the RTE, that the software components only declare the grouping of its data prototypes to SwAddrMethods, and the generated Implementation Description of the RTE actually

description. By using this attribute for code generation (instead of the shortName) it is possible to define several different MemorySections having the same name - e.g. symbol = CODE - but using different sectionName

sets up this association.

Prefixes.

4

<span id="page-95-0"></span>symbol Identifier 0..1 attr Defines the section name as explained in the main

<span id="page-95-3"></span>**Table A.13: MemorySection**

*Note* Enumeration to specify the essential nature of the data which can be allocated in a common memory

calibrationVariables This memory section is reserved for "virtual variables" that are computed by an MCD system during a

class by the means of the AUTOSAR Memory Mapping.

measurement session but do not exist in the ECU memory.

<span id="page-95-1"></span>code To be used for mapping code to application block, boot block, external flash etc.

time "virtual parameters" are allocated in the ECU memory.

parameters) during an offline-calibration session.

configData Constants with attributes that show that they reside in one segment for module configuration.

excludeFromFlash This memory section is reserved for "virtual parameters" that are taken for computing the values of

<span id="page-95-2"></span>var To be used for global or static variables. The expected initialization is specified with the attribute

**Table A.14: MemorySectionType**

96 of 110 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

so-called dependent parameter of an MCD system. Dependent Parameters that are not at the same

Virtual parameters, on the other hand, are not allocated in the ECU memory. Virtual parameters exist in the ECU Hex file for the purpose of being considered (for computing the values of dependent

**Tags:**atp.EnumerationLiteralIndex=2 calprm To be used for calibratable constants of ECU-functions. **Tags:**atp.EnumerationLiteralIndex=3

**Tags:**atp.EnumerationLiteralIndex=4

**Tags:**atp.EnumerationLiteralIndex=5

**Tags:**atp.EnumerationLiteralIndex=6

**Tags:**atp.EnumerationLiteralIndex=7

**Tags:**atp.EnumerationLiteralIndex=9

sectionInitializationPolicy.

const To be used for global or static constants.

*Class* **MemorySection**

*Enumeration* **MemorySectionType**

*Literal Description*

*Package* M2::MSR::DataDictionary::AuxillaryObjects

needs to be unique within its context and is intended for humans but even more for technical reference.

**Stereotypes:** atpIdentityContributor

composed of several shortNameFragments.

\* aggr This represents the formal definition of a an argument to

\* aggr The server call result point admits a runnable to fetch the result of an asynchronous server call.

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

The aggregation of AsynchronousServerCallResultPoint is subject to variability with the purpose to support the conditional existence of client server PortPrototypes and the variant existence of server call result points in the

atp.Splitkey=asynchronousServerCallResultPoint.short Name, asynchronousServerCallResultPoint.variation

RunnableEntity can be invoked concurrently (even for one instance of the corresponding AtomicSwComponent Type). This implies that it is the responsibility of the implementation of the RunnableEntity to take care of this form of concurrency. Note that the default value of this

xml.enforceMinMultiplicity=true xml.sequenceOffset=-100

**Tags:**xml.sequenceOffset=-90

*Class Referrable* (abstract)

*Base ARObject*

shortName Fragment

argument (ordered)

asynchronous ServerCall ResultPoint

canBeInvoked Concurrently

*Class* **RunnableEntity**

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

*Note* Instances of this class can be referred to by their identifier (while adhering to namespace borders).

*Subclasses AtpDefinition*, BswDistinguishedPartition, *BswModuleCallPoint*, BswModuleClientServerEntry, Bsw

<span id="page-96-0"></span>shortName Identifier 1 attr This specifies an identifying shortName for the object. It

ConnectionBundle, TimeSyncServerConfiguration, TpConnectionIdent

*Attribute Type Mult. Kind Note*

<span id="page-96-2"></span>VariableAccess, CouplingPortTrafficClassAssignment, DiagnosticDebounceAlgorithmProps, *Diagnostic EnvModeElement*, EthernetPriorityRegeneration, EventHandler, ExclusiveAreaNestingOrder, *Hw DescriptionEntity*, *ImplementationProps*, LinSlaveConfigIdent, ModeTransition, *MultilanguageReferrable*, PduActivationRoutingGroup, PncMappingIdent, *SingleLanguageReferrable*, SoConIPduIdentifier, Socket

**Tags:**

Type and are executed under control of the RTE. RunnableEntities are for instance set up to respond to

a RunnableEntity.

implementation.

Point.shortLabel

attribute is set to "false".

**Tags:**

Boolean 0..1 attr If the value of this attribute is set to "true" the enclosing

5

97 of 110 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

ShortNameFragment \* aggr This specifies how the Referrable.shortName is

<span id="page-96-1"></span>**Table A.15: Referrable**

*Note* A RunnableEntity represents the smallest code-fragment that is provided by an AtomicSwComponent

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *ExecutableEntity*, *[Identifiable](#page-89-1)*, *Multilanguage*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior

data reception or operation invocation on a server.

*Referrable*, *[Referrable](#page-96-2)*

AsynchronousServer CallResultPoint

RunnableEntity Argument

*Attribute Type Mult. Kind Note*

of a sender-receiver PortPrototype or nv data of a nv data

The aggregation of dataReadAccess is subject to variability with the purpose to support the conditional existence of sender receiver ports or the variant existence

atp.Splitkey=dataReadAccess.shortName, dataRead

PortPrototype. The result is passed back to the application by means of an argument in the function

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

The aggregation of dataReceivePointByArgument is subject to variability with the purpose to support the conditional existence of sender receiver PortPrototype or the variant existence of data receive points in the

atp.Splitkey=dataReceivePointByArgument.shortName, dataReceivePointByArgument.variationPoint.shortLabel

of a sender-receiver PortPrototype or nv data of a nv data

The result is passed back to the application by means of the return value. The aggregation of dataReceivePointBy Value is subject to variability with the purpose to support the conditional existence of sender receiver ports or the

atp.Splitkey=dataReceivePointByValue.shortName, data ReceivePointByValue.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

of a sender-receiver PortPrototype or nv data of a nv data

The aggregation of dataSendPoint is subject to variability with the purpose to support the conditional existence of sender receiver PortPrototype or the variant existence of

atp.Splitkey=dataSendPoint.shortName, dataSend

variant existence of data receive points in the

**Stereotypes:** atpSplitable; atpVariation

data send points in the implementation. **Stereotypes:** atpSplitable; atpVariation

Point.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

of a sender-receiver PortPrototype or nv data of a nv data

of dataReadAccess in the implementation. **Stereotypes:** atpSplitable; atpVariation

Access.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

4

VariableAccess \* aggr RunnableEntity has implicit read access to dataElement

**Tags:**

VariableAccess \* aggr RunnableEntity has explicit read access to dataElement

signature.

**Tags:**

VariableAccess \* aggr RunnableEntity has explicit read access to dataElement

PortPrototype.

implementation.

PortPrototype.

**Tags:**

**Tags:**

dataSendPoint VariableAccess \* aggr RunnableEntity has explicit write access to dataElement

5

98 of 110 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

implementation.

PortPrototype.

*Class* **RunnableEntity**

dataRead Access

dataReceive PointBy Argument

dataReceive PointByValue

of a sender-receiver PortPrototype or nv data of a nv data

The aggregation of dataWriteAccess is subject to variability with the purpose to support the conditional existence of sender receiver ports or the variant existence

atp.Splitkey=dataWriteAccess.shortName, dataWrite

variability with the purpose to support the conditional existence of trigger ports or the variant existence of external triggering points in the implementation.

atp.Splitkey=externalTriggeringPoint.ident.shortName, externalTriggeringPoint.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

atp.Splitkey=internalTriggeringPoint.shortName, internal

of ModeAccessPoint is subject to variability with the purpose to support the conditional existence of mode ports or the variant existence of mode access points in

atp.Splitkey=modeAccessPoint.ident.shortName, mode

of ModeSwitchPoint is subject to variability with the purpose to support the conditional existence of mode ports or the variant existence of mode switch points in the

atp.Splitkey=modeSwitchPoint.shortName, modeSwitch

variability with the purpose to support the variant existence of internal triggering points in the

of dataWriteAccess in the implementation. **Stereotypes:** atpSplitable; atpVariation

Access.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

TriggeringPoint.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

AccessPoint.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

Point.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

4

VariableAccess \* aggr RunnableEntity has implicit write access to dataElement

**Tags:**

ExternalTriggeringPoint \* aggr The aggregation of ExternalTriggeringPoint is subject to

**Tags:**

InternalTriggeringPoint \* aggr The aggregation of InternalTriggeringPoint is subject to

**Tags:**

ModeAccessPoint \* aggr The runnable has a mode access point. The aggregation

**Tags:**

ModeSwitchPoint \* aggr The runnable has a mode switch point. The aggregation

**Tags:**

5

99 of 110 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

implementation.

the implementation.

implementation.

PortPrototype.

*Class* **RunnableEntity**

dataWrite Access

external TriggeringPoint

internal TriggeringPoint

modeAccess Point

modeSwitch Point

RunnableEntity needs read only access to a Parameter DataPrototype which may either be local or within a Port

The aggregation of ParameterAccess is subject to variability with the purpose to support the conditional existence of parameter ports and component local parameters as well as the variant existence of Parameter

atp.Splitkey=parameterAccess.shortName, parameter

RunnableEntity needs read access to a VariableData Prototype in the role of implicitInterRunnableVariable or

The aggregation of readLocalVariable is subject to variability with the purpose to support the conditional existence of implicitInterRunnableVariable and explicit InterRunnableVariable or the variant existence of read LocalVariable (points) in the implementation. **Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=readLocalVariable.shortName, readLocal

aggregation of ServerCallPoint is subject to variability with the purpose to support the conditional existence of client server PortPrototypes or the variant existence of server

atp.Splitkey=serverCallPoint.shortName, serverCall

This is considered the API of the RunnableEntity and is

RunnableEntity needs write access to a VariableData Prototype in the role of implicitInterRunnableVariable or

The aggregation of writtenLocalVariable is subject to variability with the purpose to support the conditional existence of implicitInterRunnableVariable and explicit InterRunnableVariable or the variant existence of written

atp.Splitkey=writtenLocalVariable.shortName, written

LocalVariable (points) in the implementation. **Stereotypes:** atpSplitable; atpVariation

LocalVariable.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

Access (points) in the implementation. **Stereotypes:** atpSplitable; atpVariation

Access.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

explicitInterRunnableVariable.

Variable.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

call points in the implementation. **Stereotypes:** atpSplitable; atpVariation

Point.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

explicitInterRunnableVariable.

required during the RTE contract phase.

4

ParameterAccess \* aggr The presence of a ParameterAccess implies that a

Prototype.

**Tags:**

VariableAccess \* aggr The presence of a readLocalVariable implies that a

**Tags:**

**Tags:**

VariableAccess \* aggr The presence of a writtenLocalVariable implies that a

**Tags:**

**Table A.16: RunnableEntity**

100 of 110 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

serverCallPoint ServerCallPoint \* aggr The RunnableEntity has a ServerCallPoint. The

symbol CIdentifier 0..1 attr The symbol describing this RunnableEntity's entry point.

waitPoint WaitPoint \* aggr The WaitPoint associated with the RunnableEntity.

*Class* **RunnableEntity**

parameter Access

readLocal Variable

writtenLocal Variable

<span id="page-100-0"></span>(header file) containing the preprocessor implementation

The usage of this link supersedes the usage of a memory mapping header with the default name (derived from the

of memory sections with this prefix.

BswModuleDescription's shortName).

0..1 attr Enumeration to specify the name pattern of the Memory

related objects shall be placed.

0..1 attr Specifies the expected initialization of the variables

as the attribute value "INIT"

associated with this addresssing method.

intended properties of the MemorySection in with the

These properties are handled as to be selected. The

In the Memory Mapping configuration, this option list is used to determine an appropriate MemMapAddressing

(inclusive those which are implementing VariableData Prototypes). Therefore this is an implementation constraint for initialization code of BSW modules (especially RTE) as well as the start-up code which initializes the memory segment to which the AutosarData Prototypes referring to the SwAddrMethod's are later on

If the attribute is not defined it has the identical semantic

intended options are mentioned in the list.

Allocation Keyword.

ModeSet.

mapped.

*Class* **SectionNamePrefix**

*Class* **SwAddrMethod**

memory Allocation KeywordPolicy

<span id="page-100-6"></span>section Initialization Policy

the using module or SWC. *Base ARObject*, *ImplementationProps*, *[Referrable](#page-96-2) Attribute Type Mult. Kind Note*

*Package* M2::MSR::DataDictionary::AuxillaryObjects

<span id="page-100-5"></span>[MemoryAllocation](#page-93-2) [KeywordPolicyType](#page-93-2)

SectionInitialization PolicyType

*Class* **SwBaseType**

*Package* M2::MSR::AsamHdo::BaseTypes

*Note* This meta-class represents a base type used within ECU software. **Tags:**atp.recommendedPackage=BaseTypes

*Package* M2::AUTOSARTemplates::CommonStructure::ResourceConsumption::MemorySectionUsage

*Note* A prefix to be used for generated code artifacts defining a memory section name in the source code of

<span id="page-100-2"></span>implementedIn [DependencyOnArtifact](#page-87-0) 0..1 ref Optional reference that allows to Indicate the code artifact

<span id="page-100-1"></span>**Table A.17: SectionNamePrefix**

*Note* Used to assign a common addressing method, e.g. common memory section, to data or code objects.

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *CollectableElement*, *[Identifiable](#page-89-1)*, *Multilanguage*

option Identifier \* attr This attribute introduces the ability to specify further

<span id="page-100-3"></span>sectionType [MemorySectionType](#page-95-3) 0..1 attr Defines the type of memory sections which can be

<span id="page-100-4"></span>**Table A.18: SwAddrMethod**

5

101 of 110 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

These objects could actually live in different modules or components.

**Tags:**atp.recommendedPackage=SwAddrMethods

*Referrable*, *PackageableElement*, *[Referrable](#page-96-2)*

*Attribute Type Mult. Kind Note*

4

<span id="page-101-0"></span>**Table A.19: SwBaseType**

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *[Identifiable](#page-89-1)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-96-2) Subclasses AtomicSwComponentType*, CompositionSwComponentType, ParameterSwComponentType

port PortPrototype \* aggr The PortPrototypes through which this SwComponent

portGroup PortGroup \* aggr A port group being part of this component.

ConsistencyNeeds \* aggr This represents the collection of ConsistencyNeeds

**Tags:**

**Tags:**

Label

**Tags:**

unitGroup UnitGroup \* ref This allows for the specification of which UnitGroups are

<span id="page-101-1"></span>**Table A.20: SwComponentType**

*Note* This meta-class represents a specialization of the general Implementation meta-class with respect to the

5

102 of 110 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcImplementation

**Tags:**atp.recommendedPackage=SwcImplementations

usage in application software.

owned by the enclosing SwComponentType. **Stereotypes:** atpSplitable; atpVariation

Needs.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

0..1 aggr This adds a documentation to the SwComponentType. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Tags:**vh.latestBindingTime=preCompileTime

atp.Splitkey=swComponentDocumentation, sw ComponentDocumentation.variationPoint.shortLabel

relevant in the context of referencing SwComponentType.

Type can communicate.

**Stereotypes:** atpVariation

xml.sequenceOffset=-10

PortPrototypes.

atp.Splitkey=consistencyNeeds.shortName, consistency

The aggregation of PortPrototype is subject to variability with the purpose to support the conditional existence of

atp.Splitkey=port.shortName, port.variationPoint.short

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *BaseType*, *CollectableElement*, *[Identifiable](#page-89-1)*,

*MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-96-2)*

*Attribute Type Mult. Kind Note* – – – – –

*Note* Base class for AUTOSAR software components.

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Class SwComponentType* (abstract)

SwComponent Documentation

*Class* **SwcImplementation**

*Class* **SwBaseType**

consistency Needs

swComponent Documentation

4

Implementation.

String 0..1 attr Identify a specific RTE vendor. This information is

software-component with respect to the RTE, i.e. the RunnableEntities and the RTEEvents they respond

[VariableDataPrototype](#page-108-2) \* aggr Defines an AUTOSAR typed memory-block that needs to

**Tags:**

InternalBehavior.

event RTEEvent \* aggr This is a RTEEvent specified for the particular Swc

5

103 of 110 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

access via permanent blocks.

number of memory objects.

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

<span id="page-102-0"></span>**Table A.21: SwcImplementation**

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-89-1)*, *InternalBehavior*, *Multilanguage*

*Note* The SwcInternalBehavior of an AtomicSwComponentType describes the relevant aspects of the

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior

\* aggr Allows a definition of the size of the per-instance memory

objects, in this case PerInstanceMemory.

**Tags:**vh.latestBindingTime=preCompileTime

potentially important at the time of integrating (in particular: linking) the application code with the RTE. The

be available for each instance of the SW-component. This is typically only useful if supportsMultipleInstantiation is set to "true" or if the component defines NVRAM

The aggregation of arTypedPerInstanceMemory is subject to variability with the purpose to support variability in the software component's implementations. Typically different algorithms in the implementation are requiring different

atp.Splitkey=arTypedPerInstanceMemory.shortName, ar TypedPerInstanceMemory.variationPoint.shortLabel

The aggregation of RTEEvent is subject to variability with the purpose to support the conditional existence of RTE events. Note: the number of RTE events might vary due to the conditional existence of PortPrototypes using Data 5

semantics is that (if the association exists) the corresponding code has been created to fit to the vendor-mode RTE provided by this specific vendor. Attempting to integrate the code with another RTE generated in vendor mode is in general not possible.

**Stereotypes:** atpVariation

for this implementation. The aggregation of PerInstance MemorySize is subject to variability with the purpose to support variability in the software components implementations. Typically different algorithms in the implementation are requiring different number of memory

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-89-1)*, *[Implementation](#page-91-1)*, *MultilanguageReferrable*,

behavior [SwcInternalBehavior](#page-102-0) 0..1 ref The internal behavior implemented by this

*Class* **SwcImplementation**

Size

*Class* **SwcInternalBehavior**

to.

*Referrable*, *[Referrable](#page-96-2)*

*Attribute Type Mult. Kind Note*

perInstance MemorySize

required RTEVendor

arTypedPer Instance Memory

*PackageableElement*, *[Referrable](#page-96-2) Attribute Type Mult. Kind Note*

PerInstanceMemory

4 ReceivedEvents or due to different scheduling needs of

atp.Splitkey=event.shortName, event.variationPoint.short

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

communication among runnables of the same component. The aggregation of implicitInterRunnable Variable is subject to variability with the purpose to support variability in the software components implementations. Typically different algorithms in the implementation are requiring different number of memory

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Tags:**atp.Splitkey=includedDataTypeSet

component for its implementation. **Stereotypes:** atpSplitable

\* aggr This aggregation represents the included Mode

DeclarationGroups **Stereotypes:** atpSplitable

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

\* aggr Options how to generate the ExclusiveArea related APIs.

ExclusiveArea the default values apply. **Stereotypes:** atpSplitable; atpVariation

Policy.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

4

algorithms.

**Tags:**

Label

**Tags:**

[VariableDataPrototype](#page-108-2) \* aggr Implement state message semantics for establishing

objects.

**Tags:**

[VariableDataPrototype](#page-108-2) \* aggr Implement state message semantics for establishing

objects.

**Tags:**

IncludedDataTypeSet \* aggr The includedDataTypeSet is used by a software

5

104 of 110 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

*Class* **SwcInternalBehavior**

SwcExclusiveArea

HandleTerminationAnd RestartEnum

IncludedMode DeclarationGroupSet

Policy

exclusiveArea Policy

explicitInter Runnable Variable

handle TerminationAnd Restart

implicitInter Runnable Variable

includedData TypeSet

includedMode Declaration GroupSet

\* aggr The purpose of this is that within the context of a given

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

\* aggr Defines parameter(s) or characteristic value(s) that needs to be available for each instance of the

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

scheduling needs of algorithms.

software-component. This is typically only useful if supportsMultipleInstantiation is set to "true". The aggregation of perInstanceParameter is subject to variability with the purpose to support variability in the software components implementations. Typically different algorithms in the implementation are requiring different

atp.Splitkey=perInstanceParameter.shortName, per InstanceParameter.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

from a runnable to the RTE and vice versa. The aggregation of PortPrototypes is subject to variability with the purpose to support the conditional existence of ports.

atp.Splitkey=portAPIOption, portAPIOption.variation

The aggregation of RunnableEntity is subject to variability with the purpose to support the conditional existence of RunnableEntities. Note: the number of RunnableEntities might vary due to the conditional existence of Port Prototypes using DataReceivedEvents or due to different

5

Memory.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

number of memory objects.

DefProps.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

SwComponentType some data def properties of individual instantiations can be modified. The aggregation of InstantiationDataDefProps is subject to variability with the purpose to support the conditional existence of Port Prototypes and component local memories like "per InstanceParameter" or "arTypedPerInstanceMemory".

atp.Splitkey=instantiationDataDefProps, instantiationData

software component. The aggregation of PerInstance Memory is subject to variability with the purpose to support variability in the software components implementations. Typically different algorithms in the implementation are requiring different number of memory

atp.Splitkey=perInstanceMemory.shortName, perInstance

4

**Tags:**

PerInstanceMemory \* aggr Defines a per-instance memory object needed by this

objects.

**Tags:**

**Tags:**

**Tags:**

Point.shortLabel

InternalBehavior.

portAPIOption PortAPIOption \* aggr Options for generating the signature of port-related calls

runnable [RunnableEntity](#page-96-1) \* aggr This is a RunnableEntity specified for the particular Swc

5

105 of 110 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

*Class* **SwcInternalBehavior**

Props

InstantiationDataDef

ParameterData Prototype

instantiation DataDefProps

perInstance Memory

perInstance Parameter

4

atp.Splitkey=runnable.shortName, runnable.variation

The aggregation of SwcServiceDependency is subject to variability with the purpose to support the conditional existence of ports as well as the conditional existence of

The SwcServiceDependency owned by an SwcInternal Behavior can be located in a different physical file in order to support that SwcServiceDependency might be provided in later development steps or even by different expert domain (e.g OBD expert for Obd related Service Needs) tools. Therefore the aggregation is <<atp

atp.Splitkey=serviceDependency.shortName, service

between SwComponentPrototypes of the same Sw ComponentType The aggregation of sharedParameter is subject to variability with the purpose to support variability in the software components implementations. Typically different algorithms in the implementation are requiring

atp.Splitkey=sharedParameter.shortName, shared

**Tags:**atp.Splitkey=variationPointProxy.shortName

can be multiply instantiated on one ECU. In this case the attribute will result in an appropriate component API on programming language level (with or without instance

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

\* aggr Defines the requirements on AUTOSAR Services for a

**Stereotypes:** atpSplitable; atpVariation

Dependency.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

\* aggr Defines parameter(s) or characteristic value(s) shared

different number of memory objects. **Stereotypes:** atpSplitable; atpVariation

Parameter.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

4

**Tags:**

Point.shortLabel

particular item.

ServiceNeeds.

Splitable>>.

**Tags:**

**Tags:**

Boolean 0..1 attr Indicate whether the corresponding software-component

handle).

VariationPointProxy \* aggr Proxy of a variation points in the C/C++ implementation.

<span id="page-105-0"></span>**Table A.22: SwcInternalBehavior**

5

106 of 110 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

**Stereotypes:** atpSplitable

*Class* **SwcInternalBehavior**

SwcService Dependency

ParameterData Prototype

service Dependency

shared Parameter

supports Multiple Instantiation

variationPoint Proxy

*Class* **SwcToImplMapping**

*Package* M2::AUTOSARTemplates::SystemTemplate::SWmapping

*Base ARObject*, *[Identifiable](#page-89-1)*, *MultilanguageReferrable*, *[Referrable](#page-96-2) Attribute Type Mult. Kind Note*

*Note* Map instances of an AtomicSwComponentType to a specific Implementation.

1..\* iref Reference to the software component instances that are

Implementation.

InstanceRef

[SwcImplementation](#page-101-1) 1 ref Reference to a specific Implementation description.

an ECU.

**Tags:**

CryptoServiceMapping \* aggr This aggregation represents the collection of crypto

Mapping.

ECUMapping \* aggr Mapping of hardware related topology elements onto their

Node.

5

107 of 110 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

**Tags:**

<span id="page-106-0"></span>**Table A.23: SwcToImplMapping**

*Note* The system mapping aggregates all mapping aspects (mapping of SW components to ECUs, mapping of

being mapped to the specified Implementation. The targeted SwComponentPrototype needs be of the Atomic SwComponentType being implemented by the referenced

**InstanceRef implemented by:**ComponentInSystem

component instance. This allows to achieve more precise estimates for the resource consumption that results from mapping the instance of an atomic SW component onto

Implementation to be used by the specified SW

\* aggr Mapping of ApplicationPartitions to EcuPartitions **Stereotypes:** atpSplitable; atpVariation

> Mapping.variationPoint.shortLabel vh.latestBindingTime=postBuild

communication channels. **Stereotypes:** atpVariation

\* aggr Mappings between Mode Management PortGroups and

**Stereotypes:** atpSplitable; atpVariation

ServiceMapping.variationPoint.shortLabel

**Tags:**vh.latestBindingTime=postBuild

\* aggr Mapping of a J1939ControllerApplication to a J1939Nm

vh.latestBindingTime=postBuild

**Stereotypes:** atpVariation

**Stereotypes:** atpVariation

atp.Splitkey=applicationPartitionToEcuPartition Mapping.shortName, applicationPartitionToEcuPartition

**Tags:**vh.latestBindingTime=systemDesignTime

service mappings in the context of the enclosing System

atp.Splitkey=cryptoServiceMapping.shortName, crypto

counterpart definitions in the ECU Resource Template. atpVariation: The ECU Resource type might be variable.

**Tags:**vh.latestBindingTime=systemDesignTime

4

*Class* **SwcToImplMapping** component SwComponent

*Class* **SystemMapping**

*Package* M2::AUTOSARTemplates::SystemTemplate

ApplicationPartitionTo EcuPartitionMapping

ComManagement Mapping

J1939Controller ApplicationToJ1939Nm NodeMapping

data elements to signals, and mapping constraints).

dataMapping DataMapping \* aggr The data mappings defined.

*Base ARObject*, *[Identifiable](#page-89-1)*, *MultilanguageReferrable*, *[Referrable](#page-96-2) Attribute Type Mult. Kind Note*

component Implementation

application PartitionToEcu Partition Mapping

com Management Mapping

cryptoService Mapping

ecuResource Mapping

j1939Controller ApplicationTo J1939NmNode Mapping

Prototype

4

pncMapping PncMapping \* aggr Mappings between Virtual Function Clusters and Partial

MappingConstraint \* aggr Constraints that limit the mapping freedom for the

**Tags:**

EcuResourceEstimation \* aggr Resource estimations for this set of mappings, zero or

**Tags:**

SignalPathConstraint \* aggr Constraints that limit the mapping freedom for the

**Tags:**

**Tags:**

5

108 of 110 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

Point.shortLabel atp.Status=draft

atp.Status=draft

\* aggr The mappings of SW cluster to ECUs.

atp.Status=draft

mapping of SW components to ECUs.

**Tags:**vh.latestBindingTime=systemDesignTime

**Tags:**vh.latestBindingTime=systemDesignTime

atp.Splitkey=portElementToComResourceMapping.short Name, portElementToComResourceMapping.variation

\* aggr maps a communication resource to CP Software Clusters **Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpVariation

**Stereotypes:** atpVariation

vh.latestBindingTime=postBuild

atpVariation: Used ECUs are variable.

\* aggr Maps a Software Cluster resource to an Application Partition to restrict the usage.

Mapping.variationPoint.shortLabel

**Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=resourceToApplicationPartition Mapping.shortName, resourceToApplicationPartition

vh.latestBindingTime=systemDesignTime

**Tags:**vh.latestBindingTime=systemDesignTime

atp.Splitkey=softwareClusterToResourceMapping.short Name, softwareClusterToResourceMapping.variation

atp.Splitkey=swClusterMapping.shortName, swCluster

mapping of data elements to signals.

\* aggr maps a service resource to CP Software Clusters **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=systemDesignTime

Mapping.variationPoint.shortLabel

**Stereotypes:** atpVariation

**Tags:**vh.latestBindingTime=systemDesignTime

Network Clusters.

Point.shortLabel atp.Status=draft

one per ECU instance.

**Stereotypes:** atpVariation

*Class* **SystemMapping**

PortElementTo Communication ResourceMapping

CpSoftwareCluster ResourceToApplication PartitionMapping

CpSoftwareClusterTo ResourceMapping

CpSoftwareClusterTo EcuInstanceMapping

mapping Constraint

portElementTo ComResource Mapping

resource Estimation

resourceTo Application Partition Mapping

signalPath Constraint

softwareCluster ToResource Mapping

swCluster Mapping

\* aggr Allows to map a given SwComponentPrototype to a

vh.latestBindingTime=postBuild

**Stereotypes:** atpVariation

**Stereotypes:** atpVariation

**Stereotypes:** atpSplitable; atpVariation

formally defined partition at a point in time when the corresponding EcuInstance is not yet known or defined.

atp.Splitkey=swcToApplicationPartitionMapping.short Name, swcToApplicationPartitionMapping.variation

atpVariation: Derived, because SwcToEcuMapping is

atpVariation: SWC shall be mapped to other ECUs.

**Tags:**vh.latestBindingTime=preCompileTime

**Tags:**vh.latestBindingTime=preCompileTime

4

swImplMapping [SwcToImplMapping](#page-105-0) \* aggr The mappings of AtomicSoftwareComponent Instances to

<span id="page-108-2"></span>**Table A.24: SystemMapping**

*Note* A VariableDataPrototype is used to contain values in an ECU application. This means that most likely a

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *AutosarDataPrototype*, *DataPrototype*, *[Identifiable](#page-89-1)*, *Multilanguage*

initValue ValueSpecification 0..1 aggr Specifies initial value(s) of the VariableDataPrototype **Table A.25: VariableDataPrototype**

<span id="page-108-1"></span>**[SWS\_MemMap\_00999]** dThese requirements are not applicable to this specification.c*[\(SRS\\_BSW\\_00404,](#page-19-1) [SRS\\_BSW\\_00405,](#page-19-2) [SRS\\_BSW\\_00344,](#page-16-1) [SRS\\_BSW\\_00159,](#page-14-2) [SRS\\_BSW\\_00167,](#page-14-3) [SRS\\_BSW\\_00171,](#page-15-1) [SRS\\_BSW\\_00170,](#page-14-4) [SRS\\_BSW\\_00419,](#page-19-3) [SRS\\_-](#page-18-1) [BSW\\_00381,](#page-18-1) [SRS\\_BSW\\_00412,](#page-19-4) [SRS\\_BSW\\_00383,](#page-18-2) [SRS\\_BSW\\_00388,](#page-18-3) [SRS\\_-](#page-18-4) [BSW\\_00389,](#page-18-4) [SRS\\_BSW\\_00390,](#page-18-5) [SRS\\_BSW\\_00392,](#page-18-6) [SRS\\_BSW\\_00393,](#page-18-7) [SRS\\_-](#page-18-8) [BSW\\_00394,](#page-18-8) [SRS\\_BSW\\_00395,](#page-18-9) [SRS\\_BSW\\_00396,](#page-18-10) [SRS\\_BSW\\_00397,](#page-18-11) [SRS\\_-](#page-18-12) [BSW\\_00398,](#page-18-12) [SRS\\_BSW\\_00399,](#page-18-13) [SRS\\_BSW\\_00400,](#page-19-5) [SRS\\_BSW\\_00375,](#page-18-14) [SRS\\_-](#page-14-5) [BSW\\_00101,](#page-14-5) [SRS\\_BSW\\_00416,](#page-19-6) [SRS\\_BSW\\_00406,](#page-19-7) [SRS\\_BSW\\_00168,](#page-14-6) [SRS\\_-](#page-19-8) [BSW\\_00407,](#page-19-8) [SRS\\_BSW\\_00423,](#page-19-9) [SRS\\_BSW\\_00424,](#page-19-10) [SRS\\_BSW\\_00425,](#page-20-2) [SRS\\_-](#page-20-3) [BSW\\_00426,](#page-20-3) [SRS\\_BSW\\_00427,](#page-20-4) [SRS\\_BSW\\_00428,](#page-20-5) [SRS\\_BSW\\_00429,](#page-20-6) [SRS\\_-](#page-20-7) [BSW\\_00432,](#page-20-7) [SRS\\_BSW\\_00433,](#page-20-8) [SRS\\_BSW\\_00336,](#page-16-2) [SRS\\_BSW\\_00337,](#page-16-3) [SRS\\_-](#page-17-2) [BSW\\_00369,](#page-17-2) [SRS\\_BSW\\_00339,](#page-16-4) [SRS\\_BSW\\_00422,](#page-19-11) [SRS\\_BSW\\_00417,](#page-19-12) [SRS\\_-](#page-15-2)*

109 of 110 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

might lead to a situation where the memory allocation can be avoided.

VariableDataPrototype allocates "static" memory on the ECU. In some cases optimization strategies

In particular, the value of a VariableDataPrototype is likely to change as the ECU on which it is used

swMapping SwcToEcuMapping \* aggr The mappings of SW components to ECUs.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::DataPrototypes

**Tags:**

Point.shortLabel

Implementations.

variable.

*Class* **SystemMapping**

*Class* **VariableDataPrototype**

executes.

*Referrable*, *[Referrable](#page-96-2)*

*Attribute Type Mult. Kind Note*

<span id="page-108-0"></span>**B Not applicable requirements**

SwcToApplication PartitionMapping

swcTo Application Partition Mapping

*[BSW\\_00323,](#page-15-2) [SRS\\_BSW\\_00004,](#page-14-7) [SRS\\_BSW\\_00409,](#page-19-13) [SRS\\_BSW\\_00385,](#page-18-15) [SRS\\_-](#page-18-16) [BSW\\_00386,](#page-18-16) [SRS\\_BSW\\_00161,](#page-14-8) [SRS\\_BSW\\_00162,](#page-14-9) [SRS\\_BSW\\_00005,](#page-14-10) [SRS\\_-](#page-14-11) [BSW\\_00164,](#page-14-11) [SRS\\_BSW\\_00325,](#page-15-3) [SRS\\_BSW\\_00342,](#page-16-5) [SRS\\_BSW\\_00343,](#page-16-6) [SRS\\_-](#page-14-12) [BSW\\_00160,](#page-14-12) [SRS\\_BSW\\_00007,](#page-14-13) [SRS\\_BSW\\_00300,](#page-15-4) [SRS\\_BSW\\_00413,](#page-19-14) [SRS\\_-](#page-16-7) [BSW\\_00347,](#page-16-7) [SRS\\_BSW\\_00307,](#page-15-5) [SRS\\_BSW\\_00310,](#page-15-6) [SRS\\_BSW\\_00373,](#page-18-17) [SRS\\_-](#page-15-7) [BSW\\_00327,](#page-15-7) [SRS\\_BSW\\_00335,](#page-16-8) [SRS\\_BSW\\_00350,](#page-16-9) [SRS\\_BSW\\_00408,](#page-19-15) [SRS\\_-](#page-19-16) [BSW\\_00410,](#page-19-16) [SRS\\_BSW\\_00411,](#page-19-17) [SRS\\_BSW\\_00346,](#page-16-10) [SRS\\_BSW\\_00158,](#page-14-14) [SRS\\_-](#page-15-8) [BSW\\_00314,](#page-15-8) [SRS\\_BSW\\_00348,](#page-16-11) [SRS\\_BSW\\_00353,](#page-17-3) [SRS\\_BSW\\_00301,](#page-15-9) [SRS\\_-](#page-15-10) [BSW\\_00302,](#page-15-10) [SRS\\_BSW\\_00312,](#page-15-11) [SRS\\_BSW\\_00357,](#page-17-4) [SRS\\_BSW\\_00377,](#page-18-18) [SRS\\_-](#page-18-19) [BSW\\_00378,](#page-18-19) [SRS\\_BSW\\_00308,](#page-15-12) [SRS\\_BSW\\_00309,](#page-15-13) [SRS\\_BSW\\_00371,](#page-17-5) [SRS\\_-](#page-17-6) [BSW\\_00358,](#page-17-6) [SRS\\_BSW\\_00414,](#page-19-18) [SRS\\_BSW\\_00359,](#page-17-7) [SRS\\_BSW\\_00360,](#page-17-8) [SRS\\_-](#page-16-12) [BSW\\_00330,](#page-16-12) [SRS\\_BSW\\_00331,](#page-16-13) [SRS\\_BSW\\_00009,](#page-14-15) [SRS\\_BSW\\_00401,](#page-19-19) [SRS\\_-](#page-15-14) [BSW\\_00172,](#page-15-14) [SRS\\_BSW\\_00010,](#page-14-16) [SRS\\_BSW\\_00333,](#page-16-14) [SRS\\_BSW\\_00341,](#page-16-15) [SRS\\_-](#page-16-16) [BSW\\_00334,](#page-16-16) [SRS\\_BSW\\_00305,](#page-15-15) [SRS\\_BSW\\_00380,](#page-18-20) [SRS\\_BSW\\_00438,](#page-20-9) [SRS\\_-](#page-20-10) [BSW\\_00439,](#page-20-10) [SRS\\_BSW\\_00440,](#page-20-11) [SRS\\_BSW\\_00447,](#page-20-12) [SRS\\_BSW\\_00448,](#page-20-13) [SRS\\_-](#page-20-14) [BSW\\_00449,](#page-20-14) [SRS\\_BSW\\_00450,](#page-20-15) [SRS\\_BSW\\_00451,](#page-20-16) [SRS\\_BSW\\_00452,](#page-20-17) [SRS\\_-](#page-20-18) [BSW\\_00453,](#page-20-18) [SRS\\_BSW\\_00454,](#page-20-19) [SRS\\_BSW\\_00456,](#page-20-20) [SRS\\_BSW\\_00457,](#page-20-21) [SRS\\_-](#page-20-22) [BSW\\_00458,](#page-20-22) [SRS\\_BSW\\_00459,](#page-21-3) [SRS\\_BSW\\_00460,](#page-21-4) [SRS\\_BSW\\_00461,](#page-21-5) [SRS\\_-](#page-21-6) [BSW\\_00462,](#page-21-6) [SRS\\_BSW\\_00003,](#page-14-17) [SRS\\_BSW\\_00304,](#page-15-16) [SRS\\_BSW\\_00318,](#page-15-17) [SRS\\_-](#page-15-18) [BSW\\_00321,](#page-15-18) [SRS\\_BSW\\_00374,](#page-18-21) [SRS\\_BSW\\_00379,](#page-18-22) [SRS\\_BSW\\_00402,](#page-19-20) [SRS\\_-](#page-21-7) [BSW\\_00463,](#page-21-7) [SRS\\_BSW\\_00466,](#page-21-8) [SRS\\_BSW\\_00467,](#page-21-9) [SRS\\_BSW\\_00469,](#page-21-10) [SRS\\_-](#page-21-11) [BSW\\_00470,](#page-21-11) [SRS\\_BSW\\_00471,](#page-21-12) [SRS\\_BSW\\_00472,](#page-21-13) [SRS\\_BSW\\_00473,](#page-21-14) [SRS\\_-](#page-21-15) [BSW\\_00478,](#page-21-15) [SRS\\_BSW\\_00479,](#page-21-16) [SRS\\_BSW\\_00480,](#page-21-17) [SRS\\_BSW\\_00481,](#page-21-18) [SRS\\_-](#page-21-19)*

110 of 110 Document ID 128: AUTOSAR\_SWS\_MemoryMapping

*[BSW\\_00482\)](#page-21-19)*