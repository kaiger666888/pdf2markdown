• Communication Groups marked as

• Removed RESTful communication

**–** Traceability to Safety Requirements

• Raw Data Streaming requirements set to

• Service uniqueness: Offered service with Fully Qualified Service ID

• Communication Groups (draft)

• Added security requirements

• Static service connection

**–** Events and methods

OBSOLETE

• Editorial changes

• Editorial changes

• E2E protection

valid

5

1 of 34 Document ID 716: AUTOSAR\_AP\_RS\_CommunicationManagement

**Document Title** Requirements on Communication

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R23-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 716

Management

• Added new chapter Requirements

**–** Signal2Service Translation

**–** Raw Data Streaming Communication **–** Changed Document Status from Final

**–** Service Versioning

• Additional E2E support

• Minor changes and bugfixes

• E2E Protection of Methods

• Minor changes and bugfixes

• Introduction of E2E protected

• Minor changes and bugfixes

• Introduction of RESTful communication

• REST Network Binding

• Introduction of Fields

communication

• Queuing of events

• Initial release

2 of 34 Document ID 716: AUTOSAR\_AP\_RS\_CommunicationManagement

• Automatic Reconnection of Proxies

• No content changes

to published

Guidelines

• Introduced

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2019-11-28 R19-11

2019-03-29 19-03

2018-10-31 18-10

2018-03-29 18-03

2017-10-27 17-10

