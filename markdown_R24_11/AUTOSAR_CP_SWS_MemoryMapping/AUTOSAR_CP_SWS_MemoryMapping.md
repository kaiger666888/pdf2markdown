**Document Title** Specification of Memory Mapping

**Document Change History**

• Simplify MemMap header

• Add and rework examples

• Add requirements for function level

• Improve document readability

patterns and examples

• Add 64bit alignment support

• Deprecate compiler abstraction

• Deprecate compiler abstraction

strict for some targets

• No content changes

• Correction of inconsistent MAKW

• Clarify usage of GLOBAL and LOCAL

• Resolve incompatibility to [constr\_4103]

• POWER\_ON\_INIT behaviour does not match ComputerRuntimeInitialization

• Description regarding alignment is too

implementation

tracing

coreScope

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

5

1 of 109 Document ID 128: AUTOSAR\_CP\_SWS\_MemoryMapping

**Document Identification No** 128

4

• Clarify NO-INIT policy

published

Documentation

• Editorial changes

• Amend examples

• Editorial changes

• editorial changes

Recommendation A

and ALIGNMENT

• editorial changes

5

2 of 109 Document ID 128: AUTOSAR\_CP\_SWS\_MemoryMapping

allocation

systems

variables

• Amend explanatory text

• Clarify caseness of VendorApiInfix

• Changed Document Status from Final to

• Clarify handling of configuration data

clarifications / editorial changes; For details please refer to the Change

• Support dedicated allocation of pointer

• Remove obsolete specification content

• Support core scope specific memory

• Support partitioning of BSW for safety

• Remove obsolete memory sections in

• Clarifications about the handling of SIZE

• Clean up requirement tracing

• Clarify usage of core scope

• Update of referenced pictures

• Support splitting of modules in allocatable memory parts

• Additional minor corrections /

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

• Clarify usage of <X> in recovery and

• Consistent naming pattern for memory

• pre-define M1 values for the option attribute of MemorySection and

• added configuration for Compiler

• recommended memory allocation

keywords are reworked

• support BSW module specific MemMap

• Consistent naming pattern for memory allocation keywords is introduced

• Refine definition the <PREFIX> part in

• Define generation of MemMap header

• New standardised Memory Allocation Keywords for new initialisation policy

• Refinement of <SIZE> suffix of Memory Allocation Keywords to <ALIGNMENT>

• Clarify link MetaModel attribute values, **–** Define MemorySectionType and SectionInitializationPolicy for the standardised Memory Allocation

5

memory allocation keywords

MemMap defined

CLEARED added

files

suffix,

5

3 of 109 Document ID 128: AUTOSAR\_CP\_SWS\_MemoryMapping

Keywords

• ECU Configuration Parameters for

• Clarify usage of default section

saved data zone

• editorial changes

allocation keywords

SwAddrMethod

Abstraction

header files

4

AUTOSAR Release Management

AUTOSAR Release Management

Administration

Administration

Administration

2014-03-31 4.1.3

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2009-12-18 4.0.1 AUTOSAR

4 **–** Define that <NAME> used for Memory

• Application hint for usage of INLINE and

• Typo errors are corrected throughout the

• Handling structs, arrays and unions

• Memory Mapping section has been extended for application SWC

• Common Published information has

• In MEMMAP004,all size postfixes for memory segment names were listed, the keyword 'BOOLEAN was added, taking into account the particular cases where boolean data need to be mapped in a

SWS\_MemMap\_00021,tables are defining the mapping segments associated to #pragmas instructions, adding some new segments to take into account some implementation cases

• Document meta information extended

• Small layout adaptations made

Allocation Keywords is the MemorySection shortName

LOCAL\_INLINE added

redefined

document

been updated

• Legal disclaimer revised

• Legal disclaimer revised

particular segment.

• In MEMMAP004 and

4

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2006-11-28 2.1 AUTOSAR

2006-05-16 2.0 AUTOSAR

Administration

Administration

Administration

Administration • Initial Release

4 of 109 Document ID 128: AUTOSAR\_CP\_SWS\_MemoryMapping

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

5 of 109 Document ID 128: AUTOSAR\_CP\_SWS\_MemoryMapping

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

