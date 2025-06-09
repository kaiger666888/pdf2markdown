Include guard for header files

minor corrections / clarifications /

Changed Document Status from

minor corrections / clarifications /

minor corrections / clarifications /

Final to published

Meta Data handling

Standard

obsolete

Changed to MISRA C 2012

 Debugging support was removed minor corrections / clarifications /

Debugging support marked as

minor corrections / clarifications /

editorial changes; For details please refer to the ChangeDocumentation

editorial changes; For details please refer to the ChangeDocumentation

editorial changes; For details please refer to the ChangeDocumentation

editorial changes; For details please refer to the ChangeDocumentation

editorial changes; For details please refer to the ChangeDocumentation

**Document Title** General Specification of Basic

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

2019-11-28 R19-11 AUTOSAR

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Change Description**

Management

Release

Release Management

Release Management

Release Management

Release Management

**Document Identification No** 578

Software Modules

1 of 86 Document ID 578: AUTOSAR\_SWS\_BSWGeneral - AUTOSAR confidential -

Update in error handling

Update in initialization function

SupportForPBLAndPBSECUConfig

editorial changes; For details please

REVISION/PATCH\_VERSION from

BswModuleClientServerEntrys from

Formating and spelling corrections

the module header files to

Modified the Published Information

Added the NULL pointer checking

mechanism description Removed the "Fixed cyclic", "Variable cyclic" and "On pre condition" from the Scheduled

Functions description

Editorial changes

Initial release

minor corrections / clarifications /

 Update of include file structure and required header files requirement

refer to the BWCStatement

Update of inter-module version

classification

requirements Updated due to

uration concept

specification

check – removed

the required check

 Moved declarations of MainFunctions and

RTE/BswScheduler

definitions

**Document Change History**

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Administration

2014-10-31 4.2.1 AUTOSAR

2014-03-31 4.1.3 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2 of 86 Document ID 578: AUTOSAR\_SWS\_BSWGeneral - AUTOSAR confidential -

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

3 of 86 Document ID 578: AUTOSAR\_SWS\_BSWGeneral - AUTOSAR confidential -

<span id="page-5-0"></span>**1 Introduction and functional overview**

**1.1 Traceability**

