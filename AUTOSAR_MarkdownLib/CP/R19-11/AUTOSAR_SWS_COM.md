MetaData handling above RTE

BSW Multicore Distribution as draft

minor corrections / clarifications /

Changed Document Status from Fi-

minor corrections / clarifications /

 reverted I-PDU group control APIs to AUTOSAR Release 3 style minor corrections / clarifications /

 updated TX-confirmation handling revised Signal Based Gateway Com-Stack API harmonization minor corrections / clarifications /

minor corrections / clarifications /

editorial changes; For details please refer to the ChangeDocumentation

editorial changes; For details please refer to the ChangeDocumentation

editorial changes; For details please refer to the ChangeDocumentation

editorial changes; For details please refer to the ChangeDocumentation

added support for Sender/ Receiver

updated to support CAN FD

Serialization

minor corrections

(CONC\_650)

(CONC\_643)

editorial changes

nal to published

1 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

**Document Change History**

Communication

**Date Release Changed by Change Description**

**Document Title** Specification of

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 15

Management

Release

Release

Release

Release

Release

Release

Management

Management

Management

Management

Management

2019-11-28 R19-11 AUTOSAR

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

Several correction, clarifications and

No major functional changes or im-

Removed TP-restriction for dynamic

 Added parameter to globally enable or disable the cancellation support Many bug fixes, clarifications and

harmonization with the other COM-

Removed chapter(s) on change

Reworked according to the new

harmonization of COM-Stack APIs

many corrections and clarifications

 Clarification and minor extensions of transmission mode usage and

Clarification and extension of trans-

Added retry mechanism for failed

 corrections / clarifications / editorial changes; For details please refer to

the ChangeDocumentation

transmission requests

Several minor changes and bug-

editioral changes

provements

length I-PDUs

Stack modules Editorial changes

documentation

SWS BSW General

(TP-APIs & callouts)

fixes

activation

fer properties

 added support for postbuild loadable configuration

2 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

**Document Change History**

**Date Release Changed by Change Description**

Release Management

Release Management

Administration

Administration

Administration

2014-03-31 4.1.3 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

 Added support for large data types Added support for communication

Revised mode management inter-

tions based on SWS improvement, validation and conformance test ac-

Removed Figure 19, which was in-

Removal of Internal Communication

Revision of AUTOSAR COM MOD-

Revision of Signal Gateway configu-

Harmonization of callback-interface

Many clarifications and correc-

Legal disclaimer revised

Legal disclaimer revised

cluded twice

ULE configuration

Enhanced maximal

I-PDU length for FlexRay

Clarifications and bug fixes

Document meta information ex-

Small layout adaptations made

Clarifications of requirements

 "Advice for users" revised "Revision Information" added

Legal disclaimer revised

throughout the whole document. Chapter 11 contains a detailed list of the made modifications. No new major features were added since re-

feature

ration

to RTE

tended

lease 2.0.

protection

face

tivities

3 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

Administration

Administration

Administration

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2008-02-01 3.0.2 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

Document structure adapted to

Integration of signal gateway

common Release 2.0 SWS Tem-

 Major updates in configuration, error handling, filtering, transmission mode switches, callouts, updatebits, deadline monitoring and initial-

4 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

**Document Change History**

plate.

ization

Initial release

**Date Release Changed by Change Description**

Administration

Administration

2006-05-16 2.0 AUTOSAR

2005-05-31 1.0 AUTOSAR

5 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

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

10.2.8 [Dynamic Length I-PDUs....................................................................](#page-204-0) 205 10.2.9 [Replicated I-PDUs.............................................................................](#page-204-1) 205 10.2.10 [I-PDU group...................................................................................](#page-204-2) 205

11 Not Applicable Requirements [..........................................................................](#page-205-0) 206 12 [Appendix A......................................................................................................](#page-206-0) 207

9 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

10 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

<span id="page-9-0"></span>**1 Introduction and Functional Overview**

AUTOSAR COM module are described in this document.

 Provision of signal oriented data interface for the RTE Packing of AUTOSAR signals to I-PDUs to be transmitted

between RTE and the PDU Router, see [\[1\].](#page-12-3)

Chapter [7.2.5.](#page-33-0)

Main Features:

transmitted

Replications of send requests

This specification is the AUTOSAR COM module Software Specification. It is based on the AUTOSAR COM SRS [\[7\].](#page-12-2) It specifies how the requirements of the AUTOSAR COM SRS shall be realized. That means that the functionality and the API of the

Within the AUTOSAR Layered Architecture the AUTOSAR COM module is placed

The AUTOSAR COM module is derived from [\[17\].](#page-13-2) For details, see Chapter [7.2.1.](#page-27-3) The AUTOSAR COM module provides signal gateway functionality. For details, see

 Unpacking of received I-PDUs and provision of received signals to RTE Routing of signals from received I-PDUs into I-PDUs to become transmitted Routing of signal groups from received I-PDUs into I-PDUs to become

Communication transmission control (start/ stop of I-PDU groups)

Guarantee of minimum distances between transmit I-PDUs

Support of two different transmission modes per I-PDU

Monitoring of receive signals (signals timeout)

Provision of init values and update indications

 Support of large and dynamic length data types Support of I-PDU counters and I-PDU replication

Filter mechanisms for incoming signals

Different notification mechanisms

Byte order conversion

Signal based gateway

Sign extension

11 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

Large I-PDU Large I-PDUs are I-Signal-I-PDUs which do not fit into a single L-PDU of the

Large Signal A large signal is a signal that is too large to fit into a single L-PDU of the

underlying communication protocol.

<span id="page-10-0"></span>**2 Acronyms, Abbreviations and Definitions**

DM Deadline Monitoring, for details see Chapter [7.3.6](#page-52-0)

[\[17\]](#page-13-2). See also Chapter [7.3.5.5.](#page-51-0)

For a description see [\[1\]](#page-12-3) Chapter 4.

Confirmation With a Confirmation, the PDU Router reports that a request by the AU-

Group signal A group signal is a signal that is contained in a signal group.

Data Invalid Value Value sent by the AUTOSAR COM module to indicate that the sender side

Indication An Indication is asynchronous information from PDU Router to COM, e.g. to acknowledge that something has been received. Init Value I-PDUs and signals are set to the Init Value by the AUTOSAR COM module after start-up. This value is used until it is overwritten. I-PDU group An I-PDU Group is an arbitrary collection of I-PDUs of the same direction (i.e. send or receive) in the COM module.

internal routing purposes.

<span id="page-10-2"></span>TMC Transmission Mode Condition, see Chapter [7.3.3.2](#page-38-0) TMS Transmission Mode Selector, see Chapter [7.3.3.2](#page-38-0)

Abstraction Layer.

AUTOSAR COM The AUTOSAR COM module is derived from [\[17\]](#page-13-2). For details, see Chapter

An I-PDU carries signals. It is defined in [\[17\]](#page-13-2). L-PDU Data Link Layer Protocol Data Unit. In AUTOSAR, the Data Link Layer is

MDT A detailed description of the Minimum Delay Timer (MDT) can be found in

PDU Router The PDU Router is a module transferring I-PDUs from one module to anoth-

equivalent to the Communication Hardware Abstraction and Microcontroller

er module. The PDU Router can be utilized for gateway operations and for

TOSAR COM module has been completed successfully. It is a reaction to a request of COM. E.g. when a PDU has been successfully transmitted.

A dynamic length I-PDU is an I-PDU containing a dynamic length signal. It length varies depending on the length of the included dynamic length signal.

Communication between two or more ECUs for example via a CAN network

Communication between Software components that reside on the same ECU

underlying communication protocol. Large I-PDUs will be handled like other

AUTOSAR Software Component is not able to provide a valid value.

A dynamic length signal is a signal which length can vary at run-time.

<span id="page-10-1"></span>**2.1 Acronyms and Abbreviations**

[7.2.1.](#page-27-3)

I-PDU Interaction Layer Protocol Data Unit

*Acronym: Description:*

SDU Service Data Unit

TM Transmission Mode

*Term: Description:*

**2.2 Definitions**

Dynamic Length Sig-

Dynamic Length

nal

I-PDU

Inter-ECU – communication

Intra-ECU – communication

I-PDUs by COM, but are transmitted/received via the TP API.

have to be routed, the large I-PDUs have to be handled by COM.

Message [\[17\]](#page-13-2) uses always the synonym *message*. In AUTOSAR, *message* is replaced by *signal* but with the same meaning. Metadata For some I-PDUs, e.g. J1939 I-PDUs, the payload is extended with additional metadata containing for example the CAN-ID. Notification Information by the AUTOSAR COM module to RTE, e.g. when new data is

Signal A signal in the AUTOSAR COM module's context is equal to a message in

Signal group In AUTOSAR, so called complex data types are used. Inside a complex data

treated consistently, they are called *signal group*.

Update-bit A mechanism supported by the AUTOSAR COM module with that the re-

available, an error occurred.

[\[17\]](#page-13-2); see also [\[7\]](#page-12-2).

See also [\[7\]](#page-12-2).

Please note that large I-PDUs can also be handled in a more efficient way by LargeDataCOM if they contain just one signal, or if the signals can be (de- )serialized by the RTE. But if the signals have to be treated separately or

type, there are one or more data elements (primitive data types), like in a C struct. The data consistency of such complex data types must be ensured.

The RTE decomposes the complex data type in single signals and sends them to the AUTOSAR COM module. As these signals altogether need to be

ceiver of a signal/ signal group could identify whether the sender has updated the data in this signal/ signal group before sending. See Chapter [7.9.](#page-67-0)

12 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

*Term: Description:*

13 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

<span id="page-12-0"></span>**3 Related Documentation**

<span id="page-12-1"></span>**3.1 Deliverables of AUTOSAR** 

<span id="page-12-3"></span>[1] AUTOSAR Layered Architecture

[4] Basic Software UML Model

<span id="page-12-9"></span>[5] Specification of Standard Types

AUTOSAR\_EXP\_VFB.pdf

[8] Software Component Template

AUTOSAR\_SRS\_Gateway.pdf

[11] Specification of Operating System AUTOSAR\_SWS\_OS.pdf

<span id="page-12-5"></span>[13] Specification of RTE Software AUTOSAR\_SWS\_RTE.pdf

[14] Specification of ECU Configuration

AUTOSAR\_SWS\_PDURouter.pdf

AUTOSAR\_TPS\_SystemTemplate.pdf

AUTOSAR\_TPS\_ECUConfiguration.pdf

<span id="page-12-7"></span>[9] Requirements on Gateway

<span id="page-12-4"></span>[10] Specification of PDU Router

<span id="page-12-8"></span>[12] System Template

<span id="page-12-2"></span>[7] Requirements on Communication AUTOSAR\_SRS\_COM.pdf

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

AUTOSAR\_SWS\_CommunicationStackTypes.pdf

AUTOSAR\_TPS\_SoftwareComponentTemplate.pdf

<span id="page-12-6"></span>[3] General Requirements on Basic Software Modules

[2] Specification of Communication Stack Types

AUTOSAR\_SRS\_BSWGeneral.pdf

AUTOSAR\_MOD\_BSWUMLModel.eap

AUTOSAR\_SWS\_StandardTypes.pdf

[6] Specification of the Virtual Functional Bus

14 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

<span id="page-13-2"></span>[17] ISO 17356-4:2005 Road vehicles -- Open interface for embedded automotive

<span id="page-13-4"></span>[18] ISO 17356-6:2006 Road vehicles -- Open interface for embedded automotive

AUTOSAR provides a General Specification on Basic Software modules [\[23\]](#page-13-3) (SWS

Thus, the specification SWS BSW General shall be considered as additional and

applications -- Part 6: OSEK/VDX Implementation Language (OIL)

applications -- Part 4: OSEK/VDX Communication (COM)

[15] Specification of Communication Manager AUTOSAR\_SWS\_COMManager.pdf

[19] Specification of CAN Transport Layer

[21] List of Basic Software Modules,

<span id="page-13-5"></span>[22] Generic Structure Template

<span id="page-13-1"></span>**3.3 Related Specification**

required specification for COM.

[20] Specification of FlexRay Transport Layer

AUTOSAR\_TR\_BSWModuleList.pdf

AUTOSAR\_SWS\_BSWGeneral.pdf

<span id="page-13-0"></span>**3.2 Related Standards and Norms**

BSW General), which is also valid for COM.

AUTOSAR\_SWS\_CANTransportLayer.pdf

AUTOSAR\_SWS\_FlexRayTransportLayer.pdf

AUTOSAR\_TPS\_GenericStructureTemplate.pdf

<span id="page-13-3"></span>[23] General Specification of Basic Software Modules

[16] AUTOSAR Basic Software Module Description Template AUTOSAR\_TPS\_BSWModuleDescriptionTemplate.pdf

15 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

<span id="page-14-0"></span>**4 Constraints and Assumptions**

**4.2 Applicability to Car Domains**

The AUTOSAR COM module is based on [\[17\].](#page-13-2) Nevertheless not all features of [17] are included and some features are different. See [SWS\\_Com\\_00013](#page-27-4) for a list of not

<span id="page-14-1"></span>**4.1 Limitations**

<span id="page-14-2"></span>included features.

No restrictions.

«module» ComM

Com\_Init

«realize»

«use»

«optional»

«module» EcuM

16 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

<span id="page-15-0"></span>**5 Dependencies to Other Modules**

«module» Com

«realize»

«use»

«module» PduR

PduR\_Com

«mandatory»

«realize»

Com\_Cbk

«use optionally»

**Figure 1: AUTOSAR COM module's context view**

The AUTOSAR COM module uses the union of both sets of PDU Router's upper layer module APIs. That is the APIs for upper layer modules that uses TP and the APIs for upper layer modules that do not use TP. This is necessary since the AU-TOSAR COM module transports I-PDUs either unfragmented via simple L-PDUs or

The following summarizes the functionality of the AUTOSAR COM module needs

«realize»

«use»

Com\_MainFunctionRouteSignals Rte\_Cbk

«module» Rte

communication stack, see **[Figure 1](#page-15-2)**.

«optional»

«module» Det

<span id="page-15-2"></span><span id="page-15-1"></span>**5.1 PDU Router**

fragmented via TP.

from the underlying layer PDU Router:

Det\_ReportError

«realize»

This chapter lists all the features from other modules that are used by the AUTOSAR COM module and functionalities that are provided by the AUTOSAR COM module to other modules. For the placement of the AUTOSAR COM module in the

AUTOSAR CP R19-11

«module» BswM

17 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

Indication of incoming I-PDUs

AUTOSAR COM module

Buffer handling for TP communication

<span id="page-16-0"></span>PDU Router. For further information, see [\[10\].](#page-12-4)

**5.2 Runtime Environment (RTE)**

ule. For further information, see [\[13\].](#page-12-5)

has been sent by the communication controller

Sending interface for outgoing I-PDUs including the confirmation if an I-PDU

Trigger interface to enable the PDU router to cause a transmission from the

Chapter [7.5](#page-62-0) and Chapter [9.1](#page-130-1) include a detailed description of the interfaces to the

The RTE uses the capabilities of the AUTOSAR COM module to send and receive signals. In AUTOSAR, the RTE is the higher layer above the AUTOSAR COM mod-

18 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

<span id="page-17-0"></span>**6 Requirements Traceability**

SRS\_BSW\_00003 All software modules shall

SRS\_BSW\_00005 Modules of the µC Abstrac-

interfaces

SRS\_BSW\_00006 The source code of software

SRS\_BSW\_00009 All Basic SW Modules shall

SRS\_BSW\_00010 The memory consumption of

SRS\_BSW\_00101 The Basic Software Module

tion

SRS\_BSW\_00161 The AUTOSAR Basic Soft-

SRS\_BSW\_00162 The AUTOSAR Basic Soft-

SRS\_BSW\_00164 The Implementation of inter-

modules

bility checks

SRS\_BSW\_00167 All AUTOSAR Basic Soft-

are linked to SWS\_Com\_00999.

The following table references the requirements specified in [\[3\],](#page-12-6) [\[7\],](#page-12-2) [\[17\]](#page-13-2) and [\[9\]](#page-12-7) and links to the fulfillment of these. Requirements that are not fulfilled by this document

SWS\_Com\_00426

SWS\_Com\_00999

SWS\_Com\_00999

SWS\_Com\_00999

SWS\_Com\_00999

SWS\_Com\_00999

SWS\_Com\_00999

SWS\_Com\_00999

SWS\_Com\_00497

SWS\_Com\_00015, SWS\_Com\_00059, SWS\_Com\_00098, SWS\_Com\_00117, SWS\_Com\_00128, SWS\_Com\_00217, SWS\_Com\_00328, SWS\_Com\_00432, SWS\_Com\_00484, SWS\_Com\_00850

**Requirement Description Satisfied by**

provide version and identifi-

tion Layer (MCAL) may not have hard coded horizontal

modules above the µC Abstraction Layer (MCAL) shall not be processor and compiler dependent.

a common standard.

be documented according to

all Basic SW Modules shall be documented for a defined configuration for all supported platforms.

shall be able to initialize variables and hardware in a separate initialization func-

ware shall provide a microcontroller abstraction layer which provides a standardized interface to higher

ware shall provide a hardware abstraction layer

rupt service routines shall be done by the Operating System, complex drivers or

ware Modules shall provide configuration rules and constraints to enable plausi-

software layers

cation information

SWS\_Com\_00999

SWS\_Com\_00999

SWS\_Com\_00999

SWS\_Com\_00609

SWS\_Com\_00999

SWS\_Com\_00999

SWS\_Com\_00999

SWS\_Com\_00999

SWS\_Com\_00999

SWS\_Com\_00321

SWS\_Com\_00999

SWS\_Com\_00999

SWS\_Com\_00999

SWS\_Com\_00442

19 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

SRS\_BSW\_00168 SW components shall be

Basis-SW

driver demands

compile-time

SRS\_BSW\_00170 The AUTOSAR SW Compo-

SRS\_BSW\_00171 Optional functionality of a

SRS\_BSW\_00301 All AUTOSAR Basic Soft-

mation

SRS\_BSW\_00302 All AUTOSAR Basic Soft-

SRS\_BSW\_00306 AUTOSAR Basic Software

SRS\_BSW\_00307 Global variables naming convention

SRS\_BSW\_00308 AUTOSAR Basic Software

SRS\_BSW\_00309 All AUTOSAR Basic Soft-

SRS\_BSW\_00312 Shared code shall be reentrant

SRS\_BSW\_00314 All internal driver modules

SRS\_BSW\_00321 The version numbers of

SRS\_BSW\_00325 The runtime of interrupt

kept short

SRS\_BSW\_00327 Error values naming convention

service routine

tested by a function defined in a common API in the

nents shall provide information about their dependency from faults, signal qualities,

Basic-SW component that is not required in the ECU shall be configurable at pre-

ware Modules shall only import the necessary infor-

ware Modules shall only export information needed

Modules shall be compiler and platform independent

Modules shall not define global data in their header files, but in the C file

ware Modules shall indicate all global data with read-only purposes by explicitly assigning the const keyword

shall separate the interrupt frame definition from the

AUTOSAR Basic Software Modules shall be enumerated according specific rules

service routines and functions that are running in interrupt context shall be

by other modules

SWS\_Com\_00999

SWS\_Com\_00194

SWS\_Com\_00999

SWS\_Com\_00999

SWS\_Com\_00819

SWS\_Com\_00999

SWS\_Com\_00432

SWS\_Com\_00999

SWS\_Com\_00865

SWS\_Com\_00999

SWS\_Com\_00432

SWS\_Com\_00999

SWS\_Com\_00468, SWS\_Com\_00491, SWS\_Com\_00536, SWS\_Com\_00554, SWS\_Com\_00555, SWS\_Com\_00556

SWS\_Com\_00468, SWS\_Com\_00491, SWS\_Com\_00536, SWS\_Com\_00554, SWS\_Com\_00555, SWS\_Com\_00556

SWS\_Com\_00129, SWS\_Com\_00130

SWS\_Com\_00803, SWS\_Com\_00804

20 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

SRS\_BSW\_00328 All AUTOSAR Basic Soft-

SRS\_BSW\_00331 All Basic Software Modules

SRS\_BSW\_00333 For each callback function it

or not

SRS\_BSW\_00334 All Basic Software Modules

SRS\_BSW\_00335 Status values naming convention

SRS\_BSW\_00336 Basic SW module shall be

SRS\_BSW\_00337 Classification of development errors

tions

SRS\_BSW\_00347 A Naming seperation of

SRS\_BSW\_00348 All AUTOSAR standard

SRS\_BSW\_00353 All integer type definitions of

header

SRS\_BSW\_00358 The return type of init()

SRS\_BSW\_00359 All AUTOSAR Basic Soft-

sible

ters

SRS\_BSW\_00361 All mappings of not standar-

SRS\_BSW\_00360 AUTOSAR Basic Software

SRS\_BSW\_00341 Module documentation shall

SRS\_BSW\_00344 BSW Modules shall support

able to shutdown

ware Modules shall avoid the

shall strictly separate error and status information

shall be specified if it is called from interrupt context

shall provide an XML file that contains the meta data

contains all needed informa-

different instances of BSW drivers shall be in place

types and constants shall be placed and organized in a standard type header file

target and compiler specific scope shall be placed and organized in a single type

functions implemented by AUTOSAR Basic Software Modules shall be void

ware Modules callback functions shall avoid return types other than void if pos-

Modules callback functions are allowed to have parame-

dized keywords of compiler specific scope shall be

link-time configuration

duplication of code

SWS\_Com\_00442

SWS\_Com\_00999

SWS\_Com\_00865

SWS\_Com\_00999

SWS\_Com\_00999

SWS\_Com\_00442

SWS\_Com\_00999

SWS\_Com\_00432

SWS\_Com\_00426

SWS\_Com\_00999

SWS\_Com\_00999

SWS\_Com\_00999

SWS\_Com\_00837

SWS\_Com\_00432, SWS\_Com\_00805,

SWS\_Com\_00669, SWS\_Com\_00670

SWS\_Com\_00432, SWS\_Com\_00825

21 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

placed and organized in a compiler specific type and

ware Modules shall not return specific development error codes via the API

shall report wake-up reasons

can return a module specific

specifications shall specify which other configuration files from other modules they use at least in the descripti-

specifications shall specify at least in the description which other modules they require

configuration for detecting an

post-build configuration

multiple configuration sets

provide a function to read out the version information of a dedicated module imple-

symbols are defined by the Dem module and shall be retrieved by the other BSW modules from Dem configu-

the instances of BSW modules shall be done

pointer to a configuration structure as single parame-

keyword header

SRS\_BSW\_00369 All AUTOSAR Basic Soft-

SRS\_BSW\_00375 Basic Software Modules

SRS\_BSW\_00377 A Basic Software Module

types

SRS\_BSW\_00378 AUTOSAR shall provide a boolean type

SRS\_BSW\_00383 The Basic Software Module

SRS\_BSW\_00384 The Basic Software Module

SRS\_BSW\_00385 List possible error notifications

SRS\_BSW\_00386 The BSW shall specify the

error

SRS\_BSW\_00404 BSW Modules shall support

SRS\_BSW\_00405 BSW Modules shall support

mentation

SRS\_BSW\_00409 All production code error ID

ration

SRS\_BSW\_00410 Compiler switches shall have defined values

SRS\_BSW\_00413 An index-based accessing of

SRS\_BSW\_00414 Init functions shall have a

SRS\_BSW\_00407 Each BSW module shall

on

SWS\_Com\_00999

SWS\_Com\_00999

SWS\_Com\_00999

SWS\_Com\_00999

SWS\_Com\_00666

SWS\_Com\_00999

SWS\_Com\_00999

SWS\_Com\_00999

SWS\_Com\_00466

SWS\_Com\_00999

SWS\_Com\_00999

SWS\_Com\_00865

SWS\_Com\_00864

SWS\_Com\_00359, SWS\_Com\_00398, SWS\_Com\_00399, SWS\_Com\_00400, SWS\_Com\_00664, SWS\_Com\_00665,

SWS\_Com\_00359, SWS\_Com\_00398, SWS\_Com\_00399, SWS\_Com\_00400,

SWS\_Com\_00820, SWS\_Com\_00821, SWS\_Com\_00822, SWS\_Com\_00825,

22 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

SRS\_Com\_00177 AUTOSAR COM and SWS\_Com\_00853, SWS\_Com\_00856

ter

SRS\_BSW\_00416 The sequence of modules to

gurable

SRS\_BSW\_00417 Software which is not part of

SRS\_BSW\_00423 BSW modules with AUTO-

SRS\_BSW\_00424 BSW module main proces-

SRS\_BSW\_00425 The BSW module descripti-

SRS\_BSW\_00426 BSW Modules shall ensure

SRS\_BSW\_00427 ISR functions shall be defi-

template

SRS\_BSW\_00428 A BSW module shall state if

SRS\_BSW\_00432 Modules should have sepa-

SRS\_BSW\_00433 Main processing functions

SRS\_BSW\_00437 Memory mapping shall pro-

startup

SRS\_BSW\_00441 Naming convention for type,

SRS\_BSW\_00452 Classification of runtime errors

lable objects

BSW modules

fully operational.

be initialized shall be confi-

the SW-C shall report error events only after the DEM is

SAR interfaces shall be describable with the means of the SW-C Template

sing functions shall not be allowed to enter a wait state

on template shall provide means to model the defined trigger conditions of schedu-

data consistency of data which is shared between

ned and documented in the BSW module description

its main processing function(s) has to be executed in a specific order or sequence

SRS\_BSW\_00429 Access to OS is restricted SWS\_Com\_00999

rate main processing functions for read/receive and write/transmit data path

are only allowed to be called from task bodies provided by

vide the possibility to define RAM segments which are not to be initialized during

the BSW Scheduler

macro and function

SWS\_Com\_00224, SWS\_Com\_00225, SWS\_Com\_00486, SWS\_Com\_00534, SWS\_Com\_00772, SWS\_Com\_91003,

SWS\_Com\_00114, SWS\_Com\_00115, SWS\_Com\_00222, SWS\_Com\_00223, SWS\_Com\_00228, SWS\_Com\_00229, SWS\_Com\_00334, SWS\_Com\_00444, SWS\_Com\_00479, SWS\_Com\_00684, SWS\_Com\_00685, SWS\_Com\_00713, SWS\_Com\_00714, SWS\_Com\_00733, SWS\_Com\_00771, SWS\_Com\_00777, SWS\_Com\_00782, SWS\_Com\_00783, SWS\_Com\_00787, SWS\_Com\_00800, SWS\_Com\_00822, SWS\_Com\_00840, SWS\_Com\_00871, SWS\_Com\_00877, SWS\_Com\_91001, SWS\_Com\_91002

SWS\_Com\_00055, SWS\_Com\_00059, SWS\_Com\_00061, SWS\_Com\_00062, SWS\_Com\_00067, SWS\_Com\_00117, SWS\_Com\_00310, SWS\_Com\_00324, SWS\_Com\_00577, SWS\_Com\_00578, SWS\_Com\_00702, SWS\_Com\_00703, SWS\_Com\_00704, SWS\_Com\_00705, SWS\_Com\_00706, SWS\_Com\_00801,

SWS\_Com\_00010, SWS\_Com\_00011, SWS\_Com\_00012, SWS\_Com\_00013, SWS\_Com\_00132, SWS\_Com\_00138, SWS\_Com\_00197, SWS\_Com\_00198, SWS\_Com\_00231, SWS\_Com\_00273, SWS\_Com\_00302, SWS\_Com\_00303, SWS\_Com\_00304, SWS\_Com\_00325, SWS\_Com\_00346, SWS\_Com\_00348, SWS\_Com\_00380, SWS\_Com\_00381, SWS\_Com\_00388, SWS\_Com\_00395, SWS\_Com\_00396, SWS\_Com\_00439, SWS\_Com\_00445, SWS\_Com\_00469, SWS\_Com\_00471, SWS\_Com\_00481, SWS\_Com\_00492, SWS\_Com\_00603, SWS\_Com\_00604, SWS\_Com\_00624, SWS\_Com\_00625, SWS\_Com\_00631, SWS\_Com\_00694, SWS\_Com\_00695, SWS\_Com\_00696, SWS\_Com\_00697, SWS\_Com\_00698, SWS\_Com\_00700, SWS\_Com\_00719, SWS\_Com\_00762, SWS\_Com\_00764, SWS\_Com\_00766, SWS\_Com\_00773, SWS\_Com\_00774, SWS\_Com\_00775, SWS\_Com\_00776, SWS\_Com\_00789, SWS\_Com\_00793, SWS\_Com\_00812, SWS\_Com\_00816, SWS\_Com\_00820, SWS\_Com\_00828, SWS\_Com\_00835, SWS\_Com\_00836, SWS\_Com\_00858, SWS\_Com\_00861, SWS\_Com\_00862, SWS\_Com\_00866,

SWS\_Com\_91004

SWS\_Com\_00802

23 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

LargeDataCOM shall support multiple configuration

le shall support enabling and disabling reception deadline monitoring of I-PDU groups

le shall support starting and stopping multiple I-PDU groups during runtime

le shall support to detect if a received signal or signal group was updated by the

shall be based on the functi-

onality and APIs of DOC\_ISO\_COM

stages SRS\_Com\_00192 The AUTOSAR COM modu-

SRS\_Com\_00218 The AUTOSAR COM modu-

SRS\_Com\_02030 The AUTOSAR COM modu-

sender

SRS\_Com\_02037 AUTOSAR COM module

SWS\_Com\_00867, SWS\_Com\_00868, SWS\_Com\_00878, SWS\_Com\_00879,

SWS\_Com\_00050, SWS\_Com\_00051, SWS\_Com\_00200, SWS\_Com\_00201, SWS\_Com\_00461, SWS\_Com\_00513, SWS\_Com\_00635, SWS\_Com\_00637, SWS\_Com\_00638, SWS\_Com\_00639, SWS\_Com\_00676, SWS\_Com\_00677, SWS\_Com\_00678, SWS\_Com\_00679, SWS\_Com\_00821, SWS\_Com\_00851, SWS\_Com\_00852, SWS\_Com\_00854, SWS\_Com\_00855, SWS\_Com\_00857,

SWS\_Com\_00001, SWS\_Com\_00475, SWS\_Com\_00647, SWS\_Com\_00869,

SWS\_Com\_00300, SWS\_Com\_00301, SWS\_Com\_00574, SWS\_Com\_00575, SWS\_Com\_00794, SWS\_Com\_00870,

SWS\_Com\_00117, SWS\_Com\_00290, SWS\_Com\_00291, SWS\_Com\_00292, SWS\_Com\_00715, SWS\_Com\_00716

SWS\_Com\_00102, SWS\_Com\_00105, SWS\_Com\_00310, SWS\_Com\_00365, SWS\_Com\_00373, SWS\_Com\_00384, SWS\_Com\_00401, SWS\_Com\_00402, SWS\_Com\_00443, SWS\_Com\_00465, SWS\_Com\_00535, SWS\_Com\_00553, SWS\_Com\_00732, SWS\_Com\_00785, SWS\_Com\_00790, SWS\_Com\_00817

SWS\_Com\_00099, SWS\_Com\_00203, SWS\_Com\_00557, SWS\_Com\_00642, SWS\_Com\_00643, SWS\_Com\_00645

SWS\_Com\_00880

SWS\_Com\_00006

SWS\_Com\_00882

SWS\_Com\_00015

SWS\_Com\_00123

SWS\_Com\_00124

SWS\_Com\_00884

SWS\_Com\_00883

SRS\_Com\_02040 AUTOSAR COM and

SRS\_Com\_02041 The AUTOSAR module shall

SRS\_Com\_02042 The AUTOSAR COM modu-

SRS\_Com\_02043 AUTOSAR COM and

SRS\_Com\_02044 AUTOSAR COM and

SRS\_Com\_02045 AUTOSAR COM and

function

SRS\_Com\_02046 The AUTOSAR COM modu-

SRS\_Com\_02058 The AUTOSAR COM modu-

ver side

SRS\_Com\_02067 AUTOSAR COM and

data

SRS\_Com\_02077 The AUTOSAR COM modu-

gurable value

LargeDataCOM shall be configured by using XML as configuration language

handle complex data types as a consistent set of data

le shall fill unused areas/ bits within an I-PDU with a confi-

LargeDataCOM shall provide a receive indication function

LargeDataCOM shall provide a transmit confirmation

LargeDataCOM shall provide a function to request the transmit buffer data for lower layer triggered transmission

le shall support immediate and deferred signal based notification to the RTE

le shall support deadline monitoring for updated signals/signal groups on recei-

LargeDataCOM shall define rules for checking the consistency of configuration

le shall support invalidation of signals at sender side

24 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

SWS\_Com\_00007, SWS\_Com\_00221, SWS\_Com\_00352, SWS\_Com\_00472, SWS\_Com\_00580, SWS\_Com\_00674, SWS\_Com\_00675, SWS\_Com\_00810

SWS\_Com\_00536, SWS\_Com\_00680, SWS\_Com\_00681, SWS\_Com\_00682, SWS\_Com\_00717, SWS\_Com\_00718, SWS\_Com\_00859, SWS\_Com\_00860

SWS\_Com\_00032, SWS\_Com\_00238, SWS\_Com\_00239, SWS\_Com\_00244, SWS\_Com\_00495, SWS\_Com\_00582, SWS\_Com\_00784, SWS\_Com\_00799,

SWS\_Com\_00135, SWS\_Com\_00305, SWS\_Com\_00308, SWS\_Com\_00330, SWS\_Com\_00392, SWS\_Com\_00467, SWS\_Com\_00478, SWS\_Com\_00494, SWS\_Com\_00602, SWS\_Com\_00734, SWS\_Com\_00739, SWS\_Com\_00741, SWS\_Com\_00742, SWS\_Com\_00743, SWS\_Com\_00767, SWS\_Com\_00768, SWS\_Com\_00769, SWS\_Com\_00770

SWS\_Com\_00032, SWS\_Com\_00245, SWS\_Com\_00605, SWS\_Com\_00677, SWS\_Com\_00678, SWS\_Com\_00679, SWS\_Com\_00763, SWS\_Com\_00799,

SWS\_Com\_00008, SWS\_Com\_00352, SWS\_Com\_00579, SWS\_Com\_00723,

SWS\_Com\_00470, SWS\_Com\_00500, SWS\_Com\_00681, SWS\_Com\_00683, SWS\_Com\_00859, SWS\_Com\_00860

SWS\_Com\_00470, SWS\_Com\_00875,

SWS\_Com\_00290, SWS\_Com\_00291, SWS\_Com\_00292, SWS\_Com\_00333, SWS\_Com\_00738, SWS\_Com\_00744

SWS\_Com\_00754, SWS\_Com\_00755,

SWS\_Com\_00690, SWS\_Com\_00711, SWS\_Com\_00712, SWS\_Com\_00724,

SWS\_Com\_00279

SWS\_Com\_00881

SWS\_Com\_00813

SWS\_Com\_00829

SWS\_Com\_00876

SWS\_Com\_00756

SWS\_Com\_00754

25 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

SRS\_Com\_02078 The AUTOSAR COM modu-

SRS\_Com\_02079 The AUTOSAR COM modu-

SRS\_Com\_02080 The AUTOSAR COM modu-

SRS\_Com\_02082 The AUTOSAR COM modu-

SRS\_Com\_02083 The AUTOSAR COM modu-

SRS\_Com\_02084 The AUTOSAR COM modu-

SRS\_Com\_02086 The AUTOSAR COM modu-

extension

SRS\_Com\_02087 The AUTOSAR COM modu-

SRS\_Com\_02088 The AUTOSAR COM modu-

SRS\_Com\_02089 The AUTOSAR COM modu-

SRS\_Com\_02092 The AUTOSAR COM modu-

SRS\_Com\_02091 AUTOSAR COM and

le shall support sign-

invalidated data

signal timeout

signal timeouts

le shall support an optional substitution of received

le shall support substituting the last received value by the init value in case of a

le shall provide two configurable options to handle

LargeDataCOM shall not support splitting of large signals into different I-PDUs

le shall support at most one dynamic length signal per I-

conversion

invalidated data

send request

for each I-PDU

le shall support endianness

le shall support an optional notification when receiving

le shall cancel outstanding repetitions in case of a new

le shall support defining two different transmission modes

le shall support multiple transmission modes

le shall support a configurable signal data based selection mechanism of the two transmission modes

SWS\_Com\_00755, SWS\_Com\_00757, SWS\_Com\_00758, SWS\_Com\_00832

SWS\_Com\_00675, SWS\_Com\_00753

SWS\_Com\_00627, SWS\_Com\_00628, SWS\_Com\_00629, SWS\_Com\_00630, SWS\_Com\_00650, SWS\_Com\_00654, SWS\_Com\_00655, SWS\_Com\_00657, SWS\_Com\_00662, SWS\_Com\_00690, SWS\_Com\_00691, SWS\_Com\_00692, SWS\_Com\_00693, SWS\_Com\_00720, SWS\_Com\_00721, SWS\_Com\_00725, SWS\_Com\_00818, SWS\_Com\_00838, SWS\_Com\_00839, SWS\_Com\_00863,

SWS\_Com\_00759, SWS\_Com\_00760

SWS\_Com\_00588, SWS\_Com\_00687,

SWS\_Com\_00590, SWS\_Com\_00726, SWS\_Com\_00727, SWS\_Com\_00834

SWS\_Com\_00596, SWS\_Com\_00597

SWS\_Com\_00596, SWS\_Com\_00597

SWS\_Com\_00596, SWS\_Com\_00597

SWS\_Com\_00874

SWS\_Com\_00756

SWS\_Com\_00753

SWS\_Com\_00587

SWS\_Com\_00688

26 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

SWS\_Com\_00708

PDU SRS\_Com\_02093 Dynamic length signal must

SRS\_Com\_02094 Dynamic length signals must

SRS\_Com\_02096 The AUTOSAR COM modu-

SRS\_Com\_02098 The AUTOSAR COM modu-

ration

SRS\_Com\_02099 The AUTOSAR COM modu-

SRS\_Com\_02101 The AUTOSAR COM modu-

SRS\_Com\_02102 The AUTOSAR COM modu-

SRS\_Com\_02103 The AUTOSAR COM modu-

SRS\_Com\_02105 The AUTOSAR COM modu-

PDUs

SRS\_Com\_02106 The AUTOSAR COM modu-

SRS\_Com\_02107 The AUTOSAR COM modu-

received I-PDUs

I-PDU Counter

this failure mode

replicated I-PDUs

SRS\_Com\_02097 AUTOSAR COM and

SRS\_Com\_02095 AUTOSAR COM and

be placed last in I-PDU

LargeDataCOM shall use the TP to fragment and reassemble large signals

le shall not support fragmentation towards the RTE

LargeDataCOM shall support dynamical signals with a static maximum length

le shall distinct normal and large signals via its configu-

le shall provide a mechanism to detect out of sequence

le shall support the incrementing and checking of the

le shall support the detection of out of sequence I-PDUs

le shall provide a mechanism to detect corrupted received I-PDUs and to recover from

le shall support transmission and reception of replicated I-

le shall support the detection of failures when receiving

le shall cancel transmission

be of type UINT8n

SWS\_Com\_00841, SWS\_Com\_00842, SWS\_Com\_00843, SWS\_Com\_00844, SWS\_Com\_00845, SWS\_Com\_00846, SWS\_Com\_00847, SWS\_Com\_00848, SWS\_Com\_00849, SWS\_Com\_00850, SWS\_Com\_00851, SWS\_Com\_00852, SWS\_Com\_00854, SWS\_Com\_00855

SWS\_Com\_00357, SWS\_Com\_00361,

SWS\_Com\_00377, SWS\_Com\_00539, SWS\_Com\_00598, SWS\_Com\_00872,

SWS\_Com\_00361, SWS\_Com\_00383, SWS\_Com\_00735, SWS\_Com\_00833

SWS\_Com\_00360, SWS\_Com\_00361,

SWS\_Com\_00377, SWS\_Com\_00701, SWS\_Com\_00872, SWS\_Com\_00873

SWS\_Com\_00373

SWS\_Com\_00873

SWS\_Com\_00362

SWS\_Com\_00370

SWS\_Com\_00487

SWS\_Com\_00442

SWS\_Com\_00442

27 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

requests in case of expired

de a uint8-array based API

shall be updateable at post-

provide a mechanism to route individual signals between I-PDUs in a 1:n

scalable to zero size and zero resource usage when signal routing is not required

monitored signal shall be ignored by the SigG

identified by an unique ID

be handled with signal rou-

be handled with signal group

transmissions

for signal groups

SRS\_Com\_02112 AUTOSAR COM shall provi-

SRS\_PduR\_06002 The routing configuration

SRS\_PduR\_06055 The signal gateway shall

fashion

SRS\_PduR\_06056 Signal Groups shall be routed

SRS\_PduR\_06064 The signal gateway shall be

SRS\_PduR\_06089 The timeout of a deadline

SRS\_PduR\_06097 A configuration shall be

number

SRS\_PduR\_06098 Signal Gateway Error shall

SRS\_PduR\_06099 Signal Gateway Error shall

routing

ting

SRS\_PduR\_06061 Routers shall map only signals

build time

28 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

The *ISO 17356-4:2005 Road vehicles -- Open interface for embedded automotive applications -- Part 4: OSEK/VDX Communication (COM)* is the functional basis of

**[SWS\_Com\_00010]** ⌈The AUTOSAR COM module shall implement all the functionality and all the APIs of [\[17\]](#page-13-2) except the features and APIs mentioned in

**[SWS\_Com\_00011]** ⌈If this AUTOSAR COM specification defines functionality in a different way compared to definitions in [\[17\],](#page-13-2) the AUTOSAR COM module shall implement the functionality defined in this AUTOSAR COM specification.⌋

**[SWS\_Com\_00012]** ⌈The AUTOSAR COM module shall in addition implement all those features, that are defined in this AUTOSAR COM specification and that are not

<span id="page-27-4"></span>**[SWS\_Com\_00013]** ⌈The AUTOSAR COM module may implement the following features of [\[17\].](#page-13-2) If they are implemented in a specific AUTOSAR COM module, the configuration shall disable them by default. This also applies for all other additional

not required, done by the

not required, done by the

not required, done by the

not required, ensured by RTE,

none

none

none

SendMessage

features a specific implementation may provide.⌋ (SRS\_Com\_02037)

*feature in [\[17\]](#page-13-2) Rationale related API in [\[17\]](#page-13-2)*

RTE, see [\[13\]](#page-12-5)

RTE, see [\[13\]](#page-12-5)

RTE, see [\[13\]](#page-12-5)

see [\[13\]](#page-12-5)

Queued messages not required, done by the GetMessageStatus

the AUTOSAR COM module. In this document, it is referenced as [\[17\].](#page-13-2)

<span id="page-27-0"></span>**7 Functional Specification**

<span id="page-27-2"></span>**7.2 General Functionality**

<span id="page-27-3"></span>**7.2.1 AUTOSAR COM basis**

SWS\_Com\_00013.⌋ (SRS\_Com\_02037)

<span id="page-27-1"></span>**7.1 Introduction**

(SRS\_Com\_02037)

part of [\[17\].](#page-13-2)⌋ (SRS\_Com\_02037)

Mapping of a received network message (within an I-PDU) to more than one message data objects (1:n

Mapping of an internal message to more than one message data objects (1:n splitting mechanism)

Mapping an only locally send message to both an external send message object and an internal receive message object (1:n splitting mech-

M:1 sending; mapping of messages from multiple senders to one and the

splitting mechanism)

same message object

anism)

SendZeroMessage

StartCOM, StopCOM, StartCOMExtensions,

StartPeriodic, StopPeriodic

InitMessage

See Chapter [8.3.](#page-85-1)

I\_MessageTimeOut

none

None

macros

COMErrorHook

COMCallback

SendMessage, ReceiveMessage

COMError\_Name1\_Name2

COMErrorGetServiceId

none

none

None

29 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

The signals sent by the AUTOSAR COM module respectively received by the AU-

**Table 1: Excluded features of [17] in the AUTOSAR COM module**

*feature in [\[17\]](#page-13-2) Rationale related API in [\[17\]](#page-13-2)* RTE, see [\[13\]](#page-12-5)

RTE, see [\[13\]](#page-12-5)

Application modes not needed GetComApplicationMode

 Com\_Init Com\_DeInit

ter [8.3.](#page-85-1)

filtering

error hooks

specification.

see [\[13\]](#page-12-5)

Interface to *indirect NM* not needed I\_MessageTransfer,

cept

munication without them

not required, done by the

functionality is partly covered by Com\_TriggerTransmit

the AUTOSAR COM module.

 Com\_IpduGroupStart Com\_IpduGroupStop

I-PDU group mechanism

calls are reentrant. See Chap-

tions are still used in the selection of the transmission mode but there is no signal

Only I-PDU callouts with a defined AUTOSAR interface are supported by the AU-TOSAR COM module. This is to avoid proprietary solutions.

defines an own interface for error reporting instead of using

callback function of the AU-TOSAR COM module will be explicitly defined within the AUTOSAR COM module's

Zero size messages it is possible to set up com-

Overlapping messages in an I-PDU no use case, dangerous con-

Usage of OIL OIL is not used to configure

Start and stop of periodic messages no use case, is realized by

Reentrancy Not all of the AUTOSAR API

Sender side filtering no use case, the filter condi-

Error hook routine The AUTOSAR COM module

Interface for callback routines The signatures for the used

Internal communication not required, ensured by RTE,

TOSAR COM module could have the values defined in [Table 2.](#page-29-1)

Start-up behavior replaced by

Notification mechanisms TASK,

Network-order message callout

CPU-order message callout

<span id="page-28-0"></span>**7.2.2 Signal Values**

FLAG and EVENT

A valid value after initialization phase, which is sent by the AUTOSAR COM module respectively, received by AUTOSAR COM module.

**Table 2: Possible signal values**

<span id="page-29-2"></span>**[SWS\_Com\_00675]** ⌈The AUTOSAR COM module shall support the following data

The type uint8[n] is mapped to either ComSignalType *UINT8\_N or UINT8\_DYN*.⌋

**[SWS\_Com\_00007]** ⌈The AUTOSAR COM module shall support endianness conversion for all supported signed and unsigned integer data types (see

**[SWS\_Com\_00810]** ⌈The AUTOSAR COM module shall treat non-integer data types (e.g. uint8[n] or float32) either like integer data types of the matching size or leave their contents uninterpreted in case their ComSignalEndianness is configured to

**[SWS\_Com\_00472]** ⌈The AUTOSAR COM module shall interpret opaque data as

For opaque data endianness, conversion has to be configured to *OPAQUE* (see

**[SWS\_Com\_00674]** ⌈The AUTOSAR COM module shall extend the endianness con-

uint8[n] and shall always map it to an n-bytes sized signal.⌋ (SRS\_Com\_02078)

version defined in [\[17\]](#page-13-2) Chapter 2.4 to signed data types.⌋ (SRS\_Com\_02078)

30 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

*Signal value Remark*

types:

 boolean uint8 uint16 uint32 uint64 sint8 sint16 sint32 sint64 uint8[n] float32 float64

init value See Chapter [7.3.1.4](#page-35-2) for details. Data invalid value See Chapter [7.3.4](#page-44-0) for details. <value> This is the normal case:

<span id="page-29-1"></span><span id="page-29-0"></span>**7.2.3 Endianness Conversion and Sign Extension**

(SRS\_Com\_02078, SRS\_Com\_02094)

**[SWS\\_Com\\_00675](#page-29-2)**).⌋ (SRS\_Com\_02078)

*OPAQUE*.⌋ (SRS\_Com\_02078)

[ECUC\\_Com\\_00157\)](#page-169-0).

31 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

In [\[17\]](#page-13-2) Chapter 2.4 defines the endianness conversion for unsigned data types. The associated configurations can be found in Chapter [10.](#page-134-0) See also [ECUC\\_Com\\_00127](#page-170-0)

**[SWS\_Com\_00829]** ⌈The AUTOSAR COM module shall extend the endianness conversion defined in [\[17\]](#page-13-2) Chapter 2.4 to signals of signal groups.⌋ (SRS\_Com\_02086)

AUTOSAR COM handles signals and group signals equaly with respect to endian-

**[SWS\_Com\_00008]** ⌈The AUTOSAR COM module shall extend received data to the size of the ComSignalType of the receive signal (sign extension).⌋

The platform specific representation of signed data has to be taken into account.

**Example:** A 10-Bit signed signal is received and copied by Com\_ReceiveSignal to a 16-Bit signed integer variable. If (–3)decimal is received, the received 10-Bit signal has a value of 1111111101b. While copying it to the 16-Bit integer variable the value will

**[SWS\_Com\_00723]** ⌈The AUTOSAR COM module shall extend the init value (ComSignalInitValue) of a signal to the size of its ComSignalType.⌋

Note that the AUTOSAR COM module will not need to perform sign extensions on sender side as it is guaranteed that the values to be transmitted will always be sign-

**[SWS\_Com\_00579]** ⌈The AUTOSAR COM module shall not support sign extension

**[SWS\_Com\_00221]** ⌈The AUTOSAR COM module shall perform endianness conversion before the I-PDU callout on sender side. For an overview, see Chapter [7.16.](#page-77-4)⌋

**[SWS\_Com\_00352]** ⌈The AUTOSAR COM module shall perform sign extensions and endianness conversion before performing filtering and notification detection on

**[SWS\_Com\_00580]** ⌈Beside endianness conversion, the AUTOSAR COM module shall not support further conversions for signals with ComSignalType FLOAT32 or FLOAT64. That is endianness conversion shall be supported but complex conversion or normalizations of fractions, exponents, signs or bias values shall not be support-

Negative values of signed data will be mapped correctly.

for float32 and float64 data types.⌋ (SRS\_Com\_02086)

receiver side.⌋ (SRS\_Com\_02078, SRS\_Com\_02086)

be extended to 1111111111111101b.

extended. See also [SWS\\_Com\\_00785.](#page-202-0)

and [ECUC\\_Com\\_00157.](#page-169-0)

ness conversion.

(SRS\_Com\_02086)

(SRS\_Com\_02086)

(SRS\_Com\_02078)

ed.⌋ (SRS\_Com\_02078)

32 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

**[SWS\_Com\_00694]** ⌈The AUTOSAR COM module shall evaluate each filtering con-

**[SWS\_Com\_00695]** ⌈The AUTOSAR COM module shall filter out signals only at

**[SWS\_Com\_00602]** ⌈The AUTOSAR COM module shall use filtering mechanisms on sender side for Transmission Mode Conditions (TMC) but it shall not filter out signals

The AUTOSAR COM module only provides the following ComFilterAlgorithms of that

To reduce complexity the AUTOSAR COM module does not support all filters defined in [\[17\].](#page-13-2) The not supported filters are either obsolete or special cases of other filters. For example, the filter *NEW\_IS\_DIFFERENT* is a special case of *MASKED\_NEW\_-*

**[SWS\_Com\_00325]** ⌈The AUTOSAR COM module shall support all filter mechanisms listed in [ECUC\\_Com\\_00146,](#page-146-1) considering the exceptions defined in

<span id="page-31-1"></span>**[SWS\_Com\_00380]** ⌈For signals with ComSignalType *FLOAT32*, *FLOAT64*, *UINT8\_N* or *UINT8\_DYN*, the AUTOSAR COM module shall only support ComFilterAlgorithm configured to *ALWAYS, NEVER* or ONE\_EVERY\_N.⌋

<span id="page-31-2"></span>**[SWS\_Com\_00439]** ⌈For signals with ComSignalType configured to *BOOLEAN*, the

AUTOSAR COM module shall only support ComFilterAlgorithm configured to:

For Transmission Mode Selection (TMS) see Chapters [7.3.3.2](#page-38-0) and [7.3.3.3.](#page-40-0)

<span id="page-31-0"></span>**7.2.4 Filtering**

 *ALWAYS NEVER*

(SRS\_Com\_02037)

 *ALWAYS NEVER*

*ONE\_EVERY\_N*

⌋ (SRS\_Com\_02037)

 *MASKED\_NEW\_EQUALS\_X MASKED\_NEW\_DIFFERS\_X*

*MASKED\_NEW\_DIFFERS\_MASKED\_OLD*

dition to either true or false.⌋ (SRS\_Com\_02037)

which are defined in [\[17\],](#page-13-2) see [ECUC\\_Com\\_00146:](#page-146-1)

*MASKED\_NEW\_DIFFERS\_MASKED\_OLD*

*DIFFERS\_MASKED\_OLD* with a fully set mask.

[SWS\\_Com\\_00380](#page-31-1) and [SWS\\_Com\\_00439.](#page-31-2)⌋ (SRS\_Com\_02037)

receiver side.⌋ (SRS\_Com\_02037)

on sender side.⌋ (SRS\_Com\_02083)

 *MASKED\_NEW\_EQUALS\_X MASKED\_NEW\_DIFFERS\_X*

 *NEW\_IS\_WITHIN NEW\_IS\_OUTSIDE ONE\_EVERY\_N*

33 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

**[SWS\_Com\_00231]** ⌈In the case of ComFilterAlgorithm is configured to

**[SWS\_Com\_00764]** ⌈For signals and group signals with ComBitSize configured to 0, the AUTOSAR COM module shall not support the filter algorithm *Masked\_New\_-*

**[SWS\_Com\_00866]** ⌈In case the configured filter condition is MASKED\_- NEW\_DIFFERS\_X, MASKED\_NEW\_EQUALS\_X, NEW\_IS\_OUTSIDE or NEW\_IS\_- WITHIN, the AUTOSAR COM module shall calculate the reception filter by using only the least significant ComBitSize bits of the filter parameters.⌋ (SRS\_Com\_02037)

**[SWS\_Com\_00273]** ⌈If the AUTOSAR COM module filters out a signal on receiver side, i.e. filter condition evaluates to false, the AUTOSAR COM module shall discard that signal and shall not process it. See also [SWS\\_Com\\_00303.](#page-32-0)⌋ (SRS\_Com\_02037)

**[SWS\_Com\_00836]** ⌈If the AUTOSAR COM module filters out a group signal on receiver side, i.e. filter condition evaluates to false, the AUTOSAR COM module shall

**[SWS\_Com\_00132]** ⌈The AUTOSAR COM module shall support the filtering mechanisms as defined in [ECUC\\_Com\\_00146](#page-146-1) also for signed data types.⌋

In the case a filter is evaluated before a send-API has written the corresponding signal, there needs to be a way to determine the filter state of this signal. Some of the filters require a *new\_value* to evaluate the filter. However, this is only available after the signal has been updated using a send-API. Therefore, it is necessary to define the value used by the filter for *new\_value* in the period before the first send takes

**[SWS\_Com\_00603]** ⌈The AUTOSAR COM module shall set the *old\_value* of the filtering mechanisms for each signal to the ComSignalInitValue [\(ECUC\\_Com\\_00170\)](#page-169-1)

**[SWS\_Com\_00604]** ⌈Until the application has not updated the *new\_value* of the filtering mechanisms for a signal, the AUTOSAR COM module shall use the ComSig-

The next two requirements clarify the definitions of [\[17\]](#page-13-2) according to the update of the

**[SWS\_Com\_00302]** ⌈If the AUTOSAR COM module evaluates a filter for a signal to true, (value is not filtered out) then the AUTOSAR COM module shall place the value

<span id="page-32-0"></span>**[SWS\_Com\_00303]** ⌈When a value is being filtered, if the filter does not allow the passage of the value (i.e. the filter evaluates to false) then the AUTOSAR COM module shall not place that value into *old\_value* (as defined in [\[17\]\)](#page-13-2).⌋

during start-up. See also [\[17\].](#page-13-2)⌋ (SRS\_Com\_02037)

*ONE\_EVERY\_N*, the AUTOSAR COM module shall

nalInitValue as the *new\_value* for that signal.⌋ (SRS\_Com\_02037)

of that signal into *old\_value* (as defined in [\[17\]\)](#page-13-2).⌋ (SRS\_Com\_02037)

discard the whole signal group and shall not process it.⌋ (SRS\_Com\_02037)

*Differs\_Masked\_Old.*⌋ (SRS\_Com\_02037)

(SRS\_Com\_02037)

*old\_value* of filters.

(SRS\_Com\_02037)

place.

34 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

set OCCURRENCE to zero when OCCURRENCE == PERIOD

For definition of OCCURRENCE, FILTER, OFFSET and PERIOD see [\[17\].](#page-13-2)

then more than one signal must pass through the filter before it returns true.

true, the OCCURRENCE is also set to zero, see [SWS\\_Com\\_00787.](#page-47-0)

Configuring ComFilterAlgorithm to *ONE\_EVERY\_N* for a signal has the effect that the signal is passed by the filter (i.e. the filter returns true) once every PERIOD calls of the filter. If the OFFSET parameter is zero then the first time the filter is used the signal is allowed to pass (i.e. filter returns true). If the OFFSET is greater than zero

In case the I-PDU is started by Com\_IpduGroupStart with parameter initialize set to

The associated configuration items can be found in Chapter [10,](#page-134-0) see

**[SWS\_Com\_00793]** ⌈For a signal with a configured reception filter MASKED\_NEW\_DIFFERS\_MASKED\_OLD, the AUTOSAR COM module shall treat the first value received for this signal after a reception deadline monitoring timeout occurred for this signal the same way as if the value has passed the filter criteria.⌋

Hence, the AUTOSAR COM module will let pass any value for the filter MASKED\_NEW\_DIFFERS\_MASKED\_OLD after an RX deadline timeout for the

The AUTOSAR COM module provides an integrated Signal Gateway for forwarding

The routing relations are be statically configured via the ComGwMapping configura-

As shown in [Figure 4](#page-80-0) and [Figure 5,](#page-81-0) the integrated Signal Gateway acts as a receiver for all signals or group signals which are configured as a source for gatewayed sig-

After the Signal Gateway received signal or group signals for routing, it acts immediately as a sender for these signals or group signals respectively. This is shown in [Figure 3](#page-79-0) and [Figure 5.](#page-81-0) The signal processing does not differ if the integrated Signal

Gateway forwards a signal/ group signal or if a Software Component sends it.

This definition exists to clarify the description of the *ONE\_EVERY\_N* filter in [\[17\].](#page-13-2)

set FILTER to true, when OCCURRENCE == OFFSET

increment OCCURRENCE after filter processing

⌋ (SRS\_Com\_02037)

[ECUC\\_Com\\_00339.](#page-146-2)

(SRS\_Com\_02037)

<span id="page-33-0"></span>associated I-PDU.

nals.

**7.2.5 Signal Gateway**

signals and group signals in a 1:n manner.

tion container (see [ECUC\\_Com\\_00544\)](#page-192-1).

35 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

This initialization chapter is not complete. Details about initialization of some AU-TOSAR COM module's features are described within the different feature chapters.

Since the gateway relations are statically configured, an optimized Signal Gateway might skip some processing stages for concrete configurations. For example, the endianness conversion is not necessary in certain cases. Of course, such optimizations should not lead to any different logical behavior or different representations on the target bus. Optimizations may only be introduced to increase the Signal Gate-

As shown in [Figure 4](#page-80-0) a received signal or group signal might be received on the local

[Figure 3](#page-79-0) and [Figure 4](#page-80-0) show shadow buffers only for group signals that are received by the RTE. The integrated Signal Gateway has of course to ensure to handle group signals consistently but there is no predetermined way in which this must be imple-

**[SWS\_Com\_00370]** ⌈The Signal Gateway of the AUTOSAR COM module shall scale

<span id="page-34-2"></span>**[SWS\_Com\_00217]** ⌈The AUTOSAR COM module shall initialize each I-PDU during execution of Com\_Init (SWS\_Com\_00432), firstly byte wise with the ComTxIPduUnusedAreasDefault value and then bit wise according to initial values (ComSignalInitValue) of the contained signals and the update-bits (see

The C initialization code, also known as *start-up code*, initializes global and static variables with the initial values. It must be executed before any call of an AUTOSAR

**[SWS\_Com\_00128]** ⌈The AUTOSAR COM module's initialization function Com\_Init (SWS\_Com\_00432) shall initialize all internal data that is not yet initialized by the

**[SWS\_Com\_00328]** ⌈The AUTOSAR COM module's initialization function Com\_Init (SWS\_Com\_00432) shall not enable Inter-ECU communication.⌋ (SRS\_BSW\_00101)

<span id="page-34-0"></span>down to no size if no signal routing functionality is needed.⌋ (SRS\_PduR\_06064)

This chapter describes the actions that will be performed during Com\_Init.

ECU and be a source for a gateway action at the same time.

way's performance.

**7.3 Normal Operation**

<span id="page-34-1"></span>**7.3.1 Start-Up Behavior**

**7.3.1.1 Preconditions**

COM module's service.

**7.3.1.2 Initialization**

[SWS\\_Com\\_00117\)](#page-35-3).⌋ (SRS\_BSW\_00101)

*start-up code* e.g. C-structs.⌋ (SRS\_BSW\_00101)

mented.

36 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

Explemary communication use cases that the AUTOSAR COM module can deal with

**7.3.1.3 Initialization of Not Used Areas of an I-PDU**

**7.3.1.4 Initialization of Signals and Update-Bits**

<span id="page-35-2"></span>(SRS\_BSW\_00101, SRS\_Com\_02042)

**7.3.1.5 Initialization of I-PDU Groups**

signal.

SRS\_Com\_02058)

<span id="page-35-0"></span>(SRS\_Com\_00218)

**7.3.2 De-Initialization**

**7.3.3 Communication Modes**

are shown in Chapter [12.](#page-206-0)

**[SWS\_Com\_00015]** ⌈The AUTOSAR COM module shall fill not used areas within an I-PDU with a value determined by configuration parameter ComTxIPduUnusedAreasDefault [\(ECUC\\_Com\\_00017\)](#page-161-0) e.g. 0xFF.⌋

**[SWS\_Com\_00098]** ⌈The AUTOSAR COM module shall initialize each signal of n-bit sized signal type on sender and receiver side with the lower n-bits of its configuration

The configured ComSignalInitValues [\(ECUC\\_Com\\_00170\)](#page-169-1) are also used for the

The ComSignalInitValue [\(ECUC\\_Com\\_00170\)](#page-169-1) of a signal can be identical to its ComSignalDataInvalidValue [\(ECUC\\_Com\\_00391\)](#page-168-0). These can be different for each

<span id="page-35-3"></span>**[SWS\_Com\_00117]** ⌈The AUTOSAR COM module shall clear all update-bits during initialization. See also [SWS\\_Com\\_00059.](#page-68-1)⌋ (SRS\_BSW\_00101, SRS\_Com\_02030,

<span id="page-35-4"></span>**[SWS\_Com\_00444]** ⌈By default, all I-PDU groups shall be in the state stopped and they shall not be started automatically by a call to Com\_Init (SWS\_Com\_00432).⌋

The AUTOSAR COM module provides the API function Com\_DeInit (SWS\_Com\_00130) for de-initialization of the COM layer. This means, after deinitialization of the layer, no communication via the AUTOSAR COM module is possi-

This chapter defines the signal flow in the AUTOSAR COM module. It further defines the different transmission modes provided by the AUTOSAR COM module. Chapter [7.3.3.2](#page-38-0) defines a mechanism to switch between two transmission modes for one

<span id="page-35-1"></span>ble and all started I-PDU groups are stopped, see also [SWS\\_Com\\_00129.](#page-87-0)

I-PDU. The replication of signals is defined in Chapter [7.3.3.4.](#page-42-0)

parameter ComSignalInitValue [\(ECUC\\_Com\\_00170\)](#page-169-1).⌋ (SRS\_BSW\_00101)

initialization of the signal in the related I-PDU; see [SWS\\_Com\\_00217.](#page-34-2)

37 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

<span id="page-36-0"></span>**7.3.3.1 Transfer Properties and I-PDU Transmission Mode**

on and are to be completed with the definitions in [\[17\]](#page-13-2) Chapter 2.3.3.

The AUTOSAR COM module supports several *transfer properties* for signals and several *transmission modes* for I-PDUs. The definitions in this chapters are based

**[SWS\_Com\_00330]** ⌈At any send request of a signal with ComTransferProperty *TRIGGERED* assigned to an I-PDU with ComTxModeMode *DIRECT* or *MIXED*, the AUTOSAR COM module shall immediately (within the next main function at the latest) initiate ComTxModeNumberOfRepetitions plus one transmissions of the as-

**[SWS\_Com\_00767]** ⌈At any send request of a signal with ComTransferProperty *TRIGGERED\_WITHOUT\_REPETITION* assigned to an I-PDU with ComTx-ModeMode *DIRECT* or *MIXED*, the AUTOSAR COM module shall immediately (within the next main function at the latest) initiate one transmission of the assigned I-

**[SWS\_Com\_00734]** ⌈At a send request of a signal with ComTransferProperty *TRIGGERED\_ON\_CHANGE* assigned to an I-PDU with ComTxModeMode *DIRECT* or *MIXED*, the AUTOSAR COM module shall immediately (within the next main function at the latest) initiate ComTxModeNumberOfRepetitions plus one transmissions of the assigned I-PDU, if the new sent signal differs to the locally stored (last sent or

**[SWS\_Com\_00768]** ⌈At a send request of a signal with ComTransferProperty TRIG-GERED\_*ON\_CHANGE\_WITHOUT\_REPETITION* assigned to an I-PDU with ComTxModeMode *DIRECT* or *MIXED*, the AUTOSAR COM module shall immediately (within the next main function at the latest) initiate one transmission of the assigned I-PDU, if the new sent signal differs to the locally stored (last sent or init) in

**[SWS\_Com\_00762]** ⌈The AUTOSAR COM module shall not support the transfer properties *TRIGGERED\_ON\_CHANGE* and *TRIGGERED\_ON\_CHANGE\_WITH-OUT\_REPETITION* for signals and group signals with ComBitSize configured to 0.⌋

The support of the transfer properties TRIGGERED\_ON\_CHANGE and TRIG-GERED\_ON\_CHANGE\_WITHOUT\_REPETITION is not restricted to certain signal types. Hence, they are supported for all possible signal types. This includes even the

The details of the transmission replication mechanism are specified in Chapter

7.3.3.1.1 **Signals**

signed I-PDU.⌋ (SRS\_Com\_02083)

init) in length or value.⌋ (SRS\_Com\_02083)

length or value.⌋ (SRS\_Com\_02083)

byte array types, e.g. UINT8\_N.

(SRS\_Com\_02037)

[7.3.3.4.](#page-42-0)

PDU.⌋ ( SRS\_Com\_02083)

38 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

to the locally stored (last sent or init) in length or value.⌋ (SRS\_Com\_02083)

**[SWS\_Com\_00135]** ⌈The AUTOSAR COM module shall not initiate transmissions for I-PDUs that have the ComTxModeMode [\(ECUC\\_Com\\_00137\)](#page-189-0) *NONE*.⌋

It is possible to request I-PDUs with ComTxModeMode *NONE* via Com\_Trigger-

A pending signal associated with an I-PDU is transmitted if the I-PDU's transmission is triggered for any reason. For example, if a signal with ComTransferProperty *TRIGGERED* within the same I-PDU is sent or the I-PDU sending is scheduled be-

The bus-timing of I-PDUs can be controlled by send requests of the RTE in combination with the transmission mode and the transfer property as described above. Additionally, the PDU Router, especially in case of FlexRay and LIN, can control it with the service Com\_TriggerTransmit. In the latter case, the PDU Router requests

The function Com\_TriggerTransmit can be called for any I-PDU regardless of its transmission mode. This allows LIN and FlexRay to use all the available transmission modes, particularly for sporadic communication. The NM also uses this mechanism

In AUTOSAR COM also signal groups and group signals may have a transfer property, defining in combination with the transmission mode, if the I-PDU is sent out in

**[SWS\_Com\_00741]** ⌈At any send request of a signal group with ComTransferProperty *TRIGGERED* assigned to an I-PDU with ComTxModeMode *DIRECT* or *MIXED*, the AUTOSAR COM module shall immediately (within the next main function at the latest) initiate ComTxModeNumberOfRepetitions plus one transmissions of the as-

**[SWS\_Com\_00769]** ⌈At any send request of a signal group with ComTransferProperty *TRIGGERED\_WITHOUT\_REPETITION* assigned to an I-PDU with ComTx-ModeMode *DIRECT* or *MIXED*, the AUTOSAR COM module shall initiate one transmission of the assigned I-PDU within the next main function at the latest.⌋

**[SWS\_Com\_00742]** ⌈Regarding signal groups with ComTransferProperty *TRIG-GERED\_ON\_CHANGE* which do not contain any signals that have an own

At any send request of such a signal group assigned to an I-PDU with ComTx-ModeMode *DIRECT* or *MIXED*, the AUTOSAR COM module shall immediately (within the next main function at the latest) initiate ComTxModeNumberOfRepetitions plus one transmissions of the assigned I-PDU, if at least one new sent group signal differs

case of an update of a signal group or group signal, respectively.

cause of ComTxModeMode *PERIODIC* or *MIXED*.

I-PDUs to be sent from the AUTOSAR COM module.

(SRS\_Com\_02083)

<span id="page-37-0"></span>to send user data.

(SRS\_Com\_02083)

7.3.3.1.2 **Signal Groups**

signed I-PDU.⌋ (SRS\_Com\_02083)

ComTransferProperty configured:

Transmit.

39 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

**[SWS\_Com\_00743]** ⌈Regarding signal groups with ComTransferProperty *TRIGGERED\_ON\_CHANGE* which contain any signals that have an own ComTrans-

At any send request of such a signal group assigned to an I-PDU with ComTxModeMode *DIRECT* or *MIXED*, the AUTOSAR COM module shall immediately (within the next main function at the latest) initiate ComTxModeNumberOfRepetitions plus one transmissions of the assigned I-PDU, if at least one new sent group signal configured with ComTransferProperty *TRIGGERED\_ON\_CHANGE* differs to

**[SWS\_Com\_00770]** ⌈At a send request of a signal group with ComTransferProperty *TRIGGERED\_ON\_CHANGE\_WITHOUT\_REPETITION* assigned to an I-PDU with ComTxModeMode *DIRECT* or *MIXED*, the AUTOSAR COM module shall immediately (within the next main function at the latest) initiate one transmission of the assigned I-PDU, if at least one new sent group signal differs to the locally stored (last

I-PDUs carry signals. Because an I-PDU can contain more than one signal, in the following, a method is defined to derive the I-PDU's transmission mode from the state

The AUTOSAR COM module allows configuring statically two different transmission modes for each I-PDU (see [SWS\\_Com\\_00032\)](#page-39-0). The transmission mode of an I-PDU that is valid at a specific point in time is selected using only the values of the signals

The signals of one I-PDU that contribute to the selection of one of the two transmission modes as well as the conditions used for the selection of the transmission mode

For the selection of the transmission mode, the AUTOSAR COM module treats group

<span id="page-38-1"></span>**[SWS\_Com\_00676]** ⌈For the evalutation of a TMS, the AUTOSAR COM module shall take all those (group) signals into account which configuration include a configured ComFilter container. See included containers of ComSignal and ComGroupSig-

If a signal of an I-PDU with ComIPduDirection configured to *SEND* has a configuration container ComFilter included, the signal is named to *contribute* to the TMS of this I-PDU. If the configuration container for that signal has no assigned configuration

<span id="page-38-2"></span>**[SWS\_Com\_00677]** ⌈If no signal within an I-PDU contributes to the calculation of the TMS, then the AUTOSAR COM module shall evaluate the TMS of this I-PDU as

the locally stored (last sent or init) in length or value.⌋ (SRS\_Com\_02083)

**7.3.3.2 Selection of the Transmission Mode for one specific I-PDU**

<span id="page-38-0"></span>sent or init) in length or value.⌋ (SRS\_Com\_02083)

of the signals that are contained in one specific I-PDU.

are configured statically, see [SWS\\_Com\\_00676.](#page-38-1)

container ComFilter, then it does *not contribute* to a TMS.

true.⌋ (SRS\_Com\_02084, SRS\_Com\_02041)

that are mapped to this I-PDU.

signals like normal signals.

nal.⌋ (SRS\_Com\_02041)

ferProperty configured:

40 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

**[SWS\_Com\_00678]** ⌈If the AUTOSAR COM module evaluates the TMC of a contributing signal as true, then the AUTOSAR COM module shall evaluate the TMS as

**[SWS\_Com\_00679]** ⌈If the AUTOSAR COM module evaluates no TMC of a contributing signal as true, then the AUTOSAR COM module shall evaluate the TMS as

**[SWS\_Com\_00605]** ⌈The AUTOSAR COM module shall define a Transmission Mode Selector, for each I-PDU. See definition of TMS above.⌋ ( SRS\_Com\_02084)

**[SWS\_Com\_00245]** ⌈The AUTOSAR COM module shall re-calculate the TMS for an I-PDU, after a contained signal was updated by a call to Com\_SendSignal or

**[SWS\_Com\_00763]** ⌈For the calculation of the transmission mode with the configured condition *MASKED\_NEW\_DIFFERS\_MASKED\_OLD*, the AUTOSAR COM

**[SWS\_Com\_00813]** ⌈For the calculation of the transmission mode with a configured condition *MASKED\_NEW\_DIFFERS\_X*, *MASKED\_NEW\_EQUALS\_X*, *NEW\_IS\_- OUTSIDE* or *NEW\_IS\_WITHIN*, the AUTOSAR COM module shall use all bits of the

Note that a signal with ComFilterAlgorithm configured to *ALWAYS,* will always set the TMS of the respective I-PDU to true. Therefore, care must be taken when defining

<span id="page-39-0"></span>**[SWS\_Com\_00032]** ⌈If the TMS of an I-PDU evaluates to true, then the AUTOSAR COM module shall use the ComTxModeMode defined in configuration container ComTxModeTrue [\(ECUC\\_Com\\_00455\)](#page-191-2) for that I-PDU.⌋ (SRS\_Com\_02082,

**[SWS\_Com\_00799]** ⌈If the TMS for an I-PDU evaluates to false, then the AUTOSAR COM module shall use the ComTxModeMode defined in configuration container ComTxModeFalse [\(ECUC\\_Com\\_00454\)](#page-191-3) for that I-PDU.⌋ (SRS\_Com\_02082,

**[SWS\_Com\_00238]** ⌈In each of the two TMS states, the rules for combination of transfer properties of signals and transmission modes of I-PDUs shall apply as de-

**[SWS\_Com\_00239]** ⌈When the TMS state of an I-PDU changes, the AUTOSAR COM module shall use the now valid transmission mode immediately (within the next main function at the latest). That means, first the AUTOSAR COM module shall perform the mode change and after that, the AUTOSAR COM module shall execute any resulting calls to PduR\_ComTransmit caused by mode change.⌋ (SRS\_Com\_02082)

module shall use the least significant ComBitSize bits only.⌋ (SRS\_Com\_02084)

true.⌋ (SRS\_Com\_02084, SRS\_Com\_02041)

false.⌋ (SRS\_Com\_02084, SRS\_Com\_02041)

Com\_SendSignalGroup.⌋ (SRS\_Com\_02084)

configured ComSignalType.⌋ (SRS\_Com\_02084)

the signals that contribute to the TMS.

fined in [\[17\]](#page-13-2) Section 2.3.⌋ (SRS\_Com\_02082)

SRS\_Com\_02084)

SRS\_Com\_02084)

41 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

**[SWS\_Com\_00244]** ⌈If a change of the TMS causes a change of the transmission mode for an I-PDU, then the AUTOSAR COM module shall restart the timer for the cycle time of the transmission mode *PERIODIC* and *MIXED*.⌋ (SRS\_Com\_02082)

**[SWS\_Com\_00495]** ⌈When a call to Com\_SendSignal or Com\_SendSignalGroup results into a change of the transmission mode of a started I-PDU to the transmission mode *PERIODIC* or *MIXED*, then the AUTOSAR COM module shall start the new transmission cycle with a call to PduR\_ComTransmit within the next main function at the latest. The transmission shall be initiated regardless of the transfer property of the signal or signal group that caused the transmission mode switch. The minimum delay time shall still be respected. See also Figure 5 *The AUTOSAR COM module's* 

The ComTxModeTimeOffset is not respected. It is only respected by explicit I-PDU transmission mode switches, for example by Com\_IpduGroupStart or

**[SWS\_Com\_00582]** ⌈If a change of the TMS causes a change to the transmission mode *DIRECT,* an immediate (within the next main function at the latest unless shifted due to the MDT) direct/ n-times transmission to the underlying layer shall be initi-

The above requirement clarifies the behavior in case the TMS-switch to ComTx-ModeMode *DIRECT* was triggered by a signal with ComTransferProperty *PENDING*.

If the ComTxModeMode of an I-PDU is configured to *NONE* no transmission will be initiated by AUTOSAR COM. This can be used to prevent transmitting an I-PDU, for

**[SWS\_Com\_00478]** ⌈The AUTOSAR COM module shall send out an I-PDU at most

After a send request from the RTE for a specific signal, the signal is written to the appropriate I-PDU buffer as defined by configuration, and the selection of the trans-

<span id="page-40-0"></span>once within one call of Com\_MainFunctionTx.⌋ (SRS\_Com\_02083)

mission mode of the I-PDUs is done according to Chapter [7.3.3.2.](#page-38-0)

**7.3.3.3 Signal Flow and Transmission Mode Selection**

*interaction model for reception*. ⌋ (SRS\_Com\_02082)

example in case the TMS evaluates to false.

Com\_SwitchIpduTxMode.

ated.⌋ (SRS\_Com\_02082)

[Figure 2](#page-41-0) shows the signal flow:

false

update signal in I-PDU

Evaluation of Transmission Mode Condition C(Signal1 , I-PDUk)

Conditions are the same as Filters in [\[17\]](#page-13-2)

Conditions are the same as Filters in [\[17\]](#page-13-2)

Evaluation of Transmission Mode Condition C(Signal 2, I-PDUk)

update signal in I-PDU

update signal in I-PDU

Evaluation of Transmission Mode Condition C(Signal 3, I-PDUk)

Conditions are the same as Filters in [\[17\]](#page-13-2)

gateway false

false

true

Evaluation of Transmission Mode Selector (TMS) for I-PDU<sup>k</sup>

true

true

42 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

<span id="page-41-0"></span>**Figure 2: Logical signal flow in the AUTOSAR COM module shown for two signals (Signal1 and Signal2) that are mapped to one I-PDU (IPDUk)**

Signal 1

Signal 2

Signal based

From RX side – after endianness conversion and sign extension

From RX side – before endianness conversion and sign extension

RX TX

AUTOSAR CP R19-11

Signal 1

IPDU<sup>k</sup>

Signal 2

Signal 3

43 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

**[SWS\_Com\_00494]** ⌈If within the transmission mode *MIXED* an N-Times transmission request overlaps with the cyclic part of the mixed transmission the cyclic trans-

<span id="page-42-0"></span>**7.3.3.4 Replication of Signal Transmission Requests**

ComTxModeNumberOfRepetitions [\(ECUC\\_Com\\_00281\)](#page-189-1).

firmation.⌋ (SRS\_Com\_02083)

request can safely be ignored.

mode and N-Times transmission.

mission mode of [\[17\].](#page-13-2)

stances.

The number of repetitions of transmission requests in the ComTxModeMode *DIRECT* or *MIXED* for a send request by the RTE is defined by configuration parameter

**[SWS\_Com\_00467]** ⌈If ComRetryFailedTransmitRequests is not set to TRUE and an I-PDU with ComTxModeMode DIRECT or MIXED and ComTxModeNumberOfRepetitions set to 0 is triggered for sending, the AUTOSAR COM module shall invoke PduR\_ComTransmit for this I-PDU just once, independently of the result of the con-

Configuring ComTxModeNumberOfRepetitions to 0 imitates the original direct trans-

**[SWS\_Com\_00279]** ⌈If a new send request is received from the RTE while sending n transmissions belonging together (e.g. after the 3rd of 5 repetitions, see [SWS\\_Com\\_00305\)](#page-42-1) the AUTOSAR COM module shall cancel the outstanding transmission repetitions and start processing the new request within the next main func-

<span id="page-42-1"></span>**[SWS\_Com\_00305]** ⌈In case of sending an I-PDU with ComTxModeMode *DIRECT* or *MIXED* and ComTxModeNumberOfRepetitions greater than 0, the AUTOSAR COM module shall call PduR\_ComTransmit periodically, with period ComTx-ModeRepetitionPeriod until *ComTxModeNumberOfRepetitions plus one* successful

SWS\_Com\_00305 assumes that CAN does not have a queue for these I-PDUs. There is a race condition in the interaction between the CAN driver, interface and hardware that may cause an extra transmission to occur in certain unlikely circum-

If the underlying layer returns E\_NOT\_OK while an N-Times transmission is in progress, this error notification will be ignored, unless ComRetryFailedTransmitRequests is set to true (see also [SWS\\_Com\\_00773\)](#page-43-0). As [SWS\\_Com\\_00305](#page-42-1) specifies, only confirmed transmissions are counted for the N-Times transmission, erroneous send

If the N-Times transmission is requested in transmission mode *MIXED* after a cyclic transmission of the *MIXED* transmission mode with a pending confirmation, the confirmation of the cyclic transmission will be assigned to the N-Times transmission. In this case, only n-1 transmissions of the new value of the N-Times request are observed. The transmission deadline monitoring timer will then be reset earliest after the N-Times request is completed. This must be respected when configuring the transmission deadline monitoring timer in conjunction with the *MIXED* transmission

tion at the latest, see Appendix A use-case 4.⌋ (SRS\_Com\_02080)

confirmations for this send-request are received.⌋ (SRS\_Com\_02083)

44 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

mission shall be counted as the corresponding transmission of the N-Times trans-

**[SWS\_Com\_00392]** ⌈If a transmission deadline monitoring timeout occurs before the N-Times transmission is complete, then the AUTOSAR COM module shall not initiate

The minimum delay time will always be taken into account as defined in [\[17\]](#page-13-2) Chapter

To avoid bursts in start-up a time offset can be configured per I-PDU.

The time between two repetitions is configured by configuration parameter ComTx-

If the transmission mode change leads to the start of the *MIXED* transmission mode by sending a triggered signal and ComTxModeNumberOfRepetitions is configured greater than or equal to 1, then there will be at least ComTxModeNumberOf-Repetitions plus one transmission requests to the PDU Router at the beginning of the

<span id="page-43-0"></span>**[SWS\_Com\_00773]** ⌈If ComRetryFailedTransmitRequests is set to TRUE, the return value of PduR\_ComTransmit shall be evaluated. If the return value of PduR\_ComTransmit is not equal to E\_OK, the AUTOSAR COM Module shall invoke PduR\_ComTransmit for the not sent I-PDU again within the next

SWS\_Com\_00773 may lead to multiple retries for the same failed transmission re-

SWS\_Com\_00773 has no influence on a potential repetition period. Any repetitions

**[SWS\_Com\_00774]** ⌈The AUTOSAR COM module shall start the transmission deadline monitoring independently of possible retries. Subsequent retries shall not affect

**[SWS\_Com\_00775]** ⌈If ComRetryFailedTransmitRequests is set to True and a transmission deadline monitoring timeout occurs for an I-PDU, the AUTOSAR COM module shall expire any pending transmission request for this I-PDU.⌋

further transmissions for this N-Times transmission.⌋ (SRS\_Com\_02083)

mission request.⌋ (SRS\_Com\_02083)

See [ECUC\\_Com\\_00180](#page-190-0) for details.

ModeRepetitionPeriod [\(ECUC\\_Com\\_00282\)](#page-189-2).

**7.3.3.5 Retry Failed Transmission Requests**

Com\_MainFunctionTx.⌋ (SRS\_Com\_02037)

will occur as if no retry had taken place.

*MIXED* transmission mode. See also [SWS\\_Com\\_00305.](#page-42-1)

If the I-PDU is updated in between, the new data will be sent.

SWS\_Com\_00773 is not affected by transmission mode changes.

transmission deadline monitoring.⌋ (SRS\_Com\_02037)

2.3.4.

quest.

(SRS\_Com\_02037)

45 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

**[SWS\_Com\_00776]** ⌈The cycle timer for a cyclic transmission shall always start with

The AUTOSAR COM module provides the possibility for the sender to indicate that it is not able to provide a valid value for a corresponding signal, for example in case a sensor is faulty. The AUTOSAR COM module allows defining a ComSignalDataIn-

<span id="page-44-1"></span>**[SWS\_Com\_00099]** ⌈By a call to Com\_InvalidateSignal, the AUTOSAR COM module shall perform internally a Com\_SendSignal with the configured ComSignalData-

The ComTransferProperty and the transmission mode determine the transmission of the ComSignalDataInvalidValue on the bus. The internally performed Com\_Send-Signal with the data invalid value leads to data invalid value to be used as current

The VFB defines only one attribute for a complex data type. Therefore, the best mapping of an invalidated complex data type to an invalidated signal group is to invalidate all group signals of a signal group. Therefore, the RTE can also request to invalidate the complete signal group by a call to Com\_InvalidateSignalGroup

**[SWS\_Com\_00680]** ⌈If the configured ComSignalDataInvalidValue [\(ECUC\\_Com\\_00391\)](#page-168-0) is received for a signal and the ComDataInvalidAction [\(ECUC\\_Com\\_00314\)](#page-164-0) is configured to *NOTIFY* for this signal, the AUTOSAR COM module shall notify the RTE via the configured ComInvalidNotification function [\(ECUC\\_Com\\_00315\)](#page-166-0). In this case, no other signal processing like filtering or the

The reception deadline monitoring timer is also restarted in case of receiving an inva-

**[SWS\_Com\_00681]** ⌈If the configured ComSignalDataInvalidValue [\(ECUC\\_Com\\_00391\)](#page-168-0) is received for a signal and the ComDataInvalidAction [\(ECUC\\_Com\\_00314\)](#page-164-0) is configured to *REPLACE* for this signal, the AUTOSAR COM module shall replace the signal's value by its configured ComSignalInitValue [\(ECUC\\_Com\\_00170\)](#page-169-1). After the replacement, the normal signal processing like filtering and notification shall take place as if the ComSignalInitValue would have been

The data invalid values are configured per group signal see [ECUC\\_Com\\_00520.](#page-182-1)

<span id="page-44-0"></span>the first transmit attempt.⌋ (SRS\_Com\_02037)

validValue [\(ECUC\\_Com\\_00391\)](#page-168-0) during configuration.

InvalidValue [\(ECUC\\_Com\\_00391\)](#page-168-0).⌋ (SRS\_Com\_02077)

**7.3.4.1 Transmission of an Invalidated Signal**

**7.3.4.2 Reception of an Invalidated Signal**

lid signal or signal group, see [SWS\\_Com\\_00738.](#page-54-0)

normal signal indication shall take place.⌋ (SRS\_Com\_02079)

**7.3.4 Signal Invalidation**

value for filters and TMS.

(SWS\_Com\_00557).

46 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

received instead of the ComSignalDataInvalidValue.⌋ (SRS\_Com\_02079,

**[SWS\_Com\_00682]** ⌈If the configured ComSignalDataInvalidValue [\(ECUC\\_Com\\_00391\)](#page-168-0) is received for at least one group signal of a signal group and the ComDataInvalidAction [\(ECUC\\_Com\\_00314\)](#page-164-0) is configured to *NOTIFY* for this signal group, the AUTOSAR COM module shall notify the RTE via the configured ComInvalidNotification function [\(ECUC\\_Com\\_00315\)](#page-166-0). In this case, no other signal group/ group signal processing like the normal indication shall take place.⌋

**[SWS\_Com\_00683]** ⌈If the configured ComSignalDataInvalidValue [\(ECUC\\_Com\\_00391\)](#page-168-0) is received for at least one group signal of a signal group and the ComDataInvalidAction [\(ECUC\\_Com\\_00314\)](#page-164-0), is configured to *REPLACE* for this signal group, the AUTOSAR COM module shall replace all group signals of this signal group by their configured ComSignalInitValue values. After the replacement, the normal signal group/ group signal processing like reception notification shall take place as if the ComSignalInitValue would have been received for all group signals.⌋

**[SWS\_Com\_00717]** ⌈If the configured ComSignalDataInvalidValue is received for a signal and its ComDataInvalidAction is configured to *NOTIFY*, the AUTOSAR COM module shall not store the received ComSignalDataInvalidValue into the signal ob-

The next call to Com\_ReceiveSignal will return the last valid received signal or the

**[SWS\_Com\_00718]** ⌈If the configured ComSignalDataInvalidValue is received for at least one group signal of a signal group and its ComDataInvalidAction is configured to *NOTIFY*, the AUTOSAR COM module shall not store any of the received group

The next call to Com\_ReceiveSignalGroup will copy the last valid received group signals or the ComSignalInitValues in case the signal group was not received yet

ComSignalInitValue in case no signal was received yet respectively.

signals into the signal objects.⌋ (SRS\_Com\_02079)

respectively into the shadow buffer.

SRS\_Com\_02087)

(SRS\_Com\_02079)

(SRS\_Com\_02087)

ject.⌋ (SRS\_Com\_02079)

47 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

Since the AUTOSAR COM never stops such an I-PDU implicitely and it is not

assigned to any I-PDU group, such an I-PDU can never be stopped.

<span id="page-46-0"></span>**7.3.5 Handling of I-PDUs**

[\(ECUC\\_Com\\_00710\)](#page-139-0).

TOSAR COM module.

<span id="page-46-3"></span>**7.3.5.1 I-PDU Group Definitions**

For an I-PDU group the following rules apply:

ceive), see [SWS\\_Com\\_00871.](#page-204-3)

(started) it belongs to.⌋ (SRS\_Com\_00218)

need to be resolved at configuration time.

therefore they are started implicitly:

(SRS\_Com\_00218)

1. An I-PDU can belong to any I-PDU group.

ed implicitly (see [SWS\\_Com\\_00840\)](#page-46-2).

2. An I-PDU is active (started) if it belong to a started I-PDU group (see

3. The maximum number of I-PDU groups is pre-compile configurable.

[SWS\\_Com\\_00771\)](#page-46-1) or it does not belong to any I-PDU group and it was start-

4. I-PDU groups may contain only I-PDUs of the same direction (i.e. send or re-

Rules 1 and 3 are supported by the COM configuration. The maximum number of supported I-PDU groups can be configured via ComSupportedIpduGroups

<span id="page-46-1"></span>**[SWS\_Com\_00771]** ⌈An I-PDU is active (started) if at least one I-PDU group is active

For the AUTOSAR COM module, the nesting of I-PDU groups is purely conceptual and must be resolved by an appropriate configuration and/ or usage of the AU-

For example, if an I-PDU "BUS1 RX Function1" belongs to I-PDU group "BUS1 RX" and I-PDU group "BUS1 RX" is included in I-PDU group "BUS1" then I-PDU "BUS1 RX Function1" must also be included in I-PDU group "BUS1". Such dependencies

Once again, the COM module does not know or handle any grouping of I-PDUs. Any I-PDU grouping must be handeld either via configuration or by the calling module.

Further, it is expected that the complete state handling of I-PDU groups is done outside of the AUTOSAR COM module, e.g. within the Basic Software Mode Manager. In case of a state change, the module managing the I-PDU group states consistently starts or stops the I-PDU groups via Com\_IpduGroupStart and Com\_IpduGroupStop.

The state of I-PDUs that are not assigned to any I-PDU group cannot be changed,

<span id="page-46-2"></span>**[SWS\_Com\_00840]** ⌈If an I-PDU is not assigned to any I-PDU group, the AUTOSAR COM shall start this I-PDU within Com\_Init as if it would be started by Com\_IpduGroupStart with parameter Initialize set to true (see Chapter 7.3.5.2).⌋

48 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

**[SWS\_Com\_00733]** ⌈If an I-PDU is started by Com\_IpduGroupStart and the I-PDU contains signals that have deadline monitoring configured [\(ECUC\\_Com\\_00183,](#page-165-0)

By default all I-PDU groups are stopped, see [SWS\\_Com\\_00444.](#page-35-4) A call to Com\_Ipdu-

**[SWS\_Com\_00114]** ⌈If an I-PDU is started by Com\_IpduGroupStart, the AUTOSAR COM module shall permit to transmit/ receive its signals and signal groups, see also

<span id="page-47-0"></span>**[SWS\_Com\_00787]** ⌈If an I-PDU is started by Com\_IpduGroupStart, the AUTOSAR

1) ComMinimumDelayTime of I-PDUs in transmission mode *DIRECT* or *MIXED* 2) restart all reception deadline monitoring timers for all signals with a non-zero

5) reset *OCCURRENCE* of filters with ComFilterAlgorithm *ONE\_EVERY\_N*

3) cancel all transmission deadline monitoring timers and use ComFirstTimeout (if configured) as value when a transmission timer is started the first time after the

6) set the I-PDU counter to 0 for I-PDUs with ComIPduDirection configured to

7) accept for I-PDUs with ComIPduDirection configured to *RECEIVED* any next

**[SWS\_Com\_00222]** ⌈If an I-PDU is started by Com\_IpduGroupStart with parameter Initialize set to true, the AUTOSAR COM module shall additionally to

3) old\_value of the filtering mechanisms for each signal to the ComSignalInit-

4) ComTxModeTimePeriod and ComTxModeTimeOffset of I-PDUs in Periodic or

**[SWS\_Com\_00223]** ⌈If an I-PDU is started by Com\_IpduGroupStart, the AUTOSAR COM module shall determine its transmission mode according to its current data

**[SWS\_Com\_00228]** ⌈In some cases, an I-PDU is started by Com\_ IpduGroupStart before all its contained signals have been written. In this case, the AUTOSAR COM module shall use the ComSignalInitValue for the missing signal data.⌋

**[SWS\_Com\_00229]** ⌈When an I-PDU is started and one or more signals in that I-PDU have already been written via one of the send APIs by the upper layer, the AUTOSAR COM module shall use the most recently obtained values to determine

COM module shall always initialize the following attributes of this I-PDU:

GroupStart starts an I-PDU group if it was previously stopped.

**7.3.5.2 Starting of I-PDU Groups**

[Table 4.](#page-50-0)⌋ (SRS\_Com\_00218)

I-PDU activation

SEND

Value

(SRS\_Com\_00218)

content.⌋ (SRS\_Com\_00218)

the TMS of the I-PDU.⌋ (SRS\_Com\_00218)

configured ComFirstTimeout

4) all included update-bits shall be cleared

incoming I-PDU counter⌋ (SRS\_Com\_00218)

2) the shadow buffers of included signal groups

[SWS\\_Com\\_00787](#page-47-0) initialize the following attributes of this I-PDU: 1) the data of the I-PDU as defined in [SWS\\_Com\\_00217](#page-34-2)

MIXED transmission mode⌋ (SRS\_Com\_00218)

49 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

[ECUC\\_Com\\_00263\)](#page-171-0), the AUTOSAR COM module shall start the deadline monitoring for these signals independently of the value of the initialize parameter.⌋

Note, in case an I-PDU is started by Com\_IpduGroupStart and the parameter initialize is set to false, the internal buffers are not changed and the I-PDU contains the last the last set or init values. Particulary, if the I-PDU is started for the first time and initilaize is set to false, the COM operates on the init-values set by Com\_Init.

**[SWS\_Com\_00877]** ⌈If an I-PDU is not part of any I-PDU Group, it is started during the initialization of COM. Its starting transmission mode shall be evaluated according to the ComSignalInitValue of the signals contributing to its TMS.⌋ (SRS\_Com\_00218)

For this case, the evaluation can already be done at configuration time, since the

A call to Com\_IpduGroupStop stops an I-PDU group, if it was previously started.

In order to disable the transmission of an I-PDU, all I-PDU groups containing this I-PDU needs to be stopped. Hence, to implement *listen-only-mode*, all I-PDU groups containing transmission I-PDUs needs to be stopped. Receiving of I-PDUs

**[SWS\_Com\_00334]** ⌈By a call to the functions: Com\_SendSignal, Com\_Send-SignalGroup, or Com\_InvalidateSignal, the AUTOSAR COM module shall update the values of its internal buffers even for stopped I-PDUs. See also [Table 3.](#page-49-0)⌋

If a signal written to a stopped I-PDU would trigger the transmission of this I-PDU if it were not stopped, then this trigger is not stored. After re-starting the corresponding I-PDU group, such an old trigger does not lead to an immediate transmission of the

**[SWS\_Com\_00777]** ⌈If an I-PDU is stopped by Com\_IpduGroupStop, the AUTOSAR COM module shall cancel any outstanding transmission requests for this I-PDU. This includes cancelling any potential retries with respect to ComRetryFailedTransmitRe-

**[SWS\_Com\_00115]** ⌈If an I-PDU is stopped by Com\_IpduGroupStop, the AUTOSAR COM module shall cancel the deadline monitoring for all pending confirmations.⌋

**[SWS\_Com\_00800]** ⌈The AUTOSAR COM module shall ignore any transmit confir-

signals cannot be written before the initialization of COM.

**7.3.5.3 Stopping of I-PDU Groups**

may also be stopped.

(SRS\_Com\_00218)

quests.⌋ (SRS\_Com\_00218)

mations for a stopped I-PDU.⌋ (SRS\_Com\_00218)

(SRS\_Com\_00218)

I-PDU.

(SRS\_Com\_00218)

50 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

**Table 3: Behavior of stopped I-PDUs**

The AUTOSAR COM module cannot prohibit the invocation of the Com\_Trigger-Transmit function. However, in case of a stopped I-PDU, the function Com\_Trigger-

**[SWS\_Com\_00684]** ⌈If an I-PDU is stopped by Com\_IpduGroupStop, the AUTOSAR

**[SWS\_Com\_00713]** ⌈If a large I-PDU is stopped by Com\_IpduGroupStop, the AU-TOSAR COM module shall stop the reception process and ignore the partly received

**[SWS\_Com\_00685]** ⌈If an I-PDU is stopped by Com\_IpduGroupStop, the AUTOSAR

**[SWS\_Com\_00479]** ⌈If an I-PDU is stopped by Com\_IpduGroupStop, the AUTOSAR COM module shall immediately invoke the configured ComErrorNotification [\(ECUC\\_Com\\_00499\)](#page-165-1), for outstanding not confirmed transmitted signals/ signal

**[SWS\_Com\_00714]** ⌈If a large I-PDU is stopped while its transmission is already in progress, the AUTOSAR COM module shall stop the transmission process immedi-

Disable sending

turned

*For periodic (TX)* Do not send any more

 Disable TX deadline monitoring Ignore Com\_TxConfirmation: On a call of Com\_SendSignal,

Times) will be cancelled Return code E\_NOT\_OK on Com\_TriggerTransmit

Com\_SendSignalGroup, Com\_InvalidateSignal the values in the AUTOSAR COM module's internal buffers are still up-dated but the return code COM\_SERVICE\_NOT\_AVAILABLE is re-

Outstanding transmission request (e.g. N-

COM module shall disable its reception processing.⌋ (SRS\_Com\_00218)

COM module shall cancel its deadline monitoring.⌋ (SRS\_Com\_00218)

Transmit returns E\_NOT\_OK. See [SWS\\_Com\\_00884.](#page-111-0)

groups of the stopped I-PDU.⌋ (SRS\_Com\_00218)

[Table 3](#page-49-0) gives an overview of the behavior of stopped I-PDUs:

*Receiver side (RX) Transmitter side (TX)*

<span id="page-49-0"></span>[Table 4](#page-50-0) gives an overview of the behavior of started I-PDUs:

I-PDU. ⌋ (SRS\_Com\_00218)

ately.⌋ (SRS\_Com\_00218)

*Behavior of stopped I-PDUs*

no storing of the I-PDU

Com\_ReceiveSignal and

Return code

data

Disable RX deadline monitoring

No action on a Com\_RxIndication to RTE,

COM\_SERVICE\_NOT\_AVAILABLE on

Com\_ReceiveSignalGroup and the last known value (or init value) is given back as

Normal reaction on

send

Start at 0

**Table 4 Behavior of started I-PDUs**

In order to support both interrupt-driven and polled systems, it can be configured when the signal indication takes place. There are two configurable signal indication modes *IMMEDIATE* and *DEFERRED* configurable via ComIPduSignalProcessing.

**[SWS\_Com\_00300]** ⌈If ComIPduSignalProcessing for an I-PDU is configured to *IM-MEDIATE*, the AUTOSAR COM module shall invoke the configured ComNotifications for the included signals and signal groups within the Com\_RxIndication, or

**[SWS\_Com\_00301]** ⌈If ComIPduSignalProcessing for an I-PDU is configured to *DE-FERRED*, the AUTOSAR COM module shall first copy the I-PDU's data within the Com\_RxIndication function or the related TP reception functions respectively from the PduR into COM. Then the AUTOSAR COM module shall invoke the configured ComNotifications for the included signals and signal groups asynchronously during

If in *DEFERRED* mode a call to Com\_ReceiveSignal is made before the deferred

A sequence chart with both indication options can be found in Chapter [9.3.](#page-133-0) The con-

**[SWS\_Com\_00574]** ⌈When unpacking an I-PDU, the AUTOSAR COM module shall check the received data length (PduInfoPtr->SduLength) and unpack and notify only

**[SWS\_Com\_00870]** ⌈In case of receiving a smaller I-PDU than the length derived via the parameter ComPduIdRef, signals with size 0 shall be received if and only if their configured position is less or equal to the received size of the partially received

*For periodic (TX)*

Com\_InvalidateSignal, Com\_SendSignal,

Com\_TpTxConfirmation

and Com\_SendSignalGroup

No transmission timeout notification until next

Normal reaction on Com\_TxConfirmation/

Normal reaction on Com\_TriggerTransmit

51 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

*Behavior of started I-PDUs*

Com\_TpRxIndication

See [ECUC\\_Com\\_00119.](#page-152-0)

I-PDU.⌋ (SRS\_Com\_02046)

Timeout)

 Reinitialize timeouts if Initialize==true (ComSignalFirstTimeout, ComSignal-

Normal reaction on Com\_RxIndication/

 Normal reaction on Com\_ReceiveSignal, and Com\_ReceiveSignalGroup

<span id="page-50-1"></span><span id="page-50-0"></span>**7.3.5.4 Signal Indication (Unpacking of I-PDUs)**

Com\_TpRxIndication function respectively.⌋ (SRS\_Com\_02046)

the next call to Com\_MainFunctionRx.⌋ (SRS\_Com\_02046)

figuration of these modes is defined in [ECUC\\_Com\\_00119.](#page-152-0)

unpacking takes place, the previous not updated values are returned.

completely received signals via ComNotification.⌋ (SRS\_Com\_02046)

*Receiver side (RX) Transmitter side (TX)*

52 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

In case the minimum delay timer is currently not started, there is no way for the minimum delay timer to expire. Thus, optimized implementations might for example omit monitoring the minimum delay time for periodic I-PDUs completely in case ComEnableMDTForCyclicTransmission is configured to false, since the minimum

**[SWS\_Com\_00794]** ⌈In case of receiving of a smaller I-PDU than expected results into receiving a signal without its configured update-bit, the AUTOSAR COM module shall treat this signal as if its update bit was set and interpret such a signal as updat-

If the received I-PDU length is smaller than the configured/ expected I-PDU length, it needs to be prevented that signals are updated partially. On the other hand all com-

**[SWS\_Com\_00575]** ⌈When unpacking an I-PDU, the AUTOSAR COM module shall check the received data length (PduInfoPtr->SduLength) and in case a signal group is received only partially, such a signal group and all included group signals shall not

The above requirement prevents inconsistently received signal groups and therefore

The AUTOSAR COM module does not copy or handle additional received data for

The AUTOSAR COM module inherits the minimum delay timer mechanism as de-

When an I-PDU is started, the MDT is re-initialized. Therefore, the MDT can be vio-

The behavior of the transmission deadline monitoring timer is not affected by any

**[SWS\_Com\_00471]** ⌈No minimum delay time monitoring shall take place, if ComMin-

**[SWS\_Com\_00789]** ⌈If ComEnableMDTForCyclicTransmission (ECUC\_Com\_- 00788) is configured to false, the minimum delay timer shall not be (re)started in the

repeated transmissions for I-PDUs in case ComTxModeNumberOfRepeti-

<span id="page-51-0"></span>not configured signals in case the received data length is greater than expected.

pletely received signals should be received and notified to the upper layer.

be unpacked or notified via ComNotification.⌋ (SRS\_Com\_02046)

fined [\[17\].](#page-13-2) This mechanism is clarified and detailed in this chapter.

transmission delay caused by the minimum delay time supervision.

imumDelayTime is omitted or configured to 0.⌋ (SRS\_Com\_02037)

the cyclic part of I-PDUs with ComTxModeMode MIXED

inconsistently received complex data types.

**7.3.5.5 Minimum Delay Timer (MDT)**

following cases:

tions > 0 ⌋ (SRS\_Com\_02037)

delay timer never gets started.

lated by stopping and starting I-PDUs rapidly.

I-PDUs with ComTxModeMode PERIODIC

ed.⌋ (SRS\_Com\_02046)

53 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

**[SWS\_Com\_00698]** ⌈If ComMinimumDelayTime of an I-PDU is configured greater than 0 and ComRetryFailedTransmitRequests is set to *FALSE*, the AUTOSAR COM module shall load and start the minimum delay time counter upon transmission of

**[SWS\_Com\_00828]** ⌈If ComMinimumDelayTime of an I-PDU is configured greater than 0 and ComRetryFailedTransmitRequests is set to *TRUE*, the AUTOSAR COM module shall load and start the minimum delay time counter upon transmission of that I-PDU to the PDU Router via PduR\_ComTransmit only in case

**[SWS\_Com\_00469]** ⌈If ComMinimumDelayTime of an I-PDU is configured greater than 0, the AUTOSAR COM module shall (re-)load an already running and not yet elapsed minimum delay time counter of that I-PDU with ComMinimumDelayTime on

The running minimum delay timer is reloaded upon the reception of a successful TXconfirmation of that I-PDU, unless the transmission was already delayed longer than ComMinimumDelayTime at the reception of the confirmation. In normal case, there will be no further transmission of that I-PDU by the AUTOSAR COM module unless the loaded and started minimum delay has expired. See also Figures 2-4, 2-5 and 2- 7 in [\[17\].](#page-13-2) However, some exception exists: According to [SWS\\_Com\\_00475](#page-111-1) Com\_- TriggerTransmit does not interfere with the minimum delay timer. Further, the minimum delay timer is reset if the transmission deadline monitoring timer expires; see Chapter 2.3.4 in [\[17\].](#page-13-2) In addition, starting an I-PDU group resets the minimum delay

**[SWS\_Com\_00812]** ⌈If the minimum delay timer of an I-PDU is reset because the transmission deadline monitoring timer expires and a postponed request for this I-PDU exists, the AUTOSAR COM module shall immediately transmit this I-PDU.⌋

In the context of deadline monitoring for a signal group, it is handled like a signal. The deadline monitoring parameters ComFirstTimeout and ComTimeout can be de-

The corresponding timeout notification callback functions can be defined in parameter ComTimeoutNotification in the configuration container ComSignal or ComSignal-

**[SWS\_Com\_00333]** ⌈If the configuration parameter ComTimeout for a signal or signal group is omitted or configured to 0, the AUTOSAR COM module shall not monitor this signal or signal group. It also shall ignore the ComFirstTimeout.⌋

fined in the configuration container ComSignal or ComSignalGroup.

that I-PDU to the PDU Router via PduR\_ComTransmit.⌋ (SRS\_Com\_02037)

PduR\_ComTransmit returns E\_OK.⌋ (SRS\_Com\_02037)

a successful transmit confirmation.⌋ (SRS\_Com\_02037)

time timer of the included I-PDUs.

<span id="page-52-0"></span>(SRS\_Com\_02037)

Group.

(SRS\_Com\_02089)

**7.3.6 Deadline Monitoring**

Deadline monitoring for signals is defined in [\[17\].](#page-13-2)

54 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

<span id="page-53-0"></span>**7.3.6.1 Reception Deadline Monitoring**

(SRS\_Com\_00192)

SRS\_Com\_02058)

SRS\_Com\_02058)

be performed.

ECUC\_Com\_00412.

I-PDU groups analogous to Chapter [7.3.5.1.](#page-46-3)

The reception deadline monitoring can be enabled and disabled by the control of

**[SWS\_Com\_00772]** ⌈The reception deadline monitoring of an I-PDU is enabled if and only if it is contained in an I-PDU group that has reception deadline monitoring enabled. Otherwise, the reception deadline monitoring of the I-PDU is *disabled*.⌋

**[SWS\_Com\_00292]** ⌈In the case where reception deadline monitoring is configured for signals with update-bits, the AUTOSAR COM module shall perform a separate reception deadline monitoring for each signal/ signal group with an update-bit. For configuration of ComTimeout, see [ECUC\\_Com\\_00263.](#page-171-0)⌋ (SRS\_Com\_02089,

**[SWS\_Com\_00290]** ⌈The AUTOSAR COM module shall perform an I-PDU based reception deadline monitoring for signals without an update-bit.⌋ (SRS\_Com\_02089,

**[SWS\_Com\_00291]** ⌈For all signals and signal groups without update-bits within the same I-PDU, the AUTOSAR COM module shall perform the reception deadline monitoring of the I-PDU using the smallest configured non-zero timeout parameter (Com-FirstTimeout, ComTimeout) of all these signals and signal groups which do not have

If all signals within an I-PDU with configured reception deadline monitoring have also an update-bit configured, no reception deadline monitoring on I-PDU base needs to

In case of an Rx-timeout, the ComRxDataTimeoutAction parameter determines whether the AUTOSAR COM module replaces the signal/ signal group value with the initial value or substitute value or maintains the last received value. See

**[SWS\_Com\_00470]** ⌈If ComRxDataTimeoutAction is set to *REPLACE* (see [ECUC\\_Com\\_00412\)](#page-167-0), the AUTOSAR COM module shall replace the signal's value by its ComSignalInitValue (see [ECUC\\_Com\\_00170\)](#page-169-1) when the reception deadline moni-

In case the ComSignalInitValue replaces the last received value, the last received value is overwritten and gets lost. Therefore, the AUTOSAR COM module returns the

**[SWS\_Com\_00875]** ⌈If ComRxDataTimeoutAction is set to SUBSTITUTE (see ECUC\_Com\_00412), the AUTOSAR COM module shall replace the signal's value by its ComTimeoutSubstitutionValue (see ECUC\_Com\_10006) when the reception

toring timer of a signal expires.⌋ (SRS\_Com\_02087, SRS\_Com\_02088)

ComSignalInitValue for this signal until a new value is received.

deadline monitoring timer of a signal expires.⌋ (SRS\_Com\_02088)

an update-bit configured.⌋ (SRS\_Com\_02089, SRS\_Com\_02058)

55 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

**[SWS\_Com\_00486]** ⌈The AUTOSAR COM module shall silently ignore setting the reception deadline monitoring of an I-PDU to enabled by Com\_EnableReceptionDM,

**[SWS\_Com\_00500]** ⌈If the reception deadline monitoring timer of a signal or signal group expires and the configuration parameter ComRxDataTimeoutAction for this signal or signal group is either omitted or configured to *NONE*, the AUTOSAR COM module shall not replace the signal or the signals of the signal groups respectively.⌋

**[SWS\_Com\_00513]** ⌈If ComRxDataTimeoutAction is set to *REPLACE* (see [ECUC\\_Com\\_00412\)](#page-167-0), the AUTOSAR COM module shall replace the values of all included group signals by their ComSignalInitValues (see [ECUC\\_Com\\_00170\)](#page-169-1), when the reception deadline monitoring timer of a signal group expires.⌋

The Rx-timeout-indication can be combined and configured separately from

**[SWS\_Com\_00876]** ⌈If ComRxDataTimeoutAction is set to SUBSTITUTE (see ECUC\_Com\_00412), the AUTOSAR COM module shall replace the values of all included group signals by their ComTimeoutSubstitutionValue (see ECUC\_Com\_10006), when the reception deadline monitoring timer of a signal group

**[SWS\_Com\_00715]** ⌈When a (large) I-PDU with a configured reception deadline monitoring is received successfully, the AUTOSAR COM module shall reset the reception deadline monitoring timer for this (large) I-PDU at invocation of the function

**[SWS\_Com\_00716]** ⌈If the configuration parameter ComFirstTimeout for a signal or signal group is omitted or configured to 0, the AUTOSAR COM module shall not monitor the reception of this signal or signal group respectively from the start of the

<span id="page-54-0"></span>**[SWS\_Com\_00738]** ⌈The I-PDU based reception deadline monitoring mechanism

When reception deadline monitoring of an I-PDU is disabled and the timer expires,

**[SWS\_Com\_00224]** ⌈If the reception deadline monitoring of an I-PDU is enabled by Com\_EnableReceptionDM, the AUTOSAR COM module shall set the reception deadline monitoring timer for the included signals and signal groups to the configured

Disabling reception deadline monitoring does not stop the reception of an I-PDU.

Com\_RxIndication or Com\_TpRxIndication respectively.⌋ (SRS\_Com\_02058)

corresponding I-PDU until the first reception.⌋ (SRS\_Com\_02058)

7.3.6.1.1 **En-/Disable Reception Deadline Monitoring**

no error indication will be given to the RTE.

ComFirstTimeout value.⌋ (SRS\_Com\_00192)

shall not take the values of the signals into account.⌋ (SRS\_Com\_02089)

(SRS\_Com\_02087)

(SRS\_Com\_02041)

[ECUC\\_Com\\_00412.](#page-167-0)

expires.⌋ (SRS\_Com\_02088)

56 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

SWS\_Com\_00878 does not consider a potential return code, thus the timer is started

in case the reception deadline monitoring is already enabled for this I-PDU.⌋

Enabling reception deadline monitoring implies that timeout notifications of deadline monitoring expiry are notified to the RTE for signals or signal groups with a config-

**[SWS\_Com\_00534]** ⌈If Com\_EnableReceptionDM or Com\_DisableReceptionDM is invoked on an I-PDU group containing Tx-I-PDUs, then the AUTOSAR COM module

**[SWS\_Com\_00225]** ⌈The AUTOSAR COM module shall silently ignore setting the reception deadline monitoring of an I-PDU to disabled by Com\_DisableReceptionDM, in case the reception deadline monitoring is already disabled for this I-PDU.⌋

The general idea of the AUTOSAR COM transmission deadline monitoring is to supervise the lower layers and the bus but not the COM module itself. Hence, the transmission monitoring timer is generally started, when the COM module sends an I-PDU to the lower layer. This is independent of a transmission mode, a transfer property or update-bits. In generally the transmission monitoring timer is not re-

**[SWS\_Com\_00481]** ⌈The AUTOSAR COM module shall perform the transmission deadline monitoring (if configured) for all signals and signal groups independently from the transfer property and independently from the transmission modes of the

The AUTOSAR COM module makes no distinction between signals with ComTransferProperty *PENDING* or *TRIGGERED* with respect to transmission deadline monitor-

**[SWS\_Com\_00445]** ⌈If different ComTimeout parameters of the associated signals/ signal groups of an I-PDU are configured, the AUTOSAR COM module shall use the smallest value as timeout parameter for the transmission deadline monitoring of the

Transmission deadline monitoring should only be configured in the AUTOSAR COM module for busses that support the generation of transmit confirmations. Otherwise,

**[SWS\_Com\_00878]** ⌈The AUTOSAR COM shall start a configured transmission deadline monitoring timer of a signal (group) if it is sent (within an I-PDU) to the lower

the transmission deadline monitoring would always notify a transmission error.

I-PDU the signal / signal group belongs to.⌋ (SRS\_Com\_02037)

layer, unless the timer is already running.⌋ (SRS\_Com\_02037)

even if the sent request fails immediately.

ured ComTimeoutNotification [\(ECUC\\_Com\\_00552\)](#page-171-1).

shall silently ignore this request.⌋ (SRS\_Com\_00192)

**7.3.6.2 Transmission Deadline Monitoring**

started or reset if it is currently running.

I-PDU.⌋ (SRS\_Com\_02037)

(SRS\_Com\_00192)

(SRS\_Com\_00192)

ing.

57 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

If the timer is already running a new send request does not reset or restart a running timer, but the currently outstanding send request is monitored further on. Unless otherwise specified, the timer is started regardless of the trigger that lead to a potential I-PDU send request. Such triggers are for example a cyclic send request of a signal, a Transmission Mode Switch, or an explicit I-PDU sent request via

**[SWS\_Com\_00879]** ⌈The transmission deadline monitoring timer shall be started with the configured ComFirstTimeout value if the timer is started for the first time after a (re-)start of the transmission deadline monitoring service for this I-PDU, otherwise

**[SWS\_Com\_00880]** ⌈When the AUTOSAR COM receives a transmit confirmation for an I-PDU, it shall cancel all running transmission deadline monitoring timers for all

**[SWS\_Com\_00696]** ⌈In case transmission deadline monitoring is configured for an I-PDU with transmission mode *NONE* only, the AUTOSAR COM module shall start the transmission deadline monitoring timer for this I-PDU upon the start of the I-PDU

**[SWS\_Com\_00835]** ⌈In case transmission deadline monitoring is configured for an I-PDU with transmission mode *NONE* and another transmission mode, the transmission deadline monitoring shall be disabled whenever the transmission mode *NONE* is

**[SWS\_Com\_00697]** ⌈In case transmission deadline monitoring is configured for an I-PDU with transmission mode *NONE* only, the AUTOSAR COM module shall reset the transmission deadline monitoring timer for this I-PDU when a successful transmit

In case of a signal group, it is only possible to configure transmission deadline monitoring for the whole signal group and not for group signals, see [ECUC\\_Com\\_00345](#page-174-1)

**[SWS\_Com\_00708]** ⌈In case the transmission deadline monitoring timer expires for an I-PDU with ComIPduCancellationSupport configured to *TRUE*, the AUTOSAR COM module shall invoke PduR\_ComCancelTransmit for that I-PDU.⌋

The invocation of PduR\_ComCancelTransmit is done in addition to the normal

**[SWS\_Com\_00304]** ⌈When a transmission deadline monitoring timer elapses, that is there was no successful transmit confirmation for an I-PDU in time, the AUTOSAR COM module shall notify the RTE by invoking all configured ComTimeoutNotifications for contained signals or signal groups, see ECUC\_Com\_00552.⌋

The AUTOSAR COM ignores the return code of PduR\_ComCancelTransmit.

timeout handling of Com, which notifies the SW-C, if configured.

the timer shall be started with ComTimeout value.⌋ (SRS\_Com\_02037)

contained signals and signal groups.⌋ (SRS\_Com\_02037)

group to which the I-PDU belongs to.⌋ (SRS\_Com\_02037)

confirmation is received.⌋ (SRS\_Com\_02037)

Com\_TriggerIPduSend.

active.⌋ (SRS\_Com\_02037)

and [ECUC\\_Com\\_00520.](#page-182-1)

(SRS\_Com\_02107)

(SRS\_Com\_02037)

58 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

If the transmission deadline monitoring timer runs out, there will be a timeout notification regardless of the reason. For example, the notification will even take place, if the

7.3.6.2.1 **Transmission Deadline Monitoring with N-Times Transmission Mode**

As defined in [\[17\]](#page-13-2) the monitoring timer has to be started upon completion of a call to Com\_SendSignal or Com\_SendSignalGroup respectively if transmission deadline monitoring is configured for the corresponding signal or signal group respectively.

For the transmission mode *DIRECT* and *MIXED,* it should be ensured that all ComTxModeNumberOfRepetitions requests could be made within the configured

As defined in [\[17\],](#page-13-2) if the monitoring timer expires the RTE is notified with the config-

**[SWS\_Com\_00308]** ⌈For an I-PDU with ComTxModeMode *DIRECT* and ComTx-ModeNumberOfRepetitions > 0, the AUTOSAR COM module shall cancel the transmission deadline monitoring timer after *ComTxModeNumberOfRepetitions plus one*

If the timer is cancelled after *ComTxModeNumberOfRepetitions plus one* confirmations, the transmission was successful and then the transmission confirmation is sent

**[SWS\_Com\_00739]** ⌈For an I-PDU with ComTxModeMode DIRECT and ComTx-ModeNumberOfRepetitions > 0, the AUTOSAR COM module shall reset an already running transmission deadline monitoring timer in case another send request for this

The AUTOSAR COM inherits the notification classes 1,2,3 and 4 of [\[17\].](#page-13-2) The notifications are configurable via ComNotification and the definitions of the callbacks are

**[SWS\_Com\_00883]** ⌈ If a ComNotification is configured for a signal or signal group, the AUTOSAR COM shall indicate each successful transmission via the configured

For example, for periodic transmissions each successful periodic transmission is notified. Note that for n-times transmission multiple transmissions on the bus are

necessary before it is considered as successful, see also SWS\_Com\_00305.

successfully received transmit confirmations.⌋ (SRS\_Com\_02083)

transmission was filtered out by an I-PDU callout.

ured notification mechanism about that failure.

to the RTE. See also [SWS\\_Com\\_00305.](#page-42-1)

<span id="page-57-0"></span>I-PDU is initiated.⌋ (SRS\_Com\_02083)

**7.3.7 Notification handling**

notification.⌋ (SRS\_Com\_02046)

given in Chapter [8.6.3.1.](#page-122-1)

period (see Chapter [7.3.3.4\)](#page-42-0).

59 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

<span id="page-58-0"></span>**7.4 Signal Groups - Complex Data Types**

The synchronization is performed atomically.

<span id="page-58-1"></span>proach are described in Chapter [7.4.6.](#page-60-1)

unless the I-PDU contents changed.

**7.4.1 Initialization**

**7.4.2 Transmission**

er.⌋ (SRS\_Com\_02041)

types.

To support the AUTOSAR concept of complex data types the AUTOSAR COM module provides signal groups. The AUTOSAR COM module transmits and receives signal groups consistently to provide the necessary consistency for complex data

Signal groups can be configured statically. For each signal group a symbolic name

The AUTOSAR COM module achieves the consistency of a signal group by means of a shadow buffer mechanism, i.e. the RTE accesses the group signals in the shadow buffer. If the shadow buffer needs to be synchronized with the I-PDU, the RTE can trigger this explicitly with Com\_SendSignalGroup or Com\_ReceiveSignalGroup.

An alternative approach to signal group consistency is to enable the signal group array APIs Com\_SendSignalGroupArray (SWS\_Com\_00851) and Com\_ReceiveSignalGroupArray (SWS\_Com\_00854). The deviations of this ap-

<span id="page-58-3"></span>**[SWS\_Com\_00484]** ⌈By a call to Com\_Init, the AUTOSAR COM module shall initial-

<span id="page-58-2"></span>Since it is not suspected that a well-formed SWC tries to read a group signal before a call to Com\_ReceiveSignalGroup, [SWS\\_Com\\_00484](#page-58-3) applies to the sender side only.

If Com\_SendSignal or Com\_InvalidateSignal is called for a signal that belongs to a signal group, then the AUTOSAR COM will only update the shadow buffer of this signal group. There is no need for any further I-PDU processing like TMS evaluation,

**[SWS\_Com\_00050]** ⌈If Com\_SendSignalGroup is called for the signal group, the AUTOSAR COM module shall copy the shadow buffer atomically to the I-PDU buff-

ize the shadow buffer of a signal group on sender-side.⌋ (SRS\_BSW\_00101)

can be configured. See [ECUC\\_Com\\_00345](#page-174-1) for the configuration details.

60 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

[Table 5](#page-60-2) shows that all notification functions are only configurable for signal groups but not for individual group signals. Chapter [7.3](#page-34-0) defines the functional logic of the notification methods for signals and signal groups. The prototypes for the configura-

Example with two group signals signal\_a and signal\_b, which belong to group\_x:

A group signal can be received from the shadow buffer by calling the function Com\_ReceiveSignal after the signal group data has been copied to the shadow buff-

**[SWS\_Com\_00051]** ⌈If Com\_ReceiveSignalGroup is called for a signal group, the AUTOSAR COM module shall copy the data atomically from the I-PDU buffer to the

Example with two group signals signal\_a and signal\_b, which belong to group\_x:

/\* copy a to shadow buffer \*/ Com\_SendSignal (signal\_a, &a);

/\* copy b to shadow buffer \*/ Com\_SendSignal (signal\_b, &b);

<span id="page-59-0"></span>**7.4.3 Reception**

<span id="page-59-1"></span>**7.4.4 Notifications**

er by Com\_ReceiveSignalGroup.

shadow buffer.⌋ (SRS\_Com\_02041)

/\* copy I-PDU to shadow buffer \*/ Com\_ReceiveSignalGroup (group\_x);

/\* copy a from shadow buffer \*/ Com\_ReceiveSignal (signal\_a, &a);

/\* copy b from shadow buffer \*/ Com\_ReceiveSignal (signal\_b, &b);

ble notification functions are defined in Chapter [8.6.3.1.](#page-122-1)

/\* copy shadow buffer to I-PDU \*/ Com\_SendSignalGroup (group\_x);

group (see Chapter [7.9\)](#page-67-0)

SWS\_Com\_00557

No

61 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

[**SWS\_Com\_00842**] ⌈In case a signal group has ComSignalGroupArrayAccess [\(ECUC\\_Com\\_10003\)](#page-178-0) defined, no shadow buffer shall be allocated for that signal

<span id="page-60-0"></span>**7.4.5 Attributes of a Signal Group**

Signal Notification (sender

Signal Notification (receiver

Timeout Notification (sender

Timeout Notification (receiver

Invalid Notification (receiver

Error Notification (sender

side)

side)

side)

side)

side)

side)

[Table 5](#page-60-2) gives an overview of the attributes of a signal group:

Data Filtering (receiver side) Yes, see Chapter [7.2.4](#page-31-0) No Data Filtering (sender side) No No

> selection definition. (see Chapter [7.3.3.2\)](#page-38-0)

layout as COM would use to place the group signals in the I-PDU.

uses only fix sized data types for the composite data

the COM module as a uint8-array representation of the signal group.

signal groups, which are mapped byte aligned to the I-PDU

<span id="page-60-2"></span>TMS on sender side Each signal, according to TMS

<span id="page-60-1"></span>**7.4.6 UINT8-array based access to signal groups**

used if the following preconditions apply:

nals, but may contain gaps.

⌋ (SRS\_Com\_02112)

group.⌋ (SRS\_Com\_02112)

*Attribute Per group signal Per signal group*

Update-bit No Yes, associated on the whole

No Yes

No Yes

No Yes

No Yes

No Yes

No Yes

**Table 5: Attributes of signal groups**

An alternative approach to signal group consistency is to enable the signal group array APIs Com\_SendSignalGroupArray (SWS\_Com\_00851) and Com\_ReceiveSignalGroupArray (SWS\_Com\_00854) via the COM configuration parameter ComSignalGroupArrayAccess [\(ECUC\\_Com\\_10003\)](#page-178-0). The serialization of the composite data is then done outside of the COM module but resulting in the same

In this approach, no shadow buffer is used. The serialized data is directly provided to

**[SWS\_Com\_00841]** ⌈The UINT8-array based access to signal groups shall only be

signal groups, where the underlying byte array does not contain any other sig-

Data access (receiver side) Yes Yes, see SWS\_Com\_00201 Data access (sender side) Yes Yes, see SWS\_Com\_00200,

62 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

In case the AUTOSAR Transformer approach is used the serialization and further data processing is already done in the transformer chain. Since the transformer chain already deals with a uint8-array representation of the communication data, the uint8 array based access to signal groups allows to use the already serialized data and to

The AUTOSAR System Template [\[12\]](#page-12-8) defines which signal group shall be handled in the uint8-array based approach. If the System Template enables the uint8-array based approach the Ecu configuration parameter ComSignalGroupArrayAccess

place it into the I-PDU without the need for COM to serialize the data again.

**[SWS\_Com\_00843]** ⌈In case a signal group has ComSignalGroupArrayAccess [\(ECUC\\_Com\\_10003\)](#page-178-0) defined, the call to the following APIs is not supported for that

• Com\_SendSignal and Com\_ReceiveSignal for any of the group signals of that

• Com\_SendSignalGroup and Com\_ReceiveSignalGroup for that signal group

The above requirement defines that certain APIs are not supported for signal groups with array access. That is, these APIs must not be called for signal groups with array

Since the signal group is provided in the uint8-array representation, reception filtering and transmission mode selection needs to cope with this data representation when

In order to ease the filter evaluation only a subset of the filters from

For signal group array access the following two filters are excluded from reception

**[SWS\_Com\_00848]** ⌈The signal group array processing functions Com\_SendSignal-GroupArray and Com\_ReceiveSignalGroupArray shall support the following filters for

access. If they are called illegally, the behavior is undefined.

signal group:

signal group

evaluating the group signals.

• *NEW\_IS\_WITHIN*  • *NEW\_IS\_OUTSIDE*

• *ALWAYS* • *NEVER*

• *ONE\_EVERY\_N*

**7.4.6.1 Basic functionality**

[\(ECUC\\_Com\\_10003\)](#page-178-0) is set to true.

⌋ (SRS\_Com\_02112)

SWS\_Com\_00602 is supported.

filtering and Transmission Mode Selection:

• *MASKED\_NEW\_EQUALS\_X* • *MASKED\_NEW\_DIFFERS\_X*

reception filtering and Transmission Mode Selection:

• *MASKED\_NEW\_DIFFERS\_MASKED\_OLD*

⌋ (SRS\_Com\_02112)

63 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

A *large signal* is a signal that is too large to fit into a single L-PDU of the underlying communication protocol. For example, a large signal on CAN would exceed 8 bytes or 64 bytes for CAN FD. For FlexRay the situation is more complex, since one frame can contain several I-PDUs. Hence, a signal may be a large signal for FlexRay even

<span id="page-62-1"></span>**[SWS\_Com\_00844]** ⌈The start position of the uint8-array representation of the communication data shall be the byte offset of the group signal in this signal group with

<span id="page-62-2"></span>**[SWS\_Com\_00845]** ⌈The end position of the uint8-array representation of the communication data shall be the byte offset of the last byte occupied by the group signal

**[SWS\_Com\_00850]** ⌈By a call to Com\_Init, the AUTOSAR COM module shall initialize the respective I-PDU buffer section of a signal group, that has ComSignalGroupArrayAccess [\(ECUC\\_Com\\_10003\)](#page-178-0) configured *true*, based on the ComSignalInitValue of all included ComGroupSignals.⌋ (SRS\_Com\_02112,

**[SWS\_Com\_00846]** ⌈When Com\_SendSignalGroupArray is called a data pointer to the uint8-array representation of the signal group is provided. The AUTOSAR COM module shall copy the data into the I-PDU based on the start position defined in [SWS\\_Com\\_00844](#page-62-1) and the size defined in [SWS\\_Com\\_00845.](#page-62-2)⌋ (SRS\_Com\_02112)

**[SWS\_Com\_00847]** ⌈The AUTOSAR COM module shall handle a call of

• Chapter [7.3.3.2](#page-38-0) [Selection of the Transmission Mode for one specific I-PDU](#page-38-0)

**[SWS\_Com\_00849]** ⌈When Com\_ReceiveSignalGroupArray is called a data pointer to the uint8-array representation of the signal group is provided. The AUTOSAR COM module shall copy the data to the data pointer position of the I-PDU based on the start position defined in [SWS\\_Com\\_00844](#page-62-1) and the size defined in

• Chapter [7.3.3.1.2](#page-37-0) [Signal Groups](#page-37-0) (Transfer Properties [and I-PDU Transmission](#page-36-0) 

Com\_SendSignalGroupArray equally to Com\_SendSignalGroup with respect to

• Chapter [7.3.3.3](#page-40-0) [Signal Flow and Transmission Mode Selection](#page-40-0)

in this signal group with the highest ComBitPosition.⌋ (SRS\_Com\_02112)

the smallest ComBitPosition.⌋ (SRS\_Com\_02112)

**7.4.6.2 Initialization**

SRS\_BSW\_00101)

**7.4.6.3 Transmission**

[Mode\)](#page-36-0)

⌋ (SRS\_Com\_02112)

**7.4.6.4 Reception**

<span id="page-62-0"></span>[SWS\\_Com\\_00845.](#page-62-2)⌋ (SRS\_Com\_02112)

if it does not exceed the size of a FlexRay frame.

**7.5 Large Data Types**

64 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

Large signals in AUTOSAR require configuring a *large I-PDU* that will be transmitted via the transport protocol of the underlying bus. It is not imperative that a large I-PDU

Using this concept the I-PDU length and hence the signal size will is limited accord-

UINT8\_N is the only signal type that supports signals of a static size larger than 8

Since the AUTOSAR COM module is not aware of the underlying bus properties, it has to be configured if an I-PDU can be transmitted within a single L-PDU, e.g. one

The AUTOSAR COM module is not able to prevent or to detect if too large I-PDUs are sent to a specific bus transport protocol, because the AUTOSAR COM module uses the bus-independent PDU Router interface. However, the AUTOSAR COM module allows that the maximum length of the N-SDU of the underlying TPs can be used and therefore the AUTOSAR COM module does not introduce any additional

The AUTOSAR COM module sends large I-PDUs via the generic PduR APIs for upper layer modules that use transport protocol. For details of the AUTOSAR COM module – PDU Router interface see Chapter [7.8.](#page-66-2) According to [\[10\]](#page-12-4) the call-sequence

**[SWS\_Com\_00662]** ⌈After successful initiation of a transmission of a large I-PDU via PduR\_ComTransmit, the AUTOSAR COM module shall not modify the data of its internal transmit buffer of this I-PDU unless the AUTOSAR COM module is notified about either the successful transmission or an error indicating that the transmission

The I-PDUs within the AUTOSAR COM module are statically configured. Therefore, the complete memory of the I-PDU, even for very large I-PDUs, will be allocated. This approach was taken in order to reduce the complexity of the large data type

If the utilized transportation protocol is also used for diagnosis, or other services, it must support multiple users. This is at least supported by CAN TP and FlexRay TP.

**[SWS\_Com\_00863]** ⌈In case a large I-PDU is currently transmitted and the same I-PDU is triggered for transmission again, the AUTOSAR COM shall skip the additionally send request and report the runtime error COM\_E\_SKIPPED\_-

CAN frame, or if it needs to be transmitted via TP, see also [ECUC\\_Com\\_00761.](#page-153-0)

ing to the bus-specific transport protocol, see [ECUC\\_Com\\_00437.](#page-170-1)

bytes. For dynamic length signals see Chapter [7.6.](#page-64-1)

**7.5.1 Transmission of Large Signals/ I-PDUs**

was aborted.⌋ (SRS\_Com\_02095)

TRANSMISSION.⌋ (SRS\_Com\_02095)

PduR\_ComTransmit: for initiating the send request

 one or more callbacks to Com\_CopyTxData: for copying the data callback to Com\_TpTxConfirmation: for confirming the transmission

contains one or more large signals.

<span id="page-63-0"></span>length restrictions.

is:

handling.

65 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

namic length signal has to be transmitted in a *dynamic length I-PDU*.

A *dynamic length signal* is a signal which length can vary at run-time. The maximal length of a dynamic length signal needs to be specified at configuration time. A dy-

This could for example happen in case a large I-PDU is sent out periodically and the

The AUTOSAR COM module receives large I-PDUs via the generic PDU Router's APIs for upper layer modules that use transport protocol. For details of the AUTOSAR COM module – PDU Router interface see Chapter 7.8. According to [\[10\]](#page-12-4)

one or more callbacks to Com\_CopyRxData: copying the receive data to the

call to Com\_TpRxIndication: indicating the correct, or incorrect, end of the re-

**[SWS\_Com\_00838]** ⌈In case Com\_TpRxIndication is called with value E\_NOT\_OK for the parameter result, the AUTOSAR COM module shall treat all signals of the received large I-PDU exactly like invalidated signals. That is, the AUTOSAR COM module shall execute all configured ComDataInvalidActions for all included signals

When receiving large I-PDUs the internal I-PDU buffer is overwritten gradually. Thus, unless the old signal is not stored somewhere else (for example in a shadow buffer of a signal group), the COM module runs the risk to lose signal data information that

providing the last value in case there is only an invalid notification (but no re-

**[SWS\_Com\_00882]**⌈ If the AUTOSAR COM module receives signals via large I-PDUs and these signals have features configured that need to keep the old value in certain cases, the AUTOSAR COM module shall correctly provide the old value for signals received via a large I-PDU in the same way as for signals received via normal

It is open to the implementation to find efficient means for providing the old values and to derive from the configuration, which signals or I-PDUs need an additional

call to Com\_StartOfReception: for initiating the RX request

providing the last value in case the RX-filter is not passed

placement) is defined and the invalid value is received

<span id="page-64-1"></span>This does not mean it is necessary to implement a queue.

AUTOSAR COM module's internal receive buffer

<span id="page-64-0"></span>transmission is delayed over the next cycle.

**7.5.2 Reception of Large Signals/ I-PDUs**

the call-sequence is:

ception process

I-PDUs.⌋ (SRS\_Com\_02041)

**7.6 Dynamic Length Signals**

handling (e.g. buffering).

and signal groups.⌋ (SRS\_Com\_02095)

might be needed in certain scenarios, for example: receiving a signal with an unset update-bit

66 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

**[SWS\_Com\_00753]** ⌈For dynamic length signals, the AUTOSAR COM module shall only support the ComSignalType *UINT8\_DYN*.⌋ (SRS\_Com\_02094,

Restricting the type to a UINT8-array type also restricts the placement of the dynamic

All other signals, potentially including large signals, must be packed in front of the dynamic length signal (see [SWS\\_Com\\_00754,](#page-202-1) [SWS\\_Com\\_00755](#page-202-2) and [SWS\\_Com\\_00756\)](#page-202-3). Therefore, it is not required to encode the length of the dynamic length signal within the I-PDU. On receiver side, the length of the dynamic length

It is allowed to configure an update-bit for a dynamic length signal. In this case, the update-bit must be located in front of the dynamic length signal, see also

There is no restriction in the AUTOSAR COM module preventing the usage of signal

Dynamic length signals are not restricted to be sent via transport protocol. However, the maximum length of the I-PDU containing the dynamic length signal must respect

In case of I-PDUs with dynamic length signals that shall be sent via CAN FD it is recommended to use the Multi PDU Mapping feature of the IpduM. This avoids misinterpretation of the received length due to the discrete data lengths of CAN FD

For sending a dynamic length signal, the RTE needs to specify the actual length at the send call. The corresponding API is Com\_SendDynSignal (SWS\_Com\_00627).

**[SWS\_Com\_00757]** ⌈At a call to Com\_SendDynSignal, the AUTOSAR COM module shall set the length of the corresponding dynamic length I-PDU to the smallest length that includes the dynamic length signal. The length of the dynamic signal shall be equal to the value of input parameter "Length" passed in the API

The AUTOSAR COM module is able to send dynamic length I-PDUs via normal or large I-PDUs. In any case, it needs to pass the length of the dynamic I-PDU to the

**[SWS\_Com\_00832]** ⌈When the AUTOSAR COM module invokes PduR\_ComTransmit for a dynamic length I-PDU, the SduLength of the PduInfoType shall be set according the last update (or init value if not yet sent) of the included

signal can be calculated from the length of the received I-PDU.

groups in combination with large or dynamic length signals.

**7.6.1 Transmission of Dynamic Length Signals/ I-PDUs**

Com\_SendDynSignal.⌋ (SRS\_Com\_02093)

dynamic length signal.⌋ (SRS\_Com\_02093)

SRS\_Com\_02098)

[SWS\\_Com\\_00755.](#page-202-2)

<span id="page-65-0"></span>frames.

lower layers.

the bus-specifc restrictions.

length signal to byte boundaries.

67 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

<span id="page-66-0"></span>**7.6.2 Reception of Dynamic Length Signals/ I-PDUs**

- <ComBitPosition of dynamic length signal> / 8

length I-PDUs and I-PDUs with metadata, see [SWS\\_Com\\_00817.](#page-204-4)

signal, calculated as defined by [SWS\\_Com\\_00758.](#page-66-3)

al size.

⌋ (SRS\_Com\_02093)

<span id="page-66-1"></span>**7.7 MetaData Handling**

Com\_SendSignalGroupWithMetaData(),

Com\_ReceiveSignalGroupWithMetaData(), Com\_ReceiveSignalGroupArrayWithMetaData().

transmission triggered by this call.⌋ ()

PDU Router.

<span id="page-66-2"></span>MetaData shall be stored for access by the RTE.⌋ ()

For receiving a dynamic length signal, the RTE needs to be informed about the actu-

<span id="page-66-3"></span>**[SWS\_Com\_00758]** ⌈At reception of a dynamic length I-PDU, the AUTOSAR COM

Com\_ReceiveDynSignal (SWS\_Com\_00690) returns the length of a dynamic length

Since, the length of a dynamic length signal is derived from the received length of the I-PDU, the AUTOSAR COM module does not support the combination of dynamic

COM supports MetaData in PDUs received from and transmitted to PduR, and in Signals exchanged with the RTE. One possibility to use MetaData during transmission is to use Com\_TriggerIPduSendWithMetaData() to trigger transmission of an I-PDU with a defined set of MetaData. The other is to use the APIs Com\_SendSignalWithMetaData(), Com\_SendDynSignalWithMetaData(),

Com\_SendSignalGroupArrayWithMetaData() to provide MetaData for the next transmission of the I-PDU containing the signal. Received MetaData will be stored alongside the I-PDU and can be accessed using Com\_ReceiveDynSignalWithMetaData(), Com\_ReceiveSignalWithMetaData(),

**[SWS\_Com\_00887]** ⌈If MetaData is configured for a transmitted I-PDU, the I-PDU shall be transmitted with the MetaData last provided by the RTE, or, if no MetaData has been provided by the RTE, with the configured ComMetaDataDefault. MetaData provided by Com\_TriggerIPduSendWithMetaData() shall just be used for the

**[SWS\_Com\_00888]** ⌈If MetaData is configured for a received I-PDU, received

**7.8 Interface between AUTOSAR COM Module and the PDU Router**

[\[17\]](#page-13-2) leaves the interface between COM and the lower layers undefined. In AU-TOSAR, the only lower layer that the AUTOSAR COM module interfaces to is the

<dynamic signal length in bytes> = <received I-PDU length in bytes>

module shall calculate the length of the contained dynamic length signal, by:

68 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

The AUTOSAR COM module uses the PDU Router in two different modes, depending on the type of the I-PDU it will be transported with the bus-specific transport protocol or without. If an I-PDU is supposed to be sent via TP, is configured per configu-

**[SWS\_Com\_00138]** ⌈The AUTOSAR COM module shall send out I-PDUs by a call-

**[SWS\_Com\_00759]** ⌈If the AUTOSAR COM module sends out an I-PDU with ComIPduType configured to *NORMAL*, the AUTOSAR COM module shall expect to be called by the PDU Router using Com's interfaces for modules that do not use TP.

**[SWS\_Com\_00760]** ⌈If the AUTOSAR COM module sends out an I-PDU with ComIPduType configured to *TP*, the AUTOSAR COM module shall expect to be called by the PDU Router using Com's interfaces for modules that use TP. See col-

The interaction diagram in Chapter [9.1](#page-130-1) shows the interaction between the PDU

**[Table 6](#page-67-1)** gives an overview, which API between the AUTOSAR COM module and the PDU Router is used for a concrete I-PDU with respect to the configured value of

> PduR\_ComTransmit **X X** Com\_TxConfirmation **X -** Com\_RxIndication **X -** Com\_TriggerTransmit **X -** Com\_TpTxConfirmation **- X** Com\_TpRxIndication **- X** Com\_StartOfReception **- X** Com\_CopyRxData **- X** Com\_CopyTxData **- X**

**Table 6: API to PDU Router with respect to ComIPduType**

To enable the receiver of a signal/ signal group to identify whether the sender has updated the data in this signal/ signal group before sending, the AUTOSAR COM

The update-bits indicate whether the RTE on sender-side has updated a signal value, before the I-PDU, containing that signal, was transmitted to the PDU Router.

Update-bits are not allowed if transmission mode *DIRECT* is used with ComTxMode-

NumberOfRepetitions greater or equal 1 (see [SWS\\_Com\\_00310\)](#page-202-4).

*API normal I-PDUs TP I-PDUs*

ration parameter ComIPduType.

<span id="page-67-1"></span><span id="page-67-0"></span>**7.9 Update-Bits**

module supports *update-bits*.

ing the PduR\_ComTransmit function.⌋ (SRS\_Com\_02037)

See column *normal I-PDUs* in **[Table 6](#page-67-1)**.⌋ (SRS\_Com\_02096)

Router module and the AUTOSAR COM module for normal I-PDUs.

ComIPduType. The API description itself is specified in Chapter [7.17.](#page-82-0)

umn *TP I-*PDUs in **[Table 6](#page-67-1)**.⌋ (SRS\_Com\_02096)

69 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

cessfully requested by Com\_TriggerTransmit.⌋ (SRS\_Com\_02030)

**[SWS\_Com\_00578]** ⌈If the parameter ComTxIPduClearUpdateBit of an I-PDU is configured to *TriggerTransmit*, the AUTOSAR COM module shall clear all update-bits of all contained signals and signal groups after the contents of this I-PDU was suc-

By configuration on sender- and on receiver-side, it is possible to add separately for

The position of the update-bit is configurable by configuration parameter ComUpdateBitPosition [\(ECUC\\_Com\\_00257\)](#page-173-0). ComUpdateBitPosition is included within the configuration container ComSignal. Hence, it is ensured that the signal/ signal

**[SWS\_Com\_00055]** ⌈The AUTOSAR COM module shall handle the update-bit only

The update-bits are not directly visible or accessible by AUTOSAR Software Compo-

<span id="page-68-1"></span>**[SWS\_Com\_00059]** ⌈The AUTOSAR COM module shall interpret the update-bit as

**Table 7 update-bit interpretation**

**[SWS\_Com\_00061]** ⌈If the RTE updates the value of a signal by calling Com\_SendSignal, the AUTOSAR COM module shall set the update-bit of this sig-

**[SWS\_Com\_00801]** ⌈If the RTE updates a signal group by calling Com\_Send-SignalGroup, the AUTOSAR COM module shall set the update-bit of this signal

**[SWS\_Com\_00062]** ⌈If the parameter ComTxIPduClearUpdateBit of an I-PDU is configured to *Transmit*, the AUTOSAR COM module shall clear all update-bits of all contained signals and signal groups after this I-PDU was sent out via PduR\_ComTransmit and PduR\_ComTransmit returned E\_OK.⌋ (SRS\_Com\_02030)

**[SWS\_Com\_00577]** ⌈If the parameter ComTxIPduClearUpdateBit of an I-PDU is configured to Confirmation, the AUTOSAR COM module shall clear all update-bits of all contained signals and signal groups after this I-PDU was sent out via PduR\_ComTransmit, PduR\_ComTransmit returned E\_OK and the I-PDU was suc-

each signal and/or separately for each signal group at most one update-bit.

group and the corresponding update-bit are always part of the same I-PDU.

internally and not as part of the signal or signal group.⌋ (SRS\_Com\_02030)

0 cleared/ data has not been updated

1 set/ data has been updated

The initialization of update-bits is defined by [SWS\\_Com\\_00117.](#page-35-3)

defined in [Table 7.](#page-68-2)⌋ (SRS\_BSW\_00101, SRS\_Com\_02030)

*Update-BIT*

nents.

<span id="page-68-2"></span><span id="page-68-0"></span>**7.9.1 Sender Side**

nal.⌋ (SRS\_Com\_02030)

group.⌋ (SRS\_Com\_02030)

cessfully confirmed.⌋ (SRS\_Com\_02030)

70 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

If Com\_TriggerTransmit fetches an I-PDU containing an I-PDU counter, no incrementation takes place. Hence, care must be taken if I-PDU counters are used on combination with Com\_TriggerTransmit. If Com\_TriggerTransmit is called multiple times

**[SWS\_Com\_00324]** ⌈If a signal or signal group with an attached update bit is received, the AUTOSAR COM module shall only process this signal, i.e. filter, notification, signal based gateway, byte swapping, if the signal's update bit is set.⌋

**[SWS\_Com\_00802]** ⌈If a signal or signal group with an attached update bit is received and the update-bit is not set, the AUTOSAR COM module shall discard this

If the signal has not been updated, the signal will not be routed via the signal gate-

If the RTE reads a signal with an associated cleared update-bit, the init value or the

**[SWS\_Com\_00067]** ⌈The AUTOSAR COM module shall interpret a signal/ signal group as *updated* if the signal has an update-bit attached, and the value of the up-

For the behavior of reception deadline monitoring on signals with update-bits, see

The AUTOSAR COM module provides mechanisms of data sequence control in the form of I-PDU Counters. *Out of sequence* I-PDUs, those are repeated I-PDUs or

I-PDU counters are optional and can be configured per I-PDU. For the corresponding

**[SWS\_Com\_00687]** ⌈For all I-PDUs with ComIPduDirection configured to *SEND* that have a configured ComIPduCounter, the AUTOSAR COM module shall set the I-PDU counter to 0, after the I-PDU was initialized by Com\_Init or reinitialized by

**[SWS\_Com\_00688]** ⌈The AUTOSAR COM module shall increase the I-PDU counter of an I-PDU by one, with respect to counter wrap around, directly before the I-PDU is sent out by PduR\_ComTransmit. In case the return value of PduR\_ComTransmit is not equal to E\_OK the update of the I-PDU counter shall be revoked (by decrement-

I-PDUs received after missing I-PDUs, will be detected and discarded.

<span id="page-69-0"></span>**7.9.2 Receiver Side** 

(SRS\_Com\_02030)

<span id="page-69-1"></span>Chapter [7.3.6.1.](#page-53-0)

**7.10.1 Sender Side**

signal.⌋ (SRS\_Com\_02030)

way. It will only be discarded.

last received value is returned.

date-bit is set.⌋ (SRS\_Com\_02030)

**7.10Data Sequence Control**

<span id="page-69-2"></span>configuration container see [ECUC\\_Com\\_00592.](#page-155-1)

Com\_IpduGroupStart.⌋ (SRS\_Com\_02101)

ing the I-PDU counter by one).⌋ (SRS\_Com\_02101)

71 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

after the corresponding PduR\_ComTransmit all I-PDUs will contain the same counter value. Thus, a deferred TriggerTransmit transmission can work, but a pure lower layer driven TriggerTransmit use-case would not work in combination with an I-PDU

**[SWS\_Com\_00587]** ⌈For all I-PDUs with ComIPduDirection configured to *RECEIVE* that have a configured ComIPduCounter, the AUTOSAR COM module shall accept any incoming I-PDU, regardless of the value of the I-PDU counter, after the I-PDU was initialized by Com\_Init or reinitialized by Com\_IpduGroupStart.⌋

<span id="page-70-1"></span>**[SWS\_Com\_00588]** ⌈At reception of an I-PDU containing an I-PDU counter, the AU-TOSAR COM module shall set the next expected value to the value following the

**Example:** If the I-PDU counter has 4 bits its possible values are 0 – 15. If an I-PDU with a 4-bit sized counter is received and the received counter value is 15 the next expected value is 0. The new expected value needs to be updated regardless if the

**[SWS\_Com\_00590]** ⌈At reception of an I-PDU containing an I-PDU counter, the AU-TOSAR COM module shall discard the I-PDU, after setting the next expected value as defined in [SWS\\_Com\\_00588,](#page-70-1) if no I-PDU replication for this I-PDU is configured

**[SWS\_Com\_00727]** ⌈In case a mismatch of the expected and the received I-PDU counter is detected, the AUTOSAR COM module shall notify this mismatch by the configured ComIPduCounterErrorNotification [\(ECUC\\_Com\\_00003\)](#page-155-2) notification func-

The counter error notification is triggered indepently of the configured ComIPduCoun-

The signature of this I-PDU counter error notification function is defined in

**Example:** In the example in [Table 8,](#page-71-3) the I-PDU counter is 4-bit wide (values 0-15)

received value with respect to counter wrap-around.⌋ (SRS\_Com\_02101)

received value matches the actual expected value or not.

+ ComIPduCounterThreshold with respect to counter wrap-around.⌋ (SRS\_Com\_02102)

and ComIPduCounterThreshold is configured to 1:

received I-PDU counter < expected I-PDU counter OR received I-PDU counter > expected I-PDU counter

<span id="page-70-0"></span>counter.

and:

**7.10.2 Receiver Side**

(SRS\_Com\_02099)

tion.⌋ (SRS\_Com\_02102)

terThreshold.

SWS\_Com\_00726.

72 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

**[SWS\_Com\_00596]** ⌈Only when the AUTOSAR COM module has received at least *ComIPduReplicationQuorum* identical copies of a replicated I-PDU, it shall provide

*Expected I-PDU counter Received counter value Action*

 *6 normal reception 7 normal reception 8 discarded 1 discarded 15 normal reception 0 normal reception 1 discarded*

**Table 8 Example I-PDU counter handling**

Safety related I-PDUs might need to be replicated in multiple L-PDUs in order to prevent corruption and loss of data. In AUTOSAR the replication of I-PDUs is realized by the PDU Router. The comparison and voting of replicated I-PDUs is performed in AUTOSAR COM. Since the replicated I-PDUs have no checksum or signature for comparison it is needed to store and compare the complete I-PDUs at the receiver. The AUTOSAR COM allows configuring two additional replicated I-PDUs via

The number of successfully equally received I-PDUs needed for a qualified reception can be configured via ComIPduReplicationQuorum [\(ECUC\\_Com\\_00600\)](#page-157-1) from 1 to 3. The PDU Router module does not support 1:n routing of I-PDUs which are sent or received via a TP module and require multiple frames for transmission. Hence, the AUTOSAR COM stack does currently not support replication of large or dynamic

Since the replication itself is done by the PduR, there is no special handling on sender side for AUTOSAR COM. However, it must be ensured that replicated I-PDUs have configured an I-PDU counter, see [SWS\\_Com\\_00834.](#page-204-5) This is required since the

At receiver side, the AUTOSAR COM module performs a voting about the multiple replicated I-PDUs. The AUTOSAR COM module passes only signals of successfully confirmed I-PDUs to the RTE. As stated above replicated I-PDUs need to have an I-PDU counter configured. However, the ComIPduCounterThreshold must be configured to 0, see [ECUC\\_Com\\_00595.](#page-157-2) There is no use-case of mixing these two fea-

<span id="page-71-3"></span><span id="page-71-0"></span>**7.11Communication Protection**

ComIPduReplicaRef [\(ECUC\\_Com\\_00601\)](#page-158-0).

<span id="page-71-2"></span>voting at the receiver relies on the I-PDU counter.

tures and the voting would be more complex.

<span id="page-71-1"></span>I-PDUs or data types.

**7.11.1 Sender Side**

**7.11.2 Receiver Side**

73 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

The signal gateway is an integrated part of the AUTOSAR COM module. Any exter-

The AUTOSAR COM module's signal gateway works with signals and signal groups.

the signals and/ or signal groups out of this I-PDU to the RTE.⌋ (SRS\_Com\_02103,

A replicated I-PDU is configured as a normal I-PDU within the AUTOSAR COM module's configuration. The fan-out on sender-side is configured within the PduR configuration. On reception-side, additionally up to two replicas of PDU-R PDUs (see [ECUC\\_Com\\_00601](#page-158-0) ComIPduReplicaRef) and the necessary number of identically received I-PDUs for successfully voting (see [ECUC\\_Com\\_00600](#page-157-1) ComIPduReplicationQuorum) can be configured within the AUTOSAR COM module's configuration.

**[SWS\_Com\_00597]** ⌈When the AUTOSAR COM module has received at least *ComIPduReplicationQuorum* identical copies of a replicated I-PDU, it shall notify the RTE only once with respect to the signals and/or signal groups out of this I-PDU.⌋

The I-PDU counter will be handled for each replicated I-PDU separately as defined in

Since the I-PDUs do not contain a special checksum, it is expected, that the compar-

For I-PDU replication, the ComIPduCounterThreshold needs to be configured to 0, see [SWS\\_Com\\_00834.](#page-204-5) Hence, *ComIPduReplicaRef + 1* buffers are sufficient to

Due to the approach of reusing already existing functionality, that is using the PduR for the fan out, care must be taken to set up the system correctly. The PduR allows fanning out the replicated I-PDUs on different busses. On the receiver side, these I-PDUs are indicated to COM with the same I-PDU id. However, Com\_RxIndication (SWS\_Com\_00123) may not be called reentrant for the same I-PDU id. An easy way to prevent this is to ensure that all I-PDUs are received by the same Interface module, which results in using the same bus for all replicas. For the current AUTOSAR stack, this is the recommend method. However, the system integrator could also

Furthermore, since there is no mechanism to prevent updates from the upper layer to an I-PDU, this approach of communication protection does not work in combination

<span id="page-72-1"></span>of decoupled transmission, i.e. I-PDUs requested via Com\_TriggerTransmit.

nal modules, except the cyclic task call, cannot access the signal gateway.

(SRS\_Com\_02103, SRS\_Com\_02105, SRS\_Com\_02106)

ison is performed by comparing the complete I-PDU byte by byte.

SRS\_Com\_02105, SRS\_Com\_02106)

<span id="page-72-0"></span>store the I-PDUs for a successful voting.

synchronize the reception path by other means.

Chapter [7.10.](#page-69-1)

**7.11.3 Constraints**

**7.12Signal Gateway**

74 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

**[SWS\_Com\_00357]** ⌈The AUTOSAR COM module shall forward signals to be routed from received I-PDUs to transmit I-PDUs. For configuration, see [ECUC\\_Com\\_00544](#page-192-1)

Stopping the receive I-PDU after the signals to be routed have been forwarded to the transmit I-PDU will not prevent the transmit I-PDU from being transmitted unless it is

The AUTOSAR COM module's signal gateway supports only static routing for the ComGwMapping configuration container [\(ECUC\\_Com\\_00544\)](#page-192-1). It is only possible to configure routes independently of the contents of the routed signals and group sig-

The destination of a signal or group signal can be configured either per ComGwDestinationDescription container [\(ECUC\\_Com\\_00549\)](#page-197-1), or via ComGwSignal reference [\(ECUC\\_Com\\_00551\)](#page-200-1). The transmission mode will be selected based on the TMCs of other associated signals of the I-PDU. In case no signal contributes to the TMS calculation, the transmission mode ComTxModeTrue [\(SWS\\_Com\\_00677\)](#page-38-2) will be used.

**[SWS\_Com\_00377]** ⌈The AUTOSAR COM module's signal gateway shall copy the value of routed signals/ group signals to the signals/ group signals for transmission according to configuration, see ECUC\_Com\_00544.⌋ (SRS\_PduR\_06055,

The ComGwMapping configuration allows to configure routing a signal/ group signal from one source signal/ group signal to zero (no signal gateway functionality) or more

The AUTOSAR COM module's signal gateway does not support to process signals

**[SWS\_Com\_00872]** ⌈The Signal Gateway shall support the following I-PDU/ signal-

**[SWS\_Com\_00873]** ⌈The Signal Gateway shall support the following I-PDU/ signal-

or group signals that are contained within a large I-PDU, see [SWS\\_Com\\_00598.](#page-203-5)

1) reset reception deadline monitoring timer for I-PDU based monitoring

processing stages on the receiver side (see also [Figure 5\)](#page-81-0):

4) endianness conversion and sign extension

2) endianness conversion and sign extension

3) I-PDU transmission mode selection

<span id="page-73-0"></span>⌋ (SRS\_PduR\_06055, SRS\_PduR\_06089)

processing stages on the sender side (see also [Figure 5\)](#page-81-0):

configuration container ComGwMapping.⌋ (SRS\_PduR\_06002)

⌋ (SRS\_PduR\_06055, SRS\_PduR\_06089)

nals.

SRS\_PduR\_06089)

destinations (1:n).

2) I-PDU callout

3) check of update–bits

1) set of update-bits

**7.12.1 Dealing with Signals**

4) I-PDU callout

stopped as well.

75 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

The routing relations for signal groups are solely defined on the group signals. However, with respect to the update-bit the integrated signal gateway has to respect the update-bits of the enclosing signal groups. Hence, when update-bits of signal

**[SWS\_Com\_00360]** ⌈If the endianness of a received signal to be routed differs from the endianness of a related destination signal, the AUTOSAR COM module shall convert its endianness to the endianness of the destination signal.⌋

**[SWS\_Com\_00361]** ⌈The AUTOSAR COM module shall forward routed group signals from received I-PDUs to transmit I-PDUs. See also configuration container ComGwMapping (ECUC\_Com\_00544).⌋ (SRS\_PduR\_06002, SRS\_PduR\_06056,

Stopping the receive I-PDU after the group signals to be routed have been forwarded to the transmit I-PDU will not prevent the transmit I-PDU from being transmitted un-

**[SWS\_Com\_00383]** ⌈The AUTOSAR COM module shall route all group signals belonging to the same signal group in a consistent manner. Therefore, the AUTOSAR COM module shall transfer the data of a signal group as one consistent (sub-)set of

<span id="page-74-3"></span>**[SWS\_Com\_00735]** ⌈The AUTOSAR COM module shall support routing consistently a subset of group signals of a source signal group into a reduced target signal

**[SWS\_Com\_00833]** ⌈The AUTOSAR COM module shall support routing of individual group signals of a source signal group to a individual target signals (which are not

**[SWS\_Com\_00362]** ⌈If the endianness of a received group signal to be routed differs from the endianness of a related destination (group) signal, the AUTOSAR COM module shall convert its endianness to the endianness of the destination (group)

**[SWS\_Com\_00701]** ⌈The AUTOSAR COM module's signal gateway shall route signal and group signals even if any configured reception deadline monitoring timeout

In case of a not in time received signal or group signal the AUTOSAR COM module's

<span id="page-74-0"></span>(SRS\_PduR\_06061)

SRS\_PduR\_06061)

less it is stopped as well.

group.⌋ (SRS\_PduR\_06056)

<span id="page-74-1"></span>signal.⌋ (SRS\_PduR\_06061)

expired.⌋ (SRS\_PduR\_06089)

**7.12.4 Handling of Update-Bits**

part of signal group).⌋ (SRS\_PduR\_06056)

**7.12.2 Dealing with Group Signals**

data during a routing operation.⌋ (SRS\_PduR\_06056)

**7.12.3 Routing of Out-Timed Signals and Signal Groups**

<span id="page-74-2"></span>signal gateway will route these signal or group signal anyway.

76 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

groups are referenced within this chapter the signal groups that include the

**[SWS\_Com\_00702]** ⌈If both, the received signal/ signal group and the destination signal/ signal group have an update-bit (ComUpdateBitPosition) configured and the update-bit of the received signal/ signal group is set, the AUTOSAR COM module shall route the signal/ signal group with the set update-bit and clear the update-bit of

**[SWS\_Com\_00703]** ⌈If the received signal/ signal group and the destination signal/ signal group have an update-bit (ComUpdateBitPosition) configured, and the updatebit of the received signal/ signal group is not set, the AUTOSAR COM module shall

**[SWS\_Com\_00704]** ⌈If the received signal/ signal group has an update-bit (ComUpdateBitPosition) configured, but the destination signal has no update-bit configured, and the update-bit is set, the AUTOSAR COM module shall route this signal/

**[SWS\_Com\_00705]** ⌈If the received signal/ signal group has an update-bit (ComUpdateBitPosition) configured, but the destination signal has no update-bit configured, and the update-bit is not set, the AUTOSAR COM module shall not route this

**[SWS\_Com\_00706]** ⌈If the received signal/ signal group has no update-bit (ComUpdateBitPosition) configured and the destination signal/ signal group has an update-bit configured, the AUTOSAR COM module shall set the update-bit of the destination signal when a new signal/ signal group was received and clear it after

To protect interrupt routines used for I-PDU reception from incalculable and perhaps expensive time usage, it is necessary to decouple the AUTOSAR COM module's

**[SWS\_Com\_00359]** ⌈The AUTOSAR COM module shall execute all functions of its signal gateway during the function call Com\_MainFunctionRouteSignals (SWS\_Com\_00400). During this function call, the AUTOSAR COM module's signal gateway shall check received routed signals and group signals and copy them from the related receive I-PDUs to the related transmit I-PDUs.⌋ (SRS\_BSW\_00425,

**[SWS\_Com\_00466]** ⌈Within Com\_MainFunctionRouteSignals, the AUTOSAR COM module shall evaluate the transfer properties and transmission modes and perform

<span id="page-75-0"></span>sending of the destination signal/ signal group. ⌋ (SRS\_Com\_02030)

its routing actions in the following sequence, see also [Figure 2:](#page-41-0)

2. evaluate the TMC of all gated signals 3. evaluate the TMS for the target I-PDUs

1. copy all gated signals from the source to the target I-PDUs

the destination signal/ signal group after it was sent.⌋ (SRS\_Com\_02030)

not route this signal/ signal group. ⌋ (SRS\_Com\_02030)

signal group without the update-bit.⌋ (SRS\_Com\_02030)

signal/ signal group.⌋ (SRS\_Com\_02030)

**7.12.5 Decoupling Signal Gateway** 

signal gateway from interrupt routines.

SRS\_BSW\_00432)

configured group signals are meant.

77 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

In the case, that a target I-PDU contains gated signals with ComTransferProperty TRIGGERED that are newly received, the sending may be performed in either

**[SWS\_Com\_00539]** ⌈The AUTOSAR COM module shall sent out an I-PDU at most

**[SWS\_Com\_00804]** ⌈Error code if any API service (except Com\_GetStatus, Com\_GetVersionInfo, Com\_MainFunctionRx, Com\_MainFunctionTx and Com\_MainFunctionRouteSignals) is called before the AUTOSAR COM module was

<span id="page-76-0"></span>once while one call to Com\_MainFunctionRouteSignals.⌋ (SRS\_PduR\_06055)

Com\_MainFunctionTx or Com\_MainFunctionRouteSignals.

**[SWS\_Com\_00803]** ⌈API service called with wrong parameter:

error code: COM\_E\_PARAM

initialized with Com\_Init or after a call to Com\_DeInit: error code: COM\_E\_UNINIT

error code: COM\_E\_PARAM\_POINTER

**[SWS\_Com\_00837]** ⌈Invalid configuration set selection: error code: COM\_E\_INIT\_FAILED

**[SWS\_Com\_00864]** ⌈Transmission request was skipped:

error code: COM\_E\_SKIPPED\_TRANSMISSION

value [hex]: 0x01

value [hex]: 0x02

value [hex]: 0x03

value [hex]: 0x04

value [hex]: 0x05

**[SWS\_Com\_00805]** ⌈NULL pointer checking:

⌋ (SRS\_BSW\_00432)

**7.13Error Classification**

<span id="page-76-1"></span>**7.13.1 Development Errors**

⌋ (SRS\_BSW\_00337)

⌋ (SRS\_BSW\_00337)

⌋ (SRS\_BSW\_00414)

<span id="page-76-2"></span>⌋ (SRS\_BSW\_00414)

**7.13.2 Runtime Errors**

<span id="page-76-3"></span>⌋ (SRS\_BSW\_00452)

**7.13.3 Transient Faults**

There are no transient faults.

78 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

**[SWS\_Com\_00442]** ⌈When a development error is detected, the function

the service ID of the AUTOSAR COM module's API in which the error was de-

⌋ (SRS\_BSW\_00369, SRS\_BSW\_00385, SRS\_BSW\_00327, SRS\_PduR\_06098,

AUTOSAR COM supports supervision of the communication with deadline monitoring, see Chapter [7.3.6.](#page-52-0) Further, the AUTOSAR COM supports data sequence control

The concrete reaction of the AUTOSAR COM module with respect to error and return

This chapter corresponds to the chapter *Functional Model of Interaction Layer* of [\[17\].](#page-13-2) The following figures illustrate the behavior of the Interaction layer for external reception and external transmission. The complete functionality is shown but it depends on

the configuration what parts are present/ used in a concrete implementation.

values of called APIs is stated within the corresponding functional requirements.

Det\_ReportError of the Default Error Tracer shall be called with:

the error ID as defined in Chapter [7.13.1a](#page-76-1)s ErrorId

see Chapter [7.10](#page-69-1) and communication protection see Chapter [7.11.](#page-71-0)

<span id="page-77-4"></span>**7.16AUTOSAR COM Module's Interaction Model**

<span id="page-77-0"></span>**7.13.4 Production Errors**

**7.14Error Notification**

0 as InstanceId

<span id="page-77-3"></span>SRS\_PduR\_06099)

**7.15Error Handling**

tected as ApiId

<span id="page-77-1"></span>There are no production errors.

**7.13.5 Extended Production Errors**

<span id="page-77-2"></span>There are no extended production errors.

50 as the AUTOSAR COM's ModuleId

79 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

**[SWS\_Com\_00396]** ⌈A received signal or signal group can be configured for various processing steps. The AUTOSAR COM module shall execute the configured pro-

1) reset reception deadline monitoring timer for I-PDU based monitoring

6) reset reception deadline monitoring timer for signal based monitoring

**[SWS\_Com\_00744]** ⌈In case both a ComRxDataTimeoutAction and a ComTimeout-Notification is configured for a ComSignal or a ComSignalGroup, the AUTOSAR COM module shall first call the configured ComRxDataTimeoutAction and then call

cessing steps in the following order:

3) endianness conversion and sign extension

the configured ComTimeoutNotification.⌋ (SRS\_Com\_02089)

2) check update-bits

4) data invalidation 5) reception filtering

7) notification ⌋ (SRS\_Com\_02037)

RTE

AUTOSAR COM

> PDU Router

*Com\_TxConfirmation*

**shadow buffer**

<span id="page-79-0"></span>80 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

**Figure 3 The AUTOSAR COM module's interaction model for transmission**

**signal group internal representation I-PDU**

**signal network representation signal group network representation**

Transmission Deadline Monitoring

Notification

I-PDU Minimum Delay Time Monitoring

*Com\_SendSignal Com\_CbkTxTOut Com\_CbkTxAck*

I-PDU Transmission Mode Selection

*PduR\_ComTransmit Com\_TriggerTransmit*

I-PDU Callout

Lower Layer

**signal internal representation**

Signal Transfer Properties

Signal Based Gateway TX

From Rx side

Upper Layer

*Com\_SendSignal Com\_SendSignalGroup*

set update bits

endianness conversion and sign extension

RTE

AUTOSAR COM

Reception Deadline Monitoring

**shadow buffer**

*RxTOut*

PDU Router

<span id="page-80-0"></span>81 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

**Figure 4 The AUTOSAR COM module's interaction model for reception**

*Com\_Receive SignalGroup*

*Com\_ReceiveSignal Com\_Cbk*

*Com\_Cbk RxAck*

*Com\_Cbk Inv*

Notification

*Com\_RxIndication*

**signal group internal representation I-PDU**

I-PDU Callout

**signal network representation signal group network representation**

reset reception deadline monitoring timer for I-PDU based monitoring

endianness conversion and sign extension

notification detection

reset reception deadline monitoring timer for signal based monitoring

reception filtering

data invalidation

check update bits

Lower Layer

Upper Layer

> Signal Based Gateway TX

**signal internal representation**

To Tx side

RTE

AUTOSAR COM

Transmission Deadline Monitoring

> I-PDU Minimum Delay Time Monitoring

I-PDU Transmission Mode Selection

> PDU Router

<span id="page-81-0"></span>82 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

**Figure 5: The AUTOSAR COM module's interaction model for integrated Signal Gateway**

The endianness conversion and sign extension on receiver side are needed to feed the TMS with a correct data format. This endianness conversion is only necessary if the endianness of the Rx-bus differs from the endianness of the CPU. The endianness

internal representation I-PDU

conversion on the sender side is only necessary if the endianness of the Rx-bus differs from the endianness of the Tx-bus.

network representation

signal/ signal group shadow buffer

endianness conversion and sign extension

set update bits

I-PDU Callout

Com\_SendSignal

Signal Based Gateway

Depending on the concrete configuration an optimized gateway signal flow may skip one or more processing

stages.

Com\_RxIndication PduR\_ComTransmit

Lower Layer

signal/ signal group

check Update Bits

reset reception deadline monitoring timer for I-PDU based monitoring

endianness conversion and sign extension

reception filtering data invalidation

notification detection

reset reception deadline monitoring timer for signal based monitoring

I-PDU Callout

Com\_ReceiveSignal Com\_ReceiveSignalGroup

Upper Layer

83 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

In order to provide a load distribution amongst different partitions (cores), the different parts of the Com-Stack shall be allocated to the different partitions. Hereby it shall be supported that such a partitioning happens on a per-network-type basis, i.e., the FlexRay, CAN, and Ethernet part of the Com-Stack shall be locatable onto

In order to support such a flexible allocation with reducing the amount of crosspartition communication (and thus (potentially blocking) synchronization) the main threads of execution in the Com module (namely the respective MainFunctions) can be split into different MainFunctions (at least one per partition). This way the flow of reception / transmission stays within the scope of a single network (and thus within a single partition) and therefore does not require special multi-partition capable communication and synchronization primitives. The only exception in the Com

In order to manage different timing requirements each MainFunction defines its time

**[SWS\_Com\_00885] DRAFT** ⌈ComIPdus shall be processed within the MainFunction,

**[SWS\_Com\_00886] DRAFT** ⌈If ComPreparationNotification is configured, the respective Com\_CbkTxPrep shall be called within MainFunctionTx before I-PDU

which is referenced via ComIPduMainFunctionRef (see ECUC\_Com\_10012).⌋ ()

module is the signal gateway which needs special consideration.

<span id="page-82-0"></span>**7.17Multicore Distribution**

different distinct partitions (cores).

base individually.

processing is started.⌋ ()

84 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

INIT -- The AUTOSAR COM module is initialized and usable.

value 0.

*Description* This is a status value returned by the API service Com\_GetStatus().

The AUTOSAR COM module is not initialized or not usable. This shall be the default value after reset. This status shall have the

<span id="page-83-0"></span>**8 API Specification**

In this chapter, all types included from the following files are listed:

*Module Header File Imported Type*

ComStack\_Types.h BufReq\_ReturnType

ComStack\_Types.h PduIdType

ComStack\_Types.h PduInfoType

ComStack\_Types.h PduLengthType

ComStack\_Types.h RetryInfoType

ComStack\_Types.h TpDataStateType

Std\_Types.h Std\_ReturnType

Std\_Types.h Std\_VersionInfoType

<span id="page-83-1"></span>**8.1 Imported Types**

**[SWS\_Com\_00609]**⌈

ComStack\_Types

<span id="page-83-2"></span>⌋(SRS\_BSW\_00301)

**8.2 Type Definitions**

<span id="page-83-3"></span>**8.2.1 Com\_StatusType**

*Name* Com\_StatusType

COM\_

COM\_

UNINIT 0x00

*Kind* Enumeration

**[SWS\_Com\_00819]**⌈

Std

*Range*

*Available* 

*via* Com.h

⌋(SRS\_BSW\_00335)

85 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

SupportedIPduGroups

Zero-based integer number; where IpduGroupId-max < Com

<span id="page-84-0"></span>**8.2.2 Com\_SignalIdType**

*Name* Com\_SignalIdType

<span id="page-84-1"></span>⌋(SRS\_Com\_02037, SRS\_BSW\_00441)

*Name* Com\_SignalGroupIdType

<span id="page-84-2"></span>⌋(SRS\_Com\_02041, SRS\_BSW\_00441)

**8.2.4 Com\_IpduGroupIdType**

*Name* Com\_IpduGroupIdType

**8.2.3 Com\_SignalGroupIdType**

*Range* 0..<SignalIdmax> -- Zero-based integer number

*Range* 0..<SignalGroupIdmax> -- Zero-based integer number

*Description* The AUTOSAR COM module's signal group object identifier.

*Description* The AUTOSAR COM module's signal object identifier.

**[SWS\_Com\_00820]**⌈

*Kind* Type

*Derived from* uint16

*Available via* Com.h

**[SWS\_Com\_00821]**⌈

*Kind* Type

*Derived from* uint16

*Available via* Com.h

**[SWS\_Com\_00822]**⌈

*Kind* Type

*from* uint16

*via* Com.h

*Range* 0..<IpduGroupId-

max> --

⌋(SRS\_Com\_00218, SRS\_BSW\_00441)

*Description* The AUTOSAR COM I-PDU module's group object identifier.

*Derived* 

*Available* 

86 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

<span id="page-85-0"></span>**8.2.5 Com\_ConfigType**

*Name* Com\_ConfigType

implementation specific

*Comment* The content of the initialization data structure is implementation specific

*Description* This is the type of the data structure containing the initialization data for COM.

**[SWS\_Com\_00321]** ⌈Non-reentrant functions do not have to check if they are called

Most of the COM functions are non-reentrant with respect to a concrete object. E.g. Com\_SendSignal is not reentrant for the same signal, but reentrant for different signals. Hence, if there are multiple callers of the AUTOSAR COM module they need to be synchronized on a system level, for example by using disjoint sets of signals and

The AUTOSAR COM module does not define a special COM return type. The API services return errors either by using the Std\_ReturnType as defined in [\[5\]](#page-12-9) or via a

Return codes of the AUTOSAR COM module are defined in [Table 9.](#page-86-1)

*Type* --

<span id="page-85-1"></span>⌋(SRS\_BSW\_00404, SRS\_BSW\_00441)

uint8 value mapped according to [Table 9.](#page-86-1)

**8.3 Function Definitions**

reentrant.⌋ (SRS\_BSW\_00312)

**[SWS\_Com\_00825]**⌈

*Kind* Structure

*Available via* Com.h

<span id="page-85-2"></span>I-PDU groups.

**8.3.1 Return Codes**

*Elements*

#define 0x80 Com.h

#define 0x81 Com.h

87 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

This service initializes internal and external interfaces and variables of the AUTO-SAR COM module layer for the further processing. After calling this function the

In configurations, in which Com is assigned to more than one partition (i.e. Com\_ MainFunctions are mapped to partitions), Com may provide one init function per

*(in)* config Pointer to the AUTOSAR COM module's configuration data.

inter-ECU communication is still disabled.

*Name Description Type Value Defined in*

**Table 9: Mapping of AUTOSAR COM module's return codes**

E\_OK the service has been accepted #define 0x00 Stan-

E\_NOT\_OK invocation of service failed #define 0x01 Stan-

the service is currently not available e.g. the corresponding I-PDU group is stopped (or a development error has been detect-

currently not possible, because a resource is currently in use. For example, the buffer

COM\_BUSY might, but must not, be returned whenever a signal of a large I-PDU

**[SWS\_Com\_00865]**⌈

COM\_SERVICE\_ NOT\_AVAILABLE

**8.3.2.1 Com\_Init**

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

*(inout)* None

*(out)* None

*Return value* None

**[SWS\_Com\_00432]**⌈ *Service Name* Com\_Init

*[hex]* 0x01

ed)

<span id="page-86-0"></span>**8.3.2 Start-Up and Control Services**

void Com\_Init (

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

const Com\_ConfigType\* config

COM\_BUSY Successful execution of this function is

is accessed.

of a large I-PDU is locked.

<span id="page-86-1"></span>⌋ (SRS\_BSW\_00348, SRS\_BSW\_00377, SRS\_BSW\_00441)

AUTOSAR CP R19-11

dardTypes.h

dardTypes.h

88 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

<span id="page-87-0"></span>**[SWS\_Com\_00129]** ⌈The AUTOSAR COM module's function Com\_DeInit shall stop

This service stops the inter-ECU communication. All started I-PDU groups are stopped and have to be started again, if needed, after Com\_Init is called. By a call to Com\_DeInit the AUTOSAR COM module is put into an not initialized state.

⌋(SRS\_BSW\_00344, SRS\_BSW\_00404, SRS\_BSW\_00405, SRS\_BSW\_00101,

The behavior of the AUTOSAR COM module is unspecified until a correct call to

**Caveats of Com\_Init:** It is not foreseen that Com\_Init pre-empts any other AUTOSAR COM module's function. The AUTOSAR COM module can relies on the

partition.

SRS\_BSW\_00358, SRS\_BSW\_00414)

Com\_DeInit

 void )

void Com\_DeInit (

rest of the system that Com\_Init is not called in such a way.

*Available via* Com.h

Com\_Init is made.

**8.3.2.2 Com\_DeInit**

**[SWS\_Com\_00130]**⌈

*Service Na-*

*me*

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

*[hex]* 0x02

*(in)* None

*(inout)* None

*(out)* None

*Return value* None

*Available via* Com.h

⌋(SRS\_BSW\_00336)

all started I-PDU groups.⌋ (SRS\_BSW\_00336)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

89 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

**Caveats of Com\_DeInit:** It is not foreseen that Com\_DeInit pre-empts any AU-TOSAR COM module's function. The AUTOSAR COM module can relies on the rest

*Reentrancy* Reentrant for different I-PDU groups. Non reentrant for the same I-PDU group.

initialize flag to request initialization of the data in the I-PDUs of this I-PDU

Starts a preconfigured I-PDU group. For example, cyclic I-PDUs will be sent out cyclically after the call of Com\_IpduGroupStart(). If Initialize is true all I-PDUs of the I-PDU group shall be (re-)initialized before the I-PDU group is started. That is they shall behave like after a start-up of COM, for example the old\_value of the filter ob-

jects and shadow buffers of signal groups have to be (re-)initialized.

IpduGroupId Id of I-PDU group to be started

group

of the system that Com\_DeInit is not called in such a way.

void Com\_IpduGroupStart (

boolean initialize

Com\_IpduGroupIdType IpduGroupId,

**8.3.2.3 Com\_IpduGroupStart**

*Name* Com\_IpduGroupStart

)

*Sync/Async* Synchronous

**[SWS\_Com\_91001]**⌈

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

*(inout)* None

*(out)* None

*Return value* None

*Available via* Com.h

⌋(SRS\_Com\_00218)

**[SWS\_Com\_91002]**⌈

*Syntax*

**8.3.2.4 Com\_IpduGroupStop**

*Service Name* Com\_IpduGroupStop

)

void Com\_IpduGroupStop (

Com\_IpduGroupIdType IpduGroupId

*(in)*

*[hex]* 0x03

90 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

*Reentrancy* Reentrant for different I-PDU groups. Non reentrant for the same I-PDU group.

*Description* Stops a preconfigured I-PDU group. For example, cyclic I-PDUs will be stopped

*Reentrancy* Reentrant for different I-PDU groups. Non reentrant for the same I-PDU group.

*Parameters (in)* IpduGroupId Id of I-PDU group where reception DM shall be enabled.

*Description* Enables the reception deadline monitoring for the I-PDUs within the given I-

*Parameters (in)* IpduGroupId Id of I-PDU group to be stopped

after the call of Com\_IpduGroupStop().

void Com\_EnableReceptionDM ( Com\_IpduGroupIdType IpduGroupId

*Service ID [hex]* 0x04

*(inout)* None

*(out)* None

*Return value* None

*Available via* Com.h

**8.3.2.5 Com\_EnableReceptionDM**

*Service Name* Com\_EnableReceptionDM

PDU group.

)

⌋(SRS\_Com\_00218)

**[SWS\_Com\_91004]**⌈

*Service ID [hex]* 0x06

*out)* None

*Parameters (out)* None

*Return value* None

*Available via* Com.h

⌋(SRS\_Com\_00192)

*Parameters (in-*

*Sync/Async* Synchronous

*Syntax*

*Parameters* 

*Parameters* 

*Sync/Async* Synchronous

91 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

and not usable

usable

COM\_UNINIT: the AUTOSAR COM module is not initialized

COM\_INIT: the AUTOSAR COM module is initialized and

**8.3.2.6 Com\_DisableReceptionDM**

)

*Service Name* Com\_DisableReceptionDM

PDU group.

void Com\_DisableReceptionDM ( Com\_IpduGroupIdType IpduGroupId

*Reentrancy* Reentrant for different I-PDU groups. Non reentrant for the same I-PDU group.

*Parameters (in)* IpduGroupId Id of I-PDU group where reception DM shall be disabled.

*Description* Disables the reception deadline monitoring for the I-PDUs within the given I-

Com\_StatusType Com\_GetStatus (

**[SWS\_Com\_91003]**⌈

*Service ID [hex]* 0x05

*out)* None

*Parameters (out)* None

*Return value* None

*Available via* Com.h

**8.3.2.7 Com\_GetStatus**

*Service Name* Com\_GetStatus

 void )

⌋(SRS\_Com\_00192)

**[SWS\_Com\_00194]**⌈

*Service ID [hex]* 0x07

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (in)* None

*(inout)* None

*Parameters (out)* None

*Return value* Com\_Status-

Type

*Parameters* 

*Syntax*

*Parameters (in-*

*Sync/Async* Synchronous

*Syntax*

92 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

*Description* Returns the status of the AUTOSAR COM module.

void Com\_GetVersionInfo (

*Description* Returns the version information of this module.

<span id="page-91-0"></span>For configuration of Com\_GetVersionInfo see SWS\_Com\_00026.

Std\_VersionInfoType\* versioninfo

*Parameters (out)* versioninfo Pointer to where to store the version information of this module.

*Available via* Com.h

**8.3.2.8 Com\_GetVersionInfo**

*Service Name* Com\_GetVersionInfo

)

⌋(SRS\_BSW\_00331)

**[SWS\_Com\_00426]**⌈

*Service ID [hex]* 0x09

*Parameters (in)* None

*Parameters (inout)* None

*Return value* None

*Available via* Com.h

⌋(SRS\_BSW\_00407, SRS\_BSW\_00003)

**8.3.3 Communication Services**

**8.3.3.1 Com\_SendSignal**

*Service Name* Com\_SendSignal

)

*Sync/Async* Asynchronous

uint8 Com\_SendSignal ( Com\_SignalIdType SignalId, const void\* SignalDataPtr

**[SWS\_Com\_00197]**⌈

*[hex]* 0x0a

*Syntax*

*Service ID* 

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Syntax*

93 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

*Reentrancy* Non Reentrant for the same signal. Reentrant for different signals.

DataPtr Reference to the signal data to be transmitted.

E\_OK: service has been accepted

*Description* The service Com\_SendSignal updates the signal object identified by SignalId with

**[SWS\_Com\_00624]** ⌈The service Com\_SendSignal shall update the signal object identified by SignalId with the signal referenced by the SignalDataPtr parameter.⌋

**[SWS\_Com\_00625]** ⌈If the updated signal has the ComTransferProperty TRIG-GERED and it is assigned to an I-PDU with ComTxModeMode DIRECT or MIXED, then Com\_SendSignal shall perform an immediate transmission (within the next main function at the latest) of that I-PDU, unless the sending is delayed or prevented by

A related mechanism is for example the minimum delay timer (ComMinimum-

the signal referenced by the SignalDataPtr parameter.

COM\_SERVICE\_NOT\_AVAILABLE: corresponding I-PDU group was

COM\_BUSY: in case the TP-Buffer is locked for large data types

stopped (or service failed due to development error)

SignalId Id of signal to be sent.

handling

other COM mechanisms.⌋ (SRS\_Com\_02037)

uint8 Com\_SendDynSignal ( Com\_SignalIdType SignalId, const void\* SignalDataPtr,

uint16 Length

**8.3.3.2 Com\_SendDynSignal**

*Service Name* Com\_SendDynSignal

)

*Sync/Async* Asynchronous

**[SWS\_Com\_00627]**⌈

*[hex]* 0x21

Signal

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* uint8

*Available via* Com.h

⌋(SRS\_Com\_02037)

(SRS\_Com\_02037)

DelayTime).

*Syntax*

*Service ID* 

*(in)*

94 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

*Reentrancy* Non Reentrant for the same signal. Reentrant for different signals.

Length Length of the dynamic length signal

DataPtr Reference to the signal data to be transmitted.

E\_OK: service has been accepted

*Description* The service Com\_SendDynSignal updates the signal object identified by SignalId with the signal referenced by the SignalDataPtr parameter.

<span id="page-93-0"></span>**[SWS\_Com\_00628]** ⌈The service Com\_SendDynSignal shall update the signal object identified by SignalId with the signal referenced by the SignalDataPtr parameter.⌋

**[SWS\_Com\_00629]** ⌈If the updated signal (see [SWS\\_Com\\_00628\)](#page-93-0) has the ComTransferProperty *TRIGGERED*, then the function Com\_SendDynSignal shall perform an immediate transmission (within the next main function at the latest) of the I-PDU associated with the signal except when the signal is packed into an I-PDU with

**[SWS\_Com\_00630]** ⌈If the updated signal, see [SWS\\_Com\\_00628,](#page-93-0) has the ComTransferProperty *PENDING*, then the function Com\_SendDynSignal shall not perform a transmission of the I-PDU associated with the signal.⌋ (SRS\_Com\_02095)

There is no restriction regarding the minimal length of a dynamic length signal.

Hence, it is allowed that a dynamic length signal has zero length.

Com\_SignalIdType SignalId,

SignalLength of this sent signal

E\_NOT\_OK: in case the Length is greater than the configured Com

stopped (or service failed due to development error) COM\_BUSY: in case the TP-Buffer is locked

COM\_SERVICE\_NOT\_AVAILABLE: corresponding I-PDU group was

SignalId Id of signal to be sent.

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* uint8

*Available via* Com.h

⌋(SRS\_Com\_02095)

(SRS\_Com\_02095)

**8.3.3.3 Com\_ReceiveSignal**

*Service Name* Com\_ReceiveSignal

*Syntax* uint8 Com\_ReceiveSignal (

**[SWS\_Com\_00198]**⌈

Periodic transmission mode.⌋ (SRS\_Com\_02095)

Signal

*(in)*

95 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

void\* SignalDataPtr

*(in)* SignalId Id of signal to be received.

stored

handling

location specified by SignalDataPtr.

Signal DataPtr

*Reentrancy* Non Reentrant for the same signal. Reentrant for different signals.

E\_OK: service has been accepted

*Description* Com\_ReceiveSignal copies the data of the signal identified by SignalId to the

**[SWS\_Com\_00631]** ⌈The service Com\_ReceiveSignal shall copy the data of the signal object identified by SignalId to the position referenced by SignalDataPtr.⌋

**Caveats of Com\_ReceiveSignal:** The AUTOSAR COM module relies on the fact the SignalDataPtr is properly aligned with respect to the data type of the signal with

the given SignalId. The caller of Com\_ReceiveSignal has to ensure this.

Reference to the location where the received signal data shall be

COM\_BUSY: in case the TP-Buffer is locked for large data types

stopped (or service failed due to development error)

COM\_SERVICE\_NOT\_AVAILABLE: corresponding I-PDU group was

)

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(out)*

*[hex]* 0x0b

*(inout)* None

*Return value* uint8

*Available via* Com.h

⌋(SRS\_Com\_02037)

(SRS\_Com\_02037)

**[SWS\_Com\_00690]**⌈

*Syntax*

*Service ID* 

*[hex]* 0x22

**8.3.3.4 Com\_ReceiveDynSignal**

*Service Name* Com\_ReceiveDynSignal

)

*Sync/Async* Synchronous

uint8 Com\_ReceiveDynSignal ( Com\_SignalIdType SignalId,

 void\* SignalDataPtr, uint16\* Length

*Sync/Async* Synchronous

96 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

*Reentrancy* Non Reentrant for the same group signal. Reentrant for different group signals.

*Reentrancy* Non Reentrant for the same signal. Reentrant for different signals.

length signal

stored

*(inout)* Length in: maximum length that could be received out: length of the dynamic

E\_OK: service has been accepted

signal at the position given by the Length parameter.

received length of the dynamic length signal

**[SWS\_Com\_00711]** ⌈The service Com\_ReceiveDynSignal shall copy the data of the signal object identified by SignalId to the position referenced by SignalDataPtr.⌋

**[SWS\_Com\_00712]** ⌈The service Com\_ReceiveDynSignal shall return the calculated length (see [SWS\\_Com\\_00758\)](#page-66-3) of the dynamic length signal identified by SignalId in

**[SWS\_Com\_00724]** ⌈In case, the Length (as in-parameter) is smaller than the received length of the dynamic length signal, Com\_ReceiveDynSignal shall not copy

any data to the position referenced by SignalDataPtr.⌋ (SRS\_Com\_02092)

stopped (or service failed due to development error) COM\_BUSY: in case the TP-Buffer is locked

Com\_ReceiveDynSignal copies the data of the signal identified by SignalId to the location specified by SignalDataPtr and stores the length of the dynamical length

reference to the location where the received signal data shall be

E\_NOT\_OK: in case the Length (as in-parameter) is smaller than the

COM\_SERVICE\_NOT\_AVAILABLE: corresponding I-PDU group was

*(in)* SignalId Id of signal to be received.

SignalData

⌋(SRS\_Com\_02092, SRS\_Com\_02095)

parameter Length.⌋ (SRS\_Com\_02092)

**8.3.3.5 Com\_SendSignalGroup**

*Service Name* Com\_SendSignalGroup

)

*Sync/Async* Asynchronous

uint8 Com\_SendSignalGroup (

*Parameters* Signal Id of signal group to be sent.

Com\_SignalGroupIdType SignalGroupId

**[SWS\_Com\_00200]**⌈

*[hex]* 0x0d

*Syntax*

*Service ID* 

Ptr

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

*Return value* uint8

*Available via* Com.h

(SRS\_Com\_02092)

*(out)*

97 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

COM\_SERVICE\_NOT\_AVAILABLE: corresponding I-PDU group was

*Reentrancy* Non Reentrant for the same group signal. Reentrant for different group signals.

E\_OK: service has been accepted

*Description* The service Com\_SendSignalGroup copies the content of the associated shadow

**[SWS\_Com\_00635]** ⌈The service Com\_SendSignalGroup shall copy the content of the shadow buffer referenced by parameter SignalGroupId to the associated I-PDU.⌋

**[SWS\_Com\_00637]** ⌈Configuration of Com\_SendSignalGroup: A signal group must be configured before this call. See [ECUC\\_Com\\_00345](#page-174-1) for details.⌋

handling

buffer to the associated I-PDU.

uint8 Com\_ReceiveSignalGroup (

Com\_SignalGroupIdType SignalGroupId

GroupId Id of signal group to be received.

*Return value* uint8 E\_OK: service has been accepted

COM\_SERVICE\_NOT\_AVAILABLE: corresponding I-PDU group was

COM\_BUSY: in case the TP-Buffer is locked for large data types

stopped (or service failed due to development error)

*(in)* GroupId

*(inout)* None

*(out)* None

*Return value* uint8

*Available via* Com.h

⌋(SRS\_Com\_02041)

(SRS\_Com\_02041)

(SRS\_Com\_02041)

**[SWS\_Com\_00201]**⌈

*[hex]* 0x0e

*(inout)* None

*(out)* None

*Sync/Async* Synchronous

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(in)*

**8.3.3.6 Com\_ReceiveSignalGroup**

*Service Name* Com\_ReceiveSignalGroup

)

Signal

*Parameters* 

*Parameters* 

stopped (or service failed due to development error)

*Description* The service Com\_ReceiveSignalGroup copies the received signal group from the

**[SWS\_Com\_00638]** ⌈The service Com\_ReceiveSignalGroup shall copy the received

After this call, the group signals could be copied from the shadow buffer to the RTE

**[SWS\_Com\_00639]** ⌈Configuration of Com\_ReceiveSignalGroup: A signal group must be configured before this call. See [ECUC\\_Com\\_00345](#page-174-1) for details.⌋

**[SWS\_Com\_00461]** ⌈The AUTOSAR COM module shall always copy the last known data, or the ComSignalInitValue(s) if not yet written, of the I-PDU to the shadow buffer by a call to Com\_ReceiveSignalGroup even if the I-PDU is stopped and COM\_-

signal group from the I-PDU to the shadow buffer.⌋ (SRS\_Com\_02041)

SERVICE\_NOT\_AVAILABLE is returned.⌋ (SRS\_Com\_02041)

uint8 Com\_SendSignalGroupArray ( Com\_SignalGroupIdType SignalGroupId,

const uint8\* SignalGroupArrayPtr

handling

I-PDU to the shadow buffer.

*Available via* Com.h

⌋(SRS\_Com\_02041)

(SRS\_Com\_02041)

**[SWS\_Com\_00851]**⌈

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*(in)*

*[hex]* 0x23

by calling Com\_ReceiveSignal.

**8.3.3.7 Com\_SendSignalGroupArray**

*Service Name* Com\_SendSignalGroupArray

SignalGroup

SignalGroup

)

*Sync/Async* Asynchronous

COM\_BUSY: in case the TP-Buffer is locked for large data types

98 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

*Reentrancy* Non Reentrant for the same signal group. Reentrant for different signal groups.

Id Id of signal group to be sent.

ArrayPtr Reference to the signal group array.

99 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

*Description* The service Com\_ReceiveSignalGroupArray copies the received signal group array

E\_OK: service has been accepted

reference to the location where the received signal group array

COM\_SERVICE\_NOT\_AVAILABLE: corresponding I-PDU group

COM\_BUSY: in case the TP-Buffer is locked for large data types

was stopped (or service failed due to development error)

*Reentrancy* Non Reentrant for the same signal group. Reentrant for different signal groups.

Id Id of signal group to be received.

shall be stored

handling

E\_OK: service has been accepted

**[SWS\_Com\_00852]** ⌈The service Com\_SendSignalGroupArray shall copy the content designated by the SignalGroupArrayPtr to the associated I-PDU.⌋

**[SWS\_Com\_00853]** ⌈The Com\_SendSignalGroupArray API shall only be available when the configuration switch ComEnableSignalGroupArrayApi is enabled.⌋

handling

array representation of the signal group.

uint8 Com\_ReceiveSignalGroupArray ( Com\_SignalGroupIdType SignalGroupId,

uint8\* SignalGroupArrayPtr

COM\_SERVICE\_NOT\_AVAILABLE: corresponding I-PDU group

COM\_BUSY: in case the TP-Buffer is locked for large data types

was stopped (or service failed due to development error)

The service Com\_SendSignalGroupArray copies the content of the provided Signal GroupArrayPtr to the associated I-PDU. The provided data shall correspond to the

*Return value* uint8

*Available via* Com.h

(SRS\_Com\_00177)

**[SWS\_Com\_00854]**⌈

*[hex]* 0x24

*(inout)* None

*Return value* uint8

*Sync/Async* Synchronous

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(in)*

*(out)*

⌋(SRS\_Com\_02112, SRS\_Com\_02041)

(SRS\_Com\_02112, SRS\_Com\_02041)

**8.3.3.8 Com\_ReceiveSignalGroupArray**

*Service Name* Com\_ReceiveSignalGroupArray

SignalGroup

SignalGroup ArrayPtr

)

*Description*

representation from the PDU to the location designated by SignalGroupAr-rayPtr.

**[SWS\_Com\_00855]** ⌈The service Com\_ReceiveSignalGroupArray shall copy the array representation of the received signal group from the I-PDU to the location des-

**[SWS\_Com\_00856]** ⌈The Com\_ReceiveSignalGroupArray API shall only be available when the configuration switch ComEnableSignalGroupArrayApi is enabled.⌋

**[SWS\_Com\_00857]** ⌈The AUTOSAR COM module shall always copy the last known data, or the ComSignalInitValues if not yet written, of the I-PDU to the SignalGroupArrayPtr by a call to Com\_ReceiveSignalGroupArray even if the I-PDU is stopped and COM\_SERVICE\_NOT\_AVAILABLE is returned.⌋ (SRS\_Com\_02041)

ignated by SignalGroupArrayPtr.⌋ (SRS\_Com\_02112, SRS\_Com\_02041)

*Available via* Com.h

(SRS\_Com\_00177)

**[SWS\_Com\_91005]**⌈

)

*Sync/Async* Synchronous

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

*(out)*

*(inout)* None

*Return value* uint8 --

*[hex]* 0x49

⌋(SRS\_Com\_02112, SRS\_Com\_02041)

**8.3.3.9 Com\_ReceiveSignalWithMetaData**

*Service Name* Com\_ReceiveSignalWithMetaData

 void\* SignalDataPtr, uint8\* MetaDataPtr

uint8 Com\_ReceiveSignalWithMetaData (

*Reentrancy* Non Reentrant for the same signal. Reentrant for different signals.

stored

position given by the MetaDataPtr parameter.

MetaDataPtr Pointer to the meta data of the signal

Com\_SignalIdType SignalId,

*(in)* SignalId Id of signal to be received.

100 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

SignalDataPtr Reference to the location where the received signal data shall be

Com\_ReceiveSignalWithMetaData copies the data of the signal identified by Signal Id to the location specified by SignalDataPtr. The received meta data is stored at the

101 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

DataPtr reference to the location where the received signal data shall be stored

Com\_ReceiveDynSignalWithMetaData copies the data of the signal identified by SignalId to the location specified by SignalDataPtr and stores the length of the dynamical length signal at the position given by the Length parameter. The received

meta data is stored at the position given by the MetaDataPtr parameter.

E\_OK: service has been accepted E\_NOT\_OK: in case the Length (as inparameter) is smaller than the received length of the dynamic length signal COM\_SERVICE\_NOT\_AVAILABLE: corresponding I-PDU group was stopped (or service failed due to development error) COM\_BUSY: in case

*Available via* Com.h

**[SWS\_Com\_91006]**⌈

)

*Sync/Async* Synchronous

**8.3.3.10 Com\_ReceiveDynSignalWithMetaData**

*Name* Com\_ReceiveDynSignalWithMetaData

 void\* SignalDataPtr, uint16\* Length, uint8\* MetaDataPtr

*(in)* SignalId Id of signal to be received.

Com\_SignalIdType SignalId,

uint8 Com\_ReceiveDynSignalWithMetaData (

*Reentrancy* Non Reentrant for the same signal. Reentrant for different signals

DataPtr Pointer to the meta data of the signal

the TP-Buffer is locked

⌋()

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

⌋()

*(out)*

*(inout)* None

*Return value* uint8

*Available via* Com.h

Signal

Meta

Length --

*[hex]* 0x4a

102 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

**8.3.3.11 Com\_ReceiveSignalGroupWithMetaData**

uint8\* MetaDataPtr

Com\_ReceiveSignalGroupWithMetaData

uint8 Com\_ReceiveSignalGroupWithMetaData ( Com\_SignalGroupIdType SignalGroupId,

GroupId Id of signal group to be received.

types handling

**8.3.3.12 Com\_ReceiveSignalGroupArrayWithMetaData**

uint8\* SignalGroupArrayPtr,

uint8\* MetaDataPtr

position given by the MetaDataPtr parameter.

Com\_ReceiveSignalGroupArrayWithMetaData

Com\_SignalGroupIdType SignalGroupId,

void Com\_ReceiveSignalGroupArrayWithMetaData (

DataPtr Pointer to the meta data of the signal group

E\_OK: service has been accepted COM\_SERVICE\_NOT\_AVAILABLE: corresponding I-PDU group was stopped (or service failed due to development error) COM\_BUSY: in case the TP-Buffer is locked for large data

The service Com\_ReceiveSignalGroupWithMetaData copies the received signal group from the I-PDU to the shadow buffer. The received meta data is stored at the

*Reentrancy* Non Reentrant for the same group signal. Reentrant for different group signals.

**[SWS\_Com\_91007]**⌈

)

*Sync/Async* Synchronous

Signal

Meta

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

*Return value* uint8

*Available via* Com.h

**[SWS\_Com\_91008]**⌈

)

*Sync/Async* Synchronous

*Service Na-*

*me*

*Syntax*

*Service ID* 

*[hex]* 0x4c

*(in)*

*(out)*

*[hex]* 0x4b

reference to the location where the received signal group

103 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

*Return value* uint8 E\_OK: service has been accepted COM\_SERVICE\_NOT\_AVAILABLE:

*Reentrancy* Non Reentrant for the same signal group. Reentrant for different signal groups.

array shall be stored

MetaDataPtr Pointer to the meta data of the signal group.

The service Com\_ReceiveSignalGroupArrayWithMetaData copies the received signal group array representation from the PDU to the location designated by Signal GroupAr-rayPtr. The received meta data is stored at the position given by the Meta

*(in)* SignalGroupId Id of signal group to be received.

SignalGroupArray

DataPtr parameter.

**8.3.3.13 Com\_SendSignalWithMetaData**

Com\_SendSignalWithMetaData

Com\_SignalIdType SignalId,

SignalId Id of signal to be sent.

 void\* SignalDataPtr, uint8\* MetaDataPtr

uint8 Com\_SendSignalWithMetaData (

*Reentrancy* Non Reentrant for the same signal. Reentrant for different signals.

DataPtr Pointer to the meta data of the signal

DataPtr Reference to the signal data to be transmitted.

Ptr

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

*(out)*

⌋()

*(inout)* None

*Return value* None

*Available via* Com.h

**[SWS\_Com\_91009]**⌈

)

*Sync/Async* Asynchronous

Signal

Meta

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

*[hex]* 0x4d

corresponding I-PDU group was stopped (or service failed due to development error) COM\_BUSY: in case the TP-Buffer is locked for large data

The service Com\_SendSignalWithMetaData updates the signal object identified by SignalId with the signal referenced by the SignalDataPtr parameter. The meta data

types handling

**8.3.3.14 Com\_SendDynSignalWithMetaData**

*Name* Com\_SendDynSignalWithMetaData

 void\* SignalDataPtr, uint16 Length, uint8\* MetaDataPtr

Com\_SignalIdType SignalId,

SignalId Id of signal to be sent.

is provided via the MetaDataPtr parameter.

uint8 Com\_SendDynSignalWithMetaData (

*Reentrancy* Non Reentrant for the same signal. Reentrant for different signals.

Length Length of the dynamic length signal

DataPtr Pointer to the meta data of the signal

Buffer is locked

data is provided via the MetaDataPtr parameter.

DataPtr Reference to the signal data to be transmitted.

*Description*

⌋()

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

*(inout)* None

*(out)* None

*Return value* uint8

*(in)*

*[hex]* 0x4e

*Available via* Com.h

**[SWS\_Com\_91010]**⌈

)

*Sync/Async* Asynchronous

Signal

Meta

104 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

E\_OK: service has been accepted E\_NOT\_OK: in case the Length is greater than the configured ComSignalLength of this sent signal COM\_ SERVICE\_NOT\_AVAILABLE: corresponding I-PDU group was stopped (or service failed due to development error) COM\_BUSY: in case the TP-

The service Com\_SendDynSignalWithMetaData updates the signal object identified by SignalId with the signal referenced by the SignalDataPtr parameter. The meta

105 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

*Available via* Com.h

**[SWS\_Com\_91011]**⌈

)

*Sync/Async* Asynchronous

Signal

Meta

*Service Na-*

*me*

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

⌋()

*Service* 

*(inout)* None

*(out)* None

*Return value* uint8

*Available via* Com.h

**[SWS\_Com\_91012]**⌈

*(in)*

*[hex]* 0x4f

**8.3.3.15 Com\_SendSignalGroupWithMetaData**

uint8\* MetaDataPtr

Com\_SendSignalGroupWithMetaData

GroupId Id of signal group to be sent.

types handling

the MetaDataPtr parameter.

**8.3.3.16 Com\_SendSignalGroupArrayWithMetaData**

*Name* Com\_SendSignalGroupArrayWithMetaData

*Syntax* uint8 Com\_SendSignalGroupArrayWithMetaData (

uint8 Com\_SendSignalGroupWithMetaData ( Com\_SignalGroupIdType SignalGroupId,

*Reentrancy* Non Reentrant for the same group signal. Reentrant for different group signals.

E\_OK: service has been accepted COM\_SERVICE\_NOT\_AVAILABLE: corresponding I-PDU group was stopped (or service failed due to development error) COM\_BUSY: in case the TP-Buffer is locked for large data

The service Com\_SendSignalGroupWithMetaData copies the content of the associated shadow buffer to the associated I-PDU. The meta data is provided via

DataPtr Pointer to the meta data of the signal group

⌋()

106 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

*Reentrancy* Non Reentrant for the same signal. Reentrant for different signals.

Com\_SignalGroupIdType SignalGroupId,

SignalGroupId Id of signal group to be sent.

handling

ded via the MetaDataPtr parameter.

uint8 Com\_InvalidateSignal ( Com\_SignalIdType SignalId

ArrayPtr Reference to the signal group array.

MetaDataPtr Pointer to the meta data of the signal group.

E\_OK: service has been accepted

COM\_SERVICE\_NOT\_AVAILABLE: corresponding I-PDU group

COM\_BUSY: in case the TP-Buffer is locked for large data types

was stopped (or service failed due to development error)

The service Com\_SendSignalGroupArrayWithMetaData copies the content of the provided SignalGroupArrayPtr to the associated I-PDU. The provided data shall correspond to the array representation of the signal group. The meta data is provi-

uint8\* SignalGroupArrayPtr,

uint8\* MetaDataPtr

)

*Sync/Async* Asynchronous

*Reentrancy* Non Reentrant

SignalGroup

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

⌋()

*Syntax*

*Service ID* 

*(inout)* None

*(out)* None

*Return value* uint8

*Available via* Com.h

**[SWS\_Com\_00203]**⌈

*[hex]* 0x10

**8.3.3.17 Com\_InvalidateSignal**

*Service Name* Com\_InvalidateSignal

)

*Sync/Async* Asynchronous

*(in)*

*[hex]* 0x50

107 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

*Reentrancy* Non Reentrant for the same signal group. Reentrant for different signal groups.

GroupId Id of signal group to be invalidated.

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* uint8

*Available via* Com.h

⌋(SRS\_Com\_02077)

**[SWS\_Com\_00557]**⌈

*[hex]* 0x1b

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*(inout)* None

*Parameters* None

*(in)*

[SWS\\_Com\\_00099.](#page-44-1)⌋ (SRS\_Com\_02077)

**8.3.3.18 Com\_InvalidateSignalGroup**

*Service Name* Com\_InvalidateSignalGroup

)

*Sync/Async* Asynchronous

Signal

Signal

Id Id of signal to be invalidated.

E\_OK: service has been accepted

service fails due to development error COM\_BUSY: in case the TP-Buffer is locked

*Description* The service Com\_InvalidateSignal invalidates the signal with the given SignalId by setting its value to its configured ComSignalDataInvalidValue.

See Chapter 7.4.4 for further information about the signal invalidation mechanism.

**[SWS\_Com\_00642]** ⌈After invaliding the signal data, the function Com\_Invalidate-Signal shall perform a call of Com\_SendSignal internally, for details see

**[SWS\_Com\_00643]** ⌈Com\_InvalidateSignal shall return COM\_SERVICE\_NOT\_- AVAILABLE in case no ComSignalDataInvalidValue [\(ECUC\\_Com\\_00391\)](#page-168-0) is config-

ured for the signal with the given SignalId.⌋ (SRS\_Com\_02077)

uint8 Com\_InvalidateSignalGroup ( Com\_SignalGroupIdType SignalGroupId

COM\_SERVICE\_NOT\_AVAILABLE: corresponding I-PDU group is stopped, no ComSignalDataInvalidValue is configured for the given signalId or

*(in)*

108 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

*Description* By a call to Com\_TriggerIPDUSend the I-PDU with the given ID is triggered for

*Parameters (in)* PduId The I-PDU-ID of the I-PDU that shall be triggered for sending

E\_OK: I-PDU was triggered for transmission

E\_NOT\_OK: I-PDU is stopped, the transmission could not be

E\_OK: service has been accepted

SignalDataInvalidValues.

COM\_SERVICE\_NOT\_AVAILABLE: corresponding I-PDU group is stopped, no ComSignalDataInvalidValue is configured for any of the

group signals or service fails due to development error

The service Com\_InvalidateSignalGroup invalidates all group signals of the signal group with the given SignalGroupId by setting their values to their configured Com

COM\_BUSY: in case the TP-Buffer is locked

For further information about the signal invalidation mechanism, see Chapter 7.4.4.

Std\_ReturnType Com\_TriggerIPDUSend (

triggered

**[SWS\_Com\_00645]** ⌈After invaliding the signal group data, the function Com\_InvalidateSignalGroup shall perform a call of Com\_SendSignalGroup internal-

*(out)*

*Return value* uint8

*Available via* Com.h

⌋(SRS\_Com\_02077)

ly.⌋ (SRS\_Com\_02077)

**[SWS\_Com\_00348]**⌈

*Service ID [hex]* 0x17

*(inout)* None

*Parameters (out)* None

*Available via* Com.h

⌋(SRS\_Com\_02037)

*Return value* Std\_Return-

Type

transmission.

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

*Parameters* 

**8.3.3.19 Com\_TriggerIPDUSend**

*Service Name* Com\_TriggerIPDUSend

)

PduIdType PduId

*Description*

109 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

Std\_ReturnType Com\_TriggerIPDUSendWithMetaData (

**[SWS\_Com\_00861]** ⌈By a call to Com\_TriggerIPDUSend, the AUTOSAR COM shall trigger the I-PDU with the given ID for transmission only if the I-PDU is started.⌋

In case a stopped I-PDU is triggered for transmission, just E\_NOT\_OK is returned. For stopped I-PDUs no triggers are stored for a later execution after a potential (re-)

**[SWS\_Com\_00388]** ⌈When an I-PDU is transmitted because of the function Com\_TriggerIPDUSend or Com\_TriggerIPDUSendWithMetaData, the AUTOSAR COM module shall only take the minimum delay time into account. That is the AU-TOSAR COM module shall postpone transmissions if necessary and reset the minimum delay timer in case of transmissions. The AUTOSAR COM module shall not take into account all other transmission mode related parameters like ComTxMode-

**[SWS\_Com\_00492]** ⌈If an I-PDU triggered by Com\_TriggerIPDUSend or Com\_TriggerIPDUSendWithMetaData has a configured I-PDU-callout, see [ECUC\\_Com\\_00387,](#page-151-1) then the function Com\_TriggerIPDUSend or Com\_Trigger-IPDUSendWithMetaData repectively shall also call this I-PDU-Callout.⌋

If within the Com\_TriggerIPDUSend function, another call to Com\_TriggerIPDUSend is invoked the application programmer must take care to not create infinite recursions. Both, direct recursions by invoking Com\_TriggerIPDUSend with the same ComPduId again and indirect recursions with longer recursion paths are theoretically

The previous paragraph is also true for Com\_TriggerIPDUSendWithMetaData as well

**[SWS\_Com\_00867]** ⌈In case a large I-PDU is triggered for transmission by Com\_TriggerIPDUSend and the buffer of the large I-PDU is currently locked, the AUTOSAR COM shall store the transmit request and transmit the I-PDU when the

as for combinations of these two I-PDU triggering functions.

buffer is available again.⌋ (SRS\_Com\_02037)

**8.3.3.20 Com\_TriggerIPDUSendWithMetaData**

*Name* Com\_TriggerIPDUSendWithMetaData

 PduIdType PduId, const uint8\* MetaData

(SRS\_Com\_02037)

starting of the I-PDU.

(SRS\_Com\_02037)

**[SWS\_Com\_00858]**⌈

)

*Sync/Async* Synchronous

*Service* 

*Syntax*

*Service ID* 

*[hex]* 0x28

possible.

NumberOfRepetitions.⌋ (SRS\_Com\_02037)

PduId The I-PDU-ID of the I-PDU that shall be triggered for sending

E\_OK: I-PDU was triggered for transmission

By a call to Com\_TriggerIPDUSendWithMetaData the AUTOSAR COM module updates its internal metadata for the I-PDU with the given ID by copying the metadata from the given position and with respect to length of the globally configured Meta

DataType of this I-PDU. Then the I-PDU is triggered for transmission.

**[SWS\_Com\_00862]** ⌈By a call to Com\_TriggerIPDUSendWithMetaData, the AU-TOSAR COM shall trigger the I-PDU with the given ID for transmission only if the I-

In case a stopped I-PDU is triggered for transmission, just E\_NOT\_OK is returned. There is no mechanism in COM to store the triggering and to execute it after a poten-

**[SWS\_Com\_00868]** ⌈In case a large I-PDU is triggered for transmission by Com\_TriggerIPDUSendWithMetaData and the buffer of the large I-PDU is currently locked, the AUTOSAR COM shall store the transmit request with the given MetaData

and transmit the I-PDU when the buffer is available again.⌋ (SRS\_Com\_02037)

E\_NOT\_OK: I-PDU is stopped, the transmission could not be

MetaData Pointer to the meta data of the signal

triggered

110 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

*Reentrancy* Non Reentrant

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

*(inout)* None

*(out)* None

*Available via* Com.h

⌋(SRS\_Com\_02037)

PDU is started.⌋ (SRS\_Com\_02037)

**8.3.3.21 Com\_SwitchIpduTxMode**

*Name* Com\_SwitchIpduTxMode

)

*Sync/Async* Synchronous

void Com\_SwitchIpduTxMode (

 PduIdType PduId, boolean Mode

**[SWS\_Com\_00784]**⌈

*Service* 

*Syntax*

*Service ID* 

*[hex]* 0x27

tial (re-)starting of the I-PDU.

*Return value* Std\_ReturnType

*(in)*

111 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

Mode the transmission mode that shall be set.

PduId Id of the I-PDU of which the transmission mode shall be changed.

The service Com\_SwitchIpduTxMode sets the transmission mode of the I-PDU referenced by PduId to Mode. In case the transmission mode changes, the new mode shall immediately be effective (see SWS\_Com\_00239). In case the requested transmission mode was already active for this I-PDU, the call will have no effect.

**[SWS\_Com\_00881]** ⌈When the transmission mode of an I-PDU is explicitly set by Com\_SwitchIpduTxMode, the AUTOSAR COM shall defer the cyclic transmissions of

By mixing the signal based TMS and explicit TMS by Com\_SwitchIpduTxMode for the same I-PDU, it must be noted that the signal base TMS might switch back the manual set mode during a call to Com\_SendSignal or Com\_SendSignalGroup for this I-PDU. Therefore, mixing explicit and manual TMS for one I-PDU must be care-

this I-PDU by ComTxModeTimeOffset.⌋ (SRS\_Com\_02082)

**8.4 Callback Functions and Notifications**

 PduIdType TxPduId, PduInfoType\* PduInfoPtr

Std\_ReturnType Com\_TriggerTransmit (

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*Parameters* TxPduId ID of the SDU that is requested to be transmitted.

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

*(inout)* None

*(out)* None

*Return value* None

*Available via* Com.h

⌋(SRS\_Com\_02082)

<span id="page-110-0"></span>fully designed, if used at all.

<span id="page-110-1"></span>**8.4.1 Com\_TriggerTransmit**

*Name* Com\_TriggerTransmit

)

*Sync/Async* Synchronous

**[SWS\_Com\_00001]**⌈

*Service* 

*Syntax*

*Service ID* 

*[hex]* 0x41

*(in)*

Contains a pointer to a buffer (SduDataPtr) to where the SDU data shall be copied, and the available buffer size in SduLengh. On return, the service will indicate the length of the copied SDU data in SduLength.

E\_OK: SDU has been copied and SduLength indicates the number of

E\_NOT\_OK: No SDU data has been copied. PduInfoPtr must not be used since it may contain a NULL pointer or point to invalid data.

Within this API, the upper layer module (called module) shall check whether the available data fits into the buffer size reported by PduInfoPtr->SduLength. If it fits, it shall copy its data into the buffer provided by PduInfoPtr->SduDataPtr and update the length of the actual copied data in PduInfoPtr->SduLength. If not, it returns E\_

**[SWS\_Com\_00647]** ⌈Within the function Com\_TriggerTransmit, the AUTOSAR COM module shall copy the contents of its I-PDU transmit buffer to the L-PDU buffer given by PduInfoPtr->SduDataPtr and update PduInfoPtr->SduLength with length of the

**[SWS\_Com\_00869]** ⌈In case the given PduInfoPtr->SduLength is smaller than the actual PDU-length, Com\_TriggerTransmit shall not copy any data and return

<span id="page-111-0"></span>**[SWS\_Com\_00884]** ⌈ Com\_TriggerTransmit shall not copy any data and return

<span id="page-111-1"></span>**[SWS\_Com\_00475]** ⌈Com\_TriggerTransmit is not interfered by the I-PDU minimum delay time and shall not reset the minimum delay timer, see [ECUC\\_Com\\_00181.](#page-160-0)⌋

The function Com\_TriggerTransmit behaves independent of the configured transmis-

**Use case:** This function is used e.g. by the LIN Master for sending out a LIN frame. In this case, the trigger transmit can be initiated by the Master schedule table itself or a received LIN header. The FlexRay Interface for requesting PDUs to be sent in stat-

Once the PDU Router has successfully sent the I-PDU, the PDU Router will call

ic part (synchronous to the FlexRay global time) also uses this function.

112 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

**Caveats of Com\_TriggerTransmit:** This function might be called in interrupt con-

*(in)*

*Parameters* 

*Parameters* 

*Return value*

*Description*

*Available via* Com.h

⌋(SRS\_Com\_02045)

(SRS\_Com\_02045)

Com\_TxConfirmation.

sion mode.

text.

*(inout)* PduInfoPtr

Std\_- Return-Type

copied bytes.

NOT\_OK without changing PduInfoPtr.

E\_NOT\_OK if the I-PDU is stopped.⌋ (SRS\_Com\_02045)

copied data accordingly.⌋ (SRS\_Com\_02045)

E\_NOT\_OK.⌋ (SRS\_Com\_02045)

*(out)* None

113 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

*Description* Indication of a received PDU from a lower layer communication interface module.

<span id="page-112-1"></span>**Caveats of Com\_RxIndication:** This function might be called in interrupt context.

<span id="page-112-0"></span>**8.4.2 Com\_RxIndication**

*Service Name* Com\_RxIndication

)

RxPdu

Pdu InfoPtr

void Com\_RxIndication ( PduIdType RxPduId,

const PduInfoType\* PduInfoPtr

Id ID of the received PDU.

PDU.

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

Contains the length (SduLength) of the received PDU, a pointer to a buffer (SduDataPtr) containing the PDU, and the MetaData related to this

**[SWS\_Com\_00123]**⌈

*[hex]* 0x42

*Sync/Async* Synchronous

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* None

*Available via* Com.h

⌋(SRS\_Com\_02043)

**[SWS\_Com\_00650]**⌈

*[hex]* 0x45

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Syntax*

*Service ID* 

**8.4.3 Com\_TpRxIndication**

*Service Name* Com\_TpRxIndication

)

void Com\_TpRxIndication (

Std\_ReturnType result

PduIdType id,

*(in)*

114 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

*Description* The lower layer communication interface module confirms the transmission of a

id Identification of the received I-PDU.

*Description* Called after an I-PDU has been received via the TP API, the result indicates whe-

<span id="page-113-0"></span>**Caveats of Com\_TpRxIndication:** This function might be called in interrupt context.

result Result of the reception.

ther the transmission was successful or not.

*Parameters (in)*

*(inout)* None

*(out)* None

*Return value* None

*Available via* Com.h

⌋(SRS\_Com\_02095)

**[SWS\_Com\_00124]**⌈

*Service ID [hex]* 0x40

*(inout)* None

*(out)* None

*Return value* None

*Available via* Com.h

⌋(SRS\_Com\_02044)

*Parameters (in)*

*Parameters* 

*Parameters* 

*Sync/Async* Synchronous

*Syntax*

**8.4.4 Com\_TxConfirmation**

*Service Name* Com\_TxConfirmation

)

void Com\_TxConfirmation ( PduIdType TxPduId, Std\_ReturnType result

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

PDU failed.

PDU, or the failure to transmit a PDU.

TxPduId ID of the PDU that has been transmitted.

result E\_OK: The PDU was transmitted. E\_NOT\_OK: Transmission of the

*Parameters* 

*Parameters* 

115 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

BufReq\_ReturnType Com\_StartOfReception (

**Caveats of Com\_TxConfirmation:** This function might be called in interrupt context,

id Identification of the transmitted I-PDU.

result Result of the transmission of the I-PDU.

*Description* This function is called after the I-PDU has been transmitted on its network, the result indicates whether the transmission was successful or not.

<span id="page-114-0"></span>e.g. from transmit interrupt.

**[SWS\_Com\_00725]**⌈

*[hex]* 0x48

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*(inout)* None

*(out)* None

*Return value* None

*Available via* Com.h

<span id="page-114-1"></span>⌋(SRS\_Com\_02095)

**[SWS\_Com\_00691]**⌈

*Service* 

*Syntax*

*Service ID* 

*[hex]* 0x46

**8.4.6 Com\_StartOfReception**

*Name* Com\_StartOfReception

)

PduIdType id,

 const PduInfoType\* info, PduLengthType TpSduLength, PduLengthType\* bufferSizePtr

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(in)*

**8.4.5 Com\_TpTxConfirmation**

)

*Service Name* Com\_TpTxConfirmation

PduIdType id,

void Com\_TpTxConfirmation (

Std\_ReturnType result

Pointer to a PduInfoType structure containing the payload data (without protocol information) and payload length of the first frame or single frame of a transport protocol I-PDU reception, and the MetaData related to this PDU. If neither first/single frame data nor MetaData are available, this

Available receive buffer in the receiving module. This parameter will be used to compute the Block Size (BS) in the transport protocol module.

BUFREQ\_OK: Connection has been accepted. bufferSizePtr indicates the available receive buffer; reception is continued. If no buffer of the requested size is available, a receive buffer size of 0 shall be indicated

BUFREQ\_E\_NOT\_OK: Connection has been rejected; reception is

BUFREQ\_E\_OVFL: No buffer of the required length can be provided;

aborted. bufferSizePtr remains unchanged.

**[SWS\_Com\_00654]** ⌈If ComRxPduId corresponds to a large I-PDU and TpSduLength is greater than the configured length of this I-PDU then the function

**[SWS\_Com\_00655]** ⌈If ComRxPduId corresponds to a dynamic length I-PDU and TpSduLength is greater than the configured maximum length of this I-PDU then the function Com\_StartOfReception shall return BUFREQ\_E\_OVFL.⌋

**[SWS\_Com\_00657]** ⌈If the internal AUTOSAR COM module's buffer is currently not locked and the parameter TpSduLength does not exceed the (maximum) expected length, the function Com\_StartOfReception shall write the complete size of the AU-TOSAR COM module's internal I-PDU buffer of the I-PDU with handle ComRxPduId

Com\_StartOfReception shall return BUFREQ\_E\_OVFL.⌋ (SRS\_Com\_02095)

to the position given by RxBufferSizePtr.⌋ (SRS\_Com\_02095)

case ComRxPduId refers to a stopped I-PDU.⌋ (SRS\_Com\_02095)

buffer size when invoked with TpSduLength equal to 0.

reception is aborted. bufferSizePtr remains unchanged.

This function is called at the start of receiving an N-SDU. The N-SDU might be fragmented into multiple N-PDUs (FF with one or more following CFs) or might consist of a single N-PDU (SF). The service shall provide the currently available maximum

116 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

**[SWS\_Com\_00721]** ⌈Com\_StartOfReception shall return BUFREQ\_E\_NOT\_OK, in

*Sync/Async* Synchronous

info

TpSdu

buffer SizePtr

BufReq\_- Return-Type

id Identification of the I-PDU.

by bufferSizePtr.

parameter is set to NULL\_PTR.

Length Total length of the N-SDU to be received.

*Reentrancy* Reentrant

*Parameters* 

*Parameters* 

*Parameters* 

*Return value*

*Description*

*Available via* Com.h

⌋(SRS\_Com\_02095)

(SRS\_Com\_02095)

*(out)*

*(inout)* None

*(in)*

117 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

**[SWS\_Com\_00818]** ⌈In case Com\_StartOfReception returnes BUFREQ\_E\_NOT\_- OK or BUFREQ\_E\_OVFL, the AUTOSAR COM module shall not expect a call to Com\_TpRxIndication and hence shall not lock its internal buffer.⌋ (SRS\_Com\_02095)

**[SWS\_Com\_00874]** ⌈In case Com\_StartOfReception is called with TpSduLength equal to 0, the AUTOSAR COM module shall return the configured (maximum) length

of this I-PDU via the bufferSizePtr.⌋ (SRS\_Com\_02095)

**8.4.7 Com\_CopyRxData**

*Name* Com\_CopyRxData

)

*Sync/Async* Synchronous

info

bufferSize

BufReq\_- Return-Type

red.

*Reentrancy* Reentrant

PduIdType id,

 const PduInfoType\* info, PduLengthType\* bufferSizePtr

**[SWS\_Com\_00692]**⌈

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Return value*

*Description*

*Available via* Com.h

⌋(SRS\_Com\_02095)

*(out)*

*(inout)* None

*(in)*

*[hex]* 0x44

<span id="page-116-0"></span>A TpSduLength equal to 0 indicates an unknown message length.

BufReq\_ReturnType Com\_CopyRxData (

id Identification of the received I-PDU.

the SduDataPtr may be a NULL\_PTR.

Ptr Available receive buffer after data has been copied.

BUFREQ\_OK: Data copied successfully

Provides the source buffer (SduDataPtr) and the number of bytes to be copied (SduLength). An SduLength of 0 can be used to query the current amount of available buffer in the upper layer module. In this case,

BUFREQ\_E\_NOT\_OK: Data was not copied because an error occur-

This function is called to provide the received data of an I-PDU segment (N-PDU) to the upper layer. Each call to this function provides the next part of the I-PDU data. The size of the remaining buffer is written to the position indicated by bufferSizePtr.

118 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

bytes from the current data copy position.

**Caveats of Com\_CopyRxData:** This function might be called in interrupt context.

**[SWS\_Com\_00782]** ⌈Com\_CopyRxData shall copy no data and return BU-FREQ\_E\_NOT\_OK in case the given PduId refers to a stopped I-PDU.⌋

Therefore, data consistency must be ensured.

BufReq\_ReturnType Com\_CopyTxData (

id Identification of the transmitted I-PDU.

the SduDataPtr may be a NULL\_PTR.

data after transmission problems.

element.

Provides the destination buffer (SduDataPtr) and the number of bytes to be copied (SduLength). If not enough transmit data is available, no data is copied by the upper layer module and BUFREQ\_E\_BUSY is returned. The lower layer module may retry the call. An SduLength of 0 can be used to indicate state changes in the retry parameter or to query the current amount of available data in the upper layer module. In this case,

This parameter is used to acknowledge transmitted data or to retransmit

If the retry parameter is a NULL\_PTR, it indicates that the transmit data can be removed from the buffer immediately after it has been copied. Otherwise, the retry parameter must point to a valid RetryInfoType

If TpDataState indicates TP\_CONFPENDING, the previously copied data must remain in the TP buffer to be available for error recovery. TP\_ DATACONF indicates that all data that has been copied before this call is confirmed and can be removed from the TP buffer. Data copied by this API call is excluded and will be confirmed later. TP\_DATARETRY indicates that this API call shall copy previously copied data in order to recover from an error. In this case TxTpDataCnt specifies the offset in

Indicates the remaining number of bytes that are available in the upper layer module's Tx buffer. availableDataPtr can be used by TP modules

<span id="page-117-0"></span>(SRS\_Com\_00218)

**[SWS\_Com\_00693]**⌈

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(out)*

*(inout)* None

*(in)*

*[hex]* 0x43

**8.4.8 Com\_CopyTxData**

*Name* Com\_CopyTxData

)

*Sync/Async* Synchronous

info

retry

available DataPtr

*Reentrancy* Reentrant

PduIdType id,

 const PduInfoType\* info, const RetryInfoType\* retry, PduLengthType\* availableDataPtr

that support dynamic payload lengths (e.g. FrIsoTp) to determine the

BUFREQ\_OK: Data has been copied to the transmit buffer completely

BUFREQ\_E\_NOT\_OK: Data has not been copied. Request failed.

This function is called to acquire the transmit data of an I-PDU segment (N-PDU). Each call to this function provides the next part of the I-PDU data unless retry->Tp DataState is TP\_DATARETRY. In this case the function restarts to copy the data beginning at the offset from the current position indicated by retry->TxTpDataCnt. The size of the remaining data is written to the position indicated by availableDataPtr.

BUFREQ\_E\_BUSY: Request could not be fulfilled, because the required amount of Tx data is not available. The lower layer module may retry

size of the following CFs.

this call later on. No data has been copied.

**Caveats of Com\_CopyTxData:** This function might be called in interrupt context.

**[SWS\_Com\_00783]** ⌈Com\_CopyTxData shall copy no data and return BU-FREQ\_E\_NOT\_OK in case the given PduId refers to a stopped I-PDU.⌋

as requested.

*Return va-*

*Description*

*Available* 

*via* Com.h

⌋(SRS\_Com\_02095)

<span id="page-118-0"></span>(SRS\_Com\_00218)

**[SWS\_Com\_00398]**⌈

*[hex]* 0x18

*(in)* None

*(inout)* None

*(out)* None

*Sync/Async* Synchronous

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

**8.5 Scheduled Functions**

<span id="page-118-1"></span>**8.5.1 Com\_MainFunctionRx**

*Service Name* Com\_MainFunctionRx

 void )

void Com\_MainFunctionRx (

BufReq\_- Return-Type

*lue*

119 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

*Reentrancy* Reentrant for different instances. Non reentrant for the same instance.

This function performs the processing of the AUTOSAR COM module's receive processing that are not directly handled within the COM's functions invoked by the

Per configured ComMainFunctionRx instance one Com\_MainFunctionRx\_<short Name> shall be implemented. Hereby <shortName> is the short name of the Com

MainFunctionRx configuration container in the ECU configuration.

**[SWS\_Com\_00664]** ⌈A call to Com\_MainFunctionRx shall simply return if the AU-TOSAR COM module was not previously initialized with a call to Com\_Init.⌋

PDU-R, for example Com\_RxIndication.

<span id="page-119-0"></span>Configuration of Com\_MainFunctionRx: see ECUC\_Com\_00186.

*Reentrancy* Reentrant for different instances. Non reentrant for the same instance.

RTE, for example Com\_SendSignal.

void Com\_MainFunctionTx (

120 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

MainFunctionTx configuration container in the ECU configuration.

This function performs the processing of the AUTOSAR COM module's transmission activities that are not directly handled within the COM's function invoked by the

Per configured ComMainFunctionTx instance one Com\_MainFunctionTx\_<short Name> shall be implemented. Hereby <shortName> is the short name of the Com

*Return value* None

*Available via* SchM\_Com.h

**8.5.2 Com\_MainFunctionTx**

*Service Name* Com\_MainFunctionTx

 void )

(SRS\_BSW\_00425)

**[SWS\_Com\_00399]**⌈

*[hex]* 0x19

*(in)* None

*(inout)* None

*(out)* None

*Return value* None

*Available via* SchM\_Com.h

*Sync/Async* Synchronous

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

⌋(SRS\_BSW\_00425, SRS\_BSW\_00432)

*Description*

121 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

The time between two consecutive calls (perhaps the related task/thread cy-

**[SWS\_Com\_00666]** ⌈A call to Com\_MainFunctionRouteSignals shall simply return if the AUTOSAR COM module was not previously initialized with a call to Com\_Init.⌋

Calls the signal gateway part of the AUTOSAR COM module to forward received

Per configured ComMainFunctionRouteSignals instance one Com\_MainFunction RouteSignals\_<shortName> shall be implemented. Hereby <shortName> is the short name of the ComMainFunctionRouteSignals configuration container in the

⌋(SRS\_BSW\_00425, SRS\_BSW\_00432)

<span id="page-120-0"></span>**Configuration:** see ECUC\_Com\_00186.

**8.5.3 Com\_MainFunctionRouteSignals**

 void )

Com\_MainFunctionRouteSignals

void Com\_MainFunctionRouteSignals (

*Reentrancy* Reentrant for different instances. Non reentrant for the same instance.

(SRS\_BSW\_00425)

**[SWS\_Com\_00400]**⌈

*Service Na-*

*me*

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

*[hex]* 0x1a

*(in)* None

*(inout)* None

*(out)* None

*Return value* None

*Available via* SchM\_Com.h

(SRS\_BSW\_00425)

signals to be routed.

ECU configuration.

**Caveats of Com\_MainFunctionRouteSignals:**

cle) affects directly the signal gateway latency.

⌋(SRS\_BSW\_00425, SRS\_BSW\_00432)

*Sync/Async* Synchronous

**[SWS\_Com\_00665]** ⌈A call to Com\_MainFunctionTx shall simply return if the AUTOSAR COM module was not previously initialized with a call to Com\_Init.⌋

The insertion of this call is necessary for decoupling receive interrupts and

Normally a cyclic task/ thread to call this function is configured. The cycle of

This chapter defines all interfaces, which are required to fulfill the core functionality of

This chapter defines all interfaces that are required to fulfill an optional functionality of

RuntimeError Det.h Service to report runtime errors. If a callout has been configured then this callout shall be called.

The associated configuration parameter for API function Det\_ReportError is

The API function PduR\_ComCancelTransmit must be included if at least one I-PDU has configured ComIPduCancellationSupport to TRUE, see [ECUC\\_Com\\_00709.](#page-151-2)

lower layer communication module.

Requests cancellation of an ongoing transmission of a PDU in a

this task/thread directly affects the latency of the signal gateway.

PduR\_ComTransmit PduR\_Com.h Requests transmission of a PDU.

signal gateway tasks.

<span id="page-121-0"></span>**8.6 Expected Interfaces**

<span id="page-121-1"></span>**8.6.1 Mandatory Interfaces**

*API Function Header File Description*

*File Description*

PduR\_ Com.h

ComConfigurationUseDet [\(ECUC\\_Com\\_00141\)](#page-138-0).

Det\_ReportError Det.h Service to report development errors.

the module.

the module.

Det\_Report-

Transmit

PduR\_ComCancel-

⌋(SRS\_BSW\_00384)

**[SWS\_Com\_00669]**⌈

<span id="page-121-2"></span>⌋(SRS\_BSW\_00384)

**[SWS\_Com\_00670]**⌈

**8.6.2 Optional Interfaces**

*API Function Header* 

122 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

123 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

<span id="page-122-0"></span>**8.6.3 Configurable Interfaces**

**[SWS\_Com\_00468]**⌈

*Syntax*

*Service Name* Com\_CbkTxAck

*Sync/Async* Synchronous

*Reentrancy* don't care

*Parameters (in)* None

*(inout)* None

*(out)* None

*Return value* None

*Available via* configurable

⌋(SRS\_BSW\_00359, SRS\_BSW\_00360)

Rte\_COMCbkTAck\_<sg> respectively.

void Com\_CbkTxErr (

*Parameters* 

*Parameters* 

signal groups.

[\(ECUC\\_Com\\_00498\)](#page-167-1).

**[SWS\_Com\_00491]**⌈

*Syntax*

*Service Name* Com\_CbkTxErr

*Sync/Async* Synchronous

 void )

 void )

<span id="page-122-1"></span>**8.6.3.1 Callback/ Notification Functions**

service routines as well as for tasks apply.

void Com\_CbkTxAck (

**Caveats of configurable interfaces:** A callback routine runs either on interrupt level or on task level. Thus, the OS restrictions of usage of system functions for interrupt

*Description* This callback represents notification class 2 of [17]. It is called immediately after successful transmission of the I-PDU containing the message.

Com\_CbkTxAck is called on sender side only. It can be configured for signals and

Com\_CbkTxAck corresponds to Rte\_COMCbkTAck\_<sn> or

The callback function name must be configured by ComNotification

124 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

This callback corresponds to notification class 4 of [17]. It is called immediately after a message transmission error has been detected by the deadline monitoring

*Description* This callback corresponds to notification class 4 of [17]. It is called in case the

Com\_CbkTxErr is called on sender side only. This callback function corresponds to

The callback function name must be configured by ComErrorNotification

Rte\_COMCbkTErr\_<sn> or Rte\_COMCbkTErr\_<sg> respectively.

transmission is not possible because the corresponding I-PDU group is stopped.

*Reentrancy* don't care

*(in)* None

*(inout)* None

*(out)* None

*Return value* None

*Available via* configurable

[\(ECUC\\_Com\\_00499\)](#page-165-1).

**[SWS\_Com\_00554]**⌈

*Syntax*

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

*Service Name* Com\_CbkTxTOut

*Sync/Async* Synchronous

*Reentrancy* don't care

*(in)* None

*(inout)* None

*(out)* None

*Return value* None

*Available via* configurable

 void )

mechanism.

⌋(SRS\_BSW\_00359, SRS\_BSW\_00360)

⌋(SRS\_BSW\_00359, SRS\_BSW\_00360)

void Com\_CbkTxTOut (

*Parameters* 

*Parameters* 

*Parameters* 

125 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

Com\_CbkTxTOut is called on sender side only. It can be configured for signals and

This callback function corresponds to Rte\_COMCbkTxTOut\_<sn> or Rte\_COMCbk-

The callback function name must be configured by ComTimeoutNotification

*Description* This callback represents notification class 1 of [17]. It is called immediately after the message has been stored in the receiving message object.

Com\_CbkRxAck is called on receiver side only. It can be configured for signals and

Com\_CbkRxAck corresponds to Rte\_COMCbk\_<sn> or Rte\_COMCbk\_<sg> respec-

The callback function name must be configured by ComNotification

signal groups.

TxTOut\_<sg> respectively.

*Service Name* Com\_CbkRxAck

*Sync/Async* Synchronous

*Reentrancy* don't care

*Parameters (in)* None

*(inout)* None

*(out)* None

*Return value* None

*Available via* configurable

⌋(SRS\_BSW\_00359, SRS\_BSW\_00360)

*Parameters* 

*Parameters* 

signal groups.

[\(ECUC\\_Com\\_00498\)](#page-167-1).

**[SWS\_Com\_00556]**⌈

*Service Name* Com\_CbkRxTOut

*Sync/Async* Synchronous

 void )

void Com\_CbkRxTOut (

tively.

*Syntax*

 void )

void Com\_CbkRxAck (

[\(ECUC\\_Com\\_00552\)](#page-171-1).

**[SWS\_Com\_00555]**⌈

*Syntax*

126 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

*Description* This callback function corresponds to SWS\_Com\_00680. It is called after recepti-

on of an invalid signal or signal group respectively.

This callback corresponds to notification class 3 of [17]. It is called immediately after a message reception error has been detected by the deadline monitoring

Com\_CbkRxTOut is called on receiver side only. It can be configured for signals and

This callback function corresponds to Rte\_COMCbkRxTOut\_<sn> or Rte\_COM-

The callback function name must be configured by ComTimeoutNotification (see

*Reentrancy* don't care

*(in)* None

*(inout)* None

*(out)* None

*Return value* None

*Available via* configurable

CbkRxTOut\_<sg> respectively.

[ECUC\\_Com\\_00552\)](#page-171-1).

**[SWS\_Com\_00536]**⌈

*Syntax*

*Service Name* Com\_CbkInv

*Sync/Async* Synchronous

*Reentrancy* don't care

*Parameters (in)* None

*(inout)* None

*(out)* None

*Return value* None

*Available via* configurable

*Parameters* 

*Parameters* 

 void )

void Com\_CbkInv (

mechanism.

⌋(SRS\_BSW\_00359, SRS\_BSW\_00360)

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

signal groups.

127 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

⌋(SRS\_BSW\_00359, SRS\_BSW\_00360, SRS\_Com\_02079)

signals) and Rte\_COMCbkInv\_<sg> respectively.

void Com\_CbkCounterErr ( PduIdType ComPduId, uint8 ExpectedCounter, uint8 ReceivedCounter

signals and signal groups.

[\(ECUC\\_Com\\_00315\)](#page-166-0).

**[SWS\_Com\_00726]**⌈

*Syntax*

*Service Name* Com\_CbkCounterErr

)

*Sync/Async* Synchronous

*Reentrancy* don' t care

*Parameters (in)*

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* None

⌋(SRS\_Com\_02102)

*Available via* configurable

Notification [\(ECUC\\_Com\\_00003\)](#page-155-2).

*Service Name* Com\_CbkTxPrep (draft)

*Syntax* void Com\_CbkTxPrep ( void

**[SWS\_Com\_91013]**{DRAFT} ⌈

Com\_CbkInv is called on receiver side only. It can be configured for signals, group

This callback function corresponds to Rte\_COMCbkInv\_<sn> (for signals and group

The callback function name must be configured by ComInvalidNotification

ComPduId Id of the I-PDU for that a counter mismatch was detected

ExpectedCounter The expected counter value

ReceivedCounter The received counter value

*Description* This function is called immediately, if the AUTOSAR COM module receives an I-

Com\_CbkCounterErr is called on receiver side only. It can be configured per I-PDU counter. The callback function name must be configured by ComIPduCounterError-

PDU counter that differs from the expected one.

128 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

This callback function indicates that the signals/signal groups of a dedicated Com\_

MainFunctionTx instance will now be prepared for transmission.

Com\_CbkTxPrep is called on sender side only. It can be configured per

As stated in [SWS\\_Com\\_00013](#page-27-4) *Network-order message callout* and *CPU-order message callout* are not supported by the AUTOSAR COM module. The only callout method supported by the AUTOSAR COM module therefore is the I-PDU callout. The AUTOSAR COM module supports I-PDU callouts on sender and on receiver side.

As specified in [\[17\],](#page-13-2) if the I-PDU callout returns false the I-PDU will not be processed

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

any further.

*Syntax*

**[SWS\_Com\_00700]**⌈

*Service ID [hex]* 0x2A

*Sync/Async* Synchronous

*Reentrancy* don't care

⌋()

*(in)* None

*(inout)* None

*(out)* None

*Return value* None

*Available via* configurable

Com\_MainFunctionTx instance.

**8.6.3.2 I-PDU Callout Functions**

*Service Name* Com\_RxIpduCallout

)

**Tags:**atp.Status=draft

Com\_CbkTxPrep corresponds to Rte\_COMCbkTAck\_<mn>.

boolean Com\_RxIpduCallout (

const PduInfoType\* PduInfoPtr

PduIdType PduId,

*Parameters (in)* PduId ID of the received I-PDU.

Contains the length (SduLength) of the received I-PDU and a pointer

to the data of the I-PDU (SduDataPtr).

false: I-PDU will not be processed any further

*Description* The I-PDU callout on receiver side can be configured to implement user-defined

The callout function name must be configured by ComIPduCallout

**[SWS\_Com\_00816]** ⌈The AUTOSAR COM module shall forward all data of the received I-PDU (i.e. the complete I-PDU as provided by the PduR) in the

129 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

*(inout)* PduInfoPtr Contains the length (SduLength) of the transmitted I-PDU and a pointer to the data of the I-PDU (SduDataPtr).

false: I-PDU will not be processed any further

The I-PDU callout on sender side can be configured for example to implement userdefined transmission filtering or user-defined pre-transmission-processing of the

PduInfo Ptr

*Return value* boolean true: I-PDU will be processed normal

receive filtering mechanisms.

boolean Com\_TxIpduCallout (

 PduIdType PduId, PduInfoType\* PduInfoPtr

*(in)* PduId ID of the transmitted I-PDU.

outgoing I-PDU.

*Return value* boolean true: I-PDU will be processed normal

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Available via* configurable

⌋(SRS\_Com\_02037)

[\(ECUC\\_Com\\_00387\)](#page-151-1).

**[SWS\_Com\_00346]**⌈

*[hex]* 0x29

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

*(out)* None

*Service Name* Com\_TxIpduCallout

)

*Sync/Async* Synchronous

*Reentrancy* don't care

Com\_RxIpduCallout.⌋ (SRS\_Com\_02037)

130 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

The callout function name must be configured either by ComIPduCallout [\(ECUC\\_Com\\_00387\)](#page-151-1) or by ComIPduTriggerTransmitCallout [\(ECUC\\_Com\\_00765\)](#page-153-1).

The AUTOSAR COM module implements no means to detect or prevent possible recursions that may occur when I-PDUs are triggered by actions within an I-PDU callout. It is solely in the responsibility of the implementer of an I-PDU callout and the system integrator that unwanted or endless chains of I-PDU callouts are avoided.

**[SWS\_Com\_00381]** ⌈The AUTOSAR COM module shall not support that other AU-TOSAR COM module's APIs than Com\_TriggerIPDUSend, Com\_TriggerIPDUSend-WithMetaData, Com\_SendSignal and Com\_SendSignalGroup can be called out of

**[SWS\_Com\_00766]** ⌈In case a ComIPduTriggerTransmitCallout is configured for an I-PDU and the I-PDU is started, the AUTOSAR COM module shall invoke this I-PDU callout within every execution of Com\_TriggerTransmit for this I-PDU.⌋

**[SWS\_Com\_00395]** ⌈When Com\_TriggerTransmit is called, the AUTOSAR COM module shall ignore the return value from the ComIPduTriggerTransmitCallout.⌋

<span id="page-129-0"></span>**[SWS\_Com\_00719]** ⌈In case a ComIPduCallout is configured for an I-PDU with ComIPduDirection configured to *SEND*, the AUTOSAR COM module shall invoke this I-PDU callout diretly before the I-PDU is transmitted via PduR\_ComTransmit.⌋

For TP I-PDUs, the I-PDU callout functions are handled similar to the I-PDU callout functions of normal I-PDUs and are supported both on transmitter and receiver side. Note that for example the requirement [SWS\\_Com\\_00719](#page-129-0) does not consider the con-

**[SWS\_Com\_00720]** ⌈When a large I-PDU is received successfully via the TP interface, the I-PDU callout shall take place within the invocation of

**[SWS\_Com\_00839]** ⌈When the I-PDU callout in context of Com\_TpRxIndication returns false, the I-PDU shall be considered as incorrectly received and therefore all included signals shall be treated exactly like invalidated signals. That is, the AU-TOSAR COM module shall execute all configured ComDataInvalidActions for all in-

*Available via* configurable

an I-PDU callout.⌋ (SRS\_Com\_02037)

⌋(SRS\_Com\_02037)

(SRS\_Com\_02037)

(SRS\_Com\_02037)

(SRS\_Com\_02037)

figured ComIPduType.

Com\_TpRxIndication.⌋ (SRS\_Com\_02095)

cluded signals and signal groups.⌋ (SRS\_Com\_02095)

131 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

<span id="page-130-0"></span>**9 Sequence Diagrams**

**Router**

and the PDU Router.

<span id="page-130-1"></span>A sequence diagram of the underlying communication stack can be found in [\[17\].](#page-13-2)

**9.1 Interface between the AUTOSAR COM Module and the PDU** 

The following chart shows the communication between the AUTOSAR COM module

«module» PduR

132 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

**Figure 6: Interactions between the AUTOSAR COM module and the PDU router**

PduR\_ComTransmit(Std\_ReturnType, PduIdType, const PduInfoType\*):

Com\_TxConfirmation(PduIdType, Std\_ReturnType)

E\_OK()

Com\_TxConfirmation(PduIdType, Std\_ReturnType)

Com\_TriggerTransmit(Std\_ReturnType, PduIdType, PduInfoType\*)

E\_OK()

PduR\_ComTransmit(Std\_ReturnType, PduIdType, const PduInfoType\*):

Com\_RxIndication(PduIdType, const PduInfoType\*)

«module» Com

seq Reception CAN, LIN, FlexRay

seq Transmission LIN, FlexRay

seq Transmission CAN

Std\_ReturnType

Internal processing()

Internal processing()

Internal processing()

Std\_ReturnType

Internal processing() AUTOSAR CP R19-11

internal processing()

internal processing()

133 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

**Figure 7: Confirmation handling between the PDU Router, the AUTOSAR COM module and** 

check flag()

set flag ()

Com\_TxConfirmation(PduIdType, Std\_ReturnType)

Com\_TxConfirmation(PduIdType, Std\_ReturnType)

<span id="page-132-0"></span>**9.2 Confirmation Handling between the PDU Router, the AUTOSAR** 

The following chart shows the confirmation handling with respect to the two different

«module» Com

**COM Module and the RTE**

«module» Rte

internal processing

internal processing

()

()

alt Unpacking [Unpack.Immediate]

[Unpack.Deferred]

alt check flag [flag set]

[flag not set]

()

()

internal processing

**the RTE**

internal processing

IPDU-processing modes. (See also Chapter [7.3.5.4.](#page-50-1))

Rte\_COMCbkTAck\_signalX()

Rte\_COMCbkTAck\_signalY()

Rte\_COMCbkTAck\_signalX()

Rte\_COMCbkTAck\_signalY()

AUTOSAR CP R19-11

«module» PduR

Com\_RxIndication(PduIdType, PduInfoType\*)

Com\_RxIndication(PduIdType, PduInfoType\*)

set flag, copy data

()

check flag ()

134 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

**Figure 8: Indication handling between the PDU Router, the AUTOSAR COM module and the** 

<span id="page-133-0"></span>**9.3 Indication Handling between the PDU Router, the AUTOSAR** 

The following chart shows the indication handling with respect to the two different

«module» Com

**COM Module and the RTE**

unpacking modes. (See also Chapter [7.3.5.4.](#page-50-1))

internal processing

Rte\_COMCbk\_signalY()

Rte\_COMCbk\_signalX()

internal processing

()

()

Rte\_COMCbk\_signalY()

Rte\_COMCbk\_signalX()

internal processing

internal processing

()

()

**RTE**

«module» Rte

alt Unpacking [Unpack.Immediate]

[Unpack.Deferred]

alt check flag [flag set]

[flag not set]

AUTOSAR CP R19-11

«module» PduR

135 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

<span id="page-134-0"></span>**10 Configuration Specification**

<span id="page-134-1"></span>**10.1Containers and Configuration Parameters**

ters shall be stored in an XML format.⌋ (SRS\_Com\_02040)

ings of the parameters are described in Chapter [7](#page-27-0) and Chapter [7.17.](#page-82-0)

The following chapters summarize all configuration parameters. The detailed mean-

**[SWS\_Com\_00006]** ⌈The configuration parameters are based on [\[18\].](#page-13-4) All parame-

136 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

<span id="page-135-1"></span>**Figure 9: The AUTOSAR COM module's Configuration Overview**

<span id="page-135-0"></span>**10.1.1 Configuration of the AUTOSAR COM Module**

ComDataMemSize: EcucIntegerParamDef lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

ComIPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

+subContainer

+parameter

ComMaxIPduCnt: EcucIntegerParamDef lowerMultiplicity = 0 upperMultiplicity = 1

ComTxIPdu: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

ComTxMode: EcucParamConfContainerDef

+subContainer

ComTxModeFalse: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

> ComGwSignalRef: EcucChoiceReferenceDef

+reference

+destination

+subContainer +subContainer

+subContainer

+subContainer

ComTxModeTrue: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

+destination

+subContainer

+subContainer

ComGwIPduRef: EcucReferenceDef

+reference

+reference

For an overview of the AUTOSAR COM module's configuration, see [Figure 9.](#page-135-1)

ComGroupSignal: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

ComSignalGroup: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

Com: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

ComFilter: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

ComSignal: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

ComConfig: EcucParamConfContainerDef

+container

+destination

AUTOSAR CP R19-11

ComGeneral: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

+container

ComIPduGroup: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

ComGwDestination: EcucChoiceContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

ComGwDestinationDescription: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

+choice

ComGwMapping: EcucParamConfContainerDef

+subContainer

ComGwSignal: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

+choice

+subContainer

lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

ComGwSource: EcucChoiceContainerDef

+choice

+subContainer

ComGwSourceDescription: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

+choice

+container

ComMainFunctionRx: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

+subContainer

137 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

Com: EcucModuleDef

+container

ComConfig: EcucParamConfContainerDef

ComGwMapping: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

*Supported Config Variants* VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

ComConfig 1 This container contains the configuration parameters and sub

AUTOSAR COM module.

ComGeneral 1 Contains the general configuration parameters of the

containers of the AUTOSAR COM module.

ComIPduGroup: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

*Module Description* Configuration of the AUTOSAR COM module.

*Container Name Multiplicity Scope / Dependency* 

+subContainer +subContainer

ComIPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

upperMultiplicity = 1 lowerMultiplicity = 0

ComSignal: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

<span id="page-136-0"></span>**10.1.2 Com**

ComSignalGroup: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

*Module Name Com*

*Post-Build Variant Support* true

*Included Containers* 

*SWS Item* **ECUC\_Com\_00540 :** 

+subContainer

AUTOSAR CP R19-11

ComGeneral: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

ComMainFunctionTx: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

ComMainFunctionRouteSignals: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

ComConfigurationUseDet: EcucBooleanParamDef lowerMultiplicity = 0 upperMultiplicity = 1

EcucBooleanParamDef

defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

ComUserCbkHeaderFile: EcucStringParamDef lowerMultiplicity = 0 upperMultiplicity = \* minLength = 1

defaultValue = true ComRetryFailedTransmitRequests:

+parameter

+parameter

+parameter

+parameter

ComEnableSignalGroupArrayApi: maxLength = 32

ComVersionInfoApi: EcucBooleanParamDef defaultValue = false

138 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

ComSupportedIPduGroups: EcucIntegerParamDef

> EcucBooleanParamDef defaultValue = false

ComMetaDataSupport: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

*Description* Contains the general configuration parameters of the module.

*Description* This parameter enables/disables the cancellation feature:

true: enabled false: disabled

*Multiplicity Configuration Pre-compile time* X All Variants

lowerMultiplicity = 0 upperMultiplicity = 1

ComCancellationSupport: EcucBooleanParamDef defaultValue = true lowerMultiplicity = 0 upperMultiplicity = 1

ComEnableMDTForCyclicTransmission: EcucBooleanParamDef

min = 0 max = 65535

+parameter

+parameter

+parameter

+parameter

*SWS Item* **ECUC\_Com\_00541 :** 

*SWS Item* **ECUC\_Com\_10000 :**  *Name* ComCancellationSupport

*Type* EcucBooleanParamDef

*Container Name* ComGeneral

*Parent Container* ComGeneral

*Parent Container* Com

*Multiplicity* 0..1

*Default value* true *Post-Build Variant Multiplicity* false *Post-Build Variant Value* false

*Configuration Parameters* 

+parameter

ComGeneral: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

<span id="page-137-0"></span>**10.1.3 ComGeneral**

+container

Com: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

If this parameter is configured COM\_DEV\_ERROR\_DETECT shall be set to ON as output of the configuration tool. (as input for the source code).

139 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

true: signal group array access APIs activated

(Com\_SendSignalGroupArray, Com\_ReceiveSignalGroupArray).

*Class Link time* --

*Scope / Dependency* scope: local

*Parent Container* ComGeneral

*Scope / Dependency* scope: local

*Parent Container* ComGeneral

*Multiplicity* 0..1

*Default value* true *Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Parent Container* ComGeneral

*SWS Item* **ECUC\_Com\_10002 :** 

*Name* ComEnableSignalGroupArrayApi

*SWS Item* **ECUC\_Com\_00788 :** 

*Type* EcucBooleanParamDef

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration* 

*Class* 

*Class* 

*SWS Item* **ECUC\_Com\_00141 :**  *Name* ComConfigurationUseDet

*Type* EcucBooleanParamDef

*Post-build time* --

<span id="page-138-0"></span>*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Enables globally for the whole Com module the minimum delay time

monitoring for cyclic and repeated transmissions

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Activate/Deactivate the signal group array access APIs

(ComTxModeMode=PERIODIC or ComTxModeMode=MIXED for the cyclic transmissions, ComTxModeNumberOfRepetitions > 0 for repeated

*Value Configuration Class Pre-compile time* X All Variants

*Description* The error hook shall contain code to call the Det.

*Value Configuration Class Pre-compile time* X All Variants

*Name* ComEnableMDTForCyclicTransmission

transmissions).

*Value Configuration Class Pre-compile time* X All Variants

false: signal group array access APIs deactivated

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* ComGeneral

*Multiplicity* 0..1

*Default value* false *Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Parent Container* ComGeneral

*Scope / Dependency* scope: local

*Parent Container* ComGeneral

*Multiplicity* 1

*SWS Item* **ECUC\_Com\_00710 :**  *Name* ComSupportedIPduGroups

*Type* EcucIntegerParamDef

*Multiplicity* 0..1

*Default value* false *Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration* 

*SWS Item* **ECUC\_Com\_00780 :** 

*Type* EcucBooleanParamDef

*Name* ComRetryFailedTransmitRequests

*Class* 

*Class* 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_Com\_10004 :**  *Name* ComMetaDataSupport

*Type* EcucBooleanParamDef

*Value Configuration Class Pre-compile time* X All Variants

true: enabled false: disabled

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* This parameter enables/disables the support of meta-data feature

including the API Com\_TriggerIPDUSendWithMetaData.

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* If this Parameter is set to true, retry of failed transmission requests is

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

<span id="page-139-0"></span>*Link time* -- *Post-build time* --

*Description* Defines the maximum number of supported I-PDU groups.

*Value Configuration Class Pre-compile time* X All Variants

enabled. If this Parameter is not present, the default value is assumed.

140 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

141 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

*Description* This container contains the configuration parameters and sub containers of

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*Parent Container* ComGeneral

*Scope / Dependency* scope: local

*Multiplicity* 1

*No Included Containers* 

<span id="page-140-0"></span>**10.1.4 ComConfig**

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Container Name* ComConfig

*Parent Container* Com

*SWS Item* **ECUC\_Com\_00438 :**  *Name* ComVersionInfoApi *Parent Container* ComGeneral

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_Com\_00337 :** 

*Multiplicity* 0..\*

*Default value* - *maxLength* 32 *minLength* 1 *regularExpression* -- *Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration* 

*Class* 

*SWS Item* **ECUC\_Com\_10001 :**  *Name* ComUserCbkHeaderFile

*Type* EcucStringParamDef

*Value Configuration Class Pre-compile time* X All Variants

the COM module.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Defines the header files for callback functions which shall be included by

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Activate/Deactivate the version information API (Com\_GetVersionInfo). True: version information API activated False: version information API deactivated

*Default value* -- *Post-Build Variant Value* false

142 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

ComIPdu 0..\* See ECUC\_Com\_00340, if there is no ComIpdu container

ComGwMapping 0..\* Each instance of this container defines one mapping of the

integrated Signal Gateway.

the AUTOSAR COM module.

18446744073709551615

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

18446744073709551615

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Maximum number of IPdus. This parameter is needed only in case of post-

*Description* Size of internal Com data in units of bytes (static memory allocation) -

implementation using static memory allocation.

memory required by post-build configuration must be smaller than this constant. This parameter is needed only in case of post-build loadable

*Pre-compile time* X VARIANT-PRE-COMPILE

build loadable implementation using static memory allocation.

*Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

included no IPDUs are defined. In this case no

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Configuration Parameters* 

*SWS Item* **ECUC\_Com\_00783 :**  *Name* ComDataMemSize

*Type* EcucIntegerParamDef

*Parent Container* ComConfig

*Multiplicity* 0..1

*Range* 0 ..

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Range* 0 ..

*Scope / Dependency* scope: local

*Container Name Multiplicity Scope / Dependency* 

*Included Containers* 

*Default value* -- *Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration* 

*SWS Item* **ECUC\_Com\_00782 :**  *Name* ComMaxIPduCnt *Parent Container* ComConfig

*Type* EcucIntegerParamDef

*Default value* -- *Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration* 

*Class* 

*Class* 

communication via the AUTOSAR COM module is possible.

See ECUC\_Com\_00341, if there is no ComIPduGroup container included then no IPDU group is defined. In this case no communication via the AUTOSAR COM module is

Each element of this container defines one instance of

Each element of this container defines one instance of

Each element of this container defines one instance of

Com\_MainFunctionRouteSignals.

included no single signals are defined.

container included no signal groups are defined.

possible.

**Tags:**

**Tags:**

**Tags:**

Com\_MainFunctionRx.

atp.Status=draft

**Tags:**

here. **Tags:**

atp.Status=draft

atp.Status=draft

atp.Status=draft

atp.Status=draft ComSignal 0..\* See ECUC\_Com\_00344, if there is no ComSignal container

ComSignalGroup 0..\* See ECUC\_Com\_00345, if there is no ComSignalGroup

Com\_MainFunctionRx.

Com\_MainFunctionTx.

Each element of this container defines one instance of

Com\_MainFunctionRx in seconds. This parameter may be used by the COM generator to transform the values of the reception related timing configuration parameters of the COM module to internal implementation specific counter or tick values. The COM module's internal timing handling

Com\_MainFunctionRx is scheduled according to the value configured

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* The period between successive calls to according instance of

is implementation specific.

0..\*

ComIPduGroup 0..\*

ComMainFunctionRx 0..\*

ComMainFunctionTx 0..\*

<span id="page-142-0"></span>**10.1.5 ComMainFunctionRx**

*Post-Build Variant Multiplicity* false *Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 1

*Description* 

*Class* 

*Parent Container* ComConfig

*SWS Item* **ECUC\_Com\_10011 :**  *Container Name* ComMainFunctionRx

*SWS Item* **ECUC\_Com\_10018 :**  *Name* ComMainRxTimeBase *Parent Container* ComMainFunctionRx

*Type* EcucFloatParamDef

ComMainFunctionRouteSignal

s

143 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

The COM module (generator) may rely on the fact that

144 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

The COM module (generator) may rely on the fact that

Each element of this container defines one instance of

Com\_MainFunctionTx in seconds. This parameter may be used by the COM generator to transform the values of the reception related timing configuration parameters of the COM module to internal implementation specific counter or tick values. The COM module's internal timing handling

Com\_MainFunctionTx is scheduled according to the value configured here.

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* The period between successive calls to according instance of

is implementation specific.

*Range* ]0 .. INF[

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Com\_10017 :**  *Name* ComMainRxPartitionRef *Parent Container* ComMainFunctionRx

*Value Configuration Class Pre-compile time* X All Variants

instance is assigned to.

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

Com\_MainFunctionTx.

atp.Status=draft

**Tags:**

**Tags:**

atp.Status=draft

**Tags:**

*Type* Reference to [ EcucPartition ]

*Link time* -- *Post-build time* --

*Description* Reference to EcucPartition, where the according Com\_MainFunction

*Link time* -- *Post-build time* --

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*No Included Containers* 

*Description* 

*Class* 

*Post-Build Variant Value* false

<span id="page-143-0"></span>**10.1.6 ComMainFunctionTx**

*Post-Build Variant Multiplicity* false *Multiplicity Configuration* 

*Configuration Parameters* 

*Parent Container* ComConfig

*SWS Item* **ECUC\_Com\_10014 :**  *Container Name* ComMainFunctionTx

*SWS Item* **ECUC\_Com\_10010 :**  *Name* ComMainTxTimeBase *Parent Container* ComMainFunctionTx

*Scope / Dependency* scope: local

145 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Multiplicity* 1

*No Included Containers* 

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Com\_10019 :**  *Name* ComMainTxPartitionRef *Parent Container* ComMainFunctionTx

*Class* 

*Range* ]0 .. INF[

*Scope / Dependency* scope: local

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_Com\_10020 :**  *Name* ComPreparationNotification *Parent Container* ComMainFunctionTx

*Type* EcucFunctionNameDef

*Value Configuration Class Pre-compile time* X All Variants

transmission.

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

instance is assigned to.

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

**Tags:**

*Type* Reference to [ EcucPartition ]

**Tags:**

*Link time* -- *Post-build time* --

*Description* This callback function indicates that the signals/signal groups to be sent

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Reference to EcucPartition, where the according Com\_MainFunction

*Link time* -- *Post-build time* --

via a dedicated Com\_MainFunctionTx instance will now be prepared for

If this parameter is omitted no notification shall take place.

146 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

<span id="page-145-0"></span>**10.1.7 ComMainFunctionRouteSignals**

*Parent Container* ComConfig

*Post-Build Variant Multiplicity* false *Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*No Included Containers* 

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Range* ]0 .. INF[

*Scope / Dependency* scope: local

*Description* 

*Class* 

*SWS Item* **ECUC\_Com\_10013 :** 

*SWS Item* **ECUC\_Com\_10016 :** 

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_Com\_10015 :** 

*Name* ComMainRouteSignalsPartitionRef *Parent Container* ComMainFunctionRouteSignals

**Tags:**

*Type* Reference to [ EcucPartition ]

*Name* ComMainRouteSignalsTimeBase *Parent Container* ComMainFunctionRouteSignals

*Container Name* ComMainFunctionRouteSignals

**Tags:**

atp.Status=draft

configured here.

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

instance is assigned to.

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* Reference to EcucPartition, where the according Com\_MainFunction

*Link time* -- *Post-build time* --

**Tags:**

Each element of this container defines one instance of

Com\_MainFunctionRouteSignals in seconds. This parameter may be used by the COM generator to transform the values of the reception related timing configuration parameters of the COM module to internal

implementation specific counter or tick values. The COM module's internal

Com\_MainFunctionRouteSignals is scheduled according to the value

*Pre-compile time* X All Variants

Com\_MainFunctionRouteSignals.

*Link time* -- *Post-build time* --

*Description* The period between successive calls to according instance of

timing handling is implementation specific.

The COM module (generator) may rely on the fact that

ONE\_EVERY\_N: EcucEnumerationLiteralDef

NEW\_IS\_WITHIN: EcucEnumerationLiteralDef

ComFilterPeriod: EcucIntegerParamDef

min = 2 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+literal

+literal

+literal

+literal

<span id="page-146-2"></span>This container contains the configuration parameters of the AUTOSAR

Note: On sender side the container is used to specify the transmission

NEW\_IS\_OUTSIDE: EcucEnumerationLiteralDef

MASKED\_NEW\_DIFFERS\_MASKED\_OLD: EcucEnumerationLiteralDef

ComFilterMask: EcucIntegerParamDef min = -2147483648 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

147 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

*Description* The range of values is specified in the [17] specification, chapter 2.2.2, Reception

ComFilter: EcucParamConfContainerDef

+parameter +parameter +parameter

ComFilterOffset: EcucIntegerParamDef

+subContainer

ComGroupSignal: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

min = 0 max = 4294967294 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

ComFilterMin: EcucIntegerParamDef min = -2147483648 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

> ComFilterAlgorithm: EcucEnumerationParamDef upperMultiplicity = 1 lowerMultiplicity = 1

+parameter

*Parent Container* ComGroupSignal, ComGwDestinationDescription, ComSignal

COM module's Filters.

mode conditions.

ALWAYS: EcucEnumerationLiteralDef

ComFilterMax: EcucIntegerParamDef min = -2147483648 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+literal

+literal

+literal

+literal

*SWS Item* **ECUC\_Com\_00339 :** 

upperMultiplicity = 1 lowerMultiplicity = 0

+subContainer

ComSignal: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

ComFilterX: EcucIntegerParamDef min = -2147483648 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

> NEVER: EcucEnumerationLiteralDef

MASKED\_NEW\_EQUALS\_X: EcucEnumerationLiteralDef

MASKED\_NEW\_DIFFERS\_X: EcucEnumerationLiteralDef

*Container Name* ComFilter

*SWS Item* **ECUC\_Com\_00146 :**  *Name* ComFilterAlgorithm

<span id="page-146-1"></span>Filtering.

<span id="page-146-0"></span>**10.1.8 ComFilter**

*Description* 

*Configuration Parameters* 

*Parent Container* ComFilter

*Multiplicity* 1

148 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

*Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-

*Description* The name of this attribute corresponds to the parameter name in the [17]

specification of Reception Filtering.

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_Com\_00235 :**  *Name* ComFilterMask *Parent Container* ComFilter

*Type* EcucIntegerParamDef *Range* -2147483648 ..

4294967295

*Post-Build Variant Value* false *Value Configura-*

*Scope / Depen-*

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Name* ComFilterMax *Parent Container* ComFilter

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration* 

*SWS Item* **ECUC\_Com\_00317 :** 

*Type* EcucIntegerParamDef *Range* -2147483648 ..

4294967295

*tion Class* 

*dency* 

*Class* 

*Class* 

*Range* ALWAYS --

MASKED\_NEW\_DIFFERS\_MASKED\_OLD -- MASKED\_NEW\_DIFFERS\_X -- MASKED\_NEW\_EQUALS\_X -- NEVER -- NEW\_IS\_OUTSIDE -- NEW\_IS\_WITHIN -- ONE\_EVERY\_N --

*Post-build time* --

specification of Reception Filtering.

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* The name of this attribute corresponds to the parameter name in the [17]

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME,

*Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

AUTOSAR CP R19-11

VARIANT-POST-BUILD

BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* The name of this attribute corresponds to the parameter name in the [17]

*Pre-compile time* X VARIANT-PRE-COMPILE

*Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

specification of Reception Filtering.

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* The name of this attribute corresponds to the parameter name in the [17]

specification of Reception Filtering. Range = 0..(ComFilterPeriod-1)

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

dependency: ECUC\_Com\_00312

*Scope / Dependency* scope: local

*Name* ComFilterMin *Parent Container* ComFilter

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Com\_00312 :** 

*SWS Item* **ECUC\_Com\_00313 :**  *Name* ComFilterOffset *Parent Container* ComFilter

*Type* EcucIntegerParamDef *Range* 0 .. 4294967294

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration* 

*Class* 

*Class* 

*SWS Item* **ECUC\_Com\_00318 :** 

*Type* EcucIntegerParamDef *Range* -2147483648 ..

4294967295

149 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

150 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

*Name* ComFilterPeriod *Parent Container* ComFilter

*Type* EcucIntegerParamDef *Range* 2 .. 4294967295

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Name* ComFilterX *Parent Container* ComFilter

*Scope / Dependency* scope: local

*No Included Containers* 

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration* 

*SWS Item* **ECUC\_Com\_00147 :** 

*Type* EcucIntegerParamDef *Range* -2147483648 ..

4294967295

*Class* 

*Class* 

*Description* This parameter defines the period of the ComFilterAlgorithm

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* The name of this attribute corresponds to the parameter name in the [17]

specification of Reception Filtering.

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

ONE\_EVERY\_N.

151 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

defaultValue = false ComMainFunctionRx:

+destination

+destination

+parameter

+parameter

ComIPduHandleId: EcucIntegerParamDef upperMultiplicity = 1 lowerMultiplicity = 0 symbolicNameValue = true

ComIPduSignalRef: EcucReferenceDef upperMultiplicity = \* lowerMultiplicity = 0

ComSignal: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

+subContainer

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+parameter

+reference

RECEIVE: EcucEnumerationLiteralDef

ComIPduType: EcucEnumerationParamDef

ComIPduTriggerTransmitCallout: EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = 1

> ComIPduCounterStartPosition: EcucIntegerParamDef max = 4294967295 min = 0

ComIPduCounterErrorNotification: EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = 1

> EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \* ComMainFunctionTx: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+literal

+literal

SEND: EcucEnumerationLiteralDef

ComIPduSignalProcessing: EcucEnumerationParamDef

ComIPduSignalGroupRef: EcucReferenceDef upperMultiplicity = \* lowerMultiplicity = 0

ComSignalGroup: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

min = 0 max = 65535

+destination

+literal

+literal

ComIPduGroupRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

+reference

+subContainer

+parameter

+parameter

+subContainer

+subContainer

+subContainer

+reference

ComIPduGroup: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

+reference

+parameter

ComIPduCallout: EcucFunctionNameDef upperMultiplicity = 1 lowerMultiplicity = 0

> ComPduIdRef: EcucReferenceDef

ComTxIPdu: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

ComIPduCounter: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

ComIPduCancellationSupport: EcucBooleanParamDef lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+reference

ComIPduMainFunctionRef: EcucChoiceReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

ComIPduReplication: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

+parameter

+parameter

ComIPduDirection: EcucEnumerationParamDef

ComIPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

ComConfig: EcucParamConfContainerDef AUTOSAR CP R19-11

DEFERRED: EcucEnumerationLiteralDef IMMEDIATE: EcucEnumerationLiteralDef

+literal

+literal

ComIPduCounterSize: EcucIntegerParamDef max = 8 min = 1

ComIPduCounterThreshold: EcucIntegerParamDef min = 0 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1 defaultValue = 0

NORMAL: EcucEnumerationLiteralDef

TP: EcucEnumerationLiteralDef

+parameter

+parameter

152 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

*Link time* --

*Description* Contains the configuration parameters of the AUTOSAR COM module's I-

*Description* This parameter defines the existence and the name of a callout function for

shall take place for the corresponding I-PDU.

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

<span id="page-151-2"></span>*Link time* -- *Post-build time* --

*Description* Defines for I-PDUs with ComIPduType NORMAL: If the underlying IF-

modul supports cancellation of transmit requests.

supports RX and TX cancellation of ongoing requests.

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

Defines for I-PDUs with ComIPduType TP: If the underlying TP-module

*Value Configuration Class Pre-compile time* X All Variants

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

<span id="page-151-1"></span>the corresponding I-PDU. If this parameter is omitted no I-PDU callout

<span id="page-151-0"></span>**10.1.9 ComIPdu**

*Class* 

*Class* 

*Class* 

*SWS Item* **ECUC\_Com\_00340 :** 

*SWS Item* **ECUC\_Com\_00387 :**  *Name* ComIPduCallout *Parent Container* ComIPdu

*Type* EcucFunctionNameDef

PDUs.

*Container Name* ComIPdu *Parent Container* ComConfig

*Post-Build Variant Multiplicity* true *Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Parent Container* ComIPdu

*Multiplicity* 0..1

*Default value* false *Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*SWS Item* **ECUC\_Com\_00709 :** 

*Type* EcucBooleanParamDef

*Name* ComIPduCancellationSupport

153 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

groups, shall be sent or received.

SEND --

*Post-build time* --

*Range* RECEIVE --

see ECUC\_Com\_00496

ComCancellationSupport is set to false

*Description* The direction defines if this I-PDU, and therefore the contributing signals and signal

*Description* The numerical value used as the ID of this I-PDU. The ComIPduHandleId

PDU-callout configured with ComIPduCallout and/or

ComIPduTriggerTransmitCallout.

*Link time* -- *Post-build time* --

<span id="page-152-0"></span>*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Pre-compile time* X All Variants

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_Com\_00493 :**  *Name* ComIPduDirection

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_Com\_00175 :** *Name* ComIPduHandleId

*Parent Container* ComIPdu

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration* 

*Range* 0 .. 65535

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_Com\_00119 :**  *Name* ComIPduSignalProcessing

*Parent Container* ComIPdu

*Multiplicity* 1

*Post-Build Variant Value* false *Value Configurati-*

*Scope / Depen-*

*on Class* 

*dency* 

*Class* 

*Post-build time* X VARIANT-POST-BUILD

dependency: This parameter shall not be set to true if

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME, VARIANT-

dependency: If configured to Sent also a ComTxIpdu container shall be included,

is required by the API calls Com\_RxIndication, Com\_TpRxIndication, Com\_StartOfReception and Com\_CopyRxData to receive I-PDUs from the PduR (ComIP-duDirection: Receive), as well as the PduId passed to an Rx-I-PDU-callout. For Tx-I-PDUs (ComIPduDirection: Send), this handle Id is used for the APIs calls Com\_TxConfirmation, Com\_TriggerTransmit, Com\_TriggerIPDUSend or Com\_TriggerIPDUSendWithMetaData, Com\_CopyTxData and Com\_TpTxConfirmation to transmit respectively confirm transmissions of I-PDUs, as well as the PduId passed to the Tx-I-

POST-BUILD

deferred for example to a cyclic task

performed in Com\_RxIndication/

Com\_TxConfirmation

154 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

*Parent Container* ComIPdu

*Type* EcucEnumerationParamDef

<span id="page-153-1"></span>scope: local

*SWS Item* **ECUC\_Com\_00765 :** 

*Type* EcucFunctionNameDef

*Parent Container* ComIPdu

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Com\_00761 :** 

*Type* EcucEnumerationParamDef

scope: local

*Name* ComIPduType *Parent Container* ComIPdu

*Multiplicity* 1

*Post-Build Variant Value* true *Value Configurati-*

*Scope / Depen-*

*on Class* 

*dency* 

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration* 

*Name* ComIPduTriggerTransmitCallout

*Multiplicity* 1

*Post-Build Variant Value* true *Value Configurati-*

*Scope / Depen-*

*on Class* 

*dency* 

*Class* 

*Description* For the definition of the two modes Immediate and Deferred.

*Range* DEFERRED signal indication / confirmations are

IMMEDIATE the signal indications / confirmations are

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Description* If there is a trigger transmit callout defined for this I-PDU this parameter contains the name of the callout function.

*Pre-compile time* X All Variants

*Description* Defines if this I-PDU is a normal I-PDU that can be sent unfragmented or if this is a

TP sent or received via TP

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Range* NORMAL sent or received via normal L-PDU

<span id="page-153-0"></span>large I-PDU that shall be sent via the Transport Protocol of the underlying bus.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

155 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*SWS Item* **ECUC\_Com\_00206 :**  *Name* ComIPduGroupRef

*Type* Reference to [ ComIPduGroup ]

*Description* Reference to the I-PDU groups this I-PDU belongs to.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

Mandatory, if multiple main functions of the relevant type are defined.

*Description* Reference to the Com\_MainFunctionRx/Com\_MainFunctionTx this I-PDU

*Pre-compile time* X All Variants

*Type* Choice reference to [ ComMainFunctionRx , ComMainFunctionTx ]

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* References to all signal groups contained in this I-Pdu

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Parent Container* ComIPdu

*Scope / Dependency* scope: local

*Parent Container* ComIPdu

*Multiplicity* 0..1

*Scope / Dependency* scope: local

*Parent Container* ComIPdu

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Com\_00518 :** 

*Multiplicity* 0..\*

*Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*SWS Item* **ECUC\_Com\_00519 :**  *Name* ComIPduSignalGroupRef

*Type* Reference to [ ComSignalGroup ]

*Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration* 

*SWS Item* **ECUC\_Com\_10012 :**  *Name* ComIPduMainFunctionRef

belongs to.

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

**Tags:**

*Multiplicity* 0..\*

*Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Class* 

*Class* 

*Class* 

156 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

*Description* This optional container contains the configuration parameters of PDU

*Name* ComIPduSignalRef

*Type* Reference to [ ComSignal ]

*Description* References to all signals contained in this I-PDU.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

IDs in the COM-Stack.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Reference to the "global" Pdu structure to allow harmonization of handle

ComIPduCounter 0..1 This optional container contains the configuration parameters of PDU Counter. ComIPduReplication 0..1 This optional container contains the information needed for each I-PDU replicated. ComTxIPdu 0..1 This container must be included if COM\_IPDU\_DIRECTION is configured to SEND.

**[SWS\_Com\_00497]** ⌈A ComTxIPdu container must be included if ComIPduDirection

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Parent Container* ComIPdu

*Scope / Dependency* scope: local

*Name* ComPduIdRef *Parent Container* ComIPdu

*Multiplicity* 1

*Scope / Dependency* 

*Included Containers* 

*Post-Build Variant Value* false

*SWS Item* **ECUC\_Com\_00711 :** 

*Type* Reference to [ Pdu ]

*Container Name Multiplicity Scope / Dependency* 

<span id="page-155-0"></span>is configured to SEND.⌋ (SRS\_BSW\_00167)

*SWS Item* **ECUC\_Com\_00592 :**  *Container Name* ComIPduCounter

*SWS Item* **ECUC\_Com\_00003 :** 

*Parent Container* ComIPduCounter

<span id="page-155-2"></span><span id="page-155-1"></span>Counter.

*Name* ComIPduCounterErrorNotification

**10.1.10 ComIPduCounter**

*Parent Container* ComIPdu

*Configuration Parameters* 

*Multiplicity* 0..\*

*Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Class* 

157 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

*Description* Name of Com\_CbkCounterErr callback function to be called. If this

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Link time* -- *Post-build time* --

*Description* Position of PDU counter expressed in bits from start position of data

byte like in little endian byte order.

*Link time* -- *Post-build time* --

place.

*Type* EcucFunctionNameDef

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Multiplicity* 1

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Range* 1 .. 8 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Com\_00593 :**  *Name* ComIPduCounterSize *Parent Container* ComIPduCounter

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_Com\_00594 :** 

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*Parent Container* ComIPduCounter

*Name* ComIPduCounterStartPosition

content

border.

*Value Configuration Class Pre-compile time* X All Variants

first

*Description* Size of PDU Counter expressed in bits

*Value Configuration Class Pre-compile time* X All Variants

*Class* 

parameter is omitted no I-PDU counter mismatch notification shall take

*Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

of I-PDU (SDU). Note that PDU counter is not allowed to cross a byte

The parameter ComIPduCounterStartPosition shall define the bit0 of the

158 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

*Description* This optional container contains the information needed for each I-PDU

*Description* The number of identical I-PDUs needed for successful voting.

*Link time* --

<span id="page-157-2"></span>*SWS Item* **ECUC\_Com\_00595 :**  *Name* ComIPduCounterThreshold

*Type* EcucIntegerParamDef

*Description* Threshold value of I-PDU counter algorithm, see ECUC\_Com\_00590.

*Pre-compile time* X All Variants

ComIPduReplicationQuorum: EcucIntegerParamDef

> ComIPduReplicaRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 2

min = 1 max = 3

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

+parameter

+reference

*Parent Container* ComIPduCounter

*Multiplicity* 0..1

*Class* 

*Range* 0 .. 255 *Default value* 0 *Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration* 

*Scope / Dependency* scope: local

<span id="page-157-0"></span>**10.1.11 ComIPduReplication**

*Parent Container* ComIPdu

*Configuration Parameters* 

*Multiplicity* 1

*Range* 1 .. 3 *Default value* -- *Post-Build Variant Value* false

*SWS Item* **ECUC\_Com\_00599 :**  *Container Name* ComIPduReplication

*SWS Item* **ECUC\_Com\_00600 :**  *Name* ComIPduReplicationQuorum

*Parent Container* ComIPduReplication

*Type* EcucIntegerParamDef

<span id="page-157-1"></span>replicated.

*Value Configuration Class Pre-compile time* X All Variants

*No Included Containers* 

ComIPduReplication: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

AUTOSAR CP R19-11

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

159 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

*Post-build time* --

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

<span id="page-158-0"></span>ComIPduReplicaRef + 1).

*Description* Reference to replicas PduR PDUs of this IPDU.

*Value Configuration Class Pre-compile time* X All Variants

dependency: This value must be less or equal to the multiplicity of (

*Scope / Dependency* scope: local

*Multiplicity* 1..2

*Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration* 

*No Included Containers* 

*Class* 

*SWS Item* **ECUC\_Com\_00601 :**  *Name* ComIPduReplicaRef *Parent Container* ComIPduReplication

*Type* Reference to [ Pdu ]

*Scope / Dependency* scope: ECU

160 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

parameters of the AUTOSAR COM module's I-PDUs.

*Description* This container contains additional transmission related configuration

ComIPduCancellationSupport: EcucBooleanParamDef

lowerMultiplicity = 0 upperMultiplicity = 1 defaultValue = false

ComMetaDataDefault: EcucStringParamDef lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+subContainer

+subContainer

+parameter

+parameter

ComTxIPduUnusedAreasDefault: EcucIntegerParamDef

> ComMinimumDelayTime: EcucFloatParamDef

ComTxModeFalse: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

ComTxModeTrue: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

ComTxIPduClearUpdateBit: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

max = 255 min = 0

min = 0 max = 3600 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

ComTxIPdu: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

ComIPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

<span id="page-159-0"></span>**10.1.12 ComTxIPdu**

*SWS Item* **ECUC\_Com\_00496 :** 

*Container Name* ComTxIPdu *Parent Container* ComIPdu

+subContainer

AUTOSAR CP R19-11

ComTxMode: EcucParamConfContainerDef

+subContainer

+literal

+literal

+literal

+subContainer

Confirmation: EcucEnumerationLiteralDef

Transmit: EcucEnumerationLiteralDef

TriggerTransmit: EcucEnumerationLiteralDef

161 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Configuration Parameters* 

*SWS Item* **ECUC\_Com\_10005 :**  *Name* ComMetaDataDefault

*Type* EcucStringParamDef

*Scope / Dependency* scope: ECU

*Parent Container* ComTxIPdu

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Class* 

*Range* [0 .. 3600]

*SWS Item* **ECUC\_Com\_00181 :**  *Name* ComMinimumDelayTime

*Type* EcucFloatParamDef

*Description* In case an I-PDU refers to a globally configured MetaDataType and no

in byte 2 and (highest address).

*Link time* -- *Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Defines the Minimum Delay Time (MDT) between successive

Com\_TriggerTransmit API.

this configured default meta data for sending.

*Pre-compile time* X All Variants

dependency: This parameter shall only be used in case

<span id="page-160-0"></span>match the globally configured MetaDataLength of this I-PDU.

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME

explicit meta data is given for a send request (e.g. by using

Com\_TriggerIPDUSendWithMetaData ), the AUTOSAR COM module uses

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

ComMetaDataSupport is enabled. The length of the default meta data shall

transmissions of this I-PDU in seconds. The MDT is independent of the possible different transmission modes. There is only one minimum delay time parameter for one I-PDU. The minimum delay timer is not reset by changing the transmission mode. Hence, it is not allowed to violate the minimum delay time by transmission mode changes. It is not possible to monitor the minimum delay time for I-PDUs that are requested using the

The configured string shall be interpreted as a decimal representation of the characters separated by blanks, e.g. "97 98 100" means a string "abd", where the char "a" is in byte 0(lowest address), "b" is in byte 1, and "d" is

*Parent Container* ComTxIPdu

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration* 

*Class* 

transmission of the I-PDU was confirmed. In case of Direct/N-Times transmission mode the update bits will be cleared with respect to the confirmation behaviour of

the invocation of PduR\_ComTransmit.

was fetched via Com\_TriggerTransmit.

SWS\_Com\_00305.

Transmit The update-bits are cleared directly after

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Description* The AUTOSAR COM module fills not used areas of an I-PDU with this byte

or update-bits were set.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

TriggerTransmit The update-bits are cleared after the I-PDU

pattern. This attribute is mandatory to avoid undefined behaviour. This byte-pattern will be repeated throughout the I-PDU before any init-values

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

the filtering state for this I-PDU evaluates to false.

The default is transmission mode None.

The referenced transmission mode object that is used when

*Post-build time* X VARIANT-POST-BUILD

*Description* Defines when the update-bits of signals or signal groups, contained in this I-PDU,

*Range* Confirmation The update-bits are cleared when the

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Com\_00576 :**  *Name* ComTxIPduClearUpdateBit

will be cleared.

*Type* EcucEnumerationParamDef

<span id="page-161-0"></span>scope: local

*SWS Item* **ECUC\_Com\_00017 :** 

*Type* EcucIntegerParamDef

*Parent Container* ComTxIPdu

*Multiplicity* 1

*Included Containers* 

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

ComTxModeFalse 0..1

*Name* ComTxIPduUnusedAreasDefault

*Container Name Multiplicity Scope / Dependency* 

*Parent Container* ComTxIPdu

*Multiplicity* 0..1

*Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration Class* 

*Value Configurati-*

*Scope / Depen-*

*on Class* 

*dency* 

162 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

ComTxModeTrue 0..1 The referenced transmission mode object that is used when

ComIPduGroupHandleId: EcucIntegerParamDef

symbolicNameValue = true

ComIPduGroupGroupRef: EcucReferenceDef

upperMultiplicity = \* lowerMultiplicity = 0

max = 65535 min = 0

the filtering state for this I-PDU evaluates to true.

+parameter

+reference

+destination

*Description* Contains the configuration parameters of the AUTOSAR COM module's I-

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

The ComIPduGroupHandleId is required by the API calls to start and stop

ComIPduGroup: EcucParamConfContainerDef

+subContainer

<span id="page-162-0"></span>**10.1.13 ComIPduGroup**

*Post-Build Variant Multiplicity* true *Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Range* 0 .. 65535

*Class* 

ComConfig: EcucParamConfContainerDef

lowerMultiplicity = 0 upperMultiplicity = \*

*SWS Item* **ECUC\_Com\_00341 :**  *Container Name* ComIPduGroup *Parent Container* ComConfig

*SWS Item* **ECUC\_Com\_00184 :**  *Name* ComIPduGroupHandleId

*Parent Container* ComIPduGroup

PDU groups.

*Description* The numerical value used as the ID of this I-PDU Group .

I-PDU Groups.

*Value Configuration Class Pre-compile time* X All Variants

163 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

Range: 0 .. (ComSupportedIPduGroups-1)

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

164 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

*Description* Contains the configuration parameters of the AUTOSAR COM module's

*Link time* -- *Post-build time* --

*Description* References to all I-PDU groups that includes this I-PDU group. If this

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

ComSignal: EcucParamConfContainerDef

+parameter +parameter

+parameter

ComFirstTimeout: EcucFloatParamDef upperMultiplicity = 1 lowerMultiplicity = 0 min = 0 max = 3600

ComSignalType: EcucEnumerationParamDef

+parameter

UINT64: EcucEnumerationLiteralDef SINT64: EcucEnumerationLiteralDef

UINT8\_DYN: EcucEnumerationLiteralDef

+literal

+literal

OPAQUE: EcucEnumerationLiteralDef

SINT32: EcucEnumerationLiteralDef

+literal

+literal +literal

FLOAT64: EcucEnumerationLiteralDef

+literal

NONE: EcucEnumerationLiteralDef

+literal

SINT8: EcucEnumerationLiteralDef SINT16: EcucEnumerationLiteralDef

+literal

UINT8\_N: EcucEnumerationLiteralDef

NOTIFY: EcucEnumerationLiteralDef

+literal

REPLACE: EcucEnumerationLiteralDef

+literal

reference is omitted this I-PDU group does not belong to another I-PDU

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

> ComNotification: EcucFunctionNameDef upperMultiplicity = 1 lowerMultiplicity = 0

+parameter

+parameter

ComRxDataTimeoutAction: EcucEnumerationParamDef upperMultiplicity = 1 lowerMultiplicity = 0

SUBSTITUTE: EcucEnumerationLiteralDef

+literal

ComErrorNotification: EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = 1

ComDataInvalidAction: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

ComInvalidNotification: EcucFunctionNameDef upperMultiplicity = 1 lowerMultiplicity = 0

+parameter

REPLACE: EcucEnumerationLiteralDef

+literal

*Scope / Dependency* scope: ECU

*Parent Container* ComIPduGroup

*Scope / Dependency* scope: local

ComHandleId: EcucIntegerParamDef min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1 symbolicNameValue = true

BOOLEAN: EcucEnumerationLiteralDef

+literal

LITTLE\_ENDIAN: EcucEnumerationLiteralDef

+literal

UINT16: EcucEnumerationLiteralDef UINT32: EcucEnumerationLiteralDef

+literal

FLOAT32: EcucEnumerationLiteralDef

+literal

+literal

ComSignalEndianness: EcucEnumerationParamDef

+literal

+parameter +parameter

ComTimeout: EcucFloatParamDef upperMultiplicity = 1 lowerMultiplicity = 0 min = 0 max = 3600

+parameter

+parameter

BIG\_ENDIAN: EcucEnumerationLiteralDef

+literal

UINT8: EcucEnumerationLiteralDef

signals.

+literal

+literal

*Multiplicity* 0..\*

*Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*No Included Containers* 

ComBitSize: EcucIntegerParamDef max = 64 min = 0 lowerMultiplicity = 0 upperMultiplicity = 1

TRIGGERED\_WITHOUT\_REPETITION: EcucEnumerationLiteralDef

+literal

+literal

<span id="page-163-0"></span>**10.1.14 ComSignal**

ComSignalInitValue: EcucStringParamDef lowerMultiplicity = 0 upperMultiplicity = 1 defaultValue = 0

ComTransferProperty: EcucEnumerationParamDef upperMultiplicity = 1 lowerMultiplicity = 0

TRIGGERED: EcucEnumerationLiteralDef PENDING: EcucEnumerationLiteralDef

+literal

TRIGGERED\_ON\_CHANGE\_WITHOUT\_REPETITION: EcucEnumerationLiteralDef

+literal

TRIGGERED\_ON\_CHANGE: EcucEnumerationLiteralDef

*SWS Item* **ECUC\_Com\_00344 :** 

*Container Name* ComSignal *Parent Container* ComConfig

+literal

ComTimeoutSubstitutionValue: EcucStringParamDef lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

lowerMultiplicity = 0 upperMultiplicity = \*

+parameter +parameter

ComBitPosition: EcucIntegerParamDef min = 0 max = 4294967295

+parameter

ComSignalLength: EcucIntegerParamDef max = 4294967295 min = 0 lowerMultiplicity = 0 upperMultiplicity = 1

*Class* 

*SWS Item* **ECUC\_Com\_00185 :**  *Name* ComIPduGroupGroupRef

group.

*Type* Reference to [ ComIPduGroup ]

AUTOSAR CP R19-11

System Template

ISignalToIPduMapping + packingByteOrder: ByteOrderEnum [0..1] + startPosition: Integer [0..1] + transferProperty: TransferPropertyEnum [0..1] + updateIndicationBitPosition: Integer [0..1]

*Identifiable*

ComSystemTemplateSystemSignalRef: EcucForeignReferenceDef destinationType = I-SIGNAL-TO-I-PDU-MAPPING lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

ComInitialValueOnly: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+reference

ComConfig: EcucParamConfContainerDef

ComFilter: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

+subContainer

ComSignalDataInvalidValue: EcucStringParamDef lowerMultiplicity = 0 upperMultiplicity = 1

ComTimeoutNotification: EcucFunctionNameDef upperMultiplicity = 1 lowerMultiplicity = 0

+parameter

ComUpdateBitPosition: EcucIntegerParamDef min = 0 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

the I-PDU and not in the shadow buffer. If the endianness conversion is configured to Opaque the parameter ComBitPosition shall define the bit0

the size shall be configured by ComSignalLength. For ComSignalTypes

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

<span id="page-164-0"></span>Relating to signal groups the action in case if one of the included signals is an

If Replace is used the ComSignalInitValue will be used for the replacement.

FLOAT64 the size is already defined by the signal type and therefore may

*Description* Starting position within the I-PDU. This parameter refers to the position in

of the first byte like in little endian byte order

*Description* Size in bits, for integer signal types. For ComSignalType UINT8\_N and

<span id="page-164-1"></span>*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

165 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

*Description* This parameter defines the action performed upon reception of an invalid signal.

*Post-Build Variant Multiplicity* true *Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Name* ComBitSize *Parent Container* ComSignal

*Multiplicity* 0..1

*Class* 

*Range* 0 .. 64 *Default value* -- *Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Com\_00314 :**  *Name* ComDataInvalidAction

invalid signal.

*Parent Container* ComSignal

*Multiplicity* 0..1

*SWS Item* **ECUC\_Com\_00259 :**  *Name* ComBitPosition *Parent Container* ComSignal

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*SWS Item* **ECUC\_Com\_00158 :** 

*Type* EcucIntegerParamDef

UINT8\_DYN

FLOAT32 and

be omitted.

*Class* 

166 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

*Type* EcucEnumerationParamDef

<span id="page-165-1"></span>scope: local

*SWS Item* **ECUC\_Com\_00499 :**  *Name* ComErrorNotification

*Type* EcucFunctionNameDef

called.

*Parent Container* ComSignal

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Multiplicity* true

*Range* [0 .. 3600]

*SWS Item* **ECUC\_Com\_00183 :**  *Name* ComFirstTimeout *Parent Container* ComSignal

*Type* EcucFloatParamDef

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration* 

*Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration Class* 

*Value Configurati-*

*Scope / Depen-*

*on Class* 

*dency* 

*Class* 

*Range* NOTIFY --

REPLACE Literal for DataInvalidAction

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME, VARIANT-

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME, VARIANT-

*Description* Only valid on sender side: Name of Com\_CbkTxErr callback function to be

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

<span id="page-165-0"></span>*Post-build time* --

*Description* Defines the length of the first deadline monitoring timeout period in

is configured by ECUC\_Com\_00263.

If this parameter is omitted no error notification shall take place.

*Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

seconds. This timeout is used immediately after start (or restart) of the deadline monitoring service. The timeout period of the successive periods

*Post-build time* --

*Post-build time* --

POST-BUILD

POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

This ID identifies signals and signal groups in the COM APIs using Com\_SignalIdType or Com\_SignalGroupIdType parameter respectively.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Description* This parameter defines that the respective signal's initial value shall be put

any API calls for this signal (group).

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

<span id="page-166-0"></span>*Post-build time* --

into the respective PDU but there will not be any update of the value through the RTE. Thus the Com implementation does not need to expect

*Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

167 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

*Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Name* ComHandleId *Parent Container* ComSignal

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration* 

*Range* 0 .. 65535

*Scope / Dependency* scope: ECU

*Parent Container* ComSignal

*Multiplicity* 0..1

*Default value* false *Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Parent Container* ComSignal

*SWS Item* **ECUC\_Com\_00315 :**  *Name* ComInvalidNotification

*SWS Item* **ECUC\_Com\_00811 :**  *Name* ComInitialValueOnly

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_Com\_00165 :** 

*Description* The numerical value used as the ID.

*Class* 

*Class* 

*Class* 

168 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

*Description* This parameter defines the action performed upon expiration of the reception

*Description* Only valid on receiver side: Name of Com\_CbkInv callback function to be

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

<span id="page-167-1"></span>*Post-build time* --

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* On sender side: Name of Com\_CbkTxAck callback function to be called.

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Com\_00412 :**  *Name* ComRxDataTimeoutAction

*Type* EcucEnumerationParamDef

<span id="page-167-0"></span>deadline monitoring timer.

*Parent Container* ComSignal

*Multiplicity* 0..1

*SWS Item* **ECUC\_Com\_00498 :**  *Name* ComNotification *Parent Container* ComSignal

*Type* EcucFunctionNameDef

*Class* 

*Class* 

*Type* EcucFunctionNameDef

an invalidated signal/ signal group. Only applicable if ComDataInvalidAction is configured to NOTIFY.

*Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

On receiver side: Name of Com\_CbkRxAck callback function to be called.

If this parameter is omitted no notification shall take place.

*Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

called. Name of the function which notifies the RTE about the reception of

169 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Range* NONE no replacement shall take place

*Post-build time* --

*Post-build time* --

*Description* Defines the data invalid value of the signal.

specification.

address).

0-sized dynamic signal.

scope: local

*SWS Item* **ECUC\_Com\_00391 :**  *Name* ComSignalDataInvalidValue

*Parent Container* ComSignal

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration* 

*Class* 

*Type* EcucStringParamDef

*Scope / Dependency* scope: local

*Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration Class* 

*Value Configurati-*

*Scope / Depen-*

*on Class* 

*dency* 

REPLACE signals shall be replaced by their

SUBSTITUTE signals shall be replaced by their

*Pre-compile time* X VARIANT-PRE-COMPILE

*Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-

BUILD

BUILD

<span id="page-168-0"></span>In case the ComSignalType is UINT8, UINT16, UINT32, UINT64, SINT8, SINT16, SINT32, SINT64 the string shall be interpreted as defined in the

In case the ComSignalType is FLOAT32, FLOAT64 the string shall be interpreted as defined in the chapter Float Type in the AUTOSAR EcuC

0(lowest address), "b" is in byte 1, and "d" is in byte 2 and (highest

*Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

In case the ComSignalType is BOOLEAN the string shall be interpreted as defined in the chapter Boolean Type in the AUTOSAR EcuC specification. In case the ComSignal is a UINT8\_N, UINT8\_DYN the string shall be interpreted as a decimal representation of the characters separated by blanks, e.g. "97 98 100" means a string "abd", where the char "a" is in byte

For the ComSignalType UINT8\_DYN the dynamic length shall be set to the number of configured characters. An empty string "" shall be interpreted as

chapter Integer Type in the AUTOSAR EcuC specification.

ComSignalInitValue

ComTimeoutSubstitutionValue

dependency: In case of UINT8\_N the length of

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

of length ComSignalLength with all bytes set to 0x00. In case of

chapter Integer Type in the AUTOSAR EcuC specification.

In case the ComSignalType is UINT8, UINT16, UINT32, UINT64, SINT8, SINT16, SINT32, SINT64 the string shall be interpreted as defined in the

In case the ComSignalType is FLOAT32, FLOAT64 the string shall be interpreted as defined in the chapter Float Type in the AUTOSAR EcuC

0(lowest address), "b" is in byte 1, and "d" is in byte 2 and (highest

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

In case the ComSignalType is BOOLEAN the string shall be interpreted as defined in the chapter Boolean Type in the AUTOSAR EcuC specification. In case the ComSignal is a UINT8\_N, UINT8\_DYN the string shall be interpreted as a decimal representation of the characters separated by blanks, e.g. "97 98 100" means a string "abd", where the char "a" is in byte

For the ComSignalType UINT8\_DYN the dynamic length shall be set to the number of configured characters. An empty string "" shall be interpreted as

*Description* Initial value for this signal. In case of UINT8\_N the default value is a string

UINT8\_DYN the initial size shall be 0.

*Description* Defines the endianness of the signal's network representation.

LITTLE\_ENDIAN -- OPAQUE --

*SWS Item* **ECUC\_Com\_00157 :**  *Name* ComSignalEndianness

*Type* EcucEnumerationParamDef

<span id="page-169-1"></span>scope: local

*SWS Item* **ECUC\_Com\_00170 :**  *Name* ComSignalInitValue

*Parent Container* ComSignal

*Multiplicity* 0..1

*Default value* 0 *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Class* 

*Type* EcucStringParamDef

*Range* BIG\_ENDIAN --

specification.

address).

0-sized dynamic signal.

*Parent Container* ComSignal

*Multiplicity* 1

*Post-Build Variant Value* true *Value Configurati-*

*Scope / Depen-*

*on Class* 

*dency* 

<span id="page-169-0"></span>ComSignalDataInvalidValue has to be the same as ComSignalLength.

170 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

dependency: In case of UINT8\_N the length of ComSignalInitValue has to

For ComSignalType UINT8\_N this parameter specifies the length n in bytes. For ComSignalType UINT8\_DYN it specifies the maximum length in

The supported maximum length is restricted by the used transportation system. For non TP-PDUs the maximum size of a PDU, and therefore also of any included signal, is limited by the concrete bus characteristic. For example, the limit is 8 bytes for CAN and LIN, 64 bytes for CAN FD and

bytes. For all other types this parameter shall be ignored.

*Pre-compile time* X VARIANT-PRE-COMPILE

This type could also be used to reserved appropriate storage in AUTOSAR COM.

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

<span id="page-170-1"></span>be the same as ComSignalLength.

254 for FlexRay.

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* The AUTOSAR type of the signal. Whether or not the signal is signed or unsigned

<span id="page-170-0"></span>can be found by examining the value of this attribute.

FLOAT32 -- FLOAT64 -- SINT16 -- SINT32 -- SINT64 -- SINT8 -- UINT16 -- UINT32 -- UINT64 -- UINT8 -- UINT8\_DYN -- UINT8\_N --

171 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Com\_00127 :**  *Name* ComSignalType *Parent Container* ComSignal

*Type* EcucEnumerationParamDef

*Range* BOOLEAN --

*Multiplicity* 1

*Post-Build Variant Value* false

*Class* 

*SWS Item* **ECUC\_Com\_00437 :**  *Name* ComSignalLength *Parent Container* ComSignal *Description* Description:

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME, VARIANT-

The period for the first timeout period can be configured separately by

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

<span id="page-171-1"></span>*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE

On receiver side: Name of Com\_CbkRxTOut callback function to be called.

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Post-build time* --

ECUC\_Com\_00183.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* On sender side: Name of Com\_CbkTxTOut callback function to be called.

*Description* Defines the length of the deadline monitoring timeout period in seconds.

<span id="page-171-0"></span>scope: local

*SWS Item* **ECUC\_Com\_00263 :** 

*Type* EcucFloatParamDef

*Name* ComTimeout *Parent Container* ComSignal

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Range* [0 .. 3600]

*Scope / Dependency* scope: local

*Parent Container* ComSignal

*Scope / Dependency* scope: local

*Parent Container* ComSignal

*SWS Item* **ECUC\_Com\_10006 :** 

*Name* ComTimeoutSubstitutionValue

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration* 

*SWS Item* **ECUC\_Com\_00552 :**  *Name* ComTimeoutNotification

*Type* EcucFunctionNameDef

172 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

*Description* The signal substitution value will be used in case of a timeout and

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Value Configurati-*

*Scope / Depen-*

*on Class* 

*dency* 

*Class* 

*Class* 

ComRxDataTimeoutAction is set to SUBSTITUTE. In case of UINT8\_N the default value is a string of length

ComSignalLength with all bytes set to 0x00.

interpreted as 0-sized dynamic signal.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Defines if a write access to this signal can trigger the transmission of the

mode of the corresponding I-PDU.

specification.

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Class* 

*ner* 

*Parent Contai-*

*Multiplicity* 0..1

*Type* EcucStringParamDef

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Com\_00232 :**  *Name* ComTransferProperty

ComSignal

*Type* EcucEnumerationParamDef

In case ofUINT8\_DYN the initial size shall be 0.

chapter Integer Type in the AUTOSAR EcuC specification.

In case the ComSignalType is UINT8, UINT16, UINT32, UINT64, SINT8, SINT16, SINT32, SINT64 the string shall be interpreted as defined in the

In case the ComSignalType is FLOAT32, FLOAT64 the string shall be interpreted as defined in the chapter Float Type in the AUTOSAR EcuC

In case the ComSignal is a UINT8\_N, UINT8\_DYN the string shall be interpreted as a decimal representation of the characters separated by blanks, e.g. "97 98 100" means a string "abd", where the char "a" is in byte

0(lowest address), "b" is in byte 1, and "d" is in byte 2 and (highest address). For the ComSignalType UINT8\_DYN the dynamic length shall be set to the number of configured characters. An empty string "" shall be

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

corresponding I-PDU. If the I-PDU is triggered, depends also on the transmission

TRIGGERED Depending on the

In case the ComSignalType is BOOLEAN the string shall be interpreted as defined in the chapter Boolean Type in the AUTOSAR EcuC specification.

173 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

*Range* PENDING A write access to this

AUTOSAR CP R19-11

signal never triggers the transmission of the corresponding I-PDU.

transmission mode, a write access to this signal can trigger the transmission of

value.

TRIGGERED\_ON\_CHANGE Depending on the

TRIGGERED\_ON\_CHANGE\_WITHOUT\_REPETITION Depending on the

TRIGGERED\_WITHOUT\_REPETITION Depending on the

*Pre-compile time* X VARIANT-PRE-

*Pre-compile time* X VARIANT-PRE-

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

<span id="page-173-0"></span>If this attribute is omitted then there is no update-bit. This setting must be

*Post-Build Variant Multiplicity* true *Post-Build Variant Value* true

*Value Configuration Class* 

*Scope / Depen-*

scope: local

*Parent Container* ComSignal

*Multiplicity* 0..1

*SWS Item* **ECUC\_Com\_00257 :**  *Name* ComUpdateBitPosition

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*Description* Bit position of update-bit inside I-PDU.

*Multiplicity Configuration* 

*Class* 

*dency* 

174 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

consistently on sender and on receiver side.

Range: 0..63 for CAN and LIN,

0..511 for CAN FD, 0..2031 for FlexRay, 0..4294967295 for TP. AUTOSAR CP R19-11

the corresponding I-PDU.

transmission mode, a write access to this signal can trigger the transmission of the corresponding I-PDU, but only in case the written value is different to the locally stored (last sent or initial value) in length or

transmission mode, a write access to this signal can trigger the transmission of the corresponding I-PDU just once without a

repetition, but only in case

transmission mode, a write access to this signal can trigger the transmission of the corresponding I-PDU just once without a

the written value is different to the locally stored (last sent or initial value) in length or value.

repetition.

COMPILE

COMPILE

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

ISignal (System Template) which this ComSignal (or ComGroupSignal)

This container contains the configuration parameters of the

ComErrorNotification: EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = 1

System Template

ISignalToIPduMapping + packingByteOrder: ByteOrderEnum [0..1] + startPosition: Integer [0..1] + transferProperty: TransferPropertyEnum [0..1] + updateIndicationBitPosition: Integer [0..1]

*Identifiable*

ComInitialValueOnly: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

ComInvalidNotification: EcucFunctionNameDef upperMultiplicity = 1 lowerMultiplicity = 0

+parameter

ComSystemTemplateSignalGroupRef: EcucForeignReferenceDef destinationType = I-SIGNAL-TO-I-PDU-MAPPING lowerMultiplicity = 0 upperMultiplicity = 1

+reference

Note: On sender side the container is used to specify the

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

AUTOSAR COM module's Filters.

REPLACE: EcucEnumerationLiteralDef

NOTIFY: EcucEnumerationLiteralDef

+literal

ComDataInvalidAction: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

+literal

+parameter

REPLACE: EcucEnumerationLiteralDef

ComRxDataTimeoutAction: EcucEnumerationParamDef upperMultiplicity = 1 lowerMultiplicity = 0

+parameter

+literal

ComTimeout: EcucFloatParamDef upperMultiplicity = 1 lowerMultiplicity = 0 min = 0 max = 3600

+parameter

NONE: EcucEnumerationLiteralDef

+literal

ComGroupSignal: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

ComSignalGroupArrayAccess: EcucBooleanParamDef lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

ComTimeoutNotification: EcucFunctionNameDef upperMultiplicity = 1 lowerMultiplicity = 0

+parameter

transmission mode conditions.

ComFirstTimeout: EcucFloatParamDef upperMultiplicity = 1 lowerMultiplicity = 0 min = 0 max = 3600

+parameter +parameter

+parameter

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Reference to the ISignalToIPduMapping that contains a reference to the

175 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

*Default value* -- *Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Parent Container* ComSignal

*Scope / Dependency* scope: ECU

ComFilter 0..1

lowerMultiplicity = 0 upperMultiplicity = \*

+parameter

<span id="page-174-1"></span>TRIGGERED\_ON\_CHANGE: EcucEnumerationLiteralDef

+literal

ComTransferProperty: EcucEnumerationParamDef

+parameter

+literal

<span id="page-174-0"></span>**10.1.15 ComSignalGroup**

+subContainer

TRIGGERED\_ON\_CHANGE\_WITHOUT\_REPETITION: EcucEnumerationLiteralDef

+literal

ComHandleId: EcucIntegerParamDef min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1 symbolicNameValue = true

PENDING: EcucEnumerationLiteralDef

*SWS Item* **ECUC\_Com\_00345 :** 

*Multiplicity* 0..1

*Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Included Containers* 

TRIGGERED: EcucEnumerationLiteralDef

+literal

upperMultiplicity = 1 lowerMultiplicity = 0

TRIGGERED\_WITHOUT\_REPETITION: EcucEnumerationLiteralDef

+literal

*SWS Item* **ECUC\_Com\_00002 :** 

*Name* ComSystemTemplateSystemSignalRef

represents.

*Container Name Multiplicity Scope / Dependency* 

ComConfig: EcucParamConfContainerDef ComSignalGroup: EcucParamConfContainerDef

+parameter

ComNotification: EcucFunctionNameDef upperMultiplicity = 1 lowerMultiplicity = 0

ComUpdateBitPosition: EcucIntegerParamDef min = 0 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

*Type* Foreign reference to [ I-SIGNAL-TO-I-PDU-MAPPING ]

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Class* 

*Class* 

176 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

*Post-build time* --

*Container Name* ComSignalGroup *Parent Container* ComConfig

*SWS Item* **ECUC\_Com\_00314 :**  *Name* ComDataInvalidAction *Parent Container* ComSignalGroup

invalid signal.

scope: local

*SWS Item* **ECUC\_Com\_00499 :**  *Name* ComErrorNotification *Parent Container* ComSignalGroup

*Type* EcucFunctionNameDef

called.

*Range* NOTIFY --

*Type* EcucEnumerationParamDef

*Post-Build Variant Multiplicity* true *Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 0..1

*Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration Class* 

*Value Configurati-*

*Scope / Depen-*

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration* 

*on Class* 

*dency* 

*Class* 

*Class* 

*Description* Contains the configuration parameters of the AUTOSAR COM module's

*Description* This parameter defines the action performed upon reception of an invalid signal.

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

Relating to signal groups the action in case if one of the included signals is an

If Replace is used the ComSignalInitValue will be used for the replacement.

REPLACE Literal for DataInvalidAction

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME, VARIANT-

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME, VARIANT-

*Description* Only valid on sender side: Name of Com\_CbkTxErr callback function to be

If this parameter is omitted no error notification shall take place.

*Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Post-build time* --

*Post-build time* --

POST-BUILD

POST-BUILD

signal groups.

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

seconds. This timeout is used immediately after start (or restart) of the deadline monitoring service. The timeout period of the successive periods

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

This ID identifies signals and signal groups in the COM APIs using Com\_SignalIdType or Com\_SignalGroupIdType parameter respectively.

177 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

any API calls for this signal (group).

*Description* This parameter defines that the respective signal's initial value shall be put

into the respective PDU but there will not be any update of the value through the RTE. Thus the Com implementation does not need to expect

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Defines the length of the first deadline monitoring timeout period in

is configured by ECUC\_Com\_00263.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Class* 

*Class* 

*Range* [0 .. 3600]

*Scope / Dependency* scope: local

*Name* ComHandleId *Parent Container* ComSignalGroup

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration* 

*Range* 0 .. 65535

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_Com\_00811 :**  *Name* ComInitialValueOnly *Parent Container* ComSignalGroup

*SWS Item* **ECUC\_Com\_00165 :** 

*Description* The numerical value used as the ID.

*SWS Item* **ECUC\_Com\_00183 :**  *Name* ComFirstTimeout *Parent Container* ComSignalGroup

*Type* EcucFloatParamDef

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Only valid on receiver side: Name of Com\_CbkInv callback function to be

an invalidated signal/ signal group. Only applicable if ComDataInvalidAction is configured to NOTIFY.

*Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

On receiver side: Name of Com\_CbkRxAck callback function to be called.

If this parameter is omitted no notification shall take place.

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

called. Name of the function which notifies the RTE about the reception of

178 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

*Description* On sender side: Name of Com\_CbkTxAck callback function to be called.

*Multiplicity* 0..1

*Default value* false *Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Multipli-*false

*SWS Item* **ECUC\_Com\_00498 :**  *Name* ComNotification *Parent Container* ComSignalGroup

*Type* EcucFunctionNameDef

*SWS Item* **ECUC\_Com\_00315 :**  *Name* ComInvalidNotification *Parent Container* ComSignalGroup

*Type* EcucFunctionNameDef

*Class* 

*Class* 

*Type* EcucBooleanParamDef

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* This parameter defines the action performed upon expiration of the reception

REPLACE signals shall be replaced by their

SUBSTITUTE signals shall be replaced by their

*Pre-compile time* X VARIANT-PRE-COMPILE

*Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-

BUILD

BUILD

*Range* NONE no replacement shall take place

*Post-build time* --

*Post-build time* --

ComSignalGroup.

*Value Configuration Class Pre-compile time* X All Variants

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

ComSignalInitValue

ComTimeoutSubstitutionValue

179 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Defines whether the uint8-array based access shall be used for this

*city* 

*Class* 

*Post-Build Variant Value* false *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Com\_00412 :**  *Name* ComRxDataTimeoutAction

*Type* EcucEnumerationParamDef

<span id="page-178-0"></span>scope: local

*SWS Item* **ECUC\_Com\_10003 :** 

*Type* EcucBooleanParamDef

*Parent Container* ComSignalGroup

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration* 

*Name* ComSignalGroupArrayAccess

deadline monitoring timer.

*Parent Container* ComSignalGroup

*Multiplicity* 0..1

*Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration Class* 

*Value Configurati-*

*Scope / Depen-*

*on Class* 

*dency* 

*Class* 

180 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

*Scope / Dependency* 

*SWS Item* **ECUC\_Com\_00263 :** 

*Type* EcucFloatParamDef

*Description* Defines the length of the deadline monitoring timeout period in seconds.

ECUC\_Com\_00183.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Defines if a write access to this signal can trigger the transmission of the

*Description* On sender side: Name of Com\_CbkTxTOut callback function to be called.

The period for the first timeout period can be configured separately by

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE

corresponding I-PDU. If the I-PDU is triggered, depends also on the transmission

On receiver side: Name of Com\_CbkRxTOut callback function to be called.

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Name* ComTimeout *Parent Container* ComSignalGroup

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Class* 

*Class* 

*Parent Contai-*

*Multiplicity* 0..1

*ner* 

*Range* [0 .. 3600]

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Com\_00232 :**  *Name* ComTransferProperty

ComSignalGroup

*Type* EcucEnumerationParamDef

mode of the corresponding I-PDU.

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration* 

*SWS Item* **ECUC\_Com\_00552 :**  *Name* ComTimeoutNotification *Parent Container* ComSignalGroup

*Type* EcucFunctionNameDef

value.

181 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

consistently on sender and on receiver side.

*Range* PENDING A write access to this

TRIGGERED Depending on the

TRIGGERED\_ON\_CHANGE Depending on the

TRIGGERED\_ON\_CHANGE\_WITHOUT\_REPETITION Depending on the

TRIGGERED\_WITHOUT\_REPETITION Depending on the

*Pre-compile time* X VARIANT-PRE-

*Pre-compile time* X VARIANT-PRE-

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

If this attribute is omitted then there is no update-bit. This setting must be

*Post-Build Variant Multiplicity* true *Post-Build Variant Value* true

*Value Configuration Class* 

*Scope / Depen-*

scope: local

*SWS Item* **ECUC\_Com\_00257 :**  *Name* ComUpdateBitPosition *Parent Container* ComSignalGroup

*Description* Bit position of update-bit inside I-PDU.

*Multiplicity Configuration* 

*Class* 

*dency* 

AUTOSAR CP R19-11

signal never triggers the transmission of the corresponding I-PDU.

transmission mode, a write access to this signal can trigger the transmission of the corresponding I-PDU.

transmission mode, a write access to this signal can trigger the transmission of the corresponding I-PDU, but only in case the written value is different to the locally stored (last sent or initial value) in length or

transmission mode, a write access to this signal can trigger the transmission of the corresponding I-PDU just once without a

repetition, but only in case

transmission mode, a write access to this signal can trigger the transmission of the corresponding I-PDU just once without a

the written value is different to the locally stored (last sent or initial value) in length or value.

repetition.

COMPILE

COMPILE

182 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

Range: 0..63 for CAN and LIN,

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Type* Foreign reference to [ I-SIGNAL-TO-I-PDU-MAPPING ]

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Reference to the ISignalToIPduMapping that contains a reference to the

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

ISignalGroup (SystemTemplate) which this ComSignalGroup represents.

signals. I.e. signals that are included within a signal group.

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

ComGroupSignal 0..\* This container contains the configuration parameters of group

0..511 for CAN FD, 0..2031 for FlexRay, 0..4294967295 for TP.

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Scope / Dependency* scope: ECU

*Multiplicity* 0..1

*Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Included Containers* 

*SWS Item* **ECUC\_Com\_00001 :** 

*Parent Container* ComSignalGroup

*Name* ComSystemTemplateSignalGroupRef

*Container Name Multiplicity Scope / Dependency* 

*Class* 

*Class* 

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

ComGroupSignal: EcucParamConfContainerDef

ComSignalLength: EcucIntegerParamDef max = 4294967295 min = 0 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

OPAQUE: EcucEnumerationLiteralDef

+literal

ComSignalDataInvalidValue: EcucStringParamDef lowerMultiplicity = 0 upperMultiplicity = 1

> BIG\_ENDIAN: EcucEnumerationLiteralDef

+literal

ComSignalEndianness: EcucEnumerationParamDef

+parameter

LITTLE\_ENDIAN: EcucEnumerationLiteralDef

+literal

ComTimeoutSubstitutionValue: EcucStringParamDef lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

ComFilter: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

+subContainer

lowerMultiplicity = 0 upperMultiplicity = \*

+parameter +parameter

ComSignalType: EcucEnumerationParamDef

+parameter

+literal +literal

+literal +literal

ComHandleId: EcucIntegerParamDef min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1 symbolicNameValue = true

UINT32: EcucEnumerationLiteralDef

<span id="page-182-0"></span>**10.1.16 ComGroupSignal**

UINT16: EcucEnumerationLiteralDef

*Post-Build Variant Multiplicity* true *Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Name* ComBitSize *Parent Container* ComGroupSignal

*Class* 

+subContainer

UINT8: EcucEnumerationLiteralDef

+literal

+literal

BOOLEAN: EcucEnumerationLiteralDef

> SINT16: EcucEnumerationLiteralDef

+literal

+literal

<span id="page-182-1"></span>SINT32: EcucEnumerationLiteralDef

*SWS Item* **ECUC\_Com\_00520 :**  *Container Name* ComGroupSignal *Parent Container* ComSignalGroup

*SWS Item* **ECUC\_Com\_00259 :**  *Name* ComBitPosition *Parent Container* ComGroupSignal

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*SWS Item* **ECUC\_Com\_00158 :** 

UINT8\_DYN

FLOAT32 and

UINT8\_N: EcucEnumerationLiteralDef

ComBitSize: EcucIntegerParamDef max = 64 min = 0 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

ComBitPosition: EcucIntegerParamDef min = 0 max = 4294967295

+parameter

ComTransferProperty: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

PENDING: EcucEnumerationLiteralDef

+literal

+parameter

TRIGGERED\_ON\_CHANGE: EcucEnumerationLiteralDef

*Description* This container contains the configuration parameters of group signals. I.e. signals that are included within a signal group.

*Description* Starting position within the I-PDU. This parameter refers to the position in

of the first byte like in little endian byte order

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

the I-PDU and not in the shadow buffer. If the endianness conversion is configured to Opaque the parameter ComBitPosition shall define the bit0

the size shall be configured by ComSignalLength. For ComSignalTypes

+literal

SINT8: EcucEnumerationLiteralDef

ComSignalInitValue: EcucStringParamDef lowerMultiplicity = 0 upperMultiplicity = 1 defaultValue = 0

ComSignalGroup: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

183 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

*Description* Size in bits, for integer signal types. For ComSignalType UINT8\_N and

AUTOSAR CP R19-11

System Template

ISignalToIPduMapping + packingByteOrder: ByteOrderEnum [0..1] + startPosition: Integer [0..1] + transferProperty: TransferPropertyEnum [0..1] + updateIndicationBitPosition: Integer [0..1]

*Identifiable*

ComSystemTemplateSystemSignalRef: EcucForeignReferenceDef destinationType = I-SIGNAL-TO-I-PDU-MAPPING

lowerMultiplicity = 0 upperMultiplicity = 1

+reference

FLOAT64 the size is already defined by the signal type and therefore may

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

This ID identifies signals and signal groups in the COM APIs using Com\_SignalIdType or Com\_SignalGroupIdType parameter respectively.

In case the ComSignalType is UINT8, UINT16, UINT32, UINT64, SINT8, SINT16, SINT32, SINT64 the string shall be interpreted as defined in the

In case the ComSignalType is FLOAT32, FLOAT64 the string shall be interpreted as defined in the chapter Float Type in the AUTOSAR EcuC

0(lowest address), "b" is in byte 1, and "d" is in byte 2 and (highest

In case the ComSignalType is BOOLEAN the string shall be interpreted as defined in the chapter Boolean Type in the AUTOSAR EcuC specification. In case the ComSignal is a UINT8\_N, UINT8\_DYN the string shall be interpreted as a decimal representation of the characters separated by blanks, e.g. "97 98 100" means a string "abd", where the char "a" is in byte

For the ComSignalType UINT8\_DYN the dynamic length shall be set to the number of configured characters. An empty string "" shall be interpreted as

chapter Integer Type in the AUTOSAR EcuC specification.

be omitted.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Description* Defines the data invalid value of the signal.

specification.

address).

*Pre-compile time* X All Variants

*Multiplicity* 0..1

*Class* 

*Class* 

*Range* 0 .. 64 *Default value* -- *Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Name* ComHandleId *Parent Container* ComGroupSignal

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration* 

*Range* 0 .. 65535

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_Com\_00391 :**  *Name* ComSignalDataInvalidValue

*Parent Container* ComGroupSignal

*SWS Item* **ECUC\_Com\_00165 :** 

*Description* The numerical value used as the ID.

*Type* EcucIntegerParamDef

184 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

185 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

*Description* Initial value for this signal. In case of UINT8\_N the default value is a string

UINT8\_DYN the initial size shall be 0.

0-sized dynamic signal.

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Defines the endianness of the signal's network representation.

LITTLE\_ENDIAN -- OPAQUE --

dependency: In case of UINT8\_N the length of

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

of length ComSignalLength with all bytes set to 0x00. In case of

chapter Integer Type in the AUTOSAR EcuC specification.

In case the ComSignalType is UINT8, UINT16, UINT32, UINT64, SINT8, SINT16, SINT32, SINT64 the string shall be interpreted as defined in the

In case the ComSignalType is FLOAT32, FLOAT64 the string shall be interpreted as defined in the chapter Float Type in the AUTOSAR EcuC

0(lowest address), "b" is in byte 1, and "d" is in byte 2 and (highest

In case the ComSignalType is BOOLEAN the string shall be interpreted as defined in the chapter Boolean Type in the AUTOSAR EcuC specification. In case the ComSignal is a UINT8\_N, UINT8\_DYN the string shall be interpreted as a decimal representation of the characters separated by blanks, e.g. "97 98 100" means a string "abd", where the char "a" is in byte

*Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

ComSignalDataInvalidValue has to be the same as ComSignalLength.

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration* 

*Class* 

*Type* EcucStringParamDef

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Com\_00157 :**  *Name* ComSignalEndianness *Parent Container* ComGroupSignal

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_Com\_00170 :**  *Name* ComSignalInitValue *Parent Container* ComGroupSignal

*Range* BIG\_ENDIAN --

specification.

*Multiplicity* 1

*Post-Build Variant Value* true *Value Configurati-*

*Scope / Depen-*

*on Class* 

*dency* 

For the ComSignalType UINT8\_DYN the dynamic length shall be set to the number of configured characters. An empty string "" shall be interpreted as

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

bytes. For all other types this parameter shall be ignored.

*Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

dependency: In case of UINT8\_N the length of ComSignalInitValue has to

For ComSignalType UINT8\_N this parameter specifies the length n in bytes. For ComSignalType UINT8\_DYN it specifies the maximum length in

The supported maximum length is restricted by the used transportation system. For non TP-PDUs the maximum size of a PDU, and therefore also of any included signal, is limited by the concrete bus characteristic. For example, the limit is 8 bytes for CAN and LIN, 64 bytes for CAN FD and

186 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

*Description* The AUTOSAR type of the signal. Whether or not the signal is signed or unsigned

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

address).

*Multiplicity* 0..1

*Default value* 0 *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Class* 

*Type* EcucStringParamDef

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Com\_00127 :**  *Name* ComSignalType *Parent Container* ComGroupSignal

*Class* 

*SWS Item* **ECUC\_Com\_00437 :**  *Name* ComSignalLength *Parent Container* ComGroupSignal *Description* Description:

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

0-sized dynamic signal.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

be the same as ComSignalLength.

254 for FlexRay.

187 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

interpreted as 0-sized dynamic signal.

can be found by examining the value of this attribute.

FLOAT32 -- FLOAT64 -- SINT16 -- SINT32 -- SINT64 -- SINT8 -- UINT16 -- UINT32 -- UINT64 -- UINT8 -- UINT8\_DYN -- UINT8\_N --

*Post-build time* --

*Description* The signal substitution value will be used in case of a timeout and

ComRxDataTimeoutAction is set to SUBSTITUTE. In case of UINT8\_N the default value is a string of length

ComSignalLength with all bytes set to 0x00.

In case ofUINT8\_DYN the initial size shall be 0.

chapter Integer Type in the AUTOSAR EcuC specification.

In case the ComSignalType is UINT8, UINT16, UINT32, UINT64, SINT8, SINT16, SINT32, SINT64 the string shall be interpreted as defined in the

In case the ComSignalType is FLOAT32, FLOAT64 the string shall be interpreted as defined in the chapter Float Type in the AUTOSAR EcuC

In case the ComSignal is a UINT8\_N, UINT8\_DYN the string shall be interpreted as a decimal representation of the characters separated by blanks, e.g. "97 98 100" means a string "abd", where the char "a" is in byte

0(lowest address), "b" is in byte 1, and "d" is in byte 2 and (highest address). For the ComSignalType UINT8\_DYN the dynamic length shall be set to the number of configured characters. An empty string "" shall be

In case the ComSignalType is BOOLEAN the string shall be interpreted as defined in the chapter Boolean Type in the AUTOSAR EcuC specification.

*Multiplicity* 1

*Post-Build Variant Value* false *Value Configurati-*

*Scope / Depen-*

*on Class* 

*dency* 

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_Com\_10006 :** 

*Parent Container* ComGroupSignal

*Multiplicity* 0..1

*Default value* - *maxLength* --

*Type* EcucStringParamDef

*Name* ComTimeoutSubstitutionValue

specification.

*Range* BOOLEAN --

This type could also be used to reserved appropriate storage in AUTOSAR COM.

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME, VARIANT-

POST-BUILD

signal shall not be considered in the evaluation of the signal groups

signal shall be considered in the evaluation of the signal groups

ComTransferProperty.

ComTransferProperty.

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

TRIGGERED\_ON\_CHANGE transfer property of the signal group. If at least one group signal of a signal group has the "ComTransferProperty" configured all other group signals of that signal group shall have the attribute configured as well.

TRIGGERED\_ON\_CHANGE A change of the value of this group

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

ISignal (System Template) which this ComSignal (or ComGroupSignal)

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Optionally defines whether this group signal shall contribute to the

*Range* PENDING A change of the value of this group

188 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

*Description* Reference to the ISignalToIPduMapping that contains a reference to the

*minLength* - *regularExpression* -- *Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Com\_00560 :**  *Name* ComTransferProperty *Parent Container* ComGroupSignal

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_Com\_00002 :** 

*Parent Container* ComGroupSignal

*Multiplicity* 0..1

*Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Name* ComSystemTemplateSystemSignalRef

represents.

*Type* Foreign reference to [ I-SIGNAL-TO-I-PDU-MAPPING ]

*Multiplicity* 0..1

*Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration Class* 

*Value Configura-*

*Scope / Depen-*

*tion Class* 

*dency* 

*Class* 

*Class* 

189 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

MIXED: EcucEnumerationLiteralDef

NONE: EcucEnumerationLiteralDef

+literal

+literal

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Scope / Dependency* scope: ECU

ComFilter 0..1

ComTxModeTimePeriod: EcucFloatParamDef upperMultiplicity = 1 lowerMultiplicity = 0 max = 3600 min = 0

DIRECT: EcucEnumerationLiteralDef

> PERIODIC: EcucEnumerationLiteralDef

<span id="page-188-0"></span>**10.1.17 ComTxMode**

+literal

+literal

*SWS Item* **ECUC\_Com\_00351 :** 

*Container Name* ComTxMode

+parameter

ComTxModeMode: EcucEnumerationParamDef

+parameter +parameter

*Container Name Multiplicity Scope / Dependency* 

*Included Containers* 

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

AUTOSAR COM module's filters.

transmission mode conditions.

ComTxIPdu: EcucParamConfContainerDef

ComTxMode: EcucParamConfContainerDef

ComTxModeTimeOffset: EcucFloatParamDef upperMultiplicity = 1 lowerMultiplicity = 0

min = 0 max = 3600

ComTxModeTrue: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

+subContainer

+subContainer

upperMultiplicity = 1 lowerMultiplicity = 0

This container contains the configuration parameters of the

Note: On sender side the container is used to specify the

ComTxModeFalse: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

ComTxModeNumberOfRepetitions: EcucIntegerParamDef

ComTxModeRepetitionPeriod: EcucFloatParamDef

upperMultiplicity = 1 lowerMultiplicity = 0

+parameter

min = 0 max = 3600

upperMultiplicity = 1 lowerMultiplicity = 0 max = 255 min = 0

+parameter

+subContainer

+subContainer

190 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

*Description* Defines the repetition period in seconds of the multiple transmissions in

*Parent Container* ComTxModeFalse, ComTxModeTrue

<span id="page-189-0"></span>additional mode None.

ComTxMode object.

*Range* DIRECT --

*Configuration Parameters* 

*Multiplicity* 1

*Post-Build Variant Value* true *Value Configurati-*

*Scope / Depen-*

*on Class* 

*dency* 

*Class* 

*SWS Item* **ECUC\_Com\_00137 :**  *Name* ComTxModeMode *Parent Container* ComTxMode

*Type* EcucEnumerationParamDef

<span id="page-189-1"></span>scope: local

*SWS Item* **ECUC\_Com\_00281 :** 

*Type* EcucIntegerParamDef

*Parent Container* ComTxMode

*Multiplicity* 0..1

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Parent Container* ComTxMode

*Multiplicity* 0..1

*Range* [0 .. 3600]

*SWS Item* **ECUC\_Com\_00282 :** 

*Type* EcucFloatParamDef

*Name* ComTxModeRepetitionPeriod

*Name* ComTxModeNumberOfRepetitions

*Description* This container contains the configuration parameters of the AUTOSAR COM module's transmission modes.

*Description* The available transmission modes described in [18] shall be extended by the

NONE Literal for TxMode

*Description* Defines the number of repetitions for the transmission mode DIRECT and the event driven part of transmission mode MIXED.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

MIXED --

PERIODIC --

The transmission mode None shall not have any further sub-attributes in the

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

> *Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

<span id="page-189-2"></span>*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

case ComTxModeNumberOfRepetitions is configured greater than or equal to 1 and ComTxModeMode is configured to DIRECT or MIXED. In case of the mixed transmission mode only the event driven part is affected.

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

<span id="page-190-0"></span>*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

Com\_IpduGroupStart and the first transmission request in case

mixed transmission mode only the periodic part is affected.

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

requests in case ComTxModeMode is configured to PERIODIC or MIXED. In case of the mixed transmission mode only the periodic part is affected.

ComTxModeMode is configured to PERIODIC or MIXED. In case of the

In case ComTxModeTimeOffset is omitted or configured to 0, the first periodic transmission shall be transmitted within the next invocation of

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Defines the period in seconds between the start of the I-PDU by

Com\_MainFunctionTx.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Defines the repetition period in seconds of the periodic transmission

191 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Default value* -- *Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Parent Container* ComTxMode

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Range* [0 .. 3600]

*Scope / Dependency* scope: local

*Parent Container* ComTxMode

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Range* [0 .. 3600]

*SWS Item* **ECUC\_Com\_00178 :**  *Name* ComTxModeTimePeriod

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_Com\_00180 :**  *Name* ComTxModeTimeOffset

*Type* EcucFloatParamDef

*Class* 

*Class* 

*Class* 

<span id="page-191-2"></span>This container contains the configuration parameters of the AUTOSAR COM module's transmission modes in the case the ComFilter evaluates to

AUTOSAR COM module's transmission modes.

<span id="page-191-3"></span>This container contains the configuration parameters of the AUTOSAR COM module's transmission modes in the case the ComFilter evaluates to

AUTOSAR COM module's transmission modes.

ComTxMode 1 This container contains the configuration parameters of the

ComTxMode 1 This container contains the configuration parameters of the

192 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

*Scope / Dependency* scope: local

<span id="page-191-0"></span>**10.1.18 ComTxModeTrue**

<span id="page-191-1"></span>**10.1.19 ComTxModeFalse**

*Parent Container* ComTxIPdu

*SWS Item* **ECUC\_Com\_00454 :**  *Container Name* ComTxModeFalse

*SWS Item* **ECUC\_Com\_00455 :**  *Container Name* ComTxModeTrue *Parent Container* ComTxIPdu

true.

*Container Name Multiplicity Scope / Dependency* 

false.

*Container Name Multiplicity Scope / Dependency* 

*No Included Containers* 

*Configuration Parameters* 

*Included Containers* 

*Description* 

*Description* 

*Configuration Parameters* 

*Included Containers* 

ComGwIPduRef: EcucReferenceDef

+reference

ComTransferProperty: EcucEnumerationParamDef upperMultiplicity = 1 lowerMultiplicity = 0

+parameter

ComMainFunctionRouteSignals: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

ComGwDestinationDescription: EcucParamConfContainerDef

+parameter

ComSignalInitValue: EcucStringParamDef lowerMultiplicity = 0 upperMultiplicity = 1 defaultValue = 0

ComFilter: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

+subContainer

upperMultiplicity = 1 lowerMultiplicity = 0

+choice

+parameter

+parameter

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

> Each instance of this choice container allows to define one routing destination either by reference to an already configured COM signal / group signal or by a destination description

source signal either by reference to an already configured

ComGwDestination: EcucChoiceContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+reference

ComIPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

+destination

193 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

ComGwSource 1 This choice container allows the definition of the gateway

container.

ComGwMapping: EcucParamConfContainerDef

+subContainer

+choice

ComConfig: EcucParamConfContainerDef

lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

ComUpdateBitPosition: EcucIntegerParamDef min = 0 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

*Description* Each instance of this container defines one mapping of the integrated

ComBitPosition: EcucIntegerParamDef min = 0 max = 4294967295

+parameter

ComSignalEndianness: EcucEnumerationParamDef

ComGwSignal: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

ComGwSource: EcucChoiceContainerDef

+subContainer

+choice

+parameter

+parameter

+choice

+reference

+parameter

<span id="page-192-1"></span>Signal Gateway.

*Container Name Multiplicity Scope / Dependency* 

ComSignal: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

+subContainer

ComGwSignalRef: EcucChoiceReferenceDef

ComGwSourceDescription: EcucParamConfContainerDef

ComBitSize: EcucIntegerParamDef max = 64 min = 0 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

ComSignalGroup: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

upperMultiplicity = 1 lowerMultiplicity = 0

+destination

ComGroupSignal: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

ComSignalType: EcucEnumerationParamDef

+parameter

ComSignalLength: EcucIntegerParamDef max = 4294967295 min = 0 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

<span id="page-192-0"></span>**10.1.20 ComGwMapping**

*Post-Build Variant Multiplicity* true *Multiplicity Configuration* 

*Configuration Parameters* 

ComGwDestination 1..\*

*Included Containers* 

*Class* 

*SWS Item* **ECUC\_Com\_00544 :**  *Container Name* ComGwMapping *Parent Container* ComConfig

COM signal / group signal or by a source description

This choice container allows the definition of the gateway source signal either by reference to an already configured COM signal / group signal or

This container allows specifying a gateway source or

Description of a gateway source. This container allows defining a gateway source without the configuration of a complete COM signal. This allows adding / changing gateway relations post build without the configuration of new signals.

Description of a gateway source. This container allows defining a gateway source without the configuration of a complete COM signal. This allows adding / changing gateway relations post build without the configuration of

the I-PDU and not in the shadow buffer. If the endianness conversion is configured to Opaque the parameter ComBitPosition shall define the bit0

destination respectively with a reference to a ComSignal or a

container.

by a source description container.

ComGroupSignal.

<span id="page-193-0"></span>**10.1.21 ComGwSource**

ComGwSignal 0..1

ComGwSourceDescription 0..1

<span id="page-193-1"></span>**10.1.22 ComGwSourceDescription**

*SWS Item* **ECUC\_Com\_00548 :**  *Container Name* ComGwSourceDescription

*SWS Item* **ECUC\_Com\_00259 :**  *Name* ComBitPosition

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*SWS Item* **ECUC\_Com\_00158 :** 

*Parent Container* ComGwSourceDescription

new signals.

*Parent Container* ComGwSource

*Description* 

*Description* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Name* ComBitSize

*Container Choices* 

*SWS Item* **ECUC\_Com\_00545 :**  *Choice container Name* ComGwSource *Parent Container* ComGwMapping

*Container Name Multiplicity Scope / Dependency* 

194 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

*Description* Starting position within the I-PDU. This parameter refers to the position in

of the first byte like in little endian byte order

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

195 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

*Parent Container* ComGwSourceDescription

*Type* EcucIntegerParamDef

*Multiplicity* 0..1

*Class* 

*Range* 0 .. 64 *Default value* -- *Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Com\_00157 :**  *Name* ComSignalEndianness *Parent Container* ComGwSourceDescription

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_Com\_00437 :**  *Name* ComSignalLength

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*Description* Description:

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Multipli-*false

*Parent Container* ComGwSourceDescription

254 for FlexRay.

*Range* BIG\_ENDIAN --

*Multiplicity* 1

*Post-Build Variant Value* true *Value Configurati-*

*Scope / Depen-*

*on Class* 

*dency* 

UINT8\_DYN

FLOAT32 and

be omitted.

*Description* Size in bits, for integer signal types. For ComSignalType UINT8\_N and

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Defines the endianness of the signal's network representation.

LITTLE\_ENDIAN -- OPAQUE --

the size shall be configured by ComSignalLength. For ComSignalTypes

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

bytes. For all other types this parameter shall be ignored.

For ComSignalType UINT8\_N this parameter specifies the length n in bytes. For ComSignalType UINT8\_DYN it specifies the maximum length in

The supported maximum length is restricted by the used transportation system. For non TP-PDUs the maximum size of a PDU, and therefore also of any included signal, is limited by the concrete bus characteristic. For example, the limit is 8 bytes for CAN and LIN, 64 bytes for CAN FD and

FLOAT64 the size is already defined by the signal type and therefore may

*Pre-compile time* X VARIANT-PRE-COMPILE

This type could also be used to reserved appropriate storage in AUTOSAR COM.

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME, VARIANT-

POST-BUILD

If this attribute is omitted then there is no update-bit. This setting must be

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* The AUTOSAR type of the signal. Whether or not the signal is signed or unsigned

can be found by examining the value of this attribute.

FLOAT32 -- FLOAT64 -- SINT16 -- SINT32 -- SINT64 -- SINT8 -- UINT16 -- UINT32 -- UINT64 -- UINT8 -- UINT8\_DYN -- UINT8\_N --

*Post-build time* --

Range: 0..63 for CAN and LIN,

0..511 for CAN FD, 0..2031 for FlexRay, 0..4294967295 for TP.

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

196 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

consistently on sender and on receiver side.

*city* 

*Class* 

*Post-Build Variant Value* false *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Com\_00127 :**  *Name* ComSignalType

*Multiplicity* 1

*Post-Build Variant Value* false *Value Configurati-*

*Scope / Depen-*

*Multiplicity* 0..1

*on Class* 

*dency* 

*Parent Container* ComGwSourceDescription

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_Com\_00257 :**  *Name* ComUpdateBitPosition *Parent Container* ComGwSourceDescription

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*Description* Bit position of update-bit inside I-PDU.

*Range* BOOLEAN --

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

Each instance of this choice container allows to define one routing destination either by reference to an already configured COM signal /

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

> Description of a gateway destination. This container allows defining a gateway destination without the configuration of a complete COM signal. This allows adding / changing gateway relations post build without the configuration of new signals.

destination respectively with a reference to a ComSignal or a

This container allows specifying a gateway source or

group signal or by a destination description container.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Reference to an I-PDU of a Signal Gateway source or destination

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

197 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

ComGroupSignal.

*Default value* -- *Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Multiplicity* 1

*Scope / Dependency* 

*Description* 

*Class* 

n

*No Included Containers* 

*Post-Build Variant Multiplicity* true *Multiplicity Configuration* 

ComGwDestinationDescriptio

ComGwSignal 0..1

*Container Choices* 

*Post-Build Variant Value* true

<span id="page-196-0"></span>**10.1.23 ComGwDestination**

*SWS Item* **ECUC\_Com\_00546 :**  *Choice container Name* ComGwDestination *Parent Container* ComGwMapping

*Container Name Multiplicity Scope / Dependency* 

0..1

*SWS Item* **ECUC\_Com\_00550 :**  *Name* ComGwIPduRef

*Parent Container* ComGwSourceDescription

*Type* Reference to [ ComIPdu ]

description.

*Class* 

<span id="page-197-1"></span>Description of a gateway destination. This container allows defining a gateway destination without the configuration of a complete COM signal. This allows adding / changing gateway relations post build without the

the I-PDU and not in the shadow buffer. If the endianness conversion is configured to Opaque the parameter ComBitPosition shall define the bit0

198 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

*Description* Initial value for this signal. In case of UINT8\_N the default value is a string

UINT8\_DYN the initial size shall be 0.

<span id="page-197-0"></span>**10.1.24 ComGwDestinationDescription**

*Container Name* ComGwDestinationDescription

configuration of new signals.

*Description* Starting position within the I-PDU. This parameter refers to the position in

of the first byte like in little endian byte order

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

of length ComSignalLength with all bytes set to 0x00. In case of

chapter Integer Type in the AUTOSAR EcuC specification.

In case the ComSignalType is UINT8, UINT16, UINT32, UINT64, SINT8, SINT16, SINT32, SINT64 the string shall be interpreted as defined in the

In case the ComSignalType is FLOAT32, FLOAT64 the string shall be interpreted as defined in the chapter Float Type in the AUTOSAR EcuC

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Defines the endianness of the signal's network representation.

LITTLE\_ENDIAN -- OPAQUE --

*SWS Item* **ECUC\_Com\_00549 :** 

*SWS Item* **ECUC\_Com\_00259 :**  *Name* ComBitPosition

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*Parent Container* ComGwDestinationDescription

*Parent Container* ComGwDestination

*Description* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Post-Build Variant Value* true *Value Configurati-*

*Scope / Depen-*

*on Class* 

*dency* 

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Com\_00157 :**  *Name* ComSignalEndianness

*Parent Container* ComGwDestinationDescription

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_Com\_00170 :**  *Name* ComSignalInitValue

*Parent Container* ComGwDestinationDescription

specification.

*Range* BIG\_ENDIAN --

In case the ComSignalType is BOOLEAN the string shall be interpreted as defined in the chapter Boolean Type in the AUTOSAR EcuC specification. In case the ComSignal is a UINT8\_N, UINT8\_DYN the string shall be interpreted as a decimal representation of the characters separated by blanks, e.g. "97 98 100" means a string "abd", where the char "a" is in byte

For the ComSignalType UINT8\_DYN the dynamic length shall be set to the number of configured characters. An empty string "" shall be interpreted as

0(lowest address), "b" is in byte 1, and "d" is in byte 2 and (highest

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

corresponding I-PDU. If the I-PDU is triggered, depends also on the transmission

TRIGGERED Depending on the

TRIGGERED\_ON\_CHANGE Depending on the

TRIGGERED\_ON\_CHANGE\_WITHOUT\_REPETITION Depending on the

dependency: In case of UINT8\_N the length of ComSignalInitValue has to

address).

*Multiplicity* 0..1

*Default value* 0 *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Class* 

*Parent Contai-*

*Multiplicity* 0..1

*ner* 

*Type* EcucStringParamDef

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Com\_00232 :**  *Name* ComTransferProperty

*Type* EcucEnumerationParamDef

ComGwDestinationDescription

mode of the corresponding I-PDU.

0-sized dynamic signal.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

be the same as ComSignalLength.

*Description* Defines if a write access to this signal can trigger the transmission of the

*Range* PENDING A write access to this

199 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

AUTOSAR CP R19-11

signal never triggers the transmission of the corresponding I-PDU.

transmission mode, a write access to this signal can trigger the transmission of the corresponding I-PDU.

transmission mode, a write access to this signal can trigger the transmission of the corresponding I-PDU, but only in case the written value is different to the locally stored (last sent or initial value) in length or

value.

200 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

TRIGGERED\_WITHOUT\_REPETITION Depending on the

*Pre-compile time* X VARIANT-PRE-

*Pre-compile time* X VARIANT-PRE-

consistently on sender and on receiver side.

Range: 0..63 for CAN and LIN,

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

0..511 for CAN FD, 0..2031 for FlexRay, 0..4294967295 for TP.

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

> *Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

If this attribute is omitted then there is no update-bit. This setting must be

*Post-Build Variant Multiplicity* true *Post-Build Variant Value* true

*Value Configuration Class* 

*Scope / Depen-*

scope: local

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Com\_00257 :**  *Name* ComUpdateBitPosition

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*Parent Container* ComGwDestinationDescription

*Description* Bit position of update-bit inside I-PDU.

*Multiplicity Configuration* 

*Class* 

*dency* 

*Class* 

AUTOSAR CP R19-11

transmission mode, a write access to this signal can trigger the transmission of the corresponding I-PDU just once without a

repetition, but only in case

transmission mode, a write access to this signal can trigger the transmission of the corresponding I-PDU just once without a

the written value is different to the locally stored (last sent or initial value) in length or value.

repetition.

COMPILE

COMPILE

201 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

*SWS Item* **ECUC\_Com\_00550 :**  *Name* ComGwIPduRef

*Multiplicity* 1

*Scope / Dependency* 

*Included Containers* 

*Post-Build Variant Value* true

ComFilter 0..1

<span id="page-200-0"></span>**10.1.25 ComGwSignal**

*Configuration Parameters* 

*Multiplicity* 1

*Scope / Dependency* 

*No Included Containers* 

*Post-Build Variant Value* true

*SWS Item* **ECUC\_Com\_00551 :** 

*SWS Item* **ECUC\_Com\_00547 :**  *Name* ComGwSignalRef *Parent Container* ComGwSignal

*Container Name* ComGwSignal

*Parent Container* ComGwDestinationDescription

*Container Name Multiplicity Scope / Dependency* 

*Parent Container* ComGwDestination, ComGwSource

ComGroupSignal.

*Type* Choice reference to [ ComGroupSignal , ComSignal ]

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Type* Reference to [ ComIPdu ]

description.

*Description* Reference to an I-PDU of a Signal Gateway source or destination

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* This container allows specifying a gateway source or destination

*Description* Reference to an object of a gateway relation. Either to a ComSignal or a

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

AUTOSAR COM module's Filters.

<span id="page-200-1"></span>respectively with a reference to a ComSignal or a ComGroupSignal.

transmission mode conditions.

This container contains the configuration parameters of the

Note: On sender side the container is used to specify the

202 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

More than one signal can be packed into an I-PDU as long as the following packing

**[SWS\_Com\_00402]** ⌈It is illegal for any of the following parameters not to be formu-

**[SWS\_Com\_00401]** ⌈It is illegal for any two of the following parameters to have the

**[SWS\_Com\_00732]** ⌈It is illegal for any of the following five parameters:

to have the same value as any of the following five parameters

<span id="page-201-0"></span>**10.2Configuration Rules**

shortName of a ComSignal

shortName of a ComIPdu

 shortName of a ComSignalGroup shortName of a ComGroupSignal

shortName of a ComIPduGroup

Com\_<shortName of a ComSignal>

Com\_<shortName of a ComIPdu>

 shortName of a ComSignalGroup shortName of a ComGroupSignal

shortName of a ComIPduGroup

lated according to C's identifier rules: shortName of a ComSignal

shortName of a ComIPdu

 ComNotification ComErrorNotification ComTimeoutNotification ComInvalidNotification

ComIPduCallout

**10.2.2 Signal Configuration**

<span id="page-201-2"></span>⌋ (SRS\_Com\_02067)

rules are fulfilled:

 Com\_<shortName of a ComSignalGroup> Com\_<shortName of a ComGroupSignal>

Com\_<shortName of a ComIPduGroup>

<span id="page-201-1"></span>**10.2.1 General Rules**

⌋ (SRS\_Com\_02067)

 ComNotification ComErrorNotification ComTimeoutNotification ComInvalidNotification

ComIPduCallout

⌋ (SRS\_Com\_02067)

same value:

203 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

**[SWS\_Com\_00102]** ⌈ComSignal/ ComGroupSignal are not allowed to overlap each

It is explicitly allowed that a ComSignal/ ComGroupSignal may have the size 0, see

A signal of size 0 never overlaps other signals. Therefore, it can be configured to an arbitrary position within the I-PDU. The position of a zero sized signal is only relevant

**[SWS\_Com\_00105]** ⌈ComSignal/ ComGroupSignal of ComSignalType UINT8\_N and UINT8\_DYN shall be byte aligned (ComBitPosition is a multiple of 8).⌋

**[SWS\_Com\_00443]** ⌈A ComSignal/ ComGroupSignal of type uint8[n] shall always be

**[SWS\_Com\_00553]** ⌈A ComSignal/ ComGroupSignal of type uint8[n] shall be con-

<span id="page-202-1"></span>**[SWS\_Com\_00754]** ⌈A dynamic length I-PDU shall contain at most one dynamic

<span id="page-202-2"></span>**[SWS\_Com\_00755]** ⌈The dynamic length signal shall be placed last in a dynamic

<span id="page-202-3"></span>**[SWS\_Com\_00756]** ⌈The ComSignalLength parameter shall be configured to the maximum size/ length for dynamic length signals.⌋ (SRS\_Com\_02091,

<span id="page-202-4"></span>**[SWS\_Com\_00310]** ⌈For I-PDUs with transmission mode *DIRECT* or *MIXED* with ComTxModeNumberOfRepetitions greater or equal 1 no update-bit (ComUpdateBit-

<span id="page-202-0"></span>**[SWS\_Com\_00785]** ⌈The ComBitSize of a (group) signal shall not extend past the

For example, the ComBitSize of a signal with ComSignalType UINT8 shall not ex-

**[SWS\_Com\_00790]** ⌈The configured string of ComSignalInitValues/ ComSignalData-InvalidValue shall be interpreted according to the definitions of [\[22\]](#page-13-5) for the boolean

**[SWS\_Com\_00859]** ⌈In case a ComSignalDataInvalidValue is configured for a ComSignal that is included in a ComIPdu with ComIPduDirection *RECEIVE*, the ComDataInvalidAction shall also be configured for this ComSignal.⌋

Position) shall be configured.⌋(SRS\_Com\_02067, SRS\_Com\_02030)

size of its configured ComSignalType.⌋ (SRS\_Com\_02067)

and all numerical types.⌋ (SRS\_Com\_02067)

(SRS\_Com\_02079, SRS\_Com\_02087)

mapped to an n-bytes sized ComSignal/ ComGroupSignal.⌋ (SRS\_Com\_02067)

figured to have OPAQUE endianness.⌋ (SRS\_Com\_02067)

length signal.⌋ (SRS\_Com\_02091, SRS\_Com\_02092)

length I-PDU.⌋ (SRS\_Com\_02091, SRS\_Com\_02093)

other.⌋ (SRS\_Com\_02067)

in case receiving an I-PDU partially.

[ECUC\\_Com\\_00158.](#page-164-1)

(SRS\_Com\_02067)

SRS\_Com\_02097)

ceed 8 bits.

204 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

**[SWS\_Com\_00373]** ⌈The post-build time configuration part (post-compile and postlink time) can only be updated when it is not in use.⌋ (SRS\_Com\_02067,

**[SWS\_Com\_00535]** ⌈For the ComFilterAlgorithm *ONE\_EVERY\_N*, the ComFilterOffset shall be configured to a value lesser than ComFilterPeriod.⌋ (SRS\_Com\_02067)

**[SWS\_Com\_00365]** ⌈It shall not be allowed to configure signal groups for routing with data type differences between receive and transmit signal group. A sub-setting of signal groups (as defined in [SWS\\_Com\\_00735\)](#page-74-3) shall be supported.⌋

How the signals of signal groups are placed within an I-PDU is not restricted. It is allowed to define interlaced signal groups, or to place other signals within the wholes

**[SWS\_Com\_00860]** ⌈In case a ComSignalDataInvalidValue is configured for at least one ComGroupSignal of a ComSignalGroup that is included in a ComIPdu with ComIPduDirection *RECEIVE*, the ComDataInvalidAction shall also be configured for

**[SWS\_Com\_00465]** ⌈Every ComTxModeTrue or ComTxModeFalse that is a potential result of the configured/ calculated TMS must be configured. Within the ComTxIPdu, at least one of the containers ComTxModeTrue or ComTxModeFalse has to be in-

**[SWS\_Com\_00384]** ⌈The ComBitSize of a received and to be routed ComSignal

<span id="page-203-5"></span>**[SWS\_Com\_00598]** ⌈A signal or signal group contained in an I-PDU with ComIPdu-Type configured as TP shall not be configured as source or destination within the

Additionally to reception deadline monitoring of a ComSignal, to be routed by the Signal Gateway, it is possible to configure update-bits via ComUpdateBitPosition, for the transmit signal. In this case, the receiving node can detect if the sender has really updated the signal or it is just repeated by the Signal Gateway. If this is necessary

<span id="page-203-1"></span>this ComSignalGroup.⌋ (SRS\_Com\_02079, SRS\_Com\_02087)

ComGwMapping configuration container.⌋ (SRS\_PduR\_06055)

**10.2.4 Transmission Mode Configuration**

**10.2.5 Signal Gateway Configuration**

shall not differ.⌋ (SRS\_Com\_02067)

<span id="page-203-2"></span>cluded.⌋ (SRS\_Com\_02067)

<span id="page-203-3"></span>depends on the use-case.

**10.2.6 Filter Configuration**

<span id="page-203-4"></span>**10.2.7 Post Build Configuration**

SRS\_PduR\_06002)

<span id="page-203-0"></span>**10.2.3 Signal Group Configuration**

(SRS\_Com\_02067)

of a signal group.

205 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

**[SWS\_Com\_00487]** ⌈The complete post-build time configurable configuration shall

<span id="page-204-4"></span>**[SWS\_Com\_00817]** ⌈I-PDUs including metadata shall not be configured as dynamic

The above restriction is necessary, since the length of the dynamic length signal

Since the FlexRay Interface does only support even values for the I-PDU length, it is not recommend to configure dynamic length I-PDU to be send via FrIf. Instead, the FlexRay TP module should be used to transport dynamic length I-PDUs via FlexRay.

<span id="page-204-5"></span>**[SWS\_Com\_00834]** ⌈If an I-PDU is configured for replication (includes a ComIPduReplication), this I-PDU shall also have configured an I-PDU counter (ComIPduCounter) with a counter threshold (ComIPduCounterThreshold) set to 0.⌋

<span id="page-204-3"></span>**[SWS\_Com\_00871]** ⌈All I-PDUs that are contained within one I-PDU group shall

Since the nesting of I-PDU groups is only conceptual (see Chapter 7.3.5.1), the above requirements restricts also all nested I-PDU groups to have the same

could not be derived correctly, when the I-PDU contains additional metadata.

<span id="page-204-0"></span>be identifiable by a unique identifier.⌋ (SRS\_PduR\_06097)

**10.2.8 Dynamic Length I-PDUs**

<span id="page-204-1"></span>**10.2.9 Replicated I-PDUs**

<span id="page-204-2"></span>For further information on this constraint see [7.11.](#page-71-0)

have the same ComIPduDirection.⌋ (SRS\_Com\_00218)

(SRS\_Com\_02102)

**10.2.10 I-PDU group**

ComIPduDirection.

length I-PDUs.⌋ (SRS\_Com\_02067)

206 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

<span id="page-205-0"></span>**11 Not Applicable Requirements**

SRS\_BSW\_00341, SRS\_BSW\_00334)

**[SWS\_Com\_00999]** ⌈These requirements are not applicable to this specification.⌋ (SRS\_BSW\_00171, SRS\_BSW\_00170, SRS\_BSW\_00383, SRS\_BSW\_00375, SRS\_BSW\_00416, SRS\_BSW\_00437, SRS\_BSW\_00168, SRS\_BSW\_00423, SRS\_BSW\_00424, SRS\_BSW\_00426, SRS\_BSW\_00427, SRS\_BSW\_00428, SRS\_BSW\_00429, SRS\_BSW\_00433, SRS\_BSW\_00417, SRS\_BSW\_00409, SRS\_BSW\_00386, SRS\_BSW\_00161, SRS\_BSW\_00162, SRS\_BSW\_00005, SRS\_BSW\_00164, SRS\_BSW\_00325, SRS\_BSW\_00413, SRS\_BSW\_00347, SRS\_BSW\_00307, SRS\_BSW\_00410, SRS\_BSW\_00314, SRS\_BSW\_00353, SRS\_BSW\_00361, SRS\_BSW\_00302, SRS\_BSW\_00328, SRS\_BSW\_00006, SRS\_BSW\_00378, SRS\_BSW\_00306, SRS\_BSW\_00308, SRS\_BSW\_00309, SRS\_BSW\_00009, SRS\_BSW\_00010, SRS\_BSW\_00333, SRS\_BSW\_00321,

207 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

(TRIGGERED has no influence)

t c

t

**Figure 10: Use case 1, TM periodic (without TMS switch, see Chapter [7.3.3.2\)](#page-38-0)**

*ComTransferProperty* PENDING or TRIGGERED

t c

*ComFilterAlgorithm* ALWAYS

This appendix contains use cases with different transmission modes and the necessary configuration for these. [Table 10](#page-206-1) shows the notation of the use case diagrams.

t<sup>r</sup> minimum SW reaction time of COM-Layer due to internal main cycle time

a…w for specific values / value ranges, defined by the user, with

potential but skipped request from COM-Layer to PDU Router (e.g. because of a

new send request by the RTE or delayed due to minimum delay time)

without switching of the TMS (see [7.3.3.2\)](#page-38-0) from *true* to *false* or vice versa

1 to TM 2); one TM is named before the "+" and one behind in the description

t c

dt minimum delay time: minimum distance between two requests to PDU Router

<span id="page-206-1"></span>with TMS switch with switching of the TMS (see [7.3.3.2\)](#page-38-0) from *true* to *false* or vice versa (from TM

**Table 10: Legend for use case diagrams.**

**Use case 1** shows an I-PDU that is sent out cyclically with a cycle time tc. This I-PDU consists of signals that all have the ComTransferProperty *PENDING*. It is configured

x stands for an arbitrary value/ value range,

a <> b, *range a* is disjoint from *range b*. request from RTE to the COM-Layer

request from COM-Layer to PDU Router

that the transmission takes place when the TMS evaluates to true.

v=x v=x v=x

t c

<span id="page-206-0"></span>**12 Appendix A**

*Notation Description* tc, tc1, tc2 cycle times

V Value:

without TMS switch

*ComSignal*

*ComFilter*

t c

t<sup>d</sup> cycle time of N-Times sent signals

208 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

*ComIPdu*

*ComTxIPdu*

*ComTxModeTrue*

TMS evaluates to false.

SWS\_Com\_00255.

*ComIPduDirection* SEND

*ComTxModeTimePeriod* tc

*ComMinimumDelayTime* 0 or omitted

*ComTxModeMode* PERIODIC

**Table 11: Relevant I-PDU transmission configuration for use case 1**

Because of the configuration of the parameter ComFilterAlgorithm *ALWAYS* of the ComFilter, there is no need to configure a transmission mode for the case that the

It does not make any difference in the behavior whether the ComFilterAlgorithm parameter of the ComFilter is set for all the signals within the I-PDU to *ALWAYS* or if the ComFilter is not defined (does not contribute to the evaluation of the TMS), see

209 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

**Table 12: Relevant I-PDU transmission configuration for use case 2**

If there is a new send request by the RTE before the ongoing repetition cycle is completed, the new repetition cycle is started and the rest of the last one is discarded.

**Use case 2** shows an I-PDU which is sent out three times whenever a value is given by the upper (Com\_SendSignal or Com\_SendSignalGroup). The time between two transmissions is td. This I-PDU consists of signals, which all have the ComTransfer-Property *TRIGGERED*. It is configured that the transmission takes place when the

**Figure 11: Use case 2, TM DIRECT (N-Times) here n = 2 (without TMS switch)**

*ComEnableMDTForCyclicTransmission* true

*ComIPduDirection* SEND

*ComMinimumDelayTime* dt

*ComTransferProperty* TRIGGERED

*ComFilterAlgorithm* ALWAYS

*ComTxModeMode* DIRECT *ComTxModeNumberOfRepetitions* 2 *ComTxModeRepetitionPeriod* t<sup>d</sup>

TMS evaluates to true.

*ComGeneral*

*ComSignal*

*ComIPdu*

*ComTxIPdu*

*ComFilter*

*ComTxModeTrue*

(TRIGGERED has no influence)

210 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

**Table 13: Relevant I-PDU transmission configuration for use case 3**

The TMS switch caused by the new value v = b, starts a new cycle within the next main function and the new value is sent out. Nevertheless, the minimum delay time dt has to be taken into account, since ComEnableMDTForCyclicTransmission is set

For the parameter ComFilterAlgorithm, the following filters defined in [\[17\]](#page-13-2) can be

**Use case 3** shows an I-PDU which is send out cyclically with a cycle time tc1 if value v = a (TMS evaluates to true) and with a cycle time tc2 if value v = b (TMS evaluates to false). The I-PDU consists of signals, which all have the ComTransferProperty

**Figure 12: Use case 3, TM periodic + periodic (with TMS switch)**

*ComFilterAlgorithm* any filter mapping value a to true and value b to false

*ComTransferProperty* PENDING or TRIGGERED

*ComEnableMDTForCyclicTransmission* true

*ComIPduDirection* SEND

*ComTxModeTimePeriod* tc1

*ComTxModeTimePeriod* tc2

*ComMinimumDelayTime* dt

*ComTxModeMode* PERIODIC

*ComTxModeMode* PERIODIC

*PENDING*.

*ComGeneral*

*ComSignal*

*ComIPdu*

*ComTxIPdu*

to true.

used for this use-case:

 *NEW\_IS\_WITHIN NEW\_IS\_OUTSIDE*

 *MASKED\_NEW\_EQUALS\_X MASKED\_NEW\_DIFFERS\_X*

*MASKED\_NEW\_DIFFERS\_MASKED\_OLD*

*ComFilter*

*ComTxModeTrue*

*ComTxModeFalse*

211 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

**Table 14: Relevant I-PDU transmission configuration for use case 4**

**Use case 4** shows an I-PDU which is send out cyclically with a cycle time t<sup>c</sup> if value v = a (TMS evaluates to true) and if value v = b (TMS evaluates to false) it is sent out three times whenever the value is given by the RTE. The time between two transmissions is td. The I-PDU consists of signals that all have the ComTransferProperty

**Figure 13: Use case 4 scenario a, TM periodic +** *DIRECT***/N-Times, here n = 2 (with TMS switch)**

**Figure 14: Use case 4 scenario b, TM periodic +** *DIRECT***/N-Times, here n = 2 (with TMS switch)**

*ComFilterAlgorithm* any filter mapping value a to true and value b to false

*ComEnableMDTForCyclicTransmission* True

*ComIPduDirection* SEND

*ComTxModeTimePeriod* t<sup>c</sup>

*ComMinimumDelayTime* dt

*ComTransferProperty* TRIGGERED

*ComTxModeMode* PERIODIC

*ComTxModeMode* DIRECT *ComTxModeNumberOfRepetitions* 2 *ComTxModeRepetitionPeriod* t<sup>d</sup>

*TRIGGERED*.

*ComGeneral*

*ComSignal*

*ComIPdu*

*ComTxIPdu*

*ComFilter*

*ComTxModeTrue*

*ComTxModeFalse*

212 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

**Figure 16: Use case 5 scenario b, TM** *MIXED***, here n = 2 (without TMS switch)**

*ComEnableMDTForCyclicTransmission* true

*ComIPduDirection* SEND

*ComTransferProperty* TRIGGERED

*ComFilterAlgorithm* ALWAYS

*ComTxModeMode* MIXED *ComTxModeTimePeriod* t<sup>c</sup>

After the switch from ComTxModeMode *DIRECT* to *PERIODIC* the cycle is started within the next main function and the new value a is sent out with respect to ComMin-

**Use case 5** shows an I-PDU which is send out cyclically with a cycle time tc and if the value (the same or a new one) is given by the RTE it is also sent out directly three times. The time between two of these three transmissions is always td. The I-PDU

**Figure 15: Use case 5 scenario a, TM** *MIXED***, here n = 2 (without TMS switch)**

consists of signals that all have the ComTransferProperty *TRIGGERED*.

imumDelayTime dt.

*ComGeneral*

*ComSignal*

*ComIPdu*

*ComFilter*

*ComTxModeTrue*

213 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

*ComTxModeNumberOfRepetitions* 2 *ComTxModeRepetitionPeriod* t<sup>d</sup>

**Table 15: Relevant I-PDU transmission configuration for use case 5**

If the next transmission caused by the periodic part of the ComTxModeMode *MIXED* should take place within the timeout dt (ComMinimumDelayTime) after a transmission of the *DIRECT* (N-Times) part, this sent out is delayed until the minimum delay time is elapsed. However, after that the next period of the periodic part is shortened so that there is only an intermediate phase shift of the periodic part but no continuous

**Use case 6** shows an I-PDU which is send out cyclically with a cycle time tc2 if value v = b (TMS evaluates to false). If value v = a (TMS evaluates to true) it is sent out cyclically with a cycle time tc1 and whenever the value v = a is given by the RTE it is also sent out directly three times. The time between two of these three transmissions is always td. The I-PDU consists of signals that all have the ComTransferProperty

**Figure 17: Use Case 6, TM** *MIXED***, here n= 2 + periodic (with TMS switch)**

*ComFilterAlgorithm* any filter mapping value a to true and value b to false

*ComEnableMDTForCyclicTransmission* true

*ComIPduDirection* SEND

*ComTransferProperty* TRIGGERED

*ComTxModeMode* MIXED *ComTxModeTimePeriod* tc1 *ComTxModeNumberOfRepetitions* 2 *ComTxModeRepetitionPeriod* t<sup>d</sup>

*ComTxModeMode* PERIODIC

*ComTxModeTimePeriod* tc2

*ComMinimumDelayTime* dt

*ComMinimumDelayTime* dt

*ComTxIPdu*

one.

*TRIGGERED*.

*ComGeneral*

*ComSignal*

*ComIPdu*

*ComTxIPdu*

*ComFilter*

*ComTxModeTrue*

*ComTxModeFalse*

214 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

**Figure 19: Use case 7 scenario b, TM** *MIXED***, here n = 1 (without TMS switch)**

**Table 16: Relevant I-PDU transmission configuration for use case 6**

A usage of this in practice is for example the signal of the button that controls the window-lift motor. If the button is not pressed, there is a long cycle time tc1 with this information. If it is pressed this information is distributed with a short cycle time tc2. If the button is released again, starting with the next main function this information is

**Use case 7** is similar to use case 5 but with ComEnableMDTForCyclicTransmission

**Figure 18: Use case 7 scenario a, TM** *MIXED***, here n = 1 (without TMS switch)**

distributed three times with t<sup>d</sup> and after that, again the long cycle time is used.

disabled and ComTxModeNumberOfRepetitions set to one.

215 of 215 Document ID 15: AUTOSAR\_SWS\_COM – AUTOSAR confidential –

**Figure 20: Use case 7 scenario c, TM** *MIXED***, here n = 1 (without TMS switch)**

**Table 17: Relevant I-PDU transmission configuration for use case 7**

In contrary to use case 5, here the minimum delay timer is neither started for the periodic transmissions of the cyclic part nor for the repeated transmissions of the direct part of the Mixed mode. This can result in two consecutive transmissions within

*ComEnableMDTForCyclicTransmission* False

*ComIPduDirection* SEND

*ComMinimumDelayTime* dt

the timespan dt as shown in the scenarios b and c.

*ComTransferProperty* TRIGGERED

*ComFilterAlgorithm* ALWAYS

*ComTxModeMode* MIXED *ComTxModeTimePeriod* t<sup>c</sup> *ComTxModeNumberOfRepetitions* 1 *ComTxModeRepetitionPeriod* t<sup>d</sup>

*ComGeneral*

*ComSignal*

*ComIPdu*

*ComTxIPdu*

*ComFilter*

*ComTxModeTrue*