[6 Requirements traceability](#page-15-0) 16

[7 Functional specification](#page-17-0) 18

[8 API specification](#page-58-0) 59

[9 Sequence diagrams](#page-59-0) 60

[10 Configuration specification](#page-60-0) 61

6 of 109 Document ID 128: AUTOSAR\_CP\_SWS\_MemoryMapping

[10.1 How to read this chapter](#page-60-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 61 [10.2 Containers and configuration parameters](#page-60-2) . . . . . . . . . . . . . . . . . 61 [10.2.1 MemMap](#page-60-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 61 [10.2.2 MemMapAddressingModeSet](#page-61-0) . . . . . . . . . . . . . . . . . 62

[7.1 General issues](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.2 Mapping of Variables and Code](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . 19 [7.2.1 Splitting of Modules in allocatable Memory Parts](#page-25-0) . . . . . . . 26 [7.2.2 Config Constants versus non-config Constants](#page-25-1) . . . . . . . . 26 [7.2.3 Variable Sections](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . . 27 [7.2.4 Constant and Calibration Sections](#page-29-0) . . . . . . . . . . . . . . . 30 [7.2.5 Code Sections](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [7.3 Requirements on Memory Mapping Header Files](#page-37-0) . . . . . . . . . . . . 38 [7.4 Usage Examples](#page-43-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 44 [7.4.1 Code Section](#page-43-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 44 [7.4.2 Fast Variable Section](#page-46-0) . . . . . . . . . . . . . . . . . . . . . . 47 [7.4.3 Code Section in ICC2 cluster](#page-51-0) . . . . . . . . . . . . . . . . . . 52 [7.4.4 Callout sections](#page-53-0) . . . . . . . . . . . . . . . . . . . . . . . . . 54 [7.4.5 Allocatable Memory Parts](#page-55-0) . . . . . . . . . . . . . . . . . . . . 56

[4.1 Limitations](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.2 Applicability to car domains](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . 12

[5.1 File structure](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [5.1.1 Code file structure](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . . 13 [5.1.2 Header file structure](#page-12-3) . . . . . . . . . . . . . . . . . . . . . . . 13

[3.1 Input documents](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [3.2 Related standards and norms](#page-10-0) . . . . . . . . . . . . . . . . . . . . . . . 11 [3.3 Related specification](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11

**Contents**

[10.2.3 MemMapAddressingMode](#page-66-0) . . . . . . . . . . . . . . . . . . . 67 [10.2.4 MemMapAllocation](#page-67-0) . . . . . . . . . . . . . . . . . . . . . . . 68 [10.2.5 MemMapGenericMapping](#page-69-0) . . . . . . . . . . . . . . . . . . . . 70 [10.2.6 MemMapSectionSpecificMapping](#page-71-0) . . . . . . . . . . . . . . . 72 [10.2.7 MemMapMappingSelector](#page-73-0) . . . . . . . . . . . . . . . . . . . 74 [10.3 Published Information](#page-74-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 75

[A Appendix](#page-75-0) 76

7 of 109 Document ID 128: AUTOSAR\_CP\_SWS\_MemoryMapping

[A.1 Referenced Meta Classes](#page-75-1) . . . . . . . . . . . . . . . . . . . . . . . . . 76 [A.2 Source Code Example for ADC](#page-104-0) . . . . . . . . . . . . . . . . . . . . . . 105 [A.3 Memory Mapping Header File Example for ADC](#page-105-0) . . . . . . . . . . . . . 106 [A.4 Specification Items](#page-108-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 109 [A.4.1 Added Specification Items in R24-11](#page-108-1) . . . . . . . . . . . . . . 109 [A.4.2 Changed Specification Items in R24-11](#page-108-2) . . . . . . . . . . . . 109 [A.4.3 Deleted Specification Items in R24-11](#page-108-3) . . . . . . . . . . . . . 109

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

8 of 109 Document ID 128: AUTOSAR\_CP\_SWS\_MemoryMapping

or additional feature prefixes as well as related software addressing methods.

<span id="page-8-0"></span>**2 Acronyms and Abbreviations**

ISR Interrupt Service Routine

MAKW Memory Allocation Key Word

**Abbreviation / Acronym: Description:** BSW Basic Software

NVRAM Non-Volatile RAM

The glossary below includes acronyms and abbreviations relevant to the Memory Map-

**Table 2.1: Abbreviations and Acronyms**

9 of 109 Document ID 128: AUTOSAR\_CP\_SWS\_MemoryMapping

ping specification that are not included in the [\[1,](#page-9-2) AUTOSAR glossary].

<span id="page-9-0"></span>**3 Related documentation**

AUTOSAR\_FO\_TR\_Glossary

AUTOSAR\_CP\_SWS\_BSWGeneral

AUTOSAR\_CP\_RS\_BSWGeneral

<span id="page-9-5"></span>[4] Software Component Template

<span id="page-9-7"></span>[6] Methodology for Classic Platform AUTOSAR\_CP\_TR\_Methodology

<span id="page-9-8"></span>[7] Guide to BSW Distribution

<span id="page-9-10"></span>[9] Specification of RTE Software AUTOSAR\_CP\_SWS\_RTE

<span id="page-9-3"></span>[2] General Specification of Basic Software Modules

<span id="page-9-4"></span>[3] General Requirements on Basic Software Modules

<span id="page-9-6"></span>[5] Basic Software Module Description Template

AUTOSAR\_CP\_EXP\_BSWDistributionGuide

AUTOSAR\_CP\_RS\_DebugTraceProfile

AUTOSAR\_CP\_TPS\_SoftwareComponentTemplate

AUTOSAR\_CP\_TPS\_BSWModuleDescriptionTemplate

<span id="page-9-9"></span>[8] Requirements on Debugging, Tracing and Profiling support of AUTOSAR Compo-

10 of 109 Document ID 128: AUTOSAR\_CP\_SWS\_MemoryMapping

<span id="page-9-1"></span>**3.1 Input documents**

<span id="page-9-2"></span>[1] Glossary

nents

<span id="page-10-0"></span>**3.2 Related standards and norms**

General], which is also valid for SWS Memory Mapping.

AUTOSAR provides a General Specification on Basic Software modules [\[2,](#page-9-3) SWS BSW

11 of 109 Document ID 128: AUTOSAR\_CP\_SWS\_MemoryMapping

<span id="page-10-1"></span>**3.3 Related specification**

Not applicable.

<span id="page-11-0"></span>**4 Constraints and assumptions**

need to reflect this limitation to be able to map to it accordingly.

The user interface of the memory allocation mechanisms is assumed to be supported by any ANSI-C compiler. Instead the implementation of the abstraction inside the memory mapping header files is hardware, compiler and compiler version specific and results in specific #pragmas. So the mode sets made available to the mechanism

A dedicated pack-control of structures is not supported. Hence global set-up passed via compiler / linker parameters has to be used. A dedicated alignment control of code, variables and constants is not supported. Hence affected objects shall be assigned to different sections or a global setting passed via compiler / linker

Originally during specification of abstraction and validation of concept the compilers listed in chapter 3.1 have been considered. The mechanism is limited to those and other compilers supporting the user interface and according #pragma abstraction.

12 of 109 Document ID 128: AUTOSAR\_CP\_SWS\_MemoryMapping

<span id="page-11-1"></span>**4.1 Limitations**

parameters has to be used.

No restrictions.

<span id="page-11-2"></span>**4.2 Applicability to car domains**

<span id="page-12-0"></span>**5 Dependencies to other modules**

*Upstream requirements:* [SRS\\_BSW\\_00384,](#page-15-1) [SRS\\_BSW\\_00351](#page-15-2)

[\[SWS\\_MemMap\\_00018\]](#page-36-0) and [\[SWS\\_MemMap\\_00001\]](#page-17-2).c

[00464](#page-16-1)

[tor](#page-80-1).[shortLabel](#page-82-0) in the BSW Module Description.c

dThe SWS Memory Mapping is applicable for each AUTOSAR basic software module and software component. Therefore the implementation of memory mapping files shall fulfill the implementation and configuration specific needs of each software module in a specific build scenario. See also [\[SWS\\_MemMap\\_00038\]](#page-18-1), [\[SWS\\_MemMap\\_00003\]](#page-35-0),

*Upstream requirements:* [SRS\\_BSW\\_00465,](#page-16-0) [SRS\\_BSW\\_00415,](#page-15-3) [SRS\\_BSW\\_00351,](#page-15-2) [SRS\\_BSW\\_-](#page-16-1)

dThe Memory Mapping shall provide a BSW memory mapping header file if any of the BSW Module Descriptions is describing a [DependencyOnArtifact](#page-80-0) as [re](#page-85-0)[quiredArtifact](#page-85-0).[DependencyOnArtifact](#page-80-0).[category](#page-84-0) = MEMMAP In this case the file name of the BSW memory mapping header file name is defined by the attribute value [requiredArtifact](#page-85-0).[DependencyOnArtifact](#page-80-0).[artifactDescrip-](#page-80-1)

Please note that [\[SWS\\_MemMap\\_00028\]](#page-12-4) does support that either several BSW Module Descriptions contributing to the same file (e.g MemMap.h for legacy code) or that the same BSW Module Description specifies a set of memory mapping header files with differnt names for example in case of a BSW Module Description of an ICC2 clus-

**<REQUIRED-ARTIFACTS>**

13 of 109 Document ID 128: AUTOSAR\_CP\_SWS\_MemoryMapping

**<DEPENDENCY-ON-ARTIFACT>**

**<ARTIFACT-DESCRIPTOR>**

**<SHORT-NAME>**MemMap**</SHORT-NAME> <CATEGORY>**MEMMAP**</CATEGORY>**

**<SHORT-LABEL>**MemMap.h**</SHORT-LABEL>**

<span id="page-12-5"></span>**[SWS\_MemMap\_00020]**

<span id="page-12-1"></span>**5.1 File structure**

Not applicable.

ter.

For instance:

<span id="page-12-2"></span>**5.1.1 Code file structure**

<span id="page-12-3"></span>**5.1.2 Header file structure**

<span id="page-12-4"></span>**[SWS\_MemMap\_00028]**

**<CATEGORY>**SWHDR**</CATEGORY>**

**</ARTIFACT-DESCRIPTOR> </DEPENDENCY-ON-ARTIFACT>**

**</REQUIRED-ARTIFACTS>**

Results in the generation of the requested Memory Allocation Key Words in the file

*Upstream requirements:* [SRS\\_BSW\\_00465,](#page-16-0) [SRS\\_BSW\\_00415,](#page-15-3) [SRS\\_BSW\\_00351,](#page-15-2) [SRS\\_BSW\\_-](#page-16-1)

dFor each basic software module description which is part of the input configuration a basic software module specific memory mapping header file {Mip}\_MemMap.h shall be provided by the Memory Mapping if the BSW Module Descriptions is NOT describing a [DependencyOnArtifact](#page-80-0) as [requiredArtifact](#page-85-0).[DependencyOnArtifact](#page-80-0)[.](#page-84-0) [category](#page-84-0) = MEMMAP. Hereby {Mip} is composed according <Msn>[\_<vi>\_<ai>]

• <Msn> is the [shortName](#page-90-0) (case sensitive) of the [BswModuleDescription](#page-77-0)

The sub part in squared brackets [\_<vi>\_<ai>] is omitted if no vendorApiInfix is defined for the Basic Software Module which indicates that it does not use multiple

«includes»

**Figure 5.1: Basic Software Module specific memory mapping header file**

The approach of basic software module specific memory mapping header files implements the pattern of a user specific file split as specified in [\[SRS\\_BSW\\_00415\]](#page-15-3). The concrete name pattern defined in [\[SWS\\_MemMap\\_00032\]](#page-13-0) is deviating from the naming scheme of [\[SRS\\_BSW\\_00415\]](#page-15-3) since the module and user relationship is interpreted

*Upstream requirements:* [SRS\\_BSW\\_00465,](#page-16-0) [SRS\\_BSW\\_00415,](#page-15-3) [SRS\\_BSW\\_00351,](#page-15-2) [SRS\\_BSW\\_-](#page-16-1)

dFor each software component type which is part of the input configuration a software component type specific memory mapping header file {componentType-

14 of 109 Document ID 128: AUTOSAR\_CP\_SWS\_MemoryMapping

MemMap.h

instantiation.c

Please note:

«header» {Mip}\_MemMap.h

from the opposite way around.

[00464](#page-16-1)

Name}\_MemMap.h shall be provided by the Memory Mapping.c

<span id="page-13-1"></span>**[SWS\_MemMap\_00029]**

<span id="page-13-0"></span>**[SWS\_MemMap\_00032]**

for basic software modules where

[00464](#page-16-1)

• <vi> is the [vendorId](#page-86-0) of the BSW module

• <ai> is the [vendorApiInfix](#page-77-1) of the BSW module

AUTOSAR CP R24-11

BSW module

«header» SWC

**Figure 5.2: Software Component type specific memory mapping header file**

15 of 109 Document ID 128: AUTOSAR\_CP\_SWS\_MemoryMapping

\_MemMap.h «includes»

{componentTypeName}

[\[SWS\\_MemMap\\_00003\]](#page-35-0) [\[SWS\\_MemMap\\_00005\]](#page-37-1) [\[SWS\\_MemMap\\_00010\]](#page-17-3) [\[SWS\\_MemMap\\_00036\]](#page-17-4)

[\[SWS\\_MemMap\\_00003\]](#page-35-0) [\[SWS\\_MemMap\\_00005\]](#page-37-1) [\[SWS\\_MemMap\\_00006\]](#page-39-0) [\[SWS\\_MemMap\\_00010\]](#page-17-3) [\[SWS\\_MemMap\\_00015\]](#page-38-0) [\[SWS\\_MemMap\\_00016\]](#page-39-1) [\[SWS\\_MemMap\\_00018\]](#page-36-0) [\[SWS\\_MemMap\\_00023\]](#page-36-1)

[\[SWS\\_MemMap\\_00001\]](#page-17-2) [\[SWS\\_MemMap\\_00005\]](#page-37-1)

[\[SWS\\_MemMap\\_00002\]](#page-17-5) [\[SWS\\_MemMap\\_00003\]](#page-35-0) [\[SWS\\_MemMap\\_00005\]](#page-37-1) [\[SWS\\_MemMap\\_00006\]](#page-39-0) [\[SWS\\_MemMap\\_00007\]](#page-40-1) [\[SWS\\_MemMap\\_00010\]](#page-17-3) [\[SWS\\_MemMap\\_00011\]](#page-40-2) [\[SWS\\_MemMap\\_00013\]](#page-40-3) [\[SWS\\_MemMap\\_00015\]](#page-38-0) [\[SWS\\_MemMap\\_00016\]](#page-39-1) [\[SWS\\_MemMap\\_00018\]](#page-36-0) [\[SWS\\_MemMap\\_00020\]](#page-12-5) [\[SWS\\_MemMap\\_00022\]](#page-22-0) [\[SWS\\_MemMap\\_00023\]](#page-36-1) [\[SWS\\_MemMap\\_00026\]](#page-37-2) [\[SWS\\_MemMap\\_00027\]](#page-38-1) [\[SWS\\_MemMap\\_00028\]](#page-12-4) [\[SWS\\_MemMap\\_00029\]](#page-13-1) [\[SWS\\_MemMap\\_00032\]](#page-13-0) [\[SWS\\_MemMap\\_00033\]](#page-37-3) [\[SWS\\_MemMap\\_00034\]](#page-38-2) [\[SWS\\_MemMap\\_00035\]](#page-38-3) [\[SWS\\_MemMap\\_00036\]](#page-17-4) [\[SWS\\_MemMap\\_00037\]](#page-22-1) [\[SWS\\_MemMap\\_00038\]](#page-18-1) [\[SWS\\_MemMap\\_00039\]](#page-23-0) [\[SWS\\_MemMap\\_00040\]](#page-25-2) [\[SWS\\_MemMap\\_00041\]](#page-25-3) [\[SWS\\_MemMap\\_00042\]](#page-24-0) [\[SWS\\_MemMap\\_00043\]](#page-39-2) [\[SWS\\_MemMap\\_00044\]](#page-39-3) [\[SWS\\_MemMap\\_00045\]](#page-40-4) [\[SWS\\_MemMap\\_00046\]](#page-41-0) [\[SWS\\_MemMap\\_00060\]](#page-26-1) [\[SWS\\_MemMap\\_00061\]](#page-27-0) [\[SWS\\_MemMap\\_00062\]](#page-27-1) [\[SWS\\_MemMap\\_00063\]](#page-28-0) [\[SWS\\_MemMap\\_00064\]](#page-29-1) [\[SWS\\_MemMap\\_00070\]](#page-30-0) [\[SWS\\_MemMap\\_00071\]](#page-30-1) [\[SWS\\_MemMap\\_00072\]](#page-31-0) [\[SWS\\_MemMap\\_00073\]](#page-31-1) [\[SWS\\_MemMap\\_00080\]](#page-32-1) [\[SWS\\_MemMap\\_00081\]](#page-33-0) [\[SWS\\_MemMap\\_00082\]](#page-33-1) [\[SWS\\_MemMap\\_00083\]](#page-34-0)

[\[SWS\\_MemMap\\_00028\]](#page-12-4) [\[SWS\\_MemMap\\_00029\]](#page-13-1)

[\[SWS\\_MemMap\\_00036\]](#page-17-4)

[\[SWS\\_MemMap\\_00003\]](#page-35-0)

[\[SWS\\_MemMap\\_00020\]](#page-12-5)

[\[SWS\\_MemMap\\_00032\]](#page-13-0)

<span id="page-15-0"></span>**6 Requirements traceability**

<span id="page-15-5"></span>**[SRS\_BSW\_00006]** The source code of software modules

<span id="page-15-6"></span>**[SRS\_BSW\_00306]** AUTOSAR Basic Software Modules

<span id="page-15-4"></span>**[SRS\_BSW\_00328]** All AUTOSAR Basic Software

<span id="page-15-7"></span>**[SRS\_BSW\_00345]** BSW Modules shall support

<span id="page-15-1"></span>**[SRS\_BSW\_00384]** The Basic Software Module

<span id="page-15-3"></span>**[SRS\_BSW\_00415]** Interfaces which are provided

they require

code

<span id="page-15-2"></span>**[SRS\_BSW\_00351]** Encapsulation of compiler specific

independent

The following tables references the requirements specified in [\[3\]](#page-9-4) and links to the fulfillment of these. Please note that if column 'Satisfied by' is empty for a specific require-

ment this means that this requirement is not fulfilled by this document.

<span id="page-15-8"></span>**[RS\_Arti\_00028]** Grouping of Traceables [\[SWS\\_MemMap\\_00047\]](#page-40-0)

above the µC Abstraction Layer (MCAL) shall not be processor and

shall be compiler and platform

pre-compile configuration

methods to map objects

Modules shall avoid the duplication of

specifications shall specify at least in the description which other modules

exclusively for one module shall be separated into a dedicated header file

5

16 of 109 Document ID 128: AUTOSAR\_CP\_SWS\_MemoryMapping

**Requirement Description Satisfied by**

compiler dependent.

[\[SWS\\_MemMap\\_00038\]](#page-18-1) [\[SWS\\_MemMap\\_00043\]](#page-39-2) [\[SWS\\_MemMap\\_00044\]](#page-39-3) [\[SWS\\_MemMap\\_00060\]](#page-26-1) [\[SWS\\_MemMap\\_00061\]](#page-27-0) [\[SWS\\_MemMap\\_00062\]](#page-27-1) [\[SWS\\_MemMap\\_00063\]](#page-28-0) [\[SWS\\_MemMap\\_00064\]](#page-29-1) [\[SWS\\_MemMap\\_00070\]](#page-30-0) [\[SWS\\_MemMap\\_00071\]](#page-30-1) [\[SWS\\_MemMap\\_00072\]](#page-31-0) [\[SWS\\_MemMap\\_00073\]](#page-31-1) [\[SWS\\_MemMap\\_00080\]](#page-32-1) [\[SWS\\_MemMap\\_00081\]](#page-33-0) [\[SWS\\_MemMap\\_00082\]](#page-33-1) [\[SWS\\_MemMap\\_00083\]](#page-34-0)

[\[SWS\\_MemMap\\_00028\]](#page-12-4) [\[SWS\\_MemMap\\_00029\]](#page-13-1)

[\[SWS\\_MemMap\\_00028\]](#page-12-4) [\[SWS\\_MemMap\\_00029\]](#page-13-1)

[\[SWS\\_MemMap\\_00003\]](#page-35-0) [\[SWS\\_MemMap\\_00018\]](#page-36-0)

[\[SWS\\_MemMap\\_00022\]](#page-22-0)

[\[SWS\\_MemMap\\_00032\]](#page-13-0)

[\[SWS\\_MemMap\\_00032\]](#page-13-0)

[\[SWS\\_MemMap\\_00023\]](#page-36-1)

4

**Table 6.1: Requirements Tracing**

17 of 109 Document ID 128: AUTOSAR\_CP\_SWS\_MemoryMapping

**Requirement Description Satisfied by**

possibility to define RAM segments which are not to be initialized during

sensitive regardless of the filesystem

two files so that they only differ by the

AUTOSAR BSW modules shall be

in which they are used

cases of their letters

specified in C99

<span id="page-16-2"></span>**[SRS\_BSW\_00437]** Memory mapping shall provide the

startup

<span id="page-16-3"></span>**[SRS\_BSW\_00441]** Naming convention for type, macro and function

<span id="page-16-1"></span>**[SRS\_BSW\_00464]** File names shall be considered case

<span id="page-16-0"></span>**[SRS\_BSW\_00465]** It shall not be allowed to name any

<span id="page-16-4"></span>**[SRS\_BSW\_00477]** The functional interfaces of

<span id="page-17-0"></span>**7 Functional specification**

file and is typically done via linker control files.

*Upstream requirements:* [SRS\\_BSW\\_00328](#page-15-4)

*Upstream requirements:* [SRS\\_BSW\\_00351](#page-15-2)

mapping files has to be provided.c

The memory mapping files include the compiler and linker specific keywords for memory allocation into header and source files. These keywords control the assignment of variables and functions to specific sections. Thereby implementations are independent from compiler and microcontroller specific properties. The assignment of the sections to dedicated memory areas / address ranges is not the scope of the memory mapping

dFor each build scenario (e.g. Boot loader, ECU Application) an own set of memory

dThe memory mapping file name shall be {Mip}\_MemMap.h for basic software modules and {componentTypeName}\_MemMap.h for software components where {Mip} is the Module implementation prefix and {componentTypeName} is the name of the

Please note that the information of {Mip} is taken from the Basic Software Module Description of the related BSW module as described in [\[SWS\\_MemMap\\_00028\]](#page-12-4) and

dIf a compiler/linker does not require specific commands to implement the functionality of SWS Memory Mapping, the Memory Allocation Keyword defines might be undefined

dIf a compiler/linker does not support mandatory functionality for the kind of MemorySection used by the BSW module or software component the Memory Allocation

18 of 109 Document ID 128: AUTOSAR\_CP\_SWS\_MemoryMapping

*Upstream requirements:* [SRS\\_BSW\\_00006,](#page-15-5) [SRS\\_BSW\\_00306,](#page-15-6) [SRS\\_BSW\\_00351](#page-15-2)

*Upstream requirements:* [SRS\\_BSW\\_00006,](#page-15-5) [SRS\\_BSW\\_00306,](#page-15-6) [SRS\\_BSW\\_00351](#page-15-2)

<span id="page-17-1"></span>**7.1 General issues**

<span id="page-17-2"></span>**[SWS\_MemMap\_00001]**

<span id="page-17-5"></span>**[SWS\_MemMap\_00002]**

software component type.c

[\[SWS\\_MemMap\\_00032\]](#page-13-0).

<span id="page-17-3"></span>**[SWS\_MemMap\_00010]**

without further effect.c

**Example 7.1**

<span id="page-17-4"></span>**[SWS\_MemMap\_00036]**

Keyword shall be defined to raise an error.c

<sup>1</sup> #ifdef EEP\_START\_SEC\_VAR\_CLEARED\_16

<sup>2</sup> #undef EEP\_START\_SEC\_VAR\_CLEARED\_16

RteSwComponentType container.

[tion](#page-76-0) see document [\[5\]](#page-9-6).

<span id="page-18-1"></span>**[SWS\_MemMap\_00038]**

d

<span id="page-18-0"></span>**7.2 Mapping of Variables and Code**

*Upstream requirements:* [SRS\\_BSW\\_00437,](#page-16-2) [SRS\\_BSW\\_00351](#page-15-2)

configuration of at least the following different Section Types:

• VAR\_FAST as described in [\[SWS\\_MemMap\\_00061\]](#page-27-0).

• VAR\_SLOW as described in [\[SWS\\_MemMap\\_00062\]](#page-27-1).

• VAR as described in [\[SWS\\_MemMap\\_00060\]](#page-26-1).

Methodology.

As described in [\[SWS\\_MemMap\\_00029\]](#page-13-1) the number of files depends on the number of [SwComponentType](#page-95-0)s in the input configuration. To determine the number of [Mem](#page-88-0)[orySection](#page-88-0)s the applicable [SwcImplementation](#page-96-0)s have to be known. These are described in an AUTOSAR environment with the [SwcToImplMapping](#page-100-0) in the [Sys](#page-100-1)[temMapping](#page-100-1) and / or via ECU Configuration values RteImplementationRef in a

Knowing the [SwcImplementation](#page-96-0)s provides as well the number of [MemorySec](#page-88-0)[tion](#page-88-0)s which have to be identified for [\[SWS\\_MemMap\\_00027\]](#page-38-1). For more details about

Further on the total number of used [MemorySection](#page-88-0)s depends as well on the number of used BSW modules. These can be determined by the M1 instance of the [EcucValueCollection](#page-82-1) which refers to the [MemMap](#page-60-4)'s [EcucModuleConfigura](#page-81-0)[tionValues](#page-81-0). This [EcucValueCollection](#page-82-1) refers as well to [EcucModuleCon](#page-81-0)[figurationValues](#page-81-0) of other Bsw Modules which refer again to [BswImplementa](#page-76-0)[tion](#page-76-0)s via [moduleDescription](#page-81-1) references. Knowing the [BswImplementation](#page-76-0)s provides as well the number of [MemorySection](#page-88-0)s which have to be identified for [\[SWS\\_MemMap\\_00026\]](#page-37-2). For more details about the content of a [BswImplementa-](#page-76-0)

In [\[6\]](#page-9-7) further information is provided how Memory Mapping is used in the AUTOSAR

[\[SWS\\_MemMap\\_00038\]](#page-18-1) gives a recommendation to the granularity in which the different types of variables and code should be allocated in a C implementation. The referenced subsection [7.2.3,](#page-26-0) [7.2.4](#page-29-0) and subsection [7.2.5](#page-32-0) defines the recommended names for those memory allocation keywords. Nevertheless a implementation may deviate

Each AUTOSAR basic software module and software component should support the

19 of 109 Document ID 128: AUTOSAR\_CP\_SWS\_MemoryMapping

from this recommendations, e.g. to implement supplementary requirements.

the content of a [SwcImplementation](#page-96-0) see document [\[4\]](#page-9-5) and [\[5\]](#page-9-6).

<sup>3</sup> #endif

• INTERNAL\_VAR as described in [\[SWS\\_MemMap\\_00063\]](#page-28-0).

• CONFIG\_DATA as described in [\[SWS\\_MemMap\\_00072\]](#page-31-0).

• CODE\_FAST as described in [\[SWS\\_MemMap\\_00081\]](#page-33-0).

• CODE\_SLOW as described in [\[SWS\\_MemMap\\_00082\]](#page-33-1).

• CALLOUT\_CODE as described in [\[SWS\\_MemMap\\_00083\]](#page-34-0).

• CONST as described in [\[SWS\\_MemMap\\_00070\]](#page-30-0).

• CALIB as described in [\[SWS\\_MemMap\\_00073\]](#page-31-1).

• CODE as described in [\[SWS\\_MemMap\\_00080\]](#page-32-1).

BOOLEAN, used for variables and constants of size 1 bit

urable within the module's configuration file.

as described below.

• VAR\_SAVED\_ZONE as described in [\[SWS\\_MemMap\\_00064\]](#page-29-1).

• CONST\_SAVED\_RECOVERY\_ZONE as described in [\[SWS\\_MemMap\\_00071\]](#page-30-1).

It is allowed to add module specific sections as they are mapped and thus are config-

The shortcut {ALIGNMENT} means the typical variable alignment. In order to avoid memory gaps variables are allocated separately according their size for the kind of memory sections where a high amount of variables is expected, e.g. VAR. Hereby it is the task of the implementer to ensure the proper granularity by defining memory sections with different {ALIGNMENT} postfixes for variables of different element sizes

It is the integrator's job to ensure via appropriate memory mapping configuration (i.e. using the proper alignment #pragmas or omitting them at all to let the compiler decide) that the platform specific alignment requirements of objects of the respective *size* are honored. Thereby the effective alignment can deviate from the {ALIGNMENT} post-fix.

8, used for variables and constants which typically have to be aligned to 8 bit. For instance used for variables and constants of size 8 bit or used for composite data

16, used for variables and constants which typically have to be aligned to 16 bit. For instance used for variables and constants of size 16 bit or used for composite data

32, used for variables and constants which typically have to be aligned to 32 bit. For instance used for variables and constants of size 32 bit or used for composite data

64, used for variables and constants which typically have to be aligned to 64 bit. For instance used for variables and constants of size 64 bit or used for composite data

20 of 109 Document ID 128: AUTOSAR\_CP\_SWS\_MemoryMapping

types: arrays, structs and unions containing elements of maximum 8 bits.

types: arrays, structs and unions containing elements of maximum 16 bits.

types: arrays, structs and unions containing elements of maximum 32 bits.

types: arrays, structs and unions containing elements of maximum 64 bits.

PTR, used for variables and constants whose value is the address of another variable,

UNSPECIFIED, used for variables, constants, structure, array and unions when *size* (alignment) does not fit the criteria of 8,16, 32, 64 bit or PTR. For instance used for

In case structures and unions, it shall be allowed to use an alignment larger than the bit size of the elements. For instance to facilitate copy instruction a structure may have minimum 2 byte alignment, even if members are byte aligned. In this case, it should be

Note: The (embedded) application binary interface ((E)ABI) of some target architectures (e.g., TriCore) imposes additional alignment requirements on aggregate types type (e.g., structs) depending on the size of the structure. Those additional constraints do not need to be taken in consideration when selecting the {ALIGNMENT} post-fix of the Memory Allocation Keyword for variables and constants of those aggregate types.

The shortcut {INIT\_POLICY} means the initialization policy of variables. Possible

• INIT, used for initialized variables. This are typically explicitly initialized variables, but it can be also used for not explicitly initialized variables to be able to

• POWER\_ON\_CLEARED, used for variables that are not explicitly initialized (cleared) during normal start-up. Instead these are cleared only after either a power on reset of the microcontroller or a power on reset of a battery backup memory itself

Note: The postfixes NO\_INIT and POWER\_ON\_INIT are still supported but deprecated

Use INIT or CLEARED also for those variables which might be initialized at a later time in the program flow, e.g. by an initialization routine. POWER\_ON\_CLEARED shall be

For optimizing the initialization at start-up, it is possible for any software vendor to apply

• <PREFIX>\_SEC\_VAR\_POWER\_ON\_CLEARED\_RSTSAFE\_QM\_8, used to express

• <PREFIX>\_SEC\_VAR\_POWER\_ON\_CLEARED\_NVRAM\_QM\_8, used to express

• <PREFIX>\_SEC\_VAR\_POWER\_ON\_CLEARED\_BATTERY\_BACKUP\_QM\_8, used

21 of 109 Document ID 128: AUTOSAR\_CP\_SWS\_MemoryMapping

an initialization policy refinement inside the SwAddrMethod name, e.g.:

to express that the memory is a special battery backup device.

possible to use alignment 16 bit instead of 8 bit for this structure.

• CLEARED, used for not explicitly initialized variables.

For more details and examples please refer to the table below.

mix up both types to deal with legacy code.

and will be removed in one of the next releases.

used for variables which shall survive resets only.

that the section contains NVRAM buffers.

so called pointers.

variables and constants of unknown size

INIT\_POLICY postfixes are:

after battery loss.

reset safe variables.

• <PREFIX>\_SEC\_VAR\_INIT\_INDETERMINATE\_QM\_8, used to express that the

• <PREFIX>\_SEC\_VAR\_INIT\_SELFINIT\_QM\_8, used to express that the mem-

Depending on the used SwAddrMethod one can derive options to map to individual

Note 1: For microcontrollers / processors which are equipped with Error Correction Codes (ECC), the hardware needs to initialize the according memory in case of under

• Any 'normal' system RAM without external supply, which needs to be initialized when the microcontroller voltage drops below a threshold as the ECC codes be-

• Any 'standby' supplied RAM, which needs to be initialized when the standby volt-

As a consequence POWER\_ON\_CLEARED symbols cannot be stored inside of those

Note 2: Please consider that microcontrollers / processors with embedded LBIST (Logical Build In Self Test), MBIST (Memory Build In Self Test) will initialize a specified amount of memory when those tests are executed. So these memory devices shall not

> **tion Time**

BSS uint8 my\_bss; /\* =0 \*/ any reset All objects are initialized to

DATA uint8 my\_data=5; All objects are initialized

any reset, copytable execution

PowerOn reset

**Behavior Note**

This is typically used for not explicitly initialized objects with a static storage duration.

This is typically used for either initialized or not explicitly initialized objects with a static storage duration.

Note: Depending on the used compiler it might not be possible to combine DATA and BSS initialization due to limited

This deviates from the C standard as all objects with a static storage duration shall be initialized before program startup (5.1.2 Execution environments).

#pragmas.

0 or null pointer as per C standard (6.7.8 Initialization clause 10).

All objects are initialized to 0 or null pointer as per C standard (6.7.8 Initialization clause 10).

All objects are initialized to 0 or null pointer, but only on Cold PowerOn reset or brownout reset. They are not overwritten on a regular warm reset (e.g. software reset, watchdog reset, external reset).

according to their initializer.

come invalid. This usually happens in case of a cold power on reset.

age drops below a threshold and the ECC codes become invalid.

section contains NVRAM buffers.

voltage due to lost ECC. This includes:

be used for POWER\_ON\_CLEARED.c

initialized variables

variables

Power-on cleared variables

**Init Policy Allowed for Type Example Initializa-**

BSS uint8 my\_bss; /\* =0 \*/

BSS uint8 my\_bss; Cold

**Table 7.1: Summary of Init Behavior**

22 of 109 Document ID 128: AUTOSAR\_CP\_SWS\_MemoryMapping

memory areas.

CLEARED Not explicitly

INIT Initialized

POWER\_ON\_ CLEARED

ory is a special battery backup device.

ModeSets and so to different memory devices in the target project.

<span id="page-22-0"></span>**[SWS\_MemMap\_00022]**

FIX>\_STOP\_SEC\_<NAME>

for software components.

Where:

OR

OR

AND

OR

<span id="page-22-1"></span>**[SWS\_MemMap\_00037]**

ASIL\_C, ASIL\_D

*Upstream requirements:* [SRS\\_BSW\\_00351](#page-15-2)

c

*Upstream requirements:* [SRS\\_BSW\\_00441,](#page-16-3) [SRS\\_BSW\\_00351](#page-15-2)

prefix built according to [SWS\_BSW\_00102].

[MemorySection](#page-88-0) has no [symbol](#page-89-0) attribute defined.

[orySection](#page-88-0) has a [symbol](#page-89-0) attribute defined.

ware Component Description have to be named with capital letters.

dThe keywords to be used before inclusion of the memory mapping header file shall use the templates <PREFIX>\_START\_SEC\_<NAME> or <PRE-

• <PREFIX> is the <MIP> for BSW modules, if no [SectionNamePrefix](#page-94-0) is defined for the [MemorySection](#page-88-0). <MIP> is the capitalized module implementation

• <PREFIX> is the [symbol](#page-89-0) (case sensitive) of the [SectionNamePrefix](#page-94-0) for BSW

• <PREFIX> is the [shortName](#page-90-0) (case sensitive) of the [AtomicSwComponentType](#page-75-2)

• <NAME> is the [shortName](#page-90-0) of the [MemorySection](#page-88-0) described in Basic Software Module Description or a Software Component Description (case sensitive) if the

• <NAME> is the [symbol](#page-89-0) of the [MemorySection](#page-88-0) described in Basic Software Module Description or a Software Component Description (case sensitive) if the [Mem-](#page-88-0)

Please note if the Memory Allocation Keywords shall appear in capital letters in the code the related [MemorySection](#page-88-0)s in the Basic Software Module Description or Soft-

dThe part <NAME> from [\[SWS\\_MemMap\\_00022\]](#page-22-0) may contain the following ASIL keywords to indicate the restriction/qualifications: {safety} = QM, ASIL\_A, ASIL\_B,

The {safety} tag is optional and indicates the maximum possible safety level. Downscaling in the project is possible inside memory mapping header files. If no {safety} keyword is added the default shall be treated as QM (without any ASIL qualification).c

23 of 109 Document ID 128: AUTOSAR\_CP\_SWS\_MemoryMapping

modules, if a [SectionNamePrefix](#page-94-0) is defined for the [MemorySection](#page-88-0).

<span id="page-23-0"></span>**[SWS\_MemMap\_00039]**

well as SwAddrMethod name.

memory sections.c

**Core Scope in MAKW or SwAddrMethod**

unset or GLOBAL

Examples:

hints are mentioned below.

LOCAL variables

code constants

variables code constants config data calibration constants

*Upstream requirements:* [SRS\\_BSW\\_00351](#page-15-2)

restrictions in memory access to one desired core.

dThe part <NAME> from [\[SWS\\_MemMap\\_00022\]](#page-22-0) shall contain the following {coreScope} keywords with the values GLOBAL as optional default without restrictions in memory access and LOCAL as mandatory alternative setting with

Consequently, the {coreScope} value GLOBAL shall not be written in the MAKW as

The usage of {coreScope} LOCAL is limited to the section types it is specified for. In addition for section types VAR, VAR\_FAST, VAR\_SLOW, INTERNAL\_VAR the usage of {coreScope} is only permitted for {INIT\_POLICY} equal to CLEARED or INIT. This restriction shall reduce the complexity of memory layouts and reduce the amount of memory holes due to typical allocation restrictions valid for non initialized

A detailed summary can be found in the following table. Further examples and usage

**Valid for Rationale Useful**

A symbol can be accessed (read, write, execute)

ModeSet with GLOBAL core scope can be used as allocation target. Thus, a symbol can be allocated

by any core in global address space. Any

close to a certain core using its GLOBAL

GLOBAL scope shall be used for any user API which shall be available to other BSW modules,

A local symbol can be accessed (read, write, execute) by the core it is mapped to only. Only ModeSets with LOCAL core scope of the desired

core can be used as allocation target.

**Table 7.2: Summary of Core Scope Behavior**

• ADC\_START\_SEC\_CODE - is allocated to GLOBAL scope, as GLOBAL is default

24 of 109 Document ID 128: AUTOSAR\_CP\_SWS\_MemoryMapping

ModeSets.

In this regard the [constr\_1402] in the document [\[4\]](#page-9-5) is defined.

SWC or the RTE.

AUTOSAR CP R24-11

**for**

SWC BSW RTE CDD

BSW CDD

• PWM\_KERNEL\_START\_SEC\_CODE\_LOCAL - is allocated to LOCAL scope and can

Finally, it is an integrator decision to map memory section with the GLOBAL as well as LOCAL property to a core specific memory section. For GLOBAL the allocation target can be utilized to optimize the performance if the majority of memory accesses will

When using LOCAL, one shall be aware that the call tree accessing the symbol needs to be executed within at least the right core or at most the right partition on the right core. This is because otherwise memory protection errors or access violations

More detailled recommendations on how to use the {coreScope} in an appro-

dFor all section types, the part <NAME> from [\[SWS\\_MemMap\\_00022\]](#page-22-0) may contain an optional vendor specific {refinement} tag. It shall be used to refine the allocation or initialization behavior (variables only). The used values are vendor specific and free of

Please note that the name part <NAME> according [\[SWS\\_MemMap\\_00022\]](#page-22-0) is provided either by [MemorySection](#page-88-0).[shortName](#page-90-0) or [MemorySection](#page-88-0).[symbol](#page-89-0). In order to provide the safety information the name part according [\[SWS\\_MemMap\\_00037\]](#page-22-1) needs to be part of the [MemorySection](#page-88-0).[shortName](#page-90-0) or [MemorySection](#page-88-0).[sym](#page-89-0)[bol](#page-89-0) respectively. To provide the core scope qualification the name part according [\[SWS\\_MemMap\\_00039\]](#page-23-0) needs to be part of the [MemorySection](#page-88-0).[shortName](#page-90-0) or

Therefore the usual patterns for Memory Allocation Keywords are

{PREFIX}\_START\_SEC\_CONFIG\_DATA\_{configClass}[\_{refinement}][\_{safety}]\_{ALIGNMENT} {PREFIX}\_STOP\_SEC\_CONFIG\_DATA\_{configClass}[\_{refinement}][\_{safety}]\_{ALIGNMENT}

{PREFIX}\_START\_SEC\_VAR\_{INIT\_POLICY}[\_{refinement}][\_{safety}][\_{coreScope}]\_{ALIGNMENT} {PREFIX}\_STOP\_SEC\_VAR\_{INIT\_POLICY}[\_{refinement}][\_{safety}][\_{coreScope}]\_{ALIGNMENT}

Those are applied in the recommendations provided in subsection [7.2.3,](#page-26-0) [7.2.4](#page-29-0) and

25 of 109 Document ID 128: AUTOSAR\_CP\_SWS\_MemoryMapping

{PREFIX}\_START\_SEC\_CONST[\_{refinement}][\_{safety}][\_{coreScope}]\_{ALIGNMENT} {PREFIX}\_STOP\_SEC\_CONST[\_{refinement}][\_{safety}][\_{coreScope}]\_{ALIGNMENT}

{PREFIX}\_START\_SEC\_CALIB[\_{refinement}][\_{safety}]\_{ALIGNMENT} {PREFIX}\_STOP\_SEC\_CALIB[\_{refinement}][\_{safety}]\_{ALIGNMENT} {PREFIX}\_START\_SEC\_CODE[\_{refinement}][\_{safety}][\_{coreScope}] {PREFIX}\_STOP\_SEC\_CODE[\_{refinement}][\_{safety}][\_{coreScope}]

might occur which usually lead to exceptional behaviour of the hardware.

be mapped to a dedicated core using the unique prefix

occur from a specific core.

<span id="page-24-0"></span>**[SWS\_MemMap\_00042]**

[MemorySection](#page-88-0).[symbol](#page-89-0).

subsection [7.2.5.](#page-32-0)

choice.c

priate way can be found in the document [\[7\]](#page-9-8).

*Upstream requirements:* [SRS\\_BSW\\_00351](#page-15-2)

**Resulting Prefix**

<span id="page-25-0"></span>**7.2.1 Splitting of Modules in allocatable Memory Parts**

being close to the main user of the feature.

*Upstream requirements:* [SRS\\_BSW\\_00351](#page-15-2)

*Upstream requirements:* [SRS\\_BSW\\_00351](#page-15-2)

Please note the example given in [7.4.5.](#page-55-0)

**<Msn> <vi> <ai> SectionNamePre-**

<span id="page-25-2"></span>**[SWS\_MemMap\_00040]**

<span id="page-25-3"></span>**[SWS\_MemMap\_00041]**

AUTOSAR BSW Module.

To increase the performance some multi core architectures work with core local memory areas. As a consequence the access speed to specific memory areas depends on the core where the code is executed. For instance a BSW module which is multi core capable by implementation of the Master/Satellite-approach is usually beneficial to split the interface of the BSW module from the "Master" functionality implementation. Another use case is to split a BSW module with several distinct features in different memory parts. Those memory parts are typically composed out of a set of sections (CODE, CONST, VAR) used or the implementation of the feature. This support that those memory parts can be assigned to set of physical controller memories

dWhen a BSW module is split into allocatable memory parts the <PREFIX> as described in [\[SWS\\_MemMap\\_00022\]](#page-22-0) shall be build up according to [constr\_4103] of [\[5\]](#page-9-6).c

dWhen a BSW module is split into allocatable memory parts all belonging [Memory-](#page-88-0)

**fix.Symbol**

defined)

Fls 142 Ext *undefined* FLS\_142\_EXT Adc *don't care undefined* ADC\_FEATURE ADC\_FEATURE

Adc *don't care undefined undefined* ADC

<span id="page-25-1"></span>**7.2.2 Config Constants versus non-config Constants**

(if SectionNamePrefix is

Fls 142 Ext FLS\_142\_EXT\_FEATURE FLS\_142\_EXT\_FEATURE

**Table 7.3: Summary of Section Name Prefix for BSW Modules**

There are basically two different kinds of constants in the implementation of an

26 of 109 Document ID 128: AUTOSAR\_CP\_SWS\_MemoryMapping

[Section](#page-88-0)s.[prefix](#page-88-1) needs to reference a [SectionNamePrefix](#page-94-0).c

1. Constants which are used to implement a configurable behavior. For the different config classes of config data (i.e. everything that is placed in <Mip>\_Lcfg.c

Note: {configClass} may only be PREBUILD or POSTBUILD. Thereby PRE-BUILD represents both Pre-Compile time and Link time configuration

2. Constants which are used to implement a fixed value which is not related to the configuration methodology of AUTOSAR. For non-config constants (i.e. everything that is placed in <Mip>.[ch] or <Mip>\_<Implementation Exten-

{PREFIX}\_START\_SEC\_VAR\_{INIT\_POLICY}[\_{refinement}][\_{safety}][\_{core

{PREFIX}\_STOP\_SEC\_VAR\_{INIT\_POLICY}[\_{refinement}][\_{safety}][\_{core

The name part \_{refinement} shall be used to refine the allocation or initialization behavior. The name part \_{safety} shall contain the safety integrity level with at most one of the strings QM,

The name part \_{coreScope} shall contain the core scope qualification with at most one of the

In the related SwAddrMethod one option attribute shall describe the safety integrity level with the possible values {safetyQM, safetyAsilA, safetyAsilB, safetyAsilC, safetyAsilD}. In case of safety

In the related SwAddrMethod one option attribute shall describe the core scope qualification with at most one of the possible values {coreGlobal, coreLocal}. In case of coreGlobal the attribute

ASIL\_A, ASIL\_B, ASIL\_C, ASIL\_D. In case of QM the name part may be omitted.

strings GLOBAL, LOCAL. In case of GLOBAL the name part may be omitted.

5

27 of 109 Document ID 128: AUTOSAR\_CP\_SWS\_MemoryMapping

sion>.[ch]) the Syntax of Memory Allocation Keywords are:

{PREFIX}\_START\_SEC\_CONST[\_{refinement}][\_{safety}][\_{coreScope}]\_{ALIGNMENT} {PREFIX}\_STOP\_SEC\_CONST[\_{refinement}][\_{safety}][\_{coreScope}]\_{ALIGNMENT}

and <Mip>\_PBcfg.c) the syntax of Memory Allocation Keywords are: {PREFIX}\_START\_SEC\_CONFIG\_DATA\_{configClass}[\_{refinement}][\_{safety}]\_{ALIGNMENT} {PREFIX}\_STOP\_SEC\_CONFIG\_DATA\_{configClass}[\_{refinement}][\_ {safety}]\_{ALIGNMENT}

data.

<span id="page-26-0"></span>**7.2.3 Variable Sections**

d

*Syntax of Memory Allocation Keyword*

*Memory Section Type* VAR

See table in [\[SWS\\_MemMap\\_00072\]](#page-31-0).

See table in [\[SWS\\_MemMap\\_00070\]](#page-30-0).

<span id="page-26-1"></span>**[SWS\_MemMap\_00060] Section Type VAR**

The following tables define keywords for variable sections:

*Upstream requirements:* [SRS\\_BSW\\_00437,](#page-16-2) [SRS\\_BSW\\_00351](#page-15-2)

Scope}]\_{ALIGNMENT}

Scope}]\_{ALIGNMENT}

QM the attribute may be omitted.

*Description* To be used for all global or static variables.

may be omitted.

4

{PREFIX}\_START\_SEC\_VAR\_FAST\_{INIT\_POLICY}[\_{refinement}][\_{safety}]

{PREFIX}\_STOP\_SEC\_VAR\_FAST\_{INIT\_POLICY}[\_{refinement}][\_{safety}]

To be used for all global or static variables that have at least one of the following properties:

Some platforms allow the use of bit instructions for variables located in this specific RAM area as

The name part \_{refinement} shall be used to refine the allocation or initialization behavior. The name part \_{safety} shall contain the safety integrity level with at most one of the strings QM,

The name part \_{coreScope} shall contain the core scope qualification with at most one of the

In the related SwAddrMethod one option attribute shall describe the safety integrity level with the possible values {safetyQM, safetyAsilA, safetyAsilB, safetyAsilC, safetyAsilD}. In case of safety

In the related SwAddrMethod one option attribute shall describe the core scope qualification with at most one of the possible values {coreGlobal, coreLocal}. In case of coreGlobal the attribute

{PREFIX}\_START\_SEC\_VAR\_SLOW\_{INIT\_POLICY}[\_{refinement}][\_{safety}]

{PREFIX}\_STOP\_SEC\_VAR\_SLOW\_{INIT\_POLICY}[\_{refinement}][\_{safety}]

5

28 of 109 Document ID 128: AUTOSAR\_CP\_SWS\_MemoryMapping

ASIL\_A, ASIL\_B, ASIL\_C, ASIL\_D. In case of QM the name part may be omitted.

strings GLOBAL, LOCAL. In case of GLOBAL the name part may be omitted.

*Section Initialization*

*Syntax of Memory Allocation Keyword*

*Status* --

{INIT\_POLICY}

<span id="page-27-0"></span>**[SWS\_MemMap\_00061] Section Type VAR\_FAST**

*Description* To be used for all global or static variables.

• accessed bitwise • frequently used

*Upstream requirements:* [SRS\\_BSW\\_00437,](#page-16-2) [SRS\\_BSW\\_00351](#page-15-2)

[\_{coreScope}]\_{ALIGNMENT}

[\_{coreScope}]\_{ALIGNMENT}

QM the attribute may be omitted.

may be omitted.

{INIT\_POLICY}

<span id="page-27-1"></span>**[SWS\_MemMap\_00062] Section Type VAR\_SLOW**

*Upstream requirements:* [SRS\\_BSW\\_00437,](#page-16-2) [SRS\\_BSW\\_00351](#page-15-2)

[\_{coreScope}]\_{ALIGNMENT}

[\_{coreScope}]\_{ALIGNMENT}

*Memory Section Type* VAR

*Status* --

*Section Initialization*

*Syntax of Memory Allocation Keyword*

*Policy*

c

d

• high number of accesses in source code

well as shorter addressing instructions. This saves code and runtime.

*Policy*

c

d

4

The name part \_{refinement} shall be used to refine the allocation or initialization behavior. The name part \_{safety} shall contain the safety integrity level with at most one of the strings QM,

The name part \_{coreScope} shall contain the core scope qualification with at most one of the

In the related SwAddrMethod one option attribute shall describe the safety integrity level with the possible values {safetyQM, safetyAsilA, safetyAsilB, safetyAsilC, safetyAsilD}. In case of safety

In the related SwAddrMethod one option attribute shall describe the core scope qualification with at most one of the possible values {coreGlobal, coreLocal}. In case of coreGlobal the attribute

{PREFIX}\_START\_SEC\_INTERNAL\_VAR\_{INIT\_POLICY}[\_{refinement}][\_{safety}]

{PREFIX}\_STOP\_SEC\_INTERNAL\_VAR\_{INIT\_POLICY}[\_{refinement}][\_{safety}]

The name part \_{refinement} shall be used to refine the allocation or initialization behavior. The name part \_{safety} shall contain the safety integrity level with at most one of the strings QM,

The name part \_{coreScope} shall contain the core scope qualification with at most one of the

In the related SwAddrMethod one option attribute shall describe the safety integrity level with the possible values {safetyQM, safetyAsilA, safetyAsilB, safetyAsilC, safetyAsilD}. In case of safety

In the related SwAddrMethod one option attribute shall describe the core scope qualification with at most one of the possible values {coreGlobal, coreLocal}. In case of coreGlobal the attribute

ASIL\_A, ASIL\_B, ASIL\_C, ASIL\_D. In case of QM the name part may be omitted.

strings GLOBAL, LOCAL. In case of GLOBAL the name part may be omitted.

29 of 109 Document ID 128: AUTOSAR\_CP\_SWS\_MemoryMapping

ASIL\_A, ASIL\_B, ASIL\_C, ASIL\_D. In case of QM the name part may be omitted.

strings GLOBAL, LOCAL. In case of GLOBAL the name part may be omitted.

*Description* To be used for all infrequently accessed global or static variables.

QM the attribute may be omitted.

may be omitted.

{INIT\_POLICY}

<span id="page-28-0"></span>**[SWS\_MemMap\_00063] Section Type INTERNAL\_VAR** *Upstream requirements:* [SRS\\_BSW\\_00437,](#page-16-2) [SRS\\_BSW\\_00351](#page-15-2)

[\_{coreScope}]\_{ALIGNMENT}

[\_{coreScope}]\_{ALIGNMENT}

QM the attribute may be omitted.

may be omitted.

{INIT\_POLICY}

*Description* To be used for global or static variables those are accessible from a calibration tool.

*Memory Section Type* VAR

*Status* --

*Section Initialization*

*Syntax of Memory Allocation Keyword*

*Memory Section Type* VAR

*Status* --

*Section Initialization*

*Policy*

c

*Policy*

c

d

{PREFIX}\_START\_SEC\_VAR\_SAVED\_ZONE\_{refinement}[\_{safety}]\_{ALIGNMENT} {PREFIX}\_STOP\_SEC\_VAR\_SAVED\_ZONE\_{refinement}[\_{safety}]\_{ALIGNMENT}

The name part \_{safety} shall contain the safety integrity level with at most one of the strings QM,

In the related SwAddrMethod one option attribute shall describe the safety integrity level with the possible values {safetyQM, safetyAsilA, safetyAsilB, safetyAsilC, safetyAsilD}. In case of safety

The name part \_{refinement} shall denote at least the specific content of the saved zone. In the related SwAddrMethod the sectionInitializationPolicy attribute shall be set to

ASIL\_A, ASIL\_B, ASIL\_C, ASIL\_D. In case of QM the name part may be omitted.

<span id="page-29-1"></span>**[SWS\_MemMap\_00064] Section Type VAR\_SAVED\_ZONE**

*Description* To be used for RAM buffers of variables saved in non volatile memory.

*Upstream requirements:* [SRS\\_BSW\\_00437,](#page-16-2) [SRS\\_BSW\\_00351](#page-15-2)

POWER-ON-CLEARED.

POWER-ON-CLEARED

<span id="page-29-0"></span>**7.2.4 Constant and Calibration Sections**

QM the attribute may be omitted.

The following tables define keywords for constant and calibration sections.

30 of 109 Document ID 128: AUTOSAR\_CP\_SWS\_MemoryMapping

d

*Syntax of Memory Allocation Keyword*

*Memory Section Type* VAR

*Status* --

*Section Initialization*

*Policy*

c

<span id="page-30-0"></span>**[SWS\_MemMap\_00070] Section Type CONST**

*Description* To be used for global or static constants.

• US microseconds • MS milli second • S second

scheduled with a higher or lower period.

QM the attribute may be omitted.

*Upstream requirements:* [SRS\\_BSW\\_00437,](#page-16-2) [SRS\\_BSW\\_00351](#page-15-2)

d

*Syntax of Memory Allocation Keyword*

*Memory Section Type* CONST

--

*Section Initialization*

*Syntax of Memory Allocation Keyword*

*Memory Section Type* CONST

--

*Section Initialization*

*Status* --

*Policy*

c

*Status* --

*Policy*

c

d

*Upstream requirements:* [SRS\\_BSW\\_00437,](#page-16-2) [SRS\\_BSW\\_00351](#page-15-2)

{PREFIX}\_START\_SEC\_CONST[\_{refinement}][\_{safety}]\_{ALIGNMENT} {PREFIX}\_STOP\_SEC\_CONST[\_{refinement}][\_{safety}]\_{ALIGNMENT}

this MemorySection. The name part \_{refinement} is optional. Units are:

For example: 100US, 400US, 1MS, 5MS, 10MS, 20MS, 100MS, 1S

<span id="page-30-1"></span>**[SWS\_MemMap\_00071] Section Type CONST\_SAVED\_RECOVERY\_ZONE**

{PREFIX}\_START\_SEC\_CONST\_SAVED\_RECOVERY\_ ZONE\_{refinement}[\_{safety}]\_{ALIGNMENT} {PREFIX}\_STOP\_SEC\_CONST\_SAVED\_RECOVERY\_ ZONE\_{refinement}[\_{safety}]\_{ALIGNMENT}

*Description* To be used for ROM buffers of variables saved in non volatile memory.

QM the attribute may be omitted.

The name part \_{refinement} is the typical period time value and unit of the ExecutableEntitys in

Please note that deviations from this typical period time are possible due to integration decisions (e.g. RTEEvent To Task Mapping). Further on in special modes of the ECU the code may be

The name part \_{safety} shall contain the safety integrity level with at most one of the strings QM,

In the related SwAddrMethod one option attribute shall describe the safety integrity level with the possible values {safetyQM, safetyAsilA, safetyAsilB, safetyAsilC, safetyAsilD}. In case of safety

The name part \_{refinement} shall denote at least the specific content of the recovery zone. The name part \_{safety} shall contain the safety integrity level with at most one of the strings QM,

In the related SwAddrMethod one option attribute shall describe the safety integrity level with the possible values {safetyQM, safetyAsilA, safetyAsilB, safetyAsilC, safetyAsilD}. In case of safety

ASIL\_A, ASIL\_B, ASIL\_C, ASIL\_D. In case of QM the name part may be omitted.

31 of 109 Document ID 128: AUTOSAR\_CP\_SWS\_MemoryMapping

ASIL\_A, ASIL\_B, ASIL\_C, ASIL\_D. In case of QM the name part may be omitted.

<span id="page-31-0"></span>**[SWS\_MemMap\_00072] Section Type CONFIG\_DATA** *Upstream requirements:* [SRS\\_BSW\\_00437,](#page-16-2) [SRS\\_BSW\\_00351](#page-15-2)

[\_{safety}]\_{ALIGNMENT}

[\_{safety}]\_{ALIGNMENT}

QM the attribute may be omitted.

values {configClassPreBuild, configClassPostBuild}.

POSTBUILD.

*Memory Section Type* CONFIG-DATA

--

<span id="page-31-1"></span>**[SWS\_MemMap\_00073] Section Type CALIB**

*Description* To be used for calibration constants.

--

individual allocation.

QM the attribute may be omitted.

*Upstream requirements:* [SRS\\_BSW\\_00437,](#page-16-2) [SRS\\_BSW\\_00351](#page-15-2)

*Section Initialization*

*Syntax of Memory Allocation Keyword*

*Memory Section Type* CALPRM

*Section Initialization*

*Status* --

*Policy*

c

*Status* --

*Policy*

c

d

individual allocation.

{PREFIX}\_START\_SEC\_CONFIG\_DATA\_{configClass}[\_{refinement}]

{PREFIX}\_STOP\_SEC\_CONFIG\_DATA\_{configClass}[\_{refinement}]

ASIL\_A, ASIL\_B, ASIL\_C, ASIL\_D. In case of QM the name part may be omitted.

{PREFIX}\_START\_SEC\_CALIB[\_{refinement}][\_{safety}]\_{ALIGNMENT} {PREFIX}\_STOP\_SEC\_CALIB[\_{refinement}][\_{safety}]\_{ALIGNMENT}

ASIL\_A, ASIL\_B, ASIL\_C, ASIL\_D. In case of QM the name part may be omitted.

32 of 109 Document ID 128: AUTOSAR\_CP\_SWS\_MemoryMapping

The name part \_{refinement} shall be used to refine the memory allocation keyword to allow

The name part \_{safety} shall contain the safety integrity level with at most one of the strings QM,

In the related SwAddrMethod one option attribute shall describe the safety integrity level with the possible values {safetyQM, safetyAsilA, safetyAsilB, safetyAsilC, safetyAsilD}. In case of safety

The name part \_{configClass} shall contain the configClass with one of the strings PREBUILD or

The name part \_{safety} shall contain the safety integrity level with at most one of the strings QM,

In the related SwAddrMethod one option attribute shall describe the safety integrity level with the possible values {safetyQM, safetyAsilA, safetyAsilB, safetyAsilC, safetyAsilD}. In case of safety

In the related SwAddrMethod one option attribute shall describe the configClass with the possible

The name part \_{refinement} shall be used to refine the memory allocation keyword to allow

*Description* Constants with attributes that show that they reside in one segment for module configuration.

d

*Syntax of Memory Allocation Keyword*

There are different kinds of execution code sections. This code sections shall be identified with dedicated keywords. If a section is not supported by the integrator and micro controller then be aware that the keyword is ignored. The table below defines recom-

> {PREFIX}\_START\_SEC\_CODE[\_{refinement}][\_{safety}][\_{coreScope}] {PREFIX}\_STOP\_SEC\_CODE[\_{refinement}][\_{safety}][\_{coreScope}]

this MemorySection. The name part \_{refinement} is optional. Units are:

For example: 100US, 400US, 1MS, 5MS, 10MS, 20MS, 100MS, 1S

The name part \_{refinement} is the typical period time value and unit of the ExecutableEntitys in

Please note that deviations from this typical period time are possible due to integration decisions (e.g. RTEEvent To Task Mapping). Further on in special modes of the ECU the code may be

The name part \_{safety} shall contain the safety integrity level with at most one of the strings QM,

The name part \_{coreScope} shall contain the core scope qualification with at most one of the

In the related SwAddrMethod one option attribute shall describe the safety integrity level with the possible values {safetyQM, safetyAsilA, safetyAsilB, safetyAsilC, safetyAsilD}. In case of safety

In the related SwAddrMethod one option attribute shall describe the core scope qualification with at most one of the possible values {coreGlobal, coreLocal}. In case of coreGlobal the attribute

ASIL\_A, ASIL\_B, ASIL\_C, ASIL\_D. In case of QM the name part may be omitted.

strings GLOBAL, LOCAL. In case of GLOBAL the name part may be omitted.

33 of 109 Document ID 128: AUTOSAR\_CP\_SWS\_MemoryMapping

<span id="page-32-0"></span>**7.2.5 Code Sections**

d

*Syntax of Memory Allocation Keyword*

mended keywords for code sections:

<span id="page-32-1"></span>**[SWS\_MemMap\_00080] Section Type CODE**

*Upstream requirements:* [SRS\\_BSW\\_00437,](#page-16-2) [SRS\\_BSW\\_00351](#page-15-2)

• US microseconds • MS milli second • S second

*Description* To be used for mapping code to application block, boot block, external flash etc.

scheduled with a higher or lower period.

QM the attribute may be omitted.

may be omitted.

--

*Memory Section Type* CODE

*Status* --

*Section Initialization*

*Policy*

c

{PREFIX}\_START\_SEC\_CODE\_FAST[\_{refinement}][\_{safety}][\_{coreScope}] {PREFIX}\_STOP\_SEC\_CODE\_FAST[\_{refinement}][\_{safety}][\_{coreScope}]

The FAST sections should be used when the execution does not happen in a well defined period times but with the knowledge of high frequent access and /or high execution time. For example, a

The name part \_{safety} shall contain the safety integrity level with at most one of the strings QM,

The name part \_{coreScope} shall contain the core scope qualification with at most one of the

In the related SwAddrMethod one option attribute shall describe the safety integrity level with the possible values {safetyQM, safetyAsilA, safetyAsilB, safetyAsilC, safetyAsilD}. In case of safety

In the related SwAddrMethod one option attribute shall describe the core scope qualification with at most one of the possible values {coreGlobal, coreLocal}. In case of coreGlobal the attribute

{PREFIX}\_START\_SEC\_CODE\_SLOW[\_{refinement}][\_{safety}][\_{coreScope}] {PREFIX}\_STOP\_SEC\_CODE\_SLOW[\_{refinement}][\_{safety}][\_{coreScope}]

The name part \_{refinement} shall be used to refine the memory allocation keyword to allow

ASIL\_A, ASIL\_B, ASIL\_C, ASIL\_D. In case of QM the name part may be omitted.

strings GLOBAL, LOCAL. In case of GLOBAL the name part may be omitted.

5

34 of 109 Document ID 128: AUTOSAR\_CP\_SWS\_MemoryMapping

The SLOW sections should be used when the execution does not happen in a well defined period times but with the knowledge of low frequent access. For example, a callback in case of seldom

The name part \_{safety} shall contain the safety integrity level with at most one of the strings QM,

The name part \_{coreScope} shall contain the core scope qualification with at most one of the

In the related SwAddrMethod one option attribute shall describe the safety integrity level with the possible values {safetyQM, safetyAsilA, safetyAsilB, safetyAsilC, safetyAsilD}. In case of safety

In the related SwAddrMethod one option attribute shall describe the core scope qualification with at most one of the possible values {coreGlobal, coreLocal}. In case of coreGlobal the attribute

The name part \_{refinement} shall be used to refine the memory allocation keyword to allow

ASIL\_A, ASIL\_B, ASIL\_C, ASIL\_D. In case of QM the name part may be omitted.

strings GLOBAL, LOCAL. In case of GLOBAL the name part may be omitted.

<span id="page-33-0"></span>**[SWS\_MemMap\_00081] Section Type CODE\_FAST** *Upstream requirements:* [SRS\\_BSW\\_00437,](#page-16-2) [SRS\\_BSW\\_00351](#page-15-2)

*Description* To be used for code that shall go into fast code memory segments.

callback for a frequent notification.

QM the attribute may be omitted.

individual allocation.

may be omitted.

<span id="page-33-1"></span>**[SWS\_MemMap\_00082] Section Type CODE\_SLOW** *Upstream requirements:* [SRS\\_BSW\\_00437,](#page-16-2) [SRS\\_BSW\\_00351](#page-15-2)

*Description* To be used for code that shall go into slow code memory segments.

--

error.

individual allocation.

may be omitted.

QM the attribute may be omitted.

*Memory Section Type* CODE

*Status* --

*Section Initialization*

*Syntax of Memory Allocation Keyword*

*Policy*

c

d

d

*Syntax of Memory Allocation Keyword*

4

*Description* To be used for mapping callouts of the BSW Modules which shall typically use the global linker

{PREFIX}\_START\_SEC\_CALLOUT\_CODE[\_{refinement}][\_{safety}][\_{coreScope}] {PREFIX}\_STOP\_SEC\_CALLOUT\_CODE[\_{refinement}][\_{safety}][\_{coreScope}]

The name part \_{refinement} shall be used to refine the memory allocation keyword to allow

ASIL\_A, ASIL\_B, ASIL\_C, ASIL\_D. In case of QM the name part may be omitted.

strings GLOBAL, LOCAL. In case of GLOBAL the name part may be omitted.

35 of 109 Document ID 128: AUTOSAR\_CP\_SWS\_MemoryMapping

The name part \_{safety} shall contain the safety integrity level with at most one of the strings QM,

The name part \_{coreScope} shall contain the core scope qualification with at most one of the

In the related SwAddrMethod one option attribute shall describe the safety integrity level with the possible values {safetyQM, safetyAsilA, safetyAsilB, safetyAsilC, safetyAsilD}. In case of safety

In the related SwAddrMethod one option attribute shall describe the core scope qualification with at most one of the possible values {coreGlobal, coreLocal}. In case of coreGlobal the attribute

*Memory Section Type* CODE

*Status* --

--

<span id="page-34-0"></span>**[SWS\_MemMap\_00083] Section Type CALLOUT\_CODE** *Upstream requirements:* [SRS\\_BSW\\_00437,](#page-16-2) [SRS\\_BSW\\_00351](#page-15-2)

settings for callouts.

individual allocation.

may be omitted.

--

QM the attribute may be omitted.

*Section Initialization*

*Syntax of Memory Allocation Keyword*

*Memory Section Type* CODE

*Status* --

*Section Initialization*

*Policy*

c

*Policy*

c

d

*Upstream requirements:* [SRS\\_BSW\\_00006,](#page-15-5) [SRS\\_BSW\\_00306,](#page-15-6) [SRS\\_BSW\\_00345,](#page-15-7) [SRS\\_BSW\\_-](#page-15-2)

dEach AUTOSAR basic software module and software component shall wrap declaration and definition of code, variables and constants using the following mechanism:

3. Declaration/definition of code, variables or constants belonging to the specified

Note: In between 1 to 5 there shall be no other preprocessor code added. This would prevent correct interpretation of source code and cause later preprocessor errors.

Note: For code which is invariably implemented as inline function the wrapping

The implementations of AUTOSAR basic software modules or AUTOSAR software components are not allowed to rely on an implicit assignment of objects to default sections because properties of default sections are platform and tool dependent. There-

For code which is implemented with the LOCAL\_INLINE macro of the "Compiler.h" the wrapping with Memory Allocation Keywords is required. In the case that the LO-CAL\_INLINE is set to the inline keyword of the compiler the related Memory Allocation Keywords shall not define any linker section assignments or change the addressing behavior because this is already set by the environment of the calling function where the code is inlined. In the case that the LOCAL\_INLINE is set to empty the related Memory Allocation Keywords shall be configured like for regular code. For code which his implemented with the INLINE macro of the "Compiler.h" the wrapping with Memory Allocation Keywords is required at least for the code which is remaining if INLINE is set

Please note as well that in the Basic Software Module Description the [MemorySec](#page-88-0)[tion](#page-88-0) related to the used Memory Allocation Keywords has to document the usage of INLINE and LOCAL\_INLINE in the option attribute. For further information see [\[5\]](#page-9-6).

Additional option attribute values are predefined in document [\[4\]](#page-9-5), [TPS\_SWCT\_-

36 of 109 Document ID 128: AUTOSAR\_CP\_SWS\_MemoryMapping

[00351,](#page-15-2) [SRS\\_BSW\\_00477](#page-16-4)

1. Definition of start symbol for module memory section

4. Definition of stop symbol for module memory section

fore this style of code implementation is not platform independent.

2. Inclusion of the memory mapping header file

5. Inclusion of the memory mapping header file

with Memory Allocation Keywords is not required.c

<span id="page-35-0"></span>**[SWS\_MemMap\_00003]**

section

**Application hint:**

**Application hint:**

to empty.

01456].

The inclusion of the memory mapping header files within the code is a MISRA violation. As neither executable code nor symbols are included (only pragmas) this violation is

The start and stop symbols for section control are configured with section identifiers defined in the inclusion of memory mapping header file. For details on configuring

*Upstream requirements:* [SRS\\_BSW\\_00306,](#page-15-6) [SRS\\_BSW\\_00351,](#page-15-2) [SRS\\_BSW\\_00477](#page-16-4)

*Upstream requirements:* [SRS\\_BSW\\_00306,](#page-15-6) [SRS\\_BSW\\_00351,](#page-15-2) [SRS\\_BSW\\_00477](#page-16-4)

variable, this variable must be moved to file static scope.

**Application hint concerning callout sections:**

dEach AUTOSAR basic software module and software component shall support, for all C-objects, the configuration of the assignation to one of the memory types (code,

dMemory mapping header files shall not be included inside the body of a function.c

The goal of this requirement is to support compiler which do not support #pragma inside the body of a function. To force a special memory mapping of a function's static

According [SWS\_BSW\_00135] an individual set of memory allocation keywords per callout function shall be used. This provides on one hand a high flexibility for the configuration of memory allocation. On the other hand this bears the risk of high configuration effort for the [MemMap](#page-60-4) module because all individual memory sections have to

37 of 109 Document ID 128: AUTOSAR\_CP\_SWS\_MemoryMapping

an approved exception without side effects.

sections see " [Configuration specification"](#page-60-0).

<sup>1</sup> #define EEP\_START\_SEC\_VAR\_INIT\_16

<sup>4</sup> static uint16 EepRemainingBytes = 16; <sup>5</sup> #define EEP\_STOP\_SEC\_VAR\_INIT\_16

<sup>3</sup> static uint16 EepTimer = 100;

For example (BSW Module):

<sup>2</sup> #include "Eep\_MemMap.h"

<sup>6</sup> #include "Eep\_MemMap.h"

 #define Abc\_START\_SEC\_CODE #include "Abc\_MemMap.h" /\* --- Write a Code here \*/ #define Abc\_STOP\_SEC\_CODE #include "Abc\_MemMap.h"

**Example 7.2**

**Example 7.3**

For example (SWC):

<span id="page-36-0"></span>**[SWS\_MemMap\_00018]**

variables and constants).c

<span id="page-36-1"></span>**[SWS\_MemMap\_00023]**

be configured for the MemMap header file generation. To ease the integration of such callout sections it is recommended that in the Basic Software Module Description all [MemorySection](#page-88-0)s which are describing callouts and which typically are treated with the same linker properties should refer to the identical [SwAddrMethod](#page-94-1). According the recommended memory sections in section [7.2.5](#page-32-0) "code sections" the [SwAddrMethod](#page-94-1)

> **<SHORT-NAME>**COM\_SOMECALLOUT\_CODE**</SHORT-NAME> <SW-ADDRMETHOD-REF DEST=**"SW-ADDR-METHOD"**>**/

This enables the integrater either to configer all of the memory sections identical with the means of the [MemMapGenericMapping](#page-70-0) and additionally to handle the special cases individually with the means of the [MemMapSectionSpecificMapping](#page-72-0). See

*Upstream requirements:* [SRS\\_BSW\\_00328,](#page-15-4) [SRS\\_BSW\\_00006,](#page-15-5) [SRS\\_BSW\\_00306,](#page-15-6) [SRS\\_BSW\\_-](#page-15-2)

dThe memory mapping header files shall provide a mechanism to select different code, variable or constant sections by checking the definition of the module specific Memory Allocation Key Words for starting a section (see [\[SWS\\_MemMap\\_00038\]](#page-18-1)). Code, vari-

dEach BSW memory mapping header file shall support the Memory Allocation Keywords to start and to stop a section for each belonging [MemorySection](#page-88-0) defined in a

dAll [MemorySection](#page-88-0)s defined in a [BswImplementation](#page-76-0) belong to the {Mip}\_MemMap.h memory mapping header file if the [BswImplementation](#page-76-0) does NOT contain a [DependencyOnArtifact](#page-80-0) as [requiredArtifact](#page-85-0).[DependencyOnArti-](#page-80-0)

38 of 109 Document ID 128: AUTOSAR\_CP\_SWS\_MemoryMapping

ables or constants declared after this selection shall be mapped to this section.c

AUTOSAR\_MemMap/SwAddrMethods/CALLOUT\_CODE**</SW-**

defined by AUTOSAR would have the reference path:

/AUTOSAR\_MemMap/SwAddrMethods/CALLOUT\_CODE

as well the example [7.4.4](#page-53-0) [Callout sections](#page-53-0)

[00351](#page-15-2)

<span id="page-37-1"></span>**[SWS\_MemMap\_00005]**

<span id="page-37-2"></span>**[SWS\_MemMap\_00026]**

<span id="page-37-3"></span>**[SWS\_MemMap\_00033]**

[fact](#page-80-0).[category](#page-84-0) = MEMMAPc

*Upstream requirements:* [SRS\\_BSW\\_00351](#page-15-2)

*Upstream requirements:* [SRS\\_BSW\\_00351](#page-15-2)

**<MEMORY-SECTION>**

**</MEMORY-SECTION>**

**ADDRMETHOD-REF>**

<span id="page-37-0"></span>**7.3 Requirements on Memory Mapping Header Files**

[BswImplementation](#page-76-0) which is part of the input configuration.c

For instance:

Please note also [\[SWS\\_MemMap\\_00032\]](#page-13-0).

*Upstream requirements:* [SRS\\_BSW\\_00351](#page-15-2)

Please note also [\[SWS\\_MemMap\\_00028\]](#page-12-4).

*Upstream requirements:* [SRS\\_BSW\\_00351](#page-15-2)

Please note also [\[SWS\\_MemMap\\_00028\]](#page-12-4).

*Upstream requirements:* [SRS\\_BSW\\_00351](#page-15-2)

ated of this software component type.c

*Upstream requirements:* [SRS\\_BSW\\_00306,](#page-15-6) [SRS\\_BSW\\_00351](#page-15-2)

including of the memory mapping header file.c

dAll [MemorySection](#page-88-0) defined in a [BswImplementation](#page-76-0) belong to the memory mapping header file defined by the attribute [requiredArtifact](#page-85-0).[artifactDescrip](#page-80-1)[tor](#page-80-1).[shortLabel](#page-82-0) if the [BswImplementation](#page-76-0) does contain exactly one [Depen](#page-80-0)[dencyOnArtifact](#page-80-0) as [requiredArtifact](#page-85-0).[DependencyOnArtifact](#page-80-0).[category](#page-84-0)

dAll [MemorySection](#page-88-0) defined in a [BswImplementation](#page-76-0) and associated with the identical [SectionNamePrefix](#page-94-0) belong to the memory mapping header file defined by the attribute [requiredArtifact](#page-85-0).[artifactDescriptor](#page-80-1).[shortLabel](#page-82-0) of the [DependencyOnArtifact](#page-80-0) which is referenced by the [SectionNamePrefix](#page-94-0) with a

In this case the if the BswImplementation may contain several [DependencyOnArti](#page-80-0)[fact](#page-80-0) as with [requiredArtifact](#page-85-0). [DependencyOnArtifact](#page-80-0).[category](#page-84-0) = MEMMAP This will be used to describe an ICC2 cluster with one [BswModuleDescription](#page-77-0).

dThe software component type specific memory mapping header file {component-TypeName}\_MemMap.h shall support the Memory Allocation Keywords to start and to stop a section for each [MemorySection](#page-88-0) defined in a [SwcImplementation](#page-96-0) associ-

dThe selected section shall be activated, if the section start macro is defined before

Before first usage of a memory mapping header file in a compilation unit it shall be ensured that all symbols are redirected to either default sections or special sections to

39 of 109 Document ID 128: AUTOSAR\_CP\_SWS\_MemoryMapping

<span id="page-38-2"></span>**[SWS\_MemMap\_00034]**

<span id="page-38-3"></span>**[SWS\_MemMap\_00035]**

[implementedIn](#page-94-2) reference.c

<span id="page-38-1"></span>**[SWS\_MemMap\_00027]**

<span id="page-38-0"></span>**[SWS\_MemMap\_00015]**

**Assumption of use**:

= MEMMAPc

collect those symbols if supported by the compiler / linker. This ensures that symbols

dIf a section is selected, pragmas shall be set in a way to control the compiler / linker

Please note that after selecting a section all symbols not covered by the selection are

dThe selected section shall be deactivated, if the section stop macro is defined before

dIf a section is deselected the settings used before starting the section shall be restored

dThe selection of a section shall not be nested and only influence one of the three

The used pragmas behind a section shall be selected according to the manual of the

constants created by the compiler according to its optimization strategy.

• According to [\[SWS\\_MemMap\\_00043\]](#page-39-2) the combination of code and constant pragmas below the same code section might be required to allow allocation of

• Setting combined pragmas for data as well as bss for allocation of variables under the same section might be useful to support initialized and uninitialized variables using the same initialization policy setting inside a section e.g., INIT can be used

• Setting #pragmas for unused symbol types to undefined values shall be done to

40 of 109 Document ID 128: AUTOSAR\_CP\_SWS\_MemoryMapping

with missing or wrong memory allocation can be detected.

*Upstream requirements:* [SRS\\_BSW\\_00437,](#page-16-2) [SRS\\_BSW\\_00351](#page-15-2)

so that the intended symbol types are allocated properly.c

treated by the default settings (see Assumption of Use).

*Upstream requirements:* [SRS\\_BSW\\_00306,](#page-15-6) [SRS\\_BSW\\_00351](#page-15-2)

*Upstream requirements:* [SRS\\_BSW\\_00437,](#page-16-2) [SRS\\_BSW\\_00351](#page-15-2)

*Upstream requirements:* [SRS\\_BSW\\_00306,](#page-15-6) [SRS\\_BSW\\_00351](#page-15-2)

to initialize data to value and bss to zero similarly.

handle inaccurate non-handled symbols.

different symbol types of code, variables, or constants concurrently.c

used compiler / linker. In addition, the following hints might be considered:

including of the memory mapping header file.c

<span id="page-39-2"></span>**[SWS\_MemMap\_00043]**

<span id="page-39-0"></span>**[SWS\_MemMap\_00006]**

<span id="page-39-3"></span>**[SWS\_MemMap\_00044]**

<span id="page-39-1"></span>**[SWS\_MemMap\_00016]**

**Application hint**:

if supported by the compiler / linker.c

<span id="page-40-0"></span>**[SWS\_MemMap\_00047]**

**Rationale**:

**Usage hint**:

used.

*Upstream requirements:* [RS\\_Arti\\_00028](#page-15-8)

tools tuning the memory allocation.

*Upstream requirements:* [SRS\\_BSW\\_00351](#page-15-2)

*Upstream requirements:* [SRS\\_BSW\\_00351](#page-15-2)

*Upstream requirements:* [SRS\\_BSW\\_00351](#page-15-2)

*Upstream requirements:* [SRS\\_BSW\\_00351](#page-15-2)

<span id="page-40-1"></span>**[SWS\_MemMap\_00007]**

preprocessor check.c

<span id="page-40-2"></span>**[SWS\_MemMap\_00011]**

<span id="page-40-3"></span>**[SWS\_MemMap\_00013]**

<span id="page-40-4"></span>**[SWS\_MemMap\_00045]**

software components.c

tion effort.c

dTo support the function level tracing according to RS\_DebugTraceProfile [\[8\]](#page-9-9) it shall be possible to extend or replace the section name by the symbol and object file name. This allows a grouping of those symbols (functions, tasks, runnables) to one and the

For the purpose of function level tracing it is required to group all relevant symbols into a contiguous memory area regardless of the previously used memory allocation keyword applied to it. But due to the fact, that usually several symbols share the same memory allocation keyword the section names need to be altered when generating the memory allocation header files to catch those in the locator file or by additional postprocessing

Adding the symbol name to the section will cause significant build time impact depending on the used compiler. So it should be applied only when function level tracing is

dThe memory mapping header files shall check if they have been included with a valid Memory Allocation Keyword and in a valid - not nested - sequence (no START preceded by a START, no STOP without the corresponding START). This shall be done by a

dThe memory mapping header files shall undefine the module or software component

dThe memory mapping header files shall use if-else structures to reduce the compila-

dThe memory mapping header shall not contain sections of other BSW modules or

41 of 109 Document ID 128: AUTOSAR\_CP\_SWS\_MemoryMapping

specific Memory Allocation Key Words for starting or stopping a section.c

same memory group for tracing inside the linker invocation file (locator file).c

<span id="page-41-0"></span>**[SWS\_MemMap\_00046]**

**Rationale**:

**Example 7.4**

*Upstream requirements:* [SRS\\_BSW\\_00351](#page-15-2)

as shown in the following example:

 /\* Keyword evaluation \*/ #if defined {START\_MAKW} #undef MEMMAP\_ERROR #undef {START\_MAKW}

/\* pragma start \*/

 #elif defined {STOP\_MAKW} #undef MEMMAP\_ERROR #undef {STOP\_MAKW}

{RESTORE\_PRAGMAS}

#elif defined {STOP\_MAKW}

#ifdef MEMMAP\_SEQUENCE\_OPEN

/\* unhandled pragma start \*/

 /\* unhandled pragma end \*/ #undef MEMMAP\_SEQUENCE\_OPEN

/\* pragma end \*/

{PRAGMAS}

#else

#endif

#else

 #endif #else

 #endif #endif

...

...

#ifndef MEMMAP\_SEQUENCE\_OPEN

#define MEMMAP\_SEQUENCE\_OPEN

#define MEMMAP\_ERROR

/\* Initialization of overall error handling \*/

#define MEMMAP\_SEQUENCE\_OPEN\_{SEQUENCE\_MAKW}

#ifdef MEMMAP\_SEQUENCE\_OPEN\_{SEQUENCE\_MAKW}

#undef MEMMAP\_SEQUENCE\_OPEN\_{SEQUENCE\_MAKW}

#if defined {START\_MAKW} /\* Next MAKW \*/

wrong STOP section statement!"

 #error "{FileName}: {SEQUENCE\_MAKW}: Please STOP the sequence before, START must not be followed by START!"

#error "{FileName}: {SEQUENCE\_MAKW}: START section is followed by

before STOP statement! STOP must not be followed by STOP!"

#error "{FileName}: {SEQUENCE\_MAKW}: No START statement given

42 of 109 Document ID 128: AUTOSAR\_CP\_SWS\_MemoryMapping

dThe memory mapping header files shall be used for memory allocation purpose only.c

As the memory mapping header files are usually generated or hand coded by the integration responsible party one can not assume that specific definitions will be provided.

According to previous requirements, the memory mapping header can be implemented

<sup>39</sup> #endif

<sup>47</sup> #endif

<sup>43</sup> /\* Error evaluation \*/ <sup>44</sup> #ifdef MEMMAP\_ERROR <sup>45</sup> #undef MEMMAP\_ERROR

file!"

The used wildcards shall have the following meaning:

**Wildcard Explanation Example**

START/STOP

allocation

unhandled sections

Memory Mapping Header File

{SEQUENCE\_MAKW} Keyword without

{PRAGMAS} Pragmas used for

{FileName} Name of the

{RESTORE\_PRAGMAS} Pragmas for

those non-handled objects.

**Note**:

<sup>46</sup> #error "{FileName}: Undefined or missing START / STOP statement,

{START\_MAKW} Start MAKW ADC\_START\_SEC\_VAR\_INIT\_ASIL\_B\_32 {STOP\_MAKW} Stop MAKW ADC\_STOP\_SEC\_VAR\_INIT\_ASIL\_B\_32

please check your source code or re-generate the MemMap Header

ADC\_SEC\_VAR\_INIT\_ASIL\_B\_32

/\* Example Altium CTC \*/ #pragma section fardata "ram.partition\_asil\_b.32" #pragma section farbss "ram.partition\_asil\_b.32"

/\* Example Altium CTC \*/

#pragma section code "unhandled" #pragma section rodata "unhandled"

#pragma section fardata "unhandled" #pragma section farbss "unhandled" #pragma section code "unhandled" #pragma section rodata "unhandled"

Adc\_MemMap.h

#pragma clear

**Table 7.4: MemMap Wildcards**

Since its error prone to determine expected properties for memory which is not explicitly handled by Memory Allocation Key Words usually those symbols are treated in a way to cause linker errors. The unhandled or default sections might be used to catch

43 of 109 Document ID 128: AUTOSAR\_CP\_SWS\_MemoryMapping

40 <sup>41</sup> ... 42

CODE: SwAddrMethod

+swAddrmethod

+memorySection

CODE: MemorySection

sectionType = code

Run1: RunnableEntity symbol = Run1

The examples in this section shall illustrate the relationship between the Basic Software Module Descriptions, Software Component Descriptions, the ECU configuration of the

The following example shows [ApplicationSwComponentType](#page-75-3) "MySwc" which contains in its [SwcInternalBehavior](#page-96-1) a [RunnableEntity](#page-90-1) "Run1". The [RunnableEn](#page-90-1)[tity](#page-90-1) "Run1" references the [SwAddrMethod](#page-94-1) "CODE" which [sectionType](#page-94-3) attribute is set to [code](#page-89-1). This expresses the request to allocate the [RunnableEntity](#page-90-1) code into

RTE contract relevant

+swAddrmethod

MemMap relevant

**Figure 7.1: Example of [ApplicationSwComponentType](#page-75-3) with code section**

According the SWS RTE [\[9\]](#page-9-10) the Runnable Entity prototype in the Application Header

Runnable Entity prototype in Application Header File Rte\_MySwc.h according

44 of 109 Document ID 128: AUTOSAR\_CP\_SWS\_MemoryMapping

+runnable

+resourceConsumption

MySwcResources: ResourceConsumption

Memory Mapping and the Memory Mapping header files.

<span id="page-43-0"></span>**7.4 Usage Examples**

<span id="page-43-1"></span>**7.4.1 Code Section**

a code section with the name "CODE".

IB\_MySwc: SwcInternalBehavior

+behavior

+internalBehavior

**Example 7.5**

SWS\_Rte\_7194

Impl\_MySwc: SwcImplementation

File of the software component is emitted as:

<sup>1</sup> #define MySwc\_START\_SEC\_CODE <sup>2</sup> #include "MySwc\_MemMap.h"

MySwc: ApplicationSwComponentType

3

5

<sup>4</sup> void MySwc\_Run1(void);

<sup>6</sup> #define MySwc\_STOP\_SEC\_CODE <sup>7</sup> #include "MySwc\_MemMap.h"

egy defined by [SwAddrMethod](#page-94-1) "CODE".

which shall be located to same [MemorySection](#page-88-0).

Please note that the same Memory Allocation Keywords have to be used for the function definition of "MySwc\_Run1" and all other functions of the Software Component

The [SwcImplementation](#page-96-0) "Impl\_MySwc" associated with the [ApplicationSwCom](#page-75-3)[ponentType](#page-75-3) "MySwc" defines that it uses a [MemorySection](#page-88-0) named CODE. The [MemorySection](#page-88-0) "CODE" refers to [SwAddrMethod](#page-94-1) "CODE". This indicates that the module specific (abstract) memory section CODE share a common addressing strat-

45 of 109 Document ID 128: AUTOSAR\_CP\_SWS\_MemoryMapping

:EcucTextualParamValue value = #pragma section code "fls\_code" CR LF #pragma ....

definition = MemMapAddressingModeStart

:EcucTextualParamValue value = #pragma section code "illegal" CR LF #pragma ....

+parameterValue

definition = MemMapAddressingModeStop

SWC / BSWM Description

**Figure 7.2: Example of [MemMap](#page-60-4) configuration for a code section**

46 of 109 Document ID 128: AUTOSAR\_CP\_SWS\_MemoryMapping

CNF\_SEC\_CODE: EcucContainerValue definition = MemMapGenericMapping

+subContainer

CNF\_DEFAULT: EcucContainerValue definition = MemMapAllocation

+container +parameterValue

+referenceValue

+referenceValue

lowerMultiplicity = 0 upperMultiplicity = 1

implementationConfigVariant = VariantPreCompile

MemMap Ecuc Parameter Value Description

MemMap: EcucModuleDef

(from MemMap)

+definition

MemMap: EcucModuleConfigurationValues

+value

CODE\_INTERNAL: EcucContainerValue definition = MemMapAddressingModeSet

+container

+subContainer

CODE\_INTERNAL: EcucContainerValue definition = MemMapAddressingMode

:EcucReferenceValue definition = MemMapAddressingModeSelection

:EcucReferenceValue definition = EcucMemoryMappingSwAddrMethodRef

CODE: SwAddrMethod

sectionType = code

+value

With the means of the [MemMapGenericMapping](#page-70-0) "CNF\_SEC\_CODE" Memory Mapping is configured that all module specific (abstract) memory sections referring to [SwAddrMethod](#page-94-1) "CODE" are using the [MemMapAddressingModeSet](#page-61-1) "CODE\_INTERNAL". [MemMapAddressingModeSet](#page-61-1) "CODE\_INTERNAL" defines the proper statements to start and to stop the mapping of code to the specific linker sec-

With this information the Memory Allocation Header for the Software Component shall

The following example shows [ApplicationSwComponentType](#page-75-3) "MySwc" which contains in its [SwcInternalBehavior](#page-96-1) two [VariableDataPrototype](#page-104-1)s "FooBar"

The [VariableDataPrototype](#page-104-1) "FooBar" references a [ImplementationDataType](#page-86-1) which is associated to a [SwBaseType](#page-95-1) defining [baseTypeSize](#page-76-1) = 8. This denotes a

The [VariableDataPrototype](#page-104-1) "EngSpd" references a [Implementation-](#page-86-1)[DataType](#page-86-1) which is associated to a [SwBaseType](#page-95-1) defining [baseTypeSize](#page-76-1) = 16. This

Both [VariableDataPrototype](#page-104-1)s references the [SwAddrMethod](#page-94-1) "VAR\_FAST\_INIT" which [sectionType](#page-94-3) attribute is set to "var" and the [memoryAllocationKeyword-](#page-94-4)

This denotes that the variables implementing the associated [VariableDataProto-](#page-104-1)

47 of 109 Document ID 128: AUTOSAR\_CP\_SWS\_MemoryMapping

[type](#page-104-1)s have to be sorted according their size into different [MemorySection](#page-88-0)s.

tions by the usage of the related Memory Allocation Keywords.

variable size of 8 bit for the data implementing "FooBar".

[Policy](#page-94-4) is set to [addrMethodShortNameAndAlignment](#page-87-0).

denotes a variable size of 16 bit for the data implementing "EngSpd".

implement the following MAKW:

• MySwc\_START\_SEC\_CODE

• MySwc\_STOP\_SEC\_CODE

<span id="page-46-0"></span>**7.4.2 Fast Variable Section**

and "EngSpd"'.

VAR\_FAST\_INIT: SwAddrMethod

memoryAllocationKeywordPolicy = AddrMethodShortNameAndAlignment

+swAddrMethod

uint8: ImplementationDataType

«atpVariation» :SwDataDefProps

uint8: BaseType baseTypeSize = 8

+baseType

+swDataDefProps

uint16: ImplementationDataType

+swDataDefProps

«atpVariation» :SwDataDefProps

«atpVariation» :SwDataDefProps

uint16: BaseType baseTypeSize = 16

+baseType

+swDataDefProps

«atpVariation» :SwDataDefProps

SWC Description

FooBar: VariableDataPrototype

EngSpd: VariableDataPrototype

+implicitInterRunnableVariable

ables according their size and to allocate additional buffers.

+explicitInterRunnableVariable

+type

**Figure 7.3: Example of [ApplicationSwComponentType](#page-75-3) with [VariableDataProto-](#page-104-1)**

Please note that in this example both [VariableDataPrototype](#page-104-1)s have to be implemented by RTE. The RTE again has to provide a BSW Module description defining the used [MemorySection](#page-88-0)s. Further on the RTE might allocate additional buffer for instance to implement implicit communication behavior. In this example the RTE uses four different [MemorySection](#page-88-0)s "VAR\_FAST\_INIT\_8", "VAR\_FAST\_INIT\_16"', "VAR\_FAST\_INIT\_TASK\_BUF\_8" and "VAR\_FAST\_INIT\_TASK\_BUF\_16" to sort vari-

48 of 109 Document ID 128: AUTOSAR\_CP\_SWS\_MemoryMapping

IB\_MySwc: SwcInternalBehavior

+internalBehavior

Impl\_MySwc: SwcImplementation

+behavior

**[type](#page-104-1)s**

MySwc: ApplicationSwComponentType

sectionType = var

+swDataDefProps

+type

sectionInitializationPolicy = init

+swAddrMethod

VAR\_FAST\_INIT\_8: MemorySection

VAR\_FAST\_INIT\_16: MemorySection

VAR\_FAST\_INIT\_TASK\_BUF\_8: MemorySection

VAR\_FAST\_INIT\_TASK\_BUF\_16: MemorySection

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

All of these [MemorySection](#page-88-0)s are associated with the [SwAddrMethod](#page-94-1) "VAR\_FAST\_INIT" This indicates that the module specific (abstract) memory sections "VAR\_FAST\_INIT\_8", "VAR\_FAST\_INIT\_16", "VAR\_FAST\_INIT\_TASK\_BUF\_8" and "VAR\_FAST\_INIT\_TASK\_BUF\_16" share a common addressing strategy defined by

49 of 109 Document ID 128: AUTOSAR\_CP\_SWS\_MemoryMapping

RTE\_xyz\_resources: ResourceConsumption

RTE: BswModuleDescription

RTE\_xyz: BswInternalBehavior

+internalBehavior

+behavior

RTE\_xyz: BswImplementation

[SwAddrMethod](#page-94-1) "VAR\_FAST\_INIT".

+resourceConsumption

AUTOSAR CP R24-11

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

**Figure 7.5: Example of [MemMap](#page-60-4) configuration for a data section**

50 of 109 Document ID 128: AUTOSAR\_CP\_SWS\_MemoryMapping

definition = MemMapAddressingModeStart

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

+parameterValue

+parameterValue

+subContainer

+parameterValue

+parameterValue

+parameterValue

+parameterValue

definition = MemMapAddressingModeSet

lowerMultiplicity = 0 upperMultiplicity = 1

VAR\_INIT\_NEAR\_16: EcucContainerValue definition = MemMapAddressingMode

+subContainer

The ECU Configuration of Memory Mapping defines a [MemMapAddressingModeSet](#page-61-1) "VAR\_NEAR\_INIT" This supports the [sectionType](#page-94-3) = [var](#page-89-2), [sectionInitializa](#page-94-5)[tionPolicy](#page-94-5) = "INIT" and [memoryAllocationKeywordPolicy](#page-94-4) = [addrMethod-](#page-87-0)[ShortNameAndAlignment](#page-87-0). In this example [MemMapAddressingMode](#page-66-1)s are shown for the alignment 8 and 16 ([MemMapAlignmentSelector](#page-67-1) = 8 and [MemMapAlign-](#page-67-1)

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

**Figure 7.6: Example of [MemMap](#page-60-4) configuration for a [MemMapGenericMapping](#page-70-0)**

With the means of the [MemMapGenericMapping](#page-70-0) "CNF\_VAR\_FAST\_INIT" Memory Mapping is configured that all module specific (abstract) memory sections referring to [SwAddrMethod](#page-94-1) "VAR\_FAST\_INIT" are using the [MemMapAddressingModeSet](#page-61-1) "VAR\_NEAR\_INIT". [MemMapAddressingModeSet](#page-61-1) "VAR\_NEAR\_INIT" defines the proper statements to start and to stop the mapping of variables with different alignments (in this example 8 and 16) to the specific linker sections by the usage of the

51 of 109 Document ID 128: AUTOSAR\_CP\_SWS\_MemoryMapping

sectionInitializationPolicy = init

sectionType = var

+referenceValue

+referenceValue

MemMap: EcucModuleConfigurationValues

+container

(from MemMap)

+definition

MemMap: EcucModuleDef

[mentSelector](#page-67-1) = 16).

lowerMultiplicity = 0 upperMultiplicity = 1

implementationConfigVariant = VariantPreCompile

CNF\_VAR\_FAST\_INIT: EcucContainerValue definition = MemMapGenericMapping

related Memory Allocation Keywords.

+container

+container

CNF\_DEFAULT: EcucContainerValue definition = MemMapAllocation

With this information the Memory Allocation Header for the BSW shall implement the

The following examples shows a Basic Software Module description of a Code Section

52 of 109 Document ID 128: AUTOSAR\_CP\_SWS\_MemoryMapping

following MAKW:

in ICC2 cluster:

• RTE\_START\_SEC\_VAR\_FAST\_INIT\_8

• RTE\_STOP\_SEC\_VAR\_FAST\_INIT\_8

• RTE\_START\_SEC\_VAR\_FAST\_INIT\_16

• RTE\_STOP\_SEC\_VAR\_FAST\_INIT\_16

<span id="page-51-0"></span>**7.4.3 Code Section in ICC2 cluster**

• RTE\_START\_SEC\_VAR\_FAST\_INIT\_TASK\_BUF\_8

• RTE\_STOP\_SEC\_VAR\_FAST\_INIT\_TASK\_BUF\_8

• RTE\_START\_SEC\_VAR\_FAST\_INIT\_TASK\_BUF\_16

• RTE\_STOP\_SEC\_VAR\_FAST\_INIT\_TASK\_BUF\_16

+implementedEntry

+implementedEntry

NvM\_MainFunction: BswSchedulableEntity

+entity

+entity

+implementedEntry

+implementedEntry

+entity

+executableEntity

+executableEntity

+executableEntity

NvM\_MainFunction: BswModuleEntry

+implementedEntry +implementedEntry

NvM\_WriteBlock: BswModuleEntry

MemIf\_SetMode: BswModuleEntry

NvM\_WriteBlock: BswCalledEntity

MemIf\_SetMode: BswCalledEntity

+swAddrmethod

+swAddrMethod

CODE\_MEMIF: MemorySection symbol = CODE

CODE\_NVM: MemorySection symbol = CODE CODE: SwAddrMethod sectionType = code

+swAddrMethod

-

- 

 

 

+swAddrmethod

+swAddrMethod

 

 

 

 

MemIf: BswSchedulerNamePrefix symbol = MemIf

+schedulerNamePrefix

+schedulerNamePrefix

+sectionNamePrefix

+sectionNamePrefix

+schedulerNamePrefix

+schedulerNamePrefix

MEMIF\_PART: SectionNamePrefix symbol = MEMIF

NVM\_PART: SectionNamePrefix symbol = NVM

+memorySection

+prefix

+memorySection

+prefix

**Figure 7.7: Example of BSW Module Description of an ICC2 cluster**

With this information the Memory Allocation Header shall implement the following

53 of 109 Document ID 128: AUTOSAR\_CP\_SWS\_MemoryMapping

NvM: BswSchedulerNamePrefix symbol = NvM

+schedulerNamePrefix

MEM: BswModuleDescription category = BSW\_CLUSTER

> MEM: BswInternalBehavior

+internalBehavior

MEM: BswImplementation

+behavior

MEM: ResourceConsumption

+resourceConsumption

MAKW:

• MEMIF\_START\_SEC\_CODE

• MEMIF\_STOP\_SEC\_CODE

• NVM\_START\_SEC\_CODE

• NVM\_STOP\_SEC\_CODE

The following Basic Software Module Description would result in the support of the

54 of 109 Document ID 128: AUTOSAR\_CP\_SWS\_MemoryMapping

Memory Allocation Keywords in the MemMap header file:

<span id="page-53-0"></span>**7.4.4 Callout sections**

CALLOUT\_CODE: SwAddrMethod sectionType = code

+value

+swAddrMethod

:EcucReferenceValue definition = MemMapAddressingModeSelection

:EcucReferenceValue definition = EcucMemoryMappingSwAddrMethodRef

CODE\_INTERNAL: EcucContainerValue definition = MemMapAddressingMode

+value

Com\_TxIpduCallout: BswModuleEntry

Bsw Module Description

+outgoingCallback

+outgoingCallback

Com\_RxIpduCallout: BswModuleEntry

COM\_TXIPDUCALLOUT\_CODE: MemorySection

+memorySection +swAddrMethod

COM\_RXIPDUCALLOUT\_CODE: MemorySection

MemMap Ecu Configuration Values

+referenceValue

**Figure 7.8: Example of description and configuration for callout code**

With this information the Memory Allocation Header shall implement the following MAKW. These are build according to SEC\_CALLOUT\_CODE\_... which is derived from

55 of 109 Document ID 128: AUTOSAR\_CP\_SWS\_MemoryMapping

+referenceValue

+subContainer

COM: BswModuleDescription category = BSW\_MODULE

COM: BswInternalBehavior

+behavior

+internalBehavior

COM: BswImplementation

COM: ResourceConsumption

+resourceConsumption

CNF\_SEC\_CALLOUT\_CODE: EcucContainerValue definition = MemMapGenericMapping

CODE\_INTERNAL: EcucContainerValue definition = MemMapAddressingModeSet

BswModuleEntry.ShortName defined on Figure 7.8:

• COM\_START\_SEC\_CALLOUT\_CODE\_COM\_RXIPDUCALLOUT

+container

CNF\_DEFAULT: EcucContainerValue definition = MemMapAllocation

+memorySection

MemMap: EcucModuleConfigurationValues implementationConfigVariant = VariantPreCompile

+container

+subContainer

• COM\_STOP\_SEC\_CALLOUT\_CODE\_COM\_RXIPDUCALLOUT

• COM\_START\_SEC\_CALLOUT\_CODE\_COM\_TXIPDUCALLOUT

• COM\_STOP\_SEC\_CALLOUT\_CODE\_COM\_TXIPDUCALLOUT

configure the [MemMap](#page-60-4) module.

cores using the Adc module.

<span id="page-55-0"></span>**7.4.5 Allocatable Memory Parts**

Nevertheless both memory sections are implemented identical since both are referencing the identical [SwAddrMethod](#page-94-1) and the [MemMapGenericMapping](#page-70-0) is used to

The following example shows an Adc driver which is internally split into an interface part and a kernel part. Usually the kernel part is allocated to memory with high performance for the micro controller core handling the interrupts. In opposite the interface part is usually allocated to memory with a good average performance for all micro controller

56 of 109 Document ID 128: AUTOSAR\_CP\_SWS\_MemoryMapping

Adc: BswModuleDescription category = BSW\_MODULE

BswInternalBehavior

Adc: BswImplementation

rcAdc:

+resourceConsumption

+behavior

+internalBehavior

Adc\_ReadGroup:

+executableEntity

+executableEntity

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

+prefix +prefix

+memorySection

VAR\_INIT\_QM\_LOCAL: SwAddrMethod

VAR\_INIT\_QM\_LOCAL\_8: MemorySection symbol = VAR\_INIT\_QM\_LOCAL\_8

+swAddrmethod

memoryAllocationKeywordPolicy = AddrMethodShortNameAndAlignment

**Figure 7.9: Example of description and configuration for allocatable memory parts**

The shown configuration would result in the support of following Memory Allocation

57 of 109 Document ID 128: AUTOSAR\_CP\_SWS\_MemoryMapping

sectionType = var option = safetyQM,coreLocal

+memorySection

Keywords in the Adc\_MemMap.h header file:

+sectionNamePrefix

sectionType = var option = safetyQM,coreGlobal

+memorySection

+sectionNamePrefix

+memorySection

BswCalledEntity IbAdc:

+entity

+entity

ResourceConsumption CODE\_QM\_GLOBAL: MemorySection

+memorySection

VAR\_INIT\_QM\_LOCAL\_16: MemorySection symbol = VAR\_INIT\_QM\_LOCAL\_16

+swAddrmethod

+swAddrmethod

+swAddrmethod

CODE\_QM\_LOCAL: SwAddrMethod sectionType = code option = safetyQM,coreLocal

+swAddrMethod

CODE\_QM\_GLOBAL: SwAddrMethod sectionType = code option = safetyQM,coreGlobal

+swAddrmethod

• ADC\_AUTOSCANKERNEL\_START\_SEC\_CODE\_QM\_LOCAL

• ADC\_AUTOSCANKERNEL\_STOP\_SEC\_CODE\_QM\_LOCAL

• ADC\_USERIF\_START\_SEC\_CODE\_QM\_GLOBAL

• ADC\_USERIF\_STOP\_SEC\_CODE\_QM\_GLOBAL

configure the [MemMap](#page-60-4) module.

• ADC\_USERIF\_START\_SEC\_VAR\_INIT\_QM\_GLOBAL\_8

• ADC\_USERIF\_STOP\_SEC\_VAR\_INIT\_QM\_GLOBAL\_8

• ADC\_AUTOSCANKERNEL\_START\_SEC\_VAR\_INIT\_QM\_LOCAL\_8

• ADC\_AUTOSCANKERNEL\_STOP\_SEC\_VAR\_INIT\_QM\_LOCAL\_8

• ADC\_AUTOSCANKERNEL\_START\_SEC\_VAR\_INIT\_QM\_LOCAL\_16

• ADC\_AUTOSCANKERNEL\_STOP\_SEC\_VAR\_INIT\_QM\_LOCAL\_16

Nevertheless both memory sections are implemented identical since both are referencing the identical [SwAddrMethod](#page-94-1) and the [MemMapGenericMapping](#page-70-0) is used to

58 of 109 Document ID 128: AUTOSAR\_CP\_SWS\_MemoryMapping

<span id="page-58-0"></span>**8 API specification**

59 of 109 Document ID 128: AUTOSAR\_CP\_SWS\_MemoryMapping

Not applicable.

<span id="page-59-0"></span>**9 Sequence diagrams**

60 of 109 Document ID 128: AUTOSAR\_CP\_SWS\_MemoryMapping

Not applicable.

<span id="page-60-0"></span>**10 Configuration specification**

<span id="page-60-1"></span>**10.1 How to read this chapter**

**Module Name** MemMap

**Supported Config Variants** VARIANT-PRE-COMPILE

**Post-Build Variant Support** false

SWS\_BSWGeneral [\[2\]](#page-9-3).

<span id="page-60-3"></span>**10.2.1 MemMap**

**Included Containers**

[MemMap](#page-60-4).

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification [Section](#page-60-1) [10.1](#page-60-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-60-2) specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in

The following chapters summarize all configuration parameters. The detailed meanings

[MemMapAddressingModeSet](#page-61-1) 0..\* Defines a set of addressing modes which might apply to a Sw

[MemMapAllocation](#page-68-0) 0..\* Defines which MemorySection of a BSW Module or a Software

61 of 109 Document ID 128: AUTOSAR\_CP\_SWS\_MemoryMapping

<span id="page-60-4"></span>AddrMethod.

ModeSet.

GenericMapping.

Component is implemented with which MemMapAddressing

This can either be specified for a set of MemorySections which refer to an identical SwAddrMethod (MemMapGenericMapping) or for individual MemorySections (MemMapSectionSpecific Mapping). If both are defined for the same MemorySection the MemMapSectionSpecificMapping overrules the MemMap

intend to leave [Section](#page-60-1) [10.1](#page-60-1) in the specification to guarantee comprehension.

Chapter [10.3](#page-74-0) specifies published information of the module [MemMap](#page-60-4).

<span id="page-60-2"></span>**10.2 Containers and configuration parameters**

of the parameters describe [Chapter](#page-17-0) [7](#page-17-0) [Functional specification.](#page-17-0)

**Description** Configuration of the Memory Mapping module.

**Container Name Multiplicity Scope / Dependency**

**[ECUC\_MemMap\_00001] Definition of EcucModuleDef MemMap** d

MemMapAddressingModeSet: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+container

+container

<span id="page-61-1"></span>**Figure 10.1: Overview about MemMap**

**[ECUC\_MemMap\_00002] Definition of EcucParamConfContainerDef MemMapAd-**

**Description** Defines a set of addressing modes which might apply to a SwAddrMethod.

[MemMapSupportedAddressingMethodOption](#page-62-0) 0..\* [\[ECUC\\_MemMap\\_00009\]](#page-62-1) [MemMapSupportedMemoryAllocationKeywordPolicy](#page-62-2) 0..\* [\[ECUC\\_MemMap\\_00017\]](#page-62-3) [MemMapSupportedSectionInitializationPolicy](#page-63-0) 0..\* [\[ECUC\\_MemMap\\_00008\]](#page-63-1) [MemMapSupportedSectionType](#page-64-0) 0..\* [\[ECUC\\_MemMap\\_00007\]](#page-64-1)

[MemMapAddressingMode](#page-66-1) 1..\* Defines a addressing mode with a set of #pragma statements

62 of 109 Document ID 128: AUTOSAR\_CP\_SWS\_MemoryMapping

implementing the start and the stop of a section.

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

MemMapAllocation: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

c

MemMap: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-61-0"></span>**10.2.2 MemMapAddressingModeSet**

**Parent Container** [MemMap](#page-60-4)

**Container Name** MemMapAddressingModeSet

**dressingModeSet** d

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

<span id="page-62-1"></span>**[ECUC\_MemMap\_00009] Definition of EcucStringParamDef MemMapSupported**

**Description** This constrains the usage of this addressing mode set for Generic Mappings to swAddr

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

SupportedAddressMethodOption's

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-62-3"></span>**[ECUC\_MemMap\_00017] Definition of EcucEnumerationParamDef MemMapSup-**

**Description** This constrains the usage of this addressing mode set for Generic Mappings to swAddr

5

63 of 109 Document ID 128: AUTOSAR\_CP\_SWS\_MemoryMapping

The attribute MemoryAllocationKeywordPolicy of a swAddrMethod mapped via Mem MapGenericMapping to this MemMapAddressingModeSet shall be equal to one of the

SwAddrMethod.

SchedulableEntitys.

<span id="page-62-2"></span>The Memory Allocation Keyword is build with the short name of the SwAddrMethod. This is the default value if the atttribute does not exist in the

The Memory Allocation Keyword is build with the the short name of the SwAddrMethod and the alignment attribute of the MemorySection. This requests a separation of objects in memory dependent from the alignment and is not applicable for RunnableEntitys and Bsw

configured MemMapSupportedMemoryAllocationKeywordPolicy's

The attribute option of a swAddrMethod mapped via MemMapGenericMapping to this MemMapAddressingModeSet shall be equal to one of the configured MemMap

**AddressingMethodOption** d

**Multiplicity** 0..\*

**Default value** –

**Multiplicity Configuration Class**

**Value Configuration Class**

c

**Range**

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**portedMemoryAllocationKeywordPolicy** d

**Parent Container** [MemMapAddressingModeSet](#page-61-1)

**Type** EcucEnumerationParamDef

**Parameter Name** MemMapSupportedMemoryAllocationKeywordPolicy

MEMMAP\_ALLOCATION\_ KEYWORD\_POLICY\_ADDR\_ METHOD\_SHORT\_NAME

MEMMAP\_ALLOCATION\_ KEYWORD\_POLICY\_ADDR\_ METHOD\_SHORT\_NAME\_AND\_

ALIGNMENT

Methods.

**Parameter Name** MemMapSupportedAddressingMethodOption

<span id="page-62-0"></span>Methods.

**Parent Container** [MemMapAddressingModeSet](#page-61-1)

**Type** EcucStringParamDef

**Regular Expression** [a-zA-Z]([a-zA-Z0-9]|\_[a-zA-Z0-9])\*\_?

4

<span id="page-63-1"></span>**[ECUC\_MemMap\_00008] Definition of EcucStringParamDef MemMapSupported**

**Description** This constrains the usage of this addressing mode set for Generic Mappings to swAddr

and will be removed in one of the next releases.

XML schema to ensure backward compatibility.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

64 of 109 Document ID 128: AUTOSAR\_CP\_SWS\_MemoryMapping

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

configured MemMapSupportedSectionIntializationPolicy's.

The sectionIntializationPolicy attribute value of a swAddrMethod mapped via MemMap GenericMapping to this MemMapAddressingModeSet shall be equal to one of the

Please note that SectionInitializationPolicyType describes the intended initialization of

The following values are standardized in AUTOSAR Methodology (see chapter 7.2.1):

Note: The values NO-INIT and POWER-ON-INIT are still supported but deprecated

Note: The values are defined similar to the representation of enumeration types in the

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Multiplicity Configuration Class**

**Scope / Dependency** scope: ECU

**Parameter Name** MemMapSupportedSectionInitializationPolicy

<span id="page-63-0"></span>Methods.

• INIT • CLEARED

MemorySections.

• POWER-ON-CLEARED

**Parent Container** [MemMapAddressingModeSet](#page-61-1)

**SectionInitializationPolicy** d

**Multiplicity** 0..\*

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: ECU

**Value Configuration Class**

c

**Type** EcucStringParamDef

**Value Configuration Class**

c

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-64-1"></span>**[ECUC\_MemMap\_00007] Definition of EcucEnumerationParamDef MemMapSup-**

**Description** This constrains the usage of this addressing mode set for Generic Mappings to swAddr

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

65 of 109 Document ID 128: AUTOSAR\_CP\_SWS\_MemoryMapping

to one of the configured MemMapSupportedSectionType's.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

The attribute sectionType of a swAddrMethod mapped via MemMapGenericMapping or MemMapSectionSpecificMapping to this MemMapAddressingModeSet shall be equal

ECU-functions.

the executable.

<span id="page-64-0"></span>To be used for calibratable constants of

To be used for mapping code to application block, boot block, external flash etc.

Constants with attributes that show that they reside in one segment for module configuration.

Values existing in the ECU but not dropped down in the binary file. No upload should be needed to obtain access to the ECU data. The ECU will never be touched by the instrumentation tool, with the exception of upload. These are memory areas which are not overwritten by downloading

To be used for global or static variables. The expected initialization is specified with the attribute sectionInitializationPolicy.

To be used for global or static constants.

**portedSectionType** d

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

c

**Range**

**Parameter Name** MemMapSupportedSectionType **Parent Container** [MemMapAddressingModeSet](#page-61-1)

**Type** EcucEnumerationParamDef

Methods.

CAL\_PRM

CONFIG\_DATA

CODE

CONST

VAR

Software Component Template, BSW Module Description Template, Generic Structure Template

> «enumeration» MemorySectionType literals

«primitive» SectionInitializationPolicyType

«primitive» Identifier + blueprintValue: String [0..1] + namePattern: String [0..1]

«enumeration» MemoryAllocationKeywordPolicyType literals addrMethodShortName addrMethodShortNameAndAlignment

 var code const calprm configData excludeFromFlash calibrationVariables varFast varNoInit varPowerOnInit calibrationOffline calibrationOnline userDefined

MemMapAddressingModeStart: EcucMultilineStringParamDef

MemMapAddressingModeStop: EcucMultilineStringParamDef

MemMapAlignmentSelector: EcucStringParamDef

regularExpression = [1-9][0-9]\*|0x[0-9a-f]\*|0[0-7]\*|0b[0-1]\*|UNSPECIFIED|UNKNOWN|BOOLEAN|PTR

Generic Structure Template

«primitive» AlignmentType tags

xml.xsd.pattern = [1-9][0-9]\*|0[xX][0-9a-fA-F]\*|0[bB][0-1]+|0[0-7]\*|UNSPECIFIED|UNKNOWN|BOOLEAN|PTR

upperMultiplicity = 1 lowerMultiplicity = 1

MemMapSupportedSectionType: EcucEnumerationParamDef

MemMapSupportedSectionInitializationPolicy: EcucStringParamDef

MemMapSupportedAddressingMethodOption: EcucStringParamDef

regularExpression = [a-zA-Z]([a-zA-Z0-9]|\_[a-zA-Z0-9])\*\_?

MemMapSupportedMemoryAllocationKeywordPolicy: EcucEnumerationParamDef

upperMultiplicity = \* lowerMultiplicity = 0

upperMultiplicity = \* lowerMultiplicity = 0

+parameter

+parameter

upperMultiplicity = \* lowerMultiplicity = 0

upperMultiplicity = \* lowerMultiplicity = 0

> upperMultiplicity = 1 lowerMultiplicity = 1

upperMultiplicity = \* lowerMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

+parameter

xml.xsd.type = string

xml.xsd.customType = ALIGNMENT-TYPE

**Figure 10.2: Overview about MemMapAddressingModeSet**

66 of 109 Document ID 128: AUTOSAR\_CP\_SWS\_MemoryMapping

MemMapAddressingModeSet: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

MemMapAddressingMode: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

<span id="page-66-0"></span>**10.2.3 MemMapAddressingMode**

**Container Name** MemMapAddressingMode **Parent Container** [MemMapAddressingModeSet](#page-61-1)

**Parameter Name** MemMapAddressingModeStart **Parent Container** [MemMapAddressingMode](#page-66-1)

**Type** EcucMultilineStringParamDef

**Parameter Name** MemMapAddressingModeStop **Parent Container** [MemMapAddressingMode](#page-66-1)

**dressingMode** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**dressingModeStart** d

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**dressingModeStop** d

c

c

**[ECUC\_MemMap\_00003] Definition of EcucParamConfContainerDef MemMapAd-**

**Description** Defines a addressing mode with a set of #pragma statements implementing the start

<span id="page-66-3"></span>**[ECUC\_MemMap\_00004] Definition of EcucMultilineStringParamDef MemMapAd-**

<span id="page-66-2"></span>**Pre-compile time** X All Variants

**Description** Defines a set of #pragma statements implementing the start of a section.

**Link time** –

**Post-build time** –

**Description** Defines a set of #pragma statements implementing the start of a section.

<span id="page-66-5"></span>**[ECUC\_MemMap\_00005] Definition of EcucMultilineStringParamDef MemMapAd-**

<span id="page-66-4"></span>5

67 of 109 Document ID 128: AUTOSAR\_CP\_SWS\_MemoryMapping

<span id="page-66-1"></span>and the stop of a section.

**Parameter Name Multiplicity ECUC ID**

[MemMapAddressingModeStart](#page-66-2) 1 [\[ECUC\\_MemMap\\_00004\]](#page-66-3) [MemMapAddressingModeStop](#page-66-4) 1 [\[ECUC\\_MemMap\\_00005\]](#page-66-5) [MemMapAlignmentSelector](#page-67-1) 1..\* [\[ECUC\\_MemMap\\_00006\]](#page-67-2)

4

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-67-2"></span>**[ECUC\_MemMap\_00006] Definition of EcucStringParamDef MemMapAlignment**

**Description** Defines a the alignments for which the MemMapAddressingMode applies. The to be

alignments, e.g. "8" bit and "UNSPECIFIED".

**Regular Expression** [1-9][0-9]\*|0x[0-9a-f]\*|0[0-7]\*|0b[0-1]\*|UNSPECIFIED|UNKNOWN|BOOLEAN|PTR

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**[ECUC\_MemMap\_00010] Definition of EcucParamConfContainerDef MemMapAl-**

68 of 109 Document ID 128: AUTOSAR\_CP\_SWS\_MemoryMapping

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

and the stop of a section.

<span id="page-67-1"></span>used alignment is defined in the alignment attribute of the MemorySection. If the Mem MapAlignmentSelector fits to alignment attribute of the MemorySection the set of #pragmas of the related MemMapAddressingMode shall be used to implement the start

Please note that the same MemMapAddressingMode can be applicable for several

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1..\*

**Default value** –

**Multiplicity Configuration Class**

**Value Configuration Class**

c

**location** d

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-67-0"></span>**10.2.4 MemMapAllocation**

**Type** EcucStringParamDef

**Value Configuration Class**

c

**Selector** d

**Type** EcucMultilineStringParamDef

**Parameter Name** MemMapAlignmentSelector **Parent Container** [MemMapAddressingMode](#page-66-1)

**Container Name** MemMapAllocation

**Container Name Multiplicity Scope / Dependency**

**Description** Defines which MemorySection of a BSW Module or a Software Component is

<span id="page-68-0"></span>implemented with which MemMapAddressingModeSet.

[MemMapGenericMapping](#page-70-0) 0..\* Defines which SwAddrMethod is implemented with which Mem

Option's.

GenericMappings.

[MemMapMappingSelector](#page-73-1) 0..\* The container holds a section criteria reusable for MemMap

[MemMapSectionSpecificMapping](#page-72-0) 0..\* Defines which MemorySection of a BSW Module or a Software

ModeSet.

Section.

69 of 109 Document ID 128: AUTOSAR\_CP\_SWS\_MemoryMapping

MapSectionSpecificMapping overrules the MemMapGenericMapping.

MapAddressingModeSet.

This can either be specified for a set of MemorySections which refer to an identical Sw AddrMethod (MemMapGenericMapping) or for individual MemorySections (MemMap SectionSpecificMapping). If both are defined for the same MemorySection the Mem

> The pragmas for the implementation of the MemorySelector Keywords are taken from the MemMapAddressingModeStart and MemMapAddressingModeStop parameters of the MemMap

That this mapping becomes valid requires matching MemMap SupportedSectionType's, MemMapSupportedSection

InitializationPolicy's and MemMapSupportedAddressingMethod

The MemMapGenericMapping applies only if it is not overruled

Component is implemented with which MemMapAddressing

The pragmas for the implementation of the MemorySelector Keywords are taken from the MemMapAddressingModeStart and MemMapAddressingModeStop parameters of the MemMap AddressingModeSet for the specific alignment of the Memory

The MemMapSectionSpecificMapping precedes a mapping

AddressingModeSet for the individual alignments.

by an MemMapSectionSpecificMapping

defined by MemMapGenericMapping.

**Parent Container** [MemMap](#page-60-4)

**Configuration Parameters**

**No Included Parameters**

**Included Containers**

c

MemMapAddressingModeSetRef: EcucReferenceDef

MemMapSwAddressMethodRef: EcucForeignReferenceDef

destinationType = SW-ADDR-METHOD

MemMapAddressingModeSetRef: EcucReferenceDef

MemMapMemorySectionRef: EcucForeignReferenceDef

destinationType = MEMORY-SECTION

upperMultiplicity = 1 lowerMultiplicity = 1

MemMapMappingSelectorRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

MemMapAllocation: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

MemMapGenericMapping: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

MemMapSectionSpecificMapping: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

> MemMapMappingSelector: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

**Figure 10.3: Overview about MemMapAllocation**

**[ECUC\_MemMap\_00011] Definition of EcucParamConfContainerDef MemMap**

70 of 109 Document ID 128: AUTOSAR\_CP\_SWS\_MemoryMapping

+subContainer

<span id="page-69-0"></span>**10.2.5 MemMapGenericMapping**

**GenericMapping** d

+subContainer

+ option: Identifier [0..\*]

+ sectionType: MemorySectionType [0..1]

+reference

+reference

+reference

+reference

+reference

AUTOSAR CP R24-11

ARElement AtpBlueprint AtpBlueprintable

+swAddrmethod 0..1

Identifiable

MemorySection

MemMapPrefixSelector: EcucStringParamDef lowerMultiplicity = 0 upperMultiplicity = 1

SwAddrMethod + memoryAllocationKeywordPolicy: MemoryAllocationKeywordPolicyType [0..1]

> upperMultiplicity = 1 lowerMultiplicity = 1

> upperMultiplicity = 1 lowerMultiplicity = 1

> upperMultiplicity = 1 lowerMultiplicity = 1

+ sectionInitializationPolicy: SectionInitializationPolicyType [0..1]

+ alignment: AlignmentType [0..1] + memClassSymbol: CIdentifier [0..1] + option: Identifier [0..\*] + size: PositiveInteger [0..1] + symbol: Identifier [0..1]

+destination

+parameter

**Container Name** MemMapGenericMapping **Parent Container** [MemMapAllocation](#page-68-0)

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**ModeSetRef** d

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

c

c

<span id="page-70-0"></span>Set.

MethodOption's.

SpecificMapping

**Parameter Name Multiplicity ECUC ID**

**Parameter Name** MemMapAddressingModeSetRef **Parent Container** [MemMapGenericMapping](#page-70-0)

<span id="page-70-1"></span>Mapping.

**Type** Reference to [MemMapAddressingModeSet](#page-61-1)

[MemMapAddressingModeSetRef](#page-70-1) 1 [\[ECUC\\_MemMap\\_00012\]](#page-70-2) [MemMapMappingSelectorRef](#page-71-1) 0..1 [\[ECUC\\_MemMap\\_00023\]](#page-71-2) [MemMapSwAddressMethodRef](#page-71-3) 1 [\[ECUC\\_MemMap\\_00013\]](#page-71-4)

<span id="page-70-2"></span>**[ECUC\_MemMap\_00012] Definition of EcucReferenceDef MemMapAddressing**

**Description** Reference to the MemMapAddressingModeSet which applies to the MemMapGeneric

**Link time** –

**Post-build time** –

71 of 109 Document ID 128: AUTOSAR\_CP\_SWS\_MemoryMapping

**Pre-compile time** X All Variants

**Description** Defines which SwAddrMethod is implemented with which MemMapAddressingMode

the MemMapAddressingModeSet for the individual alignments.

The pragmas for the implementation of the MemorySelectorKeywords are taken from the MemMapAddressingModeStart and MemMapAddressingModeStop parameters of

That this mapping becomes valid requires matching MemMapSupportedSectionType's, MemMapSupportedSectionInitializationPolicy's and MemMapSupportedAddressing

The MemMapGenericMapping applies only if it is not overruled by an MemMapSection

<span id="page-71-2"></span>**[ECUC\_MemMap\_00023] Definition of EcucReferenceDef MemMapMappingSe-**

**Description** Reference to a MemMapPrefixSelector. The owning MemMapGenericMapping is only

**Link time** –

**Post-build time** –

<span id="page-71-4"></span>**[ECUC\_MemMap\_00013] Definition of EcucForeignReferenceDef MemMapSwAd-**

**Description** Reference to the SwAddrMethod which applies to the MemMapGenericMapping.

**Link time** –

**Post-build time** –

**[ECUC\_MemMap\_00014] Definition of EcucParamConfContainerDef MemMap**

72 of 109 Document ID 128: AUTOSAR\_CP\_SWS\_MemoryMapping

<span id="page-71-3"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-71-1"></span>effective for those memories where the MemMapMappingSelector matches.

**lectorRef** d

c

c

**Parameter Name** MemMapMappingSelectorRef **Parent Container** [MemMapGenericMapping](#page-70-0)

**Type** Reference to [MemMapMappingSelector](#page-73-1)

**Parameter Name** MemMapSwAddressMethodRef **Parent Container** [MemMapGenericMapping](#page-70-0)

**Type** Foreign reference to SW-ADDR-METHOD

**Multiplicity** 0..1

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**dressMethodRef** d

**Value Configuration Class**

**Multiplicity** 1

**SectionSpecificMapping** d

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

<span id="page-71-0"></span>**10.2.6 MemMapSectionSpecificMapping**

**Container Name** MemMapSectionSpecificMapping

**Parameter Name** MemMapAddressingModeSetRef **Parent Container** [MemMapSectionSpecificMapping](#page-72-0)

**Type** Reference to [MemMapAddressingModeSet](#page-61-1)

**Description** Defines which MemorySection of a BSW Module or a Software Component is

GenericMapping.

**Parameter Name Multiplicity ECUC ID**

[MemMapAddressingModeSetRef](#page-72-1) 1 [\[ECUC\\_MemMap\\_00015\]](#page-72-2) [MemMapMemorySectionRef](#page-72-3) 1 [\[ECUC\\_MemMap\\_00016\]](#page-72-4)

<span id="page-72-2"></span>**[ECUC\_MemMap\_00015] Definition of EcucReferenceDef MemMapAddressing**

**Description** Reference to the MemMapAddressingModeSet which applies to the MemMapModule

**Link time** –

**Post-build time** –

<span id="page-72-4"></span>**[ECUC\_MemMap\_00016] Definition of EcucForeignReferenceDef MemMapMem-**

<span id="page-72-3"></span>5

73 of 109 Document ID 128: AUTOSAR\_CP\_SWS\_MemoryMapping

**Description** Reference to the MemorySection which applies to the MemMapSectionSpecific

**Pre-compile time** X All Variants

<span id="page-72-1"></span>SectionSpecificMapping.

<span id="page-72-0"></span>implemented with which MemMapAddressingModeSet.

The pragmas for the implementation of the MemorySelectorKeywords are taken from the MemMapAddressingModeStart and MemMapAddressingModeStop parameters of the MemMapAddressingModeSet for the specific alignment of the MemorySection. The MemMapSectionSpecificMapping precedes a mapping defined by MemMap

**Parent Container** [MemMapAllocation](#page-68-0)

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**ModeSetRef** d

**Multiplicity** 1

**Value Configuration Class**

**orySectionRef** d

**Multiplicity** 1

**Post-Build Variant Value** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parameter Name** MemMapMemorySectionRef **Parent Container** [MemMapSectionSpecificMapping](#page-72-0)

Mapping.

**Type** Foreign reference to MEMORY-SECTION

c

c

4

**[ECUC\_MemMap\_00021] Definition of EcucParamConfContainerDef MemMap**

**Description** The container holds a section criteria reusable for MemMapGenericMappings.

[MemMapPrefixSelector](#page-73-2) 0..1 [\[ECUC\\_MemMap\\_00022\]](#page-73-3)

<span id="page-73-3"></span>**[ECUC\_MemMap\_00022] Definition of EcucStringParamDef MemMapPrefixSelec-**

**Description** The parameter MemMapPrefixSelector defines a regular expression which shall be

memory allocation keyword matches the regular expression.

<span id="page-73-2"></span>applied to the <PREFIX> part of the memory allocation keywords. The mapping using this selector is only effective for those memories where the <PREFIX> part of the

Note: This is in particular intended the restrict the usage of of a MemMapAddressing ModeSet for a sub set of BSW Modules or Software Components or a subset of allocatable memory parts inside BSW Modules or Software Components.

**Parameter Name Multiplicity ECUC ID**

**Value Configuration Class Pre-compile time** X All Variants

**Link time** –

5

74 of 109 Document ID 128: AUTOSAR\_CP\_SWS\_MemoryMapping

**Link time** –

<span id="page-73-1"></span>**Post-build time** –

**Value Configuration Class**

**MappingSelector** d

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**tor** d

c

**Scope / Dependency** scope: ECU

<span id="page-73-0"></span>**10.2.7 MemMapMappingSelector**

**Container Name** MemMapMappingSelector **Parent Container** [MemMapAllocation](#page-68-0)

**Parameter Name** MemMapPrefixSelector **Parent Container** [MemMapMappingSelector](#page-73-1)

**Type** EcucStringParamDef

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Value** false

**Pre-compile time** X All Variants

4

For details refer to the chapter 10.3 Published Information in SWS\_BSWGeneral [\[2\]](#page-9-3).

75 of 109 Document ID 128: AUTOSAR\_CP\_SWS\_MemoryMapping

**Post-build time** –

**Scope / Dependency** scope: ECU

<span id="page-74-0"></span>**10.3 Published Information**

c

<span id="page-75-0"></span>**A Appendix**

<span id="page-75-1"></span>**A.1 Referenced Meta Classes**

*Class* **ApplicationSwComponentType**

*[ComponentType](#page-95-0)*

*Class AtomicSwComponentType* (abstract)

*Attribute Type Mult. Kind Note* – – – – –

distributed across multiple ECUs.

<span id="page-75-4"></span>Type, ServiceSwComponentType

*Attribute Type Mult. Kind Note*

*Aggregated by* ARPackage.element

*Aggregated by* ARPackage.element

*Class* **BaseTypeDirectDefinition** *Package* M2::MSR::AsamHdo::BaseTypes

*Base ARObject*, *BaseTypeDefinition Aggregated by BaseType*.baseTypeDefinition

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Note* This BaseType is defined directly (as opposite to a derived BaseType)

*Attribute Type Mult. Kind Note*

*Note* The ApplicationSwComponentType is used to represent the application software. **Tags:** atp.recommendedPackage=SwComponentTypes

*Base ARElement*, *ARObject*, *[AtomicSwComponentType](#page-75-2)*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *Atp*

<span id="page-75-2"></span>**Table A.1: ApplicationSwComponentType**

*Note* An atomic software component is atomic in the sense that it cannot be further decomposed and

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*,

internalBehavior [SwcInternalBehavior](#page-96-1) 0..1 aggr The SwcInternalBehaviors owned by an AtomicSw

symbolProps SymbolProps 0..1 aggr This represents the SymbolProps for the AtomicSw

**Table A.2: AtomicSwComponentType**

5

76 of 109 Document ID 128: AUTOSAR\_CP\_SWS\_MemoryMapping

*[Identifiable](#page-83-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-90-2)*, *[SwComponentType](#page-95-0) Subclasses* [ApplicationSwComponentType,](#page-75-3) ComplexDeviceDriverSwComponentType, EcuAbstractionSwComponent

Type, NvBlockSwComponentType, SensorActuatorSwComponentType, ServiceProxySwComponent

**Tags:**

ComponentType.

**Stereotypes:** atpSplitable

ComponentType can be located in a different physical file.

Therefore the aggregation is <<atpSplitable>>. **Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=internalBehavior.shortName, internal

**Tags:** atp.Splitkey=symbolProps.shortName

Behavior.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

<span id="page-75-3"></span>*Type*, *CollectableElement*, *[Identifiable](#page-83-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-90-2)*, *[Sw](#page-95-0)*

0..1 attr This specifies, how an object of the current BaseType is

**Tags:** xml.sequenceOffset=90

**Tags:** xml.sequenceOffset=70

**Tags:** xml.sequenceOffset=110

shall be interpreted as "unspecified". **Tags:** xml.sequenceOffset=100

a header file. For example

Declaration: "unsigned short"

**Tags:** xml.sequenceOffset=120

typedef unsigned short MyUnsignedInt;

container in bits.

NativeDeclarationString 0..1 attr This attribute describes the declaration of such a base

Results in

Size.

Description and BswBehavior). It is possible to have several different BswImplementations referring to

RevisionLabelString 0..1 attr Version of the AUTOSAR Release on which this

5

77 of 109 Document ID 128: AUTOSAR\_CP\_SWS\_MemoryMapping

AUTOSAR.

<span id="page-76-0"></span>**Table A.3: BaseTypeDirectDefinition**

*Note* Contains the implementation specific information in addition to the generic specification (BswModule

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-83-0)*, *[Implementation](#page-85-1)*, *MultilanguageReferrable*,

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswImplementation

**Tags:** atp.recommendedPackage=BswImplementations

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

<span id="page-76-1"></span>String

*Class* **BswImplementation**

*Aggregated by* ARPackage.element

arRelease Version

the same BswBehavior.

*PackageableElement*, *[Referrable](#page-90-2)*

*Attribute Type Mult. Kind Note*

BaseTypeEncoding

baseType Encoding

native Declaration

This relation is made as an association because

configuration values for this BswImplementation. If the BswImplementation represents a cluster of several modules, more than one EcucModuleConfigurationValues element can be referred (at most one per module), otherwise at most one such element can be referred.

configuration values for this module or module cluster.

on a single ECU, SRS\_BSW\_00347 requires that the names of files, APIs, published parameters and memory allocation keywords are extended by the vendorId and a vendor specific name. This parameter is used to specify the vendor specific name. In total, the implementation specific API name is generated as follows: <Module Name>\_<vendorId>\_ <vendorApiInfix>\_<API name from

E.g. assuming that the vendorId of the implementer is 123 and the implementer chose a vendorApiInfix of "v11r456" an API name Can\_Write defined in the SWS

This attribute is mandatory for all modules with upper multiplicity > 1. It shall not be used for modules with

• the vendor specific EcucModuleDef used in this Bsw Implementation if it represents a single module • several EcucModuleDefs used in this Bsw

Implementation if it represents a cluster of modules

• one or no EcucModuleDefs used in this Bsw Implementation if it represents a library **Tags:** xml.roleWrapperElement=true

will translate to Can\_123\_v11r456\_Write.

• since ARElement cannot be split, but we want supply the implementation later, the BswImplementation is not

• it follows the pattern of the SWCT

**Tags:** xml.roleWrapperElement=true

\* ref Reference to one or more sets of recommended

aggregated in BswBehavior

\* ref Reference to the set of preconfigured (i.e. fixed)

4

vendorApiInfix Identifier 0..1 attr In driver modules which can be instantiated several times

<span id="page-77-0"></span>**Table A.4: BswImplementation**

*Note* Root element for the description of a single BSW module or BSW cluster. In case it describes a BSW module, the short name of this element equals the name of the BSW module.

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *CollectableElement*, *[Identifiable](#page-83-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-90-2)*

5

78 of 109 Document ID 128: AUTOSAR\_CP\_SWS\_MemoryMapping

SWS>.

upper multiplicity =1.

See also SWS\_BSW\_00102.

behavior BswInternalBehavior 0..1 ref The behavior of this implementation.

EcucModuleDef \* ref Reference to

*Package* M2::AUTOSARTemplates::BswModuleTemplate::BswOverview

*Aggregated by* ARPackage.element, *AtpClassifier*.atpFeature

**Tags:** atp.recommendedPackage=BswModuleDescriptions

*Class* **BswImplementation**

[EcucModule](#page-81-0) [ConfigurationValues](#page-81-0)

<span id="page-77-1"></span>[EcucModule](#page-81-0) [ConfigurationValues](#page-81-0)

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

79 of 109 Document ID 128: AUTOSAR\_CP\_SWS\_MemoryMapping

**Tags:**

**Stereotypes:** atpSplitable

xml.sequenceOffset=65

**Tags:** xml.sequenceOffset=5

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

*Attribute Type Mult. Kind Note*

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

80 of 109 Document ID 128: AUTOSAR\_CP\_SWS\_MemoryMapping

releasedTrigger Trigger \* aggr A Trigger released by this module or cluster. It can be

4

**Tags:**

<span id="page-79-0"></span>providedData [VariableDataPrototype](#page-104-1) \* aggr Specifies a data prototype provided by this module in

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

<span id="page-80-0"></span>**Table A.5: BswModuleDescription**

*Aggregated by [Implementation](#page-85-1)*[.generatedArtifact,](#page-85-2) *[Implementation](#page-85-1)*[.requiredArtifact,](#page-85-0) *[Implementation](#page-85-1)*[.requiredGenerator](#page-86-2)

**Table A.6: DependencyOnArtifact**

81 of 109 Document ID 128: AUTOSAR\_CP\_SWS\_MemoryMapping

atp.Splitkey=requiredData.shortName, required

mode group. The requiredModeGroup is local to this context and will be connected to the providedModeGroup of another module or cluster via the configuration of the

atp.Splitkey=requiredModeGroup.shortName, required

external trigger.This requiredTrigger is declared locally to this context and will be connected to the providedTrigger of another module or cluster via the configuration of the

4

<span id="page-80-2"></span>requiredData [VariableDataPrototype](#page-104-1) \* aggr Specifies a data prototype required by this module in oder

**Tags:**

*Class* **BswModuleDescription**

ModeDeclarationGroup

Prototype

*Class* **DependencyOnArtifact**

[Tool](#page-86-2)

<span id="page-80-1"></span>Object

usage DependencyUsage Enum

artifact Descriptor

*Package* M2::AUTOSARTemplates::CommonStructure::Implementation *Note* Dependency on the existence of another artifact, e.g. a library. *Base ARObject*, *[Identifiable](#page-83-0)*, *MultilanguageReferrable*, *[Referrable](#page-90-2)*

*Attribute Type Mult. Kind Note*

AutosarEngineering

requiredMode Group

*Class* **EcucModuleConfigurationValues**

<span id="page-81-0"></span>Infrastructure.

*Element*, *[Referrable](#page-90-2)*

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

<span id="page-81-1"></span>[BswImplementation](#page-76-0) 0..1 ref Referencing the BSW module description, which this

information.

Boolean 0..1 attr Indicates whether a module implementation has or plans

**Table A.7: EcucModuleConfigurationValues**

82 of 109 Document ID 128: AUTOSAR\_CP\_SWS\_MemoryMapping

atpVariation: [RS\_ECUC\_00078] **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=postBuild xml.sequenceOffset=10

specific module configuration. **Tags:** xml.sequenceOffset=-10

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

container EcucContainerValue \* aggr Aggregates all containers that belong to this module

definition EcucModuleDef 0..1 ref Reference to the definition of this EcucModule

ecucDefEdition RevisionLabelString 0..1 attr This is the version info of the ModuleDef ECUC

**Tags:** atp.recommendedPackage=EcucModuleConfigurationValuess *Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-83-0)*, *MultilanguageReferrable*, *Packageable*

\* ref References to the configuration of individual software modules that are present on this ECU. atpVariation: [RS\_ECUC\_00079] **Stereotypes:** atpSplitable; atpVariation

> ecucValue.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

Configuration Description.

relevant for the ECU configured with that ECU

development cycle. Categories are such as

Further roles need to be defined via Methodology.

Attribute is optional to support a default domain.

that it is modeled as NameToken and not as Identifier

since in ASAM-CC it is also a NameToken.

is stored. This allows to indicate various segments in the repository keeping the engineering objects. The domain may segregate companies, as well as automotive domains. Details need to be defined by the Methodology.

• SWSRC for source code • SWOBJ for object code • SWHDR for a C-header file

**Tags:** xml.sequenceOffset=20

**Tags:** xml.sequenceOffset=40

**Tags:** xml.sequenceOffset=30

**Tags:** xml.sequenceOffset=10

engineering object.

atp.Splitkey=ecucValue.ecucModuleConfigurationValues,

*Class* **EcucValueCollection**

*Aggregated by* ARPackage.element

ecucValue [EcucModule](#page-81-0)

*Package* M2::AUTOSARTemplates::ECUCDescriptionTemplate

*Attribute Type Mult. Kind Note*

<span id="page-82-1"></span>*Element*, *[Referrable](#page-90-2)*

[ConfigurationValues](#page-81-0)

*Class EngineeringObject* (abstract)

*Base ARObject*

*Note* This represents the anchor point of the ECU configuration description. **Tags:** atp.recommendedPackage=EcucValueCollections

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-83-0)*, *MultilanguageReferrable*, *Packageable*

**Tags:**

properties of engineering object are such that the artifact can be found by querying an ASAM catalog file.

ecuExtract System 0..1 ref Represents the extract of the System Configuration that is

**Table A.8: EcucValueCollection**

*Note* This class specifies an engineering object. Usually such an object is represented by a file artifact. The

category NameToken 1 attr This denotes the role of the engineering object in the

domain NameToken 0..1 attr This denotes the domain in which the engineering object

revisionLabel RevisionLabelString \* attr This is a revision label denoting a particular version of the

<span id="page-82-0"></span>shortLabel NameToken 1 attr This is the short name of the engineering object. Note

**Table A.9: EngineeringObject**

83 of 109 Document ID 128: AUTOSAR\_CP\_SWS\_MemoryMapping

The engineering object is uniquely identified by domain+category+shortLabel+revisionLabel.

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::EngineeringObject

*Subclasses* AutosarEngineeringObject, BuildEngineeringObject, Graphic

*Attribute Type Mult. Kind Note*

*Class Identifiable* (abstract)

*Base ARObject*, *MultilanguageReferrable*, *[Referrable](#page-90-2)*

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

description. In particular, Identifiables might contain Identifiables.

*Note* Instances of this class can be referred to by their identifier (within the namespace borders). In addition to

*Subclasses* ARPackage, *AbstractDoIpLogicAddressProps*, *AbstractEvent*, *AbstractImplementationDataTypeElement*,

<span id="page-83-0"></span>this, Identifiables are objects which contribute significantly to the overall structure of an AUTOSAR

*AbstractSecurityEventFilter*, *AbstractSecurityIdsmInstanceFilter*, *AbstractServiceInstance*, AppOsTask ProxyToEcuTaskProxyMapping, ApplicationEndpoint, ApplicationError, ApplicationPartitionToEcuPartition Mapping, AppliedStandard, AsynchronousServerCallResultPoint, *AtpBlueprint*, *AtpBlueprintable*, *Atp Classifier*, *AtpFeature*, AutosarOperationArgumentInstance, AutosarVariableInstance, *BinaryManifest AddressableObject*, BinaryManifestItemDefinition, *BinaryManifestResource*, BinaryManifestResource Definition, BlockState, BswInternalTriggeringPoint, BswModuleDependency, *BuildActionEntity*, Build ActionEnvironment, CanTpAddress, CanTpChannel, CanTpNode, Chapter, ClassContentConditional, ClientIdDefinition, ClientServerOperation, Code, *CollectableElement*, ComManagementMapping, *Comm ConnectorPort*, *CommunicationConnector*, *CommunicationController*, Compiler, ConsistencyNeeds, ConsumedEventGroup, *CouplingElementAbstractDetails*, CouplingPort, *CouplingPortAbstractShaper*, *CouplingPortStructuralElement*, *CpSoftwareClusterResource*, CpSoftwareClusterResourceToApplication PartitionMapping, CpSoftwareClusterToApplicationPartitionMapping, CpSoftwareClusterToEcuInstance Mapping, CpSoftwareClusterToResourceMapping, *CryptoServiceMapping*, DataPrototypeGroup, Data PrototypeTransformationPropsIdent, DataTransformation, DdsCpDomain, DdsCpPartition, DdsCpQos Profile, DdsCpTopic, [DependencyOnArtifact,](#page-80-0) *DiagEventDebounceAlgorithm*, DiagnosticAuthTransmit CertificateEvaluation, DiagnosticConnectedIndicator, DiagnosticDataElement, DiagnosticDebounce AlgorithmProps, DiagnosticFunctionInhibitSource, DiagnosticParameterElement, *DiagnosticRoutine Subfunction*, DltApplication, DltArgument, DltLogChannel, DltMessage, DoIpInterface, DoIpLogic Address, DoIpRoutingActivation, ECUMapping, *EOCExecutableEntityRefAbstract*, EcuPartition, Ecuc ContainerValue, *EcucDefinitionElement*, EcucDestinationUriDef, EcucEnumerationLiteralDef, Ecuc Query, EcucValidationCondition, EndToEndProtection, EthernetWakeupSleepOnDatalineConfig, Event Handler, ExclusiveArea, *ExecutableEntity*, *ExecutionTime*, FMAttributeDef, FMFeatureMapAssertion, FM FeatureMapCondition, FMFeatureMapElement, FMFeatureRelation, FMFeatureRestriction, FMFeature Selection, FlatInstanceDescriptor, FlexrayArTpNode, FlexrayTpConnectionControl, FlexrayTpNode, FlexrayTpPduPool, *FrameTriggering*, GeneralParameter, GlobalTimeGateway, *GlobalTimeMaster*, *GlobalTimeSlave*, *HeapUsage*, HwAttributeDef, HwAttributeLiteralDef, HwPin, HwPinGroup, *IEEE1722 TpAcfBus*, *IEEE1722TpAcfBusPart*, IPSecRule, IPv6ExtHeaderFilterList, ISignalToIPduMapping, ISignal Triggering, *IdentCaption*, ImpositionTime, InternalTriggeringPoint, J1939SharedAddressCluster, J1939Tp Node, Keyword, LifeCycleState, LinScheduleTable, LinTpNode, Linker, MacAddressVlanMembership, MacMulticastGroup, MacSecKayParticipant, McDataInstance, [MemorySection,](#page-88-0) ModeDeclaration, Mode DeclarationMapping, ModeSwitchPoint, NetworkEndpoint, *NmCluster*, NmEcu, *NmNode*, NvBlock Descriptor, *PackageableElement*, ParameterAccess, PduActivationRoutingGroup, PduToFrameMapping, PduTriggering, PerInstanceMemory, *PhysicalChannel*, PortElementToCommunicationResourceMapping,

PortGroup, *PortInterfaceMapping*, ResourceConsumption, RootSwCompositionPrototype, Rpt Component, RptContainer, RptExecutableEntity, RptExecutableEntityEvent, RptExecutionContext, Rpt Profile, RptServicePoint, RteEventInCompositionSeparation, RteEventInCompositionToOsTaskProxy Mapping, RteEventInSystemSeparation, RteEventInSystemToOsTaskProxyMapping, RunnableEntity Group, *SdgAttribute*, SdgClass, SecOcJobRequirement, SecureCommunicationAuthenticationProps, SecureCommunicationFreshnessProps, SecurityEventContextDataElement, SecurityEventContextProps, *ServerCallPoint*, *ServiceNeeds*, SignalServiceTranslationElementProps, SignalServiceTranslationEvent Props, SignalServiceTranslationProps, SocketAddress, SomeipTpChannel, *SpecElementReference*, *StackUsage*, StaticSocketConnection, StructuredReq, SwGenericAxisParamType, SwServiceArg, Swc ServiceDependency, SwcToApplicationPartitionMapping, SwcToEcuMapping, [SwcToImplMapping,](#page-100-0) SwitchAsynchronousTrafficShaperGroupEntry, SwitchFlowMeteringEntry, SwitchStreamFilterActionDest PortModification, SwitchStreamFilterEntry, SwitchStreamFilterRule, SwitchStreamGateEntry, Switch StreamIdentification, [SystemMapping,](#page-100-1) SystemSignalGroupToCommunicationResourceMapping, System SignalToCommunicationResourceMapping, TDCpSoftwareClusterMapping, TDCpSoftwareCluster ResourceMapping, TcpOptionFilterList, *TimingClock*, TimingClockSyncAccuracy, TimingCondition, *TimingConstraint*, *TimingDescription*, TimingExtensionResource, TimingModeInstance, TlsCryptoCipher Suite, TlsCryptoCipherSuiteProps, Topic1, TpAddress, TraceableTable, TraceableText, *TracedFailure*, TransformationISignalPropsIdent, *TransformationProps*, TransformationTechnology, Trigger, Variable

Access, VariationPointProxy, ViewMap, VlanConfig, WaitPoint

5

84 of 109 Document ID 128: AUTOSAR\_CP\_SWS\_MemoryMapping

*Attribute Type Mult. Kind Note*

model element (e.g. the ECU Configuration Parameter Values). These are not intended as documentation but

of the Identifiable. It affects the expected existence of attributes and the applicability of constraints.

description what the object in question is about. It is only one paragraph! Desc is intended to be collected into overview tables. This property helps a human reader to

More elaborate documentation, (in particular how the object is built or used) should go to "introduction".

unique identifier for an instance of a meta-class. The values of this attribute should be globally unique strings prefixed by the type of identifier. For example, to include a DCE UUID as defined by The Open Group, the UUID would be preceded by "DCE:". The values of this attribute may be used to support merging of different AUTOSAR models. The form of the UUID (Universally Unique Identifier) is taken from a standard defined by the Open Group (was Open Software Foundation). This standard is widely used, including by Microsoft for COM (GUIDs) and by many companies for DCE, which is based on CORBA. The method for generating these 128-bit IDs is published in the standard and the effectiveness and uniqueness of the IDs is not in practice disputed. If the id namespace is

4

adminData AdminData 0..1 aggr This represents the administrative data for the identifiable

annotation Annotation \* aggr Possibility to provide additional notes while defining a

<span id="page-84-0"></span>category CategoryString 0..1 attr The category is a keyword that specializes the semantics

introduction DocumentationBlock 0..1 aggr This represents more information about how the object in

**Table A.10: Identifiable**

85 of 109 Document ID 128: AUTOSAR\_CP\_SWS\_MemoryMapping

uuid String 0..1 attr The purpose of this attribute is to provide a globally

object.

**Tags:**

**Stereotypes:** atpSplitable

atp.Splitkey=adminData xml.sequenceOffset=-40

are mere design notes.

**Tags:** xml.sequenceOffset=-25

**Tags:** xml.sequenceOffset=-50

identify the object in question.

**Tags:** xml.sequenceOffset=-60

**Tags:** xml.sequenceOffset=-30

DocumentationBlock.

question is built or is used. Therefore it is a

omitted, DCE is assumed. An example is

manage the timestamp. **Tags:** xml.attribute=true

"DCE:2fac1234-31f8-11b4-a222-08002b34c003". The uuid attribute has no semantic meaning for an AUTOSAR model and there is no requirement for AUTOSAR tools to

0..1 aggr This represents a general but brief (one paragraph)

*Class Identifiable* (abstract)

desc MultiLanguageOverview Paragraph

*Class Implementation* (abstract)

*Aggregated by* ARPackage.element

buildAction Manifest

<span id="page-85-2"></span>generated Artifact

programming Language

*Element*, *[Referrable](#page-90-2) Subclasses* [BswImplementation,](#page-76-0) [SwcImplementation](#page-96-0)

Programminglanguage

<span id="page-85-0"></span>Enum

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::Implementation

*Note* Description of an implementation a single software component or module.

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-83-0)*, *MultilanguageReferrable*, *Packageable*

codeDescriptor Code \* aggr Specifies the provided implementation code.

compiler Compiler \* aggr Specifies the compiler for which this implementation has

hwElement HwElement \* ref The hardware elements (e.g. the processor) required for

mcSupport McSupportData 0..1 aggr The measurement & calibration support data belonging to

in.

**Tags:**

5

86 of 109 Document ID 128: AUTOSAR\_CP\_SWS\_MemoryMapping

linker Linker \* aggr Specifies the linker for which this implementation has

requiredArtifact [DependencyOnArtifact](#page-80-0) \* aggr Specifies that this Implementation depends on the

<span id="page-85-1"></span>BuildActionManifest 0..1 ref A manifest specifying the intended build actions for the

**Tags:**

been released

[DependencyOnArtifact](#page-80-0) \* aggr Relates to an artifact that will be generated during the

**Tags:**

software delivered with this implementation. **Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=buildActionManifest.buildActionManifest, buildActionManifest.variationPoint.shortLabel vh.latestBindingTime=codeGenerationTime

integration of this Implementation by an associated generator tool. Note that this is an optional information since it might not always be in the scope of a single module or component to provide this information.

atp.Splitkey=generatedArtifact.shortName, generated

this implementation. The measurement & calibration support data belonging to this implementation. The aggregation is <<atpSplitable>> because in case of an already existing BSW Implementation model, this description will be added later in the process, namely at

**Stereotypes:** atpSplitable; atpVariation

Artifact.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

this implementation.

code generation time. **Stereotypes:** atpSplitable **Tags:** atp.Splitkey=mcSupport

0..1 attr Programming language the implementation was created

existence of another artifact (e.g. a library). This aggregation of DependencyOnArtifact is subject to variability with the purpose to support variability in the

atp.Splitkey=requiredArtifact.shortName, required

implementation might cause different dependencies, e.g.

implementations. Different algorithms in the

**Stereotypes:** atpSplitable; atpVariation

the number of used libraries.

Artifact.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

been released.

generate additional artifacts during integration. **Stereotypes:** atpSplitable; atpVariation

GeneratorTool.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

atp.Splitkey=requiredGeneratorTool.shortName, required

are described within the ResourceConsumption class.

**Tags:** atp.Splitkey=resourceConsumption.shortName

behavior to be attached to an implementation description (for AUTOSAR Service, ECU Abstraction and Complex Driver Components). It is up to the methodology to define whether this reference has to be set for the Swc- or Bsw

contains three levels (like major, minor, patch), its values

4

<span id="page-86-2"></span>[DependencyOnArtifact](#page-80-0) \* aggr Relates this Implementation to a generator tool in order to

ResourceConsumption 0..1 aggr All static and dynamic resources for each implementation

SwcBswMapping 0..1 ref This allows a mapping between an SWC and a BSW

swVersion RevisionLabelString 0..1 attr Software version of this implementation. The numbering

<span id="page-86-1"></span>**Table A.11: Implementation**

*Note* Describes a reusable data type on the implementation level. This will typically correspond to a typedef in

*Base ARElement*, *ARObject*, *AbstractImplementationDataType*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*,

5

87 of 109 Document ID 128: AUTOSAR\_CP\_SWS\_MemoryMapping

*AtpType*, *AutosarDataType*, *CollectableElement*, *[Identifiable](#page-83-0)*, *MultilanguageReferrable*, *Packageable*

String 0..1 attr Specifies the profile which the array will follow in case this

Boolean 0..1 attr This attribute is only valid if the attribute category is set to STRUCTURE.

optional.

data type is a variable size array.

If set to true, this attribute indicates that the ImplementationDataType has been created with the intention to define at least one element of the structure as

String 0..1 attr Optional: code generator used.

<span id="page-86-0"></span>vendorId PositiveInteger 0..1 attr Vendor ID of this Implementation according to the

*Package* M2::AUTOSARTemplates::CommonStructure::ImplementationDataTypes

**Tags:** atp.recommendedPackage=ImplementationDataTypes

**Stereotypes:** atpSplitable

Implementtion or for both.

are vendor specific.

AUTOSAR vendor list

**Tags:**

*Class Implementation* (abstract)

*Class* **ImplementationDataType**

C-code.

*Aggregated by* ARPackage.element

*Element*, *[Referrable](#page-90-2)*

*Attribute Type Mult. Kind Note*

required GeneratorTool

resource Consumption

swcBsw Mapping

usedCode Generator

dynamicArray SizeProfile

isStructWith Optional Element

\* aggr Specifies an element of an array, struct, or union data

DataType representing a structure. **Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=subElement.shortName, sub Element.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

**Tags:** atp.Splitkey=symbolProps.shortName

AUTOSAR toolchain is supposed to trigger data type

The aggregation of ImplementionDataTypeElement is subject to variability with the purpose to support the conditional existence of elements inside a Implementation

4

symbolProps SymbolProps 0..1 aggr This represents the SymbolProps for the Implementation

**Table A.12: ImplementationDataType**

typeEmitter NameToken 0..1 attr This attribute is used to control which part of the

*Note* Enumeration to specify the name pattern of the Memory Allocation Keyword.

default value if the attribute does not exist. **Tags:** atp.EnumerationLiteralIndex=0

**Tags:** atp.EnumerationLiteralIndex=1

type.

**Tags:**

DataType.

<span id="page-87-1"></span>definitions.

The MemorySection shortNames of referring MemorySections and therefore the belonging Memory Allocation Keywords in the code are build with the shortName of the SwAddrMethod. This is the

<span id="page-87-0"></span>The MemorySection shortNames of referring MemorySections and therefore the belonging Memory Allocation Keywords in the code are build with the shortName of the SwAddrMethod and a variable

Thereby the alignment postfix needs to be consistent with the alignment attribute of the related

**Table A.13: MemoryAllocationKeywordPolicyType**

88 of 109 Document ID 128: AUTOSAR\_CP\_SWS\_MemoryMapping

**Stereotypes:** atpSplitable

*Class* **ImplementationDataType**

ImplementationData TypeElement

*Enumeration* **MemoryAllocationKeywordPolicyType** *Package* M2::MSR::DataDictionary::AuxillaryObjects

alignment postfix.

MemorySection.

*Literal Description*

addrMethodShort

addrMethodShort NameAndAlignment

Name

*Aggregated by* [SwAddrMethod.](#page-94-1)[memoryAllocationKeywordPolicy](#page-94-4)

subElement (ordered)

*Class* **MemorySection**

where

Alignment

header files.

*Aggregated by* ResourceConsumption.memorySection

*Package* M2::AUTOSARTemplates::CommonStructure::ResourceConsumption::MemorySectionUsage

Typically the section name is build according the pattern:

the same or equally named SwAddrMethods.

*Base ARObject*, *[Identifiable](#page-83-0)*, *MultilanguageReferrable*, *[Referrable](#page-90-2)*

*Attribute Type Mult. Kind Note*

*Note* Provides a description of an abstract memory section used in the Implementation for code or data. It shall

<SwAddrMethod shortName>[\_<further specialization nominator>][\_<alignment>]

• **[<SwAddrMethod shortName>]** is the shortName of the referenced SwAddrMethod

<span id="page-88-0"></span>be declared by the Implementation Description of the module or component, which actually allocates the memory in its code. This means in case of data prototypes which are allocated by the RTE, that the generated Implementation Description of the RTE shall contain the corresponding MemorySections. The attribute "symbol" (if symbol is missing: "shortName") defines the module or component specific section name used in the code. For details see the document "Specification of Memory Mapping".

• **[\_<further specialization nominator>]** is an optional infix to indicate the specialization in the case that several MemorySections for different purpose of the same Implementation Description referring to

• **[\_<alignment>]** is the alignment attributes value and is only applicable in the case that the memory AllocationKeywordPolicy value of the referenced SwAddrMethod is set to addrMethodShortNameAnd

MemorySection used to Implement the code of RunnableEntitys and BswSchedulableEntitys shall have a symbol (if missing: shortName) identical to the referred SwAddrMethod to conform to the generated RTE

within this memory section.

Addrmethod is the same.

keyword "static inline".

"inline".

section. This allows to locate different Executable Entitities in different sections even if the associated Sw

implemented in a way that it either resolves to aninline function or to a standard function depending on

The following two values are standardized (to be used for code sections only and exclusively to each other):

• INLINE - The code section is declared with the keyword

• LOCAL\_INLINE - The code section is declared with the

In both cases (INLINE and LOCAL\_INLINE) the inline expansion depends on the compiler. Depending on this, the code section either corresponds to an actual section in memory or is put into the section of the caller.

in the code. The existence of a prefix element supersedes rules for a default prefix (such as the Bsw ModuleDescription's shortName). This allows the user to define several name spaces for memory sections within

the scope of one module, cluster or SWC.

This is applicable to code sections only.

conditions set at a later point in time.

In addition to the section name described above, a prefix is used in the corresponding macro code in order to define a name space. This prefix is by default given by the shortName of the BswModule

Description resp. the SwComponentType. It can be superseded by the prefix attribute.

alignment AlignmentType 0..1 attr The attribute describes the typical alignment of objects

executableEntity ExecutableEntity \* ref Reference to the ExecutableEntitites located in this

option Identifier \* attr The service (in AUTOSAR: BswModuleEntry) is

<span id="page-88-1"></span>prefix [SectionNamePrefix](#page-94-0) 0..1 ref The prefix used to set the memory section's namespace

5

89 of 109 Document ID 128: AUTOSAR\_CP\_SWS\_MemoryMapping

size PositiveInteger 0..1 attr The size in bytes of the section.

(abstract) memory section is part of an overall SwAddr Method, referred by the upstream declarations (e.g. calibration parameters, data element prototypes, code entities) which share a common addressing strategy. This can be evaluated for the ECU configuration of the build

This association shall always be declared by the Implementation description of the module or component, which allocates the memory in its code. This means in case of data prototypes which are allocated by the RTE, that the software components only declare the grouping of its data prototypes to SwAddrMethods, and the generated Implementation Description of the RTE actually

description. By using this attribute for code generation (instead of the shortName) it is possible to define several different MemorySections having the same name - e.g. symbol = CODE - but using different sectionName

4

support.

Prefixes.

sets up this association.

swAddrmethod [SwAddrMethod](#page-94-1) 0..1 ref This association indicates that this module specific

<span id="page-89-0"></span>symbol Identifier 0..1 attr Defines the section name as explained in the main

<span id="page-89-3"></span>**Table A.14: MemorySection**

*Note* Enumeration to specify the essential nature of the data which can be allocated in a common memory

calibrationVariables This memory section is reserved for "virtual variables" that are computed by an MCD system during a

class by the means of the AUTOSAR Memory Mapping.

measurement session but do not exist in the ECU memory.

<span id="page-89-1"></span>code To be used for mapping code to application block, boot block, external flash etc.

time "virtual parameters" are allocated in the ECU memory.

parameters) during an offline-calibration session.

configData Constants with attributes that show that they reside in one segment for module configuration.

excludeFromFlash This memory section is reserved for "virtual parameters" that are taken for computing the values of

<span id="page-89-2"></span>var To be used for global or static variables. The expected initialization is specified with the attribute

**Table A.15: MemorySectionType**

90 of 109 Document ID 128: AUTOSAR\_CP\_SWS\_MemoryMapping

so-called dependent parameter of an MCD system. Dependent Parameters that are not at the same

Virtual parameters, on the other hand, are not allocated in the ECU memory. Virtual parameters exist in the ECU Hex file for the purpose of being considered (for computing the values of dependent

**Tags:** atp.EnumerationLiteralIndex=2 calprm To be used for calibratable constants of ECU-functions. **Tags:** atp.EnumerationLiteralIndex=3

**Tags:** atp.EnumerationLiteralIndex=4

**Tags:** atp.EnumerationLiteralIndex=5

**Tags:** atp.EnumerationLiteralIndex=6

**Tags:** atp.EnumerationLiteralIndex=7

**Tags:** atp.EnumerationLiteralIndex=9

sectionInitializationPolicy.

const To be used for global or static constants.

*Class* **MemorySection**

*Enumeration* **MemorySectionType**

*Literal Description*

*Aggregated by* [SwAddrMethod.](#page-94-1)[sectionType](#page-94-3)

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

RunnableEntity can be invoked concurrently (even for one instance of the corresponding AtomicSwComponent Type). This implies that it is the responsibility of the implementation of the RunnableEntity to take care of this

xml.enforceMinMultiplicity=true xml.sequenceOffset=-100

**Tags:** xml.sequenceOffset=-90

*Class Referrable* (abstract)

*Base ARObject*

*Class* **RunnableEntity**

shortName Fragment

argument (ordered)

asynchronous ServerCall ResultPoint

canBeInvoked Concurrently

*Package* M2::AUTOSARTemplates::GenericStructure::GeneralTemplateClasses::Identifiable

*Attribute Type Mult. Kind Note*

*Note* Instances of this class can be referred to by their identifier (while adhering to namespace borders).

*Subclasses AtpDefinition*, BswDistinguishedPartition, *BswModuleCallPoint*, BswModuleClientServerEntry, Bsw

<span id="page-90-2"></span>VariableAccess, CouplingPortTrafficClassAssignment, *DiagnosticEnvModeElement*, EthernetPriority Regeneration, ExclusiveAreaNestingOrder, *HwDescriptionEntity*, *ImplementationProps*, LinSlaveConfig Ident, ModeTransition, *MultilanguageReferrable*, PncMappingIdent, *SingleLanguageReferrable*, SoConI

**Tags:**

Type and are executed under control of the RTE. RunnableEntities are for instance set up to respond to

a RunnableEntity.

implementation.

Point.shortLabel

form of concurrency.

**Tags:**

Boolean 0..1 attr If the value of this attribute is set to "true" the enclosing

5

91 of 109 Document ID 128: AUTOSAR\_CP\_SWS\_MemoryMapping

ShortNameFragment \* aggr This specifies how the Referrable.shortName is

<span id="page-90-1"></span>**Table A.16: Referrable**

*Note* A RunnableEntity represents the smallest code-fragment that is provided by an AtomicSwComponent

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *ExecutableEntity*, *[Identifiable](#page-83-0)*, *Multilanguage*

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior

data reception or operation invocation on a server.

*Referrable*, *[Referrable](#page-90-2)*

RunnableEntity Argument

AsynchronousServer CallResultPoint

*Aggregated by AtpClassifier*.atpFeature, [SwcInternalBehavior.](#page-96-1)[runnable](#page-99-0) *Attribute Type Mult. Kind Note*

PduIdentifier, SocketConnectionBundle, TimeSyncServerConfiguration, TpConnectionIdent

<span id="page-90-0"></span>shortName Identifier 1 attr This specifies an identifying shortName for the object. It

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

92 of 109 Document ID 128: AUTOSAR\_CP\_SWS\_MemoryMapping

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

93 of 109 Document ID 128: AUTOSAR\_CP\_SWS\_MemoryMapping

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

**Table A.17: RunnableEntity**

94 of 109 Document ID 128: AUTOSAR\_CP\_SWS\_MemoryMapping

serverCallPoint ServerCallPoint \* aggr The RunnableEntity has a ServerCallPoint. The

symbol CIdentifier 0..1 attr The symbol describing this RunnableEntity's entry point.

waitPoint WaitPoint \* aggr The WaitPoint associated with the RunnableEntity.

*Class* **RunnableEntity**

parameter Access

readLocal Variable

writtenLocal Variable

(header file) containing the preprocessor implementation

The usage of this link supersedes the usage of a memory mapping header with the default name (derived from the

of memory sections with this prefix.

BswModuleDescription's shortName).

0..1 attr Enumeration to specify the name pattern of the Memory

related objects shall be placed.

0..1 attr Specifies the expected initialization of the variables

as the attribute value "INIT"

associated with this addressing method.

intended properties of the MemorySection in with the

These properties are handled as to be selected. The

In the Memory Mapping configuration, this option list is used to determine an appropriate MemMapAddressing

(inclusive those which are implementing VariableData Prototypes). Therefore this is an implementation constraint for initialization code of BSW modules (especially RTE) as well as the start-up code which initializes the memory segment to which the AutosarData Prototypes referring to the SwAddrMethod's are later on

If the attribute is not defined it has the identical semantic

intended options are mentioned in the list.

Allocation Keyword.

ModeSet.

mapped.

<span id="page-94-0"></span>*Class* **SectionNamePrefix**

*Class* **SwAddrMethod**

*Aggregated by* ARPackage.element

memory Allocation KeywordPolicy

<span id="page-94-5"></span>section Initialization Policy

the using module or SWC. *Base ARObject*, *ImplementationProps*, *[Referrable](#page-90-2) Aggregated by* ResourceConsumption.sectionNamePrefix

*Package* M2::MSR::DataDictionary::AuxillaryObjects

*Attribute Type Mult. Kind Note*

*Package* M2::AUTOSARTemplates::CommonStructure::ResourceConsumption::MemorySectionUsage

*Note* A prefix to be used for generated code artifacts defining a memory section name in the source code of

<span id="page-94-2"></span>implementedIn [DependencyOnArtifact](#page-80-0) 0..1 ref Optional reference that allows to Indicate the code artifact

<span id="page-94-1"></span>**Table A.18: SectionNamePrefix**

*Note* Used to assign a common addressing method, e.g. common memory section, to data or code objects.

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *CollectableElement*, *[Identifiable](#page-83-0)*, *Multilanguage*

option Identifier \* attr This attribute introduces the ability to specify further

<span id="page-94-3"></span>sectionType [MemorySectionType](#page-89-3) 0..1 attr Defines the type of memory sections which can be

**Table A.19: SwAddrMethod**

95 of 109 Document ID 128: AUTOSAR\_CP\_SWS\_MemoryMapping

These objects could actually live in different modules or components.

**Tags:** atp.recommendedPackage=SwAddrMethods

*Referrable*, *PackageableElement*, *[Referrable](#page-90-2)*

*Attribute Type Mult. Kind Note*

<span id="page-94-4"></span>[MemoryAllocation](#page-87-1) [KeywordPolicyType](#page-87-1)

SectionInitialization PolicyType

*Class* **SwBaseType**

*Aggregated by* ARPackage.element

*Aggregated by* ARPackage.element

consistency Needs

swcMapping Constraint

swComponent Documentation

*Package* M2::MSR::AsamHdo::BaseTypes

*Class SwComponentType* (abstract)

*Note* This meta-class represents a base type used within ECU software. **Tags:** atp.recommendedPackage=BaseTypes

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Components

*Attribute Type Mult. Kind Note* – – – – –

*Note* Base class for AUTOSAR software components.

*Attribute Type Mult. Kind Note*

SwComponentMapping

Constraints

SwComponent Documentation

<span id="page-95-1"></span>*MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-90-2)*

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *BaseType*, *CollectableElement*, *[Identifiable](#page-83-0)*,

<span id="page-95-0"></span>**Table A.20: SwBaseType**

*Base ARElement*, *ARObject*, *AtpBlueprint*, *AtpBlueprintable*, *AtpClassifier*, *AtpType*, *CollectableElement*, *[Identifiable](#page-83-0)*, *MultilanguageReferrable*, *PackageableElement*, *[Referrable](#page-90-2) Subclasses [AtomicSwComponentType](#page-75-2)*, CompositionSwComponentType, ParameterSwComponentType

port PortPrototype \* aggr The PortPrototypes through which this SwComponent

portGroup PortGroup \* aggr A port group being part of this component.

ConsistencyNeeds \* aggr This represents the collection of ConsistencyNeeds

**Tags:**

**Tags:**

Label

**Tags:**

**Tags:**

unitGroup UnitGroup \* ref This allows for the specification of which UnitGroups are

**Table A.21: SwComponentType**

96 of 109 Document ID 128: AUTOSAR\_CP\_SWS\_MemoryMapping

Point.shortLabel

ComponentType.

owned by the enclosing SwComponentType. **Stereotypes:** atpSplitable; atpVariation

Needs.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

\* ref Reference to constraints that are valid for this Sw

0..1 aggr This adds a documentation to the SwComponentType. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

xml.sequenceOffset=-10

atp.Splitkey=swComponentDocumentation, sw ComponentDocumentation.variationPoint.shortLabel

relevant in the context of referencing SwComponentType.

Type can communicate.

PortPrototypes.

atp.Splitkey=consistencyNeeds.shortName, consistency

The aggregation of PortPrototype is subject to variability with the purpose to support the conditional existence of

atp.Splitkey=port.shortName, port.variationPoint.short

atp.Splitkey=portGroup.shortName, portGroup.variation

*Class* **SwcImplementation**

*Aggregated by* ARPackage.element

Size

*Class* **SwcInternalBehavior**

to.

*Referrable*, *[Referrable](#page-90-2)*

*Attribute Type Mult. Kind Note*

perInstance MemorySize

required RTEVendor

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcImplementation

**Tags:** atp.recommendedPackage=SwcImplementations

<span id="page-96-0"></span>usage in application software.

*PackageableElement*, *[Referrable](#page-90-2)*

*Attribute Type Mult. Kind Note*

PerInstanceMemory

*Note* This meta-class represents a specialization of the general Implementation meta-class with respect to the

Implementation.

**Tags:**

String 0..1 attr Identify a specific RTE vendor. This information is

software-component with respect to the RTE, i.e. the RunnableEntities and the RTEEvents they respond

<span id="page-96-1"></span>**Table A.22: SwcImplementation**

*Base ARObject*, *AtpClassifier*, *AtpFeature*, *AtpStructureElement*, *[Identifiable](#page-83-0)*, *InternalBehavior*, *Multilanguage*

5

97 of 109 Document ID 128: AUTOSAR\_CP\_SWS\_MemoryMapping

*Note* The SwcInternalBehavior of an AtomicSwComponentType describes the relevant aspects of the

*Package* M2::AUTOSARTemplates::SWComponentTemplate::SwcInternalBehavior

*Aggregated by [AtomicSwComponentType](#page-75-2)*[.internalBehavior,](#page-75-4) *AtpClassifier*.atpFeature

\* aggr Allows a definition of the size of the per-instance memory

objects, in this case PerInstanceMemory. **Stereotypes:** atpSplitable; atpVariation

MemorySize.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

atp.Splitkey=perInstanceMemorySize, perInstance

potentially important at the time of integrating (in particular: linking) the application code with the RTE. The

semantics is that (if the association exists) the corresponding code has been created to fit to the vendor-mode RTE provided by this specific vendor. Attempting to integrate the code with another RTE generated in vendor mode is in general not possible.

for this implementation. The aggregation of PerInstance MemorySize is subject to variability with the purpose to support variability in the software components implementations. Typically different algorithms in the implementation are requiring different number of memory

*Base ARElement*, *ARObject*, *CollectableElement*, *[Identifiable](#page-83-0)*, *[Implementation](#page-85-1)*, *MultilanguageReferrable*,

behavior [SwcInternalBehavior](#page-96-1) 0..1 ref The internal behavior implemented by this

be available for each instance of the SW-component. This is typically only useful if supportsMultipleInstantiation is set to "true" or if the component defines NVRAM

The aggregation of arTypedPerInstanceMemory is subject to variability with the purpose to support variability in the software component's implementations. Typically different algorithms in the implementation are requiring different

atp.Splitkey=arTypedPerInstanceMemory.shortName, ar TypedPerInstanceMemory.variationPoint.shortLabel

The aggregation of RTEEvent is subject to variability with the purpose to support the conditional existence of RTE events. Note: the number of RTE events might vary due to the conditional existence of PortPrototypes using Data ReceivedEvents or due to different scheduling needs of

atp.Splitkey=event.shortName, event.variationPoint.short

When no SwcExclusiveAreaPolicy is specified for an

atp.Splitkey=exclusiveAreaPolicy, exclusiveArea

communication among runnables of the same component. The aggregation of explicitInterRunnable Variable is subject to variability with the purpose to support variability in the software components implementations. Typically different algorithms in the implementation are requiring different number of memory

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

atp.Splitkey=explicitInterRunnableVariable.shortName, explicitInterRunnableVariable.variationPoint.shortLabel

4

[VariableDataPrototype](#page-104-1) \* aggr Defines an AUTOSAR typed memory-block that needs to

**Tags:**

InternalBehavior.

algorithms.

**Tags:**

Label

**Tags:**

[VariableDataPrototype](#page-104-1) \* aggr Implement state message semantics for establishing

objects.

**Tags:**

5

98 of 109 Document ID 128: AUTOSAR\_CP\_SWS\_MemoryMapping

event RTEEvent \* aggr This is a RTEEvent specified for the particular Swc

access via permanent blocks.

number of memory objects.

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

\* aggr Options how to generate the ExclusiveArea related APIs.

ExclusiveArea the default values apply. **Stereotypes:** atpSplitable; atpVariation

Policy.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

*Class* **SwcInternalBehavior**

<span id="page-97-0"></span>arTypedPer Instance Memory

exclusiveArea Policy

<span id="page-97-1"></span>explicitInter Runnable Variable

SwcExclusiveArea

Policy

communication among runnables of the same component. The aggregation of implicitInterRunnable Variable is subject to variability with the purpose to support variability in the software components implementations. Typically different algorithms in the implementation are requiring different number of memory

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Tags:** atp.Splitkey=includedDataTypeSet

\* aggr The purpose of this is that within the context of a given

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

Memory.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

DefProps.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

component for its implementation. **Stereotypes:** atpSplitable

\* aggr This aggregation represents the included Mode

DeclarationGroups **Stereotypes:** atpSplitable

atp.Splitkey=implicitInterRunnableVariable.shortName, implicitInterRunnableVariable.variationPoint.shortLabel

**Tags:** atp.Splitkey=includedModeDeclarationGroupSet

SwComponentType some data def properties of individual instantiations can be modified. The aggregation of InstantiationDataDefProps is subject to variability with the purpose to support the conditional existence of Port Prototypes and component local memories like "per InstanceParameter" or "arTypedPerInstanceMemory".

atp.Splitkey=instantiationDataDefProps, instantiationData

software component. The aggregation of PerInstance Memory is subject to variability with the purpose to support variability in the software components implementations. Typically different algorithms in the implementation are requiring different number of memory

atp.Splitkey=perInstanceMemory.shortName, perInstance

4

[VariableDataPrototype](#page-104-1) \* aggr Implement state message semantics for establishing

objects.

**Tags:**

**Tags:**

PerInstanceMemory \* aggr Defines a per-instance memory object needed by this

objects.

**Tags:**

5

99 of 109 Document ID 128: AUTOSAR\_CP\_SWS\_MemoryMapping

IncludedDataTypeSet \* aggr The includedDataTypeSet is used by a software

*Class* **SwcInternalBehavior**

IncludedMode DeclarationGroupSet

Props

InstantiationDataDef

<span id="page-98-0"></span>implicitInter Runnable Variable

includedData TypeSet

includedMode Declaration GroupSet

instantiation DataDefProps

perInstance Memory

\* aggr Defines parameter(s) or characteristic value(s) that needs to be available for each instance of the

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

scheduling needs of algorithms. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

\* aggr Defines the requirements on AUTOSAR Services for a

**Stereotypes:** atpSplitable; atpVariation

Dependency.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

number of memory objects.

**Tags:**

**Tags:**

**Tags:**

Point.shortLabel

InternalBehavior.

Point.shortLabel

particular item.

ServiceNeeds.

Splitable>>.

**Tags:**

5

100 of 109 Document ID 128: AUTOSAR\_CP\_SWS\_MemoryMapping

software-component. This is typically only useful if supportsMultipleInstantiation is set to "true". The aggregation of perInstanceParameter is subject to variability with the purpose to support variability in the software components implementations. Typically different algorithms in the implementation are requiring different

atp.Splitkey=perInstanceParameter.shortName, per InstanceParameter.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

from a runnable to the RTE and vice versa. The aggregation of PortPrototypes is subject to variability with the purpose to support the conditional existence of ports.

atp.Splitkey=portAPIOption, portAPIOption.variation

The aggregation of RunnableEntity is subject to variability with the purpose to support the conditional existence of RunnableEntities. Note: the number of RunnableEntities might vary due to the conditional existence of Port Prototypes using DataReceivedEvents or due to different

atp.Splitkey=runnable.shortName, runnable.variation

The aggregation of SwcServiceDependency is subject to variability with the purpose to support the conditional existence of ports as well as the conditional existence of

The SwcServiceDependency owned by an SwcInternal Behavior can be located in a different physical file in order to support that SwcServiceDependency might be provided in later development steps or even by different expert domain (e.g OBD expert for Obd related Service Needs) tools. Therefore the aggregation is <<atp

atp.Splitkey=serviceDependency.shortName, service

4

portAPIOption PortAPIOption \* aggr Options for generating the signature of port-related calls

<span id="page-99-0"></span>runnable [RunnableEntity](#page-90-1) \* aggr This is a RunnableEntity specified for the particular Swc

*Class* **SwcInternalBehavior**

ParameterData Prototype

perInstance Parameter

service Dependency SwcService Dependency

\* aggr Defines parameter(s) or characteristic value(s) shared

different number of memory objects. **Stereotypes:** atpSplitable; atpVariation

Parameter.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

between SwComponentPrototypes of the same Sw ComponentType The aggregation of sharedParameter is subject to variability with the purpose to support variability in the software components implementations. Typically different algorithms in the implementation are requiring

atp.Splitkey=sharedParameter.shortName, shared

**Tags:** atp.Splitkey=variationPointProxy.shortName

\* iref Reference to the software component instances that are

Implementation.

InstanceRef

[SwcImplementation](#page-96-0) 0..1 ref Reference to a specific Implementation description.

an ECU.

<span id="page-100-1"></span>**Table A.24: SwcToImplMapping**

*Note* The system mapping aggregates all mapping aspects (mapping of SW components to ECUs, mapping of

5

101 of 109 Document ID 128: AUTOSAR\_CP\_SWS\_MemoryMapping

being mapped to the specified Implementation. The targeted SwComponentPrototype needs be of the Atomic SwComponentType being implemented by the referenced

**InstanceRef implemented by:** ComponentInSystem

component instance. This allows to achieve more precise estimates for the resource consumption that results from mapping the instance of an atomic SW component onto

Implementation to be used by the specified SW

can be multiply instantiated on one ECU. In this case the attribute will result in an appropriate component API on programming language level (with or without instance

4

**Tags:**

Boolean 0..1 attr Indicate whether the corresponding software-component

handle).

VariationPointProxy \* aggr Proxy of a variation points in the C/C++ implementation.

<span id="page-100-0"></span>**Table A.23: SwcInternalBehavior**

**Stereotypes:** atpSplitable

*Class* **SwcInternalBehavior**

*Class* **SwcToImplMapping**

component SwComponent

*Class* **SystemMapping**

*Aggregated by* System.mapping

*Package* M2::AUTOSARTemplates::SystemTemplate

data elements to signals, and mapping constraints).

*Base ARObject*, *[Identifiable](#page-83-0)*, *MultilanguageReferrable*, *[Referrable](#page-90-2)*

*Attribute Type Mult. Kind Note*

*Aggregated by* [SystemMapping.](#page-100-1)[swImplMapping](#page-103-0)

Prototype

*Package* M2::AUTOSARTemplates::SystemTemplate::SWmapping

*Base ARObject*, *[Identifiable](#page-83-0)*, *MultilanguageReferrable*, *[Referrable](#page-90-2)*

*Attribute Type Mult. Kind Note*

*Note* Map instances of an AtomicSwComponentType to a specific Implementation.

ParameterData Prototype

shared Parameter

supports Multiple Instantiation

variationPoint Proxy

component Implementation

4

**Tags:**

**Tags:**

CryptoServiceMapping \* aggr This aggregation represents the collection of crypto

Mapping.

**Tags:**

**Tags:**

**Tags:**

ECUMapping \* aggr Mapping of hardware related topology elements onto their

**Tags:**

Node.

5

102 of 109 Document ID 128: AUTOSAR\_CP\_SWS\_MemoryMapping

Point.shortLabel

atp.Status=candidate

dataMapping DataMapping \* aggr The data mappings defined.

\* aggr Mapping of ApplicationPartitions to EcuPartitions **Stereotypes:** atpSplitable; atpVariation

> Mapping.variationPoint.shortLabel vh.latestBindingTime=postBuild

\* aggr Mapping of an OsTaskProxy that was created in the

\* aggr Mappings between Mode Management PortGroups and

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

ServiceMapping.variationPoint.shortLabel

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

TopicMapping.variationPoint.shortLabel

**Stereotypes:** atpSplitable; atpVariation

\* aggr Mapping of a J1939ControllerApplication to a J1939Nm

atp.Splitkey=dataMapping, dataMapping.variation

atp.Splitkey=ddsISignalToTopicMapping, ddsISignalTo

counterpart definitions in the ECU Resource Template. atpVariation: The ECU Resource type might be variable.

atp.Splitkey=ecuResourceMapping.shortName, ecu ResourceMapping.variationPoint.shortLabel vh.latestBindingTime=systemDesignTime

vh.latestBindingTime=postBuild

vh.latestBindingTime=postBuild

vh.latestBindingTime=postBuild

\* aggr Collection of DdsISignalToDdsTopicMappings.

created in the context of an Ecu.

communication channels.

atp.Splitkey=applicationPartitionToEcuPartition Mapping.shortName, applicationPartitionToEcuPartition

context of a SwComponent to an OsTaskProxy that was

atp.Splitkey=comManagementMapping.shortName, com ManagementMapping.variationPoint.shortLabel vh.latestBindingTime=systemDesignTime

service mappings in the context of the enclosing System

atp.Splitkey=cryptoServiceMapping.shortName, crypto

*Class* **SystemMapping**

ApplicationPartitionTo EcuPartitionMapping

AppOsTaskProxyToEcu TaskProxyMapping

ComManagement Mapping

DdsCpISignalToDds TopicMapping

J1939Controller ApplicationToJ1939Nm NodeMapping

application PartitionToEcu Partition Mapping

appOsTask ProxyToEcu TaskProxy Mapping

cryptoService Mapping

ddsISignalTo TopicMapping

ecuResource Mapping

j1939Controller ApplicationTo J1939NmNode Mapping

com Management Mapping

4

pncMapping PncMapping \* aggr Mappings between Virtual Function Clusters and Partial

MappingConstraint \* aggr Constraints that limit the mapping freedom for the

**Tags:**

**Tags:**

**Tags:**

EcuResourceEstimation \* aggr Resource estimations for this set of mappings, zero or

**Tags:**

**Tags:**

context.

SignalPathConstraint \* aggr Constraints that limit the mapping freedom for the

**Tags:**

5

103 of 109 Document ID 128: AUTOSAR\_CP\_SWS\_MemoryMapping

Network Clusters.

Point.shortLabel

Point.shortLabel

one per ECU instance.

mapping of SW components to ECUs. **Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=mappingConstraint, mapping Constraint.variationPoint.shortLabel vh.latestBindingTime=systemDesignTime

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=systemDesignTime

\* aggr maps a communication resource to CP Software Clusters **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=postBuild

atpVariation: Used ECUs are variable. **Stereotypes:** atpSplitable; atpVariation

\* aggr Maps a Software Cluster resource to an Application Partition to restrict the usage.

> Mapping.variationPoint.shortLabel vh.latestBindingTime=systemDesignTime

\* aggr Constraint that enforces a mapping of RteEvent to a particular OsTask in the System context.

> mapping of data elements to signals. **Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=signalPathConstraint, signalPath Constraint.variationPoint.shortLabel vh.latestBindingTime=systemDesignTime

**Stereotypes:** atpSplitable; atpVariation

\* aggr Separation constraint that limits the mapping freedom for

the mapping of RteEvents to OsTasks in the System

atp.Splitkey=resourceToApplicationPartition Mapping.shortName, resourceToApplicationPartition

atp.Splitkey=resourceEstimation, resource Estimation.variationPoint.shortLabel vh.latestBindingTime=systemDesignTime

atp.Splitkey=pncMapping, pncMapping.variation

atp.Splitkey=portElementToComResourceMapping.short Name, portElementToComResourceMapping.variation

*Class* **SystemMapping**

PortElementTo Communication ResourceMapping

CpSoftwareCluster ResourceToApplication PartitionMapping

RteEventInSystem Separation

RteEventInSystemToOs TaskProxyMapping

mapping Constraint

portElementTo ComResource Mapping

resource Estimation

resourceTo Application Partition Mapping

rteEvent Separation

rteEventToOs TaskProxy Mapping

signalPath Constraint

\* aggr The mapping of ApplicationPartitions to a CpSoftware

**Stereotypes:** atpSplitable; atpVariation

\* aggr maps a service resource to CP Software Clusters **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

**Stereotypes:** atpSplitable; atpVariation

Mapping.variationPoint.shortLabel vh.latestBindingTime=systemDesignTime

\* aggr Allows to map a given SwComponentPrototype to a

vh.latestBindingTime=postBuild

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

**Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=preCompileTime

\* aggr Mapping of a communication resource to a SystemSignal

**Stereotypes:** atpSplitable; atpVariation

atp.Splitkey=systemSignalGroupToComResource Mapping.shortName, systemSignalGroupToCom ResourceMapping.variationPoint.shortLabel vh.latestBindingTime=systemDesignTime

Mapping.variationPoint.shortLabel vh.latestBindingTime=preCompileTime

atp.Splitkey=softwareClusterToApplicationPartition Mapping.shortName, softwareClusterToApplication PartitionMapping.variationPoint.shortLabel vh.latestBindingTime=systemDesignTime

atp.Splitkey=softwareClusterToResourceMapping.short Name, softwareClusterToResourceMapping.variation

atp.Splitkey=swClusterMapping.shortName, swCluster

formally defined partition at a point in time when the corresponding EcuInstance is not yet known or defined.

atp.Splitkey=swcToApplicationPartitionMapping.short Name, swcToApplicationPartitionMapping.variation

atpVariation: Derived, because SwcToEcuMapping is

atp.Splitkey=swImplMapping.shortName, swImpl

atpVariation: SWC shall be mapped to other ECUs.

atp.Splitkey=swMapping.shortName, swMapping.variation

4

Cluster.

**Tags:**

**Tags:**

**Tags:**

**Tags:**

<span id="page-103-0"></span>swImplMapping [SwcToImplMapping](#page-100-0) \* aggr The mappings of AtomicSoftwareComponent Instances to

swMapping SwcToEcuMapping \* aggr The mappings of SW components to ECUs.

Point.shortLabel

Implementations.

variable.

**Tags:**

**Tags:**

Group.

**Tags:**

5

104 of 109 Document ID 128: AUTOSAR\_CP\_SWS\_MemoryMapping

Point.shortLabel

Point.shortLabel

\* aggr The mappings of SW cluster to ECUs.

*Class* **SystemMapping**

CpSoftwareClusterTo ApplicationPartition

CpSoftwareClusterTo ResourceMapping

CpSoftwareClusterTo EcuInstanceMapping

SwcToApplication PartitionMapping

SystemSignalGroupTo Communication ResourceMapping

Mapping

softwareCluster ToApplication Partition Mapping

softwareCluster ToResource Mapping

swCluster Mapping

swcTo Application Partition Mapping

systemSignal GroupToCom Resource Mapping

\* aggr Mapping of a communication resource to a SystemSignal. **Stereotypes:** atpSplitable; atpVariation

vh.latestBindingTime=systemDesignTime

atp.Splitkey=systemSignalToComResourceMapping.short Name, systemSignalToComResourceMapping.variation

4

<span id="page-104-1"></span>**Table A.25: SystemMapping**

*Note* A VariableDataPrototype represents a formalized generic piece of information that is typically mutable by

*Base ARObject*, *AtpFeature*, *AtpPrototype*, *AutosarDataPrototype*, *DataPrototype*, *[Identifiable](#page-83-0)*, *Multilanguage*

*Aggregated by* ApplicationInterface.indication, *AtpClassifier*.atpFeature, BswInternalBehavior.arTypedPerInstance

initValue ValueSpecification 0..1 aggr Specifies initial value(s) of the VariableDataPrototype **Table A.26: VariableDataPrototype**

The chapter shall show an example of MemMap usage in source code for an ADC

105 of 109 Document ID 128: AUTOSAR\_CP\_SWS\_MemoryMapping

gives the otherwise generic VariableDataPrototype a dedicated semantics.

*Package* M2::AUTOSARTemplates::SWComponentTemplate::Datatype::DataPrototypes

**Tags:**

Point.shortLabel

the application software layer. VariableDataPrototype is used in various contexts and the specific context

Memory, [BswModuleDescription](#page-77-0)[.providedData,](#page-79-0) [BswModuleDescription](#page-77-0)[.requiredData,](#page-80-2) BulkNvData Descriptor.bulkNvBlock, *InternalBehavior*.staticMemory, NvBlockDescriptor.ramBlock, NvDataInterface. nvData, SenderReceiverInterface.dataElement, ServiceInterface.event, [SwcInternalBehavior](#page-96-1)[.arTypedPer](#page-97-0) [InstanceMemory,](#page-97-0) [SwcInternalBehavior.](#page-96-1)[explicitInterRunnableVariable,](#page-97-1) [SwcInternalBehavior.](#page-96-1)[implicitInter](#page-98-0)

*Class* **SystemMapping**

*Class* **VariableDataPrototype**

*Referrable*, *[Referrable](#page-90-2)*

[RunnableVariable](#page-98-0)

*Attribute Type Mult. Kind Note*

<span id="page-104-0"></span>**A.2 Source Code Example for ADC**

<sup>2</sup> #include <Adc\_MemMap.h>

<sup>7</sup> #include <Adc\_MemMap.h>

<sup>10</sup> #include <Adc\_MemMap.h>

<sup>15</sup> #include <Adc\_MemMap.h>

<sup>18</sup> #include <Adc\_MemMap.h>

<sup>4</sup> uint32 Adc\_ResultBuffer[128];

<sup>1</sup> #define ADC\_START\_SEC\_VAR\_INIT\_ASIL\_B\_32

<sup>6</sup> #define ADC\_STOP\_SEC\_VAR\_INIT\_ASIL\_B\_32

<sup>9</sup> #define ADC\_CFG\_START\_SEC\_CONST\_ASIL\_B\_32

<sup>14</sup> #define ADC\_CFG\_STOP\_SEC\_CONST\_ASIL\_B\_32

<sup>17</sup> #define ADC\_START\_SEC\_CODE\_SLOW\_ASIL\_B

<sup>12</sup> const Adc\_ConfigType AdcCfg[2] = INIT\_VALUES;

SystemSignalTo Communication ResourceMapping

systemSignalTo ComResource Mapping

implementation:

3

5

8

11

13

16

19

void Adc\_Init(const Adc\_ConfigType\* ConfigPtr) { ; }

void Adc\_StartGroupConversion (Adc\_GroupType Group) { ; }

<span id="page-105-0"></span>**A.3 Memory Mapping Header File Example for ADC**

/\* Initialization of overall error handling \*/

#if defined ADC\_START\_SEC\_VAR\_INIT\_ASIL\_B\_32

 #include "MemMap\_RestoreUnhandledDefaults.h" #pragma section fardata "ram.partition\_asil\_b.32" #pragma section farbss "ram.partition\_asil\_b.32"

#elif defined ADC\_STOP\_SEC\_VAR\_INIT\_ASIL\_B\_32

#undef ADC\_STOP\_SEC\_VAR\_INIT\_ASIL\_B\_32

#define MEMMAP\_SEQUENCE\_OPEN\_ADC\_SEC\_VAR\_INIT\_ASIL\_B\_32

#ifdef MEMMAP\_SEQUENCE\_OPEN\_ADC\_SEC\_VAR\_INIT\_ASIL\_B\_32

 #error "Adc\_MemMap.h: ADC\_SEC\_VAR\_INIT\_ASIL\_B\_32: Please STOP the sequence before, START must not be followed by START!"

106 of 109 Document ID 128: AUTOSAR\_CP\_SWS\_MemoryMapping

#undef ADC\_START\_SEC\_VAR\_INIT\_ASIL\_B\_32

The Memory Allocation Header file Adc\_MemMap.h related to the usage in chapter A.2 is shown below. The included file MemMap\_RestoreUnhandledDefaults.h is assumed to be vendor specific and used to set the unhandled default sections for robustness handling. The detailed content has to be defined according to the used compiler/linker.

#define ADC\_STOP\_SEC\_CODE\_SLOW\_ASIL\_B

#define ADC\_START\_SEC\_CODE\_SLOW\_ASIL\_B

#define ADC\_STOP\_SEC\_CODE\_SLOW\_ASIL\_B

#define ADC\_START\_SEC\_CODE\_FAST\_ASIL\_B

#define ADC\_STOP\_SEC\_CODE\_FAST\_ASIL\_B

#include <Adc\_MemMap.h>

#include <Adc\_MemMap.h>

#include <Adc\_MemMap.h>

#include <Adc\_MemMap.h>

#include <Adc\_MemMap.h>

#define MEMMAP\_ERROR

#undef MEMMAP\_ERROR

/\* pragma start \*/

 #pragma clear /\* pragma end \*/

#undef MEMMAP\_ERROR

#ifdef MEMMAP\_SEQUENCE\_OPEN

#else

#endif

/\* Keyword evaluation \*/

#ifndef MEMMAP\_SEQUENCE\_OPEN

#define MEMMAP\_SEQUENCE\_OPEN

void Adc\_DeInit(void) { ; }

/\* pragma start \*/

#undef MEMMAP\_SEQUENCE\_OPEN

followed by STOP!"

#if defined ADC\_START\_SEC\_CODE\_FAST\_ASIL\_B

 #include "MemMap\_RestoreUnhandledDefaults.h" #pragma section text "rom.fast.partition\_asil\_b"

#elif defined ADC\_STOP\_SEC\_CODE\_FAST\_ASIL\_B

#if defined ADC\_START\_SEC\_CODE\_SLOW\_ASIL\_B

#undef ADC\_START\_SEC\_CODE\_SLOW\_ASIL\_B

#ifndef MEMMAP\_SEQUENCE\_OPEN

#undef ADC\_STOP\_SEC\_CODE\_FAST\_ASIL\_B

#define MEMMAP\_SEQUENCE\_OPEN\_ADC\_SEC\_CODE\_FAST\_ASIL\_B

#ifdef MEMMAP\_SEQUENCE\_OPEN\_ADC\_SEC\_CODE\_FAST\_ASIL\_B

#undef MEMMAP\_SEQUENCE\_OPEN\_ADC\_SEC\_CODE\_FAST\_ASIL\_B

#error "Adc\_MemMap.h: ADC\_SEC\_CODE\_FAST\_ASIL\_B: START section is

#error "Adc\_MemMap.h: ADC\_SEC\_CODE\_FAST\_ASIL\_B: No START statement

107 of 109 Document ID 128: AUTOSAR\_CP\_SWS\_MemoryMapping

given before STOP statement! STOP must not be followed by STOP!

followed by wrong STOP section statement!"

#include "MemMap\_RestoreUnhandledDefaults.h"

 #error "Adc\_MemMap.h: ADC\_SEC\_CODE\_FAST\_ASIL\_B: Please STOP the sequence before, START must not be followed by START!"

#undef ADC\_START\_SEC\_CODE\_FAST\_ASIL\_B

#ifndef MEMMAP\_SEQUENCE\_OPEN

#define MEMMAP\_SEQUENCE\_OPEN

/\* pragma end \*/

#undef MEMMAP\_ERROR

/\* pragma start \*/

/\* pragma end \*/

#undef MEMMAP\_ERROR

/\* pragma start \*/

/\* pragma end \*/

"

#undef MEMMAP\_ERROR

/\* pragma start \*/

#ifdef MEMMAP\_SEQUENCE\_OPEN

#undef MEMMAP\_SEQUENCE\_OPEN

#else

 #endif #else

 #endif #endif

#else

#endif

#else

 #endif #else

 #endif #endif

#include "MemMap\_RestoreUnhandledDefaults.h"

#undef MEMMAP\_SEQUENCE\_OPEN\_ADC\_SEC\_VAR\_INIT\_ASIL\_B\_32

 #error "Adc\_MemMap.h: ADC\_SEC\_VAR\_INIT\_ASIL\_B\_32: START section is followed by wrong STOP section statement!"

statement given before STOP statement! STOP must not be

#error "Adc\_MemMap.h: ADC\_SEC\_VAR\_INIT\_ASIL\_B\_32: No START

 #include "MemMap\_RestoreUnhandledDefaults.h" #pragma section text "rom.slow.partition\_asil\_b"

#elif defined ADC\_STOP\_SEC\_CODE\_SLOW\_ASIL\_B

#undef ADC\_STOP\_SEC\_CODE\_SLOW\_ASIL\_B

followed by STOP!"

#if defined ADC\_CFG\_START\_SEC\_CONST\_ASIL\_B\_32

 #include "MemMap\_RestoreUnhandledDefaults.h" #pragma section rodata "rom.partition\_asil\_b.32"

#elif defined ADC\_CFG\_STOP\_SEC\_CONST\_ASIL\_B\_32

#include "MemMap\_RestoreUnhandledDefaults.h"

#undef ADC\_CFG\_STOP\_SEC\_CONST\_ASIL\_B\_32

#undef ADC\_CFG\_START\_SEC\_CONST\_ASIL\_B\_32

#define MEMMAP\_SEQUENCE\_OPEN\_ADC\_SEC\_CODE\_SLOW\_ASIL\_B

#ifdef MEMMAP\_SEQUENCE\_OPEN\_ADC\_SEC\_CODE\_SLOW\_ASIL\_B

#undef MEMMAP\_SEQUENCE\_OPEN\_ADC\_SEC\_CODE\_SLOW\_ASIL\_B

#error "Adc\_MemMap.h: ADC\_SEC\_CODE\_SLOW\_ASIL\_B: START section is

statement given before STOP statement! STOP must not be

followed by wrong STOP section statement!"

#error "Adc\_MemMap.h: ADC\_SEC\_CODE\_SLOW\_ASIL\_B: No START

#define MEMMAP\_SEQUENCE\_OPEN\_ADC\_CFG\_SEC\_CONST\_ASIL\_B\_32

#ifdef MEMMAP\_SEQUENCE\_OPEN\_ADC\_CFG\_SEC\_CONST\_ASIL\_B\_32

#undef MEMMAP\_SEQUENCE\_OPEN\_ADC\_CFG\_SEC\_CONST\_ASIL\_B\_32

108 of 109 Document ID 128: AUTOSAR\_CP\_SWS\_MemoryMapping

 #error "Adc\_MemMap.h: ADC\_CFG\_SEC\_CONST\_ASIL\_B\_32: Please STOP the sequence before, START must not be followed by START!"

#include "MemMap\_RestoreUnhandledDefaults.h"

 #error "Adc\_MemMap.h: ADC\_SEC\_CODE\_SLOW\_ASIL\_B: Please STOP the sequence before, START must not be followed by START!"

/\* pragma end \*/

#undef MEMMAP\_ERROR

/\* pragma start \*/

/\* pragma end \*/

#undef MEMMAP\_ERROR

/\* pragma start \*/

/\* pragma end \*/

#undef MEMMAP\_ERROR

/\* pragma start \*/

/\* pragma end \*/

#ifdef MEMMAP\_SEQUENCE\_OPEN

#undef MEMMAP\_SEQUENCE\_OPEN

#ifndef MEMMAP\_SEQUENCE\_OPEN

#define MEMMAP\_SEQUENCE\_OPEN

#ifdef MEMMAP\_SEQUENCE\_OPEN

#undef MEMMAP\_SEQUENCE\_OPEN

#else

#endif

#else

 #endif #else

 #endif #endif

#else

#endif

#else

#define MEMMAP\_SEQUENCE\_OPEN

<sup>125</sup> #error "Adc\_MemMap.h: ADC\_CFG\_SEC\_CONST\_ASIL\_B\_32: START section is followed by wrong STOP section statement!"

statement given before STOP statement! STOP must not be

<sup>135</sup> #error "Adc\_MemMap.h: Undefined or missing START / STOP statement,

[\[SWS\\_MemMap\\_00043\]](#page-39-2) [\[SWS\\_MemMap\\_00044\]](#page-39-3) [\[SWS\\_MemMap\\_00045\]](#page-40-4) [\[SWS\\_-](#page-41-0)

[\[SWS\\_MemMap\\_00006\]](#page-39-0) [\[SWS\\_MemMap\\_00007\]](#page-40-1) [\[SWS\\_MemMap\\_00015\]](#page-38-0) [\[SWS\\_-](#page-39-1) [MemMap\\_00016\]](#page-39-1) [\[SWS\\_MemMap\\_00038\]](#page-18-1) [\[SWS\\_MemMap\\_00060\]](#page-26-1) [\[SWS\\_-](#page-27-0) [MemMap\\_00061\]](#page-27-0) [\[SWS\\_MemMap\\_00062\]](#page-27-1) [\[SWS\\_MemMap\\_00063\]](#page-28-0) [\[SWS\\_-](#page-29-1) [MemMap\\_00064\]](#page-29-1) [\[SWS\\_MemMap\\_00070\]](#page-30-0) [\[SWS\\_MemMap\\_00071\]](#page-30-1) [\[SWS\\_-](#page-31-0) [MemMap\\_00072\]](#page-31-0) [\[SWS\\_MemMap\\_00073\]](#page-31-1) [\[SWS\\_MemMap\\_00080\]](#page-32-1) [\[SWS\\_-](#page-33-0)

109 of 109 Document ID 128: AUTOSAR\_CP\_SWS\_MemoryMapping

[MemMap\\_00081\]](#page-33-0) [\[SWS\\_MemMap\\_00082\]](#page-33-1) [\[SWS\\_MemMap\\_00083\]](#page-34-0)

please check your source code or re-generate the MemMap Header

<sup>128</sup> #error "Adc\_MemMap.h: ADC\_CFG\_SEC\_CONST\_ASIL\_B\_32: No START

followed by STOP!"

<span id="page-108-1"></span>**A.4.1 Added Specification Items in R24-11**

<span id="page-108-2"></span>**A.4.2 Changed Specification Items in R24-11**

<span id="page-108-3"></span>**A.4.3 Deleted Specification Items in R24-11**

[MemMap\\_00046\]](#page-41-0) [\[SWS\\_MemMap\\_00047\]](#page-40-0)

<sup>126</sup> #endif <sup>127</sup> #else

<sup>129</sup> #endif <sup>130</sup> #endif

<sup>136</sup> #endif

<sup>132</sup> /\* Error evaluation \*/ <sup>133</sup> #ifdef MEMMAP\_ERROR <sup>134</sup> #undef MEMMAP\_ERROR

file!"

<span id="page-108-0"></span>**A.4 Specification Items**

131

none