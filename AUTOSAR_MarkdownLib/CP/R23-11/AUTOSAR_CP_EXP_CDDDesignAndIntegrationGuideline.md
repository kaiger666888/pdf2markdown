**Document Title** Complex Driver design and

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R23-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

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

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 622

integration guideline

• No content changes

• No content changes

published

module

5

1 of 24 Document ID 622: AUTOSAR\_CP\_EXP\_CDDDesignAndIntegrationGuideline

4.1 and 7.3.2

• Update for Module IDs for

non-AUTOSAR BSW modules

• Add a note in the 7.3.8 chapter

• Adapt the 7.3.9 chapter title

• Update for Module ID

• Add chapter to interface with StbM

• Changed Document Status from Final to

• Remove SWS\_EcuMfixed in Chapters

• Update of the figure which describes the header files hierarchy of a CDD module

• Update for Default Error Tracer

• Update of CDD code files chapter

• Removed chapters on change

• Re-entrancy of interfaces

• Update for TcpIp

documentation

4

Administration • Initial release

2 of 24 Document ID 622: AUTOSAR\_CP\_EXP\_CDDDesignAndIntegrationGuideline

AUTOSAR Release Management

AUTOSAR Release Management

Administration

2015-07-31 4.2.2

2014-10-31 4.2.1

