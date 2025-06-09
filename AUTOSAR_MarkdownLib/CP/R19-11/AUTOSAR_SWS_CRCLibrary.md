1 of 60 Document ID 16: AUTOSAR\_SWS\_CRCLibrary - AUTOSAR confidential -

**Document Title** Specification of CRC Routines

**Document Change History**

No content changes

nal to published

Editorial changes

Editorial changes

E2E Profile 7 Editorial changes

Editorial changes

Editorial changes

Editorial changes

documentation

ing CCITT standard

corrected

available

the polynomial 0x8005

Changed Document Status from Fi-

Introduction of a new CRC-16 with

Introduction of a new CRC-64 for

Corrected the magic check for the

 Introduction of a new CRC-32 with the polynomial 0xF4ACFB13

CRC32 IEEE 802.3 check values

Removed chapter(s) on change

Removal of debugging concept

The GetVersionInfo API is always

 New examples on how to use CRC routines and clarifications concern-

CRC32 and CRC32P4

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

2019-11-28 R19-11 AUTOSAR

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2014-03-31 4.1.3 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Change Description**

Management

Management

Management

Management

Management

Management

Management

Management

Administration

Administration

Release

Release

Release

Release

Release

Release

Release

Release

**Document Identification No** 16

 New parameter added to APIs in order to chain CRC computations. CRC check values corrected and checked values better explained.

Introduction of a new CRC-8 with

CRC-8 is now compliant to SAE

 Separated CRC requirements from Memory Services Requirements

 Separated CRC requirements from Memory Services Requirements

Document meta information extend-

Small layout adaptations made

Crc\_CalculateCRC32 APIs,

er changed to uint8 pointer

Document structure adapted to

 Requirements traceability update Reentrancy at calculating CRC with

common Release 2.0 SWS Tem-

Crc\_DataPtr parameter : void point-

CRC magic check added.

the polynomial 2Fh

Legal disclaimer revised

CRC8 management added

CRC8 management added

 "Advice for users" revised "Revision Information" added

Crc\_CalculateCRC16 and

Legal disclaimer revised

UML model introduction

hardware support

Initial Release

J1850

ed

plate.

2 of 60 Document ID 16: AUTOSAR\_SWS\_CRCLibrary - AUTOSAR confidential -

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

Administration

Administration

Administration

Administration

Administration

Administration

Administration

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2008-02-01 3.0.2 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

2006-11-28 2.1.1 AUTOSAR

2006-05-16 2.0 AUTOSAR

2005-05-31 1.0 AUTOSAR

3 of 60 Document ID 16: AUTOSAR\_SWS\_CRCLibrary - AUTOSAR confidential -

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the companies that have contributed to it shall not be liable for any use of the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission

The work has been developed for automotive applications only. It has neither been

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

in writing from the publisher.

work.

6 of 60 Document ID 16: AUTOSAR\_SWS\_CRCLibrary - AUTOSAR confidential -

<span id="page-5-0"></span>**1 Introduction and functional overview**

The CRC library contains the following routines for CRC calculation:

TOSAR Basic Software module CRC.

CRC8H2F: CRC8 0x2F polynomial

CRC32P4: CRC32 0x1F4ACFB13 polynomial

Fast execution, but larger code size (ROM table)

Slower execution, but small code size (no ROM table) Hardware supported CRC calculation (device specific):

CRC8: SAEJ1850

CRC64: CRC-64-ECMA

Table based calculation:

Runtime calculation:

lowing calculation methods are possible:

Fast execution, less CPU time

 CRC16 CRC32

ture.

This specification specifies the functionality, API and the configuration of the AU-

For all routines (CRC8, CRC8H2F, CRC16, CRC32, CRC32P4 and CRC64), the fol-

All routines are re-entrant and can be used by multiple applications at the same time. Hardware supported CRC calculation may be supported by some devices in the fu-

7 of 60 Document ID 16: AUTOSAR\_SWS\_CRCLibrary - AUTOSAR confidential -

<span id="page-6-0"></span>**2 Acronyms and abbreviations**

*Description:*

CRC Cyclic Redundancy Check ALU Arithmetic Logic Unit

*Abbreviation / Acronym:*

tained in the AUTOSAR glossary, must appear in a local glossary.

Acronyms and abbreviations, which have a local scope and therefore are not con-

8 of 60 Document ID 16: AUTOSAR\_SWS\_CRCLibrary - AUTOSAR confidential -

ITU-T Recommendation X.25 (10/96) (Previously "CCITT Recommendation") SERIES X: DATA NETWORKS AND OPEN SYSTEM COMMUNICATION

Interface between Data Terminal Equipment (DTE) and Data Circuit-terminating

data link layer transmitted bit patterns by the DCE and the DTE"

Equipment (DCE) for terminals operating in the packet mode and connected to public

Section 2.2.7.4 "Frame Check Sequence (FCS) field" and Appendix I "Examples of

<span id="page-7-0"></span>**3 Related documentation**

AUTOSAR\_TR\_BSWModuleList.pdf

AUTOSAR\_SRS\_BSWGeneral.pdf

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

[6] A Painless Guide To CRC Error Detection Algorithms, Ross N. Williams

<span id="page-7-5"></span>[3] General Requirements on Basic Software Modules,

<span id="page-7-6"></span>[1] List of Basic Software Modules,

<span id="page-7-3"></span>[2] Layered Software Architecture,

[4] Requirements on Libraries,

AUTOSAR\_SRS\_Libraries.pdf

<span id="page-7-4"></span>[5] Specification of ECU Configuration,

[8] Specification of Platform Types,

[9] Specification of Standard Types,

AUTOSAR\_TPS\_ECUConfiguration.pdf

[7] Basic Software Module Description Template,

AUTOSAR\_SWS\_PlatformTypes.pdf

AUTOSAR\_SWS\_StandardTypes.pdf

<span id="page-7-2"></span>**3.2 Related standards and norms**

[12] CCITT-FALSE 16-bit CRC. Refer to:

[11] SAE-J1850 8-bit CRC

Public data networks – Interfaces

data networks by dedicated circuit

[10] Specification of C Implementation Rules, AUTOSAR\_TR\_CImplementationRules.pdf

AUTOSAR\_TPS\_BSWModuleDescriptionTemplate.pdf

<span id="page-7-1"></span>**3.1 Input documents** 

9 of 60 Document ID 16: AUTOSAR\_SWS\_CRCLibrary - AUTOSAR confidential -

