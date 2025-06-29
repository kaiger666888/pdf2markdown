Adapt the 7.3.9 chapter title

module

Update for Module ID

Update for TcpIp

documentation

Initial release

Re-entrancy of interfaces

Add chapter to interface with StbM

Update for Default Error Tracer

 Update of CDD code files chapter Removed chapter(s) on change

**Document Title** Complex Driver design and

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Administration

Administration

**Document Identification No** 622

**Document Status** Final

**Part of Standard Release** 4.3.1

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2014-03-31 4.1.3 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

integration guideline

1 of 21 Document ID 622: AUTOSAR\_EXP\_CDDDesignAndIntegrationGuideline - AUTOSAR confidential -

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the companies that have contributed to it shall not be liable for any use of the work.

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission

The work has been developed for automotive applications only. It has neither been

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

this work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

in writing from the publisher.

2 of 21 Document ID 622: AUTOSAR\_EXP\_CDDDesignAndIntegrationGuideline - AUTOSAR confidential -

<span id="page-3-0"></span>**1 Scope of Document**

**1.1 Limitations**

status "obsolete" in release 4.3.1.

The purpose of this document is to:

AUTOSAR architecture.

Give an overview of Complex Driver (CDD)

<span id="page-3-1"></span>This document is aimed at developers and integrators of CDD.

Give recommendations for implementation and integration of a CDD within

The referenced deliverable AUTOSAR\_SWS\_ECUStateManagerFixed is set to

4 of 21 Document ID 622: AUTOSAR\_EXP\_CDDDesignAndIntegrationGuideline - AUTOSAR confidential -

Driver or Complex Driver, but is not limited to drivers.

*General Requirements on Basic Software Modules*

<span id="page-4-0"></span>**2 Acronyms and abbreviations**

*Abbreviation / Acronym Description*

*Term Definition*

<span id="page-4-1"></span>**2.1 Glossary of terms**

Acronyms and abbreviations, which have a local scope and therefore are not

CDD CDD used to be the acronym for Complex *Device*

