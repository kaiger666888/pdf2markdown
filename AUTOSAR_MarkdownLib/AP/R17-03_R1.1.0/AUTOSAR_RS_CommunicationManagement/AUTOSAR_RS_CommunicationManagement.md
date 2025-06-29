**Document Title** Requirements on Communication Management

**Document Change History**

— AUTOSAR CONFIDENTIAL —

Document ID 716: AUTOSAR\_RS\_CommunicationManagement

Initial release

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Adaptive Platform

**Date Release Changed by Description**

AUTOSAR Release Management

**Document Identification No** 716

**Document Status** Final

**Part of Standard Release** 17-03

2017-03-31 17-03

1 of 16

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

2 of 16

writing from the publisher.

[1 Scope of this document](#page-3-0) 4

[2 Conventions to be used](#page-4-0) 5

[3 Terms, acronyms and abbreviations](#page-5-0) 6

[4 Functional overview](#page-6-0) 7

[5 Requirements traceability](#page-7-0) 8

[6 Requirements specification](#page-8-0) 9

[7 References](#page-15-0) 16

— AUTOSAR CONFIDENTIAL —

Document ID 716: AUTOSAR\_RS\_CommunicationManagement

[6.1 General requirements](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [6.2 Communication between applications](#page-8-2) . . . . . . . . . . . . . . . . . . . 9 [6.3 Service discovery](#page-10-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [6.4 Communication](#page-11-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [6.4.1 Events](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [6.4.2 Methods](#page-12-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 13 [6.4.3 Fields](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15

**Table of Contents**

3 of 16

This document specifies requirements on Communication Management of the

— AUTOSAR CONFIDENTIAL —

Document ID 716: AUTOSAR\_RS\_CommunicationManagement

<span id="page-3-0"></span>**1 Scope of this document**

AUTOSAR Adaptive Platform.

4 of 16

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceabil-

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

— AUTOSAR CONFIDENTIAL —

Document ID 716: AUTOSAR\_RS\_CommunicationManagement

<span id="page-4-0"></span>**2 Conventions to be used**

ity [\[1\]](#page-15-1).

5 of 16

Traceability [\[1\]](#page-15-1).

<span id="page-5-0"></span>**3 Terms, acronyms and abbreviations**

**Terms: Description:**

sary [\[2\]](#page-15-2).

6 of 16

The glossary below includes terms, acronyms and abbreviations relevant to AP\_RS\_CommunicationManagement that are not included in the AUTOSAR Glos-

Fully qualified service ID A fully qualified name of a service used as a system-wide unique

— AUTOSAR CONFIDENTIAL —

Document ID 716: AUTOSAR\_RS\_CommunicationManagement

identifier, e.g. 'com.someOEM.adas.collisionwarner'.

The AUTOSAR Adaptive Platform Communication Management provides services for the network and protocol independent communication between applications. This doc-

**–** On-wire protocol for inter-ECU and inter-machine data communication to

**–** On-wire protocol for inter-ECU and inter-machine service discovery

— AUTOSAR CONFIDENTIAL —

Document ID 716: AUTOSAR\_RS\_CommunicationManagement

• Configuration of middleware for communication aspects (register services)

<span id="page-6-0"></span>**4 Functional overview**

• Service discovery

**–** Service registry

**–** Scope

7 of 16

ument therefore includes requirements on

• Communication between applications

**–** Signature of the communication API

**–** Behavior of the communication API

classic and adaptive platform

<span id="page-7-0"></span>**5 Requirements traceability**

links to the fulfillment of these.

The following table references the AUTOSAR main requirements specified in [\[3\]](#page-15-3) and

**Feature Description Satisfied by**

communication mechanisms for applications

<span id="page-7-3"></span>**[RS\_Main\_01001]** AUTOSAR shall support intra ECU communication [\[RS\\_CM\\_00204\]](#page-9-0)

— AUTOSAR CONFIDENTIAL —

Document ID 716: AUTOSAR\_RS\_CommunicationManagement

interface for communication between Applications

<span id="page-7-1"></span>**[RS\_Main\_00060]** AUTOSAR shall provide a standardized software

<span id="page-7-2"></span>**[RS\_Main\_00140]** AUTOSAR shall provide network independent

<span id="page-7-4"></span>**[RS\_Main\_01002]** AUTOSAR shall support service-oriented communication

8 of 16

AUTOSAR AP Release 17-03

[\[RS\\_CM\\_00001\]](#page-8-3) [\[RS\\_CM\\_00002\]](#page-8-4) [\[RS\\_CM\\_00101\]](#page-10-1) [\[RS\\_CM\\_00102\]](#page-10-2) [\[RS\\_CM\\_00103\]](#page-10-3) [\[RS\\_CM\\_00104\]](#page-11-2) [\[RS\\_CM\\_00105\]](#page-11-3) [\[RS\\_CM\\_00201\]](#page-11-4) [\[RS\\_CM\\_00202\]](#page-12-1) [\[RS\\_CM\\_00203\]](#page-12-2) [\[RS\\_CM\\_00211\]](#page-12-3) [\[RS\\_CM\\_00212\]](#page-13-0) [\[RS\\_CM\\_00213\]](#page-13-1) [\[RS\\_CM\\_00214\]](#page-13-2) [\[RS\\_CM\\_00215\]](#page-14-1)

[\[RS\\_CM\\_00101\]](#page-10-1) [\[RS\\_CM\\_00102\]](#page-10-2) [\[RS\\_CM\\_00103\]](#page-10-3) [\[RS\\_CM\\_00104\]](#page-11-2) [\[RS\\_CM\\_00105\]](#page-11-3) [\[RS\\_CM\\_00200\]](#page-8-5) [\[RS\\_CM\\_00201\]](#page-11-4) [\[RS\\_CM\\_00204\]](#page-9-0) [\[RS\\_CM\\_00211\]](#page-12-3) [\[RS\\_CM\\_00212\]](#page-13-0) [\[RS\\_CM\\_00213\]](#page-13-1)

[\[RS\\_CM\\_00101\]](#page-10-1) [\[RS\\_CM\\_00102\]](#page-10-2) [\[RS\\_CM\\_00103\]](#page-10-3) [\[RS\\_CM\\_00104\]](#page-11-2) [\[RS\\_CM\\_00105\]](#page-11-3) [\[RS\\_CM\\_00201\]](#page-11-4) [\[RS\\_CM\\_00202\]](#page-12-1) [\[RS\\_CM\\_00203\]](#page-12-2) [\[RS\\_CM\\_00205\]](#page-9-1) [\[RS\\_CM\\_00211\]](#page-12-3) [\[RS\\_CM\\_00212\]](#page-13-0) [\[RS\\_CM\\_00213\]](#page-13-1) [\[RS\\_CM\\_00214\]](#page-13-2) [\[RS\\_CM\\_00215\]](#page-14-1)

<span id="page-8-0"></span>**6 Requirements specification**

<span id="page-8-3"></span>**[RS\_CM\_00001] The Communication Management shall provide a standardized**

*Rationale:* The application code shall be reusable for different AUTOSAR Adaptive

*Use Case:* The application developers implement their code against the standardized

<span id="page-8-4"></span>**[RS\_CM\_00002] The service header files shall define the namespace for the re-**

*Description:* The service header files shall define the namespace for the respective service

*Use Case:* To avoid conflicts with other applications and other services each service shall

<span id="page-8-5"></span>**[RS\_CM\_00200] The Communication Management shall transform Fully Quali-**

— AUTOSAR CONFIDENTIAL —

Document ID 716: AUTOSAR\_RS\_CommunicationManagement

**fied Service IDs to communication protocol specific Service IDs** d

*Rationale:* The application code shall be reusable for different AUTOSAR Adaptive platform implementations and for different vehicle lines.

to uniquely identify each service instance.

have its own namespace.

<span id="page-8-2"></span>**6.2 Communication between applications**

The Communication Management shall provide a standardized header file structure for each service. The application uses the standardized header files which are independent of the underlying actual Communication Management

<span id="page-8-1"></span>**6.1 General requirements**

*Type:* draft

*Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00060\)](#page-7-1)*

**spective service.** d

*Dependencies:* –

*Material:* –

c*[\(RS\\_Main\\_00060\)](#page-7-1)*

*Type:* draft

9 of 16

*Supporting*

*Type:* draft

*Description:*

*Supporting*

**header file structure for each service.** d

implementation.

header files.

platform implementations.

The Communication Management shall transform Fully Qualified Service IDs to communication protocol specific Service IDs. Fully Qualified Service IDs are used within the application code by the developer and need to be defined to enable cooperation of services of different vendors. Communication protocol specific Service IDs may be used within the messages on the network and may be needed if the communication protocol service ID space was not designed for

One platform is used in multiple vehicle lines but the service IDs are different for the platform in the two vehicle lines. Communication Binding still uses Fully Qualified Service IDs. Communication Management transforms Fully Qualified

The Communication Management shall map the protocol independent Service Oriented Communication to the configured protocol binding and shall execute the protocol accordingly. The application code shall use service oriented communication independently of the actually configured protocol. It is the responsibility of the Communication Management to realize the specific

One application is used in multiple vehicle lines but the used communication protocols are different in the two vehicle lines, e.g. in one case it uses SOME/IP

The Communication Management shall realize the SOME/IP service discovery protocol and the SOME/IP protocol. The protocols are described in AUTOSAR SOME/IP Service Discovery Protocol specification and AUTOSAR SOME/IP

Document ID 716: AUTOSAR\_RS\_CommunicationManagement

*Description:*

*Use Case:*

*Supporting*

*Dependencies:* –

c*[\(RS\\_Main\\_00140\)](#page-7-2)*

*Type:* draft

*Dependencies:* –

*Material:* –

*Type:* draft

*Dependencies:* –

*Description:*

*Use Case:*

*Supporting*

*Description:*

10 of 16

Fully Qualified Service IDs.

to SOME/IP Service IDs.

Service IDs.

*Material:* see Adaptive Platform Scenarios

**and shall execute the protocol accordingly.** d

protocol.

c*[\(RS\\_Main\\_00140,](#page-7-2) [RS\\_Main\\_01001\)](#page-7-3)*

*Rationale:* Binary of application shall be unaware of communication protocol specific

<span id="page-9-0"></span>**[RS\_CM\_00204] The Communication Management shall map the protocol independent Service Oriented Communication to the configured protocol binding**

*Rationale:* Binary of application shall be unaware of communication protocol specifics.

<span id="page-9-1"></span>**[RS\_CM\_00205] The Communication Management shall realize the SOME/IP ser-**

*Use Case:* Radar, Camera and SensorFusion applications communicate by Ethernet using

— AUTOSAR CONFIDENTIAL —

and in another case it uses local IPC.

*Rationale:* SOME/IP is supported in both AUTOSAR classic and adaptive.

**vice discovery protocol and the SOME/IP protocol.** d

Protocol specification.

SOME/IP protocol

<span id="page-10-1"></span>**[RS\_CM\_00101] Communication Management shall provide an interface to offer**

a Fully Qualified Service ID for identification purposes. *Rationale:* To support communication a mechanism is needed to offer provided services to

<span id="page-10-2"></span>**[RS\_CM\_00102] Communication Management shall provide an interface to find**

*Description:* Application developers shall be able to find all service instances provided by

instances and the application can select the right one.

<span id="page-10-3"></span>**[RS\_CM\_00103] Communication Management shall provide an interface to sub-**

*Description:* Application developers shall be able to subscribe to one specific event inside of

— AUTOSAR CONFIDENTIAL —

Document ID 716: AUTOSAR\_RS\_CommunicationManagement

*Rationale:* After finding instances of a service type, it shall be possible to subscribe to

**scribe to a specific event provided by an instance of a certain service** d

To establish communication during runtime a mechanism is needed to find provided services based on the type of the service and the concrete service

application. Communication Management finds all available matching service

Application "A" searches for a wall clock service provided by another

other applications, which are able to use them.

*Use Case:* Application "A" offers a wall clock service to other applications.

s c*[\(RS\\_Main\\_01002,](#page-7-4) [RS\\_Main\\_00060,](#page-7-1) [RS\\_Main\\_00140\)](#page-7-2)*

other applications at runtime.

c*[\(RS\\_Main\\_01002,](#page-7-4) [RS\\_Main\\_00060,](#page-7-1) [RS\\_Main\\_00140\)](#page-7-2)*

one selected service instance.

certain events of a specific instance.

instance.

Application developers shall be able to offer services provided by their

application for usage by other applications. The services shall be offered using

*Supporting*

**services** d

*Description:*

*Supporting*

**services** d

*Rationale:*

*Use Case:*

*Supporting*

*Material:* –

c*[\(RS\\_Main\\_01002\)](#page-7-4)*

<span id="page-10-0"></span>**6.3 Service discovery**

*Type:* draft

*Dependencies:* –

*Material:* –

*Type:* draft

*Dependencies:* –

*Material:* –

*Type:* draft

*Dependencies:* –

11 of 16

*Use Case:* Application "A" subscribes to the power on event of the application controlling

<span id="page-11-2"></span>**[RS\_CM\_00104] Communication Management shall provide an interface to stop**

*Description:* Application developers shall be able to stop an active subscription to an event

*Rationale:* After subscribing to an event of a specific service instance, it shall be possible

*Use Case:* Application "A" stops the subscription to the power on event and receives no

<span id="page-11-3"></span>**[RS\_CM\_00105] Communication Management shall provide an interface to stop**

*Description:* Application developers shall be able to stop offering services which the

*Rationale:* After offering a service, it shall be possible to stop the offering of the service

<span id="page-11-4"></span>**[RS\_CM\_00201] Communication Management shall provide an API to send**

*Description:* Application developers shall be able to provide data in form of events to other

*Rationale:* After offering a service, it shall be possible to send events of the respective

— AUTOSAR CONFIDENTIAL —

Document ID 716: AUTOSAR\_RS\_CommunicationManagement

service to all subscribed applications.

of a service instance by the application.

to stop the subscription later on.

application started to offer before.

*Use Case:* Application "A" stops offering the wall clock service.

c*[\(RS\\_Main\\_01002,](#page-7-4) [RS\\_Main\\_00060,](#page-7-1) [RS\\_Main\\_00140\)](#page-7-2)*

the ignition lock.

c*[\(RS\\_Main\\_01002,](#page-7-4) [RS\\_Main\\_00060,](#page-7-1) [RS\\_Main\\_00140\)](#page-7-2)*

**the subscription to an event of a service instance** d

longer such events.

later on.

c*[\(RS\\_Main\\_01002,](#page-7-4) [RS\\_Main\\_00060,](#page-7-1) [RS\\_Main\\_00140\)](#page-7-2)*

*Supporting*

*Material:* –

*Type:* draft

*Dependencies:* –

*Material:* –

**offering services** d

*Type:* draft

*Dependencies:* –

*Material:* –

<span id="page-11-0"></span>**6.4 Communication**

**events to other applications** d

applications.

*Type:* draft

*Dependencies:* –

12 of 16

*Supporting*

<span id="page-11-1"></span>**6.4.1 Events**

*Supporting*

*Use Case:* Application "A" sends the power on event upon turning the key in the ignition

<span id="page-12-1"></span>**[RS\_CM\_00202] Communication Management shall provide an API to the appli-**

*Description:* Application developers shall be able to query whether a certain event has been

*Rationale:* After subscribing to an event of a specific service instance, it shall be possible

<span id="page-12-2"></span>**[RS\_CM\_00203] Communication Management shall trigger the application on re-**

through triggering of a processing function.

able to access the corresponding data.

*Use Case:* Application "A" gets triggered whenever receiving the power on event and is

<span id="page-12-3"></span>**[RS\_CM\_00211] Communication Management shall provide an interface to pro-**

*Description:* Application developers shall be able to provide methods which can be called by

— AUTOSAR CONFIDENTIAL —

Document ID 716: AUTOSAR\_RS\_CommunicationManagement

*Rationale:* After offering a service, it shall be possible for other applications to call methods of the service and get the respective result.

*Use Case:* Application "A" polls for the receiving of the power on event and is able to

received from another application and read that data at the same time.

to receive events send by the server and access them in a polling-based style.

Application developers shall be able to let the platform trigger the application when a new event has been received from another application. The platform shall not deliver the data directly, but instead provide a mechanism to read the

After subscribing to an event of a specific service instance, it shall be possible to receive events send by the server and access them in a event-based style

lock.

**cation to poll received events** d

c*[\(RS\\_Main\\_01002,](#page-7-4) [RS\\_Main\\_00060\)](#page-7-1)*

c*[\(RS\\_Main\\_01002,](#page-7-4) [RS\\_Main\\_00060\)](#page-7-1)*

**vide methods to other applications** d

other applications.

data upon request.

c*[\(RS\\_Main\\_01002,](#page-7-4) [RS\\_Main\\_00060,](#page-7-1) [RS\\_Main\\_00140\)](#page-7-2)*

access the corresponding data.

*Supporting*

*Material:* –

*Type:* draft

*Dependencies:* –

*Material:* –

**ception of an event** d

*Type:* draft

*Dependencies:* –

*Material:* –

<span id="page-12-0"></span>**6.4.2 Methods**

13 of 16

*Type:* draft

*Supporting*

*Description:*

*Rationale:*

*Supporting*

*Use Case:* Application "A" calls the "getCurrentTime" method of the wall clock service

<span id="page-13-0"></span>**[RS\_CM\_00212] Communication Management shall provide an interface to call**

<span id="page-13-1"></span>**[RS\_CM\_00213] Communication Management shall provide an interface to call**

the "getCurrentTime" method execution is finished.

<span id="page-13-2"></span>**[RS\_CM\_00214] Communication Management shall provide an interface to query**

— AUTOSAR CONFIDENTIAL —

Document ID 716: AUTOSAR\_RS\_CommunicationManagement

Application developers shall be able to synchronously call methods provided by other applications. It is required that the result is available when the method call

After finding a service, it shall be possible for an application to call a method of the service as a synchronous service call: the calling application wants to wait

for the completion of the service method execution and have the result

Application "A" calls the "getCurrentTime" method of the wall clock service provided by application "B" and wants to stop processing until the result has

Application developers shall be able to asynchronously call methods provided by other applications. It is not required that the result is available when the method call returns. Either the calling application checks for the completion of the service method execution by itself or it is notified on the completion.

After finding a service, it shall be possible for an application to call a method of the service as an asynchronous service call: the calling application does not want to wait for the completion of the service method execution and continues

Application "A" calls the "getCurrentTime" method of the wall clock service provided by application "B" asynchronously and can do further processing until

provided by application "B".

available before continuing.

c*[\(RS\\_Main\\_01002,](#page-7-4) [RS\\_Main\\_00060,](#page-7-1) [RS\\_Main\\_00140\)](#page-7-2)*

without the result available.

c*[\(RS\\_Main\\_01002,](#page-7-4) [RS\\_Main\\_00060,](#page-7-1) [RS\\_Main\\_00140\)](#page-7-2)*

**the result of an asynchronously called service method** d

c*[\(RS\\_Main\\_01002,](#page-7-4) [RS\\_Main\\_00060,](#page-7-1) [RS\\_Main\\_00140\)](#page-7-2)*

**methods of other applications synchronously** d

returns.

been received.

**service methods asynchronously** d

*Dependencies:* –

*Type:* draft

*Dependencies:* –

*Material:* –

*Type:* draft

*Dependencies:* –

*Material:* –

*Type:* draft

*Description:*

*Rationale:*

*Use Case:*

*Supporting*

*Description:*

*Rationale:*

*Use Case:*

*Supporting*

14 of 16

Application developers shall be able to retrieve the result of an asynchronously called method. The method to query the result can be called at any time after the called method has returned: if it is called before completion of the service method execution, it returns instantly; if it is called after completion, it returns

Application "A" calls the "getCurrentTime" method of the wall clock service provided by application "B" asynchronously. After "getCurrentTime" method

*Rationale:* After calling a service method asynchronously, the application shall be able to

execution has completed, Application "A" accesses the result.

<span id="page-14-1"></span>**[RS\_CM\_00215] Communication Management shall trigger the application on**

*Description:* Application developers shall be able to let the platform trigger the application

*Rationale:* After asynchronously calling a method of a specific service instance, it shall be

when the result of an asynchronously called method is available.

is called to notify that the result of "getCurrentTime" is available.

— AUTOSAR CONFIDENTIAL —

Document ID 716: AUTOSAR\_RS\_CommunicationManagement

This feature is currrently not supported. It will be supported with R17-10.

possible to trigger a processing function on the availability of the method result.

Application "A" calls the "getCurrentTime" method of the wall clock service provided by application "B" asynchronously. After "getCurrentTime" method execution has completed, Application "A" a specific function of Application "A"

*Description:*

*Use Case:*

*Supporting*

*Dependencies:* –

*Material:* –

*Type:* draft

*Dependencies:* –

*Material:* –

*Use Case:*

*Supporting*

<span id="page-14-0"></span>**6.4.3 Fields**

15 of 16

c*[\(RS\\_Main\\_01002,](#page-7-4) [RS\\_Main\\_00060\)](#page-7-1)*

c*[\(RS\\_Main\\_01002,](#page-7-4) [RS\\_Main\\_00060\)](#page-7-1)*

providing the result.

get the result of this service method.

**completion of an asynchronously called service method** d

<span id="page-15-0"></span>**7 References**

<span id="page-15-1"></span>[1] System Template

<span id="page-15-3"></span>[3] Main Requirements

AUTOSAR\_RS\_Main

<span id="page-15-2"></span>[2] Glossary

16 of 16

— AUTOSAR CONFIDENTIAL —

Document ID 716: AUTOSAR\_RS\_CommunicationManagement

AUTOSAR\_TPS\_SystemTemplate

AUTOSAR\_TR\_Glossary