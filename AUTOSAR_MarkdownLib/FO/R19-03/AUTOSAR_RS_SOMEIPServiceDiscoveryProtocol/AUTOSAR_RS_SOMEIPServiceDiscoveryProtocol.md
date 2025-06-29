Service Discovery Protocol

• No content changes

• Editorial changes

• No content changes

• No content changes

• Editorial changes

• Editorial changes

Document ID 801: AUTOSAR\_RS\_SOMEIPServiceDiscoveryProtocol

• Initial release

— AUTOSAR CONFIDENTIAL —

**Document Title** Requirements on SOME/IP

**Document Change History**

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Foundation

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 801

**Document Status** Final

**Part of Standard Release** 1.5.1

2019-03-29 1.5.1

2018-10-31 1.5.0

2018-03-29 1.4.0

2017-12-08 1.3.0

2017-10-27 1.2.0

2017-03-31 1.1.0

2016-11-30 1.0.0

1 of 19

AUTOSAR FO Release 1.5.1

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 801: AUTOSAR\_RS\_SOMEIPServiceDiscoveryProtocol

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

2 of 19

writing from the publisher.

AUTOSAR FO Release 1.5.1

[1 Scope of this document](#page-4-0) 5

[2 Acronyms and Abbreviations](#page-6-0) 7

[3 Requirements Tracing](#page-7-0) 8

[4 Requirements](#page-8-0) 9

[4.1 General](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [\[RS\\_SOMEIPSD\\_00021\] SOME/IP Service Discovery protocol shall](#page-8-2)

[\[RS\\_SOMEIPSD\\_00001\] SOME/IP Service Discovery Protocol shall be](#page-8-3)

[\[RS\\_SOMEIPSD\\_00002\] SOME/IP Service Discovery Protocol shall](#page-8-4)

[\[RS\\_SOMEIPSD\\_00003\] SOME/IP Service Discovery Protocol shall](#page-9-0)

[\[RS\\_SOMEIPSD\\_00004\] SOME/IP Service Discovery Protocol shall](#page-9-1)

[\[RS\\_SOMEIPSD\\_00005\] SOME/IP Service Discovery Protocol shall](#page-10-0)

[\[RS\\_SOMEIPSD\\_00006\] SOME/IP Service Discovery Protocol shall de-](#page-10-1)

[\[RS\\_SOMEIPSD\\_00007\] SOME/IP Service Discovery Protocol shall de-](#page-10-2)

[\[RS\\_SOMEIPSD\\_00022\] SOME/IP Service Discovery shall operate in a](#page-11-0)

[\[RS\\_SOMEIPSD\\_00024\] SOME/IP Service Discovery shall support](#page-11-1)

[4.2 Service Offering and Finding](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . 13 [\[RS\\_SOMEIPSD\\_00008\] SOME/IP Service Discovery Protocol shall](#page-12-1)

[\[RS\\_SOMEIPSD\\_00025\] SOME/IP Service Discovery messages shall](#page-12-2)

[\[RS\\_SOMEIPSD\\_00009\] SOME/IP Service Discovery Protocol shall](#page-13-0)

[\[RS\\_SOMEIPSD\\_00010\] SOME/IP Service Discovery Protocol shall](#page-13-1)

[\[RS\\_SOMEIPSD\\_00011\] SOME/IP Service Discovery Protocol shall](#page-13-2)

[\[RS\\_SOMEIPSD\\_00012\] SOME/IP Service Discovery Protocol shall](#page-14-0)

[\[RS\\_SOMEIPSD\\_00013\] SOME/IP Service Discovery Protocol shall](#page-14-1)

— AUTOSAR CONFIDENTIAL —

[provide functionality to discover services](#page-8-2) . . . . . . . . . . . 9

[used on top of SOME/IP Protocol](#page-8-3) . . . . . . . . . . . . . . . 9

[support unicast messages](#page-8-4) . . . . . . . . . . . . . . . . . . . 9

[support multicast messages](#page-9-0) . . . . . . . . . . . . . . . . . . 10

[support SOME/IP and non-SOME/IP services](#page-9-1) . . . . . . . . 10

[support different versions of the same service](#page-10-0) . . . . . . . . 11

[fine the format of the Service Discovery message](#page-10-1) . . . . . . 11

[fine ordered feature sets for compliance of implementations](#page-10-2) . 12

[distributed manner](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . . . 12

[configurable timings](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . 12

[support to find the location of service instances](#page-12-1) . . . . . . . . 13

[contain information how to contact the communication partner](#page-12-2) 13

[support to transport text-based names of services](#page-13-0) . . . . . . 14

[provide support to transport optional data](#page-13-1) . . . . . . . . . . . 14

[provide support for load balancing](#page-13-2) . . . . . . . . . . . . . . . 14

[support to detect whether service instances are active](#page-14-0) . . . . 15

[support to offer published services](#page-14-1) . . . . . . . . . . . . . . . 15

Document ID 801: AUTOSAR\_RS\_SOMEIPServiceDiscoveryProtocol

[1.1 Document Conventions](#page-5-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 6

**Table of Contents**

3 of 19

AUTOSAR FO Release 1.5.1

[\[RS\\_SOMEIPSD\\_00014\] SOME/IP Service Discovery Protocol shall](#page-15-0)

[4.3 Event Subscriptions](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [\[RS\\_SOMEIPSD\\_00015\] SOME/IP Service Discovery Protocol shall](#page-15-2)

[\[RS\\_SOMEIPSD\\_00016\] SOME/IP Service Discovery Protocol shall](#page-15-3)

[\[RS\\_SOMEIPSD\\_00017\] SOME/IP Service Discovery Protocol shall](#page-16-0)

[4.4 Error Handling](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [\[RS\\_SOMEIPSD\\_00018\] SOME/IP Service Discovery Protocol shall](#page-16-2)

[\[RS\\_SOMEIPSD\\_00019\] SOME/IP Service Discovery Protocol shall](#page-17-0)

[\[RS\\_SOMEIPSD\\_00020\] SOME/IP Service Discovery Protocol shall](#page-17-1)

[5 References](#page-18-0) 19

— AUTOSAR CONFIDENTIAL —

Document ID 801: AUTOSAR\_RS\_SOMEIPServiceDiscoveryProtocol

4 of 19

[support to stop offering services](#page-15-0) . . . . . . . . . . . . . . . . 16

[support to subscribe to events](#page-15-2) . . . . . . . . . . . . . . . . . 16

[support to deny subscriptions](#page-15-3) . . . . . . . . . . . . . . . . . . 16

[support to stop subscriptions to events](#page-16-0) . . . . . . . . . . . . 17

[support reboot detection of service providers](#page-16-2) . . . . . . . . . 17

[standardize error handling](#page-17-0) . . . . . . . . . . . . . . . . . . . 18

[support TTL](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 18

AUTOSAR FO Release 1.5.1

<span id="page-4-0"></span>**1 Scope of this document**

Service Instances and their locations.

mechanisms underneath.

5 of 19

messages to receivers requiring them (Publish/Subscribe).

The main tasks of Service Discovery is managing the availability (Find/Offer) of functional entities - called services - in the in-vehicle communication as well as managing the need for sending event messages to the network. This allows sending only event

With Service Discovery different ECUs can offer Service Instances and find available Service Instances within the vehicle network. Service Instances are single implementations of a service that is defined by its service interface. An ECU can stop offering a Service Instance it was offering before. Later finds to such a service instance will remain unanswered. In the AUTOSAR context, a find is an operation to identify available

This document contains the requirements that shall be fulfilled by the SOME/IP Service Discovery protocol to offer this functionality based on SOME/IP communication

— AUTOSAR CONFIDENTIAL —

Document ID 801: AUTOSAR\_RS\_SOMEIPServiceDiscoveryProtocol

AUTOSAR FO Release 1.5.1

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

— AUTOSAR CONFIDENTIAL —

Document ID 801: AUTOSAR\_RS\_SOMEIPServiceDiscoveryProtocol

<span id="page-5-0"></span>**1.1 Document Conventions**

([\[1\]](#page-18-1)).

6 of 19

Traceability ([\[1\]](#page-18-1)).

AUTOSAR FO Release 1.5.1

<span id="page-6-0"></span>**2 Acronyms and Abbreviations**

**Abbreviation / Acronym: Description:**

TTL Time-to-Live

Event

7 of 19

specification that are not included in the [\[2,](#page-18-2) AUTOSAR glossary].

The glossary below includes acronyms and abbreviations relevant to the SOME/IP

Client The ECU using the service instance of a server shall be called

Eventgroup A logical grouping of events and notification events of fields inside

Field A field does represent a status and thus has a valid value at all

Finding a service instance Sending a SOME/IP-SD message in order to find a needed ser-

Notifier Sends out event message with a new value on change of the

Offering a service instance An ECU implements an instance of a service and tells other

Server The ECU offering a service instance shall be called server in the context of this service instance. Service A logical combination of zero or more methods, zero or more events, and zero or more fields. Service Instance Implementation of a service, which can exist more than once in

Setter A Request/Response call that allows write access to a field.

**Table 2.1: Acronyms and Abbreviations**

— AUTOSAR CONFIDENTIAL —

Document ID 801: AUTOSAR\_RS\_SOMEIPServiceDiscoveryProtocol

Getter A Request/Response call that allows read access to a field. Method A method, procedure, function, or subroutine that is called/in-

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

AUTOSAR FO Release 1.5.1

[\[RS\\_SOMEIPSD\\_00001\]](#page-8-3) [\[RS\\_SOMEIPSD\\_00002\]](#page-8-4) [\[RS\\_SOMEIPSD\\_00003\]](#page-9-0) [\[RS\\_SOMEIPSD\\_00004\]](#page-9-1) [\[RS\\_SOMEIPSD\\_00005\]](#page-10-0) [\[RS\\_SOMEIPSD\\_00006\]](#page-10-1) [\[RS\\_SOMEIPSD\\_00007\]](#page-10-2) [\[RS\\_SOMEIPSD\\_00008\]](#page-12-1) [\[RS\\_SOMEIPSD\\_00009\]](#page-13-0) [\[RS\\_SOMEIPSD\\_00010\]](#page-13-1) [\[RS\\_SOMEIPSD\\_00011\]](#page-13-2) [\[RS\\_SOMEIPSD\\_00012\]](#page-14-0) [\[RS\\_SOMEIPSD\\_00013\]](#page-14-1) [\[RS\\_SOMEIPSD\\_00014\]](#page-15-0) [\[RS\\_SOMEIPSD\\_00015\]](#page-15-2) [\[RS\\_SOMEIPSD\\_00016\]](#page-15-3) [\[RS\\_SOMEIPSD\\_00017\]](#page-16-0) [\[RS\\_SOMEIPSD\\_00018\]](#page-16-2) [\[RS\\_SOMEIPSD\\_00019\]](#page-17-0) [\[RS\\_SOMEIPSD\\_00020\]](#page-17-1) [\[RS\\_SOMEIPSD\\_00021\]](#page-8-2) [\[RS\\_SOMEIPSD\\_00022\]](#page-11-0) [\[RS\\_SOMEIPSD\\_00024\]](#page-11-1) [\[RS\\_SOMEIPSD\\_00025\]](#page-12-2)

[\[RS\\_SOMEIPSD\\_00004\]](#page-9-1) [\[RS\\_SOMEIPSD\\_00005\]](#page-10-0) [\[RS\\_SOMEIPSD\\_00008\]](#page-12-1) [\[RS\\_SOMEIPSD\\_00009\]](#page-13-0) [\[RS\\_SOMEIPSD\\_00011\]](#page-13-2) [\[RS\\_SOMEIPSD\\_00012\]](#page-14-0) [\[RS\\_SOMEIPSD\\_00013\]](#page-14-1) [\[RS\\_SOMEIPSD\\_00014\]](#page-15-0) [\[RS\\_SOMEIPSD\\_00015\]](#page-15-2) [\[RS\\_SOMEIPSD\\_00016\]](#page-15-3) [\[RS\\_SOMEIPSD\\_00017\]](#page-16-0) [\[RS\\_SOMEIPSD\\_00018\]](#page-16-2) [\[RS\\_SOMEIPSD\\_00021\]](#page-8-2) [\[RS\\_SOMEIPSD\\_00022\]](#page-11-0) [\[RS\\_SOMEIPSD\\_00025\]](#page-12-2)

<span id="page-7-0"></span>**3 Requirements Tracing**

<span id="page-7-1"></span>**[RS\_Main\_00280]** AUTOSAR shall support

<span id="page-7-2"></span>**[RS\_Main\_01002]** AUTOSAR shall support

8 of 19

service-oriented communication

— AUTOSAR CONFIDENTIAL —

Document ID 801: AUTOSAR\_RS\_SOMEIPServiceDiscoveryProtocol

The following table references the requirements fulfilled by this document.

**Feature Description Satisfied by**

standardized automotive communication protocols AUTOSAR FO Release 1.5.1

<span id="page-8-2"></span>**[RS\_SOMEIPSD\_00021] SOME/IP Service Discovery protocol shall provide func-**

*Description:* SOME/IP Service Discovery protocol shall provide functionality to discovery services and communication paths during runtime.

*Rationale:* Service discovery in combination with service-based communication allows a

*Use Case:* Communication between partners is not statically defined during system design

<span id="page-8-3"></span>**[RS\_SOMEIPSD\_00001] SOME/IP Service Discovery Protocol shall be used on**

*Description:* SOME/IP Service Discovery Protocol shall be used on top of SOME/IP Protocol to serialize and communicate service discovery related messages.

*Rationale:* SOME/IP Service Discovery is specialized on SOME/IP based communication,

<span id="page-8-4"></span>**[RS\_SOMEIPSD\_00002] SOME/IP Service Discovery Protocol shall support uni-**

— AUTOSAR CONFIDENTIAL —

Document ID 801: AUTOSAR\_RS\_SOMEIPServiceDiscoveryProtocol

common functionality needs only to be designed and implemented once.

communication which was not predefined during system design phase.

<span id="page-8-0"></span>**4 Requirements**

**tionality to discover services** d

phase.

–

c*[\(RS\\_Main\\_00280,](#page-7-1) [RS\\_Main\\_01002\)](#page-7-2)*

–

*Use Case:* Service discovery of SOME/IP services.

**top of SOME/IP Protocol** d

*Type:* valid

*AppliesTo:* FO *Dependencies:* –

c*[\(RS\\_Main\\_00280\)](#page-7-1)*

**cast messages** d

9 of 19

*Supporting Material:*

*Type:* valid

*AppliesTo:* FO *Dependencies:* –

*Supporting Material:*

<span id="page-8-1"></span>**4.1 General**

AUTOSAR FO Release 1.5.1

*Description:* SOME/IP Service Discovery Protocol shall support unicast Service Discovery messages which are sent to exactly one receiver.

*Use Case:* SD message that offers the service is sent as answer to a find message to

<span id="page-9-0"></span>**[RS\_SOMEIPSD\_00003] SOME/IP Service Discovery Protocol shall support mul-**

*Description:* SOME/IP Service Discovery Protocol shall support multicast Service Discovery messages which are sent from one sender to many receivers.

<span id="page-9-1"></span>**[RS\_SOMEIPSD\_00004] SOME/IP Service Discovery Protocol shall support**

data which belongs to SOME/IP and non-SOME/IP services.

5

— AUTOSAR CONFIDENTIAL —

but they are used afterwards without SOME/IP.

*Use Case:* SD message that offers the service is sent via IP multicast.

Low bandwidth consumption in comparison with unicast because multicast can be used to save data transmission if many receivers shall receive the same

SOME/IP Service Discovery Protocol shall support to publish and subscribe to

Non-SOME/IP services can be discovered and subscribed using SOME/IP SD

Document ID 801: AUTOSAR\_RS\_SOMEIPServiceDiscoveryProtocol

receivers the bandwidth usage is reduced.

exactly one receiver.

Unicast messages are a mechanism to hide data for certain receivers that do not need to spend processing resources on reception of unwanted data. Furthermore, also in switched network segments that don't contain any

*Type:* valid

*AppliesTo:* FO *Dependencies:* –

c*[\(RS\\_Main\\_00280\)](#page-7-1)*

**ticast messages** d

*Rationale:*

*Supporting Material:*

*Type:* valid

*AppliesTo:* FO *Dependencies:* –

c*[\(RS\\_Main\\_00280\)](#page-7-1)*

*Type:* valid

*Description:*

10 of 19

–

data.

–

**SOME/IP and non-SOME/IP services** d

*Rationale:*

*Supporting Material:*

AUTOSAR FO Release 1.5.1

4

<span id="page-10-0"></span>**[RS\_SOMEIPSD\_00005] SOME/IP Service Discovery Protocol shall support dif-**

*Description:* SOME/IP Service Discovery Protocol shall support different versions of the same service with different levels of functionality.

*Rationale:* New ECUs can understand multiple versions of a service and can be reused in

<span id="page-10-1"></span>**[RS\_SOMEIPSD\_00006] SOME/IP Service Discovery Protocol shall define the for-**

*Description:* SOME/IP Service Discovery Protocol shall define the format of the Service

*Rationale:* Header and payload needs to be defined to enable communication of service

— AUTOSAR CONFIDENTIAL —

Document ID 801: AUTOSAR\_RS\_SOMEIPServiceDiscoveryProtocol

Discovery header and payload

*Use Case:* Service Discovery between different parties.

discovery between different parties

*Rationale:* All services in the vehicle can be coordinated by the same service discovery

*Use Case:* Use service discovery for legacy and new communication

protocol.

–

c*[\(RS\\_Main\\_00280,](#page-7-1) [RS\\_Main\\_01002\)](#page-7-2)*

**ferent versions of the same service** d

–

c*[\(RS\\_Main\\_00280,](#page-7-1) [RS\\_Main\\_01002\)](#page-7-2)*

–

**mat of the Service Discovery message** d

older vehicles. *Use Case:* Reusage of new ECUs in older vehicles.

*AppliesTo:* FO *Dependencies:* –

*Type:* valid

*AppliesTo:* FO *Dependencies:* –

*Type:* valid

*AppliesTo:* FO *Dependencies:* –

<span id="page-10-2"></span>c*[\(RS\\_Main\\_00280\)](#page-7-1)*

*Supporting Material:*

11 of 19

*Supporting Material:*

*Supporting Material:*

AUTOSAR FO Release 1.5.1

**[RS\_SOMEIPSD\_00007] SOME/IP Service Discovery Protocol shall define or-**

The lowest level shall be supported by every implementation. *Rationale:* Enable small ECUs with low resource to participate at service discovery with a

<span id="page-11-0"></span>**[RS\_SOMEIPSD\_00022] SOME/IP Service Discovery shall operate in a distributed**

*Description:* SOME/IP Service Discovery shall operate in a distributed manner with no

*Rationale:* A centralized service directory would impose a single point of failure and could

<span id="page-11-1"></span>**[RS\_SOMEIPSD\_00024] SOME/IP Service Discovery shall support configurable**

*Description:* SOME/IP Service Discovery shall support configurable timings to enable state

5

— AUTOSAR CONFIDENTIAL —

Document ID 801: AUTOSAR\_RS\_SOMEIPServiceDiscoveryProtocol

changes after a certain time has passed.

*Rationale:* The times need to be configurable to meet different in vehicle network

centralized service directory.

*Use Case:* Robustness if single ECUs fail.

requirements.

–

c*[\(RS\\_Main\\_00280,](#page-7-1) [RS\\_Main\\_01002\)](#page-7-2)*

become a performance bottleneck.

*Use Case:* Small ECUs can implement fewer features than large ECUs with a lot of

SOME/IP Service Discovery Protocol shall define ordered feature sets for compliance of implementations which provide different levels of functionality.

**dered feature sets for compliance of implementations** d

basic feature set.

resources.

–

*Type:* valid

*AppliesTo:* FO *Dependencies:* –

c*[\(RS\\_Main\\_00280\)](#page-7-1)*

*Type:* valid

*AppliesTo:* FO *Dependencies:* –

*Type:* valid

*Supporting Material:*

**timings** d

12 of 19

*Description:*

*Supporting Material:*

**manner** d

AUTOSAR FO Release 1.5.1

4

<span id="page-12-1"></span>**[RS\_SOMEIPSD\_00008] SOME/IP Service Discovery Protocol shall support to**

*Description:* SOME/IP Service Discovery Protocol shall support to find the location of

*Rationale:* Locations of services needs to be known to the communication partners.

*Use Case:* Communicate with a service instance which location is unknown to the other

<span id="page-12-2"></span>**[RS\_SOMEIPSD\_00025] SOME/IP Service Discovery messages shall contain in-**

the communication partner. This information how to talk with the

*Rationale:* To establish communication with a remote partner endpoint information are needed, these depend on the used transport protocol.

5

— AUTOSAR CONFIDENTIAL —

SOME/IP Service Discovery messages shall contain information how to contact

Document ID 801: AUTOSAR\_RS\_SOMEIPServiceDiscoveryProtocol

communication partner shall be aware of the underlying transport protocol.

service instances within the local network.

*Use Case:* Configuration of period of cyclic offers

–

<span id="page-12-0"></span>**4.2 Service Offering and Finding**

**find the location of service instances** d

party.

–

c*[\(RS\\_Main\\_00280,](#page-7-1) [RS\\_Main\\_01002\)](#page-7-2)*

**formation how to contact the communication partner** d

*Use Case:* Support IPv4 and IPv6 in parallel.

*AppliesTo:* FO *Dependencies:* –

c*[\(RS\\_Main\\_00280\)](#page-7-1)*

*Type:* valid

*AppliesTo:* FO *Dependencies:* –

*Type:* valid

*AppliesTo:* FO *Dependencies:* –

*Description:*

13 of 19

*Supporting Material:*

*Supporting Material:*

AUTOSAR FO Release 1.5.1

4

<span id="page-13-0"></span>**[RS\_SOMEIPSD\_00009] SOME/IP Service Discovery Protocol shall support to**

<span id="page-13-1"></span>**[RS\_SOMEIPSD\_00010] SOME/IP Service Discovery Protocol shall provide sup-**

*Description:* SOME/IP Service Discovery Protocol shall provide support to transport optional

<span id="page-13-2"></span>**[RS\_SOMEIPSD\_00011] SOME/IP Service Discovery Protocol shall provide sup-**

— AUTOSAR CONFIDENTIAL —

Document ID 801: AUTOSAR\_RS\_SOMEIPServiceDiscoveryProtocol

*Rationale:* During service discovery additional non standardized data might be needed.

data in addition to the standardized data.

*Use Case:* Instance selection based on additional criteria

names (human readable) of services additional to the unique identifiers.

*Description:* SOME/IP Service Discovery Protocol shall support to transport text-based

*Rationale:* During debugging text-based names are easier to understand. *Use Case:* Human readable identification of service during debugging.

*Supporting Material:*

–

c*[\(RS\\_Main\\_00280,](#page-7-1) [RS\\_Main\\_01002\)](#page-7-2)*

–

c*[\(RS\\_Main\\_00280,](#page-7-1) [RS\\_Main\\_01002\)](#page-7-2)*

**port to transport optional data** d

–

*Type:* valid

*AppliesTo:* FO *Dependencies:* –

c*[\(RS\\_Main\\_00280\)](#page-7-1)*

**port for load balancing** d

*Supporting Material:*

14 of 19

*Type:* valid

*AppliesTo:* FO *Dependencies:* –

*Supporting Material:*

**transport text-based names of services** d

AUTOSAR FO Release 1.5.1

*Description:* SOME/IP Service Discovery Protocol shall provide support for load balancing

*Rationale:* Load balancing can be necessary if the load is not totally clear during system

*Use Case:* Multiple providers provide the same service to the subscribers. The load shall

<span id="page-14-0"></span>**[RS\_SOMEIPSD\_00012] SOME/IP Service Discovery Protocol shall support to de-**

*Description:* SOME/IP Service Discovery Protocol shall support to detect whether published service instances are active or terminated and inform subscribers.

<span id="page-14-1"></span>**[RS\_SOMEIPSD\_00013] SOME/IP Service Discovery Protocol shall support to of-**

*Description:* SOME/IP Service Discovery Protocol shall support to actively offer published

5

— AUTOSAR CONFIDENTIAL —

Document ID 801: AUTOSAR\_RS\_SOMEIPServiceDiscoveryProtocol

*Use Case:* Detection of available services without cyclic find messages

services to other communication partners within the local network.

*Rationale:* Services can shutdown ungracefully; some applications want to detect this.

to distribute service subscriptions evenly.

design phase.

–

c*[\(RS\\_Main\\_00280,](#page-7-1) [RS\\_Main\\_01002\)](#page-7-2)*

–

c*[\(RS\\_Main\\_00280,](#page-7-1) [RS\\_Main\\_01002\)](#page-7-2)*

*Rationale:* Active propagation of services.

**tect whether service instances are active** d

*Use Case:* Detection of ungraceful shutdown.

be evenly balanced.

*Type:* valid

*AppliesTo:* FO *Dependencies:* –

*Type:* valid

*AppliesTo:* FO *Dependencies:* –

**fer published services** d

*Type:* valid

*AppliesTo:* FO *Dependencies:* –

15 of 19

*Supporting Material:*

*Supporting Material:*

AUTOSAR FO Release 1.5.1

4

<span id="page-15-0"></span>**[RS\_SOMEIPSD\_00014] SOME/IP Service Discovery Protocol shall support to**

*Description:* SOME/IP Service Discovery Protocol shall support to actively stop offering

*Rationale:* When a published service was gracefully terminated, it is necessary to inform the other parties that the service is not available anymore.

<span id="page-15-2"></span>**[RS\_SOMEIPSD\_00015] SOME/IP Service Discovery Protocol shall support to**

*Description:* SOME/IP Service Discovery Protocol shall support to subscribe to events

*Rationale:* Service based event communication is based on a publish/subscribe pattern to

<span id="page-15-3"></span>**[RS\_SOMEIPSD\_00016] SOME/IP Service Discovery Protocol shall support to**

— AUTOSAR CONFIDENTIAL —

Document ID 801: AUTOSAR\_RS\_SOMEIPServiceDiscoveryProtocol

which are provided by a service instance.

control the communication.

services to notify other parties.

*Use Case:* Graceful termination of published services

*Supporting Material:*

–

c*[\(RS\\_Main\\_00280,](#page-7-1) [RS\\_Main\\_01002\)](#page-7-2)*

–

c*[\(RS\\_Main\\_00280,](#page-7-1) [RS\\_Main\\_01002\)](#page-7-2)*

<span id="page-15-1"></span>**4.3 Event Subscriptions**

*Use Case:* Reception of events

–

c*[\(RS\\_Main\\_00280,](#page-7-1) [RS\\_Main\\_01002\)](#page-7-2)*

**subscribe to events** d

*Type:* valid

*AppliesTo:* FO *Dependencies:* –

**deny subscriptions** d

*Supporting Material:*

16 of 19

**stop offering services** d

*Type:* valid

*AppliesTo:* FO *Dependencies:* –

*Supporting Material:*

AUTOSAR FO Release 1.5.1

*Description:* SOME/IP Service Discovery Protocol shall support to actively deny requested

*Rationale:* If a publisher cannot provide the requested event to a requester, it is necessary

<span id="page-16-0"></span>**[RS\_SOMEIPSD\_00017] SOME/IP Service Discovery Protocol shall support to**

<span id="page-16-2"></span>**[RS\_SOMEIPSD\_00018] SOME/IP Service Discovery Protocol shall support re-**

*Description:* SOME/IP Service Discovery Protocol shall support a detection whether service

*Rationale:* An ECU reboot can lead to lost internal state of a service provider and hence to data which do not fit the expectation of the subscriber. 5

— AUTOSAR CONFIDENTIAL —

Document ID 801: AUTOSAR\_RS\_SOMEIPServiceDiscoveryProtocol

*Description:* SOME/IP Service Discovery Protocol shall support to actively stop a

*Rationale:* When the data of an event is not needed any more by the receiver, the

subscription of subscribed events.

communication needs to be stopped. *Use Case:* Events provided by another party are not used any more.

to inform the subscriber about the rejection

subscriptions to events.

*Use Case:* Prevention of overload of publisher

–

c*[\(RS\\_Main\\_00280,](#page-7-1) [RS\\_Main\\_01002\)](#page-7-2)*

–

c*[\(RS\\_Main\\_00280,](#page-7-1) [RS\\_Main\\_01002\)](#page-7-2)*

**boot detection of service providers** d

provider were rebooted.

**stop subscriptions to events** d

*Type:* valid

*AppliesTo:* FO *Dependencies:* –

<span id="page-16-1"></span>**4.4 Error Handling**

*Type:* valid

17 of 19

*Supporting Material:*

*Type:* valid

*AppliesTo:* FO *Dependencies:* –

*Supporting Material:*

AUTOSAR FO Release 1.5.1

4

<span id="page-17-0"></span>**[RS\_SOMEIPSD\_00019] SOME/IP Service Discovery Protocol shall standardize**

*Rationale:* Graceful error handling necessary if unexpected situations occur. The protocol

<span id="page-17-1"></span>**[RS\_SOMEIPSD\_00020] SOME/IP Service Discovery Protocol shall support TTL**

*Description:* SOME/IP Service Discovery Protocol shall support TTL for service discovery

*Use Case:* Limit erroneous state of service discovery to a maximal amount of time.

— AUTOSAR CONFIDENTIAL —

Document ID 801: AUTOSAR\_RS\_SOMEIPServiceDiscoveryProtocol

functionality that can be subject for timely expiration, e.g service offers.

TTL prevents that service discovery states (e.g. a service is offered) persists endlessly if updates of the sate (e.g. stop of a service offer) are omitted due to faulty implementations, configurations or due to other errors in the system.

needs to support this to give the applications the possibility to react on these.

*Description:* SOME/IP Service Discovery Protocol shall standardize error handling if

unexpected situations occur.

*Use Case:* Detection of ECU reboot

–

c*[\(RS\\_Main\\_00280,](#page-7-1) [RS\\_Main\\_01002\)](#page-7-2)*

*Use Case:* Reaction to errors.

–

*AppliesTo:* FO *Dependencies:* –

*Supporting Material:*

**error handling** d

*Type:* valid

*AppliesTo:* FO *Dependencies:* –

c*[\(RS\\_Main\\_00280\)](#page-7-1)*

*Type:* valid

*AppliesTo:* FO *Dependencies:* –

c*[\(RS\\_Main\\_00280\)](#page-7-1)*

–

*Supporting Material:*

*Rationale:*

*Supporting Material:*

18 of 19

d

AUTOSAR FO Release 1.5.1

<span id="page-18-0"></span>**5 References**

<span id="page-18-1"></span>[1] Standardization Template

AUTOSAR\_TR\_Glossary

AUTOSAR\_TPS\_StandardizationTemplate

— AUTOSAR CONFIDENTIAL —

Document ID 801: AUTOSAR\_RS\_SOMEIPServiceDiscoveryProtocol

**References**

<span id="page-18-2"></span>[2] Glossary

19 of 19

AUTOSAR FO Release 1.5.1