[Software Modules](#page-8-2) [\[3\].](#page-8-2)

traceability" for further information.

<span id="page-5-2"></span>**1.2 Document conventions**

monospace font, e.g. const.

instance: SRS\_BSW\_00009.

General, between braces.

specification.

<span id="page-5-1"></span>common specification, which is valid for various BSW modules.

This document is the general basic software specification on AUTOSAR Basic Software modules. It complements the specification of BSW modules with as a

The *Specification items* from this document describe the work products from the *BSW Module* implementation or their parts with regard to the *Basic Software* 

For every *BSW Module*, the traceability between *Specification items* and *Basic* 

Software Specification. See also chapter [6](#page-24-0) - [Requirements traceability.](#page-24-0)

mentioned, the *Specification item* is applicable for all *BSW Modules*.

*Specification items* of this document and of the corresponding *BSW Module*

*Requirements*, which are described in [AUTOSAR General Requirements on Basic](#page-8-2) 

*Software Requirements* is in scope of this document and the according *BSW Module*

The *BSW Module* implementation must guarantee traceability to the corresponding

Some *Specification items* are not applicable to every *BSW Module*. In such a case, its description explicitly mentions the condition for its applicability. If no condition is

Please refer to AUTOSAR Standardization Template [\[13\],](#page-8-3) chapter "Support for

Code examples, symbols and other technical terms in general are typeset in

typeset in italic font, e.g. *Module implementation prefix*.

Terms and expressions defined in AUTOSAR Glossary [\[7\],](#page-8-4) within this specification (see chapter [2](#page-7-0) - [Acronyms and abbreviations\)](#page-7-0) or in related documentation are

The *Basic Software Requirements* are described in document SRS BSW General [\[3\].](#page-8-2) These are referenced using SRS\_BSW\_<n> where <n> is its requirement id. For

Every *Specification item* starts with [**SWS\_BSW\_**<**nr**>**]**, where <nr> is its unique

half brackets and is followed by the list of related requirements from SRS BSW

identifier number of the *Specification item*. This number is followed by the

6 of 86 Document ID 578: AUTOSAR\_SWS\_BSWGeneral - AUTOSAR confidential -

*Specification item* title. The scope of the *Specification item* description is marked with

Example:

**[SWS\_BSW\_<nr>]** Specification item title

⌈ Specification item description. ⌋*(*SRS\_BSW\_<*nr1>,* SRS\_BSW\_<nr2>*)*

References to *Specification items* from other AUTOSAR documents use the conventions from the according document, for instance [SWS\_CANIF\_00001].

7 of 86 Document ID 578: AUTOSAR\_SWS\_BSWGeneral - AUTOSAR confidential -

<span id="page-7-0"></span>**2 Acronyms and abbreviations**

*Description:*

chapter [3.1\)](#page-8-1):

WCET Worst case execution time.

BSWMD Basic Software Module Description SWCD Software Component Description

column "AUTOSAR SW layer".

*letter either upper or lower case (…).*"

completely written in upper case.

<Mip> *Module implementation prefix*, see [SWS\\_BSW\\_00102.](#page-11-4)

MCAL The MCAL, Microcontroller Abstraction Layer, is defined in [AUTOSAR Layered Software Architecture](#page-8-6) [\[2\]](#page-8-6)

*Module abbreviation*, see [SWS\\_BSW\\_00101.](#page-11-3)

Example: GetVersionInfo

<Ma> *Module abbreviation*, see [SWS\\_BSW\\_00101.](#page-11-3)

BSW driver For a list of BSW drivers see the [List of Basic Software Modules](#page-8-5) [\[1\],](#page-8-5)

<Ie> Implementation specific file name extension, see [SWS\\_BSW\\_00103.](#page-12-1)

<MA> *Capitalized module abbreviation*. The *Capitalized module abbreviation*

<MIP> *Capitalized module implementation prefix.* The *Capitalized module* 

*Module implementation prefix*, see [SWS\\_BSW\\_00102.](#page-11-4)

notation. Definition of CamelCase according to Wikipedia (see

"camelCase (…) *is the practice of writing compound words or phrases in which the elements are joined without spaces, with each element's initial letter capitalized within the compound and the first* 

<MA> is the *Module abbreviation* <Ma> (see bsw\_constr\_001)

*implementation prefix* <MIP> is the *Module implementation prefix* 

<Mip> ([SWS\\_BSW\\_00102](#page-11-4)) completely written in upper case.

Camel case This document does not aim to specify rules for the camel case

*Abbreviation / Acronym:*

Module

Module abbreviation

prefix

implementation

8 of 86 Document ID 578: AUTOSAR\_SWS\_BSWGeneral - AUTOSAR confidential -

<span id="page-8-0"></span>**3 Related documentation**

<span id="page-8-5"></span>[1] List of Basic Software Modules AUTOSAR\_TR\_BSWModuleList.pdf

AUTOSAR\_SRS\_BSWGeneral.pdf

<span id="page-8-10"></span>[5] AUTOSAR Specification of RTE

AUTOSAR\_SWS\_MemoryMapping.pdf

AUTOSAR\_SWS\_RTE.pdf

<span id="page-8-4"></span>[7] AUTOSAR Glossary AUTOSAR\_TR\_Glossary.pdf

AUTOSAR\_SWS\_OS.pdf

<span id="page-8-6"></span>[2] AUTOSAR Layered Software Architecture

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

AUTOSAR\_TPS\_BSWModuleDescriptionTemplate.pdf

<span id="page-8-9"></span>[6] AUTOSAR Specification of Memory Mapping

<span id="page-8-14"></span>[8] AUTOSAR Specification of Operating System

AUTOSAR\_TPS\_SoftwareComponentTemplate.pdf

<span id="page-8-13"></span>[12] AUTOSAR Specification of Standard Types

<span id="page-8-11"></span>[14] AUTOSAR Specification of ECU Configuration

AUTOSAR\_SWS\_DiagnosticEventManager.pdf

<span id="page-8-3"></span>[13] AUTOSAR Standardization Template AUTOSAR\_TPS\_StandardizationTemplate.pdf

<span id="page-8-8"></span>[11] AUTOSAR Methodology AUTOSAR\_TR\_Methodology.pdf

AUTOSAR\_SWS\_PlatformTypes.pdf

AUTOSAR\_TPS\_ECUConfiguration.pdf

<span id="page-8-12"></span>[9] AUTOSAR Specification of Software Component Template

[10] AUTOSAR Specification of Diagnostic Event Manager

<span id="page-8-2"></span>[3] AUTOSAR General Requirements on Basic Software Modules

<span id="page-8-7"></span>[4] AUTOSAR Specification of BSW Module Description Template

<span id="page-8-1"></span>**3.1 Input documents** 

9 of 86 Document ID 578: AUTOSAR\_SWS\_BSWGeneral - AUTOSAR confidential -

<span id="page-9-2"></span>[15] AUTOSAR Specification of Default Error Tracer

[16] CamelCase – Wikipedia, the free encyclopedia

[18] IEC 7498-1 The Basic Model, IEC Norm, 1994

AUTOSAR\_SWS\_ DefaultErrorTracer.pdf

<span id="page-9-0"></span><http://en.wikipedia.org/wiki/CamelCase>

**3.2 Related standards and norms**

<span id="page-9-1"></span>[17] MISRA C 2012 Standard

Homepage:<http://www.misra.org.uk/>

10 of 86 Document ID 578: AUTOSAR\_SWS\_BSWGeneral - AUTOSAR confidential -

<span id="page-10-0"></span>**4 Constraints and assumptions**

**4.2 Applicability to car domains**

Software modules are used.

This specification is common to all AUTOSAR *BSW Modules* [\[1\]](#page-8-5) and contains only general *Specification items* on *BSW Modules*. Some of these specification items may not be relevant to particular *BSW Modules*, whenever the conditions specified are not

This document can be used for all domain applications when AUTOSAR Basic

<span id="page-10-1"></span>**4.1 Limitations**

<span id="page-10-2"></span>fulfilled.

11 of 86 Document ID 578: AUTOSAR\_SWS\_BSWGeneral - AUTOSAR confidential -

<span id="page-11-0"></span>**5 Dependencies to other modules**

<span id="page-11-1"></span>(SWS CAN Interface).

**5.1 File structure**

<span id="page-11-2"></span>[SWS\\_BSW\\_00103.](#page-12-1)

written in upper case.

**5.1.1 Module implementation prefix**

within the column "Module Abbreviation".

<span id="page-11-3"></span>**[SWS\_BSW\_00101]** *Module abbreviation*

the *List of Basic Software Modules* [\[1\].](#page-8-5)⌋*(SRS\_BSW\_00300)*

*Capitalized module abbreviations* are ECUM, CANIF, OS, COM.

the apiServicePrefix.⌋*(SRS\_BSW\_00300, SRS\_BSW\_00347)*

<span id="page-11-4"></span>**[SWS\_BSW\_00102]** *Module implementation prefix*

<Ma>[\_<vi>\_<ai>]

This specification is common to all AUTOSAR *BSW Modules* [\[1\]](#page-8-5) and contains only

Example: The CAN Interface module is specified by this specification (*General* 

This specification does not completely define the *BSW Module* file structure.

Nevertheless, names of implementation files not specified here must anyway follow

The *BSW Module implementation prefix* is used to form various identifiers used in work products of the *BSW Module* implementation, e.g. API names, parameter names, symbols and file names. This prefix is mainly formed by the *Module abbreviation* and, when necessary, additional vendor specific information.

The list of *Module abbreviations* is available in the *List of Basic Software Modules* [\[1\]](#page-8-5)

⌈The *Module abbreviation* <Ma> of a *BSW Module* shall be the same as defined in

The *Capitalized module abbreviation* <MA> is the *Module abbreviation* completely

⌈The *Module implementation prefix* <Mip> shall be formed in the following way:

Where <Ma> is the *Module abbreviation* of the *BSW Module* [\(SWS\\_BSW\\_00101\)](#page-11-3), <vi> is its vendorId and <ai> is its vendorApiInfix. The sub part in square brackets [\_<vi>\_<ai>] is omitted if no vendorApiInfix is defined for the *BSW Module*. For Complex Drivers and transformers, the <Mip> is directly derived from

Examples of BSW *Module abbreviations*: EcuM, CanIf, OS, Com. The corresponding

*Specification for BSW Modules*) and by the document *Specification on CAN Interface*

general *Specification items*, which complement every single *BSW Module*

specification. It shall not be used as a standalone specification.

12 of 86 Document ID 578: AUTOSAR\_SWS\_BSWGeneral - AUTOSAR confidential -

The elements vendorId and vendorApiInfix are defined in *BSW Module Description Template* [\[4\].](#page-8-7) Their usage may be obligatory in some situations, like in case of multiple instantiation of BSW Driver modules. These constraints are not in

The element apiServicePrefix is defined in *BSW Module Description Template*

The *Capitalized module implementation prefix* <MIP> is the *Module implementation* 

In some situations, the *Module implementation prefix* is written in the same way as the *Module abbreviation*. Nevertheless, their meanings are different: The usage of *Module implementation prefix* is requested whenever a differentiation within the same module type could be necessary, e.g. to differentiate symbols from different module

FrIf**:** Prefix for FlexRay Interface module implementation, where no

 Eep\_21\_LDExt: Prefix for EEPROM driver implementation, where vendorApiInfix and vendorId are identified by "LDExt" and "21"

This specification defines the following file types. Some of these types are mandatory

*BSW Module description* mandatory Not defined. See [\[4\].](#page-8-7)

for all *BSW Modules*, other depend on the according *BSW Module* specification:

**File type, for all** *BSW Modules* **Classification Example:** *Com*

*Module documentation* mandatory Not defined.

*Link time configuration source* conditional Com\_Lcfg.c *Post-build time configuration source* conditional Com\_PBcfg.c *Interrupt frame implementation source* conditional Gpt\_Irq.c

*Implementation source* mandatory Com.c *Implementation header* mandatory Com.h

*Module* with its object files and only part of the source code. See also

<span id="page-12-1"></span>**[SWS\_BSW\_00103]** General file naming convention

scope of SWS BSW General.

respectively.

Examples of *Module abbreviations*:

<span id="page-12-0"></span>**5.1.2 Module implementation files**

**Table 1: Module Implementation Files** 

[SWS\\_BSW\\_00117.](#page-31-2)

*prefix* completely written in upper case.

Examples of *Module implementation prefixes*:

vendorId and vendorApiInfix are defined.

 FrIf**:** FlexRay Interface module abbreviation Eep**:** EEPROM driver module abbreviation

[\[4\].](#page-8-7)

instances.

13 of 86 Document ID 578: AUTOSAR\_SWS\_BSWGeneral - AUTOSAR confidential -

Note that according to AUTOSAR Methodology [\[11\]](#page-8-8) it is possible to deliver a *BSW* 

⌈The name of all *BSW Module* implementation files shall be formed in the following

The sup-part in square brackets [<Ie>] is an optional implementation specific file name extension. The wildcards \* are replaced according to the different types of files

*Implementation sources* for Can Interface module with vendor specific file name

⌈File names shall be considered case sensitive regardless of the file system in which

⌈It shall not be allowed to name any two files so that they only differ by the case of

⌈The *BSW Module* shall import only the necessary information (i.e. header files) that

Note that the availability of other modules in the basic software depends on the used configuration. This has to be considered before including header files of these

Example: The BSW module implementation is generated by an AUTOSAR toolchain. The module generator has to check before including header files of other modules if the respective module is available in the system according to the used configuration.

⌈The *BSW Module* shall export only that kind of information in their corresponding

This is necessary to avoid modules importing or exporting functionality that could be misused. Also compile time might possibly be shortened through this restriction.

Example: The *NVRAM Manager* does not need to know all processor registers just because some implementation has included the processor register file in another

Note: After the module configuration, some imported or exported information may

also become unnecessary, as part of the implementation may be disabled.

header files that is explicitly needed by other modules.⌋*(SRS\_BSW\_00302)*

way:

Example:

modules.

<Mip>[\_<Ie>]\*.\*

they are used.⌋*(SRS\_BSW\_00464)*

<span id="page-13-0"></span>their letters.⌋*(SRS\_BSW\_00465)*

specified for the module.⌋*(SRS\_BSW\_00300)*

extensions added: CanIf\_MainFncs.c, CanIf\_Api.c.

**[SWS\_BSW\_00170]** File names are case sensitive

**[SWS\_BSW\_00171]** File names are non-ambiguous

**5.1.3 Imported and exported information**

<span id="page-13-1"></span>**[SWS\_BSW\_00104]** Restrict imported information

**[SWS\_BSW\_00105]** Restrict exported information

header file used by the *NVRAM Manager*.

is required to fulfill its functional requirements.⌋*(SRS\_BSW\_00301)*

14 of 86 Document ID 578: AUTOSAR\_SWS\_BSWGeneral - AUTOSAR confidential -

<span id="page-14-0"></span>**5.1.4 BSW Module Description**

<span id="page-14-1"></span>[Module Description Template](#page-8-7) [\[4\].](#page-8-7)

**5.1.5 Module documentation**

document name;

document status;

Functional overview;

Examples for:

chain

The following content shall be part of it:

Table of contents (navigable);

 Source file list and description; Deviations to specification Deviations to requirements;

The following content may be part of it:

 Microcontroller vendor Microcontroller family

implementation.

**[SWS\_BSW\_00001]** Provide *BSW Module description*

**[SWS\_BSW\_00002]** Provide *BSW Module documentation*

Used resources (interrupts, µC peripherals etc.);

value, relation to other parameters.

o The correct usage of the API; o The configuration of the module.

*DTC additionally requires x bytes ROM and y bytes RAM).*

*Module documentation* shall also contain the following information:

Integration description (OS, interface to other modules etc.);

Memory footprint (RAM, ROM, stack size) together with the module

used for the calculation.⌋*(SRS\_BSW\_00009, SRS\_BSW\_00010)*

*formula between configuration elements and used memory (e.g. each configured*

⌈If the *BSW Module* implementation depends on microcontroller, then the *BSW* 

*If possible the Memory footprint documentation may include a dependency*

⌈The *BSW Module description* (.arxml) shall be provided for the module according

[\[4\].](#page-8-7)⌋*(SRS\_BSW\_00423, SRS\_BSW\_00426, SRS\_BSW\_00427, SRS\_BSW\_00334)*

This specification does not define any file of the package structure for the *BSW Module Description*, as this delivery is specified in [AUTOSAR Specification of BSW](#page-8-7) 

⌈The *BSW Module documentation* shall be provided with the *BSW Module*

Cover sheet with title, version number, date, company, document status,

Change history with version number, date, company, change description,

Configuration description with parameter, description, unit, valid range, default

configuration, platform information, compiler and compiler options, which were

to the [AUTOSAR Specification of BSW Module Description Template](#page-8-7)

15 of 86 Document ID 578: AUTOSAR\_SWS\_BSWGeneral - AUTOSAR confidential -

**[SWS\_BSW\_00003]** Provide information on supported microcontroller and used tool

Microcontroller derivative

⌋*(SRS\_BSW\_00341)*

documentation either.

**5.1.6 Code file structure**

**5.1.6.1 Implementation source**

shall be formed in the following way:

<Mip>[\_<Ie>].c

⌋*(SRS\_BSW\_00346)*

Example:

Module.

Tool chain name and version

implementation shall be accordingly documented:

*function* (or functions).⌋*(SRS\_BSW\_00428)*

Microcontroller stepping (mask revision), if relevant

Tool chain options which were used for development / qualification of module

The scheduling strategy that is built inside the *BSW Modules* shall be compatible with the strategy used in the system. To achieve this, the scheduling strategy of module

⌈The *BSW Module documentation* shall provide information about the execution order

<span id="page-15-1"></span>**[SWS\_BSW\_00054]** Document calling sequence of *Scheduled functions*

of his *Scheduled functions*, i.e. for every one of these functions, if it has to be executed in a specific order or sequence with respect to other BSW *Scheduled* 

The *BSW Module* own specification provides further details on the intended

The code file structure for the BSW Module implementation is provided in this

Source code is not delivered; various post-build configuration sets are delivered.

The Implementation source provides the implementation for functionality of the BSW

⌈The code file structure shall contain one or more files for the implementation of the provided *BSW Module* functionality: the *Implementation source* files. The file names

chapter. Note that the file structure delivered to user may be different.

**[SWS\_BSW\_00061]** Document configuration rules and constraints

<span id="page-15-0"></span>configuration time where possible.⌋*(SRS\_BSW\_00167)*

[**SWS\_BSW\_00004]** Provide *Implementation source* files

sequence order of its *Scheduled functions*. This information shall be considered in

⌈The *BSW Module* implementation shall provide configuration rules and constraints in the *Module documentation* to enable plausibility checks of configuration during ECU

16 of 86 Document ID 578: AUTOSAR\_SWS\_BSWGeneral - AUTOSAR confidential -

**[SWS\_BSW\_00060]** Declarations within *Implementation source* files are restricted

⌈The *Implementation source* files of the *BSW Module* shall declare all constants, global data types and functions that are only used by the module internally. Pre-link

To allow the compiler to check for consistency between declaration and definition of global variables and functions, the *Implementation source* shall include its own

⌈The module *Implementation source* files of the *BSW Module* shall include its own

The *Memory mapping header* is necessary to enable the *BSW Module* to access the

⌈The *Implementation source* files of the *BSW Module* shall include the *BSW Memory* 

BswSchedulableEntitys, then the corresponding *Implementation source* files shall

The *Module Interlink Header* (SchM\_<Mip>.h) defines the Basic Software Scheduler

The CAN Driver *Module implementation* file Can\_21\_EXT.c includes the header file

The Fee *Module implementation* file Fee.c includes the header file SchM\_Fee.h.

To retrieve *Production error* EventID symbols and their values the *Implementation* 

⌈If the *BSW Module* reports errors to *Dem*, then the corresponding *Implementation source* files of the *BSW Module* shall include the *Implementation header* of *Dem* –

include the *Module interlink header* file in order to access the module specific

API and any associated data structures that are required by the Basic Software Scheduler implementation [\[5\].](#page-8-10) BswSchedulableEntitys are defined in *BSW* 

The *Module interlink header is* necessary in order to access the module specific

module specific functionality provided by the *BSW Memory Mapping* [\[6\].](#page-8-9)

time configuration parameters are an exception of this rule.⌋*()*

**[SWS\_BSW\_00005]** Include *Implementation header*

**[SWS\_BSW\_00006]** Include *Memory mapping header*

**[SWS\_BSW\_00007]** Include *Module interlink header*

⌈If the *BSW Module* uses BSW Scheduler API or if it implements

*header* of *Diagnostic Event Manager (Dem)* is necessary:

Diagnostic Event Manager (Dem.h).⌋*(SRS\_BSW\_00409)*

For further information, see chapter [7.2](#page-46-0) [-Error Handling.](#page-46-0)

**[SWS\_BSW\_00008]** Include *Implementation header* of *Dem*

functionality provided by the BSW Scheduler.⌋*(SRS\_BSW\_00415)*

*mapping header* (<Mip>\_MemMap.h).⌋*(SRS\_BSW\_00437)*

*Implementation header* .⌋*(SRS\_BSW\_00346)*

functionality provided by the BSW Scheduler.

*Module Description Template* [\[4\].](#page-8-7)

SchM\_Can\_21\_EXT.h.

Examples:

header file.

17 of 86 Document ID 578: AUTOSAR\_SWS\_BSWGeneral - AUTOSAR confidential -

**[SWS\_BSW\_00009]** Include own *Callback header*

configuration. See also [SWS\\_BSW\\_00104.](#page-13-1)

<span id="page-17-0"></span>**[SWS\_BSW\_00017]** Implement ISRs

implementation.⌋*(SRS\_BSW\_00314)*

parameters for the *BSW Module*.

the following way:

⌋*(SRS\_BSW\_00346)*

**5.1.6.2 Link time configuration source**

files.⌋*(SRS\_BSW\_00314)*

**[SWS\_BSW\_00010]** Include *Callback headers*

.⌋*(SRS\_BSW\_00447)*

⌈If the *BSW Module* implementation contains *Callback functions*, then its

*Implementation source* files shall include the *BSW Modules'* own *Callback header*

To access callbacks from other modules, the according *Callback headers* must be

necessary if the usage of the according callbacks is not part of implementation after

⌈If the *BSW Module* implementation calls *Callback functions* from other modules, then the *Implementation source* files of the *BSW Module* shall include the *Callback headers* from all modules defining the called *Callback functions*. *In case the callback functions are located on application layer, then the BSW module shall include the* 

The implementation of *Interrupt service routines* called from *Interrupt frames* is done

⌈If the *BSW Module* implements *Interrupt Service Routines*, then these routines shall

⌈If the *BSW Module* implements *Interrupt Service Routines*, then these routines

The *Link time configuration source* contains definitions of link time configuration

⌈If the *BSW Module* implementation contains link time configuration parameters defined as const, the code file structure shall contain one or more files for their definition: the *Link time configuration source* files. The file names shall be formed in

should be implemented in a file or in files separated from the remaining

**[SWS\_BSW\_00013]** Provide *Link time configuration source* files

<Mip>[\_<Ie>]\_Lcfg.c or <Mip>[\_<Ie>]\_Cfg.c

<span id="page-17-1"></span>**[SWS\_BSW\_00014]** Define all *Link time configuration parameters*

*RTE exported application header file instead.*⌋ *(SRS\_BSW\_00447)*

in the *Implementation source*. See also [SWS\\_BSW\\_00021.](#page-19-1)

be implemented in one or more of its *Implementation source* 

**[SWS\_BSW\_00181]** Implement ISRs in a separate file

*The inclusion of application header file is specified in [SWS\\_BSW\\_00023.](#page-20-0)*

included either. It must be taken in consideration that some headers are not

18 of 86 Document ID 578: AUTOSAR\_SWS\_BSWGeneral - AUTOSAR confidential -

⌈The *Link time configuration source* shall contain definitions for all link time configuration parameters specified for this module.⌋*(SRS\_BSW\_00158,* 

The *Post-build time configuration source* contains definitions of post-build time

<span id="page-18-0"></span>**[SWS\_BSW\_00015]** Provide *Post-build time configuration source* files ⌈If the *BSW Module* implementation contains post-build time configuration parameters, then the code file structure shall contain one or more files for their definition: the *Post-build time configuration source* files. The file names shall be

**[SWS\_BSW\_00063]** Define all *Post-build time configuration parameters*

See also chapter [10.2.5](#page-80-1) - [Post-build time configuration.](#page-80-1)

be placed in the Post-build time configuration source files.

**5.1.6.4 Interrupt frame implementation source**

build time configuration parameters specified for this module. Definitions of

⌈The Post-build time configuration source files shall contain definitions for all post-

Precompile and Linktime configuration parameters may as well be placed in Postbuild time configuration source files.⌋*(SRS\_BSW\_00158, SRS\_BSW\_00380)*

Rationale for adding Precompile and Linktime configuration parameters in Post-build

Use Case 1: In case a new configuration container is introduced in Postbuild time all the Precompile and Linktime which may exist in this configuration container may be

Use Case 2: In case a configuration container is implemented as one struct in c-code that contains at least one postbuild configurable parameter the entire struct needs to

The *Interrupt frame implementation source* contains implementation of *Interrupt* 

*implementation source*, is separated from the implementation of *Interrupt service routines,* which is done within the *Implementation source* [\(SWS\\_BSW\\_00017\)](#page-17-0)

The implementation of *Interrupt frames*, done within the *Interrupt frame* 

See also chapter [10.2.4](#page-80-0) - [Link time configuration.](#page-80-0)

**5.1.6.3 Post-build time configuration source**

configuration parameters for the *BSW Module*.

<Mip>[\_<Ie>]\_PBcfg.c

SRS\_BSW\_00380*)*

formed in the following way:

time configuration source files:

*frame* routines of the *BSW Module*.

assigned a new value.

⌋*(SRS\_BSW\_00346)*

19 of 86 Document ID 578: AUTOSAR\_SWS\_BSWGeneral - AUTOSAR confidential -

This separation enables flexibility in the usage of different compilers and or OS integrations. For instance, the interrupt could be realized as ISR frame of the operating system or implemented directly without changing the driver code. The service routine can be called directly during module test without the need of causing

⌈If the *BSW Module* implements *Interrupt frames*, then the code file structure shall contain one or more files for their implementation: the *Interrupt frame implementation* 

⌈The *Interrupt frame implementation source* shall contain implementation of all *Interrupt frame* routines specified for this *BSW Module*.⌋*(SRS\_BSW\_00314)*

**[SWS\_BSW\_00019]** Include *Implementation Header* to *Interrupt frame* 

*Implementation Header* of this *BSW Module.*⌋*(SRS\_BSW\_00314)*

<span id="page-19-0"></span>in the *Implementation source*. See also [SWS\\_BSW\\_00017.](#page-17-0)

**[SWS\_BSW\_00020]** Provide *Implementation header* file

**[SWS\_BSW\_00110]** Content of *Implementation header*

At least the file <Mip>.h shall be available. ⌋*(SRS\_BSW\_00346)*

names shall be formed in the following way:

The declaration of *Interrupt frames* routines is done in the *Implementation header*.

⌈The *Interrupt frame implementation source* files of a *BSW Module* shall include the

The implementation of *Interrupt service routines* called from *Interrupt frames* is done

The *Implementation header* of the *BSW Module* provides the declaration of the modules' API. This header file or files are included by other modules that use the

⌈The header file structure shall contain one or more files that provide the declaration of functions from the *BSW Module* API: the *Implementation header* files. The file

**[SWS\_BSW\_00016]** Provide *Interrupt frame implementation source* files

*source* files. The file names shall be formed in the following way:

<span id="page-19-1"></span>**[SWS\_BSW\_00021]** Implement *Interrupt frame routines*

<Mip>[\_<Ie>]\_Irq.c

an interrupt.

⌋*(SRS\_BSW\_00314)*

See also [SWS\\_BSW\\_00018.](#page-40-1)

**5.1.7 Header file structure**

*BSW Modules'* API.

**5.1.7.1 Implementation header**

<Mip>[\_<Ie>].h

*implementation source*

20 of 86 Document ID 578: AUTOSAR\_SWS\_BSWGeneral - AUTOSAR confidential -

⌈The *Implementation header* files may contain extern declarations of constants, global data and services. They shall at least contain those declarations of constants,

To avoid double and inconsistent definition of data types in both *BSW Module* and Software Components, common data types are defined in *the RTE Type* header file. This file is included in *BSW Module* indirectly through its *Application Types Header* 

<span id="page-20-0"></span>**[SWS\_BSW\_00023]** Include *Application Types Header File* to *Implementation* 

⌈If the *BSW Module* implements AUTOSAR Services, then it shall include its

The same data Data Type NvM\_RequestResultType is used in BSW C-API NvM\_GetErrorStatus and in the AUTOSAR Interface NvMService operation GetErrorStatus (OUT NvM\_RequestResultType RequestResultPtr).

Rte\_Type.h shall be included in the application types header file

Rte\_Type.h shall be included in Implementation header of BSW Module

(Rte\_<swc>\_Type.h) of SW-C modules that are using the service

This header is included in the application header file (Rte\_<swc>.h), which is used by the SW-C implementation. These headers are generated by the *RTE Generator*.

<span id="page-20-1"></span>**[SWS\_BSW\_00024]** Include *AUTOSAR Standard Types Header* to *Implementation* 

⌈If the *BSW Module* implementation uses AUTOSAR Standard Types, then its *Implementation header* file or files shall include the *AUTOSAR Standard Types* 

The *AUTOSAR Standard Types Header* includes the following headers:

*Compiler Specific Language Extension Header* (Compiler.h)

*Platform Specific Types Header* (Platform\_Types.h)

**[SWS\_BSW\_00048]** Declare API services in *Implementation header*

The *Application Types Header File* is named Rte\_<swc>\_Type.h, where <swc> is the Short Name of the according Software Component Type. More information about this file can be found in the Specification of RTE [\[5\]](#page-8-10) – section "Application Types

*Application Types Header File* in its *Implementation header* file or

The proper types shall be generated in Rte\_Type.h.

(NvM.h) via Rte\_NvM\_Type.h

*Header* (Std\_Types.h).⌋*(SRS\_BSW\_00348)*

GetErrorStatus.

global data and services that are available to users of the *BSW Module*. ⌋*()*

*File*.

*header*

Header File".

Example:

This implies:

*header*

[types.](#page-43-0)

files.⌋*(SRS\_BSW\_00447)*

21 of 86 Document ID 578: AUTOSAR\_SWS\_BSWGeneral - AUTOSAR confidential -

For more information on *AUTOSAR Standard Types*, see also chapter [7.1.18](#page-43-0) - [Data](#page-43-0) 

⌈If the *BSW Module* implements *API* services, then their declaration shall be done in

⌈If the *BSW Module* implements *Interrupt frame* routines [\(SWS\\_BSW\\_00021\)](#page-19-1), then

their declaration shall be done in its *Implementation header* file or files.

⌈If the *BSW Module* implements *Interrupt Service Routines* (*ISR*), then their

⌈If the *BSW Module* implements *Interrupt Service Routines* (*ISR*) and provides

declarations for both interrupt categories CAT1 and CAT2, then the interrupt category

**[SWS\_BSW\_00210]** *Exclusion of MainFunction and BswModuleClientServerEntrys*

MainFunctions and BswModuleClientServerEntrys that are expected to be invoked

⌈All header files (except memory mapping header files) shall protect themselves

The identifer that is used shall be unique across all header files in the project. There

may be only comments outside of the #ifndef - #endif bracket. ⌋*()*

⌈The module header files shall not include the prototype declarations of

its *Implementation header* file or files. ⌋*()*

⌋*(SRS\_BSW\_00314)*

files.⌋*(SRS\_BSW\_00439)*

*from the Implementation header*

by the RTE/BswScheduler.⌋*()*

start of file

#endif end of file

...

#endif

#ifndef *identifier* #define *identifier* /\* content \*/

Example: File header.h

/\* implementation of header.h \*/

#ifndef HEADER\_H #define HEADER\_H

/\* HEADER\_H \*/

**[SWS\_BSW\_00249]** *Include guard*

against multiple inclusions in the following way:

**[SWS\_BSW\_00068]**

See also [8.3.1](#page-62-1) - [General specification on API functions.](#page-62-1)

**[SWS\_BSW\_00018]** Declare *Interrupt frame* routines

<span id="page-21-0"></span>**[SWS\_BSW\_00043]** Declare *Interrupt Service Routines*

Support *Interrupt Service Routines categories 1 and 2*

See also chapter [7.1.15](#page-39-1) - [Interrupt service routines.](#page-39-1)

shall be selectable via configuration. ⌋*(SRS\_BSW\_00439)*

declaration shall be done in its *Implementation header* file or

22 of 86 Document ID 578: AUTOSAR\_SWS\_BSWGeneral - AUTOSAR confidential -

**5.1.7.2 Application Header File**

*Component Type*.

**5.1.8 Version check**

baseline. If not, an error is reported.

through pre-processor checks:

**[SWS\_BSW\_00036]** Perform *Inter Module Checks*

If the *BSW Module* implements *AUTOSAR Services*, the according *Application* 

of the *BSW Module* with the RTE. The *Application Header File* is named Rte\_<swc>.h, where <swc> is the *Short Name* of the according *Software* 

⌈If the *BSW Module* implements *AUTOSAR Services*, then it shall include its

**[SWS\_BSW\_00069]** Restrict inclusion for *Application Header File*

[\[5\]](#page-8-10) – section "File Contents", requirement [SWS\_Rte\_1006].

*of RTE* [\[5\]](#page-8-10) – section "Application Header File".

included directly or indirectly by other modules.⌋*(SRS\_BSW\_00447)*

*Application Header File* in module files using RTE interfaces. ⌋*(SRS\_BSW\_00447)*

⌈The *Application Header File* shall not be included in *BSW Module* files that are

indirectly by other modules, other Services or CDDs would also include several *Application Header Files* and this is not supported by RTE. See *Specification of RTE*

Note that the application header file includes by its own the *Application Types* 

If the *Application Header File* is included in module files which are included directly or

More information about the *Application Header File* can be found in the *Specification* 

<span id="page-22-0"></span>*Header File*. See *Specification of RTE* [\[5\],](#page-8-10) [SWS\_Rte\_7131], and [SWS\\_BSW\\_00023.](#page-20-0)

The integration of AUTOSAR *BSW Modules* is supported by the execution of *Inter Module Checks*: Each *BSW Module* performs a pre-processor check of the versions of all imported include files. During configuration, a methodology supporting tool checks whether the version numbers of all integrated modules belong to the same AUTOSAR major and minor release, i.e. if all modules are from the same AUTOSAR

incompatible modules. Version conflicts are then detected in early integration phase.

incompatible files: For every included header file that does not belong to this module, the following *Published information elements* [\(SWS\\_BSW\\_00059\)](#page-83-1) shall be verified

The execution of *Inter Module Checks* is necessary to avoid integration of

⌈The *BSW Module* shall perform *Inter Module Checks* to avoid integration of

**[SWS\_BSW\_00025]** Include *Application Header File*

*Header File* is generated with the RTE. This file provides interfaces for the interaction

23 of 86 Document ID 578: AUTOSAR\_SWS\_BSWGeneral - AUTOSAR confidential -

 Major AUTOSAR Release Number (<MIP>\_AR\_RELEASE\_MAJOR\_VERSION) Minor AUTOSAR Release Number (<MIP>\_AR\_RELEASE\_MINOR\_VERSION)

If the values are not identical to the values expected by the implementation of this

Note: The intention of the AUTOSAR standard is to keep revisions of the same

module, an error shall be reported.⌋*(SRS\_BSW\_00004)*

AUTOSAR Major and Minor release compatible.

24 of 86 Document ID 578: AUTOSAR\_SWS\_BSWGeneral - AUTOSAR confidential -

for *BSW Module*.

for *BSW Module*.

SWS document.

The module specific SWS satisfies this requirement.

SWS BSW General satisfies this

Both general SWS and module specific SWS are needed to satisfy this requirement.

I.e. module specific specification

items complement general specification items from SWS

*BSW Module*.

*BSW Module*.

requirement.

*BSW Module*.

BSW General.

SWS\_BSW\_00059

SWS\_BSW\_00036

SWS\_BSW\_00119

Specified Requirement is applicable to

The module implementation can ignore specification items from SWS BSW General that are tracing to this requirement. Please attempt also to comments in module's own

<span id="page-24-0"></span>**6 Requirements traceability**

4 "Satisfied by SWS BSW General"

Requirements traceability to document:

General Requirements on Basic Software Modules [3]

SRS\_BSW\_00003 All software modules shall provide version and identification information

SRS\_BSW\_00004 All Basic SW Modules shall perform a pre-

imported include files

SRS\_BSW\_00006 The source code of software modules

dependent.

processor check of the versions of all

above the µC Abstraction Layer (MCAL) shall not be processor and compiler

For every *BSW Module*, both the according BSW specification and this document (SWS BSW General) satisfy requirements from [AUTOSAR General Requirements on](#page-8-2) 

**Requirement traceability from: Result for** *BSW Module*

1 "Not applicable." "See module's SWS." Requirement is not applicable

2 "Not applicable." Specified Requirement is not applicable

3 Specified "See module's SWS." Requirement is applicable to

5 Specified Specified Requirement is applicable to

**Module SWS SWS BSW General implementation:**

[Basic Software Modules](#page-8-2) [\[3\].](#page-8-2) The following situations are possible:

25 of 86 Document ID 578: AUTOSAR\_SWS\_BSWGeneral - AUTOSAR confidential -

**Requirement Description Satisfied by**

SWS\_BSW\_00115

SWS\_BSW\_00002

SWS\_BSW\_00002

SWS\_BSW\_00150

SWS\_BSW\_00063

SWS\_BSW\_00116

SWS\_BSW\_00157

SWS\_BSW\_00137, SWS\_BSW\_00182

SWS\_BSW\_00061

SWS\_BSW\_00029

SWS\_BSW\_00101, SWS\_BSW\_00102, SWS\_BSW\_00103

SWS\_BSW\_00104

SWS\_BSW\_00105

SWS\_BSW\_00120

SWS\_BSW\_00121

SWS\_BSW\_00129

SRS\_BSW\_00007 All Basic SW Modules written in C

2012 Standard.

SRS\_BSW\_00010 The memory consumption of all Basic SW

SRS\_BSW\_00101 The Basic Software Module shall be able

SRS\_BSW\_00159 All modules of the AUTOSAR Basic

SRS\_BSW\_00160 Configuration files of AUTOSAR Basic

SRS\_BSW\_00164 The Implementation of interrupt service

SRS\_BSW\_00167 All AUTOSAR Basic Software Modules

SRS\_BSW\_00171 Optional functionality of a Basic-SW

SRS\_BSW\_00300 All AUTOSAR Basic Software Modules

SRS\_BSW\_00301 All AUTOSAR Basic Software Modules

SRS\_BSW\_00302 All AUTOSAR Basic Software Modules

SRS\_BSW\_00304 All AUTOSAR Basic Software Modules

of native C data types

SRS\_BSW\_00306 AUTOSAR Basic Software Modules shall

SRS\_BSW\_00308 AUTOSAR Basic Software Modules shall

but in the C file

configuration

beings

name

information

other modules

separate initialization function

SRS\_BSW\_00009 All Basic SW Modules shall be

standard.

platforms.

language shall conform to the MISRA C

documented according to a common

Modules shall be documented for a defined configuration for all supported

to initialize variables and hardware in a

Software shall support a tool based

SW module shall be readable for human

routines shall be done by the Operating System, complex drivers or modules

shall provide configuration rules and constraints to enable plausibility checks

component that is not required in the ECU shall be configurable at pre-compile-time

shall be identified by an unambiguous

shall only export information needed by

shall use the following data types instead

SRS\_BSW\_00305 Data types naming convention SWS\_BSW\_00146

SRS\_BSW\_00307 Global variables naming convention SWS\_BSW\_00130

not define global data in their header files,

SRS\_BSW\_00309 All AUTOSAR Basic Software Modules SWS\_BSW\_00131

be compiler and platform independent

shall only import the necessary

SRS\_BSW\_00158 - SWS\_BSW\_00014,

26 of 86 Document ID 578: AUTOSAR\_SWS\_BSWGeneral - AUTOSAR confidential -

SWS\_BSW\_00016, SWS\_BSW\_00017, SWS\_BSW\_00018, SWS\_BSW\_00019, SWS\_BSW\_00021, SWS\_BSW\_00181

SWS\_BSW\_00059

SWS\_BSW\_00162

SWS\_BSW\_00049

SWS\_BSW\_00167

SWS\_BSW\_00127

SWS\_BSW\_00132

SWS\_BSW\_00167

SWS\_BSW\_00001, SWS\_BSW\_00238

SWS\_BSW\_00045, SWS\_BSW\_00073

SWS\_BSW\_00046, SWS\_BSW\_00066, SWS\_BSW\_00247, SWS\_BSW\_00248

SWS\_BSW\_00003

SWS\_BSW\_00117

SWS\_BSW\_00056

SWS\_BSW\_00004, SWS\_BSW\_00005, SWS\_BSW\_00013,

shall indicate all global data with read-only purposes by explicitly assigning the const

the interrupt frame definition from the

file shall provide version numbers in the

Software Modules shall be enumerated

shall check passed API parameters for

and functions that are running in interrupt

SRS\_BSW\_00327 Error values naming convention SWS\_BSW\_00125

shall avoid the duplication of code

of functions where source code is used

specified if it is called from interrupt

an XML file that contains the meta data

SRS\_BSW\_00335 Status values naming convention SWS\_BSW\_00124 SRS\_BSW\_00337 Classification of development errors SWS\_BSW\_00042,

> AUTOSAR ECU out of modules provided as source code and modules provided as

shall provide at least a basic set of

keyword

SRS\_BSW\_00314 All internal driver modules shall separate

SRS\_BSW\_00318 Each AUTOSAR Basic Software Module

SRS\_BSW\_00321 The version numbers of AUTOSAR Basic

according specific rules

SRS\_BSW\_00323 All AUTOSAR Basic Software Modules

SRS\_BSW\_00325 The runtime of interrupt service routines

SRS\_BSW\_00328 All AUTOSAR Basic Software Modules

SRS\_BSW\_00330 It shall be allowed to use macros instead

and runtime is critical

SRS\_BSW\_00334 All Basic Software Modules shall provide

SRS\_BSW\_00339 Reporting of production relevant error

SRS\_BSW\_00341 Module documentation shall contains all needed informations

object code, even mixed

SRS\_BSW\_00344 BSW Modules shall support link-time configuration

SRS\_BSW\_00346 All AUTOSAR Basic Software Modules

module files

SRS\_BSW\_00342 It shall be possible to create an

status

SRS\_BSW\_00333 For each callback function it shall be

context or not

context shall be kept short

service routine

header file

validity

27 of 86 Document ID 578: AUTOSAR\_SWS\_BSWGeneral - AUTOSAR confidential -

SWS\_BSW\_00015, SWS\_BSW\_00020

SWS\_BSW\_00102, SWS\_BSW\_00126, SWS\_BSW\_00153

SWS\_BSW\_00024

SWS\_BSW\_00120

SWS\_BSW\_00172

SWS\_BSW\_00173

SWS\_BSW\_00178

SWS\_BSW\_00149

SWS\_BSW\_00153, SWS\_BSW\_00154

SWS\_BSW\_00059, SWS\_BSW\_00161

SWS\_BSW\_00059

SWS\_BSW\_00014, SWS\_BSW\_00063

SWS\_BSW\_00183

SWS\_BSW\_00184

SWS\_BSW\_00050, SWS\_BSW\_00228

SWS\_BSW\_00059

SWS\_BSW\_00160

SRS\_BSW\_00347 A Naming seperation of different

SRS\_BSW\_00348 All AUTOSAR standard types and

SRS\_BSW\_00353 All integer type definitions of target and

SRS\_BSW\_00359 All AUTOSAR Basic Software Modules

SRS\_BSW\_00360 AUTOSAR Basic Software Modules

parameters

SRS\_BSW\_00361 All mappings of not standardized

SRS\_BSW\_00371 The passing of function pointers as API

SRS\_BSW\_00373 The main processing function of each

SRS\_BSW\_00374 All Basic Software Modules shall provide

SRS\_BSW\_00380 Configuration parameters being stored in

SRS\_BSW\_00398 The link-time configuration is achieved on

SRS\_BSW\_00400 Parameter shall be selected from multiple

loaded and started

SRS\_BSW\_00404 BSW Modules shall support post-build configuration

SRS\_BSW\_00402 Each module shall provide version information

compiling and before linking

SRS\_BSW\_00379 All software modules shall provide a

SRS\_BSW\_00397 The configuration parameters in pre-

files

starts

convention

Basic Software Modules

other than void if possible

instances of BSW drivers shall be in place

constants shall be placed and organized

compiler specific scope shall be placed and organized in a single type header

callback functions shall avoid return types

callback functions are allowed to have

keywords of compiler specific scope shall be placed and organized in a compiler specific type and keyword header

parameter is forbidden for all AUTOSAR

AUTOSAR Basic Software Module shall

a readable module vendor identification

SRS\_BSW\_00378 AUTOSAR shall provide a boolean type SWS\_BSW\_00142

module identifier in the header file and in

memory shall be placed into separate c-

compile time are fixed before compilation

object code basis in the stage after

sets of parameters after code has been

be named according the defined

the module XML description file.

in a standard type header file

28 of 86 Document ID 578: AUTOSAR\_SWS\_BSWGeneral - AUTOSAR confidential -

SWS\_BSW\_00228

SWS\_BSW\_00052, SWS\_BSW\_00059, SWS\_BSW\_00064, SWS\_BSW\_00164

SWS\_BSW\_00126

SWS\_BSW\_00008, SWS\_BSW\_00143, SWS\_BSW\_00246

SWS\_BSW\_00123

SWS\_BSW\_00051

SWS\_BSW\_00047

SWS\_BSW\_00049, SWS\_BSW\_00050

SWS\_BSW\_00007

SWS\_BSW\_00001, SWS\_BSW\_00040

SWS\_BSW\_00156

SWS\_BSW\_00001, SWS\_BSW\_00038, SWS\_BSW\_00134

SWS\_BSW\_00001, SWS\_BSW\_00041, SWS\_BSW\_00065

SWS\_BSW\_00054

SWS\_BSW\_00133

SWS\_BSW\_00006

SWS\_BSW\_00050, SWS\_BSW\_00057, SWS\_BSW\_00158

SRS\_BSW\_00405 BSW Modules shall support multiple configuration sets

SRS\_BSW\_00407 Each BSW module shall provide a

implementation

SRS\_BSW\_00408 All AUTOSAR Basic Software Modules

SRS\_BSW\_00409 All production code error ID symbols are

Dem configuration

SRS\_BSW\_00410 Compiler switches shall have defined

SRS\_BSW\_00411 All AUTOSAR Basic Software Modules

SRS\_BSW\_00413 An index-based accessing of the

parameter

SRS\_BSW\_00414 Init functions shall have a pointer to a

SRS\_BSW\_00415 Interfaces which are provided exclusively

dedicated header file

SRS\_BSW\_00423 BSW modules with AUTOSAR interfaces

SRS\_BSW\_00424 BSW module main processing functions

between BSW modules

description template

SRS\_BSW\_00428 A BSW module shall state if its main

SRS\_BSW\_00433 Main processing functions are only

SRS\_BSW\_00437 Memory mapping shall provide the

structure

SRS\_BSW\_00438 Configuration data shall be defined in a

SW-C Template

SRS\_BSW\_00426 BSW Modules shall ensure data

SRS\_BSW\_00427 ISR functions shall be defined and

shall apply a naming rule for

configuration structure as single

values

API

function to read out the version information of a dedicated module

configuration parameters shall be named according to a specific naming rule

defined by the Dem module and shall be retrieved by the other BSW modules from

enabling/disabling the existence of the

instances of BSW modules shall be done

for one module shall be separated into a

shall be describable with the means of the

shall not be allowed to enter a wait state

processing function(s) has to be executed

SRS\_BSW\_00429 Access to OS is restricted SWS\_BSW\_00138

possibility to define RAM segments which are not to be initialized during startup

allowed to be called from task bodies provided by the BSW Scheduler

consistency of data which is shared

documented in the BSW module

in a specific order or sequence

29 of 86 Document ID 578: AUTOSAR\_SWS\_BSWGeneral - AUTOSAR confidential -

SWS\_BSW\_00068

SWS\_BSW\_00180

SWS\_BSW\_00124

SWS\_BSW\_00009, SWS\_BSW\_00010, SWS\_BSW\_00023, SWS\_BSW\_00025, SWS\_BSW\_00069, SWS\_BSW\_00147

SWS\_BSW\_00037, SWS\_BSW\_00071, SWS\_BSW\_00072

SWS\_BSW\_00179

SWS\_BSW\_00136

SWS\_BSW\_00170

SWS\_BSW\_00171

SWS\_BSW\_00150, SWS\_BSW\_00152

SWS\_BSW\_00234

SRS\_BSW\_00439 Enable BSW modules to handle interrupts SWS\_BSW\_00043,

BSW module shall follow the signature provided by RTE to invoke servers via

BSW Modules Implementing Autosar

concurrent access to these registers

SRS\_BSW\_00460 Reentrancy Levels SWS\_BSW\_00039 SRS\_BSW\_00463 Naming convention of callout prototypes SWS\_BSW\_00135,

sensitive regardless of the filesystem in

files so that they only differ by the cases

BSW modules shall be specified in C90

SRS\_BSW\_00440 The callback function invocation by the

SRS\_BSW\_00441 Naming convention for type, macro and

SRS\_BSW\_00447 Standardizing Include file structure of

SRS\_BSW\_00450 A Main function of a un-initialized module shall return immediately

SRS\_BSW\_00451 Hardware registers shall be protected if

SRS\_BSW\_00464 File names shall be considered case

which they are used

SRS\_BSW\_00465 It shall not be allowed to name any two

of their letters

SRS\_BSW\_00467 The init / deinit services shall only be called by BswM or EcuM

SRS\_BSW\_00477 The functional interfaces of AUTOSAR

Rte\_Call API

function

Service

occur

30 of 86 Document ID 578: AUTOSAR\_SWS\_BSWGeneral - AUTOSAR confidential -

<span id="page-30-0"></span>**7 Functional specification**

<span id="page-30-2"></span><span id="page-30-1"></span>**7.1 General implementation specification**

**7.1.1 Conformance to MISRA C and C standard**

process to implement and follow these rules.

**[SWS\_BSW\_00115]** Conformance to MISRA C

the MISRA C 2012 Standard [\[17\].](#page-9-1)⌋*(SRS\_BSW\_00007)*

documented within comments in the C source code.

9899:1990 (C90) standard, with extensions:

to allow use of 64bit types (i.e. long long)

case\*/"

⌋ (*SRS\_BSW\_00477*)

readability.

MISRA C describes programming rules for the C programming language and a

Only in technically reasonable and exceptional cases, a MISRA violation is permissible. Such violations against MISRA rules shall be clearly identified and

rule could not be followed in this special case\*/" while YY is two digit year

**[SWS\_BSW\_00234]** Service Interface Conformance to C standard

<span id="page-30-3"></span>**7.1.2 Conformance to AUTOSAR Basic Software Requirements**

present in the specifications, but this violates MISRA.

*Requirements,* which are described in document SRS BSW General [\[3\].](#page-8-2)

representation of the MISRA version and XX is the MISRA number. For MISRA directives violation the following comment could be used: "/\* MR12 DIR XX

⌈If the *BSW Module* implementation is written in C language, then it shall conform to

Example: MISRA violations could be commented next to the instruction causing the violation saying "/\* MRYY RULE XX VIOLATION: This is the reason why the MISRA

VIOLATION: This is the reason why the MISRA directive was not be followed in this

⌈ The external interface binding of the *BSW Modules* shall be conform to ISO/IEC

The *BSW Module* implementation shall conform to all applicable *Basic Software* 

Note that some *BSW Module* specifications, in particular included code examples, may ignore some General BSW requirement for sake of simplicity. Examples:

Memory abstraction is not used within the BSW specification text because of

The use of pre-processor directives (#defines) without "u" or "s" is widely

to increase the number of significant characters allowed for external identifier

31 of 86 Document ID 578: AUTOSAR\_SWS\_BSWGeneral - AUTOSAR confidential -

However, the implementation shall not interpret this as a simplification, redefinition or

The *BSW Module* implementation shall consider the AUTOSAR (see chapter [3.1\)](#page-8-1):, e.g. supporting the capability use cases *Develop Basic Software* and *Integrate* 

⌈The *BSW Module* implementation shall support a tool based configuration, as

For more information about ECU configuration, see also [AUTOSAR Specification of](#page-8-11) 

With the AUTOSAR Methodology it is possible to configure an AUTOSAR ECU out of *BSW Modules* provided as source code and out of *BSW Modules* provided as object code, or even mixed. This must be of course supported by the implementation, i.e. it

⌈ The *BSW Module* implementation shall support configuration of its link-time and

corresponding header files are available, i.e. even if the source code files are not

According to their dependency on implementation platform, this specification

*Platform independent BSW Modules*: All *BSW Modules* except *Complex* 

*Platform dependent BSW Modules*: *MCAL* modules, *Complex Drivers*, *OS*.

The platform dependency comprises dependencies on used toolchain and hardware,

*Platform dependent BSW Modules* have or may have direct access to microcontroller

*Platform independent BSW Modules* can be developed once and then be compilable for all platforms without any changes. Any necessary processor or compiler specific instructions (e.g. memory locators, pragmas, use of atomic bit manipulations etc.) have to be encapsulated by macros and imported through *include* files. This is necessary to minimize number of variants and the according development effort.

<span id="page-31-0"></span>relaxation of general BSW requirements.

*Software for ECU.*

[ECU Configuration](#page-8-11) [\[14\].](#page-8-11)

available.⌋*(SRS\_BSW\_00342)*

**7.1.3 Conformance to AUTOSAR Methodology**

**[SWS\_BSW\_00116]** Support to tool-based configuration

described in AUTOSAR Methodology [\[11\].](#page-8-8)⌋*(SRS\_BSW\_00159)*

shall not require that the source code is always part of the delivery.

<span id="page-31-2"></span>**[SWS\_BSW\_00117]** Support object code delivery and configuration

<span id="page-31-1"></span>**7.1.4 Platform independency and compiler abstraction**

classifies *BSW Modules* in two distinct categories:

*Drivers*, *MCAL* modules and the *OS*.

hardware. Thus, their implementation is platform specific.

e.g. compiler and processor dependencies

post-build configuration parameters even if only the object code and the

32 of 86 Document ID 578: AUTOSAR\_SWS\_BSWGeneral - AUTOSAR confidential -

The *Microcontroller Abstraction Layer* (*MCAL*) is defined in *AUTOSAR Layered* 

⌈If the *BSW Module* is classified as *Platform independent BSW Module*, then its

The direct use of not standardized keywords like \_near, \_far, \_pascal in the source code would create compiler and platform dependencies, that must strictly be avoided. If no precautions are made, portability and reusability of affected code is deteriorated and effective release management is costly and hard to maintain.

**[SWS\_BSW\_00121]** Usage of platform or compile specific keywords is restricted ⌈The *BSW Module* implementation shall not use compiler and platform specific

⌈If the *BSW Module* implementation needs compiler specific keywords, then these keywords shall be redefined (mapped) in a separate file, the *Compiler Specific* 

Example: Compiler specific keywords can be mapped to compiler independent

This enables the usage of this macro within source code in the following way:

In this example, the compiler dependency is encapsulated in a separate file

provision of a compiler specific header containing proprietary pre-processor directives as well as wrapper macros for all specialized language extensions.

void \_\_far\_\_ function();

\_\_far\_\_ void function();

(Compiler.h) which can be exchanged if a new compiler is used. This enables the

Note that different compilers can require extended keywords to be placed in different

**[SWS\_BSW\_00119]** *Platform independent BSW Modules*

**[SWS\_BSW\_00178]** Mapping of compile specific keywords

*Language Extension Header* (Compiler.h).⌋*(SRS\_BSW\_00361)*

keywords directly.⌋*(SRS\_BSW\_00306)*

keywords by defining macros in Compiler.h:

#define FAR(X) \_\_far\_\_ X

/\* Compiler.h \*/

FAR(void) function();

places. Example:

Compiler 1 requires:

Compiler 2 requires:

source code shall not be processor dependent.⌋*(SRS\_BSW\_00006)*

Memory Drivers.

*Software Architecture* [\[2\].](#page-8-6) The list of *BSW Modules* from *MCAL* is available in the *List of BSW Modules* [\[1\]:](#page-8-5) Microcontroller Drivers, I/O Drivers, Communication Drivers and

33 of 86 Document ID 578: AUTOSAR\_SWS\_BSWGeneral - AUTOSAR confidential -

In this case it is not possible to accommodate the different implementations with inline macros, so a function-like macro style is adopted instead. This macro wraps

the return type of the function and therefore permits additions to be made, such as

Although this last example conflicts with the MISRA Rule 20.4, see chapter [3.1,](#page-8-1) it is a

Plausibility checks on configuration parameters can be made by a configuration tool

Optional functionalities of a *BSW Module* shall not consume resources (RAM, ROM and runtime). These functionalities can be enabled or disabled at pre-compile time with suitable configuration parameters, like defined in chapter 10 of the respective

⌈If the *BSW Module* contains optional functionality, then this functionality shall be enabled (STD\_ON) or disabled (STD\_OFF) by a *Pre-compile time configuration* 

Detailed configuration rules and constraints may also be part of module's own specification and the *BSW Module's documentation*, which is delivered with the

\_\_far\_\_, either before or after the return type.

/\* Compiler.h \*/ #define FAR(x) x \_\_far\_\_

/\* Compiler.h \*/ #define FAR(x) \_\_far\_\_ x

FAR(void) function();

The following usage can expand to the examples given above:

<span id="page-33-0"></span>reasonable solution and this exception is acceptable when necessary.

during configuration or by the pre-processor during runtime. See also

<span id="page-33-1"></span>**[SWS\_BSW\_00029]** Implement configuration of optional functionality

software provider does not support this configuration.

Disabled functionality will not become part of compiled code. If the code is

These symbols, STD\_ON and STD\_OFF, and their values are defined in

Example:

Compiler 1:

Compiler 2:

**7.1.5 Configurability**

module implementation.

*BSW Module* specification.

*parameter*.⌋*(SRS\_BSW\_00171)*

Std\_Types.h([SWS\\_BSW\\_00024\)](#page-20-1).

BSW\_SWS\_061

34 of 86 Document ID 578: AUTOSAR\_SWS\_BSWGeneral - AUTOSAR confidential -

automatically generated, e.g. after configuration, the disabled functionality may even not be part of source code. It may also never have been implemented, if the BSW

The module configuration shall be according to the AUTOSAR Methodology, see chapter [3.1,](#page-8-1) see [SWS\\_BSW\\_118.](#page-40-1) The module configuration parameters are defined

**[SWS\_BSW\_00123]** Check compiler switches by comparison with defined values ⌈Compiler switches shall be compared with defined values. Simply checking if a compiler switch is defined shall not be used in implementation.⌋*(SRS\_BSW\_00410)*

**[SWS\_BSW\_00124]** Naming convention for enumeration literals, status values and

⌈All enumeration literals, status values and pre-processor directives (#define) shall

Where here <MIP> is the *Capitalized module implementation prefix* of this *BSW* 

The pre-processor directives E\_OK and E\_NOT\_OK are exceptions to this

Example: The *Eeprom* driver has the following status values:

#define EEP\_21\_LDEXT\_PARAM\_CONFIG

*Module* [\(SWS\\_BSW\\_00102\)](#page-11-4) and <SN> is the specific name. Only capital letters shall be used. If <SN> consists of several words, they shall be separated by underscore.

#if (EEP\_21\_LDEXT\_DEV\_ERROR\_DETECT == STD\_ON )

in chapter 10 of the corresponding *BSW Module* specification.

#ifdef EEP\_21\_LDEXT\_DEV\_ERROR\_DETECT

Example:

…

…

pre-processor directives

be labeled in the following way:

<MIP>\_<SN>

Example of a wrong implementation:

<span id="page-34-0"></span>**7.1.6 Various naming conventions**

rule.⌋*(SRS\_BSW\_00441, SRS\_BSW\_00335)*

EEP\_21\_LDEXT\_UNINIT EEP\_21\_LDEXT\_IDLE EEP\_21\_LDEXT\_BUSY

Examples for pre-processor directives:

 EEP\_21\_LDEXT\_ARE, EEP\_21\_LDEXT\_EV

Example for enumeration literals: typedef enum

{

#define EEP\_21\_LDEXT\_SIZE

EEP\_21\_LDEXT\_DRA\_CONFIG,

} Eep\_21\_LDExt\_NotificationType;

35 of 86 Document ID 578: AUTOSAR\_SWS\_BSWGeneral - AUTOSAR confidential -

**[SWS\_BSW\_00125]** Naming convention for *Error values*

Where here <MIP> is the *Capitalized module implementation prefix* of this *BSW Module* [\(SWS\\_BSW\\_00102\)](#page-11-4) <EN> is the error name. Only capital letters shall be

The *BSW Module* implementation must use *Configuration parameter names*. For

<span id="page-35-1"></span>**[SWS\_BSW\_00126]** Naming conventions for *Configuration parameters names* ⌈*Configuration parameter names* for configuration parameters which are not

If the configuration parameter is published, then one of the following conventions

The term <Pn> (or <PN>) may consist of several words which may or may not be

The usage of the *camel case* or upper case notation shall be chosen according to the

original *Configuration parameter name specification.*⌋*(SRS\_BSW\_00408,* 

further information, see also chapter [10.2.2-](#page-78-3) [Implementation names.](#page-78-3)

used. If <EN> consists of several words, they shall be separated by

Example: The EEPROM driver has the following error values:

EEP\_21\_LDEXT\_E\_PARAM\_ADDRESS EEP\_21\_LDEXT\_E\_PARAM\_LENGTH EEP\_21\_LDEXT\_E\_WRITE\_FAILED

published shall be named in one of the following ways:

*Camel case*: <Ma><Pn>

*Camel case*: <Mip><Pn>

 <Pn> is the specific parameter name in *camel case*; <PN> is the specific parameter name in upper case;

⌈Error values shall be named in the following way:

<MIP>\_E\_<EN>

underscore.⌋*(SRS\_BSW\_00327)*

<span id="page-35-0"></span>**7.1.7 Configuration parameters**

shall be used:

separated by underscore.

CanIfTxConfirmation

*SRS\_BSW\_00347)*

Example:

Where:

EEP\_21\_LDEXT\_E\_BUSY

36 of 86 Document ID 578: AUTOSAR\_SWS\_BSWGeneral - AUTOSAR confidential -

Duplicated code may result in bugs during code maintenance. This can be avoided by sharing code whenever necessary. Shared code eases functional composition,

Note that if the *BSW Module* implements shared code, then the implementation may need to ensure reentrancy for this code if it is exposed to preemptive environments.

To avoid multiple definition and uncontrolled spreading of global data, the visibility of

⌈If the *BSW Module* defines global variables, then their definition shall take place in

⌈All global variables defined by the *BSW Module* shall be labeled according to the

[\(SWS\\_BSW\\_00102\)](#page-11-4) and <Vn> is the *Variable name*, which shall be written in *camel* 

In principle, all global data shall be avoided due to extra blocking efforts when used in preemptive runtime environments. Unforeseen effects may occur if no precautions

⌈If the *BSW Module* defines global variables with read-only purpose, this shall be

Can\_21\_Ext\_MessageBuffer[CAN\_21\_EXT\_BUFFER\_LENGTH]

were made. If data is intended to serve as constant data, global exposure is permitted only if data is explicitly declared read-only using the const qualifier.

Where <Mip> is the *Module implementation prefix* of the *BSW Module*

Reentrancy support is part of the API specification. See also chapter [8.3.1.](#page-62-1)

<span id="page-36-0"></span>**7.1.8 Shared code**

code.⌋*(SRS\_BSW\_00328)*

<span id="page-36-1"></span>**7.1.9 Global data**

following:

global variables must be limited.

<Mip>\_<Vn>

*case*.⌋*(SRS\_BSW\_00307)*

Example of global variable names:

declarations.⌋*(SRS\_BSW\_00309)*

reusability, code size reduction and maintainability.

⌈The *BSW Module* implementation shall avoid duplication of

**[SWS\_BSW\_00127]** Avoid duplication of code

**[SWS\_BSW\_00129]** Definition of global variables

the *Implementation source* file.⌋*(SRS\_BSW\_00308)*

Nm\_RingData[NM\_RINGDATA\_LENGTH]

**[SWS\_BSW\_00131]** Definition of constant global variables

formalized by assigning the const qualifier to their definitions and

**[SWS\_BSW\_00130]** Naming convention for global variables

37 of 86 Document ID 578: AUTOSAR\_SWS\_BSWGeneral - AUTOSAR confidential -

<span id="page-37-0"></span>**7.1.10 Usage of macros and inline functions**

**[SWS\_BSW\_00132]** Usage of macros and inline functions

INLINE functions and MACRO.⌋*(SRS\_BSW\_00330)*

*Scheduler* – see the *Specification of RTE* [\[5\].](#page-8-10)

(*Main processing functions*).⌋*(SRS\_BSW\_00433)*

<span id="page-37-1"></span>parameters and return values.

and non-defined behavior.

**7.1.12 Exclusive areas**

functions.

[8.5.](#page-70-0)

The usage of macros and inline functions instead of functions is allowed to improve

Macros can be used instead of functions where source code is used and runtime is critical. Inline functions can be used for the same purpose. Inline functions have the advantage (compared to macros) that the compiler can do type checking of function

*Main Processing Functions*, also called *Scheduled Functions,* are defined in chapter

To avoid indirect and non-transparent timing dependencies between *BSW Modules*, the calling of Scheduled functions is restricted to task bodies provided by the *BSW* 

⌈The *BSW Module* implementation shall not contain calls to *Scheduled functions*

Calling *Scheduled functions* of an un-initialized *BSW Module* may result in undesired

⌈If a *Scheduled functions* (*Main processing functions*) of un-initialized *BSW Module* is called from the *BSW Scheduler*, then it shall return immediately without performing

simultaneous access to shared resources. Every *Exclusive area* has a unique name. The description of *Exclusive areas* includes the accessing *Scheduled functions* (*Main* 

the runtime behavior. Special attention has to be paid with regard to reentrant

⌈The usage of macros and inline functions is allowed, for instance, to improve runtime behavior. It is advised to consider the MISRA-C 2012 rules with respect to

**7.1.11 Calling Scheduled functions (Main processing functions)**

**[SWS\_BSW\_00133]** Calling *Scheduled functions* is restricted

<span id="page-37-3"></span>**[SWS\_BSW\_00037]** Behavior of un-initialized *Scheduled functions*

<span id="page-37-2"></span>any functionality and without raising any errors.⌋*(SRS\_BSW\_00450)*

*Exclusive areas* are defined to allow priority determination for preventing

*processing functions*), API services, *Callback functions* and ISR functions.

⌈The *Exclusive areas* of the *BSW Module* shall be defined and documented as described in the specification of *BSW Module Description Template* [\[4\]](#page-8-7) within the

**[SWS\_BSW\_00038]** Define and document *Exclusive areas*

*BSW Module Description*.⌋*(SRS\_BSW\_00426)*

38 of 86 Document ID 578: AUTOSAR\_SWS\_BSWGeneral - AUTOSAR confidential -

**[SWS\_BSW\_00134]** Restriction to usage of *Exclusive areas*

**[SWS\_BSW\_00039]** Define prototypes of *Callout functions*

to check if declaration and definition of callout match.

callouts in its own *Implementation header*.⌋*(SRS\_BSW\_00460)*

data.⌋*(SRS\_BSW\_00426)*

Example: Operating System

/\* File: Os.h \*/

/\* Callout declaration \*/

void ErrorHook ( StatusType );

/\* --- Start section definition: --- \*/

/\* --- Function prototype definition: --- \*/

FUNC(void, <MIP>\_<CN>\_CODE) <Cn> (void);

conventional *camel case* notation for API names.⌋*(SRS\_BSW\_00463)*

The memory segment used for a *Callout function* is not known to the module

#define <MIP>\_START\_SEC\_<CN>\_CODE

/\* --- Stop section definition: --- \*/

#define <MIP>\_STOP\_SEC\_<CN>\_CODE

<span id="page-38-0"></span>**7.1.13 Callouts**

…

…

prototypes:

from the module design.

⌈The *Exclusive areas* of the *BSW Module* shall only protect module internal

⌈If the *BSW Module* uses *Callout functions*, then it shall define the prototype of the

The file containing the implementation of the *Callout function* can include this header

**[SWS\_BSW\_00135]** Conventions for *Callout functions* prototype declaration ⌈The following convention shall be used for declaration of *Callout functions* 

39 of 86 Document ID 578: AUTOSAR\_SWS\_BSWGeneral - AUTOSAR confidential -

developer. The integrator needs the freedom to map these functions independently

Where MIP is the Module implementation prefix of the calling module, <CN> is the *Callout name*, which shall have the same spelling of the *Callout name*, including module reference, but written in upper case and <Cn> is the *Callout name,* using the

**[SWS\_BSW\_00136]** Memory section and memory class of *Callout functions* ⌈Each *Callout function* shall be mapped to its own memory section and memory class. These memory classes will then be mapped to the actually implemented

memory classes at integration time.⌋*(SRS\_BSW\_00463)*

#define COM\_START\_SEC\_SOMEMODULE\_SOMECALLOUT\_CODE

#define COM\_STOP\_SEC\_SOMEMODULE\_SOMECALLOUT\_CODE

*AUTOSAR Services* are located in the BSW, but have to interact with AUTOSAR Software Components above the RTE via ports, which realize *AUTOSAR Interfaces*.

Therefore, the RTE generator shall be able to read the interface description to

**[SWS\_BSW\_00040]** Define and document implemented AUTOSAR Interfaces ⌈If the *BSW Module* implements *AUTOSAR Services*, then the related *AUTOSAR Interfaces* shall be defined and documented as described in the specification of

Note that the *BSW Module Description Template* inherits the description classes from

The implementation of *Interrupt Service Routines* (*ISR*) is highly microcontroller

⌈If the *BSW Module* is classified as *Platform independent BSW Module*, it shall not

For more explanation on *Platform independent BSW Modules,* see the section [7.1.4](#page-31-1) -

dependent. See also chapter [7.1.4](#page-31-1) - [Platform independency and compiler](#page-31-1) 

**[SWS\_BSW\_00137]** ISR implementation is platform dependent

<span id="page-39-2"></span>**[SWS\_BSW\_00167]** Keep runtime of ISR as short as possible

implement interrupt service routines.⌋*(SRS\_BSW\_00164)*

[Platform independency and compiler abstraction.](#page-31-1)

FUNC(void, COM\_SOMEMODULE\_SOMECALLOUT\_CODE)

*Software Component Template* [\[9\]](#page-8-12) within the *BSW Module* 

For example:

#include "Com\_MemMap.h"

#include "Com\_MemMap.h"

<span id="page-39-0"></span>**7.1.14 AUTOSAR Interfaces**

generate the RTE properly.

*Description*.⌋*(SRS\_BSW\_00423)*

<span id="page-39-1"></span>the *Software Component Template*.

**7.1.15 Interrupt service routines**

[abstraction.](#page-31-1)

Somemodule\_SomeCallout (void);

40 of 86 Document ID 578: AUTOSAR\_SWS\_BSWGeneral - AUTOSAR confidential -

⌈The runtime of *Interrupt Service Routines* (ISR) and functions that are running in interrupt context should be kept short. This affects also, for instance, *Callback* 

Where an *ISR* is likely to take a long time, an *Operating System* task should be used

ISR functions are defined with a name and the category according to the AUTOSAR

⌈If the *BSW Module* implements *Interrupt service routines (*ISR), then these functions shall be defined and documented as described in the specification of *BSW Module Description Template* [\[4\]](#page-8-7) within the *BSW Module Description*.⌋*(SRS\_BSW\_00427)*

implementation shall at least support interrupt category CAT2.⌋*(SRS\_BSW\_00427)*

⌈If the *BSW Module* has implementation of *Interrupt Service Routines* (*ISR*) and a transition from an *ISR* to an *OS* task is needed, then this transition shall take place at

In the case of *CAT1 ISR* this shall be at the latest in the *MCAL layer*.

The definition of ISR categories CAT1 and CAT2 is available in [AUTOSAR General](#page-8-2)  [Requirements on Basic Software Modules](#page-8-2) [\[3\].](#page-8-2) For more information see also the

A *BSW Module* that handles interrupts shall be delivered partially or completely as source code so that it can be compiled to use CAT1 or CAT2 interrupts. See also

Example: A *BSW Module* from MCAL layer is delivered as object code. The interrupt handler could be written as a pair of small stubs (a CAT1 stub and a CAT2 stub) that are delivered as source code. During the module integration the code is compiled as

*functions* which are called from ISRs.

OS, see chapter [3.1.](#page-8-1)

called by interrupt routines.

⌋*(SRS\_BSW\_00164)*

[SWS\\_BSW\\_00043.](#page-21-0)

necessary – the main handler is called.

<span id="page-40-0"></span>**7.1.16 Restricted OS functionality access**

restrictions in the usage of OS services are necessary.

instead.⌋*(SRS\_BSW\_00325, SRS\_BSW\_00333)*

**[SWS\_BSW\_00041]** Define and document ISR routines

**[SWS\_BSW\_00065]** Support for interrupt category CAT2

the lowest level possible of the Basic Software:

⌈If the *BSW Module* implements *Interrupt service routines (*ISR), then the

The AUTOSAR architecture does not allow execution in interrupt context on application level. Considering this, special care is needed with nested functions

<span id="page-40-1"></span>**[SWS\_BSW\_00182]** The transition from ISR to OS task is restricted

In the case of *CAT2 ISR* this shall be at the latest in the RTE.

Specification of RTE [\[5\],](#page-8-10) chapter "Interrupt decoupling and notification".

41 of 86 Document ID 578: AUTOSAR\_SWS\_BSWGeneral - AUTOSAR confidential -

To avoid too much complexity in the OS integration of *BSW Modules*, some

**EcuM MCAL StbM Other** 

**[SWS\_BSW\_00138]** Restriction to usage of OS services

**OS Services RTE ,** 

Activate Task Terminate Task Chain Task Schedule GetTaskID GetTaskState

DisableAllInterrupts EnableAllInterrupts

GetResource ReleaseResource

GetActiveApplicationMode StartOS ShutdownOS

StartScheduleTable StopScheduleTable NextScheduleTable

SetScheduleTableAsync

GetApllicationID

IncrementCounter

TerminateApplication

SetEvent ClearEvent GetEvent WaitEvent GetAlarmBase GetAlarm SetRelAlarm SetAbsAlarm CancelAlarm

SuspendAllInterrupts ResumeAllInterrupts SuspendOSInterrupts ResumeOSInterrupts

the following table:

⌈The *BSW Module* implementation is only allowed to use OS services according to

**BSW Sched uler, BswM, CDD** 

42 of 86 Document ID 578: AUTOSAR\_SWS\_BSWGeneral - AUTOSAR confidential -

GetCounterValue GetElapsedCounterValue

SyncScheduleTable GetScheduleTableStatus

AUTOSAR CP R19-11

*BSW Modules*

**EcuM MCAL StbM Other** 

**OS Services RTE ,** 

AllowAccess GetApplicationState

GetNumberOfActivatedCores

ActivateTaskAsyn SetEventAsyn

The according services are described in AUTOSAR OS.

**[SWS\_BSW\_00179] Concurrent access to registers**

e.g. channel or group not configured/enabled

Complex Drivers. This is required for the following registers:

⌈All BSW modules with direct access to hardware registers shall tolerate concurrent access to these registers from other modules, especially from

- registers which are currently not used due to configuration reasons,

**Table 2: OS Services and associated permissions**

<span id="page-42-0"></span>**7.1.17 Access to hardware registers**

.⌋*(SRS\_BSW\_00429)*

ControlIdle

StartCore StartNonAutosarCore

ShutdownAllCores

GetSpinlock ReleaseSpinlock TryToGetSpinlock

ReadPeripheral8 ReadPeripheral16 ReadPeripheral32 WritePeripheral8 WritePeripheral16 WritePeripheral32 ModifyPeripheral8 ModifyPeripheral16 ModifyPeripheral32 DisableInterruptSource EnableInterruptSource ClearPendingInterrupt

**BSW Sched uler, BswM, CDD** 

GetCoreID

43 of 86 Document ID 578: AUTOSAR\_SWS\_BSWGeneral - AUTOSAR confidential -

AUTOSAR CP R19-11

*BSW Modules*

- common registers with fields or bits which are used widely,

- Protecting the read-modify-write access from interruption

**[SWS\_BSW\_00188] Access to "write-once" registers**

<span id="page-43-0"></span>started and the hardware does not allow reconfiguration.

**7.1.18.1 AUTOSAR Standard Types**

defines the type Std\_ReturnType

See also [SWS\\_BSW\\_00024.](#page-20-1)

**7.1.18.2 Platform Specific Types**

BSW modules shall tolerate concurrent access to HW registers using defensive

- Protecting the access to set of registers, which have to be modified together, from

- Memory mapped hardware registers in multi-master systems (multi-core systems,

configuration options to disable the functionalities that have access those register, or

In MCU, there should be a switch to disable the call to Mcu\_InitClock(), if the clock set-up is performed during the start-up code, before AUTOSAR platform is

All AUTOSAR standard types and constants are placed and organized in the

includes the *Platform Specific Types Header* (Platform\_Types.h)

includes the *Compiler Specific Language Extension Header* (Compiler.h)

*AUTOSAR Standard Types Header* (Std\_Types.h). This header:

 defines E\_OK and E\_NOT\_OK symbols and their values defines STD\_ON and STD\_OFF symbols and their values

- Memory mapped hardware registers are not assumed to be manipulated by the

- Using atomic (non-interruptible) instructions for read-modify-write access

systems with DMA) are assumed to be manipulated by one master only

non-maskable interrupt routines or non-maskable exception/trap routines

⌈If a MCAL driver initializes "write-once" registers, then the driver shall offer

e.g. interrupt mask, memory protection bits

behavior and the techniques like:

interruption⌋( *SRS\_BSW\_00451*)

have dependencies to them.⌋()

Note:

Example:

**7.1.18 Data types**

44 of 86 Document ID 578: AUTOSAR\_SWS\_BSWGeneral - AUTOSAR confidential -

Changing the microcontroller and or compiler shall only affect a limited number of files. Thus in AUTOSAR all integer type definitions of target and compiler specific scope are placed and organized in a single file, the *Platform Specific type header* 

The usage of native C-data types (char, int, short, long) is in general not

⌈The *BSW Module* shall not use native C data types. AUTOSAR Integer Data Types shall be used instead. These types are defined in the *Platform Specific Types Header*

The *Platform Specific Types Header* (Platform\_Types.h) is included through the

sint64 -9223372036854775808..9223372036854775807

2. Minimum size guaranteed, best type is chosen for specific platform (only

AUTOSAR Standard Types Header (Std\_Types.h). See [SWS\\_BSW\\_00024.](#page-20-1)

(Platform\_Types.h)*.*

See also the *Specification of Platform Types* [\[12\].](#page-8-13)

portable and reusable throughout different platforms.

**[SWS\_BSW\_00120]** Do not use native C data types

(Platform\_Types.h)⌋*(SRS\_BSW\_00304, SRS\_BSW\_00353)*

The following AUTOSAR Integer Data Types are available:

uint64 0..18446744073709551615

sint32 -2147483648..2147483647

allowed for module internal use, not for API parameters)

 uint8\_least At least uint8 uint16\_least At least uint16 uint32\_least At least uint32 sint8\_least At least sint8 sint16\_least At least sint16 sint32\_least At least sint32

**Data type Range**

**7.1.18.2.1AUTOSAR Integer Data Types**

1. Fixed size guaranteed:

(e.g. for loop counters).

32 bit platform.

**Data type Range** uint8 0..255 uint16 0..65535

uint32 0..4294967295

 sint8 -128..127 sint16 -32768..32767

45 of 86 Document ID 578: AUTOSAR\_SWS\_BSWGeneral - AUTOSAR confidential -

Example: Both uint8\_least and uint32\_least could be compiled as 32 bit on a

The data types with suffix \_least can be chosen if optimal performance is required

Hint: For integer variables without restricted value ranges the AUTOSAR integer

For simple logical values, for their checks and for API return values the AUTOSAR type boolean, defined in Platform\_Types.h, can be used. For usage with this

⌈The only allowed operations with variables from type boolean are: assignment,

Note: Compiler vendors that provide a boolean data type that cannot be disabled

/\* this automatically includes Platform\_Types.h: \*/

types defined in Platform\_Types.h should be used.

**[SWS\_BSW\_00142]** Allowed operations with boolean variables

return and test for equality, inequality and logical not with TRUE or

have to change their compiler (i.e. make it ANSI C compliant).

boolean Eep\_21\_LDExt\_Busy(void) {…}

if (Eep\_21\_LDExt\_Busy() == FALSE) {…}

<span id="page-45-0"></span>**7.1.19 Distributed execution on multi-partitioned systems**

entity that shall execute the call is located, or

type, the following values are also defined:

**7.1.18.2.2Boolean type**

FALSE = 0 TRUE = 1

FALSE.⌋*(SRS\_BSW\_00378)*

…

…

…

…

…

on multiple partitions, then either

strategy of the BSW vendor.

Example: API returns boolean value

/\* File Eep\_21\_LDExt.h: \*/

/\* File: calling module \*/

#include "Std\_Types.h"

46 of 86 Document ID 578: AUTOSAR\_SWS\_BSWGeneral - AUTOSAR confidential -

The AUTOSAR architecture supports the execution of BSW modules functionality on multiple partitions, possibly running on different cores. If a module provides services

1. the RTE transports the service call to the partition where the BSW module

2. the BSW module entity receives the call on the partition where it has been called and handles its execution autonomously (new in Release 4.1). That means, it can execute the call on the same partition, forward it to another partition or do a combination of both – depending on the implementation

**[SWS\_BSW\_00190] Same API on each partition**

**[SWS\_BSW\_00191] Multi-core safety**

shall be protected by exclusive areas.

**[SWS\_BSW\_00192] Reentrant function code**

implemented according to the level "concurrency safe".⌋()

shall be accessible. ⌋()

**7.2 Error Handling**

<span id="page-46-1"></span>during different life cycles.

**[SWS\_BSW\_00144]** Error classification

development errors [SRS\_BSW\_00337]

extended production errors [SRS\_BSW\_00466]

security event [SRS\_CryptoStack\_00122]

 runtime errors [SRS\_BSW\_00452] transient faults [SRS\_BSW\_00473] production errors [SRS\_BSW\_00458]

**7.2.1 Classification**

in six different types:

⌋

specifications.

⌈If a BSW module entity shall be accessible from multiple partitions (e.g. multiple cores), then it shall provide the same API on each partition where the module entity

⌈ If a BSW module entity shall be executable on multiple partitions (e.g. multiple

Note: "Concurrency safe" refers to the overall design of the BSW module entity that shall be executable in multiple partitions on different cores in parallel. If, for example, the module code in different partitions accesses the same data, then the shared data

⌈ If a BSW module entity is provided to SWCs and it shall be executable on multiple

This allows the usage of the same entry point in the code for a module function called from different partitions. The partition specific handling of the module function shall

partitions (e.g. multiple cores), then the module entity's function code shall be

<span id="page-46-0"></span>then be implemented by partition dependent branching within the module.

Particular errors are specified in Chapter 7 of the respective *BSW Module*

The following section forms the foundation for this. Above all, it specifies a

classification scheme consisting of five error types that may occur in *BSW modules*

⌈All errors, which may be detected and/or reported by a *BSW Module*, are classified

cores), then the whole module entity code shall be "concurrency safe".. ⌋()

47 of 86 Document ID 578: AUTOSAR\_SWS\_BSWGeneral - AUTOSAR confidential -

Development errors are mainly specified as software bugs which occur during the software development process, cf. SRS\_BSW\_00337 for the detailed specification.

For instance, the attempt to use uninitialized software is a typical development error.

particular behavior or implementation, SRS\_BSW\_00337 requires that development errors behave like assertions. Their appearance will abort the normal control flow of

The SWS shall list the development errors in its chapter 7 in accordance with the

⌈ The activation of *development errors* is done via an C pre-processor switch. The switch <Ma>DevErrorDetect shall activate or deactivate the detection of all

⌈ If the <Ma>DevErrorDetect switch is enabled API parameter checking is

enabled. The detailed description of the detected errors can be found in chapter 7.2

⌈The detection and reporting of *Development errors* shall be performed only if the

The detection of development errors is configurable. It enables extended debugging

configuration parameter for detection of *Development errors* is set.⌋

*Development errors* are reported to the *BSW module Det* (*Default Error Tracer*) through the interface Det\_ReportError, which also reflects the event-oriented character of this type. *Development errors* eventually happen and corresponding

Although the specification document of the module *Det* does not specify any

error monitors will immediately signal their occurrence.

execution by halting or resetting of the entire ECU.

<span id="page-47-0"></span>**7.2.2 Development errors**

**7.2.2.2 Documentation**

**7.2.2.3 Configuration**

*(SRS\_BSW\_00337)*.

classification of SRS\_BSW\_00337.

*development errors* of a module.⌋*()*

**[SWS\_BSW\_00201**] *Development error* type ⌈*Development error* values are of type *uint8.* ⌋*()*

**[SWS\_BSW\_00203]** API parameter checking

and chapter 8 of the respective module SWS.⌋ ()

capabilities for the according *BSW Module*.

afterwards ("deployment build").

<span id="page-47-1"></span>**[SWS\_BSW\_00042]** Detection of *Development errors*

**[SWS\_BSW\_00202]** Activation of *Development Errors*

**7.2.2.1 Synopsis**

48 of 86 Document ID 578: AUTOSAR\_SWS\_BSWGeneral - AUTOSAR confidential -

Example: The EEPROM driver provides internal checking of API parameters which is only activated for the first software integration test ("development build") and disabled

**[SWS\_BSW\_00235]** Default configuration value of *Development errors*

Example:

Example:

…

…

…

…

…

…

**7.2.2.4 Reporting**

any detected error shall be reported:

and reporting implementation.

configuration of error detection:

#include "Nm\_Cfg.h"

⌈ The detection and reporting of *Development errors* shall be configurable and the

default value of the configuration shall be that those error type is disabled.⌋ ()

The implementation code contains compiler switches, which implement the

#define NM\_DEV\_ERROR\_DETECT STD\_ON

#if ( NM\_DEV\_ERROR\_DETECT == STD\_ON )

Chapter 10 of the respective *BSW Module* specification.

#endif /\* NM\_DEV\_ERROR\_DETECT \*/

… /\* development errors to be detected \*/

types STD\_ON and STD\_OFF shall be used [\[SWS\\_BSW\\_00029\]](#page-33-1).

**[SWS\_BSW\_00045]** Report detected *Development errors* to *Det*

/\* File: Nm\_Cfg.h \*/ /\* Pre-compile configuration parameters for Network Manager \*/

/\* NM\_DEV\_ERROR\_DETECT \*/ /\* To activate (STD\_ON) or deactivate (STD\_OFF) detection of \*/ /\* development errors. \*/ /\* Satisfies BSW\_SWS\_042. \*/

/\* File: Nm.c \*/ /\* Network Manager implementation \*/

Note that for switching this configuration through compiler switches the standard

The configuration parameter for detection of *Development errors* is listed in the

If the detection of *Development errors* is active, then API parameter checking is

If the detection of *Development errors* is configured [see [SWS\\_BSW\\_00042\]](#page-47-1) than

found in chapter 7 and chapter 8 of the according *BSW Module specification*.

enabled [\[SWS\\_BSW\\_00049\]](#page-64-0). The detailed description of the detected errors can be

The implementation code is generated automatically by the supporting tool chain considering the configuration parameter for the detection of *Development errors*. If the detection is not configured, the generated code does not contain error detection

49 of 86 Document ID 578: AUTOSAR\_SWS\_BSWGeneral - AUTOSAR confidential -

⌈The *BSW Module* shall report detected *Development errors* to the *Default error tracer* (*Det*) using the service Det\_ReportError with its assigned module identifier

*Note that the reported development error values must be of type uint8, in order to* 

See chapter [7.2.2](#page-47-0) – ["Development errors"](#page-47-0) for more information about activation and deactivation of *Development error* detection. See the Specification of *De[t\[15\]](#page-9-2)* for

**[SWS\_BSW\_00243]**⌈ BSW Modules with enabled *development error* detection shall

raise the *development error* <MIP>\_E\_UNINIT when any function apart from the <Mip>\_GetVersionInfo, the <Mip>\_Init, and the schedule functions [see

*Runtime errors* are specified as systematic faults that do not necessarily affect the

For instance, wrong post-build configurations or wrongly assigned PDU-IDs are

particular case through the interface Det\_ReportRuntimeError. Just as development errors, *runtime errors* also eventually happen and cause the corresponding error monitors to signal their occurrence immediately.

the module *Dem* or the execution of short and reasonable actions.

Independent from any particular implementation, the service Det\_ReportRuntimeError always returns E\_OK to its caller.

Like development errors, runtime errors are reported to the *BSW module Det*, in this

Unlike development errors however, *runtime errors* shall not cause assertions, i.e., the control flow of execution will continue. Instead of that, an occurrence of a *runtime error* triggers the execution of a corresponding error handler. This error handler may be implemented as callout within the *Det* by an integrator of a particular ECU and may only include the storage of the corresponding error event to a memory, a call to

The *Det* module provides an optional callout interface to handle *runtime errors*. If it is configured, the service Det\_ReportRuntimeError shall call this callout function.

Monitors dedicated to detect runtime errors may stay in the deployment build

(see *List of BSW Modules* [\[1\]\]](#page-8-5)) to identify itself.⌋*( SRS\_BSW\_00337)*

<span id="page-49-0"></span>[SWS\\_BSW\\_00037\]](#page-37-3) are called for an un-initialized BSW Module.⌋ ()

*comply with the signature of* Det\_ReportError.

**7.2.3 Runtime errors**

overall system behavior.

typical causes for runtime errors.

**7.2.3.1 Synopsis**

(production code).

**7.2.3.2 Documentation**

more information about the service Det\_ReportError.

50 of 86 Document ID 578: AUTOSAR\_SWS\_BSWGeneral - AUTOSAR confidential -

The SWS shall list the runtime errors in its chapter 7 in accordance with the

*Runtime errors* can not be switched off (like *development errors*) via a configuration

If the *Det* implements the handling of *runtime errors* by a callout function, then the

⌈The *BSW Module* shall report detected *runtime errors* to the *Default error tracer*

Note that the reported *runtime error* values must be of type *uint8*, in order to comply

See chapter 7.2.3 "Runtime errors" activation and deactivation of Development error detection. See the Specification of *Det*[\[15\]](#page-9-2) for more information about the service

*Transient faults* are caused by dysfunctional hardware. They occur if thermal noise or particle radiation influences the functionality of the hardware and so the functionality of the software connected with it. That also means that transient errors may heal,

For instance, a CAN controller could go off-line due to a bit-flip in its control registers,

Det\_ReportTransientFault. Although a certain implementation is not stipulated, *SRS\_BSW\_00473* requires that transient faults will not cause to stop the control flow

Transient faults are reported to the module *Det* through the interface

particular callout function name of the *Det* must be configured by

DetReportRuntimeErrorCallout [ECUC\_Det\_00010].

**[SWS\_BSW\_00222]** Report detected *Runtime errors* to *Det*

(*Det*) using the service Det\_ReportRuntimeErrors.⌋()

with the signature of Det\_ReportRuntimeError.

because the cause for the fault may disappear, again.

Any detected *runtime error* shall be reported:

classification of SRS\_BSW\_00452.

**7.2.3.3 Configuration**

parameter.

**7.2.3.4 Reporting**

<span id="page-50-0"></span>Det\_ReportRuntimeError.

induced by particle radiation.

of execution of the software.

**7.2.4 Transient faults**

**7.2.4.1 Synopsis**

**[SWS\_BSW\_00219]** Runtime error type ⌈Runtime error values are of type *uint8.* ⌋*()*

51 of 86 Document ID 578: AUTOSAR\_SWS\_BSWGeneral - AUTOSAR confidential -

The handling of those *transient faults* may require use case dependent actions.

Therefore, it is most likely that particular error handlers are implemented as callouts by an integrator. In this case the service Det\_ReportTransientFault returns the

return value of the callout function, otherwise it returns immediately with E\_OK.

Monitors dedicated to detect *transient faults* must stay in the deployment build

The SWS shall list the transient faults in its chapter 7 in accordance with the

⌈The detection of transient faults cannot be switched off, unless the Module SWS describes configuration parameters or other conditions, which define the activation of

If the *Det* implements the handling of transient faults by a callout function, then the

⌈The BSW Module shall report detected transient faults to the Default error tracer

*Note that the reported runtime error values must be of type uint8, in order to comply* 

See chapter 7.2.4 "Transient faults" activation and deactivation of *Development error* detection. See the Specification of *Det*[\[15\]](#page-9-2) for more information about the service

particular callout function name of the Det must be configured by DetReportTransientFaultCallout[ECUC\_Det\_00011].

**[SWS\_BSW\_00225]**Report detected Transient faults to Det

(*Det*) using the service Det\_ReportTransientFaults.⌋()

*with the signature of* Det\_ReportTransientFaults.

**7.2.5 Extended production errors and production errors**

(production code).

**7.2.4.2 Documentation**

**7.2.4.3 Configuration**

certain transient faults*.* ⌋*()*

<span id="page-51-0"></span>Det\_ReportRuntimeError.

**7.2.5.1 Synopsis Production errors**

**7.2.4.4 Reporting**

classification of SRS\_BSW\_00473*.*

**[SWS\_BSW\_00223]**Transient faults type ⌈Transient faults values are of Type *uint8.* ⌋*()*

**[SWS\_BSW\_00224]** Detection of transient faults

52 of 86 Document ID 578: AUTOSAR\_SWS\_BSWGeneral - AUTOSAR confidential -

According to SRS\_BSW\_00458 *production errors* are caused by any hardware problems, e.g., aging, deterioration, total hardware failure, bad production quality, incorrect assembly, etc. These hardware problems qualify for being production errors, if at least one of the following criteria is met (cf. SRS\_BSW\_00458):

The error leads to an increase of emissions and must be detected to fulfill

 The error limits the capability of any other OBD relevant diagnostic monitor. The error requests limp-home reactions, e.g., to prevent further damage to the

The garage shall be pointed to the failed component for repair actions.

In addition, SRS\_BSW\_00458 and SRS\_BSW\_00472 require to avoid duplicate production errors which have the same root cause as failure. This means in first place that the specification of particular production errors need some wider scope

A particular *production error* is reported to the module *Dem* and may utilize all

to an entry into the primary event memory, a 'pass' may revoke this entry.

available features of it. In general, any 'fail' of a corresponding error monitor will lead

It is generally possible to combine distinct options of the *Dem* for a single *production error*. Thus, a particular *production error* may lead to an entry in the primary event memory and may trigger a dedicated callout routine that utilizes its states for

Extended production errors indicate, like production errors, hardware problems or

Unlike production errors, however, extended production errors are not "first-class citizens" which means either that they do not meet any criteria of SRS\_BSW\_00458 or that the error points to the same root cause as an already defined production error

to gain more information about the real cause of a corresponding production

However, the appearance of a 'fail' state of a specific extended *production error* must

It may be good practice to attach extended production errors to callback routines. It is then the responsibility of an ECU integrator to provide reasonable implementations. In this respect, the integrator still has every freedom, even to trigger an entry into the

not lead to an immediate entry into the primary event memory. Thus, extended *production errors* may utilze all features of the *Dem*, except the one to bind an error

 to come to "deduced entries into the event memories" as a result of the combination of various information representing a certain ECU state

applicable regulations.

than only the one of a specific BSW module.

deduced actions, at the same time.

[SRS\_BSW\_00472].

error

primary event memory.

**7.2.5.2 Synopsis Extended production errors**

misbehavior of the environment (cf. SRS\_BSW\_00466).

In this spirit, extended *production errors* may be utilized:

to an entry of the primary event memory directly.

*Extended production* errors are also reported to the module *Dem*.

hardware or customer perceivable properties.

53 of 86 Document ID 578: AUTOSAR\_SWS\_BSWGeneral - AUTOSAR confidential -

**7.2.5.3 Documentation**

**7.2.5.4 Configuration**

**7.2.5.5 Reporting**

*Dem* through Dem.h.

DemConf\_DemEventParameter\_

production errors are imported

Dem\_SetEventStatus is used:

interface of DEM shall be called:

Dem

**Representation of Symbolic Names**").

template. ⌋*()*

**[SWS\_BSW\_00204]** Documentation of (extended) production errors

appropriate documentation shall be provided according to the AUTOSAR SWS

⌈The detection of *production code errors* and extended *production errors* cannot be switched off, unless the Module SWS describes configuration parameters or other conditions, which define the activation of certain (extended) *production errors*. ⌋*()*

Event IDs of (extended) production errors are provided as symbolic name values by

The EventId symbols of production errors are the short name of the SericeNeeds

⌈For each *production error* and *extended production error*,

**[SWS\_BSW\_00205]** Detection of (extended) production errors

of the *BSW module* (through the *Dem* ECUC) prefixed with

configuration of the *Dem* module.⌋*(SRS\_BSW\_00409)*

See ecuc\_sws\_2108 (AUTOSAR\_TPS\_ECUConfiguration.pdf "**3.4.5.2** 

**[SWS\_BSW\_00143]** Values for Event IDs of production errors and extended

⌈Values for *Event IDs* of (extended) *production errors* are assigned externally by the

For reporting *production errors* and *extended production errors*, the *Dem* interface

**[SWS\_BSW\_00046]** Report production errors and extended production errors to

Dem\_SetEventStatus if this specific *production error* or *extended production error*

Note that the configuration of *production errors* and *extended production errors* is

⌈For reporting an (extended) production error state the following BSW specific

⌈The *BSW Module* shall report all detected *production errors* and *extended production errors* to the *Diagnostic Event Manager* (*Dem*) using the service

has been configured for this *BSW Module*.⌋(SRS\_BSW\_00339)

optional in the ECU Configuration of the *BSW Modules*.

Std\_ReturnType Dem\_SetEventStatus (

**[SWS\_BSW\_00066]** Report EventStatus to *Dem*

54 of 86 Document ID 578: AUTOSAR\_SWS\_BSWGeneral - AUTOSAR confidential -

Dem\_EventIdType EventId,

If an error event occurred EventStatus shall be equal to:

maturing by pre-debouncing EventStatus shall be equal to:

'DEM\_EVENT\_STATUS\_PREPASSED'.

predefined generic signal de-bouncing algorithms.

⌈<Mip>\_InitMonitorForEvent<EventName>.

otherwise at the next opportunity. ⌋()

'DEM\_EVENT\_STATUS\_FAILED'.

pre-debouncing EventStatus shall be equal to: 'DEM\_EVENT\_STATUS\_PREFAILED'.

)

reported.

modules.

[Note]

service

[Note]

of error monitors.

InitMonitorReason. ⌋()

⌋*(SRS\_BSW\_00339)*

Checks are not required to be cyclic.

Dem\_EventStatusType EventStatus

If the BSW modules has explicitly detected that the error is not present EventStatus shall be equal to: 'DEM\_EVENT\_STATUS\_PASSED'.

If an error event is not detected with sufficient precision and requires maturing by

If a failure free detection is not possible with sufficient precision and requires further

If a check is not possible (e.g., requires specific operating mode), no result shall be

The error state information could be reported either by a state change or when the state is checked (event or cyclic) depending upon the configuration of the error event.

Pre-de-bouncing is handled inside the *Diagnostic event manager* using AUTOSAR

The callback service <Mip>\_InitMonitorForEvent<EventName> is principally

specification document for the module *Diagnostic Event Manager* (*Dem*). This document only specifies extensions which matter for the correct functionality

<Mip>\_InitMonitorForEvent<EventName> to trigger the re-initialization of an

ControlDTCSettings. The re-initialization reason is passed by the parameter

⌈<Mip>\_InitMonitorForEvent<EventName>, the particular *BSW module* shall re-initialize the monitor functionality and report a new error status to the

*BSW module Dem* immediately, if the error status could be evaluated anytime,

**[SWS\_BSW\_00206]** Only event-based error monitors shall implement the callback

specified by the specification [Dem256] within Section 8.4.3.1.1 of the

The BSW module Dem calls an implemented callback service

**[SWS\_BSW\_00207]** On each trigger of the callback service

event-based error monitor depending on the EnableConditions or

Note: the return value of Dem\_SetEventStatus shall be ignored by the BSW

55 of 86 Document ID 578: AUTOSAR\_SWS\_BSWGeneral - AUTOSAR confidential -

**[SWS\_BSW\_00208]** If a particular BSW module implements a callback service ⌈<Mip>\_InitMonitorForEvent<EventName>, then the BSWMD shall specify a

> Error Event treated as "Real" Error

The timer function shall be provided (in this example) in the pre-de-bouncing library

t

According to SRS\_Crypto Stack\_00122 security events are triggered by security related BSW modules or SWCs and shall be recorded in a security event memory

the successful installation of a certificate.

These events qualify for being security events, if at least one of the following criteria

 The event indicates a successful execution of a security related function which shall be captured in a SEM for later analysis. An example of such an event is

 The event indicates a failed security check which shall be captured in a SEM for later analysis. An example for such an event is the failed MAC verification

A particular *security event* is reported to the module *Dem* and may utilize all available features of it. In general, any 'fail' of a corresponding error monitor will lead to an entry into the user defined memory dedicated to the SEM. A 'pass' may not revoke

**7.2.5.6 Example use case: Error is detected and notified**

20 40 60 80 100

**Starts Timer**

P P F F F

corresponding ServiceNeeds. ⌋()

Error Event

<span id="page-55-0"></span>of the *Diagnostic event manager*.

of a secured PDU.

**7.2.6 Security events**

**7.2.6.1 Synopsis**

(SEM).

**Dem Main Function**

P: DEM\_PASSED F: DEM\_FAILED

**Dem LibraryTimer .**

**Dem ReportError**

**BSW Module A**

0

are met:

this entry.

.

56 of 86 Document ID 578: AUTOSAR\_SWS\_BSWGeneral - AUTOSAR confidential -

**7.2.6.2 Documentation**

**7.2.6.3 Configuration**

**7.2.6.4 Reporting**

Dem.h.

of certain security events. ⌋*()*

DemConf\_DemEventParameter\_

*Module*.⌋(SRS\_BSW\_00339)

the *BSW Modules*.

shall be called:

**Representation of Symbolic Names**").

the AUTOSAR SWS template. ⌋*()*

**[SWS\_BSW\_00244]** Documentation of security events

**[SWS\_BSW\_00245]** Detection of security events

of the *BSW module* (through the *Dem* ECUC) prefixed with

configuration of the *Dem* module.⌋*(SRS\_BSW\_00409)*

Dem\_SetEventStatusWithMonitorData is used:

this specific *security event* has been configured for this *BSW* 

Dem\_EventIdType EventId,

Dem\_EventStatusType EventStatus, Dem\_MonitorDataType monitorData0,

**[SWS\_BSW\_00247]** Report security events to Dem

**[SWS\_BSW\_00248]** Report EventStatus to *Dem*

For reporting *security events*, the *Dem* interface

⌈For each *security event*, appropriate documentation shall be provided according to

⌈ The detection of security events is enabled by default, unless the SWS module describes configuration parameters or other conditions that define the (de)activation

Event IDs of security events are provided as symbolic name values by *Dem* through

The EventId symbols of security events are the short name of the ServiceNeeds

⌈The *BSW Module* shall report all detected *security events* to the *Diagnostic Event Manager* (*Dem*) using the service Dem\_SetEventStatusWithMonitorData if

Note that the configuration of *security events* is optional in the ECU Configuration of

⌈For reporting a security event state the following BSW specific interface of DEM

Std\_ReturnType Dem\_SetEventStatusWithMonitorData (

See **TPS\_ECUC\_02108** (AUTOSAR\_TPS\_ECUConfiguration.pdf "**2.4.5.2** 

**[SWS\_BSW\_00246]** Values for Event IDs of security events are imported ⌈Values for *Event IDs* of security events are assigned externally by the

57 of 86 Document ID 578: AUTOSAR\_SWS\_BSWGeneral - AUTOSAR confidential -

Dem\_MonitorDataType monitorData1

If a security event is not detected with sufficient precision and requires maturing by

If a check is not possible (e.g., requires specific operating mode), no result shall be

Note: the return value of Dem\_SetEventStatusWithMonitorData shall be ignored by

The error state information could be reported either by a state change or when the state is checked (event or cyclic) depending upon the configuration of the error event.

⌈If the *BSW Module* implementation defines additional errors, then these shall be described in the *BSW module* documentation. The error classification table shall be

⌈Symbolic Name Values shall be imported through the header of the *BSW module*

Symbolic Name Values in the implementation are using the short name of the Container in the ECUC prefixed with <ModuleAbbreviation>Conf\_ (of the producing module) and the short name of the EcucParamConfContainerDef

extended by implementation specific errors. ⌋ *(SRS\_BSW\_00337)*

If a security event occurred EventStatus shall be equal to:

'DEM\_EVENT\_STATUS\_FAILED'.

pre-debouncing EventStatus shall be equal to: 'DEM\_EVENT\_STATUS\_PREFAILED'.

)

reported.

⌋*(SRS\_BSW\_00339)*

the BSW modules.

<span id="page-57-0"></span>**7.2.7 Specific topics**

that provides the value.⌋

container [TPS\_ECUC\_02108].

event ID (14) and its symbol

module *Eep*:

Checks are not required to be cyclic.

**7.2.7.1 Implementation specific errors**

**[SWS\_BSW\_00073]** Implementation specific errors

**7.2.7.2 Handling of Symbolic Name Values**

**[SWS\_BSW\_00200]** Symbolic Name values

()

Dem.h is DemConf\_DemEventParameter\_<short-name>.

1. Example for **source code integration**:

58 of 86 Document ID 578: AUTOSAR\_SWS\_BSWGeneral - AUTOSAR confidential -

Example: For production errors, which are provided by the *Dem*, and are configured as *DemEventParameter* within the ECUC of the Dem, the #define provided through

The following two code integration examples show the utilization of a production code

(DemConf\_DemEventParameter\_EEP\_21\_LDEXT\_E\_COM\_FAILURE) for the

/\* File: Dem\_Cfg.h \*/

((Dem\_EventIdType) 14u)

#include "Dem.h"

/\* File: Eep\_21\_LDExt.c \*/

(void)Dem\_ SetEventStatus

2. Example for **object code integration**:

/\* File: Dem\_Cfg.h \*/

((Dem\_EventIdType) 14u)

object code delivery: \*/

#include "Dem.h"

/\* File: Eep\_21\_LDExt\_Lcfg.c Link-time configuration source

#include "Eep\_21\_LDExt\_Lcfg.h"

/\* File: Eep\_21\_LDExt\_Lcfg.h

#include "Eep\_21\_LDExt\_Lcfg.h"

DEM\_EVENT\_STATUS\_PREFAILED);

object code delivery: \*/

/\* File: Eep\_21\_LDExt.c

#include "Dem.h"

/\* DEM specifies the production code error ID: \*/

(DemConf\_DemEventParameter\_EEP\_21\_LDEXT\_E\_COM\_

/\* DEM specifies the production code error ID: \*/

DemConf\_DemEventParameter\_EEP\_21\_LDEXT\_E\_COM\_FAILURE

This file needs to be compiled and linked with the

const Dem\_EventIdType Eep\_21\_LDExt\_E\_Com\_Failure = DemConf\_DemEventParameter\_EEP\_21\_LDEXT\_E\_COM\_FAILURE;

This file needs to be compiled and linked with the

This file is delivered as object file. \*/

extern const Dem\_EventIdType Eep\_21\_LDExt\_E\_Com\_Failure;

FAILURE, DEM\_EVENT\_STATUS\_PREFAILED);

DemConf\_DemEventParameter\_EEP\_21\_LDEXT\_E\_COM\_FAILURE

…

…

…

…

…

…

…

…

…

#define

#define

59 of 86 Document ID 578: AUTOSAR\_SWS\_BSWGeneral - AUTOSAR confidential -

(void)Dem\_SetEventStatus ( Eep\_21\_LDExt\_E\_Com\_Failure,

*Meta data* of *PDU*s is supported by a large number of modules of the communication

abstracted by the layered architecture. The first supported *meta data* was the CAN ID

The meta data is transported by the *PduInfoType* structure via a separate pointer to a

(*MetaDataItemType*), lengths (*MetaDataItemLength*) and the ordering of meta data

⌈The sequence and position of *meta data* items within the byte array containing the *meta data* is given by the configuration of the *meta data* items and their length (*MetaDataItemLength*) in the *EcuC*. The ordering by length (*MetaDataItemLength*) ensures that no padding is required within the *meta data* (i.e., between different meta data items) allowing the *meta data* items to be densely packed within the *meta data*

A *PDU* has always an originating (producing) module, and a final (consuming) module, and possibly a number of intermediate (forwarding) modules. The layout of the *meta data* is fixed for a *PDU*. Therefore the originating module allocates the space for the complete *meta data* (i.e., for all *meta data* items), but each module along the chain of modules accessing the same *PDU* will only access the *meta data*

(*/EcuC/EcucConfigSet/EcucPduCollection/Pdu*) in a certain direction (the producing module) assembles the data of the *PDU*. It shall allocate space for the entire *meta data* defined for the *PDU*, even when it supports only a subset of the contained *meta* 

For example, *meta data* might by created by the *CanIf* as a CAN ID attached to an N-

ADDRESS\_EXTENSION\_8 from the CAN ID, and attaches them to an N-SDU, which is then forwarded (untouched) by the *PduR* and consumed by the *DCM*. When (due to wrong configuration) an ETHERNET\_MAC\_64 was attached to the N-PDU, it

would have been allocated by the *CanIf*, but neither initialized by *CanIf*, nor accessed

*data* items. Only the known subset of *meta data* items shall be initialized by the

PDU. This meta data is then consumed by the *CanTp*, which creates a

SOURCE\_ADDRESS\_16, a TARGET\_ADDRESS\_16, and an

byte array alongside the length of and a pointer to the payload of the PDU. The content of the meta data is defined by the *EcuC* description of the global *PDU*

(*/EcuC/EcucConfigSet/EcucPduCollection/Pdu*), which gives types

items (*MetaDataItem*) contained in the meta data of a certain *PDU*.

**[SWS\_BSW\_00239]** Order and Position of *Meta Data* Items

stack. It serves to transport information through the layers, that is in general

<span id="page-59-0"></span>**7.3 Meta Data Handling**

of *PDU*s related to *CanIf*.

array.⌋()

items known to them.

producing module.⌋()

by *CanTp*.

**[SWS\_BSW\_00240]** Allocation of *Meta Data* ⌈The first module that references a global *PDU*

60 of 86 Document ID 578: AUTOSAR\_SWS\_BSWGeneral - AUTOSAR confidential -

**[SWS\_BSW\_00241]** Alignment of *Meta Data*

**[SWS\_BSW\_00242]** Access to *Meta Data*

contained *meta data* items.⌋()

has to be 64 bit aligned.

be left untouched.⌋()

⌈To be able to access *meta data* items by casting to the proper base type (according to *MetaDataItemType*), the whole *meta data* array allocated by the producing module needs to be aligned according to the most stringent alignment requirements of all the

For example, the *meta data* array for *meta data* consisting of *meta data* items of type SOURCE\_ADDRESS\_16, ADDRESS\_EXTENSION\_8, and ETHERNET\_MAC\_64

⌈Each module that references a global *PDU* including *meta data* shall only access (read and/or write) the *meta data* items that it knows. Unknown *meta data* items shall

61 of 86 Document ID 578: AUTOSAR\_SWS\_BSWGeneral - AUTOSAR confidential -

Name of the imported type2

…

<span id="page-61-0"></span>**8 API specification**

defined using the following template:

<span id="page-61-1"></span>**8.1 Imported types** 

**8.2 Type definitions**

according to the following convention:

<Ma>\_<Tn>Type

 Eep\_LengthType Dio\_SignalType Nm\_StateType

**[SWS\_BSW\_00209]**⌈

*Constants of this type: (optional)*

*Name:* Name of type

*Range:* Range of legal

values

*Available via:* Header which defines this type.

*Description:* Informal description of the use of this type.

Predefined names of this type.

Examples:

62 of 86 Document ID 578: AUTOSAR\_SWS\_BSWGeneral - AUTOSAR confidential -

*Type:* Allowed entries: 'enumeration', 'structure', 'reference to' (pointer) a type, allowed

Meanings, units, etc..

AUTOSAR integer data types (SRS\_BSW\_00304)

A list with imported types and the according included header files is specified in chapter 8 of the according *BSW Module* specification. Imported type definitions are

Module name Header which defines these types. Name of the imported type1

Another Module name Header which defines this type. Name of the imported type.

⌈All data types defined by the *BSW Module*, except ConfigType, shall be labelled

Where <Ma> is the *Module abbreviation* [\(SWS\\_BSW\\_00101\)](#page-11-3) and <Tn> is the *Type* 

Note that Basic AUTOSAR types [SRS\_BSW\_00304] do not need to support the

The *BSW Module* type definitions are specified in chapter 8 of the according *BSW Module* specification. Type definitions are defined using the following template:

*Module Available via Imported Type*

<span id="page-61-2"></span>… … …

<span id="page-61-3"></span>**[SWS\_BSW\_00146]** Naming conventions for data types

naming convention defined in [\[SWS\\_BSW\\_00146\]](#page-61-3).

*name*, which shall be written in *camel case*.⌋*(SRS\_BSW\_00305)*

To avoid double and inconsistent definition of data types in both *BSW Module* and Software Components, common data types are defined in RTE Types header files.

The types from the service interface chapter are provided by Rte, and other module

**[SWS\_BSW\_00147]** Definition of data types used in *Standardized Interfaces* and

⌈Data types used in Standardized Interface and Standardized AUTOSAR Interface shall only be defined in *RTE Types* header file (Rte\_Type.h).⌋*(SRS\_BSW\_00447)*

The function definitions for this module are specified in chapter 8 of the according *BSW Module* specification. These functions are defined using the following template:

*Service ID [hex]:* This is the ID of service. Numbering starts for each BSW Module at 0x00. This ID is used as parameter for the error report API of *Default Error Tracer*

*Return value:* Range of legal values Description and the circumstances under which that value

which the value can be returned

is returned, and the values of configuration attributes in

Parameter 2 Description of parameter 2

Parameter 3 Description of parameter 3

⌋ ()

See also [SWS\\_BSW\\_00023.](#page-20-0)

types are provided by the module itself.

*Standardized AUTOSAR Interfaces* 

<span id="page-62-0"></span>**8.3 Function definitions**

*Service name:* Name of API call

*Parameters (inout):*

*Reentrancy:* Reentrant / Non Reentrant

*Description:* Short description of the API call

possible on single core systems.

Reentrancy terms and definitions:

<span id="page-62-1"></span>**8.3.1 General specification on API functions**

*Syntax:* Syntax of call including return type and parameters.

*Parameters (in):* Parameter 1 Description of parameter 1

*Parameters (out):* Parameter 4 Description of parameter 4

*Available via:* Header which makes the prototype of the API available.

*Sync/Async:* Behavior of this service (Synchronous / Asynchronous)

63 of 86 Document ID 578: AUTOSAR\_SWS\_BSWGeneral - AUTOSAR confidential -

possible, including preemption and parallel execution on multi core systems. **Reentrant:** Pseudo-concurrent execution (i.e. preemption) of this interface is

**Concurrency safe:** Unlimited concurrent execution of this interface is

 **Not reentrant:** Concurrent execution of this interface is not possible. **Conditionally reentrant:** Concurrent execution of this interface may be possible under certain conditions. These conditions are part of API

Please note that the implementation of a module entity shall be "concurrency safe" whenever its implemented entry is reentrant **and** the function is supposed to be

To avoid name clashes, all modules API functions have unique names. The *Module* 

Note that the *Module implementation prefix* includes additional information from *BSW Module* provider in case of BSW Driver modules. This information is also part of the

*implementation prefix* is part of API functions name, what also eases the code

⌈All input parameters which are passed as pointers shall use the type qualifier

specification.

Use dynamic stack variables

Com\_DeInit()

Shall be changed to

abstraction macro P2VAR.⌋()

Shall be changed to

For example:

For example:

executed on a multi-partitioned system.

Avoid use of static and global variables

modules API names [\(SWS\\_BSW\\_00102\)](#page-11-4).

For instance, the following API names are defined:

Can\_21\_Ext\_TransmitFrame()

**[SWS\_BSW\_00186]** Input Pointer Parameters

Std\_ReturnType <Mip>\_DoWithInputBuffer (

**[SWS\_BSW\_00187]** Input-Output Pointer parameters

Std\_ReturnType <Mip>\_DoWithInOutBuffer (

Eep\_21\_LDExt\_Init() /\* BSW Driver API \*/

"const". The compiler abstraction macro P2CONST must be use.⌋()

Std\_ReturnType <Mip>\_DoWithInputBuffer (void\* Buffer)

P2CONST(void,AUTOMATIC,<MIP>\_APPL\_DATA) )

Std\_ReturnType <Mip>\_DoWithInOutBuffer (uint8\* Buffer)

P2VAR(uint8,AUTOMATIC,<MIP>\_APPL\_DATA) )

⌈All INOUT / OUT parameters which are passed as pointers shall use the compiler

The following reentrancy techniques are suggested:

Guard static and global variables using blocking mechanisms

reading, as every API shows to which module it belongs.

64 of 86 Document ID 578: AUTOSAR\_SWS\_BSWGeneral - AUTOSAR confidential -

<span id="page-64-0"></span>**[SWS\_BSW\_00049]** Implement API parameter checking

enabled.⌋*(SRS\_BSW\_00323, SRS\_BSW\_00414)*

according BSW Module specifications.

raised.⌋ ()

retry is not supported.

 same vendor and same functionality and same hardware device

Or, optimized for source-code delivery:

Example:

specification.

**[SWS\_BSW\_00212]** NULL pointer checking

differentiate API calls through an instance index.

**[SWS\_BSW\_00047]** Implement index based API services

⌈If different instances of the *BSW Module* are characterized by:

then their API shall be accessed index based. ⌋*(SRS\_BSW\_00413)*

⌈If the detection of *Development errors* is active for this *BSW Module* (see [SWS\\_BSW\\_00042\)](#page-47-1), then parameter checking for all API services shall be

⌈ If the detection of development errors is active for this *BSW Module* (see

Details about API parameter checking and which results to a development error (e.g. NULL\_PTR) and which to a runtime error (e.g. PduId range) are available in the

[SWS\\_BSW\\_00042\)](#page-47-1), then pointer parameters shall be checked against NULL\_PTR unless NULL\_PTR is explicitly allowed as a valid pointer address value in the API parameter specification. The same also applies in case a structure address is passed for the structure's field(s).If such a violation is detected a development error shall be

Examples for legal NULL\_PTR parameters are the configuration pointers for precompile variants in the <Mip>\_Init functions, PduInfoPtr->SduDataPtr in CopyRxData and CopyTxData with SduLength set to zero, or the RetryInfoPtr in CopyTxData if

⌈Function pointers shall not be passed as API parameter.⌋*(SRS\_BSW\_00371)*

If different instances of the *BSW Module* are used, it may be necessary to

The [SWS\\_BSW\\_00149](#page-64-1) just satisfies the negative requirement *SRS\_BSW\_00371.*

<span id="page-64-1"></span>**[SWS\_BSW\_00149]** Do not pass function pointers as API parameter

65 of 86 Document ID 578: AUTOSAR\_SWS\_BSWGeneral - AUTOSAR confidential -

The *BSW Module* API is further specified in chapter 8 of the according *BSW Module*

MyFunction(uint8 MyIdx, MyType MyParameters, ... );

#define MyInstance(index, p) Function##index (p)

When the *BSW Module* needs to initialize variables and hardware resources, this is done in a separate *Initialization function*. This section contains general requirements

valid for all module specific implementations of an *Initialization function* service.

The *Initialization function* API name follows *SRS\_BSW\_00310* and has Init as

Not all *BSW Module* have an *Initialization function*. Refer to chapter 7 and 8 of the

To protect the system against faulty initialization of the ECU or parts of the BSW, the

⌈Only the *ECU State Manager* and *Basic Software Mode Manager* are allowed to call

parameters for the module. This selection is passed as argument to the function by *ECU State Manager* (*EcuM*) or by the *Basic Software Mode Manager* (*BswM*). See

[\(SWS\\_BSW\\_00049\)](#page-64-0), the *Configuration pointer* argument shall be checked with the

In the supportedConfigVariant VariantPostBuild or if multiple configuration

Thus the *Configuration pointer* shall be different from NULL\_PTR.

If these conditions are not satisfied, a *Development error* with type "Invalid configuration set selection" shall be reported to *Default Error Tracer* (*Det)*.

⌋*(SRS\_BSW\_00414, SRS\_BSW\_00400, SRS\_BSW\_00438)*

additional information about this error – for instance, the Error ID.

 In the supportedConfigVariants VariantPreCompile and VariantLinkTime if only one configuration variant set is used, the initialization function does not need nor evaluate the passed argument. Thus the *Configuration pointer* shall have

variant sets are used, the initialization function requires the passed argument.

The Initialization function is responsible to set the selection of configuration

**[SWS\_BSW\_00050]** Check parameters passed to *Initialization functions*

⌈If the parameter checking for the *Initialization function* is enabled

<span id="page-65-0"></span>**8.3.2 Initialization function**

CanIf\_Init()

also SWS\_BSW\_00058.

following conditions:

a NULL\_PTR value.

Eep\_21\_LDExt\_Init()

according *BSW Module* specification for further details.

usage of the *Initialization function* of a *BSW Module* is restricted.

**[SWS\_BSW\_00150]** Call to *Initialization functions* is restricted

*Initialization functions*.⌋*(SRS\_BSW\_00101, SRS\_BSW\_00467)*

*Service name*.

Examples:

66 of 86 Document ID 578: AUTOSAR\_SWS\_BSWGeneral - AUTOSAR confidential -

See chapter 7, Error classification, of the according *BSW Module* specification for

**[SWS\_BSW\_00071]** Module state after Initialization function

Dem or <Mip>\_GetVerisonInfo() is always possible. ⌋()

**[SWS\_BSW\_00231]** Multiple calls to *Initialization functions*

implementations of a *De-initialization function* service.

Note: This is used for *Development errors* detection

**[SWS\_BSW\_00230]** Call to *Initialization functions*

*function*. ⌋(*SRS\_BSW\_00450*)

<span id="page-66-0"></span>modules De-Initialization function.⌋()

**8.3.3 De-Initialization function**

as *Service name*.

Example:

groups.

⌈The state of a *BSW Module* shall be set accordingly at the end of *Initialization* 

⌈ After a reset/reboot the module *initialization function* shall be called before any other module function. There are some module specific exceptions, e.g. pre-Init in

⌈ The module *initialization function* shall not be called more than one time. The *initialization function* shall be called only after a reset/reboot or after a call of the

When the *BSW Module* needs to perform functionality during ECU shutdown, change to sleep and similar phases, this is in general done in a separate *De-initialization function*. This section contains general requirements valid for all module specific

The *De-initialization function* API name follows *SRS\_BSW\_00310* and has DeInit

The AUTOSAR COM modules function Com\_DeInit() stops all started *I-PDU*

the usage of the *De-Initialization function* of a *BSW Module* is restricted.

**[SWS\_BSW\_00152]** Call to *De-Initialization functions* is restricted

**[SWS\_BSW\_00072]** Module state after *De-Initialization function*

**[SWS\_BSW\_00233]** Multiple calls to De-Initialization functions

*De-Initialization functions*. ⌋*(SRS\_BSW\_00467)*

Note: This is used for Development errors detection

**[SWS\_BSW\_00232]** Call to De-Initialization functions

*Initialization function*.⌋(*SRS\_BSW\_00450*)

before (initialization function was called). ⌋*()*

module initialization function was called. ⌋*()*

To protect the system against faulty de-initialization of the ECU or parts of the BSW,

⌈Only the ECU State Manager and Basic Software Mode Manager are allowed to call

⌈The state of a *BSW Module* shall be set accordingly at the beginning of the *De-*

67 of 86 Document ID 578: AUTOSAR\_SWS\_BSWGeneral - AUTOSAR confidential -

⌈The module *De-Initialization function* shall not be called more than one time after the

⌈The module *De-Initialization function* shall be called only if the module was initialized

Not all *BSW Module* have a *De-Initialization function*. Refer to chapter 7 and 8 of the

This section contains general requirements valid for all module specific

**[SWS\_BSW\_00064]** Execution behavior of *Get Version Information*

**[SWS\_BSW\_00052]** Return result from *Get Version Information*

shall return the version information of this *BSW Module* with type Std\_VersionInfoType, imported from *Standard Types* header

Note that the parameter name is part of each BSW Module specification.

⌈*Get Version Information* function shall be executed synchronously to its call and

⌈*Get Version Information* function shall have only one parameter. This parameter

The returned version information has type Std\_VersionInfoType, which includes *Published information* from this module (see also [SWS\\_BSW\\_00059](#page-83-1) and [AUTOSAR](#page-8-13) 

**[SWS\_BSW\_00051]** Configuration parameter for enabling *Get Version Information*

⌈ The availability of the *Get Version Information API* is configurable at *Pre-compile time* for every single *BSW Module*. The configuration parameter name shall be

<span id="page-67-0"></span>according *BSW Module* specification for further details.

implementations of the *Get Version Information* service.

**8.3.4 Get Version Information**

shall be reentrant.⌋*(SRS\_BSW\_00407)*

(Std\_Types.h).⌋*(SRS\_BSW\_00407)*

[Specification of Standard Types](#page-8-13) [\[12\]\)](#page-8-13):

<Ma>VersionInfoApi

\*/

shall be used [\(SWS\\_BSW\\_00029\)](#page-33-1).

enabled \*/

/\* File: Eep\_21\_LDExt\_Cfg.h

Vendor specific version number

 Vendor Id Module Id

formed in the following way:

⌋*(SRS\_BSW\_00411)*

service

Example:

68 of 86 Document ID 578: AUTOSAR\_SWS\_BSWGeneral - AUTOSAR confidential -

Note that for switching this configuration, the standard types STD\_ON and STD\_OFF

#define EEP\_21\_LDEXT\_VERSION\_INFO\_API STD\_ON /\*API is

Note that if source code for both caller and callee of *Get Version Information* service

Note: If <Mip>\_GetVersionInfo is provided as a macro and a function is required,

⌈ The availability of an *API* to *Get Version Information* from a *BSW Module* shall be configurable and the default value of the configuration shall be that this *API* is not

⌈It shall be possible to call *Get Version Information* function at any time (e.g. before

The configuration of *Published information* [\(SWS\\_BSW\\_00059\)](#page-83-1) of this *BSW* 

Please refer to the according *BSW Module* specification for further implementation

<Mip>\_GetVersionInfo as a macro, defined in its *Implementation header* file.

*are* available, the *Implementation source* of the *BSW Module* may realize

the provided macro could additionally be wrapped by a function definition.

**[SWS\_BSW\_00236]** Default configuration value of *Get Version Information*

**[SWS\_BSW\_00164]** No restriction to Get Version Information calling context

the *Initialization function* is called). ⌋*(SRS\_BSW\_00407)*

*Module* affects the API return values.

available.⌋ **()**

API configuration:

details.

69 of 86 Document ID 578: AUTOSAR\_SWS\_BSWGeneral - AUTOSAR confidential -

<span id="page-69-0"></span>**8.4 Callback notifications**

API.⌋*(SRS\_BSW\_00440)*

void.⌋*(*SRS\_BSW\_00359*)*

specified in [SWS\\_BSW\\_00167.](#page-39-2)

SWS for the CAN Interface module.

*BSW Module* specification for further details.

invocation of the own *MainFunction*. ⌋ ()

fail, but this can happen, e.g. in partitioned systems

**[SWS\_BSW\_00173]** *Callback function* parameters

Callbacks are functions, which are used for notifications to other modules.

**[SWS\_BSW\_00180]** Signature of *Callback functions* of *AUTOSAR Services*

follow the signature provided by the *RTE* to invoke servers via RTE\_Call

then the return type of these functions shall avoid types other than

must be possible to forward the content of that data using a parameter.

⌈*Callback functions* are allowed to have parameters.⌋*(*SRS\_BSW\_00360*)*

Some *Callback functions* are called in interrupt context. According to

**[SWS\_BSW\_00172]** Avoid return types other than void in *Callback functions*

Callbacks, which are AUTOSAR Services, follow the signature expected by the RTE. In this case, the return value of these functions has the type Std\_ReturnType and the caller can assume, that always E\_OK is returned. *Callback functions* should never

⌈If the *BSW Module* provides *Callback functions* which are *AUTOSAR Services*, i.e. the function invocation is routed via *RTE*, then the signature of these functions shall

⌈If the *BSW Module* provides *Callback functions* which are not *AUTOSAR Services*,

If *Callback functions* do serve as simple triggers, no parameter is necessary to be passed. If additional data is to be passed to the caller within the callback scope, it

SRS\_BSW\_00333 the *BSW Module* specification contains the information, for each *Callback function*, if it is called in interrupt context or not. The implementation of *Callback functions* called in interrupt context must be kept as short as possible, as

Example: A callback from CAN Interface could be called from an ISR of the CAN driver. In this case, this information is part of the callback specification within the

The list of callbacks is specific for every *BSW Module*. Please refer to the respective

**[SWS\_BSW\_00218]** Usage of *Callback functions* of *AUTOSAR Services* ⌈ A *BSW Module* shall not call RTE interfaces (e.g. Rte\_Call) before the first

70 of 86 Document ID 578: AUTOSAR\_SWS\_BSWGeneral - AUTOSAR confidential -

Many *BSW Modules* have one or more *Scheduled Functions* (also called *Main* 

*processing functions)* that have to be called cyclically or upon an event (e.g. within an

*Scheduled functions* are directly called by Basic Software Scheduler. They have no return value and no parameter. Calling of *Scheduled functions* is restricted to the

The according *BSW Module* specification either defines one *Scheduled function* and handles all the processing internally or defines multiple *Scheduled functions* with appropriate module specific extensions. This depends on specific *BSW Module*

*Scheduled functions* are specified in chapter 8 of the corresponding *BSW Module*

*Service ID[hex]:* Number of service ID. This ID is used as parameter for the error report API of

⌈*Scheduled functions* of a *BSW Module* shall be named according to the following:

Where <Mip> is the *Module implementation prefix* [\(SWS\\_BSW\\_00102\)](#page-11-4) . The content between brackets shall be used only if the module defines more than one *Scheduled* 

*function,* where <Sd> is a module specific name extension given to every

b) Possible main processing functions of *Communication* module:

specification. These functions are defined using the following template:

*Syntax:* Syntax of call including return type and parameters.

**[SWS\_BSW\_00153]** Naming convention for *Scheduled functions*

a) Possible main processing function of *EEPROM* driver: void Eep\_21\_LDExt\_MainFunction(void)

void Com\_MainFunctionRouteSignals(void)

**[SWS\_BSW\_00154]** *Scheduled functions* have no parameters

*Default Error Tracer*. *Description:* Short description of the scheduled function

<Mip>\_MainFunction[\_<Sd>]

function.⌋*(SRS\_BSW\_00373, SRS\_BSW\_00347)*

void Com\_MainFunctionRx(void) void Com\_MainFunctionTx(void)

<span id="page-70-0"></span>**8.5 Scheduled functions**

*BSW Scheduler, see chapter [7.1.11.](#page-37-1)*

*Service name:* Name of API call

Examples (for illustration only):

is always void.⌋*(SRS\_BSW\_00373)*

requirements.

OS Task) and that do the main work of the module.

71 of 86 Document ID 578: AUTOSAR\_SWS\_BSWGeneral - AUTOSAR confidential -

⌈*Scheduled functions* shall have no parameters and no return value. Their return type

Description of the API

Description of the API

Note: Scheduled functions are typically not reentrant.

**[SWS\_BSW\_00156]** *Scheduled functions* do not enter a wait state

task are classified in the *Specification of Operating System* [\[8\].](#page-8-14)

*API function Available via Description*

*API function Available via Description*

prototype of the optional interface available.

interface available.

prototype of the mandatory

The list of optional interfaces is specific for every *BSW Module*. Please refer to the corresponding *BSW Module* specification. These interfaces are defined using the

Mip\_APIname Header which makes the

Mip\_APIname Header which makes the

<span id="page-71-3"></span>… … ...

<span id="page-71-2"></span>… … ...

⌈*Scheduled functions* shall not enter any wait state.⌋*(SRS\_BSW\_00424)*

they are not allowed to enter any wait state.

<span id="page-71-0"></span>documented, see also [SWS\\_BSW\\_00054.](#page-15-1)

<span id="page-71-1"></span>**8.6 Expected Interfaces**

**8.6.1 Mandatory Interfaces**

**8.6.2 Optional Interfaces**

**8.6.3 Configurable interfaces**

following template:

following template:

*Scheduled functions* must be able to be allocated to a basic task. Because of this,

Typically, basic tasks are more efficient then extended tasks. Extended and basic

The list of mandatory interfaces is specific for every *BSW Module*. Please refer to the corresponding *BSW Module* specification. These interfaces are defined using the

The scheduling strategy that is built inside the *BSW Modules* must be properly

72 of 86 Document ID 578: AUTOSAR\_SWS\_BSWGeneral - AUTOSAR confidential -

function is usually a callback function. The name of this kind of interfaces is not fixed

Please refer to the corresponding *BSW Module* specification. In this chapter, all interfaces are listed where the target function could be configured. The target

is returned, and the values of configuration attributes in

because they are configurable. These interfaces are defined using the following

Parameter 2 Description of parameter 2

Parameter 3 Description of parameter 3

*Service ID [hex]:* This is the ID of service. Numbering starts for each BSW Module at 0x00. This ID is used as parameter for the error report API of *Default Error Tracer*

*Return value:* Range of legal values Description and the circumstances under which that value

which the value can be returned

*Syntax:* Syntax of call including return type and parameters.

*Parameters (in):* Parameter 1 Description of parameter 1

*Parameters (out):* Parameter 4 Description of parameter 4

*Available via:* Header which makes the prototype of the API available.

*Sync/Async:* Behavior of this service (Synchronous / Asynchronous)

template:

*Parameters (inout):*

*Service name:* Name of API call

*Reentrancy:* Reentrant / Non Reentrant

*Description:* Short description of the API call

73 of 86 Document ID 578: AUTOSAR\_SWS\_BSWGeneral - AUTOSAR confidential -

<span id="page-73-0"></span>**8.7 Service Interfaces**

**[SWS\_BSW\_00238]** *ModeDeclarationGroups* definition in *BSWMD*

define a *synchronizedModeGroup* in their *SwcBswMapping* referencing: The *ModeDeclarationGroupPrototype* of the *providedModeGroup*

*ModeSwitchInferface* defined in its *SWCD*⌋ (*SRS\_BSW\_00334*)

The corresponding *ModeDeclarationGroupPrototype* of the

⌈ *AUTOSAR Service*, *ECU Abstraction* and *Complex Driver Components* that define a *ModeDeclarationGroupPrototype* as a *providedModeGroup* in their *BSWMD* shall

74 of 86 Document ID 578: AUTOSAR\_SWS\_BSWGeneral - AUTOSAR confidential -

<span id="page-74-0"></span>**9 Sequence diagrams**

Please refer to according *BSW Module* specification.

75 of 86 Document ID 578: AUTOSAR\_SWS\_BSWGeneral - AUTOSAR confidential -

<span id="page-75-0"></span>**10 Configuration specification**

<span id="page-75-2"></span>Configuration Specification document.

**10.1Introduction to configuration specification**

**10.1.1 Configuration and configuration parameters**

in use during system and ECU configuration.

Variants describe sets of configuration parameters.

**[SWS\_BSW\_00237]** *Configuration variants*

following *configuration variants* are provided:

realized at *"Pre-compile time"* only.

In one variant, a parameter can only be of one configuration class.

realized at either *"Pre-compile time"* or *"Link time"*.

⌈ Different use cases require different kinds of configurability. Therefore, the

specific configuration point in time.

**10.1.2 Variants**

 AUTOSAR Layered Software Architecture [\[2\]](#page-8-6) AUTOSAR ECU Configuration Specification

<span id="page-75-1"></span>This chapter complements chapter 10 of according *BSW Module* specification.

In addition to this section, it is highly recommended to read the documents:

The following is only a short survey of the topic and it will not replace the ECU

implementation of a *BSW Module*. This means that only generic or configurable module implementation can be adapted to the environment (software and hardware)

The configuration of parameters can be achieved at different times during the software process: before compile time, before link time or after build time. In the following, the term "configuration class" of a parameter is used in order to refer to a

<span id="page-75-3"></span>Different configuration classes will result in different implementations and design processes, as specified in this document and in the *BSW Module* own specification.

the AUTOSAR configuration metamodel in detail.

Configuration parameters define the variability of the generic parts of an

This document describes the AUTOSAR configuration methodology and

76 of 86 Document ID 578: AUTOSAR\_SWS\_BSWGeneral - AUTOSAR confidential -

VARIANT-PRE-COMPILE: Allows individual configuration parameters to be

VARIANT-LINK-TIME: Allows individual configuration parameters to be

 VARIANT-POST-BUILD: Allows individual configuration parameters to be realized at either *"Pre-compile time", "Link time"* or *"Post-build time"*.⌋ ()

<span id="page-76-0"></span>**10.1.3 Containers**

Containers hold a set of configuration parameters. This means: All configuration parameters are kept in containers.

number of instances of the contained parameters.

be instantiated for each memory block)

Section of included/referenced containers

*Container Name Identifies the container by a name, e.g.,* 

*CanDriverConfiguration Description Explains the intention and the content of the container .*

**10.1.4.2 Configuration parameter section:**

*Range Specifies the range (or* 

*Name Identifies the parameter by name.*

*mark it "--".*

*mark it "--".*

*Description Explains the intention of the configuration parameter.*

*possible values) of the parameter (e.g., [1..15], ON,OFF) if possible or* 

<span id="page-76-1"></span>**10.1.4 Configuration parameter tables**

Configuration parameter section

*SWS Item Requirement ID*

General section

**10.1.4.1 General section:**

*Post-Build Variant* 

*Configuration Parameters*

*Multiplicity*

Configuration parameters are clustered into a container whenever:

The tables for configuration parameters are divided in three sections:

 (sub-) containers can reference (sub-) containers. It is possible to assign a multiplicity to these references. The multiplicity then defines the possible

 The configuration parameters need to be instantiated (e.g., parameters of the memory block specification of the NVRAM manager – those parameters must

 The configuration parameters logically belong together (e.g., general parameters which are valid for the entire module NVRAM manager)

77 of 86 Document ID 578: AUTOSAR\_SWS\_BSWGeneral - AUTOSAR confidential -

*Type Specifies the type of the parameter (e.g., uint8..uint32) if possible or* 

*selectable configuration sets).*

*post-build selectable configuration sets).*

*Unit Specifies the unit of the parameter (e.g., ms) if possible or mark it "--"* 

*Describes the value(s) or ranges.*

 *True: This container may have different number of instances in different post-build variants (previously known as post-build* 

*instances in different post-build variants (previously known as* 

*False: This container may NOT have different number of* 

 *True: This parameter may have different number of instances in different post-build variants (previously known as post-build* 

*instances in different post-build variants (previously known as* 

*False: This parameter may NOT have different number of* 

*build variants (previously known as post-build selectable* 

*ECU : The parameter may be shared with other modules (i.e.* 

*Describes the scope of the referenced subcontainer if known or mark it as "- -". The scope describes the impact of the* 

*configuration parameter: Does the setting affect only one instance of the module (instance), all instances of this module (module), the ECU or a* 

*Describes the dependencies with respect to the* 

 *False: This parameter may NOT have different value in different post-build variants (previously known as post-build selectable* 

*<sup>1</sup> Reference to (a) variant(s).*

*<sup>2</sup> Reference to (a) variant(s).*

*<sup>3</sup> Reference to (a) variant(s).*

*<sup>4</sup> Reference to (a) variant(s).*

*<sup>5</sup> Reference to (a) variant(s).*

*<sup>6</sup> Reference to (a) variant(s).*

*selectable configuration sets).*

*Post-Build Variant Value True: This parameter may have different value in different post-*

*configuration sets).*

*configuration sets).*

*Pre-compile see*

*Link time see*

*Post Build see*

*Pre-compile see*

*Link time see*

*Post Build see*

*defined in*

*exported)*

*as "- -".*

**10.1.4.3 Section of included/referenced containers:**

*Container Name Multiplicity Scope / Dependency*

*Specifies the possible number of instances of the referenced container and its contained configuration parameters.*

*Possible values: <multiplicity> <min\_multiplicity.. max\_multiplicity>*

see the explanation for configuration class label: Pre-compile time

see the explanation for configuration class label: Post Build time

see the explanation for configuration class label: Post Build time

see the explanation for configuration class label: Pre-compile time

see the explanation for configuration class label: Link time

see the explanation for configuration class label: Link time

*Scope LOCAL : The parameter is applicable only for the module it is* 

*Dependency Describe the dependencies with respect to the scope if known ot mark it* 

*network.*

*Possible values of scope : instance, module, ECU, network>*

*scope if known or mark it as "- -".*

*post-build selectable configuration sets).*

*Post-Build Variant* 

*Multiplicity*

*Multiplicity* 

*Class*

 1

2

3

4

5

6

*Configuration Class*

*Value Configuration* 

*Included Containers*

*Reference to a valid (sub)container by its name, e.g. CanController*

78 of 86 Document ID 578: AUTOSAR\_SWS\_BSWGeneral - AUTOSAR confidential -

<span id="page-78-0"></span>**10.1.5 Configuration class labels**

*Label Description*

class *Link time* or not.

*Label Description*

class *Post Build* or not.

*Label Description*

<span id="page-78-2"></span>**10.2.1 Configuration files**

*Module* specification.

Example:

x

specification for each type of configuration class:

configuration class *Pre-compile time* or not.

implementation is required.

**10.2General configuration specification**

The configuration parameter section is complemented by a label with additional

**Pre-compile time:** Specifies whether the configuration parameter shall be of

x The configuration parameter shall be of configuration class *Pre-compile time*. -- The configuration parameter shall never be of configuration class *Pre-compile time*.

x The configuration parameter shall be of configuration class *Link time*. -- The configuration parameter shall never be of configuration class *Link time*.

**Link time:** Specifies whether the configuration parameter shall be of configuration

**Post Build:** Specifies whether the configuration parameter shall be of configuration

<span id="page-78-1"></span>-- The configuration parameter shall never be of configuration class *Post Build*.

See chapter [5.1](#page-11-1) for more information about the configuration file structure.

⌈Files holding configuration data for the *BSW Module* shall have a format that is

Configuration parameters' names are specified in chapter 10 of the according *BSW* 

**[SWS\_BSW\_00157]** Configuration files shall be human-readable

**10.2.2 Implementation names for configuration parameters**

*Name* EepNormalWriteBlockSize

<span id="page-78-3"></span>readable and understandable by human beings.⌋*(SRS\_BSW\_00160)*

The configuration parameter shall be of configuration class *Post Build* and no specific

79 of 86 Document ID 578: AUTOSAR\_SWS\_BSWGeneral - AUTOSAR confidential -

*Description* Number of bytes written within one job processing cycle in

{EEP\_NORMAL\_WRITE\_BLOCK\_SIZE}

normal mode. Implementation Type: Eep\_LengthType.

*Configuration parameter name specification*: It specifies the *Configuration parameter name* of this configuration parameter object in the *AUTOSAR Model*, for instance:

The same principles used for defining the names of implementation files and API

Note that according to [SWS\\_BSW\\_00126](#page-35-1) all *Configuration parameter names* shall

⌈The configuration parameters in pre-compile time are set before compilation starts. Thus, the related configuration must be done at source code level. Pre-compile time

configuration allows decoupling of the static configuration from implementation

All *Pre-compile time configuration* parameters are defined in the *Pre-compile time configuration source* (SWS\_BSW\_00012) or in the *Pre-compile time configuration* 

/\* File: CanTp\_Cfg.h \*/ /\* Pre-compile time configuration \*/

#define CANTP\_USE\_NORMAL\_ADDRESSING STD\_OFF #define CANTP\_USE\_NORMAL\_FIXED\_ADDRESSING STD\_OFF #define CANTP\_USE\_EXTENDED\_ADDRESSING STD\_ON

/\* File: CanTp.c \*/

#if (CANTP\_USE\_NORMAL\_ADDRESSING == STD\_OFF)

The separation of configuration dependent data at compile time furthermore

enhances flexibility, readability and reduces efforts for version management, as no

EepNormalWriteBlockSize.

functions also apply for the naming of parameters.

**10.2.3 Pre-compile time configuration**

#include "CanTp\_Cfg.h"

⌋(SRS\_BSW\_00397).

Example:

…

…

…

…

…

#endif

source code is affected.

*header* (SWS\_BSW\_00031).

<span id="page-79-0"></span>start with the *Module abbreviation* or its capitalized form.

**[SWS\_BSW\_00183]** Pre-Compile time configuration

80 of 86 Document ID 578: AUTOSAR\_SWS\_BSWGeneral - AUTOSAR confidential -

The usage of link time parameters allows configurable functionality in *BSW Modules* that are delivered as object code. This is common, for instance, for BSW drivers.

⌈The configuration of *BSW Modules* with link time parameters is achieved on object code basis in the stage after compiling and before linking⌋ (SRS\_BSW\_00398)*. See* 

⌈If the *BSW Module* depends on link-time configurable data at runtime, then it shall

use a read only reference (*Configuration pointer*) to an external configuration

All *Link time configuration* parameters are defined in the *Link time configuration source* [\(SWS\\_BSW\\_00014\)](#page-17-1) and declared in the *Link time configuration header*

Post-build time configuration mechanism allows configurable functionality of *BSW* 

⌈If the *BSW Module* has *Post-build time configuration* parameters, the post-build configuration data shall be defined in a structure: the *Post-build configuration data* 

**[SWS\_BSW\_00158]** Use of *Configuration pointers* to *Post-build configuration data* 

⌈The *Post-build configuration data structure* of each *BSW module* shall be pointed to by *Configuration pointers*. Only *EcuM* contains *Configuration pointers* to the *Postbuild configuration data structure* of post-build configurable modules which need to be initialized before the initialization of *BswM*. The rest of the *BSW modules* are

*Post-build configuration* data is located in a separate segment and can be loaded independently of the actual code [\[7\].](#page-8-4) This is the case, for instance, for loadable *CAN* configuration. To enable this independent loading of the configuration, the memory

**[SWS\_BSW\_00160]** Reference pointer to Post-build time configurable data ⌈If the *BSW Module* operates on post-build configuration data, then it shall use a reference (pointer) to an external configuration instance. This reference shall be provided via the *BSW module's* initialization function (i.e., <Mip>\_Init()) via a

**[SWS\_BSW\_00057]** Implement *Post-build configuration data structure*

initialized via configuration pointers by *BswM*.⌋*(SRS\_BSW\_00438)*

**[SWS\_BSW\_00056]** Configuration pointer to link-time configurable data

<span id="page-80-0"></span>**10.2.4 Link time configuration**

*also* [\[SWS\\_BSW\\_00117\]](#page-31-2).

instance.⌋*(SRS\_BSW\_00344)*

**10.2.5 Post-build time configuration**

*structure*.⌋*(SRS\_BSW\_00438)*

*structure* is restricted

*Modules* that are deployed as object code.

layout of these parameters must be known:

const-qualified function parameter.⌋*(SRS\_BSW\_00404)*

<span id="page-80-1"></span>(SWS\_BSW\_00033).

**[SWS\_BSW\_00184]** Link time configuration

81 of 86 Document ID 578: AUTOSAR\_SWS\_BSWGeneral - AUTOSAR confidential -

/\* File: ComM\_PBcfg.h \*/

/\* Type declaration of the Configuration Type \*/

/\* File: ComM\_PBcfg.c \*/

/\* File: ComM.h \*/

/\* Forward declaration: \*/ typedef struct ComM\_ConfigType\_Tag ComM\_ConfigType;

If the *Post-build configuration* is placed at a fixed memory location and if there are no *BSW modules* with a configuration using variations points which shall be resolved at post-build time (see section [10.3\)](#page-83-0) the references can be resolved as constant pointers. In that case a fixed pointer will be passed to the *BSW module*'s initialization

extern void ComM\_Init(const ComM\_ConfigType \*

All *Post-build time configuration* parameters are defined in the *Post-build time configuration source* [\(SWS\\_BSW\\_00015\)](#page-18-0) and declared in the *Post-build time* 

/\* post-build time configurable data \*/

const ComM\_ConfigType ComM\_Config =

function. Any indirections shall be kept as simple as possible.

**[SWS\_BSW\_00226]** Handling of different configuration variants

⌈ Regardless of the chosen pre-compile time, link time or post-build time

may either be bound at pre-compile time, link time or post-build time.⌋ ()

struct ComM\_ConfigType\_Tag {

#include <ComM.h>

#include <ComM\_PBcfg.h>

<span id="page-81-0"></span>*configuration header* (SWS\_BSW\_00035).

depending on the selected configuration variant.

**10.2.6 Configuration variants**

ComMConfigPtr);

Example:

…

… }; …

…

{ … }; …

…

…

82 of 86 Document ID 578: AUTOSAR\_SWS\_BSWGeneral - AUTOSAR confidential -

configuration of a BSW module, multiple configuration variants may exist in the same configuration which is indicated by different variation points. These variation points

Independent from the configuration classes (pre-compile, link, and post-build time), configuration variants enable the reuse of ECUs in different roles within the vehicle,

**[SWS\_BSW\_00227]** Generation of multiple configuration variants

**[SWS\_BSW\_00228]** Selection/binding of the configuration variant

typedef struct ComM\_ConfigType\_Tag {

generated and loaded into the ECU.⌋ ()

#include <ComM.h>

variant "VariantA" \*/

variant "VariantB" \*/

#include <ComM\_Cfg.h>

ComMConfigPtr);

SRS\_BSW\_00405)

Example:

…

… }; …

…

{ … };

{ … }; …

…

…

⌈ In case of variation points that are bound at post-build time the selection of a particular variant is possible without reprogramming the ECU. To this end several post-build time configuration sets (i.e., one for each configuration variant) are

these post-build time configuration variants shall be used. Based on the used

configuration variant for the particular BSW module.⌋ ( SRS\_BSW\_00400,

⌈ The EcuM will determine (via a call to EcuM\_DeterminePbConfiguration()) which of

configuration variant, the EcuM will then call the BSW modules' initialization functions (SWS\_BSW\_00050, SWS\_BSW\_00150) with a pointer to the appropriate post-build

/\* File: ComM\_PBcfg.h \*/

/\* File: ComM\_PBcfg.c \*/

/\* post-build time configurable data for predefined

/\* post-build time configurable data for predefined

/\* File: ComM.h \*/

/\* Forward declaration: \*/ typedef struct ComM\_ConfigType\_Tag ComM\_ConfigType;

extern void ComM\_Init(const ComM\_ConfigType \*

const ComM\_ConfigType ComM\_Config\_VariantA =

const ComM\_ConfigType ComM\_Config\_VariantB =

/\* Type declaration of the Configuration Type \*/

83 of 86 Document ID 578: AUTOSAR\_SWS\_BSWGeneral - AUTOSAR confidential -

*Published information* contains data defined by the implementer of the *BSW Module* that does not change when the module is adapted (i.e. configured) to the actual hardware and software environment. It contains version and manufacturer

This is necessary to provide unambiguous version identification for each *BSW Module* and enable version cross check as well as basic version retrieval facilities.

⌈The Published information of the BSW Module shall be provided within all header files by defining pre-processor directives (#define) and protect them against multiple

Where <PI> is the according *Published information element* name. The module shall provide definitions for the *Published information elements* listed in the table below. These definitions shall have values with range as specified in this table:

*Information element Type / Range Information element description*

<span id="page-83-0"></span>**10.3Published Information**

<MIP>\_<PI>

*Published information elements*

Thus, the module compatibility is always visible.

<span id="page-83-1"></span>**[SWS\_BSW\_00059]** Define *Published information elements*

definition. The preprocessor identifier is formed in the following way:

information.

84 of 86 Document ID 578: AUTOSAR\_SWS\_BSWGeneral - AUTOSAR confidential -

vendor list.

on.

specific.

specific.

vendor specific.

*Information element Type / Range Information element description* <MIP>\_VENDOR\_ID #define/uint16 Vendor ID (vendorId) of the

<MIP>\_MODULE\_ID #define/uint16 Module ID of this module, as defined

<MIP>\_AR\_RELEASE\_MAJOR\_VERSION #define/uint8 Major version number of AUTOSAR

<MIP>\_AR\_RELEASE\_MINOR\_VERSION #define/uint8 Minor version number of AUTOSAR

<MIP>\_SW\_MAJOR\_VERSION #define/uint8 Major version number of the vendor

<MIP>\_SW\_MINOR\_VERSION #define/uint8 Minor version number of the vendor

<MIP>\_SW\_PATCH\_VERSION #define/uint8 Patch level version number of the

The *Published information* is configured in the *BSW Module Description* [\[4\]](#page-8-7) for this module.⌋*(SRS\_BSW\_00402, SRS\_BSW\_00003, SRS\_BSW\_00379,* 

⌈The vendor identification shall be declared only in the following way, without any

The following example shows the declaration of *Published information* for the CAN

AUTOSAR Release 4.0.3. The module ID is obtained from BSW Modules List [\[1\].](#page-8-5)

module implementation version 1.2.3 of vendor 43 developed according to

/\* File: CanIf.h \*/

/\* Published information \*/

#define CANIF\_AR\_RELEASE\_MAJOR\_VERSION 0x04u

*SRS\_BSW\_00374, SRS\_BSW\_00318, SRS\_BSW\_00407)*

Where <vi> is the corresponding Vendor Id, as required in

#define CANIF\_MODULE\_ID 0x003Cu #define CANIF\_VENDOR\_ID 0x002Bu

cast, to allow verification in a pre-processor.

[\[SWS\\_BSW\\_00059\]](#page-83-1).⌋*(SRS\_BSW\_00374)*

Example:

…

#define <MIP>\_VENDOR\_ID <vi>

**[SWS\_BSW\_00161]** Restriction to declaration of vendor identification

<MIP>\_AR\_RELEASE\_REVISION\_VERSION #define/uint8 Revision version number of

*Published information elements*

85 of 86 Document ID 578: AUTOSAR\_SWS\_BSWGeneral - AUTOSAR confidential -

AUTOSAR CP R19-11

dedicated implementation of this module according to the AUTOSAR

release on which the appropriate implementation is based on.

release on which the appropriate implementation is based on.

AUTOSAR release on which the appropriate implementation is based

specific implementation of the module. The numbering is vendor

specific implementation of the module. The numbering is vendor

vendor specific implementation of the module. The numbering is

in the BSW Module List [\[1\].](#page-8-5)

#define CANIF\_AR\_RELEASE\_MINOR\_VERSION 0x00u #define CANIF\_AR\_RELEASE\_REVISION\_VERSION 0x03u

Note that the *Published information elements* <MIP>\_SW\_MAJOR\_VERSION, <MIP>\_SW\_MINOR\_VERSION and <MIP>\_SW\_PATCH\_VERSION are defined by

⌈The version numbers of successive *BSW Module* implementations shall be

Increasing a more significant digit of a version number resets all less

The <MIP>\_SW\_MINOR\_VERSION is incremented if the module is still

The <MIP>\_SW\_MAJOR\_VERSION is incremented if the module is not

The <MIP>\_SW\_PATCH\_VERSION is incremented if the module is still upwards

#define CANIF\_SW\_MAJOR\_VERSION 0x01u #define CANIF\_SW\_MINOR\_VERSION 0x02u #define CANIF\_SW\_PATCH\_VERSION 0x03u

**[SWS\_BSW\_00162]** Convention for version numbers

and downwards compatible (e.g. bug fixed)

<MIP>\_SW\_PATCH\_VERSION.⌋*(SRS\_BSW\_00321)*

downwards compatible (e.g. new functionality added)

compatible any more (e.g. existing API changed) The digit <MIP>\_SW\_MAJOR\_VERSION is more significant than <MIP>\_SW\_MINOR\_VERSION, which is more significant than

Take an *ADC* module implementation with version 1.14.2. Then:

Version 1.14.2 cannot be used instead of 1.15.4 or 2.0.0

 Version 1.14.2 may contain bugs which are corrected in 1.14.9 Version 1.14.2 can be used instead of 1.12.0, but not vice versa

Versions 1.14.2 and 1.14.9 are exchangeable.

enumerated according to the following rules:

significant digits.

software vendor.

Example:

86 of 86 Document ID 578: AUTOSAR\_SWS\_BSWGeneral - AUTOSAR confidential -