Communication Stack Types

Editorial changes

MetaData

Editorial Changes

PduInfoType

network data type

Editorial changes

documentation

 Removed Type BusTrcvErrorType because it is not used at all

addressing in Upper Layers using

Update of SWS document as per

MetaData information is added in

Removed the published information

Removed chapter(s) on change

Added support for Pretended

Updated PduInfoType for

BSW General document

**Document Title** Specification of

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 050

**Document Status** Final

**Part of Standard Release** 4.3.1

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2014-03-31 4.1.3 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

1 of 27 Document ID 050: AUTOSAR\_SWS\_CommunicationStackTypes - AUTOSAR confidential -

Added support for Partial network

(SWS\_BSW\_General) added for SWS\_CommunicationStackTypes

Enumeration value TP\_NORETRY

NotifResultType has been added to

Tp\_ChangeParameterRequest

store the Tp buffer status

RetryInfoType has been added to

Common Published information has

Revised Notification type and

 ComStack Artifacts have been generated from BSW Model Update of SWS document for new

traceability mechanism

in RetryInfoType

ComStack\_Cfg.h

support

information

been updated

Legal disclaimer revised

Legal disclaimer revised

 Typo errors are corrected throughout the document General return codes for

TpDataStateType and

Add TPParameterType and

 ComStack\_Types.h divided into ComStack\_Types.h and

 PduIdType and PduLengthType defined in ComStack\_Cfg.h file

data type

RetryInfo type Additional input

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

Administration

Administration

Administration

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2 of 27 Document ID 050: AUTOSAR\_SWS\_CommunicationStackTypes - AUTOSAR confidential -

Chapter numbers in chapter 8.1

 New data type NetworkHandleType created according item Comtype026

Syntax correction in PduInfoType

Document meta information

 "Advice for users" revised "Revision Information" added

Small layout adaptations made

 Changed "sender" to "receiver" at NTFRSLT\_E\_WFT\_OVRN

NTFRSLT\_E\_TIMEOUT\_Bs

NTFRSLT\_E\_TIMEOUT\_BS NTFRSLT\_E\_TIMEOUT\_Cr

NTFRSLT\_E\_TIMEOUT\_CR Definitions according to compiler

 Initial release (The V1.0.0 was only as Pre-Release available within

corrected

established

extended

changed

changed to

Release 1.0)

abstraction added Legal disclaimer revised

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

Administration

Administration

2007-07-24 2.1.16 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

2006-11-28 2.1.2 AUTOSAR

2006-11-28 2.1.1 AUTOSAR

3 of 27 Document ID 050: AUTOSAR\_SWS\_CommunicationStackTypes - AUTOSAR confidential -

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

4 of 27 Document ID 050: AUTOSAR\_SWS\_CommunicationStackTypes - AUTOSAR confidential -

<span id="page-5-0"></span>**1 Introduction and functional overview**

changes when changing from supplier A to B.

compiler independent.

This document specifies the AUTOSAR communication stack type header file. It contains all types that are used across several modules of the communication stack of the basic software and all types of all basic software modules that are platform and

It is strongly recommended that those communication stack type files are unique within the AUTOSAR community to guarantee unique types and to avoid type

6 of 27 Document ID 050: AUTOSAR\_SWS\_CommunicationStackTypes - AUTOSAR confidential -

<span id="page-6-0"></span>**2 Acronyms and abbreviations**

**Acronym: Description:**

AUTOSAR glossary. These must appear in a local glossary.

API Application Programming Interface DCM Diagnostic Communication Manager

Acronyms and abbreviations that have a local scope are not contained in the

I-PDU Interaction Layer PDU. In AUTOSAR the Interaction Layer is equivalent to the Communication Services Layer.

L-PDU Data Link Layer PDU. In AUTOSAR the Data Link Layer is

N-PDU Network Layer PDU. In AUTOSAR the Network Layer is equivalent

Electronics). Initial project partners were BMW, Bosch,

OSEK/VDX In May 1993 OSEK has been founded as a joint project in the

Microcontroller Abstraction Layer.

to the Transport Protocol.

specifications were published.

SDU Service Data Unit - Payload of PDU

e.g. [lat.] exempli gratia = [eng.] for example

PDU Protocol Data Unit

TP Transport Protocol

i.e. [lat.] it est = [eng.] that is

**Abbreviation: Description:** Com Communication EcuC ECU Configuration

equivalent to the Communication Hardware Abstraction and