2014-03-31 4.1.3 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 24 Document ID 622: AUTOSAR\_CP\_EXP\_CDDDesignAndIntegrationGuideline

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction](#page-5-0) 6

[2 Definition of terms and acronyms](#page-6-0) 7

[3 Conventions to be used](#page-7-0) 8

[4 Related Documentation](#page-8-0) 9

[5 Introduction to CDD](#page-10-0) 11

[6 CDD design recommendations](#page-11-0) 12

[6.1 Documentations](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [6.1.1 User's Manual](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [6.1.1.1 Module ID](#page-11-3) . . . . . . . . . . . . . . . . . . . . . . . . . 12

[6.2 Implementation](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [6.3 CDD Files](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [6.3.1 Code file\(s\)](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [6.3.2 Header file\(s\)](#page-12-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [6.3.3 Recommended files structure](#page-13-0) . . . . . . . . . . . . . . . . . . . 14 [6.3.4 Coherence checks](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . 15 [6.4 Behaviour and Interfaces description](#page-14-1) . . . . . . . . . . . . . . . . . . . . 15 [6.5 Parameters configuration](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 16

[7 Interfacing to other modules](#page-16-0) 17

[7.1 Interfacing to Rte and SW-C](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . 17 [7.2 Interfacing to libraries](#page-16-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [7.3 Interfacing to standard BSW modules](#page-16-3) . . . . . . . . . . . . . . . . . . . . 17 [7.3.1 Interfacing with MCAL modules](#page-17-0) . . . . . . . . . . . . . . . . . . 18 [7.3.2 Interfacing with BSW Mode Manager & ECU State Manager](#page-17-1) . 18 [7.3.3 Interfacing with Memory Stack](#page-18-0) . . . . . . . . . . . . . . . . . . 19 [7.3.4 Interfacing with Watchdog Stack](#page-18-1) . . . . . . . . . . . . . . . . . 19 [7.3.5 Interfacing with Communication Stack](#page-18-2) . . . . . . . . . . . . . . 19 [7.3.5.1 Interfacing with PDU Router](#page-19-0) . . . . . . . . . . . . . . . 20 [7.3.5.2 Interfacing <Bus> Interfaces modules](#page-19-1) . . . . . . . . . 20 [7.3.5.3 Interfacing with Com Module](#page-19-2) . . . . . . . . . . . . . . 20 [7.3.5.4 Interfacing with Com Manager](#page-20-0) . . . . . . . . . . . . . . 21 [7.3.5.5 Interfacing with Network Management Interface module2](#page-20-1)1 [7.3.5.6 Interfacing with TCP/IP module](#page-20-2) . . . . . . . . . . . . . 21 [7.3.6 Interfacing with XCP module](#page-20-3) . . . . . . . . . . . . . . . . . . . 21 [7.3.7 Interfacing with Diagnostic Log and Trace](#page-21-0) . . . . . . . . . . . . 22

[7.3.8 Interfacing with Default Error Tracer and Diagnostic Event](#page-21-1)

4 of 24 Document ID 622: AUTOSAR\_CP\_EXP\_CDDDesignAndIntegrationGuideline

[Manager](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22

[4.1 Input documents & related standards and norms](#page-8-1) . . . . . . . . . . . . . 9

[1.1 Scope of Document](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6

[2.1 Glossary of terms](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7

**Contents**

[7.3.9 Interfacing with OS](#page-21-2) . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.3.10 Interfacing with StbM module](#page-22-0) . . . . . . . . . . . . . . . . . . . 23 [7.4 CDD in multi-cores system](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.5 CDD module of the MCAL](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 24

5 of 24 Document ID 622: AUTOSAR\_CP\_EXP\_CDDDesignAndIntegrationGuideline

<span id="page-5-0"></span>**1 Introduction**

<span id="page-5-1"></span>**1.1 Scope of Document**

The purpose of this document is to:

AUTOSAR architecture.

• Give an overview of Complex Driver (CDD)

This document is aimed at developers and integrators of CDD.

• Give recommendations for implementation and integration of a CDD within

6 of 24 Document ID 622: AUTOSAR\_CP\_EXP\_CDDDesignAndIntegrationGuideline

Complex Driver, but is not limited to drivers.

*Requirements on Basic Software Modules*

<span id="page-6-0"></span>**2 Definition of terms and acronyms**

in the AUTOSAR glossary, must appear in a local glossary.

*Abbreviation / Acronym Description*

*Term Definition*

<span id="page-6-1"></span>**2.1 Glossary of terms**

Acronyms and abbreviations, which have a local scope and therefore are not contained

CDD CDD used to be the acronym for Complex Device Driver or

The glossary of terms is available in the document [\[1\]](#page-8-2) *AUTOSAR Glossary*.

<MODULENAME> This term is defined in the document [\[2\]](#page-8-3) *General*

7 of 24 Document ID 622: AUTOSAR\_CP\_EXP\_CDDDesignAndIntegrationGuideline

In requirements, the following specific semantics shall be used (based on the Internet

The key words "MUST", "MUST NOT", "REQUIRED", "SHALL", "SHALL NOT", "SHOULD", "SHOULD NOT", "RECOMMENDED", "MAY", and "OPTIONAL" in this

Note that the requirement level of the document in which they are used modifies the

nition is an absolute requirement of the specification due to legal issues.

is an absolute prohibition of the specification due to legal issues.

an absolute requirement of the specification.

another vendor may omit the same item.

• MUST: This word, or the adjective "LEGALLY REQUIRED", means that the defi-

• MUST NOT: This phrase, or the phrase "MUST NOT", means that the definition

• SHALL: This phrase, or the adjective "REQUIRED", means that the definition is

• SHALL NOT: This phrase means that the definition is an absolute prohibition of

• SHOULD: This word, or the adjective "RECOMMENDED", means that there may exist valid reasons in particular circumstances to ignore a particular item, but the full implications must be understood and carefully weighed before choosing a

• SHOULD NOT: This phrase, or the phrase "NOT RECOMMENDED", means that there may exist valid reasons in particular circumstances when the particular behavior is acceptable or even useful, but the full implications should be understood and the case carefully weighed before implementing any behavior described with

• MAY: This word, or the adjective "OPTIONAL", means that an item is truly optional. One vendor may choose to include the item because a particular marketplace requires it or because the vendor feels that it enhances the product while

An implementation, which does not include a particular option, SHALL be prepared to interoperate with another implementation, which does include the option, though perhaps with reduced functionality. In the same vein an implementation, which does include a particular option, SHALL be prepared to interoperate with another implementation, which does not include the option (except, of course, for the feature the option

8 of 24 Document ID 622: AUTOSAR\_CP\_EXP\_CDDDesignAndIntegrationGuideline

<span id="page-7-0"></span>**3 Conventions to be used**

document are to be interpreted as follows.

Engineering Task Force IETF).

force of these words.

the specification.

different course.

this label.

provides.)

<span id="page-8-0"></span>**4 Related Documentation**

AUTOSAR\_FO\_TR\_Glossary

<span id="page-8-4"></span>[3] Layered Software Architecture

<span id="page-8-5"></span>[4] List of Basic Software Modules

<span id="page-8-7"></span>[6] Specification of Standard Types

<span id="page-8-11"></span>[10] Specification of ECU Configuration

<span id="page-8-12"></span>[11] Specification of ECU State Manager

<span id="page-8-13"></span>[12] Specification of Watchdog Manager

AUTOSAR\_CP\_SWS\_PDURouter

<span id="page-8-16"></span>[15] Specification of Communication Manager AUTOSAR\_CP\_SWS\_COMManager

<span id="page-8-17"></span>[16] Specification of Network Management Interface

AUTOSAR\_CP\_SWS\_NetworkManagementInterface

9 of 24 Document ID 622: AUTOSAR\_CP\_EXP\_CDDDesignAndIntegrationGuideline

<span id="page-8-14"></span>[13] Specification of PDU Router

<span id="page-8-15"></span>[14] Specification of Communication AUTOSAR\_CP\_SWS\_COM

<span id="page-8-18"></span>[17] Specification of TCP/IP Stack

AUTOSAR\_CP\_SRS\_BSWGeneral

AUTOSAR\_CP\_TR\_BSWModuleList

AUTOSAR\_CP\_SWS\_BSWGeneral

AUTOSAR\_CP\_SWS\_StandardTypes

AUTOSAR\_CP\_SWS\_PlatformTypes

<span id="page-8-9"></span>[8] Specification of Communication Stack Types

<span id="page-8-10"></span>[9] Basic Software Module Description Template

AUTOSAR\_CP\_TPS\_ECUConfiguration

AUTOSAR\_CP\_SWS\_ECUStateManager

AUTOSAR\_CP\_SWS\_WatchdogManager

<span id="page-8-6"></span>[5] General Specification of Basic Software Modules

<span id="page-8-8"></span>[7] Specification of Platform Types for Classic Platform

AUTOSAR\_CP\_SWS\_CommunicationStackTypes

AUTOSAR\_CP\_TPS\_BSWModuleDescriptionTemplate

<span id="page-8-2"></span>[1] Glossary

<span id="page-8-1"></span>**4.1 Input documents & related standards and norms**

<span id="page-8-3"></span>[2] General Requirements on Basic Software Modules

AUTOSAR\_CP\_EXP\_LayeredSoftwareArchitecture

AUTOSAR\_CP\_SWS\_TcpIp

<span id="page-9-1"></span>[19] Specification of Operating System AUTOSAR\_CP\_SWS\_OS

<span id="page-9-0"></span>[18] Description of the AUTOSAR standard errors AUTOSAR\_CP\_EXP\_ErrorDescription

<span id="page-9-2"></span>[20] Specification of Synchronized Time-Base Manager

AUTOSAR\_CP\_SWS\_SynchronizedTimeBaseManager

10 of 24 Document ID 622: AUTOSAR\_CP\_EXP\_CDDDesignAndIntegrationGuideline

A Complex Driver is a software entity not standardized by AUTOSAR that can access

According to the document [\[3\]](#page-8-4) *Layered Software Architecture*, a CDD is a specific module located in the Complex Drivers Layer of the Basic SoftWare which interacts

• A CDD may need to interface to modules of the layered software architecture

• A module of the layered software architecture may need to interface to a CDD

**Figure 5.1: CDD in Layered Software Architecture**

The main goal of the CDD is to implement complex sensor evaluation and actuator control with direct access to the microcontroller using specific interrupts and/or complex microcontroller peripherals, external devices (communication transceivers, ASIC...) to

In addition it might be used to implement enhanced services / protocols or encapsu-

Finally, the CDD can serve as mechanism of migration to introduce existing or new

11 of 24 Document ID 622: AUTOSAR\_CP\_EXP\_CDDDesignAndIntegrationGuideline

CDD Implementation might be application, Microcontroler and ECU dependent.

or be accessed via AUTOSAR Interfaces and/or Basic Software Modules APIs.

<span id="page-10-0"></span>**5 Introduction to CDD**

with standard BSW modules or Rte.

• A CDD may need to interface SW-Cs via Rte

fulfill the special functional and timing requirements.

lates legacy functionality of a non-AUTOSAR system.

concepts into the AUTOSAR Software Architecture.

<span id="page-11-0"></span>**6 CDD design recommendations**

take into consideration the following points.

• CDD introduction and overview

• Files structure and dependencies

• Usage limitations and open issues

ues), configuration class.

<span id="page-11-1"></span>**6.1 Documentations**

<span id="page-11-2"></span>**6.1.1 User's Manual**

mation to customers:

eration...)

• Examples

<span id="page-11-3"></span>**6.1.1.1 Module ID**

*Basic Software Modules*.

To interface and ease CDD integration in AUTOSAR architecture, the designer shall

CDD designer shall provide a User's Manual to ease the integration and provide infor-

• Description of the functional operations (initialisation, normal, shutdown, fault op-

• Description of the relationship with and need from other BSW Modules, SchM

• Description of the interfaces (including services): name, description, re-entrancy, parameters (names, types, ranges, values), return value (name, type, range, val-

• Description of the non-functional requirements: timing and behaviour require-

ments, resource usage, behaviour with other BSW modules or SW-C...

• Description of the configuration parameters (names, types, ranges, values).

The range of possible module IDs for CDDs is described in the document [\[4\]](#page-8-5) *List of*

12 of 24 Document ID 622: AUTOSAR\_CP\_EXP\_CDDDesignAndIntegrationGuideline

• Description of the Dem errors, optionally Det errors, debug variables

• Description of the memory mapping needs (Flash, RAM)

• Integration constraints and requirements to other modules

and Rte; e.g. memory blocks from NvM, critical sections to configure.

There are few constraints coming from AUTOSAR regarding CDD implementation. At

• CDD shall protect its critical resources defining critical sections which can be

• CDD may handle its memory sections using the memory mapping mechanisms.

This section is only a recommendation and does not completely define the module files

The code file structure of the CDD module is not fixed, beside the requirements in the document [\[2\]](#page-8-3) *General Requirements on Basic Software Modules* and the document [\[5\]](#page-8-6)

Depending of the need, C objects generated at Link time from configuration may be

Depending of the need, C objects generated at Post Build time from configuration may

If an implementation of the CDD module requires additional code files, it is free to

The following figure contains the defined AUTOSAR header file hierarchy of the CDD

13 of 24 Document ID 622: AUTOSAR\_CP\_EXP\_CDDDesignAndIntegrationGuideline

• CDD shall respect the input specifications [\[2\]](#page-8-3), [\[3\]](#page-8-4), [\[5\]](#page-8-6), [\[6\]](#page-8-7), [\[7\]](#page-8-8), [\[8\]](#page-8-9), [\[9\]](#page-8-10), [\[10\]](#page-8-11).

• CDD mode may be manageable by EcuM and BswM modules.

• CDD may report its errors using Det or Dem modules.

<span id="page-12-0"></span>**6.2 Implementation**

<span id="page-12-1"></span>**6.3 CDD Files**

<span id="page-12-2"></span>**6.3.1 Code file(s)**

include them.

module.

<span id="page-12-3"></span>**6.3.2 Header file(s)**

structure.

handled by SchM or OS mechanisms.

*General Specification on Basic Software Modules*.

placed in **CDD\_<MODULENAME>\_Lcfg.c** file.

be placed in **CDD\_<MODULENAME>\_PBcfg.c** file.

At least, a **CDD\_<MODULENAME>.c** shall be provided.

Interrupt functions may be placed in a **CDD\_<MODULENAME>\_Irq.c**.

Callout functions may be placed in a **CDD\_<MODULENAME>\_Callout.c**.

least:

CDD module shall provide a header file structure, so that users of the CDD module

CDD module may provide a **CDD\_<MODULENAME>\_Cbk.h** header file if some call-

Depending of the need, C objects declarations generated from configuration may be placed in **CDD\_<MODULENAME>\_Cfg.h**, **CDD\_<MODULENAME>\_PBcfg.h**,

If an implementation of the CDD module requires additional header files, it is free to include them. The header files are self contained, that means they will include all other

CDD module may include **<Mip>\_MemMap.h** header file if some memory mapping

CDD module may include **Rte\_CDD\_<MODULENAME>.h** header file if interfaces to

The following figure describes the basic defined AUTOSAR header files hierarchy of a

**Figure 6.1: Header File Structure for CDD**

14 of 24 Document ID 622: AUTOSAR\_CP\_EXP\_CDDDesignAndIntegrationGuideline

CDD module may include **Det.h** and/or **Dem.h** header files to report errors.

area have to be defined where <Mip> is the Module Implementation Prefix.

needs only to include the **CDD\_<MODULENAME>.h** file.

back functions has to be handled by other BSW modules.

**CDD\_<MODULENAME>\_Lcfg.h** files.

header files which are required by them.

<span id="page-13-0"></span>**6.3.3 Recommended files structure**

the Rte are configured.

CDD module.

The CDD module shall avoid the integration of incompatible (.c or .h) files as defined in

Some CDD not only have interfaces to other BSW modules or clusters, but have also

In these cases a CDD SW-C type is needed to interface the Rte and CDD shall respect the requirements of the document [\[9\]](#page-8-10) *Basic Software Module Description Template*

The more abstract interfaces required here are called AUTOSAR Interfaces which are described by means of the Software Component Template (SWCT), they consist of

The function calls from the Rte into these CDD shall be modelled as RunnableEntities which are also contained in the SWCT. The root class of the SWCT used to describe the RunnableEntities (and a few other things) is called SwcInternal

• Server runnables is prefered to be re-entrant: can be invoked con-

• Runnables signature to be: void or StdReturnType RunnableName(void

15 of 24 Document ID 622: AUTOSAR\_CP\_EXP\_CDDDesignAndIntegrationGuideline

the document [\[5\]](#page-8-6) *General Specification on Basic Software Modules*.

more abstract interfaces accessed from application SW-Cs via the Rte.

• Description of internal behaviour and runnable Entities

• Description of the required triggered events of runnable Entities

• Description of exclusive Areas for shared resources protection

The root classes of the SWCT used to describe these elements for CDD are

Hints: CDD runnables should be designed to reduce Rte overhead, e.g.

<span id="page-14-1"></span>**6.4 Behaviour and Interfaces description**

<span id="page-14-0"></span>**6.3.4 Coherence checks**

This description file should contain:

• Types and ports interfaces

• Memory mapping

curently = TRUE.

or parameters)

Behavior.

• Description of the CDD services

ports, port interfaces and their further detailing.

ComplexDeviceDriverSwComponentType.

If parameters has to be configured using an AUTOSAR GCE, CDD shall respect the

• AUTOSAR and Software versions of the modules shall be identified by the con-

• Det should not be included for production phase, so a parameter is needed in the

16 of 24 Document ID 622: AUTOSAR\_CP\_EXP\_CDDDesignAndIntegrationGuideline

requirements of the document [\[10\]](#page-8-11) *Specification of ECU Configuration*.

configuration to deactivate the error report.

<span id="page-15-0"></span>**6.5 Parameters configuration**

At Least:

figuration file.

<span id="page-16-0"></span>**7 Interfacing to other modules**

CDD may need to interface to SW-Cs through the Rte:

<span id="page-16-1"></span>**7.1 Interfacing to Rte and SW-C**

AUTOSAR (AUTOSAR interface).

Refer to previous chapter [6.4](#page-14-1) .

<span id="page-16-2"></span>**7.2 Interfacing to libraries**

CDD can use AUTOSAR libraries.

TOSAR module.

Router.

tions against a corruption or a loss of data.

<span id="page-16-3"></span>**7.3 Interfacing to standard BSW modules**

the case, the following recommendations apply:

This section describes the relations to other modules within the basic software.

• Required ports and interfaces shall be specified and implemented according to

• In some cases, CDD has to use some port specific parameters defined by Rte.

Example: CDD can use E2E library mechanism to transmit the communication protec-

CDD may need to interface to other modules in the layered software architecture, or modules in the layered software architecture may need to interface to a CDD. If this is

CDD shall offer interface(s) which can be generically configured by the accessing AU-

A typical example is the PDU Router: a CDD may implement the interface module of a new bus system. This is already taken care of within the configuration of the PDU

This is only allowed if the respective modules of the layered software architecture offer the interfaces, and are prepared to be accessed by a CDD. Usually this means that:

17 of 24 Document ID 622: AUTOSAR\_CP\_EXP\_CDDDesignAndIntegrationGuideline

• CDD shall take care of re-entrancy of interfaces. For non-re-entrant interfaces only one caller can access the interface. For conditionally re-entrant interfaces several callers may access the interface concurrently if they use different IDs.

**Interfacing from modules of the layered software architecture to CDD:**

**Interfacing from a CDD to modules of the layered software architecture:**

• If call back routines are used, the names are configurable

In case of multi core architectures, refer to chapter [7.4](#page-22-1) .

In general, it is possible to access the following modules:

<span id="page-17-0"></span>**7.3.1 Interfacing with MCAL modules**

ECU State Manager should be used for:

BSW Mode Manager should be used for:

• CDD modes changed management

modules.

modules.

*ager*.

allowed because DIO services are not re-entrant).

• No upper module exists which does a management of states of the module (parallel access would change states without being noticed by the upper module)

CDD shall provide all configuration parameters which are necessary to satisfy other AUTOSAR modules which rely on the information, e.g. if Dem is called to report production errors, the Dem error codes must be defined and referenced inside the CDD configuration in line with the configuration standard for Dem error code definition.

CDD may directly access to microcontroller resources (e.g. a hardware timer). CDD should use the MCAL if the needed resource is managed by a MCAL module and if there are no specific constraints (e.g. real time need). This is highly recommended to avoid conflicts (e.g. Parallel access to the same group/channel/etc. is mostly not

In this case, CDD shall use the standard API of the MCAL modules to access MCAL

The EcuM and the BSW Mode Manager shall be the exclusive access points to the

• Init and De-Init functions shall be exclusively called by the EcuM and/or the BswM

• If a CDD handles a wakeup source, it must follow the protocol for handling wakeup events specified in the document [\[11\]](#page-8-12) *Specification of ECU State Man-*

• The BswM (which is on the master core) ascertains that the ECU should be shutdown and distributes an appropriate mode switch to each core. The CDD on the slave cores must catch this mode switch, de-initialize appropriately and send

18 of 24 Document ID 622: AUTOSAR\_CP\_EXP\_CDDDesignAndIntegrationGuideline

<span id="page-17-1"></span>**7.3.2 Interfacing with BSW Mode Manager & ECU State Manager**

appropriate signals to the BswM to indicate their readiness.

mode management in case the ECU State Manager is used.

Direct access outside NVRAM manager is possible if it is exclusively managed by CDD. If CDD uses the standard memory stack, the NVRAM Manager is the exclusive access

The Watchdog manager may supervise the execution of one or more runnables of a CDD as supervised entities. The watchdog manager shall be configured and CDD runnable shall call Watchdog API as described in the document [\[12\]](#page-8-13) *Specification of*

CDD should not interact directly with the watchdog manager but through the Rte de-

Usually, the Rte is responsible for propagating Checkpoint information from Supervised Entities in CDD to the Watchdog Manager module. The Watchdog Manager module uses the services of the Runtime Environment to inform CDD about changes in the

To control the state-dependent behavior of CDD, the Rte provides the mechanism of mode ports. A mode manager can switch between different modes that are defined in the mode port. The CDD that connects to the mode port can use the mode information

• The CDD can declare Runnables that are started or stopped by the Rte because

In case of failure, the Watchdog Manager may inform the CDD Supervised Entity about supervision failures via the Rte Mode mechanism. The CDD Supervised Entity may

• It is possible to interface to the PDU Router module to handle IPDU.

19 of 24 Document ID 622: AUTOSAR\_CP\_EXP\_CDDDesignAndIntegrationGuideline

point to the memory stack: CDD shall use the NVM's API to access memory.

The Watchdog Manager is the exclusive access point to the watchdog stack.

• The CDD can query the current mode via the mode port.

<span id="page-18-0"></span>**7.3.3 Interfacing with Memory Stack**

<span id="page-18-1"></span>**7.3.4 Interfacing with Watchdog Stack**

*Watchdog Manager*.

supervision status.

of mode changes.

then take its actions to recover from that failure.

<span id="page-18-2"></span>**7.3.5 Interfacing with Communication Stack**

• It is possible to interface to the <Bus> Interface.

• It is possible to interface to the NM module.

• It is possible to interface the TcpIp module.

Several access points are possible:

fined ports.

in two ways:

• It is possible to directly interface to Com module as it is possible to have signal

Generally, it is not suitable to mix the access points, i.e. use PduR access at the same

CDD which handles communication and may trigger transmission of PDUs should provide an API to enable/disable transmission. This will e.g. enable the Dcm to disable the whole communication in a corresponding diagnostic request. These functions provided by the CDD may be called in the configured action list which is linked to this function. For example to these functions, refer to similar API within the communication stack.

The PduR is the exclusive bus and protocol independent access point to the commu-

When CDD Interacts with the PduR, one container per CDD shall be configured within

The <Bus> Interfaces modules are the exclusive bus specific access point to the com-

When CDD interacts with <Bus> Interface, CDD uses the access functions defined for <Bus> Interface and <Bus> Interface callbacks shall be configured according to CDD needs. <Bus> Interface shall be configured to include **CDD\_<MODULENAME>\_**

If CDD handles Com signals, CDD shall use standard APIs of the Com module or Rte

20 of 24 Document ID 622: AUTOSAR\_CP\_EXP\_CDDDesignAndIntegrationGuideline

Refer to the document [\[14\]](#page-8-15) *Specification of Communication* to get more details.

CDD shall use standard APIs of the <Bus> Interfaces modules to access IPDU.

Refer to <BUS> Interface specifications and user's manual for details.

Refer to the document [\[13\]](#page-8-14) *Specification of PDU Router* to get more details.

CDD shall use standard APIs of the PduR module to access IPDU.

interface.

nication stack for IPDU.

the PduR.

munication stack.

**Cbk.h** header file.

define to access signals.

time as Com access or <Bus> Interface.

<span id="page-19-0"></span>**7.3.5.1 Interfacing with PDU Router**

<span id="page-19-1"></span>**7.3.5.2 Interfacing <Bus> Interfaces modules**

<span id="page-19-2"></span>**7.3.5.3 Interfacing with Com Module**

If CDD uses Com signals, CDD shall use standard APIs of the Com Manager to request

If CDD handles a <Bus> which is not AUTOSAR Standard, <Bus> States should be

Refer to the document [\[15\]](#page-8-16) *Specification of Communication Manager* to get more de-

If CDD handle a <Bus> which is not AUTOSAR Standard, <Bus> States should be

The <Bus>Nm\_CDD should provide services to the Network Manager to manage <Bus>

Refer to the document [\[16\]](#page-8-17) *Specification of Network Management Interface* to get more

The TcpIp module is the exclusive socket-based access point to the communication

If CDD handle a <Bus> which is not AUTOSAR Standard, XCP can interface <Bus>\_

• <Xcp\_CddTxConfirmation> : API to confirm the successful transmission of

• <Xcp\_CddRxIndication> : API API called by the CDD to indicate a successful

The XCP module shall be configured to allow CDD functionalities: XcpOnCddEnabled

21 of 24 Document ID 622: AUTOSAR\_CP\_EXP\_CDDDesignAndIntegrationGuideline

CDD shall use standard APIs of the TCP/IP module to access sockets.

The XCP module offers configurable interfaces to be used by CDD:

• <Cdd\_Transmit> : API to request the sending of a PDU via CDD

Refer to the document [\[17\]](#page-8-18) *Specification of TCP/IP Stack* to get more details.

<span id="page-20-0"></span>**7.3.5.4 Interfacing with Com Manager**

handled by a <Bus>Nm\_CDD module.

<span id="page-20-2"></span>**7.3.5.6 Interfacing with TCP/IP module**

<span id="page-20-3"></span>**7.3.6 Interfacing with XCP module**

CDD to forward the data.

the PDU

reception of a LPDU.

parameter shall be activated.

handled by ComM to coordinate bus communication stack.

<span id="page-20-1"></span>**7.3.5.5 Interfacing with Network Management Interface module**

a "Communication Mode".

tails.

States.

details.

stack.

If needed, CDD may call callback function Xcp\_<module>RxIndication.

If CDD handle a <Bus> which is not AUTOSAR Standard, Dlt can interface <Bus>\_

The Dlt forwards the data to the Dcm or a CDD which uses a serial interface for exam-

Dlt does not define a specific communication interface. The Dlt specification defines an API to an internal Dlt communication module. It is up to the implementer, how this communication module is implemented and how it communicates with a possible CDD

<span id="page-21-1"></span>**7.3.8 Interfacing with Default Error Tracer and Diagnostic Event Manager**

CDD shall report errors using Det, Dem as described in the document [\[18\]](#page-9-0) *Description*

CDD shall react as any BSW modules. Error ID shall be defined locally in the CDD

Note: For calls to the Det the module id and/or the instance id parameter can be used

Usually, only the BSW Scheduler and the Rte shall use OS objects or OS services. Therefore, the CDD should only access to GetCounterValue and GetElapsed

The OS can be accessed by CDD as long as the used OS objects are not used by

OS can notify CDD by OsRestartTask that an OS-Application has been terminated

22 of 24 Document ID 622: AUTOSAR\_CP\_EXP\_CDDDesignAndIntegrationGuideline

Refer to the document [\[19\]](#page-9-1) *Specification of Operating System* to get more details.

another BSW module, e.g. CDD could create an OS alarm and use it.

and restarted. The CDD will then have to take appropriate clean-up actions.

<span id="page-21-0"></span>**7.3.7 Interfacing with Diagnostic Log and Trace**

CDD shall use standard APIs of the Det & Dem modules.

module. CDD is responsible for initiating an internal recovery.

CDD to forward the data.

(e.g. Serial or USB).

*of the AUTOSAR standard errors*.

to distinguish between different CDDs.

CounterValue services of the OS.

<span id="page-21-2"></span>**7.3.9 Interfacing with OS**

ple.

If a CDD module implements a user defined Timebase Provider, i.e., if it handles Global Time Synchronization messages, the CDD module shall use the StbM module API:

• StbM\_GetCurrentTimeRaw, StbM\_GetCurrentTimeDiff to calculate time

• StbM\_BusSetGlobalTime to forward time base values received on the bus to

This interface is currently limited to Timebase Providers without HW time stamping. Refer to the document [\[20\]](#page-9-2) *Specification of Synchronized Time Base Manager* for de-

Relevant details of the configuration of the CDD module for Global Time Synchronization are specified by the container CddGlobalTimeContribution in the CDD's module definition. Refer to the document [\[10\]](#page-8-11) *Specification of the ECU Configuration*.

In case of multi core architectures, CDD can reside on any core(s) respecting the

• Consequently, if the CDD needs to access standardized interfaces of the BSW, it

• In case a CDD resides on a different core, it can use the normal port mechanism to access AUTOSAR interfaces and standardized AUTOSAR interfaces. This invokes the Rte, which uses the IOC mechanism of the operating system to transfer

• However, if the CDD needs to access standardized interfaces of the BSW and

where the CDD resides and forward the call to the other core

23 of 24 Document ID 622: AUTOSAR\_CP\_EXP\_CDDDesignAndIntegrationGuideline

of the operating system similar to what the Rte does.

**–** either a satellite providing the standardized interface can run on the core

**–** or a stub part of the CDD needs to be implemented on the other core, and communication needs to be organized CDD-local using the IOC mechanism

• Crossing partition and core boundaries is permitted for module

internal communication only, using a master/satellite implementation.

• StbM\_GetCurrentTime to read latest time base value from StbM

<span id="page-22-0"></span>**7.3.10 Interfacing with StbM module**

<span id="page-22-1"></span>**7.4 CDD in multi-cores system**

CDD can be used in multi-cores architecture.

needs to reside on the same core.

does not reside on the same core,

requests to the other core.

base value updates

StbM

tails about the API.

following rules:

• Additionally, in the latter case the initialization part of the CDD also needs to

CDD for microcontroller driver can be performed but it cannot access to other standard

24 of 24 Document ID 622: AUTOSAR\_CP\_EXP\_CDDDesignAndIntegrationGuideline

In general, if some limitations are applied to a specific layer, it applies also to CDD.

reside in the stub part on the different core.

module as it is in the lower layer except Det, Dem, SchM...

<span id="page-23-0"></span>**7.5 CDD module of the MCAL**