The glossary of terms is available in the document [\[1\]](#page-6-1) *AUTOSAR Glossary*.

**<MODULENAME>** This term is defined in the document [\[4\]](#page-6-1) *AUTOSAR* 

contained in the AUTOSAR glossary, must appear in a local glossary.

5 of 21 Document ID 622: AUTOSAR\_EXP\_CDDDesignAndIntegrationGuideline - AUTOSAR confidential -

In requirements, the following specific semantics shall be used (based on the

The key words "MUST", "MUST NOT", "REQUIRED", "SHALL", "SHALL NOT", "SHOULD", "SHOULD NOT", "RECOMMENDED", "MAY", and

SHALL NOT: This word means that the sentence is an absolute

respect the requirement of the original AUTOSAR specification. MUST: This word means that the sentence is an absolute requirement of an AUTOSAR specification due to legal issues. Consequently, designer shall respect the requirement of the original AUTOSAR

MUST NOT: This phrase means that the sentence is an absolute

prohibition of the specification due to legal constraints. Consequently, designer shall respect the requirement of the original AUTOSAR

 SHOULD: This word, or the adjective "RECOMMENDED", mean that there may exist valid reasons in particular circumstances to ignore a particular item, but the full implications must be understood and

 SHOULD NOT: This phrase, or the phrase "NOT RECOMMENDED" mean that there may exist valid reasons in particular circumstances when the particular behavior is acceptable or even useful, but the full implications should be understood and the case carefully weighed

 MAY: This word, or the adjective "OPTIONAL", means that an item is truly optional. One vendor may choose to include the item because a particular marketplace requires it or because the vendor feels that it enhances the product while another vendor may omit the same item. An implementation, which does not include a particular option, MUST be prepared to interoperate with another implementation, which does include the option, though perhaps with reduced functionality. In the same vein an implementation, which does include a particular option, MUST be prepared to interoperate with another implementation, which does not include the option (except, of course, for the feature the option

before implementing any behavior described with this label.

carefully weighed before choosing a different course.

requirement of the original AUTOSAR specification.

 SHALL: This word means that the sentence is an absolute requirement of an AUTOSAR specification. Consequently, designer shall respect the

prohibition of an AUTOSAR specification. Consequently, designer shall

<span id="page-5-0"></span>**3 Conventions to be used**

specification.

specification.

provides.)

Internet Engineering Task Force IETF).

"OPTIONAL" in this document are to be interpreted as:

6 of 21 Document ID 622: AUTOSAR\_EXP\_CDDDesignAndIntegrationGuideline - AUTOSAR confidential -

<span id="page-6-1"></span><span id="page-6-0"></span>**4 Related documentation**

**4.1 Input documents** 

[2] List of Basic Software Modules AUTOSAR\_TR\_BSWModuleList.pdf

AUTOSAR\_SRS\_BSWGeneral.pdf

AUTOSAR\_SWS\_BSWGeneral.pdf

[6] Specification of Standard Types AUTOSAR\_SWS\_StandardTypes.pdf

[7] Specification of Platform Types AUTOSAR\_SWS\_PlatformTypes.pdf

[9] Model Persistence Rules for XML AUTOSAR\_TR\_XMLPersistenceRules.pdf

Templates specification documents:

Module reference documents

[11] Specification of ECU Configuration AUTOSAR\_TPS\_ECUConfiguration.pdf

AUTOSAR\_SWS\_ECUStateManagerFixed.pdf

AUTOSAR\_SWS\_ECUStateManager.pdf

[13] Specification of ECU State Manager (flexible)

[3] AUTOSAR Layered Software Architecture

[5] General Specification on BSW modules

[8] Specification of Communication Stack Types AUTOSAR\_SWS\_CommunicationStackTypes.pdf

[10] Specification of BSW Module Description Template AUTOSAR\_TPS\_BSWModuleDescriptionTemplate.pdf

[12] Specification of ECU State Manager with fixed state machine

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

[4] AUTOSAR General Requirements on Basic Software Modules

General inputs:

[1] AUTOSAR Glossary AUTOSAR\_TR\_Glossary.pdf

7 of 21 Document ID 622: AUTOSAR\_EXP\_CDDDesignAndIntegrationGuideline - AUTOSAR confidential -

[14] Specification of Watchdog Manager AUTOSAR\_SWS\_Watchdog Manager.pdf

[15] Specification of Operating System

[16] Specification of Default Error Tracer AUTOSAR\_SWS\_DefaultErrorTracer.pdf

AUTOSAR\_EXP\_ErrorDescription.pdf

AUTOSAR\_SWS\_MultiCoreOS.pdf

[21] Specification of Memory Mapping AUTOSAR\_SWS\_MemoryMapping.pdf

[22] Specification of PDU Router AUTOSAR\_SWS\_PDURouter.pdf

AUTOSAR\_SWS\_COM.pdf

[23] Specification of Communication

AUTOSAR\_SWS\_COMManager.pdf

[26] Specification of TCP/IP Stack

AUTOSAR\_SWS\_TcpIp.pdf

*BSW modules*.

[24] Specification of Communication Manager

<span id="page-7-0"></span>**4.2 Related standards and norms**

[25] Specification of Network Management Interface AUTOSAR\_SWS\_NetworkManagementInterface.pdf

[27] Specification of Synchronized Time Base Manager AUTOSAR\_SWS\_SynchronizedTimeBaseManager.pdf

[20] Specification of Rte AUTOSAR\_SWS\_RTE.pdf

[17] Specification of Diagnostic Event Manager AUTOSAR\_SWS\_DiagnosticEventManager

[18] Description of the AUTOSAR standard errors

[19] Specification of Multi-Core OS Architecture

AUTOSAR\_SWS\_OS.pdf

8 of 21 Document ID 622: AUTOSAR\_EXP\_CDDDesignAndIntegrationGuideline - AUTOSAR confidential -

The standards and norms are detailed in the document [\[5\]](#page-6-1) *General Specification on* 

A Complex Driver is a software entity not standardized by AUTOSAR that can access

 A CDD may need to interface to modules of the layered software architecture A module of the layered software architecture may need to interface to a CDD

**RTE**

**ECU Abstraction Layer**

**Microcontroller Abstraction Layer**

**Microcontroller Abstraction Layer**

or be accessed via AUTOSAR Interfaces and/or Basic Software Modules APIs.

According to the document [\[3\]](#page-6-1) *Layered Software Architecture*, a CDD is a specific module located in the Complex Drivers Layer of the Basic SoftWare which interacts

<span id="page-8-0"></span>**5 Introduction to CDD**

with standard BSW modules or Rte.

A CDD may need to interface SW-Cs via Rte

 **Figure 4.2-1: CDD in Layered Software Architecture**

ASIC…) to fulfill the special functional and timing requirements.

encapsulates legacy functionality of a non-AUTOSAR system.

concepts into the AUTOSAR Software Architecture.

CDD Implementation might be application, µC and ECU dependent.

In addition it might be used to implement enhanced services / protocols or

9 of 21 Document ID 622: AUTOSAR\_EXP\_CDDDesignAndIntegrationGuideline - AUTOSAR confidential -

Finally, the CDD can serve as mechanism of migration to introduce existing or new

The main goal of the CDD is to implement complex sensor evaluation and actuator control with direct access to the microcontroller using specific interrupts and/or complex microcontroller peripherals, external devices (communication transceivers,

AUTOSAR CP Release 4.3.1

CDD

**Driver Complex s Layer**

CDD

<span id="page-9-0"></span>**6 CDD design recommendations**

<span id="page-9-1"></span>take into consideration the following points.

<span id="page-9-2"></span>**6.1 Documentations**

information to customers:

operation…)

**6.1.1 User's Manual** 

CDD introduction and overview

Files structure and dependencies

Usage limitations and open issues

**6.1.1.1 Module ID**

Examples

*Modules*.

type, range, values), configuration class.

To interface and ease CDD integration in AUTOSAR architecture, the Designer shall

CDD designer shall provide a User's Manual to ease the integration and provide

Description of the functional operations (initialisation, normal, shutdown, fault

Description of the relationship with and need from other BSW Modules, SchM

entrancy, parameters (names, types, ranges, values), return value (name,

requirements, resource usage, behaviour with other BSW modules or SW-C…

and Rte; e.g. memory blocks from NvM, critical sections to configure.

Description of the interfaces (including services): name, description, re-

Description of the non-functional requirements: timing and behaviour

Description of the Dem errors, optionally Det errors, debug variables

Description of the memory mapping needs (Flash, RAM)

Integration constraints and requirements to other modules

Description of the configuration parameters (names, types, ranges, values).

10 of 21 Document ID 622: AUTOSAR\_EXP\_CDDDesignAndIntegrationGuideline - AUTOSAR confidential -

The module ID for CDD is described in the document [\[2\]](#page-6-1) *List of Basic Software* 

There are few constraints coming from AUTOSAR regarding CDD implementation. At

CDD shall respect the input specifications [3], [4], [5], [6], [7], [9], [10], [11].

CDD mode may be manageable by EcuM and BswM modules.

CDD may report its errors using Det or Dem modules.

CDD may handle its memory sections using the memory mapping

This section is only a recommendation and does not completely define the module

The code file structure of the CDD module is not fixed, beside the requirements in the document [\[4\]](#page-6-1) *AUTOSAR General Requirements on Basic Software Modules* and the

CDD shall protect its critical resources defining critical sections which can be

<span id="page-10-0"></span>**6.2 Implementation**

mechanisms.

<span id="page-10-1"></span>**6.3 CDD Files**

**6.3.1 Code file(s)** 

<span id="page-10-2"></span>files structure.

<span id="page-10-3"></span>include them.

module.

handled by SchM or OS mechanisms.

document [\[5\]](#page-6-1) *General Specification on BSW modules*.

At least, a **CDD\_<MODULENAME>.c** shall be provided.

may be placed in **CDD\_<MODULENAME>\_PBcfg.c** file.

placed in **CDD\_<MODULENAME>\_Lcfg.c** file.

**6.3.2 Header file(s)** 

Interrupt functions may be placed in a **CDD\_<MODULENAME>\_Irq.c**.

Callout functions may be placed in a **CDD\_<MODULENAME>\_Callout.c**.

Depending of the need, C objects generated at Link time from configuration may be

Depending of the need, C objects generated at Post Build time from configuration

If an implementation of the CDD module requires additional code files, it is free to

least:

11 of 21 Document ID 622: AUTOSAR\_EXP\_CDDDesignAndIntegrationGuideline - AUTOSAR confidential -

The following figure contains the defined AUTOSAR header file hierarchy of the CDD

CDD module shall provide a header file structure, so that users of the CDD module

CDD module may provide a **CDD\_<MODULENAME>\_Cbk.h** header file if some

Depending of the need, C objects declarations generated from configuration may be placed in **CDD\_<MODULENAME>\_Cfg.h, CDD\_<MODULENAME>\_PBcfg.h,** 

If an implementation of the CDD module requires additional header files, it is free to include them. The header files are self contained, that means they will include all

CDD module may include **<Mip>\_MemMap.h** header file if some memory mapping

CDD module may include **Rte\_CDD\_<MODULENAME>.h** header file if interfaces to

The following figure describes the basic defined AUTOSAR header files hierarchy of

« source » **CDD\_<MODULENAME>.h**

« Include » « Include »

« Include »

« source » **CDD\_<MODULENAME>.c**

CDD module may include **Det.h** and/or **Dem.h** header files to report errors.

area have to be defined where <Mip> is the Module Implementation Prefix.

needs only to include the **CDD\_<MODULENAME>.h** file.

**CDD\_<MODULENAME>\_Lcfg.h** files.

<span id="page-11-0"></span>the Rte are configured.

a CDD module.

« source » **CDD\_ <MODULENAME> \_Cfg.h**

« source » **<Mip>\_ MemMap.h**

« source » **Det.h**

« source » **Dem.h**

« source » **Rte\_CDD\_<MODULENAME>.h**

other header files which are required by them.

**6.3.3 Recommended files structure**

« Include »

« Include »

« Include »

« Include »

callback functions has to be handled by other BSW modules.

12 of 21 Document ID 622: AUTOSAR\_EXP\_CDDDesignAndIntegrationGuideline - AUTOSAR confidential -

**Figure 6.3-1: Header File Structure for CDD**

« source » **<MODULENAME>.h**

« Include »

AUTOSAR CP Release 4.3.1

« source » **Std\_Types.h**

« Include » « Include

« source » **Platform\_ types.h**

»

« source » **Compiler.h**

« source » **CCD\_<MODULENAME>\_Cbk.h**

<span id="page-12-0"></span>The CDD module shall avoid the integration of incompatible (.c or .h) files as defined

Some CDD not only have interfaces to other BSW modules or clusters, but have also

In these cases a CDD SW-C type is needed to interface the Rte and CDD shall respect the requirements of the document [\[10\]](#page-6-1) *Specification of BSW Module* 

more abstract interfaces accessed from application SW-Cs via the Rte.

Description of internal behaviour and runnable Entities

Description of the required triggered events of runnable Entities

Description of exclusive Areas for shared resources protection

The more abstract interfaces required here are called AUTOSAR Interfaces which are described by means of the Software Component Template (SWCT), they consist

The root classes of the SWCT used to describe these elements for CDD are

*RunnableEntities* which are also contained in the SWCT. The root class of the SWCT used to describe the *RunnableEntities* (and a few other things) is called

The function calls from the Rte into these CDD shall be modelled as

Hints: CDD runnables should be designed to reduce Rte overhead, e.g.

**6.3.4 Coherence checks** 

*Description Template*

This description file should contain:

Types and ports interfaces

Memory mapping

*SwcInternalBehavior*.

TRUE.

*parameters)*

Description of the CDD services

of ports, port interfaces and their further detailing.

*ComplexDeviceDriverSwComponentType*.

<span id="page-12-1"></span>in the document [\[5\]](#page-6-1) *General Specification on BSW modules.*

**6.4 Behaviour and Interfaces description**

13 of 21 Document ID 622: AUTOSAR\_EXP\_CDDDesignAndIntegrationGuideline - AUTOSAR confidential -

Server runnables is prefered to be re-entrant: *can be invoked concurently* =

Runnables signature to be: *void or StdReturnType RunnableName(void or* 

If parameters has to be configured using an AUTOSAR GCE, CDD shall respect the

AUTOSAR and Software versions of the modules shall be identified by the

Det should not be included for production phase, so a parameter is needed in

requirements of the document [\[11\]](#page-6-1) *Specification of ECU Configuration.*

the configuration to deactivate the error report.

<span id="page-13-0"></span>**6.5 Parameters configuration**

configuration file.

At Least:

14 of 21 Document ID 622: AUTOSAR\_EXP\_CDDDesignAndIntegrationGuideline - AUTOSAR confidential -

<span id="page-14-0"></span>**7 Interfacing to other modules**

**7.1 Interfacing to Rte and SW-C**

AUTOSAR (AUTOSAR interface).

<span id="page-14-3"></span>protections against a corruption or a loss of data.

is the case, the following recommendations apply:

**7.3 Interfacing to standard BSW modules**

<span id="page-14-2"></span>Refer to previous chapter [§6.4.](#page-12-1)

**7.2 Interfacing to libraries**

CDD can use AUTOSAR libraries.

AUTOSAR module.

module)

Router.

that

CDD may need to interface to SW-Cs through the Rte:

<span id="page-14-1"></span>This section describes the relations to other modules within the basic software.

Example: CDD can use E2E library mechanism to transmit the communication

CDD may need to interface to other modules in the layered software architecture, or modules in the layered software architecture may need to interface to a CDD. If this

**Interfacing from modules of the layered software architecture to CDD:**

**Interfacing from a CDD to modules of the layered software architecture:**

If call back routines are used, the names are configurable

This is only allowed if the respective modules of the layered software architecture offer the interfaces, and are prepared to be accessed by a CDD. Usually this means

 CDD shall take care of re-entrancy of interfaces. For non-re-entrant interfaces only one caller can access the interface. For conditionally re-entrant interfaces several callers may access the interface concurrently if they use different ids.

CDD shall offer interface(s) which can be generically configured by the accessing

A typical example is the PDU Router: a CDD may implement the interface module of a new bus system. This is already taken care of within the configuration of the PDU

Required ports and interfaces shall be specified and implemented according to

In some cases, CDD has to use some port specific parameters defined by Rte.

15 of 21 Document ID 622: AUTOSAR\_EXP\_CDDDesignAndIntegrationGuideline - AUTOSAR confidential -

 No upper module exists which does a management of states of the module (parallel access would change states without being noticed by the upper

CDD shall provide all configuration parameters which are necessary to satisfy other AUTOSAR modules which rely on the information, e.g. if Dem is called to report production errors, the Dem error codes must be defined and referenced inside the

CDD may directly access to microcontroller resources (e.g. a hardware timer). CDD should use the MCAL if the needed resource is managed by a MCAL module and if there are no specific constraints (e.g. real time need). This is highly recommended to avoid conflicts (e.g. Parallel access to the same group/channel/etc. is mostly not

In this case, CDD shall use the standard API of the MCAL modules to access MCAL

The EcuM shall be the exclusive access point to the state management in case the

 If a CDD handles a wakeup source, it must follow the protocol for handling wakeup events specified in the document [\[13\]](#page-6-1) *Specification of ECU State* 

The EcuM and the BSW Mode Manager shall be the exclusive access points to the

Init and De-Init functions shall be exclusively called by the EcuM and/or the

 If a CDD handles a wakeup source, it must follow the protocol for handling wakeup events specified in the document [\[14\]](#page-6-1) *Specification of ECU State* 

mode management in case the ECU State Manager flexible is used.

**7.3.3 Interfacing with BSW Mode Manager & ECU State Manager Flexible**

Init and De-Init functions shall be exclusively called by the EcuM.

CDD configuration in line with the configuration standard for Dem error code

In case of multi core architectures, refer to chapter [§7.4.](#page-20-0)

<span id="page-15-0"></span>In general, it is possible to access the following modules:

**7.3.1 Interfacing with MCAL modules**

allowed because DIO services are not re-entrant).

ECU State Manager fixed is used:

**7.3.2 Interfacing with ECU State Manager fixed**

CDD modes changes shall be handled by EcuM

<span id="page-15-2"></span>*Manager with fixed state machine*.

ECU State Manager flexible should be used for:

BSW Mode Manager should be used for: CDD modes changed management

BswM modules.

*Manager*.

definition.

<span id="page-15-1"></span>modules.

16 of 21 Document ID 622: AUTOSAR\_EXP\_CDDDesignAndIntegrationGuideline - AUTOSAR confidential -

 The BswM (which is on the master core) ascertains that the ECU should be shutdown and distributes an appropriate mode switch to each core. The CDD

on the slave cores must catch this mode switch, de-initialize appropriately and

<span id="page-16-0"></span>send appropriate signals to the BswM to indicate their readiness.

<span id="page-16-1"></span>Direct access outside NVRAM manager is possible if it is exclusively managed by CDD. If CDD uses the standard memory stack, the NVRAM Manager is the exclusive access point to the memory stack: CDD shall use the NVM's API to access memory.

The Watchdog manager may supervise the execution of one or more runnables of a CDD as supervised entities. The watchdog manager shall be configured and CDD runnable shall call Watchdog API as described in the document [\[21\]](#page-6-1) *Watchdog* 

The Watchdog Manager is the exclusive access point to the watchdog stack.

Usually, the Rte is responsible for propagating Checkpoint information from Supervised Entities in CDD to the Watchdog Manager module. The Watchdog

the mode port. The CDD that connects to the mode port can use the mode

The CDD can query the current mode via the mode port.

CDD should not interact directly with the watchdog manager but through the Rte

Manager module uses the services of the Runtime Environment to inform CDD about

To control the state-dependent behavior of CDD, the Rte provides the mechanism of mode ports. A mode manager can switch between different modes that are defined in

The CDD can declare Runnables that are started or stopped by the Rte

In case of failure, the Watchdog Manager may inform the CDD Supervised Entity about supervision failures via the Rte Mode mechanism. The CDD Supervised Entity

It is possible to interface to the PDU Router module to handle IPDU.

**7.3.4 Interfacing with Memory Stack**

**7.3.5 Interfacing with Watchdog Stack**

*Manager*.

defined ports.

changes in the supervision status.

because of mode changes.

Several access points are possible:

interface.

<span id="page-16-2"></span>may then take its actions to recover from that failure.

**7.3.6 Interfacing with Communication Stack**

 It is possible to interface to the <Bus> Interface. It is possible to interface to the NM module. It is possible to interface the TcpIp module.

information in two ways:

17 of 21 Document ID 622: AUTOSAR\_EXP\_CDDDesignAndIntegrationGuideline - AUTOSAR confidential -

It is possible to directly interface to Com module as it is possible to have signal

Generally, it is not suitable to mix the access points, i.e. use PduR access at the

CDD which handles communication and may trigger transmission of PDUs should provide an API to enable/disable transmission. This will e.g. enable the Dcm to disable the whole communication in a corresponding diagnostic request. These functions provided by the CDD may be called in the configured action list which is linked to this function. For example to these functions, refer to similar API within the

The PduR is the exclusive bus and protocol independent access point to the

When CDD Interacts with the PduR, one container per CDD shall be configured

The <Bus> Interfaces modules are the exclusive bus specific access point to the

CDD shall use standard APIs of the <Bus> Interfaces modules to access IPDU.

When CDD interacts with <Bus> Interface, CDD uses the access functions defined for <Bus> Interface and <Bus> Interface callbacks shall be configured according to

If CDD handles Com signals, CDD shall use standard APIs of the Com module or Rte

Refer to the document [\[23\]](#page-6-1) *Specification of Communication* to get more details.

If CDD uses Com signals, CDD shall use standard APIs of the Com Manager to

Refer to the document [\[22\]](#page-6-1) *Specification of PDU Router* to get more details.

CDD shall use standard APIs of the PduR module to access IPDU.

same time as Com access or <Bus> Interface.

**7.3.6.1 Interfacing with PDU Router**

**7.3.6.2 Interfacing <Bus> Interfaces modules**

**CDD\_<MODULENAME>\_Cbk.h** header file.

**7.3.6.3 Interfacing with Com Module**

**7.3.6.4 Interfacing with Com Manager**

request a "Communication Mode".

define to access signals.

CDD needs. <Bus> Interface shall be configured to include

Refer to <BUS> Interface specifications and user's manual for details.

communication stack for IPDU.

communication stack.

within the PduR.

communication stack.

18 of 21 Document ID 622: AUTOSAR\_EXP\_CDDDesignAndIntegrationGuideline - AUTOSAR confidential -

If CDD handles a <Bus> which is not AUTOSAR Standard, <Bus> States should be

Refer to the document [\[24\]](#page-6-1) *Specification of Communication Manager* to get more

If CDD handle a <Bus> which is not AUTOSAR Standard, <Bus> States should be

The <Bus>Nm\_CDD should provide services to the Network Manager to manage

Refer to the document [\[25\]](#page-6-1) *Specification of Network Management Interface* to get

The TcpIp module is the exclusive socket-based access point to the communication

CDD shall use standard APIs of the TcpIp module to access sockets.

The XCP module offers configurable interfaces to be used by CDD: <Cdd\_Transmit> Requests the sending of a PDU via CDD

The XCP module shall be configured to allow CDD functionalities:

**7.3.8 Interfacing with Diagnostic Log and Trace**

<span id="page-18-1"></span>If needed, CDD may call callback function Xcp\_<module>RxIndication.

If CDD handle a <Bus> which is not AUTOSAR Standard, Dlt can interface

<span id="page-18-0"></span>Refer to the document [\[26\]](#page-6-1) Specification of TCP/IP Stack to get more details.

If CDD handle a <Bus> which is not AUTOSAR Standard, XCP can interface

<Xcp\_CddTxConfirmation> API confirming the successful transmission of the

<Xcp\_CddRxIndication> This API service called by the CDD indicates a

handled by ComM to coordinate bus communication stack.

handled by a <Bus>Nm\_CDD module.

**7.3.6.6 Interfacing with TcpIp module**

<Bus>\_CDD to forward the data.

<Bus>\_CDD to forward the data.

PDU

**7.3.7 Interfacing with XCP module**

successful reception of a LPDU.

*XcpOnCddEnabled* parameter shall be activated.

**7.3.6.5 Interfacing with Network Management Interface module**

details.

<Bus> States.

more details.

stack.

19 of 21 Document ID 622: AUTOSAR\_EXP\_CDDDesignAndIntegrationGuideline - AUTOSAR confidential -

The Dlt forwards the data to the Dcm or a CDD which uses a serial interface for

Dlt does not define a specific communication interface. The Dlt specification defines an API to an internal Dlt communication module. It is up to the implementer, how this communication module is implemented and how it communicates with a possible

**7.3.9 Interfacing with Default Error Tracer and Diagnostic Event**

CDD shall react as any BSW modules. Error ID shall be defined locally in the CDD

Usually, only the BSW Scheduler and the Rte shall use OS objects or OS services.

The OS can be accessed by CDD as long as the used OS objects are not used by

OS can notify CDD by OsRestartTask that an OS-Application has been terminated

<span id="page-19-2"></span>Refer to the document [\[15\]](#page-6-1) *Specification of Operating System* to get more details.

If a CDD module implements a user defined Timebase Provider, i.e., if it handles Global Time Synchronization messages, the CDD module shall use the StbM module

• StbM\_GetCurrentTimeRaw, StbM\_GetCurrentTimeDiff to calculate

• StbM\_BusSetGlobalTime to forward time base values received on the bus

This interface is currently limited to Timebase Providers without HW time stamping. Refer to the document [\[27\]](#page-6-1) *Specification of Synchronized Time Base Manager* for

• StbM\_GetCurrentTime to read latest time base value from StbM

CDD shall report errors using Det, Dem as described in the document [\[19\]](#page-6-1)

example.

API:

to StbM

time base value updates

details about the API.

<span id="page-19-0"></span>CDD (e.g. Serial or USB).

**Manager**

*Description of the AUTOSAR standard errors*.

**7.3.10 Interfacing with OS**

GetElapsedCounterValue services of the OS.

**7.3.11 Interfacing with StbM module**

CDD shall use standard APIs of the Det & Dem modules.

<span id="page-19-1"></span>module. CDD is responsible for initiating an internal recovery.

Therefore, the CDD should only access to GetCounterValue and

another BSW module, e.g. CDD could create an OS alarm and use it.

and restarted. The CDD will then have to take appropriate clean-up actions.

20 of 21 Document ID 622: AUTOSAR\_EXP\_CDDDesignAndIntegrationGuideline - AUTOSAR confidential -

Relevant details of the configuration of the CDD module for Global Time

<span id="page-20-0"></span>*Configuration*.

following rules:

**7.4 CDD in multi-cores system**

does.

<span id="page-20-1"></span>**7.5 CDD module of the MCAL**

CDD can be used in multi-cores architecture.

Synchronization are specified by the container CddGlobalTimeContribution in the CDD's module definition. Refer to the document [\[11\]](#page-6-1) *Specification of the ECU* 

In case of multi core architectures, CDD can reside on any core(s) respecting the

Crossing partition and core boundaries is permitted for module

operating system to transfer requests to the other core.

BSW, it needs to reside on the same core.

and does not reside on the same core,

to reside in the stub part on the different core.

standard module as it is in the lower layer except Det, Dem, SchM…

CDD for microcontroller driver can be performed but it cannot access to other

In general, if some limitations are applied to a specific layer, it applies also to CDD.

internal communication only, using a master/satellite implementation. Consequently, if the CDD needs to access standardized interfaces of the

mechanism to access AUTOSAR interfaces and standardized AUTOSAR interfaces. This invokes the Rte, which uses the IOC mechanism of the

However, if the CDD needs to access standardized interfaces of the BSW

Additionally, in the latter case the initialization part of the CDD also needs

o either a satellite providing the standardized interface can run on the core where the CDD resides and forward the call to the other core o or a stub part of the CDD needs to be implemented on the other core, and communication needs to be organized CDD-local using the IOC mechanism of the operating system similar to what the Rte

In case a CDD resides on a different core, it can use the normal port

21 of 21 Document ID 622: AUTOSAR\_EXP\_CDDDesignAndIntegrationGuideline - AUTOSAR confidential -