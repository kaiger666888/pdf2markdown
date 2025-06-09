Removed I-PDU counter and I-PDU

 Added support for independent development of CP Software Clusters

minor corrections / clarifications /

minor corrections / clarifications /

MetaData handling above RTE

BSW Multicore Distribution as draft

minor corrections / clarifications /

Changed Document Status from Fi-

minor corrections / clarifications /

 reverted I-PDU group control APIs to AUTOSAR Release 3 style minor corrections / clarifications /

editorial changes; For details please refer to the ChangeDocumentation

editorial changes; For details please refer to the ChangeDocumentation

replication

editorial changes

editorial changes

(CONC\_643)

(CONC\_650)

(CONC\_643)

editorial changes

nal to published

BSW Multicore Distribution

1 of 220 Document ID 15: AUTOSAR\_SWS\_COM

**Document Change History**

Communication

**Date Release Changed by Change Description**

**Document Title** Specification of

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R21-11

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 15

Management

Release

Release

Release

Release

Release

Management

Management

Management

Management

2021-11-25 R21-11 AUTOSAR

2020-11-30 R20-11 AUTOSAR

2019-11-28 R19-11 AUTOSAR

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

 updated TX-confirmation handling revised Signal Based Gateway Com-Stack API harmonization minor corrections / clarifications /

minor corrections / clarifications /

editorial changes; For details please refer to the ChangeDocumentation

editorial changes; For details please refer to the ChangeDocumentation

added support for Sender/ Receiver

Several correction, clarifications and

No major functional changes or im-

Removed TP-restriction for dynamic

 Added parameter to globally enable or disable the cancellation support Many bug fixes, clarifications and

harmonization with the other COM-

Removed chapter(s) on change

Reworked according to the new

harmonization of COM-Stack APIs

many corrections and clarifications

updated to support CAN FD

Serialization

minor corrections

provements

length I-PDUs

Stack modules Editorial changes

documentation

SWS BSW General

(TP-APIs & callouts)

 added support for postbuild loadable configuration

editioral changes

2 of 220 Document ID 15: AUTOSAR\_SWS\_COM

**Document Change History**

**Date Release Changed by Change Description**

Management

Release

Release

Release

Release Management

Release Management

Administration

Management

Management

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2014-03-31 4.1.3 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

Several minor changes and bug-

 Clarification and minor extensions of transmission mode usage and

Clarification and extension of trans-

Added retry mechanism for failed

 corrections / clarifications / editorial changes; For details please refer to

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

feature

ration

to RTE

tended

the ChangeDocumentation

transmission requests

3 of 220 Document ID 15: AUTOSAR\_SWS\_COM

**Document Change History**

fixes

activation

fer properties

protection

face

tivities

**Date Release Changed by Change Description**

Administration

Administration

Administration

Administration

Administration

Administration

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2008-02-01 3.0.2 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

Clarifications of requirements

 "Advice for users" revised "Revision Information" added

Legal disclaimer revised

Document structure adapted to

Integration of signal gateway

common Release 2.0 SWS Tem-

 Major updates in configuration, error handling, filtering, transmission mode switches, callouts, updatebits, deadline monitoring and initial-

lease 2.0.

plate.

ization

Initial release

throughout the whole document. Chapter 11 contains a detailed list of the made modifications. No new major features were added since re-

4 of 220 Document ID 15: AUTOSAR\_SWS\_COM

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

Administration

2007-01-24 2.1.15 AUTOSAR

2006-05-16 2.0 AUTOSAR

2005-05-31 1.0 AUTOSAR

5 of 220 Document ID 15: AUTOSAR\_SWS\_COM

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

10.2.9 Meta Data Configuration [.....................................................................207](#page-206-4) 10.2.10 I-PDU Group Configuration [.............................................................207](#page-206-5) 10.2.11 Configuration of Com Users [............................................................208](#page-207-0)

11 Not Applicable Requirements [............................................................................211](#page-210-0) 12 [Appendix A.........................................................................................................212](#page-211-0)

9 of 220 Document ID 15: AUTOSAR\_SWS\_COM

10 of 220 Document ID 15: AUTOSAR\_SWS\_COM

<span id="page-9-0"></span>**1 Introduction and Functional Overview**

AUTOSAR COM module are described in this document.

Chapter [7.2.5.](#page-32-0)

Main Features:

(e.g. RTE, SwCluC)

Byte order conversion

Signal based gateway

Sign extension

Replications of send requests

transmitted

between its users (e.g. RTE, SwCluC) and the PDU Router, see [\[1\].](#page-12-3)

Packing of AUTOSAR signals to I-PDUs to be transmitted

This specification is the AUTOSAR COM module Software Specification. It is based on the AUTOSAR COM SRS [\[7\].](#page-12-2) It specifies how the requirements of the AUTOSAR COM SRS shall be realized. That means that the functionality and the API of the

Within the AUTOSAR Layered Architecture the AUTOSAR COM module is placed

The AUTOSAR COM module is derived from [\[17\].](#page-13-2) For details, see Chapter [7.2.1.](#page-26-3) The AUTOSAR COM module provides signal gateway functionality. For details, see

Provision of signal oriented data interface for the users (e.g. RTE, SwCluC)

Unpacking of received I-PDUs and provision of received signals to the users

 Routing of signals from received I-PDUs into I-PDUs to become transmitted Routing of signal groups from received I-PDUs into I-PDUs to become

Communication transmission control (start/ stop of I-PDU groups)

Guarantee of minimum distances between transmit I-PDUs

Support of two different transmission modes per I-PDU

Monitoring of receive signals (signals timeout)

Provision of init values and update indications

Support of large and dynamic length data types

Filter mechanisms for incoming signals

Different notification mechanisms

11 of 220 Document ID 15: AUTOSAR\_SWS\_COM

Large I-PDU Large I-PDUs are I-Signal-I-PDUs which do not fit into a single L-PDU of the

Large Signal A large signal is a signal that is too large to fit into a single L-PDU of the

underlying communication protocol.

<span id="page-10-0"></span>**2 Acronyms, Abbreviations and Definitions**

DM Deadline Monitoring, for details see Chapter [7.3.6](#page-51-0)

[\[17\]](#page-13-2). See also Chapter [7.3.5.5.](#page-50-0)

For a description see [\[1\]](#page-12-3) Chapter 4.

Confirmation With a Confirmation, the PDU Router reports that a request by the AU-

Group signal A group signal is a signal that is contained in a signal group.

Data Invalid Value Value sent by the AUTOSAR COM module to indicate that the sender side

Indication An Indication is asynchronous information from PDU Router to COM, e.g. to acknowledge that something has been received. Init Value I-PDUs and signals are set to the Init Value by the AUTOSAR COM module after start-up. This value is used until it is overwritten. I-PDU group An I-PDU Group is an arbitrary collection of I-PDUs of the same direction (i.e. send or receive) in the COM module.

internal routing purposes.

<span id="page-10-2"></span>TMC Transmission Mode Condition, see Chapter [7.3.3.2](#page-37-0) TMS Transmission Mode Selector, see Chapter [7.3.3.2](#page-37-0)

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

[7.2.1.](#page-26-3)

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

Message [\[17\]](#page-13-2) uses always the synonym *message*. In AUTOSAR, *message* is replaced by *signal* but with the same meaning. Metadata For some I-PDUs, e.g. J1939 I-PDUs, the payload is extended with additional metadata containing for example the CAN-ID. Notification Information by the AUTOSAR COM module to its users (e.g. RTE, SwCluC), e.g. when new data is available, an error occurred. Signal A signal in the AUTOSAR COM module's context is equal to a message in

Signal group In AUTOSAR, so called complex data types are used. Inside a complex data

Update-bit A mechanism supported by the AUTOSAR COM module with that the re-

[\[17\]](#page-13-2); see also [\[7\]](#page-12-2).

See also [\[7\]](#page-12-2).

Please note that large I-PDUs can also be handled in a more efficient way by LargeDataCOM if they contain just one signal, or if the signals can be (de- )serialized by the RTE. But if the signals have to be treated separately or

type, there are one or more data elements (primitive data types), like in a C struct. The data consistency of such complex data types must be ensured.

The user (e.g. RTE or SwCluC) decomposes the complex data type in single signals and sends them to the AUTOSAR COM module. As these signals altogether need to be treated consistently, they are called *signal group*.

ceiver of a signal/ signal group could identify whether the sender has updated the data in this signal/ signal group before sending. See Chapter [7.9.](#page-66-1)

12 of 220 Document ID 15: AUTOSAR\_SWS\_COM

*Term: Description:*

13 of 220 Document ID 15: AUTOSAR\_SWS\_COM

<span id="page-12-0"></span>**3 Related Documentation**

<span id="page-12-1"></span>**3.1 Deliverables of AUTOSAR** 

<span id="page-12-3"></span>[1] AUTOSAR Layered Architecture

[4] Basic Software UML Model

<span id="page-12-9"></span>[5] Specification of Standard Types

AUTOSAR\_EXP\_VFB.pdf

<span id="page-12-2"></span>[7] Requirements on Communication AUTOSAR\_SRS\_COM.pdf

[8] Software Component Template

AUTOSAR\_SRS\_Gateway.pdf

[11] Specification of Operating System AUTOSAR\_SWS\_OS.pdf

<span id="page-12-5"></span>[13] Specification of RTE Software AUTOSAR\_SWS\_RTE.pdf

<span id="page-12-10"></span>[14] Specification of ECU Configuration

AUTOSAR\_SWS\_PDURouter.pdf

AUTOSAR\_TPS\_SystemTemplate.pdf

AUTOSAR\_TPS\_ECUConfiguration.pdf

<span id="page-12-7"></span>[9] Requirements on Gateway

<span id="page-12-4"></span>[10] Specification of PDU Router

<span id="page-12-8"></span>[12] System Template

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

AUTOSAR\_SWS\_CommunicationStackTypes.pdf

AUTOSAR\_TPS\_SoftwareComponentTemplate.pdf

<span id="page-12-6"></span>[3] General Requirements on Basic Software Modules

[2] Specification of Communication Stack Types

AUTOSAR\_SRS\_BSWGeneral.pdf

AUTOSAR\_MOD\_BSWUMLModel.eap

AUTOSAR\_SWS\_StandardTypes.pdf

[6] Specification of the Virtual Functional Bus

14 of 220 Document ID 15: AUTOSAR\_SWS\_COM

<span id="page-13-2"></span>[17] ISO 17356-4:2005 Road vehicles -- Open interface for embedded automotive

<span id="page-13-5"></span>[18] ISO 17356-6:2006 Road vehicles -- Open interface for embedded automotive

AUTOSAR provides a General Specification on Basic Software modules [\[23\]](#page-13-3) (SWS

Thus, the specification SWS BSW General shall be considered as additional and

applications -- Part 6: OSEK/VDX Implementation Language (OIL)

[15] Specification of Communication Manager AUTOSAR\_SWS\_COMManager.pdf

[19] Specification of CAN Transport Layer

[21] List of Basic Software Modules,

<span id="page-13-6"></span>[22] Generic Structure Template

[20] Specification of FlexRay Transport Layer

AUTOSAR\_TR\_BSWModuleList.pdf

AUTOSAR\_SWS\_BSWGeneral.pdf

**3.2 Related Standards and Norms**

BSW General), which is also valid for COM.

<span id="page-13-1"></span>**3.3 Related Specification**

required specification for COM.

<span id="page-13-4"></span><span id="page-13-0"></span>[24] Specification of Software Cluster Connection

AUTOSAR\_SWS\_CANTransportLayer.pdf

AUTOSAR\_SWS\_FlexRayTransportLayer.pdf

AUTOSAR\_TPS\_GenericStructureTemplate.pdf

AUTOSAR\_SWS\_SoftwareClusterConnection.pdf

applications -- Part 4: OSEK/VDX Communication (COM)

<span id="page-13-3"></span>[23] General Specification of Basic Software Modules

[16] AUTOSAR Basic Software Module Description Template AUTOSAR\_TPS\_BSWModuleDescriptionTemplate.pdf

15 of 220 Document ID 15: AUTOSAR\_SWS\_COM

<span id="page-14-0"></span>**4 Constraints and Assumptions**

**4.2 Applicability to Car Domains**

The AUTOSAR COM module is based on [\[17\].](#page-13-2) Nevertheless not all features of [17] are included and some features are different. See [SWS\\_Com\\_00013](#page-26-4) for a list of not

<span id="page-14-1"></span>**4.1 Limitations**

<span id="page-14-2"></span>included features.

No restrictions.

«module» **ComM**

**Com\_Init**

16 of 220 Document ID 15: AUTOSAR\_SWS\_COM

<span id="page-15-0"></span>**5 Dependencies to Other Modules**

«module» **Com**

«module» **PduR**

**PduR\_Com**

«mandatory»

«realize»

**Com\_Cbk**

«realize»

«use»

«use optionally»

**Figure 1: AUTOSAR COM module's context view**

The AUTOSAR COM module uses the union of both sets of PDU Router's upper layer module APIs. That is the APIs for upper layer modules that uses TP and the APIs for upper layer modules that do not use TP. This is necessary since the AU-TOSAR COM module transports I-PDUs either unfragmented via simple L-PDUs or

The following summarizes the functionality of the AUTOSAR COM module needs

**Com\_Types Rte\_Cbk**

«module» **Rte**

«use»

«realize»

communication stack, see **[Figure 1](#page-15-2)**.

**cmp Com Context View**

«module» **SwCluC ComProxy Low**

> «module» **Det**

<span id="page-15-2"></span><span id="page-15-1"></span>**5.1 PDU Router**

fragmented via TP.

from the underlying layer PDU Router:

**Det\_ReportError**

«optional»

«use»

«realize»

 **SwCluC\_Com\_Cbk**

This chapter lists all the features from other modules that are used by the AUTOSAR COM module and functionalities that are provided by the AUTOSAR COM module to other modules. For the placement of the AUTOSAR COM module in the

«use»

«realize»

AUTOSAR CP R21-11

«module» **BswM**

17 of 220 Document ID 15: AUTOSAR\_SWS\_COM

Indication of incoming I-PDUs

AUTOSAR COM module

<span id="page-16-1"></span>**5.2.1 Runtime Environment (RTE)**

<span id="page-16-2"></span>ule. For further information, see [\[13\].](#page-12-5)

For further information, see [\[24\].](#page-13-4)

**5.2 Com Users**

**5.2.2 SwCluC**

COM module.

Buffer handling for TP communication

<span id="page-16-0"></span>PDU Router. For further information, see [\[10\].](#page-12-4)

has been sent by the communication controller

Sending interface for outgoing I-PDUs including the confirmation if an I-PDU

Trigger interface to enable the PDU router to cause a transmission from the

Chapter [7.5](#page-61-0) and Chapter [9.1](#page-130-1) include a detailed description of the interfaces to the

The RTE uses the capabilities of the AUTOSAR COM module to send and receive signals. In AUTOSAR, the RTE is the higher layer above the AUTOSAR COM mod-

SwCluC establishes inter-Software Cluster connection for exchanging (both providing and consuming) signals and signal groups. The Com users in Applicative Software Clusters can access the signals and signal groups via the SwCluC Com High Proxy. In the Host Software Cluster the SwCluC Com Low Proxy has the interface to the

Hence, the SwCluC Com Low Proxy provides callbacks for Signal- and Signal Group reception and transmission. It can also invoke the COM APIS for Signal reception and transmission. The existence of the SwCluC callbacks is configuration dependent.

18 of 220 Document ID 15: AUTOSAR\_SWS\_COM

<span id="page-17-0"></span>**6 Requirements Traceability**

SRS\_BSW\_00003 All software modules shall

on information

SRS\_BSW\_00005 Modules of the µC Abstraction

SRS\_BSW\_00006 The source code of software

dependent.

SRS\_BSW\_00009 All Basic SW Modules shall be

SRS\_BSW\_00010 The memory consumption of all

platforms.

SRS\_BSW\_00161 The AUTOSAR Basic Software

SRS\_BSW\_00162 The AUTOSAR Basic Software

SRS\_BSW\_00164 The Implementation of interrupt

SRS\_BSW\_00167 All AUTOSAR Basic Software

SRS\_BSW\_00168 SW components shall be tested

abstraction layer

SRS\_BSW\_00101 The Basic Software Module

common standard.

initialization function

are linked to SWS\_Com\_00999.

The following table references the requirements specified in [\[3\],](#page-12-6) [\[7\],](#page-12-2) [\[17\]](#page-13-2) and [\[9\]](#page-12-7) and links to the fulfillment of these. Requirements that are not fulfilled by this document

SWS\_Com\_00426

SWS\_Com\_00999

SWS\_Com\_00999

SWS\_Com\_00999

SWS\_Com\_00999

SWS\_Com\_00850

SWS\_Com\_00999

SWS\_Com\_00999

SWS\_Com\_00999

SWS\_Com\_00497

SWS\_Com\_00999

SWS\_Com\_00015, SWS\_Com\_00059, SWS\_Com\_00098, SWS\_Com\_00117, SWS\_Com\_00128, SWS\_Com\_00217, SWS\_Com\_00432, SWS\_Com\_00484,

**Requirement Description Satisfied by**

provide version and identificati-

Layer (MCAL) may not have hard coded horizontal interfaces

modules above the µC Abstraction Layer (MCAL) shall not be processor and compiler

documented according to a

Basic SW Modules shall be documented for a defined configuration for all supported

shall be able to initialize variables and hardware in a separate

shall provide a microcontroller abstraction layer which provides a standardized interface to higher software layers

shall provide a hardware

plex drivers or modules

service routines shall be done by the Operating System, com-

Modules shall provide configuration rules and constraints to enable plausibility checks

by a function defined in a common API in the Basis-SW

SWS\_Com\_00999

SWS\_Com\_00999

SWS\_Com\_00609

SWS\_Com\_00999

SWS\_Com\_00999

SWS\_Com\_00999

SWS\_Com\_00999

SWS\_Com\_00999

SWS\_Com\_00999

SWS\_Com\_00999

SWS\_Com\_00999

SWS\_Com\_00999

SWS\_Com\_00194

19 of 220 Document ID 15: AUTOSAR\_SWS\_COM

SRS\_BSW\_00170 The AUTOSAR SW Compo-

demands

SRS\_BSW\_00171 Optional functionality of a Ba-

SRS\_BSW\_00301 All AUTOSAR Basic Software

SRS\_BSW\_00302 All AUTOSAR Basic Software

modules

SRS\_BSW\_00306 AUTOSAR Basic Software

SRS\_BSW\_00307 Global variables naming convention

SRS\_BSW\_00308 AUTOSAR Basic Software

the C file

SRS\_BSW\_00309 All AUTOSAR Basic Software

keyword

ne

SRS\_BSW\_00314 All internal driver modules shall

SRS\_BSW\_00321 The version numbers of AUTO-

specific rules

SRS\_BSW\_00325 The runtime of interrupt service

be kept short

SRS\_BSW\_00328 All AUTOSAR Basic Software

tion of code

status information

SRS\_BSW\_00331 All Basic Software Modules

time

nents shall provide information about their dependency from faults, signal qualities, driver

sic-SW component that is not required in the ECU shall be configurable at pre-compile-

Modules shall only import the

Modules shall only export information needed by other

Modules shall be compiler and

Modules shall not define global data in their header files, but in

Modules shall indicate all global data with read-only purposes by explicitly assigning the const

SRS\_BSW\_00312 Shared code shall be reentrant SWS\_Com\_00321

separate the interrupt frame definition from the service routi-

SAR Basic Software Modules shall be enumerated according

routines and functions that are running in interrupt context shall

SRS\_BSW\_00327 Error values naming convention SWS\_Com\_00442

Modules shall avoid the duplica-

shall strictly separate error and

SRS\_BSW\_00333 For each callback function it SWS\_Com\_00999

necessary information

platform independent

SWS\_Com\_00999

SWS\_Com\_00819

SWS\_Com\_91014

SWS\_Com\_00999

SWS\_Com\_00432

SWS\_Com\_00999

SWS\_Com\_00865

SWS\_Com\_00999

SWS\_Com\_00432

SWS\_Com\_00999

SWS\_Com\_00442

SWS\_Com\_00468, SWS\_Com\_00491, SWS\_Com\_00536, SWS\_Com\_00554, SWS\_Com\_00555, SWS\_Com\_00556, SWS\_Com\_91016, SWS\_Com\_91017, SWS\_Com\_91018, SWS\_Com\_91019, SWS\_Com\_91020, SWS\_Com\_91021

SWS\_Com\_00468, SWS\_Com\_00491, SWS\_Com\_00536, SWS\_Com\_00554, SWS\_Com\_00555, SWS\_Com\_00556, SWS\_Com\_91016, SWS\_Com\_91017, SWS\_Com\_91018, SWS\_Com\_91019, SWS\_Com\_91020, SWS\_Com\_91021

SWS\_Com\_00129, SWS\_Com\_00130

20 of 220 Document ID 15: AUTOSAR\_SWS\_COM

shall be specified if it is called from interrupt context or not

shall provide an XML file that contains the meta data

contains all needed informa-

rent instances of BSW drivers

and constants shall be placed and organized in a standard

target and compiler specific scope shall be placed and organized in a single type hea-

tions implemented by AUTO-SAR Basic Software Modules

Modules callback functions shall avoid return types other

Modules callback functions are allowed to have parameters

dized keywords of compiler specific scope shall be placed and organized in a compiler specific type and keyword

Modules shall not return spe-

than void if possible

link-time configuration

SRS\_BSW\_00334 All Basic Software Modules

SRS\_BSW\_00335 Status values naming conventi-

SRS\_BSW\_00336 Basic SW module shall be able to shutdown

SRS\_BSW\_00337 Classification of development errors

SRS\_BSW\_00341 Module documentation shall

SRS\_BSW\_00344 BSW Modules shall support

SRS\_BSW\_00347 A Naming seperation of diffe-

SRS\_BSW\_00348 All AUTOSAR standard types

SRS\_BSW\_00353 All integer type definitions of

SRS\_BSW\_00358 The return type of init() func-

shall be void

SRS\_BSW\_00359 All AUTOSAR Basic Software

SRS\_BSW\_00360 AUTOSAR Basic Software

SRS\_BSW\_00361 All mappings of not standar-

header

SRS\_BSW\_00369 All AUTOSAR Basic Software

der

shall be in place

type header file

tions

on

SWS\_Com\_00999

SWS\_Com\_00865

SWS\_Com\_00999

SWS\_Com\_00999

SWS\_Com\_00999

SWS\_Com\_00432

SWS\_Com\_00426

SWS\_Com\_00999

SWS\_Com\_00999

SWS\_Com\_00999

SWS\_Com\_00999

SWS\_Com\_00999

SWS\_Com\_00999

SWS\_Com\_00669, SWS\_Com\_00670

SWS\_Com\_00432, SWS\_Com\_00825

SWS\_Com\_00432, SWS\_Com\_91014

21 of 220 Document ID 15: AUTOSAR\_SWS\_COM

cific development error codes

return a module specific types

specifications shall specify which other configuration files from other modules they use at

specifications shall specify at least in the description which other modules they require

SRS\_BSW\_00385 List possible error notifications SWS\_Com\_00442

configuration for detecting an

post-build configuration

multiple configuration sets

de a function to read out the version information of a dedicated module implementation

symbols are defined by the Dem module and shall be retrieved by the other BSW modules from Dem configuration

the instances of BSW modules

ter to a configuration structure

initialized shall be configurable

SW-C shall report error events only after the DEM is fully ope-

interfaces shall be describable with the means of the SW-C

least in the description

report wake-up reasons

via the API SRS\_BSW\_00375 Basic Software Modules shall

SRS\_BSW\_00377 A Basic Software Module can

SRS\_BSW\_00378 AUTOSAR shall provide a boolean type

SRS\_BSW\_00383 The Basic Software Module

SRS\_BSW\_00384 The Basic Software Module

SRS\_BSW\_00386 The BSW shall specify the

SRS\_BSW\_00404 BSW Modules shall support

SRS\_BSW\_00405 BSW Modules shall support

SRS\_BSW\_00407 Each BSW module shall provi-

SRS\_BSW\_00409 All production code error ID

SRS\_BSW\_00410 Compiler switches shall have defined values

SRS\_BSW\_00413 An index-based accessing of

shall be done

as single parameter

SRS\_BSW\_00414 Init functions shall have a poin-

SRS\_BSW\_00416 The sequence of modules to be

SRS\_BSW\_00417 Software which is not part of the

rational.

SRS\_BSW\_00423 BSW modules with AUTOSAR

error

SWS\_Com\_00999

SWS\_Com\_00666

SWS\_Com\_00999

SWS\_Com\_00999

SWS\_Com\_00999

SWS\_Com\_00466

SWS\_Com\_00999

SWS\_Com\_00999

SWS\_Com\_00865

SWS\_Com\_91004

SWS\_Com\_00359, SWS\_Com\_00398, SWS\_Com\_00399, SWS\_Com\_00400, SWS\_Com\_00664, SWS\_Com\_00665,

SWS\_Com\_00359, SWS\_Com\_00398, SWS\_Com\_00399, SWS\_Com\_00400,

SWS\_Com\_00820, SWS\_Com\_00821, SWS\_Com\_00822, SWS\_Com\_00825,

SWS\_Com\_00853, SWS\_Com\_00856

SWS\_Com\_00224, SWS\_Com\_00225, SWS\_Com\_00486, SWS\_Com\_00534, SWS\_Com\_00772, SWS\_Com\_91003,

SWS\_Com\_00114, SWS\_Com\_00115, SWS\_Com\_00222, SWS\_Com\_00223, SWS\_Com\_00228, SWS\_Com\_00229, SWS\_Com\_00334, SWS\_Com\_00444, SWS\_Com\_00479, SWS\_Com\_00684, SWS\_Com\_00685, SWS\_Com\_00713, SWS\_Com\_00714, SWS\_Com\_00733, SWS\_Com\_00771, SWS\_Com\_00777, SWS\_Com\_00782, SWS\_Com\_00783, SWS\_Com\_00787, SWS\_Com\_00800,

22 of 220 Document ID 15: AUTOSAR\_SWS\_COM

Template SRS\_BSW\_00424 BSW module main processing

SRS\_BSW\_00425 The BSW module description

SRS\_BSW\_00426 BSW Modules shall ensure data

SRS\_BSW\_00427 ISR functions shall be defined

SRS\_BSW\_00428 A BSW module shall state if its

SRS\_BSW\_00432 Modules should have separate

data path

SRS\_BSW\_00433 Main processing functions are

SRS\_BSW\_00437 Memory mapping shall provide

SRS\_BSW\_00441 Naming convention for type,

SRS\_Com\_00177 AUTOSAR COM and LargeDa-

SRS\_Com\_00192 The AUTOSAR COM module

SRS\_Com\_00218 The AUTOSAR COM module

during runtime

BSW Scheduler

macro and function

configuration stages

order or sequence

enter a wait state

functions shall not be allowed to

template shall provide means to model the defined trigger conditions of schedulable objects

consistency of data which is shared between BSW modules

and documented in the BSW module description template

main processing function(s) has to be executed in a specific

SRS\_BSW\_00429 Access to OS is restricted SWS\_Com\_00999

main processing functions for read/receive and write/transmit

only allowed to be called from task bodies provided by the

the possibility to define RAM segments which are not to be initialized during startup

SRS\_BSW\_00452 Classification of runtime errors SWS\_Com\_91015

taCOM shall support multiple

shall support enabling and disabling reception deadline monitoring of I-PDU groups

shall support starting and stopping multiple I-PDU groups

SWS\_Com\_00822, SWS\_Com\_00840, SWS\_Com\_00871, SWS\_Com\_00877, SWS\_Com\_91001, SWS\_Com\_91002

SWS\_Com\_00055, SWS\_Com\_00059, SWS\_Com\_00061, SWS\_Com\_00062, SWS\_Com\_00067, SWS\_Com\_00117, SWS\_Com\_00310, SWS\_Com\_00324, SWS\_Com\_00577, SWS\_Com\_00578, SWS\_Com\_00702, SWS\_Com\_00703, SWS\_Com\_00704, SWS\_Com\_00705, SWS\_Com\_00706, SWS\_Com\_00801,

SWS\_Com\_00010, SWS\_Com\_00011, SWS\_Com\_00012, SWS\_Com\_00013, SWS\_Com\_00132, SWS\_Com\_00138, SWS\_Com\_00197, SWS\_Com\_00198, SWS\_Com\_00231, SWS\_Com\_00273, SWS\_Com\_00302, SWS\_Com\_00303, SWS\_Com\_00304, SWS\_Com\_00325, SWS\_Com\_00346, SWS\_Com\_00348, SWS\_Com\_00380, SWS\_Com\_00381, SWS\_Com\_00388, SWS\_Com\_00395, SWS\_Com\_00396, SWS\_Com\_00439, SWS\_Com\_00445, SWS\_Com\_00469, SWS\_Com\_00471, SWS\_Com\_00481, SWS\_Com\_00492, SWS\_Com\_00603, SWS\_Com\_00604, SWS\_Com\_00624, SWS\_Com\_00625, SWS\_Com\_00631, SWS\_Com\_00694, SWS\_Com\_00695, SWS\_Com\_00696, SWS\_Com\_00697, SWS\_Com\_00698, SWS\_Com\_00700, SWS\_Com\_00719, SWS\_Com\_00762, SWS\_Com\_00764, SWS\_Com\_00766, SWS\_Com\_00773, SWS\_Com\_00774, SWS\_Com\_00775, SWS\_Com\_00776, SWS\_Com\_00789, SWS\_Com\_00793, SWS\_Com\_00812, SWS\_Com\_00816, SWS\_Com\_00820, SWS\_Com\_00828, SWS\_Com\_00835, SWS\_Com\_00836, SWS\_Com\_00858, SWS\_Com\_00861, SWS\_Com\_00862, SWS\_Com\_00866, SWS\_Com\_00867, SWS\_Com\_00868, SWS\_Com\_00878, SWS\_Com\_00879,

SWS\_Com\_00802

SWS\_Com\_00880

SWS\_Com\_00006

SWS\_Com\_00050, SWS\_Com\_00051, SWS\_Com\_00200, SWS\_Com\_00201, SWS\_Com\_00461, SWS\_Com\_00513, SWS\_Com\_00635, SWS\_Com\_00637, SWS\_Com\_00638, SWS\_Com\_00639, SWS\_Com\_00676, SWS\_Com\_00677, SWS\_Com\_00678, SWS\_Com\_00679, SWS\_Com\_00821, SWS\_Com\_00851, SWS\_Com\_00852, SWS\_Com\_00854, SWS\_Com\_00855, SWS\_Com\_00857,

SRS\_Com\_02030 The AUTOSAR COM module

SRS\_Com\_02037 AUTOSAR COM module shall

SRS\_Com\_02040 AUTOSAR COM and LargeDa-

language

SRS\_Com\_02041 The AUTOSAR module shall

taCOM shall be configured by using XML as configuration

handle complex data types as a

consistent set of data

shall support to detect if a received signal or signal group was updated by the sender

be based on the functionality and APIs of DOC\_ISO\_COM

23 of 220 Document ID 15: AUTOSAR\_SWS\_COM

SWS\_Com\_00882

SWS\_Com\_00015

SWS\_Com\_00123

SWS\_Com\_00124

SWS\_Com\_00884

SWS\_Com\_00883

SWS\_Com\_00790

SWS\_Com\_91021

SWS\_Com\_00279

SWS\_Com\_00881

SWS\_Com\_00001, SWS\_Com\_00475, SWS\_Com\_00647, SWS\_Com\_00869,

SWS\_Com\_00300, SWS\_Com\_00301, SWS\_Com\_00574, SWS\_Com\_00575, SWS\_Com\_00794, SWS\_Com\_00870,

SWS\_Com\_00117, SWS\_Com\_00290, SWS\_Com\_00291, SWS\_Com\_00292, SWS\_Com\_00715, SWS\_Com\_00716

SWS\_Com\_00102, SWS\_Com\_00105, SWS\_Com\_00310, SWS\_Com\_00365, SWS\_Com\_00373, SWS\_Com\_00384, SWS\_Com\_00401, SWS\_Com\_00402, SWS\_Com\_00443, SWS\_Com\_00465, SWS\_Com\_00535, SWS\_Com\_00553, SWS\_Com\_00732, SWS\_Com\_00785,

SWS\_Com\_00099, SWS\_Com\_00203, SWS\_Com\_00557, SWS\_Com\_00642, SWS\_Com\_00643, SWS\_Com\_00645

SWS\_Com\_00007, SWS\_Com\_00221, SWS\_Com\_00352, SWS\_Com\_00472, SWS\_Com\_00580, SWS\_Com\_00674, SWS\_Com\_00675, SWS\_Com\_00810

SWS\_Com\_00536, SWS\_Com\_00680, SWS\_Com\_00681, SWS\_Com\_00682, SWS\_Com\_00717, SWS\_Com\_00718, SWS\_Com\_00859, SWS\_Com\_00860,

SWS\_Com\_00032, SWS\_Com\_00238, SWS\_Com\_00239, SWS\_Com\_00244, SWS\_Com\_00495, SWS\_Com\_00582, SWS\_Com\_00784, SWS\_Com\_00799,

SRS\_Com\_02042 The AUTOSAR COM module

rable value

SRS\_Com\_02043 AUTOSAR COM and LargeDa-

SRS\_Com\_02044 AUTOSAR COM and LargeDa-

SRS\_Com\_02045 AUTOSAR COM and LargeDa-

transmission

SRS\_Com\_02046 The AUTOSAR COM module

SRS\_Com\_02058 The AUTOSAR COM module

SRS\_Com\_02067 AUTOSAR COM and LargeDa-

SRS\_Com\_02077 The AUTOSAR COM module

SRS\_Com\_02078 The AUTOSAR COM module

SRS\_Com\_02079 The AUTOSAR COM module

dated data

SRS\_Com\_02080 The AUTOSAR COM module

request

SRS\_Com\_02082 The AUTOSAR COM module

each I-PDU

version

configuration data

indication function

confirmation function

shall fill unused areas/ bits within an I-PDU with a configu-

taCOM shall provide a receive

taCOM shall provide a transmit

taCOM shall provide a function to request the transmit buffer data for lower layer triggered

shall support immediate and deferred signal based notificati-

shall support deadline monitoring for updated signals/signal groups on receiver side

taCOM shall define rules for checking the consistency of

shall support invalidation of signals at sender side

shall support endianness con-

shall support an optional notification when receiving invali-

shall cancel outstanding repetitions in case of a new send

shall support defining two different transmission modes for

on to its users (e.g.

24 of 220 Document ID 15: AUTOSAR\_SWS\_COM

SWS\_Com\_00135, SWS\_Com\_00305, SWS\_Com\_00308, SWS\_Com\_00330, SWS\_Com\_00392, SWS\_Com\_00467, SWS\_Com\_00478, SWS\_Com\_00494, SWS\_Com\_00602, SWS\_Com\_00734, SWS\_Com\_00739, SWS\_Com\_00741, SWS\_Com\_00742, SWS\_Com\_00743, SWS\_Com\_00767, SWS\_Com\_00768, SWS\_Com\_00769, SWS\_Com\_00770

SWS\_Com\_00032, SWS\_Com\_00245, SWS\_Com\_00605, SWS\_Com\_00677, SWS\_Com\_00678, SWS\_Com\_00679, SWS\_Com\_00763, SWS\_Com\_00799,

SWS\_Com\_00008, SWS\_Com\_00352, SWS\_Com\_00579, SWS\_Com\_00723,

SWS\_Com\_00470, SWS\_Com\_00500, SWS\_Com\_00681, SWS\_Com\_00683, SWS\_Com\_00859, SWS\_Com\_00860

SWS\_Com\_00470, SWS\_Com\_00875,

SWS\_Com\_00290, SWS\_Com\_00291, SWS\_Com\_00292, SWS\_Com\_00333, SWS\_Com\_00738, SWS\_Com\_00744

SWS\_Com\_00754, SWS\_Com\_00755,

SWS\_Com\_00690, SWS\_Com\_00711, SWS\_Com\_00712, SWS\_Com\_00724,

SWS\_Com\_00755, SWS\_Com\_00757, SWS\_Com\_00758, SWS\_Com\_00832

SWS\_Com\_00675, SWS\_Com\_00753

SWS\_Com\_00627, SWS\_Com\_00628, SWS\_Com\_00629, SWS\_Com\_00630, SWS\_Com\_00650, SWS\_Com\_00654, SWS\_Com\_00655, SWS\_Com\_00657, SWS\_Com\_00662, SWS\_Com\_00690, SWS\_Com\_00691, SWS\_Com\_00692, SWS\_Com\_00693, SWS\_Com\_00720, SWS\_Com\_00721, SWS\_Com\_00725, SWS\_Com\_00818, SWS\_Com\_00838, SWS\_Com\_00839, SWS\_Com\_00863,

SWS\_Com\_00759, SWS\_Com\_00760

SWS\_Com\_00813

SWS\_Com\_00829

SWS\_Com\_00876

SWS\_Com\_00756

SWS\_Com\_00754

SWS\_Com\_00874

25 of 220 Document ID 15: AUTOSAR\_SWS\_COM

SRS\_Com\_02083 The AUTOSAR COM module

sion modes

SRS\_Com\_02084 The AUTOSAR COM module

SRS\_Com\_02086 The AUTOSAR COM module

SRS\_Com\_02087 The AUTOSAR COM module

SRS\_Com\_02088 The AUTOSAR COM module

SRS\_Com\_02089 The AUTOSAR COM module

SRS\_Com\_02091 AUTOSAR COM and LargeDa-

rent I-PDUs

SRS\_Com\_02092 The AUTOSAR COM module

SRS\_Com\_02093 Dynamic length signal must be

SRS\_Com\_02094 Dynamic length signals must be of type UINT8n

SRS\_Com\_02095 AUTOSAR COM and LargeDa-

signals

SRS\_Com\_02096 The AUTOSAR COM module

placed last in I-PDU

outs

data

mission modes

shall support multiple transmis-

shall support a configurable signal data based selection mechanism of the two trans-

shall support sign-extension

shall support an optional substitution of received invalidated

shall support substituting the last received value by the init value in case of a signal timeout

shall provide two configurable options to handle signal time-

taCOM shall not support splitting of large signals into diffe-

shall support at most one dynamic length signal per I-PDU

taCOM shall use the TP to fragment and reassemble large

shall not support fragmentation

towards its users(RTE,

SWS\_Com\_00756

SWS\_Com\_00753

SWS\_Com\_00708

SWS\_Com\_91021

SWS\_Com\_00373

SWS\_Com\_00873

SWS\_Com\_00362

SWS\_Com\_00370

SWS\_Com\_00442

SWS\_Com\_00442

SWS\_Com\_00841, SWS\_Com\_00842, SWS\_Com\_00843, SWS\_Com\_00844, SWS\_Com\_00845, SWS\_Com\_00846, SWS\_Com\_00847, SWS\_Com\_00848, SWS\_Com\_00849, SWS\_Com\_00850, SWS\_Com\_00851, SWS\_Com\_00852, SWS\_Com\_00854, SWS\_Com\_00855

SWS\_Com\_00892, SWS\_Com\_91016, SWS\_Com\_91017, SWS\_Com\_91018, SWS\_Com\_91019, SWS\_Com\_91020,

SWS\_Com\_00357, SWS\_Com\_00361,

SWS\_Com\_00377, SWS\_Com\_00539, SWS\_Com\_00598, SWS\_Com\_00872,

SWS\_Com\_00735, SWS\_Com\_00833

SWS\_Com\_00377, SWS\_Com\_00701, SWS\_Com\_00872, SWS\_Com\_00873

26 of 220 Document ID 15: AUTOSAR\_SWS\_COM

SwCluCComProxy)

taCOM shall support dynamical signals with a static maximum

shall distinct normal and large signals via its configuration

shall cancel transmission requests in case of expired

uint8-array based API for signal

taCOM shall support independent development of CP Soft-

be updateable at post-build time

de a mechanism to route individual signals between I-PDUs in

scalable to zero size and zero resource usage when signal routing is not required

tored signal shall be ignored by

handled with signal routing

handled with signal group rou-

SRS\_GTW\_06056 Signal Groups shall be routed SWS\_Com\_00361, SWS\_Com\_00383,

SRS\_GTW\_06061 Routers shall map only signals SWS\_Com\_00360, SWS\_Com\_00361,

SRS\_Com\_02097 AUTOSAR COM and LargeDa-

length

SRS\_Com\_02098 The AUTOSAR COM module

SRS\_Com\_02107 The AUTOSAR COM module

transmissions

SRS\_Com\_02112 AUTOSAR COM shall provide a

SRS\_Com\_02114 AUTOSAR COM and LargeDa-

ware Clusters

SRS\_GTW\_06002 The RoutingConfiguration shall

SRS\_GTW\_06055 The signal gateway shall provi-

a 1:n fashion

SRS\_GTW\_06064 The signal gateway shall be

SRS\_GTW\_06089 The timeout of a deadline moni-

SRS\_GTW\_06098 Signal Gateway Error shall be

SRS\_GTW\_06099 Signal Gateway Error shall be

ting

the Signal Gateway

groups

27 of 220 Document ID 15: AUTOSAR\_SWS\_COM

The *ISO 17356-4:2005 Road vehicles -- Open interface for embedded automotive applications -- Part 4: OSEK/VDX Communication (COM)* is the functional basis of

**[SWS\_Com\_00010]** ⌈The AUTOSAR COM module shall implement all the functionality and all the APIs of [\[17\]](#page-13-2) except the features and APIs mentioned in

**[SWS\_Com\_00011]** ⌈If this AUTOSAR COM specification defines functionality in a different way compared to definitions in [\[17\],](#page-13-2) the AUTOSAR COM module shall implement the functionality defined in this AUTOSAR COM specification.⌋

**[SWS\_Com\_00012]** ⌈The AUTOSAR COM module shall in addition implement all those features, that are defined in this AUTOSAR COM specification and that are not

<span id="page-26-4"></span>**[SWS\_Com\_00013]** ⌈The AUTOSAR COM module may implement the following features of [\[17\].](#page-13-2) If they are implemented in a specific AUTOSAR COM module, the configuration shall disable them by default. This also applies for all other additional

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

<span id="page-26-0"></span>**7 Functional Specification**

<span id="page-26-2"></span>**7.2 General Functionality**

<span id="page-26-3"></span>**7.2.1 AUTOSAR COM basis**

SWS\_Com\_00013.⌋ (SRS\_Com\_02037)

<span id="page-26-1"></span>**7.1 Introduction**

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

See Chapter [8.3.](#page-81-1)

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

28 of 220 Document ID 15: AUTOSAR\_SWS\_COM

The signals sent by the AUTOSAR COM module respectively received by the AU-

**Table 1: Excluded features of [17] in the AUTOSAR COM module**

*feature in [\[17\]](#page-13-2) Rationale related API in [\[17\]](#page-13-2)* RTE, see [\[13\]](#page-12-5)

RTE, see [\[13\]](#page-12-5)

Application modes not needed GetComApplicationMode

 Com\_Init Com\_DeInit

ter [8.3.](#page-81-1)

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

TOSAR COM module could have the values defined in [Table 2.](#page-28-1)

Start-up behavior replaced by

Notification mechanisms TASK,

Network-order message callout

CPU-order message callout

<span id="page-27-0"></span>**7.2.2 Signal Values**

FLAG and EVENT

A valid value after initialization phase, which is sent by the AUTOSAR COM module respectively, received by AUTOSAR COM module.

**Table 2: Possible signal values**

<span id="page-28-2"></span>**[SWS\_Com\_00675]** ⌈The AUTOSAR COM module shall support the following data

The type uint8[n] is mapped to either ComSignalType *UINT8\_N or UINT8\_DYN*.⌋

**[SWS\_Com\_00007]** ⌈The AUTOSAR COM module shall support endianness conversion for all supported signed and unsigned integer data types (see

**[SWS\_Com\_00810]** ⌈The AUTOSAR COM module shall treat non-integer data types (e.g. uint8[n] or float32) either like integer data types of the matching size or leave their contents uninterpreted in case their ComSignalEndianness is configured to

**[SWS\_Com\_00472]** ⌈The AUTOSAR COM module shall interpret opaque data as

For opaque data endianness, conversion has to be configured to *OPAQUE* (see

**[SWS\_Com\_00674]** ⌈The AUTOSAR COM module shall extend the endianness con-

uint8[n] and shall always map it to an n-bytes sized signal.⌋ (SRS\_Com\_02078)

version defined in [\[17\]](#page-13-2) Chapter 2.4 to signed data types.⌋ (SRS\_Com\_02078)

29 of 220 Document ID 15: AUTOSAR\_SWS\_COM

*Signal value Remark*

types:

 boolean uint8 uint16 uint32 uint64 sint8 sint16 sint32 sint64 uint8[n] float32 float64

init value See Chapter [7.3.1.4](#page-34-2) for details. Data invalid value See Chapter [7.3.4](#page-43-0) for details. <value> This is the normal case:

<span id="page-28-1"></span><span id="page-28-0"></span>**7.2.3 Endianness Conversion and Sign Extension**

(SRS\_Com\_02078, SRS\_Com\_02094)

**[SWS\\_Com\\_00675](#page-28-2)**).⌋ (SRS\_Com\_02078)

*OPAQUE*.⌋ (SRS\_Com\_02078)

[ECUC\\_Com\\_00157\)](#page-166-0).

30 of 220 Document ID 15: AUTOSAR\_SWS\_COM

In [\[17\]](#page-13-2) Chapter 2.4 defines the endianness conversion for unsigned data types. The associated configurations can be found in Chapter [10.](#page-134-0) See also [ECUC\\_Com\\_00127](#page-168-0)

**[SWS\_Com\_00829]** ⌈The AUTOSAR COM module shall extend the endianness conversion defined in [\[17\]](#page-13-2) Chapter 2.4 to signals of signal groups.⌋ (SRS\_Com\_02086)

AUTOSAR COM handles signals and group signals equaly with respect to endian-

**[SWS\_Com\_00008]** ⌈The AUTOSAR COM module shall extend received data to the size of the ComSignalType of the receive signal (sign extension).⌋

The platform specific representation of signed data has to be taken into account.

**Example:** A 10-Bit signed signal is received and copied by Com\_ReceiveSignal to a 16-Bit signed integer variable. If (–3)decimal is received, the received 10-Bit signal has a value of 1111111101b. While copying it to the 16-Bit integer variable the value will

**[SWS\_Com\_00723]** ⌈The AUTOSAR COM module shall extend the init value (ComSignalInitValue) of a signal to the size of its ComSignalType.⌋

Note that the AUTOSAR COM module will not need to perform sign extensions on sender side as it is guaranteed that the values to be transmitted will always be sign-

**[SWS\_Com\_00579]** ⌈The AUTOSAR COM module shall not support sign extension

**[SWS\_Com\_00221]** ⌈The AUTOSAR COM module shall perform endianness conversion before the I-PDU callout on sender side. For an overview, see Chapter [7.12.](#page-73-1)⌋

**[SWS\_Com\_00352]** ⌈The AUTOSAR COM module shall perform sign extensions and endianness conversion before performing filtering and notification detection on

**[SWS\_Com\_00580]** ⌈Beside endianness conversion, the AUTOSAR COM module shall not support further conversions for signals with ComSignalType FLOAT32 or FLOAT64. That is endianness conversion shall be supported but complex conversion or normalizations of fractions, exponents, signs or bias values shall not be support-

Negative values of signed data will be mapped correctly.

for float32 and float64 data types.⌋ (SRS\_Com\_02086)

receiver side.⌋ (SRS\_Com\_02078, SRS\_Com\_02086)

be extended to 1111111111111101b.

extended. See also [SWS\\_Com\\_00785.](#page-205-2)

and [ECUC\\_Com\\_00157.](#page-166-0)

ness conversion.

(SRS\_Com\_02086)

(SRS\_Com\_02086)

(SRS\_Com\_02078)

ed.⌋ (SRS\_Com\_02078)

31 of 220 Document ID 15: AUTOSAR\_SWS\_COM

**[SWS\_Com\_00694]** ⌈The AUTOSAR COM module shall evaluate each filtering con-

**[SWS\_Com\_00695]** ⌈The AUTOSAR COM module shall filter out signals only at

**[SWS\_Com\_00602]** ⌈The AUTOSAR COM module shall use filtering mechanisms on sender side for Transmission Mode Conditions (TMC) but it shall not filter out signals

The AUTOSAR COM module only provides the following ComFilterAlgorithms of that

To reduce complexity the AUTOSAR COM module does not support all filters defined in [\[17\].](#page-13-2) The not supported filters are either obsolete or special cases of other filters. For example, the filter *NEW\_IS\_DIFFERENT* is a special case of *MASKED\_NEW\_-*

**[SWS\_Com\_00325]** ⌈The AUTOSAR COM module shall support all filter mechanisms listed in [ECUC\\_Com\\_00146,](#page-146-1) considering the exceptions defined in

<span id="page-30-1"></span>**[SWS\_Com\_00380]** ⌈For signals with ComSignalType *FLOAT32*, *FLOAT64*, *UINT8\_N* or *UINT8\_DYN*, the AUTOSAR COM module shall only support ComFilterAlgorithm configured to *ALWAYS, NEVER* or ONE\_EVERY\_N.⌋

<span id="page-30-2"></span>**[SWS\_Com\_00439]** ⌈For signals with ComSignalType configured to *BOOLEAN*, the

AUTOSAR COM module shall only support ComFilterAlgorithm configured to:

For Transmission Mode Selection (TMS) see Chapters [7.3.3.2](#page-37-0) and [7.3.3.3.](#page-39-0)

<span id="page-30-0"></span>**7.2.4 Filtering**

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

[SWS\\_Com\\_00380](#page-30-1) and [SWS\\_Com\\_00439.](#page-30-2)⌋ (SRS\_Com\_02037)

receiver side.⌋ (SRS\_Com\_02037)

on sender side.⌋ (SRS\_Com\_02083)

 *MASKED\_NEW\_EQUALS\_X MASKED\_NEW\_DIFFERS\_X*

 *NEW\_IS\_WITHIN NEW\_IS\_OUTSIDE ONE\_EVERY\_N*

32 of 220 Document ID 15: AUTOSAR\_SWS\_COM

**[SWS\_Com\_00231]** ⌈In the case of ComFilterAlgorithm is configured to

**[SWS\_Com\_00764]** ⌈For signals and group signals with ComBitSize configured to 0, the AUTOSAR COM module shall not support the filter algorithm *Masked\_New\_-*

**[SWS\_Com\_00866]** ⌈In case the configured filter condition is MASKED\_- NEW\_DIFFERS\_X, MASKED\_NEW\_EQUALS\_X, NEW\_IS\_OUTSIDE or NEW\_IS\_- WITHIN, the AUTOSAR COM module shall calculate the reception filter by using only

**[SWS\_Com\_00273]** ⌈If the AUTOSAR COM module filters out a signal on receiver side, i.e. filter condition evaluates to false, the AUTOSAR COM module shall discard that signal and shall not process it. See also [SWS\\_Com\\_00303.](#page-31-0)⌋ (SRS\_Com\_02037)

**[SWS\_Com\_00836]** ⌈If the AUTOSAR COM module filters out a group signal on receiver side, i.e. filter condition evaluates to false, the AUTOSAR COM module shall

**[SWS\_Com\_00132]** ⌈The AUTOSAR COM module shall support the filtering mechanisms as defined in [ECUC\\_Com\\_00146](#page-146-1) also for signed data types.⌋

In the case a filter is evaluated before a send-API has written the corresponding signal, there needs to be a way to determine the filter state of this signal. Some of the filters require a *new\_value* to evaluate the filter. However, this is only available after the signal has been updated using a send-API. Therefore, it is necessary to define the value used by the filter for *new\_value* in the period before the first send takes

**[SWS\_Com\_00603]** ⌈The AUTOSAR COM module shall set the *old\_value* of the filtering mechanisms for each signal to the ComSignalInitValue [\(ECUC\\_Com\\_00170\)](#page-166-1)

**[SWS\_Com\_00604]** ⌈Until the application has not updated the *new\_value* of the filtering mechanisms for a signal, the AUTOSAR COM module shall use the ComSig-

The next two requirements clarify the definitions of [\[17\]](#page-13-2) according to the update of the

**[SWS\_Com\_00302]** ⌈If the AUTOSAR COM module evaluates a filter for a signal to true, (value is not filtered out) then the AUTOSAR COM module shall place the value

<span id="page-31-0"></span>**[SWS\_Com\_00303]** ⌈When a value is being filtered, if the filter does not allow the passage of the value (i.e. the filter evaluates to false) then the AUTOSAR COM module shall not place that value into *old\_value* (as defined in [\[17\]\)](#page-13-2).⌋

during start-up. See also [\[17\].](#page-13-2)⌋ (SRS\_Com\_02037)

*ONE\_EVERY\_N*, the AUTOSAR COM module shall

nalInitValue as the *new\_value* for that signal.⌋ (SRS\_Com\_02037)

of that signal into *old\_value* (as defined in [\[17\]\)](#page-13-2).⌋ (SRS\_Com\_02037)

discard the whole signal group and shall not process it.⌋ (SRS\_Com\_02037)

the least significant ComBitSize bits of the filter parameters.⌋ (SRS\_Com\_02037)

*Differs\_Masked\_Old.*⌋ (SRS\_Com\_02037)

(SRS\_Com\_02037)

*old\_value* of filters.

(SRS\_Com\_02037)

place.

33 of 220 Document ID 15: AUTOSAR\_SWS\_COM

set OCCURRENCE to zero when OCCURRENCE == PERIOD

For definition of OCCURRENCE, FILTER, OFFSET and PERIOD see [\[17\].](#page-13-2)

then more than one signal must pass through the filter before it returns true.

true, the OCCURRENCE is also set to zero, see [SWS\\_Com\\_00787.](#page-46-0)

Configuring ComFilterAlgorithm to *ONE\_EVERY\_N* for a signal has the effect that the signal is passed by the filter (i.e. the filter returns true) once every PERIOD calls of the filter. If the OFFSET parameter is zero then the first time the filter is used the signal is allowed to pass (i.e. filter returns true). If the OFFSET is greater than zero

In case the I-PDU is started by Com\_IpduGroupStart with parameter initialize set to

The associated configuration items can be found in Chapter [10,](#page-134-0) see

**[SWS\_Com\_00793]** ⌈For a signal with a configured reception filter MASKED\_NEW\_DIFFERS\_MASKED\_OLD, the AUTOSAR COM module shall treat the first value received for this signal after a reception deadline monitoring timeout occurred for this signal the same way as if the value has passed the filter criteria.⌋

Hence, the AUTOSAR COM module will let pass any value for the filter MASKED\_NEW\_DIFFERS\_MASKED\_OLD after an RX deadline timeout for the

The AUTOSAR COM module provides an integrated Signal Gateway for forwarding

The routing relations are be statically configured via the ComGwMapping configura-

As shown in [Figure 4](#page-75-0) and [Figure 5,](#page-76-0) the integrated Signal Gateway acts as a receiver for all signals or group signals which are configured as a source for gatewayed sig-

After the Signal Gateway received signal or group signals for routing, it acts immediately as a sender for these signals or group signals respectively. This is shown in [Figure 3](#page-74-0) and [Figure 5.](#page-76-0) The signal processing does not differ if the integrated Signal

Gateway forwards a signal/ group signal or if a Software Component sends it.

This definition exists to clarify the description of the *ONE\_EVERY\_N* filter in [\[17\].](#page-13-2)

set FILTER to true, when OCCURRENCE == OFFSET

increment OCCURRENCE after filter processing

⌋ (SRS\_Com\_02037)

[ECUC\\_Com\\_00339.](#page-146-2)

(SRS\_Com\_02037)

<span id="page-32-0"></span>associated I-PDU.

nals.

**7.2.5 Signal Gateway**

signals and group signals in a 1:n manner.

tion container (see [ECUC\\_Com\\_00544\)](#page-189-1).

34 of 220 Document ID 15: AUTOSAR\_SWS\_COM

Since the gateway relations are statically configured, an optimized Signal Gateway might skip some processing stages for concrete configurations. For example, the endianness conversion is not necessary in certain cases. Of course, such optimizations should not lead to any different logical behavior or different representations on the target bus. Optimizations may only be introduced to increase the Signal Gate-

As shown in [Figure 4](#page-75-0) a received signal or group signal might be received on the local

[Figure 3](#page-74-0) and [Figure 4](#page-75-0) show shadow buffers only for group signals that are received by the RTE. The integrated Signal Gateway has of course to ensure to handle group signals consistently but there is no predetermined way in which this must be imple-

**[SWS\_Com\_00370]** ⌈The Signal Gateway of the AUTOSAR COM module shall scale

<span id="page-33-2"></span>**[SWS\_Com\_00217]** ⌈The AUTOSAR COM module shall initialize each I-PDU during execution of Com\_Init (SWS\_Com\_00432), firstly byte wise with the ComTxIPduUnusedAreasDefault value and then bit wise according to initial values (ComSignalInitValue) of the contained signals and the update-bits (see

The C initialization code, also known as *start-up code*, initializes global and static variables with the initial values. It must be executed before any call of an AUTOSAR

**[SWS\_Com\_00128]** ⌈The AUTOSAR COM module's initialization function Com\_Init (SWS\_Com\_00432) shall initialize all internal data that is not yet initialized by the

This initialization chapter is not complete. Details about initialization of some AU-TOSAR COM module's features are described within the different feature chapters.

<span id="page-33-0"></span>down to no size if no signal routing functionality is needed.⌋ (SRS\_GTW\_06064)

This chapter describes the actions that will be performed during Com\_Init.

ECU and be a source for a gateway action at the same time.

way's performance.

**7.3 Normal Operation**

<span id="page-33-1"></span>**7.3.1 Start-Up Behavior**

**7.3.1.1 Preconditions**

COM module's service.

**7.3.1.2 Initialization**

[SWS\\_Com\\_00117\)](#page-34-3).⌋ (SRS\_BSW\_00101)

*start-up code* e.g. C-structs.⌋ (SRS\_BSW\_00101)

mented.

35 of 220 Document ID 15: AUTOSAR\_SWS\_COM

Explemary communication use cases that the AUTOSAR COM module can deal with

**7.3.1.3 Initialization of Not Used Areas of an I-PDU**

**7.3.1.4 Initialization of Signals and Update-Bits**

<span id="page-34-2"></span>(SRS\_BSW\_00101, SRS\_Com\_02042)

**7.3.1.5 Initialization of I-PDU Groups**

signal.

SRS\_Com\_02058)

<span id="page-34-0"></span>(SRS\_Com\_00218)

**7.3.2 De-Initialization**

**7.3.3 Communication Modes**

are shown in Chapter [12.](#page-211-0)

**[SWS\_Com\_00015]** ⌈The AUTOSAR COM module shall fill not used areas within an I-PDU with a value determined by configuration parameter ComTxIPduUnusedAreasDefault [\(ECUC\\_Com\\_00017\)](#page-158-1) e.g. 0xFF.⌋

**[SWS\_Com\_00098]** ⌈The AUTOSAR COM module shall initialize each signal of n-bit sized signal type on sender and receiver side with the lower n-bits of its configuration

The configured ComSignalInitValues [\(ECUC\\_Com\\_00170\)](#page-166-1) are also used for the

The ComSignalInitValue [\(ECUC\\_Com\\_00170\)](#page-166-1) of a signal can be identical to its ComSignalDataInvalidValue [\(ECUC\\_Com\\_00391\)](#page-165-0). These can be different for each

<span id="page-34-3"></span>**[SWS\_Com\_00117]** ⌈The AUTOSAR COM module shall clear all update-bits during initialization. See also [SWS\\_Com\\_00059.](#page-67-1)⌋ (SRS\_BSW\_00101, SRS\_Com\_02030,

<span id="page-34-4"></span>**[SWS\_Com\_00444]** ⌈By default, all I-PDU groups shall be in the state stopped and they shall not be started automatically by a call to Com\_Init (SWS\_Com\_00432).⌋

The AUTOSAR COM module provides the API function Com\_DeInit (SWS\_Com\_00130) for de-initialization of the COM layer. This means, after deinitialization of the layer, no communication via the AUTOSAR COM module is possi-

This chapter defines the signal flow in the AUTOSAR COM module. It further defines the different transmission modes provided by the AUTOSAR COM module. Chapter [7.3.3.2](#page-37-0) defines a mechanism to switch between two transmission modes for one

<span id="page-34-1"></span>ble and all started I-PDU groups are stopped, see also [SWS\\_Com\\_00129.](#page-83-0)

I-PDU. The replication of signals is defined in Chapter [7.3.3.4.](#page-41-0)

parameter ComSignalInitValue [\(ECUC\\_Com\\_00170\)](#page-166-1).⌋ (SRS\_BSW\_00101)

initialization of the signal in the related I-PDU; see [SWS\\_Com\\_00217.](#page-33-2)

36 of 220 Document ID 15: AUTOSAR\_SWS\_COM

<span id="page-35-0"></span>**7.3.3.1 Transfer Properties and I-PDU Transmission Mode**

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

[7.3.3.4.](#page-41-0)

PDU.⌋ ( SRS\_Com\_02083)

37 of 220 Document ID 15: AUTOSAR\_SWS\_COM

to the locally stored (last sent or init) in length or value.⌋ (SRS\_Com\_02083)

**[SWS\_Com\_00135]** ⌈The AUTOSAR COM module shall not initiate transmissions for I-PDUs that have the ComTxModeMode [\(ECUC\\_Com\\_00137\)](#page-186-0) *NONE*.⌋

It is possible to request I-PDUs with ComTxModeMode *NONE* via Com\_Trigger-

A pending signal associated with an I-PDU is transmitted if the I-PDU's transmission is triggered for any reason. For example, if a signal with ComTransferProperty *TRIGGERED* within the same I-PDU is sent or the I-PDU sending is scheduled be-

The bus-timing of I-PDUs can be controlled by send requests of the users (e.g. RTE, SwCluC) in combination with the transmission mode and the transfer property as described above. Additionally, the PDU Router, especially in case of FlexRay and LIN, can control it with the service Com\_TriggerTransmit. In the latter case, the PDU

The function Com\_TriggerTransmit can be called for any I-PDU regardless of its transmission mode. This allows LIN and FlexRay to use all the available transmission modes, particularly for sporadic communication. The NM also uses this mechanism

In AUTOSAR COM also signal groups and group signals may have a transfer property, defining in combination with the transmission mode, if the I-PDU is sent out in

**[SWS\_Com\_00741]** ⌈At any send request of a signal group with ComTransferProperty *TRIGGERED* assigned to an I-PDU with ComTxModeMode *DIRECT* or *MIXED*, the AUTOSAR COM module shall immediately (within the next main function at the latest) initiate ComTxModeNumberOfRepetitions plus one transmissions of the as-

**[SWS\_Com\_00769]** ⌈At any send request of a signal group with ComTransferProperty *TRIGGERED\_WITHOUT\_REPETITION* assigned to an I-PDU with ComTx-ModeMode *DIRECT* or *MIXED*, the AUTOSAR COM module shall initiate one transmission of the assigned I-PDU within the next main function at the latest.⌋

**[SWS\_Com\_00742]** ⌈Regarding signal groups with ComTransferProperty *TRIG-GERED\_ON\_CHANGE* which do not contain any signals that have an own

At any send request of such a signal group assigned to an I-PDU with ComTx-ModeMode *DIRECT* or *MIXED*, the AUTOSAR COM module shall immediately (within the next main function at the latest) initiate ComTxModeNumberOfRepetitions plus one transmissions of the assigned I-PDU, if at least one new sent group signal differs

Router requests I-PDUs to be sent from the AUTOSAR COM module.

case of an update of a signal group or group signal, respectively.

cause of ComTxModeMode *PERIODIC* or *MIXED*.

(SRS\_Com\_02083)

<span id="page-36-0"></span>to send user data.

(SRS\_Com\_02083)

7.3.3.1.2 **Signal Groups**

signed I-PDU.⌋ (SRS\_Com\_02083)

ComTransferProperty configured:

Transmit.

38 of 220 Document ID 15: AUTOSAR\_SWS\_COM

**[SWS\_Com\_00743]** ⌈Regarding signal groups with ComTransferProperty *TRIGGERED\_ON\_CHANGE* which contain any signals that have an own ComTrans-

At any send request of such a signal group assigned to an I-PDU with ComTxModeMode *DIRECT* or *MIXED*, the AUTOSAR COM module shall immediately (within the next main function at the latest) initiate ComTxModeNumberOfRepetitions plus one transmissions of the assigned I-PDU, if at least one new sent group signal configured with ComTransferProperty *TRIGGERED\_ON\_CHANGE* differs to

**[SWS\_Com\_00770]** ⌈At a send request of a signal group with ComTransferProperty *TRIGGERED\_ON\_CHANGE\_WITHOUT\_REPETITION* assigned to an I-PDU with ComTxModeMode *DIRECT* or *MIXED*, the AUTOSAR COM module shall immediately (within the next main function at the latest) initiate one transmission of the assigned I-PDU, if at least one new sent group signal differs to the locally stored (last

I-PDUs carry signals. Because an I-PDU can contain more than one signal, in the following, a method is defined to derive the I-PDU's transmission mode from the state

The AUTOSAR COM module allows configuring statically two different transmission modes for each I-PDU (see [SWS\\_Com\\_00032\)](#page-38-0). The transmission mode of an I-PDU that is valid at a specific point in time is selected using only the values of the signals

The signals of one I-PDU that contribute to the selection of one of the two transmission modes as well as the conditions used for the selection of the transmission mode

For the selection of the transmission mode, the AUTOSAR COM module treats group

<span id="page-37-1"></span>**[SWS\_Com\_00676]** ⌈For the evalutation of a TMS, the AUTOSAR COM module shall take all those (group) signals into account which configuration include a configured ComFilter container. See included containers of ComSignal and ComGroupSig-

If a signal of an I-PDU with ComIPduDirection configured to *SEND* has a configuration container ComFilter included, the signal is named to *contribute* to the TMS of this I-PDU. If the configuration container for that signal has no assigned configuration

<span id="page-37-2"></span>**[SWS\_Com\_00677]** ⌈If no signal within an I-PDU contributes to the calculation of the TMS, then the AUTOSAR COM module shall evaluate the TMS of this I-PDU as

the locally stored (last sent or init) in length or value.⌋ (SRS\_Com\_02083)

**7.3.3.2 Selection of the Transmission Mode for one specific I-PDU**

<span id="page-37-0"></span>sent or init) in length or value.⌋ (SRS\_Com\_02083)

of the signals that are contained in one specific I-PDU.

are configured statically, see [SWS\\_Com\\_00676.](#page-37-1)

container ComFilter, then it does *not contribute* to a TMS.

true.⌋ (SRS\_Com\_02084, SRS\_Com\_02041)

that are mapped to this I-PDU.

signals like normal signals.

nal.⌋ (SRS\_Com\_02041)

ferProperty configured:

39 of 220 Document ID 15: AUTOSAR\_SWS\_COM

**[SWS\_Com\_00678]** ⌈If the AUTOSAR COM module evaluates the TMC of a contributing signal as true, then the AUTOSAR COM module shall evaluate the TMS as

**[SWS\_Com\_00679]** ⌈If the AUTOSAR COM module evaluates no TMC of a contributing signal as true, then the AUTOSAR COM module shall evaluate the TMS as

**[SWS\_Com\_00605]** ⌈The AUTOSAR COM module shall define a Transmission Mode Selector, for each I-PDU. See definition of TMS above.⌋ ( SRS\_Com\_02084)

**[SWS\_Com\_00245]** ⌈The AUTOSAR COM module shall re-calculate the TMS for an I-PDU, after a contained signal was updated by a call to Com\_SendSignal or

**[SWS\_Com\_00763]** ⌈For the calculation of the transmission mode with the configured condition *MASKED\_NEW\_DIFFERS\_MASKED\_OLD*, the AUTOSAR COM

**[SWS\_Com\_00813]** ⌈For the calculation of the transmission mode with a configured condition *MASKED\_NEW\_DIFFERS\_X*, *MASKED\_NEW\_EQUALS\_X*, *NEW\_IS\_- OUTSIDE* or *NEW\_IS\_WITHIN*, the AUTOSAR COM module shall use all bits of the

Note that a signal with ComFilterAlgorithm configured to *ALWAYS,* will always set the TMS of the respective I-PDU to true. Therefore, care must be taken when defining

<span id="page-38-0"></span>**[SWS\_Com\_00032]** ⌈If the TMS of an I-PDU evaluates to true, then the AUTOSAR COM module shall use the ComTxModeMode defined in configuration container ComTxModeTrue [\(ECUC\\_Com\\_00455\)](#page-188-2) for that I-PDU.⌋ (SRS\_Com\_02082,

**[SWS\_Com\_00799]** ⌈If the TMS for an I-PDU evaluates to false, then the AUTOSAR COM module shall use the ComTxModeMode defined in configuration container ComTxModeFalse [\(ECUC\\_Com\\_00454\)](#page-188-3) for that I-PDU.⌋ (SRS\_Com\_02082,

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

40 of 220 Document ID 15: AUTOSAR\_SWS\_COM

**[SWS\_Com\_00244]** ⌈If a change of the TMS causes a change of the transmission mode for an I-PDU, then the AUTOSAR COM module shall restart the timer for the cycle time of the transmission mode *PERIODIC* and *MIXED*.⌋ (SRS\_Com\_02082)

**[SWS\_Com\_00495]** ⌈When a call to Com\_SendSignal or Com\_SendSignalGroup results into a change of the transmission mode of a started I-PDU to the transmission mode *PERIODIC* or *MIXED*, then the AUTOSAR COM module shall start the new transmission cycle with a call to PduR\_ComTransmit within the next main function at the latest. The transmission shall be initiated regardless of the transfer property of the signal or signal group that caused the transmission mode switch. The minimum delay time shall still be respected. See also Figure 5 *The AUTOSAR COM module's* 

The ComTxModeTimeOffset is not respected. It is only respected by explicit I-PDU transmission mode switches, for example by Com\_IpduGroupStart or

**[SWS\_Com\_00582]** ⌈If a change of the TMS causes a change to the transmission mode *DIRECT,* an immediate (within the next main function at the latest unless shifted due to the MDT) direct/ n-times transmission to the underlying layer shall be initi-

The above requirement clarifies the behavior in case the TMS-switch to ComTx-ModeMode *DIRECT* was triggered by a signal with ComTransferProperty *PENDING*.

If the ComTxModeMode of an I-PDU is configured to *NONE* no transmission will be initiated by AUTOSAR COM. This can be used to prevent transmitting an I-PDU, for

**[SWS\_Com\_00478]** ⌈The AUTOSAR COM module shall send out an I-PDU at most

After a send request from the user (e.g. RTE or SwCluC) for a specific signal, the signal is written to the appropriate I-PDU buffer as defined by configuration, and the selection of the transmission mode of the I-PDUs is done according to Chapter

<span id="page-39-0"></span>once within one call of Com\_MainFunctionTx.⌋ (SRS\_Com\_02083)

**7.3.3.3 Signal Flow and Transmission Mode Selection**

*interaction model for reception*. ⌋ (SRS\_Com\_02082)

example in case the TMS evaluates to false.

Com\_SwitchIpduTxMode.

ated.⌋ (SRS\_Com\_02082)

[Figure 2](#page-40-0) shows the signal flow:

[7.3.3.2.](#page-37-0)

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

41 of 220 Document ID 15: AUTOSAR\_SWS\_COM

<span id="page-40-0"></span>**Figure 2: Logical signal flow in the AUTOSAR COM module shown for two signals (Signal1 and Signal2) that are mapped to one I-PDU (IPDUk)**

Signal 1

Signal 2

Signal based

From RX side – after endianness conversion and sign extension

From RX side – before endianness conversion and sign extension

RX TX

AUTOSAR CP R21-11

Signal 1

IPDU<sup>k</sup>

Signal 2

Signal 3

42 of 220 Document ID 15: AUTOSAR\_SWS\_COM

**[SWS\_Com\_00494]** ⌈If within the transmission mode *MIXED* an N-Times transmission request overlaps with the cyclic part of the mixed transmission the cyclic trans-

<span id="page-41-0"></span>**7.3.3.4 Replication of Signal Transmission Requests**

firmation.⌋ (SRS\_Com\_02083)

request can safely be ignored.

mode and N-Times transmission.

mission mode of [\[17\].](#page-13-2)

stances.

The number of repetitions of transmission requests in the ComTxModeMode *DIRECT* or *MIXED* for a send request by the user (e.g. RTE or SwCluC) is defined by configu-

**[SWS\_Com\_00467]** ⌈If ComRetryFailedTransmitRequests is not set to TRUE and an I-PDU with ComTxModeMode DIRECT or MIXED and ComTxModeNumberOfRepetitions set to 0 is triggered for sending, the AUTOSAR COM module shall invoke PduR\_ComTransmit for this I-PDU just once, independently of the result of the con-

Configuring ComTxModeNumberOfRepetitions to 0 imitates the original direct trans-

**[SWS\_Com\_00279]** ⌈If a new send request is received from the user (e.g. RTE or SwCluC) while sending n transmissions belonging together (e.g. after the 3rd of 5 repetitions, see [SWS\\_Com\\_00305\)](#page-41-1) the AUTOSAR COM module shall cancel the outstanding transmission repetitions and start processing the new request within the next main function at the latest, see Appendix A use-case 4.⌋ (SRS\_Com\_02080)

<span id="page-41-1"></span>**[SWS\_Com\_00305]** ⌈In case of sending an I-PDU with ComTxModeMode *DIRECT* or *MIXED* and ComTxModeNumberOfRepetitions greater than 0, the AUTOSAR COM module shall call PduR\_ComTransmit periodically, with period ComTx-ModeRepetitionPeriod until *ComTxModeNumberOfRepetitions plus one* successful

SWS\_Com\_00305 assumes that CAN does not have a queue for these I-PDUs. There is a race condition in the interaction between the CAN driver, interface and hardware that may cause an extra transmission to occur in certain unlikely circum-

If the underlying layer returns E\_NOT\_OK while an N-Times transmission is in progress, this error notification will be ignored, unless ComRetryFailedTransmitRequests is set to true (see also [SWS\\_Com\\_00773\)](#page-42-0). As [SWS\\_Com\\_00305](#page-41-1) specifies, only confirmed transmissions are counted for the N-Times transmission, erroneous send

If the N-Times transmission is requested in transmission mode *MIXED* after a cyclic transmission of the *MIXED* transmission mode with a pending confirmation, the confirmation of the cyclic transmission will be assigned to the N-Times transmission. In this case, only n-1 transmissions of the new value of the N-Times request are observed. The transmission deadline monitoring timer will then be reset earliest after the N-Times request is completed. This must be respected when configuring the transmission deadline monitoring timer in conjunction with the *MIXED* transmission

confirmations for this send-request are received.⌋ (SRS\_Com\_02083)

ration parameter ComTxModeNumberOfRepetitions [\(ECUC\\_Com\\_00281\)](#page-186-1).

43 of 220 Document ID 15: AUTOSAR\_SWS\_COM

mission shall be counted as the corresponding transmission of the N-Times trans-

**[SWS\_Com\_00392]** ⌈If a transmission deadline monitoring timeout occurs before the N-Times transmission is complete, then the AUTOSAR COM module shall not initiate

The minimum delay time will always be taken into account as defined in [\[17\]](#page-13-2) Chapter

To avoid bursts in start-up a time offset can be configured per I-PDU.

The time between two repetitions is configured by configuration parameter ComTx-

If the transmission mode change leads to the start of the *MIXED* transmission mode by sending a triggered signal and ComTxModeNumberOfRepetitions is configured greater than or equal to 1, then there will be at least ComTxModeNumberOf-Repetitions plus one transmission requests to the PDU Router at the beginning of the

<span id="page-42-0"></span>**[SWS\_Com\_00773]** ⌈If ComRetryFailedTransmitRequests is set to TRUE, the return value of PduR\_ComTransmit shall be evaluated. If the return value of PduR\_ComTransmit is not equal to E\_OK, the AUTOSAR COM Module shall invoke PduR\_ComTransmit for the not sent I-PDU again within the next

SWS\_Com\_00773 may lead to multiple retries for the same failed transmission re-

SWS\_Com\_00773 has no influence on a potential repetition period. Any repetitions

**[SWS\_Com\_00774]** ⌈The AUTOSAR COM module shall start the transmission deadline monitoring independently of possible retries. Subsequent retries shall not affect

**[SWS\_Com\_00775]** ⌈If ComRetryFailedTransmitRequests is set to True and a transmission deadline monitoring timeout occurs for an I-PDU, the AUTOSAR COM module shall expire any pending transmission request for this I-PDU.⌋

further transmissions for this N-Times transmission.⌋ (SRS\_Com\_02083)

mission request.⌋ (SRS\_Com\_02083)

See [ECUC\\_Com\\_00180](#page-187-0) for details.

ModeRepetitionPeriod [\(ECUC\\_Com\\_00282\)](#page-186-2).

**7.3.3.5 Retry Failed Transmission Requests**

Com\_MainFunctionTx.⌋ (SRS\_Com\_02037)

will occur as if no retry had taken place.

*MIXED* transmission mode. See also [SWS\\_Com\\_00305.](#page-41-1)

If the I-PDU is updated in between, the new data will be sent.

SWS\_Com\_00773 is not affected by transmission mode changes.

transmission deadline monitoring.⌋ (SRS\_Com\_02037)

2.3.4.

quest.

(SRS\_Com\_02037)

44 of 220 Document ID 15: AUTOSAR\_SWS\_COM

**[SWS\_Com\_00776]** ⌈The cycle timer for a cyclic transmission shall always start with

The AUTOSAR COM module provides the possibility for the sender to indicate that it is not able to provide a valid value for a corresponding signal, for example in case a sensor is faulty. The AUTOSAR COM module allows defining a ComSignalDataIn-

<span id="page-43-1"></span>**[SWS\_Com\_00099]** ⌈By a call to Com\_InvalidateSignal, the AUTOSAR COM module shall perform internally a Com\_SendSignal with the configured ComSignalData-

The ComTransferProperty and the transmission mode determine the transmission of the ComSignalDataInvalidValue on the bus. The internally performed Com\_Send-Signal with the data invalid value leads to data invalid value to be used as current

The VFB defines only one attribute for a complex data type. Therefore, the best mapping of an invalidated complex data type to an invalidated signal group is to invalidate all group signals of a signal group. Therefore, the user (e.g. RTE or SwCluC) can also request to invalidate the complete signal group by a call to

**[SWS\_Com\_00680]** ⌈If the configured ComSignalDataInvalidValue [\(ECUC\\_Com\\_00391\)](#page-165-0) is received for a signal and the ComDataInvalidAction [\(ECUC\\_Com\\_00314\)](#page-162-0) is configured to *NOTIFY* for this signal, the AUTOSAR COM module shall notify the users (e.g. RTE, SwCluC) via the configured ComInvalidNotification function [\(ECUC\\_Com\\_00315\)](#page-164-0). In this case, no other signal processing like

The reception deadline monitoring timer is also restarted in case of receiving an inva-

**[SWS\_Com\_00681]** ⌈If the configured ComSignalDataInvalidValue [\(ECUC\\_Com\\_00391\)](#page-165-0) is received for a signal and the ComDataInvalidAction [\(ECUC\\_Com\\_00314\)](#page-162-0) is configured to *REPLACE* for this signal, the AUTOSAR COM module shall replace the signal's value by its configured ComSignalInitValue [\(ECUC\\_Com\\_00170\)](#page-166-1). After the replacement, the normal signal processing like filtering and notification shall take place as if the ComSignalInitValue would have been

filtering or the normal signal indication shall take place.⌋ (SRS\_Com\_02079)

The data invalid values are configured per group signal see [ECUC\\_Com\\_00520.](#page-179-1)

<span id="page-43-0"></span>the first transmit attempt.⌋ (SRS\_Com\_02037)

validValue [\(ECUC\\_Com\\_00391\)](#page-165-0) during configuration.

InvalidValue [\(ECUC\\_Com\\_00391\)](#page-165-0).⌋ (SRS\_Com\_02077)

**7.3.4.1 Transmission of an Invalidated Signal**

Com\_InvalidateSignalGroup (SWS\_Com\_00557).

lid signal or signal group, see [SWS\\_Com\\_00738.](#page-53-0)

**7.3.4.2 Reception of an Invalidated Signal**

**7.3.4 Signal Invalidation**

value for filters and TMS.

45 of 220 Document ID 15: AUTOSAR\_SWS\_COM

received instead of the ComSignalDataInvalidValue.⌋ (SRS\_Com\_02079,

**[SWS\_Com\_00682]** ⌈If the configured ComSignalDataInvalidValue [\(ECUC\\_Com\\_00391\)](#page-165-0) is received for at least one group signal of a signal group and the ComDataInvalidAction [\(ECUC\\_Com\\_00314\)](#page-162-0) is configured to *NOTIFY* for this signal group, the AUTOSAR COM module shall notify the users (e.g. RTE, SwCluC) via the configured ComInvalidNotification function [\(ECUC\\_Com\\_00315\)](#page-164-0). In this case, no other signal group/ group signal processing like the normal indication shall take

**[SWS\_Com\_00683]** ⌈If the configured ComSignalDataInvalidValue [\(ECUC\\_Com\\_00391\)](#page-165-0) is received for at least one group signal of a signal group and the ComDataInvalidAction [\(ECUC\\_Com\\_00314\)](#page-162-0), is configured to *REPLACE* for this signal group, the AUTOSAR COM module shall replace all group signals of this signal group by their configured ComSignalInitValue values. After the replacement, the normal signal group/ group signal processing like reception notification shall take place as if the ComSignalInitValue would have been received for all group signals.⌋

**[SWS\_Com\_00717]** ⌈If the configured ComSignalDataInvalidValue is received for a signal and its ComDataInvalidAction is configured to *NOTIFY*, the AUTOSAR COM module shall not store the received ComSignalDataInvalidValue into the signal ob-

The next call to Com\_ReceiveSignal will return the last valid received signal or the

**[SWS\_Com\_00718]** ⌈If the configured ComSignalDataInvalidValue is received for at least one group signal of a signal group and its ComDataInvalidAction is configured to *NOTIFY*, the AUTOSAR COM module shall not store any of the received group

The next call to Com\_ReceiveSignalGroup will copy the last valid received group signals or the ComSignalInitValues in case the signal group was not received yet

ComSignalInitValue in case no signal was received yet respectively.

signals into the signal objects.⌋ (SRS\_Com\_02079)

respectively into the shadow buffer.

SRS\_Com\_02087)

place.⌋ (SRS\_Com\_02079)

(SRS\_Com\_02087)

ject.⌋ (SRS\_Com\_02079)

46 of 220 Document ID 15: AUTOSAR\_SWS\_COM

Since the AUTOSAR COM never stops such an I-PDU implicitely and it is not

assigned to any I-PDU group, such an I-PDU can never be stopped.

<span id="page-45-0"></span>**7.3.5 Handling of I-PDUs**

[\(ECUC\\_Com\\_00710\)](#page-139-0).

TOSAR COM module.

<span id="page-45-3"></span>**7.3.5.1 I-PDU Group Definitions**

For an I-PDU group the following rules apply:

ceive), see [SWS\\_Com\\_00871.](#page-206-6)

(started) it belongs to.⌋ (SRS\_Com\_00218)

need to be resolved at configuration time.

therefore they are started implicitly:

(SRS\_Com\_00218)

1. An I-PDU can belong to any I-PDU group.

ed implicitly (see [SWS\\_Com\\_00840\)](#page-45-2).

2. An I-PDU is active (started) if it belong to a started I-PDU group (see

3. The maximum number of I-PDU groups is pre-compile configurable.

[SWS\\_Com\\_00771\)](#page-45-1) or it does not belong to any I-PDU group and it was start-

4. I-PDU groups may contain only I-PDUs of the same direction (i.e. send or re-

Rules 1 and 3 are supported by the COM configuration. The maximum number of supported I-PDU groups can be configured via ComSupportedIpduGroups

<span id="page-45-1"></span>**[SWS\_Com\_00771]** ⌈An I-PDU is active (started) if at least one I-PDU group is active

For the AUTOSAR COM module, the nesting of I-PDU groups is purely conceptual and must be resolved by an appropriate configuration and/ or usage of the AU-

For example, if an I-PDU "BUS1 RX Function1" belongs to I-PDU group "BUS1 RX" and I-PDU group "BUS1 RX" is included in I-PDU group "BUS1" then I-PDU "BUS1 RX Function1" must also be included in I-PDU group "BUS1". Such dependencies

Once again, the COM module does not know or handle any grouping of I-PDUs. Any I-PDU grouping must be handeld either via configuration or by the calling module.

Further, it is expected that the complete state handling of I-PDU groups is done outside of the AUTOSAR COM module, e.g. within the Basic Software Mode Manager. In case of a state change, the module managing the I-PDU group states consistently starts or stops the I-PDU groups via Com\_IpduGroupStart and Com\_IpduGroupStop.

The state of I-PDUs that are not assigned to any I-PDU group cannot be changed,

<span id="page-45-2"></span>**[SWS\_Com\_00840]** ⌈If an I-PDU is not assigned to any I-PDU group, the AUTOSAR COM shall start this I-PDU within Com\_Init as if it would be started by Com\_IpduGroupStart with parameter Initialize set to true (see Chapter 7.3.5.2).⌋

47 of 220 Document ID 15: AUTOSAR\_SWS\_COM

By default all I-PDU groups are stopped, see [SWS\\_Com\\_00444.](#page-34-4) A call to Com\_Ipdu-

**[SWS\_Com\_00114]** ⌈If an I-PDU is started by Com\_IpduGroupStart, the AUTOSAR COM module shall permit to transmit/ receive its signals and signal groups, see also

<span id="page-46-0"></span>**[SWS\_Com\_00787]** ⌈If an I-PDU is started by Com\_IpduGroupStart, the AUTOSAR

1) ComMinimumDelayTime of I-PDUs in transmission mode *DIRECT* or *MIXED* 2) restart all reception deadline monitoring timers for all signals with a non-zero

3) cancel all transmission deadline monitoring timers and use ComFirstTimeout (if configured) as value when a transmission timer is started the first time after the

5) reset *OCCURRENCE* of filters with ComFilterAlgorithm *ONE\_EVERY\_N*⌋

**[SWS\_Com\_00222]** ⌈If an I-PDU is started by Com\_IpduGroupStart with parameter Initialize set to true, the AUTOSAR COM module shall additionally to

3) old\_value of the filtering mechanisms for each signal to the ComSignalInit-

4) ComTxModeTimePeriod and ComTxModeTimeOffset of I-PDUs in Periodic or

**[SWS\_Com\_00223]** ⌈If an I-PDU is started by Com\_IpduGroupStart, the AUTOSAR COM module shall determine its transmission mode according to its current data

**[SWS\_Com\_00228]** ⌈In some cases, an I-PDU is started by Com\_ IpduGroupStart before all its contained signals have been written. In this case, the AUTOSAR COM module shall use the ComSignalInitValue for the missing signal data.⌋

**[SWS\_Com\_00229]** ⌈When an I-PDU is started and one or more signals in that I-PDU have already been written via one of the send APIs by the upper layer, the AUTOSAR COM module shall use the most recently obtained values to determine

**[SWS\_Com\_00733]** ⌈If an I-PDU is started by Com\_IpduGroupStart and the I-PDU contains signals that have deadline monitoring configured [\(ECUC\\_Com\\_00183,](#page-163-0) [ECUC\\_Com\\_00263\)](#page-168-1), the AUTOSAR COM module shall start the deadline monitoring for these signals independently of the value of the initialize parameter.⌋

COM module shall always initialize the following attributes of this I-PDU:

[SWS\\_Com\\_00787](#page-46-0) initialize the following attributes of this I-PDU: 1) the data of the I-PDU as defined in [SWS\\_Com\\_00217](#page-33-2)

MIXED transmission mode⌋ (SRS\_Com\_00218)

2) the shadow buffers of included signal groups

GroupStart starts an I-PDU group if it was previously stopped.

**7.3.5.2 Starting of I-PDU Groups**

[Table 4.](#page-49-0)⌋ (SRS\_Com\_00218)

I-PDU activation

Value

(SRS\_Com\_00218)

(SRS\_Com\_00218)

content.⌋ (SRS\_Com\_00218)

the TMS of the I-PDU.⌋ (SRS\_Com\_00218)

(SRS\_Com\_00218)

configured ComFirstTimeout

4) all included update-bits shall be cleared

48 of 220 Document ID 15: AUTOSAR\_SWS\_COM

Note, in case an I-PDU is started by Com\_IpduGroupStart and the parameter initialize is set to false, the internal buffers are not changed and the I-PDU contains the last the last set or init values. Particulary, if the I-PDU is started for the first time and initilaize is set to false, the COM operates on the init-values set by Com\_Init.

**[SWS\_Com\_00877]** ⌈If an I-PDU is not part of any I-PDU Group, it is started during the initialization of COM. Its starting transmission mode shall be evaluated according to the ComSignalInitValue of the signals contributing to its TMS.⌋ (SRS\_Com\_00218)

For this case, the evaluation can already be done at configuration time, since the

In order to disable the transmission of an I-PDU, all I-PDU groups containing this I-PDU needs to be stopped. Hence, to implement *listen-only-mode*, all I-PDU groups containing transmission I-PDUs needs to be stopped. Receiving of I-PDUs

**[SWS\_Com\_00334]** ⌈By a call to the functions: Com\_SendSignal, Com\_Send-SignalGroup, or Com\_InvalidateSignal, the AUTOSAR COM module shall update the values of its internal buffers even for stopped I-PDUs. See also [Table 3.](#page-48-0)⌋

If a signal written to a stopped I-PDU would trigger the transmission of this I-PDU if it were not stopped, then this trigger is not stored. After re-starting the corresponding I-PDU group, such an old trigger does not lead to an immediate transmission of the

**[SWS\_Com\_00777]** ⌈If an I-PDU is stopped by Com\_IpduGroupStop, the AUTOSAR COM module shall cancel any outstanding transmission requests for this I-PDU. This includes cancelling any potential retries with respect to ComRetryFailedTransmitRe-

**[SWS\_Com\_00115]** ⌈If an I-PDU is stopped by Com\_IpduGroupStop, the AUTOSAR COM module shall cancel the deadline monitoring for all pending confirmations.⌋

**[SWS\_Com\_00800]** ⌈The AUTOSAR COM module shall ignore any transmit confir-

The AUTOSAR COM module cannot prohibit the invocation of the Com\_Trigger-Transmit function. However, in case of a stopped I-PDU, the function Com\_Trigger-

A call to Com\_IpduGroupStop stops an I-PDU group, if it was previously started.

signals cannot be written before the initialization of COM.

**7.3.5.3 Stopping of I-PDU Groups**

may also be stopped.

(SRS\_Com\_00218)

quests.⌋ (SRS\_Com\_00218)

mations for a stopped I-PDU.⌋ (SRS\_Com\_00218)

Transmit returns E\_NOT\_OK. See [SWS\\_Com\\_00884.](#page-107-0)

(SRS\_Com\_00218)

I-PDU.

49 of 220 Document ID 15: AUTOSAR\_SWS\_COM

**Table 3: Behavior of stopped I-PDUs**

**[SWS\_Com\_00684]** ⌈If an I-PDU is stopped by Com\_IpduGroupStop, the AUTOSAR

**[SWS\_Com\_00713]** ⌈If a large I-PDU is stopped by Com\_IpduGroupStop, the AU-TOSAR COM module shall stop the reception process and ignore the partly received

**[SWS\_Com\_00685]** ⌈If an I-PDU is stopped by Com\_IpduGroupStop, the AUTOSAR

**[SWS\_Com\_00479]** ⌈If an I-PDU is stopped by Com\_IpduGroupStop, the AUTOSAR COM module shall immediately invoke the configured ComErrorNotification [\(ECUC\\_Com\\_00499\)](#page-162-1), for outstanding not confirmed transmitted signals/ signal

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

groups of the stopped I-PDU.⌋ (SRS\_Com\_00218)

[Table 3](#page-48-0) gives an overview of the behavior of stopped I-PDUs:

*Receiver side (RX) Transmitter side (TX)*

<span id="page-48-0"></span>[Table 4](#page-49-0) gives an overview of the behavior of started I-PDUs:

I-PDU. ⌋ (SRS\_Com\_00218)

ately.⌋ (SRS\_Com\_00218)

*Behavior of stopped I-PDUs*

Return code

data

Disable RX deadline monitoring

Com\_ReceiveSignal and

 No action on a Com\_RxIndication to users (e.g. RTE, SwCluC), no storing of the I-PDU

COM\_SERVICE\_NOT\_AVAILABLE on

Com\_ReceiveSignalGroup and the last known value (or init value) is given back as

Normal reaction on

send

Start at 0

**Table 4 Behavior of started I-PDUs**

In order to support both interrupt-driven and polled systems, it can be configured when the signal indication takes place. There are two configurable signal indication modes *IMMEDIATE* and *DEFERRED* configurable via ComIPduSignalProcessing.

**[SWS\_Com\_00300]** ⌈If ComIPduSignalProcessing for an I-PDU is configured to *IM-MEDIATE*, the AUTOSAR COM module shall invoke the configured ComNotifications for the included signals and signal groups within the Com\_RxIndication, or

**[SWS\_Com\_00301]** ⌈If ComIPduSignalProcessing for an I-PDU is configured to *DE-FERRED*, the AUTOSAR COM module shall first copy the relevant data (e.g. configured ComSignal) of the received I-PDU within the Com\_RxIndication function or the related TP reception functions respectively from the PduR into COM. Then the AU-TOSAR COM module shall invoke the configured ComNotifications for the included signals and signal groups asynchronously during the next call to

For ComSignals with dynamic length, the AUTOSAR COM has to consider the con-

If in *DEFERRED* mode a call to Com\_ReceiveSignal is made before the deferred

A sequence chart with both indication options can be found in Chapter [9.3.](#page-133-0) The con-

**[SWS\_Com\_00574]** ⌈When unpacking an I-PDU, the AUTOSAR COM module shall check the received data length (PduInfoPtr->SduLength) and unpack and notify only

figured length according to [ECUC\\_Com\\_00437](#page-167-0) for the buffer allocation.

unpacking takes place, the previous not updated values are returned.

completely received signals via ComNotification.⌋ (SRS\_Com\_02046)

figuration of these modes is defined in [ECUC\\_Com\\_00119.](#page-152-0)

*For periodic (TX)*

Com\_InvalidateSignal, Com\_SendSignal,

Com\_TpTxConfirmation

and Com\_SendSignalGroup

No transmission timeout notification until next

Normal reaction on Com\_TxConfirmation/

Normal reaction on Com\_TriggerTransmit

50 of 220 Document ID 15: AUTOSAR\_SWS\_COM

*Behavior of started I-PDUs*

Com\_TpRxIndication

See [ECUC\\_Com\\_00119.](#page-152-0)

Timeout)

 Reinitialize timeouts if Initialize==true (ComSignalFirstTimeout, ComSignal-

Normal reaction on Com\_RxIndication/

 Normal reaction on Com\_ReceiveSignal, and Com\_ReceiveSignalGroup

<span id="page-49-1"></span><span id="page-49-0"></span>**7.3.5.4 Signal Indication (Unpacking of I-PDUs)**

Com\_MainFunctionRx.⌋ (SRS\_Com\_02046)

Com\_TpRxIndication function respectively.⌋ (SRS\_Com\_02046)

*Receiver side (RX) Transmitter side (TX)*

51 of 220 Document ID 15: AUTOSAR\_SWS\_COM

**[SWS\_Com\_00870]** ⌈In case of receiving a smaller I-PDU than the length derived via the parameter ComPduIdRef, signals with size 0 shall be received if and only if their configured position is less or equal to the received size of the partially received

**[SWS\_Com\_00794]** ⌈In case of receiving of a smaller I-PDU than expected results into receiving a signal without its configured update-bit, the AUTOSAR COM module shall treat this signal as if its update bit was set and interpret such a signal as updat-

If the received I-PDU length is smaller than the configured/ expected I-PDU length, it needs to be prevented that signals are updated partially. On the other hand all com-

**[SWS\_Com\_00575]** ⌈When unpacking an I-PDU, the AUTOSAR COM module shall check the received data length (PduInfoPtr->SduLength) and in case a signal group is received only partially, such a signal group and all included group signals shall not

The above requirement prevents inconsistently received signal groups and therefore

The AUTOSAR COM module does not copy or handle additional received data for

The AUTOSAR COM module only needs to copy and handle received data that is occupied by configured signals with respect to the expected length (expected length is the length of all configured dynamic or static ComSignals including the gaps between the ComSignals). Received data which exceeds the expected length does not

The AUTOSAR COM module inherits the minimum delay timer mechanism as de-

When an I-PDU is started, the MDT is re-initialized. Therefore, the MDT can be vio-

The behavior of the transmission deadline monitoring timer is not affected by any

**[SWS\_Com\_00471]** ⌈No minimum delay time monitoring shall take place, if ComMin-

**[SWS\_Com\_00789]** ⌈If ComEnableMDTForCyclicTransmission (ECUC\_Com\_- 00788) is configured to false, the minimum delay timer shall not be (re)started in the

not configured signals in case the received data length is greater than expected.

pletely received signals should be received and notified to the upper layer.

be unpacked or notified via ComNotification.⌋ (SRS\_Com\_02046)

fined [\[17\].](#page-13-2) This mechanism is clarified and detailed in this chapter.

transmission delay caused by the minimum delay time supervision.

imumDelayTime is omitted or configured to 0.⌋ (SRS\_Com\_02037)

inconsistently received complex data types.

**7.3.5.5 Minimum Delay Timer (MDT)**

lated by stopping and starting I-PDUs rapidly.

I-PDUs with ComTxModeMode PERIODIC

I-PDU.⌋ (SRS\_Com\_02046)

ed.⌋ (SRS\_Com\_02046)

<span id="page-50-0"></span>need to be copied.

following cases:

52 of 220 Document ID 15: AUTOSAR\_SWS\_COM

the cyclic part of I-PDUs with ComTxModeMode MIXED

tions > 0 ⌋ (SRS\_Com\_02037)

delay timer never gets started.

time timer of the included I-PDUs.

<span id="page-51-0"></span>(SRS\_Com\_02037)

**7.3.6 Deadline Monitoring**

Deadline monitoring for signals is defined in [\[17\].](#page-13-2)

repeated transmissions for I-PDUs in case ComTxModeNumberOfRepeti-

In case the minimum delay timer is currently not started, there is no way for the minimum delay timer to expire. Thus, optimized implementations might for example omit monitoring the minimum delay time for periodic I-PDUs completely in case ComEnableMDTForCyclicTransmission is configured to false, since the minimum

**[SWS\_Com\_00698]** ⌈If ComMinimumDelayTime of an I-PDU is configured greater than 0 and ComRetryFailedTransmitRequests is set to *FALSE*, the AUTOSAR COM module shall load and start the minimum delay time counter upon transmission of

**[SWS\_Com\_00828]** ⌈If ComMinimumDelayTime of an I-PDU is configured greater than 0 and ComRetryFailedTransmitRequests is set to *TRUE*, the AUTOSAR COM module shall load and start the minimum delay time counter upon transmission of that I-PDU to the PDU Router via PduR\_ComTransmit only in case

**[SWS\_Com\_00469]** ⌈If ComMinimumDelayTime of an I-PDU is configured greater than 0, the AUTOSAR COM module shall (re-)load an already running and not yet elapsed minimum delay time counter of that I-PDU with ComMinimumDelayTime on

The running minimum delay timer is reloaded upon the reception of a successful TXconfirmation of that I-PDU, unless the transmission was already delayed longer than ComMinimumDelayTime at the reception of the confirmation. In normal case, there will be no further transmission of that I-PDU by the AUTOSAR COM module unless the loaded and started minimum delay has expired. See also Figures 2-4, 2-5 and 2- 7 in [\[17\].](#page-13-2) However, some exception exists: According to [SWS\\_Com\\_00475](#page-107-1) Com\_- TriggerTransmit does not interfere with the minimum delay timer. Further, the minimum delay timer is reset if the transmission deadline monitoring timer expires; see Chapter 2.3.4 in [\[17\].](#page-13-2) In addition, starting an I-PDU group resets the minimum delay

**[SWS\_Com\_00812]** ⌈If the minimum delay timer of an I-PDU is reset because the transmission deadline monitoring timer expires and a postponed request for this I-PDU exists, the AUTOSAR COM module shall immediately transmit this I-PDU.⌋

that I-PDU to the PDU Router via PduR\_ComTransmit.⌋ (SRS\_Com\_02037)

PduR\_ComTransmit returns E\_OK.⌋ (SRS\_Com\_02037)

a successful transmit confirmation.⌋ (SRS\_Com\_02037)

53 of 220 Document ID 15: AUTOSAR\_SWS\_COM

**[SWS\_Com\_00470]** ⌈If ComRxDataTimeoutAction is set to *REPLACE* (see [ECUC\\_Com\\_00412\)](#page-165-1), the AUTOSAR COM module shall replace the signal's value by

In the context of deadline monitoring for a signal group, it is handled like a signal. The deadline monitoring parameters ComFirstTimeout and ComTimeout can be de-

The corresponding timeout notification callback functions can be defined in parame-

**[SWS\_Com\_00333]** ⌈If the configuration parameter ComTimeout for a signal or signal group is omitted or configured to 0, the AUTOSAR COM module shall not monitor this signal or signal group. It also shall ignore the ComFirstTimeout.⌋

The reception deadline monitoring can be enabled and disabled by the control of

**[SWS\_Com\_00772]** ⌈The reception deadline monitoring of an I-PDU is enabled if and only if it is contained in an I-PDU group that has reception deadline monitoring enabled. Otherwise, the reception deadline monitoring of the I-PDU is *disabled*.⌋

**[SWS\_Com\_00292]** ⌈In the case where reception deadline monitoring is configured for signals with update-bits, the AUTOSAR COM module shall perform a separate reception deadline monitoring for each signal/ signal group with an update-bit. For configuration of ComTimeout, see [ECUC\\_Com\\_00263.](#page-168-1)⌋ (SRS\_Com\_02089,

**[SWS\_Com\_00290]** ⌈The AUTOSAR COM module shall perform an I-PDU based reception deadline monitoring for signals without an update-bit.⌋ (SRS\_Com\_02089,

**[SWS\_Com\_00291]** ⌈For all signals and signal groups without update-bits within the same I-PDU, the AUTOSAR COM module shall perform the reception deadline monitoring of the I-PDU using the smallest configured non-zero timeout parameter (Com-FirstTimeout, ComTimeout) of all these signals and signal groups which do not have

If all signals within an I-PDU with configured reception deadline monitoring have also an update-bit configured, no reception deadline monitoring on I-PDU base needs to

In case of an Rx-timeout, the ComRxDataTimeoutAction parameter determines whether the AUTOSAR COM module replaces the signal/ signal group value with the initial value or substitute value or maintains the last received value. See

an update-bit configured.⌋ (SRS\_Com\_02089, SRS\_Com\_02058)

fined in the configuration container ComSignal or ComSignalGroup.

ter in the configuration container ComUserCallback.

**7.3.6.1 Reception Deadline Monitoring**

I-PDU groups analogous to Chapter [7.3.5.1.](#page-45-3)

<span id="page-52-0"></span>(SRS\_Com\_02089)

(SRS\_Com\_00192)

SRS\_Com\_02058)

SRS\_Com\_02058)

be performed.

ECUC\_Com\_00412.

54 of 220 Document ID 15: AUTOSAR\_SWS\_COM

its ComSignalInitValue (see [ECUC\\_Com\\_00170\)](#page-166-1) when the reception deadline moni-

In case the ComSignalInitValue replaces the last received value, the last received value is overwritten and gets lost. Therefore, the AUTOSAR COM module returns the

**[SWS\_Com\_00875]** ⌈If ComRxDataTimeoutAction is set to SUBSTITUTE (see ECUC\_Com\_00412), the AUTOSAR COM module shall replace the signal's value by its ComTimeoutSubstitutionValue (see ECUC\_Com\_10006) when the reception

**[SWS\_Com\_00500]** ⌈If the reception deadline monitoring timer of a signal or signal group expires and the configuration parameter ComRxDataTimeoutAction for this signal or signal group is either omitted or configured to *NONE*, the AUTOSAR COM module shall not replace the signal or the signals of the signal groups respectively.⌋

**[SWS\_Com\_00513]** ⌈If ComRxDataTimeoutAction is set to *REPLACE* (see [ECUC\\_Com\\_00412\)](#page-165-1), the AUTOSAR COM module shall replace the values of all included group signals by their ComSignalInitValues (see [ECUC\\_Com\\_00170\)](#page-166-1), when the reception deadline monitoring timer of a signal group expires.⌋

The Rx-timeout-indication can be combined and configured separately from

**[SWS\_Com\_00876]** ⌈If ComRxDataTimeoutAction is set to SUBSTITUTE (see ECUC\_Com\_00412), the AUTOSAR COM module shall replace the values of all included group signals by their ComTimeoutSubstitutionValue (see ECUC\_Com\_10006), when the reception deadline monitoring timer of a signal group

**[SWS\_Com\_00715]** ⌈When a (large) I-PDU with a configured reception deadline monitoring is received successfully, the AUTOSAR COM module shall reset the reception deadline monitoring timer for this (large) I-PDU at invocation of the function

**[SWS\_Com\_00716]** ⌈If the configuration parameter ComFirstTimeout for a signal or signal group is omitted or configured to 0, the AUTOSAR COM module shall not monitor the reception of this signal or signal group respectively from the start of the

<span id="page-53-0"></span>**[SWS\_Com\_00738]** ⌈The I-PDU based reception deadline monitoring mechanism

Com\_RxIndication or Com\_TpRxIndication respectively.⌋ (SRS\_Com\_02058)

corresponding I-PDU until the first reception.⌋ (SRS\_Com\_02058)

shall not take the values of the signals into account.⌋ (SRS\_Com\_02089)

toring timer of a signal expires.⌋ (SRS\_Com\_02087, SRS\_Com\_02088)

ComSignalInitValue for this signal until a new value is received.

deadline monitoring timer of a signal expires.⌋ (SRS\_Com\_02088)

(SRS\_Com\_02087)

(SRS\_Com\_02041)

[ECUC\\_Com\\_00412.](#page-165-1)

expires.⌋ (SRS\_Com\_02088)

55 of 220 Document ID 15: AUTOSAR\_SWS\_COM

**[SWS\_Com\_00445]** ⌈If different ComTimeout parameters of the associated signals/ signal groups of an I-PDU are configured, the AUTOSAR COM module shall use the

7.3.6.1.1 **En-/Disable Reception Deadline Monitoring**

ComFirstTimeout value.⌋ (SRS\_Com\_00192)

shall silently ignore this request.⌋ (SRS\_Com\_00192)

**7.3.6.2 Transmission Deadline Monitoring**

started or reset if it is currently running.

(SRS\_Com\_00192)

(SRS\_Com\_00192)

ing.

no error indication will be given to the users (e.g. RTE, SwCluC).

When reception deadline monitoring of an I-PDU is disabled and the timer expires,

**[SWS\_Com\_00224]** ⌈If the reception deadline monitoring of an I-PDU is enabled by Com\_EnableReceptionDM, the AUTOSAR COM module shall set the reception deadline monitoring timer for the included signals and signal groups to the configured

**[SWS\_Com\_00486]** ⌈The AUTOSAR COM module shall silently ignore setting the reception deadline monitoring of an I-PDU to enabled by Com\_EnableReceptionDM, in case the reception deadline monitoring is already enabled for this I-PDU.⌋

Enabling reception deadline monitoring implies that timeout notifications of deadline monitoring expiry are notified to the users (e.g. RTE, SwCluC) for signals or signal

**[SWS\_Com\_00534]** ⌈If Com\_EnableReceptionDM or Com\_DisableReceptionDM is invoked on an I-PDU group containing Tx-I-PDUs, then the AUTOSAR COM module

**[SWS\_Com\_00225]** ⌈The AUTOSAR COM module shall silently ignore setting the reception deadline monitoring of an I-PDU to disabled by Com\_DisableReceptionDM, in case the reception deadline monitoring is already disabled for this I-PDU.⌋

The general idea of the AUTOSAR COM transmission deadline monitoring is to supervise the lower layers and the bus but not the COM module itself. Hence, the transmission monitoring timer is generally started, when the COM module sends an I-PDU to the lower layer. This is independent of a transmission mode, a transfer property or update-bits. In generally the transmission monitoring timer is not re-

**[SWS\_Com\_00481]** ⌈The AUTOSAR COM module shall perform the transmission deadline monitoring (if configured) for all signals and signal groups independently from the transfer property and independently from the transmission modes of the

The AUTOSAR COM module makes no distinction between signals with ComTransferProperty *PENDING* or *TRIGGERED* with respect to transmission deadline monitor-

I-PDU the signal / signal group belongs to.⌋ (SRS\_Com\_02037)

groups with a configured ComTimeoutNotification [\(ECUC\\_Com\\_00552\)](#page-169-0).

Disabling reception deadline monitoring does not stop the reception of an I-PDU.

56 of 220 Document ID 15: AUTOSAR\_SWS\_COM

In case of a signal group, it is only possible to configure transmission deadline monitoring for the whole signal group and not for group signals, see [ECUC\\_Com\\_00345](#page-172-1)

smallest value as timeout parameter for the transmission deadline monitoring of the

Transmission deadline monitoring should only be configured in the AUTOSAR COM module for busses that support the generation of transmit confirmations. Otherwise,

**[SWS\_Com\_00878]** ⌈The AUTOSAR COM shall start a configured transmission deadline monitoring timer of a signal (group) if it is sent (within an I-PDU) to the lower

SWS\_Com\_00878 does not consider a potential return code, thus the timer is started

If the timer is already running a new send request does not reset or restart a running timer, but the currently outstanding send request is monitored further on. Unless otherwise specified, the timer is started regardless of the trigger that lead to a potential I-PDU send request. Such triggers are for example a cyclic send request of a signal, a Transmission Mode Switch, or an explicit I-PDU sent request via

**[SWS\_Com\_00879]** ⌈The transmission deadline monitoring timer shall be started with the configured ComFirstTimeout value if the timer is started for the first time after a (re-)start of the transmission deadline monitoring service for this I-PDU, otherwise

**[SWS\_Com\_00880]** ⌈When the AUTOSAR COM receives a transmit confirmation for an I-PDU, it shall cancel all running transmission deadline monitoring timers for all

**[SWS\_Com\_00696]** ⌈In case transmission deadline monitoring is configured for an I-PDU with transmission mode *NONE* only, the AUTOSAR COM module shall start the transmission deadline monitoring timer for this I-PDU upon the start of the I-PDU

**[SWS\_Com\_00835]** ⌈In case transmission deadline monitoring is configured for an I-PDU with transmission mode *NONE* and another transmission mode, the transmission deadline monitoring shall be disabled whenever the transmission mode *NONE* is

**[SWS\_Com\_00697]** ⌈In case transmission deadline monitoring is configured for an I-PDU with transmission mode *NONE* only, the AUTOSAR COM module shall reset the transmission deadline monitoring timer for this I-PDU when a successful transmit

the timer shall be started with ComTimeout value.⌋ (SRS\_Com\_02037)

contained signals and signal groups.⌋ (SRS\_Com\_02037)

group to which the I-PDU belongs to.⌋ (SRS\_Com\_02037)

confirmation is received.⌋ (SRS\_Com\_02037)

the transmission deadline monitoring would always notify a transmission error.

layer, unless the timer is already running.⌋ (SRS\_Com\_02037)

even if the sent request fails immediately.

I-PDU.⌋ (SRS\_Com\_02037)

Com\_TriggerIPduSend.

active.⌋ (SRS\_Com\_02037)

and [ECUC\\_Com\\_00520.](#page-179-1)

57 of 220 Document ID 15: AUTOSAR\_SWS\_COM

**[SWS\_Com\_00708]** ⌈In case the transmission deadline monitoring timer expires for an I-PDU with ComIPduCancellationSupport configured to *TRUE*, the AUTOSAR COM module shall invoke PduR\_ComCancelTransmit for that I-PDU.⌋

The invocation of PduR\_ComCancelTransmit is done in addition to the normal

**[SWS\_Com\_00304]** ⌈When a transmission deadline monitoring timer elapses, that is there was no successful transmit confirmation for an I-PDU in time, the AUTOSAR COM module shall notify the users (e.g. RTE, SwCluC) by invoking all configured ComTimeoutNotifications for contained signals or signal groups, see

If the transmission deadline monitoring timer runs out, there will be a timeout notification regardless of the reason. For example, the notification will even take place, if the

7.3.6.2.1 **Transmission Deadline Monitoring with N-Times Transmission Mode**

As defined in [\[17\]](#page-13-2) the monitoring timer has to be started upon completion of a call to Com\_SendSignal or Com\_SendSignalGroup respectively if transmission deadline monitoring is configured for the corresponding signal or signal group respectively.

For the transmission mode *DIRECT* and *MIXED,* it should be ensured that all ComTxModeNumberOfRepetitions requests could be made within the configured

As defined in [\[17\],](#page-13-2) if the monitoring timer expires the users (e.g. RTE, SwCluC) are

**[SWS\_Com\_00308]** ⌈For an I-PDU with ComTxModeMode *DIRECT* and ComTx-ModeNumberOfRepetitions > 0, the AUTOSAR COM module shall cancel the transmission deadline monitoring timer after *ComTxModeNumberOfRepetitions plus one*

If the timer is cancelled after *ComTxModeNumberOfRepetitions plus one* confirmations, the transmission was successful and then the transmission confirmation is sent

**[SWS\_Com\_00739]** ⌈For an I-PDU with ComTxModeMode DIRECT and ComTx-ModeNumberOfRepetitions > 0, the AUTOSAR COM module shall reset an already running transmission deadline monitoring timer in case another send request for this

notified with the configured notification mechanism about that failure.

successfully received transmit confirmations.⌋ (SRS\_Com\_02083)

to the users (e.g. RTE, SwCluC). See also [SWS\\_Com\\_00305.](#page-41-1)

The AUTOSAR COM ignores the return code of PduR\_ComCancelTransmit.

timeout handling of Com, which notifies the SW-C, if configured.

ECUC\_Com\_00552.⌋ (SRS\_Com\_02037)

period (see Chapter [7.3.3.4\)](#page-41-0).

I-PDU is initiated.⌋ (SRS\_Com\_02083)

transmission was filtered out by an I-PDU callout.

(SRS\_Com\_02107)

58 of 220 Document ID 15: AUTOSAR\_SWS\_COM

If Com\_SendSignal or Com\_InvalidateSignal is called for a signal that belongs to a signal group, then the AUTOSAR COM will only update the shadow buffer of this

The AUTOSAR COM inherits the notification classes 1,2,3 and 4 of [\[17\].](#page-13-2) The notifications are configurable via ComNotification and the definitions of the callbacks are

**[SWS\_Com\_00883]** ⌈For each ComNotification that is configured for a signal or signal group, the AUTOSAR COM shall indicate each successful transmission/reception

For example, for periodic transmissions each successful periodic transmission is notified. Note that for n-times transmission multiple transmissions on the bus are

To support the AUTOSAR concept of complex data types the AUTOSAR COM module provides signal groups. The AUTOSAR COM module transmits and receives signal groups consistently to provide the necessary consistency for complex data

Signal groups can be configured statically. For each signal group a symbolic name

The AUTOSAR COM module achieves the consistency of a signal group by means of a shadow buffer mechanism, i.e. the user (e.g. RTE or SwCluC) accesses the group signals in the shadow buffer. If the shadow buffer needs to be synchronized with the I-PDU, the users can trigger this explicitly with Com\_SendSignalGroup or

An alternative approach to signal group consistency is to enable the signal group array APIs Com\_SendSignalGroupArray (SWS\_Com\_00851) and Com\_ReceiveSignalGroupArray (SWS\_Com\_00854). The deviations of this ap-

<span id="page-57-4"></span>**[SWS\_Com\_00484]** ⌈By a call to Com\_Init, the AUTOSAR COM module shall initial-

<span id="page-57-3"></span>Since it is not suspected that a well-formed SWC tries to read a group signal before a call to Com\_ReceiveSignalGroup, [SWS\\_Com\\_00484](#page-57-4) applies to the sender side only.

ize the shadow buffer of a signal group on sender-side.⌋ (SRS\_BSW\_00101)

can be configured. See [ECUC\\_Com\\_00345](#page-172-1) for the configuration details.

Com\_ReceiveSignalGroup. The synchronization is performed atomically.

<span id="page-57-1"></span>necessary before it is considered as successful, see also SWS\_Com\_00305.

<span id="page-57-0"></span>**7.3.7 Notification handling**

via the configured notifications.⌋ (SRS\_Com\_02046)

**7.4 Signal Groups - Complex Data Types**

<span id="page-57-2"></span>proach are described in Chapter [7.4.6.](#page-59-1)

**7.4.1 Initialization**

**7.4.2 Transmission**

given in Chapter [8.6.3.1.](#page-118-1)

types.

59 of 220 Document ID 15: AUTOSAR\_SWS\_COM

[Table 5](#page-59-2) shows that all notification functions are only configurable for signal groups but not for individual group signals. Chapter [7.3](#page-33-0) defines the functional logic of the notification methods for signals and signal groups. The prototypes for the configura-

signal group. There is no need for any further I-PDU processing like TMS evaluation,

**[SWS\_Com\_00050]** ⌈If Com\_SendSignalGroup is called for the signal group, the AUTOSAR COM module shall copy the shadow buffer atomically to the I-PDU buff-

A group signal can be received from the shadow buffer by calling the function Com\_ReceiveSignal after the signal group data has been copied to the shadow buff-

**[SWS\_Com\_00051]** ⌈If Com\_ReceiveSignalGroup is called for a signal group, the AUTOSAR COM module shall copy the data atomically from the I-PDU buffer to the

Example with two group signals signal\_a and signal\_b, which belong to group\_x:

Example with two group signals signal\_a and signal\_b, which belong to group\_x:

unless the I-PDU contents changed.

/\* copy a to shadow buffer \*/ Com\_SendSignal (signal\_a, &a);

/\* copy b to shadow buffer \*/ Com\_SendSignal (signal\_b, &b);

/\* copy shadow buffer to I-PDU \*/ Com\_SendSignalGroup (group\_x);

er.⌋ (SRS\_Com\_02041)

<span id="page-58-0"></span>**7.4.3 Reception**

<span id="page-58-1"></span>**7.4.4 Notifications**

er by Com\_ReceiveSignalGroup.

shadow buffer.⌋ (SRS\_Com\_02041)

/\* copy I-PDU to shadow buffer \*/ Com\_ReceiveSignalGroup (group\_x);

/\* copy a from shadow buffer \*/ Com\_ReceiveSignal (signal\_a, &a);

/\* copy b from shadow buffer \*/ Com\_ReceiveSignal (signal\_b, &b);

ble notification functions are defined in Chapter [8.6.3.1.](#page-118-1)

group (see Chapter [7.9\)](#page-66-1)

SWS\_Com\_00557

No

60 of 220 Document ID 15: AUTOSAR\_SWS\_COM

[**SWS\_Com\_00842**] ⌈In case a signal group has ComSignalGroupArrayAccess [\(ECUC\\_Com\\_10003\)](#page-176-0) defined, no shadow buffer shall be allocated for that signal

<span id="page-59-0"></span>**7.4.5 Attributes of a Signal Group**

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

[Table 5](#page-59-2) gives an overview of the attributes of a signal group:

Data Filtering (receiver side) Yes, see Chapter [7.2.4](#page-30-0) No Data Filtering (sender side) No No TMS on sender side Each signal, according to TMS

<span id="page-59-2"></span><span id="page-59-1"></span>**7.4.6 UINT8-array based access to signal groups**

used if the following preconditions apply:

nals, but may contain gaps.

⌋ (SRS\_Com\_02112)

group.⌋ (SRS\_Com\_02112)

selection definition. (see Chapter [7.3.3.2\)](#page-37-0)

layout as COM would use to place the group signals in the I-PDU.

uses only fix sized data types for the composite data

the COM module as a uint8-array representation of the signal group.

signal groups, which are mapped byte aligned to the I-PDU

*Attribute Per group signal Per signal group*

Update-bit No Yes, associated on the whole

No Yes

No Yes

No Yes

No Yes

No Yes

No Yes

**Table 5: Attributes of signal groups**

An alternative approach to signal group consistency is to enable the signal group array APIs Com\_SendSignalGroupArray (SWS\_Com\_00851) and Com\_ReceiveSignalGroupArray (SWS\_Com\_00854) via the COM configuration parameter ComSignalGroupArrayAccess [\(ECUC\\_Com\\_10003\)](#page-176-0). The serialization of the composite data is then done outside of the COM module but resulting in the same

In this approach, no shadow buffer is used. The serialized data is directly provided to

**[SWS\_Com\_00841]** ⌈The UINT8-array based access to signal groups shall only be

signal groups, where the underlying byte array does not contain any other sig-

Data access (receiver side) Yes Yes, see SWS\_Com\_00201 Data access (sender side) Yes Yes, see SWS\_Com\_00200,

61 of 220 Document ID 15: AUTOSAR\_SWS\_COM

In case the AUTOSAR Transformer approach is used the serialization and further data processing is already done in the transformer chain. Since the transformer chain already deals with a uint8-array representation of the communication data, the uint8 array based access to signal groups allows to use the already serialized data and to

The AUTOSAR System Template [\[12\]](#page-12-8) defines which signal group shall be handled in the uint8-array based approach. If the System Template enables the uint8-array based approach the Ecu configuration parameter ComSignalGroupArrayAccess

place it into the I-PDU without the need for COM to serialize the data again.

**[SWS\_Com\_00843]** ⌈In case a signal group has ComSignalGroupArrayAccess [\(ECUC\\_Com\\_10003\)](#page-176-0) defined, the call to the following APIs is not supported for that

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

[\(ECUC\\_Com\\_10003\)](#page-176-0) is set to true.

⌋ (SRS\_Com\_02112)

SWS\_Com\_00602 is supported.

filtering and Transmission Mode Selection:

• *MASKED\_NEW\_EQUALS\_X* • *MASKED\_NEW\_DIFFERS\_X*

reception filtering and Transmission Mode Selection:

• *MASKED\_NEW\_DIFFERS\_MASKED\_OLD*

⌋ (SRS\_Com\_02112)

62 of 220 Document ID 15: AUTOSAR\_SWS\_COM

A *large signal* is a signal that is too large to fit into a single L-PDU of the underlying communication protocol. For example, a large signal on CAN would exceed 8 bytes or 64 bytes for CAN FD. For FlexRay the situation is more complex, since one frame can contain several I-PDUs. Hence, a signal may be a large signal for FlexRay even

<span id="page-61-1"></span>**[SWS\_Com\_00844]** ⌈The start position of the uint8-array representation of the communication data shall be the byte offset of the group signal in this signal group with

<span id="page-61-2"></span>**[SWS\_Com\_00845]** ⌈The end position of the uint8-array representation of the communication data shall be the byte offset of the last byte occupied by the group signal

**[SWS\_Com\_00850]** ⌈By a call to Com\_Init, the AUTOSAR COM module shall initialize the respective I-PDU buffer section of a signal group, that has ComSignalGroupArrayAccess [\(ECUC\\_Com\\_10003\)](#page-176-0) configured *true*, based on the ComSignalInitValue of all included ComGroupSignals.⌋ (SRS\_Com\_02112,

**[SWS\_Com\_00846]** ⌈When Com\_SendSignalGroupArray is called a data pointer to the uint8-array representation of the signal group is provided. The AUTOSAR COM module shall copy the data into the I-PDU based on the start position defined in [SWS\\_Com\\_00844](#page-61-1) and the size defined in [SWS\\_Com\\_00845.](#page-61-2)⌋ (SRS\_Com\_02112)

**[SWS\_Com\_00847]** ⌈The AUTOSAR COM module shall handle a call of

• Chapter [7.3.3.2](#page-37-0) [Selection of the Transmission Mode for one specific I-PDU](#page-37-0)

**[SWS\_Com\_00849]** ⌈When Com\_ReceiveSignalGroupArray is called a data pointer to the uint8-array representation of the signal group is provided. The AUTOSAR COM module shall copy the data to the data pointer position of the I-PDU based on the start position defined in [SWS\\_Com\\_00844](#page-61-1) and the size defined in

• Chapter [7.3.3.1.2](#page-36-0) [Signal Groups](#page-36-0) (Transfer Properties [and I-PDU Transmission](#page-35-0) 

Com\_SendSignalGroupArray equally to Com\_SendSignalGroup with respect to

• Chapter [7.3.3.3](#page-39-0) [Signal Flow and Transmission Mode Selection](#page-39-0)

in this signal group with the highest ComBitPosition.⌋ (SRS\_Com\_02112)

the smallest ComBitPosition.⌋ (SRS\_Com\_02112)

**7.4.6.2 Initialization**

SRS\_BSW\_00101)

**7.4.6.3 Transmission**

[Mode\)](#page-35-0)

⌋ (SRS\_Com\_02112)

**7.4.6.4 Reception**

<span id="page-61-0"></span>[SWS\\_Com\\_00845.](#page-61-2)⌋ (SRS\_Com\_02112)

if it does not exceed the size of a FlexRay frame.

**7.5 Large Data Types**

63 of 220 Document ID 15: AUTOSAR\_SWS\_COM

Large signals in AUTOSAR require configuring a *large I-PDU* that will be transmitted via the transport protocol of the underlying bus. It is not imperative that a large I-PDU

Using this concept the I-PDU length and hence the signal size will is limited accord-

UINT8\_N is the only signal type that supports signals of a static size larger than 8

Since the AUTOSAR COM module is not aware of the underlying bus properties, it has to be configured if an I-PDU can be transmitted within a single L-PDU, e.g. one

The AUTOSAR COM module is not able to prevent or to detect if too large I-PDUs are sent to a specific bus transport protocol, because the AUTOSAR COM module uses the bus-independent PDU Router interface. However, the AUTOSAR COM module allows that the maximum length of the N-SDU of the underlying TPs can be used and therefore the AUTOSAR COM module does not introduce any additional

The AUTOSAR COM module sends large I-PDUs via the generic PduR APIs for upper layer modules that use transport protocol. For details of the AUTOSAR COM module – PDU Router interface see Chapter [7.8.](#page-66-0) According to [\[10\]](#page-12-4) the call-sequence

**[SWS\_Com\_00662]** ⌈After successful initiation of a transmission of a large I-PDU via PduR\_ComTransmit, the AUTOSAR COM module shall not modify the data of its internal transmit buffer of this I-PDU unless the AUTOSAR COM module is notified about either the successful transmission or an error indicating that the transmission

The I-PDUs within the AUTOSAR COM module are statically configured. Therefore, the complete memory of the I-PDU, even for very large I-PDUs, will be allocated. This approach was taken in order to reduce the complexity of the large data type

If the utilized transportation protocol is also used for diagnosis, or other services, it must support multiple users. This is at least supported by CAN TP and FlexRay TP.

**[SWS\_Com\_00863]** ⌈In case a large I-PDU is currently transmitted and the same I-PDU is triggered for transmission again, the AUTOSAR COM shall skip the additionally send request and report the runtime error COM\_E\_SKIPPED\_-

CAN frame, or if it needs to be transmitted via TP, see also [ECUC\\_Com\\_00761.](#page-153-0)

ing to the bus-specific transport protocol, see [ECUC\\_Com\\_00437.](#page-167-0)

bytes. For dynamic length signals see Chapter [7.6.](#page-64-0)

**7.5.1 Transmission of Large Signals/ I-PDUs**

was aborted.⌋ (SRS\_Com\_02095)

TRANSMISSION.⌋ (SRS\_Com\_02095)

PduR\_ComTransmit: for initiating the send request

 one or more callbacks to Com\_CopyTxData: for copying the data callback to Com\_TpTxConfirmation: for confirming the transmission

contains one or more large signals.

<span id="page-62-0"></span>length restrictions.

is:

handling.

64 of 220 Document ID 15: AUTOSAR\_SWS\_COM

This could for example happen in case a large I-PDU is sent out periodically and the

The AUTOSAR COM module receives large I-PDUs via the generic PDU Router's APIs for upper layer modules that use transport protocol. For details of the AUTOSAR COM module – PDU Router interface see Chapter 7.8. According to [\[10\]](#page-12-4)

one or more callbacks to Com\_CopyRxData: copying the receive data to the

call to Com\_TpRxIndication: indicating the correct, or incorrect, end of the re-

**[SWS\_Com\_00838]** ⌈In case Com\_TpRxIndication is called with value E\_NOT\_OK for the parameter result, the AUTOSAR COM module shall treat all signals of the received large I-PDU exactly like invalidated signals. That is, the AUTOSAR COM module shall execute all configured ComDataInvalidActions for all included signals

When receiving large I-PDUs the internal I-PDU buffer is overwritten gradually. Thus, unless the old signal is not stored somewhere else (for example in a shadow buffer of a signal group), the COM module runs the risk to lose signal data information that

providing the last value in case there is only an invalid notification (but no re-

**[SWS\_Com\_00882]**⌈If the AUTOSAR COM module receives signals via large I-PDUs and these signals have features configured that need to keep the old value in certain cases, the AUTOSAR COM module shall correctly provide the old value for signals received via a large I-PDU in the same way as for signals received via normal

It is open to the implementation to find efficient means for providing the old values and to derive from the configuration, which signals or I-PDUs need an additional

call to Com\_StartOfReception: for initiating the RX request

providing the last value in case the RX-filter is not passed

placement) is defined and the invalid value is received

This does not mean it is necessary to implement a queue.

AUTOSAR COM module's internal receive buffer

<span id="page-63-0"></span>transmission is delayed over the next cycle.

**7.5.2 Reception of Large Signals/ I-PDUs**

the call-sequence is:

ception process

I-PDUs.⌋(SRS\_Com\_02041)

handling (e.g. buffering).

and signal groups.⌋ (SRS\_Com\_02095)

might be needed in certain scenarios, for example: receiving a signal with an unset update-bit

65 of 220 Document ID 15: AUTOSAR\_SWS\_COM

The AUTOSAR COM module is able to send dynamic length I-PDUs via normal or large I-PDUs. In any case, it needs to pass the length of the dynamic I-PDU to the

A *dynamic length signal* is a signal which length can vary at run-time. The maximal length of a dynamic length signal needs to be specified at configuration time. A dy-

**[SWS\_Com\_00753]** ⌈For dynamic length signals, the AUTOSAR COM module shall only support the ComSignalType *UINT8\_DYN*.⌋ (SRS\_Com\_02094,

Restricting the type to a UINT8-array type also restricts the placement of the dynamic

All other signals, potentially including large signals, must be packed in front of the dynamic length signal (see [SWS\\_Com\\_00754,](#page-204-1) [SWS\\_Com\\_00755](#page-205-3) and [SWS\\_Com\\_00756\)](#page-205-4). Therefore, it is not required to encode the length of the dynamic length signal within the I-PDU. On receiver side, the length of the dynamic length

It is allowed to configure an update-bit for a dynamic length signal. In this case, the update-bit must be located in front of the dynamic length signal, see also

There is no restriction in the AUTOSAR COM module preventing the usage of signal

Dynamic length signals are not restricted to be sent via transport protocol. However, the maximum length of the I-PDU containing the dynamic length signal must respect

In case of I-PDUs with dynamic length signals that shall be sent via CAN FD it is recommended to use the Multi PDU Mapping feature of the IpduM. This avoids misinterpretation of the received length due to the discrete data lengths of CAN FD

For sending a dynamic length signal, the user (e.g. RTE or SwCluC) needs to specify the actual length at the send call. The corresponding API is Com\_SendDynSignal

**[SWS\_Com\_00757]** ⌈At a call to Com\_SendDynSignal, the AUTOSAR COM module shall set the length of the corresponding dynamic length I-PDU to the smallest length that includes the dynamic length signal. The length of the dynamic signal shall be equal to the value of input parameter "Length" passed in the API

namic length signal has to be transmitted in a *dynamic length I-PDU*.

signal can be calculated from the length of the received I-PDU.

groups in combination with large or dynamic length signals.

**7.6.1 Transmission of Dynamic Length Signals/ I-PDUs**

Com\_SendDynSignal.⌋ (SRS\_Com\_02093)

<span id="page-64-0"></span>**7.6 Dynamic Length Signals**

length signal to byte boundaries.

SRS\_Com\_02098)

[SWS\\_Com\\_00755.](#page-205-3)

<span id="page-64-1"></span>frames.

the bus-specifc restrictions.

(SWS\_Com\_00627).

lower layers.

66 of 220 Document ID 15: AUTOSAR\_SWS\_COM

**[SWS\_Com\_00832]** ⌈When the AUTOSAR COM module invokes PduR\_ComTransmit for a dynamic length I-PDU, the SduLength of the PduInfoType shall be set according the last update (or init value if not yet sent) of the included

For receiving a dynamic length signal, the users (e.g. RTE, SwCluC) need to be in-

<span id="page-65-2"></span>**[SWS\_Com\_00758]** ⌈At reception of a dynamic length I-PDU, the AUTOSAR COM

Com\_ReceiveDynSignal (SWS\_Com\_00690) returns the length of a dynamic length

COM supports MetaData in PDUs received from and transmitted to PduR, and in Signals exchanged with the user (e.g. RTE or SwCluC). One possibility to use MetaData during transmission is to use Com\_TriggerIPduSendWithMetaData() to trigger transmission of an I-PDU with a defined set of MetaData. The other is to use the APIs Com\_SendSignalWithMetaData(), Com\_SendDynSignalWithMetaData(),

Com\_SendSignalGroupArrayWithMetaData() to provide MetaData for the next transmission of the I-PDU containing the signal. Received MetaData will be stored alongside the I-PDU and can be accessed using Com\_ReceiveDynSignalWithMetaData(), Com\_ReceiveSignalWithMetaData(),

**[SWS\_Com\_00887]** ⌈If MetaData is configured for a transmitted I-PDU, the I-PDU shall be transmitted with the MetaData last provided by the user (e.g. RTE or SwCluC), or, if no MetaData has been provided by the user, with the configured default values specified by ComMetaDataItemDefault containers. MetaData provided by Com\_TriggerIPduSendWithMetaData() shall just be used for the transmission

**[SWS\_Com\_00888]** ⌈If MetaData is configured for a received I-PDU, received

MetaData shall be stored for access by the user (e.g. RTE or SwCluC).⌋ ()

<dynamic signal length in bytes> = <received I-PDU length in bytes>

module shall calculate the length of the contained dynamic length signal, by:

<span id="page-65-0"></span>dynamic length signal.⌋ (SRS\_Com\_02093)

formed about the actual size.

**7.7 MetaData Handling**

triggered by this call.⌋ ()

Com\_SendSignalGroupWithMetaData(),

Com\_ReceiveSignalGroupWithMetaData(), Com\_ReceiveSignalGroupArrayWithMetaData().

⌋ (SRS\_Com\_02093)

**7.6.2 Reception of Dynamic Length Signals/ I-PDUs**

- <ComBitPosition of dynamic length signal> / 8

<span id="page-65-1"></span>signal, calculated as defined by [SWS\\_Com\\_00758.](#page-65-2)

67 of 220 Document ID 15: AUTOSAR\_SWS\_COM

**Table 6: API to PDU Router with respect to ComIPduType**

To enable the receiver of a signal/ signal group to identify whether the sender has updated the data in this signal/ signal group before sending, the AUTOSAR COM

<span id="page-66-0"></span>**7.8 Interface between AUTOSAR COM Module and the PDU Router**

[\[17\]](#page-13-2) leaves the interface between COM and the lower layers undefined. In AU-TOSAR, the only lower layer that the AUTOSAR COM module interfaces to is the

The AUTOSAR COM module uses the PDU Router in two different modes, depending on the type of the I-PDU it will be transported with the bus-specific transport protocol or without. If an I-PDU is supposed to be sent via TP, is configured per configu-

**[SWS\_Com\_00138]** ⌈The AUTOSAR COM module shall send out I-PDUs by a call-

**[SWS\_Com\_00759]** ⌈If the AUTOSAR COM module sends out an I-PDU with ComIPduType configured to *NORMAL*, the AUTOSAR COM module shall expect to be called by the PDU Router using Com's interfaces for modules that do not use TP.

**[SWS\_Com\_00760]** ⌈If the AUTOSAR COM module sends out an I-PDU with ComIPduType configured to *TP*, the AUTOSAR COM module shall expect to be called by the PDU Router using Com's interfaces for modules that use TP. See col-

The interaction diagram in Chapter [9.1](#page-130-1) shows the interaction between the PDU

**[Table 6](#page-66-2)** gives an overview, which API between the AUTOSAR COM module and the PDU Router is used for a concrete I-PDU with respect to the configured value of

> PduR\_ComTransmit **X X** Com\_TxConfirmation **X -** Com\_RxIndication **X -** Com\_TriggerTransmit **X -** Com\_TpTxConfirmation **- X** Com\_TpRxIndication **- X** Com\_StartOfReception **- X** Com\_CopyRxData **- X** Com\_CopyTxData **- X**

*API normal I-PDUs TP I-PDUs*

PDU Router.

<span id="page-66-2"></span><span id="page-66-1"></span>**7.9 Update-Bits**

module supports *update-bits*.

ration parameter ComIPduType.

ing the PduR\_ComTransmit function.⌋ (SRS\_Com\_02037)

See column *normal I-PDUs* in **[Table 6](#page-66-2)**.⌋ (SRS\_Com\_02096)

Router module and the AUTOSAR COM module for normal I-PDUs.

ComIPduType. The API description itself is specified in Chapter [7.13.](#page-77-0)

umn *TP I-*PDUs in **[Table 6](#page-66-2)**.⌋ (SRS\_Com\_02096)

68 of 220 Document ID 15: AUTOSAR\_SWS\_COM

**[SWS\_Com\_00577]** ⌈If the parameter ComTxIPduClearUpdateBit of an I-PDU is configured to Confirmation, the AUTOSAR COM module shall clear all update-bits of all contained signals and signal groups after this I-PDU was sent out via

The update-bits indicate whether the user (e.g. RTE or SwCluC) on sender-side has updated a signal value, before the I-PDU, containing that signal, was transmitted to

Update-bits are not allowed if transmission mode *DIRECT* is used with ComTxMode-

By configuration on sender- and on receiver-side, it is possible to add separately for

The position of the update-bit is configurable by configuration parameter ComUpdateBitPosition [\(ECUC\\_Com\\_00257\)](#page-171-0). ComUpdateBitPosition is included within the configuration container ComSignal. Hence, it is ensured that the signal/ signal

**[SWS\_Com\_00055]** ⌈The AUTOSAR COM module shall handle the update-bit only

The update-bits are not directly visible or accessible by AUTOSAR Software Compo-

<span id="page-67-1"></span>**[SWS\_Com\_00059]** ⌈The AUTOSAR COM module shall interpret the update-bit as

**Table 7 update-bit interpretation**

**[SWS\_Com\_00061]** ⌈If the user (e.g. RTE or SwCluC) updates the value of a signal by calling Com\_SendSignal, the AUTOSAR COM module shall set the update-bit of

**[SWS\_Com\_00801]** ⌈If the user (e.g. RTE or SwCluC) updates a signal group by calling Com\_SendSignalGroup, the AUTOSAR COM module shall set the update-bit

**[SWS\_Com\_00062]** ⌈If the parameter ComTxIPduClearUpdateBit of an I-PDU is configured to *Transmit*, the AUTOSAR COM module shall clear all update-bits of all contained signals and signal groups after this I-PDU was sent out via PduR\_ComTransmit and PduR\_ComTransmit returned E\_OK.⌋ (SRS\_Com\_02030)

each signal and/or separately for each signal group at most one update-bit.

group and the corresponding update-bit are always part of the same I-PDU.

internally and not as part of the signal or signal group.⌋ (SRS\_Com\_02030)

0 cleared/ data has not been updated

1 set/ data has been updated

The initialization of update-bits is defined by [SWS\\_Com\\_00117.](#page-34-3)

defined in [Table 7.](#page-67-2)⌋ (SRS\_BSW\_00101, SRS\_Com\_02030)

*Update-BIT*

NumberOfRepetitions greater or equal 1 (see [SWS\\_Com\\_00310\)](#page-205-5).

the PDU Router.

nents.

<span id="page-67-2"></span><span id="page-67-0"></span>**7.9.1 Sender Side**

this signal.⌋ (SRS\_Com\_02030)

of this signal group.⌋ (SRS\_Com\_02030)

69 of 220 Document ID 15: AUTOSAR\_SWS\_COM

The destination of a signal or group signal can be configured either per ComGwDestinationDescription container [\(ECUC\\_Com\\_00549\)](#page-194-1), or via ComGwSignal reference [\(ECUC\\_Com\\_00551\)](#page-197-2). The transmission mode will be selected based on the TMCs of other associated signals of the I-PDU. In case no signal contributes to the TMS calculation, the transmission mode ComTxModeTrue [\(SWS\\_Com\\_00677\)](#page-37-2) will be used.

PduR\_ComTransmit, PduR\_ComTransmit returned E\_OK and the I-PDU was suc-

**[SWS\_Com\_00578]** ⌈If the parameter ComTxIPduClearUpdateBit of an I-PDU is configured to *TriggerTransmit*, the AUTOSAR COM module shall clear all update-bits of all contained signals and signal groups after the contents of this I-PDU was suc-

**[SWS\_Com\_00324]** ⌈If a signal or signal group with an attached update bit is received, the AUTOSAR COM module shall only process this signal, i.e. filter, notification, signal based gateway, byte swapping, if the signal's update bit is set.⌋

**[SWS\_Com\_00802]** ⌈If a signal or signal group with an attached update bit is received and the update-bit is not set, the AUTOSAR COM module shall discard this

If the signal has not been updated, the signal will not be routed via the signal gate-

If the user (e.g. RTE or SwCluC) reads a signal with an associated cleared update-

**[SWS\_Com\_00067]** ⌈The AUTOSAR COM module shall interpret a signal/ signal group as *updated* if the signal has an update-bit attached, and the value of the up-

For the behavior of reception deadline monitoring on signals with update-bits, see

The signal gateway is an integrated part of the AUTOSAR COM module. Any exter-

The AUTOSAR COM module's signal gateway works with signals and signal groups.

The AUTOSAR COM module's signal gateway supports only static routing for the ComGwMapping configuration container [\(ECUC\\_Com\\_00544\)](#page-189-1). It is only possible to configure routes independently of the contents of the routed signals and group sig-

nal modules, except the cyclic task call, cannot access the signal gateway.

<span id="page-68-0"></span>cessfully requested by Com\_TriggerTransmit.⌋ (SRS\_Com\_02030)

cessfully confirmed.⌋ (SRS\_Com\_02030)

**7.9.2 Receiver Side** 

(SRS\_Com\_02030)

<span id="page-68-1"></span>Chapter [7.3.6.1.](#page-52-0)

nals.

**7.10Signal Gateway**

signal.⌋ (SRS\_Com\_02030)

way. It will only be discarded.

date-bit is set.⌋ (SRS\_Com\_02030)

bit, the init value or the last received value is returned.

70 of 220 Document ID 15: AUTOSAR\_SWS\_COM

**[SWS\_Com\_00361]** ⌈The AUTOSAR COM module shall forward routed group signals from received I-PDUs to transmit I-PDUs. See also configuration container

**[SWS\_Com\_00377]** ⌈The AUTOSAR COM module's signal gateway shall copy the value of routed signals/ group signals to the signals/ group signals for transmission according to configuration, see ECUC\_Com\_00544.⌋ (SRS\_GTW\_06055,

The ComGwMapping configuration allows to configure routing a signal/ group signal from one source signal/ group signal to zero (no signal gateway functionality) or more

The AUTOSAR COM module's signal gateway does not support to process signals

**[SWS\_Com\_00872]** ⌈The Signal Gateway shall support the following I-PDU/ signal-

**[SWS\_Com\_00873]** ⌈The Signal Gateway shall support the following I-PDU/ signal-

**[SWS\_Com\_00357]** ⌈The AUTOSAR COM module shall forward signals to be routed from received I-PDUs to transmit I-PDUs. For configuration, see [ECUC\\_Com\\_00544](#page-189-1)

Stopping the receive I-PDU after the signals to be routed have been forwarded to the transmit I-PDU will not prevent the transmit I-PDU from being transmitted unless it is

**[SWS\_Com\_00360]** ⌈If the endianness of a received signal to be routed differs from the endianness of a related destination signal, the AUTOSAR COM module shall convert its endianness to the endianness of the destination signal.⌋

or group signals that are contained within a large I-PDU, see [SWS\\_Com\\_00598.](#page-206-7)

1) reset reception deadline monitoring timer for I-PDU based monitoring

processing stages on the receiver side (see also [Figure 5\)](#page-76-0):

4) endianness conversion and sign extension

2) endianness conversion and sign extension

3) I-PDU transmission mode selection

<span id="page-69-0"></span>⌋ (SRS\_GTW\_06055, SRS\_GTW\_06089)

processing stages on the sender side (see also [Figure 5\)](#page-76-0):

configuration container ComGwMapping.⌋ (SRS\_GTW\_06002)

⌋ (SRS\_GTW\_06055, SRS\_GTW\_06089)

SRS\_GTW\_06089)

destinations (1:n).

2) I-PDU callout

3) check of update-bits

1) set of update-bits

**7.10.1 Dealing with Signals**

4) I-PDU callout

stopped as well.

<span id="page-69-1"></span>(SRS\_GTW\_06061)

**7.10.2 Dealing with Group Signals**

71 of 220 Document ID 15: AUTOSAR\_SWS\_COM

the destination signal/ signal group after it was sent.⌋ (SRS\_Com\_02030)

ComGwMapping (ECUC\_Com\_00544).⌋ (SRS\_GTW\_06002, SRS\_GTW\_06056,

Stopping the receive I-PDU after the group signals to be routed have been forwarded to the transmit I-PDU will not prevent the transmit I-PDU from being transmitted un-

**[SWS\_Com\_00383]** ⌈The AUTOSAR COM module shall route all group signals belonging to the same signal group in a consistent manner. Therefore, the AUTOSAR COM module shall transfer the data of a signal group as one consistent (sub-)set of

<span id="page-70-2"></span>**[SWS\_Com\_00735]** ⌈The AUTOSAR COM module shall support routing consistently a subset of group signals of a source signal group into a reduced target signal

**[SWS\_Com\_00833]** ⌈The AUTOSAR COM module shall support routing of individual group signals of a source signal group to a individual target signals (which are not

**[SWS\_Com\_00362]** ⌈If the endianness of a received group signal to be routed differs from the endianness of a related destination (group) signal, the AUTOSAR COM module shall convert its endianness to the endianness of the destination (group)

**[SWS\_Com\_00701]** ⌈The AUTOSAR COM module's signal gateway shall route signal and group signals even if any configured reception deadline monitoring timeout

In case of a not in time received signal or group signal the AUTOSAR COM module's

The routing relations for signal groups are solely defined on the group signals. However, with respect to the update-bit the integrated signal gateway has to respect the update-bits of the enclosing signal groups. Hence, when update-bits of signal groups are referenced within this chapter the signal groups that include the

**[SWS\_Com\_00702]** ⌈If both, the received signal/ signal group and the destination signal/ signal group have an update-bit (ComUpdateBitPosition) configured and the update-bit of the received signal/ signal group is set, the AUTOSAR COM module shall route the signal/ signal group with the set update-bit and clear the update-bit of

SRS\_GTW\_06061)

less it is stopped as well.

group.⌋ (SRS\_GTW\_06056)

<span id="page-70-0"></span>signal.⌋ (SRS\_GTW\_06061)

expired.⌋ (SRS\_GTW\_06089)

**7.10.4 Handling of Update-Bits**

configured group signals are meant.

part of signal group).⌋ (SRS\_GTW\_06056)

data during a routing operation.⌋ (SRS\_GTW\_06056)

**7.10.3 Routing of Out-Timed Signals and Signal Groups**

<span id="page-70-1"></span>signal gateway will route these signal or group signal anyway.

72 of 220 Document ID 15: AUTOSAR\_SWS\_COM

**[SWS\_Com\_00703]** ⌈If the received signal/ signal group and the destination signal/ signal group have an update-bit (ComUpdateBitPosition) configured, and the updatebit of the received signal/ signal group is not set, the AUTOSAR COM module shall

**[SWS\_Com\_00704]** ⌈If the received signal/ signal group has an update-bit (ComUpdateBitPosition) configured, but the destination signal has no update-bit configured, and the update-bit is set, the AUTOSAR COM module shall route this signal/

**[SWS\_Com\_00705]** ⌈If the received signal/ signal group has an update-bit (ComUpdateBitPosition) configured, but the destination signal has no update-bit configured, and the update-bit is not set, the AUTOSAR COM module shall not route this

**[SWS\_Com\_00706]** ⌈If the received signal/ signal group has no update-bit (ComUpdateBitPosition) configured and the destination signal/ signal group has an update-bit configured, the AUTOSAR COM module shall set the update-bit of the destination signal when a new signal/ signal group was received and clear it after

To protect interrupt routines used for I-PDU reception from incalculable and perhaps expensive time usage, it is necessary to decouple the AUTOSAR COM module's

**[SWS\_Com\_00359]** ⌈The AUTOSAR COM module shall execute all functions of its signal gateway during the function call Com\_MainFunctionRouteSignals (SWS\_Com\_00400). During this function call, the AUTOSAR COM module's signal gateway shall check received routed signals and group signals and copy them from the related receive I-PDUs to the related transmit I-PDUs.⌋ (SRS\_BSW\_00425,

**[SWS\_Com\_00466]** ⌈Within Com\_MainFunctionRouteSignals, the AUTOSAR COM module shall evaluate the transfer properties and transmission modes and perform

In the case, that a target I-PDU contains gated signals with ComTransferProperty TRIGGERED that are newly received, the sending may be performed in either

**[SWS\_Com\_00539]** ⌈The AUTOSAR COM module shall sent out an I-PDU at most

once while one call to Com\_MainFunctionRouteSignals.⌋ (SRS\_GTW\_06055)

<span id="page-71-0"></span>sending of the destination signal/ signal group. ⌋ (SRS\_Com\_02030)

its routing actions in the following sequence, see also [Figure 2:](#page-40-0)

Com\_MainFunctionTx or Com\_MainFunctionRouteSignals.

2. evaluate the TMC of all gated signals 3. evaluate the TMS for the target I-PDUs

1. copy all gated signals from the source to the target I-PDUs

not route this signal/ signal group. ⌋ (SRS\_Com\_02030)

signal group without the update-bit.⌋ (SRS\_Com\_02030)

signal/ signal group.⌋ (SRS\_Com\_02030)

**7.10.5 Decoupling Signal Gateway** 

signal gateway from interrupt routines.

SRS\_BSW\_00432)

⌋ (SRS\_BSW\_00432)

*code*

COM\_E\_

COM\_E\_ PARAM\_ POINTER

PARAM 0x01

UNINIT 0x02

INIT\_FAILED 0x04

*Error value*

0x03

73 of 220 Document ID 15: AUTOSAR\_SWS\_COM

*Type of error Related error code Error value*

Transmission request was skipped COM\_E\_SKIPPED\_TRANSMISSION 0x05

Section 7.2 "Error Handling" of the document "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which

Based on this foundation, the following section specifies particular errors arranged in

*Type of error Related error* 

API service called with wrong parameter COM\_E\_

Invalid configuration set selection COM\_E\_

Error code if any API service (except Com\_GetStatus, Com\_GetVersion Info, Com\_MainFunctionRx, Com\_MainFunctionTx and Com\_Main FunctionRouteSignals) is called before the AUTOSAR COM module was

initialized with Com\_Init or after a call to Com\_DeInit

<span id="page-72-2"></span>⌋(SRS\_BSW\_00337, SRS\_BSW\_00414)

<span id="page-72-0"></span>**7.11Error Classification**

may occur in BSW modules.

**7.11.1 Development Errors**

**[SWS\_Com\_91014]**⌈

NULL pointer checking

**7.11.2 Runtime Errors**

**[SWS\_Com\_91015]**⌈

<span id="page-72-3"></span>⌋(SRS\_BSW\_00452)

**7.11.3 Transient Faults**

<span id="page-72-4"></span>There are no transient faults.

**7.11.4 Production Errors**

There are no production errors.

<span id="page-72-1"></span>the respective subsections below.

74 of 220 Document ID 15: AUTOSAR\_SWS\_COM

<span id="page-73-0"></span>**7.11.5 Extended Production Errors**

cessing steps in the following order:

2) check update-bits

4) data invalidation 5) reception filtering

7) notification ⌋ (SRS\_Com\_02037)

<span id="page-73-1"></span>There are no extended production errors.

**7.12AUTOSAR COM Module's Interaction Model**

3) endianness conversion and sign extension

the configured ComTimeoutNotification.⌋ (SRS\_Com\_02089)

This chapter corresponds to the chapter *Functional Model of Interaction Layer* of [\[17\].](#page-13-2) The following figures illustrate the behavior of the Interaction layer for external reception and external transmission. The complete functionality is shown but it depends on

**[SWS\_Com\_00396]** ⌈A received signal or signal group can be configured for various processing steps. The AUTOSAR COM module shall execute the configured pro-

the configuration what parts are present/ used in a concrete implementation.

1) reset reception deadline monitoring timer for I-PDU based monitoring

6) reset reception deadline monitoring timer for signal based monitoring

**[SWS\_Com\_00744]** ⌈In case both a ComRxDataTimeoutAction and a ComTimeout-Notification is configured for a ComSignal or a ComSignalGroup, the AUTOSAR COM module shall first call the configured ComRxDataTimeoutAction and then call

RTE

AUTOSAR COM

> PDU Router

*Com\_TxConfirmation*

**shadow buffer**

<span id="page-74-0"></span>75 of 220 Document ID 15: AUTOSAR\_SWS\_COM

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

<span id="page-75-0"></span>76 of 220 Document ID 15: AUTOSAR\_SWS\_COM

**Figure 4 The AUTOSAR COM module's interaction model for reception**

reset reception deadline monitoring timer for I-PDU based monitoring

*Com\_Receive SignalGroup*

*Com\_ReceiveSignal Com\_Cbk*

*Com\_Cbk RxAck*

*Com\_Cbk Inv*

Notification

*Com\_RxIndication*

**signal group internal representation I-PDU**

I-PDU Callout

**signal network representation signal group network representation**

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

<span id="page-76-0"></span>77 of 220 Document ID 15: AUTOSAR\_SWS\_COM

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

78 of 220 Document ID 15: AUTOSAR\_SWS\_COM

In order to provide a load distribution amongst different partitions (cores), the different parts of the Com-Stack shall be allocated to the different partitions. Hereby it shall be supported that such a partitioning happens on a per-network-type basis, i.e., the FlexRay, CAN, and Ethernet part of the Com-Stack shall be locatable onto

In order to support such a flexible allocation with reducing the amount of crosspartition communication (and thus (potentially blocking) synchronization) the main threads of execution in the Com module (namely the respective MainFunctions) can be split into different MainFunctions (at least one per partition). This way the flow of reception / transmission stays within the scope of a single network (and thus within a single partition) and therefore does not require special multi-partition capable communication and synchronization primitives. The only exception in the Com

In order to manage different timing requirements each MainFunction defines its time

**[SWS\_Com\_00885]** ⌈ComIPdus shall be processed within the MainFunction, which

**[SWS\_Com\_00886]** ⌈If ComPreparationNotification is configured, the respective Com\_CbkTxPrep shall be called within MainFunctionTx before I-PDU processing is

**[SWS\_Com\_00890]** ⌈ComMainFunctionRouteSignals shall only handle ComIPdus and their gateway signals routings which reference to the

SwCluC groups the AUTOSAR embedded software into cluster (SWCL). It describes Host- and Applicative Cluster. Per machine, there is one Host-Cluster which contains

From within a SWCL, the COM APIs are not accessed directly. Instead, accesses are done via a Proxy module ("Low Proxy"). For COM this means that it can have more

is referenced via ComIPduMainFunctionRef (see ECUC\_Com\_10012).⌋ ()

<span id="page-77-1"></span>ComMainFunctionRouteSignals via ComMainFunctionRouteSignalsRef.⌋ ()

most of or even all the BSW modules. The Applicative SWLC contain mostly

**7.14Software Cluster Connection Layer (SwCluC)**

module is the signal gateway which needs special consideration.

<span id="page-77-0"></span>**7.13Multicore Distribution**

different distinct partitions (cores).

base individually.

started.⌋ ()

application SW-C.

than one upper layer users:

User defined

The RTE (of the Host SWCL)

The SwCluC Low Proxy

79 of 220 Document ID 15: AUTOSAR\_SWS\_COM

For the callback-interface, COM can serve an arbitrary number of users, which each

There is a Low proxy on every ECUC partition, where COM services are used by the applicative SW-C. Proxies and COM only interact in the same partition scope. Any partition crossing of a signal or signal group has to be done within the the SWC or

define their individual set of callback functions.

within the Low Proxy.

80 of 220 Document ID 15: AUTOSAR\_SWS\_COM

INIT -- The AUTOSAR COM module is initialized and usable.

value 0.

*Description* This is a status value returned by the API service Com\_GetStatus().

The AUTOSAR COM module is not initialized or not usable. This shall be the default value after reset. This status shall have the

<span id="page-79-0"></span>**8 API Specification**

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

ComStack\_Types.h CbkHandleIdType (draft)

<span id="page-79-1"></span>**8.1 Imported Types**

**[SWS\_Com\_00609]**⌈

ComStack\_Types

<span id="page-79-2"></span>⌋(SRS\_BSW\_00301)

**8.2 Type Definitions**

<span id="page-79-3"></span>**8.2.1 Com\_StatusType**

*Kind* Enumeration

*Name* Com\_StatusType

COM\_

COM\_

UNINIT 0x00

**[SWS\_Com\_00819]**⌈

Std

*Range*

*Available* 

*via* Com.h

⌋(SRS\_BSW\_00335)

81 of 220 Document ID 15: AUTOSAR\_SWS\_COM

SupportedIPduGroups

Zero-based integer number; where IpduGroupId-max < Com

<span id="page-80-0"></span>**8.2.2 Com\_SignalIdType**

*Name* Com\_SignalIdType

<span id="page-80-1"></span>⌋(SRS\_Com\_02037, SRS\_BSW\_00441)

*Name* Com\_SignalGroupIdType

<span id="page-80-2"></span>⌋(SRS\_Com\_02041, SRS\_BSW\_00441)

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

82 of 220 Document ID 15: AUTOSAR\_SWS\_COM

<span id="page-81-0"></span>**8.2.5 Com\_ConfigType**

*Name* Com\_ConfigType

implementation specific

*Comment* The content of the initialization data structure is implementation specific

*Description* This is the type of the data structure containing the initialization data for COM.

**[SWS\_Com\_00321]** ⌈Non-reentrant functions do not have to check if they are called

Most of the COM functions are non-reentrant with respect to a concrete object. E.g. Com\_SendSignal is not reentrant for the same signal, but reentrant for different signals. Hence, if there are multiple callers of the AUTOSAR COM module they need to be synchronized on a system level, for example by using disjoint sets of signals and

The AUTOSAR COM module does not define a special COM return type. The API services return errors either by using the Std\_ReturnType as defined in [\[5\]](#page-12-9) or via a

Return codes of the AUTOSAR COM module are defined in [Table 8.](#page-82-1)

*Type* --

<span id="page-81-1"></span>⌋(SRS\_BSW\_00404, SRS\_BSW\_00441)

uint8 value mapped according to [Table 8.](#page-82-1)

**8.3 Function Definitions**

reentrant.⌋ (SRS\_BSW\_00312)

**[SWS\_Com\_00825]**⌈

*Kind* Structure

*Available via* Com.h

<span id="page-81-2"></span>I-PDU groups.

**8.3.1 Return Codes**

*Elements*

#define 0x80 Com.h

#define 0x81 Com.h

83 of 220 Document ID 15: AUTOSAR\_SWS\_COM

This service initializes internal and external interfaces and variables of the AUTO-SAR COM module layer for the further processing. After calling this function the

In configurations, in which Com is assigned to more than one partition (i.e. Com\_ MainFunctions are mapped to partitions), Com may provide one init function per

*(in)* config Pointer to the AUTOSAR COM module's configuration data.

inter-ECU communication is still disabled.

*Name Description Type Value Defined in*

**Table 8: Mapping of AUTOSAR COM module's return codes**

E\_OK the service has been accepted #define 0x00 Stan-

E\_NOT\_OK invocation of service failed #define 0x01 Stan-

the service is currently not available e.g. the corresponding I-PDU group is stopped

currently not possible, because a resource is currently in use. For example, the buffer

COM\_BUSY might, but must not, be returned whenever a signal of a large I-PDU

COM\_BUSY Successful execution of this function is

is accessed.

<span id="page-82-0"></span>**8.3.2 Start-Up and Control Services**

void Com\_Init (

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

const Com\_ConfigType\* config

of a large I-PDU is locked.

<span id="page-82-1"></span>⌋ (SRS\_BSW\_00348, SRS\_BSW\_00377, SRS\_BSW\_00441)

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

partition.

**[SWS\_Com\_00432]**⌈ *Service Name* Com\_Init

*[hex]* 0x01

AUTOSAR CP R21-11

dardTypes.h

dardTypes.h

84 of 220 Document ID 15: AUTOSAR\_SWS\_COM

**Caveats of Com\_DeInit:** It is not foreseen that Com\_DeInit pre-empts any AU-TOSAR COM module's function. The AUTOSAR COM module can relies on the rest

<span id="page-83-0"></span>**[SWS\_Com\_00129]** ⌈The AUTOSAR COM module's function Com\_DeInit shall stop

This service stops the inter-ECU communication. All started I-PDU groups are stopped and have to be started again, if needed, after Com\_Init is called. By a call to Com\_DeInit the AUTOSAR COM module is put into an not initialized state.

⌋(SRS\_BSW\_00344, SRS\_BSW\_00404, SRS\_BSW\_00405, SRS\_BSW\_00101,

The behavior of the AUTOSAR COM module is unspecified until a correct call to

**Caveats of Com\_Init:** It is not foreseen that Com\_Init pre-empts any other AUTOSAR COM module's function. The AUTOSAR COM module can relies on the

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

of the system that Com\_DeInit is not called in such a way.

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

SRS\_BSW\_00358, SRS\_BSW\_00414)

Com\_DeInit

 void )

void Com\_DeInit (

rest of the system that Com\_Init is not called in such a way.

85 of 220 Document ID 15: AUTOSAR\_SWS\_COM

*Reentrancy* Reentrant for different I-PDU groups. Non reentrant for the same I-PDU group.

**8.3.2.3 Com\_IpduGroupStart**

*Name* Com\_IpduGroupStart

)

*Sync/Async* Synchronous

void Com\_IpduGroupStart (

boolean initialize

Com\_IpduGroupIdType IpduGroupId,

*Reentrancy* Reentrant for different I-PDU groups. Non reentrant for the same I-PDU group.

initialize flag to request initialization of the data in the I-PDUs of this I-PDU

Starts a preconfigured I-PDU group. For example, cyclic I-PDUs will be sent out cyclically after the call of Com\_IpduGroupStart(). If Initialize is true all I-PDUs of the I-PDU group shall be (re-)initialized before the I-PDU group is started. That is they shall behave like after a start-up of COM, for example the old\_value of the filter ob-

jects and shadow buffers of signal groups have to be (re-)initialized.

IpduGroupId Id of I-PDU group to be started

group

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

*Service ID [hex]* 0x04

*Sync/Async* Synchronous

*Syntax*

**8.3.2.4 Com\_IpduGroupStop**

*Service Name* Com\_IpduGroupStop

)

void Com\_IpduGroupStop (

Com\_IpduGroupIdType IpduGroupId

*Parameters (in)* IpduGroupId Id of I-PDU group to be stopped

*(in)*

*[hex]* 0x03

86 of 220 Document ID 15: AUTOSAR\_SWS\_COM

Com\_IpduGroupIdType IpduGroupId

*Description* Stops a preconfigured I-PDU group. For example, cyclic I-PDUs will be stopped

*Reentrancy* Reentrant for different I-PDU groups. Non reentrant for the same I-PDU group.

*Parameters (in)* IpduGroupId Id of I-PDU group where reception DM shall be enabled.

*Description* Enables the reception deadline monitoring for the I-PDUs within the given I-

after the call of Com\_IpduGroupStop().

void Com\_EnableReceptionDM ( Com\_IpduGroupIdType IpduGroupId

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* None

*Available via* Com.h

**8.3.2.5 Com\_EnableReceptionDM**

*Service Name* Com\_EnableReceptionDM

PDU group.

**8.3.2.6 Com\_DisableReceptionDM**

*Service Name* Com\_DisableReceptionDM

*Syntax* void Com\_DisableReceptionDM (

)

⌋(SRS\_Com\_00218)

**[SWS\_Com\_91004]**⌈

*Service ID [hex]* 0x06

*out)* None

*Parameters (out)* None

*Return value* None

*Available via* Com.h

⌋(SRS\_Com\_00192)

**[SWS\_Com\_91003]**⌈

*Parameters (in-*

*Sync/Async* Synchronous

*Syntax*

87 of 220 Document ID 15: AUTOSAR\_SWS\_COM

and not usable

usable

*Description* Returns the status of the AUTOSAR COM module.

COM\_UNINIT: the AUTOSAR COM module is not initialized

COM\_INIT: the AUTOSAR COM module is initialized and

*Reentrancy* Reentrant for different I-PDU groups. Non reentrant for the same I-PDU group.

*Parameters (in)* IpduGroupId Id of I-PDU group where reception DM shall be disabled.

*Description* Disables the reception deadline monitoring for the I-PDUs within the given I-

Com\_StatusType Com\_GetStatus (

)

PDU group.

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

*Parameters (in)* None

*(inout)* None

*Parameters (out)* None

*Available via* Com.h

⌋(SRS\_BSW\_00331)

*Return value* Com\_Status-

Type

*Parameters* 

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Syntax*

*Parameters (in-*

*Sync/Async* Synchronous

88 of 220 Document ID 15: AUTOSAR\_SWS\_COM

SignalDataPtr Reference to the signal data to be transmitted.

**8.3.2.8 Com\_GetVersionInfo**

*Service Name* Com\_GetVersionInfo

)

void Com\_GetVersionInfo (

*Description* Returns the version information of this module.

<span id="page-87-0"></span>For configuration of Com\_GetVersionInfo see SWS\_Com\_00026.

Std\_VersionInfoType\* versioninfo

*Parameters (out)* versioninfo Pointer to where to store the version information of this module.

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

*Reentrancy* Reentrant

*Parameters* None

uint8 Com\_SendSignal ( Com\_SignalIdType SignalId, const void\* SignalDataPtr

SignalId Id of signal to be sent.

**[SWS\_Com\_00197]**⌈

*[hex]* 0x0a

*Syntax*

*Service ID* 

*Parameters* 

*(in)*

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Syntax*

89 of 220 Document ID 15: AUTOSAR\_SWS\_COM

Ptr Reference to the signal data to be transmitted.

E\_OK: service has been accepted

*Description* The service Com\_SendSignal updates the signal object identified by SignalId with

**[SWS\_Com\_00624]** ⌈The service Com\_SendSignal shall update the signal object identified by SignalId with the signal referenced by the SignalDataPtr parameter.⌋

**[SWS\_Com\_00625]** ⌈If the updated signal has the ComTransferProperty TRIG-GERED and it is assigned to an I-PDU with ComTxModeMode DIRECT or MIXED, then Com\_SendSignal shall perform an immediate transmission (within the next main function at the latest) of that I-PDU, unless the sending is delayed or prevented by

A related mechanism is for example the minimum delay timer (ComMinimum-

the signal referenced by the SignalDataPtr parameter.

was stopped

handling

COM\_SERVICE\_NOT\_AVAILABLE: corresponding I-PDU group

COM\_BUSY: in case the TP-Buffer is locked for large data types

*(inout)*

*Parameters* 

*(out)* None

*Return value* uint8

*Available via* Com.h

⌋(SRS\_Com\_02037)

(SRS\_Com\_02037)

DelayTime).

*Syntax*

*Service ID* 

*Parameters* 

*(in)*

other COM mechanisms.⌋ (SRS\_Com\_02037)

uint8 Com\_SendDynSignal ( Com\_SignalIdType SignalId, const void\* SignalDataPtr,

SignalId Id of signal to be sent.

uint16 Length

SignalData

**8.3.3.2 Com\_SendDynSignal**

*Service Name* Com\_SendDynSignal

)

*Sync/Async* Asynchronous

*Reentrancy* Reentrant

**[SWS\_Com\_00627]**⌈

*[hex]* 0x21

90 of 220 Document ID 15: AUTOSAR\_SWS\_COM

Length Length of the dynamic length signal

was stopped

Periodic transmission mode.⌋ (SRS\_Com\_02095)

E\_OK: service has been accepted

*Description* The service Com\_SendDynSignal updates the signal object identified by SignalId with the signal referenced by the SignalDataPtr parameter.

<span id="page-89-0"></span>**[SWS\_Com\_00628]** ⌈The service Com\_SendDynSignal shall update the signal object identified by SignalId with the signal referenced by the SignalDataPtr parameter.⌋

**[SWS\_Com\_00629]** ⌈If the updated signal (see [SWS\\_Com\\_00628\)](#page-89-0) has the ComTransferProperty *TRIGGERED*, then the function Com\_SendDynSignal shall perform an immediate transmission (within the next main function at the latest) of the I-PDU associated with the signal except when the signal is packed into an I-PDU with

**[SWS\_Com\_00630]** ⌈If the updated signal, see [SWS\\_Com\\_00628,](#page-89-0) has the ComTransferProperty *PENDING*, then the function Com\_SendDynSignal shall not perform a transmission of the I-PDU associated with the signal.⌋ (SRS\_Com\_02095)

There is no restriction regarding the minimal length of a dynamic length signal.

Hence, it is allowed that a dynamic length signal has zero length.

uint8 Com\_ReceiveSignal ( Com\_SignalIdType SignalId,

void\* SignalDataPtr

COM\_BUSY: in case the TP-Buffer is locked

SignalLength of this sent signal

E\_NOT\_OK: in case the Length is greater than the configured Com

COM\_SERVICE\_NOT\_AVAILABLE: corresponding I-PDU group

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

)

**[SWS\_Com\_00198]**⌈

*Service ID [hex]* 0x0b

*Sync/Async* Synchronous

*Syntax*

Reference to the location where the received signal data shall be

COM\_SERVICE\_NOT\_AVAILABLE: corresponding I-PDU group

COM\_BUSY: in case the TP-Buffer is locked for large data types

91 of 220 Document ID 15: AUTOSAR\_SWS\_COM

*(inout)* Length in: maximum length that could be received out: length of the dynamic

*Reentrancy* Reentrant

*(inout)* None

*Return value* uint8

*Available via* Com.h

⌋(SRS\_Com\_02037)

(SRS\_Com\_02037)

**[SWS\_Com\_00690]**⌈

*Service Na-*

*me*

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*[hex]* 0x22

**8.3.3.4 Com\_ReceiveDynSignal**

)

*Sync/Async* Synchronous

*Reentrancy* Reentrant

Com\_ReceiveDynSignal

 void\* SignalDataPtr, uint16\* Length

*(in)* SignalId Id of signal to be received.

length signal

uint8 Com\_ReceiveDynSignal ( Com\_SignalIdType SignalId,

*Parameters* 

*Parameters* 

*(out)*

*Parameters (in)* SignalId Id of signal to be received.

stored

was stopped

handling

location specified by SignalDataPtr.

E\_OK: service has been accepted

*Description* Com\_ReceiveSignal copies the data of the signal identified by SignalId to the

**[SWS\_Com\_00631]** ⌈The service Com\_ReceiveSignal shall copy the data of the signal object identified by SignalId to the position referenced by SignalDataPtr.⌋

**Caveats of Com\_ReceiveSignal:** The AUTOSAR COM module relies on the fact the SignalDataPtr is properly aligned with respect to the data type of the signal with

the given SignalId. The caller of Com\_ReceiveSignal has to ensure this.

SignalData

Ptr

reference to the location where the received signal data shall be

E\_NOT\_OK: in case the Length (as in-parameter) is smaller than the

COM\_SERVICE\_NOT\_AVAILABLE: corresponding I-PDU group was

92 of 220 Document ID 15: AUTOSAR\_SWS\_COM

*Parameters* 

*Description*

*Return value* uint8

*Available via* Com.h

(SRS\_Com\_02092)

SignalData

⌋(SRS\_Com\_02092, SRS\_Com\_02095)

parameter Length.⌋ (SRS\_Com\_02092)

**8.3.3.5 Com\_SendSignalGroup**

*Service Name* Com\_SendSignalGroup

)

*Sync/Async* Asynchronous

*Reentrancy* Reentrant

*Parameters (in)* SignalGroup

**[SWS\_Com\_00200]**⌈

*Service ID [hex]* 0x0d

*(inout)* None

*(out)* None

*Syntax*

*Parameters* 

*Parameters* 

stored

stopped

signal at the position given by the Length parameter.

E\_OK: service has been accepted

received length of the dynamic length signal

COM\_BUSY: in case the TP-Buffer is locked

**[SWS\_Com\_00711]** ⌈The service Com\_ReceiveDynSignal shall copy the data of the signal object identified by SignalId to the position referenced by SignalDataPtr.⌋

**[SWS\_Com\_00712]** ⌈The service Com\_ReceiveDynSignal shall return the calculated length (see [SWS\\_Com\\_00758\)](#page-65-2) of the dynamic length signal identified by SignalId in

**[SWS\_Com\_00724]** ⌈In case, the Length (as in-parameter) is smaller than the received length of the dynamic length signal, Com\_ReceiveDynSignal shall not copy

any data to the position referenced by SignalDataPtr.⌋ (SRS\_Com\_02092)

uint8 Com\_SendSignalGroup (

*Return value* uint8 E\_OK: service has been accepted

Com\_SignalGroupIdType SignalGroupId

Id Id of signal group to be sent.

Com\_ReceiveDynSignal copies the data of the signal identified by SignalId to the location specified by SignalDataPtr and stores the length of the dynamical length

Ptr

*(out)*

COM\_SERVICE\_NOT\_AVAILABLE: corresponding I-PDU group

COM\_BUSY: in case the TP-Buffer is locked for large data types

was stopped

*Description* The service Com\_SendSignalGroup copies the content of the associated shadow

**[SWS\_Com\_00635]** ⌈The service Com\_SendSignalGroup shall copy the content of the shadow buffer referenced by parameter SignalGroupId to the associated I-PDU.⌋

**[SWS\_Com\_00637]** ⌈Configuration of Com\_SendSignalGroup: A signal group must be configured before this call. See [ECUC\\_Com\\_00345](#page-172-1) for details.⌋

handling

buffer to the associated I-PDU.

uint8 Com\_ReceiveSignalGroup (

Com\_SignalGroupIdType SignalGroupId

Id Id of signal group to be received.

was stopped

handling

I-PDU to the shadow buffer.

*Available via* Com.h

⌋(SRS\_Com\_02041)

(SRS\_Com\_02041)

(SRS\_Com\_02041)

**[SWS\_Com\_00201]**⌈

*Service ID [hex]* 0x0e

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*(inout)* None

*(out)* None

*Return value* uint8

*Available via* Com.h

*Parameters (in)* SignalGroup

*Syntax*

*Parameters* 

*Parameters* 

**8.3.3.6 Com\_ReceiveSignalGroup**

)

*Service Name* Com\_ReceiveSignalGroup

93 of 220 Document ID 15: AUTOSAR\_SWS\_COM

*Description* The service Com\_ReceiveSignalGroup copies the received signal group from the

E\_OK: service has been accepted

COM\_SERVICE\_NOT\_AVAILABLE: corresponding I-PDU group

COM\_BUSY: in case the TP-Buffer is locked for large data types

94 of 220 Document ID 15: AUTOSAR\_SWS\_COM

group was stopped

types handling

array representation of the signal group.

E\_OK: service has been accepted

The service Com\_SendSignalGroupArray copies the content of the provided Signal GroupArrayPtr to the associated I-PDU. The provided data shall correspond to the

COM\_SERVICE\_NOT\_AVAILABLE: corresponding I-PDU

COM\_BUSY: in case the TP-Buffer is locked for large data

**[SWS\_Com\_00638]** ⌈The service Com\_ReceiveSignalGroup shall copy the received

After this call, the group signals could be copied from the shadow buffer to the users

**[SWS\_Com\_00639]** ⌈Configuration of Com\_ReceiveSignalGroup: A signal group must be configured before this call. See [ECUC\\_Com\\_00345](#page-172-1) for details.⌋

**[SWS\_Com\_00461]** ⌈The AUTOSAR COM module shall always copy the last known data, or the ComSignalInitValue(s) if not yet written, of the I-PDU to the shadow buffer by a call to Com\_ReceiveSignalGroup even if the I-PDU is stopped and COM\_-

signal group from the I-PDU to the shadow buffer.⌋ (SRS\_Com\_02041)

(e.g. RTE, SwCluC) by calling Com\_ReceiveSignal.

**8.3.3.7 Com\_SendSignalGroupArray**

*Service Name* Com\_SendSignalGroupArray

SignalGroupArray

)

*Sync/Async* Asynchronous

*Reentrancy* Reentrant

SERVICE\_NOT\_AVAILABLE is returned.⌋ (SRS\_Com\_02041)

uint8 Com\_SendSignalGroupArray ( Com\_SignalGroupIdType SignalGroupId,

const uint8\* SignalGroupArrayPtr

SignalGroupId Id of signal group to be sent.

Ptr Reference to the signal group array.

⌋(SRS\_Com\_02041)

(SRS\_Com\_02041)

**[SWS\_Com\_00851]**⌈

*[hex]* 0x23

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

95 of 220 Document ID 15: AUTOSAR\_SWS\_COM

reference to the location where the received signal group array

COM\_SERVICE\_NOT\_AVAILABLE: corresponding I-PDU

COM\_BUSY: in case the TP-Buffer is locked for large data

*Available via* Com.h

(SRS\_Com\_00177)

**[SWS\_Com\_00854]**⌈

*[hex]* 0x24

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*(inout)* None

*Return value* uint8

*Available via* Com.h

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(out)*

⌋(SRS\_Com\_02112, SRS\_Com\_02041)

(SRS\_Com\_02112, SRS\_Com\_02041)

**8.3.3.8 Com\_ReceiveSignalGroupArray**

*Service Name* Com\_ReceiveSignalGroupArray

)

uint8 Com\_ReceiveSignalGroupArray ( Com\_SignalGroupIdType SignalGroupId,

*(in)* SignalGroupId Id of signal group to be received.

shall be stored

types handling

group was stopped

*Description* The service Com\_ReceiveSignalGroupArray copies the received signal group array

E\_OK: service has been accepted

representation from the PDU to the location designated by SignalGroupAr-rayPtr.

SignalGroupArray

Ptr

⌋(SRS\_Com\_02112, SRS\_Com\_02041)

uint8\* SignalGroupArrayPtr

**[SWS\_Com\_00852]** ⌈The service Com\_SendSignalGroupArray shall copy the content designated by the SignalGroupArrayPtr to the associated I-PDU.⌋

**[SWS\_Com\_00853]** ⌈The Com\_SendSignalGroupArray API shall only be available when the configuration switch ComEnableSignalGroupArrayApi is enabled.⌋

96 of 220 Document ID 15: AUTOSAR\_SWS\_COM

SignalDataPtr Reference to the location where the received signal data shall be

Com\_ReceiveSignalWithMetaData copies the data of the signal identified by Signal Id to the location specified by SignalDataPtr. The received meta data is stored at the

**[SWS\_Com\_00855]** ⌈The service Com\_ReceiveSignalGroupArray shall copy the array representation of the received signal group from the I-PDU to the location des-

**[SWS\_Com\_00856]** ⌈The Com\_ReceiveSignalGroupArray API shall only be available when the configuration switch ComEnableSignalGroupArrayApi is enabled.⌋

**[SWS\_Com\_00857]** ⌈The AUTOSAR COM module shall always copy the last known data, or the ComSignalInitValues if not yet written, of the I-PDU to the SignalGroupArrayPtr by a call to Com\_ReceiveSignalGroupArray even if the I-PDU is stopped and COM\_SERVICE\_NOT\_AVAILABLE is returned.⌋ (SRS\_Com\_02041)

ignated by SignalGroupArrayPtr.⌋ (SRS\_Com\_02112, SRS\_Com\_02041)

(SRS\_Com\_00177)

**[SWS\_Com\_91005]**⌈

)

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*(inout)* None

*Return value* uint8 --

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

*Available via* Com.h

*(out)*

⌋()

*[hex]* 0x49

**8.3.3.9 Com\_ReceiveSignalWithMetaData**

*Service Name* Com\_ReceiveSignalWithMetaData

 void\* SignalDataPtr, uint8\* MetaDataPtr

uint8 Com\_ReceiveSignalWithMetaData (

Com\_SignalIdType SignalId,

*(in)* SignalId Id of signal to be received.

stored

position given by the MetaDataPtr parameter.

MetaDataPtr Pointer to the meta data of the signal

97 of 220 Document ID 15: AUTOSAR\_SWS\_COM

uint8 Com\_ReceiveSignalGroupWithMetaData ( Com\_SignalGroupIdType SignalGroupId,

DataPtr reference to the location where the received signal data shall be stored

AVAILABLE: corresponding I-PDU group was stopped

Com\_ReceiveDynSignalWithMetaData copies the data of the signal identified by SignalId to the location specified by SignalDataPtr and stores the length of the dynamical length signal at the position given by the Length parameter. The received

COM\_BUSY: in case the TP-Buffer is locked

meta data is stored at the position given by the MetaDataPtr parameter.

E\_NOT\_OK: in case the Length (as in-parameter) is smaller than the received length of the dynamic length signal COM\_SERVICE\_NOT\_

**8.3.3.10 Com\_ReceiveDynSignalWithMetaData**

*Name* Com\_ReceiveDynSignalWithMetaData

 void\* SignalDataPtr, uint16\* Length, uint8\* MetaDataPtr

*(in)* SignalId Id of signal to be received.

**8.3.3.11 Com\_ReceiveSignalGroupWithMetaData**

*Service Name* Com\_ReceiveSignalGroupWithMetaData

uint8\* MetaDataPtr

Com\_SignalIdType SignalId,

uint8 Com\_ReceiveDynSignalWithMetaData (

Ptr Pointer to the meta data of the signal

E\_OK: service has been accepted

**[SWS\_Com\_91006]**⌈

)

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

⌋()

*Syntax*

*(out)*

*(inout)* None

*Return value* uint8

*Available via* Com.h

**[SWS\_Com\_91007]**⌈

Signal

Length --

MetaData

*[hex]* 0x4a

98 of 220 Document ID 15: AUTOSAR\_SWS\_COM

)

*Sync/Async* Synchronous

*(in)* SignalGroupId Id of signal group to be received.

*(out)* MetaDataPtr Pointer to the meta data of the signal group

was stopped

handling

position given by the MetaDataPtr parameter.

Com\_ReceiveSignalGroupArrayWithMetaData

Com\_SignalGroupIdType SignalGroupId,

*(in)* SignalGroupId Id of signal group to be received.

void Com\_ReceiveSignalGroupArrayWithMetaData (

**8.3.3.12 Com\_ReceiveSignalGroupArrayWithMetaData**

uint8\* SignalGroupArrayPtr,

uint8\* MetaDataPtr

E\_OK: service has been accepted

The service Com\_ReceiveSignalGroupWithMetaData copies the received signal group from the I-PDU to the shadow buffer. The received meta data is stored at the

COM\_SERVICE\_NOT\_AVAILABLE: corresponding I-PDU group

COM\_BUSY: in case the TP-Buffer is locked for large data types

*Reentrancy* Reentrant

*(inout)* None

*Return value* uint8

*Available via* Com.h

**[SWS\_Com\_91008]**⌈

)

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Service Na-*

*me*

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*(inout)* None

*[hex]* 0x4c

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

⌋()

*[hex]* 0x4b

reference to the location where the received signal group

array shall be stored

MetaDataPtr Pointer to the meta data of the signal group.

The service Com\_ReceiveSignalGroupArrayWithMetaData copies the received signal group array representation from the PDU to the location designated by Signal GroupAr-rayPtr. The received meta data is stored at the position given by the Meta

99 of 220 Document ID 15: AUTOSAR\_SWS\_COM

E\_OK: service has been accepted

COM\_SERVICE\_NOT\_AVAILABLE: corresponding I-PDU group

COM\_BUSY: in case the TP-Buffer is locked for large data types

The service Com\_SendSignalWithMetaData updates the signal object identified by SignalId with the signal referenced by the SignalDataPtr parameter. The meta data

SignalDataPtr Reference to the signal data to be transmitted.

MetaDataPtr Pointer to the meta data of the signal

was stopped

handling

is provided via the MetaDataPtr parameter.

*Parameters* 

*Description*

*Return value* None

*Available via* Com.h

**[SWS\_Com\_91009]**⌈

)

*Sync/Async* Asynchronous

*Reentrancy* Reentrant

SignalGroupArray

DataPtr parameter.

**8.3.3.13 Com\_SendSignalWithMetaData**

*Service Name* Com\_SendSignalWithMetaData

uint8 Com\_SendSignalWithMetaData (

SignalId Id of signal to be sent.

 Com\_SignalIdType SignalId, const void\* SignalDataPtr, const uint8\* MetaDataPtr

Ptr

*(out)*

⌋()

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

*(inout)* None

*(out)* None

*Return value* uint8

*Available via* Com.h

*(in)*

*[hex]* 0x4d

100 of 220 Document ID 15: AUTOSAR\_SWS\_COM

⌋()

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

⌋()

*(inout)* None

*(out)* None

*Return value* uint8

*Available via* Com.h

**[SWS\_Com\_91011]**⌈

*(in)*

*[hex]* 0x4e

**[SWS\_Com\_91010]**⌈

**8.3.3.14 Com\_SendDynSignalWithMetaData**

*Service Name* Com\_SendDynSignalWithMetaData

uint16 Length,

SignalData

)

*Sync/Async* Asynchronous

*Reentrancy* Reentrant

uint8 Com\_SendDynSignalWithMetaData (

SignalId Id of signal to be sent.

Ptr Reference to the signal data to be transmitted.

E\_OK: service has been accepted

COM\_BUSY: in case the TP-Buffer is locked

The service Com\_SendDynSignalWithMetaData updates the signal object identified by SignalId with the signal referenced by the SignalDataPtr parameter. The meta

SignalLength of this sent signal

E\_NOT\_OK: in case the Length is greater than the configured Com

COM\_SERVICE\_NOT\_AVAILABLE: corresponding I-PDU group

Length Length of the dynamic length signal

MetaDataPtr Pointer to the meta data of the signal

was stopped

data is provided via the MetaDataPtr parameter.

**8.3.3.15 Com\_SendSignalGroupWithMetaData**

 Com\_SignalIdType SignalId, const void\* SignalDataPtr,

const uint8\* MetaDataPtr

101 of 220 Document ID 15: AUTOSAR\_SWS\_COM

*Service Name* Com\_SendSignalGroupWithMetaData

)

*Sync/Async* Asynchronous

*Reentrancy* Reentrant

const uint8\* MetaDataPtr

uint8 Com\_SendSignalGroupWithMetaData ( Com\_SignalGroupIdType SignalGroupId,

SignalGroupId Id of signal group to be sent.

was stopped

uint8 Com\_SendSignalGroupArrayWithMetaData (

 Com\_SignalGroupIdType SignalGroupId, const uint8\* SignalGroupArrayPtr,

handling

the MetaDataPtr parameter.

**8.3.3.16 Com\_SendSignalGroupArrayWithMetaData**

*Name* Com\_SendSignalGroupArrayWithMetaData

const uint8\* MetaDataPtr

MetaDataPtr Pointer to the meta data of the signal group

E\_OK: service has been accepted

The service Com\_SendSignalGroupWithMetaData copies the content of the associated shadow buffer to the associated I-PDU. The meta data is provided via

COM\_SERVICE\_NOT\_AVAILABLE: corresponding I-PDU group

COM\_BUSY: in case the TP-Buffer is locked for large data types

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

⌋()

*Service* 

*Syntax*

*Service ID* 

*[hex]* 0x50

*(inout)* None

*(out)* None

*Return value* uint8

*Available via* Com.h

**[SWS\_Com\_91012]**⌈

)

*Sync/Async* Asynchronous

*Reentrancy* Reentrant

*(in)*

*[hex]* 0x4f

102 of 220 Document ID 15: AUTOSAR\_SWS\_COM

COM\_SERVICE\_NOT\_AVAILABLE: corresponding I-PDU group is stopped, no ComSignalDataInvalidValue is configured for the given signalId

E\_OK: service has been accepted

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

⌋()

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(in)*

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

Signal

*Reentrancy* Reentrant

*(inout)* None

*(out)* None

*Return value* uint8

SignalGroupId Id of signal group to be sent.

Ptr Reference to the signal group array.

MetaDataPtr Pointer to the meta data of the signal group.

group was stopped

types handling

ded via the MetaDataPtr parameter.

uint8 Com\_InvalidateSignal ( Com\_SignalIdType SignalId

Id Id of signal to be invalidated.

E\_OK: service has been accepted

The service Com\_SendSignalGroupArrayWithMetaData copies the content of the provided SignalGroupArrayPtr to the associated I-PDU. The provided data shall correspond to the array representation of the signal group. The meta data is provi-

COM\_SERVICE\_NOT\_AVAILABLE: corresponding I-PDU

COM\_BUSY: in case the TP-Buffer is locked for large data

SignalGroupArray

*(in)*

103 of 220 Document ID 15: AUTOSAR\_SWS\_COM

COM\_BUSY: in case the TP-Buffer is locked

The service Com\_InvalidateSignalGroup invalidates all group signals of the signal group with the given SignalGroupId by setting their values to their configured Com

E\_OK: service has been accepted

COM\_SERVICE\_NOT\_AVAILABLE: corresponding I-PDU group is stopped, no ComSignalDataInvalidValue is configured for any of the

COM\_BUSY: in case the TP-Buffer is locked

*Description* The service Com\_InvalidateSignal invalidates the signal with the given SignalId by setting its value to its configured ComSignalDataInvalidValue.

See Chapter 7.4.4 for further information about the signal invalidation mechanism.

**[SWS\_Com\_00642]** ⌈After invaliding the signal data, the function Com\_Invalidate-Signal shall perform a call of Com\_SendSignal internally, for details see

**[SWS\_Com\_00643]** ⌈Com\_InvalidateSignal shall return COM\_SERVICE\_NOT\_- AVAILABLE in case no ComSignalDataInvalidValue [\(ECUC\\_Com\\_00391\)](#page-165-0) is config-

ured for the signal with the given SignalId.⌋ (SRS\_Com\_02077)

uint8 Com\_InvalidateSignalGroup ( Com\_SignalGroupIdType SignalGroupId

GroupId Id of signal group to be invalidated.

group signals

SignalDataInvalidValues.

*Available via* Com.h

⌋(SRS\_Com\_02077)

**[SWS\_Com\_00557]**⌈

*[hex]* 0x1b

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

*(in)*

[SWS\\_Com\\_00099.](#page-43-1)⌋ (SRS\_Com\_02077)

**8.3.3.18 Com\_InvalidateSignalGroup**

*Service Name* Com\_InvalidateSignalGroup

)

*Sync/Async* Asynchronous

Signal

*Reentrancy* Reentrant

*(inout)* None

*(out)* None

*Return value* uint8

*Available via* Com.h

104 of 220 Document ID 15: AUTOSAR\_SWS\_COM

For further information about the signal invalidation mechanism, see Chapter 7.4.4.

Std\_ReturnType Com\_TriggerIPDUSend (

triggered

**[SWS\_Com\_00645]** ⌈After invaliding the signal group data, the function Com\_InvalidateSignalGroup shall perform a call of Com\_SendSignalGroup internal-

*Parameters (in)* PduId The I-PDU-ID of the I-PDU that shall be triggered for sending

*Description* By a call to Com\_TriggerIPDUSend the I-PDU with the given ID is triggered for

**[SWS\_Com\_00861]** ⌈By a call to Com\_TriggerIPDUSend, the AUTOSAR COM shall trigger the I-PDU with the given ID for transmission only if the I-PDU is started.⌋

In case a stopped I-PDU is triggered for transmission, just E\_NOT\_OK is returned. For stopped I-PDUs no triggers are stored for a later execution after a potential (re-)

**[SWS\_Com\_00388]** ⌈When an I-PDU is transmitted because of the function Com\_TriggerIPDUSend or Com\_TriggerIPDUSendWithMetaData, the AUTOSAR COM module shall only take the minimum delay time into account. That is the AU-TOSAR COM module shall postpone transmissions if necessary and reset the mini-

E\_OK: I-PDU was triggered for transmission

E\_NOT\_OK: I-PDU is stopped, the transmission could not be

⌋(SRS\_Com\_02077)

ly.⌋ (SRS\_Com\_02077)

**[SWS\_Com\_00348]**⌈

*Service ID [hex]* 0x17

*(inout)* None

*Parameters (out)* None

*Available via* Com.h

⌋(SRS\_Com\_02037)

(SRS\_Com\_02037)

starting of the I-PDU.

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

105 of 220 Document ID 15: AUTOSAR\_SWS\_COM

PduId The I-PDU-ID of the I-PDU that shall be triggered for sending

E\_NOT\_OK: I-PDU is stopped, the transmission could not be

mum delay timer in case of transmissions. The AUTOSAR COM module shall not take into account all other transmission mode related parameters like ComTxMode-

**[SWS\_Com\_00492]** ⌈If an I-PDU triggered by Com\_TriggerIPDUSend or Com\_TriggerIPDUSendWithMetaData has a configured I-PDU-callout, see [ECUC\\_Com\\_00387,](#page-151-1) then the function Com\_TriggerIPDUSend or Com\_Trigger-IPDUSendWithMetaData repectively shall also call this I-PDU-Callout.⌋

If within the Com\_TriggerIPDUSend function, another call to Com\_TriggerIPDUSend is invoked the application programmer must take care to not create infinite recursions. Both, direct recursions by invoking Com\_TriggerIPDUSend with the same ComPduId again and indirect recursions with longer recursion paths are theoretically

The previous paragraph is also true for Com\_TriggerIPDUSendWithMetaData as well

**[SWS\_Com\_00867]** ⌈In case a large I-PDU is triggered for transmission by Com\_TriggerIPDUSend and the buffer of the large I-PDU is currently locked, the AUTOSAR COM shall store the transmit request and transmit the I-PDU when the

Std\_ReturnType Com\_TriggerIPDUSendWithMetaData (

MetaData Pointer to the meta data of the signal

*Return value* Std\_ReturnType E\_OK: I-PDU was triggered for transmission

as for combinations of these two I-PDU triggering functions.

buffer is available again.⌋ (SRS\_Com\_02037)

**8.3.3.20 Com\_TriggerIPDUSendWithMetaData**

*Name* Com\_TriggerIPDUSendWithMetaData

 PduIdType PduId, const uint8\* MetaData

NumberOfRepetitions.⌋ (SRS\_Com\_02037)

(SRS\_Com\_02037)

**[SWS\_Com\_00858]**⌈

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*(in)*

*[hex]* 0x28

possible.

106 of 220 Document ID 15: AUTOSAR\_SWS\_COM

PduId Id of the I-PDU of which the transmission mode shall be changed.

triggered

By a call to Com\_TriggerIPDUSendWithMetaData the AUTOSAR COM module updates its internal metadata for the I-PDU with the given ID by copying the metadata from the given position and with respect to length of the globally configured Meta

DataType of this I-PDU. Then the I-PDU is triggered for transmission.

**[SWS\_Com\_00862]** ⌈By a call to Com\_TriggerIPDUSendWithMetaData, the AU-TOSAR COM shall trigger the I-PDU with the given ID for transmission only if the I-

In case a stopped I-PDU is triggered for transmission, just E\_NOT\_OK is returned. There is no mechanism in COM to store the triggering and to execute it after a poten-

**[SWS\_Com\_00868]** ⌈In case a large I-PDU is triggered for transmission by Com\_TriggerIPDUSendWithMetaData and the buffer of the large I-PDU is currently locked, the AUTOSAR COM shall store the transmit request with the given MetaData

and transmit the I-PDU when the buffer is available again.⌋ (SRS\_Com\_02037)

*Description*

*Available via* Com.h

⌋(SRS\_Com\_02037)

PDU is started.⌋ (SRS\_Com\_02037)

**8.3.3.21 Com\_SwitchIpduTxMode**

*Name* Com\_SwitchIpduTxMode

)

*Sync/Async* Synchronous

void Com\_SwitchIpduTxMode (

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

Mode the transmission mode that shall be set.

 PduIdType PduId, boolean Mode

**[SWS\_Com\_00784]**⌈

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* None

*(in)*

*[hex]* 0x27

tial (re-)starting of the I-PDU.

The service Com\_SwitchIpduTxMode sets the transmission mode of the I-PDU referenced by PduId to Mode. In case the transmission mode changes, the new mode shall immediately be effective (see SWS\_Com\_00239). In case the requested transmission mode was already active for this I-PDU, the call will have no effect.

**[SWS\_Com\_00881]** ⌈When the transmission mode of an I-PDU is explicitly set by Com\_SwitchIpduTxMode, the AUTOSAR COM shall defer the cyclic transmissions of

By mixing the signal based TMS and explicit TMS by Com\_SwitchIpduTxMode for the same I-PDU, it must be noted that the signal base TMS might switch back the manual set mode during a call to Com\_SendSignal or Com\_SendSignalGroup for this I-PDU. Therefore, mixing explicit and manual TMS for one I-PDU must be care-

The new transmission mode is immediately effective (within the next main function at the latest), however, ongoing TP transmission will be finished. In this case if the new transmission mode would necessitate a new transmission then COM\_E\_SKIPPED\_TRANSMISSION runtime error will be reported (see

this I-PDU by ComTxModeTimeOffset.⌋ (SRS\_Com\_02082)

**8.4 Callback Functions and Notifications**

 PduIdType TxPduId, PduInfoType\* PduInfoPtr

Std\_ReturnType Com\_TriggerTransmit (

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*(in)* TxPduId ID of the SDU that is requested to be transmitted.

107 of 220 Document ID 15: AUTOSAR\_SWS\_COM

Contains a pointer to a buffer (SduDataPtr) to where the SDU data shall be copied, and the available buffer size in SduLengh. On return, the service will indicate the length of the copied SDU data in SduLength.

*Description*

*Available via* Com.h

⌋(SRS\_Com\_02082)

fully designed, if used at all.

<span id="page-106-1"></span>**8.4.1 Com\_TriggerTransmit**

*Name* Com\_TriggerTransmit

)

*Sync/Async* Synchronous

*(inout)* PduInfoPtr

<span id="page-106-0"></span>SWS\_Com\_00863).

**[SWS\_Com\_00001]**⌈

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*[hex]* 0x41

E\_OK: SDU has been copied and SduLength indicates the number of

E\_NOT\_OK: No SDU data has been copied. PduInfoPtr must not be used since it may contain a NULL pointer or point to invalid data.

Within this API, the upper layer module (called module) shall check whether the available data fits into the buffer size reported by PduInfoPtr->SduLength. If it fits, it shall copy its data into the buffer provided by PduInfoPtr->SduDataPtr and update the length of the actual copied data in PduInfoPtr->SduLength. If not, it returns E\_

**[SWS\_Com\_00647]** ⌈Within the function Com\_TriggerTransmit, the AUTOSAR COM module shall copy the contents of its I-PDU transmit buffer to the L-PDU buffer given by PduInfoPtr->SduDataPtr and update PduInfoPtr->SduLength with length of the

**[SWS\_Com\_00869]** ⌈In case the given PduInfoPtr->SduLength is smaller than the actual PDU-length, Com\_TriggerTransmit shall not copy any data and return

<span id="page-107-0"></span>**[SWS\_Com\_00884]** ⌈Com\_TriggerTransmit shall not copy any data and return

<span id="page-107-1"></span>**[SWS\_Com\_00475]** ⌈Com\_TriggerTransmit is not interfered by the I-PDU minimum delay time and shall not reset the minimum delay timer, see [ECUC\\_Com\\_00181.](#page-157-1)⌋

The function Com\_TriggerTransmit behaves independent of the configured transmis-

**Use case:** This function is used e.g. by the LIN Master for sending out a LIN frame. In this case, the trigger transmit can be initiated by the Master schedule table itself or a received LIN header. The FlexRay Interface for requesting PDUs to be sent in stat-

Once the PDU Router has successfully sent the I-PDU, the PDU Router will call

**Caveats of Com\_TriggerTransmit:** This function might be called in interrupt con-

ic part (synchronous to the FlexRay global time) also uses this function.

108 of 220 Document ID 15: AUTOSAR\_SWS\_COM

*Parameters* 

*Return value*

*Description*

*Available via* Com.h

⌋(SRS\_Com\_02045)

(SRS\_Com\_02045)

Com\_TxConfirmation.

sion mode.

text.

*(out)* None

Std\_- Return-Type

copied bytes.

NOT\_OK without changing PduInfoPtr.

copied data accordingly.⌋ (SRS\_Com\_02045)

E\_NOT\_OK if the I-PDU is stopped.⌋ (SRS\_Com\_02045)

E\_NOT\_OK.⌋ (SRS\_Com\_02045)

109 of 220 Document ID 15: AUTOSAR\_SWS\_COM

*Description* Indication of a received PDU from a lower layer communication interface module.

<span id="page-108-1"></span>**Caveats of Com\_RxIndication:** This function might be called in interrupt context.

<span id="page-108-0"></span>**8.4.2 Com\_RxIndication**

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

110 of 220 Document ID 15: AUTOSAR\_SWS\_COM

*Description* The lower layer communication interface module confirms the transmission of a

*Parameters (in)*

*Parameters* 

*Parameters* 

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

id Identification of the received I-PDU.

ther the transmission was successful or not.

failed.

result E\_OK: The PDU was received. E\_NOT\_OK: Reception of the PDU

*Description* Called after an I-PDU has been received via the TP API, the result indicates whe-

<span id="page-109-0"></span>**Caveats of Com\_TpRxIndication:** This function might be called in interrupt context.

111 of 220 Document ID 15: AUTOSAR\_SWS\_COM

BufReq\_ReturnType Com\_StartOfReception (

**Caveats of Com\_TxConfirmation:** This function might be called in interrupt context,

<span id="page-110-0"></span>e.g. from transmit interrupt.

**[SWS\_Com\_00725]**⌈

*[hex]* 0x48

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* None

*Available via* Com.h

<span id="page-110-1"></span>⌋(SRS\_Com\_02095)

**[SWS\_Com\_00691]**⌈

*Service* 

*Syntax*

**8.4.6 Com\_StartOfReception**

*Name* Com\_StartOfReception

)

*Service ID* 0x46

PduIdType id,

 const PduInfoType\* info, PduLengthType TpSduLength, PduLengthType\* bufferSizePtr

*(in)*

**8.4.5 Com\_TpTxConfirmation**

)

*Service Name* Com\_TpTxConfirmation

PduIdType id,

void Com\_TpTxConfirmation (

PDU failed.

id Identification of the transmitted I-PDU.

*Description* This function is called after the I-PDU has been transmitted on its network, the result indicates whether the transmission was successful or not.

result E\_OK: The PDU was transmitted. E\_NOT\_OK: Transmission of the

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

buffer size when invoked with TpSduLength equal to 0.

Com\_StartOfReception shall return BUFREQ\_E\_OVFL.⌋ (SRS\_Com\_02095)

reception is aborted. bufferSizePtr remains unchanged.

This function is called at the start of receiving an N-SDU. The N-SDU might be fragmented into multiple N-PDUs (FF with one or more following CFs) or might consist of a single N-PDU (SF). The service shall provide the currently available maximum

112 of 220 Document ID 15: AUTOSAR\_SWS\_COM

to the position given by RxBufferSizePtr.⌋ (SRS\_Com\_02095)

*[hex]*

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

113 of 220 Document ID 15: AUTOSAR\_SWS\_COM

**[SWS\_Com\_00721]** ⌈Com\_StartOfReception shall return BUFREQ\_E\_NOT\_OK, in

**[SWS\_Com\_00818]** ⌈In case Com\_StartOfReception returns BUFREQ\_E\_NOT\_OK or BUFREQ\_E\_OVFL, the AUTOSAR COM module shall not expect a call to Com\_TpRxIndication and hence shall not lock its internal buffer.⌋ (SRS\_Com\_02095)

**[SWS\_Com\_00874]** ⌈In case Com\_StartOfReception is called with TpSduLength equal to 0, the AUTOSAR COM module shall return the configured (maximum) length

case ComRxPduId refers to a stopped I-PDU.⌋ (SRS\_Com\_02095)

<span id="page-112-0"></span>A TpSduLength equal to 0 indicates an unknown message length.

BufReq\_ReturnType Com\_CopyRxData (

id Identification of the received I-PDU.

the SduDataPtr may be a NULL\_PTR.

Ptr Available receive buffer after data has been copied.

BUFREQ\_OK: Data copied successfully

Provides the source buffer (SduDataPtr) and the number of bytes to be copied (SduLength). An SduLength of 0 can be used to query the current amount of available buffer in the upper layer module. In this case,

BUFREQ\_E\_NOT\_OK: Data was not copied because an error occur-

This function is called to provide the received data of an I-PDU segment (N-PDU) to the upper layer. Each call to this function provides the next part of the I-PDU data. The size of the remaining buffer is written to the position indicated by bufferSizePtr.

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

114 of 220 Document ID 15: AUTOSAR\_SWS\_COM

*Parameters* available Indicates the remaining number of bytes that are available in the upper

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

<span id="page-113-0"></span>(SRS\_Com\_00218)

**[SWS\_Com\_00693]**⌈

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*(inout)* None

*(in)*

*[hex]* 0x43

**8.4.8 Com\_CopyTxData**

*Name* Com\_CopyTxData

)

*Sync/Async* Synchronous

info

retry

*Reentrancy* Reentrant

PduIdType id,

 const PduInfoType\* info, const RetryInfoType\* retry, PduLengthType\* availableDataPtr

115 of 220 Document ID 15: AUTOSAR\_SWS\_COM

*Reentrancy* Reentrant for different instances. Non reentrant for the same instance.

*(out)* DataPtr layer module's Tx buffer. availableDataPtr can be used by TP modules

this call later on. No data has been copied.

**Caveats of Com\_CopyTxData:** This function might be called in interrupt context.

**[SWS\_Com\_00783]** ⌈Com\_CopyTxData shall copy no data and return BU-FREQ\_E\_NOT\_OK in case the given PduId refers to a stopped I-PDU.⌋

size of the following CFs.

as requested.

*Return va-*

*Description*

*Available* 

*via* Com.h

⌋(SRS\_Com\_02095)

<span id="page-114-0"></span>(SRS\_Com\_00218)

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

<span id="page-114-1"></span>**8.5.1 Com\_MainFunctionRx**

*Service Name* Com\_MainFunctionRx

 void )

void Com\_MainFunctionRx (

BufReq\_- Return-Type

*lue*

that support dynamic payload lengths (e.g. FrIsoTp) to determine the

BUFREQ\_OK: Data has been copied to the transmit buffer completely

BUFREQ\_E\_NOT\_OK: Data has not been copied. Request failed.

This function is called to acquire the transmit data of an I-PDU segment (N-PDU). Each call to this function provides the next part of the I-PDU data unless retry->Tp DataState is TP\_DATARETRY. In this case the function restarts to copy the data beginning at the offset from the current position indicated by retry->TxTpDataCnt. The size of the remaining data is written to the position indicated by availableDataPtr.

BUFREQ\_E\_BUSY: Request could not be fulfilled, because the required amount of Tx data is not available. The lower layer module may retry

This function performs the processing of the AUTOSAR COM module's receive processing that are not directly handled within the COM's functions invoked by the

Per configured ComMainFunctionRx instance one Com\_MainFunctionRx\_<short Name> shall be implemented. Hereby <shortName> is the short name of the Com

MainFunctionRx configuration container in the ECU configuration.

**[SWS\_Com\_00664]** ⌈A call to Com\_MainFunctionRx shall simply return if the AU-TOSAR COM module was not previously initialized with a call to Com\_Init.⌋

PDU-R, for example Com\_RxIndication.

<span id="page-115-0"></span>Configuration of Com\_MainFunctionRx: see ECUC\_Com\_00186.

*Reentrancy* Reentrant for different instances. Non reentrant for the same instance.

void Com\_MainFunctionTx (

116 of 220 Document ID 15: AUTOSAR\_SWS\_COM

MainFunctionTx configuration container in the ECU configuration.

users (e.g. RTE, SwCluC), for example Com\_SendSignal.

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

117 of 220 Document ID 15: AUTOSAR\_SWS\_COM

The time between two consecutive calls (perhaps the related task/thread cy-

**[SWS\_Com\_00666]** ⌈A call to Com\_MainFunctionRouteSignals shall simply return if the AUTOSAR COM module was not previously initialized with a call to Com\_Init.⌋

Calls the signal gateway part of the AUTOSAR COM module to forward received

Per configured ComMainFunctionRouteSignals instance one Com\_MainFunction RouteSignals\_<shortName> shall be implemented. Hereby <shortName> is the short name of the ComMainFunctionRouteSignals configuration container in the

⌋(SRS\_BSW\_00425, SRS\_BSW\_00432)

<span id="page-116-0"></span>**Configuration:** see ECUC\_Com\_00186.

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

**[SWS\_Com\_00442]** ⌈When a development error is detected, the function

the service ID of the AUTOSAR COM module's API in which the error was de-

lower layer communication module.

Requests cancellation of an ongoing transmission of a PDU in a

this task/thread directly affects the latency of the signal gateway.

PduR\_ComTransmit PduR\_Com.h Requests transmission of a PDU.

signal gateway tasks.

<span id="page-117-0"></span>**8.6 Expected Interfaces**

<span id="page-117-1"></span>**8.6.1 Mandatory Interfaces**

*API Function Header File Description*

*File Description*

PduR\_ Com.h

ComConfigurationUseDet [\(ECUC\\_Com\\_00141\)](#page-138-0).

50 as the AUTOSAR COM's ModuleId

Det\_ReportError Det.h Service to report development errors.

Det\_ReportError of the Default Error Tracer shall be called with:

the error ID as defined in Chapter [7.11.1a](#page-72-1)s ErrorId

the module.

the module.

Det\_Report-

Transmit

PduR\_ComCancel-

⌋(SRS\_BSW\_00384)

0 as InstanceId

tected as ApiId

**[SWS\_Com\_00669]**⌈

<span id="page-117-2"></span>⌋(SRS\_BSW\_00384)

**[SWS\_Com\_00670]**⌈

**8.6.2 Optional Interfaces**

*API Function Header* 

118 of 220 Document ID 15: AUTOSAR\_SWS\_COM

119 of 220 Document ID 15: AUTOSAR\_SWS\_COM

Please note that SWS\_Com\_00468 will become obsolete and gets replaced by

SWS\_Com\_91016 in order to support a flexible number of Com users.

successful transmission of the I-PDU containing the message.

This callback represents notification class 2 of [17]. It is called immediately after

⌋ (SRS\_BSW\_00369, SRS\_BSW\_00385, SRS\_BSW\_00327, SRS\_GTW\_06098,

The API function PduR\_ComCancelTransmit must be included if at least one I-PDU has configured ComIPduCancellationSupport to TRUE, see [ECUC\\_Com\\_00709.](#page-151-2)

**Caveats of configurable interfaces:** A callback routine runs either on interrupt level or on task level. Thus, the OS restrictions of usage of system functions for interrupt

Callbacks are configured per Com user. It is possible that one Com user has a specific type of callback whereas another Com user does not have it. Examples of Com

SRS\_GTW\_06099)

<span id="page-118-0"></span>**8.6.3 Configurable Interfaces**

<span id="page-118-1"></span>**8.6.3.1 Callback/ Notification Functions**

service routines as well as for tasks apply.

**[SWS\_Com\_00468]**{OBSOLETE} ⌈

*Syntax*

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

*Service Name* Com\_CbkTxAck (obsolete)

 void )

*Sync/Async* Synchronous

*Reentrancy* don't care

*(in)* None

*(inout)* None

*(out)* None

*Return value* None

*Available via* configurable

**[SWS\_Com\_91016]**{DRAFT} ⌈

⌋(SRS\_BSW\_00359, SRS\_BSW\_00360)

users are the RTE and the SwCluC Com Proxy.

void Com\_CbkTxAck (

**Tags:** atp.Status=obsolete

Com user callback handle Id of the signal/signal group, which

transmission is acknowledged

successful transmission of the I-PDU containing the message.

<ComUser\_CbkTxAck> is called on sender side only. It can be configured for signals and signal groups. This callback function corresponds to Rte\_COMCbkTAck or

The callback function type (COM\_TX\_ACK) and name must be configured in Co-

This callback represents notification class 2 of [17]. It is called immediately after

120 of 220 Document ID 15: AUTOSAR\_SWS\_COM

*Service Name* <ComUser\_CbkTxAck> (draft)

ComUserCbk HandleId

**Tags:** atp.Status=draft

SwCluC\_ComProxy\_COMCbkTAck respectively.

void Com\_CbkTxErr (

mUserCallback (ECUC\_Com\_10038).

**[SWS\_Com\_00491]**{OBSOLETE} ⌈ *Service Name* Com\_CbkTxErr (obsolete)

> void )

*Sync/Async* Synchronous

*Reentrancy* don't care

*(in)* None

*(inout)* None

*Parameters* None

*Available via* Configuration parameter ComUserHeaderInclude

⌋(SRS\_BSW\_00359, SRS\_BSW\_00360, SRS\_Com\_02114)

)

void <ComUser\_CbkTxAck> (

CbkHandleIdType ComUserCbkHandleId

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

*Syntax*

*Parameters* 

*Parameters* 

*(in)*

*[hex]* 0x51

*Sync/Async* Synchronous

*Reentrancy* don't care

*(inout)* None

*(out)* None

*Return value* None

This callback corresponds to notification class 4 of [17]. It is called in case the transmission is not possible because the corresponding I-PDU group is stopped.

Com user callback handle Id of the signal/signal group, which

Please note that SWS\_Com\_00491 will become obsolete and gets replaced by

could not be transmitted.

This callback corresponds to notification class 4 of [17]. It is called in case the transmission is not possible because the corresponding I-PDU group is stopped.

SWS\_Com\_91017 in order to support a flexible number of Com users.

CbkHandleIdType ComUserCbkHandleId

121 of 220 Document ID 15: AUTOSAR\_SWS\_COM

<ComUser\_CbkTxErr> is called on sender side only. This callback function corresponds to Rte\_COMCbkTErr or SwCluC\_ComProxy\_COMCbkTErr respectively.

The callback function type (COM\_TX\_ERR) and name must be configured in Co-

*(out)*

*Description*

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

*(in)*

*[hex]* 0x52

*Sync/Async* Synchronous

*Reentrancy* don't care

*(inout)* None

*(out)* None

*Return value* None

*Return value* None

*Available via* configurable

**[SWS\_Com\_91017]**{DRAFT} ⌈

)

⌋(SRS\_BSW\_00359, SRS\_BSW\_00360)

*Service Name* <ComUser\_CbkTxErr> (draft)

ComUserCbk HandleId

**Tags:** atp.Status=draft

mUserCallback (ECUC\_Com\_00038).

**[SWS\_Com\_00554]**{OBSOLETE} ⌈

*Available via* Configuration parameter ComUserHeaderInclude

⌋(SRS\_BSW\_00359, SRS\_BSW\_00360, SRS\_Com\_02114)

**Tags:** atp.Status=obsolete

void <ComUser\_CbkTxErr> (

122 of 220 Document ID 15: AUTOSAR\_SWS\_COM

Com user callback handle Id of the signal/signal group, for which

a transmission deadline violation has occurred.

This callback corresponds to notification class 4 of [17]. It is called immediately after a message transmission error has been detected by the deadline monitoring

Please note that SWS\_Com\_00554 will become obsolete and gets replaced by

SWS\_Com\_91018 in order to support a flexible number of Com users.

CbkHandleIdType ComUserCbkHandleId

*Service Name* Com\_CbkTxTOut (obsolete)

mechanism.

⌋(SRS\_BSW\_00359, SRS\_BSW\_00360)

*Service Name* <ComUser\_CbkTxTOut> (draft)

**Tags:** atp.Status=obsolete

void <ComUser\_CbkTxTOut> (

 void )

*Sync/Async* Synchronous

*Reentrancy* don't care

*(in)* None

*(inout)* None

*(out)* None

*Return value* None

*Available via* configurable

**[SWS\_Com\_91018]**{DRAFT} ⌈

)

*Reentrancy* Non Reentrant don't care

ComUserCbk HandleId

*Sync/Async* Synchronous

void Com\_CbkTxTOut (

*Syntax*

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(in)*

*[hex]* 0x53

*(inout)* None

*(out)* None

*Return value* None

This callback corresponds to notification class 4 of [17]. It is called immediately after a message transmission error has been detected by the deadline monitoring

<ComUser\_CbkTxTOut> is called on sender side only. It can be configured for signals and signal groups. This callback function corresponds to Rte\_COMCbkTxTOut

The callback function type (COM\_TX\_TOUT) and name must be configured in Co-

123 of 220 Document ID 15: AUTOSAR\_SWS\_COM

This callback represents notification class 1 of [17]. It is called immediately after

the message has been stored in the receiving message object.

Please note that SWS\_Com\_00555 will become obsolete and gets replaced by

SWS\_Com\_91019 in order to support a flexible number of Com users.

CbkHandleIdType ComUserCbkHandleId

*Description*

*Syntax*

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

mechanism.

or SwCluC\_ComProxy\_COMCbkTxTOut.

mUserCallback (ECUC\_Com\_000038).

*Service Name* Com\_CbkRxAck (obsolete)

void Com\_CbkRxAck (

**Tags:** atp.Status=obsolete

**[SWS\_Com\_00555]**{OBSOLETE} ⌈

 void )

*Sync/Async* Synchronous

*Reentrancy* don't care

*(in)* None

*(inout)* None

*(out)* None

*Return value* None

*Available via* configurable

**[SWS\_Com\_91019]**{DRAFT} ⌈

⌋(SRS\_BSW\_00359, SRS\_BSW\_00360)

*Service Name* <ComUser\_CbkRxAck> (draft)

*Syntax* void <ComUser\_CbkRxAck> (

**Tags:** atp.Status=draft

*Available via* Configuration parameter ComUserHeaderInclude

⌋(SRS\_BSW\_00359, SRS\_BSW\_00360, SRS\_Com\_02114)

Com user callback handle Id of the signal/signal group,

which has been received.

the message has been stored in the receiving message object.

<ComUser\_CbkRxAck> is called on receiver side only. It can be configured for signals and signal groups. This callback function corresponds to Rte\_COMCbk or

The callback function type (COM\_RX\_ACK) and name must be configured in Co-

This callback represents notification class 1 of [17]. It is called immediately after

124 of 220 Document ID 15: AUTOSAR\_SWS\_COM

)

*Reentrancy* Non Reentrant don't care

ComUserCbk HandleId

**Tags:** atp.Status=draft

*Available via* Configuration parameter ComUserHeaderInclude

⌋(SRS\_BSW\_00359, SRS\_BSW\_00360, SRS\_Com\_02114)

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

*Syntax*

*Parameters* 

*Parameters* 

*Parameters* 

*(in)*

*[hex]* 0x54

*(inout)* None

*(out)* None

*Return value* None

SwCluC\_ComProxy\_COMCbk.

mUserCallback (ECUC\_Com\_00038).

*Service Name* Com\_CbkRxTOut (obsolete)

void Com\_CbkRxTOut (

**[SWS\_Com\_00556]**{OBSOLETE} ⌈

 void )

*Sync/Async* Synchronous

*Reentrancy* don't care

*(in)* None

*(inout)* None

*(out)* None

*Return value* None

*Sync/Async* Synchronous

This callback corresponds to notification class 3 of [17]. It is called immediately after a message reception error has been detected by the deadline monitoring

Com user callback handle Id of the signal/signal group, for which

a reception deadline violation has occurred.

This callback corresponds to notification class 3 of [17]. It is called immediately after a message reception error has been detected by the deadline monitoring

Please note that SWS\_Com\_00556 will become obsolete and gets replaced by

SWS\_Com\_91020 in order to support a flexible number of Com users.

CbkHandleIdType ComUserCbkHandleId

125 of 220 Document ID 15: AUTOSAR\_SWS\_COM

<ComUser\_CbkRxTOut> is called on receiver side only. It can be configured for signals and signal groups. This callback function corresponds to Rte\_COMCbkRxTOut

The callback function name and type (COM\_RX\_TOUT) must be configured in Co-

*Description*

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

*(in)*

*[hex]* 0x55

*(inout)* None

*(out)* None

*Return value* None

*Sync/Async* Synchronous

mechanism.

⌋(SRS\_BSW\_00359, SRS\_BSW\_00360)

*Service Name* <ComUser\_CbkRxTOut> (draft)

void <ComUser\_CbkRxTOut> (

*Available via* configurable

**[SWS\_Com\_91020]**{DRAFT} ⌈

)

*Reentrancy* Non Reentrant don't care

ComUserCbk HandleId

mechanism.

or SwCluC\_ComProxy\_COMCbkRxTOut.

mUserCallback (ECUC\_Com\_00038).

**[SWS\_Com\_00536]**{OBSOLETE} ⌈

**Tags:** atp.Status=draft

*Available via* Configuration parameter ComUserHeaderInclude

⌋(SRS\_BSW\_00359, SRS\_BSW\_00360, SRS\_Com\_02114)

**Tags:** atp.Status=obsolete

126 of 220 Document ID 15: AUTOSAR\_SWS\_COM

*Description* This callback function corresponds to SWS\_Com\_00680. It is called after recepti-

on of an invalid signal or signal group respectively.

*Parameters (in)* ComUserCbkHandleId Com user callback handle Id of the invalid signal/signal group.

This callback function corresponds to SWS\_Com\_00680. It is called after recepti-

on of an invalid signal or signal group respectively.

SWS\_Com\_91021 in order to support a flexible number of Com users.

CbkHandleIdType ComUserCbkHandleId

Please note that SWS\_Com\_00536 will become obsolete and gets replaced by

**Tags:** atp.Status=obsolete

void <ComUser\_CbkInv> (

⌋(SRS\_BSW\_00359, SRS\_BSW\_00360, SRS\_Com\_02079)

*Service Name* Com\_CbkInv (obsolete)

 void )

*Sync/Async* Synchronous

*Reentrancy* don't care

*Parameters (in)* None

*(inout)* None

*(out)* None

*Return value* None

*Available via* configurable

**[SWS\_Com\_91021]**{DRAFT} ⌈

)

*Reentrancy* Non Reentrant don't care

*Service Name* <ComUser\_CbkInv> (draft)

*Parameters* 

*Parameters* 

*Description*

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*[hex]* 0x56

*(inout)* None

*(out)* None

*Return value* None

*Sync/Async* Synchronous

void Com\_CbkInv (

*Syntax*

127 of 220 Document ID 15: AUTOSAR\_SWS\_COM

As stated in [SWS\\_Com\\_00013](#page-26-4) *Network-order message callout* and *CPU-order message callout* are not supported by the AUTOSAR COM module. The only callout method supported by the AUTOSAR COM module therefore is the I-PDU callout. The AUTOSAR COM module supports I-PDU callouts on sender and on receiver side.

*Description* This callback function indicates that the signals/signal groups of a dedicated Com\_ MainFunctionTx instance will now be prepared for transmission.

Com\_CbkTxPrep is called on sender side only. It can be configured per Com\_MainFunctionTx instance. This callback function corresponds to

**Tags:** atp.Status=draft

void Com\_CbkTxPrep (

SwCluC\_ComProxy\_COMCbkInv.

erCallback (ECUC\_Com\_00038).

*Service Name* Com\_CbkTxPrep

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

 void )

**[SWS\_Com\_91013]**⌈

*Syntax*

*Parameters* 

*Parameters* 

*Parameters* 

⌋()

*(in)* None

*(inout)* None

*(out)* None

*Return value* None

*Available via* configurable

Rte\_COMCbkTAck\_<mn>.

**8.6.3.2 I-PDU Callout Functions**

*Available via* Configuration parameter ComUserHeaderInclude

⌋(SRS\_BSW\_00359, SRS\_BSW\_00360, SRS\_Com\_02079, SRS\_Com\_02114)

<ComUser\_CbkInv> is called on receiver side only. It can be configured for signals and signal groups. This callback function corresponds to Rte\_COMCbkInv or

The callback function type (COM\_RX\_INV) name must be configured in ComUs-

128 of 220 Document ID 15: AUTOSAR\_SWS\_COM

As specified in [\[17\],](#page-13-2) if the I-PDU callout returns false the I-PDU will not be processed

to the data of the I-PDU (SduDataPtr).

false: I-PDU will not be processed any further

*Description* The I-PDU callout on receiver side can be configured to implement user-defined

The callout function name must be configured by ComIPduCallout

**[SWS\_Com\_00816]** ⌈The AUTOSAR COM module shall forward all data of the received I-PDU (i.e. the complete I-PDU as provided by the PduR) in the

Contains the length (SduLength) of the received I-PDU and a pointer

any further.

*Syntax*

**[SWS\_Com\_00700]**⌈

*Service ID [hex]* 0x2A

*(inout)* None

*(out)* None

*Available via* configurable

Com\_RxIpduCallout.⌋ (SRS\_Com\_02037)

⌋(SRS\_Com\_02037)

[\(ECUC\\_Com\\_00387\)](#page-151-1).

**[SWS\_Com\_00346]**⌈

*[hex]* 0x29

*Syntax*

*Service ID* 

*Service Name* Com\_TxIpduCallout

)

*Parameters (in)*

*Parameters* 

*Parameters* 

*Sync/Async* Synchronous

*Reentrancy* don't care

*Service Name* Com\_RxIpduCallout

)

PduInfo Ptr

boolean Com\_RxIpduCallout (

const PduInfoType\* PduInfoPtr

PduId ID of the received I-PDU.

*Return value* boolean true: I-PDU will be processed normal

receive filtering mechanisms.

boolean Com\_TxIpduCallout (

 PduIdType PduId, PduInfoType\* PduInfoPtr

PduIdType PduId,

129 of 220 Document ID 15: AUTOSAR\_SWS\_COM

For TP I-PDUs, the I-PDU callout functions are handled similar to the I-PDU callout functions of normal I-PDUs and are supported both on transmitter and receiver side.

*Sync/Async* Synchronous

*(in)* PduId ID of the transmitted I-PDU.

outgoing I-PDU.

an I-PDU callout.⌋ (SRS\_Com\_02037)

*Return value* boolean true: I-PDU will be processed normal

*(inout)* PduInfoPtr Contains the length (SduLength) of the transmitted I-PDU and a pointer to the data of the I-PDU (SduDataPtr).

The callout function name must be configured either by ComIPduCallout [\(ECUC\\_Com\\_00387\)](#page-151-1) or by ComIPduTriggerTransmitCallout [\(ECUC\\_Com\\_00765\)](#page-153-1).

The AUTOSAR COM module implements no means to detect or prevent possible recursions that may occur when I-PDUs are triggered by actions within an I-PDU callout. It is solely in the responsibility of the implementer of an I-PDU callout and the system integrator that unwanted or endless chains of I-PDU callouts are avoided.

**[SWS\_Com\_00381]** ⌈The AUTOSAR COM module shall not support that other AU-TOSAR COM module's APIs than Com\_TriggerIPDUSend, Com\_TriggerIPDUSend-WithMetaData, Com\_SendSignal and Com\_SendSignalGroup can be called out of

**[SWS\_Com\_00766]** ⌈In case a ComIPduTriggerTransmitCallout is configured for an I-PDU and the I-PDU is started, the AUTOSAR COM module shall invoke this I-PDU callout within every execution of Com\_TriggerTransmit for this I-PDU.⌋

**[SWS\_Com\_00395]** ⌈When Com\_TriggerTransmit is called, the AUTOSAR COM module shall ignore the return value from the ComIPduTriggerTransmitCallout.⌋

<span id="page-128-0"></span>**[SWS\_Com\_00719]** ⌈In case a ComIPduCallout is configured for an I-PDU with ComIPduDirection configured to *SEND*, the AUTOSAR COM module shall invoke this I-PDU callout directly before the I-PDU is transmitted via PduR\_ComTransmit.⌋

false: I-PDU will not be processed any further

The I-PDU callout on sender side can be configured for example to implement userdefined transmission filtering or user-defined pre-transmission-processing of the

*Reentrancy* don't care

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

*(out)* None

*Available via* configurable

⌋(SRS\_Com\_02037)

(SRS\_Com\_02037)

(SRS\_Com\_02037)

(SRS\_Com\_02037)

130 of 220 Document ID 15: AUTOSAR\_SWS\_COM

Note that for example the requirement [SWS\\_Com\\_00719](#page-128-0) does not consider the con-

**[SWS\_Com\_00720]** ⌈When a large I-PDU is received successfully via the TP interface, the I-PDU callout shall take place within the invocation of

**[SWS\_Com\_00839]** ⌈When the I-PDU callout in context of Com\_TpRxIndication returns false, the I-PDU shall be considered as incorrectly received and therefore all included signals shall be treated exactly like invalidated signals. That is, the AU-TOSAR COM module shall execute all configured ComDataInvalidActions for all in-

figured ComIPduType.

Com\_TpRxIndication.⌋ (SRS\_Com\_02095)

cluded signals and signal groups.⌋ (SRS\_Com\_02095)

131 of 220 Document ID 15: AUTOSAR\_SWS\_COM

<span id="page-130-0"></span>**9 Sequence Diagrams**

**Router**

and the PDU Router.

<span id="page-130-1"></span>A sequence diagram of the underlying communication stack can be found in [\[17\].](#page-13-2)

**9.1 Interface between the AUTOSAR COM Module and the PDU** 

The following chart shows the communication between the AUTOSAR COM module

«module» PduR

132 of 220 Document ID 15: AUTOSAR\_SWS\_COM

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

Internal processing() AUTOSAR CP R21-11

internal processing()

internal processing()

Com\_TxConfirmation(PduIdType, Std\_ReturnType)

Com\_TxConfirmation(PduIdType, Std\_ReturnType)

133 of 220 Document ID 15: AUTOSAR\_SWS\_COM

**Figure 7: Confirmation handling between the PDU Router, the AUTOSAR COM module and** 

<span id="page-132-0"></span>**9.2 Confirmation Handling between the PDU Router, the AUTOSAR** 

The following chart shows the confirmation handling with respect to the two different

«module» Com

> set flag ()

check flag()

**COM Module and the RTE**

«module» ComUser

alt Unpacking [Unpack.Immediate]

[Unpack.Deferred]

alt check flag [flag set]

[flag not set]

internal processing()

**the RTE**

internal processing()

internal processing()

internal processing()

<ComUser\_CbkRxAck> (CbkHandleIdType)

<ComUser\_CbkTAck>(CbkHandleIdType)

IPDU-processing modes. (See also Chapter [7.3.5.4.](#page-49-1))

<ComUser\_CbkTAck>(CbkHandleIdType)

<ComUser\_CbkTAck>(CbkHandleIdType)

AUTOSAR CP R21-11

«module» PduR

134 of 220 Document ID 15: AUTOSAR\_SWS\_COM

**Figure 8: Indication handling between the PDU Router, the AUTOSAR COM module and the** 

<span id="page-133-0"></span>**9.3 Indication Handling between the PDU Router, the AUTOSAR** 

The following chart shows the indication handling with respect to the two different

«module» Com

set flag, copy data

Com\_RxIndication(PduIdType, PduInfoType\*)

Com\_RxIndication(PduIdType, PduInfoType\*)

()

check flag ()

**COM Module and the RTE**

unpacking modes. (See also Chapter [7.3.5.4.](#page-49-1))

<ComUser\_CbkRxAck>(CbkHandleIdType)

<ComUser\_CbkRxAck>(CbkHandleIdType)

<ComUser\_CbkRxAck>(CbkHandleIdType)

<ComUser\_CbkRxAck>(CbkHandleIdType)

«module» ComUser

internal processing()

internal processing()

alt Unpacking [Unpack.Immediate]

[Unpack.Deferred]

alt check flag [flag set]

internal processing()

internal processing()

**RTE**

[flag not set]

AUTOSAR CP R21-11

«module» PduR

135 of 220 Document ID 15: AUTOSAR\_SWS\_COM

<span id="page-134-0"></span>**10 Configuration Specification**

<span id="page-134-1"></span>**10.1Containers and Configuration Parameters**

ters shall be stored in an XML format.⌋ (SRS\_Com\_02040)

ings of the parameters are described in Chapter [7](#page-26-0) and Chapter [7.13.](#page-77-0)

The following chapters summarize all configuration parameters. The detailed mean-

**[SWS\_Com\_00006]** ⌈The configuration parameters are based on [\[18\].](#page-13-5) All parame-

136 of 220 Document ID 15: AUTOSAR\_SWS\_COM

<span id="page-135-1"></span>**Figure 9: The AUTOSAR COM module's Configuration Overview**

<span id="page-135-0"></span>**10.1.1 Configuration of the AUTOSAR COM Module**

ComDataMemSize: EcucIntegerParamDef lowerMultiplicity = 0 upperMultiplicity = 1

ComIPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

ComMaxIPduCnt: EcucIntegerParamDef lowerMultiplicity = 0 upperMultiplicity = 1

+parameter +parameter

ComTxIPdu: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

+subContainer

+subContainer

ComTxMode: EcucParamConfContainerDef

+subContainer

+subContainer

ComTxModeFalse: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

> ComGwSignalRef: EcucChoiceReferenceDef

+reference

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

+subContainer

+subContainer

+destination

ComSignalGroup: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

Com: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

ComFilter: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

+subContainer

ComSignal: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

ComConfig: EcucParamConfContainerDef

+container

+destination

AUTOSAR CP R21-11

ComGeneral: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

+container

ComIPduGroup: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

ComGwDestination: EcucChoiceContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

ComGwDestinationDescription: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

+choice

ComGwMapping: EcucParamConfContainerDef

+subContainer

+subContainer

+choice

ComGwSignal: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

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

137 of 220 Document ID 15: AUTOSAR\_SWS\_COM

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

<span id="page-136-0"></span>**10.1.2 Com**

*Included Containers* 

+subContainer

ComSignalGroup: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

*Module Name Com*

*Post-Build Variant Support* true

*SWS Item* **ECUC\_Com\_00540 :** 

+subContainer

AUTOSAR CP R21-11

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

138 of 220 Document ID 15: AUTOSAR\_SWS\_COM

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

<span id="page-137-0"></span>**10.1.3 ComGeneral**

*Parent Container* Com

*Multiplicity* 0..1

*Default value* true *Post-Build Variant Multiplicity* false *Post-Build Variant Value* false

*Configuration Parameters* 

+parameter

ComGeneral: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

+container

Com: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

If this parameter is configured COM\_DEV\_ERROR\_DETECT shall be set to ON as output of the configuration tool. (as input for the source code).

139 of 220 Document ID 15: AUTOSAR\_SWS\_COM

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

140 of 220 Document ID 15: AUTOSAR\_SWS\_COM

141 of 220 Document ID 15: AUTOSAR\_SWS\_COM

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

142 of 220 Document ID 15: AUTOSAR\_SWS\_COM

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

0..\* Each element of this container defines one instance of

container included no signal groups are defined.

Contains the configuration parameters of the Com user

Com\_MainFunctionRouteSignals.

included no single signals are defined.

possible.

ComMainFunctionRx 0..\* Each element of this container defines one instance of

ComMainFunctionTx 0..\* Each element of this container defines one instance of

ComSignal 0..\* See ECUC\_Com\_00344, if there is no ComSignal container

atp.Status=draft

*Pre-compile time* X All Variants

Com\_MainFunctionRx in seconds. This parameter may be used by the COM generator to transform the values of the reception related timing configuration parameters of the COM module to internal implementation specific counter or tick values. The COM module's internal timing handling

Com\_MainFunctionRx is scheduled according to the value configured

The COM module (generator) may rely on the fact that

ComSignalGroup 0..\* See ECUC\_Com\_00345, if there is no ComSignalGroup

modules. **Tags:**

*Description* Each element of this container defines one instance of Com\_MainFunctionRx.

> *Link time* -- *Post-build time* --

*Description* The period between successive calls to according instance of

is implementation specific.

here.

*Value Configuration Class Pre-compile time* X All Variants

Com\_MainFunctionRx.

Com\_MainFunctionTx.

ComIPduGroup 0..\*

ComUserModule 0..\*

<span id="page-142-0"></span>**10.1.5 ComMainFunctionRx**

*Parent Container* ComConfig

*Post-Build Variant Multiplicity* false *Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Range* ]0 .. INF[

*Class* 

*SWS Item* **ECUC\_Com\_10011 :**  *Container Name* ComMainFunctionRx

*SWS Item* **ECUC\_Com\_10018 :**  *Name* ComMainRxTimeBase *Parent Container* ComMainFunctionRx

*Type* EcucFloatParamDef

ComMainFunctionRouteSignal

s

143 of 220 Document ID 15: AUTOSAR\_SWS\_COM

*Link time* -- *Post-build time* --

144 of 220 Document ID 15: AUTOSAR\_SWS\_COM

*Scope / Dependency* scope: local

*Multiplicity* 1

*No Included Containers* 

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

<span id="page-143-0"></span>**10.1.6 ComMainFunctionTx**

*Parent Container* ComConfig

*Post-Build Variant Multiplicity* false *Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Range* ]0 .. INF[

*Scope / Dependency* scope: local

*Class* 

*SWS Item* **ECUC\_Com\_10014 :**  *Container Name* ComMainFunctionTx

*SWS Item* **ECUC\_Com\_10010 :**  *Name* ComMainTxTimeBase *Parent Container* ComMainFunctionTx

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_Com\_10020 :** 

*SWS Item* **ECUC\_Com\_10017 :**  *Name* ComMainRxPartitionRef *Parent Container* ComMainFunctionRx

*Type* Reference to [ EcucPartition ]

*Description* Reference to EcucPartition, where the according Com\_MainFunction

*Link time* -- *Post-build time* --

*Description* Each element of this container defines one instance of Com\_MainFunctionTx.

> *Link time* -- *Post-build time* --

*Description* The period between successive calls to according instance of

*Link time* -- *Post-build time* --

is implementation specific.

*Value Configuration Class Pre-compile time* X All Variants

*Pre-compile time* X All Variants

Com\_MainFunctionTx in seconds. This parameter may be used by the COM generator to transform the values of the reception related timing configuration parameters of the COM module to internal implementation specific counter or tick values. The COM module's internal timing handling

Com\_MainFunctionTx is scheduled according to the value configured here.

The COM module (generator) may rely on the fact that

instance is assigned to.

*Value Configuration Class Pre-compile time* X All Variants

145 of 220 Document ID 15: AUTOSAR\_SWS\_COM

*Pre-compile time* X All Variants

*Name* ComPreparationNotification *Parent Container* ComMainFunctionTx

*Type* EcucFunctionNameDef

*Multiplicity* 0..1

*Scope / Dependency* scope: local

*Multiplicity* 1

*No Included Containers* 

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Com\_10019 :**  *Name* ComMainTxPartitionRef *Parent Container* ComMainFunctionTx

*Type* Reference to [ EcucPartition ]

<span id="page-144-0"></span>**10.1.7 ComMainFunctionRouteSignals**

*Container Name* ComMainFunctionRouteSignals

*SWS Item* **ECUC\_Com\_10013 :** 

*SWS Item* **ECUC\_Com\_10016 :** 

*Parent Container* ComConfig

*Post-Build Variant Multiplicity* false *Multiplicity Configuration* 

*Configuration Parameters* 

*Class* 

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration* 

*Class* 

transmission.

*Description* This callback function indicates that the signals/signal groups to be sent

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Reference to EcucPartition, where the according Com\_MainFunction

*Link time* -- *Post-build time* --

*Description* Each element of this container defines one instance of

Com\_MainFunctionRouteSignals.

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

instance is assigned to.

*Value Configuration Class Pre-compile time* X All Variants

via a dedicated Com\_MainFunctionTx instance will now be prepared for

If this parameter is omitted no notification shall take place.

Com\_MainFunctionRouteSignals in seconds. This parameter may be used by the COM generator to transform the values of the reception related timing configuration parameters of the COM module to internal

implementation specific counter or tick values. The COM module's internal

Com\_MainFunctionRouteSignals is scheduled according to the value

146 of 220 Document ID 15: AUTOSAR\_SWS\_COM

*Name* ComMainRouteSignalsTimeBase *Parent Container* ComMainFunctionRouteSignals

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*No Included Containers* 

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Range* ]0 .. INF[

*Scope / Dependency* scope: local

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_Com\_10015 :** 

*Name* ComMainRouteSignalsPartitionRef *Parent Container* ComMainFunctionRouteSignals

*Type* Reference to [ EcucPartition ]

configured here.

*Value Configuration Class Pre-compile time* X All Variants

instance is assigned to.

*Value Configuration Class Pre-compile time* X All Variants

*Description* The period between successive calls to according instance of

*Link time* -- *Post-build time* --

*Description* Reference to EcucPartition, where the according Com\_MainFunction

*Link time* -- *Post-build time* --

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

147 of 220 Document ID 15: AUTOSAR\_SWS\_COM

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

*Configuration Parameters* 

*Parent Container* ComFilter

*Multiplicity* 1

*Description* 

148 of 220 Document ID 15: AUTOSAR\_SWS\_COM

*Multiplicity Configuration Pre-compile time* X VARIANT-PRE-COMPILE

*Description* The name of this attribute corresponds to the parameter name in the [17]

specification of Reception Filtering.

*Type* EcucEnumerationParamDef

OLD

scope: local

*SWS Item* **ECUC\_Com\_00235 :** 

*Type* EcucIntegerParamDef *Range* -2147483648 ..

4294967295

*Name* ComFilterMask *Parent Container* ComFilter

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Name* ComFilterMax *Parent Container* ComFilter

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Multiplicity* false *Post-Build Variant Value* false

*SWS Item* **ECUC\_Com\_00317 :** 

*Type* EcucIntegerParamDef *Range* -2147483648 ..

4294967295

*Post-Build Variant Value* false *Value Configurati-*

*Scope / Depen-*

*on Class* 

*dency* 

*Class* 

*Range* ALWAYS --

MASKED\_NEW\_DIFFERS\_MASKED\_-

MASKED\_NEW\_DIFFERS\_X -- MASKED\_NEW\_EQUALS\_X -- NEVER -- NEW\_IS\_OUTSIDE -- NEW\_IS\_WITHIN -- ONE\_EVERY\_N --

*Post-build time* --

--

POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME, VARIANT-

*Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Description* The name of this attribute corresponds to the parameter name in the [17]

specification of Reception Filtering.

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

149 of 220 Document ID 15: AUTOSAR\_SWS\_COM

*Class Link time* X VARIANT-LINK-TIME, VARIANT-POST-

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

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Scope / Dependency* scope: local

*Name* ComFilterMin *Parent Container* ComFilter

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Com\_00313 :**  *Name* ComFilterOffset *Parent Container* ComFilter

*Type* EcucIntegerParamDef *Range* 0 .. 4294967294

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration* 

*Class* 

*Class* 

*SWS Item* **ECUC\_Com\_00318 :** 

*Type* EcucIntegerParamDef *Range* -2147483648 ..

4294967295

BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

150 of 220 Document ID 15: AUTOSAR\_SWS\_COM

*SWS Item* **ECUC\_Com\_00312 :**  *Name* ComFilterPeriod *Parent Container* ComFilter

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

151 of 220 Document ID 15: AUTOSAR\_SWS\_COM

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

defaultValue = false ComMainFunctionRx:

+destination

+destination

ComIPduTriggerTransmitCallout: EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = 1

SEND: EcucEnumerationLiteralDef

ComIPduSignalProcessing: EcucEnumerationParamDef

> NORMAL: EcucEnumerationLiteralDef

> TP: EcucEnumerationLiteralDef

> > +destination

ComMainFunctionRouteSignals: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \* ComMainFunctionTx: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+literal

+literal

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

+parameter

+parameter

+subContainer

+reference

+subContainer

ComIPduGroup: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

> ComIPduCallout: EcucFunctionNameDef upperMultiplicity = 1 lowerMultiplicity = 0

+reference

+subContainer

+parameter

ComPduIdRef: EcucReferenceDef

ComTxIPdu: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

> ComIPduCancellationSupport: EcucBooleanParamDef lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

ComIPduMainFunctionRef: EcucChoiceReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

+reference

+parameter

+reference

ComMainFunctionRouteSignalsRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

ComIPduDirection: EcucEnumerationParamDef

ComIPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

ComConfig: EcucParamConfContainerDef AUTOSAR CP R21-11

DEFERRED: EcucEnumerationLiteralDef IMMEDIATE: EcucEnumerationLiteralDef

+literal

+literal

152 of 220 Document ID 15: AUTOSAR\_SWS\_COM

*Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

<span id="page-151-0"></span>**10.1.9 ComIPdu**

*Post-Build Variant Multiplicity* true *Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 0..1

*Scope / Dependency* scope: local

*Parent Container* ComIPdu

*Multiplicity* 0..1

*Default value* false *Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*SWS Item* **ECUC\_Com\_00709 :** 

*Type* EcucBooleanParamDef

*Name* ComIPduCancellationSupport

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration* 

*Class* 

*Class* 

*Class* 

*SWS Item* **ECUC\_Com\_00340 :** 

*SWS Item* **ECUC\_Com\_00387 :**  *Name* ComIPduCallout *Parent Container* ComIPdu

*Type* EcucFunctionNameDef

PDUs.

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

*Post-build time* X VARIANT-POST-BUILD

Defines for I-PDUs with ComIPduType TP: If the underlying TP-module

*Value Configuration Class Pre-compile time* X All Variants

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

<span id="page-151-1"></span>the corresponding I-PDU. If this parameter is omitted no I-PDU callout

*Container Name* ComIPdu *Parent Container* ComConfig

dependency: This parameter shall not be set to true if

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME, VARIANT-

dependency: If configured to Sent also a ComTxIpdu container shall be included,

is required by the API calls Com\_RxIndication, Com\_TpRxIndication, Com\_StartOfReception and Com\_CopyRxData to receive I-PDUs from the PduR (ComIP-duDirection: Receive), as well as the PduId passed to an Rx-I-PDU-callout. For Tx-I-PDUs (ComIPduDirection: Send), this handle Id is used for the APIs calls Com\_TxConfirmation, Com\_TriggerTransmit, Com\_TriggerIPDUSend or Com\_TriggerIPDUSendWithMetaData, Com\_CopyTxData and Com\_TpTxConfirmation to transmit respectively confirm transmissions of I-PDUs, as well as the PduId passed to the Tx-I-

POST-BUILD

ComCancellationSupport is set to false

groups, shall be sent or received.

SEND --

*Post-build time* --

*Range* RECEIVE --

see ECUC\_Com\_00496

*Description* The direction defines if this I-PDU, and therefore the contributing signals and signal

*Description* The numerical value used as the ID of this I-PDU. The ComIPduHandleId

PDU-callout configured with ComIPduCallout and/or

ComIPduTriggerTransmitCallout.

*Link time* -- *Post-build time* --

<span id="page-152-0"></span>*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Description* For the definition of the two modes Immediate and Deferred.

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Pre-compile time* X All Variants

153 of 220 Document ID 15: AUTOSAR\_SWS\_COM

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_Com\_00493 :**  *Name* ComIPduDirection

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_Com\_00175 :**  *Name* ComIPduHandleId

*Parent Container* ComIPdu

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration* 

*Range* 0 .. 65535

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_Com\_00119 :**  *Name* ComIPduSignalProcessing

*Parent Container* ComIPdu

*Multiplicity* 1

*Parent Container* ComIPdu

*Multiplicity* 1

*Post-Build Variant Value* false *Value Configurati-*

*Scope / Depen-*

*on Class* 

*dency* 

*Class* 

deferred for example to a cyclic task

performed in Com\_RxIndication/

Com\_TxConfirmation

154 of 220 Document ID 15: AUTOSAR\_SWS\_COM

*Type* EcucEnumerationParamDef

<span id="page-153-1"></span>scope: local

*SWS Item* **ECUC\_Com\_00765 :** 

*Type* EcucFunctionNameDef

*Parent Container* ComIPdu

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Com\_00761 :** 

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_Com\_00206 :**  *Name* ComIPduGroupRef

*Parent Container* ComIPdu

*Name* ComIPduType *Parent Container* ComIPdu

*Multiplicity* 1

*Post-Build Variant Value* true *Value Configurati-*

*Scope / Depen-*

*on Class* 

*dency* 

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration* 

*Name* ComIPduTriggerTransmitCallout

*Post-Build Variant Value* true *Value Configurati-*

*Scope / Depen-*

*on Class* 

*dency* 

*Class* 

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

155 of 220 Document ID 15: AUTOSAR\_SWS\_COM

*Description* Reference to the I-PDU groups this I-PDU belongs to.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

Mandatory, if multiple main functions of the relevant type are defined.

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Description* Reference to the Com\_MainFunctionRx/Com\_MainFunctionTx this I-PDU

*Pre-compile time* X All Variants

*Type* Choice reference to [ ComMainFunctionRx , ComMainFunctionTx ]

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* References to all signal groups contained in this I-Pdu

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* References to all signals contained in this I-PDU.

*Type* Reference to [ ComIPduGroup ]

*Multiplicity* 0..\*

*Scope / Dependency* scope: local

*Parent Container* ComIPdu

*Scope / Dependency* scope: local

*Parent Container* ComIPdu

*Scope / Dependency* scope: local

*Parent Container* ComIPdu

*Multiplicity* 0..\*

*SWS Item* **ECUC\_Com\_00518 :**  *Name* ComIPduSignalRef

*Type* Reference to [ ComSignal ]

*Multiplicity* 0..\*

*Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*SWS Item* **ECUC\_Com\_00519 :**  *Name* ComIPduSignalGroupRef

*Type* Reference to [ ComSignalGroup ]

*Multiplicity* 0..1

*Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration* 

*SWS Item* **ECUC\_Com\_10012 :**  *Name* ComIPduMainFunctionRef

belongs to.

*Value Configuration Class Pre-compile time* X All Variants

*Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Class* 

*Class* 

*Class* 

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Reference to ComMainFunctionRouteSignals which performs signal

*Pre-compile time* X All Variants

*Description* Reference to the "global" Pdu structure to allow harmonization of handle

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

gateway related activities.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Type* Reference to [ ComMainFunctionRouteSignals ]

*Value Configuration Class Pre-compile time* X All Variants

IDs in the COM-Stack.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

156 of 220 Document ID 15: AUTOSAR\_SWS\_COM

ComTxIPdu 0..1 This container must be included if COM\_IPDU\_DIRECTION is configured to SEND.

**[SWS\_Com\_00497]** ⌈A ComTxIPdu container must be included if ComIPduDirection

*Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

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

is configured to SEND.⌋ (SRS\_BSW\_00167)

*Multiplicity* 0..1

*Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration* 

*SWS Item* **ECUC\_Com\_10021 :** 

*Name* ComMainFunctionRouteSignalsRef

*Class* 

*Class* 

157 of 220 Document ID 15: AUTOSAR\_SWS\_COM

ComIPduCancellationSupport: EcucBooleanParamDef

lowerMultiplicity = 0 upperMultiplicity = 1 defaultValue = false

+parameter

ComTxIPduUnusedAreasDefault: EcucIntegerParamDef

> ComMinimumDelayTime: EcucFloatParamDef

ComTxModeFalse: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

ComTxModeTrue: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

ComTxIPduClearUpdateBit: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

ComMetaDataDefaultItem: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

max = 255 min = 0

min = 0 max = 3600 lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

+subContainer

+parameter

+subContainer

+parameter

+parameter

ComTxIPdu: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

ComIPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

AUTOSAR CP R21-11

ComTxMode: EcucParamConfContainerDef

Confirmation: EcucEnumerationLiteralDef

Transmit: EcucEnumerationLiteralDef

+literal

+literal

+literal

+reference

+parameter

+subContainer

+subContainer

TriggerTransmit: EcucEnumerationLiteralDef

ComMetaDataDefaultValue: EcucIntegerParamDef lowerMultiplicity = 1 upperMultiplicity = 1

ComMetaDataItemRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

MetaDataItem: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \* requiresIndex = true

+destination

transmission of the I-PDU was confirmed. In case of Direct/N-Times transmission mode the update bits will be cleared with respect to the confirmation behaviour of

the invocation of PduR\_ComTransmit.

was fetched via Com\_TriggerTransmit.

SWS\_Com\_00305.

Transmit The update-bits are cleared directly after

TriggerTransmit The update-bits are cleared after the I-PDU

158 of 220 Document ID 15: AUTOSAR\_SWS\_COM

*Multiplicity Confi-Pre-compile time* X VARIANT-PRE-COMPILE

<span id="page-157-0"></span>**10.1.10 ComTxIPdu**

*Configuration Parameters* 

*SWS Item* **ECUC\_Com\_00496 :** 

*SWS Item* **ECUC\_Com\_00181 :**  *Name* ComMinimumDelayTime

*Type* EcucFloatParamDef

*Description* This container contains additional transmission related configuration

*Description* Defines the Minimum Delay Time (MDT) between successive

Com\_TriggerTransmit API.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Defines when the update-bits of signals or signal groups, contained in this I-PDU,

*Range* Confirmation The update-bits are cleared when the

<span id="page-157-1"></span>parameters of the AUTOSAR COM module's I-PDUs.

transmissions of this I-PDU in seconds. The MDT is independent of the possible different transmission modes. There is only one minimum delay time parameter for one I-PDU. The minimum delay timer is not reset by changing the transmission mode. Hence, it is not allowed to violate the minimum delay time by transmission mode changes. It is not possible to monitor the minimum delay time for I-PDUs that are requested using the

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Container Name* ComTxIPdu *Parent Container* ComIPdu

*Parent Container* ComTxIPdu

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Class* 

*Range* [0 .. 3600]

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Com\_00576 :**  *Name* ComTxIPduClearUpdateBit

will be cleared.

*Type* EcucEnumerationParamDef

*Parent Container* ComTxIPdu

*Multiplicity* 0..1

*Post-Build Variant Multiplicity* true *Post-Build Variant Value* true

159 of 220 Document ID 15: AUTOSAR\_SWS\_COM

*guration Class Link time* X VARIANT-LINK-TIME

or update-bits were set.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Value Configurati-*

*Scope / Depen-*

<span id="page-158-1"></span>scope: local

*SWS Item* **ECUC\_Com\_00017 :** 

*Type* EcucIntegerParamDef

*Parent Container* ComTxIPdu

*Multiplicity* 1

*Included Containers* 

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

ComMetaDataDefaultItem 0..\*

ComTxModeFalse 0..1

<span id="page-158-0"></span>**10.1.11 ComMetaDataDefaultItem**

*Parent Container* ComTxIPdu

*Post-Build Variant Multiplicity* true *Multiplicity Configuration* 

*Description* 

*Class* 

*SWS Item* **ECUC\_Com\_10022 :**  *Container Name* ComMetaDataDefaultItem

global PDU.

*Name* ComTxIPduUnusedAreasDefault

*Container Name Multiplicity Scope / Dependency* 

*on Class* 

*dency* 

*Post-build time* X VARIANT-POST-BUILD

*Description* The AUTOSAR COM module fills not used areas of an I-PDU with this byte

pattern. This attribute is mandatory to avoid undefined behaviour. This byte-pattern will be repeated throughout the I-PDU before any init-values

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

MetaDataItem of the referenced global PDU.

The default is transmission mode None.

ComTxModeTrue 0..1 The referenced transmission mode object that is used when

the filtering state for this I-PDU evaluates to false.

the filtering state for this I-PDU evaluates to true.

Defines a default value for a meta data item. Used for sending an I-PDU

with meta data when it is triggered spontaneously (and not by Com\_TriggerIPDUSendWithMetaData), and no meta data has been provided by the RTE. It represents a MetaDataItem of the referenced

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

Defines a default value for a meta data item. Used for sending an I-PDU with meta data when it is triggered spontaneously (and not by Com\_TriggerIPDUSendWithMetaData), and no meta data has been provided by the RTE. It represents a

The referenced transmission mode object that is used when

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

ComIPduGroupHandleId: EcucIntegerParamDef

symbolicNameValue = true

ComIPduGroupGroupRef: EcucReferenceDef

upperMultiplicity = \* lowerMultiplicity = 0

max = 65535 min = 0

160 of 220 Document ID 15: AUTOSAR\_SWS\_COM

+destination

+parameter

+reference

*Configuration Parameters* 

*Multiplicity* 1

*Range* 0 ..

*Scope / Dependency* scope: local

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*No Included Containers*

*Post-Build Variant Value* true

*Scope / Dependency* scope: local

ComIPduGroup: EcucParamConfContainerDef

+subContainer

ComConfig: EcucParamConfContainerDef

lowerMultiplicity = 0 upperMultiplicity = \*

*SWS Item* **ECUC\_Com\_10023 :**  *Name* ComMetaDataDefaultValue *Parent Container* ComMetaDataDefaultItem

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_Com\_10024 :**  *Name* ComMetaDataItemRef *Parent Container* ComMetaDataDefaultItem

*Type* Reference to [ MetaDataItem ]

*Description* Default value for MetaDataItem of the global PDU.

*Description* Reference to a MetaDataItem of the global PDU.

18446744073709551615

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

161 of 220 Document ID 15: AUTOSAR\_SWS\_COM

<span id="page-160-0"></span>**10.1.12 ComIPduGroup**

*Post-Build Variant Multiplicity* true *Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 0..\*

*Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*No Included Containers* 

*Class* 

*Range* 0 .. 65535

*Scope / Dependency* scope: ECU

*Parent Container* ComIPduGroup

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Com\_00185 :**  *Name* ComIPduGroupGroupRef

group.

*Type* Reference to [ ComIPduGroup ]

*Class* 

*SWS Item* **ECUC\_Com\_00341 :**  *Container Name* ComIPduGroup *Parent Container* ComConfig

*SWS Item* **ECUC\_Com\_00184 :**  *Name* ComIPduGroupHandleId

*Parent Container* ComIPduGroup

PDU groups.

*Description* The numerical value used as the ID of this I-PDU Group .

I-PDU Groups.

*Value Configuration Class Pre-compile time* X All Variants

*Description* Contains the configuration parameters of the AUTOSAR COM module's I-

Range: 0 .. (ComSupportedIPduGroups-1)

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Description* References to all I-PDU groups that includes this I-PDU group. If this

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* -- *Post-build time* --

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

The ComIPduGroupHandleId is required by the API calls to start and stop

reference is omitted this I-PDU group does not belong to another I-PDU

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

ComInitialValueOnly: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+reference

162 of 220 Document ID 15: AUTOSAR\_SWS\_COM

ComSignal: EcucParamConfContainerDef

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

*Description* Contains the configuration parameters of the AUTOSAR COM module's

*Description* Starting position within the I-PDU. This parameter refers to the position in

of the first byte like in little endian byte order

<span id="page-161-1"></span>*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

the I-PDU and not in the shadow buffer. If the endianness conversion is configured to Opaque the parameter ComBitPosition shall define the bit0

+literal

FLOAT64: EcucEnumerationLiteralDef

+literal

NONE: EcucEnumerationLiteralDef

+literal

SINT8: EcucEnumerationLiteralDef SINT16: EcucEnumerationLiteralDef

+literal

+literal

+literal

UINT8\_N: EcucEnumerationLiteralDef

NOTIFY: EcucEnumerationLiteralDef

+literal

REPLACE: EcucEnumerationLiteralDef

ComNotification: EcucFunctionNameDef upperMultiplicity = 1 lowerMultiplicity = 0

ComRxDataTimeoutAction: EcucEnumerationParamDef upperMultiplicity = 1 lowerMultiplicity = 0

+parameter

+parameter +parameter

+parameter +literal

+literal

SUBSTITUTE: EcucEnumerationLiteralDef

+literal

ComErrorNotification: EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

ComDataInvalidAction: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

ComInvalidNotification: EcucFunctionNameDef upperMultiplicity = 1 lowerMultiplicity = 0

+parameter

REPLACE: EcucEnumerationLiteralDef

+literal

lowerMultiplicity = 0 upperMultiplicity = \*

> ComBitSize: EcucIntegerParamDef max = 64 min = 0 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

TRIGGERED\_WITHOUT\_REPETITION: EcucEnumerationLiteralDef

+literal +literal

ComBitPosition: EcucIntegerParamDef min = 0 max = 4294967295

+parameter

ComSignalLength: EcucIntegerParamDef max = 4294967295 min = 0 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

ComSignalInitValue: EcucStringParamDef lowerMultiplicity = 0 upperMultiplicity = 1 defaultValue = 0

ComTransferProperty: EcucEnumerationParamDef upperMultiplicity = 1 lowerMultiplicity = 0

+parameter

TRIGGERED: EcucEnumerationLiteralDef PENDING: EcucEnumerationLiteralDef

+literal

TRIGGERED\_ON\_CHANGE\_WITHOUT\_REPETITION: EcucEnumerationLiteralDef

+literal

<span id="page-161-0"></span>**10.1.13 ComSignal**

*Post-Build Variant Multiplicity* true *Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Name* ComBitSize

*Class* 

TRIGGERED\_ON\_CHANGE: EcucEnumerationLiteralDef

*SWS Item* **ECUC\_Com\_00344 :** 

*SWS Item* **ECUC\_Com\_00259 :**  *Name* ComBitPosition *Parent Container* ComSignal

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*SWS Item* **ECUC\_Com\_00158 :** 

*Container Name* ComSignal *Parent Container* ComConfig

+literal

ComTimeoutSubstitutionValue: EcucStringParamDef lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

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

+parameter

+parameter +parameter

ComTimeout: EcucFloatParamDef upperMultiplicity = 1 lowerMultiplicity = 0 min = 0 max = 3600

BIG\_ENDIAN: EcucEnumerationLiteralDef

+literal

UINT8: EcucEnumerationLiteralDef

signals.

+literal

+literal

AUTOSAR CP R21-11

System Template

ISignalToIPduMapping + packingByteOrder: ByteOrderEnum [0..1] + startPosition: UnlimitedInteger [0..1] + transferProperty: TransferPropertyEnum [0..1] + updateIndicationBitPosition: UnlimitedInteger [0..1]

ComSystemTemplateSystemSignalRef: EcucForeignReferenceDef destinationType = I-SIGNAL-TO-I-PDU-MAPPING lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

ComConfig: EcucParamConfContainerDef

*Identifiable*

ComFilter: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

+subContainer

ComSignalDataInvalidValue: EcucStringParamDef lowerMultiplicity = 0 upperMultiplicity = 1

ComTimeoutNotification: EcucFunctionNameDef upperMultiplicity = 1 lowerMultiplicity = 0

> ComUpdateBitPosition: EcucIntegerParamDef min = 0 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

163 of 220 Document ID 15: AUTOSAR\_SWS\_COM

*Description* Only valid on sender side: Name of Com\_CbkTxErr callback function to be

If this parameter is omitted no error notification shall take place.

*Parent Container* ComSignal

*Multiplicity* 0..1

*Class* 

*Range* 0 .. 64 *Default value* -- *Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Com\_00314 :**  *Name* ComDataInvalidAction

invalid signal.

<span id="page-162-1"></span>scope: local

*Name* ComErrorNotification

*Parent Container* ComSignal

*Multiplicity* 0..1

*SWS Item* **ECUC\_Com\_00499 : (Obsolete)** 

called.

**Tags:**

atp.Status=obsolete

*Range* NOTIFY --

*Type* EcucEnumerationParamDef

*Parent Container* ComSignal

*Multiplicity* 0..1

*Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration Class* 

*Value Configurati-*

*Scope / Depen-*

*on Class* 

*dency* 

*Type* EcucIntegerParamDef

*Description* Size in bits, for integer signal types. For ComSignalType UINT8\_N and

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Post-build time* --

*Description* This parameter defines the action performed upon reception of an invalid signal.

the size shall be configured by ComSignalLength. For ComSignalTypes

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

<span id="page-162-0"></span>Relating to signal groups the action in case if one of the included signals is an

If Replace is used the ComSignalInitValue will be used for the replacement.

REPLACE Literal for DataInvalidAction

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME, VARIANT-

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME, VARIANT-

POST-BUILD

POST-BUILD

FLOAT64 the size is already defined by the signal type and therefore may

UINT8\_DYN

FLOAT32 and

be omitted.

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

<span id="page-163-0"></span>*Post-build time* --

*Description* Defines the length of the first deadline monitoring timeout period in

is configured by ECUC\_Com\_00263.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

seconds. This timeout is used immediately after start (or restart) of the deadline monitoring service. The timeout period of the successive periods

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

This ID identifies signals and signal groups in the COM APIs using Com\_SignalIdType or Com\_SignalGroupIdType parameter respectively.

164 of 220 Document ID 15: AUTOSAR\_SWS\_COM

*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Type* EcucFunctionNameDef

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Range* [0 .. 3600]

*Scope / Dependency* scope: local

*Name* ComHandleId *Parent Container* ComSignal

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration* 

*Range* 0 .. 65535

*SWS Item* **ECUC\_Com\_00165 :** 

*Description* The numerical value used as the ID.

*SWS Item* **ECUC\_Com\_00183 :**  *Name* ComFirstTimeout *Parent Container* ComSignal

*Type* EcucFloatParamDef

*Class* 

*Class* 

*Class* 

165 of 220 Document ID 15: AUTOSAR\_SWS\_COM

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Scope / Dependency* scope: ECU

*Parent Container* ComSignal

*Multiplicity* 0..1

*Default value* false *Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Parent Container* ComSignal

*Multiplicity* 0..1

*Scope / Dependency* scope: local

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration* 

*SWS Item* **ECUC\_Com\_00315 : (Obsolete)** 

**Tags:**

atp.Status=obsolete

*Name* ComInvalidNotification

*Type* EcucFunctionNameDef

*Class* 

*Class* 

*SWS Item* **ECUC\_Com\_00811 :**  *Name* ComInitialValueOnly

*Type* EcucBooleanParamDef

*Link time* -- *Post-build time* --

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

<span id="page-164-0"></span>*Post-build time* --

*Description* Only valid on receiver side: Name of Com\_CbkInv callback function to be

an invalidated signal/ signal group. Only applicable if ComDataInvalidAction is configured to NOTIFY.

*Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Description* This parameter defines that the respective signal's initial value shall be put

not need to expect any API calls for this signal (group).

*Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

called. Name of the function which notifies the RTE about the reception of

into the respective PDU but there will not be any update of the value through the users (e.g. RTE, SwCluC). Thus the Com implementation does

166 of 220 Document ID 15: AUTOSAR\_SWS\_COM

*SWS Item* **ECUC\_Com\_00498 : (Obsolete)** 

**Tags:**

*Type* EcucFunctionNameDef

atp.Status=obsolete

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

*Description* On sender side: Name of Com\_CbkTxAck callback function to be called.

On receiver side: Name of Com\_CbkRxAck callback function to be called.

If this parameter is omitted no notification shall take place.

*Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

ComSignalInitValue

ComTimeoutSubstitutionValue

*Name* ComNotification *Parent Container* ComSignal

*Multiplicity* 0..1

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Com\_00412 :**  *Name* ComRxDataTimeoutAction

*Type* EcucEnumerationParamDef

<span id="page-165-0"></span>scope: local

*SWS Item* **ECUC\_Com\_00391 :**  *Name* ComSignalDataInvalidValue

<span id="page-165-1"></span>deadline monitoring timer.

*Parent Container* ComSignal

*Multiplicity* 0..1

*Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration Class* 

*Value Configurati-*

*Scope / Depen-*

*on Class* 

*dency* 

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration* 

*Class* 

In case the ComSignalType is UINT8, UINT16, UINT32, UINT64, SINT8, SINT16, SINT32, SINT64 the string shall be interpreted as defined in the

In case the ComSignalType is FLOAT32, FLOAT64 the string shall be interpreted as defined in the chapter Float Type in the AUTOSAR EcuC

0(lowest address), "b" is in byte 1, and "d" is in byte 2 and (highest

*Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

<span id="page-166-0"></span>ComSignalDataInvalidValue has to be the same as ComSignalLength.

In case the ComSignalType is BOOLEAN the string shall be interpreted as defined in the chapter Boolean Type in the AUTOSAR EcuC specification. In case the ComSignal is a UINT8\_N, UINT8\_DYN the string shall be interpreted as a decimal representation of the characters separated by blanks, e.g. "97 98 100" means a string "abd", where the char "a" is in byte

For the ComSignalType UINT8\_DYN the dynamic length shall be set to the number of configured characters. An empty string "" shall be interpreted as

chapter Integer Type in the AUTOSAR EcuC specification.

167 of 220 Document ID 15: AUTOSAR\_SWS\_COM

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Parent Container* ComSignal

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration* 

*Class* 

*Type* EcucStringParamDef

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Com\_00157 :**  *Name* ComSignalEndianness

*Type* EcucEnumerationParamDef

<span id="page-166-1"></span>scope: local

*SWS Item* **ECUC\_Com\_00170 :** 

*Range* BIG\_ENDIAN --

*Parent Container* ComSignal

*Multiplicity* 1

*Post-Build Variant Value* true *Value Configurati-*

*Scope / Depen-*

*on Class* 

*dency* 

*Description* Defines the data invalid value of the signal.

specification.

address).

0-sized dynamic signal.

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Defines the endianness of the signal's network representation.

LITTLE\_ENDIAN -- OPAQUE --

dependency: In case of UINT8\_N the length of

168 of 220 Document ID 15: AUTOSAR\_SWS\_COM

*Name* ComSignalInitValue

*Description* Initial value for this signal. In case of UINT8\_N the default value is a string

UINT8\_DYN the initial size shall be 0.

specification.

address).

0-sized dynamic signal.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

<span id="page-167-0"></span>be the same as ComSignalLength.

254 for FlexRay.

of length ComSignalLength with all bytes set to 0x00. In case of

chapter Integer Type in the AUTOSAR EcuC specification.

In case the ComSignalType is UINT8, UINT16, UINT32, UINT64, SINT8, SINT16, SINT32, SINT64 the string shall be interpreted as defined in the

In case the ComSignalType is FLOAT32, FLOAT64 the string shall be interpreted as defined in the chapter Float Type in the AUTOSAR EcuC

0(lowest address), "b" is in byte 1, and "d" is in byte 2 and (highest

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

bytes. For all other types this parameter shall be ignored.

dependency: In case of UINT8\_N the length of ComSignalInitValue has to

For ComSignalType UINT8\_N this parameter specifies the length n in bytes. For ComSignalType UINT8\_DYN it specifies the maximum length in

The supported maximum length is restricted by the used transportation system. For non TP-PDUs the maximum size of a PDU, and therefore also of any included signal, is limited by the concrete bus characteristic. For example, the limit is 8 bytes for CAN and LIN, 64 bytes for CAN FD and

In case the ComSignalType is BOOLEAN the string shall be interpreted as defined in the chapter Boolean Type in the AUTOSAR EcuC specification. In case the ComSignal is a UINT8\_N, UINT8\_DYN the string shall be interpreted as a decimal representation of the characters separated by blanks, e.g. "97 98 100" means a string "abd", where the char "a" is in byte

For the ComSignalType UINT8\_DYN the dynamic length shall be set to the number of configured characters. An empty string "" shall be interpreted as

*Parent Container* ComSignal

*Multiplicity* 0..1

*Default value* 0 *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Class* 

*Type* EcucStringParamDef

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Multipli-*false

*SWS Item* **ECUC\_Com\_00437 :**  *Name* ComSignalLength *Parent Container* ComSignal *Description* Description:

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*Pre-compile time* X VARIANT-PRE-COMPILE

This type could also be used to reserved appropriate storage in AUTOSAR COM.

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME, VARIANT-

The period for the first timeout period can be configured separately by

POST-BUILD

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* The AUTOSAR type of the signal. Whether or not the signal is signed or unsigned

<span id="page-168-0"></span>can be found by examining the value of this attribute.

FLOAT32 -- FLOAT64 -- SINT16 -- SINT32 -- SINT64 -- SINT8 -- UINT16 -- UINT32 -- UINT64 -- UINT8 -- UINT8\_DYN -- UINT8\_N --

*Post-build time* --

ECUC\_Com\_00183.

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

169 of 220 Document ID 15: AUTOSAR\_SWS\_COM

*Multiplicity Configuration Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Defines the length of the deadline monitoring timeout period in seconds.

*city* 

*Class* 

*Post-Build Variant Value* false *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Com\_00127 :**  *Name* ComSignalType *Parent Container* ComSignal

*Type* EcucEnumerationParamDef

<span id="page-168-1"></span>scope: local

*SWS Item* **ECUC\_Com\_00263 :** 

*Type* EcucFloatParamDef

*Name* ComTimeout *Parent Container* ComSignal

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Multiplicity* true *Post-Build Variant Value* true

*Range* [0 .. 3600]

*Range* BOOLEAN --

*Multiplicity* 1

*Post-Build Variant Value* false *Value Configurati-*

*Scope / Depen-*

*on Class* 

*dency* 

170 of 220 Document ID 15: AUTOSAR\_SWS\_COM

*Class Link time* X VARIANT-LINK-TIME

*Scope / Dependency* scope: local

*Parent Container* ComSignal

*Scope / Dependency* scope: local

*Parent Container* ComSignal

*SWS Item* **ECUC\_Com\_10006 :** 

*Name* ComTimeoutSubstitutionValue

specification.

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration* 

*Class* 

*SWS Item* **ECUC\_Com\_00552 : (Obsolete)** 

**Tags:**

atp.Status=obsolete

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* The signal substitution value will be used in case of a timeout and

ComRxDataTimeoutAction is set to SUBSTITUTE. In case of UINT8\_N the default value is a string of length

ComSignalLength with all bytes set to 0x00.

In case ofUINT8\_DYN the initial size shall be 0.

chapter Integer Type in the AUTOSAR EcuC specification.

*Name* ComTimeoutNotification

*Type* EcucFunctionNameDef

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* On sender side: Name of Com\_CbkTxTOut callback function to be called.

*Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE

On receiver side: Name of Com\_CbkRxTOut callback function to be called.

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

In case the ComSignalType is UINT8, UINT16, UINT32, UINT64, SINT8, SINT16, SINT32, SINT64 the string shall be interpreted as defined in the

In case the ComSignalType is FLOAT32, FLOAT64 the string shall be interpreted as defined in the chapter Float Type in the AUTOSAR EcuC

In case the ComSignal is a UINT8\_N, UINT8\_DYN the string shall be interpreted as a decimal representation of the characters separated by blanks, e.g. "97 98 100" means a string "abd", where the char "a" is in byte

0(lowest address), "b" is in byte 1, and "d" is in byte 2 and (highest

In case the ComSignalType is BOOLEAN the string shall be interpreted as defined in the chapter Boolean Type in the AUTOSAR EcuC specification.

<span id="page-169-0"></span>*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

address). For the ComSignalType UINT8\_DYN the dynamic length shall be set to the number of configured characters. An empty string "" shall be

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

corresponding I-PDU. If the I-PDU is triggered, depends also on the transmission

TRIGGERED Depending on the transmission mode, a

TRIGGERED\_WITHOUT\_REPETITION Depending on the transmission mode, a

PDU. TRIGGERED\_ON\_CHANGE Depending on the transmission mode, a

triggers the transmission of the

initial value) in length or value.

just once without a repetition.

length or value.

write access to this signal can trigger the transmission of the corresponding I-

write access to this signal can trigger the transmission of the corresponding I-PDU, but only in case the written value is different to the locally stored (last sent or

Depending on the transmission mode, a write access to this signal can trigger the transmission of the corresponding I-PDU just once without a repetition, but only in case the written value is different to the locally stored (last sent or initial value) in

write access to this signal can trigger the transmission of the corresponding I-PDU

corresponding I-PDU.

interpreted as 0-sized dynamic signal.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Defines if a write access to this signal can trigger the transmission of the

*Range* PENDING A write access to this signal never

mode of the corresponding I-PDU.

TRIGGERED\_ON\_CHANGE\_- WITHOUT\_REPETITION

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Class* 

*Type* EcucStringParamDef

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Com\_00232 :**  *Name* ComTransferProperty

*Type* EcucEnumerationParamDef

*Parent Container* ComSignal

*Multiplicity* 0..1

*Post-Build Variant Multiplicity* true *Post-Build Variant Value* true

171 of 220 Document ID 15: AUTOSAR\_SWS\_COM

*Multiplicity Confi-Pre-compile time* X VARIANT-PRE-COMPILE

172 of 220 Document ID 15: AUTOSAR\_SWS\_COM

ComFilter 0..1 This container contains the configuration parameters of the

*guration Class Link time* X VARIANT-LINK-TIME

*Value Configurati-*

*Scope / Depen-*

<span id="page-171-0"></span>scope: local

*SWS Item* **ECUC\_Com\_00257 :**  *Name* ComUpdateBitPosition

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*Description* Bit position of update-bit inside I-PDU.

*Parent Container* ComSignal

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Parent Container* ComSignal

*Scope / Dependency* scope: ECU

*Multiplicity* 0..1

*Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Included Containers* 

*SWS Item* **ECUC\_Com\_00002 :** 

*Name* ComSystemTemplateSystemSignalRef

represents.

*Container Name Multiplicity Scope / Dependency* 

*Type* Foreign reference to [ I-SIGNAL-TO-I-PDU-MAPPING ]

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*on Class* 

*dency* 

*Class* 

*Class* 

*Post-build time* X VARIANT-POST-BUILD

consistently on sender and on receiver side.

Range: 0..63 for CAN and LIN,

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Reference to the ISignalToIPduMapping that contains a reference to the

0..511 for CAN FD, 0..2031 for FlexRay, 0..4294967295 for TP.

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

If this attribute is omitted then there is no update-bit. This setting must be

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

ISignal (System Template) which this ComSignal (or ComGroupSignal)

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

System Template

ISignalToIPduMapping + packingByteOrder: ByteOrderEnum [0..1] + startPosition: UnlimitedInteger [0..1] + transferProperty: TransferPropertyEnum [0..1] + updateIndicationBitPosition: UnlimitedInteger [0..1]

ComInvalidNotification: EcucFunctionNameDef upperMultiplicity = 1 lowerMultiplicity = 0

*Identifiable*

+parameter

ComInitialValueOnly: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

ComSystemTemplateSignalGroupRef: EcucForeignReferenceDef destinationType = I-SIGNAL-TO-I-PDU-MAPPING lowerMultiplicity = 0 upperMultiplicity = 1

+reference

AUTOSAR COM module's Filters.

REPLACE: EcucEnumerationLiteralDef

NOTIFY: EcucEnumerationLiteralDef

+literal

*Description* Contains the configuration parameters of the AUTOSAR COM module's

*Description* This parameter defines the action performed upon reception of an invalid signal.

ComDataInvalidAction: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

+literal

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

Relating to signal groups the action in case if one of the included signals is an

If Replace is used the ComSignalInitValue will be used for the replacement.

REPLACE Literal for DataInvalidAction

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME, VARIANT-

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME, VARIANT-

POST-BUILD

POST-BUILD

+parameter

REPLACE: EcucEnumerationLiteralDef

ComRxDataTimeoutAction: EcucEnumerationParamDef upperMultiplicity = 1 lowerMultiplicity = 0

+literal

ComFirstTimeout: EcucFloatParamDef upperMultiplicity = 1 lowerMultiplicity = 0 min = 0 max = 3600

+parameter

+parameter

NONE: EcucEnumerationLiteralDef

<span id="page-172-1"></span>signal groups.

+literal

ComGroupSignal: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

ComSignalGroupArrayAccess: EcucBooleanParamDef lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

ComTimeoutNotification: EcucFunctionNameDef upperMultiplicity = 1 lowerMultiplicity = 0

transmission mode conditions.

ComNotification: EcucFunctionNameDef upperMultiplicity = 1 lowerMultiplicity = 0

+parameter

ComConfig: EcucParamConfContainerDef ComSignalGroup: EcucParamConfContainerDef

+parameter

+parameter

ComTimeout: EcucFloatParamDef upperMultiplicity = 1 lowerMultiplicity = 0 min = 0 max = 3600

> ComUpdateBitPosition: EcucIntegerParamDef min = 0 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = \*

+parameter

TRIGGERED\_ON\_CHANGE: EcucEnumerationLiteralDef

+literal

+literal

<span id="page-172-0"></span>**10.1.14 ComSignalGroup**

ComTransferProperty: EcucEnumerationParamDef

+parameter

+subContainer

TRIGGERED\_ON\_CHANGE\_WITHOUT\_REPETITION: EcucEnumerationLiteralDef

*Post-Build Variant Multiplicity* true *Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 0..1

*Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration Class* 

*Value Configurati-*

*on Class* 

*SWS Item* **ECUC\_Com\_00314 :**  *Name* ComDataInvalidAction *Parent Container* ComSignalGroup

invalid signal.

*Range* NOTIFY --

*Type* EcucEnumerationParamDef

+literal

ComHandleId: EcucIntegerParamDef min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1 symbolicNameValue = true

TRIGGERED: EcucEnumerationLiteralDef

*Class* 

+literal

upperMultiplicity = 1 lowerMultiplicity = 0

TRIGGERED\_WITHOUT\_REPETITION: EcucEnumerationLiteralDef

+literal

PENDING: EcucEnumerationLiteralDef

*SWS Item* **ECUC\_Com\_00345 :**  *Container Name* ComSignalGroup *Parent Container* ComConfig

Note: On sender side the container is used to specify the

ComErrorNotification: EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter +parameter

173 of 220 Document ID 15: AUTOSAR\_SWS\_COM

*Post-build time* --

*Post-build time* --

174 of 220 Document ID 15: AUTOSAR\_SWS\_COM

*Scope / Depen-*

*Multiplicity* 0..1

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Range* [0 .. 3600]

*Scope / Dependency* scope: local

*Name* ComHandleId *Parent Container* ComSignalGroup

*SWS Item* **ECUC\_Com\_00165 :** 

*Description* The numerical value used as the ID.

*SWS Item* **ECUC\_Com\_00183 :**  *Name* ComFirstTimeout *Parent Container* ComSignalGroup

*Type* EcucFloatParamDef

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration* 

scope: local

*Name* ComErrorNotification *Parent Container* ComSignalGroup

*Type* EcucFunctionNameDef

*SWS Item* **ECUC\_Com\_00499 : (Obsolete)** 

called.

**Tags:**

atp.Status=obsolete

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Defines the length of the first deadline monitoring timeout period in

is configured by ECUC\_Com\_00263.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Only valid on sender side: Name of Com\_CbkTxErr callback function to be

If this parameter is omitted no error notification shall take place.

*Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

seconds. This timeout is used immediately after start (or restart) of the deadline monitoring service. The timeout period of the successive periods

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*dency* 

*Class* 

*Class* 

This ID identifies signals and signal groups in the COM APIs using Com\_SignalIdType or Com\_SignalGroupIdType parameter respectively.

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Description* This parameter defines that the respective signal's initial value shall be put

not need to expect any API calls for this signal (group).

*Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

called. Name of the function which notifies the RTE about the reception of

into the respective PDU but there will not be any update of the value through the users (e.g. RTE, SwCluC). Thus the Com implementation does

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration* 

*Class* 

*Class* 

*Range* 0 .. 65535

*Scope / Dependency* scope: ECU

*Multiplicity* 0..1

*Default value* false *Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Multipli-*false

*SWS Item* **ECUC\_Com\_00315 : (Obsolete)** 

**Tags:**

atp.Status=obsolete

*Name* ComInvalidNotification *Parent Container* ComSignalGroup

*Type* EcucFunctionNameDef

*SWS Item* **ECUC\_Com\_00811 :**  *Name* ComInitialValueOnly *Parent Container* ComSignalGroup

*Type* EcucBooleanParamDef

175 of 220 Document ID 15: AUTOSAR\_SWS\_COM

*Description* Only valid on receiver side: Name of Com\_CbkInv callback function to be

an invalidated signal/ signal group. Only applicable if ComDataInvalidAction is configured to NOTIFY.

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* This parameter defines the action performed upon expiration of the reception

*Range* NONE no replacement shall take place

*Multiplicity Confi-Pre-compile time* X VARIANT-PRE-COMPILE

*Description* On sender side: Name of Com\_CbkTxAck callback function to be called.

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

On receiver side: Name of Com\_CbkRxAck callback function to be called.

If this parameter is omitted no notification shall take place.

*Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

ComSignalInitValue

ComTimeoutSubstitutionValue

176 of 220 Document ID 15: AUTOSAR\_SWS\_COM

REPLACE signals shall be replaced by their

SUBSTITUTE signals shall be replaced by their

*city* 

*Class* 

*Class* 

*Post-Build Variant Value* false *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Com\_00412 :**  *Name* ComRxDataTimeoutAction

*Type* EcucEnumerationParamDef

deadline monitoring timer.

*Parent Container* ComSignalGroup

*Multiplicity* 0..1

*Post-Build Variant Multiplicity* false *Post-Build Variant Value* false

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration* 

*Name* ComNotification *Parent Container* ComSignalGroup

*SWS Item* **ECUC\_Com\_00498 : (Obsolete)** 

**Tags:**

*Type* EcucFunctionNameDef

atp.Status=obsolete

177 of 220 Document ID 15: AUTOSAR\_SWS\_COM

*Description* On sender side: Name of Com\_CbkTxTOut callback function to be called.

*guration Class Link time* X VARIANT-LINK-TIME, VARIANT-POST-

*Description* Defines whether the uint8-array based access shall be used for this

*Pre-compile time* X All Variants

*Description* Defines the length of the deadline monitoring timeout period in seconds.

The period for the first timeout period can be configured separately by

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

On receiver side: Name of Com\_CbkRxTOut callback function to be called.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Post-build time* --

<span id="page-176-0"></span>ComSignalGroup.

*Value Configuration Class Pre-compile time* X All Variants

ECUC\_Com\_00183.

scope: local

*SWS Item* **ECUC\_Com\_10003 :** 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_Com\_00263 :** 

*Type* EcucFloatParamDef

*Name* ComTimeout *Parent Container* ComSignalGroup

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Range* [0 .. 3600]

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Com\_00552 : (Obsolete)** 

**Tags:**

*Name* ComTimeoutNotification *Parent Container* ComSignalGroup

*Parent Container* ComSignalGroup

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration* 

*Scope / Dependency* 

*Name* ComSignalGroupArrayAccess

*Value Configurati-*

*Scope / Depen-*

*on Class* 

*dency* 

*Class* 

*Class* 

BUILD

BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-

178 of 220 Document ID 15: AUTOSAR\_SWS\_COM

*Multiplicity Confi-Pre-compile time* X VARIANT-PRE-COMPILE

atp.Status=obsolete

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Defines if a write access to this signal can trigger the transmission of the

*Range* PENDING A write access to this signal never

mode of the corresponding I-PDU.

TRIGGERED\_ON\_CHANGE\_- WITHOUT\_REPETITION

*Pre-compile time* X VARIANT-PRE-COMPILE

corresponding I-PDU. If the I-PDU is triggered, depends also on the transmission

TRIGGERED Depending on the transmission mode, a

TRIGGERED\_WITHOUT\_REPETITION Depending on the transmission mode, a

PDU. TRIGGERED\_ON\_CHANGE Depending on the transmission mode, a

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

triggers the transmission of the

initial value) in length or value.

just once without a repetition.

length or value.

write access to this signal can trigger the transmission of the corresponding I-

write access to this signal can trigger the transmission of the corresponding I-PDU, but only in case the written value is different to the locally stored (last sent or

Depending on the transmission mode, a write access to this signal can trigger the transmission of the corresponding I-PDU just once without a repetition, but only in case the written value is different to the locally stored (last sent or initial value) in

write access to this signal can trigger the transmission of the corresponding I-PDU

corresponding I-PDU.

*Multiplicity* 0..1

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Com\_00232 :**  *Name* ComTransferProperty *Parent Container* ComSignalGroup

*Type* EcucEnumerationParamDef

*Multiplicity* 0..1

*Post-Build Variant Multiplicity* true *Post-Build Variant Value* true

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration* 

*Class* 

*Type* EcucFunctionNameDef

179 of 220 Document ID 15: AUTOSAR\_SWS\_COM

ComGroupSignal 0..\* This container contains the configuration parameters of group

*guration Class Link time* X VARIANT-LINK-TIME

*Value Configurati-*

*Scope / Depen-*

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: ECU

*Post-Build Variant Multipli-*

*Included Containers* 

*SWS Item* **ECUC\_Com\_00001 :** 

*Parent Container* ComSignalGroup

*Name* ComSystemTemplateSignalGroupRef

true

*Container Name Multiplicity Scope / Dependency* 

scope: local

*SWS Item* **ECUC\_Com\_00257 :**  *Name* ComUpdateBitPosition *Parent Container* ComSignalGroup

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*Description* Bit position of update-bit inside I-PDU.

*on Class* 

*dency* 

*Class* 

*city* 

*Class* 

*Post-build time* X VARIANT-POST-BUILD

consistently on sender and on receiver side.

Range: 0..63 for CAN and LIN,

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Type* Foreign reference to [ I-SIGNAL-TO-I-PDU-MAPPING ]

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Reference to the ISignalToIPduMapping that contains a reference to the

0..511 for CAN FD, 0..2031 for FlexRay, 0..4294967295 for TP.

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

If this attribute is omitted then there is no update-bit. This setting must be

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

ISignalGroup (SystemTemplate) which this ComSignalGroup represents.

signals. I.e. signals that are included within a signal group.

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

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

+parameter

+parameter

ComSignalType: EcucEnumerationParamDef

ComHandleId: EcucIntegerParamDef min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1 symbolicNameValue = true

UINT32: EcucEnumerationLiteralDef

<span id="page-179-0"></span>**10.1.15 ComGroupSignal**

+literal

UINT16: EcucEnumerationLiteralDef

*Post-Build Variant Multiplicity* true *Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Name* ComBitSize *Parent Container* ComGroupSignal

*Class* 

+subContainer

+literal

UINT8: EcucEnumerationLiteralDef

+literal

+literal

BOOLEAN: EcucEnumerationLiteralDef

> SINT16: EcucEnumerationLiteralDef

+literal

<span id="page-179-1"></span>SINT32: EcucEnumerationLiteralDef

+literal

*SWS Item* **ECUC\_Com\_00520 :**  *Container Name* ComGroupSignal *Parent Container* ComSignalGroup

*SWS Item* **ECUC\_Com\_00259 :**  *Name* ComBitPosition *Parent Container* ComGroupSignal

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*SWS Item* **ECUC\_Com\_00158 :** 

UINT8\_DYN

+literal

UINT8\_N: EcucEnumerationLiteralDef

+literal +literal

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

SINT8: EcucEnumerationLiteralDef

ComSignalInitValue: EcucStringParamDef lowerMultiplicity = 0 upperMultiplicity = 1 defaultValue = 0

+parameter

ComSignalGroup: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

180 of 220 Document ID 15: AUTOSAR\_SWS\_COM

*Description* Size in bits, for integer signal types. For ComSignalType UINT8\_N and

AUTOSAR CP R21-11

System Template

ISignalToIPduMapping + packingByteOrder: ByteOrderEnum [0..1] + startPosition: UnlimitedInteger [0..1] + transferProperty: TransferPropertyEnum [0..1] + updateIndicationBitPosition: UnlimitedInteger [0..1]

*Identifiable*

ComSystemTemplateSystemSignalRef: EcucForeignReferenceDef destinationType = I-SIGNAL-TO-I-PDU-MAPPING

lowerMultiplicity = 0 upperMultiplicity = 1

+reference

the size shall be configured by ComSignalLength. For ComSignalTypes

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

This ID identifies signals and signal groups in the COM APIs using Com\_SignalIdType or Com\_SignalGroupIdType parameter respectively.

In case the ComSignalType is UINT8, UINT16, UINT32, UINT64, SINT8, SINT16, SINT32, SINT64 the string shall be interpreted as defined in the

In case the ComSignalType is FLOAT32, FLOAT64 the string shall be interpreted as defined in the chapter Float Type in the AUTOSAR EcuC

0(lowest address), "b" is in byte 1, and "d" is in byte 2 and (highest

In case the ComSignalType is BOOLEAN the string shall be interpreted as defined in the chapter Boolean Type in the AUTOSAR EcuC specification. In case the ComSignal is a UINT8\_N, UINT8\_DYN the string shall be interpreted as a decimal representation of the characters separated by blanks, e.g. "97 98 100" means a string "abd", where the char "a" is in byte

chapter Integer Type in the AUTOSAR EcuC specification.

FLOAT64 the size is already defined by the signal type and therefore may

FLOAT32 and

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Description* Defines the data invalid value of the signal.

specification.

address).

*Pre-compile time* X All Variants

be omitted.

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

181 of 220 Document ID 15: AUTOSAR\_SWS\_COM

For the ComSignalType UINT8\_DYN the dynamic length shall be set to the number of configured characters. An empty string "" shall be interpreted as

*Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

ComSignalDataInvalidValue has to be the same as ComSignalLength.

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

In case the ComSignalType is BOOLEAN the string shall be interpreted as defined in the chapter Boolean Type in the AUTOSAR EcuC specification. In case the ComSignal is a UINT8\_N, UINT8\_DYN the string shall be interpreted as a decimal representation of the characters separated by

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

*Multiplicity* 1

*Post-Build Variant Value* true *Value Configurati-*

*Scope / Depen-*

*on Class* 

*dency* 

182 of 220 Document ID 15: AUTOSAR\_SWS\_COM

*Description* Initial value for this signal. In case of UINT8\_N the default value is a string

UINT8\_DYN the initial size shall be 0.

specification.

blanks, e.g. "97 98 100" means a string "abd", where the char "a" is in byte

For the ComSignalType UINT8\_DYN the dynamic length shall be set to the number of configured characters. An empty string "" shall be interpreted as

0(lowest address), "b" is in byte 1, and "d" is in byte 2 and (highest

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

bytes. For all other types this parameter shall be ignored.

*Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

dependency: In case of UINT8\_N the length of ComSignalInitValue has to

For ComSignalType UINT8\_N this parameter specifies the length n in bytes. For ComSignalType UINT8\_DYN it specifies the maximum length in

The supported maximum length is restricted by the used transportation system. For non TP-PDUs the maximum size of a PDU, and therefore also of any included signal, is limited by the concrete bus characteristic. For example, the limit is 8 bytes for CAN and LIN, 64 bytes for CAN FD and

address).

*Multiplicity* 0..1

*Default value* 0 *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Class* 

*Type* EcucStringParamDef

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Com\_00127 :**  *Name* ComSignalType

*Class* 

*SWS Item* **ECUC\_Com\_00437 :**  *Name* ComSignalLength *Parent Container* ComGroupSignal *Description* Description:

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

0-sized dynamic signal.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

be the same as ComSignalLength.

254 for FlexRay.

183 of 220 Document ID 15: AUTOSAR\_SWS\_COM

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

184 of 220 Document ID 15: AUTOSAR\_SWS\_COM

interpreted as 0-sized dynamic signal.

*Description* The AUTOSAR type of the signal. Whether or not the signal is signed or unsigned

This type could also be used to reserved appropriate storage in AUTOSAR COM.

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME, VARIANT-

POST-BUILD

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

*Parent Container* ComGroupSignal

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_Com\_10006 :** 

*Parent Container* ComGroupSignal

*Multiplicity* 0..1

*Type* EcucStringParamDef

*Name* ComTimeoutSubstitutionValue

specification.

*Range* BOOLEAN --

*Multiplicity* 1

*Post-Build Variant Value* false *Value Configurati-*

*Scope / Depen-*

*on Class* 

*dency* 

shall not be considered in the evaluation of the signal groups ComTransferProperty.

shall be considered in the evaluation of the signal groups ComTransferProperty.

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

TRIGGERED\_ON\_CHANGE transfer property of the signal group. If at least one group signal of a signal group has the "ComTransferProperty" configured all other group signals of that signal group shall have the attribute configured as well.

TRIGGERED\_ON\_CHANGE A change of the value of this group signal

ISignal (System Template) which this ComSignal (or ComGroupSignal)

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Optionally defines whether this group signal shall contribute to the

*Range* PENDING A change of the value of this group signal

185 of 220 Document ID 15: AUTOSAR\_SWS\_COM

*Description* Reference to the ISignalToIPduMapping that contains a reference to the

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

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

*Value Configurati-*

*Scope / Depen-*

*on Class* 

*dency* 

*Class* 

*Class* 

*Post-build time* X VARIANT-POST-BUILD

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

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Scope / Dependency* scope: ECU

ComFilter 0..1

ComTxModeTimePeriod: EcucFloatParamDef upperMultiplicity = 1 lowerMultiplicity = 0 max = 3600 min = 0

DIRECT: EcucEnumerationLiteralDef

> PERIODIC: EcucEnumerationLiteralDef

<span id="page-185-0"></span>**10.1.16 ComTxMode**

+literal

+literal

*SWS Item* **ECUC\_Com\_00351 :** 

+parameter

ComTxModeMode: EcucEnumerationParamDef

+parameter +parameter

*Container Name Multiplicity Scope / Dependency* 

*Included Containers* 

186 of 220 Document ID 15: AUTOSAR\_SWS\_COM

MIXED: EcucEnumerationLiteralDef

NONE: EcucEnumerationLiteralDef

+literal

+literal

187 of 220 Document ID 15: AUTOSAR\_SWS\_COM

*Description* Defines the repetition period in seconds of the multiple transmissions in

*Container Name* ComTxMode

*SWS Item* **ECUC\_Com\_00137 :**  *Name* ComTxModeMode *Parent Container* ComTxMode

*Type* EcucEnumerationParamDef

<span id="page-186-1"></span>scope: local

*SWS Item* **ECUC\_Com\_00281 :** 

*Type* EcucIntegerParamDef

*Parent Container* ComTxMode

*Multiplicity* 0..1

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Parent Container* ComTxMode

*Multiplicity* 0..1

*SWS Item* **ECUC\_Com\_00282 :** 

*Type* EcucFloatParamDef

*Name* ComTxModeRepetitionPeriod

*Name* ComTxModeNumberOfRepetitions

*Configuration Parameters* 

*Multiplicity* 1

*Post-Build Variant Value* true *Value Configurati-*

*Scope / Depen-*

*on Class* 

*dency* 

*Class* 

*Parent Container* ComTxModeFalse, ComTxModeTrue

<span id="page-186-0"></span>additional mode None.

ComTxMode object.

*Range* DIRECT --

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

<span id="page-186-2"></span>*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

case ComTxModeNumberOfRepetitions is configured greater than or equal to 1 and ComTxModeMode is configured to DIRECT or MIXED. In case of the mixed transmission mode only the event driven part is affected.

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

<span id="page-187-0"></span>*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

Com\_IpduGroupStart and the first transmission request in case

mixed transmission mode only the periodic part is affected.

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME

requests in case ComTxModeMode is configured to PERIODIC or MIXED. In case of the mixed transmission mode only the periodic part is affected.

ComTxModeMode is configured to PERIODIC or MIXED. In case of the

In case ComTxModeTimeOffset is omitted or configured to 0, the first periodic transmission shall be transmitted within the next invocation of

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Defines the period in seconds between the start of the I-PDU by

Com\_MainFunctionTx.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Defines the repetition period in seconds of the periodic transmission

188 of 220 Document ID 15: AUTOSAR\_SWS\_COM

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Range* [0 .. 3600]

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

*Default value* -- *Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Class* 

*Class* 

*Class* 

*Post-build time* X VARIANT-POST-BUILD

<span id="page-188-2"></span>This container contains the configuration parameters of the AUTOSAR COM module's transmission modes in the case the ComFilter evaluates to

AUTOSAR COM module's transmission modes.

<span id="page-188-3"></span>This container contains the configuration parameters of the AUTOSAR COM module's transmission modes in the case the ComFilter evaluates to

AUTOSAR COM module's transmission modes.

ComTxMode 1 This container contains the configuration parameters of the

ComTxMode 1 This container contains the configuration parameters of the

*Scope / Dependency* scope: local

<span id="page-188-0"></span>**10.1.17 ComTxModeTrue**

<span id="page-188-1"></span>**10.1.18 ComTxModeFalse**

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

189 of 220 Document ID 15: AUTOSAR\_SWS\_COM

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

ComGwDestination: EcucChoiceContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+reference

ComIPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

+destination

190 of 220 Document ID 15: AUTOSAR\_SWS\_COM

container. ComGwSource 1 This choice container allows the definition of the gateway

ComGwMapping: EcucParamConfContainerDef

ComConfig: EcucParamConfContainerDef

lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

ComUpdateBitPosition: EcucIntegerParamDef min = 0 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

*Description* Each instance of this container defines one mapping of the integrated

ComBitPosition: EcucIntegerParamDef min = 0 max = 4294967295

+parameter

ComSignalEndianness: EcucEnumerationParamDef

ComGwSignal: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

+choice

+subContainer

ComGwSource: EcucChoiceContainerDef

+subContainer

+choice

+reference

+choice

+parameter

+parameter

<span id="page-189-1"></span>Signal Gateway.

*Container Name Multiplicity Scope / Dependency* 

+parameter +parameter

ComSignal: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

+destination

ComGwSignalRef: EcucChoiceReferenceDef

ComGwSourceDescription: EcucParamConfContainerDef

ComBitSize: EcucIntegerParamDef max = 64 min = 0 lowerMultiplicity = 0 upperMultiplicity = 1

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

<span id="page-189-0"></span>**10.1.19 ComGwMapping**

*Post-Build Variant Multiplicity* true *Multiplicity Configuration* 

*Configuration Parameters* 

ComGwDestination 1..\*

*Included Containers* 

*Class* 

*SWS Item* **ECUC\_Com\_00544 :**  *Container Name* ComGwMapping *Parent Container* ComConfig

source signal either by reference to an already configured COM signal / group signal or by a source description

This choice container allows the definition of the gateway source signal either by reference to an already configured COM signal / group signal or

This container allows specifying a gateway source or

Description of a gateway source. This container allows defining a gateway source without the configuration of a complete COM signal. This allows adding / changing gateway relations post build without the configuration of new signals.

Description of a gateway source. This container allows defining a gateway source without the configuration of a complete COM signal. This allows adding / changing gateway relations post build without the configuration of

the I-PDU and not in the shadow buffer. If the endianness conversion is configured to Opaque the parameter ComBitPosition shall define the bit0

destination respectively with a reference to a ComSignal or a

container.

by a source description container.

ComGroupSignal.

<span id="page-190-0"></span>**10.1.20 ComGwSource**

ComGwSignal 0..1

ComGwSourceDescription 0..1

<span id="page-190-1"></span>**10.1.21 ComGwSourceDescription**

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

*Container Choices* 

*SWS Item* **ECUC\_Com\_00545 :**  *Choice container Name* ComGwSource *Parent Container* ComGwMapping

*Container Name Multiplicity Scope / Dependency* 

191 of 220 Document ID 15: AUTOSAR\_SWS\_COM

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Starting position within the I-PDU. This parameter refers to the position in

of the first byte like in little endian byte order

192 of 220 Document ID 15: AUTOSAR\_SWS\_COM

*Name* ComBitSize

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

*Default value* --

*Parent Container* ComGwSourceDescription

254 for FlexRay.

*Range* BIG\_ENDIAN --

*Multiplicity* 1

*Post-Build Variant Value* true *Value Configurati-*

*Scope / Depen-*

*on Class* 

*dency* 

*Parent Container* ComGwSourceDescription

*Type* EcucIntegerParamDef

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

> For ComSignalType UINT8\_N this parameter specifies the length n in bytes. For ComSignalType UINT8\_DYN it specifies the maximum length in

> The supported maximum length is restricted by the used transportation system. For non TP-PDUs the maximum size of a PDU, and therefore also of any included signal, is limited by the concrete bus characteristic. For example, the limit is 8 bytes for CAN and LIN, 64 bytes for CAN FD and

bytes. For all other types this parameter shall be ignored.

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

193 of 220 Document ID 15: AUTOSAR\_SWS\_COM

consistently on sender and on receiver side.

*Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration* 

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

*Class* 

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

194 of 220 Document ID 15: AUTOSAR\_SWS\_COM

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

<span id="page-193-0"></span>**10.1.22 ComGwDestination**

*SWS Item* **ECUC\_Com\_00546 :**  *Choice container Name* ComGwDestination *Parent Container* ComGwMapping

*Container Name Multiplicity Scope / Dependency* 

0..1

*SWS Item* **ECUC\_Com\_00550 :**  *Name* ComGwIPduRef

*Parent Container* ComGwSourceDescription

*Type* Reference to [ ComIPdu ]

description.

*Class* 

<span id="page-194-1"></span>Description of a gateway destination. This container allows defining a gateway destination without the configuration of a complete COM signal. This allows adding / changing gateway relations post build without the

the I-PDU and not in the shadow buffer. If the endianness conversion is configured to Opaque the parameter ComBitPosition shall define the bit0

195 of 220 Document ID 15: AUTOSAR\_SWS\_COM

*Description* Initial value for this signal. In case of UINT8\_N the default value is a string

UINT8\_DYN the initial size shall be 0.

<span id="page-194-0"></span>**10.1.23 ComGwDestinationDescription**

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

*Range* BIG\_ENDIAN --

In case the ComSignalType is BOOLEAN the string shall be interpreted as defined in the chapter Boolean Type in the AUTOSAR EcuC specification. In case the ComSignal is a UINT8\_N, UINT8\_DYN the string shall be interpreted as a decimal representation of the characters separated by blanks, e.g. "97 98 100" means a string "abd", where the char "a" is in byte

For the ComSignalType UINT8\_DYN the dynamic length shall be set to the number of configured characters. An empty string "" shall be interpreted as

0(lowest address), "b" is in byte 1, and "d" is in byte 2 and (highest

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

dependency: In case of UINT8\_N the length of ComSignalInitValue has to

triggers the transmission of the

write access to this signal can trigger the transmission of the corresponding I-

write access to this signal can trigger the transmission of the corresponding I-PDU, but only in case the written value is different to the locally stored (last sent

Depending on the transmission mode, a write access to this signal can trigger the transmission of the corresponding I-PDU just once without a repetition, but only in case the written value is different to the locally stored (last sent or initial value) in

or initial value) in length or value.

corresponding I-PDU.

corresponding I-PDU. If the I-PDU is triggered, depends also on the transmission

TRIGGERED Depending on the transmission mode, a

TRIGGERED\_ON\_CHANGE Depending on the transmission mode, a

PDU.

length or value.

196 of 220 Document ID 15: AUTOSAR\_SWS\_COM

specification.

address).

*Multiplicity* 0..1

*Default value* 0 *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Class* 

*Type* EcucStringParamDef

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Com\_00232 :**  *Name* ComTransferProperty

*Multiplicity* 0..1

*Parent Container* ComGwDestinationDescription

*Type* EcucEnumerationParamDef

0-sized dynamic signal.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

be the same as ComSignalLength.

*Description* Defines if a write access to this signal can trigger the transmission of the

*Range* PENDING A write access to this signal never

mode of the corresponding I-PDU.

TRIGGERED\_ON\_CHANGE\_- WITHOUT\_REPETITION

write access to this signal can trigger the transmission of the corresponding I-PDU

just once without a repetition.

TRIGGERED\_WITHOUT\_REPETITION Depending on the transmission mode, a

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

consistently on sender and on receiver side.

Range: 0..63 for CAN and LIN,

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Reference to an I-PDU of a Signal Gateway source or destination

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

0..511 for CAN FD, 0..2031 for FlexRay, 0..4294967295 for TP.

If this attribute is omitted then there is no update-bit. This setting must be

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration Class* 

*Value Configurati-*

*Scope / Depen-*

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Multiplicity* 1

*Scope / Dependency* 

*Included Containers* 

*Post-Build Variant Value* true

*SWS Item* **ECUC\_Com\_00550 :**  *Name* ComGwIPduRef

*Parent Container* ComGwDestinationDescription

*Type* Reference to [ ComIPdu ]

description.

scope: local

*SWS Item* **ECUC\_Com\_00257 :**  *Name* ComUpdateBitPosition

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*Parent Container* ComGwDestinationDescription

*Description* Bit position of update-bit inside I-PDU.

*on Class*

*dency* 

*Class* 

197 of 220 Document ID 15: AUTOSAR\_SWS\_COM

This container contains the configuration parameters of the

Note: On sender side the container is used to specify the

AUTOSAR COM module's Filters.

<span id="page-197-2"></span>respectively with a reference to a ComSignal or a ComGroupSignal.

transmission mode conditions.

*Description* This container allows specifying a gateway source or destination

*Description* Reference to an object of a gateway relation. Either to a ComSignal or a

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

Contains the configuration parameters of the Com user modules.

198 of 220 Document ID 15: AUTOSAR\_SWS\_COM

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Container Name Multiplicity Scope / Dependency* 

*Parent Container* ComGwDestination, ComGwSource

ComGroupSignal.

*Type* Choice reference to [ ComGroupSignal , ComSignal ]

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

ComFilter 0..1

<span id="page-197-0"></span>**10.1.24 ComGwSignal**

*Configuration Parameters* 

*Multiplicity* 1

*Scope / Dependency* 

*Description* 

*Class* 

*No Included Containers* 

*Post-Build Variant Value* true

<span id="page-197-1"></span>**10.1.25 ComUserModule**

*Post-Build Variant Multiplicity* false *Multiplicity Configuration* 

*Configuration Parameters* 

*SWS Item* **ECUC\_Com\_10031 :**  *Container Name* ComUserModule *Parent Container* ComConfig

*SWS Item* **ECUC\_Com\_10029 :**  *Name* ComUserModuleCnfRef *Parent Container* ComUserModule

**Tags:**

**Tags:**

atp.Status=draft

*Description* Reference to the Com user module configuration.

atp.Status=draft

*SWS Item* **ECUC\_Com\_00551 :** 

*SWS Item* **ECUC\_Com\_00547 :**  *Name* ComGwSignalRef *Parent Container* ComGwSignal

*Container Name* ComGwSignal

199 of 220 Document ID 15: AUTOSAR\_SWS\_COM

*Description* Contains the configuration parameters of the Com user module.

*Multiplicity* 1

*Post-Build Variant Multiplicity* false *Post-Build Variant Value* false

*No Included Containers* 

*EcucDestinationUriDefSet* 

*EcucDestinationUriDef* 

*Destination Uri Definition* 

*destinationUri Nesting-*

*Configuration Parameters* 

*Included Containers* 

*Scope / Dependency* scope: ECU

<span id="page-198-0"></span>**10.1.26 ComUserUriDefSet**

*Included EcucDestinationUriDefs Name Description* 

*Name* ComUser

ComUserModuleCnf 0..1

<span id="page-198-1"></span>**10.1.27 ComUserModuleCnf**

*Destination Uri Definition* ComUser

*SWS Item* **ECUC\_Com\_10030 :**  *Container Name* ComUserModuleCnf

*SWS Item* **ECUC\_Com\_10039 :** 

*SWS Item* **ECUC\_Com\_10040 :** 

*Set* ComUserUriDefSet

*Constract* vertexOfTargetContainer

*Container Name Multiplicity Scope / Dependency* 

*Name ComUserUriDefSet*

*Type* Reference to destinationUri [ ComUser ]

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* Defines the set of DestinationUriDefs for the Com module.

relevant settings.

relevant settings.

*Parent Container* RteComUser, SwCluCComProxyBaseSocket

**Tags:**

*ComUser* Defines the configuration container content of the Com user modules

*Description* Defines the configuration container content of the Com user modules

module. **Tags:**

atp.Status=draft

Contains the configuration parameters of the Com user

This container defines a Com callback function for signals and

Contains the configuration parameters of a signal inside a

Please note that it is valid to define ComUserSignal without

Contains the configuration parameters of a signal group inside

Please note that it is valid to define ComUserSignalGroup

Contains the configuration parameters of a signal inside a Com user

Please note that it is valid to define ComUserSignal without any callback

200 of 220 Document ID 15: AUTOSAR\_SWS\_COM

atp.Status=draft

*Description* Defines the header file where the Com user provides the function declarations for configured callbacks.

signal groups.

atp.Status=draft

atp.Status=draft

atp.Status=draft

Com user module.

any callback function.

a Com user module.

without any callback function.

**Tags:**

**Tags:**

**Tags:**

*Post-Build Variant Multiplicity* false

*Configuration Parameters* 

*Multiplicity* 0..1

ComUserCallback 0..\*

ComUserSignal 0..\*

ComUserSignalGroup 0..\*

<span id="page-199-0"></span>**10.1.28 ComUserSignal**

*Post-Build Variant Multiplicity* true

*Configuration Parameters* 

*Description* 

*SWS Item* **ECUC\_Com\_10028 :**  *Container Name* ComUserSignal *Parent Container* ComUserModuleCnf

module.

function. **Tags:**

atp.Status=draft

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false *Scope / Dependency* scope: local

*Included Containers* 

*SWS Item* **ECUC\_Com\_10032 :**  *Name* ComUserHeaderInclude *Parent Container* ComUserModuleCnf

*Type* EcucStringParamDef

**Tags:**

*Container Name Multiplicity Scope / Dependency* 

atp.Status=draft

201 of 220 Document ID 15: AUTOSAR\_SWS\_COM

*Description* Reference to the ISignalToIPduMapping that contains a reference to the

ComUserGroupSignal) represents.

ISignal (System Template) which this ComUserSignal (or

*SWS Item* **ECUC\_Com\_10033 :**  *Name* ComUserCbkHandleId *Parent Container* ComUserSignal

*SWS Item* **ECUC\_Com\_10035 :**  *Name* ComUserCallbackRef *Parent Container* ComUserSignal

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Scope / Dependency* scope: ECU

*Multiplicity* 0..\*

*Multiplicity* 0..1

*Scope / Dependency* scope: ECU

<span id="page-200-0"></span>**10.1.29 ComUserSignalGroup**

*SWS Item* **ECUC\_Com\_10027 :**  *Container Name* ComUserSignalGroup *Parent Container* ComUserModuleCnf

*Post-Build Variant Multiplicity* true *Post-Build Variant Value* true

*No Included Containers* 

*Scope / Dependency* scope: ECU

*Parent Container* ComUserSignal

*SWS Item* **ECUC\_Com\_10025 :** 

*Post-Build Variant Multiplicity* true *Post-Build Variant Value* true

*Range* 0 .. 65535

**Tags:**

**Tags:**

*Type* Reference to [ ComUserCallback ]

atp.Status=draft

*Name* ComUserSystemTemplateSystemSignalRef

atp.Status=draft

*Type* Foreign reference to [ I-SIGNAL-TO-I-PDU-MAPPING ]

**Tags:**

atp.Status=draft

*Description* The numerical value used as the Com user callback handle Id.

*Description* Reference(s) to all callback(s) of this signal or signal group.

ComUserCbkHandleId parameter respectively.

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

This ID identifies signals and signal groups in the COM callbacks using

Contains the configuration parameters of a signal group inside a Com user

Please note that it is valid to define ComUserSignalGroup without any

This ID identifies signals and signal groups in the COM callbacks using

202 of 220 Document ID 15: AUTOSAR\_SWS\_COM

*Description* Reference to the ISignalToIPduMapping that contains a reference to the

ISignalGroup (SystemTemplate) which this ComUserSignalGroup

*Description* 

*Post-Build Variant Multiplicity* true

*Configuration Parameters* 

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Scope / Dependency* scope: ECU

*Multiplicity* 0..\*

*Multiplicity* 0..1

*Scope / Dependency* scope: ECU

*Post-Build Variant Multiplicity* true *Post-Build Variant Value* true

*No Included Containers* 

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_Com\_10026 :** 

*Parent Container* ComUserSignalGroup

*Post-Build Variant Multiplicity* true *Post-Build Variant Value* true

*Range* 0 .. 65535

module.

**Tags:**

**Tags:**

**Tags:**

*Type* Reference to [ ComUserCallback ]

atp.Status=draft

*Name* ComUserSystemTemplateSignalGroupRef

represents. **Tags:**

atp.Status=draft

*Type* Foreign reference to [ I-SIGNAL-TO-I-PDU-MAPPING ]

atp.Status=draft

*SWS Item* **ECUC\_Com\_10033 :**  *Name* ComUserCbkHandleId *Parent Container* ComUserSignalGroup

*SWS Item* **ECUC\_Com\_10035 :**  *Name* ComUserCallbackRef *Parent Container* ComUserSignalGroup

callback function.

atp.Status=draft

*Description* The numerical value used as the Com user callback handle Id.

*Description* Reference(s) to all callback(s) of this signal or signal group.

ComUserCbkHandleId parameter respectively.

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

This container defines a Com callback function for signals and signal

203 of 220 Document ID 15: AUTOSAR\_SWS\_COM

*Range* COM\_RX\_ACK Com\_CbkRxAck callback which is called

immediately after the message has been stored in the receiving message object. This type of callback represents a

reception of an invalid signal or signal group

immediately after a message reception error

This type of callback represents a

ComInvalidNotification.

ComNotification.

atp.Status=draft

atp.Status=draft

respectively.

**Tags:**

COM\_RX\_INV Com\_CbkInv callback which is called after

**Tags:**

COM\_RX\_TOUT Com\_CbkRxTOut callback which is called

<span id="page-202-0"></span>**10.1.30 ComUserCallback**

*Description* 

*Post-Build Variant Multiplicity* true

*Configuration Parameters* 

*Multiplicity* 1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Scope / Dependency* scope: ECU

*Multiplicity* 1

*SWS Item* **ECUC\_Com\_10038 :**  *Container Name* ComUserCallback *Parent Container* ComUserModuleCnf

*SWS Item* **ECUC\_Com\_10036 :**  *Name* ComUserCallbackName *Parent Container* ComUserCallback

*Type* EcucFunctionNameDef

*SWS Item* **ECUC\_Com\_10034 :**  *Name* ComUserCallbackType *Parent Container* ComUserCallback

*Description* The type of the Com callback **Tags:**

*Type* EcucEnumerationParamDef

atp.Status=draft

groups. **Tags:**

atp.Status=draft

*Description* The name of the callback function to be called.

atp.Status=draft

**Tags:**

has been detected by the deadline monitoring

immediately after successful transmission of

case the transmission is not possible because the corresponding I-PDU group is stopped.

immediately after a message transmission error has been detected by the deadline

This type of callback represents a

the I-PDU containing the message. This type of callback represents a

This type of callback represents a

This type of callback represents a

ComTimeoutNotification.

mechanism.

atp.Status=draft

ComNotification.

atp.Status=draft

atp.Status=draft

atp.Status=draft

ComErrorNotification.

monitoring mechanism.

ComTimeoutNotification.

**Tags:**

**Tags:**

COM\_TX\_ERR Com\_CbkTxErr callback which is called in

**Tags:**

COM\_TX\_TOUT Com\_CbkTxTOut callback which is called

**Tags:**

*Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Scope / Depen-*

*No Included Containers* 

<span id="page-203-1"></span>**10.2.1 General Rules**

⌋ (SRS\_Com\_02067)

same value:

<span id="page-203-0"></span>**10.2Configuration Rules**

shortName of a ComSignal

shortName of a ComIPdu

 shortName of a ComSignalGroup shortName of a ComGroupSignal

shortName of a ComIPduGroup

scope: ECU

*dency* 

COM\_TX\_ACK Com\_CbkTxAck callback which is called

204 of 220 Document ID 15: AUTOSAR\_SWS\_COM

**[SWS\_Com\_00401]** ⌈It is illegal for any two of the following parameters to have the

205 of 220 Document ID 15: AUTOSAR\_SWS\_COM

**[SWS\_Com\_00732]** ⌈It is illegal for any of the ComUserCallbackName parameters in all ComUserCallback containers to have the same value as any of the following five

**[SWS\_Com\_00402]** ⌈It is illegal for any of the following parameters not to be formu-

More than one signal can be packed into an I-PDU as long as the following packing

**[SWS\_Com\_00102]** ⌈ComSignal/ ComGroupSignal are not allowed to overlap each

It is explicitly allowed that a ComSignal/ ComGroupSignal may have the size 0, see

A signal of size 0 never overlaps other signals. Therefore, it can be configured to an arbitrary position within the I-PDU. The position of a zero sized signal is only relevant

**[SWS\_Com\_00105]** ⌈ComSignal/ ComGroupSignal of ComSignalType UINT8\_N and UINT8\_DYN shall be byte aligned (ComBitPosition is a multiple of 8).⌋

**[SWS\_Com\_00443]** ⌈A ComSignal/ ComGroupSignal of type uint8[n] shall always be

**[SWS\_Com\_00553]** ⌈A ComSignal/ ComGroupSignal of type uint8[n] shall be con-

<span id="page-204-1"></span>**[SWS\_Com\_00754]** ⌈A dynamic length I-PDU shall contain at most one dynamic

mapped to an n-bytes sized ComSignal/ ComGroupSignal.⌋ (SRS\_Com\_02067)

figured to have OPAQUE endianness.⌋ (SRS\_Com\_02067)

length signal.⌋ (SRS\_Com\_02091, SRS\_Com\_02092)

parameters

⌋ (SRS\_Com\_02067)

<span id="page-204-0"></span>⌋ (SRS\_Com\_02067)

rules are fulfilled:

Com\_<shortName of a ComSignal>

Com\_<shortName of a ComIPdu>

 shortName of a ComSignalGroup shortName of a ComGroupSignal

shortName of a ComIPduGroup

lated according to C's identifier rules: shortName of a ComSignal

shortName of a ComIPdu

ComUserCallbackName

**10.2.2 Signal Configuration**

other.⌋ (SRS\_Com\_02067)

in case receiving an I-PDU partially.

[ECUC\\_Com\\_00158.](#page-161-1)

(SRS\_Com\_02067)

 Com\_<shortName of a ComSignalGroup> Com\_<shortName of a ComGroupSignal>

Com\_<shortName of a ComIPduGroup>

206 of 220 Document ID 15: AUTOSAR\_SWS\_COM

**[SWS\_Com\_00465]** ⌈Every ComTxModeTrue or ComTxModeFalse that is a potential result of the configured/ calculated TMS must be configured. Within the ComTxIPdu, at least one of the containers ComTxModeTrue or ComTxModeFalse has to be in-

<span id="page-205-3"></span>**[SWS\_Com\_00755]** ⌈The dynamic length signal shall be placed last in a dynamic

<span id="page-205-4"></span>**[SWS\_Com\_00756]** ⌈The ComSignalLength parameter shall be configured to the maximum size/ length for dynamic length signals.⌋ (SRS\_Com\_02091,

<span id="page-205-5"></span>**[SWS\_Com\_00310]** ⌈For I-PDUs with transmission mode *DIRECT* or *MIXED* with ComTxModeNumberOfRepetitions greater or equal 1 no update-bit (ComUpdateBit-

<span id="page-205-2"></span>**[SWS\_Com\_00785]** ⌈The ComBitSize of a (group) signal shall not extend past the

For example, the ComBitSize of a signal with ComSignalType UINT8 shall not ex-

**[SWS\_Com\_00790]** ⌈The configured string of ComSignalInitValues/ ComSignalData-InvalidValue shall be interpreted according to the definitions of [\[22\]](#page-13-6) for the boolean

**[SWS\_Com\_00859]** ⌈In case a ComSignalDataInvalidValue is configured for a ComSignal that is included in a ComIPdu with ComIPduDirection *RECEIVE*, the ComDataInvalidAction shall also be configured for this ComSignal.⌋

**[SWS\_Com\_00365]** ⌈It shall not be allowed to configure signal groups for routing with data type differences between receive and transmit signal group. A sub-setting of signal groups (as defined in [SWS\\_Com\\_00735\)](#page-70-2) shall be supported.⌋

How the signals of signal groups are placed within an I-PDU is not restricted. It is allowed to define interlaced signal groups, or to place other signals within the wholes

**[SWS\_Com\_00860]** ⌈In case a ComSignalDataInvalidValue is configured for at least one ComGroupSignal of a ComSignalGroup that is included in a ComIPdu with ComIPduDirection *RECEIVE*, the ComDataInvalidAction shall also be configured for

<span id="page-205-1"></span>this ComSignalGroup.⌋ (SRS\_Com\_02079, SRS\_Com\_02087)

**10.2.4 Transmission Mode Configuration**

cluded.⌋ (SRS\_Com\_02067)

Position) shall be configured.⌋(SRS\_Com\_02067, SRS\_Com\_02030)

size of its configured ComSignalType.⌋ (SRS\_Com\_02067)

and all numerical types.⌋ (SRS\_Com\_02067)

<span id="page-205-0"></span>(SRS\_Com\_02079, SRS\_Com\_02087)

**10.2.3 Signal Group Configuration**

(SRS\_Com\_02067)

of a signal group.

length I-PDU.⌋ (SRS\_Com\_02091, SRS\_Com\_02093)

SRS\_Com\_02097)

ceed 8 bits.

207 of 220 Document ID 15: AUTOSAR\_SWS\_COM

<span id="page-206-0"></span>**10.2.5 Signal Gateway Configuration**

shall not differ.⌋ (SRS\_Com\_02067)

<span id="page-206-1"></span>depends on the use-case.

**10.2.6 Filter Configuration**

<span id="page-206-2"></span>**10.2.7 Post Build Configuration**

<span id="page-206-4"></span>**10.2.9 Meta Data Configuration**

**10.2.10 I-PDU Group Configuration**

have the same ComIPduDirection.⌋ (SRS\_Com\_00218)

**10.2.8 Dynamic Length I-PDU Configuration**

<span id="page-206-3"></span>SRS\_GTW\_06002)

<span id="page-206-5"></span>PDU.⌋()

ComIPduDirection.

**[SWS\_Com\_00384]** ⌈The ComBitSize of a received and to be routed ComSignal

<span id="page-206-7"></span>**[SWS\_Com\_00598]** ⌈A signal or signal group contained in an I-PDU with ComIPdu-Type configured as TP shall not be configured as source or destination within the

Additionally to reception deadline monitoring of a ComSignal, to be routed by the Signal Gateway, it is possible to configure update-bits via ComUpdateBitPosition, for the transmit signal. In this case, the receiving node can detect if the sender has really updated the signal or it is just repeated by the Signal Gateway. If this is necessary

**[SWS\_Com\_00535]** ⌈For the ComFilterAlgorithm *ONE\_EVERY\_N*, the ComFilterOffset shall be configured to a value lesser than ComFilterPeriod.⌋ (SRS\_Com\_02067)

**[SWS\_Com\_00373]** ⌈The post-build time configuration part (post-compile and postlink time) can only be updated when it is not in use.⌋ (SRS\_Com\_02067,

Since the FlexRay Interface only supports even values for the I-PDU length, it is not recommended to configure dynamic length I-PDU to be sent via FrIf. Instead, the FlexRay TP module should be used to transport dynamic length I-PDUs via FlexRay.

**[SWS\_Com\_00891]** ⌈The number of ComMetaDataDefaultItem containers of a ComTxIPdu shall match the globally configured number of MetaDataItems of this I-

<span id="page-206-6"></span>**[SWS\_Com\_00871]** ⌈All I-PDUs that are contained within one I-PDU group shall

Since the nesting of I-PDU groups is only conceptual (see Chapter 7.3.5.1), the above requirements restricts also all nested I-PDU groups to have the same

ComGwMapping configuration container.⌋ (SRS\_GTW\_06055)

208 of 220 Document ID 15: AUTOSAR\_SWS\_COM

<span id="page-207-0"></span>**10.2.11 Configuration of Com Users**

tion values.

the same signal or signal group.

matching pair of:

Reference) to generically link Com to its users in the model.

and signal group callbacks (compare to chapter [8.4\)](#page-106-0) it provides.

cluding its sub-containers) as part of its configuration.

pointing to the identical ISignalToIPduMapping.

tions via upstream template information.

suited better to the Com user's requirements.

menting inter ECU communication.

To support Com's most prominent users, the RTE and the SwCluC Com Proxy but also additional users, not known yet, Com uses Uri References (see [\[14\],](#page-12-10) section Uri

To ensure, that a Com user's configuration is compatible to the Com and vice versa,

For a Com user this means, that it must have a ComUserModuleCnf container (in-

Each Com user gets registered once with a ComUserModule.ComUserModuleCnfRef reference being part of the Com modules configura-

The ComUserModuleCnf container holds the configuration of the signals and signal groups, which are produced- and consumed by the Com user as well as the signal-

Those signal and signal group callbacks are generic for each Com user and the signal / signal group for which the notification applies gets differentiated by the Com

With this means each user can be notified on a set of signal and signal groups with user specific handle id values. Those handle id values can be directly used to index Com user specific data structures in its implementation when the notification occurs. Please note that for the RX case the Com module can notify multiple Com users for

The matching between ComUserSignal / ComUserSignalGroup containers and the related ComSignal / ComSignalGroup containers is done indirectly via the

ComUserSystemTemplateSystemSignalRef <-> ComSystemTemplateSystemSignalRef ComUserSystemTemplateSignalGroupRef <-> ComSystemTemplateSignalGroupRef

This way of configuration avoids circular dependencies between a Com configuration and a Com user configuration. Both sides can independently derive their configura-

Please note that RTE already uses a similar approach based on ComSystemTemplateSystemSignalRef / ComSystemTemplateSignalGroupRef to identify the according ComSignal / ComSignalGroup container for dataElements imple-

A Com user may span over one or multiple ECUC partitions. How this is achieved by the Com user is implementation specific. There are two different architecture patterns, which the Com user can implement. It is Com user dependent, which one is

Even if the concept of Com user provides a lot of flexibility to support access by mul-

In general, multiple writers can cause race conditions if the writers are not coordinated. In addition, the required sequence of Com\_SendSignal (of group signals) and

tiple users including their notifications some limitations need to be considered.

user callback handle Id value defined by the parameter ComUserCbkHandleId.

the required parameters and containers are defined by the ComUserUriDefSet.

209 of 220 Document ID 15: AUTOSAR\_SWS\_COM

**Figure 11 A partition unspecific Com user and its interaction with partition specific Com instances**

Com\_SendSignalGroup calls cause the risk of data inconsistency in case of preemp-

Since such a coordination is hardly to achieve in different Software Clusters, the fol-

**[SWS\_Com\_00892] DRAFT** ⌈Sent signals or signal groups shall be owned by a single Software Cluster only and consequently either by Com users of RTE, or SwCluC,

Nevertheless, reading a signal or signal group by several Com Users in the same or

In this architecture pattern, the Com user module provides dedicated instances for every configured partition, on which Com API or Callback invocation shall take place. As precondition, the Com must provide multiple main functions, that are bound to the relevant partitions. The Com user's callbacks get called in the context of only one partition. Identification of the current partition context hence can be done with a sim-

**Figure 10 Partition specific Com users and their interaction with partition specific Com instances**

tion by multiple writers

lowing restriction apply:

or one CDD.⌋ (SRS\_Com\_02114)

different Software Clusters is possible.

**10.2.11.1 ECUC Partition specific Com user**

ple "callback function -> partition" lookup table.

**10.2.11.2 ECUC Partition unspecific Com user**

210 of 220 Document ID 15: AUTOSAR\_SWS\_COM

In this architecture pattern, the com user is partition unspecific and needs to provide a reentrant implementation of its callbacks for different signals and signal groups on different ECUC partitions. The Com user needs to provide one common set of

A Com user has one or several SwCluCComBaseSockets [\[24\].](#page-13-4) A Base Socket is required for each partition, in which the Com user either requires access to the Com APIs for ComSignal/ComSignalGroup transmission/reception or provides signal- and

A Base Socket binds the Com callbacks- and a set of ComSignals/ComSignalGroups of the Com in the host SWCL to a EcucPartition. This means, that the Com in the host SWCL invokes the callbacks in the context of this EcucPartition and provides

 The Com IPdus that contain the ComSignals/ComSignalGroups of a Base Socket shall be assigned to a Com main function on the same EcucPartition as configured for the Base Socket. Details on the EcucPartition mapping in

 The system shall provide the required ECUC partitions in the applicative and the host SWCL. This is a requirement which must be considered during sys-

o The Com user is partition unspecifc and provide a common instance,

o The Com user is partition specific and provides dedicated instances for

callbacks, that gets called in the context of multiple partitions.

the ComSignals/ComSignalGroups only in this EcucPartition.

Com is described in ECUC\_Com\_10012, chapter [7.13](#page-77-0)

The Com user shall be either of the following variants:

the configured EcuCPartitions

which APIs can be called on multiple partitions

This requires the following preconditions to be fulfilled:

**10.2.11.3 Relation to SwCluC Com Proxy**

signal group callbacks.

tem design

211 of 220 Document ID 15: AUTOSAR\_SWS\_COM

<span id="page-210-0"></span>**11 Not Applicable Requirements**

SRS\_BSW\_00341, SRS\_BSW\_00334)

**[SWS\_Com\_00999]** ⌈These requirements are not applicable to this specification.⌋ (SRS\_BSW\_00171, SRS\_BSW\_00170, SRS\_BSW\_00383, SRS\_BSW\_00375, SRS\_BSW\_00416, SRS\_BSW\_00437, SRS\_BSW\_00168, SRS\_BSW\_00423, SRS\_BSW\_00424, SRS\_BSW\_00426, SRS\_BSW\_00427, SRS\_BSW\_00428, SRS\_BSW\_00429, SRS\_BSW\_00433, SRS\_BSW\_00417, SRS\_BSW\_00409, SRS\_BSW\_00386, SRS\_BSW\_00161, SRS\_BSW\_00162, SRS\_BSW\_00005, SRS\_BSW\_00164, SRS\_BSW\_00325, SRS\_BSW\_00413, SRS\_BSW\_00347, SRS\_BSW\_00307, SRS\_BSW\_00410, SRS\_BSW\_00314, SRS\_BSW\_00353, SRS\_BSW\_00361, SRS\_BSW\_00302, SRS\_BSW\_00328, SRS\_BSW\_00006, SRS\_BSW\_00378, SRS\_BSW\_00306, SRS\_BSW\_00308, SRS\_BSW\_00309, SRS\_BSW\_00009, SRS\_BSW\_00010, SRS\_BSW\_00333, SRS\_BSW\_00321,

212 of 220 Document ID 15: AUTOSAR\_SWS\_COM

(TRIGGERED has no influence)

t c

t

**Figure 12: Use case 1, TM periodic (without TMS switch, see Chapter [7.3.3.2\)](#page-37-0)**

*ComTransferProperty* PENDING or TRIGGERED

t c

*ComFilterAlgorithm* ALWAYS

This appendix contains use cases with different transmission modes and the necessary configuration for these. [Table 9](#page-211-1) shows the notation of the use case diagrams.

t<sup>r</sup> minimum SW reaction time of COM-Layer due to internal main cycle time

a…w for specific values / value ranges, defined by the user, with

potential but skipped request from COM-Layer to PDU Router (e.g. because of a

new send request by the RTE or delayed due to minimum delay time)

without switching of the TMS (see [7.3.3.2\)](#page-37-0) from *true* to *false* or vice versa

1 to TM 2); one TM is named before the "+" and one behind in the description

t c

dt minimum delay time: minimum distance between two requests to PDU Router

<span id="page-211-1"></span>with TMS switch with switching of the TMS (see [7.3.3.2\)](#page-37-0) from *true* to *false* or vice versa (from TM

**Table 9: Legend for use case diagrams.**

**Use case 1** shows an I-PDU that is sent out cyclically with a cycle time tc. This I-PDU consists of signals that all have the ComTransferProperty *PENDING*. It is configured

x stands for an arbitrary value/ value range,

a <> b, *range a* is disjoint from *range b*. request from RTE to the COM-Layer

request from COM-Layer to PDU Router

that the transmission takes place when the TMS evaluates to true.

v=x v=x v=x

t c

<span id="page-211-0"></span>**12 Appendix A**

*Notation Description* tc, tc1, tc2 cycle times

V Value:

without TMS switch

*ComSignal*

*ComFilter*

t c

t<sup>d</sup> cycle time of N-Times sent signals

213 of 220 Document ID 15: AUTOSAR\_SWS\_COM

*ComIPdu*

*ComTxIPdu*

*ComTxModeTrue*

TMS evaluates to false.

SWS\_Com\_00255.

*ComIPduDirection* SEND

*ComTxModeTimePeriod* tc

*ComMinimumDelayTime* 0 or omitted

*ComTxModeMode* PERIODIC

**Table 10: Relevant I-PDU transmission configuration for use case 1**

Because of the configuration of the parameter ComFilterAlgorithm *ALWAYS* of the ComFilter, there is no need to configure a transmission mode for the case that the

It does not make any difference in the behavior whether the ComFilterAlgorithm parameter of the ComFilter is set for all the signals within the I-PDU to *ALWAYS* or if the ComFilter is not defined (does not contribute to the evaluation of the TMS), see

214 of 220 Document ID 15: AUTOSAR\_SWS\_COM

**Table 11: Relevant I-PDU transmission configuration for use case 2**

If there is a new send request by the RTE before the ongoing repetition cycle is completed, the new repetition cycle is started and the rest of the last one is discarded.

**Use case 2** shows an I-PDU which is sent out three times whenever a value is given by the upper (Com\_SendSignal or Com\_SendSignalGroup). The time between two transmissions is td. This I-PDU consists of signals, which all have the ComTransfer-Property *TRIGGERED*. It is configured that the transmission takes place when the

**Figure 13: Use case 2, TM DIRECT (N-Times) here n = 2 (without TMS switch)**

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

215 of 220 Document ID 15: AUTOSAR\_SWS\_COM

**Table 12: Relevant I-PDU transmission configuration for use case 3**

The TMS switch caused by the new value v = b, starts a new cycle within the next main function and the new value is sent out. Nevertheless, the minimum delay time dt has to be taken into account, since ComEnableMDTForCyclicTransmission is set

For the parameter ComFilterAlgorithm, the following filters defined in [\[17\]](#page-13-2) can be

**Use case 3** shows an I-PDU which is send out cyclically with a cycle time tc1 if value v = a (TMS evaluates to true) and with a cycle time tc2 if value v = b (TMS evaluates to false). The I-PDU consists of signals, which all have the ComTransferProperty

**Figure 14: Use case 3, TM periodic + periodic (with TMS switch)**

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

216 of 220 Document ID 15: AUTOSAR\_SWS\_COM

**Table 13: Relevant I-PDU transmission configuration for use case 4**

**Use case 4** shows an I-PDU which is send out cyclically with a cycle time t<sup>c</sup> if value v = a (TMS evaluates to true) and if value v = b (TMS evaluates to false) it is sent out three times whenever the value is given by the RTE. The time between two transmissions is td. The I-PDU consists of signals that all have the ComTransferProperty

**Figure 15: Use case 4 scenario a, TM periodic +** *DIRECT***/N-Times, here n = 2 (with TMS switch)**

**Figure 16: Use case 4 scenario b, TM periodic +** *DIRECT***/N-Times, here n = 2 (with TMS switch)**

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

217 of 220 Document ID 15: AUTOSAR\_SWS\_COM

**Figure 18: Use case 5 scenario b, TM** *MIXED***, here n = 2 (without TMS switch)**

*ComEnableMDTForCyclicTransmission* true

*ComIPduDirection* SEND

*ComTransferProperty* TRIGGERED

*ComFilterAlgorithm* ALWAYS

*ComTxModeMode* MIXED *ComTxModeTimePeriod* t<sup>c</sup>

After the switch from ComTxModeMode *DIRECT* to *PERIODIC* the cycle is started within the next main function and the new value a is sent out with respect to ComMin-

**Use case 5** shows an I-PDU which is send out cyclically with a cycle time tc and if the value (the same or a new one) is given by the RTE it is also sent out directly three times. The time between two of these three transmissions is always td. The I-PDU

**Figure 17: Use case 5 scenario a, TM** *MIXED***, here n = 2 (without TMS switch)**

consists of signals that all have the ComTransferProperty *TRIGGERED*.

imumDelayTime dt.

*ComGeneral*

*ComSignal*

*ComIPdu*

*ComFilter*

*ComTxModeTrue*

218 of 220 Document ID 15: AUTOSAR\_SWS\_COM

*ComTxModeNumberOfRepetitions* 2 *ComTxModeRepetitionPeriod* t<sup>d</sup>

**Table 14: Relevant I-PDU transmission configuration for use case 5**

If the next transmission caused by the periodic part of the ComTxModeMode *MIXED* should take place within the timeout dt (ComMinimumDelayTime) after a transmission of the *DIRECT* (N-Times) part, this sent out is delayed until the minimum delay time is elapsed. However, after that the next period of the periodic part is shortened so that there is only an intermediate phase shift of the periodic part but no continuous

**Use case 6** shows an I-PDU which is send out cyclically with a cycle time tc2 if value v = b (TMS evaluates to false). If value v = a (TMS evaluates to true) it is sent out cyclically with a cycle time tc1 and whenever the value v = a is given by the RTE it is also sent out directly three times. The time between two of these three transmissions is always td. The I-PDU consists of signals that all have the ComTransferProperty

**Figure 19: Use Case 6, TM** *MIXED***, here n= 2 + periodic (with TMS switch)**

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

219 of 220 Document ID 15: AUTOSAR\_SWS\_COM

**Figure 21: Use case 7 scenario b, TM** *MIXED***, here n = 1 (without TMS switch)**

**Table 15: Relevant I-PDU transmission configuration for use case 6**

A usage of this in practice is for example the signal of the button that controls the window-lift motor. If the button is not pressed, there is a long cycle time tc1 with this information. If it is pressed this information is distributed with a short cycle time tc2. If the button is released again, starting with the next main function this information is

**Use case 7** is similar to use case 5 but with ComEnableMDTForCyclicTransmission

**Figure 20: Use case 7 scenario a, TM** *MIXED***, here n = 1 (without TMS switch)**

distributed three times with t<sup>d</sup> and after that, again the long cycle time is used.

disabled and ComTxModeNumberOfRepetitions set to one.

220 of 220 Document ID 15: AUTOSAR\_SWS\_COM

**Figure 22: Use case 7 scenario c, TM** *MIXED***, here n = 1 (without TMS switch)**

**Table 16: Relevant I-PDU transmission configuration for use case 7**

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