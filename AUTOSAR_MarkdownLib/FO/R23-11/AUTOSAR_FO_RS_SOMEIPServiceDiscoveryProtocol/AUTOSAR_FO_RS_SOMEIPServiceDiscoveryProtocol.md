Service Discovery Protocol

**Document Title** Requirements on SOME/IP

1 of 21 Document ID 801: AUTOSAR\_FO\_RS\_SOMEIPServiceDiscoveryProtocol

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published **Part of AUTOSAR Standard** Foundation **Part of Standard Release** R23-11

**Document Identification No** 801

Protocol

• No content changes

• No content changes

• Editorial changes

• Editorial changes

• No content changes

• Editorial changes

• No content changes

• No content changes

• Editorial changes

• Editorial changes

• Initial release

2 of 21 Document ID 801: AUTOSAR\_FO\_RS\_SOMEIPServiceDiscoveryProtocol

published

• New requirement on grouping

eventgroups (RS\_SOMEIPSD\_00026)

• Changed Document Status from Final to

**Document Change History**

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

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2019-03-29 1.5.1

2018-10-31 1.5.0

2018-03-29 1.4.0

2017-12-08 1.3.0

2017-10-27 1.2.0

2017-03-31 1.1.0

2016-11-30 1.0.0

Protocol

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 21 Document ID 801: AUTOSAR\_FO\_RS\_SOMEIPServiceDiscoveryProtocol

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

Protocol

