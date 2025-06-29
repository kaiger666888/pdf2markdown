**Document Title** Specification of Memory Mapping

**Document Change History**

• Amend explanatory text

• Support dedicated allocation of

• Remove obsolete specification

• Clean up requirement tracing

• Support partitioning of BSW for

• Remove obsolete memory sections

• Clarifications about the handling of

• Clarify usage of <X> in recovery and

• Clarify usage of default section

Document ID 128: AUTOSAR\_SWS\_MemoryMapping

• Support core scope specific memory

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

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

— AUTOSAR CONFIDENTIAL —

**Document Identification No** 128

**Document Status** Final

**Part of Standard Release** 4.3.1

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2014-03-31 4.1.3

2013-10-31 4.1.2

1 of 107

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

Document ID 128: AUTOSAR\_SWS\_MemoryMapping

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

— AUTOSAR CONFIDENTIAL —

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2009-12-18 4.0.1 AUTOSAR

2 of 107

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

— AUTOSAR CONFIDENTIAL —

extended

• Legal disclaimer revised

• In MEMMAP004 and

• Document meta information

• Small layout adaptations made

Document ID 128: AUTOSAR\_SWS\_MemoryMapping

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2006-11-28 2.1 AUTOSAR

2006-05-16 2.0 AUTOSAR

3 of 107

Administration

Administration

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 128: AUTOSAR\_SWS\_MemoryMapping

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

4 of 107

writing from the publisher.

