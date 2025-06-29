**Document Title** Requirements on Communication Management

**Document Change History**

• E2E protection

set to valid

Guidelines • Introduced

**–** Events and methods **–** Traceability to Safety Requirements

• Communication Groups (draft)

**–** Service Versioning **–** Raw Data Streaming Communication

Final to published

• Minor changes and bugfixes

• Additional E2E support

• No content changes

• Added new chapter Requirements

**–** Signal2Service Translation

**–** Changed Document Status from

• Service uniqueness: Offered service with Fully Qualified Service ID • Raw Data Streaming requirements

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R20-11

2020-11-30 R20-11

2019-11-28 R19-11

2019-03-29 19-03

2018-10-31 18-10

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

1 of 39 Document ID 716: AUTOSAR\_RS\_CommunicationManagement

**Document Identification No** 716

• Automatic Reconnection of Proxies

• E2E Protection of Methods • REST Network Binding • Minor changes and bugfixes

• Introduction of E2E protected

• Minor changes and bugfixes

• Introduction of Fields

• Introduction of RESTful

communication

communication • Queuing of events

Initial release

2 of 39 Document ID 716: AUTOSAR\_RS\_CommunicationManagement

2018-03-29 18-03

2017-10-27 17-10

2017-03-31 17-03

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 39 Document ID 716: AUTOSAR\_RS\_CommunicationManagement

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