[1 Scope of this document](#page-5-0) 6

[2 Acronyms and Abbreviations](#page-7-0) 8

[3 Requirements Tracing](#page-8-0) 9

[4 Requirements](#page-9-0) 10

[4.1 General](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [\[RS\\_SOMEIPSD\\_00021\] SOME/IP Service Discovery protocol shall](#page-9-2)

[\[RS\\_SOMEIPSD\\_00001\] SOME/IP Service Discovery Protocol shall be](#page-9-3)

[\[RS\\_SOMEIPSD\\_00002\] SOME/IP Service Discovery Protocol shall](#page-9-4)

[\[RS\\_SOMEIPSD\\_00003\] SOME/IP Service Discovery Protocol shall](#page-10-0)

[\[RS\\_SOMEIPSD\\_00004\] SOME/IP Service Discovery Protocol shall](#page-10-1)

[\[RS\\_SOMEIPSD\\_00005\] SOME/IP Service Discovery Protocol shall](#page-11-0)

[\[RS\\_SOMEIPSD\\_00006\] SOME/IP Service Discovery Protocol shall de-](#page-11-1)

[\[RS\\_SOMEIPSD\\_00007\] SOME/IP Service Discovery Protocol shall de-](#page-11-2)

[\[RS\\_SOMEIPSD\\_00022\] SOME/IP Service Discovery shall operate in a](#page-12-0)

[\[RS\\_SOMEIPSD\\_00024\] SOME/IP Service Discovery shall support](#page-12-1)

[\[RS\\_SOMEIPSD\\_00026\] SOMEIPSD shall group events in accordance](#page-12-2)

[4.2 Service Offering and Finding](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . 14 [\[RS\\_SOMEIPSD\\_00008\] SOME/IP Service Discovery Protocol shall](#page-13-1)

[\[RS\\_SOMEIPSD\\_00025\] SOME/IP Service Discovery messages shall](#page-13-2)

[\[RS\\_SOMEIPSD\\_00009\] SOME/IP Service Discovery Protocol shall](#page-13-3)

[\[RS\\_SOMEIPSD\\_00010\] SOME/IP Service Discovery Protocol shall](#page-14-0)

[\[RS\\_SOMEIPSD\\_00011\] SOME/IP Service Discovery Protocol shall](#page-14-1)

[\[RS\\_SOMEIPSD\\_00012\] SOME/IP Service Discovery Protocol shall](#page-14-2)

4 of 21 Document ID 801: AUTOSAR\_FO\_RS\_SOMEIPServiceDiscoveryProtocol

[provide functionality to discover services](#page-9-2) . . . . . . . . . . . . 10

[used on top of SOME/IP Protocol](#page-9-3) . . . . . . . . . . . . . . . . 10

[support unicast messages](#page-9-4) . . . . . . . . . . . . . . . . . . . . 10

[support multicast messages](#page-10-0) . . . . . . . . . . . . . . . . . . . 11

[support SOME/IP and non-SOME/IP services](#page-10-1) . . . . . . . . . 11

[support different versions of the same service](#page-11-0) . . . . . . . . . 12

[fine the format of the Service Discovery message](#page-11-1) . . . . . . . 12

[fine ordered feature sets for compliance of implementations](#page-11-2) . . 12

[distributed manner](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . . . 13

[configurable timings](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . . . 13

[with SOMEIP Protocol](#page-12-2) . . . . . . . . . . . . . . . . . . . . . . . 13

[support to find the location of service instances](#page-13-1) . . . . . . . . . 14

[contain information how to contact the communication partner](#page-13-2) 14

[support to transport text-based names of services](#page-13-3) . . . . . . . 14

[provide support to transport optional data](#page-14-0) . . . . . . . . . . . . 15

[provide support for load balancing](#page-14-1) . . . . . . . . . . . . . . . . 15

[support to detect whether service instances are active](#page-14-2) . . . . . 15

[1.1 Document Conventions](#page-6-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7

**Contents**

Protocol

[\[RS\\_SOMEIPSD\\_00013\] SOME/IP Service Discovery Protocol shall](#page-15-0)

[\[RS\\_SOMEIPSD\\_00014\] SOME/IP Service Discovery Protocol shall](#page-15-1)

[4.3 Event Subscriptions](#page-15-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [\[RS\\_SOMEIPSD\\_00015\] SOME/IP Service Discovery Protocol shall](#page-15-3)

[\[RS\\_SOMEIPSD\\_00016\] SOME/IP Service Discovery Protocol shall](#page-16-0)

[\[RS\\_SOMEIPSD\\_00017\] SOME/IP Service Discovery Protocol shall](#page-16-1)

[4.4 Error Handling](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [\[RS\\_SOMEIPSD\\_00018\] SOME/IP Service Discovery Protocol shall](#page-17-1)

[\[RS\\_SOMEIPSD\\_00019\] SOME/IP Service Discovery Protocol shall](#page-17-2)

[\[RS\\_SOMEIPSD\\_00020\] SOME/IP Service Discovery Protocol shall](#page-17-3)

[5 References](#page-19-0) 20

[A Change history of AUTOSAR traceable items](#page-20-0) 21

5 of 21 Document ID 801: AUTOSAR\_FO\_RS\_SOMEIPServiceDiscoveryProtocol

[lease R23-11](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [A.1.1 Added Requirements in R23-11](#page-20-2) . . . . . . . . . . . . . . . . . 21 [A.1.2 Changed Requirements in R23-11](#page-20-3) . . . . . . . . . . . . . . . . 21 [A.1.3 Deleted Requirements in R23-11](#page-20-4) . . . . . . . . . . . . . . . . . 21

[A.1 Traceable item history of this document according to AUTOSAR Re-](#page-20-1)

[support to offer published services](#page-15-0) . . . . . . . . . . . . . . . . 16

[support to stop offering services](#page-15-1) . . . . . . . . . . . . . . . . . 16

[support to subscribe to events](#page-15-3) . . . . . . . . . . . . . . . . . . 16

[support to deny subscriptions](#page-16-0) . . . . . . . . . . . . . . . . . . . 17

[support to stop subscriptions to events](#page-16-1) . . . . . . . . . . . . . 17

[support reboot detection of service providers](#page-17-1) . . . . . . . . . . 18

[standardize error handling](#page-17-2) . . . . . . . . . . . . . . . . . . . . 18

[support TTL](#page-17-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18

Protocol

<span id="page-5-0"></span>**1 Scope of this document**

Service Instances and their locations.

mechanisms underneath.

messages to receivers requiring them (Publish/Subscribe).

The main tasks of Service Discovery is managing the availability (Find/Offer) of functional entities - called services - in the in-vehicle communication as well as managing the need for sending event messages to the network. This allows sending only event

With Service Discovery different ECUs can offer Service Instances and find available Service Instances within the vehicle network. Service Instances are single implementations of a service that is defined by its service interface. An ECU can stop offering a Service Instance it was offering before. Later finds to such a service instance will remain unanswered. In the AUTOSAR context, a find is an operation to identify available

This document contains the requirements that shall be fulfilled by the SOME/IP Service Discovery protocol to offer this functionality based on SOME/IP communication

6 of 21 Document ID 801: AUTOSAR\_FO\_RS\_SOMEIPServiceDiscoveryProtocol

Protocol

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

7 of 21 Document ID 801: AUTOSAR\_FO\_RS\_SOMEIPServiceDiscoveryProtocol

<span id="page-6-0"></span>**1.1 Document Conventions**

([\[1\]](#page-19-1)).

Traceability ([\[1\]](#page-19-1)).

Protocol

<span id="page-7-0"></span>**2 Acronyms and Abbreviations**

**Abbreviation / Acronym: Description:**

TTL Time-to-Live

Event

specification that are not included in the [\[2,](#page-19-2) AUTOSAR glossary].

The glossary below includes acronyms and abbreviations relevant to the SOME/IP

Client The ECU using the service instance of a server shall be called

Eventgroup A logical grouping of events and notification events of fields inside

Field A field does represent a status and thus has a valid value at all

Finding a service instance Sending a SOME/IP-SD message in order to find a needed ser-

Method A method, procedure, function, or subroutine that is called/in-

Notifier Sends out event message with a new value on change of the

Offering a service instance An ECU implements an instance of a service and tells other

Server The ECU offering a service instance shall be called server in the context of this service instance. Service A logical combination of zero or more methods, zero or more events, and zero or more fields. Service Instance Implementation of a service, which can exist more than once in

Setter A Request/Response call that allows write access to a field.

**Table 2.1: Acronyms and Abbreviations**

8 of 21 Document ID 801: AUTOSAR\_FO\_RS\_SOMEIPServiceDiscoveryProtocol

Getter A Request/Response call that allows read access to a field.

a service in order to allow subscription

times on which getter, setter and notifier act upon.

ECUs using SOME/IP-SD that they may use it.

the vehicle and more than once on an ECU

the consumers.

vice instance.

value of the field.

voked. Notification Event An event message of the notifier of a field.

client in the context of this service instance.

A uni-directional data transmission that is only invoked on changes or cyclically and is sent from the producer of data to

Protocol

[\[RS\\_SOMEIPSD\\_00001\]](#page-9-3) [\[RS\\_SOMEIPSD\\_00002\]](#page-9-4) [\[RS\\_SOMEIPSD\\_00003\]](#page-10-0) [\[RS\\_SOMEIPSD\\_00004\]](#page-10-1) [\[RS\\_SOMEIPSD\\_00005\]](#page-11-0) [\[RS\\_SOMEIPSD\\_00006\]](#page-11-1) [\[RS\\_SOMEIPSD\\_00007\]](#page-11-2) [\[RS\\_SOMEIPSD\\_00008\]](#page-13-1) [\[RS\\_SOMEIPSD\\_00009\]](#page-13-3) [\[RS\\_SOMEIPSD\\_00010\]](#page-14-0) [\[RS\\_SOMEIPSD\\_00011\]](#page-14-1) [\[RS\\_SOMEIPSD\\_00012\]](#page-14-2) [\[RS\\_SOMEIPSD\\_00013\]](#page-15-0) [\[RS\\_SOMEIPSD\\_00014\]](#page-15-1) [\[RS\\_SOMEIPSD\\_00015\]](#page-15-3) [\[RS\\_SOMEIPSD\\_00016\]](#page-16-0) [\[RS\\_SOMEIPSD\\_00017\]](#page-16-1) [\[RS\\_SOMEIPSD\\_00018\]](#page-17-1) [\[RS\\_SOMEIPSD\\_00019\]](#page-17-2) [\[RS\\_SOMEIPSD\\_00020\]](#page-17-3) [\[RS\\_SOMEIPSD\\_00021\]](#page-9-2) [\[RS\\_SOMEIPSD\\_00022\]](#page-12-0) [\[RS\\_SOMEIPSD\\_00024\]](#page-12-1) [\[RS\\_SOMEIPSD\\_00025\]](#page-13-2)

[\[RS\\_SOMEIPSD\\_00004\]](#page-10-1) [\[RS\\_SOMEIPSD\\_00005\]](#page-11-0) [\[RS\\_SOMEIPSD\\_00008\]](#page-13-1) [\[RS\\_SOMEIPSD\\_00009\]](#page-13-3) [\[RS\\_SOMEIPSD\\_00011\]](#page-14-1) [\[RS\\_SOMEIPSD\\_00012\]](#page-14-2) [\[RS\\_SOMEIPSD\\_00013\]](#page-15-0) [\[RS\\_SOMEIPSD\\_00014\]](#page-15-1) [\[RS\\_SOMEIPSD\\_00015\]](#page-15-3) [\[RS\\_SOMEIPSD\\_00016\]](#page-16-0) [\[RS\\_SOMEIPSD\\_00017\]](#page-16-1) [\[RS\\_SOMEIPSD\\_00018\]](#page-17-1) [\[RS\\_SOMEIPSD\\_00021\]](#page-9-2) [\[RS\\_SOMEIPSD\\_00022\]](#page-12-0)

[\[RS\\_SOMEIPSD\\_00025\]](#page-13-2)

[\[RS\\_SOMEIPSD\\_00026\]](#page-12-2)

[\[RS\\_SOMEIPSD\\_00026\]](#page-12-2)

<span id="page-8-0"></span>**3 Requirements Tracing**

<span id="page-8-1"></span>**[RS\_Main\_00280]** Standardized Automotive

<span id="page-8-2"></span>**[RS\_Main\_01002]** AUTOSAR shall support

<span id="page-8-3"></span>**[RS\_SOMEIP\_00017]** SOME/IP protocol shall support

<span id="page-8-4"></span>**[RS\_SOMEIP\_00018]** SOME/IP protocol shall support

The following table references the requirements fulfilled by this document.

**Requirement Description Satisfied by**

Communication Protocols

service-oriented communication

grouping events into eventgroups

**Table 3.1: RequirementsTracing**

9 of 21 Document ID 801: AUTOSAR\_FO\_RS\_SOMEIPServiceDiscoveryProtocol

grouping fields in eventgroups

Protocol

<span id="page-9-2"></span>**[RS\_SOMEIPSD\_00021] SOME/IP Service Discovery protocol shall provide func-**

*Description:* SOME/IP Service Discovery protocol shall provide functionality to discovery services and communication paths during runtime.

*Rationale:* Service discovery in combination with service-based communication allows a

*Use Case:* Communication between partners is not statically defined during system design

<span id="page-9-3"></span>**[RS\_SOMEIPSD\_00001] SOME/IP Service Discovery Protocol shall be used on**

*Description:* SOME/IP Service Discovery Protocol shall be used on top of SOME/IP Protocol to serialize and communicate service discovery related messages.

*Rationale:* SOME/IP Service Discovery is specialized on SOME/IP based communication,

<span id="page-9-4"></span>**[RS\_SOMEIPSD\_00002] SOME/IP Service Discovery Protocol shall support uni-**

*Description:* SOME/IP Service Discovery Protocol shall support unicast Service Discovery messages which are sent to exactly one receiver.

5

10 of 21 Document ID 801: AUTOSAR\_FO\_RS\_SOMEIPServiceDiscoveryProtocol

receivers the bandwidth usage is reduced.

Unicast messages are a mechanism to hide data for certain receivers that do not need to spend processing resources on reception of unwanted data. Furthermore, also in switched network segments that don't contain any

common functionality needs only to be designed and implemented once.

communication which was not predefined during system design phase.

<span id="page-9-0"></span>**4 Requirements**

**tionality to discover services** d

phase.

–

c*[\(RS\\_Main\\_00280,](#page-8-1) [RS\\_Main\\_01002\)](#page-8-2)*

–

*Use Case:* Service discovery of SOME/IP services.

**top of SOME/IP Protocol** d

*AppliesTo:* FO *Dependencies:* –

c*[\(RS\\_Main\\_00280\)](#page-8-1)*

**cast messages** d

*Rationale:*

*Supporting Material:*

<span id="page-9-1"></span>**4.1 General**

*AppliesTo:* FO *Dependencies:* –

*Supporting Material:*

Protocol

4

<span id="page-10-0"></span>**[RS\_SOMEIPSD\_00003] SOME/IP Service Discovery Protocol shall support mul-**

*Description:* SOME/IP Service Discovery Protocol shall support multicast Service Discovery messages which are sent from one sender to many receivers.

<span id="page-10-1"></span>**[RS\_SOMEIPSD\_00004] SOME/IP Service Discovery Protocol shall support**

data which belongs to SOME/IP and non-SOME/IP services.

*Rationale:* All services in the vehicle can be coordinated by the same service discovery

11 of 21 Document ID 801: AUTOSAR\_FO\_RS\_SOMEIPServiceDiscoveryProtocol

but they are used afterwards without SOME/IP.

*Use Case:* Use service discovery for legacy and new communication

*Use Case:* SD message that offers the service is sent via IP multicast.

Low bandwidth consumption in comparison with unicast because multicast can be used to save data transmission if many receivers shall receive the same

SOME/IP Service Discovery Protocol shall support to publish and subscribe to

Non-SOME/IP services can be discovered and subscribed using SOME/IP SD

*Use Case:* SD message that offers the service is sent as answer to a find message to

exactly one receiver.

*AppliesTo:* FO *Dependencies:* –

c*[\(RS\\_Main\\_00280\)](#page-8-1)*

**ticast messages** d

*AppliesTo:* FO *Dependencies:* –

c*[\(RS\\_Main\\_00280\)](#page-8-1)*

*Rationale:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*AppliesTo:* FO *Dependencies:* –

–

data.

–

**SOME/IP and non-SOME/IP services** d

protocol.

–

c*[\(RS\\_Main\\_00280,](#page-8-1) [RS\\_Main\\_01002\)](#page-8-2)*

*Supporting Material:*

Protocol

<span id="page-11-0"></span>**[RS\_SOMEIPSD\_00005] SOME/IP Service Discovery Protocol shall support dif-**

*Description:* SOME/IP Service Discovery Protocol shall support different versions of the same service with different levels of functionality.

*Rationale:* New ECUs can understand multiple versions of a service and can be reused in

<span id="page-11-1"></span>**[RS\_SOMEIPSD\_00006] SOME/IP Service Discovery Protocol shall define the for-**

*Description:* SOME/IP Service Discovery Protocol shall define the format of the Service

*Rationale:* Header and payload needs to be defined to enable communication of service

<span id="page-11-2"></span>**[RS\_SOMEIPSD\_00007] SOME/IP Service Discovery Protocol shall define or-**

The lowest level shall be supported by every implementation. *Rationale:* Enable small ECUs with low resource to participate at service discovery with a

12 of 21 Document ID 801: AUTOSAR\_FO\_RS\_SOMEIPServiceDiscoveryProtocol

*Use Case:* Small ECUs can implement fewer features than large ECUs with a lot of

SOME/IP Service Discovery Protocol shall define ordered feature sets for compliance of implementations which provide different levels of functionality.

Discovery header and payload

*Use Case:* Service Discovery between different parties.

**dered feature sets for compliance of implementations** d

basic feature set.

resources.

–

discovery between different parties

**ferent versions of the same service** d

–

c*[\(RS\\_Main\\_00280,](#page-8-1) [RS\\_Main\\_01002\)](#page-8-2)*

–

**mat of the Service Discovery message** d

*AppliesTo:* FO *Dependencies:* –

*AppliesTo:* FO *Dependencies:* –

c*[\(RS\\_Main\\_00280\)](#page-8-1)*

*Supporting Material:*

*Description:*

*Supporting Material:*

*AppliesTo:* FO *Dependencies:* –

c*[\(RS\\_Main\\_00280\)](#page-8-1)*

*Supporting Material:*

older vehicles. *Use Case:* Reusage of new ECUs in older vehicles. Protocol

<span id="page-12-0"></span>**[RS\_SOMEIPSD\_00022] SOME/IP Service Discovery shall operate in a distributed**

*Description:* SOME/IP Service Discovery shall operate in a distributed manner with no

*Rationale:* A centralized service directory would impose a single point of failure and could

<span id="page-12-1"></span>**[RS\_SOMEIPSD\_00024] SOME/IP Service Discovery shall support configurable**

*Description:* SOME/IP Service Discovery shall support configurable timings to enable state

<span id="page-12-2"></span>**[RS\_SOMEIPSD\_00026] SOMEIPSD shall group events in accordance with**

13 of 21 Document ID 801: AUTOSAR\_FO\_RS\_SOMEIPServiceDiscoveryProtocol

*Description:* Grouping events into SOMEIPSD eventgroups shall be implemented in

accordance with SOMEIP Protocol.

*Rationale:* Service Discovery is based on SOME/IP

changes after a certain time has passed.

*Rationale:* The times need to be configurable to meet different in vehicle network

centralized service directory.

*Use Case:* Robustness if single ECUs fail.

requirements. *Use Case:* Configuration of period of cyclic offers

–

c*[\(RS\\_Main\\_00280,](#page-8-1) [RS\\_Main\\_01002\)](#page-8-2)*

–

–

c*[\(RS\\_SOMEIP\\_00017,](#page-8-3) [RS\\_SOMEIP\\_00018\)](#page-8-4)*

become a performance bottleneck.

**manner** d

*AppliesTo:* FO *Dependencies:* –

*AppliesTo:* FO *Dependencies:* –

c*[\(RS\\_Main\\_00280\)](#page-8-1)*

**SOMEIP Protocol** d

*Use Case:* – *AppliesTo:* FO *Dependencies:* –

*Supporting Material:*

*Supporting Material:*

*Supporting Material:*

**timings** d

Protocol

<span id="page-13-0"></span>**4.2 Service Offering and Finding**

**find the location of service instances** d

party.

–

c*[\(RS\\_Main\\_00280,](#page-8-1) [RS\\_Main\\_01002\)](#page-8-2)*

**formation how to contact the communication partner** d

*Use Case:* Support IPv4 and IPv6 in parallel.

–

c*[\(RS\\_Main\\_00280,](#page-8-1) [RS\\_Main\\_01002\)](#page-8-2)*

–

c*[\(RS\\_Main\\_00280,](#page-8-1) [RS\\_Main\\_01002\)](#page-8-2)*

**transport text-based names of services** d

*AppliesTo:* FO *Dependencies:* –

*Supporting Material:*

*Description:*

*Supporting Material:*

*AppliesTo:* FO *Dependencies:* –

*AppliesTo:* FO *Dependencies:* –

*Supporting Material:*

<span id="page-13-1"></span>**[RS\_SOMEIPSD\_00008] SOME/IP Service Discovery Protocol shall support to**

*Description:* SOME/IP Service Discovery Protocol shall support to find the location of

*Rationale:* Locations of services needs to be known to the communication partners.

*Use Case:* Communicate with a service instance which location is unknown to the other

<span id="page-13-2"></span>**[RS\_SOMEIPSD\_00025] SOME/IP Service Discovery messages shall contain in-**

the communication partner. This information how to talk with the

*Rationale:* To establish communication with a remote partner endpoint information are needed, these depend on the used transport protocol.

<span id="page-13-3"></span>**[RS\_SOMEIPSD\_00009] SOME/IP Service Discovery Protocol shall support to**

14 of 21 Document ID 801: AUTOSAR\_FO\_RS\_SOMEIPServiceDiscoveryProtocol

names (human readable) of services additional to the unique identifiers.

*Description:* SOME/IP Service Discovery Protocol shall support to transport text-based

*Rationale:* During debugging text-based names are easier to understand. *Use Case:* Human readable identification of service during debugging.

SOME/IP Service Discovery messages shall contain information how to contact

communication partner shall be aware of the underlying transport protocol.

service instances within the local network.

Protocol

<span id="page-14-0"></span>**[RS\_SOMEIPSD\_00010] SOME/IP Service Discovery Protocol shall provide sup-**

*Description:* SOME/IP Service Discovery Protocol shall provide support to transport optional

<span id="page-14-1"></span>**[RS\_SOMEIPSD\_00011] SOME/IP Service Discovery Protocol shall provide sup-**

*Description:* SOME/IP Service Discovery Protocol shall provide support for load balancing

*Rationale:* Load balancing can be necessary if the load is not totally clear during system

*Use Case:* Multiple providers provide the same service to the subscribers. The load shall

<span id="page-14-2"></span>**[RS\_SOMEIPSD\_00012] SOME/IP Service Discovery Protocol shall support to**

*Description:* SOME/IP Service Discovery Protocol shall support to detect whether published service instances are active or terminated and inform subscribers.

15 of 21 Document ID 801: AUTOSAR\_FO\_RS\_SOMEIPServiceDiscoveryProtocol

*Rationale:* Services can shutdown ungracefully; some applications want to detect this.

to distribute service subscriptions evenly.

*Rationale:* During service discovery additional non standardized data might be needed.

data in addition to the standardized data.

*Use Case:* Instance selection based on additional criteria

**port to transport optional data** d

–

design phase.

**detect whether service instances are active** d

*Use Case:* Detection of ungraceful shutdown.

–

c*[\(RS\\_Main\\_00280,](#page-8-1) [RS\\_Main\\_01002\)](#page-8-2)*

–

c*[\(RS\\_Main\\_00280,](#page-8-1) [RS\\_Main\\_01002\)](#page-8-2)*

be evenly balanced.

*AppliesTo:* FO *Dependencies:* –

c*[\(RS\\_Main\\_00280\)](#page-8-1)*

**port for load balancing** d

*AppliesTo:* FO *Dependencies:* –

*AppliesTo:* FO *Dependencies:* –

*Supporting Material:*

*Supporting Material:*

*Supporting Material:*

Protocol

<span id="page-15-0"></span>**[RS\_SOMEIPSD\_00013] SOME/IP Service Discovery Protocol shall support to**

*Description:* SOME/IP Service Discovery Protocol shall support to actively offer published

<span id="page-15-1"></span>**[RS\_SOMEIPSD\_00014] SOME/IP Service Discovery Protocol shall support to**

*Description:* SOME/IP Service Discovery Protocol shall support to actively stop offering

*Rationale:* When a published service was gracefully terminated, it is necessary to inform the other parties that the service is not available anymore.

<span id="page-15-3"></span>**[RS\_SOMEIPSD\_00015] SOME/IP Service Discovery Protocol shall support to**

*Rationale:* Service based event communication is based on a publish/subscribe pattern to

5

16 of 21 Document ID 801: AUTOSAR\_FO\_RS\_SOMEIPServiceDiscoveryProtocol

*Description:* SOME/IP Service Discovery Protocol shall support to subscribe to events

which are provided by a service instance.

control the communication.

services to notify other parties.

*Use Case:* Graceful termination of published services

*Use Case:* Detection of available services without cyclic find messages

services to other communication partners within the local network.

**offer published services** d

*AppliesTo:* FO *Dependencies:* –

**stop offering services** d

*AppliesTo:* FO *Dependencies:* –

*Supporting Material:*

*Supporting Material:*

*Rationale:* Active propagation of services.

–

c*[\(RS\\_Main\\_00280,](#page-8-1) [RS\\_Main\\_01002\)](#page-8-2)*

–

c*[\(RS\\_Main\\_00280,](#page-8-1) [RS\\_Main\\_01002\)](#page-8-2)*

<span id="page-15-2"></span>**4.3 Event Subscriptions**

*Use Case:* Reception of events

**subscribe to events** d

*AppliesTo:* FO *Dependencies:* –

Protocol

4

<span id="page-16-0"></span>**[RS\_SOMEIPSD\_00016] SOME/IP Service Discovery Protocol shall support to**

*Description:* SOME/IP Service Discovery Protocol shall support to actively deny requested

*Rationale:* If a publisher cannot provide the requested event to a requester, it is necessary

<span id="page-16-1"></span>**[RS\_SOMEIPSD\_00017] SOME/IP Service Discovery Protocol shall support to**

17 of 21 Document ID 801: AUTOSAR\_FO\_RS\_SOMEIPServiceDiscoveryProtocol

*Description:* SOME/IP Service Discovery Protocol shall support to actively stop a

*Rationale:* When the data of an event is not needed any more by the receiver, the

subscription of subscribed events.

communication needs to be stopped. *Use Case:* Events provided by another party are not used any more.

to inform the subscriber about the rejection

*Supporting Material:*

**deny subscriptions** d

*AppliesTo:* FO *Dependencies:* –

*AppliesTo:* FO *Dependencies:* –

*Supporting Material:*

*Supporting Material:*

–

c*[\(RS\\_Main\\_00280,](#page-8-1) [RS\\_Main\\_01002\)](#page-8-2)*

–

c*[\(RS\\_Main\\_00280,](#page-8-1) [RS\\_Main\\_01002\)](#page-8-2)*

–

c*[\(RS\\_Main\\_00280,](#page-8-1) [RS\\_Main\\_01002\)](#page-8-2)*

**stop subscriptions to events** d

subscriptions to events.

*Use Case:* Prevention of overload of publisher

Protocol

<span id="page-17-1"></span>**[RS\_SOMEIPSD\_00018] SOME/IP Service Discovery Protocol shall support re-**

*Description:* SOME/IP Service Discovery Protocol shall support a detection whether service

*Rationale:* An ECU reboot can lead to lost internal state of a service provider and hence to data which do not fit the expectation of the subscriber.

<span id="page-17-2"></span>**[RS\_SOMEIPSD\_00019] SOME/IP Service Discovery Protocol shall standardize**

*Rationale:* Graceful error handling necessary if unexpected situations occur. The protocol

<span id="page-17-3"></span>**[RS\_SOMEIPSD\_00020] SOME/IP Service Discovery Protocol shall support TTL**

*Description:* SOME/IP Service Discovery Protocol shall support TTL for service discovery

*Use Case:* Limit erroneous state of service discovery to a maximal amount of time.

18 of 21 Document ID 801: AUTOSAR\_FO\_RS\_SOMEIPServiceDiscoveryProtocol

functionality that can be subject for timely expiration, e.g service offers.

TTL prevents that service discovery states (e.g. a service is offered) persists endlessly if updates of the sate (e.g. stop of a service offer) are omitted due to faulty implementations, configurations or due to other errors in the system.

needs to support this to give the applications the possibility to react on these.

*Description:* SOME/IP Service Discovery Protocol shall standardize error handling if

unexpected situations occur.

<span id="page-17-0"></span>**4.4 Error Handling**

*AppliesTo:* FO *Dependencies:* –

*Supporting Material:*

**error handling** d

*AppliesTo:* FO *Dependencies:* –

c*[\(RS\\_Main\\_00280\)](#page-8-1)*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*AppliesTo:* FO *Dependencies:* –

d

**boot detection of service providers** d

*Use Case:* Detection of ECU reboot

–

c*[\(RS\\_Main\\_00280,](#page-8-1) [RS\\_Main\\_01002\)](#page-8-2)*

*Use Case:* Reaction to errors.

–

–

provider were rebooted.

Protocol

19 of 21 Document ID 801: AUTOSAR\_FO\_RS\_SOMEIPServiceDiscoveryProtocol

c*[\(RS\\_Main\\_00280\)](#page-8-1)*

Protocol

<span id="page-19-0"></span>**5 References**

<span id="page-19-2"></span>[2] Glossary

<span id="page-19-1"></span>[1] Standardization Template

AUTOSAR\_FO\_TR\_Glossary

AUTOSAR\_FO\_TPS\_StandardizationTemplate

20 of 21 Document ID 801: AUTOSAR\_FO\_RS\_SOMEIPServiceDiscoveryProtocol

Protocol

<span id="page-20-0"></span>**A Change history of AUTOSAR traceable items**

links in the document.

none

none

none

**AUTOSAR Release R23-11**

<span id="page-20-2"></span>**A.1.1 Added Requirements in R23-11**

<span id="page-20-3"></span>**A.1.2 Changed Requirements in R23-11**

<span id="page-20-4"></span>**A.1.3 Deleted Requirements in R23-11**

Please note that the lists in this chapter also include traceable items that have been removed from the specification in a later version. These items do not appear as hyper-

<span id="page-20-1"></span>**A.1 Traceable item history of this document according to**

21 of 21 Document ID 801: AUTOSAR\_FO\_RS\_SOMEIPServiceDiscoveryProtocol

Protocol