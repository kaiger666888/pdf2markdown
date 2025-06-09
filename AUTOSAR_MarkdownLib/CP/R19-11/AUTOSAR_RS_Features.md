1 of 82 Document ID 294: AUTOSAR\_RS\_Features - AUTOSAR confidential -

**Document Change History**

**Document Title** Requirements on AUTOSAR

Features

Added protocol IPsec

Final to obsolete

to ISO

removed

obsolete

features

R4.3 concepts

R4.2 concepts

Documentation"

Minor corrections

Minor changes

Changed Document Status from

LIN specification reference adopted

Marked the document as obsolete

Obsolete Debugging features

Incorporation of features for new

Debugging features marked as

Added missing memory stack

Incorporation of features for new

Added chapter "Standardization and

Added features for LinTP and DoIP

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

2019-11-28 R19-11 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** obsolete

**Part of Standard Release** R19-11

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 294

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2014-03-31 4.1.3 AUTOSAR

Name of document changed

 Complete rework of document, requirements scheme updated

Corrected wrong usage of term

"module short name"

Initial Release

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

Administration

Release Management

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

2 of 82 Document ID 294: AUTOSAR\_RS\_Features - AUTOSAR confidential -

**Disclaimer**

in writing from the publisher.

3 of 82 Document ID 294: AUTOSAR\_RS\_Features - AUTOSAR confidential -

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the companies that have contributed to it shall not be liable for any use of the work. The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission

The work has been developed for automotive applications only. It has neither been

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

this work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

This document describes all features of AUTOSAR including Basic Software (BSW)

The features are grouped according to the architecture of AUTOSAR Basic Software

This document is obsolete and will be removed from the standard in an upcoming

Each requirement has its unique identifier starting with the prefix "RS\_BRF\_" (for "Basic AutosaR Features"). For any review annotations, remarks or questions please

The representation of requirements in AUTOSAR documents follows the table

In requirements, the following specific semantics shall be used (based on the Internet

The key words "MUST", "MUST NOT", "REQUIRED", "SHALL", "SHALL NOT", "SHOULD", "SHOULD NOT", "RECOMMENDED", "MAY", and "OPTIONAL" in this

SHALL: This word means that the definition is an absolute requirement of the

SHALL NOT: This phrase means that the definition is an absolute prohibition

MUST: This word means that the definition is an absolute requirement of the

MUST NOT: This phrase means that the definition is an absolute prohibition of

 SHOULD: This word, or the adjective "RECOMMENDED", mean that there may exist valid reasons in particular circumstances to ignore a particular item, but the full implications must be understood and carefully weighed before

 SHOULD NOT: This phrase, or the phrase "NOT RECOMMENDED" mean that there may exist valid reasons in particular circumstances when the particular behavior is acceptable or even useful, but the full implications should be understood and the case carefully weighed before implementing any

<span id="page-4-0"></span>**1 Scope of Document**

<span id="page-4-1"></span>**2 How to read this document**

<span id="page-4-2"></span>**2.1 Conventions to be used**

Engineering Task Force IETF).

specification.

document are to be interpreted as:

of the specification.

specification due to legal issues.

choosing a different course.

behavior described with this label.

the specification due to legal constraints.

refer to this unique ID rather than chapter or page numbers!