[4.1 Functional overview](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [4.2 Functional Requirements](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [4.2.1 General requirements](#page-8-3) . . . . . . . . . . . . . . . . . . . . . . 9 [4.2.2 Service-oriented communication](#page-10-0) . . . . . . . . . . . . . . . . 11 [4.2.2.1 Communication between applications](#page-10-1) . . . . . . . . 11 [4.2.2.2 Service discovery](#page-13-0) . . . . . . . . . . . . . . . . . . . . 14 [4.2.2.3 Communication](#page-16-0) . . . . . . . . . . . . . . . . . . . . . 17

[4.2.3 Raw Data Streaming Communication](#page-26-0) . . . . . . . . . . . . . 27 [4.2.4 Communication Group](#page-28-0) . . . . . . . . . . . . . . . . . . . . . 29 [4.2.5 RESTful Communication](#page-28-1) . . . . . . . . . . . . . . . . . . . . 29 [4.2.5.1 Communication between applications](#page-28-2) . . . . . . . . 29 [4.2.5.2 Network binding](#page-30-0) . . . . . . . . . . . . . . . . . . . . 31 [4.2.5.3 Data representation](#page-32-0) . . . . . . . . . . . . . . . . . . 33

[4.3 Non-Functional Requirements](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . . 34

[5 Requirements Tracing](#page-34-0) 35

[6 References](#page-38-0) 39

4 of 39 Document ID 716: AUTOSAR\_RS\_CommunicationManagement

[4.2.2.3.1 Events](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . 17 [4.2.2.3.2 Methods](#page-19-0) . . . . . . . . . . . . . . . . . . . . . 20 [4.2.2.3.3 Fields](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . 24

[2.1 Requirements Guidelines](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . . . 6 [2.1.1 Requirements quality](#page-5-2) . . . . . . . . . . . . . . . . . . . . . . 6 [2.1.2 Requirements identification](#page-5-3) . . . . . . . . . . . . . . . . . . . 6 [2.1.3 Requirements status](#page-6-0) . . . . . . . . . . . . . . . . . . . . . . . 7

**Table of Contents**

This document specifies requirements on Communication Management of the

5 of 39 Document ID 716: AUTOSAR\_RS\_CommunicationManagement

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

6 of 39 Document ID 716: AUTOSAR\_RS\_CommunicationManagement

<span id="page-5-0"></span>**2 Conventions to be used**

<span id="page-5-1"></span>**2.1 Requirements Guidelines**

<span id="page-5-3"></span>**2.1.2 Requirements identification**

document are to be interpreted as follows.

<span id="page-5-2"></span>**2.1.1 Requirements quality**

force of these words.

the specification.

different course.

this label.

ity [\[1\]](#page-38-1).

Traceability [\[1\]](#page-38-1).

place requires it or because the vendor feels that it enhances the product while

An implementation, which does not include a particular option, SHALL be prepared to interoperate with another implementation, which does include the option, though perhaps with reduced functionality. In the same vein an implementation, which does include a particular option, SHALL be prepared to interoperate with another implementation, which does not include the option (except, of course, for the feature the option

7 of 39 Document ID 716: AUTOSAR\_RS\_CommunicationManagement

another vendor may omit the same item.

provides.)

<span id="page-6-0"></span>**2.1.3 Requirements status**

<span id="page-7-0"></span>**3 Acronyms and abbreviations**

**Terms: Description:**

sary [\[2\]](#page-38-2).

The glossary below includes terms, acronyms and abbreviations relevant to AP\_RS\_CommunicationManagement that are not included in the AUTOSAR Glos-

Fully qualified service ID A fully qualified name of a service used as a system-wide unique

Data ID A unique identifier of an instance of data transmitted. In case of

8 of 39 Document ID 716: AUTOSAR\_RS\_CommunicationManagement

identifier, e.g. 'com.someOEM.adas.collisionwarner'.

events, this maps to a specific instance of an event.

<span id="page-8-0"></span>**4 Requirements Specification**

Management.

<span id="page-8-1"></span>**4.1 Functional overview**

• Service discovery

**–** Service registry

vision. They are defined in [\[3\]](#page-38-3).

<span id="page-8-3"></span>**4.2.1 General requirements**

*Type:* draft

<span id="page-8-2"></span>**4.2 Functional Requirements**

**dardized header file structure for each service.** d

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

9 of 39 Document ID 716: AUTOSAR\_RS\_CommunicationManagement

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

10 of 39 Document ID 716: AUTOSAR\_RS\_CommunicationManagement

*Use Case:* The Communication Management supports C++ language binding and therefore has to define the modeled data types in C++.

*Rationale:* The application code shall be reusable for different AUTOSAR Adaptive platform implementations and for different vehicle lines.

to uniquely identify each service instance.

**guage specific data types are derived from modeled data types.** d

have its own namespace.

The Communication Management shall provide a standardized header file structure for each service. The application uses the standardized header files which are independent of the underlying actual Communication Management

*Description:*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_Main\\_00060\)](#page-34-1)*

**the respective service.** d

*Type:* draft

*Dependencies:* –

c*[\(RS\\_Main\\_00060\)](#page-34-1)*

*Type:* draft

*Dependencies:* –

c*[\(RS\\_Main\\_00060\)](#page-34-1)*

*Supporting Material:*

*Supporting Material:*

implementation.

header files.

–

–

–

platform implementations.

<span id="page-10-3"></span>**[RS\_CM\_00004]**{DRAFT} **Communication Management shall support the trans-**

signal-based and service-oriented communication in the protocol binding

therefore a translation of these two approaches shall be performed.

<span id="page-10-2"></span>**[RS\_CM\_00200] The Communication Management shall transform Fully Quali-**

*Rationale:* Binary of application shall be unaware of communication protocol specific

11 of 39 Document ID 716: AUTOSAR\_RS\_CommunicationManagement

The Communication Management shall transform Fully Qualified Service IDs to communication protocol specific Service IDs. Fully Qualified Service IDs are used within the application code by the developer and need to be defined to enable cooperation of services of different vendors. Communication protocol specific Service IDs may be used within the messages on the network and may be needed if the communication protocol service ID space was not designed for

One platform is used in multiple vehicle lines but the service IDs are different for the platform in the two vehicle lines. Communication Binding still uses Fully Qualified Service IDs. Communication Management transforms Fully Qualified

**fied Service IDs to communication protocol specific Service IDs** d

Fully Qualified Service IDs.

to SOME/IP Service IDs.

see Adaptive Platform Scenarios

Service IDs.

Adaptive Platform restricts communication to Service-oriented communication, the rest of the vehicle however still uses Signal-based communication means -

Data which is produced on a Can ECU is needed at an Adaptive machine in a safe and secure manner. The protocol binding is able to de-serialize and serialize signal-based Can messages and provide the payload to the adaptive

**lation between signal-based and service-oriented communication** d

*Description:* The Communication Management shall support the translation between

*Type:* draft

*Dependencies:* –

c*[\(RS\\_Main\\_00652\)](#page-36-0)*

*Type:* valid

*Dependencies:* –

c*[\(RS\\_Main\\_00140\)](#page-35-0)*

*Description:*

*Use Case:*

*Supporting Material:*

application.

<span id="page-10-0"></span>**4.2.2 Service-oriented communication**

<span id="page-10-1"></span>**4.2.2.1 Communication between applications**

–

*Rationale:*

*Use Case:*

*Supporting Material:*

<span id="page-11-1"></span>**[RS\_CM\_00204] The Communication Management shall map the protocol independent Service Oriented Communication to the configured protocol binding**

*Rationale:* Binary of application shall be unaware of communication protocol specifics.

<span id="page-11-2"></span>**[RS\_CM\_00315]**{DRAFT} **The Communication Management shall support a change of the configured protocol binding without requiring a re-compilation**

dynamic) of the involved adaptive application.

time of the binary of the application.

see Adaptive Platform Scenarios

and in another case it uses local IPC.

The Communication Management shall map the protocol independent Service Oriented Communication to the configured protocol binding and shall execute the protocol accordingly. The application code shall use service oriented communication independently of the actually configured protocol. It is the responsibility of the Communication Management to realize the specific

One application is used in multiple vehicle lines but the used communication protocols are different in the two vehicle lines, e.g. in one case it uses SOME/IP

Since the selection of a particular network protocol binding is an integrator driven deployment decision, any change in the selection of a particular network protocol binding or changes in the various attributes and parameters of a particular network protocol binding shall be possible without requiring a re-compilation of the involved adaptive applications. The required changes to the involved adaptive application shall be limited to a re-linking (either static or

Binary of application shall be unaware of concrete configured protocol binding. Concrete protocol binding shall be configurable/changeable upon deployment

Binary of application shall be usable in various different deployment scenarios (e.g., using SOME/IP protocol binding in one deployment scenario and local

IPC-based protocol binding in some other deployment scenario.)

<span id="page-11-0"></span>**[RS\_CM\_00205] The Communication Management shall realize the SOME/IP service discovery protocol, the SOME/IP protocol and the E2E supervision (E2E**

12 of 39 Document ID 716: AUTOSAR\_RS\_CommunicationManagement

**and shall execute the protocol accordingly.** d

protocol.

–

c*[\(RS\\_Main\\_00140,](#page-35-0) [RS\\_Main\\_01001\)](#page-36-1)*

**of the adaptive application** d

*Type:* draft

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

**protocol).** d

*Dependencies:* –

c*[\(RS\\_Main\\_00140\)](#page-35-0)*

*Type:* valid

*Dependencies:* –

*Description:*

*Use Case:*

*Supporting Material:*

The Communication Management shall realize the SOME/IP service discovery protocol, the SOME/IP protocol and the E2E supervision (E2E protocol). The protocols are described in AUTOSAR SOME/IP Service Discovery Protocol specification, AUTOSAR SOME/IP Protocol specification and AUTOSAR E2E Protocol Specification. SOME/IP and E2E protocols shall be realized as independent protocol layers, without dependencies between each other.

Radar, Camera and SensorFusion applications communicate by Ethernet using

SOME/IP protocol. Safety-related applications communicating over a

<span id="page-12-1"></span>**[RS\_CM\_00499]**{DRAFT} **Service Contract Versioning shall be supported by the**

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

<span id="page-12-0"></span>**[RS\_CM\_00501] Service Contract Versioning for all Transport Deployment Proto-**

13 of 39 Document ID 716: AUTOSAR\_RS\_CommunicationManagement

*Type:* valid

*Dependencies:* –

–

c*[\(RS\\_Main\\_01002,](#page-36-2) [RS\\_Main\\_00010\)](#page-34-2)*

–

–

c*[\(RS\\_Main\\_00060,](#page-34-1) [RS\\_Main\\_01002,](#page-36-2) [RS\\_Main\\_00140\)](#page-35-0)*

c*[\(RS\\_Main\\_00060,](#page-34-1) [RS\\_Main\\_01002,](#page-36-2) [RS\\_Main\\_00140\)](#page-35-0)*

*Description:*

*Use Case:*

*Supporting Material:*

**AUTOSAR** d

*Supporting Material:*

*Type:* draft

*Dependencies:* –

*Type:* valid

*Dependencies:* –

*Supporting Material:*

**cols** d

*Description:* The transport deployment protocols shall support Service contract versioning

*Rationale:* To support Service contract from design phase to deployment phase the transport deployment protocols need to support versioning

*Use Case:* Support of service contract versioning inside AUTOSAR Adaptive platform

<span id="page-13-1"></span>**[RS\_CM\_00101] Communication Management shall provide an interface to offer**

*Rationale:* To support communication a mechanism is needed to offer provided services to

<span id="page-13-2"></span>**[RS\_CM\_00108]**{DRAFT} **Service Communication – Uniqueness of offered ser-**

*Rationale:* To support communication a mechanism is needed to offer provided services to

5

14 of 39 Document ID 716: AUTOSAR\_RS\_CommunicationManagement

The Communication Management shall check the offered service for uniqueness (i.e., a service with the same ServiceIdentifier and

InstanceIdentifier was already previously offered). Uniqueness shall be applied locally and, if possible, on system/vehicle-wide level using a Fully Qualified

*Description:* Application developers shall be able to offer services provided by their application for usage by other applications.

other applications, which are able to use them.

*Use Case:* Application "A" offers a wall clock service to other applications.

Service ID for identification purposes.

other applications, which are able to use them.

*Use Case:* Application "A" offers a wall clock service to other applications.

c*[\(RS\\_Main\\_01002,](#page-36-2) [RS\\_Main\\_00060,](#page-34-1) [RS\\_Main\\_00140\)](#page-35-0)*

*Type:* valid

*Dependencies:* –

–

<span id="page-13-0"></span>**4.2.2.2 Service discovery**

*Type:* valid

*Dependencies:* –

*Type:* draft

*Dependencies:* –

–

*Supporting Material:*

*Description:*

**vice** d

c*[\(RS\\_Main\\_00060,](#page-34-1) [RS\\_Main\\_01002,](#page-36-2) [RS\\_Main\\_ 00140\)](#page-34-3)*

*Supporting Material:*

**services** d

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

5

15 of 39 Document ID 716: AUTOSAR\_RS\_CommunicationManagement

of a service instance by the application.

**scribe to a specific event provided by an instance of a certain service** d

To establish communication during runtime a mechanism is needed to find provided services based on the type of the service and the concrete service

application. Communication Management finds all available matching service

Application "A" searches for a wall clock service provided by another

*Supporting Material:*

**services** d

*Rationale:*

*Use Case:*

*Supporting Material:*

*Type:* valid

*Dependencies:* –

*Type:* valid

*Dependencies:* –

*Type:* valid

*Supporting Material:*

–

instance.

–

c*[\(RS\\_Main\\_01002,](#page-36-2) [RS\\_Main\\_00060,](#page-34-1) [RS\\_Main\\_00140\)](#page-35-0)*

other applications at runtime.

c*[\(RS\\_Main\\_01002,](#page-36-2) [RS\\_Main\\_00060,](#page-34-1) [RS\\_Main\\_00140\)](#page-35-0)*

one selected service instance.

the ignition lock.

c*[\(RS\\_Main\\_01002,](#page-36-2) [RS\\_Main\\_00060,](#page-34-1) [RS\\_Main\\_00140\)](#page-35-0)*

**the subscription to an event of a service instance** d

–

certain events of a specific instance.

4

*Rationale:* After subscribing to an event of a specific service instance, it shall be possible

*Use Case:* Application "A" stops the subscription to the power on event and receives no

<span id="page-15-1"></span>**[RS\_CM\_00106] Communication Management shall provide a means to monitor**

*Rationale:* It shall be possible to monitor/query the actual state of a subscription.

event and get notified if it changes.

c*[\(RS\\_Main\\_01002,](#page-36-2) [RS\\_Main\\_00060,](#page-34-1) [RS\\_Main\\_00140\)](#page-35-0)*

connection attempt.

c*[\(RS\\_Main\\_01002,](#page-36-2) [RS\\_Main\\_00060,](#page-34-1) [RS\\_Main\\_00140\)](#page-35-0)*

*Use Case:* An Application wants to keep track of the subscription state to the power on

<span id="page-15-2"></span>**[RS\_CM\_00107] Communication Management shall provide a means to automat-**

*Rationale:* It shall be possible to use a proxy instance independably of wether a server

*Use Case:* Save the client application from the effort of keeping track of subscription state and resubscribing in case of restarts on server side

<span id="page-15-0"></span>**[RS\_CM\_00105] Communication Management shall provide an interface to stop**

16 of 39 Document ID 716: AUTOSAR\_RS\_CommunicationManagement

**ically update a proxy instance in case of restart of the offered service** d

Application developers shall be able to query the current state of a subscription to an event of a service instance by the application or to get a notification about

Communication Management shall automatically update the proxy instance of a service in a way that clients do not have to renew/reinstanciate their proxy instances. The reconnection has to fulfill all the requirements for the initial

instance has been restarted and/or the handle of the proxy instance changes.

the change of the current state of a subscription to an event of a service

to stop the subscription later on.

longer such events.

c*[\(RS\\_Main\\_01002,](#page-36-2) [RS\\_Main\\_00060,](#page-34-1) [RS\\_Main\\_00140\)](#page-35-0)*

–

**the state of the subscription to an event** d

instance.

–

–

*Dependencies:* –

*Type:* valid

*Dependencies:* –

*Type:* valid

*Dependencies:* –

**offering services** d

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:* Application developers shall be able to stop the offering services which the

*Rationale:* After the offering of a service, it shall be possible to stop the offering of the

<span id="page-16-2"></span>**[RS\_CM\_00700]**{DRAFT} **The Service Discovery shall evaluate the service ver-**

*Description:* The Service Discovery shall evaluate the Service version compatibility for the

*Rationale:* Only Service versions of providers and clients which are compatible can be

*Use Case:* Support of service contract versioning inside AUTOSAR Adaptiven platform

*Description:* A Service client instance can specify provider Service version which shall not

<span id="page-16-4"></span>**[RS\_CM\_00201] Communication Management shall provide an API to send**

17 of 39 Document ID 716: AUTOSAR\_RS\_CommunicationManagement

*Rationale:* This feature enables last minute changes to "block" provider versions.

application started to offer before.

*Use Case:* Application "A" stops offering the wall clock service.

c*[\(RS\\_Main\\_01002,](#page-36-2) [RS\\_Main\\_00060,](#page-34-1) [RS\\_Main\\_00140\)](#page-35-0)*

**sion compatibility for service connection** d

connected.

–

–

service connection

c*[\(RS\\_Main\\_00060,](#page-34-1) [RS\\_Main\\_01002,](#page-36-2) [RS\\_Main\\_ 00140\)](#page-34-3)*

be used for connection.

*Use Case:* Last minute changes/patches on OEM site

c*[\(RS\\_Main\\_00060,](#page-34-1) [RS\\_Main\\_01002,](#page-36-2) [RS\\_Main\\_ 00140\)](#page-34-3)*

<span id="page-16-3"></span>**[RS\_CM\_00701] Service Versioning Blacklist** d

service later on.

–

*Type:* valid

*Dependencies:* –

*Type:* draft

*Dependencies:* –

*Type:* valid

*Dependencies:* –

<span id="page-16-0"></span>**4.2.2.3 Communication**

**events to other applications** d

<span id="page-16-1"></span>**4.2.2.3.1 Events**

*Supporting Material:*

*Supporting Material:*

*Supporting Material:*

*Description:* Application developers shall be able to provide data in form of events to other

*Rationale:* After offering a service, it shall be possible to send events of the respective

*Use Case:* Application "A" sends the power on event upon turning the key in the ignition

<span id="page-17-0"></span>**[RS\_CM\_00223]**{DRAFT} **The Communication Management shall protect the transmission of events using E2E protocol. The E2E Protection has to be ex-**

*Description:* Application developers shall be able to have an E2E-protected event-based

application which failure modes are to be detected.

It shall be ensured that communication failure modes introduced by the

communication bus (on the E2E-protected serialized data) which are detectable by the E2E protocol are detected by Communication Management.Note: It depends on the used communication type (periodic/ non-periodic) and the

Application "A" receives an E2E-protected speed (as a part of an event). In case of a corruption or a loss, this is detected by a periodic polling by application and by E2E checks (CRC and a stuck-at counter), reported by Communication Management by E2E result. As a result, the application could

enforce the safe state of its function, e.g. refusing to open tail gate.

c*[\(RS\\_Main\\_01002,](#page-36-2) [RS\\_Main\\_00060,](#page-34-1) [RS\\_Main\\_00140,](#page-35-0) [RS\\_Main\\_00010,](#page-34-2) [RS\\_SAF\\_-](#page-37-0)*

<span id="page-17-1"></span>**[RS\_CM\_00202] Communication Management shall provide an API to the appli-**

*Description:* Application developers shall be able to query whether a certain event has been

*Rationale:* After subscribing to an event of a specific service instance, it shall be possible

5

18 of 39 Document ID 716: AUTOSAR\_RS\_CommunicationManagement

received from another application and read that data at the same time.

to receive events send by the server and access them in a polling-based style.

communication, regardless of the bus used.

service to all subscribed applications.

*Type:* valid

*Dependencies:* –

*Supporting Material:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*[21601\)](#page-37-0)*

applications.

c*[\(RS\\_Main\\_01002,](#page-36-2) [RS\\_Main\\_00060,](#page-34-1) [RS\\_Main\\_00140\)](#page-35-0)*

lock.

–

**ecuted behind the event API.** d

[\[3\]](#page-38-3)

**cation to poll received events** d

*Type:* valid

*Dependencies:* –

*Type:* draft

*Dependencies:* –

4

<span id="page-18-1"></span>**[RS\_CM\_00203] Communication Management shall trigger the application on re-**

Application developers shall be able to let the platform trigger the application when a new event has been received from another application. The platform shall not deliver the data directly, but instead provide a mechanism to read the

After subscribing to an event of a specific service instance, it shall be possible to receive events send by the server and access them in a event-based style

*Use Case:* Application "A" polls for the receiving of the power on event and is able to

access the corresponding data.

data upon request.

queue length and policy.

since the last polling.

**information of the received event to the application.** d

queue length.

through triggering of a processing function.

able to access the corresponding data.

*Use Case:* Application "A" gets triggered whenever receiving the power on event and is

<span id="page-18-2"></span>**[RS\_CM\_00206]**{DRAFT} **Communication Management shall queue received**

*Description:* Communication Management shall queue received events with configurable

*Rationale:* The application wants to ensure that it receives the last n events, n being the

*Use Case:* An application polls received events and wants to get the last n events received

<span id="page-18-0"></span>**[RS\_CM\_00224]**{DRAFT} **The communication management shall provide the E2E**

19 of 39 Document ID 716: AUTOSAR\_RS\_CommunicationManagement

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

**events** d

*Dependencies:* –

*Type:* draft

*Dependencies:* –

*Supporting Material:*

**ception of an event** d

*Type:* valid

–

c*[\(RS\\_Main\\_01002,](#page-36-2) [RS\\_Main\\_00060\)](#page-34-1)*

–

c*[\(RS\\_Main\\_01002,](#page-36-2) [RS\\_Main\\_00060\)](#page-34-1)*

–

c*[\(RS\\_Main\\_01002,](#page-36-2) [RS\\_Main\\_00060\)](#page-34-1)*

*Description:* The communication management shall provide the E2E information of the

*Use Case:* Application "A" polls gets invalid E2E check result and as a result it switches to

<span id="page-19-1"></span>**[RS\_CM\_00211] Communication Management shall provide an interface to pro-**

*Description:* Application developers shall be able to provide methods which can be called by

*Rationale:* After offering a service, it shall be possible for other applications to call methods of the service and get the respective result.

*Use Case:* Application "A" calls the "getCurrentTime" method of the wall clock service

<span id="page-19-2"></span>**[RS\_CM\_00212] Communication Management shall provide an interface to call**

5

20 of 39 Document ID 716: AUTOSAR\_RS\_CommunicationManagement

Application developers shall be able to synchronously call methods provided by other applications. It is required that the result is available when the method call

After finding a service, it shall be possible for an application to call a method of the service as a synchronous service call: the calling application wants to wait

for the completion of the service method execution and have the result

for safety-related and non-safety-related data.

c*[\(RS\\_Main\\_01002,](#page-36-2) [RS\\_Main\\_00060,](#page-34-1) [RS\\_Main\\_00010,](#page-34-2) [RS\\_SAF\\_21601\)](#page-37-0)*

In case of reception of invalid E2E check result, the application shall be able to perform an appropriate error handling. The access to the event data is identical

The provided E2E information shall be, for each event in the queue: E2E status, E2E state, and the sample. Note that in case applications are triggered, there may be a need of an application-level detection of timeouts. This is because in case of delay or loss, the event will not arrive and E2E check will not

received event to the application.

a safe state.

be performed.

other applications.

provided by application "B".

available before continuing.

c*[\(RS\\_Main\\_01002,](#page-36-2) [RS\\_Main\\_00060,](#page-34-1) [RS\\_Main\\_00140\)](#page-35-0)*

**methods of other applications synchronously** d

returns.

**vide methods to other applications** d

*Type:* draft

*Dependencies:* –

<span id="page-19-0"></span>**4.2.2.3.2 Methods**

*Type:* valid

*Dependencies:* –

*Type:* valid

*Description:*

*Rationale:*

*Rationale:*

*Supporting Material:*

4

<span id="page-20-1"></span>**[RS\_CM\_00213] Communication Management shall provide an interface to call**

Application "A" calls the "getCurrentTime" method of the wall clock service provided by application "B" and wants to stop processing until the result has

Application developers shall be able to asynchronously call methods provided by other applications. It is not required that the result is available when the method call returns. Either the calling application checks for the completion of the service method execution by itself or it is notified on the completion.

After finding a service, it shall be possible for an application to call a method of the service as an asynchronous service call: the calling application does not want to wait for the completion of the service method execution and continues

Application "A" calls the "getCurrentTime" method of the wall clock service provided by application "B" asynchronously and can do further processing until

the "getCurrentTime" method execution is finished.

<span id="page-20-0"></span>**[RS\_CM\_00400]**{DRAFT} **Communication Management shall protect the trans-**

*Description:* Communication Management shall, transparent to the application, protect the

c*[\(RS\\_Main\\_01002,](#page-36-2) [RS\\_Main\\_00060,](#page-34-1) [RS\\_Main\\_00010,](#page-34-2) [RS\\_Main\\_00140 RS\\_SAF\\_-](#page-36-3)*

21 of 39 Document ID 716: AUTOSAR\_RS\_CommunicationManagement

It shall be ensured that communication failure modes introduced by the

communication bus (on the E2E-protected serialized request or response data) which are detectable by the E2E protocol are detected at the client side by Communication Management. Note: It depends on the used communication type (periodic/ non-periodic) and the application which failure modes are to be

transmission of methods using E2E protocol.

*Use Case:* E2E protected method calls in client-server based communication

*Dependencies:* –

*Type:* valid

been received.

c*[\(RS\\_Main\\_01002,](#page-36-2) [RS\\_Main\\_00060,](#page-34-1) [RS\\_Main\\_00140\)](#page-35-0)*

without the result available.

c*[\(RS\\_Main\\_01002,](#page-36-2) [RS\\_Main\\_00060,](#page-34-1) [RS\\_Main\\_00140\)](#page-35-0)*

–

**service methods asynchronously** d

–

**mission of methods using E2E protocol.** d

detected.

[\[3\]](#page-38-3)

*Use Case:*

*Supporting Material:*

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*[21601\)](#page-36-3)*

*Dependencies:* –

*Type:* draft

*Dependencies:* –

<span id="page-21-1"></span>**[RS\_CM\_00401]**{DRAFT} **The communication management shall provide the E2E**

In case of reception of invalid E2E check result, the application shall be able to propagate detected E2E failure modes to the response data provided to the client. The access to the request data is identical for safety-related and

Application "B" provides a method and this method is called by application "A" and receives with the request invalid E2E check result and as a result the same

The provided E2E information shall be E2E status, E2E state and object data.

*Description:* The communication management shall provide the E2E information of the

invalid E2E data are added to the response data

<span id="page-21-0"></span>**[RS\_CM\_00402]**{DRAFT} **Communication Management shall support a decision**

Communication Management shall provide the E2E information to the

on the E2E information if the called method will be applied or not.

<span id="page-21-2"></span>**[RS\_CM\_00225]**{DRAFT} **Communication Management shall provide an inter-**

5

22 of 39 Document ID 716: AUTOSAR\_RS\_CommunicationManagement

application that has received the request for the method call and decide based

In case of reception of invalid E2E check result, the application shall be able to skip the received method call. Requests which have been corrupted during data transmission are not valid and could result in unintended results. The user

Application "B" provides a method and this method is called by application "A" and receives with the request invalid E2E check result and as a result the called

Application developers shall be able to call fire&forget methods provided by other applications for a "best effort" approach. The application is not expecting any kind of acknowledge or handshake from the provider of the service method. It even accepts, that the call will not even reach the provider of the service

c*[\(RS\\_Main\\_01002,](#page-36-2) [RS\\_Main\\_00060,](#page-34-1) [RS\\_Main\\_00010 RS\\_SAF\\_21601\)](#page-34-4)*

**information of the received method call to the application.** d

non-safety-related data.

**for applying the method call based on E2E results.** d

method is not applied

c*[\(RS\\_Main\\_01002,](#page-36-2) [RS\\_Main\\_00060,](#page-34-1) [RS\\_Main\\_00010\)](#page-34-2)*

–

**face to call fire&forget service methods** d

method.

of these results is not aware of this.

received method call to the application.

*Type:* draft

*Dependencies:* –

*Type:* draft

*Dependencies:* –

*Type:* draft

*Rationale:*

*Use Case:*

*Supporting Material:*

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Description:*

4

to get any information about the service method execution.

<span id="page-22-0"></span>**[RS\_CM\_00214]**{DRAFT} **Communication Management shall provide an inter-**

*Rationale:* After calling a service method asynchronously, the application shall be able to

execution has completed, Application "A" accesses the result.

<span id="page-22-1"></span>**[RS\_CM\_00215] Communication Management shall trigger the application on**

*Description:* Application developers shall be able to let the platform trigger the application

*Rationale:* After asynchronously calling a method of a specific service instance, it shall be

when the result of an asynchronously called method is available.

is called to notify that the result of "getCurrentTime" is available. 5

23 of 39 Document ID 716: AUTOSAR\_RS\_CommunicationManagement

possible to trigger a processing function on the availability of the method result.

Application "A" calls the "getCurrentTime" method of the wall clock service provided by application "B" asynchronously. After "getCurrentTime" method execution has completed, Application "A" a specific function of Application "A"

independently of the method execution within "B".

**face to query the result of an asynchronously called service method** d

service provided by application "B" and will continue its execution

After finding a service, it shall be possible for an application to call a method of the service as an fire&forget service call: the calling application does not want

Application "A" calls the "setCurrentTime" fire&forget method of the wall clock

Application developers shall be able to retrieve the result of an asynchronously called method. The method to query the result can be called at any time after the called method has returned: if it is called before completion of the service method execution, it returns instantly; if it is called after completion, it returns

Application "A" calls the "getCurrentTime" method of the wall clock service provided by application "B" asynchronously. After "getCurrentTime" method

*Rationale:*

*Use Case:*

*Supporting Material:*

*Description:*

*Use Case:*

*Supporting Material:*

*Dependencies:* –

*Type:* draft

*Dependencies:* –

*Type:* valid

*Dependencies:* –

*Use Case:*

–

–

c*[\(RS\\_Main\\_01002,](#page-36-2) [RS\\_Main\\_00060\)](#page-34-1)*

c*[\(RS\\_Main\\_01002,](#page-36-2) [RS\\_Main\\_00060,](#page-34-1) [RS\\_Main\\_00140\)](#page-35-0)*

providing the result.

get the result of this service method.

**completion of an asynchronously called service method** d

4

<span id="page-23-1"></span>**[RS\_CM\_00403]**{DRAFT} **Communication management shall provide an interface to detect delay of E2E protected service responses at the client side by**

*Rationale:* A delayed response shall be detected and the application can apply a safety

*Use Case:* Client is sending a method call. Client is awaiting the response within 300ms. After reaching the deadline the fault is detected at client side.

c*[\(RS\\_Main\\_01002,](#page-36-2) [RS\\_Main\\_00060,](#page-34-1) [RS\\_Main\\_00010,](#page-34-2) [RS\\_Main\\_00140 RS\\_SAF\\_-](#page-36-3)*

<span id="page-23-2"></span>**[RS\_CM\_00404]**{DRAFT} **The communication management shall provide the E2E**

In case of reception of invalid E2E check result, the application shall be able to perform an appropriate error handling. The access to the response data is

Note, there may be a need of an application-level monitoring of a deadline to

*Description:* The communication management shall provide the E2E information of the

identical for safety-related and non-safety-related data.

*Use Case:* Application "A" requests a method call and receives with the response an

c*[\(RS\\_Main\\_01002,](#page-36-2) [RS\\_Main\\_00060,](#page-34-1) [RS\\_Main\\_00010 RS\\_SAF\\_21601\)](#page-34-4)*

invalid E2E check result and as a result it switches to a safe state.

<span id="page-23-3"></span>**[RS\_CM\_00216]**{DRAFT} **Communication Management shall provide an interface which aggregates methods to receive a notification on a changed field value**

24 of 39 Document ID 716: AUTOSAR\_RS\_CommunicationManagement

Communication management shall provide an interface to detect delayed service responses at the client side by supervision of a predefined response

*Supporting Material:*

*Description:*

*Supporting Material:*

*[21601\)](#page-36-3)*

*Rationale:*

*Supporting Material:*

<span id="page-23-0"></span>**4.2.2.3.3 Fields**

*Type:* draft

*Dependencies:* –

*Type:* draft

*Dependencies:* –

–

c*[\(RS\\_Main\\_01002,](#page-36-2) [RS\\_Main\\_00060\)](#page-34-1)*

**supervision of a predefined response deadline.** d

related error reaction.

**information of the method response to the application.** d

stop waiting for a response.

**as well as explicitly getting and setting the field value** d

method response to the application.

deadline.

–

The interface shall aggregate the methods to receive a notification that the field value has changed, explicitly get the field value and explicitly set the field value. It shall also be possible to aggregate any non-empty subset of these methods.

query and modify the value as well as get notifications on change of the value.

The consumers of sensor data would like to know the update rate of the sensor

Application developers shall be able to let the platform trigger the application when a new notification on field value change has been received from another application. The platform shall not deliver the data directly, but instead provide

It shall be possible to receive notifications on field value change sent by the server and access them in a event-based style through triggering of a

data and want to be able to change this value if they have different

<span id="page-24-1"></span>**[RS\_CM\_00227]**{DRAFT} **Communication Management shall trigger the applica-**

*Rationale:* To access properties held in a central location it is necessary to be able to

*Type:* draft

*Dependencies:* –

*Type:* draft

*Dependencies:* –

requirements.

**tion on reception of a notification on field value change** d

processing function.

rate.

–

c*[\(RS\\_Main\\_01002,](#page-36-2) [RS\\_Main\\_00060\)](#page-34-1)*

value.

–

c*[\(RS\\_Main\\_01002,](#page-36-2) [RS\\_Main\\_00060\)](#page-34-1)*

application.

**motely set the field value** d

*Type:* valid

*Dependencies:* –

*Supporting Material:*

a mechanism to read the data upon request.

*Use Case:* A consumer of sensor data gets triggered on reception of a modified update

<span id="page-24-0"></span>**[RS\_CM\_00217] Communication Management shall provide a method to re-**

*Description:* Communication Management shall provide a method to remotely set the field

25 of 39 Document ID 716: AUTOSAR\_RS\_CommunicationManagement

*Rationale:* The application wants to change the value of a field provided by another

*Use Case:* A consumer of sensor data would like to modify the update rate.

–

c*[\(RS\\_Main\\_01002,](#page-36-2) [RS\\_Main\\_00060\)](#page-34-1)*

*Description:*

*Use Case:*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

<span id="page-25-0"></span>**[RS\_CM\_00218] Communication Management shall provide a method to re-**

*Description:* Communication Management shall provide a method to remotely get the field

*Use Case:* A consumer of sensor data would like to know the sensor's current update rate.

<span id="page-25-1"></span>**[RS\_CM\_00219]**{DRAFT} **Communication Management shall provide an interface which aggregates methods to send a notification on value change and to**

> The interface shall aggregate the methods to send a notification on value change, and to register a get and set function for the field value. It shall also be possible to aggregate any non-empty subset of these methods. In case the method to send a notification is included in the aggregation, the first subscription shall trigger an event to the client with the field value.

To share properties held in a central location with multiple consumers the providing application shall offer methods to query the current property value,

also provides methods to the consumers to query and modify the update rate.

modify the value and notify all consumers of changes to the value.

*Use Case:* The provider of sensor data notifies the consumers about the update rate. It

<span id="page-25-2"></span>**[RS\_CM\_00226]**{DRAFT} **Communication Management shall provide a method**

*Description:* Application developers shall be able to send notifications on change of a field

5

26 of 39 Document ID 716: AUTOSAR\_RS\_CommunicationManagement

To share properties held in a central location with multiple consumers the providing application shall be able to notify all consumers of changes to the

**to send notifications on data change to other applications** d

value to other applications.

*Rationale:* The application wants to know the value of a field provided by another

**motely get the field value** d

value.

–

c*[\(RS\\_Main\\_01002,](#page-36-2) [RS\\_Main\\_00060\)](#page-34-1)*

–

c*[\(RS\\_Main\\_01002,](#page-36-2) [RS\\_Main\\_00060\)](#page-34-1)*

value.

application.

**register a get and set function for the field value** d

*Type:* valid

*Dependencies:* –

*Type:* draft

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

*Rationale:*

*Dependencies:* –

*Type:* draft

*Dependencies:* –

4

<span id="page-26-1"></span>**[RS\_CM\_00220] Communication Management shall trigger the set method of the**

*Description:* Communication Management shall trigger the set method of the application

*Use Case:* A provider of sensor data offers the consumers a method to modify the current

<span id="page-26-2"></span>**[RS\_CM\_00221] Communication Management shall trigger the get method of the**

*Description:* Communication Management shall trigger the get method of the application

*Use Case:* A provider of sensor data offers the consumers a method to query the current

<span id="page-26-3"></span>**[RS\_CM\_00410] The Communication Management shall provide an API to support reading and writing raw data streams that has no datatype information** d

27 of 39 Document ID 716: AUTOSAR\_RS\_CommunicationManagement

When other applications query the current value of a field the Communication

Management shall trigger the respective get method of the providing

When other applications want to modify the current value of a field the Communication Management shall trigger the respective set method of the

*Use Case:* A provider of sensor data notifies the consumers that the current update rate

has changed.

which provides the field.

providing application.

which provides the field.

update rate.

–

c*[\(RS\\_Main\\_01002,](#page-36-2) [RS\\_Main\\_00060\)](#page-34-1)*

**application which provides the field** d

application.

update rate.

<span id="page-26-0"></span>**4.2.3 Raw Data Streaming Communication**

–

c*[\(RS\\_Main\\_01002,](#page-36-2) [RS\\_Main\\_00060\)](#page-34-1)*

–

c*[\(RS\\_Main\\_01002,](#page-36-2) [RS\\_Main\\_00060\)](#page-34-1)*

**application which provides the field** d

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Type:* valid

*Dependencies:* –

*Type:* valid

*Dependencies:* –

*Description:* The Communication Management shall provide an API to support reading and writing raw data streams that has no datatype information. *Rationale:* A separate API is needed, since using SOME/IP services for raw data streams

*Use Case:* Exchanging binary data between an ECU running adaptive applications and

<span id="page-27-0"></span>**[RS\_CM\_00411] Application developers shall be able to send and receive raw**

*Rationale:* The application API for Raw Data Streams shall be static. The network protocol

*Use Case:* Sensors using different network protocols can be changed without updating the

<span id="page-27-1"></span>**[RS\_CM\_00412] The Communication Management shall provide TCP/IP Sockets**

*Description:* The Communication Management shall provide TCP/IP Sockets as network

*Use Case:* Exchanging binary data between an ECU running adaptive applications and

28 of 39 Document ID 716: AUTOSAR\_RS\_CommunicationManagement

*Rationale:* Sockets is the most common transport mechanism used for ethernet

and configuration shall only be handled in the deployment information.

**binary data streams independent of the underlying network protocol** d

*Description:* Application developers shall be able to send and receive raw binary data streams independent of the underlying network protocol

requires typed data and serialization, which introduces unnecessary overhead.

*Type:* valid

*Dependencies:* –

*Type:* valid

*Dependencies:* –

c*[\(RS\\_Main\\_00140\)](#page-35-0)*

*Type:* valid

*Dependencies:* –

c*[\(RS\\_Main\\_00280\)](#page-36-4)*

*Supporting Material:*

*Supporting Material:*

*Supporting Material:*

sensors in a car.

application code.

**as network protocol for Raw Data Streams** d

communication

sensors in a car

–

protocol for Raw Data Streams

–

c*[\(RS\\_Main\\_00140,](#page-35-0) [RS\\_Main\\_00060\)](#page-34-1)*

–

<span id="page-28-0"></span>**4.2.4 Communication Group**

*Type:* draft

*Dependencies:* –

*Type:* draft

*Dependencies:* –

*Use Case:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

<span id="page-28-3"></span>**[RS\_CM\_00600]**{DRAFT} **Creation of CommunicationGroups** d

CommunicationGroups.

c*[\(RS\\_Main\\_00140,](#page-35-0) [RS\\_Main\\_00060,](#page-34-1) [RS\\_Main\\_00460\)](#page-36-5)*

members replied.

c*[\(RS\\_Main\\_00140,](#page-35-0) [RS\\_Main\\_00060,](#page-34-1) [RS\\_Main\\_00460\)](#page-36-5)*

<span id="page-28-2"></span>**4.2.5.1 Communication between applications**

<span id="page-28-4"></span>**[RS\_CM\_00601]**{DRAFT} **Provide origin of information** d

tracked.

–

–

<span id="page-28-1"></span>**4.2.5 RESTful Communication**

Processes that works together.

*Description:* CommunicationManagement shall support creation of preconfigured

*Rationale:* CommunicationGroups enable easy exchange of information between group of

*Description:* CommunicationManagement shall support differentiation of origin of messages

*Use Case:* If Processes want to coordinate actions across group, it will need to check if all Processes that should perform an action replayed to re-quest.

<span id="page-28-5"></span>**[RS\_CM\_00300]**{DRAFT} **The Communication Management shall provide a framework to support the RESTful communication paradigm introduced by [\[4\]](#page-38-4).** d

29 of 39 Document ID 716: AUTOSAR\_RS\_CommunicationManagement

Dedicated group members should be able to know from whom message arrived. Without this information it will not be possible to check if all group

exchanged inside a CommunicationGroup.

State Management can create CommunicationGroup to synchronize efforts that are needed when system switch from one power mode to another. Requests from State Management can be send to all participants and responses could be

The Communication Management shall provide a framework to support RESTful communication where there is no information about clients tracked by

RESTful communication is stateless by it's nature. The server application does not track any state of its clients. To get a detailed introduction of the RESTful

This abstraction is needed to ensure portability of the adaptive applications. For example, the same RESTful adaptive application can be used with HTTP/1.1 or

*Type:* draft

*Dependencies:* –

*Type:* draft

*Dependencies:* –

*Type:* draft

*Dependencies:* –

the server.

–

c*[\(RS\\_Main\\_00140,](#page-35-0) [RS\\_Main\\_01003\)](#page-37-1)*

communication paradigm see [\[4\]](#page-38-4).

**straction of network protocols for RESTful services.** d

*Use Case:* Portability of adaptive applications.

**according to RFC3986 [\[5\]](#page-38-5) to identify data.** d

syntax of RFC3986 [\[5\]](#page-38-5)

some database records.

*Use Case:* Identify RESTful service resources.

–

c*[\(RS\\_Main\\_00060,](#page-34-1) [RS\\_Main\\_00140\)](#page-35-0)*

–

c*[\(RS\\_Main\\_00140,](#page-35-0) [RS\\_Main\\_00505\)](#page-36-6)*

protocols for RESTful services.

*Use Case:* Exchange data in a data-oriented way between adaptive applications.

<span id="page-29-1"></span>**[RS\_CM\_00301]**{DRAFT} **The Communication Management shall provide an ab-**

*Description:* The Communication Management shall provide an abstraction of network

a IPC binding without changing any application code.

<span id="page-29-0"></span>**[RS\_CM\_00304]**{DRAFT} **The Communication Management shall support URIs**

*Description:* An (relative) URI shall act as a global identifier to data. The URI shall use the

<span id="page-29-2"></span>**[RS\_CM\_00309]**{DRAFT} **The Communication Management shall provide a way**

30 of 39 Document ID 716: AUTOSAR\_RS\_CommunicationManagement

**to match requests to corresponding server handlers and vice versa.** d

Individual resources are identified in requests using URIs as resource identifiers. The resources themselves are conceptually separate from the representations that are returned to the client. For example, the server does not send its database, but rather, some HTML, XML or JSON that represents

*Description:*

*Rationale:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

For each client request there may be an own function on server side which handles the request. The client side shall be able to match the response to the

For each client request there may be an own function on server side which handles the request. The server shall be able to register multiple handler

*Use Case:* Routing of RESTful requests to functions implemented by an RESTful adaptive

<span id="page-30-1"></span>**[RS\_CM\_00310]**{DRAFT} **The Communication Management shall provide an in-**

*Use Case:* Routing of RESTful requests to functions implemented by an RESTful adaptive

<span id="page-30-2"></span>**[RS\_CM\_00311]**{DRAFT} **The Communication Management shall provide type**

*Rationale:* Standard C++ components may be critical in terms of resource control and safety. Therefore an abstraction shall be present.

<span id="page-30-3"></span>**[RS\_CM\_00302]**{DRAFT} **The Communication Management shall provide the means to offer RESTful services via multiple network protocols simultaneously.**

31 of 39 Document ID 716: AUTOSAR\_RS\_CommunicationManagement

*Type:* draft

*Rationale:* – *Dependencies:* –

c*[\(RS\\_Main\\_00140\)](#page-35-0)*

*Type:* draft

*Rationale:* – *Dependencies:* –

*Type:* draft

*Dependencies:* – *Use Case:* –

previously send request.

application.

–

**terface to install request handlers.** d

functions.

application.

**aliases for abstraction of standard C++ components.** d

–

c*[\(RS\\_Main\\_00060,](#page-34-1) [RS\\_Main\\_00140\)](#page-35-0)*

–

c*[\(RS\\_Main\\_00060,](#page-34-1) [RS\\_Main\\_00140\)](#page-35-0)*

<span id="page-30-0"></span>**4.2.5.2 Network binding**

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

d

*Description:* The Communication Management shall provide the means to offer RESTful services via multiple network protocols simultaneously. *Rationale:* An adaptive server application can offer it's RESTful service over multiple network bindings at the same time (e.g. IPC and HTTP/1.1).

*Use Case:* Use different network bindings for the same adaptive server application at the

<span id="page-31-2"></span>**[RS\_CM\_00314]**{DRAFT} **The Communication Management shall provide Web-**

*Description:* The event-based communication between RESTful services shall be realized with the Websocket protocol. See RFC 6455 [\[6\]](#page-38-6) for details.

*Use Case:* Transport RESTful events between adaptive applications located on different

<span id="page-31-0"></span>**[RS\_CM\_00312]**{DRAFT} **The Communication Management shall provide**

*Description:* The communication between RESTful services shall be realized with the HTTP/1.1 protocol. See RFC 2616 [\[7\]](#page-38-7) for details.

*Use Case:* Transport RESTful requests and replies between adaptive applications located

<span id="page-31-1"></span>**[RS\_CM\_00313]**{DRAFT} **The Communication Management shall provide a JSON-based serialization for the payload of RESTful requests and responses.**

32 of 39 Document ID 716: AUTOSAR\_RS\_CommunicationManagement

*Type:* draft

*Dependencies:* –

*Type:* draft

*Rationale:* – *Dependencies:* –

*Type:* draft

*Dependencies:* –

c*[\(RS\\_Main\\_00505\)](#page-36-6)*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

d

*Supporting Material:*

same time.

**sockets to establish event communication.** d

machines.

**HTTP/1.1 to transport RESTful requests and responses.** d

on different machines.

–

c*[\(RS\\_Main\\_00505,](#page-36-6) [RS\\_Main\\_01007\)](#page-37-2)*

–

–

c*[\(RS\\_Main\\_00140,](#page-35-0) [RS\\_Main\\_00505\)](#page-36-6)*

*Description:* The RESTful communication shall use JSON to de/serialize the payload. See

<span id="page-32-1"></span>**[RS\_CM\_00305]**{DRAFT} **The Communication Management shall represent data**

*Description:* All data shall be represented to the adaptive application as an Object in an

*Rationale:* The Object Graph represents the data in a tree-like structure which can be traversed and manipulated by RESTful adaptive applications.

<span id="page-32-2"></span>**[RS\_CM\_00306]**{DRAFT} **The Communication Management shall provide an Ob-**

<span id="page-32-3"></span>**[RS\_CM\_00307]**{DRAFT} **The Communication Management shall provide an Ob-**

33 of 39 Document ID 716: AUTOSAR\_RS\_CommunicationManagement

*Use Case:* Abstraction of the used payload format (e.g. JSON or XML).

**ject Graph which is independent of the used serialization format.** d

*Use Case:* Abstraction of the used payload format (e.g. JSON or XML).

*Description:* The Object Graph shall be independent of the used serialization format. *Rationale:* The Object Graph shall be able to represent any tree-like data structure.

*Use Case:* Transfer RESTful data payload between adaptive applications.

RFC 7159 [\[8\]](#page-38-8) for details.

tree-like Object Graph

*Type:* draft

*Rationale:* – *Dependencies:* –

–

c*[\(RS\\_Main\\_00505,](#page-36-6) [RS\\_Main\\_01007\)](#page-37-2)*

–

c*[\(RS\\_Main\\_00140,](#page-35-0) [RS\\_Main\\_01003\)](#page-37-1)*

–

**ject Graph where each Object is strongly typed.** d

<span id="page-32-0"></span>**4.2.5.3 Data representation**

**as an tree of objects.** d

*Type:* draft

*Dependencies:* –

*Type:* draft

*Dependencies:* –

c*[\(RS\\_Main\\_00140\)](#page-35-0)*

*Supporting Material:*

*Supporting Material:*

*Supporting Material:*

*Type:* draft

*Type:* draft

*Rationale:* – *Dependencies:* –

*Supporting Material:*

–

c*[\(RS\\_Main\\_00140,](#page-35-0) [RS\\_Main\\_01003\)](#page-37-1)*

–

**ods to read and manipulate the Object Graph** d

c*[\(RS\\_Main\\_00060,](#page-34-1) [RS\\_Main\\_00140,](#page-35-0) [RS\\_Main\\_01003\)](#page-37-1)*

<span id="page-33-0"></span>**4.3 Non-Functional Requirements**

There is no non-functional requirement.

*Rationale:* – *Dependencies:* –

*Supporting Material:*

*Description:* Every Object in the Object Graph shall be strongly typed.

*Use Case:* Abstraction of the used payload format (e.g. JSON or XML)

*Description:* The Object Graph shall be modifiable by the applications

*Use Case:* Abstraction of the used payload format (e.g. JSON or XML)

<span id="page-33-1"></span>**[RS\_CM\_00308]**{DRAFT} **The Communication Management shall provide meth-**

34 of 39 Document ID 716: AUTOSAR\_RS\_CommunicationManagement

The following table references the AUTOSAR main requirements specified in [\[9\]](#page-38-9) and

No description [\[RS\\_CM\\_00401\]](#page-21-1)

<span id="page-34-3"></span>**Feature Description Satisfied by [RS\_Main\_ 00140]** No description [\[RS\\_CM\\_00501\]](#page-12-0)

interface for communication between Applications

35 of 39 Document ID 716: AUTOSAR\_RS\_CommunicationManagement

<span id="page-34-2"></span>**[RS\_Main\_00010]** AUTOSAR shall support the development of safety

<span id="page-34-1"></span>**[RS\_Main\_00060]** AUTOSAR shall provide a standardized software

related systems

<span id="page-34-0"></span>**5 Requirements Tracing**

links to the fulfillment of these.

<span id="page-34-4"></span>**[RS\_Main\_00010 RS\_SAF\_21601]**

AUTOSAR AP R20-11

[\[RS\\_CM\\_00700\]](#page-16-2) [\[RS\\_CM\\_00701\]](#page-16-3)

[\[RS\\_CM\\_00205\]](#page-11-0) [\[RS\\_CM\\_00223\]](#page-17-0) [\[RS\\_CM\\_00224\]](#page-18-0) [\[RS\\_CM\\_00400\]](#page-20-0) [\[RS\\_CM\\_00402\]](#page-21-0) [\[RS\\_CM\\_00403\]](#page-23-1)

[\[RS\\_CM\\_00404\]](#page-23-2)

[\[RS\\_CM\\_00001\]](#page-8-4) [\[RS\\_CM\\_00002\]](#page-9-0) [\[RS\\_CM\\_00003\]](#page-9-1) [\[RS\\_CM\\_00101\]](#page-13-1) [\[RS\\_CM\\_00102\]](#page-14-0) [\[RS\\_CM\\_00103\]](#page-14-1) [\[RS\\_CM\\_00104\]](#page-14-2) [\[RS\\_CM\\_00105\]](#page-15-0) [\[RS\\_CM\\_00106\]](#page-15-1) [\[RS\\_CM\\_00107\]](#page-15-2) [\[RS\\_CM\\_00108\]](#page-13-2) [\[RS\\_CM\\_00201\]](#page-16-4) [\[RS\\_CM\\_00202\]](#page-17-1) [\[RS\\_CM\\_00203\]](#page-18-1) [\[RS\\_CM\\_00206\]](#page-18-2) [\[RS\\_CM\\_00211\]](#page-19-1) [\[RS\\_CM\\_00212\]](#page-19-2) [\[RS\\_CM\\_00213\]](#page-20-1) [\[RS\\_CM\\_00214\]](#page-22-0) [\[RS\\_CM\\_00215\]](#page-22-1) [\[RS\\_CM\\_00216\]](#page-23-3) [\[RS\\_CM\\_00217\]](#page-24-0) [\[RS\\_CM\\_00218\]](#page-25-0) [\[RS\\_CM\\_00219\]](#page-25-1)

<span id="page-35-0"></span>**[RS\_Main\_00140]** AUTOSAR shall provide network independent

communication mechanisms for applications

36 of 39 Document ID 716: AUTOSAR\_RS\_CommunicationManagement

AUTOSAR AP R20-11

[\[RS\\_CM\\_00220\]](#page-26-1) [\[RS\\_CM\\_00221\]](#page-26-2) [\[RS\\_CM\\_00223\]](#page-17-0) [\[RS\\_CM\\_00224\]](#page-18-0) [\[RS\\_CM\\_00225\]](#page-21-2) [\[RS\\_CM\\_00226\]](#page-25-2) [\[RS\\_CM\\_00227\]](#page-24-1) [\[RS\\_CM\\_00304\]](#page-29-0) [\[RS\\_CM\\_00308\]](#page-33-1) [\[RS\\_CM\\_00310\]](#page-30-1) [\[RS\\_CM\\_00311\]](#page-30-2) [\[RS\\_CM\\_00400\]](#page-20-0) [\[RS\\_CM\\_00401\]](#page-21-1) [\[RS\\_CM\\_00402\]](#page-21-0) [\[RS\\_CM\\_00403\]](#page-23-1) [\[RS\\_CM\\_00404\]](#page-23-2) [\[RS\\_CM\\_00410\]](#page-26-3) [\[RS\\_CM\\_00499\]](#page-12-1) [\[RS\\_CM\\_00500\]](#page-12-2) [\[RS\\_CM\\_00501\]](#page-12-0) [\[RS\\_CM\\_00600\]](#page-28-3) [\[RS\\_CM\\_00601\]](#page-28-4) [\[RS\\_CM\\_00700\]](#page-16-2) [\[RS\\_CM\\_00701\]](#page-16-3)

[\[RS\\_CM\\_00101\]](#page-13-1) [\[RS\\_CM\\_00102\]](#page-14-0) [\[RS\\_CM\\_00103\]](#page-14-1) [\[RS\\_CM\\_00104\]](#page-14-2) [\[RS\\_CM\\_00105\]](#page-15-0) [\[RS\\_CM\\_00106\]](#page-15-1) [\[RS\\_CM\\_00107\]](#page-15-2) [\[RS\\_CM\\_00108\]](#page-13-2) [\[RS\\_CM\\_00200\]](#page-10-2) [\[RS\\_CM\\_00201\]](#page-16-4) [\[RS\\_CM\\_00204\]](#page-11-1) [\[RS\\_CM\\_00211\]](#page-19-1) [\[RS\\_CM\\_00212\]](#page-19-2) [\[RS\\_CM\\_00213\]](#page-20-1) [\[RS\\_CM\\_00223\]](#page-17-0) [\[RS\\_CM\\_00225\]](#page-21-2) [\[RS\\_CM\\_00300\]](#page-28-5) [\[RS\\_CM\\_00301\]](#page-29-1) [\[RS\\_CM\\_00302\]](#page-30-3) [\[RS\\_CM\\_00304\]](#page-29-0) [\[RS\\_CM\\_00305\]](#page-32-1) [\[RS\\_CM\\_00306\]](#page-32-2) [\[RS\\_CM\\_00307\]](#page-32-3) [\[RS\\_CM\\_00308\]](#page-33-1)

No description [\[RS\\_CM\\_00400\]](#page-20-0)

<span id="page-36-4"></span>**[RS\_Main\_00280]** AUTOSAR shall support standardized automotive communication protocols

<span id="page-36-5"></span>**[RS\_Main\_00460]** AUTOSAR shall standardize methods to organize

<span id="page-36-0"></span>**[RS\_Main\_00652]** AUTOSAR shall support the translation between

<span id="page-36-2"></span>**[RS\_Main\_01002]** AUTOSAR shall support service-oriented communication

System level

mode management on Application, ECU and

<span id="page-36-6"></span>**[RS\_Main\_00505]** No description [\[RS\\_CM\\_00301\]](#page-29-1)

signal-based and service-oriented communication

37 of 39 Document ID 716: AUTOSAR\_RS\_CommunicationManagement

<span id="page-36-1"></span>**[RS\_Main\_01001]** AUTOSAR shall support intra ECU communication [\[RS\\_CM\\_00204\]](#page-11-1)

<span id="page-36-3"></span>**[RS\_Main\_00140 RS\_SAF\_21601]**

AUTOSAR AP R20-11

[\[RS\\_CM\\_00309\]](#page-29-2) [\[RS\\_CM\\_00310\]](#page-30-1) [\[RS\\_CM\\_00311\]](#page-30-2) [\[RS\\_CM\\_00315\]](#page-11-2) [\[RS\\_CM\\_00410\]](#page-26-3) [\[RS\\_CM\\_00411\]](#page-27-0) [\[RS\\_CM\\_00499\]](#page-12-1) [\[RS\\_CM\\_00500\]](#page-12-2) [\[RS\\_CM\\_00600\]](#page-28-3) [\[RS\\_CM\\_00601\]](#page-28-4)

[\[RS\\_CM\\_00403\]](#page-23-1)

[\[RS\\_CM\\_00412\]](#page-27-1)

[\[RS\\_CM\\_00600\]](#page-28-3) [\[RS\\_CM\\_00601\]](#page-28-4)

[\[RS\\_CM\\_00302\]](#page-30-3) [\[RS\\_CM\\_00312\]](#page-31-0) [\[RS\\_CM\\_00313\]](#page-31-1) [\[RS\\_CM\\_00314\]](#page-31-2)

[\[RS\\_CM\\_00004\]](#page-10-3)

[\[RS\\_CM\\_00101\]](#page-13-1) [\[RS\\_CM\\_00102\]](#page-14-0) [\[RS\\_CM\\_00103\]](#page-14-1) [\[RS\\_CM\\_00104\]](#page-14-2) [\[RS\\_CM\\_00105\]](#page-15-0) [\[RS\\_CM\\_00106\]](#page-15-1) [\[RS\\_CM\\_00107\]](#page-15-2) [\[RS\\_CM\\_00108\]](#page-13-2) [\[RS\\_CM\\_00201\]](#page-16-4) [\[RS\\_CM\\_00202\]](#page-17-1) [\[RS\\_CM\\_00203\]](#page-18-1) [\[RS\\_CM\\_00205\]](#page-11-0) [\[RS\\_CM\\_00206\]](#page-18-2) [\[RS\\_CM\\_00211\]](#page-19-1) [\[RS\\_CM\\_00212\]](#page-19-2) [\[RS\\_CM\\_00213\]](#page-20-1) [\[RS\\_CM\\_00214\]](#page-22-0) [\[RS\\_CM\\_00215\]](#page-22-1) [\[RS\\_CM\\_00216\]](#page-23-3) [\[RS\\_CM\\_00217\]](#page-24-0) [\[RS\\_CM\\_00218\]](#page-25-0) [\[RS\\_CM\\_00219\]](#page-25-1) [\[RS\\_CM\\_00220\]](#page-26-1) [\[RS\\_CM\\_00221\]](#page-26-2)

<span id="page-37-1"></span>**[RS\_Main\_01003]** AUTOSAR shall support data-oriented communication

<span id="page-37-2"></span>**[RS\_Main\_01007]** AUTOSAR communication shall assure quality of service on communication

> mechanisms for detection of errors during the exchange of information among software

ISO standard (ISO 26262:6-2018 D.2.4).

components, by considering all faults listed in the

38 of 39 Document ID 716: AUTOSAR\_RS\_CommunicationManagement

<span id="page-37-0"></span>**[RS\_SAF\_21601]** Communication Management shall provide

AUTOSAR AP R20-11

[\[RS\\_CM\\_00223\]](#page-17-0) [\[RS\\_CM\\_00224\]](#page-18-0) [\[RS\\_CM\\_00225\]](#page-21-2) [\[RS\\_CM\\_00226\]](#page-25-2) [\[RS\\_CM\\_00227\]](#page-24-1) [\[RS\\_CM\\_00400\]](#page-20-0) [\[RS\\_CM\\_00401\]](#page-21-1) [\[RS\\_CM\\_00402\]](#page-21-0) [\[RS\\_CM\\_00403\]](#page-23-1) [\[RS\\_CM\\_00404\]](#page-23-2) [\[RS\\_CM\\_00499\]](#page-12-1) [\[RS\\_CM\\_00500\]](#page-12-2) [\[RS\\_CM\\_00501\]](#page-12-0) [\[RS\\_CM\\_00700\]](#page-16-2) [\[RS\\_CM\\_00701\]](#page-16-3)

[\[RS\\_CM\\_00300\]](#page-28-5) [\[RS\\_CM\\_00305\]](#page-32-1) [\[RS\\_CM\\_00307\]](#page-32-3) [\[RS\\_CM\\_00308\]](#page-33-1)

[\[RS\\_CM\\_00313\]](#page-31-1) [\[RS\\_CM\\_00314\]](#page-31-2)

[\[RS\\_CM\\_00223\]](#page-17-0) [\[RS\\_CM\\_00224\]](#page-18-0)

<span id="page-38-0"></span>**6 References**

<span id="page-38-2"></span>[2] Glossary

tures

<span id="page-38-1"></span>[1] Standardization Template

AUTOSAR\_TR\_Glossary

<span id="page-38-7"></span>[6] RFC 6455, The WebSocket Protocol

<span id="page-38-3"></span>[3] Requirements on E2E AUTOSAR\_RS\_E2E

[9] Main Requirements

AUTOSAR\_RS\_Main

AUTOSAR\_TPS\_StandardizationTemplate

<span id="page-38-4"></span>[4] REST: Architectural Styles and the Design of Network-based Software Architec-

<span id="page-38-9"></span>[8] RFC 7159, The JavaScript Object Notation (JSON) Data Interchange Format

39 of 39 Document ID 716: AUTOSAR\_RS\_CommunicationManagement

<span id="page-38-6"></span><span id="page-38-5"></span>[5] RFC 3986, Uniform Resource Identifier (URI): Generic Syntax

<span id="page-38-8"></span>[7] RFC 2616, Hypertext Transfer Protocol – HTTP/1.1