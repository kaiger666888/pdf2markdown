**Document Title** Requirements on Communication Management

**Document Change History**

• No content changes

• Minor changes and bugfixes

• E2E Protection of Methods • REST Network Binding • Minor changes and bugfixes

• Introduction of E2E protected

• Minor changes and bugfixes

Document ID 716: AUTOSAR\_RS\_CommunicationManagement

• Introduction of Fields

• Introduction of RESTful

communication

communication • Queuing of events

Initial release

— AUTOSAR CONFIDENTIAL —

• Automatic Reconnection of Proxies

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 716

**Document Status** Final

**Part of Standard Release** 19-03

2019-03-29 19-03

2018-10-31 18-10

2018-03-29 18-03

2017-10-27 17-10

2017-03-31 17-03

1 of 32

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

2 of 32

writing from the publisher.

[1 Scope of document](#page-3-0) 4

[2 Conventions to be used](#page-4-0) 5

[3 Acronyms and abbreviations](#page-5-0) 6

[4 Requirements Specification](#page-6-0) 7

[4.1 Functional overview](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [4.2 Functional Requirements](#page-6-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 7 [4.2.1 General requirements](#page-6-3) . . . . . . . . . . . . . . . . . . . . . . 7 [4.2.2 Service-oriented communication](#page-8-0) . . . . . . . . . . . . . . . . 9 [4.2.2.1 Communication between applications](#page-8-1) . . . . . . . . 9 [4.2.2.2 Service discovery](#page-10-0) . . . . . . . . . . . . . . . . . . . . 11 [4.2.2.3 Communication](#page-12-0) . . . . . . . . . . . . . . . . . . . . . 13

[4.2.3 RESTful Communication](#page-22-0) . . . . . . . . . . . . . . . . . . . . 23 [4.2.3.1 Communication between applications](#page-22-1) . . . . . . . . 23 [4.2.3.2 Network binding](#page-24-0) . . . . . . . . . . . . . . . . . . . . 25 [4.2.3.3 Data representation](#page-26-0) . . . . . . . . . . . . . . . . . . 27

[4.3 Non-Functional Requirements \(Qualities\)](#page-27-0) . . . . . . . . . . . . . . . . . 28

[5 Requirements Tracing](#page-28-0) 29

[6 References](#page-31-0) 32

— AUTOSAR CONFIDENTIAL —

Document ID 716: AUTOSAR\_RS\_CommunicationManagement

[4.2.2.3.1 Events](#page-12-1) . . . . . . . . . . . . . . . . . . . . . . 13 [4.2.2.3.2 Methods](#page-15-0) . . . . . . . . . . . . . . . . . . . . . 16 [4.2.2.3.3 Fields](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . 20

**Table of Contents**

3 of 32

This document specifies requirements on Communication Management of the

— AUTOSAR CONFIDENTIAL —

Document ID 716: AUTOSAR\_RS\_CommunicationManagement

<span id="page-3-0"></span>**1 Scope of document**

AUTOSAR Adaptive Platform.

4 of 32

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceabil-

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

— AUTOSAR CONFIDENTIAL —

Document ID 716: AUTOSAR\_RS\_CommunicationManagement

<span id="page-4-0"></span>**2 Conventions to be used**

ity [\[1\]](#page-31-1).

5 of 32

Traceability [\[1\]](#page-31-1).

<span id="page-5-0"></span>**3 Acronyms and abbreviations**

**Terms: Description:**

sary [\[2\]](#page-31-2).

6 of 32

The glossary below includes terms, acronyms and abbreviations relevant to AP\_RS\_CommunicationManagement that are not included in the AUTOSAR Glos-

Fully qualified service ID A fully qualified name of a service used as a system-wide unique

Data ID A unique identifier of an instance of data transmitted. In case of

— AUTOSAR CONFIDENTIAL —

Document ID 716: AUTOSAR\_RS\_CommunicationManagement

identifier, e.g. 'com.someOEM.adas.collisionwarner'.

events, this maps to a specific instance of an event.

<span id="page-6-0"></span>**4 Requirements Specification**

Management.

<span id="page-6-1"></span>**4.1 Functional overview**

• Service discovery

**–** Service registry

<span id="page-6-2"></span>**4.2 Functional Requirements**

**header file structure for each service.** d

<span id="page-6-3"></span>**4.2.1 General requirements**

*Type:* draft

7 of 32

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

<span id="page-6-4"></span>**[RS\_CM\_00001] The Communication Management shall provide a standardized**

5

— AUTOSAR CONFIDENTIAL —

Document ID 716: AUTOSAR\_RS\_CommunicationManagement

• Configuration of middleware for communication aspects (register services)

vision. They are spread across several sections in this document.

4

*Rationale:* The application code shall be reusable for different AUTOSAR Adaptive

*Use Case:* The application developers implement their code against the standardized

**[RS\_CM\_00002] The service header files shall define the namespace for the re-**

*Description:* The service header files shall define the namespace for the respective service

*Use Case:* To avoid conflicts with other applications and other services each service shall

<span id="page-7-1"></span>**[RS\_CM\_00003] The Communication Management shall define how language**

*Description:* The Communication Management shall define how language specific data

*Rationale:* The Communication Management shall support different language bindings.

— AUTOSAR CONFIDENTIAL —

Document ID 716: AUTOSAR\_RS\_CommunicationManagement

*Use Case:* The Communication Management supports C++ language binding and therefore has to define the modeled data types in C++.

types, e.g. C++ data types, are derived from modeled data types.

*Rationale:* The application code shall be reusable for different AUTOSAR Adaptive platform implementations and for different vehicle lines.

to uniquely identify each service instance.

have its own namespace.

**specific data types are derived from modeled data types.** d

The Communication Management shall provide a standardized header file structure for each service. The application uses the standardized header files which are independent of the underlying actual Communication Management

*Description:*

*Supporting Material:*

*Dependencies:* –

<span id="page-7-0"></span>c*[\(RS\\_Main\\_00060\)](#page-28-1)*

**spective service.** d

*Type:* draft

*Dependencies:* –

c*[\(RS\\_Main\\_00060\)](#page-28-1)*

*Type:* draft

*Dependencies:* –

c*[\(RS\\_Main\\_00060\)](#page-28-1)*

*Supporting Material:*

8 of 32

*Supporting Material:*

implementation.

header files.

–

–

–

platform implementations.

<span id="page-8-0"></span>**4.2.2 Service-oriented communication**

*Type:* draft

*Dependencies:* –

*Description:*

*Use Case:*

*Supporting Material:*

<span id="page-8-3"></span>c*[\(RS\\_Main\\_00140\)](#page-29-0)*

*Type:* draft

*Dependencies:* –

*Description:*

*Use Case:*

*Supporting Material:*

9 of 32

<span id="page-8-1"></span>**4.2.2.1 Communication between applications**

<span id="page-8-2"></span>**[RS\_CM\_00200] The Communication Management shall transform Fully Quali-**

*Rationale:* Binary of application shall be unaware of communication protocol specific

**[RS\_CM\_00204] The Communication Management shall map the protocol independent Service Oriented Communication to the configured protocol binding**

*Rationale:* Binary of application shall be unaware of communication protocol specifics.

— AUTOSAR CONFIDENTIAL —

and in another case it uses local IPC.

The Communication Management shall transform Fully Qualified Service IDs to communication protocol specific Service IDs. Fully Qualified Service IDs are used within the application code by the developer and need to be defined to enable cooperation of services of different vendors. Communication protocol specific Service IDs may be used within the messages on the network and may be needed if the communication protocol service ID space was not designed for

One platform is used in multiple vehicle lines but the service IDs are different for the platform in the two vehicle lines. Communication Binding still uses Fully Qualified Service IDs. Communication Management transforms Fully Qualified

The Communication Management shall map the protocol independent Service Oriented Communication to the configured protocol binding and shall execute the protocol accordingly. The application code shall use service oriented communication independently of the actually configured protocol. It is the responsibility of the Communication Management to realize the specific

One application is used in multiple vehicle lines but the used communication protocols are different in the two vehicle lines, e.g. in one case it uses SOME/IP

Document ID 716: AUTOSAR\_RS\_CommunicationManagement

**fied Service IDs to communication protocol specific Service IDs** d

Fully Qualified Service IDs.

to SOME/IP Service IDs.

see Adaptive Platform Scenarios

Service IDs.

**and shall execute the protocol accordingly.** d

protocol.

–

<span id="page-8-4"></span>c*[\(RS\\_Main\\_00140,](#page-29-0) [RS\\_Main\\_01001\)](#page-29-1)*

**[RS\_CM\_00315] The Communication Management shall support a change of the configured protocol binding without requiring a re-compilation of the adaptive**

dynamic) of the involved adaptive application.

time of the binary of the application.

see Adaptive Platform Scenarios

Since the selection of a particular network protocol binding is an integrator driven deployment decision, any change in the selection of a particular network protocol binding or changes in the various attributes and parameters of a particular network protocol binding shall be possible without requiring a re-compilation of the involved adaptive applications. The required changes to the involved adaptive application shall be limited to a re-linking (either static or

Binary of application shall be unaware of concrete configured protocol binding. Concrete protocol binding shall be configurable/changeable upon deployment

Binary of application shall be usable in various different deployment scenarios (e.g., using SOME/IP protocol binding in one deployment scenario and local

The Communication Management shall realize the SOME/IP service discovery protocol, the SOME/IP protocol and the E2E supervision (E2E protocol). The protocols are described in AUTOSAR SOME/IP Service Discovery Protocol specification, AUTOSAR SOME/IP Protocol specification and AUTOSAR E2E Protocol Specification. SOME/IP and E2E protocols shall be realized as independent protocol layers, without dependencies between each other.

Radar, Camera and SensorFusion applications communicate by Ethernet using

Document ID 716: AUTOSAR\_RS\_CommunicationManagement

SOME/IP protocol. Safety-related applications communicating over a

IPC-based protocol binding in some other deployment scenario.)

<span id="page-9-0"></span>**[RS\_CM\_00205] The Communication Management shall realize the SOME/IP service discovery protocol, the SOME/IP protocol and the E2E supervision (E2E**

*Rationale:* SOME/IP and E2E are supported in both AUTOSAR classic and adaptive.

<span id="page-9-1"></span>**[RS\_CM\_00222] The Communication Management shall transform Fully Quali-**

— AUTOSAR CONFIDENTIAL —

**fied Service IDs, its instance and Event ID or Method ID to E2E Data ID.** d

non-safety-related bus (e.g. Ethernet, CAN).

**application** d

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

**protocol).** d

*Description:*

*Use Case:*

*Supporting Material:*

10 of 32

*Dependencies:* –

c*[\(RS\\_Main\\_00140\)](#page-29-0)*

*Type:* draft

*Dependencies:* –

–

c*[\(RS\\_Main\\_01002,](#page-30-0) [RS\\_Main\\_00010\)](#page-28-2)*

*Type:* draft

*Description:* The Communication Management shall transform Fully Qualified Service IDs, its instance and Event ID or Method ID to E2E Data ID.

*Use Case:* E2E supervision used for communication protection, for file system protection.

<span id="page-10-1"></span>**[RS\_CM\_00101] Communication Management shall provide an interface to offer**

a Fully Qualified Service ID for identification purposes.

other applications, which are able to use them.

*Use Case:* Application "A" offers a wall clock service to other applications.

s c*[\(RS\\_Main\\_01002,](#page-30-0) [RS\\_Main\\_00060,](#page-28-1) [RS\\_Main\\_00140\)](#page-29-0)*

other applications at runtime.

*Rationale:* To support communication a mechanism is needed to offer provided services to

<span id="page-10-2"></span>**[RS\_CM\_00102] Communication Management shall provide an interface to find**

*Description:* Application developers shall be able to find all service instances provided by

instances and the application can select the right one. 5

— AUTOSAR CONFIDENTIAL —

To establish communication during runtime a mechanism is needed to find provided services based on the type of the service and the concrete service

application. Communication Management finds all available matching service

Document ID 716: AUTOSAR\_RS\_CommunicationManagement

Application "A" searches for a wall clock service provided by another

Application developers shall be able to offer services provided by their

application for usage by other applications. The services shall be offered using

*Rationale:* E2E Supervision is bus independent and operates on Data IDs.

see PRS E2E Supervision in Foundation

*Type:* draft

*Dependencies:* –

c*[\(RS\\_Main\\_00140,](#page-29-0) [RS\\_Main\\_00010\)](#page-28-2)*

–

instance.

<span id="page-10-0"></span>**4.2.2.2 Service discovery**

*Type:* draft

*Dependencies:* –

*Type:* draft

*Dependencies:* –

*Supporting Material:*

**services** d

*Description:*

*Supporting Material:*

**services** d

*Rationale:*

*Use Case:*

11 of 32

4

<span id="page-11-0"></span>**[RS\_CM\_00103] Communication Management shall provide an interface to sub-**

*Description:* Application developers shall be able to subscribe to one specific event inside of

*Rationale:* After finding instances of a service type, it shall be possible to subscribe to

*Use Case:* Application "A" subscribes to the power on event of the application controlling

<span id="page-11-1"></span>**[RS\_CM\_00104] Communication Management shall provide an interface to stop**

*Description:* Application developers shall be able to stop an active subscription to an event

*Rationale:* After subscribing to an event of a specific service instance, it shall be possible

*Use Case:* Application "A" stops the subscription to the power on event and receives no

<span id="page-11-2"></span>**[RS\_CM\_00106] Communication Management shall provide a means to monitor**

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

*Type:* draft

*Dependencies:* –

*Type:* draft

*Dependencies:* –

*Type:* draft

*Supporting Material:*

*Description:*

12 of 32

*Supporting Material:*

–

c*[\(RS\\_Main\\_01002,](#page-30-0) [RS\\_Main\\_00060,](#page-28-1) [RS\\_Main\\_00140\)](#page-29-0)*

one selected service instance.

the ignition lock.

c*[\(RS\\_Main\\_01002,](#page-30-0) [RS\\_Main\\_00060,](#page-28-1) [RS\\_Main\\_00140\)](#page-29-0)*

**the subscription to an event of a service instance** d

longer such events.

c*[\(RS\\_Main\\_01002,](#page-30-0) [RS\\_Main\\_00060,](#page-28-1) [RS\\_Main\\_00140\)](#page-29-0)*

–

–

**the state of the subscription to an event** d

instance.

certain events of a specific instance.

4

<span id="page-12-3"></span>**[RS\_CM\_00107] Communication Management shall provide a means to automat-**

*Rationale:* It shall be possible to use a proxy instance independably of wether a server

*Use Case:* Save the client application from the effort of keeping track of subscription state and resubscribing in case of restarts on server side

<span id="page-12-2"></span>**[RS\_CM\_00105] Communication Management shall provide an interface to stop**

*Description:* Application developers shall be able to stop the offering services which the

*Rationale:* After the offering of a service, it shall be possible to stop the offering of the

<span id="page-12-4"></span>**[RS\_CM\_00201] Communication Management shall provide an API to send**

— AUTOSAR CONFIDENTIAL —

Document ID 716: AUTOSAR\_RS\_CommunicationManagement

Communication Management shall automatically update the proxy instance of a service in a way that clients do not have to renew/reinstanciate their proxy instances. The reconnection has to fulfill all the requirements for the initial

instance has been restarted and/or the handle of the proxy instance changes.

**ically update a proxy instance in case of restart of the offered service** d

*Use Case:* An Application wants to keep track of the subscription state to the power on

event and get notified if it changes.

c*[\(RS\\_Main\\_01002,](#page-30-0) [RS\\_Main\\_00060,](#page-28-1) [RS\\_Main\\_00140\)](#page-29-0)*

connection attempt.

c*[\(RS\\_Main\\_01002,](#page-30-0) [RS\\_Main\\_00060,](#page-28-1) [RS\\_Main\\_00140\)](#page-29-0)*

service later on.

application started to offer before.

*Use Case:* Application "A" stops offering the wall clock service.

c*[\(RS\\_Main\\_01002,](#page-30-0) [RS\\_Main\\_00060,](#page-28-1) [RS\\_Main\\_00140\)](#page-29-0)*

*Dependencies:* –

*Type:* draft

*Dependencies:* –

**offering services** d

*Type:* draft

*Dependencies:* –

<span id="page-12-0"></span>**4.2.2.3 Communication**

**events to other applications** d

<span id="page-12-1"></span>**4.2.2.3.1 Events**

13 of 32

*Supporting Material:*

–

–

–

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:* Application developers shall be able to provide data in form of events to other

*Rationale:* After offering a service, it shall be possible to send events of the respective

*Use Case:* Application "A" sends the power on event upon turning the key in the ignition

<span id="page-13-0"></span>**[RS\_CM\_00223] Communication Management shall protect the transmission of**

*Description:* Application developers shall be able to have an E2E-protected event-based

It shall be ensured that communication failure modes introduced by the communication bus (on the E2E-protected serialized data) are detected by

Application "A" receives an E2E-protected speed (as a part of an event). In case of a corruption or a loss, this is detected by a periodic polling by application and by E2E checks (CRC and a stuck-at counter), reported by Communication Management by E2E result. As a result, the application could

enforce the safe state of its function, e.g. refusing to open tail gate.

<span id="page-13-1"></span>**[RS\_CM\_00202] Communication Management shall provide an API to the appli-**

*Description:* Application developers shall be able to query whether a certain event has been

*Rationale:* After subscribing to an event of a specific service instance, it shall be possible

<span id="page-13-2"></span>**[RS\_CM\_00203] Communication Management shall trigger the application on re-**

— AUTOSAR CONFIDENTIAL —

*Use Case:* Application "A" polls for the receiving of the power on event and is able to

access the corresponding data.

received from another application and read that data at the same time.

to receive events send by the server and access them in a polling-based style.

Document ID 716: AUTOSAR\_RS\_CommunicationManagement

communication, regardless of the bus used.

c*[\(RS\\_Main\\_01002,](#page-30-0) [RS\\_Main\\_00060,](#page-28-1) [RS\\_Main\\_00140,](#page-29-0) [RS\\_Main\\_00010\)](#page-28-2)*

service to all subscribed applications.

c*[\(RS\\_Main\\_01002,](#page-30-0) [RS\\_Main\\_00060,](#page-28-1) [RS\\_Main\\_00140\)](#page-29-0)*

**data using E2E protocol, hidden behind the event API.** d

Communication Management.

*Type:* draft

*Dependencies:* –

*Type:* draft

*Dependencies:* –

*Supporting Material:*

*Rationale:*

*Use Case:*

*Supporting Material:*

applications.

lock.

–

–

**cation to poll received events** d

–

c*[\(RS\\_Main\\_01002,](#page-30-0) [RS\\_Main\\_00060\)](#page-28-1)*

*Type:* draft

*Dependencies:* –

**ception of an event** d

*Supporting Material:*

14 of 32

Application developers shall be able to let the platform trigger the application when a new event has been received from another application. The platform shall not deliver the data directly, but instead provide a mechanism to read the

After subscribing to an event of a specific service instance, it shall be possible to receive events send by the server and access them in a event-based style

*Type:* draft

*Dependencies:* –

*Type:* draft

*Dependencies:* –

*Supporting Material:*

*Description:*

*Rationale:*

15 of 32

*Dependencies:* –

–

c*[\(RS\\_Main\\_01002,](#page-30-0) [RS\\_Main\\_00060\)](#page-28-1)*

–

c*[\(RS\\_Main\\_01002,](#page-30-0) [RS\\_Main\\_00060\)](#page-28-1)*

**gered on reception of an event.** d

information.

a safe state.

*Type:* draft

data upon request.

queue length and policy.

since the last polling.

queue length.

through triggering of a processing function.

able to access the corresponding data.

*Use Case:* Application "A" gets triggered whenever receiving the power on event and is

<span id="page-14-1"></span>**[RS\_CM\_00206] Communication Management shall queue received events** d

*Description:* Communication Management shall queue received events with configurable

*Rationale:* The application wants to ensure that it receives the last n events, n being the

*Use Case:* An application polls received events and wants to get the last n events received

<span id="page-14-0"></span>**[RS\_CM\_00224] Communication Management shall provide the E2E information to the application that polls received events and to the application that is trig-**

for safety-related and non-safety-related data.

*Use Case:* Application "A" polls gets invalid E2E check result and as a result it switches to

5

— AUTOSAR CONFIDENTIAL —

Communication Management shall provide the E2E information to the

application that polls received events and to the application that is triggered on reception of an event. This interface shall be cleanly encapsulated in the interface, so that the API usage is identical only with the exception of the E2E

In case of reception of invalid E2E check result, the application shall be able to perform an appropriate error handling. The access to the event data is identical

Document ID 716: AUTOSAR\_RS\_CommunicationManagement

*Description:*

*Rationale:*

*Supporting Material:*

4

<span id="page-15-1"></span>**[RS\_CM\_00211] Communication Management shall provide an interface to pro-**

*Description:* Application developers shall be able to provide methods which can be called by

*Rationale:* After offering a service, it shall be possible for other applications to call methods of the service and get the respective result.

*Use Case:* Application "A" calls the "getCurrentTime" method of the wall clock service

<span id="page-15-2"></span>**[RS\_CM\_00212] Communication Management shall provide an interface to call**

<span id="page-15-3"></span>**[RS\_CM\_00213] Communication Management shall provide an interface to call**

— AUTOSAR CONFIDENTIAL —

Document ID 716: AUTOSAR\_RS\_CommunicationManagement

Application developers shall be able to synchronously call methods provided by other applications. It is required that the result is available when the method call

After finding a service, it shall be possible for an application to call a method of the service as a synchronous service call: the calling application wants to wait

for the completion of the service method execution and have the result

Application "A" calls the "getCurrentTime" method of the wall clock service provided by application "B" and wants to stop processing until the result has

The provided E2E information shall be, for each event in the queue: E2E status, E2E state, and the sample. Note that in case applications are triggered, there may be a need of an application-level detection of timeouts. This is because in case of delay or loss, the event will not arrive and E2E check will not

*Supporting Material:*

<span id="page-15-0"></span>**4.2.2.3.2 Methods**

*Type:* draft

*Dependencies:* –

*Type:* draft

*Dependencies:* –

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

16 of 32

be performed.

**vide methods to other applications** d

c*[\(RS\\_Main\\_01002,](#page-30-0) [RS\\_Main\\_00060,](#page-28-1) [RS\\_Main\\_00010\)](#page-28-2)*

other applications.

provided by application "B".

available before continuing.

c*[\(RS\\_Main\\_01002,](#page-30-0) [RS\\_Main\\_00060,](#page-28-1) [RS\\_Main\\_00140\)](#page-29-0)*

c*[\(RS\\_Main\\_01002,](#page-30-0) [RS\\_Main\\_00060,](#page-28-1) [RS\\_Main\\_00140\)](#page-29-0)*

**methods of other applications synchronously** d

returns.

been received.

–

**service methods asynchronously** d

Application developers shall be able to asynchronously call methods provided by other applications. It is not required that the result is available when the method call returns. Either the calling application checks for the completion of the service method execution by itself or it is notified on the completion.

After finding a service, it shall be possible for an application to call a method of the service as an asynchronous service call: the calling application does not want to wait for the completion of the service method execution and continues

Application "A" calls the "getCurrentTime" method of the wall clock service provided by application "B" asynchronously and can do further processing until

the "getCurrentTime" method execution is finished.

<span id="page-16-0"></span>**[RS\_CM\_00400] Communication Management shall protect the transmission of**

*Description:* Communication Management shall, transparent to the application, protect the

It shall be ensured that communication failure modes introduced by the

are detected at the client side by Communication Management.

<span id="page-16-1"></span>**[RS\_CM\_00401] Communication Management shall provide the E2E information**

5

— AUTOSAR CONFIDENTIAL —

Communication Management shall provide the E2E information to the application that has received the request for the method call. This interface shall be cleanly encapsulated, so that the API usage is identical only with the

In case of reception of invalid E2E check result, the application shall be able to propagate detected E2E failure modes to the response data provided to the client. The access to the request data is identical for safety-related and

Document ID 716: AUTOSAR\_RS\_CommunicationManagement

communication bus (on the E2E-protected serialized request or response data)

transmission of methods using E2E protocol.

*Use Case:* E2E protected method calls in client-server based communication

c*[\(RS\\_Main\\_01002,](#page-30-0) [RS\\_Main\\_00060,](#page-28-1) [RS\\_Main\\_00010,](#page-28-2) [RS\\_Main\\_00140\)](#page-29-0)*

**to the application that is triggered to run the called service method.** d

exception of the E2E information.

non-safety-related data.

*Type:* draft

without the result available.

c*[\(RS\\_Main\\_01002,](#page-30-0) [RS\\_Main\\_00060,](#page-28-1) [RS\\_Main\\_00140\)](#page-29-0)*

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Description:*

*Rationale:*

17 of 32

*Dependencies:* –

*Dependencies:* –

–

**methods using E2E protocol.** d

–

*Type:* draft

*Dependencies:* –

*Type:* draft

4

<span id="page-17-0"></span>**[RS\_CM\_00402] Communication Management shall support a decision for apply-**

Communication Management shall provide the E2E information to the

on the E2E information if the called method will be applied or not.

<span id="page-17-2"></span>**[RS\_CM\_00225] Communication Management shall provide an interface to call**

to get any information about the service method execution.

<span id="page-17-1"></span>**[RS\_CM\_00214] Communication Management shall provide an interface to query**

— AUTOSAR CONFIDENTIAL —

independently of the method execution within "B".

service provided by application "B" and will continue its execution

application that has received the request for the method call and decide based

In case of reception of invalid E2E check result, the application shall be able to skip the received method call. Requests which have been corrupted during data transmission are not valid and could result in unintended results. The user

Application "B" provides a method and this method is called by application "A" and receives with the request invalid E2E check result and as a result the called

Application developers shall be able to call fire&forget methods provided by other applications for a "best effort" approach. The application is not expecting any kind of acknowledge or handshake from the provider of the service method. It even accepts, that the call will not even reach the provider of the service

After finding a service, it shall be possible for an application to call a method of the service as an fire&forget service call: the calling application does not want

Application "A" calls the "setCurrentTime" fire&forget method of the wall clock

Document ID 716: AUTOSAR\_RS\_CommunicationManagement

invalid E2E data are added to the response data

c*[\(RS\\_Main\\_01002,](#page-30-0) [RS\\_Main\\_00060,](#page-28-1) [RS\\_Main\\_00010\)](#page-28-2)*

of these results is not aware of this.

method is not applied

c*[\(RS\\_Main\\_01002,](#page-30-0) [RS\\_Main\\_00060,](#page-28-1) [RS\\_Main\\_00010\)](#page-28-2)*

c*[\(RS\\_Main\\_01002,](#page-30-0) [RS\\_Main\\_00060,](#page-28-1) [RS\\_Main\\_00140\)](#page-29-0)*

**the result of an asynchronously called service method** d

–

method.

–

**fire&forget service methods** d

*Type:* draft

**ing the method call based on E2E results.** d

Application "B" provides a method and this method is called by application "A" and receives with the request invalid E2E check result and as a result the same

The provided E2E information shall be E2E status, E2E state and object data.

*Use Case:*

*Supporting Material:*

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

18 of 32

*Dependencies:* –

*Type:* draft

*Dependencies:* –

Application developers shall be able to retrieve the result of an asynchronously called method. The method to query the result can be called at any time after the called method has returned: if it is called before completion of the service method execution, it returns instantly; if it is called after completion, it returns

Application "A" calls the "getCurrentTime" method of the wall clock service provided by application "B" asynchronously. After "getCurrentTime" method

*Rationale:* After calling a service method asynchronously, the application shall be able to

execution has completed, Application "A" accesses the result.

<span id="page-18-1"></span>**[RS\_CM\_00215] Communication Management shall trigger the application on**

*Description:* Application developers shall be able to let the platform trigger the application

*Rationale:* After asynchronously calling a method of a specific service instance, it shall be

when the result of an asynchronously called method is available.

is called to notify that the result of "getCurrentTime" is available.

<span id="page-18-0"></span>**[RS\_CM\_00403] Communication management shall provide an interface to detect delay of E2E protected service responses at the client side by supervision**

*Rationale:* A delayed response shall be detected and the application can apply a safety

5

— AUTOSAR CONFIDENTIAL —

possible to trigger a processing function on the availability of the method result.

Application "A" calls the "getCurrentTime" method of the wall clock service provided by application "B" asynchronously. After "getCurrentTime" method execution has completed, Application "A" a specific function of Application "A"

Communication management shall provide an interface to detect delayed service responses at the client side by supervision of a predefined response

Document ID 716: AUTOSAR\_RS\_CommunicationManagement

*Type:* draft

*Dependencies:* –

*Type:* draft

*Dependencies:* –

*Type:* draft

*Dependencies:* –

*Use Case:*

*Supporting Material:*

*Description:*

19 of 32

–

c*[\(RS\\_Main\\_01002,](#page-30-0) [RS\\_Main\\_00060\)](#page-28-1)*

–

c*[\(RS\\_Main\\_01002,](#page-30-0) [RS\\_Main\\_00060\)](#page-28-1)*

**of a predefined response deadline.** d

deadline.

related error reaction.

providing the result.

get the result of this service method.

**completion of an asynchronously called service method** d

*Description:*

*Use Case:*

*Supporting Material:*

4

<span id="page-19-1"></span>**[RS\_CM\_00404] Communication Management shall provide the E2E information to the application that is triggered after completion of a called service method.** d

Communication Management shall provide the E2E information to the

state, E2E counter, Data ID, CRC, hash over the deserialized object.

invalid E2E check result and as a result it switches to a safe state.

<span id="page-19-2"></span>**[RS\_CM\_00216] Communication Management shall provide an interface which aggregates methods to receive a notification on a changed field value as well as**

*Rationale:* To access properties held in a central location it is necessary to be able to

identical for safety-related and non-safety-related data.

*Use Case:* Application "A" requests a method call and receives with the response an

stop waiting for a response.

c*[\(RS\\_Main\\_01002,](#page-30-0) [RS\\_Main\\_00060,](#page-28-1) [RS\\_Main\\_00010\)](#page-28-2)*

**explicitly getting and setting the field value** d

requirements.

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

c*[\(RS\\_Main\\_01002,](#page-30-0) [RS\\_Main\\_00060,](#page-28-1) [RS\\_Main\\_00010,](#page-28-2) [RS\\_Main\\_00140\)](#page-29-0)*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

<span id="page-19-0"></span>**4.2.2.3.3 Fields**

*Type:* draft

*Dependencies:* –

*Description:*

*Use Case:*

20 of 32

*Dependencies:* –

*Type:* draft

–

4

<span id="page-20-2"></span>**[RS\_CM\_00227] Communication Management shall trigger the application on re-**

a mechanism to read the data upon request.

*Use Case:* A consumer of sensor data gets triggered on reception of a modified update

<span id="page-20-0"></span>**[RS\_CM\_00217] Communication Management shall provide a method to re-**

*Description:* Communication Management shall provide a method to remotely set the field

<span id="page-20-1"></span>**[RS\_CM\_00218] Communication Management shall provide a method to re-**

*Description:* Communication Management shall provide a method to remotely get the field

5

— AUTOSAR CONFIDENTIAL —

Document ID 716: AUTOSAR\_RS\_CommunicationManagement

*Rationale:* The application wants to change the value of a field provided by another

*Use Case:* A consumer of sensor data would like to modify the update rate.

Application developers shall be able to let the platform trigger the application when a new notification on field value change has been received from another application. The platform shall not deliver the data directly, but instead provide

It shall be possible to receive notifications on field value change sent by the server and access them in a event-based style through triggering of a

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

*Type:* draft

*Dependencies:* –

–

c*[\(RS\\_Main\\_01002,](#page-30-0) [RS\\_Main\\_00060\)](#page-28-1)*

**ception of a notification on field value change** d

processing function.

rate.

–

c*[\(RS\\_Main\\_01002,](#page-30-0) [RS\\_Main\\_00060\)](#page-28-1)*

value.

–

c*[\(RS\\_Main\\_01002,](#page-30-0) [RS\\_Main\\_00060\)](#page-28-1)*

value.

**motely get the field value** d

*Type:* draft

application.

**motely set the field value** d

*Type:* draft

*Dependencies:* –

*Supporting Material:*

21 of 32

4

*Use Case:* A consumer of sensor data would like to know the sensor's current update rate.

<span id="page-21-0"></span>**[RS\_CM\_00219] Communication Management shall provide an interface which aggregates methods to send a notification on value change and to register a get**

> The interface shall aggregate the methods to send a notification on value change, and to register a get and set function for the field value. It shall also be possible to aggregate any non-empty subset of these methods. In case the method to send a notification is included in the aggregation the event shall provide the field value to the client immediately after the first subscription.

To share properties held in a central location with multiple consumers the providing application shall offer methods to query the current property value,

also provides methods to the consumers to query and modify the update rate.

modify the value and notify all consumers of changes to the value.

*Use Case:* The provider of sensor data notifies the consumers about the update rate. It

<span id="page-21-2"></span>**[RS\_CM\_00226] Communication Management shall provide a method to send**

*Description:* Application developers shall be able to send notifications on change of a field

*Use Case:* A provider of sensor data notifies the consumers that the current update rate

<span id="page-21-1"></span>**[RS\_CM\_00220] Communication Management shall trigger the set method of the**

— AUTOSAR CONFIDENTIAL —

Document ID 716: AUTOSAR\_RS\_CommunicationManagement

To share properties held in a central location with multiple consumers the providing application shall be able to notify all consumers of changes to the

*Rationale:* The application wants to know the value of a field provided by another

application.

–

c*[\(RS\\_Main\\_01002,](#page-30-0) [RS\\_Main\\_00060\)](#page-28-1)*

**and set function for the field value** d

–

c*[\(RS\\_Main\\_01002,](#page-30-0) [RS\\_Main\\_00060\)](#page-28-1)*

value.

–

c*[\(RS\\_Main\\_01002,](#page-30-0) [RS\\_Main\\_00060\)](#page-28-1)*

**application which provides the field** d

has changed.

**notifications on data change to other applications** d

value to other applications.

*Dependencies:* –

*Type:* draft

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

22 of 32

*Dependencies:* –

*Type:* draft

*Dependencies:* –

*Description:* Communication Management shall trigger the set method of the application

*Use Case:* A provider of sensor data offers the consumers a method to modify the current

<span id="page-22-2"></span>**[RS\_CM\_00221] Communication Management shall trigger the get method of the**

*Description:* Communication Management shall trigger the get method of the application

*Use Case:* A provider of sensor data offers the consumers a method to query the current

<span id="page-22-3"></span>**[RS\_CM\_00300] The Communication Management shall provide a framework to**

5

— AUTOSAR CONFIDENTIAL —

The Communication Management shall provide a framework to support RESTful communication where there is no information about clients tracked by

RESTful communication is stateless by it's nature. The server application does not track any state of its clients. To get a detailed introduction of the RESTful

Document ID 716: AUTOSAR\_RS\_CommunicationManagement

**support the RESTful communication paradigm introduced by [\[3\]](#page-31-3).** d

communication paradigm see [\[3\]](#page-31-3).

When other applications query the current value of a field the Communication

Management shall trigger the respective get method of the providing

When other applications want to modify the current value of a field the Communication Management shall trigger the respective set method of the

which provides the field.

providing application.

which provides the field.

update rate.

–

c*[\(RS\\_Main\\_01002,](#page-30-0) [RS\\_Main\\_00060\)](#page-28-1)*

**application which provides the field** d

application.

update rate.

<span id="page-22-1"></span>**4.2.3.1 Communication between applications**

the server.

–

c*[\(RS\\_Main\\_01002,](#page-30-0) [RS\\_Main\\_00060\)](#page-28-1)*

<span id="page-22-0"></span>**4.2.3 RESTful Communication**

*Type:* draft

*Description:*

*Rationale:*

23 of 32

*Type:* draft

*Dependencies:* –

*Type:* draft

*Dependencies:* –

*Rationale:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

4

<span id="page-23-1"></span>**[RS\_CM\_00301] The Communication Management shall provide an abstraction**

This abstraction is needed to ensure portability of the adaptive applications. For example, the same RESTful adaptive application can be used with HTTP/1.1 or

*Description:* The Communication Management shall provide an abstraction of network

a IPC binding without changing any application code.

<span id="page-23-0"></span>**[RS\_CM\_00304] The Communication Management shall support URIs according**

*Description:* An (relative) URI shall act as a global identifier to data. The URI shall use the

<span id="page-23-2"></span>**[RS\_CM\_00309] The Communication Management shall provide a way to match**

— AUTOSAR CONFIDENTIAL —

Document ID 716: AUTOSAR\_RS\_CommunicationManagement

Individual resources are identified in requests using URIs as resource identifiers. The resources themselves are conceptually separate from the representations that are returned to the client. For example, the server does not send its database, but rather, some HTML, XML or JSON that represents

protocols for RESTful services.

*Use Case:* Exchange data in a data-oriented way between adaptive applications.

*Dependencies:* –

*Type:* draft

*Dependencies:* –

*Type:* draft

*Dependencies:* –

–

c*[\(RS\\_Main\\_00140,](#page-29-0) [RS\\_Main\\_01003\)](#page-30-1)*

**of network protocols for RESTful services.** d

*Use Case:* Portability of adaptive applications.

syntax of RFC3986 [\[4\]](#page-31-4)

some database records.

**requests to corresponding server handlers and vice versa.** d

*Use Case:* Identify RESTful service resources.

–

c*[\(RS\\_Main\\_00060,](#page-28-1) [RS\\_Main\\_00140\)](#page-29-0)*

–

c*[\(RS\\_Main\\_00140,](#page-29-0) [RS\\_Main\\_00505\)](#page-29-2)*

**to RFC3986 [\[4\]](#page-31-4) to identify data.** d

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

24 of 32

For each client request there may be an own function on server side which handles the request. The client side shall be able to match the response to the

For each client request there may be an own function on server side which handles the request. The server shall be able to register multiple handler

*Use Case:* Routing of RESTful requests to functions implemented by an RESTful adaptive

<span id="page-24-1"></span>**[RS\_CM\_00310] The Communication Management shall provide an interface to**

*Use Case:* Routing of RESTful requests to functions implemented by an RESTful adaptive

<span id="page-24-2"></span>**[RS\_CM\_00311] The Communication Management shall provide type aliases for**

*Rationale:* Standard C++ components may be critical in terms of resource control and safety. Therefore an abstraction shall be present.

<span id="page-24-3"></span>**[RS\_CM\_00302] The Communication Management shall provide the means to**

— AUTOSAR CONFIDENTIAL —

Document ID 716: AUTOSAR\_RS\_CommunicationManagement

**offer RESTful services via multiple network protocols simultaneously.** d

*Type:* draft

*Rationale:* – *Dependencies:* –

c*[\(RS\\_Main\\_00140\)](#page-29-0)*

**install request handlers.** d

*Type:* draft

*Rationale:* – *Dependencies:* –

*Type:* draft

*Dependencies:* – *Use Case:* –

<span id="page-24-0"></span>**4.2.3.2 Network binding**

previously send request.

application.

functions.

application.

**abstraction of standard C++ components.** d

–

c*[\(RS\\_Main\\_00060,](#page-28-1) [RS\\_Main\\_00140\)](#page-29-0)*

–

c*[\(RS\\_Main\\_00060,](#page-28-1) [RS\\_Main\\_00140\)](#page-29-0)*

–

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

*Description:*

*Supporting Material:*

25 of 32

*Description:* The Communication Management shall provide the means to offer RESTful services via multiple network protocols simultaneously. *Rationale:* An adaptive server application can offer it's RESTful service over multiple network bindings at the same time (e.g. IPC and HTTP/1.1).

*Use Case:* Use different network bindings for the same adaptive server application at the

<span id="page-25-2"></span>**[RS\_CM\_00314] The Communication Management shall provide Websockets to**

*Description:* The event-based communication between RESTful services shall be realized with the Websocket protocol. See RFC 6455 [\[5\]](#page-31-5) for details.

*Use Case:* Transport RESTful events between adaptive applications located on different

<span id="page-25-0"></span>**[RS\_CM\_00312] The Communication Management shall provide HTTP/1.1 to**

*Description:* The communication between RESTful services shall be realized with the HTTP/1.1 protocol. See RFC 2616 [\[6\]](#page-31-6) for details.

*Use Case:* Transport RESTful requests and replies between adaptive applications located

<span id="page-25-1"></span>**[RS\_CM\_00313] The Communication Management shall provide a JSON-based**

— AUTOSAR CONFIDENTIAL —

Document ID 716: AUTOSAR\_RS\_CommunicationManagement

**serialization for the payload of RESTful requests and responses.** d

*Type:* draft

*Dependencies:* –

*Type:* draft

*Rationale:* – *Dependencies:* –

*Type:* draft

*Dependencies:* –

c*[\(RS\\_Main\\_00505\)](#page-29-2)*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

26 of 32

*Supporting Material:*

same time.

machines.

**transport RESTful requests and responses.** d

on different machines.

–

c*[\(RS\\_Main\\_00505,](#page-29-2) [RS\\_Main\\_01007\)](#page-30-2)*

–

–

c*[\(RS\\_Main\\_00140,](#page-29-0) [RS\\_Main\\_00505\)](#page-29-2)*

**establish event communication.** d

*Description:* The RESTful communication shall use JSON to de/serialize the payload. See

<span id="page-26-1"></span>**[RS\_CM\_00305] The Communication Management shall represent data as an tree**

*Description:* All data shall be represented to the adaptive application as an Object in an

*Rationale:* The Object Graph represents the data in a tree-like structure which can be traversed and manipulated by RESTful adaptive applications.

<span id="page-26-2"></span>**[RS\_CM\_00306] The Communication Management shall provide an Object Graph**

<span id="page-26-3"></span>**[RS\_CM\_00307] The Communication Management shall provide an Object Graph**

— AUTOSAR CONFIDENTIAL —

Document ID 716: AUTOSAR\_RS\_CommunicationManagement

*Description:* The Object Graph shall be independent of the used serialization format. *Rationale:* The Object Graph shall be able to represent any tree-like data structure.

*Use Case:* Abstraction of the used payload format (e.g. JSON or XML).

*Use Case:* Abstraction of the used payload format (e.g. JSON or XML).

*Use Case:* Transfer RESTful data payload between adaptive applications.

RFC 7159 [\[7\]](#page-31-7) for details.

tree-like Object Graph

**which is independent of the used serialization format.** d

*Type:* draft

*Rationale:* – *Dependencies:* –

–

c*[\(RS\\_Main\\_00505,](#page-29-2) [RS\\_Main\\_01007\)](#page-30-2)*

–

c*[\(RS\\_Main\\_00140,](#page-29-0) [RS\\_Main\\_01003\)](#page-30-1)*

–

**where each Object is strongly typed.** d

<span id="page-26-0"></span>**4.2.3.3 Data representation**

*Type:* draft

*Dependencies:* –

*Type:* draft

*Dependencies:* –

c*[\(RS\\_Main\\_00140\)](#page-29-0)*

*Supporting Material:*

27 of 32

*Supporting Material:*

**of objects.** d

*Supporting Material:*

*Type:* draft

*Type:* draft

*Rationale:* – *Dependencies:* –

*Supporting Material:*

28 of 32

–

c*[\(RS\\_Main\\_00140,](#page-29-0) [RS\\_Main\\_01003\)](#page-30-1)*

**and manipulate the Object Graph** d

–

*Rationale:* – *Dependencies:* –

*Supporting Material:*

*Description:* Every Object in the Object Graph shall be strongly typed.

*Use Case:* Abstraction of the used payload format (e.g. JSON or XML)

*Description:* The Object Graph shall be modifiable by the applications

*Use Case:* Abstraction of the used payload format (e.g. JSON or XML)

c*[\(RS\\_Main\\_00060,](#page-28-1) [RS\\_Main\\_00140,](#page-29-0) [RS\\_Main\\_01003\)](#page-30-1)*

<span id="page-27-0"></span>**4.3 Non-Functional Requirements (Qualities)**

<span id="page-27-1"></span>**[RS\_CM\_00308] The Communication Management shall provide methods to read**

— AUTOSAR CONFIDENTIAL —

Document ID 716: AUTOSAR\_RS\_CommunicationManagement

The following table references the AUTOSAR main requirements specified in [\[8\]](#page-31-8) and

**Feature Description Satisfied by**

interface for communication between Applications

— AUTOSAR CONFIDENTIAL —

Document ID 716: AUTOSAR\_RS\_CommunicationManagement

<span id="page-28-2"></span>**[RS\_Main\_00010]** AUTOSAR shall support the development of safety

<span id="page-28-1"></span>**[RS\_Main\_00060]** AUTOSAR shall provide a standardized software

related systems

<span id="page-28-0"></span>**5 Requirements Tracing**

links to the fulfillment of these.

29 of 32

AUTOSAR AP Release 19-03

[\[RS\\_CM\\_00205\]](#page-9-0) [\[RS\\_CM\\_00222\]](#page-9-1) [\[RS\\_CM\\_00223\]](#page-13-0) [\[RS\\_CM\\_00224\]](#page-14-0) [\[RS\\_CM\\_00400\]](#page-16-0) [\[RS\\_CM\\_00401\]](#page-16-1) [\[RS\\_CM\\_00402\]](#page-17-0) [\[RS\\_CM\\_00403\]](#page-18-0) [\[RS\\_CM\\_00404\]](#page-19-1)

[\[RS\\_CM\\_00001\]](#page-6-4) [\[RS\\_CM\\_00002\]](#page-7-0) [\[RS\\_CM\\_00003\]](#page-7-1) [\[RS\\_CM\\_00101\]](#page-10-1) [\[RS\\_CM\\_00102\]](#page-10-2) [\[RS\\_CM\\_00103\]](#page-11-0) [\[RS\\_CM\\_00104\]](#page-11-1) [\[RS\\_CM\\_00105\]](#page-12-2) [\[RS\\_CM\\_00106\]](#page-11-2) [\[RS\\_CM\\_00107\]](#page-12-3) [\[RS\\_CM\\_00201\]](#page-12-4) [\[RS\\_CM\\_00202\]](#page-13-1) [\[RS\\_CM\\_00203\]](#page-13-2) [\[RS\\_CM\\_00206\]](#page-14-1) [\[RS\\_CM\\_00211\]](#page-15-1) [\[RS\\_CM\\_00212\]](#page-15-2) [\[RS\\_CM\\_00213\]](#page-15-3) [\[RS\\_CM\\_00214\]](#page-17-1) [\[RS\\_CM\\_00215\]](#page-18-1) [\[RS\\_CM\\_00216\]](#page-19-2) [\[RS\\_CM\\_00217\]](#page-20-0) [\[RS\\_CM\\_00218\]](#page-20-1) [\[RS\\_CM\\_00219\]](#page-21-0) [\[RS\\_CM\\_00220\]](#page-21-1) [\[RS\\_CM\\_00221\]](#page-22-2) [\[RS\\_CM\\_00223\]](#page-13-0) [\[RS\\_CM\\_00224\]](#page-14-0) [\[RS\\_CM\\_00225\]](#page-17-2) [\[RS\\_CM\\_00226\]](#page-21-2) [\[RS\\_CM\\_00227\]](#page-20-2) [\[RS\\_CM\\_00304\]](#page-23-0) [\[RS\\_CM\\_00308\]](#page-27-1) [\[RS\\_CM\\_00310\]](#page-24-1) [\[RS\\_CM\\_00311\]](#page-24-2) [\[RS\\_CM\\_00400\]](#page-16-0) [\[RS\\_CM\\_00401\]](#page-16-1) [\[RS\\_CM\\_00402\]](#page-17-0) [\[RS\\_CM\\_00403\]](#page-18-0) [\[RS\\_CM\\_00404\]](#page-19-1)

<span id="page-29-0"></span>**[RS\_Main\_00140]** AUTOSAR shall provide network independent

communication mechanisms for applications

<span id="page-29-2"></span>**[RS\_Main\_00505]** No description [\[RS\\_CM\\_00301\]](#page-23-1)

<span id="page-29-1"></span>**[RS\_Main\_01001]** AUTOSAR shall support intra ECU communication [\[RS\\_CM\\_00204\]](#page-8-3)

— AUTOSAR CONFIDENTIAL —

Document ID 716: AUTOSAR\_RS\_CommunicationManagement

30 of 32

AUTOSAR AP Release 19-03

[\[RS\\_CM\\_00101\]](#page-10-1) [\[RS\\_CM\\_00102\]](#page-10-2) [\[RS\\_CM\\_00103\]](#page-11-0) [\[RS\\_CM\\_00104\]](#page-11-1) [\[RS\\_CM\\_00105\]](#page-12-2) [\[RS\\_CM\\_00106\]](#page-11-2) [\[RS\\_CM\\_00107\]](#page-12-3) [\[RS\\_CM\\_00200\]](#page-8-2) [\[RS\\_CM\\_00201\]](#page-12-4) [\[RS\\_CM\\_00204\]](#page-8-3) [\[RS\\_CM\\_00211\]](#page-15-1) [\[RS\\_CM\\_00212\]](#page-15-2) [\[RS\\_CM\\_00213\]](#page-15-3) [\[RS\\_CM\\_00222\]](#page-9-1) [\[RS\\_CM\\_00223\]](#page-13-0) [\[RS\\_CM\\_00225\]](#page-17-2) [\[RS\\_CM\\_00300\]](#page-22-3) [\[RS\\_CM\\_00301\]](#page-23-1) [\[RS\\_CM\\_00302\]](#page-24-3) [\[RS\\_CM\\_00304\]](#page-23-0) [\[RS\\_CM\\_00305\]](#page-26-1) [\[RS\\_CM\\_00306\]](#page-26-2) [\[RS\\_CM\\_00307\]](#page-26-3) [\[RS\\_CM\\_00308\]](#page-27-1) [\[RS\\_CM\\_00309\]](#page-23-2) [\[RS\\_CM\\_00310\]](#page-24-1) [\[RS\\_CM\\_00311\]](#page-24-2) [\[RS\\_CM\\_00315\]](#page-8-4) [\[RS\\_CM\\_00400\]](#page-16-0) [\[RS\\_CM\\_00403\]](#page-18-0)

[\[RS\\_CM\\_00302\]](#page-24-3) [\[RS\\_CM\\_00312\]](#page-25-0) [\[RS\\_CM\\_00313\]](#page-25-1) [\[RS\\_CM\\_00314\]](#page-25-2)

<span id="page-30-0"></span>**[RS\_Main\_01002]** AUTOSAR shall support service-oriented communication

<span id="page-30-1"></span>**[RS\_Main\_01003]** AUTOSAR shall support data-oriented communication

31 of 32

<span id="page-30-2"></span>**[RS\_Main\_01007]** AUTOSAR communication shall assure quality of service on communication

— AUTOSAR CONFIDENTIAL —

Document ID 716: AUTOSAR\_RS\_CommunicationManagement

AUTOSAR AP Release 19-03

[\[RS\\_CM\\_00101\]](#page-10-1) [\[RS\\_CM\\_00102\]](#page-10-2) [\[RS\\_CM\\_00103\]](#page-11-0) [\[RS\\_CM\\_00104\]](#page-11-1) [\[RS\\_CM\\_00105\]](#page-12-2) [\[RS\\_CM\\_00106\]](#page-11-2) [\[RS\\_CM\\_00107\]](#page-12-3) [\[RS\\_CM\\_00201\]](#page-12-4) [\[RS\\_CM\\_00202\]](#page-13-1) [\[RS\\_CM\\_00203\]](#page-13-2) [\[RS\\_CM\\_00205\]](#page-9-0) [\[RS\\_CM\\_00206\]](#page-14-1) [\[RS\\_CM\\_00211\]](#page-15-1) [\[RS\\_CM\\_00212\]](#page-15-2) [\[RS\\_CM\\_00213\]](#page-15-3) [\[RS\\_CM\\_00214\]](#page-17-1) [\[RS\\_CM\\_00215\]](#page-18-1) [\[RS\\_CM\\_00216\]](#page-19-2) [\[RS\\_CM\\_00217\]](#page-20-0) [\[RS\\_CM\\_00218\]](#page-20-1) [\[RS\\_CM\\_00219\]](#page-21-0) [\[RS\\_CM\\_00220\]](#page-21-1) [\[RS\\_CM\\_00221\]](#page-22-2) [\[RS\\_CM\\_00223\]](#page-13-0) [\[RS\\_CM\\_00224\]](#page-14-0) [\[RS\\_CM\\_00225\]](#page-17-2) [\[RS\\_CM\\_00226\]](#page-21-2) [\[RS\\_CM\\_00227\]](#page-20-2) [\[RS\\_CM\\_00400\]](#page-16-0) [\[RS\\_CM\\_00401\]](#page-16-1) [\[RS\\_CM\\_00402\]](#page-17-0) [\[RS\\_CM\\_00403\]](#page-18-0) [\[RS\\_CM\\_00404\]](#page-19-1)

[\[RS\\_CM\\_00300\]](#page-22-3) [\[RS\\_CM\\_00305\]](#page-26-1) [\[RS\\_CM\\_00307\]](#page-26-3) [\[RS\\_CM\\_00308\]](#page-27-1)

[\[RS\\_CM\\_00313\]](#page-25-1) [\[RS\\_CM\\_00314\]](#page-25-2)

<span id="page-31-0"></span>**6 References**

<span id="page-31-2"></span>[2] Glossary

tures

32 of 32

[8] Main Requirements

AUTOSAR\_RS\_Main

<span id="page-31-1"></span>[1] Standardization Template

AUTOSAR\_TR\_Glossary

<span id="page-31-6"></span>[5] RFC 6455, The WebSocket Protocol

AUTOSAR\_TPS\_StandardizationTemplate

<span id="page-31-3"></span>[3] REST: Architectural Styles and the Design of Network-based Software Architec-

<span id="page-31-8"></span>[7] RFC 7159, The JavaScript Object Notation (JSON) Data Interchange Format

— AUTOSAR CONFIDENTIAL —

Document ID 716: AUTOSAR\_RS\_CommunicationManagement

<span id="page-31-5"></span><span id="page-31-4"></span>[4] RFC 3986, Uniform Resource Identifier (URI): Generic Syntax

<span id="page-31-7"></span>[6] RFC 2616, Hypertext Transfer Protocol – HTTP/1.1