German automotive industry aiming at an industry standard for an open-ended architecture for distributed control units in vehicles. OSEK is an abbreviation for the German term "Offene Systeme und deren Schnittstellen für die Elektronik im Kraftfahrzeug" (English: Open Systems and the Corresponding Interfaces for Automotive

DaimlerChrysler, Opel, Siemens, VW and the IIIT of the University of Karlsruhe as co-ordinator. The French car manufacturers PSA and Renault joined OSEK in 1994 introducing their VDX-approach (Vehicle Distributed eXecutive) which is a similar project within the French automotive industry. At the first workshop on October 1995 the OSEK/VDX group presented the results of the harmonised specification between OSEK and VDX. After the 2nd international OSEK/VDX Workshop in October 1997 the 2nd versions of the

7 of 27 Document ID 050: AUTOSAR\_SWS\_CommunicationStackTypes - AUTOSAR confidential -

<span id="page-7-0"></span>**3 Related documentation**

AUTOSAR\_SRS\_BSWGeneral.pdf

[2] [SRSSPAL] General Requirements on

SPAL AUTOSAR\_SRS\_SPALGeneral.pdf

<span id="page-7-5"></span>[3] [StdTypes] Specification of Standard Types AUTOSAR\_SWS\_StandardTypes.pdf

<span id="page-7-3"></span>[4] [PltfTypes] Specification of Platform Types AUTOSAR\_SWS\_PlatformTypes.pdf

<span id="page-7-4"></span>[5] [CompTypes] Specification of Compiler Abstraction AUTOSAR\_SWS\_CompilerAbstraction.pdf

[7] [FlexRayTP] Specification of FlexRay Transport Layer AUTOSAR\_SWS\_FlexRayTransportLayer.pdf

[8] [CANTRCV] Specification of CAN Transceiver Driver AUTOSAR\_SWS\_CANTransceiverDriver.pdf

[9] [FRTRCV] Specification of FlexRay Transceiver Driver AUTOSAR\_SWS\_FlexRayTransceiverDriver.pdf

[11] [BSWModule]List of Basic Software Modules

AUTOSAR\_TR\_BSWModuleList

AUTOSAR\_SWS\_BSWGeneral.pdf

<span id="page-7-2"></span>**3.2 Related standards and norms**

Network layer services

[10] [BSMDT]Basic Software Module Description Template,

[CProgLang] ISO/IEC 9899:1990 Programming Language – C

AUTOSAR\_TPS\_BSWModuleDescriptionTemplate.pdf

[12] [BSWGeneral]General Specification of Basic Software Modules

[6] [CANTP] Specification of CAN Transport Layer AUTOSAR\_SWS\_CANTransportLayer.pdf

[1] [GeneralSRS] General Requirements on Basic Software Modules

<span id="page-7-1"></span>**3.1 Input documents** 

8 of 27 Document ID 050: AUTOSAR\_SWS\_CommunicationStackTypes - AUTOSAR confidential -

[ISONM] ISO/IEC 15765-2; 2003 Diagnostics on Controller Area Networks (CAN) –

AUTOSAR provides a General Specification on Basic Software modules ( chapter

[3.1\)](#page-7-1) (SWS BSW General), which is also valid for Communication Stack Types.

required specification for Communication Stack Types.

Thus, the specification SWS BSW General shall be considered as additional and

<span id="page-8-0"></span>**3.3 Related specification**

9 of 27 Document ID 050: AUTOSAR\_SWS\_CommunicationStackTypes - AUTOSAR confidential -

<span id="page-9-0"></span>**4 Constraints and assumptions**

**4.2 Applicability to car domains**

**4.3 Applicability to safety related environments**

types. It does not include or implement any functionality.

No restrictions, because the subject of this specification is a header file specifying

<span id="page-9-1"></span>**4.1 Limitations**

<span id="page-9-2"></span>No limitations.

<span id="page-9-3"></span>No limitations.

10 of 27 Document ID 050: AUTOSAR\_SWS\_CommunicationStackTypes - AUTOSAR confidential -

<span id="page-10-0"></span>**5 Software Architecture**

<span id="page-10-2"></span>both other files.

**5.2 File structure**

directly. ⌋ (SRS\_BSW\_00384)

Platform\_Types.h

Communication related basic software modules

include

<span id="page-10-1"></span>**5.1 Dependencies to other modules**

The communication stack type header file defines communication types based on the platform types [\[PltfTypes\]](#page-7-3) (Platform\_Types.h) and Compiler (Compiler.h) header file [\[CompTypes\]](#page-7-4). To prevent multiple includes of header files, the communication stack header file includes the standard types header file [\[StdTypes\]](#page-7-5) which already includes

**[SWS\_Comtype\_00001]** ⌈The include file structure shall be as follows:

11 of 27 Document ID 050: AUTOSAR\_SWS\_CommunicationStackTypes - AUTOSAR confidential -

**Figure 1: Include File Structure**

Compiler.h

ComStack\_Cfg.h

includes

Communication related basic software modules shall include ComStack\_Types.h Communication related basic software modules shall not include Std\_Types.h

ComStack\_Types.h shall include Std\_Types.h and ComStack\_Cfg.h

includes

Std\_Types.h

ComStack\_Types.h includes

includes

<span id="page-11-0"></span>**6 Requirements traceability**

**Requirement Description Satisfied by**

Abstraction Layer (MCAL) shall not be processor and

SRS\_BSW\_00006 The source code of software modules above the µC

SRS\_BSW\_00007 All Basic SW Modules written in C language shall conform to the MISRA C 2012 Standard.

SRS\_BSW\_00009 All Basic SW Modules shall be documented according to

SRS\_BSW\_00010 The memory consumption of all Basic SW Modules shall

SRS\_BSW\_00158 All modules of the AUTOSAR Basic Software shall strictly separate configuration from implementation

SRS\_BSW\_00160 Configuration files of AUTOSAR Basic SW module shall be readable for human beings

SRS\_BSW\_00168 SW components shall be tested by a function defined in a

SRS\_BSW\_00171 Optional functionality of a Basic-SW component that is

SRS\_BSW\_00300 All AUTOSAR Basic Software Modules shall be identified

SRS\_BSW\_00301 All AUTOSAR Basic Software Modules shall only import

SRS\_BSW\_00302 All AUTOSAR Basic Software Modules shall only export information needed by other modules

SRS\_BSW\_00306 AUTOSAR Basic Software Modules shall be compiler and

SRS\_BSW\_00304 All AUTOSAR Basic Software Modules shall use the

SRS\_BSW\_00308 AUTOSAR Basic Software Modules shall not define

SRS\_BSW\_00309 All AUTOSAR Basic Software Modules shall indicate all

SRS\_BSW\_00167 All AUTOSAR Basic Software Modules shall provide

common API in the Basis-SW

SRS\_BSW\_00170 The AUTOSAR SW Components shall provide

qualities, driver demands

by an unambiguous name

the necessary information

platform independent

SRS\_BSW\_00159 All modules of the AUTOSAR Basic Software shall support a tool based configuration

be documented for a defined configuration for all

configuration rules and constraints to enable plausibility

information about their dependency from faults, signal

not required in the ECU shall be configurable at pre-

following data types instead of native C data types

global data in their header files, but in the C file

compiler dependent.

a common standard.

supported platforms.

checks

compile-time

12 of 27 Document ID 050: AUTOSAR\_SWS\_CommunicationStackTypes - AUTOSAR confidential -

global data with read-only purposes by explicitly assigning

SRS\_BSW\_00307 Global variables naming convention SWS\_Comtype\_NA\_3

AUTOSAR CP Release 4.3.1

SWS\_Comtype\_NA\_3

SWS\_Comtype\_NA\_3

SWS\_Comtype\_NA\_3

SWS\_Comtype\_NA\_3

SWS\_Comtype\_NA\_0

SWS\_Comtype\_NA\_0

SWS\_Comtype\_NA\_0

SWS\_Comtype\_NA\_0

SWS\_Comtype\_NA\_1

SWS\_Comtype\_NA\_1

SWS\_Comtype\_NA\_0

SWS\_Comtype\_NA\_3

SWS\_Comtype\_NA\_3

SWS\_Comtype\_NA\_3

SWS\_Comtype\_NA\_3

SWS\_Comtype\_NA\_3

SWS\_Comtype\_NA\_3

the const keyword

duplication of code

and status information

contains the meta data

SRS\_BSW\_00341 Module documentation shall contains all needed

as object code, even mixed

SRS\_BSW\_00342 It shall be possible to create an AUTOSAR ECU out of

SRS\_BSW\_00343 The unit of time for specification and configuration of

SRS\_BSW\_00346 All AUTOSAR Basic Software Modules shall provide at least a basic set of module files

SRS\_BSW\_00348 All AUTOSAR standard types and constants shall be

SRS\_BSW\_00350 All AUTOSAR Basic Software Modules shall allow the

SRS\_BSW\_00353 All integer type definitions of target and compiler specific

SRS\_BSW\_00357 For success/failure of an API call a standard return type

SRS\_BSW\_00358 The return type of init() functions implemented by

development errors.

shall be defined

header

informations

unit

SRS\_BSW\_00321 The version numbers of AUTOSAR Basic Software

SRS\_BSW\_00323 All AUTOSAR Basic Software Modules shall check passed API parameters for validity

SRS\_BSW\_00328 All AUTOSAR Basic Software Modules shall avoid the

SRS\_BSW\_00330 It shall be allowed to use macros instead of functions

SRS\_BSW\_00331 All Basic Software Modules shall strictly separate error

SRS\_BSW\_00334 All Basic Software Modules shall provide an XML file that

SRS\_BSW\_00333 For each callback function it shall be specified if it is called from interrupt context or not

SRS\_BSW\_00310 API naming convention SWS\_Comtype\_NA\_3 SRS\_BSW\_00312 Shared code shall be reentrant SWS\_Comtype\_NA\_3

SRS\_BSW\_00327 Error values naming convention SWS\_Comtype\_NA\_5

SRS\_BSW\_00335 Status values naming convention SWS\_Comtype\_NA\_3 SRS\_BSW\_00336 Basic SW module shall be able to shutdown SWS\_Comtype\_NA\_4 SRS\_BSW\_00337 Classification of development errors SWS\_Comtype\_NA\_5 SRS\_BSW\_00339 Reporting of production relevant error status SWS\_Comtype\_NA\_5

modules provided as source code and modules provided

Basic SW modules shall be preferably in physical time

placed and organized in a standard type header file

scope shall be placed and organized in a single type

AUTOSAR Basic Software Modules shall be void

enabling/disabling of detection and reporting of

SRS\_BSW\_00344 BSW Modules shall support link-time configuration SWS\_Comtype\_NA\_0 SRS\_BSW\_00345 BSW Modules shall support pre-compile configuration SWS\_Comtype\_NA\_0

Modules shall be enumerated according specific rules

where source code is used and runtime is critical

13 of 27 Document ID 050: AUTOSAR\_SWS\_CommunicationStackTypes - AUTOSAR confidential -

AUTOSAR CP Release 4.3.1

SWS\_Comtype\_NA\_3

SWS\_Comtype\_NA\_3

SWS\_Comtype\_NA\_3

SWS\_Comtype\_NA\_3

SWS\_Comtype\_NA\_3

SWS\_Comtype\_NA\_3

SWS\_Comtype\_NA\_3

SWS\_Comtype\_NA\_3

SWS\_Comtype\_NA\_0

SWS\_Comtype\_NA\_0

SWS\_Comtype\_NA\_0

SWS\_Comtype\_NA\_3

SWS\_Comtype\_NA\_5

SWS\_Comtype\_NA\_3

SWS\_Comtype\_NA\_3

SRS\_BSW\_00359 All AUTOSAR Basic Software Modules callback functions

SRS\_BSW\_00360 AUTOSAR Basic Software Modules callback functions are allowed to have parameters

SRS\_BSW\_00369 All AUTOSAR Basic Software Modules shall not return

SRS\_BSW\_00371 The passing of function pointers as API parameter is

SRS\_BSW\_00374 All Basic Software Modules shall provide a readable module vendor identification

SRS\_BSW\_00377 A Basic Software Module can return a module specific

SRS\_BSW\_00379 All software modules shall provide a module identifier in

SRS\_BSW\_00380 Configuration parameters being stored in memory shall be placed into separate c-files

SRS\_BSW\_00381 The pre-compile time parameters shall be placed into a separate configuration header file

SRS\_BSW\_00383 The Basic Software Module specifications shall specify

SRS\_BSW\_00384 The Basic Software Module specifications shall specify at

SRS\_BSW\_00386 The BSW shall specify the configuration for detecting an

SRS\_BSW\_00394 The Basic Software Module specifications shall specify the scope of the configuration parameters

SRS\_BSW\_00395 The Basic Software Module specifications shall list all configuration parameter dependencies

SRS\_BSW\_00396 The Basic Software Module specifications shall specify

SRS\_BSW\_00397 The configuration parameters in pre-compile time are fixed before compilation starts

parameters that are defined for the same object

use at least in the description

SRS\_BSW\_00388 Containers shall be used to group configuration

convention

types

error

SRS\_BSW\_00373 The main processing function of each AUTOSAR Basic

shall avoid return types other than void if possible

specific development error codes via the API

forbidden for all AUTOSAR Basic Software Modules

Software Module shall be named according the defined

SRS\_BSW\_00378 AUTOSAR shall provide a boolean type SWS\_Comtype\_NA\_3

the header file and in the module XML description file.

which other configuration files from other modules they

least in the description which other modules they require

SRS\_BSW\_00385 List possible error notifications SWS\_Comtype\_NA\_5

SRS\_BSW\_00389 Containers shall have names SWS\_Comtype\_NA\_0 SRS\_BSW\_00390 Parameter content shall be unique within the module SWS\_Comtype\_NA\_0 SRS\_BSW\_00392 Parameters shall have a type SWS\_Comtype\_NA\_0 SRS\_BSW\_00393 Parameters shall have a range SWS\_Comtype\_NA\_0

14 of 27 Document ID 050: AUTOSAR\_SWS\_CommunicationStackTypes - AUTOSAR confidential -

SRS\_BSW\_00398 The link-time configuration is achieved on object code SWS\_Comtype\_NA\_0

the supported configuration classes for changing values

and multiplicities for each parameter/container

AUTOSAR CP Release 4.3.1

SWS\_Comtype\_NA\_3

SWS\_Comtype\_NA\_3

SWS\_Comtype\_NA\_5

SWS\_Comtype\_NA\_3

SWS\_Comtype\_NA\_3

SWS\_Comtype\_NA\_3

SWS\_Comtype\_NA\_3

SWS\_Comtype\_NA\_3

SWS\_Comtype\_NA\_0

SWS\_Comtype\_NA\_0

SWS\_Comtype\_NA\_0

SWS\_Comtype\_00001

SWS\_Comtype\_NA\_5

SWS\_Comtype\_NA\_0

SWS\_Comtype\_NA\_0

SWS\_Comtype\_NA\_0

SWS\_Comtype\_NA\_0

basis in the stage after compiling and before linking

parameters after code has been loaded and started

SRS\_BSW\_00404 BSW Modules shall support post-build configuration SWS\_Comtype\_NA\_0 SRS\_BSW\_00405 BSW Modules shall support multiple configuration sets SWS\_Comtype\_NA\_0

version information of a dedicated module implementation

parameters shall be named according to a specific

Dem module and shall be retrieved by the other BSW

naming rule for enabling/disabling the existence of the

SRS\_BSW\_00399 Parameter-sets shall be located in a separate segment and shall be loaded after the code

SRS\_BSW\_00400 Parameter shall be selected from multiple sets of

SRS\_BSW\_00401 Documentation of multiple instances of configuration parameters shall be available

SRS\_BSW\_00407 Each BSW module shall provide a function to read out the

SRS\_BSW\_00408 All AUTOSAR Basic Software Modules configuration

SRS\_BSW\_00409 All production code error ID symbols are defined by the

modules from Dem configuration

SRS\_BSW\_00411 All AUTOSAR Basic Software Modules shall apply a

SRS\_BSW\_00414 Init functions shall have a pointer to a configuration structure as single parameter

into a separate h-file

SRS\_BSW\_00412 References to c-configuration parameters shall be placed

SRS\_BSW\_00415 Interfaces which are provided exclusively for one module

SRS\_BSW\_00417 Software which is not part of the SW-C shall report error

SRS\_BSW\_00422 Pre-de-bouncing of error status information is done within

SRS\_BSW\_00432 Modules should have separate main processing functions for read/receive and write/transmit data path

SRS\_BSW\_00433 Main processing functions are only allowed to be called

SRS\_BSW\_00423 BSW modules with AUTOSAR interfaces shall be

shall be separated into a dedicated header file

events only after the DEM is fully operational.

describable with the means of the SW-C Template

from task bodies provided by the BSW Scheduler

naming rule

API

the DEM

15 of 27 Document ID 050: AUTOSAR\_SWS\_CommunicationStackTypes - AUTOSAR confidential -

AUTOSAR CP Release 4.3.1

SWS\_Comtype\_NA\_0

SWS\_Comtype\_NA\_0

SWS\_Comtype\_NA\_0

SWS\_Comtype\_NA\_3

SWS\_Comtype\_NA\_0

SWS\_Comtype\_NA\_5

SWS\_Comtype\_NA\_3

SWS\_Comtype\_NA\_0

SWS\_Comtype\_NA\_3

SWS\_Comtype\_NA\_3

SWS\_Comtype\_NA\_5

SWS\_Comtype\_NA\_5

SWS\_Comtype\_NA\_1

SWS\_Comtype\_NA\_3

<span id="page-15-0"></span>**7 Functional specification**

protected against multiple inclusion:

#endif /\* COMSTACK\_TYPES\_H \*/

#ifndef COMSTACK\_TYPES\_H #define COMSTACK\_TYPES\_H

\* Contents of file

#ifndef COMSTACK\_CFG\_H #define COMSTACK\_CFG\_H

\* Contents of file

PDUs are less than 256. ⌋ ( )

#endif /\* COMSTACK\_CFG\_H \*/

<span id="page-15-1"></span>**7.1 General issues**

'ComStack\_Cfg.h'.⌋ ( )

ComStack\_Types.h

ComStack\_Cfg.h

.. /\*

\*/ ..

.. /\*

\*/ ..

⌋ ( )

16 of 27 Document ID 050: AUTOSAR\_SWS\_CommunicationStackTypes - AUTOSAR confidential -

**[SWS\_Comtype\_00029]** ⌈ComStack\_Cfg.h shall be generated by the generator to generate the type definition of the PduIdType and PduLengthType from the EcuC Virtual Layer based on the configuration e.g. typedef uint8 PduIdType if number of

**[SWS\_Comtype\_00003]** ⌈The file name of the communication stack type header file

**[SWS\_Comtype\_00004]** ⌈It is not allowed to add any project or supplier specific

extension to this file. Any extension invalidates the AUTOSAR conformity. ⌋ ( )

**[SWS\_Comtype\_00015]** ⌈Because many of the communication stack type are depending on the appropriate ECU, this file shall be generated dependent on the

**[SWS\_Comtype\_00016]** ⌈The communication stack type header files shall be

shall be 'ComStack\_Types.h' and configuration header file shall be

specific ECU configuration for each ECU independently. ⌋ ( )

**[SWS\_Comtype\_00030]** ⌈The value of PduIdType and PduLengthType shall be

derived from the 'PduIdTypeEnum' and 'PduLengthTypeEnum' of the

EcuCPduCollection container respectively. ⌋ ( )

17 of 27 Document ID 050: AUTOSAR\_SWS\_CommunicationStackTypes - AUTOSAR confidential -

The size of this global type depends on the maximum number of PDUs used within one software module. This parameter shall be generated by the generator tool depending on the value configured in EcuC virtual layer. This parameter shall be generated in ComStack\_Cfg.h file

If '''no''' software module deals with more PDUs that 256,

The size of this global type depends on the maximum length of PDUs to be sent by an ECU. This parameter shall be generated by the generator tool depending on

If at least one software module handles more than 256

PDUs, this type must globally be set to uint16.

<span id="page-17-0"></span>**8 API specification**

<span id="page-17-1"></span>**8.1 Type definitions**

**[SWS\_COMTYPE\_00005]** ⌈ *Name:* PduIdType *Type:* uint8, uint16

*Range:* 0...<PduIdmax> -- Zero-based integer number

performed within that module (e.g. sending and receiving).

*Range:* 0...<PduLengthmax> -- Zero-based integer number

Example :

*Description:* This type is used within the entire AUTOSAR Com Stack except for bus drivers.

software modules where the PduId of the corresponding target module is being used

There might be several ranges of PduIds in a module, one for each type of operation

**[SWS\_Comtype\_00014]**⌈ PduIdmax, the maximum number of a PduId range, is the

number -1 of PDUs dealt with in the corresponding type of operation within that

**[SWS\_Comtype\_00006]**⌈ Variables of this type serve as a unique identifier of a PDU within a software module or a set thereof, and also for interaction of two

**[SWS\_Comtype\_00007]**⌈ In order to be able to perform table-indexing within a software module, variables of this type shall be zero-based and consecutive.

this type can be set to uint8.

<span id="page-17-2"></span>**8.1.1 PduIdType**

⌋ ()

⌋ ()

⌋ ()

module. ⌋ ()

<span id="page-17-3"></span>**8.1.2 PduLengthType**

**[SWS\_COMTYPE\_00008]** ⌈ *Name:* PduLengthType

*Type:* uint8, uint16, uint32

for referencing.

18 of 27 Document ID 050: AUTOSAR\_SWS\_CommunicationStackTypes - AUTOSAR confidential -

the value configured in EcuC virtual layer. This parameter shall be generated in ComStack\_Cfg.h file

If no segmentation is used the length depends on the maximum payload size of a frame of the underlying communication system (for FlexRay maximum size is

If segmentation is used it depends on the maximum length of a segmented N-PDU (in general uint16 is used)

> the PDU. The type of this pointer depends on the memory model being

socket ID, diagnostic addresses) of the PDU, consisting of a sequence of meta data items. The length and type of the meta data items is statically configured for each PDU. Meta data items with more than 8 bits use platform byte order.

used at compile time.

Example :

*Description:* This type shall be used within the entire AUTOSAR Com Stack of an ECU except for

**[SWS\_Comtype\_00010]**⌈ Variables of this type serve as length information of a PDU. The

**[SWS\_Comtype\_00017]**⌈ PduLengthmax, the maximum length of a Pdu, is the length of the

*Element:* uint8\* SduDataPtr Pointer to the SDU (i.e. payload data) of

uint8\* MetaDataPtr Pointer to the meta data (e.g. CAN ID,

PduLengthType SduLength Length of the SDU in bytes.

any type, namely a pointer variable pointing to its SDU (payload), a pointer to Meta Data of the PDU, and the corresponding length of the SDU in bytes.

*Description:* Variables of this type shall be used to store the basic information about a PDU of

bus drivers.

length information is provided in number of bytes.

largest (possibly segmented) PDU to be sent by the ECU.

⌋ ()

⌋ ()

<span id="page-18-0"></span>⌋ ()

<span id="page-18-1"></span>⌋ ()

⌋ ()

**8.1.3 PduInfoType**

**[SWS\_COMTYPE\_00011]** ⌈ *Name:* PduInfoType *Type:* Structure

**8.1.4 PNCHandleType**

**[SWS\_COMTYPE\_00036]** ⌈ *Name:* PNCHandleType

*Type:* uint8

255, therefore uint8).

19 of 27 Document ID 050: AUTOSAR\_SWS\_CommunicationStackTypes - AUTOSAR confidential -

*Description:* Used to store the identifier of a partial network cluster.

<span id="page-19-0"></span>**8.1.5 TPParameterType**

**[SWS\_COMTYPE\_00031]** ⌈

<span id="page-19-1"></span>⌋ ()

⌋ ()

⌋ ()

*Name:* TPParameterType *Type:* Enumeration

**8.1.6 BufReq\_ReturnType**

*Name:* BufReq\_ReturnType

**[SWS\_COMTYPE\_00012]** ⌈

<span id="page-19-2"></span>**8.1.7 TpDataStateType**

**[SWS\_COMTYPE\_00027]** ⌈

*Name:* TpDataStateType *Type:* Enumeration

*Type:* Enumeration

*Range:* TP\_STMIN 0x00Separation Time

TP\_BS 0x01Block Size

*Description:* Specify the parameter to which the value has to be changed (BS or STmin).

*Range:* BUFREQ\_OK 0x00Buffer request accomplished successful.

*Description:* Variables of this type shall be used to store the result of a buffer request.

TP\_BC 0x02 The Band width control parameter used in FlexRay transport protocol module.

This status shall have the value 0.

This status shall have the value 1. BUFREQ\_E\_BUSY 0x02 Temporarily no buffer available. It's up the requester to retry request for a certain time. This status shall have the value 2.

This status shall have the value 3.

copied so far, are confirmed and can be removed from the TP buffer. Data copied by this API call are excluded

copyalready copied data in order to recover from an error. In this case TxTpDataCnt specifies the offset of

the first byte to be copied by the API call.

BUFREQ\_E\_NOT\_OK 0x01Buffer request not successful. Buffer cannot be

BUFREQ\_E\_OVFL 0x03 No Buffer of the required length can be provided.

and will be confirmed later. TP\_DATARETRY 0x01 TP\_DATARETRY indicates that this API call shall

TP\_CONFPENDING 0x02 TP\_CONFPENDING indicates that the previously copied data must remain in the TP.

accessed.

20 of 27 Document ID 050: AUTOSAR\_SWS\_CommunicationStackTypes - AUTOSAR confidential -

*Description:* Variables of this type shall be used to store the state of TP buffer.

*Range:* TP\_DATACONF 0x00 TP\_DATACONF indicates that all data, that have been

state of Tp buffer.

retransmitted.

identifies the number of bytes to be

<span id="page-20-0"></span>**8.1.8 RetryInfoType**

<span id="page-20-1"></span>⌋ ()

**[SWS\_COMTYPE\_00037]** ⌈ *Name:* RetryInfoType *Type:* Structure

handling.

communication channel.

<span id="page-20-2"></span>**8.1.10 IcomConfigIdType**

*Name:* IcomConfigIdType

**8.1.11 IcomSwitch\_ErrorType**

*Name:* IcomSwitch\_ErrorType

**[SWS\_COMTYPE\_00039]** ⌈

**[SWS\_COMTYPE\_00040]** ⌈

*Type:* Enumeration

*Type:* uint8

Range 0..255 Zero-based integer number

**8.1.9 NetworkHandleType**

**[SWS\_COMTYPE\_00038]** ⌈ Name NetworkHandleType

Kind Type

from uint8

Variation --

⌋ ()

<span id="page-20-3"></span>⌋ ()

Derived

21 of 27 Document ID 050: AUTOSAR\_SWS\_CommunicationStackTypes - AUTOSAR confidential -

successful. ICOM\_SWITCH\_E\_FAILED 0x01 The activation of Pretended Networking was not

*Range:* ICOM\_SWITCH\_E\_OK 0x00 The activation of Pretended Networking was

*Element:* TpDataStateType TpDataState The enum type to be used to store the

*Description:* Variables of this type shall be used to store the information about Tp buffer

Description Variables of the type NetworkHandleType shall be used to store the identifier of a

*Description:* IcomConfigIdType defines the configuration ID. An ID of 0 is the default

Networking. There is more than 1 configuration possible.

configuration. An ID greater than 0 shall identify a configuration for Pretended

PduLengthType TxTpDataCnt Offset from the current position which

successful.

*Description:* IcomSwitch\_ErrorType defines the errors which can occur when activating or

deactivating Pretended Networking.

⌋ ()

22 of 27 Document ID 050: AUTOSAR\_SWS\_CommunicationStackTypes - AUTOSAR confidential -

<span id="page-22-0"></span>**8.2 Function definitions**

Not applicable.

23 of 27 Document ID 050: AUTOSAR\_SWS\_CommunicationStackTypes - AUTOSAR confidential -

<span id="page-23-0"></span>**9 Sequence diagrams**

Not applicable.

24 of 27 Document ID 050: AUTOSAR\_SWS\_CommunicationStackTypes - AUTOSAR confidential -

<span id="page-24-0"></span>**10 Configuration specification**

<span id="page-24-1"></span>**10.1Published parameters**

[12].

25 of 27 Document ID 050: AUTOSAR\_SWS\_CommunicationStackTypes - AUTOSAR confidential -

For details refer to the chapter 10.3 "Published Information" in "SWS\_BSWGeneral"

<span id="page-25-0"></span>**11 Not applicable requirements**

SRS\_BSW\_00158, SRS\_BSW\_00401)

SRS\_BSW\_00361, SRS\_BSW\_00172, )

SRS\_BSW\_00334)