2017-03-31 17-03

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 34 Document ID 716: AUTOSAR\_AP\_RS\_CommunicationManagement

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Scope of document](#page-4-0) 5

[2 Conventions to be used](#page-5-0) 6

[3 Acronyms and abbreviations](#page-7-0) 8

[4 Requirements Specification](#page-8-0) 9

[4.1 Functional overview](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [4.2 Functional Requirements](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [4.2.1 General requirements](#page-8-3) . . . . . . . . . . . . . . . . . . . . . . . 9 [4.2.2 Service-oriented communication](#page-10-0) . . . . . . . . . . . . . . . . . 11 [4.2.2.1 Communication between applications](#page-10-1) . . . . . . . . . 11 [4.2.2.2 Service discovery](#page-13-0) . . . . . . . . . . . . . . . . . . . . . 14 [4.2.2.3 Static Service Connection](#page-16-0) . . . . . . . . . . . . . . . . 17 [4.2.2.4 Communication](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . 18

> [4.2.2.4.1 Events](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . 18 [4.2.2.4.2 Methods](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . 20 [4.2.2.4.3 Fields](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . 24

[4.2.3 Raw Data Streaming Communication](#page-26-0) . . . . . . . . . . . . . . 27 [4.2.4 Communication Group](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . 28 [4.2.5 Security](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [4.3 Non-Functional Requirements](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . . 30

[5 Requirements Tracing](#page-30-0) 31

[6 References](#page-32-0) 33

[A Change history of AUTOSAR traceable items](#page-33-0) 34

4 of 34 Document ID 716: AUTOSAR\_AP\_RS\_CommunicationManagement

[lease R23-11](#page-33-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [A.1.1 Added Requirements in R23-11](#page-33-2) . . . . . . . . . . . . . . . . . 34 [A.1.2 Changed Requirements in R23-11](#page-33-3) . . . . . . . . . . . . . . . . 34 [A.1.3 Deleted Requirements in R23-11](#page-33-4) . . . . . . . . . . . . . . . . . 34

[A.1 Traceable item history of this document according to AUTOSAR Re-](#page-33-1)

[2.1 Requirements Guidelines](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [2.1.1 Requirements quality](#page-5-2) . . . . . . . . . . . . . . . . . . . . . . . 6 [2.1.2 Requirements identification](#page-5-3) . . . . . . . . . . . . . . . . . . . . 6 [2.1.3 Requirements status](#page-6-0) . . . . . . . . . . . . . . . . . . . . . . . . 7

**Contents**

This document specifies requirements on Communication Management of the

5 of 34 Document ID 716: AUTOSAR\_AP\_RS\_CommunicationManagement

<span id="page-4-0"></span>**1 Scope of document**

AUTOSAR Adaptive Platform.

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceabil-

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

The key words "MUST", "MUST NOT", "REQUIRED", "SHALL", "SHALL NOT", "SHOULD", "SHOULD NOT", "RECOMMENDED", "MAY", and "OPTIONAL" in this

Note that the requirement level of the document in which they are used modifies the

nition is an absolute requirement of the specification due to legal issues.

is an absolute prohibition of the specification due to legal issues.

an absolute requirement of the specification.

• MUST: This word, or the adjective "LEGALLY REQUIRED", means that the defi-

• MUST NOT: This phrase, or the phrase "MUST NOT", means that the definition

• SHALL: This phrase, or the adjective "REQUIRED", means that the definition is

• SHALL NOT: This phrase means that the definition is an absolute prohibition of

• SHOULD: This word, or the adjective "RECOMMENDED", means that there may exist valid reasons in particular circumstances to ignore a particular item, but the full implications must be understood and carefully weighed before choosing a

• SHOULD NOT: This phrase, or the phrase "NOT RECOMMENDED", means that there may exist valid reasons in particular circumstances when the particular behavior is acceptable or even useful, but the full implications should be understood and the case carefully weighed before implementing any behavior described with

• MAY: This word, or the adjective "OPTIONAL", means that an item is truly optional. One vendor may choose to include the item because a particular market-

6 of 34 Document ID 716: AUTOSAR\_AP\_RS\_CommunicationManagement

<span id="page-5-0"></span>**2 Conventions to be used**

<span id="page-5-1"></span>**2.1 Requirements Guidelines**

<span id="page-5-3"></span>**2.1.2 Requirements identification**

document are to be interpreted as follows.

<span id="page-5-2"></span>**2.1.1 Requirements quality**

force of these words.

the specification.

different course.

this label.

ity [\[1\]](#page-32-1).

Traceability [\[1\]](#page-32-1).

place requires it or because the vendor feels that it enhances the product while

An implementation, which does not include a particular option, SHALL be prepared to interoperate with another implementation, which does include the option, though perhaps with reduced functionality. In the same vein an implementation, which does include a particular option, SHALL be prepared to interoperate with another implementation, which does not include the option (except, of course, for the feature the option

7 of 34 Document ID 716: AUTOSAR\_AP\_RS\_CommunicationManagement

another vendor may omit the same item.

provides.)

No content

<span id="page-6-0"></span>**2.1.3 Requirements status**

<span id="page-7-0"></span>**3 Acronyms and abbreviations**

**Terms: Description:**

sary [\[2\]](#page-32-2).

The glossary below includes terms, acronyms and abbreviations relevant to AP\_RS\_CommunicationManagement that are not included in the AUTOSAR Glos-

Fully qualified service ID A fully qualified name of a service used as a system-wide unique

Data ID A unique identifier of an instance of data transmitted. In case of

8 of 34 Document ID 716: AUTOSAR\_AP\_RS\_CommunicationManagement

identifier, e.g. 'com.someOEM.adas.collisionwarner'.

events, this maps to a specific instance of an event.

<span id="page-8-0"></span>**4 Requirements Specification**

Management.

<span id="page-8-1"></span>**4.1 Functional overview**

• Service discovery

**–** Service registry

vision. They are defined in [\[3\]](#page-32-3).

<span id="page-8-3"></span>**4.2.1 General requirements**

*Description:*

<span id="page-8-2"></span>**4.2 Functional Requirements**

**dardized header file structure for each service.** d

implementation.

**–** Scope

ument therefore includes requirements on

• Communication between applications

**–** Signature of the communication API

**–** Behavior of the communication API

classic and adaptive platform

This chapter describes all requirements driving the work to define the Communication

The AUTOSAR Adaptive Platform Communication Management provides services for the network and protocol independent communication between applications. This doc-

**–** On-wire protocol for inter-ECU and inter-machine data communication to

**–** On-wire protocol for inter-ECU and inter-machine service discovery

The AUTOSAR Adaptive Platform Communication Management provides requirements for the safety mechanisms related to the communication, precisely for the E2E super-

<span id="page-8-4"></span>**[RS\_CM\_00001]**{DRAFT} **The Communication Management shall provide a stan-**

5

9 of 34 Document ID 716: AUTOSAR\_AP\_RS\_CommunicationManagement

The Communication Management shall provide a standardized header file structure for each service. The application uses the standardized header files which are independent of the underlying actual Communication Management

• Configuration of middleware for communication aspects (register services)

4

*Rationale:* The application code shall be reusable for different AUTOSAR Adaptive

*Use Case:* The application developers implement their code against the standardized

<span id="page-9-0"></span>**[RS\_CM\_00002]**{DRAFT} **The service header files shall define the namespace for**

*Description:* The service header files shall define the namespace for the respective service

*Use Case:* To avoid conflicts with other applications and other services each service shall

<span id="page-9-1"></span>**[RS\_CM\_00003]**{DRAFT} **The Communication Management shall define how lan-**

types, e.g. C++ data types, are derived from modeled data types.

*Description:* The Communication Management shall define how language specific data

*Rationale:* The Communication Management shall support different language bindings.

10 of 34 Document ID 716: AUTOSAR\_AP\_RS\_CommunicationManagement

*Use Case:* The Communication Management supports C++ language binding and therefore has to define the modeled data types in C++.

*Rationale:* The application code shall be reusable for different AUTOSAR Adaptive platform implementations and for different vehicle lines.

to uniquely identify each service instance.

**guage specific data types are derived from modeled data types.** d

platform implementations.

have its own namespace.

header files.

–

–

–

*Dependencies:* –

c*[\(RS\\_Main\\_00060\)](#page-30-1)*

*Dependencies:* –

c*[\(RS\\_Main\\_00060\)](#page-30-1)*

*Dependencies:* –

c*[\(RS\\_Main\\_00060\)](#page-30-1)*

*Supporting Material:*

*Supporting Material:*

**the respective service.** d

*Supporting Material:*

**[RS\_CM\_00004]**{DRAFT} **Communication Management shall support the transla-**

signal-based and service-oriented communication in the protocol binding

therefore a translation of these two approaches shall be performed.

Adaptive Platform restricts communication to Service-oriented communication, the rest of the vehicle however still uses Signal-based communication means -

Data which is produced on a Can ECU is needed at an Adaptive machine in a safe and secure manner. The protocol binding is able to de-serialize and serialize signal-based Can messages and provide the payload to the adaptive

*Description:* The Communication Management shall support the translation between

**[RS\_CM\_00005]**{DRAFT} **Handling of malformed messages or with errors** d

*Description:* The Communication Management shall implement validation check of received messages to decide if it shall be processed or rejected. *Rationale:* Malformed messages do not have to be passed to the Application but rejected.

*Use Case:* Malformed messages do not have to be passed to the Application but rejected.

**[RS\_CM\_00200] The Communication Management shall transform Fully Qualified**

*Rationale:* Binary of application shall be unaware of communication protocol specific

5

11 of 34 Document ID 716: AUTOSAR\_AP\_RS\_CommunicationManagement

The Communication Management shall transform Fully Qualified Service IDs to communication protocol specific Service IDs. Fully Qualified Service IDs are used within the application code by the developer and need to be defined to enable cooperation of services of different vendors. Communication protocol specific Service IDs may be used within the messages on the network and may be needed if the communication protocol service ID space was not designed for

**tion between signal-based and service-oriented communication** d

*Rationale:*

*Use Case:*

*Supporting Material:*

c*()*

c*()*

*Dependencies:* –

*Dependencies:* –

*Supporting Material:*

*Description:*

application.

–

–

<span id="page-10-0"></span>**4.2.2 Service-oriented communication**

<span id="page-10-1"></span>**4.2.2.1 Communication between applications**

**Service IDs to communication protocol specific Service IDs** d

Fully Qualified Service IDs.

Service IDs.

4

<span id="page-11-0"></span>**[RS\_CM\_00204] The Communication Management shall map the protocol independent Service Oriented Communication to the configured protocol binding**

*Rationale:* Binary of application shall be unaware of communication protocol specifics.

**[RS\_CM\_00315]**{DRAFT} **The Communication Management shall support a change of the configured protocol binding without requiring a re-compilation**

5

12 of 34 Document ID 716: AUTOSAR\_AP\_RS\_CommunicationManagement

dynamic) of the involved adaptive application.

time of the binary of the application.

and in another case it uses local IPC.

to SOME/IP Service IDs.

**and shall execute the protocol accordingly.** d

protocol.

–

**of the adaptive application** d

see Adaptive Platform Scenarios

One platform is used in multiple vehicle lines but the service IDs are different for the platform in the two vehicle lines. Communication Binding still uses Fully Qualified Service IDs. Communication Management transforms Fully Qualified

The Communication Management shall map the protocol independent Service Oriented Communication to the configured protocol binding and shall execute the protocol accordingly. The application code shall use service oriented communication independently of the actually configured protocol. It is the responsibility of the Communication Management to realize the specific

One application is used in multiple vehicle lines but the used communication protocols are different in the two vehicle lines, e.g. in one case it uses SOME/IP

Since the selection of a particular network protocol binding is an integrator driven deployment decision, any change in the selection of a particular network protocol binding or changes in the various attributes and parameters of a particular network protocol binding shall be possible without requiring a re-compilation of the involved adaptive applications. The required changes to the involved adaptive application shall be limited to a re-linking (either static or

Binary of application shall be unaware of concrete configured protocol binding. Concrete protocol binding shall be configurable/changeable upon deployment

*Dependencies:* –

*Use Case:*

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

*Description:*

*Rationale:*

*Dependencies:* –

*Dependencies:* –

c*[\(RS\\_Main\\_01001\)](#page-30-2)*

c*()*

4

<span id="page-12-0"></span>**[RS\_CM\_00205] The Communication Management shall realize the SOME/IP service discovery protocol, the SOME/IP protocol and the E2E supervision (E2E**

*Rationale:* SOME/IP and E2E are supported in both AUTOSAR classic and adaptive.

non-safety-related bus (e.g. Ethernet, CAN).

*Description:* Service Contract Versioning shall be supported by AUTOSAR.

<span id="page-12-2"></span>**[RS\_CM\_00500] Service Contract Version for a Service Interface** d

(scope Service interface and behaviour)

*Rationale:* Service Contract Versioning is an essential feature for SOA systems

*Use Case:* Service catalogue, a system which contains different Service versions

*Description:* The Service Interface shall contain a Service contract version number

*Use Case:* Service catalogue, a system which contains different Service versions

*Rationale:* The versioning number is used to differentiate different Service configurations

5

13 of 34 Document ID 716: AUTOSAR\_AP\_RS\_CommunicationManagement

see Adaptive Platform Scenarios

IPC-based protocol binding in some other deployment scenario.)

Binary of application shall be usable in various different deployment scenarios (e.g., using SOME/IP protocol binding in one deployment scenario and local

The Communication Management shall realize the SOME/IP service discovery protocol, the SOME/IP protocol and the E2E supervision (E2E protocol). The protocols are described in AUTOSAR SOME/IP Service Discovery Protocol specification, AUTOSAR SOME/IP Protocol specification and AUTOSAR E2E Protocol Specification. SOME/IP and E2E protocols shall be realized as independent protocol layers, without dependencies between each other.

Radar, Camera and SensorFusion applications communicate by Ethernet using

SOME/IP protocol. Safety-related applications communicating over a

<span id="page-12-1"></span>**[RS\_CM\_00499]**{DRAFT} **Service Contract Versioning shall be supported by the**

*Use Case:*

*Supporting Material:*

**protocol).** d

*Description:*

*Use Case:*

*Supporting Material:*

**AUTOSAR** d

*Supporting Material:*

*Dependencies:* –

*Dependencies:* –

*Dependencies:* –

–

c*[\(RS\\_Main\\_01002,](#page-30-3) [RS\\_Main\\_00010\)](#page-30-4)*

–

c*[\(RS\\_Main\\_00060,](#page-30-1) [RS\\_Main\\_01002\)](#page-30-3)*

c*()*

4

<span id="page-13-3"></span>**[RS\_CM\_00501] Service Contract Versioning for all Transport Deployment Proto-**

*Description:* The transport deployment protocols shall support Service contract versioning

*Rationale:* To support Service contract from design phase to deployment phase the transport deployment protocols need to support versioning

*Use Case:* Support of service contract versioning inside AUTOSAR Adaptive platform

<span id="page-13-1"></span>**[RS\_CM\_00101] Communication Management shall provide an interface to offer**

*Rationale:* To support communication a mechanism is needed to offer provided services to

<span id="page-13-2"></span>**[RS\_CM\_00108]**{DRAFT} **Service Communication – Uniqueness of offered ser-**

*Rationale:* To support communication a mechanism is needed to offer provided services to

5

14 of 34 Document ID 716: AUTOSAR\_AP\_RS\_CommunicationManagement

The Communication Management shall check the offered service for uniqueness (i.e., a service with the same ServiceIdentifier and

InstanceIdentifier was already previously offered). Uniqueness shall be applied locally and, if possible, on system/vehicle-wide level using a Fully Qualified

*Description:* Application developers shall be able to offer services provided by their application for usage by other applications.

other applications, which are able to use them.

*Use Case:* Application "A" offers a wall clock service to other applications.

Service ID for identification purposes.

other applications, which are able to use them.

*Supporting Material:*

*Dependencies:* –

*Supporting Material:*

**services** d

*Dependencies:* –

*Supporting Material:*

*Description:*

*Dependencies:* –

**vice** d

**cols** d

–

c*[\(RS\\_Main\\_00060,](#page-30-1) [RS\\_Main\\_01002\)](#page-30-3)*

–

c*[\(RS\\_Main\\_00060,](#page-30-1) [RS\\_Main\\_01002\)](#page-30-3)*

–

c*[\(RS\\_Main\\_01002,](#page-30-3) [RS\\_Main\\_00060\)](#page-30-1)*

<span id="page-13-0"></span>**4.2.2.2 Service discovery**

4

<span id="page-14-0"></span>**[RS\_CM\_00102] Communication Management shall provide an interface to find**

*Description:* Application developers shall be able to find all service instances provided by

instances and the application can select the right one.

<span id="page-14-1"></span>**[RS\_CM\_00103] Communication Management shall provide an interface to sub-**

*Description:* Application developers shall be able to subscribe to one specific event inside of

*Rationale:* After finding instances of a service type, it shall be possible to subscribe to

*Use Case:* Application "A" subscribes to the power on event of the application controlling

<span id="page-14-2"></span>**[RS\_CM\_00104] Communication Management shall provide an interface to stop**

*Description:* Application developers shall be able to stop an active subscription to an event

*Rationale:* After subscribing to an event of a specific service instance, it shall be possible

*Use Case:* Application "A" stops the subscription to the power on event and receives no

5

15 of 34 Document ID 716: AUTOSAR\_AP\_RS\_CommunicationManagement

of a service instance by the application.

to stop the subscription later on.

**scribe to a specific event provided by an instance of a certain service** d

one selected service instance.

the ignition lock.

**the subscription to an event of a service instance** d

longer such events.

certain events of a specific instance.

To establish communication during runtime a mechanism is needed to find provided services based on the type of the service and the concrete service

application. Communication Management finds all available matching service

Application "A" searches for a wall clock service provided by another

*Use Case:* Application "A" offers a wall clock service to other applications.

other applications at runtime.

*Supporting Material:*

**services** d

*Rationale:*

*Use Case:*

*Supporting Material:*

*Dependencies:* –

*Dependencies:* –

*Dependencies:* –

*Supporting Material:*

–

c*[\(RS\\_Main\\_01002,](#page-30-3) [RS\\_Main\\_00060\)](#page-30-1)*

instance.

–

c*[\(RS\\_Main\\_01002,](#page-30-3) [RS\\_Main\\_00060\)](#page-30-1)*

–

c*[\(RS\\_Main\\_01002,](#page-30-3) [RS\\_Main\\_00060\)](#page-30-1)*

4

<span id="page-15-1"></span>**[RS\_CM\_00106] Communication Management shall provide a means to monitor**

*Rationale:* It shall be possible to monitor/query the actual state of a subscription.

event and get notified if it changes.

*Use Case:* An Application wants to keep track of the subscription state to the power on

<span id="page-15-2"></span>**[RS\_CM\_00107] Communication Management shall provide a means to automat-**

*Rationale:* It shall be possible to use a proxy instance independably of wether a server

*Use Case:* Save the client application from the effort of keeping track of subscription state and resubscribing in case of restarts on server side

<span id="page-15-0"></span>**[RS\_CM\_00105] Communication Management shall provide an interface to stop**

*Description:* Application developers shall be able to stop the offering services which the

*Rationale:* After the offering of a service, it shall be possible to stop the offering of the

5

16 of 34 Document ID 716: AUTOSAR\_AP\_RS\_CommunicationManagement

application started to offer before.

*Use Case:* Application "A" stops offering the wall clock service.

service later on.

**ically update a proxy instance in case of restart of the offered service** d

Application developers shall be able to query the current state of a subscription to an event of a service instance by the application or to get a notification about

Communication Management shall automatically update the proxy instance of a service in a way that clients do not have to renew/reinstanciate their proxy instances. The reconnection has to fulfill all the requirements for the initial

instance has been restarted and/or the handle of the proxy instance changes.

the change of the current state of a subscription to an event of a service

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Dependencies:* –

**offering services** d

*Dependencies:* –

*Dependencies:* –

–

c*[\(RS\\_Main\\_01002,](#page-30-3) [RS\\_Main\\_00060\)](#page-30-1)*

**the state of the subscription to an event** d

instance.

–

c*[\(RS\\_Main\\_01002,](#page-30-3) [RS\\_Main\\_00060\)](#page-30-1)*

–

c*[\(RS\\_Main\\_01002,](#page-30-3) [RS\\_Main\\_00060\)](#page-30-1)*

connection attempt.

4

<span id="page-16-1"></span>**[RS\_CM\_00700]**{DRAFT} **The Service Discovery shall evaluate the service ver-**

*Description:* The Service Discovery shall evaluate the Service version compatibility for the

*Rationale:* Only Service versions of providers and clients which are compatible can be

*Use Case:* Support of service contract versioning inside AUTOSAR Adaptiven platform

*Description:* A Service client instance can specify provider Service version which shall not

*Rationale:* This feature enables last minute changes to "block" provider versions.

*Description:* Static service connection shall be supported for selected/standardized

*Rationale:* Compatibility to Classic platform. Performance, safety and cyber security

*Dependencies:* Address info of service provider needs to exist. Service provider needs to be

17 of 34 Document ID 716: AUTOSAR\_AP\_RS\_CommunicationManagement

*Supporting Material:*

*Dependencies:* –

*Dependencies:* –

*Supporting Material:*

*Supporting Material:*

*Supporting Material:*

–

c*[\(RS\\_Main\\_01002,](#page-30-3) [RS\\_Main\\_00060\)](#page-30-1)*

–

c*[\(RS\\_Main\\_00060,](#page-30-1) [RS\\_Main\\_01002\)](#page-30-3)*

–

c*[\(RS\\_Main\\_00060,](#page-30-1) [RS\\_Main\\_01002\)](#page-30-3)*

<span id="page-16-0"></span>**4.2.2.3 Static Service Connection**

bindings.

available

–

c*[\(RS\\_Main\\_00060,](#page-30-1) [RS\\_Main\\_01002\)](#page-30-3)*

**sion compatibility for service connection** d

connected.

<span id="page-16-2"></span>**[RS\_CM\_00701] Service Versioning Blocklist** d

be used for connection.

*Use Case:* Last minute changes/patches on OEM site

<span id="page-16-3"></span>**[RS\_CM\_00710]**{DRAFT} **Static Service Connection** d

*Use Case:* Statically configured connection to services.

improvements for service connect.

service connection

<span id="page-17-3"></span>**[RS\_CM\_00201] Communication Management shall provide an API to send**

*Description:* Application developers shall be able to provide data in form of events to other

*Rationale:* After offering a service, it shall be possible to send events of the respective

*Use Case:* Application "A" sends the power on event upon turning the key in the ignition

<span id="page-17-2"></span>**[RS\_CM\_00223]**{DRAFT} **The Communication Management shall protect the transmission of events using E2E protocol. The E2E Protection has to be ex-**

*Description:* Application developers shall be able to have an E2E-protected event-based

application which failure modes are to be detected.

It shall be ensured that communication failure modes introduced by the

communication bus (on the E2E-protected serialized data) which are detectable by the E2E protocol are detected by Communication Management.Note: It depends on the used communication type (periodic/ non-periodic) and the

Application "A" receives an E2E-protected speed (as a part of an event). In case of a corruption or a loss, this is detected by a periodic polling by application and by E2E checks (CRC and a stuck-at counter), reported by Communication Management by E2E result. As a result, the application could

enforce the safe state of its function, e.g. refusing to open tail gate.

<span id="page-17-4"></span>**[RS\_CM\_00202] Communication Management shall provide an API to the appli-**

*Description:* Application developers shall be able to query whether a certain event has been

*Rationale:* After subscribing to an event of a specific service instance, it shall be possible

5

18 of 34 Document ID 716: AUTOSAR\_AP\_RS\_CommunicationManagement

received from another application and read that data at the same time.

to receive events send by the server and access them in a polling-based style.

communication, regardless of the bus used.

c*[\(RS\\_Main\\_01002,](#page-30-3) [RS\\_Main\\_00060,](#page-30-1) [RS\\_Main\\_00010,](#page-30-4) [RS\\_SAF\\_10039\)](#page-31-0)*

service to all subscribed applications.

<span id="page-17-0"></span>**4.2.2.4 Communication**

**events to other applications** d

applications.

lock.

–

c*[\(RS\\_Main\\_01002,](#page-30-3) [RS\\_Main\\_00060\)](#page-30-1)*

[\[3\]](#page-32-3)

**cation to poll received events** d

**ecuted behind the event API.** d

<span id="page-17-1"></span>**4.2.2.4.1 Events**

*Dependencies:* –

*Supporting Material:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Dependencies:* –

4

<span id="page-18-0"></span>**[RS\_CM\_00203] Communication Management shall trigger the application on**

through triggering of a processing function.

able to access the corresponding data.

*Use Case:* Application "A" gets triggered whenever receiving the power on event and is

<span id="page-18-1"></span>**[RS\_CM\_00206]**{DRAFT} **Communication Management shall queue received**

*Description:* Communication Management shall queue received events with configurable

*Rationale:* The application wants to ensure that it receives the last n events, n being the

*Use Case:* An application polls received events and wants to get the last n events received

19 of 34 Document ID 716: AUTOSAR\_AP\_RS\_CommunicationManagement

Application developers shall be able to let the platform trigger the application when a new event has been received from another application. The platform shall not deliver the data directly, but instead provide a mechanism to read the

After subscribing to an event of a specific service instance, it shall be possible to receive events send by the server and access them in a event-based style

*Use Case:* Application "A" polls for the receiving of the power on event and is able to

access the corresponding data.

data upon request.

queue length and policy.

since the last polling.

queue length.

*Dependencies:* –

**reception of an event** d

–

c*[\(RS\\_Main\\_01002,](#page-30-3) [RS\\_Main\\_00060\)](#page-30-1)*

–

c*[\(RS\\_Main\\_01002,](#page-30-3) [RS\\_Main\\_00060\)](#page-30-1)*

–

c*[\(RS\\_Main\\_01002,](#page-30-3) [RS\\_Main\\_00060\)](#page-30-1)*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

**events** d

*Dependencies:* –

*Dependencies:* –

*Supporting Material:*

<span id="page-19-1"></span>**[RS\_CM\_00224]**{DRAFT} **The communication management shall provide the E2E**

In case of reception of invalid E2E check result, the application shall be able to perform an appropriate error handling. The access to the event data is identical

The provided E2E information shall be, for each event in the queue: E2E status, E2E state, and the sample. Note that in case applications are triggered, there may be a need of an application-level detection of timeouts. This is because in case of delay or loss, the event will not arrive and E2E check will not

*Description:* The communication management shall provide the E2E information of the

*Use Case:* Application "A" polls gets invalid E2E check result and as a result it switches to

c*[\(RS\\_Main\\_01002,](#page-30-3) [RS\\_Main\\_00060,](#page-30-1) [RS\\_Main\\_00010,](#page-30-4) [RS\\_SAF\\_10039,](#page-31-0) [RS\\_SAF\\_-](#page-31-1)*

<span id="page-19-2"></span>**[RS\_CM\_00211] Communication Management shall provide an interface to pro-**

*Description:* Application developers shall be able to provide methods which can be called by

*Rationale:* After offering a service, it shall be possible for other applications to call methods of the service and get the respective result.

*Use Case:* Application "A" calls the "getCurrentTime" method of the wall clock service

<span id="page-19-3"></span>**[RS\_CM\_00212] Communication Management shall provide an interface to call**

5

20 of 34 Document ID 716: AUTOSAR\_AP\_RS\_CommunicationManagement

Application developers shall be able to synchronously call methods provided by other applications. It is required that the result is available when the method call

After finding a service, it shall be possible for an application to call a method of the service as a synchronous service call: the calling application wants to wait

for the completion of the service method execution and have the result

for safety-related and non-safety-related data.

**information of the received event to the application.** d

a safe state.

be performed.

**vide methods to other applications** d

c*[\(RS\\_Main\\_01002,](#page-30-3) [RS\\_Main\\_00060\)](#page-30-1)*

other applications.

**methods of other applications synchronously** d

returns.

provided by application "B".

available before continuing.

*Rationale:*

*Supporting Material:*

*[10014\)](#page-31-1)*

*Dependencies:* –

<span id="page-19-0"></span>**4.2.2.4.2 Methods**

*Dependencies:* –

*Description:*

*Rationale:*

*Dependencies:* –

received event to the application.

4

<span id="page-20-1"></span>**[RS\_CM\_00213] Communication Management shall provide an interface to call**

the "getCurrentTime" method execution is finished.

<span id="page-20-0"></span>**[RS\_CM\_00400]**{DRAFT} **Communication Management shall protect the trans-**

*Description:* Communication Management shall, transparent to the application, protect the

It shall be ensured that communication failure modes introduced by the

communication bus (on the E2E-protected serialized request or response data) which are detectable by the E2E protocol are detected at the client side by Communication Management. Note: It depends on the used communication type (periodic/ non-periodic) and the application which failure modes are to be

transmission of methods using E2E protocol.

*Use Case:* E2E protected method calls in client-server based communication

c*[\(RS\\_Main\\_01002,](#page-30-3) [RS\\_Main\\_00060,](#page-30-1) [RS\\_Main\\_00010,](#page-30-4) [RS\\_SAF\\_10039\)](#page-31-0)*

21 of 34 Document ID 716: AUTOSAR\_AP\_RS\_CommunicationManagement

Application "A" calls the "getCurrentTime" method of the wall clock service provided by application "B" and wants to stop processing until the result has

Application developers shall be able to asynchronously call methods provided by other applications. It is not required that the result is available when the method call returns. Either the calling application checks for the completion of the service method execution by itself or it is notified on the completion.

After finding a service, it shall be possible for an application to call a method of the service as an asynchronous service call: the calling application does not want to wait for the completion of the service method execution and continues

Application "A" calls the "getCurrentTime" method of the wall clock service provided by application "B" asynchronously and can do further processing until

*Use Case:*

*Supporting Material:*

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Dependencies:* –

*Dependencies:* –

been received.

without the result available.

–

c*[\(RS\\_Main\\_01002,](#page-30-3) [RS\\_Main\\_00060\)](#page-30-1)*

**service methods asynchronously** d

–

c*[\(RS\\_Main\\_01002,](#page-30-3) [RS\\_Main\\_00060\)](#page-30-1)*

**mission of methods using E2E protocol.** d

detected.

[\[3\]](#page-32-3)

<span id="page-21-0"></span>**[RS\_CM\_00401]**{DRAFT} **The communication management shall provide the E2E**

In case of reception of invalid E2E check result, the application shall be able to propagate detected E2E failure modes to the response data provided to the client. The access to the request data is identical for safety-related and

Application "B" provides a method and this method is called by application "A" and receives with the request invalid E2E check result and as a result the same

The provided E2E information shall be E2E status, E2E state and object data.

*Description:* The communication management shall provide the E2E information of the

invalid E2E data are added to the response data

c*[\(RS\\_Main\\_01002,](#page-30-3) [RS\\_Main\\_00060,](#page-30-1) [RS\\_Main\\_00010,](#page-30-4) [RS\\_SAF\\_10039,](#page-31-0) [RS\\_SAF\\_-](#page-31-1)*

<span id="page-21-1"></span>**[RS\_CM\_00402]**{DRAFT} **Communication Management shall support a decision**

Communication Management shall provide the E2E information to the

on the E2E information if the called method will be applied or not.

<span id="page-21-2"></span>**[RS\_CM\_00225]**{DRAFT} **Communication Management shall provide an interface**

to get any information about the service method execution. 5

22 of 34 Document ID 716: AUTOSAR\_AP\_RS\_CommunicationManagement

application that has received the request for the method call and decide based

In case of reception of invalid E2E check result, the application shall be able to skip the received method call. Requests which have been corrupted during data transmission are not valid and could result in unintended results. The user

Application "B" provides a method and this method is called by application "A" and receives with the request invalid E2E check result and as a result the called

Application developers shall be able to call fire&forget methods provided by other applications for a "best effort" approach. The application is not expecting any kind of acknowledge or handshake from the provider of the service method. It even accepts, that the call will not even reach the provider of the service

After finding a service, it shall be possible for an application to call a method of the service as an fire&forget service call: the calling application does not want

**information of the received method call to the application.** d

non-safety-related data.

**for applying the method call based on E2E results.** d

method is not applied

c*[\(RS\\_Main\\_01002,](#page-30-3) [RS\\_Main\\_00060,](#page-30-1) [RS\\_Main\\_00010\)](#page-30-4)*

–

**to call fire&forget service methods** d

method.

of these results is not aware of this.

*Rationale:*

*Use Case:*

*Supporting Material:*

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Description:*

*Rationale:*

*Dependencies:* –

*[10014\)](#page-31-1)*

*Dependencies:* –

received method call to the application.

4

<span id="page-22-0"></span>**[RS\_CM\_00214]**{DRAFT} **Communication Management shall provide an interface**

*Rationale:* After calling a service method asynchronously, the application shall be able to

execution has completed, Application "A" accesses the result.

<span id="page-22-1"></span>**[RS\_CM\_00215] Communication Management shall trigger the application on**

*Description:* Application developers shall be able to let the platform trigger the application

*Rationale:* After asynchronously calling a method of a specific service instance, it shall be

when the result of an asynchronously called method is available.

is called to notify that the result of "getCurrentTime" is available.

23 of 34 Document ID 716: AUTOSAR\_AP\_RS\_CommunicationManagement

possible to trigger a processing function on the availability of the method result.

Application "A" calls the "getCurrentTime" method of the wall clock service provided by application "B" asynchronously. After "getCurrentTime" method execution has completed, Application "A" a specific function of Application "A"

independently of the method execution within "B".

**to query the result of an asynchronously called service method** d

get the result of this service method.

**completion of an asynchronously called service method** d

providing the result.

service provided by application "B" and will continue its execution

Application "A" calls the "setCurrentTime" fire&forget method of the wall clock

Application developers shall be able to retrieve the result of an asynchronously called method. The method to query the result can be called at any time after the called method has returned: if it is called before completion of the service method execution, it returns instantly; if it is called after completion, it returns

Application "A" calls the "getCurrentTime" method of the wall clock service provided by application "B" asynchronously. After "getCurrentTime" method

*Dependencies:* –

–

c*[\(RS\\_Main\\_01002,](#page-30-3) [RS\\_Main\\_00060\)](#page-30-1)*

–

c*[\(RS\\_Main\\_01002,](#page-30-3) [RS\\_Main\\_00060\)](#page-30-1)*

–

c*[\(RS\\_Main\\_01002,](#page-30-3) [RS\\_Main\\_00060\)](#page-30-1)*

*Use Case:*

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

*Dependencies:* –

*Dependencies:* –

*Use Case:*

*Supporting Material:*

<span id="page-23-1"></span>**[RS\_CM\_00403]**{DRAFT} **Communication management shall provide an interface to detect delay of E2E protected service responses at the client side by supervi-**

*Rationale:* A delayed response shall be detected and the application can apply a safety

*Use Case:* Client is sending a method call. Client is awaiting the response within 300ms. After reaching the deadline the fault is detected at client side.

c*[\(RS\\_Main\\_01002,](#page-30-3) [RS\\_Main\\_00060,](#page-30-1) [RS\\_Main\\_00010,](#page-30-4) [RS\\_SAF\\_10039,](#page-31-0) [RS\\_SAF\\_-](#page-31-1)*

<span id="page-23-2"></span>**[RS\_CM\_00404]**{DRAFT} **The communication management shall provide the E2E**

In case of reception of invalid E2E check result, the application shall be able to perform an appropriate error handling. The access to the response data is

Note, there may be a need of an application-level monitoring of a deadline to

The interface shall aggregate the methods to receive a notification that the field value has changed, explicitly get the field value and explicitly set the field value. It shall also be possible to aggregate any non-empty subset of these methods.

query and modify the value as well as get notifications on change of the value.

*Description:* The communication management shall provide the E2E information of the

identical for safety-related and non-safety-related data.

*Use Case:* Application "A" requests a method call and receives with the response an

invalid E2E check result and as a result it switches to a safe state.

c*[\(RS\\_Main\\_01002,](#page-30-3) [RS\\_Main\\_00060,](#page-30-1) [RS\\_Main\\_00010,](#page-30-4) [RS\\_SAF\\_10039,](#page-31-0) [RS\\_SAF\\_-](#page-31-1)*

<span id="page-23-3"></span>**[RS\_CM\_00216]**{DRAFT} **Communication Management shall provide an interface which aggregates methods to receive a notification on a changed field value as**

*Rationale:* To access properties held in a central location it is necessary to be able to

5

24 of 34 Document ID 716: AUTOSAR\_AP\_RS\_CommunicationManagement

Communication management shall provide an interface to detect delayed service responses at the client side by supervision of a predefined response

**sion of a predefined response deadline.** d

deadline.

–

related error reaction.

**information of the method response to the application.** d

stop waiting for a response.

**well as explicitly getting and setting the field value** d

method response to the application.

*Description:*

*Supporting Material:*

*[10014\)](#page-31-1)*

*Rationale:*

*Supporting Material:*

<span id="page-23-0"></span>**4.2.2.4.3 Fields**

*Description:*

*[10014\)](#page-31-1)*

*Dependencies:* –

*Dependencies:* –

4

<span id="page-24-2"></span>**[RS\_CM\_00227]**{DRAFT} **Communication Management shall trigger the applica-**

*Use Case:* A consumer of sensor data gets triggered on reception of a modified update

<span id="page-24-0"></span>**[RS\_CM\_00217] Communication Management shall provide a method to remotely**

*Description:* Communication Management shall provide a method to remotely set the field

<span id="page-24-1"></span>**[RS\_CM\_00218] Communication Management shall provide a method to remotely**

*Description:* Communication Management shall provide a method to remotely get the field

5

25 of 34 Document ID 716: AUTOSAR\_AP\_RS\_CommunicationManagement

*Rationale:* The application wants to know the value of a field provided by another

*Rationale:* The application wants to change the value of a field provided by another

*Use Case:* A consumer of sensor data would like to modify the update rate.

data and want to be able to change this value if they have different

The consumers of sensor data would like to know the update rate of the sensor

Application developers shall be able to let the platform trigger the application when a new notification on field value change has been received from another application. The platform shall not deliver the data directly, but instead provide

It shall be possible to receive notifications on field value change sent by the server and access them in a event-based style through triggering of a

*Dependencies:* –

requirements.

**tion on reception of a notification on field value change** d

processing function.

a mechanism to read the data upon request.

–

c*[\(RS\\_Main\\_01002,](#page-30-3) [RS\\_Main\\_00060\)](#page-30-1)*

rate.

–

c*[\(RS\\_Main\\_01002,](#page-30-3) [RS\\_Main\\_00060\)](#page-30-1)*

value.

–

c*[\(RS\\_Main\\_01002,](#page-30-3) [RS\\_Main\\_00060\)](#page-30-1)*

value.

application.

application.

*Use Case:*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

*Dependencies:* –

**set the field value** d

*Dependencies:* –

**get the field value** d

*Supporting Material:*

4

*Use Case:* A consumer of sensor data would like to know the sensor's current update rate.

<span id="page-25-0"></span>**[RS\_CM\_00219]**{DRAFT} **Communication Management shall provide an interface which aggregates methods to send a notification on value change and to register**

> The interface shall aggregate the methods to send a notification on value change, and to register a get and set function for the field value. It shall also be possible to aggregate any non-empty subset of these methods. In case the method to send a notification is included in the aggregation, the first subscription shall trigger an event to the client with the field value.

To share properties held in a central location with multiple consumers the providing application shall offer methods to query the current property value,

also provides methods to the consumers to query and modify the update rate.

To share properties held in a central location with multiple consumers the providing application shall be able to notify all consumers of changes to the

modify the value and notify all consumers of changes to the value.

*Use Case:* The provider of sensor data notifies the consumers about the update rate. It

<span id="page-25-1"></span>**[RS\_CM\_00226]**{DRAFT} **Communication Management shall provide a method to**

*Description:* Application developers shall be able to send notifications on change of a field

*Use Case:* A provider of sensor data notifies the consumers that the current update rate

26 of 34 Document ID 716: AUTOSAR\_AP\_RS\_CommunicationManagement

**send notifications on data change to other applications** d

value to other applications.

*Dependencies:* –

–

c*[\(RS\\_Main\\_01002,](#page-30-3) [RS\\_Main\\_00060\)](#page-30-1)*

–

c*[\(RS\\_Main\\_01002,](#page-30-3) [RS\\_Main\\_00060\)](#page-30-1)*

value.

–

c*[\(RS\\_Main\\_01002,](#page-30-3) [RS\\_Main\\_00060\)](#page-30-1)*

has changed.

**a get and set function for the field value** d

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Dependencies:* –

*Dependencies:* –

<span id="page-26-1"></span>**[RS\_CM\_00220] Communication Management shall trigger the set method of the**

When other applications want to modify the current value of a field the Communication Management shall trigger the respective set method of the

*Description:* Communication Management shall trigger the set method of the application

*Use Case:* A provider of sensor data offers the consumers a method to modify the current

<span id="page-26-2"></span>**[RS\_CM\_00221] Communication Management shall trigger the get method of the**

When other applications query the current value of a field the Communication

Management shall trigger the respective get method of the providing

*Description:* Communication Management shall trigger the get method of the application

*Use Case:* A provider of sensor data offers the consumers a method to query the current

<span id="page-26-3"></span>**[RS\_CM\_00410] The Communication Management shall provide an API to support reading and writing raw data streams that has no datatype information** d

*Description:* The Communication Management shall provide an API to support reading and writing raw data streams that has no datatype information. *Rationale:* A separate API is needed, since using SOME/IP services for raw data streams

*Use Case:* Exchanging binary data between an ECU running adaptive applications and

27 of 34 Document ID 716: AUTOSAR\_AP\_RS\_CommunicationManagement

requires typed data and serialization, which introduces unnecessary overhead.

**application which provides the field** d

*Rationale:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Dependencies:* –

*Dependencies:* –

c*[\(RS\\_Main\\_00060\)](#page-30-1)*

*Supporting Material:*

*Dependencies:* –

which provides the field.

providing application.

which provides the field.

update rate.

–

c*[\(RS\\_Main\\_01002,](#page-30-3) [RS\\_Main\\_00060\)](#page-30-1)*

**application which provides the field** d

application.

update rate.

<span id="page-26-0"></span>**4.2.3 Raw Data Streaming Communication**

sensors in a car.

–

–

c*[\(RS\\_Main\\_01002,](#page-30-3) [RS\\_Main\\_00060\)](#page-30-1)*

**[RS\_CM\_00411] Application developers shall be able to send and receive raw**

*Rationale:* The application API for Raw Data Streams shall be static. The network protocol

*Use Case:* Sensors using different network protocols can be changed without updating the

<span id="page-27-2"></span>**[RS\_CM\_00412] The Communication Management shall provide TCP/IP Sockets**

*Description:* The Communication Management shall provide TCP/IP Sockets as network

*Use Case:* Exchanging binary data between an ECU running adaptive applications and

**NOTE:** Communication Groups have been set to obsolete and will be removed or re-

*Rationale:* CommunicationGroups enable easy exchange of information between group of

5

28 of 34 Document ID 716: AUTOSAR\_AP\_RS\_CommunicationManagement

State Management can create CommunicationGroup to synchronize efforts that are needed when system switch from one power mode to another. Requests from State Management can be send to all participants and responses could be

<span id="page-27-1"></span>**[RS\_CM\_00600]**{OBSOLETE} **Creation of CommunicationGroups** d

CommunicationGroups.

Processes that works together.

*Description:* CommunicationManagement shall support creation of preconfigured

*Rationale:* Sockets is the most common transport mechanism used for ethernet

and configuration shall only be handled in the deployment information.

**binary data streams independent of the underlying network protocol** d

*Dependencies:* –

*Dependencies:* –

c*[\(RS\\_Main\\_00280\)](#page-30-5)*

*Dependencies:* –

*Use Case:*

*Supporting Material:*

*Supporting Material:*

c*()*

application code.

**as network protocol for Raw Data Streams** d

communication

sensors in a car

–

<span id="page-27-0"></span>**4.2.4 Communication Group**

placed in the next AUTOSAR release(s).

tracked.

protocol for Raw Data Streams

–

*Description:* Application developers shall be able to send and receive raw binary data streams independent of the underlying network protocol

4

*Description:* CommunicationManagement shall support differentiation of origin of messages

*Use Case:* If Processes want to coordinate actions across group, it will need to check if all Processes that should perform an action replayed to re-quest.

<span id="page-28-3"></span>**[RS\_CM\_00801]**{DRAFT} **Secure communication shall be transmitted using se-**

c*[\(RS\\_Main\\_00503,](#page-30-7) [RS\\_Main\\_00514,](#page-30-8) [RS\\_Main\\_00510,](#page-30-9) [RS\\_Main\\_00280,](#page-30-5) [RS\\_Main\\_-](#page-30-10)*

*Description:* Secure channels can be realized using various technologies. Therefore the

*Use Case:* Nodes may host several services having different protection requirements thus requiring appropriate secure communication channels. 5

29 of 34 Document ID 716: AUTOSAR\_AP\_RS\_CommunicationManagement

kind and the parameters of a specific secure channel shall be configurable.

*Description:* Communication that is subject to specific security requirements shall be

transmitted using a secure channel.

*Use Case:* Nodes may need to communicate over a secure channel.

<span id="page-28-2"></span>**[RS\_CM\_00802]**{DRAFT} **Secure channels shall be configurable** d

*Rationale:* Provide secure communication means.

*Rationale:* Enable modeling system security

Dedicated group members should be able to know from whom message arrived. Without this information it will not be possible to check if all group

<span id="page-28-1"></span>**[RS\_CM\_00601]**{OBSOLETE} **Provide origin of information** d

members replied.

exchanged inside a CommunicationGroup.

*Supporting Material:*

*Rationale:*

*Supporting Material:*

<span id="page-28-0"></span>**4.2.5 Security**

**cure channels** d

*Dependencies:* –

*Dependencies:* –

*Supporting Material:*

*[00200\)](#page-30-10)*

*Dependencies:* –

–

c*[\(RS\\_Main\\_00060,](#page-30-1) [RS\\_Main\\_00460\)](#page-30-6)*

–

c*[\(RS\\_Main\\_00060,](#page-30-1) [RS\\_Main\\_00460\)](#page-30-6)*

–

4

c*[\(RS\\_Main\\_00503,](#page-30-7) [RS\\_Main\\_01005,](#page-31-2) [RS\\_Main\\_00150,](#page-30-11) [RS\\_Main\\_00514,](#page-30-8) [RS\\_Main\\_-](#page-30-5)*

<span id="page-29-2"></span>**[RS\_CM\_00803]**{DRAFT} **The assignment of communication to specific secure**

*Use Case:* Specific communication shall be assigned to the appropriate secure channel.

<span id="page-29-1"></span>**[RS\_CM\_00804]**{DRAFT} **Using secure channels shall be transparent on the com-**

channel shall make no difference for the application.

*Use Case:* Application code may be reused to transfer data with different security

30 of 34 Document ID 716: AUTOSAR\_AP\_RS\_CommunicationManagement

*Rationale:* Reduce maintenance effort of Adaptive Application code

requirements.

<span id="page-29-0"></span>**4.3 Non-Functional Requirements**

There is no non-functional requirement.

c*[\(RS\\_Main\\_00503,](#page-30-7) [RS\\_Main\\_00150,](#page-30-11) [RS\\_Main\\_00060\)](#page-30-1)*

–

Communication through configured secure channels shall be facilitated transparently by the communication stack. Communicating through a secured

c*[\(RS\\_Main\\_00503,](#page-30-7) [RS\\_Main\\_01005,](#page-31-2) [RS\\_Main\\_00106,](#page-30-12) [RS\\_Main\\_00150\)](#page-30-11)*

Secure channels can be realized using various technologies. Therefore, an application may be deployed in projects supporting different kinds of secure channels. The communication of the application shall be assigned to the

*Supporting Material:*

*Description:*

*Supporting Material:*

*Dependencies:* –

**munication API** d

*Dependencies:* –

*Description:*

*Supporting Material:*

*[00280\)](#page-30-5)*

–

**channels shall be configurable** d

–

respective secure channel. *Rationale:* Increase flexibility of an Adaptive Application

[\[RS\\_CM\\_00400\]](#page-20-0) [\[RS\\_CM\\_00401\]](#page-21-0) [\[RS\\_CM\\_00402\]](#page-21-1)

[\[RS\\_CM\\_00001\]](#page-8-4) [\[RS\\_CM\\_00002\]](#page-9-0) [\[RS\\_CM\\_00003\]](#page-9-1) [\[RS\\_CM\\_00101\]](#page-13-1) [\[RS\\_CM\\_00102\]](#page-14-0) [\[RS\\_CM\\_00103\]](#page-14-1) [\[RS\\_CM\\_00104\]](#page-14-2) [\[RS\\_CM\\_00105\]](#page-15-0) [\[RS\\_CM\\_00106\]](#page-15-1) [\[RS\\_CM\\_00107\]](#page-15-2) [\[RS\\_CM\\_00108\]](#page-13-2) [\[RS\\_CM\\_00201\]](#page-17-3) [\[RS\\_CM\\_00202\]](#page-17-4) [\[RS\\_CM\\_00203\]](#page-18-0) [\[RS\\_CM\\_00206\]](#page-18-1) [\[RS\\_CM\\_00211\]](#page-19-2) [\[RS\\_CM\\_00212\]](#page-19-3) [\[RS\\_CM\\_00213\]](#page-20-1) [\[RS\\_CM\\_00214\]](#page-22-0) [\[RS\\_CM\\_00215\]](#page-22-1) [\[RS\\_CM\\_00216\]](#page-23-3) [\[RS\\_CM\\_00217\]](#page-24-0) [\[RS\\_CM\\_00218\]](#page-24-1) [\[RS\\_CM\\_00219\]](#page-25-0) [\[RS\\_CM\\_00220\]](#page-26-1) [\[RS\\_CM\\_00221\]](#page-26-2) [\[RS\\_CM\\_00223\]](#page-17-2) [\[RS\\_CM\\_00224\]](#page-19-1) [\[RS\\_CM\\_00225\]](#page-21-2) [\[RS\\_CM\\_00226\]](#page-25-1) [\[RS\\_CM\\_00227\]](#page-24-2) [\[RS\\_CM\\_00400\]](#page-20-0) [\[RS\\_CM\\_00401\]](#page-21-0) [\[RS\\_CM\\_00402\]](#page-21-1) [\[RS\\_CM\\_00403\]](#page-23-1) [\[RS\\_CM\\_00404\]](#page-23-2) [\[RS\\_CM\\_00410\]](#page-26-3) [\[RS\\_CM\\_00499\]](#page-12-1) [\[RS\\_CM\\_00500\]](#page-12-2) [\[RS\\_CM\\_00501\]](#page-13-3) [\[RS\\_CM\\_00600\]](#page-27-1) [\[RS\\_CM\\_00601\]](#page-28-1) [\[RS\\_CM\\_00700\]](#page-16-1) [\[RS\\_CM\\_00701\]](#page-16-2) [\[RS\\_CM\\_00710\]](#page-16-3)

[\[RS\\_CM\\_00802\]](#page-28-2) [\[RS\\_CM\\_00803\]](#page-29-2) [\[RS\\_CM\\_00804\]](#page-29-1)

[\[RS\\_CM\\_00412\]](#page-27-2) [\[RS\\_CM\\_00801\]](#page-28-3) [\[RS\\_CM\\_00802\]](#page-28-2)

[\[RS\\_CM\\_00801\]](#page-28-3) [\[RS\\_CM\\_00802\]](#page-28-2) [\[RS\\_CM\\_00803\]](#page-29-2)

[\[RS\\_CM\\_00101\]](#page-13-1) [\[RS\\_CM\\_00102\]](#page-14-0) [\[RS\\_CM\\_00103\]](#page-14-1) [\[RS\\_CM\\_00104\]](#page-14-2) [\[RS\\_CM\\_00105\]](#page-15-0) [\[RS\\_CM\\_00106\]](#page-15-1) [\[RS\\_CM\\_00107\]](#page-15-2) [\[RS\\_CM\\_00108\]](#page-13-2) [\[RS\\_CM\\_00201\]](#page-17-3) [\[RS\\_CM\\_00202\]](#page-17-4) [\[RS\\_CM\\_00203\]](#page-18-0) [\[RS\\_CM\\_00205\]](#page-12-0) [\[RS\\_CM\\_00206\]](#page-18-1) [\[RS\\_CM\\_00211\]](#page-19-2) [\[RS\\_CM\\_00212\]](#page-19-3) [\[RS\\_CM\\_00213\]](#page-20-1) [\[RS\\_CM\\_00214\]](#page-22-0) [\[RS\\_CM\\_00215\]](#page-22-1) [\[RS\\_CM\\_00216\]](#page-23-3) [\[RS\\_CM\\_00217\]](#page-24-0) [\[RS\\_CM\\_00218\]](#page-24-1) [\[RS\\_CM\\_00219\]](#page-25-0) [\[RS\\_CM\\_00220\]](#page-26-1) [\[RS\\_CM\\_00221\]](#page-26-2) [\[RS\\_CM\\_00223\]](#page-17-2) [\[RS\\_CM\\_00224\]](#page-19-1) [\[RS\\_CM\\_00225\]](#page-21-2) [\[RS\\_CM\\_00226\]](#page-25-1) [\[RS\\_CM\\_00227\]](#page-24-2) [\[RS\\_CM\\_00400\]](#page-20-0) [\[RS\\_CM\\_00401\]](#page-21-0) [\[RS\\_CM\\_00402\]](#page-21-1) [\[RS\\_CM\\_00403\]](#page-23-1) [\[RS\\_CM\\_00404\]](#page-23-2) [\[RS\\_CM\\_00499\]](#page-12-1) [\[RS\\_CM\\_00500\]](#page-12-2) [\[RS\\_CM\\_00501\]](#page-13-3) [\[RS\\_CM\\_00700\]](#page-16-1) [\[RS\\_CM\\_00701\]](#page-16-2)

[\[RS\\_CM\\_00600\]](#page-27-1) [\[RS\\_CM\\_00601\]](#page-28-1)

[\[RS\\_CM\\_00403\]](#page-23-1) [\[RS\\_CM\\_00404\]](#page-23-2)

[\[RS\\_CM\\_00804\]](#page-29-1)

[\[RS\\_CM\\_00803\]](#page-29-2)

[\[RS\\_CM\\_00804\]](#page-29-1)

[\[RS\\_CM\\_00710\]](#page-16-3)

5

31 of 34 Document ID 716: AUTOSAR\_AP\_RS\_CommunicationManagement

The following table references the AUTOSAR main requirements specified in [\[4\]](#page-32-4) and

<span id="page-30-4"></span>**[RS\_Main\_00010]** Safety Mechanisms [\[RS\\_CM\\_00205\]](#page-12-0) [\[RS\\_CM\\_00223\]](#page-17-2) [\[RS\\_CM\\_00224\]](#page-19-1)

<span id="page-30-0"></span>**5 Requirements Tracing**

<span id="page-30-1"></span>**[RS\_Main\_00060]** Standardized Application

<span id="page-30-12"></span>**[RS\_Main\_00106]** AUTOSAR shall provide the

<span id="page-30-11"></span>**[RS\_Main\_00150]** AUTOSAR shall support the

<span id="page-30-5"></span>**[RS\_Main\_00280]** Standardized Automotive

<span id="page-30-3"></span>**[RS\_Main\_01002]** AUTOSAR shall support

<span id="page-30-6"></span>**[RS\_Main\_00460]** AUTOSAR shall standardize methods

<span id="page-30-7"></span>**[RS\_Main\_00503]** AUTOSAR shall support change of

**Requirement Description Satisfied by**

Communication Interface

possibility to extend the software with new SWCs without recompiling the

deployment and reallocation of AUTOSAR Application Software

<span id="page-30-10"></span>**[RS\_Main\_00200]** Resource Efficiency [\[RS\\_CM\\_00801\]](#page-28-3)

to organize mode management on Application, ECU and System level

communication and application

<span id="page-30-9"></span>**[RS\_Main\_00510]** Secure Onboard Communication [\[RS\\_CM\\_00801\]](#page-28-3)

<span id="page-30-2"></span>**[RS\_Main\_01001]** Intra ECU Communication Support [\[RS\\_CM\\_00204\]](#page-11-0)

service-oriented communication

<span id="page-30-8"></span>**[RS\_Main\_00514]** System Security Support [\[RS\\_CM\\_00801\]](#page-28-3) [\[RS\\_CM\\_00802\]](#page-28-2)

software at runtime.

Communication Protocols

platform foundation

links to the fulfillment of these.

[\[RS\\_CM\\_00802\]](#page-28-2) [\[RS\\_CM\\_00803\]](#page-29-2)

[\[RS\\_CM\\_00404\]](#page-23-2)

[\[RS\\_CM\\_00224\]](#page-19-1) [\[RS\\_CM\\_00401\]](#page-21-0) [\[RS\\_CM\\_00403\]](#page-23-1)

[\[RS\\_CM\\_00223\]](#page-17-2) [\[RS\\_CM\\_00224\]](#page-19-1) [\[RS\\_CM\\_00400\]](#page-20-0) [\[RS\\_CM\\_00401\]](#page-21-0) [\[RS\\_CM\\_00403\]](#page-23-1) [\[RS\\_CM\\_00404\]](#page-23-2)

4

**Table 5.1: RequirementsTracing**

32 of 34 Document ID 716: AUTOSAR\_AP\_RS\_CommunicationManagement

**Requirement Description Satisfied by**

communication paths dynamically

to support safe communication for basic software module, software component, application or services.

to detect unintended alteration of

<span id="page-31-2"></span>**[RS\_Main\_01005]** AUTOSAR shall establish

<span id="page-31-1"></span>**[RS\_SAF\_10014]** AUTOSAR shall provide an interface

<span id="page-31-0"></span>**[RS\_SAF\_10039]** AUTOSAR shall support mechanisms

data.

<span id="page-32-0"></span>**6 References**

<span id="page-32-2"></span>[2] Glossary

<span id="page-32-1"></span>[1] Standardization Template

<span id="page-32-3"></span>[3] Requirements on E2E

<span id="page-32-4"></span>[4] Main Requirements

AUTOSAR\_FO\_TR\_Glossary

AUTOSAR\_FO\_RS\_E2E

AUTOSAR\_FO\_RS\_Main

AUTOSAR\_FO\_TPS\_StandardizationTemplate

33 of 34 Document ID 716: AUTOSAR\_AP\_RS\_CommunicationManagement

<span id="page-33-0"></span>**A Change history of AUTOSAR traceable items**

**AUTOSAR Release R23-11**

<span id="page-33-2"></span>**A.1.1 Added Requirements in R23-11**

<span id="page-33-3"></span>**A.1.2 Changed Requirements in R23-11**

[\[RS\\_CM\\_00600\]](#page-27-1) Creation of CommunicationGroups

[\[RS\\_CM\\_00601\]](#page-28-1) Provide origin of information

<span id="page-33-4"></span>**A.1.3 Deleted Requirements in R23-11**

**Number Heading**

none

none

<span id="page-33-1"></span>**A.1 Traceable item history of this document according to**

**Table A.1: Changed Requirements in R23-11**

34 of 34 Document ID 716: AUTOSAR\_AP\_RS\_CommunicationManagement