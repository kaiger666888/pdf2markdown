**Document Title** Requirements on SOME/IP

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published **Part of AUTOSAR Standard** Foundation **Part of Standard Release** R23-11

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

5

1 of 27 Document ID 800: AUTOSAR\_FO\_RS\_SOMEIPProtocol

**Document Identification No** 800

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2019-03-29 1.5.1

2018-10-31 1.5.0

2018-03-29 1.4.0

2017-12-08 1.3.0

Protocol

**Document Change History**

• No content changes

• No content changes

• No content changes

• No content changes

• No content changes

• No content changes

• No content changes

• No content changes

• No content changes

published

• Changed Document Status from Final to

• Enhanced formal quality of requirements

• Added requirement for Serialization of Structured Datatypes and Arguments with Identifier and optional members

and requirements tracing

• Initial release

4

2 of 27 Document ID 800: AUTOSAR\_FO\_RS\_SOMEIPProtocol

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2017-10-27 1.2.0

2017-03-31 1.1.0

2016-11-30 1.0.0

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 27 Document ID 800: AUTOSAR\_FO\_RS\_SOMEIPProtocol

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Scope of this document](#page-6-0) 7

[2 Acronyms and Abbreviations](#page-8-0) 9

[3 Requirements Tracing](#page-9-0) 10

[4 Requirements](#page-10-0) 11

[4.1 General](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [\[RS\\_SOMEIP\\_00002\] SOME/IP protocol shall provide service-based](#page-10-2)

[\[RS\\_SOMEIP\\_00041\] SOME/IP protocol shall provide support of multi-](#page-10-3)

[\[RS\\_SOMEIP\\_00003\] SOME/IP protocol shall provide support of multi-](#page-10-4)

[\[RS\\_SOMEIP\\_00004\] SOME/IP protocol shall support event communi-](#page-11-0)

[\[RS\\_SOMEIP\\_00005\] SOME/IP protocol shall support different strate-](#page-11-1)

[\[RS\\_SOMEIP\\_00042\] SOME/IP protocol shall support unicast and mul-](#page-11-2)

[\[RS\\_SOMEIP\\_00006\] SOME/IP protocol shall support uni-directional](#page-12-0)

[\[RS\\_SOMEIP\\_00007\] SOME/IP protocol shall support bi-directional](#page-12-1)

[\[RS\\_SOMEIP\\_00008\] SOME/IP protocol shall support error handling of](#page-13-0)

[\[RS\\_SOMEIP\\_00010\] SOME/IP protocol shall support different trans-](#page-13-2)

[\[RS\\_SOMEIP\\_00011\] SOME/IP protocol shall support messages of dif-](#page-14-0)

[\[RS\\_SOMEIP\\_00014\] SOME/IP protocol shall support handling of pro-](#page-14-2)

[\[RS\\_SOMEIP\\_00051\] SOME/IP protocol shall provide support for seg-](#page-15-0)

[4.2 Services](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [\[RS\\_SOMEIP\\_00019\] SOME/IP protocol shall identify services using](#page-15-2)

[\[RS\\_SOMEIP\\_00015\] SOME/IP protocol shall support multiple in-](#page-15-3)

[\[RS\\_SOMEIP\\_00016\] SOME/IP protocol shall support combining multi-](#page-16-0)

4 of 27 Document ID 800: AUTOSAR\_FO\_RS\_SOMEIPProtocol

[\[RS\\_SOMEIP\\_00009\] SOME/IP protocol shall support field communication1](#page-13-1)4

[\[RS\\_SOMEIP\\_00012\] SOME/IP protocol shall support session handling](#page-14-1) . 15

[communication](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 11

[ple versions of the protocol](#page-10-3) . . . . . . . . . . . . . . . . . . . . 11

[ple versions of a service interface](#page-10-4) . . . . . . . . . . . . . . . . 11

[cation](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12

[gies for event communication](#page-11-1) . . . . . . . . . . . . . . . . . . . 12

[ticast based event communication](#page-11-2) . . . . . . . . . . . . . . . . 12

[RPC communication](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . . 13

[RPC communication](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . 13

[RPC communication](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . 14

[port protocols underneath](#page-13-2) . . . . . . . . . . . . . . . . . . . . . 14

[ferent lengths](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15

[tocol errors on receiver side](#page-14-2) . . . . . . . . . . . . . . . . . . . 15

[mented transmission of large data](#page-15-0) . . . . . . . . . . . . . . . . 16

[unique identifiers](#page-15-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 16

[stances of a service](#page-15-3) . . . . . . . . . . . . . . . . . . . . . . . . 16

[ple RPC methods, events and fields in one service](#page-16-0) . . . . . . . 17

[1.1 Document Conventions](#page-7-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8

**Contents**

[\[RS\\_SOMEIP\\_00017\] SOME/IP protocol shall support grouping events](#page-16-1)

[\[RS\\_SOMEIP\\_00018\] SOME/IP protocol shall support grouping fields in](#page-17-0)

[\[RS\\_SOMEIP\\_00021\] SOME/IP protocol shall identify RPC methods of](#page-17-1)

[\[RS\\_SOMEIP\\_00022\] SOME/IP protocol shall identify events of services](#page-17-2)

[\[RS\\_SOMEIP\\_00023\] SOME/IP protocol shall identify event groups of](#page-18-0)

[\[RS\\_SOMEIP\\_00025\] SOME/IP protocol shall support the identification](#page-18-2)

[4.3 On Wire Representation](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [\[RS\\_SOMEIP\\_00027\] SOME/IP protocol shall define the header layout](#page-19-1)

[\[RS\\_SOMEIP\\_00028\] SOME/IP protocol shall specify the serialization](#page-19-2)

[\[RS\\_SOMEIP\\_00029\] SOME/IP protocol shall specify how data in the](#page-19-3)

[\[RS\\_SOMEIP\\_00026\] SOME/IP protocol shall define the endianness of](#page-20-0)

[\[RS\\_SOMEIP\\_00030\] SOME/IP protocol shall support transporting inte-](#page-20-1)

[\[RS\\_SOMEIP\\_00031\] SOME/IP protocol shall support transporting](#page-20-2)

[\[RS\\_SOMEIP\\_00032\] SOME/IP protocol shall support transporting float](#page-21-0)

[\[RS\\_SOMEIP\\_00033\] SOME/IP protocol shall support transporting](#page-21-1)

[\[RS\\_SOMEIP\\_00034\] SOME/IP protocol shall support transporting](#page-22-0)

[\[RS\\_SOMEIP\\_00035\] SOME/IP protocol shall support transporting one-](#page-22-1)

[\[RS\\_SOMEIP\\_00036\] SOME/IP protocol shall support transporting ar-](#page-22-2)

[\[RS\\_SOMEIP\\_00037\] SOME/IP protocol shall support transporting ar-](#page-23-0)

[\[RS\\_SOMEIP\\_00038\] SOME/IP protocol shall support transporting](#page-23-1)

[\[RS\\_SOMEIP\\_00039\] SOME/IP protocol shall support transporting](#page-23-2)

[\[RS\\_SOMEIP\\_00040\] SOME/IP protocol shall support providing the](#page-24-0)

[\[RS\\_SOMEIP\\_00050\] SOME/IP protocol shall support serialization of](#page-24-1)

5 of 27 Document ID 800: AUTOSAR\_FO\_RS\_SOMEIPProtocol

[\[RS\\_SOMEIP\\_00024\] SOME/IP protocol shall define reserved identifiers](#page-18-1) 19

[into eventgroups](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 17

[eventgroups](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18

[services using unique identifiers](#page-17-1) . . . . . . . . . . . . . . . . . 18

[using unique identifiers](#page-17-2) . . . . . . . . . . . . . . . . . . . . . . 18

[services using unique identifiers](#page-18-0) . . . . . . . . . . . . . . . . . 19

[of callers of an RPC using unique identifiers](#page-18-2) . . . . . . . . . . 19

[of messages](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20

[algorithm for data](#page-19-2) . . . . . . . . . . . . . . . . . . . . . . . . . 20

[payload are aligned](#page-19-3) . . . . . . . . . . . . . . . . . . . . . . . . 20

[header and payload](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . 21

[ger data types](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 21

[boolean data type](#page-20-2) . . . . . . . . . . . . . . . . . . . . . . . . . 21

[data types](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22

[structured data types](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . . 22

[union data types](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 23

[dimensional and multi-dimensional array data types](#page-22-1) . . . . . . 23

[ray data types with a fixed length](#page-22-2) . . . . . . . . . . . . . . . . . 23

[ray data types with flexible length](#page-23-0) . . . . . . . . . . . . . . . . . 24

[string types with a fixed length](#page-23-1) . . . . . . . . . . . . . . . . . . 24

[string data types with flexible length](#page-23-2) . . . . . . . . . . . . . . . 24

[length of a serialized data element in the payload](#page-24-0) . . . . . . . 25

[extensible data structs](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . . 25

[5 References](#page-25-0) 26

[A Change history of AUTOSAR traceable items](#page-26-0) 27

6 of 27 Document ID 800: AUTOSAR\_FO\_RS\_SOMEIPProtocol

[lease R23-11](#page-26-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [A.1.1 Added Requirements in R23-11](#page-26-2) . . . . . . . . . . . . . . . . . 27 [A.1.2 Changed Requirements in R23-11](#page-26-3) . . . . . . . . . . . . . . . . 27 [A.1.3 Deleted Requirements in R23-11](#page-26-4) . . . . . . . . . . . . . . . . . 27

[A.1 Traceable item history of this document according to AUTOSAR Re-](#page-26-1)

<span id="page-6-0"></span>**1 Scope of this document**

based communication.

ble

This document specifies the requirements of the **Scalable service-Oriented MiddlewarE over IP (SOME/IP)** protocol — an automotive/embedded protocol and the underlying serialization / wire format which can be used for request/response and event-

The basic motivation to specify "yet another RPC-Mechanism" instead of using an

• Is compatible through as many use-cases and communication partners as possi-

• Can be implemented on different operating system (i.e. AUTOSAR, GENIVI, and

7 of 27 Document ID 800: AUTOSAR\_FO\_RS\_SOMEIPProtocol

existing infrastructure/technology is the goal to have a technology that:

OSEK) and even embedded devices without operating system

• Provides the features required by automotive use-cases

• Is scalable from tiny to large platforms

<span id="page-7-0"></span>**1.1 Document Conventions**

([\[1\]](#page-25-1)).

Traceability ([\[1\]](#page-25-1)).

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

8 of 27 Document ID 800: AUTOSAR\_FO\_RS\_SOMEIPProtocol

A uni-directional data transmission that is only invoked on changes or cyclically and is sent from the producer of data to

<span id="page-8-0"></span>**2 Acronyms and Abbreviations**

**Abbreviation / Acronym: Description:**

Event

specification that are not included in the [\[2,](#page-25-2) AUTOSAR glossary].

the consumers.

voked. Notification Event An event message of the notifier of a field.

The glossary below includes acronyms and abbreviations relevant to the SOME/IP

Eventgroup A logical grouping of events and notification events of fields inside

Field A field does represent a status and thus has an valid value at all

Notifier Sends out event message with a new value on change of the

Remote Procedure Call (RPC) A method call from one ECU to another that is transmitted using

Service A logical combination of zero or more methods, zero or more events, and zero or more fields. Service Instance Implementation of a service, which can exist more than once in

Setter A Request/Response call that allows write access to a field.

Union A data structure that dynamically assumes different data types.

**Table 2.1: Acronyms and Abbreviations**

9 of 27 Document ID 800: AUTOSAR\_FO\_RS\_SOMEIPProtocol

the vehicle and more than once on an ECU

Getter A Request/Response call that allows read access to a field. Method A method, procedure, function, or subroutine that is called/in-

value of the field.

messages

SOME/IP Scalable service-Oriented MiddlewarE over IP.

TCP Transmission Control Protocol. UDP User Datagram Protocol.

a service in order to allow subscription

times on which getter, setter and notifier act upon.

[\[RS\\_SOMEIP\\_00002\]](#page-10-2) [\[RS\\_SOMEIP\\_00003\]](#page-10-4) [\[RS\\_SOMEIP\\_00004\]](#page-11-0) [\[RS\\_SOMEIP\\_00005\]](#page-11-1) [\[RS\\_SOMEIP\\_00006\]](#page-12-0) [\[RS\\_SOMEIP\\_00007\]](#page-12-1) [\[RS\\_SOMEIP\\_00008\]](#page-13-0) [\[RS\\_SOMEIP\\_00009\]](#page-13-1) [\[RS\\_SOMEIP\\_00010\]](#page-13-2) [\[RS\\_SOMEIP\\_00011\]](#page-14-0) [\[RS\\_SOMEIP\\_00012\]](#page-14-1) [\[RS\\_SOMEIP\\_00014\]](#page-14-2) [\[RS\\_SOMEIP\\_00015\]](#page-15-3) [\[RS\\_SOMEIP\\_00016\]](#page-16-0) [\[RS\\_SOMEIP\\_00017\]](#page-16-1) [\[RS\\_SOMEIP\\_00018\]](#page-17-0) [\[RS\\_SOMEIP\\_00019\]](#page-15-2) [\[RS\\_SOMEIP\\_00021\]](#page-17-1) [\[RS\\_SOMEIP\\_00022\]](#page-17-2) [\[RS\\_SOMEIP\\_00023\]](#page-18-0) [\[RS\\_SOMEIP\\_00024\]](#page-18-1) [\[RS\\_SOMEIP\\_00025\]](#page-18-2) [\[RS\\_SOMEIP\\_00026\]](#page-20-0) [\[RS\\_SOMEIP\\_00027\]](#page-19-1) [\[RS\\_SOMEIP\\_00028\]](#page-19-2) [\[RS\\_SOMEIP\\_00029\]](#page-19-3) [\[RS\\_SOMEIP\\_00030\]](#page-20-1) [\[RS\\_SOMEIP\\_00031\]](#page-20-2) [\[RS\\_SOMEIP\\_00032\]](#page-21-0) [\[RS\\_SOMEIP\\_00033\]](#page-21-1) [\[RS\\_SOMEIP\\_00034\]](#page-22-0) [\[RS\\_SOMEIP\\_00035\]](#page-22-1) [\[RS\\_SOMEIP\\_00036\]](#page-22-2) [\[RS\\_SOMEIP\\_00037\]](#page-23-0) [\[RS\\_SOMEIP\\_00038\]](#page-23-1) [\[RS\\_SOMEIP\\_00039\]](#page-23-2) [\[RS\\_SOMEIP\\_00040\]](#page-24-0) [\[RS\\_SOMEIP\\_00041\]](#page-10-3) [\[RS\\_SOMEIP\\_00042\]](#page-11-2) [\[RS\\_SOMEIP\\_00050\]](#page-24-1)

[\[RS\\_SOMEIP\\_00051\]](#page-15-0)

**Table 3.1: RequirementsTracing**

10 of 27 Document ID 800: AUTOSAR\_FO\_RS\_SOMEIPProtocol

<span id="page-9-0"></span>**3 Requirements Tracing**

<span id="page-9-1"></span>**[RS\_Main\_00280]** Standardized Automotive

The following table references the requirements fulfilled by this document:

**Requirement Description Satisfied by**

Communication Protocols

<span id="page-10-2"></span>**[RS\_SOMEIP\_00002] SOME/IP protocol shall provide service-based communica-**

*Use Case:* Communication between partners is not statically defined during system design

<span id="page-10-3"></span>**[RS\_SOMEIP\_00041] SOME/IP protocol shall provide support of multiple ver-**

*Description:* SOME/IP protocol shall provide support of multiple versions of the protocol to distinguish the version of the messages on the network. *Rationale:* A version is needed to be able to distinguish SOME/IP messages of different versions with different structure in header or payload.

*Use Case:* Backward incompatible extension and modifications of SOME/IP where both the old and the new protocol are used within the same network.

<span id="page-10-4"></span>**[RS\_SOMEIP\_00003] SOME/IP protocol shall provide support of multiple ver-**

*Rationale:* The communication partners need to distinguish different versions of a service.

5

11 of 27 Document ID 800: AUTOSAR\_FO\_RS\_SOMEIPProtocol

interface to detect incompatible changes of the service interface.

*Description:* SOME/IP protocol shall provide support of multiple versions of a service

*Use Case:* Backward-incompatible changes of a service interface.

*Description:* SOME/IP protocol shall provide service-based communication where communication paths are established during runtime.

*Rationale:* Service-based communication allows a communication which was not

predefined during system design phase.

<span id="page-10-0"></span>**4 Requirements**

phase.

–

–

**sions of a service interface** d

<span id="page-10-1"></span>**4.1 General**

*AppliesTo:* FO *Dependencies:* –

c*[\(RS\\_Main\\_00280\)](#page-9-1)*

**sions of the protocol** d

*AppliesTo:* FO *Dependencies:* –

c*[\(RS\\_Main\\_00280\)](#page-9-1)*

*AppliesTo:* FO

*Supporting Material:*

*Supporting Material:*

**tion** d

4

<span id="page-11-0"></span>**[RS\_SOMEIP\_00004] SOME/IP protocol shall support event communication** d

*Description:* SOME/IP protocol shall support event communication which is a uni-directional communication that is produced and sent by the service provider.

*Rationale:* Event based communication needs to be considered in the communication over

<span id="page-11-1"></span>**[RS\_SOMEIP\_00005] SOME/IP protocol shall support different strategies for**

<span id="page-11-2"></span>**[RS\_SOMEIP\_00042] SOME/IP protocol shall support unicast and multicast**

5

12 of 27 Document ID 800: AUTOSAR\_FO\_RS\_SOMEIPProtocol

SOME/IP protocol shall support unicast and multicast based event

communication and automated switching between unicast and multicast based

*Rationale:* Different data need to be communicated on different conditions

SOME/IP protocol shall support different update strategies for event

communication to enable communication on a cyclic base or when the value

Some event-based data need to be communicated only on changes, other are communicated in cyclic manner, e.g, to avoid errors if ECUs were restarted

*Use Case:* Communication of data which are produced on event-base, e.g gear-shifts.

*Dependencies:* –

c*[\(RS\\_Main\\_00280\)](#page-9-1)*

*AppliesTo:* FO *Dependencies:* –

c*[\(RS\\_Main\\_00280\)](#page-9-1)*

**event communication** d

*AppliesTo:* FO *Dependencies:* –

c*[\(RS\\_Main\\_00280\)](#page-9-1)*

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

*Description:*

–

the network.

has changed

during runtime

on configurable threshold.

–

**based event communication** d

–

*Supporting Material:*

4

<span id="page-12-0"></span>**[RS\_SOMEIP\_00006] SOME/IP protocol shall support uni-directional RPC com-**

triggers the execution of an RPC without informing the caller about the result

*Description:* SOME/IP protocol shall support uni-directional RPC communication which

*Use Case:* Execution of RPCs where the caller is only interested in triggering the RPC but

<span id="page-12-1"></span>**[RS\_SOMEIP\_00007] SOME/IP protocol shall support bi-directional RPC commu-**

*Description:* SOME/IP protocol shall support bi-directional RPC communication and inform

13 of 27 Document ID 800: AUTOSAR\_FO\_RS\_SOMEIPProtocol

*Rationale:* If the caller needs to be informed about the result of an RPC, it has to be

*Use Case:* Execution of RPCs and transporting the result back to the caller.

*Rationale:* If the caller does not need to be informed about the result of an RPC,

uni-directional communication suffices.

receive the same data.

*Use Case:* Number of subscribers drastically changes during runtime.

Depending on the number of receiver unicast or multicast communication is more efficient. Unicast messages are a mechanism to hide data for certain receivers that do not need to spend processing resources on reception of unwanted data. Multicast allows to save bandwidth if many receivers shall

*Rationale:*

*Supporting Material:*

**munication** d

*Supporting Material:*

**nication** d

*Supporting Material:*

*AppliesTo:* FO *Dependencies:* –

c*[\(RS\\_Main\\_00280\)](#page-9-1)*

*AppliesTo:* FO *Dependencies:* –

c*[\(RS\\_Main\\_00280\)](#page-9-1)*

*AppliesTo:* FO *Dependencies:* –

c*[\(RS\\_Main\\_00280\)](#page-9-1)*

–

in no result

the caller about the result

communicated back to the caller.

–

–

<span id="page-13-0"></span>**[RS\_SOMEIP\_00008] SOME/IP protocol shall support error handling of RPC com-**

*Description:* SOME/IP protocol shall support error handling of RPC communication and communicate errors on callee side back to the caller.

*Use Case:* An RPC fails and the failure is considered at the error handling routine of the

<span id="page-13-1"></span>**[RS\_SOMEIP\_00009] SOME/IP protocol shall support field communication** d

*Description:* SOME/IP protocol shall support field communication with getters, setters and

*Rationale:* For properties held at a central party, this communication pattern provides the

*Use Case:* One party in the vehicle holds a central property which is set and/or used by

<span id="page-13-2"></span>**[RS\_SOMEIP\_00010] SOME/IP protocol shall support different transport proto-**

*Rationale:* SOME/IP does not directly operate on IP but needs an transport protocol based

14 of 27 Document ID 800: AUTOSAR\_FO\_RS\_SOMEIPProtocol

*Use Case:* SOME/IP over UDP for time critical communication, SOME/IP over TCP for

SOME/IP protocol shall transport data based on TCP/IP and UDP/IP.

*Description:* SOME/IP protocol shall support different transport protocols underneath.

on IP that provides basic transport services.

time-uncritical communication of large data

*Rationale:* The caller needs to be able to react on remote errors of the callee.

**munication** d

*Supporting Material:*

*AppliesTo:* FO *Dependencies:* –

c*[\(RS\\_Main\\_00280\)](#page-9-1)*

*AppliesTo:* FO *Dependencies:* –

c*[\(RS\\_Main\\_00280\)](#page-9-1)*

**cols underneath** d

*AppliesTo:* FO *Dependencies:* –

c*[\(RS\\_Main\\_00280\)](#page-9-1)*

*Supporting Material:*

*Supporting Material:*

caller.

notification events.

multiple other parties.

needed access functionality.

–

–

–

<span id="page-14-0"></span>**[RS\_SOMEIP\_00011] SOME/IP protocol shall support messages of different**

*Description:* SOME/IP protocol shall support messages of different lengths. The PDU size shall be variable based on the size of the data to transmit.

*Use Case:* Some application transmit small data chunks, other transmit large data chunks.

<span id="page-14-1"></span>**[RS\_SOMEIP\_00012] SOME/IP protocol shall support session handling** d

*Rationale:* Session handling is used to distinguish multiple parallel communications between the same parties for the same service. *Use Case:* One client issues multiple RPCs which get handled separately and the responses are correctly assigned to the requests.

*Description:* SOME/IP protocol shall support session handling and provide a mechanism to

<span id="page-14-2"></span>**[RS\_SOMEIP\_00014] SOME/IP protocol shall support handling of protocol errors**

*Description:* SOME/IP protocol shall support handling of protocol errors on receiver side and

*Rationale:* Any mismatch between received and expected message on receiver side could

15 of 27 Document ID 800: AUTOSAR\_FO\_RS\_SOMEIPProtocol

Errors which are a consequence of faulty configuration (either sender or receiver side) can be recognized on receiver side. Recevied data are not handed over from the communication stack to the receiving applications if they

define checks to be performed by the receiver.

lead to an erroneous behavior.

are not expected by an application.

distinguish multiple parallel communications between the same parties.

Length of data sent by the same application can vary during execution.

*Rationale:* Message lengths are application specific.

**lengths** d

*AppliesTo:* FO *Dependencies:* –

c*[\(RS\\_Main\\_00280\)](#page-9-1)*

*AppliesTo:* FO *Dependencies:* –

c*[\(RS\\_Main\\_00280\)](#page-9-1)*

**on receiver side** d

*Use Case:*

*Supporting Material:*

*AppliesTo:* FO *Dependencies:* –

c*[\(RS\\_Main\\_00280\)](#page-9-1)*

–

*Supporting Material:*

–

–

*Supporting Material:*

<span id="page-15-0"></span>**[RS\_SOMEIP\_00051] SOME/IP protocol shall provide support for segmented**

reassemble the original message.

and not by the application itself. *Use Case:* Time critical transmission of data larger than 65KB

*Rationale:* It is necessary to distinguish services vehicle wide.

*Use Case:* Discovery of a specific service.

–

SOME/IP protocol shall provide support for segmented transmission of large data. The sender shall be able to split one large message into multiple smaller segments. These are transported to the receiver. The receiver shall be able to

Time critical data can't be transmitted over TCP but UDP has to be used. UDP has a maximum packet length of 4KB. IP Fragmentation can only be used until

segmentation. For these cases segmentation needs to be done by SOME/IP

65KB. So, no existing technology provides suitable possibilities of

<span id="page-15-2"></span>**[RS\_SOMEIP\_00019] SOME/IP protocol shall identify services using unique iden-**

*Description:* SOME/IP protocol shall identify services using vehicle-wide unique identifiers

<span id="page-15-3"></span>**[RS\_SOMEIP\_00015] SOME/IP protocol shall support multiple instances of a ser-**

*Description:* SOME/IP protocol shall support multiple instances of a service for services

*Rationale:* One system design might provide one service with multiple instances, another

5

16 of 27 Document ID 800: AUTOSAR\_FO\_RS\_SOMEIPProtocol

system design might define multiple services with one instance each.

which provide the same functionality.

**transmission of large data** d

*Description:*

*Rationale:*

*Supporting Material:*

*AppliesTo:* FO *Dependencies:* –

c*[\(RS\\_Main\\_00280\)](#page-9-1)*

<span id="page-15-1"></span>**4.2 Services**

*AppliesTo:* FO *Dependencies:* –

c*[\(RS\\_Main\\_00280\)](#page-9-1)*

*Supporting Material:*

**vice** d

**tifiers** d

–

4

instance if the provider of one service instance suffers a failure.

<span id="page-16-0"></span>**[RS\_SOMEIP\_00016] SOME/IP protocol shall support combining multiple RPC**

<span id="page-16-1"></span>**[RS\_SOMEIP\_00017] SOME/IP protocol shall support grouping events into event-**

17 of 27 Document ID 800: AUTOSAR\_FO\_RS\_SOMEIPProtocol

*Rationale:* If events are provided by the same party, a grouping into an eventgroup enables more efficient service subscriptions. *Use Case:* A large number of related events is provided by the same party.

SOME/IP protocol shall support grouping events of the same provider into eventgroups to enable subscriptions to all events of a specific eventgroup in

themselves shall be usable on its own.

*Use Case:* Combination of functionality which is always used together.

SOME/IP protocol shall support combining multiple RPC methods, events and fields in one service. Functionality based on services (e.g service discovery) shall treat them together but the encapsulated RPC methods, events and fields

If functionality is often used together or other reasons for grouping exist from architectural point of view, it is not suitable to provide an own service per

The same service is provided by multiple parties in the vehicle to enable fail-over-handling which enables the subscribers to switch to another service

*Use Case:*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

**groups** d

*Description:*

*Supporting Material:*

*AppliesTo:* FO *Dependencies:* –

c*[\(RS\\_Main\\_00280\)](#page-9-1)*

*AppliesTo:* FO *Dependencies:* –

c*[\(RS\\_Main\\_00280\)](#page-9-1)*

*AppliesTo:* FO *Dependencies:* –

c*[\(RS\\_Main\\_00280\)](#page-9-1)*

–

**methods, events and fields in one service** d

functionality.

–

one step.

–

<span id="page-17-0"></span>**[RS\_SOMEIP\_00018] SOME/IP protocol shall support grouping fields in event-**

*Rationale:* If fields are provided by the same party, a grouping into an eventgroup enables

<span id="page-17-1"></span>**[RS\_SOMEIP\_00021] SOME/IP protocol shall identify RPC methods of services**

*Description:* SOME/IP protocol shall identify RPC methods, getters of fields and setters of fields using identifiers which are unique for that service. *Rationale:* Methods, getters and setters within one service needs to be distinguishable from other methods, getters or setter within the same service.

<span id="page-17-2"></span>**[RS\_SOMEIP\_00022] SOME/IP protocol shall identify events of services using**

*Description:* SOME/IP protocol shall identify events and notifiers of fields using identifiers

*Rationale:* An event within one service needs to be distinguishable from the other events

18 of 27 Document ID 800: AUTOSAR\_FO\_RS\_SOMEIPProtocol

which are unique for that service.

within the same service. *Use Case:* Services which consist of more than one event.

*Use Case:* Services which consist of more than one method, getter or setter.

more efficient service subscriptions.

*Use Case:* A large number of related fields is provided by the same party.

SOME/IP protocol shall support grouping fields of the same provider in

eventgroups to enable subscriptions to all fields of a specific eventgroup in one

**groups** d

*Description:*

*Supporting Material:*

*AppliesTo:* FO *Dependencies:* –

c*[\(RS\\_Main\\_00280\)](#page-9-1)*

**using unique identifiers** d

*AppliesTo:* FO *Dependencies:* –

c*[\(RS\\_Main\\_00280\)](#page-9-1)*

**unique identifiers** d

*AppliesTo:* FO *Dependencies:* –

c*[\(RS\\_Main\\_00280\)](#page-9-1)*

*Supporting Material:*

*Supporting Material:*

step.

–

–

–

<span id="page-18-0"></span>**[RS\_SOMEIP\_00023] SOME/IP protocol shall identify event groups of services**

*Description:* SOME/IP protocol shall identify event groups of services using identifiers which

*Rationale:* An event group within one service needs to be distinguishable from the other

<span id="page-18-1"></span>**[RS\_SOMEIP\_00024] SOME/IP protocol shall define reserved identifiers** d

identifiers cannot be used for normal services.

*Description:* SOME/IP protocol shall define reserved identifiers for special services. These

*Rationale:* For compatibility reasons a range of reserved IDs needs be defined. This can

<span id="page-18-2"></span>**[RS\_SOMEIP\_00025] SOME/IP protocol shall support the identification of callers**

*Description:* SOME/IP protocol shall support the identification of callers of an RPC using identifiers which are unique for the RPC in the system.

*Use Case:* Calling an RPC method from multiple callers which are located on one or

19 of 27 Document ID 800: AUTOSAR\_FO\_RS\_SOMEIPProtocol

assign the response correctly to the request.

multiple remote machines.

be used later on by OEMs without interfering with the rest of the services.

Callers need to be identified if multiple callers on the same ECU which are using the same socket connection use the same RPC method to be able to

are unique for that service.

*Use Case:* Service discovery of non-SOME/IP services

event groups within the same service. *Use Case:* Services which consist of more than one event group.

**using unique identifiers** d

*AppliesTo:* FO *Dependencies:* –

c*[\(RS\\_Main\\_00280\)](#page-9-1)*

*AppliesTo:* FO *Dependencies:* –

c*[\(RS\\_Main\\_00280\)](#page-9-1)*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*AppliesTo:* FO *Dependencies:* –

c*[\(RS\\_Main\\_00280\)](#page-9-1)*

–

–

**of an RPC using unique identifiers** d

–

*Supporting Material:*

<span id="page-19-0"></span>**4.3 On Wire Representation**

version.

partners.

–

*Use Case:* Communication between different parties.

network-representation.

processor architectures.

**sages** d

*AppliesTo:* FO *Dependencies:* –

c*[\(RS\\_Main\\_00280\)](#page-9-1)*

*Supporting Material:*

**for data** d

*Description:*

*Supporting Material:*

**aligned** d

*Rationale:*

*AppliesTo:* FO *Dependencies:* –

*AppliesTo:* FO *Dependencies:* –

c*[\(RS\\_Main\\_00280\)](#page-9-1)*

–

the accesses.

<span id="page-19-1"></span>**[RS\_SOMEIP\_00027] SOME/IP protocol shall define the header layout of mes-**

*Description:* SOME/IP protocol shall define the header layout of messages for a respective

<span id="page-19-2"></span>**[RS\_SOMEIP\_00028] SOME/IP protocol shall specify the serialization algorithm**

the machine-specific memory representation to a common

*Rationale:* The memory representation of data heavily depends on processor architecture

<span id="page-19-3"></span>**[RS\_SOMEIP\_00029] SOME/IP protocol shall specify how data in the payload are**

5

20 of 27 Document ID 800: AUTOSAR\_FO\_RS\_SOMEIPProtocol

includes the start of primitive data types and gaps between them.

Some architectures allow a faster access to data which are aligned in memory. If speed matters, it is useful to be able to influence the alignment and optimize

*Description:* SOME/IP protocol shall specify how data in the payload are aligned. This

*Use Case:* Fast access to serialized representation of structured data types.

*Use Case:* Communication of payload between communication partners using different

SOME/IP protocol shall specify the serialization algorithm for data to convert

and compiler settings which differ between the machine in the vehicle.

*Rationale:* The layout of the header needs to be understood by the communication

4

<span id="page-20-0"></span>**[RS\_SOMEIP\_00026] SOME/IP protocol shall define the endianness of header**

*Rationale:* If machines with different endianness communicate with each other, the format

<span id="page-20-1"></span>**[RS\_SOMEIP\_00030] SOME/IP protocol shall support transporting integer data**

*Description:* SOME/IP protocol shall support transporting integer data types, signed and

*Rationale:* For the specification of a serialization algorithm of SOME/IP, a set of basic data

<span id="page-20-2"></span>**[RS\_SOMEIP\_00031] SOME/IP protocol shall support transporting boolean data**

*Rationale:* For the specification of a serialization algorithm of SOME/IP, a set of basic data

5

21 of 27 Document ID 800: AUTOSAR\_FO\_RS\_SOMEIPProtocol

on the network needs to be defined.

unsigned of 8, 16 and 32 bit length.

types needs to be supported by SOME/IP.

*Description:* SOME/IP protocol shall support transporting boolean data type.

types needs to be supported by SOME/IP.

*Use Case:* A little-endian machine communicates with a big-endian machine.

SOME/IP protocol shall define the endianness of data representation in header and payload. The communication partners shall use that endianness on the

*Supporting Material:*

c*[\(RS\\_Main\\_00280\)](#page-9-1)*

**and payload** d

*Description:*

*Supporting Material:*

**types** d

*AppliesTo:* FO *Dependencies:* –

c*[\(RS\\_Main\\_00280\)](#page-9-1)*

*AppliesTo:* FO *Dependencies:* –

c*[\(RS\\_Main\\_00280\)](#page-9-1)*

*Supporting Material:*

**type** d

–

network.

–

*Use Case:* Communication of c-data types

*Use Case:* Communication of boolean values.

–

4

<span id="page-21-0"></span>**[RS\_SOMEIP\_00032] SOME/IP protocol shall support transporting float data**

*Description:* SOME/IP protocol shall support transporting float data types kown as *single* and *double* (defined in IEEE 754 [\[3\]](#page-25-3) as *binary32* and *binary64*)

types needs to be supported by SOME/IP.

*Rationale:* For the specification of a serialization algorithm of SOME/IP, a set of basic data

<span id="page-21-1"></span>**[RS\_SOMEIP\_00033] SOME/IP protocol shall support transporting structured**

*Rationale:* For the specification of a serialization algorithm of SOME/IP, a set of data types

22 of 27 Document ID 800: AUTOSAR\_FO\_RS\_SOMEIPProtocol

SOME/IP protocol shall support transporting structured data types which can consist of one or multiple structured data types of fixed or variable size and/or

*AppliesTo:* FO *Dependencies:* –

c*[\(RS\\_Main\\_00280\)](#page-9-1)*

*AppliesTo:* FO *Dependencies:* –

c*[\(RS\\_Main\\_00280\)](#page-9-1)*

*Supporting Material:*

**data types** d

*Description:*

*Supporting Material:*

*AppliesTo:* FO *Dependencies:* –

c*[\(RS\\_Main\\_00280\)](#page-9-1)*

–

*Use Case:* Communication of c-data types

primitive data types.

needs to be supported by SOME/IP.

*Use Case:* Consistent communication of more than one primitive data type.

–

–

*Supporting Material:*

**types** d

<span id="page-22-0"></span>**[RS\_SOMEIP\_00034] SOME/IP protocol shall support transporting union data**

*Rationale:* For the specification of a serialization algorithm of SOME/IP, a set of data types

<span id="page-22-1"></span>**[RS\_SOMEIP\_00035] SOME/IP protocol shall support transporting one-**

*Rationale:* For the specification of a serialization algorithm of SOME/IP, a set of data types

<span id="page-22-2"></span>**[RS\_SOMEIP\_00036] SOME/IP protocol shall support transporting array data**

*Description:* SOME/IP protocol shall support transporting array data types with a fixed length which represent the fixed number of array elements. *Rationale:* For the specification of a serialization algorithm of SOME/IP, a set of data types

*Use Case:* Consistent communication of a specific number of data elements of the same

23 of 27 Document ID 800: AUTOSAR\_FO\_RS\_SOMEIPProtocol

*Use Case:* Consistent communication of more than one data element of the same type.

*Description:* SOME/IP protocol shall support transporting union data types where the concrete data type is determined during execution.

*Use Case:* Communication of data with the possibility to choose representation

*Description:* SOME/IP protocol shall support transporting one-dimensional and

multi-dimensional array data types.

needs to be supported by SOME/IP.

needs to be supported by SOME/IP.

needs to be supported by SOME/IP.

**dimensional and multi-dimensional array data types** d

dynamically.

–

–

type.

–

**types** d

*AppliesTo:* FO *Dependencies:* –

c*[\(RS\\_Main\\_00280\)](#page-9-1)*

*AppliesTo:* FO *Dependencies:* –

c*[\(RS\\_Main\\_00280\)](#page-9-1)*

**types with a fixed length** d

*AppliesTo:* FO *Dependencies:* –

c*[\(RS\\_Main\\_00280\)](#page-9-1)*

*Supporting Material:*

*Supporting Material:*

*Supporting Material:*

<span id="page-23-0"></span>**[RS\_SOMEIP\_00037] SOME/IP protocol shall support transporting array data**

maximum number of data elements shall be provided.

needs to be supported by SOME/IP.

needs to be supported by SOME/IP.

*Rationale:* For the specification of a serialization algorithm of SOME/IP, a set of data types

*Use Case:* Consistent communication of a variable number of data elements of the same

<span id="page-23-1"></span>**[RS\_SOMEIP\_00038] SOME/IP protocol shall support transporting string types**

*Description:* SOME/IP protocol shall support transporting string types with a fixed length.

*Rationale:* For the specification of a serialization algorithm of SOME/IP, a set of data types

<span id="page-23-2"></span>**[RS\_SOMEIP\_00039] SOME/IP protocol shall support transporting string data**

*Rationale:* For the specification of a serialization algorithm of SOME/IP, a set of data types

24 of 27 Document ID 800: AUTOSAR\_FO\_RS\_SOMEIPProtocol

*Description:* SOME/IP protocol shall support transporting string data types with flexible

length. A maximum length shall be provided.

needs to be supported by SOME/IP.

SOME/IP protocol shall support transporting one-dimensional and

multi-dimensional array data types with flexible number of data elements. A

**types with flexible length** d

type.

–

*Use Case:* Communication of strings.

*Use Case:* Communication of strings.

–

–

*Description:*

*Supporting Material:*

*AppliesTo:* FO *Dependencies:* –

c*[\(RS\\_Main\\_00280\)](#page-9-1)*

**with a fixed length** d

*AppliesTo:* FO *Dependencies:* –

c*[\(RS\\_Main\\_00280\)](#page-9-1)*

*AppliesTo:* FO *Dependencies:* –

c*[\(RS\\_Main\\_00280\)](#page-9-1)*

*Supporting Material:*

**types with flexible length** d

*Supporting Material:*

<span id="page-24-0"></span>**[RS\_SOMEIP\_00040] SOME/IP protocol shall support providing the length of a**

*Description:* SOME/IP protocol shall support providing the overall length of a serialized data

*Use Case:* Backward compatible extension of structs by adding additional elements at the

<span id="page-24-1"></span>**[RS\_SOMEIP\_00050]**{DRAFT} **SOME/IP protocol shall support serialization of ex-**

*Use Case:* Serialization of Structured Datatypes with Identifier and optional Members.

25 of 27 Document ID 800: AUTOSAR\_FO\_RS\_SOMEIPProtocol

SOME/IP shall support serialization of structs with tagged data elements in order to support optional elements and easy extensibility of an interface

length field allows that during deserialization unknown elements can be

definition. The tags serve as identifiers for the individual element. An additional

Allow compact transmission of complex data structures with optional elements, allow compatible extension of existing interfaces without recompilation of

*Rationale:* The length information can be used to determine the start of the following

element in the payload without the need of parsing the content of the element.

serialized data element without parsing data or knowing the internal structure.

**serialized data element in the payload** d

end.

–

skipped.

–

existing code.

*AppliesTo:* FO *Dependencies:* –

c*[\(RS\\_Main\\_00280\)](#page-9-1)*

**tensible data structs** d

*AppliesTo:* FO *Dependencies:* –

c*[\(RS\\_Main\\_00280\)](#page-9-1)*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

<span id="page-25-0"></span>**5 References**

<span id="page-25-2"></span>[2] Glossary

<span id="page-25-1"></span>[1] Standardization Template

AUTOSAR\_FO\_TR\_Glossary

AUTOSAR\_FO\_TPS\_StandardizationTemplate

<span id="page-25-3"></span>[3] IEEE Standard for Floating-Point Arithmetic (IEEE Std 754-2008)

26 of 27 Document ID 800: AUTOSAR\_FO\_RS\_SOMEIPProtocol

<span id="page-26-0"></span>**A Change history of AUTOSAR traceable items**

**AUTOSAR Release R23-11**

<span id="page-26-2"></span>**A.1.1 Added Requirements in R23-11**

<span id="page-26-3"></span>**A.1.2 Changed Requirements in R23-11**

<span id="page-26-4"></span>**A.1.3 Deleted Requirements in R23-11**

none

none

none

<span id="page-26-1"></span>**A.1 Traceable item history of this document according to**

27 of 27 Document ID 800: AUTOSAR\_FO\_RS\_SOMEIPProtocol