specified in TPS\_STDT\_00078 (see **[\[TPS\\_STDT\]](#page-81-1)**).

and the RTE.

and RTE.

release.

5 of 82 Document ID 294: AUTOSAR\_RS\_Features - AUTOSAR confidential -

 MAY: This word, or the adjective "OPTIONAL", means that an item is truly optional. One vendor may choose to include the item because a particular marketplace requires it or because the vendor feels that it enhances the product while another vendor may omit the same item. An implementation, which does not include a particular option, MUST be prepared to interoperate with another implementation, which does include the option, though perhaps with reduced functionality. In the same vein an implementation, which does include a particular option, MUST be prepared to interoperate with another implementation, which does not include the option (except, of course, for the

All acronyms and abbreviations used throughout this document are included in the official AUTOSAR glossary **[\[GLOSSARY\]](#page-81-2)**. For respective explanation please see

feature the option provides.)

<span id="page-5-0"></span>**2.2 Acronyms and Abbreviations**

there.

6 of 82 Document ID 294: AUTOSAR\_RS\_Features - AUTOSAR confidential -

RS\_BRF\_00057, RS\_BRF\_00110, RS\_BRF\_00113, RS\_BRF\_00129, RS\_BRF\_00131, RS\_BRF\_00241, RS\_BRF\_01168, RS\_BRF\_01232, RS\_BRF\_01234, RS\_BRF\_01240, RS\_BRF\_01248, RS\_BRF\_02040, RS\_BRF\_02048, RS\_BRF\_02056, RS\_BRF\_02064,

RS\_BRF\_00113, RS\_BRF\_00129, RS\_BRF\_01076, RS\_BRF\_01440, RS\_BRF\_01464, RS\_BRF\_01600, RS\_BRF\_01608, RS\_BRF\_01812, RS\_BRF\_01840, RS\_BRF\_01844, RS\_BRF\_01848, RS\_BRF\_01850, RS\_BRF\_01936, RS\_BRF\_01944, RS\_BRF\_02000, RS\_BRF\_02168, RS\_BRF\_02176, RS\_BRF\_02216,

RS\_BRF\_02068, RS\_BRF\_04000, RS\_BRF\_04016,

RS\_BRF\_01176, RS\_BRF\_01280, RS\_BRF\_01288, RS\_BRF\_01296, RS\_BRF\_01304, RS\_BRF\_01312, RS\_BRF\_01316, RS\_BRF\_01320, RS\_BRF\_01328, RS\_BRF\_01336, RS\_BRF\_01344, RS\_BRF\_01352, RS\_BRF\_01360, RS\_BRF\_01368, RS\_BRF\_01376, RS\_BRF\_01384, RS\_BRF\_01392, RS\_BRF\_01393, RS\_BRF\_01394, RS\_BRF\_01395, RS\_BRF\_01400

RS\_BRF\_00057, RS\_BRF\_01000, RS\_BRF\_01040, RS\_BRF\_01048, RS\_BRF\_01056, RS\_BRF\_01072, RS\_BRF\_01160, RS\_BRF\_01168, RS\_BRF\_01200, RS\_BRF\_01208, RS\_BRF\_01216, RS\_BRF\_01232, RS\_BRF\_01240, RS\_BRF\_01248, RS\_BRF\_01256, RS\_BRF\_01264, RS\_BRF\_01272, RS\_BRF\_01468,

RS\_BRF\_01008, RS\_BRF\_01468, RS\_BRF\_01792, RS\_BRF\_01800, RS\_BRF\_01808, RS\_BRF\_01856, RS\_BRF\_01864, RS\_BRF\_01872, RS\_BRF\_01880, RS\_BRF\_01888, RS\_BRF\_01896, RS\_BRF\_01904, RS\_BRF\_01912, RS\_BRF\_01920, RS\_BRF\_01928, RS\_BRF\_01936, RS\_BRF\_01944, RS\_BRF\_01946, RS\_BRF\_01968, RS\_BRF\_01976, RS\_BRF\_01984,

RS\_BRF\_02096, RS\_BRF\_02104

RS\_BRF\_02224

RS\_BRF\_NA\_1

RS\_BRF\_NA\_3

RS\_BRF\_02040

RS\_BRF\_NA\_2

RS\_BRF\_01992

The following table references the requirements specified in **[\[RS\\_MAIN\]](#page-81-3)** and links to

**Requirement Description Satisfied by**

development of safety related

development of reliable

development processes for safety related systems

standardized software interface for communication between Applications

means to describe a component model for Application Software

standardized Basic Software

interoperability of AUTOSAR implementations (ICC1 level) on application level (RTE)

abstraction from hardware

RS\_Main\_00140 AUTOSAR shall provide RS\_BRF\_01288

<span id="page-6-0"></span>**3 Requirements Tracing**

RS\_Main\_00010 AUTOSAR shall support the

RS\_Main\_00011 AUTOSAR shall support the

systems

RS\_Main\_00030 AUTOSAR shall support

RS\_Main\_00060 AUTOSAR shall provide a

RS\_Main\_00080 AUTOSAR shall provide

RS\_Main\_00100 AUTOSAR shall provide

RS\_Main\_00120 AUTOSAR shall provide

means to assure

and bus level

RS\_Main\_00130 AUTOSAR shall provide an

systems

the fulfilments of these.

7 of 82 Document ID 294: AUTOSAR\_RS\_Features - AUTOSAR confidential -

RS\_BRF\_01416, RS\_BRF\_01432, RS\_BRF\_01660,

RS\_BRF\_01456, RS\_BRF\_01946, RS\_BRF\_02008, RS\_BRF\_02016, RS\_BRF\_02024, RS\_BRF\_02031, RS\_BRF\_02032, RS\_BRF\_02033, RS\_BRF\_02136,

RS\_BRF\_01088, RS\_BRF\_01128, RS\_BRF\_01184

RS\_BRF\_01112, RS\_BRF\_01440, RS\_BRF\_01720, RS\_BRF\_01736, RS\_BRF\_01760, RS\_BRF\_01770, RS\_BRF\_01788, RS\_BRF\_02144, RS\_BRF\_02152, RS\_BRF\_02160, RS\_BRF\_02168, RS\_BRF\_02184, RS\_BRF\_02192, RS\_BRF\_02200, RS\_BRF\_02208,

RS\_BRF\_01576, RS\_BRF\_01584

RS\_BRF\_01832, RS\_BRF\_01960

RS\_BRF\_NA\_3

RS\_BRF\_02208

RS\_BRF\_NA\_3

RS\_BRF\_02280

RS\_BRF\_NA\_3

RS\_BRF\_02216

RS\_BRF\_NA\_2

RS\_BRF\_01784

RS\_BRF\_02068, RS\_BRF\_NA\_3

network independent

for applications

RS\_Main\_00150 AUTOSAR shall support the

Software

RS\_Main\_00160 AUTOSAR shall provide

RS\_Main\_00170 AUTOSAR shall provide

RS\_Main\_00180 AUTOSAR shall provide

RS\_Main\_00190 AUTOSAR shall support

RS\_Main\_00200 AUTOSAR specifications

RS\_Main\_00230 AUTOSAR shall support

RS\_Main\_00250 AUTOSAR methodology

RS\_Main\_00260 AUTOSAR shall provide

RS\_Main\_00270 AUTOSAR shall provide

RS\_Main\_00280 AUTOSAR shall support

new releases

RS\_Main\_00300 AUTOSAR shall provide data

groups

gateways

implementations

and services

communication mechanisms

deployment and reallocation of AUTOSAR Application

means to describe interfaces

secure access to ECU data

mechanisms to protect intellectual property in a shared development process

standardized interoperability with non-AUTOSAR software

shall allow resource efficient

RS\_Main\_00210 - RS\_BRF\_02288

network topologies including

shall provide a predefinition of typical roles and activities

RS\_Main\_00251 - RS\_BRF\_NA\_3

diagnostics means during runtime, for production and

mitigation strategies towards

exchange formats to support work-share in large inter and intra company development

RS\_Main\_00310 AUTOSAR shall support RS\_BRF\_NA\_3

standardized automotive communication protocols

services purposes

RS\_Main\_00220 - RS\_BRF\_01056, RS\_BRF\_02080

of the entire system

8 of 82 Document ID 294: AUTOSAR\_RS\_Features - AUTOSAR confidential -

RS\_Main\_00290 - RS\_BRF\_04008, RS\_BRF\_04024, RS\_BRF\_NA\_1

RS\_BRF\_01000, RS\_BRF\_01008, RS\_BRF\_01064, RS\_BRF\_01192, RS\_BRF\_01408, RS\_BRF\_01800

RS\_BRF\_02072, RS\_BRF\_02080, RS\_BRF\_02088, RS\_BRF\_02096, RS\_BRF\_02104, RS\_BRF\_02112,

RS\_BRF\_01184, RS\_BRF\_01200, RS\_BRF\_01680, RS\_BRF\_01688, RS\_BRF\_01696, RS\_BRF\_02144,

RS\_BRF\_01317, RS\_BRF\_01424, RS\_BRF\_01544, RS\_BRF\_01552, RS\_BRF\_01560, RS\_BRF\_01568, RS\_BRF\_01576, RS\_BRF\_01584, RS\_BRF\_01592, RS\_BRF\_01600, RS\_BRF\_01608, RS\_BRF\_01616, RS\_BRF\_01624, RS\_BRF\_01632, RS\_BRF\_01640, RS\_BRF\_01648, RS\_BRF\_01649, RS\_BRF\_01656, RS\_BRF\_01664, RS\_BRF\_01672, RS\_BRF\_01680, RS\_BRF\_01688, RS\_BRF\_01696, RS\_BRF\_01704, RS\_BRF\_01712, RS\_BRF\_01716, RS\_BRF\_01720, RS\_BRF\_01728, RS\_BRF\_01736, RS\_BRF\_01744, RS\_BRF\_01752, RS\_BRF\_01760, RS\_BRF\_01768, RS\_BRF\_01770, RS\_BRF\_01776, RS\_BRF\_01784,

RS\_BRF\_00057, RS\_BRF\_00206, RS\_BRF\_01080, RS\_BRF\_01168, RS\_BRF\_01432, RS\_BRF\_01660, RS\_BRF\_01856, RS\_BRF\_01864, RS\_BRF\_01872, RS\_BRF\_01880, RS\_BRF\_01888, RS\_BRF\_01896, RS\_BRF\_01904, RS\_BRF\_01912, RS\_BRF\_01920, RS\_BRF\_01928, RS\_BRF\_01936, RS\_BRF\_01944

RS\_BRF\_01416, RS\_BRF\_01800, RS\_BRF\_01808, RS\_BRF\_01816, RS\_BRF\_01824, RS\_BRF\_01832, RS\_BRF\_01840, RS\_BRF\_01848, RS\_BRF\_01928

RS\_BRF\_01080, RS\_BRF\_01864, RS\_BRF\_01872, RS\_BRF\_01880, RS\_BRF\_01888, RS\_BRF\_01896,

RS\_BRF\_01952, RS\_BRF\_02000

RS\_BRF\_02120, RS\_BRF\_02128

RS\_BRF\_NA\_3

RS\_BRF\_NA\_3

RS\_BRF\_NA\_1

RS\_BRF\_NA\_3

RS\_BRF\_02264

RS\_BRF\_01788

hierarchical Application Software design methods

formats to specify system

RS\_Main\_00330 - RS\_BRF\_01016

RS\_Main\_00320 AUTOSAR shall provide

development

RS\_Main\_00340 AUTOSAR shall support the

RS\_Main\_00350 AUTOSAR specifications

properties

RS\_Main\_00360 AUTOSAR shall support

RS\_Main\_00400 AUTOSAR shall provide a

RS\_Main\_00410 AUTOSAR shall provide

RS\_Main\_00420 AUTOSAR shall use

RS\_Main\_00430 AUTOSAR shall support

RS\_Main\_00435 AUTOSAR shall support

RS\_Main\_00440 AUTOSAR shall standardize

RS\_Main\_00450 AUTOSAR shall standardize

memory

I/O

optimization

continuous timing requirement analysis

shall be analyzable and support according methods

achievement of safety related

layered software architecture

specifications for routines commonly used by Application Software to support sharing and

established software standards and consolidate de-facto standards for basic

software functionality

established automotive communication standards

automotive microcontrollers

access to non-volatile

access to general purpose

to demonstrate the

variant management

9 of 82 Document ID 294: AUTOSAR\_RS\_Features - AUTOSAR confidential -

RS\_BRF\_01088, RS\_BRF\_01096, RS\_BRF\_01104, RS\_BRF\_01184, RS\_BRF\_01448, RS\_BRF\_01472, RS\_BRF\_01480, RS\_BRF\_01488, RS\_BRF\_01496, RS\_BRF\_01504, RS\_BRF\_01512, RS\_BRF\_01520, RS\_BRF\_01528, RS\_BRF\_01536, RS\_BRF\_01664, RS\_BRF\_01672, RS\_BRF\_01680, RS\_BRF\_01688, RS\_BRF\_01696, RS\_BRF\_01952, RS\_BRF\_02216

RS\_BRF\_02224, RS\_BRF\_02232, RS\_BRF\_02264,

RS\_BRF\_01234, RS\_BRF\_02068, RS\_BRF\_04000,

RS\_BRF\_02033, RS\_BRF\_02035, RS\_BRF\_02036,

RS\_BRF\_01946, RS\_BRF\_02031, RS\_BRF\_02032

RS\_BRF\_02272

RS\_BRF\_NA\_1

RS\_BRF\_02037

RS\_BRF\_01024, RS\_BRF\_01028

RS\_Main\_00460 AUTOSAR shall standardize

RS\_Main\_00480 AUTOSAR shall support the

RS\_Main\_00490 AUTOSAR processes shall

RS\_Main\_00500 AUTOSAR shall provide

RS\_Main\_00510 AUTOSAR shall support

RS\_Main\_00514 AUTOSAR shall support the

systems

methods to organize mode management on Application, ECU and System level

test of implementations

naming conventions

development of secure

secure onboard communication

be compliant to ISO26262

10 of 82 Document ID 294: AUTOSAR\_RS\_Features - AUTOSAR confidential -

<span id="page-10-0"></span>**4 Requirements Specification**

**4.1.1 [RS\_BRF\_01000] AUTOSAR architecture shall organize the BSW in a** 

*Description:* AUTOSAR architecture (AUTOSAR Layered Software Architecture) shall

dependent layer which base on each other *Rationale:* Make as many modules as possible portable between processor

*Use Case:* Reuse implementation of shadow buffer strategies for non-volatile RAM management on all processor architectures

**4.1.2 [RS\_BRF\_01008] AUTOSAR shall organize the hardware dependent layer in a microcontroller independent and a microcontroller** 

*Description:* AUTOSAR shall organize the hardware dependent layer in a microcontroller

*Rationale:* By moving all microcontroller dependencies to a separate layer, more

*Use Case:* Keep strategies how to best look-up CAN identifiers out of the

on other microcontrollers

from upper layers

organize the BSW in a hardware independent layer and a hardware

architectures. Additionally, establish a clear dependency between modules. This also encapsulates internal behavior of the hardware dependent layer

independent and a microcontroller dependent layer which base on each

modules are portable between processor architectures as long as the external peripheral devices are the same. As a result, the microcontroller dependent layer can be kept as small as possible. This also encapsulates internal behavior of the microcontroller dependent layer from upper layers

microcontroller dependent layer and thus be able to re-use implementations

disjunct parts which are implemented in modules and separately specified (loose coupling, high coherence). Specification of a BSW-Module defines all

**hardware independent and a hardware dependent layer**

<span id="page-10-1"></span>**4.1 System and Architecture**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋ (RS\_Main\_00400, RS\_Main\_00100)

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋ (RS\_Main\_00130, RS\_Main\_00400)

*Type:* Valid

**software layers**

**dependent layer**

other

⌈

⌈

⌈

11 of 82 Document ID 294: AUTOSAR\_RS\_Features - AUTOSAR confidential -

*Description:* In each layer, AUTOSAR shall separate the complete functionality into

**4.1.3 [RS\_BRF\_01016] AUTOSAR shall provide a modular design inside** 

upper and lower external interfaces and module behavior

*Rationale:* A modular design inside software layers with defined interfaces - encapsulates internal behavior

**4.1.4 [RS\_BRF\_01024] AUTOSAR shall provide naming rules for public** 

*Description:* AUTOSAR shall provide naming rules that apply for all publicly visible

*Rationale:* Avoid name clashes during system integration. Provide a consistent uniform

**4.1.5 [RS\_BRF\_01028] AUTOSAR shall provide naming conventions for** 

*Description:* AUTOSAR shall provide naming conventions for specification documents,

*Rationale:* Avoid ambiguities and name clashes inside the AUTOSAR specification.

published documents of a release

symbols of Basic Software Modules, RTE, libraries and other named

external elements of the system under development. This includes especially naming rules for function names, types and constants, but also covers filenames and file structures as long they are visible to compilers or the build

templates and configuration files. This especially includes requirement ids, module abbreviations, meta data and configuration symbols used in

Provide a consistent uniform presentation of meta data to the reader of the

specification. Allow automatic processing of specification elements

- reduces complexity - increases maintainability - improves portability and

- eases testability *Use Case:* Provide separate modules for FlexRay and CAN

system in general

interface to the user

**symbols in its documentation**

*Dependencies:* -- *Supporting Material:* --

**symbols**

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

**information**

⌋ (RS\_Main\_00500)

⌋ (RS\_Main\_00500)

⌋ (RS\_Main\_00330)

⌈

⌈

⌈

12 of 82 Document ID 294: AUTOSAR\_RS\_Features - AUTOSAR confidential -

**4.1.6 [RS\_BRF\_01032] AUTOSAR modules shall provide meta data** 

*Description:* AUTOSAR modules shall provide meta data information to identify a module

Modules during build time and run-time of the system

**4.1.7 [RS\_BRF\_01040] AUTOSAR shall allow multiple instantiation of Basic** 

*Description:* AUTOSAR shall allow multiple instantiation of Basic Software Modules

*Rationale:* Support directly connected hardware of same type but with different access

**4.1.8 [RS\_BRF\_01048] AUTOSAR module design shall support modules to** 

activity of other AUTOSAR modules and cooperate in a multitasking

need ECU resource like computation power, interrupt responsiveness, etc. in

*Description:* AUTOSAR modules shall be designed such that they consider parallel

*Rationale:* An AUTOSAR module have to consider that other Basic Software Modules

parallel to fulfill timing restrictions of the overall system

**4.1.9 [RS\_BRF\_01056] AUTOSAR BSW modules shall provide standardized** 

*Rationale:* Allow the integrator to supervise and identify the set of Basic Software

*Use Case:* Reject compilation of modules from incompatible AUTOSAR versions or

information …

configuration builds

**Software Modules where appropriate**

where appropriate

**cooperate in a multitasking environment**

environment

*Use Case:* Avoid busy waits within interrupt handlers

methods *Use Case:* Systems with full and basic CAN

on source and object level. This includes e. g. version information, supplier

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

**interfaces**

*Type:* Valid

⌋ (RS\_Main\_00100)

⌋ (RS\_Main\_00100)

⌋ ()

⌈

⌈

⌈

13 of 82 Document ID 294: AUTOSAR\_RS\_Features - AUTOSAR confidential -

programming interfaces based on the C language

*Description:* AUTOSAR BSW modules shall specify standardized application

*Rationale:* Allow upper layer modules, services or integrator code to access

standardized functionality of a BSW module via C90 functions

module has to specify callback functions that have to be implemented by the

**4.1.10 [RS\_BRF\_01064] AUTOSAR BSW shall provide callback functions in** 

*Description:* AUTOSAR BSW shall provide callback functions in order to access upper

**4.1.11 [RS\_BRF\_01072] AUTOSAR BSW shall provide callout functions in order to implement certain functionality in integrator code**

*Description:* AUTOSAR BSW shall provide callout functions in order to implement certain

module can provide callout functions to integrator code

*Rationale:* In order to allow programmable customization of a module's behavior a

*Use Case:* Implementation of protection hook, callout during start-up and shutdown

**4.1.12 [RS\_BRF\_01076] AUTOSAR basic software shall perform module** 

*Description:* Each AUTOSAR basic software module, to the extent possible, shall provide a robust handling of its defined functionality *Rationale:* To enhance system availability, avoid unnecessary system degradation, and

> reduce complexity of the other BSW modules and of the application, recoverable problems which can already be efficiently handled internally to

*Rationale:* In order to activate functionality in an upper layer module a lower layer

*Use Case:* All standardized interfaces of Basic Software Modules

**order to access upper layer modules**

layer modules

upper layer

*Use Case:* Notify reception of communication data to upper layer

functionality in integrator code

**local error recovery to the extent possible**

*Dependencies:* -- *Supporting Material:* --

⌈

⌈

⌈

⌋ (RS\_Main\_00220, RS\_Main\_00100)

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋ (RS\_Main\_00011)

⌋ (RS\_Main\_00100)

⌋ (RS\_Main\_00400)

14 of 82 Document ID 294: AUTOSAR\_RS\_Features - AUTOSAR confidential -

the module, should not be propagated *Use Case:* Data storage strategies with backup in the NVM, retry mechanisms

**4.1.13 [RS\_BRF\_01080] AUTOSAR shall allow access to internal and** 

*Description:* AUTOSAR shall allow access to peripheral devices which are either directly

*Rationale:* Although microcontrollers come with a variety of on-chip internal devices,

I/O bus. AUTOSAR needs to support both

**4.1.14 [RS\_BRF\_01088] AUTOSAR shall offer interfaces which allow to** 

*Description:* AUTOSAR shall offer interfaces which allow applications (functionality

*Rationale:* This abstract level allows to abstract from any bus or software component

**4.1.15 [RS\_BRF\_01096] AUTOSAR shall support start-up and shutdown of** 

*Description:* AUTOSAR BSW and RTE shall define how to start-up ECUs, and how to

Software Modules and hardware

*Rationale:* Basic functionality of any IT system

*Use Case:* Request all communication needed for a light management in a car

**express high level application communication needs**

*Use Case:* Internal EEPROM and additional EEPROM on SPI

mapping dependencies

linked to the MCU (internal devices), or via an I/O bus (external devices)

here is the need to increase the number of devices by connecting them to an

organized in separate software components and spread over several ECUs) to express communication needs on an abstract level, and then organize the

shut them down if needed. This includes initialization/deinitialization of Basic

communication needs accordingly (so-called Partial Networking)

**external peripheral devices**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋ (RS\_Main\_00450, RS\_Main\_00435)

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

**ECUs**

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

**and buses**

⌋ (RS\_Main\_00460)

⌋ (RS\_Main\_00460, RS\_Main\_00200)

⌈

⌈

⌈

⌈

15 of 82 Document ID 294: AUTOSAR\_RS\_Features - AUTOSAR confidential -

**4.1.16 [RS\_BRF\_01104] AUTOSAR shall support sleep and wake-up of ECUs** 

*Description:* AUTOSAR BSW and RTE shall define how to set ECUs and buses to sleep,

**4.1.17 [RS\_BRF\_01112] AUTOSAR shall offer interfaces to boot loaders**

*Rationale:* Boot loaders differ widely and are therefore not part of the AUTOSAR

*Description:* AUTOSAR shall offer interfaces which allow outside boot loader software to

**4.1.18 [RS\_BRF\_01120] AUTOSAR shall support re-flashing of configured** 

*Description:* AUTOSAR shall define which configurable BSW data items are allowed to be re-flashed separately from the static code *Rationale:* Re-flashing of BSW data allows using the same ECU in different car

*Use Case:* Adapt ECUs to specific car versions, e.g. low cost vs. high cost version

**4.1.19 [RS\_BRF\_01136] AUTOSAR shall support variants of configured BSW** 

*Description:* AUTOSAR shall define which configurable BSW data items are allowed to

*Rationale:* Resolving variants of the configurable BSW data items after the system start

*Use Case:* Adapt ECUs to specific needs in one car version, e.g. left door vs. right door

be configured as multiple variants and be resolved after system start-up

up allows using the same ECU for different needs in one car version which

versions which reduces cost

**data resolved after system start-up**

reduces cost

ECU

specification. There is however the need to interact with boot loaders

and how to wake them up

interact with AUTOSAR

*Use Case:* Diagnostic request to reflash an ECU

*Rationale:* Basic functionality of any embedded battery powered system

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

**BSW data**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* --

⌋ () // RS\_Main\_00360

⌋ (RS\_Main\_00260)

⌋ (RS\_Main\_00460)

⌈

⌈

⌈

*Use Case:* Parked car

16 of 82 Document ID 294: AUTOSAR\_RS\_Features - AUTOSAR confidential -

*Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

**reconfiguration**

⌋ (RS\_Main\_00200)

⌋ () // RS\_Main\_00360

⌈

⌈

⌋ ()

⌈

17 of 82 Document ID 294: AUTOSAR\_RS\_Features - AUTOSAR confidential -

*Description:* AUTOSAR shall support dynamic reconfiguration of BSW modules as long

**4.1.20 [RS\_BRF\_01128] AUTOSAR shall allow software components to be** 

*Description:* AUTOSAR shall define rules to allow software components to be started

*Rationale:* If parts of the BSW are not used by all software components on the ECU,

*Use Case:* Burglar alarm on LIN bus which is periodically checked by the ECU. Only if

**4.1.21 [RS\_BRF\_01144] AUTOSAR shall support configuration parameters which allow to trade interrupt response time against runtime**

*Description:* AUTOSAR shall support configuration parameters which allow to trade interrupt response time against overall runtime *Rationale:* The decision how many actions are performed within an interrupt, and how

system integrator to make the trade-offs

**4.1.22 [RS\_BRF\_01152] AUTOSAR shall support limited dynamic** 

*Use Case:* In case of a CAN interrupt, the complete data handling can be done in the

before all BSW modules and all parts of the RTE are initialized

and if some software components only run in specific situations, not initializing the BSW parts which are exclusively used by the latter software components may significantly reduce power consumption. Also, system start up time for the other software components is reduced, allowing faster

the alarm fires, the CAN bus initialization needs to be performed to inform

many actions are assigned to a decoupled task, cannot be done in general. It very much depends on the requirements on response time to external events and the overall system load. AUTOSAR therefore needs to allow the

interrupt. With respect to runtime, this is the most efficient solution. However, as a result, other interrupts will be blocked out longer, increasing interrupt response time. As an alternative, data can be passed on to an asynchronous running task, and data handling can be performed there. However, this will

need additional run time and maybe more intermediate storage

as the configuration changes have been part of the overall set of

configuration options used to generate the BSW module. To be able to do

**started before all BSW modules are initialized**

reaction

the rest of the system

this, AUTOSAR shall clearly define for each BSW module to which extent

reconfiguration is necessary to adapt to changing environment. To keep the system static, all possible configuration modification have to be present in

reconfiguration may take place

the generated BSW module code

**4.1.23 [RS\_BRF\_00206] AUTOSAR shall support multi-core MCUs**

- Support sharing of peripherals

*Use Case:* High performance computing applications (e. g. signal processing

*Description:* AUTOSAR shall support to use multi-core MCUs with only one common binary managing one or more of the MCU cores *Rationale:* Having one common binary for a multi-core MCU has the following benefits - Enable efficient parallelization of functions

- Upward and downward scalability in number of cores

**4.1.24 [RS\_BRF\_01160] AUTOSAR shall support BSW distribution on multi-**

*Description:* AUTOSAR shall define rules how BSW modules can be distributed to cores

*Rationale:* Usage of multi-core MCUs will only result in optimal performance gains if as

*Use Case:* Run one communication bus on one core and another communication bus

give adequate configuration support

several cores in parallel

- Support migration of strongly integrated single applications from single to

Integration of formerly separated applications into one multi-core ECU

in multi-core MCUs, including rules to allow the BSW modules to run on

However, the requirements on certain modules – e. g. a centralized buffering for diagnostic data – does not always allow this. Therefore, AUTOSAR needs to establish rules to allow for the maximum possible performance, and

much BSW as possible is run locally on the same core as the caller.

on another core, but still support a gateway between the buses

*Use Case:* Change bus communication speed

multi-core

applications)

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

**core MCUs**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋ (RS\_Main\_00100)

⌋ (RS\_Main\_00435)

⌈

⌋ () // RS\_Main\_00360

⌈

*Rationale:* Although AUTOSAR is a statically configured system, a certain amount of

18 of 82 Document ID 294: AUTOSAR\_RS\_Features - AUTOSAR confidential -

**4.1.25 [RS\_BRF\_01168] AUTOSAR BSW and RTE shall support MCUs with** 

important parts of safety concepts. They are available from different vendors and used in automotive environment. Therefore, they need to be supported

Components) of different ASIL level on the same ECU it is necessary to make sure that an application cannot illegally overwrite memory of other

*Description:* AUTOSAR BSW and RTE shall support MCUs which offer memory protection which catches illegal write accesses *Rationale:* MCUs which support memory protection are one possibility to implement

*Use Case:* To combine functionality of several applications (represented by Software

**4.1.26 [RS\_BRF\_00057] AUTOSAR shall define a memory mapping** 

*Description:* AUTOSAR shall define a memory mapping mechanism which allows collecting

*Rationale:* Use special micro-controller properties like fast and slow memory areas,

*Use Case:* Collect all data of an OSApplication and protect it with memory protection

**4.1.27 [RS\_BRF\_01176] The RTE shall be the only interfacing layer between** 

*Description:* In the AUTOSAR Layered Software Architecture, the RTE shall be the only

*Rationale:* Installing a clear borderline between application and BSW, and centralizing

the specific properties of an ECU BSW *Use Case:* Mapping of port names to function calls inside the BSW with the correct

interfacing layer between software components and the BSW

The I/O Hardware Abstraction and Complex Drivers interface to software components like software components, thus the RTE is still the only

the necessary adaptations from the not-yet-mapped software components to

memory protection capabilities, etc.

interfacing layer to the BSW

data contributions of application software and Basic Software in separate

**memory write protection**

by AUTOSAR

application(s)

memory segments

hardware support

**software components and the BSW**

Note:

parameters

⌋ (RS\_Main\_00010, RS\_Main\_00435, RS\_Main\_00100)

⌋ (RS\_Main\_00010, RS\_Main\_00435, RS\_Main\_00100)

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* --

**mechanism**

⌈

⌈

⌈

19 of 82 Document ID 294: AUTOSAR\_RS\_Features - AUTOSAR confidential -

*Supporting Material:* --

**degradation**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋ (RS\_Main\_00400)

⌋ (RS\_Main\_00060)

⌈

⌈

20 of 82 Document ID 294: AUTOSAR\_RS\_Features - AUTOSAR confidential -

**4.1.28 [RS\_BRF\_01184] AUTOSAR shall support different methods of** 

*Description:* AUTOSAR shall support different standardized methods to degrade the functionality of an AUTOSAR system

reason is to save energy

no activity is going on

RTE and the BSW

from all cores etc.

⌋ (RS\_Main\_00460, RS\_Main\_00420, RS\_Main\_00200)

*Use Case:* Partial Networking, Pretended Networking, ECU Degradation

**4.1.29 [RS\_BRF\_01192] AUTOSAR shall document all architectural constraints which exist to use the RTE and the BSW**

*Description:* AUTOSAR shall document all architectural constraints which exist to use the

documented to avoid usage of AUTOSAR where it is not suitable

constraint that for multi-core systems it is necessary to access all memory

*Rationale:* AUTOSAR is specified with clear use-cases in mind. This needs to be

*Use Case:* Constraint that AUTOSAR is designed for 16bit processors upwards,

*Rationale:* Depending on specific states of an ECU or of a complete system, either the

full functionality cannot be available any more (example: hardware problem) or need not be available any more (example: parked car). AUTOSAR must support system and ECU degradation to properly react to such states. Main

Shut off complete buses (network management), remove nodes from buses to save power (partial networking, pretended networking), halt ECUs while

<span id="page-20-0"></span>**4.2 Operating System**

**OSEK OS**

*Type:* Valid

*Dependencies:* --

⌋ (RS\_Main\_00100, RS\_Main\_00420)

**regularly**

*Type:* Valid

*Dependencies:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋ (RS\_Main\_00100)

⌋ (RS\_Main\_00100)

⌈

⌈

⌈

21 of 82 Document ID 294: AUTOSAR\_RS\_Features - AUTOSAR confidential -

**4.2.1 [RS\_BRF\_01200] AUTOSAR OS shall be backwards compatible to** 

*Description:* AUTOSAR OS shall be backwards compatible to ISO 17356-3 (OSEK). This

*Rationale:* OSEK OS is an established standard in the automotive industry and in use

**4.2.2 [RS\_BRF\_01208] AUTOSAR OS shall support to start lists of tasks** 

*Description:* AUTOSAR OS shall support to start tasks based on a static list which

*Use Case:* Periodic systems which do not consist of one task, but a sequence of tasks

*Rationale:* This is the typical way strictly timed systems are implemented

**4.2.3 [RS\_BRF\_01216] AUTOSAR OS shall support to synchronize** 

*Description:* AUTOSAR shall offer interfaces to synchronize ScheduleTables to outside

*Rationale:* If the time source which governs the ScheduleTable is not available to the

*Supporting Material:* Note: such static lists are called ScheduleTables

**ScheduleTables to an outside time source**

time values

outside time source

*Use Case:* Synchronize ScheduleTables to the FlexRay bus time

*Use Case:* OSEK OS was an important factor in migration to AUTOSAR

separate features

AUTOSAR

*Supporting Material:* Specification of OSEK (ISO 17356-3)

value

means, that all functionality of OSEK OS can be found in AUTOSAR OS. It also means that only extensions to OSEK OS need to be specified as

and proven in a large number of ECUs. Therefore, it shall be reused for

describes in which order the tasks shall be activated, and at which counter

with need to be started constantly, either based on timing, or on angle values

OS, it must be possible to run the ScheduleTable on a local time source, and offer interfaces to actively resynchronize the ScheduleTable based on the

**4.2.4 [RS\_BRF\_01232] AUTOSAR OS shall support isolation and protection** 

*Description:* AUTOSAR OS shall support to organize all objects handled by the OS such

*Rationale:* This is a pre-requirement to install protection mechanisms for higher level

**4.2.5 [RS\_BRF\_01234] AUTOSAR OS shall support isolation and protection** 

*Description:* AUTOSAR OS shall support to organize BSW modules into different

between ASIL and QM modules

modules)

OSApplications

OSApplications

**between OSApplications**

*Rationale:* Often ECUs have to fulfill extended safety requirements. In order to reuse

*Use Case:* Mixed critical ECUs which run QM and ASIL software (applications and BSW

**4.2.6 [RS\_BRF\_01240] AUTOSAR OS shall support communication** 

*Rationale:* With OSApplications protected against each other, and in multi-core

*Use Case:* When a port is established between Software Components in different

hardware memory protection.

BSW and Software Components

*Use Case:* Usage of memory protection properties of microcontrollers to catch

assigned to different OSApplications

done outside the OS

that they can be assigned to different entities (OSApplications) and that access between OSApplications is restricted. This includes usage of

Note: Assignment of Software Components to OSApplications needs to be

erroneous write access of software components or between BSW modules

OSApplications. AUTOSAR shall define rules how BSW modules can be distributed to multiple OSApplications in order to support safety systems

existing BSW module implementations a separation of BSW modules with extended requirements (ASIL) from the modules with standard quality (QM) requirements is needed. This allows isolation and avoids interference

**of application software and BSW**

⌈

⌈

⌈

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋ (RS\_Main\_00010, RS\_Main\_00100)

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋ (RS\_Main\_00010, RS\_Main\_00490)

*Type:* Valid

*Dependencies:* --

**between BSW modules**

22 of 82 Document ID 294: AUTOSAR\_RS\_Features - AUTOSAR confidential -

*Description:* AUTOSAR shall offer a communication mechanism to transfer data between

systems, the OS needs to offer functionality to transport data between

OSApplications, the RTE needs to use this functionality to transport port data

**4.2.7 [RS\_BRF\_01248] AUTOSAR OS shall support to terminate and restart** 

*Rationale:* If an OSApplication encounters an error, the error strategy of the ECU needs

**4.2.8 [RS\_BRF\_01256] AUTOSAR OS shall offer support to switch off cores**

*Description:* If configured and supported by hardware, AUTOSAR OS shall support to switch off cores if no task or interrupt is ready to run *Rationale:* A core does not need to run if there is no activity going on. This is detected

**4.2.9 [RS\_BRF\_01264] AUTOSAR OS shall support multi-core deadlock** 

*Description:* AUTOSAR shall support multi-core deadlock free mutual exclusion which is safe against multiple nested usage across cores

*Rationale:* In a multi-core system a mutual exclusion mechanism is needed to

exclusion mechanism shall be deadlock free

switching off the core will save energy

to decide if this OSApplication can be permitted to continue working, and eventually terminate or terminate and restart the OSApplication. The OS

inside the OS when the OS goes into the internal idle state. At this point,

synchronize different cores. In order to keep system integrity, this mutual

*Description:* AUTOSAR OS shall support to terminate and – if wanted - restart

needs to offer the necessary functionality *Use Case:* Memory protection error in an OSApplication which cannot be salvaged without terminating the OSApplication

OSApplications

*Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋ (RS\_Main\_00010, RS\_Main\_00100)

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋ (RS\_Main\_00100)

⌋ (RS\_Main\_00100)

*Use Case:* Energy saving

**free mutual exclusion**

*Use Case:* Concurrent access to DEM fault memory

⌈

⌈

⌈

⌋ (RS\_Main\_00010, RS\_Main\_00100)

**OSApplications**

23 of 82 Document ID 294: AUTOSAR\_RS\_Features - AUTOSAR confidential -

**4.2.10 [RS\_BRF\_01272] AUTOSAR OS shall offer functionality to allow** 

*Description:* AUTOSAR OS shall offer functionality to allow Software Components time

*Rationale:* Time can anyway be used by the OS to schedule tasks (see OSEK

measurement, that is measure the time between two specific calls to the OS

specification). This gives an easy means to Software Components to measure time and such the behavior of the Software Component

**Software Components time measurement**

⌈

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

⌋ (RS\_Main\_00100)

24 of 82 Document ID 294: AUTOSAR\_RS\_Features - AUTOSAR confidential -

<span id="page-24-0"></span>**4.3 Runtime Environment (RTE)**

of ports

a different ECU

addressee

**and BSW**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

**the addressee**

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

⌋ (RS\_Main\_00140, RS\_Main\_00060)

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

⌋ (RS\_Main\_00060)

⌋ (RS\_Main\_00060)

⌈

⌈

⌈

**4.3.1 [RS\_BRF\_01280] AUTOSAR RTE shall offer the external interfaces** 

*Description:* The RTE shall architecturally separate the Software Components from the

**4.3.2 [RS\_BRF\_01288] AUTOSAR RTE interfaces shall be independent of** 

*Description:* The RTE shall offer generic interfaces which are independent of the fact if

*Rationale:* Necessary to allow Software Components to be retargeted to different ECUs

**4.3.3 [RS\_BRF\_01296] AUTOSAR RTE shall support and handle single and** 

*Description:* The RTE shall offer generic interfaces which support single and multiple

*Rationale:* Addressees (Software Components, BSW) are written without knowing if the

**multiple instantiation of Software Components**

the addressed entity is the BSW, if the addressed entity is a Software Component on the same core of the ECU, a different core of the ECU, or on

instantiation of Software Components and which are transparent for the

originator is instantiated. As a consequence, the originating Software Component has to take into account multiple instantiation. The RTE has to

handle the instantiation and hide it from the Basic Software

*Rationale:* Encapsulation of Software Components from their environment *Use Case:* Integrate Software Components in different hardware architectures

**between Software Components and between Software Components** 

rest of the system by offering all interfaces to Software Components located on the same ECU. These interfaces are necessary to connect ports between Software Components and between Software Components and BSW. This type of interface is called 'AUTOSAR interface' and encompasses all types

25 of 82 Document ID 294: AUTOSAR\_RS\_Features - AUTOSAR confidential -

communication including support of queuing and non-queuing strategies on

**4.3.4 [RS\_BRF\_01304] AUTOSAR RTE shall support broadcast** 

*Description:* AUTOSAR RTE shall support data broadcast (sender/receiver)

*Use Case:* The same data can be used by different Software Components

**4.3.5 [RS\_BRF\_01312] AUTOSAR RTE shall support procedure-call** 

*Description:* AUTOSAR RTE shall support calling of subroutines (client/server call,

**4.3.6 [RS\_BRF\_01316] AUTOSAR RTE shall support data transformation** 

Software Components for the data they send or receive

communication between Software in a way which is transparent for the

Extend the data with checksums which are created at the sender's and

*Description:* AUTOSAR RTE shall support data transformation transparent to the

*Use Case:* Serialize complex data which are sent over a communication bus and de-

*Rationale:* Modification or extension of data is often necessary within the

serialized them at the receiver's RTE

checked at the receiver's side RTE

including remote procedure calls)

*Use Case:* Call of system services like NVRAM manager services

*Rationale:* Requesting synchronous functionality or data

**transparent to the Software Components**

Software Components

**4.3.7 [RS\_BRF\_01317] AUTOSAR shall support SOME/IP**

the receiver side

*Rationale:* Support 1:n communication

**communication**

**communication**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

⌋(RS\_Main\_00060)

⌋ (RS\_Main\_00060)

⌋ (RS\_Main\_00060)

⌈

⌈

⌈

⌈

26 of 82 Document ID 294: AUTOSAR\_RS\_Features - AUTOSAR confidential -

*Description:* AUTOSAR shall support SOME/IP as a standardized serialization and RPC

protocol for large data provides advantages

Inter-ECU Client/Server communication

**4.3.8 [RS\_BRF\_01320] AUTOSAR RTE shall schedule SWC and BSW** 

*Description:* The RTE shall support scheduling of executable entities (runnable entities) defined inside Software Components and the BSW

*Rationale:* The runnable entities which need to be run based on certain events within

*Use Case:* Start all runnable entities which shall be scheduled in a certain period to one OS task and execute them in a defined order

*Description:* The RTE shall support a set of events which can be used to start executable

*Rationale:* Executable entities do need a reason to be run, in the simplest case a

*Use Case:* Start executable entities because of periodic events, because data has arrived, because an error has occurred etc.

entities, and offer the software components and BSW the necessary

periodic trigger. This needs to be organized and handled by the RTE

Note: The offered events shall be based on current automotive requirements

the term 'runnables' is used for both

**4.3.9 [RS\_BRF\_01328] AUTOSAR RTE shall support scheduling of** 

application needs

**executable entities on defined events**

interfaces.

**runnables inside tasks**

Ethernet is used mainly for the transmission of large data, a specialized

Note: in case of Software Components the executable entities are called 'runnables', in case of the BSW 'main function'. To shorten the description,

the system need to be mapped to OS objects and started according to the

protocol for inter-ECU communication *Rationale:* SOME/IP is a serialization and RPC protocol designed for Ethernet. As

*Use Case:* Inter-ECU Sender/Receiver communication.

*Dependencies:* -- *Supporting Material:* --

**modules**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋ (RS\_Main\_00060)

⌋ (RS\_Main\_00060)

⌋(RS\_Main\_00430)

⌈

⌈

⌈

27 of 82 Document ID 294: AUTOSAR\_RS\_Features - AUTOSAR confidential -

**4.3.10 [RS\_BRF\_01336] AUTOSAR RTE shall only run software component** 

*Description:* If RTE is called by the BSW inside an interrupt, it shall not pass the interrupt

*Rationale:* Software components have to be independent of specific hardware. They

**4.3.11 [RS\_BRF\_01344] AUTOSAR RTE shall support Software Component** 

*Description:* The RTE shall support Software Component global data for each instance of

between runnables of the same Software Component

*Rationale:* Global data which is used by several independent runnables cannot be

*Use Case:* Store received input data in a local storage which can be read to be processed later by other runnables

**4.3.12 [RS\_BRF\_01352] AUTOSAR RTE shall offer direct read/write data** 

*Description:* For Sender-Receiver communication and internal variables, the RTE shall

*Rationale:* There are different strategies to work on data: either to have a complete data

writing data. AUTOSAR needs to support both strategies

**and post-write data after the runnable returns**

**access, and alternatively pre-read data before a runnable is called** 

concurrent access

on to the software component, but instead memorize actions to be initiated based on the interrupt, and perform these actions outside the interrupt in a

cannot be implemented such that parts of it may be run in interrupt and handle the resulting restrictions (interrupt lock timing requirements etc.).

a Software Component and offer all necessary interfaces to access such data; including the necessary implicit protection mechanisms against

assumed to be ECU global, because the Software Components do not know which of them are mapped to the same ECU. However, not all data is local to one runnable. Therefore, the RTE needs to support data which is shared

offer read or write data accesses which have immediate effect during the ongoing execution of the runnable and read or write data accesses which

set at start of a runnable, or to get data when needed. The same is true for

pre-read or post-write the data at the execution of the runnable. Note: this is called implicit and explicit data communication

Therefore, the RTE needs to decouple BSW and application

*Type:* Valid

*Use Case:* -- *Dependencies:* --

**global data**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

⌋ (RS\_Main\_00060)

⌋ (RS\_Main\_00060)

*Supporting Material:* ⌋ (RS\_Main\_00060)

⌈

⌈

task

28 of 82 Document ID 294: AUTOSAR\_RS\_Features - AUTOSAR confidential -

**4.3.13 [RS\_BRF\_01360] AUTOSAR RTE shall support explicit protection** 

*Description:* The RTE shall support explicit protection mechanisms against concurrent

*Rationale:* Whereas protection mechanisms are implicitly done for internal variables,

*Use Case:* Protect a non-reentrant subroutine against concurrent access. Protect a list of internal variables against concurrent access

**4.3.14 [RS\_BRF\_01368] AUTOSAR RTE shall support calibration data**

*Rationale:* Calibration data is a standard means in automotive industry to adapt applications to environmental conditions *Use Case:* Adapt motor management to the characteristics of a specific engine

Software Components

**and conversion of port data elements**

RTE

elements, if configured

*Description:* The RTE shall support calibration data and offer the necessary interfaces to

**4.3.15 [RS\_BRF\_01376] AUTOSAR RTE shall support automatic re-scaling** 

*Description:* The RTE shall support automatic re-scaling and conversion of port data

*Rationale:* Software Components may use different ranges or scaling to represent data.

*Use Case:* Temperatures in Celsius and Fahrenheit, different ranges like temperatures represented with base -40 Celsius or -50 Celsius etc.

When they are created, it is not known to Software Components with which other Software Components they interact, and what scaling/representation they choose. Re-scaling therefore needs to be done automatically in the

access which can be used by Software Components and BSW

this is not sufficient if other use cases than internal variables are involved

**mechanisms against concurrent access**

⌈

⌈

⌈

⌈

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

**checks of data**

⌋ (RS\_Main\_00060)

⌋ (RS\_Main\_00060)

⌋ (RS\_Main\_00060)

29 of 82 Document ID 294: AUTOSAR\_RS\_Features - AUTOSAR confidential -

**4.3.16 [RS\_BRF\_01384] AUTOSAR RTE shall support automatic range** 

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

⌋ (RS\_Main\_00060)

**implementation**

⌋ (RS\_Main\_00060)

⌈

⌈

*Description:* The RTE shall support automatic range checks of data, if configured

*Use Case:* Especially if re-scaling of data is in place, the check of data on valid range is

RTE for the purpose of testing or rapid prototyping *Rationale:* To support the integration on a standard AUTOSAR software of different implementations of bypass tools and software *Use Case:* A Rapid Prototyping tool/software vendor provides an implementation that

**4.3.18 [RS\_BRF\_01393] AUTOSAR RTE shall support a bypass selectable** 

*Description:* AUTOSAR RTE shall support bypass selectable after generation of an ECU

*Rationale:* This allows establishing a bypass without requiring neither access to the

*Use Case:* A bypass user extends the functionality of a power-train ECU to perform experimental validation of new algorithms

run-time enable/disable of the bypass

A bypass consists of directly reading/modifying/writing data managed by the

can be integrated on a standard RTE. A Tier 1 supplier integrates the Rapid Prototyping software in an AUTOSAR ECU. The Rapid Prototyping tool is used by an OEM on the ECU provided by the Tier 1 supplier to evaluate/test

ECU software source nor to the tools to rebuild the ECU software. This supports the requirements of established Tier1/OEM rapid prototyping

"selectable" can include both whether or not a signal is bypassed as well as

In order to support experimental development with the ECU image

*Rationale:* Detect range violation of data and react properly

crucial for a working system

**4.3.17 [RS\_BRF\_01392] AUTOSAR RTE shall support a bypass** 

*Description:* AUTOSAR shall provide support for implementation of bypass

new control algorithms

**after generation of an ECU image**

image.

workflows.

RTE generator

*Dependencies:* MC Support Data,

*Supporting Material:* --

⌋ (RS\_Main\_00060)

30 of 82 Document ID 294: AUTOSAR\_RS\_Features - AUTOSAR confidential -

**4.3.19 [RS\_BRF\_01394] AUTOSAR shall support a memory interface for** 

*Description:* AUTOSAR shall support a well-defined memory interface for RTE-managed

*Rationale:* A well-defined memory interface for RTE managed buffers supports the use

**4.3.20 [RS\_BRF\_01395] AUTOSAR shall support synchronization points for** 

*Rationale:* A synchronization point defines where bypass data is sampled (read) and

ready for reading when the stimulation occurs.

*Use Case:* The RTE generator incorporates existing service points within generated

**4.3.21 [RS\_BRF\_01400] AUTOSAR RTE shall offer configurable test hooks**

*Description:* For testing, the RTE shall offer configurable hooks which allow to be informed about actions taken inside the RTE *Rationale:* For testing and debugging, it needs to be possible to follow-up the actions of

*Use Case:* Debugging of BSW and of Software Components, time measurement

processing by Rapid Prototyping tools

stimulated (written). The action of sampling may trigger the Rapid Prototyping system to perform the bypass (possibly involving the

communication of the sampled data to an external system for computation)

A synchronization point for Rapid Prototyping is termed a service point.

code or automatically adds them to generated code. In the latter case the added service points are described in generated ARXML to permit their

*Description:* AUTOSAR shall support synchronization points for buffer access

*Use Case:* An RTE API uses data modified by a post-build Rapid Prototyping tool rather than the original API parameter

of Rapid Prototyping tools by providing a consistent code generation strategy

**RTE-managed buffer access**

buffer access

RTE generator

*Type:* Valid

*Supporting Material:* --

⌋ (RS\_Main\_00060)

*Dependencies:* MC Support Data,

**buffer access**

*Dependencies:* MC Support Data,

*Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋ (RS\_Main\_00060)

⌋ (RS\_Main\_00060)

⌈

RTE generator

the RTE

*Type:* Draft

⌈

⌈

31 of 82 Document ID 294: AUTOSAR\_RS\_Features - AUTOSAR confidential -

<span id="page-31-0"></span>**4.4 Services**

*Type:* Valid

*Use Case:* Time service

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋ (RS\_Main\_00440, RS\_Main\_00150)

**services**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋ (RS\_Main\_00430)

⌋ (RS\_Main\_00400)

⌈

⌈

⌈

32 of 82 Document ID 294: AUTOSAR\_RS\_Features - AUTOSAR confidential -

**4.4.1 [RS\_BRF\_01408] AUTOSAR shall provide a service layer that is**

*Description:* General management functionality shall be provided in the services layer of

*Rationale:* Management functionality must be available to all modules and layers of the

**4.4.2 [RS\_BRF\_01416] AUTOSAR services shall support standardized** 

*Description:* The NV-memory service shall be the main interface to make persistent

*Rationale:* Portability of software components needs flexible assignment of available

**4.4.3 [RS\_BRF\_01424] AUTOSAR services shall support communication** 

*Description:* AUTOSAR shall support communication services that provide a unified

the architecture. These services are standardized interfaces which are mostly MCU and hardware independent. If applicable, they are made accessible to the application via the RTE as standardized AUTOSAR interfaces. In this case the interface to the basic software is called a system

application data available to application software and Basic Software

memory to different memory areas and/or memory hardware

Modules. This includes read, write and erase access. The provided interface shall allow concurrent access and shall be independent from the underlying

protocol and hardware independent interface of the communication stack to

**accessible from each basic software layer**

service

system

**handling of non-volatile memory data**

hardware

the RTE

*Use Case:* Diagnostic communication services, COM

*Rationale:* Hide protocol and message properties from application

*Use Case:* Providing configuration data to application software

**4.4.4 [RS\_BRF\_01432] AUTOSAR services shall support system time** 

*Description:* AUTOSAR shall provide time services for applications and Basic Software

**4.4.5 [RS\_BRF\_01440] AUTOSAR services shall support system diagnostic**

*Description:* AUTOSAR shall provide basic diagnostic services for applications and Basic

**4.4.6 [RS\_BRF\_01448] AUTOSAR services shall support mode and state** 

*Description:* AUTOSAR shall provide basic mode and state management services for applications and Basic Software modules

*Use Case:* Management of ECU States and Basic Software Modes, management of communication modes, network management

**4.4.7 [RS\_BRF\_01456] AUTOSAR services shall provide system wide** 

*Description:* AUTOSAR shall provide unified cryptographic service interfaces for

*Rationale:* Provide global basic error management and handling functionality *Use Case:* Diagnostic error management, function inhibition management

services are mostly MCU and hardware independent

*Use Case:* Time service for high precision local time measurement, providing

modules. Time services shall provide measurement of time in physical units

Software modules to detect or report errors and react on fault modes. These

synchronized time base, e. g. originating from FlexRay or TTCAN

**services**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋ (RS\_Main\_00435, RS\_Main\_00150)

**functionality**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋ (RS\_Main\_00260, RS\_Main\_00011)

**management**

*Rationale:* Basic system management functionality

**cryptographic functionality**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

⌋ (RS\_Main\_00460)

*Rationale:* Provide basic system time information

⌈

⌈

⌈

⌈

33 of 82 Document ID 294: AUTOSAR\_RS\_Features - AUTOSAR confidential -

independent from specific cryptographic algorithms

applications. These interfaces allow for basic operation of e. g. encryption, hash computation, key exchange … The cryptographic services are

*Rationale:* Provide unified encryption functionality to software applications

**4.4.8 [RS\_BRF\_01464] AUTOSAR services shall support standardized** 

*Description:* The watchdog service shall be the main interface to supervise timing

hardware resources *Use Case:* Detect end-less looping software components

*Rationale:* Portability of software components needs flexible assignment of available

**4.4.9 [RS\_BRF\_01468] AUTOSAR services shall support time services for** 

*Description:* AUTOSAR shall provide time services for applications and Basic Software

*Rationale:* Provide hardware based global timers which can be used in all software

*Use Case:* Time measurement, timeout supervision, busy waiting

modules. Time services shall provide measurement of time spans

behavior of application software. The provided interface shall allow concurrent access and shall be independent from the underlying hardware

*Use Case:* Crypto service manager

**handling of watchdogs**

**relative time measurement**

layers

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋ (RS\_Main\_00130, RS\_Main\_00100)

⌋ (RS\_Main\_00011)

⌋ (RS\_Main\_00170)

⌈

⌈

34 of 82 Document ID 294: AUTOSAR\_RS\_Features - AUTOSAR confidential -

<span id="page-34-0"></span>**4.5 Mode Management**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

**an ECU to sleep**

*Type:* Valid

⌋ (RS\_Main\_00460)

⌋ (RS\_Main\_00460)

⌈

⌈

⌈

**4.5.1 [RS\_BRF\_01472] AUTOSAR shall support modes**

*Description:* AUTOSAR RTE and BSW shall support a mode management which offers

*Use Case:* Different stages of system start-up. Switching of LIN schedule tables. Setting the application in a limp-home state based on errors.

**4.5.2 [RS\_BRF\_01480] AUTOSAR shall support software component local** 

*Description:* AUTOSAR shall support different scopes of modes: software component

*Rationale:* As modes are a means to indicate different states of software, the involved

*Use Case:* Software component local: setting the application in a limp-home state based

ECU global: Different stages of system start-up.

**4.5.3 [RS\_BRF\_01488] AUTOSAR RTE and BSW shall support standardized modes for ECU start up, ECU shut down with restart, and for putting** 

*Rationale:* Modes are a means to indicate different states of software. BSW and

changes in a standardized way.

**modes, ECU global modes, and system wide modes**

local, ECU global, and system wide

System wide: act on low battery

supported.

on a detected fault

the BSW and RTE

and where the mode users can react on a mode change

modes which can be requested (mode user) and switched (mode manager),

Software Components need to be able to set modes, and to react on mode

entities interested in the specific mode may be one software component, several software components (on the same ECU, or on different ECUs), or BSW and software components. All these different scopes need to be

down with restart, and putting an ECU to sleep. This includes description of the activities which need to take place when such a mode is reached

defined and coordinated by software components, they need to be offered by

components may not have reached the state. The actions which need to be

to set an ECU to sleep (request the SLEEP mode), other software

35 of 82 Document ID 294: AUTOSAR\_RS\_Features - AUTOSAR confidential -

*Description:* AUTOSAR shall support standardized modes for ECU start up, ECU shut

*Rationale:* As these states of an ECU are central and therefore cannot be individually

*Use Case:* While one software component may currently be mainly idle and thus willing

performed if an ECU goes e. g. in SLEEP mode need to be standardized

the ECU to be moved out of the SLEEP mode. The mode management shall

memory checksum, and based on the checksum check when returning from

handling of communication buses. Management has to take into account the application and Basic Software communication needs and the bus hardware

memory may have become invalid. This needs to be checked to detect

and clearly documented

**4.5.4 [RS\_BRF\_01496] AUTOSAR shall standardize how events which** 

*Description:* In case an ECU is set in SLEEP mode, different external sources can cause

*Rationale:* Individual handling will complicate the system and harm extendibility of

*Use Case:* Handle a CAN wake up and a wake up caused by a timer interrupt similar

**4.5.5 [RS\_BRF\_01504] AUTOSAR shall handle memory corruption resulting** 

*Description:* In case an ECU is set in SLEEP mode, the mode management shall create a

SLEEP if the memory content is still valid *Rationale:* The time an ECU is in the state SLEEP is not limited. As a result, the

memory errors, and take necessary action *Use Case:* Do not continue with normal operation in case of memory failure during

**4.5.6 [RS\_BRF\_01512] AUTOSAR mode management shall support standardized modes for handling of communication buses**

*Description:* AUTOSAR mode management shall support standardized modes for

sleep, but restart the ECU instead

handle these different external sources in a standardized way.

**move an ECU out of the SLEEP mode are handled**

This includes e. g.: - Engine Off Time

AUTOSAR

- Battery Charge Monitoring - HVAC Auxiliary Engine heater - Security/Theft monitoring

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

⌋ (RS\_Main\_00460)

**from ECU sleep**

⌋ (RS\_Main\_00460)

⌈

⌈

⌋ (RS\_Main\_00460)

⌈

36 of 82 Document ID 294: AUTOSAR\_RS\_Features - AUTOSAR confidential -

state/availability

**runnable management on a mode switch**

or leaving a mode

**based on the evaluation of configured rules**

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

**ECUs**

⌋ (RS\_Main\_00460)

⌋ (RS\_Main\_00460)

⌋ (RS\_Main\_00460)

⌈

⌈

⌈

*Rationale:* Communication buses are shared objects between application and Basic

*Use Case:* While one software component may currently not need communication on a

provide the capability to switch off buses

**4.5.7 [RS\_BRF\_01520] AUTOSAR RTE shall automatically adapt the** 

*Description:* The RTE shall, defined by configuration, automatically adapt the

*Rationale:* Processing needs may change when a mode switch signals a different state.

*Use Case:* When changing in a limp-home state, do not restart runnables which depend

which depend on restricted hardware functionality

**4.5.8 [RS\_BRF\_01528] AUTOSAR mode management shall perform actions** 

*Description:* AUTOSAR mode management shall offer to configure rules and evaluate

*Rationale:* Besides ECU global modes like STARTUP, modes are user defined. The

Software (e. g. diagnostic) and need to be centrally managed in order to

specific bus channel but access is still request by diagnostic communication. In this case the mode management is not allowed to put the bus to sleep

management of runnables on a mode switch: it shall set events which start runnables to active or passive, and start configured runnables when entering

The RTE shall then adapt the scheduling of runnables accordingly.

on full availability of all hardware resources, and start runnables instead

them during runtime. Based on the result, it shall be possible to execute configurable actions, including the ability to switch a mode. This shall be a generic functionality which can be tailored to application and Basic Software

BSW and RTE can therefore not define rules or actions, but needs to offer a highly configurable method to define rules and actions as result of the rules

needs. All restrictions with respect to actions need to be documented

37 of 82 Document ID 294: AUTOSAR\_RS\_Features - AUTOSAR confidential -

**management shall forward ECU local mode requests to all involved** 

**4.5.9 [RS\_BRF\_01536] For system wide modes, AUTOSAR mode** 

*Description:* For system wide modes, In case of a mode requests which originates on one

*Rationale:* Necessary to support system global modes

*Use Case:* Distributing information if Ignition is on or off between ECUs

ECU, but where the mode users are spread over several ECUs, AUTOSAR mode management shall forward such a mode request to all involved ECUs

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋ (RS\_Main\_00460)

38 of 82 Document ID 294: AUTOSAR\_RS\_Features - AUTOSAR confidential -

**4.6.1 [RS\_BRF\_01544] AUTOSAR communication shall define transmission** 

*Description:* AUTOSAR communication shall define the way how communication data is

*Use Case:* Exchange of data within the vehicle network or within an ECU internally

**4.6.2 [RS\_BRF\_01552] AUTOSAR communication shall separate bus independent functionality from bus dependent functionality**

bus dependent functionality

*Use Case:* Filling data into entities which are later transferred etc.

**signals into transferrable protocol data units**

communication bus (I-PDUs)

*Description:* AUTOSAR communication shall separate bus independent functionality from

*Rationale:* As many modules as possible shall be re-usable for all buses. This reduces

bus independent entry to the communication stack

**4.6.3 [RS\_BRF\_01560] AUTOSAR communication shall support mapping of** 

*Description:* AUTOSAR communication shall handle the mapping of (application) data

*Rationale:* Format and size of signals do often not fit to the properties of a bus. Data

and on the receiver side handled accordingly *Use Case:* Store a Boolean value in an IPDU as an 1-bit-value, which in the function interface is passed as an integer value

implementation effort and supports modularization. Additionally, the RTE should not need to cope with bus specifica and therefore needs to have a

types (signals) into data entities which are suitable to be transferred on the

(signals) needs to be combined or even chopped into parts before transfer

transformed into a data reception

handled, how data is transmitted, and how an indication of data is

<span id="page-38-0"></span>**4.6 Communication via Bus**

*Rationale:* Exchange of data

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋ (RS\_Main\_00430)

⌋ (RS\_Main\_00430)

⌋ (RS\_Main\_00430)

⌈

⌈

⌈

**and reception of communication data**

39 of 82 Document ID 294: AUTOSAR\_RS\_Features - AUTOSAR confidential -

**4.6.4 [RS\_BRF\_01568] AUTOSAR communication stack shall support fixed** 

*Description:* AUTOSAR communication shall support signals of fixed size, and signals of

*Rationale:* Exchange information of fixed and/or dynamic length using an automotive

*Use Case:* Simple boolean value (clam15 on/off) as example for fixed size, data from a

**4.6.5 [RS\_BRF\_01576] AUTOSAR communication shall support a signal** 

*Description:* AUTOSAR communication shall support a signal gateway which receives signals and sends them out again unchanged *Rationale:* The receiver of a signal may reside on a different bus which is connected via

and retransmit it without application involvement *Use Case:* Signal creator on an ECU which is exclusively connected to a CAN bus,

**4.6.6 [RS\_BRF\_01584] AUTOSAR communication shall support an IPDU** 

*Description:* AUTOSAR communication shall support an IPDU gateway which receives IPDUs and directly sends them out again

*Rationale:* Efficient gatewaying of complete protocol data units from one bus to another *Use Case:* Gateway between two CAN buses. It could be used in some cases as an efficient alternative for a signal gateway

a gateway ECU. The BSW on the gateway ECU needs to receive the signal

signal consumer on a FlexRay bus connected via a gateway ECU

dynamic size with an upper limit on size

cluster instrument (often dynamic size)

communications bus

**size and dynamic size signals**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

**gateway**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋ (RS\_Main\_00230, RS\_Main\_00430)

**gateway**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋ (RS\_Main\_00230, RS\_Main\_00430)

*Type:* Valid

⌋ (RS\_Main\_00430)

⌈

⌈

⌈

⌈

40 of 82 Document ID 294: AUTOSAR\_RS\_Features - AUTOSAR confidential -

*Description:* AUTOSAR communication shall offer data transfer on user request, time

**4.6.7 [RS\_BRF\_01592] AUTOSAR communication shall offer data transfer on user request, time based, and requested via the underlying bus**

based, and requested remotely via the underlying bus, or if necessary a

inside LIN. CAN data is mostly scheduled periodically, sometimes on event

On the reception side, data may be polled periodically or received on event.

the bus, or if data reception is expected and does not occur in time, this shall

signal may be smaller than the range representable in the bits. AUTOSAR shall offer the functionality to discard signal data which is outside the allowed

combination of these basic methods

J1939 request management

(user request).

*Dependencies:* -- *Supporting Material:* --

**handling**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋ (RS\_Main\_00011, RS\_Main\_00430)

**signals**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋ (RS\_Main\_00011, RS\_Main\_00430)

*Type:* Valid

**values for signals**

range

⌋ (RS\_Main\_00430)

⌈

⌈

⌈

*Rationale:* Different kind of buses traditionally schedule data transfer differently. These different methods need to be supported by AUTOSAR

**4.6.8 [RS\_BRF\_01600] AUTOSAR communication shall support time-out** 

*Rationale:* If data is transmitted, and the transmission is not acknowledged in time by

*Use Case:* Detect missing signals, especially when data should arrive periodically, which indicates problems on the sending node

**4.6.9 [RS\_BRF\_01608] AUTOSAR communication shall support to filter** 

*Description:* AUTOSAR communication shall support to filter signals such that unchanged and/or implausible data is not forwarded to a receiver *Rationale:* Signals occupy a number of bits in an IPDU. The value range allowed for the

*Use Case:* Discard implausible temperature values and/or filter unchanged data

**4.6.10 [RS\_BRF\_01616] AUTOSAR communication shall support initial** 

*Description:* AUTOSAR communication shall support time-out handling for data transmission and data reception

be detected by the BSW

*Use Case:* Data on LIN is transferred according to the LIN schedule table handled

41 of 82 Document ID 294: AUTOSAR\_RS\_Features - AUTOSAR confidential -

*Description:* AUTOSAR communication shall support initial values for signals

application in a limp-home state

*Use Case:* See rationale

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Use Case:* See rationale

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

⌋ (RS\_Main\_00430)

⌋ (RS\_Main\_00430)

⌋ (RS\_Main\_00430)

⌈

⌈

⌈

*Rationale:* Signals may be read before they are written. To indicate this, an initial value

**4.6.11 [RS\_BRF\_01624] AUTOSAR communication shall support data** 

*Description:* AUTOSAR communication shall support data conversion between big endian and little endian data representation *Rationale:* Different ECUs may have different data representation. As software

> responsible to handle the conversion internally. Note: only big endian and little endian is supported

**4.6.12 [RS\_BRF\_01632] AUTOSAR communication shall support data** 

*Description:* AUTOSAR communication shall support data consistency when sending a

*Rationale:* If a signal group is send out by the application, a modification of an individual

completed. Thus, the transferred values are consistent

configured group of signals

*Use Case:* Consistent values of several signals which depend on each other

**consistency of groups of signals**

**and receive cancelation**

**conversion between big endian and little endian data representation**

may be specified which can be detected by the application. Likely, if data has for some time not arrived in time, the initial value is used by the

components are written hardware independent and are not aware about data representation on the other side of a sender / receiver connection, they cannot handle differences in data representation. AUTOSAR therefore is

signal of a group shall only come into effect after the group update has been

42 of 82 Document ID 294: AUTOSAR\_RS\_Features - AUTOSAR confidential -

*Description:* AUTOSAR communication shall support to cancel transmissions and receptions if they are still in progress

**4.6.13 [RS\_BRF\_01640] AUTOSAR communication shall support transmit** 

*Rationale:* To speed up clean-ups: all pending transmission requests can be cancelled

**4.6.14 [RS\_BRF\_01648] AUTOSAR communication shall support transfer of data sizes larger than the maximum transmission unit of the** 

*Description:* AUTOSAR communication shall support to transfer data sizes which are not

*Rationale:* Applications are written bus independent and cannot take into account

**4.6.15 [RS\_BRF\_01649] AUTOSAR communication shall support** 

transmission of large data

restricted by network packet sizes offered by a specific bus

**communication of large and dynamic data in a dedicated optimized** 

*Description:* AUTOSAR shall provide an additional interaction layer module for efficient

*Rationale:* Provide mechanism for transmission with as little buffering as possible and without the need to consider standard Com features

*Use Case:* Transfer of byte arrays as they are produced by serializers/transformers

**4.6.16 [RS\_BRF\_01656] AUTOSAR communication shall support XCP**

*Description:* AUTOSAR communication shall support XCP as specified by ASAM

*Rationale:* XCP is the most widely used protocol for testing in automotive

restrictions of the bus the data communication is finally mapped to

*Use Case:* Shorten waiting time in case of shutdown

*Use Case:* Transfer more than 8 bytes on the CAN bus

*Dependencies:* -- *Supporting Material:* --

**underlying bus**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

**module**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Use Case:* Testing

*Supporting Material:* XCP specification of ASAM

*Dependencies:* --

⌋ (RS\_Main\_00430)

⌋ (RS\_Main\_00430)

⌋ (RS\_Main\_00430)

⌋ (RS\_Main\_00430)

⌈

⌈

⌈

43 of 82 Document ID 294: AUTOSAR\_RS\_Features - AUTOSAR confidential -

**4.6.17 [RS\_BRF\_01660] AUTOSAR communication shall support distribution and synchronization of a Global Time across different networks**

synchronize and to cascade hierarchically a Global Time across different

track of user requests to use bus communication, and detects if a bus is

*Description:* AUTOSAR communication shall provide mechanisms to distribute, to

networks (CAN / FlexRay and Ethernet)

*Use Case:* Applications that require a synchronized time base in distributed functional

**4.6.18 [RS\_BRF\_01664] AUTOSAR communication shall support a state** 

*Description:* AUTOSAR communication shall support a state management which keeps

communication, which need to be coordinated *Use Case:* Detect for each bus if communication is requested, and inform if the state of

**4.6.19 [RS\_BRF\_01672] AUTOSAR communication state management shall** 

*Description:* AUTOSAR communication state management shall support to restrict and reopen access to buses during runtime *Rationale:* An ECU may be forced to restrict bus access in case of specific internal

*Use Case:* Diagnostic may block bus access for other accessors and only keep it open for diagnostic to satisfy legal requirements

currently not used for communication *Rationale:* Software components have individual needs with respect to bus

a bus changes

**support dynamic bus access limitation**

states

*Rationale:* Provide a network wide Global Time information

units

**management of buses**

⌈

⌈

⌈

⌈

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋ (RS\_Main\_00435, RS\_Main\_00150)

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋ (RS\_Main\_00460, RS\_Main\_00430)

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋ (RS\_Main\_00460, RS\_Main\_00430)

*Type:* Valid

44 of 82 Document ID 294: AUTOSAR\_RS\_Features - AUTOSAR confidential -

**to keep a bus awake, and to be kept awake by a bus**

**4.6.20 [RS\_BRF\_01680] AUTOSAR communication shall support mechanism** 

*Description:* AUTOSAR shall support mechanism to keep the bus awake, thus indicating

*Rationale:* Unless supported otherwise by hardware, a bus can only be put to sleep if all

**4.6.21 [RS\_BRF\_01688] AUTOSAR communication shall support to put** 

*Description:* AUTOSAR network management shall support to put more than one bus

*Rationale:* Buses may be logically linked. In this case, it shall be possible to configure

*Use Case:* Legacy: if a software was written such that it assumed that all nodes reside

**4.6.22 [RS\_BRF\_01696] AUTOSAR communication shall support selective** 

*Rationale:* With special hardware support it is possible to remove a node from a bus

**shutdown of nodes while bus communication is active**

*Description:* AUTOSAR network management shall set a bus to sleep if all

although other nodes still use the bus

that more than one bus act the same with respect to bus sleep

on the same bus, and nodes are now distributes to two buses

communication has internally been stopped even if other bus nodes are still active, if it is possible to do this without interfering with the other nodes

not need the bus any more

synchronously to sleep

*Use Case:* Energy saving: switch off buses

⌋ (RS\_Main\_00420, RS\_Main\_00430, RS\_Main\_00460)

⌋ (RS\_Main\_00420, RS\_Main\_00430, RS\_Main\_00460)

**buses synchronously to sleep**

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Use Case:* Power saving

⌋ (RS\_Main\_00420, RS\_Main\_00430, RS\_Main\_00460)

⌈

⌈

usage of a bus. Likely, AUTOSAR shall support mechanism to be kept awake by the bus, thus indicating usage of a bus by other bus nodes. Note: this functionality is commonly called Network Management

nodes on a bus agree. Therefore, a special bus specific protocol is needed to reach agreement: a node has to indicate if it needs the bus, or if it does

45 of 82 Document ID 294: AUTOSAR\_RS\_Features - AUTOSAR confidential -

**4.7.1 [RS\_BRF\_01704] AUTOSAR communication shall support the CAN** 

*Description:* AUTOSAR communication shall support the CAN communication bus with

**4.7.2 [RS\_BRF\_01712] AUTOSAR communication shall support the** 

*Description:* AUTOSAR communication shall support the CAN communication bus with

*Rationale:* CAN-FD extends the communication capability in a backward compatible

**4.7.3 [RS\_BRF\_01716] AUTOSAR communication shall support to** 

*Description:* AUTOSAR communication shall support aggregation of multiple I-PDUs to

*Rationale:* Mapping multiple PDUs to one PDU reduces bus load by improving usage of

*Use Case:* Efficiently exploit busses with larger frame size and enhanced bandwidth like

bus systems with enhanced bandwidth and larger frame sizes

**aggregate multiple PDUs to one PDU dynamically**

one (Container-) PDU dynamically

CanFD, Ethernet and FlexRay

*Use Case:* Especially for huge data transmissions e.g. device programming or diagnosis

which are extended by software bits in the CAN data part

11 bit CAN identifiers, 29 bit CAN identifiers, and 11 bit CAN identifiers

way. This comprises higher bandwidth and extended size of CAN frame data

the extended payload and the increased payload baud rate improves

<span id="page-45-0"></span>**4.7 Communication buses**

*Type:* Valid

*Use Case:* -- *Dependencies:* --

⌋ (RS\_Main\_00430)

*Supporting Material:* ISO 11898

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋ (RS\_Main\_00430)

⌋ (RS\_Main\_00430)

⌈

⌈

⌈

**communication bus**

*Rationale:* All these methods are in current use

**adaptable speed offered by CAN FD**

load

all CAN-FD extensions

communication speed

46 of 82 Document ID 294: AUTOSAR\_RS\_Features - AUTOSAR confidential -

Diagnostic communication over CAN (ISO15765-2) to support diagnostics as

well as other applications which need to transfer long data blocks

**4.7.4 [RS\_BRF\_01720] AUTOSAR communication shall support the standardized transport protocol for Diagnostics over CAN**

*Description:* AUTOSAR communication shall support the standardized protocol for

*Supporting Material:* Specification of ISO15765-2 (DoCAN, Part 2: Transport protocol and

**4.7.5 [RS\_BRF\_01728] AUTOSAR communication shall support J1939** 

*Description:* AUTOSAR communication shall support the J1939 transport protocol as

**4.7.6 [RS\_BRF\_01736] AUTOSAR communication shall support dynamic** 

*Description:* AUTOSAR communication shall support the dynamic allocation of addresses necessary to support J1939 network management

**allocation of addresses as requested by J1939 network management**

established standard for trucks

*Rationale:* J1939 is the de-facto standard for trucks

*Rationale:* J1939 is the de-facto standard for trucks

communication

of CAN.

network layer services)

⌈

⌈

⌈

⌈

*Type:* Valid

*Use Case:* -- *Dependencies:* --

⌋ (RS\_Main\_00260, RS\_Main\_00430)

*Type:* Valid

*Use Case:* -- *Dependencies:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* --

⌋ (RS\_Main\_00260, RS\_Main\_00430)

*Type:* Valid

⌋ (RS\_Main\_00430)

**transport protocol**

*Supporting Material:* Specification of J1939-21

*Supporting Material:* Specification of J1939-21

*Rationale:* Legal requirement for diagnostics

47 of 82 Document ID 294: AUTOSAR\_RS\_Features - AUTOSAR confidential -

**4.7.7 [RS\_BRF\_01744] AUTOSAR communication shall support TTCAN**

*Description:* AUTOSAR communication shall support TTCAN as a superset of the CAN

*Rationale:* TTCAN is a superset of CAN which adds a time-triggered mechanism on top

Differences between CAN communication and TTCAN communication shall

be restricted to the hardware dependent architectural layer. All hardware independent modules assigned to CAN will work the same with CAN as with

TTCAN

*Supporting Material:* ISO 11898-4 (CAN, Part 4: Time-triggered communication)

FlexRay consortium *Rationale:* The FlexRay bus is widely used in automotive

**4.7.8 [RS\_BRF\_01752] AUTOSAR communication shall support FlexRay**

*Description:* AUTOSAR communication shall support FlexRay as specified by the

**4.7.9 [RS\_BRF\_01760] AUTOSAR communication shall support the standardized transport protocol for Diagnostics on FlexRay**

*Description:* AUTOSAR communication shall support the standardized protocol for

**4.7.10 [RS\_BRF\_01768] AUTOSAR communication shall support LIN**

*Description:* AUTOSAR communication shall support LIN as specified by ISO 17987

*Supporting Material:* ISO 17987 (Road vehicles -- Local Interconnect Network (LIN))

**4.7.11 [RS\_BRF\_01770] AUTOSAR communication shall support LIN** 

*Supporting Material:* ISO 10681-2 (FlexRay ISO-TP), FlexRay AUTOSAR-TP

applications which need to transfer long data blocks

diagnostics on FlexRay (ISO10681-2) to support diagnostics as well as other

*Use Case:* -- *Dependencies:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* --

⌋ (RS\_Main\_00260, RS\_Main\_00430)

*Type:* Valid

*Use Case:* -- *Dependencies:* --

⌋ (RS\_Main\_00430)

⌋ (RS\_Main\_00430)

*Supporting Material:* Specification of FlexRay

*Rationale:* Legal requirement for diagnostics

*Rationale:* LIN is widely used in automotive

**transport protocol**

⌋ (RS\_Main\_00430)

⌈

⌈

⌈

⌈

48 of 82 Document ID 294: AUTOSAR\_RS\_Features - AUTOSAR confidential -

Transport Layer for LIN to support diagnostics as well as other applications

overcome problems which formerly have precluded usage in automotive

e. g. IPv4, IPv6, UDP, TCP, ARP, NDP, DHCP, ICMP, ICMPv6, IPsec

communication between external test equipment and vehicle electronic components using DoIP, as defined in ISO 13400-2. This allows detecting a vehicle in a network and enabling communication with the vehicle gateway as well as with its sub-components during the various vehicle states

nodes). They use these protocols, therefore they need to be available inside

*Type:* Valid

⌋ (RS\_Main\_00260, RS\_Main\_00430)

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

**protocol stack**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋ (RS\_Main\_00280, RS\_Main\_00430)

*Type:* Valid

⌋ (RS\_Main\_00430)

*Rationale: Use Case: Dependencies:*

⌈

⌈

⌈

*Description:* AUTOSAR communication shall support the standardized Diagnostic

which need to transfer long data blocks

*Supporting Material:* ISO 17987-2 (Road vehicles -- Local Interconnect Network (LIN))

high data rates

AUTOSAR

**4.7.12 [RS\_BRF\_01776] AUTOSAR communication shall support Ethernet**

*Description:* AUTOSAR communication shall support Ethernet as an alternative bus for

*Rationale:* Ethernet is in widely used outside the automotive industry and has lately

**4.7.13 [RS\_BRF\_01784] AUTOSAR communication shall support the IP** 

*Description:* AUTOSAR communication shall support the IP protocol stack. This includes

*Rationale:* Ethernet is mostly used to connect to the outside world (non-AUTOSAR bus

*Use Case:* Connect to a non-AUTOSAR telematics device, battery charging

**4.7.14 [RS\_BRF\_01788] AUTOSAR communication shall support the** 

*Description:* AUTOSAR communication shall support standardized diagnostic

*Use Case:* End of line programming with high bandwidth, regulations

**standardized diagnostic communication over Internet Protocol**

49 of 82 Document ID 294: AUTOSAR\_RS\_Features - AUTOSAR confidential -

*Rationale:* DoIP is one of the protocols allowed by UNECE for OBD communication

*Dependencies:* --

⌈

⌋ (RS\_Main\_00260, RS\_Main\_00430)

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋ (RS\_Main\_00130)

*Supporting Material:* ISO 13400-2 (Diagnostic communication over Internet Protocol )

*Description:* AUTOSAR shall support SPI as an I/O bus to connect external devices

need state management or network management

Note: because the SPI bus is not used to directly connect ECUs, it does not

**4.7.15 [RS\_BRF\_01792] AUTOSAR shall support SPI**

*Rationale:* SPI is the standard bus to connect external devices.

*Use Case:* Communication with external EEPROM, external CAN etc.

50 of 82 Document ID 294: AUTOSAR\_RS\_Features - AUTOSAR confidential -

**4.8.1 [RS\_BRF\_01800] AUTOSAR non-volatile memory functionality shall be divided into a hardware dependent and independent layer**

*Description:* AUTOSAR non-volatile memory functionality shall be divided into a hardware

*Rationale:* Access to persistent data shall be independent from the type of the actually

**4.8.2 [RS\_BRF\_01808] AUTOSAR non-volatile memory handling shall** 

*Description:* AUTOSAR non-volatile memory handling shall support different kinds of

support for internal and external memory devices *Rationale:* Access to persistent data shall be independent from the type of the actually

**4.8.3 [RS\_BRF\_01812] AUTOSAR non-volatile memory functionality shall support the prioritization and asynchronous execution of jobs**

*Description:* AUTOSAR non-volatile memory handling shall support the prioritization and

*Rationale:* Access to non-volatile memory may take longer and has to be performed asynchronously to the normal operations

asynchronous execution of jobs

*Use Case:* Minimize delays caused by access to non-volatile memory

**support different kinds of memory hardware**

of application software

used hardware. This enables portability of application software

memory hardware, e. g. Flash memory and EEPROM. This also includes

used hardware and how this hardware is connected. This enables portability

dependent and independent layer

<span id="page-50-0"></span>**4.8 Memory Stack**

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

⌋ (RS\_Main\_00130, RS\_Main\_00440)

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋ (RS\_Main\_00011)

⌋ (RS\_Main\_00130, RS\_Main\_00400, RS\_Main\_00440)

⌈

⌈

⌈

⌈

51 of 82 Document ID 294: AUTOSAR\_RS\_Features - AUTOSAR confidential -

**4.8.4 [RS\_BRF\_01816] AUTOSAR non-volatile memory functionality shall organize persistent data based on logical memory blocks**

*Description:* AUTOSAR non-volatile memory functionality shall organize persistent data

*Rationale:* Allow an ECU local efficient organization of persistent data, in particular with

**4.8.5 [RS\_BRF\_01824] AUTOSAR non-volatile memory functionality shall provide a mapping of non-volatile memory into random access** 

*Description:* AUTOSAR non-volatile memory functionality shall provide a mapping of non-

*Rationale:* Non-volatile memory data has to be provided as random access memory to

**4.8.6 [RS\_BRF\_01832] AUTOSAR non-volatile memory shall handle logical** 

Software Modules or application software *Use Case:* Reading configuration data required for BSW module initialization. Saving

from high level application access

application state during shutdown

**memory blocks independent of its physical address**

*Description:* AUTOSAR non-volatile memory shall handle logical memory blocks independent of its physical address

*Rationale:* Make persistent data manageable independent from the location or base address inside a specific memory device

addressing and segmentation of memory

regard to grouping for read and write jobs. Abstract from device specific

volatile memory into random access memory. Loading and storing of data into the memory device shall be handled asynchronously and decoupled

applications in order to make the data easily readable and writable by Basic

based on logical memory blocks

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

**memory**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Use Case:* Wear leveling

⌋ (RS\_Main\_00150, RS\_Main\_00440)

*Type:* Valid

**secure integrity of memory blocks**

⌋ (RS\_Main\_00440)

⌋ (RS\_Main\_00440)

⌈

⌈

⌈

52 of 82 Document ID 294: AUTOSAR\_RS\_Features - AUTOSAR confidential -

*Description:* AUTOSAR non-volatile memory handling shall be able to detect corrupted

memory data and act appropriately. This could be achieved e. g. by error

**4.8.7 [RS\_BRF\_01840] AUTOSAR non-volatile memory functionality shall** 

correction data or saving the data to multiple redundant memory areas together with a suitable data digest, identifying data correctness. Where possible and reasonable, fault reaction shall be transparent to the application

*Rationale:* Writing or reading memory blocks may fail due to faulty hardware

**4.8.8 [RS\_BRF\_01844] AUTOSAR non-volatile memory shall support write** 

*Description:* AUTOSAR non-volatile memory handling shall support write protection for

*Use Case:* Temporary prohibiting of write access to a non-volatile memory block e.g.

**4.8.9 [RS\_BRF\_01848] AUTOSAR non-volatile memory functionality shall** 

*Description:* AUTOSAR non-volatile memory functionality shall provide mechanisms to

space to reduce individual memory cell wear level

**4.8.10 [RS\_BRF\_01850] AUTOSAR non-volatile memory functionality shall** 

*Description:* AUTOSAR non-volatile memory functionality shall allow consideration of

*Rationale:* Current non-volatile memory technologies occasionally restrict the amount of

write time limits of the deployed non-volatile memory technology

guaranteed write/erase cycles per cell; software measures allow to overcome that, e.g. by sequential use of more than one memory cell per

memory exceeds amount of guaranteed write/erase cycles per memory cell

enhance hardware reliability. Spread write access across physical address

*Rationale:* non-volatile data shall be secured against accidental overwriting

**provide mechanisms to enhance hardware reliability**

*Rationale:* Non-volatile memory hardware may have limited lifetime

**be able to cope with hardware lifetime constraints**

data unit

during diagnostic session

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

⌈

⌈

⌈

⌋ (RS\_Main\_00011, RS\_Main\_00440)

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

⌋ (RS\_Main\_00011, RS\_Main\_00440)

*Type:* Valid

⌋ (RS\_Main\_00011)

**protection for memory blocks**

memory blocks

53 of 82 Document ID 294: AUTOSAR\_RS\_Features - AUTOSAR confidential -

*Use Case:* Expected ECU lifetime and hence implied write cycles into non-volatile

*Dependencies:* -- *Supporting Material:* --

⌋ (RS\_Main\_00011)

54 of 82 Document ID 294: AUTOSAR\_RS\_Features - AUTOSAR confidential -

<span id="page-54-0"></span>**4.9 Microcontroller Abstraction and I/O**

⌈

⌈

⌈

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋(RS\_Main\_00435, RS\_Main\_00130)

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋(RS\_Main\_00450, RS\_Main\_00435, RS\_Main\_00130)

⌋(RS\_Main\_00450, RS\_Main\_00435, RS\_Main\_00130)

**access to internal MCU configuration**

**mapping of I/O signals to digital I/O ports**

*Use Case:* Control externally connected TTL hardware components

*Use Case:* Read-out externally connected analog sensors

mapped

**4.9.1 [RS\_BRF\_01856] AUTOSAR microcontroller abstraction shall provide** 

*Description:* AUTOSAR microcontroller abstraction shall provide read and write access to

*Rationale:* Provide standardized access to common internal MCU resources required

*Use Case:* Access to memory protection unit, MCU clock generation, MCU power states

**4.9.2 [RS\_BRF\_01864] AUTOSAR microcontroller abstraction shall provide** 

*Description:* AUTOSAR microcontroller abstraction shall provide mapping of binary

*Rationale:* Allow clean decoupling of functional processing of signals and accessing

**4.9.3 [RS\_BRF\_01872] AUTOSAR microcontroller abstraction shall provide** 

**mapping of I/O signals to analog/digital converter ports**

*Description:* AUTOSAR microcontroller abstraction shall provide mapping of discrete signals to analog/digital converter ports

*Rationale:* Allow clean decoupling of functional processing of signals and accessing

for proper efficient initialization and operation of the MCU

internal MCU configuration registers, such register could also be memory

signals to digital I/O ports of the MCU and/or otherwise accessible I/O-ports

their related hardware. This enables portability of application software

their related hardware. This enables portability of application software

55 of 82 Document ID 294: AUTOSAR\_RS\_Features - AUTOSAR confidential -

**4.9.4 [RS\_BRF\_01880] AUTOSAR microcontroller abstraction shall provide mapping of I/O signals to pulse-width modulation controlled ports**

*Description:* AUTOSAR microcontroller abstraction shall provide mapping of I/O signals to pulse-width modulation controlled ports *Rationale:* Allow clean decoupling of functional processing of signals and accessing

**4.9.5 [RS\_BRF\_01888] AUTOSAR microcontroller abstraction shall provide** 

*Description:* AUTOSAR microcontroller abstraction shall provide mapping of I/O signals

*Rationale:* Allow clean decoupling of functional processing of signals and accessing

**4.9.6 [RS\_BRF\_01896] AUTOSAR microcontroller abstraction shall provide** 

*Description:* AUTOSAR microcontroller abstraction shall provide mapping of I/O signals

*Rationale:* Allow clean decoupling of functional processing of signals and accessing

*Use Case:* access to capture control unit, input capture units, counter based frequency

**mapping of I/O signals to an output compare unit**

to an output compare unit

**mapping of I/O signals to input capture units**

to input capture units

measurement

⌋(RS\_Main\_00450, RS\_Main\_00435, RS\_Main\_00130)

**access to hardware timers**

their related hardware. This enables portability of application software

their related hardware. This enables portability of application software

their related hardware. This enables portability of application software

⌈

⌈

⌈

⌈

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Use Case:* Dim interior light

⌋(RS\_Main\_00450, RS\_Main\_00435, RS\_Main\_00130)

*Use Case:* counter based wave generation

⌋(RS\_Main\_00450, RS\_Main\_00435, RS\_Main\_00130)

56 of 82 Document ID 294: AUTOSAR\_RS\_Features - AUTOSAR confidential -

**4.9.7 [RS\_BRF\_01904] AUTOSAR microcontroller abstraction shall provide** 

*Description:* AUTOSAR microcontroller abstraction shall provide access to hardware

*Use Case:* High precision time measurement, periodic interrupt generation, alarm clock

**4.9.8 [RS\_BRF\_01912] AUTOSAR microcontroller abstraction shall provide** 

**4.9.9 [RS\_BRF\_01920] AUTOSAR microcontroller abstraction shall provide** 

*Rationale:* Allow clean decoupling of management and operation of communication and

**4.9.10 [RS\_BRF\_01928] AUTOSAR microcontroller abstraction shall provide** 

accessing the related hardware. This enables portability of the service layer

connected hardware. This enables portability of the service layer

*Description:* AUTOSAR microcontroller abstraction shall provide access to SPI as a selected I/O bus for external devices *Rationale:* Allow clean decoupling of management and operation of externally

accessing their related hardware. This enables portability of application

*Rationale:* Allow clean decoupling of functional processing of timer values and

timers

software

*Dependencies:* -- *Supporting Material:* --

⌈

⌈

⌈

⌋(RS\_Main\_00435, RS\_Main\_00130)

**access to SPI**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋(RS\_Main\_00435, RS\_Main\_00130)

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋(RS\_Main\_00435, RS\_Main\_00130)

*Type:* Valid

of ECU State Manager

*Use Case:* Connect SPI accessible external memory devices

**access to communication bus controllers**

*Use Case:* Connect external communication transceivers

**access to non-volatile memory hardware**

memory hardware

*Description:* AUTOSAR microcontroller abstraction shall provide access to communication bus controllers

57 of 82 Document ID 294: AUTOSAR\_RS\_Features - AUTOSAR confidential -

storage hardware. This enables portability of the service layer

*Description:* AUTOSAR microcontroller abstraction shall provide access to non-volatile

*Rationale:* Allow clean decoupling of the usage of persistent data from respective

*Use Case:* Internal or external EEPROM hardware

**4.9.11 [RS\_BRF\_01936] AUTOSAR microcontroller abstraction shall provide** 

handling of MCU internal and external hardware watchdogs

**access to MCU internal and external hardware watchdogs**

*Description:* AUTOSAR microcontroller abstraction shall provide management and

*Rationale:* Allow clean decoupling of logical processing from related hardware access. This enables portability of application software *Use Case:* Supervise life signs and correct timing behavior of periodic functionality

**4.9.12 [RS\_BRF\_01944] AUTOSAR microcontroller abstraction shall provide** 

*Rationale:* Allow clean decoupling of logical processing from related hardware access. This enables portability of application software

**4.9.13 [RS\_BRF\_01946] AUTOSAR microcontroller abstraction shall provide**

*Description:* AUTOSAR microcontroller abstraction shall provide access to cryptographic

*Rationale:* Allow flexible and computational efficient solutions for varying cryptographic

hardware solutions. This shall also include interfaces to access HW-specific functions such as Secure Counter, Certificate Handling, Secure Storage and Transfer of System Information to enable its usage in a standardized manner

**access to communication bus watchdog hardware**

*Description:* AUTOSAR microcontroller abstraction shall provide access to communication bus watchdog hardware

⌋(RS\_Main\_00440, RS\_Main\_00435, RS\_Main\_00130)

⌋(RS\_Main\_00011, RS\_Main\_00435, RS\_Main\_00130)

*Use Case:* Detect communication timeouts

⌋(RS\_Main\_00011, RS\_Main\_00435, RS\_Main\_00130)

**access to cryptographic hardware**

operations

⌋ (RS\_Main\_00170, RS\_Main\_00130,RS\_Main\_00514)

*Use Case:* Allow standardized access to HSM or SHE modules

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌈

⌈

⌈

58 of 82 Document ID 294: AUTOSAR\_RS\_Features - AUTOSAR confidential -

**4.9.14 [RS\_BRF\_01952] AUTOSAR IO Hardware Abstraction shall support** 

*Description:* AUTOSAR IO Hardware Abstraction shall support standardized modes for

*Rationale:* Hardware is not in use in certain states like start-up, shutdown of the system

*Use Case:* e. g. energy saving states, controlling power state of connected hardware

**4.9.15 [RS\_BRF\_01960] AUTOSAR IO Hardware Abstraction shall provide mapping of I/O signals between domain specific and hardware** 

*Description:* AUTOSAR IO Hardware Abstraction shall provide mapping of I/O signals

*Rationale:* Enhances portability of software components between different hardware

**4.9.16 [RS\_BRF\_01968] AUTOSAR IO Hardware Abstraction shall support** 

*Description:* AUTOSAR IO Hardware Abstraction shall support edge triggered I/O signals.

*Use Case:* A/D conversion of an analog signal (voltage) into its corresponding

and Basic Software I/O access needs

connected I/O devices. Management has to take into account the application

between domain specific units and hardware specific representation. This involves e. g. range checking, range and resolution conversion, including signal processing like debouncing or frequency domain filtering of pulse-

platforms with different raw representations of the signal on I/O interface

This involves e. g. notification of upper layer functionality about occurrence of an edge and/or measurement edge based metrics (e. g. pulse-width, duty-

**standardized modes for connected I/O devices**

or in certain fault states

code modulated signals

cycle, pulse period, …)

*Rationale:* This is typical for event based systems

level

**edge triggered I/O signals**

temperature

⌈

⌈

⌈

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋(RS\_Main\_00450, RS\_Main\_00460)

**specific units**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋(RS\_Main\_00150)

59 of 82 Document ID 294: AUTOSAR\_RS\_Features - AUTOSAR confidential -

*Use Case:* Measurement of the period time between two falling or rising edges

⌋(RS\_Main\_00130)

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋(RS\_Main\_00130)

⌋(RS\_Main\_00130)

⌋(RS\_Main\_00130)

⌈

⌈

⌈

*Rationale:*

**level triggered I/O signals**

**time domain I/O signals**

**frequency domain I/O signals**

*Use Case:* Periodically sample a continuous signal

60 of 82 Document ID 294: AUTOSAR\_RS\_Features - AUTOSAR confidential -

**4.9.17 [RS\_BRF\_01976] AUTOSAR IO Hardware Abstraction shall support** 

*Description:* AUTOSAR IO Hardware Abstraction shall support level triggered I/O signals.

**4.9.18 [RS\_BRF\_01984] AUTOSAR IO Hardware Abstraction shall support** 

*Description:* AUTOSAR IO Hardware Abstraction shall support handling of time discrete

*Rationale:* Handling of the absolute value of a physical signal at certain points in time is

**4.9.19 [RS\_BRF\_01992] AUTOSAR IO Hardware Abstraction shall support** 

*Description:* AUTOSAR IO Hardware Abstraction shall support handling frequency domain properties of periodic physical I/O signals *Rationale:* Handling of frequency domain related properties of a signal is a common

task of signal processing

*Use Case:* PWM, event counting by input capture units

a common task of signal processing *Use Case:* Analyzing absolute value of an A/D converted signal stream

properties of transient and periodic physical I/O signals

certain active or inactive level

This involves notification of upper layer functionality if a signal reaches a

**4.9.20 [RS\_BRF\_02000] AUTOSAR IO Hardware Abstraction shall protect** 

*Description:* Protect hardware against deterioration induced by systematic failure.

Switching of digital I/O could e. g. lead to short-circuit or over-loading of external hardware. Protection can be achieved e. g. by monitoring of feedback signals or internal checks for plausibility of input signals

**hardware against illegal operation**

*Rationale:* Maintain reliability and durability of the hardware

⌈

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

⌋(RS\_Main\_00011, RS\_Main\_00450)

61 of 82 Document ID 294: AUTOSAR\_RS\_Features - AUTOSAR confidential -

**4.10.1 [RS\_BRF\_02008] AUTOSAR shall provide mechanisms to protect the** 

*Description:* If considered appropriate, the system (ECU, communication, I/O) and its

**4.10.2 [RS\_BRF\_02016] AUTOSAR shall provide mechanisms to protect the** 

*Description:* If considered appropriate, the system and its data have to be protected

*Use Case:* Prohibit unauthorized modification of an emission control systems. Protect

**4.10.3 [RS\_BRF\_02024] AUTOSAR shall provide mechanisms to protect the** 

*Description:* If considered appropriate, the system and its functionality have to be

authentication and signature mechanisms *Rationale:* Secure availability of the system by preventing damage or fraudulent use *Use Case:* Homologation directives that require mechanisms to prevent unauthorized

involves data encryption mechanisms

data have to be protected against unauthorized read access. This typically

against unauthorized modification. This typically involves authentication and

immobilizer code or vehicle identification number inside NV memory after

protected against unauthorized activation or use. This typically involves

**system from unauthorized read access**

**system from unauthorized modification**

signature mechanisms

end-of-line programming

*Rationale:* Secure access to confidential data. *Use Case:* Storage of personal or private data

<span id="page-61-0"></span>**4.10Security**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋ (RS\_Main\_00170)

⌋ (RS\_Main\_00170)

*Rationale:* Secure integrity of data

*Supporting Material:* e. g. Regulation EC 692/2008

**system from unauthorized use**

use of the vehicle

⌋ (RS\_Main\_00170)

⌈

⌈

⌈

⌈

62 of 82 Document ID 294: AUTOSAR\_RS\_Features - AUTOSAR confidential -

**cryptographic solutions implemented either by software or hardware**

**4.10.4 [RS\_BRF\_02031] AUTOSAR shall provide uniform access to** 

*Description:* AUTOSAR shall provide standardized interfaces to provide uniform access

*Rationale:* Provide flexible and computational efficient solutions for varying cryptographic primitives and operations *Use Case:* Unique Interface for success of heterogeneous HW and SW Solutions

(0022) and Key Derivation (0024)

**4.10.5 [RS\_BRF\_02032] AUTOSAR security shall allow integration of** 

**cryptographic primitives into the cryptographic service manager**

cryptographic primitives through a standardized interface

Allow OEM specific selection of cryptographic algorithms

*Description:* Security goals typically require the involvement of cryptographic principles

*Rationale:* Prevent code duplication of common primitive cryptographic operations.

**4.10.6 [RS\_BRF\_02033] AUTOSAR shall provide concurrent access to** 

*Rationale:* Different applications shall request crypto services simultaneously.

*Description:* AUTOSAR shall provide concurrent access to all the requesting applications.

In case of shared resource, a service might not be available to an application. This shall be resolved by priority handling for the access of

Example: safety applications shall get prior access than non-safety

Enabling reentrancy allows parallel utilization of crypto services

different applications of the crypto (HW or SW) in parallel.

*Use Case:* Block/stream encryption, message authentication, validation/verification of signatures, exchange of private/public key, …

to different cryptographic solutions implemented either by SW or HW

(0001), Key management - Symmetric keys (0007), Key management – asymmetric key pair (0011), Cyclic Authenticity Check (0017), Generate Signature (0019), Verify Signature (0020), Random Number Generation

like data encryption, hash-number computation, key handling. AUTOSAR shall support integration of OEM specific implementations of the related

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌈

⌈

⌋ (RS\_Main\_00514,RS\_Main\_00170)

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋ (RS\_Main\_00514,RS\_Main\_00170)

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋(RS\_Main\_00170, RS\_Main\_00510)

**cryptographic services**

applications.

*Use Case:* Prioritization (0002), Handling of multi task calls (0005)

63 of 82 Document ID 294: AUTOSAR\_RS\_Features - AUTOSAR confidential -

**4.10.7 [RS\_BRF\_02035] AUTOSAR shall support Message Data** 

correct sender

proofs

transmission

the anticipated sender

*Use Case:* Protection of on-board communication against manipulation

*Description:* AUTOSAR communication shall provide means to check data authenticity in

*Rationale:* For the receiver of data it shall be assured that the data has been sent by

**4.10.8 [RS\_BRF\_02036] AUTOSAR shall support Message Data Freshness** 

*Description:* AUTOSAR communication shall provide means to check data freshness so

*Rationale:* It shall be assured that the receiver shall not accept data which have been

**4.10.9 [RS\_BRF\_02037] AUTOSAR shall support Message Data Integrity** 

*Description:* AUTOSAR communication shall provide means to check data integrity of

*Rationale:* The receiver shall be able to detect if the data have been changed during

*Use Case:* Protection of on-board communication against manipulation

the receiver could handle these messages appropriately

recorded and replayed afterwards *Use Case:* Protection of on-board communication against manipulation

such a way that for a set of selected messages, the receiver of such a message has the confirmation that the message has been sent by the

that the receiver of a message has the proof that the transmitted message is

messages that are sent over a network. These means shall allow identifying the messages that have been modified during network transmission so that

not a message that has been recorded and replayed by an attacker. Therefore every proof of authentication has to be different from all prior

**Authentication**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

**Verification**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

**Verification**⌈

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋(RS\_Main\_00510)

⌋(RS\_Main\_00510)

⌋(RS\_Main\_00510)

⌈

⌈

64 of 82 Document ID 294: AUTOSAR\_RS\_Features - AUTOSAR confidential -

<span id="page-64-0"></span>**4.11Safety**

⌈

⌈

⌈

**consistency**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋ (RS\_Main\_00010, RS\_Main\_00100)

*Type:* Valid

*Dependencies:* --

**and protection**

*Type:* Valid

*Dependencies:* --

⌋ (RS\_Main\_00010)

65 of 82 Document ID 294: AUTOSAR\_RS\_Features - AUTOSAR confidential -

*Use Case:* Requestors of fault-tolerant data protection (RAM-test, flash test) such as: 1. ECU state manager: ECU state data; 2. DEM, FIM: current errors detected.

**4.11.1 [RS\_BRF\_02040] AUTOSAR BSW and RTE shall ensure data** 

different cores

*Use Case:* Multi-core systems, multi-tasking systems

**protection features to enhance safety**

elements)

parity checking)

ECC-correction mechanisms *Rationale:* Enable AUTOSAR to handle its internal data in a safe manner

illegal or erroneous access

*Description:* AUTOSAR shall ensure data consistency of internal data of BSW and RTE,

*Rationale:* Multi-core systems have to provide consistent access to shared data. (e. g.

**4.11.2 [RS\_BRF\_02048] AUTOSAR shall support usage of hardware memory** 

*Description:* If adequate memory protection mechanisms are supported by hardware,

*Rationale:* Only if it can be shown that different groups of software components do not

*Supporting Material:* ISO 26262-6:2011, Annex D (Freedom from interference between software

**4.11.3 [RS\_BRF\_00129] AUTOSAR shall support data corruption detection** 

*Description:* AUTOSAR shall check data in RAM and non-volatile memory to detect data

with respect to their safety requirements *Use Case:* Combine software components of different ASIL level on the same ECU

mechanisms for mutual exclusion, atomic sequences, etc.)

and of data which is shared between several modules and especially

AUTOSAR shall support the usage of these hardware mechanisms in such a way that memory used by SW-Cs and BSW modules can be protected from

interfere, the groups of software components can be evaluated separately

corruption where applicable. This can be done by software (e. g. by means of checksums) or by special hardware support (e. g. redundancy controller or

Protection against hardware faults is assumed to be solved e. g. by standard

*Supporting Material:* --

*Type:* Valid

*Dependencies:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

**integrity mechanisms**

⌋ (RS\_Main\_00010)

⌋ (RS\_Main\_00010)

⌈

⌈

⌈

⌋ (RS\_Main\_00011, RS\_Main\_00010)

66 of 82 Document ID 294: AUTOSAR\_RS\_Features - AUTOSAR confidential -

**4.11.4 [RS\_BRF\_00131] AUTOSAR shall support program flow monitoring**

*Description:* AUTOSAR shall support logical and temporal program flow monitoring to

*Use Case:* To detect a defective program sequence. A defective program sequence

**4.11.5 [RS\_BRF\_02056] AUTOSAR OS shall support timing protection**

*Description:* If configured, AUTOSAR OS shall support to supervise runtime of tasks and

*Rationale:* Systems are usually evaluated based on assumptions concerning runtime

**4.11.6 [RS\_BRF\_02064] AUTOSAR shall use hardware communication data** 

*Description:* AUTOSAR shall use data integrity mechanisms which are offered by

- Failure of communication peer

may lead to the violation of the safety goals

*Use Case:* Stop application parts which violate runtime constraints

26262 are covered

- Message corruption - Message delay - Message loss

*Rationale:* Cover the ISO26262 cases like:

or period of time, or if the clock of the processor is faulty

*Rationale:* Using flow control to detect if a software components runs wild is an

established safety feature

*Supporting Material:* ISO 26262-5:2011 Annex D, ISO 26262-6:2011

feature

detect if program flow control is violated. AUTOSAR shall offer support for ensuring that the program flow monitoring mechanisms are working properly

Using program flow control to detect if a runnable (or a sequence of runnables) is executed out of order or not at all is a well established safety

exists, if the individual elements of a program (for example, software

modules, subprograms or commands) are processed in the wrong sequence

interrupts, together with frequency of task and interrupt activation, to detect and react if a task or an interrupt consume more runtime than configured

and frequency of tasks and interrupts. The violation of these assumptions

communication hardware such that major fault models described in ISO

- Unintended message repetition

*Use Case:* Exchanging of information between elements executed on different ECUs

**4.11.7 [RS\_BRF\_00110] AUTOSAR shall offer safety mechanisms to protect safety-related data communication against communication errors**

*Description:* There shall be a safety mechanism that detects communication errors. The

*Rationale:* To ensure safe data exchange between software components that fulfills

- incorrect sequence of information;

*Use Case:* SW-Cs on different ECUs exchange safety-related data, using QM

**4.11.8 [RS\_BRF\_00113] AUTOSAR shall detect signal time-outs**

following failure modes of the exchange of information:

- masquerade or incorrect addressing of information;

- blocking access to a communication channel

- asymmetric information sent from a sender to multiple receivers;

- information from a sender received by only a subset of the receivers;

exchanged within a defined time interval (time-out). This can be used for detecting errors in the communication system (loss of messages). If a message is coming too late, even if it is correct (correct sequence number, checksum etc.), it shall be considered as an error. The actual handling shall

mechanism shall be fully built-in in AUTOSAR (including AUTOSAR configuration and corresponding AUTOSAR basic software module). There shall be a support for all currently supported communication stacks (CAN,

ISO 26262-6 D.2.4, while using a QM communication stack. D.2.4 defines

including signals, data, messages, etc. Information can be exchanged using

- Insertion of message and

I/O-devices, data busses, etc.

*Supporting Material:* ISO 26262-5:2011 Annex D, ISO 26262-6:2011 Annex D

LIN, FlexRay, Ethernet)

- repetition of information;

- corruption of information;

communication stack

- loss of information; - delay of information; - insertion of information;

- Resequencing

- Masquerading

*Dependencies:* --

*Type:* Valid

*Dependencies:* --

*Type:* Valid

⌋ (RS\_Main\_00010)

⌈

*Supporting Material:* ISO 26262-6 D.2.4

⌋ (RS\_Main\_00010)

⌈

67 of 82 Document ID 294: AUTOSAR\_RS\_Features - AUTOSAR confidential -

*Description:* AUTOSAR shall provide a mechanism that detects if periodic signals are not

be up to the application (e. g. error report, request resend, …)

values can be monitored using a communication watchdog

functioning or if an individual ECU is communicating. Failure to receive a message from a particular ECU means loss of information or functionality

is based on outdated sensor values. The continuous updates of the sensor

independent CAN buses, or one CAN and one FlexRay buses), then to provide fault tolerance, one can use a safety protocol on each channel (with data protected with checksum, address id, counter and timeout for example). This enables the receiver to do e. g. 1oo2 voting (take one of two correct

2. If one channel completely fails the second channel may be used for

ASIL) in AUTOSAR models and templates and shall provide mechanisms to trace these properties to other related model elements especially VFB

resulting from safety standards automatically for AUTOSAR models, support

*Rationale:* Time-outs are commonly used to determine if a communication system is

*Use Case:* The behavior of an anti-skid system might become erroneous if its operation

**4.11.9 [RS\_BRF\_00241] AUTOSAR shall support redundant multiple** 

*Rationale:* 1. If in a given system there is redundant communication HW (like two

reduced functionality communications

**4.11.10 [RS\_BRF\_02068] AUTOSAR methodology shall allow to allocate** 

*Description:* AUTOSAR methodology shall allow to express safety properties (like the

*Rationale:* According to ISO 26262, safety requirements have to be allocated to system

*Use Case:* Provide safety documentation for AUTOSAR systems, check constraints

verification of the software design

*Description:* AUTOSAR shall support multiple communication links

received messages)

*Use Case:* Tolerate faults on one of the channels

**safety properties to model elements**

elements

elements

*Supporting Material:* ISO 26262-6:2011 7.4.9, ISO 26262-8 6.4

⌋ (RS\_Main\_00030, RS\_Main\_00300, RS\_Main\_00490)

*Dependencies:* -- *Supporting Material:* --

⌈

⌈

⌋ (RS\_Main\_00011, RS\_Main\_00010)

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* --

⌋ (RS\_Main\_00010)

**communication links**

68 of 82 Document ID 294: AUTOSAR\_RS\_Features - AUTOSAR confidential -

**4.12.1 [RS\_BRF\_02072] AUTOSAR shall provide generic functionality which** 

*Description:* AUTOSAR shall provide generic algorithms which are in wide use in the

and increases implementation reliability *Use Case:* Mathematical libraries, safety and security libraries supporting algorithms

**4.12.2 [RS\_BRF\_02080] AUTOSAR libraries shall use C interfaces**

functionality

available

*Use Case:* Making library code accessible for BSW and SW-C

*Description:* AUTOSAR library functionality shall be reentrant

shutdown behavior

operational life cycle

*Description:* Library functionality shall be accessible via C interfaces with prototypes

*Rationale:* Usage of libraries is based on an implementor's design decision and

**4.12.3 [RS\_BRF\_02088] AUTOSAR library functionality shall be reentrant**

*Rationale:* Libraries must be stateless in order to be accessible in parallel from different

*Use Case:* Making library code accessible for BSW and SW-C at any time in an

*Rationale:* Having common automotive algorithms available as a library implementation

to applications reduces code duplication, speeds-up application development

provided in standard header files. This also includes publication of library specifics types. Accordingly a library can only access other library

layers, tasks or cores of the system. Library functionality is not under state control of the system, and therefore can have neither initialization nor

therefore cannot be under control of system configuration. Hence, mechanisms like RTE or services from Basic Software Modules are not

**is in wide use in the automotive domain as libraries**

automotive domain as libraries

<span id="page-68-0"></span>**4.12Libraries**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋ (RS\_Main\_00220, RS\_Main\_00410)

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋ (RS\_Main\_00410)

⌋ (RS\_Main\_00410)

⌈

⌈

⌈

69 of 82 Document ID 294: AUTOSAR\_RS\_Features - AUTOSAR confidential -

**4.12.4 [RS\_BRF\_02096] AUTOSAR shall provide checksum computation of** 

computation of cyclic redundancy checks. This includes different

implementations for an algorithm favoring either memory or computation

sender-receiver communication, to protect data on the sender side with an

wrapper, COM callout, safe COM, complex drivers) and the standardized

systems. Having a standard set of mathematical functions to implement

additional header and to check the header at the receiver side

*Description:* An AUTOSAR library shall provide standard implementations for

*Rationale:* CRC computation is a common task to ensure integrity of data blocks

**4.12.5 [RS\_BRF\_02104] AUTOSAR shall provide end-to-end protection** 

*Description:* A library shall be provided that provides the E2E protection algorithms for

*Rationale:* Possibility to invoke E2E protection in various ways from different software

**4.12.6 [RS\_BRF\_02112] AUTOSAR shall support floating point arithmetic** 

*Description:* AUTOSAR shall support floating point arithmetic functions as a library *Rationale:* Mathematical computation is common to open and closed-loop control

*Use Case:* Integration of control applications from different vendors on one ECU

**4.12.7 [RS\_BRF\_02120] AUTOSAR shall support fixed point arithmetic** 

common control applications reduces code duplication

*Use Case:* Flexibility of usage of E2E for legacy and non-standard solutions (e.g.

**cyclic redundancy check sums as a library**

time consumption

layers or modules

solution (RTE transformer)

*Use Case:* Computation of message digests in safe communication

⌈

⌈

⌈

⌈

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋ (RS\_Main\_00010, RS\_Main\_00410)

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋ (RS\_Main\_00010, RS\_Main\_00410)

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

⌋ (RS\_Main\_00410)

**functions as a library**

**functions as a library**

**algorithms as a library**

70 of 82 Document ID 294: AUTOSAR\_RS\_Features - AUTOSAR confidential -

*Description:* AUTOSAR shall support fixed point arithmetic functions as a library including

common control applications reduces code duplication

*Rationale:* Mathematical computation is common to open and closed-loop control

*Use Case:* Integration of control applications from different vendors on one ECU

**4.12.8 [RS\_BRF\_02128] AUTOSAR shall provide arithmetic interpolation** 

*Description:* Interpolation routines that interpolate in 2D and 3D space shall be available

*Rationale:* Interpolation between configured interpolation points is a common task in every instrumentation and control system *Use Case:* Adaptable control applications with externally configurable parameters

**4.12.9 [RS\_BRF\_02136] AUTOSAR shall provide cryptographic primitives as** 

as library functionality to applications

*Description:* AUTOSAR shall provide cryptographic primitives as a library *Rationale:* Basic Software might need to use cryptographic primitives

*Use Case:* Authorize access for a jump to bootloader

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

**a library**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋ (RS\_Main\_00170)

⌋ (RS\_Main\_00410)

**routines as a library**

⌋ (RS\_Main\_00410)

⌈

⌈

extended functions like e. g. filtering, transcendent functions, sorting, etc.

systems. Having a standard set of mathematical functions to implement

71 of 82 Document ID 294: AUTOSAR\_RS\_Features - AUTOSAR confidential -

<span id="page-71-0"></span>**4.13Diagnostic and Error Handling**

*Type:* Valid

*Dependencies:* --

⌋ (RS\_Main\_00260, RS\_Main\_00420)

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋ (RS\_Main\_00260)

⌋ (RS\_Main\_00260)

**bootloader interaction**

*Use Case:* Reflashing parts of ECU memory

**control active functionality of the ECU**

functionality of the ECU

⌈

⌈

⌈

⌈

**diagnostic services for external testers**

ECU reset…

*Supporting Material:* ISO 15031-5 (OBD), ISO 14229-1 (UDS)

**4.13.1 [RS\_BRF\_02144] AUTOSAR diagnostic shall provide standardized** 

*Description:* AUTOSAR diagnostic shall provide standardized diagnostic services for

**4.13.2 [RS\_BRF\_02152] AUTOSAR diagnostic shall provide standardized** 

*Description:* AUTOSAR diagnostic shall provide standardized bootloader interaction. This

*Rationale:* Restarting the ECU might be necessary after certain configuration changes

**4.13.3 [RS\_BRF\_02160] AUTOSAR diagnostic shall allow external testers to** 

*Description:* AUTOSAR diagnostic shall allow external testers to switch the ECU into

control/deactivate functionality on the ECU *Rationale:* Some diagnostic operations require disabling interfering standard

*Use Case:* Disabling the ECU functionality during a programming cycle, disable faulty and/or dangerous functionality (like airbag ignition)

different states (e. g. for programming, diagnostic mode) in order to

*Rationale:* Allow repair technicians access to state of vehicle sub-systems

*Use Case:* Read and control recorded diagnostic trouble codes

externally connected tester hardware. Supported services include e. g. access to internal event memories, execution of diagnostic related services,

includes to save all relevant information, perform necessary mode changes and a jump to a specific bootloader (e. g. system or OEM bootloader)

72 of 82 Document ID 294: AUTOSAR\_RS\_Features - AUTOSAR confidential -

**4.13.4 [RS\_BRF\_02168] AUTOSAR diagnostics shall provide a central classification and handling of abnormal operative conditions**

*Description:* AUTOSAR diagnostics shall provide a central classification of abnormal

*Rationale:* Ease handling of faults from Basic Software and application software *Use Case:* Classification of hardware errors prior to creating garage related trouble

**4.13.5 [RS\_BRF\_02176] AUTOSAR error handling shall distinguish between defined abnormal operative conditions and unexpected exceptions** 

*Description:* AUTOSAR error handling shall distinguish between defined abnormal

abnormal operative conditions

**to document occurrences of fault conditions**

*Rationale:* Support retrieval of fault conditions by repair technician

*Use Case:* Recording a diagnostic trouble code

configuration

*Use Case:* Ignoring defect sensor value against unknown handling of illegal

*Description:* AUTOSAR diagnostics shall provide central storage to document

*Rationale:* Faults from systematic errors have to be handled differently than predefined

**4.13.6 [RS\_BRF\_02184] AUTOSAR diagnostics shall provide central storage** 

operative conditions. This includes classification, filtering and debouncing faults from application and Basic Software and handling of set and reset

operative conditions and exceptions from intended and expected behavior

occurrences of fault conditions from Basic Software and application software

Note: This does not include the transport protocol used to communicate standardized diagnostic messages. The transport protocol is normally busdependent (e. g. ISO 15765-3 Diagnostic communication over CAN, ISO

conditions of fault conditions depending on the system state

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌈

⌈

⌈

⌋ (RS\_Main\_00011, RS\_Main\_00260)

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

**independent**

*Type:* Valid

⌋ (RS\_Main\_00260)

⌋ (RS\_Main\_00011)

**from intended behavior**

73 of 82 Document ID 294: AUTOSAR\_RS\_Features - AUTOSAR confidential -

**4.13.7 [RS\_BRF\_02192] AUTOSAR diagnostic management shall be bus** 

*Description:* AUTOSAR diagnostic management shall be bus independent

*Rationale:* Keeping Basic Software Modules and application software portable.

13400-2 Diagnostic communication over IP, …)

**4.13.8 [RS\_BRF\_02200] AUTOSAR diagnostic shall provide external access** 

*Description:* AUTOSAR diagnostic shall provide external access to ECU internal memory

**4.13.9 [RS\_BRF\_02208] AUTOSAR diagnostic shall use authentication** 

*Description:* AUTOSAR diagnostic shall use authentication mechanisms to secure

*Rationale:* Prevent unauthorized modification or manipulation of configuration or

**4.13.10 [RS\_BRF\_02216] AUTOSAR diagnostic shall allow runtime** 

**degradation of faulty functionality to maintain minimum ECU/vehicle** 

by static configuration of functionality clusters, accessible by application

that inhibit normal performance characteristics but still allows for backup

and/or configuration data. This includes post-build configuration by

communication with external testers, access to vehicle specific information

**to internal configuration and calibration data**

(like vehicle information number)

*Rationale:* Adopt the ECU to varying environmental conditions

**mechanisms to secure external access**

external access

calibration data

software

operation

*Use Case:* Prevent unauthorized tuning

*Use Case:* End of line configuration/calibration

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋ (RS\_Main\_00170, RS\_Main\_00260)

**operability**

*Use Case:* Limp home mode

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋ (RS\_Main\_00260)

⌋ (RS\_Main\_00260)

⌈

⌈

⌈

74 of 82 Document ID 294: AUTOSAR\_RS\_Features - AUTOSAR confidential -

*Description:* AUTOSAR diagnostic shall allow runtime degradation of faulty functionality

*Rationale:* Maintain minimum ECU/vehicle operability in case of defect sensor values

⌋ (RS\_Main\_00460, RS\_Main\_00260, RS\_Main\_00011)

75 of 82 Document ID 294: AUTOSAR\_RS\_Features - AUTOSAR confidential -

<span id="page-75-0"></span>**4.14Test and Debugging**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋(RS\_Main\_00011, RS\_Main\_00480)

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Use Case:* Unknown

⌋(RS\_Main\_00420, RS\_Main\_00480)

**behavior**

*Supporting Material:* ASAM MCD-1 XCP

*Dependencies:* --

⌋(RS\_Main\_00480)

**assertion checks**

*Rationale:* Assure integrity of hardware *Use Case:* Flash test, RAM test, core test

⌈

⌈

⌈

⌈

76 of 82 Document ID 294: AUTOSAR\_RS\_Features - AUTOSAR confidential -

**4.14.4 [RS\_BRF\_02272] AUTOSAR shall offer tracing of application software** 

**4.14.1 [RS\_BRF\_02224] AUTOSAR shall support run-time hardware tests**

*Description:* AUTOSAR shall support mechanisms for scheduling regular tests that intend

**4.14.2 [RS\_BRF\_02232] AUTOSAR shall support development with run-time** 

*Description:* AUTOSAR shall support development with run-time assertion checks that

*Rationale:* Early detection of violated interface constraints helps to avoid consecutive

*Description:* AUTOSAR shall support automotive standards for setting measurement and

*Rationale:* XCP provides bus independent access to measurement and calibration data during development, prototyping and test of ECUs

development and/or integration

**4.14.3 [RS\_BRF\_02264] AUTOSAR shall support XCP for setting** 

calibration data like XCP

*Use Case:* Detect illegal communication channel numbers

**measurement and calibration data**

detect e. g. violation of interface contracts or invalid state changes

failures which might be difficult to trace back to the original fault during

intervals, at idle time or as part of power-on/power-off tests

to detect hardware failure. These checks can be performed e. g. in constant

*Description:* AUTOSAR shall offer configurable tracing of application software behavior

*Rationale:* Provide insight on actions taken inside SW-Cs during development and

supervised application behavior

production phase of an ECU *Use Case:* Debugging support, model based test, test automation

by recording RTE activity and logging events from the Basic Software Modules DET and DEM in order to be able to consolidate fault reports with

*Type:* Valid

*Dependencies:* --

*Supporting Material:*

⌋(RS\_Main\_00480)

77 of 82 Document ID 294: AUTOSAR\_RS\_Features - AUTOSAR confidential -

<span id="page-77-0"></span>**4.15Integration and Migration**

**modules**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋ (RS\_Main\_00210)

**Complex Drivers**

⌋ (RS\_Main\_00190)

⌈

⌈

**4.15.1 [RS\_BRF\_02280] AUTOSAR shall support non-AUTOSAR BSW** 

*Description:* AUTOSAR shall define under which conditions code for which no

AUTOSAR-defined BSW modules

*Use Case:* MCU-to-MCU communication via shared memory

integrate CDDs

using CDDs

AUTOSAR-supplied BSW module specification exists can run inside the AUTOSAR BSW and interact with RTE, software components and

used such that it is not worthwhile to create an AUTOSAR specification, or functionality which is so new that an AUTOSAR specification cannot exist

modules of the same interface type, the interface names shall be generic, and interfaces and configuration shall be designed to be used by non

Note: this functionality is often called Complex Driver (CDD)

yet. For such cases, rules shall exist which allow non-AUTOSAR

*Rationale:* AUTOSAR can never be complete: there may be functionality which is rarely

functionality to be integrated in an AUTOSAR-ECU

**4.15.2 [RS\_BRF\_02288] Generic interfaces in AUTOSAR shall support** 

*Description:* In case an AUTOSAR BSW module supports multiple underlying BSW

*Use Case:* Introduction of a new communication bus in the AUTOSAR architecture

AUTOSAR-defined BSW modules (CDDs) as well *Rationale:* Acting otherwise would without any benefit seriously harm the possibilities to

78 of 82 Document ID 294: AUTOSAR\_RS\_Features - AUTOSAR confidential -

<span id="page-78-0"></span>**4.16Standardization and Documentation**

*Type:* Valid

*Dependencies:* --

⌋ (RS\_Main\_00030, RS\_Main\_00490)

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

**specifications**

*Type:* Valid

⌋ (RS\_Main\_00030)

⌋ (RS\_Main\_00290)

**and quality assurance**

⌈

⌈

⌈

⌈

**4.16.1 [RS\_BRF\_04000] AUTOSAR documentation shall support traceability**

specification items of the different abstraction levels in AUTOSAR

*Description:* AUTOSAR documentation shall support traceability between the

items are introduced

analysis

*Rationale:* Consistency and quality assurance

**documentation guidelines**

terminology

processes

*Supporting Material:* ISO 26262-8 Chapter 6.4; IEEE Std 830

*Rationale:* Traceability is required by ISO 26262. Provide reason why specification

*Use Case:* Requirements, acceptance test and safety related traceability. Impact

**4.16.2 [RS\_BRF\_04008] AUTOSAR documentation shall support consistency** 

*Description:* AUTOSAR documentation shall provide means to ensure consistency and

*Use Case:* Generation of specification parts out of shared models. AUTOSAR internal

*Description:* AUTOSAR shall provide modeling and documentation guidelines that help

*Rationale:* The use of standardized description and specification enables to establish a

common and harmonized understanding of the specified items

the document owner to create consistent and harmonized specifications and

quality of its specifications

**4.16.3 [RS\_BRF\_04016] AUTOSAR shall support modeling and** 

*Use Case:* Common structure of AUTOSAR specification, glossary

79 of 82 Document ID 294: AUTOSAR\_RS\_Features - AUTOSAR confidential -

*Description:* AUTOSAR shall support guidance for applying the specifications that show

**4.16.4 [RS\_BRF\_04024] AUTOSAR shall support guidance for applying the** 

how to instantiate selected artifacts of the AUTOSAR standard

*Rationale:* Clarification of specification by examples. Improve interoperability of

software and tool

*Use Case:* Blueprints

*Dependencies:* -- *Supporting Material:* --

⌋ (RS\_Main\_00290)

80 of 82 Document ID 294: AUTOSAR\_RS\_Features - AUTOSAR confidential -

<span id="page-80-0"></span>**5 Not applicable requirements**

RS\_Main\_00270)

**[RS\_BRF\_NA\_1]** ⌈This requirement references all process related main requirements which are not applicable for the Basic AUTOSAR Feature list.⌋(RS\_Main\_00030, RS\_Main\_00490, RS\_Main\_00290, RS\_Main\_00350)

**[RS\_BRF\_NA\_2]** ⌈This requirement references all non-functional main requirements which are not applicable for the Basic AUTOSAR Feature list. ⌋(RS\_Main\_00120,

**[RS\_BRF\_NA\_3]** ⌈This requirement references all methodology related main requirements which are currently not applicable to the current subset of BSW and RTE features. A future version of this document, with methodology related features integrated, is expected to implement them.⌋(RS\_Main\_00160, RS\_Main\_00180,

RS\_Main\_00300, RS\_Main\_00080, RS\_Main\_00310, RS\_Main\_00320, RS\_Main\_00340, RS\_Main\_00360, RS\_Main\_00250, RS\_Main\_00251)

81 of 82 Document ID 294: AUTOSAR\_RS\_Features - AUTOSAR confidential -

<span id="page-81-0"></span>**6 References**

<span id="page-81-2"></span>**[GLOSSARY]** AUTOSAR Glossary, AUTOSAR\_TR\_Glossary.pdf

**[ISO 10681]** Road vehicles -- Communication on FlexRay

(DoIP)

**[ISO 11898]** Road vehicles -- Controller area network (CAN)

**[ISO 14229]** Road vehicles -- Unified diagnostic services (UDS)

Network (DoCAN, UDS on CAN)

**[ISO 17987]** Road vehicles -- Local Interconnect Network (LIN)

**[ISO 26262]** Road vehicles -- Functional safety

<span id="page-81-1"></span>**[TPS\_STDT]** AUTOSAR Standardization Template,

requirements

**[ISO 13400]** Road vehicles -- Diagnostic communication over Internet Protocol

**[ISO 15031]** Road vehicles -- Communication between vehicle and external equipment for emissions-related diagnostics

**[ISO 15765]** Road vehicles -- Diagnostic communication over Controller Area

**[ISO 17356]** Road vehicles -- Part 3: OSEK/VDX Operating System (OS)

**[ISO 27145]** Road vehicles -- Implementation of WWH-OBD communication

**[SAE J1939]** Serial Control and Communications Heavy Duty Vehicle Network

AUTOSAR\_TPS\_StandardizationTemplate.pdf

<span id="page-81-3"></span>**[RS\_MAIN]** AUTOSAR Main Requirements, AUTOSAR\_RS\_Main.pdf

82 of 82 Document ID 294: AUTOSAR\_RS\_Features - AUTOSAR confidential -