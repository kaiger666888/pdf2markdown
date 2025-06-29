**Document Title** Requirements on SOME/IP

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Foundation

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 800

**Document Status** Final

**Part of Standard Release** 1.4.0

2018-03-29 1.4.0

2017-12-08 1.3.0

2017-10-27 1.2.0

2017-03-31 1.1.0

2016-11-30 1.0.0

1 of 25

Protocol

**Document Change History**

• No content changes

• No content changes

optional members

• Initial release

— AUTOSAR CONFIDENTIAL —

tracing

• Enhanced formal quality of

requirements and requirements

• Added requirement for Serialization of Structured Datatypes and Arguments with Identifier and

Document ID 800: AUTOSAR\_RS\_SOMEIPProtocol

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 800: AUTOSAR\_RS\_SOMEIPProtocol

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

2 of 25

writing from the publisher.

[1 Scope of this document](#page-5-0) 6

[2 Acronyms and Abbreviations](#page-7-0) 8

[3 Requirements Tracing](#page-8-0) 9

[4 Requirements](#page-9-0) 10

[4.1 General](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [\[RS\\_SOMEIP\\_00002\] SOME/IP protocol shall provide service-based](#page-9-2)

[\[RS\\_SOMEIP\\_00041\] SOME/IP protocol shall provide support of multi-](#page-9-3)

[\[RS\\_SOMEIP\\_00003\] SOME/IP protocol shall provide support of multi-](#page-9-4)

[\[RS\\_SOMEIP\\_00004\] SOME/IP protocol shall support event communi-](#page-10-0)

[\[RS\\_SOMEIP\\_00005\] SOME/IP protocol shall support different strate-](#page-10-1)

[\[RS\\_SOMEIP\\_00042\] SOME/IP protocol shall support unicast and mul-](#page-10-2)

[\[RS\\_SOMEIP\\_00006\] SOME/IP protocol shall support uni-directional](#page-11-0)

[\[RS\\_SOMEIP\\_00007\] SOME/IP protocol shall support bi-directional](#page-11-1)

[\[RS\\_SOMEIP\\_00008\] SOME/IP protocol shall support error handling of](#page-11-2)

[\[RS\\_SOMEIP\\_00009\] SOME/IP protocol shall support field communica-](#page-12-0)

[\[RS\\_SOMEIP\\_00010\] SOME/IP protocol shall support different trans-](#page-12-1)

[\[RS\\_SOMEIP\\_00011\] SOME/IP protocol shall support messages of dif-](#page-12-2)

[\[RS\\_SOMEIP\\_00014\] SOME/IP protocol shall support handling of pro-](#page-13-1)

[\[RS\\_SOMEIP\\_00051\] SOME/IP protocol shall provide support for seg-](#page-13-2)

[4.2 Services](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [\[RS\\_SOMEIP\\_00019\] SOME/IP protocol shall identify services using](#page-14-1)

[\[RS\\_SOMEIP\\_00015\] SOME/IP protocol shall support multiple in-](#page-14-2)

— AUTOSAR CONFIDENTIAL —

[\[RS\\_SOMEIP\\_00012\] SOME/IP protocol shall support session handling](#page-13-0) 14

[communication](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 10

[ple versions of the protocol](#page-9-3) . . . . . . . . . . . . . . . . . . . 10

[ple versions of a service interface](#page-9-4) . . . . . . . . . . . . . . . 10

[cation](#page-10-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11

[gies for event communication](#page-10-1) . . . . . . . . . . . . . . . . . . 11

[ticast based event communication](#page-10-2) . . . . . . . . . . . . . . . 11

[RPC communication](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . . 12

[RPC communication](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . 12

[RPC communication](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . 12

[tion](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13

[port protocols underneath](#page-12-1) . . . . . . . . . . . . . . . . . . . . 13

[ferent lengths](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 13

[tocol errors on receiver side](#page-13-1) . . . . . . . . . . . . . . . . . . 14

[mented transmission of large data](#page-13-2) . . . . . . . . . . . . . . . 14

[unique identifiers](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . 15

[stances of a service](#page-14-2) . . . . . . . . . . . . . . . . . . . . . . . 15

Document ID 800: AUTOSAR\_RS\_SOMEIPProtocol

[1.1 Document Conventions](#page-6-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 7

**Table of Contents**

3 of 25

[\[RS\\_SOMEIP\\_00016\] SOME/IP protocol shall support combining multi-](#page-15-0)

[\[RS\\_SOMEIP\\_00017\] SOME/IP protocol shall support grouping events](#page-15-1)

[\[RS\\_SOMEIP\\_00018\] SOME/IP protocol shall support grouping fields in](#page-15-2)

[\[RS\\_SOMEIP\\_00021\] SOME/IP protocol shall identify RPC methods of](#page-16-0)

[\[RS\\_SOMEIP\\_00022\] SOME/IP protocol shall identify events of services](#page-16-1)

[\[RS\\_SOMEIP\\_00023\] SOME/IP protocol shall identify event groups of](#page-16-2)

[\[RS\\_SOMEIP\\_00025\] SOME/IP protocol shall support the identification](#page-17-1)

[4.3 On Wire Representation](#page-17-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [\[RS\\_SOMEIP\\_00027\] SOME/IP protocol shall define the header layout](#page-17-3)

[\[RS\\_SOMEIP\\_00028\] SOME/IP protocol shall specify the serialization](#page-18-0)

[\[RS\\_SOMEIP\\_00029\] SOME/IP protocol shall specify how data in the](#page-18-1)

[\[RS\\_SOMEIP\\_00026\] SOME/IP protocol shall define the endianness of](#page-18-2)

[\[RS\\_SOMEIP\\_00030\] SOME/IP protocol shall support transporting inte-](#page-19-0)

[\[RS\\_SOMEIP\\_00031\] SOME/IP protocol shall support transporting](#page-19-1)

[\[RS\\_SOMEIP\\_00032\] SOME/IP protocol shall support transporting float](#page-19-2)

[\[RS\\_SOMEIP\\_00033\] SOME/IP protocol shall support transporting](#page-20-0)

[\[RS\\_SOMEIP\\_00034\] SOME/IP protocol shall support transporting](#page-20-1)

[\[RS\\_SOMEIP\\_00035\] SOME/IP protocol shall support transporting one-](#page-20-2)

[\[RS\\_SOMEIP\\_00036\] SOME/IP protocol shall support transporting ar-](#page-21-0)

[\[RS\\_SOMEIP\\_00037\] SOME/IP protocol shall support transporting ar-](#page-21-1)

[\[RS\\_SOMEIP\\_00038\] SOME/IP protocol shall support transporting](#page-21-2)

[\[RS\\_SOMEIP\\_00039\] SOME/IP protocol shall support transporting](#page-22-0)

[\[RS\\_SOMEIP\\_00040\] SOME/IP protocol shall support providing the](#page-22-1)

— AUTOSAR CONFIDENTIAL —

4 of 25

[\[RS\\_SOMEIP\\_00024\] SOME/IP protocol shall define reserved identifiers](#page-17-0) 18

[ple RPC methods, events and fields in one service](#page-15-0) . . . . . . 16

[into eventgroups](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . 16

[eventgroups](#page-15-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 16

[services using unique identifiers](#page-16-0) . . . . . . . . . . . . . . . . 17

[using unique identifiers](#page-16-1) . . . . . . . . . . . . . . . . . . . . . 17

[services using unique identifiers](#page-16-2) . . . . . . . . . . . . . . . . 17

[of callers of an RPC using unique identifiers](#page-17-1) . . . . . . . . . 18

[of messages](#page-17-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . 18

[algorithm for data](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . 19

[payload are aligned](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . 19

[header and payload](#page-18-2) . . . . . . . . . . . . . . . . . . . . . . . 19

[ger data types](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 20

[boolean data type](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . 20

[data types](#page-19-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20

[structured data types](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . 21

[union data types](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . . . 21

[dimensional and multi-dimensional array data types](#page-20-2) . . . . . 21

[ray data types with a fixed length](#page-21-0) . . . . . . . . . . . . . . . . 22

[ray data types with flexible length](#page-21-1) . . . . . . . . . . . . . . . . 22

[string types with a fixed length](#page-21-2) . . . . . . . . . . . . . . . . . 23

[string data types with flexible length](#page-22-0) . . . . . . . . . . . . . . 23

[length of a serialized data element in the payload](#page-22-1) . . . . . . 23

Document ID 800: AUTOSAR\_RS\_SOMEIPProtocol

[\[RS\\_SOMEIP\\_00050\] SOME/IP protocol shall support serialization of](#page-22-2)

[5 References](#page-24-0) 25

— AUTOSAR CONFIDENTIAL —

Document ID 800: AUTOSAR\_RS\_SOMEIPProtocol

5 of 25

[extensible data structs](#page-22-2) . . . . . . . . . . . . . . . . . . . . . . 23

<span id="page-5-0"></span>**1 Scope of this document**

based communication.

ble

6 of 25

This document specifies the requirements of the **Scalable service-Oriented MiddlewarE over IP (SOME/IP)** protocol — an automotive/embedded protocol and the underlying serialization / wire format which can be used for request/response and event-

The basic motivation to specify "yet another RPC-Mechanism" instead of using an

• Is compatible through as many use-cases and communication partners as possi-

• Can be implemented on different operating system (i.e. AUTOSAR, GENIVI, and

— AUTOSAR CONFIDENTIAL —

Document ID 800: AUTOSAR\_RS\_SOMEIPProtocol

existing infrastructure/technology is the goal to have a technology that:

OSEK) and even embedded devices without operating system

• Provides the features required by automotive use-cases

• Is scalable from tiny to large platforms

<span id="page-6-0"></span>**1.1 Document Conventions**

([\[1\]](#page-24-1)).

7 of 25

Traceability ([\[1\]](#page-24-1)).

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

— AUTOSAR CONFIDENTIAL —

Document ID 800: AUTOSAR\_RS\_SOMEIPProtocol

A uni-directional data transmission that is only invoked on changes or cyclically and is sent from the producer of data to

<span id="page-7-0"></span>**2 Acronyms and Abbreviations**

**Abbreviation / Acronym: Description:**

Event

8 of 25

specification that are not included in the [\[2,](#page-24-2) AUTOSAR glossary].

voked. Notification Event An event message of the notifier of a field.

the consumers.

The glossary below includes acronyms and abbreviations relevant to the SOME/IP

Eventgroup A logical grouping of events and notification events of fields inside

Field A field does represent a status and thus has an valid value at all

Notifier Sends out event message with a new value on change of the

Remote Procedure Call (RPC) A method call from one ECU to another that is transmitted using

Service A logical combination of zero or more methods, zero or more events, and zero or more fields. Service Instance Implementation of a service, which can exist more than once in

Setter A Request/Response call that allows write access to a field.

Union A data structure that dynamically assumes different data types.

**Table 2.1: Acronyms and Abbreviations**

— AUTOSAR CONFIDENTIAL —

Document ID 800: AUTOSAR\_RS\_SOMEIPProtocol

the vehicle and more than once on an ECU

Getter A Request/Response call that allows read access to a field. Method A method, procedure, function, or subroutine that is called/in-

value of the field.

messages

SOME/IP Scalable service-Oriented MiddlewarE over IP.

TCP Transmission Control Protocol. UDP User Datagram Protocol.

a service in order to allow subscription

times on which getter, setter and notifier act upon.

[\[RS\\_SOMEIP\\_00002\]](#page-9-2) [\[RS\\_SOMEIP\\_00003\]](#page-9-4) [\[RS\\_SOMEIP\\_00004\]](#page-10-0) [\[RS\\_SOMEIP\\_00005\]](#page-10-1) [\[RS\\_SOMEIP\\_00006\]](#page-11-0) [\[RS\\_SOMEIP\\_00007\]](#page-11-1) [\[RS\\_SOMEIP\\_00008\]](#page-11-2) [\[RS\\_SOMEIP\\_00009\]](#page-12-0) [\[RS\\_SOMEIP\\_00010\]](#page-12-1) [\[RS\\_SOMEIP\\_00011\]](#page-12-2) [\[RS\\_SOMEIP\\_00012\]](#page-13-0) [\[RS\\_SOMEIP\\_00014\]](#page-13-1) [\[RS\\_SOMEIP\\_00015\]](#page-14-2) [\[RS\\_SOMEIP\\_00016\]](#page-15-0) [\[RS\\_SOMEIP\\_00017\]](#page-15-1) [\[RS\\_SOMEIP\\_00018\]](#page-15-2) [\[RS\\_SOMEIP\\_00019\]](#page-14-1) [\[RS\\_SOMEIP\\_00021\]](#page-16-0) [\[RS\\_SOMEIP\\_00022\]](#page-16-1) [\[RS\\_SOMEIP\\_00023\]](#page-16-2) [\[RS\\_SOMEIP\\_00024\]](#page-17-0) [\[RS\\_SOMEIP\\_00025\]](#page-17-1) [\[RS\\_SOMEIP\\_00026\]](#page-18-2) [\[RS\\_SOMEIP\\_00027\]](#page-17-3) [\[RS\\_SOMEIP\\_00028\]](#page-18-0) [\[RS\\_SOMEIP\\_00029\]](#page-18-1) [\[RS\\_SOMEIP\\_00030\]](#page-19-0) [\[RS\\_SOMEIP\\_00031\]](#page-19-1) [\[RS\\_SOMEIP\\_00032\]](#page-19-2) [\[RS\\_SOMEIP\\_00033\]](#page-20-0) [\[RS\\_SOMEIP\\_00034\]](#page-20-1) [\[RS\\_SOMEIP\\_00035\]](#page-20-2) [\[RS\\_SOMEIP\\_00036\]](#page-21-0) [\[RS\\_SOMEIP\\_00037\]](#page-21-1) [\[RS\\_SOMEIP\\_00038\]](#page-21-2) [\[RS\\_SOMEIP\\_00039\]](#page-22-0) [\[RS\\_SOMEIP\\_00040\]](#page-22-1) [\[RS\\_SOMEIP\\_00041\]](#page-9-3) [\[RS\\_SOMEIP\\_00042\]](#page-10-2) [\[RS\\_SOMEIP\\_00050\]](#page-22-2) [\[RS\\_SOMEIP\\_00051\]](#page-13-2)

<span id="page-8-0"></span>**3 Requirements Tracing**

9 of 25

The following table references the requirements fulfilled by this document:

automotive communication protocols

— AUTOSAR CONFIDENTIAL —

Document ID 800: AUTOSAR\_RS\_SOMEIPProtocol

**Feature Description Satisfied by**

<span id="page-8-1"></span>**[RS\_Main\_00280]** AUTOSAR shall support standardized

<span id="page-9-2"></span>**[RS\_SOMEIP\_00002] SOME/IP protocol shall provide service-based communica-**

*Use Case:* Communication between partners is not statically defined during system design

<span id="page-9-3"></span>**[RS\_SOMEIP\_00041] SOME/IP protocol shall provide support of multiple ver-**

*Description:* SOME/IP protocol shall provide support of multiple versions of the protocol to distinguish the version of the messages on the network. *Rationale:* A version is needed to be able to distinguish SOME/IP messages of different versions with different structure in header or payload. *Use Case:* Backward incompatible extension and modifications of SOME/IP where both the old and the new protocol are used within the same network.

<span id="page-9-4"></span>**[RS\_SOMEIP\_00003] SOME/IP protocol shall provide support of multiple ver-**

interface to detect incompatible changes of the service interface. *Rationale:* The communication partners need to distinguish different versions of a service.

— AUTOSAR CONFIDENTIAL —

Document ID 800: AUTOSAR\_RS\_SOMEIPProtocol

*Description:* SOME/IP protocol shall provide support of multiple versions of a service

*Use Case:* Backward-incompatible changes of a service interface.

*Description:* SOME/IP protocol shall provide service-based communication where communication paths are established during runtime. *Rationale:* Service-based communication allows a communication which was not

predefined during system design phase.

<span id="page-9-0"></span>**4 Requirements**

*Type:* valid

*Applies to:* FO *Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00280\)](#page-8-1)*

**sions of the protocol** d

*Type:* valid

*Applies to:* FO *Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00280\)](#page-8-1)*

**sions of a service interface** d

*Type:* valid

*Applies to:* FO *Dependencies:* –

10 of 25

*Supporting*

*Supporting*

phase.

<span id="page-9-1"></span>**4.1 General**

**tion** d

<span id="page-10-0"></span>**[RS\_SOMEIP\_00004] SOME/IP protocol shall support event communication** d

*Description:* SOME/IP protocol shall support event communication which is a uni-directional communication that is produced and sent by the service provider.

*Rationale:* Event based communication needs to be considered in the communication over

<span id="page-10-1"></span>**[RS\_SOMEIP\_00005] SOME/IP protocol shall support different strategies for**

<span id="page-10-2"></span>**[RS\_SOMEIP\_00042] SOME/IP protocol shall support unicast and multicast**

— AUTOSAR CONFIDENTIAL —

SOME/IP protocol shall support unicast and multicast based event

communication and automated switching between unicast and multicast based

Document ID 800: AUTOSAR\_RS\_SOMEIPProtocol

Depending on the number of receiver unicast or multicast communication is more efficient. Unicast messages are a mechanism to hide data for certain receivers that do not need to spend processing resources on reception of unwanted data. Multicast allows to save bandwidth if many receivers shall

*Rationale:* Different data need to be communicated on different conditions

SOME/IP protocol shall support different update strategies for event

communication to enable communication on a cyclic base or when the value

Some event-based data need to be communicated only on changes, other are communicated in cyclic manner, e.g, to avoid errors if ECUs were restarted

*Use Case:* Communication of data which are produced on event-base, e.g gear-shifts.

*Supporting*

*Material:* –

c*[\(RS\\_Main\\_00280\)](#page-8-1)*

*Type:* valid

*Applies to:* FO *Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00280\)](#page-8-1)*

**event communication** d

*Type:* valid

*Applies to:* FO *Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00280\)](#page-8-1)*

*Type:* valid

**based event communication** d

*Supporting*

*Description:*

*Use Case:*

*Supporting*

*Description:*

*Rationale:*

11 of 25

the network.

has changed

during runtime

on configurable threshold.

receive the same data.

*Use Case:* Number of subscribers drastically changes during runtime.

<span id="page-11-0"></span>**[RS\_SOMEIP\_00006] SOME/IP protocol shall support uni-directional RPC com-**

triggers the execution of an RPC without informing the caller about the result

*Description:* SOME/IP protocol shall support uni-directional RPC communication which

*Use Case:* Execution of RPCs where the caller is only interested in triggering the RPC but

<span id="page-11-1"></span>**[RS\_SOMEIP\_00007] SOME/IP protocol shall support bi-directional RPC commu-**

*Description:* SOME/IP protocol shall support bi-directional RPC communication and inform

<span id="page-11-2"></span>**[RS\_SOMEIP\_00008] SOME/IP protocol shall support error handling of RPC com-**

— AUTOSAR CONFIDENTIAL —

Document ID 800: AUTOSAR\_RS\_SOMEIPProtocol

*Description:* SOME/IP protocol shall support error handling of RPC communication and communicate errors on callee side back to the caller.

*Rationale:* The caller needs to be able to react on remote errors of the callee.

*Rationale:* If the caller needs to be informed about the result of an RPC, it has to be

*Use Case:* Execution of RPCs and transporting the result back to the caller.

*Rationale:* If the caller does not need to be informed about the result of an RPC,

uni-directional communication suffices.

in no result

the caller about the result

communicated back to the caller.

*Applies to:* FO *Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00280\)](#page-8-1)*

*Type:* valid

*Applies to:* FO *Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00280\)](#page-8-1)*

*Type:* valid

*Applies to:* FO *Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00280\)](#page-8-1)*

*Type:* valid

*Supporting*

**munication** d

12 of 25

*Supporting*

**nication** d

*Supporting*

**munication** d

*Use Case:* An RPC fails and the failure is considered at the error handling routine of the

<span id="page-12-0"></span>**[RS\_SOMEIP\_00009] SOME/IP protocol shall support field communication** d

*Description:* SOME/IP protocol shall support field communication with getters, setters and

*Rationale:* For properties held at a central party, this communication pattern provides the

*Use Case:* One party in the vehicle holds a central property which is set and/or used by

<span id="page-12-1"></span>**[RS\_SOMEIP\_00010] SOME/IP protocol shall support different transport proto-**

*Rationale:* SOME/IP does not directly operate on IP but needs an transport protocol based

<span id="page-12-2"></span>**[RS\_SOMEIP\_00011] SOME/IP protocol shall support messages of different**

*Description:* SOME/IP protocol shall support messages of different lengths. The PDU size shall be variable based on the size of the data to transmit.

— AUTOSAR CONFIDENTIAL —

Document ID 800: AUTOSAR\_RS\_SOMEIPProtocol

*Rationale:* Message lengths are application specific.

*Use Case:* SOME/IP over UDP for time critical communication, SOME/IP over TCP for

SOME/IP protocol shall transport data based on TCP/IP and UDP/IP.

*Description:* SOME/IP protocol shall support different transport protocols underneath.

on IP that provides basic transport services.

time-uncritical communication of large data

caller.

notification events.

multiple other parties.

needed access functionality.

*Applies to:* FO *Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00280\)](#page-8-1)*

*Type:* valid

*Applies to:* FO *Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00280\)](#page-8-1)*

**cols underneath** d

*Type:* valid

*Applies to:* FO *Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00280\)](#page-8-1)*

*Type:* valid

*Supporting*

**lengths** d

13 of 25

*Supporting*

*Supporting*

*Use Case:* Some application transmit small data chunks, other transmit large data chunks.

<span id="page-13-0"></span>**[RS\_SOMEIP\_00012] SOME/IP protocol shall support session handling** d

*Description:* SOME/IP protocol shall support session handling and provide a mechanism to

<span id="page-13-1"></span>**[RS\_SOMEIP\_00014] SOME/IP protocol shall support handling of protocol errors**

*Description:* SOME/IP protocol shall support handling of protocol errors on receiver side and

*Rationale:* Any mismatch between received and expected message on receiver side could

<span id="page-13-2"></span>**[RS\_SOMEIP\_00051] SOME/IP protocol shall provide support for segmented**

— AUTOSAR CONFIDENTIAL —

Document ID 800: AUTOSAR\_RS\_SOMEIPProtocol

Errors which are a consequence of faulty configuration (either sender or receiver side) can be recognized on receiver side. Recevied data are not handed over from the communication stack to the receiving applications if they

define checks to be performed by the receiver.

lead to an erroneous behavior.

are not expected by an application.

*Rationale:* Session handling is used to distinguish multiple parallel communications between the same parties for the same service. *Use Case:* One client issues multiple RPCs which get handled separately and the responses are correctly assigned to the requests.

distinguish multiple parallel communications between the same parties.

*Applies to:* FO *Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00280\)](#page-8-1)*

*Type:* valid

*Applies to:* FO *Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00280\)](#page-8-1)*

**on receiver side** d

*Use Case:*

*Supporting*

14 of 25

*Type:* valid

*Applies to:* FO *Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00280\)](#page-8-1)*

**transmission of large data** d

*Type:* valid

*Supporting*

*Supporting*

Length of data sent by the same application can vary during execution.

SOME/IP protocol shall provide support for segmented transmission of large data. The sender shall be able to split one large message into multiple smaller segments. These are transported to the receiver. The receiver shall be able to

Time critical data can't be transmitted over TCP but UDP has to be used. UDP has a maximum packet length of 4KB. IP Fragmentation can only be used until

segmentation. For these cases segmentation needs to be done by SOME/IP

65KB. So, no existing technology provides suitable possibilities of

<span id="page-14-1"></span>**[RS\_SOMEIP\_00019] SOME/IP protocol shall identify services using unique iden-**

*Description:* SOME/IP protocol shall identify services using vehicle-wide unique identifiers

<span id="page-14-2"></span>**[RS\_SOMEIP\_00015] SOME/IP protocol shall support multiple instances of a ser-**

*Description:* SOME/IP protocol shall support multiple instances of a service for services

*Rationale:* One system design might provide one service with multiple instances, another

system design might define multiple services with one instance each.

instance if the provider of one service instance suffers a failure.

— AUTOSAR CONFIDENTIAL —

The same service is provided by multiple parties in the vehicle to enable fail-over-handling which enables the subscribers to switch to another service

Document ID 800: AUTOSAR\_RS\_SOMEIPProtocol

which provide the same functionality.

reassemble the original message.

and not by the application itself. *Use Case:* Time critical transmission of data larger than 65KB

*Rationale:* It is necessary to distinguish services vehicle wide.

*Use Case:* Discovery of a specific service.

*Description:*

*Rationale:*

*Supporting*

*Applies to:* FO *Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00280\)](#page-8-1)*

<span id="page-14-0"></span>**4.2 Services**

*Type:* valid

*Applies to:* FO *Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00280\)](#page-8-1)*

*Type:* valid

*Applies to:* FO *Dependencies:* –

*Supporting*

**vice** d

*Use Case:*

15 of 25

**tifiers** d

<span id="page-15-0"></span>**[RS\_SOMEIP\_00016] SOME/IP protocol shall support combining multiple RPC**

<span id="page-15-1"></span>**[RS\_SOMEIP\_00017] SOME/IP protocol shall support grouping events into event-**

*Rationale:* If events are provided by the same party, a grouping into an eventgroup enables more efficient service subscriptions. *Use Case:* A large number of related events is provided by the same party.

<span id="page-15-2"></span>**[RS\_SOMEIP\_00018] SOME/IP protocol shall support grouping fields in event-**

*Rationale:* If fields are provided by the same party, a grouping into an eventgroup enables

— AUTOSAR CONFIDENTIAL —

more efficient service subscriptions.

SOME/IP protocol shall support grouping fields of the same provider in

eventgroups to enable subscriptions to all fields of a specific eventgroup in one

Document ID 800: AUTOSAR\_RS\_SOMEIPProtocol

SOME/IP protocol shall support grouping events of the same provider into eventgroups to enable subscriptions to all events of a specific eventgroup in

themselves shall be usable on its own.

*Use Case:* Combination of functionality which is always used together.

SOME/IP protocol shall support combining multiple RPC methods, events and fields in one service. Functionality based on services (e.g service discovery) shall treat them together but the encapsulated RPC methods, events and fields

If functionality is often used together or other reasons for grouping exist from architectural point of view, it is not suitable to provide an own service per

*Supporting*

*Description:*

*Rationale:*

*Supporting*

**groups** d

*Description:*

*Supporting*

**groups** d

16 of 25

*Description:*

*Material:* –

c*[\(RS\\_Main\\_00280\)](#page-8-1)*

*Type:* valid

*Applies to:* FO *Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00280\)](#page-8-1)*

*Type:* valid

*Applies to:* FO *Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00280\)](#page-8-1)*

*Type:* valid

step.

**methods, events and fields in one service** d

functionality.

one step.

*Use Case:* A large number of related fields is provided by the same party.

<span id="page-16-0"></span>**[RS\_SOMEIP\_00021] SOME/IP protocol shall identify RPC methods of services**

*Description:* SOME/IP protocol shall identify RPC methods, getters of fields and setters of fields using identifiers which are unique for that service. *Rationale:* Methods, getters and setters within one service needs to be distinguishable from other methods, getters or setter within the same service.

<span id="page-16-1"></span>**[RS\_SOMEIP\_00022] SOME/IP protocol shall identify events of services using**

*Description:* SOME/IP protocol shall identify events and notifiers of fields using identifiers

*Rationale:* An event within one service needs to be distinguishable from the other events

<span id="page-16-2"></span>**[RS\_SOMEIP\_00023] SOME/IP protocol shall identify event groups of services**

*Description:* SOME/IP protocol shall identify event groups of services using identifiers which

— AUTOSAR CONFIDENTIAL —

Document ID 800: AUTOSAR\_RS\_SOMEIPProtocol

*Rationale:* An event group within one service needs to be distinguishable from the other

which are unique for that service.

within the same service. *Use Case:* Services which consist of more than one event.

are unique for that service.

event groups within the same service. *Use Case:* Services which consist of more than one event group.

*Use Case:* Services which consist of more than one method, getter or setter.

*Applies to:* FO *Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00280\)](#page-8-1)*

**using unique identifiers** d

*Type:* valid

*Applies to:* FO *Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00280\)](#page-8-1)*

**unique identifiers** d

*Type:* valid

*Applies to:* FO *Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00280\)](#page-8-1)*

**using unique identifiers** d

*Type:* valid

*Supporting*

17 of 25

*Supporting*

*Supporting*

*Applies to:* FO *Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00280\)](#page-8-1)*

*Type:* valid

*Applies to:* FO *Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00280\)](#page-8-1)*

*Type:* valid

*Applies to:* FO *Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00280\)](#page-8-1)*

*Type:* valid

**of an RPC using unique identifiers** d

<span id="page-17-2"></span>**4.3 On Wire Representation**

*Supporting*

*Rationale:*

*Supporting*

**sages** d

18 of 25

<span id="page-17-0"></span>**[RS\_SOMEIP\_00024] SOME/IP protocol shall define reserved identifiers** d

identifiers cannot be used for normal services.

*Use Case:* Service discovery of non-SOME/IP services

*Description:* SOME/IP protocol shall define reserved identifiers for special services. These

*Rationale:* For compatibility reasons a range of reserved IDs needs be defined. This can

<span id="page-17-1"></span>**[RS\_SOMEIP\_00025] SOME/IP protocol shall support the identification of callers**

*Description:* SOME/IP protocol shall support the identification of callers of an RPC using identifiers which are unique for the RPC in the system.

*Use Case:* Calling an RPC method from multiple callers which are located on one or

<span id="page-17-3"></span>**[RS\_SOMEIP\_00027] SOME/IP protocol shall define the header layout of mes-**

— AUTOSAR CONFIDENTIAL —

Document ID 800: AUTOSAR\_RS\_SOMEIPProtocol

assign the response correctly to the request.

multiple remote machines.

be used later on by OEMs without interfering with the rest of the services.

Callers need to be identified if multiple callers on the same ECU which are using the same socket connection use the same RPC method to be able to

*Supporting*

*Description:* SOME/IP protocol shall define the header layout of messages for a respective

<span id="page-18-0"></span>**[RS\_SOMEIP\_00028] SOME/IP protocol shall specify the serialization algorithm**

the machine-specific memory representation to a common

*Rationale:* The memory representation of data heavily depends on processor architecture

<span id="page-18-1"></span>**[RS\_SOMEIP\_00029] SOME/IP protocol shall specify how data in the payload are**

<span id="page-18-2"></span>**[RS\_SOMEIP\_00026] SOME/IP protocol shall define the endianness of header**

— AUTOSAR CONFIDENTIAL —

includes the start of primitive data types and gaps between them.

Some architectures allow a faster access to data which are aligned in memory. If speed matters, it is useful to be able to influence the alignment and optimize

Document ID 800: AUTOSAR\_RS\_SOMEIPProtocol

*Description:* SOME/IP protocol shall specify how data in the payload are aligned. This

*Use Case:* Fast access to serialized representation of structured data types.

*Use Case:* Communication of payload between communication partners using different

SOME/IP protocol shall specify the serialization algorithm for data to convert

and compiler settings which differ between the machine in the vehicle.

*Rationale:* The layout of the header needs to be understood by the communication

version.

partners.

*Applies to:* FO *Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00280\)](#page-8-1)*

*Type:* valid

*Applies to:* FO *Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00280\)](#page-8-1)*

*Type:* valid

*Applies to:* FO *Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00280\)](#page-8-1)*

**and payload** d

19 of 25

*Supporting*

**for data** d

*Description:*

*Supporting*

**aligned** d

*Rationale:*

*Supporting*

*Use Case:* Communication between different parties.

network-representation.

processor architectures.

the accesses.

SOME/IP protocol shall define the endianness of data representation in header and payload. The communication partners shall use that endianness on the

*Rationale:* If machines with different endianness communicate with each other, the format

<span id="page-19-0"></span>**[RS\_SOMEIP\_00030] SOME/IP protocol shall support transporting integer data**

*Description:* SOME/IP protocol shall support transporting integer data types, signed and

*Rationale:* For the specification of a serialization algorithm of SOME/IP, a set of basic data

<span id="page-19-1"></span>**[RS\_SOMEIP\_00031] SOME/IP protocol shall support transporting boolean data**

*Rationale:* For the specification of a serialization algorithm of SOME/IP, a set of basic data

<span id="page-19-2"></span>**[RS\_SOMEIP\_00032] SOME/IP protocol shall support transporting float data**

— AUTOSAR CONFIDENTIAL —

Document ID 800: AUTOSAR\_RS\_SOMEIPProtocol

on the network needs to be defined.

unsigned of 8, 16 and 32 bit length.

types needs to be supported by SOME/IP.

*Description:* SOME/IP protocol shall support transporting boolean data type.

types needs to be supported by SOME/IP.

*Use Case:* A little-endian machine communicates with a big-endian machine.

*Type:* valid

*Applies to:* FO *Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00280\)](#page-8-1)*

*Type:* valid

*Applies to:* FO *Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00280\)](#page-8-1)*

*Type:* valid

*Applies to:* FO *Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00280\)](#page-8-1)*

*Type:* valid

*Supporting*

**types** d

20 of 25

*Supporting*

**type** d

network.

*Use Case:* Communication of c-data types

*Use Case:* Communication of boolean values.

*Description:*

*Supporting*

**types** d

*Description:* SOME/IP protocol shall support transporting float data types kown as *single* and *double* (defined in IEEE 754 [\[3\]](#page-24-3) as *binary32* and *binary64*) *Rationale:* For the specification of a serialization algorithm of SOME/IP, a set of basic data

<span id="page-20-0"></span>**[RS\_SOMEIP\_00033] SOME/IP protocol shall support transporting structured**

*Rationale:* For the specification of a serialization algorithm of SOME/IP, a set of data types

<span id="page-20-1"></span>**[RS\_SOMEIP\_00034] SOME/IP protocol shall support transporting union data**

*Rationale:* For the specification of a serialization algorithm of SOME/IP, a set of data types

<span id="page-20-2"></span>**[RS\_SOMEIP\_00035] SOME/IP protocol shall support transporting one-**

— AUTOSAR CONFIDENTIAL —

Document ID 800: AUTOSAR\_RS\_SOMEIPProtocol

*Description:* SOME/IP protocol shall support transporting union data types where the concrete data type is determined during execution.

*Use Case:* Communication of data with the possibility to choose representation

needs to be supported by SOME/IP.

dynamically.

**dimensional and multi-dimensional array data types** d

SOME/IP protocol shall support transporting structured data types which can consist of one or multiple structured data types of fixed or variable size and/or

types needs to be supported by SOME/IP.

*Use Case:* Communication of c-data types

primitive data types.

needs to be supported by SOME/IP.

*Use Case:* Consistent communication of more than one primitive data type.

*Applies to:* FO *Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00280\)](#page-8-1)*

*Type:* valid

*Applies to:* FO *Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00280\)](#page-8-1)*

*Type:* valid

*Applies to:* FO *Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00280\)](#page-8-1)*

*Supporting*

21 of 25

*Supporting*

**data types** d

*Description:*

*Supporting*

**types** d

*Type:* valid

*Applies to:* FO *Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00280\)](#page-8-1)*

**types with a fixed length** d

type.

type.

*Type:* valid

*Applies to:* FO *Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00280\)](#page-8-1)*

**types with flexible length** d

*Type:* valid

*Applies to:* FO *Dependencies:* –

*Material:* –

<span id="page-21-2"></span>c*[\(RS\\_Main\\_00280\)](#page-8-1)*

*Supporting*

*Description:*

*Supporting*

22 of 25

*Supporting*

*Description:* SOME/IP protocol shall support transporting one-dimensional and

*Rationale:* For the specification of a serialization algorithm of SOME/IP, a set of data types

<span id="page-21-0"></span>**[RS\_SOMEIP\_00036] SOME/IP protocol shall support transporting array data**

*Description:* SOME/IP protocol shall support transporting array data types with a fixed length which represent the fixed number of array elements. *Rationale:* For the specification of a serialization algorithm of SOME/IP, a set of data types

*Use Case:* Consistent communication of a specific number of data elements of the same

<span id="page-21-1"></span>**[RS\_SOMEIP\_00037] SOME/IP protocol shall support transporting array data**

maximum number of data elements shall be provided. *Rationale:* For the specification of a serialization algorithm of SOME/IP, a set of data types

*Use Case:* Consistent communication of a variable number of data elements of the same

— AUTOSAR CONFIDENTIAL —

Document ID 800: AUTOSAR\_RS\_SOMEIPProtocol

needs to be supported by SOME/IP.

SOME/IP protocol shall support transporting one-dimensional and

multi-dimensional array data types with flexible number of data elements. A

*Use Case:* Consistent communication of more than one data element of the same type.

multi-dimensional array data types.

needs to be supported by SOME/IP.

needs to be supported by SOME/IP.

**[RS\_SOMEIP\_00038] SOME/IP protocol shall support transporting string types**

*Description:* SOME/IP protocol shall support transporting string types with a fixed length. *Rationale:* For the specification of a serialization algorithm of SOME/IP, a set of data types

<span id="page-22-0"></span>**[RS\_SOMEIP\_00039] SOME/IP protocol shall support transporting string data**

*Rationale:* For the specification of a serialization algorithm of SOME/IP, a set of data types

<span id="page-22-1"></span>**[RS\_SOMEIP\_00040] SOME/IP protocol shall support providing the length of a**

*Description:* SOME/IP protocol shall support providing the overall length of a serialized data

*Use Case:* Backward compatible extension of structs by adding additional elements at the

<span id="page-22-2"></span>**[RS\_SOMEIP\_00050] SOME/IP protocol shall support serialization of extensible**

— AUTOSAR CONFIDENTIAL —

*Rationale:* The length information can be used to determine the start of the following

element in the payload without the need of parsing the content of the element.

serialized data element without parsing data or knowing the internal structure.

Document ID 800: AUTOSAR\_RS\_SOMEIPProtocol

*Description:* SOME/IP protocol shall support transporting string data types with flexible

length. A maximum length shall be provided.

needs to be supported by SOME/IP.

needs to be supported by SOME/IP.

**with a fixed length** d

*Type:* valid

*Applies to:* FO *Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00280\)](#page-8-1)*

**types with flexible length** d

*Type:* valid

*Applies to:* FO *Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00280\)](#page-8-1)*

*Type:* valid

*Applies to:* FO *Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00280\)](#page-8-1)*

*Supporting*

**data structs** d

23 of 25

*Supporting*

*Supporting*

*Use Case:* Communication of strings.

*Use Case:* Communication of strings.

**serialized data element in the payload** d

end.

SOME/IP shall support serialization of structs with tagged data elements in order to support optional elements and easy extensibility of an interface

length field allows that during deserialization unknown elements can be

*Use Case:* Serialization of Structured Datatypes with Identifier and optional Members.

— AUTOSAR CONFIDENTIAL —

Document ID 800: AUTOSAR\_RS\_SOMEIPProtocol

definition. The tags serve as identifiers for the individual element. An additional

Allow compact transmission of complex data structures with optional elements, allow compatible extension of existing interfaces without recompilation of

*Type:* draft

*Applies to:* FO *Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00280\)](#page-8-1)*

skipped.

existing code.

*Description:*

*Rationale:*

*Supporting*

24 of 25

<span id="page-24-0"></span>**5 References**

**Bibliography**

<span id="page-24-2"></span>[2] Glossary

25 of 25

<span id="page-24-1"></span>[1] Standardization Template

AUTOSAR\_TR\_Glossary

AUTOSAR\_TPS\_StandardizationTemplate

<span id="page-24-3"></span>[3] IEEE Standard for Floating-Point Arithmetic (IEEE Std 754-2008)

— AUTOSAR CONFIDENTIAL —

Document ID 800: AUTOSAR\_RS\_SOMEIPProtocol