Service activation depending on

Retry mechanism in combination

EventGroup subscription updates

Changed Document Status from

 Retry subscription feature added Load Balancing Option added

SubscribeEventgroupNack handling

with Cyclic Offers

Final to published

Several minor bugfixes

Major improvement (SoAd

Debugging support marked as

Clarification of

Minor bugfixes

interaction) Several bugfixes Editorial changes

obsolete Clarifications Minor bugfixes

Editorial changes

from different servers

1 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

**Document Change History**

**Document Title** Specification of Service

Discovery

PNCs

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

2019-11-28 R19-11 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 616

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

Fixed Service Migration support at

Optimized StopSubscribe/Subscribe

Support for more efficient SoAd

 More detailed endpoint handling More detailed message building

Removed chapter(s) on change

No major changes have been made

client side

interface

Editorial changes

Editorial changes

documentation

Initial Release

load

2 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

**Document Change History**

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Administration

2014-10-31 4.2.1 AUTOSAR

2014-03-31 4.1.3 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

3 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the companies that have contributed to it shall not be liable for any use of the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission

The work has been developed for automotive applications only. It has neither been

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

this work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

in writing from the publisher.

work.

7.4.6 [Eventgroup Entries \(Common requirements\)........................................](#page-59-1) 60 7.4.7 [SubscribeEventgroup entry...................................................................](#page-61-0) 62 7.4.8 StopSubscribeEventgroup entry [...........................................................](#page-61-1) 62 7.4.9 [SubscribeEventgroupAck entry.............................................................](#page-62-0) 63 7.4.10 SubscribeEventgroupNack entry [.......................................................](#page-62-1) 63 7.4.11 [Building SubscribeEventgroup entries...............................................](#page-63-0) 64 7.5 [Sending and Receiving of Messages](#page-65-0) ......................................................... 66 7.5.1 [Sequence for message transmission](#page-65-1) .................................................... 66 7.5.2 Sequence for message reception [.........................................................](#page-66-0) 67 7.5.3 Receiving Entries [..................................................................................](#page-67-0) 68 7.6 [Timings and repetitions for Server Service and Event Handlers](#page-72-0) ................ 73 7.6.1 [Initial Wait Phase for Server Services...................................................](#page-72-1) 73 7.6.2 [Repetition Phase for Server Services](#page-74-0) ................................................... 75 7.6.3 [Main Phase for Server Services............................................................](#page-77-0) 78 7.6.4 [Fan out control......................................................................................](#page-79-0) 80 7.6.5 Sharing of SdServerTimer [....................................................................](#page-80-0) 81 7.7 [Timings and repetitions for Client Service and Consumed Eventgroups....](#page-82-0) 83 7.7.1 [Down Phase for Client Services............................................................](#page-82-1) 83 7.7.2 [Initial Wait Phase for Client Services](#page-83-0) .................................................... 84 7.7.3 [Repetition Phase for Client Services.....................................................](#page-85-0) 86 7.7.4 Main Phase for Client Services [.............................................................](#page-87-0) 88 7.7.5 Fan in control [........................................................................................](#page-92-0) 93 7.7.6 [Sharing of SdClientTimer......................................................................](#page-94-0) 95 7.8 Handling of SdServiceGroupS [...................................................................](#page-96-0) 97 7.8.1 SdServiceGroup definitions [..................................................................](#page-96-1) 97 7.9 Extended Production Errors [.......................................................................](#page-97-0) 98 7.10 [Error classification....................................................................................](#page-99-0) 100 7.10.1 [Development Errors.........................................................................](#page-99-1) 100 7.10.2 [Extended Production Errors.............................................................](#page-99-2) 100 7.10.3 Runtime Errors [................................................................................](#page-99-3) 100 7.11 [Error detection..........................................................................................](#page-100-0) 101 7.12 Error notification [.......................................................................................](#page-100-1) 101

5 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

8 [API specification..............................................................................................](#page-101-0) 102

8.1 Imported Types [........................................................................................](#page-101-1) 102 8.2 Type definitions [........................................................................................](#page-101-2) 102 8.2.1 Sd\_ConfigType [...................................................................................](#page-101-3) 102 8.2.2 Sd\_ServerServiceSetStateType [.........................................................](#page-102-0) 103 8.2.3 [Sd\\_ClientServiceSetStateType...........................................................](#page-103-0) 104 8.2.4 [Sd\\_ConsumedEventGroupSetStateType](#page-103-1) ........................................... 104 8.2.5 [Sd\\_ClientServiceCurrentStateType](#page-103-2) .................................................... 104 8.2.6 [Sd\\_ConsumedEventGroupCurrentStateType.....................................](#page-104-0) 105 8.2.7 [Sd\\_EventHandlerCurrentStateType....................................................](#page-104-1) 105 8.2.8 Sd\_ConfigOptionStringType [...............................................................](#page-104-2) 105 8.2.9 [Sd\\_ServiceGroupIdType.....................................................................](#page-106-0) 107 8.3 Function definitions [..................................................................................](#page-106-1) 107 8.3.1 [Sd\\_Init.................................................................................................](#page-106-2) 107 8.3.2 [Sd\\_GetVersionInfo..............................................................................](#page-108-0) 109 8.3.3 Sd\_ServerServiceSetState [.................................................................](#page-109-0) 110 8.3.4 [Sd\\_ClientServiceSetState...................................................................](#page-111-0) 112

10.2.22 SdServerCapabilityRecord [..............................................................](#page-178-0) 179 10.2.23 [SdInstanceDemEventParameterRefs..............................................](#page-179-0) 180 10.2.24 SdBlacklistedVersions [.....................................................................](#page-180-0) 181 10.3 [Published Information...............................................................................](#page-181-0) 182

7 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

8 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

<span id="page-7-0"></span>**1 Introduction and functional overview**

The AUTOSAR Service Discovery module offers functionality to detect and offer available services – i.e. functional entities – within the vehicle network. To do so, it

The Service Discovery module (Sd) is located between the AUTOSAR BSW Mode

**Figure 1 – Interaction of the AUTOSAR Service Discovery module**

Manager module (BswM) and the AUTOSAR Socket Adaptor module (SoAd).

makes use of the IP Multicast and so called SOME/IP-SD messages.

9 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

<span id="page-8-0"></span>**2 Acronyms and abbreviations**

*Description:*

Sd Service Discovery Module in AUTOSAR

SOME/IP Scalable service-Oriented MiddlwarE over IP

BswM Basis software manager ECU Electronic Control Unit DEM Diagnostic Event Manager

SOME/IP-SD SOME/IP Service Discovery

DET Default Error Tracer SD Service Discovery

SoAd Socket Adaptor

*Abbreviation / Acronym:*

10 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

<span id="page-9-0"></span>**3 Related documentation**

[1] AUTOSAR Layered Software Architecture:

[2] AUTOSAR Basis Software Mode Manager: [AUTOSAR\\_SWS\\_BSWModeManager.pdf](http://svn3.autosar.org/repos2/work/22_Releases/40_Release4.0R0003/01_Standard/AUTOSAR_SWS_BSWModeManager.pdf)

[AUTOSAR\\_SWS\\_SocketAdaptor.pdf](http://svn3.autosar.org/repos2/work/22_Releases/40_Release4.0R0003/01_Standard/AUTOSAR_SWS_SocketAdaptor.pdf)

[AUTOSAR\\_SRS\\_BSWGeneral.pdf](http://svn3.autosar.org/repos2/work/22_Releases/40_Release4.0R0003/01_Standard/AUTOSAR_SRS_BSWGeneral.pdf)

<span id="page-9-2"></span>**3.2 Related standards and norms**

N/A

[AUTOSAR\\_EXP\\_LayeredSoftwareArchitecture.pdf](http://svn3.autosar.org/repos2/work/22_Releases/40_Release4.0R0003/02_Auxiliary/AUTOSAR_EXP_LayeredSoftwareArchitecture.pdf)

[5] AUTOSAR PRS SOME/IP Service Discovery Protocol

[6] AUTOSAR RS SOME/IP Service Discovery Protocol

AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol.pdf

AUTOSAR\_RS\_SOMEIPServiceDiscoveryProtocol.pdf

<span id="page-9-1"></span>**3.1 Input documents** 

[3] AUTOSAR Socket Adaptor:

[4] AUTOSAR SRS BSW General

11 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

<span id="page-10-0"></span>**4 Constraints and assumptions**

send wildcard finds for Minor Version.

**4.2 Applicability to car domains**

Although the AUTOSAR SD is able to respond to wildcard requests (ANY) for

Service ID, Instance ID, Major Version, and Minor Version, this module is only able to

This document does not yet contain trace links to the SRS Ethernet, therefore, the

Load Balancing Option (Priority field and Weight field) can be configured for the

<span id="page-10-2"></span>OfferServices. However, the Client does not evaluate these fields.

<span id="page-10-1"></span>**4.1 Limitations**

trace table is empty.

N/A

12 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

In order to be able to report production errors the Service Discovery module has to

<span id="page-11-0"></span>**5 Dependencies to other modules**

<span id="page-11-2"></span>is necessary for the cyclic processes of the Service Discovery.

The BSW Scheduler calls the main functions of the Service Discovery module, which

The BswM module provides the link between the generic mode requests and the

The Socked Adaptor hands over service requests between the Ethernet Stack and

The Service Discovery module shall be able to activate and de-activate the PDU routing from and to TCP/IP-sockets and trigger the initial transport of events

The SoAds Socket Connection Table needs to be pre-configured to receive the unicast and multicast messages sent by Service Discovery modules of other ECUs. As the ECU might be connected to multiple (virtual) networks, there can exist multiple Service Discovery Instances, which may have multiple Socket Connection Table entries. The triples of Unicast Rx, Multicast Rx, and Tx PduIDs for each (virtual) interface need to be configured in the SoAd and known to the Service Discovery

Additionally the Service Discovery module updates endpoint information (IP address and port number) in socket connections (SoAdSocketConnection), which the Service

For robustness reasons these UDP Sockets should only be used for SD messages and the option SoAdSocketUdpStrictHeaderLenCheckEnabledshould be

In order to be able to report development errors, the Service Discovery module has

Discovery module extracts from received Service Discovery messages.

<span id="page-11-1"></span>**5.1 AUTOSAR BSW Scheduler**

**5.2 AUTOSAR BSW Mode Manager**

**5.3 AUTOSAR Socked Adaptor**

**5.4 AUTOSAR Default Error Tracer**

<span id="page-11-5"></span>to have access to the error hook of the Default Error Tracer.

**5.5 AUTOSAR Diagnostic Event Manager**

have access to the Diagnostic Event Manager.

the Service Discovery Module.

<span id="page-11-3"></span>service requests.

(triggered transmit).

module.

<span id="page-11-4"></span>turned on.

13 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

The code file structure shall not be defined within this specification completely. At this point it shall be pointed out that the code-file structure shall include the following files

These files shall contain all link time and post-build time configurable parameters.

The module shall include the Dem.h file. By this inclusion, the APIs to report errors

- Sd\_Lcfg.c – for link time configurable parameters and - Sd\_PBcfg.c – for post build time configurable parameters.

as well as the required Event Id symbols are included.

<span id="page-12-0"></span>**5.6 File structure**

**[SWS\_SD\_00001]**⌈

named:

<span id="page-12-2"></span>⌋()

⌋()

<span id="page-12-1"></span>**5.6.1 Code file structure**

**5.6.2 Header file structure**

**[SWS\_SD\_00003]** ⌈

14 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

<span id="page-13-0"></span>**6 Requirements traceability**

**Requirement Description Satisfied by**

15 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

 Server Services – The local ECU **offers** *Server Service Instances* (i.e. located locally) to the rest of the vehicle and can be considered the server for this

 Client Services – The local ECU **may use** *Server Service Instances* offered by another ECU inside the vehicle and can be considered a client to this Service

<span id="page-14-0"></span>**7 Functional specification**

<span id="page-14-1"></span>**7.1 Background & Rationale**

identify available Service Instances and their locations.

Service Discovery).

on/off.

The main tasks of the Service Discovery Module are managing the availability of functional entities called *services* in the in-vehicle communication as well as controlling the send behavior of event messages. This allows sending only event messages to receivers requiring them (Publish/Subscribe). The solution described here is also known as SOME/IP-SD (Scalable service-Oriented MiddlewarE over IP –

With Service Discovery different ECUs can offer Service Instances and find available Service Instances within the vehicle network. An ECU can stop offering a Service Instance it was offering before. Later finds to such a service instance will remain unanswered. Service Instances are single implementations of a service that is defined by its service interface. In the AUTOSAR context, a find is an operation to

In addition to the status of Service Instances, the Service Discovery is able to control

Event – a message send by an ECU implementing a Service Instance to an

[Figure 2](#page-15-0) shows the interaction between Services and Eventgroups. On the abstract level, the service can contain zero to many Eventgroups. However, when creating the overall system, this information has to be configured into different ECUs with different

Eventgroups, the ServerServices and ClientServices as well as the EventHandlers and ConsumedEventgroups are instantiated from the Services and Eventgroups.

roles (clients and servers). When instancing the Services and the contained

Eventgroup – A logical grouping of 1 or more events. An Eventgroup is part of

Eventgroups, which the Service Discovery can turn on/off in a Publish/Subscribe manner; thus, turning the sending and receiving of the events of this Eventgroup

sending special messages called events. These events are grouped into

Stop Offer – A message that stops offering a Service Instance.

For the remainder of this document, the following definitions apply: Service – A functional entity that offers an interface. Service Instance – A single instance of the Service. Offer – A message entry that offers a Service Instance.

Find – A message entry used to find a Service Instance.

A local ECU needs to deal with two different kinds of services:

ECU using this Service Instance.

a Service.

Service Instance.

Instance.

16 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

**Figure 2 – Overview of Services and Eventgroups**

For Server Services the local ECUs Service Discovery module has to (server role):

are ready and the service is available in the current state of the ECU. Take back the offer of the local service (stop offer), when the service is no

For Client Services the local ECUs Service Discovery module has to (client role):

Send finds depending on the state of the current ECU and its SWCs.

the Service Discovery based Publish/Subscribe use-case one ECU

Service Instance the Publish/Subscribe Client may subscribe via

single multicast messages instead of a unicast message per client.

Services and Eventgroups Instanciated Services and Eventgroups

Publish/Subscribe Client pending some event or time-out.

data from (subscribing to) another ECU (Publish/Subscribe Server with

longer available.

in volatile memory.

in volatile memory.

EventHandler).

«interface» **Service**

1

\*

<span id="page-15-0"></span>«interface» **Eventgroup**

Answer and respond to finds of other ECUs.

Offer the local service, when it is available; i.e. the SWC(s) offering the service

Listen for offers and finds depending of the configuration store this information

Listen for stop offers and depending of the configuration store this information

Service Discovery can be used to manage Publish/Subscribe relationships as well. In

(Publish/Subscribe Client with ConsumedEventgroup) is interested in receiving some

While the Subscribe is defined explicitly in the SD message, the Publish is based on the availability of the service Instance itself (OfferService entry). Based on the offered

As optimization, the SD supports sending event messages to multiple clients using

1

\*

**ServerService ClientService**

1 \*

<sup>1</sup>

**EventHandler ConsumedEventgroup**

1 \*

\*

SubscribeEventgroup entries. The Publish/Subscribe Server will now use this subscription to register the Publish/Subscribe Client as an interested party in some information specified by the subscription and start sending that information to the

17 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

<span id="page-16-0"></span>**7.2 Requirements**

**[SWS\_SD\_00400]**⌈

**[SWS\_SD\_00004]**⌈

**[SWS\_SD\_00005]**⌈

⌋()

BswM module:

**Note:**

⌋()

⌋()

<span id="page-16-1"></span>**7.2.1 General requirements**

It shall be possible to configure the Service Discovery module as an optional AUTOSAR BSW Module. Please refer to the SystemTemplate for configuration.

The Service Discovery shall implement a main function, which shall be called cyclically according to configuration parameter SdMainFunctionCycleTime.

The Service Discovery module shall store the ServiceModeRequest, which is

SdClientService, respectively is referencing a SdServiceGroup

reference to a SdServiceGroup of a SdClientService )

Server SWCs via Sd\_ServerServiceSetState() or,

Client SWCs via Sd\_ClientServiceSetState() or,

Client SWCs via Sd\_ConsumedEventGroupSetState()

- SD\_CONSUMED\_EVENTGROUP\_RELEASED - SD\_CONSUMED\_EVENTGROUP\_REQUESTED

- SD\_SERVER\_SERVICE\_DOWN

- SD\_SERVER\_SERVICE\_AVAILABLE

- SD\_CLIENT\_SERVICE\_RELEASED - SD\_CLIENT\_SERVICE\_REQUESTED

Sd\_ServerServiceSetState() and Sd\_ClientServiceSetState(),

Sd\_ServiceGroupStart and SdServiceGroupStop, if the SdServerService and

 Sd\_ConsumedEventGroupSetState(), if dedicated SdEventGroupS are requested by a SdClientService. (Note: This API call is allowed independ of a

 Sd\_EventHandlerSetState() does currently not exist, since this state is directly deduced from the state of a Server Service by the Service Discovery.

Based on the interaction with SWCs, the following modes can be requested by the

Sd\_ServiceGroupStart() and Sd\_ServiceGroupStop(), respectively:

Sd\_ServiceGroupStart() and Sd\_ServiceGroupStop(), respectively:

respectively, If the SdServerService and SdClientSerivce, respectively, is NOT

provided via the BswM by calling the following APIs:

referencing a SdServiceGroup

18 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

"SD\_CLIENT\_SERVICE\_DOWN" tells the local SWC(s) that this Service Instance is

"SD\_CLIENT\_SERVICE\_AVAILABLE" tells the local SWC(s) that this Service

"SD\_CONSUMED\_EVENTGROUP\_AVAILABLE" tells the local SWC(s) that this Consumed Eventgroup is currently subscribed (i.e. events are received),

"SD\_CONSUMED\_EVENTGROUP\_DOWN" tells the local SWC(s) that this Consumed

"SD\_SERVER\_SERVICE\_DOWN" implies that the local SWC(s) offering this Service

"SD\_SERVER\_SERVICE\_AVAILABLE" implies that the local SWC(s) offering this

"SD\_CLIENT\_SERVICE\_REQUESTED" implies that the local SWC(s) using this service is ready to communicate with this Service Instance and needs this Service

Consumed Eventgroup do not need the events of this Consumed Eventgroup,

The following CurrentStates shall be available for reporting to BswM module via

Consumed Eventgroup need the events of this Consumed Eventgroup.

Instance do not need to communicate with this Service Instance,

"SD\_CLIENT\_SERVICE\_RELEASED" implies that the local SWC(s) using this Service

"SD\_CONSUMED\_EVENTGROUP\_RELEASED" implies that the local SWC(s) using this

"SD\_CONSUMED\_EVENTGROUP\_REQUESTED" implies that the local SWC(s) using this

Instance are not ready to communicate,

Instance,

⌋()

**Note:**

not available,

Instance is available,

**[SWS\_SD\_00007]**⌈

- SD\_CLIENT\_SERVICE\_DOWN

- SD\_CLIENT\_SERVICE\_AVAILABLE

- SD\_CONSUMED\_EVENTGROUP\_DOWN

- SD\_EVENT\_HANDLER\_RELEASED - SD\_EVENT\_HANDLER\_REQUESTED

Eventgroup is not currently subscribed,

- SD\_CONSUMED\_EVENTGROUP\_AVAILABLE

Service Instance are ready to communicate,

BswM\_Sd\_ClientServiceCurrentState(),

BswM\_Sd\_ConsumedEventGroupCurrentState(), and BswM\_Sd\_EventHandlerCurrentState() respectively:

19 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

"SD\_EVENT\_HANDLER\_RELEASED" tells the local SWC(s) that no client is currently

"SD\_EVENT\_HANDLER\_REQUESTED" tells the local SWC(s) that at least one client is

Every configured Server Service Instance shall have an ECU wide, unique

Every configured Client Service Instance shall have an ECU wide, unique

Every configured Consumed Event Group shall have an ECU wide, unique

The IDs defined by the above requirements are needed in order to identify the Service Instances and Eventgroups in the control API between Sd and BswM.

Every Service Discovery Configuration Instance (see configuration container

RxPdu ID for Multicast (see configuration parameter SdInstanceTxPdu,

For different links, separate Service Discovery instance containers shall be

Links in this regards also includes different virtual links using Ethernet VLANs.

This is even valid for Instances or Eventgroups with the same Service ID and/or the

SdInstance) shall have at least one TxPdu ID, one RxPdu ID for Unicast, and one

SdInstanceUnicastRxPdu, and SdInstanceMulticastRxPdu respectively).

Every configured Event Handler shall have an ECU wide, unique

**Note for SWS\_SD\_00011, \_00437, \_00438, and \_00439:**

subscribed to this Eventgroup,

SdServerServiceHandleId.

SdClientServiceHandleId.

SdEventHandlerHandleId.

<span id="page-18-0"></span>same Service Instance ID.

**[SWS\_SD\_00013]**⌈

**[SWS\_SD\_00017]**⌈

configured.

**7.2.2 Ethernet Communication**

SdConsumedEventGroupHandleId.

**[SWS\_SD\_00011]**⌈

**[SWS\_SD\_00437]**⌈

**[SWS\_SD\_00438]**⌈

**[SWS\_SD\_00439]**⌈

⌋()

⌋()

⌋()

⌋()

⌋()

⌋()

**Note:**

currently subscribed to this Eventgroup.

20 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

A SD Instance does only support a single Address Family (i.e. IPv4 or IPv6). This

SdInstanceTxPdu, SdInstanceUnicastRxPdu, and SdInstanceMulticastRxPdu (local

During initialization of the SD module, the API SoAd\_OpenSoCon() shall be called

The SoAd module needs to be initialized before the SD module is initialized.

SoAd\_GetLocalAddr(), and SoAd\_SetRemoteAddr() can never return errors by validating the source code and configuration of Service Discovery and Socket Adaptor. Failures of SoAd\_SetUniqueRemoteAddr(), SoAd\_GetLocalAddr(), and

The Service Discovery module shall store the status of all statically configured

SdServerServiceAutoAvailable set to true, then the state shall be set to

After initialization of the Service Discovery module by the call of the API Sd\_Init(),

SdServerServiceAutoAvailable set to true, is only allowed for Server Services

After initialization of the Service Discovery module by calling of the API Sd\_Init(),

"SD\_CLIENT\_SERVICE\_RELEASED", unless a Client Service Instance has SdClientServiceAutoRequired set to true, then the state shall be set to

An implementer has to guarantee that SoAd\_SetUniqueRemoteAddr(),

<span id="page-19-0"></span>SoAd\_SetRemoteAddr() cannot be recovered from.

Service Instances and Eventgroups separately.

"SD\_SERVER\_SERVICE\_AVAILABLE".

"SD\_CLIENT\_SERVICE\_REQUESTED".

which are NOT referencing a SdServiceGroup.

all configured Server Service Instances shall have the state

all configured Client Service Instances shall have the state

"SD\_SERVER\_SERVICE\_DOWN", unless a Server Service Instance has

address family shall be learned by means of the SoAd configuration of

for all Socket Connections associated with SdInstanceTxPdu, SdInstanceUnicastRxPdu and SdInstanceMulticastRxPdu.

**[SWS\_SD\_00697]**⌈

**[SWS\_SD\_00723]**⌈

**7.2.3 State Handling**

**[SWS\_SD\_00019]**⌈

**[SWS\_SD\_00020]**⌈

**[SWS\_SD\_00021]**⌈

address).

⌋()

⌋()

**Note:**

**Note:**

⌋()

⌋()

⌋()

**Note:**

21 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

SdClientServiceAutoRequire set to true, is only allowed for Client Services

After initialization of the Service Discovery module by calling of the API Sd\_Init(),

"SdConsumedEventGroupAutoRequired" set to true, then the state shall be set to "SD\_CONSUMED\_EVENTGROUP\_REQUESTED" as soon as the associated Client

all configured Eventgroups shall have the state "SD\_CONSUMED\_EVENTGROUP\_

The Service Discovery module shall store all IP address assignment states

released (SD\_CLIENT\_SERVICE\_RELEASED) E\_NO\_OK shall be returned.

SD\_CONSUMED\_EVENTGROUP\_REQUESTED while its Client Service Instance is still

which are NOT referencing a SdServiceGroup.

RELEASED", unless a Consumed Eventgroup has

referenced by server and client Service Instances.

If Sd\_ConsumedEventGroupSetState is called with

**Note:**

⌋()

⌋()

⌋()

**[SWS\_SD\_00440]**⌈

**[SWS\_SD\_00402]**⌈

**[SWS\_SD\_00442]**⌈

Service Instance is requested.

22 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

**[SWS\_SD\_00443]**⌈

**[SWS\_SD\_00024]**⌈

**[SWS\_SD\_00026]**⌈

**[SWS\_SD\_00700]**⌈

configuration parameters:

<span id="page-21-0"></span>⌋()

⌋()

⌋()

⌋()

more of its Eventgroups are still requested

**7.2.4 Interaction with Socket Adaptor**

SD\_CONSUMED\_EVENTGROUP\_RELEASED first.

If a SdClientService is set to SD\_CLIENT\_SERVICE\_RELEASED (via

this the same way as these Eventgroups were called with

the SoAd module using the APIs SoAd\_EnableRouting(),

Sd\_ClientServiceSetState() or Sd\_ServiceGroupStop()) while one or

(SD\_CONSUMED\_EVENTGROUP\_REQUESTED) the Service Discovery shall interpret

The Service Discovery module shall be able to enable/disable routing groups within

SoAd\_DisableSpecificRouting() for Server- and Client Service Instances.

The Service Discovery module shall be able to reference RoutingGroup(s) per Service Instance/Eventgroup. See the following configuration parameters:

SdClientServiceActivationRef (in SdConsumedMethods)

 SdServerServiceActivationRef (in SdProvidedMethods) SdEventActivationRef (in SdEventHandlerMulticast)

The Service Discovery module shall be able to reference SocketConnections and SocketConnectionGroups per Service Instance/Eventgroup. See the following

 SdClientServiceTcpRef (Service Instance and Eventgroups) SdClientServiceUdpRef (Service Instance and Eventgroups) SdConsumedEventGroupMulticastGroupRef (Eventgroup) SdServerServiceTcpRef (Service Instance and Eventgroups) SdServerServiceUdpRef (Service Instance and Eventgroups)

SdConsumedEventGroupMulticastActivationRef

 SdEventActivationRef (in SdEventHandlerTcp) SdEventTriggeringRef (in SdEventHandlerTcp) SdEventActivationRef (in SdEventHandlerUdp) SdEventTriggeringRef (in SdEventHandlerUdp)

 SdConsumedEventGroupTcpActivationRef SdConsumedEventGroupUdpActivationRef

**[SWS\_SD\_00699]**⌈The Service Discovery module shall be able to trigger the sending of initial Events using the API SoAd\_IfSpecificRoutingGroupTransmit().

SoAd\_DisableRouting(), SoAd\_EnableSpecificRouting(), and

23 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

SdMulticastEventSoConRef in SdEventHandlerMulticast

The Service Discovery module shall only call SoAd\_IfTransmit() if an IP address is assigned; i.e.: Sd\_LocalIpAddrAssignmentChg() has been called with the

For all SD messages sent and received via the Socket Adaptor module, the header

SoAdTxPduHeaderId and the SoAdRxPduHeaderId shall be set to 0xFFFF8100

**Note:** This ensures that the SoAd creates the first part of the SOME/IP header (32bit

The socket connection is not used by a ClientService anymore. I.e. no Offer

connection shall not be reset if the routings get disabled because the

**Note:** This requirement does not apply to the socket connections used for service

 The socket connection is not used by an Eventhandler anymore. I.e. the client has unsubscribed all Eventgroups using this socket connection. The socket

was received, a Stop Offer was received or the TTL has expired.

SdEventHandlerMulticastThreshold was reached.

Message ID followed by a 32bit Length field) as needed for SOME/IP-SD. The remainder of the SD messages is created by this module (see chapter [7.3\)](#page-24-0).

Every wildcard socket connection shall be reset to wildcard using SoAd\_ReleaseRemoteAddr() if all of the following conditions apply: The remote address of a socket connection has been set by SD.

For all SD messages sent and received via the Socket Adaptor module, the

(Eventgroup)

current state TCPIP\_IPADDR\_STATE\_ASSIGNED.

Ignore, if SoAd\_IfTransmit() returns E\_NOT\_OK.

**[SWS\_SD\_00029]**⌈

**[SWS\_SD\_00709]**⌈

**[SWS\_SD\_00459]**⌈

**[SWS\_SD\_00460]**⌈

**[SWS\_SD\_00481]**⌈

respectively.

mode shall be activated.

⌋()

⌋()

⌋()

⌋()

⌋()

⌋()

discovery.

24 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

<span id="page-23-0"></span>**7.2.5 Subscribe Eventgroup retry handling**

their interval between cyclic offers in the main phase

was received.

⌋()

⌋()

⌋()

**[SWS\_SD\_00735]**⌈

**[SWS\_SD\_00736]**⌈

running

**[SWS\_SD\_00737]**⌈

**[SWS\_SD\_00738]**⌈

shall raise the runtime error

a ServerService where

The Subscribe Eventgroup retry mechanism is an optional feature for ClientServices. This could be used to speed up the recovery if a SOME/IP-SD message is lost (e.g. SubscribeEventGroupAck) and the interval between cycle offers are to large to get a fast recovery, or to speed up subscriptions if an Eventgroup is requested

somewhere between two cyclic offers. The timing behavior of Subscribe Eventgroup retry mechanism could be configured per ClientService and has to match to the timing behavior of the corresponding ServerService (see TPS SysT constr\_5095). For ServerServices which have their TLL (SdServerTimerTTL) set to 0xFFFFFF and

Eventgroup retry to 0xFF (see TPS SysT constr\_5096). This would mean to retry the

The subscribe Eventgroup retry handling shall only be processed for Eventgroups of

SdSubscribeEventgroupRetryMax is set to a value greater than 0, every time a

 the corresponding client service subscription retry delay timer shall be started and set to SdSubscribeEventgroupRetryDelay, if the timer is not already

If the client service subscription retry delay timer elapsed and the counts of retries of subscription (SdSubscribeEventgroupRetryMax) did not exceed for a configured Eventgroup, the subscription for the Eventgroup shall be re-triggered by sending a combination of StopSubscribeEventgroup/SubscribeEventgroup, and the retry

(SdSubscribeEventgroupRetryMax) exceeds, the ServiceDiscovery module

SD\_CONSUMED\_EVENTGROUP\_REQUESTED, the following actions shall be done:

the Eventgroup subscription retry counter shall be initialized with 1

counter shall be incremented. If the counts of retries of subscription

"SD\_E\_COUNT\_OF\_RETRY\_SUBSCRIPTION\_EXCEEDED".

and only if SdSubscribeEventgroupRetryEnable is set to TRUE.

SD\_CONSUMED\_EVENTGROUP\_REQUESTED and no SubscribeEventGroupAck

(SdServerTimerOfferCyclicDelay) set to 0, it's possible to set the Subscribe

subscription to a EventGroup as along as the EventGroup is set to

SdSubscribeEventgroupRetryMax is greater than 0,

If SdSubscribeEventgroupRetryEnable is set to TRUE and

Consumed Eventgroup transit to the state

25 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

The retry of a subscription for a requested Eventgroup shall be stopped for the

received for the requested Eventgroup.

"SD\_CONSUMED\_EVENTGROUP\_RELEASED".

If SdSubscribeEventgroupRetryEnable is set to TRUE and

continue as long as all of the following conditions are fulfilled:

"SD\_CONSUMED\_EVENTGROUP\_REQUESTED"

If the requested Eventgroup is set to

the corresponding Eventgroup is set to

requested Eventgroup.

If a SubscribeEventGroupAck or SubscribeEventGroupNack was

SubscribeEventgroupRetryMax is set to 0xFF, the retries of subscription shall

no SubscribeEventGroupAck or no SubscribeEventGroupNack was

The client service subscription retry delay timer shall be cancelled, if the retry is finished for all Eventgroups of a ClientService according to SWS\_SD\_00738.

If the count of retries exceeds SdEventgroupSubscribeRetryMax of the

following conditions:

**[SWS\_SD\_00739]**⌈

received

**[SWS\_SD\_00740]**⌈

⌋()

⌋()

<span id="page-24-0"></span>⌋()

26 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

Entries Array (length in bytes defined by the "Length of Entries Array")

Option Array (length in bytes defined by the "Length of Options Array")

=0x01 Interface Version [8 bit] =0x01 Message Type [8 bit] =0x02 Return Code [8 bit] =0x00 Request ID (Client ID / Session ID) [32 bit] <sup>0</sup> <sup>1</sup> <sup>2</sup> <sup>3</sup> <sup>4</sup> <sup>5</sup> <sup>6</sup> <sup>7</sup> <sup>8</sup> <sup>9</sup> <sup>10</sup> <sup>11</sup> <sup>12</sup> <sup>13</sup> <sup>14</sup> <sup>15</sup> <sup>16</sup> <sup>17</sup> <sup>18</sup> <sup>19</sup> <sup>20</sup> <sup>21</sup> <sup>22</sup> <sup>23</sup> <sup>24</sup> <sup>25</sup> <sup>26</sup> <sup>27</sup> <sup>28</sup> <sup>29</sup> <sup>30</sup> <sup>31</sup> bit offset

Length of Entries Array [32 bit]

Entries Array

Length of Options Array [32 bit]

Options Array

If not defined otherwise, all fields in the Service Discovery messages shall be in

All Service Discovery messages shall follow the Service Discovery Message layout

The Service Discovery message format shall contain the following fields in the

**Figure 3 – Overview of the Service Discovery message format**

Flags [8 bit] Reserved [24 bit]

Network Byte Order (i.e. Big Endian Byte Order).

Request ID (Client ID / Session ID) [32 Bit]

<span id="page-25-0"></span>**7.3 Message format**

Protocol Version [8 bit]

<span id="page-25-1"></span>**[SWS\_SD\_00037]**⌈

**[SWS\_SD\_00030]**⌈

shown in [Figure 3.](#page-25-1)

**[SWS\_SD\_00031]**⌈

Flags [8 bit]

Reserved [24 bit]

 Protocol Version [8 bit] Interface Version [8 Bit] Message Type [8 bit] Return Code [8 bit]

Length of Entries Array [32 bit]

Length of Options Array [32 bit]

following order:

⌋()

⌋()

⌋()

AUTOSAR CP R19-11

Covered by Length

Covered by Length

27 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

The Protocol Version field is used to describe the current version of SOME/IP.

The length of the Protocol Version field shall be 8 bits.

This chapter describes the requirements related to the Request ID field. The Request ID is made up of Client ID and Session ID. While the Client ID is not used for Service Discovery, the Session ID is used to detect the reboot or restart of other Service Discovery instances in the vehicle in order to repair the local state of the Service

The Request ID field shall consist of a Client ID field [16 bits] and a Session ID field

After initialization of the Service Discovery Module, the Session ID for messages sent

The Session ID shall be incremented and stored separately for multicast and every single unicast communication partner every time SoAd\_IfTransmit() is called.

message sent out to the multicast address has Session ID 0x0001 as well as the first

Every time, the Session ID wraps around, the Session ID shall restart with the value

**Note to SWS\_SD\_00036:** Wrap around means that the current value of the Session ID is the max value (0xFFFF) and the next increment would mean the counter must

**Note to SWS\_SD\_00034 and SWS\_SD\_00035:** This means that the first SD

SD message sent out to any unicast communication partner has the Session ID

<span id="page-26-0"></span>**7.3.1 Request ID**

Discovery module.

**[SWS\_SD\_00032]**⌈

**[SWS\_SD\_00033]**⌈

**[SWS\_SD\_00034]**⌈

**[SWS\_SD\_00035]**⌈

0x0001 as well.

**[SWS\_SD\_00036]**⌈

**[SWS\_SD\_00140]**⌈

**7.3.2 Protocol Version field**

by the local ECU shall be 0x0001.

The Client ID shall be set statically to 0x0000.

[16 bits].

⌋()

⌋()

⌋()

⌋()

⌋()

⌋()

⌋()

0x0001.

<span id="page-26-1"></span>start again.

28 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

**[SWS\_SD\_00141]**⌈

**[SWS\_SD\_00142]**⌈

**[SWS\_SD\_00143]**⌈

**[SWS\_SD\_00144]**⌈

**[SWS\_SD\_00145]**⌈

**7.3.5 Return Code field**

statically set to 0x00.

**[SWS\_SD\_00146]**⌈

**[SWS\_SD\_00147]**⌈

**7.3.4 Message Type field**

**7.3.3 Interface Version field**

<span id="page-27-0"></span>⌋()

⌋()

<span id="page-27-1"></span>⌋()

⌋()

<span id="page-27-2"></span>⌋()

⌋()

⌋()

The value for the Protocol Version field shall be statically set to 0x01.

The value for the Interface Version field shall be statically set to 0x01.

The value for the Message Type field shall be statically set to 0x02.

The Return Code is used to signal whether a request was successfully been

processed. This is not applicable for SOME/IP-SD; therefore, the return code will be

service; i.e. the current version of SOME/IP-SD itself.

The length of the Interface Version field shall be 8 bits.

The length of the Message Type field shall be 8 bits.

The length of the Return Code field shall be 8 bits.

The Return Code field shall be statically set to 0x00.

The Interface Version field is used to describe the current version of the SOME/IP

The Message Type field is used to differentiate the types of SOME/IP messages. SOME/IP-SD uses only event messages; thus, it always uses the same type.

29 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

With the Flags field the SOME/IP-SD header starts. It is used to signal global Service Discovery information, which includes currently the state of the last reboot as well as

The first bit of the Flags field (highest order bit) shall be called Reboot Flag.

The Reboot Flag shall be set to '1' for all messages after reboot until the Session ID

of the Request ID field wraps and thus starts with 0x0001 again. After that the

The Service Discovery shall keep track of the last received of a communication partner Session ID value and Reboot Flag value independently for unicast and multicast. This means that the communication partners values received over

A reboot of the communication partner shall be detected based on consecutive Service Discovery messages (for communication partner; unicast and multicast

The Service Discovery may also detect reboots based on the unicast information.

A reboot detected with Session ID and Reboot Flag shall lead to expiration of the

In case of a reboot of a server, of which the client uses a service, the client shall handle the reboot as if a Stop Offer entry was received (see also SWS\_SD\_00367

In case of a reboot of a server, of which the client uses a service, the server shall handle the reboot as if a StopSubscribeEventgroup entry was received (see also

Session ID does not increase, while Reboot Flag stays '1'.

local state that is controlled by this communication partner.

<span id="page-28-0"></span>**7.3.6 Flags field**

**[SWS\_SD\_00149]**⌈

**[SWS\_SD\_00150]**⌈

**[SWS\_SD\_00151]**⌈

**[SWS\_SD\_00445]**⌈

**[SWS\_SD\_00446]**⌈

**[SWS\_SD\_00447]**⌈

**[SWS\_SD\_00448]**⌈

for further details)

Reboot Flag shall be set to '0'.

separated) in the following two ways:

Reboot Flag changes from '0' to '1' or

⌋()

⌋()

⌋()

⌋()

⌋()

⌋()

the capability of receiving unicast messages.

The length of the Flags field shall be 8 bits.

multicast shall not be updated by a unicast message.

30 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

Two types of Entries exist: Type 1 Entries for Services and Type 2 Entries for

The first field of the Entries Array shall carry the amount of bytes of the Entries Array

SWS\_SD\_00345 for further details).

The second bit of the Flag field (second highest order bit) shall be called Unicast

The Unicast Flag of the Flag field shall be set to Unicast Flag and shall be set to '1',

This Reserved field is not currently used and left empty for further enhancements of

When SOME/IP-SD find or offers Service Instances or handles subscriptions this is done by so called entries, which are transported in the entry array of the SOME/IP-

meaning: This ECU supports receiving Unicast messages.

Undefined bits within the Flag field shall be statically set to '0'.

All bits of the Reserved field shall be statically set to 0 binary.

The length of the first field of the Entries Array shall be 32 bits.

(excluding this 32 bit field carrying the length information).

The length of the Reserved field shall be 24 bits.

⌋()

Flag. ⌋()

⌋()

<span id="page-29-0"></span>⌋()

⌋()

<span id="page-29-1"></span>⌋()

⌋()

⌋()

**[SWS\_SD\_00152]**⌈

**[SWS\_SD\_00153]**⌈

**[SWS\_SD\_00154]**⌈

**7.3.7 Reserved field**

**[SWS\_SD\_00155]**⌈

**[SWS\_SD\_00156]**⌈

**7.3.8 Entries Array**

**[SWS\_SD\_00157]**⌈

**[SWS\_SD\_00158]**⌈

Eventgroups.

SD message (see [Figure 3\)](#page-25-1). **7.3.8.1 Length of Entries Array**

**7.3.8.2 Entry Format Type 1**

the SOME/IP-SD protocol.

31 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

The "Index First Option Run" field of the Type 1 Entry format layout shall have a fixed

The "Index First Option Run" field of the Type 1 Entry format layout shall carry the

index of the first option of the first option run of this entry in the option array.

**[SWS\_SD\_00159]**⌈

**[SWS\_SD\_00160]**⌈

**[SWS\_SD\_00161]**⌈

Type [8 bits]

TTL [24 bits]

**[SWS\_SD\_00162]**⌈

**[SWS\_SD\_00163]**⌈

**[SWS\_SD\_00164]**⌈

size of 8 bits.

 # of opt 1 [4 bits] # of opt 2 [4 bits] Service ID [16 bits] Instance ID [16 bits] Major Version [8 bits]

 Index 1st option [8 bits] Index 2nd option [8 bits]

Minor Version [32 bits]

0x00 to encode FindService

⌋()

⌋()

⌋()

⌋()

⌋()

⌋()

values:

The Type 1 Entries shall have the following layout:

Major Version TTL

The length of the Type 1 Entry shall be 16 bytes.

Type <sup>0</sup> <sup>1</sup> <sup>2</sup> <sup>3</sup> <sup>4</sup> <sup>5</sup> <sup>6</sup> <sup>7</sup> <sup>8</sup> <sup>9</sup> <sup>10</sup> <sup>11</sup> <sup>12</sup> <sup>13</sup> <sup>14</sup> <sup>15</sup> <sup>16</sup> <sup>17</sup> <sup>18</sup> <sup>19</sup> <sup>20</sup> <sup>21</sup> <sup>22</sup> <sup>23</sup> <sup>24</sup> <sup>25</sup> <sup>26</sup> <sup>27</sup> <sup>28</sup> <sup>29</sup> <sup>30</sup> <sup>31</sup> bit offset Index 1st options Index 2nd options # of opt <sup>1</sup> # of opt <sup>2</sup>

**Figure 4 – Layout of Type 1 Entries (Entries for Services)**

The Type 1 format shall contain the following fields in the following order and sizes:

The Type field of the Type 1 Entry format layout shall carry one of the following

0x01 to encode OfferService and StopOfferService

Service ID Instance ID

Minor Version

32 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

The Service ID field of the Type 1 Entry format layout shall carry the Service ID of the

The "Index Second Option Run" field of the Type 1 Entry format layout shall have a

The "Index Second Option Run" field of the Type 1 Entry format layout shall carry the

index of the first option of the second option run of this entry in the option array.

The "Number of Option 1" field of the Type 1 Entry format layout shall have a fixed

The "Number of Option 1" of the Type 1 Entry format layout shall carry the number of

The "Number of Option 2" field of the Type 1 Entry format layout shall have a fixed

The "Number of Option 2" field of the Type 1 Entry format layout shall carry the

For empty runs the Index (i.e. Index First Option Run and/or Index Second Option

Implementations shall accept and process incoming SD messages with option run

The Service ID field of the Type 1 Entry format shall have a fixed size of 16 bits.

service, statically configured using the parameter SdServerServiceID and

If the number of options is set to zero, the option run is considered empty.

**[SWS\_SD\_00165]**⌈

fixed size of 8 bits.

**[SWS\_SD\_00166]**⌈

**[SWS\_SD\_00167]**⌈

**[SWS\_SD\_00168]**⌈

**[SWS\_SD\_00169]**⌈

**[SWS\_SD\_00170]**⌈

**[SWS\_SD\_00622]**⌈

**[SWS\_SD\_00623]**⌈

**[SWS\_SD\_00624]**⌈

**[SWS\_SD\_00172]**⌈

**[SWS\_SD\_00173]**⌈

Run) shall be set to zero.

size of 4 bits.

options the first option run uses.

number of options the second option run uses.

length set to zero and option index not set to zero.

size of 4 bits.

⌋()

⌋()

⌋()

⌋()

⌋()

⌋()

⌋()

⌋()

⌋()

⌋()

33 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

The Minor Version field of the Type 1 Entry format layout shall have a fixed size of 32

SdClientServiceID, depending on being a server or client entry.

the service, statically configured using the parameter

The Instance ID field of the Type 1 Entry format layout shall have a fixed size of 16

The Instance ID field of the Type 1 Entry format layout shall carry the Instance ID of

SdServerServiceInstanceID and SdClientServiceInstanceID, depending

If not a single but all instances are addressed, the Instance ID field of the Type 1

The Major Version field of the Type 1 Entry format layout shall have a fixed size of 8

The Major Version field of the Type 1 Entry format layout shall carry the

SdServerServiceMajorVersion and SdClientServiceMajorVersion,

The TTL field of the Type 1 Entry format layout shall have a fixed size of 24 bits.

The TTL field of the Type 1 Entry format layout defines the lifetime of the entry in

seconds configured using the parameter SdServerTimerTTL and SdClientTimerTTL, except for Stop-Entries, which have a TTL of 0.

The Minor Version field of the Type 1 Entry format layout shall carry the

⌋()

bits. ⌋()

⌋()

⌋()

bits. ⌋()

⌋()

⌋()

⌋()

bits. ⌋()

**[SWS\_SD\_00174]**⌈

**[SWS\_SD\_00175]**⌈

**[SWS\_SD\_00176]**⌈

**[SWS\_SD\_00177]**⌈

**[SWS\_SD\_00178]**⌈

**[SWS\_SD\_00179]**⌈

**[SWS\_SD\_00180]**⌈

**[SWS\_SD\_00181]**⌈

**[SWS\_SD\_00182]**⌈

on being a server or client entry.

Entry format layout shall be set to 0xFFFF.

depending on being a server or client entry.

34 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

The "Index First Option Run" field of the Type 2 Entry format layout shall have a fixed

The Type field of the Type 2 Entry format layout shall carry one of the following

0x06 to encode SubscribeEventgroup and StopSubscribeEventgroup

0x07 to encode SubscribeEventgroupAck and SubscribeEventgroupNack⌋()

The "Index First Option Run" field of the Type 2 Entry format layout shall carry the

index of the first option of the first option run of this entry in the option array.

values, depending on the purpose of the message sent:

SdServerServiceMinorVersion and SdClientServiceMinorVersion.

Type <sup>0</sup> <sup>1</sup> <sup>2</sup> <sup>3</sup> <sup>4</sup> <sup>5</sup> <sup>6</sup> <sup>7</sup> <sup>8</sup> <sup>9</sup> <sup>10</sup> <sup>11</sup> <sup>12</sup> <sup>13</sup> <sup>14</sup> <sup>15</sup> <sup>16</sup> <sup>17</sup> <sup>18</sup> <sup>19</sup> <sup>20</sup> <sup>21</sup> <sup>22</sup> <sup>23</sup> <sup>24</sup> <sup>25</sup> <sup>26</sup> <sup>27</sup> <sup>28</sup> <sup>29</sup> <sup>30</sup> <sup>31</sup> bit offset Index 1st options Index 2nd options # of opt <sup>1</sup> # of opt <sup>2</sup>

**Figure 5 – Layout of Type 2 Entries (Entries for Eventgroups)**

The Type 2 format shall contain the following fields in the following order and sizes:

Service ID Instance ID

Reserved (0x000) Counter Eventgroup ID

The Type 2 Entries format shall be used for Eventgroups.

Major Version TTL

The length of Type 2 Entries shall be 16 bytes.

⌋()

⌋()

⌋()

⌋()

**7.3.8.3 Entry Format Type 2**

**[SWS\_SD\_00183]**⌈

**[SWS\_SD\_00184]**⌈

Type [8 bits]

TTL [24 bits]

**[SWS\_SD\_00385]**⌈

**[SWS\_SD\_00386]**⌈

**[SWS\_SD\_00185]**⌈

 Reserved [12 bits] Counter [4 bits]

Eventgroup ID [16 bits]

 # of opt 1 [4 bits] # of opt 2 [4 bits] Service ID [16 bits] Instance ID [16 bits] Major Version [8 bits]

 Index 1st option [8 bits] Index 2nd option [8 bits]

35 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

The "Index Second Option Run" field of the Type 2 Entry format layout shall carry the

The "Index Second Option Run" field of the Type 2 Entry format layout shall have a

The "Number of Option 1" field of the Type 2 Entry format layout shall have a fixed

The "Number of Option 1" field of the Type 2 Entry format layout shall carry the

The "Number of Option 2" field of the Type 2 Entry format layout shall have a fixed

The "Number of Option 2" field of the Type 2 Entry format layout shall carry the

For empty runs the Index (i.e. Index First Option Run and/or Index Second Option

Implementations shall accept and process incoming SD messages with option run

If the number of options is set to zero, the option run is considered empty.

index of the first option of the second option run of this entry in the option array.

size of 8 bits.

**[SWS\_SD\_00187]**⌈

**[SWS\_SD\_00186]**⌈

fixed size of 8 bits.

**[SWS\_SD\_00387]**⌈

**[SWS\_SD\_00188]**⌈

**[SWS\_SD\_00189]**⌈

**[SWS\_SD\_00190]**⌈

**[SWS\_SD\_00625]**⌈

**[SWS\_SD\_00626]**⌈

**[SWS\_SD\_00627]**⌈

**[SWS\_SD\_00192]**⌈

Run) shall be set to zero.

size of 4 bits.

number of options the first option run uses.

number of options the second option run uses.

length set to zero and option index not set to zero.

The Service ID field of the Type 2 shall have a fixed size of 16 bits.

size of 4 bits.

⌋()

⌋()

⌋()

⌋()

⌋()

⌋()

⌋()

⌋()

⌋()

⌋()

⌋()

36 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

The Service ID field of the Type 2 Entry format layout shall carry the Service ID of the

SdServerServiceID and SdClientServiceID, depending on being a server or

The Instance ID field of the Type 2 Entry format layout shall have a fixed size of 16

The Instance ID field of the Type 2 Entry format layout shall carry the Instance ID of

SdServerServiceInstanceID and SdClientServiceInstanceID, depending

The Major Version field of the Type 2 Entry format layout shall have a fixed size of 8

The Major Version field of the Type 2 Entry format layout shall carry the

SdServerServiceMajorVersion and SdClientServiceMajorVersion,

The TTL field of the Type 2 Entry format layout shall have a fixed size of 24 bits.

The TTL field of the Type 2 Entry format layout defines the lifetime of the entry in

The Reserved field of the Type 2 Entry format layout shall have a fixed size of 12

The Reserved field, which follows the TTL field of the Type 2 Entry format layout,

SdClientTimerTTL, except for Stop- or Nack-Entries, which use a TTL of 0.

seconds configured using the parameter SdServerTimerTTL and

eventgroups service, statically configured using the parameter

the eventgroups service statically configured using the parameter

**[SWS\_SD\_00193]**⌈

**[SWS\_SD\_00194]**⌈

**[SWS\_SD\_00195]**⌈

**[SWS\_SD\_00197]**⌈

**[SWS\_SD\_00198]**⌈

**[SWS\_SD\_00199]**⌈

**[SWS\_SD\_00200]**⌈

**[SWS\_SD\_00201]**⌈

**[SWS\_SD\_00202]**⌈

shall be statically set to 0x000.

on being a server or client entry.

depending on being a server or client entry.

client entry.

⌋()

bits. ⌋()

⌋()

bits. ⌋()

⌋()

⌋()

⌋()

bits. ⌋()

⌋()

37 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

**Figure 6 – Configuration Option**

The Counter field of the Type 2 Entry format layout shall have a fixed size of 4 bits.

The Counter field, which follows the Reserved filed of the Type 2 Entry format layout, is used to differentiate identical Type 2 Entries (e.g. multiple subscriptions to same

The Eventgroup ID field of the Type 2 Entry format layout shall have a fixed size of

The Eventgroup ID field of the Type 2 Entry format layout shall carry the ID of an

Type 2 Entries (Entries for Eventgroups) shall not use "any values" as Service ID (i.e.

0xFFFF), Instance ID (i.e. 0xFFFF), Eventgroup ID (i.e. 0xFFFF), and/or Major

The Option array is the last part of the Service Discovery Message (see [Figure 3\)](#page-25-1).

The Configuration Option transports additional attributes of entries in the Service Discovery messages. Between 0 and n configuration items can be transported using the Configuration Option. These configuration items can include for example the

Type (=0x01) <sup>0</sup> <sup>1</sup> <sup>2</sup> <sup>3</sup> <sup>4</sup> <sup>5</sup> <sup>6</sup> <sup>7</sup> <sup>8</sup> <sup>9</sup> <sup>10</sup> <sup>11</sup> <sup>12</sup> <sup>13</sup> <sup>14</sup> <sup>15</sup> <sup>16</sup> <sup>17</sup> <sup>18</sup> <sup>19</sup> <sup>20</sup> <sup>21</sup> <sup>22</sup> <sup>23</sup> <sup>24</sup> <sup>25</sup> <sup>26</sup> <sup>27</sup> <sup>28</sup> <sup>29</sup> <sup>30</sup> <sup>31</sup> bit offset Length Reserved (=0x00)

Zero-terminated Configuration String ([len]id=value[len]id=value[0])

The options in the options array carry additional information.

Eventgroup, configured using the parameter SdConsumedEventGroupID.

**[SWS\_SD\_00691]**⌈

**[SWS\_SD\_00692]**⌈

**[SWS\_SD\_00203]**⌈

**[SWS\_SD\_00204]**⌈

**[SWS\_SD\_00476]**⌈

Version (i.e. 0xFF).

**7.3.9 Options Array**

**7.3.9.1 Configuration Option**

name of the host or the Service.

Eventgroup).

⌋()

⌋()

⌋()

<span id="page-36-0"></span>⌋()

16 bits. ⌋()

AUTOSAR CP R19-11

Covered by Length

(incl.

38 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

o The length of this *config\_item\_string* is written as uint8 to the

o The *config\_item\_string* is appended to the configuration string. Append a 0x00 uint8 at the end. This means no further *config\_item\_string*

o A *config\_item\_string* is constructed of the concatenation of key, "=", and

The use of configuration options is limited to Type 1 Entries of any Service-ID and

The option format shall contain the following fields in the following order and sizes:

Zero-terminated Configuration String (format e.g. for two configuration items

The Length field shall carry the total number of bytes occupied by the configuration

The Type field of the Configuration Option field shall be statically set to 0x01.

The Reserved field of the Configuration Option field shall be statically set to 0x00.

option, excluding the 16 bit Length field and the 8 bit type flag.

The Configuration String shall be constructed as follows from the

 For every SdServerCapabilityRecordKey/ SdServerCapabilityRecordValue or

SdClientServiceCapabilityRecordKey/

SdClientServiceCapabilityRecordValue pair:

SdServerCapabilityRecord and SdClientCapabilityRecord (Eventgroups of Services with ID 0xFFFE shall include the Services

**[SWS\_SD\_00715]**⌈

**[SWS\_SD\_00205]**⌈

**[SWS\_SD\_00206]**⌈

**[SWS\_SD\_00207]**⌈

**[SWS\_SD\_00208]**⌈

**[SWS\_SD\_00292]**⌈

CapabilityRecord):

follows.

value.

**Example for Configuration Option**:

configuration string.

 Length [16 bits] Type [8 bits] Reserved [8 bits]

⌋()

⌋()

⌋()

⌋()

⌋()

⌋()

Type 2 Entries of Service-ID 0xFFFE.

[len]id=value[len]id=value[0])

39 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

When receiving a Service Discovery message offering a service and transporting an IPv4 Endpoint Option, ECUs receiving this message can dynamically configure the

Socket Adaptor for using this service by updating a Socket Connection.

This chapter describes the fields and values of the IPv4 Endpoint Option, which transports IP Address, Layer 4 Protocols (e.g. UDP or TCP), and Port Number; thus,

Type (=0x01) <sup>0</sup> <sup>1</sup> <sup>2</sup> <sup>3</sup> <sup>4</sup> <sup>5</sup> <sup>6</sup> <sup>7</sup> <sup>8</sup> <sup>9</sup> <sup>10</sup> <sup>11</sup> <sup>12</sup> <sup>13</sup> <sup>14</sup> <sup>15</sup> <sup>16</sup> <sup>17</sup> <sup>18</sup> <sup>19</sup> <sup>20</sup> <sup>21</sup> <sup>22</sup> <sup>23</sup> <sup>24</sup> <sup>25</sup> <sup>26</sup> <sup>27</sup> <sup>28</sup> <sup>29</sup> <sup>30</sup> <sup>31</sup> bit offset Length (=0x0010) Reserved (=0x00)

**Figure 7 – Example for Configuration Option**

Receiving a config\_item\_string without an "=" sign shall be interpreted as key present

Multiple config\_item\_string with the same key in a single configuration option shall be

If SdInstanceHostname exists, a key "hostname" with the value set to the string of

Non-SOME/IP-Services exist, that are not identified by a unique 16 Bit Service ID but a unique value of the key *otherserv*. These services use the Service ID 0xFFFE and must always carry a configuration option with an *otherserv* record. ECUs receiving an entry with Service ID 0xFFFE shall use the configuration option and the *otherserv* record within in order to identify the relevant Service or Eventgroup configuration

this configuration item shall be added to the Configuration Option.

the information needed to communicate with a service.

[5] <sup>a</sup> b <sup>c</sup>

 <sup>x</sup> [7] d e f <sup>=</sup> 1

SdClientServiceCapabilityRecordValue are allowed to be empty.

2 3 [0]

This means that after "=" the next length uint8 or "0" follows.

SdServerCapabilityRecordValue and

=

**[SWS\_SD\_00461]**⌈

**[SWS\_SD\_00466]**⌈

**[SWS\_SD\_00467]**⌈

**[SWS\_SD\_00468]**⌈

**[SWS\_SD\_00293]**⌈

**7.3.9.2 IPv4 Endpoint Option**

without value.

supported.

⌋()

⌋()

⌋()

⌋()

item. ⌋()

AUTOSAR CP R19-11

Covered by Length

(incl.

Reserved

)

Type (=0x04)

0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31 bit offset Length (=0x0009) Reserved (=0x00)

**Figure 8 – IPv4 Endpoint Option format**

IPv4-Address [32bit]

Reserved (=0x00) L4-Proto (TCP/UDP…) Port Number

40 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

AUTOSAR CP R19-11

Covered by Length

(incl.

41 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

The Layer 4 Protocol field [8 bits] (*L4-Proto*) of the IPv4 Endpoint Option shall be set

Every OfferService entry shall reference up to two IPv4 Endpoint Options (up to one for UDP and up to one for TCP) that describe endpoint(s) (IP and Port) the server

Different service instances of the same service on the same ECU shall use different endpoints, so that they can be differentiated by the endpoints. Different services may

Every SubscribeEventgroup entry shall reference up to two IPv4 Endpoint Options (up to one for UDP and up to one for TCP) that describe(s) the endpoints (IP and Port) the client wishes to receive events. The client shall use these endpoints for

accepts methods on and sends events from for this service instance.

The *Length* field of the IPv4 Endpoint Option shall be set to 0x0009.

**Note**: That is the size of this option not including the length and type fields.

The *Type* field of the IPv4 Endpoint Option shall be statically set to 0x04.

The *Reserved* field of the IPv4 Endpoint Option (followed by the IPv4-Address field)

The *IPv4-Address* field [32 bits] of the IPv4 Endpoint Option shall be set to the local

The *Reserved* field of the IPv4 Endpoint Option shall statically be set to 0x00.

to one of the following values, depending on the port specified:

**[SWS\_SD\_00653]**⌈

**[SWS\_SD\_00654]**⌈

**[SWS\_SD\_00655]**⌈

**[SWS\_SD\_00209]**⌈

**[SWS\_SD\_00210]**⌈

**[SWS\_SD\_00211]**⌈

**[SWS\_SD\_00212]**⌈

**[SWS\_SD\_00213]**⌈

**[SWS\_SD\_00214]**⌈

 0x06: TCP 0x11: UDP

shall be statically set to 0x00.

IP address of the relevant Service or Eventgroup.

share the same endpoints.

sending methods as well.

⌋()

⌋()

⌋()

⌋()

⌋()

⌋()

⌋()

⌋()

⌋()

42 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

The *Port Number* field [16 bits] of the IPv4 Endpoint Option shall carry the UDP or

This chapter describes the fields and values of the IPv6 Endpoint Option, which is the same as the IPv4 Endpoint Option except that it transport IPv6 Addresses instead

Type (=0x06) <sup>0</sup> <sup>1</sup> <sup>2</sup> <sup>3</sup> <sup>4</sup> <sup>5</sup> <sup>6</sup> <sup>7</sup> <sup>8</sup> <sup>9</sup> <sup>10</sup> <sup>11</sup> <sup>12</sup> <sup>13</sup> <sup>14</sup> <sup>15</sup> <sup>16</sup> <sup>17</sup> <sup>18</sup> <sup>19</sup> <sup>20</sup> <sup>21</sup> <sup>22</sup> <sup>23</sup> <sup>24</sup> <sup>25</sup> <sup>26</sup> <sup>27</sup> <sup>28</sup> <sup>29</sup> <sup>30</sup> <sup>31</sup> bit offset Length (=0x0015) Reserved (=0x00)

**Figure 9 – IPv6 Endpoint Option format**

Every OfferService entry shall reference up to two IPv6 Endpoint Options (up to one for UDP and up to one for TCP) that describe endpoint(s) (IP and Port) the server

Different service instances of the same service on the same ECU shall use different endpoints, so that they can be differentiated by the endpoints. Different services may

Every SubscribeEventgroup entry shall reference up to two IPv6 Endpoint Options (up to one for UDP and up to one for TCP) that describe(s) the endpoints (IP and Port) the client wishes to receive events. The client shall use these endpoints for

The *Length* field [16 bits] of the IPv6 Endpoint Option shall be set to 0x0015.

**Note**: That is the size of this option not including the length and type fields.

The *Type* field [8 bits] of the IPv6 Endpoint Option shall be statically set to 0x06.

TCP port number for the service instance or Eventgroup.

Reserved (=0x00) L4-Proto (TCP/UDP…) Port Number IPv6-Address [128bit]

accepts methods on and sends events from for this service instance.

**[SWS\_SD\_00215]**⌈

IPv4 Addresses.

**[SWS\_SD\_00656]**⌈

**[SWS\_SD\_00657]**⌈

**[SWS\_SD\_00658]**⌈

**[SWS\_SD\_00216]**⌈

**[SWS\_SD\_00217]**⌈

share the same endpoints.

sending methods as well.

⌋()

⌋()

⌋()

⌋()

⌋()

**7.3.9.3 IPv6 Endpoint Option**

⌋()

AUTOSAR CP R19-11

Covered by Length

(incl.

43 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

The *Reserved* field [8 bits] of the IPv6 Endpoint Option (followed by the IPv6-Address

The *IPv6-Address* field [128 bits] of the IPv6 Endpoint Option shall be set to the local

The *Reserved* field [8 bits] of the IPv6 Endpoint Option shall statically be set to 0x00.

The Layer 4 Protocol field [8 bits] (*L4-Proto*) of the IPv6 Endpoint Option shall be set

The *Port Number* field [16 bits] of the IPv6 Endpoint Option shall carry the UDP or

The IPv4 Multicast Option is used by the server to announce the IPv4 multicast address, the transport layer protocol (ISO/OSI layer 4), and the port number the multicast events and multicast notification events are sent to. As transport layer

0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31 bit offset Length (=0x0009) Reserved (=0x00)

**Figure 10 – IPv4 Multicast Option format**

IPv4 Multicast Options shall be only referenced by SubscribeEventgroupAck entries, describing the multicast destination IP address and port multicast events shall be

IPv4-Address [32bit]

The *Length* field [16 bits] of the IPv4 Multicast Option shall be set to 0x0009.

**Note**: That is the size of this option not including the length and type fields.

Reserved (=0x00) L4-Proto (UDP/…) Port Number

Type (=0x14)

field) of the Configuration Option segment shall be statically set to 0x00.

IP address of the relevant Service or Eventgroup.

to one of the following values, depending on the port specified:

TCP port number for the service instance or Eventgroup.

**[SWS\_SD\_00218]**⌈

**[SWS\_SD\_00219]**⌈

**[SWS\_SD\_00220]**⌈

**[SWS\_SD\_00221]**⌈

- 0x06: TCP - 0x11: UDP

**[SWS\_SD\_00222]**⌈

**[SWS\_SD\_00659]**⌈

**[SWS\_SD\_00390]**⌈

sent to. ⌋()

⌋()

**7.3.9.4 IPv4 Multicast Option**

protocol, only UDP is supported.

⌋()

⌋()

⌋()

⌋()

⌋()

AUTOSAR CP R19-11

Covered by Length

(incl.

44 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

**Figure 11 – IPv6 Multicast Option format**

IPv6 Multicast Options shall be only referenced by SubscribeEventgroupAck entries, describing the multicast destination IP address and port multicast events shall be

The *Type* field [8 bits] of the IPv4 Multicast Option shall be statically set to 0x14.

The *IPv4-Address* field [32 bits] of the IPv4 Multicast Option shall be set to the

The *Reserved* field [8 bits] of the IPv4 Multicast Option shall statically be set to 0x00.

The Layer 4 Protocol field [8 bits] (*L4-Proto*) of the IPv4 Multicast Option shall be set

The *Port Number* field [16 bits] of the IPv4 Multicast Option shall carry the port

The IPv6 Multicast Option is used by the server to announce the IPv6 multicast address, the transport layer protocol (ISO/OSI layer 4), and the port number the multicast events and multicast notification events are sent to. As transport layer

Type (=0x16) <sup>0</sup> <sup>1</sup> <sup>2</sup> <sup>3</sup> <sup>4</sup> <sup>5</sup> <sup>6</sup> <sup>7</sup> <sup>8</sup> <sup>9</sup> <sup>10</sup> <sup>11</sup> <sup>12</sup> <sup>13</sup> <sup>14</sup> <sup>15</sup> <sup>16</sup> <sup>17</sup> <sup>18</sup> <sup>19</sup> <sup>20</sup> <sup>21</sup> <sup>22</sup> <sup>23</sup> <sup>24</sup> <sup>25</sup> <sup>26</sup> <sup>27</sup> <sup>28</sup> <sup>29</sup> <sup>30</sup> <sup>31</sup> bit offset Length (=0x0015) Reserved (=0x00)

number for transporting Multicast Events of the Eventgroup.

Reserved (=0x00) L4-Proto (UDP/…) Port Number IPv6-Address [128bit]

field) of the Configuration Option segment shall be statically set to 0x00.

The *Reserved* field [8 bits] of the IPv4 Multicast Option (followed by the IPv4-Address

**[SWS\_SD\_00391]**⌈

**[SWS\_SD\_00392]**⌈

**[SWS\_SD\_00393]**⌈

**[SWS\_SD\_00394]**⌈

**[SWS\_SD\_00395]**⌈

**[SWS\_SD\_00396]**⌈

**[SWS\_SD\_00660]**⌈

**7.3.9.5 IPv6 Multicast Option**

protocol, only UDP is supported.

to 0x11 (UDP).

Multicast IP address of the Eventgroup.

⌋()

⌋()

⌋()

⌋()

⌋()

⌋()

AUTOSAR CP R19-11

Covered by Length

(incl.

45 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

The *Length* field [16 bits] of the IPv6 Multicast Option shall be set to 0x0015.

**Note**: That is the size of this option not including the length and type fields.

The *Type* field [8 bits] of the IPv6 Multicast Option shall be statically set to 0x16.

The *Reserved* field [8 bits] of the IPv6 Multicast Option (followed by the IPv6-Address

The *IPv6-Address* field [128 bits] of the IPv6 Multicast shall be set to the Multicast IP

The *Reserved* field [8 bits] of the IPv6 Multicast Option shall statically be set to 0x00.

The Layer 4 Protocol field [8 bits] (*L4-Proto*) of the IPv6 Multicast Option shall be set

The *Port Number* field [16 bits] of the IPv6 Multicast Option shall carry the port

The IPv4 SD Endpoint Option transports the endpoint (i.e. IP-Address and Port) of the senders SD implementation. This is used to identify the SOME/IP-SD Instance in

0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31 bit offset Length (=0x0009) Reserved (=0x00)

IPv4-Address [32bit]

Type (=0x24)

number for transporting Multicast Events of the Eventgroup.

cases in which the IP-Address and/or Port Number cannot be used.

Reserved (=0x00) L4-Proto (UDP/…) Port Number

sent to. ⌋()

⌋()

⌋()

⌋()

⌋()

⌋()

⌋()

**[SWS\_SD\_00397]**⌈

**[SWS\_SD\_00398]**⌈

**[SWS\_SD\_00399]**⌈

**[SWS\_SD\_00404]**⌈

**[SWS\_SD\_00413]**⌈

**[SWS\_SD\_00414]**⌈

**[SWS\_SD\_00415]**⌈

<span id="page-44-0"></span>**7.3.9.6 IPv4 SD Endpoint Option**

**Figure 12 – IPv4 SD Endpoint Option**

0x11 (UDP).⌋()

address of the Eventgroup.

field) shall be statically set to 0x00.

AUTOSAR CP R19-11

Covered by Length

(incl.

46 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

The IPv4 SD Endpoint Option shall specify the IPv4-Address, the transport layer

The IPv4 SD Endpoint Option shall be included in any SD Options Array up to one

The IPv4 SD Endpoint Option shall only be included if the SOME/IP-SD message is

The IPv4 SD Endpoint Option shall be the first option in the options array, if it exists.

If more than one IPv4 SD Endpoint Option is received, only the first shall be

If the IPv4 SD Endpoint Option is included in the SD message, the receiving SD implementation shall use the content of this option instead of the Source IP Address

Note: This is important for answering the received SD message (e.g. Offer after Find or Subscribe after Offer or Subscribe Ack after Subscribe) as well as the reboot detection (channel based on SD Endpoint Option and not the addresses in the

processed and all further IPv4 SD Endpoint Options shall be ignored.

No SD Entry shall reference the IPv4 SD Endpoint Option.

The IPv4 SD Endpoint Option shall use the Type 0x24.

protocol (ISO/OSI layer 4) used, and a Port Number.

**[SWS\_SD\_00670]**⌈

**[SWS\_SD\_00671]**⌈

**[SWS\_SD\_00672]**⌈

**[SWS\_SD\_00673]**⌈

**[SWS\_SD\_00674]**⌈

**[SWS\_SD\_00675]**⌈

and Source Port Number.

transported over IPv4.

time. ⌋()

⌋()

⌋()

⌋()

⌋()

⌋()

⌋()

⌋()

message).

**[SWS\_SD\_00676]**⌈

**[SWS\_SD\_00677]**⌈

47 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

The IPv6 SD Endpoint Option shall be the first option in the options array, if existing.

The IPv6 SD Endpoint Option shall be included in any SD message up to one time.

The IPv6 SD Endpoint Option shall only be included if the SOME/IP-SD message is

**[SWS\_SD\_00678]**⌈

⌋()

as four Bytes.

**7.3.9.7 IPv6 SD Endpoint Option**

**Figure 13 – IPv6 SD Endpoint Option**

**[SWS\_SD\_00679]**⌈

**[SWS\_SD\_00680]**⌈

**[SWS\_SD\_00681]**⌈

transported over IPv6.

⌋()

⌋()

⌋()

The Format of the IPv4 SD Endpoint Option shall be as follows:

protocol of SOME/IP-SD (currently: 0x11 UDP).

cases in which the IP-Address and/or Port Number cannot be used.

Reserved (=0x00) L4-Proto (UDP/…) Port Number IPv6-Address [128bit]

• IPv4-Address [uint32]: Shall transport the unicast IP-Address of SOME/IP-SD

• Transport Protocol Port Number (L4-Port) [uint16]: Shall be set to the transport

• Transport Protocol (L4-Proto) [uint8]: Shall be set to the transport layer

The IPv6 SD Endpoint Option transports the endpoint (i.e. IP-Address and Port) of the senders SD implementation. This is used to identify the SOME/IP-SD Instance in

Type (=0x26) <sup>0</sup> <sup>1</sup> <sup>2</sup> <sup>3</sup> <sup>4</sup> <sup>5</sup> <sup>6</sup> <sup>7</sup> <sup>8</sup> <sup>9</sup> <sup>10</sup> <sup>11</sup> <sup>12</sup> <sup>13</sup> <sup>14</sup> <sup>15</sup> <sup>16</sup> <sup>17</sup> <sup>18</sup> <sup>19</sup> <sup>20</sup> <sup>21</sup> <sup>22</sup> <sup>23</sup> <sup>24</sup> <sup>25</sup> <sup>26</sup> <sup>27</sup> <sup>28</sup> <sup>29</sup> <sup>30</sup> <sup>31</sup> bit offset Length (=0x0015) Reserved (=0x00)

• Length [uint16]: Shall be set to 0x0009.

• Reserved [uint8]: Shall be set to 0x00.

• Reserved [uint8]: Shall be set to 0x00.

layer port of SOME/IP-SD (e.g. 30490).

• Type [uint8]: Shall be set to 0x24.

AUTOSAR CP R19-11

Covered by Length

(incl.

48 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

• Transport Protocol (L4-Proto) [uint8]: Shall be set to the transport layer

• IPv6-Address [uint128]: Shall transport the unicast IP-Address of SOME/IP-SD

• Transport Protocol Port Number (L4-Port) [uint16]: Shall be set to the transport

**[SWS\_SD\_00682]**⌈

**[SWS\_SD\_00683]**⌈

**[SWS\_SD\_00684]**⌈

⌋()

⌋()

⌋()

⌋()

⌋()

⌋()

message).

**[SWS\_SD\_00685]**⌈

**[SWS\_SD\_00686]**⌈

**[SWS\_SD\_00687]**⌈

as 16 Bytes.

If more than one IPv6 SD Endpoint Option is received, only the first shall be

If the IPv6 SD Endpoint Option is included in the SD message, the receiving SD implementation shall use the content of this option instead of the Source IP Address

This is important for answering the received SD messages (e.g. Offer after Find or

The IPv6 SD Endpoint Option shall specify the IPv6-Address, the transport layer

Subscribe after Offer or Subscribe Ack after Subscribe) as well as the reboot detection (channel based on SD Endpoint Option and not the addresses in the

processed and all further IPv6 SD Endpoint Options shall be ignored.

No SD Entry shall reference the IPv6 SD Endpoint Option.

and Source Port for answering this SD messages.

The IPv6 SD Endpoint Option shall use the Type 0x26.

protocol (ISO/OSI layer 4) used, and the Port Number.

• Length [uint16]: Shall be set to 0x0015.

• Reserved [uint8]: Shall be set to 0x00.

• Reserved [uint8]: Shall be set to 0x00.

layer port of SOME/IP-SD (e.g. 30490).

• Type [uint8]: Shall be set to 0x26.

The Format of the IPv6 SD Endpoint Option shall be as follows:

protocol of SOME/IP-SD (currently: 0x11 UDP).

49 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

If the two Configuration Options have conflicting items (same name), all items shall

be handled. There shall be no attempt been made to merge duplicate items.

**7.3.9.8 Handling missing, redundant, and conflicting Options** This section describes the error handling of received options.

If an entry references an unknown option, this option shall be ignored.

this entry shall be answered with a SubscribeEventgroupNack entry.

that are in conflict, this entry shall be silently discarded.

For Service Endpoints Options see SdClientServiceTcpRef and

See also SWS\_SD\_00662 and SWS\_SD\_00420.

at SdEventHandlerUdp/SdEventHandlerTcp/SdEventHandlerMulticast.

When two different Configuration Options are referenced by an entry, the

If an entry references an redundant option (option that is not needed by this specific

If a SubscribeEventgroup entry references two or more options that are in conflict,

If an entry other than a SubscribeEventgroup entry references two or more options

If a received entry does not reference at least the configured options, this entry shall be ignored or a SubscribeEventgroupNack (for SubscribeEventgroup entries) shall be sent. Missing Multicast Endpoint Options shall be ignored by the client, if unicast communication via UDP was set up (UDP Endpoint Option in Offer and Subscribe).

SdClientServiceUdpRef. For Eventgroup Endpoint Options see SdEventActivationRef

**[SWS\_SD\_00661]**⌈

**[SWS\_SD\_00662]**⌈

**[SWS\_SD\_00663]**⌈

**[SWS\_SD\_00714]**⌈

**[SWS\_SD\_00710]**⌈

**[SWS\_SD\_00664]**⌈

**[SWS\_SD\_00665]**⌈

configuration sets shall be merged.

entry), this option shall be ignored.

⌋()

⌋()

⌋()

⌋()

⌋()

⌋()

⌋()

Note:

50 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

The number of options referenced by the first option run is determined by the field *#* 

The first option run starts with the option referenced by the field *Index 1st options* and

**7.3.9.9 Security considerations for Options**

A SOME/IP-SD implementation shall always check that the IP Addresses received in Endpoint options and SD Endpoint options are topological correct (reference IP Addresses in the IP subnet for which SOME/IP-SD is used) and shall ignore IP Addresses that are not topological correct as well as the entries referencing those

This means that only Clients and Servers in the same subset are accessible. An example for checking the IP Addresses (Endpoint-IP) for topological correctness is:

ECUC\_Sd\_00128 shall be used in order to determine on how many leading bits shall be compared when checking if an address is local. If not present, the value of the

This chapter describes how Entries can reference two runs of Options with zero to

**Note:** Entries support two option runs to allow referencing the same Options by different Entries. With a single option run, sharing Endpoint Options while having

different Configuration Options per Entry would not have work efficiently.

SOME/IP-SD-IP-Address AND Netmask = Endpoint-IP AND Netmask.

For checking whether endpoints are topological correct, the value of

locally configured netmask for the IP address shall be used.

fifteen options each in order to reference additional information.

**[SWS\_SD\_00688]**⌈

**[SWS\_SD\_00720]**⌈

**[SWS\_SD\_00223]**⌈

**[SWS\_SD\_00224]**⌈

<span id="page-49-0"></span>**7.3.10 Entries referencing Options**

references zero to fifteen options.

options.

⌋()

⌋()

⌋()

⌋()

*of opt 1*.

**Note:**

51 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

The following table shows which Option is allowed to be carried by different Entries

The second option run starts with the option referenced by the field *Index 2nd options*

The number of options referenced by the second option run is determined by the field

**Note to SWS\_SD\_00226:** [Figure 14](#page-50-0) shows an SD message example, which has an

Length of Entries Array in Bytes [32 bit] =0x0000 0010

=0x01 (Offer) Index 1st options =0 Index 2nd options =0 # of opt <sup>1</sup> =2 # of opt <sup>2</sup> =0 (none)

=0xFFFE Instance ID =0x0001

Length of Options Array in Bytes

Minor Version =0x00000032

0x0000 0028

IPv4-Address <sup>=</sup> 192.168.0.1

[0x16]otherserv=internaldiag[0]

=0x00 L4-Proto =0x11 (UDP) Port Number =0xD903 (=55555)

Type

Type

=0x04 (IPv4 Endpoint) Reserved =0x00 Length =0x0009

=0x01 (Config) Reserved =0x00 Length =0x0019

=

=0x01 TTL =300 (offer is valid for <sup>300</sup> seconds)

=0x01 Interface Version [8 bit] =0x01 Message Type [8 bit] =0x02 Return Code [8 bit] =0x00 Request ID (Client ID / Session ID) [32 bit] <sup>0</sup> <sup>1</sup> <sup>2</sup> <sup>3</sup> <sup>4</sup> <sup>5</sup> <sup>6</sup> <sup>7</sup> <sup>8</sup> <sup>9</sup> <sup>10</sup> <sup>11</sup> <sup>12</sup> <sup>13</sup> <sup>14</sup> <sup>15</sup> <sup>16</sup> <sup>17</sup> <sup>18</sup> <sup>19</sup> <sup>20</sup> <sup>21</sup> <sup>22</sup> <sup>23</sup> <sup>24</sup> <sup>25</sup> <sup>26</sup> <sup>27</sup> <sup>28</sup> <sup>29</sup> <sup>30</sup> <sup>31</sup> bit offset

**[SWS\_SD\_00225]**⌈

**[SWS\_SD\_00226]**⌈

Protocol Version [8 bit]

Type

Major Version

Reserved

[**SWS\_SD\_00477**]⌈

*# of opt 2*.

⌋()

⌋()

and references zero to fifteen options.

entry referencing two options in the first run:

Service ID

<span id="page-50-0"></span>**Figure 14 – Example with Entries referencing Options**

(all other combinations shall not be used):

Flags [8 bit] <sup>=</sup> 0x80 Reserved [8 bit =0x00]

Multicast Options (IPv4 and IPv6)

52 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

All entries concerning Services (FindService, OfferService, StopOfferService) shall

Endpoint Options (IPv4 and IPv6)

<span id="page-51-0"></span>table. Consult the appropriate requirements in this document.

TTL>0 TTL=0

0x01 OfferService StopOfferService

<span id="page-51-1"></span>**Table 2 – Overview of currently supported Entry Types**

Type 0x00, 0x01, 0x02, and 0x03.

**7.4.1 Entries for Services (common requirements)**

Type 0x00 0x04 0x00 0x04

**Table 1 – Allowed Options per Entry**

**7.4 Service Discovery Entry Types**

⌋()

have to be set:

0x00 FindService

specification.

⌋()

**[SWS\_SD\_00294]**⌈

be of Entry Format Type 1.

FindService Allowed OfferService Allowed Allowed StopOfferService Allowed Allowed SubscribeEventgroup Allowed Allowed StopSubscribeEventgroup Allowed Allowed SubscribeEventgroupAck Allowed Allowed SubscribeEventgroupNack Allowed

**Note**: Usage of these Options depends on other factors that are not shown in this

ECUs shall distribute available Service Instances and Service Instances needed as well as the Eventgroups of these Service Instances. For this purpose, they exchange entries using Service Discovery messages. This chapter describes how these entries are encoded to offer and find services as well as find and subscribe Eventgroups.

The following overview table shows to which value the Type field and the TTL field

0x02 SubscribeEventgroup StopSubscribeEventgroup 0x03 SubscribeEventgroupAck SubscribeEventgroupNack

These requirements are valid for all Entries concerning Services including Entries of

**Note:** Currently only Service Entries of type 0x00 and 0x01 are defined in this

AUTOSAR CP R19-11

Configuration Option

53 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

A StopOfferService (type 0x01), shall carry – i.e. reference – the same options as the

An Instance ID of 0xFFFF shall mean any possible instances and are not allowed for

FindService entries shall carry Service ID, Service Instance ID, Major Version, and

SdClientServiceInstanceID, SdClientServiceMajorVersion, and

OfferService and StopOfferService shall carry Service ID, Service Instance ID, Major

SdServerServiceInstanceID, SdServerServiceMajorVersion, and

FindService entries shall carry the TTL as configured in SdClientTimerTTL.

OfferService entries shall carry the TTL as configured in SdServerTimerTTL.

All entries concerning Services (FindService, OfferService and StopOfferService

A StopOfferService (type 0x01) entry shall set the TTL field to 0x000000.

shall carry – i.e. reference – the options as configured.

Version, Minor Version, and as configured in SdServerServiceID,

**[SWS\_SD\_00295]**⌈

**[SWS\_SD\_00296]**⌈

**[SWS\_SD\_00297]**⌈

**[SWS\_SD\_00298]**⌈

**[SWS\_SD\_00299]**⌈

**[SWS\_SD\_00253]**⌈

**[SWS\_SD\_00267]**⌈

**[SWS\_SD\_00281]**⌈

entries trying to stop.

**Note**: see also chapter [7.3.9.6.](#page-44-0)

⌋()

⌋()

⌋()

⌋()

⌋()

⌋()

⌋()

⌋()

OfferService and StopOfferService entries.

SdClientServiceMinorVersion.

SdServerServiceMinorVersion.

Minor Version as configured in SdClientServiceID,

54 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

<span id="page-53-0"></span>**7.4.2 FindService entry**

**[SWS\_SD\_00240]**⌈

**[SWS\_SD\_00444]**⌈

**[SWS\_SD\_00501]**⌈

Instance shall be returned.

⌋()

⌋()

⌋()

⌋()

⌋()

**Example:**

**[SWS\_SD\_00502]**⌈

shall be returned only.

**[SWS\_SD\_00503]**⌈

**[SWS\_SD\_10503]**{DRAFT}⌈

FindService entries allow finding Service Instances.

A FindService entry has the type field set to 0x00.

Service ID shall be set to the Service ID of the service that shall be found.

Instance ID shall be set to 0xFFFF, if all Service Instances shall be returned. It shall

**Note:** This means that when receiving Instance ID 0xFFFF for all appropriate Service

ECU1 offers Service 0x1234 with Instance 0xabcd. This instance is in Main Phase.

Major Version shall be set to 0xFF, that means that services with any version shall be returned. If set to value different than 0xFF, services with this specific major version

**Note:** It is expected that the Major Version on client side is configured to a specific

If *SdVersionDrivenFindBehavior* is set to *EXACT\_OR\_MINOR\_VERSION* then minor Version shall be set to 0xFFFF FFFF, that means that services with any version shall be returned. If set to a value different to 0xFFFF FFFF, services with

**Note:** It is expected that the Minor Version on client side is configured to 0xFFFF FFFF in normal operation since the client should accept all different Minor Versions.

value in normal operation since the client should look for an specific interface

version. Different Major Versions are not compatible to each other.

this specific minor version shall be returned only.

Different Minor Versions shall be compatible to each other.

be set to the Instance ID of a specific Service Instance, if just a single Service

Instances must be answered as if separate Find Entries were received.

ECU2 send out find with Service ID 0x1234 and Instance ID 0xFFFF. ECU1 shall answer with Offer (Service ID 0x1234, Instance ID 0xabcd).

55 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

If *SdVersionDrivenFindBehavior* is set to *MINIMUM\_MINOR\_VERSI*ON the

*SdVersionDrivenFindBehavior* is set to *MINIMUM\_MINOR\_VERSION* is specified in requirement **SWS\_SD\_04089** of chapter 7.5.3 Receiving Entries

TTL shall not be set to 0x000000 since this is considered to be the Stop entry for this

If TTL is set to 0xFFFFFF, the SubscribeEventgroup entry shall be considered valid

FindServer entries shall never reference Endpoint or Multicast Options. They shall

the Minor Version shall be set to the minimum acceptable required minor

 Service Discovery shall use 0xFFFF FFFF (ANY) for the FindService entry, which means that services with any minor version shall will be returned

following points shall be considered by the Service Discovery module:

version in the configuration

TTL shall be set according to the configuration.

Note: Handling of received services entries, where the

reference configuration options, if configured to do so.

An OfferService entry shall set the type to 0x01.

To offer Service Instances, the OfferService entry shall be used.

Service ID shall be set to the Service ID of the Service Instance offered.

Instance ID shall be set to the Instance ID of the Service Instance offered.

⌋()

⌋()

entry. ⌋()

⌋()

<span id="page-54-0"></span>⌋()

⌋()

⌋()

⌋()

**[SWS\_SD\_00504]**⌈

**[SWS\_SD\_00506]**⌈

**[SWS\_SD\_00652]**⌈

**[SWS\_SD\_00505]**⌈

**[SWS\_SD\_00254]**⌈

**[SWS\_SD\_00509]**⌈

**[SWS\_SD\_00510]**⌈

**7.4.3 OfferService entry**

until shutdown (i.e. next reboot).

56 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

The IP addresses and port numbers of the Endpoint Options shall also be used for

Major Version shall be set to the Major Version of the Service Instance offered (see

Note: Since SdServerServiceMajorVersion can be only a value up to 0xFE, the

Minor Version shall be set to the Minor Version of the Service Instance offered.

TTL shall be set to the lifetime of the Service Instance. After this lifetime the Service

If TTL is set to 0xFFFFFF, the OfferService entry shall be considered valid until the

TTL shall be set to another value than 0x000000 since 0x000000 is considered to be

OfferService entries shall always reference at least an IPv4 or IPv6 Endpoint Option

For each L4 protocol needed for the service (i.e. UDP and/or TCP) an IPv4 Endpoint

For each L4 protocol needed for the service (i.e. UDP and/or TCP) an IPv6 Endpoint

**[SWS\_SD\_00511]**⌈

**[SWS\_SD\_00512]**⌈

**[SWS\_SD\_00513]**⌈

**[SWS\_SD\_00514]**⌈

**[SWS\_SD\_00515]**⌈

**[SWS\_SD\_00416]**⌈

**[SWS\_SD\_00417]**⌈

**[SWS\_SD\_00418]**⌈

**[SWS\_SD\_00419]**⌈

the Stop entry for this entry.

to signal how the service is reachable.

option shall be added if IPv4 is supported.

option shall be added if IPv6 is supported.

transporting events and notification events.

next reboot.

⌋()

⌋()

⌋()

⌋()

⌋()

⌋()

⌋()

⌋()

⌋()

SdServerServiceMajorVersion).

Instance shall considered not been offered.

value 0xFF (any) cannot occur in an OfferService entry.

57 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

In the case of UDP this information is used for the source address and the source

In the case of TCP this is the IP address and port the client needs to open a TCP

If the Load Balancing Option is used, the Weight field shall be set to the configured

If the Load Balancing Option is used, the Priority field shall be set to the configured

**[SWS\_SD\_00420]**⌈

**[SWS\_SD\_00421]**⌈

**[SWS\_SD\_00612]**⌈

**[SWS\_SD\_00611]**⌈

⌋()

⌋()

⌋()

⌋()

port of the events and notification events.

connection to in order to receive events using TCP.

value of SdServerServiceLoadBalancingWeight.

value of SdServerServiceLoadBalancingPriority.

58 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

59 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

This chapter describes how to derive all necessary data to assemble an OfferService

o Container SdServerService: SdServerServiceInstanceId o Container SdServerService: SdServerServiceMajorVersion o Container SdServerService: SdServerServiceMinorVersion

by the configuration parameter SdServerServiceTcpRef

a. The generator derives a SoConID out of the SoConGroup referenced

b. Call the Socket Adaptor's API SoAd\_GetLocalAddr() with the derived SoConID to get back the IP Address, Transport protocol (Layer 4), and

c. Build the relevant Endpoint Option with L4-Protocol set to TCP (shall be

a. The generator derives a SoConID out of the SoConGroup referenced

b. Call the Socket Adaptor's API SoAd\_GetLocalAddr() with the derived

SoConID to get back the IP Address, Transport protocol (Layer 4), and

c. Build the relevant Endpoint Option with L4-Protocol set to TCP (shall be

by the configuration parameter SdServerServiceUdpRef

1) Derive all static data from the configuration container. These are e.g: o Container SdServerService: SdServerServiceId

o Container SdServerTimer: SdServerTimerTTL o Container SdInstance: SdInstanceHostname

the port number needed for the Endpoint Option.

the port number needed for the Endpoint Option.

4) Build Configuration Option if configured (see configuration item SdServerCapabilityRecord and SdInstanceHostname).

2) If TCP is configured for this service (configuration item

3) If UDP is configured for this service (configuration item

SdServerServiceTcpRef exists):

same as in LocalAddr) .

same as in LocalAddr) .

5) Build OfferService Entry as described above.

SdServerServiceUdpRef exists):

<span id="page-58-0"></span>**7.4.4 Building OfferService entries**

**[SWS\_SD\_00478]**⌈

Message:

⌋()

60 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

Eventgroup entries shall set the Eventgroup ID to the ID of the Eventgroup

<span id="page-59-0"></span>**7.4.5 StopOfferService entry**

A StopOfferService entry shall set the type to 0x01.

**7.4.6 Eventgroup Entries (Common requirements)**

 SubscribeEventgroup and StopSubscribeEventgroup SubscribeEventgroupAck and SubscribeEventgroupNack

All Eventgroup entries shall use the Entry Format Type 2.

(configuration parameters SdConsumedEventGroupId and

Please note, that the Eventgroup ID 0x0000 is reserved.

Entries of Type 0x04, 0x05, 0x06, and 0x07.

**[SWS\_SD\_00422]**⌈

**[SWS\_SD\_00423]**⌈

**[SWS\_SD\_00424]**⌈

**[SWS\_SD\_00425]**⌈

specification.

**[SWS\_SD\_00289]**⌈

**[SWS\_SD\_00290]**⌈

**[SWS\_SD\_00291]**⌈

SdEventHandlerEventGroupId).

Eventgroups entries include:

they are stopping, except TTL.

TTL shall be set to 0x000000.

⌋()

⌋()

⌋()

<span id="page-59-1"></span>⌋()

⌋()

⌋()

⌋()

To stop offering Service Instances, the StopOfferService entry shall be used.

The StopOfferService entry type shall be used to stop offering Service Instances.

StopOfferService entries shall set the entry fields exactly like the OfferService entry

The following requirements are valid for all Entries concerning Eventgroups including

**Note:** Currently only Eventgroup Entry of Type 0x06 and 0x07 are defined in this

61 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

**[SWS\_SD\_00300]**⌈

**[SWS\_SD\_00301]**⌈

**[SWS\_SD\_00303]**⌈

**[SWS\_SD\_00304]**⌈

**[SWS\_SD\_00306]**⌈

**[SWS\_SD\_00307]**⌈

⌋()

⌋()

⌋()

⌋()

⌋()

⌋()

Eventgroup entries shall set the Reserved fields to 0x00 and 0x000.

(configuration parameters SdClientServiceId and

SdClientServiceInstanceId).

SubscribeEventgroup entry it acknowledges.

entry shall set the TTL field to 0x000000.

SubscribeEventgroup, and StopSubscribeEventgroup entries shall set the Service

SubscribeEventgroup entries shall have the TTL field set to the configured value (configuration parameter SdClientTimerTTL of SdConsumedEventGroup) and

A StopSubscribeEventgroup (type 0x06), and SubscribeEventgroupNack (type 0x07)

IDs, Service Instance IDs, and Eventgroup IDs based on the configuration

The Service Instance ID shall not be set to 0xFFFF for any "Instance".

the SubscribeEventgroupAck entry shall use the TTL value of the

Eventgroup entries shall carry the options as configured.

62 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

A Stop Subscribe Eventgroup Entry shall reference the same options the Subscribe

Eventgroup Entry referenced. This includes but is not limited to Endpoint and

<span id="page-61-0"></span>**7.4.7 SubscribeEventgroup entry**

**[SWS\_SD\_00312]**⌈

**[SWS\_SD\_00693]**⌈

⌋()

⌋()

Note:

used.

⌋()

⌋()

⌋()

⌋()

**[SWS\_SD\_00313]**⌈

**[SWS\_SD\_00427]**⌈

**[SWS\_SD\_00694]**⌈

Configuration options.

**[SWS\_SD\_00426]**⌈

The TTL shall be set to 0x000000.

To subscribe to Eventgroups, the SubscribeEventgroup entry shall be used.

The Counter field in the Type 2 Entry format is used to differentiate different Subscribe Eventgroups to otherwise identical Eventgroups (i.e. same Service ID, same Instance ID, same Eventgroup ID, and same Major Version). The Counter field shall be reflected by the Server to the Subscribe Eventgroup Ack and Nack entries.

If identical Consumed Eventgroups are configured with different Endpoints, then the SD shall use the Counter to differentiate the different Subscriptions. The value of the

A width of 4 bits limits this to 16 different Subscriptions to the same Eventgroup.

To stop subscribing to an Eventgroup, the StopSubscribeEventgroup entry shall be

StopSubscribeEventgroup entries shall set the entry fields exactly like the

SubscribeEventgroup entry they are stopping, except the TTL field.

A SubscribeEventgroup entry shall set the type to 0x06.

Counter can be determined by the implementation.

A StopSubscribeEventgroup entry shall set the type to 0x06.

<span id="page-61-1"></span>**7.4.8 StopSubscribeEventgroup entry**

63 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

If a SubscribeEventgroup entry referencing two conflicting Endpoint Options (UDP or

<span id="page-62-0"></span>**7.4.9 SubscribeEventgroupAck entry**

SubscribeEventgroup entry, it acknowledges.

events and notification events will be sent to.

**7.4.10 SubscribeEventgroupNack entry**

error occurred. Reasons for sending a

SubscribeEventgroupNegativeAcknowledgment include:

• Required TCP-connection was not opened by client

endpoint, or conflicting endpoints)

• Resource problems at the Server

A SubscribeEventgroupAck entry shall set the type to 0x07.

shall be the same value as in the Subscribe that is being answered.

A SubscribeEventgroupAck entry shall set the TTL field to the value of the

it stops.

⌋()

⌋()

⌋()

<span id="page-62-1"></span>⌋()

⌋()

**[SWS\_SD\_00314]**⌈

**[SWS\_SD\_00428]**⌈

**[SWS\_SD\_00315]**⌈

**[SWS\_SD\_00429]**⌈

**[SWS\_SD\_00430]**⌈

unknown

**[SWS\_SD\_00698]**⌈

To acknowledge a SubscribeEventgroup entry, the SubscribeEventgroupAck entry shall be used and shall be used with the values as in the SubscribeEventgroup entry

Service ID, Instance ID, Major Version, Eventgroup ID, TTL, Counter, and Reserved

SubscribeEventgroupAck entries referencing events and notification events that are transported via multicast shall reference an IPv4 Multicast Option and/or and IPv6 Multicast Option. The Multicast Options state to which Multicast address and port the

The SubscribeEventgroupNegativeAcknowledgment entry type shall be used to indicate that a valid SubscribeEventgroup (see SWS\_SD\_00476) entry was NOT accepted. It shall be always sent instead of a SubscribeEventgroupAck if such an

• Combination of Service ID, Instance ID, Eventgroup ID, and Major Version is

• Problems with the references options occurred (wrong values, missing

64 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

TCP) is received then a SubscribeEventgroupNack shall be generated. Endpoint options are considered conflicting if they are of the same type but hold different

If a SubscribeEventgroupNegativeAcknowledgment is sent (see SWS\_SD\_00430), the Service ID, Instance ID, Major Version, Eventgroup ID, Counter, and Reserved

shall be the same value as in the subscribe that is being answered.

This requirement describes how to derive all necessary data to assemble a

1) Derive all static data from the configuration container. These are e.g: o Container SdClientService: SdClientServiceId

o Container SdInstance: SdInstanceHostname

Option of the OfferService entry (finding SoCon within).

4), and the port number needed for the Endpoint Option.

b. Call the Socket Adaptor's API SoAd\_GetLocalAddr() with the

a. Find the relevant SocketConnection based on the

2) If TCP is configured for this service (configuration item

3) If UDP is configured for this service (configuration item

o Container SdClientService: SdClientServiceInstanceId

o Container SdConsumedEventGroupTimerRef - SdClientTimer:

o Container SdClientService: SdClientServiceMajorVersion o Container SdClientService: SdClientServiceMinorVersion

SdClientServiceTcpRef (finding SoConGroup) and the Endpoint

derived SoConID to get back the IP Address, Transport protocol (Layer

c. Build the relevant Endpoint Option with L4-Protocol set to TCP (shall be

SdClientTimerTTL

A SubscribeEventgroupNack entry shall set the type to 0x07.

values, like different IP or Port number.

⌋()

⌋()

⌋()

<span id="page-63-0"></span>⌋()

**[SWS\_SD\_00431]**⌈

**[SWS\_SD\_00316]**⌈

**[SWS\_SD\_00432]**⌈

**[SWS\_SD\_00701]**⌈

The TTL shall be set to 0x000000.

SubscribeEventgroup Message:

**7.4.11 Building SubscribeEventgroup entries**

SdClientServiceTcpRef exists):

same as in LocalAddr).

SdClientServiceUdpRef exists):

65 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

a. Find the relevant SocketConnection based on the

4) Build Configuration Option if configured (see configuration item SdClientCapabilityRecord and SdInstanceHostname).

5) Build SubscribeEventgroup Entry as described above.

same as in LocalAddr).

⌋()

Option of the OfferService entry (finding SoCon within).

4), and the port number needed for the Endpoint Option.

b. Call the Socket Adaptor's API SoAd\_GetLocalAddr() with the

SdClientServiceUdpRef (finding SoConGroup) and the Endpoint

derived SoConID to get back the IP Address, Transport protocol (Layer

c. Build the relevant Endpoint Option with L4-Protocol set to UDP (shall be

66 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

<span id="page-65-0"></span>**7.5 Sending and Receiving of Messages**

configuration parameter SdInstanceTxPdu).

Sd\_SoAdIfRxIndication() and the configuration items

Check that entries reference existing options.

SD\_E\_MALFORMED\_MSG shall be reported.

**7.5.1 Sequence for message transmission**

address must be saved in the call context of the Sd\_RxIndication.

Adaptor module.

⌋()

⌋()

⌋()

<span id="page-65-1"></span>⌋()

ignored.

**[SWS\_SD\_00039]**⌈

**[SWS\_SD\_00040]**⌈

[**SWS\_SD\_00479]**⌈

[**SWS\_SD\_00708]**⌈

array).

**[SWS\_SD\_00480]**⌈

Service Discovery messages:

This chapter describes how messages are transmitted and received using the Socket

The Service Discovery module sends Service Discovery messages (Offer, StopOffer, Find,.. ) using the SoAd\_IfTransmit() API carrying the referenced TxPdu (see

The Service Discovery module receives Service Discovery messages via the API

SdInstanceUnicastRxPdu and SdInstanceMulticastRxPdu. The remote

When receiving Service Discovery messages the values of all reserved fields shall be

Every time the Service Discovery module receives a SOME/IP-SD message, the consistency of this message has to be checked. This includes but is not limited to:

In case a malformed message has been received, the extended production error

This chapter describes the interaction with the Socket Adaptor module to send

1) Precondition: Service Discovery message is assembled

- Call the Socket Adaptor's API SoAd\_SetRemoteAddr

2) In case the message shall be sent via unicast:

 Validating that the SOME/IP-SD message is long enough to fit the entries and options arrays (total length = 12 + length of entries array + length of options

67 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

5) Reset the SoCon back to Wildcard using SoAd\_ReleaseRemoteAddr()

*Please also refer to the sequence "CLIENT/SERVER: Sd\_RxIndication" shown in* 

6) The entries shall be processed exactly in the order they arrived.

3) In case the message shall be sent via multicast:

*in Chapter 9.*

**[SWS\_SD\_00650]**⌈

**[SWS\_SD\_00651]**⌈

**[SWS\_SD\_00482]**⌈

*Chapter 9.*

⌋()

<span id="page-66-0"></span>Discovery message as well.⌋()

Discovery messages are received:

to be determined.

**7.5.2 Sequence for message reception** 

Sd\_RxIndication() is called.

⌋()

**Note:**

ignored⌋()

- Call the API SoAd\_SetRemoteAddr to set the destination

*Please also refer to the sequence "CLIENT/SERVER: TransmitSdMessage" shown* 

This can be achieved for example by checking the status of all Service Instances and Eventgroups cyclically and afterwards assembling the Service Discovery Messages.

Entries received with the unicast flag set to 0, shall not be answered with unicast but

The amount of separate Service Discovery messages shall be reduced, i.e.: Combine as much information as possible into one Service Discovery message before calling the Socket Adaptor's transmit API. This means that when a entry is sent after waiting the appropriate delay (i.e. based on Request-Response-Delay) all

other entries for this communication partner may be packed into the Service

This chapter describes the interaction with the Socket Adaptor on how Service

3) Call API SoAd\_GetRemoteAddr() with this SoConId.

4) Store address and message for further processing.

1) When the SocketAdaptor receives a Service Discovery message, the API

2) Using the indicated RxPduId, the associated SoConId for this SD Instance has

4) Call SoAd\_IfTransmit() to send the message on the bus

68 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

For deriving the SoConId, the SoAdSocketRoute corresponding to this RxPduId should refer either to a SoAdSocketConnection or to a SoAdSocketConnectionGroup

If the entries of a single Service Discovery Message would lead to closing and opening the same Socket Connection in the Socket Adaptor, the Service Discovery

the behavior of the Service Discovery and leads to suboptimal reaction times.

Note: Closing and opening Socket Connections (especially with TCP), conflicts with

When receiving Service Discovery messages, the receiver shall ignore Entries of

When receiving Service Discovery messages, the receiver shall ignore Options of

When receiving Service Discovery messages, the receiver shall ignore the values of

When receiving entries the relevant Service Instance or Eventgroups have to be

When receiving a FindService Entry Service ID, Instance ID, Major Version, and Minor Version must match exactly to the configured values to identify a Service

SdServerServiceInstanceId, SdServerServiceMajorVersion, and

0xFFFF for Service ID, 0xFFFF for Instance ID, 0xFF for Major Version, and

See configuration parameters SdServerServiceServiceId,

Instances and its associated Eventgroups, except if "any values" are in the Entry (i.e.

containing a single SoAdSocketConnection.

shall not close the Socket Connection first.

**Note:**

⌋()

⌋()

⌋()

<span id="page-67-0"></span>⌋()

⌋()

**Note:**

**[SWS\_SD\_00696]**⌈

**[SWS\_SD\_00483]**⌈

**[SWS\_SD\_00484]**⌈

**[SWS\_SD\_00485]**⌈

**[SWS\_SD\_00486]**⌈

**7.5.3 Receiving Entries** 

0xFFFFFF for Minor Version.)

SdServerServiceMinorVersion.

identified, which is explained in this section.

unknown type.

unknown type.

reserved fields.

69 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

identifying Service Instances and its associated Eventgroups. The Service Discovery module shall process a OfferServices or StopOfferServices where the minor version of the received entry are equal or greater than the configured minor version of the

When receiving a FindService with Service ID 0x0001, Instance ID 0xFFFF, Major Version 0x02, and Minor Version 0xFFFFFF, only the Service ID and the Major Version shall be used to match the local Service Instances and its associated

When receiving an OfferService or StopOfferService the Service ID, Instance ID, Major Version must match exactly to the configured values to identify a Service

SdClientServiceInstanceId, and SdClientServiceMajorVersion.

SdVersionDrivenFindBehavior is set to EXACT\_OR\_ANY\_MINOR\_VERSION, the Minor Version in a received OfferService or StopOfferService entry is not checked for

If *SdClientServiceMinorVersion* is set to any value except 0xFFFFFF and *SdVersionDrivenFindBehavior* is set to *EXACT\_OR\_ANY\_MINOR\_VERSION*, the Minor Version in a received OfferService or StopOfferService shall be checked for identifying Service Instances and its associated Eventgroups. The Service Discovery module shall process a OfferService or StopOfferService where the minor version of the received entry match exact the configured minor version of the corresponding

SubscribeEventgroupNack) the Service ID, Instance ID, Eventgroup ID, and Major

We call each configured service instance fulfilling the SWS items [SWS\_SD\_00486] -

If *SdVersionDrivenFindBehavior* is set to *MINIMUM\_MINOR\_VERSION*, the

Version in a received OfferService or StopOfferService shall be checked for

See configuration parameters SdClientServiceServiceId,

If SdClientServiceMinorVersion is set to 0xFFFFFF and

identifying Service Instances and its associated Eventgroups.

When receiving Eventgroup entries (i.e.SubscribeEventgroup, StopSubscribeEventgroup, SubscribeEventgroupAck, and

Version shall be exactly matched to identify the Eventgroup.

[SWS\_SD\_00489] a service instance match candidate.

Eventgroups fitting to this FindService.

Instances and its associated Eventgroups.

**[SWS\_SD\_00487]**⌈

**[SWS\_SD\_00488]**⌈

**[SWS\_SD\_00489]**⌈

*SdClientService*.

**[SWS\_SD\_00490]**⌈

**[SWS\_SD\_04089]**{DRAFT}⌈

⌋()

⌋()

⌋()

⌋()

**Note:**

Minor

70 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

corresponding *SdClientService*. ⌋()

If a service match candidate is detected for a ClientService where

*SdVersionDrivenFindBehavior* is set to *MINIMUM\_MINOR\_VERSION* and the ClientService has already triggered a subsription to another ServerService, the Service Discovery module shall silently discard this service match candidate.

The Service Discovery module shall ignore all received service entries of a Client Service, where the minor version of the received entry is specified within a version blacklist of the corresponding *SdClientService* (see SdBlacklistedVersions). ⌋()

If either the received Type 1 SD entry references a configuration option or a service match candidate has capability records configured (i.e., SdServerCapabilityRecord in

A received Type 2 SD entry with Service ID 0xFFFE shall be matched accordingly to

If the invoked SdCapabilityRecordMatchCallout returns true, the respective service instance match candidate actually provides a match for the received SD message

If the invoked SdCapabilityRecordMatchCallout returns false, the respective service instance match candidate actually does not provide a match for the received SD message due to the mismatch with respect to the configured capability records.

When receiving Service Discovery messages using multicast, these messages may be received by multiple ECUs at once and multiple ECUs may answer to such a message in parallel. This could lead to overload situations of the ECU that sent the first message. In order to cope with this problem the Service Discovery shall allow

case of a received FindService entry or SdClientCapabilityRecord in case of a

SdCapabilityRecordMatchCallout shall be invoked by the SD implementation.

(SdServerCapabilityRecord in case of a received SubscribeEventgroup or StopSubscribeEventgroup entry or SdClientCapabilityRecord in case of

OfferService or a StopOfferService entry), the configured

**SWS\_SD\_00716** with the capability records of the Service

including the configured capability records.

**7.5.3.1 Receiving Entries using Multicast**

delaying answers to multicast as described in this section.

SubscribeEventgroupAck or SubscribeEventgroupNack entry).

**[SWS\_SD\_07016]**{DRAFT}⌈

**[SWS\_SD\_01503]**⌈

**[SWS\_SD\_00716]**⌈

**[SWS\_SD\_00717]**⌈

**[SWS\_SD\_00718]**⌈

**[SWS\_SD\_00719]**⌈

**[SWS\_SD\_00491]**⌈

⌋()

⌋()

⌋()

⌋()

⌋()

71 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

Answers to Entries received using multicast shall be delayed based on the

o SdServerTimerRequestResponseMinDelay o SdServerTimerRequestResponseMaxDelay

o SdClientTimerRequestResponseMinDelay o SdClientTimerRequestResponseMaxDelay

The configuration parameters for delaying OfferService entries as response to FindService entries received by multicast shall be taken from the Timer containers

The configuration parameters for delaying SubscribeEventgroup entries as response to OfferService entries received by multicast shall be taken from the Timer containers

There shall be a random delay between the appropriate MinDelay and MaxDelay

SdServerTimerRequestResponseMaxDelay are set to the same value, this

SdServerTimerRequestResponseMaxDelay are set to 0, no delay shall be

SdClientTimerRequestResponseMaxDelay are set to the same value, this

SdClientTimerRequestResponseMaxDelay are set to 0, no delay shall be

appropriate configuration items: - For ServerServices:

⌋()

⌋()

⌋()

⌋()

⌋()

⌋()

**[SWS\_SD\_00492]**⌈

**[SWS\_SD\_00493]**⌈

**[SWS\_SD\_00494]**⌈

**[SWS\_SD\_00724]**⌈

**[SWS\_SD\_00725]**⌈

**[SWS\_SD\_00495]**⌈

introduced.

introduced.

value shall be used as delay.

value shall be used as delay.

- For ConsumedEventgroups:

referenced by the Service container:

referenced by the Eventgroup containers: - SdConsumedEventGroup

before answering to an Entry received via multicast.

If SdServerTimerRequestResponseMinDelay and

If SdServerTimerRequestResponseMinDelay and

If SdClientTimerRequestResponseMinDelay and

If SdClientTimerRequestResponseMinDelay and

- SdServerService

72 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

Delayed answering Entries received via multicast (as in SWS\_SD\_00494) shall no

influence other timers (e.g. for handling the Repetition Phase).

⌋()

73 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

 SdServerService state was set to SD\_SERVER\_SERVICE\_AVAILABLE (via Sd\_ServerServiceSetState() or Sd\_ServiceGroupStart())

<span id="page-72-0"></span>**7.6 Timings and repetitions for Server Service and Event Handlers**

Therefore, the Service Discovery can be configured with a suitable message sending

For every Server Service Instance different phases are defined as shown in [Figure](#page-72-2) 

*tx* Main Phase

*tx tx tx tx tx*

Especially after starting multiple ECUs, the multicast messages of the Service Discovery come with the risk of overflowing ECUs with too many messages.

behavior.

Down

Server UP

**[SWS\_SD\_00605]** ⌈

**[SWS\_SD\_00317]**⌈

this Server Service Instance.

DOWN

<span id="page-72-1"></span>⌋()

Available

o Initial Wait Phase o Repetition Phase

Initial Wait Phase Repetition Phase

*rx*

When the Down Phase is entered (coming from states other than init), the API SoAd\_CloseSoCon() shall be called for all Socket Connections associated with

This chapter describes the behavior of the Service Discovery in regard of a Server

If the following conditions apply, the Initial Wait Phase for this configured Server

"Find" received "Find" received

o Main Phase

<span id="page-72-2"></span>**Figure 15 – Communication phases Server**

**7.6.1 Initial Wait Phase for Server Services**

Service Instance in the Initial Wait Phase.

Service Instance shall be entered: Sd\_Init() has been called

[15:](#page-72-2)

AUTOSAR CP R19-11

"Find" received

74 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

SdServerTimerInitialOfferRepetitionsMax equal '0', the Main Phase shall

Sd\_LocalIpAddrAssignmentChg() with state

associated with the SdInstanceTxPdu.

affects the control path and data path simultaneously.

random value within the configured range of SdServerTimerInitialOfferDelayMin and SdServerTimerInitialOfferDelayMax.

⌋()

⌋()

⌋()

⌋()

⌋()

⌋()

⌋()

**[SWS\_SD\_00330]**⌈

**[SWS\_SD\_00318]**⌈

**[SWS\_SD\_00319]**⌈

**[SWS\_SD\_00320]**⌈

**[SWS\_SD\_00321]**⌈

shall be sent out.

**[SWS\_SD\_00434]**⌈

**[SWS\_SD\_00435]**⌈

Repetition Phase shall be entered.

Instance, it shall be ignored.

"TCPIP\_IPADDR\_STATE\_ASSIGNED" has been called for the first IpAddrId

**Note:** Service Discovery expects that the IP address of the data/control path to be always the same. This means that a call of Sd\_LocalIpAddrAssignmentChg()

When the Initial Wait Phase is entered, the routing of the Server Service shall be enabled. See SdServerServiceActivationRef of this Server Service Instance.

When entering the Initial Wait Phase, a random timer shall be started, using a

If a FindService Entry is received within the Initial Wait Phase for this Server Service

If a SubscribeEventgroup Entry or StopSubscribeEventgroup Entry are received within the Initial Wait Phase (or other phases) for an Event Handler of this Server Service Instance, it shall only be processed within the Service Discovery. Please

SdServerTimerInitialOfferDelayMax expires, the first OfferService entry

SdServerTimerInitialOfferRepetitionsMax does not equals '0', the

refer to the according sequence diagrams and section [7.6.4.](#page-79-0)

When the calculated random timer expires and the parameter

When the calculated random timer expires and the parameter

SdServerTimerInitialOfferDelayMin and

When the calculated random timer based on the min and max values

75 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

After the amount of cyclically sent OfferServices within the Repetition Phase equals the amount of SdServerTimerInitialOfferRepetitionsMax, the Main Phase

If SdServerService is set to a state other than SD\_SERVER\_SERVICE\_AVAILABLE ( via Sd\_ServerServiceSetState() or Sd\_ServiceGroupStop() ) while being

Set all associated EventHandler to SD\_EVENT\_HANDLER\_RELEASED and

"TCPIP\_IPADDR\_STATE\_ASSIGNED" while being in Initial Wait Phase, this phase

When the Initial Wait Phase is entered, the API SoAd\_OpenSoCon() shall be called

Cancle all relevant timers for service instance (see SWS\_SD\_00318).

If Sd\_LocalIpAddrAssignmentChg() is called with a state other than

for all Socket Connections associated with this Server Service Instance.

SD\_SERVER\_SERVICE\_DOWN was received, the Initial Wait Phase shall be

This chapter describes the timing behavior of the Service Discovery in regard of

be entered.

**[SWS\_SD\_00323]**⌈

in Initial Wait Phase:

**[SWS\_SD\_00325]**⌈

**[SWS\_SD\_00606]**⌈

**[SWS\_SD\_00329]**⌈

OfferService Entry.

**[SWS\_SD\_00336]**⌈

shall be entered.

Enter the Down Phase.

report it to the BswM by calling the API BswM\_Sd\_EventHandlerCurrentState.

shall be left and the Down Phase shall be entered.

**Note:** As soon as an IP address is assigned again and no

<span id="page-74-0"></span>reentered with the random timer reset to the random value.

If the Repetition Phase is entered, the Service Discovery shall wait

SdServerTimerInitialOfferRepetitionBaseDelay and send an

**7.6.2 Repetition Phase for Server Services**

Server Service Instances in the Repetition Phase.

⌋()

⌋()

⌋()

⌋()

⌋()

⌋()

**Note:** 

76 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

- Send a SubscribeEventgroupAck / Nack entry using Unicast considering the appropriate delay (see chapter [7.5.3\)](#page-67-0) without changing the current counter

- Call the BswM with the API BswM\_Sd\_EventHandlerCurrentState() with

EventHandler changed (i.e. has not been SD\_EVENT\_HANDLER\_REQUESTED)

Additionally sent OfferService messages which have been triggered by received FindService messages shall have no influence on the counter value of the cyclically

In the Repetition Phase up to SdServerTimerInitialOfferRepetitionsMax

OfferService Entries, 2x BaseDelay, second OfferService Entries, 4x BaseDelay,

OfferService Entries shall be sent with doubling intervals (BaseDelay, first

SdServerTimerInitialOfferRepetitionBaseDelay=30

SdServerTimerInitialOfferRepetitionsMax=3

Wait Initial Wait Delay based on Configured Min and Max

).

).

.

If the Service Discovery Module receives a FindService Entry, the following step(s)

- Send an "OfferService Entry" considering the appropriate delay (see chapter [7.5.3\)](#page-67-0) without changing the current counter value and without influencing the

**Note:** Currently this specification does not allow sending "FindService Entries" using

unicast. For compatibility reasons receiving such entries shall be supported.

If the Service Discovery Module receives a "SubscribeEventgroup" entry, the

value and without influencing the current running repetition timer.

state SD\_EVENT\_HANDLER\_REQUESTED only if the state for this

following step(s) shall be performed in the following order:

OfferService messages.

third OfferService Entries).

Send entry.

Send entry.

Send entry.

Send entry.

**[SWS\_SD\_00332]**⌈

**[SWS\_SD\_00333]**⌈

⌋()

**Note:** Example config and resulting behavior:

[Initial Wait Phase starts]

[Initial Wait Phase ends] [Repetition Phase starts] Wait 30ms (=30ms \* 2<sup>0</sup>

Wait 60ms (=30ms \* 2<sup>1</sup>

Wait 120ms (=30ms \* 22)

[Repetition Phase ends]

shall be performed in the following order:

current running repetition timer.

**[SWS\_SD\_00331]**⌈

⌋()

77 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

SOAD\_SOCON\_ONLINE), the Service Discovery Module shall leave the Repetition

- Start the TTL timer according to the value received via the

following step(s) shall be performed in the following order:

- If this has been the last subscribed client, report

- If this has been the last subscribed client, report

Sd\_ServiceGroupStop() ) while being in Repetition Phase:

SD\_EVENT\_HANDLER\_RELEASED shall be changed to

If Sd\_LocalIpAddrAssignmentChg()is called with a state other than

If the TCP/IP connection has been lost (Socket connection is other than

"TCPIP\_IPADDR\_STATE\_ASSIGNED" while being in Repetition Phase, this phase

API BswM\_Sd\_EventHandlerCurrentState().

Leave this phase and enter the Down Phase.

All associated EventHandler which state is not

shall be left and the Down Phase shall be entered.

BswM\_Sd\_EventHandlerCurrentState().

**Note:** Currently this specification does not allow sending "SubscribeEventgroup Entries" using multicast. For compatibility reasons receiving such entries shall be

If the Service Discovery Module receives a StopSubscribeEventgroup Entry, the

"SD\_EVENT\_HANDLER\_RELEASED" to the BswM by calling the API

If the TTL of a received SubscribeEventgroup Entry expires, the following step shall

BswM\_Sd\_EventHandlerCurrentState() and update the state within the

"SD\_EVENT\_HANDLER\_RELEASED" to the BswM by calling the API

If a ServerService is set to a state other than SD\_SERVER\_SERVICE\_AVAILABLE (i.e. SD\_SERVER\_SERVICE\_DOWN ) (via Sd\_ServerServiceSetState() or

SD\_EVENT\_HANDLER\_RELEASED and indicated to the BswM by calling the

SubscribeEventgroup Entry.

- Stop the TTL timer for this client

be performed in the following order:

Service Discovery Module

Sent a StopOfferService.

⌋()

⌋()

⌋()

⌋()

⌋()

⌋()

supported.

**[SWS\_SD\_00334]**⌈

- Update State

**[SWS\_SD\_00458]**⌈

**[SWS\_SD\_00338]**⌈

**[SWS\_SD\_00340]**⌈

**[SWS\_SD\_00732]**⌈

Phase and enter the Wait Phase.

78 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

If the Service Discovery Module receives a "SubscribeEventgroup", the following

**[SWS\_SD\_00341]**⌈

**[SWS\_SD\_00342]**⌈

**[SWS\_SD\_00449]**⌈

**[SWS\_SD\_00450]**⌈

**[SWS\_SD\_00451]**⌈

**[SWS\_SD\_00343]**⌈

[7.5.3\)](#page-67-0).

**[SWS\_SD\_00344]**⌈

be performed:

beginning of the Main Phase.

<span id="page-77-0"></span>⌋()

⌋()

⌋()

⌋()

⌋()

⌋()

When the state SD\_SERVER\_SERVICE\_DOWN is set by

**7.6.3 Main Phase for Server Services**

Service as long as the following conditions apply:

IP address is assigned and can be used

TCPIP\_IPADDR\_STATE\_ASSIGNED)

item SdServerTimerOfferCyclicDelay.

in Main Phase for this Server Service Instance.

step(s) shall be performed in the following order:

SdServerServiceActivationRef of this Server Service Instance.

Sd\_ServerServiceSetState() or Sd\_ServiceGroupStop() in Repetition

The Service Discovery Module shall stay in the Main Phase for the configured Server

(i.e. Sd\_LocalIpAddrAssignmentChg has been called with status

If SdServerTimerOfferCyclicDelay is greater than 0, in the Main Phase an OfferService entry shall be sent cyclically with an interval defined by configuration

The first OfferService is sent SdServerTimerOfferCyclicDelay after the

If SdServerTimerOfferCyclicDelay is 0, no OfferService entries shall be sent

If the Service Discovery Module receives a FindService Entry the following step shall

- Send an "OfferService Entry" considering the appropriate delay (see chapter

**Note:** Currently this specification does not allow sending "FindService Entries" using

unicast. For compatibility reasons receiving such entries shall be supported.

 Server Service is in state "SD\_SERVER\_SERVICE\_AVAILABLE" ( indicated by a call of Sd\_ServerServiceSetState() or Sd\_ServiceGroupStart())

Phase, the routing of this Server Service Instance shall be disabled. See

- Send a SubscribeEventgroupAck / Nack entry using Unicast considering the appropriate delay (see chapter [7.5.3\)](#page-67-0) without influencing the current running

- Report to the BswM SD\_EVENT\_HANDLER\_REQUESTED by calling the API

**Note:** Currently this specification does not allow sending "SubscribeEventgroup Entries" using multicast. For compatibility reasons receiving such entries shall be

If the Service Discovery Module receives a StopSubscribeEventgroup", the following

- If no other client is subscribed to this Eventgroup anymore, enter the State "SD\_EVENT\_HANDLER\_RELEASED" and report it to the BswM by calling the

If the API LocalIpAddrAssignmentChg has been called with a state other than

The Service Discovery Module shall leave the Main Phase and enter the

 All EventHandler which are not in state SD\_EVENT\_HANDLER\_RELEASED shall be set to SD\_EVENT\_HANDLER\_RELEASED and be indicated to the BswM module by calling the API BswM\_Sd\_EventHandlerCurrentState

SOAD\_SOCON\_ONLINE), the Service Discovery Module shall leave the Main Phase

If a SdServerService is set to state "SD\_SERVER\_SERVICE\_DOWN" (indicated by a call of Sd\_ServerServiceSetState() or Sd\_ServiceGroupStop()) while the IP address is still assigned (i.e. Sd\_LocalIpAddrAssignmentChg has been called with

state TCPIP\_IPADDR\_STATE\_ASSIGNED), the Service Discovery module shall

BswM\_Sd\_EventHandlerCurrentState

If the TCP/IP connection has been lost (Socket connection is other than

API BswM\_Sd\_EventHandlerCurrentState () with state

BswM\_Sd\_EventHandlerCurrentState().

- Start the TTL timer according to the value received via the

- Stop the TTL timer and remove it from the notification list

main phase timer.

⌋()

⌋()

⌋()

⌋()

supported.

**[SWS\_SD\_00345]**⌈

**[SWS\_SD\_00347]**⌈

**[SWS\_SD\_00733]**⌈

**[SWS\_SD\_00348]**⌈

"SubscribeEventgroup".

step(s) shall be performed in the following order:

SD\_SERVER\_SERVICE\_AVAILABLE.

TCPIP\_IPADDR\_STATE\_ASSIGNED,

DOWN Phase

and enter the Wait Phase.⌋()

 send a StopOfferService enter the DOWN Phase

79 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

 all subscriptions of the eventgroup(s) of this service instance shall be deleted and SD\_EVENT\_HANDLER\_RELEASED and reported to BswM using the API

80 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

When the Main Phase is left, the routing of this Server Service Instance shall be disabled. See SdServerServiceActivationRef of this Server Service Instance.

When the TTL timer (contained in TTL field find or Subscribe entry) expires in state

enter the state SD\_EVENT\_HANDLER\_RELEASED and report it to the BswM by calling

This chapter describes the interaction between Service Discovery and Socket Adaptor (SoAd) in order to configure the TX path for sending out events (fan out).

ago than the time specified in its TTL field of that SubscribeEventgroup entry.

Address/Port of Endpoint Option (UDP) referenced in the

mode is not SOAD\_SOCON\_ONLINE, answer using

The Service Discovery shall keep track of the subscribed clients per Event Handler and remove clients from the fan out, if the last SubscribeEventgroup entry was longer

If SdEventHandlerTCP is configured: For every SubscribeEventgroup entry of this

o The relevant Routing Groups shall be identified by SdEventHandlerTcp. o The relevant TCP Socket Connection of this client shall be identified using the

o Check state of incoming TCP connection using SoAd\_GetSoConMode. If

SubscribeEventgroupNack. Only if the client was not subscribed before

o SoAd\_IfSpecificRoutingGroupTransmit with

Address/Port of Endpoint Option (UDP) referenced in the

SdEventTriggeringRef and the Socket Connection.

If SdEventHandlerUDP is configured: For every SubscribeEventgroup entry of this

 The relevant Routing Groups shall be identified by SdEventHandlerUdp. The relevant UDP Socket Connection of this client shall be identified using the

SubscribeEventgroup entry and the SdServerServiceTcpRef, or shall be

o SoAd\_EnableSpecificRouting with SdEventActivationRef

**[SWS\_SD\_00349]**⌈

**[SWS\_SD\_00403]**⌈

**7.6.4 Fan out control**

**[SWS\_SD\_00452]**⌈

**[SWS\_SD\_00453]**⌈

"SD\_EVENT\_HANDLER\_REQUESTED",

Event Handler, the following shall be done:

set up, if not existed before.

Eventhandler, the following shall be done:

receiving the aforementioned entry:

and the Socket Connection.

o Answer using SubscribeEventgroup entry.

the BswM\_Sd\_EventHandlerCurrentState().

⌋()

<span id="page-79-0"></span>⌋()

⌋()

⌋()

**[SWS\_SD\_00454]**⌈

SubscribeEventgroup entry and the SdServerServiceUdpRef, or shall be

o If no Wildcard Socket Connection is left, SD\_E\_OUT\_OF\_RES shall be

o SoAd\_EnableSpecificRouting with SdEventActivationRef

clients and the SdEventHandlerMulticastThreshhold.

SdEventTriggeringRef and the Socket Connection.

If several ServerServices refer to the same SdServerTimer, they shall share a common timer (and therefore a common random offset), if they either refer to the

and the Socket Connection depending on current number of subscribed

set up (SoAd\_SetUniqueRemoteAddr()), if not existed before.

Only if the client was not subscribed before receiving this entry:

o SoAd\_IfSpecificRoutingGroupTransmit with

same SdServiceGroup and do not refer to any other (additional) SdServiceGroup or, if SdServerServiceAutoAvailable of all

reported.

**7.6.5 Sharing of SdServerTimer**

ServerServices are set to TRUE.

**[SWS\_SD\_00743]** ⌈

<span id="page-80-0"></span>⌋()

⌋()

81 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

82 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

**[SWS\_SD\_00455]**⌈

⌋()

SoAd\_DisableSpecificRouting**:**

subscribed clients:

Multicast disabled.

The SdEventHandlerMulticastThreshhold shall be used to control when to

subscribed client (Multicast always disabled).

o If SdEventHandlerMulticastThreshhold > 1:

o With 0 clients: nothing enabled.

more clients are subscribed (Unicast always disabled).

SdEventHandlerMulticastThreshhold,

enable/disable Unicast/Multicast by using SoAd\_EnableSpecificRouting and

o If SdEventHandlerMulticastThreshhold = 0: Setup Unicast to every

o If SdEventHandlerMulticastThreshhold = 1: Setup Multicast if one or

o else setup Multicast. Switch dynamically based on the number of

o Setup Unicast for all subscribed clients if number of subscribed clients <

o With clients < threshold: unicast for subscribed clients enabled.

o With clients ≥ threshold: multicast enabled. Unicast disabled.

83 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

If no OfferService entry was received before or its TTL timer expired already:

<span id="page-82-0"></span>**7.7 Timings and repetitions for Client Service and Consumed** 

messages sent while allowing for very fast synchronization upon ECU start.

This de-emphasis is realized by the following Phases:

Initial Wait Phase Repetition Phase

If an OfferService Entry is received during Down Phase,

Service instance is considered Available.

o The Initial Wait Phase shall be entered,

"Offer Service" received

*rx*

As long as a service is not requested by the BswM, the Service Discovery shall not

The Service Discovery shall store the state of this Service instance.

A timer shall be set/reset to the TTL value of the received OfferService entry

Until the TTL Timer expires or a StopOfferService entry is received, the

If a SdClientService is set to state SD\_CLIENT\_SERVICE\_REQUESTED (by call of Sd\_ClientServiceSetState() or Sd\_ServiceGroupStart()) while being in

o Initial Wait Phase o Repetition Phase

o Main Phase

<span id="page-82-1"></span>**Figure 16 – Communication phases Client**

send FindService Entry entries.

**7.7.1 Down Phase for Client Services**

The Service Discovery phases allow minimizing the number of Service Discovery

*tx* Main Phase *tx tx tx tx*

**Eventgroups**

Down

Client Request

**[SWS\_SD\_00462]**⌈

**[SWS\_SD\_00463]**⌈

**[SWS\_SD\_00464]**⌈

Down Phase:

(TTL timer).

⌋()

⌋()

DOWN

Requested

84 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

If an OfferService Entry for this Client Service Instance is received within the Initial

This Client Service Instance shall stay in the Initial Wait Phase for a time within the

SdClientTimerInitialFindDelayMax unless an OfferService entry for this

 If an OfferService entry was received and its TTL timer did not expire yet: o If SoAd\_OpenSoCon() was not called before, the API

This chapter describes the behavior of the Service Discovery in regard of a Client

If the following conditions apply, the Initial Wait Phase for this configured Client

SdClientService was set to state SD\_CLIENT\_SERVICE\_REQUESTED

Sd\_ServiceGroupStart() or SdClientServiceAutoRequired = TRUE)

"TCPIP\_IPADDR\_STATE\_ASSIGNED" has been called for the first IpAddrId

(indicated by a call of Sd\_ClientServiceSetState() or

Sd\_LocalIpAddrAssignmentChg() with state

When a OfferService for a required Client Service is received and

configured range of SdClientTimerInitialFindDelayMin and

Client Service Instance is received or this random timer expires.

SoAd\_OpenSoCon()was not called before, the API SoAd\_OpenSoCon() shall be called for all Socket Connections associated with this Client Service

associated with the SdInstanceTxPdu.

associated with this Client Service Instance.

was not opened before.

**7.7.2 Initial Wait Phase for Client Services**

Service Instance in the Initial Wait Phase.

Service Instance shall be entered:

Sd\_Init() has been called.

**[SWS\_SD\_00350]**⌈

**[SWS\_SD\_00604]**⌈

**[SWS\_SD\_00351]**⌈

**[SWS\_SD\_00352]**⌈

Wait Phase,

<span id="page-83-0"></span>⌋()

⌋()

Instance.

⌋ ()

⌋()

o The Main Phase shall be entered.

SoAd\_OpenSoCon() shall be called for all Socket Connections

o The API SoAd\_EnableSpecificRouting() shall be called with

the relevant Socket Connections for this Client Service Instance. o Open TCP connection if SdClientServiceTcpRef is configured and

SdClientServiceActivationRef (see SdConsumedMethods) and

The calculated random timer, which has been started when entering the Initial

If received TTL is not equal to the max value, set the TTL timer for this entry to

Open TCP connection if SdClientServiceTcpRef is configured and was

SdClientTimerInitialFindDelayMax expires (i.e. no OfferService has been received within this timespan), the following shall be done in the following order:

o If the SdClientTimerInitialFindRepetitionsMax>0, enter the

If a SdClientService it set to state SD\_CLIENT\_SERVICE\_RELEASED (by call of Sd\_ClientServiceSetState() or Sd\_ServiceGroupStop()) while being in Initial Wait Phase, this phase shall be left and the Service shall enter Down Phase.

If for any reasons the Initial Wait Phase is left, the calculated random timer (of the

"TCPIP\_IPADDR\_STATE\_ASSIGNED" while being in Initial Wait Phase, the Down

If the API Sd\_Init() is called while being in Initial Wait Phase, the Down Phase shall

If Sd\_LocalIpAddrAssignmentChg() is called with a state other than

o If the SdClientTimerInitialFindRepetitionsMax=0, enter the Main

Wait Phase, shall be canceled.

Leave the Initial Wait Phase Enter the Main Phase.

When the calculated random timer based on the parameters

Initial Wait Phase) for this Service Instance shall be stopped.

SdClientTimerInitialFindDelayMin and

o FindService Entry shall be sent.

Repetition Phase

the received TTL value.

not opened before.

**[SWS\_SD\_00353]**⌈

Phase

**[SWS\_SD\_00355]**⌈

**[SWS\_SD\_00456]**⌈

**[SWS\_SD\_00357]**⌈

**[SWS\_SD\_00354]**⌈

be entered.

Phase shall be entered.

⌋()

⌋()

⌋()

⌋()

⌋()

⌋()

85 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

86 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

<span id="page-85-0"></span>**7.7.3 Repetition Phase for Client Services**

When the Repetition Phase is entered, the Service Discovery Module shall start the

When the timer SdClientTimerInitialFindRepetitionsBaseDelay expires

In the Repetition Phase up to SdClientTimerInitialFindRepetitionsMax FindServer entries shall be sent with doubling intervals (BaseDelay, first FindService Entry, 2x BaseDelay, second FindService Entry, 4x BaseDelay, third FindService

**Note:** Example config and resulting behavior (no OfferService received during

SdClientTimerInitialFindRepetitionBaseDelay=30

SdClientTimerInitialFindRepetitionMax=3

).

).

.

Wait Initial Wait Delay based on Configured Min and Max

[Initial Wait Phase starts]

[Initial Wait Phase ends] [Repetition Phase starts] Wait 30ms (=30ms \* 2<sup>0</sup>

Wait 60ms (=30ms \* 2<sup>1</sup>

Wait 120ms (=30ms \* 22)

[Repetition Phase ends]

Send entry.

Send entry.

Send entry.

Send entry.

timer SdClientTimerInitialFindRepetitionsBaseDelay

within the Repetition Phase, a FindOffer Message shall be sent.

**[SWS\_SD\_00358]**⌈

**[SWS\_SD\_00457]**⌈

**[SWS\_SD\_00363]**⌈

Entry, …).

example):

⌋()

⌋()

⌋()

87 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

If the Service Discovery Module receives an OfferService Entry while the current state SD\_CLIENT\_SERVICE\_REQUESTED is for this Client Service Instance, the

- If received TTL is not equal to the max value, set the TTL timer for this entry to

- Open TCP connection if SdClientServiceTcpRef is configured and was

- Leave the Repetition Phase immediately and enter the Main Phase.

SdClientTimerInitialFindRepetitionsMax) of FindService entries,

If SdClientService it set to state SD\_CLIENT\_SERVICE\_RELEASED (by call of Sd\_ClientServiceSetState() or Sd\_ServiceGroupStop()) while being in Repetition Phase, this phase shall be left and the service instance shall enter Down

If Sd\_LocalIpAddrAssignmentChg() is called with a state other than

If the TCP/IP connection has been lost (Socket connection is other than

"TCPIP\_IPADDR\_STATE\_ASSIGNED" while being in Repetition Phase the Down

SOAD\_SOCON\_ONLINE), the Service Discovery Module shall leave the Repetition Phase, enter the Wait Phase, and stop the TTL timers of the associated Client

following step(s) shall be performed in the following order:

After sending the maximum amount of repetitions (defined by

the Repetition Phase shall be left and the Main Phase shall be entered.

- Cancel the repetition timer.

the received TTL value.

not opened before.

**[SWS\_SD\_00365]**⌈

**[SWS\_SD\_00369]**⌈

**[SWS\_SD\_00371]**⌈

**[SWS\_SD\_00373]**⌈

**[SWS\_SD\_00730]**⌈

Phase shall be entered.

Service Instances and EventGroups.

⌋()

⌋()

Phase. ⌋()

⌋()

⌋()

88 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

BswM\_Sd\_ClientServiceCurrentState(). - For each currently requested Consumed Eventgroup of this Client Service

if SdConsumedEventGroupAutoRequire is configured to true), the

<span id="page-87-0"></span>**7.7.4 Main Phase for Client Services**

Sd\_ServiceGroupStart())

shall be performed in the following order:

IP address assigned and can be used (i.e.

TCPIP\_IPADDR\_STATE\_ASSIGNED).

before calling the Socket Adaptor's transmit API.

- If the client service has not been reported as SD\_CLIENT\_SERVICE\_AVAILABLE:

module by calling the API

following shall be done in exactly this order:

Instance (Consumed Eventgroups are requested using Sd\_ConsumedEventGroupSetState() and with state

Instance.

The Service Discovery Module shall stay in the Main Phase as long as the following

Client Service was set to state "SD\_CLIENT\_SERVICE\_REQUESTED"

Sd\_LocalIpAddrAssignmentChg has been called with status

If the Service Discovery Module receives an OfferService Entry, the following step(s)

- If received TTL is not equal to the max value, update the timer by the received

- Open TCP connection if SdClientServiceTcpRef is configured and was

**Note:** The amount of separate Service Discovery messages shall be reduced, i.e.: Combine as much information as possible into one Service Discovery message

If an OfferService entry was received and its TTL timer did not expire yet, the associated Socket Connections are in state SOAD\_SOCON\_ONLINE in the Main

> o the API SoAd\_EnableSpecificRouting() shall be called with SdClientServiceActivationRef (see SdConsumedMethods)

o SD\_CLIENT\_SERVICE\_AVAILABLE shall be indicated to the BswM

and the relevant Socket Connections for this Client Service

SD\_CONSUMED\_EVENTGROUP\_REQUESTED or automatically on startup

o StopSubscribeEventgroup entry shall be sent out, if the last

entry received via Multicast, it was never answered with a

SubscribeEventgroup entry was sent as reaction to an OfferService

(indicated by a call of Sd\_ClientServiceSetState() or

<span id="page-87-1"></span>**[SWS\_SD\_00375]**⌈

**[SWS\_SD\_00376]**⌈

**[SWS\_SD\_00721]**⌈

TTL value.

not opened before.

conditions apply:

⌋()

⌋()

phase:

SubscribeEventgroupAck, and the current OfferService entry was

received via Multicast.

subscription retry counter shall be reset to 1.

elapses before the associated Socket Connections are in state

by calling the API BswM\_Sd\_ClientServiceCurrentState()

- the API SoAd\_DisableSpecificRouting() shall be called with

Socket Connections for this Client Service Instance.

Instance (Consumed Eventgroups are requested using Sd\_ConsumedEventGroupSetState and with state

o A SubscribeEventgroup entry shall be sent out

⌋()

⌋()

**Note:** 

no response to this Offer entry.

**[SWS\_SD\_00722]**⌈

**[SWS\_SD\_00695]**⌈

message (no entry between them).

shall be done in exactly this order:

received via Multicast.

o A SubscribeEventgroup entry shall be sent out. - If SdSubscribeEventgroupRetryEnable is set to TRUE and if SdSubscribeEventgroupRetryMax is greater 0, the Eventgroup

Refer to SWS\_SD\_00702, SWS\_SD\_00703 and SWS\_SD\_00704 for the enabling of routing groups. The transmission of a response to an Offer received via multicast shall be delayed with the configured delay. When the request response delay

SOAD\_SOCON\_ONLINE, the StopSubscribeEventgroup and SubscribeEventgroup shall be delayed until the Socket Connections are online and shall not be considered

response delay elapses while the ClientService is in state RELEASED, there shall be

When the Client Service is reported as SD\_CLIENT\_SERVICE\_DOWN to the BswM

If a StopSubscribeEventgroup and SubscribeEventgroup for the same Eventgroup (i.e. same Service ID, Instance ID, Eventgroup ID, Counter, and Major Version) have to be sent out, these entries have to be directly after each other in the same SD

- For each currently requested Consumed Eventgroup of this Client Service

SD\_CONSUMED\_EVENTGROUP\_REQUESTED or automatically on startup if SdConsumedEventGroupAutoRequire is configured to true), the following

SubscribeEventgroup entry was sent as reaction to an OfferService

SubscribeEventgroupAck, and the current OfferService entry was

o StopSubscribeEventgroup entry shall be sent out, if the last

entry received via Multicast, it was never answered with a

SdClientServiceActivationRef (see SdConsumedMethods) and the relevant

as reaction to an OfferService entry received via Multicast. When the request

89 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

90 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

If SdClientServiceTcpRef is configured for this service, determine the used

SoCon and call the API SoAd\_OpenSoCon() with the SoConID.

- If SdSubscribeEventgroupRetryEnable is set to TRUE and if

If the Service Discovery Module receives a SubscribeEventgroupAck fitting a Consumed Eventgroup that is not yet available, the following steps shall be

If the SubscribeEventgroupAck references a Multicast Endpointoption

SoAd\_RequestIpAddrAssignment().

o The relevant Socket Connection Group shall be identified using SdConsumedEventGroupMulticastGroupRef with the local

Address and Port of the Multicast Endpoint Option or set one up using

If no Wildcard Socket Connection is left, SD\_E\_OUT\_OF\_RES

If no Wildcard Socket Connection is left, SD\_E\_OUT\_OF\_RES

o If SdSetRemAddrOfClientRxMulticastSoCon is set to FALSE, a Wildcard Socket Connection of this service shall be used without updating the according remote Address, i.e. Wildcard of this Socket

o The relevant Routing Group shall be identified by following SdConsumedEventGroupMulticastActivationRef. o Call SoAd\_EnableSpecificRouting() with the SocketID and the

SD\_CONSUMED\_EVENTGROUP\_AVAILABLE if the datapath was set up

If a Service Discovery Message contains only a SubscribeEventgroupNack entry but no SubscribeEventgroupAck entry for the same Eventgroup, Service Discovery shall

 Report the DEM error SD\_E\_SUBSCR\_NACK\_RECV (see ECUC\_SD\_00123) If SdClientServiceTcpRef is configured for this service, determine the used SoCon and call the API SoAd\_CloseSoCon() with the SoConID and

Setup the TTL timer with the TTL of the SubscribeEventgroupAck entry if the

Call BswM\_Sd\_ConsumedEventGroupCurrentState with

o If SdSetRemAddrOfClientRxMulticastSoCon is set to TRUE, the relevant Socket Connection of this service shall be identified using the Address and Port of the Endpoint Option referenced in the Offer entry of this service or shall be set up (SoAd\_SetUniqueRemoteAddr()),

subscription retry counter shall be reset to 1.

if not existed before.

shall be reported.

shall be reported.

Connection shall be kept.

RoutingGroupID .

datapath was set up successfully.

parameter abort set to TRUE

successfully.

**[SWS\_SD\_00465]**⌈

do the following:

⌋()

⌋()

⌋()

**[SWS\_SD\_00377]**⌈

performed in the following order:

SdSubscribeEventgroupRetryMax is greater 0, the Eventgroup

91 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

If the Service Discovery Module receives a StopOfferService Entry, the following

SD\_CLIENT\_SERVICE\_DOWN and the Client Service's handle ID).

- If SdSubscribeEventgroupRetryEnable is set to TRUE and if

before (call BswM\_Sd\_ConsumedEventGroupCurrentState with

client service subscription retry delay timer and reset subscription retry

SD\_CONSUMED\_EVENTGROUP\_REQUESTED while the corresponding state of the requested Service Instance was already set to SD\_CLIENT\_SERVICE\_AVAILABLE

SubscribeEventgroup entry shall be sent out only if all of the following conditions

- Close all Socket Connections associated with this Client Service Instance that

- Stop the TTL timers of this Client Service Instance and all related Consumed

- Report this Client Service as DOWN if it was reported AVAILABLE before (call

- Report all Consumed Eventgroups as DOWN that were reported AVAILABLE

SD\_CONSUMED\_EVENTGROUP\_DOWN and the Consumed Eventgroup's handle

SdSubscribeEventgroupRetryMax is greater 0, cancel the corresponding

**[SWS\_SD\_00367]**⌈

ID).

**[SWS\_SD\_00741]**⌈

⌋()

apply:

**Note:** 

⌋()

Eventgroups.

step(s) shall be performed in the following order:

BswM\_Sd\_ClientServiceCurrentState with

counter of all corresponding Eventgroups to 0.

- Stay in Main Phase and do not send FindService entries.

(due to an already received Offer Service with TTL 0xFFFFFF), a

SdSubscribeEventgroupRetryMax is greater 0,

corresponding ServerService are not present in the main phase

SdSubscribeEventgroupRetryEnable is set to TRUE,

Requirement [SWS\_SD\_00741] ensures that a Client can still subscribe to

needed for triggering the transmissions of SubscribeEventgroup entries.

Eventgroups at any point in time when it is needed, even though cyclic Offers of the

(SdServerTimerOfferCyclicDelay set to 0). In this case, no cyclic Offer is

have been opened before.

If a Consumed Eventgroup switches to the state

92 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

**[SWS\_SD\_00712]**⌈

**[SWS\_SD\_00731]**⌈

**[SWS\_SD\_00380]**⌈

**[SWS\_SD\_00381]**⌈

().

⌋()

⌋()

⌋()

⌋()

If Sd\_LocalIpAddrAssignmentChg() is called with a state other than

associated ConsumedEventgroups, if the present state is

If SdSubscribeEventgroupRetryEnable is set to TRUE and if

If the TCP/IP connection has been lost (Socket connection is other than

SOAD\_SOCON\_ONLINE), the Service Discovery Module shall leave the Main Phase, enter the Wait Phase, and stop the TTL timers of the associated Client

The Service Discovery Module shall leave the Main Phase and enter the state SD\_CLIENT\_SERVICE\_DOWN if at least one of the listed conditions described in

If a SdClientService is set to state "SD\_CLIENT\_SERVICE\_RELEASED" (indicated by a call of Sd\_ClientServiceSetState() or Sd\_ServiceGroupStop()) while all other conditions listed in [SWS\\_SD\\_00375](#page-87-1) still apply, the Service Discovery module

 Enter the Down Phase and indicate the state SD\_CLIENT\_SERVICE\_DOWN to the BswM by calling the API BswM\_Sd\_ClientServiceCurrentState

o the status shall be set to SD\_CONSUMED\_EVENTGROUP\_DOWN and

SdSubscribeEventgroupRetryMax is greater 0, cancel the corresponding client service subscription retry delay timer and reset subscription retry counter of all

BswM\_Sd\_ConsumedEventGroupCurrentState().

 For all subscribed eventgroups of this Client Service, o a StopSubscribeEventgroup shall be sent

reported to BswM by calling the API

corresponding Eventgroups to 0.

If SdSubscribeEventgroupRetryEnable is set to TRUE and if

"SD\_CLIENT\_SERVICE\_DOWN" shall be indicated to the BswM module by

calling the API BswM\_Sd\_ClientServiceCurrentState(), if the present state is

SdSubscribeEventgroupRetryMax is greater 0, cancel the corresponding client service subscription retry delay timer and reset subscription retry counter of all

 "SD\_CONSUMED\_EVENTGROUP\_DOWN" shall be indicated to the BswM module by calling the API BswM\_Sd\_ConsumedEventGroupCurrentState() for all

"TCPIP\_IPADDR\_STATE\_ASSIGNED" while being in Main Phase:

The Down Phase shall be entered.

SD\_CLIENT\_SERVICE\_AVAILABLE.

corresponding Eventgroups to 0.

Service Instances and EventGroups.

shall perform the following steps:

[SWS\\_SD\\_00375](#page-87-1) does not apply any more.

SD\_CONSUMED\_EVENTGROUP\_AVAILABLE.

93 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

This section describes the interaction between Service Discovery and Socket

Adaptor (SoAd) to configure the RX path for receiving events (fan in).

If the Consumed Event Group is not requested anymore as indicated by a call of

SD\_CONSUMED\_EVENTGROUP\_RELEASED, the Service Discovery module shall

The status shall be set to SD\_CONSUMED\_EVENTGROUP\_DOWN and be

If the TTL Timer of a Client Service expires, the Service Discovery module shall

(stop TTL timer) and the expiration shall be handled as describe in

If the TTL Timer of an Eventgroup expires, the Service Discovery module shall

BswM\_Sd\_ConsumedEventGroupCurrentState().

All subscribed Eventgroups of this Client Service shall expired in this instance

the status shall be set to SD\_CONSUMED\_EVENTGROUP\_DOWN and reported to

- The API SoAd\_DisableSpecificRouting()shall be called for all Socket Connections associated with this Client Service ID that have been opened

- Close all Socket Connections associated with this Client Service Instance that

SD\_CLIENT\_SERVICE\_DOWN to the BswM by calling the API

If SdSubscribeEventgroupRetryEnable is set to TRUE and if

BswM\_Sd\_ConsumedEventGroupCurrentState(), if the status is not currently

SdSubscribeEventgroupRetryMax is greater 0, cancel the corresponding client service subscription retry delay timer and reset subscription retry counter of all

**[SWS\_SD\_00713]**⌈

**[SWS\_SD\_00600]**⌈

**[SWS\_SD\_00601]**⌈

**[SWS\_SD\_00382]**⌈

before.

**7.7.5 Fan in control**

perform the following steps:

SWS\_SD\_00601**.**

perform the following step(s):

When the Main Phase is left,

BswM by calling the API

have been opened before.

⌋()

⌋()

⌋()

<span id="page-92-0"></span>⌋()

Sd\_ConsumedEventGroupSetState with state

perform the following steps for the consumed event group:

Enter the Initial Wait Phase and indicate the state

BswM\_Sd\_ClientServiceCurrentState ().

A StopSubscribeEventgroup shall be sent.

reported to the BswM by calling the API

SD\_CONSUMED\_EVENTGROUP\_DOWN.

corresponding Eventgroups to 0.

94 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

shall be deactivated, if they are not needed anymore (Main phase was left, StopOffer

If SdConsumedEventGroupTcpActivationRef is configured: When sending SubscribeEventgroup entries for this Eventgroup, the following shall be done:

A TCP Endpoint option shall be constructed with these parameters.

If SdConsumedEventGroupUdpActivationRef is configured: When sending SubscribeEventgroup entries for this Eventgroup, the following shall be done:

A UDP Endpoint option shall be constructed with these parameters.

If SdConsumedEventGroupMulticastActivationRef is configured: When receiving SubscribeEventgroupAck entries for this Eventgroup and with a referenced Multicast Endpoint Option, the following shall be done if this client is currently not

o SoAd\_EnableSpecificRouting with the two parameters above.

o SoAd\_EnableSpecificRouting with the two parameters above.

SdConsumedEventGroupMulticastGroupRef with the local Address and Port of the Multicast Endpoint Option or set one up. o Find the relevant Socket Connection in this Socket Connection Group by finding the Address and Port of this Services Endpoint or set one up.

 The relevant Routing Group shall be identified by following SdConsumedEventGroupTcpActivationRef.

The relevant TCP Socket Connection shall be identified by

 The relevant Routing Group shall be identified by following SdConsumedEventGroupUdpActivationRef.

The relevant TCP Socket Connection shall be identified by

 The relevant Routing Group shall be identified by following SdConsumedEventGroupMulticastActivationRef.

o Find the relevant Socket Connection Group using

SoAd\_EnableSpecificRouting with the two parameters above.

Routing Groups of EventGroups (see SdConsumedEventGroupTcpActivationRef,

The relevant UDP Socket Connection shall be identified:

SdConsumedEventGroupUdpActivationRef, and SdConsumedEventGroupMulticastActivationRef)

received or ConsumedEventgroup was released).

Only if this client is currently not subscribed yet:

Only if this client is currently not subscribed yet:

SdClientServiceTcpRef.

SdClientServiceUdpRef.

**[SWS\_SD\_00702]**⌈

**[SWS\_SD\_00703]**⌈

**[SWS\_SD\_00704]**⌈

subscribed yet:

**[SWS\_SD\_00711]**⌈

⌋()

⌋()

⌋()

⌋()

95 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

If several ClientServices refer to the same SdClientTimer, they shall share a common timer (and therefore a common random offset), if they either refer to the

SdServiceGroup or, if SdClientServiceAutoRequire of all ClientServices

same SdServiceGroup and do not refer to any other (additional)

<span id="page-94-0"></span>**7.7.6 Sharing of SdClientTimer**

**[SWS\_SD\_00744]** ⌈

are set to TRUE.

⌋()

96 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

**[SWS\_SD\_00706]**⌈

**[SWS\_SD\_00734]**⌈

⌋()

<span id="page-95-0"></span>⌋()

SWS\_SD\_00377.

to SWS\_SD\_00377.

Every wildcard socket connection shall be reset to wildcard using ReleaseRemoteAddr() if all of the following conditions apply:

The remote address of the socket connection has been set by SD according to

No Eventgroup Subscription for this socket connection is used anymore.

Every wildcard socket connection group shall be reset to wildcard using

SoAd\_ReleaseIpAddrAssignment() if all of the following conditions apply:

Local address of the socket connection group has been set by SD according

All socket connections of this socket connection group have been released.

97 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

<span id="page-96-0"></span>**7.8 Handling of SdServiceGroupS**

For a SdServiceGroup the following rules apply:

explictly (see SWS\_SD\_00746).

reference the same SdServiceGroup

1. A SdClientService and SdServerService, respectively, can belong to any

2. A SdClientService and SdServerService, respectively, is requested and available, respectively, if it belong to a started SdServiceGroup (see

does not belong to any SdServiceGroup, the SdClientService and

3. SdClientServices and SdServerServices of different SdInstances could

A SdClientService and SdServerService, respectively, is requested and available,

It is expected that the complete state handling of SdServiceGroup is done outside of

Manager. In case of a state change, the module that managing the SdServiceGroup

The state of SdClientServiceS and SdServerServiceS that are NOT reference any SdServiceGroup can be changed only via a direct call of Sd\_ClientServiceSetState

The state of a SdClientService and a SdServerService, respectively, which refer to at least one SdServiceGroup shall only be changed via Sd\_ServiceGroupStart and

SdServerService, respectively, which do NOT reference any SdServiceGroup, shall

Sd\_ServiceGroupStop, respectively. The state of a SdClientService and

The AUTOSAR ServiceDiscovery module shall keep track of requests and availabilities per SdClientServiceS and SdServerServiceS, respectively, which

the AUTOSAR ServiceDiscovery module, e.g. within the Basic Software Mode

Rules 1 and 3 are supported by the ServiceDiscovery configuration.

respectively, if at least one SdServiceGroup is started it refers to.

states consistently starts or stops the SdServiceGroup via

only be changed via Sd\_ClientServiceSetState() and

Sd\_ServerServiceSetState(), respectively.

and Sd\_ServerServiceSetState, respectively.

Sd\_ServiceGroupStart() and Sd\_ServiceGroupStop().

SWS\_SD\_00745). If a SdClientService and SdServerService, respectively,

SdServerService, respectively, has to be requested and set to available via Sd\_ServerServiceSetState() or Sd\_ClientServiceSetState()

<span id="page-96-1"></span>**7.8.1 SdServiceGroup definitions**

SdServiceGroup.

**Note:** 

⌋()

⌋()

**Note:** 

**[SWS\_SD\_00745]**⌈

**[SWS\_SD\_00746]**⌈

**[SWS\_SD\_00747]**⌈

98 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

reference at least one SdServiceGroup. Therefore each affected SdClientService and SdServerService shall have a client request counter and server availability counter, respectively. Each time Sd\_ServiceGroupStart() is called, the client request counter shall be incremented for all affected SdClientServices and the server availability counter shall be incremented for all affected SdServerServices. Each time

decremented for all affected SdClientServices, and the server availability counter

By default, all SdServiceGroupS shall be in the state stopped and they shall not be

Sd\_ServiceGroupStart() starts a SdServiceGroup if it was previously stopped.

If an SdServiceGroup is started by Sd\_ServiceGroupStart(), the AUTOSAR Service Discovery module shall set all SdClientServiceS which are referencing the

A call to Sd\_ServiceGroupStop() stops an SdServiceGroup, if it was previously

If an SdServiceGroup is stopped by Sd\_ServiceGroupStop(), the AUTOSAR Service Discovery module shall set all SdClientServiceS, which are referencing the

corresponding client request counter (see SWS\_SD\_00747) has reached 0, and all

SD\_SERVER\_SERVICE\_DOWN where the corresponding server availability counter

affected SdServiceGroup to SD\_CLIENT\_SERVICE\_RELEASED where the

SdServerServices which are referencing the affected SdServiceGroup to

By default all SdServiceGroupS are stopped, see SWS\_SD\_00748. A call to

affected SdServiceGroup to SD\_CLIENT\_SERVICE\_REQUESTED and all SdServerServiceS which are referencing the affected SdServiceGroup to

Sd\_ServiceGroupStop() is called the client request counter shall be

shall be decremented for all affected SdServerServices.

**7.8.1.1 Initialization of SdServiceGroupS**

started automatically by a call to Sd\_Init.

**7.8.1.2 Starting of SdServiceGroupS**

SD\_SERVER\_SERVICE\_AVAILABLE.

**7.8.1.3 Stopping of SdServiceGroupS**

(see SWS\_SD\_00747) has reached 0.

**7.9 Extended Production Errors**

*Error Name:* SD\_E\_OUT\_OF\_RES

⌋()

⌋()

⌋()

started.

<span id="page-97-0"></span>⌋()

**[SWS\_SD\_00750]**⌈

**[SWS\_SD\_00748]**⌈

**[SWS\_SD\_00749]**⌈

99 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

*Short Description:* SD out of resources

*Recommended DTC:* N/A

*Time Required:* N/A

*MIL illumination:* N/A

*Recommended DTC:* N/A

*Time Required:* N/A

*MIL illumination:* N/A

*Recommended DTC:* N/A

*Time Required:* N/A

*MIL illumination:* N/A

*Monitor Frequency* Continuous

*Detection Criteria:*

*Monitor Frequency* Continuous

*Detection Criteria:*

*Monitor Frequency* Continuous

*Error Name:* SD\_E\_MALFORMED\_MSG

*Short Description:* SD received malformed SOME/IP-SD message

*Secondary Parameters:* IP Address of Sender (Source IP Address)

*Short Description:* SD received SubscribeEventgroupNack entry

*Secondary Parameters:* IP Address of Sender (Source IP Address)

entry, which is not expected.

*Error Name:* SD\_E\_SUBSCR\_NACK\_RECV

message. This includes:

options length

*Detection Criteria:*

Fan-Out.

*Long Description:* SD Instance does not have SoAd socket resources left to add client to

*Secondary Parameters:* Local IP-Address and Port Number of Socket Connection Group that has not enough Wildcard Socket Connections left

*Long Description:* The Service Discovery module received an inconsistent SOME/IP-SD

Inconsistent length field of option

received

*Long Description:* The Service Discovery module received a SubscribeEventgroupNack

FAIL Every time a NACK is received.

PASS After first startup until first error occurred.

PASS After first startup until first error occurred.

FAIL Every time when a Socket connection has to be opened but no Wildcard Socket Connection is available.

Inconsistent combination of SOME/IP length, entries length, and

FAIL Every time a malformed SOME/IP-SD message has been

Illegal values of fields (e.g. IP Addresses and Ports).

PASS After first startup until first error occurred.

SD\_E\_PARAM\_POINTER

100 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

*Type or error Relevance Related error code Value* 

Retry was not successful Runtime Error SD\_E\_COUNT\_OF\_RETRY\_SUB

<span id="page-99-0"></span>**7.10Error classification**

<span id="page-99-1"></span>**7.10.1 Development Errors**

Development error values are of type uint8.

**Table 3 – Error classification (Development Errors)**

**7.10.2 Extended Production Errors**

*Type or error Relevance Related error code Value* 

SD has not been initialized Development SD\_E\_UNINIT 0x01

Invalid mode request Development SD\_E\_INV\_MODE 0x03 Invalid Id Development SD\_E\_INV\_ID 0x04 Initialization failed Development SD\_E\_INIT\_FAILED 0x05

The following table lists production errors that shall be distinguished by the Sd

Extended

Extended

Extended

**Table 4 – Error classification (Extended Production Errors)**

**Table 5 – Error classification (Runtime Errors)**

*Type or error Relevance Related error code Value* 

Production SD\_E\_MALFORMED\_MSG

Production SD\_E\_SUBSCR\_NACK\_RECV

SCRIPTION\_EXCEEDED

Production SD\_E\_OUT\_OF\_RES

Development

**[SWS\_SD\_00107]**⌈

Null pointer has been passed as an argument

**[SWS\_SD\_00707]**⌈

Received Malformed

Negative Acknowledge

**7.10.3 Runtime Errors**

**[SWS\_SD\_00742]**⌈

Out of resources

module:

Message

received

<span id="page-99-3"></span>⌋()

⌋()

<span id="page-99-2"></span>⌋()

AUTOSAR CP R19-11

*[hex]*

0x02

*[hex]*

DEM

DEM

DEM

Assigned by

Assigned by

Assigned by

*[hex]*

0x06

101 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

The detection of development errors shall be configurable (*ON* / *OFF*) at pre-compile time. The switch *SdDevErrorDetect* (see chapter 10) shall activate or deactivate

If the *SdDevErrorDetect* switch is enabled API parameter checking is enabled. The detailed description of the detected errors can be found in chapter [7.8](#page-95-0) and

Detected development errors shall be reported to the *Det\_ReportError* service of the Default Error Tracer (DET) if the pre-processor switch *SdDevErrorDetect* is

<span id="page-100-1"></span>**Note:** The detection of production code errors cannot be switched off.

Production errors shall be reported to Diagnostic Event Manager.

<span id="page-100-0"></span>**7.11Error detection**

the detection of all development errors.

**[SWS\_SD\_00108]**⌈

**[SWS\_SD\_00109]**⌈

**7.12Error notification**

**[SWS\_SD\_00110]**⌈

set (see chapter 10).

**[SWS\_SD\_00111]**⌈

chapter [8.](#page-101-0)

⌋()

⌋()

⌋()

⌋()

102 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

*Comment* The content of the configuration data structure is implementation

<span id="page-101-0"></span>**8 API specification**

*Module Header File Imported Type*

ComStack\_Types.h PduIdType

ComStack\_Types.h PduInfoType

ComStack\_Types.h PduLengthType

Rte\_Dem\_Type.h Dem\_EventIdType

Rte\_Dem\_Type.h Dem\_EventStatusType

SoAd.h SoAd\_SoConIdType

Std\_Types.h Std\_VersionInfoType

TcpIp.h TcpIp\_DomainType

TcpIp.h TcpIp\_IpAddrStateType

TcpIp.h TcpIp\_SockAddrType

TcpIp.h TcpIp\_IpAddrAssignmentType

Std\_Types.h Std\_ReturnType

SoAd.h SoAd\_SoConModeType

SoAd.h SoAd\_RoutingGroupIdType

<span id="page-101-1"></span>**8.1 Imported Types**

**[SWS\_SD\_00117]**⌈

ComStack\_Types

Dem

SoAd

Std

TcpIp

<span id="page-101-2"></span>⌋()

**8.2 Type definitions**

<span id="page-101-3"></span>**8.2.1 Sd\_ConfigType**

*Name* Sd\_ConfigType

implementation specific

specific.

*Description* Configuration data structure of Sd module.

*Type* --

**[SWS\_SD\_00690]**⌈

*Kind* Structure

*Elements*

103 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

SD\_SERVER\_SERVICE\_DOWN 0x00 --

SD\_SERVER\_SERVICE\_AVAILABLE 0x01 --

*Description* This type defines the Server states that are reported to the SD using the expected

*Available* 

<span id="page-102-0"></span>⌋()

*Range*

*Available* 

⌋()

*via* Sd.h

*via* Sd.h

**[SWS\_SD\_00118]**⌈

*Kind* Enumeration

**8.2.2 Sd\_ServerServiceSetStateType**

*Name* Sd\_ServerServiceSetStateType

API Sd\_ServerServiceSetState.

SD\_CLIENT\_SERVICE\_RELEASED 0x00 --

SD\_CLIENT\_SERVICE\_REQUESTED 0x01 --

SD\_CONSUMED\_EVENTGROUP\_RELEASED 0x00 --

SD\_CONSUMED\_EVENTGROUP\_REQUESTED 0x01 --

SD\_CLIENT\_SERVICE\_DOWN 0x00 --

SD\_CLIENT\_SERVICE\_AVAILABLE 0x01 --

*Description* This type defines the subscription policy by consumed EventGroup for the Client

*Description* This type defines the Client states that are reported to the BswM using the expected

104 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

*Description* This type defines the modes to indicate the current mode request of a Client Service.

<span id="page-103-0"></span>**8.2.3 Sd\_ClientServiceSetStateType**

*Name* Sd\_ClientServiceSetStateType

API Sd\_ClientServiceSetState.

**8.2.4 Sd\_ConsumedEventGroupSetStateType**

*Name* Sd\_ConsumedEventGroupSetStateType

**[SWS\_SD\_00405]**⌈

*Range*

*Available* 

<span id="page-103-1"></span>⌋()

*Range*

*Available* 

<span id="page-103-2"></span>⌋()

*Range*

*via* Sd.h

**[SWS\_SD\_00551]**⌈

*Available via* Sd.h

*Kind* Enumeration

*via* Sd.h

**[SWS\_SD\_00550]**⌈

*Kind* Enumeration

Service.

**8.2.5 Sd\_ClientServiceCurrentStateType**

*Name* Sd\_ClientServiceCurrentStateType

*Kind* Enumeration

105 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

*Description* Type for a zero-terminated string of configuration options.

<span id="page-104-0"></span>⌋()

*Range*

*Available* 

<span id="page-104-1"></span>⌋()

*Range*

<span id="page-104-2"></span>⌋()

*via* Sd.h

**[SWS\_SD\_00553]**⌈

*Available via* Sd.h

**[SWS\_SD\_91002]**⌈

*Kind* Enumeration

**[SWS\_SD\_00552]**⌈

*Kind* Enumeration

Service.

**8.2.7 Sd\_EventHandlerCurrentStateType**

*Name* Sd\_EventHandlerCurrentStateType

**8.2.8 Sd\_ConfigOptionStringType**

*Kind* Const Pointer

*Type* const uint8\*

*Available via* Sd.h

*Name* Sd\_ConfigOptionStringType

**8.2.6 Sd\_ConsumedEventGroupCurrentStateType**

*Name* Sd\_ConsumedEventGroupCurrentStateType

SD\_CONSUMED\_EVENTGROUP\_DOWN 0x00 --

SD\_CONSUMED\_EVENTGROUP\_AVAILABLE 0x01 --

SD\_EVENT\_HANDLER\_RELEASED 0x00 --

SD\_EVENT\_HANDLER\_REQUESTED 0x01 --

*Description* This type defines the subscription policy by EventHandler for the Server Service.

*Description* This type defines the subscription policy by consumed EventGroup for the Client

106 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

⌋()

107 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

<span id="page-106-0"></span>**8.2.9 Sd\_ServiceGroupIdType**

*Name* Sd\_ServiceGroupIdType

*Range* 0..65535 -- Zero-based integer number

<span id="page-106-2"></span>This is a list of functions provided for upper layer modules.

void Sd\_Init (

*Parameters (in)* ConfigPtr Pointer to a selected configuration structure.

)

*Description* Initializes the Service Discovery.

const Sd\_ConfigType\* ConfigPtr

*Description* The AUTOSAR ServiceDiscovery module's SdServiceGroup object identifier.

**[SWS\_SD\_91008]**⌈

*Kind* Type

*Derived from* uint16

*Available via* Sd.h

**8.3.1 Sd\_Init**

*Syntax*

⌋()

**[SWS\_SD\_00119]**⌈

**8.3 Function definitions**

*Service Name* Sd\_Init

*Service ID [hex]* 0x01

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* Sd.h

**[SWS\_SD\_00120]**⌈

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

<span id="page-106-1"></span>⌋()

108 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

The Sd\_Init function shall initialize the state machines for all Service Instances

The Sd\_Init function shall internally store the configuration data address to enable

The Sd\_Init function shall remember internally the successful initialization for other

according to SWS\_SD\_00020 and SWS\_SD\_00021. ⌋()

subsequent API calls to access the configuration data.

API functions to check for proper module initialization.

**[SWS\_SD\_00121]**⌈

**[SWS\_SD\_00122]**⌈

⌋()

⌋()

109 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

If development error detection for the Service Discovery module is enabled, then the function Sd\_GetVersionInfo shall check whether the parameter VersioninfoPtr is a NULL pointer (NULL\_PTR). If VersioninfoPtr is a NULL pointer, then the function Sd\_GetVersionInfo shall raise the development error SD\_E\_PARAM\_POINTER

<span id="page-108-0"></span>**8.3.2 Sd\_GetVersionInfo**

*Service ID [hex]* 0x02

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (in)* None

*Parameters (inout)* None

*Return value* None

*Available via* Sd.h

- Module Id - Vendor Id

**[SWS\_Sd\_00125]**⌈

**[SWS\_SD\_00126]**⌈

**[SWS\_SD\_00497]**⌈

and return. ⌋ ()

*Service Name* Sd\_GetVersionInfo

)

module. The version information includes:

- Vendor specific version numbers

void Sd\_GetVersionInfo (

*Description* Returns the version information of this module.

Std\_VersionInfoType\* versioninfo

*Parameters (out)* versioninfo Pointer to where to store the version information of this module.

The Sd\_GetVersionInfo function shall return the version information of this

Configuration of Sd\_GetVersionInfo: This function shall be pre compile time configurable On/Off by the configuration parameter: SdVersionInfoApi

**[SWS\_SD\_00124]**⌈

*Syntax*

⌋()

⌋()

⌋()

110 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

<span id="page-109-0"></span>**8.3.3 Sd\_ServerServiceSetState**

*Service Name* Sd\_ServerServiceSetState

)

SdServerServiceHandle

*Return value* Std\_ReturnType E\_OK: State accepted

shall raise the development error code SD\_E\_UNINIT and the Sd\_ServerServiceSetState function shall return E\_NOT\_OK.

module shall not store the requested mode and return E\_NOT\_OK.

additionally raise the development error code SD\_E\_INV\_MODE.

Std\_ReturnType Sd\_ServerServiceSetState (

Sd\_ServerServiceSetStateType ServerServiceState

Id ID to identify the Server Service Instance.

to.

*Description* This API function is used by the BswM to set the Server Service Instance state.

If development error detection is enabled and the Service Discovery module has not been initialized using Sd\_Init(), the Sd\_ServerServiceSetState function

If the parameter ServerServiceState has an undefined value, the Service Discovery

In case development error detection is enabled, the Service Discovery module shall

**[SWS\_SD\_00607]**⌈ If the parameter SdServerServiceHandleId has an invalid value, the Service Discovery Module shall not store the requested mode and return

ServerServiceState The state the Server Service Instance shall be set

E\_NOT\_OK: State not accepted

uint16 SdServerServiceHandleId,

**[SWS\_SD\_00496]**⌈

*Service ID [hex]* 0x07

*Parameters (in)*

*Parameters* 

⌋()

⌋()

⌋()

*Sync/Async* Asynchronous

*Reentrancy* Reentrant

*(inout)* None

*Parameters (out)* None

*Available via* Sd.h

**[SWS\_SD\_00407]**⌈

**[SWS\_SD\_00408]**⌈

*Syntax*

111 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

E\_NOT\_OK. In case development error detection is enabled, the Service Discovery module shall additionally raise the development error code SD\_E\_INV\_ID.⌋ ()

112 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

<span id="page-111-0"></span>**8.3.4 Sd\_ClientServiceSetState**

*Service Name* Sd\_ClientServiceSetState

)

Std\_ReturnType Sd\_ClientServiceSetState (

Sd\_ClientServiceSetStateType ClientServiceState

ClientServiceHandleId ID to identify the Client Service Instance.

*Description* This API function is used by the BswM to set the Client Service Instance state.

If development error detection is enabled and the Service Discovery module has not been initialized using Sd\_Init(), the Sd\_ClientServiceSetState function

If the parameter ClientServiceState has an undefined value, the Service Discovery

In case development error detection is enabled, the Service Discovery module shall

**[SWS\_SD\_00608]**⌈ If the parameter ClientServiceHandleId has an invalid value, the Service Discovery module shall not store the requested mode and return E\_NOT\_OK. In case development error detection is enabled, the Service Discovery module shall additionally raise the development error code SD\_E\_INV\_ID.⌋ ⌋ ()

ClientServiceState The state the Client Service Instance shall be set to.

E\_NOT\_OK: State not accepted

uint16 ClientServiceHandleId,

*Return value* Std\_ReturnType E\_OK: State accepted

shall raise the development error code SD\_E\_UNINIT and the Sd\_ClientServiceSetState function shall return E\_NOT\_OK.

module shall not store the requested mode and return E\_NOT\_OK.

additionally raise the development error code SD\_E\_INV\_MODE.

**[SWS\_SD\_00409]**⌈

*Service ID [hex]* 0x08

*Parameters (in)*

*Sync/Async* Asynchronous

*Reentrancy* Reentrant

*Parameters (inout)* None

*Parameters (out)* None

*Available via* Sd.h

**[SWS\_SD\_00410]**⌈

**[SWS\_SD\_00411]**⌈

⌋()

⌋()

⌋()

*Syntax*

113 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

<span id="page-112-0"></span>**8.3.5 Sd\_ConsumedEventGroupSetState**

)

*Service Name* Sd\_ConsumedEventGroupSetState

GroupStatus.

Std\_ReturnType Sd\_ConsumedEventGroupSetState (

Sd\_ConsumedEventGroupSetStateType ConsumedEventGroupState

SdConsumedEventGroupHandleId ID to identify the Consumed Eventgroup

ConsumedEventGroupState The state the EventGroup shall be set to.

E\_NOT\_OK: State not accepted

uint16 SdConsumedEventGroupHandleId,

*Return value* Std\_ReturnType E\_OK: State accepted

*Description* This API function is used by the BswM to set the requested state of the Event

If development error detection is enabled and the Service Discovery module has not

If ConsumedEventGroupSetState has an undefined value, the Service Discovery

In case development error detection is enabled, the Service Discovery module shall

**[SWS\_SD\_00609]**⌈ If the parameter SdConsumedEventGroupHandleId has an invalid value, the Service Discovery module shall not store the requested mode and return E\_NOT\_OK. In case development error detection is enabled, the Service

been initialized using Sd\_Init(), the Sd\_ConsumedEventGroupSetState

function shall raise the development error code SD\_E\_UNINIT and the Sd\_ConsumedEventGroupSetState function shall return E\_NOT\_OK.

module shall not store the requested mode and return E\_NOT\_OK.

additionally raise the development error code SD\_E\_INV\_MODE.

**[SWS\_SD\_00560]**⌈

*Service ID [hex]* 0x09

*Parameters (in)*

*Parameters* 

⌋()

⌋()

⌋()

*Sync/Async* Asynchronous

*Reentrancy* Reentrant

*(inout)* None

*Parameters (out)* None

*Available via* Sd.h

**[SWS\_SD\_00469]**⌈

**[SWS\_SD\_00470]**⌈

*Syntax*

114 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

Discovery module shall additionally raise the development error code

SD\_E\_INV\_ID.⌋ ⌋ ()

115 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

If development error detection is enabled and the Service Discovery module has not been initialized using Sd\_Init(), the Sd\_LocalIpAddrAssignmentChg function

If the parameter State has an undefined value, the Service Discovery module shall

In case development error detection is enabled, the Service Discovery module shall

Sd\_LocalIpAddrAssignmentChg function shall return without further action.

<span id="page-114-0"></span>**8.3.6 Sd\_LocalIpAddrAssignmentChg**

*Service Name* Sd\_LocalIpAddrAssignmentChg

becomes invalid).

not store the requested mode and return.

)

void Sd\_LocalIpAddrAssignmentChg ( SoAd\_SoConIdType SoConId, TcpIp\_IpAddrStateType State

*Reentrancy* Reentrant for different SoConIds. Non Reentrant for the same SoConId.

address assigment has changed.

State state of IP address assignment.

shall raise the development error code SD\_E\_UNINIT and the

additionally raise the development error code SD\_E\_INV\_MODE.

SoConId socket connection index specifying the socket connection where the IP

This function gets called by the SoAd if an IP address assignment related to a socket connection changes (i.e. new address assigned or assigned address

**[SWS\_SD\_00412]**⌈

*[hex]* 0x05

*Sync/Async* Synchronous

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

⌋()

⌋()

⌋()

*(inout)* None

*(out)* None

*Return value* None

*Available via* Sd.h

**[SWS\_SD\_00471]**⌈

**[SWS\_SD\_00472]**⌈

**[SWS\_SD\_00610]** ⌈

*(in)*

116 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

If the parameter SoConId has an invalid value, the Service Discovery module shall not store the requested mode and return. In case development error detection is enabled, the Service Discovery module shall additionally raise the development error

code SD\_E\_INV\_ID.

⌋()

117 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

<span id="page-116-0"></span>**8.3.7 Sd\_SoConModeChg**

*Service Name* Sd\_SoConModeChg

)

SoCon Id

void Sd\_SoConModeChg (

SoAd\_SoConIdType SoConId, SoAd\_SoConModeType Mode

mode change.

Mode new mode

connection gets online

*Reentrancy* Reentrant for different SoConIds. Non reentrant for the same SoConId.

*Description* Notification about a SoAd socket connection state change, e.g. socket

socket connection index specifying the socket connection with the

**[SWS\_SD\_91003]**⌈

*Service ID [hex]* 0x43

*(inout)* None

*Parameters (out)* None

*Return value* None

*Available via* Sd.h

*Parameters (in)*

*Parameters* 

⌋()

*Sync/Async* Synchronous

*Syntax*

118 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

*Reentrancy* Reentrant for different SdServiceGroupS. Non reentrant for the same SdService

<span id="page-117-0"></span>**8.3.8 Sd\_ServiceGroupStart**

*Service Name* Sd\_ServiceGroupStart

)

Group.

void Sd\_ServiceGroupStart (

Sd\_ServiceGroupIdType ServiceGroupId

*Reentrancy* Reentrant for different SdServiceGroupS. Non reentrant for the same SdService

Starts a preconfigured SdServiceGroup. For example, OfferService entries will be sent out after the call of Sd\_ServiceGroupStart() for all ServerServives of a Sd

*(in)* ServiceGroupId Id of SdServiceGroup to be started

ServiceGroup, which are not requested yet.

void Sd\_ServiceGroupStop (

Sd\_ServiceGroupIdType ServiceGroupId

**[SWS\_SD\_91006]**⌈

*[hex]* 0x44

*Sync/Async* Synchronous

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

<span id="page-117-1"></span>⌋()

*(inout)* None

*(out)* None

*Return value* None

*Available via* Sd.h

**[SWS\_SD\_91007]**⌈

*[hex]* 0x45

*Service* 

*Syntax*

*Service ID* 

**8.3.9 Sd\_ServiceGroupStop**

*Name* Sd\_ServiceGroupStop

)

Group.

*Sync/Async* Synchronous

119 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

Contains the length (SduLength) of the received PDU, a pointer to a buffer (SduDataPtr) containing the PDU, and the MetaData related to this

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

⌋()

*(inout)* None

*(out)* None

*Return value* None

*Available via* Sd.h

<span id="page-118-0"></span>**8.4 Call-back notifications**

**8.4.1 Sd\_RxIndication**

*Service Name* Sd\_RxIndication

)

RxPdu

Pdu InfoPtr

**[SWS\_SD\_00129]**⌈

*[hex]* 0x42

*Sync/Async* Synchronous

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*(inout)* None

*(in)*

<span id="page-118-1"></span>This is a list of functions provided for other modules.

void Sd\_RxIndication ( PduIdType RxPduId,

Id ID of the received PDU.

PDU.

const PduInfoType\* PduInfoPtr

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*(in)* ServiceGroupId Id of SdServiceGroup to be stopped

Stops a preconfigured SdServiceGroup. For example, StopOfferService entries will be sent out after the call of Sd\_ServiceGroupStop() for all ServerServices of a Sd

ServiceGroup, which are not requested by another SdServiceGroup.

120 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

void Sd\_MainFunction (

void

)

*Description* Indication of a received PDU from a lower layer communication interface module.

If development error detection is enabled and the Service Discovery module has not been initialized using Sd\_Init(), the Sd\_RxIndication function shall raise the development error code SD\_E\_UNINIT and the Sd\_RxIndication function shall

If RxPduId has an undefined value, the Service Discovery module shall discard the

In case development error detection is enabled, the Service Discovery module shall

The following functions are called directly by Basic Software Scheduler. The following functions shall have no return value and no parameter. All functions shall be non-

If development error detection is enabled: The function shall check parameter PduInfoPtr for being a null pointer. In this case, the function shall raise the development error SD\_E\_PARAM\_POINTER and return without further action.

*Parameters* 

⌋()

⌋()

⌋()

<span id="page-119-0"></span>⌋()

<span id="page-119-1"></span>reentrant.

*Syntax*

*(out)* None

*Return value* None

*Available via* Sd.h

**[SWS\_SD\_00473]**⌈

**[SWS\_SD\_00474]**⌈

**[SWS\_SD\_00475]**⌈

**8.5 Scheduled functions**

**8.5.1 Sd\_MainFunction**

*Service Name* Sd\_MainFunction

*Service ID [hex]* 0x06

*Available via* SchM\_Sd.h

*Description* --

**[SWS\_SD\_00130]**⌈

return without further action.

message and return without further action.

additionally raise the development error code SD\_E\_INV\_ID.

121 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

The Sd\_MainFunction shall update all counters, timers, states and phases and

⌋()

⌋()

**[SWS\_SD\_00131]**⌈

prozess the Rx and Tx data path.

122 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

configured remote address setting.

Addr SoAd.h By this API service the remote address (IP address and port) of the specified socket connection shall be set.

<span id="page-121-0"></span>**8.6 Expected Interfaces**

**8.6.1 Mandatory Interfaces**

the module.

**[SWS\_SD\_00133]**⌈

Dem\_SetEvent-

SoAd\_Disable-

SoAd\_Enable-

SoAd\_GetLocal-

SoAd\_GetPhys-

SoAd\_GetRemote-

SoAd\_GetSoCon-

SoAd\_IfSpecific-RoutingGroup-Transmit

SoAd\_Release-

SoAd\_SetRemote-

⌋()

RemoteAddr SoAd.h

*API Function Header* 

Status Dem.h

SpecificRouting SoAd.h

SpecificRouting SoAd.h

Addr SoAd.h

<span id="page-121-1"></span>In this chapter, all interfaces required from other modules are listed.

*File Description*

This chapter defines all interfaces, which are required to fulfill the core functionality of

can safely ignore the return value.

connection identified by SoConId.

connection identified by SoConId.

Addr SoAd.h Retrieves the physical source address of the EthIf controller used

Addr SoAd.h Retrieves the remote address (IP address and port) actually used

Mode SoAd.h Returns current state of the socket connection specified by SoCon

default router

Id.

SoAd\_IfTransmit SoAd.h Requests transmission of a PDU.

SoAd.h

Called by SW-Cs or BSW modules to report monitor status

Disables routing of a group of PDUs in the SoAd related to the RoutingGroup specified by parameter id only on the socket

Enables routing of a group of PDUs in the SoAd related to the RoutingGroup specified by parameter id only on the socket

by the SoAd socket connection specified by SoConId.

for the SoAd socket connection specified by SoConId

requesting the data from the related upper layer.

Triggers the transmission of all If-TxPDUs identified by the parameter id on the socket connection specified by SoConId after

By this API service the remote address (IP address and port) of the specified socket connection shall be released, i.e. set back to the

Retrieves the local address (IP address and port) actually used for the SoAd socket connection specified by SoConId, the netmask and

information to the Dem. BSW modules calling Dem\_SetEventStatus

Function called by Service Discovery to indicate current state of the

Function called by Service Discovery to indicate current status of the

Function called by Service Discovery to indicate current status of the

Disables routing of a group of PDUs in the SoAd related to the RoutingGroup specified by parameter id. Routing of PDUs can be either forwarding of PDUs from the upper layer to a TCP or UDP socket of the TCP/IP stack specified by a PduRoute or the other way

Enables routing of a group of PDUs in the SoAd related to the RoutingGroup specified by parameter id. Routing of PDUs can be either forwarding of PDUs from the upper layer to a TCP or UDP socket of the TCP/IP stack specified by a PduRoute or the other way

id after requesting the data from the related upper layer.

socket connection specified by SoConId is released.

used for the socket connection specified by SoConId is initiated.

This API service shall either return the socket connection index of the SoAdSocketConnectionGroup where the specified remote address (IP address and port) is set or assign the remote address to an

123 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

<span id="page-122-0"></span>**8.6.2 Optional Interfaces**

functionality of the module.

*API Function Header* 

**[SWS\_SD\_00134]**⌈

BswM\_Sd\_Client-ServiceCurrent-

BswM\_Sd\_Event-HandlerCurrent-

SoAd\_CloseSo-

SoAd\_Disable-

SoAd\_Enable-

SoAd\_GetSoCon-

SoAd\_IfRouting-

SoAd\_OpenSo-

SoAd\_ReleaseIp-

SoAd\_RequestIp-

SoAd\_SetUnique-

RemoteAddr SoAd.h

Routing SoAd.h

Routing SoAd.h

State

State

State

BswM\_Sd\_- ConsumedEvent-GroupCurrent-

This chapter defines all interfaces, which are required to fulfill an optional

Client Service (available/down).

Consumed Eventgroup (available/down).

EventHandler (requested/released).

Con SoAd.h This service closes the socket connection specified by SoConId.

around specified by a SocketRoute.

around specified by a SocketRoute.

Id SoAd.h Returns socket connection index related to the specified TxPduId.

Con SoAd.h This service opens the socket connection specified by SoConId.

AddrAssignment SoAd.h By this API service the local IP address assignment used for the

AddrAssignment SoAd.h By this API service the local IP address assignment which shall be

GroupTransmit SoAd.h Triggers the transmission of all If-TxPDUs identified by the parameter

*File Description*

Det\_ReportError Det.h Service to report development errors.

BswM\_ Sd.h

BswM\_ Sd.h

BswM\_ Sd.h

unused socket connection from the same SoAdSocketConnection

Group.

boolean <SdCapabilityRecordMatchCallout> (

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

7.3.8)

7.3.8)

section 7.3.8)

section 7.3.8)

section 7.3.8)

const Sd\_ConfigOptionStringType\* receivedConfigOptionPtr

pduID ID of the received I-PDU (used to to distinguish between

type Content of the Type field of the received entry (see section

instanceID Content of the Instance ID field of the received entry (see

majorVersion Content of the Major Version field of the received entry (see

minorVersion Content of the Minor Version field of the received entry (see

NULL\_PTR terminated array of pointers to zero-terminated configuration strings received in the incoming entry, i.e. received

NULL\_PTR terminated array of pointers to zero-terminated configuration strings configured in the local SD configuration

SD message (see Figure 6 - Configuration Option)

serviceID Content of the Service ID field of the received entry (see section

different SD instances)

const Sd\_ConfigOptionStringType\* configuredConfigOptionPtr

⌋**() Configurable Interfaces**

**8.6.3.1 Sd\_CapabilityRecordMatchCallout**

*Name* <SdCapabilityRecordMatchCallout>

Array,

Array )

receivedConfig OptionPtrArray

configuredConfig OptionPtrArray

PduIdType pduID, uint8 type,

uint16 serviceID, uint16 instanceID, uint8 majorVersion, uint32 minorVersion,

<span id="page-123-0"></span>**8.6.3**

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*(in)*

*[hex]* 0x10

*Sync/Async* Synchronous

**[SWS\_SD\_91001]**⌈

124 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

(see Figure 6 - Configuration Option)

TRUE: The received configuration options match the configured

FALSE: The received configuration options do not match the

This callout is invoked to determine whether the configuration options contained in a received SD message match the ones configured in the local SD configuration (i.e.,

125 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

*Parameters* 

*Parameters* 

*Description*

⌋()

*(inout)* None

*(out)* None

*Return value* boolean

*Available via* Sd\_Externals.h

The name of the callout functions is given by the

ones.

SdCapabilityRecordMatchCalloutName configuration element.

configured ones.

SdServerCapabilityRecord or SdClientCapabilityRecord).

This callout must be configured in the SdCapabilityRecordMatchCallout container.

126 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

<span id="page-125-0"></span>**9 Sequence diagrams**

<span id="page-125-1"></span>**9.1 CLIENT / SERVER: Sd\_RxIndication**

**Figure 9.1: Sequence CLIENT / SERVER: Sd\_RxIndication**

«module» SoAd

127 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

<span id="page-126-0"></span>**9.2 SERVER: Response Behavior**

opt if entry is in Main Phase and entry is available

buildOfferServiceEntry()

sendTime="now"+delay)

addToSendQueue(dest, entry, options,

addToSendQueue(dest, entry, options,

SdServerTimerRequestResponseMaxDelay)

disassembleIncomingMessage(): entries, options

determineRequestResponseDelay(SdServerTimerRequestResponseMinDelay,

sendTime="now")

addClientToFanOut()

buildSubscribeAckEntry()

removeClientFromFanOut()

opt if eventgroup entry is available

«module» S d

alt over received entries [entry==FindService]

[entry==SubscribeEventgroup]

[entry==StopSubscribeEventgroup]

opt if client is subscribed

**Figure 9.2: Sequence: SERVER: Response Behavior**

[else]

128 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

<span id="page-127-0"></span>**9.3 CLIENT: Response Behavior**

All Subscribe Eventgroup entries to a single client shall be send in a SD

Generator can determine SoConId by SdConsumedEventGroupMulticastActivationRef

message.

«module» SoAd

129 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

«module» S d

loop over received entries [entry==OfferService]

opt Service contains TCP and SoCon not set up yet

updateState()

disassembleIncomingMessage(entries, options)

SoAd\_OpenSoCon(SdClientServiceTcpRef)

SoAd\_EnableSpecificRouting(SdClientServiceActivationRef, TcpSoConId)

SoAd\_SetUniqueRemoteAddr(SdClientServiceTcpRef, IpAddrPtr, TcpSoConId)

SoAd\_EnableSpecificRouting(SdClientServiceActivationRef, TcpSoConId)

SoAd\_SetUniqueRemoteAddr(SdClientServiceUdpRef, IpAddrPtr, UdpSoConId)

determineRequestResponseDelay(SdServerTimerRequestResponseMinDelay,

addToSendQueue(dest, entry, options, sendTime="Now"+delay)

opt Service contains UDP and SoCon not set up yet

loop over all active Eventgroups of this service instance

opt Service contains Multicast and SoCon not set up yet

cleanUpSoCons()

()

updateStateOfServiceAndRelatedEventgroups()

DisableRoutingForServiceAndEventgroups

SdServerTimerRequestResponseMaxDelay)

buildSubscribeEventgroupEntry()

DEM\_reportError()

SoAd\_EnableSpecificRouting(SdConsumedEventGroupMulticastActivationRef, SoConId)

SoAd\_RequestIpAddrAssignment(SoConId)

[entry==StopOfferService]

[entry==SubscribeEventgroupAck]

[entry==SubscribeEventgroupNack]

[else]

130 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

All options and entries used are filled out with static parameters only; thus, they can be stored in rom.

SoAd\_GetLocalAddr(Std\_ReturnType, SoAd\_SoConIdType, TcpIp\_SockAddrType\*\*, uint8\*\*, TcpIp\_SockAddrType\*\*)

SoAd\_GetLocalAddr(Std\_ReturnType, SoAd\_SoConIdType, TcpIp\_SockAddrType\*\*, uint8\*\*, TcpIp\_SockAddrType\*\*)

<span id="page-129-0"></span>**Figure 9.3: Sequence CLIENT: Response Behavior**

**9.4 SERVER: buildOfferServiceEntry**

buildEndpointOptionUdp(LocalAddrPtr)

buildEndpointOptionTcp(LocalAddrPtr)

«module» S d

opt SdServerServiceUdpRef exists

opt SdServerServiceTcpRef exists

opt SdServerCapability and/or SdInstanceHostname exists

buildOfferServiceEntry()

**Figure 9.4: Sequence SERVER: buildOfferServiceEntry**

buildConfigurationOption()

AUTOSAR CP R19-11

«module» SoAd

UdpSoConId is determined by choosing the

SdClientServiceUdpRef that fits the Endpoint

TcpSoConId is determined by choosing the SoConId from SoConGroup SdClientServiceTcpRef

that fits the Endpoint

SoConId from SoConGroup

«module» SoAd

131 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

<span id="page-130-0"></span>**9.5 CLIENT: buildSubscribeEventgroupEntry**

SoAd\_GetLocalAddr(UdpSoConId)

SoAd\_EnableSpecificRouting(SdConsumedEventGroupUdpActivationRef, UdpSoConId)

SoAd\_GetLocalAddr(TcpSoConId)

SoAd\_EnableSpecificRouting(SdConsumedEventGroupTcpActivationRef, TcpSoConId)

buildEndpointOptionUdp(LocalAddrPtr)

buildEndpointOptionTcp(LocalAddrPtr)

«module» S d

opt Routing not active

opt Routing not active

opt SdConsumedEventGroupUdpActivationRef exists

opt SdConsumedEventGroupTcpActivationRef exists

opt SdClientCapability and/or SdInstanceHostname exists

buildConfigurationOption()

buildSubscribeEventgroupEntry()

**Figure 9.5: Sequence CLIENT: buildSubscribeEventgroupEntry**

Generate SoConId from SdEventTriggeringRef and/or SdEventActivationRef of SdEventHandlerMulticast

132 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

<span id="page-131-0"></span>**9.6 SERVER: buildSubscribeEventgroupAckEntry**

SoAd\_GetRemoteAddr(return, SoConId, IpAddrPtr)

**Figure 9.6: Sequence CLIENT: buildSubscribeEventgroupAckEntry**

«module» SoAd

«module» S d

opt SdEventHandlerMulticast exists

opt SdServerCapabilityRecord exists

buildMulticastOption()

buildConfigurationOption()

buildSubscribeEventgroupAckEntry()

entries and options are taken from send queue based on destination and sendTime

unicastAddress from SoAd\_GetRemoteAddr in

multicastSoConId generated based on SdInstanceMulticastRxPdu

Sd\_RxIndication

«module» SoAd

133 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

<span id="page-132-0"></span>**9.7 CLIENT / SERVER: TransmitSdMessage**

SoAd\_SetRemoteAddr(unicastAddress)

combineEntriesAndOptionsToSdMessage(entries, options)

SoAd\_SetRemoteAddr(destination)

SoAd\_IfTransmit(Std\_ReturnType, PduIdType, const PduInfoType\*)

**Figure 9.7: Sequence CLIENT / SERVER: TransmitSdMessage**

SoAd\_GetLocalAddr(multicastSoConId): destination

«module» S d

alt

[unicast entries]

[multicast entries]

«module» SoAd

134 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

<span id="page-133-0"></span>**9.8 SERVER: AddClientToFanOut**

«module» BswM

SWC (Server)

opt [numOfSubs==0]

RTE ModeSwitch

«module» S d

loop Find SoConId in SoCons

alt if SoCon not found [TCP]

[UDP]

alt

BswM\_Sd\_EventHandlerCurrentState( )

**Figure 9.8: Sequence SERVER: AddClientToFanOut**

opt if no SoConId is known for client and eventgroup (first for TCP, then for UDP)

SoAd\_GetRemoteAddr(Std\_ReturnType, SoAd\_SoConIdType, TcpIp\_SockAddrType\*)

SoAd\_SetUniqueRemoteAddr( )

checkIfAddrMatches()

numOfSubs++()

addToSendQueue() buildSubscribeNackEntry()

exit()

SD\_EVENTGROUP\_REQUESTED\_AND\_AVAILABLE

rememberSoConId()

[MulticastThreshhold==0 || numOfSubs<MulticastThreshhold]

loop over all subscribed clients (new client needs only Activate)

SoAd\_EnableSpecificRouting(SdEventHandlerMulticast->SdEventActivationRef, SdEventHandlerMulticast->SdMulticastEventSoConRef)

SoAd\_EnableSpecificRouting(SdEventHandlerUdp->SdEventActivationRef, SoConId)

SoAd\_IfSpecificRoutingGroupTransmit(SdEventHandlerTcp->SdEventTriggeringRef, TcpSoConId)

SoAd\_EnableSpecificRouting(SdEventHandlerTcp->SdEventActivationRef, TcpSoConId)

SoAd\_DisableSpecificRouting(SdEventHandlerUdp-->SdEventActivationRef, SoConId)

SoAd\_IfSpecificRoutingGroupTransmit(SdEventHandlerUdp->SdEventTriggeringRef, UdpSoConId)

[numOfSubs==MulticastThreshhold]

AUTOSAR CP R19-11

SoCon list generated based on SdEventActivationRef and/or SdEventTriggeringRef

SoConIds for all relevant SoCons must be determined

135 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

<span id="page-134-0"></span>**9.9 SERVER: Start**

Server == DOWN

RTE Mode Request

Server == AVAILABLE

SWC (Server) «module»

"Available"()

BswM

Don't answer "Find entry" for this service instance in Initial Wait Phase

Timings for Repetition Phase: SdServerServiceTimerRef -> SdServerTimer: - SdServerTimerInitialOfferRepetitionBaseDelay - SdServerTimerInitialOfferRepetitionMax

Timings for Main Phase "Send cyclic Offers": SdServerServiceTimerRef -> SdServerTimer: - SdServerTimerOfferCyclicDelay

<span id="page-134-1"></span>**9.10CLIENT: Start**

**Figure 9.9: Sequence Sconfiguration variantsERVER: Start**

«module» S d

SD\_SERVER\_SERVICE\_DOWN

seq DOWN

Sd\_ServerServiceSetState(SdServerServiceHandleId, SD\_SERVER\_SERVICE\_AVAILABLE)

opt Activate Routing Groups

SD\_SERVER\_SERVICE\_AVAILABLE

opt SdServerTimerInitialOfferRepetitionMax > 0 seq Repetition Phase

loop Send cyclic Offer Messages

loop e.g. 30ms, 60ms, 120ms

critical : Send combined with other entries and options

addToSendQueue(dest, entry, options, sendTime)

initialWaitTimerExpired()

buildOfferServiceEntry()

buildOfferServiceEntryAndOptions()

critical : Send combined with other entries and options

addToSendQueue(dest, entry, options, sendTime)

buildOptionsAndEntries()

addToSendQueue(dest, entry, options, sendTime)

seq Initial Wait Phase

seq Main Phase

opt LocalIPAddrAssignment==TCPIP\_IPADDR\_STATE\_ASSIGNED

startTimer(initialWait)

SoAd\_OpenSoCon(SoConId)

SdServerTimerInitialOfferDelayMax)

SoAd\_EnableRouting(SdServerServiceActivationRef)

calculateInitialWaitTimer(SdServerTimerInitialOfferDelayMin,

update State()

check HandleID() AUTOSAR CP R19-11

«module» SoAd

136 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

**Figure 9.10: Sequence CLIENT: Start**

137 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

<span id="page-136-0"></span>**10 Containers and configuration parameters**

meanings of the parameters describe Chapters [7](#page-14-0) and Chapter [8.](#page-101-0)

**10.2Containers and configuration parameters**

*Module Description* Configuration of the Service Discovery module.

*Container Name Multiplicity Scope / Dependency* 

The Service Discovery module shall support tool based configuration.

**[SWS\_SD\_00135]**⌈

**[SWS\_SD\_00136]**⌈

<span id="page-136-2"></span>SWS\_BSWGeneral.

system configuration time.

**10.1How to read this chapter**

*SWS Item* **ECUC\_SD\_00001 :** 

*Module Name Sd*

*Post-Build Variant Support* true

*Included Containers* 

⌋()

<span id="page-136-1"></span>⌋()

<span id="page-136-3"></span>specific.

**10.2.1 Sd**

The following chapters summarize all configuration parameters. The detailed

The configuration tool shall check the consistency of the configuration parameters at

For details refer to the chapter 10.1 "Introduction to configuration specification" in

The configuration parameters as defined in this chapter are used to create a data model for an AUTOSAR tool chain. The realization in the code is implementation

*Supported Config Variants* VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

SdConfig 1 This container contains the configuration parameters and sub

SdGeneral 1 This container lists the general configuration parameters for

the Service Discovery module.

containers of the AUTOSAR Service Discovery module.

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

138 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

SdGeneral: EcucParamConfContainerDef

> SdClientService: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

SdRxPduId: EcucIntegerParamDef min = 0 max = 65535

SdRxPduRef: EcucReferenceDef +destination

+destination

+destination

SdRxPduId: EcucIntegerParamDef min = 0 max = 65535 SdRxPduRef: EcucReferenceDef

SdTxPduRef: EcucReferenceDef

EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

SdInstanceLocalAdressCheckLength: EcucIntegerParamDef

> min = 0 max = 128 lowerMultiplicity = 0 upperMultiplicity = 1

+reference

+reference

+reference

SD\_E\_MALFORMED\_MSG: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true SD\_E\_OUT\_OF\_RES: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

SD\_E\_SUBSCR\_NACK\_RECV: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

SdServerService: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

SdInstanceUnicastRxPdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

SdInstanceMulticastRxPdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

SdInstanceTxPdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

SdServiceGroup: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+container

SdInstanceHostname: EcucStringParamDef lowerMultiplicity = 0 upperMultiplicity = 1

SdInstanceDemEventParameterRefs: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

upperMultiplicity = \* SdClientTimer:

+subContainer

+subContainer

+parameter

+reference

+parameter

+reference

+reference

+parameter

SdServerTimer: EcucParamConfContainerDef lowerMultiplicity = 0

+subContainer

+parameter

+subContainer

+subContainer

+subContainer

+subContainer

+subContainer

+subContainer

Sd: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

SdConfig: EcucParamConfContainerDef

SdInstance: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

+container

AUTOSAR CP R19-11

DemEventParameter: EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 1

DemEventId: EcucIntegerParamDef max = 65535 min = 1

symbolicNameValue = true

+parameter

+destination

+destination

+destination

139 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

address shall be updated accordingly. If

*Description* If SdSetRemAddrOfClientRxMulticastSoCon is set to TRUE, the Service

Discovery module shall choose an multicast socket connection which match to the received Endpoint option of the corresponding OfferService. If no particular socket connection exist, then an unused socket connection with its remote address set to wildcard shall be used and the remote

SdSetRemAddrOfClientRxMulticastSoCon is set to FALSE, the Service Discovery shall choose an unused socket connection with its remote address set to wildcard and skip to update the remote address, i.e. the

*Description* This container lists the general configuration parameters for the Service

*Description* Switches the development error detection and notification on or off.

 true: detection and notification is enabled. false: detection and notification is disabled.

Discovery module.

*Value Configuration Class Pre-compile time* X All Variants

Sd main function.

*Value Configuration Class Pre-compile time* X All Variants

*Name* SdSetRemAddrOfClientRxMulticastSoCon

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* This parameter defines the cycle time in seconds of the periodic calling of

<span id="page-138-0"></span>**10.2.2 SdGeneral**

*SWS Item* **ECUC\_SD\_00002 :** 

*SWS Item* **ECUC\_SD\_00006 :**  *Name* SdDevErrorDetect

*Type* EcucBooleanParamDef

*Container Name* SdGeneral

*Parent Container* SdGeneral

*Parent Container* Sd

*Configuration Parameters* 

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* SdGeneral

*Range* ]0 .. INF[

*Scope / Dependency* scope: local

*Parent Container* SdGeneral

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*SWS Item* **ECUC\_SD\_00008 :**  *Name* SdMainFunctionCycleTime

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_SD\_00139 :** 

140 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

wildcard for the remote address is kept.

group.

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* Switch to enable or disable the retry functionality to subscribe to

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

then all affected Socket Connections shall set

Eventgroups of ServerServices with TTL set to 0xFFFFFF.

*Type* EcucBooleanParamDef

*Multiplicity* 1

*Default value* true *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Parent Container* SdGeneral

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_SD\_00007 :**  *Name* SdVersionInfoApi *Parent Container* SdGeneral

*Type* EcucBooleanParamDef

*Multiplicity* 1

*Multiplicity* 1

*No Included Containers* 

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Default value* false *Post-Build Variant Value* false

*SWS Item* **ECUC\_SD\_00131 :** 

*Type* EcucBooleanParamDef

*Name* SdSubscribeEventgroupRetryEnable

*Value Configuration Class Pre-compile time* X All Variants

*Description* Enables and disables the version info API.

*Value Configuration Class Pre-compile time* X All Variants

Note: setting SdSetRemAddrOfClientRxMulticastSoCon to FALSE supports the re-use of a multicast socket connection for multiple ClientServices which are located on the same ECU and subscribed to ServerServices which are located on differen ECUs. The configuration of the ECU where the ClientServices are located, could be simplified by only configuring one socket connection within the multicast socket connection

dependency: If SdSetRemAddrOfClientRxMulticastSoCon is set to FALSE,

SoAdSocketMsgAcceptanceFilterEnabled to FALSE. Please note, a socket connection with SoAdSocketMsgAcceptanceFilterEnabled set to FALSE, accept all received events without checking the remote source address.

SdDevErrorDetect: EcucBooleanParamDef defaultValue = false

SdVersionInfoApi: EcucBooleanParamDef defaultValue = false

SdMainFunctionCycleTime: EcucFloatParamDef

SdSubscribeEventgroupRetryEnable: EcucBooleanParamDef

SdSetRemAddrOfClientRxMulticastSoCon: EcucBooleanParamDef

Callout that is invoked by the Sd implementation to determine whether the configuration options contained in the entries of a received SD message match the capability record elements configured in SdServerCapabilityRecord

defaultValue = true

*Description* This container contains the configuration parameters and sub containers of the AUTOSAR Service Discovery module.

or SdClientCapabilityRecord.

ServerServices, respectively.

SD configuration for a certain link.

defaultValue = false

min = 0 max = INF

+parameter

+parameter

+parameter

+parameter

+parameter

141 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

SdInstance 0..\* This container represents an instance of the SD; i.e. the

SdServiceGroup 0..\* This container represents a group of ClientServices and

SdGeneral: EcucParamConfContainerDef

<span id="page-140-0"></span>**10.2.3 SdConfig**

*SWS Item* **ECUC\_SD\_00003 :** 

*Container Name Multiplicity Scope / Dependency* 

*Container Name* SdConfig

*Parent Container* Sd

SdCapabilityRecordMatchCallou

<sup>t</sup>0..\*

*Configuration Parameters* 

*Included Containers* 

Callout that is invoked by the Sd implementation to determine whether the configuration options contained in the entries of a received SD message

match the capability record elements configured in SdServerCapabilityRecord or SdClientCapabilityRecord.

*Description* Function name (i.e., C-identifier) of the SdCapabilityRecordMatchCallout.

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

142 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

*Description* This container represents an instance of the SD; i.e. the SD configuration

for a certain link.

*Description* Configuration parameter to specify the Hostname.

<span id="page-141-0"></span>**10.2.4 SdCapabilityRecordMatchCallout**

*SWS Item* **ECUC\_SD\_00124 :** 

*SWS Item* **ECUC\_SD\_00125 :** 

*Type* EcucFunctionNameDef

*Parent Container* SdConfig

*Multiplicity* false

*Configuration Parameters* 

*Multiplicity* 1

*Default value* - *maxLength* - *minLength* - *regularExpression* --

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_SD\_00084 :** 

*SWS Item* **ECUC\_SD\_00012 :**  *Name* SdInstanceHostname

*Container Name* SdInstance *Parent Container* SdConfig

*Parent Container* SdInstance

*Multiplicity Configuration* 

*No Included Containers*

<span id="page-141-1"></span>**10.2.5 SdInstance**

*Configuration Parameters* 

*Post-Build Variant* 

*Class* 

*Description* 

*Post-Build Variant* 

*Container Name* SdCapabilityRecordMatchCallout

*Name* SdCapabilityRecordMatchCalloutName *Parent Container* SdCapabilityRecordMatchCallout

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

to determine, if a remote address is acceptable to be used.

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

the security checks use the configured netmask instead.

This shall support IPv4 (0..32) and IPv6 (0..128). If this item is not present,

"0" meaning not to check at all. For example "8" means that the first 8 bits of a remote address must be equal to the local address to be considered

Discovery module for Client Services.

Container for the references to DemEventParameter elements which shall be invoked using the API Dem\_SetEventStatus in case the corresponding error occurs. The EventId is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container

and can be extended by vendor-specific error

*Description* This item describes on how many bits of the addresses shall be compared

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

0..1

SdInstanceMulticastRxPdu 1 This container specifies the received PDU.

143 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

references.

SdClientService 0..\* This container specifies all parameters used by Client services. SdClientTimer 0..\* This container specifies all timers used by the Service

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* --

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Parent Container* SdInstance

*Multiplicity* 0..1

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: ECU

SdInstanceDemEventParameterRef

*Post-Build Variant* 

*Included Containers* 

*Class* 

s

*Range* 0 .. 128 *Default value* --

*SWS Item* **ECUC\_SD\_00128 :** 

*Type* EcucIntegerParamDef

*Name* SdInstanceLocalAdressCheckLength

acceptable.

*Container Name Multiplicity Scope / Dependency* 

*Post-Build Variant* 

*Class* 

*Type* EcucStringParamDef

144 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

*Description* This container specifies all timers used by the Service Discovery module

SdInstanceTxPdu 1 This container specifies the transmitted PDU. SdInstanceUnicastRxPdu 1 This container specifies the received PDU.

<span id="page-143-0"></span>**10.2.6 SdServiceGroup**

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_SD\_00134 :**  *Container Name* SdServiceGroup

*SWS Item* **ECUC\_SD\_00135 :**  *Name* SdServiceGroupHandleId

*Parent Container* SdServiceGroup

*Parent Container* SdConfig

*Multiplicity* true

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

<span id="page-143-1"></span>*No Included Containers* 

**10.2.7 SdClientTimer**

*Configuration Parameters* 

*Range* 0 .. 65535

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_SD\_00043 :**  *Container Name* SdClientTimer *Parent Container* SdInstance

*SWS Item* **ECUC\_SD\_00063 :** 

*Parent Container* SdClientTimer

*Name* SdClientTimerInitialFindDelayMax

SdServerService 0..\* This container specifies all parameters used by Server services. SdServerTimer 0..\* This container specifies all timers used by the Service

*Description* Contains the configuration parameters of the AUTOSAR SD module's

*Description* The numerical value used as the ID of this SdServiceGroup. The

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Link time* -- *Post-build time* --

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

SdServiceHandleId is required by the API calls to start and stop

SdServiceGroupS.

SdServiceGroupS.

*Value Configuration Class Pre-compile time* X All Variants

for Client Services.

Discovery module for Server Services.

145 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Max value in [s] to delay randomly the transmission of a find message. This parameter is mandatory for ClientService.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* The base delay in [s] for find repetitions. Successive finds have an

...). This parameter is mandatory for ClientService.

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Name* SdClientTimerInitialFindRepetitionsBaseDelay

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

exponential back off delay (1x base delay, 2x base delay, 4x base delay,

*Description* Min value in [s] to delay randomly the transmission of a find message. This parameter is mandatory for ClientService.

*Multiplicity* 0..1

*Default value* --

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*Range* [0 .. INF]

*Scope / Dependency* scope: ECU

*Parent Container* SdClientTimer

*Multiplicity* 0..1

*Default value* --

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*Range* [0 .. INF]

*Scope / Dependency* scope: ECU

*Parent Container* SdClientTimer

*Multiplicity* 0..1

*Default value* --

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*Range* [0 .. INF]

*SWS Item* **ECUC\_SD\_00047 :** 

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_SD\_00044 :** 

*Type* EcucFloatParamDef

*Name* SdClientTimerInitialFindDelayMin

*Type* EcucFloatParamDef

146 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

*Description* Minimum allowable response delay to the find message in seconds. This

parameter is mandatory for ConsumedEventGroups.

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Scope / Dependency* scope: ECU

*Parent Container* SdClientTimer

*Multiplicity* 0..1

*Post-Build Variant* 

*Class* 

*Range* 0 .. 10 *Default value* --

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: ECU

*Parent Container* SdClientTimer

*Multiplicity* 0..1

*Default value* --

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*Range* [0 .. INF]

*Scope / Dependency* scope: ECU

*Parent Container* SdClientTimer

*Multiplicity* 0..1

*Default value* --

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*Range* [0 .. INF]

*SWS Item* **ECUC\_SD\_00064 :** 

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_SD\_00036 :** 

*Type* EcucFloatParamDef

*Name* SdClientTimerRequestResponseMaxDelay

*Name* SdClientTimerRequestResponseMinDelay

*SWS Item* **ECUC\_SD\_00046 :** 

*Type* EcucIntegerParamDef

*Name* SdClientTimerInitialFindRepetitionsMax

*Description* Configuration for the maximum number of find repetitions. This parameter

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

seconds. This parameter is mandatory for ConsumedEventGroups.

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

is mandatory for ClientService.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Maximum allowable response delay to entries received by multicast in

*Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

retriggered, if no SubscribeEventGroupAck or SubscribeEventGroupNack

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

SdSubscribeEventgroupRetryEnable is set to TRUE and

dependency: SdSubscribeEventgroupRetryDelay is only applicable if

SubscribeEventGroupNack. 0x0=no retry, 0xFF=retry forever (as long as

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Time in seconds when a subscription to an event group shall be

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

the event group is requested)

SdSubscribeEventgroupRetryMax > 0.

*Description* Maximum count of retry a subscription, if a subscription to an event group

is not acknowledged by SubscribeEventGroupAck or

*Description* Time to live for find and subscribe messages.

*Scope / Dependency* scope: ECU

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*SWS Item* **ECUC\_SD\_00075 :**  *Name* SdClientTimerTTL *Parent Container* SdClientTimer

*Type* EcucIntegerParamDef

*Range* 1 .. 16777215

*Scope / Dependency* scope: ECU

*Parent Container* SdClientTimer

*Range* [0.001 .. 50]

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_SD\_00132 :** 

*Type* EcucIntegerParamDef

*Parent Container* SdClientTimer

*Multiplicity* 0..1

*Range* 0 .. 255 *Default value* 0 *Post-Build Variant* true

*Name* SdSubscribeEventgroupRetryMax

*Multiplicity* 0..1

*Default value* 0.01

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_SD\_00133 :** 

*Type* EcucFloatParamDef

*Name* SdSubscribeEventgroupRetryDelay

was received.

147 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

EcucFloatParamDef

SdClientTimerInitialFindRepetitionsMax: EcucIntegerParamDef

SdClientTimerRequestResponseMinDelay: EcucFloatParamDef

min = 0 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 10 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = INF lowerMultiplicity = 0

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

SdSubscribeEventgroupRetryEnable is set to TRUE

dependency: SdSubscribeEventgroupRetryMax is only applicable if

upperMultiplicity = 1 SdClientTimerInitialFindDelayMax:

+parameter

+parameter

+parameter

upperMultiplicity = 1 SdClientTimerRequestResponseMaxDelay:

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

SdClientTimerInitialFindDelayMin: EcucFloatParamDef

SdClientTimerInitialFindRepetitionsBaseDelay: EcucFloatParamDef

SdClientTimerTTL: EcucIntegerParamDef

EcucFloatParamDef

min = 0 lowerMultiplicity = 0

min = 0 max = INF lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

min = 1 max = 16777215

148 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

SdSubscribeEventgroupRetryMax: EcucIntegerParamDef

SdSubscribeEventgroupRetryDelay: EcucFloatParamDef

min = 0 max = 255 defaultValue = 0 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = INF lowerMultiplicity = 0 upperMultiplicity = 1

min = 0.001 max = 50.0 defaultValue = 0.010 lowerMultiplicity = 0 upperMultiplicity = 1

*Multiplicity* 

*Class* 

*Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*No Included Containers* 

SdClientTimer: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

149 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

...). This parameter is mandatory for ServerService.

*Description* The base delay in [s] for offer repetitions. Successive offers have an

<span id="page-148-0"></span>**10.2.8 SdServerTimer**

*Configuration Parameters* 

*Multiplicity* 0..1

*Default value* --

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*Range* [0 .. INF]

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_SD\_00038 :** 

*Type* EcucFloatParamDef

*Parent Container* SdServerTimer

*Multiplicity* 0..1

*Default value* --

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*Range* [0 .. INF]

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_SD\_00041 :** 

*Parent Container* SdServerTimer

*Multiplicity* 0..1

*Name* SdServerTimerInitialOfferDelayMin

*SWS Item* **ECUC\_SD\_00035 :**  *Container Name* SdServerTimer *Parent Container* SdInstance

*SWS Item* **ECUC\_SD\_00039 :** 

*Type* EcucFloatParamDef

*Parent Container* SdServerTimer

*Name* SdServerTimerInitialOfferDelayMax

*Description* This container specifies all timers used by the Service Discovery module

*Description* Max value in [s] to delay randomly the first offer. This parameter is

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

exponential back off delay (1x base delay, 2x base delay, 4x base delay,

mandatory for ServerService.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Min value in [s] to delay randomly the first offer. This parameter is mandatory for ServerService.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Name* SdServerTimerInitialOfferRepetitionBaseDelay

for Server Services.

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Configure the maximum amount of offer repetition. This parameter is

mandatory for ServerService.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Interval between cyclic offers in the main phase. This parameter is

mandatory for ServerService.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Name* SdServerTimerRequestResponseMaxDelay

150 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

*Type* EcucFloatParamDef

*Range* [0 .. INF]

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_SD\_00040 :** 

*Type* EcucIntegerParamDef

*Parent Container* SdServerTimer

*Multiplicity* 0..1

*Post-Build Variant* 

*Class* 

*Range* 0 .. 10 *Default value* --

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_SD\_00076 :** 

*Type* EcucFloatParamDef

*Parent Container* SdServerTimer

*Multiplicity* 0..1

*Default value* --

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*Range* [0 .. INF]

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_SD\_00114 :** 

*Name* SdServerTimerOfferCyclicDelay

*Name* SdServerTimerInitialOfferRepetitionsMax

*Default value* --

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

151 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

*Parent Container* SdServerTimer

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_SD\_00115 :** 

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_SD\_00037 :**  *Name* SdServerTimerTTL *Parent Container* SdServerTimer

*Type* EcucIntegerParamDef

*Range* 1 .. 16777215

*Scope / Dependency* scope: ECU

*Description* Time to live for offer service.

*Parent Container* SdServerTimer

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*No Included Containers* 

*Range* [0 .. INF]

*Scope / Dependency* scope: ECU

*Range* [0 .. INF]

*Scope / Dependency* scope: ECU

seconds.

*Name* SdServerTimerRequestResponseMinDelay

seconds.

*Description* Maximum allowable response delay to entries received by multicast in

*Description* Minimum allowable response delay to entries received by multicast in

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

152 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

*Description* Reference to the "global" Pdu structure to allow harmonization of handle

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

SdServerTimerRequestResponseMinDelay: EcucFloatParamDef

SdServerTimerOfferCyclicDelay: EcucFloatParamDef

SdServerTimerInitialOfferDelayMin: EcucFloatParamDef

SdServerTimerInitialOfferRepetitionBaseDelay: EcucFloatParamDef

min = 0 max = INF lowerMultiplicity = 1 upperMultiplicity = 1

*Description* This container specifies the transmitted PDU.

IDs in the COM-Stack.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

min = 0 max = INF lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 lowerMultiplicity = 0

+parameter

+parameter

+parameter

+parameter

*SWS Item* **ECUC\_SD\_00030 :**  *Container Name* SdInstanceTxPdu

*SWS Item* **ECUC\_SD\_00109 :** 

*Type* Reference to [ Pdu ]

*Parent Container* SdInstance

*Name* SdTxPduRef *Parent Container* SdInstanceTxPdu

<span id="page-151-0"></span>**10.2.9 SdInstanceTxPdu**

*Configuration Parameters* 

*Multiplicity* 1

*No Included Containers* 

*Post-Build Variant Value* true

*Scope / Dependency* scope: local

min = 0 max = INF lowerMultiplicity = 0 upperMultiplicity = 1

SdServerTimer: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

AUTOSAR CP R19-11

EcucFloatParamDef

SdServerTimerInitialOfferRepetitionsMax: EcucIntegerParamDef

SdServerTimerTTL: EcucIntegerParamDef

SdServerTimerRequestResponseMaxDelay: EcucFloatParamDef

min = 1 max = 16777215

min = 0 max = INF lowerMultiplicity = 1 upperMultiplicity = 1

min = 0 max = 10 lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 lowerMultiplicity = 0 upperMultiplicity = 1

upperMultiplicity = 1 SdServerTimerInitialOfferDelayMax:

+parameter

+parameter

+parameter

+parameter

153 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

<span id="page-152-0"></span>**10.2.10 SdInstanceMulticastRxPdu**

*SWS Item* **ECUC\_SD\_00081 :** 

*SWS Item* **ECUC\_SD\_00028 :** 

*Type* EcucIntegerParamDef

*Parent Container* SdInstance

*Name* SdRxPduId

*Range* 0 .. 65535

*Scope / Dependency* scope: ECU

*Name* SdRxPduRef

*SWS Item* **ECUC\_SD\_00029 :** 

*Type* Reference to [ Pdu ]

*Parent Container* SdInstanceMulticastRxPdu

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*No Included Containers* 

*Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Container Name* SdInstanceMulticastRxPdu

*Parent Container* SdInstanceMulticastRxPdu

*Description* This container specifies the received PDU.

*Description* ID of the PDU that will be received via the API Sd\_SoAdIfRxIndication().

*Description* Reference to the "global" Pdu structure to allow harmonization of handle

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

IDs in the COM-Stack.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

154 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

<span id="page-153-0"></span>**10.2.11 SdInstanceUnicastRxPdu**

*SWS Item* **ECUC\_SD\_00027 :**  *Container Name* SdInstanceUnicastRxPdu

*SWS Item* **ECUC\_SD\_00082 :** 

*Parent Container* SdInstanceUnicastRxPdu

*Type* EcucIntegerParamDef

*Description* This container specifies the received PDU.

*Description* ID of the PDU that will be received via the API Sd\_SoAdIfRxIndication().

*Description* Reference to the "global" Pdu structure to allow harmonization of handle

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

IDs in the COM-Stack.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Parent Container* SdInstance

*Name* SdRxPduId

*Range* 0 .. 65535

*Scope / Dependency* scope: ECU

*Name* SdRxPduRef

*SWS Item* **ECUC\_SD\_00083 :** 

*Type* Reference to [ Pdu ]

*Parent Container* SdInstanceUnicastRxPdu

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*No Included Containers* 

*Post-Build Variant Value* true

*Scope / Dependency* scope: local

155 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

<span id="page-154-0"></span>**10.2.12 SdServerService**

*Configuration Parameters* 

*Multiplicity* 1

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*Range* 0 .. 65534

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_SD\_00011 :**  *Name* SdServerServiceInstanceId

*Parent Container* SdServerService

*SWS Item* **ECUC\_SD\_00009 :**  *Name* SdServerServiceId *Parent Container* SdServerService

*Type* EcucIntegerParamDef

*Default value* false *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_SD\_00110 :**  *Name* SdServerServiceHandleId

*Parent Container* SdServerService

*SWS Item* **ECUC\_SD\_00004 :**  *Container Name* SdServerService *Parent Container* SdInstance

*SWS Item* **ECUC\_SD\_00138 :** 

*Type* EcucBooleanParamDef

*Parent Container* SdServerService

*Name* SdServerServiceAutoAvailable

*Description* This container specifies all parameters used by Server services.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* If existing and set to true, this Service will be set to "Available" on start.

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

the SdServerService is NOT referencing a SdServiceGroup

*Description* The HandleId by which the BswM can identify this Server Service Instance.

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Link time* -- *Post-build time* --

*Description* Id to identify the service. This is unique for the service interface.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X All Variants

dependency: SdServerServiceAutoAvailable could only be set to true, if

*Description* Configuration parameter to specify Instance Id of the Service implemented

*Description* Defines the value to be used for load balancing priority in the service offer.

*Description* Defines the value to be used for load balancing weight in the service offer. Higher value means higher probability to be chosen.

Lower value means higher priority.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Major version number of the Service as used in SD Entries.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

by the Server Service.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Range* 0 .. 254 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_SD\_00068 :** 

*Type* EcucIntegerParamDef

*Parent Container* SdServerService

*Name* SdServerServiceMajorVersion

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_SD\_00130 :** 

*Type* EcucIntegerParamDef

*Parent Container* SdServerService

*Range* 0 .. 65534

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_SD\_00129 :** 

*Type* EcucIntegerParamDef

*Parent Container* SdServerService

*Name* SdServerServiceLoadBalancingPriority

*Name* SdServerServiceLoadBalancingWeight

*Type* EcucIntegerParamDef

156 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

157 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

*SWS Item* **ECUC\_SD\_00069 :** 

*Type* EcucIntegerParamDef *Range* 0 .. 4294967294

*Parent Container* SdServerService

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 0..1

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_SD\_00086 :**  *Name* SdServerServiceTimerRef

*Parent Container* SdServerService

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_SD\_00088 :**  *Name* SdServerServiceTcpRef

*Parent Container* SdServerService

*Post-Build Variant* 

*Class* 

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_SD\_00126 :** 

*Parent Container* SdServerService

*Name* SdServerCapabilityRecordMatchCalloutRef

*Type* Reference to [ SdCapabilityRecordMatchCallout ]

*Name* SdServerServiceMinorVersion

*Description* Minor version number of the Service as used e.g. in Offer Service entries.

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

SdCapabilityRecordMatchCallout is invoked to determine whether the configuration options contained in the entries of a received SD message match the server's configured SdServerCapabilityRecord elements.

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

This is used to access the local IP address and port for building the

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Reference to a SdCapabilityRecordMatchCallout, The referenced

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Reference to SoAdSocketConnectionGroup used for methods.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Type* Reference to [ SoAdSocketConnectionGroup ]

endpoint option for offers of this service.

158 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

required for this service)

SdEventHandler 0..\* Container Element for representing an EventGroup as part of the Service Instance. SdProvidedMethods 0..1 Container element for representing the needed elements of the

*Description* The reference of the SdServerTimer container for this service.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Reference to SoAdSocketConnectionGroup used for methods.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Reference to the SdServiceGroupS this SdServerService belongs to.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Type* Reference to [ SoAdSocketConnectionGroup ]

endpoint option for offers of this service.

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

This is used to access the local IP address and port for building the

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

data path for the methods provided by the service.

The following use cases are supported:

Sd uses capability records to store arbitrary name/value pairs conveying additional information about the named service.

1) Key present, with no value (e.g. "passreq" -- password

*Multiplicity* 1

*Post-Build Variant Value* true

*Multiplicity* 0..1

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: ECU

*Multiplicity* 0..\*

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

SdServerCapabilityRecord 0..\*

*Post-Build Variant* 

*Included Containers* 

*Class* 

*SWS Item* **ECUC\_SD\_00136 :**  *Name* SdServiceGroupRef *Parent Container* SdServerService

*Type* Reference to [ SdServiceGroup ]

*Container Name Multiplicity Scope / Dependency* 

*Post-Build Variant* 

*Class* 

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_SD\_00089 :**  *Name* SdServerServiceUdpRef

*Parent Container* SdServerService

*Type* Reference to [ SdServerTimer ]

SdServiceGroup: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

+destination

SoAdRoutingGroup: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

SoAdRoutingGroupId: EcucIntegerParamDef min = 0 max = 65535 symbolicNameValue = true

+parameter

2) Key present, with empty value (e.g. "PlugIns=" server supports plugins, but none are presently installed)

3) Key present, with non-empty value (e.g.

"PlugIns=JPEG,MPEG2,MPEG4")

SdServerServiceInstanceId: EcucIntegerParamDef

EcucIntegerParamDef

SdServerServiceAutoAvailable: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 1 upperMultiplicity = 1

SdServerCapabilityRecordKey: EcucStringParamDef SdServerCapabilityRecordValue: EcucStringParamDef lowerMultiplicity = 0 upperMultiplicity = 1

SdServerServiceLoadBalancingWeight: EcucIntegerParamDef

SdServiceGroupRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

> min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

+destination

+destination

SoAdSocketConnectionGroup: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

SdCapabilityRecordMatchCallout: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

SdServerServiceActivationRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1 requiresSymbolicNameValue = true

SdServerTimer: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

min = 0 max = 65534

min = 0 max = 4294967294

max = 254 SdServerServiceMinorVersion:

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+reference

+reference

SdServerService: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

> SdServerServiceId: EcucIntegerParamDef

SdServerServiceMajorVersion: EcucIntegerParamDef

SdServerServiceHandleId: EcucIntegerParamDef

SdServerCapabilityRecord: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

SdEventHandler: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

SdServerServiceLoadBalancingPriority: EcucIntegerParamDef

> min = 0 max = 65535 lowerMultiplicity = 0 upperMultiplicity = 1

+reference

+subContainer

+parameter

+reference

+subContainer

+subContainer

+parameter

+parameter

+parameter

SdServerServiceUdpRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

SdProvidedMethods: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

SdServerCapabilityRecordMatchCalloutRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

+reference +destination

SdServerServiceTcpRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

SdServerServiceTimerRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

+reference +destination

min = 0 max = 65534

min = 0

min = 0 max = 65535 symbolicNameValue = true

159 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

160 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

<span id="page-159-0"></span>**10.2.13 SdClientService**

*Configuration Parameters* 

*Multiplicity* 1

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Default value* false *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_SD\_00079 :**  *Name* SdClientServiceHandleId

*Parent Container* SdClientService

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*Range* 0 .. 65534

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_SD\_00022 :**  *Name* SdClientServiceInstanceId

*Parent Container* SdClientService

*SWS Item* **ECUC\_SD\_00020 :**  *Name* SdClientServiceId *Parent Container* SdClientService

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_SD\_00005 :**  *Container Name* SdClientService *Parent Container* SdInstance

*SWS Item* **ECUC\_SD\_00143 :** 

*Type* EcucBooleanParamDef

*Parent Container* SdClientService

*Name* SdClientServiceAutoRequire

*Description* This container specifies all parameters used by Client services.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* If existing and set to true, this Service will be set to "required" on start.

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

SdClientService is NOT referencing a SdServiceGroup

*Description* The HandleId by which the BswM can identify this Client Service Instance.

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Link time* -- *Post-build time* --

*Description* Id to identify the service. This is unique for the service interface.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X All Variants

dependency: SdClientServiceAutoRequire could only be set to true, if the

version service instance and select either ALL returned service instances (in case of ANY) or exactly the specific minor version service instances defined

in SdClientServiceMinorVersion.

*Description* Configuration parameter to specify Instance Id of the service as used in SD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

configured to 0xffffffff (any), SD will accept all Minor Versions.

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Description* Minor version number of the Service as used in the SD Service Entries. If

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Major version number of the Service as used in the SD entries.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Defined the possible acceptance kinds for required service instances.

entries.

*Type* EcucIntegerParamDef

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

**Tags:**

*Type* EcucEnumerationParamDef

*Name* SdVersionDrivenFindBehavior

atp.Status=draft

*SWS Item* **ECUC\_SD\_00140 :** 

*Container* SdClientService

*Multiplicity* 0..1

*Parent* 

*Range* 0 .. 254 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_SD\_00071 :** 

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*Parent Container* SdClientService

*Name* SdClientServiceMinorVersion

*Range* 0 .. 65534

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_SD\_00070 :** 

*Type* EcucIntegerParamDef

*Parent Container* SdClientService

*Name* SdClientServiceMajorVersion

161 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

*Range* EXACT\_OR\_ANY\_MINOR\_VERSION Search for ANY or specific minor

instance and select only those service instances which have an equal or greater minor version than given in SdClientServiceMinorVersion.

POST-BUILD

MINIMUM\_MINOR\_VERSION Search for ANY minor version service

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME, VARIANT-

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

> SdCapabilityRecordMatchCallout is invoked to determine whether the configuration options contained in the entries of a received SD message match the client's configured SdClientCapabilityRecord elements.

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

This element is also used to set the remote address of the server and to

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Post-build time* --

*Description* Reference to a SdCapabilityRecordMatchCallout, The referenced

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

for communication with methods.

open the TCP connection.

*Type* Reference to [ SoAdSocketConnectionGroup ]

*Name* SdClientCapabilityRecordMatchCalloutRef

*Type* Reference to [ SdCapabilityRecordMatchCallout ]

*Default value* EXACT\_OR\_ANY\_MINOR\_VERSION

false

scope: local

*SWS Item* **ECUC\_SD\_00127 :** 

*Parent Container* SdClientService

*Multiplicity* 0..1

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_SD\_00100 :**  *Name* SdClientServiceTcpRef

*Parent Container* SdClientService

*Multiplicity* 0..1

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*Post-Build Variant* 

*Class* 

*Post-Build Variant Multiplicity* 

*Post-Build* 

*Multiplicity Configuration* 

*Configuration* 

*Class* 

*Value* 

*Class* 

*Scope / Dependency* 

*Variant Value* true

162 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Reference to the SoAdSocketConnection representing the data path (TCP)

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

This element is also used to set the remote address of the server.

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Description* The reference of the SdClientTimer container for this service.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Reference to the SoAdSocketConnection representing the data path (UDP) for communication with methods.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Reference to the SdServiceGroupS this SdClientService belongs to.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

**Tags:**

*Type* Reference to [ SoAdSocketConnectionGroup ]

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_SD\_00103 :**  *Name* SdClientServiceTimerRef

*Type* Reference to [ SdClientTimer ]

*Parent Container* SdClientService

*Multiplicity* 1

*Post-Build Variant Value* true

*Multiplicity* 0..1

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Multiplicity* 0..\*

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Post-Build Variant* 

*Included Containers* 

*Class* 

*SWS Item* **ECUC\_SD\_00137 :**  *Name* SdServiceGroupRef *Parent Container* SdClientService

*Type* Reference to [ SdServiceGroup ]

*Container Name Multiplicity Scope / Dependency* 

SdBlacklistedVersions 0..1 Collection of blacklisted versions.

*Post-Build Variant* 

*Class* 

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_SD\_00101 :**  *Name* SdClientServiceUdpRef

*Parent Container* SdClientService

163 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

Sd uses capability records to store arbitrary name/value pairs conveying additional information about the named service.

1) Key present, with no value (e.g. "passreq" -- password

2) Key present, with empty value (e.g. "PlugIns=" server supports plugins, but none are presently installed)

The following use cases are supported:

3) Key present, with non-empty value (e.g.

"PlugIns=JPEG,MPEG2,MPEG4")

164 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

atp.Status=draft

required for this service)

SdConsumedEventGroup 0..\* This container specifies all parameters for consumed event

SdConsumedMethods 0..1 Container element for representing the data path for accessing the server methods.

groups.

SdClientCapabilityRecord 0..\*

165 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

SdClientTimer: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

lowerMultiplicity = 1 upperMultiplicity = 1 requiresSymbolicNameValue = true

SdClientServiceActivationRef: EcucReferenceDef

SdClientServiceCapabilityRecordKey: EcucStringParamDef

SdClientServiceCapabilityRecordValue: EcucStringParamDef lowerMultiplicity = 0 upperMultiplicity = 1

> SdCapabilityRecordMatchCallout: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

SdServiceGroupRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

SdBlacklistedVersions: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

> MINIMUM\_MINOR\_VERSION: EcucEnumerationLiteralDef

EXACT\_OR\_ANY\_MINOR\_VERSION: EcucEnumerationLiteralDef

SdClientServiceMajorVersion: EcucIntegerParamDef

SdClientServiceMinorVersion: EcucIntegerParamDef

SoAdSocketConnectionGroup: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

min = 0 max = 254

+parameter

+parameter

+destination

+destination

min = 0 max = 4294967295

SdClientService: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

> SdClientServiceId: EcucIntegerParamDef

SdClientServiceHandleId: EcucIntegerParamDef

SdClientServiceInstanceId: EcucIntegerParamDef

SdClientServiceTcpRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

SdClientServiceUdpRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

SdConsumedEventGroup: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

SdClientServiceAutoRequire: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 1 upperMultiplicity = 1

SdClientCapabilityRecordMatchCalloutRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

> lowerMultiplicity = 0 upperMultiplicity = 1

+reference

+parameter

+parameter

SdVersionDrivenFindBehavior: EcucEnumerationParamDef defaultValue = EXACT\_OR\_ANY\_MINOR\_VERSION

+reference

+destination

+literal

+literal

+parameter

+destination

+reference

+parameter

+subContainer

SdClientCapabilityRecord: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

SdClientServiceTimerRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

SdConsumedMethods: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 65534

min = 0 max = 65535 symbolicNameValue = true

+parameter

+parameter

+parameter

min = 0 max = 65534

+reference

+subContainer

+reference

+reference

+subContainer

+subContainer

AUTOSAR CP R19-11

SoAdRoutingGroup: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

SoAdRoutingGroupId: EcucIntegerParamDef min = 0 max = 65535 symbolicNameValue = true

+parameter

SdBlacklistedMinorVersions: EcucIntegerParamDef

SdServiceGroup: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

min = 0 max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = \*

+parameter

+destination

+destination

Sd uses capability records to store arbitrary name/value pairs conveying

1) Key present, with no value (e.g. "passreq" -- password required for this

2) Key present, with empty value (e.g. "PlugIns=" server supports plugins,

additional information about the named service.

The following use cases are supported:

3) Key present, with non-empty value (e.g.

but none are presently installed)

"PlugIns=JPEG,MPEG2,MPEG4")

166 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

<span id="page-165-0"></span>**10.2.14 SdClientCapabilityRecord**

*SWS Item* **ECUC\_SD\_00072 :**  *Container Name* SdClientCapabilityRecord

*SWS Item* **ECUC\_SD\_00073 :** 

*Type* EcucStringParamDef

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* --

*Multiplicity* false *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class*

*SWS Item* **ECUC\_SD\_00074 :** 

*Type* EcucStringParamDef

*Parent Container* SdClientCapabilityRecord

*Parent Container* SdClientCapabilityRecord *Description* Defines a CapabilityRecord key.

service)

*Name* SdClientServiceCapabilityRecordKey

*Value Configuration Class Pre-compile time* X All Variants

*Description* Defines the corresponding CapabilityRecord value.

*Name* SdClientServiceCapabilityRecordValue

*Link time* -- *Post-build time* --

*Parent Container* SdClientService

*Description* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

A Service may have event groups which can be consumed. A service consumer has to subscribe to the corresponding event-group. After the subscription the event consumer takes the role of a server and the event

167 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

Please note, that the Eventgroup ID 0x0000 is reserved.

*Scope / Dependency* scope: local

<span id="page-166-0"></span>**10.2.15 SdConsumedEventGroup**

*SWS Item* **ECUC\_SD\_00056 :**  *Container Name* SdConsumedEventGroup

*SWS Item* **ECUC\_SD\_00144 :** 

*Parent Container* SdConsumedEventGroup

*Type* EcucBooleanParamDef

*Name* SdConsumedEventGroupAutoRequire

provider that of a client.

*Description* If existing and set to true, this EventGroup will be set to "required" on start.

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* The HandleId by which the BswM can identify this EventGroup.

*Link time* -- *Post-build time* --

*Description* The Eventgroup Id of this eventGroup as a unique identifier of the

eventgroup in this service. This identifier is used for EventGroup entries as

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Parent Container* SdClientService

*No Included Containers* 

*Configuration Parameters* 

*Multiplicity* 1

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* --

*Range* 0 .. 65534

*Default value* false *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_SD\_00057 :** 

*Type* EcucIntegerParamDef

*Name* SdConsumedEventGroupId *Parent Container* SdConsumedEventGroup

well.

*SWS Item* **ECUC\_SD\_00116 :** 

*Parent Container* SdConsumedEventGroup

*Name* SdConsumedEventGroupHandleId

*Value Configuration Class Pre-compile time* X All Variants

*Description* 

168 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

*Description* The reference of the Routing Group for activation of the data path for

*Post-Build Variant Value* false

*Multiplicity* 0..1

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Multiplicity* 0..\*

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_SD\_00105 :** 

*Parent Container* SdConsumedEventGroup

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_SD\_00119 :** 

*Parent Container* SdConsumedEventGroup

*Post-Build Variant* 

*Class* 

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_SD\_00106 :** 

*Parent Container* SdConsumedEventGroup

*Value Configuration Class Pre-compile time* X All Variants

*Name* SdConsumedEventGroupMulticastActivationRef

*Type* Symbolic name reference to [ SoAdRoutingGroup ]

*Name* SdConsumedEventGroupMulticastGroupRef

data path (UDP).

*Type* Reference to [ SoAdSocketConnectionGroup ]

*Name* SdConsumedEventGroupTcpActivationRef

receiving TCP events.

*Link time* -- *Post-build time* --

*Description* The reference of a Routing Group in order to activate and setup the Socket

from the received Multicast option is setup by

SoAd\_RequestIpAddrAssignment.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

Connection for Multicast Events of this EventGroup. The multicast address

The local address is the same as for the unicast events; thus, it was sent in

This is usually equal to the SdConsumedEventGroupUdpActivationRef.

the UDP Endpoint option of the Subscribe EventGroup entry.

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

This element is also being used for getting the IP address and port number for building the TCP endpoint option for the Subscribe EventGroup entry.

If no TCP methods are used in the service, this element is also being used

*Description* Reference to the SoAdSocketConnectionGroup representing the multicast

for setting the remote address (TCP Endpoint option referenced by the Offer Service entry) and opening the TCP connection to the server before sending the Subscribe EventGroup entry. If multiple EventGroups of the same Service Instance are subscribed the TCP connection will be shared

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

This element is also being used for getting the IP address and port number for building the UDP endpoint option for the Subscribe EventGroup entry.

If no UDP methods are used in the service, this element is also being used for setting the remote address (UDP Endpoint option referenced by the Offer Service entry). If multiple EventGroups of the same Service Instance are subscribed the UDP Socket Connection will be shared and must be set

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

and must be opened only once.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* The reference of the SdClientTimer container for this eventGroup.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* The reference of the Routing Group for activation of the data path for

*Type* Symbolic name reference to [ SoAdRoutingGroup ]

*Multiplicity* 0..1

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Multiplicity* 1

*Post-Build Variant Value* true

*Multiplicity* 0..1

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*No Included Containers* 

*Post-Build Variant* 

*Class* 

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_SD\_00104 :** 

*Parent Container* SdConsumedEventGroup

*SWS Item* **ECUC\_SD\_00107 :** 

*Parent Container* SdConsumedEventGroup

*Type* Reference to [ SdClientTimer ]

*Name* SdConsumedEventGroupTimerRef

*Name* SdConsumedEventGroupUdpActivationRef

only once.

receiving UDP events.

*Type* Symbolic name reference to [ SoAdRoutingGroup ]

*Post-Build Variant* 

*Class* 

169 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

SdClientTimer: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

*Description* Container element for representing the data path for accessing the server

*Description* Reference to a SoAdRoutingGroupRef to activate/deactivate the data path

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

SoAdSocketConnectionGroup: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

SoAdRoutingGroup: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

+destination

+destination

+destination

SdConsumedEventGroup: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

SdConsumedEventGroupId: EcucIntegerParamDef

SdConsumedEventGroupUdpActivationRef: EcucReferenceDef

SdConsumedEventGroupTimerRef: EcucReferenceDef

SdConsumedEventGroupMulticastGroupRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

SdConsumedEventGroupMulticastActivationRef: EcucReferenceDef

SdConsumedEventGroupAutoRequire: EcucBooleanParamDef

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

+reference

+reference

+reference

+parameter

+parameter

+reference

+parameter

<span id="page-169-0"></span>**10.2.16 SdConsumedMethods**

*Configuration Parameters* 

*Multiplicity* 1

*No Included Containers* 

*Post-Build Variant Value* true

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_SD\_00099 :**  *Container Name* SdConsumedMethods *Parent Container* SdClientService

*SWS Item* **ECUC\_SD\_00102 :** 

*Name* SdClientServiceActivationRef *Parent Container* SdConsumedMethods

+reference

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true SdConsumedEventGroupTcpActivationRef: EcucReferenceDef

lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

defaultValue = false lowerMultiplicity = 1 upperMultiplicity = 1

methods.

for the methods.

*Type* Symbolic name reference to [ SoAdRoutingGroup ]

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

SdConsumedEventGroupHandleId: EcucIntegerParamDef

min = 0 max = 65534

min = 0 max = 65535 symbolicNameValue = true

170 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

AUTOSAR CP R19-11

SoAdRoutingGroupId: EcucIntegerParamDef min = 0 max = 65535 symbolicNameValue = true

+parameter

171 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

*Description* Container Element for representing an EventGroup as part of the Service

*Description* The EventGroup Id of this EventGroup as a unique identifier of the

*Link time* -- *Post-build time* --

*Description* The HandleId by which the BswM can identify this EventGroup.

*Link time* -- *Post-build time* --

*Description* Specifies the number of subscribed clients that trigger the Server to

change the transmission of events to Multicast. If configured to 0 only unicast will be used.

If configured to 1 the first client will be already served by multicast.

the second client arrives both will be served by multicast.

If configured to 2 the first client will be served with unicast and as soon as

This does not influence the handling of initial events, which are served

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

EventGroup in this service. This identifier is used for EventGroup entries

Please note, that the Eventgroup ID 0x0000 is reserved.

<span id="page-170-0"></span>**10.2.17 SdEventHandler**

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Range* 0 .. 65534

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_SD\_00112 :**  *Name* SdEventHandlerHandleId

*Parent Container* SdEventHandler

*Range* 0 .. 65535

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_SD\_00097 :** 

*Parent Container* SdEventHandler

*Name* SdEventHandlerMulticastThreshold

*SWS Item* **ECUC\_SD\_00055 :**  *Container Name* SdEventHandler *Parent Container* SdServerService

*SWS Item* **ECUC\_SD\_00061 :** 

*Type* EcucIntegerParamDef

*Parent Container* SdEventHandler

*Name* SdEventHandlerEventGroupId

Instance.

as well.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

using unicast only.

172 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Included Containers* 

*Post-Build Variant Value* true

*Scope / Dependency* scope: local

SdEventHandlerMulticast 0..1

SdEventHandlerTcp 0..1

SdEventHandlerUdp 0..1

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_SD\_00113 :**  *Name* SdEventHandlerTimerRef

*Type* Reference to [ SdServerTimer ]

*Container Name Multiplicity Scope / Dependency* 

*Parent Container* SdEventHandler

*Type* EcucIntegerParamDef

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* The reference of the SdServerTimer container for this EventGroup.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

Events sent over Multicast.

before subscription).

Subscribe EventGroup Ack entry.

The subcontainer including the Routing Group for Activation of

The activation ref is also being used for identification of the related Socket Connection in order to find the Multicast Address used in the Multicast Option referenced by the

The subcontainer including the Routing Groups for Activation

The activation ref (or triggering ref if no activation ref exists) is

The subcontainer including the Routing Groups for Activation

The activation ref (or triggering ref if no activation ref exists) is

connections in order to set the remote address of the client or find the related client by iterating the SdEventHandlerUdp

and Trigger Transmit for Events sent over TCP.

and Trigger Transmit for Events sent over UDP.

also being used for identification of the related socket

elements (remote address statically configured or automatically set by method call before subscription).

also being used for identification of the related socket connections in order to find the related client by iterating the SdEventHandlerTcp elements (remote address statically configured or automatically set by opening TCP connection

+destination

+destination

+destination

SdServerTimer: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

SdEventActivationRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

SdMulticastEventSoConRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1 requiresSymbolicNameValue = true

SdEventTriggeringRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

+reference

+reference

+reference

+reference

+reference

+reference

SdEventHandler: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

> SdEventHandlerEventGroupId: EcucIntegerParamDef

SdEventHandlerUdp: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

SdEventHandlerTimerRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

+reference +destination

SdEventHandlerMulticastThreshold: EcucIntegerParamDef

min = 0 max = 65535

+parameter

SdEventHandlerMulticast: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

SdEventHandlerTcp: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

SdEventHandlerHandleId: EcucIntegerParamDef

min = 0 max = 65534

+subContainer

+parameter

+parameter

+subContainer

+subContainer

min = 0 max = 65535 symbolicNameValue = true

173 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

AUTOSAR CP R19-11

+parameter

SoAdRoutingGroup: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

SoAdSocketId: EcucIntegerParamDef symbolicNameValue = true min = 0 max = 65535

+parameter

SoAdSocketConnection: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

SoAdRoutingGroupId: EcucIntegerParamDef min = 0 max = 65535 symbolicNameValue = true

The subcontainer including the Routing Group for Activation of Events sent

The activation ref is also being used for identification of the related Socket Connection in order to find the Multicast Address used in the Multicast

subscribed client (start sending events after subscribe). This is usually equal to the SdEventActivationRef referenced by SdEventHandlerUdp

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

Option referenced by the Subscribe EventGroup Ack entry.

*Description* Reference to a SoAdRoutingGroup for activation of the data path for a

174 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

<span id="page-173-0"></span>**10.2.18 SdEventHandlerMulticast**

*SWS Item* **ECUC\_SD\_00094 :**  *Container Name* SdEventHandlerMulticast

*SWS Item* **ECUC\_SD\_00096 :**  *Name* SdEventActivationRef *Parent Container* SdEventHandlerMulticast

over Multicast.

*Type* Symbolic name reference to [ SoAdRoutingGroup ]

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Reference to the SoAdSocketConnection representing the multicast data

*Parent Container* SdEventHandler

*Description* 

*Configuration Parameters* 

*Multiplicity* 0..1

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Multiplicity* 1

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*No Included Containers* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_SD\_00118 :** 

*Name* SdMulticastEventSoConRef *Parent Container* SdEventHandlerMulticast

path (UDP).

*Type* Symbolic name reference to [ SoAdSocketConnection ]

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-Build Variant* 

*Class* 

The subcontainer including the Routing Groups for Activation and Trigger

The activation ref (or triggering ref if no activation ref exists) is also being used for identification of the related socket connections in order to find the related client by iterating the SdEventHandlerTcp elements (remote address statically configured or automatically set by opening TCP

subscribed client (start sending events after subscribe). This is usually equal to the SdEventActivationRef referenced by SdEventHandlerUdp

Triggering is needed to sent out initial events on the server side after a

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

Transmit for Events sent over TCP.

connection before subscription).

*Type* Symbolic name reference to [ SoAdRoutingGroup ]

client got subscribed.

*Type* Symbolic name reference to [ SoAdRoutingGroup ]

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Reference to a SoAdRoutingGroup that is used for triggered transmit.

*Description* Reference to a SoAdRoutingGroup for activation of the data path for a

175 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

<span id="page-174-0"></span>**10.2.19 SdEventHandlerTcp**

*Description* 

*Configuration Parameters* 

*Multiplicity* 0..1

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*No Included Containers* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_SD\_00095 :**  *Name* SdEventTriggeringRef *Parent Container* SdEventHandlerTcp

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_SD\_00093 :**  *Container Name* SdEventHandlerTcp *Parent Container* SdEventHandler

*SWS Item* **ECUC\_SD\_00096 :**  *Name* SdEventActivationRef *Parent Container* SdEventHandlerTcp

The subcontainer including the Routing Groups for Activation and Trigger

The activation ref (or triggering ref if no activation ref exists) is also being used for identification of the related socket connections in order to set the remote address of the client or find the related client by iterating the SdEventHandlerUdp elements (remote address statically configured or

subscribed client (start sending events after subscribe). This is usually equal to the SdEventActivationRef referenced by SdEventHandlerUdp

Triggering is needed to sent out initial events on the server side after a

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

Transmit for Events sent over UDP.

*Description* Reference to a SoAdRoutingGroup for activation of the data path for a

*Type* Symbolic name reference to [ SoAdRoutingGroup ]

client got subscribed.

*Type* Symbolic name reference to [ SoAdRoutingGroup ]

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Reference to a SoAdRoutingGroup that is used for triggered transmit.

automatically set by method call before subscription).

176 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

<span id="page-175-0"></span>**10.2.20 SdEventHandlerUdp**

*Description* 

*Configuration Parameters* 

*Multiplicity* 0..1

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_SD\_00095 :**  *Name* SdEventTriggeringRef *Parent Container* SdEventHandlerUdp

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_SD\_00092 :**  *Container Name* SdEventHandlerUdp *Parent Container* SdEventHandler

*SWS Item* **ECUC\_SD\_00096 :**  *Name* SdEventActivationRef *Parent Container* SdEventHandlerUdp

177 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

*No Included Containers* 

178 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

*Description* Container element for representing the needed elements of the data path for the methods provided by the service.

*Description* Reference to a SoAdRoutingGroup to activated and deactivate the data

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

path for methods of the service.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Type* Symbolic name reference to [ SoAdRoutingGroup ]

<span id="page-177-0"></span>**10.2.21 SdProvidedMethods**

*Configuration Parameters* 

*Multiplicity* 1

*No Included Containers* 

*Post-Build Variant Value* true

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_SD\_00087 :**  *Container Name* SdProvidedMethods *Parent Container* SdServerService

*SWS Item* **ECUC\_SD\_00090 :** 

*Parent Container* SdProvidedMethods

*Name* SdServerServiceActivationRef

Sd uses capability records to store arbitrary name/value pairs conveying

1) Key present, with no value (e.g. "passreq" -- password required for this

2) Key present, with empty value (e.g. "PlugIns=" server supports plugins,

additional information about the named service.

The following use cases are supported:

3) Key present, with non-empty value (e.g.

but none are presently installed)

"PlugIns=JPEG,MPEG2,MPEG4")

179 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

<span id="page-178-0"></span>**10.2.22 SdServerCapabilityRecord**

*SWS Item* **ECUC\_SD\_00032 :**  *Container Name* SdServerCapabilityRecord

*SWS Item* **ECUC\_SD\_00033 :** 

*Type* EcucStringParamDef

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* --

*Multiplicity* false *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_SD\_00034 :** 

*Type* EcucStringParamDef

*Name* SdServerCapabilityRecordValue *Parent Container* SdServerCapabilityRecord

*Name* SdServerCapabilityRecordKey *Parent Container* SdServerCapabilityRecord *Description* Defines a CapabilityRecord key.

*Value Configuration Class Pre-compile time* X All Variants

*Description* Defines the corresponding CapabilityRecord value.

*Link time* -- *Post-build time* --

service)

*Parent Container* SdServerService

*Description* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

Container for the references to DemEventParameter elements which shall be invoked using the API Dem\_SetEventStatus in case the corresponding

DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can be extended by vendor-

error occurs. The EventId is taken from the referenced

*Description* Reference to the DemEventParameter which shall be issued when the SD Instance received malformed messsage.

*Pre-compile time* X All Variants

*Description* Reference to the DemEventParameter which shall be issued when the SD

*Pre-compile time* X All Variants

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

Instance does not have enough resources to handle client.

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

180 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

*Value Configuration Class Pre-compile time* X All Variants

**10.2.23 SdInstanceDemEventParameterRefs**

*Container Name* SdInstanceDemEventParameterRefs

specific error references.

*Type* Symbolic name reference to [ DemEventParameter ]

*Link time* -- *Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*SWS Item* **ECUC\_SD\_00120 :** 

*SWS Item* **ECUC\_SD\_00121 :** 

*Name* SD\_E\_MALFORMED\_MSG

*Parent Container* SdInstanceDemEventParameterRefs

*Parent Container* SdInstance

*Scope / Dependency* scope: local

<span id="page-179-0"></span>*No Included Containers* 

*Configuration Parameters* 

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* true *Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_SD\_00122 :**  *Name* SD\_E\_OUT\_OF\_RES

*Parent Container* SdInstanceDemEventParameterRefs

*Type* Symbolic name reference to [ DemEventParameter ]

*Link time* -- *Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-Build Variant* 

*Class* 

*Description* 

*Link time* -- *Post-build time* --

181 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

**10.2.24 SdBlacklistedVersions**

*SWS Item* **ECUC\_SD\_00141 :**  *Container Name* SdBlacklistedVersions *Parent Container* SdClientService

*SWS Item* **ECUC\_SD\_00142 :** 

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*Name* SdBlacklistedMinorVersions *Parent Container* SdBlacklistedVersions *Description* Blaclisted MinorVersions.

**Tags:**

atp.Status=draft

**Tags:**

atp.Status=draft

<span id="page-180-0"></span>*No Included Containers* 

*Description* 

*Class* 

*Post-Build Variant* 

*Multiplicity* true

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 0..\*

*Default value* --

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_SD\_00123 :** 

*Name* SD\_E\_SUBSCR\_NACK\_RECV *Parent Container* SdInstanceDemEventParameterRefs

*Description* Reference to the DemEventParameter which shall be issued when receiving SubscribeEventgroupNack entry.

*Link time* -- *Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

Collection of blacklisted versions.

*Pre-compile time* X All Variants

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Type* Symbolic name reference to [ DemEventParameter ]

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

Published information contains data defined by the implementer of the SW module that does not change when the module is adapted (i.e. configured) to the actual HW/SW environment. It thus contains version and manufacturer information.

For details refer to the chapter 10.3 "Published Information" in *SWS\_BSWGeneral.*

*Scope / Dependency* scope: local

**10.3Published Information**

<span id="page-181-0"></span>*No Included Containers* 

182 of 182 Document ID 616: AUTOSAR\_SWS\_ServiceDiscovery - AUTOSAR confidential -