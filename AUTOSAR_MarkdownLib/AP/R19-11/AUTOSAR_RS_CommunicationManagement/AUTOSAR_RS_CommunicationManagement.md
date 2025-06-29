• Added new chapter Requirements

**–** Signal2Service Translation

**–** Changed Document Status from

**–** Service Versioning **–** Raw Data Streaming Communication

Final to published

• Minor changes and bugfixes

• E2E Protection of Methods • REST Network Binding • Minor changes and bugfixes

Document ID 716: AUTOSAR\_RS\_CommunicationManagement

• Automatic Reconnection of Proxies

• Additional E2E support

• No content changes

Guidelines • Introduced

**Document Title** Requirements on Communication Management

**Document Change History**

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

2019-11-28 R19-11

2019-03-29 19-03

2018-10-31 18-10

2018-03-29 18-03

1 of 37

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

— AUTOSAR CONFIDENTIAL —

**Document Identification No** 716

• Introduction of Fields

• Introduction of RESTful

communication

communication • Queuing of events

Initial release

— AUTOSAR CONFIDENTIAL —

Document ID 716: AUTOSAR\_RS\_CommunicationManagement

• Introduction of E2E protected

• Minor changes and bugfixes

2017-10-27 17-10

2017-03-31 17-03

2 of 37

AUTOSAR Release Management

AUTOSAR Release Management

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 716: AUTOSAR\_RS\_CommunicationManagement

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

3 of 37

writing from the publisher.

