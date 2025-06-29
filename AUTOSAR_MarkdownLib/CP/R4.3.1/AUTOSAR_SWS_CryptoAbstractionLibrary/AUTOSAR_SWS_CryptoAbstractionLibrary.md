Editorial changes

Editorial changes

Editorial changes

added

corrected

Services for

added

improvements Editorial changes

Formal adaptations

Marked the document as obsolete

Missed configuration parameters

 Parameter description of Cpl\_<Primitive>\_xxx APIs

Error fixing and consistency

compression/decompression

CAL0707 and CAL0708\_Conf

types structures (e.g.

instead of key data

have been removed and the key

Cal\_AsymPrivateKeyType) now explicitly can contain a key handle

1 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

**Document Change History**

Abstraction Library

Document Title Specification of Crypto

**Date Release Changed by Description**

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

**Document Identification No** 438

**Document Status** Final **Part of AUTOSAR Release** 4.3.1

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2017-10-31 4.2.1 AUTOSAR

2017-03-31 4.1.3 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

Integration of key transport

Key derivation output lenght

 Remove descriptions that reference TRNGs Complete Configuration

specified through a parameter

services

parameters

Initial release

**Document Change History**

**Date Release Changed by Description**

Administration

Administration

2010-10-21 3.1.5 AUTOSAR

2009-12-04 3.1.4 AUTOSAR

2 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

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

3 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