[http://www.itu.int/rec/dologin\\_pub.asp?lang=e&id=T-REC-X.25-199610-I!!PDF-](http://www.itu.int/rec/dologin_pub.asp?lang=e&id=T-REC-X.25-199610-I!!PDF-E&type=items)

<span id="page-8-0"></span>[14] "32-Bit Cyclic Redundancy Codes for Internet Applications" [Koopman 2002]

<span id="page-8-1"></span>[15] Wikipedia.org – listing of CRCs, including CRC-64-ECMA [https://en.wikipedia.org/wiki/Cyclic\\_redundancy\\_check](https://en.wikipedia.org/wiki/Cyclic_redundancy_check)

[E&type=items](http://www.itu.int/rec/dologin_pub.asp?lang=e&id=T-REC-X.25-199610-I!!PDF-E&type=items)

[13] IEEE 802.3 Ethernet 32-bit CRC

10 of 60 Document ID 16: AUTOSAR\_SWS\_CRCLibrary - AUTOSAR confidential -

<span id="page-9-0"></span>**4 Constraints and assumptions**

<span id="page-9-2"></span>**4.2 Applicability to car domains**

<span id="page-9-1"></span>**4.1 Limitations**

No known limitations.

No restrictions.

11 of 60 Document ID 16: AUTOSAR\_SWS\_CRCLibrary - AUTOSAR confidential -

<span id="page-10-0"></span>**5 Dependencies to other modules**

There are no dependencies to other modules.

SWS\_Crc\_00051

SWS\_Crc\_00051

SWS\_Crc\_00051

SWS\_Crc\_00051

SWS\_Crc\_00051

SWS\_Crc\_00051

SWS\_Crc\_00051

SWS\_Crc\_00051

SWS\_Crc\_00051

SWS\_Crc\_00051

SWS\_Crc\_00051

SWS\_Crc\_00051

SWS\_Crc\_00051

SWS\_Crc\_00051

12 of 60 Document ID 16: AUTOSAR\_SWS\_CRCLibrary - AUTOSAR confidential -

<span id="page-11-0"></span>**6 Requirements traceability**

SRS\_BSW\_00005 Modules of the µC Abstraction Layer

SRS\_BSW\_00006 The source code of software mo-

SRS\_BSW\_00007 All Basic SW Modules written in C

SRS\_BSW\_00009 All Basic SW Modules shall be

standard.

tion

C 2012 Standard.

SRS\_BSW\_00010 The memory consumption of all Ba-

supported platforms.

SRS\_BSW\_00101 The Basic Software Module shall be

SRS\_BSW\_00160 Configuration files of AUTOSAR Ba-

SRS\_BSW\_00161 The AUTOSAR Basic Software shall

SRS\_BSW\_00162 The AUTOSAR Basic Software shall

SRS\_BSW\_00164 The Implementation of interrupt ser-

SRS\_BSW\_00168 SW components shall be tested by a

the Basis-SW

SRS\_BSW\_00170 The AUTOSAR SW Components

ties, driver demands

SRS\_BSW\_00172 The scheduling strategy that is built

used in the system

SRS\_BSW\_00302 All AUTOSAR Basic Software Mo-

or modules

human beings

horizontal interfaces

compiler dependent.

**Requirement Description Satisfied by**

(MCAL) may not have hard coded

dules above the µC Abstraction Layer (MCAL) shall not be processor and

language shall conform to the MISRA

documented according to a common

sic SW Modules shall be documented for a defined configuration for all

able to initialize variables and hardware in a separate initialization func-

sic SW module shall be readable for

provide a microcontroller abstraction layer which provides a standardized interface to higher software layers

provide a hardware abstraction layer

vice routines shall be done by the Operating System, complex drivers

function defined in a common API in

shall provide information about their dependency from faults, signal quali-

inside the Basic Software Modules shall be compatible with the strategy

dules shall only export information

needed by other modules

SWS\_Crc\_00051

SWS\_Crc\_00051

SWS\_Crc\_00051

SWS\_Crc\_00051

SWS\_Crc\_00051

SWS\_Crc\_00051

SWS\_Crc\_00051

SWS\_Crc\_00051

SWS\_Crc\_00051

SWS\_Crc\_00051

SWS\_Crc\_00051

SWS\_Crc\_00051

SWS\_Crc\_00051

SWS\_Crc\_00051

13 of 60 Document ID 16: AUTOSAR\_SWS\_CRCLibrary - AUTOSAR confidential -

SRS\_BSW\_00304 All AUTOSAR Basic Software Mo-

SRS\_BSW\_00306 AUTOSAR Basic Software Modules

SRS\_BSW\_00308 AUTOSAR Basic Software Modules

SRS\_BSW\_00309 All AUTOSAR Basic Software Mo-

SRS\_BSW\_00314 All internal driver modules shall sepa-

SRS\_BSW\_00321 The version numbers of AUTOSAR

SRS\_BSW\_00323 All AUTOSAR Basic Software Mo-

meters for validity

SRS\_BSW\_00325 The runtime of interrupt service routi-

SRS\_BSW\_00328 All AUTOSAR Basic Software Mo-

SRS\_BSW\_00330 It shall be allowed to use macros

SRS\_BSW\_00331 All Basic Software Modules shall

SRS\_BSW\_00333 For each callback function it shall be

context or not

SRS\_BSW\_00334 All Basic Software Modules shall

SRS\_BSW\_00336 Basic SW module shall be able to shutdown

meta data

information

code

from the service routine

pendent

dules shall use the following data types instead of native C data types

SRS\_BSW\_00305 Data types naming convention SWS\_Crc\_00051

shall be compiler and platform inde-

SRS\_BSW\_00307 Global variables naming convention SWS\_Crc\_00051

shall not define global data in their header files, but in the C file

dules shall indicate all global data with read-only purposes by explicitly

SRS\_BSW\_00312 Shared code shall be reentrant SWS\_Crc\_00051

rate the interrupt frame definition

Basic Software Modules shall be enumerated according specific rules

dules shall check passed API para-

nes and functions that are running in interrupt context shall be kept short

SRS\_BSW\_00327 Error values naming convention SWS\_Crc\_00051

dules shall avoid the duplication of

instead of functions where source code is used and runtime is critical

strictly separate error and status

specified if it is called from interrupt

provide an XML file that contains the

SRS\_BSW\_00335 Status values naming convention SWS\_Crc\_00051

SRS\_BSW\_00337 Classification of development errors SWS\_Crc\_00051 SRS\_BSW\_00339 Reporting of production relevant error SWS\_Crc\_00051

assigning the const keyword

SWS\_Crc\_00051

SWS\_Crc\_00051

SWS\_Crc\_00051

SWS\_Crc\_00051

SWS\_Crc\_00051

SWS\_Crc\_00051

SWS\_Crc\_00051

SWS\_Crc\_00051

SWS\_Crc\_00051

SWS\_Crc\_00051

SWS\_Crc\_00051

SWS\_Crc\_00051

SWS\_Crc\_00051

SWS\_Crc\_00051

SWS\_Crc\_00051

14 of 60 Document ID 16: AUTOSAR\_SWS\_CRCLibrary - AUTOSAR confidential -

status

unit

place

SRS\_BSW\_00341 Module documentation shall contains all needed informations

SRS\_BSW\_00342 It shall be possible to create an AU-

SRS\_BSW\_00343 The unit of time for specification and

SRS\_BSW\_00344 BSW Modules shall support link-time configuration

SRS\_BSW\_00347 A Naming seperation of different

SRS\_BSW\_00348 All AUTOSAR standard types and

SRS\_BSW\_00350 All AUTOSAR Basic Software Mo-

SRS\_BSW\_00353 All integer type definitions of target

SRS\_BSW\_00358 The return type of init() functions

SRS\_BSW\_00359 All AUTOSAR Basic Software Mo-

SRS\_BSW\_00360 AUTOSAR Basic Software Modules

have parameters

SRS\_BSW\_00361 All mappings of not standardized

SRS\_BSW\_00369 All AUTOSAR Basic Software Mo-

SRS\_BSW\_00371 The passing of function pointers as

SRS\_BSW\_00373 The main processing function of each

convention

header

header

le

TOSAR ECU out of modules provided as source code and modules provided as object code, even mixed

configuration of Basic SW modules shall be preferably in physical time

instances of BSW drivers shall be in

constants shall be placed and organized in a standard type header file

ling/disabling of detection and report-

and compiler specific scope shall be placed and organized in a single type

implemented by AUTOSAR Basic Software Modules shall be void

dules callback functions shall avoid return types other than void if possib-

callback functions are allowed to

keywords of compiler specific scope shall be placed and organized in a compiler specific type and keyword

dules shall not return specific development error codes via the API

API parameter is forbidden for all AUTOSAR Basic Software Modules

AUTOSAR Basic Software Module shall be named according the defined

dules shall allow the enab-

ing of development errors.

SWS\_Crc\_00051

SWS\_Crc\_00051

SWS\_Crc\_00051

SWS\_Crc\_00051

SWS\_Crc\_00051

SWS\_Crc\_00051

SWS\_Crc\_00051

SWS\_Crc\_00051

SWS\_Crc\_00051

SWS\_Crc\_00051

SWS\_Crc\_00051

SWS\_Crc\_00051

SWS\_Crc\_00051

SWS\_Crc\_00051

SWS\_Crc\_00051

SWS\_Crc\_00011, SWS\_Crc\_00017

15 of 60 Document ID 16: AUTOSAR\_SWS\_CRCLibrary - AUTOSAR confidential -

SRS\_BSW\_00375 Basic Software Modules shall report wake-up reasons

SRS\_BSW\_00378 AUTOSAR shall provide a boolean

SRS\_BSW\_00383 The Basic Software Module specifi-

SRS\_BSW\_00384 The Basic Software Module specifi-

SRS\_BSW\_00386 The BSW shall specify the configura-

SRS\_BSW\_00388 Containers shall be used to group

SRS\_BSW\_00395 The Basic Software Module specifi-

SRS\_BSW\_00398 The link-time configuration is achie-

SRS\_BSW\_00399 Parameter-sets shall be located in a

SRS\_BSW\_00400 Parameter shall be selected from

SRS\_BSW\_00401 Documentation of multiple instances

available

SRS\_BSW\_00404 BSW Modules shall support postbuild configuration

SRS\_BSW\_00405 BSW Modules shall support multiple configuration sets

SRS\_BSW\_00406 A static status variable denoting if a

SRS\_BSW\_00407 Each BSW module shall provide a

implementation

SRS\_BSW\_00409 All production code error ID symbols

loaded after the code

tion for detecting an error

cations shall specify which other configuration files from other modules they use at least in the descrip-

cations shall specify at least in the description which other modules they

SRS\_BSW\_00385 List possible error notifications SWS\_Crc\_00051

configuration parameters that are defined for the same object

cations shall list all configuration

separate segment and shall be

multiple sets of parameters after code has been loaded and started

of configuration parameters shall be

BSW module is initialized shall be initialized with value 0 before any APIs of the BSW module is called

function to read out the version information of a dedicated module

are defined by the Dem module and shall be retrieved by the other BSW modules from Dem configuration

parameter dependencies

SRS\_BSW\_00389 Containers shall have names SWS\_Crc\_00051

ved on object code basis in the stage after compiling and before linking

type

tion

require

SWS\_Crc\_00011, SWS\_Crc\_00017

SWS\_Crc\_00051

SWS\_Crc\_00051

SWS\_Crc\_00051

SWS\_Crc\_00051

SWS\_Crc\_00051

SWS\_Crc\_00051

SWS\_Crc\_00051

SWS\_Crc\_00051

SWS\_Crc\_00051

SWS\_Crc\_00051

SWS\_Crc\_00051

SWS\_Crc\_00051

SWS\_Crc\_00051

SWS\_Crc\_00065, SWS\_Crc\_00070

SWS\_Crc\_00002, SWS\_Crc\_00003, SWS\_Crc\_00056, SWS\_Crc\_00057, SWS\_Crc\_00062, SWS\_Crc\_00063, SWS\_Crc\_00064, SWS\_Crc\_00067, SWS\_Crc\_00068, SWS\_Crc\_00069

16 of 60 Document ID 16: AUTOSAR\_SWS\_CRCLibrary - AUTOSAR confidential -

SRS\_BSW\_00410 Compiler switches shall have defined

SRS\_BSW\_00414 Init functions shall have a pointer to a

SRS\_BSW\_00415 Interfaces which are provided exclu-

SRS\_BSW\_00416 The sequence of modules to be ini-

SRS\_BSW\_00417 Software which is not part of the SW-

SRS\_BSW\_00422 Pre-de-bouncing of error status in-

SRS\_BSW\_00423 BSW modules with AUTOSAR inter-

SRS\_BSW\_00424 BSW module main processing func-

SRS\_BSW\_00425 The BSW module description templa-

wait state

lable objects

SRS\_BSW\_00427 ISR functions shall be defined and

description template

SRS\_BSW\_00428 A BSW module shall state if its main

SRS\_BSW\_00432 Modules should have separate main

SRS\_BSW\_00433 Main processing functions are only

SRS\_LIBS\_08518 The CRC Library shall provide diffe-

SRS\_LIBS\_08525 The CRC library shall support the

dules shall apply a naming rule for enabling/disabling the existence of

SRS\_BSW\_00412 - SWS\_Crc\_00051

configuration structure as single pa-

sively for one module shall be separated into a dedicated header file

C shall report error events only after

formation is done within the DEM

faces shall be describable with the means of the SW-C Template

tions shall not be allowed to enter a

te shall provide means to model the defined trigger conditions of schedu-

documented in the BSW module

processing function(s) has to be executed in a specific order or sequence

SRS\_BSW\_00429 Access to OS is restricted SWS\_Crc\_00051

processing functions for read/receive

allowed to be called from task bodies provided by the BSW Scheduler

rent calculation methods, optimizing either performance or memory usage

standard generator polynomials

and write/transmit data path

tialized shall be configurable

the DEM is fully operational.

SRS\_BSW\_00411 All AUTOSAR Basic Software Mo-

values

the API

rameter

SWS\_Crc\_00065, SWS\_Crc\_00070

17 of 60 Document ID 16: AUTOSAR\_SWS\_CRCLibrary - AUTOSAR confidential -

SRS\_LIBS\_08526 The CRC Library shall support cur-

rent standards of CRC calculation

18 of 60 Document ID 16: AUTOSAR\_SWS\_CRCLibrary - AUTOSAR confidential -

<span id="page-17-0"></span>**7 Functional specification**

<span id="page-17-1"></span>**7.1 Basic Concepts of CRC Codes**

D = (dn-1, dn-2, dn-3, … , d1, d0),

Let D be a bitwise representation of data with a total number of n bit, i.e.

with d0,d1,… = 0b,1b. The corresponding *Redundant Code* C is represented by

C =(D, R)= (dn-1, dn-2, dn-3, … , d2, d1, d0, rk-1, … , r2, r1, r<sup>0</sup> )

with r0, r1,… = 0b,1b and R = (rk-1, … , r2, r1, r<sup>0</sup> ) The code is simply a concatenation of the data and the redundant part. (For our application, we will chose k = 16, 32 and

CRC-Algorithms are related to *polynomials* with coefficients in the finite *field of two* 

The operation is identified as the binary operation *exclusive-or*, that is usually

We introduce some examples for *polynomials* with coefficients in the *field of two ele-*

Any code word, represented by n+k bit can be mapped to a polynomial of order n+k-1 with coefficients in the field of two elements. We use the intuitive mapping of

k+2 + d1X

<sup>2</sup> + d1X

k+1 + d<sup>0</sup> X

<sup>1</sup> + d0)

k

(ex. 1) p1(X) = 1b X<sup>3</sup>+ 0b X<sup>2</sup> + 1b X<sup>1</sup> + 0b X<sup>0</sup> = X3 + X

(ex. 2) p2(X) = 1b X<sup>2</sup>+ 1b X<sup>1</sup> + 1b X<sup>0</sup> = X<sup>2</sup>+ X<sup>1</sup> + 1b

k+n-2 + … + d2X

n-2 + … + d2X

*element*, using arithmetic operations and \* according to the following tables.

 *0b 1b \* 0b 1b 0b* 0b 1b *0b* 0b 0b *1b* 1b 0b *1b* 0b 1b

<span id="page-17-2"></span>**7.1.1 Mathematical Description**

n as a multiple of 16 resp. 32).

available in the ALU of any CPU.

For simplicity, we will write ab instead of a\*b

*ments* and give the simplified notation of it.

k+n-1 + dn-2X

k-1 + rk-2Xk-2 + … r<sup>1</sup> X + r<sup>0</sup>

n-1 + dn-2X

**+ … r<sup>1</sup> X + r<sup>0</sup>**

n+k bit as

the bits i.e.

+ rk-1X

**+ rk-1X**

C(X) = dn-1X

**k-1**

C(X) = X<sup>k</sup>(dn-1X

**+ rk-2Xk-2**

k-2

19 of 60 Document ID 16: AUTOSAR\_SWS\_CRCLibrary - AUTOSAR confidential -

2. There is a natural mapping of bit-sequences into this space of polynomials.

1. The construction principle of CRC Codes is based on polynomials with coefficients in the finite field of two elements. The operation of this field is identi-

A certain space CRC<sup>G</sup> of *Cyclic Redundant Code Polynomials* is defined to be a mul-

g<sup>1</sup> X + g0. By definition, for any code polynomial C(X) in CRCG there is a polynomial

For a fixed irreducible (i.e. prime-) polynomial G(X), the mapping M(X) C(X) is one-to-one. Now, how are data of a given codeword verified? This is basically a division of polynomials, using the *Euclidian Algorithm*. In practice, we are not interested in M(X), but in the *remainder* of the division, C(X) mod G(X). For a correct code word C, this remainder has to be *zero,* C(X) mod G(X) = 0. If this is not the case – there is an error in the codeword. Given G(X) has some additional algebraic proper-

Calculating the code word from the data can also be done with the Euclidian Algo-

0 = C(X) mod G(X) = [X<sup>k</sup>D(X)] mod G(X) R(X) mod G(X) (**\***)

We denote that the order of the Polynomial R(X) is less than the order of G(X), so the

For polynomial R(X) with coefficients in the finite field with two elements we have the remarkable property R(X) + R(X) = 0. If we add R(X) on both sides of equation (**\***) we

The important implication is that the redundant part of the requested code can be determined by using the Euclidian Algorithm for polynomials. At present, any CRC calculation method is a more or less sophisticated variation of this basic algorithm.

Up to this point, the propositions on CRC Codes are summarized as follows:

cal to the binary operation "xor" (exclusive or)

n-1

+ dn-2X

n-2

+ … + d1X

1

+ d<sup>0</sup> and the

ties, one can determine the error-location and correct the codeword.

+ gk-1 X

k-1

+ gk-2 X

**C(X) = X<sup>k</sup> D(X)** 

M(X) with

**R(X)**

C(X) = G(X) M(X).

tiple of a given *Generator Polynomial* G(X) = X<sup>k</sup>

rithm. For a given data polynomial D(x) = dn-1X

modulo division gives zero with remainder R(X):

R(X) mod G(X) = R(X).

R(X) = X<sup>k</sup>D(X) mod G(X).

obtain

C(X) = X<sup>k</sup>D(X) R(X) = M(X) G(X)

Performing the operation "mod G(X)" on both sides, one obtains

corresponding code polynomial C(X) we have

This mapping is one-to-one.

AUTOSAR CP R19-11

+ … + g<sup>2</sup> X

2 +

+ p1X + p<sup>0</sup> with coefficients in

+ … + q<sup>2</sup> X

2

+ q1 X

3. Both calculation and verification of the CRC code polynomial is based on divi-

4. This generator polynomial has to have certain algebraic properties in order to

+ … + p2X

+ qk-1 X

2

k-1

+ qk-2 X

k-2

sion modulo a given generator polynomial.

Given a Polynomial Pn(X) = pnX

Rn(X) Mn(X) Q(X) = Pn(X).

(Termination of recursion)

(Recursion n+1 n)

mum order n. Then

**Proof of recursion**

Rn+1(X) - Rn(X) = Q(X) [pn+1 X

Mn+1(X) = Mn(X) + pn+1 X

tains

(end of proof)

**Euclidian Algorithm - Recursive**

Let Pn+1(X) be of maximum order n+1.

the finite field of two elements. Let Q(X) = X<sup>k</sup>

If n < k, then choose Rn(X) = Pn(X) and Mn = 0.

Choose Rn+1(X) = Pn+1(X) mod Q(X) and Mn+1(X) so that

Then Rn+1(X) - Rn(X) = Pn+1(X) - Mn+1(X) Q(X) - Pn(X) Mn(X) Q(X).

Rn+1(X) - Rn(X) = pn+1 Q(X) Xn-k+1 + Mn(X) Q(X) - Mn+1(X) Q(X)

Rn+1(X) = Rn(X) (1)

Rn+1(X) Mn+1(X) Q(X) = Pn+1(X).

With Pn+1(X) - Pn(X) = pn+1 Q(X) Xn-k+1 we obtain

achieve error-detection and eventually error-correction.

n

<span id="page-19-0"></span>**7.1.2 Euclidian Algorithm for Binary Polynomials and Bit-Sequences**

+pn-1X

ynomial division of maximum order k-1 and Mn(X) corresponding so that

n-1

+ q0 be another polynomial of exact order k>0. Let Rn(X) be the remainder of the pol-

If n+1>= k calculate Pn(X) = Pn+1(X) – pn+1 Q(X) Xn-k+1. This polynomial is of maxi-

Pn+1(X) mod Q(X) = Pn(X) mod Q(X).

20 of 60 Document ID 16: AUTOSAR\_SWS\_CRCLibrary - AUTOSAR confidential -

n-k+1 + Mn(X) - Mn+1(X)]

n-k+1 (2)

On the left side, there is a polynomial of maximum order k-1. On the right side Q(X) is of exact order k. This implies that both sides are trivial and equal to zero. One ob-

+ X + 1b; n = 4; k = 2

+ X + 1b.

= X<sup>3</sup>

+ 1b.

21 of 60 Document ID 16: AUTOSAR\_SWS\_CRCLibrary - AUTOSAR confidential -

**Example**

P3(X) = X<sup>4</sup>

P2(X) = X<sup>3</sup>

P1(X) = X<sup>2</sup>

P(X) = P4(X) = X<sup>4</sup>

+ X<sup>2</sup>

ent implementing ALUs.

2. Generator polynomial G(X)

Map D(X), R(X) to codeword

used for 8-bit, 16-bit and 32-bit CRC calculation.

<span id="page-20-1"></span>**7.2 Standard parameters**

or reflected data)

Map Data to D(X)

+ X<sup>2</sup>

+ X + 1b – 1b X (X<sup>2</sup>

R(X) = P(X) mod Q(X) = R1(X) = P1(X) = X.

+ 1 – 1b (X<sup>2</sup>

+ X + 1b – 1b(X<sup>2</sup>

<span id="page-20-0"></span>**7.1.3 CRC calculation, Variations and Parameter**

CRC-Calculation methods are characterized as follows:

3. Start value and corresponding Polynomial S(X)

The calculation itself is organized in the following steps

R(X) = [ X<sup>k</sup> D(X) + Xn-k-1 S(X) + A(X)] mod G(X)

+ X + 1b; Q(X) = X<sup>2</sup>

+ X + 1) = X

+ X + 1b) X<sup>2</sup>

Based on the Euclidian Algorithm, some variations have been developed in order to improve the calculation performance. All these variations do not improve the capability to detect or correct errors – the so-called Hamming Distance of the resulting code is determined only by the generator polynomial. Variations simply optimize for differ-

1. Rule for Mapping of Data to a bit sequence (dn-1, dn-2, dn-3, … , d1, d0) and the

5. Rule for mapping the resulting CRC-remainder R(X) to codeword. (Standard

Perform Euclidian Algorithm on X<sup>k</sup> D(X) + Xn-k-1 S(X) + A(X) and determine

This section gives a rough overview on the standard parameters that are commonly

 Polynomial: Defines the generator polynomial which is used for the CRC algorithm.

Initial value: Defines the start condition for the CRC algorithm.

Input data reflected: Defines whether the bits of each input byte are

 CRC result width: Defines the result data width of the CRC calculation.

corresponding data polynomial D(X) (standard or reflected data).

4. Appendix A(X), also called XOR-value for modifying the final result.

+ X + 1b) = X<sup>2</sup>

reflected before being processed (see definition be-

fines whether the bits of the CRC result are reflected (see definition below). The result is reflected over 8-bit for a CRC8, over 16-bit for a CRC16 and

before the value is returned as the official check-

weak validator of implementations of the algorithm. The field contains the checksum obtained when the ASCII values '1' '2' '3' '4' '5' '6' '7' '8' '9' corresponding to values 31h 32h 33h 34h 35h 36h 37h 38h 39h is fed through the specified algorithm.

over the entire data block, including the CRC result. An error-free data block will always result in the

representing the CRC-result XORed with 'XOR

where *x* is the data and *n* the number of data bits.

unique constant polynomial (magic check) -

value'- regardless of the data block content.

low).

sum.

Result data reflected: Similar to "Input data reflected" this parameter de-

over 32-bit for a CRC32.

Check: This field is a check value that can be used as a

Magic check: The CRC checking process calculates the CRC

Example of magic check: calculation of SAE-J1850 CRC8 (see detailed parameters

Data reflection: It is a reflection on a bit basis where data bits are written in the re-

CRC generation: CRC over 00h 00h 00h 00h, start value FFh:

CRC check: CRC over 00h 00h 00h 00h 59h, start value FFh:

C4h = 3Bh xor FFh

E.g. The reflection<sup>8</sup> of 2D<sup>16</sup> (*n* =8) (001011012) is B4<sup>16</sup> (101101002)

10002) is 1E6A2C48<sup>16</sup> (0001 1110 0110 1010 0010 1100 0100 10002).

o Magic check = CRC-result XORed with 'XOR value':

in [SWS\\_Crc\\_00030\)](#page-22-1) over data bytes 00h 00h 00h 00h:

o CRC-result = 59h

o CRC-result = 3Bh

verse order. The formula is:

XOR value: This Value is XORed to the final register value

22 of 60 Document ID 16: AUTOSAR\_SWS\_CRCLibrary - AUTOSAR confidential -

The reflection<sup>16</sup> of 12345678<sup>16</sup> (*n* =16) (0001 0010 0011 0100 0101 0110 0111

23 of 60 Document ID 16: AUTOSAR\_SWS\_CRCLibrary - AUTOSAR confidential -

The reflection<sup>32</sup> of 123456789ABCDEF0 (*n* =32) (0001 0010 0011 0100 0101 0110 0111 1000 1001 1010 1011 1100 1101 1110 1111 00002) is 0F7B3D591E6A2C48<sup>16</sup> (0000 1111 0111 1011 0011 1101 0101 1001 0001 1110 0110 1010 0010 1100 0100

The reflection<sup>8</sup> of 123456789ABCDEF0 (*n* =8) (0001 0010 0011 0100 0101 0110 0111 1000 1001 1010 1011 1100 1101 1110 1111 00002) is 84C2A6E195D3B7F0<sup>16</sup> (1000 0100 1100 0010 1010 0110 1110 0001 1001 0101 1101 0011 1011 0111 1111

<span id="page-22-1"></span>**[SWS\_Crc\_00030]** ⌈The Crc\_CalculateCRC8() function of the CRC module shall

**[SWS\_Crc\_00052]** ⌈ The Crc\_CalculateCRC8() function of the CRC module shall

Data bytes (hexadecimal) CRC

00 00 00 00 59 F2 01 83 37 0F AA 00 55 79 00 FF 55 11 B8 33 22 55 AA BB CC DD EE FF CB 92 6B 55 8C FF FF FF FF 74

implement the CRC8 routine based on the SAE-J1850 CRC8 Standard:

CRC result width: 8 bits Polynomial: 1Dh Initial value: FFh Input data reflected: No Result data reflected: No XOR value: FFh Check: 4Bh Magic check: C4h

10002).

00002).

⌋ ( )

⌋ ()

<span id="page-22-0"></span>**7.2.1 8-bit CRC calculation**

provide the following CRC results:

**7.2.1.1 8-bit SAE J1850 CRC Calculation**

24 of 60 Document ID 16: AUTOSAR\_SWS\_CRCLibrary - AUTOSAR confidential -

**[SWS\_Crc\_00002]** ⌈The CRC module shall implement the CRC16 routine based on

The computed FCS is equal to CRC16 XOR FFFFh when the frame is built (first

For the verification, the CRC16 (CCITT-FALSE) is computed on the same data +

Note that, if during the verification, the check would have been done on data + CRC16 (i.e. FCS XOR FFFFh) the resulting value would have been 0000h that is the

**7.2.1.2 8-bit 0x2F polynomial CRC Calculation**

shall provide the following CRC results:

<span id="page-23-0"></span>**7.2.2 16-bit CRC calculation**

CCITT-FALSE magic check.

**7.2.2.1 16-bit CCITT-FALSE CRC16**

the CCITT-FALSE CRC16 Standard:

Note concerning the standard document [8]:

complement of the CCITT-FALSE CRC16).

FCS, and the resulting value is always 1D0Fh.

CRC result width: 16 bits Polynomial: 1021h Initial value: FFFFh Input data reflected: No

⌋ ( )

⌋ ()

CRC result width: 8 bits Polynomial: 2Fh Initial value: FFh Input data reflected: No Result data reflected: No XOR value: FFh Check: DFh Magic check: 42h

**[SWS\_Crc\_00042]** ⌈The Crc\_CalculateCRC8H2F() function of the CRC module shall

**[SWS\_Crc\_00053]** ⌈ The Crc\_CalculateCRC8H2F() function of the CRC module

Data bytes (hexadecimal) CRC

00 00 00 00 12 F2 01 83 C2 0F AA 00 55 C6 00 FF 55 11 77 33 22 55 AA BB CC DD EE FF 11 92 6B 55 33 FF FF FF FF 6C

implement the CRC8 routine based on the generator polynomial 0x2F:

25 of 60 Document ID 16: AUTOSAR\_SWS\_CRCLibrary - AUTOSAR confidential -

Result data reflected: No XOR value: 0000h Check: 29B1h Magic check: 0000h

**[SWS\_Crc\_00054]** ⌈ The Crc\_CalculateCRC16() function of the CRC module shall

Data bytes (hexadecimal) CRC

**[SWS\_Crc\_00067]** ⌈ The CRC module shall implement the CRC16 based on the

**[SWS\_Crc\_00068]** ⌈ The Crc\_CalculateCRC16ARC() function of the CRC module

00 00 00 00 84C0 F2 01 83 D374 0F AA 00 55 2023 00 FF 55 11 B8F9 33 22 55 AA BB CC DD EE FF F53F 92 6B 55 0745 FF FF FF FF 1D0F

**7.2.2.2 16-bit 0x8005 polynomial CRC calculation**

CRC result width: 16 bits Polynomial: 8005h Initial value: 0000h Input data reflected: Yes Result data reflected: Yes XOR value: 0000h Check: BB3Dh Magic check: 0000h

Data bytes (hexadecimal) CRC 00 00 00 00 0000 F2 01 83 C2E1 0F AA 00 55 0BE3 00 FF 55 11 6CCF 33 22 55 AA BB CC DD EE FF AE98 92 6B 55 E24E FF FF FF FF 9401

⌋ (SRS\_LIBS\_08525)

CRC-16/ARC Standard:

⌋ (SRS\_LIBS\_08525)

⌋ (SRS\_LIBS\_08525)

<span id="page-24-0"></span>**7.2.3 32-bit CRC calculation**

shall provide the following CRC results:

⌋ ()

provide the following CRC results:

26 of 60 Document ID 16: AUTOSAR\_SWS\_CRCLibrary - AUTOSAR confidential -

(including CRC)

**7.2.3.1 32-bit Ethernet CRC Calculation**

the IEEE-802.3 CRC32 Ethernet Standard:

input and the result.⌋ (SRS\_LIBS\_08525)

provide the following CRC results:

⌋ ()

CRC result width: 32 bits

Input data reflected: Yes Result data reflected: Yes

Polynomial: 04C11DB7h Initial value: FFFFFFFFh

XOR value: FFFFFFFFh Check: CBF43926h Magic check\*: DEBB20E3h

<span id="page-25-0"></span>**[SWS\_Crc\_00003]** ⌈The CRC module shall implement the CRC32 routine based on

**\*Important note:** To match the magic check value, the CRC must be appended in little endian format, i.e. low significant byte first. This is due to the reflections of the

**[SWS\_Crc\_00055]** ⌈ The Crc\_CalculateCRC32() function of the CRC module shall

This 32-bit CRC function is described in [\[14\].](#page-8-0) It has an advantage with respect to the

[SWS\_Crc\_00056]⌈ The CRC module shall implement the CRC32 routine using the

Data bytes (hexadecimal) CRC

00 00 00 00 2144DF1C F2 01 83 24AB9D77 0F AA 00 55 B6C9B287 00 FF 55 11 32A06212 33 22 55 AA BB CC DD EE FF B0AE863D 92 6B 55 9CDEA29B FF FF FF FF FFFFFFFF

**7.2.3.2 32-bit 0xF4ACFB13 polynomial CRC calculation**

Ethernet CRC – it has a Hamming Distance of 6 up to 4kB.

CRC result width: 32 bits

Input data reflected: Yes Result data reflected: Yes

Polynomial: F4'AC'FB'13h Initial value: FFFFFFFFh

XOR value: FFFFFFFFh Check: 16'97'D0'6Ah Magic check\*: 90'4C'DD'BFh

Hamming distance: 6, up to 4096 bytes

0x1'F4'AC'FB'13 (0xF4'AC'FB'13) polynomial:

27 of 60 Document ID 16: AUTOSAR\_SWS\_CRCLibrary - AUTOSAR confidential -

**\*Important note:** To match the magic check value, the CRC must be appended in little endian format, i.e. low significant byte first. This is due to the reflections of the

There are three notations for encoding the polynomial, so to clarify, all three nota-

FA'56'7D'89h

1. Normal representation with high bit = hex representation of polynomial as bi-

[SWS\_Crc\_00057]⌈ The Crc\_CalculateCRC32P4() function of the CRC module

2. Normal representation with high bit = Koopman representation \* 2 + 1

Data bytes (hexadecimal) CRC

00 00 00 00 6FB32240h F2 01 83 4F721A25h 0F AA 00 55 20662DF8h 00 FF 55 11 9BD7996Eh 33 22 55 AA BB CC DD EE FF A65A343Dh 92 6B 55 EE688A78h FF FF FF FF FFFFFFFFh

1 Polynomial as binary 0001`1111`0100`1010`1100`1111`1011`0001`0011

2 Normal representation with high bit 01'F4'AC'FB'13h 3 Normal representation F4'AC'FB'13h

4 Reversed reciprocal representation

shall provide the following CRC results:

(=Koopman representation)

input and the result. ⌋ (SRS\_LIBS\_08525)

tions are shown:

nary

⌋ ( SRS\_LIBS\_08525)

Notes:

28 of 60 Document ID 16: AUTOSAR\_SWS\_CRCLibrary - AUTOSAR confidential -

Data bytes (hexadecimal) CRC

**[SWS\_Crc\_00063]** ⌈ The Crc\_CalculateCRC64() function of the CRC module shall

1. Normal representation with high bit = hex representation of polynomial as bi-

2. Normal representation with high bit = Koopman representation \* 2 + 1

<span id="page-27-0"></span>**7.2.4 64-bit CRC calculation**

for long data (see below).

input and the result. ⌋ (SRS\_LIBS\_08525)

tions are shown:

Notes:

nary

4 Reversed reciprocal representation

provide the following CRC results:

**7.2.4.1 64-bit ECMA polynomial CRC calculation**

CRC result width: 64 bits

Input data reflected: Yes Result data reflected: Yes

This 62-bit CRC function is described in [\[15\].](#page-8-1) It has a good hamming distance of 4,

**[SWS\_Crc\_00062]**⌈ The CRC module shall implement the CRC64 routine using the

**\*Important note:** To match the magic check value, the CRC must be appended in little endian format, i.e. low significant byte first. This is due to the reflections of the

There are three notations for encoding the polynomial, so to clarify, all three nota-

1 Polynomial as binary 0001'0100'0010'1111'0000'1110'0001'1110'

0011

2 Normal representation with high bit 01'42'F0'E1'EB'A9'EA'36'93h 3 Normal representation 42'F0'E1'EB'A9'EA'36'93h

(=Koopman representation) A1'78'70'F5'D4'F5'1B'49h

1011'1010'1001'1110'1010'0011'0110'1001'

0x1'42'F0'E1'EB'A9'EA'36'93 (0x42'F0'E1'EB'A9'EA'36'93) polynomial:

Polynomial: 42'F0'E1'EB'A9'EA'36'93h Initial value: FFFFFFFFFFFFFFFFh

XOR value: FFFFFFFFFFFFFFFFh Check: 99'5D'C9'BB'DF'19'39'FAh Magic check\*: 49'95'8C'9A'BD'7D'35'3Fh

Hamming distance: 4, up to almost 8 GB

29 of 60 Document ID 16: AUTOSAR\_SWS\_CRCLibrary - AUTOSAR confidential -

00 00 00 00 F4A586351E1B9F4Bh F2 01 83 319C27668164F1C6h 0F AA 00 55 54C5D0F7667C1575h 00 FF 55 11 A63822BE7E0704E6h 33 22 55 AA BB CC DD EE FF 701ECEB219A8E5D5h 92 6B 55 5FAA96A9B59F3E4Eh FF FF FF FF FFFFFFFF00000000h

⌋ ( SRS\_LIBS\_08525)

30 of 60 Document ID 16: AUTOSAR\_SWS\_CRCLibrary - AUTOSAR confidential -

Data blocks are passed to the CRC routines using the parameters "start address",

The CRC library functions do not provide any error classification. CRC recalculation and comparison must be done by each module in the upper layer (e.g. NVRAM Man-

The CRC library functions do not provide any error detection mechanism.

For details, refer to the chapter 5.1.8 "Version Check" in SWS\_BSWGeneral.

The CRC library functions do not provide any error notification.

"size" and "start value". The return value is the CRC result.

<span id="page-29-0"></span>**7.3 General behavior**

<span id="page-29-1"></span>**7.4 Error classification**

<span id="page-29-2"></span>**7.5 Error detection**

<span id="page-29-3"></span>**7.6 Error notification**

<span id="page-29-4"></span>**7.7 Version check**

<span id="page-29-5"></span>**7.8 Debugging concept**

ager).

None

31 of 60 Document ID 16: AUTOSAR\_SWS\_CRCLibrary - AUTOSAR confidential -

**[SWS\_Crc\_00013]** ⌈If CRC routines are to be used as a library, the CRC modules' implementer shall develop the CRC module in a way that only those parts of the CRC

<span id="page-30-4"></span>**[SWS\_Crc\_00014]** ⌈The CRC function (with parameter *Crc\_IsFirstCall* = TRUE)

1. As 'Initial value' of the CRC computation, uses the attribute 'Initial value' of the

2. If the attribute 'Input data reflected' of the polynomial is TRUE, then reflects input data (byte per byte) obtained via parameters *Crc\_DataPtr* and

3. Compute the CRC over the data, the last CRC and the CRC polynomial:

4. Execute the XOR operation between crc and 'XOR value' of the polynomial:

5. If the attribute 'Result data reflected' of the polynomial is TRUE, then reflect

*Crc = reflectCrc size (Crc) (in the case 'Result data reflected' is* 

*Crc = f(Data, Crc, Polynomial)*

*Crc = Crc ^ PolynomialXorVal*

the CRC (over 8, 16 or 32 bits, depending on the CRC size):

*Data = reflect<sup>8</sup> (Data) (in the case 'Input data reflected' is* 

code that are used by other modules are linked into the final binary.⌋ ( )

*Crc = PolynomialInitVal*

<span id="page-30-0"></span>**8 API specification**

In this chapter, all types included from the following modules are listed:

*Module Header File Imported Type*

Std Std\_Types.h Std\_VersionInfoType

<span id="page-30-1"></span>**8.1 Imported types** 

<span id="page-30-2"></span>**8.2 Type definitions**

<span id="page-30-3"></span>**8.3 Function definitions**

shall do the following operations:

polynomial:

*Crc\_Length*:

*TRUE)*

**[SWS\_Crc\_00018]**⌈

⌋()

None.

32 of 60 Document ID 16: AUTOSAR\_SWS\_CRCLibrary - AUTOSAR confidential -

Example 1: calculation of CRC8: calculation of CRC8 SAEJ1850, over one of test patterns defined by SAE J1850 specification (00h, FFh, 55h, 11h results with CRC

*TRUE)*

*TRUE)*

Usage of CRC functions:

⌋ ( )

6. The CRC is returned:

shall do the following operations:

*return Crc*

Steps 2 and 3 are performed as long as data are available

data reflected' of the polynomial is TRUE:

Steps 2 to 6 are identical to **[\[SWS\\_Crc\\_00014\]](#page-30-4)** .⌋ ()

1. give a pointer to the data (*Crc\_DataPtr*)

is known by the chosen algorithm)

is the first or unique call

For the subsequent calls the user has to:

result of the previous call

is not the first call 5. call the CRC function

If done in one step:

6. get the CRC

B8h)

1. give a pointer to the data (*Crc\_DataPtr*)

2. give the number of bytes of data (*Crc\_Length*)

5. call the CRC function

6. get the CRC

2. give the number of bytes of data (*Crc\_Length*)

For the first or the unique call the user of a CRC function shall:

**[SWS\_Crc\_00041]** ⌈ The CRC function (with parameter *Crc\_IsFirstCall* = FALSE)

1. As 'Initial value' of the CRC computation, uses the parameter Crc\_StartValueX (where X is 8, 8H2F, 16, 32, P4 or 64) that should be the CRC result of the last call. The result is then XORed with 'XOR value' and reflected if 'Result

3. give the *Crc\_StartValueX* parameter a don't care value (the initialization value

4. give the *Crc\_IsFirstCall* parameter the value TRUE to inform the library that it

3. give the *Crc\_StartValueX* parameter (X is 8, 8H2F, 16, 32, P4 or 64) the CRC

4. give the *Crc\_IsFirstCall* parameter the value FALSE to inform the library that it

*Crc = reflectCrc size (Crc) (in the case 'Result data reflected' is* 

*Crc = Crc\_StartValueX ^ PolynomialXorVal*

33 of 60 Document ID 16: AUTOSAR\_SWS\_CRCLibrary - AUTOSAR confidential -

Example 3: calculation of CRC32 Ethernet Standard (see detailed parameters in

[SWS\\_Crc\\_00003\)](#page-25-0) over data bytes 01h 02h 03h 04h 05h 06h 07h 08h:

uint8 Array[4] = {0x00, 0xFF, 0x55, 0x11};

uint8 Array[4] = {0x00, 0xFF, 0x55, 0x11};

J1850, but it is compatible with AUTOSAR releases before R4.0:

uint8 Array[4] = {0x00, 0xFF, 0x55, 0x11};

resulting with start value equal to 0x00. \*/

uint8 Array[4] = {0x00, 0xFF, 0x55, 0x11};

resulting with start value equal to 0x00. \*/

resultSAE shall be equal to B8h

resultSAE shall be also equal to B8h

resultRel3 = resultR3 ^ 0xFF;

resultRel3 = resultR3 ^ 0xFF;

If done in several steps:

TRUE);

If done in one step:

value. \*/

value. \*/

CRC8.

If done in several steps:

uint8 ignored\_val = 0x00l; /\* any value, it is ignored \*/

uint8 ignored\_val = 0x00l; /\* any value, it is ignored \*/

uint8 resultSAE = Crc\_CalculateCRC8(&Array[0], 2, ignored\_val,

resultSAE = Crc\_CalculateCRC8(&Array[2], 1, resultSAE, FALSE); resultSAE = Crc\_CalculateCRC8(&Array[3], 1, resultSAE, FALSE);

Example 2: calculation of CRC8: calculation of that is *not* compatible with SAE

uint8 resultRel3 = Crc\_CalculateCRC8(&Array[0], 4, 0xFF, FALSE);

/\* The first call also gets IsFirstCall set to FALSE, and 0xFF as start value, which is immediately XORed with 0xFF by CalculateCRC8,

/\* The last XORing must be negated by the caller, to come to 0x00 XOR

resultRel3 contains the same value as computed by AUTOSAR R3.2 CRC8.

/\* The first call also gets IsFirstCall set to FALSE, and 0xFF as start value, which is immediately XORed with 0xFF by CalculateCRC8,

/\* The last XORing must be negated by the caller, to come to 0x00 XOR

resultRel3 contains also the same value as computed by AUTOSAR R3.2

uint8 resultRel3 = Crc\_CalculateCRC8(&Array[0], 2, 0xFF, FALSE);

resultRel3 = Crc\_CalculateCRC8(&Array[2], 1, resultRel3,FALSE); resultRel3 = Crc\_CalculateCRC8(&Array[3], 1, resultRel3, FALSE);

uint8 resultSAE = Crc\_CalculateCRC8(&Array[0], 4, ignored\_val, TRUE);

In one function call, CRC over 01h 02h 03h 04h 05h 06h 07h 08h, start value

(FFFFFFFFh) = 49C30432h and after reflection: 4C20C392h CRC-result of final call = 3FCA88C5h (final value)

The following C-code example shows that the caller modifies the start value by using the previous result (without any rework) and indicates that it is no more the first call: InterResult = Crc\_CalculateCRC32(&Array12345678[0], 4, 0xFFFFFFFF, TRUE); result = Crc\_CalculateCRC32(&Array12345678[4], 4, InterResult, FALSE);

 CRC-result of first call = B63CFBCDh (intermediate value) o CRC over 05h 06h 07h 08h, start value: B63CFBCDh xor *XOR value*

CRC-result = 3FCA88C5h (final value)

o CRC over 01h 02h 03h 04h, start value FFFFFFFFh:

FFFFFFFFh:

In two function calls:

<span id="page-33-0"></span>**8.3.1 8-bit CRC Calculation**

)

*Sync/Async* Synchronous

Crc\_Data

Crc\_Start

Crc\_Is FirstCall

Crc\_

*Reentrancy* Reentrant

**[SWS\_Crc\_00031]**⌈

*Service Na-*

*me*

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*(in)*

*[hex]* 0x01

**8.3.1.1 8-bit SAE J1850 CRC Calculation**

Crc\_CalculateCRC8

uint8 Crc\_CalculateCRC8 ( const uint8\* Crc\_DataPtr,

uint32 Crc\_Length, uint8 Crc\_StartValue8, boolean Crc\_IsFirstCall

34 of 60 Document ID 16: AUTOSAR\_SWS\_CRCLibrary - AUTOSAR confidential -

Ptr Pointer to start address of data block to be calculated.

TRUE: First call in a sequence or individual CRC calculation; start from initial value, ignore Crc\_StartValue8. FALSE: Subsequent call in a call sequence; Crc\_StartValue8 is interpreted to be the return value of the

Length Length of data block to be calculated in bytes.

Value8 Start value when the algorithm starts.

previous function call.

35 of 60 Document ID 16: AUTOSAR\_SWS\_CRCLibrary - AUTOSAR confidential -

TRUE: First call in a sequence or individual CRC calculation; start from initial value, ignore Crc\_StartValue8H2F. FALSE: Subsequent call in a call sequence; Crc\_StartValue8H2F is interpreted to be the

Crc\_DataPtr Pointer to start address of data block to be calculated.

Crc\_Length Length of data block to be calculated in bytes.

Value8H2F Start value when the algorithm starts.

*Return value* uint8 8 bit result of CRC calculation.

parameters

value of Crc\_StartValue8. ⌋ ( )

ters defined in [ECUC\\_Crc\\_00006.](#page-54-2)

)

*Sync/Async* Synchronous

Crc\_Start

Crc\_IsFirst Call

*Reentrancy* Reentrant

**[SWS\_Crc\_00043]**⌈

*Service Na-*

*me*

*Syntax*

*Service ID* 

*Parameters* 

*(in)*

*[hex]* 0x05

**8.3.1.2 8-bit 0x2F polynomial CRC Calculation**

Crc\_CalculateCRC8H2F

uint32 Crc\_Length,

uint8 Crc\_CalculateCRC8H2F ( const uint8\* Crc\_DataPtr,

uint8 Crc\_StartValue8H2F, boolean Crc\_IsFirstCall

*Available via* Crc.h

⌋()

*Description* This service makes a CRC8 calculation on Crc\_Length data bytes, with SAE J1850

**[SWS\_Crc\_00032]** ⌈The function Crc\_CalculateCRC8 shall perform a CRC8 calculation on Crc\_Length data bytes, pointed to by Crc\_DataPtr, with the starting

**[SWS\_Crc\_00033]** ⌈If the CRC calculation within the function Crc\_CalculateCRC8 is performed by hardware, then the CRC module's implementer shall ensure reentrancy of this function by implementing a (software based) locking mechanism. ⌋ ( )

Note: If large data blocks have to be calculated (>32 bytes, depending on performance of processor platform), the table based calculation method should be configured for the function Crc\_CalculateCRC8 in order to decrease the calculation time.

The function Crc\_CalculateCRC8 requires specification of configuration parame-

return value of the previous function call.

*Description* This service makes a CRC8 calculation with the Polynomial 0x2F on Crc\_Length

**[SWS\_Crc\_00044]** ⌈The function Crc\_CalculateCRC8H2F shall perform a CRC8 calculation with the polynomial 0x2F on Crc\_Length data bytes, pointed to by

**[SWS\_Crc\_00045]** ⌈If the CRC calculation within the function Crc\_CalculateCRC8H2F is performed by hardware, then the CRC module's implementer shall ensure reentrancy of this function by implementing a (software

Note: If large data blocks have to be calculated (>32 bytes, depending on performance of processor platform), the table based calculation method should be configured for the function Crc\_CalculateCRC8H2F in order to decrease the calculation

The function Crc\_CalculateCRC8H2F requires specification of configuration pa-

Crc\_DataPtr, with the starting value of Crc\_StartValue8H2F. ⌋ ()

*Parameters* 

*Parameters* 

⌋()

time.

*(inout)* None

*(out)* None

*Available via* Crc.h

based) locking mechanism. ⌋ ( )

rameters defined [ECUC\\_Crc\\_00006.](#page-54-2)

**8.3.2.1 16-bit CCITT-FALSE CRC16**

Crc\_CalculateCRC16

uint16 Crc\_CalculateCRC16 ( const uint8\* Crc\_DataPtr,

uint16 Crc\_StartValue16, boolean Crc\_IsFirstCall

uint32 Crc\_Length,

<span id="page-35-0"></span>**8.3.2 16-bit CRC Calculation**

)

*Sync/Async* Synchronous

**[SWS\_Crc\_00019]**⌈

*Service Na-*

*me*

*Syntax*

*Service ID* 

*[hex]* 0x02

*Return value* uint8 8 bit result of CRC calculation.

36 of 60 Document ID 16: AUTOSAR\_SWS\_CRCLibrary - AUTOSAR confidential -

37 of 60 Document ID 16: AUTOSAR\_SWS\_CRCLibrary - AUTOSAR confidential -

*Reentrancy* Reentrant

Crc\_Data

Crc\_Start

Crc\_Is FirstCall

Crc\_

Ptr Pointer to start address of data block to be calculated.

TRUE: First call in a sequence or individual CRC calculation; start from initial value, ignore Crc\_StartValue16. FALSE: Subsequent call in a call sequence; Crc\_StartValue16 is interpreted to be the return value of the

Length Length of data block to be calculated in bytes.

Value16 Start value when the algorithm starts.

previous function call.

*Description* This service makes a CRC16 calculation on Crc\_Length data bytes.

**[SWS\_Crc\_00015]** ⌈The function Crc\_CalculateCRC16 shall perform a CRC16 calculation on Crc\_Length data bytes, pointed to by Crc\_DataPtr, with the start-

**[SWS\_Crc\_00009]** ⌈If the CRC calculation within the function Crc\_CalculateCRC16 is performed by hardware, then the CRC module's implementer shall ensure reentrancy of this function by implementing a (software based)

Note: If large data blocks have to be calculated (>32 bytes, depending on performance of processor platform), the table based calculation method should be configured for the function Crc\_CalculateCRC16 in order to decrease the calculation

The function Crc\_CalculateCRC16 requires specification of configuration parame-

*Return value* uint16 16 bit result of CRC calculation.

ing value of Crc\_StartValue16. ⌋ ( )

*Parameters* 

*Parameters* 

*Parameters* 

⌋()

time.

*(inout)* None

*(out)* None

*Available via* Crc.h

locking mechanism. ⌋ ( )

ters defined in [ECUC\\_Crc\\_00006.](#page-54-2)

*(in)*

38 of 60 Document ID 16: AUTOSAR\_SWS\_CRCLibrary - AUTOSAR confidential -

[SWS\_Crc\_00070] ⌈ If the CRC calculation within the function Crc\_CalculateCRC16ARC is performed by hardware, then the CRC module's im-

*Description* This service makes a CRC16 calculation on Crc\_Length data bytes, using the poly-

[SWS\_Crc\_00069] ⌈ The function Crc\_CalculateCRC16ARC shall perform a CRC16 calculation using polynomial 0x8005 on Crc\_Length data bytes, pointed to by Crc\_DataPtr, with the starting value of Crc\_StartValue16. ⌋

**8.3.2.2 16-bit 0x8005 polynomial CRC calculation**

Crc\_CalculateCRC16ARC

uint32 Crc\_Length,

uint16 Crc\_CalculateCRC16ARC ( const uint8\* Crc\_DataPtr,

uint16 Crc\_StartValue16, boolean Crc\_IsFirstCall

Ptr Pointer to start address of data block to be calculated.

TRUE: First call in a sequence or individual CRC calculation; start from initial value, ignore Crc\_StartValue16. FALSE: Subsequent call in a call sequence; Crc\_StartValue16 is interpreted to be the return value of the

Length Length of data block to be calculated in bytes.

Value16 Start value when the algorithm starts.

previous function call.

*Return value* uint16 16 bit result of CRC calculation.

nomial 0x8005.

**[SWS\_Crc\_00071]**⌈

)

*Sync/Async* Synchronous

Crc\_Data

Crc\_Start

Crc\_Is FirstCall

Crc\_

*Reentrancy* Reentrant

*Service Na-*

*me*

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

⌋()

*(inout)* None

*(out)* None

*Available via* Crc.h

(SRS\_LIBS\_08525)

*(in)*

*[hex]* 0x08

39 of 60 Document ID 16: AUTOSAR\_SWS\_CRCLibrary - AUTOSAR confidential -

plementer shall ensure reentrancy of this function by implementing a (software

Note: If large data blocks have to be calculated (>32 bytes, depending on performance of processor platform), the table based calculation method should be configured for the function Crc\_CalculateCRC16ARC in order to decrease the calcula-

The function Crc\_CalculateCRC16ARC requires specification of configuration pa-

based) locking mechanism. ⌋ (SRS\_LIBS\_08518, SRS\_LIBS\_08526)

rameters defined in [ECUC\\_Crc\\_00035.](#page-54-3)

tion time.

40 of 60 Document ID 16: AUTOSAR\_SWS\_CRCLibrary - AUTOSAR confidential -

**[SWS\_Crc\_00010]** ⌈If the CRC calculation within the function Crc\_CalculateCRC32 is performed by hardware, then the CRC module's imple-

**[SWS\_Crc\_00016]** ⌈The function Crc\_CalculateCRC32 shall perform a CRC32 calculation on Crc\_Length data bytes, pointed to by Crc\_DataPtr, with the start-

Ptr Pointer to start address of data block to be calculated.

TRUE: First call in a sequence or individual CRC calculation; start from initial value, ignore Crc\_StartValue32. FALSE: Subsequent call in a call sequence; Crc\_StartValue32 is interpreted to be the return value of the

Length Length of data block to be calculated in bytes.

Value32 Start value when the algorithm starts.

previous function call.

*Description* This service makes a CRC32 calculation on Crc\_Length data bytes.

*Return value* uint32 32 bit result of CRC calculation.

ing value of Crc\_StartValue32. ⌋ ( )

<span id="page-39-0"></span>**8.3.3 32-bit CRC Calculation**

)

*Sync/Async* Synchronous

Crc\_Data

Crc\_Start

Crc\_Is FirstCall

Crc\_

*Reentrancy* Reentrant

**[SWS\_Crc\_00020]**⌈

*Service Na-*

*me*

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

⌋()

*(inout)* None

*(out)* None

*Available via* Crc.h

*(in)*

*[hex]* 0x03

**8.3.3.1 32-bit Ethernet CRC Calculation**

Crc\_CalculateCRC32

uint32 Crc\_CalculateCRC32 ( const uint8\* Crc\_DataPtr,

uint32 Crc\_StartValue32, boolean Crc\_IsFirstCall

uint32 Crc\_Length,

41 of 60 Document ID 16: AUTOSAR\_SWS\_CRCLibrary - AUTOSAR confidential -

menter shall ensure reentrancy of this function by implementing a (software based)

Note: If large data blocks have to be calculated (>32 bytes, depending on performance of processor platform), the table based calculation method should be configured for the function Crc\_CalculateCRC32 in order to decrease the calculation

The function Crc\_CalculateCRC32 requires specification of configuration parame-

locking mechanism. ⌋ ( )

ters defined in [ECUC\\_Crc\\_00006.](#page-54-2)

time.

42 of 60 Document ID 16: AUTOSAR\_SWS\_CRCLibrary - AUTOSAR confidential -

**[SWS\_Crc\_00060]** ⌈ If the CRC calculation within the function Crc\_CalculateCRC32P4 is performed by hardware, then the CRC module's implementer shall ensure reentrancy of this function by implementing a (software

**[SWS\_Crc\_00059]**⌈ The function Crc\_CalculateCRC32P4 shall perform a CRC32 calculation using polynomial 0xF4ACFB13 on Crc\_Length data bytes, pointed to by Crc\_DataPtr, with the starting value of Crc\_StartValue32.⌋ ()

**8.3.3.2 32-bit 0xF4ACFB13 polynomial CRC calculation**

uint32 Crc\_CalculateCRC32P4 ( const uint8\* Crc\_DataPtr,

uint32 Crc\_StartValue32, boolean Crc\_IsFirstCall

Ptr Pointer to start address of data block to be calculated.

TRUE: First call in a sequence or individual CRC calculation; start from initial value, ignore Crc\_StartValue32. FALSE: Subsequent call in a call sequence; Crc\_StartValue32 is interpreted to be the return value of the

This service makes a CRC32 calculation on Crc\_Length data bytes, using the poly-

Length Length of data block to be calculated in bytes.

Value32 Start value when the algorithm starts.

previous function call.

This CRC routine is used by E2E Profile 4.

*Return value* uint32 32 bit result of CRC calculation.

nomial 0xF4ACFB13.

Crc\_CalculateCRC32P4

uint32 Crc\_Length,

**[SWS\_Crc\_00058]**⌈

)

*Sync/Async* Synchronous

Crc\_Data

Crc\_Start

Crc\_Is FirstCall

Crc\_

*Reentrancy* Reentrant

*Service Na-*

*me*

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

⌋()

*(inout)* None

*(out)* None

*Available via* Crc.h

based) locking mechanism.⌋ ()

*(in)*

*[hex]* 0x06

43 of 60 Document ID 16: AUTOSAR\_SWS\_CRCLibrary - AUTOSAR confidential -

Note: If large data blocks have to be calculated (>32 bytes, depending on performance of processor platform), the (1) hardware supported CRC calculation or (2) table based calculation method, should be configured for the function

The function Crc\_CalculateCRC32P4 requires specification of configuration pa-

Crc\_CalculateCRC32P4 in order to decrease the calculation time.

rameters defined in [ECUC\\_Crc\\_00006.](#page-54-2)

44 of 60 Document ID 16: AUTOSAR\_SWS\_CRCLibrary - AUTOSAR confidential -

**[SWS\_Crc\_00064]**⌈ The function Crc\_CalculateCRC64 shall perform a CRC64 calculation using polynomial 0x42F0E1EBA9EA3693 on Crc\_Length data bytes, pointed to by Crc\_DataPtr, with the starting value of Crc\_StartValue64.⌋ (

Ptr Pointer to start address of data block to be calculated.

TRUE: First call in a sequence or individual CRC calculation; start from initial value, ignore Crc\_StartValue64. FALSE: Subsequent call in a call sequence; Crc\_StartValue64 is interpreted to be the return value of the

This service makes a CRC64 calculation on Crc\_Length data bytes, using the poly-

Length Length of data block to be calculated in bytes.

Value64 Start value when the algorithm starts.

previous function call.

*Return value* uint64 64 bit result of CRC calculation.

nomial 0x42F0E1EBA9EA3693.

This CRC routine is used by E2E Profile 7.

<span id="page-43-0"></span>**8.3.4 64-bit CRC Calculation**

)

*Sync/Async* Synchronous

Crc\_Data

Crc\_Start

Crc\_Is FirstCall

Crc\_

*Reentrancy* Reentrant

Crc\_CalculateCRC64

uint64 Crc\_CalculateCRC64 ( const uint8\* Crc\_DataPtr,

uint64 Crc\_StartValue64, boolean Crc\_IsFirstCall

uint32 Crc\_Length,

**[SWS\_Crc\_00061]**⌈

*Service Na-*

*me*

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

⌋()

*(inout)* None

*(out)* None

*Available via* Crc.h

SRS\_LIBS\_08525)

*(in)*

*[hex]* 0x07

**8.3.4.1 64-bit 0x42F0E1EBA9EA3693 polynomial CRC calculation**

45 of 60 Document ID 16: AUTOSAR\_SWS\_CRCLibrary - AUTOSAR confidential -

**[SWS\_Crc\_00065]** ⌈ If the CRC calculation within the function Crc\_CalculateCRC64 is performed by hardware, then the CRC module's implementer shall ensure reentrancy of this function by implementing a (software based)

Note: If large data blocks have to be calculated (>64 bytes, depending on performance of processor platform), the (1) hardware supported CRC calculation or (2) table based calculation method, should be configured for the function

The function Crc\_CalculateCRC64 requires specification of configuration parame-

locking mechanism.⌋ (SRS\_LIBS\_08518, SRS\_LIBS\_08526)

ters defined in [ECUC\\_Crc\\_00006.](#page-54-2)

Crc\_CalculateCRC64 in order to decrease the calculation time.

46 of 60 Document ID 16: AUTOSAR\_SWS\_CRCLibrary - AUTOSAR confidential -

<span id="page-45-0"></span>**8.3.5 Crc\_GetVersionInfo**

*Service Name* Crc\_GetVersionInfo

)

void Crc\_GetVersionInfo (

*Description* This service returns the version information of this module.

information of the CRC module. The version information includes:

Std\_VersionInfoType\* Versioninfo

*Parameters (out)* Versioninfo Pointer to where to store the version information of this module.

**[SWS\_Crc\_00011]** ⌈The function Crc\_GetVersionInfo shall return the version

- Vendor specific version numbers (SRS\_BSW\_00407). ⌋ (SRS\_BSW\_00407,

**[SWS\_Crc\_00017]** ⌈If source code for caller and callee of the function Crc\_GetVersionInfo is available, the CRC module should realize this function as a

macro, defined in the modules header file. ⌋ (SRS\_BSW\_00407, SRS\_BSW\_00411)

**[SWS\_Crc\_00021]**⌈

*Service ID [hex]* 0x04

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (in)* None

*Parameters (inout)* None

*Return value* None

*Available via* Crc.h

- Module Id - Vendor Id

SRS\_BSW\_00411)

*Syntax*

⌋()

47 of 60 Document ID 16: AUTOSAR\_SWS\_CRCLibrary - AUTOSAR confidential -

This chapter lists all functions called directly by the Basic Software Module Sched-

<span id="page-46-0"></span>**8.4 Call-back notifications**

<span id="page-46-1"></span>**8.5 Scheduled functions**

<span id="page-46-2"></span>**8.6 Expected Interfaces**

<span id="page-46-3"></span>**8.6.1 Mandatory Interfaces**

<span id="page-46-4"></span>**8.6.2 Optional Interfaces**

<span id="page-46-5"></span>**8.6.3 Configurable interfaces**

The Crc module does not have scheduled functions.

In this chapter, all interfaces required from other modules are listed.

None.

uler.

None

None.

None.

:Crc

:Crc

48 of 60 Document ID 16: AUTOSAR\_SWS\_CRCLibrary - AUTOSAR confidential -

The following diagram shows the synchronous function call Crc\_CalculateCRC8.

The following diagram shows the synchronous function call

:User «module»

Crc\_CalculateCRC8H2F() is performed synchronously. The result is

Crc\_CalculateCRC8H2F()

Crc\_CalculateCRC8H2F(uint8, const uint8\*, uint32, uint8, boolean)

:User «module»

Crc\_CalculateCRC8(uint8, const uint8\*, uint32, uint8, boolean)

Crc\_CalculateCRC8()

Crc\_CalculateCRC8() is performed synchronously. The result is

<span id="page-47-0"></span>**9 Sequence diagrams**

Description:

<span id="page-47-2"></span>**9.2 Crc\_CalculateCRC8H2F()**

Description:

returned within the function call.

Crc\_CalculateCRC8H2F.

returned within the function call.

<span id="page-47-1"></span>**9.1 Crc\_CalculateCRC8()**

«module» :Crc

«module» :Crc

49 of 60 Document ID 16: AUTOSAR\_SWS\_CRCLibrary - AUTOSAR confidential -

The following diagram shows the synchronous function call Crc\_CalculateCRC16.

Crc\_CalculateCRC16/32() is performed synchronously. The result is

Crc\_CalculateCRC16ARC() is performed synchronously. The result is

Crc\_CalculateCRC16ARC()

Crc\_CalculateCRC16ARC(uint16, const uint8\*, uint32, uint16, boolean)

Crc\_CalculateCRC16()

Crc\_CalculateCRC16(uint16, const uint8\*, uint32, uint16, boolean)

<span id="page-48-0"></span>**9.3 Crc\_CalculateCRC16()**

Description:

<span id="page-48-1"></span>**9.4 Crc\_CalculateCRC16ARC()**

Description:

returned with the function call.

Crc\_CalculateCRC16ARC.

:User

returned with the function call.

The following diagram shows the synchronous function call

:User

«module» :Crc

50 of 60 Document ID 16: AUTOSAR\_SWS\_CRCLibrary - AUTOSAR confidential -

Crc\_CalculateCRC32P4() is performed synchronously. The result is

Crc\_CalculateCRC32P4()

Crc\_CalculateCRC32P4(uint32, const uint8\*, uint32, uint32, boolean)

The following diagram shows the synchronous function call Crc\_CalculateCRC32.

Crc\_CalculateCRC16/32() is performed synchronously. The result is

Crc\_CalculateCRC32(uint32, const uint8\*, uint32, uint32, boolean)

Crc\_CalculateCRC32()

The following diagram shows the synchronous function call

:User «module»

<span id="page-49-0"></span>**9.5 Crc\_CalculateCRC32()**

Description:

<span id="page-49-1"></span>**9.6 Crc\_CalculateCRC32P4()**

Crc\_CalculateCRC32P4.

returned with the function call.

Description:

returned with the function call.

:User

AUTOSAR CP R19-11

:Crc

51 of 60 Document ID 16: AUTOSAR\_SWS\_CRCLibrary - AUTOSAR confidential -

The following diagram shows the synchronous function call Crc\_CalculateCRC64.

:User «module»

Crc\_CalculateCRC64() is performed synchronously. The result is

Crc\_CalculateCRC64()

Crc\_CalculateCRC64(uint64, const uint8\*, uint32, uint64, boolean)

<span id="page-50-0"></span>**9.7 Crc\_CalculateCRC64()**

Description:

returned with the function call.

AUTOSAR CP R19-11

:Crc

52 of 60 Document ID 16: AUTOSAR\_SWS\_CRCLibrary - AUTOSAR confidential -

<span id="page-51-0"></span>**10 Configuration specification**

- AUTOSAR Layered Architecture [\[2\]](#page-7-3)

- AUTOSAR ECU Configuration Specification [\[5\]:](#page-7-4)

AUTOSAR configuration metamodel in detail.

<span id="page-51-2"></span>**10.1.1 Configuration and configuration parameters**

In addition to this section, it is highly recommended to read the documents:

This document describes the AUTOSAR configuration methodology and the

The following is only a short survey of the topic and it will not replace the ECU Con-

Configuration parameters define the variability of the generic part(s) of an implementation of a module. This means that only generic or configurable module implementation can be adapted to the environment (software/hardware) in use during system

The configuration of parameters can be achieved at different times during the software process: before compile time, before link time or after build time. In the following, the term "configuration class" (of a parameter) shall be used in order to refer to a

- (sub-) containers can reference (sub-) containers. It is possible to assign a multiplicity to these references. The multiplicity then defines the possible num-

Containers structure the set of configuration parameters. This means:

- *all* configuration parameters are kept in containers.

ber of instances of the contained parameters.

<span id="page-51-1"></span>**10.1How to read this chapter**

figuration Specification document.

and/or ECU configuration.

<span id="page-51-3"></span>**10.1.2 Containers**

specific configuration point in time.

53 of 60 Document ID 16: AUTOSAR\_SWS\_CRCLibrary - AUTOSAR confidential -

<span id="page-52-0"></span>**10.2Containers and configuration parameters**

ings of the parameters are described in Chapters [7](#page-17-0) and Chapter [8.](#page-30-0)

The following chapters summarize all configuration parameters. The detailed mean-

Crc16Mode: EcucEnumerationParamDef

Crc8Mode: EcucEnumerationParamDef

> lowerMultiplicity = 0 upperMultiplicity = 1

Crc8H2FMode: EcucEnumerationParamDef

> lowerMultiplicity = 0 upperMultiplicity = 1

> lowerMultiplicity = 0 upperMultiplicity = 1

Crc16ARCMode: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

Crc32Mode: EcucEnumerationParamDef

> lowerMultiplicity = 0 upperMultiplicity = 1

Crc32P4Mode: EcucEnumerationParamDef

> lowerMultiplicity = 0 upperMultiplicity = 1

Crc64Mode: EcucEnumerationParamDef

> lowerMultiplicity = 0 upperMultiplicity = 1

54 of 60 Document ID 16: AUTOSAR\_SWS\_CRCLibrary - AUTOSAR confidential -

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

Crc: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

CrcGeneral: EcucParamConfContainerDef

+container

AUTOSAR CP R19-11

CRC\_8\_TABLE: EcucEnumerationLiteralDef

CRC\_8\_HARDWARE: EcucEnumerationLiteralDef

CRC\_8\_RUNTIME: EcucEnumerationLiteralDef

CRC\_8H2F\_TABLE: EcucEnumerationLiteralDef

CRC\_8H2F\_HARDWARE: EcucEnumerationLiteralDef

CRC\_8H2F\_RUNTIME: EcucEnumerationLiteralDef

CRC\_16\_TABLE: EcucEnumerationLiteralDef CRC\_16\_RUNTIME: EcucEnumerationLiteralDef CRC\_16\_HARDWARE: EcucEnumerationLiteralDef

CRC\_16\_ARC\_HARDWARE: EcucEnumerationLiteralDef

CRC\_32\_TABLE: EcucEnumerationLiteralDef

CRC\_32\_RUNTIME: EcucEnumerationLiteralDef

CRC\_32\_HARDWARE: EcucEnumerationLiteralDef

CRC\_32P4\_HARDWARE: EcucEnumerationLiteralDef

CRC\_32P4\_RUNTIME: EcucEnumerationLiteralDef

CRC\_32P4\_TABLE: EcucEnumerationLiteralDef

CRC\_64\_TABLE: EcucEnumerationLiteralDef

CRC\_64\_RUNTIME: EcucEnumerationLiteralDef

CRC\_64\_HARDWARE: EcucEnumerationLiteralDef

CRC\_16\_ARC\_TABLE: EcucEnumerationLiteralDef CRC\_16\_ARC\_RUNTIME: EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

55 of 60 Document ID 16: AUTOSAR\_SWS\_CRCLibrary - AUTOSAR confidential -

<span id="page-54-0"></span>**10.2.1 Crc**

*SWS Item* **ECUC\_Crc\_00033 :** 

<span id="page-54-2"></span>*SWS Item* **ECUC\_Crc\_00006 :** 

<span id="page-54-3"></span>methods

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_Crc\_00025 :** 

*Type* EcucEnumerationParamDef

*Name* Crc16Mode *Parent Container* CrcGeneral

*Multiplicity* 0..1

*Post-Build Variant Multiplicity* false

*Post-Build Variant Value* false

*Container Name* CrcGeneral

*SWS Item* **ECUC\_Crc\_00035 :**  *Name* Crc16ARCMode *Parent Container* CrcGeneral

*Parent Container* Crc

*Configuration Parameters* 

*Multiplicity* 0..1

*Post-Build Variant Multiplicity* false

*Post-Build Variant Value* false

*Multiplicity Configuration Class* 

*Value Configuration Class* 

*Scope / Depend-*

*ency* 

*Supported Config Variants* VARIANT-PRE-COMPILE

*Module Description* Configuration of the Crc (Crc routines) module.

CrcGeneral 1 General configuration of CRC module

*Description* Switch to select one of the available CRC-16/ARC (polynomial 8005) calculation

*Range* CRC\_16\_ARC\_HARDWARE hardware based CRC16 calculation

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Switch to select one of the available CRC 16-bit (CCITT) calculation methods

*Range* CRC\_16\_HARDWARE hardware based CRC16 calculation

CRC\_16\_RUNTIME runtime based CRC16 calculation CRC\_16\_TABLE table based CRC16 calculation (de-

fault selection)

CRC\_16\_ARC\_RUNTIME runtime based CRC16 calculation CRC\_16\_ARC\_TABLE table based CRC16 calculation

(default selection)

*Container Name Multiplicity Scope / Dependency* 

*Description* General configuration of CRC module

*Module Name Crc*

*Post-Build Variant Support* false

*Included Containers* 

<span id="page-54-1"></span>**10.2.2 CrcGeneral**

56 of 60 Document ID 16: AUTOSAR\_SWS\_CRCLibrary - AUTOSAR confidential -

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Description* Switch to select one of the available CRC 32-bit (IEEE-802.3 CRC32 Ethernet

*Range* CRC\_32\_HARDWARE hardware based CRC32 calculation

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Description* Switch to select one of the available CRC 32-bit E2E Profile 4 calculation methods.

*Range* CRC\_32P4\_HARDWARE hardware based CRC32P4 calcula-

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

CRC\_32\_RUNTIME runtime based CRC32 calculation CRC\_32\_TABLE table based CRC32 calculation (de-

fault selection)

tion

(default selection)

CRC\_32P4\_RUNTIME runtime based CRC32P4 calculation CRC\_32P4\_TABLE table based CRC32P4 calculation

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Multiplicity Configuration Class* 

*Value Configuration Class* 

*Scope / Dependen-*

scope: local

Standard) calculation methods

*SWS Item* **ECUC\_Crc\_00026 :** 

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_Crc\_00032 :**  *Name* Crc32P4Mode *Parent Container* CrcGeneral

*Type* EcucEnumerationParamDef

scope: local

*Name* Crc32Mode *Parent Container* CrcGeneral

*Multiplicity* 0..1

*Post-Build Variant Multiplicity* false

*Post-Build Variant Value* false

*Multiplicity Configuration Class* 

*Value Configuration Class* 

*Scope / Dependen-*

*Multiplicity* 0..1

*Post-Build Variant Multiplicity* false

*Post-Build Variant Value* false

*Multiplicity Configuration Class* 

*Value Configuration Class* 

*Scope / Dependen-*

*cy* 

*cy* 

*cy* 

57 of 60 Document ID 16: AUTOSAR\_SWS\_CRCLibrary - AUTOSAR confidential -

*Range* CRC\_8\_HARDWARE hardware based CRC8 calculation

*Description* Switch to select one of the available CRC 8-bit (SAE J1850) calculation methods

*SWS Item* **ECUC\_Crc\_00034 :** 

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_Crc\_00031 :**  *Name* Crc8H2FMode *Parent Container* CrcGeneral

ods

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_Crc\_00030 :** 

*Type* EcucEnumerationParamDef

*Name* Crc8Mode *Parent Container* CrcGeneral

*Multiplicity* 0..1

*Description* Switch to select one of the available CRC 64-bit calculation methods.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Range* CRC\_64\_HARDWARE hardware based CRC64 calculation

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Description* Switch to select one of the available CRC 8-bit (2Fh polynomial) calculation meth-

*Range* CRC\_8H2F\_HARDWARE hardware based CRC8H2F calcula-

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

CRC\_64\_RUNTIME runtime based CRC64 calculation CRC\_64\_TABLE table based CRC64 calculation (de-

fault selection)

tion

(default selection)

CRC\_8H2F\_RUNTIME runtime based CRC8H2F calculation CRC\_8H2F\_TABLE table based CRC8H2F calculation

*Name* Crc64Mode *Parent Container* CrcGeneral

*Multiplicity* 0..1

*Post-Build Variant Multiplicity* false

*Post-Build Variant Value* false

*Multiplicity Configuration Class* 

*Value Configuration Class* 

*Scope / Dependen-*

*Multiplicity* 0..1

*Post-Build Variant Multiplicity* false

*Post-Build Variant Value* false

*Multiplicity Configuration Class* 

*Value Configuration Class* 

*Scope / Depend-*

*ency* 

*cy* 

CRC\_8\_RUNTIME runtime based CRC8 calculation CRC\_8\_TABLE table based CRC8 calculation (default

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Post-Build Variant Multiplicity* false

*Post-Build Variant Value* false

*Multiplicity Configuration Class* 

*Value Configuration Class* 

*Scope / Dependen-*

*No Included Containers* 

scope: local

*cy* 

selection)

58 of 60 Document ID 16: AUTOSAR\_SWS\_CRCLibrary - AUTOSAR confidential -

tion of this module according to the AU-

release on which the appropriate imple-

release on which the appropriate imple-

TOSAR release on which the appropriate implementation is based on.

specific implementation of the module. The numbering is vendor specific.

specific implementation of the module. The numbering is vendor specific.

dor specific implementation of the module. The numbering is vendor specific.

TOSAR vendor list

mentation is based on.

mentation is based on.

List

59 of 60 Document ID 16: AUTOSAR\_SWS\_CRCLibrary - AUTOSAR confidential -

**[SWS\_Crc\_00050]** ⌈The standardized common published parameters as required by SRS\_BSW\_00402 in the SRS General on Basic Software Modules [\[3\]](#page-7-5) shall be published within the header file of this module and need to be provided in the BSW ModuleDescription. The according module abbreviation can be found in the List of Basic

Additional module-specific published parameters are listed below if applicable.

*Information element name Type / Range Information element description* CRC\_VENDOR\_ID #define/ uint16 Vendor ID of the dedicated implementa-

CRC\_MODULE\_ID #define/ uint16 Module ID of this module from Module

CRC\_AR\_RELEASE\_MAJOR\_VERSION #define/ uint8 Major version number of AUTOSAR

CRC\_AR\_RELEASE\_MINOR\_VERSION #define/ uint8 Minor version number of AUTOSAR

CRC\_AR\_RELEASE\_REVISION\_VERSION #define/ uint8 Patch level version number of AU-

CRC\_SW\_MAJOR\_VERSION #define/ uint8 Major version number of the vendor

CRC\_SW\_MINOR\_VERSION #define/ uint8 Minor version number of the vendor

CRC\_SW\_PATCH\_VERSION #define/ uint8 Patch level version number of the ven-

<span id="page-58-0"></span>**10.3Published Information**

*SWS Item* **[SWS\_Crc\_00048]**

Software Modules [\[1\].](#page-7-6)⌋ ( )

*Information elements*

60 of 60 Document ID 16: AUTOSAR\_SWS\_CRCLibrary - AUTOSAR confidential -

<span id="page-59-0"></span>**11 Not applicable requirements**

SRS\_BSW\_00341, SRS\_BSW\_00334)

**[SWS\_Crc\_00051]** ⌈ These requirements are not applicable to this specification.⌋ (SRS\_BSW\_00344, SRS\_BSW\_00404, SRS\_BSW\_00405, SRS\_BSW\_00170, SRS\_BSW\_00412, SRS\_BSW\_00383, SRS\_BSW\_00384, SRS\_BSW\_00388, SRS\_BSW\_00389, SRS\_BSW\_00395, SRS\_BSW\_00398, SRS\_BSW\_00399, SRS\_BSW\_00400, SRS\_BSW\_00401, SRS\_BSW\_00375, SRS\_BSW\_00101, SRS\_BSW\_00416, SRS\_BSW\_00406, SRS\_BSW\_00168, SRS\_BSW\_00423, SRS\_BSW\_00424, SRS\_BSW\_00425, SRS\_BSW\_00427, SRS\_BSW\_00428, SRS\_BSW\_00429, SRS\_BSW\_00432, SRS\_BSW\_00433, SRS\_BSW\_00336, SRS\_BSW\_00337, SRS\_BSW\_00369, SRS\_BSW\_00339, SRS\_BSW\_00422, SRS\_BSW\_00417, SRS\_BSW\_00323, SRS\_BSW\_00409, SRS\_BSW\_00385, SRS\_BSW\_00386, SRS\_BSW\_00161, SRS\_BSW\_00162, SRS\_BSW\_00005, SRS\_BSW\_00415, SRS\_BSW\_00164, SRS\_BSW\_00325, SRS\_BSW\_00342, SRS\_BSW\_00343, SRS\_BSW\_00160, SRS\_BSW\_00007, SRS\_BSW\_00347, SRS\_BSW\_00305, SRS\_BSW\_00307, SRS\_BSW\_00373, SRS\_BSW\_00327, SRS\_BSW\_00335, SRS\_BSW\_00350, SRS\_BSW\_00410, SRS\_BSW\_00314, SRS\_BSW\_00348, SRS\_BSW\_00353, SRS\_BSW\_00361, SRS\_BSW\_00302, SRS\_BSW\_00328, SRS\_BSW\_00312, SRS\_BSW\_00006, SRS\_BSW\_00304, SRS\_BSW\_00378, SRS\_BSW\_00306, SRS\_BSW\_00308, SRS\_BSW\_00309, SRS\_BSW\_00371, SRS\_BSW\_00358, SRS\_BSW\_00414, SRS\_BSW\_00359, SRS\_BSW\_00360, SRS\_BSW\_00330, SRS\_BSW\_00331, SRS\_BSW\_00009, SRS\_BSW\_00172, SRS\_BSW\_00010, SRS\_BSW\_00333, SRS\_BSW\_00321,