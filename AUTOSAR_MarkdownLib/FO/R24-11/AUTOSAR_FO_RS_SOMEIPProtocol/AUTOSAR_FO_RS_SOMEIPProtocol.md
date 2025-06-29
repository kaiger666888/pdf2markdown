**Document Title** Requirements on SOME/IP

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published **Part of AUTOSAR Standard** Foundation **Part of Standard Release** R24-11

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

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2019-03-29 1.5.1

2018-10-31 1.5.0

2018-03-29 1.4.0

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

4

2 of 27 Document ID 800: AUTOSAR\_FO\_RS\_SOMEIPProtocol

• No content changes

• Initial release

and requirements tracing

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2017-12-08 1.3.0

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

[1 Scope of this document](#page-4-0) 5

[2 Acronyms and Abbreviations](#page-5-0) 6

[3 Requirements Tracing](#page-6-0) 7

[4 Requirements](#page-7-0) 8

[5 References](#page-25-0) 26

[A Change history of AUTOSAR traceable items](#page-26-0) 27

[lease R24-11](#page-26-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [A.1.1 Added Requirements in R24-11](#page-26-2) . . . . . . . . . . . . . . . . . 27 [A.1.2 Changed Requirements in R24-11](#page-26-3) . . . . . . . . . . . . . . . . 27 [A.1.3 Deleted Requirements in R24-11](#page-26-4) . . . . . . . . . . . . . . . . . 27

[lease R23-11](#page-26-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [A.2.1 Added Requirements in R23-11](#page-26-6) . . . . . . . . . . . . . . . . . 27 [A.2.2 Changed Requirements in R23-11](#page-26-7) . . . . . . . . . . . . . . . . 27 [A.2.3 Deleted Requirements in R23-11](#page-26-8) . . . . . . . . . . . . . . . . . 27

[A.1 Traceable item history of this document according to AUTOSAR Re-](#page-26-1)

[A.2 Traceable item history of this document according to AUTOSAR Re-](#page-26-5)

4 of 27 Document ID 800: AUTOSAR\_FO\_RS\_SOMEIPProtocol

[4.1 General](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [4.2 Services](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [4.3 On Wire Representation](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 19

[1.1 Document Conventions](#page-4-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 5

**Contents**

<span id="page-4-0"></span>**1 Scope of this document**

based communication.

ble

([\[1\]](#page-25-1)).

Traceability ([\[1\]](#page-25-1)).

This document specifies the requirements of the **Scalable service-Oriented MiddlewarE over IP (SOME/IP)** protocol — an automotive/embedded protocol and the underlying serialization / wire format which can be used for request/response and event-

The basic motivation to specify "yet another RPC-Mechanism" instead of using an

• Is compatible through as many use-cases and communication partners as possi-

• Can be implemented on different operating system (i.e. AUTOSAR, GENIVI, and

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

5 of 27 Document ID 800: AUTOSAR\_FO\_RS\_SOMEIPProtocol

existing infrastructure/technology is the goal to have a technology that:

OSEK) and even embedded devices without operating system

• Provides the features required by automotive use-cases

• Is scalable from tiny to large platforms

<span id="page-4-1"></span>**1.1 Document Conventions**

A uni-directional data transmission that is only invoked on changes or cyclically and is sent from the producer of data to

<span id="page-5-0"></span>**2 Acronyms and Abbreviations**

**Abbreviation / Acronym: Description:**

Event

specification that are not included in the [\[2,](#page-25-2) AUTOSAR glossary].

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

6 of 27 Document ID 800: AUTOSAR\_FO\_RS\_SOMEIPProtocol

the vehicle and more than once on an ECU

Getter A Request/Response call that allows read access to a field. Method A method, procedure, function, or subroutine that is called/in-

value of the field.

messages

SOME/IP Scalable service-Oriented MiddlewarE over IP.

TCP Transmission Control Protocol. UDP User Datagram Protocol.

a service in order to allow subscription

times on which getter, setter and notifier act upon.

[\[RS\\_SOMEIP\\_00002\]](#page-7-2) [\[RS\\_SOMEIP\\_00003\]](#page-8-0) [\[RS\\_SOMEIP\\_00004\]](#page-8-1) [\[RS\\_SOMEIP\\_00005\]](#page-8-2) [\[RS\\_SOMEIP\\_00006\]](#page-9-0) [\[RS\\_SOMEIP\\_00007\]](#page-10-0) [\[RS\\_SOMEIP\\_00008\]](#page-10-1) [\[RS\\_SOMEIP\\_00009\]](#page-11-0) [\[RS\\_SOMEIP\\_00010\]](#page-11-1) [\[RS\\_SOMEIP\\_00011\]](#page-11-2) [\[RS\\_SOMEIP\\_00012\]](#page-12-0) [\[RS\\_SOMEIP\\_00014\]](#page-12-1) [\[RS\\_SOMEIP\\_00015\]](#page-14-0) [\[RS\\_SOMEIP\\_00016\]](#page-14-1) [\[RS\\_SOMEIP\\_00017\]](#page-15-0) [\[RS\\_SOMEIP\\_00018\]](#page-15-1) [\[RS\\_SOMEIP\\_00019\]](#page-13-1) [\[RS\\_SOMEIP\\_00021\]](#page-16-0) [\[RS\\_SOMEIP\\_00022\]](#page-16-1) [\[RS\\_SOMEIP\\_00023\]](#page-16-2) [\[RS\\_SOMEIP\\_00024\]](#page-17-0) [\[RS\\_SOMEIP\\_00025\]](#page-17-1) [\[RS\\_SOMEIP\\_00026\]](#page-19-0) [\[RS\\_SOMEIP\\_00027\]](#page-18-1) [\[RS\\_SOMEIP\\_00028\]](#page-18-2) [\[RS\\_SOMEIP\\_00029\]](#page-19-1) [\[RS\\_SOMEIP\\_00030\]](#page-20-0) [\[RS\\_SOMEIP\\_00031\]](#page-20-1) [\[RS\\_SOMEIP\\_00032\]](#page-20-2) [\[RS\\_SOMEIP\\_00033\]](#page-21-0) [\[RS\\_SOMEIP\\_00034\]](#page-21-1) [\[RS\\_SOMEIP\\_00035\]](#page-22-0) [\[RS\\_SOMEIP\\_00036\]](#page-22-1) [\[RS\\_SOMEIP\\_00037\]](#page-22-2) [\[RS\\_SOMEIP\\_00038\]](#page-23-0) [\[RS\\_SOMEIP\\_00039\]](#page-23-1) [\[RS\\_SOMEIP\\_00040\]](#page-24-0) [\[RS\\_SOMEIP\\_00041\]](#page-7-3) [\[RS\\_SOMEIP\\_00042\]](#page-9-1) [\[RS\\_SOMEIP\\_00050\]](#page-24-1)

[\[RS\\_SOMEIP\\_00051\]](#page-13-2)

**Table 3.1: Requirements Tracing**

7 of 27 Document ID 800: AUTOSAR\_FO\_RS\_SOMEIPProtocol

<span id="page-6-0"></span>**3 Requirements Tracing**

<span id="page-6-1"></span>**[RS\_Main\_00280]** Standardized Automotive

The following table references the requirements fulfilled by this document:

**Requirement Description Satisfied by**

Communication Protocols

<span id="page-7-2"></span>**[RS\_SOMEIP\_00002] SOME/IP protocol shall provide service-based communica-**

*Description:* SOME/IP protocol shall provide service-based communication where communication paths are established during runtime.

*Rationale:* Service-based communication allows a communication which was not

*Use Case:* Communication between partners is not statically defined during system design

<span id="page-7-3"></span>**[RS\_SOMEIP\_00041] SOME/IP protocol shall provide support of multiple ver-**

*Description:* SOME/IP protocol shall provide support of multiple versions of the protocol to distinguish the version of the messages on the network. *Rationale:* A version is needed to be able to distinguish SOME/IP messages of different versions with different structure in header or payload.

*Use Case:* Backward incompatible extension and modifications of SOME/IP where both the old and the new protocol are used within the same network.

8 of 27 Document ID 800: AUTOSAR\_FO\_RS\_SOMEIPProtocol

predefined during system design phase.

<span id="page-7-0"></span>**4 Requirements**

*Upstream requirements:* [RS\\_Main\\_00280](#page-6-1)

phase.

–

*Upstream requirements:* [RS\\_Main\\_00280](#page-6-1)

–

<span id="page-7-1"></span>**4.1 General**

*AppliesTo:* FO *Dependencies:* –

**sions of the protocol**

*AppliesTo:* FO *Dependencies:* –

*Supporting Material:*

*Supporting Material:*

**tion**

d

c

d

c

<span id="page-8-0"></span>**[RS\_SOMEIP\_00003] SOME/IP protocol shall provide support of multiple ver-**

interface to detect incompatible changes of the service interface.

*Rationale:* The communication partners need to distinguish different versions of a service.

*Description:* SOME/IP protocol shall provide support of multiple versions of a service

<span id="page-8-1"></span>**[RS\_SOMEIP\_00004] SOME/IP protocol shall support event communication**

*Description:* SOME/IP protocol shall support event communication which is a uni-directional communication that is produced and sent by the service provider.

*Rationale:* Event based communication needs to be considered in the communication over

<span id="page-8-2"></span>**[RS\_SOMEIP\_00005] SOME/IP protocol shall support different strategies for**

5

9 of 27 Document ID 800: AUTOSAR\_FO\_RS\_SOMEIPProtocol

*Rationale:* Different data need to be communicated on different conditions

SOME/IP protocol shall support different update strategies for event

communication to enable communication on a cyclic base or when the value

*Use Case:* Communication of data which are produced on event-base, e.g gear-shifts.

*Use Case:* Backward-incompatible changes of a service interface.

**sions of a service interface**

*AppliesTo:* FO *Dependencies:* –

*AppliesTo:* FO *Dependencies:* –

**event communication**

*Supporting Material:*

*Description:*

*Supporting Material:*

d

c

d

c

d

*Upstream requirements:* [RS\\_Main\\_00280](#page-6-1)

–

*Upstream requirements:* [RS\\_Main\\_00280](#page-6-1)

–

*Upstream requirements:* [RS\\_Main\\_00280](#page-6-1)

has changed

the network.

4

<span id="page-9-1"></span>**[RS\_SOMEIP\_00042] SOME/IP protocol shall support unicast and multicast**

SOME/IP protocol shall support unicast and multicast based event

<span id="page-9-0"></span>**[RS\_SOMEIP\_00006] SOME/IP protocol shall support uni-directional RPC com-**

*Description:* SOME/IP protocol shall support uni-directional RPC communication which

*Use Case:* Execution of RPCs where the caller is only interested in triggering the RPC but

5

10 of 27 Document ID 800: AUTOSAR\_FO\_RS\_SOMEIPProtocol

*Rationale:* If the caller does not need to be informed about the result of an RPC,

uni-directional communication suffices.

triggers the execution of an RPC without informing the caller about the result

communication and automated switching between unicast and multicast based

Depending on the number of receiver unicast or multicast communication is more efficient. Unicast messages are a mechanism to hide data for certain receivers that do not need to spend processing resources on reception of unwanted data. Multicast allows to save bandwidth if many receivers shall

Some event-based data need to be communicated only on changes, other are communicated in cyclic manner, e.g, to avoid errors if ECUs were restarted

*Use Case:*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

**munication**

c

d

*AppliesTo:* FO *Dependencies:* –

*AppliesTo:* FO

c

d

*AppliesTo:* FO *Dependencies:* –

during runtime

–

*Upstream requirements:* [RS\\_Main\\_00280](#page-6-1)

–

*Upstream requirements:* [RS\\_Main\\_00280](#page-6-1)

in no result

on configurable threshold.

receive the same data.

*Use Case:* Number of subscribers drastically changes during runtime.

**based event communication**

4

<span id="page-10-0"></span>**[RS\_SOMEIP\_00007] SOME/IP protocol shall support bi-directional RPC commu-**

*Description:* SOME/IP protocol shall support bi-directional RPC communication and inform

<span id="page-10-1"></span>**[RS\_SOMEIP\_00008] SOME/IP protocol shall support error handling of RPC com-**

*Description:* SOME/IP protocol shall support error handling of RPC communication and communicate errors on callee side back to the caller.

*Use Case:* An RPC fails and the failure is considered at the error handling routine of the

11 of 27 Document ID 800: AUTOSAR\_FO\_RS\_SOMEIPProtocol

*Rationale:* The caller needs to be able to react on remote errors of the callee.

*Rationale:* If the caller needs to be informed about the result of an RPC, it has to be

*Use Case:* Execution of RPCs and transporting the result back to the caller.

*Dependencies:* –

*AppliesTo:* FO *Dependencies:* –

*AppliesTo:* FO *Dependencies:* –

*Supporting Material:*

*Supporting Material:*

**munication**

–

*Upstream requirements:* [RS\\_Main\\_00280](#page-6-1)

–

*Upstream requirements:* [RS\\_Main\\_00280](#page-6-1)

caller.

–

the caller about the result

communicated back to the caller.

*Supporting Material:*

**nication**

c

d

c

d

c

<span id="page-11-0"></span>**[RS\_SOMEIP\_00009] SOME/IP protocol shall support field communication**

*Description:* SOME/IP protocol shall support field communication with getters, setters and

*Rationale:* For properties held at a central party, this communication pattern provides the

*Use Case:* One party in the vehicle holds a central property which is set and/or used by

<span id="page-11-1"></span>**[RS\_SOMEIP\_00010] SOME/IP protocol shall support different transport proto-**

*Description:* SOME/IP protocol shall support different transport protocols underneath.

on IP that provides basic transport services.

time-uncritical communication of large data

*Rationale:* SOME/IP does not directly operate on IP but needs an transport protocol based

<span id="page-11-2"></span>**[RS\_SOMEIP\_00011] SOME/IP protocol shall support messages of different**

*Description:* SOME/IP protocol shall support messages of different lengths. The PDU size shall be variable based on the size of the data to transmit.

5

12 of 27 Document ID 800: AUTOSAR\_FO\_RS\_SOMEIPProtocol

*Use Case:* SOME/IP over UDP for time critical communication, SOME/IP over TCP for

SOME/IP protocol shall transport data based on TCP/IP and UDP/IP.

*Upstream requirements:* [RS\\_Main\\_00280](#page-6-1)

–

*Upstream requirements:* [RS\\_Main\\_00280](#page-6-1)

–

*Upstream requirements:* [RS\\_Main\\_00280](#page-6-1)

*Rationale:* Message lengths are application specific.

*AppliesTo:* FO *Dependencies:* –

*Supporting Material:*

**cols underneath**

*AppliesTo:* FO *Dependencies:* –

*Supporting Material:*

notification events.

multiple other parties.

needed access functionality.

d

c

d

c

d

**lengths**

4 *Use Case:* Some application transmit small data chunks, other transmit large data chunks.

<span id="page-12-0"></span>**[RS\_SOMEIP\_00012] SOME/IP protocol shall support session handling**

*Description:* SOME/IP protocol shall support session handling and provide a mechanism to

<span id="page-12-1"></span>**[RS\_SOMEIP\_00014] SOME/IP protocol shall support handling of protocol errors**

*Description:* SOME/IP protocol shall support handling of protocol errors on receiver side and

*Rationale:* Any mismatch between received and expected message on receiver side could

13 of 27 Document ID 800: AUTOSAR\_FO\_RS\_SOMEIPProtocol

Errors which are a consequence of faulty configuration (either sender or receiver side) can be recognized on receiver side. Recevied data are not handed over from the communication stack to the receiving applications if they

define checks to be performed by the receiver.

lead to an erroneous behavior.

are not expected by an application.

*Rationale:* Session handling is used to distinguish multiple parallel communications between the same parties for the same service. *Use Case:* One client issues multiple RPCs which get handled separately and the responses are correctly assigned to the requests.

distinguish multiple parallel communications between the same parties.

*AppliesTo:* FO *Dependencies:* –

*AppliesTo:* FO *Dependencies:* –

*Supporting Material:*

**on receiver side**

*Use Case:*

*Supporting Material:*

c

*AppliesTo:* FO *Dependencies:* –

–

*Upstream requirements:* [RS\\_Main\\_00280](#page-6-1)

–

*Upstream requirements:* [RS\\_Main\\_00280](#page-6-1)

–

*Supporting Material:*

c

d

c

d

Length of data sent by the same application can vary during execution.

<span id="page-13-2"></span>**[RS\_SOMEIP\_00051] SOME/IP protocol shall provide support for segmented**

reassemble the original message.

and not by the application itself. *Use Case:* Time critical transmission of data larger than 65KB

SOME/IP protocol shall provide support for segmented transmission of large data. The sender shall be able to split one large message into multiple smaller segments. These are transported to the receiver. The receiver shall be able to

Time critical data can't be transmitted over TCP but UDP has to be used. UDP has a maximum packet length of 4KB. IP Fragmentation can only be used until

segmentation. For these cases segmentation needs to be done by SOME/IP

65KB. So, no existing technology provides suitable possibilities of

<span id="page-13-1"></span>**[RS\_SOMEIP\_00019] SOME/IP protocol shall identify services using unique iden-**

*Description:* SOME/IP protocol shall identify services using vehicle-wide unique identifiers

14 of 27 Document ID 800: AUTOSAR\_FO\_RS\_SOMEIPProtocol

*Rationale:* It is necessary to distinguish services vehicle wide.

**transmission of large data**

d

*Description:*

*Rationale:*

*Supporting Material:*

<span id="page-13-0"></span>**4.2 Services**

*AppliesTo:* FO *Dependencies:* –

*Supporting Material:*

c

**tifiers**

d

c

*AppliesTo:* FO *Dependencies:* –

*Upstream requirements:* [RS\\_Main\\_00280](#page-6-1)

–

*Upstream requirements:* [RS\\_Main\\_00280](#page-6-1)

–

*Use Case:* Discovery of a specific service.

<span id="page-14-0"></span>**[RS\_SOMEIP\_00015] SOME/IP protocol shall support multiple instances of a ser-**

*Description:* SOME/IP protocol shall support multiple instances of a service for services

*Rationale:* One system design might provide one service with multiple instances, another

system design might define multiple services with one instance each.

instance if the provider of one service instance suffers a failure.

<span id="page-14-1"></span>**[RS\_SOMEIP\_00016] SOME/IP protocol shall support combining multiple RPC**

15 of 27 Document ID 800: AUTOSAR\_FO\_RS\_SOMEIPProtocol

SOME/IP protocol shall support combining multiple RPC methods, events and fields in one service. Functionality based on services (e.g service discovery) shall treat them together but the encapsulated RPC methods, events and fields

If functionality is often used together or other reasons for grouping exist from architectural point of view, it is not suitable to provide an own service per

The same service is provided by multiple parties in the vehicle to enable fail-over-handling which enables the subscribers to switch to another service

which provide the same functionality.

themselves shall be usable on its own.

*Use Case:* Combination of functionality which is always used together.

**vice**

*Use Case:*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

c

*AppliesTo:* FO *Dependencies:* –

c

d

*AppliesTo:* FO *Dependencies:* –

d

*Upstream requirements:* [RS\\_Main\\_00280](#page-6-1)

–

**methods, events and fields in one service**

functionality.

–

*Upstream requirements:* [RS\\_Main\\_00280](#page-6-1)

<span id="page-15-0"></span>**[RS\_SOMEIP\_00017] SOME/IP protocol shall support grouping events into event-**

*Rationale:* If events are provided by the same party, a grouping into an eventgroup enables more efficient service subscriptions. *Use Case:* A large number of related events is provided by the same party.

<span id="page-15-1"></span>**[RS\_SOMEIP\_00018] SOME/IP protocol shall support grouping fields in event-**

*Rationale:* If fields are provided by the same party, a grouping into an eventgroup enables

16 of 27 Document ID 800: AUTOSAR\_FO\_RS\_SOMEIPProtocol

more efficient service subscriptions.

*Use Case:* A large number of related fields is provided by the same party.

SOME/IP protocol shall support grouping fields of the same provider in

eventgroups to enable subscriptions to all fields of a specific eventgroup in one

SOME/IP protocol shall support grouping events of the same provider into eventgroups to enable subscriptions to all events of a specific eventgroup in

**groups**

*Description:*

*Supporting Material:*

*AppliesTo:* FO *Dependencies:* –

d

c

d

c

**groups**

*Description:*

*Supporting Material:*

*AppliesTo:* FO *Dependencies:* –

*Upstream requirements:* [RS\\_Main\\_00280](#page-6-1)

one step.

–

*Upstream requirements:* [RS\\_Main\\_00280](#page-6-1)

step.

–

<span id="page-16-0"></span>**[RS\_SOMEIP\_00021] SOME/IP protocol shall identify RPC methods of services**

*Description:* SOME/IP protocol shall identify RPC methods, getters of fields and setters of fields using identifiers which are unique for that service. *Rationale:* Methods, getters and setters within one service needs to be distinguishable from other methods, getters or setter within the same service.

<span id="page-16-1"></span>**[RS\_SOMEIP\_00022] SOME/IP protocol shall identify events of services using**

*Description:* SOME/IP protocol shall identify events and notifiers of fields using identifiers

*Rationale:* An event within one service needs to be distinguishable from the other events

<span id="page-16-2"></span>**[RS\_SOMEIP\_00023] SOME/IP protocol shall identify event groups of services**

*Description:* SOME/IP protocol shall identify event groups of services using identifiers which

*Rationale:* An event group within one service needs to be distinguishable from the other

5

17 of 27 Document ID 800: AUTOSAR\_FO\_RS\_SOMEIPProtocol

which are unique for that service.

within the same service. *Use Case:* Services which consist of more than one event.

are unique for that service.

event groups within the same service.

*Use Case:* Services which consist of more than one method, getter or setter.

**using unique identifiers**

*AppliesTo:* FO *Dependencies:* –

**unique identifiers**

*AppliesTo:* FO *Dependencies:* –

**using unique identifiers**

*Supporting Material:*

*Supporting Material:*

d

c

d

c

d

*Upstream requirements:* [RS\\_Main\\_00280](#page-6-1)

–

*Upstream requirements:* [RS\\_Main\\_00280](#page-6-1)

–

*Upstream requirements:* [RS\\_Main\\_00280](#page-6-1)

4

<span id="page-17-0"></span>**[RS\_SOMEIP\_00024] SOME/IP protocol shall define reserved identifiers**

identifiers cannot be used for normal services.

*Use Case:* Service discovery of non-SOME/IP services

*Description:* SOME/IP protocol shall define reserved identifiers for special services. These

*Rationale:* For compatibility reasons a range of reserved IDs needs be defined. This can

<span id="page-17-1"></span>**[RS\_SOMEIP\_00025] SOME/IP protocol shall support the identification of callers**

*Description:* SOME/IP protocol shall support the identification of callers of an RPC using identifiers which are unique for the RPC in the system.

*Use Case:* Calling an RPC method from multiple callers which are located on one or

18 of 27 Document ID 800: AUTOSAR\_FO\_RS\_SOMEIPProtocol

assign the response correctly to the request.

multiple remote machines.

Callers need to be identified if multiple callers on the same ECU which are using the same socket connection use the same RPC method to be able to

be used later on by OEMs without interfering with the rest of the services.

*Use Case:* Services which consist of more than one event group.

*AppliesTo:* FO *Dependencies:* –

*AppliesTo:* FO *Dependencies:* –

*Supporting Material:*

*Rationale:*

*Supporting Material:*

c

*AppliesTo:* FO *Dependencies:* –

–

*Upstream requirements:* [RS\\_Main\\_00280](#page-6-1)

–

**of an RPC using unique identifiers** *Upstream requirements:* [RS\\_Main\\_00280](#page-6-1)

–

*Supporting Material:*

c

d

c

d

<span id="page-18-0"></span>**4.3 On Wire Representation**

*Upstream requirements:* [RS\\_Main\\_00280](#page-6-1)

version.

partners.

–

*Upstream requirements:* [RS\\_Main\\_00280](#page-6-1)

–

*AppliesTo:* FO *Dependencies:* –

*Supporting Material:*

**for data**

*Description:*

*Supporting Material:*

c

*AppliesTo:* FO *Dependencies:* –

*Use Case:* Communication between different parties.

network-representation.

processor architectures.

**sages**

d

c

d

<span id="page-18-1"></span>**[RS\_SOMEIP\_00027] SOME/IP protocol shall define the header layout of mes-**

*Description:* SOME/IP protocol shall define the header layout of messages for a respective

<span id="page-18-2"></span>**[RS\_SOMEIP\_00028] SOME/IP protocol shall specify the serialization algorithm**

the machine-specific memory representation to a common

*Rationale:* The memory representation of data heavily depends on processor architecture

19 of 27 Document ID 800: AUTOSAR\_FO\_RS\_SOMEIPProtocol

*Use Case:* Communication of payload between communication partners using different

SOME/IP protocol shall specify the serialization algorithm for data to convert

and compiler settings which differ between the machine in the vehicle.

*Rationale:* The layout of the header needs to be understood by the communication

<span id="page-19-1"></span>**[RS\_SOMEIP\_00029] SOME/IP protocol shall specify how data in the payload are**

*Description:* SOME/IP protocol shall specify how data in the payload are aligned. This

*Use Case:* Fast access to serialized representation of structured data types.

includes the start of primitive data types and gaps between them.

<span id="page-19-0"></span>**[RS\_SOMEIP\_00026] SOME/IP protocol shall define the endianness of header**

*Rationale:* If machines with different endianness communicate with each other, the format

20 of 27 Document ID 800: AUTOSAR\_FO\_RS\_SOMEIPProtocol

on the network needs to be defined.

*Use Case:* A little-endian machine communicates with a big-endian machine.

Some architectures allow a faster access to data which are aligned in memory. If speed matters, it is useful to be able to influence the alignment and optimize

SOME/IP protocol shall define the endianness of data representation in header and payload. The communication partners shall use that endianness on the

**aligned**

*Rationale:*

*Supporting Material:*

**and payload**

*Description:*

*Supporting Material:*

*AppliesTo:* FO *Dependencies:* –

*AppliesTo:* FO *Dependencies:* –

d

c

d

c

*Upstream requirements:* [RS\\_Main\\_00280](#page-6-1)

–

*Upstream requirements:* [RS\\_Main\\_00280](#page-6-1)

network.

–

the accesses.

<span id="page-20-0"></span>**[RS\_SOMEIP\_00030] SOME/IP protocol shall support transporting integer data**

*Description:* SOME/IP protocol shall support transporting integer data types, signed and

*Rationale:* For the specification of a serialization algorithm of SOME/IP, a set of basic data

<span id="page-20-1"></span>**[RS\_SOMEIP\_00031] SOME/IP protocol shall support transporting boolean data**

*Rationale:* For the specification of a serialization algorithm of SOME/IP, a set of basic data

<span id="page-20-2"></span>**[RS\_SOMEIP\_00032] SOME/IP protocol shall support transporting float data**

*Description:* SOME/IP protocol shall support transporting float data types kown as *single* and *double* (defined in IEEE 754 [\[3\]](#page-25-3) as *binary32* and *binary64*)

types needs to be supported by SOME/IP.

*Rationale:* For the specification of a serialization algorithm of SOME/IP, a set of basic data

5

21 of 27 Document ID 800: AUTOSAR\_FO\_RS\_SOMEIPProtocol

unsigned of 8, 16 and 32 bit length.

types needs to be supported by SOME/IP.

*Description:* SOME/IP protocol shall support transporting boolean data type.

types needs to be supported by SOME/IP.

**types**

d

c

**type**

d

c

d

**types**

*Upstream requirements:* [RS\\_Main\\_00280](#page-6-1)

*Use Case:* Communication of c-data types

–

*Upstream requirements:* [RS\\_Main\\_00280](#page-6-1)

–

*Upstream requirements:* [RS\\_Main\\_00280](#page-6-1)

*Use Case:* Communication of c-data types

*Use Case:* Communication of boolean values.

*AppliesTo:* FO *Dependencies:* –

*AppliesTo:* FO *Dependencies:* –

*Supporting Material:*

*Supporting Material:*

4

<span id="page-21-0"></span>**[RS\_SOMEIP\_00033] SOME/IP protocol shall support transporting structured**

*Rationale:* For the specification of a serialization algorithm of SOME/IP, a set of data types

<span id="page-21-1"></span>**[RS\_SOMEIP\_00034] SOME/IP protocol shall support transporting union data**

*Description:* SOME/IP protocol shall support transporting union data types where the concrete data type is determined during execution.

*Use Case:* Communication of data with the possibility to choose representation

needs to be supported by SOME/IP.

*Rationale:* For the specification of a serialization algorithm of SOME/IP, a set of data types

22 of 27 Document ID 800: AUTOSAR\_FO\_RS\_SOMEIPProtocol

SOME/IP protocol shall support transporting structured data types which can consist of one or multiple structured data types of fixed or variable size and/or

*AppliesTo:* FO *Dependencies:* –

–

*Upstream requirements:* [RS\\_Main\\_00280](#page-6-1)

–

*Upstream requirements:* [RS\\_Main\\_00280](#page-6-1)

dynamically.

–

primitive data types.

needs to be supported by SOME/IP.

*Use Case:* Consistent communication of more than one primitive data type.

*Supporting Material:*

**data types**

*Description:*

*Supporting Material:*

*AppliesTo:* FO *Dependencies:* –

*AppliesTo:* FO *Dependencies:* –

*Supporting Material:*

c

d

c

d

c

**types**

<span id="page-22-0"></span>**[RS\_SOMEIP\_00035] SOME/IP protocol shall support transporting one-**

*Rationale:* For the specification of a serialization algorithm of SOME/IP, a set of data types

<span id="page-22-1"></span>**[RS\_SOMEIP\_00036] SOME/IP protocol shall support transporting array data**

*Description:* SOME/IP protocol shall support transporting array data types with a fixed length which represent the fixed number of array elements. *Rationale:* For the specification of a serialization algorithm of SOME/IP, a set of data types

*Use Case:* Consistent communication of a specific number of data elements of the same

<span id="page-22-2"></span>**[RS\_SOMEIP\_00037] SOME/IP protocol shall support transporting array data**

SOME/IP protocol shall support transporting one-dimensional and

maximum number of data elements shall be provided. 5

23 of 27 Document ID 800: AUTOSAR\_FO\_RS\_SOMEIPProtocol

multi-dimensional array data types with flexible number of data elements. A

needs to be supported by SOME/IP.

*Use Case:* Consistent communication of more than one data element of the same type.

*Description:* SOME/IP protocol shall support transporting one-dimensional and

multi-dimensional array data types.

needs to be supported by SOME/IP.

**dimensional and multi-dimensional array data types**

*Upstream requirements:* [RS\\_Main\\_00280](#page-6-1)

–

*Upstream requirements:* [RS\\_Main\\_00280](#page-6-1)

type.

–

*Upstream requirements:* [RS\\_Main\\_00280](#page-6-1)

*AppliesTo:* FO *Dependencies:* –

**types with a fixed length**

*AppliesTo:* FO *Dependencies:* –

**types with flexible length**

*Supporting Material:*

*Description:*

*Supporting Material:*

d

c

d

c

d

4 *Rationale:* For the specification of a serialization algorithm of SOME/IP, a set of data types

*Use Case:* Consistent communication of a variable number of data elements of the same

<span id="page-23-0"></span>**[RS\_SOMEIP\_00038] SOME/IP protocol shall support transporting string types**

*Description:* SOME/IP protocol shall support transporting string types with a fixed length.

needs to be supported by SOME/IP.

*Rationale:* For the specification of a serialization algorithm of SOME/IP, a set of data types

<span id="page-23-1"></span>**[RS\_SOMEIP\_00039] SOME/IP protocol shall support transporting string data**

*Description:* SOME/IP protocol shall support transporting string data types with flexible

*Rationale:* For the specification of a serialization algorithm of SOME/IP, a set of data types

24 of 27 Document ID 800: AUTOSAR\_FO\_RS\_SOMEIPProtocol

length. A maximum length shall be provided.

needs to be supported by SOME/IP.

needs to be supported by SOME/IP.

type.

–

*Upstream requirements:* [RS\\_Main\\_00280](#page-6-1)

*Use Case:* Communication of strings.

–

*Upstream requirements:* [RS\\_Main\\_00280](#page-6-1)

*Use Case:* Communication of strings.

–

*AppliesTo:* FO *Dependencies:* –

**with a fixed length**

*AppliesTo:* FO *Dependencies:* –

**types with flexible length**

*AppliesTo:* FO *Dependencies:* –

*Supporting Material:*

*Supporting Material:*

*Supporting Material:*

c

d

c

d

c

<span id="page-24-0"></span>**[RS\_SOMEIP\_00040] SOME/IP protocol shall support providing the length of a**

*Description:* SOME/IP protocol shall support providing the overall length of a serialized data

*Use Case:* Backward compatible extension of structs by adding additional elements at the

<span id="page-24-1"></span>**[RS\_SOMEIP\_00050] SOME/IP protocol shall support serialization of extensible**

*Use Case:* Serialization of Structured Datatypes with Identifier and optional Members.

25 of 27 Document ID 800: AUTOSAR\_FO\_RS\_SOMEIPProtocol

SOME/IP shall support serialization of structs with tagged data elements in order to support optional elements and easy extensibility of an interface

length field allows that during deserialization unknown elements can be

definition. The tags serve as identifiers for the individual element. An additional

Allow compact transmission of complex data structures with optional elements, allow compatible extension of existing interfaces without recompilation of

*Rationale:* The length information can be used to determine the start of the following

element in the payload without the need of parsing the content of the element.

serialized data element without parsing data or knowing the internal structure.

**serialized data element in the payload** *Upstream requirements:* [RS\\_Main\\_00280](#page-6-1)

end.

–

*Status:* DRAFT

*Upstream requirements:* [RS\\_Main\\_00280](#page-6-1)

skipped.

–

existing code.

*AppliesTo:* FO *Dependencies:* –

*Supporting Material:*

**data structs**

*Description:*

*Rationale:*

*Supporting Material:*

c

*AppliesTo:* FO *Dependencies:* –

d

c

d

<span id="page-25-0"></span>**5 References**

<span id="page-25-2"></span>[2] Glossary

<span id="page-25-1"></span>[1] Standardization Template

AUTOSAR\_FO\_TR\_Glossary

AUTOSAR\_FO\_TPS\_StandardizationTemplate

<span id="page-25-3"></span>[3] IEEE Standard for Floating-Point Arithmetic (IEEE Std 754-2008)

26 of 27 Document ID 800: AUTOSAR\_FO\_RS\_SOMEIPProtocol

<span id="page-26-0"></span>**A Change history of AUTOSAR traceable items**

**AUTOSAR Release R24-11**

<span id="page-26-2"></span>**A.1.1 Added Requirements in R24-11**

<span id="page-26-3"></span>**A.1.2 Changed Requirements in R24-11**

<span id="page-26-4"></span>**A.1.3 Deleted Requirements in R24-11**

**AUTOSAR Release R23-11**

<span id="page-26-6"></span>**A.2.1 Added Requirements in R23-11**

<span id="page-26-7"></span>**A.2.2 Changed Requirements in R23-11**

<span id="page-26-8"></span>**A.2.3 Deleted Requirements in R23-11**

none

none

none

none

none

none

<span id="page-26-1"></span>**A.1 Traceable item history of this document according to**

<span id="page-26-5"></span>**A.2 Traceable item history of this document according to**

27 of 27 Document ID 800: AUTOSAR\_FO\_RS\_SOMEIPProtocol