[1 Introduction and functional overview](#page-6-0) 7

[2 Acronyms and Abbreviations](#page-7-0) 8

[3 Related documentation](#page-8-0) 9

[4 Constraints and assumptions](#page-10-0) 11

[5 Dependencies to other modules](#page-11-0) 12

[6 Requirements traceability](#page-13-0) 14

[7 Functional specification](#page-21-0) 22

[8 API specification](#page-53-0) 54

[9 Sequence diagrams](#page-54-0) 55

[10 Configuration specification](#page-55-0) 56

— AUTOSAR CONFIDENTIAL —

Document ID 128: AUTOSAR\_SWS\_MemoryMapping

[10.1 How to read this chapter](#page-55-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 56 [10.2 Containers and configuration parameters](#page-55-2) . . . . . . . . . . . . . . . . . 56 [10.2.1 MemMap](#page-55-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 56 [10.2.2 MemMapAddressingModeSet](#page-56-0) . . . . . . . . . . . . . . . . . 57 [10.2.3 MemMapAddressingMode](#page-62-0) . . . . . . . . . . . . . . . . . . . 63 [10.2.4 MemMapAllocation](#page-63-0) . . . . . . . . . . . . . . . . . . . . . . . 64

[7.1 General issues](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.2 Mapping of variables and code](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . 23 [7.2.1 Requirements on implementations using memory mapping](#page-22-1)

[header files for BSW Modules and Software Components](#page-22-1) . . 23

[7.2.1.1 Data Sections](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . 27 [7.2.1.2 Code Sections](#page-30-0) . . . . . . . . . . . . . . . . . . . . . 31 [7.2.2 Requirements on memory mapping header files](#page-36-0) . . . . . . . 37 [7.3 Examples](#page-40-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 41 [7.3.1 Code Section](#page-40-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 41 [7.3.2 Fast Variable Section](#page-43-0) . . . . . . . . . . . . . . . . . . . . . . 44 [7.3.3 Code Section in ICC2 cluster](#page-49-0) . . . . . . . . . . . . . . . . . . 50 [7.3.4 Callout sections](#page-50-0) . . . . . . . . . . . . . . . . . . . . . . . . . 51

[4.1 Limitations](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [4.2 Applicability to car domains](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . 11

[5.1 File structure](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [5.1.1 Code file structure](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . 12 [5.1.2 Header file structure](#page-11-3) . . . . . . . . . . . . . . . . . . . . . . . 12

[3.1 Input documents](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [3.2 Related standards and norms](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . 10 [3.3 Related specification](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10

**Table of Contents**

5 of 107

[10.2.5 MemMapGenericMapping](#page-65-0) . . . . . . . . . . . . . . . . . . . . 66 [10.2.6 MemMapSectionSpecificMapping](#page-67-0) . . . . . . . . . . . . . . . 68 [10.2.7 MemMapGenericCompilerMemClass](#page-68-0) . . . . . . . . . . . . . 69 [10.3 Published Information](#page-69-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 70

[11 Analysis](#page-70-0) 71

[A Referenced Meta Classes](#page-74-0) 75

[B Not applicable requirements](#page-105-0) 106

— AUTOSAR CONFIDENTIAL —

Document ID 128: AUTOSAR\_SWS\_MemoryMapping

6 of 107

[11.1 Memory allocation of variables](#page-70-1) . . . . . . . . . . . . . . . . . . . . . . 71 [11.2 Memory allocation of constant variables](#page-71-0) . . . . . . . . . . . . . . . . . 72 [11.3 Memory allocation of code](#page-73-0) . . . . . . . . . . . . . . . . . . . . . . . . . 74

<span id="page-6-0"></span>**1 Introduction and functional overview**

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

7 of 107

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

— AUTOSAR CONFIDENTIAL —

Document ID 128: AUTOSAR\_SWS\_MemoryMapping

the mapping of code and data to different memory sections.

ory, buffers for data exchange are mapped into unprotected memory.

needed if the BSW Module shall support a split over several Partitions.

<span id="page-7-0"></span>**2 Acronyms and Abbreviations**

ISR Interrupt Service Routine

**Abbreviation / Acronym: Description:** BSW Basic Software

8 of 107

NVRAM Non-Volatile RAM

The glossary below includes acronyms and abbreviations relevant to the Memory Map-

**Table 2.1: Abbreviations and Acronyms**

— AUTOSAR CONFIDENTIAL —

Document ID 128: AUTOSAR\_SWS\_MemoryMapping

ping specification that are not included in the [\[1,](#page-8-2) AUTOSAR glossary].

<span id="page-8-0"></span>**3 Related documentation**

<span id="page-8-1"></span>**3.1 Input documents**

AUTOSAR\_TR\_Glossary

AUTOSAR\_SWS\_BSWGeneral

AUTOSAR\_SRS\_BSWGeneral

<span id="page-8-5"></span>[4] Software Component Template

AUTOSAR\_TR\_Methodology

<span id="page-8-8"></span>[7] Specification of RTE Software AUTOSAR\_SWS\_RTE

[9] ARM ADS compiler manual

<span id="page-8-12"></span>[11] TASKING for ST10 V8.5

<span id="page-8-13"></span>[12] TASKING for ST10 V8.5

V5.16

9 of 107

<span id="page-8-11"></span>[10] GreenHills MULTI for V850 V4.0.5

<span id="page-8-3"></span>[2] General Specification of Basic Software Modules

<span id="page-8-4"></span>[3] General Requirements on Basic Software Modules

AUTOSAR\_TPS\_SoftwareComponentTemplate

AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

<span id="page-8-10"></span><span id="page-8-9"></span>[8] Cosmic C Cross Compiler User's Guide for Motorola MC68HC12, V4.5

C166/ST10 v8.5 C Cross-Assembler, Linker/Locator, Utilities User's Manual,

— AUTOSAR CONFIDENTIAL —

Document ID 128: AUTOSAR\_SWS\_MemoryMapping

Building Applications for Embedded V800, V4.0, 30.1.2004

C166/ST10 v8.5 C Cross-Compiler User's Manual, V5.16

<span id="page-8-6"></span>[5] Basic Software Module Description Template

**Bibliography**

<span id="page-8-7"></span>[6] Methodology

<span id="page-8-2"></span>[1] Glossary

<span id="page-9-0"></span>**3.2 Related standards and norms**

General], which is also valid for SWS Memory Mapping.

AUTOSAR provides a General Specification on Basic Software modules [\[2,](#page-8-3) SWS BSW

— AUTOSAR CONFIDENTIAL —

Document ID 128: AUTOSAR\_SWS\_MemoryMapping

<span id="page-9-1"></span>**3.3 Related specification**

Not applicable.

10 of 107

<span id="page-10-0"></span>**4 Constraints and assumptions**

via compiler / linker parameters has to be used.

<span id="page-10-2"></span>**4.2 Applicability to car domains**

passed via compiler / linker parameters has to be used.

During specification of abstraction and validation of concept the compilers listed in chapter [3.1](#page-8-1) have been considered. If any other compiler requires keywords that cannot be mapped to the mechanisms described in this specification this compiler will not be supported by AUTOSAR. In this case, the compiler vendor has to adapt its compiler.

A dedicated pack-control of structures is not supported. Hence global set-up passed

A dedicated alignment control of code, variables and constants is not supported. Hence affected objects shall be assigned to different sections or a global setting

— AUTOSAR CONFIDENTIAL —

Document ID 128: AUTOSAR\_SWS\_MemoryMapping

<span id="page-10-1"></span>**4.1 Limitations**

No restrictions.

11 of 107

<span id="page-11-0"></span>**5 Dependencies to other modules**

<span id="page-11-1"></span>**5.1 File structure**

Not applicable.

ter.

For instance:

<span id="page-11-5"></span>MemMap.h

12 of 107

<span id="page-11-2"></span>**5.1.1 Code file structure**

<span id="page-11-3"></span>**5.1.2 Header file structure**

[\[SWS\\_MemMap\\_00001\]](#page-21-2). c*[\(SRS\\_BSW\\_00384,](#page-17-0) [SRS\\_BSW\\_00351\)](#page-16-0)*

<span id="page-11-6"></span>**[SWS\_MemMap\_00020]** d The SWS Memory Mapping is applicable for each AUTOSAR basic software module and software component. Therefore the implementation of memory mapping files shall fulfill the implementation and configuration specific needs of each software module in a specific build scenario. See also [\[SWS\\_MemMap\\_00038\]](#page-22-2), [\[SWS\\_MemMap\\_00003\]](#page-34-0), [\[SWS\\_MemMap\\_00018\]](#page-35-0) and

<span id="page-11-4"></span>**[SWS\_MemMap\_00028]** d The Memory Mapping shall provide a BSW memory mapping header file if any of the BSW Module Descriptions is describing a [De](#page-80-0)[pendencyOnArtifact](#page-80-0) as [requiredArtifact](#page-86-0).[DependencyOnArtifact](#page-80-0).[cate](#page-84-0)[gory](#page-84-0) = MEMMAP In this case the file name of the BSW memory mapping header file name is defined by the attribute value [requiredArtifact](#page-86-0).[DependencyOnAr](#page-80-0)[tifact](#page-80-0).[artifactDescriptor](#page-80-1).[shortLabel](#page-83-0) in the BSW Module Description. c

*[\(SRS\\_BSW\\_00465,](#page-20-0) [SRS\\_BSW\\_00415,](#page-18-0) [SRS\\_BSW\\_00351,](#page-16-0) [SRS\\_BSW\\_00464\)](#page-20-1)*

Please note that [\[SWS\\_MemMap\\_00028\]](#page-11-4) does support that either several BSW Module Descriptions contributing to the same file (e.g MemMap.h for legacy code) or that the same BSW Module Description specifies a set of memory mapping header files with differnt names for example in case of a BSW Module Description of an ICC2 clus-

**<REQUIRED-ARTIFACTS>**

**</REQUIRED-ARTIFACTS>**

Results in the generation of the requested Memory Allocation Key Words in the file

— AUTOSAR CONFIDENTIAL —

**<DEPENDENCY-ON-ARTIFACT>**

**<ARTIFACT-DESCRIPTOR>**

**</ARTIFACT-DESCRIPTOR> </DEPENDENCY-ON-ARTIFACT>**

**<SHORT-NAME>**MemMap**</SHORT-NAME> <CATEGORY>**MEMMAP**</CATEGORY>**

**<CATEGORY>**SWHDR**</CATEGORY>**

**<SHORT-LABEL>**MemMap.h**</SHORT-LABEL>**

BSW module

**[SWS\_MemMap\_00032]** d For each basic software module description which is part of the input configuration a basic software module specific memory mapping header file {Mip}\_MemMap.h shall be provided by the Memory Mapping if the BSW Module Descriptions is NOT describing a [DependencyOnArtifact](#page-80-0) as [requiredArti](#page-86-0)[fact](#page-86-0).[DependencyOnArtifact](#page-80-0).[category](#page-84-0) = MEMMAP. Hereby {Mip} is composed

• <Msn> is the [shortName](#page-91-0) (case sensitive) of the [BswModuleDescription](#page-77-0)

The sub part in squared brackets [\_<vi>\_<ai>] is omitted if no vendorApiInfix is defined for the Basic Software Module which indicates that it does not use multiple instantiation. c*[\(SRS\\_BSW\\_00465,](#page-20-0) [SRS\\_BSW\\_00415,](#page-18-0) [SRS\\_BSW\\_00351,](#page-16-0)*

«includes»

**Figure 5.1: Basic Software Module specific memory mapping header file**

The approach of basic software module specific memory mapping header files implements the pattern of a user specific file split as specified in [\[SRS\\_BSW\\_00415\]](#page-18-0). The concrete name pattern defined in [\[SWS\\_MemMap\\_00032\]](#page-11-5) is deviating from the naming scheme of [\[SRS\\_BSW\\_00415\]](#page-18-0) since the module and user relationship is interpreted

**[SWS\_MemMap\_00029]** d For each software component type which is part of the input configuration a software component type specific memory mapping header file {componentTypeName}\_MemMap.h shall be provided by the Memory Mapping. c

«header» SWC

**Figure 5.2: Software Component type specific memory mapping header file**

— AUTOSAR CONFIDENTIAL —

«includes»

Document ID 128: AUTOSAR\_SWS\_MemoryMapping

*[\(SRS\\_BSW\\_00465,](#page-20-0) [SRS\\_BSW\\_00415,](#page-18-0) [SRS\\_BSW\\_00351,](#page-16-0) [SRS\\_BSW\\_00464\)](#page-20-1)*

according <Msn>[\_<vi>\_<ai>] for basic software modules where

• <vi> is the [vendorId](#page-86-1) of the BSW module

*[SRS\\_BSW\\_00464\)](#page-20-1)*

Please note:

13 of 107

«header» {Mip}\_MemMap.h

<span id="page-12-0"></span>from the opposite way around.

{componentTypeName}\_MemMap.h

• <ai> is the [vendorApiInfix](#page-76-0) of the BSW module

[\[SWS\\_MemMap\\_00999\]](#page-105-1)

[\[SWS\\_MemMap\\_00999\]](#page-105-1)

[\[SWS\\_MemMap\\_00999\]](#page-105-1)

[\[SWS\\_MemMap\\_00003\]](#page-34-0) [\[SWS\\_MemMap\\_00005\]](#page-36-1) [\[SWS\\_MemMap\\_00006\]](#page-38-0) [\[SWS\\_MemMap\\_00010\]](#page-21-3) [\[SWS\\_MemMap\\_00036\]](#page-21-4)

[\[SWS\\_MemMap\\_00999\]](#page-105-1)

[\[SWS\\_MemMap\\_00999\]](#page-105-1)

[\[SWS\\_MemMap\\_00999\]](#page-105-1)

[\[SWS\\_MemMap\\_00999\]](#page-105-1)

[\[SWS\\_MemMap\\_00999\]](#page-105-1)

[\[SWS\\_MemMap\\_00999\]](#page-105-1)

[\[SWS\\_MemMap\\_00999\]](#page-105-1)

[\[SWS\\_MemMap\\_00999\]](#page-105-1)

[\[SWS\\_MemMap\\_00999\]](#page-105-1)

[\[SWS\\_MemMap\\_00999\]](#page-105-1)

[\[SWS\\_MemMap\\_00999\]](#page-105-1)

[\[SWS\\_MemMap\\_00999\]](#page-105-1)

Document ID 128: AUTOSAR\_SWS\_MemoryMapping

<span id="page-13-0"></span>**6 Requirements traceability**

The following tables references the requirements specified in [\[3\]](#page-8-4) and links to the fulfillment of these. Please note that if column 'Satisfied by' is empty for a specific require-

ment this means that this requirement is not fulfilled by this document.

<span id="page-13-16"></span>**[SRS\_BSW\_00003]** All software modules shall provide version and identification information

imported include files

<span id="page-13-9"></span>**[SRS\_BSW\_00005]** Modules of the µC Abstraction Layer (MCAL)

<span id="page-13-1"></span>**[SRS\_BSW\_00006]** The source code of software modules above

<span id="page-13-12"></span>**[SRS\_BSW\_00007]** All Basic SW Modules written in C language

<span id="page-13-14"></span>**[SRS\_BSW\_00009]** All Basic SW Modules shall be documented

<span id="page-13-15"></span>**[SRS\_BSW\_00010]** The memory consumption of all Basic SW

<span id="page-13-4"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall be able to

initialization function

<span id="page-13-13"></span>**[SRS\_BSW\_00158]** All modules of the AUTOSAR Basic Software

<span id="page-13-2"></span>**[SRS\_BSW\_00159]** All modules of the AUTOSAR Basic Software

<span id="page-13-7"></span>**[SRS\_BSW\_00161]** The AUTOSAR Basic Software shall provide a

<span id="page-13-8"></span>**[SRS\_BSW\_00162]** The AUTOSAR Basic Software shall provide a

<span id="page-13-3"></span>**[SRS\_BSW\_00167]** All AUTOSAR Basic Software Modules shall

<span id="page-13-5"></span>**[SRS\_BSW\_00168]** SW components shall be tested by a function

14 of 107

hardware abstraction layer

enable plausibility checks

implementation

<span id="page-13-11"></span>**[SRS\_BSW\_00160]** Configuration files of AUTOSAR Basic SW

software layers

<span id="page-13-10"></span>**[SRS\_BSW\_00164]** The Implementation of interrupt service

<span id="page-13-6"></span>**[SRS\_BSW\_00004]** All Basic SW Modules shall perform a

**Requirement Description Satisfied by**

pre-processor check of the versions of all

may not have hard coded horizontal interfaces

the µC Abstraction Layer (MCAL) shall not be

shall conform to the MISRA C 2012 Standard.

Modules shall be documented for a defined configuration for all supported platforms.

initialize variables and hardware in a separate

shall strictly separate configuration from

shall support a tool based configuration

microcontroller abstraction layer which provides a standardized interface to higher

routines shall be done by the Operating System, complex drivers or modules

provide configuration rules and constraints to

defined in a common API in the Basis-SW

— AUTOSAR CONFIDENTIAL —

module shall be readable for human beings

processor and compiler dependent.

according to a common standard.

[\[SWS\\_MemMap\\_00999\]](#page-105-1)

[\[SWS\\_MemMap\\_00999\]](#page-105-1)

[\[SWS\\_MemMap\\_00999\]](#page-105-1)

[\[SWS\\_MemMap\\_00999\]](#page-105-1)

[\[SWS\\_MemMap\\_00999\]](#page-105-1)

[\[SWS\\_MemMap\\_00999\]](#page-105-1)

[\[SWS\\_MemMap\\_00999\]](#page-105-1)

[\[SWS\\_MemMap\\_00003\]](#page-34-0) [\[SWS\\_MemMap\\_00005\]](#page-36-1) [\[SWS\\_MemMap\\_00006\]](#page-38-0) [\[SWS\\_MemMap\\_00010\]](#page-21-3) [\[SWS\\_MemMap\\_00015\]](#page-37-0) [\[SWS\\_MemMap\\_00016\]](#page-37-1) [\[SWS\\_MemMap\\_00018\]](#page-35-0) [\[SWS\\_MemMap\\_00023\]](#page-35-1) [\[SWS\\_MemMap\\_00036\]](#page-21-4)

[\[SWS\\_MemMap\\_00999\]](#page-105-1)

[\[SWS\\_MemMap\\_00999\]](#page-105-1)

[\[SWS\\_MemMap\\_00999\]](#page-105-1)

[\[SWS\\_MemMap\\_00999\]](#page-105-1)

[\[SWS\\_MemMap\\_00999\]](#page-105-1)

[\[SWS\\_MemMap\\_00999\]](#page-105-1)

Document ID 128: AUTOSAR\_SWS\_MemoryMapping

**Requirement Description Satisfied by**

information about their dependency from faults, signal qualities, driver demands

component that is not required in the ECU shall be configurable at pre-compile-time

Basic Software Modules shall be compatible

with the strategy used in the system

be identified by an unambiguous name

only import the necessary information

only export information needed by other

compiler and platform independent

use the following data types instead of native

<span id="page-14-14"></span>**[SRS\_BSW\_00305]** Data types naming convention [\[SWS\\_MemMap\\_00999\]](#page-105-1)

<span id="page-14-5"></span>**[SRS\_BSW\_00307]** Global variables naming convention [\[SWS\\_MemMap\\_00999\]](#page-105-1)

define global data in their header files, but in

<span id="page-14-10"></span><span id="page-14-6"></span>**[SRS\_BSW\_00310]** API naming convention [\[SWS\\_MemMap\\_00999\]](#page-105-1) **[SRS\_BSW\_00312]** Shared code shall be reentrant [\[SWS\\_MemMap\\_00999\]](#page-105-1)

interrupt frame definition from the service

shall provide version numbers in the header

Software Modules shall be enumerated

check passed API parameters for validity

— AUTOSAR CONFIDENTIAL —

indicate all global data with read-only purposes by explicitly assigning the const

<span id="page-14-2"></span>**[SRS\_BSW\_00170]** The AUTOSAR SW Components shall provide

<span id="page-14-13"></span>**[SRS\_BSW\_00172]** The scheduling strategy that is built inside the

<span id="page-14-4"></span>**[SRS\_BSW\_00300]** All AUTOSAR Basic Software Modules shall

<span id="page-14-8"></span>**[SRS\_BSW\_00301]** All AUTOSAR Basic Software Modules shall

<span id="page-14-9"></span>**[SRS\_BSW\_00302]** All AUTOSAR Basic Software Modules shall

<span id="page-14-15"></span>**[SRS\_BSW\_00304]** All AUTOSAR Basic Software Modules shall

<span id="page-14-0"></span>**[SRS\_BSW\_00306]** AUTOSAR Basic Software Modules shall be

<span id="page-14-11"></span>**[SRS\_BSW\_00308]** AUTOSAR Basic Software Modules shall not

<span id="page-14-12"></span>**[SRS\_BSW\_00309]** All AUTOSAR Basic Software Modules shall

<span id="page-14-7"></span>**[SRS\_BSW\_00314]** All internal driver modules shall separate the

<span id="page-14-16"></span>**[SRS\_BSW\_00318]** Each AUTOSAR Basic Software Module file

<span id="page-14-17"></span>**[SRS\_BSW\_00321]** The version numbers of AUTOSAR Basic

<span id="page-14-3"></span>**[SRS\_BSW\_00323]** All AUTOSAR Basic Software Modules shall

according specific rules

the C file

keyword

routine

file

15 of 107

C data types

modules

<span id="page-14-1"></span>**[SRS\_BSW\_00171]** Optional functionality of a Basic-SW

[\[SWS\\_MemMap\\_00999\]](#page-105-1)

[\[SWS\\_MemMap\\_00001\]](#page-21-2) [\[SWS\\_MemMap\\_00005\]](#page-36-1)

[\[SWS\\_MemMap\\_00999\]](#page-105-1)

[\[SWS\\_MemMap\\_00999\]](#page-105-1)

[\[SWS\\_MemMap\\_00999\]](#page-105-1)

[\[SWS\\_MemMap\\_00999\]](#page-105-1)

[\[SWS\\_MemMap\\_00999\]](#page-105-1)

[\[SWS\\_MemMap\\_00999\]](#page-105-1)

[\[SWS\\_MemMap\\_00999\]](#page-105-1)

[\[SWS\\_MemMap\\_00999\]](#page-105-1)

[\[SWS\\_MemMap\\_00999\]](#page-105-1)

[\[SWS\\_MemMap\\_00999\]](#page-105-1)

[\[SWS\\_MemMap\\_00999\]](#page-105-1)

[\[SWS\\_MemMap\\_00999\]](#page-105-1)

Document ID 128: AUTOSAR\_SWS\_MemoryMapping

**Requirement Description Satisfied by**

avoid the duplication of code

functions that are running in interrupt context

<span id="page-15-9"></span>**[SRS\_BSW\_00327]** Error values naming convention [\[SWS\\_MemMap\\_00999\]](#page-105-1)

functions where source code is used and

separate error and status information

XML file that contains the meta data

if it is called from interrupt context or not

<span id="page-15-10"></span><span id="page-15-3"></span><span id="page-15-2"></span>**[SRS\_BSW\_00335]** Status values naming convention [\[SWS\\_MemMap\\_00999\]](#page-105-1) **[SRS\_BSW\_00336]** Basic SW module shall be able to shutdown [\[SWS\\_MemMap\\_00999\]](#page-105-1) **[SRS\_BSW\_00337]** Classification of development errors [\[SWS\\_MemMap\\_00999\]](#page-105-1) **[SRS\_BSW\_00339]** Reporting of production relevant error status [\[SWS\\_MemMap\\_00999\]](#page-105-1)

> ECU out of modules provided as source code and modules provided as object code, even

configuration of Basic SW modules shall be

provide at least a basic set of module files

shall be placed and organized in a standard

allow the enabling/disabling of detection and

— AUTOSAR CONFIDENTIAL —

preferably in physical time unit

BSW drivers shall be in place

reporting of development errors.

<span id="page-15-5"></span>**[SRS\_BSW\_00325]** The runtime of interrupt service routines and

shall be kept short

<span id="page-15-0"></span>**[SRS\_BSW\_00328]** All AUTOSAR Basic Software Modules shall

<span id="page-15-14"></span>**[SRS\_BSW\_00330]** It shall be allowed to use macros instead of

runtime is critical

<span id="page-15-16"></span>**[SRS\_BSW\_00333]** For each callback function it shall be specified

<span id="page-15-18"></span>**[SRS\_BSW\_00334]** All Basic Software Modules shall provide an

<span id="page-15-17"></span><span id="page-15-4"></span>**[SRS\_BSW\_00341]** Module documentation shall contains all

mixed

<span id="page-15-7"></span>**[SRS\_BSW\_00343]** The unit of time for specification and

<span id="page-15-1"></span>**[SRS\_BSW\_00344]** BSW Modules shall support link-time configuration

<span id="page-15-12"></span>**[SRS\_BSW\_00346]** All AUTOSAR Basic Software Modules shall

<span id="page-15-8"></span>**[SRS\_BSW\_00347]** A Naming seperation of different instances of

<span id="page-15-13"></span>**[SRS\_BSW\_00348]** All AUTOSAR standard types and constants

type header file

16 of 107

<span id="page-15-11"></span>**[SRS\_BSW\_00350]** All AUTOSAR Basic Software Modules shall

<span id="page-15-6"></span>**[SRS\_BSW\_00342]** It shall be possible to create an AUTOSAR

needed informations

<span id="page-15-15"></span>**[SRS\_BSW\_00331]** All Basic Software Modules shall strictly

> [\[SWS\\_MemMap\\_00002\]](#page-21-5) [\[SWS\\_MemMap\\_00003\]](#page-34-0) [\[SWS\\_MemMap\\_00005\]](#page-36-1) [\[SWS\\_MemMap\\_00006\]](#page-38-0) [\[SWS\\_MemMap\\_00007\]](#page-38-1) [\[SWS\\_MemMap\\_00010\]](#page-21-3) [\[SWS\\_MemMap\\_00011\]](#page-39-0) [\[SWS\\_MemMap\\_00013\]](#page-39-1) [\[SWS\\_MemMap\\_00015\]](#page-37-0) [\[SWS\\_MemMap\\_00016\]](#page-37-1) [\[SWS\\_MemMap\\_00018\]](#page-35-0) [\[SWS\\_MemMap\\_00020\]](#page-11-6) [\[SWS\\_MemMap\\_00022\]](#page-24-0) [\[SWS\\_MemMap\\_00023\]](#page-35-1) [\[SWS\\_MemMap\\_00026\]](#page-36-2) [\[SWS\\_MemMap\\_00027\]](#page-37-2) [\[SWS\\_MemMap\\_00028\]](#page-11-4) [\[SWS\\_MemMap\\_00029\]](#page-12-0) [\[SWS\\_MemMap\\_00032\]](#page-11-5) [\[SWS\\_MemMap\\_00033\]](#page-36-3) [\[SWS\\_MemMap\\_00034\]](#page-36-4) [\[SWS\\_MemMap\\_00035\]](#page-36-5) [\[SWS\\_MemMap\\_00036\]](#page-21-4) [\[SWS\\_MemMap\\_00037\]](#page-24-1) [\[SWS\\_MemMap\\_00038\]](#page-22-2) [\[SWS\\_MemMap\\_00039\]](#page-25-0)

> [\[SWS\\_MemMap\\_00999\]](#page-105-1)

[\[SWS\\_MemMap\\_00999\]](#page-105-1)

[\[SWS\\_MemMap\\_00999\]](#page-105-1)

[\[SWS\\_MemMap\\_00999\]](#page-105-1)

[\[SWS\\_MemMap\\_00999\]](#page-105-1)

[\[SWS\\_MemMap\\_00002\]](#page-21-5)

[\[SWS\\_MemMap\\_00999\]](#page-105-1)

[\[SWS\\_MemMap\\_00999\]](#page-105-1)

[\[SWS\\_MemMap\\_00999\]](#page-105-1)

Document ID 128: AUTOSAR\_SWS\_MemoryMapping

**Requirement Description Satisfied by**

<span id="page-16-0"></span>**[SRS\_BSW\_00351]** Encapsulation of compiler specific methods to map objects

<span id="page-16-4"></span>**[SRS\_BSW\_00353]** All integer type definitions of target and

be void

<span id="page-16-8"></span>**[SRS\_BSW\_00359]** All AUTOSAR Basic Software Modules

<span id="page-16-5"></span>**[SRS\_BSW\_00357]** For success/failure of an API call a standard

<span id="page-16-7"></span>**[SRS\_BSW\_00358]** The return type of init() functions implemented

<span id="page-16-9"></span>**[SRS\_BSW\_00360]** AUTOSAR Basic Software Modules callback

<span id="page-16-1"></span>**[SRS\_BSW\_00361]** All mappings of not standardized keywords of

keyword header

<span id="page-16-2"></span>**[SRS\_BSW\_00369]** All AUTOSAR Basic Software Modules shall

Software Modules

via the API

<span id="page-16-6"></span>**[SRS\_BSW\_00371]** The passing of function pointers as API

<span id="page-16-3"></span>**[SRS\_BSW\_00373]** The main processing function of each

17 of 107

compiler specific scope shall be placed and

by AUTOSAR Basic Software Modules shall

callback functions shall avoid return types

functions are allowed to have parameters

compiler specific scope shall be placed and organized in a compiler specific type and

not return specific development error codes

parameter is forbidden for all AUTOSAR Basic

AUTOSAR Basic Software Module shall be named according the defined convention

— AUTOSAR CONFIDENTIAL —

organized in a single type header

return type shall be defined

other than void if possible

[\[SWS\\_MemMap\\_00999\]](#page-105-1)

[\[SWS\\_MemMap\\_00999\]](#page-105-1)

[\[SWS\\_MemMap\\_00999\]](#page-105-1)

[\[SWS\\_MemMap\\_00999\]](#page-105-1)

[\[SWS\\_MemMap\\_00999\]](#page-105-1)

[\[SWS\\_MemMap\\_00999\]](#page-105-1)

[\[SWS\\_MemMap\\_00999\]](#page-105-1)

[\[SWS\\_MemMap\\_00020\]](#page-11-6)

[\[SWS\\_MemMap\\_00999\]](#page-105-1)

[\[SWS\\_MemMap\\_00999\]](#page-105-1)

[\[SWS\\_MemMap\\_00999\]](#page-105-1)

[\[SWS\\_MemMap\\_00999\]](#page-105-1)

[\[SWS\\_MemMap\\_00999\]](#page-105-1)

[\[SWS\\_MemMap\\_00999\]](#page-105-1)

[\[SWS\\_MemMap\\_00999\]](#page-105-1)

[\[SWS\\_MemMap\\_00999\]](#page-105-1)

[\[SWS\\_MemMap\\_00999\]](#page-105-1)

Document ID 128: AUTOSAR\_SWS\_MemoryMapping

**Requirement Description Satisfied by**

readable module vendor identification

<span id="page-17-18"></span>**[SRS\_BSW\_00378]** AUTOSAR shall provide a boolean type [\[SWS\\_MemMap\\_00999\]](#page-105-1)

identifier in the header file and in the module

memory shall be placed into separate c-files

placed into a separate configuration header

shall specify which other configuration files from other modules they use at least in the

shall specify at least in the description which

<span id="page-17-15"></span>**[SRS\_BSW\_00385]** List possible error notifications [\[SWS\\_MemMap\\_00999\]](#page-105-1)

configuration parameters that are defined for

<span id="page-17-4"></span>**[SRS\_BSW\_00389]** Containers shall have names [\[SWS\\_MemMap\\_00999\]](#page-105-1)

<span id="page-17-7"></span><span id="page-17-6"></span>**[SRS\_BSW\_00392]** Parameters shall have a type [\[SWS\\_MemMap\\_00999\]](#page-105-1) **[SRS\_BSW\_00393]** Parameters shall have a range [\[SWS\\_MemMap\\_00999\]](#page-105-1)

shall specify the scope of the configuration

shall list all configuration parameter

for each parameter/container

shall specify the supported configuration classes for changing values and multiplicities

time are fixed before compilation starts

object code basis in the stage after compiling

segment and shall be loaded after the code

— AUTOSAR CONFIDENTIAL —

<span id="page-17-20"></span>**[SRS\_BSW\_00374]** All Basic Software Modules shall provide a

reasons

<span id="page-17-14"></span>**[SRS\_BSW\_00375]** Basic Software Modules shall report wake-up

<span id="page-17-17"></span>**[SRS\_BSW\_00377]** A Basic Software Module can return a module specific types

<span id="page-17-21"></span>**[SRS\_BSW\_00379]** All software modules shall provide a module

<span id="page-17-19"></span>**[SRS\_BSW\_00380]** Configuration parameters being stored in

<span id="page-17-1"></span>**[SRS\_BSW\_00381]** The pre-compile time parameters shall be

<span id="page-17-2"></span>**[SRS\_BSW\_00383]** The Basic Software Module specifications

<span id="page-17-0"></span>**[SRS\_BSW\_00384]** The Basic Software Module specifications

<span id="page-17-16"></span>**[SRS\_BSW\_00386]** The BSW shall specify the configuration for detecting an error

the same object

<span id="page-17-5"></span>**[SRS\_BSW\_00390]** Parameter content shall be unique within the

<span id="page-17-8"></span>**[SRS\_BSW\_00394]** The Basic Software Module specifications

<span id="page-17-9"></span>**[SRS\_BSW\_00395]** The Basic Software Module specifications

dependencies

<span id="page-17-10"></span>**[SRS\_BSW\_00396]** The Basic Software Module specifications

<span id="page-17-11"></span>**[SRS\_BSW\_00397]** The configuration parameters in pre-compile

and before linking

<span id="page-17-13"></span>**[SRS\_BSW\_00399]** Parameter-sets shall be located in a separate

<span id="page-17-12"></span>**[SRS\_BSW\_00398]** The link-time configuration is achieved on

18 of 107

parameters

<span id="page-17-3"></span>**[SRS\_BSW\_00388]** Containers shall be used to group

module

other modules they require

description

file

XML description file.

[\[SWS\\_MemMap\\_00999\]](#page-105-1)

[\[SWS\\_MemMap\\_00999\]](#page-105-1)

[\[SWS\\_MemMap\\_00999\]](#page-105-1)

[\[SWS\\_MemMap\\_00999\]](#page-105-1)

[\[SWS\\_MemMap\\_00999\]](#page-105-1)

[\[SWS\\_MemMap\\_00999\]](#page-105-1)

[\[SWS\\_MemMap\\_00999\]](#page-105-1)

[\[SWS\\_MemMap\\_00999\]](#page-105-1)

[\[SWS\\_MemMap\\_00999\]](#page-105-1)

[\[SWS\\_MemMap\\_00999\]](#page-105-1)

[\[SWS\\_MemMap\\_00999\]](#page-105-1)

[\[SWS\\_MemMap\\_00999\]](#page-105-1)

[\[SWS\\_MemMap\\_00028\]](#page-11-4) [\[SWS\\_MemMap\\_00029\]](#page-12-0) [\[SWS\\_MemMap\\_00032\]](#page-11-5)

[\[SWS\\_MemMap\\_00999\]](#page-105-1)

[\[SWS\\_MemMap\\_00999\]](#page-105-1)

[\[SWS\\_MemMap\\_00999\]](#page-105-1)

[\[SWS\\_MemMap\\_00999\]](#page-105-1)

[\[SWS\\_MemMap\\_00999\]](#page-105-1)

[\[SWS\\_MemMap\\_00999\]](#page-105-1)

Document ID 128: AUTOSAR\_SWS\_MemoryMapping

**Requirement Description Satisfied by**

of parameters after code has been loaded and

<span id="page-18-20"></span>**[SRS\_BSW\_00402]** Each module shall provide version information [\[SWS\\_MemMap\\_00999\]](#page-105-1)

configuration parameters shall be available

module is initialized shall be initialized with value 0 before any APIs of the BSW module is

read out the version information of a dedicated module implementation

configuration parameters shall be named according to a specific naming rule

defined by the Dem module and shall be retrieved by the other BSW modules from

<span id="page-18-16"></span>**[SRS\_BSW\_00410]** Compiler switches shall have defined values [\[SWS\\_MemMap\\_00999\]](#page-105-1)

apply a naming rule for enabling/disabling the

configuration structure as single parameter

report error events only after the DEM is fully

is implemented as "const" it should be placed

be describable with the means of the SW-C

— AUTOSAR CONFIDENTIAL —

not be allowed to enter a wait state

shall be placed into a separate h-file

one module shall be separated into a

BSW modules shall be done

<span id="page-18-5"></span>**[SRS\_BSW\_00400]** Parameter shall be selected from multiple sets

started

<span id="page-18-19"></span>**[SRS\_BSW\_00401]** Documentation of multiple instances of

<span id="page-18-1"></span>**[SRS\_BSW\_00404]** BSW Modules shall support post-build configuration

<span id="page-18-2"></span>**[SRS\_BSW\_00405]** BSW Modules shall support multiple

called

configuration sets

<span id="page-18-8"></span>**[SRS\_BSW\_00407]** Each BSW module shall provide a function to

<span id="page-18-15"></span>**[SRS\_BSW\_00408]** All AUTOSAR Basic Software Modules

<span id="page-18-13"></span>**[SRS\_BSW\_00409]** All production code error ID symbols are

Dem configuration

<span id="page-18-17"></span>**[SRS\_BSW\_00411]** All AUTOSAR Basic Software Modules shall

<span id="page-18-4"></span>**[SRS\_BSW\_00412]** References to c-configuration parameters

<span id="page-18-18"></span>**[SRS\_BSW\_00414]** Init functions shall have a pointer to a

existence of the API

<span id="page-18-14"></span>**[SRS\_BSW\_00413]** An index-based accessing of the instances of

<span id="page-18-0"></span>**[SRS\_BSW\_00415]** Interfaces which are provided exclusively for

<span id="page-18-6"></span>**[SRS\_BSW\_00416]** The sequence of modules to be initialized shall be configurable

operational.

Template

19 of 107

<span id="page-18-12"></span>**[SRS\_BSW\_00417]** Software which is not part of the SW-C shall

<span id="page-18-3"></span>**[SRS\_BSW\_00419]** If a pre-compile time configuration parameter

into a separate c-file

<span id="page-18-11"></span>**[SRS\_BSW\_00422]** Pre-de-bouncing of error status information is done within the DEM

<span id="page-18-9"></span>**[SRS\_BSW\_00423]** BSW modules with AUTOSAR interfaces shall

<span id="page-18-10"></span>**[SRS\_BSW\_00424]** BSW module main processing functions shall

dedicated header file

<span id="page-18-7"></span>**[SRS\_BSW\_00406]** A static status variable denoting if a BSW

[\[SWS\\_MemMap\\_00999\]](#page-105-1)

[\[SWS\\_MemMap\\_00999\]](#page-105-1)

[\[SWS\\_MemMap\\_00999\]](#page-105-1)

[\[SWS\\_MemMap\\_00999\]](#page-105-1)

[\[SWS\\_MemMap\\_00999\]](#page-105-1)

[\[SWS\\_MemMap\\_00999\]](#page-105-1)

[\[SWS\\_MemMap\\_00006\]](#page-38-0) [\[SWS\\_MemMap\\_00038\]](#page-22-2)

[\[SWS\\_MemMap\\_00999\]](#page-105-1)

[\[SWS\\_MemMap\\_00999\]](#page-105-1)

[\[SWS\\_MemMap\\_00022\]](#page-24-0)

[\[SWS\\_MemMap\\_00999\]](#page-105-1)

[\[SWS\\_MemMap\\_00999\]](#page-105-1)

[\[SWS\\_MemMap\\_00999\]](#page-105-1)

[\[SWS\\_MemMap\\_00999\]](#page-105-1)

[\[SWS\\_MemMap\\_00999\]](#page-105-1)

[\[SWS\\_MemMap\\_00999\]](#page-105-1)

[\[SWS\\_MemMap\\_00999\]](#page-105-1)

[\[SWS\\_MemMap\\_00999\]](#page-105-1)

Document ID 128: AUTOSAR\_SWS\_MemoryMapping

**Requirement Description Satisfied by**

conditions of schedulable objects

specific order or sequence

write/transmit data path

initialized during startup

<span id="page-19-8"></span>**[SRS\_BSW\_00433]** Main processing functions are only allowed to

BSW Scheduler

<span id="page-19-9"></span>**[SRS\_BSW\_00438]** Configuration data shall be defined in a structure

<span id="page-19-1"></span>**[SRS\_BSW\_00441]** Naming convention for type, macro and function

<span id="page-19-14"></span>**[SRS\_BSW\_00449]** BSW Service APIs used by Autosar

<span id="page-19-12"></span>**[SRS\_BSW\_00447]** Standardizing Include file structure of BSW

<span id="page-19-13"></span>**[SRS\_BSW\_00448]** Module SWS shall not contain requirements from Other Modules

Std\_ReturnType

<span id="page-19-16"></span>**[SRS\_BSW\_00451]** Hardware registers shall be protected if

available.

20 of 107

<span id="page-19-20"></span>**[SRS\_BSW\_00456]** - A Header file shall be defined in order to

<span id="page-19-21"></span>**[SRS\_BSW\_00457]** - Callback functions of Application software

<span id="page-19-15"></span>**[SRS\_BSW\_00450]** A Main function of a un-initialized module shall return immediately

<span id="page-19-19"></span>**[SRS\_BSW\_00454]** An alternative interface without a parameter of

harmonize BSW Modules

<span id="page-19-0"></span>**[SRS\_BSW\_00437]** Memory mapping shall provide the possibility

<span id="page-19-11"></span>**[SRS\_BSW\_00440]** The callback function invocation by the BSW

of data which is shared between BSW

provide means to model the defined trigger

documented in the BSW module description

processing function(s) has to be executed in a

<span id="page-19-6"></span>**[SRS\_BSW\_00429]** Access to OS is restricted [\[SWS\\_MemMap\\_00999\]](#page-105-1)

processing functions for read/receive and

be called from task bodies provided by the

to define RAM segments which are not to be

<span id="page-19-10"></span>**[SRS\_BSW\_00439]** Enable BSW modules to handle interrupts [\[SWS\\_MemMap\\_00999\]](#page-105-1)

module shall follow the signature provided by RTE to invoke servers via Rte\_Call API

Modules Implementing Autosar Service

concurrent access to these registers occur

category DATA\_REFERENCE shall be

<span id="page-19-18"></span><span id="page-19-17"></span>**[SRS\_BSW\_00452]** Classification of runtime errors [\[SWS\\_MemMap\\_00999\]](#page-105-1) **[SRS\_BSW\_00453]** BSW Modules shall be harmonized [\[SWS\\_MemMap\\_00999\]](#page-105-1)

components shall be invoked by the Basis SW

<span id="page-19-22"></span>**[SRS\_BSW\_00458]** Classification of production errors [\[SWS\\_MemMap\\_00999\]](#page-105-1)

— AUTOSAR CONFIDENTIAL —

Application Software shall return a

<span id="page-19-2"></span>**[SRS\_BSW\_00425]** The BSW module description template shall

<span id="page-19-3"></span>**[SRS\_BSW\_00426]** BSW Modules shall ensure data consistency

modules

template

<span id="page-19-5"></span>**[SRS\_BSW\_00428]** A BSW module shall state if its main

<span id="page-19-7"></span>**[SRS\_BSW\_00432]** Modules should have separate main

<span id="page-19-4"></span>**[SRS\_BSW\_00427]** ISR functions shall be defined and

[\[SWS\\_MemMap\\_00999\]](#page-105-1)

[\[SWS\\_MemMap\\_00999\]](#page-105-1)

[\[SWS\\_MemMap\\_00999\]](#page-105-1)

[\[SWS\\_MemMap\\_00028\]](#page-11-4) [\[SWS\\_MemMap\\_00029\]](#page-12-0) [\[SWS\\_MemMap\\_00032\]](#page-11-5)

[\[SWS\\_MemMap\\_00028\]](#page-11-4) [\[SWS\\_MemMap\\_00029\]](#page-12-0) [\[SWS\\_MemMap\\_00032\]](#page-11-5)

[\[SWS\\_MemMap\\_00999\]](#page-105-1)

[\[SWS\\_MemMap\\_00999\]](#page-105-1)

[\[SWS\\_MemMap\\_00999\]](#page-105-1)

[\[SWS\\_MemMap\\_00999\]](#page-105-1)

[\[SWS\\_MemMap\\_00999\]](#page-105-1)

[\[SWS\\_MemMap\\_00003\]](#page-34-0) [\[SWS\\_MemMap\\_00018\]](#page-35-0) [\[SWS\\_MemMap\\_00023\]](#page-35-1)

[\[SWS\\_MemMap\\_00999\]](#page-105-1)

[\[SWS\\_MemMap\\_00999\]](#page-105-1)

[\[SWS\\_MemMap\\_00999\]](#page-105-1)

Document ID 128: AUTOSAR\_SWS\_MemoryMapping

**Requirement Description Satisfied by**

unique requirement Id / number

service offered by a BSW module in different

<span id="page-20-4"></span>**[SRS\_BSW\_00460]** Reentrancy Levels [\[SWS\\_MemMap\\_00999\]](#page-105-1)

satisfy all interfaces requested by the generic

<span id="page-20-7"></span>**[SRS\_BSW\_00463]** Naming convention of callout prototypes [\[SWS\\_MemMap\\_00999\]](#page-105-1)

regardless of the filesystem in which they are

that they only differ by the cases of their letters

<span id="page-20-8"></span>**[SRS\_BSW\_00466]** Classification of extended production errors [\[SWS\\_MemMap\\_00999\]](#page-105-1)

errors and extended production errors

production errors - the ability to heal from previously detected production errors

modules shall be specified in C90

<span id="page-20-14"></span>**[SRS\_BSW\_00473]** Classification of transient faults [\[SWS\\_MemMap\\_00999\]](#page-105-1)

<span id="page-20-15"></span>**[SRS\_BSW\_00478]** Timing limits of main functions [\[SWS\\_MemMap\\_00999\]](#page-105-1)

<span id="page-20-17"></span>**[SRS\_BSW\_00480]** NullPointer Errors shall follow a naming rule [\[SWS\\_MemMap\\_00999\]](#page-105-1)

— AUTOSAR CONFIDENTIAL —

<span id="page-20-3"></span>**[SRS\_BSW\_00459]** It shall be possible to concurrently execute a

partitions

module

used

<span id="page-20-5"></span>**[SRS\_BSW\_00461]** Modules called by generic modules shall

<span id="page-20-6"></span>**[SRS\_BSW\_00462]** All Standardized Autosar Interfaces shall have

<span id="page-20-1"></span>**[SRS\_BSW\_00464]** File names shall be considered case sensitive

<span id="page-20-0"></span>**[SRS\_BSW\_00465]** It shall not be allowed to name any two files so

<span id="page-20-9"></span>**[SRS\_BSW\_00467]** The init / deinit services shall only be called by BswM or EcuM

<span id="page-20-10"></span>**[SRS\_BSW\_00469]** Fault detection and healing of production

<span id="page-20-11"></span>**[SRS\_BSW\_00470]** Execution frequency of production error detection

<span id="page-20-12"></span>**[SRS\_BSW\_00471]** Do not cause dead-locks on detection of

<span id="page-20-13"></span>**[SRS\_BSW\_00472]** Avoid detection of two production errors with the same root cause.

<span id="page-20-2"></span>**[SRS\_BSW\_00477]** The functional interfaces of AUTOSAR BSW

<span id="page-20-16"></span>**[SRS\_BSW\_00479]** Interfaces for handling request from external

<span id="page-20-18"></span>**[SRS\_BSW\_00481]** Invalid configuration set selection errors shall follow a naming rule

<span id="page-20-19"></span>**[SRS\_BSW\_00482]** Get Version Informationfunction shall follow a naming rule

devices

21 of 107

<span id="page-21-0"></span>**7 Functional specification**

<span id="page-21-2"></span>file and is typically done via linker control files.

type. c*[\(SRS\\_BSW\\_00361,](#page-16-1) [SRS\\_BSW\\_00351\)](#page-16-0)*

<span id="page-21-4"></span>*[SRS\\_BSW\\_00306,](#page-14-0) [SRS\\_BSW\\_00351\)](#page-16-0)*

*[SRS\\_BSW\\_00306,](#page-14-0) [SRS\\_BSW\\_00351\)](#page-16-0)*

RteSwComponentType container.

<sup>1</sup> **#ifdef** EEP\_START\_SEC\_VAR\_CLEARED\_16 <sup>2</sup> #undef EEP\_START\_SEC\_VAR\_CLEARED\_16

The memory mapping files include the compiler and linker specific keywords for memory allocation into header and source files. These keywords control the assignment of variables and functions to specific sections. Thereby implementations are independent from compiler and microcontroller specific properties. The assignment of the sections to dedicated memory areas / address ranges is not the scope of the memory mapping

**[SWS\_MemMap\_00001]** d For each build scenario (e.g. Boot loader, ECU Application)

<span id="page-21-5"></span>**[SWS\_MemMap\_00002]** d The memory mapping file name shall be {Mip}\_MemMap.h for basic software modules and {componentType-Name}\_MemMap.h for software components where {Mip} is the Module implementation prefix and {componentTypeName} is the name of the software component

Please note that the information of {Mip} is taken from the Basic Software Module Description of the related BSW module as described in [\[SWS\\_MemMap\\_00028\]](#page-11-4) and

**[SWS\_MemMap\_00010]** d If a compiler/linker does not require specific commands to implement the functionality of SWS Memory Mapping, the Memory Allocation Keyword defines might be undefined without further effect. c*[\(SRS\\_BSW\\_00006,](#page-13-1)*

**[SWS\_MemMap\_00036]** d If a compiler/linker does not support mandatory functionality for the kind of MemorySection used by the BSW module or software component the Memory Allocation Keyword shall be defined to raise an error. c*[\(SRS\\_BSW\\_00006,](#page-13-1)*

As described in [\[SWS\\_MemMap\\_00029\]](#page-12-0) the number of files depends on the number of [SwComponentType](#page-97-0)s in the input configuration. To determine the number of [Mem](#page-88-0)[orySection](#page-88-0)s the applicable [SwcImplementation](#page-98-0)s have to be known. These are described in an AUTOSAR environment with the [SwcToImplMapping](#page-103-0) in the [Sys](#page-103-1)[temMapping](#page-103-1) and / or via ECU Configuration values RteImplementationRef in a

[K](#page-88-0)nowing the [SwcImplementation](#page-98-0)s provides as well the number of [MemorySec-](#page-88-0)

— AUTOSAR CONFIDENTIAL —

Document ID 128: AUTOSAR\_SWS\_MemoryMapping

an own set of memory mapping files has to be provided. c*[\(SRS\\_BSW\\_00328\)](#page-15-0)*

<span id="page-21-1"></span>**7.1 General issues**

<span id="page-21-3"></span>[\[SWS\\_MemMap\\_00032\]](#page-11-5).

**Example 7.1**

<sup>3</sup> **#endif**

22 of 107

[tion](#page-88-0)s which have to be identified for [\[SWS\\_MemMap\\_00027\]](#page-37-2). For more details about

Further on the total number of used [MemorySection](#page-88-0)s depends as well on the number of used BSW modules. These can be determined by the M1 instance of the [EcucValueCollection](#page-82-0) which refers to the [MemMap](#page-55-4)'s [EcucModuleConfigura](#page-81-0)[tionValues](#page-81-0). This [EcucValueCollection](#page-82-0) refers as well to [EcucModuleCon](#page-81-0)[figurationValues](#page-81-0) of other Bsw Modules which refer again to [BswImplementa](#page-75-0)[tion](#page-75-0)s via [moduleDescription](#page-82-1) references. Knowing the [BswImplementation](#page-75-0)s provides as well the number of [MemorySection](#page-88-0)s which have to be identified for [\[SWS\\_MemMap\\_00026\]](#page-36-2). For more details about the content of a [BswImplementa-](#page-75-0)

In [\[6\]](#page-8-7) further information is provided how Memory Mapping is used in the AUTOSAR

<span id="page-22-1"></span>**7.2.1 Requirements on implementations using memory mapping header files**

[\[SWS\\_MemMap\\_00038\]](#page-22-2) gives a recommendation to the granularity in which the different types of variables and code should be allocated in a C implementation. The referenced subsection [7.2.1.1](#page-26-0) and subsection [7.2.1.2](#page-30-0) defines the recommended names for those memory allocation keywords. Nevertheless a implementation may deviate from

Each AUTOSAR basic software module and software component should support the configuration of at least the following different memory types as described in subsec-

It is allowed to add module specific sections as they are mapped and thus are config-

The shortcut {ALIGNMENT} means the typical variable alignment. In order to avoid memory gaps variables are allocated separately according their size for the kind of memory sections where a high amount of variables is expected, e.g. VAR. Hereby it is the task of the implementer to ensure the proper granularity by defining memory sections with different {ALIGNMENT} postfixes for variables of different element sizes

It is the integrator's job to ensure via appropriate memory mapping configuration (i.e. using the proper alignment #pragmas or omitting them at all to let the compiler decide) that the platform specific alignment requirements of objects of the respective *size* are honored. Thereby the effective alignment can deviate from the {ALIGNMENT} post-fix.

— AUTOSAR CONFIDENTIAL —

Document ID 128: AUTOSAR\_SWS\_MemoryMapping

the content of a [SwcImplementation](#page-98-0) see document [\[4\]](#page-8-5) and [\[5\]](#page-8-6).

[tion](#page-75-0) see document [\[5\]](#page-8-6).

**[SWS\_MemMap\_00038]** d

as described below.

23 of 107

tion [7.2.1.1](#page-26-0) and subsection [7.2.1.2.](#page-30-0)

urable within the module's configuration file.

<span id="page-22-0"></span>**7.2 Mapping of variables and code**

**for BSW Modules and Software Components**

<span id="page-22-2"></span>this recommendations, e.g. to implement supplementary requirements.

Methodology.

BOOLEAN, used for variables and constants of size 1 bit

structs and unions containing elements of maximum 8 bits.

structs and unions containing elements of maximum 16 bits

structs and unions containing elements of maximum 32 bits.

possible to use alignment 16 bit instead of 8 bit for this structure.

so called pointers.

ables and constants of unknown size

INIT\_POLICY postfixes are:

on reset.

24 of 107

power on reset.

c*[\(SRS\\_BSW\\_00437,](#page-19-0) [SRS\\_BSW\\_00351\)](#page-16-0)*

8, used for variables and constants which have to be aligned to 8 bit. For instance used for variables and constants of size 8 bit or used for composite data types: arrays,

16, used for variables and constants which have to be aligned to 16 bit. For instance used for variables and constants of size 16 bit or used for composite data types: arrays,

32, used for variables and constants which have to be aligned to 32 bit. For instance used for variables and constants of size 32 bit or used for composite data types: arrays,

PTR, used for variables and constants whose value is the address of another variable,

UNSPECIFIED, used for variables, constants, structure, array and unions when *size* (alignment) does not fit the criteria of 8,16, 32 bit or PTR. For instance used for vari-

In case structures and unions, it shall be allowed to use an alignment larger than the bit size of the elements. For instance to facilitate copy instruction a structure may have minimum 2 byte alignment, even if members are byte aligned. In this case, it should be

The shortcut {INIT\_POLICY} means the initialization policy of variables. Possible

• POWER\_ON\_CLEARED, used for variables that are cleared to zero only after power

• POWER\_ON\_INIT, used for variables that are initialized with values only after

— AUTOSAR CONFIDENTIAL —

Document ID 128: AUTOSAR\_SWS\_MemoryMapping

• NO\_INIT, used for variables that are never cleared and never initialized.

• INIT, used for variables that are initialized with values after every reset.

• CLEARED, used for variables that are cleared to zero after every reset.

<span id="page-24-0"></span>**[SWS\_MemMap\_00022]** d The keywords to be used before inclusion of the memory mapping header file shall use the templates <PREFIX>\_START\_SEC\_<NAME> or

• <PREFIX> is composed according <snp>[\_<vi>\_<ai>] for basic software

**–** <snp> is the Section Name Prefix which shall be the Module Abbreviation from the BSW Module list (e.g. "EEP" or "CAN") in upper case letters of the BSW module. For the generation of the MemMap.h file following rules apply:

∗ <snp> shall be the [BswModuleDescription](#page-77-0)'s [shortName](#page-91-0) converted in upper case letters if no [SectionNamePrefix](#page-96-0) is defined for the [Mem-](#page-88-0)

∗ <snp> shall be the symbol of the [SectionNamePrefix](#page-96-0) associated to the [MemorySection](#page-88-0) if a [SectionNamePrefix](#page-96-0) is defined for the [Mem-](#page-88-0)

**–** <ai> is the [vendorApiInfix](#page-76-0) of the BSW module The sub part in squared brackets [\_<vi>\_<ai>] is omitted if no [vendorApiInfix](#page-76-0) is defined for the Basic Software Module which indicates that it does not use multiple in-

• <PREFIX> is the [shortName](#page-91-0) of the software component type for software com-

• <NAME> is the [shortName](#page-91-0) of the [MemorySection](#page-88-0) described in Basic Software Module Description or a Software Component Description (case sensitive) if the

• <NAME> is the [symbol](#page-90-0) of the [MemorySection](#page-88-0) described in Basic Software Module Description or a Software Component Description (case sensitive) if the [Mem-](#page-88-0)

Please note if the Memory Allocation Keywords shall appear in capital letters in the code the related [MemorySection](#page-88-0)s in the Basic Software Module Description or Soft-

**[SWS\_MemMap\_00037]** d The part <NAME> from [\[SWS\\_MemMap\\_00022\]](#page-24-0) may contain the following ASIL keywords to indicate the restriction/qualifications: {safety} =

The {safety} tag is optional and indicates the maximum possible safety level. Downscaling in the project is possible inside memory mapping header files. If no {safety}

— AUTOSAR CONFIDENTIAL —

Document ID 128: AUTOSAR\_SWS\_MemoryMapping

<PREFIX>\_STOP\_SEC\_<NAME>

[orySection](#page-88-0).

[orySection](#page-88-0).

stantiation.

ponents (case sensitive)

c*[\(SRS\\_BSW\\_00441,](#page-19-1) [SRS\\_BSW\\_00351\)](#page-16-0)*

QM, ASIL\_A, ASIL\_B, ASIL\_C, ASIL\_D

25 of 107

**–** <vi> is the [vendorId](#page-86-1) of the BSW module

[MemorySection](#page-88-0) has no [symbol](#page-90-0) attribute defined.

<span id="page-24-1"></span>ware Component Description have to be named with capital letters.

[orySection](#page-88-0) has a [symbol](#page-90-0) attribute defined.

modules where

Where:

keyword is added the default shall be treated as QM (without any ASIL qualification). c

**[SWS\_MemMap\_00039]** d The part <NAME> from [\[SWS\\_MemMap\\_00022\]](#page-24-0) may contain the following core scope keywords to indicate the restriction/qualifications:

• GLOBAL is code/data which can be executed/accessed by any core in case of

• LOCAL code/data must be mapped by the integrator to a specific core (Core 0,

The {coreScope} tag is optional after the safety keyword. If no {coreScope} key-

The combinations of {coreScope} LOCAL is only permitted for {INIT\_POLICY} equal CLEARED or INIT. This restriction shall reduce the complexity of memory layouts and reduce the amount of memory holes due to typical allocation restrictions non

Application hint: It's an integrator decision to map memory section with the GLOBAL property to a core specific memory section. For instance this can be utilized to optimize the performance if the majority of memory accesses occur from a specific core. Nevertheless such a mapping prerequisites, that the core specific memory is also ac-

Please note that the name part <NAME> according [\[SWS\\_MemMap\\_00022\]](#page-24-0) is provided either by [MemorySection](#page-88-0).[shortName](#page-91-0) or [MemorySection](#page-88-0).[symbol](#page-90-0). In order to provide the safety information the name part according [\[SWS\\_MemMap\\_00037\]](#page-24-1) needs to be part of the [MemorySection](#page-88-0).[shortName](#page-91-0) or [MemorySection](#page-88-0).[sym](#page-90-0)[bol](#page-90-0) respectively. To provide the core scope qualification the name part according [\[SWS\\_MemMap\\_00039\]](#page-25-0) needs to be part of the [MemorySection](#page-88-0).[shortName](#page-91-0) or

Those are applied in the recommendations provided in subsection [7.2.1.1](#page-26-0) and subsec-

— AUTOSAR CONFIDENTIAL —

Document ID 128: AUTOSAR\_SWS\_MemoryMapping

<span id="page-25-0"></span>*[\(SRS\\_BSW\\_00351\)](#page-16-0)*

{coreScope} =

multi-core ECUs.

c*[\(SRS\\_BSW\\_00351\)](#page-16-0)*

initialized memory sections.

cessible by the other cores.

[MemorySection](#page-88-0).[symbol](#page-90-0).

tion [7.2.1.2.](#page-30-0)

26 of 107

Core 1, ...) in case of multi-core ECUs.

word is added the default shall be treated as GLOBAL.

In this regard the [constr\_1402] in the document [\[4\]](#page-8-5) is defined.

Therefore the usual patterns for Memory Allocation Keywords are

{PREFIX}\_START\_SEC\_VAR\_{INIT\_POLICY}[\_{safety}][\_{coreScope}]\_{ALIGNMENT}

{PREFIX}\_STOP\_SEC\_VAR\_{INIT\_POLICY}[\_{safety}][\_{coreScope}]\_{ALIGNMENT}

{PREFIX}\_START\_SEC\_CODE[\_{codePeriode}][\_{safety}][\_{coreScope}] {PREFIX}\_STOP\_SEC\_CODE[\_{codePeriode}][\_{safety}][\_{coreScope}]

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

**Table 7.1: Section Type VAR**

[\_{coreScope}]\_{ALIGNMENT}

[\_{coreScope}]\_{ALIGNMENT}

— AUTOSAR CONFIDENTIAL —

{PREFIX}\_START\_SEC\_VAR\_FAST\_{INIT\_POLICY}[\_{safety}]

{PREFIX}\_STOP\_SEC\_VAR\_FAST\_{INIT\_POLICY}[\_{safety}]

Document ID 128: AUTOSAR\_SWS\_MemoryMapping

The name part {\_safety} shall contain the safety integrity level with at most one of the strings QM, ASIL\_A, ASIL\_B, ASIL\_C, ASIL\_D. In case of QM the

The name part {\_coreScope} shall contain the core scope qualification with at most one of the strings GLOBAL, LOCAL. In case of GLOBAL the name part

In the related SwAddrMethod one option attribute shall describe the safety integrity level with the possible values {safetyQM, safetyAsilA, safetyAsilB, safetyAsilC, safetyAsilD}. In case of safetyQM the attribute may be omitted. In the related SwAddrMethod one option attribute shall describe the core scope qualification with at most one of the possible values {coreGlobal, core

<span id="page-26-0"></span>**7.2.1.1 Data Sections**

*Syntax of Memory Allo-*

*Memory Section Type* VAR

*Section Initialization*

*Syntax of Memory Allo-*

*cation Keyword*

*Status* –

*Policy*

27 of 107

*cation Keyword*

To be used for all global or static variables that have at least one of the follow-

Some platforms allow the use of bit instructions for variables located in this specific RAM area as well as shorter addressing instructions. This saves code

The name part {\_safety} shall contain the safety integrity level with at most one of the strings QM, ASIL\_A, ASIL\_B, ASIL\_C, ASIL\_D. In case of QM the

The name part {\_coreScope} shall contain the core scope qualification with at most one of the strings GLOBAL, LOCAL. In case of GLOBAL the name part

In the related SwAddrMethod one option attribute shall describe the safety integrity level with the possible values {safetyQM, safetyAsilA, safetyAsilB, safetyAsilC, safetyAsilD}. In case of safetyQM the attribute may be omitted. In the related SwAddrMethod one option attribute shall describe the core scope qualification with at most one of the possible values {coreGlobal, core

*Description* To be used for all global or static variables.

ing properties:

and runtime.

may be omitted.

{INIT\_POLICY}

*Memory Section Type* VAR

*Section Initialization*

*Syntax of Memory Allo-*

*Memory Section Type* VAR

28 of 107

*cation Keyword*

*Status* –

*Policy*

• accessed bitwise • frequently used

name part may be omitted.

• high number of accesses in source code

Local}. In case of coreGlobal the attribute may be omitted.

**Table 7.2: Section Type VAR\_FAST**

[\_{coreScope}]\_{ALIGNMENT}

[\_{coreScope}]\_{ALIGNMENT}

*Description* To be used for all infrequently accessed global or static variables.

name part may be omitted.

may be omitted.

{PREFIX}\_START\_SEC\_VAR\_SLOW\_{INIT\_POLICY}[\_{safety}]

{PREFIX}\_STOP\_SEC\_VAR\_SLOW\_{INIT\_POLICY}[\_{safety}]

The name part {\_safety} shall contain the safety integrity level with at most one of the strings QM, ASIL\_A, ASIL\_B, ASIL\_C, ASIL\_D. In case of QM the

The name part {\_coreScope} shall contain the core scope qualification with at most one of the strings GLOBAL, LOCAL. In case of GLOBAL the name part

In the related SwAddrMethod one option attribute shall describe the safety integrity level with the possible values {safetyQM, safetyAsilA, safetyAsilB, safetyAsilC, safetyAsilD}. In case of safetyQM the attribute may be omitted. In the related SwAddrMethod one option attribute shall describe the core scope qualification with at most one of the possible values {coreGlobal, core

Document ID 128: AUTOSAR\_SWS\_MemoryMapping

Local}. In case of coreGlobal the attribute may be omitted.

— AUTOSAR CONFIDENTIAL —

*Section Initialization*

*Syntax of Memory Allo-*

*Memory Section Type* VAR

*Section Initialization*

*Syntax of Memory Allo-*

*Memory Section Type* VAR

*cation Keyword*

*Status* –

*Policy*

29 of 107

*cation Keyword*

*Status* –

{INIT\_POLICY}

tool.

**Table 7.3: Section Type VAR\_SLOW**

*Description* To be used for global or static variables those are accessible from a calibration

Local}. In case of coreGlobal the attribute may be omitted.

**Table 7.4: Section Type INTERNAL\_VAR**

Part}[\_{safety}]\_{ALIGNMENT}

Part}[\_{safety}]\_{ALIGNMENT}

name part may be omitted.

*Description* To be used for RAM buffers of variables saved in non volatile memory.

— AUTOSAR CONFIDENTIAL —

{PREFIX}\_START\_SEC\_VAR\_SAVED\_ZONE{anyName

{PREFIX}\_STOP\_SEC\_VAR\_SAVED\_ZONE{anyName

{anyNamePart} denotes the specific content of the saved zone.

The name part {\_safety} shall contain the safety integrity level with at most one of the strings QM, ASIL\_A, ASIL\_B, ASIL\_C, ASIL\_D. In case of QM the

In the related SwAddrMethod one option attribute shall describe the safety integrity level with the possible values {safetyQM, safetyAsilA, safetyAsilB, safetyAsilC, safetyAsilD}. In case of safetyQM the attribute may be omitted.

Document ID 128: AUTOSAR\_SWS\_MemoryMapping

[\_{coreScope}]\_{ALIGNMENT}

[\_{coreScope}]\_{ALIGNMENT}

name part may be omitted.

may be omitted.

{INIT\_POLICY}

{PREFIX}\_START\_SEC\_INTERNAL\_VAR\_{INIT\_POLICY}[\_{safety}]

{PREFIX}\_STOP\_SEC\_INTERNAL\_VAR\_{INIT\_POLICY}[\_{safety}]

The name part {\_safety} shall contain the safety integrity level with at most one of the strings QM, ASIL\_A, ASIL\_B, ASIL\_C, ASIL\_D. In case of QM the

The name part {\_coreScope} shall contain the core scope qualification with at most one of the strings GLOBAL, LOCAL. In case of GLOBAL the name part

In the related SwAddrMethod one option attribute shall describe the safety integrity level with the possible values {safetyQM, safetyAsilA, safetyAsilB, safetyAsilC, safetyAsilD}. In case of safetyQM the attribute may be omitted. In the related SwAddrMethod one option attribute shall describe the core scope qualification with at most one of the possible values {coreGlobal, core

*Policy*

*Section Initialization*

*Syntax of Memory Allo-*

*Memory Section Type* CONST

-

*Description* To be used for global or static constants.

-

name part may be omitted.

*Section Initialization*

*Syntax of Memory Allo-*

*Memory Section Type* CONST

*Section Initialization*

*Status* –

*Policy*

30 of 107

*cation Keyword*

*Status* –

*Policy*

*cation Keyword*

*Status* –

NO-INIT

**Table 7.5: Section Type VAR\_SAVED\_ZONE**

Part}[\_{safety}]\_{ALIGNMENT}

Part}[\_{safety}]\_{ALIGNMENT}

name part may be omitted.

*Description* To be used for ROM buffers of variables saved in non volatile memory.

**Table 7.6: Section Type CONST\_SAVED\_RECOVERY\_ZONE**

**Table 7.7: Section Type CONST**

— AUTOSAR CONFIDENTIAL —

{PREFIX}\_START\_SEC\_CONST[\_{safety}]\_{ALIGNMENT} {PREFIX}\_STOP\_SEC\_CONST[\_{safety}]\_{ALIGNMENT}

The name part {\_safety} shall contain the safety integrity level with at most one of the strings QM, ASIL\_A, ASIL\_B, ASIL\_C, ASIL\_D. In case of QM the

In the related SwAddrMethod one option attribute shall describe the safety integrity level with the possible values {safetyQM, safetyAsilA, safetyAsilB, safetyAsilC, safetyAsilD}. In case of safetyQM the attribute may be omitted.

Document ID 128: AUTOSAR\_SWS\_MemoryMapping

{PREFIX}\_START\_SEC\_CONST\_SAVED\_RECOVERY\_ZONE{anyName

{PREFIX}\_STOP\_SEC\_CONST\_SAVED\_RECOVERY\_ZONE{anyName

{anyNamePart} denotes the specific content of the recovery zone.

The name part {\_safety} shall contain the safety integrity level with at most one of the strings QM, ASIL\_A, ASIL\_B, ASIL\_C, ASIL\_D. In case of QM the

In the related SwAddrMethod one option attribute shall describe the safety integrity level with the possible values {safetyQM, safetyAsilA, safetyAsilB, safetyAsilC, safetyAsilD}. In case of safetyQM the attribute may be omitted.

*Policy*

{PREFIX}\_START\_SEC\_CALIB[\_{safety}]\_{ALIGNMENT} {PREFIX}\_STOP\_SEC\_CALIB[\_{safety}]\_{ALIGNMENT}

The name part {\_safety} shall contain the safety integrity level with at most one of the strings QM, ASIL\_A, ASIL\_B, ASIL\_C, ASIL\_D. In case of QM the

In the related SwAddrMethod one option attribute shall describe the safety integrity level with the possible values {safetyQM, safetyAsilA, safetyAsilB, safetyAsilC, safetyAsilD}. In case of safetyQM the attribute may be omitted.

{PREFIX}\_START\_SEC\_CONFIG\_DATA[\_{safety}]\_{ALIGNMENT} {PREFIX}\_STOP\_SEC\_CONFIG\_DATA[\_{safety}]\_{ALIGNMENT}

The name part {\_safety} shall contain the safety integrity level with at most one of the strings QM, ASIL\_A, ASIL\_B, ASIL\_C, ASIL\_D. In case of QM the

In the related SwAddrMethod one option attribute shall describe the safety integrity level with the possible values {safetyQM, safetyAsilA, safetyAsilB, safetyAsilC, safetyAsilD}. In case of safetyQM the attribute may be omitted.

Document ID 128: AUTOSAR\_SWS\_MemoryMapping

*Syntax of Memory Allo-*

*Section Initialization*

*Syntax of Memory Allo-*

*Section Initialization*

*Status* –

<span id="page-30-0"></span>**7.2.1.2 Code Sections**

mended keywords for code sections:

*Policy*

31 of 107

*Memory Section Type* CONFIG-DATA

-

*cation Keyword*

*Status* –

*Policy*

*Memory Section Type* CALPRM

*Description* To be used for calibration constants.

-

configuration.

name part may be omitted.

name part may be omitted.

**Table 7.8: Section Type CALIB**

*Description* Constants with attributes that show that they reside in one segment for module

**Table 7.9: Section Type CONFIG\_DATA**

There are different kinds of execution code sections. This code sections shall be identified with dedicated keywords. If a section is not supported by the integrator and micro controller then be aware that the keyword is ignored. The table below defines recom-

— AUTOSAR CONFIDENTIAL —

*cation Keyword*

{PREFIX}\_START\_SEC\_CODE[\_{codePeriod}][\_{safety}]

{PREFIX}\_STOP\_SEC\_CODE[\_{codePeriod}][\_{safety}]

For example: 100US, 400US, 1MS, 5MS, 10MS, 20MS, 100MS, 1S

{codePeriod} is the typical period time value and unit of the ExecutableEntitys in this MemorySection. The name part \_{codePeriod} is optional. Units are:

Please note that deviations from this typical period time are possible due to integration decisions (e.g. RTEEvent To Task Mapping). Further on in special modes of the ECU the code may be scheduled with a higher or lower period. The name part {\_safety} shall contain the safety integrity level with at most one of the strings QM, ASIL\_A, ASIL\_B, ASIL\_C, ASIL\_D. In case of QM the

The name part {\_coreScope} shall contain the core scope qualification with at most one of the strings GLOBAL, LOCAL. In case of GLOBAL the name part

In the related SwAddrMethod one option attribute shall describe the safety integrity level with the possible values {safetyQM, safetyAsilA, safetyAsilB, safetyAsilC, safetyAsilD}. In case of safetyQM the attribute may be omitted. In the related SwAddrMethod one option attribute shall describe the core scope qualification with at most one of the possible values {coreGlobal, core

{PREFIX}\_START\_SEC\_CALLOUT\_CODE[\_{safety}][\_{coreScope}] {PREFIX}\_STOP\_SEC\_CALLOUT\_CODE[\_{safety}][\_{coreScope}]

Document ID 128: AUTOSAR\_SWS\_MemoryMapping

Local}. In case of coreGlobal the attribute may be omitted.

**Table 7.10: Section Type CODE**

— AUTOSAR CONFIDENTIAL —

*Description* To be used for mapping code to application block, boot block, external flash

[\_{coreScope}]

[\_{coreScope}]

• US microseconds • MS milli second

name part may be omitted.

may be omitted.

-

• S second

etc.

*Syntax of Memory Allo-*

*Memory Section Type* CODE

*Section Initialization*

*Syntax of Memory Allo-*

*cation Keyword*

*Status* –

*Policy*

32 of 107

*cation Keyword*

*Description* To be used for mapping callouts of the BSW Modules which shall typically use

Local}. In case of coreGlobal the attribute may be omitted.

**Table 7.11: Section Type CALLOUT\_CODE**

*Description* To be used for code that shall go into fast code memory segments.

name part may be omitted.

may be omitted.

-

The name part {\_safety} shall contain the safety integrity level with at most one of the strings QM, ASIL\_A, ASIL\_B, ASIL\_C, ASIL\_D. In case of QM the

The name part {\_coreScope} shall contain the core scope qualification with at most one of the strings GLOBAL, LOCAL. In case of GLOBAL the name part

In the related SwAddrMethod one option attribute shall describe the safety integrity level with the possible values {safetyQM, safetyAsilA, safetyAsilB, safetyAsilC, safetyAsilD}. In case of safetyQM the attribute may be omitted. In the related SwAddrMethod one option attribute shall describe the core scope qualification with at most one of the possible values {coreGlobal, core

{PREFIX}\_START\_SEC\_CODE\_FAST[\_{safety}][\_{coreScope}] {PREFIX}\_STOP\_SEC\_CODE\_FAST[\_{safety}][\_{coreScope}]

The FAST sections should be used when the execution does not happen in a well defined period times but with the knowledge of high frequent access and /or high execution time. For example, a callback for a frequent notification. The name part {\_safety} shall contain the safety integrity level with at most one of the strings QM, ASIL\_A, ASIL\_B, ASIL\_C, ASIL\_D. In case of QM the

The name part {\_coreScope} shall contain the core scope qualification with at most one of the strings GLOBAL, LOCAL. In case of GLOBAL the name part

In the related SwAddrMethod one option attribute shall describe the safety integrity level with the possible values {safetyQM, safetyAsilA, safetyAsilB, safetyAsilC, safetyAsilD}. In case of safetyQM the attribute may be omitted. In the related SwAddrMethod one option attribute shall describe the core scope qualification with at most one of the possible values {coreGlobal, core

Document ID 128: AUTOSAR\_SWS\_MemoryMapping

Local}. In case of coreGlobal the attribute may be omitted.

**Table 7.12: Section Type CODE\_FAST**

— AUTOSAR CONFIDENTIAL —

the global linker settings for callouts.

name part may be omitted.

may be omitted.

-

*Memory Section Type* CODE

*Section Initialization*

*Syntax of Memory Allo-*

*Memory Section Type* CODE

*Section Initialization*

*Status* –

*Policy*

33 of 107

*cation Keyword*

*Status* –

*Policy*

{PREFIX}\_START\_SEC\_CODE\_SLOW[\_{safety}][\_{coreScope}] {PREFIX}\_STOP\_SEC\_CODE\_SLOW[\_{safety}][\_{coreScope}]

The SLOW sections should be used when the execution does not happen in a well defined period times but with the knowledge of low frequent access. For

The name part {\_safety} shall contain the safety integrity level with at most one of the strings QM, ASIL\_A, ASIL\_B, ASIL\_C, ASIL\_D. In case of QM the

The name part {\_coreScope} shall contain the core scope qualification with at most one of the strings GLOBAL, LOCAL. In case of GLOBAL the name part

In the related SwAddrMethod one option attribute shall describe the safety integrity level with the possible values {safetyQM, safetyAsilA, safetyAsilB, safetyAsilC, safetyAsilD}. In case of safetyQM the attribute may be omitted. In the related SwAddrMethod one option attribute shall describe the core scope qualification with at most one of the possible values {coreGlobal, core

Local}. In case of coreGlobal the attribute may be omitted.

**Table 7.13: Section Type CODE\_SLOW**

— AUTOSAR CONFIDENTIAL —

Document ID 128: AUTOSAR\_SWS\_MemoryMapping

*Description* To be used for code that shall go into slow code memory segments.

name part may be omitted.

may be omitted.

-

example, a callback in case of seldom error.

*Syntax of Memory Allo-*

*Memory Section Type* CODE

*Section Initialization*

*Status* –

*Policy*

34 of 107

*cation Keyword*

<span id="page-34-0"></span>**[SWS\_MemMap\_00003]** d Each AUTOSAR basic software module and software component shall wrap declaration and definition of code, variables and constants using the

3. Declaration/definition of code, variables or constants belonging to the specified

For code which is invariably implemented as inline function the wrapping with Memory Allocation Keywords is not required. c*[\(SRS\\_BSW\\_00006,](#page-13-1) [SRS\\_BSW\\_00306,](#page-14-0)*

The implementations of AUTOSAR basic software modules or AUTOSAR software components are not allowed to rely on an implicit assignment of objects to default sections because properties of default sections are platform and tool dependent. There-

For code which is implemented with the LOCAL\_INLINE macro of the "Compiler.h" the wrapping with Memory Allocation Keywords is required. In the case that the LOCAL\_INLINE is set to the inline keyword of the compiler the related Memory Allocation Keywords shall not define any linker section assignments or change the addressing behavior because this is already set by the environment of the calling function where the code is inlined. In the case that the LOCAL\_INLINE is set to empty the related Memory Allocation Keywords shall be configured like for regular code. For code which his implemented with the INLINE macro of the "Compiler.h" the wrapping with Memory Allocation Keywords is required at least for the code which is remaining if INLINE is set

Please note as well that in the Basic Software Module Description the [MemorySec](#page-88-0)[tion](#page-88-0) related to the used Memory Allocation Keywords has to document the usage of INLINE and LOCAL\_INLINE in the option attribute. For further information see [\[5\]](#page-8-6).

Additional option attribute values are predefined in document [\[4\]](#page-8-5),

The inclusion of the memory mapping header files within the code is a MISRA violation. As neither executable code nor symbols are included (only pragmas) this violation is

— AUTOSAR CONFIDENTIAL —

Document ID 128: AUTOSAR\_SWS\_MemoryMapping

1. Definition of start symbol for module memory section

4. Definition of stop symbol for module memory section

fore this style of code implementation is not platform independent.

2. Inclusion of the memory mapping header file

5. Inclusion of the memory mapping header file

*[SRS\\_BSW\\_00351,](#page-16-0) [SRS\\_BSW\\_00477\)](#page-20-2)*

following mechanism:

section

**Application hint:**

**Application hint:**

to empty.

35 of 107

[TPS\_SWCT\_01456].

an approved exception without side effects.

The start and stop symbols for section control are configured with section identifiers defined in the inclusion of memory mapping header file. For details on configuring

<span id="page-35-0"></span>**[SWS\_MemMap\_00018]** d Each AUTOSAR basic software module and software component shall support, for all C-objects, the configuration of the assignation to one of the memory types (code, variables and constants). c*[\(SRS\\_BSW\\_00306,](#page-14-0)*

**[SWS\_MemMap\_00023]** d Memory mapping header files shall not be included inside the body of a function. c*[\(SRS\\_BSW\\_00306,](#page-14-0) [SRS\\_BSW\\_00351,](#page-16-0) [SRS\\_BSW\\_00477\)](#page-20-2)*

The goal of this requirement is to support compiler which do not support #pragma inside the body of a function. To force a special memory mapping of a function's static

According [SWS\_BSW\_00135] an individual set of memory allocation keywords per callout function shall be used. This provides on one hand a high flexibility for the configuration of memory allocation. On the other hand this bears the risk of high configuration effort for the [MemMap](#page-55-4) module because all individual memory sections have to be configured for the MemMap header file generation. To ease the integration of such callout sections it is recommended that in the Basic Software Module Description all [MemorySection](#page-88-0)s which are describing callouts and which typically are treated with the same linker properties should refer to the identical [SwAddrMethod](#page-96-1). According the recommended memory sections in section [7.2.1.2](#page-30-0) "code sections" the [SwAddrMethod](#page-96-1)

— AUTOSAR CONFIDENTIAL —

Document ID 128: AUTOSAR\_SWS\_MemoryMapping

sections see " [Configuration specification"](#page-55-0).

<sup>1</sup> **#define** EEP\_START\_SEC\_VAR\_INIT\_16

<sup>4</sup> **static** uint16 EepRemainingBytes = 16; <sup>5</sup> **#define** EEP\_STOP\_SEC\_VAR\_INIT\_16

<sup>3</sup> **static** uint16 EepTimer = 100;

For example (BSW Module):

<sup>2</sup> **#include** "Eep\_MemMap.h"

<sup>6</sup> **#include** "Eep\_MemMap.h"

 **#define** Abc\_START\_SEC\_CODE **#include** "Abc\_MemMap.h" /\* --- Write a Code here \*/ **#define** Abc\_STOP\_SEC\_CODE **#include** "Abc\_MemMap.h"

<span id="page-35-1"></span>*[SRS\\_BSW\\_00351,](#page-16-0) [SRS\\_BSW\\_00477\)](#page-20-2)*

variable, this variable must be moved to file static scope.

defined by AUTOSAR would have the reference path:

/AUTOSAR\_MemMap/SwAddrMethods/CALLOUT\_CODE

**Application hint concerning callout sections:**

**Example 7.2**

**Example 7.3**

36 of 107

For example (SWC):

For instance:

**<MEMORY-SECTION>**

**</MEMORY-SECTION>**

<span id="page-36-0"></span>**7.2.2 Requirements on memory mapping header files**

as well the example [7.3.4](#page-50-0) [Callout sections](#page-50-0)

<span id="page-36-2"></span>*[SRS\\_BSW\\_00306,](#page-14-0) [SRS\\_BSW\\_00351\)](#page-16-0)*

Please note also [\[SWS\\_MemMap\\_00032\]](#page-11-5).

<span id="page-36-5"></span>Please note also [\[SWS\\_MemMap\\_00028\]](#page-11-4).

c*[\(SRS\\_BSW\\_00351\)](#page-16-0)*

37 of 107

**ADDRMETHOD-REF>**

**<SHORT-NAME>**COM\_SOMECALLOUT\_CODE**</SHORT-NAME> <SW-ADDRMETHOD-REF DEST=**"SW-ADDR-METHOD"**>**/

This enables the integrater either to configer all of the memory sections identical with the means of the [MemMapGenericMapping](#page-65-1) and additionally to handle the special cases individually with the means of the [MemMapSectionSpecificMapping](#page-67-1). See

<span id="page-36-1"></span>**[SWS\_MemMap\_00005]** d The memory mapping header files shall provide a mechanism to select different code, variable or constant sections by checking the definition of the module specific Memory Allocation Key Words for starting a section (see [\[SWS\\_MemMap\\_00038\]](#page-22-2)). Code, variables or constants declared after this selection shall be mapped to this section. c*[\(SRS\\_BSW\\_00328,](#page-15-0) [SRS\\_BSW\\_00006,](#page-13-1)*

**[SWS\_MemMap\_00026]** d Each BSW memory mapping header file shall support the Memory Allocation Keywords to start and to stop a section for each belonging [Memory-](#page-88-0)[Section](#page-88-0) defined in a [BswImplementation](#page-75-0) which is part of the input configuration.

<span id="page-36-3"></span>**[SWS\_MemMap\_00033]** d All [MemorySection](#page-88-0)s defined in a [BswImplementation](#page-75-0) belong to the {Mip}\_MemMap.h memory mapping header file if the [BswImplementa](#page-75-0)[tion](#page-75-0) does NOT contain a [DependencyOnArtifact](#page-80-0) as [requiredArtifact](#page-86-0).[De-](#page-80-0)

<span id="page-36-4"></span>**[SWS\_MemMap\_00034]** d All [MemorySection](#page-88-0) defined in a [BswImplementation](#page-75-0) belong to the memory mapping header file defined by the attribute [requiredArti](#page-86-0)[fact](#page-86-0).[artifactDescriptor](#page-80-1).[shortLabel](#page-83-0) if the [BswImplementation](#page-75-0) does contain exactly one [DependencyOnArtifact](#page-80-0) as [requiredArtifact](#page-86-0).[Dependency-](#page-80-0)

**[SWS\_MemMap\_00035]** d All [MemorySection](#page-88-0) defined in a [BswImplementation](#page-75-0) and associated with the identical [SectionNamePrefix](#page-96-0) belong to the memory mapping header file defined by the attribute [requiredArtifact](#page-86-0).[artifactDescrip](#page-80-1)[tor](#page-80-1).[shortLabel](#page-83-0) of the [DependencyOnArtifact](#page-80-0) which is referenced by the [Sec-](#page-96-0)

— AUTOSAR CONFIDENTIAL —

Document ID 128: AUTOSAR\_SWS\_MemoryMapping

[tionNamePrefix](#page-96-0) with a [implementedIn](#page-96-2) reference. c*[\(SRS\\_BSW\\_00351\)](#page-16-0)*

[pendencyOnArtifact](#page-80-0).[category](#page-84-0) = MEMMAP c*[\(SRS\\_BSW\\_00351\)](#page-16-0)*

[OnArtifact](#page-80-0).[category](#page-84-0) = MEMMAP c*[\(SRS\\_BSW\\_00351\)](#page-16-0)*

AUTOSAR\_MemMap/SwAddrMethods/CALLOUT\_CODE**</SW-**

In this case the if the BswImplementation may contain several [DependencyOnArti](#page-80-0)[fact](#page-80-0) as with [requiredArtifact](#page-86-0). [DependencyOnArtifact](#page-80-0).[category](#page-84-0) = MEMMAP This will be used to describe an ICC2 cluster with one [BswModuleDescription](#page-77-0).

<span id="page-37-2"></span>**[SWS\_MemMap\_00027]** d The software component type specific memory mapping header file {componentTypeName}\_MemMap.h shall support the Memory Allocation Keywords to start and to stop a section for each [MemorySection](#page-88-0) defined in a [SwcIm](#page-98-0)[plementation](#page-98-0) associated of this software component type. c*[\(SRS\\_BSW\\_00351\)](#page-16-0)*

<span id="page-37-0"></span>**[SWS\_MemMap\_00015]** d The selected section shall be activated, if the section macro is defined before include of the memory mapping header file. c*[\(SRS\\_BSW\\_00306,](#page-14-0)*

**[SWS\_MemMap\_00016]** d The selection of a section shall only influence the linker's behavior for one of the three different object types code, variables or constants con-

On one side the creation of combined sections (for instance code and constants) is not allowed. For the other side the set-up of the compiler / linker must be done in a way, that only the settings of the selected section type is changed. For instance the set-up of the code section shall not influence the configuration of the constant section and

<sup>6</sup> additional mappings of modules sections into project

<sup>19</sup> additional statements for switching the project sections

Those code or variables sections can be used for the allocation of objects from more

— AUTOSAR CONFIDENTIAL —

Document ID 128: AUTOSAR\_SWS\_MemoryMapping

Please note also [\[SWS\\_MemMap\\_00028\]](#page-11-4).

currently. c*[\(SRS\\_BSW\\_00306,](#page-14-0) [SRS\\_BSW\\_00351\)](#page-16-0)*

<sup>1</sup> **#ifdef** EEP\_START\_SEC\_VAR\_INIT\_16 <sup>2</sup> #undef EEP\_START\_SEC\_VAR\_INIT\_16 <sup>3</sup> #define START\_SECTION\_DATA\_INIT\_16

<sup>13</sup> **#ifdef** START\_SECTION\_DATA\_INIT\_16 <sup>14</sup> #pragma section data "sect\_data16" <sup>15</sup> #undef START\_SECTION\_DATA\_INIT\_16

<sup>16</sup> #undef MEMMAP\_ERROR

<span id="page-37-1"></span>*[SRS\\_BSW\\_00351\)](#page-16-0)*

**Application hint**:

other way around.

**Example 7.4**

<sup>4</sup> **#elif** <sup>5</sup> /\*

<sup>8</sup> \*/ <sup>9</sup> ... <sup>10</sup> **#endif**

<sup>17</sup> **#elif** <sup>18</sup> /\*

**Application hint**:

<sup>20</sup> \*/ <sup>21</sup> ... <sup>22</sup> **#endif**

38 of 107

11 12

<sup>7</sup> sections

c*[\(SRS\\_BSW\\_00006,](#page-13-1)*

Those code or variables sections can be used for the allocation of objects from different

**[SWS\_MemMap\_00006]** d The memory mapping header files shall provide a mechanism to deselect different code and variable sections by checking the definition of the module specific Memory Allocation Key Words for stopping a section (see

The selected section shall be deactivated if the section macro is defined before include of the memory mapping header file. Code or variables declared after this selection shall be mapped to an section collecting those inaccurate non-handled ob-

<span id="page-38-0"></span>module specific code or variable sections of one module.

jects from BSW Module or software component implementation.[1](#page-38-2)

<sup>6</sup> additional mappings of modules sections into project

<sup>22</sup> additional statements for switching the project sections

<span id="page-38-1"></span>**[SWS\_MemMap\_00007]** d The memory mapping header files shall check if they have been included with a valid memory mapping symbol and in a valid sequence (no START preceded by a START, no STOP without the corresponding START). This shall be done

<span id="page-38-2"></span><sup>1</sup>Since its error prone to determined expected properties for memory which is not explicitly handled by Memory Allocation Key Words usually those objects are treated in away to cause linker errors. The

— AUTOSAR CONFIDENTIAL —

Document ID 128: AUTOSAR\_SWS\_MemoryMapping

*[SRS\\_BSW\\_00306,](#page-14-0) [SRS\\_BSW\\_00437,](#page-19-0) [SRS\\_BSW\\_00351\)](#page-16-0)*

than one module.

**Example 7.5**

<sup>4</sup> **#elif** <sup>5</sup> /\*

<sup>8</sup> \*/ <sup>9</sup> ... <sup>10</sup> **#endif**

<sup>14</sup> ... 15

<sup>20</sup> **#elif** <sup>21</sup> /\*

<sup>23</sup> \*/ <sup>24</sup> **#endif**

**Example 7.6**

39 of 107

11 12

<sup>7</sup> sections

[\[SWS\\_MemMap\\_00038\]](#page-22-2)).

<sup>1</sup> **#ifdef** EEP\_STOP\_SEC\_CODE <sup>2</sup> #undef EEP\_STOP\_SEC\_CODE

<sup>3</sup> #define STOP\_SECTION\_COMMON\_CODE

<sup>13</sup> /\* additional module specific mappings \*/

<sup>16</sup> **#ifdef** STOP\_SECTION\_COMMON\_CODE <sup>17</sup> #pragma section code restore <sup>18</sup> #undef STOP\_SECTION\_COMMON\_CODE

by a preprocessor check. c*[\(SRS\\_BSW\\_00351\)](#page-16-0)*

default sections might be used to catch those non-handled objects.

<sup>19</sup> #undef MEMMAP\_ERROR

**#define** MEMMAP\_ERROR

 **#elif** STOP\_SECTION\_COMMON\_CODE #pragma section code restore #undef STOP\_SECTION\_COMMON\_CODE

#undef MEMMAP\_ERROR

ping a section. c*[\(SRS\\_BSW\\_00351\)](#page-16-0)*

 **#ifdef** EEP\_STOP\_SEC\_CODE #undef EEP\_STOP\_SEC\_CODE

**#define** MEMMAP\_ERROR

#pragma section ftext

#pragma section code text

#undef MEMMAP\_ERROR

#undef MEMMAP\_ERROR

**#elif** defined ...

**#ifdef** MEMMAP\_ERROR

mappings of modules sections into project sections and

<span id="page-39-0"></span>**[SWS\_MemMap\_00011]** d The memory mapping header files shall undefine the module or software component specific Memory Allocation Key Words for starting or stop-

<span id="page-39-1"></span>**[SWS\_MemMap\_00013]** d The memory mapping header files shall use if-else struc-

— AUTOSAR CONFIDENTIAL —

Document ID 128: AUTOSAR\_SWS\_MemoryMapping

statements for switching the project sections

#error "Eep\_MemMap.h, wrong pragma command"

tures to reduce the compilation effort. c*[\(SRS\\_BSW\\_00351\)](#page-16-0)*

/\* module and ECU specific section mappings \*/

**#if** defined START\_SECTION\_COMMON\_CODE

#undef START\_SECTION\_COMMON\_CODE

#undef START\_SECTION\_UNBANKED\_CODE

**#elif** defined START\_SECTION\_UNBANKED\_CODE

 /\*

 \*/ ...

**#endif**

**#endif**

**Example 7.7**

**Example 7.8**

For instance:

...

 ... 

40 of 107

**#endif**

CODE :SwAddrMethod

+memorySection

Document ID 128: AUTOSAR\_SWS\_MemoryMapping

CODE : MemorySection

sectionType = code

+swAddrmethod +swAddrmethod

Run1 : RunnableEntity

symbol = Run1

The examples in this section shall illustrate the relationship between the Basic Software Module Descriptions, Software Component Descriptions, the ECU configuration of the

The following example shows [ApplicationSwComponentType](#page-74-1) "MySwc" which contains in its [SwcInternalBehavior](#page-99-0) a [RunnableEntity](#page-91-1) "Run1". The [RunnableEn](#page-91-1)[tity](#page-91-1) "Run1" references the [SwAddrMethod](#page-96-1) "CODE" which [sectionType](#page-97-1) attribute is set to [code](#page-90-1). This expresses the request to allocate the [RunnableEntity](#page-91-1) code into

RTE contract relevant

MemMap relevant

**Figure 7.1: Example of [ApplicationSwComponentType](#page-74-1) with code section**

According the SWS RTE [\[7\]](#page-8-8) the Runnable Entity prototype in the Application Header

Runnable Entity prototype in Application Header File Rte\_MySwc.h according

— AUTOSAR CONFIDENTIAL —

+resourceConsumption

+runnable

MySwcResources : ResourceConsumption

Memory Mapping and the Memory Mapping header files.

<span id="page-40-0"></span>**7.3 Examples**

<span id="page-40-1"></span>**7.3.1 Code Section**

a code section with the name "CODE".

IB\_MySwc : SwcInternalBehavior

+behavior

+internalBehavior

**Example 7.9**

41 of 107

SWS\_Rte\_7194

Impl\_MySwc : SwcImplementation

File of the software component is emitted as:

<sup>1</sup> **#define** MySwc\_START\_SEC\_CODE

MySwc : ApplicationSwComponentType

<sup>2</sup> **#include** "MySwc\_MemMap.h"

<sup>6</sup> **#define** MySwc\_STOP\_SEC\_CODE <sup>7</sup> **#include** "MySwc\_MemMap.h"

be located to same [MemorySection](#page-88-0).

egy defined by [SwAddrMethod](#page-96-1) "CODE".

<sup>4</sup> FUNC(**void**, MySwc\_CODE) Run1 (**void**);

Please note that the same Memory Allocation Keywords have to be used for the function definition of "Run1" and all other functions of the Software Component which shall

The [SwcImplementation](#page-98-0) "Impl\_MySwc" associated with the [ApplicationSwCom](#page-74-1)[ponentType](#page-74-1) "MySwc" defines that it uses a [MemorySection](#page-88-0) named CODE. The [MemorySection](#page-88-0) "CODE" refers to [SwAddrMethod](#page-96-1) "CODE". This indicates that the module specific (abstract) memory section CODE share a common addressing strat-

— AUTOSAR CONFIDENTIAL —

Document ID 128: AUTOSAR\_SWS\_MemoryMapping

3

5

42 of 107

:EcucTextualParamValue value = #pragma section code "fls\_code" CR LF #pragma ....

definition = MemMapAddressingModeStart

Document ID 128: AUTOSAR\_SWS\_MemoryMapping

:EcucTextualParamValue value = #pragma section code "illegal" CR LF #pragma ....

+parameterValue

SWC / BSWM Description

**Figure 7.2: Example of [MemMap](#page-55-4) configuration for a code section**

— AUTOSAR CONFIDENTIAL —

CNF\_SEC\_CODE :EcucContainerValue definition = MemMapGenericMapping

+subContainer

43 of 107

CNF\_DEFAULT :EcucContainerValue definition = MemMapAllocation

lowerMultiplicity = 0 upperMultiplicity = 1

implementationConfigVariant = VariantPreCompile

A

+referenceValue

+referenceValue

A

+container +parameterValue

MemMap Ecuc Parameter Value Description

MemMap :EcucModuleDef

(from MemMap)

+definition

MemMap :EcucModuleConfigurationValues

+value

CODE\_INTERNAL :EcucContainerValue definition = MemMapAddressingModeSet

+subContainer

+container

CODE\_INTERNAL :EcucContainerValue definition = MemMapAddressingMode

:EcucReferenceValue definition = MemMapAddressingModeSelection

definition = MemMapAddressingModeStop

:EcucReferenceValue definition = EcucMemoryMappingSwAddrMethodRef

CODE :SwAddrMethod

sectionType = code

+value

With the means of the [MemMapGenericMapping](#page-65-1) "CNF\_SEC\_CODE" Memory Mapping is configured that all module specific (abstract) memory sections referring to [SwAddrMethod](#page-96-1) "CODE" are using the [MemMapAddressingModeSet](#page-56-1) "CODE\_INTERNAL". [MemMapAddressingModeSet](#page-56-1) "CODE\_INTERNAL" defines the proper statements to start and to stop the mapping of code to the specific linker sec-

With this information of the Memory Allocation Header for the Software Component

The following example shows [ApplicationSwComponentType](#page-74-1) "MySwc" which contains in its [SwcInternalBehavior](#page-99-0) two [VariableDataPrototype](#page-105-2)s "FooBar"

The [VariableDataPrototype](#page-105-2) "FooBar" references a [ImplementationDataType](#page-87-0) which is associated to a [SwBaseType](#page-97-2) defining [baseTypeSize](#page-74-2) = 8. This denotes a

The [VariableDataPrototype](#page-105-2) "EngSpd" references a [Implementation-](#page-87-0)[DataType](#page-87-0) which is associated to a [SwBaseType](#page-97-2) defining [baseTypeSize](#page-74-2) = 16. This

Both [VariableDataPrototype](#page-105-2)s references the [SwAddrMethod](#page-96-1) "VAR\_FAST\_INIT" which [sectionType](#page-97-1) attribute is set to "var" and the [memoryAllocationKeyword-](#page-96-3)

This denotes that the variables implementing the associated [VariableDataProto-](#page-105-2)

— AUTOSAR CONFIDENTIAL —

Document ID 128: AUTOSAR\_SWS\_MemoryMapping

[type](#page-105-2)s have to be sorted according their size into different [MemorySection](#page-88-0)s.

tions by the usage of the related Memory Allocation Keywords.

Header file MySwc\_MemMap.h according [\[SWS\\_MemMap\\_00022\]](#page-24-0)

can be generated like:

<sup>4</sup> **#pragma** ...

<sup>2</sup> **#ifdef** MySwc\_START\_SEC\_CODE <sup>3</sup> **#pragma** section\_code "fls\_code"

<sup>7</sup> **#ifdef** MySwc\_STOP\_SEC\_CODE <sup>8</sup> **#pragma** section\_code "illegal" <sup>9</sup> #undef MySwc\_STOP\_SEC\_CODE

<span id="page-43-0"></span>**7.3.2 Fast Variable Section**

and "EngSpd"'.

44 of 107

<sup>5</sup> #undef MySwc\_START\_SEC\_CODE

variable size of 8 bit for the data implementing "FooBar".

[Policy](#page-96-3) is set to [addrMethodShortNameAndAlignment](#page-88-1).

denotes a variable size of 16 bit for the data implementing "EngSpd".

**Example 7.10**

1

6

VAR\_FAST\_INIT :SwAddrMethod

memoryAllocationKeywordPolicy = AddrMethodShortNameAndAlignment

uint8 :ImplementationDataType

«atpVariation» :SwDataDefProps

+swAddrMethod +swAddrMethod

«atpVariation» :SwDataDefProps

+swDataDefProps

+baseType

uint8 :BaseType baseTypeSize = 8

uint16 :ImplementationDataType

+swDataDefProps

«atpVariation» :SwDataDefProps

«atpVariation» :SwDataDefProps

+swDataDefProps

+baseType

uint16 :BaseType baseTypeSize = 16

Document ID 128: AUTOSAR\_SWS\_MemoryMapping

SWC Description

FooBar : VariableDataPrototype

EngSpd : VariableDataPrototype

IB\_MySwc : SwcInternalBehavior

+internalBehavior

+explicitInterRunnableVariable

+implicitInterRunnableVariable

ables according their size and to allocate additional buffers.

Impl\_MySwc : SwcImplementation

+behavior

**[type](#page-105-2)s**

45 of 107

MySwc : ApplicationSwComponentType

sectionType = var

+swDataDefProps

+type

+type

**Figure 7.3: Example of [ApplicationSwComponentType](#page-74-1) with [VariableDataProto-](#page-105-2)**

Please note that in this example both [VariableDataPrototype](#page-105-2)s have to be implemented by RTE. The RTE again has to provide a BSW Module description defining the used [MemorySection](#page-88-0)s. Further on the RTE might allocate additional buffer for instance to implement implicit communication behavior. In this example the RTE uses four different [MemorySection](#page-88-0)s "VAR\_FAST\_INIT\_8", "VAR\_FAST\_INIT\_16"', "VAR\_FAST\_INIT\_TASK\_BUF\_8" and "VAR\_FAST\_INIT\_TASK\_BUF\_16" to sort vari-

— AUTOSAR CONFIDENTIAL —

sectionInitializationPolicy = init

> VAR\_FAST\_INIT\_8 : MemorySection

+swAddrmethod

VAR\_FAST\_INIT\_16 : MemorySection

VAR\_FAST\_INIT\_TASK\_BUF\_8 : MemorySection

VAR\_FAST\_INIT\_TASK\_BUF\_16 : MemorySection

alignment = 8

alignment = 16

alignment = 8

alignment = 16

Document ID 128: AUTOSAR\_SWS\_MemoryMapping

VAR\_FAST\_INIT :SwAddrMethod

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

All of these [MemorySection](#page-88-0)s are associated with the [SwAddrMethod](#page-96-1) "VAR\_FAST\_INIT" This indicates that the module specific (abstract) memory sections "VAR\_FAST\_INIT\_8", "VAR\_FAST\_INIT\_16", "VAR\_FAST\_INIT\_TASK\_BUF\_8" and "VAR\_FAST\_INIT\_TASK\_BUF\_16" share a common addressing strategy defined by

— AUTOSAR CONFIDENTIAL —

RTE\_xyz\_resources : ResourceConsumption

RTE : BswModuleDescription

RTE\_xyz : BswInternalBehavior

+internalBehavior

+behavior

46 of 107

RTE\_xyz : BswImplementation

[SwAddrMethod](#page-96-1) "VAR\_FAST\_INIT".

+resourceConsumption

:EcucTextualParamValue

:EcucTextualParamValue

:EcucTextualParamValue

definition = MemMapSupportedMemoryAllocationKeywordPolicy

Document ID 128: AUTOSAR\_SWS\_MemoryMapping

definition = MemMapSupportedSectionInitializationPolicy

value = AddrMethodShortNameAndAlignment

MemMap Ecuc Parameter Value Description

MemMap :EcucModuleDef

(from MemMap)

MemMap :EcucModuleConfigurationValues implementationConfigVariant = VariantPreCompile

+parameterValue

+parameterValue

+parameterValue

:EcucTextualParamValue value = #pragma section nearbss "data\_near\_fast\_8" CR LF #pragma section neardata "data\_near\_fast\_8" ....

:EcucTextualParamValue value = #pragma section nearbss "data\_near\_fast\_16" CR LF #pragma section neardata "data\_near\_fast\_16" ....

value = var

value = init

definition = MemMapSectionType

:EcucTextualParamValue value = #pragma section nearbss "illegal" CR LF #pragma section neardata "illegal" ....

:EcucTextualParamValue

:EcucTextualParamValue value = #pragma section nearbss "illegal" CR LF #pragma section neardata "illegal" ....

:EcucTextualParamValue

**Figure 7.5: Example of [MemMap](#page-55-4) configuration for a data section**

— AUTOSAR CONFIDENTIAL —

definition = MemMapAddressingModeStart

definition = MemMapAddressingModeStop

definition = MemMapAlignmentSelector

definition = MemMapAddressingModeStart

definition = MemMapAddressingModeStop

definition = MemMapAlignmentSelector

value = 8

value = 16

VAR\_NEAR\_INIT :EcucContainerValue

+container

+definition

VAR\_INIT\_NEAR\_8 :EcucContainerValue definition = MemMapAddressingMode

+subContainer

+parameterValue

+parameterValue

definition = MemMapAddressingModeSet

lowerMultiplicity = 0 upperMultiplicity = 1

VAR\_INIT\_NEAR\_16 :EcucContainerValue definition = MemMapAddressingMode

+parameterValue

+parameterValue

+parameterValue

+parameterValue

+subContainer

47 of 107

The ECU Configuration of Memory Mapping defines a [MemMapAddressingModeSet](#page-56-1) "VAR\_NEAR\_INIT" This supports the [sectionType](#page-97-1) = [var](#page-91-2), [sectionInitializa](#page-96-4)[tionPolicy](#page-96-4) = "INIT" and [memoryAllocationKeywordPolicy](#page-96-3) = [addrMethod-](#page-88-1)[ShortNameAndAlignment](#page-88-1). In this example [MemMapAddressingMode](#page-62-1)s are shown for the alignment 8 and 16 ([MemMapAlignmentSelector](#page-63-1) = 8 and [MemMapAlign-](#page-63-1)

MemMap Ecuc Parameter Value Description

VAR\_NEAR\_INIT :EcucContainerValue definition = MemMapAddressingModeSet

+container

:EcucReferenceValue definition = MemMapAddressingModeSelection

VAR\_FAR\_INIT :EcucContainerValue definition = MemMapAddressingModeSet

+value

:EcucReferenceValue definition = EcucMemoryMappingSwAddrMethodRef

VAR\_FAST\_INIT :SwAddrMethod

+value

Document ID 128: AUTOSAR\_SWS\_MemoryMapping

memoryAllocationKeywordPolicy = AddrMethodShortNameAndAlignment

SWC Description

**Figure 7.6: Example of [MemMap](#page-55-4) configuration for a [MemMapGenericMapping](#page-65-1)**

With the means of the [MemMapGenericMapping](#page-65-1) "CNF\_VAR\_FAST\_INIT" Memory Mapping is configured that all module specific (abstract) memory sections referring to [SwAddrMethod](#page-96-1) "VAR\_FAST\_INIT" are using the [MemMapAddressingModeSet](#page-56-1) "VAR\_NEAR\_INIT". [MemMapAddressingModeSet](#page-56-1) "VAR\_NEAR\_INIT" defines the proper statements to start and to stop the mapping of variables with different alignments (in this example 8 and 16) to the specific linker sections by the usage of the

— AUTOSAR CONFIDENTIAL —

sectionInitializationPolicy = init

sectionType = var

MemMap :EcucModuleConfigurationValues

(from MemMap)

+definition

MemMap :EcucModuleDef

[mentSelector](#page-63-1) = 16).

lowerMultiplicity = 0 upperMultiplicity = 1

implementationConfigVariant = VariantPreCompile

CNF\_VAR\_FAST\_INIT :EcucContainerValue definition = MemMapGenericMapping

related Memory Allocation Keywords.

48 of 107

+container

CNF\_DEFAULT :EcucContainerValue definition = MemMapAllocation <sup>A</sup>

A

+referenceValue

+referenceValue

+container +container

With this information of the Memory Allocation Header for the BSW can be generated

like:

**Example 7.11**

....

49 of 107

....

**#pragma** ...

....

**#pragma** ...

....

**#pragma** ...

**#pragma** ...

MemMap Header file Rte\_MemMap.h

**#ifdef** RTE\_START\_SEC\_VAR\_FAST\_INIT\_8

#undef RTE\_START\_SEC\_VAR\_FAST\_INIT\_8

#undef RTE\_STOP\_SEC\_VAR\_FAST\_INIT\_8

#undef RTE\_START\_SEC\_VAR\_FAST\_INIT\_16

#undef RTE\_STOP\_SEC\_VAR\_FAST\_INIT\_16

 **#ifdef** RTE\_START\_SEC\_VAR\_FAST\_INIT\_TASK\_BUF\_8 **#pragma** section nearbss "data\_near\_fast\_8" **#pragma** section neardata "data\_near\_fast\_8"

#undef RTE\_START\_SEC\_VAR\_FAST\_INIT\_TASK\_BUF\_8

#undef RTE\_STOP\_SEC\_VAR\_FAST\_INIT\_TASK\_BUF\_8

#undef RTE\_START\_SEC\_VAR\_FAST\_INIT\_TASK\_BUF\_16

#undef RTE\_STOP\_SEC\_VAR\_FAST\_INIT\_TASK\_BUF\_16

— AUTOSAR CONFIDENTIAL —

Document ID 128: AUTOSAR\_SWS\_MemoryMapping

**#ifdef** RTE\_STOP\_SEC\_VAR\_FAST\_INIT\_TASK\_BUF\_16

 **#ifdef** RTE\_START\_SEC\_VAR\_FAST\_INIT\_TASK\_BUF\_16 **#pragma** section nearbss "data\_near\_fast\_16" **#pragma** section neardata "data\_near\_fast\_16"

**#ifdef** RTE\_STOP\_SEC\_VAR\_FAST\_INIT\_TASK\_BUF\_8

**#ifdef** RTE\_STOP\_SEC\_VAR\_FAST\_INIT\_16

**#pragma** section\_code "illegal"

**#pragma** section\_code "illegal"

**#pragma** section\_code "illegal"

**#ifdef** RTE\_START\_SEC\_VAR\_FAST\_INIT\_16

 **#ifdef** RTE\_STOP\_SEC\_VAR\_FAST\_INIT\_8 **#pragma** section\_code "illegal"

 **#pragma** section nearbss "data\_near\_fast\_8" **#pragma** section neardata "data\_near\_fast\_8"

 **#pragma** section nearbss "data\_near\_fast\_16" **#pragma** section neardata "data\_near\_fast\_16"

NvM\_MainFunction : BswSchedulableEntity

NvM\_MainFunction : BswModuleEntry

+providedEntry +implementedEntry

NvM\_WriteBlock : BswModuleEntry

+providedEntry +implementedEntry

MemIf\_SetMode : BswModuleEntry

NvM\_WriteBlock : BswCalledEntity

+entity

+entity

+entity

+executableEntity

+executableEntity

+executableEntity

+providedEntry

MemIf\_SetMode : BswCalledEntity

+swAddrmethod

Document ID 128: AUTOSAR\_SWS\_MemoryMapping

+swAddrmethod

+swAddrMethod

+swAddrMethod

+swAddrMethod

CODE\_MEMIF : MemorySection symbol = CODE

CODE\_NVM : MemorySection symbol = CODE CODE :SwAddrMethod sectionType = code

+implementedEntry

NVM\_START\_SEC\_CODE NVM\_STOP\_SEC\_CODE

MEMIF\_START\_SEC\_CODE MEMIF\_STOP\_SEC\_CODE

<span id="page-49-0"></span>**7.3.3 Code Section in ICC2 cluster**

MEM :BswModuleDescription category = BSW\_CLUSTER

> MEM : BswInternalBehavior

+internalBehavior

MEM : BswImplementation

+behavior

MEM : ResourceConsumption

+resourceConsumption

50 of 107

Memory Allocation Keywords in the MemMap header file:

MemIf : BswSchedulerNamePrefix symbol = MemIf

MEMIF\_PART : SectionNamePrefix symbol = MEMIF

NVM\_PART : SectionNamePrefix symbol = NVM

+memorySection

**Figure 7.7: Example of BSW Module Description of an ICC2 cluster**

— AUTOSAR CONFIDENTIAL —

+memorySection

+prefix +sectionNamePrefix

+sectionNamePrefix +prefix

NvM : BswSchedulerNamePrefix symbol = NvM

+schedulerNamePrefix

+schedulerNamePrefix

+schedulerNamePrefix

+schedulerNamePrefix

+schedulerNamePrefix

The following Basic Software Module Description would result in the support of the

**Example 7.12**

<sup>2</sup> ...

<sup>4</sup> ...

<sup>6</sup> ...

51 of 107

MemMap Header file

<span id="page-50-0"></span>**7.3.4 Callout sections**

<sup>1</sup> **#ifdef** NVM\_START\_SEC\_CODE

<sup>3</sup> **#ifdef** NVM\_STOP\_SEC\_CODE

<sup>5</sup> **#ifdef** MEMIF\_START\_SEC\_CODE

<sup>7</sup> **#ifdef** MEMIF\_STOP\_SEC\_CODE

Memory Allocation Keywords in the MemMap header file:

The following Basic Software Module Description would result in the support of the

— AUTOSAR CONFIDENTIAL —

> CALLOUT\_CODE : SwAddrMethod sectionType = code

+value

:EcucReferenceValue definition = MemMapAddressingModeSelection

+swAddrMethod

+swAddrMethod

:EcucReferenceValue definition = EcucMemoryMappingSwAddrMethodRef

CODE\_INTERNAL :EcucContainerValue definition = MemMapAddressingMode

Document ID 128: AUTOSAR\_SWS\_MemoryMapping

+value

Com\_TxIpduCallout : BswModuleEntry

Bsw Module Description

+outgoingCallback

+outgoingCallback

Com\_RxIpduCallout : BswModuleEntry

COM\_TXIPDUCALLOUT\_CODE :MemorySection

COM\_RXIPDUCALLOUT\_CODE : MemorySection

MemMap Ecu Configuration Values

+referenceValue

**Figure 7.8: Example of description and configuration for callout code**

— AUTOSAR CONFIDENTIAL —

+subContainer

+referenceValue

COM :BswModuleDescription category = BSW\_MODULE

COM :BswInternalBehavior

+behavior

+internalBehavior

+resourceConsumption

COM : BswImplementation

COM : ResourceConsumption

> CNF\_SEC\_CALLOUT\_CODE : EcucContainerValue definition = MemMapGenericMapping

CODE\_INTERNAL :EcucContainerValue definition = MemMapAddressingModeSet

+container

**Example 7.13**

52 of 107

CNF\_DEFAULT :EcucContainerValue definition = MemMapAllocation

MemMap :EcucModuleConfigurationValues implementationConfigVariant = VariantPreCompile

+container

+subContainer

A

A

+memorySection

+memorySection

MemMap Header file

configure the [MemMap](#page-55-4) module.

<sup>2</sup> ...

<sup>4</sup> ...

<sup>6</sup> ...

53 of 107

<sup>1</sup> **#ifdef** COM\_START\_SEC\_COM\_TXIPDUCALLOUT\_CODE

<sup>3</sup> **#ifdef** COM\_STOP\_SEC\_COM\_TXIPDUCALLOUT\_CODE

<sup>5</sup> **#ifdef** COM\_START\_SEC\_COM\_RXIPDUCALLOUT\_CODE

<sup>7</sup> **#ifdef** COM\_STOP\_SEC\_COM\_RXIPDUCALLOUT\_CODE

Nevertheless both memory sections are implemented identical since both are referencing the identical [SwAddrMethod](#page-96-1) and the [MemMapGenericMapping](#page-65-1) is used to

— AUTOSAR CONFIDENTIAL —

<span id="page-53-0"></span>**8 API specification**

Not applicable.

54 of 107

— AUTOSAR CONFIDENTIAL —

<span id="page-54-0"></span>**9 Sequence diagrams**

Not applicable.

55 of 107

— AUTOSAR CONFIDENTIAL —

<span id="page-55-0"></span>**10 Configuration specification**

<span id="page-55-1"></span>**10.1 How to read this chapter**

SWS\_BSWGeneral [\[2\]](#page-8-3).

<span id="page-55-3"></span>**10.2.1 MemMap**

**Post-Build Variant**

**Supported Config**

**Included Containers**

[MemMapAddressingMode](#page-56-1)

**Support**

**Variants**

[Set](#page-56-1)

56 of 107

[MemMap](#page-55-4).

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification [section](#page-55-1) [10.1](#page-55-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-55-2) specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in

The following chapters summarize all configuration parameters. The detailed meanings

**Module Description** Configuration of the Memory Mapping and Compiler Abstraction

0..\* Defines a set of addressing modes which might apply

Document ID 128: AUTOSAR\_SWS\_MemoryMapping

to a SwAddrMethod.

— AUTOSAR CONFIDENTIAL —

VARIANT-PRE-COMPILE

intend to leave [section](#page-55-1) [10.1](#page-55-1) in the specification to guarantee comprehension.

Chapter [10.3](#page-69-0) specifies published information of the module [MemMap](#page-55-4).

<span id="page-55-2"></span>**10.2 Containers and configuration parameters**

of the parameters describe [chapter](#page-21-0) [7](#page-21-0) [Functional specification.](#page-21-0)

<span id="page-55-4"></span>module.

false

**Container Name Multiplicity Scope / Dependency**

**Module SWS Item** ECUC\_MemMap\_00001

**Module Name** MemMap

Software Component is implemented with which

(MemMapSectionSpecificMapping). If both are defined

the generic Compiler memclass which is global for all using modules, e.g. REGSPACE. The configures the

MemMapGenericCompilerMemClassSymbolImpl :

MemMapSectionSpecificMapping overrules the

0..\* The shortName of the container defines the name of

MemMapAddressingModeSet.

individual MemorySections

MemMapGenericMapping.

Compiler Abstraction.

EcucStringParamDef +container

+parameter

Document ID 128: AUTOSAR\_SWS\_MemoryMapping

MemMapAddressingModeSet : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

MemMapAllocation : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+container

<span id="page-56-0"></span>**10.2.2 MemMapAddressingModeSet**

**Configuration Parameters**

57 of 107

**SWS Item** [ECUC\_MemMap\_00002] **Container Name** MemMapAddressingModeSet

+container

MemMapGenericCompilerMemClass : EcucParamConfContainerDef

**Figure 10.1: Overview about MemMap**

— AUTOSAR CONFIDENTIAL —

lowerMultiplicity = 0 upperMultiplicity = \*

**Description** Defines a set of addressing modes which might apply to a

<span id="page-56-1"></span>SwAddrMethod.

for the same MemorySection the

This can either be specified for a set of MemorySections which refer to an identical SwAddrMethod (MemMapGenericMapping) or for

**Container Name Multiplicity Scope / Dependency**

[MemMapGenericCompiler](#page-68-1)

MemMap :EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

[MemClass](#page-68-1)

[MemMapAllocation](#page-63-2) 0..\* Defines which MemorySection of a BSW Module or a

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

— AUTOSAR CONFIDENTIAL —

Document ID 128: AUTOSAR\_SWS\_MemoryMapping

MemMapGenericMapping to this MemMapAddressingModeSet shall

**Parent Container** [MemMapAddressingModeSet](#page-56-1)

false

**Parent Container** [MemMapAddressingModeSet](#page-56-1)

**Type** EcucStringParamDef

**Scope / Dependency** scope: ECU

**Multiplicity** 0..\*

**Default Value**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

58 of 107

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

Document ID 128: AUTOSAR\_SWS\_MemoryMapping

**Name** MemMapSupportedMemoryAllocationKeywordPolicy [ECUC\_MemMap\_00017]

**Description** This constrains the usage of this addressing mode set for Generic

mapped via MemMapGenericMapping to this

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

— AUTOSAR CONFIDENTIAL —

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

MemMapSupportedMemoryAllocationKeywordPolicy's

The attribute MemoryAllocationKeywordPolicy of a swAddrMethod

MemMapAddressingModeSet shall be equal to one of the configured

Mappings to swAddrMethods.

KEYWORD\_POLICY\_AD DR\_METHOD\_SHORT\_N

MEMMAP\_ALLOCATION\_ KEYWORD\_POLICY\_AD DR\_METHOD\_SHORT\_N AME\_AND\_ALIGNMENT

**Parent Container** [MemMapAddressingModeSet](#page-56-1)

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

59 of 107

**Name** MemMapSupportedSectionInitializationPolicy

**Parent Container** [MemMapAddressingModeSet](#page-56-1)

[ECUC\_MemMap\_00008]

Mappings to swAddrMethods.

initialization of MemorySections.

specified value (initValue).

between power on resets.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

— AUTOSAR CONFIDENTIAL —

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

60 of 107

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

Document ID 128: AUTOSAR\_SWS\_MemoryMapping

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

**Parent Container** [MemMapAddressingModeSet](#page-56-1)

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

Document ID 128: AUTOSAR\_SWS\_MemoryMapping

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

section.

— AUTOSAR CONFIDENTIAL —

**Multiplicity** 0..\*

**Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Value Configuration**

**Included Containers**

[MemMapAddressing](#page-62-1)

**Scope / Dependency** scope: ECU

**Multiplicity**

**Multiplicity**

**Value**

**Class**

[Mode](#page-62-1)

61 of 107

> var code const calprm configData excludeFromFlash calibrationVariables varFast varNoInit varPowerOnInit calibrationOffline calibrationOnline userDefined

Software Component Template, BSW Module Description Template, Generic Structure Template

> «enumeration» AuxillaryObjects::MemorySectionType

«primitive» PrimitiveTypes:: SectionInitializationPolicyType

«primitive» PrimitiveTypes::Identifier + namePattern :String [0..1]

«enumeration» AuxillaryObjects:: MemoryAllocationKeywordPolicyType

addrMethodShortNameAndAlignment

addrMethodShortName

MemMapAddressingModeStart :EcucMultilineStringParamDef

MemMapAddressingModeStop :EcucMultilineStringParamDef

MemMapAlignmentSelector :EcucStringParamDef

regularExpression = [1-9][0-9]\*|0x[0-9a-f]\*|0[0-7]\*|0b[0-1]\*|UNSPECIFIED|UNKNOWN|BOOLEAN|PTR

«primitive» PrimitiveTypes::AlignmentType

tags

xml.xsd.pattern = [1-9][0-9]\*|0[xX][0-9a-fA-F]\*|0[bB][0-1]+|0[0-7]\*|UNSPECIFIED|UNKNOWN|BOOLEAN|PTR

Document ID 128: AUTOSAR\_SWS\_MemoryMapping

Generic Structure Template

upperMultiplicity = 1 lowerMultiplicity = 1

upperMultiplicity = 1 lowerMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

MemMapSupportedSectionType :EcucEnumerationParamDef

MemMapSupportedSectionInitializationPolicy : EcucStringParamDef

MemMapSupportedAddressingMethodOption : EcucStringParamDef

regularExpression = [a-zA-Z]([a-zA-Z0-9]|\_[a-zA-Z0-9])\*\_? MemMapSupportedMemoryAllocationKeywordPolicy : EcucEnumerationParamDef

> MemMapCompilerMemClassSymbolImpl : EcucStringParamDef

SWS Compiler Abstraction

upperMultiplicity = \* lowerMultiplicity = 0

upperMultiplicity = \* lowerMultiplicity = 0

upperMultiplicity = \* lowerMultiplicity = 0

upperMultiplicity = \* lowerMultiplicity = 0

upperMultiplicity = 1 lowerMultiplicity = 1

upperMultiplicity = \* lowerMultiplicity = 1

xml.xsd.type = string

xml.xsd.customType = ALIGNMENT-TYPE

**Figure 10.2: Overview about MemMapAddressingModeSet**

— AUTOSAR CONFIDENTIAL —

MemMapAddressingModeSet : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

MemMapAddressingMode : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

62 of 107

<span id="page-62-0"></span>**10.2.3 MemMapAddressingMode**

**Configuration Parameters**

**Multiplicity** 1

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default Value**

**Value**

**Class**

63 of 107

**Regular Expression Post-Build Variant**

**Value Configuration**

**Default Value**

**Value**

**Class**

**Regular Expression Post-Build Variant**

**Value Configuration**

**SWS Item** [ECUC\_MemMap\_00003] **Container Name** MemMapAddressingMode

**Parent Container** [MemMapAddressingMode](#page-62-1)

**Type** EcucMultilineStringParamDef

**Parent Container** [MemMapAddressingMode](#page-62-1)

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

— AUTOSAR CONFIDENTIAL —

Document ID 128: AUTOSAR\_SWS\_MemoryMapping

<span id="page-62-1"></span>implementing the start and the stop of a section.

**Pre-compile time** X All Variants

**Name** MemMapAlignmentSelector [ECUC\_MemMap\_00006]

and the stop of a section.

**Description** Defines a the alignments for which the MemMapAddressingMode

<span id="page-63-1"></span>applies. The to be used alignment is defined in the alignment attribute of the MemorySection. If the MemMapAlignmentSelector fits to alignment attribute of the MemorySection the set of #pragmas of the related MemMapAddressingMode shall be used to implement the start

Please note that the same MemMapAddressingMode can be applicable for several alignments, e.g. "8" bit and "UNSPECIFIED".

1]\*|UNSPECIFIED|UNKNOWN|BOOLEAN|PTR

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Description** Defines which MemorySection of a BSW Module or a Software

MemMapGenericMapping.

are defined for the same MemorySection the MemMapSectionSpecificMapping overrules the

— AUTOSAR CONFIDENTIAL —

<span id="page-63-2"></span>Component is implemented with which MemMapAddressingModeSet.

This can either be specified for a set of MemorySections which refer to

individual MemorySections (MemMapSectionSpecificMapping). If both

Document ID 128: AUTOSAR\_SWS\_MemoryMapping

an identical SwAddrMethod (MemMapGenericMapping) or for

**Parent Container** [MemMapAddressingMode](#page-62-1)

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

<span id="page-63-0"></span>**10.2.4 MemMapAllocation**

**Configuration Parameters**

64 of 107

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_MemMap\_00010]

**Container Name** MemMapAllocation

0..\* Defines which SwAddrMethod is implemented with which MemMapAddressingModeSet.

> The pragmas for the implementation of the MemorySelectorKeywords are taken from the

MemMapAddressingModeStop parameters of the MemMapAddressingModeSet for the individual

That this mapping becomes valid requires matching

MemMapSupportedSectionInitializationPolicy's and MemMapSupportedAddressingMethodOption's.

The MemMapGenericMapping applies only if it is not overruled by an MemMapSectionSpecificMapping

0..\* Defines which MemorySection of a BSW Module or a Software Component is implemented with which

> The pragmas for the implementation of the MemorySelectorKeywords are taken from the

MemMapAddressingModeStop parameters of the MemMapAddressingModeSet for the specific alignment

The MemMapSectionSpecificMapping precedes a mapping defined by MemMapGenericMapping.

Document ID 128: AUTOSAR\_SWS\_MemoryMapping

MemMapAddressingModeStart and

MemMapAddressingModeStart and

MemMapSupportedSectionType's,

MemMapAddressingModeSet.

of the MemorySection.

— AUTOSAR CONFIDENTIAL —

alignments.

**Included Containers**

[MemMapSectionSpecific](#page-67-1)

[Mapping](#page-67-1)

65 of 107

[MemMapGeneric](#page-65-1)

[Mapping](#page-65-1)

**Container Name Multiplicity Scope / Dependency**

Identifiable

ARElement AtpBlueprint AtpBlueprintable

+swAddrmethod 1

MemorySectionUsage::MemorySection

Document ID 128: AUTOSAR\_SWS\_MemoryMapping

destinationType = MEMORY-SECTION

AuxillaryObjects::SwAddrMethod + memoryAllocationKeywordPolicy :MemoryAllocationKeywordPolicyType [0..1]

> MemMapAddressingModeSetRef : EcucReferenceDef

MemMapMemorySectionRef : EcucForeignReferenceDef

MemMapAddressingModeSetRef : EcucReferenceDef

MemMapSwAddressMethodRef : EcucForeignReferenceDef

destinationType = SW-ADDR-METHOD

upperMultiplicity = 1 lowerMultiplicity = 1

upperMultiplicity = 1 lowerMultiplicity = 1

+ sectionInitializationPolicy :SectionInitializationPolicyType [0..1]

upperMultiplicity = 1 lowerMultiplicity = 1

upperMultiplicity = 1 lowerMultiplicity = 1

<span id="page-65-1"></span>+ alignment :AlignmentType [0..1] + memClassSymbol :CIdentifier [0..1] + option :Identifier [0..\*] + size :PositiveInteger [0..1] + symbol :Identifier [0..1]

+ option :Identifier [0..\*]

+reference

+reference

+reference

+reference

**Figure 10.3: Overview about MemMapAllocation**

— AUTOSAR CONFIDENTIAL —

+ sectionType :MemorySectionType [0..1]

MemMapAllocation : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

+subContainer

<span id="page-65-0"></span>**10.2.5 MemMapGenericMapping**

66 of 107

**SWS Item** [ECUC\_MemMap\_00011] **Container Name** MemMapGenericMapping

MemMapGenericMapping : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

MemMapSectionSpecificMapping : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**Description** Defines which SwAddrMethod is implemented with which MemMapAddressingModeSet.

MemMapSupportedSectionType's,

MemMapSectionSpecificMapping

**Name** MemMapAddressingModeSetRef [ECUC\_MemMap\_00012]

**Link time** – **Post-build time** –

**Name** MemMapSwAddressMethodRef [ECUC\_MemMap\_00013]

**Link time** – **Post-build time** –

**Description** Reference to the SwAddrMethod which applies to the MemMapGenericMapping.

**Type** Foreign reference to SW-ADDR-METHOD

false

MemMapGenericMapping.

**Type** Reference to MemMapAddressingModeSet

false

**Description** Reference to the MemMapAddressingModeSet which applies to the

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

— AUTOSAR CONFIDENTIAL —

Document ID 128: AUTOSAR\_SWS\_MemoryMapping

**Configuration Parameters**

**Multiplicity** 1

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Value**

**Class**

67 of 107

**Scope / Dependency** scope: ECU

**Scope / Dependency** scope: ECU

**Parent Container** [MemMapGenericMapping](#page-65-1)

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Parent Container** [MemMapGenericMapping](#page-65-1)

The pragmas for the implementation of the MemorySelectorKeywords

The MemMapGenericMapping applies only if it is not overruled by an

are taken from the MemMapAddressingModeStart and MemMapAddressingModeStop parameters of the

That this mapping becomes valid requires matching

MemMapSupportedSectionInitializationPolicy's and MemMapSupportedAddressingMethodOption's.

MemMapAddressingModeSet for the individual alignments.

<span id="page-67-0"></span>**10.2.6 MemMapSectionSpecificMapping**

**Configuration Parameters**

**Multiplicity** 1

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Value**

**Class**

68 of 107

**Scope / Dependency** scope: ECU

**Scope / Dependency** scope: ECU

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**SWS Item** [ECUC\_MemMap\_00014]

**Container Name** MemMapSectionSpecificMapping

**Parent Container** [MemMapSectionSpecificMapping](#page-67-1)

false

**Parent Container** [MemMapSectionSpecificMapping](#page-67-1)

false

**Type** Foreign reference to MEMORY-SECTION

**Type** Reference to MemMapAddressingModeSet

MemorySection.

MemMapGenericMapping.

**Name** MemMapAddressingModeSetRef [ECUC\_MemMap\_00015]

**Link time** – **Post-build time** –

**Name** MemMapMemorySectionRef [ECUC\_MemMap\_00016]

**Description** Reference to the MemorySection which applies to the

MemMapSectionSpecificMapping.

**Link time** – **Post-build time** –

**Description** Reference to the MemMapAddressingModeSet which applies to the MemMapModuleSectionSpecificMapping.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

— AUTOSAR CONFIDENTIAL —

Document ID 128: AUTOSAR\_SWS\_MemoryMapping

**Description** Defines which MemorySection of a BSW Module or a Software

<span id="page-67-1"></span>Component is implemented with which MemMapAddressingModeSet.

The pragmas for the implementation of the MemorySelectorKeywords

The MemMapSectionSpecificMapping precedes a mapping defined by

are taken from the MemMapAddressingModeStart and MemMapAddressingModeStop parameters of the

MemMapAddressingModeSet for the specific alignment of the

MemMapGenericCompilerMemClassSymbolImpl :

<span id="page-68-0"></span>**10.2.7 MemMapGenericCompilerMemClass**

**SWS Item** [ECUC\_MemMap\_00019]

**Configuration Parameters**

**Multiplicity** 1

**Default Value**

**Value**

**Class**

69 of 107

**Regular Expression Post-Build Variant**

**Value Configuration**

**No Included Containers**

MemMap :EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

**Container Name** MemMapGenericCompilerMemClass

**Parent Container** [MemMapGenericCompilerMemClass](#page-68-1)

false

+container

+container

**Type** EcucStringParamDef

**Scope / Dependency** scope: ECU

**Name** MemMapGenericCompilerMemClassSymbolImpl [ECUC\_MemMap\_00020]

**Description** The shortName of the container defines the name of the generic

**Description** Defines the implementation behind the generic MemClassSymbol and configures the Compiler Abstraction.

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

> MemMapAddressingModeSet : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

MemMapAllocation : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

MemMapGenericCompilerMemClass : EcucParamConfContainerDef

**Figure 10.4: Overview about MemMapGenericCompilerMemClass**

— AUTOSAR CONFIDENTIAL —

EcucStringParamDef +container

+parameter

Document ID 128: AUTOSAR\_SWS\_MemoryMapping

lowerMultiplicity = 0 upperMultiplicity = \*

<span id="page-68-1"></span>Compiler memclass which is global for all using modules, e.g. REGSPACE. The configures the Compiler Abstraction.

<span id="page-69-0"></span>**10.3 Published Information**

70 of 107

For details refer to the chapter 10.3 Published Information in SWS\_BSWGeneral [\[2\]](#page-8-3).

— AUTOSAR CONFIDENTIAL —

This chapter does not contain requirements. It just gives an overview to used keywords and their syntax within different compilers. This analysis is required for a correct and complete specification of methods and keywords and is based on the documents [\[8\]](#page-8-9),

Compiler analysis for starting/stopping a memory section for variables:

#pragma section {name} #pragma section {}

#pragma section {[name]}

Metrowerks, S12X #pragma DATA\_SEG (<Modif> <Name> | "DEFAULT")

#pragma combine mem=ctype #pragma align mem=atype

#pragma default\_attributes

atype is one of the following align types:

ctype is one of the following combine types:

— AUTOSAR CONFIDENTIAL —

Document ID 128: AUTOSAR\_SWS\_MemoryMapping

#pragma noclear

#pragma clear

B Byte alignment W Word alignment P Page alignment S Segment alignment C PEC addressable I IRAM addressable

L private ('Local')

P Public C Common G Global S Sysstack

71 of 107

<Modif>: Some of the following strings may be used:

Pragma shall be used in definition and declaration.

Non Initialized variables:

#pragma section []

SHORT, \_\_SHORT\_SEG, DIRECT, \_\_DIRECT\_SEG, NEAR, \_\_NEAR\_SEG, FAR, \_\_FAR\_SEG, DPAGE, \_\_DPAGE\_SEG, RPAGE, \_\_RPAGE\_SEG

<span id="page-70-0"></span>**11 Analysis**

[\[9\]](#page-8-10), [\[10\]](#page-8-11), [\[11\]](#page-8-12) and [\[12\]](#page-8-13).

<span id="page-70-1"></span>**11.1 Memory allocation of variables**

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

<span id="page-71-0"></span>**11.2 Memory allocation of constant variables**

PPAGE, \_\_PPAGE\_SEG, GPAGE, \_\_GPAGE\_SEG,

**Compiler Required syntax** Cosmic, S12X Initialized variables:

72 of 107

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

— AUTOSAR CONFIDENTIAL —

**Compiler Required syntax**

Tasking, ST10 #pragma class mem=name

B Byte alignment W Word alignment P Page alignment S Segment alignment C PEC addressable I IRAM addressable

L private ('Local')

GreenHills, V850 #pragma ghs section sect="name"

Section Keyword:

P Public C Common G Global S Sysstack U Usrstack

Tasking, TC1796 #pragma pack 0 / 2

73 of 107

#pragma align mem=atype #pragma combine mem=ctype #pragma default\_attributes

atype is one of the following align types:

ctype is one of the following combine types:

A address Absolute section AT constant address

#pragma for\_constant\_data\_use\_memory

[uninit\_name] [address\_mode] [access]

**Table 11.2: Memory allocation of constant variables**

— AUTOSAR CONFIDENTIAL —

Document ID 128: AUTOSAR\_SWS\_MemoryMapping

#pragma ghs section sect =default

Packing of structs. Shall be visible at type declaration

(decimal, octal or hexadecimal number)

#pragma section type "string"

rodata, rozdata, rosdata ADS, ST30 #pragma arm section [sort\_type[[=]"name"]] [,sort\_type="name"]\* sort\_type="rodata

Alignment control via key words: \_\_packed, \_\_align() DIABDATA, MPC5554 #pragma section class\_name [init\_name]

> #pragma section class\_name Pragma shall be used before declaration.

class\_name for constant variables:

CONST, SCONST, STRING

<span id="page-73-0"></span>**11.3 Memory allocation of code**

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

74 of 107

ADS, ST30 #pragma arm section [sort\_type[[=]"name"]] [,sort\_type="name"]\*

> #pragma section class\_name Pragma shall be used before declaration.

<Modif>: Some of the following strings may be used:

Pragma shall be used in definition and declaration.

ctype is one of the following combine types:

A address Absolute section AT constant address

#pragma ghs section sect =default

[uninit\_name] [address\_mode] [access]

**Table 11.3: Memory allocation of code**

— AUTOSAR CONFIDENTIAL —

<span id="page-74-0"></span>**A Referenced Meta Classes**

*Class* **ApplicationSwComponentType**

*Attribute Type Mul. Kind Note* – – – – –

*Class* **BaseTypeDirectDefinition** *Package* M2::MSR::AsamHdo::BaseTypes

*Base* ARObject, BaseTypeDefinition

BaseTypeEnco dingString

baseType Encoding

<span id="page-74-2"></span>baseType Size

maxBaseT ypeSize

memAlign ment

75 of 107

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

<span id="page-74-1"></span>**Tags:** atp.recommendedPackage=SwComponentTypes

PackageableElement, [Referrable,](#page-91-3) [SwComponentType](#page-97-0)

*Note* This BaseType is defined directly (as opposite to a derived BaseType)

*Note* The ApplicationSwComponentType is used to represent the application software.

*Base* ARElement, ARObject, AtomicSwComponentType, AtpBlueprint, AtpBlueprintable,

**Table A.1: ApplicationSwComponentType**

AtpClassifier, AtpType, CollectableElement, [Identifiable,](#page-83-1) MultilanguageReferrable,

1 attr This specifies, how an object of the current

**Tags:** xml.sequenceOffset=90

**Tags:** xml.sequenceOffset=70

**Tags:** xml.sequenceOffset=110

**Tags:** xml.sequenceOffset=100

**Tags:** atp.Status=obsolete xml.sequenceOffset=80

message sequence.

PositiveInteger 0..1 attr Describes the length of the data type specified in the container in bits.

PositiveInteger 0..1 attr Describes the maximum length of the BaseType in

byteOrder ByteOrderEnum 0..1 attr This attribute specifies the byte order of the base type.

bits.

PositiveInteger 0..1 attr This attribute describes the alignment of the

"unspecified".

— AUTOSAR CONFIDENTIAL —

BaseType is encoded, e.g. in an ECU within a

memory object in bits. E.g. "8" specifies, that the object in question is aligned to a byte while "32" specifies that it is aligned four byte. If the value is set to "0" the meaning shall be interpreted as

0..1 attr This attribute describes the declaration of such a

shortName: "MyUnsignedInt"

nativeDeclaration: "unsigned short"

typedef unsigned short MyUnsignedInt;

If the attribute is not defined the referring ImplementationDataTypes will not be generated

If a nativeDeclaration type is given it shall fulfill the characteristic given by basetypeEncoding and

This is required to ensure the consistent handling and interpretation by software components, RTE,

example

Results in

as a typedef by RTE.

COM and MCM systems.

**Tags:** xml.sequenceOffset=120

1 attr Version of the AUTOSAR Release on which this

defined by AUTOSAR.

implementation is based. The numbering contains three levels (major, minor, revision) which are

Document ID 128: AUTOSAR\_SWS\_MemoryMapping

baseTypeSize.

specification (BswModuleDescription and BswBehavior). It is possible to have several

<span id="page-75-0"></span>**Table A.2: BaseTypeDirectDefinition**

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswImplementation *Note* Contains the implementation specific information in addition to the generic

**Tags:** atp.recommendedPackage=BswImplementations *Base* ARElement, ARObject, CollectableElement, [Identifiable,](#page-83-1) [Implementation,](#page-85-0) MultilanguageReferrable, PackageableElement, [Referrable](#page-91-3)

different BswImplementations referring to the same BswBehavior.

— AUTOSAR CONFIDENTIAL —

BaseType with

base type in the native programming language, primarily in the Programming language C. This can then be used by a code generator to include the necessary declarations into a header file. For

*Attribute Type Mul. Kind Note*

NativeDeclarati onString

*Class* **BswImplementation**

arRelease Version

76 of 107

*Attribute Type Mul. Kind Note*

RevisionLabelSt

ring

nativeDecl aration

This relation is made as an association because • it follows the pattern of the SWCT

configuration values for this BswImplementation.

If the BswImplementation represents a cluster of

EcucModuleConfigurationValues element can be referred (at most one per module), otherwise at

configuration values for this module or module

specific API name is generated as follows:

<vendorApiInfix>\_<API name from SWS>.

implementer is 123 and the implementer chose a

This attribute is mandatory for all modules with upper multiplicity > 1. It shall not be used for

Document ID 128: AUTOSAR\_SWS\_MemoryMapping

E.g. assuming that the vendorId of the

modules with upper multiplicity =1.

See also SWS\_BSW\_00102.

— AUTOSAR CONFIDENTIAL —

vendorApiInfix of "v11r456" an API name Can\_Write defined in the SWS will translate to

<ModuleName>\_<vendorId>\_

Can\_123\_v11r456\_Write.

several times on a single ECU, SRS\_BSW\_00347 requires that the names of files, APIs, published parameters and memory allocation keywords are extended by the vendorId and a vendor specific name. This parameter is used to specify the vendor specific name. In total, the implementation

most one such element can be referred.

**Tags:** xml.roleWrapperElement=true

\* ref Reference to one or more sets of recommended

cluster.

Identifier 0..1 attr In driver modules which can be instantiated

• since ARElement cannot be splitted, but we want supply the implementation later, the BswImplementation is not aggregated in

1 ref The behavior of this implementation.

BswBehavior

\* ref Reference to the set of preconfigured (i.e. fixed)

several modules, more than one

*Attribute Type Mul. Kind Note*

[EcucModuleCo](#page-81-0) [nfigurationValue](#page-81-0)

[EcucModuleCo](#page-81-0) [nfigurationValue](#page-81-0)

behavior BswInternalBeh avior

[s](#page-81-0)

[s](#page-81-0)

preconfigur edConfigur ation

recommen dedConfig uration

<span id="page-76-0"></span>vendorApiI

nfix

77 of 107

• the vendor specific EcucModuleDef used in this BswImplementation if it represents a

BswImplementation if it represents a cluster

• several EcucModuleDefs used in this

• one or no EcucModuleDefs used in this BswImplementation if it represents a library

**Tags:** xml.roleWrapperElement=true

\* aggr Describes the dependency to another BSW

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=bswModuleDocumentation,

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=expectedEntry, variation

vh.latestBindingTime=preCompileTime

Document ID 128: AUTOSAR\_SWS\_MemoryMapping

module. Replacement of outgoingCallback /

0..1 aggr This adds a documentation to the BSW module.

single module

of modules

<span id="page-77-0"></span>**Table A.3: BswImplementation**

*Note* Root element for the description of a single BSW module or BSW cluster. In case it

*Base* ARElement, ARObject, AtpBlueprint, AtpBlueprintable, AtpClassifier, AtpFeature, Atp StructureElement, CollectableElement, [Identifiable,](#page-83-1) MultilanguageReferrable,

**Tags:** atp.recommendedPackage=BswModuleDescriptions

describes a BSW module, the short name of this element equals the name of the

module.

Point.shortLabel

xml.sequenceOffset=20

variationPoint.shortLabel

\* ref Indicates an entry which is required by this

xml.sequenceOffset=6

requiredEntry.

Point.shortLabel

— AUTOSAR CONFIDENTIAL —

*Attribute Type Mul. Kind Note*

*Class* **BswModuleDescription**

BSW module.

BswModuleDep

SwComponentD ocumentation

BswModuleEntr

y

endency

EcucModuleDef \* ref Reference to

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswOverview

PackageableElement, [Referrable](#page-91-3)

*Attribute Type Mul. Kind Note*

vendorSpe cificModule

bswModul eDepende ncy

bswModul eDocumen tation

expectedE ntry

78 of 107

Def

\* ref Specifies an entry provided by this module which

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

\* aggr The various BswInternalBehaviors associated with

Replacement of providedEntry /

expectedCallback.

Point.shortLabel

«atpSplitable».

moduleId PositiveInteger 0..1 attr Refers to the BSW Module Identifier defined by

chosen.

Scheduler.

Point.shortLabel

Point.shortLabel

— AUTOSAR CONFIDENTIAL —

xml.sequenceOffset=55

xml.sequenceOffset=45

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=shortName xml.sequenceOffset=65

**Tags:** xml.sequenceOffset=5

and will be connected to the

\* aggr Specifies that this module provides a client server

module via the configuration of the BSW

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

\* aggr Specifies a data prototype provided by this module in order to be read from another partition or core.The providedData is declared locally to this context and will be connected to the requiredData

> of another or the same module via the configuration of the BSW Scheduler.

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

Document ID 128: AUTOSAR\_SWS\_MemoryMapping

can be called by other modules. This includes "main" functions, interrupt routines, and callbacks.

**Tags:** atp.Splitkey=implementedEntry, variation

a BswModuleDescription can be distributed over several physical files. Therefore the aggregation is

the AUTOSAR standard. For non-standardized modules, a proprietary identifier can be optionally

entry which can be called from another parition or core.This entry is declared locally to this context

requiredClientServerEntry of another or the same

*Attribute Type Mul. Kind Note*

BswModuleEntr

BswInternalBeh

BswModuleClie ntServerEntry

[VariableDataPr](#page-105-2)

[ototype](#page-105-2)

avior

y

implement edEntry

internalBe havior

providedCli entServerE

providedD ata

79 of 107

ntry

\* aggr A set of modes which is owned and provided by

EcuAbstractionSwComponentType or ComplexDeviceDriverSwComponentType.

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

EcuAbstractionSwComponentType or ComplexDeviceDriverSwComponentType.

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

entry which can be implemented on another parition or core.This entry is declared locally to this context and will be connected to the

module via the configuration of the BSW

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

in oder to be provided from another partition or core.The requiredData is declared locally to this context and will be connected to the providedData

\* aggr Specifies a data prototype required by this module

of another or the same module via the configuration of the BswScheduler.

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

Document ID 128: AUTOSAR\_SWS\_MemoryMapping

providedClientServerEntry of another or the same

\* aggr Specifies that this module requires a client server

be connected to the requiredTriggers of other modules or clusters via the configuration of the BswScheduler. It can also be synchronized with Triggers provided via ports by an associated

ports by an associated ServiceSwComponentType,

Point.shortLabel

Trigger \* aggr A Trigger released by this module or cluster. It can

Point.shortLabel

Scheduler.

Point.shortLabel

Point.shortLabel

— AUTOSAR CONFIDENTIAL —

xml.sequenceOffset=60

xml.sequenceOffset=50

xml.sequenceOffset=35

xml.sequenceOffset=25

ServiceSwComponentType,

this module or cluster. It can be connected to the requiredModeGroups of other modules or clusters via the configuration of the BswScheduler. It can also be synchronized with modes provided via

*Attribute Type Mul. Kind Note*

ModeDeclaratio nGroupPrototyp

BswModuleClie ntServerEntry

[VariableDataPr](#page-105-2)

[ototype](#page-105-2)

e

providedM odeGroup

releasedTri gger

requiredCli entServerE

requiredDa

ta

80 of 107

ntry

\* aggr Specifies that this module or cluster depends on a

certain mode group. The requiredModeGroup is local to this context and will be connected to the providedModeGroup of another module or cluster

an external trigger.This requiredTrigger is declared locally to this context and will be connected to the providedTrigger of another module or cluster via

via the configuration of the BswScheduler.

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

the configuration of the BswScheduler.

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

Point.shortLabel

Trigger \* aggr Specifies that this module or cluster reacts upon

Point.shortLabel

<span id="page-80-0"></span>**Table A.4: BswModuleDescription**

**Table A.5: DependencyOnArtifact**

— AUTOSAR CONFIDENTIAL —

*Package* M2::AUTOSARTemplates::CommonStructure::Implementation *Note* Dependency on the existence of another artifact, e.g. a library. *Base* ARObject, [Identifiable,](#page-83-1) MultilanguageReferrable, [Referrable](#page-91-3)

xml.sequenceOffset=40

1 aggr The specified artifact needs to exist.

1..\* attr Specification for which process step(s) this dependency is required.

Document ID 128: AUTOSAR\_SWS\_MemoryMapping

xml.sequenceOffset=30

*Attribute Type Mul. Kind Note*

ModeDeclaratio nGroupPrototyp

*Class* **DependencyOnArtifact**

*Attribute Type Mul. Kind Note*

AutosarEnginee ringObject

usage DependencyUs

ageEnum

e

requiredM odeGroup

requiredTri gger

<span id="page-80-1"></span>artifactDes criptor

81 of 107

*Class* **EcucModuleConfigurationValues**

has two different roles:

BSW module vendor.

*Package* M2::AUTOSARTemplates::ECUCDescriptionTemplate

by the implementation and cannot be changed.

definition EcucModuleDef 1 ref Reference to the definition of this

<span id="page-81-0"></span>the RTE and ECU Infrastructure.

fill parameters with initial values.

PackageableElement, [Referrable](#page-91-3)

*Attribute Type Mul. Kind Note*

RevisionLabelSt

EcucConfigurati onVariantEnum

ring

container EcucContainerV alue

ecucDefEd ition

implement ationConfi gVariant

82 of 107

*Note* Head of the configuration of one Module. A Module can be a BSW module as well as

These two EcucModuleConfigurationValues are used when the base

**Tags:** atp.recommendedPackage=EcucModuleConfigurationValuess *Base* ARElement, ARObject, CollectableElement, [Identifiable,](#page-83-1) MultilanguageReferrable,

As part of the BSW module description, the EcucModuleConfigurationValues element

The preconfiguredConfiguration contains values for those parameters which are fixed

EcucModuleConfigurationValues (as part of the base ECU configuration) is created to

1..\* aggr Aggregates all containers that belong to this

atpVariation: [RS\_ECUC\_00078]

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=definition, shortName,

EcucModuleConfigurationValues element. Typically, this is a vendor specific module

Parameter definition to which this values conform

For the Definition of ModuleDef ECUC Parameters the AdminData shall be used to express the semantic changes. The compatibility rules

between the definition and value revision labels is

provides. If this element is not used in a particular

recommendedConfiguration) then the value must be one of VariantPreCompile, VariantLinkTime,

Document ID 128: AUTOSAR\_SWS\_MemoryMapping

EcucModuleConfigurationValues element

role (e.g. preconfiguredConfiguration or

module configuration.

variationPoint.shortLabel vh.latestBindingTime=postBuild

xml.sequenceOffset=10

**Tags:** xml.sequenceOffset=-10

up to the module's vendor.

1 attr Specifies the kind of deliverable this

VariantPostBuild.

— AUTOSAR CONFIDENTIAL —

1 attr This is the version info of the ModuleDef ECUC

configuration.

to / are based on.

The recommendedConfiguration contains parameter values recommended by the

0..1 ref Referencing the BSW module description, which

published information.

<span id="page-82-0"></span>**Table A.6: EcucModuleConfigurationValues**

this EcucModuleConfigurationValues element is configuring. This is optional because the

EcucModuleConfigurationValues element is also used to configure the ECU infrastructure (memory map) or Application SW-Cs. However in case the EcucModuleConfigurationValues are used to configure the module, the reference is mandatory in order to fetch module specific "common"

Configuration that is relevant for the ECU configured with that ECU Configuration

software modules that are present on this ECU.

**Tags:** vh.latestBindingTime=preCompileTime

Document ID 128: AUTOSAR\_SWS\_MemoryMapping

1..\* ref References to the configuration of individual

atpVariation: [RS\_ECUC\_0079]

**Stereotypes:** atpVariation

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::ECUCDescriptionTemplate

PackageableElement, [Referrable](#page-91-3)

*Attribute Type Mul. Kind Note*

*Note* This represents the anchor point of the ECU configuration description.

**Tags:** atp.recommendedPackage=EcucValueCollections

ecuExtract System 1 ref Represents the extract of the System

*Base* ARElement, ARObject, CollectableElement, [Identifiable,](#page-83-1) MultilanguageReferrable,

Description.

**Table A.7: EcucValueCollection**

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Engineering

*Note* This class specifies an engineering object. Usually such an object is represented by a

— AUTOSAR CONFIDENTIAL —

file artifact. The properties of engineering object are such that the artifact can be

[BswImplementa](#page-75-0)

[tion](#page-75-0)

*Class* **EcucValueCollection**

ecucValue [EcucModuleCo](#page-81-0)

[s](#page-81-0)

[nfigurationValue](#page-81-0)

*Class* **EngineeringObject (abstract)**

found by querying an ASAM catalog file.

*Attribute Type Mul. Kind Note*

The engineering object is uniquely identified by domain+category+shortLabel+revisionLabel.

Object

*Base* ARObject

83 of 107

<span id="page-82-1"></span>moduleDe scription

the development cycle. Categories are such as

Further roles need to be defined via Methodology.

object is stored. This allows to indicate various

engineering objects. The domain may segregate companies, as well as automotive domains. Details need to be defined by the Methodology.

Attribute is optional to support a default domain.

Note that it is modeled as NameToken and not as

Document ID 128: AUTOSAR\_SWS\_MemoryMapping

Identifier since in ASAM-CC it is also a

segments in the repository keeping the

• SWSRC for source code • SWOBJ for object code • SWHDR for a C-header file

**Tags:** xml.sequenceOffset=20

**Tags:** xml.sequenceOffset=40

\* attr This is a revision label denoting a particular version of the engineering object.

**Tags:** xml.sequenceOffset=30

**Tags:** xml.sequenceOffset=10

*Attribute Type Mul. Kind Note*

revisionLa

RevisionLabelSt

ring

*Class* **Identifiable (abstract)**

contain Identifiables.

*Attribute Type Mul. Kind Note*

*Base* ARObject, MultilanguageReferrable, [Referrable](#page-91-3)

bel

84 of 107

category NameToken 1 attr This denotes the role of the engineering object in

domain NameToken 0..1 attr This denotes the domain in which the engineering

<span id="page-83-0"></span>shortLabel NameToken 1 attr This is the short name of the engineering object.

<span id="page-83-1"></span>**Table A.8: EngineeringObject**

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable *Note* Instances of this class can be referred to by their identifier (within the namespace

— AUTOSAR CONFIDENTIAL —

NameToken.

borders). In addition to this, Identifiables are objects which contribute significantly to the overall structure of an AUTOSAR description. In particular, Identifiables might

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

Document ID 128: AUTOSAR\_SWS\_MemoryMapping

applicability of constraints.

identifiable object.

0..1 aggr This represents a general but brief (one

object in question.

"introduction".

<span id="page-84-0"></span>category CategoryString 0..1 attr The category is a keyword that specializes the

adminData AdminData 0..1 aggr This represents the administrative data for the

annotation Annotation \* aggr Possibility to provide additional notes while

notes.

— AUTOSAR CONFIDENTIAL —

*Attribute Type Mul. Kind Note*

OverviewParagr

Documentation

Block

desc MultiLanguage

introductio

n

85 of 107

aph

globally unique identifier for an instance of a meta-class. The values of this attribute should be globally unique strings prefixed by the type of identifier. For example, to include a DCE UUID as defined by The Open Group, the UUID would be preceded by "DCE:". The values of this attribute may be used to support merging of different AUTOSAR models. The form of the UUID (Universally Unique Identifier) is taken from a standard defined by the Open Group (was Open Software Foundation). This standard is widely used, including by Microsoft for COM (GUIDs) and by many companies for DCE, which is based on CORBA. The method for generating these 128-bit

IDs is published in the standard and the

DCE is assumed. An example is

0..1 ref A manifest specifying the intended build actions

implementation has been released

\* aggr Relates to an artifact that will be generated during the integration of this Implementation by an associated generator tool. Note that this is an optional information since it might not always be in the scope of a single module or component to

**Tags:** vh.latestBindingTime=preCompileTime

Document ID 128: AUTOSAR\_SWS\_MemoryMapping

**Stereotypes:** atpVariation

provide this information.

**Stereotypes:** atpVariation

Code 1..\* aggr Specifies the provided implementation code.

— AUTOSAR CONFIDENTIAL —

for the software delivered with this implementation.

**Tags:** vh.latestBindingTime=codeGenerationTime

**Tags:** xml.attribute=true

<span id="page-85-0"></span>**Table A.9: Identifiable**

*Package* M2::AUTOSARTemplates::CommonStructure::Implementation

PackageableElement, [Referrable](#page-91-3)

*Attribute Type Mul. Kind Note*

*Note* Description of an implementation a single software component or module.

compiler Compiler \* aggr Specifies the compiler for which this

*Base* ARElement, ARObject, CollectableElement, [Identifiable,](#page-83-1) MultilanguageReferrable,

effectiveness and uniqueness of the IDs is not in practice disputed. If the id namespace is omitted,

"DCE:2fac1234-31f8-11b4-a222-08002b34c003". The uuid attribute has no semantic meaning for an AUTOSAR model and there is no requirement for AUTOSAR tools to manage the timestamp.

*Attribute Type Mul. Kind Note*

*Class* **Implementation (abstract)**

BuildActionMani

[DependencyOn](#page-80-0)

[Artifact](#page-80-0)

fest

buildAction Manifest

codeDescri

generated Artifact

86 of 107

ptor

uuid String 0..1 attr The purpose of this attribute is to provide a

*Attribute Type Mul. Kind Note*

Programmingla nguageEnum

[DependencyOn](#page-80-0)

[DependencyOn](#page-80-0)

ResourceConsu

SwcBswMappin

[Artifact](#page-80-0)

mption

swVersion RevisionLabelSt ring

g

[Artifact](#page-80-0)

programmi ngLanguag

<span id="page-86-0"></span>requiredArt ifact

requiredGe neratorToo

resourceC onsumptio

swcBswMa pping

usedCode Generator

87 of 107

l

n

e

hwElement HwElement \* ref The hardware elements (e.g. the processor)

mcSupport McSupportData 0..1 aggr The measurement & calibration support data

linker Linker \* aggr Specifies the linker for which this implementation

required for this implementation.

namely at code generation time.

1 attr Programming language the implementation was

\* aggr Specifies that this Implementation depends on the

implementation might cause different

\* aggr Relates this Implementation to a generator tool in

**Stereotypes:** atpVariation

**Stereotypes:** atpVariation

1 aggr All static and dynamic resources for each

ResourceConsumption class.

1 attr Software version of this implementation. The

0..1 ref This allows a mapping between an SWC and a BSW behavior to be attached to an

AUTOSAR vendor list

patch), its values are vendor specific.

implementation description (for AUTOSAR Service, ECU Abstraction and Complex Driver Components). It is up to the methodology to define whether this reference has to be set for the

Swc- or BswImplementtion or for both.

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=shortName

existance of another artifact (e.g. a library). This aggregation of DependencyOnArtifact is subject to variability with the purpose to support variability in the implementations. Different algorithms in the

dependencies, e.g. the number of used libraries.

**Tags:** vh.latestBindingTime=preCompileTime

order to generate additional artifacts during

**Tags:** vh.latestBindingTime=preCompileTime

numbering contains three levels (like major, minor,

Document ID 128: AUTOSAR\_SWS\_MemoryMapping

implementation are described within the

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=mcSupport

created in.

integration.

String 0..1 attr Optional: code generator used.

<span id="page-86-1"></span>vendorId PositiveInteger 1 attr Vendor ID of this Implementation according to the

— AUTOSAR CONFIDENTIAL —

belonging to this implementation. The aggregtion is «atpSplitable» because in case of an already exisiting BSW Implementation model, this description will be added later in the process,

has been released.

*Attribute Type Mul. Kind Note*

correspond to a typedef in C-code.

PackageableElement, [Referrable](#page-91-3)

*Attribute Type Mul. Kind Note*

*Enumeration* **MemoryAllocationKeywordPolicyType** *Package* M2::MSR::DataDictionary::AuxillaryObjects

**Tags:** atp.EnumerationValue=0

Implementation DataTypeEleme

nt

*Literal Description*

*Class* **ImplementationDataType**

dynamicAr raySizePro

subElemen t (ordered)

symbolPro

typeEmitte

addrMethod ShortName

88 of 107

ps

r

file

<span id="page-87-0"></span>**Table A.10: Implementation**

AutosarDataType, CollectableElement, [Identifiable,](#page-83-1) MultilanguageReferrable,

String 0..1 attr Specifies the profile which the array will follow in

data type.

SymbolProps 0..1 aggr This represents the SymbolProps for the

**Table A.11: ImplementationDataType**

*Note* Enumeration to specify the name pattern of the Memory Allocation Keyword.

NameToken 0..1 attr This attribute is used to control which part of the

<span id="page-87-1"></span>type definitions.

The MemorySection shortNames of referring MemorySections and therefore the belonging Memory Allocation Keywords in the code are build with the shortName of

the SwAddrMethod. This is the default value if the attribute does not exist.

— AUTOSAR CONFIDENTIAL —

The aggregation of

**Stereotypes:** atpVariation

ImplementationDataType.

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=shortName

case this data type is a variable size array.

ImplementionDataTypeElement is subject to variability with the purpose to support the conditional existence of elements inside a

ImplementationDataType representing a structure.

**Tags:** vh.latestBindingTime=preCompileTime

AUTOSAR toolchain is supposed to trigger data

Document ID 128: AUTOSAR\_SWS\_MemoryMapping

\* aggr Specifies an element of an array, struct, or union

*Package* M2::AUTOSARTemplates::CommonStructure::ImplementationDataTypes *Note* Describes a reusable data type on the implementation level. This will typically

**Tags:** atp.recommendedPackage=ImplementationDataTypes *Base* ARElement, ARObject, AtpBlueprint, AtpBlueprintable, AtpClassifier, AtpType,

The MemorySection shortNames of referring MemorySections and therefore the belonging Memory Allocation Keywords in the code are build with the shortName of

Thereby the alignment postfix needs to be consistent with the alignment attribute of

the SwAddrMethod and a variable alignment postfix.

<span id="page-88-0"></span>**Table A.12: MemoryAllocationKeywordPolicyType**

*Package* M2::AUTOSARTemplates::CommonStructure::ResourceConsumption::Memory

*Note* Provides a description of an abstract memory section used in the Implementation for

Description of the RTE shall contain the corresponding MemorySections.

The attribute "symbol" (if symbol is missing: "shortName") defines the module or component specific section name used in the code. For details see the document "Specification of Memory Mapping". Typically the section name is build according the

<SwAddrMethod shortName>[\_<further specialization nominator>][\_<alignment>]

• **[<SwAddrMethod shortName>]** is the shortName of the referenced

SwAddrMethod is set to addrMethodShortNameAndAlignment

MemorySection used to Implement the code of RunnableEntitys and

referred SwAddrMethod to conform to the generated RTE header files.

alignment AlignmentType 0..1 attr The attribute describes the alignment of objects

— AUTOSAR CONFIDENTIAL —

• **[\_<further specialization nominator>]** is an optional infix to indicate the

specialization in the case that several MemorySections for different purpose of the same Implementation Description referring to the same or equally named

• **[\_<alignment>]** is the alignment attributes value and is only applicable in the case that the memoryAllocationKeywordPolicy value of the referenced

BswSchedulableEntitys shall have a symbol (if missing: shortName) identical to the

In addition to the section name described above, a prefix is used in the corresponding macro code in order to define a name space. This prefix is by default given by the shortName of the BswModuleDescription resp. the SwComponentType. It can be

within this memory section.

Document ID 128: AUTOSAR\_SWS\_MemoryMapping

code or data. It shall be declared by the Implementation Description of the module or component, which actually allocates the memory in its code. This means in case of data prototypes which are allocated by the RTE, that the generated Implementation

the related MemorySection.

**Tags:** atp.EnumerationValue=1

<span id="page-88-1"></span>addrMethod ShortName AndAlignment

*Class* **MemorySection**

SectionUsage

pattern:

where

SwAddrMethod

SwAddrMethods.

superseded by the prefix attribute.

*Attribute Type Mul. Kind Note*

89 of 107

*Base* ARObject, [Identifiable,](#page-83-1) MultilanguageReferrable, [Referrable](#page-91-3)

\* ref Reference to the ExecutableEntitites located in

CIdentifier 0..1 attr Defines a specific symbol in order to generate the

supersedes the usage of

MemorySection. See also

SWS\_COMPILER\_00040.

each other):

of the caller. See

0..1 ref The prefix used to set the memory section's

details.

— AUTOSAR CONFIDENTIAL —

size PositiveInteger 0..1 attr The size in bytes of the section.

option Identifier \* attr This attribute introduces the ability to specify

this section. This allows to locate different ExecutableEntitities in different sections even if the associated SwAddrmethod is the same.

This is applicable to code sections only.

compiler abstraction "memclass" code for this MemorySection. The existence of this attribute

swAddrmethod.shortName for this purpose.

The complete name of the "memclass" preprocessor symbol is constructed as <prefix>\_<memClassSymbol> where prefix is defined in the same way as for the enclosing

AUTOSAR\_SWS\_CompilerAbstraction

further intended properties of this MemorySection. The following two values are standardized (to be used for code sections only and exclusively to

• INLINE - The code section is declared with the compiler abstraction macro INLINE.

• LOCAL\_INLINE - The code section is declared with the compiler abstraction

In both cases (INLINE and LOCAL\_INLINE) the inline expansion depends on the compiler specific implementation of these macros. Depending on this, the code section either corresponds to an actual section in memory or is put into the section

AUTOSAR\_SWS\_CompilerAbstraction for more

namespace in the code. The existence of a prefix element supersedes rules for a default prefix (such as the BswModuleDescription's

shortName). This allows the user to define several name spaces for memory sections within the scope of one module, cluster or SWC.

Document ID 128: AUTOSAR\_SWS\_MemoryMapping

macro LOCAL\_INLINE

*Attribute Type Mul. Kind Note*

ExecutableEntit

y

prefix [SectionNamePr](#page-96-0) [efix](#page-96-0)

90 of 107

executable Entity

memClass Symbol

(abstract) memory section is part of an overall SwAddrMethod, referred by the upstream declarations (e.g. calibration parameters, data element prototypes, code entities) which share a common addressing strategy. This can be evaluated for the ECU configuration of the build

This association shall always be declared by the Implementation description of the module or component, which allocates the memory in its code. This means in case of data prototypes which are allocated by the RTE, that the software components only declare the grouping of its data prototypes to SwAddrMethods, and the generated Implementation Description of the RTE actually

description. By using this attribute for code generation (instead of the shortName) it is

MemorySections having the same name - e.g.

Document ID 128: AUTOSAR\_SWS\_MemoryMapping

possible to define several different

symbol = CODE - but using different

[SwAddrMethod](#page-96-1) 1 ref This association indicates that this module specific

support.

<span id="page-90-0"></span>symbol Identifier 0..1 attr Defines the section name as explained in the main

<span id="page-90-2"></span>**Table A.13: MemorySection**

*Note* Enumeration to specify the essential nature of the data which can be allocated in a

<span id="page-90-1"></span>code To be used for mapping code to application block, boot block, external flash etc.

configData Constants with attributes that show that they reside in one segment for module

— AUTOSAR CONFIDENTIAL —

common memory class by the means of the AUTOSAR Memory Mapping.

This memory section is reserved for "virtual variables" that are computed by an MCD system during a measurement session but do not exist in the ECU memory.

sets up this association.

sectionNamePrefixes.

*Attribute Type Mul. Kind Note*

*Enumeration* **MemorySectionType**

*Literal Description*

calibration Variables

91 of 107

*Package* M2::MSR::DataDictionary::AuxillaryObjects

**Tags:** atp.EnumerationValue=2

**Tags:** atp.EnumerationValue=3

**Tags:** atp.EnumerationValue=4

**Tags:** atp.EnumerationValue=5

**Tags:** atp.EnumerationValue=6

const To be used for global or static constants.

configuration.

calprm To be used for calibratable constants of ECU-functions.

swAddrmet

hod

object. It needs to be unique within its context and is intended for humans but even more for technical

**Tags:** xml.enforceMinMultiplicity=true;

composed of several shortNameFragments.

\* aggr This specifies how the Referrable.shortName is

**Tags:** xml.sequenceOffset=-90

\* aggr This represents the formal definition of a an argument to a RunnableEntity.

Document ID 128: AUTOSAR\_SWS\_MemoryMapping

xml.sequenceOffset=-100

This memory section is reserved for "virtual parameters" that are taken for computing the values of so-called dependent parameter of an MCD system. Dependent Parameters that are not at the same time "virtual parameters" are

Virtual parameters, on the other hand, are not allocated in the ECU memory. Virtual parameters exist in the ECU Hex file for the purpose of being considered (for computing the values of dependent parameters) during an offline-calibration

<span id="page-91-2"></span>var To be used for global or static variables. The expected initialization is specified with

<span id="page-91-3"></span>**Table A.14: MemorySectionType**

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

<span id="page-91-0"></span>shortName Identifier 1 attr This specifies an identifying shortName for the

<span id="page-91-1"></span>**Table A.15: Referrable**

RunnableEntities are for instance set up to respond to data reception or operation

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior *Note* A RunnableEntity represents the smallest code-fragment that is provided by an AtomicSwComponentType and are executed under control of the RTE.

*Base* ARObject, AtpClassifier, AtpFeature, AtpStructureElement, ExecutableEntity,

— AUTOSAR CONFIDENTIAL —

[Identifiable,](#page-83-1) MultilanguageReferrable, [Referrable](#page-91-3)

reference.

*Note* Instances of this class can be referred to by their identifier (while adhering to

allocated in the ECU memory.

**Tags:** atp.EnumerationValue=7

**Tags:** atp.EnumerationValue=9

the attribute sectionInitializationPolicy.

session.

*Class* **Referrable (abstract)**

*Base* ARObject

shortName Fragment

argument (ordered)

92 of 107

namespace borders).

ShortNameFrag

invocation on a server.

*Attribute Type Mul. Kind Note*

RunnableEntity Argument

ment

*Class* **RunnableEntity**

*Attribute Type Mul. Kind Note*

excludeFrom

Flash

\* aggr The server call result point admits a runnable to

The aggregation of

Point.shortLabel

Boolean 1 attr If the value of this attribute is set to "true" the

VariableAccess \* aggr RunnableEntity has implicit read access to

implementation.

Point.shortLabel

Point.shortLabel

— AUTOSAR CONFIDENTIAL —

VariableAccess \* aggr RunnableEntity has explicit read access to

fetch the result of an asynchronous server call.

AsynchronousServerCallResultPoint is subject to

PortPrototypes and the variant existence of server

variability with the purpose to support the conditional existence of client server

call result points in the implementation.

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

enclosing RunnableEntity can be invoked concurrently (even for one instance of the corresponding AtomicSwComponentType). This

implies that it is the responsibility of the

value of this attribute is set to "false".

nv data of a nv data PortPrototype.

implementation of the RunnableEntity to take care of this form of concurrency. Note that the default

dataElement of a sender-receiver PortPrototype or

The aggregation of dataReadAccess is subject to

dataElement of a sender-receiver PortPrototype or nv data of a nv data PortPrototype. The result is passed back to the application by means of an

The aggregation of dataReceivePointByArgument is subject to variability with the purpose to support the conditional existence of sender receiver PortPrototype or the variant existence of data

Document ID 128: AUTOSAR\_SWS\_MemoryMapping

variability with the purpose to support the conditional existence of sender receiver ports or the variant existence of dataReadAccess in the

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

argument in the function signature.

receive points in the implementation.

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

*Attribute Type Mul. Kind Note*

AsynchronousS erverCallResult

Point

asynchron ousServer CallResult Point

canBeInvo kedConcur rently

dataReadA ccess

dataReceiv ePointByAr gument

93 of 107

dataElement of a sender-receiver PortPrototype or

The result is passed back to the application by means of the return value. The aggregation of dataReceivePointByValue is subject to variability with the purpose to support the conditional existence of sender receiver ports or the variant

nv data of a nv data PortPrototype.

existence of data receive points in the

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

nv data of a nv data PortPrototype.

send points in the implementation.

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

nv data of a nv data PortPrototype.

dataElement of a sender-receiver PortPrototype or

The aggregation of dataWriteAccess is subject to

variability with the purpose to support the conditional existence of sender receiver ports or the variant existence of dataWriteAccess in the

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=externalTriggeringPoint,

vh.latestBindingTime=preCompileTime

subject to variability with the purpose to support the conditional existence of trigger ports or the variant existence of external triggering points in

Document ID 128: AUTOSAR\_SWS\_MemoryMapping

\* aggr The aggregation of ExternalTriggeringPoint is

dataElement of a sender-receiver PortPrototype or

The aggregation of dataSendPoint is subject to variability with the purpose to support the conditional existence of sender receiver PortPrototype or the variant existence of data

*Attribute Type Mul. Kind Note*

VariableAccess \* aggr RunnableEntity has explicit read access to

implementation.

Point.shortLabel

Point.shortLabel

implementation.

Point.shortLabel

the implementation.

— AUTOSAR CONFIDENTIAL —

variationPoint.shortLabel

VariableAccess \* aggr RunnableEntity has implicit write access to

VariableAccess \* aggr RunnableEntity has explicit write access to

dataReceiv ePointByV alue

dataSendP

dataWriteA ccess

externalTri ggeringPoi ExternalTriggeri

ngPoint

nt

94 of 107

oint

\* aggr The aggregation of InternalTriggeringPoint is

the implementation.

Point.shortLabel

implementation.

Point.shortLabel

implementation.

Point.shortLabel

implementation.

Point.shortLabel

— AUTOSAR CONFIDENTIAL —

subject to variability with the purpose to support the variant existence of internal triggering points in

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

existence of mode access points in the

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

existence of mode switch points in the

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

RunnableEntity needs read only access to a ParameterDataPrototype which may either be

variability with the purpose to support the conditional existence of parameter ports and component local parameters as well as the variant existence of ParameterAccess (points) in the

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

Document ID 128: AUTOSAR\_SWS\_MemoryMapping

The aggregation of ParameterAccess is subject to

\* aggr The presence of a ParameterAccess implies that a

local or within a PortPrototype.

\* aggr The runnable has a mode switch point. The

aggregation of ModeAccessPoint is subject to variability with the purpose to support the

conditional existence of mode ports or the variant

**Tags:** atp.Splitkey=modeAccessPoint, variation

aggregation of ModeSwitchPoint is subject to variability with the purpose to support the

conditional existence of mode ports or the variant

\* aggr The runnable has a mode access point. The

*Attribute Type Mul. Kind Note*

InternalTriggerin

ModeAccessPoi

ModeSwitchPoi

ParameterAcce

gPoint

nt

nt

ss

internalTrig geringPoin

modeAcce ssPoint

modeSwitc hPoint

parameter Access

95 of 107

t

VariableAccess \* aggr The presence of a readLocalVariable implies that

conditional existence of

implementation.

Point.shortLabel

Point.shortLabel

contract phase.

VariableAccess \* aggr The presence of a writtenLocalVariable implies

symbol CIdentifier 1 attr The symbol describing this RunnableEntity's entry

waitPoint WaitPoint \* aggr The WaitPoint associated with the RunnableEntity.

ServerCallPoint \* aggr The RunnableEntity has a ServerCallPoint. The

a RunnableEntity needs read access to a VariableDataPrototype in the role of implicitInterRunnableVariable or explicitInterRunnableVariable.

variability with the purpose to support the

explicitInterRunnableVariable or the variant existence of readLocalVariable (points) in the

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

call points in the implementation.

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

point. This is considered the API of the

VariableDataPrototype in the role of implicitInterRunnableVariable or explicitInterRunnableVariable.

implicitInterRunnableVariable and

explicitInterRunnableVariable or the variant existence of writtenLocalVariable (points) in the

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

Document ID 128: AUTOSAR\_SWS\_MemoryMapping

conditional existence of

implementation.

Point.shortLabel

**Table A.16: RunnableEntity**

— AUTOSAR CONFIDENTIAL —

RunnableEntity and is required during the RTE

that a RunnableEntity needs write access to a

The aggregation of writtenLocalVariable is subject to variability with the purpose to support the

aggregation of ServerCallPoint is subject to variability with the purpose to support the conditional existence of client server

PortPrototypes or the variant existence of server

implicitInterRunnableVariable and

The aggregation of readLocalVariable is subject to

*Attribute Type Mul. Kind Note*

readLocal Variable

serverCall Point

writtenLoc alVariable

96 of 107

*Class* **SectionNamePrefix**

<span id="page-96-2"></span>implement edIn

<span id="page-96-3"></span>memoryAll ocationKey wordPolicy

<span id="page-96-4"></span>sectionIniti alizationPo

licy

97 of 107

<span id="page-96-0"></span>SectionUsage

[DependencyOn](#page-80-0)

[Artifact](#page-80-0)

*Class* **SwAddrMethod**

the source code of the using module.

*Base* ARObject, ImplementationProps, [Referrable](#page-91-3) *Attribute Type Mul. Kind Note*

*Package* M2::MSR::DataDictionary::AuxillaryObjects

*Attribute Type Mul. Kind Note*

[MemoryAllocati](#page-87-1) [onKeywordPolic](#page-87-1)

SectionInitializat ionPolicyType

[yType](#page-87-1)

*Package* M2::AUTOSARTemplates::CommonStructure::ResourceConsumption::Memory

*Note* A prefix to be used for generated code artifacts defining a memory section name in

prefix.

<span id="page-96-1"></span>**Table A.17: SectionNamePrefix**

*Note* Used to assign a common addressing method, e.g. common memory section, to data

[Identifiable,](#page-83-1) MultilanguageReferrable, PackageableElement, [Referrable](#page-91-3)

option Identifier \* attr This attribute introduces the ability to specify

**Tags:** atp.recommendedPackage=SwAddrMethods

*Base* ARElement, ARObject, AtpBlueprint, AtpBlueprintable, CollectableElement,

shortName).

or code objects. These objects could actually live in different modules or components.

0..1 attr Enumeration to specify the name pattern of the Memory Allocation Keyword.

further intended properties of the MemorySection

These properties are handled as to be selected. The intended options are mentioned in the list.

In the Memory Mapping configuration, this option

variables (inclusive those which are implementing VariableDataPrototypes). Therefore this is an implementation constraint for initialization code of BSW modules (especially RTE) as well as the start-up code which initializes the memory segment to which the AutosarDataPrototypes referring to the SwAddrMethod's are later on

If the attribute is not defined it has the identical

Document ID 128: AUTOSAR\_SWS\_MemoryMapping

semantic as the attribute value "INIT"

in with the related objects shall be placed.

list is used to determine an appropriate

MemMapAddressingModeSet.

0..1 attr Specifies the expected initialization of the

mapped.

— AUTOSAR CONFIDENTIAL —

0..1 ref Optional reference that allows to Indicate the code

artifact (header file) containing the preprocessor implementation of memory sections with this

The usage of this link supersedes the usage of a memory mapping header with the default name (derived from the BswModuleDescription's

0..1 attr Defines the type of memory sections which can be associated with this addresssing method.

<span id="page-97-2"></span>**Table A.18: SwAddrMethod**

*Note* This meta-class represents a base type used within ECU software.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Base* ARElement, ARObject, AtpBlueprint, AtpBlueprintable, BaseType, Collectable

*Base* ARElement, ARObject, AtpBlueprint, AtpBlueprintable, AtpClassifier, AtpType,

port PortPrototype \* aggr The PortPrototypes through which this

portGroup PortGroup \* aggr A port group being part of this component.

— AUTOSAR CONFIDENTIAL —

Element, [Identifiable,](#page-83-1) MultilanguageReferrable, PackageableElement, [Referrable](#page-91-3)

CollectableElement, [Identifiable,](#page-83-1) MultilanguageReferrable, PackageableElement,

\* aggr This represents the collection of

SwComponentType.

Point.shortLabel

Point.shortLabel

**Stereotypes:** atpVariation

ConsistencyNeeds owned by the enclosing

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

SwComponentType can communicate.

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

**Tags:** vh.latestBindingTime=preCompileTime

Document ID 128: AUTOSAR\_SWS\_MemoryMapping

The aggregation of PortPrototype is subject to variability with the purpose to support the conditional existence of PortPrototypes.

<span id="page-97-0"></span>**Table A.19: SwBaseType**

**Tags:** atp.recommendedPackage=BaseTypes

*Attribute Type Mul. Kind Note*

[MemorySection](#page-90-2)

*Package* M2::MSR::AsamHdo::BaseTypes

*Class* **SwComponentType (abstract)**

[Referrable](#page-91-3)

ds

ConsistencyNee

consistenc yNeeds

98 of 107

*Attribute Type Mul. Kind Note* – – – – –

*Note* Base class for AUTOSAR software components.

*Attribute Type Mul. Kind Note*

[Type](#page-90-2)

*Class* **SwBaseType**

<span id="page-97-1"></span>sectionTyp

e

0..1 aggr This adds a documentation to the SwComponentType.

variationPoint.shortLabel

xml.sequenceOffset=-10

unitGroup UnitGroup \* ref This allows for the specification of which

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcImplementation

**Tags:** atp.recommendedPackage=SwcImplementations *Base* ARElement, ARObject, CollectableElement, [Identifiable,](#page-83-1) [Implementation,](#page-85-0) MultilanguageReferrable, PackageableElement, [Referrable](#page-91-3)

with respect to the usage in application software.

<span id="page-98-0"></span>**Table A.20: SwComponentType**

*Note* This meta-class represents a specialization of the general Implementation meta-class

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

UnitGroups are relevant in the context of

referencing SwComponentType.

1 ref The internal behavior implemented by this

\* aggr Allows a definition of the size of the per-instance

this case PerInstanceMemory.

**Stereotypes:** atpVariation

String 0..1 attr Identify a specific RTE vendor. This information is

general not possible.

**Table A.21: SwcImplementation**

— AUTOSAR CONFIDENTIAL —

memory for this implementation. The aggregation of PerInstanceMemorySize is subject to variability with the purpose to support variability in the software components implementations. Typically different algorithms in the implementation are requiring different number of memory objects, in

**Tags:** vh.latestBindingTime=preCompileTime

potentially important at the time of integrating (in particular: linking) the application code with the RTE. The semantics is that (if the association exists) the corresponding code has been created to fit to the vendor-mode RTE provided by this specific vendor. Attempting to integrate the code with another RTE generated in vendor mode is in

Document ID 128: AUTOSAR\_SWS\_MemoryMapping

Implementation.

**Tags:** atp.Splitkey=swComponentDocumentation,

*Attribute Type Mul. Kind Note*

*Attribute Type Mul. Kind Note*

PerInstanceMe morySize

SwComponentD ocumentation

*Class* **SwcImplementation**

behavior [SwcInternalBeh](#page-99-0) [avior](#page-99-0)

perInstanc eMemoryS

requiredRT EVendor

99 of 107

ize

swCompon entDocum entation

*Class* **SwcInternalBehavior**

arTypedPe rInstanceM emory

exclusiveA reaPolicy

100 of 107

SwcExclusiveAr

eaPolicy

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior

and the RTEEvents they respond to.

*Attribute Type Mul. Kind Note*

[VariableDataPr](#page-105-2)

[ototype](#page-105-2)

Behavior, MultilanguageReferrable, [Referrable](#page-91-3)

*Note* The SwcInternalBehavior of an AtomicSwComponentType describes the relevant

*Base* ARObject, AtpClassifier, AtpFeature, AtpStructureElement, [Identifiable,](#page-83-1) Internal

<span id="page-99-0"></span>aspects of the software-component with respect to the RTE, i.e. the RunnableEntities

SW-component.

permanent blocks.

of memory objects.

Point.shortLabel

Point.shortLabel

apply.

— AUTOSAR CONFIDENTIAL —

SwcInternalBehavior.

event RTEEvent \* aggr This is a RTEEvent specified for the particular

\* aggr Defines an AUTOSAR typed memory-block that

This is typically only useful if

needs to be available for each instance of the

supportsMultipleInstantiation is set to "true" or if the component defines NVRAM access via

The aggregation of arTypedPerInstanceMemory is subject to variability with the purpose to support

implementations. Typically different algorithms in the implementation are requiring different number

variability in the software component's

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

The aggregation of RTEEvent is subject to variability with the purpose to support the conditional existence of RTE events. Note: the number of RTE events might vary due to the conditional existence of PortPrototypes using DataReceivedEvents or due to different

scheduling needs of algorithms.

\* aggr Options how to generate the ExclusiveArea

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=exclusiveAreaPolicy vh.latestBindingTime=preCompileTime

related APIs. When no SwcExclusiveAreaPolicy is specified for an ExclusiveArea the default values

establishing communication among runnables of the same component. The aggregation of explicitInterRunnableVariable is subject to

variability with the purpose to support variability in the software components implementations.

Typically different algorithms in the implementation are requiring different number of memory objects.

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

stopping and restarting. The corresponding AtomicSwComponentType may either not support stop and restart, or support only stop, or support

establishing communication among runnables of the same component. The aggregation of implicitInterRunnableVariable is subject to

variability with the purpose to support variability in the software components implementations.

Typically different algorithms in the implementation are requiring different number of memory objects.

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

**Tags:** atp.Splitkey=includedDataTypeSet

**Tags:** atp.Splitkey=includedModeDeclaration

Document ID 128: AUTOSAR\_SWS\_MemoryMapping

\* aggr The includedDataTypeSet is used by a software component for its implementation.

**Stereotypes:** atpSplitable

\* aggr This aggregation represents the included ModeDeclarationGroups

**Stereotypes:** atpSplitable

GroupSet

— AUTOSAR CONFIDENTIAL —

1 attr This attribute controls the behavior with respect to

\* aggr Implement state message semantics for

Point.shortLabel

both stop and restart.

Point.shortLabel

\* aggr Implement state message semantics for

*Attribute Type Mul. Kind Note*

[VariableDataPr](#page-105-2)

HandleTerminat ionAndRestartE

[VariableDataPr](#page-105-2)

IncludedDataTy

IncludedModeD eclarationGroup

peSet

Set

num

[ototype](#page-105-2)

[ototype](#page-105-2)

explicitInte rRunnable Variable

handleTer minationAn dRestart

implicitInte rRunnable Variable

includedDa taTypeSet

includedM odeDeclar ationGroup

Set

101 of 107

\* aggr The purpose of this is that within the context of a given SwComponentType some data def properties of individual instantiations can be

> InstantiationDataDefProps is subject to variability with the purpose to support the conditional existence of PortPrototypes and component local

memories like "perInstanceParameter" or

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=instantiationDataDefProps,

vh.latestBindingTime=preCompileTime

this software component. The aggregation of PerInstanceMemory is subject to variability with the purpose to support variability in the software components implementations. Typically different algorithms in the implementation are requiring

\* aggr Defines a per-instance memory object needed by

different number of memory objects.

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

the conditional existence of ports.

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=portAPIOption, variation

vh.latestBindingTime=preCompileTime

that needs to be available for each instance of the software-component. This is typically only useful if supportsMultipleInstantiation is set to "true". The aggregation of perInstanceParameter is subject to variability with the purpose to support variability in the software components implementations.

Typically different algorithms in the implementation are requiring different number of memory objects.

port-related calls from a runnable to the RTE and vice versa. The aggregation of PortPrototypes is subject to variability with the purpose to support

Document ID 128: AUTOSAR\_SWS\_MemoryMapping

\* aggr Defines parameter(s) or characteristic value(s)

modified. The aggregation of

"arTypedPerInstanceMemory".

variationPoint.shortLabel

Point.shortLabel

Point.shortLabel

Point.shortLabel

PortAPIOption \* aggr Options for generating the signature of

— AUTOSAR CONFIDENTIAL —

*Attribute Type Mul. Kind Note*

InstantiationDat aDefProps

PerInstanceMe

ParameterData Prototype

mory

instantiatio nDataDefP rops

perInstanc eMemory

perInstanc eParamete

portAPIOpt

ion

102 of 107

r

particular SwcInternalBehavior.

The aggregation of RunnableEntity is subject to variability with the purpose to support the conditional existence of RunnableEntities. Note: the number of RunnableEntities might vary due to the conditional existence of PortPrototypes using

DataReceivedEvents or due to different

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

conditional existence of ServiceNeeds.

physical file in order to support that

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

shared between SwComponentPrototypes of the same SwComponentType The aggregation of sharedParameter is subject to variability with the purpose to support variability in the software components implementations. Typically different algorithms in the implementation are requiring

\* aggr Defines parameter(s) or characteristic value(s)

different number of memory objects.

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=preCompileTime

software-component can be multiply instantiated on one ECU. In this case the attribute will result in an appropriate component API on programming language level (with or without instance handle).

Document ID 128: AUTOSAR\_SWS\_MemoryMapping

The SwcServiceDependency owned by an SwcInternalBehavior can be located in a different

SwcServiceDependency might be provided in later development steps or even by different expert domain (e.g OBD expert for Obd related Service Needs) tools. Therefore the aggregation is

The aggregation of SwcServiceDependency is subject to variability with the purpose to support the conditional existence of ports as well as the

\* aggr Defines the requirements on AUTOSAR Services

scheduling needs of algorithms.

Point.shortLabel

«atpSplitable».

Point.shortLabel

Point.shortLabel

Boolean 1 attr Indicate whether the corresponding

— AUTOSAR CONFIDENTIAL —

for a particular item.

*Attribute Type Mul. Kind Note*

SwcServiceDep

ParameterData Prototype

endency

serviceDep endency

sharedPar ameter

supportsM ultipleInsta ntiation

103 of 107

runnable [RunnableEntity](#page-91-1) \* aggr This is a RunnableEntity specified for the

\* aggr Proxy of a variation points in the C/C++

**Stereotypes:** atpSplitable **Tags:** atp.Splitkey=shortName

1..\* iref Reference to the software component instances that are being mapped to the specified

SwComponentPrototype needs be of the

AtomicSwComponentType being implemented by

Implementation to be used by the specified SW component instance. This allows to achieve more precise estimates for the resource consumption that results from mapping the instance of an atomic SW component onto an ECU.

Implementation. The targeted

the referenced Implementation.

\* aggr Mapping of ApplicationPartitions to EcuPartitions

vh.latestBindingTime=postBuild

**Stereotypes:** atpVariation

Point.shortLabel

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

**Tags:** vh.latestBindingTime=postBuild

Document ID 128: AUTOSAR\_SWS\_MemoryMapping

1 ref Reference to a specific Implementation

description.

<span id="page-103-1"></span>**Table A.23: SwcToImplMapping**

*Note* The system mapping aggregates all mapping aspects (mapping of SW components to ECUs, mapping of data elements to signals, and mapping constraints).

DataMapping \* aggr The data mappings defined.

— AUTOSAR CONFIDENTIAL —

implementation.

<span id="page-103-0"></span>**Table A.22: SwcInternalBehavior**

*Note* Map instances of an AtomicSwComponentType to a specific Implementation.

*Attribute Type Mul. Kind Note*

*Attribute Type Mul. Kind Note*

*Package* M2::AUTOSARTemplates::SystemTemplate

*Attribute Type Mul. Kind Note*

ApplicationPartit ionToEcuPartiti onMapping

*Base* ARObject, [Identifiable,](#page-83-1) MultilanguageReferrable, [Referrable](#page-91-3)

[SwcImplementa](#page-98-0)

*Package* M2::AUTOSARTemplates::SystemTemplate::SWmapping

*Base* ARObject, [Identifiable,](#page-83-1) MultilanguageReferrable, [Referrable](#page-91-3)

VariationPointPr

oxy

*Class* **SwcToImplMapping**

component SwComponentP rototype

[tion](#page-98-0)

*Class* **SystemMapping**

variationPo intProxy

component Implement ation

application PartitionTo EcuPartitio nMapping

dataMappi

104 of 107

ng

onto their counterpart definitions in the ECU

atpVariation: The ECU Resource type might be

**Tags:** vh.latestBindingTime=systemDesignTime

**Tags:** vh.latestBindingTime=systemDesignTime

**Tags:** vh.latestBindingTime=systemDesignTime

zero or one per ECU instance. atpVariation: Used

**Tags:** vh.latestBindingTime=systemDesignTime

**Tags:** vh.latestBindingTime=systemDesignTime

**Tags:** vh.latestBindingTime=preCompileTime

atpVariation: SWC shall be mapped to other

**Tags:** vh.latestBindingTime=preCompileTime

Document ID 128: AUTOSAR\_SWS\_MemoryMapping

ECUMapping \* aggr Mapping of hardware related topology elements

variable.

J1939NmNode.

PncMapping \* aggr Mappings between Virtual Function Clusters and

Resource Template.

**Stereotypes:** atpVariation

**Stereotypes:** atpVariation

Partial Network Clusters.

**Stereotypes:** atpVariation

**Stereotypes:** atpVariation

**Stereotypes:** atpVariation

\* aggr The mappings of AtomicSoftwareComponent Instances to Implementations.

> atpVariation: Derived, because SwcToEcuMapping is variable.

**Stereotypes:** atpVariation

**Stereotypes:** atpVariation

ECUs.

— AUTOSAR CONFIDENTIAL —

\* aggr The mappings of SW components to ECUs.

ECUs are variable.

\* aggr Resource estimations for this set of mappings,

\* aggr Constraints that limit the mapping freedom for the mapping of data elements to signals.

\* aggr Mapping of a J1939ControllerApplication to a

\* aggr Constraints that limit the mapping freedom for the mapping of SW components to ECUs.

*Attribute Type Mul. Kind Note*

J1939Controller ApplicationToJ1 939NmNodeMa

MappingConstr

EcuResourceEs

SignalPathCons

[SwcToImplMap](#page-103-0)

SwcToEcuMapp

timation

traint

[ping](#page-103-0)

ing

pping

aint

ecuResour ceMapping

j1939Contr ollerApplic ationToJ19 39NmNod eMapping

mappingC onstraint

pncMappin

resourceE stimation

signalPath Constraint

swImplMa pping

swMappin

105 of 107

g

g

\* aggr Allows to map a given SwComponentPrototype to

**Stereotypes:** atpSplitable; atpVariation **Tags:** atp.Splitkey=shortName, variation

vh.latestBindingTime=postBuild

defined.

<span id="page-105-2"></span>**Table A.24: SystemMapping**

*Note* A VariableDataPrototype is used to contain values in an ECU application. This means

**Table A.25: VariableDataPrototype**

<span id="page-105-1"></span>**[SWS\_MemMap\_00999]** d These requirements are not applicable to this specification. c*[\(SRS\\_BSW\\_00404,](#page-18-1) [SRS\\_BSW\\_00405,](#page-18-2) [SRS\\_BSW\\_00344,](#page-15-1) [SRS\\_BSW\\_00159,](#page-13-2) [SRS\\_BSW\\_00167,](#page-13-3) [SRS\\_BSW\\_00171,](#page-14-1) [SRS\\_BSW\\_00170,](#page-14-2) [SRS\\_BSW\\_00419,](#page-18-3) [SRS\\_BSW\\_00381,](#page-17-1) [SRS\\_BSW\\_00412,](#page-18-4) [SRS\\_BSW\\_00383,](#page-17-2) [SRS\\_BSW\\_00388,](#page-17-3) [SRS\\_BSW\\_00389,](#page-17-4) [SRS\\_BSW\\_00390,](#page-17-5) [SRS\\_BSW\\_00392,](#page-17-6) [SRS\\_BSW\\_00393,](#page-17-7) [SRS\\_BSW\\_00394,](#page-17-8) [SRS\\_BSW\\_00395,](#page-17-9) [SRS\\_BSW\\_00396,](#page-17-10) [SRS\\_BSW\\_00397,](#page-17-11) [SRS\\_BSW\\_00398,](#page-17-12) [SRS\\_BSW\\_00399,](#page-17-13) [SRS\\_BSW\\_00400,](#page-18-5) [SRS\\_BSW\\_00375,](#page-17-14) [SRS\\_BSW\\_00101,](#page-13-4) [SRS\\_BSW\\_00416,](#page-18-6) [SRS\\_BSW\\_00406,](#page-18-7) [SRS\\_BSW\\_00168,](#page-13-5) [SRS\\_BSW\\_00407,](#page-18-8) [SRS\\_BSW\\_00423,](#page-18-9) [SRS\\_BSW\\_00424,](#page-18-10) [SRS\\_BSW\\_00425,](#page-19-2) [SRS\\_BSW\\_00426,](#page-19-3) [SRS\\_BSW\\_00427,](#page-19-4) [SRS\\_BSW\\_00428,](#page-19-5) [SRS\\_BSW\\_00429,](#page-19-6) [SRS\\_BSW\\_00432,](#page-19-7) [SRS\\_BSW\\_00433,](#page-19-8) [SRS\\_BSW\\_00336,](#page-15-2) [SRS\\_BSW\\_00337,](#page-15-3) [SRS\\_BSW\\_00369,](#page-16-2) [SRS\\_BSW\\_00339,](#page-15-4) [SRS\\_BSW\\_00422,](#page-18-11) [SRS\\_BSW\\_00417,](#page-18-12) [SRS\\_BSW\\_00323,](#page-14-3) [SRS\\_BSW\\_00004,](#page-13-6) [SRS\\_BSW\\_00409,](#page-18-13) [SRS\\_BSW\\_00385,](#page-17-15) [SRS\\_BSW\\_00386,](#page-17-16) [SRS\\_BSW\\_00161,](#page-13-7) [SRS\\_BSW\\_00162,](#page-13-8) [SRS\\_BSW\\_00005,](#page-13-9) [SRS\\_BSW\\_00164,](#page-13-10) [SRS\\_BSW\\_00325,](#page-15-5) [SRS\\_BSW\\_00342,](#page-15-6) [SRS\\_BSW\\_00343,](#page-15-7) [SRS\\_BSW\\_00160,](#page-13-11) [SRS\\_BSW\\_00007,](#page-13-12) [SRS\\_BSW\\_00300,](#page-14-4) [SRS\\_BSW\\_00413,](#page-18-14)*

— AUTOSAR CONFIDENTIAL —

Document ID 128: AUTOSAR\_SWS\_MemoryMapping

that most likely a VariableDataPrototype allocates "static" memory on the ECU. In some cases optimization strategies might lead to a situation where the memory

In particular, the value of a VariableDataPrototype is likely to change as the ECU on

0..1 aggr Specifies initial value(s) of the

VariableDataPrototype

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::DataPrototypes

*Base* ARObject, AtpFeature, AtpPrototype, AutosarDataPrototype, DataPrototype,

[Identifiable,](#page-83-1) MultilanguageReferrable, [Referrable](#page-91-3)

Point.shortLabel

a formally defined partition at a point in time when the corresponding EcuInstance is not yet known or

*Attribute Type Mul. Kind Note*

allocation can be avoided.

which it is used executes.

*Attribute Type Mul. Kind Note*

<span id="page-105-0"></span>**B Not applicable requirements**

SwcToApplicati onPartitionMapp

ing

*Class* **VariableDataPrototype**

initValue ValueSpecificati on

106 of 107

swcToAppl icationParti tionMappin

g

*[SRS\\_BSW\\_00347,](#page-15-8) [SRS\\_BSW\\_00307,](#page-14-5) [SRS\\_BSW\\_00310,](#page-14-6) [SRS\\_BSW\\_00373,](#page-16-3) [SRS\\_BSW\\_00327,](#page-15-9) [SRS\\_BSW\\_00335,](#page-15-10) [SRS\\_BSW\\_00350,](#page-15-11) [SRS\\_BSW\\_00408,](#page-18-15) [SRS\\_BSW\\_00410,](#page-18-16) [SRS\\_BSW\\_00411,](#page-18-17) [SRS\\_BSW\\_00346,](#page-15-12) [SRS\\_BSW\\_00158,](#page-13-13) [SRS\\_BSW\\_00314,](#page-14-7) [SRS\\_BSW\\_00348,](#page-15-13) [SRS\\_BSW\\_00353,](#page-16-4) [SRS\\_BSW\\_00301,](#page-14-8) [SRS\\_BSW\\_00302,](#page-14-9) [SRS\\_BSW\\_00312,](#page-14-10) [SRS\\_BSW\\_00357,](#page-16-5) [SRS\\_BSW\\_00377,](#page-17-17) [SRS\\_BSW\\_00378,](#page-17-18) [SRS\\_BSW\\_00308,](#page-14-11) [SRS\\_BSW\\_00309,](#page-14-12) [SRS\\_BSW\\_00371,](#page-16-6) [SRS\\_BSW\\_00358,](#page-16-7) [SRS\\_BSW\\_00414,](#page-18-18) [SRS\\_BSW\\_00359,](#page-16-8) [SRS\\_BSW\\_00360,](#page-16-9) [SRS\\_BSW\\_00330,](#page-15-14) [SRS\\_BSW\\_00331,](#page-15-15) [SRS\\_BSW\\_00009,](#page-13-14) [SRS\\_BSW\\_00401,](#page-18-19) [SRS\\_BSW\\_00172,](#page-14-13) [SRS\\_BSW\\_00010,](#page-13-15) [SRS\\_BSW\\_00333,](#page-15-16) [SRS\\_BSW\\_00341,](#page-15-17) [SRS\\_BSW\\_00334,](#page-15-18) [SRS\\_BSW\\_00305,](#page-14-14) [SRS\\_BSW\\_00380,](#page-17-19) [SRS\\_BSW\\_00438,](#page-19-9) [SRS\\_BSW\\_00439,](#page-19-10) [SRS\\_BSW\\_00440,](#page-19-11) [SRS\\_BSW\\_00447,](#page-19-12) [SRS\\_BSW\\_00448,](#page-19-13) [SRS\\_BSW\\_00449,](#page-19-14) [SRS\\_BSW\\_00450,](#page-19-15) [SRS\\_BSW\\_00451,](#page-19-16) [SRS\\_BSW\\_00452,](#page-19-17) [SRS\\_BSW\\_00453,](#page-19-18) [SRS\\_BSW\\_00454,](#page-19-19) [SRS\\_BSW\\_00456,](#page-19-20) [SRS\\_BSW\\_00457,](#page-19-21) [SRS\\_BSW\\_00458,](#page-19-22) [SRS\\_BSW\\_00459,](#page-20-3) [SRS\\_BSW\\_00460,](#page-20-4) [SRS\\_BSW\\_00461,](#page-20-5) [SRS\\_BSW\\_00462,](#page-20-6) [SRS\\_BSW\\_00003,](#page-13-16) [SRS\\_BSW\\_00304,](#page-14-15) [SRS\\_BSW\\_00318,](#page-14-16) [SRS\\_BSW\\_00321,](#page-14-17) [SRS\\_BSW\\_00374,](#page-17-20) [SRS\\_BSW\\_00379,](#page-17-21) [SRS\\_BSW\\_00402,](#page-18-20) [SRS\\_BSW\\_00463,](#page-20-7) [SRS\\_BSW\\_00466,](#page-20-8) [SRS\\_BSW\\_00467,](#page-20-9) [SRS\\_BSW\\_00469,](#page-20-10) [SRS\\_BSW\\_00470,](#page-20-11) [SRS\\_BSW\\_00471,](#page-20-12) [SRS\\_BSW\\_00472,](#page-20-13) [SRS\\_BSW\\_00473,](#page-20-14) [SRS\\_BSW\\_00478,](#page-20-15) [SRS\\_BSW\\_00479,](#page-20-16) [SRS\\_BSW\\_00480,](#page-20-17) [SRS\\_BSW\\_00481,](#page-20-18)*

— AUTOSAR CONFIDENTIAL —

Document ID 128: AUTOSAR\_SWS\_MemoryMapping

*[SRS\\_BSW\\_00482\)](#page-20-19)*

107 of 107