10.2.37 CalKeyExchangeCalcPubVal [........................................................](#page-125-0) 126 10.2.38 [CalKeyExchangeCalcPubValConfig..............................................](#page-126-0) 127 10.2.39 CalKeyExchangeCalcSecret [.........................................................](#page-127-0) 128 10.2.40 [CalKeyExchangeCalcSecretConfig...............................................](#page-128-0) 129 10.2.41 CalSymKeyExtract [........................................................................](#page-129-0) 130 10.2.42 [CalSymKeyExtractConfig..............................................................](#page-130-0) 131 10.2.43 [CalAsymPublicKeyExtract.............................................................](#page-131-0) 132 10.2.44 [CalAsymPublicKeyExtractConfig](#page-132-0) .................................................. 133 10.2.45 CalAsymPrivateKeyExtract [...........................................................](#page-133-0) 134 10.2.46 [CalAsymPrivateKeyExtractConfig](#page-134-0) ................................................. 135 10.2.47 [CalSymKeyWrapAsym..................................................................](#page-135-0) 136 10.2.48 [CalSymKeyWrapAsymConfig........................................................](#page-136-0) 137 10.2.49 [CalSymKeyWrapSym....................................................................](#page-137-0) 138 10.2.50 CalSymKeyWrapSymConfig [.........................................................](#page-138-0) 139 10.2.51 CalAsymPrivateKeyWrapAsym [.....................................................](#page-139-0) 140 10.2.52 [CalAsymPrivateKeyWrapAsymConfig...........................................](#page-140-0) 141 10.2.53 [CalAsymPrivateKeyWrapSym.......................................................](#page-141-0) 142 10.2.54 [CalAsymPrivateKeyWrapSymConfig.............................................](#page-143-0) 144 10.3 [Published Information...............................................................................](#page-144-0) 145

11 [Not applicable requirements...........................................................................](#page-145-0) 146

6 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

<span id="page-6-0"></span>**1 Introduction and functional overview**

all software modules/components.

opportunity for future extensions.

This specification specifies the functionality, API and the configuration of the software library Crypto Abstraction Library (CAL) to satisfy the top-level requirements

The CAL shall provide synchronous services to enable a unique access to basic cryptographic functionalities for all software modules and software components. The functionality required by a software module/component can be different to the functionality required by other software modules/components. For this reason there shall be the possibility to configure the services provided by the CAL individually for

The construction of the CAL module follows a generic approach. Wherever a detailed specification of structures and interfaces would limit the scope of the usability of the CAL, interfaces and structures are defined in a generic way. This provides an

represented in the Crypto Requirements Specification (SRS) [CSM\_SRS].

7 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

<span id="page-7-0"></span>**2 Acronyms and abbreviations**

*Description:*

CAL / Cal Crypto Abstraction Library CPL / Cpl Cryptographic Primitive Library

*Abbreviation / Acronym:*

Acronyms and abbreviations which have a local scope and therefore are not

contained in the AUTOSAR glossary [\[10\]](#page-8-1), are listed in this chapter.

8 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

<span id="page-8-0"></span>**3 Related documentation**

<span id="page-8-5"></span>[1] List of Basic Software Modules AUTOSAR\_TR\_BSWModuleList.pdf

AUTOSAR\_SRS\_BSWGeneral.pdf

[6] Requirement on Libraries AUTOSAR\_SRS\_Libraries.pdf

AUTOSAR Glossary

[7] Specification of Standard Types AUTOSAR\_SWS\_StandardTypes.pdf

<span id="page-8-2"></span>AUTOSAR\_TR\_Glossary.pdf.pdf

[4] Specification of ECU Configuration AUTOSAR\_TPS\_ECUConfiguration.pdf

[5] Specification of C Implementation Rules AUTOSAR\_TR\_CImplementationRules.pdf

<span id="page-8-3"></span>[8] Requirements on Crypto Service Manager AUTOSAR\_SRS\_CryptoServiceManager.pdf

[9] Specification of Crypto Service Manager AUTOSAR\_SWS\_CryptoServiceManager.pdf

**3.2 Related standards and norms**

IEC 7498-1 The Basic Model, IEC Norm, 1994

[2] AUTOSAR Layered Software Architecture

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

<span id="page-8-4"></span>[3] General Requirements on Basic Software Modules

<span id="page-8-1"></span>**3.1 Input documents** 

9 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

<span id="page-9-0"></span>**4 Constraints and assumptions**

**4.2 Applicability to car domains**

This specification is obsolete and will be removed from the standard in an upcoming

<span id="page-9-1"></span>**4.1 Limitations**

<span id="page-9-2"></span>release.

n.a.

10 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

<span id="page-10-0"></span>**5 Dependencies to other modules**

to calculate the result of a cryptographic service.

The CAL module shall consist of the following parts: ⌋ ()

<span id="page-10-3"></span>modules. ⌋ (SRS\_BSW\_00007, SRS\_BSW\_00300)

The CAL module shall provide the following headers: ⌋ ()

that provides the function prototypes to access the CAL services. ⌋

provides the configuration parameters for the CAL module. ⌋ ()

⌈ The CAL shall be able to incorporate cryptographic library modules, which are implemented according to the cryptographic library requirement specification in

The incorporated cryptographic library modules provide the implementation of

⌈ The CAL shall use the interfaces of the incorporated cryptographic library modules

cryptographic routines, e.g. MD5, SHA-1, RSA, AES, Diffie-Hellman key-exchange,

⌈ The code file structure shall not be defined within this specification completely.

⌈ The code file structure shall contain one or more source files Cal\_<xxx>.c, that contain the entire parts of the CAL code. ⌋ (SRS\_BSW\_00007, SRS\_BSW\_00300)

Cpl\_<xxx>.c, that contain the entire code of the incorporated cryptographic library

⌈ The header file structure shall not be defined within this specification completely

⌈ The header file structure shall contain an application interface header file Cal.h,

⌈ The header file structure shall contain a configuration header Cal\_Cfg.h, that

⌈ The code file structure shall contain one or more conform source files

**[SWS\_Cal\_00001]** {OBSOLETE}

**[SWS\_Cal\_00506]** {OBSOLETE}

chapter [8.4.](#page-87-0) ⌋ ()

<span id="page-10-2"></span>**5.1 File structure**

**5.1.1 Code file structure**

**[SWS\_Cal\_00002]** {OBSOLETE}

**[ SWS\_Cal\_00006]** {OBSOLETE}

**[SWS\_Cal\_00534]** {OBSOLETE}

**5.1.2 Header file structure**

**[SWS\_Cal\_00535]** {OBSOLETE}

**[SWS\_Cal\_00005]** {OBSOLETE}

**[SWS\_Cal\_00003]** {OBSOLETE}

**[SWS\_Cal\_00004]** {OBSOLETE}

(SRS\_LIBS\_00005)

<span id="page-10-1"></span>etc. ⌋ ()

11 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

⌈ The header file structure shall contain a type header Cal\_Types.h, that provides

the types, particularly configuration types, for the CAL module. ⌋ ()

⌈ Each underlying cryptographic library module shall provide a header file

⌈ The Figure in SWS\_Cal\_00537 (CAL File Structure) shows the include file

**[SWS\_Cal\_00536]** {OBSOLETE}

**[SWS\_Cal\_00008]** {OBSOLETE}

structure, which shall be as follows: - Cal.h shall include Cal\_Types.h - Cal\_Types.h shall include Cal\_Cfg.h - Cal\_Types.h shall include Std\_Types.h.

- Cal\_<xxx>.c shall include Cpl\_<xxx>.h

- Cal\_<xxx>.c shall include Cal.h and Cal\_MemMap.h

- Cpl\_<xxx>.c shall include Cpl\_<xxx>.h ⌋ (SRS\_BSW\_00348)

Cpl\_<xxx>.h. ⌋ ()

12 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

**[SWS\_Cal\_00537]** {OBSOLETE} ⌈

**Cal \_<xxx>.c**

**Cpl \_<xxx>.c**

**Cpl \_<xxx>.h**

**Cal\_Cfg.h**

**Cal\_MemMap.h**

**Std\_Types .h**

**Cal\_Types .h**

**Cal.h**

⌋ (SRS\_BSW\_00301)

13 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

SWS\_Cal\_00006, SWS\_Cal\_00534

SWS\_Cal\_00006, SWS\_Cal\_00534

SWS\_Cal\_00074, SWS\_Cal\_00075, SWS\_Cal\_00079, SWS\_Cal\_00080, SWS\_Cal\_00082, SWS\_Cal\_00086, SWS\_Cal\_00087, SWS\_Cal\_00742,

SWS\_Cal\_00780

SWS\_Cal\_00060

SWS\_Cal\_00781

SWS\_Cal\_00781

SWS\_Cal\_00537

SWS\_Cal\_00740

SWS\_Cal\_00743

SWS\_Cal\_00741

SWS\_Cal\_00781

SWS\_Cal\_00781

SWS\_Cal\_00781

<span id="page-13-0"></span>**6 Requirements traceability**

SRS\_BSW\_00003 All software modules shall provide

SRS\_BSW\_00007 All Basic SW Modules written in C

SRS\_BSW\_00101 The Basic Software Module shall

SRS\_BSW\_00164 The Implementation of interrupt

SRS\_BSW\_00300 All AUTOSAR Basic Software

SRS\_BSW\_00301 All AUTOSAR Basic Software

SRS\_BSW\_00304 All AUTOSAR Basic Software

types

SRS\_BSW\_00306 AUTOSAR Basic Software

SRS\_BSW\_00307 Global variables naming convention

SRS\_BSW\_00308 AUTOSAR Basic Software

C file

SRS\_BSW\_00309 All AUTOSAR Basic Software

keyword

drivers or modules

unambiguous name

necessary information

information

SRS\_BSW\_00004 All Basic SW Modules shall

files

version and identification

perform a pre-processor check of the versions of all imported include

language shall conform to the MISRA C 2012 Standard.

be able to initialize variables and

service routines shall be done by the Operating System, complex

Modules shall be identified by an

Modules shall only import the

Modules shall use the following data types instead of native C data

Modules shall be compiler and

Modules shall not define global data in their header files, but in the

Modules shall indicate all global data with read-only purposes by explicitly assigning the const

platform independent

SRS\_BSW\_00305 Data types naming convention SWS\_Cal\_00069, SWS\_Cal\_00073,

hardware in a separate initialization function

**Requirement Description Satisfied by**

14 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

SWS\_Cal\_00008, SWS\_Cal\_00739

SWS\_Cal\_00781

SWS\_Cal\_00781

SWS\_Cal\_00740

SWS\_Cal\_00780

SWS\_Cal\_00705

SWS\_Cal\_00781

SWS\_Cal\_00781

SWS\_Cal\_00021

SWS\_Cal\_00027

SWS\_Cal\_00731

SWS\_Cal\_00005

SWS\_Cal\_00733

SWS\_Cal\_00016

SWS\_Cal\_00734

SWS\_Cal\_00063, SWS\_Cal\_00067

SRS\_BSW\_00314 All internal driver modules shall

SRS\_BSW\_00348 All AUTOSAR standard types and

header file

SRS\_BSW\_00358 The return type of init() functions

SRS\_BSW\_00378 AUTOSAR shall provide a boolean

SRS\_BSW\_00402 Each module shall provide version information

SRS\_BSW\_00407 Each BSW module shall provide a

implementation

SRS\_BSW\_00411 All AUTOSAR Basic Software

of the API

SRS\_LIBS\_00002 A library shall be operational

SRS\_LIBS\_00004 Using libraries shall not pass

SRS\_LIBS\_00005 Each library shall provide one

SRS\_LIBS\_00009 All library functions shall be reentrant

SRS\_LIBS\_00013 The error cases, resulting in the

SRS\_LIBS\_00015 It shall be possible to configure the

SRS\_LIBS\_00007 Using a library should be documented

SWS

application SW-Cs

through a port interface

header file with its public interface

check at runtime of the value of input parameters, shall be listed in

microcontroller so that the library code is shared between all callers

SRS\_LIBS\_00003 A library shall be operational until the shutdown

SRS\_BSW\_00467 The init / deinit services shall only

type

separate the interrupt frame definition from the service routine

SRS\_BSW\_00327 Error values naming convention SWS\_Cal\_00069

implemented by AUTOSAR Basic Software Modules shall be void

function to read out the version information of a dedicated module

Modules shall apply a naming rule for enabling/disabling the existence

SRS\_Csm\_00001 - SWS\_Cal\_00015 SRS\_Csm\_00004 - SWS\_Cal\_00030 SRS\_Csm\_00006 - SWS\_Cal\_00461 SRS\_Csm\_00030 - SWS\_Cal\_00023

be called by BswM or EcuM

before all BSW modules and

constants shall be placed and organized in a standard type

15 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

SWS\_Cal\_00736

SRS\_LIBS\_00018 A library function may only call library functions

16 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

<span id="page-16-0"></span>**7 Functional specification**

cryptographic services.

the calling function.

**7.2 General behavior**

**[SWS\_Cal\_00016]** {OBSOLETE}

**[SWS\_Cal\_00022]** {OBSOLETE}

**[SWS\_Cal\_00035]** {OBSOLETE}

**[SWS\_Cal\_00025]** {OBSOLETE}

Cal\_<Service>ConfigType . ⌋ () **[SWS\_Cal\_00026]** {OBSOLETE}

**[SWS\_Cal\_00028]** {OBSOLETE}

**[SWS\_Cal\_00029]** {OBSOLETE}

**[SWS\_Cal\_00030]** {OBSOLETE}

<sup>1</sup> CRY is defined by the Crypto Service Manager (see [\[8\]\)](#page-8-3)

cryptographic service. ⌋ ()

<span id="page-16-3"></span>synchronously. ⌋ ()

**7.2.1 Configuration**

Many CRY/CPL<sup>1</sup>

<span id="page-16-1"></span>**7.1 Basic architecture guidelines**

modules, from SWC or from Complex Drivers.

<span id="page-16-2"></span>building blocks should not be implemented more than once.

⌈ The CAL shall allow parallel access to different services. ⌋ ()

The AUTOSAR library CAL provides other BSW modules and application SWCs with

The CAL offers C functions that can be called from source code, i.e. from BSW

As the CAL is a library, it is not related to a special layer of the AUTOSAR Layered Software Architecture. The services of the CAL are always executed in the context of

cryptographic building blocks should be implemented as separate modules and be called from the CRY/CPL interfaces. This implies that the code for cryptographic

⌈ The CAL shall support reentrant access to all services. ⌋ (SRS\_LIBS\_00009)

⌈ The interface functions shall immediately compute the result, i.e they shall work

⌈ Each service configuration shall be realized as a constant structure of type

⌈ Each service configuration shall have a name which can be configured. ⌋ ()

⌈ It shall be possible to create arbitrary many service configurations for each

and allowed schemes and underlying cryptographic primitives. ⌋ ()

interfaces use the same cryptographic building blocks. Thus,

17 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

⌈ When creating a service configuration, it shall be possible to configure all available

⌈ It shall be checked during configuration that only valid service configurations are

⌈ The CAL shall not require initialization phase. A Library function may be called at the very first step of ECU initialization, e.g. even by the OS or EcuM, thus the library

⌈ The CAL shall not require a shutdown operation phase. ⌋ (SRS\_LIBS\_00003)

⌈ The implementation of those CAL services which expect arbitrary amounts of user

data (i.e. the hashing or encryption service) shall be based on the streaming approach with start, update and finish functions. The diagram in SWS\_Cal\_00024

shows the general design of such a CAL service. ⌋ (SRS\_Csm\_00030)

<span id="page-17-0"></span>chosen. ⌋ (SRS\_Csm\_00004)

**7.2.2.1 Initialization and shutdown**

shall be ready. ⌋ (SRS\_LIBS\_00002)

**[SWS\_Cal\_00021]** {OBSOLETE}

**[SWS\_Cal\_00027]** {OBSOLETE}

**7.2.2.2 Streaming Approach**

**[SWS\_Cal\_00023]** {OBSOLETE}

**7.2.2 Normal operation**

18 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

[SWS\_Cal\_00024] {OBSOLETE} ⌈

**[SWS\_Cal\_00728]** {OBSOLETE}

**[SWS\_Cal\_00729]** {OBSOLETE}

**[SWS\_Cal\_00046]** {OBSOLETE}

**[SWS\_Cal\_00047]** {OBSOLETE}

the context buffer, and return. ⌋ ()

configuration it receives. ⌋ ()

**7.2.2.2.1 Initialization**

be handled as simple function calls. ⌋ ()

between applications and the CAL module. ⌋ ()

All applications have to keep with the following rules:

⌋ ()

19 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

⌈ CAL services, which do not expect arbitrary amounts of user data, only have to provide an API Cal\_<Service>() (e.g. Cal\_RandomGenerate). These services shall

⌈ CAL services, which expect arbitrary amounts of user data, shall provide the APIs

Cal\_<Service>Start(), Cal\_<Service>Update() and Cal\_<Service>Finish(). The communication between applications and these CAL services shall follow a strict sequence of steps which is described below. This ensures a reliable communication

⌈ The application calls the Cal\_<Service>Start request, passing a valid service configuration to the start function. The start function shall check the validity of the

⌈ Cal\_<Service>Start shall configure the CAL immediately, set the status of the current service to active, store the status of the service and all necessary context in

The application provides the data necessary for the computation of the intended

⌈ The application calls the Cal\_<Service>Update request, passing data which is necessary for the computation of the service to the update function. The update

⌈ The CAL shall assume that the data provided to Cal\_<Service>Update will not

⌈ If the service has been initialized before, the update function shall immediately process the given data, set the status of the current service again to active, store the status of the service and all necessary context in the context buffer, and return the

⌈ The CAL shall allow the application to call the update function arbitrarily often. ⌋ ()

The application provides the result buffer necessary for the finishing of the

⌈ The application calls the Cal\_<Service>Finish request, passing the result buffer and optional data which is necessary for the finishing of the cryptographic service to the finish function. The finish function shall check whether the current service is

⌈ The CAL shall assume that the data provided to Cal\_<Service>Finish will not

⌈ If the service has been initialized before, the finish function shall immediately process the given data, finish the computation of the current cryptographic service, set the status of the service in the context buffer to idle, store the result of the service

in the result buffer, and return the status of the finishing. ⌋ ()

As the CAL is a library, it is not allowed to store any internal states.

function shall check whether the current service is already initialized. ⌋ ()

**7.2.2.2.2 Update**

**[SWS\_Cal\_00050]** {OBSOLETE}

**[SWS\_Cal\_00051]** {OBSOLETE}

**[SWS\_Cal\_00052]** {OBSOLETE}

**[SWS\_Cal\_00054]** {OBSOLETE}

computation of the intended service.

**[SWS\_Cal\_00056]** {OBSOLETE}

**[SWS\_Cal\_00057]** {OBSOLETE}

**7.2.2.3 Context of services**

change until it returns. ⌋ ()

status of the update. ⌋ ()

**7.2.2.2.3 Finish**

already initialized. ⌋ ()

change until it returns. ⌋ ()

**[SWS\_Cal\_00058]** 

service.

20 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

When calling a service of the CAL, the application has to provide a pointer to a

of the Start-, Update- and Finish-APIs belonging to one service request cycle.

The CAL part of the configuration tool shall generate a macro that contains the

⌈ The CAL module shall perform Inter Module Checks to avoid integration

The imported included files shall be checked by preprocessing directives. ⌋

where <MAB> is the module module abbreviation of the other (external) modules

<span id="page-20-1"></span>If the values are not identical to the expected values, an error shall be reported.

development code) the value of input parameters, especially cases where erroneous value can bring to fatal error or unpredictable result, if they have the values allowed by the function specification. All the error cases shall be listed in SWS and the

function should return a specified value (in SWS) that is not configurable. This value is dependant of the function and the error case so it is determined case by case. ⌋

⌈ The API parameters shall be checked in the order in which they are passed. ⌋ ()

⌈ If an error is detected, the desired service shall return with CAL\_E\_NOT\_OK. ⌋ ()

⌈ Functions of the CAL should check at runtime (both in production and

desired size of the context buffer for each service configuration. ⌋ ()

**[SWS\_Cal\_00730]** {OBSOLETE}

<span id="page-20-0"></span>types on the given platform.

**[SWS\_Cal\_00060]** {OBSOLETE}

**7.3 Version check**

of incompatible files.

(SRS\_BSW\_00004)

**7.4 Error detection** 

(SRS\_LIBS\_00013)

**[SWS\_Cal\_00063]** {OBSOLETE}

<span id="page-20-2"></span>**[SWS\_Cal\_00064]** {OBSOLETE}

<span id="page-20-3"></span>**[SWS\_Cal\_00488]** {OBSOLETE}

<span id="page-20-4"></span>**[SWS\_Cal\_00489]** {OBSOLETE}

selected service and on the selected CPL method.

The following version numbers shall be verified: < MAB >\_AR\_RELEASE\_MAJOR\_VERSION < MAB >\_AR\_RELEASE\_MINOR\_VERSION

which provide header files included by the CAL module.

buffer, in which the CAL can store all context and status information that is necessary to process the service. This context buffer has to be provided consistently to all calls

⌈ The size of the context buffer, that has to be provided by the caller, depends on the

All context buffers shall be aligned according to the maximum alignment of all scalar

21 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

Pointer is Nullpointer All APIs shall return

⌈ The following table specifies which errors shall be evaluated for each API call: ⌋ ()

*API call Error condition API return value*

initialized

initialized

service

service

method for selected

method for selected

selected service

**[SWS\_Cal\_00539]** {OBSOLETE} ⌈

Cal\_<Service>Update Service is not

Cal\_<Service>Finish Service is not

Cal\_<Service>Start Invalid cryptographic

Cal\_<Service> Invalid cryptographic

Cal\_MacGenerateStart Invalid key type for

All APIs that have a pointer as

parameter

Cal\_MacVerifyStart

Cal\_SymBlockEncryptStart Cal\_SymBlockDecryptStart Cal\_SymEncryptStart Cal\_SymDecryptStart Cal\_AsymEncryptStart Cal\_AsymDecryptStart

Cal\_KeyExchangeCalcPubVal Cal\_KeyExchangeCalcSecretStart

Cal\_AsymPrivateKeyWrapSymStart Cal\_AsymPrivateKeyWrapAsymStart Cal\_AsymPublicKeyExtractStart Cal\_SignatureGenerateStart Cal\_SignatureVerifyStart

Cal\_SymKeyWrapSymStart Cal\_SymKeyWrapAsymStart

**7.5 Error notification** 

**7.6 Using Library API**

<span id="page-21-1"></span>(SRS\_LIBS\_00013)

**[SWS\_Cal\_00067]** {OBSOLETE}

**[SWS\_Cal\_00731]** {OBSOLETE}

<span id="page-21-0"></span>⌋ ()

22 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

⌈ The functions of the CAL shall not call the DET in case of error. ⌋

AUTOSAR Release 4.3.1

CAL\_E\_NOT\_OK or

CAL\_E\_NOT\_OK

CAL\_E\_NOT\_OK

CAL\_E\_NOT\_OK

CAL\_E\_NOT\_OK

CAL\_E\_NOT\_OK

void resp.

⌈ CAL API can be directly called from BSW modules or SWC. No port definition is

⌈ Using a library shall be documented. If a BSW module or a SWC uses a Library, the developer shall add an Implementation-DependencyOnLibrary in the BSW/SWC

minVersion and maxVersion parameters correspond to the supplier version. In case of AUTOSAR library, these parameters may be left empty because a SWC or BSW module may rely on a library behaviour, not on a supplier implementation. However, the SWC or BSW modules shall be compatible with the AUTOSAR platform where

⌈ Due to memory restrictions the CAL Library and the underlying Crypto Library shall only provide those services and algorithms which are necessary for the applications running on the ECU. Therefore parts of the CAL Library have to be generated based on a configuration that describes which cryptographic methods are

⌈ The CAL shall be implemented in a way that the code can be shared among

⌈ Each AUTOSAR library Module implementation <library>\*.c shall include the

integer data types and/or the standard return, shall include the header file

compliant only with a platform. ⌋ (SRS\_BSW\_00304, SRS\_BSW\_00378)

⌈ Each AUTOSAR library Module implementation <library>\*.c, that uses AUTOSAR

⌈ All AUTOSAR library Modules should use the AUTOSAR data types (integers, boolean) instead of native C data types, unless this library is clearly identified to be

⌈ A library function shall not call any BSW modules functions. A library function can call other library functions. Because a library function shall be reentrant. But other

The statement #include "Cal.h" shall be placed by the developer or an

required. It is a pure function call. ⌋ (SRS\_LIBS\_00004)

application code generator but not by the RTE generator

**[SWS\_Cal\_00733]** {OBSOLETE}

<span id="page-22-0"></span>they are integrated. ⌋ (SRS\_LIBS\_00007)

necessary for the applications. ⌋ (SRS\_Csm\_00001)

callers in different memory partitions. ⌋ (SRS\_LIBS\_00015)

BSW modules functions may not be reentrant. ⌋ (SRS\_LIBS\_00018)

**7.7 Library implementation**

**[SWS\_Cal\_00015]** {OBSOLETE}

**[SWS\_Cal\_00734]** {OBSOLETE}

**[SWS\_Cal\_00736]** {OBSOLETE}

**[SWS\_Cal\_00738]** {OBSOLETE}

**[SWS\_Cal\_00739]** {OBSOLETE}

Std\_Types.h. ⌋ (SRS\_BSW\_00348)

**[SWS\_Cal\_00740]** {OBSOLETE}

header file MemMap.h. ⌋ ()

template.

23 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

**[SWS\_Cal\_00741]** {OBSOLETE}

platform. ⌋ (SRS\_BSW\_00306)

⌈ All AUTOSAR library Modules should avoid direct use of compiler and platform specific keyword, unless this library is clearly identified to be compliant only with a

24 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

succeeded / the result of the called function is

This return code shall be given as value "0"

provided buffer is too small to store the result

This return code shall be given as value "3".

entropy of the random number generator is

This return code shall be given as value "4".

result of the called function is "not ok". This return code shall be given as value "1".

<span id="page-24-0"></span>**8 API specification**

<span id="page-24-1"></span>**8.1 Imported types**

<span id="page-24-3"></span>**8.2 Type definitions**

**8.2.1.1 Cal\_ReturnType**

*Type:* Enumeration

*Name:* Cal\_ReturnType (obsolete)

*Description:* Enumeration of the return type of the CAL module

atp.Status=obsolete

*Name:* Cal\_ConfigIdType (obsolete)

within a service.

Range: 0..65535

**Tags:**

**Tags:**

**8.2.1.2 Cal\_ConfigIdType**

*Type:* uint16

**[SWS\_Cal\_00073]** ⌈

⌋ (SRS\_BSW\_00305, SRS\_BSW\_00327)

**8.2.1 API types**

**[SWS\_Cal\_00069]** ⌈

<span id="page-24-2"></span>()

**[SWS\_Cal\_00068]** {OBSOLETE}

25 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

*Description:* Identification of a CAL service configuration via a numeric identifier that is unique

The name of a CAL service configuration, i.e. the name of the container Cal\_<Service>Config, shall serve as a symbolic name for this parameter.

⌈ Only the standard AUTOSAR types provided by Std\_Types.h shall be imported. ⌋

*Range:* CAL\_E\_OK 0x00 The execution of the called function

"ok".

CAL\_E\_SMALL\_BUFFER 0x03 The service request failed because the

CAL\_E\_ENTROPY\_EXHAUSTION 0x04 The service request failed because the

CAL\_E\_NOT\_OK 0x01 The execution of the called function failed / the

of the service.

exhausted.

configuration.

to the function

atp.Status=obsolete

*Name:* Cal\_<Service>ConfigType (obsolete)

*Element:* Cal\_ConfigIdType ConfigId The numeric identifier of a

(<primitive parameter

(<primitive parameter

(<primitive parameter

(<primitive parameter

void \*PrimitiveConfigPtr A pointer to the configuration of

cryptographic primitives needed for the <Service> cryptographic service. It shall

Cal\_ReturnType (\*PrimitiveStartFct)

list>)

Cal\_ReturnType (\*PrimitiveUpdateFct)

list>)

Cal\_ReturnType (\*PrimitiveFinishFct)

list>)

list>)

*Description:* Data structure which shall encompass all information needed to specify the

furthermore contain information on the callback function.

**Tags:**

⌋ (SRS\_BSW\_00305)

**[SWS\_Cal\_00743]** ⌈

**8.2.1.4 Cal\_AlignType**

atp.Status=obsolete

Cal\_ReturnType (\*PrimitiveFct)

**8.2.1.3 Cal\_<Service>ConfigType**

⌋ (SRS\_BSW\_00305)

**[SWS\_Cal\_00074]** ⌈

*Type:* Structure

26 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

AUTOSAR Release 4.3.1

This element shall only exist if the service contains the function Cal\_<Service>Start. It is a pointer

This element shall only exist if the service contains the function Cal\_<Service>Update. It is a pointer to the function

This element shall only exist if the service contains the function Cal\_<Service>Finish. It is a pointer to the function Cpl\_<Primitive>Finish of the configured cryptographic primitive. For the "primitive parameter list"

This element shall only exist if the service contains the function Cal\_<Service>. It is a pointer to the function Cpl\_<Primitive> of the configured cryptographic primitive. For the "primitive parameter list"

Cpl\_<Primitive>Update of the configured cryptographic primitive. For the "primitive parameter list"

Cpl\_<Primitive>Start of the configured cryptographic primitive. For the "primitive parameter list"

see the description of Cpl\_<Primitive>Start.

see the description of Cpl\_<Primitive>Update.

see the description of Cpl\_<Primitive>Finish.

see the description of Cpl\_<Primitive>.

primitive

the underlying cryptographic

*Name:* Cal\_AlignType (obsolete)

*Size:* CAL\_<SERVICE>\_CONTEXT\_BUFFER\_SIZE

atp.Status=obsolete

*Name:* Cal\_<Service>CtxBufType (obsolete)

*Description:* Type definition of the context buffer of a service.

atp.Status=obsolete

*Name:* Cal\_VerifyResultType (obsolete)

atp.Status=obsolete

*Name:* Cal\_AsymPublicKeyType (obsolete)

*Description:* Structure for the public asymmetrical key.

[CAL\_ASYM\_PUB\_KEY\_MAX\_SIZE]

Cal\_AlignType

*Description:* Enumeration of the result type of verification operations.

scalar types on the given platform.

*Description:* A scalar type which has maximum alignment restrictions on the given platform. This value is configured by "CalMaxAlignScalarType".

<maxAlignScalarType> can be e.g. uint8, uint16 or uint32.

All context buffers shall be aligned according to the maximum alignment of all

CAL\_<SERVICE>\_CONTEXT\_BUFFER\_SIZE shall be chosen such that "CAL\_<SERVICE>\_CONTEXT\_BUFFER\_SIZE \* sizeof(Cal\_AlignType)" is

compared elements are identical.

compared elements are not identical. This return code shall be given as value "1".

CAL\_E\_VER\_NOT\_OK 0x01 The result of the verification is "false", i.e. the two

This return code shall be given as value "0"

the key stored in element 'data'

data This element contains the key data or a key handle.

greater or equal "Cal<Service>MaxCtxBufferByteSize".

*Range:* CAL\_E\_VER\_OK 0x00 The result of the verification is "true", i.e. the two

*Type:* <maxAlignScalarType>

**Tags:**

**8.2.1.5 Cal\_<Service>CtxBufType**

**Tags:**

**Tags:**

**8.2.1.7 Cal\_AsymPublicKeyType**

*Type:* Cal\_AlignType

**8.2.1.6 Cal\_VerifyResultType**

*Type:* Enumeration

*Kind:* Array

⌋ (SRS\_BSW\_00305)

**[SWS\_Cal\_00742]** ⌈

⌋ (SRS\_BSW\_00305)

**[SWS\_Cal\_00075]** ⌈

⌋ (SRS\_BSW\_00305)

**[SWS\_Cal\_00079]** ⌈

*Type:* Structure

27 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

CAL\_ASYM\_PUB\_KEY\_MAX\_SIZE shall be chosen such that

*Element:* uint32 length This element contains the length of

"CAL\_ASYM\_PUB\_KEY\_MAX\_SIZE \* sizeof(Cal\_AlignType)" is greater or equal to the

maximum of the configured values CalAsymEncryptMaxKeySize, CalSignatureVerifyMaxKeySize, CalAsymPublicKeyExtractMaxKeySize,

*Element:* uint32 length This element

CAL\_ASYM\_PRIV\_KEY\_MAX\_SIZE shall be chosen such that

CalAsymPrivateKeyWrapSymMaxPrivKeySize and CalAsymPrivateKeyWrapAsymMaxPrivKeySize.

the maximum of the configured values CalAsymDecryptMaxKeySize,

*Element:* uint32 length This element contains

CalSymBlockEncryptMaxKeySize, CalSymBlockDecryptMaxKeySize,

CalSymKeyExtractMaxKeySize, CalMacGenerateMaxKeySize, CalMacVerifyMaxKeySize, CalSymKeyWrapSymMaxSymKeySize,

CalSymKeyWrapAsymMaxSymKeySize and CalAsymPrivateKeyWrapSymMaxSymKeySize.

Cal\_AlignType[CAL\_SYM\_KEY\_MAX\_SIZE] data This element contains

CAL\_SYM\_KEY\_MAX\_SIZE shall be chosen such that "CAL\_SYM\_KEY\_MAX\_SIZE \* sizeof(Cal\_AlignType)" is greater or equal to the maximum of the configured values

CalSymEncryptMaxKeySize, CalSymDecryptMaxKeySize, CalKeyDeriveMaxKeySize,

CalSignatureGenerateMaxKeySize, CalAsymPrivateKeyExtractMaxKeySize,

Cal\_AlignType[CAL\_ASYM\_PRIV\_KEY\_MAX\_SIZE] data This element

"CAL\_ASYM\_PRIV\_KEY\_MAX\_SIZE \* sizeof(Cal\_AlignType)" is greater or equal to

CalSymKeyWrapAsymMaxPubKeySize and CalAsymPrivateKeyWrapAsymMaxPubKeySize.

**Tags:**

⌋ (SRS\_BSW\_00305)

**[SWS\_Cal\_00080]** ⌈

*Type:* Structure

atp.Status=obsolete

*Name:* Cal\_AsymPrivateKeyType (obsolete)

*Description:* Structure for the private asymmetrical key.

atp.Status=obsolete

*Name:* Cal\_SymKeyType (obsolete)

*Description:* Structure for the symmetrical key.

atp.Status=obsolete

**Tags:**

⌋ (SRS\_BSW\_00305)

**Tags:**

**8.2.1.9 Cal\_SymKeyType**

⌋ (SRS\_BSW\_00305)

**[SWS\_Cal\_00082]** ⌈

*Type:* Structure

**8.2.1.8 Cal\_AsymPrivateKeyType**

28 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

AUTOSAR Release 4.3.1

contains the length of the key stored in element 'data'

contains the key data or a key handle.

the length of the key stored in element 'data'

the key data or a key

handle.

**8.2.1.10 Cal\_KeyExchangeBaseType**

Cal\_AlignType

atp.Status=obsolete

**8.2.1.11 Cal\_KeyExchangePrivateType**

current user.

atp.Status=obsolete

**Tags:**

**[SWS\_Cal\_00478]** {OBSOLETE}

<span id="page-28-0"></span>⌋ (SRS\_BSW\_00305)

**8.3 API functions**

**Tags:**

⌋ (SRS\_BSW\_00305)

**[SWS\_Cal\_00087]** ⌈

*Type:* Structure

*Name:* Cal\_KeyExchangeBaseType (obsolete)

[CAL\_KEY\_EX\_BASE\_MAX\_SIZE]

*Name:* Cal\_KeyExchangePrivateType (obsolete)

*Description:* Structure with base type information of the key exchange protocol.

CalKeyExchangeCalcSecretMaxBaseTypeSize

CAL\_KEY\_EX\_BASE\_MAX\_SIZE shall be chosen such that

*Element:* uint32 length This element

*Description:* Structure with the private Information of the key exchange protocol only known to the

CAL\_KEY\_EX\_PRIV\_MAX\_SIZE shall be chosen such that

and CalKeyExchangeCalcSecretMaxPrivateTypeSize

⌈ As the CAL is a library, all functions have to be reentrant. ⌋ ()

Cal\_AlignType[CAL\_KEY\_EX\_PRIV\_MAX\_SIZE] data This element

"CAL\_KEY\_EX\_PRIV\_MAX\_SIZE \* sizeof(Cal\_AlignType)" is greater or equal to the maximum of the configured values CalKeyExchangeCalcPubValMaxPrivateTypeSize

*Element:* uint32 length This element contains the length of

"CAL\_KEY\_EX\_BASE\_MAX\_SIZE \* sizeof(Cal\_AlignType)" is greater or equal to the maximum of the configured values CalKeyExchangeCalcPubValMaxBaseTypeSize and

**[SWS\_Cal\_00086]** ⌈

*Type:* Structure

29 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

AUTOSAR Release 4.3.1

the key stored in element 'data'

contains the length of the key stored in element

contains the key data or a key handle.

'data'

data This element contains the key data or a key handle.

<span id="page-29-0"></span>**8.3.1 General interfaces**

**8.3.1.1 Cal\_GetVersionInfo**

*Service name:* Cal\_GetVersionInfo (obsolete) *Syntax:* void Cal\_GetVersionInfo(

)

None

**Tags:**

module. The version information includes:

*Description:* Returns the version information of this module.

atp.Status=obsolete

Std\_VersionInfoType\* versioninfo

*Parameters (out):* versioninfo Pointer to where to store the version information of this module.

⌈ The function Cal\_GetVersionInfo shall return the version information of this

⌈ If the provided 'versioninfo' is a NULL pointer, Cal\_GetVersionInfo shall return

A cryptographic hash function is a deterministic procedure that takes an arbitrary block of data and returns a fixed-size bit string, the hash value, such that an accidental or intentional change to the data will change the hash value. Main

properties of hash functions are that it is infeasible to find a message that has a given

<span id="page-29-1"></span>immediately without any further action and especially not write at NULL. ⌋ ()

- Vendor specific version numbers (SRS\_BSW\_00407). ⌋ ()

hash or to find two different messages with the same hash.

**[SWS\_Cal\_00705]** ⌈

*Service ID[hex]:* 0x3B

⌋ (SRS\_BSW\_00407)

- Module Id - Vendor Id

**8.3.2 Hash interface**

**8.3.2.1 Cal\_HashStart**

*Service name:* Cal\_HashStart (obsolete)

)

*Syntax:* Cal\_ReturnType Cal\_HashStart(

**[SWS\_Cal\_00089]** ⌈

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant *Parameters (in):* None

*Return value:* void none

**[SWS\_Cal\_00706]** {OBSOLETE}

**[SWS\_Cal\_00762]** {OBSOLETE}

30 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

Cal\_HashCtxBufType contextBuffer

Cal\_ConfigIdType cfgId,

*Parameters (in):* cfgId Holds the identifier of the CAL module configuration that has

*Parameters (out):* contextBuffer Holds the pointer to the buffer in which the context of this service can be stored.

*Description:* This function shall be used to initialize the hash service of the CAL module.

Regarding error detection, the requirements [SWS\\_Cal\\_00064,](#page-20-2) [SWS\\_Cal\\_00488](#page-20-3) and

*Return value:* Cal\_ReturnType CAL\_E\_OK: Request successful

this state in the context buffer.

[SWS\\_Cal\\_00489](#page-20-4) are applicable to the function Cal\_HashStart.

Cal\_ConfigIdType cfgId,

const uint8\* dataPtr, uint32 dataLength

*Return value:* Cal\_ReturnType CAL\_E\_OK: Request successful

with "CAL\_E\_NOT\_OK".

atp.Status=obsolete

function.

**Tags:**

Cal\_HashCtxBufType contextBuffer,

dataPtr Holds a pointer to the data to be hashed dataLength Contains the number of bytes to be hashed.

service can be stored.

*Description:* This function shall be used to feed the hash service with the input data.

atp.Status=obsolete

*Syntax:* Cal\_ReturnType Cal\_HashUpdate(

to be used during the hash value computation.

CAL\_E\_NOT\_OK: Request failed

The function shall initialize the context buffer given by "contextBuffer", call the function Cpl\_<Primitive>Start of the primitive which is identified by the "cfgId" and

cfgId Holds the identifier of the CAL module configuration that has to be used during the hash value computation.

contextBuffer Holds the pointer to the buffer in which the context of this

If the service state given by the context buffer is "idle", the function has to return

Otherwise, this function shall call the function Cpl\_<Primitive>Update of the primitive which is identified by the "cfgId", and return the value returned by that

CAL\_E\_NOT\_OK: Request failed

return the value returned by that function. If Cpl\_<Primitive>Start returned successfully, the function shall set the state of this service to "active", and store

*Service ID[hex]:* 0x03

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

None

**Tags:**

*Service name:* Cal\_HashUpdate (obsolete)

)

**8.3.2.2 Cal\_HashUpdate**

**[SWS\_Cal\_00094]** ⌈

*Service ID[hex]:* 0x04

*Parameters (out):* None

*Parameters (in):*

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

31 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

The hash computation is done by the underlying primitive.

Regarding error detection, the requirements [SWS\\_Cal\\_00064,](#page-20-2) [SWS\\_Cal\\_00488](#page-20-3) and

[SWS\\_Cal\\_00489](#page-20-4) are applicable to the function Cal\_HashUpdate.

Cal\_ConfigIdType cfgId,

uint32\* resultLengthPtr, boolean TruncationIsAllowed

uint8\* resultPtr,

Cal\_HashCtxBufType contextBuffer,

allowed or not.

cfgId Holds the identifier of the CAL module configuration that has to be used during the hash value computation.

TruncationIsAllowed This parameter states whether a truncation of the result is

contextBuffer Holds the pointer to the buffer in which the context of this

resultLengthPtr Holds a pointer to the memory location in which the length

of the buffer provided by resultPtr.

resultPtr Holds a pointer to the memory location which will hold the

computed value shall be stored.

CAL\_E\_NOT\_OK: Request failed

If the service state given by the context buffer is "idle", the function has to return

Otherwise, this function shall call the function Cpl\_<Primitive>Finish of the primitive which is identified by the "cfgId", and return the value returned by that function. If Cpl\_<Primitive>Finish returned successfully, the function shall set the

state of this service to "idle", and store this state in the context buffer.

On calling this function this parameter shall contain the size

result of the hash value computation. If the result does not fit into the given buffer, and truncation is allowed, the result

CAL\_E\_SMALL\_BUFFER: The provided buffer is too small

to store the result, and truncation was not allowed.

On returning from this function the actual length of the

TRUE: Truncation is allowed. FALSE: Truncation is not allowed.

service can be stored.

information is stored.

shall be truncated.

Cal\_ReturnType CAL\_E\_OK: Request successful

*Description:* This function shall be used to finish the hash service of the CAL module.

with "CAL\_E\_NOT\_OK".

atp.Status=obsolete

**Tags:**

**[SWS\_Cal\_00661]** {OBSOLETE}

⌋ ()

**8.3.2.3 Cal\_HashFinish**

*Service name:* Cal\_HashFinish (obsolete)

)

*Syntax:* Cal\_ReturnType Cal\_HashFinish(

**[SWS\_Cal\_00101]** ⌈

*Service ID[hex]:* 0x05

*Parameters (in):*

*Parameters (inout):*

*Parameters (out):*

*Return value:*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

32 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

⌈ The CAL shall check if the provided buffer is large enough to hold the result of the computation. If the provided buffer is too small and truncation is allowed, the result of

The hash computation is done by the underlying primitive.

the computation shall be truncated to the size of the provided buffer, and CAL\_E\_OK shall be returned. If the provided buffer is too small, and truncation is not allowed,

Regarding error detection, the requirements [SWS\\_Cal\\_00064,](#page-20-2) [SWS\\_Cal\\_00488](#page-20-3) and

A message authentication code (MAC) is a short piece of information used to authenticate a message. A MAC algorithm accepts as input a secret key and an arbitrary-length message to be authenticated, and outputs a MAC. The MAC value protects both a message's data integrity as well as its authenticity, by allowing verifiers (who also possess the secret key) to detect any changes to the message

CAL\_E\_SMALL\_BUFFER shall be returned. ⌋ ()

**8.3.3 MAC interface**

**[SWS\_Cal\_00108]** ⌈

*Service ID[hex]:* 0x06

*Parameters (in):*

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

**8.3.3.1 Cal\_MacGenerateStart**

)

None

module.

**Tags:**

*Service name:* Cal\_MacGenerateStart (obsolete)

*Syntax:* Cal\_ReturnType Cal\_MacGenerateStart(

*Return value:* Cal\_ReturnType CAL\_E\_OK: Request successful

this state in the context buffer.

[SWS\\_Cal\\_00489](#page-20-4) are applicable to the function Cal\_MacGenerateStart.

atp.Status=obsolete

Cal\_ConfigIdType cfgId,

const Cal\_SymKeyType\* keyPtr

Cal\_MacGenerateCtxBufType contextBuffer,

*Parameters (out):* contextBuffer Holds the pointer to the buffer in which the context of this service can be stored.

*Description:* This function shall be used to initialize the MAC generate service of the CAL

cfgId Holds the identifier of the CAL module configuration which has to be used during the MAC computation. keyPtr Holds a pointer to the key necessary for the MAC generation.

CAL\_E\_NOT\_OK: Request failed

The function shall initialize the context buffer given by "contextBuffer", call the function Cpl\_<Primitive>Start of the primitive which is identified by the "cfgId" and return the value returned by that function. If Cpl\_<Primitive>Start returned successfully, the function shall set the state of this service to "active", and store

content.

<span id="page-32-0"></span>[SWS\\_Cal\\_00489](#page-20-4) are applicable to the function Cal\_HashFinish.

33 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

Regarding error detection, the requirements [SWS\\_Cal\\_00064,](#page-20-2) [SWS\\_Cal\\_00488](#page-20-3) and

**8.3.3.2 Cal\_MacGenerateUpdate**

)

*Service name:* Cal\_MacGenerateUpdate (obsolete)

*Syntax:* Cal\_ReturnType Cal\_MacGenerateUpdate(

*Return value:* Cal\_ReturnType CAL\_E\_OK: Request successful

with "CAL\_E\_NOT\_OK".

atp.Status=obsolete

*Service name:* Cal\_MacGenerateFinish (obsolete)

*Syntax:* Cal\_ReturnType Cal\_MacGenerateFinish(

uint8\* resultPtr,

function.

**Tags:**

**8.3.3.3 Cal\_MacGenerateFinish**

)

**[SWS\_Cal\_00121]** ⌈

*Service ID[hex]:* 0x08

*Parameters (in):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

Cal\_ConfigIdType cfgId,

computed.

service can be stored.

*Description:* This function shall be used to feed the MAC generate service with the input data.

The MAC computation is done by the underlying primitive.

Regarding error detection, the requirements [SWS\\_Cal\\_00064,](#page-20-2) [SWS\\_Cal\\_00488](#page-20-3) and

Cal\_MacGenerateCtxBufType contextBuffer,

cfgId Holds the identifier of the CAL module configuration which

TruncationIsAllowed This parameter states whether a truncation of the result is

has to be used during the MAC computation.

[SWS\\_Cal\\_00489](#page-20-4) are applicable to the function Cal\_MacGenerateUpdate.

Cal\_ConfigIdType cfgId,

uint32\* resultLengthPtr, boolean TruncationIsAllowed

const uint8\* dataPtr, uint32 dataLength

Cal\_MacGenerateCtxBufType contextBuffer,

cfgId Holds the identifier of the CAL module configuration which has to be used during the MAC computation. dataPtr Holds a pointer to the data for which a MAC shall be computed. dataLength Contains the number of bytes for which the MAC shall be

contextBuffer Holds the pointer to the buffer in which the context of this

If the service state given by the context buffer is "idle", the function has to return

Otherwise, this function shall call the function Cpl\_<Primitive>Update of the primitive which is identified by the "cfgId", and return the value returned by that

CAL\_E\_NOT\_OK: Request failed

**[SWS\_Cal\_00114]** ⌈

*Service ID[hex]:* 0x07

*Parameters (out):* None

*Parameters (in):*

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

34 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

allowed or not.

On calling this function this parameter shall contain the size

On returning from this function the actual length of the

result of the MAC generation. If the result does not fit into the given buffer, and truncation is allowed, the result shall

CAL\_E\_SMALL\_BUFFER: The provided buffer is too small

to store the result, and truncation was not allowed.

TRUE: Truncation is allowed. FALSE: Truncation is not allowed.

service can be stored.

information is stored.

be truncated.

Cal\_ReturnType CAL\_E\_OK: Request successful

*Description:* This function shall be used to finish the MAC generation service.

computation is done by the underlying primitive.

⌈ The CAL shall check if the provided buffer is large enough to hold the result of the computation. If the provided buffer is too small and truncation is allowed, the result of the computation shall be truncated to the size of the provided buffer, and CAL\_E\_OK shall be returned. If the provided buffer is too small, and truncation is not allowed,

Regarding error detection, the requirements [SWS\\_Cal\\_00064,](#page-20-2) [SWS\\_Cal\\_00488](#page-20-3) and

Cal\_MacVerifyCtxBufType contextBuffer,

cfgId Holds the identifier of the CAL module configuration which has to be used during the MAC verification.

keyPtr Holds a pointer to the key necessary for the MAC

[SWS\\_Cal\\_00489](#page-20-4) are applicable to the function Cal\_MacGenerateFinish.

Cal\_ConfigIdType cfgId,

const Cal\_SymKeyType\* keyPtr

with "CAL\_E\_NOT\_OK".

atp.Status=obsolete

CAL\_E\_SMALL\_BUFFER shall be returned. ⌋ ()

*Service name:* Cal\_MacVerifyStart (obsolete)

)

*Syntax:* Cal\_ReturnType Cal\_MacVerifyStart(

**Tags:**

**[SWS\_Cal\_00662]** {OBSOLETE}

**8.3.3.4 Cal\_MacVerifyStart**

**[SWS\_Cal\_00128]** ⌈

*Service ID[hex]:* 0x09

*Parameters (in):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

contextBuffer Holds the pointer to the buffer in which the context of this

resultLengthPtr Holds a pointer to the memory location in which the length

of the buffer provided by resultPtr.

resultPtr Holds a pointer to the memory location which will hold the

CAL\_E\_NOT\_OK: Request failed

If the service state given by the context buffer is "idle", the function has to return

Otherwise, this function shall call the function Cpl\_<Primitive>Finish of the primitive which is identified by the "cfgId", and return the value returned by that function. If Cpl\_<Primitive>Finish returned successfully, the function shall set the state of this service to "idle", and store this state in the context buffer. The MAC

computed MAC shall be stored.

*Parameters (inout):*

*Parameters (out):*

*Return value:*

⌋ ()

35 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

verification.

*Parameters (inout):*

⌋ ()

None

**Tags:**

*Service name:* Cal\_MacVerifyUpdate (obsolete)

*Syntax:* Cal\_ReturnType Cal\_MacVerifyUpdate(

**8.3.3.5 Cal\_MacVerifyUpdate**

)

**[SWS\_Cal\_00134]** ⌈

*Service ID[hex]:* 0x0A

*Parameters (out):* None

*Parameters (in):*

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Parameters (out):* contextBuffer Holds the pointer to the buffer in which the context of this service can be stored.

*Description:* This function shall be used to initialize the MAC verify service of the CAL module.

Regarding error detection, the requirements [SWS\\_Cal\\_00064,](#page-20-2) [SWS\\_Cal\\_00488](#page-20-3) and

Cal\_MacVerifyCtxBufType contextBuffer,

cfgId Holds the identifier of the CAL module configuration which has to be used during the MAC verification. dataPtr Holds a pointer to the data for which a MAC shall be verified. dataLength Contains the number of bytes for which the MAC shall be

contextBuffer Holds the pointer to the buffer in which the context of this

If the service state given by the context buffer is "idle", the function has to return

The MAC computation is done by the underlying primitive.The MAC computation

Otherwise, this function shall call the function Cpl\_<Primitive>Update of the primitive which is identified by the "cfgId", and return the value returned by that

CAL\_E\_NOT\_OK: Request failed

CAL\_E\_NOT\_OK: Request failed

The function shall initialize the context buffer given by "contextBuffer", call the function Cpl\_<Primitive>Start of the primitive which is identified by the "cfgId" and

return the value returned by that function. If Cpl\_<Primitive>Start returned successfully, the function shall set the state of this service to "active", and store

*Return value:* Cal\_ReturnType CAL\_E\_OK: Request successful

this state in the context buffer.

[SWS\\_Cal\\_00489](#page-20-4) are applicable to the function Cal\_MacVerifyStart.

Cal\_ConfigIdType cfgId,

verified.

*Return value:* Cal\_ReturnType CAL\_E\_OK: Request successful

is done by the underlying primitive.

with "CAL\_E\_NOT\_OK".

atp.Status=obsolete

function.

**Tags:**

service can be stored.

*Description:* This function shall be used to feed the MAC verification service with the input data.

const uint8\* dataPtr, uint32 dataLength

atp.Status=obsolete

36 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

Regarding error detection, the requirements [SWS\\_Cal\\_00064,](#page-20-2) [SWS\\_Cal\\_00488](#page-20-3) and

Cal\_MacVerifyCtxBufType contextBuffer,

cfgId Holds the identifier of the CAL module configuration which has to be used during the MAC verification. MacPtr Holds a pointer to the memory location which will hold the

contextBuffer Holds the pointer to the buffer in which the context of this

result of the MAC verification.

CAL\_E\_NOT\_OK: Request failed

Otherwise, this function shall call the function Cpl\_<Primitive>Finish of the primitive which is identified by the "cfgId", and return the value returned by that function. If Cpl\_<Primitive>Finish returned successfully, the function shall set the state of this service to "idle", and store this state in the context buffer. The MAC computation is done by the underlying primitive.The MAC computation is done by

If the service state given by the context buffer is "idle", the function has to return

Cal\_VerifyResultType\* resultPtr

MAC to verify. MacLength Holds the length of the MAC to be verified.

*Parameters (out):* resultPtr Holds a pointer to the memory location which will hold the

service can be stored.

[SWS\\_Cal\\_00489](#page-20-4) are applicable to the function Cal\_MacVerifyUpdate.

Cal\_ConfigIdType cfgId,

const uint8\* MacPtr, uint32 MacLength,

*Return value:* Cal\_ReturnType CAL\_E\_OK: Request successful

with "CAL\_E\_NOT\_OK".

the underlying primitive.

atp.Status=obsolete

**Tags:**

**8.3.4 Random interface**

**[SWS\_Cal\_00149]** ⌈

**8.3.4.1 Cal\_RandomSeedStart**

*Description:* This function shall be used to finish the MAC verification service.

<span id="page-36-0"></span>[SWS\\_Cal\\_00489](#page-20-4) are applicable to the function Cal\_MacVerifyFinish.

**8.3.3.6 Cal\_MacVerifyFinish**

)

*Service name:* Cal\_MacVerifyFinish (obsolete)

*Syntax:* Cal\_ReturnType Cal\_MacVerifyFinish(

**[SWS\_Cal\_00141]** ⌈

*Service ID[hex]:* 0x0B

*Parameters (in):*

*Parameters (inout):*

⌋ ()

the seed.

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

37 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

Regarding error detection, the requirements [SWS\\_Cal\\_00064,](#page-20-2) [SWS\\_Cal\\_00488](#page-20-3) and

The random interface provides generation of random numbers. The randomness of pseudo random number generators can be increased by an appropriate selection of

*Service name:* Cal\_RandomSeedStart (obsolete)

)

None

module.

**Tags:**

**8.3.4.2 Cal\_RandomSeedUpdate**

)

**[SWS\_Cal\_00156]** ⌈

*Service ID[hex]:* 0x0D

*Parameters (out):* None

*Parameters (in):*

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Service ID[hex]:* 0x0C

*Parameters (in):*

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Syntax:* Cal\_ReturnType Cal\_RandomSeedStart(

*Return value:* Cal\_ReturnType CAL\_E\_OK: Request successful

this state in the context buffer.

[SWS\\_Cal\\_00489](#page-20-4) are applicable to the function Cal\_RandomSeedStart.

Cal\_ConfigIdType cfgId,

const uint8\* seedPtr, uint32 seedLength

atp.Status=obsolete

*Service name:* Cal\_RandomSeedUpdate (obsolete)

*Syntax:* Cal\_ReturnType Cal\_RandomSeedUpdate(

*Return value:* Cal\_ReturnType CAL\_E\_OK: Request successful

Cal\_ConfigIdType cfgId,

Cal\_RandomCtxBufType contextBuffer

generator.

*Parameters (out):* contextBuffer Holds the pointer to the buffer in which the context of this service can be stored.

*Description:* This function shall be used to initialize the random seed service of the CAL

Regarding error detection, the requirements [SWS\\_Cal\\_00064,](#page-20-2) [SWS\\_Cal\\_00488](#page-20-3) and

Cal\_RandomCtxBufType contextBuffer,

seedLength Contains the length of the seed in bytes.

can be stored.

cfgId Holds the identifier of the CAL module configuration which

CAL\_E\_NOT\_OK: Request failed

The function shall initialize the context buffer given by "contextBuffer", call the function Cpl\_<Primitive>Start of the primitive which is identified by the "cfgId" and

cfgId Holds the identifier of the CAL module configuration which has to

contextBuffer Holds the pointer to the buffer in which the context of this service

If the service state given by the context buffer is "idle", the function has to return

seedPtr Holds a pointer to the seed for the random number generator.

be used during the seeding of the random number generator.

return the value returned by that function. If Cpl\_<Primitive>Start returned successfully, the function shall set the state of this service to "active", and store

has to be used during the seeding of the random number

38 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

*Description:* This function shall be used to feed a seed to the random number generator.

CAL\_E\_NOT\_OK: Request failed

Otherwise, this function shall call the function Cpl\_<Primitive>Update of the primitive which is identified by the "cfgId", and return the value returned by that

Regarding error detection, the requirements [SWS\\_Cal\\_00064,](#page-20-2) [SWS\\_Cal\\_00488](#page-20-3) and

Cal\_RandomCtxBufType contextBuffer

generator.

service can be stored

[SWS\\_Cal\\_00489](#page-20-4) are applicable to the function Cal\_RandomSeedUpdate.

Cal\_ConfigIdType cfgId,

The seeding of the random number generator is done by the underlying primitive.

cfgId Holds the identifier of the CAL module configuration which

contextBuffer Holds the pointer to the buffer in which the context of this

CAL\_E\_NOT\_OK: Request failed

Otherwise, this function shall call the function Cpl\_<Primitive>Finish of the primitive which is identified by the "cfgId", and return the value returned by that function. If Cpl\_<Primitive>Finish returned successfully, the function shall set the state of this service to "idle", and store this state in the context buffer. The seeding

of the random number generator is done by the underlying primitive

Regarding error detection, the requirements [SWS\\_Cal\\_00064,](#page-20-2) [SWS\\_Cal\\_00488](#page-20-3) and

[SWS\\_Cal\\_00489](#page-20-4) are applicable to the function Cal\_RandomSeedFinish.

Cal\_ConfigIdType cfgId,

uint8\* resultPtr, uint32 resultLength

If the service state given by the context buffer is "idle", the function has to return

has to be used during the seeding of the random number

with "CAL\_E\_NOT\_OK".

atp.Status=obsolete

*Service name:* Cal\_RandomSeedFinish (obsolete)

*Syntax:* Cal\_ReturnType Cal\_RandomSeedFinish(

*Return value:* Cal\_ReturnType CAL\_E\_OK: Request successful

with "CAL\_E\_NOT\_OK".

atp.Status=obsolete

**Tags:**

*Service name:* Cal\_RandomGenerate (obsolete)

*Syntax:* Cal\_ReturnType Cal\_RandomGenerate(

**8.3.4.4 Cal\_RandomGenerate**

**[SWS\_Cal\_00543]** ⌈

*Description:* This function shall be used to finish the random seed service.

function.

**Tags:**

**8.3.4.3 Cal\_RandomSeedFinish**

)

**[SWS\_Cal\_00163]** ⌈

*Service ID[hex]:* 0x0E

*Parameters (out):* None

*Parameters (in):*

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

⌋ ()

39 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

Cal\_RandomCtxBufType contextBuffer,

cfgId Holds the identifier of the CAL module configuration which has to be used during random number generation resultLength Holds the amount of random bytes which should be generated.

contextBuffer Holds the pointer to the buffer in which the context of this service

resultPtr Holds a pointer to the memory location which will hold the result

have at least the size "resultLength".

random number generator is exhausted.

The function shall call the function Cpl\_<Primitive> of the primitive which is identified by the "cfgId" and return the value returned by that function.

CAL\_E\_NOT\_OK: Request failed

*Description:* This function shall be used to start the random number generation service of the

The generation of a random number is based on the seed, which was previously set with the interfaces Cal\_RandomSeedStart, Cal\_RandomSeedUpdate, and Cal\_RandomSeedFinish. These interfaces follow the streaming approach. Thus it is

To generate a random number, no streaming approach is necessary. The interface Cal\_RandomGenerate can be called arbitrarily often to generate multiple random

The APIs of the Random service are designed for usage of pseudo random number generators (PRNGs). True random number generators (TRNGs) are not supported.

Regarding error detection, the requirements [SWS\\_Cal\\_00064,](#page-20-2) [SWS\\_Cal\\_00488](#page-20-3) and

A block cipher is a symmetric key cipher operating on fixed-length blocks, with an unvarying transformation. A block cipher encryption algorithm might take (for example) a 128-bit block of plaintext as input, and output a corresponding 128-bit block of ciphertext. The exact transformation is controlled using a second input — the secret key. Decryption is similar: the decryption algorithm takes, in this example, a 128-bit block of ciphertext together with the secret key, and yields the original 128-bit

<span id="page-39-0"></span>[SWS\\_Cal\\_00489](#page-20-4) are applicable to the function Cal\_RandomGenerate.

interfaces.

Cal\_ReturnType CAL\_E\_OK: Request successful

can be stored. If a seed is needed, this must be the same context

buffer that has been used for the call of the RandomSeed

of the random number generation. The memory location must

CAL\_E\_ENTROPY\_EXHAUSTION: Request failed, entropy of

)

CAL module.

atp.Status=obsolete

possible to feed the seed e.g. from different sources.

**Tags:**

**8.3.5 Symmetrical block interface**

*Service ID[hex]:* 0x0F

*Parameters (in):*

*Parameters (out):*

*Return value:*

⌋ ()

numbers.

block of plaintext.

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

40 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

**8.3.5.1 Cal\_SymBlockEncryptStart**

)

None

CAL module.

**Tags:**

**8.3.5.2 Cal\_SymBlockEncryptUpdate**

)

*Service name:* Cal\_SymBlockEncryptStart (obsolete)

*Syntax:* Cal\_ReturnType Cal\_SymBlockEncryptStart(

*Return value:* Cal\_ReturnType CAL\_E\_OK: Request successful

this state in the context buffer.

atp.Status=obsolete

*Service name:* Cal\_SymBlockEncryptUpdate (obsolete)

*Syntax:* Cal\_ReturnType Cal\_SymBlockEncryptUpdate( Cal\_ConfigIdType cfgId,

Cal\_ConfigIdType cfgId,

const Cal\_SymKeyType\* keyPtr

computation.

*Parameters (out):* contextBuffer Holds the pointer to the buffer in which the context of this service can be stored.

*Description:* This function shall be used to initialize the symmetrical block encrypt service of the

Regarding error detection, the requirements [SWS\\_Cal\\_00064,](#page-20-2) [SWS\\_Cal\\_00488](#page-20-3) and

Cal\_SymBlockEncryptCtxBufType contextBuffer,

cfgId Holds the identifier of the CAL module configuration which

plainTextPtr Holds a pointer to the plain text that shall be encrypted.

has to be used during the symmetrical block encryption

[SWS\\_Cal\\_00489](#page-20-4) are applicable to the function Cal\_SymBlockEncryptStart.

const uint8\* plainTextPtr, uint32 plainTextLength, uint8\* cipherTextPtr,

uint32\* cipherTextLengthPtr

Cal\_SymBlockEncryptCtxBufType contextBuffer,

cfgId Holds the identifier of the CAL module configuration which has

keyPtr Holds a pointer to the key which has to be used during the symmetrical block encryption computation.

CAL\_E\_NOT\_OK: Request failed

The function shall initialize the context buffer given by "contextBuffer", call the function Cpl\_<Primitive>Start of the primitive which is identified by the "cfgId" and

return the value returned by that function. If Cpl\_<Primitive>Start returned successfully, the function shall set the state of this service to "active", and store

to be used during the symmetrical block encryption

**[SWS\_Cal\_00168]** ⌈

*Service ID[hex]:* 0x10

*Parameters (in):*

*Parameters (inout):*

⌋ ()

**[SWS\_Cal\_00173]** ⌈

*Service ID[hex]:* 0x11

*Parameters (in):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

41 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

computation.

On calling this function this parameter shall contain the size

On returning from this function the amount of data that has

CAL\_E\_SMALL\_BUFFER: The provided buffer is too small

plainTextLength Contains the length of the plain text in bytes.

service can be stored.

information is stored.

*Parameters (out):* cipherTextPtr Holds a pointer to the memory location which will hold the encrypted text.

to store the result. *Description:* This function shall be used to feed the symmetrical block encryption service with

The encryption process is done by the underlying primitive.

⌈ The CAL shall check if the provided buffer is large enough to hold the result of the computation. If the provided buffer is too small, CAL\_E\_SMALL\_BUFFER shall be

Regarding error detection, the requirements [SWS\\_Cal\\_00064,](#page-20-2) [SWS\\_Cal\\_00488](#page-20-3) and

Cal\_SymBlockEncryptCtxBufType contextBuffer

cfgId Holds the identifier of the CAL module configuration which has

contextBuffer Holds the pointer to the buffer in which the context of this

CAL\_E\_NOT\_OK: Request failed

to be used during the symmetrical block encryption

[SWS\\_Cal\\_00489](#page-20-4) are applicable to the function Cal\_SymBlockEncryptUpdate.

Cal\_ReturnType CAL\_E\_OK: Request successful

the input data.

function.

**Tags:**

**8.3.5.3 Cal\_SymBlockEncryptFinish**

)

*Service name:* Cal\_SymBlockEncryptFinish (obsolete)

*Syntax:* Cal\_ReturnType Cal\_SymBlockEncryptFinish( Cal\_ConfigIdType cfgId,

*Return value:* Cal\_ReturnType CAL\_E\_OK: Request successful

**[SWS\_Cal\_00663]** {OBSOLETE}

with "CAL\_E\_NOT\_OK".

atp.Status=obsolete

contextBuffer Holds the pointer to the buffer in which the context of this

cipherTextLengthPtr Holds a pointer to a memory location in which the length

been encrypted shall be stored.

CAL\_E\_NOT\_OK: Request failed

If the service state given by the context buffer is "idle", the function has to return

Otherwise, this function shall call the function Cpl\_<Primitive>Update of the primitive which is identified by the "cfgId", and return the value returned by that

of the buffer provided by cipherTextPtr.

*Parameters (inout):*

*Return value:*

⌋ ()

returned. ⌋ ()

**[SWS\_Cal\_00180]** ⌈

*Service ID[hex]:* 0x12

*Parameters (out):* None

*Parameters (in):*

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

42 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

*Description:* This function shall be used to finish the symmetrical block encryption service.

service can be stored.

computation.

If the service state given by the context buffer is "idle", the function has to return

Otherwise, this function shall call the function Cpl\_<Primitive>Finish of the primitive which is identified by the "cfgId", and return the value returned by that function. If Cpl\_<Primitive>Finish returned successfully, the function shall set the state of this service to "idle", and store this state in the context buffer. The

encryption process is done by the underlying primitive.

[SWS\\_Cal\\_00489](#page-20-4) are applicable to the function Cal\_SymBlockEncryptFinish.

Regarding error detection, the requirements [SWS\\_Cal\\_00064,](#page-20-2) [SWS\\_Cal\\_00488](#page-20-3) and

Cal\_SymBlockDecryptCtxBufType contextBuffer,

cfgId Holds the identifier of the constant CAL module configuration

keyPtr Holds a pointer to the key which has to be used during the symmetrical block decryption computation.

CAL\_E\_NOT\_OK: Request failed

The function shall initialize the context buffer given by "contextBuffer", call the function Cpl\_<Primitive>Start of the primitive which is identified by the "cfgId" and

return the value returned by that function. If Cpl\_<Primitive>Start returned successfully, the function shall set the state of this service to "active", and store

which has to be used during the symmetrical block decryption

with "CAL\_E\_NOT\_OK".

atp.Status=obsolete

*Service name:* Cal\_SymBlockDecryptStart (obsolete)

*Syntax:* Cal\_ReturnType Cal\_SymBlockDecryptStart(

*Return value:* Cal\_ReturnType CAL\_E\_OK: Request successful

this state in the context buffer.

atp.Status=obsolete

*Service name:* Cal\_SymBlockDecryptUpdate (obsolete)

Cal\_ConfigIdType cfgId,

const Cal\_SymKeyType\* keyPtr

computation.

*Parameters (out):* contextBuffer Holds the pointer to the buffer in which the context of this service can be stored.

*Description:* This function shall be used to initialize the symmetrical block decrypt service of the

**Tags:**

**8.3.5.4 Cal\_SymBlockDecryptStart**

)

None

CAL module.

**Tags:**

**8.3.5.5 Cal\_SymBlockDecryptUpdate**

**[SWS\_Cal\_00187]** ⌈

*Service ID[hex]:* 0x13

*Parameters (in):*

*Parameters (inout):*

⌋ ()

**[SWS\_Cal\_00192]** ⌈

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

⌋ ()

43 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

Regarding error detection, the requirements [SWS\\_Cal\\_00064,](#page-20-2) [SWS\\_Cal\\_00488](#page-20-3) and

[SWS\\_Cal\\_00489](#page-20-4) are applicable to the function Cal\_SymBlockDecryptStart.

*Syntax:* Cal\_ReturnType Cal\_SymBlockDecryptUpdate( Cal\_ConfigIdType cfgId,

)

the input data.

**Tags:**

**8.3.5.6 Cal\_SymBlockDecryptFinish**

*Service name:* Cal\_SymBlockDecryptFinish (obsolete)

*Syntax:* Cal\_ReturnType Cal\_SymBlockDecryptFinish( Cal\_ConfigIdType cfgId,

**[SWS\_Cal\_00664]** {OBSOLETE}

with "CAL\_E\_NOT\_OK".

atp.Status=obsolete

*Service ID[hex]:* 0x14

*Parameters (in):*

*Parameters (inout):*

*Return value:*

⌋ ()

returned.

**[SWS\_Cal\_00199]** ⌈

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

const uint8\* cipherTextPtr, uint32 cipherTextLength, uint8\* plainTextPtr,

uint32\* plainTextLengthPtr

computation.

decrypted.

Cal\_SymBlockDecryptCtxBufType contextBuffer,

cfgId Holds the identifier of the constant CAL module configuration

cipherTextPtr Holds a pointer to the constant cipher text that shall be

contextBuffer Holds the pointer to the buffer in which the context of this

plainTextLengthPtr Holds a pointer to a memory location in which the length

of the buffer provided by plainTextPtr.

been decrypted shall be stored.

CAL\_E\_NOT\_OK: Request failed

If the service state given by the context buffer is "idle", the function has to return

Otherwise, this function shall call the function Cpl\_<Primitive>Update of the primitive which is identified by the "cfgId", and return the value returned by that

function. The decryption process is done by the underlying primitive.

⌈ The CAL shall check if the provided buffer is large enough to hold the result of the computation. If the provided buffer is too small, CAL\_E\_SMALL\_BUFFER shall be

Regarding error detection, the requirements [SWS\\_Cal\\_00064,](#page-20-2) [SWS\\_Cal\\_00488](#page-20-3) and [SWS\\_Cal\\_00489](#page-20-4) are applicable to the function Cal\_SymBlockDecryptUpdate. ⌋ ()

cipherTextLength Contains the length of the cipher text in bytes.

service can be stored.

information is stored.

*Parameters (out):* plainTextPtr Holds a pointer to the memory location which will hold the decrypted text.

store the result. *Description:* This function shall be used to feed the symmetrical block decryption service with

Cal\_ReturnType CAL\_E\_OK: Request successful

which has to be used during the symmetrical block decryption

On calling this function this parameter shall contain the size

On returning from this function the amount of data that has

CAL\_E\_SMALL\_BUFFER: The provided buffer is too small to

44 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

Cal\_SymBlockDecryptCtxBufType contextBuffer

computation.

*Return value:* Cal\_ReturnType CAL\_E\_OK: Request successful

with "CAL\_E\_NOT\_OK".

atp.Status=obsolete

**Tags:**

**8.3.6 Symmetrical interface**

between two or more parties.

**[SWS\_Cal\_00206]** ⌈

*Service ID[hex]:* 0x16

*Parameters (in):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

**8.3.6.1 Cal\_SymEncryptStart**

)

*Service name:* Cal\_SymEncryptStart (obsolete)

*Syntax:* Cal\_ReturnType Cal\_SymEncryptStart(

Cal\_ConfigIdType cfgId,

const Cal\_SymKeyType\* keyPtr, const uint8\* InitVectorPtr, uint32 InitVectorLength

service can be stored.

*Description:* This function shall be used to finish the symmetrical block decryption service.

decryption process is done by the underlying primitive.

<span id="page-44-0"></span>[SWS\\_Cal\\_00489](#page-20-4) are applicable to the function Cal\_SymBlockDecryptFinish.

Regarding error detection, the requirements [SWS\\_Cal\\_00064,](#page-20-2) [SWS\\_Cal\\_00488](#page-20-3) and

Symmetric-key algorithms are algorithms that use identical cryptographic keys for both decryption and encryption. The keys, in practice, represent a shared secret

Cal\_SymEncryptCtxBufType contextBuffer,

cfgId Holds the identifier of the CAL module configuration which

keyPtr Holds a pointer to the key which has to be used during the symmetrical encryption computation. InitVectorPtr Holds a pointer to the initialisation vector which has to be

has to be used during the symmetrical encryption

cfgId Holds the identifier of the constant CAL module configuration

contextBuffer Holds the pointer to the buffer in which the context of this

If the service state given by the context buffer is "idle", the function has to return

CAL\_E\_NOT\_OK: Request failed

Otherwise, this function shall call the function Cpl\_<Primitive>Finish of the primitive which is identified by the "cfgId", and return the value returned by that function. If Cpl\_<Primitive>Finish returned successfully, the function shall set the state of this service to "idle", and store this state in the context buffer. The

which has to be used during the symmetrical block decryption

)

*Service ID[hex]:* 0x15

*Parameters (out):* None

*Parameters (in):*

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

45 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

computation.

used during the symmetrical encryption computation.

used during the symmetrical encryption computation.

InitVectorLength Holds the length of the initialisation vector which has to be

CAL\_E\_NOT\_OK: Request failed

The function shall initialize the context buffer given by "contextBuffer", call the function Cpl\_<Primitive>Start of the primitive which is identified by the "cfgId" and

return the value returned by that function. If Cpl\_<Primitive>Start returned successfully, the function shall set the state of this service to "active", and store

*Parameters (out):* contextBuffer Holds the pointer to the buffer in which the context of this service can be stored.

*Description:* This function shall be used to initialize the symmetrical encrypt service of the CAL

Regarding error detection, the requirements [SWS\\_Cal\\_00064,](#page-20-2) [SWS\\_Cal\\_00488](#page-20-3) and

Cal\_SymEncryptCtxBufType contextBuffer,

cfgId Holds the identifier of the CAL module configuration which

plainTextPtr Holds a pointer to the plain text that shall be encrypted.

contextBuffer Holds the pointer to the buffer in which the context of this

cipherTextLengthPtr Holds a pointer to a memory location in which the length

been encrypted shall be stored.

CAL\_E\_NOT\_OK: Request failed

of the buffer provided by cipherTextPtr.

plainTextLength Contains the length of the plain text in bytes.

service can be stored.

information is stored.

has to be used during the symmetrical encryption

On calling this function this parameter shall contain the size

On returning from this function the amount of data that has

CAL\_E\_SMALL\_BUFFER: The provided buffer is too small

*Return value:* Cal\_ReturnType CAL\_E\_OK: Request successful

this state in the context buffer.

[SWS\\_Cal\\_00489](#page-20-4) are applicable to the function Cal\_SymEncryptStart.

Cal\_ConfigIdType cfgId,

const uint8\* plainTextPtr, uint32 plainTextLength, uint8\* cipherTextPtr,

uint32\* cipherTextLengthPtr

computation.

atp.Status=obsolete

*Service name:* Cal\_SymEncryptUpdate (obsolete)

*Syntax:* Cal\_ReturnType Cal\_SymEncryptUpdate(

*Parameters (inout):*

⌋ ()

None

module.

**Tags:**

**8.3.6.2 Cal\_SymEncryptUpdate**

)

**[SWS\_Cal\_00212]** ⌈

*Service ID[hex]:* 0x17

*Parameters (in):*

*Parameters (inout):*

*Return value:*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

46 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

to store the result.

*Parameters (out):* cipherTextPtr Holds a pointer to the memory location which will hold the encrypted text.

Cal\_ReturnType CAL\_E\_OK: Request successful

*Description:* This function shall be used to feed the symmetrical encryption service with the

The encryption process is done by the underlying primitive.

⌈ The CAL shall check if the provided buffer is large enough to hold the result of the computation. If the provided buffer is too small, CAL\_E\_SMALL\_BUFFER shall be

Regarding error detection, the requirements [SWS\\_Cal\\_00064,](#page-20-2) [SWS\\_Cal\\_00488](#page-20-3) and

Cal\_SymEncryptCtxBufType contextBuffer,

computation.

*Parameters (out):* cipherTextPtr Holds a pointer to the memory location which will hold the encrypted text.

Cal\_ReturnType CAL\_E\_OK: Request successful

*Description:* This function shall be used to finish the symmetrical encryption service.

with "CAL\_E\_NOT\_OK".

service can be stored.

information is stored.

cfgId Holds the identifier of the CAL module configuration which

contextBuffer Holds the pointer to the buffer in which the context of this

cipherTextLengthPtr Holds a pointer to a memory location in which the length

has been encrypted shall be stored.

CAL\_E\_NOT\_OK: Request failed

If the service state given by the context buffer is "idle", the function has to return

small to store the result.

has to be used during the symmetrical encryption

On calling this function this parameter shall contain the

On returning from this function the amount of data that

CAL\_E\_SMALL\_BUFFER: The provided buffer is too

size of the buffer provided by cipherTextPtr.

[SWS\\_Cal\\_00489](#page-20-4) are applicable to the function Cal\_SymEncryptUpdate.

Cal\_ConfigIdType cfgId,

uint32\* cipherTextLengthPtr

uint8\* cipherTextPtr,

If the service state given by the context buffer is "idle", the function has to return

Otherwise, this function shall call the function Cpl\_<Primitive>Update of the primitive which is identified by the "cfgId", and return the value returned by that

input data.

function.

**Tags:**

**[SWS\_Cal\_00665]** {OBSOLETE}

**8.3.6.3 Cal\_SymEncryptFinish**

)

*Service name:* Cal\_SymEncryptFinish (obsolete)

*Syntax:* Cal\_ReturnType Cal\_SymEncryptFinish(

⌋ ()

returned. ⌋ ()

**[SWS\_Cal\_00221]** ⌈

*Service ID[hex]:* 0x18

*Parameters (in):*

*Parameters (inout):*

*Return value:*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

with "CAL\_E\_NOT\_OK".

atp.Status=obsolete

47 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

Otherwise, this function shall call the function Cpl\_<Primitive>Finish of the primitive which is identified by the "cfgId", and return the value returned by that function. If Cpl\_<Primitive>Finish returned successfully, the function shall set the state of this service to "idle", and store this state in the context buffer. The

encryption process is done by the underlying primitive.

⌈ The CAL shall check if the provided buffer is large enough to hold the result of the computation. If the provided buffer is too small, CAL\_E\_SMALL\_BUFFER shall be

Regarding error detection, the requirements [SWS\\_Cal\\_00064,](#page-20-2) [SWS\\_Cal\\_00488](#page-20-3) and

Cal\_SymDecryptCtxBufType contextBuffer,

cfgId Holds the identifier of the constant CAL module configuration

keyPtr Holds a pointer to the key which has to be used during the symmetrical decryption computation. InitVectorPtr Holds a pointer to the initialisation vector which has to be used during the symmetrical decryption computation.

InitVectorLength Holds the length of the initialisation vector which has to be

CAL\_E\_NOT\_OK: Request failed

The function shall initialize the context buffer given by "contextBuffer", call the function Cpl\_<Primitive>Start of the primitive which is identified by the "cfgId" and

return the value returned by that function. If Cpl\_<Primitive>Start returned successfully, the function shall set the state of this service to "active", and store

which has to be used during the symmetrical decryption

used during the symmetrical decryption computation.

[SWS\\_Cal\\_00489](#page-20-4) are applicable to the function Cal\_SymEncryptFinish.

Cal\_ConfigIdType cfgId,

const Cal\_SymKeyType\* keyPtr, const uint8\* InitVectorPtr, uint32 InitVectorLength

computation.

*Parameters (out):* contextBuffer Holds the pointer to the buffer in which the context of this service can be stored.

*Description:* This function shall be used to initialize the symmetrical decrypt service of the CAL

*Return value:* Cal\_ReturnType CAL\_E\_OK: Request successful

this state in the context buffer.

atp.Status=obsolete

**Tags:**

**8.3.6.4 Cal\_SymDecryptStart**

)

None

module.

**Tags:**

*Service name:* Cal\_SymDecryptStart (obsolete)

*Syntax:* Cal\_ReturnType Cal\_SymDecryptStart(

⌋ ()

**[SWS\_Cal\_00666]** 

**[SWS\_Cal\_00228]** ⌈

*Service ID[hex]:* 0x19

*Parameters (in):*

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

returned. ⌋ ()

atp.Status=obsolete

48 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

Regarding error detection, the requirements [SWS\\_Cal\\_00064,](#page-20-2) [SWS\\_Cal\\_00488](#page-20-3) and

Cal\_SymDecryptCtxBufType contextBuffer,

cfgId Holds the identifier of the CAL module configuration which has

cipherTextPtr Holds a pointer to the constant cipher text that shall be

contextBuffer Holds the pointer to the buffer in which the context of this

plainTextLengthPtr Holds a pointer to a memory location in which the length

the buffer provided by plainTextPtr.

been decrypted shall be stored.

CAL\_E\_NOT\_OK: Request failed

If the service state given by the context buffer is "idle", the function has to return

Otherwise, this function shall call the function Cpl\_<Primitive>Update of the primitive which is identified by the "cfgId", and return the value returned by that

cipherTextLength Contains the length of the cipher text in bytes.

service can be stored.

information is stored.

*Parameters (out):* plainTextPtr Holds a pointer to the memory location which will hold the decrypted text.

Cal\_ReturnType CAL\_E\_OK: Request successful

store the result. *Description:* This function shall be used to feed the symmetrical decryption service with the

The decryption process is done by the underlying primitive.

⌈ The CAL shall check if the provided buffer is large enough to hold the result of the computation. If the provided buffer is too small, CAL\_E\_SMALL\_BUFFER shall be

to be used during the symmetrical decryption computation.

On calling this function this parameter shall contain the size of

CAL\_E\_SMALL\_BUFFER: The provided buffer is too small to

On returning from this function the amount of data that has

[SWS\\_Cal\\_00489](#page-20-4) are applicable to the function Cal\_SymDecryptStart.

Cal\_ConfigIdType cfgId,

const uint8\* cipherTextPtr, uint32 cipherTextLength, uint8\* plainTextPtr,

uint32\* plainTextLengthPtr

decrypted.

**8.3.6.5 Cal\_SymDecryptUpdate**

)

input data.

function.

**Tags:**

**[SWS\_Cal\_00667]** {OBSOLETE}

with "CAL\_E\_NOT\_OK".

atp.Status=obsolete

*Service name:* Cal\_SymDecryptUpdate (obsolete)

*Syntax:* Cal\_ReturnType Cal\_SymDecryptUpdate(

**[SWS\_Cal\_00234]** ⌈

*Service ID[hex]:* 0x1A

*Parameters (in):*

*Parameters (inout):*

*Return value:*

⌋ ()

returned. ⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

49 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

Regarding error detection, the requirements [SWS\\_Cal\\_00064,](#page-20-2) [SWS\\_Cal\\_00488](#page-20-3) and

[SWS\\_Cal\\_00489](#page-20-4) are applicable to the function Cal\_SymDecryptUpdate.

**8.3.6.6 Cal\_SymDecryptFinish**

)

*Service name:* Cal\_SymDecryptFinish (obsolete)

*Syntax:* Cal\_ReturnType Cal\_SymDecryptFinish(

Cal\_ConfigIdType cfgId,

uint32\* plainTextLengthPtr

uint8\* plainTextPtr,

Cal\_SymDecryptCtxBufType contextBuffer,

computation.

*Parameters (out):* plainTextPtr Holds a pointer to the memory location which will hold the decrypted text.

to store the result.

Cal\_ReturnType CAL\_E\_OK: Request successful

*Description:* This function shall be used to finish the symmetrical decryption service.

decryption process is done by the underlying primitive.

⌈ The CAL shall check if the provided buffer is large enough to hold the result of the computation. If the provided buffer is too small, CAL\_E\_SMALL\_BUFFER shall be

Regarding error detection, the requirements [SWS\\_Cal\\_00064,](#page-20-2) [SWS\\_Cal\\_00488](#page-20-3) and

[SWS\\_Cal\\_00489](#page-20-4) are applicable to the function Cal\_SymDecryptFinish.

with "CAL\_E\_NOT\_OK".

atp.Status=obsolete

**Tags:**

**[SWS\_Cal\_00668]** {OBSOLETE}

service can be stored.

information is stored.

cfgId Holds the identifier of the CAL module configuration which

contextBuffer Holds the pointer to the buffer in which the context of this

plainTextLengthPtr Holds a pointer to a memory location in which the length

been decrypted shall be stored.

CAL\_E\_NOT\_OK: Request failed

If the service state given by the context buffer is "idle", the function has to return

Otherwise, this function shall call the function Cpl\_<Primitive>Finish of the primitive which is identified by the "cfgId", and return the value returned by that function. If Cpl\_<Primitive>Finish returned successfully, the function shall set the state of this service to "idle", and store this state in the context buffer. The

of the buffer provided by plainTextPtr.

has to be used during the symmetrical decryption

On calling this function this parameter shall contain the size

On returning from this function the amount of data that has

CAL\_E\_SMALL\_BUFFER: The provided buffer is too small

**[SWS\_Cal\_00243]** ⌈

*Service ID[hex]:* 0x1B

*Parameters (in):*

*Parameters (inout):*

*Return value:*

⌋ ()

returned. ⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

50 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

<span id="page-50-0"></span>**8.3.7 Asymmetrical interface**

**8.3.7.1 Cal\_AsymEncryptStart**

)

None

CAL module.

**Tags:**

**8.3.7.2 Cal\_AsymEncryptUpdate**

)

*Service name:* Cal\_AsymEncryptUpdate (obsolete)

**[SWS\_Cal\_00256]** ⌈

*Service ID[hex]:* 0x1D

*Service name:* Cal\_AsymEncryptStart (obsolete)

*Syntax:* Cal\_ReturnType Cal\_AsymEncryptStart(

*Return value:* Cal\_ReturnType CAL\_E\_OK: Request successful

this state in the context buffer.

*Syntax:* Cal\_ReturnType Cal\_AsymEncryptUpdate(

[SWS\\_Cal\\_00489](#page-20-4) are applicable to the function Cal\_AsymEncryptStart.

Cal\_ConfigIdType cfgId,

const uint8\* plainTextPtr, uint32 plainTextLength, uint8\* cipherTextPtr,

uint32\* cipherTextLengthPtr

atp.Status=obsolete

**[SWS\_Cal\_00250]** ⌈

*Service ID[hex]:* 0x1C

*Parameters (in):*

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

Asymmetric-key algorithms are algorithms that use pairs of cryptographic keys (public and private keys) for decryption and encryption. The private key, in practice,

represent a secret while the public key can be made publically available.

Cal\_ConfigIdType cfgId,

Cal\_AsymEncryptCtxBufType contextBuffer, const Cal\_AsymPublicKeyType\* keyPtr

*Parameters (out):* contextBuffer Holds the pointer to the buffer in which the context of this service can be stored.

*Description:* This function shall be used to initialize the asymmetrical encrypt service of the

Regarding error detection, the requirements [SWS\\_Cal\\_00064,](#page-20-2) [SWS\\_Cal\\_00488](#page-20-3) and

cfgId Holds the identifier of the CAL module configuration which has

keyPtr Holds a pointer to the key which has to be used during the asymmetrical encryption computation.

CAL\_E\_NOT\_OK: Request failed

The function shall initialize the context buffer given by "contextBuffer", call the function Cpl\_<Primitive>Start of the primitive which is identified by the "cfgId" and

return the value returned by that function. If Cpl\_<Primitive>Start returned successfully, the function shall set the state of this service to "active", and store

to be used during the asymmetrical encryption computation.

51 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

Cal\_AsymEncryptCtxBufType contextBuffer,

cfgId Holds the identifier of the CAL module configuration which

plainTextPtr Holds a pointer to the memory location which will hold the

contextBuffer Holds the pointer to the buffer in which the context of this

cipherTextLengthPtr Holds a pointer to a memory location in which the length

been encrypted shall be stored.

CAL\_E\_NOT\_OK: Request failed

If the service state given by the context buffer is "idle", the function has to return

Otherwise, this function shall call the function Cpl\_<Primitive>Update of the primitive which is identified by the "cfgId", and return the value returned by that

of the buffer provided by cipherTextPtr.

computation.

encrypted text.

plainTextLength Contains the length of the plain text in bytes.

service can be stored.

information is stored.

*Parameters (out):* cipherTextPtr Holds a pointer to the memory location which will hold the encrypted text.

to store the result. *Description:* This function shall be used to feed the asymmetrical encryption service with the

The encryption process is done by the underlying primitive.

⌈ The CAL shall check if the provided buffer is large enough to hold the result of the computation. If the provided buffer is too small, CAL\_E\_SMALL\_BUFFER shall be

Regarding error detection, the requirements [SWS\\_Cal\\_00064,](#page-20-2) [SWS\\_Cal\\_00488](#page-20-3) and

[SWS\\_Cal\\_00489](#page-20-4) are applicable to the function Cal\_AsymEncryptUpdate.

Cal\_ConfigIdType cfgId,

uint32\* cipherTextLengthPtr

uint8\* cipherTextPtr,

Cal\_ReturnType CAL\_E\_OK: Request successful

has to be used during the asymmetrical encryption

On calling this function this parameter shall contain the size

On returning from this function the amount of data that has

CAL\_E\_SMALL\_BUFFER: The provided buffer is too small

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Parameters (in):*

*Parameters (inout):*

*Return value:*

⌋ ()

returned. ⌋ ()

**[SWS\_Cal\_00265]** ⌈

*Service ID[hex]:* 0x1E

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

input data.

function.

**Tags:**

**[SWS\_Cal\_00669]** {OBSOLETE}

**8.3.7.3 Cal\_AsymEncryptFinish**

)

*Service name:* Cal\_AsymEncryptFinish (obsolete)

*Syntax:* Cal\_ReturnType Cal\_AsymEncryptFinish(

with "CAL\_E\_NOT\_OK".

atp.Status=obsolete

52 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

*Parameters (in):* cfgId Holds the identifier of th CAL module configuration which

Cal\_AsymEncryptCtxBufType contextBuffer,

has to be used during the asymmetrical encryption

On calling this function this parameter shall contain the

On returning from this function the amount of data that

CAL\_E\_SMALL\_BUFFER: The provided buffer is too

size of the buffer provided by cipherTextPtr.

contextBuffer Holds the pointer to the buffer in which the context of this

cipherTextLengthPtr Holds a pointer to a memory location in which the length

has been encrypted shall be stored.

CAL\_E\_NOT\_OK: Request failed

If the service state given by the context buffer is "idle", the function has to return

small to store the result.

Otherwise, this function shall call the function Cpl\_<Primitive>Finish of the primitive which is identified by the "cfgId", and return the value returned by that function. If Cpl\_<Primitive>Finish returned successfully, the function shall set the

state of this service to "idle", and store this state in the context buffer. The

computation.

*Parameters (out):* cipherTextPtr Holds a pointer to the memory location which will hold the encrypted text.

Cal\_ReturnType CAL\_E\_OK: Request successful

*Description:* This function shall be used to finish the asymmetrical encryption service.

encryption process is done by the underlying primitive.

⌈ The CAL shall check if the provided buffer is large enough to hold the result of the computation. If the provided buffer is too small, CAL\_E\_SMALL\_BUFFER shall be

Regarding error detection, the requirements [SWS\\_Cal\\_00064,](#page-20-2) [SWS\\_Cal\\_00488](#page-20-3) and

Cal\_AsymDecryptCtxBufType contextBuffer, const Cal\_AsymPrivateKeyType\* keyPtr

cfgId Holds the identifier of the CAL module configuration which has

keyPtr Holds a pointer to the key which has to be used during the asymmetrical encryption computation.

to be used during the asymmetrical decryption computation.

[SWS\\_Cal\\_00489](#page-20-4) are applicable to the function Cal\_AsymEncryptFinish.

Cal\_ConfigIdType cfgId,

with "CAL\_E\_NOT\_OK".

atp.Status=obsolete

**Tags:**

**[SWS\_Cal\_00670]** {OBSOLETE}

**8.3.7.4 Cal\_AsymDecryptStart**

)

None

*Service name:* Cal\_AsymDecryptStart (obsolete)

*Syntax:* Cal\_ReturnType Cal\_AsymDecryptStart(

service can be stored.

information is stored.

*Parameters (inout):*

*Return value:*

⌋ ()

returned. ⌋ ()

**[SWS\_Cal\_00272]** ⌈

*Service ID[hex]:* 0x1F

*Parameters (in):*

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

53 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

*Parameters (out):* contextBuffer Holds the pointer to the buffer in which the context of this

service can be stored.

*Description:* This function shall be used to initialize the asymmetrical decrypt service of the

Regarding error detection, the requirements [SWS\\_Cal\\_00064,](#page-20-2) [SWS\\_Cal\\_00488](#page-20-3) and

Cal\_AsymDecryptCtxBufType contextBuffer,

cipherTextPtr Holds a pointer to the encrypted data.

service can be stored.

information is stored.

*Parameters (out):* plainTextPtr Holds a pointer to the memory location which will hold the decrypted text.

Cal\_ReturnType CAL\_E\_OK: Request successful

store the result. *Description:* This function shall be used to feed the asymmetrical decryption service with the

cipherTextLength Contains the length of the encrypted data in bytes.

contextBuffer Holds the pointer to the buffer in which the context of this

plainTextLengthPtr Holds a pointer to a memory location in which the length

the buffer provided by plainTextPtr.

been decrypted shall be stored.

CAL\_E\_NOT\_OK: Request failed

If the service state given by the context buffer is "idle", the function has to return

Otherwise, this function shall call the function Cpl\_<Primitive>Update of the

cfgId Holds the identifier of the CAL module configuration which has

to be used during the asymmetrical decryption computation.

On calling this function this parameter shall contain the size of

CAL\_E\_SMALL\_BUFFER: The provided buffer is too small to

On returning from this function the amount of data that has

CAL\_E\_NOT\_OK: Request failed

The function shall initialize the context buffer given by "contextBuffer", call the function Cpl\_<Primitive>Start of the primitive which is identified by the "cfgId" and

return the value returned by that function. If Cpl\_<Primitive>Start returned successfully, the function shall set the state of this service to "active", and store

*Return value:* Cal\_ReturnType CAL\_E\_OK: Request successful

this state in the context buffer.

*Syntax:* Cal\_ReturnType Cal\_AsymDecryptUpdate(

[SWS\\_Cal\\_00489](#page-20-4) are applicable to the function Cal\_AsymDecryptStart.

Cal\_ConfigIdType cfgId,

const uint8\* cipherTextPtr, uint32 cipherTextLength, uint8\* plainTextPtr,

uint32\* plainTextLengthPtr

atp.Status=obsolete

*Service name:* Cal\_AsymDecryptUpdate (obsolete)

CAL module.

**Tags:**

**8.3.7.5 Cal\_AsymDecryptUpdate**

)

input data.

with "CAL\_E\_NOT\_OK".

**[SWS\_Cal\_00278]** ⌈

*Service ID[hex]:* 0x20

*Parameters (in):*

*Parameters (inout):*

*Return value:*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

⌋ ()

54 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

primitive which is identified by the "cfgId", and return the value returned by that

The decryption process is done by the underlying primitive.

⌈ The CAL shall check if the provided buffer is large enough to hold the result of the computation. If the provided buffer is too small, CAL\_E\_SMALL\_BUFFER shall be

Regarding error detection, the requirements [SWS\\_Cal\\_00064,](#page-20-2) [SWS\\_Cal\\_00488](#page-20-3) and

Cal\_AsymDecryptCtxBufType contextBuffer,

*Parameters (in):* cfgId Holds the identifier of the CAL module configuration which

*Parameters (out):* plainTextPtr Holds a pointer to the memory location which will hold the decrypted text.

to store the result.

Cal\_ReturnType CAL\_E\_OK: Request successful

*Description:* This function shall be used to finish the asymmetrical decryption service.

with "CAL\_E\_NOT\_OK".

atp.Status=obsolete

**Tags:**

**[SWS\_Cal\_00672]** {OBSOLETE}

service can be stored.

information is stored.

has to be used during the asymmetrical computation.

On calling this function this parameter shall contain the size

On returning from this function the amount of data that has

CAL\_E\_SMALL\_BUFFER: The provided buffer is too small

contextBuffer Holds the pointer to the buffer in which the context of this

plainTextLengthPtr Holds a pointer to a memory location in which the length

been decrypted shall be stored.

CAL\_E\_NOT\_OK: Request failed

If the service state given by the context buffer is "idle", the function has to return

Otherwise, this function shall call the function Cpl\_<Primitive>Finish of the primitive which is identified by the "cfgId", and return the value returned by that function. If Cpl\_<Primitive>Finish returned successfully, the function shall set the state of this service to "idle", and store this state in the context buffer. The

of the buffer provided by plainTextPtr.

[SWS\\_Cal\\_00489](#page-20-4) are applicable to the function Cal\_AsymDecryptUpdate.

Cal\_ConfigIdType cfgId,

uint32\* plainTextLengthPtr

uint8\* plainTextPtr,

function.

atp.Status=obsolete

**Tags:**

**[SWS\_Cal\_00671]** {OBSOLETE}

**8.3.7.6 Cal\_AsymDecryptFinish**

)

*Service name:* Cal\_AsymDecryptFinish (obsolete)

*Syntax:* Cal\_ReturnType Cal\_AsymDecryptFinish(

⌋ ()

returned. ⌋ ()

**[SWS\_Cal\_00287]** ⌈

*Service ID[hex]:* 0x21

*Parameters (inout):*

*Return value:*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

55 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

decryption process is done by the underlying primitive.

⌈ The CAL shall check if the provided buffer is large enough to hold the result of the computation. If the provided buffer is too small, CAL\_E\_SMALL\_BUFFER shall be

Regarding error detection, the requirements [SWS\\_Cal\\_00064,](#page-20-2) [SWS\\_Cal\\_00488](#page-20-3) and

<span id="page-55-0"></span>[SWS\\_Cal\\_00489](#page-20-4) are applicable to the function Cal\_AsymDecryptFinish.

equivalent to traditional handwritten signatures in many respects.

*Syntax:* Cal\_ReturnType Cal\_SignatureGenerateStart( Cal\_ConfigIdType cfgId,

*Return value:* Cal\_ReturnType CAL\_E\_OK: Request successful

this state in the context buffer.

atp.Status=obsolete

A digital signature is a type of asymmetric cryptography. Digital signatures are

Digital signatures can be used to authenticate the source of messages as well as to prove integrity of signed messages. If a message is digitally signed, any change in the message after signature will invalidate the signature. Furthermore, there is no efficient way to modify a message and its signature to produce a new message with

Cal\_SignatureGenerateCtxBufType contextBuffer,

cfgId Holds the identifier of the CAL module configuration which

keyPtr Holds a pointer to the key necessary for the signature

CAL\_E\_NOT\_OK: Request failed

The function shall initialize the context buffer given by "contextBuffer", call the function Cpl\_<Primitive>Start of the primitive which is identified by the "cfgId" and

return the value returned by that function. If Cpl\_<Primitive>Start returned successfully, the function shall set the state of this service to "active", and store

has to be used during the signature generation.

const Cal\_AsymPrivateKeyType\* keyPtr

generation.

*Parameters (out):* contextBuffer Holds the pointer to the buffer in which the context of this service can be stored.

*Description:* This function shall be used to initialize the signature generate service of the CAL

returned. ⌋ ()

a valid signature.

**[SWS\_Cal\_00294]** ⌈

*Service ID[hex]:* 0x22

*Parameters (in):*

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

**8.3.8 Signature interface**

**8.3.8.1 Cal\_SignatureGenerateStart**

)

None

module.

**Tags:**

*Service name:* Cal\_SignatureGenerateStart (obsolete)

56 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

Regarding error detection, the requirements [SWS\\_Cal\\_00064,](#page-20-2) [SWS\\_Cal\\_00488](#page-20-3) and

[SWS\\_Cal\\_00489](#page-20-4) are applicable to the function Cal\_SignatureGenerateStart.

**8.3.8.2 Cal\_SignatureGenerateUpdate**

)

data.

function.

**Tags:**

**8.3.8.3 Cal\_SignatureGenerateFinish**

)

*Service name:* Cal\_SignatureGenerateUpdate (obsolete)

*Syntax:* Cal\_ReturnType Cal\_SignatureGenerateUpdate( Cal\_ConfigIdType cfgId,

> const uint8\* dataPtr, uint32 dataLength

*Return value:* Cal\_ReturnType CAL\_E\_OK: Request successful

with "CAL\_E\_NOT\_OK".

atp.Status=obsolete

*Service name:* Cal\_SignatureGenerateFinish (obsolete)

*Syntax:* Cal\_ReturnType Cal\_SignatureGenerateFinish( Cal\_ConfigIdType cfgId,

uint32\* resultLengthPtr

uint8\* resultPtr,

Cal\_SignatureGenerateCtxBufType contextBuffer,

dataPtr Holds a pointer to the data that shall be signed. dataLength Contains the length of the data to be signed.

service can be stored.

*Description:* This function shall be used to feed the signature generation service with the input

The signature computation is done by the underlying primitive.

Regarding error detection, the requirements [SWS\\_Cal\\_00064,](#page-20-2) [SWS\\_Cal\\_00488](#page-20-3) and

[SWS\\_Cal\\_00489](#page-20-4) are applicable to the function Cal\_SignatureGenerateUpdate.

cfgId Holds the identifier of the CAL module configuration which has to be used during the signature generation.

contextBuffer Holds the pointer to the buffer in which the context of this

If the service state given by the context buffer is "idle", the function has to return

Otherwise, this function shall call the function Cpl\_<Primitive>Update of the primitive which is identified by the "cfgId", and return the value returned by that

Cal\_SignatureGenerateCtxBufType contextBuffer,

has to be used during the signature generation.

contextBuffer Holds the pointer to the buffer in which the context of this

resultLengthPtr Holds a pointer to the memory location in which the length

CAL\_E\_NOT\_OK: Request failed

**[SWS\_Cal\_00300]** ⌈

*Service ID[hex]:* 0x23

*Parameters (out):* None

**[SWS\_Cal\_00307]** ⌈

*Service ID[hex]:* 0x24

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Parameters (in):*

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

57 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

service can be stored.

*Parameters (in):* cfgId Holds the identifier of the CAL module configuration which

On calling this function this parameter shall contain the size of

CAL\_E\_SMALL\_BUFFER: The provided buffer is too small to

On returning from this function the actual length of the

information is stored.

*Parameters (out):* resultPtr Holds a pointer to the memory location which will hold the

Cal\_ReturnType CAL\_E\_OK: Request successful

store the result

signature computation is done by the underlying primitive.

⌈ The CAL shall check if the provided buffer is large enough to hold the result of the computation. If the provided buffer is too small, CAL\_E\_SMALL\_BUFFER shall be

Regarding error detection, the requirements [SWS\\_Cal\\_00064,](#page-20-2) [SWS\\_Cal\\_00488](#page-20-3) and

const Cal\_AsymPublicKeyType\* keyPtr

verification.

*Parameters (out):* contextBuffer Holds the pointer to the buffer in which the context of this service can be stored.

*Description:* This function shall be used to initialize the signature verify service of the CAL

Cal\_SignatureVerifyCtxBufType contextBuffer,

cfgId Holds the identifier of the CAL module configuration which has

keyPtr Holds a pointer to the key necessary for the signature

CAL\_E\_NOT\_OK: Request failed

to be used during the signature computation/verification.

[SWS\\_Cal\\_00489](#page-20-4) are applicable to the function Cal\_SignatureGenerateFinish.

*Description:* This function shall be used to finish the signature generation service.

with "CAL\_E\_NOT\_OK".

atp.Status=obsolete

**Tags:**

**[SWS\_Cal\_00673]** {OBSOLETE}

**8.3.8.4 Cal\_SignatureVerifyStart**

)

None

module.

*Service name:* Cal\_SignatureVerifyStart (obsolete)

*Syntax:* Cal\_ReturnType Cal\_SignatureVerifyStart(

*Return value:* Cal\_ReturnType CAL\_E\_OK: Request successful

Cal\_ConfigIdType cfgId,

*Return value:*

⌋ ()

returned. ⌋ ()

**[SWS\_Cal\_00314]** ⌈

*Service ID[hex]:* 0x25

*Parameters (in):*

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

the buffer provided by resultPtr.

computed signature shall be stored

result of the signature generation.

CAL\_E\_NOT\_OK: Request failed

If the service state given by the context buffer is "idle", the function has to return

Otherwise, this function shall call the function Cpl\_<Primitive>Finish of the primitive which is identified by the "cfgId", and return the value returned by that function. If Cpl\_<Primitive>Finish returned successfully, the function shall set the state of this service to "idle", and store this state in the context buffer. The

58 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

The function shall initialize the context buffer given by "contextBuffer", call the function Cpl\_<Primitive>Start of the primitive which is identified by the "cfgId" and

return the value returned by that function. If Cpl\_<Primitive>Start returned successfully, the function shall set the state of this service to "active", and store

Regarding error detection, the requirements [SWS\\_Cal\\_00064,](#page-20-2) [SWS\\_Cal\\_00488](#page-20-3) and

Cal\_SignatureVerifyCtxBufType contextBuffer,

cfgId Holds the identifier of the CAL module configuration which has

dataPtr Holds a pointer to the signature which shall be verified. dataLength Contains the length of the signature to verify in bytes.

CAL\_E\_NOT\_OK: Request failed

service can be stored.

*Description:* This function shall be used to feed the signature verification service with the input

contextBuffer Holds the pointer to the buffer in which the context of this

If the service state given by the context buffer is "idle", the function has to return

Otherwise, this function shall call the function Cpl\_<Primitive>Update of the primitive which is identified by the "cfgId", and return the value returned by that

function. The signature computation is done by the underlying primitive.

to be used during the signature computation/verification.

[SWS\\_Cal\\_00489](#page-20-4) are applicable to the function Cal\_SignatureVerifyStart.

*Syntax:* Cal\_ReturnType Cal\_SignatureVerifyUpdate( Cal\_ConfigIdType cfgId,

*Return value:* Cal\_ReturnType CAL\_E\_OK: Request successful

with "CAL\_E\_NOT\_OK".

atp.Status=obsolete

*Service name:* Cal\_SignatureVerifyFinish (obsolete)

const uint8\* dataPtr, uint32 dataLength

this state in the context buffer.

atp.Status=obsolete

*Service name:* Cal\_SignatureVerifyUpdate (obsolete)

**Tags:**

**8.3.8.5 Cal\_SignatureVerifyUpdate**

)

data.

**Tags:**

**8.3.8.6 Cal\_SignatureVerifyFinish**

**[SWS\_Cal\_00327]** ⌈

**[SWS\_Cal\_00320]** ⌈

*Service ID[hex]:* 0x26

*Parameters (out):* None

*Parameters (in):*

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

⌋ ()

59 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

Cal\_SignatureVerifyCtxBufType contextBuffer,

Regarding error detection, the requirements [SWS\\_Cal\\_00064,](#page-20-2) [SWS\\_Cal\\_00488](#page-20-3) and

[SWS\\_Cal\\_00489](#page-20-4) are applicable to the function Cal\_SignatureVerifyUpdate.

const uint8\* signaturePtr,

*Syntax:* Cal\_ReturnType Cal\_SignatureVerifyFinish( Cal\_ConfigIdType cfgId,

uint32 signatureLength,

*Return value:* Cal\_ReturnType CAL\_E\_OK: Request successful

with "CAL\_E\_NOT\_OK".

atp.Status=obsolete

**8.3.9 Compression / Decompression interface**

encryption and decryption of the uncompressed data.

*Syntax:* Cal\_ReturnType Cal\_CompressStart(

**8.3.9.1 Cal\_CompressStart**

*Service name:* Cal\_CompressStart (obsolete)

)

**[SWS\_Cal\_00756]** ⌈

*Service ID[hex]:* 0x4d

*Sync/Async:* Synchronous

**Tags:**

*Description:* This function shall be used to finish the signature verification service.

signature computation is done by the underlying primitive.

Regarding error detection, the requirements [SWS\\_Cal\\_00064,](#page-20-2) [SWS\\_Cal\\_00488](#page-20-3) and

Due to usage of compression/decompression algorithms it is possible to reduce of the amount of data, which must be processed by encryption/decryption. Due to appropriate seletion of the compression/decompression algorithm, the aggregated load can be reduced: the compression and encryption of the reduced amount of data respectively decription and decompression consumes fewer resources than the

The following APIs can be used for compression and decompression of data.

Cal\_ConfigIdType cfgId,

<span id="page-59-0"></span>[SWS\\_Cal\\_00489](#page-20-4) are applicable to the function Cal\_SignatureVerifyFinish.

)

*Service ID[hex]:* 0x27

*Parameters (in):*

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

Cal\_VerifyResultType\* resultPtr

cfgId Holds the identifier of the CAL module configuration which has

signaturePtr Holds a pointer to the memory location which holds the

contextBuffer Holds the pointer to the buffer in which the context of this

result of the signature verification.

CAL\_E\_NOT\_OK: Request failed

Otherwise, this function shall call the function Cpl\_<Primitive>Finish of the primitive which is identified by the "cfgId", and return the value returned by that function. If Cpl\_<Primitive>Finish returned successfully, the function shall set the state of this service to "idle", and store this state in the context buffer. The

If the service state given by the context buffer is "idle", the function has to return

signature to be verified. signatureLength Holds the length of the Signature to be verified.

service can be stored. *Parameters (out):* resultPtr Holds a pointer to the memory location which will hold the

to be used during the signature computation/verification.

60 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

Cal\_CompressCtxBufType contextBuffer

has to be used during the compression computation

*Parameters (in):* cfgId Holds the identifier of the CAL module configuration which

*Parameters (out):* contextBuffer Holds the pointer to the buffer in which the context of this service can be stored.

*Description:* This function shall be used to initialize the compression service of the CAL

Regarding error detection, the requirements [SWS\\_Cal\\_00064,](#page-20-2) [SWS\\_Cal\\_00488](#page-20-3) and

Cal\_CompressCtxBufType contextBuffer,

service can be stored.

*Description:* This function shall be used to feed the compression service with the input data.

Cal\_ReturnType CAL\_E\_OK: Request successful

store the result

cfgId Holds the identifier of the CAL module configuration which has to be used during the compression computation

CAL\_E\_SMALL\_BUFFER: The provided buffer is too small to

dataPtr Holds a pointer to the data that shall be compressed. dataLength Contains the number of the data in bytes to be compressed

CAL\_E\_NOT\_OK: Request failed

contextBuffer Holds the pointer to the buffer in which the context of this

If the service state given by the context buffer is "idle", the function has to return

Otherwise, this function shall call the function Cpl\_<Primitive>Update of the primitive which is identified by the "cfgId", and return the value returned by that

CAL\_E\_NOT\_OK: request failed

The function shall initialize the context buffer given by "contextBuffer", call the function Cpl\_<Primitive>Start of the primitive which is identified by the "cfgId" and

return the value returned by that function. If Cpl\_<Primitive>Start returned successfully, the function shall set the state of this service to "active", and store

*Return value:* Cal\_ReturnType CAL\_E\_OK: request successful

this state in the context buffer.

[SWS\\_Cal\\_00489](#page-20-4) are applicable to the function Cal\_CompressStart.

Cal\_ConfigIdType cfgId,

const uint8\* dataPtr, uint32 dataLength

atp.Status=obsolete

*Reentrancy:* Reentrant

None

module.

**Tags:**

*Service name:* Cal\_CompressUpdate (obsolete)

*Syntax:* Cal\_ReturnType Cal\_CompressUpdate(

with "CAL\_E\_NOT\_OK".

function.

**Tags:**

**8.3.9.2 Cal\_CompressUpdate**

)

**[SWS\_Cal\_00757]** ⌈

*Service ID[hex]:* 0x4e

*Parameters (out):* None

*Parameters (in):*

*Parameters (inout):*

*Return value:*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Parameters (inout):*

⌋ ()

61 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

The compression computation is done by the underlying primitive.

atp.Status=obsolete

**8.3.9.3 Cal\_CompressFinish**

)

*Service name:* Cal\_CompressFinish (obsolete)

*Syntax:* Cal\_ReturnType Cal\_CompressFinish(

**[SWS\_Cal\_00758]** ⌈

*Service ID[hex]:* 0x4f

*Parameters (inout):*

*Return value:*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

Regarding error detection, the requirements [SWS\\_Cal\\_00064,](#page-20-2) [SWS\\_Cal\\_00488](#page-20-3) and

Cal\_CompressCtxBufType contextBuffer,

*Parameters (in):* cfgId Holds the identifier of the CAL module configuration which

service can be stored.

information is stored.

*Parameters (out):* resultPtr Holds a pointer to the memory location which will hold the

Cal\_ReturnType CAL\_E\_OK: Request successful

store the result

compression computation is done by the underlying primitive.

Regarding error detection, the requirements [SWS\\_Cal\\_00064,](#page-20-2) [SWS\\_Cal\\_00488](#page-20-3) and

*Description:* This function shall be used to finish the compression service.

[SWS\\_Cal\\_00489](#page-20-4) are applicable to the function Cal\_CompressFinish.

Cal\_ConfigIdType cfgId,

with "CAL\_E\_NOT\_OK".

atp.Status=obsolete

**Tags:**

*Service name:* Cal\_DecompressStart (obsolete)

*Syntax:* Cal\_ReturnType Cal\_DecompressStart(

**8.3.9.4 Cal\_DecompressStart**

**[SWS\_Cal\_00759]** ⌈

has to be used during the compression computation

On calling this function this parameter shall contain the size of

CAL\_E\_SMALL\_BUFFER: The provided buffer is too small to

On returning from this function, the actual length of the

contextBuffer Holds the pointer to the buffer in which the context of this

resultLengthPtr Holds a pointer to the memory location in which the length

the buffer provided by resultPtr.

CAL\_E\_NOT\_OK: Request failed

Otherwise, this function shall call the function Cpl\_<Primitive>Finish of the primitive which is identified by the "cfgId", and return the value returned by that function. If Cpl\_<Primitive>Finish returned successfully, the function shall set the state of this service to "idle", and store this state in the context buffer. The

If the service state given by the context buffer is "idle", the function has to return

compression shall be stored

result of the compression.

[SWS\\_Cal\\_00489](#page-20-4) are applicable to the function Cal\_CompressUpdate.

Cal\_ConfigIdType cfgId,

uint32\* resultLengthPtr

uint8\* resultPtr,

⌋ ()

62 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

has to be used during the decompression computation

Cal\_DecompressCtxBufType contextBuffer

*Parameters (in):* cfgId Holds the identifier of the CAL module configuration which

*Parameters (out):* contextBuffer Holds the pointer to the buffer in which the context of this service can be stored.

*Description:* This function shall be used to initialize the decompression service of the CAL

Regarding error detection, the requirements [SWS\\_Cal\\_00064,](#page-20-2) [SWS\\_Cal\\_00488](#page-20-3) and

Cal\_DecompressCtxBufType contextBuffer,

cfgId Holds the identifier of the CAL module configuration which has to be used during the decompression computation

CAL\_E\_SMALL\_BUFFER: The provided buffer is too small to

dataPtr Holds a pointer to the data that shall be decompressed. dataLength Contains the number of the data in bytes to be decompressed

contextBuffer Holds the pointer to the buffer in which the context of this

If the service state given by the context buffer is "idle", the function has to return

CAL\_E\_NOT\_OK: Request failed

CAL\_E\_NOT\_OK: request failed

The function shall initialize the context buffer given by "contextBuffer", call the function Cpl\_<Primitive>Start of the primitive which is identified by the "cfgId" and

return the value returned by that function. If Cpl\_<Primitive>Start returned successfully, the function shall set the state of this service to "active", and store

*Return value:* Cal\_ReturnType CAL\_E\_OK: request successful

this state in the context buffer.

[SWS\\_Cal\\_00489](#page-20-4) are applicable to the function Cal\_DecompressStart.

Cal\_ConfigIdType cfgId,

const uint8\* dataPtr, uint32 dataLength

atp.Status=obsolete

*Service name:* Cal\_DecompressUpdate (obsolete)

*Syntax:* Cal\_ReturnType Cal\_DecompressUpdate(

with "CAL\_E\_NOT\_OK".

)

None

module.

**Tags:**

**8.3.9.5 Cal\_DecompressUpdate**

)

**[SWS\_Cal\_00760]** ⌈

*Service ID[hex]:* 0x51

*Parameters (out):* None

*Parameters (in):*

*Parameters (inout):*

*Return value:*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Service ID[hex]:* 0x50

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

63 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

*Description:* This function shall be used to feed the decompression service with the input data.

service can be stored.

Cal\_ReturnType CAL\_E\_OK: Request successful

store the result

Otherwise, this function shall call the function Cpl\_<Primitive>Update of the primitive which is identified by the "cfgId", and return the value returned by that

The decompression computation is done by the underlying primitive.

Regarding error detection, the requirements [SWS\\_Cal\\_00064,](#page-20-2) [SWS\\_Cal\\_00488](#page-20-3) and

Cal\_DecompressCtxBufType contextBuffer,

*Parameters (in):* cfgId Holds the identifier of the CAL module configuration which

service can be stored.

information is stored.

*Parameters (out):* resultPtr Holds a pointer to the memory location which will hold the

Cal\_ReturnType CAL\_E\_OK: Request successful

store the result

*Description:* This function shall be used to finish the decompression service.

[SWS\\_Cal\\_00489](#page-20-4) are applicable to the function Cal\_DecompressFinish.

with "CAL\_E\_NOT\_OK".

atp.Status=obsolete

**Tags:**

has to be used during the decompression computation

On returning from this function, the actual length of the

On calling this function this parameter shall contain the size of

CAL\_E\_SMALL\_BUFFER: The provided buffer is too small to

contextBuffer Holds the pointer to the buffer in which the context of this

resultLengthPtr Holds a pointer to the memory location in which the length

the buffer provided by resultPtr.

decompression shall be stored

CAL\_E\_NOT\_OK: Request failed

Otherwise, this function shall call the function Cpl\_<Primitive>Finish of the primitive which is identified by the "cfgId", and return the value returned by that function. If Cpl\_<Primitive>Finish returned successfully, the function shall set the state of this service to "idle", and store this state in the context buffer. The

If the service state given by the context buffer is "idle", the function has to return

result of the decompression.

[SWS\\_Cal\\_00489](#page-20-4) are applicable to the function Cal\_DecompressUpdate.

Cal\_ConfigIdType cfgId,

uint32\* resultLengthPtr

function.

atp.Status=obsolete

**Tags:**

**8.3.9.6 Cal\_DecompressFinish**

)

*Service name:* Cal\_DecompressFinish (obsolete)

*Syntax:* Cal\_ReturnType Cal\_DecompressFinish(

uint8\* resultPtr,

**[SWS\_Cal\_00761]** ⌈

*Service ID[hex]:* 0x52

*Parameters (inout):*

*Return value:*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

⌋ ()

64 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

Regarding error detection, the requirements [SWS\\_Cal\\_00064,](#page-20-2) [SWS\\_Cal\\_00488](#page-20-3) and

decompression computation is done by the underlying primitive.

<span id="page-64-0"></span>**8.3.10 Checksum interface**

the data so as to preserve its checksum.

*Service name:* Cal\_ChecksumStart (obsolete)

)

None

**Tags:**

*Service name:* Cal\_ChecksumUpdate (obsolete)

*Syntax:* Cal\_ReturnType Cal\_ChecksumUpdate(

**8.3.10.2 Cal\_ChecksumUpdate**

)

**[SWS\_Cal\_00341]** ⌈

*Service ID[hex]:* 0x29

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Syntax:* Cal\_ReturnType Cal\_ChecksumStart(

Cal\_ConfigIdType cfgId,

*Return value:* Cal\_ReturnType CAL\_E\_OK: Request successful

this state in the context buffer.

[SWS\\_Cal\\_00489](#page-20-4) are applicable to the function Cal\_ChecksumStart.

Cal\_ConfigIdType cfgId,

const uint8\* dataPtr, uint32 dataLength

atp.Status=obsolete

**8.3.10.1 Cal\_ChecksumStart**

**[SWS\_Cal\_00335]** ⌈

*Service ID[hex]:* 0x28

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

The goal of checksum algorithms is to detect accidental modification such as corruption to stored data or errors in a communication channel. They are not designed to detect intentional corruption by a malicious agent. Indeed, many

checksum algorithms can be easily inverted, in the sense that one can easily modify

Cal\_ChecksumCtxBufType contextBuffer

*Parameters (in):* cfgId Holds the identifier of the CAL module configuration which

*Parameters (out):* contextBuffer Holds the pointer to the buffer in which the context of this service can be stored.

*Description:* This function shall be used to initialize the checksum service of the CAL module.

Regarding error detection, the requirements [SWS\\_Cal\\_00064,](#page-20-2) [SWS\\_Cal\\_00488](#page-20-3) and

Cal\_ChecksumCtxBufType contextBuffer,

CAL\_E\_NOT\_OK: Request failed

The function shall initialize the context buffer given by "contextBuffer", call the function Cpl\_<Primitive>Start of the primitive which is identified by the "cfgId" and

return the value returned by that function. If Cpl\_<Primitive>Start returned successfully, the function shall set the state of this service to "active", and store

has to be used during the checksum computation.

65 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

*Parameters (in):* cfgId Holds the identifier of the CAL module configuration which has

to be used during the checksum computation.

dataPtr Holds a pointer to the data for which the checksum shall be

contextBuffer Holds the pointer to the buffer in which the context of this

If the service state given by the context buffer is "idle", the function has to return

Otherwise, this function shall call the function Cpl\_<Primitive>Update of the primitive which is identified by the "cfgId", and return the value returned by that

CAL\_E\_NOT\_OK: Request failed

dataLength Contains the length of the input data in bytes.

service can be stored.

*Description:* This function shall be used to feed the checksum service with the input data.

The checksum computation is done by the underlying primitive.

Regarding error detection, the requirements [SWS\\_Cal\\_00064,](#page-20-2) [SWS\\_Cal\\_00488](#page-20-3) and

Cal\_ChecksumCtxBufType contextBuffer,

allowed or not.

cfgId Holds the identifier of the CAL module configuration which

TruncationIsAllowed This parameter states whether a truncation of the result is

contextBuffer Holds the pointer to the buffer in which the context of this

resultLengthPtr Holds a pointer to the memory location in which the length

of the buffer provided by resultPtr.

computed checksum shall be stored

resultPtr Holds a pointer to the memory location which will hold the

CAL\_E\_NOT\_OK: Request failed

TRUE: Truncation is allowed. FALSE: Truncation is not allowed.

service can be stored.

information is stored.

has to be used during the checksum computation.

On calling this function this parameter shall contain the size

result of the checksum calculation. If the result does not fit

CAL\_E\_SMALL\_BUFFER: The provided buffer is too small

On returning from this function the actual length of the

into the given buffer, the result shall be truncated.

[SWS\\_Cal\\_00489](#page-20-4) are applicable to the function Cal\_ChecksumUpdate.

Cal\_ConfigIdType cfgId,

uint32\* resultLengthPtr, boolean TruncationIsAllowed

uint8\* resultPtr,

calculated.

*Return value:* Cal\_ReturnType CAL\_E\_OK: Request successful

with "CAL\_E\_NOT\_OK".

atp.Status=obsolete

function.

*Service name:* Cal\_ChecksumFinish (obsolete)

*Syntax:* Cal\_ReturnType Cal\_ChecksumFinish(

**Tags:**

**8.3.10.3 Cal\_ChecksumFinish**

)

**[SWS\_Cal\_00348]** ⌈

*Service ID[hex]:* 0x2A

*Parameters (in):*

*Parameters (inout):*

*Parameters (out):*

*Return value:*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Parameters (inout):*

⌋ ()

*Parameters (out):* None

66 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

Cal\_ReturnType CAL\_E\_OK: Request successful

to store the result, and truncation was not allowed.

If the service state given by the context buffer is "idle", the function has to return

Otherwise, this function shall call the function Cpl\_<Primitive>Finish of the primitive which is identified by the "cfgId", and return the value returned by that function. If Cpl\_<Primitive>Finish returned successfully, the function shall set the state of this service to "idle", and store this state in the context buffer. The

checksum computation is done by the underlying primitive.

⌈ The CAL shall check if the provided buffer is large enough to hold the result of the computation. If the provided buffer is too small and truncation is allowed, the result of the computation shall be truncated to the size of the provided buffer, and CAL\_E\_OK shall be returned. If the provided buffer is too small, and truncation is not allowed,

Regarding error detection, the requirements [SWS\\_Cal\\_00064,](#page-20-2) [SWS\\_Cal\\_00488](#page-20-3) and

In cryptography, a key derivation function (or KDF) is a function which derives one or more secret keys from a secret value and/or other known information such as a

Cal\_KeyDeriveCtxBufType contextBuffer,

key derivation primitive.

cfgId Holds the identifier of the CAL module configuration which has to be used during the key derivation. keyLength Holds the length of the key to be derived by the underlying

iterations Holds the number of iterations to be performed by the underlying key derivation primitive.

CAL\_E\_NOT\_OK: Request failed

<span id="page-66-0"></span>[SWS\\_Cal\\_00489](#page-20-4) are applicable to the function Cal\_ChecksumFinish.

*Description:* This function shall be used to finish the checksum service.

with "CAL\_E\_NOT\_OK".

atp.Status=obsolete

CAL\_E\_SMALL\_BUFFER shall be returned. ⌋ ()

**Tags:**

**[SWS\_Cal\_00674]** {OBSOLETE}

**8.3.11 Key derivation interface**

passphrase or cryptographic key.

**8.3.11.1 Cal\_KeyDeriveStart**

*Service name:* Cal\_KeyDeriveStart (obsolete)

)

None

*Syntax:* Cal\_ReturnType Cal\_KeyDeriveStart(

Cal\_ConfigIdType cfgId,

uint32 keyLength, uint32 iterations

*Return value:* Cal\_ReturnType CAL\_E\_OK: Request successful

**[SWS\_Cal\_00355]** ⌈

*Service ID[hex]:* 0x2B

*Parameters (in):*

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

⌋ ()

67 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

*Parameters (out):* contextBuffer Holds the pointer to the buffer in which the context of this service can be stored.

*Description:* This function shall be used to initialize the key derivation service of the CAL

Regarding error detection, the requirements [SWS\\_Cal\\_00064,](#page-20-2) [SWS\\_Cal\\_00488](#page-20-3) and

Cal\_KeyDeriveCtxBufType contextBuffer,

which to derive a new key. passwordLength Holds the length of the password in bytes.

for the underlying primitive.

saltLength Holds the length of the salt in bytes.

*Return value:* Cal\_ReturnType CAL\_E\_OK: Request successful

with "CAL\_E\_NOT\_OK".

atp.Status=obsolete

function.

**Tags:**

service can be stored.

*Description:* This function shall be used to feed the key derivation service with the input data.

cfgId Holds the identifier of the CAL module configuration which has to be used during the key derivation. passwordPtr Holds a pointer to the password, i.e. the original key, from

saltPtr Holds a pointer to the cryptographic salt, i.e. a random number,

contextBuffer Holds the pointer to the buffer in which the context of this

If the service state given by the context buffer is "idle", the function has to return

Otherwise, this function shall call the function Cpl\_<Primitive>Update of the primitive which is identified by the "cfgId", and return the value returned by that

The key derivation computation is done by the underlying primitive.

CAL\_E\_NOT\_OK: Request failed

The function shall initialize the context buffer given by "contextBuffer", call the function Cpl\_<Primitive>Start of the primitive which is identified by the "cfgId" and

return the value returned by that function. If Cpl\_<Primitive>Start returned successfully, the function shall set the state of this service to "active", and store

module.

**Tags:**

*Service name:* Cal\_KeyDeriveUpdate (obsolete)

*Syntax:* Cal\_ReturnType Cal\_KeyDeriveUpdate(

**8.3.11.2 Cal\_KeyDeriveUpdate**

)

**[SWS\_Cal\_00362]** ⌈

*Service ID[hex]:* 0x2C

*Parameters (out):* None

*Parameters (in):*

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

⌋ ()

this state in the context buffer.

[SWS\\_Cal\\_00489](#page-20-4) are applicable to the function Cal\_KeyDeriveStart.

Cal\_ConfigIdType cfgId,

const uint8\* passwordPtr, uint32 passwordLength, const uint8\* saltPtr, uint32 saltLength

atp.Status=obsolete

68 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

[SWS\\_Cal\\_00489](#page-20-4) are applicable to the function Cal\_KeyDeriveUpdate.

Regarding error detection, the requirements [SWS\\_Cal\\_00064,](#page-20-2) [SWS\\_Cal\\_00488](#page-20-3) and

**8.3.11.3 Cal\_KeyDeriveFinish**

)

*Service name:* Cal\_KeyDeriveFinish (obsolete)

*Syntax:* Cal\_ReturnType Cal\_KeyDeriveFinish(

Cal\_ConfigIdType cfgId,

Cal\_SymKeyType\* keyPtr

*Return value:* Cal\_ReturnType CAL\_E\_OK: Request successful

with "CAL\_E\_NOT\_OK".

atp.Status=obsolete

**Tags:**

**8.3.12.1 Cal\_KeyExchangeCalcPubVal**

)

*Service name:* Cal\_KeyExchangeCalcPubVal (obsolete)

*Syntax:* Cal\_ReturnType Cal\_KeyExchangeCalcPubVal( Cal\_ConfigIdType cfgId,

uint8\* publicValuePtr,

uint32\* publicValueLengthPtr

**8.3.12 Key exchange interface**

or their private secrets.

**[SWS\_Cal\_00377]** ⌈

*Service ID[hex]:* 0x2E

*Description:* This function shall be used to finish the key generation service.

<span id="page-68-0"></span>[SWS\\_Cal\\_00489](#page-20-4) are applicable to the function Cal\_KeyDeriveFinish.

Cal\_KeyDeriveCtxBufType contextBuffer,

*Parameters (in):* cfgId Holds the identifier of the CAL module configuration which

*Parameters (out):* keyPtr Holds a pointer to the memory location which will hold the

derivation computation is done by the underlying primitive.

Regarding error detection, the requirements [SWS\\_Cal\\_00064,](#page-20-2) [SWS\\_Cal\\_00488](#page-20-3) and

Two users that each have a private secret can use a key exchange protocol to obtain a common secret, e.g. a key for a symmetric-key algorithm, without telling each other their private secret and without any listener being able to obtain the common secret

service can be stored.

result of the key derivation.

has to be used during the key derivation.

contextBuffer Holds the pointer to the buffer in which the context of this

CAL\_E\_NOT\_OK: Request failed

Otherwise, this function shall call the function Cpl\_<Primitive>Finish of the primitive which is identified by the "cfgId", and return the value returned by that function. If Cpl\_<Primitive>Finish returned successfully, the function shall set the state of this service to "idle", and store this state in the context buffer. The key

If the service state given by the context buffer is "idle", the function has to return

**[SWS\_Cal\_00371]** ⌈

*Service ID[hex]:* 0x2D

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

69 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

const Cal\_KeyExchangeBaseType\* basePtr,

const Cal\_KeyExchangePrivateType\* privateValuePtr,

On calling this function this parameter shall contain the size

CAL\_E\_SMALL\_BUFFER: The provided buffer is too small

On returning from this function the actual length of the

cfgId Holds the identifier of the CAL module configuration that has to be used during the key exchange.

publicValueLengthPtr Holds a pointer to the memory location in which the length

of the buffer provided by publicValuePtr.

calculated public value shall be stored.

CAL\_E\_NOT\_OK: Request failed

The function shall call the function Cpl\_<Primitive> of the primitive which is identified by the "cfgId" and return the value returned by that function.

Cal\_KeyExchangeCalcSecretCtxBufType contextBuffer,

const Cal\_KeyExchangePrivateType\* privateValuePtr

cfgId Holds the identifier of the CAL module configuration that has to be used during the key exchange. basePtr Holds a pointer to the base information known to both users of

privateValuePtr Holds a pointer to the private information known only to the current user of the key exchange protocol.

public value of the key exchange protocol.

basePtr Holds a pointer to the base information known to both users of the key exchange protocol. privateValuePtr Holds a pointer to the private information known only to the current user of the key exchange protocol.

information is stored.

*Parameters (out):* publicValuePtr Holds a pointer to the memory location which will hold the

to store the result. *Description:* This function shall be used to start the public value calculation service of the CAL

⌈ The CAL shall check if the provided buffer is large enough to hold the result of the computation. If the provided buffer is too small, CAL\_E\_SMALL\_BUFFER shall be

Regarding error detection, the requirements [SWS\\_Cal\\_00064,](#page-20-2) [SWS\\_Cal\\_00488](#page-20-3) and

const Cal\_KeyExchangeBaseType\* basePtr,

the key exchange protocol.

[SWS\\_Cal\\_00489](#page-20-4) are applicable to the function Cal\_KeyExchangeCalcPubVal.

*Syntax:* Cal\_ReturnType Cal\_KeyExchangeCalcSecretStart( Cal\_ConfigIdType cfgId,

Cal\_ReturnType CAL\_E\_OK: Request successful

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

module.

**Tags:**

atp.Status=obsolete

**8.3.12.2 Cal\_KeyExchangeCalcSecretStart**

)

None

*Service name:* Cal\_KeyExchangeCalcSecretStart (obsolete)

*Parameters (in):*

*Parameters (inout):*

*Return value:*

**[SWS\_Cal\_00675]** 

**[SWS\_Cal\_00396]** ⌈

*Service ID[hex]:* 0x2F

*Parameters (in):*

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

returned. ⌋ ()

⌋ ()

70 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

*Parameters (out):* contextBuffer Holds the pointer to the buffer in which the context of this service can be stored.

*Description:* This function shall be used to initialize the key exchange service of the CAL

Regarding error detection, the requirements [SWS\\_Cal\\_00064,](#page-20-2) [SWS\\_Cal\\_00488](#page-20-3) and [SWS\\_Cal\\_00489](#page-20-4) are applicable to the function Cal\_KeyExchangeCalcSecretStart.

> const uint8\* partnerPublicValuePtr, uint32 partnerPublicValueLength

> > bytes.

*Description:* This function shall be used to feed the key exchange service with the public value coming from the partner of the key exchange protocol.

CAL\_E\_NOT\_OK: Request failed

The function shall initialize the context buffer given by "contextBuffer", call the function Cpl\_<Primitive>Start of the primitive which is identified by the "cfgId" and return the value returned by that function. If Cpl\_<Primitive>Start returned successfully, the function shall set the state of this service to "active", and store

Cal\_KeyExchangeCalcSecretCtxBufType contextBuffer,

cfgId Holds the identifier of the CAL module configuration

partnerPublicValuePtr Holds a pointer to the data representing the public

partnerPublicValueLength Contains the length of the part of the partner value in

contextBuffer Holds the pointer to the buffer in which the context of this service can be stored.

If the service state given by the context buffer is "idle", the function has to return

Otherwise, this function shall call the function Cpl\_<Primitive>Update of the primitive which is identified by the "cfgId", and return the value returned by that

The calculation of the shared secret is done by the underlying primitive.

that has to be used during the key exchange.

value of the key exchange partner.

CAL\_E\_NOT\_OK: Request failed

*Return value:* Cal\_ReturnType CAL\_E\_OK: Request successful

this state in the context buffer.

atp.Status=obsolete

**8.3.12.3 Cal\_KeyExchangeCalcSecretUpdate**

*Service name:* Cal\_KeyExchangeCalcSecretUpdate (obsolete)

*Syntax:* Cal\_ReturnType Cal\_KeyExchangeCalcSecretUpdate( Cal\_ConfigIdType cfgId,

*Return value:* Cal\_ReturnType CAL\_E\_OK: Request successful

with "CAL\_E\_NOT\_OK".

atp.Status=obsolete

function.

**Tags:**

module.

**Tags:**

)

⌋ ()

**[SWS\_Cal\_00404]** ⌈

*Service ID[hex]:* 0x30

*Parameters (out):* None

*Parameters (in):*

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

71 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

Regarding error detection, the requirements [SWS\\_Cal\\_00064,](#page-20-2) [SWS\\_Cal\\_00488](#page-20-3) and [SWS\\_Cal\\_00489](#page-20-4) are applicable to the function Cal\_KeyExchangeCalcSecretUpdate.

Cal\_KeyExchangeCalcSecretCtxBufType contextBuffer,

cfgId Holds the identifier of the CAL module configuration that

TruncationIsAllowed This parameter states whether a truncation of the result

TRUE: Truncation is allowed. FALSE: Truncation is not allowed.

contextBuffer Holds the pointer to the buffer in which the context of this

computed value shall be stored.

CAL\_E\_NOT\_OK: Request failed

If the service state given by the context buffer is "idle", the function has to return

Otherwise, this function shall call the function Cpl\_<Primitive>Finish of the primitive which is identified by the "cfgId", and return the value returned by that function. If Cpl\_<Primitive>Finish returned successfully, the function shall set the state of this service to "idle", and store this state in the context buffer. The

calculation of the shared secret is done by the underlying primitive.

sharedSecretPtr Holds a pointer to the memory location which will hold

shall be truncated.

Cal\_ReturnType CAL\_E\_OK: Request successful

*Description:* This function shall be used to finish the key exchange service.

with "CAL\_E\_NOT\_OK".

atp.Status=obsolete

**Tags:**

is allowed or not.

service can be stored. sharedSecretLengthPtr Holds a pointer to the memory location in which the length information is stored.

has to be used during the key exchange.

On calling this function this parameter shall contain the

On returning from this function the actual length of the

the result of the key exchange. If the result does not fit into the given buffer, and truncation is allowed, the result

CAL\_E\_SMALL\_BUFFER: The provided buffer is too small to store the result, and truncation was not allowed.

size of the buffer provided by sharedSecretPtr.

**8.3.12.4 Cal\_KeyExchangeCalcSecretFinish**

)

*Service name:* Cal\_KeyExchangeCalcSecretFinish (obsolete)

*Syntax:* Cal\_ReturnType Cal\_KeyExchangeCalcSecretFinish( Cal\_ConfigIdType cfgId,

uint8\* sharedSecretPtr,

uint32\* sharedSecretLengthPtr, boolean TruncationIsAllowed

**[SWS\_Cal\_00411]** ⌈

*Service ID[hex]:* 0x31

*Parameters (in):*

*Parameters (inout):*

*Parameters (out):*

*Return value:*

⌋ ()

**[SWS\_Cal\_00676]** 

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

72 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

⌈ The CAL shall check if the provided buffer is large enough to hold the result of the computation. If the provided buffer is too small and truncation is allowed, the result of the computation shall be truncated to the size of the provided buffer, and CAL\_E\_OK

shall be returned. If the provided buffer is too small, and truncation is not allowed,

Regarding error detection, the requirements [SWS\\_Cal\\_00064,](#page-20-2) [SWS\\_Cal\\_00488](#page-20-3) and [SWS\\_Cal\\_00489](#page-20-4) are applicable to the function Cal\_KeyExchangeCalcSecretFinish.

Symmetrical key extract interface is used to extract a symmetrical key structure from

Note that this interface may be used for key transport purposes. In this case, any necessary auxiliary

Cal\_SymKeyExtractCtxBufType contextBuffer

has to be used during the key extraction.

CAL\_E\_NOT\_OK: Request failed

The function shall initialize the context buffer given by "contextBuffer", call the function Cpl\_<Primitive>Start of the primitive which is identified by the "cfgId" and

return the value returned by that function. If Cpl\_<Primitive>Start returned successfully, the function shall set the state of this service to "active", and store

*Parameters (in):* cfgId Holds the identifier of the CAL module configuration which

*Parameters (out):* contextBuffer Holds the pointer to the buffer in which the context of this service can be stored.

*Description:* This function shall be used to initialize the symmetrical key extraction service of

Regarding error detection, the requirements [SWS\\_Cal\\_00064,](#page-20-2) [SWS\\_Cal\\_00488](#page-20-3) and

[SWS\\_Cal\\_00489](#page-20-4) are applicable to the function Cal\_SymKeyExtractStart.

information (e.g., wrapping key, shared information, randomness) will have to be encoded

CAL\_E\_SMALL\_BUFFER shall be returned. ⌋ ()

<span id="page-72-0"></span>**8.3.13 Symmetrical key extract interface**

**8.3.13.1 Cal\_SymKeyExtractStart**

)

None

**Tags:**

**8.3.13.2 Cal\_SymKeyExtractUpdate**

**[SWS\_Cal\_00425]** ⌈

the CAL module.

unambiguously into the data provided in the dataPtr buffer.

*Service name:* Cal\_SymKeyExtractStart (obsolete)

*Syntax:* Cal\_ReturnType Cal\_SymKeyExtractStart(

*Return value:* Cal\_ReturnType CAL\_E\_OK: Request successful

this state in the context buffer.

*Syntax:* Cal\_ReturnType Cal\_SymKeyExtractUpdate(

Cal\_ConfigIdType cfgId,

const uint8\* dataPtr,

atp.Status=obsolete

*Service name:* Cal\_SymKeyExtractUpdate (obsolete)

Cal\_ConfigIdType cfgId,

certain data sources.

**[SWS\_Cal\_00418]** ⌈

*Service ID[hex]:* 0x32

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

73 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

Cal\_SymKeyExtractCtxBufType contextBuffer,

cfgId Holds the identifier of the CAL module configuration which has to

key will be extracted in a CAL-conforming format.

contextBuffer Holds the pointer to the buffer in which the context of this service

If the service state given by the context buffer is "idle", the function has to return

Otherwise, this function shall call the function Cpl\_<Primitive>Update of the primitive which is identified by the "cfgId", and return the value returned by that function. The calculation of the extraction algorithm is done by the underlying

which cannot be used directly by the CAL. From this data the

dataPtr Holds a pointer to the data which contains the key in a format

be used during the key extraction.

CAL\_E\_NOT\_OK: Request failed

dataLength Holds the length of the data in bytes.

*Description:* This function shall be used to feed the symmetrical key extraction service with

Regarding error detection, the requirements [SWS\\_Cal\\_00064,](#page-20-2) [SWS\\_Cal\\_00488](#page-20-3) and

Cal\_SymKeyExtractCtxBufType contextBuffer,

has to be used during the key extraction.

contextBuffer Holds the pointer to the buffer in which the context of this

[SWS\\_Cal\\_00489](#page-20-4) are applicable to the function Cal\_SymKeyExtractUpdate.

can be stored.

uint32 dataLength

*Return value:* Cal\_ReturnType CAL\_E\_OK: Request successful

with "CAL\_E\_NOT\_OK".

atp.Status=obsolete

*Service name:* Cal\_SymKeyExtractFinish (obsolete)

*Syntax:* Cal\_ReturnType Cal\_SymKeyExtractFinish(

*Return value:* Cal\_ReturnType CAL\_E\_OK: Request successful

with "CAL\_E\_NOT\_OK".

Cal\_ConfigIdType cfgId,

Cal\_SymKeyType\* keyPtr

input data.

primitive. **Tags:**

**8.3.13.3 Cal\_SymKeyExtractFinish**

)

**[SWS\_Cal\_00432]** ⌈

*Service ID[hex]:* 0x34

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

)

*Service ID[hex]:* 0x33

*Parameters (out):* None

*Parameters (in):*

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

74 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

*Parameters (in):* cfgId Holds the identifier of the CAL module configuration which

*Parameters (out):* keyPtr Holds a pointer to a structure where the result (i.e. the

*Description:* This function shall be used to finish the symmetrical key extraction service.

service can be stored.

symmetrical key) is stored in.

CAL\_E\_NOT\_OK: Request failed

If the service state given by the context buffer is "idle", the function has to return

Otherwise, this function shall call the function Cpl\_<Primitive>Finish of the primitive which is identified by the "cfgId", and return the value returned by that function. If Cpl\_<Primitive>Finish returned successfully, the function shall set the state of this service to "idle", and store this state in the context buffer. The calculation of the extraction algorithm is done by the underlying primitive.

Regarding error detection, the requirements [SWS\\_Cal\\_00064,](#page-20-2) [SWS\\_Cal\\_00488](#page-20-3) and

Symmetrical key wrapping interface is used to export a symmetrical key structure, e.g. to be used on a different device. To be able to use symmetric and asymmetric

Cal\_SymKeyWrapSymCtxBufType contextBuffer,

cfgId Holds the identifier of the CAL module configuration which has to be used during the key wrapping.

keyPtr Holds a pointer to the symmetric key to be wrapped.

CAL\_E\_NOT\_OK: request failed

The function shall initialize the context buffer given by "contextBuffer", call the function Cpl\_<Primitive>Start of the primitive which is identified by the "cfgId" and

return the value returned by that function. If Cpl\_<Primitive>Start returned successfully, the function shall set the state of this service to "active", and store

wrappingKeyPtr Holds a pointer to the key used for wrapping.

*Parameters (out):* contextBuffer Holds the pointer to the buffer in which the context of this service can be stored.

*Description:* This interface shall be used to initialize the symmetrical key wrapping service of

const Cal\_SymKeyType\* wrappingKeyPtr

<span id="page-74-0"></span>[SWS\\_Cal\\_00489](#page-20-4) are applicable to the funcion Cal\_SymKeyExtractFinish.

**Tags:**

**8.3.14 Symmetrical key wrapping interface**

**8.3.14.1 Cal\_SymKeyWrapSymStart**

)

None

**Tags:**

**[SWS\_Cal\_00744]** ⌈

*Service ID[hex]:* 0x3c

*Parameters (in):*

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

⌋ ()

atp.Status=obsolete

wrapping keys, two different interfaces are standardised.

*Syntax:* Cal\_ReturnType Cal\_SymKeyWrapSymStart(

*Return value:* Cal\_ReturnType CAL\_E\_OK: request successful

this state in the context buffer.

atp.Status=obsolete

the CAL module.

Cal\_ConfigIdType cfgId,

const Cal\_SymKeyType\* keyPtr,

*Service name:* Cal\_SymKeyWrapSymStart (obsolete)

75 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

Regarding error detection, the requirements [SWS\\_Cal\\_00064,](#page-20-2) [SWS\\_Cal\\_00488](#page-20-3) and

Cal\_SymKeyWrapSymCtxBufType contextBuffer,

*Parameters (in):* cfgId Holds the identifier of the CAL module configuration which has to be used during the key wrapping.

can be stored.

information is stored.

value shall be stored.

buffer provided by dataPtr.

result has been retrieved.

*Description:* This interface shall be used to retrieve the result of the key wrapping operation

from the symmetrical key wrapping service.

CAL\_E\_NOT\_OK: request failed

contextBuffer Holds the pointer to the buffer in which the context of this service

On calling this function this parameter shall contain the size of the

When the request has finished, the actual length of the computed

chunk of the result of the key wrapping. If the result does not fit into the given buffer, the caller shall call the service again, until \*dataLengthPtr is equal to zero, indicating that the complete

dataLengthPtr Holds a pointer to the memory location in which the length

dataPtr Holds a pointer to the memory location which will hold the first

If the service state given by the context buffer is "idle", the function has to return

Otherwise, this function shall call the function Cpl\_<Primitive>Update of the primitive which is identified by the "cfgId", and return the value returned by that function. The calculation of the wrapping algorithm is done by the underlying

[SWS\\_Cal\\_00489](#page-20-4) are applicable.

**[SWS\_Cal\_00745]** ⌈

*Service ID[hex]:* 0x3d

*Parameters (inout):*

*Parameters (out):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

**8.3.14.2 Cal\_SymKeyWrapSymUpdate**

)

*Service name:* Cal\_SymKeyWrapSymUpdate (obsolete)

*Syntax:* Cal\_ReturnType Cal\_SymKeyWrapSymUpdate(

uint8\* dataPtr,

*Return value:* Cal\_ReturnType CAL\_E\_OK: request successful

with "CAL\_E\_NOT\_OK".

atp.Status=obsolete

*Service name:* Cal\_SymKeyWrapSymFinish (obsolete)

*Syntax:* Cal\_ReturnType Cal\_SymKeyWrapSymFinish(

Cal\_ConfigIdType cfgId,

primitive. **Tags:**

**8.3.14.3 Cal\_SymKeyWrapSymFinish**

[SWS\\_Cal\\_00489](#page-20-4) are applicable.

**[SWS\_Cal\_00746]** ⌈

Cal\_ConfigIdType cfgId,

uint32\* dataLengthPtr

76 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

Cal\_SymKeyWrapSymCtxBufType contextBuffer

Regarding error detection, the requirements [SWS\\_Cal\\_00064,](#page-20-2) [SWS\\_Cal\\_00488](#page-20-3) and

)

*Service ID[hex]:* 0x3e

*Parameters (out):* None

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

77 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

*Parameters (out):* contextBuffer Holds the pointer to the buffer in which the context of this service can be stored.

*Description:* This interface shall be used to initialize the symmetrical key wrapping service of

*Parameters (in):* cfgId Holds the identifier of the CAL module configuration which

*Description:* This interface shall be used to finish the symmetrical key wrapping service.

Regarding error detection, the requirements [SWS\\_Cal\\_00064,](#page-20-2) [SWS\\_Cal\\_00488](#page-20-3) and

Cal\_SymKeyWrapAsymCtxBufType contextBuffer,

const Cal\_AsymPublicKeyType\* wrappingKeyPtr

cfgId Holds the identifier of the CSM module configuration which has to be used during the key wrapping.

keyPtr Holds a pointer to the symmetric key to be wrapped. wrappingKeyPtr Holds a pointer to the public key used for wrapping.

CAL\_E\_NOT\_OK: request failed

The function shall initialize the context buffer given by "contextBuffer", call the function Cpl\_<Primitive>Start of the primitive which is identified by the "cfgId" and

return the value returned by that function. If Cpl\_<Primitive>Start returned

*Return value:* Cal\_ReturnType CAL\_E\_OK: request successful

with "CAL\_E\_NOT\_OK".

atp.Status=obsolete

*Service name:* Cal\_SymKeyWrapAsymStart (obsolete)

*Syntax:* Cal\_ReturnType Cal\_SymKeyWrapAsymStart(

*Return value:* Cal\_ReturnType CAL\_E\_OK: request successful

the CAL module.

Cal\_ConfigIdType cfgId,

const Cal\_SymKeyType\* keyPtr,

**Tags:**

**8.3.14.4 Cal\_SymKeyWrapAsymStart**

)

None

[SWS\\_Cal\\_00489](#page-20-4) are applicable.

**[SWS\_Cal\_00747]** ⌈

*Service ID[hex]:* 0x3f

*Parameters (in):*

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

service can be stored.

has to be used during the key wrapping.

contextBuffer Holds the pointer to the buffer in which the context of this

CAL\_E\_NOT\_OK: request failed

Otherwise, this function shall call the function Cpl\_<Primitive>Finish of the primitive which is identified by the "cfgId", and return the value returned by that function. If Cpl\_<Primitive>Finish returned successfully, the function shall set the state of this service to "idle", and store this state in the context buffer. The calculation of the wrapping algorithm is done by the underlying primitive.

If the service state given by the context buffer is "idle", the function has to return

successfully, the function shall set the state of this service to "active", and store

Regarding error detection, the requirements [SWS\\_Cal\\_00064,](#page-20-2) [SWS\\_Cal\\_00488](#page-20-3) and

Cal\_SymKeyWrapAsymCtxBufType contextBuffer,

*Parameters (in):* cfgId Holds the identifier of the CAL module configuration which has to be used during the key wrapping.

can be stored.

information is stored.

result has been retrieved.

*Description:* This interface shall be used to retrieve the result of the key wrapping operation

from the symmetrical key wrapping service.

CAL\_E\_NOT\_OK: request failed

contextBuffer Holds the pointer to the buffer in which the context of this service

dataLengthPtr Holds a pointer to the memory location in which the length

dataPtr Holds a pointer to the memory location which will hold the first

If the service state given by the context buffer is "idle", the function has to return

Otherwise, this function shall call the function Cpl\_<Primitive>Update of the primitive which is identified by the "cfgId", and return the value returned by that function. The calculation of the wrapping algorithm is done by the underlying

chunk of the result of the key wrapping. If the result does not fit into the given buffer, the caller shall call the service again, until \*dataLengthPtr is equal to zero, indicating that the complete

this state in the context buffer.

atp.Status=obsolete

*Service name:* Cal\_SymKeyWrapAsymUpdate (obsolete)

*Syntax:* Cal\_ReturnType Cal\_SymKeyWrapAsymUpdate(

uint8\* dataPtr,

*Return value:* Cal\_ReturnType CAL\_E\_OK: request successful

with "CAL\_E\_NOT\_OK".

atp.Status=obsolete

*Service name:* Cal\_SymKeyWrapAsymFinish (obsolete)

*Syntax:* Cal\_ReturnType Cal\_SymKeyWrapAsymFinish(

primitive. **Tags:**

**8.3.14.6 Cal\_SymKeyWrapAsymFinish**

[SWS\\_Cal\\_00489](#page-20-4) are applicable.

**[SWS\_Cal\_00749]** ⌈

Cal\_ConfigIdType cfgId,

uint32\* dataLengthPtr

**Tags:**

**8.3.14.5 Cal\_SymKeyWrapAsymUpdate**

[SWS\\_Cal\\_00489](#page-20-4) are applicable.

)

**[SWS\_Cal\_00748]** ⌈

*Service ID[hex]:* 0x40

*Parameters (inout):*

⌋ ()

*Parameters (out):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

⌋ ()

78 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

Regarding error detection, the requirements [SWS\\_Cal\\_00064,](#page-20-2) [SWS\\_Cal\\_00488](#page-20-3) and

Cal\_ConfigIdType cfgId,

*Return value:* Cal\_ReturnType CAL\_E\_OK: request successful

with "CAL\_E\_NOT\_OK".

atp.Status=obsolete

(e.g. public and private key pair) from certain data sources.

**Tags:**

**8.3.15 Asymmetrical key extract interfaces**

unambiguously into the data provided in the dataPtr buffer.

*Service name:* Cal\_AsymPublicKeyExtractStart (obsolete)

**8.3.15.1 Cal\_AsymPublicKeyExtractStart**

)

None

<span id="page-78-0"></span>[SWS\\_Cal\\_00489](#page-20-4) are applicable.

**[SWS\_Cal\_00436]** ⌈

*Service ID[hex]:* 0x35

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

)

*Service ID[hex]:* 0x41

*Parameters (out):* None

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

Cal\_SymKeyWrapAsymCtxBufType contextBuffer

has to be used during the key wrapping.

contextBuffer Holds the pointer to the buffer in which the context of this

CAL\_E\_NOT\_OK: request failed

Otherwise, this function shall call the function Cpl\_<Primitive>Finish of the primitive which is identified by the "cfgId", and return the value returned by that function. If Cpl\_<Primitive>Finish returned successfully, the function shall set the state of this service to "idle", and store this state in the context buffer. The calculation of the wrapping algorithm is done by the underlying primitive.

If the service state given by the context buffer is "idle", the function has to return

*Parameters (in):* cfgId Holds the identifier of the CAL module configuration which

*Description:* This interface shall be used to finish the symmetrical key wrapping service.

Regarding error detection, the requirements [SWS\\_Cal\\_00064,](#page-20-2) [SWS\\_Cal\\_00488](#page-20-3) and

Asymmetrical key extract interface is used to extract an asymmetrical key structure

Note that this interface may be used for key transport purposes. In this case, any necessary auxiliary

Cal\_AsymPublicKeyExtractCtxBufType contextBuffer

to be used during the key extraction.

information (e.g., wrapping key, shared information, randomness) will have to be encoded

*Syntax:* Cal\_ReturnType Cal\_AsymPublicKeyExtractStart( Cal\_ConfigIdType cfgId,

service can be stored.

79 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

*Parameters (out):* contextBuffer Holds the pointer to the buffer in which the context of this service can be stored.

*Parameters (in):* cfgId Holds the identifier of the CAL module configuration which has

*Return value:* Cal\_ReturnType CAL\_E\_OK: Request successful

service of the CAL module.

this state in the context buffer.

atp.Status=obsolete

**8.3.15.2 Cal\_AsymPublicKeyExtractUpdate**

*Service name:* Cal\_AsymPublicKeyExtractUpdate (obsolete)

*Syntax:* Cal\_ReturnType Cal\_AsymPublicKeyExtractUpdate( Cal\_ConfigIdType cfgId,

> const uint8\* dataPtr, uint32 dataLength

**Tags:**

)

⌋ ()

**[SWS\_Cal\_00443]** ⌈

*Service ID[hex]:* 0x36

*Parameters (out):* None

*Parameters (in):*

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

CAL\_E\_NOT\_OK: Request failed

The function shall initialize the context buffer given by "contextBuffer", call the function Cpl\_<Primitive>Start of the primitive which is identified by the "cfgId" and

Cal\_AsymPublicKeyExtractCtxBufType contextBuffer,

cfgId Holds the identifier of the CAL module configuration which has to

which cannot be used directly by the CAL. From this data the key

dataPtr Holds a pointer to the data which contains the key in a format

will be extracted in a CAL-conforming format.

contextBuffer Holds the pointer to the buffer in which the context of this service

If the service state given by the context buffer is "idle", the function has to return

Otherwise, this function shall call the function Cpl\_<Primitive>Update of the primitive which is identified by the "cfgId", and return the value returned by that

The calculation of the extraction algorithm is done by the underlying primitive.

be used during the key extraction.

CAL\_E\_NOT\_OK: Request failed *Description:* This function shall be used to feed the asymmetrical public key extraction service

dataLength Holds the length of the data in bytes.

can be stored.

*Return value:* Cal\_ReturnType CAL\_E\_OK: Request successful

with "CAL\_E\_NOT\_OK".

atp.Status=obsolete

with input data.

function.

**Tags:**

return the value returned by that function. If Cpl\_<Primitive>Start returned successfully, the function shall set the state of this service to "active", and store

*Description:* This function shall be used to initialize the asymmetrical public key extraction

Regarding error detection, the requirements [SWS\\_Cal\\_00064,](#page-20-2) [SWS\\_Cal\\_00488](#page-20-3) and [SWS\\_Cal\\_00489](#page-20-4) are applicable to the function Cal\_AsymPublicKeyExtractStart.

80 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

Regarding error detection, the requirements [SWS\\_Cal\\_00064,](#page-20-2) [SWS\\_Cal\\_00488](#page-20-3) and [SWS\\_Cal\\_00489](#page-20-4) are applicable to the function Cal\_AsymPublicKeyExtractUpdate.

**8.3.15.3 Cal\_AsymPublicKeyExtractFinish**

)

*Service name:* Cal\_AsymPublicKeyExtractFinish (obsolete)

*Syntax:* Cal\_ReturnType Cal\_AsymPublicKeyExtractFinish( Cal\_ConfigIdType cfgId,

Cal\_AsymPublicKeyType\* keyPtr

*Parameters (in):* cfgId Holds the identifier of the CAL module configuration which

*Parameters (out):* keyPtr Holds a pointer to a structure where the result (i.e. the

*Return value:* Cal\_ReturnType CAL\_E\_OK: Request successful

with "CAL\_E\_NOT\_OK".

atp.Status=obsolete

*Service name:* Cal\_AsymPrivateKeyExtractStart (obsolete)

*Syntax:* Cal\_ReturnType Cal\_AsymPrivateKeyExtractStart( Cal\_ConfigIdType cfgId,

*Return value:* Cal\_ReturnType CAL\_E\_OK: Request successful

**Tags:**

**8.3.15.4 Cal\_AsymPrivateKeyExtractStart**

)

None

service can be stored.

*Description:* This function shall be used to finish the asymmetrical public key extraction service.

Regarding error detection, the requirements [SWS\\_Cal\\_00064,](#page-20-2) [SWS\\_Cal\\_00488](#page-20-3) and [SWS\\_Cal\\_00489](#page-20-4) are applicable to the function Cal\_AsymPublicKeyExtractFinish.

symmetrical key) is stored in.

CAL\_E\_NOT\_OK: Request failed

Otherwise, this function shall call the function Cpl\_<Primitive>Finish of the primitive which is identified by the "cfgId", and return the value returned by that function. If Cpl\_<Primitive>Finish returned successfully, the function shall set the state of this service to "idle", and store this state in the context buffer. The calculation of the extraction algorithm is done by the underlying primitive.

Cal\_AsymPrivateKeyExtractCtxBufType contextBuffer

to be used during the key extraction.

CAL\_E\_NOT\_OK: Request failed

If the service state given by the context buffer is "idle", the function has to return

Cal\_AsymPublicKeyExtractCtxBufType contextBuffer,

has to be used during the key extraction.

contextBuffer Holds the pointer to the buffer in which the context of this

**[SWS\_Cal\_00450]** ⌈

*Service ID[hex]:* 0x37

*Parameters (inout):*

⌋ ()

**[SWS\_Cal\_00680]** ⌈

*Service ID[hex]:* 0x38

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

81 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

*Description:* This function shall be used to initialize the asymmetrical private key extraction

*Parameters (out):* contextBuffer Holds the pointer to the buffer in which the context of this service can be stored.

*Parameters (in):* cfgId Holds the identifier of the CAL module configuration which has

The function shall initialize the context buffer given by "contextBuffer", call the function Cpl\_<Primitive>Start of the primitive which is identified by the "cfgId" and

Cal\_AsymPrivateKeyExtractCtxBufType contextBuffer,

cfgId Holds the identifier of the CAL module configuration which has to

which cannot be used directly by the CAL. From this data the key

dataPtr Holds a pointer to the data which contains the key in a format

will be extracted in a CAL-conforming format.

contextBuffer Holds the pointer to the buffer in which the context of this service

If the service state given by the context buffer is "idle", the function has to return

Otherwise, this function shall call the function Cpl\_<Primitive>Update of the primitive which is identified by the "cfgId", and return the value returned by that

The calculation of the extraction algorithm is done by the underlying primitive.

be used during the key extraction.

CAL\_E\_NOT\_OK: Request failed *Description:* This function shall be used to feed the asymmetrical private key extraction service

dataLength Holds the length of the data in bytes.

can be stored.

*Return value:* Cal\_ReturnType CAL\_E\_OK: Request successful

with "CAL\_E\_NOT\_OK".

atp.Status=obsolete

with input data.

function.

**Tags:**

return the value returned by that function. If Cpl\_<Primitive>Start returned successfully, the function shall set the state of this service to "active", and store

Regarding error detection, the requirements [SWS\\_Cal\\_00064,](#page-20-2) [SWS\\_Cal\\_00488](#page-20-3) and [SWS\\_Cal\\_00489](#page-20-4) are applicable to the function Cal\_AsymPrivateKeyExtractStart.

service of the CAL module.

this state in the context buffer.

atp.Status=obsolete

**8.3.15.5 Cal\_AsymPrivateKeyExtractUpdate**

*Service name:* Cal\_AsymPrivateKeyExtractUpdate (obsolete)

*Syntax:* Cal\_ReturnType Cal\_AsymPrivateKeyExtractUpdate( Cal\_ConfigIdType cfgId,

> const uint8\* dataPtr, uint32 dataLength

**Tags:**

)

⌋ ()

**[SWS\_Cal\_00682]** ⌈

*Service ID[hex]:* 0x39

*Parameters (out):* None

*Parameters (in):*

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

82 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

Regarding error detection, the requirements [SWS\\_Cal\\_00064,](#page-20-2) [SWS\\_Cal\\_00488](#page-20-3) and [SWS\\_Cal\\_00489](#page-20-4) are applicable to the function Cal\_AsymPrivateKeyExtractUpdate.

**8.3.15.6 Cal\_AsymPrivateKeyExtractFinish**

)

service.

**Tags:**

*Service name:* Cal\_AsymPrivateKeyExtractFinish (obsolete)

*Syntax:* Cal\_ReturnType Cal\_AsymPrivateKeyExtractFinish( Cal\_ConfigIdType cfgId,

Cal\_AsymPrivateKeyType\* keyPtr

*Parameters (in):* cfgId Holds the identifier of the CAL module configuration which has

service can be stored.

symmetrical key) is stored in.

CAL\_E\_NOT\_OK: Request failed

Otherwise, this function shall call the function Cpl\_<Primitive>Finish of the primitive which is identified by the "cfgId", and return the value returned by that function. If Cpl\_<Primitive>Finish returned successfully, the function shall set the state of this service to "idle", and store this state in the context buffer. The calculation of the extraction algorithm is done by the underlying primitive.

If the service state given by the context buffer is "idle", the function has to return

*Parameters (out):* keyPtr Holds a pointer to a structure where the result (i.e. the

*Description:* This function shall be used to finish the asymmetrical private key extraction

Regarding error detection, the requirements [SWS\\_Cal\\_00064,](#page-20-2) [SWS\\_Cal\\_00488](#page-20-3) and [SWS\\_Cal\\_00489](#page-20-4) are applicable to the function Cal\_AsymPrivateKeyExtractFinish.

Asymmetrical key wrapping interface is used to export a (asymmetric) private key structure, e.g. to be used on a different device. To be able to use symmetric and

asymmetric wrapping keys, two different interfaces are standardised.

*Syntax:* Cal\_ReturnType Cal\_AsymPrivateKeyWrapSymStart( Cal\_ConfigIdType cfgId,

*Return value:* Cal\_ReturnType CAL\_E\_OK: Request successful

with "CAL\_E\_NOT\_OK".

atp.Status=obsolete

<span id="page-82-0"></span>**8.3.16 Asymmetrical key wrapping interface**

**8.3.16.1 Cal\_AsymPrivateKeyWrapSymStart**

)

*Service name:* Cal\_AsymPrivateKeyWrapSymStart (obsolete)

**[SWS\_Cal\_00750]** ⌈

*Service ID[hex]:* 0x42

Cal\_AsymPrivateKeyExtractCtxBufType contextBuffer,

to be used during the key extraction.

contextBuffer Holds the pointer to the buffer in which the context of this

**[SWS\_Cal\_00684]** ⌈

*Service ID[hex]:* 0x3A

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

83 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

const Cal\_AsymPrivateKeyType\* keyPtr, const Cal\_SymKeyType\* wrappingKeyPtr

Cal\_AsymPrivateKeyWrapSymCtxBufType contextBuffer,

cfgId Holds the identifier of the CAL module configuration which has to be used during the key wrapping.

keyPtr Holds a pointer to the private key to be wrapped. wrappingKeyPtr Holds a pointer to the key used for wrapping.

CAL\_E\_NOT\_OK: request failed

The function shall initialize the context buffer given by "contextBuffer", call the function Cpl\_<Primitive>Start of the primitive which is identified by the "cfgId" and

Cal\_AsymPrivateKeyWrapSymCtxBufType contextBuffer,

contextBuffer Holds the pointer to the buffer in which the context of this service

On calling this function this parameter shall contain the size of the

chunk of the result of the key wrapping. If the result does not fit into the given buffer, the caller shall call the service again, until \*dataLengthPtr is equal to zero, indicating that the complete

dataLengthPtr Holds a pointer to the memory location in which the length

dataPtr Holds a pointer to the memory location which will hold the first

return the value returned by that function. If Cpl\_<Primitive>Start returned successfully, the function shall set the state of this service to "active", and store

*Parameters (out):* contextBuffer Holds the pointer to the buffer in which the context of this service can be stored.

*Description:* This interface shall be used to initialize the asymmetrical key wrapping service of

Regarding error detection, the requirements [SWS\\_Cal\\_00064,](#page-20-2) [SWS\\_Cal\\_00488](#page-20-3) and

*Parameters (in):* cfgId Holds the identifier of the CAL module configuration which has to be used during the key wrapping.

can be stored.

information is stored.

buffer provided by dataPtr.

*Return value:* Cal\_ReturnType CAL\_E\_OK: request successful

this state in the context buffer.

atp.Status=obsolete

**8.3.16.2 Cal\_AsymPrivateKeyWrapSymUpdate**

*Service name:* Cal\_AsymPrivateKeyWrapSymUpdate (obsolete)

uint8\* dataPtr,

*Return value:* Cal\_ReturnType CAL\_E\_OK: request successful

*Syntax:* Cal\_ReturnType Cal\_AsymPrivateKeyWrapSymUpdate( Cal\_ConfigIdType cfgId,

uint32\* dataLengthPtr

the CAL module.

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

None

**Tags:**

[SWS\\_Cal\\_00489](#page-20-4) are applicable.

)

**[SWS\_Cal\_00751]** ⌈

*Service ID[hex]:* 0x43

*Parameters (inout):*

*Parameters (out):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Parameters (in):*

*Parameters (inout):*

⌋ ()

84 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

*Description:* This interface shall be used to retrieve the result of the key wrapping operation

from the asymmetrical key wrapping service.

result has been retrieved.

CAL\_E\_NOT\_OK: request failed

If the service state given by the context buffer is "idle", the function has to return

Otherwise, this function shall call the function Cpl\_<Primitive>Update of the primitive which is identified by the "cfgId", and return the value returned by that function. The calculation of the wrapping algorithm is done by the underlying

Cal\_AsymPrivateKeyWrapSymCtxBufType contextBuffer

to be used during the key wrapping.

CAL\_E\_NOT\_OK: request failed

Otherwise, this function shall call the function Cpl\_<Primitive>Finish of the primitive which is identified by the "cfgId", and return the value returned by that function. If Cpl\_<Primitive>Finish returned successfully, the function shall set the state of this service to "idle", and store this state in the context buffer. The calculation of the wrapping algorithm is done by the underlying primitive.

contextBuffer Holds the pointer to the buffer in which the context of this

If the service state given by the context buffer is "idle", the function has to return

Regarding error detection, the requirements [SWS\\_Cal\\_00064,](#page-20-2) [SWS\\_Cal\\_00488](#page-20-3) and

*Parameters (in):* cfgId Holds the identifier of the CAL module configuration which has

service can be stored.

*Description:* This interface shall be used to finish the asymmetrical key wrapping service.

with "CAL\_E\_NOT\_OK".

atp.Status=obsolete

**8.3.16.3 Cal\_AsymPrivateKeyWrapSymFinish**

*Service name:* Cal\_AsymPrivateKeyWrapSymFinish (obsolete)

*Return value:* Cal\_ReturnType CAL\_E\_OK: request successful

with "CAL\_E\_NOT\_OK".

atp.Status=obsolete

**8.3.16.4 Cal\_AsymPrivateKeyWrapAsymStart**

*Service name:* Cal\_AsymPrivateKeyWrapAsymStart (obsolete)

*Syntax:* Cal\_ReturnType Cal\_AsymPrivateKeyWrapAsymStart( Cal\_ConfigIdType cfgId,

**Tags:**

[SWS\\_Cal\\_00489](#page-20-4) are applicable.

**[SWS\_Cal\_00753]** ⌈

*Syntax:* Cal\_ReturnType Cal\_AsymPrivateKeyWrapSymFinish( Cal\_ConfigIdType cfgId,

primitive. **Tags:**

[SWS\\_Cal\\_00489](#page-20-4) are applicable.

)

**[SWS\_Cal\_00752]** ⌈

*Service ID[hex]:* 0x44

*Parameters (out):* None

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

⌋ ()

85 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

Cal\_AsymPrivateKeyWrapAsymCtxBufType contextBuffer,

Regarding error detection, the requirements [SWS\\_Cal\\_00064,](#page-20-2) [SWS\\_Cal\\_00488](#page-20-3) and

const Cal\_AsymPrivateKeyType\* keyPtr,

)

None

**Tags:**

[SWS\\_Cal\\_00489](#page-20-4) are applicable.

)

**[SWS\_Cal\_00754]** ⌈

*Service ID[hex]:* 0x46

*Parameters (inout):*

*Parameters (out):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Service ID[hex]:* 0x45

*Parameters (in):*

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

const Cal\_AsymPublicKeyType\* wrappingKeyPtr

keyPtr Holds a pointer to the private key to be wrapped. wrappingKeyPtr Holds a pointer to the public key used for wrapping.

CAL\_E\_NOT\_OK: request failed

The function shall initialize the context buffer given by "contextBuffer", call the function Cpl\_<Primitive>Start of the primitive which is identified by the "cfgId" and

Cal\_AsymPrivateKeyWrapAsymCtxBufType contextBuffer,

contextBuffer Holds the pointer to the buffer in which the context of this service

On calling this function this parameter shall contain the size of the

When the request has finished, the actual length of the computed

chunk of the result of the key wrapping. If the result does not fit into the given buffer, the caller shall call the service again, until

dataLengthPtr Holds a pointer to the memory location in which the length

dataPtr Holds a pointer to the memory location which will hold the first

return the value returned by that function. If Cpl\_<Primitive>Start returned successfully, the function shall set the state of this service to "active", and store

*Parameters (out):* contextBuffer Holds the pointer to the buffer in which the context of this service can be stored.

*Description:* This interface shall be used to initialize the asymmetrical key wrapping service of

Regarding error detection, the requirements [SWS\\_Cal\\_00064,](#page-20-2) [SWS\\_Cal\\_00488](#page-20-3) and

*Return value:* Cal\_ReturnType CAL\_E\_OK: request successful

this state in the context buffer.

atp.Status=obsolete

**8.3.16.5 Cal\_AsymPrivateKeyWrapAsymUpdate**

*Service name:* Cal\_AsymPrivateKeyWrapAsymUpdate (obsolete)

uint8\* dataPtr,

*Syntax:* Cal\_ReturnType Cal\_AsymPrivateKeyWrapAsymUpdate( Cal\_ConfigIdType cfgId,

uint32\* dataLengthPtr

the CAL module.

cfgId Holds the identifier of the CSM module configuration which has to be used during the key wrapping.

86 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

buffer provided by dataPtr.

*Parameters (in):* cfgId Holds the identifier of the CAL module configuration which has to be used during the key wrapping.

can be stored.

information is stored.

value shall be stored.

\*dataLengthPtr is equal to zero, indicating that the complete

result has been retrieved.

*Description:* This interface shall be used to retrieve the result of the key wrapping operation

Regarding error detection, the requirements [SWS\\_Cal\\_00064,](#page-20-2) [SWS\\_Cal\\_00488](#page-20-3) and

*Parameters (in):* cfgId Holds the identifier of the CAL module configuration which has

service can be stored.

*Description:* This interface shall be used to finish the asymmetrical key wrapping service.

from the asymmetrical key wrapping service.

CAL\_E\_NOT\_OK: request failed

If the service state given by the context buffer is "idle", the function has to return

Otherwise, this function shall call the function Cpl\_<Primitive>Update of the primitive which is identified by the "cfgId", and return the value returned by that function. The calculation of the wrapping algorithm is done by the underlying

Cal\_AsymPrivateKeyWrapAsymCtxBufType contextBuffer

to be used during the key wrapping.

CAL\_E\_NOT\_OK: request failed

Otherwise, this function shall call the function Cpl\_<Primitive>Finish of the primitive which is identified by the "cfgId", and return the value returned by that function. If Cpl\_<Primitive>Finish returned successfully, the function shall set the state of this service to "idle", and store this state in the context buffer. The calculation of the wrapping algorithm is done by the underlying primitive.

contextBuffer Holds the pointer to the buffer in which the context of this

If the service state given by the context buffer is "idle", the function has to return

*Return value:* Cal\_ReturnType CAL\_E\_OK: request successful

with "CAL\_E\_NOT\_OK".

atp.Status=obsolete

**8.3.16.6 Cal\_AsymPrivateKeyWrapAsymFinish**

*Service name:* Cal\_AsymPrivateKeyWrapAsymFinish (obsolete)

*Return value:* Cal\_ReturnType CAL\_E\_OK: request successful

with "CAL\_E\_NOT\_OK".

atp.Status=obsolete

**Tags:**

[SWS\\_Cal\\_00489](#page-20-4) are applicable.

*Syntax:* Cal\_ReturnType Cal\_AsymPrivateKeyWrapAsymFinish( Cal\_ConfigIdType cfgId,

primitive. **Tags:**

[SWS\\_Cal\\_00489](#page-20-4) are applicable.

)

**[SWS\_Cal\_00755]** ⌈

*Service ID[hex]:* 0x47

*Parameters (out):* None

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

⌋ ()

87 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

Regarding error detection, the requirements [SWS\\_Cal\\_00064,](#page-20-2) [SWS\\_Cal\\_00488](#page-20-3) and

<span id="page-87-0"></span>**8.4 Dependencies to cryptographic library API functions**

*Description:* Data structure which shall encompass all information needed to specify the

information needed for the <Primitive> cryptographic primitive.

⌈ For every API function of a cryptographic service, the corresponding cryptographic

⌈ The implementation of the basic cryptographic routines shall be synchronous and

primitive shall contain a corresponding function. ⌋ (SRS\_Csm\_00006)

<span id="page-87-1"></span>**8.4.1 Types for the Cryptographic Primitives**

*Name:* Cpl\_<Primitive>\_ConfigType (obsolete)

atp.Status=obsolete

**8.4.2 API functions of the cryptographic primitives**

**8.4.1.1 Cpl\_<Primitive>ConfigType**

*Range:* Implementation specific.

**Tags:**

**[SWS\_Cal\_00461]** {OBSOLETE}

**[SWS\_Cal\_00505]** {OBSOLETE}

**8.4.2.1 Cpl\_<Primitive>Start**

)

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Service name:* Cpl\_<Primitive>Start (obsolete)

*Syntax:* Cal\_ReturnType Cpl\_<Primitive>Start( <type> <xxx>, <type> <yyy>, <type> <zzz>

**[SWS\_Cal\_00544]** ⌈

<span id="page-87-2"></span>⌋ ()

reentrant. ⌋ ()

**[SWS\_Cal\_00701]** ⌈

*Service ID[hex]:* --

*Parameters (in):*

*Parameters (inout):*

*Type:* Structure

88 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

the primitive is able to process input data.

*Parameters (out):* <zzz> The arguments <zzz> shall be identical to the arguments of the

*Return value:* Cal\_ReturnType The return values shall be identical to those of the corresponding function Cal\_<Service>Start(). *Description:* This function shall initialize the computation of the cryptographic primitive, so that

<xxx> The arguments <xxx> shall be identical to the arguments of the

of the argument cfgId. This argument is of type "Cal\_ConfigIdType" in Cal\_<Service>Start(). In

<yyy> The arguments <yyy> shall be identical to the arguments of the corresponding function Cal\_<Service>Start().

corresponding function Cal\_<Service>Start().

argument cfgPtr of type "const void \*".

corresponding function Cal\_<Service>Start(), with the exception

Cpl\_<Primitive>Start the argument cfgId shall be replaced by an

Intermediate results, that are required for further processing of the service, shall be stored in the context buffer, which is given as an argument of this function.

<xxx> The arguments <xxx> shall be identical to the arguments of the

<yyy> The arguments <yyy> shall be identical to the arguments of the corresponding function Cal\_<Service>Update().

corresponding function Cal\_<Service>Update().

Intermediate results, that are derived from previous processing steps of this service, have to be taken from the context buffer, which is given as an argument of

Intermediate results, that are required for further processing of the service, shall be stored in the context buffer, which is given as an argument of this function.

an argument cfgPtr of type "const void \*".

*Parameters (out):* <zzz> The arguments <zzz> shall be identical to the arguments of the

*Return value:* Cal\_ReturnType The return values shall be identical to those of the corresponding function Cal\_<Service>Update().

*Description:* This function shall process a chunk of the given input data with the algorithm of

"Cal\_ConfigIdType" in Cal\_<Service>Update(). In

corresponding function Cal\_<Service>Update(), with the exception of the argument cfgId. This argument is of type

Cpl\_<Primitive>Update the argument cfgId shall be replaced by

**Tags:**

element is a function pointer to this API.

*Service name:* Cpl\_<Primitive>Update (obsolete)

**8.4.2.2 Cpl\_<Primitive>Update**

)

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

**[SWS\_Cal\_00702]** ⌈

*Service ID[hex]:* --

*Parameters (in):*

*Parameters (inout):*

⌋ ()

⌋ **()** 

atp.Status=obsolete

"Cpl\_<Primitive>ConfigType", but shall be cast to "const void \*".

*Syntax:* Cal\_ReturnType Cpl\_<Primitive>Update( <type> <xxx>, <type> <yyy>, <type> <zzz>

the cryptographic primitive.

this function.

atp.Status=obsolete

"Cpl\_<Primitive>ConfigType", but shall be cast to "const void \*".

**Tags:**

element is a function pointer to this API.

The API "Cpl\_<Primitive>Start" has a parameter "cfgPtr" of type "const void \*".

When calling this API, the parameter "cfgPtr" shall point to a constant variable of type

Reason for this is to have a common definition of the parameter list of this API for all primitives of one service, because in the structure Cal\_<Service>ConfigType one

89 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

Reason for this is to have a common definition of the parameter list of this API for all primitives of one service, because in the structure Cal\_<Service>ConfigType one

The API "Cpl\_<Primitive>Update" has a parameter "cfgPtr" of type "const void \*". When calling this API, the parameter "cfgPtr" shall point to a constant variable of type

<xxx> The arguments <xxx> shall be identical to the arguments of the

of the argument cfgId. This argument is of type "Cal\_ConfigIdType" in Cal\_<Service>Finish(). In

<yyy> The arguments <yyy> shall be identical to the arguments of the corresponding function Cal\_<Service>Finish().

corresponding function Cal\_<Service>Finish().

Intermediate results, that are derived from previous processing steps of this service, have to be taken from the context buffer, which is given as an argument of

argument cfgPtr of type "const void \*".

*Parameters (out):* <zzz> The arguments <zzz> shall be identical to the arguments of the

*Return value:* Cal\_ReturnType The return values shall be identical to those of the corresponding function Cal\_<Service>Finish(). *Description:* This function shall finish the computation of the cryptographic primitive and store

the result into the memory location given.

The API "Cpl\_<Primitive>Finish" has a parameter "cfgPtr" of type "const void \*".

When calling this API, the parameter "cfgPtr" shall point to a constant variable of type

Reason for this is to have a common definition of the parameter list of this API for all primitives of one service, because in the structure Cal\_<Service>ConfigType one

corresponding function Cal\_<Service>Finish(), with the exception

Cpl\_<Primitive>Finish the argument cfgId shall be replaced by an

**8.4.2.3 Cpl\_<Primitive>Finish**

)

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Service name:* Cpl\_<Primitive>Finish (obsolete)

this function. **Tags:**

element is a function pointer to this API.

*Service name:* Cpl\_<Primitive> (obsolete)

)

*Syntax:* Cal\_ReturnType Cpl\_<Primitive>( <type> <xxx>

**8.4.2.4 Cpl\_<Primitive>**

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

**[SWS\_Cal\_00704]** ⌈

*Service ID[hex]:* --

*Parameters (in):*

*Parameters* None

atp.Status=obsolete

"Cpl\_<Primitive>ConfigType", but shall be cast to "const void \*".

*Syntax:* Cal\_ReturnType Cpl\_<Primitive>Finish( <type> <xxx>, <type> <yyy>, <type> <zzz>

**[SWS\_Cal\_00703]** ⌈

*Service ID[hex]:* --

*Parameters (in):*

*Parameters (inout):*

⌋ ()

90 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

<xxx> The arguments <xxx> shall be identical to the arguments of the

replaced by an argument cfgPtr of type "const void \*".

corresponding function Cal\_<Service>(), with the exception of the argument cfgId. This argument is of type "Cal\_ConfigIdType" in Cal\_<Service>(). In Cpl\_<Primitive> the argument cfgId shall be

*Return value:* Cal\_ReturnType The return values shall be identical to those of the corresponding function Cal\_<Service>(). *Description:* This function shall process the cryptographic primitive with the given input data

When calling this API, the parameter "cfgPtr" shall point to a constant variable of type

Reason for this is to have a common definition of the parameter list of this API for all primitives of one service, because in the structure Cal\_<Service>ConfigType one

For each cryptographic primitive, a cryptographic library module has to provide a

To link a primitive configuration to a specific service configuration, the corresponding parameter Cal<Service>InitConfiguration of the service configuration has to

Variants of CPL modules with different optimization objectives may exist. These Variants should be handled by separate modules. Those optimizations may include execution speed, platform specific optimizations, RAM size and/or code segment size

Cpl\_<Primitive>ConfigType. For each configuration of a primitive, the cryptographic library module has to provide a constant variable of that type.

and store the result in the memory location given.

The API "Cpl\_<Primitive>" has a parameter "cfgPtr" of type "const void \*".

"Cpl\_<Primitive>ConfigType", but shall be cast to "const void \*".

configuration structure. This configuration structure shall be of type

be set to the C-language symbol of the primitive configuration.

etc. The most suitable variant for a given deployment should be used.

*(inout):*

⌋ **()** 

*Parameters (out):* None

**Tags:**

<span id="page-90-0"></span>element is a function pointer to this API.

atp.Status=obsolete

**8.4.3 Configuration of the cryptographic primitives**

91 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

<span id="page-91-0"></span>**9 Sequence diagrams**

Not applicable.

92 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

In general, this chapter defines configuration parameters and their clustering into

fundamentals. It also specifies a template (table) you shall use for the parameter

Chapter 10.2 specifies the structure (containers) and the parameters of the module

However, a library vendor is allowed to add specific configuration options concerning

**Note**: When changing the configuration of a cryptographical service, the result of a

contradiction to SRS\_LIBS\_00001, because in this case a different configuration can

This document describes the AUTOSAR configuration methodology and the

routine may change even without changing the input parameters. This is no

In addition to this section, it is highly recommended to read the documents:

The following is only a short survey of the topic and it will not replace the ECU

Configuration parameters define the variability of the generic part(s) of an

Containers structure the set of configuration parameters. This means:

- *all* configuration parameters are kept in containers.

implementation of a module. This means that only generic or configurable module implementation can be adapted to the environment (software/hardware) in use during

The CAL library shall not have any configuration options that may affect the functional behaviour of the routines. I.e. for a given set of input parameters, the outputs shall be always the same. For example, the returned value in case of error

containers. In order to support the specification Chapter 10.1 describes

Chapter 10.3 specifies published information of the module CAL.

library implementation, e.g. for resources consumption optimization.

<span id="page-92-1"></span>be considered as using a different input parameter.

- AUTOSAR Layered Software Architecture [\[2\]](#page-8-1) - AUTOSAR ECU Configuration Specification [\[4\]](#page-8-1)

**10.1.1 Configuration and configuration parameters**

AUTOSAR configuration metamodel in detail.

**10.1How to read this chapter**

<span id="page-92-2"></span>Configuration Specification document.

<span id="page-92-3"></span>system and/or ECU configuration.

**10.1.2 Containers**

<span id="page-92-0"></span>**10 Configuration**

shall not be configurable.

specification.

CAL.

93 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

Container for incorporation of AsymDecrypt primitives.

Container for incorporation of AsymEncrypt primitives.

Container for incorporation of AsymPrivateKeyExtract

Container for incorporation of AsymPrivateKeyWrapAsym

Container for incorporation of AsymPrivateKeyWrapSym

Container for incorporation of AsymPublicKeyExtract

Container for incorporation of Checksum primitives.

Container for incorporation of Compression primitives.

Container for incorporation of Decompression primitives.

Container for common configuration options.

- (sub-) containers can reference (sub-) containers. It is possible to assign a multiplicity to these references. The multiplicity then defines the possible

The following chapters summarize all configuration parameters. The detailed

*Module Description* Configuration of the Cal (CryptoAbstractionLibrary) module.

**Tags:**

**Tags:**

primitives. **Tags:**

primitives. **Tags:**

primitives. **Tags:**

primitives. **Tags:**

**Tags:**

**Tags:**

**Tags:**

**Tags:**

CalHash 0..1 Container for incorporation of Hash primitives. **Tags:**

atp.Status=obsolete

atp.Status=obsolete

atp.Status=obsolete

atp.Status=obsolete

atp.Status=obsolete

atp.Status=obsolete

atp.Status=obsolete

atp.Status=obsolete

atp.Status=obsolete

atp.Status=obsolete

number of instances of the contained parameters.

<span id="page-93-1"></span>meanings of the parameters describe Chapters [7](#page-16-0) and Chapter [8.](#page-24-0)

<span id="page-93-0"></span>**10.2Containers and configuration parameters**

*SWS Item* **ECUC\_Cal\_00804 :** 

*Supported Config Variants* VARIANT-PRE-COMPILE

*Container Name Multiplicity Scope / Dependency* 

0..1

*Module Name Cal*

*Post-Build Variant Support* false

CalAsymDecrypt 0..1

CalAsymEncrypt 0..1

CalAsymPrivateKeyExtract 0..1

CalAsymPrivateKeyWrapSym 0..1

CalAsymPublicKeyExtract 0..1

CalChecksum 0..1

CalCompression 0..1

CalDecompression 0..1

CalGeneral 1

CalAsymPrivateKeyWrapAsy

m

*Included Containers* 

**10.2.1 Cal**

94 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

Container for incorporation of KeyDerive primitives.

Container for incorporation of KeyExchangeCalcPubVal

Container for incorporation of KeyExchangeCalcSecret

Container for incorporation of MacGenerate primitives.

Container for incorporation of RandomGenerate primitives.

Container for incorporation of SignatureGenerate primitives

Container for incorporation of SignatureVerify primitives.

Container for incorporation of SymBlockDecrypt primitives.

Container for incorporation of SymBlockEncrypt primitives.

Container for incorporation of SymDecrypt primitives

Container for incorporation of SymEncrypt primitives.

Container for incorporation of SymKeyExtract primitives.

Container for incorporation of SymKeyWrapAsym primitives.

Container for incorporation of SymKeyWrapSym primitives.

Container for incorporation of RandomSeed primitives.

Container for incorporation of MacVerify primitives.

atp.Status=obsolete

atp.Status=obsolete

atp.Status=obsolete

atp.Status=obsolete

atp.Status=obsolete

atp.Status=obsolete

atp.Status=obsolete

atp.Status=obsolete

atp.Status=obsolete

atp.Status=obsolete

atp.Status=obsolete

atp.Status=obsolete

atp.Status=obsolete

atp.Status=obsolete

atp.Status=obsolete

atp.Status=obsolete

atp.Status=obsolete

**Tags:**

primitives. **Tags:**

primitives. **Tags:**

**Tags:**

**Tags:**

**Tags:**

**Tags:**

**Tags:**

**Tags:**

**Tags:**

**Tags:**

**Tags:**

**Tags:**

**Tags:**

**Tags:**

**Tags:**

CalKeyDerive 0..1

CalKeyExchangeCalcPubVal 0..1

CalKeyExchangeCalcSecret 0..1

CalMacGenerate 0..1

CalMacVerify 0..1

CalRandomGenerate 0..1

CalRandomSeed 0..1

CalSignatureGenerate 0..1

CalSignatureVerify 0..1

CalSymBlockDecrypt 0..1

CalSymBlockEncrypt 0..1

CalSymDecrypt 0..1

CalSymEncrypt 0..1

CalSymKeyExtract 0..1

CalSymKeyWrapAsym 0..1

CalSymKeyWrapSym 0..1

*SWS Item* **ECUC\_Cal\_00554 : (Obsolete)** 

<span id="page-94-0"></span>**10.2.2 CalGeneral**

95 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

Container for common configuration options.

*Description* The scalar type which has the maximum alignment restrictions on the

This type can be e.g. uint8, uint16 or uint32.

*Container Name* CalGeneral

*Parent Container* CalGeneral

*Scope / Dependency* scope: local

*Name* CalVersionInfoApi *Parent Container* CalGeneral

*Type* EcucBooleanParamDef

**Tags:**

*SWS Item* **ECUC\_Cal\_00744 : (Obsolete)** 

**Tags:**

*SWS Item* **ECUC\_Cal\_00799 : (Obsolete)** 

**Tags:**

*SWS Item* **ECUC\_Cal\_00559 : (Obsolete)** 

**Tags:**

atp.Status=obsolete

atp.Status=obsolete

*Value Configuration Class Pre-compile time* X All Variants

*Name* CalMaxAlignScalarType

*Type* EcucStringParamDef

atp.Status=obsolete

given platform.

atp.Status=obsolete

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* Pre-processor switch to enable and disable availability of the API

*Link time* -- *Post-build time* --

API Cal\_GetVersionInfo() is not available.

Cal\_GetVersionInfo(). True: API Cal\_GetVersionInfo() is available. False:

*Description* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*Multiplicity* 1

*No Included Containers* 

<span id="page-95-0"></span>**10.2.3 CalHash**

*Description* 

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Container Name* CalHash

*Configuration Parameters* 

96 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

Container for incorporation of Hash primitives.

Configurations for the Hash service.

Configurations for the Hash service. The container name serves as a

*SWS Item* **ECUC\_Cal\_00745 : (Obsolete)**  *Name* CalHashMaxCtxBufByteSize

**Tags:**

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

atp.Status=obsolete

*Value Configuration Class Pre-compile time* X All Variants

*Container Name Multiplicity Scope / Dependency* 

*SWS Item* **ECUC\_Cal\_00560 : (Obsolete)** 

**Tags:**

*SWS Item* **ECUC\_Cal\_00563 : (Obsolete)** 

**Tags:**

*Name* CalHashInitConfiguration

*Type* EcucStringParamDef

*Scope / Dependency* scope: local

atp.Status=obsolete

cryptographic primitive.

atp.Status=obsolete

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

**Tags:**

atp.Status=obsolete

symbolic name for the identifier of a service configuration.

*Description* The maximum, in bytes, of all context buffers used in all CPL primitives which implement a hash computation.

*Parent Container* CalHash

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Included Containers* 

<span id="page-96-0"></span>**10.2.4 CalHashConfig**

*Configuration Parameters* 

*Multiplicity* 1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*Description* 

*Scope / Dependency* scope: local

CalHashConfig 0..32

*Container Name* CalHashConfig

*Parent Container* CalHashConfig

97 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

*Link time* -- *Post-build time* --

*Description* Name of a C symbol which contains the configuration of the underlying

*SWS Item* **ECUC\_Cal\_00562 : (Obsolete)** 

*Description* Name of the cryptographic primitive to use. **Tags:**

atp.Status=obsolete

*Value Configuration Class Pre-compile time* X All Variants

*SWS Item* **ECUC\_Cal\_00635 : (Obsolete)** 

*SWS Item* **ECUC\_Cal\_00746 : (Obsolete)**  *Name* CalMacGenerateMaxCtxBufByteSize

**Tags:**

*SWS Item* **ECUC\_Cal\_00709 : (Obsolete)**  *Name* CalMacGenerateMaxKeySize

**Tags:**

**Tags:**

atp.Status=obsolete

atp.Status=obsolete

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

implement a MAC generation.

atp.Status=obsolete

*Container Name* CalMacGenerate

*Parent Container* CalMacGenerate

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Link time* -- *Post-build time* --

Container for incorporation of MacGenerate primitives.

*Description* The maximum, in bytes, of all context buffers used in all CPL primitives which implement a MAC generation.

*Name* CalHashPrimitiveName

*Type* EcucStringParamDef

*Parent Container* CalHashConfig

*Scope / Dependency* scope: local

*Multiplicity* 1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*No Included Containers* 

<span id="page-97-0"></span>**10.2.5 CalMacGenerate**

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* CalMacGenerate

*Description* 

98 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

*Description* The maximum, in bytes, of all key lengths used in all CPL primitives which

Configurations for the MacGenerate service.

Configurations for the MacGenerate service. The container name serves

as a symbolic name for the identifier of a service configuration.

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Included Containers* 

*Description* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Scope / Dependency* scope: local

CalMacGenerateConfig 0..32

<span id="page-98-0"></span>**10.2.6 CalMacGenerateConfig**

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Value Configuration Class Pre-compile time* X All Variants

*Container Name Multiplicity Scope / Dependency* 

*SWS Item* **ECUC\_Cal\_00564 : (Obsolete)** 

**Tags:**

*SWS Item* **ECUC\_Cal\_00567 : (Obsolete)**  *Name* CalMacGenerateInitConfiguration

**Tags:**

*SWS Item* **ECUC\_Cal\_00566 : (Obsolete)**  *Name* CalMacGeneratePrimitiveName

*Parent Container* CalMacGenerateConfig

*Type* EcucStringParamDef

atp.Status=obsolete

cryptographic primitive.

atp.Status=obsolete

*Value Configuration Class Pre-compile time* X All Variants

*Description* Name of the cryptographic primitive to use. **Tags:**

atp.Status=obsolete

*Link time* -- *Post-build time* --

*Container Name* CalMacGenerateConfig

*Parent Container* CalMacGenerateConfig

*Type* EcucStringParamDef

*Scope / Dependency* scope: local

*Link time* -- *Post-build time* --

**Tags:**

*Description* Name of a C symbol which contains the configuration of the underlying

atp.Status=obsolete

99 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*No Included Containers* 

<span id="page-99-0"></span>**10.2.7 CalMacVerify**

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Description* 

*Scope / Dependency* scope: local

*Container Name* CalMacVerify

*Parent Container* CalMacVerify

*Scope / Dependency* scope: local

*Parent Container* CalMacVerify

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Value Configuration Class Pre-compile time* X All Variants

*SWS Item* **ECUC\_Cal\_00636 : (Obsolete)** 

*SWS Item* **ECUC\_Cal\_00747 : (Obsolete)**  *Name* CalMacVerifyMaxCtxBufByteSize

**Tags:**

*SWS Item* **ECUC\_Cal\_00710 : (Obsolete)**  *Name* CalMacVerifyMaxKeySize

**Tags:**

**Tags:**

atp.Status=obsolete

atp.Status=obsolete

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

implement a MAC verification.

*Link time* -- *Post-build time* --

atp.Status=obsolete

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

Container for incorporation of MacVerify primitives.

*Description* The maximum, in bytes, of all context buffers used in all CPL primitives which implement a MAC verification.

100 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

*Description* The maximum, in bytes, of all key lengths used in all CPL primitives which

Configurations for the MacVerify service.

Container for configuration of service MacVerify. The container name serves as a symbolic name for the identifier of a service configuration.

*Scope / Dependency* scope: local

CalMacVerifyConfig 0..32

<span id="page-100-0"></span>**10.2.8 CalMacVerifyConfig**

*Configuration Parameters* 

*Multiplicity* 1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*Container Name Multiplicity Scope / Dependency* 

*SWS Item* **ECUC\_Cal\_00568 : (Obsolete)** 

**Tags:**

*SWS Item* **ECUC\_Cal\_00571 : (Obsolete)**  *Name* CalMacVerifyInitConfiguration

**Tags:**

*SWS Item* **ECUC\_Cal\_00570 : (Obsolete)**  *Name* CalMacVerifyPrimitiveName

atp.Status=obsolete

cryptographic primitive.

atp.Status=obsolete

*Value Configuration Class Pre-compile time* X All Variants

*Description* Name of the cryptographic primitive to use. **Tags:**

atp.Status=obsolete

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Container Name* CalMacVerifyConfig

*Parent Container* CalMacVerifyConfig

*Type* EcucStringParamDef

*Scope / Dependency* scope: local

*Parent Container* CalMacVerifyConfig

*Type* EcucStringParamDef

**Tags:**

*Description* Name of a C symbol which contains the configuration of the underlying

atp.Status=obsolete

*Included Containers* 

*Description* 

101 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

*Link time* -- *Post-build time* --

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Cal\_00641 : (Obsolete)** 

*SWS Item* **ECUC\_Cal\_00748 : (Obsolete)**  *Name* CalRandomMaxCtxBufByteSize

**Tags:**

**Tags:**

atp.Status=obsolete

atp.Status=obsolete

*Value Configuration Class Pre-compile time* X All Variants

*Container Name Multiplicity Scope / Dependency* 

*SWS Item* **ECUC\_Cal\_00642 : (Obsolete)** 

**Tags:**

*SWS Item* **ECUC\_Cal\_00645 : (Obsolete)**  *Name* CalRandomSeedInitConfiguration

atp.Status=obsolete

*Container Name* CalRandomSeedConfig

*Parent Container* CalRandomSeedConfig

*Link time* -- *Post-build time* --

**Tags:**

atp.Status=obsolete

Container for incorporation of RandomSeed primitives.

which implement seeding or generating a random number.

Configurations for the RandomSeed service.

Container for configuration of service RandomSeed. The container name serves as a symbolic name for the identifier of a service configuration.

*Description* The maximum, in bytes, of all context buffers used in all CPL primitives

*Container Name* CalRandomSeed

*Parent Container* CalRandomSeed

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*No Included Containers* 

<span id="page-101-0"></span>**10.2.9 CalRandomSeed**

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Included Containers* 

*Description* 

*Configuration Parameters* 

*Scope / Dependency* scope: local

CalRandomSeedConfig 0..32

<span id="page-101-1"></span>**10.2.10 CalRandomSeedConfig**

*Description* 

102 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

*Description* Name of a C symbol which contains the configuration of the underlying

cryptographic primitive.

atp.Status=obsolete

*Value Configuration Class Pre-compile time* X All Variants

*Description* Name of the cryptographic primitive to use. **Tags:**

atp.Status=obsolete

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

**Tags:**

*SWS Item* **ECUC\_Cal\_00644 : (Obsolete)**  *Name* CalRandomSeedPrimitiveName

*Parent Container* CalRandomSeedConfig

*Type* EcucStringParamDef

*Scope / Dependency* scope: local

<span id="page-102-0"></span>**10.2.11 CalRandomGenerate**

CalRandomGenerateConfig 0..32

*SWS Item* **ECUC\_Cal\_00620 : (Obsolete)** 

**Tags:**

*Container Name Multiplicity Scope / Dependency* 

atp.Status=obsolete

*Container Name* CalRandomGenerate

*Type* EcucStringParamDef

*Scope / Dependency* scope: local

*Multiplicity* 1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*No Included Containers* 

*Configuration Parameters* 

*Included Containers* 

*Description* 

103 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

atp.Status=obsolete

**Tags:**

Container for incorporation of RandomGenerate primitives.

Configurations for the RandomGenerate service.

Container for configuration of service RandomGenerate. The container

name serves as a symbolic name for the identifier of a service

<span id="page-103-0"></span>**10.2.12 CalRandomGenerateConfig**

*Description* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*No Included Containers* 

*SWS Item* **ECUC\_Cal\_00637 : (Obsolete)**  *Container Name* CalRandomGenerateConfig

configuration.

atp.Status=obsolete

cryptographic primitive.

atp.Status=obsolete

*Value Configuration Class Pre-compile time* X All Variants

*Description* Name of the cryptographic primitive to use. **Tags:**

atp.Status=obsolete

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Name of a C symbol which contains the configuration of the underlying

**Tags:**

*SWS Item* **ECUC\_Cal\_00640 : (Obsolete)**  *Name* CalRandomGenerateInitConfiguration

**Tags:**

*SWS Item* **ECUC\_Cal\_00639 : (Obsolete)**  *Name* CalRandomGeneratePrimitiveName

*Parent Container* CalRandomGenerateConfig

*Type* EcucStringParamDef

*Scope / Dependency* scope: local

<span id="page-103-1"></span>**10.2.13 CalSymBlockEncrypt**

*SWS Item* **ECUC\_Cal\_00621 : (Obsolete)** 

*Parent Container* CalRandomGenerateConfig

*Type* EcucStringParamDef

*Scope / Dependency* scope: local

104 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

Container for incorporation of SymBlockEncrypt primitives.

*Description* The maximum, in bytes, of all context buffers used in all CPL primitives which implement a symmetrical block encryption.

*Container Name* CalSymBlockEncrypt

*Parent Container* CalSymBlockEncrypt

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Parent Container* CalSymBlockEncrypt

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

**Tags:**

*SWS Item* **ECUC\_Cal\_00749 : (Obsolete)** 

**Tags:**

*SWS Item* **ECUC\_Cal\_00711 : (Obsolete)**  *Name* CalSymBlockEncryptMaxKeySize

**Tags:**

atp.Status=obsolete

*Value Configuration Class Pre-compile time* X All Variants

*Container Name Multiplicity Scope / Dependency* 

*SWS Item* **ECUC\_Cal\_00572 : (Obsolete)**  *Container Name* CalSymBlockEncryptConfig

configuration.

*Link time* -- *Post-build time* --

**Tags:**

atp.Status=obsolete

*Name* CalSymBlockEncryptMaxCtxBufByteSize

atp.Status=obsolete

atp.Status=obsolete

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* The maximum, in bytes, of all key lengths used in all CPL primitives which implement a symmetrical block encryption.

Configurations for the SymBlockEncrypt service.

Container for configuration of service SymBlockEncrypt. The container

name serves as a symbolic name for the identifier of a service

*Description* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Included Containers* 

*Description* 

*Scope / Dependency* scope: local

CalSymBlockEncryptConfig 0..32

<span id="page-104-0"></span>**10.2.14 CalSymBlockEncryptConfig**

*Scope / Dependency* scope: local

105 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

**Tags:**

*SWS Item* **ECUC\_Cal\_00575 : (Obsolete)**  *Name* CalSymBlockEncryptInitConfiguration

**Tags:**

*SWS Item* **ECUC\_Cal\_00574 : (Obsolete)**  *Name* CalSymBlockEncryptPrimitiveName

*Parent Container* CalSymBlockEncryptConfig

*Type* EcucStringParamDef

*Scope / Dependency* scope: local

<span id="page-105-0"></span>**10.2.15 CalSymBlockDecrypt**

*SWS Item* **ECUC\_Cal\_00622 : (Obsolete)** 

*SWS Item* **ECUC\_Cal\_00750 : (Obsolete)** 

**Tags:**

atp.Status=obsolete

*Container Name* CalSymBlockDecrypt

*Parent Container* CalSymBlockEncryptConfig

*Type* EcucStringParamDef

*Scope / Dependency* scope: local

*Configuration Parameters* 

*Multiplicity* 1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*No Included Containers* 

*Configuration Parameters* 

*Description* 

atp.Status=obsolete

cryptographic primitive.

atp.Status=obsolete

*Value Configuration Class Pre-compile time* X All Variants

*Description* Name of the cryptographic primitive to use. **Tags:**

atp.Status=obsolete

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Name of a C symbol which contains the configuration of the underlying

106 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

Container for incorporation of SymBlockDecrypt primitives.

*Name* CalSymBlockDecryptMaxCtxBufByteSize

atp.Status=obsolete

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* The maximum, in bytes, of all key lengths used in all CPL primitives which implement a symmetrical block decryption.

Configurations for the SymBlockDecrypt service.

Container for configuration of service SymBlockDecrypt. The container

name serves as a symbolic name for the identifier of a service

**Tags:**

*SWS Item* **ECUC\_Cal\_00712 : (Obsolete)**  *Name* CalSymBlockDecryptMaxKeySize

**Tags:**

atp.Status=obsolete

*Value Configuration Class Pre-compile time* X All Variants

*Container Name Multiplicity Scope / Dependency* 

*SWS Item* **ECUC\_Cal\_00576 : (Obsolete)**  *Container Name* CalSymBlockDecryptConfig

configuration.

atp.Status=obsolete

**Tags:**

*SWS Item* **ECUC\_Cal\_00579 : (Obsolete)**  *Name* CalSymBlockDecryptInitConfiguration

*Parent Container* CalSymBlockDecryptConfig

*Link time* -- *Post-build time* --

**Tags:**

atp.Status=obsolete

*Description* The maximum, in bytes, of all context buffers used in all CPL primitives which implement a symmetrical block decryption.

*Parent Container* CalSymBlockDecrypt

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Parent Container* CalSymBlockDecrypt

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Included Containers* 

*Description* 

*Configuration Parameters* 

*Scope / Dependency* scope: local

CalSymBlockDecryptConfig 0..32

<span id="page-106-0"></span>**10.2.16 CalSymBlockDecryptConfig**

*Scope / Dependency* scope: local

107 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

*Description* Name of a C symbol which contains the configuration of the underlying

cryptographic primitive.

atp.Status=obsolete

*Value Configuration Class Pre-compile time* X All Variants

*Description* Name of the cryptographic primitive to use. **Tags:**

atp.Status=obsolete

*Value Configuration Class Pre-compile time* X All Variants

*SWS Item* **ECUC\_Cal\_00623 : (Obsolete)** 

*SWS Item* **ECUC\_Cal\_00751 : (Obsolete)**  *Name* CalSymEncryptMaxCtxBufByteSize

**Tags:**

**Tags:**

atp.Status=obsolete

atp.Status=obsolete

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

**Tags:**

*SWS Item* **ECUC\_Cal\_00578 : (Obsolete)**  *Name* CalSymBlockDecryptPrimitiveName

*Parent Container* CalSymBlockDecryptConfig

*Type* EcucStringParamDef

*Scope / Dependency* scope: local

*Container Name* CalSymEncrypt

*Parent Container* CalSymEncrypt

*Type* EcucStringParamDef

*Scope / Dependency* scope: local

*Multiplicity* 1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*No Included Containers* 

*Description* 

<span id="page-107-0"></span>**10.2.17 CalSymEncrypt**

*Configuration Parameters* 

*Multiplicity* 1

108 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

*Description* The maximum, in bytes, of all context buffers used in all CPL primitives which implement a symmetrical encryption.

Container for incorporation of SymEncrypt primitives.

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Value Configuration Class Pre-compile time* X All Variants

*SWS Item* **ECUC\_Cal\_00713 : (Obsolete)**  *Name* CalSymEncryptMaxKeySize

**Tags:**

atp.Status=obsolete

*Value Configuration Class Pre-compile time* X All Variants

*Container Name Multiplicity Scope / Dependency* 

*SWS Item* **ECUC\_Cal\_00580 : (Obsolete)** 

**Tags:**

*SWS Item* **ECUC\_Cal\_00583 : (Obsolete)**  *Name* CalSymEncryptInitConfiguration

**Tags:**

atp.Status=obsolete

cryptographic primitive.

atp.Status=obsolete

*Container Name* CalSymEncryptConfig

*Parent Container* CalSymEncryptConfig

*Type* EcucStringParamDef

*Link time* -- *Post-build time* --

*Description* The maximum, in bytes, of all key lengths used in all CPL primitives which

Configurations for the SymEncrypt service.

Container for configuration of service SymEncrypt. The container name serves as a symbolic name for the identifier of a service configuration.

implement a symmetrical encryption.

*Link time* -- *Post-build time* --

**Tags:**

atp.Status=obsolete

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Included Containers* 

*Description* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* - *maxLength* --

*Scope / Dependency* scope: local

CalSymEncryptConfig 0..32

<span id="page-108-0"></span>**10.2.18 CalSymEncryptConfig**

*Scope / Dependency* scope: local

*Parent Container* CalSymEncrypt

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

109 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

*Description* Name of a C symbol which contains the configuration of the underlying

*minLength* - *regularExpression* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*No Included Containers* 

*Description* 

<span id="page-109-0"></span>**10.2.19 CalSymDecrypt**

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Value Configuration Class Pre-compile time* X All Variants

*Description* Name of the cryptographic primitive to use. **Tags:**

atp.Status=obsolete

*Value Configuration Class Pre-compile time* X All Variants

*SWS Item* **ECUC\_Cal\_00624 : (Obsolete)** 

*SWS Item* **ECUC\_Cal\_00752 : (Obsolete)**  *Name* CalSymDecryptMaxCtxBufByteSize

**Tags:**

**Tags:**

atp.Status=obsolete

atp.Status=obsolete

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*SWS Item* **ECUC\_Cal\_00582 : (Obsolete)**  *Name* CalSymEncryptPrimitiveName

*Parent Container* CalSymEncryptConfig

*Type* EcucStringParamDef

*Scope / Dependency* scope: local

*Container Name* CalSymDecrypt

*Parent Container* CalSymDecrypt

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Link time* -- *Post-build time* --

110 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

*Link time* -- *Post-build time* --

*Description* The maximum, in bytes, of all context buffers used in all CPL primitives which implement a symmetrical decryption.

Container for incorporation of SymDecrypt primitives

Configurations for the SymDecrypt service.

*SWS Item* **ECUC\_Cal\_00714 : (Obsolete)**  *Name* CalSymDecryptMaxKeySize

**Tags:**

atp.Status=obsolete

*Value Configuration Class Pre-compile time* X All Variants

*Container Name Multiplicity Scope / Dependency* 

*SWS Item* **ECUC\_Cal\_00584 : (Obsolete)** 

**Tags:**

*SWS Item* **ECUC\_Cal\_00587 : (Obsolete)**  *Name* CalSymDecryptInitConfiguration

**Tags:**

service configuration.

atp.Status=obsolete

cryptographic primitive.

atp.Status=obsolete

*Value Configuration Class Pre-compile time* X All Variants

*Container Name* CalSymDecryptConfig

*Parent Container* CalSymDecryptConfig

*Type* EcucStringParamDef

*Scope / Dependency* scope: local

*Description* The maximum, in bytes, of all key lengths used in all CPL primitives which

implement a symmetrical decryption.

*Link time* -- *Post-build time* --

**Tags:**

atp.Status=obsolete

Container for configuration of service SymDecrypt.

The container name serves as a symbolic name for the identifier of a

*Parent Container* CalSymDecrypt

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Included Containers* 

*Description* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

CalSymDecryptConfig 0..32

<span id="page-110-0"></span>**10.2.20 CalSymDecryptConfig**

111 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

*Link time* -- *Post-build time* --

*Description* Name of a C symbol which contains the configuration of the underlying

*SWS Item* **ECUC\_Cal\_00586 : (Obsolete)**  *Name* CalSymDecryptPrimitiveName

*Description* Name of the cryptographic primitive to use. **Tags:**

atp.Status=obsolete

*Value Configuration Class Pre-compile time* X All Variants

*SWS Item* **ECUC\_Cal\_00625 : (Obsolete)** 

*SWS Item* **ECUC\_Cal\_00753 : (Obsolete)**  *Name* CalAsymEncryptMaxCtxBufByteSize

**Tags:**

*SWS Item* **ECUC\_Cal\_00715 : (Obsolete)**  *Name* CalAsymEncryptMaxKeySize

**Tags:**

**Tags:**

atp.Status=obsolete

atp.Status=obsolete

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Container Name* CalAsymEncrypt

*Parent Container* CalAsymEncrypt

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Link time* -- *Post-build time* --

Container for incorporation of AsymEncrypt primitives.

*Description* The maximum, in bytes, of all context buffers used in all CPL primitives which implement an asymmetrical encryption.

*Parent Container* CalSymDecryptConfig

*Type* EcucStringParamDef

*Scope / Dependency* scope: local

*Multiplicity* 1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*No Included Containers* 

*Description* 

<span id="page-111-0"></span>**10.2.21 CalAsymEncrypt**

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* CalAsymEncrypt

112 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

*Description* The maximum, in bytes, of all key lengths used in all CPL primitives which implement an asymmetrical encryption.

Configurations for the AsymEncrypt service.

Container for configuration of service AsymEncrypt. The container name serves as a symbolic name for the identifier of a service configuration.

atp.Status=obsolete

*Value Configuration Class Pre-compile time* X All Variants

*Container Name Multiplicity Scope / Dependency* 

*SWS Item* **ECUC\_Cal\_00588 : (Obsolete)** 

**Tags:**

*SWS Item* **ECUC\_Cal\_00591 : (Obsolete)**  *Name* CalAsymEncryptInitConfiguration

**Tags:**

*SWS Item* **ECUC\_Cal\_00590 : (Obsolete)**  *Name* CalAsymEncryptPrimitiveName

*Parent Container* CalAsymEncryptConfig

atp.Status=obsolete

cryptographic primitive.

atp.Status=obsolete

*Value Configuration Class Pre-compile time* X All Variants

*Description* Name of the cryptographic primitive to use. **Tags:**

atp.Status=obsolete

*Link time* -- *Post-build time* --

*Container Name* CalAsymEncryptConfig

*Parent Container* CalAsymEncryptConfig

*Type* EcucStringParamDef

*Scope / Dependency* scope: local

*Link time* -- *Post-build time* --

**Tags:**

*Description* Name of a C symbol which contains the configuration of the underlying

atp.Status=obsolete

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Included Containers* 

*Description* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Scope / Dependency* scope: local

CalAsymEncryptConfig 0..32

<span id="page-112-0"></span>**10.2.22 CalAsymEncryptConfig**

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

113 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

*Type* EcucStringParamDef

*Scope / Dependency* scope: local

*Value Configuration Class Pre-compile time* X All Variants

*SWS Item* **ECUC\_Cal\_00626 : (Obsolete)** 

*SWS Item* **ECUC\_Cal\_00754 : (Obsolete)**  *Name* CalAsymDecryptMaxCtxBufByteSize

**Tags:**

*SWS Item* **ECUC\_Cal\_00716 : (Obsolete)**  *Name* CalAsymDecryptMaxKeySize

**Tags:**

atp.Status=obsolete

*Value Configuration Class Pre-compile time* X All Variants

**Tags:**

atp.Status=obsolete

atp.Status=obsolete

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Container Name* CalAsymDecrypt

*Parent Container* CalAsymDecrypt

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Link time* -- *Post-build time* --

Container for incorporation of AsymDecrypt primitives.

*Description* The maximum, in bytes, of all context buffers used in all CPL primitives which implement an asymmetrical decryption.

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*No Included Containers* 

*Description* 

<span id="page-113-0"></span>**10.2.23 CalAsymDecrypt**

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* CalAsymDecrypt

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

114 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

*Link time* --

*Description* The maximum, in bytes, of all key lengths used in all CPL primitives which implement an asymmetrical decryption.

Configurations for the AsymDecrypt service.

Container for configuration of service AsymDecrypt. The container name serves as a symbolic name for the identifier of a service configuration.

*Post-build time* --

**Tags:**

*Description* Name of a C symbol which contains the configuration of the underlying

atp.Status=obsolete

*Container Name Multiplicity Scope / Dependency* 

*SWS Item* **ECUC\_Cal\_00592 : (Obsolete)** 

**Tags:**

*SWS Item* **ECUC\_Cal\_00595 : (Obsolete)**  *Name* CalAsymDecryptInitConfiguration

**Tags:**

*SWS Item* **ECUC\_Cal\_00594 : (Obsolete)**  *Name* CalAsymDecryptPrimitiveName

*Parent Container* CalAsymDecryptConfig

*Type* EcucStringParamDef

atp.Status=obsolete

cryptographic primitive.

atp.Status=obsolete

*Value Configuration Class Pre-compile time* X All Variants

*Description* Name of the cryptographic primitive to use. **Tags:**

atp.Status=obsolete

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Container Name* CalAsymDecryptConfig

*Parent Container* CalAsymDecryptConfig

*Type* EcucStringParamDef

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

CalAsymDecryptConfig 0..32

<span id="page-114-0"></span>**10.2.24 CalAsymDecryptConfig**

*Included Containers* 

*Description* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

115 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

*Link time* --

*Post-build time* --

Container for incorporation of SignatureGenerate primitives

*Description* The maximum, in bytes, of all context buffers used in all CPL primitives which implement a signature generation.

*Scope / Dependency* scope: local

<span id="page-115-0"></span>**10.2.25 CalSignatureGenerate**

*SWS Item* **ECUC\_Cal\_00627 : (Obsolete)** 

*SWS Item* **ECUC\_Cal\_00755 : (Obsolete)** 

**Tags:**

*SWS Item* **ECUC\_Cal\_00717 : (Obsolete)**  *Name* CalSignatureGenerateMaxKeySize

**Tags:**

*Container Name Multiplicity Scope / Dependency* 

atp.Status=obsolete

*Value Configuration Class Pre-compile time* X All Variants

*Parent Container* CalSignatureGenerate

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Name* CalSignatureGenerateMaxCtxBufByteSize

**Tags:**

atp.Status=obsolete

atp.Status=obsolete

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

implement a signature generation.

*Link time* -- *Post-build time* --

*Description* The maximum, in bytes, of all key lengths used in all CPL primitives which

*Container Name* CalSignatureGenerate

*Parent Container* CalSignatureGenerate

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*No Included Containers* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Included Containers* 

*Scope / Dependency* scope: local

CalSignatureGenerateConfig 0..32

*Scope / Dependency* scope: local

*Description* 

116 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

atp.Status=obsolete

**Tags:**

Configurations for the SignatureGenerate service.

Container for configuration of service SignatureGenerate. The container

name serves as a symbolic name for the identifier of a service

117 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

<span id="page-116-0"></span>**10.2.26 CalSignatureGenerateConfig**

*Description* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*No Included Containers* 

*SWS Item* **ECUC\_Cal\_00596 : (Obsolete)**  *Container Name* CalSignatureGenerateConfig

configuration.

atp.Status=obsolete

cryptographic primitive.

atp.Status=obsolete

*Value Configuration Class Pre-compile time* X All Variants

*Description* Name of the cryptographic primitive to use. **Tags:**

atp.Status=obsolete

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Name of a C symbol which contains the configuration of the underlying

**Tags:**

*SWS Item* **ECUC\_Cal\_00599 : (Obsolete)**  *Name* CalSignatureGenerateInitConfiguration

**Tags:**

*SWS Item* **ECUC\_Cal\_00598 : (Obsolete)**  *Name* CalSignatureGeneratePrimitiveName

*Parent Container* CalSignatureGenerateConfig

*Type* EcucStringParamDef

*Scope / Dependency* scope: local

*Parent Container* CalSignatureGenerateConfig

*Type* EcucStringParamDef

*Scope / Dependency* scope: local

Container for incorporation of SignatureVerify primitives.

*Description* The maximum, in bytes, of all context buffers used in all CPL primitives which implement a signature verification.

<span id="page-117-0"></span>**10.2.27 CalSignatureVerify**

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Included Containers* 

*Scope / Dependency* scope: local

CalSignatureVerifyConfig 0..32

<span id="page-117-1"></span>**10.2.28 CalSignatureVerifyConfig**

*Scope / Dependency* scope: local

*Parent Container* CalSignatureVerify

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Description* 

*SWS Item* **ECUC\_Cal\_00628 : (Obsolete)** 

*SWS Item* **ECUC\_Cal\_00756 : (Obsolete)**  *Name* CalSignatureVerifyMaxCtxBufByteSize

**Tags:**

*SWS Item* **ECUC\_Cal\_00718 : (Obsolete)**  *Name* CalSignatureVerifyMaxKeySize

**Tags:**

atp.Status=obsolete

*Value Configuration Class Pre-compile time* X All Variants

*Container Name Multiplicity Scope / Dependency* 

*SWS Item* **ECUC\_Cal\_00600 : (Obsolete)**  *Container Name* CalSignatureVerifyConfig

**Tags:**

atp.Status=obsolete

atp.Status=obsolete

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

implement a signature verification.

*Link time* -- *Post-build time* --

**Tags:**

atp.Status=obsolete

*Description* The maximum, in bytes, of all key lengths used in all CPL primitives which

*Container Name* CalSignatureVerify

*Parent Container* CalSignatureVerify

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

118 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

Configurations for the SignatureVerify service.

Container for configuration of service SignatureVerify. The container name serves as a symbolic name for the identifier of a service configuration.

*Description* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

<span id="page-118-0"></span>*No Included Containers* 

*Description* 

**10.2.29 CalCompression**

*Configuration Parameters* 

**Tags:**

*SWS Item* **ECUC\_Cal\_00603 : (Obsolete)**  *Name* CalSignatureVerifyInitConfiguration

**Tags:**

*SWS Item* **ECUC\_Cal\_00602 : (Obsolete)**  *Name* CalSignatureVerifyPrimitiveName

*Parent Container* CalSignatureVerifyConfig

*Type* EcucStringParamDef

*Scope / Dependency* scope: local

*Container Name* CalCompression

*Parent Container* CalSignatureVerifyConfig

*Type* EcucStringParamDef

*Scope / Dependency* scope: local

atp.Status=obsolete

cryptographic primitive.

atp.Status=obsolete

*Value Configuration Class Pre-compile time* X All Variants

*Description* Name of the cryptographic primitive to use. **Tags:**

atp.Status=obsolete

*Value Configuration Class Pre-compile time* X All Variants

*SWS Item* **ECUC\_Cal\_00789 : (Obsolete)** 

**Tags:**

atp.Status=obsolete

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Name of a C symbol which contains the configuration of the underlying

119 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

Container for incorporation of Compression primitives.

Container for configuration of service Compression. The container name serves as a symbolic name for the identifier of

Container for configuration of service Compression. The container name serves as a symbolic name for the identifier of a service configuration.

*SWS Item* **ECUC\_Cal\_00790 : (Obsolete)**  *Name* CalCompressMaxCtxBufByteSize

**Tags:**

*Container Name Multiplicity Scope / Dependency* 

*SWS Item* **ECUC\_Cal\_00791 : (Obsolete)** 

**Tags:**

*SWS Item* **ECUC\_Cal\_00792 : (Obsolete)**  *Name* CalCompressInitConfiguration *Parent Container* CalCompressionConfig

**Tags:**

*Type* EcucStringParamDef

*Scope / Dependency* scope: local

atp.Status=obsolete

cryptographic primitive.

atp.Status=obsolete

*Value Configuration Class Pre-compile time* X All Variants

*Container Name* CalCompressionConfig

atp.Status=obsolete

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

**Tags:**

a service configuration.

atp.Status=obsolete

*Description* The maximum, in bytes, of all context buffers used in all CPL primitives which implement a compression computation.

*Parent Container* CalCompression

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Included Containers* 

*Description* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

CalCompressionConfig 0..32

<span id="page-119-0"></span>**10.2.30 CalCompressionConfig**

120 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

*Link time* -- *Post-build time* --

*Description* Name of a C symbol which contains the configuration of the underlying

*SWS Item* **ECUC\_Cal\_00793 : (Obsolete)**  *Name* CalCompressPrimitiveName *Parent Container* CalCompressionConfig

*Type* EcucStringParamDef

*Scope / Dependency* scope: local

<span id="page-120-0"></span>**10.2.31 CalDecompression**

*Multiplicity* 1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*No Included Containers* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Included Containers* 

*Scope / Dependency* scope: local

CalDecompressionConfig 0..32

*Description* 

*Description* Name of the cryptographic primitive to use. **Tags:**

atp.Status=obsolete

*Value Configuration Class Pre-compile time* X All Variants

*SWS Item* **ECUC\_Cal\_00794 : (Obsolete)** 

*SWS Item* **ECUC\_Cal\_00795 : (Obsolete)**  *Name* CalDecompressMaxCtxBufByteSize

**Tags:**

*Container Name Multiplicity Scope / Dependency* 

**Tags:**

atp.Status=obsolete

atp.Status=obsolete

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

**Tags:**

*Container Name* CalDecompression

*Parent Container* CalDecompression

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Link time* -- *Post-build time* --

Container for incorporation of Decompression primitives.

*Description* The maximum, in bytes, of all context buffers used in all CPL primitives which implement a decompression computation.

121 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

a service configuration.

Container for configuration of service Decompression. The container name serves as a symbolic name for the identifier of

Container for configuration of service Decompression. The container name serves as a symbolic name for the identifier of a service configuration.

atp.Status=obsolete

*Description* Name of a C symbol which contains the configuration of the underlying

<span id="page-121-0"></span>**10.2.32 CalDecompressionConfig**

*Description* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*No Included Containers* 

*SWS Item* **ECUC\_Cal\_00796 : (Obsolete)**  *Container Name* CalDecompressionConfig

**Tags:**

*SWS Item* **ECUC\_Cal\_00797 : (Obsolete)**  *Name* CalDecompressInitConfiguration *Parent Container* CalDecompressionConfig

**Tags:**

*SWS Item* **ECUC\_Cal\_00798 : (Obsolete)**  *Name* CalDecompressPrimitiveName *Parent Container* CalDecompressionConfig

*Type* EcucStringParamDef

*Scope / Dependency* scope: local

*Type* EcucStringParamDef

*Scope / Dependency* scope: local

atp.Status=obsolete

cryptographic primitive.

atp.Status=obsolete

*Value Configuration Class Pre-compile time* X All Variants

*Description* Name of the cryptographic primitive to use. **Tags:**

atp.Status=obsolete

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

122 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

<span id="page-122-0"></span>**10.2.33 CalChecksum**

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Included Containers* 

*Description* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* - *maxLength* --

*Scope / Dependency* scope: local

CalChecksumConfig 0..32

<span id="page-122-1"></span>**10.2.34 CalChecksumConfig**

*Description* 

*Container Name* CalChecksum

*Parent Container* CalChecksum

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*SWS Item* **ECUC\_Cal\_00629 : (Obsolete)** 

*SWS Item* **ECUC\_Cal\_00757 : (Obsolete)**  *Name* CalChecksumMaxCtxBufByteSize

**Tags:**

**Tags:**

atp.Status=obsolete

atp.Status=obsolete

*Value Configuration Class Pre-compile time* X All Variants

*Container Name Multiplicity Scope / Dependency* 

*SWS Item* **ECUC\_Cal\_00604 : (Obsolete)** 

**Tags:**

*SWS Item* **ECUC\_Cal\_00607 : (Obsolete)**  *Name* CalChecksumInitConfiguration

**Tags:**

atp.Status=obsolete

cryptographic primitive.

atp.Status=obsolete

*Container Name* CalChecksumConfig

*Parent Container* CalChecksumConfig

*Type* EcucStringParamDef

*Link time* -- *Post-build time* --

**Tags:**

atp.Status=obsolete

Configurations for the Checksum service.

Container for configuration of service Checksum. The container name serves as a symbolic name for the identifier of a service configuration.

Container for incorporation of Checksum primitives.

*Description* The maximum, in bytes, of all context buffers used in all CPL primitives which implement a checksum computation.

123 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

*Description* Name of a C symbol which contains the configuration of the underlying

*minLength* - *regularExpression* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*No Included Containers* 

<span id="page-123-0"></span>**10.2.35 CalKeyDerive**

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Description* 

*Scope / Dependency* scope: local

*Parent Container* CalChecksumConfig

*Type* EcucStringParamDef

*Scope / Dependency* scope: local

*Container Name* CalKeyDerive

*Parent Container* CalKeyDerive

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Value Configuration Class Pre-compile time* X All Variants

*Description* Name of the cryptographic primitive to use. **Tags:**

atp.Status=obsolete

*Value Configuration Class Pre-compile time* X All Variants

*SWS Item* **ECUC\_Cal\_00630 : (Obsolete)** 

*SWS Item* **ECUC\_Cal\_00758 : (Obsolete)**  *Name* CalKeyDeriveMaxCtxBufByteSize

**Tags:**

**Tags:**

atp.Status=obsolete

atp.Status=obsolete

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*SWS Item* **ECUC\_Cal\_00606 : (Obsolete)**  *Name* CalChecksumPrimitiveName

*Link time* -- *Post-build time* --

124 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

*Description* The maximum, in bytes, of all context buffers used in all CPL primitives

which implement a key derivation.

*Link time* -- *Post-build time* --

Container for incorporation of KeyDerive primitives.

Configurations for the KeyDerive service.

Container for configuration of service KeyDerive. The container name serves as a symbolic name for the identifier of a service configuration.

*SWS Item* **ECUC\_Cal\_00719 : (Obsolete)**  *Name* CalKeyDeriveMaxKeySize

**Tags:**

*Description* The maximum, in bytes, of all key lengths used in all CRL primitives which

implement a key derivation.

*Link time* -- *Post-build time* --

**Tags:**

atp.Status=obsolete

atp.Status=obsolete

*Value Configuration Class Pre-compile time* X All Variants

*Container Name Multiplicity Scope / Dependency* 

*SWS Item* **ECUC\_Cal\_00608 : (Obsolete)** 

**Tags:**

*SWS Item* **ECUC\_Cal\_00611 : (Obsolete)**  *Name* CalKeyDeriveInitConfiguration

**Tags:**

atp.Status=obsolete

cryptographic primitive.

atp.Status=obsolete

*Value Configuration Class Pre-compile time* X All Variants

*Container Name* CalKeyDeriveConfig

*Parent Container* CalKeyDeriveConfig

*Type* EcucStringParamDef

*Scope / Dependency* scope: local

*Parent Container* CalKeyDerive

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Included Containers* 

*Description* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

CalKeyDeriveConfig 0..32

<span id="page-124-0"></span>**10.2.36 CalKeyDeriveConfig**

125 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

*Link time* -- *Post-build time* --

*Description* Name of a C symbol which contains the configuration of the underlying

*SWS Item* **ECUC\_Cal\_00610 : (Obsolete)**  *Name* CalKeyDerivePrimitiveName

*Description* Name of the cryptographic primitive to use. **Tags:**

atp.Status=obsolete

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

Container for incorporation of KeyExchangeCalcPubVal primitives.

*Parent Container* CalKeyDeriveConfig

*Type* EcucStringParamDef

*Scope / Dependency* scope: local

<span id="page-125-0"></span>**10.2.37 CalKeyExchangeCalcPubVal**

*SWS Item* **ECUC\_Cal\_00631 : (Obsolete)**  *Container Name* CalKeyExchangeCalcPubVal

*SWS Item* **ECUC\_Cal\_00720 : (Obsolete)** 

**Tags:**

*SWS Item* **ECUC\_Cal\_00759 : (Obsolete)** 

**Tags:**

*Parent Container* CalKeyExchangeCalcPubVal

*Parent Container* CalKeyExchangeCalcPubVal

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

**Tags:**

atp.Status=obsolete

*Name* CalKeyExchangeCalcPubValMaxBaseTypeSize

atp.Status=obsolete

*Value Configuration Class Pre-compile time* X All Variants

*Name* CalKeyExchangeCalcPubValMaxCtxBufByteSize

atp.Status=obsolete

*Link time* -- *Post-build time* --

*Multiplicity* 1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*No Included Containers* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Description* 

126 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

*Description* The maximum, in bytes, of all context buffers used in all CPL primitives which implement a public value calculation.

*Description* The maximum length, in bytes, of all base types used in all CPL primitives which implement a public value calculation.

Configurations for the KeyExchangeCalcPubVal

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Included Containers* 

g

*Description* 

*Configuration Parameters* 

*Multiplicity* 1

*Scope / Dependency* scope: local

CalKeyExchangeCalcPubValConfi

*Scope / Dependency* scope: local

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Value Configuration Class Pre-compile time* X All Variants

*Name* CalKeyExchangeCalcPubValMaxPrivateTypeSize

atp.Status=obsolete

*Value Configuration Class Pre-compile time* X All Variants

*Container Name Multiplicity Scope / Dependency* 

<span id="page-126-0"></span>**10.2.38 CalKeyExchangeCalcPubValConfig**

*SWS Item* **ECUC\_Cal\_00612 : (Obsolete)**  *Container Name* CalKeyExchangeCalcPubValConfig

configuration.

atp.Status=obsolete

*Name* CalKeyExchangeCalcPubValInitConfiguration

cryptographic primitive.

atp.Status=obsolete

**Tags:**

*SWS Item* **ECUC\_Cal\_00615 : (Obsolete)** 

*Parent Container* CalKeyExchangeCalcPubValConfig

**Tags:**

*Type* EcucStringParamDef

*Link time* -- *Post-build time* --

0..32

**Tags:**

atp.Status=obsolete

Container for configuration of service KeyExchangeCalcPubVal. The container name serves as a symbolic name for the identifier of a service

*SWS Item* **ECUC\_Cal\_00721 : (Obsolete)** 

**Tags:**

*Parent Container* CalKeyExchangeCalcPubVal

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Link time* -- *Post-build time* --

*Description* The maximum length, in bytes, of all private information types used in all

CPL primitives which implement a public value calculation.

127 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

*Description* Name of a C symbol which contains the configuration of the underlying

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*No Included Containers* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Description* 

*Scope / Dependency* scope: local

*Value Configuration Class Pre-compile time* X All Variants

*Name* CalKeyExchangeCalcPubValPrimitiveName

*Description* Name of the cryptographic primitive to use. **Tags:**

atp.Status=obsolete

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*SWS Item* **ECUC\_Cal\_00614 : (Obsolete)** 

*Type* EcucStringParamDef

*Scope / Dependency* scope: local

<span id="page-127-0"></span>**10.2.39 CalKeyExchangeCalcSecret**

*SWS Item* **ECUC\_Cal\_00632 : (Obsolete)**  *Container Name* CalKeyExchangeCalcSecret

*SWS Item* **ECUC\_Cal\_00722 : (Obsolete)** 

**Tags:**

*Parent Container* CalKeyExchangeCalcSecret

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

**Tags:**

atp.Status=obsolete

*Name* CalKeyExchangeCalcSecretMaxBaseTypeSize

atp.Status=obsolete

*Value Configuration Class Pre-compile time* X All Variants

*Parent Container* CalKeyExchangeCalcPubValConfig

*Link time* -- *Post-build time* --

128 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

*Link time* --

*Description* The maximum length, in bytes, of all base types used in all CPL primitives which implement a shared secret calculation.

Container for incorporation of KeyExchangeCalcSecret primitives.

*Post-build time* --

*Description* The maximum, in bytes, of all context buffers used in all CPL primitives which implement a shared secret calculation.

*Scope / Dependency* scope: local

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

CalKeyExchangeCalcSecretConfi

*Included Containers* 

g

*Description* 

*Configuration Parameters* 

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Cal\_00760 : (Obsolete)** 

**Tags:**

*SWS Item* **ECUC\_Cal\_00723 : (Obsolete)** 

**Tags:**

*Parent Container* CalKeyExchangeCalcSecret

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Parent Container* CalKeyExchangeCalcSecret

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Name* CalKeyExchangeCalcSecretMaxCtxBufByteSize

atp.Status=obsolete

*Value Configuration Class Pre-compile time* X All Variants

*Name* CalKeyExchangeCalcSecretMaxPrivateTypeSize

atp.Status=obsolete

*Value Configuration Class Pre-compile time* X All Variants

*Container Name Multiplicity Scope / Dependency* 

<span id="page-128-0"></span>**10.2.40 CalKeyExchangeCalcSecretConfig**

*SWS Item* **ECUC\_Cal\_00616 : (Obsolete)**  *Container Name* CalKeyExchangeCalcSecretConfig

configuration.

atp.Status=obsolete

**Tags:**

0..32

*Link time* -- *Post-build time* --

**Tags:**

atp.Status=obsolete

Container for configuration of service KeyExchangeCalcSecret. The container name serves as a symbolic name for the identifier of a service

*Link time* -- *Post-build time* --

*Description* The maximum length, in bytes, of all private information types used in all

CPL primitives which implement a shared secret calculation.

Configurations for the KeyExchangeCalcSecret service.

129 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

*SWS Item* **ECUC\_Cal\_00545 : (Obsolete)** 

*Parent Container* CalKeyExchangeCalcSecretConfig

**Tags:**

*SWS Item* **ECUC\_Cal\_00618 : (Obsolete)** 

*Type* EcucStringParamDef

*Scope / Dependency* scope: local

<span id="page-129-0"></span>**10.2.41 CalSymKeyExtract**

*Configuration Parameters* 

*Parent Container* CalKeyExchangeCalcSecretConfig

*Type* EcucStringParamDef

*Scope / Dependency* scope: local

*Multiplicity* 1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*No Included Containers* 

*Description* 

*Name* CalKeyExchangeCalcSecretInitConfiguration

cryptographic primitive.

atp.Status=obsolete

*Value Configuration Class Pre-compile time* X All Variants

*Name* CalKeyExchangeCalcSecretPrimitiveName

*Description* Name of the cryptographic primitive to use. **Tags:**

atp.Status=obsolete

*Value Configuration Class Pre-compile time* X All Variants

*SWS Item* **ECUC\_Cal\_00633 : (Obsolete)** 

*SWS Item* **ECUC\_Cal\_00761 : (Obsolete)**  *Name* CalSymKeyExtractMaxCtxBufByteSize

**Tags:**

atp.Status=obsolete

*Container Name* CalSymKeyExtract

*Parent Container* CalSymKeyExtract

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Name of a C symbol which contains the configuration of the underlying

130 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

*Description* The maximum, in bytes, of all context buffers used in all CPL primitives

Container for incorporation of SymKeyExtract primitives.

which implement a symmetrical key extraction.

*Description* The maximum, in bytes, of all key lengths used in all CPL primitives which implement a symmetrical key extraction.

Configurations for the SymKeyExtract service.

Container for configuration of service SymKeyExtract. The container name serves as a symbolic name for the identifier of a service configuration.

**Tags:**

*SWS Item* **ECUC\_Cal\_00724 : (Obsolete)**  *Name* CalSymKeyExtractMaxKeySize

**Tags:**

atp.Status=obsolete

*Value Configuration Class Pre-compile time* X All Variants

*Container Name Multiplicity Scope / Dependency* 

*SWS Item* **ECUC\_Cal\_00546 : (Obsolete)**  *Container Name* CalSymKeyExtractConfig

**Tags:**

*SWS Item* **ECUC\_Cal\_00549 : (Obsolete)**  *Name* CalSymKeyExtractInitConfiguration

**Tags:**

*Parent Container* CalSymKeyExtractConfig

atp.Status=obsolete

cryptographic primitive.

atp.Status=obsolete

*Link time* -- *Post-build time* --

**Tags:**

atp.Status=obsolete

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Included Containers* 

*Description* 

*Configuration Parameters* 

*Scope / Dependency* scope: local

CalSymKeyExtractConfig 0..32

<span id="page-130-0"></span>**10.2.42 CalSymKeyExtractConfig**

*Scope / Dependency* scope: local

*Parent Container* CalSymKeyExtract

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

atp.Status=obsolete

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

131 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

*Description* Name of a C symbol which contains the configuration of the underlying

*Multiplicity* 1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*No Included Containers* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Description* 

*Type* EcucStringParamDef

*Scope / Dependency* scope: local

*Value Configuration Class Pre-compile time* X All Variants

*Description* Name of the cryptographic primitive to use. **Tags:**

atp.Status=obsolete

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*SWS Item* **ECUC\_Cal\_00548 : (Obsolete)**  *Name* CalSymKeyExtractPrimitiveName

*Parent Container* CalSymKeyExtractConfig

*Type* EcucStringParamDef

*Scope / Dependency* scope: local

<span id="page-131-0"></span>**10.2.43 CalAsymPublicKeyExtract**

*SWS Item* **ECUC\_Cal\_00634 : (Obsolete)**  *Container Name* CalAsymPublicKeyExtract

*SWS Item* **ECUC\_Cal\_00762 : (Obsolete)** 

**Tags:**

*Parent Container* CalAsymPublicKeyExtract

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

**Tags:**

atp.Status=obsolete

*Name* CalAsymPublicKeyExtractMaxCtxBufByteSize

atp.Status=obsolete

*Link time* -- *Post-build time* --

132 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

*Description* The maximum, in bytes, of all context buffers used in all CPL primitives

which implement an asymmetrical public key extraction.

Container for incorporation of AsymPublicKeyExtract primitives.

Configurations for the AsymPublicKeyExtract service.

*Value Configuration Class Pre-compile time* X All Variants

*SWS Item* **ECUC\_Cal\_00725 : (Obsolete)**  *Name* CalAsymPublicKeyExtractMaxKeySize

**Tags:**

atp.Status=obsolete

*Value Configuration Class Pre-compile time* X All Variants

0..32

service configuration.

atp.Status=obsolete

cryptographic primitive.

atp.Status=obsolete

*Container Name Multiplicity Scope / Dependency* 

*Link time* -- *Post-build time* --

**Tags:**

atp.Status=obsolete

Container for configuration of service AsymPublicKeyExtract.

The container name serves as a symbolic name for the identifier of a

*Parent Container* CalAsymPublicKeyExtract

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

<span id="page-132-0"></span>**10.2.44 CalAsymPublicKeyExtractConfig**

*SWS Item* **ECUC\_Cal\_00550 : (Obsolete)**  *Container Name* CalAsymPublicKeyExtractConfig

**Tags:**

*SWS Item* **ECUC\_Cal\_00553 : (Obsolete)** 

*Parent Container* CalAsymPublicKeyExtractConfig

*Type* EcucStringParamDef

**Tags:**

*Name* CalAsymPublicKeyExtractInitConfiguration

*Scope / Dependency* scope: local

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

CalAsymPublicKeyExtractConfi

*Included Containers* 

g

*Description* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Link time* -- *Post-build time* --

*Description* The maximum, in bytes, of all key lengths used in all CPL primitives which implement an asymmetrical public key extraction.

133 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

*Description* Name of a C symbol which contains the configuration of the underlying

*Value Configuration Class Pre-compile time* X All Variants

*SWS Item* **ECUC\_Cal\_00552 : (Obsolete)** 

*Parent Container* CalAsymPublicKeyExtractConfig

*Type* EcucStringParamDef

*Scope / Dependency* scope: local

<span id="page-133-0"></span>**10.2.45 CalAsymPrivateKeyExtract**

*SWS Item* **ECUC\_Cal\_00686 : (Obsolete)**  *Container Name* CalAsymPrivateKeyExtract

*SWS Item* **ECUC\_Cal\_00763 : (Obsolete)** 

**Tags:**

*SWS Item* **ECUC\_Cal\_00726 : (Obsolete)** 

*Name* CalAsymPrivateKeyExtractMaxKeySize

*Parent Container* CalAsymPrivateKeyExtract

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

**Tags:**

atp.Status=obsolete

*Name* CalAsymPrivateKeyExtractMaxCtxBufByteSize

atp.Status=obsolete

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Name* CalAsymPublicKeyExtractPrimitiveName

*Description* Name of the cryptographic primitive to use. **Tags:**

atp.Status=obsolete

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

Container for incorporation of AsymPrivateKeyExtract primitives.

*Scope / Dependency* scope: local

*Multiplicity* 1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*No Included Containers* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Description* 

*Link time* -- *Post-build time* --

134 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

*Description* The maximum, in bytes, of all context buffers used in all CPL primitives

which implement an asymmetrical private key extraction.

Configurations for the AsymPrivateKeyExtract.

*Parent Container* CalAsymPrivateKeyExtract

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

<span id="page-134-0"></span>**10.2.46 CalAsymPrivateKeyExtractConfig**

*SWS Item* **ECUC\_Cal\_00687 : (Obsolete)**  *Container Name* CalAsymPrivateKeyExtractConfig

**Tags:**

*SWS Item* **ECUC\_Cal\_00690 : (Obsolete)** 

*Parent Container* CalAsymPrivateKeyExtractConfig

**Tags:**

*SWS Item* **ECUC\_Cal\_00689 : (Obsolete)** 

*Name* CalAsymPrivateKeyExtractPrimitiveName

*Type* EcucStringParamDef

*Scope / Dependency* scope: local

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

CalAsymPrivateKeyExtractConfi

*Included Containers* 

g

*Description* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

**Tags:**

atp.Status=obsolete

*Value Configuration Class Pre-compile time* X All Variants

*Container Name Multiplicity Scope / Dependency* 

0..32

service configuration.

atp.Status=obsolete

cryptographic primitive.

atp.Status=obsolete

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Name* CalAsymPrivateKeyExtractInitConfiguration

*Link time* -- *Post-build time* --

**Tags:**

atp.Status=obsolete

Container for configuration of service AsymPrivateKeyExtract. The container name serves as a symbolic name for the identifier of a

*Description* The maximum, in bytes, of all key lengths used in all CPL primitives which implement an asymmetrical private key extraction.

135 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

*Description* Name of a C symbol which contains the configuration of the underlying

*Parent Container* CalAsymPrivateKeyExtractConfig

*Type* EcucStringParamDef

*Scope / Dependency* scope: local

<span id="page-135-0"></span>**10.2.47 CalSymKeyWrapAsym**

*SWS Item* **ECUC\_Cal\_00765 : (Obsolete)** 

*SWS Item* **ECUC\_Cal\_00800 : (Obsolete)** 

**Tags:**

*SWS Item* **ECUC\_Cal\_00785 : (Obsolete)**  *Name* CalSymKeyWrapAsymMaxPubKeySize

**Tags:**

atp.Status=obsolete

*Parent Container* CalSymKeyWrapAsym

*Type* EcucIntegerParamDef

*Name* CalSymKeyWrapAsymMaxCtxBufByteSize

**Tags:**

atp.Status=obsolete

atp.Status=obsolete

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Container Name* CalSymKeyWrapAsym

*Parent Container* CalSymKeyWrapAsym

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Multiplicity* 1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*No Included Containers* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Scope / Dependency* scope: local

*Description* 

*Description* Name of the cryptographic primitive to use. **Tags:**

atp.Status=obsolete

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

Container for incorporation of SymKeyWrapAsym primitives.

which implement a asymmetrical wrapping of a symmetric key.

136 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

*Description* The maximum length, in bytes, of all public key types used in all CPL

primitives which implement a symmetrical key wrapping.

*Description* The maximum, in bytes, of all context buffers used in all CPL primitives

Container for configuration of service SymKeyWrapAsym. The container name serves as a symbolic name for the

identifier of a service configuration.

Container for configuration of service SymKeyWrapAsym.

The container name serves as a symbolic name for the identifier of a

*Range* 1 .. 4294967295

*Scope / Dependency* scope: local

*Value Configuration Class Pre-compile time* X All Variants

*SWS Item* **ECUC\_Cal\_00786 : (Obsolete)** 

*Parent Container* CalSymKeyWrapAsym

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Name* CalSymKeyWrapAsymMaxSymKeySize

**Tags:**

*Container Name Multiplicity Scope / Dependency* 

atp.Status=obsolete

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

**Tags:**

service configuration.

atp.Status=obsolete

cryptographic primitive.

atp.Status=obsolete

atp.Status=obsolete

*Link time* -- *Post-build time* --

*Description* The maximum, in bytes, of all key lengths used in all CPL primitives which implement a symmetrical key wrapping.

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Included Containers* 

*Description* 

*Configuration Parameters* 

*Multiplicity* 1

*Scope / Dependency* scope: local

CalSymKeyWrapAsymConfig 0..32

<span id="page-136-0"></span>**10.2.48 CalSymKeyWrapAsymConfig**

*SWS Item* **ECUC\_Cal\_00782 : (Obsolete)**  *Container Name* CalSymKeyWrapAsymConfig

**Tags:**

*SWS Item* **ECUC\_Cal\_00784 : (Obsolete)**  *Name* CalSymKeyWrapAsymInitConfiguration

**Tags:**

*Parent Container* CalSymKeyWrapAsymConfig

*Type* EcucStringParamDef

137 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

*Description* Name of a C symbol which contains the configuration of the underlying

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*No Included Containers* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Description* 

*Scope / Dependency* scope: local

*Value Configuration Class Pre-compile time* X All Variants

*Description* Name of the cryptographic primitive to use. **Tags:**

atp.Status=obsolete

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*SWS Item* **ECUC\_Cal\_00783 : (Obsolete)**  *Name* CalSymKeyWrapAsymPrimitiveName

*Parent Container* CalSymKeyWrapAsymConfig

*Type* EcucStringParamDef

*Scope / Dependency* scope: local

<span id="page-137-0"></span>**10.2.49 CalSymKeyWrapSym**

*SWS Item* **ECUC\_Cal\_00764 : (Obsolete)** 

*SWS Item* **ECUC\_Cal\_00801 : (Obsolete)** 

**Tags:**

*Name* CalSymKeyWrapSymMaxCtxBufByteSize

**Tags:**

atp.Status=obsolete

atp.Status=obsolete

*Value Configuration Class Pre-compile time* X All Variants

*Container Name* CalSymKeyWrapSym

*Parent Container* CalSymKeyWrapSym

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Link time* -- *Post-build time* --

138 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

*Link time* --

*Description* The maximum, in bytes, of all context buffers used in all CPL primitives

Container for incorporation of SymKeyWrapSym primitives.

which implement a symmetrical wrapping of a symmetric key.

Container for configuration of service SymKeyWrapSym. The container name serves as a symbolic name for the

identifier of a service configuration.

Container for configuration of service SymKeyWrapSym.

The container name serves as a symbolic name for the identifier of a

*Post-build time* --

*Description* The maximum, in bytes, of all key lengths used in all CPL primitives which implement a symmetrical key wrapping.

*Scope / Dependency* scope: local

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Included Containers* 

*Description* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

CalSymKeyWrapSymConfig 0..32

<span id="page-138-0"></span>**10.2.50 CalSymKeyWrapSymConfig**

*SWS Item* **ECUC\_Cal\_00781 : (Obsolete)**  *Name* CalSymKeyWrapSymMaxSymKeySize

**Tags:**

*Container Name Multiplicity Scope / Dependency* 

*SWS Item* **ECUC\_Cal\_00777 : (Obsolete)**  *Container Name* CalSymKeyWrapSymConfig

**Tags:**

*SWS Item* **ECUC\_Cal\_00779 : (Obsolete)**  *Name* CalSymKeyWrapSymInitConfiguration

**Tags:**

*Parent Container* CalSymKeyWrapSymConfig

*Type* EcucStringParamDef

atp.Status=obsolete

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

**Tags:**

service configuration.

atp.Status=obsolete

cryptographic primitive.

atp.Status=obsolete

atp.Status=obsolete

*Parent Container* CalSymKeyWrapSym

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

139 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

*Description* Name of a C symbol which contains the configuration of the underlying

*Value Configuration Class Pre-compile time* X All Variants

*Description* Name of the cryptographic primitive to use. **Tags:**

atp.Status=obsolete

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

Container for incorporation of AsymPrivateKeyWrapAsym primitives.

which implement a asymmetrical wrapping of the private part of an

*SWS Item* **ECUC\_Cal\_00778 : (Obsolete)**  *Name* CalSymKeyWrapSymPrimitiveName

*Parent Container* CalSymKeyWrapSymConfig

*Type* EcucStringParamDef

*Scope / Dependency* scope: local

<span id="page-139-0"></span>**10.2.51 CalAsymPrivateKeyWrapAsym**

*SWS Item* **ECUC\_Cal\_00767 : (Obsolete)**  *Container Name* CalAsymPrivateKeyWrapAsym

*SWS Item* **ECUC\_Cal\_00802 : (Obsolete)** 

*Parent Container* CalAsymPrivateKeyWrapAsym

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

**Tags:**

*SWS Item* **ECUC\_Cal\_00771 : (Obsolete)** 

**Tags:**

atp.Status=obsolete

*Name* CalAsymPrivateKeyWrapAsymMaxCtxBufByteSize

asymmetric key.

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

atp.Status=obsolete

*Scope / Dependency* scope: local

*Multiplicity* 1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*No Included Containers* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Description* 

*Link time* -- *Post-build time* --

140 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

*Description* The maximum, in bytes, of all context buffers used in all CPL primitives

*Name* CalAsymPrivateKeyWrapAsymMaxPrivKeySize

atp.Status=obsolete

*Value Configuration Class Pre-compile time* X All Variants

*Name* CalAsymPrivateKeyWrapAsymMaxPubKeySize

atp.Status=obsolete

*Value Configuration Class Pre-compile time* X All Variants

*Container Name Multiplicity Scope / Dependency* 

<span id="page-140-0"></span>**10.2.52 CalAsymPrivateKeyWrapAsymConfig**

*SWS Item* **ECUC\_Cal\_00768 : (Obsolete)**  *Container Name* CalAsymPrivateKeyWrapAsymConfig

**Tags:**

service configuration.

*Link time* -- *Post-build time* --

0..32

**Tags:**

*Link time* -- *Post-build time* --

*Description* The maximum length, in bytes, of all public key types used in all CPL

primitives which implement an asymmetrical key wrapping.

Container for configuration of service

identifier of a service configuration.

The container name serves as a symbolic name for the

AsymPrivateKeyWrapAsym.

Container for configuration of service AsymPrivateKeyWrapAsym. The container name serves as a symbolic name for the identifier of a

atp.Status=obsolete

*Description* The maximum length, in bytes, of all private information types used in all

CPL primitives which implement an asymmetrical key wrapping.

*Parent Container* CalAsymPrivateKeyWrapAsym

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Included Containers* 

g

*Description* 

*Scope / Dependency* scope: local

CalAsymPrivateKeyWrapAsymConfi

*Scope / Dependency* scope: local

**Tags:**

*SWS Item* **ECUC\_Cal\_00787 : (Obsolete)** 

*Parent Container* CalAsymPrivateKeyWrapAsym

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

**Tags:**

141 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

atp.Status=obsolete

*Name* CalAsymPrivateKeyWrapAsymInitConfiguration

cryptographic primitive.

atp.Status=obsolete

*Value Configuration Class Pre-compile time* X All Variants

*Name* CalAsymPrivateKeyWrapAsymPrimitiveName

atp.Status=obsolete

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Name of a C symbol which contains the configuration of the underlying

*SWS Item* **ECUC\_Cal\_00770 : (Obsolete)** 

*Parent Container* CalAsymPrivateKeyWrapAsymConfig

**Tags:**

*SWS Item* **ECUC\_Cal\_00769 : (Obsolete)** 

*Type* EcucStringParamDef

*Scope / Dependency* scope: local

<span id="page-141-0"></span>**10.2.53 CalAsymPrivateKeyWrapSym**

*SWS Item* **ECUC\_Cal\_00766 : (Obsolete)**  *Container Name* CalAsymPrivateKeyWrapSym

*SWS Item* **ECUC\_Cal\_00803 : (Obsolete)** 

**Tags:**

atp.Status=obsolete

*Parent Container* CalAsymPrivateKeyWrapAsymConfig *Description* Name of the cryptographic primitive to use. **Tags:**

*Type* EcucStringParamDef

*Scope / Dependency* scope: local

*Configuration Parameters* 

*Multiplicity* 1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*No Included Containers* 

*Configuration Parameters* 

*Description* 

142 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

Container for incorporation of AsymPrivateKeyWrapSym primitives.

*Name* CalAsymPrivateKeyWrapSymMaxCtxBufByteSize

asymmetric key.

*Value Configuration Class Pre-compile time* X All Variants

*Name* CalAsymPrivateKeyWrapSymMaxPrivKeySize

atp.Status=obsolete

*Value Configuration Class Pre-compile time* X All Variants

*Name* CalAsymPrivateKeyWrapSymMaxSymKeySize

atp.Status=obsolete

*Value Configuration Class Pre-compile time* X All Variants

*Container Name Multiplicity Scope / Dependency* 

*Link time* -- *Post-build time* --

0..32

*Link time* -- *Post-build time* --

*Description* The maximum, in bytes, of all key lengths used in all CPL primitives which implement an asymmetrical key wrapping.

*Link time* -- *Post-build time* --

*Description* The maximum length, in bytes, of all private information types used in all

CPL primitives which implement an asymmetrical key wrapping.

atp.Status=obsolete

*Description* The maximum, in bytes, of all context buffers used in all CPL primitives

which implement a symmetrical wrapping of the private part of an

*Parent Container* CalAsymPrivateKeyWrapSym

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Included Containers* 

g

*Scope / Dependency* scope: local

CalAsymPrivateKeyWrapSymConfi

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

**Tags:**

*SWS Item* **ECUC\_Cal\_00775 : (Obsolete)** 

**Tags:**

*SWS Item* **ECUC\_Cal\_00776 : (Obsolete)** 

**Tags:**

*Parent Container* CalAsymPrivateKeyWrapSym

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*Parent Container* CalAsymPrivateKeyWrapSym

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

143 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

Container for configuration of service

The container name serves as a symbolic name for the

AsymPrivateKeyWrapSym.

identifier of a service configuration.

**Tags:**

*Description* Name of a C symbol which contains the configuration of the underlying

<span id="page-143-0"></span>**10.2.54 CalAsymPrivateKeyWrapSymConfig**

*Description* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*SWS Item* **ECUC\_Cal\_00772 : (Obsolete)**  *Container Name* CalAsymPrivateKeyWrapSymConfig

**Tags:**

*SWS Item* **ECUC\_Cal\_00774 : (Obsolete)** 

*Parent Container* CalAsymPrivateKeyWrapSymConfig

**Tags:**

*SWS Item* **ECUC\_Cal\_00773 : (Obsolete)** 

*Type* EcucStringParamDef

*Scope / Dependency* scope: local

*Parent Container* CalAsymPrivateKeyWrapSymConfig *Description* Name of the cryptographic primitive to use. **Tags:**

*Type* EcucStringParamDef

*Scope / Dependency* scope: local

service configuration.

atp.Status=obsolete

*Name* CalAsymPrivateKeyWrapSymInitConfiguration

cryptographic primitive.

atp.Status=obsolete

*Value Configuration Class Pre-compile time* X All Variants

*Name* CalAsymPrivateKeyWrapSymPrimitiveName

atp.Status=obsolete

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

atp.Status=obsolete

Container for configuration of service AsymPrivateKeyWrapSym. The container name serves as a symbolic name for the identifier of a

144 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

*Link time* -- *Post-build time* --

*No Included Containers* 

<span id="page-144-0"></span>**10.3Published Information**

(SRS\_BSW\_00402, SRS\_BSW\_00003)

[SWS\_Cal\_00780]⌈ The standardized common published parameters as required by

according module abbreviation can be found in the List of Basic Software Modules [\[1\].](#page-8-5) ⌋

Additional module-specific published parameters are listed below if applicable.

SRS\_BSW\_00402 in the General Requirements on Basic Software Modules [\[3\]](#page-8-4) shall be published within the header file of this module and need to be provided in the BSW Module Description. The

145 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -

<span id="page-145-0"></span>**11 Not applicable requirements**

[SWS\_Cal\_00781]⌈ These input requirements are not applicable to this specification.⌋(

SRS\_BSW\_00309, SRS\_BSW\_00314, SRS\_BSW\_00358, SRS\_BSW\_00467)

SRS\_BSW\_00411, SRS\_BSW\_00101, SRS\_BSW\_00164, SRS\_BSW\_00307, SRS\_BSW\_00308,

146 of 146 Document ID 438: AUTOSAR\_SWS\_CryptoAbstractionLibrary - AUTOSAR confidential -