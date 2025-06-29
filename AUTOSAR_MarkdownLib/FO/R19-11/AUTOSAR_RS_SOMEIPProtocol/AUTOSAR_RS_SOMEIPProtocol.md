**Document Title** Requirements on SOME/IP

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of AUTOSAR Standard** Foundation

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Part of Standard Release** R19-11

2019-11-28 R19-11

2019-03-29 1.5.1

2018-10-31 1.5.0

2018-03-29 1.4.0

2017-12-08 1.3.0

2017-10-27 1.2.0

2017-03-31 1.1.0

2016-11-30 1.0.0

1 of 27

**Document Identification No** 800

Protocol

**Document Change History**

• No content changes

Final to published

• No content changes

• No content changes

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

• Changed Document Status from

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

2 of 27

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

[\[RS\\_SOMEIP\\_00042\] SOME/IP protocol shall support unicast and mul-](#page-11-0)

[\[RS\\_SOMEIP\\_00006\] SOME/IP protocol shall support uni-directional](#page-11-1)

[\[RS\\_SOMEIP\\_00007\] SOME/IP protocol shall support bi-directional](#page-11-2)

[\[RS\\_SOMEIP\\_00008\] SOME/IP protocol shall support error handling of](#page-12-0)

[\[RS\\_SOMEIP\\_00009\] SOME/IP protocol shall support field communica-](#page-12-1)

[\[RS\\_SOMEIP\\_00010\] SOME/IP protocol shall support different trans-](#page-13-0)

[\[RS\\_SOMEIP\\_00011\] SOME/IP protocol shall support messages of dif-](#page-13-1)

[\[RS\\_SOMEIP\\_00014\] SOME/IP protocol shall support handling of pro-](#page-14-0)

[\[RS\\_SOMEIP\\_00051\] SOME/IP protocol shall provide support for seg-](#page-14-1)

[4.2 Services](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [\[RS\\_SOMEIP\\_00019\] SOME/IP protocol shall identify services using](#page-15-1)

[\[RS\\_SOMEIP\\_00015\] SOME/IP protocol shall support multiple in-](#page-15-2)

— AUTOSAR CONFIDENTIAL —

[\[RS\\_SOMEIP\\_00012\] SOME/IP protocol shall support session handling](#page-13-2) 14

[communication](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 10

[ple versions of the protocol](#page-9-3) . . . . . . . . . . . . . . . . . . . 10

[ple versions of a service interface](#page-9-4) . . . . . . . . . . . . . . . 10

[cation](#page-10-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11

[gies for event communication](#page-10-1) . . . . . . . . . . . . . . . . . . 11

[ticast based event communication](#page-11-0) . . . . . . . . . . . . . . . 12

[RPC communication](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . 12

[RPC communication](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . 12

[RPC communication](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . 13

[tion](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13

[port protocols underneath](#page-13-0) . . . . . . . . . . . . . . . . . . . . 14

[ferent lengths](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 14

[tocol errors on receiver side](#page-14-0) . . . . . . . . . . . . . . . . . . 15

[mented transmission of large data](#page-14-1) . . . . . . . . . . . . . . . 15

[unique identifiers](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . 16

[stances of a service](#page-15-2) . . . . . . . . . . . . . . . . . . . . . . . 16

Document ID 800: AUTOSAR\_RS\_SOMEIPProtocol

[1.1 Document Conventions](#page-6-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 7

**Table of Contents**

3 of 27

[\[RS\\_SOMEIP\\_00016\] SOME/IP protocol shall support combining multi-](#page-16-0)

[\[RS\\_SOMEIP\\_00017\] SOME/IP protocol shall support grouping events](#page-16-1)

[\[RS\\_SOMEIP\\_00018\] SOME/IP protocol shall support grouping fields in](#page-17-0)

[\[RS\\_SOMEIP\\_00021\] SOME/IP protocol shall identify RPC methods of](#page-17-1)

[\[RS\\_SOMEIP\\_00022\] SOME/IP protocol shall identify events of services](#page-17-2)

[\[RS\\_SOMEIP\\_00023\] SOME/IP protocol shall identify event groups of](#page-18-0)

[\[RS\\_SOMEIP\\_00025\] SOME/IP protocol shall support the identification](#page-18-2)

[4.3 On Wire Representation](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [\[RS\\_SOMEIP\\_00027\] SOME/IP protocol shall define the header layout](#page-19-1)

[\[RS\\_SOMEIP\\_00028\] SOME/IP protocol shall specify the serialization](#page-19-2)

[\[RS\\_SOMEIP\\_00029\] SOME/IP protocol shall specify how data in the](#page-20-0)

[\[RS\\_SOMEIP\\_00026\] SOME/IP protocol shall define the endianness of](#page-20-1)

[\[RS\\_SOMEIP\\_00030\] SOME/IP protocol shall support transporting inte-](#page-21-0)

[\[RS\\_SOMEIP\\_00031\] SOME/IP protocol shall support transporting](#page-21-1)

[\[RS\\_SOMEIP\\_00032\] SOME/IP protocol shall support transporting float](#page-21-2)

[\[RS\\_SOMEIP\\_00033\] SOME/IP protocol shall support transporting](#page-22-0)

[\[RS\\_SOMEIP\\_00034\] SOME/IP protocol shall support transporting](#page-22-1)

[\[RS\\_SOMEIP\\_00035\] SOME/IP protocol shall support transporting one-](#page-23-0)

[\[RS\\_SOMEIP\\_00036\] SOME/IP protocol shall support transporting ar-](#page-23-1)

[\[RS\\_SOMEIP\\_00037\] SOME/IP protocol shall support transporting ar-](#page-23-2)

[\[RS\\_SOMEIP\\_00038\] SOME/IP protocol shall support transporting](#page-24-0)

[\[RS\\_SOMEIP\\_00039\] SOME/IP protocol shall support transporting](#page-24-1)

[\[RS\\_SOMEIP\\_00040\] SOME/IP protocol shall support providing the](#page-25-0)

— AUTOSAR CONFIDENTIAL —

4 of 27

[\[RS\\_SOMEIP\\_00024\] SOME/IP protocol shall define reserved identifiers](#page-18-1) 19

[ple RPC methods, events and fields in one service](#page-16-0) . . . . . . 17

[into eventgroups](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . 17

[eventgroups](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 18

[services using unique identifiers](#page-17-1) . . . . . . . . . . . . . . . . 18

[using unique identifiers](#page-17-2) . . . . . . . . . . . . . . . . . . . . . 18

[services using unique identifiers](#page-18-0) . . . . . . . . . . . . . . . . 19

[of callers of an RPC using unique identifiers](#page-18-2) . . . . . . . . . 20

[of messages](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 20

[algorithm for data](#page-19-2) . . . . . . . . . . . . . . . . . . . . . . . . 20

[payload are aligned](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . 21

[header and payload](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . 21

[ger data types](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 22

[boolean data type](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . . . 22

[data types](#page-21-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22

[structured data types](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . 23

[union data types](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . . 23

[dimensional and multi-dimensional array data types](#page-23-0) . . . . . 24

[ray data types with a fixed length](#page-23-1) . . . . . . . . . . . . . . . . 24

[ray data types with flexible length](#page-23-2) . . . . . . . . . . . . . . . . 24

[string types with a fixed length](#page-24-0) . . . . . . . . . . . . . . . . . 25

[string data types with flexible length](#page-24-1) . . . . . . . . . . . . . . 25

[length of a serialized data element in the payload](#page-25-0) . . . . . . 26

Document ID 800: AUTOSAR\_RS\_SOMEIPProtocol

[\[RS\\_SOMEIP\\_00050\] SOME/IP protocol shall support serialization of](#page-25-1)

[5 References](#page-26-0) 27

— AUTOSAR CONFIDENTIAL —

Document ID 800: AUTOSAR\_RS\_SOMEIPProtocol

5 of 27

[extensible data structs](#page-25-1) . . . . . . . . . . . . . . . . . . . . . . 26

<span id="page-5-0"></span>**1 Scope of this document**

based communication.

ble

6 of 27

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

([\[1\]](#page-26-1)).

7 of 27

Traceability ([\[1\]](#page-26-1)).

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

— AUTOSAR CONFIDENTIAL —

Document ID 800: AUTOSAR\_RS\_SOMEIPProtocol

A uni-directional data transmission that is only invoked on changes or cyclically and is sent from the producer of data to

<span id="page-7-0"></span>**2 Acronyms and Abbreviations**

**Abbreviation / Acronym: Description:**

Event

8 of 27

specification that are not included in the [\[2,](#page-26-2) AUTOSAR glossary].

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

[\[RS\\_SOMEIP\\_00002\]](#page-9-2) [\[RS\\_SOMEIP\\_00003\]](#page-9-4) [\[RS\\_SOMEIP\\_00004\]](#page-10-0) [\[RS\\_SOMEIP\\_00005\]](#page-10-1) [\[RS\\_SOMEIP\\_00006\]](#page-11-1) [\[RS\\_SOMEIP\\_00007\]](#page-11-2) [\[RS\\_SOMEIP\\_00008\]](#page-12-0) [\[RS\\_SOMEIP\\_00009\]](#page-12-1) [\[RS\\_SOMEIP\\_00010\]](#page-13-0) [\[RS\\_SOMEIP\\_00011\]](#page-13-1) [\[RS\\_SOMEIP\\_00012\]](#page-13-2) [\[RS\\_SOMEIP\\_00014\]](#page-14-0) [\[RS\\_SOMEIP\\_00015\]](#page-15-2) [\[RS\\_SOMEIP\\_00016\]](#page-16-0) [\[RS\\_SOMEIP\\_00017\]](#page-16-1) [\[RS\\_SOMEIP\\_00018\]](#page-17-0) [\[RS\\_SOMEIP\\_00019\]](#page-15-1) [\[RS\\_SOMEIP\\_00021\]](#page-17-1) [\[RS\\_SOMEIP\\_00022\]](#page-17-2) [\[RS\\_SOMEIP\\_00023\]](#page-18-0) [\[RS\\_SOMEIP\\_00024\]](#page-18-1) [\[RS\\_SOMEIP\\_00025\]](#page-18-2) [\[RS\\_SOMEIP\\_00026\]](#page-20-1) [\[RS\\_SOMEIP\\_00027\]](#page-19-1) [\[RS\\_SOMEIP\\_00028\]](#page-19-2) [\[RS\\_SOMEIP\\_00029\]](#page-20-0) [\[RS\\_SOMEIP\\_00030\]](#page-21-0) [\[RS\\_SOMEIP\\_00031\]](#page-21-1) [\[RS\\_SOMEIP\\_00032\]](#page-21-2) [\[RS\\_SOMEIP\\_00033\]](#page-22-0) [\[RS\\_SOMEIP\\_00034\]](#page-22-1) [\[RS\\_SOMEIP\\_00035\]](#page-23-0) [\[RS\\_SOMEIP\\_00036\]](#page-23-1) [\[RS\\_SOMEIP\\_00037\]](#page-23-2) [\[RS\\_SOMEIP\\_00038\]](#page-24-0) [\[RS\\_SOMEIP\\_00039\]](#page-24-1) [\[RS\\_SOMEIP\\_00040\]](#page-25-0) [\[RS\\_SOMEIP\\_00041\]](#page-9-3) [\[RS\\_SOMEIP\\_00042\]](#page-11-0) [\[RS\\_SOMEIP\\_00050\]](#page-25-1) [\[RS\\_SOMEIP\\_00051\]](#page-14-1)

<span id="page-8-0"></span>**3 Requirements Tracing**

9 of 27

The following table references the requirements fulfilled by this document:

automotive communication protocols

— AUTOSAR CONFIDENTIAL —

Document ID 800: AUTOSAR\_RS\_SOMEIPProtocol

**Feature Description Satisfied by**

<span id="page-8-1"></span>**[RS\_Main\_00280]** AUTOSAR shall support standardized

<span id="page-9-2"></span>**[RS\_SOMEIP\_00002] SOME/IP protocol shall provide service-based communica-**

*Use Case:* Communication between partners is not statically defined during system design

<span id="page-9-3"></span>**[RS\_SOMEIP\_00041] SOME/IP protocol shall provide support of multiple ver-**

*Description:* SOME/IP protocol shall provide support of multiple versions of the protocol to distinguish the version of the messages on the network. *Rationale:* A version is needed to be able to distinguish SOME/IP messages of different versions with different structure in header or payload.

*Use Case:* Backward incompatible extension and modifications of SOME/IP where both the old and the new protocol are used within the same network.

<span id="page-9-4"></span>**[RS\_SOMEIP\_00003] SOME/IP protocol shall provide support of multiple ver-**

— AUTOSAR CONFIDENTIAL —

Document ID 800: AUTOSAR\_RS\_SOMEIPProtocol

*Description:* SOME/IP protocol shall provide service-based communication where communication paths are established during runtime.

*Rationale:* Service-based communication allows a communication which was not

predefined during system design phase.

<span id="page-9-0"></span>**4 Requirements**

*Type:* valid

*AppliesTo:* FO *Dependencies:* –

c*[\(RS\\_Main\\_00280\)](#page-8-1)*

**sions of the protocol** d

*Type:* valid

*AppliesTo:* FO *Dependencies:* –

c*[\(RS\\_Main\\_00280\)](#page-8-1)*

–

**sions of a service interface** d

*Supporting Material:*

10 of 27

*Supporting Material:*

phase.

–

<span id="page-9-1"></span>**4.1 General**

**tion** d

*Type:* valid

*AppliesTo:* FO *Dependencies:* –

c*[\(RS\\_Main\\_00280\)](#page-8-1)*

*Type:* valid

*AppliesTo:* FO *Dependencies:* –

c*[\(RS\\_Main\\_00280\)](#page-8-1)*

**event communication** d

*Type:* valid

*AppliesTo:* FO *Dependencies:* –

*Description:*

*Use Case:*

11 of 27

*Supporting Material:*

–

the network.

has changed

during runtime

–

*Supporting Material:*

*Description:* SOME/IP protocol shall provide support of multiple versions of a service

*Use Case:* Backward-incompatible changes of a service interface.

interface to detect incompatible changes of the service interface.

*Rationale:* The communication partners need to distinguish different versions of a service.

<span id="page-10-0"></span>**[RS\_SOMEIP\_00004] SOME/IP protocol shall support event communication** d

*Description:* SOME/IP protocol shall support event communication which is a uni-directional communication that is produced and sent by the service provider.

*Rationale:* Event based communication needs to be considered in the communication over

<span id="page-10-1"></span>**[RS\_SOMEIP\_00005] SOME/IP protocol shall support different strategies for**

5

— AUTOSAR CONFIDENTIAL —

*Rationale:* Different data need to be communicated on different conditions

SOME/IP protocol shall support different update strategies for event

communication to enable communication on a cyclic base or when the value

Some event-based data need to be communicated only on changes, other are communicated in cyclic manner, e.g, to avoid errors if ECUs were restarted

Document ID 800: AUTOSAR\_RS\_SOMEIPProtocol

*Use Case:* Communication of data which are produced on event-base, e.g gear-shifts.

4

<span id="page-11-0"></span>**[RS\_SOMEIP\_00042] SOME/IP protocol shall support unicast and multicast**

<span id="page-11-1"></span>**[RS\_SOMEIP\_00006] SOME/IP protocol shall support uni-directional RPC com-**

*Description:* SOME/IP protocol shall support uni-directional RPC communication which

*Use Case:* Execution of RPCs where the caller is only interested in triggering the RPC but

<span id="page-11-2"></span>**[RS\_SOMEIP\_00007] SOME/IP protocol shall support bi-directional RPC commu-**

— AUTOSAR CONFIDENTIAL —

Document ID 800: AUTOSAR\_RS\_SOMEIPProtocol

*Rationale:* If the caller does not need to be informed about the result of an RPC,

uni-directional communication suffices.

triggers the execution of an RPC without informing the caller about the result

SOME/IP protocol shall support unicast and multicast based event

communication and automated switching between unicast and multicast based

Depending on the number of receiver unicast or multicast communication is more efficient. Unicast messages are a mechanism to hide data for certain receivers that do not need to spend processing resources on reception of unwanted data. Multicast allows to save bandwidth if many receivers shall

*Supporting Material:*

c*[\(RS\\_Main\\_00280\)](#page-8-1)*

*Type:* valid

*AppliesTo:* FO *Dependencies:* –

c*[\(RS\\_Main\\_00280\)](#page-8-1)*

*Type:* valid

*AppliesTo:* FO *Dependencies:* –

c*[\(RS\\_Main\\_00280\)](#page-8-1)*

*Supporting Material:*

**nication** d

12 of 27

–

in no result

–

*Description:*

*Rationale:*

*Supporting Material:*

**munication** d

–

**based event communication** d

on configurable threshold.

receive the same data.

*Use Case:* Number of subscribers drastically changes during runtime.

*Description:* SOME/IP protocol shall support bi-directional RPC communication and inform

<span id="page-12-0"></span>**[RS\_SOMEIP\_00008] SOME/IP protocol shall support error handling of RPC com-**

*Description:* SOME/IP protocol shall support error handling of RPC communication and communicate errors on callee side back to the caller.

*Use Case:* An RPC fails and the failure is considered at the error handling routine of the

<span id="page-12-1"></span>**[RS\_SOMEIP\_00009] SOME/IP protocol shall support field communication** d

*Description:* SOME/IP protocol shall support field communication with getters, setters and

*Rationale:* For properties held at a central party, this communication pattern provides the

*Use Case:* One party in the vehicle holds a central property which is set and/or used by

5

— AUTOSAR CONFIDENTIAL —

Document ID 800: AUTOSAR\_RS\_SOMEIPProtocol

*Rationale:* The caller needs to be able to react on remote errors of the callee.

*Rationale:* If the caller needs to be informed about the result of an RPC, it has to be

*Use Case:* Execution of RPCs and transporting the result back to the caller.

the caller about the result

communicated back to the caller.

*Type:* valid

*AppliesTo:* FO *Dependencies:* –

c*[\(RS\\_Main\\_00280\)](#page-8-1)*

*Type:* valid

*AppliesTo:* FO *Dependencies:* –

c*[\(RS\\_Main\\_00280\)](#page-8-1)*

*Type:* valid

*AppliesTo:* FO *Dependencies:* –

13 of 27

–

caller.

notification events.

multiple other parties.

needed access functionality.

–

*Supporting Material:*

**munication** d

*Supporting Material:*

4

<span id="page-13-0"></span>**[RS\_SOMEIP\_00010] SOME/IP protocol shall support different transport proto-**

*Rationale:* SOME/IP does not directly operate on IP but needs an transport protocol based

<span id="page-13-1"></span>**[RS\_SOMEIP\_00011] SOME/IP protocol shall support messages of different**

*Description:* SOME/IP protocol shall support messages of different lengths. The PDU size shall be variable based on the size of the data to transmit.

*Use Case:* Some application transmit small data chunks, other transmit large data chunks.

<span id="page-13-2"></span>**[RS\_SOMEIP\_00012] SOME/IP protocol shall support session handling** d

— AUTOSAR CONFIDENTIAL —

Document ID 800: AUTOSAR\_RS\_SOMEIPProtocol

Length of data sent by the same application can vary during execution.

*Use Case:* SOME/IP over UDP for time critical communication, SOME/IP over TCP for

SOME/IP protocol shall transport data based on TCP/IP and UDP/IP.

*Description:* SOME/IP protocol shall support different transport protocols underneath.

on IP that provides basic transport services.

time-uncritical communication of large data

*Supporting Material:*

c*[\(RS\\_Main\\_00280\)](#page-8-1)*

**cols underneath** d

*Type:* valid

*AppliesTo:* FO *Dependencies:* –

c*[\(RS\\_Main\\_00280\)](#page-8-1)*

*Type:* valid

*AppliesTo:* FO *Dependencies:* –

c*[\(RS\\_Main\\_00280\)](#page-8-1)*

–

*Supporting Material:*

14 of 27

–

*Rationale:* Message lengths are application specific.

*Supporting Material:*

**lengths** d

–

*Description:* SOME/IP protocol shall support session handling and provide a mechanism to

<span id="page-14-0"></span>**[RS\_SOMEIP\_00014] SOME/IP protocol shall support handling of protocol errors**

*Description:* SOME/IP protocol shall support handling of protocol errors on receiver side and

*Rationale:* Any mismatch between received and expected message on receiver side could

<span id="page-14-1"></span>**[RS\_SOMEIP\_00051] SOME/IP protocol shall provide support for segmented**

5

— AUTOSAR CONFIDENTIAL —

SOME/IP protocol shall provide support for segmented transmission of large data. The sender shall be able to split one large message into multiple smaller segments. These are transported to the receiver. The receiver shall be able to

Document ID 800: AUTOSAR\_RS\_SOMEIPProtocol

Errors which are a consequence of faulty configuration (either sender or receiver side) can be recognized on receiver side. Recevied data are not handed over from the communication stack to the receiving applications if they

define checks to be performed by the receiver.

lead to an erroneous behavior.

are not expected by an application.

reassemble the original message.

*Rationale:* Session handling is used to distinguish multiple parallel communications between the same parties for the same service. *Use Case:* One client issues multiple RPCs which get handled separately and the responses are correctly assigned to the requests.

distinguish multiple parallel communications between the same parties.

*Type:* valid

*AppliesTo:* FO *Dependencies:* –

c*[\(RS\\_Main\\_00280\)](#page-8-1)*

**on receiver side** d

*Use Case:*

*Supporting Material:*

*Type:* valid

*AppliesTo:* FO *Dependencies:* –

c*[\(RS\\_Main\\_00280\)](#page-8-1)*

**transmission of large data** d

*Type:* valid

*Description:*

15 of 27

–

–

*Supporting Material:*

4

<span id="page-15-1"></span>**[RS\_SOMEIP\_00019] SOME/IP protocol shall identify services using unique iden-**

*Description:* SOME/IP protocol shall identify services using vehicle-wide unique identifiers

<span id="page-15-2"></span>**[RS\_SOMEIP\_00015] SOME/IP protocol shall support multiple instances of a ser-**

*Description:* SOME/IP protocol shall support multiple instances of a service for services

*Rationale:* One system design might provide one service with multiple instances, another

5

— AUTOSAR CONFIDENTIAL —

system design might define multiple services with one instance each.

Document ID 800: AUTOSAR\_RS\_SOMEIPProtocol

which provide the same functionality.

and not by the application itself. *Use Case:* Time critical transmission of data larger than 65KB

*Rationale:* It is necessary to distinguish services vehicle wide.

*Use Case:* Discovery of a specific service.

–

65KB. So, no existing technology provides suitable possibilities of

Time critical data can't be transmitted over TCP but UDP has to be used. UDP has a maximum packet length of 4KB. IP Fragmentation can only be used until

segmentation. For these cases segmentation needs to be done by SOME/IP

*Rationale:*

*Supporting Material:*

*AppliesTo:* FO *Dependencies:* –

c*[\(RS\\_Main\\_00280\)](#page-8-1)*

<span id="page-15-0"></span>**4.2 Services**

*Type:* valid

*AppliesTo:* FO *Dependencies:* –

c*[\(RS\\_Main\\_00280\)](#page-8-1)*

*Type:* valid

*Supporting Material:*

**vice** d

16 of 27

**tifiers** d

–

4

<span id="page-16-0"></span>**[RS\_SOMEIP\_00016] SOME/IP protocol shall support combining multiple RPC**

<span id="page-16-1"></span>**[RS\_SOMEIP\_00017] SOME/IP protocol shall support grouping events into event-**

*Rationale:* If events are provided by the same party, a grouping into an eventgroup enables more efficient service subscriptions. *Use Case:* A large number of related events is provided by the same party.

5

— AUTOSAR CONFIDENTIAL —

Document ID 800: AUTOSAR\_RS\_SOMEIPProtocol

SOME/IP protocol shall support grouping events of the same provider into eventgroups to enable subscriptions to all events of a specific eventgroup in

themselves shall be usable on its own.

*Use Case:* Combination of functionality which is always used together.

SOME/IP protocol shall support combining multiple RPC methods, events and fields in one service. Functionality based on services (e.g service discovery) shall treat them together but the encapsulated RPC methods, events and fields

If functionality is often used together or other reasons for grouping exist from architectural point of view, it is not suitable to provide an own service per

instance if the provider of one service instance suffers a failure.

The same service is provided by multiple parties in the vehicle to enable fail-over-handling which enables the subscribers to switch to another service

*Use Case:*

*Supporting Material:*

*AppliesTo:* FO *Dependencies:* –

c*[\(RS\\_Main\\_00280\)](#page-8-1)*

*Type:* valid

*AppliesTo:* FO *Dependencies:* –

c*[\(RS\\_Main\\_00280\)](#page-8-1)*

*Type:* valid

*AppliesTo:* FO

*Description:*

*Rationale:*

*Supporting Material:*

**groups** d

17 of 27

*Description:*

–

**methods, events and fields in one service** d

functionality.

–

one step.

4

<span id="page-17-0"></span>**[RS\_SOMEIP\_00018] SOME/IP protocol shall support grouping fields in event-**

*Rationale:* If fields are provided by the same party, a grouping into an eventgroup enables

<span id="page-17-1"></span>**[RS\_SOMEIP\_00021] SOME/IP protocol shall identify RPC methods of services**

*Description:* SOME/IP protocol shall identify RPC methods, getters of fields and setters of fields using identifiers which are unique for that service. *Rationale:* Methods, getters and setters within one service needs to be distinguishable from other methods, getters or setter within the same service.

<span id="page-17-2"></span>**[RS\_SOMEIP\_00022] SOME/IP protocol shall identify events of services using**

— AUTOSAR CONFIDENTIAL —

Document ID 800: AUTOSAR\_RS\_SOMEIPProtocol

*Use Case:* Services which consist of more than one method, getter or setter.

more efficient service subscriptions.

*Use Case:* A large number of related fields is provided by the same party.

SOME/IP protocol shall support grouping fields of the same provider in

eventgroups to enable subscriptions to all fields of a specific eventgroup in one

*Dependencies:* –

c*[\(RS\\_Main\\_00280\)](#page-8-1)*

*Type:* valid

*AppliesTo:* FO *Dependencies:* –

c*[\(RS\\_Main\\_00280\)](#page-8-1)*

**using unique identifiers** d

*Type:* valid

*AppliesTo:* FO *Dependencies:* –

c*[\(RS\\_Main\\_00280\)](#page-8-1)*

**unique identifiers** d

18 of 27

–

*Supporting Material:*

–

step.

–

*Supporting Material:*

**groups** d

*Description:*

*Supporting Material:*

*Description:* SOME/IP protocol shall identify events and notifiers of fields using identifiers

*Rationale:* An event within one service needs to be distinguishable from the other events

<span id="page-18-0"></span>**[RS\_SOMEIP\_00023] SOME/IP protocol shall identify event groups of services**

*Description:* SOME/IP protocol shall identify event groups of services using identifiers which

*Rationale:* An event group within one service needs to be distinguishable from the other

<span id="page-18-1"></span>**[RS\_SOMEIP\_00024] SOME/IP protocol shall define reserved identifiers** d

identifiers cannot be used for normal services.

*Use Case:* Service discovery of non-SOME/IP services

*Description:* SOME/IP protocol shall define reserved identifiers for special services. These

*Rationale:* For compatibility reasons a range of reserved IDs needs be defined. This can

— AUTOSAR CONFIDENTIAL —

be used later on by OEMs without interfering with the rest of the services.

Document ID 800: AUTOSAR\_RS\_SOMEIPProtocol

which are unique for that service.

within the same service. *Use Case:* Services which consist of more than one event.

are unique for that service.

event groups within the same service. *Use Case:* Services which consist of more than one event group.

*Type:* valid

*AppliesTo:* FO *Dependencies:* –

c*[\(RS\\_Main\\_00280\)](#page-8-1)*

**using unique identifiers** d

*Type:* valid

*AppliesTo:* FO *Dependencies:* –

c*[\(RS\\_Main\\_00280\)](#page-8-1)*

*Type:* valid

*AppliesTo:* FO *Dependencies:* –

<span id="page-18-2"></span>c*[\(RS\\_Main\\_00280\)](#page-8-1)*

*Supporting Material:*

19 of 27

–

–

*Supporting Material:*

–

*Supporting Material:*

**[RS\_SOMEIP\_00025] SOME/IP protocol shall support the identification of callers**

*Description:* SOME/IP protocol shall support the identification of callers of an RPC using identifiers which are unique for the RPC in the system.

*Use Case:* Calling an RPC method from multiple callers which are located on one or

<span id="page-19-1"></span>**[RS\_SOMEIP\_00027] SOME/IP protocol shall define the header layout of mes-**

*Description:* SOME/IP protocol shall define the header layout of messages for a respective

<span id="page-19-2"></span>**[RS\_SOMEIP\_00028] SOME/IP protocol shall specify the serialization algorithm**

— AUTOSAR CONFIDENTIAL —

Document ID 800: AUTOSAR\_RS\_SOMEIPProtocol

*Rationale:* The layout of the header needs to be understood by the communication

assign the response correctly to the request.

multiple remote machines.

Callers need to be identified if multiple callers on the same ECU which are using the same socket connection use the same RPC method to be able to

**of an RPC using unique identifiers** d

–

<span id="page-19-0"></span>**4.3 On Wire Representation**

version.

partners.

–

*Use Case:* Communication between different parties.

*Type:* valid

*AppliesTo:* FO *Dependencies:* –

c*[\(RS\\_Main\\_00280\)](#page-8-1)*

*Type:* valid

*AppliesTo:* FO *Dependencies:* –

c*[\(RS\\_Main\\_00280\)](#page-8-1)*

*Supporting Material:*

**for data** d

20 of 27

*Rationale:*

*Supporting Material:*

**sages** d

SOME/IP protocol shall specify the serialization algorithm for data to convert

and compiler settings which differ between the machine in the vehicle.

the machine-specific memory representation to a common

*Rationale:* The memory representation of data heavily depends on processor architecture

<span id="page-20-0"></span>**[RS\_SOMEIP\_00029] SOME/IP protocol shall specify how data in the payload are**

<span id="page-20-1"></span>**[RS\_SOMEIP\_00026] SOME/IP protocol shall define the endianness of header**

*Rationale:* If machines with different endianness communicate with each other, the format

5

— AUTOSAR CONFIDENTIAL —

on the network needs to be defined.

includes the start of primitive data types and gaps between them.

Some architectures allow a faster access to data which are aligned in memory. If speed matters, it is useful to be able to influence the alignment and optimize

SOME/IP protocol shall define the endianness of data representation in header and payload. The communication partners shall use that endianness on the

Document ID 800: AUTOSAR\_RS\_SOMEIPProtocol

*Description:* SOME/IP protocol shall specify how data in the payload are aligned. This

*Use Case:* Fast access to serialized representation of structured data types.

*Use Case:* Communication of payload between communication partners using different

network-representation.

processor architectures.

*Type:* valid

*AppliesTo:* FO *Dependencies:* –

c*[\(RS\\_Main\\_00280\)](#page-8-1)*

*Type:* valid

*AppliesTo:* FO *Dependencies:* –

c*[\(RS\\_Main\\_00280\)](#page-8-1)*

*Type:* valid

**and payload** d

*Description:*

21 of 27

–

the accesses.

–

network.

*Description:*

*Supporting Material:*

**aligned** d

*Rationale:*

*Supporting Material:*

4

<span id="page-21-0"></span>**[RS\_SOMEIP\_00030] SOME/IP protocol shall support transporting integer data**

*Description:* SOME/IP protocol shall support transporting integer data types, signed and

*Rationale:* For the specification of a serialization algorithm of SOME/IP, a set of basic data

<span id="page-21-1"></span>**[RS\_SOMEIP\_00031] SOME/IP protocol shall support transporting boolean data**

*Rationale:* For the specification of a serialization algorithm of SOME/IP, a set of basic data

<span id="page-21-2"></span>**[RS\_SOMEIP\_00032] SOME/IP protocol shall support transporting float data**

— AUTOSAR CONFIDENTIAL —

Document ID 800: AUTOSAR\_RS\_SOMEIPProtocol

unsigned of 8, 16 and 32 bit length.

types needs to be supported by SOME/IP.

*Description:* SOME/IP protocol shall support transporting boolean data type.

types needs to be supported by SOME/IP.

*Use Case:* A little-endian machine communicates with a big-endian machine.

*AppliesTo:* FO *Dependencies:* –

c*[\(RS\\_Main\\_00280\)](#page-8-1)*

*Type:* valid

*AppliesTo:* FO *Dependencies:* –

c*[\(RS\\_Main\\_00280\)](#page-8-1)*

*Type:* valid

*AppliesTo:* FO *Dependencies:* –

c*[\(RS\\_Main\\_00280\)](#page-8-1)*

*Supporting Material:*

**types** d

22 of 27

*Supporting Material:*

**type** d

–

*Use Case:* Communication of c-data types

*Use Case:* Communication of boolean values.

–

–

*Supporting Material:*

**types** d

*Description:* SOME/IP protocol shall support transporting float data types kown as *single* and *double* (defined in IEEE 754 [\[3\]](#page-26-3) as *binary32* and *binary64*)

types needs to be supported by SOME/IP.

*Use Case:* Communication of c-data types

primitive data types.

needs to be supported by SOME/IP.

*Use Case:* Consistent communication of more than one primitive data type.

–

*Rationale:* For the specification of a serialization algorithm of SOME/IP, a set of basic data

<span id="page-22-0"></span>**[RS\_SOMEIP\_00033] SOME/IP protocol shall support transporting structured**

*Rationale:* For the specification of a serialization algorithm of SOME/IP, a set of data types

<span id="page-22-1"></span>**[RS\_SOMEIP\_00034] SOME/IP protocol shall support transporting union data**

*Rationale:* For the specification of a serialization algorithm of SOME/IP, a set of data types

5

— AUTOSAR CONFIDENTIAL —

Document ID 800: AUTOSAR\_RS\_SOMEIPProtocol

*Description:* SOME/IP protocol shall support transporting union data types where the concrete data type is determined during execution.

*Use Case:* Communication of data with the possibility to choose representation

needs to be supported by SOME/IP.

dynamically.

SOME/IP protocol shall support transporting structured data types which can consist of one or multiple structured data types of fixed or variable size and/or

*Type:* valid

*AppliesTo:* FO *Dependencies:* –

c*[\(RS\\_Main\\_00280\)](#page-8-1)*

*Type:* valid

*AppliesTo:* FO *Dependencies:* –

c*[\(RS\\_Main\\_00280\)](#page-8-1)*

*Type:* valid

*AppliesTo:* FO

–

*Supporting Material:*

**data types** d

*Description:*

*Supporting Material:*

**types** d

23 of 27

4

<span id="page-23-0"></span>**[RS\_SOMEIP\_00035] SOME/IP protocol shall support transporting one-**

*Rationale:* For the specification of a serialization algorithm of SOME/IP, a set of data types

<span id="page-23-1"></span>**[RS\_SOMEIP\_00036] SOME/IP protocol shall support transporting array data**

*Description:* SOME/IP protocol shall support transporting array data types with a fixed length which represent the fixed number of array elements. *Rationale:* For the specification of a serialization algorithm of SOME/IP, a set of data types

*Use Case:* Consistent communication of a specific number of data elements of the same

<span id="page-23-2"></span>**[RS\_SOMEIP\_00037] SOME/IP protocol shall support transporting array data**

— AUTOSAR CONFIDENTIAL —

Document ID 800: AUTOSAR\_RS\_SOMEIPProtocol

needs to be supported by SOME/IP.

*Use Case:* Consistent communication of more than one data element of the same type.

*Description:* SOME/IP protocol shall support transporting one-dimensional and

multi-dimensional array data types.

needs to be supported by SOME/IP.

*Dependencies:* –

c*[\(RS\\_Main\\_00280\)](#page-8-1)*

*Type:* valid

*AppliesTo:* FO *Dependencies:* –

c*[\(RS\\_Main\\_00280\)](#page-8-1)*

**types with a fixed length** d

*Type:* valid

*AppliesTo:* FO *Dependencies:* –

c*[\(RS\\_Main\\_00280\)](#page-8-1)*

**types with flexible length** d

*Supporting Material:*

24 of 27

–

type.

–

*Supporting Material:*

–

**dimensional and multi-dimensional array data types** d

*Supporting Material:*

SOME/IP protocol shall support transporting one-dimensional and

maximum number of data elements shall be provided.

needs to be supported by SOME/IP.

*Rationale:* For the specification of a serialization algorithm of SOME/IP, a set of data types

*Use Case:* Consistent communication of a variable number of data elements of the same

<span id="page-24-0"></span>**[RS\_SOMEIP\_00038] SOME/IP protocol shall support transporting string types**

*Description:* SOME/IP protocol shall support transporting string types with a fixed length.

needs to be supported by SOME/IP.

*Rationale:* For the specification of a serialization algorithm of SOME/IP, a set of data types

<span id="page-24-1"></span>**[RS\_SOMEIP\_00039] SOME/IP protocol shall support transporting string data**

*Description:* SOME/IP protocol shall support transporting string data types with flexible

*Rationale:* For the specification of a serialization algorithm of SOME/IP, a set of data types

5

— AUTOSAR CONFIDENTIAL —

Document ID 800: AUTOSAR\_RS\_SOMEIPProtocol

length. A maximum length shall be provided.

needs to be supported by SOME/IP.

multi-dimensional array data types with flexible number of data elements. A

*Type:* valid

*AppliesTo:* FO *Dependencies:* –

c*[\(RS\\_Main\\_00280\)](#page-8-1)*

**with a fixed length** d

*Type:* valid

*AppliesTo:* FO *Dependencies:* –

c*[\(RS\\_Main\\_00280\)](#page-8-1)*

**types with flexible length** d

*Type:* valid

*AppliesTo:* FO

25 of 27

*Supporting Material:*

type.

–

*Use Case:* Communication of strings.

*Use Case:* Communication of strings.

–

*Description:*

*Supporting Material:*

4

<span id="page-25-0"></span>**[RS\_SOMEIP\_00040] SOME/IP protocol shall support providing the length of a**

*Description:* SOME/IP protocol shall support providing the overall length of a serialized data

*Use Case:* Backward compatible extension of structs by adding additional elements at the

<span id="page-25-1"></span>**[RS\_SOMEIP\_00050] SOME/IP protocol shall support serialization of extensible**

*Use Case:* Serialization of Structured Datatypes with Identifier and optional Members.

— AUTOSAR CONFIDENTIAL —

SOME/IP shall support serialization of structs with tagged data elements in order to support optional elements and easy extensibility of an interface

length field allows that during deserialization unknown elements can be

definition. The tags serve as identifiers for the individual element. An additional

Allow compact transmission of complex data structures with optional elements, allow compatible extension of existing interfaces without recompilation of

Document ID 800: AUTOSAR\_RS\_SOMEIPProtocol

*Rationale:* The length information can be used to determine the start of the following

element in the payload without the need of parsing the content of the element.

serialized data element without parsing data or knowing the internal structure.

*Dependencies:* –

c*[\(RS\\_Main\\_00280\)](#page-8-1)*

*Type:* valid

*AppliesTo:* FO *Dependencies:* –

c*[\(RS\\_Main\\_00280\)](#page-8-1)*

*Type:* draft

*AppliesTo:* FO *Dependencies:* –

c*[\(RS\\_Main\\_00280\)](#page-8-1)*

**data structs** d

*Description:*

*Rationale:*

*Supporting Material:*

26 of 27

*Supporting Material:*

–

**serialized data element in the payload** d

end.

–

skipped.

–

existing code.

*Supporting Material:*

<span id="page-26-0"></span>**5 References**

<span id="page-26-1"></span>[1] Standardization Template

AUTOSAR\_TR\_Glossary

AUTOSAR\_TPS\_StandardizationTemplate

<span id="page-26-3"></span>[3] IEEE Standard for Floating-Point Arithmetic (IEEE Std 754-2008)

— AUTOSAR CONFIDENTIAL —

Document ID 800: AUTOSAR\_RS\_SOMEIPProtocol

**References**

<span id="page-26-2"></span>[2] Glossary

27 of 27