functionality.⌋ (SRS\_BSW\_00336)

information, main function. APIs, standard types, ⌋

**[SWS\_Comtype\_NA\_0]** ⌈ This specification item references requirements that are not applicable, because ComStack\_Types neither has configurable parameters nor

(SRS\_BSW\_00344, SRS\_BSW\_00404, SRS\_BSW\_00405, SRS\_BSW\_00345, SRS\_BSW\_00159, SRS\_BSW\_00167, SRS\_BSW\_00171, SRS\_BSW\_00380, SRS\_BSW\_00381, SRS\_BSW\_00412, SRS\_BSW\_00383, SRS\_BSW\_00388, SRS\_BSW\_00389, SRS\_BSW\_00390, SRS\_BSW\_00392, SRS\_BSW\_00393, SRS\_BSW\_00394, SRS\_BSW\_00395, SRS\_BSW\_00396, SRS\_BSW\_00397, SRS\_BSW\_00398, SRS\_BSW\_00399, SRS\_BSW\_00400, SRS\_BSW\_00342, SRS\_BSW\_00343, SRS\_BSW\_00160, SRS\_BSW\_00408, SRS\_BSW\_00346,

**[SWS\_Comtype\_NA\_1]** ⌈ This specification item references requirements that are

**[SWS\_Comtype\_NA\_2]** ⌈ This specification item references requirements that are not applicable, because ComStack\_Types does not implement any interrupts, is not

**[SWS\_Comtype\_NA\_3]** ⌈ This specification item references requirements that are not applicable, because ComStack\_Types does not implement any version check

(SRS\_BSW\_00323, SRS\_BSW\_00415, SRS\_BSW\_00007, SRS\_BSW\_00300, SRS\_BSW\_00307, SRS\_BSW\_00310, SRS\_BSW\_00373, SRS\_BSW\_00335, SRS\_BSW\_00411, SRS\_BSW\_00348, SRS\_BSW\_00353, SRS\_BSW\_00301, SRS\_BSW\_00302, SRS\_BSW\_00328, SRS\_BSW\_00312, SRS\_BSW\_00006, SRS\_BSW\_00357, SRS\_BSW\_00377, SRS\_BSW\_00304, SRS\_BSW\_00378, SRS\_BSW\_00306, SRS\_BSW\_00308, SRS\_BSW\_00309, SRS\_BSW\_00371, SRS\_BSW\_00358, SRS\_BSW\_00407, SRS\_BSW\_00432, SRS\_BSW\_00433, SRS\_BSW\_00414, SRS\_BSW\_00359, SRS\_BSW\_00360, SRS\_BSW\_00330, SRS\_BSW\_00331, SRS\_BSW\_00009, SRS\_BSW\_00010, SRS\_BSW\_00333, SRS\_BSW\_00374, SRS\_BSW\_00379, SRS\_BSW\_00321, SRS\_BSW\_00341,

(SRS\_BSW\_00375, SRS\_BSW\_00101, SRS\_BSW\_00406, SRS\_BSW\_00416, SRS\_BSW\_00424, SRS\_BSW\_00425, SRS\_BSW\_00426, SRS\_BSW\_00427, SRS\_BSW\_00428, SRS\_BSW\_00429, SRS\_BSW\_00161, SRS\_BSW\_00162, SRS\_BSW\_00005, SRS\_BSW\_00164, SRS\_BSW\_00325, SRS\_BSW\_00413, SRS\_BSW\_00347, SRS\_BSW\_00314, SRS\_BSW\_00410, SRS\_BSW\_00314,

not applicable, because ComStack\_Types has no interdepencies to SW Components.⌋ (SRS\_BSW\_00170, SRS\_BSW\_00168, SRS\_BSW\_00423)

a driver or MCAL abstraction layer or has any direct access to OS.⌋

has reference to configuration parameters from other modules.⌋

26 of 27 Document ID 050: AUTOSAR\_SWS\_CommunicationStackTypes - AUTOSAR confidential -

**[SWS\_Comtype\_NA\_4]** ⌈ This specification item references requirements that are

not applicable, because ComStack\_Types does not have any shutdown

**[SWS\_Comtype\_NA\_5]** ⌈ This specification item references requirements that are not applicable, because ComStack\_Types does not implement development errors and production errors.⌋ (SRS\_BSW\_00337, SRS\_BSW\_00369, SRS\_BSW\_00339,

SRS\_BSW\_00422, SRS\_BSW\_00417, SRS\_BSW\_00409, SRS\_BSW\_00385,

SRS\_BSW\_00386, SRS\_BSW\_00327, SRS\_BSW\_00350)

27 of 27 Document ID 050: AUTOSAR\_SWS\_CommunicationStackTypes - AUTOSAR confidential -