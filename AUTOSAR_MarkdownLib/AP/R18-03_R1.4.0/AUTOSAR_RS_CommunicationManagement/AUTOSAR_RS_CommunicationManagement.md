• Automatic Reconnection of Proxies

• E2E Protection of Methods • REST Network Binding • Minor changes and bugfixes

• Introduction of E2E protected

• Minor changes and bugfixes

Document ID 716: AUTOSAR\_RS\_CommunicationManagement

• Introduction of Fields

• Introduction of RESTful

communication

communication • Queuing of events

Initial release

**Document Title** Requirements on Communication Management

**Document Change History**

— AUTOSAR CONFIDENTIAL —

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 716

**Document Status** Final

**Part of Standard Release** 18-03

2018-03-29 18-03

2017-10-27 17-10

2017-03-31 17-03

1 of 28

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

2 of 28

writing from the publisher.

[1 Scope of this document](#page-3-0) 4

[2 Conventions to be used](#page-4-0) 5

[3 Terms, acronyms and abbreviations](#page-5-0) 6

[4 Functional overview](#page-6-0) 7

[5 Requirements traceability](#page-7-0) 8

[6 Requirements specification](#page-10-0) 11

[7 References](#page-27-0) 28

— AUTOSAR CONFIDENTIAL —

Document ID 716: AUTOSAR\_RS\_CommunicationManagement

[6.1 General requirements](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [6.2 Communication between applications](#page-11-0) . . . . . . . . . . . . . . . . . . . 12 [6.3 Service discovery](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [6.4 Communication](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [6.4.1 Events](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [6.4.2 Methods](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [6.4.3 Fields](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [6.5 RESTful Communication](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 23

**Table of Contents**

3 of 28

This document specifies requirements on Communication Management of the

— AUTOSAR CONFIDENTIAL —

Document ID 716: AUTOSAR\_RS\_CommunicationManagement

<span id="page-3-0"></span>**1 Scope of this document**

AUTOSAR Adaptive Platform.

4 of 28

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceabil-

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

— AUTOSAR CONFIDENTIAL —

Document ID 716: AUTOSAR\_RS\_CommunicationManagement

<span id="page-4-0"></span>**2 Conventions to be used**

ity [\[1\]](#page-27-1).

5 of 28

Traceability [\[1\]](#page-27-1).

<span id="page-5-0"></span>**3 Terms, acronyms and abbreviations**

**Terms: Description:**

sary [\[2\]](#page-27-2).

6 of 28

The glossary below includes terms, acronyms and abbreviations relevant to AP\_RS\_CommunicationManagement that are not included in the AUTOSAR Glos-

Fully qualified service ID A fully qualified name of a service used as a system-wide unique

Data ID A unique identifier of an instance of data transmitted. In case of

— AUTOSAR CONFIDENTIAL —

Document ID 716: AUTOSAR\_RS\_CommunicationManagement

identifier, e.g. 'com.someOEM.adas.collisionwarner'.

events, this maps to a specific instance of an event.

The AUTOSAR Adaptive Platform Communication Management provides services for the network and protocol independent communication between applications. This doc-

**–** On-wire protocol for inter-ECU and inter-machine data communication to

**–** On-wire protocol for inter-ECU and inter-machine service discovery

The AUTOSAR Adaptive Platform Communication Management provides requirments for the safety mechanisms related to the communication, precisely for the E2E super-

— AUTOSAR CONFIDENTIAL —

Document ID 716: AUTOSAR\_RS\_CommunicationManagement

• Configuration of middleware for communication aspects (register services)

vision. They are spread across several sections in this document.

<span id="page-6-0"></span>**4 Functional overview**

• Service discovery

**–** Service registry

**–** Scope

7 of 28

ument therefore includes requirements on

• Communication between applications

**–** Signature of the communication API

**–** Behavior of the communication API

classic and adaptive platform

<span id="page-7-0"></span>**5 Requirements traceability**

links to the fulfillment of these.

8 of 28

The following table references the AUTOSAR main requirements specified in [\[3\]](#page-27-3) and

**Feature Description Satisfied by**

interface for communication between Applications

— AUTOSAR CONFIDENTIAL —

Document ID 716: AUTOSAR\_RS\_CommunicationManagement

<span id="page-7-2"></span>**[RS\_Main\_00010]** AUTOSAR shall support the development of safety

<span id="page-7-1"></span>**[RS\_Main\_00060]** AUTOSAR shall provide a standardized software

related systems.

AUTOSAR AP Release 18-03

[\[RS\\_CM\\_00205\]](#page-12-0) [\[RS\\_CM\\_00222\]](#page-12-1) [\[RS\\_CM\\_00223\]](#page-15-2) [\[RS\\_CM\\_00224\]](#page-16-0) [\[RS\\_CM\\_00400\]](#page-18-0) [\[RS\\_CM\\_00401\]](#page-18-1) [\[RS\\_CM\\_00402\]](#page-18-2) [\[RS\\_CM\\_00403\]](#page-20-1) [\[RS\\_CM\\_00404\]](#page-20-2)

[\[RS\\_CM\\_00001\]](#page-10-2) [\[RS\\_CM\\_00002\]](#page-10-3) [\[RS\\_CM\\_00003\]](#page-10-4) [\[RS\\_CM\\_00101\]](#page-13-1) [\[RS\\_CM\\_00102\]](#page-13-2) [\[RS\\_CM\\_00103\]](#page-13-3) [\[RS\\_CM\\_00104\]](#page-13-4) [\[RS\\_CM\\_00105\]](#page-14-0) [\[RS\\_CM\\_00106\]](#page-14-1) [\[RS\\_CM\\_00107\]](#page-14-2) [\[RS\\_CM\\_00201\]](#page-15-3) [\[RS\\_CM\\_00202\]](#page-15-4) [\[RS\\_CM\\_00203\]](#page-16-1) [\[RS\\_CM\\_00206\]](#page-16-2) [\[RS\\_CM\\_00211\]](#page-17-1) [\[RS\\_CM\\_00212\]](#page-17-2) [\[RS\\_CM\\_00213\]](#page-17-3) [\[RS\\_CM\\_00214\]](#page-19-0) [\[RS\\_CM\\_00215\]](#page-19-1) [\[RS\\_CM\\_00216\]](#page-20-3) [\[RS\\_CM\\_00217\]](#page-21-0) [\[RS\\_CM\\_00218\]](#page-21-1) [\[RS\\_CM\\_00219\]](#page-21-2) [\[RS\\_CM\\_00220\]](#page-22-1) [\[RS\\_CM\\_00221\]](#page-22-2) [\[RS\\_CM\\_00223\]](#page-15-2) [\[RS\\_CM\\_00224\]](#page-16-0) [\[RS\\_CM\\_00225\]](#page-19-2) [\[RS\\_CM\\_00304\]](#page-23-0) [\[RS\\_CM\\_00308\]](#page-24-0) [\[RS\\_CM\\_00310\]](#page-25-0) [\[RS\\_CM\\_00311\]](#page-25-1) [\[RS\\_CM\\_00400\]](#page-18-0) [\[RS\\_CM\\_00401\]](#page-18-1) [\[RS\\_CM\\_00402\]](#page-18-2) [\[RS\\_CM\\_00403\]](#page-20-1) [\[RS\\_CM\\_00404\]](#page-20-2)

<span id="page-8-0"></span>**[RS\_Main\_00140]** AUTOSAR shall provide network independent

communication mechanisms for applications

<span id="page-8-2"></span>**[RS\_Main\_00505]** No description [\[RS\\_CM\\_00301\]](#page-23-1)

<span id="page-8-1"></span>**[RS\_Main\_01001]** AUTOSAR shall support intra ECU communication [\[RS\\_CM\\_00204\]](#page-11-2)

— AUTOSAR CONFIDENTIAL —

Document ID 716: AUTOSAR\_RS\_CommunicationManagement

9 of 28

AUTOSAR AP Release 18-03

[\[RS\\_CM\\_00101\]](#page-13-1) [\[RS\\_CM\\_00102\]](#page-13-2) [\[RS\\_CM\\_00103\]](#page-13-3) [\[RS\\_CM\\_00104\]](#page-13-4) [\[RS\\_CM\\_00105\]](#page-14-0) [\[RS\\_CM\\_00106\]](#page-14-1) [\[RS\\_CM\\_00107\]](#page-14-2) [\[RS\\_CM\\_00200\]](#page-11-1) [\[RS\\_CM\\_00201\]](#page-15-3) [\[RS\\_CM\\_00204\]](#page-11-2) [\[RS\\_CM\\_00211\]](#page-17-1) [\[RS\\_CM\\_00212\]](#page-17-2) [\[RS\\_CM\\_00213\]](#page-17-3) [\[RS\\_CM\\_00222\]](#page-12-1) [\[RS\\_CM\\_00223\]](#page-15-2) [\[RS\\_CM\\_00225\]](#page-19-2) [\[RS\\_CM\\_00300\]](#page-22-3) [\[RS\\_CM\\_00301\]](#page-23-1) [\[RS\\_CM\\_00302\]](#page-23-2) [\[RS\\_CM\\_00304\]](#page-23-0) [\[RS\\_CM\\_00305\]](#page-23-3) [\[RS\\_CM\\_00306\]](#page-24-1) [\[RS\\_CM\\_00307\]](#page-24-2) [\[RS\\_CM\\_00308\]](#page-24-0) [\[RS\\_CM\\_00309\]](#page-24-3) [\[RS\\_CM\\_00310\]](#page-25-0) [\[RS\\_CM\\_00311\]](#page-25-1) [\[RS\\_CM\\_00315\]](#page-11-3) [\[RS\\_CM\\_00400\]](#page-18-0) [\[RS\\_CM\\_00403\]](#page-20-1)

[\[RS\\_CM\\_00302\]](#page-23-2) [\[RS\\_CM\\_00312\]](#page-25-2) [\[RS\\_CM\\_00313\]](#page-25-3) [\[RS\\_CM\\_00314\]](#page-26-0)

<span id="page-9-0"></span>**[RS\_Main\_01002]** AUTOSAR shall support service-oriented communication

<span id="page-9-1"></span>**[RS\_Main\_01003]** AUTOSAR shall support data-oriented communication

10 of 28

<span id="page-9-2"></span>**[RS\_Main\_01007]** AUTOSAR communication shall assure quality of service on communication

— AUTOSAR CONFIDENTIAL —

Document ID 716: AUTOSAR\_RS\_CommunicationManagement

AUTOSAR AP Release 18-03

[\[RS\\_CM\\_00101\]](#page-13-1) [\[RS\\_CM\\_00102\]](#page-13-2) [\[RS\\_CM\\_00103\]](#page-13-3) [\[RS\\_CM\\_00104\]](#page-13-4) [\[RS\\_CM\\_00105\]](#page-14-0) [\[RS\\_CM\\_00106\]](#page-14-1) [\[RS\\_CM\\_00107\]](#page-14-2) [\[RS\\_CM\\_00201\]](#page-15-3) [\[RS\\_CM\\_00202\]](#page-15-4) [\[RS\\_CM\\_00203\]](#page-16-1) [\[RS\\_CM\\_00205\]](#page-12-0) [\[RS\\_CM\\_00206\]](#page-16-2) [\[RS\\_CM\\_00211\]](#page-17-1) [\[RS\\_CM\\_00212\]](#page-17-2) [\[RS\\_CM\\_00213\]](#page-17-3) [\[RS\\_CM\\_00214\]](#page-19-0) [\[RS\\_CM\\_00215\]](#page-19-1) [\[RS\\_CM\\_00216\]](#page-20-3) [\[RS\\_CM\\_00217\]](#page-21-0) [\[RS\\_CM\\_00218\]](#page-21-1) [\[RS\\_CM\\_00219\]](#page-21-2) [\[RS\\_CM\\_00220\]](#page-22-1) [\[RS\\_CM\\_00221\]](#page-22-2) [\[RS\\_CM\\_00223\]](#page-15-2) [\[RS\\_CM\\_00224\]](#page-16-0) [\[RS\\_CM\\_00225\]](#page-19-2) [\[RS\\_CM\\_00400\]](#page-18-0) [\[RS\\_CM\\_00401\]](#page-18-1) [\[RS\\_CM\\_00402\]](#page-18-2) [\[RS\\_CM\\_00403\]](#page-20-1) [\[RS\\_CM\\_00404\]](#page-20-2)

[\[RS\\_CM\\_00300\]](#page-22-3) [\[RS\\_CM\\_00305\]](#page-23-3) [\[RS\\_CM\\_00307\]](#page-24-2) [\[RS\\_CM\\_00308\]](#page-24-0)

[\[RS\\_CM\\_00313\]](#page-25-3) [\[RS\\_CM\\_00314\]](#page-26-0)

<span id="page-10-0"></span>**6 Requirements specification**

<span id="page-10-2"></span>**[RS\_CM\_00001] The Communication Management shall provide a standardized**

*Rationale:* The application code shall be reusable for different AUTOSAR Adaptive

*Use Case:* The application developers implement their code against the standardized

<span id="page-10-3"></span>**[RS\_CM\_00002] The service header files shall define the namespace for the re-**

*Description:* The service header files shall define the namespace for the respective service

*Use Case:* To avoid conflicts with other applications and other services each service shall

<span id="page-10-4"></span>**[RS\_CM\_00003] The Communication Management shall define how language**

types, e.g. C++ data types, are derived from modeled data types.

*Description:* The Communication Management shall define how language specific data

*Rationale:* The Communication Management shall support different language bindings.

— AUTOSAR CONFIDENTIAL —

Document ID 716: AUTOSAR\_RS\_CommunicationManagement

*Use Case:* The Communication Management supports C++ language binding and therefore has to define the modeled data types in C++.

*Rationale:* The application code shall be reusable for different AUTOSAR Adaptive platform implementations and for different vehicle lines.

to uniquely identify each service instance.

The Communication Management shall provide a standardized header file structure for each service. The application uses the standardized header files which are independent of the underlying actual Communication Management

<span id="page-10-1"></span>**6.1 General requirements**

*Type:* draft

*Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00060\)](#page-7-1)*

**spective service.** d

*Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00060\)](#page-7-1)*

*Type:* draft

*Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00060\)](#page-7-1)*

*Supporting*

11 of 28

*Supporting*

*Type:* draft

*Description:*

*Supporting*

**header file structure for each service.** d

implementation.

header files.

platform implementations.

have its own namespace.

**specific data types are derived from modeled data types.** d

<span id="page-11-0"></span>**6.2 Communication between applications**

Fully Qualified Service IDs.

to SOME/IP Service IDs.

Service IDs.

*Material:* see Adaptive Platform Scenarios

**and shall execute the protocol accordingly.** d

protocol.

c*[\(RS\\_Main\\_00140,](#page-8-0) [RS\\_Main\\_01001\)](#page-8-1)*

*Type:* draft

*Dependencies:* –

c*[\(RS\\_Main\\_00140\)](#page-8-0)*

*Type:* draft

*Dependencies:* –

*Material:* –

*Type:* draft

*Description:*

*Use Case:*

*Supporting*

*Description:*

*Use Case:*

*Supporting*

**application** d

12 of 28

<span id="page-11-1"></span>**[RS\_CM\_00200] The Communication Management shall transform Fully Quali-**

*Rationale:* Binary of application shall be unaware of communication protocol specific

<span id="page-11-2"></span>**[RS\_CM\_00204] The Communication Management shall map the protocol independent Service Oriented Communication to the configured protocol binding**

*Rationale:* Binary of application shall be unaware of communication protocol specifics.

<span id="page-11-3"></span>**[RS\_CM\_00315] The Communication Management shall support a change of the configured protocol binding without requiring a re-compilation of the adaptive**

— AUTOSAR CONFIDENTIAL —

Document ID 716: AUTOSAR\_RS\_CommunicationManagement

and in another case it uses local IPC.

The Communication Management shall transform Fully Qualified Service IDs to communication protocol specific Service IDs. Fully Qualified Service IDs are used within the application code by the developer and need to be defined to enable cooperation of services of different vendors. Communication protocol specific Service IDs may be used within the messages on the network and may be needed if the communication protocol service ID space was not designed for

One platform is used in multiple vehicle lines but the service IDs are different for the platform in the two vehicle lines. Communication Binding still uses Fully Qualified Service IDs. Communication Management transforms Fully Qualified

The Communication Management shall map the protocol independent Service Oriented Communication to the configured protocol binding and shall execute the protocol accordingly. The application code shall use service oriented communication independently of the actually configured protocol. It is the responsibility of the Communication Management to realize the specific

One application is used in multiple vehicle lines but the used communication protocols are different in the two vehicle lines, e.g. in one case it uses SOME/IP

**fied Service IDs to communication protocol specific Service IDs** d

Since the selection of a particular network protocol binding is an integrator driven deployment decision, any change in the selection of a particular network protocol binding or changes in the various attributes and parameters of a particular network protocol binding shall be possible without requiring a re-compilation of the involved adaptive applications. The required changes to the involved adaptive application shall be limited to a re-linking (either static or

Binary of application shall be unaware of concrete configured protocol binding. Concrete protocol binding shall be configurable/changable upon deployment

Binary of application shall be usable in various different deployment scenarios (e.g., using SOME/IP protocol binding in one deployment scenario and local

IPC-based protocol binding in some other deployment scenario.)

<span id="page-12-1"></span>**[RS\_CM\_00222] The Communication Management shall transform Fully Quali-**

*Description:* The Communication Management shall transform Fully Qualified Service IDs,

*Use Case:* E2E supervision used for communication protection, for file system protection.

<span id="page-12-0"></span>**[RS\_CM\_00205] The Communication Management shall realize the SOME/IP service discovery protocol, the SOME/IP protocol and the E2E supervision (E2E**

*Rationale:* SOME/IP and E2E are supported in both AUTOSAR classic and adaptive.

— AUTOSAR CONFIDENTIAL —

non-safety-related bus (e.g. Ethernet, CAN).

The Communication Management shall realize the SOME/IP service discovery protocol, the SOME/IP protocol and the E2E supervision (E2E protocol). The protocols are described in AUTOSAR SOME/IP Service Discovery Protocol specification, AUTOSAR SOME/IP Protocol specification and AUTOSAR E2E Protocol Specification. SOME/IP and E2E protocols shall be realized as independent protocol layers, without dependencies between each other.

Radar, Camera and SensorFusion applications communicate by Ethernet using

Document ID 716: AUTOSAR\_RS\_CommunicationManagement

SOME/IP protocol. Safety-related applications communicating over a

dynamic) of the involved adaptive application.

time of the binary of the application.

**fied Service IDs, its instance and Event ID to E2E Data ID.** d

*Material:* see PRS E2E Supervision in Foundation

c*[\(RS\\_Main\\_00140,](#page-8-0) [RS\\_Main\\_00010\)](#page-7-2)*

its instance and Event ID to E2E Data ID. *Rationale:* E2E Supervision is bus independent and operates on Data IDs.

*Material:* see Adaptive Platform Scenarios

*Description:*

*Rationale:*

*Use Case:*

*Supporting*

*Dependencies:* –

c*[\(RS\\_Main\\_00140\)](#page-8-0)*

*Type:* draft

*Dependencies:* –

*Type:* draft

*Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_01002,](#page-9-0) [RS\\_Main\\_00010\)](#page-7-2)*

*Supporting*

**protocol).** d

*Description:*

*Use Case:*

*Supporting*

13 of 28

<span id="page-13-1"></span>**[RS\_CM\_00101] Communication Management shall provide an interface to offer**

a Fully Qualified Service ID for identification purposes. *Rationale:* To support communication a mechanism is needed to offer provided services to

<span id="page-13-2"></span>**[RS\_CM\_00102] Communication Management shall provide an interface to find**

*Description:* Application developers shall be able to find all service instances provided by

instances and the application can select the right one.

**scribe to a specific event provided by an instance of a certain service** d

<span id="page-13-3"></span>**[RS\_CM\_00103] Communication Management shall provide an interface to sub-**

*Description:* Application developers shall be able to subscribe to one specific event inside of

*Rationale:* After finding instances of a service type, it shall be possible to subscribe to

*Use Case:* Application "A" subscribes to the power on event of the application controlling

<span id="page-13-4"></span>**[RS\_CM\_00104] Communication Management shall provide an interface to stop**

*Description:* Application developers shall be able to stop an active subscription to an event

— AUTOSAR CONFIDENTIAL —

Document ID 716: AUTOSAR\_RS\_CommunicationManagement

To establish communication during runtime a mechanism is needed to find provided services based on the type of the service and the concrete service

application. Communication Management finds all available matching service

Application "A" searches for a wall clock service provided by another

other applications, which are able to use them.

*Use Case:* Application "A" offers a wall clock service to other applications.

s c*[\(RS\\_Main\\_01002,](#page-9-0) [RS\\_Main\\_00060,](#page-7-1) [RS\\_Main\\_00140\)](#page-8-0)*

other applications at runtime.

c*[\(RS\\_Main\\_01002,](#page-9-0) [RS\\_Main\\_00060,](#page-7-1) [RS\\_Main\\_00140\)](#page-8-0)*

one selected service instance.

the ignition lock.

c*[\(RS\\_Main\\_01002,](#page-9-0) [RS\\_Main\\_00060,](#page-7-1) [RS\\_Main\\_00140\)](#page-8-0)*

**the subscription to an event of a service instance** d

certain events of a specific instance.

of a service instance by the application.

instance.

Application developers shall be able to offer services provided by their

application for usage by other applications. The services shall be offered using

<span id="page-13-0"></span>**6.3 Service discovery**

*Type:* draft

*Dependencies:* –

*Material:* –

*Type:* draft

*Dependencies:* –

*Material:* –

*Type:* draft

*Dependencies:* –

*Material:* –

*Type:* draft

*Supporting*

14 of 28

**services** d

*Description:*

*Supporting*

**services** d

*Rationale:*

*Use Case:*

*Supporting*

*Rationale:* After subscribing to an event of a specific service instance, it shall be possible

*Use Case:* Application "A" stops the subscription to the power on event and receives no

<span id="page-14-1"></span>**[RS\_CM\_00106] Communication Management shall provide a means to monitor**

*Rationale:* It shall be possible to monitor/query the actual state of a subscription.

**ically update a proxy instance in case of restart of the offered service** d

event and get notified if it changes.

c*[\(RS\\_Main\\_01002,](#page-9-0) [RS\\_Main\\_00060,](#page-7-1) [RS\\_Main\\_00140\)](#page-8-0)*

connection attempt.

c*[\(RS\\_Main\\_01002,](#page-9-0) [RS\\_Main\\_00060,](#page-7-1) [RS\\_Main\\_00140\)](#page-8-0)*

service later on.

application started to offer before.

*Use Case:* Application "A" stops offering the wall clock service.

*Use Case:* An Application wants to keep track of the subscription state to the power on

<span id="page-14-2"></span>**[RS\_CM\_00107] Communication Management shall provide a means to automat-**

*Rationale:* It shall be possible to use a proxy instance independably of wether a server

*Use Case:* Save the client application from the effort of keeping track of subscription state and resubscribing in case of restarts on server side

<span id="page-14-0"></span>**[RS\_CM\_00105] Communication Management shall provide an interface to stop**

*Description:* Application developers shall be able to stop the offering services which the

*Rationale:* After the offering of a service, it shall be possible to stop the offering of the

— AUTOSAR CONFIDENTIAL —

Document ID 716: AUTOSAR\_RS\_CommunicationManagement

Application developers shall be able to query the current state of a subscription to an event of a service instance by the application or to get a notification about

Communication Management shall automatically update the proxy instance of a service in a way that clients do not have to renew/reinstanciate their proxy instances. The reconnection has to fulfill all the requirements for the initial

instance has been restarted and/or the handle of the proxy instance changes.

the change of the current state of a subscription to an event of a service

to stop the subscription later on.

longer such events.

**the state of the subscription to an event** d

instance.

c*[\(RS\\_Main\\_01002,](#page-9-0) [RS\\_Main\\_00060,](#page-7-1) [RS\\_Main\\_00140\)](#page-8-0)*

*Dependencies:* –

*Material:* –

*Type:* draft

*Dependencies:* –

*Material:* –

*Type:* draft

*Dependencies:* –

*Material:* –

**offering services** d

*Type:* draft

*Dependencies:* –

*Material:* –

*Supporting*

15 of 28

*Supporting*

*Description:*

*Supporting*

*Description:*

*Supporting*

c*[\(RS\\_Main\\_01002,](#page-9-0) [RS\\_Main\\_00060,](#page-7-1) [RS\\_Main\\_00140\)](#page-8-0)*

<span id="page-15-3"></span>**[RS\_CM\_00201] Communication Management shall provide an API to send**

*Description:* Application developers shall be able to provide data in form of events to other

*Rationale:* After offering a service, it shall be possible to send events of the respective

*Use Case:* Application "A" sends the power on event upon turning the key in the ignition

<span id="page-15-2"></span>**[RS\_CM\_00223] Communication Management shall protect the transmission of**

*Description:* Application developers shall be able to have an E2E-protected event-based

It shall be ensured that any communication failure modes introduced by the communication bus (on the E2E-protected serialized data) are detected by

Application "A" receives an E2E-protected speed (as a part of an event). In case of a corruption or a loss, this is detected by a periodic polling by application and by E2E checks (CRC and a stuck-at counter), reported by Communication Management by E2E result. As a result, the application could

enforce the safe state of its function, e.g. refusing to open tail gate.

<span id="page-15-4"></span>**[RS\_CM\_00202] Communication Management shall provide an API to the appli-**

*Description:* Application developers shall be able to query whether a certain event has been

*Rationale:* After subscribing to an event of a specific service instance, it shall be possible

— AUTOSAR CONFIDENTIAL —

*Use Case:* Application "A" polls for the receiving of the power on event and is able to

access the corresponding data.

received from another application and read that data at the same time.

to receive events send by the server and access them in a polling-based style.

Document ID 716: AUTOSAR\_RS\_CommunicationManagement

communication, regardless of the bus used.

c*[\(RS\\_Main\\_01002,](#page-9-0) [RS\\_Main\\_00060,](#page-7-1) [RS\\_Main\\_00140,](#page-8-0) [RS\\_Main\\_00010\)](#page-7-2)*

service to all subscribed applications.

c*[\(RS\\_Main\\_01002,](#page-9-0) [RS\\_Main\\_00060,](#page-7-1) [RS\\_Main\\_00140\)](#page-8-0)*

**data using E2E protocol, hidden behind the event API.** d

Communication Management.

<span id="page-15-0"></span>**6.4 Communication**

**events to other applications** d

applications.

lock.

*Type:* draft

*Dependencies:* –

*Material:* –

*Type:* draft

*Dependencies:* –

*Material:* –

*Type:* draft

*Dependencies:* –

16 of 28

**cation to poll received events** d

*Supporting*

*Rationale:*

*Use Case:*

*Supporting*

<span id="page-15-1"></span>**6.4.1 Events**

<span id="page-16-1"></span>**[RS\_CM\_00203] Communication Management shall trigger the application on re-**

through triggering of a processing function.

able to access the corresponding data.

*Use Case:* Application "A" gets triggered whenever receiving the power on event and is

<span id="page-16-2"></span>**[RS\_CM\_00206] Communication Management shall queue received events** d

*Description:* Communication Management shall queue received events with configurable

*Rationale:* The application wants to ensure that it receives the last n events, n being the

*Use Case:* An application polls received events and wants to get the last n events received

<span id="page-16-0"></span>**[RS\_CM\_00224] Communication Management shall provide the E2E information to the application that polls received events and to the application that is trig-**

for safety-related and non-safety-related data.

*Use Case:* Application "A" polls gets invalid E2E check result and as a result it switches to

— AUTOSAR CONFIDENTIAL —

Communication Management shall provide the E2E information to the

application that polls received events and to the application that is triggered on reception of an event. This interface shall be cleanly encapsulated in the interface, so that the API usage is identical only with the exception of the E2E information. The provided E2E information shall be, for each event in the queue: E2E status, E2E state, E2E counter, Data ID, CRC, hash over the

In case of reception of invalid E2E check result, the application shall be able to perform an appropriate error handling. The access to the event data is identical

Document ID 716: AUTOSAR\_RS\_CommunicationManagement

Application developers shall be able to let the platform trigger the application when a new event has been received from another application. The platform shall not deliver the data directly, but instead provide a mechanism to read the

After subscribing to an event of a specific service instance, it shall be possible to receive events send by the server and access them in a event-based style

*Supporting*

*Description:*

*Rationale:*

*Supporting*

*Material:* –

**ception of an event** d

*Type:* draft

*Dependencies:* –

*Material:* –

*Type:* draft

*Dependencies:* –

*Material:* –

*Type:* draft

*Supporting*

*Description:*

*Rationale:*

17 of 28

*Dependencies:* –

c*[\(RS\\_Main\\_01002,](#page-9-0) [RS\\_Main\\_00060\)](#page-7-1)*

c*[\(RS\\_Main\\_01002,](#page-9-0) [RS\\_Main\\_00060\)](#page-7-1)*

c*[\(RS\\_Main\\_01002,](#page-9-0) [RS\\_Main\\_00060\)](#page-7-1)*

**gered on reception of an event.** d

data upon request.

queue length and policy.

since the last polling.

deserialized object.

a safe state.

queue length.

Note that in case applications are triggered, there may be a need of an

the event will not arrive and E2E check will not be performed.

<span id="page-17-1"></span>**[RS\_CM\_00211] Communication Management shall provide an interface to pro-**

*Description:* Application developers shall be able to provide methods which can be called by

*Rationale:* After offering a service, it shall be possible for other applications to call methods of the service and get the respective result.

*Use Case:* Application "A" calls the "getCurrentTime" method of the wall clock service

<span id="page-17-2"></span>**[RS\_CM\_00212] Communication Management shall provide an interface to call**

<span id="page-17-3"></span>**[RS\_CM\_00213] Communication Management shall provide an interface to call**

— AUTOSAR CONFIDENTIAL —

Application developers shall be able to synchronously call methods provided by other applications. It is required that the result is available when the method call

After finding a service, it shall be possible for an application to call a method of the service as a synchronous service call: the calling application wants to wait

for the completion of the service method execution and have the result

Application "A" calls the "getCurrentTime" method of the wall clock service provided by application "B" and wants to stop processing until the result has

Application developers shall be able to asynchronously call methods provided by other applications. It is not required that the result is available when the method call returns. Either the calling application checks for the completion of the service method execution by itself or it is notified on the completion.

After finding a service, it shall be possible for an application to call a method of the service as an asynchronous service call: the calling application does not want to wait for the completion of the service method execution and continues

Document ID 716: AUTOSAR\_RS\_CommunicationManagement

c*[\(RS\\_Main\\_01002,](#page-9-0) [RS\\_Main\\_00060,](#page-7-1) [RS\\_Main\\_00010\)](#page-7-2)*

other applications.

**methods of other applications synchronously** d

returns.

been received.

**service methods asynchronously** d

provided by application "B". c*[\(RS\\_Main\\_01002,](#page-9-0) [RS\\_Main\\_00060,](#page-7-1) [RS\\_Main\\_00140\)](#page-8-0)*

available before continuing.

c*[\(RS\\_Main\\_01002,](#page-9-0) [RS\\_Main\\_00060,](#page-7-1) [RS\\_Main\\_00140\)](#page-8-0)*

without the result available.

**vide methods to other applications** d

application-level detection of timeouts. This is because in case of delay or loss,

*Supporting Material:*

<span id="page-17-0"></span>**6.4.2 Methods**

*Type:* draft

*Dependencies:* –

*Type:* draft

*Dependencies:* –

*Material:* –

*Type:* draft

*Dependencies:* –

*Description:*

*Rationale:*

*Use Case:*

*Supporting*

*Description:*

*Rationale:*

18 of 28

Application "A" calls the "getCurrentTime" method of the wall clock service provided by application "B" asynchronously and can do further processing until

It shall be ensured that any communication failure modes introduced by the communication bus (on the E2E-protected serialized request or response data)

are detected at the subscriber side by Communication Management.

Communication Management shall provide the E2E information to the application that has received the request for the method call. This interface shall be cleanly encapsulated, so that the API usage is identical only with the exception of the E2E information. The provided E2E information shall be E2E status, E2E state, E2E counter, Data ID, CRC, hash over the deserialized

In case of reception of invalid E2E check result, the application shall be able to propagate detected E2E failure modes to the response data provided to the method caller. The access to the request data is identical for safety-related and

Application "B" provides a method and this method is called by application "A" and receives with the request invalid E2E check result and as a result the same

the "getCurrentTime" method execution is finished.

<span id="page-18-0"></span>**[RS\_CM\_00400] Communication Management shall protect the transmission of**

*Description:* Communication Management shall, transparent to the application, protect the

<span id="page-18-1"></span>**[RS\_CM\_00401] Communication Management shall provide the E2E information**

transmission of methods using E2E protocol.

*Use Case:* E2E protected method calls in client-server based communication

c*[\(RS\\_Main\\_01002,](#page-9-0) [RS\\_Main\\_00060,](#page-7-1) [RS\\_Main\\_00010,](#page-7-2) [RS\\_Main\\_00140\)](#page-8-0)*

**to the application that is triggered to run the called service method.** d

invalid E2E data are added to the response data

<span id="page-18-2"></span>**[RS\_CM\_00402] Communication Management shall support a decision for apply-**

Communication Management shall provide the E2E information to the

on the E2E information if the called method will be applied or not.

— AUTOSAR CONFIDENTIAL —

application that has received the request for the method call and decide based

In case of reception of invalid E2E check result, the application shall be able to skip the received method call. Requests which have been corrupted during data transmission are not valid and could result in unintended results. The user

Document ID 716: AUTOSAR\_RS\_CommunicationManagement

c*[\(RS\\_Main\\_01002,](#page-9-0) [RS\\_Main\\_00060,](#page-7-1) [RS\\_Main\\_00140\)](#page-8-0)*

*Use Case:*

*Supporting*

*Rationale:*

*Supporting*

*Description:*

*Rationale:*

*Use Case:*

*Supporting*

*Description:*

*Rationale:*

19 of 28

*Dependencies:* –

*Material:* –

*Type:* draft

*Material:* –

*Type:* draft

*Dependencies:* –

*Material:* –

*Type:* draft

object.

non-safety-related data.

c*[\(RS\\_Main\\_01002,](#page-9-0) [RS\\_Main\\_00060,](#page-7-1) [RS\\_Main\\_00010\)](#page-7-2)*

of these results is not aware of this.

**ing the method call based on E2E results.** d

**methods using E2E protocol.** d

Application "B" provides a method and this method is called by application "A" and receives with the request invalid E2E check result and as a result the called

Application developers shall be able to call fire&forget methods provided by other applications for a "best effort" approach. The application is not expecting any kind of acknowledge or handshake from the provider of the service method. It even accepts, that the call will not even reach the provider of the service

After finding a service, it shall be possible for an application to call a method of the service as an fire&forget service call: the calling application does not want

Application "A" calls the "setCurrentTime" fire&forget method of the wall clock

Application developers shall be able to retrieve the result of an asynchronously called method. The method to query the result can be called at any time after the called method has returned: if it is called before completion of the service method execution, it returns instantly; if it is called after completion, it returns

Application "A" calls the "getCurrentTime" method of the wall clock service provided by application "B" asynchronously. After "getCurrentTime" method

<span id="page-19-2"></span>**[RS\_CM\_00225] Communication Management shall provide an interface to call**

to get any information about the service method execution.

<span id="page-19-0"></span>**[RS\_CM\_00214] Communication Management shall provide an interface to query**

*Rationale:* After calling a service method asynchronously, the application shall be able to

execution has completed, Application "A" accesses the result.

<span id="page-19-1"></span>**[RS\_CM\_00215] Communication Management shall trigger the application on**

*Description:* Application developers shall be able to let the platform trigger the application

*Rationale:* After asynchronously calling a method of a specific service instance, it shall be

— AUTOSAR CONFIDENTIAL —

when the result of an asynchronously called method is available.

possible to trigger a processing function on the availability of the method result.

Document ID 716: AUTOSAR\_RS\_CommunicationManagement

independently of the method execution within "B".

service provided by application "B" and will continue its execution

*Dependencies:* –

*Material:* –

*Type:* draft

**fire&forget service methods** d

method.

method is not applied

c*[\(RS\\_Main\\_01002,](#page-9-0) [RS\\_Main\\_00060,](#page-7-1) [RS\\_Main\\_00010\)](#page-7-2)*

c*[\(RS\\_Main\\_01002,](#page-9-0) [RS\\_Main\\_00060,](#page-7-1) [RS\\_Main\\_00140\)](#page-8-0)*

providing the result.

**the result of an asynchronously called service method** d

get the result of this service method.

**completion of an asynchronously called service method** d

*Use Case:*

*Supporting*

*Description:*

*Rationale:*

*Use Case:*

*Supporting*

*Description:*

*Use Case:*

*Supporting*

20 of 28

*Dependencies:* –

*Material:* –

*Type:* draft

*Dependencies:* –

*Material:* –

*Type:* draft

c*[\(RS\\_Main\\_01002,](#page-9-0) [RS\\_Main\\_00060\)](#page-7-1)*

Application "A" calls the "getCurrentTime" method of the wall clock service provided by application "B" asynchronously. After "getCurrentTime" method execution has completed, Application "A" a specific function of Application "A"

Communication management shall provide an interface to detect delayed service responses at the caller side by supervision of a predefined response

is called to notify that the result of "getCurrentTime" is available.

<span id="page-20-1"></span>**[RS\_CM\_00403] Communication management shall provide an interface to detect delay of E2E protected service responses at the subscriber (client) side by**

*Rationale:* A delayed response shall be detected and the application can apply a safety

*Use Case:* Client is sending a method call. Client is awaiting the response within 300ms. After reaching the deadline the fault is detected at client side.

<span id="page-20-2"></span>**[RS\_CM\_00404] Communication Management shall provide the E2E information to the application that is triggered after completion of a called service method.** d

identical for safety-related and non-safety-related data.

*Use Case:* Application "A" requests a method call and receives with the response an

stop waiting for a response. c*[\(RS\\_Main\\_01002,](#page-9-0) [RS\\_Main\\_00060,](#page-7-1) [RS\\_Main\\_00010\)](#page-7-2)*

Communication Management shall provide the E2E information to the

state, E2E counter, Data ID, CRC, hash over the deserialized object.

invalid E2E check result and as a result it switches to a safe state.

<span id="page-20-3"></span>**[RS\_CM\_00216] Communication Management shall provide an interface which aggregates methods to receive an event as well as explicitly getting and setting**

— AUTOSAR CONFIDENTIAL —

application that has sent the request for the method call. This interface shall be cleanly encapsulated, so that the API usage is identical only with the exception of the E2E information. The provided E2E information shall be E2E status, E2E

In case of reception of invalid E2E check result, the application shall be able to perform an appropriate error handling. The access to the response data is

Note, there may be a need of an application-level monitoring of a deadline to

Document ID 716: AUTOSAR\_RS\_CommunicationManagement

c*[\(RS\\_Main\\_01002,](#page-9-0) [RS\\_Main\\_00060,](#page-7-1) [RS\\_Main\\_00010,](#page-7-2) [RS\\_Main\\_00140\)](#page-8-0)*

*Dependencies:* –

*Material:* –

*Type:* draft

*Dependencies:* –

*Material:* –

*Type:* draft

c*[\(RS\\_Main\\_01002,](#page-9-0) [RS\\_Main\\_00060\)](#page-7-1)*

**supervision of a predefined response deadline.** d

related error reaction.

deadline.

*Use Case:*

*Supporting*

*Description:*

*Supporting*

*Description:*

*Rationale:*

*Supporting Material:*

<span id="page-20-0"></span>**6.4.3 Fields**

**the field value** d

21 of 28

*Type:* draft

*Dependencies:* –

The interface shall aggregate the methods to receive an event, explicitly get the

query and modify the value as well as get notifications on change of the value.

The consumers of sensor data would like to know the update rate of the sensor

field value and explicitly set the field value. It shall also be possible to

data and want to be able to change this value if they have different

<span id="page-21-0"></span>**[RS\_CM\_00217] Communication Management shall provide a method to re-**

*Description:* Communication Management shall provide a method to remotely set the field

<span id="page-21-1"></span>**[RS\_CM\_00218] Communication Management shall provide a method to re-**

*Description:* Communication Management shall provide a method to remotely get the field

*Use Case:* A consumer of sensor data would like to know the sensor's current update rate.

<span id="page-21-2"></span>**[RS\_CM\_00219] Communication Management shall provide an interface which aggregates methods to send an event and to register a get and set function for**

> The interface shall aggregate the methods to send an event, and to register a get and set function for the field value. It shall also be possible to aggregate any non-empty subset of these methods. In case the method to send an event is included in the aggregation the event shall provide the field value to the

To share properties held in a central location with multiple consumers the providing application shall offer methods to query the current property value,

Document ID 716: AUTOSAR\_RS\_CommunicationManagement

modify the value and notify all consumers of changes to the value.

— AUTOSAR CONFIDENTIAL —

*Rationale:* The application wants to know the value of a field provided by another

subscriber immediately after the first subscription.

*Rationale:* The application wants to change the value of a field provided by another

*Use Case:* A consumer of sensor data would like to modify the update rate.

aggregate any non-empty subset of these methods. *Rationale:* To access properties held in a central location it is necessary to be able to

*Description:*

*Use Case:*

*Supporting*

*Dependencies:* –

*Material:* –

**motely set the field value** d

*Type:* draft

*Dependencies:* –

*Material:* –

**motely get the field value** d

*Type:* draft

*Dependencies:* –

*Material:* –

**the field value** d

*Description:*

*Rationale:*

22 of 28

*Type:* draft

*Supporting*

*Supporting*

requirements.

c*[\(RS\\_Main\\_01002,](#page-9-0) [RS\\_Main\\_00060\)](#page-7-1)*

value.

c*[\(RS\\_Main\\_01002,](#page-9-0) [RS\\_Main\\_00060\)](#page-7-1)*

value.

c*[\(RS\\_Main\\_01002,](#page-9-0) [RS\\_Main\\_00060\)](#page-7-1)*

application.

application.

*Use Case:* The provider of sensor data notifies the consumers about the update rate. It

<span id="page-22-1"></span>**[RS\_CM\_00220] Communication Management shall trigger the set method of the**

*Description:* Communication Management shall trigger the set method of the application

*Use Case:* A provider of sensor data offers the consumers a method to modify the current

<span id="page-22-2"></span>**[RS\_CM\_00221] Communication Management shall trigger the get method of the**

*Description:* Communication Management shall trigger the get method of the application

*Use Case:* A provider of sensor data offers the consumers a method to query the current

<span id="page-22-3"></span>**[RS\_CM\_00300] The Communication Management shall provide a framework to**

— AUTOSAR CONFIDENTIAL —

The Communication Management shall provide a framework to support RESTful communication where there is no information about clients tracked by

RESTful communication is stateless by it's nature. The server application does not track any state of its clients. To get a detailed introduction of the RESTful

Document ID 716: AUTOSAR\_RS\_CommunicationManagement

**support the RESTful communication paradigm introduced by [\[4\]](#page-27-4).** d

communication paradigm see [\[4\]](#page-27-4).

When other applications query the current value of a field the Communication

Management shall trigger the respective get method of the providing

When other applications want to modify the current value of a field the Communication Management shall trigger the respective set method of the

also provides methods to the consumers to query and modify the update rate.

*Dependencies:* –

*Material:* –

*Type:* draft

*Dependencies:* –

*Material:* –

*Type:* draft

*Dependencies:* –

*Material:* –

*Type:* draft

*Description:*

*Rationale:*

23 of 28

c*[\(RS\\_Main\\_01002,](#page-9-0) [RS\\_Main\\_00060\)](#page-7-1)*

**application which provides the field** d

which provides the field.

providing application.

which provides the field.

update rate.

application.

update rate.

c*[\(RS\\_Main\\_01002,](#page-9-0) [RS\\_Main\\_00060\)](#page-7-1)*

<span id="page-22-0"></span>**6.5 RESTful Communication**

the server.

c*[\(RS\\_Main\\_01002,](#page-9-0) [RS\\_Main\\_00060\)](#page-7-1)*

**application which provides the field** d

*Supporting*

*Rationale:*

*Supporting*

*Rationale:*

*Supporting*

*Use Case:* Exchange data in a data-oriented way between adaptive applications.

<span id="page-23-1"></span>**[RS\_CM\_00301] The Communication Management shall provide an abstraction**

This abstraction is needed to ensure portability of the adaptive applications. For example, the same RESTful adaptive application can be used with HTTP/1.1 or

*Description:* The Communication Management shall provide an abstraction of network

a IPC binding without changing any application code.

<span id="page-23-2"></span>**[RS\_CM\_00302] The Communication Management shall provide the means to**

*Description:* The Communication Management shall provide the means to offer RESTful services via multiple network protocols simultaneously. *Rationale:* An adaptive server application can offer it's RESTful service over multiple network bindings at the same time (e.g. IPC and HTTP/1.1).

*Use Case:* Use different network bindings for the same adaptive server application at the

<span id="page-23-0"></span>**[RS\_CM\_00304] The Communication Management shall support URIs according**

*Description:* An (relative) URI shall act as a global identifier to data. The URI shall use the

<span id="page-23-3"></span>**[RS\_CM\_00305] The Communication Management shall represent data as an Ob-**

— AUTOSAR CONFIDENTIAL —

Document ID 716: AUTOSAR\_RS\_CommunicationManagement

Individual resources are identified in requests using URIs as resource identifiers. The resources themselves are conceptually separate from the representations that are returned to the client. For example, the server does not send its database, but rather, some HTML, XML or JSON that represents

**offer RESTful services via multiple network protocols simultaneously.** d

*Dependencies:* –

*Material:* –

*Type:* draft

*Dependencies:* –

*Material:* –

*Type:* draft

*Dependencies:* –

*Material:* –

*Type:* draft

*Dependencies:* –

*Material:* –

**ject in an Object Graph.** d

*Supporting*

*Rationale:*

*Supporting*

24 of 28

c*[\(RS\\_Main\\_00140,](#page-8-0) [RS\\_Main\\_01003\)](#page-9-1)*

**of network protocols for RESTful services.** d

*Use Case:* Portability of adaptive applications.

same time.

syntax of RFC3986 [\[5\]](#page-27-5)

some database records.

*Use Case:* Identify RESTful service resources.

c*[\(RS\\_Main\\_00060,](#page-7-1) [RS\\_Main\\_00140\)](#page-8-0)*

c*[\(RS\\_Main\\_00140,](#page-8-0) [RS\\_Main\\_00505\)](#page-8-2)*

**to RFC3986 [\[5\]](#page-27-5) to identify data.** d

c*[\(RS\\_Main\\_00140,](#page-8-0) [RS\\_Main\\_00505\)](#page-8-2)*

protocols for RESTful services.

*Supporting*

*Rationale:*

*Supporting*

*Description:* All data shall be represented to the adaptive application as an Object in an

*Rationale:* The Object Graph represents the data in a tree-like structure which can be traversed and manipulated by RESTful adaptive applications.

<span id="page-24-1"></span>**[RS\_CM\_00306] The Communication Management shall provide an Object Graph**

<span id="page-24-2"></span>**[RS\_CM\_00307] The Communication Management shall provide an Object Graph**

<span id="page-24-0"></span>**[RS\_CM\_00308] The Communication Management shall provide methods to read**

<span id="page-24-3"></span>**[RS\_CM\_00309] The Communication Management shall provide a way to match**

— AUTOSAR CONFIDENTIAL —

For each client request there may be an own function on server side which handles the request. The client side shall be able to match the response to the

Document ID 716: AUTOSAR\_RS\_CommunicationManagement

*Description:* The Object Graph shall be independent of the used serialization format. *Rationale:* The Object Graph shall be able to represent any tree-like data structure.

*Use Case:* Abstraction of the used payload format (e.g. JSON or XML).

*Use Case:* Abstraction of the used payload format (e.g. JSON or XML).

*Description:* Every Object in the Object Graph shall be strongly typed.

*Use Case:* Abstraction of the used payload format (e.g. JSON or XML)

*Description:* The Object Graph shall be modifiable by the applications

*Use Case:* Abstraction of the used payload format (e.g. JSON or XML)

**requests to corresponding server handlers and vice versa.** d

c*[\(RS\\_Main\\_00060,](#page-7-1) [RS\\_Main\\_00140,](#page-8-0) [RS\\_Main\\_01003\)](#page-9-1)*

previously send request.

**which is independent of the used serialization format.** d

*Type:* draft

*Dependencies:* –

*Material:* –

*Type:* draft

*Dependencies:* –

*Material:* – c*[\(RS\\_Main\\_00140\)](#page-8-0)*

*Type:* draft

*Rationale:* – *Dependencies:* –

*Material:* –

*Type:* draft

*Rationale:* – *Dependencies:* –

*Material:* –

*Type:* draft

*Supporting*

*Description:*

25 of 28

*Supporting*

*Supporting*

*Supporting*

Object Graph

c*[\(RS\\_Main\\_00140,](#page-8-0) [RS\\_Main\\_01003\)](#page-9-1)*

**where each Object is strongly typed.** d

c*[\(RS\\_Main\\_00140,](#page-8-0) [RS\\_Main\\_01003\)](#page-9-1)*

**and manipulate the Object Graph** d

*Use Case:* Routing of RESTful requests to functions implemented by an RESTful adaptive

<span id="page-25-0"></span>**[RS\_CM\_00310] The Communication Management shall provide an interface to**

*Use Case:* Routing of RESTful requests to functions implemented by an RESTful adaptive

<span id="page-25-1"></span>**[RS\_CM\_00311] The Communication Management shall provide type aliases for**

*Rationale:* Standard C++ components may be critical in terms of resource control and safety. Therefore an abstraction shall be present.

<span id="page-25-2"></span>**[RS\_CM\_00312] The Communication Management shall provide HTTP/1.1 to**

*Use Case:* Transport RESTful requests and replies between adaptive applications located

<span id="page-25-3"></span>**[RS\_CM\_00313] The Communication Management shall provide a JSON-based**

— AUTOSAR CONFIDENTIAL —

Document ID 716: AUTOSAR\_RS\_CommunicationManagement

**serialization for the payload of RESTful requests and responses.** d

*Description:* The communication between RESTful services shall be realized with the HTTP/1.1 protocol. See RFC 2616 [\[6\]](#page-27-6) for details.

For each client request there may be an own function on server side which handles the request. The server shall be able to register multiple handler

*Rationale:* – *Dependencies:* –

*Material:* – c*[\(RS\\_Main\\_00140\)](#page-8-0)*

**install request handlers.** d

*Type:* draft

*Rationale:* – *Dependencies:* –

*Material:* –

*Type:* draft

*Dependencies:* – *Use Case:* –

*Material:* –

*Type:* draft

*Dependencies:* –

*Material:* – c*[\(RS\\_Main\\_00505\)](#page-8-2)*

*Type:* draft

*Supporting*

*Description:*

*Supporting*

*Description:*

*Supporting*

*Rationale:*

*Supporting*

26 of 28

application.

functions.

application.

**abstraction of standard C++ components.** d

c*[\(RS\\_Main\\_00060,](#page-7-1) [RS\\_Main\\_00140\)](#page-8-0)*

c*[\(RS\\_Main\\_00060,](#page-7-1) [RS\\_Main\\_00140\)](#page-8-0)*

**transport RESTful requests and responses.** d

on different machines.

*Description:* The RESTful communication shall use JSON to de/serialize the payload. See

<span id="page-26-0"></span>**[RS\_CM\_00314] The Communication Management shall provide Websockets to**

*Description:* The event-based communication between RESTful services shall be realized with the Websocket protocol. See RFC 6455 [\[8\]](#page-27-8) for details.

*Use Case:* Transport RESTful events between adaptive applications located on different

— AUTOSAR CONFIDENTIAL —

Document ID 716: AUTOSAR\_RS\_CommunicationManagement

*Use Case:* Transfer RESTful data payload between adaptive applications.

RFC 7159 [\[7\]](#page-27-7) for details.

*Rationale:* – *Dependencies:* –

*Material:* –

*Type:* draft

*Rationale:* – *Dependencies:* –

*Material:* –

*Supporting*

27 of 28

c*[\(RS\\_Main\\_00505,](#page-8-2) [RS\\_Main\\_01007\)](#page-9-2)*

machines.

c*[\(RS\\_Main\\_00505,](#page-8-2) [RS\\_Main\\_01007\)](#page-9-2)*

**establish event communication.** d

*Supporting*

<span id="page-27-0"></span>**7 References**

<span id="page-27-1"></span>[1] System Template

<span id="page-27-3"></span>[3] Main Requirements

AUTOSAR\_RS\_Main

<span id="page-27-2"></span>[2] Glossary

tures

28 of 28

AUTOSAR\_TPS\_SystemTemplate

<span id="page-27-4"></span>[4] REST: Architectural Styles and the Design of Network-based Software Architec-

— AUTOSAR CONFIDENTIAL —

Document ID 716: AUTOSAR\_RS\_CommunicationManagement

<span id="page-27-5"></span>[5] RFC 3986, Uniform Resource Identifier (URI): Generic Syntax

[7] The JavaScript Object Notation (JSON) Data Interchange Format

AUTOSAR\_TR\_Glossary

<http://rfc.net/rfc3986.html>

<span id="page-27-8"></span>[8] The WebSocket Protocol

<span id="page-27-7"></span><span id="page-27-6"></span>[6] Hypertext Transfer Protocol – HTTP/1.1

<https://rfc-editor.org/rfc/rfc7159.txt>

<https://rfc-editor.org/rfc/rfc6455.txt>