[1 Scope of document](#page-4-0) 5

[2 Conventions to be used](#page-5-0) 6

[3 Acronyms and abbreviations](#page-7-0) 8

[4 Requirements Specification](#page-8-0) 9

[4.1 Functional overview](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [4.2 Functional Requirements](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [4.2.1 General requirements](#page-8-3) . . . . . . . . . . . . . . . . . . . . . . 9 [4.2.2 Service-oriented communication](#page-10-0) . . . . . . . . . . . . . . . . 11 [4.2.2.1 Communication between applications](#page-10-1) . . . . . . . . 11 [4.2.2.2 Service discovery](#page-13-0) . . . . . . . . . . . . . . . . . . . . 14 [4.2.2.3 Communication](#page-16-0) . . . . . . . . . . . . . . . . . . . . . 17

[4.2.3 Raw Data Streaming Communication](#page-26-0) . . . . . . . . . . . . . 27 [4.2.4 RESTful Communication](#page-28-0) . . . . . . . . . . . . . . . . . . . . 29 [4.2.4.1 Communication between applications](#page-28-1) . . . . . . . . 29 [4.2.4.2 Network binding](#page-30-0) . . . . . . . . . . . . . . . . . . . . 31 [4.2.4.3 Data representation](#page-31-0) . . . . . . . . . . . . . . . . . . 32

[4.3 Non-Functional Requirements](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . 33

[5 Requirements Tracing](#page-33-0) 34

[6 References](#page-36-0) 37

— AUTOSAR CONFIDENTIAL —

Document ID 716: AUTOSAR\_RS\_CommunicationManagement

[4.2.2.3.1 Events](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . 17 [4.2.2.3.2 Methods](#page-19-0) . . . . . . . . . . . . . . . . . . . . . 20 [4.2.2.3.3 Fields](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . 24

[2.1 Requirements Guidelines](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . . . 6 [2.1.1 Requirements quality](#page-5-2) . . . . . . . . . . . . . . . . . . . . . . 6 [2.1.2 Requirements identification](#page-5-3) . . . . . . . . . . . . . . . . . . . 6 [2.1.3 Requirements status](#page-6-0) . . . . . . . . . . . . . . . . . . . . . . . 7

**Table of Contents**

4 of 37

This document specifies requirements on Communication Management of the

— AUTOSAR CONFIDENTIAL —

Document ID 716: AUTOSAR\_RS\_CommunicationManagement

<span id="page-4-0"></span>**1 Scope of document**

AUTOSAR Adaptive Platform.

5 of 37

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceabil-

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

The key words "MUST", "MUST NOT", "REQUIRED", "SHALL", "SHALL NOT", "SHOULD", "SHOULD NOT", "RECOMMENDED", "MAY", and "OPTIONAL" in this

Note that the requirement level of the document in which they are used modifies the

nition is an absolute requirement of the specification due to legal issues.

is an absolute prohibition of the specification due to legal issues.

• MUST: This word, or the adjective "LEGALLY REQUIRED", means that the defi-

• MUST NOT: This phrase, or the phrase "MUST NOT", means that the definition

• SHALL: This phrase, or the adjective "REQUIRED", means that the definition is

• SHALL NOT: This phrase means that the definition is an absolute prohibition of

• SHOULD: This word, or the adjective "RECOMMENDED", means that there may exist valid reasons in particular circumstances to ignore a particular item, but the full implications must be understood and carefully weighed before choosing a

• SHOULD NOT: This phrase, or the phrase "NOT RECOMMENDED", means that there may exist valid reasons in particular circumstances when the particular behavior is acceptable or even useful, but the full implications should be understood and the case carefully weighed before implementing any behavior described with

• MAY: This word, or the adjective "OPTIONAL", means that an item is truly optional. One vendor may choose to include the item because a particular market-

Document ID 716: AUTOSAR\_RS\_CommunicationManagement

— AUTOSAR CONFIDENTIAL —

<span id="page-5-0"></span>**2 Conventions to be used**

<span id="page-5-1"></span>**2.1 Requirements Guidelines**

<span id="page-5-3"></span>**2.1.2 Requirements identification**

document are to be interpreted as follows, based on [\[2\]](#page-36-2).

an absolute requirement of the specification.

<span id="page-5-2"></span>**2.1.1 Requirements quality**

force of these words.

the specification.

different course.

this label.

6 of 37

ity [\[1\]](#page-36-1).

Traceability [\[1\]](#page-36-1).

place requires it or because the vendor feels that it enhances the product while

An implementation, which does not include a particular option, SHALL be prepared to interoperate with another implementation, which does include the option, though perhaps with reduced functionality. In the same vein an implementation, which does include a particular option, SHALL be prepared to interoperate with another implementation, which does not include the option (except, of course, for the feature the option

— AUTOSAR CONFIDENTIAL —

Document ID 716: AUTOSAR\_RS\_CommunicationManagement

another vendor may omit the same item.

provides.)

7 of 37

<span id="page-6-0"></span>**2.1.3 Requirements status**

<span id="page-7-0"></span>**3 Acronyms and abbreviations**

**Terms: Description:**

sary [\[3\]](#page-36-3).

8 of 37

The glossary below includes terms, acronyms and abbreviations relevant to AP\_RS\_CommunicationManagement that are not included in the AUTOSAR Glos-

Fully qualified service ID A fully qualified name of a service used as a system-wide unique

Data ID A unique identifier of an instance of data transmitted. In case of

— AUTOSAR CONFIDENTIAL —

Document ID 716: AUTOSAR\_RS\_CommunicationManagement

identifier, e.g. 'com.someOEM.adas.collisionwarner'.

events, this maps to a specific instance of an event.

<span id="page-8-0"></span>**4 Requirements Specification**

Management.

<span id="page-8-1"></span>**4.1 Functional overview**

• Service discovery

**–** Service registry

vision. They are defined in [\[4\]](#page-36-4).

<span id="page-8-3"></span>**4.2.1 General requirements**

*Type:* draft

9 of 37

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

— AUTOSAR CONFIDENTIAL —

Document ID 716: AUTOSAR\_RS\_CommunicationManagement

• Configuration of middleware for communication aspects (register services)

4

*Rationale:* The application code shall be reusable for different AUTOSAR Adaptive

*Use Case:* The application developers implement their code against the standardized

<span id="page-9-0"></span>**[RS\_CM\_00002]**{DRAFT} **The service header files shall define the namespace for**

*Description:* The service header files shall define the namespace for the respective service

*Use Case:* To avoid conflicts with other applications and other services each service shall

<span id="page-9-1"></span>**[RS\_CM\_00003]**{DRAFT} **The Communication Management shall define how lan-**

*Description:* The Communication Management shall define how language specific data

*Rationale:* The Communication Management shall support different language bindings.

— AUTOSAR CONFIDENTIAL —

Document ID 716: AUTOSAR\_RS\_CommunicationManagement

*Use Case:* The Communication Management supports C++ language binding and therefore has to define the modeled data types in C++.

types, e.g. C++ data types, are derived from modeled data types.

*Rationale:* The application code shall be reusable for different AUTOSAR Adaptive platform implementations and for different vehicle lines.

to uniquely identify each service instance.

**guage specific data types are derived from modeled data types.** d

have its own namespace.

The Communication Management shall provide a standardized header file structure for each service. The application uses the standardized header files which are independent of the underlying actual Communication Management

*Description:*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_Main\\_00060\)](#page-33-1)*

**the respective service.** d

*Type:* draft

*Dependencies:* –

c*[\(RS\\_Main\\_00060\)](#page-33-1)*

*Type:* draft

*Dependencies:* –

<span id="page-9-2"></span>c*[\(RS\\_Main\\_00060\)](#page-33-1)*

*Supporting Material:*

10 of 37

*Supporting Material:*

implementation.

header files.

–

–

–

platform implementations.

**[RS\_CM\_00004]**{DRAFT} **Communication Management shall support the trans-**

signal-based and service-oriented communication in the protocol binding

therefore a translation of these two approaches shall be performed.

<span id="page-10-2"></span>**[RS\_CM\_00200] The Communication Management shall transform Fully Quali-**

*Rationale:* Binary of application shall be unaware of communication protocol specific

— AUTOSAR CONFIDENTIAL —

**fied Service IDs to communication protocol specific Service IDs** d

Fully Qualified Service IDs.

to SOME/IP Service IDs.

see Adaptive Platform Scenarios

Service IDs.

Adaptive Platform restricts communication to Service-oriented communication, the rest of the vehicle however still uses Signal-based communication means -

Data which is produced on a Can ECU is needed at an Adaptive machine in a safe and secure manner. The protocol binding is able to de-serialize and serialize signal-based Can messages and provide the payload to the adaptive

The Communication Management shall transform Fully Qualified Service IDs to communication protocol specific Service IDs. Fully Qualified Service IDs are used within the application code by the developer and need to be defined to enable cooperation of services of different vendors. Communication protocol specific Service IDs may be used within the messages on the network and may be needed if the communication protocol service ID space was not designed for

One platform is used in multiple vehicle lines but the service IDs are different for the platform in the two vehicle lines. Communication Binding still uses Fully Qualified Service IDs. Communication Management transforms Fully Qualified

Document ID 716: AUTOSAR\_RS\_CommunicationManagement

**lation between signal-based and service-oriented communication** d

*Description:* The Communication Management shall support the translation between

*Type:* draft

*Dependencies:* –

application.

–

<span id="page-10-0"></span>**4.2.2 Service-oriented communication**

<span id="page-10-1"></span>**4.2.2.1 Communication between applications**

*Rationale:*

*Use Case:*

*Supporting Material:*

c*[\(RS\\_Main\\_00652\)](#page-35-0)*

*Type:* valid

*Dependencies:* –

<span id="page-10-3"></span>c*[\(RS\\_Main\\_00140\)](#page-34-0)*

*Description:*

*Use Case:*

*Supporting Material:*

11 of 37

**[RS\_CM\_00204] The Communication Management shall map the protocol independent Service Oriented Communication to the configured protocol binding**

*Rationale:* Binary of application shall be unaware of communication protocol specifics.

<span id="page-11-1"></span>**[RS\_CM\_00315]**{DRAFT} **The Communication Management shall support a change of the configured protocol binding without requiring a re-compilation**

dynamic) of the involved adaptive application.

time of the binary of the application.

see Adaptive Platform Scenarios

and in another case it uses local IPC.

The Communication Management shall map the protocol independent Service Oriented Communication to the configured protocol binding and shall execute the protocol accordingly. The application code shall use service oriented communication independently of the actually configured protocol. It is the responsibility of the Communication Management to realize the specific

One application is used in multiple vehicle lines but the used communication protocols are different in the two vehicle lines, e.g. in one case it uses SOME/IP

Since the selection of a particular network protocol binding is an integrator driven deployment decision, any change in the selection of a particular network protocol binding or changes in the various attributes and parameters of a particular network protocol binding shall be possible without requiring a re-compilation of the involved adaptive applications. The required changes to the involved adaptive application shall be limited to a re-linking (either static or

Binary of application shall be unaware of concrete configured protocol binding. Concrete protocol binding shall be configurable/changeable upon deployment

Binary of application shall be usable in various different deployment scenarios (e.g., using SOME/IP protocol binding in one deployment scenario and local

Document ID 716: AUTOSAR\_RS\_CommunicationManagement

IPC-based protocol binding in some other deployment scenario.)

<span id="page-11-0"></span>**[RS\_CM\_00205] The Communication Management shall realize the SOME/IP service discovery protocol, the SOME/IP protocol and the E2E supervision (E2E**

— AUTOSAR CONFIDENTIAL —

**and shall execute the protocol accordingly.** d

protocol.

–

c*[\(RS\\_Main\\_00140,](#page-34-0) [RS\\_Main\\_01001\)](#page-35-1)*

**of the adaptive application** d

*Type:* draft

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

**protocol).** d

12 of 37

*Dependencies:* –

c*[\(RS\\_Main\\_00140\)](#page-34-0)*

*Type:* valid

*Dependencies:* –

*Description:*

*Use Case:*

*Supporting Material:*

The Communication Management shall realize the SOME/IP service discovery protocol, the SOME/IP protocol and the E2E supervision (E2E protocol). The protocols are described in AUTOSAR SOME/IP Service Discovery Protocol specification, AUTOSAR SOME/IP Protocol specification and AUTOSAR E2E Protocol Specification. SOME/IP and E2E protocols shall be realized as independent protocol layers, without dependencies between each other.

Radar, Camera and SensorFusion applications communicate by Ethernet using

SOME/IP protocol. Safety-related applications communicating over a

*Rationale:* SOME/IP and E2E are supported in both AUTOSAR classic and adaptive.

**[RS\_CM\_00499]**{DRAFT} **Service Contract Versioning shall be supported by the**

non-safety-related bus (e.g. Ethernet, CAN).

*Description:* Service Contract Versioning shall be supported by AUTOSAR.

<span id="page-12-0"></span>**[RS\_CM\_00500] Service Contract Version for a Service Interface** d

(scope Service interface and behaviour)

*Rationale:* Service Contract Versioning is an essential feature for SOA systems

*Use Case:* Service catalogue, a system which contains different Service versions

*Description:* The Service Interface shall contain a Service contract version number

*Use Case:* Service catalogue, a system which contains different Service versions

*Rationale:* The versioning number is used to differentiate different Service configurations

**[RS\_CM\_00501] Service Contract Versioning for all Transport Deployment Proto-**

— AUTOSAR CONFIDENTIAL —

Document ID 716: AUTOSAR\_RS\_CommunicationManagement

*Type:* valid

*Dependencies:* –

–

<span id="page-12-2"></span>c*[\(RS\\_Main\\_01002,](#page-35-2) [RS\\_Main\\_00010\)](#page-33-2)*

–

–

c*[\(RS\\_Main\\_00060,](#page-33-1) [RS\\_Main\\_01002,](#page-35-2) [RS\\_Main\\_00140\)](#page-34-0)*

<span id="page-12-1"></span>c*[\(RS\\_Main\\_00060,](#page-33-1) [RS\\_Main\\_01002,](#page-35-2) [RS\\_Main\\_ 00140\)](#page-33-3)*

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

13 of 37

*Description:* The transport deployment protocols shall support Service contract versioning

*Rationale:* To support Service contract from design phase to deployment phase the transport deployment protocols need to support versioning

*Use Case:* Support of service contract versioning inside AUTOSAR Adaptive platform

<span id="page-13-1"></span>**[RS\_CM\_00101] Communication Management shall provide an interface to offer**

a Fully Qualified Service ID for identification purposes.

other applications, which are able to use them.

*Use Case:* Application "A" offers a wall clock service to other applications.

<span id="page-13-2"></span>c*[\(RS\\_Main\\_01002,](#page-35-2) [RS\\_Main\\_00060,](#page-33-1) [RS\\_Main\\_00140\)](#page-34-0)*

other applications at runtime.

*Rationale:* To support communication a mechanism is needed to offer provided services to

**[RS\_CM\_00102] Communication Management shall provide an interface to find**

*Description:* Application developers shall be able to find all service instances provided by

instances and the application can select the right one. 5

— AUTOSAR CONFIDENTIAL —

To establish communication during runtime a mechanism is needed to find provided services based on the type of the service and the concrete service

application. Communication Management finds all available matching service

Document ID 716: AUTOSAR\_RS\_CommunicationManagement

Application "A" searches for a wall clock service provided by another

Application developers shall be able to offer services provided by their

application for usage by other applications. The services shall be offered using

*Type:* valid

*Dependencies:* –

–

<span id="page-13-0"></span>**4.2.2.2 Service discovery**

*Type:* valid

*Dependencies:* –

*Type:* valid

*Dependencies:* –

–

instance.

c*[\(RS\\_Main\\_00060,](#page-33-1) [RS\\_Main\\_01002,](#page-35-2) [RS\\_Main\\_ 00140\)](#page-33-3)*

*Supporting Material:*

**services** d

*Description:*

*Supporting Material:*

**services** d

*Rationale:*

*Use Case:*

14 of 37

4

**[RS\_CM\_00103] Communication Management shall provide an interface to sub-**

*Description:* Application developers shall be able to subscribe to one specific event inside of

*Rationale:* After finding instances of a service type, it shall be possible to subscribe to

*Use Case:* Application "A" subscribes to the power on event of the application controlling

**[RS\_CM\_00104] Communication Management shall provide an interface to stop**

*Description:* Application developers shall be able to stop an active subscription to an event

*Rationale:* After subscribing to an event of a specific service instance, it shall be possible

*Use Case:* Application "A" stops the subscription to the power on event and receives no

**[RS\_CM\_00106] Communication Management shall provide a means to monitor**

5

— AUTOSAR CONFIDENTIAL —

*Rationale:* It shall be possible to monitor/query the actual state of a subscription.

Application developers shall be able to query the current state of a subscription to an event of a service instance by the application or to get a notification about

Document ID 716: AUTOSAR\_RS\_CommunicationManagement

the change of the current state of a subscription to an event of a service

of a service instance by the application.

to stop the subscription later on.

**scribe to a specific event provided by an instance of a certain service** d

*Supporting Material:*

*Type:* valid

*Dependencies:* –

*Type:* valid

*Dependencies:* –

*Type:* valid

*Supporting Material:*

*Description:*

15 of 37

*Supporting Material:*

–

<span id="page-14-0"></span>c*[\(RS\\_Main\\_01002,](#page-35-2) [RS\\_Main\\_00060,](#page-33-1) [RS\\_Main\\_00140\)](#page-34-0)*

one selected service instance.

the ignition lock.

<span id="page-14-1"></span>c*[\(RS\\_Main\\_01002,](#page-35-2) [RS\\_Main\\_00060,](#page-33-1) [RS\\_Main\\_00140\)](#page-34-0)*

**the subscription to an event of a service instance** d

longer such events.

<span id="page-14-2"></span>c*[\(RS\\_Main\\_01002,](#page-35-2) [RS\\_Main\\_00060,](#page-33-1) [RS\\_Main\\_00140\)](#page-34-0)*

–

–

**the state of the subscription to an event** d

instance.

certain events of a specific instance.

4

<span id="page-15-2"></span>**[RS\_CM\_00107] Communication Management shall provide a means to automat-**

*Rationale:* It shall be possible to use a proxy instance independably of wether a server

*Use Case:* Save the client application from the effort of keeping track of subscription state and resubscribing in case of restarts on server side

<span id="page-15-1"></span>**[RS\_CM\_00105] Communication Management shall provide an interface to stop**

*Description:* Application developers shall be able to stop the offering services which the

*Rationale:* After the offering of a service, it shall be possible to stop the offering of the

<span id="page-15-0"></span>**[RS\_CM\_00700]**{DRAFT} **The Service Discovery shall evaluate the service ver-**

— AUTOSAR CONFIDENTIAL —

Document ID 716: AUTOSAR\_RS\_CommunicationManagement

Communication Management shall automatically update the proxy instance of a service in a way that clients do not have to renew/reinstanciate their proxy instances. The reconnection has to fulfill all the requirements for the initial

instance has been restarted and/or the handle of the proxy instance changes.

**ically update a proxy instance in case of restart of the offered service** d

*Use Case:* An Application wants to keep track of the subscription state to the power on

event and get notified if it changes.

c*[\(RS\\_Main\\_01002,](#page-35-2) [RS\\_Main\\_00060,](#page-33-1) [RS\\_Main\\_00140\)](#page-34-0)*

connection attempt.

c*[\(RS\\_Main\\_01002,](#page-35-2) [RS\\_Main\\_00060,](#page-33-1) [RS\\_Main\\_00140\)](#page-34-0)*

service later on.

application started to offer before.

*Use Case:* Application "A" stops offering the wall clock service.

c*[\(RS\\_Main\\_01002,](#page-35-2) [RS\\_Main\\_00060,](#page-33-1) [RS\\_Main\\_00140\)](#page-34-0)*

**sion compatibility for service connection** d

*Dependencies:* –

*Type:* valid

*Dependencies:* –

**offering services** d

*Type:* valid

*Dependencies:* –

*Supporting Material:*

16 of 37

–

–

–

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:* The Service Discovery shall evaluate the Service version compatibility for the

*Rationale:* Only Service versions of providers and clients which are compatible can be

*Use Case:* Support of service contract versioning inside AUTOSAR Adaptiven platform

*Description:* A Service client instance can specify provider Service version which shall not

<span id="page-16-4"></span>**[RS\_CM\_00201] Communication Management shall provide an API to send**

*Description:* Application developers shall be able to provide data in form of events to other

*Rationale:* After offering a service, it shall be possible to send events of the respective

*Use Case:* Application "A" sends the power on event upon turning the key in the ignition

<span id="page-16-3"></span>**[RS\_CM\_00223]**{DRAFT} **Communication Management shall protect the trans-**

— AUTOSAR CONFIDENTIAL —

Document ID 716: AUTOSAR\_RS\_CommunicationManagement

service to all subscribed applications.

**mission of data using E2E protocol, hidden behind the event API.** d

*Rationale:* This feature enables last minute changes to "block" provider versions.

*Type:* draft

*Dependencies:* –

*Type:* valid

*Dependencies:* –

<span id="page-16-0"></span>**4.2.2.3 Communication**

*Type:* valid

*Dependencies:* –

*Supporting Material:*

17 of 37

**events to other applications** d

applications.

c*[\(RS\\_Main\\_01002,](#page-35-2) [RS\\_Main\\_00060,](#page-33-1) [RS\\_Main\\_00140\)](#page-34-0)*

lock.

–

<span id="page-16-1"></span>**4.2.2.3.1 Events**

*Supporting Material:*

*Supporting Material:*

service connection

c*[\(RS\\_Main\\_00060,](#page-33-1) [RS\\_Main\\_01002,](#page-35-2) [RS\\_Main\\_ 00140\)](#page-33-3)*

be used for connection.

*Use Case:* Last minute changes/patches on OEM site

c*[\(RS\\_Main\\_00060,](#page-33-1) [RS\\_Main\\_01002,](#page-35-2) [RS\\_Main\\_ 00140\)](#page-33-3)*

<span id="page-16-2"></span>**[RS\_CM\_00701] Service Versioning Blacklist** d

connected.

–

–

*Description:* Application developers shall be able to have an E2E-protected event-based

application which failure modes are to be detected.

c*[\(RS\\_Main\\_01002,](#page-35-2) [RS\\_Main\\_00060,](#page-33-1) [RS\\_Main\\_00140,](#page-34-0) [RS\\_Main\\_00010\)](#page-33-2)*

It shall be ensured that communication failure modes introduced by the

communication bus (on the E2E-protected serialized data) which are detectable by the E2E protocol are detected by Communication Management.Note: It depends on the used communication type (periodic/ non-periodic) and the

Application "A" receives an E2E-protected speed (as a part of an event). In case of a corruption or a loss, this is detected by a periodic polling by application and by E2E checks (CRC and a stuck-at counter), reported by Communication Management by E2E result. As a result, the application could

enforce the safe state of its function, e.g. refusing to open tail gate.

<span id="page-17-0"></span>**[RS\_CM\_00202] Communication Management shall provide an API to the appli-**

*Description:* Application developers shall be able to query whether a certain event has been

*Rationale:* After subscribing to an event of a specific service instance, it shall be possible

<span id="page-17-1"></span>**[RS\_CM\_00203] Communication Management shall trigger the application on re-**

5

— AUTOSAR CONFIDENTIAL —

*Use Case:* Application "A" polls for the receiving of the power on event and is able to

access the corresponding data.

data upon request.

through triggering of a processing function.

received from another application and read that data at the same time.

to receive events send by the server and access them in a polling-based style.

Application developers shall be able to let the platform trigger the application when a new event has been received from another application. The platform shall not deliver the data directly, but instead provide a mechanism to read the

After subscribing to an event of a specific service instance, it shall be possible to receive events send by the server and access them in a event-based style

Document ID 716: AUTOSAR\_RS\_CommunicationManagement

communication, regardless of the bus used.

*Type:* draft

*Dependencies:* –

[\[4\]](#page-36-4)

**cation to poll received events** d

–

c*[\(RS\\_Main\\_01002,](#page-35-2) [RS\\_Main\\_00060\)](#page-33-1)*

*Type:* valid

*Dependencies:* –

**ception of an event** d

*Type:* valid

*Supporting Material:*

*Description:*

*Rationale:*

18 of 37

*Rationale:*

*Use Case:*

*Supporting Material:*

4

<span id="page-18-1"></span>**[RS\_CM\_00206]**{DRAFT} **Communication Management shall queue received**

*Description:* Communication Management shall queue received events with configurable

*Rationale:* The application wants to ensure that it receives the last n events, n being the

*Use Case:* An application polls received events and wants to get the last n events received

<span id="page-18-0"></span>**[RS\_CM\_00224]**{DRAFT} **Communication Management shall provide the E2E information to the application that polls received events and to the application that**

for safety-related and non-safety-related data.

*Use Case:* Application "A" polls gets invalid E2E check result and as a result it switches to

— AUTOSAR CONFIDENTIAL —

Communication Management shall provide the E2E information to the

application that polls received events and to the application that is triggered on reception of an event. This interface shall be cleanly encapsulated in the interface, so that the API usage is identical only with the exception of the E2E

In case of reception of invalid E2E check result, the application shall be able to perform an appropriate error handling. The access to the event data is identical

The provided E2E information shall be, for each event in the queue: E2E status, E2E state, and the sample. Note that in case applications are triggered, there may be a need of an application-level detection of timeouts. This is because in case of delay or loss, the event will not arrive and E2E check will not

Document ID 716: AUTOSAR\_RS\_CommunicationManagement

*Use Case:* Application "A" gets triggered whenever receiving the power on event and is

able to access the corresponding data.

queue length and policy.

since the last polling.

queue length.

*Dependencies:* –

*Type:* draft

*Dependencies:* –

*Type:* draft

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

19 of 37

*Dependencies:* –

–

c*[\(RS\\_Main\\_01002,](#page-35-2) [RS\\_Main\\_00060\)](#page-33-1)*

–

c*[\(RS\\_Main\\_01002,](#page-35-2) [RS\\_Main\\_00060\)](#page-33-1)*

**is triggered on reception of an event.** d

information.

a safe state.

be performed.

c*[\(RS\\_Main\\_01002,](#page-35-2) [RS\\_Main\\_00060,](#page-33-1) [RS\\_Main\\_00010\)](#page-33-2)*

*Supporting Material:*

**events** d

<span id="page-19-1"></span>**[RS\_CM\_00211] Communication Management shall provide an interface to pro-**

*Description:* Application developers shall be able to provide methods which can be called by

*Rationale:* After offering a service, it shall be possible for other applications to call methods of the service and get the respective result.

*Use Case:* Application "A" calls the "getCurrentTime" method of the wall clock service

<span id="page-19-2"></span>**[RS\_CM\_00212] Communication Management shall provide an interface to call**

<span id="page-19-3"></span>**[RS\_CM\_00213] Communication Management shall provide an interface to call**

5

— AUTOSAR CONFIDENTIAL —

Application developers shall be able to synchronously call methods provided by other applications. It is required that the result is available when the method call

After finding a service, it shall be possible for an application to call a method of the service as a synchronous service call: the calling application wants to wait

for the completion of the service method execution and have the result

Application "A" calls the "getCurrentTime" method of the wall clock service provided by application "B" and wants to stop processing until the result has

Application developers shall be able to asynchronously call methods provided by other applications. It is not required that the result is available when the method call returns. Either the calling application checks for the completion of the service method execution by itself or it is notified on the completion.

After finding a service, it shall be possible for an application to call a method of the service as an asynchronous service call: the calling application does not want to wait for the completion of the service method execution and continues

Document ID 716: AUTOSAR\_RS\_CommunicationManagement

<span id="page-19-0"></span>**4.2.2.3.2 Methods**

*Type:* valid

*Dependencies:* –

*Type:* valid

*Dependencies:* –

*Type:* valid

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Description:*

*Rationale:*

20 of 37

**vide methods to other applications** d

other applications.

provided by application "B".

available before continuing.

c*[\(RS\\_Main\\_01002,](#page-35-2) [RS\\_Main\\_00060,](#page-33-1) [RS\\_Main\\_00140\)](#page-34-0)*

**methods of other applications synchronously** d

returns.

been received.

c*[\(RS\\_Main\\_01002,](#page-35-2) [RS\\_Main\\_00060,](#page-33-1) [RS\\_Main\\_00140\)](#page-34-0)*

without the result available.

–

**service methods asynchronously** d

4

<span id="page-20-0"></span>**[RS\_CM\_00400]**{DRAFT} **Communication Management shall protect the trans-**

*Description:* Communication Management shall, transparent to the application, protect the

It shall be ensured that communication failure modes introduced by the

communication bus (on the E2E-protected serialized request or response data) which are detectable by the E2E protocol are detected at the client side by Communication Management. Note: It depends on the used communication type (periodic/ non-periodic) and the application which failure modes are to be

transmission of methods using E2E protocol.

*Use Case:* E2E protected method calls in client-server based communication

c*[\(RS\\_Main\\_01002,](#page-35-2) [RS\\_Main\\_00060,](#page-33-1) [RS\\_Main\\_00010,](#page-33-2) [RS\\_Main\\_00140\)](#page-34-0)*

exception of the E2E information.

invalid E2E data are added to the response data

5

— AUTOSAR CONFIDENTIAL —

non-safety-related data.

<span id="page-20-1"></span>**[RS\_CM\_00401]**{DRAFT} **Communication Management shall provide the E2E information to the application that is triggered to run the called service method.**

> Communication Management shall provide the E2E information to the application that has received the request for the method call. This interface shall be cleanly encapsulated, so that the API usage is identical only with the

In case of reception of invalid E2E check result, the application shall be able to propagate detected E2E failure modes to the response data provided to the client. The access to the request data is identical for safety-related and

Application "B" provides a method and this method is called by application "A" and receives with the request invalid E2E check result and as a result the same

Document ID 716: AUTOSAR\_RS\_CommunicationManagement

the "getCurrentTime" method execution is finished.

Application "A" calls the "getCurrentTime" method of the wall clock service provided by application "B" asynchronously and can do further processing until

*Dependencies:* –

*Type:* draft

*Dependencies:* –

*Type:* draft

–

**mission of methods using E2E protocol.** d

detected.

[\[4\]](#page-36-4)

c*[\(RS\\_Main\\_01002,](#page-35-2) [RS\\_Main\\_00060,](#page-33-1) [RS\\_Main\\_00140\)](#page-34-0)*

*Use Case:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Description:*

*Rationale:*

*Use Case:*

21 of 37

*Dependencies:* –

d

4

<span id="page-21-0"></span>**[RS\_CM\_00402]**{DRAFT} **Communication Management shall support a decision**

Communication Management shall provide the E2E information to the

on the E2E information if the called method will be applied or not.

<span id="page-21-2"></span>**[RS\_CM\_00225]**{DRAFT} **Communication Management shall provide an inter-**

to get any information about the service method execution.

<span id="page-21-1"></span>**[RS\_CM\_00214]**{DRAFT} **Communication Management shall provide an inter-**

— AUTOSAR CONFIDENTIAL —

independently of the method execution within "B".

**face to query the result of an asynchronously called service method** d

service provided by application "B" and will continue its execution

application that has received the request for the method call and decide based

In case of reception of invalid E2E check result, the application shall be able to skip the received method call. Requests which have been corrupted during data transmission are not valid and could result in unintended results. The user

Application "B" provides a method and this method is called by application "A" and receives with the request invalid E2E check result and as a result the called

Application developers shall be able to call fire&forget methods provided by other applications for a "best effort" approach. The application is not expecting any kind of acknowledge or handshake from the provider of the service method. It even accepts, that the call will not even reach the provider of the service

After finding a service, it shall be possible for an application to call a method of the service as an fire&forget service call: the calling application does not want

Application "A" calls the "setCurrentTime" fire&forget method of the wall clock

Document ID 716: AUTOSAR\_RS\_CommunicationManagement

c*[\(RS\\_Main\\_01002,](#page-35-2) [RS\\_Main\\_00060,](#page-33-1) [RS\\_Main\\_00010\)](#page-33-2)*

**for applying the method call based on E2E results.** d

method is not applied

c*[\(RS\\_Main\\_01002,](#page-35-2) [RS\\_Main\\_00060,](#page-33-1) [RS\\_Main\\_00010\)](#page-33-2)*

c*[\(RS\\_Main\\_01002,](#page-35-2) [RS\\_Main\\_00060,](#page-33-1) [RS\\_Main\\_00140\)](#page-34-0)*

–

**face to call fire&forget service methods** d

method.

–

of these results is not aware of this.

The provided E2E information shall be E2E status, E2E state and object data.

*Supporting Material:*

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

22 of 37

*Dependencies:* –

*Type:* draft

*Dependencies:* –

*Type:* draft

Application developers shall be able to retrieve the result of an asynchronously called method. The method to query the result can be called at any time after the called method has returned: if it is called before completion of the service method execution, it returns instantly; if it is called after completion, it returns

Application "A" calls the "getCurrentTime" method of the wall clock service provided by application "B" asynchronously. After "getCurrentTime" method

*Rationale:* After calling a service method asynchronously, the application shall be able to

execution has completed, Application "A" accesses the result.

<span id="page-22-1"></span>**[RS\_CM\_00215] Communication Management shall trigger the application on**

*Description:* Application developers shall be able to let the platform trigger the application

*Rationale:* After asynchronously calling a method of a specific service instance, it shall be

when the result of an asynchronously called method is available.

is called to notify that the result of "getCurrentTime" is available.

<span id="page-22-0"></span>**[RS\_CM\_00403]**{DRAFT} **Communication management shall provide an interface to detect delay of E2E protected service responses at the client side by**

*Rationale:* A delayed response shall be detected and the application can apply a safety

5

— AUTOSAR CONFIDENTIAL —

possible to trigger a processing function on the availability of the method result.

Application "A" calls the "getCurrentTime" method of the wall clock service provided by application "B" asynchronously. After "getCurrentTime" method execution has completed, Application "A" a specific function of Application "A"

Communication management shall provide an interface to detect delayed service responses at the client side by supervision of a predefined response

Document ID 716: AUTOSAR\_RS\_CommunicationManagement

*Type:* draft

*Dependencies:* –

*Type:* valid

*Dependencies:* –

*Type:* draft

*Dependencies:* –

*Use Case:*

*Supporting Material:*

*Description:*

23 of 37

–

c*[\(RS\\_Main\\_01002,](#page-35-2) [RS\\_Main\\_00060\)](#page-33-1)*

–

c*[\(RS\\_Main\\_01002,](#page-35-2) [RS\\_Main\\_00060\)](#page-33-1)*

**supervision of a predefined response deadline.** d

related error reaction.

deadline.

providing the result.

get the result of this service method.

**completion of an asynchronously called service method** d

*Description:*

*Use Case:*

*Supporting Material:*

4

<span id="page-23-1"></span>**[RS\_CM\_00404]**{DRAFT} **Communication Management shall provide the E2E information to the application that is triggered after completion of a called service**

Communication Management shall provide the E2E information to the

state, E2E counter, Data ID, CRC, hash over the deserialized object.

invalid E2E check result and as a result it switches to a safe state.

<span id="page-23-2"></span>**[RS\_CM\_00216]**{DRAFT} **Communication Management shall provide an interface which aggregates methods to receive a notification on a changed field value**

*Rationale:* To access properties held in a central location it is necessary to be able to

identical for safety-related and non-safety-related data.

*Use Case:* Application "A" requests a method call and receives with the response an

stop waiting for a response.

**as well as explicitly getting and setting the field value** d

requirements.

c*[\(RS\\_Main\\_01002,](#page-35-2) [RS\\_Main\\_00060,](#page-33-1) [RS\\_Main\\_00010\)](#page-33-2)*

application that has sent the request for the method call. This interface shall be cleanly encapsulated, so that the API usage is identical only with the exception of the E2E information. The provided E2E information shall be E2E status, E2E

In case of reception of invalid E2E check result, the application shall be able to perform an appropriate error handling. The access to the response data is

Note, there may be a need of an application-level monitoring of a deadline to

The interface shall aggregate the methods to receive a notification that the field value has changed, explicitly get the field value and explicitly set the field value. It shall also be possible to aggregate any non-empty subset of these methods.

query and modify the value as well as get notifications on change of the value.

The consumers of sensor data would like to know the update rate of the sensor

Document ID 716: AUTOSAR\_RS\_CommunicationManagement

data and want to be able to change this value if they have different

5

— AUTOSAR CONFIDENTIAL —

*Use Case:* Client is sending a method call. Client is awaiting the response within 300ms. After reaching the deadline the fault is detected at client side.

c*[\(RS\\_Main\\_01002,](#page-35-2) [RS\\_Main\\_00060,](#page-33-1) [RS\\_Main\\_00010,](#page-33-2) [RS\\_Main\\_00140\)](#page-34-0)*

*Supporting Material:*

**method.** d

*Description:*

*Rationale:*

*Supporting Material:*

<span id="page-23-0"></span>**4.2.2.3.3 Fields**

*Type:* draft

*Dependencies:* –

*Description:*

*Use Case:*

24 of 37

*Dependencies:* –

*Type:* draft

–

4

<span id="page-24-2"></span>**[RS\_CM\_00227]**{DRAFT} **Communication Management shall trigger the applica-**

Application developers shall be able to let the platform trigger the application when a new notification on field value change has been received from another application. The platform shall not deliver the data directly, but instead provide

It shall be possible to receive notifications on field value change sent by the server and access them in a event-based style through triggering of a

**tion on reception of a notification on field value change** d

processing function.

rate.

–

<span id="page-24-0"></span>c*[\(RS\\_Main\\_01002,](#page-35-2) [RS\\_Main\\_00060\)](#page-33-1)*

value.

–

<span id="page-24-1"></span>c*[\(RS\\_Main\\_01002,](#page-35-2) [RS\\_Main\\_00060\)](#page-33-1)*

value.

**motely get the field value** d

*Type:* valid

application.

**motely set the field value** d

*Type:* valid

*Dependencies:* –

*Supporting Material:*

25 of 37

a mechanism to read the data upon request.

*Use Case:* A consumer of sensor data gets triggered on reception of a modified update

**[RS\_CM\_00217] Communication Management shall provide a method to re-**

*Description:* Communication Management shall provide a method to remotely set the field

**[RS\_CM\_00218] Communication Management shall provide a method to re-**

*Description:* Communication Management shall provide a method to remotely get the field

5

— AUTOSAR CONFIDENTIAL —

Document ID 716: AUTOSAR\_RS\_CommunicationManagement

*Rationale:* The application wants to change the value of a field provided by another

*Use Case:* A consumer of sensor data would like to modify the update rate.

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

*Type:* draft

*Dependencies:* –

–

c*[\(RS\\_Main\\_01002,](#page-35-2) [RS\\_Main\\_00060\)](#page-33-1)*

4

*Use Case:* A consumer of sensor data would like to know the sensor's current update rate.

<span id="page-25-0"></span>**[RS\_CM\_00219]**{DRAFT} **Communication Management shall provide an interface which aggregates methods to send a notification on value change and to**

> The interface shall aggregate the methods to send a notification on value change, and to register a get and set function for the field value. It shall also be possible to aggregate any non-empty subset of these methods. In case the method to send a notification is included in the aggregation, the first subscription shall trigger an event to the client with the field value.

To share properties held in a central location with multiple consumers the providing application shall offer methods to query the current property value,

also provides methods to the consumers to query and modify the update rate.

modify the value and notify all consumers of changes to the value.

*Use Case:* The provider of sensor data notifies the consumers about the update rate. It

<span id="page-25-2"></span>**[RS\_CM\_00226]**{DRAFT} **Communication Management shall provide a method**

*Description:* Application developers shall be able to send notifications on change of a field

*Use Case:* A provider of sensor data notifies the consumers that the current update rate

<span id="page-25-1"></span>**[RS\_CM\_00220] Communication Management shall trigger the set method of the**

— AUTOSAR CONFIDENTIAL —

Document ID 716: AUTOSAR\_RS\_CommunicationManagement

To share properties held in a central location with multiple consumers the providing application shall be able to notify all consumers of changes to the

**to send notifications on data change to other applications** d

value to other applications.

*Rationale:* The application wants to know the value of a field provided by another

application.

**register a get and set function for the field value** d

–

c*[\(RS\\_Main\\_01002,](#page-35-2) [RS\\_Main\\_00060\)](#page-33-1)*

–

c*[\(RS\\_Main\\_01002,](#page-35-2) [RS\\_Main\\_00060\)](#page-33-1)*

value.

–

c*[\(RS\\_Main\\_01002,](#page-35-2) [RS\\_Main\\_00060\)](#page-33-1)*

**application which provides the field** d

has changed.

*Dependencies:* –

*Type:* draft

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

26 of 37

*Dependencies:* –

*Type:* draft

*Dependencies:* –

*Description:* Communication Management shall trigger the set method of the application

*Use Case:* A provider of sensor data offers the consumers a method to modify the current

<span id="page-26-1"></span>**[RS\_CM\_00221] Communication Management shall trigger the get method of the**

*Description:* Communication Management shall trigger the get method of the application

*Use Case:* A provider of sensor data offers the consumers a method to query the current

<span id="page-26-2"></span>**[RS\_CM\_00410]**{DRAFT} **The Communication Management shall provide an API to support reading and writing raw data streams that has no datatype information**

*Description:* The Communication Management shall provide an API to support reading and writing raw data streams that has no datatype information. *Rationale:* A separate API is needed, since using SOME/IP services for raw data streams

5

— AUTOSAR CONFIDENTIAL —

requires typed data and serialization, which introduces unnecessary overhead.

Document ID 716: AUTOSAR\_RS\_CommunicationManagement

When other applications query the current value of a field the Communication

Management shall trigger the respective get method of the providing

When other applications want to modify the current value of a field the Communication Management shall trigger the respective set method of the

which provides the field.

providing application.

which provides the field.

update rate.

–

c*[\(RS\\_Main\\_01002,](#page-35-2) [RS\\_Main\\_00060\)](#page-33-1)*

**application which provides the field** d

application.

update rate.

<span id="page-26-0"></span>**4.2.3 Raw Data Streaming Communication**

–

c*[\(RS\\_Main\\_01002,](#page-35-2) [RS\\_Main\\_00060\)](#page-33-1)*

*Type:* valid

*Dependencies:* –

*Type:* valid

*Dependencies:* –

*Type:* draft

*Dependencies:* –

*Rationale:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

d

27 of 37

4

**[RS\_CM\_00411]**{DRAFT} **Application developers shall be able to send and receive raw binary data streams independent of the underlying network protocol**

*Rationale:* The application API for Raw Data Streams shall be static. The network protocol

*Use Case:* Sensors using different network protocols can be changed without updating the

**[RS\_CM\_00412]**{DRAFT} **The Communication Management shall provide TCP/IP**

*Description:* The Communication Management shall provide TCP/IP Sockets as network

*Use Case:* Exchanging binary data between an ECU running adaptive applications and

— AUTOSAR CONFIDENTIAL —

Document ID 716: AUTOSAR\_RS\_CommunicationManagement

*Rationale:* Sockets is the most common transport mechanism used for ethernet

and configuration shall only be handled in the deployment information.

*Description:* Application developers shall be able to send and receive raw binary data streams independent of the underlying network protocol

*Use Case:* Exchanging binary data between an ECU running adaptive applications and

sensors in a car.

application code.

**Sockets as network protocol for Raw Data Streams** d

communication

sensors in a car

–

protocol for Raw Data Streams

–

–

<span id="page-27-0"></span>c*[\(RS\\_Main\\_00140,](#page-34-0) [RS\\_Main\\_00060\)](#page-33-1)*

*Type:* draft

*Dependencies:* –

<span id="page-27-1"></span>c*[\(RS\\_Main\\_00140\)](#page-34-0)*

*Type:* draft

*Dependencies:* –

c*[\(RS\\_Main\\_00280\)](#page-34-1)*

*Supporting Material:*

28 of 37

*Supporting Material:*

*Supporting Material:*

d

<span id="page-28-0"></span>**4.2.4 RESTful Communication**

*Type:* draft

*Dependencies:* –

*Type:* draft

*Dependencies:* –

*Type:* draft

*Description:*

*Rationale:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

29 of 37

<span id="page-28-1"></span>**4.2.4.1 Communication between applications**

the server.

–

c*[\(RS\\_Main\\_00140,](#page-34-0) [RS\\_Main\\_01003\)](#page-35-3)*

communication paradigm see [\[5\]](#page-36-5).

**straction of network protocols for RESTful services.** d

*Use Case:* Portability of adaptive applications.

**according to RFC3986 [\[6\]](#page-36-6) to identify data.** d

syntax of RFC3986 [\[6\]](#page-36-6)

–

c*[\(RS\\_Main\\_00140,](#page-34-0) [RS\\_Main\\_00505\)](#page-35-4)*

protocols for RESTful services.

*Use Case:* Exchange data in a data-oriented way between adaptive applications.

<span id="page-28-4"></span>**[RS\_CM\_00301]**{DRAFT} **The Communication Management shall provide an ab-**

*Description:* The Communication Management shall provide an abstraction of network

a IPC binding without changing any application code.

<span id="page-28-2"></span>**[RS\_CM\_00304]**{DRAFT} **The Communication Management shall support URIs**

*Description:* An (relative) URI shall act as a global identifier to data. The URI shall use the

5

— AUTOSAR CONFIDENTIAL —

Document ID 716: AUTOSAR\_RS\_CommunicationManagement

<span id="page-28-3"></span>**[RS\_CM\_00300]**{DRAFT} **The Communication Management shall provide a framework to support the RESTful communication paradigm introduced by [\[5\]](#page-36-5).** d

> The Communication Management shall provide a framework to support RESTful communication where there is no information about clients tracked by

> RESTful communication is stateless by it's nature. The server application does not track any state of its clients. To get a detailed introduction of the RESTful

> This abstraction is needed to ensure portability of the adaptive applications. For example, the same RESTful adaptive application can be used with HTTP/1.1 or

4

**[RS\_CM\_00309]**{DRAFT} **The Communication Management shall provide a way**

*Use Case:* Routing of RESTful requests to functions implemented by an RESTful adaptive

**[RS\_CM\_00310]**{DRAFT} **The Communication Management shall provide an in-**

*Use Case:* Routing of RESTful requests to functions implemented by an RESTful adaptive

**[RS\_CM\_00311]**{DRAFT} **The Communication Management shall provide type**

— AUTOSAR CONFIDENTIAL —

Document ID 716: AUTOSAR\_RS\_CommunicationManagement

For each client request there may be an own function on server side which handles the request. The client side shall be able to match the response to the

For each client request there may be an own function on server side which handles the request. The server shall be able to register multiple handler

**to match requests to corresponding server handlers and vice versa.** d

some database records.

previously send request.

application.

–

**terface to install request handlers.** d

functions.

application.

**aliases for abstraction of standard C++ components.** d

–

<span id="page-29-1"></span>c*[\(RS\\_Main\\_00060,](#page-33-1) [RS\\_Main\\_00140\)](#page-34-0)*

*Use Case:* Identify RESTful service resources.

–

<span id="page-29-2"></span>c*[\(RS\\_Main\\_00060,](#page-33-1) [RS\\_Main\\_00140\)](#page-34-0)*

Individual resources are identified in requests using URIs as resource identifiers. The resources themselves are conceptually separate from the representations that are returned to the client. For example, the server does not send its database, but rather, some HTML, XML or JSON that represents

*Rationale:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

30 of 37

*Dependencies:* –

*Type:* draft

*Rationale:* – *Dependencies:* –

<span id="page-29-0"></span>c*[\(RS\\_Main\\_00140\)](#page-34-0)*

*Type:* draft

*Rationale:* – *Dependencies:* –

*Rationale:* Standard C++ components may be critical in terms of resource control and safety. Therefore an abstraction shall be present.

<span id="page-30-1"></span>**[RS\_CM\_00302]**{DRAFT} **The Communication Management shall provide the means to offer RESTful services via multiple network protocols simultaneously.**

*Description:* The Communication Management shall provide the means to offer RESTful services via multiple network protocols simultaneously. *Rationale:* An adaptive server application can offer it's RESTful service over multiple network bindings at the same time (e.g. IPC and HTTP/1.1).

*Use Case:* Use different network bindings for the same adaptive server application at the

<span id="page-30-3"></span>**[RS\_CM\_00314]**{DRAFT} **The Communication Management shall provide Web-**

*Description:* The event-based communication between RESTful services shall be realized with the Websocket protocol. See RFC 6455 [\[7\]](#page-36-7) for details.

*Use Case:* Transport RESTful events between adaptive applications located on different

<span id="page-30-2"></span>**[RS\_CM\_00312]**{DRAFT} **The Communication Management shall provide**

— AUTOSAR CONFIDENTIAL —

Document ID 716: AUTOSAR\_RS\_CommunicationManagement

*Type:* draft

*Dependencies:* – *Use Case:* –

–

c*[\(RS\\_Main\\_00060,](#page-33-1) [RS\\_Main\\_00140\)](#page-34-0)*

same time.

**sockets to establish event communication.** d

machines.

**HTTP/1.1 to transport RESTful requests and responses.** d

–

c*[\(RS\\_Main\\_00505,](#page-35-4) [RS\\_Main\\_01007\)](#page-35-5)*

–

c*[\(RS\\_Main\\_00140,](#page-34-0) [RS\\_Main\\_00505\)](#page-35-4)*

<span id="page-30-0"></span>**4.2.4.2 Network binding**

*Type:* draft

*Dependencies:* –

*Type:* draft

*Rationale:* – *Dependencies:* –

*Supporting Material:*

31 of 37

*Supporting Material:*

*Description:*

*Supporting Material:*

d

*Description:* The communication between RESTful services shall be realized with the HTTP/1.1 protocol. See RFC 2616 [\[8\]](#page-36-8) for details.

on different machines.

RFC 7159 [\[9\]](#page-36-9) for details.

tree-like Object Graph

–

–

c*[\(RS\\_Main\\_00505,](#page-35-4) [RS\\_Main\\_01007\)](#page-35-5)*

–

c*[\(RS\\_Main\\_00140,](#page-34-0) [RS\\_Main\\_01003\)](#page-35-3)*

<span id="page-31-0"></span>**4.2.4.3 Data representation**

**as an tree of objects.** d

*Type:* draft

*Dependencies:* –

*Supporting Material:*

32 of 37

*Use Case:* Transport RESTful requests and replies between adaptive applications located

<span id="page-31-3"></span>**[RS\_CM\_00313]**{DRAFT} **The Communication Management shall provide a JSON-based serialization for the payload of RESTful requests and responses.**

*Description:* The RESTful communication shall use JSON to de/serialize the payload. See

<span id="page-31-1"></span>**[RS\_CM\_00305]**{DRAFT} **The Communication Management shall represent data**

*Description:* All data shall be represented to the adaptive application as an Object in an

*Rationale:* The Object Graph represents the data in a tree-like structure which can be traversed and manipulated by RESTful adaptive applications.

<span id="page-31-2"></span>**[RS\_CM\_00306]**{DRAFT} **The Communication Management shall provide an Ob-**

— AUTOSAR CONFIDENTIAL —

Document ID 716: AUTOSAR\_RS\_CommunicationManagement

*Use Case:* Abstraction of the used payload format (e.g. JSON or XML).

**ject Graph which is independent of the used serialization format.** d

*Use Case:* Transfer RESTful data payload between adaptive applications.

*Type:* draft

*Dependencies:* –

c*[\(RS\\_Main\\_00505\)](#page-35-4)*

*Type:* draft

*Rationale:* – *Dependencies:* –

*Supporting Material:*

*Rationale:*

*Supporting Material:*

d

*Description:* The Object Graph shall be independent of the used serialization format. *Rationale:* The Object Graph shall be able to represent any tree-like data structure.

<span id="page-32-2"></span>**[RS\_CM\_00307]**{DRAFT} **The Communication Management shall provide an Ob-**

<span id="page-32-1"></span>**[RS\_CM\_00308]**{DRAFT} **The Communication Management shall provide meth-**

— AUTOSAR CONFIDENTIAL —

Document ID 716: AUTOSAR\_RS\_CommunicationManagement

*Use Case:* Abstraction of the used payload format (e.g. JSON or XML).

*Description:* Every Object in the Object Graph shall be strongly typed.

*Use Case:* Abstraction of the used payload format (e.g. JSON or XML)

*Description:* The Object Graph shall be modifiable by the applications

*Use Case:* Abstraction of the used payload format (e.g. JSON or XML)

*Type:* draft

*Dependencies:* –

c*[\(RS\\_Main\\_00140\)](#page-34-0)*

*Type:* draft

*Type:* draft

*Rationale:* – *Dependencies:* –

*Supporting Material:*

33 of 37

*Rationale:* – *Dependencies:* –

*Supporting Material:*

–

–

c*[\(RS\\_Main\\_00140,](#page-34-0) [RS\\_Main\\_01003\)](#page-35-3)*

–

<span id="page-32-0"></span>**4.3 Non-Functional Requirements**

There is no non-functional requirement.

**ods to read and manipulate the Object Graph** d

c*[\(RS\\_Main\\_00060,](#page-33-1) [RS\\_Main\\_00140,](#page-34-0) [RS\\_Main\\_01003\)](#page-35-3)*

**ject Graph where each Object is strongly typed.** d

*Supporting Material:*

The following table references the AUTOSAR main requirements specified in [\[10\]](#page-36-10) and

<span id="page-33-3"></span>**Feature Description Satisfied by [RS\_Main\_ 00140]** No description [\[RS\\_CM\\_00500\]](#page-12-0)

interface for communication between Applications

— AUTOSAR CONFIDENTIAL —

Document ID 716: AUTOSAR\_RS\_CommunicationManagement

<span id="page-33-2"></span>**[RS\_Main\_00010]** AUTOSAR shall support the development of safety

<span id="page-33-1"></span>**[RS\_Main\_00060]** AUTOSAR shall provide a standardized software

related systems

<span id="page-33-0"></span>**5 Requirements Tracing**

links to the fulfillment of these.

34 of 37

AUTOSAR AP R19-11

[\[RS\\_CM\\_00501\]](#page-12-1) [\[RS\\_CM\\_00700\]](#page-15-0) [\[RS\\_CM\\_00701\]](#page-16-2)

[\[RS\\_CM\\_00205\]](#page-11-0) [\[RS\\_CM\\_00223\]](#page-16-3) [\[RS\\_CM\\_00224\]](#page-18-0) [\[RS\\_CM\\_00400\]](#page-20-0) [\[RS\\_CM\\_00401\]](#page-20-1) [\[RS\\_CM\\_00402\]](#page-21-0) [\[RS\\_CM\\_00403\]](#page-22-0) [\[RS\\_CM\\_00404\]](#page-23-1)

[\[RS\\_CM\\_00001\]](#page-8-4) [\[RS\\_CM\\_00002\]](#page-9-0) [\[RS\\_CM\\_00003\]](#page-9-1) [\[RS\\_CM\\_00101\]](#page-13-1) [\[RS\\_CM\\_00102\]](#page-13-2) [\[RS\\_CM\\_00103\]](#page-14-0) [\[RS\\_CM\\_00104\]](#page-14-1) [\[RS\\_CM\\_00105\]](#page-15-1) [\[RS\\_CM\\_00106\]](#page-14-2) [\[RS\\_CM\\_00107\]](#page-15-2) [\[RS\\_CM\\_00201\]](#page-16-4) [\[RS\\_CM\\_00202\]](#page-17-0) [\[RS\\_CM\\_00203\]](#page-17-1) [\[RS\\_CM\\_00206\]](#page-18-1) [\[RS\\_CM\\_00211\]](#page-19-1) [\[RS\\_CM\\_00212\]](#page-19-2) [\[RS\\_CM\\_00213\]](#page-19-3) [\[RS\\_CM\\_00214\]](#page-21-1) [\[RS\\_CM\\_00215\]](#page-22-1) [\[RS\\_CM\\_00216\]](#page-23-2) [\[RS\\_CM\\_00217\]](#page-24-0) [\[RS\\_CM\\_00218\]](#page-24-1) [\[RS\\_CM\\_00219\]](#page-25-0) [\[RS\\_CM\\_00220\]](#page-25-1)

<span id="page-34-0"></span>**[RS\_Main\_00140]** AUTOSAR shall provide network independent

<span id="page-34-1"></span>**[RS\_Main\_00280]** AUTOSAR shall support standardized automotive communication protocols

— AUTOSAR CONFIDENTIAL —

35 of 37

communication mechanisms for applications

AUTOSAR AP R19-11

[\[RS\\_CM\\_00221\]](#page-26-1) [\[RS\\_CM\\_00223\]](#page-16-3) [\[RS\\_CM\\_00224\]](#page-18-0) [\[RS\\_CM\\_00225\]](#page-21-2) [\[RS\\_CM\\_00226\]](#page-25-2) [\[RS\\_CM\\_00227\]](#page-24-2) [\[RS\\_CM\\_00304\]](#page-28-2) [\[RS\\_CM\\_00308\]](#page-32-1) [\[RS\\_CM\\_00310\]](#page-29-0) [\[RS\\_CM\\_00311\]](#page-29-1) [\[RS\\_CM\\_00400\]](#page-20-0) [\[RS\\_CM\\_00401\]](#page-20-1) [\[RS\\_CM\\_00402\]](#page-21-0) [\[RS\\_CM\\_00403\]](#page-22-0) [\[RS\\_CM\\_00404\]](#page-23-1) [\[RS\\_CM\\_00410\]](#page-26-2) [\[RS\\_CM\\_00499\]](#page-12-2) [\[RS\\_CM\\_00500\]](#page-12-0) [\[RS\\_CM\\_00501\]](#page-12-1) [\[RS\\_CM\\_00700\]](#page-15-0) [\[RS\\_CM\\_00701\]](#page-16-2)

[\[RS\\_CM\\_00101\]](#page-13-1) [\[RS\\_CM\\_00102\]](#page-13-2) [\[RS\\_CM\\_00103\]](#page-14-0) [\[RS\\_CM\\_00104\]](#page-14-1) [\[RS\\_CM\\_00105\]](#page-15-1) [\[RS\\_CM\\_00106\]](#page-14-2) [\[RS\\_CM\\_00107\]](#page-15-2) [\[RS\\_CM\\_00200\]](#page-10-2) [\[RS\\_CM\\_00201\]](#page-16-4) [\[RS\\_CM\\_00204\]](#page-10-3) [\[RS\\_CM\\_00211\]](#page-19-1) [\[RS\\_CM\\_00212\]](#page-19-2) [\[RS\\_CM\\_00213\]](#page-19-3) [\[RS\\_CM\\_00223\]](#page-16-3) [\[RS\\_CM\\_00225\]](#page-21-2) [\[RS\\_CM\\_00300\]](#page-28-3) [\[RS\\_CM\\_00301\]](#page-28-4) [\[RS\\_CM\\_00302\]](#page-30-1) [\[RS\\_CM\\_00304\]](#page-28-2) [\[RS\\_CM\\_00305\]](#page-31-1) [\[RS\\_CM\\_00306\]](#page-31-2) [\[RS\\_CM\\_00307\]](#page-32-2) [\[RS\\_CM\\_00308\]](#page-32-1) [\[RS\\_CM\\_00309\]](#page-29-2) [\[RS\\_CM\\_00310\]](#page-29-0) [\[RS\\_CM\\_00311\]](#page-29-1) [\[RS\\_CM\\_00315\]](#page-11-1) [\[RS\\_CM\\_00400\]](#page-20-0) [\[RS\\_CM\\_00403\]](#page-22-0) [\[RS\\_CM\\_00410\]](#page-26-2) [\[RS\\_CM\\_00411\]](#page-27-0) [\[RS\\_CM\\_00499\]](#page-12-2)

[\[RS\\_CM\\_00412\]](#page-27-1)

Document ID 716: AUTOSAR\_RS\_CommunicationManagement

<span id="page-35-4"></span>**[RS\_Main\_00505]** No description [\[RS\\_CM\\_00301\]](#page-28-4)

signal-based and service-oriented communication

<span id="page-35-1"></span>**[RS\_Main\_01001]** AUTOSAR shall support intra ECU communication [\[RS\\_CM\\_00204\]](#page-10-3)

<span id="page-35-0"></span>**[RS\_Main\_00652]** AUTOSAR shall support the translation between

<span id="page-35-2"></span>**[RS\_Main\_01002]** AUTOSAR shall support service-oriented communication

<span id="page-35-3"></span>**[RS\_Main\_01003]** AUTOSAR shall support data-oriented communication

36 of 37

<span id="page-35-5"></span>**[RS\_Main\_01007]** AUTOSAR communication shall assure quality of service on communication

— AUTOSAR CONFIDENTIAL —

AUTOSAR AP R19-11

[\[RS\\_CM\\_00302\]](#page-30-1) [\[RS\\_CM\\_00312\]](#page-30-2) [\[RS\\_CM\\_00313\]](#page-31-3) [\[RS\\_CM\\_00314\]](#page-30-3)

[\[RS\\_CM\\_00004\]](#page-9-2)

[\[RS\\_CM\\_00101\]](#page-13-1) [\[RS\\_CM\\_00102\]](#page-13-2) [\[RS\\_CM\\_00103\]](#page-14-0) [\[RS\\_CM\\_00104\]](#page-14-1) [\[RS\\_CM\\_00105\]](#page-15-1) [\[RS\\_CM\\_00106\]](#page-14-2) [\[RS\\_CM\\_00107\]](#page-15-2) [\[RS\\_CM\\_00201\]](#page-16-4) [\[RS\\_CM\\_00202\]](#page-17-0) [\[RS\\_CM\\_00203\]](#page-17-1) [\[RS\\_CM\\_00205\]](#page-11-0) [\[RS\\_CM\\_00206\]](#page-18-1) [\[RS\\_CM\\_00211\]](#page-19-1) [\[RS\\_CM\\_00212\]](#page-19-2) [\[RS\\_CM\\_00213\]](#page-19-3) [\[RS\\_CM\\_00214\]](#page-21-1) [\[RS\\_CM\\_00215\]](#page-22-1) [\[RS\\_CM\\_00216\]](#page-23-2) [\[RS\\_CM\\_00217\]](#page-24-0) [\[RS\\_CM\\_00218\]](#page-24-1) [\[RS\\_CM\\_00219\]](#page-25-0) [\[RS\\_CM\\_00220\]](#page-25-1) [\[RS\\_CM\\_00221\]](#page-26-1) [\[RS\\_CM\\_00223\]](#page-16-3) [\[RS\\_CM\\_00224\]](#page-18-0) [\[RS\\_CM\\_00225\]](#page-21-2) [\[RS\\_CM\\_00226\]](#page-25-2) [\[RS\\_CM\\_00227\]](#page-24-2) [\[RS\\_CM\\_00400\]](#page-20-0) [\[RS\\_CM\\_00401\]](#page-20-1) [\[RS\\_CM\\_00402\]](#page-21-0) [\[RS\\_CM\\_00403\]](#page-22-0) [\[RS\\_CM\\_00404\]](#page-23-1) [\[RS\\_CM\\_00499\]](#page-12-2) [\[RS\\_CM\\_00500\]](#page-12-0) [\[RS\\_CM\\_00501\]](#page-12-1) [\[RS\\_CM\\_00700\]](#page-15-0) [\[RS\\_CM\\_00701\]](#page-16-2)

[\[RS\\_CM\\_00300\]](#page-28-3) [\[RS\\_CM\\_00305\]](#page-31-1) [\[RS\\_CM\\_00307\]](#page-32-2) [\[RS\\_CM\\_00308\]](#page-32-1)

[\[RS\\_CM\\_00313\]](#page-31-3) [\[RS\\_CM\\_00314\]](#page-30-3)

Document ID 716: AUTOSAR\_RS\_CommunicationManagement

<span id="page-36-0"></span>**6 References**

<span id="page-36-3"></span>[3] Glossary

tures

37 of 37

<span id="page-36-1"></span>[1] Standardization Template

AUTOSAR\_TPS\_StandardizationTemplate

http://www.ietf.org/rfc/rfc2119.txt

<span id="page-36-8"></span>[7] RFC 6455, The WebSocket Protocol

AUTOSAR\_TR\_Glossary

<span id="page-36-4"></span>[4] Requirements on E2E AUTOSAR\_RS\_E2E

<span id="page-36-10"></span>[10] Main Requirements

AUTOSAR\_RS\_Main

<span id="page-36-2"></span>[2] Key words for use in RFCs to Indicate Requirement Levels

<span id="page-36-7"></span><span id="page-36-6"></span>[6] RFC 3986, Uniform Resource Identifier (URI): Generic Syntax

<span id="page-36-9"></span>[8] RFC 2616, Hypertext Transfer Protocol – HTTP/1.1

<span id="page-36-5"></span>[5] REST: Architectural Styles and the Design of Network-based Software Architec-

[9] RFC 7159, The JavaScript Object Notation (JSON) Data Interchange Format

— AUTOSAR CONFIDENTIAL —

Document ID 716: AUTOSAR\_RS\_CommunicationManagement