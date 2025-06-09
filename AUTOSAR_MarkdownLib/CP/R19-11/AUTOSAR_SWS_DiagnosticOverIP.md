Introduced CONC 649 DoIP Extension in draft state

addresses could be used

Minor corrections / clarifications /

Changed Document Status from

Updated the functionality to receive

Support to add an increased number

editorial changes; for details please refer to the ChangeDocumentation

values for vehicle identification and

 Support for DoIP UDP Connections with limited broadcast IP addresses

Support for Further Action Code

 Alignment of routing activation confirmation with ISO 13400

vehicle announcement

Editorial changes

Final to published

vehicle announcements

of DoIP target addresses DoIP header file clean-up

Minor corrections / clarifications /

editorial changes; for details please refer to the ChangeDocumentation

 Updated the functionality of routing activation for security use-cases Increased multiplicity of DoIP target address so more than 255 DoIP

1 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

**Document Change History**

**Document Title** Specification of Diagnostic

over IP

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

2019-11-28 R19-11 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 418

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

Support for DoIP Activation line

Support for UDP multicast vehicle

Harmonization of identical APIs

DET Renaming and Extension

Support for parallel diagnostic

Harmonization of identical APIs

Handling UUDT messages within

 Harmonization of callback functions and configuration parameter names

 Harmonization of identical APIs Multiplicity of some configuration parameters were updated

 Formalization of Service Interfaces Revised return values of Service

**Document Change History**

switch

announcement

Incorporation

sessions

DoIP

within BSW

Editorial changes

Editorial changes

Interfaces Editorial changes

Initial Release

 Introduction of reliable TxConfirmation

functions within BSW

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

Administration

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2014-03-31 4.1.3 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

3 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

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

10.2.20 [DoIPSoAdUdpTxPdu.......................................................................](#page-119-0) 120 10.2.21 [DoIPUdpVehicleAnnouncementConnection](#page-120-0) .................................... 121 10.2.22 [DoIPSoAdUdpVehicleAnnouncementTxPdu](#page-120-1) ................................... 121 10.2.23 [DoIPRoutingActivation.....................................................................](#page-121-0) 122 10.2.24 [DoIPRoutingActivationAuthenticationCallback](#page-123-0) ................................ 124 10.2.25 [DoIPRoutingActivationConfirmationCallback...................................](#page-125-0) 126 10.2.26 DoIPTester [......................................................................................](#page-126-0) 127 10.3 [Published Information...............................................................................](#page-128-0) 129

6 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

7 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

<span id="page-6-0"></span>**1 Introduction and functional overview**

<span id="page-6-1"></span>**Figure 1: DoIP in the AUTOSAR ComStack Stack Architecture**

documents set.

the AUTOSAR Basic Software module Diagnostic over IP (DoIP).

The intent of this document is to specify the functionality, API and the configuration of

For detailed introduction and information about DoIP please refer to ISO 13400

AUTOSAR as SW standard can provide a standardized solution of the ISO DoIP

specification in the already existing Ethernet architecture as depict in [Figure 1.](#page-6-1)

8 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

<span id="page-7-0"></span>**2 Acronyms and abbreviations**

*Description:*

DHCP Diagnostic Host Configuration Protocol

TCP/IP A family of communication protocols used in computer networks

ICMP Internet Control Message Protocol

ARP Address Resolution Protocol

IPv4 Internet Protocol version 4 IPv6 Internet Protocol version 6 TCP Transmission Control Protocol

VIN Vehicle Identification Number UDP User Datagram Protocol

EID Entity identifier GID Group identifier

IP Internet Protocol

*Abbreviation / Acronym:*

9 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

<span id="page-8-2"></span>[14] AUTOSAR General Specification for Basic Software Modules

<span id="page-8-0"></span>**3 Related documentation**

[1] Layered Software Architecture

AUTOSAR\_SRS\_BSWGeneral.pdf

[5] Specification of ECU Configuration AUTOSAR\_TPS\_ECUConfiguration.pdf

<span id="page-8-7"></span>[7] Specification of Default Error Tracer AUTOSAR\_SWS\_DefaultErrorTracer.pdf

AUTOSAR\_SRS\_Ethernet.pdf

[10] List of Basic Software Modules AUTOSAR\_TR\_BSWModuleList.pdf

<span id="page-8-3"></span>[11] Specification of Socket Adaptor AUTOSAR\_SWS\_SocketAdaptor.pdf

<span id="page-8-5"></span>[12] Specification of PDU Router AUTOSAR\_SWS\_PDURouter.pdf

<span id="page-8-4"></span>[13] Specification of TCP/IP Stack AUTOSAR\_SWS\_TCPIP.pdf

<span id="page-8-8"></span>AUTOSAR\_SWS\_BSWGeneral.pdf

<span id="page-8-9"></span>[6] Specification of RTE AUTOSAR\_SWS\_RTE.pdf

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

[3] Specification of Communication Stack Types AUTOSAR\_SWS\_CommunicationStackTypes.pdf

[2] General Requirements on Basic Software Modules

<span id="page-8-6"></span>[4] Specification of Diagnostic Communication Manager AUTOSAR\_SWS\_DiagnosticCommunicationManager.pdf

[8] Specification of BSW Module Description Template AUTOSAR\_TPS\_BSWModuleDescriptionTemplate.pdf

[9] Requirements on Ethernet Support in AUTOSAR

<span id="page-8-1"></span>**3.1 Input documents** 

10 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

<span id="page-9-0"></span>**3.2 Related standards and norms**

required specification for the DoIP module.

BSW General), which is also valid for the DoIP module.

<span id="page-9-1"></span>**3.3 Related specification**

<span id="page-9-2"></span>[15] ISO 13400-2, Road vehicles – Diagnostic communication over Internet Protocol (DoIP) – Part 2: Transport protocol and network layer services

AUTOSAR provides a General Specification on Basic Software modules [\[14\]](#page-8-2) (SWS

Thus, the specification SWS BSW General [\[14\]](#page-8-2) shall be considered as additional and

11 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

<span id="page-10-0"></span>**4 Constraints and assumptions**

The DoIP basic software module may be used for all car domains.

<span id="page-10-1"></span>**4.1 Applicability to car domains**

12 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

<span id="page-11-0"></span>**5 Dependencies to other modules**

they are called by the DoIP module.

This section describes the relations and dependencies between the DoIP module and other AUTOSAR Basic Software modules. It describes briefly the services and interfaces required from other modules and how they call the DoIP module and how

SoAd\_SoConCtrl

«generic\_interface» CancelTransmit

«generic\_interface» CancelReceive

SoAd\_Info

SoAd\_ReadDhcpHostNameOption

SoAd\_WriteDhcpHostNameOption

Dcm\_GetVin

«mandatory»

«mandatory»

«mandatory»

«mandatory»

«mandatory»

«mandatory»

«mandatory»

«mandatory»

«mandatory»

«mandatory»

«mandatory»

«optional»

«optional»

«realize»

«realize»

«mandatory»

«mandatory»

+SoAd

+SoAd

«mandatory»

«mandatory»

SoAd\_GeneralCtrl

SoAd\_SetRemoteAddr

SoAd\_SetUniqueRemoteAddr

«generic\_interface» CopyTxData

«generic\_interface» TpTxConfirmation

«generic\_interface» CopyRxData

«generic\_interface» TpRxIndication

«generic\_interface» StartOfReception

«generic\_interface» TxConfirmation

«module» DoIP

DoIP\_Types

DoIP\_GetVersionInfo

DoIP\_Init

DoIP\_MainFunction

«generic\_interface» CopyTxData

«generic\_interface» Transmit

«mandatory» +SoAd

«generic\_interface» CopyRxData

«generic\_interface» StartOfReception

«generic\_interface» TpRxIndication

«generic\_interface» TpTxConfirmation

«generic\_interface» TxConfirmation

«generic\_interface» RxIndication

«generic\_interface» Transmit

+SoAd

«generic\_interface» CancelTransmit

«realize»

«realize»

«mandatory»

«realize»

«realize»

«realize»

«realize»

«realize»

«realize»

«realize»

«realize»

«realize»

«realize»

«realize»

«realize»

«realize»

«realize»

«realize»

«realize»

«realize»

«realize»

«realize»

«realize»

DoIP\_SoConModeChg

DoIP\_LocalIpAddrAssignmentChg

<User>\_DoIPGetPowerModeCallback

<User>\_DoIPGetGidCallback

<User>\_DoIPRoutingActivationConfirmation

<User>\_DoIPRoutingActivationAuthentication

<User>\_DoIPTriggerGidSyncCallback

<User>\_DoIPGetFurtherActionByteCallback

13 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

Det\_ReportError

DoIP\_ActivationLineSwitch

«realize»

«realize»

DoIP\_TriggerVehicleAnnouncement

14 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

For details refer to chapter 5.1.6 "Code file structure" in SWS\_BSWGeneral [\[14\].](#page-8-8)

<span id="page-13-0"></span>**5.1 Socket Adaptor (SoAd)**

**5.2 Pdu Router (PduR)**

module.

the communication stack. It provides:

<span id="page-13-2"></span>their according destination and back.

**5.4 Default Error Tracer (Det)**

internal Dcm or other TP module)

**5.3 Diagnostic Communication Manager (Dcm)**

<span id="page-13-1"></span>DHCP.

<span id="page-13-3"></span>PduR.

<span id="page-13-4"></span>error ID.

<span id="page-13-5"></span>**5.5 File structure**

**5.5.1 Code file structure**

The Socket Adaptor [\[11\]](#page-8-3) is the lower layer module of the DoIP module. It provides:

 Transmission of Data via multiple socket connection Reception of Data via multiple socket connection

 Notification on Socket status changes Notification on IP Address status changes

Interfaces and callbacks for Socket connection establishment and notification

The Socket Adaptor is the interfacing module for the TCP/IP Stack [\[13\]](#page-8-4) that supports IP, TCP, UDP,IPv4, IPv6 and address assignment mechanisms like AutoIP and

The Pdu Router [\[12\]](#page-8-5) is the module used by the DoIP module to connect to the rest of

Forward diagnostic messages from the DoIP module to other modules (i.e.

Forward diagnostic messages from Dcm or other TP modules to the DoIP

The PduR is the module to route the diagnostic message from the DoIP module to

The Diagnostic Communication Manager [\[4\]](#page-8-6) is the module providing the VIN to the DoIP module. Additionally the Dcm will execute the ECU local diagnostic routed via

If the configuration parameter DoIPDevelopmentErrorDetect is set to true and a DoIP API is called with incorrect parameters, the Default Error Tracer [\[7\]](#page-8-7) is called with an

15 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

<span id="page-14-0"></span>**6 Requirements traceability**

SRS\_BSW\_00407 Each BSW module shall

SRS\_BSW\_00411 All AUTOSAR Basic

SRS\_Eth\_00024 DoIP messages shall be bi-

SRS\_Eth\_00026 DoIP Vehicle Identification

shall be provided

**Requirement Description Satisfied by**

SWS\_DoIP\_00027

SWS\_DoIP\_00027

SWS\_DoIP\_00284

SWS\_DoIP\_00006, SWS\_DoIP\_00007, SWS\_DoIP\_00008, SWS\_DoIP\_00009, SWS\_DoIP\_00010, SWS\_DoIP\_00012, SWS\_DoIP\_00013, SWS\_DoIP\_00014, SWS\_DoIP\_00016, SWS\_DoIP\_00017, SWS\_DoIP\_00018, SWS\_DoIP\_00019, SWS\_DoIP\_00292, SWS\_DoIP\_00293

SWS\_DoIP\_00015, SWS\_DoIP\_00050, SWS\_DoIP\_00051, SWS\_DoIP\_00056, SWS\_DoIP\_00057, SWS\_DoIP\_00059, SWS\_DoIP\_00060, SWS\_DoIP\_00061, SWS\_DoIP\_00062, SWS\_DoIP\_00063, SWS\_DoIP\_00064, SWS\_DoIP\_00065, SWS\_DoIP\_00066, SWS\_DoIP\_00067, SWS\_DoIP\_00068, SWS\_DoIP\_00069, SWS\_DoIP\_00070, SWS\_DoIP\_00071, SWS\_DoIP\_00072, SWS\_DoIP\_00073, SWS\_DoIP\_00074, SWS\_DoIP\_00075,

SRS\_Eth\_00025 - SWS\_DoIP\_00004, SWS\_DoIP\_00005,

SWS\_DoIP\_00022, SWS\_DoIP\_00023, SWS\_DoIP\_00024, SWS\_DoIP\_00026, SWS\_DoIP\_00031, SWS\_DoIP\_00032, SWS\_DoIP\_00033, SWS\_DoIP\_00037, SWS\_DoIP\_00038, SWS\_DoIP\_00197, SWS\_DoIP\_00198, SWS\_DoIP\_00200, SWS\_DoIP\_00207, SWS\_DoIP\_00208, SWS\_DoIP\_00209, SWS\_DoIP\_00210, SWS\_DoIP\_00212, SWS\_DoIP\_00214, SWS\_DoIP\_00216, SWS\_DoIP\_00217, SWS\_DoIP\_00218, SWS\_DoIP\_00219, SWS\_DoIP\_00220, SWS\_DoIP\_00221, SWS\_DoIP\_00223, SWS\_DoIP\_00224, SWS\_DoIP\_00225, SWS\_DoIP\_00226, SWS\_DoIP\_00228, SWS\_DoIP\_00229, SWS\_DoIP\_00230, SWS\_DoIP\_00231, SWS\_DoIP\_00232, SWS\_DoIP\_00233, SWS\_DoIP\_00244, SWS\_DoIP\_00245, SWS\_DoIP\_00253, SWS\_DoIP\_00254, SWS\_DoIP\_00257, SWS\_DoIP\_00259, SWS\_DoIP\_00260, SWS\_DoIP\_00277, SWS\_DoIP\_00278, SWS\_DoIP\_00279,

provide a function to read out the version information of a dedicated module

Software Modules shall apply a naming rule for enabling/disabling the existence of the API

directionally routed

implementation

SWS\_DoIP\_00076, SWS\_DoIP\_00077, SWS\_DoIP\_00078, SWS\_DoIP\_00079, SWS\_DoIP\_00080, SWS\_DoIP\_00081, SWS\_DoIP\_00082, SWS\_DoIP\_00083, SWS\_DoIP\_00084, SWS\_DoIP\_00086, SWS\_DoIP\_00087, SWS\_DoIP\_00088, SWS\_DoIP\_00089, SWS\_DoIP\_00205, SWS\_DoIP\_00263, SWS\_DoIP\_00264, SWS\_DoIP\_00287, SWS\_DoIP\_00288, SWS\_DoIP\_00289, SWS\_DoIP\_00290,

SWS\_DoIP\_00121, SWS\_DoIP\_00122, SWS\_DoIP\_00123, SWS\_DoIP\_00124, SWS\_DoIP\_00125, SWS\_DoIP\_00126, SWS\_DoIP\_00127, SWS\_DoIP\_00128, SWS\_DoIP\_00129, SWS\_DoIP\_00130, SWS\_DoIP\_00131, SWS\_DoIP\_00132, SWS\_DoIP\_00133, SWS\_DoIP\_00134, SWS\_DoIP\_00135, SWS\_DoIP\_00136, SWS\_DoIP\_00137, SWS\_DoIP\_00138, SWS\_DoIP\_00173, SWS\_DoIP\_00174

SWS\_DoIP\_00002, SWS\_DoIP\_00039, SWS\_DoIP\_00040, SWS\_DoIP\_00058, SWS\_DoIP\_00085, SWS\_DoIP\_00115, SWS\_DoIP\_00201, SWS\_DoIP\_00202, SWS\_DoIP\_00204, SWS\_DoIP\_00234, SWS\_DoIP\_00235, SWS\_DoIP\_00241, SWS\_DoIP\_00243, SWS\_DoIP\_00296, SWS\_DoIP\_00297, SWS\_DoIP\_00298

SWS\_DoIP\_00154, SWS\_DoIP\_00155,

SWS\_DoIP\_00047, SWS\_DoIP\_00054, SWS\_DoIP\_00090, SWS\_DoIP\_00091, SWS\_DoIP\_00092, SWS\_DoIP\_00093,

SWS\_DoIP\_00001, SWS\_DoIP\_00002, SWS\_DoIP\_00039, SWS\_DoIP\_00040, SWS\_DoIP\_00058, SWS\_DoIP\_00085, SWS\_DoIP\_00115, SWS\_DoIP\_00201, SWS\_DoIP\_00202, SWS\_DoIP\_00204, SWS\_DoIP\_00234, SWS\_DoIP\_00235, SWS\_DoIP\_00241, SWS\_DoIP\_00243, SWS\_DoIP\_00296, SWS\_DoIP\_00297,

SWS\_DoIP\_00096, SWS\_DoIP\_00097, SWS\_DoIP\_00098, SWS\_DoIP\_00099,

SWS\_DoIP\_00107, SWS\_DoIP\_00115, SWS\_DoIP\_00139, SWS\_DoIP\_00140, SWS\_DoIP\_00141, SWS\_DoIP\_00142, SWS\_DoIP\_00143, SWS\_DoIP\_00144, SWS\_DoIP\_00145, SWS\_DoIP\_00146,

SWS\_DoIP\_00291

SWS\_DoIP\_00156

SWS\_DoIP\_00261

SWS\_DoIP\_00298

SWS\_DoIP\_00100

SWS\_DoIP\_00159

SRS\_Eth\_00027 DoIP diagnostic message

SRS\_Eth\_00028 Multiple DoIP sockets shall

SRS\_Eth\_00047 DoIP shall be able to

SRS\_Eth\_00080 DoIP shall implement a

SRS\_Eth\_00081 DoIP shall be able to

testers

shall have a format

be allowed on a single port

access the DHCP host

mechanism to retrieve diagnostic power mode

dynamically maintain connection to different

name option.

16 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

SRS\_Eth\_00082 - SWS\_DoIP\_00094, SWS\_DoIP\_00095,

SRS\_Eth\_00083 - SWS\_DoIP\_00058, SWS\_DoIP\_00105,

SWS\_DoIP\_00055, SWS\_DoIP\_00101, SWS\_DoIP\_00102, SWS\_DoIP\_00103, SWS\_DoIP\_00104, SWS\_DoIP\_00105, SWS\_DoIP\_00106, SWS\_DoIP\_00107, SWS\_DoIP\_00108, SWS\_DoIP\_00109, SWS\_DoIP\_00110, SWS\_DoIP\_00111, SWS\_DoIP\_00112, SWS\_DoIP\_00113, SWS\_DoIP\_00114, SWS\_DoIP\_00116, SWS\_DoIP\_00117, SWS\_DoIP\_00118, SWS\_DoIP\_00119, SWS\_DoIP\_00120, SWS\_DoIP\_00160, SWS\_DoIP\_00161, SWS\_DoIP\_00262, SWS\_DoIP\_00274, SWS\_DoIP\_00294, SWS\_DoIP\_00295

17 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

SRS\_Eth\_00084 - SWS\_DoIP\_00048, SWS\_DoIP\_00049,

18 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

<span id="page-17-2"></span>**Figure 2: Connection of an external test equipment directly to the car (see ISO 13400-1 [\[15\]\)](#page-9-2)**

The DoIP is using for this interaction a protocol that executes several services within the single DoIP entities to fulfil the service related requirements of the DoIP ISO

<span id="page-17-0"></span>**7 Functional specification**

<span id="page-17-1"></span>specified in the following chapters.

**7.1 DoIP usage scenarios**

the environment (see [Figure 3\)](#page-18-1).

13400 [\[15\]:](#page-9-2)

This specification provides the AUTOSAR representation of ISO 13400-2 as

about DoIP usage scenarios please refer to ISO 13400-1.

This chapter gives only a brief overview of some use cases. For detailed information

The use cases for usage of DoIP differ from the single connection of external test equipment (see [Figure 2\)](#page-17-2) to a brought interconnectivity of the car or single ECUs with

19 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

<span id="page-18-1"></span>**Figure 3: Highly interconnected system of several Cars via the DoIP protocol (see ISO 13400-1** 

*Note: Related to CONC\_649 DoIP Extension. Everything that is implemented in this* 

This usecase covers the possibility of in vehicle DoIP communication. The tester(s)

The requirement to be able to communicate with EXTERNAL and INTERNAL test

An ECU/DoIP node might be "multi-homed". I.e. it can have multiple logical IP

interfaces (maybe sharing the same physical Ethernet interface/MAC address).

**7.1.1 DoIP Internal Tester Functionality Extension (DRAFT)**

Some of the DoIP services are exemplarily:

also treat single testers different

<span id="page-18-0"></span>**[\[15\]\)](#page-9-2)**

*section is in DRAFT state.* 

can also reside within the vehicle network.

equipment via DoIP can be generalized as:

participating in the DoIP communication

information from the single DoIPEntities

Vehicle identification and announcement: Is necessary to detect who is

 Routing Activation: Allows that single Diagnostic Message pathes are activated or not to treat different protocols different (like UDS and OBD) and to

 Node information: Provides general information of the single DoIP entity. Usually used by the testers to get the current DoIP protocol relevant

Alive mechanism: Is used to maintain different tester connections

20 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

If data is received from SoAd or PduR (i.e. communication related interfaces are called) via PduIds related to a certain DoIPInterface configured with DoIPInterfaceActLineCtrl = TRUE, where the status of the Activation Line of this

In this case, the ECU shall be able to "communicate" on each of its IP interfaces via DoIP independently. I.e. DoIP functionalities on each IP interface have to be isolated

- An "Activation-Line-Low" trigger is something restricted to a certain IP interface. So not ALL DoIP connections on ALL interfaces are closed down then, but just the one aggregated to the IP interface for which an "Activation-Line-Low"

- During the routing activation, checks for a SA that has already been registered/activated shall also be restricted to that interface! So, it would be possible, that a tester with SA X can have a valid routing activation on two different interfaces

DoIP communication on the vehicle internal IP interface typically differs from the one

- Internal IP interface is typically always active/enabled through the lifecycle of

- Internal IP interface therefore typically has no assigned "Activation-Line" semantics. I.e. on an abstract level for internal IP interface, the "Activation-Line" is

To break this down to the more general notion of "multi-homed" ECUs/DoIP nodes,

o Whether Activation Line functionality plays a role/is needed

This chapter describes the maintenance of the socket connections of the DoIp

The DoIP module shall determine the DoIP Activation Line status by the calls to DoIP\_ActivationLineSwitch (uint8 InterfaceId, boolean \*Active) based on the value of the boolean parameter Active per DoIPInterface with a given InterfaceId**.** The Activation Line status is considered "active", if the boolean value in the call is set to TRUE. The Activation Line status is considered "inactive", if the boolean value in the

o Whether Vehicle announcement shall be done or not (and when it

o Whether dynamic IP assignment shall take place

happened. (so each interface has its own logical activation line)

- Internal IP interface has typically a static IP address assigned.

There shall be the possibility for a DoIP module (CP or AP) to

- Configure on which interfaces it shall "work"

shall be done)

<span id="page-19-0"></span>**7.2 Connection establishment**

⌋ ( SRS\_Eth\_00081, SRS\_Eth\_00028)

[SWS\_DoIP\_00201]{DRAFT} ⌈

[SWS\_DoIP\_00202]{DRAFT} ⌈

call is set to FALSE.

(but not on two different connections of the same interface)

from each other. That f.i. means that:

on the external interface:

- Per interface configure

the ECU

always "high".

this means:

module

21 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

If the Activation Line status of a DoIPInterface switches to "inactive", the DoIP module shall shall loop over all DoIPTcpConnection, DoIPUdpConnection, and DoIPUdpVehicleAnnouncementConnections. For each of these DoIPConnections the DoIP module shall retrieve the corresponding SoConId via call to the

DoIPInterface is currently inactive, the DoIP module shall ignore all these requests

Note: The return value depends on the API that is called. If it is Std\_ReturnType it shall return E\_NOT\_OK, if it is BufReq\_ReturnType it shall return

If the Activation Line status of a DoIPInterface switches to "active", the DoIP module shall loop over all DoIPTcpConnection, DoIPUdpConnection, and DoIPUdpVehicleAnnouncementConnections associated with this DoIPInterface. For each of these DoIPConnections which has a DoIPRequestAddressAssignment set to true the DoIP module shall retrieve the corresponding SoConId via call to the SoAd\_GetSoConId and trigger the IP Address assignment via subsequent calls to SoAd\_RequestIpAddrAssignment with the retrieved SoConId, LocalIpAddrPtr and DefaultRouterPtr set to NULL\_PTR, Netmask set to 0, and Type set to

For each of these DoIPConnections (irrespective of the value of DoIPRequestAddressAssignment) the DoIP module shall open the respective connection by an according call to SoAd\_OpenSoCon. (SRS\_Eth\_00081,

For non activation line controlled DoIP Interfaces with DoIPInterfaceActLineCtrl = FALSE, the DoIP module shall loop over all its associated DoIPTcpConnection, DoIPUdpConnection, and DoIPUdpVehicleAnnouncementConnections in context of first call to DoIP\_MainFunction(). For each of these DoIPConnections, which has a DoIPRequestAddressAssignment set to true, the DoIPRequestAddressAssignment shall happen independently of the settings of DoIPInterfaceActLineCtrl right after

The DoIP module shall retrieve the corresponding SoConId via call to the SoAd\_GetSoConId and trigger the IP Address assignment via subsequent calls to SoAd\_RequestIpAddrAssignment with the retrieved SoConId, LocalIpAddrPtr and DefaultRouterPtr set to NULL\_PTR, Netmask set to 0, and Type set to

For each of these DoIPConnections (irrespective of the value of DoIPRequestAddressAssignment) the DoIP module shall open the respective connection by a call to SoAd\_OpenSoCon. (SRS\_Eth\_00081, SRS\_Eth\_00028,

and return a negative return value as return value.

⌋ ( SRS\_Eth\_00081, SRS\_Eth\_00028)

TCPIP\_IPADDR\_ASSIGNMENT\_ALL.

SRS\_Eth\_00028, SRS\_Eth\_00026). ⌋ ( SRS\_Eth\_00081, SRS\_Eth\_00028)

[SWS\_DoIP\_00296]{DRAFT} ⌈

opening the socket connections.

SRS\_Eth\_00026).

TCPIP\_IPADDR\_ASSIGNMENT\_ALL.

⌋ (SRS\_Eth\_00081, SRS\_Eth\_00028)

[SWS\_DoIP\_00234]{DRAFT} ⌈

BUFREQ\_NOT\_OK.

[SWS\_DoIP\_00204]{DRAFT} ⌈

22 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

SoAd\_GetSoConId and close all the connection by a call to SoAd\_CloseSoCon

In addition to SWS\_DoIP\_00234, the DoIP module shall release the corresponding IP Address assignment via the call to SoAd\_ReleaseIpAddrAssignment for those connections, which belong to the DoIPInterface for which the Activation Line status

The DoIP module shall maintain the following information of the configured

The DoIP module shall be able to maintain DoIPMaxTesterConnections configured

If the DoIP module is called with DoIP\_SoConModeChg and the Mode set to SOAD\_SOCON\_ONLINE the state of the socket connection shall be considered as

If the DoIP module is called with DoIP\_SoConModeChg and the Mode set to something else than SOAD\_SOCON\_ONLINE the state of the socket connection shall be considered as offline and the DoIP module shall behave as described in

[SWS\_DoIP\_00205]⌈ If the function DoIP\_SoConModeChg is called with Mode set to SOAD\_SOCON\_ONLINE for a UDP vehicle announcement connection, the DoIP module shall send the vehicle announcement message via the corresponding Tx PDU configured in the DoIPUdpVehicleAnnouncementConnection and belonging to

online and the DoIP module shall behave as described in SWS\_DoIP\_00143.

(c) All Routing activation status of this socket connection

(f) Time since last TCP communication (Rx or Tx) (g) Information if the connection is active or not

(a) DoIPSoAdTcpRxPduId, describes the connection to the SocketConnection (b) Source Address (SA) as soon as the information is available for the DoIP

switched to "inactive", that have DoIPRequestAddressAssignment set to true.

with the retrieved SoConId.

[SWS\_DoIP\_00001]⌈

⌋ ( SRS\_Eth\_00081)

[SWS\_DoIP\_00002]⌈

module

[SWS\_DoIP\_00241]⌈

[SWS\_DoIP\_00243]⌈

SWS\_DoIP\_00115.

⌋ ( SRS\_Eth\_00026)

[SWS\_DoIP\_00058]⌈

[SWS\_DoIP\_00235]{DRAFT} ⌈

⌋ ( SRS\_Eth\_00081, SRS\_Eth\_00028)

⌋ ( SRS\_Eth\_00081, SRS\_Eth\_00028)

DoIPUDPConnection (for UDP communication): (a) State of the SocketConnection

connections with the following information:

⌋ ( SRS\_Eth\_00081, SRS\_Eth\_00028)

⌋ (SRS\_Eth\_00081, SRS\_Eth\_00028)

⌋ ( SRS\_Eth\_00081, SRS\_Eth\_00028)

the reported socket connection.

(d) Status of the SocketConnection

23 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

If a connection needs to be closed based on DoIP specific behavior the DoIP module shall call the function SoAd\_CloseSoCon with the parameter abort set to TRUE and the SoConId determined by a call to the function SoAd\_GetSoConId with the according DoIPSoAdTcpTxPdu. Additionally also the according inactivity timer will be

If the parameter DoIPVinGIDMaster is set to true and the Container DoIPTriggerGIDSynchronization is configured, the DoIP module shall call the <User>\_DoIPTriggerGIDSynchronization function (after successful IP Address assignment, see SWS\_DoIP\_00204) and repeat this call within the DoIP\_MainFunction until its return value equals to E\_OK or until the complete

If a change in the IP address assignment indicated by DoIP\_LocalIpAddrAssignmentChg with another TCP\_IpAddrStateType then TCPIP\_IPADDR\_STATE\_ASSIGNED, the function to start GID synchronisation as described in SWS\_DoIP\_00076 shall not be called any longer independent from the

If a TCP socket connection gets closed (after the DoIP\_SoConModeChg was called with different mode value than SOAD\_SOCON\_ONLINE or any other reason

Note: This includes cleaning up all the buffers/internal variables and scheduled asynchronous or pending function calls as well as reducing the amount of tester

The DoIP module shall maintain an inactivity timer for each registered TCP

After a successful TCP socket connection (i.e. DoIP\_SoConModeChg) the DoIP

⌋ ( SRS\_Eth\_00081, SRS\_Eth\_00028, SRS\_Eth\_00083)

connection is closed for any other reason.

⌋ ( SRS\_Eth\_00028, SRS\_Eth\_00081)

described by SWS\_DoIP\_00058) the DoIP module shall

- discard the ongoing diagnostic message processing and - reset the inactivity timer of the given socket connection. ⌋ ( SRS\_Eth\_00028, SRS\_Eth\_00081, SRS\_Eth\_00083)

- unregister and release the socket connection to the related Tester,

stopped.

[SWS\_DoIP\_00076]⌈

⌋ ( SRS\_Eth\_00026)

[SWS\_DoIP\_00085]⌈

before return value.

[SWS\_DoIP\_00115]⌈

connected by 1.

connection.

[SWS\_DoIP\_00142]⌈

⌋ ( SRS\_Eth\_00083)

[SWS\_DoIP\_00143]⌈

⌋ ( SRS\_Eth\_00083)

[SWS\_DoIP\_00144]⌈

module shall start the inactivity timer.

24 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

When receiving a routing activation request on a TCP connection where DoIPTcpConnection/DoIPTcpConnectionSecurityRequired is not set or set to FALSE,

If no Routing Activation request was received on a new opened socket within the configured DoIPInitialInactivityTime, the DoIP module shall close the socket

If a Routing Activation request was received on a new opened socket before the inactivity timer elapsed (i.e. the configured DoIPInitialInactivityTime did not pass) the

After a routing activation has been performed (see SWS\_DoIP\_00159), the DoIP module shall reset the inactivtity timer to 0 always when data communication is

If the inactivity timer reaches the time configured in DoIPGeneralInactivityTime, the

If the API DoIP\_LocalIpAddrAssignmentChg is called with the State set to TCPIP\_IPADDR\_STATE\_ASSIGNED, the DoIP module shall call the function SoAd\_ReadDhcpHostNameOption with the received SoConId to get the currently set host name option. The returned Byte buffer shall be considered as ASCII buffer and

If the ASCII buffer returned in SWS\_DoIP\_00154 does not start with "DoIP-" and the configuration parameter DoIPDhcpOptionVinUse is set to FALSE the DoIP module shall call the SoAd\_WriteDhcpHostNameOption with a pointer to the string "DoIP-" in

If the ASCII buffer returned in SWS\_DoIP\_00154 does not start with "DoIP-" and the configuration parameter DoIPDhcpOptionVinUse is set to TRUE the DoIP module shall call the SoAd\_WriteDhcpHostNameOption with a pointer to to the ASCII buffer "DoIP-VIN<vinnumberinascii>" with <vinnumberinascii> representing the ASCII representation of the VIN that is retrieved via Dcm\_GetVin. If no valid VIN could be retrieved the DoIP shall use the configured DoIPVinInvalidityPattern in ASCII

according socket connection shall be closed as described in SWS\_DoIP\_00058.

connection.

⌋ ( SRS\_Eth\_00083)

[SWS\_DoIP\_00159]⌈

⌋ ( SRS\_Eth\_00083)

[SWS\_DoIP\_00145]⌈

⌋ ( SRS\_Eth\_00083)

[SWS\_DoIP\_00146]⌈

⌋ ( SRS\_Eth\_00083)

[SWS\_DoIP\_00154]⌈

shall start with "DoIP-". ⌋ ( SRS\_Eth\_00047)

[SWS\_DoIP\_00155]⌈

⌋ ( SRS\_Eth\_00047)

[SWS\_DoIP\_00156]⌈

representation. ⌋ ( SRS\_Eth\_00047)

[SWS\_DoIP\_00294]⌈

order to set the hostname.

DoIP module shall reset the inactivity timer to 0.

performed on the socket (send or receive).

25 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

the DoIP module shall search for a DoIPTester with an assigned container that matches DoIPTesterSA. If such a DoIPTester container was found and the matching DoIPRoutingActivation container (refer to SWS\_DoIP\_00108) has the attribute DoIPRoutingActivationSecurityRequired not set or set to FALSE, the connection will

If such a DoIPTester container was found and the matching DoIPRoutingActivation container (refer to SWS\_DoIP\_00108) has the attribute DoIPRoutingActivationSecurityRequired is set to TRUE, the connection shall be

When receiving a routing activation request on a TCP connection where DoIPTcpConnection/DoIPTcpConnectionSecurityRequired set to TRUE, the DoIP module shall search for a DoIPTester with an assigned container that matches

Rationale: A secure TCP connection can be established with a DoIPTester that

A DoIP message can be identified by its generic DoIP header structure, which is

All Pdus received or sent via the SoAd shall support the the DoIP header structure as defined in the ISO 13400-2 [\[15\]](#page-9-2) table 11. The DoIP header is described in this

The first 8 Bytes of a DoIP message shall contain the DoIP Header followed by the

Generic DoIP header synchronization pattern

Generic DoIP payload type and payload length

Item Position (Byte) Length (Byte)

Protocol version 0 1 Inverse protocol version 1 1

Payload type 2 2 Payload length 4 4 Payload type specific message content 8 …

**Table 1: DoIP message Generic header Layout**

If such a DoIPTester container was found, the connection will be established.

be established.

⌋ (SRS\_Eth\_00084)

[SWS\_DoIP\_00295]⌈

⌋ (SRS\_Eth\_00084)

<span id="page-24-1"></span>described in the chapter 7.3.1.

**7.3.1 Generic DoIP header**

DoIPTesterSA.

chapter.

[SWS\_DoIP\_00004]⌈

actual payload data.

⌋ ( SRS\_Eth\_00025)

rejected with the response code "0x07".

<span id="page-24-0"></span>requests a secure or unsecured connection.

**7.3 DoIP Message layout according ISO 13400-2**

26 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

SWS

[SWS\_DoIP\_00005]⌈

⌋ ( SRS\_Eth\_00025)

[SWS\_DoIP\_00006]⌈

⌋ ( SRS\_Eth\_00025)

[SWS\_DoIP\_00007]⌈

⌋ ( SRS\_Eth\_00025)

[SWS\_DoIP\_00008]⌈

Payload Type value

Byte 0 of the DoIP header has to contain the protocol version e.g. 0x02.

value shall be added if the protocol version is 0x02.

Byte 2 and Byte 3 shall contain the PayloadType.

0x0000 Generic DoIP header negative

0x0001 Vehicle Identification request

0x0002 Vehicle identification request message with EID

0x0003 Vehicle identification request message with VIN

response message

0x0000 Generic DoIP header negative

acknowledge

message/vehicle identification

acknowledge

0x0004 Vehicle announcement

0x4003 Diagnostic power mode information request

**type they are received on.**

⌋ (SRS\_Eth\_00025)

[SWS\_DoIP\_00009]⌈

Payload Type value

message

The Byte 1 of the DoIP header shall contain the inverse protocol version e.g. 0xFD

The following PayloadTypes shall be supported for reception of DoIP messages:

SWS

[7.3.2.2.1](#page-27-0) UDP/TCP

[7.3.2.2.1](#page-27-0) UDP

[7.3.2.2.2](#page-28-0) UDP

[7.3.2.2.3](#page-29-0) UDP

[7.3.2.2.1](#page-27-0) UDP

[7.3.2.5.1](#page-38-1) UDP

[7.3.2.1](#page-26-1) UDP/TCP

Payload type name Chapter in DoIP

0x0005 Routing activation request [7.3.2.3.1](#page-33-0) TCP 0x0008 Alive Check response [7.3.2.4.2](#page-38-0) TCP 0x4001 DoIP entity status request [7.3.2.5.3](#page-39-0) UDP

0x8001 Diagnostic message [7.3.2.6.1](#page-40-0) TCP

<span id="page-25-0"></span>**Table 2: DoIP payload types received by a DoIP entity, chapter reference and the connection** 

The following PayloadTypes shall be supported for sending of DoIP messages:

Payload type name Chapter in DoIP

0x0004 Vehicle announcement [7.3.2.2.4](#page-29-1) UDP

AUTOSAR CP R19-11

Connection Kind

Connection Kind

[7.3.2.5.2](#page-38-2) UDP

[7.3.2.6.2](#page-43-0) TCP

[7.3.2.6.3](#page-43-1) TCP

27 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

message/vehicle identification

0x0006 Routing activation response [7.3.2.3.2](#page-36-0) TCP 0x0007 Alive Check request [7.3.2.4.1](#page-37-0) TCP 0x4002 DoIP entity status response [7.3.2.5.4](#page-39-1) UDP

<span id="page-26-2"></span>**Table 3: DoIP payload types transmitted by a DoIP entity, chapter reference and the connection** 

Bytes 4 to 7 shall contain the payload length in Bytes not including the length of the DoIP header information (i.e. if a DoIP message is received with Payload length set

This chapter contains the check of the DoIP header with the according negative

If an invalid DoIP header was received, a DoIP message with payload type 0x0000 shall be transmitted with the payload described in SWS\_DoIP\_00013 on the TxPdu which is related to the RxPdu the message was received on, if the according SocketConnection status has not changed since the reception of the DoIP message

The payload of the generic DoIP header shall contain the corresponding NACK code

If the Protocol information is incorrect, (see SWS\_DoIP\_00005, SWS\_DoIP\_00006 and SWS\_DoIP\_00015 for valid information) the NACK code 0x00 shall be sent and

(1 Byte) as specified from SWS\_DoIP\_00014 to SWS\_DoIP\_00019.

the according socket shall be closed (see SWS\_DoIP\_00058).

acknowledge messages with payload type 0x0000 for an invalid DoIP header.

response

**type they are transmitted on.**

⌋ (SRS\_Eth\_00025)

[SWS\_DoIP\_00010]⌈

<span id="page-26-0"></span>⌋ ( SRS\_Eth\_00025)

[SWS\_DoIP\_00012]⌈

⌋ ( SRS\_Eth\_00025)

[SWS\_DoIP\_00013]⌈

⌋ ( SRS\_Eth\_00025)

[SWS\_DoIP\_00014]⌈

⌋ ( SRS\_Eth\_00025)

[SWS\_DoIP\_00016]⌈

**7.3.2 Payload types**

<span id="page-26-1"></span>**7.3.2.1 Generic acknowledge**

0x4004 Diagnostic power mode

information response

0x8002 Diagnostic message positive acknowledgement

0x8003 Diagnostic message negative acknowledgement

to 2 it means that 10 Bytes in total were received).

This chapter describes the different Payload types in detail.

28 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

If a DoIP message with payload type 0x0001 is not received on a configured

If a payload type is not supported (see SWS\_DoIP\_00008 for valid payload types) the DoIP module shall send the NACK code 0x01 to indicate that a unkown payload

If the payload length exceeds the value configured by DoIPMaxRequestBytes, the DoIP module shall send the NACK code 0x02 to indicate that the message is too

If the DoIP module is called with DoIP\_SoAdTpStartOfReception() and the indicated payload length exceeds the currently available buffer size, the function must return with BUFREQ\_E\_OVFL value (No buffer of the required length can be provided) and

The currently available buffer size calculation shall be based on Payload Type. If the DoIP message is processed internally (see SWS\_DoIP\_00008) the locally avalailable buffer, other case the upper layer (PduR\_DoIPTpStartOfReception) provided buffer

If the DoIP module is called with a payload length that is not valid for the specifc payload type, the NACK code 0x04 shall be sent and the according socket shall be

Note: The single valid payload length ranges for the single payload types are described in the single subchapters of the payloads (see SWS\_DoIP\_00008 for the

If a DoIP message with payload Type 0x0000 is received on a configured

On a vehicle identification request the Protocol Type 0xFF and the inverse Protocol Type 0x00 shall be supported as default values, additionally to the ProtocolType

DoIPUDPConnection or DoIPTCPConnection, the message shall be discarded.

list of all receive payload types and the according chapter references).

described in SWS\_DoIP\_00005 and SWS\_DoIP\_00006.

DoIPUDPConnection, the message shall be discarded.

<span id="page-27-0"></span>**7.3.2.2.1 Vehicle Identification request (payload type 0x0001)**

type was requested. The message shall be discarded for further processing.

large. The message shall be discarded for further processing.

trigger a Negative Response (NACK) with value 0x03.

size shall be the base for the response.

closed (see SWS\_DoIP\_00058).

⌋ ( SRS\_Eth\_00025)

[SWS\_DoIP\_00017]⌈

⌋ ( SRS\_Eth\_00025)

[SWS\_DoIP\_00018]⌈

⌋ ( SRS\_Eth\_00025)

[SWS\_DoIP\_00019]⌈

⌋ ( SRS\_Eth\_00025)

[SWS\_DoIP\_00292]⌈

⌋ (SRS\_Eth\_00025)

[SWS\_DoIP\_00015]⌈

⌋ (SRS\_Eth\_00026)

[SWS\_DoIP\_00061]⌈

**7.3.2.2 Vehicle Identification**

29 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

Note: This also means that it is not allowed to receive this payload type on a TCP

The expected payload length (see SWS\_DoIP\_00019) for vehicle identification

If a DoIP message with payload Type 0x0001 is received on the configured DoIPUDPConnection, the DoIP module shall respond with a vehicle identification response/vehicle announcement message after the configured DoIPInitialVehicleAnnouncementTime with payload type 0x0004 as described

The payload data structure of a vehicle identification request message with EID shall

Payload type vehicle identification request message with EID

If a DoIP message with payload Type 0x0002 is not received on a configured

Note: This also means that it is not allowed to receive this payload type on a TCP

The expected payload length (see SWS\_DoIP\_00019) for vehicle identification

If a DoIP message with payload Type 0x0002 is received on the configured

If the Parameter DoIPUseMacAdressForIdentification is set to true the received "EID" 6 payload data bytes shall be compared to the MacAddress received via SoAd\_GetPhysAddr . If they match the DoIP module shall respond with a vehicle

DoIPUDPConnection, the DoIP module shall further process the message.

request message with payload type 0x0001 shall be exactly 0.

<span id="page-28-0"></span>**7.3.2.2.2 Vehicle Identification request with EID (payload type 0x0002)**

EID 0 6

request message with payload type 0x0002 shall be exactly 6.

<span id="page-28-1"></span>**Table 4: Vehicle identification request with EID payload data**

DoIPUDPConnection, the message shall be discarded.

Item Position (Byte) Length (Byte)

⌋ ( SRS\_Eth\_00026)

[SWS\_DoIP\_00059]⌈

⌋ ( SRS\_Eth\_00026)

[SWS\_DoIP\_00060]⌈

⌋ ( SRS\_Eth\_00026)

[SWS\_DoIP\_00062]⌈

⌋ ( SRS\_Eth\_00026)

[SWS\_DoIP\_00063]⌈

⌋ ( SRS\_Eth\_00026)

[SWS\_DoIP\_00064]⌈

⌋ ( SRS\_Eth\_00026)

[SWS\_DoIP\_00065]⌈

connection.

be supported as described in [Table 4:](#page-28-1)

connection.

i[nTable 6.](#page-30-0)

30 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

<span id="page-29-1"></span>**7.3.2.2.4 Vehicle Identification response/vehicle announcement (payload type 0x0004)**

identification response/vehicle announcement message with payload type 0x0004 as

If the Parameter DoIPUseMacAdressForIdentification is set to false the received "EID" 6 payload data bytes shall be compared to the configured DoIPEID. If they match the DoIP module shall respond with a vehicle identification response/vehicle

The payload data structure of a vehicle identification request message with VIN shall

Payload type vehicle identification request message with VIN

If a DoIP message with payload Type 0x0003 is not received on a configured

Note: This also means that it is not allowed to receive this payload type on a TCP

The expected payload length (see SWS\_DoIP\_00019) for vehicle identification

If a DoIP message with payload Type 0x0003 is received on the configured

The DoIP 17 payload data bytes shall be compared to the data retrieved by the function Dcm\_GetVin. If the function returns E\_OK, the VIN pointer is considered to contain valid information. If the function returns E\_NOT\_OK or the returned VIN do not match the requested VIN, the DoIP message with payload Type 0x0003 shall be ignored. If the requested VIN matches the derived VIN, the DoIP module shall respond with a vehicle identification response/vehicle announcement message with

DoIPUDPConnection the DoIP module shall further process the message.

announcement message with payload type 0x0004 as described i[nTable 6.](#page-30-0)

Item Position (Byte) Length (Byte)

<span id="page-29-0"></span>**7.3.2.2.3 Vehicle Identification request with VIN (payload type 0x003)**

VIN 0 17

request message with payload type 0x0003, shall be exactly 17.

<span id="page-29-2"></span>**Table 5: Vehicle identification request with VIN payload data**

DoIPUDPConnection the message shall be discarded.

described i[nTable 6.](#page-30-0) ⌋ ( SRS\_Eth\_00026)

[SWS\_DoIP\_00066]⌈

⌋ ( SRS\_Eth\_00026)

[SWS\_DoIP\_00067]⌈

⌋ ( SRS\_Eth\_00026)

[SWS\_DoIP\_00068]⌈

⌋ ( SRS\_Eth\_00026)

[SWS\_DoIP\_00069]⌈

⌋ ( SRS\_Eth\_00026)

[SWS\_DoIP\_00070]⌈

⌋ ( SRS\_Eth\_00026)

payload type 0x0004 as described in [Table 6.](#page-30-0)

connection.

be supported as described in [Table 5:](#page-29-2)

31 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

For a DoIP Interface with DoIPInterfaceAnnouncementStart = DOIP\_AUTOMATIC\_ANNOUNCE, the DoIP module shall start Vehicle

For a DoIP Interface with DoIPInterfaceAnnouncementStart = DOIP\_ONTRIGGER\_ANNOUNCE, the sending of vehicle announcement only starts

If DoIP\_TriggerVehicleAnnouncement() is called, but the corresponding socket is not yet ONLINE then the request shall be remembered and vehicle announcement shall

If the DoIP module needs to send a vehicle announcement message (see SWS\_DoIP\_00205 and SWS\_DoIP\_00298), it shall send the vehicle announcement message via the configured DoIPUdpVehicleAnnouncementConnection after DoIPInitialVehicleAnnouncementTime as described in Table 6. This message shall be sent DoIPVehicleAnnouncementCount times with a delay of DoIPVehicleAnnouncementInterval between each message. The last "VIN/GID Status" byte of the Vehicle identification response message is optional as defined in the ISO 13400-2 standard. It shall exist only if the "DoIPUseVehicleIdentificationSyncStatus" configuration parameter is set to True.

The payload data structure of a vehicle identification response/vehicle announcement

Vehicle identification number

DoIP entity logical address information

Entity identification

Group identification

<span id="page-30-0"></span>**Table 6: Vehicle identification response/vehicle announcement message payload data**

Item Position (Byte) Length (Byte)

VIN 0 17

Logical Address 17 2

EID 19 6

GID 25 6 Further action byte 31 1 VIN/GID Status 32 1

if DoIP\_TriggerVehicleAnnouncement () has been called for that Interface.

[SWS\_DoIP\_00297]{DRAFT} ⌈

[SWS\_DoIP\_00298]{DRAFT} ⌈

[SWS\_DoIP\_00299]{DRAFT} ⌈

[SWS\_DoIP\_00071]{DRAFT} ⌈

(See SWS\_DoIP\_00086). ⌋ ( SRS\_Eth\_00026)

[SWS\_DoIP\_00072]⌈

⌋ ()

announcement according to SWS\_DoIP\_00205.

⌋ (SRS\_Eth\_00081, SRS\_Eth\_00028)

⌋ (SRS\_Eth\_00081, SRS\_Eth\_00028)

be sent as soon as the socket goes ONLINE.

message shall be supported as described in [Table 6.](#page-30-0)

32 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

The "VIN" of a vehicle identification response/vehicle announcement message shall be derived by calling Dcm\_GetVin. If Dcm\_GetVin returns E\_OK, the 17 Bytes in the pointer shall be used, if the callback returns E\_NOT\_OK the 17 Bytes shall be filled with the configured DoIPVinInvalidityPattern with "Further Action Required" field set to 0x00 and VIN/GID sync. Status field set to 0x10 if

The "LA" of a vehicle identification response/vehicle announcement message shall

The "EID" of a vehicle identification response/vehicle announcement message shall contain the MAC address derived by Soad\_GetPhysAddr if the configuration

The "EID" of a vehicle identification response/vehicle announcement message shall contain the configured DoIPEID if the configuration parameter

The "GID" of a vehicle identification response/vehicle announcement message shall contain the same value as for the EID, if both configuration parameter and DoIPUseEIDasGID are set to true (see SWS\_DoIP\_00074 and SWS\_DoIP\_00075).

The "GID" of a vehicle identification response/vehicle announcement message shall contain the configured DoIPGID value, if the configuration parameter DoIPVinGIDMaster is set to true, the configuration parameter DoIPUseEIDasGID is

The "GID" of a vehicle identification response/vehicle announcement message shall contain the value retrieved by the configured DoIPGetGidCallback function(for the signature see <User>\_DoIPGetGidcallback, SWS\_DoIP\_00051), if the configuration parameter DoIPVinGIDMaster is set to true, the configuration parameter DoIPUseEIDasGID is set to false and the parameter DoIPGID is not configured. If the function does not return E\_OK the GID shall consist of 6 Bytes according to the

(DoIPUseVehicleIdentificationSyncStatus) is set to true.

parameter DoIPUseMacAdressForIdentification is set to true.

DoIPUseMacAdressForIdentification is set to false.

set to false and the parameter DoIPGID is configured.

contain the configured DoIPLogicalAddress.

⌋ ( SRS\_Eth\_00026)

[SWS\_DoIP\_00073]⌈

⌋ ( SRS\_Eth\_00026)

[SWS\_DoIP\_00074]⌈

⌋ ( SRS\_Eth\_00026)

[SWS\_DoIP\_00075]⌈

⌋ ( SRS\_Eth\_00026)

[SWS\_DoIP\_00077]⌈

⌋ ( SRS\_Eth\_00026)

[SWS\_DoIP\_00078]⌈

⌋ ( SRS\_Eth\_00026)

[SWS\_DoIP\_00079]⌈

⌋ ( SRS\_Eth\_00026)

[SWS\_DoIP\_00080]⌈

configured DoIPGIDInvalidityPattern.

33 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

The "GID" of a vehicle identification response/vehicle announcement message shall contain the configured DoIPGID value, if the configuration parameter

The "GID" of a vehicle identification response/vehicle announcement message shall contain the value retrieved by the configured DoIPGetGID function, if the configuration parameter DoIPVinGIDMaster is set to false and the parameter DoIPGID is not configured. If the function does not return E\_OK, the GID shall

The "Further action" byte of a vehicle identification response/vehicle announcement message shall contain the value 0x10 if any DoIPRoutingActivation with DoIPRoutingActivationNumber equal to 0xE0 is configured and the according

The "Further action" byte of a vehicle identification response/vehicle announcement message shall contain the value 0x00, if no DoIPRoutingActivation with

The "Further action" byte of a vehicle identification response/vehicle announcement message shall contain the value 0x00, if any DoIPRoutingActivation with DoIPRoutingActivationNumber equal to 0xE0 is configured and the according

If the configuration parameter DoIPUseVehicleIdentificationSyncStatus is set to true, the "VIN/GID status" byte shall be additionally added to the vehicle identification

If a valid VIN could be requested in SWS\_DoIP\_00072, the value of the "VIN/GID

If no valid VIN could be requested in SWS\_DoIP\_00072 and the vehicle GID synchronization was not yet successful as described in SWS\_DoIP\_00076, the value

DoIPVinGIDMaster is set to false and the parameter DoIPGID is configured.

consist of 6 Bytes according to the configured DoIPGIDInvalidityPattern.

RoutingActivation was not yet successfully performed.

DoIPRoutingActivationNumber equal to 0xE0 is configured.

RoutingActivation was successfully performed.

response/vehicle announcement message.

of the "VIN/GID status" byte shall be 0x10.

⌋ ( SRS\_Eth\_00026)

[SWS\_DoIP\_00081]⌈

⌋ ( SRS\_Eth\_00026)

[SWS\_DoIP\_00082]⌈

⌋ ( SRS\_Eth\_00026)

[SWS\_DoIP\_00083]⌈

⌋ ( SRS\_Eth\_00026)

[SWS\_DoIP\_00084]⌈

⌋ ( SRS\_Eth\_00026)

[SWS\_DoIP\_00086]⌈

⌋ ( SRS\_Eth\_00026)

[SWS\_DoIP\_00087]⌈

⌋ ( SRS\_Eth\_00026)

[SWS\_DoIP\_00088]⌈

⌋ ( SRS\_Eth\_00026)

status" byte shall be 0x00.

34 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

The expected payload length (see SWS\_DoIP\_00019) for Routing Activation

If no valid VIN could be requested in SWS\_DoIP\_00072 and the vehicle GID synchronization was already successful as described in SWS\_DoIP\_00076, the

The "Further action" byte of a vehicle identification response/vehicle announcement message shall contain the 1 Byte value retrieved by a call to the configured DoIPFurtherActionByteCallback (if configured, for the signature see <User>\_DoIPGetFurtherActionByteCallback, SWS\_DoIP\_00288). If the function returns E\_OK, the "Further action" byte shall be set to the retrieved value of FurtherActionByte. If the function returns E\_NOT\_OK, the "Further action" byte shall be set according to [SWS\_DoIP\_00082], [SWS\_DoIP\_00083] or

If a DoIP message with payload Type 0x0004 is received on a configured

The payload data structure of a routing activation request message shall be

External test equipment address information

Reserved and OEM specific data

If a DoIP message with payload Type 0x0005 is not received on a configured

Note: That means that it is also not allowed to receive this payload type on a UDP

DoIPTCPConnection the message shall be discarded. ⌋ (SRS\_Eth\_00084)

Request Message with payload type 0x0005 shall be either exactly 7 or 11.

Item Position (Byte) Length (Byte)

[SWS\_DoIP\_00089]⌈

⌋ ( SRS\_Eth\_00026)

[SWS\_DoIP\_00291]⌈

[SWS\_DoIP\_00084]. ⌋ (SRS\_Eth\_00026)

[SWS\_DoIP\_00293]⌈

⌋ (SRS\_Eth\_00025)

[SWS\_DoIP\_00101]⌈

[SWS\_DoIP\_00117]⌈

⌋ ( SRS\_Eth\_00084)

connection,

**7.3.2.3 Routing activation**

supported as described in [Table 7:](#page-33-1)

value of the "VIN/GID status" byte shall be 0x00.

DoIPUDPConnection, the message shall be discarded.

<span id="page-33-0"></span>**7.3.2.3.1 Routing activation request (payload type 0x0005)**

Source address 0 2 Activation Type 2 1

Reserved by the ISO (0x00000000) 3 4 OEM specific 7 4

<span id="page-33-1"></span>**Table 7: Routing activation request message payload data**

35 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

If the amount of registered connections is smaller than the configured DoIPMaxTesterConnections, the DoIP module shall proceed with the message as described in SWS\_DoIP\_00108 otherwise an alive check request shall be sent to all

message the DoIP module shall continue with SWS\_DoIP\_00107.

If a routing activation request message is received with a valid DoIP header, the DoIP module shall process further to SWS\_DoIP\_00103, if the field "Source address"

If a routing activation request message is received with a valid "Source address" but the connection this Routing activation was received on is already registered to another source address, the DoIP module shall send a routing activation response message (see chapter [7.3.2.3.2\)](#page-36-0) on the same connection the request was received on, with the routing activation response code set to 0x02. Additionally the socket

If a routing activation request message is received with a "Source address" that does not match a configured DoIPTesterSA, the routing activation response message (see chapte[r7.3.2.3.2\)](#page-36-0) shall be sent on the same connection as the received request with the routing activation response code 0x00. Additionally the socket connection shall

The DoIP module shall always continue with processing as defined in SWS\_DOIP\_00105, either if the received "Source Address" is already registered to a connection as described in SWS\_DoIP\_00002 and it is the same socket connection this routing activation request was received on, or if the received "Source Address" is

If the received "Source Address" is already registered to another connection, belonging to the same DoIPInterface, an alive check request to this connection shall be triggered as described in chapter [7.3.2.4.1](#page-37-0) and it shall be waiting for the alive check response message or until the time configured in parameter DoIPAliveCheckResponseTimeout expired. If the alive check response was received within the configured time, the DoIP module shall send a routing activation response message with the activation response code set to 0x03 as described in chapter [7.3.2.3.2.](#page-36-0) Additionally the socket connection shall be closed as defined in SWS\_DoIP\_00058. If the "Source Address" is not already registered or the DoIPAliveCheckResponseTimeout expired without receiving an alive check response

connection shall be closed as defined in SWS\_DoIP\_00058.

[SWS\_DoIP\_00102]⌈

⌋ ( SRS\_Eth\_00084)

[SWS\_DoIP\_00106]⌈

⌋ ( SRS\_Eth\_00084)

[SWS\_DoIP\_00104]⌈

⌋ ( SRS\_Eth\_00084)

[SWS\_DoIP\_00103]⌈

⌋ ( SRS\_Eth\_00084)

[SWS\_DoIP\_00107]⌈

matches a configured DoIPTesterSA.

be closed as defined in SWS\_DoIP\_00058.

not registered to a connection yet.

⌋ ( SRS\_Eth\_00084, SRS\_Eth\_00083)

[SWS\_DoIP\_00105]{DRAFT} ⌈

36 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

If the DoIPRoutingActivationAuthenticationCallback returns DOIP\_E\_PENDING the DoIP module shall trigger the callback at next DoIP\_MainFunction call again until something else than DOIP\_E\_PENDING is returned. Additionally the socket connection shall be considered as registered to this DoIPTesterSA without activating

registered connections as described in chapte[r7.3.2.4.1.](#page-37-0) If none of the alive checks times out (i.e. all tester respond with a valid alive check response within the configured DoIPAliveCheckResponseTimeout) the DoIP module shall send a routing activation response message with the activation response code set to 0x01 as described in chapter [7.3.2.3.2.](#page-36-0) Additionally the socket connection shall be closed as defined in SWS\_DoIP\_00058. If at least one of them times out the DoIp module shall

If the "Activation type" bytes matches the DoIPRoutingActivationNumber of one of the DoIPRoutingActivationRef of the "Source Address" (i.e. DoIPTester has a DoIPRoutingActivationRef configured which has the DoIPRoutingActivationNumber

If the "Activation type" bytes do not fulfill the SWS\_DOIP\_00108 requirement, the DoIP module shall send a routing activation response message with the activation response code set to 0x06 as described in chapter [7.3.2.3.2.](#page-36-0) In this case the socket

If an DoIPRoutingActivationAuthenticationCallback is configured for the referenced DoIPRoutingActivation, the DoIP module shall call this callback (for the signature see <User>\_DoIPRoutingActivationAuthentication, SWS\_DoIP\_00049). If the DoIPRoutingActivationAuthenticationReqLength is not configured to 0, the DoIP module shall handle additionally the first DoIPRoutingActivationAuthenticationReqLength bytes of the optional field "OEM

If the DoIPRoutingActivationAuthenticationCallback returns with E\_OK the routing activation authentication shall be considered as successful. If the DoIPRoutingActivationAuthenticationResLength is not set to 0 the first DoIPRoutingActivationAuthenticationResLength byte shall be attached in routing activation response message in the field "OEM specific" as described in chapter

close the socket connection and continue as described in SWS\_DoIP\_00108.

equal to "Activation type") the DoIP module shall proceed with SWS\_DoIP\_109.

connection shall be closed as defined in SWS\_DoIP\_00058.

⌋ ( SRS\_Eth\_00084, SRS\_Eth\_00083)

[SWS\_DoIP\_00108]⌈

⌋ ( SRS\_Eth\_00084)

[SWS\_DoIP\_00160]⌈

⌋ ( SRS\_Eth\_00084)

[SWS\_DoIP\_00109]⌈

⌋ ( SRS\_Eth\_00084)

[SWS\_DoIP\_00161]⌈

⌋ ( SRS\_Eth\_00084)

[SWS\_DoIP\_00110]⌈

⌋ ( SRS\_Eth\_00084)

specific".

[7.3.2.3.2.](#page-36-0)

the routing.

37 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

If the DoIPRoutingActivationAuthenticationCallback returns something else (e.g. E\_NOT\_OK) the DoIP module shall send a routing activation response message with the activation response code set to 0x04 as described in chapter [7.3.2.3.2](#page-36-0) and the socket connection shall be considered as registered to this DoIPTesterSA without

If a DoIPRoutingActivationConfirmationCallback is configured for the referenced DoIPRoutingActivation, the DoIp module shall call this callback (for the signature see <User>\_DoIPRoutingActivationConfirmation, SWS\_DoIP\_00048). If the DoIPRoutingActivationConfirmationReqLength is not configured to 0, the DoIP module shall handle additionally the last DoIPRoutingActivationConfirmationReqLength bytes of the optional field "OEM specific". If the Callback returns with E\_OK the routing activation confirmation shall be considered as successful and if the DoIPRoutingActivationConfirmationResLengthis not set to 0, the last DoIPRoutingActivationConfirmationResLength bytes shall be attached in routing activation response message in the field "OEM specific" as described in chapter

If the DoIPRoutingActivationConfirmationCallback returns DOIP\_E\_PENDING, the DoIP module shall send a routing activation response message once with the

If the DoIPRoutingActivationConfirmationCallback returns E\_NOT\_OK, the DoIP module shall send a routing activation response message with the activation response code set to 0x05 as described in chapter 7.3.2.3.2 and the socket

If no response was sent because of the before mentioned checks this DoIPRoutingActivation is confirmed, authorized and valid so the DoIP module shall send a routing activation response message with the activation response code set to 0x10 as described in chapter [7.3.2.3.2](#page-36-0) and the socket connection shall be considered as registered to this DoIPTesterSA and enable the routing for this routing activation. From now on the routing to the configured DoIPTargetAdressRef are active and valid so the diagnostic request messages related to the specified DoIPTargetAdress

activation response code set to 0x11 as described in chapter 7.3.2.3.2.

connection shall be closed as defined in SWS\_DoIP\_00058.

<span id="page-36-0"></span>**7.3.2.3.2 Routing activation response (payload type 0x0006)**

received via this socket connection are active.

[SWS\_DoIP\_00111]⌈

activating the routing. ⌋ ( SRS\_Eth\_00084)

[SWS\_DoIP\_00112]⌈

[7.3.2.3.2.](#page-36-0)

⌋ ( SRS\_Eth\_00084)

[SWS\_DoIP\_00114]⌈

⌋ ( SRS\_Eth\_00084)

[SWS\_DoIP\_00274]⌈

⌋ ( SRS\_Eth\_00084)

[SWS\_DoIP\_00113]⌈

⌋ ( SRS\_Eth\_00084)

38 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

The payload data structure of a routing activation response message shall be

External test equipment address information

Routing activation status information

The "Logical Address Tester" field shall be set to the Tester SA the according routing

The "Logical Address DoIP entity" shall be set to the configured parameter

The "Routing activation response code shall be set according to the response

The "OEM specific" field shall be filled with the optional values as defined in chapter 7.3.2.2.1. if the according DoIPRoutingActivationAuthenticationResLength and/or

If the DoIP module needs to send a alive check request, it shall have no payload data

After sending an alive check request the DoIP module shall wait the configured time DoIPAliveCheckResponseTimeout to receive a valid alive check response as described in chapter [7.3.2.4.2.](#page-38-0) If it does not receive an alive check response, the socket connection on which the alive check request was sent shall be closed as

but only the generic DoIP header and the payload type set 0x0007.

Item Position (Byte) Length (Byte)

Logical Address Tester 0 2

Logical address of DoIP entity 2 2 Routing activation response code 4 1 Reserved by ISO (0x00000000) 5 4 OEM specific 9 4

<span id="page-37-1"></span>**Table 8: Routing activation response message payload data**

activation request message was received from.

conditions specified in chapte[r7.3.2.3.1.](#page-33-0)

DoIPRoutingActivationConfirmationResLength is used.

<span id="page-37-0"></span>**7.3.2.4.1 Alive check request (payload type 0x0007)**

supported as described in [Table 8:](#page-37-1)

[SWS\_DoIP\_00116]⌈

⌋ ( SRS\_Eth\_00084)

[SWS\_DoIP\_00118]⌈

DoIPLogicalAddress. ⌋ ( SRS\_Eth\_00084)

[SWS\_DoIP\_00119]⌈

⌋ ( SRS\_Eth\_00084)

[SWS\_DoIP\_00120]⌈

⌋ ( SRS\_Eth\_00084)

**7.3.2.4 Alive check**

[SWS\_DoIP\_00139]⌈

⌋ (SRS\_Eth\_00083)

[SWS\_DoIP\_00140]⌈

⌋ ( SRS\_Eth\_00083)

described in SWS\_DoIP\_00058.

39 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

Diagnostic Power Mode

The payload data structure of a diagnostic power mode information response shall be

<span id="page-38-0"></span>**7.3.2.4.2 Alive check response (payload type 0x0008)**

<span id="page-38-3"></span>**Table 9: Alive check response message payload data**

described in [Table 9:](#page-38-3)

[SWS\_DoIP\_00141]⌈

in SWS\_DoIP\_00058. ⌋ ( SRS\_Eth\_00083)

**7.3.2.5 Node information**

[SWS\_DoIP\_00090]⌈

⌋ (SRS\_Eth\_00080)

[SWS\_DoIP\_00091]⌈

⌋ ( SRS\_Eth\_00080)

[SWS\_DoIP\_00092]⌈

⌋ ( SRS\_Eth\_00080)

the configured DoIPUDPConnection.

supported as described in [Table 10:](#page-39-2)

connection.

The payload data structure of a alive check response message shall be supported as

External test equipment address information

If the received Alive check response field "SourceAddress" matches the registered Source Address of the socket connection the response was received on, the DoIP module shall do nothing. Otherwise it shall close the socket connection as described

Note: The alive check response can always be sent (not only after an according

If a DoIP message with payload Type 0x4003 is not received on a configured

Note: This means also that it is not allowed to receive this payload type on a TCP

The expected payload length (see SWS\_DoIP\_00019) for diagnostic power mode

After a valid Diagnostic power mode request message, the DoIP module shall send a Diagnostic Power mode information response message (see chapter [7.3.2.5.2\)](#page-38-2) on

information request message with payload type 0x4003 shall be exactly 0.

<span id="page-38-2"></span>**7.3.2.5.2 Diagnostic power mode information response (payload type 0x4004)**

Item Position (Byte) Length (Byte)

Diagnostic power mode 0 1

request): With this method the test equipment can reset the inactivity time.

<span id="page-38-1"></span>**7.3.2.5.1 Diagnostic power mode information request (payload type 0x4003)**

DoIPUDPConnection the message shall be discarded.

Item Position (Byte) Length (Byte)

Source address 0 2

40 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

The "Node Type" byte of a diagnostic entity status response message shall contain the configured DoIPNodeType, whereas DOIP\_GATEWAY shall be represented by

<span id="page-39-2"></span>**Table 10: Diagnostic power mode information response message payload data**

<span id="page-39-0"></span>**7.3.2.5.3 Diagnostic entity status request (payload type 0x4001)**

request message with payload type 0x4001 shall be exactly 0.

<span id="page-39-1"></span>**7.3.2.5.4 Diagnostic entity status response (payload type 0x4002)**

Node Type 0 1 Max open sockets 1 1 Currently open socket 2 1 Max. data size 3 4

<span id="page-39-3"></span>**Table 11: Diagnostic entity status response message payload data**

0x00 and DOIP\_NODE shall be represented by 0x01.

DoIPUDPConnection the message shall be discarded.

The "Diagnostic Power Mode" byte of diagnostic power mode information response message contains the 1 Byte value retrieved by a call to the configured DoIPPowerModeCallback (for the signature see <User>DoIPGetPowerModeStatus, SWS\_DoIP\_00047). If the function returns E\_OK, the "Diagnostic Power Mode" shall be set to the retrieved value of PowerStateReady, otherwise it shall be set to 0x00 to

If a DoIP message with payload Type 0x4001 is not received on a configured

Note: This means also that it is not allowed to receive this payload type on a TCP

The expected payload length (see SWS\_DoIP\_00019) for diagnostic entity status

After a valid Diagnostic entity status request message, the DoIP module shall send a Diagnostic entity status response message (see chapter [7.3.2.5.4\)](#page-39-1) on the configured

The payload data structure of a diagnostic entity status response message shall be

DoIP Entity Status Response

Item Position (Byte) Length (Byte)

[SWS\_DoIP\_00093]⌈

⌋ ( SRS\_Eth\_00080)

[SWS\_DoIP\_00094]⌈

⌋ (SRS\_Eth\_00082)

[SWS\_DoIP\_00095]⌈

⌋ ( SRS\_Eth\_00082)

[SWS\_DoIP\_00096]⌈

DoIPUDPConnection. ⌋ ( SRS\_Eth\_00082)

[SWS\_DoIP\_00097]⌈

⌋ ( SRS\_Eth\_00082)

supported as described in [Table 11:](#page-39-3)

connection.

indicate that the power mode is not ready.

41 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

The "Max open sockets" byte of a diagnostic entity status response message shall contain the configured DoIPMaxTesterConnections. This parameter represents the maximum number of concurrent TCP\_DATA sockets allowed with this DoIP entity, excluding the reserve socket required for socket handling as defined in the ISO

The "Currently open sockets" byte of a diagnostic entity status response message shall contain the currently active connections, based on the information described in

The "Max data size" bytes are only supported if the configuration parameter DoIPEntityStatusMaxByteFieldUse is set to TRUE. In this case, the diagnostic entity status response message shall contain the configured DoIPMaxRequestBytes in the

For enhanced diagnostic as well as for emissions related diagnostic communication, the DoIP module uses the same diagnostic message structure and payload types. Additionally it provides an acknowledge mechanism to provide early feedback to the tester wether the diagnostic message was received and successfully received for the

The payload data structure of a diagnostic message shall be supported as described

Logical address information

Diagnostic message data

If a DoIP message with payload Type 0x8001 is not received on a configured

Note: This means also that it is not allowed to receive this payload type on a UDP

<span id="page-40-0"></span>**7.3.2.6.1 Diagnostic message (for request and response) (payload type 0x8001)**

Item Position (Byte) Length (Byte)

Source address 0 2 Target address 2 2

User data 4 …

DoIPTcpConnection the message shall be discarded.

[SWS\_DoIP\_00098]⌈

13400-2 standard. ⌋ ( SRS\_Eth\_00082)

[SWS\_DoIP\_00099]⌈

SWS\_DoIP\_00002. ⌋ ( SRS\_Eth\_00082)

[SWS\_DoIP\_00100]⌈

"Max data size" field. ⌋ ( SRS\_Eth\_00082)

in [Table 12:](#page-40-1)

[SWS\_DoIP\_00121]⌈

⌋ (SRS\_Eth\_00027)

connection.

**7.3.2.6 Diagnostic Message**

internal ECU or sent out to the target network.

<span id="page-40-1"></span>**Table 12: Diagnostic message payload data**

42 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

The expected payload length (see SWS\_DoIP\_00019) for diagnostic messages with

If the DoIP module receives a diagnostic message with a "Source Address" (equals DoIPTesterSA) which is not registered on an established socket connection, the DoIP modules shall send a diagnostic message negative acknowledge message with the diagnostic message negative acknowledge code set to 0x02 as described in chapter [7.3.2.6.3.](#page-43-1) Additionally the socket connection shall be closed as described in

If the DoIP module receives a diagnostic message with a "Target Addess" (equals DoIPTargetAdressValue) which is not connected via DoIPRoutingActivationRef and DoIPTargetAdressRef to the received valid DoIPTesterSA, than the DoIP module shall send a diagnostic message negative acknowledge message with the diagnostic message negative acknowledge code set to 0x03 as described in chapter [7.3.2.6.3.](#page-43-1)

If the DoIP module receives a diagnostic message with the payload data length in the DoIP header is set to a value bigger than DoIPMaxRequestBytes-4, than the DoIP module shall send a diagnostic message negative acknowledge message with the diagnostic message negative acknowledge code set to 0x04 as described in

If the DoIP module receives a diagnostic message and SWS\_DoIP\_00125 does not apply but the current buffer size is not sufficient to receive the message, than the DoIP module shall send a diagnostic message negative acknowledge message with the diagnostic message negative acknowledge code set to 0x05 as described in

Note: This means that the PduR\_DoIPTpStartOfReception is not accepting the

If the DoIP module receives a diagnostic message and the according "TargetAddress" was not activated by routing activation as described in SWS\_DoIP\_00113, the DoIP module shall send a diagnostic message negative acknowledge message with the diagnostic message negative acknowledge code set to 0x06 as described in chapter [7.3.2.6.3.](#page-43-1) Additionally the message shall be

[SWS\_DoIP\_00122]⌈

⌋ ( SRS\_Eth\_00027)

[SWS\_DoIP\_00123]⌈

SWS\_DoIP\_00058. ⌋ ( SRS\_Eth\_00027)

[SWS\_DoIP\_00124]⌈

⌋ ( SRS\_Eth\_00027)

[SWS\_DoIP\_00125]⌈

⌋ ( SRS\_Eth\_00027)

[SWS\_DoIP\_00126]⌈

⌋ ( SRS\_Eth\_00027)

[SWS\_DoIP\_00127]⌈

⌋ ( SRS\_Eth\_00027)

buffer.

discarded.

payload type 0x8001 shall be at least 5 byte.

Additionally the message shall be discarded.

chapte[r7.3.2.6.3.](#page-43-1) Additionally the message shall be discarded.

chapter [7.3.2.6.3.](#page-43-1) Additionally the message shall be discarded.

43 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

Note: The reception and transmission of diagnostic payload data is described more in detail in chapter [7.5,](#page-45-0) the diagnostic communication related part of this specification

The field "User data" of the SWS\_DoIP\_00131 message contains the actual

If no negative acknowledge was sent the DoIP module shall evaluate the message and forward the content (i.e. all UDS Data, not the TargetAddress and SourceAddress) to the DoIPPduRRxPdu connected to the received

Note: For how to proceed with the communication please refer to the TCP

If the PduR is not accepting the data totally (for details refer to chapte[r7.5.1\)](#page-46-0), the DoIP module shall send a diagnostic message negative acknowledge message with the diagnostic message negative acknowledge code set to 0x08 as described in

If the PduR accepted all Data, the DoIP module shall send a diagnostic acknowledge

The DoIP module will get a diagnostic response message (i.e DoIP\_TpTransmit or DoIP\_IfTransmit is called with DoIPPduRTxPdu which matches to the DoIPPduRRxPdu that handled the data to the PduR) via the upper layer connection to the PduR, so it has to monitor whether the socket connection the request was received on is still established. If the socket connection has been closed, the response shall be discarded and the DoIP shall return with E\_NOT\_OK in the return

If the DoIP module is called with DoIPPduRTxPdu in the DoIP\_TpTransmit or DoIP\_IfTransmit as described in SWS\_DoIP\_00130 and the according socket connection has not been closed since the reception of the according diagnostic message, the DoIP module shall prepare a diagnostic message via the according socket connection with the message layout as described in [Table 12](#page-40-1) but with the "SourceAddress" set to the DoIPTargetAdressValue of the request and the

TargetAddress/SourceAddress combination as configured in DoIPChannel

chapter [7.3.2.6.3.](#page-43-1) Additionally the message shall be discarded.

[SWS\_DoIP\_00128]⌈

⌋ ( SRS\_Eth\_00027)

[SWS\_DoIP\_00174]⌈

⌋ ( SRS\_Eth\_00027)

[SWS\_DoIP\_00129]⌈

⌋ ( SRS\_Eth\_00027)

[SWS\_DoIP\_00130]⌈

⌋ ( SRS\_Eth\_00027)

[SWS\_DoIP\_00131]⌈

⌋ ( SRS\_Eth\_00027)

[SWS\_DoIP\_00173]⌈

⌋ ( SRS\_Eth\_00027)

value.

communication described in chapter [7.5.1](#page-46-0)

message as described in chapter [7.3.2.6.2.](#page-43-0)

"TargetAddress" set to the DoIPTesterSA.

diagnostic payload data which shall not be modified by DoIP.

44 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

The payload data structure of a diagnostic negative acknowledge message shall be

Logical address information

Note: Because of enhanced diagnostic and emissions related diagnostic communication behavior, several responses to the tester could be sent out before the final response is sent. The DoIP module is not evaluating the content or the amount of responses or requests to the target address. It is just routing the diagnostic data

The payload data structure of a diagnostic acknowledge message shall be supported

Logical address information

Diagnostic message acknowledge information

If the DoIP module needs to send a diagnostic acknowledge message the "Source Address" shall be set to the according "TargetAddress" of the received message (see

If the DoIP module needs to send a diagnostic acknowledge message the "Target Address" shall be set to the according "SourceAddress" of the received message

If the DoIP module needs to send a diagnostic acknowledge message the field "previous diag message" shall be filled with the number of bytes of the original request message as configured in the parameter DoIPNumByteDiagAckNack for the

<span id="page-43-1"></span>**7.3.2.6.3 Diagnostic negative acknowledge message (payload type 0x8003)**

Item Position (Byte) Length (Byte)

Source address 0 2 Target address 2 2

Item Position (Byte) Length (Byte)

<span id="page-43-0"></span>**7.3.2.6.2 Diagnostic acknowledge message (payload type 0x8002)**

Source address 0 2 Target address 2 2

ACK code (0x00) 4 1 Previous diagnostic message 5 …

<span id="page-43-2"></span>**Table 13: Diagnostic acknowledge message payload data**

from SoAd to PduR and back.

as described in [Table 13:](#page-43-2)

[SWS\_DoIP\_00132]⌈

chapter [7.3.2.6.1\)](#page-40-0). ⌋ ( SRS\_Eth\_00027)

[SWS\_DoIP\_00133]⌈

(see chapte[r7.3.2.6.1\)](#page-40-0). ⌋ ( SRS\_Eth\_00027)

[SWS\_DoIP\_00134]⌈

⌋ ( SRS\_Eth\_00027)

DoIPTester the request was received on.

supported as described in [Table 14:](#page-44-1)

45 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

Diagnostic message acknowledge information

If the DoIP module needs to send a diagnostic negative acknowledge message the "Source Address" shall be set to the according "TargetAddress" of the received

If the DoIP module needs to send a diagnostic negative acknowledge message the "Target Address" shall be set to the according "SourceAddress" of the received

If the DoIP module needs to send a diagnostic negative acknowledge message, the "Diagnostic message negative acknowledge code" shall be set to the value specified by the specification item that is triggering the diagnostic negative acknowledge

If the DoIP module needs to send a diagnostic negative acknowledge message the field "previous diag message" shall be filled with the configured number of the original request message as configured in the parameter DoIPNumByteDiagAckNack for the

DoIP messages that are communicated via UDP connection are communicated on the SoAd Interface APIs. So all messages which are received via UDP as described in [Table 2](#page-25-0) and sent via UDP as described in [Table 3](#page-26-2) shall be treated as described in

[SWS\_DoIP\_00197]⌈ If the SoAd calls the DoIP module via the Interface DoIP\_SoAdIfRxIndication, the DoIP module shall copy the message into the internal

Note: Further processing depends on the header information and on the payload type. For details refer to chapter [7.3.2.](#page-26-0) Which messages are expected to be received

Previous diagnostic message 5 …

<span id="page-44-1"></span>**Table 14 Diagnostic negative acknowledge payload data**

4 1

Diagnostic message negative

message (see chapte[r7.3.2.6.1\)](#page-40-0).

message (see chapte[r7.3.2.6.1\)](#page-40-0).

DoIPTester the request was received on.

acknowledge code

[SWS\_DoIP\_00135]⌈

⌋ ( SRS\_Eth\_00027)

[SWS\_DoIP\_00136]⌈

⌋ ( SRS\_Eth\_00027)

[SWS\_DoIP\_00137]⌈

⌋ ( SRS\_Eth\_00027)

[SWS\_DoIP\_00138]⌈

<span id="page-44-0"></span>⌋ ( SRS\_Eth\_00027)

⌋ ( SRS\_Eth\_00024)

this chapter.

**7.4 UDP communication**

UDP buffer for further processing.

on UDP connection is described in [Table 2.](#page-25-0)

message.

46 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

DoIP messages that are communicated via TCP connection are communicated on the SoAd Tp APIs. So all messages which are received via TCP as described in [Table 2](#page-25-0) and sent via TCP as described in [Table 3](#page-26-2) shall be treated as described in

If the DoIP module shall send a DoIP message via UDP it shall call the SoAd\_IfTransmit with the TxPduId set to the SoAd internal TxPduId that is retrieved via the according configured DoIPSoAdUdpTxPduRef, the PduInfoPtr shall contain the length of the message and the pointer to the to be transmitted message buffer

Note: The events that lead to the sending of UDP DoIP messages are described in the rest of the specification. Which DoIP message shall use UDP connection is

If the SoAd calls the DoIP module via the Interface DoIP\_SoAdIfTxConfirmation, the DoIP module shall release the buffer which is related to the received TxPduId.⌋ ()

[SWS\_DoIP\_00286]⌈ DoIP module shall consider the announcement successful and process DoIPVehicleAnnouncementCount if the SoAd calls the DoIP module via the interface DoIP\_SoAdIfTxConfirmation with Result set to E\_OK for the announcement related SoAd\_IfTransmit() call i.e. if E\_NOT\_OK is returned for the

[SWS\_DoIP\_00276]⌈ If the DoIP received more then the configured amount of DoIPMaxUDPRequestPerMessage the DoIP shall sent DoIP NACKs for the

Example1: If the DoIP Tester sends in one UDP message 4 UDP requests but the DoIPMaxUDPRequestPerMessage is set to 2 than the first 2 messages are remembered for further processing, while for the UDP request 3 and 4 a DoIP NACK

Example2: If the DoIP Tester sends in one UDP message 2 UDP requests, the DoIPMaxUDPRequestPerMessage is set to 2 and there is currently still 1 message processed for this tester than the first message is remembered for further processing while for the 2nd DoIP request a DoIP NACK is sent to the DoIP Tester with buffer

last announcement message, it will not be considered an announcement.⌋ ()

Requested Messages that can not be processed⌋ ()

is sent to the DoIP Tester with buffer overflow.

[SWS\_DoIP\_00198]⌈

⌋ ( SRS\_Eth\_00024)

described in [Table 3.](#page-26-2)

[SWS\_DoIP\_00199]⌈

overflow.

this chapter.

<span id="page-45-0"></span>⌋ ( SRS\_Eth\_00027)

**7.5 TCP communication**

and additionally the buffer shall be locked.

47 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

If the DoIP module has received sufficient data to evaluate the DoIP header and the payload type is not diagnostic message the DoIP shall copy all data of this DoIP message to the internal DoIP TCP buffer, lock the according buffer for other TCP

connections and process the DoIP message as described in SWS\_DoIP\_00219.

<span id="page-46-0"></span>**7.5.1 Reception of a TCP DoIP message**

connections and return BUFREQ\_OK.

If the function DoIP\_SoAdTpStartOfReception is called with TpSduLength set to 0, the DoIP module shall fill in the bufferSizePtr the available buffer size in the DoIP for the reception of the TCP message, lock the according buffer for other TCP

Note: The API will be called from SoAd only once per TCP connection, directly when the socket is connected. All the data will be transferred to DoIP via the API

If the function DoIP\_SoAdTpCopyRxData is called at the start of a new DoIP message (e.g. directly after DoIPSoAdTpStartOfReception succeeded or previous DoIP message processed completely) with info.SduLength set to 0 the DoIP module shall return in the parameter bufferSizePtr the length to the maximum necessary

Note: The DoIP module knows internal when a new DoIP message is started because of the DoIP protocol payload length information (see chapter [Generic DoIP](#page-24-1) 

If the function DoIP\_SoAdTpCopyRxData is called at the start of a new DoIP message (e.g. directly after DoIPSoAdTpStartOfReception succeeded or previous DoIP message processed completely) with info.SduLength is not set to 0 and the DoIP TCP buffer is big enough to copy all the data, the DoIP module shall copy the received data to the internal TCP buffer, return the parameter bufferSizePtr set to the

If the function DoIP\_SoAdTpCopyRxData is called at the start of a new DoIP message (e.g. directly after DoIPSoAdTpStartOfReception succeeded or previous DoIP message processed completely) with info.SduLength is not set to 0 and the DoIP TCP buffer is not big enough to copy all the data, the DoIP module shall return

bytes to evaluate the DoIP relevant data for routing of diagnostic data.

available buffer after copying and return BUFREQ\_OK.

[SWS\_DoIP\_00207]⌈

⌋ ( SRS\_Eth\_00024)

[SWS\_DoIP\_00208]⌈

⌋ ( SRS\_Eth\_00024)

[SWS\_DoIP\_00209]⌈

⌋ ( SRS\_Eth\_00024)

[SWS\_DoIP\_00210]⌈

BUFREQ\_E\_NOT\_OK. ⌋ ( SRS\_Eth\_00024)

[SWS\_DoIP\_00214]⌈

⌋ ( SRS\_Eth\_00024)

[header](#page-24-1) [7.3.1\)](#page-24-1).

DoIP\_SoAdTpCopyRxData.

48 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

Note: The length of the DoIP message is encoded in the DoIP header. It has to be considered that after the first DoIP message, there can be more in one single TCP

If the DoIP module has received sufficient data to evaluate the DoIP header, the payload type is diagnostic message and the Routing was already activated for the SourceAddress/TargetAddress combination on this DoIPInterface, the DoIP module shall call the PduR\_DoIPTpStartOfReception with the according id set to the DoIPPduRRxPduId matching the SourceAddress/TargetAddress combination of the diagnostic message on this DoIPInterface, set the info.SduLength to the already received diagnostic data, set the info->SduDataPtr to the buffer containing the received diagnostic data and set the TpSduLength to the total size of the diagnostic

Note: For the SourceAddress/TargetAddress combinations refer to configuration

If PduR\_DoIPTpStartOfReception returns BUFREQ\_OK the reception was accepted and the DoIP module shall forward already received data of the diagnostic message

If PduR\_DoIPTpStartOfReception returns BUFREQ\_OK the reception was accepted and the DoIP shall forward all subsequent calls to DoIP\_SoAdTpCopyRxData directly

At the end of the copy procedure via PduR\_DoIPTpCopyRxData to PduR, the DoIP module has to modify the available buffer size pointer returned to SoAd in order to

If the buffer size reported by PduR\_DoIPTpStartOfReception does not suffice for already received data, DoIP shall abort the reception and call

If PduR\_DoIPTpStartOfReception returns BUFREQ\_E\_NOT\_OK or BUFREQ\_E\_OVFL, the DoIP module shall react as described in SWS\_DoIP\_00174

to PduR\_DoIPTpCopyRxData until all diagnostic data was handed to the PduR.

to the upper layer by subsequent calls to PduR\_DoIPTpCopyRxData.

stream.

[SWS\_DoIP\_00212]{DRAFT} ⌈

message extracted from DoIP Header.

⌋ ( SRS\_Eth\_00024)

container DoIPChannel.

[SWS\_DoIP\_00260]⌈

⌋ (SRS\_Eth\_00024)

[SWS\_DoIP\_00218]⌈

⌋ ( SRS\_Eth\_00024)

[SWS\_DoIP\_00259]⌈

⌋ (SRS\_Eth\_00024)

[SWS\_DoIP\_00253]⌈

⌋ ( SRS\_Eth\_00024)

[SWS\_DoIP\_00216]⌈

⌋ ( SRS\_Eth\_00024)

[SWS\_DoIP\_00217]⌈

stop before the next DoIP header.

PduR\_DoIPTpRxIndication with E\_NOT\_OK.

and discard all the TCP data until the next DoIP message.

49 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

Note: If the call to SoAd\_TpTransmit returns E\_OK the DoIP module shall consider that the data will be transmitted by subsequent calls to the

If PduR\_DoIPTpCopyRxData returns BUFREQ\_E\_NOT\_OK, the DoIP module shall react as described in SWS\_DoIP\_00174, discard all the TCP data until the next DoIP message and call the PduR\_DoIPTpRxIndication with the according PduId and the

If all diagnostic data was successfully forwarded to the PduR (see SWS\_DoIP\_00216) the DoIP module shall call the PduR\_DoIPTpRxIndication with

If the DoIP module has received with the DoIP\_SoAdTpCopyRxData operations enough data to evaluate the DoIP header and the payload type is not diagnostic message (see SWS\_DoIP\_00214), the DoIP module shall receive via subsequent calls to DoIP\_SoAdTpCopyRxData all data for the DoIP message and process it.

Note: The possible DoIP messages on TCP are described in [Table 2](#page-25-0) and in the

If the function DoIP\_SoAdTpRxIndication is called the DoIp module shall release all data connected to the reception and forward the result to PduR\_DoIPTpRxIndication

Note: The function DoIP\_SoAdTpRxIndication is only called once when the socket is

If the DoIP module is called with DoIP\_TpCancelReceive, the DoIP module shall call the SoAd\_TpCancelReceive function with the RxPduId that is retrieved via the

If the DoIP module needs to send a DoIP message that is not a diagnostic message on the TCP connection, the DoIP shall call the SoAd\_TpTransmit with the TxPduId containing the Id of the according socket, the PduInfoPtr.SduLength set to the size of

result set to E\_NOT\_OK. ⌋ ( SRS\_Eth\_00024)

the according PduId and the result set to E\_OK.

according chapters in this specification.

if a reception for diagnostic message is currently ongoing.

according configured DoIPSoAdTcpRxPduRef.

**7.5.2 Transmission of a TCP DoIP message**

the data to be transmitted and lock the buffer to send.

[SWS\_DoIP\_00221]⌈

⌋ ( SRS\_Eth\_00024)

[SWS\_DoIP\_00219]⌈

⌋ ( SRS\_Eth\_00024)

[SWS\_DoIP\_00200]⌈

⌋ ( SRS\_Eth\_00024)

[SWS\_DoIP\_00258]⌈

[SWS\_DoIP\_00220]⌈

⌋ ( SRS\_Eth\_00024)

DoIP\_SoAdTpCopyTxData.

closed.

<span id="page-48-0"></span>⌋ ()

50 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

If the function DoIP\_TpTransmit or DoIP\_IfTransmit is called and the data package is not allowed according to the current DoIP protocol related information, the DoIP

If the call to SoAd\_TpTransmit returns E\_NOT\_OK the DoIP module shall discard the

If the function DoIP\_SoAdCopyTxData is called after a sucessfull call to SoAd\_TpTransmit, with a valid id and the info.SduLength is set to 0 the DoIP shall return BUFREQ\_OK and set the parameter availableDataPtr to the total available

If the function DoIP\_SoAdCopyTxData is called after a sucessfull call to SoAd\_TpTransmit, with a valid id and the info.SduLength is not set to 0, the DoIP module shall copy the bytes specified in the info.SduLength to the info->SduDataPtr, return BUFREQ\_OK and set the parameter availableDataPtr to the total available

If the function DoIP\_SoAdTpTxConfirmation is called the DoIP module shall release

If the function DoIP\_TpTransmit or DoIP\_IfTransmit is called and the data package is allowed to be sent according to the current DoIP protocol related information, the

1.) If the connection to the SoAd is idle, the DoIP shall call the SoAd\_TpTransmit

2.) If the connection to the SoAd is not idle, the DoIP shall store the transmission request and call SoAd\_TpTransmit according to SWS\_DoIP\_00284 as soon as the

To transmit a DoIP diagnostic message the DoIP shall assemble the DoIP header considering the information of the handed PduInfoPtr.SduLength and call SoAd\_TpTransmit with the TxPduId set to the according PduId of the socket connection and the PduInfoPtr.SduLength set to the sum of the following lengths: DoIP header (8 Byte), the DoIP diagnostic message specific data (4 Byte) and received length of the call to DoIP\_TpTransmit or DoIP\_IfTransmit

data size of the current DoIP message to be transmitted.

data size of the current DoIP message after the copy process.

the buffer related to the id. ⌋ ( SRS\_Eth\_00024)

[SWS\_DoIP\_00223]⌈

[SWS\_DoIP\_00224]⌈

⌋ ( SRS\_Eth\_00024)

[SWS\_DoIP\_00225]⌈

⌋ ( SRS\_Eth\_00024)

[SWS\_DoIP\_00229]⌈

[SWS\_DoIP\_00230]⌈

connection is idle again. ⌋ ( SRS\_Eth\_00024)

[SWS\_DoIP\_00284]⌈

(PduInfoPtr.SduLength). ⌋ (SRS\_Eth\_00024)

module shall return E\_NOT\_OK.

[SWS\_DoIP\_00226]⌈

DoIP module shall return E\_OK.

function according to SWS\_DoIP\_00284.

DoIP message. ⌋ ( SRS\_Eth\_00024)

51 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

If the DoIP module has copied via subsequent calls to DoIP\_SoAdTpCopyTxData for the use case "diagnostic message" all information stored in the DoIP internal buffer,

[SWS\_DoIP\_00279]⌈ If the DoIPPduType of a DoIPPduRTxPdu is DOIP\_IFPDU, the content of the PDU provided by DoIP\_IfTransmit shall be stored completely in the DoIP internal buffer. If the buffer is too small, E\_NOT\_OK shall be returned

Note: If the function SoAd\_TpTransmit returns for the use case "diagnostic message" E\_OK, the DoIP module shall consider that the data will be transmitted by

[SWS\_DoIP\_00228]⌈ If the call to SoAd\_TpTransmit returns for the use case "diagnostic message" E\_NOT\_OK the DoIP module shall discard the DoIP message and, in case the DoIPPduType of the corresponding DoIPPduRTxPdu is DOIP\_TPPDU, call the PduR\_DoIPTpTxConfirmation with result set to E\_NOT\_OK.

If the function DoIP\_SoAdCopyTxData is called after a sucessfull call to SoAd\_TpTransmit for the use case "diagnostic message", with a valid id and the info.SduLength is set to 0 the DoIP shall return BUFREQ\_OK and set the parameter availableDataPtr to the total available data size of the current buffered DoIP message

Note: This means that only the length for the created DoIP header and the diagnostic

If the function DoIP\_SoAdCopyTxData is called after a sucessfull call to SoAd\_TpTransmit for the use case "diagnostic message" with a valid id and the info.SduLength is not set to 0, the DoIP module shall copy the bytes specified in the info.SduLength to the info->SduDataPtr. If the requested bytes are more than in the DoIP internal buffer, the DoIP shall call the PduR\_DoIPTpCopyTxData with the info.SduLength set to the remaining requested data bytes and the info-> SduDataPtr

If the call to PduR\_DoIPTpCopyTxData returns BUFREQ\_OK or all the requested data was part of the DoIP internal buffer, the DoIP module shall return BUFREQ\_OK and set the parameter availableDataPtr to the remaining data size of the DoIP header and diagnostic SourceAddress/TargetAddress if they have not been copied completely or to the remaining data size returned from PduR\_DoIPTpCopyTxData.

SourceAddress/TargetAddress is returned and not the total data length.

set to the position where the PduR shall continue to copy the data.

⌋ ( SRS\_Eth\_00024)

⌋ (SRS\_Eth\_00024)

⌋ ( SRS\_Eth\_00024)

[SWS\_DoIP\_00231]⌈

to be transmitted. ⌋ ( SRS\_Eth\_00024)

[SWS\_DoIP\_00232]⌈

⌋ ( SRS\_Eth\_00024)

[SWS\_DoIP\_00254]⌈

⌋ (SRS\_Eth\_00024)

[SWS\_DoIP\_00233]⌈

subsequent calls to the DoIP\_SoAdTpCopyTxData.

immediately.

52 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

the DoIP module shall forward all subsequent calls to DoIP\_SoAdTpCopyTxData/DoIP\_SoAdTpTxConfirmation for this transmission directly to the PduR using PduR\_DoIPTpCopyTxData/PduR\_DoIPTpTxConfirmation in case the DoIPPduRTxPdu is DOIP\_TPPDU and PduR\_DoIPIfTxConfirmation

If the DoIP module is called with DoIP\_TpCancelTransmit or DoIP\_IfCancelTransmit, the DoIP module shall call the SoAd\_TpCancelTransmit function of the according

*Relevance Related error code Value* 

Development DOIP\_E\_UNINIT 0x01

Development DOIP\_E\_PARAM\_POINTER 0x02

Development DOIP\_E\_INVALID\_PDU\_SDU\_ID 0x03

Development DOIP\_E\_INVALID\_PARAMETER 0x04

Development DOIP\_E\_INIT\_FAILED 0x05

otherwise, and release the internal buffer for this transmission.

⌋ ( SRS\_Eth\_00024)

[SWS\_DoIP\_00257]⌈

<span id="page-51-0"></span>⌋ ( SRS\_Eth\_00024))

<span id="page-51-1"></span>**7.6 Error classification**

**7.6.1 Development Errors**

[SWS\_DoIP\_00148]⌈ Development Error Types

SoAdTxPduId.

*Type or error*

NULL-Pointer on any API call

Wrong Lower Layer (SoaAd) or Upper Layer

(PduRouter) Id received

API call with

**7.6.2 Runtime Errors**

[SWS\_DoIP\_00282]⌈ Runtime Error Types

invalid Parameter

<span id="page-51-2"></span>⌋ ()

DoIP Init service call failure

API service call without module initialization

AUTOSAR CP R19-11

*[hex]*

53 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

*Type of Error Relevance Related Error Code Value [hex]*

*Type of Error Relevance Related Error Code Value [hex]*

Runtime Runtime Runtime Runtime Runtime

Transient Transient Transient Transient Transient

<span id="page-52-0"></span>⌋ ()

⌋ ()

**7.6.3 Transient Faults**

[SWS\_DoIP\_00283]⌈ Transient Fault Types

54 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

0x03-0xFF 0x03-0xFF Reserved

DOIP\_NOT\_READY 0x00 DoIP Power Mode "not ready"

DOIP\_NOT\_SUPPORTED 0x02 DoIP Power Mode "not supported"

DOIP\_READY 0x01 DoIP Power Mode "ready"

The follwing types shall be imported by the DoIP module from the modules given:

ComStack\_Types.h PduIdType

ComStack\_Types.h PduInfoType

ComStack\_Types.h PduLengthType

ComStack\_Types.h RetryInfoType

ComStack\_Types.h TpDataStateType

Std\_Types.h Std\_ReturnType

SoAd.h SoAd\_SoConIdType

Std\_Types.h Std\_VersionInfoType

TcpIp.h TcpIp\_DomainType

TcpIp.h TcpIp\_IpAddrStateType

TcpIp.h TcpIp\_SockAddrType

The following types are contained in the Rte\_DoIP\_Type.h header file, which is

TcpIp.h TcpIp\_IpAddrAssignmentType

SoAd.h SoAd\_SoConModeType

ComStack\_Types.h BufReq\_ReturnType

*Module Header File Imported Type*

<span id="page-53-0"></span>**8 API specification**

<span id="page-53-1"></span>**8.1 Imported types** 

**[SWS\_DoIP\_00020]**⌈

ComStack\_Types

SoAd

Std

TcpIp

⌋()

generated by the RTE generator:

*Name* DoIP\_PowerStateType

**[SWS\_DoIP\_00266]**⌈

*Kind* Type

*Derived from* uint8

*Range*

55 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

ConfirmationCallback.DoIPRoutingActivationConfirmationReqLength)} Elements

*Description* Used for handling of the PowerMode in DoIP entity status requests

*Kind* Array *Element type* uint8

*Kind* Array *Element type* uint8

*Size* {ecuc(DoIP/DoIPConfigSet/DoIPRoutingActivation/DoIPRoutingActivation

*Variation* Name = {ecuc(DoIP/DoIPConfigSet/DoIPRoutingActivation.SHORT-NAME)}

*Kind* Array *Element type* uint8

*Size* {ecuc(DoIP/DoIPConfigSet/DoIPRoutingActivation/DoIPRoutingActivation

*Variation* Name = {ecuc(DoIP/DoIPConfigSet/DoIPRoutingActivation.SHORT-NAME)}

AuthenticationCallback.DoIPRoutingActivationAuthenticationResLength)} Elements

{ecuc(DoIP/DoIPConfigSet/DoIPInterface/DoIPRoutingActivation/DoIPRouting ActivationAuthenticationCallback.DoIPRoutingActivationAuthenticationReqLength)}

*Variation* Name = {ecuc(DoIP/DoIPConfigSet/DoIPInterface/DoIPRoutingActivation.SHORT-

*Variation* --

**[SWS\_DoIP\_00267]**⌈

⌋()

*Size*

*Description* --

*Available* 

⌋()

*Available via* Rte\_DoIP\_Type.h

Elements

NAME)}

*via* Rte\_DoIP\_Type.h

*via* Rte\_DoIP\_Type.h

**[SWS\_DoIP\_00269]**⌈

*Description* --

**[SWS\_DoIP\_00268]**⌈

*Description* --

*Available* 

⌋()

*Name* AuthenticationReqDataType\_{Name}

*Name* AuthenticationResDataType\_{Name}

*Name* ConfirmationReqDataType\_{Name}

56 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

*Description* Used to get the OEM specific Further Action Byte for the DoIP vehicle identification

*Range* 0x11..0xFF -- Available for additional OEM-specific use

response/vehicle announcement.

**Tags:**atp.Status=obsolete

*Available* 

⌋()

*via* Rte\_DoIP\_Type.h

*via* Rte\_DoIP\_Type.h

**[SWS\_DoIP\_00271]**{OBSOLETE} ⌈

*On transition value* --

*Description* --

*Name* DoIP\_FurtherActionByteType

**[SWS\_DoIP\_00287]**⌈

*Kind* Type

*from* uint8

*Variation* --

*Derived* 

*Name* ConfirmationResDataType\_{Name}

*Kind* Array *Element type* uint8

*Size* {ecuc(DoIP/DoIPConfigSet/DoIPRoutingActivation/DoIPRoutingActivation

*Variation* Name = {ecuc(DoIP/DoIPConfigSet/DoIPRoutingActivation.SHORT-NAME)}

*Name* DoIP\_ActivationLineType (obsolete)

*Initial mode* DOIP\_ACTIVATION\_LINE\_INACTIVE

*Kind* ModeDeclarationGroup

*Category* ALPHABETIC\_ORDER

ConfirmationCallback.DoIPRoutingActivationConfirmationResLength)} Elements

DOIP\_ACTIVATION\_LINE\_ACTIVE --

DOIP\_ACTIVATION\_LINE\_INACTIVE --

**[SWS\_DoIP\_00270]**⌈

*Description* --

*Available* 

⌋()

*Modes*

⌋()

57 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

*Available* 

⌋ ()

<span id="page-56-0"></span>⌋(SRS\_Eth\_00026)

*via* Rte\_DoIP\_Type.h

**8.2 Type definitions**

**8.2.1 DoIP\_ConfigType** 

*Name* DoIP\_ConfigType

Implementation specific

*Description* Configuration data structure of the DoIP module

<span id="page-56-3"></span>This chapter contains a list of functions provided to upper layer modules.

Std\_ReturnType DoIP\_TpTransmit (

const PduInfoType\* PduInfoPtr

PduIdType TxPduId,

*Type* --

**[SWS\_DoIP\_00025]**⌈

*Kind* Structure

*Available via* DoIP.h

**8.3 Function definitions**

**8.3.1 DoIP\_TpTransmit**

*Service Name* DoIP\_TpTransmit

)

**[SWS\_DoIP\_00022]**⌈

*Service ID [hex]* 0x49

*Sync/Async* Synchronous

*Syntax*

*Elements*

<span id="page-56-2"></span>⌋()

[SWS\_DoIP\_00272]⌈ The value of DOIP\_E\_PENDING shall be 0x10.

<span id="page-56-1"></span>The following Data Types shall be used for the functions defined in this specification.

*Comment* The content of the configuration data structure is implementation specific

58 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

Std\_ReturnType DoIP\_TpCancelTransmit (

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

PduIdType TxPduId

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

Data.

TxPduId Identifier of the PDU to be transmitted

If development error detection is enabled: The function shall check that the service DoIP\_Init was previously called. If the check fails, the function shall raise the development error DOIP\_E\_UNINIT. Otherwise, if DET is not enabled, return

If development error detection is enabled: The function shall check if the TxPduId matches a configured DoIPPduRTxPduId. If the check fails the function shall raise the development error DOIP\_E\_INVALID\_PDU\_SDU\_ID. Otherwise, if DET is not

If development error detection is enabled: The function shall check if the PduInfoPtr is not a NULL\_PTR. If the check fails the function shall raise the development error DOIP\_E\_PARAM\_POINTER. Otherwise, if DET is not enabled,

PduInfoPtr Length of and pointer to the PDU data and pointer to Meta

E\_OK: Transmit request has been accepted.

E\_NOT\_OK: Transmit request has not been accepted.

*Parameters (in)*

*Parameters* 

*(inout)* None

*Parameters (out)* None

*Available via* DoIP.h

⌋(SRS\_Eth\_00024)

[SWS\_DoIP\_00162]⌈

[SWS\_DoIP\_00163]⌈

[SWS\_DoIP\_00164]⌈

<span id="page-57-0"></span>return E\_NOT\_OK. ⌋ ()

**[SWS\_DoIP\_00023]**⌈

*Service ID [hex]* 0x4a

*Sync/Async* Synchronous

*Syntax*

enabled, return E\_NOT\_OK. ⌋ ()

**8.3.2 DoIP\_TpCancelTransmit**

*Service Name* DoIP\_TpCancelTransmit

)

E\_NOT\_OK.⌋ ()

*Return value* Std\_Return-

Type

*Description* Requests transmission of a PDU.

E\_OK: Cancellation was executed successfully by the

E\_NOT\_OK: Cancellation was rejected by the destination

59 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

destination module.

E\_OK: Cancellation was executed successfully by the

*Parameters (in)* TxPduId Identification of the PDU to be cancelled.

destination module.

*Description* Requests cancellation of an ongoing transmission of a PDU in a lower layer

If development error detection is enabled: The function shall check that the service DoIP\_Init was previously called. If the check fails, the function shall raise the development error DOIP\_E\_UNINIT. Otherwise, if DET is not enabled, return

If development error detection is enabled: The function shall check if the TxPduId matches a configured DoIPPduRTxPduId. If the check fails the function shall raise the development error DOIP\_E\_INVALID\_PDU\_SDU\_ID. Otherwise, if DET is not

Std\_ReturnType DoIP\_TpCancelReceive (

PduIdType RxPduId

*Parameters (in)* RxPduId Identification of the PDU to be cancelled.

module.

communication module.

*Parameters* 

*(inout)* None

*Parameters (out)* None

*Available via* DoIP.h

⌋(SRS\_Eth\_00024) [SWS\_DoIP\_00166]⌈

[SWS\_DoIP\_00167]⌈

**[SWS\_DoIP\_00024]**⌈

*Service ID [hex]* 0x4c

*(inout)* None

*Parameters (out)* None

*Return value* Std\_Return-

Type

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

*Parameters* 

<span id="page-58-0"></span>enabled, return E\_NOT\_OK. ⌋ ()

**8.3.3 DoIP\_TpCancelReceive**

*Service Name* DoIP\_TpCancelReceive

)

E\_NOT\_OK.

⌋ ()

*Return value* Std\_Return-

Type

E\_NOT\_OK: Cancellation was rejected by the destination

module.

transport protocol module.

*Available via* DoIP.h

⌋(SRS\_Eth\_00024) [SWS\_DoIP\_00169]⌈

E\_NOT\_OK. ⌋ ()

[SWS\_DoIP\_00170]⌈

**[SWS\_DoIP\_00277]**⌈

*Service ID [hex]* 0x49

*(inout)* None

*Parameters (out)* None

*Available via* DoIP.h

*Return value* Std\_Return-

Type

*Description* Requests transmission of a PDU.

*Parameters (in)*

*Parameters* 

*Sync/Async* Synchronous

*Syntax*

<span id="page-59-0"></span>enabled, return E\_NOT\_OK. ⌋ ()

*Service Name* DoIP\_IfTransmit

)

**8.3.4 DoIP\_IfTransmit**

*Description* Requests cancellation of an ongoing reception of a PDU in a lower layer

If development error detection is enabled: The function shall check that the service DoIP\_Init was previously called. If the check fails, the function shall raise the development error DOIP\_E\_UNINIT. Otherwise, if DET is not enabled, return

If development error detection is enabled: The function shall check if the RxPduId matches a configured DoIPPduRRxPduId. If the check fails the function shall raise the development error DOIP\_E\_INVALID\_PDU\_SDU\_ID. Otherwise, if DET is not

Std\_ReturnType DoIP\_IfTransmit (

const PduInfoType\* PduInfoPtr

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

Data.

TxPduId Identifier of the PDU to be transmitted

PduInfoPtr Length of and pointer to the PDU data and pointer to Meta

E\_OK: Transmit request has been accepted.

E\_NOT\_OK: Transmit request has not been accepted.

PduIdType TxPduId,

60 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

61 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

<span id="page-60-0"></span>⌋(SRS\_Eth\_00024)

**[SWS\_DoIP\_00278]**⌈

*Service ID [hex]* 0x4a

*(inout)* None

*Parameters (out)* None

*Available via* DoIP.h

<span id="page-60-1"></span>⌋(SRS\_Eth\_00024)

**8.3.6 DoIP\_Init**

**[SWS\_DoIP\_00026]**⌈ *Service Name* DoIP\_Init

*Service ID [hex]* 0x01

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

)

*Syntax*

*Return value* Std\_Return-

Type

*Sync/Async* Synchronous

*Syntax*

*Parameters* 

**8.3.5 DoIP\_IfCancelTransmit**

*Service Name* DoIP\_IfCancelTransmit

)

Std\_ReturnType DoIP\_IfCancelTransmit (

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

module.

communication module.

void DoIP\_Init (

destination module.

*Description* Requests cancellation of an ongoing transmission of a PDU in a lower layer

const DoIP\_ConfigType\* DoIPConfigPtr

*Parameters (in)* DoIPConfigPtr Pointer to the configuration data of the DoIP module

E\_OK: Cancellation was executed successfully by the

E\_NOT\_OK: Cancellation was rejected by the destination

*Parameters (in)* TxPduId Identification of the PDU to be cancelled.

PduIdType TxPduId

62 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

If source code for caller and callee of DoIP\_GetVersionInfo is available, the DoIP module should realize DoIP\_GetVersionInfo as a macro, defined in the module's

*Description* This service initializes all global variables of the DoIP module. After return of this

service the DoIP module is operational.

void DoIP\_GetVersionInfo (

*Description* Returns the version information of this module.

Std\_VersionInfoType\* versioninfo

*Parameters (out)* versioninfo Pointer to where to store the version information of this module.

If development error detection is enabled: The function shall check if the versioninfo is not a NULL\_PTR. If the check fails the function shall raise the

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* None

*Available via* DoIP.h

**8.3.7 DoIP\_GetVersionInfo**

*Service Name* DoIP\_GetVersionInfo

)

<span id="page-61-0"></span>⌋(SRS\_Eth\_00024)

**[SWS\_DoIP\_00027]**⌈

*Service ID [hex]* 0x00

*Parameters (in)* None

*Parameters (inout)* None

*Return value* None

*Available via* DoIP.h

[SWS\_DoIP\_00172]⌈

[SWS\_DoIP\_00030]⌈

header file.

⌋ ()

⌋(SRS\_BSW\_00407, SRS\_BSW\_00411)

development error DOIP\_E\_PARAM\_POINTER.

⌋ ((SRS\_BSW\_00323, SRS\_BSW\_00386)

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Syntax*

Indentifier of the DoIP interface for which DoIP\_ActivationLineSwitch

Boolean value acting as input parameter to request active/inactive status of the given DoIP Interface and acts as an output parameter

This function is to be used by integrators to inform the DoIP implementation about

the status of the activation line of a DoIP interface with given InterfaceId.

[SWS\_DoIP\_00285]⌈ If development error detection is enabled: The function shall check that the service DoIP\_Init was previously called. If the check fails, the

If development error detection is enabled DoIP\_ ActivationLineSwitch (InterfaceId,\*Active) shall check if interface identified by InterfaceId actually exists and DoIPInterfaceActLineCtrl is set to TRUE. If the check fails, the function shall

63 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

If development error detection is enabled call to DoIP\_ ActivationLineSwitch shall check if the interface identified by InterfaceId actually exists. If the check fails, the

function shall raise the development error DOIP\_E\_INVALID\_PARAMETER.

<span id="page-62-0"></span>**8.3.8 DoIP\_ActivationLineSwitch**

*Service Name* DoIP\_ActivationLineSwitch (draft)

void DoIP\_ActivationLineSwitch (

function is called.

indicating the activation line status.

uint8 InterfaceId ,

boolean active

**Tags:**atp.Status=draft

function shall raise the development error DOIP\_E\_UNINIT.

raise the development error DOIP\_E\_INVALID\_PARAMETER.

**[SWS\_DoIP\_91000]**{DRAFT} ⌈

)

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

⌋()

⌋ ()

⌋ ()

⌋ ()

*(inout)* active

*(out)* None

*Return value* None

*Available via* DoIP.h

[SWS\_DoIP\_00302]{DRAFT} ⌈

[SWS\_DoIP\_00303]{DRAFT} ⌈

*(in)*

*[hex]* 0x0e

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

Interface Id

64 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

In AUTOSAR, the functions a module provides to layers which are placed below the module in the AUTOSAR software layer model, are called 'call-back functions'.

If development error detection is enabled DoIP\_ TriggerVehicleAnnouncement shall check if the interface identified by InterfaceId is configured with DoIPInterfaceActLineCtrl set to FALSE. If the check fails the function shall raise the

If development error detection is enabled call to DoIP\_ TriggerVehicleAnnouncement shall check if the interface identified by InterfaceId actually exists. If the check fails,

the function shall raise the development error DOIP\_E\_INVALID\_PARAMETER.

<span id="page-63-0"></span>**8.3.9 DoIP\_ TriggerVehicleAnnouncement**

*Service Name* DoIP\_TriggerVehicleAnnouncement (draft)

uint8 interfaceID

void DoIP\_TriggerVehicleAnnouncement (

*Parameters (in)* interfaceID Indentifier of the DoIP interface for which DoIP\_TriggerVehicle Announcement is called.

DoIP interfaces with given InterfaceId.

**Tags:**atp.Status=draft

development error DOIP\_E\_INVALID\_PARAMETER.

This function is used to notify the DoIP module to start vehicle announcement for

**[SWS\_DoIP\_91002]**{DRAFT} ⌈

)

*Sync/Async* Asynchronous

*Reentrancy* Non Reentrant

*Service ID [hex]* 0x0d

*(inout)* None

*(out)* None

*Return value* None

*Available via* DoIP.h

[SWS\_DoIP\_00304]{DRAFT} ⌈

[SWS\_DoIP\_00305]{DRAFT} ⌈

**8.4 Call-back notifications**

*Syntax*

*Parameters* 

*Parameters* 

*Description*

⌋()

⌋ ()

<span id="page-63-1"></span>⌋ ()

65 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

*Parameters* available Indicates the remaining number of bytes that are available in the upper

bytes from the current data copy position.

Generally, a software entity A (DoIP), which, in order to be informed about some event C in software entity B (SoAd), is registered as interested in event C at software entity B by calling a register mechanism B provides, and is called by entity B if event

This chapter contains a list of Call-Back functions which are called by the lower layer

BufReq\_ReturnType DoIP\_SoAdTpCopyTxData (

id Identification of the transmitted I-PDU.

the SduDataPtr may be a NULL\_PTR.

data after transmission problems.

element.

Provides the destination buffer (SduDataPtr) and the number of bytes to be copied (SduLength). If not enough transmit data is available, no data is copied by the upper layer module and BUFREQ\_E\_BUSY is returned. The lower layer module may retry the call. An SduLength of 0 can be used to indicate state changes in the retry parameter or to query the current amount of available data in the upper layer module. In this case,

This parameter is used to acknowledge transmitted data or to retransmit

If the retry parameter is a NULL\_PTR, it indicates that the transmit data can be removed from the buffer immediately after it has been copied. Otherwise, the retry parameter must point to a valid RetryInfoType

If TpDataState indicates TP\_CONFPENDING, the previously copied data must remain in the TP buffer to be available for error recovery. TP\_ DATACONF indicates that all data that has been copied before this call is confirmed and can be removed from the TP buffer. Data copied by this API call is excluded and will be confirmed later. TP\_DATARETRY indicates that this API call shall copy previously copied data in order to recover from an error. In this case TxTpDataCnt specifies the offset in

C occurs.

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*(inout)* None

*(in)*

*[hex]* 0x43

<span id="page-64-0"></span>SoAd module.

**[SWS\_DoIP\_00031]**⌈

**8.4.1 DoIP\_SoAdTpCopyTxData**

*Name* DoIP\_SoAdTpCopyTxData

)

*Sync/Async* Synchronous

info

retry

*Reentrancy* Reentrant

PduIdType id,

const PduInfoType\* info, const RetryInfoType\* retry, PduLengthType\* availableDataPtr

66 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

*(out)* DataPtr layer module's Tx buffer. availableDataPtr can be used by TP modules

this call later on. No data has been copied.

If development error detection is enabled: The function shall check that the service DoIP\_Init was previously called. If the check fails, the function shall raise the development error DOIP\_E\_UNINIT. Otherwise, if DET is not enabled, return

If development error detection is enabled: The function shall check if the id matches a configured DoIPSoAdTcpTxPduId. If the check fails the function shall raise the development error DOIP\_E\_INVALID\_PDU\_SDU\_ID. Otherwise, if DET is not

If development error detection is enabled: The function shall check that neither the info nor the availableDataPtr are a NULL\_PTR. If the check fails the function shall raise the development error DOIP\_E\_PARAM\_POINTER. Otherwise, if DET is

If development error detection is enabled: The function shall check if the retry is a NULL\_PTR. If the check fails the function shall raise the development error DOIP\_E\_INVALID\_PARAMETER. Otherwise, if DET is not enabled, return

size of the following CFs.

as requested.

*Return value*

*Description*

*Available* 

⌋ ()

⌋ ()

⌋ ()

⌋ ()

*via* DoIP.h

⌋(SRS\_Eth\_00024) [SWS\_DoIP\_00175]⌈

BUFREQ\_E\_NOT\_OK.

[SWS\_DoIP\_00176]⌈

[SWS\_DoIP\_00177]⌈

[SWS\_DoIP\_00178]⌈

BUFREQ\_E\_NOT\_OK.

enabled, return BUFREQ\_E\_NOT\_OK.

not enabled, return BUFREQ\_E\_NOT\_OK.

BufReq\_- Return-Type

that support dynamic payload lengths (e.g. FrIsoTp) to determine the

BUFREQ\_OK: Data has been copied to the transmit buffer completely

BUFREQ\_E\_NOT\_OK: Data has not been copied. Request failed.

This function is called to acquire the transmit data of an I-PDU segment (N-PDU). Each call to this function provides the next part of the I-PDU data unless retry->Tp DataState is TP\_DATARETRY. In this case the function restarts to copy the data beginning at the offset from the current position indicated by retry->TxTpDataCnt. The size of the remaining data is written to the position indicated by availableDataPtr.

BUFREQ\_E\_BUSY: Request could not be fulfilled, because the required amount of Tx data is not available. The lower layer module may retry

67 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

<span id="page-66-0"></span>**8.4.2 DoIP\_SoAdTpTxConfirmation**

*Service Name* DoIP\_SoAdTpTxConfirmation

)

PduIdType id,

void DoIP\_SoAdTpTxConfirmation (

id Identification of the transmitted I-PDU.

result Result of the transmission of the I-PDU.

*Description* This function is called after the I-PDU has been transmitted on its network, the result indicates whether the transmission was successful or not.

If development error detection is enabled: The function shall check that the service DoIP\_Init was previously called. If the check fails, the function shall raise the

If development error detection is enabled: The function shall check if the id matches a configured DoIPSoAdTcpTxPduId. If the check fails the function shall raise the

If development error detection is enabled: The function shall check if the result is valid. If the check fails the function shall raise the development error

Std\_ReturnType result

**[SWS\_DoIP\_00032]**⌈

*[hex]* 0x48

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*(inout)* None

*(out)* None

*Return value* None

*Available via* DoIP.h

development error DOIP\_E\_UNINIT.

development error DOIP\_E\_INVALID\_PDU\_SDU\_ID.

⌋(SRS\_Eth\_00024) [SWS\_DoIP\_00180]⌈

[SWS\_DoIP\_00181]⌈

[SWS\_DoIP\_00182]⌈

DOIP\_E\_INVALID\_PARAMETER.

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(in)*

⌋ ()

⌋ ()

⌋ ()

68 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

If development error detection is enabled: The function shall check if the id matches a configured DoIPSoAdTcpRxPduId. If the check fails the function shall raise the development error DOIP\_E\_INVALID\_PDU\_SDU\_ID. Otherwise, if DET is not

<span id="page-67-0"></span>**8.4.3 DoIP\_SoAdTpCopyRxData**

*Name* DoIP\_SoAdTpCopyRxData

)

*Sync/Async* Synchronous

info

bufferSize

BufReq\_- Return-Type

occurred.

*Reentrancy* Reentrant

PduIdType id,

const PduInfoType\* info, PduLengthType\* bufferSizePtr

BufReq\_ReturnType DoIP\_SoAdTpCopyRxData (

id Identification of the received I-PDU.

case, the SduDataPtr may be a NULL\_PTR.

Ptr Available receive buffer after data has been copied.

BUFREQ\_OK: Data copied successfully

If development error detection is enabled: The function shall check that the service DoIP\_Init was previously called. If the check fails, the function shall raise the development error DOIP\_E\_UNINIT. Otherwise, if DET is not enabled, return

Provides the source buffer (SduDataPtr) and the number of bytes to be copied (SduLength). An SduLength of 0 can be used to query the current amount of available buffer in the upper layer module. In this

BUFREQ\_E\_NOT\_OK: Data was not copied because an error

This function is called to provide the received data of an I-PDU segment (N-PDU) to the upper layer. Each call to this function provides the next part of the I-PDU data. The size of the remaining buffer is written to the position indicated by bufferSizePtr.

**[SWS\_DoIP\_00033]**⌈

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Return value*

*Description*

*Available via* DoIP.h

⌋(SRS\_Eth\_00024) [SWS\_DoIP\_00183]⌈

BUFREQ\_E\_NOT\_OK.

[SWS\_DoIP\_00036]⌈

enabled, return BUFREQ\_E\_NOT\_OK.

*(out)*

⌋ ()

⌋ ()

*(inout)* None

*(in)*

*[hex]* 0x44

69 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

aborted. bufferSizePtr remains unchanged.

reception is aborted. bufferSizePtr remains unchanged.

This function is called at the start of receiving an N-SDU. The N-SDU might be fragmented into multiple N-PDUs (FF with one or more following CFs) or might consist of a single N-PDU (SF). The service shall provide the currently available

If development error detection is enabled: The function shall check that neither the info nor the bufferSizePtr are a NULL\_PTR. If the check fails, the function shall raise the development error DOIP\_E\_PARAM\_POINTER. Otherwise, if DET is not

BufReq\_ReturnType DoIP\_SoAdTpStartOfReception (

Pointer to a PduInfoType structure containing the payload data (without protocol information) and payload length of the first frame or single frame of a transport protocol I-PDU reception, and the MetaData related to this PDU. If neither first/single frame data nor MetaData are available, this

Available receive buffer in the receiving module. This parameter will be used to compute the Block Size (BS) in the transport protocol module.

BUFREQ\_OK: Connection has been accepted. bufferSizePtr indicates the available receive buffer; reception is continued. If no buffer of the requested size is available, a receive buffer size of 0 shall be indicated

BUFREQ\_E\_NOT\_OK: Connection has been rejected; reception is

BUFREQ\_E\_OVFL: No buffer of the required length can be provided;

[SWS\_DoIP\_00184]⌈

**[SWS\_DoIP\_00037]**⌈

)

*Sync/Async* Synchronous

info

TpSdu

buffer SizePtr

BufReq\_- Return-Type

*Reentrancy* Reentrant

<span id="page-68-0"></span>⌋ ()

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Return value*

*Description*

*(out)*

*(inout)* None

*(in)*

*[hex]* 0x46

enabled, return BUFREQ\_E\_NOT\_OK.

**8.4.4 DoIP\_SoAdTpStartOfReception**

PduIdType id,

const PduInfoType\* info, PduLengthType TpSduLength, PduLengthType\* bufferSizePtr

id Identification of the I-PDU.

by bufferSizePtr.

parameter is set to NULL\_PTR.

Length Total length of the N-SDU to be received.

*Name* DoIP\_SoAdTpStartOfReception

70 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

id Identification of the received I-PDU.

result Result of the reception.

maximum buffer size when invoked with TpSduLength equal to 0.

[SWS\_DoIP\_00186]⌈ If development error detection is enabled: The function shall check that the service DoIP\_Init was previously called. If the check fails, the function shall raise the development error DOIP\_E\_UNINIT. Otherwise, if DET is not

[SWS\_DoIP\_00187]⌈ If development error detection is enabled: The function shall check if the id matches a configured DoIPSoAdTcpRxPduId. If the check fails the function shall raise the development error DOIP\_E\_INVALID\_PDU\_SDU\_ID.

[SWS\_DoIP\_00188]⌈ If development error detection is enabled: The function shall check if the bufferSizePtr is not a NULL\_PTR. If the check fails the function shall raise the development error DOIP\_E\_PARAM\_POINTER. Otherwise, if DET is not

[SWS\_DoIP\_00189]⌈ If development error detection is enabled: The function shall check if the TpSduLength is not 0. If TpSduLength is not 0 the function shall raise the development error DOIP\_E\_INVALID\_PARAMETER. Otherwise, if DET is not

Note: This is because SoAd will call the DoIP module only once with the

<span id="page-69-0"></span>TpSduLength set to 0 after the TCP connection has been established.

void DoIP\_SoAdTpRxIndication (

Std\_ReturnType result

Otherwise, if DET is not enabled, return BUFREQ\_E\_NOT\_OK. ⌋ ()

*Available via* DoIP.h

⌋(SRS\_Eth\_00024)

enabled, return BUFREQ\_E\_NOT\_OK. ⌋ ()

enabled, return BUFREQ\_E\_NOT\_OK. ⌋ ()

enabled, return BUFREQ\_E\_NOT\_OK. ⌋ ()

**8.4.5 DoIP\_SoAdTpRxIndication**

*Service Name* DoIP\_SoAdTpRxIndication

)

PduIdType id,

**[SWS\_DoIP\_00038]**⌈

*[hex]* 0x45

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*(inout)* None

*Syntax*

*Service ID* 

*Parameters (in)*

*Parameters* 

71 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

Contains the length (SduLength) of the received PDU, a pointer to a buffer (SduDataPtr) containing the PDU, and the MetaData related to this

*Description* Called after an I-PDU has been received via the TP API, the result indicates

If development error detection is enabled: The function shall check that the service DoIP\_Init was previously called. If the check fails, the function shall raise the

If development error detection is enabled: The function shall check if the id matches a configured DoIPSoAdTcpRxPduId. If the check fails the function shall raise the

If development error detection is enabled: The function shall check if the result is valid. If the check fails the function shall raise the development error

whether the transmission was successful or not.

*Parameters* 

*(out)* None

*Return value* None

*Available via* DoIP.h

development error DOIP\_E\_UNINIT.

development error DOIP\_E\_INVALID\_PDU\_SDU\_ID.

void DoIP\_SoAdIfRxIndication (

const PduInfoType\* PduInfoPtr

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

PduIdType RxPduId,

Id ID of the received PDU.

PDU.

⌋(SRS\_Eth\_00024) [SWS\_DoIP\_00190]⌈

[SWS\_DoIP\_00191]⌈

[SWS\_DoIP\_00192]⌈

**[SWS\_DoIP\_00244]**⌈

*[hex]* 0x42

*Sync/Async* Synchronous

DOIP\_E\_INVALID\_PARAMETER.

**8.4.6 DoIP\_SoAdIfRxIndication**

*Service Name* DoIP\_SoAdIfRxIndication

)

RxPdu

Pdu InfoPtr

⌋ ()

⌋ ()

<span id="page-70-0"></span>⌋ ()

*Syntax*

*Service ID* 

*Parameters* 

*(in)*

72 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

result E\_OK: The PDU was transmitted. E\_NOT\_OK: Transmission of the

*Description* Indication of a received PDU from a lower layer communication interface module.

If development error detection is enabled: The function shall check that the service DoIP\_Init was previously called. If the check fails, the function shall raise the

If development error detection is enabled: The function shall check if the RxPduId matches a configured DoIPSoAdUdpRxPduId. If the check fails the function shall

If development error detection is enabled: The function shall check the validity of the

PduInfoPtr and call the DET with DOIP\_E\_PARAM\_POINTER error id if it is a

void DoIP\_SoAdIfTxConfirmation (

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

PDU failed.

TxPduId ID of the PDU that has been transmitted.

PduIdType TxPduId, Std\_ReturnType result

raise the development error DOIP\_E\_INVALID\_PDU\_SDU\_ID.

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* None

*Available via* DoIP.h

development error DOIP\_E\_UNINIT.

**8.4.7 DoIP\_SoAdIfTxConfirmation**

*Service Name* DoIP\_SoAdIfTxConfirmation

)

⌋(SRS\_Eth\_00024) [SWS\_DoIP\_00246]⌈

[SWS\_DoIP\_00247]⌈

[SWS\_DoIP\_00248]⌈

**[SWS\_DoIP\_00245]**⌈

*Service ID [hex]* 0x40

*Parameters* None

*Parameters (in)*

*Sync/Async* Synchronous

NULL\_PTR.

⌋ ()

⌋ ()

<span id="page-71-0"></span>⌋ ()

*Syntax*

73 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

*Reentrancy* Reentrant for different SoConIds. Non reentrant for the same SoConId.

socket connection index specifying the socket connection with the

*Description* The lower layer communication interface module confirms the transmission of a

If development error detection is enabled: The function shall check that the service DoIP\_Init was previously called. If the check fails, the function shall raise the

If development error detection is enabled: The function shall check if the TxPduId matches a configured DoIPSoAdUdpTxPduId. If the check fails the function shall

PDU, or the failure to transmit a PDU.

raise the development error DOIP\_E\_INVALID\_PDU\_SDU\_ID.

void DoIP\_SoConModeChg ( SoAd\_SoConIdType SoConId, SoAd\_SoConModeType Mode

mode change.

Mode new mode

*(inout)*

*Parameters* 

*(out)* None

*Return value* None

*Available via* DoIP.h

⌋(SRS\_Eth\_00024)

[SWS\_DoIP\_00249]⌈

[SWS\_DoIP\_00250]⌈

**[SWS\_DoIP\_00039]**⌈

*Service ID [hex]* 0x0b

*(inout)* None

*Parameters (out)* None

*Return value* None

*Parameters (in)*

*Parameters* 

*Sync/Async* Synchronous

⌋ ()

<span id="page-72-0"></span>⌋ ()

*Syntax*

development error DOIP\_E\_UNINIT.

**8.4.8 DoIP\_SoConModeChg**

*Service Name* DoIP\_SoConModeChg

)

SoCon Id

74 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

*Description* Notification about a SoAd socket connection state change, e.g. socket

If development error detection is enabled: The function shall check that the service DoIP\_Init was previously called. If the check fails, the function shall raise the

If development error detection is enabled: The function shall check if the SoConId and Mode are valid. If the check fails the function shall raise the development error

void DoIP\_LocalIpAddrAssignmentChg (

*Reentrancy* Reentrant for different SoConIds. Non reentrant for the same SoConId.

address assigment has changed

State state of IP address assignment

SoConId socket connection index specifying the socket connection where the IP

This function gets called by the SoAd if an IP address assignment related to a socket connection changes (i.e. new address assigned or assigned address

SoAd\_SoConIdType SoConId, TcpIp\_IpAddrStateType State

connection gets online

*Available via* DoIP.h

[SWS\_DoIP\_00193]⌈

[SWS\_DoIP\_00194]⌈

**[SWS\_DoIP\_00040]**⌈

*[hex]* 0x0c

*Sync/Async* Synchronous

⌋ ()

<span id="page-73-0"></span>⌋ ()

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

*(inout)* None

*(out)* None

*Return value* None

*Available via* DoIP.h

*(in)*

⌋(SRS\_Eth\_00081, SRS\_Eth\_00028)

development error DOIP\_E\_UNINIT.

DOIP\_E\_INVALID\_PARAMETER.

)

**8.4.9 DoIP\_LocalIpAddrAssignmentChg**

*Service Name* DoIP\_LocalIpAddrAssignmentChg

becomes invalid).

75 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

The main function for scheduling the DoIP module (Entry point for scheduling) shall

The call period of the DoIP\_MainFunction() is determined by the configuration

If development error detection is enabled: The function shall check that the service DoIP\_Init was previously called. If the check fails, the function shall raise the

If development error detection is enabled: The function shall check if the SoConId and State are valid. If the check fails the function shall raise the development error

The Basic Software Scheduler within the Rte [\[6\]](#page-8-9) directly calls these functions. The following functions shall have no return value and no parameter. All functions shall be

⌋(SRS\_Eth\_00081, SRS\_Eth\_00028)

development error DOIP\_E\_UNINIT.

DOIP\_E\_INVALID\_PARAMETER.

**8.5 Scheduled functions**

**8.5.1 DoIP\_MainFunction**

*Service Name* DoIP\_MainFunction

)

void

void DoIP\_MainFunction (

*Description* Schedules the Diagnostic over IP module. (Entry point for scheduling)

be called by the Schedule Manager according to the configured call period.

[SWS\_DoIP\_00195]⌈

[SWS\_DoIP\_00196]⌈

⌋ ()

<span id="page-74-0"></span>⌋ ()

<span id="page-74-1"></span>non reentrant.

*Syntax*

⌋()

⌋ ()

⌋ ()

**[SWS\_DoIP\_00041]**⌈

*Service ID [hex]* 0x02

[SWS\_DoIP\_00042]⌈

[SWS\_DoIP\_00043]⌈

*Available via* SchM\_DoIP.h

parameter DoIPMainFunctionPeriod.

76 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

<span id="page-75-0"></span>**8.6 Expected Interfaces**

**8.6.1 Mandatory Interfaces**

PduR\_ Do IPTp.h

PduR\_ Do IPTp.h

PduR\_ Do IPTp.h

PduR\_ Do IPTp.h

PduR\_ Do IPTp.h

or not.

default router

*File Description*

the module.

PduR\_DoIPTp-CopyRxData

PduR\_DoIPTp-CopyTxData

PduR\_DoIPTp-RxIndication

PduR\_DoIPTp-

PduR\_DoIPTp-TxConfirmation

SoAd\_CloseSo-

SoAd\_GetPhys-

LocalAddr SoAd.h

SoAd\_Get-

SoAd\_Get-

SoAd\_GetSo-

StartOf-Reception

**[SWS\_DoIP\_00044]**⌈

*API Function Header* 

<span id="page-75-1"></span>In this chapter all interfaces required from other modules are listed.

Dcm\_GetVin Dcm.h Function to get the VIN (as defined in SAE J1979-DA)

with TpSduLength equal to 0.

Con SoAd.h This service closes the socket connection specified by SoConId.

Addr SoAd.h Retrieves the physical source address of the EthIf controller used by

RemoteAddr SoAd.h Retrieves the remote address (IP address and port) actually used for

ConId SoAd.h Returns socket connection index related to the specified TxPduId.

the SoAd socket connection specified by SoConId.

the SoAd socket connection specified by SoConId

This chapter defines all interfaces which are required to fulfill the core functionality of

This function is called to provide the received data of an I-PDU

written to the position indicated by bufferSizePtr.

segment (N-PDU) to the upper layer. Each call to this function provides the next part of the I-PDU data. The size of the remaining buffer is

This function is called to acquire the transmit data of an I-PDU segment (N-PDU). Each call to this function provides the next part of the I-PDU data unless retry->TpDataState is TP\_DATARETRY. In this case the function restarts to copy the data beginning at the offset from the current position indicated by retry->TxTpDataCnt. The size of the remaining data is written to the position indicated by availableDataPtr.

Called after an I-PDU has been received via the TP API, the result

This function is called at the start of receiving an N-SDU. The N-SDU might be fragmented into multiple N-PDUs (FF with one or more following CFs) or might consist of a single N-PDU (SF). The service shall provide the currently available maximum buffer size when invoked

This function is called after the I-PDU has been transmitted on its network, the result indicates whether the transmission was successful

Retrieves the local address (IP address and port) actually used for the SoAd socket connection specified by SoConId, the netmask and

indicates whether the transmission was successful or not.

77 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

This chapter defines all interfaces which are required by the DoIP module to fulfill an

SoAd\_If-

SoAd\_OpenSo-

SoAd\_Read-DhcpHost-NameOption

SoAd\_Release-

SoAd\_Request-

IpAddr-Assignment

IpAddr-Assignment

SoAd\_Set-

SoAd\_Set-UniqueRemote-

SoAd\_Tp-

SoAd\_Tp-

SoAd\_Tp-

SoAd\_Write-DhcpHost-NameOption

<span id="page-76-0"></span>⌋()

Addr

Transmit SoAd.h Requests transmission of a PDU.

TCP/IP stack.

SoAd.h

SoAd.h

**8.6.2 Optional Interfaces**

**[SWS\_DoIP\_00045]**⌈

PduR\_DoIPIfTx-Confirmation

⌋()

*API Function Header* 

optional functionality of the DoIP module.

PduR\_Do IPIf.h

Transmit SoAd.h Requests transmission of a PDU.

*File Description*

Det\_ReportError Det.h Service to report development errors.

Con SoAd.h This service opens the socket connection specified by SoConId.

By this API service an upper layer of the SoAd can read the currently configured hostname, i.e. FQDN option in the DHCP submodule of the

SoAd.h By this API service the local IP address assignment used for the socket

used for the socket connection specified by SoConId is initiated.

This API service shall either return the socket connection index of the SoAdSocketConnectionGroup where the specified remote address (IP address and port) is set or assign the remote address to an unused socket connection from the same SoAdSocketConnectionGroup.

SoAd.h By this API service the local IP address assignment which shall be

SoAd.h By this API service an upper layer of the SoAd can set the hostname, i.e. FQDN option in the DHCP submodule of the TCP/IP stack.

> The lower layer communication interface module confirms the transmission of a PDU, or the failure to transmit a PDU.

connection specified by SoConId is released.

RemoteAddr SoAd.h By this API service the remote address (IP address and port) of the specified socket connection shall be set.

CancelReceive SoAd.h Requests cancellation of an ongoing reception of a PDU in a lower layer transport protocol module.

layer communication module.

CancelTransmit SoAd.h Requests cancellation of an ongoing transmission of a PDU in a lower

78 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

Note: The PduR\_DoIPIfTxConfirmation optional interface is needed only if the

<span id="page-77-0"></span>UUDT frames are sent via Ethernet

**8.6.3 Configurable interfaces**

)

PowerState Ready

**8.6.3.2 <User>\_DoIPRoutingActivationConfirmation**

*Name* <User>\_DoIPRoutingActivationConfirmation

boolean\* Confirmed,

const uint8\* ConfirmationReqData,

uint8\* ConfirmationResData

Type

**[SWS\_DoIP\_00047]**⌈

*[hex]* 0x00

*Parameters (in)* None

*(inout)* None

⌋(SRS\_Eth\_00080)

*Service* 

*Syntax*

*Service ID* 

*[hex]* 0x00

**[SWS\_DoIP\_00048]**⌈

*Sync/Async* Synchronous

*Reentrancy* Don't care

*Return value* Std\_Return-

*Available via* DoIP\_Externals.h

)

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*(out)*

interfaces is not fixed because they are configurable.

**8.6.3.1 <User>\_DoIPGetPowerModeCallback**

*Service Name* <User>\_DoIPGetPowerModeCallback

DoIPPduType is set to DOIP\_IFPDU for at least one Tx PDU, which is the case when

In this chapter all interfaces are listed where the target function could be configured. The target function is usually a call-back function. The names of these kind of

Std\_ReturnType <User>\_DoIPGetPowerModeCallback (

valid if the return value equals E\_OK.

Std\_ReturnType <User>\_DoIPRoutingActivationConfirmation (

*Description* Callback function to check if the PowerMode of the DoIP entity is ready or not.

E\_OK: PowerStateReady contains valid information

Pointer containing the information of the PowerModeStatus. Only

E\_NOT\_OK: PowerStateReady contains no valid information

DoIP\_PowerStateType\* PowerStateReady

Pointer to OEM specific bytes for Routing activation request. Only needed if DoIPRoutingActivationConfirmationReqLength is not 0.

Pointer containing the information if Confirmation was successful (TRUE) or not (FALSE). Only valid if the return value equals E\_

Pointer to OEM specific bytes for Response on Routing activation. Only needed if DoIPRoutingActivationConfirmationResLength if

E\_OK: Confirmed and ConfirmationResData contain valid Data. DOIP\_E\_PENDING: Confirmation still running. Call next DoIP\_

E\_NOT\_OK: Confirmed and/or ConfirmationResData do not

Pointer to OEM specific bytes for Routing activation request. Only needed if DoIPRoutingActivationAuthenticationReqLength is

Pointer containing the information if Confirmation was successful (TRUE) or not (FALSE). Only valid if the return value equals E\_

not 0. Contains valid data if function return with E\_OK.

Std\_ReturnType <User>\_DoIPRoutingActivationAuthentication (

79 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

Authentication Pointer to OEM specific bytes for Response on Routing

*Sync/Async* Synchronous/Asynchronous

Confirmation ReqData

Confirmed

Confirmation ResData

OK.

MainFunction cycle again.

contain valid information.

*Description* Callback function to get the confirmation for the Routing Activation.

const uint8\* AuthenticationReqData,

**8.6.3.3 <User>\_DoIPRoutingActivationAuthentication**

boolean\* Authentified,

uint8\* AuthenticationResData

not 0.

OK.

*Name* <User>\_DoIPRoutingActivationAuthentication

*Reentrancy* Don't care

*Parameters* 

*Parameters* 

*Parameters* 

*(out)*

*(inout)* None

*Return value* Std\_Return-

Type

*Available via* DoIP\_Externals.h

)

*Sync/Async* Synchronous/Asynchronous

Authentication ReqData

Authentified

⌋(SRS\_Eth\_00084)

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(out)*

*(inout)* None

*(in)*

*[hex]* 0x00

*Reentrancy* Don't care

**[SWS\_DoIP\_00049]**⌈

*(in)*

ResData activation. Only needed if DoIPRoutingActivationAuthentication

OK.

Data.

*Description* Callback function to get the confirmation for the Routing Activation.

MainFunction cycle again.

contain valid information.

Std\_ReturnType <User>\_DoIPTriggerGidSyncCallback (

E\_OK: GroupIdentifier Synchronization was triggered E\_NOT\_OK: GroupIdentifier Synchronization could not be

Function is used in the case that DoIPVinGIDMaster is set to true and a container DoIPTriggerGidSyncCallback is configured to trigger the synchronization process of

triggered so try again next MainFunction

*Return value* Std\_ReturnType

*Available via* DoIP\_Externals.h

**8.6.3.4 <User>\_DoIPTriggerGidSyncCallback**

*Service Name* <User>\_DoIPTriggerGidSyncCallback

void

*Sync/Async* Synchronous/Asynchronous

)

⌋(SRS\_Eth\_00084)

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

**[SWS\_DoIP\_00050]**⌈

*[hex]* 0x00

*(in)* None

*(inout)* None

*(out)* None

⌋(SRS\_Eth\_00026)

**[SWS\_DoIP\_00051]**⌈

*Return value* Std\_Return-

Type

*Available via* DoIP\_Externals.h

**8.6.3.5 <User>\_DoIPGetGidCallback**

*Service Name* <User>\_DoIPGetGidCallback

uint8\* GroupId

the GroupIdentifier.

*Reentrancy* Don't care

ResLength if not 0. Contains valid data if function return with E\_

E\_OK: Authentified and AuthenticationResData contain valid

DOIP\_E\_PENDING: Authentication still running. Call next DoIP\_

E\_NOT\_OK: Authentified and/or AuthenticationResData do not

80 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

*Syntax* Std\_ReturnType <User>\_DoIPGetGidCallback (

E\_NOT\_OK: GroupId does not contain a valid value

Pointer containing the information of the FurtherActionByte. Only

E\_NOT\_OK: FurtherActionByte contains no valid information

E\_OK: FurtherActionByte contains valid information

Function is used in the case that DoIPVinGIDMaster is set to false and DoIPGetGid Callback is configured to get on a vehicle identification the GID. If the return value is

Std\_ReturnType <User>\_DoIPGetFurtherActionByteCallback (

DoIP\_FurtherActionByteType\* FurtherActionByte

81 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

*Description* Callback function to get the OEM specific Further Action Byte for the DoIP vehicle

identification response/vehicle announcement.

valid if the return value equals E\_OK.

)

*Sync/Async* Synchronous/Asynchronous

*(out)* GroupId Pointer to GroupIdentifier

**8.6.3.6 <User>\_DoIPGetFurtherActionByteCallback**

*Service Name* <User>\_DoIPGetFurtherActionByteCallback

*Return value* Std\_ReturnType E\_OK: GroupId contains a valid value

not E\_OK the DoIP shall use the default GID.

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*(out)*

⌋(SRS\_Eth\_00026)

**[SWS\_DoIP\_00288]**⌈

*[hex]* 0x00

*Parameters (in)* None

*(inout)* None

*Sync/Async* Synchronous

*Reentrancy* Don't care

*Return value* Std\_Return-

*Available via* DoIP\_Externals.h

*[hex]* 0x00

*(in)* None

*(inout)* None

*Available via* DoIP\_Externals.h

)

FurtherAction

Byte

Type

*Reentrancy* Don't care

82 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

The following section describes the DoIP service representation and the condition for which configuration Services have to be requested and provided by the DoIP module.

A *DoIP Service Component* with the ShortName DoIP shall be provided based on the

The *DoIP Service Component* shall provide the interface *CallbackGetPowerMode* as described below to request the value of the Power mode for DoIP diagnostic power

*Variation* {ecuc(DoIP/DoIPGeneral/DoIPPowerModeCallback/DoIPPowerModeDirect)} ==

0 E\_OK Operation successful

1 E\_NOT\_OK Operation failed

PowerStateReady

*Direction* OUT

*Comment* --

*Variation* --

E\_NOT\_OK

*Type* DoIP\_PowerStateType

<span id="page-81-0"></span>⌋(SRS\_Eth\_00026)

[SWS\_DoIP\_00052]⌈

mode handling.

**[SWS\_DoIP\_00054]**⌈

*Comment* --

*Possible Errors*

*Parameters*

⌋(SRS\_Eth\_00080)

*IsService* true

⌋ ()

**8.6.4 DoIP Service Component**

configuration of the DoIP module.

*Name* CallbackGetPowerMode

NULL

*Operation* GetPowerMode

*Comment* --

*Variation* --

*Possible Errors* E\_OK

83 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

The *DoIP Service Component* shall be equipped with a service port as described below to request the value of the Power mode for DoIP diagnostic power mode

*Variation* {ecuc(DoIP/DoIPGeneral/DoIPPowerModeCallback/DoIPPowerModeDirect)} == NULL

The *DoIP Service Component* shall provide the service port interface <NameOfRoutingActivation>\_RoutingActivation as described below for each DoIPRoutingActivation that has at least DoIPRoutingActivationConfirmationCallback or DoIPRoutingActivationAuthenticationCallback configured without direct Callback

> (({ecuc(DoIP/DoIPConfigSet/DoIPInterface/DoIPRoutingActivation/DoIPRouting ActivationAuthenticationCallback)} != null) && ({ecuc(DoIP/DoIPConfigSet/Do IPInterface/DoIPRoutingActivation/DoIPRoutingActivationAuthenticationCallback/Do IPRoutingActivationAuthenticationFunc)} == "")) || (({ecuc(DoIP/DoIPConfigSet/Do IPInterface/DoIPRoutingActivation/DoIPRoutingActivationConfirmationCallback)} != null) && ({ecuc(DoIP/DoIPConfigSet/DoIPInterface/DoIPRoutingActivation/DoIPRouting ActivationConfirmationCallback/DoIPRoutingActivationConfirmationFunc)} == "")) Name = {ecuc(DoIP/DoIPConfigSet/DoIPInterface/DoIPRoutingActivation.SHORT-

0 E\_OK Operation successful

16 DOIP\_E\_PENDING RoutingActivation still pending.

(({ecuc(DoIP/DoIPConfigSet/DoIPInterface/DoIPRoutingActivation/DoIPRouting ActivationAuthenticationCallback)} != NULL) && ({ecuc(DoIP/DoIPConfigSet/Do IPInterface/DoIPRoutingActivation/DoIPRoutingActivationAuthenticationCallback/Do

1 E\_NOT\_OK Operation failed

IPRoutingActivationAuthenticationFunc)} ==NULL))

*Kind* RequiredPort *Interface* CallbackGetPowerMode

handling.

**[SWS\_DoIP\_00261]**⌈

*Description* --

functions.

*Comment* --

*Variation*

*Possible Errors*

*Comment* --

*Parameters* Authentified

*Variation*

*IsService* true

⌋(SRS\_Eth\_00080)

**[SWS\_DoIP\_00055]**⌈

*Name* {Name}\_RoutingActivation

NAME)}

*Operation* RoutingActivationAuthentication

*Name* CBGetPowerMode

84 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

*Type* boolean

AuthenticationReqData

AuthenticationResData

*Direction* OUT

DOIP\_E\_PENDING

*Operation* RoutingActivationConfirmation

Confirmed

*Type* boolean

*Direction* OUT

*Comment* --

*Variation* --

ConfirmedReqData

*Comment* --

*Variation*

E\_OK E\_NOT\_OK

*Possible Errors*

*Variation*

*Parameters*

*Comment* --

*Type* AuthenticationReqDataType\_{Name}

AuthenticationReqLength)} > 0

AuthenticationResLength)} > 0

Activation.SHORT-NAME)}

IPRoutingActivationConfirmationFunc)} ==NULL))

Activation.SHORT-NAME)}

*Type* AuthenticationResDataType\_{Name}

{ecuc(DoIP/DoIPConfigSet/DoIPInterface/DoIPRoutingActivation/Do IPRoutingActivationAuthenticationCallback.DoIPRoutingActivation

{ecuc(DoIP/DoIPConfigSet/DoIPInterface/DoIPRoutingActivation/Do IPRoutingActivationAuthenticationCallback.DoIPRoutingActivation

Name = {ecuc(DoIP/DoIPConfigSet/DoIPInterface/DoIPRouting

(({ecuc(DoIP/DoIPConfigSet/DoIPInterface/DoIPRoutingActivation/DoIPRouting ActivationConfirmationCallback)} != NULL) &&({ecuc(DoIP/DoIPConfigSet/Do IPInterface/DoIPRoutingActivation/DoIPRoutingActivationConfirmationCallback/Do

Name = {ecuc(DoIP/DoIPConfigSet/DoIPInterface/DoIPRouting

*Direction* OUT

*Comment* --

*Variation* --

*Direction* IN

*Comment* --

*Variation*

{ecuc(DoIP/DoIPConfigSet/DoIPInterface/DoIPRoutingActivation/Do IPRoutingActivationConfirmationCallback.DoIPRoutingActivation

{ecuc(DoIP/DoIPConfigSet/DoIPInterface/DoIPRoutingActivation/Do IPRoutingActivationConfirmationCallback.DoIPRoutingActivation

Name = {ecuc(DoIP/DoIPConfigSet/DoIPInterface/DoIPRouting

Name = {ecuc(DoIP/DoIPConfigSet/DoIPInterface/DoIPRouting

85 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

The *DoIP Service Component* shall provide the service port interface *CallbackTriggerGIDSyncronization* as described below if the container

DoIPTriggerGIDSyncCallback is configured without direct Callback function.

*Type* ConfirmationReqDataType\_{Name}

ConfirmationReqLength)} > 0

Activation.SHORT-NAME)}

ConfirmationResLength)} > 0

Activation.SHORT-NAME)}

*Kind* RequiredPort *Interface* {Name}\_RoutingActivation

*Variation* Name = {ecuc(DoIP/DoIPConfigSet/DoIPInterface/DoIPRoutingActivation.SHORT-

The *DoIP Service Component* shall be equipped with a service port as described below for each DoIPRoutingActivation that has at least DoIPRoutingActivationConfirmationCallback or DoIPRoutingActivationAuthenticationCallback configured without direct Callback

*Type* ConfirmationResDataType\_{Name}

*Direction* IN

*Comment* --

ConfirmedResData

*Direction* OUT

DOIP\_E\_PENDING

*Comment* --

*Variation*

E\_OK E\_NOT\_OK

*Possible Errors*

functions.

⌋(SRS\_Eth\_00084)

**[SWS\_DoIP\_00262]**⌈

*Description* --

⌋(SRS\_Eth\_00084)

**[SWS\_DoIP\_00056]**⌈

*Name* CB{Name}RoutingActivation

NAME)}

*Variation*

({ecuc(DoIP/DoIPGeneral/DoIPTriggerGidSyncCallback)} != NULL) && ({ecuc(DoIP/ DoIPGeneral/DoIPTriggerGidSyncCallback/DoIPTriggerGidSyncDirect)} == NULL) &&

({ecuc(DoIP/DoIPGeneral/DoIPVinGidMaster)} == TRUE)

1 E\_NOT\_OK Operation failed

*Operation* TriggerGIDSynchronization

0 E\_OK Operation successful

E\_NOT\_OK

*Kind* RequiredPort *Interface* CallbackTriggerGIDSynchronization

({ecuc(DoIP/DoIPGeneral/DoIPVinGidMaster)} == TRUE)

DoIPGetGidCallback is configured without direct Callback function.

The *DoIP Service Component* shall be equipped with a service port as described below if the container DoIPTriggerGIDSyncCallback is configured without direct

> ({ecuc(DoIP/DoIPGeneral/DoIPTriggerGidSyncCallback)} != NULL) && ({ecuc(DoIP/ DoIPGeneral/DoIPTriggerGidSyncCallback/DoIPTriggerGidSyncDirect)} == NULL) &&

86 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

*Variation* ({ecuc(DoIP/DoIPGeneral/DoIPGetGidCallback)} != NULL) && ({ecuc(DoIP/Do

The *DoIP Service Component* shall provide the service port interface *CallbackGetGID* as described below to request the GID if the container

*Name* CallbackTriggerGIDSynchronization

*Comment* --

*Variation* --

*Possible Errors* E\_OK

*Name* CBTriggerGIDSynchronization

*Comment* --

*Variation*

*Possible Errors*

*IsService* true

⌋(SRS\_Eth\_00026)

Callback function.

*Description* --

⌋(SRS\_Eth\_00026)

**[SWS\_DoIP\_00057]**⌈

*Comment* --

*IsService* true

*Name* CallbackGetGID

*Variation*

**[SWS\_DoIP\_00263]**⌈

87 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

IPGeneral/DoIPGetGidCallback/DoIPGetGidDirect)} == NULL)

Data

E\_NOT\_OK

The *DoIP Service Component* shall provide the service port as described below to request the GID if the container DoIPGetGidCallback is configured without direct

*Kind* RequiredPort *Interface* CallbackGetGID

*Variation* ({ecuc(DoIP/DoIPGeneral/DoIPGetGidCallback)} != NULL) && ({ecuc(DoIP/Do IPGeneral/DoIPGetGidCallback/DoIPGetGidDirect)} == NULL)

The DoIP Service Component shall provide the interface DoIPActivationLineStatus as described below to be informed on the transition of the ActivationLine for DoIP.

*Type* uint8

*Direction* OUT

*Comment* --

*Variation* --

0 E\_OK Operation successful

1 E\_NOT\_OK Operation failed

*Operation* GetGID

*Comment* --

*Variation* --

*Possible Errors* E\_OK

*Possible Errors*

*Parameters*

⌋(SRS\_Eth\_00026)

Callback function

*Description* --

⌋(SRS\_Eth\_00026)

*Comment* --

*Variation* --

*IsService* true

**[SWS\_DoIP\_00242]**{OBSOLETE} ⌈

*Name* DoIPActivationLineStatus

**[SWS\_DoIP\_00264]**⌈ *Name* CBGetGID

88 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

*Type* DoIP\_FurtherActionByteType

*ModeGroup* currentDoIPActivationLineStatus DoIP\_ActivationLineType

*Kind* RequiredPort *Interface* DoIPActivationLineStatus

The DoIP Service Component shall provide the interface CallbackGetFurtherActionByte as described below to request the value of the OEM specific Further Action Byte for the DoIP vehicle identification response/vehicle

*Variation* {ecuc(DoIP/DoIPConfigSet/DoIPInterface/DoIPFurtherActionByteCallback/Do

0 E\_OK Operation successful

1 E\_NOT\_OK Operation failed

FurtherActionByte

*Direction* OUT

*Comment* --

*Variation* --

E\_NOT\_OK

IPFurtherActionByteDirect)} == NULL

⌋()

⌋()

**[SWS\_DoIP\_00265]**{OBSOLETE} ⌈

*Description* --

*Variation* --

announcement.

*Comment* --

*Possible Errors*

*Parameters*

⌋(SRS\_Eth\_00026)

*IsService* true

**[SWS\_DoIP\_00290]**⌈

*Name* CallbackGetFurtherActionByte

*Operation* GetFurtherActionByte

*Comment* --

*Variation* --

*Possible Errors* E\_OK

*Name* DoIPActivationLineSwitchNotification

89 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

The DoIP Service Component shall be equipped with a service port per DoIPInterface as described below to request the value of the Further Action Byte for

*Variation* {ecuc(DoIP/DoIPConfigSet/DoIPInterface/DoIPFurtherActionByteCallback/DoIPFurther

DoIP diagnostic vehicle identification response/vehicle announcement.

*Kind* RequiredPort *Interface* CallbackGetFurtherActionByte

*Name* CBGetfurtherActionByte\*\_{DoIPInterface\_short\_name}\*

ActionByteDirect)} == NULL

**[SWS\_DoIP\_00289]**{DRAFT} ⌈

*Description* --

⌋(SRS\_Eth\_00026)

«module» SoAd

90 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

DoIP\_SoAdIfTxConfirmation()

SoAd\_IfTransmit()

DoIP\_SoAdIfRxIndication()

DoIP\_MainFunction()

<span id="page-89-0"></span>**9 Sequence diagrams**

«module» DoIP

Process DoIP Message

<span id="page-89-1"></span>**9.1 UDP DoIP communication**

91 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

Note that more than one CopyRxData could provide the data of one request, but to

opt Only called once when the socket is closed

DoIP\_SoAdTpRxIndication()

«module» DoIP

Evaluate DoIP header

Process TCP DoIP Message

opt Only when socket connection is opened

DoIP\_SoAdTpStartOfReception()

DoIP\_SoAdTpCopyRxData()

<span id="page-90-0"></span>**9.2 Rx TCP message**

«module» PduR

loop while connection is open

alt Payload type

[matches diagnostic message]

loop until all data was forwarded to PduR

reduce complexity this detail was omitted.

PduR\_DoIPRxIndication()

PduR\_DoIPCopyRxData()

PduR\_DoIPStartOfReception()

[no diagnostic message]

AUTOSAR CP R19-11

«module» SoAd

«module» SoAd

Processed DoIP internal TCP message to be sent

SoAd\_TpTransmit()

DoIP\_MainFunction()

DoIP\_SoAdTpCopyTxData()

DoIP\_SoAdTpTxConfirmation()

SoAd\_TpTransmit()

92 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

<span id="page-91-0"></span>**9.3 Tx TCP message**

«module» PduR

[TCP Message from PduR]

alt

loop until all data is send

PduR\_DoIPCopyTxData()

DoIP\_TpTransmit()

PduR\_DoIPTxConfirmation()

[DoIP internal TCP Message]

«module» DoIP

Check if the transmission of the data package is allowed

Add the header information

AUTOSAR CP R19-11

SoAd\_MainFunction()

93 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

Communication on socket allowed

loop over all DoIPUdpVehicleAnnouncementConnection

Trigger Vehicle announcement message on DoIPUdpVehicleAnnouncementConnection

DoIP\_SoConModeChg()

DoIP\_LocalIpAddrAssignmentChg()

SoAd\_OpenSoCon()

SoAd\_GetSoConId()

SoAd\_RequestIpAddrAssignment()

<span id="page-92-0"></span>**9.4 Activation Line Handling – Active**

DoIP\_ActivationLineSwitchActive()

alt New Activation Line Status == DOIP\_ACTIVATION\_LINE\_ACTIVE

«module» DoIP

loop All TCP and UDP connections

opt DoIPRequestAddressAssignment is TRUE

«module» Rte

AUTOSAR CP R19-11

«module» SoAd

94 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

<span id="page-93-0"></span>**9.5 Activation Line Handling – Inactive**

alt New Activation Line Status == DOIP\_ACTIVATION\_LINE\_INACTIVE

DoIP\_ActivationLineSwitchInactive()

«module» DoIP

loop All TCP and UDP connections

opt DoIPRequestAddressAssignment is TRUE

SoAd\_ReleaseIpAddrAssignment()

DoIP\_LocalIpAddrAssignmentChg()

SoAd\_GetSoConId()

DoIP\_SoConModeChg()

SoAd\_CloseSoCon()

«module» Rte

AUTOSAR CP R19-11

«module» SoAd

95 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

<span id="page-94-0"></span>**10 Configuration specification**

**10.1How to read this chapter**

*SWS Item* **ECUC\_DoIP\_00001 :** 

*Container Name Multiplicity Scope / Dependency* 

<span id="page-94-2"></span>SWS\_BSWGeneral [\[14\].](#page-8-2)

**10.2.1 Variants**

**10.2.2 DoIP**

*Included Containers* 

*Module Name DoIP*

*Post-Build Variant Support* true

comprehension.

<span id="page-94-1"></span>DoIP.

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification, Chapter 10.1 describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We intend to leave Chapter 10.1 in the specification to guarantee

Chapter 10.2 specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in

The following chapters summarize all configuration parameters. For a detailed

*Supported Config Variants* VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

DoIPConfigSet 1 This container contains the configuration parameters and sub

DoIPGeneral 1 This container specifies the general configuration parameters of the DoIP module.

containers of the AUTOSAR DoIP module.

**10.2Configuration and configuration parameters**

<span id="page-94-3"></span>description of parameters please refer to chapter [7](#page-17-0) and chapter [8.](#page-53-0)

<span id="page-94-4"></span>For details refer to the chapter 10.1.2 "Variants" in SWS\_BSWGeneral [\[14\].](#page-8-2)

*Module Description* Configuration of the DoIP (Diagnostic over IP) module.

+parameter

DoIPPowerModeCallback: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+subContainer

*Description* This container specifies the general configuration parameters of the DoIP

*Description* Switches the development error detection and notification on or off.

*Link time* -- *Post-build time* --

true: detection and notification is enabled.

false: detection and notification is disabled.

DoIPGetGidCallback: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer +parameter

DoIPTriggerGidSyncCallback: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+parameter +subContainer

96 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

*Link time* -- *Post-build time* --

*Description* If DoIPDhcpOptionVinUse is set to true the DoIP module will add the VIN

to the Dhcp host name if no valid Dhcp host name is already set.

DoIP: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

DoIPGeneral: EcucParamConfContainerDef

+container

+container

*SWS Item* **ECUC\_DoIP\_00002 :** 

*SWS Item* **ECUC\_DoIP\_00004 :** 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_DoIP\_00067 :**  *Name* DoIPDhcpOptionVinUse

*Type* EcucBooleanParamDef

*Name* DoIPDevelopmentErrorDetect

module.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Container Name* DoIPGeneral

*Parent Container* DoIPGeneral

*Scope / Dependency* scope: local

*Parent Container* DoIPGeneral

<span id="page-95-0"></span>**10.2.3 DoIPGeneral**

*Parent Container* DoIP

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

DoIPConfigSet: EcucParamConfContainerDef AUTOSAR CP R19-11

DoIPPowerModeDirect: EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = 1

DoIPGetGidDirect: EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = 1

DoIPTriggerGidSyncDirect: EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = 1

97 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

*Description* Determines the frequency at which the DoIP\_MainFunction() is called in

*Scope / Dependency* scope: local

*Parent Container* DoIPGeneral

*Scope / Dependency* scope: local

*Parent Container* DoIPGeneral

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* DoIPGeneral

*Multiplicity* 1

*Range* 5 .. 255 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* DoIPGeneral

*Multiplicity* 1

*SWS Item* **ECUC\_DoIP\_00064 :** 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_DoIP\_00065 :**  *Name* DoIPGIDInvalidityPattern

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_DoIP\_00073 :**  *Name* DoIPHostNameSizeMax

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_DoIP\_00006 :**  *Name* DoIPMainFunctionPeriod

*Type* EcucFloatParamDef

[s].

*Name* DoIPEntityStatusMaxByteFieldUse

*Value Configuration Class Pre-compile time* X All Variants

GID could be retrieved.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* This parameter is used to distinguish the optional support of the Max data size element of a diagnostic entity status response.

*Description* Specifies the Byte pattern that is used for response messages if no valid

Only the value '0' or '255' is allowed".

*Link time* -- *Post-build time* --

*Description* Maximum Size of the DHCP HostName in ASCII. This parameter is

should be at least "DoIP-" on any configuration.

necessary to reserve the correct amount of bytes for working with the DHCP HostName option. Minimum range is 5 because Dhcp Host Name

98 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

*Range* DOIP\_GATEWAY The DoIP Entity is a DoIP Gateway.

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

DOIP\_NODE The DoIP Entity is a DoIP Node.

*Range* ]0 .. INF[

*Scope / Dependency* scope: local

*Parent Container* DoIPGeneral

*Scope / Dependency* scope: local

*Parent Container* DoIPGeneral

*SWS Item* **ECUC\_DoIP\_00019 :**  *Name* DoIPMaxRequestBytes

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_DoIP\_00074 :** 

*Type* EcucIntegerParamDef

*Name* DoIPMaxUDPRequestPerMessage

*Value Configuration Class Pre-compile time* X All Variants

the DoIP header.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

18446744073709551615

*Link time* -- *Post-build time* --

*Description* This parameter captures the maximum amount of UDP Requests

*Link time* -- *Post-build time* --

necessary to handle parallel within a single UDP connection.

*Link time* -- *Post-build time* --

*Description* Specifies the maximum allowed bytes of a DoIP message request without

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Range* 1 ..

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Multiplicity* 1

*Post-Build Variant Value* false

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*Range* 1 .. 255 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_DoIP\_00021 :**  *Name* DoIPNodeType *Parent Container* DoIPGeneral

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_DoIP\_00018 :** 

*Description* Describes the Type of the DoIP node.

99 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

*Link time* --

*Description* Specifies the Byte pattern that is used for response messages if no valid

Only the value '0' or '255' is allowed".

*Name* DoIPUseEIDasGID *Parent Container* DoIPGeneral

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_DoIP\_00005 :**  *Name* DoIPVersionInfoApi *Parent Container* DoIPGeneral

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_DoIP\_00017 :**  *Name* DoIPVinGidMaster *Parent Container* DoIPGeneral

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_DoIP\_00066 :**  *Name* DoIPVinInvalidityPattern

*Type* EcucIntegerParamDef

*Value Configuration Class Pre-compile time* X All Variants

*Description* Activates the DoIP\_GetVersionInfo() API.

*Value Configuration Class Pre-compile time* X All Variants

(Group ID).

*Value Configuration Class Pre-compile time* X All Variants

VIN could be retrieved.

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Specifies if the DoIP entity is the Vehicle identification Master for the GID

dependency: DoIPUseEIDasGID, DoIPTriggerGIDSynchronization

*Link time* -- *Post-build time* --

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* false

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Parent Container* DoIPGeneral

*Scope / Dependency* scope: local

*Description* Specifies if the DoIP entity shall use its EID if it is the Master for vehicle

TRUE: Enables the DoIP\_GetVersionInfo() API. FALSE: DoIP\_GetVersionInfo() API is not included.

identification gid on the vehicle identification/vehicle announcement.

This container describes the usage of a callback function to get the GID. (If this container is not present no callback function shall be used by DoIP module to retrive the GID.)

This container describes the usage of a callback function to retrieve the current power mode. This container shall always

This container describes the usage of a callback function to trigger the GID synchronization. (If this container does not exist no callback function shall be used by DoIP module to

100 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

*Post-build time* --

be present.

trigger the GID synchronization.)

*Scope / Dependency* scope: local

DoIPGetGidCallback 0..1

DoIPPowerModeCallback 1

DoIPTriggerGidSyncCallback 0..1

*Container Name Multiplicity Scope / Dependency* 

*Included Containers* 

101 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

DoIPMaxUDPRequestPerMessage: EcucIntegerParamDef

min = 1 max = 255

+parameter

+parameter

DoIPVinGidMaster: EcucBooleanParamDef

DoIPDhcpOptionVinUse: EcucBooleanParamDef

DoIPNodeType:

+parameter

+parameter

+parameter

DoIPDevelopmentErrorDetect: EcucBooleanParamDef

EcucFloatParamDef

DoIPGIDInvalidityPattern: EcucIntegerParamDef

DoIPEntityStatusMaxByteFieldUse: EcucBooleanParamDef

min = 0 max = INF

+parameter

+parameter

+parameter

min = 0 max = 255 lowerMultiplicity = 1 upperMultiplicity = 1

DoIPMainFunctionPeriod: defaultValue = false

+parameter

+parameter

EcucEnumerationParamDef DOIP\_GATEWAY:

+parameter

+parameter

+parameter

DoIPGeneral: EcucParamConfContainerDef AUTOSAR CP R19-11

DoIPVersionInfoApi: EcucBooleanParamDef

DoIPVinInvalidityPattern: EcucIntegerParamDef

DoIPMaxRequestBytes: EcucIntegerParamDef

EcucEnumerationLiteralDef

DOIP\_NODE: EcucEnumerationLiteralDef

min = 1

+literal

+literal

min = 0 max = 255 lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

DoIPUseEIDasGID: EcucBooleanParamDef

DoIPHostNameSizeMax: EcucIntegerParamDef

> min = 5 max = 255

This container describes the Callbackfunction to get the Further Action

DoIPFurtherActionByteDirect parameter is not present, the DoIP module will use an RPort of ServiceInterface CallbackGetFurtherActionByte with

the DoIP vehicle identification response/vehicle announcement. If the DoIPFurtherActionByteDirect parameter is present, the DoIP module will not use an RPort of ServiceInterface "CBGetFurtherActionByte" but will

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

This container describes the usage of a callback function to get the GID. (If this container is not present no callback function shall be used by DoIP

configured callback function (<User>\_DoIPGetGID) direct. (It is not needed

If the DoIPGetGidDirect parameter does NOT exist the DoIP module shall use a RPort with a CallbackGetGID type of client-server port interface to

the name "CBGetFurtherActionByte\_<shortname of enclosing

byte. This container shall always be present. If the

*Description* Direct C Callback function to get the OEM specific Further Action Byte for

DoIPInterface container>".

call the configured function.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

module to retrive the GID.)

retrive the GID.

102 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

*Description* If the DoIPGetGidDirect parameter exist the DoIP module shall call the

to specify a service port to the DoIP service component.)

<span id="page-101-0"></span>**10.2.4 DoIPFurtherActionByteCallback**

*Container Name* DoIPFurtherActionByteCallback

*SWS Item* **ECUC\_DoIP\_00092 :** 

*SWS Item* **ECUC\_DoIP\_00093 :**  *Name* DoIPFurtherActionByteDirect *Parent Container* DoIPFurtherActionByteCallback

*Type* EcucFunctionNameDef

*Parent Container* DoIPInterface

*Description* 

*Configuration Parameters* 

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* --

*No Included Containers* 

*Configuration Parameters* 

*Description* 

*Scope / Dependency* scope: local

<span id="page-101-1"></span>**10.2.5 DoIPGetGidCallback**

*Parent Container* DoIPGeneral

*SWS Item* **ECUC\_DoIP\_00024 :**  *Container Name* DoIPGetGidCallback

*SWS Item* **ECUC\_DoIP\_00028 :**  *Name* DoIPGetGidDirect *Parent Container* DoIPGetGidCallback

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* This container describes the usage of a callback function to retrieve the

*Description* If the DoIPPowerModeDirect parameter exist the DoIP module shall call

current power mode. This container shall always be present.

the configured callback function (<User>\_DoIPGetPowerModeCallback) direct. (It is not needed to specify a service port to the DoIP service

If the DoIPPowerModeDirect parameter does NOT present the DoIP module shall use a RPort with a CallbackGetPowerMode type of client-

server port interface to retrive the current power mode.

*Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

103 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* --

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

**10.2.6 DoIPPowerModeCallback**

*Parent Container* DoIPGeneral

*SWS Item* **ECUC\_DoIP\_00023 :**  *Container Name* DoIPPowerModeCallback

*SWS Item* **ECUC\_DoIP\_00027 :**  *Name* DoIPPowerModeDirect *Parent Container* DoIPPowerModeCallback

*Type* EcucFunctionNameDef

component.)

*Multiplicity Configuration* 

<span id="page-102-0"></span>*No Included Containers* 

*Configuration Parameters* 

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* --

*Multiplicity* false *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*Post-Build Variant* 

*Class* 

*Type* EcucFunctionNameDef

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

This container describes the usage of a callback function to trigger the GID synchronization. (If this container does not exist no callback function shall

(<User>\_DoIPTriggerGidSyncCallback) direct. (It is not needed to specify

If the DoIPTriggerGidSyncDirect parameter does NOT present the DoIP module shall use a RPort with a CallbackTriggerGIDSynchnonization type

of client-server port interface to trigger the GID synchronization.

*Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

be used by DoIP module to trigger the GID synchronization.)

*Description* If the DoIPTriggerGidSyncDirect parameter exist the DoIP module shall call the configured callback function

a service port to the DoIP service component.)

*Post-build time* --

*Scope / Dependency* scope: local

**10.2.7 DoIPTriggerGidSyncCallback**

*SWS Item* **ECUC\_DoIP\_00025 :** 

*SWS Item* **ECUC\_DoIP\_00029 :**  *Name* DoIPTriggerGidSyncDirect *Parent Container* DoIPTriggerGidSyncCallback

*Type* EcucFunctionNameDef

*Parent Container* DoIPGeneral

*Container Name* DoIPTriggerGidSyncCallback

<span id="page-103-0"></span>*No Included Containers* 

*Configuration Parameters* 

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* --

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_DoIP\_00003 :** 

*Multiplicity Configuration* 

*No Included Containers* 

<span id="page-103-1"></span>**10.2.8 DoIPConfigSet**

*Post-Build Variant* 

*Class* 

*Description* 

104 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

105 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

*Description* Describes the logical address of the DoIP entity, i.e. the LA that will route diagnostic requests to the Dcm of the DoIP entity.

*Container Name* DoIPConfigSet

*SWS Item* **ECUC\_DoIP\_00014 :** 

*Type* EcucIntegerParamDef *Range* 0 .. 281474976710655

*Description* This container contains the configuration parameters and sub containers of

announcement. Only necessary if DoIPUseMacAddressForIdentification is

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

dependency: DoIPUseEIDasGID, DoIPVinGIDMaster, DoIPGetGID

dependency: DoIPUseMacAdressForIdentification

the AUTOSAR DoIP module.

*Description* Configured EID (Entity ID of) for vehicle identification/vehicle

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Configured GID (Group ID of) for vehicle identification/vehicle

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

announcement.

set to FALSE.

*Parent Container* DoIP

*Name* DoIPEid *Parent Container* DoIPConfigSet

*Multiplicity* 0..1

*Default value* --

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Name* DoIPGid *Parent Container* DoIPConfigSet

*Multiplicity* 0..1

*Default value* --

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Multiplicity* 1

*SWS Item* **ECUC\_DoIP\_00020 :**  *Name* DoIPLogicalAddress *Parent Container* DoIPConfigSet

*Type* EcucIntegerParamDef

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_DoIP\_00015 :** 

*Type* EcucIntegerParamDef *Range* 0 .. 281474976710655

*Post-Build Variant* 

*Class* 

*Configuration Parameters* 

106 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

*Range* 0 .. 65535

*Scope / Dependency* scope: local

DoIPInterface 1..255

*Container Name Multiplicity Scope / Dependency* 

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

**Tags:**

atp.Status=draft

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

properties to configure this interface.

This container defines a logical IP interface and collects

*Default value* -- *Post-Build Variant Value* true

*Included Containers* 

DoIPInterfaceActLineCtrl: EcucBooleanParamDef

+parameter

+subContainer

+subContainer

+subContainer

+subContainer

107 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

This container defines a logical IP interface and collects properties to

DoIPLogicalAddress: EcucIntegerParamDef

DoIPGid: EcucIntegerParamDef

max = 281474976710655 lowerMultiplicity = 0 upperMultiplicity = 1

DoIPEid: EcucIntegerParamDef

max = 281474976710655 lowerMultiplicity = 0 upperMultiplicity = 1

DoIPInterface: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 255

> min = 0 max = 65535 lowerMultiplicity = 1 upperMultiplicity = 1

configure this interface.

atp.Status=draft

**Tags:**

+parameter

*SWS Item* **ECUC\_DoIP\_00100 :** 

*Container Name* DoIPInterface *Parent Container* DoIPConfigSet

<span id="page-106-0"></span>**10.2.9 DoIPInterface**

*Multiplicity* false

*Configuration Parameters* 

*Description* 

*Post-Build Variant* 

+parameter

+parameter

+subContainer

min = 0

min = 0

DoIPConfigSet: EcucParamConfContainerDef AUTOSAR CP R19-11

DoIPRoutingActivation: EcucParamConfContainerDef

DoIPTester: EcucParamConfContainerDef

DoIPChannel: EcucParamConfContainerDef

DoIPConnections: EcucParamConfContainerDef

lowerMultiplicity = 1 upperMultiplicity = 255

lowerMultiplicity = 1 upperMultiplicity = 65536

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 255

108 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

*Description* Time to wait in [s] for sending first vehicle anouncement message after IP

*SWS Item* **ECUC\_DoIP\_00009 :** 

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_DoIP\_00068 :**  *Name* DoIPGeneralInactivityTime

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_DoIP\_00010 :**  *Name* DoIPInitialInactivityTime

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_DoIP\_00008 :** 

*Parent Container* DoIPInterface

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Range* ]0 .. INF[

*Scope / Dependency* scope: local

*Parent Container* DoIPInterface

*Range* ]0 .. INF[

*Scope / Dependency* scope: local

*Parent Container* DoIPInterface

*Range* [0 .. INF]

*Scope / Dependency* scope: local

*Parent Container* DoIPInterface

*Name* DoIPAliveCheckResponseTimeout

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

ISO 13400-2:2012

*Name* DoIPInitialVehicleAnnouncementTime

*Link time* -- *Post-build time* --

*Description* Timeout in [s] used for initial inactivity of a connected TCP socket

*Link time* -- *Post-build time* --

T\_TCP\_Initial\_Inactivity of ISO 13400-2:2012

*Link time* -- *Post-build time* --

*Description* Timeout in [s] for waiting for a response to an Alive Check request before

T\_TCP\_AliveCheck of ISO 13400-2:2012.

*Description* Timeout in [s] for maximum inactivity of a TCP socket connection before

the connection is considered to be disconnected. Represents parameter

the DoIP module will close the according socket connection. Represents

connection directly after socket connection. Represents parameter

address assignment. Represents parameter A\_DoIP\_Announce\_Wait of

parameter T\_TCP\_General\_Inactivity of ISO 13400-2:2012

is started "on-demand" when an activation line is sensed (TRUE)

109 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_DoIP\_00101 :**  *Name* DoIPInterfaceActLineCtrl

*Type* EcucBooleanParamDef

*Value Configuration Class Pre-compile time* X All Variants

*Description* This attribute defines whether the network interface

or

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* This attribute defines, when vehicle announcement is started on a DoIPInterface

for the given DoIPInterface instance

*Range* DOIP\_AUTOMATIC\_ANNOUNCE AUTOMATIC announcement

connection switches to SOAD\_SOCON\_ONLINE

Automatic: As soon as the underlying UDP vehicle announcement

DOIP\_ONTRIGGER\_ANNOUNCE TRIGGERED announcement

OnTrigger: As soon as the API DoIP\_TriggerVehicleAnnouncement is called

**Tags:**

**Tags:**

atp.Status=draft

atp.Status=draft

**Tags:**

*Link time* -- *Post-build time* --

is always available (FALSE).

*Range* [0 .. INF]

*Scope / Dependency* scope: local

*Parent Container* DoIPInterface

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* --

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_DoIP\_00099 :** 

**Tags:**

*Type* EcucEnumerationParamDef

atp.Status=draft

*Default value* DOIP\_AUTOMATIC\_ANNOUNCE

*Parent Container* DoIPInterface

*Name* DoIPInterfaceAnnouncementStart

*Post-Build Variant* 

*Multiplicity* 1

*Post-Build Variant Value* false

*Configuration* 

*Value* 

*Class* 

110 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

*Scope / Dependency*  scope: local

*SWS Item* **ECUC\_DoIP\_00098 :**  *Name* DoIPInterfaceId *Parent Container* DoIPInterface

*Multiplicity* 1

*Post-Build Variant* 

*Range* 0 .. 255 *Default value* --

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* DoIPInterface

*Multiplicity* 1

*Range* 1 .. 255 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* DoIPInterface

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_DoIP\_00012 :**  *Name* DoIPMaxTesterConnections

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_DoIP\_00013 :** 

*Type* EcucBooleanParamDef

*Description* This parameter is an identifier of the DoIPInterface. The value of this

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Link time* -- *Post-build time* --

*Description* Maximum amount of tester connections that shall be maintained at one time before alive check is performed.

container short name.

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Name* DoIPUseMacAddressForIdentification

*Link time* -- *Post-build time* --

*Description* Provided the information if a configured EID at vehicle identification

identification/announcement.

*Link time* -- *Post-build time* --

Dependencies: DoIPEID

*Value Configuration Class Pre-compile time* X All Variants

response/vehicle announment is used or the MAC address. TRUE: Use MAC Address instead of EID for Vehicle

FALSE: Use configured EID for vehicle identification/announcement.

**Tags:**

parameter will be assigned to the symbolic name derived from the

111 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

to the SoAd.

*SWS Item* **ECUC\_DoIP\_00016 :** 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_DoIP\_00094 :** 

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_DoIP\_00007 :** 

*Type* EcucFloatParamDef

*Name* DoIPVehicleAnnouncementInterval

13400-2:2012

*Value Configuration Class Pre-compile time* X All Variants

DoIPChannel 1..65536 Configuration of one DoIPChannel.

*Container Name Multiplicity Scope / Dependency* 

*Name* DoIPVehicleAnnouncementCount

*Parent Container* DoIPInterface

*Scope / Dependency* scope: local

*Parent Container* DoIPInterface

*Multiplicity* 0..1

*Range* 1 .. 255 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* DoIPInterface

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Value* false

*Included Containers* 

*Range* [0 .. INF]

*Scope / Dependency* scope: local

DoIPConnections 1

<sup>k</sup>0..1

DoIPFurtherActionByteCallbac

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Name* DoIPUseVehicleIdentificationSyncStatus

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* Time to wait in [s] for sending subsequent vehicle anouncement

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Defines if the optional VIN/GID synchronization status is used additionally in the vehicle identification/announcement.

*Description* Number of vehicle announcement messages on IP address assignment.

Represents parameter A\_DoIP\_Announce\_Num of ISO 13400-2:2012.

messages. Represents parameter A\_DoIP\_Announce\_Interval of ISO

Container contains all lower layer connection specific information, i.e. the single Pdu References and Handle IDs

This container describes the Callbackfunction to get the Further Action byte. This container shall always be present. If the DoIPFurtherActionByteDirect parameter is not present, the DoIP module will use an RPort of ServiceInterface

CallbackGetFurtherActionByte with the name

"CBGetFurtherActionByte\_<shortname of enclosing

This container describes the routing activation possibilities by representing for each container a possible routing activation request message to the DoIP entity and the according references to the activated diagnostic messages.

DoIPInterface container>".

connectable Tester for the DoIP entity.

DoIPTester 1..255 This container describes the properties of the possible

DoIPRoutingActivation 0..255

<span id="page-111-0"></span>**10.2.10 DoIPChannel**

*Multiplicity* false

*Configuration Parameters* 

*Multiplicity* 1

*Multiplicity* 1

*Post-Build Variant Value* false

DoIPPduRTxPdu 0..1

*Scope / Dependency* 

*Scope / Dependency* 

*Included Containers* 

*Post-Build Variant Value* false

*Post-Build Variant* 

*SWS Item* **ECUC\_DoIP\_00069 :** 

*SWS Item* **ECUC\_DoIP\_00070 :**  *Name* DoIPChannelSARef *Parent Container* DoIPChannel

*Description* Reference to the DoIPTester.

*Type* Reference to [ DoIPTester ]

*Description* Reference to the target address.

*Type* Reference to [ DoIPTargetAddress ]

*Container Name Multiplicity Scope / Dependency* 

*SWS Item* **ECUC\_DoIP\_00071 :**  *Name* DoIPChannelTARef *Parent Container* DoIPChannel

*Description* Configuration of one DoIPChannel.

*Container Name* DoIPChannel *Parent Container* DoIPInterface

112 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

DoIPPduRRxPdu 0..1 This container contains the Rx Pdus to connect with the Rx Pdus of the PduR.

channel is for functional addressing.

This container contains the Tx Pdus to connect with the Tx Pdus of the PduR. If the parameter is not configured the

DoIPTargetAddress: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 65535

DoIPPduRRxPduId: EcucIntegerParamDef

DoIPPduRRxPduRef: EcucReferenceDef

EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

> DoIPPduRTxPduRef: EcucReferenceDef

DOIP\_IFPDU: EcucEnumerationLiteralDef

DOIP\_TPPDU: EcucEnumerationLiteralDef

DoIPPduRTxPduId: EcucIntegerParamDef

min = 0 max = 65535 symbolicNameValue = true

+destination

+reference

+reference

+parameter

+literal

*Description* This container contains the Rx Pdus to connect with the Rx Pdus of the

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Link time* -- *Post-build time* --

+literal

upperMultiplicity = 1 DoIPChannelTARef:

+reference

+parameter

min = 0 max = 65535 symbolicNameValue = true

DoIPPduRRxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

DoIPTester: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 255

DoIPChannelSARef: EcucReferenceDef lowerMultiplicity = 1

+destination

+reference

+subContainer

+subContainer

<span id="page-112-0"></span>**10.2.11 DoIPPduRRxPdu**

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Range* 0 .. 65535

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_DoIP\_00055 :**  *Container Name* DoIPPduRRxPdu *Parent Container* DoIPChannel

*SWS Item* **ECUC\_DoIP\_00057 :**  *Name* DoIPPduRRxPduId *Parent Container* DoIPPduRRxPdu

DoIPChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 65536

> DoIPPduRTxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

DoIPPduType: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1 defaultValue = DOIP\_TPPDU

+parameter

PduR.

*Description* The DoIPPduRRxPduId is required by the API call DoIP\_TpCancelReceive.

*Value Configuration Class Pre-compile time* X All Variants

113 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

AUTOSAR CP R19-11

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

+destination

114 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

*Description* API Type to use for communication with PduR. DOIP\_IFPDU for UUDT messages,

DOIP\_TPPDU DOIP\_TPPDU for all other diagnostic

messages.

*SWS Item* **ECUC\_DoIP\_00058 :**  *Name* DoIPPduRRxPduRef *Parent Container* DoIPPduRRxPdu

*Type* Reference to [ Pdu ]

*Multiplicity* 1

*No Included Containers* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Range* 0 .. 65535

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_DoIP\_00075 :** 

*Type* EcucEnumerationParamDef

*Name* DoIPPduType *Parent Container* DoIPPduRTxPdu

*Default value* DOIP\_TPPDU

*Multiplicity* 0..1

*Post-Build Variant Multiplicity* true

*Description* 

*Post-Build Variant Value* true

*Scope / Dependency* scope: local

<span id="page-113-0"></span>**10.2.12 DoIPPduRTxPdu**

*SWS Item* **ECUC\_DoIP\_00056 :**  *Container Name* DoIPPduRTxPdu *Parent Container* DoIPChannel

*SWS Item* **ECUC\_DoIP\_00060 :**  *Name* DoIPPduRTxPduId *Parent Container* DoIPPduRTxPdu

addressing.

*Value Configuration Class Pre-compile time* X All Variants

*Description* The DoIPPduRTxPduId is required by DoIP\_TpTransmit or

*Link time* -- *Post-build time* --

DOIP\_TPPDU for all other diagnostic messages.

*Range* DOIP\_IFPDU DOIP\_IFPDU for UUDT messages,

DoIP\_IfTransmit and DoIP\_TpCancelTransmit.

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Description* Reference to the "global" Pdu structure to allow harmonization of handle

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

This container contains the Tx Pdus to connect with the Tx Pdus of the PduR. If the parameter is not configured the channel is for functional

IDs in the COM-Stack.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

> *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Description* Reference to the "global" Pdu structure to allow harmonization of handle

*Description* Container contains all lower layer connection specific information, i.e. the

DoIPTcpConnection 2..255 This container describes a TCP connection to the

DoIPUdpConnection 1..255 This Container describes a Udp connection to

single Pdu References and Handle IDs to the SoAd.

TargetAddress that is supported by DoIP.

connections to the lower layer SoAd module.

lower layer SoAd module.

the lower layer SoAd module.

0..255 This container describes the UDP multicast

IDs in the COM-Stack.

*Container Name Multiplicity Scope / Dependency* 

DoIPTargetAddress 1..65535 This container describes a possible

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

115 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

*Post-Build Variant Value* true

*Multiplicity Configuration* 

*Configuration* 

scope: local

*SWS Item* **ECUC\_DoIP\_00059 :**  *Name* DoIPPduRTxPduRef *Parent Container* DoIPPduRTxPdu

*Type* Reference to [ Pdu ]

*Multiplicity* 1

<span id="page-114-0"></span>*No Included Containers* 

*Post-Build Variant* 

*Included Containers* 

n

*Post-Build Variant Value* true

*Scope / Dependency* scope: local

**10.2.13 DoIPConnections**

*Multiplicity* false

DoIPUdpVehicleAnnouncementConnectio

*Configuration Parameters* 

*SWS Item* **ECUC\_DoIP\_00032 :**  *Container Name* DoIPConnections *Parent Container* DoIPInterface

*Class* 

*Value* 

*Class* 

*Scope / Dependency* 

DoIPSoAdTcpRxPduId: EcucIntegerParamDef

DoIPSoAdTcpTxPduId: EcucIntegerParamDef

DoIPSoAdUdpRxPduId: EcucIntegerParamDef

DoIPSoAdUdpTxPduId: EcucIntegerParamDef

DoIPSoAdUdpVehicleAnnouncementTxPduId: EcucIntegerParamDef

min = 0 max = 4294967295 symbolicNameValue = true DoIPSoAdUdpVehicleAnnouncementTxPduRef: EcucReferenceDef

+parameter

+reference

min = 0 max = 65535 symbolicNameValue = true

DoIPSoAdTcpRxPduRef: EcucReferenceDef

DoIPSoAdTcpTxPduRef: EcucReferenceDef

> min = 0 max = 65535 symbolicNameValue = true

+parameter

+reference

+reference

+parameter

min = 0 max = 65535 symbolicNameValue = true DoIPSoAdUdpRxPduRef: EcucReferenceDef

DoIPSoAdUdpTxPduRef: EcucReferenceDef

> min = 0 max = 65535 symbolicNameValue = true

+parameter

+reference

+reference

+parameter

116 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

DoIPConnections: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

DoIPTcpConnection: EcucParamConfContainerDef lowerMultiplicity = 2 upperMultiplicity = 255

+subContainer

+subContainer

+subContainer

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*No Included Containers* 

*Range* 0 .. 65535

*Scope / Dependency* scope: local

<span id="page-115-0"></span>**10.2.14 DoIPTargetAddress**

*SWS Item* **ECUC\_DoIP\_00053 :**  *Container Name* DoIPTargetAddress *Parent Container* DoIPConnections

*SWS Item* **ECUC\_DoIP\_00054 :**  *Name* DoIPTargetAddressValue *Parent Container* DoIPTargetAddress

*Type* EcucIntegerParamDef

DoIP.

*Description* Valid Target Address of a DoIP target address.

+subContainer

DoIPUdpConnection: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 255

DoIPTargetAddress: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 65535

DoIPUdpVehicleAnnouncementConnection: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 255

DoIPSoAdTcpRxPdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

DoIPSoAdTcpTxPdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

DoIPSoAdUdpRxPdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

DoIPSoAdUdpTxPdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+subContainer

+parameter

+subContainer

+subContainer

+subContainer

+subContainer

DoIPTargetAddressValue: EcucIntegerParamDef min = 0 max = 65535

> DoIPSoAdUdpVehicleAnnouncementTxPdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

*Description* This container describes a possible TargetAddress that is supported by

AUTOSAR CP R19-11

+destination

+destination

+destination

+destination

+destination

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

117 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

DoIP\_SoAdTpRxIndication to receive I-PDUs from the SoAd.

*Description* This container describes a Rx PDU received via SoAd over TCP

*Description* The DoIPSoAdTcpRxPduId is required by the API call

<span id="page-116-0"></span>**10.2.15 DoIPTcpConnection**

*Configuration Parameters* 

*Multiplicity* 1

*Default value* true *Post-Build Variant Value* false

*Multiplicity* 0..1

*Default value* false

*Included Containers* 

*Configuration Parameters* 

*Scope / Dependency* scope: local

<span id="page-116-1"></span>**10.2.16 DoIPSoAdTcpRxPdu**

*SWS Item* **ECUC\_DoIP\_00080 :**  *Container Name* DoIPSoAdTcpRxPdu *Parent Container* DoIPTcpConnection

*SWS Item* **ECUC\_DoIP\_00082 :**  *Name* DoIPSoAdTcpRxPduId *Parent Container* DoIPSoAdTcpRxPdu

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_DoIP\_00045 :**  *Container Name* DoIPTcpConnection *Parent Container* DoIPConnections

*SWS Item* **ECUC\_DoIP\_00095 :** 

*Parent Container* DoIPTcpConnection

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_DoIP\_00097 :** 

*Parent Container* DoIPTcpConnection

*Type* EcucBooleanParamDef

module.

*Name* DoIPRequestAddressAssignment

DoIpConnection.

*Value Configuration Class Pre-compile time* X All Variants

*Name* DoIPTcpConnectionSecurityRequired

TLS)

*Container Name Multiplicity Scope / Dependency* 

*Description* This container describes a TCP connection to the lower layer SoAd

*Description* The DoIP module shall request IP address assignment by calling

*Link time* -- *Post-build time* --

*Description* Indicates if the associated TCP socket uses a secure connection (e.g.

DoIPSoAdTcpRxPdu 1 This container describes a Rx PDU received via SoAd over

DoIPSoAdTcpTxPdu 1 This container describes a Tx PDU sent via SoAd over TCP

TCP

SoAd\_RequestIpAddrAssignment() for the TcpIpLocalAddr related to this

118 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

*Description* Reference to the "global" Pdu structure to allow harmonization of handle

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Description* Reference to the "global" Pdu structure to allow harmonization of handle

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

DoIP\_SoAdTpTxConfirmation that is called by the SoAd to confirm that the

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

IDs in the COM-Stack.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* This container describes a Tx PDU sent via SoAd over TCP

*Description* The DoIPSoAdTcpTxPduId is required by the API call

*Value Configuration Class Pre-compile time* X All Variants

IDs in the COM-Stack.

IPdu has been transmitted successfully.

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Link time* -- *Post-build time* --

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

<span id="page-117-0"></span>*No Included Containers* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Range* 0 .. 65535

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_DoIP\_00084 :**  *Name* DoIPSoAdTcpTxPduRef *Parent Container* DoIPSoAdTcpTxPdu

*Post-Build Variant Value* true

*Scope / Dependency* scope: local

**10.2.17 DoIPSoAdTcpTxPdu**

*SWS Item* **ECUC\_DoIP\_00081 :**  *Container Name* DoIPSoAdTcpTxPdu *Parent Container* DoIPTcpConnection

*SWS Item* **ECUC\_DoIP\_00085 :**  *Name* DoIPSoAdTcpTxPduId *Parent Container* DoIPSoAdTcpTxPdu

*Range* 0 .. 65535

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_DoIP\_00083 :**  *Name* DoIPSoAdTcpRxPduRef *Parent Container* DoIPSoAdTcpRxPdu

*Type* Reference to [ Pdu ]

119 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

*Description* This container describes a Rx PDU received via SoAd over UDP.

*Multiplicity* 1

<span id="page-118-0"></span>*No Included Containers* 

*Configuration Parameters* 

*Multiplicity* 1

*Included Containers* 

*Configuration Parameters* 

*Default value* true *Post-Build Variant Value* false

*Scope / Dependency* scope: local

<span id="page-118-1"></span>**10.2.19 DoIPSoAdUdpRxPdu**

*SWS Item* **ECUC\_DoIP\_00046 :**  *Container Name* DoIPSoAdUdpRxPdu *Parent Container* DoIPUdpConnection

*SWS Item* **ECUC\_DoIP\_00048 :**  *Name* DoIPSoAdUdpRxPduId *Parent Container* DoIPSoAdUdpRxPdu

*Post-Build Variant Value* true

*Scope / Dependency* scope: local

**10.2.18 DoIPUdpConnection**

*SWS Item* **ECUC\_DoIP\_00052 :**  *Container Name* DoIPUdpConnection *Parent Container* DoIPConnections

*SWS Item* **ECUC\_DoIP\_00095 :** 

*Parent Container* DoIPUdpConnection

*Type* EcucBooleanParamDef

module.

*Name* DoIPRequestAddressAssignment

*Container Name Multiplicity Scope / Dependency* 

DoIpConnection.

*Value Configuration Class Pre-compile time* X All Variants

*Type* Reference to [ Pdu ]

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* This Container describes a Udp connection to the lower layer SoAd

*Description* The DoIP module shall request IP address assignment by calling

*Link time* -- *Post-build time* --

UDP.

DoIPSoAdUdpRxPdu 1 This container describes a Rx PDU received via SoAd over

DoIPSoAdUdpTxPdu 1 This container describes a Tx PDU sent via SoAd over UDP.

SoAd\_RequestIpAddrAssignment() for the TcpIpLocalAddr related to this

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

120 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

*Description* The DoIPSoAdUdpRxPduId is required by the API call

*Value Configuration Class Pre-compile time* X All Variants

IDs in the COM-Stack.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* This container describes a Tx PDU sent via SoAd over UDP.

*Description* The DoIPSoAdUdpTxPduId is required by the API call

*Value Configuration Class Pre-compile time* X All Variants

IPdu has been transmitted successfully.

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Link time* -- *Post-build time* --

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Description* Reference to the "global" Pdu structure to allow harmonization of handle

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

DoIP\_SoAdIfTxConfirmation that is called by the SoAd to confirm that the

*Link time* -- *Post-build time* --

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*No Included Containers* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Range* 0 .. 65535

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_DoIP\_00050 :**  *Name* DoIPSoAdUdpTxPduRef

*Post-Build Variant Value* true

*Scope / Dependency* scope: local

<span id="page-119-0"></span>**10.2.20 DoIPSoAdUdpTxPdu**

*SWS Item* **ECUC\_DoIP\_00047 :**  *Container Name* DoIPSoAdUdpTxPdu *Parent Container* DoIPUdpConnection

*SWS Item* **ECUC\_DoIP\_00051 :**  *Name* DoIPSoAdUdpTxPduId *Parent Container* DoIPSoAdUdpTxPdu

*Range* 0 .. 65535

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_DoIP\_00049 :**  *Name* DoIPSoAdUdpRxPduRef *Parent Container* DoIPSoAdUdpRxPdu

*Type* Reference to [ Pdu ]

DoIP\_SoAdIfRxIndication to receive I-PDUs from the SoAd.

121 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

*Description* This container describes the vehicle announcement TxPdu sent via the

*Parent Container* DoIPSoAdUdpTxPdu

*Type* Reference to [ Pdu ]

*SWS Item* **ECUC\_DoIP\_00076 :** 

*SWS Item* **ECUC\_DoIP\_00095 :** 

*Type* EcucBooleanParamDef

*Name* DoIPRequestAddressAssignment

*Parent Container* DoIPConnections

*Multiplicity* 1

*No Included Containers* 

*Configuration Parameters* 

*Multiplicity* 1

*Included Containers* 

*Configuration Parameters* 

<span id="page-120-1"></span>u

*Default value* true *Post-Build Variant Value* false

*Scope / Dependency* scope: local

DoIPSoAdUdpVehicleAnnouncementTxPd

*SWS Item* **ECUC\_DoIP\_00077 :** 

*Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Description* Reference to the "global" Pdu structure to allow harmonization of handle

*Description* This container describes the UDP multicast connections to the lower layer

SoAd\_RequestIpAddrAssignment() for the TcpIpLocalAddr related to this

<sup>1</sup>This container describes the vehicle

announcement TxPdu sent via the SoAd.

*Description* The DoIP module shall request IP address assignment by calling

*Link time* -- *Post-build time* --

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

IDs in the COM-Stack.

<span id="page-120-0"></span>**10.2.21 DoIPUdpVehicleAnnouncementConnection**

*Container Name* DoIPUdpVehicleAnnouncementConnection

SoAd module.

*Parent Container* DoIPUdpVehicleAnnouncementConnection

DoIpConnection.

*Value Configuration Class Pre-compile time* X All Variants

*Container Name Multiplicity Scope / Dependency* 

**10.2.22 DoIPSoAdUdpVehicleAnnouncementTxPdu**

*Container Name* DoIPSoAdUdpVehicleAnnouncementTxPdu *Parent Container* DoIPUdpVehicleAnnouncementConnection

SoAd.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

122 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

*Description* Identifies the Routing activation Number which is received for a DoIP routing activation request message.

*SWS Item* **ECUC\_DoIP\_00078 :** 

*Range* 0 .. 4294967295

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_DoIP\_00079 :** 

*Type* Reference to [ Pdu ]

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*No Included Containers* 

*Description* 

*Post-Build Variant* 

*Post-Build Variant Value* true

*Scope / Dependency* scope: local

<span id="page-121-0"></span>**10.2.23 DoIPRoutingActivation**

*Parent Container* DoIPInterface

*Multiplicity* false

*Configuration Parameters* 

*Multiplicity* 1

*Range* 0 .. 255 *Default value* --

*SWS Item* **ECUC\_DoIP\_00030 :**  *Container Name* DoIPRoutingActivation

*SWS Item* **ECUC\_DoIP\_00033 :** 

*Parent Container* DoIPRoutingActivation

*Type* EcucIntegerParamDef

*Name* DoIPRoutingActivationNumber

messages.

*Name* DoIPSoAdUdpVehicleAnnouncementTxPduId *Parent Container* DoIPSoAdUdpVehicleAnnouncementTxPdu

*Value Configuration Class Pre-compile time* X All Variants

*Name* DoIPSoAdUdpVehicleAnnouncementTxPduRef *Parent Container* DoIPSoAdUdpVehicleAnnouncementTxPdu

IDs in the COM-Stack.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* The DoIPSoAdUdpVehicleAnnouncementTxPduId is required by the API

the IPdu has been transmitted successfully.

*Description* Reference to the "global" PDU structure to allow harmonization of handle

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

This container describes the routing activation possibilities by representing for each container a possible routing activation request message to the DoIP entity and the according references to the activated diagnostic

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Link time* -- *Post-build time* --

call DoIP\_SoAdIfTxConfirmation() that is called by the SoAd to confirm that

Container describes the Callbackfunction to call on a Routing Activation Request for Authentication. If this container is configured

DoIPRoutingActivationAuthenticationFunc parameter is not present, the DoIP module will

<RoutingActivation>\_RoutingActivation with

"CB<RoutingActivation>RoutingActivation". <RoutingActivation> is the ShortName of the

Container describes the Callbackfunction to call on a Routing Activation Request for Confirmation. If this container is configured but the DoIPRoutingActivationConfirmationFunc parameter is not present the DoIP module will

<RoutingActivation>\_RoutingActivation with

"CB<RoutingActivation>RoutingActivation". <RoutingActivation> is the ShortName of the

use an RPort of ServiceInterface

DoIPRoutingActiviation container.

use an RPort of ServiceInterface

123 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

*Post-Build Variant Value* true

*Multiplicity* 0..1

*Default value* false

*Scope / Dependency* scope: local

*Multiplicity* 1..65535

*Scope / Dependency* scope: local

DoIPRoutingActivationAuthenticationCallbac

<sup>k</sup>0..1

DoIPRoutingActivationConfirmationCallback 0..1

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Post-Build Variant* 

*Included Containers* 

*Class* 

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_DoIP\_00096 :** 

*Parent Container* DoIPRoutingActivation

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_DoIP\_00034 :**  *Name* DoIPTargetAddressRef *Parent Container* DoIPRoutingActivation

*Name* DoIPRoutingActivationSecurityRequired

activation.

*Type* Reference to [ DoIPTargetAddress ]

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Indicates if a routing activation requires a secure TCP connection

*Description* Reference to all DoIPTargetAddress which are activated on this Routing

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Container Name Multiplicity Scope / Dependency* 

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

but the

the name

the name

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

DoIPRoutingActiviation container.

DoIPRoutingActivation: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 255

DoIPRoutingActivationNumber: EcucIntegerParamDef

DoIPRoutingActivationConfirmationCallback: EcucParamConfContainerDef

DoIPRoutingActivationAuthenticationCallback: EcucParamConfContainerDef

DoIPRoutingActivationSecurityRequired: EcucBooleanParamDef defaultValue = false lowerMultiplicity = 0 upperMultiplicity = 1

<span id="page-123-0"></span>**10.2.24 DoIPRoutingActivationAuthenticationCallback**

*Container Name* DoIPRoutingActivationAuthenticationCallback

DoIPTargetAddressRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 65535

lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

+reference

+parameter

+subContainer

+parameter

*SWS Item* **ECUC\_DoIP\_00035 :** 

*Parent Container* DoIPRoutingActivation

*Description* 

*Configuration Parameters* 

lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 255

124 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

DoIP module will use an RPort of ServiceInterface <RoutingActivation>\_RoutingActivation with the name

ShortName of the DoIPRoutingActiviation container.

AUTOSAR CP R19-11

DoIPRoutingActivationConfirmationFunc: EcucFunctionNameDef

DoIPRoutingActivationConfirmationReqLength: EcucIntegerParamDef

DoIPRoutingActivationConfirmationResLength: EcucIntegerParamDef

DoIPRoutingActivationAuthenticationFunc: EcucFunctionNameDef

DoIPRoutingActivationAuthenticationReqLength: EcucIntegerParamDef

DoIPRoutingActivationAuthenticationResLength: EcucIntegerParamDef

lowerMultiplicity = 0 upperMultiplicity = 1

DoIPTargetAddress: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 65535

min = 0 max = 4

min = 0 max = 4

min = 0 max = 4

+parameter

+parameter

+parameter

+destination

+parameter

+parameter

+parameter

Container describes the Callbackfunction to call on a Routing Activation Request for Authentication. If this container is configured but the DoIPRoutingActivationAuthenticationFunc parameter is not present, the

"CB<RoutingActivation>RoutingActivation". <RoutingActivation> is the

min = 0 max = 4

lowerMultiplicity = 0 upperMultiplicity = 1

125 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Describes the amount of bytes used to read by the authentication function

on routing activation. If 0 is configured as length the parameter

AuthenticationResData will not be fetched via the API.

*SWS Item* **ECUC\_DoIP\_00039 :** 

*Type* EcucFunctionNameDef

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* --

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity* 1

*Multiplicity* 1

*Range* 0 .. 4 *Default value* -- *Post-Build Variant Value* false

*Range* 0 .. 4 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_DoIP\_00040 :** 

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_DoIP\_00041 :** 

*Type* EcucIntegerParamDef

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*Name* DoIPRoutingActivationAuthenticationFunc *Parent Container* DoIPRoutingActivationAuthenticationCallback

*Description* Direct C Callback function to trigger the authentication function for routing

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Describes the amount of bytes used to handle to the authentication

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Name* DoIPRoutingActivationAuthenticationResLength *Parent Container* DoIPRoutingActivationAuthenticationCallback

AuthenticationReqData will not be handled to the API.

*Name* DoIPRoutingActivationAuthenticationReqLength *Parent Container* DoIPRoutingActivationAuthenticationCallback

activation. If the DoIPRoutingActivationAuthenticationFunc parameter is present, the DoIP module will not use an RPort of ServiceInterface <RoutingActivation>\_RoutingActivation but call the configured function.

*Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

function on routing activation. If 0 is configured as length the parameter

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-

BUILD

Container describes the Callbackfunction to call on a Routing Activation

"CB<RoutingActivation>RoutingActivation". <RoutingActivation> is the

activation. If the DoIPRoutingActivationConfirmationFunc parameter is present the DoIP module will not use an RPort of ServiceInterface <RoutingActivation>\_RoutingActivation but call the configured function.

*Pre-compile time* X VARIANT-PRE-COMPILE

on routing activation. If 0 is configured as length the parameter

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

DoIPRoutingActivationConfirmationFunc parameter is not present the DoIP

Request for Confirmation. If this container is configured but the

module will use an RPort of ServiceInterface

*Description* Direct C Callback function to trigger the confirmation function for routing

<RoutingActivation>\_RoutingActivation with the name

ShortName of the DoIPRoutingActiviation container.

*Post-build time* --

<span id="page-125-0"></span>**10.2.25 DoIPRoutingActivationConfirmationCallback**

*Container Name* DoIPRoutingActivationConfirmationCallback

*Name* DoIPRoutingActivationConfirmationFunc *Parent Container* DoIPRoutingActivationConfirmationCallback

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_DoIP\_00061 :** 

*Parent Container* DoIPRoutingActivation

*SWS Item* **ECUC\_DoIP\_00036 :** 

*Type* EcucFunctionNameDef

*No Included Containers* 

*Description* 

*Configuration Parameters* 

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* --

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity* 1

*SWS Item* **ECUC\_DoIP\_00037 :** 

*Type* EcucIntegerParamDef

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

126 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

*Description* Describes the amount of bytes used to handle to the confirmation function

ConfirmedReqData will not be handled to the API.

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Name* DoIPRoutingActivationConfirmationReqLength *Parent Container* DoIPRoutingActivationConfirmationCallback

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

127 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* This container describes the properties of the possible connectable Tester

*Description* Specifies the number of original Diagnostic request bytes the DoIP entity

responses on a NACK of a diagnostic response message to the Tester.

for the DoIP entity.

*Range* 0 .. 4 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity* 1

*No Included Containers* 

*Post-Build Variant* 

<span id="page-126-0"></span>**10.2.26 DoIPTester**

*Multiplicity* false

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Range* 0 .. 4 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_DoIP\_00038 :** 

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_DoIP\_00031 :** 

*SWS Item* **ECUC\_DoIP\_00042 :**  *Name* DoIPNumByteDiagAckNack

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*Container Name* DoIPTester *Parent Container* DoIPInterface

*Parent Container* DoIPTester

*Scope / Dependency* scope: local

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Describes the amount of bytes used to read by the confirmation function

ConfirmedResData will not be fetched via the API.

on routing activation. If 0 is configured as length the parameter

*Name* DoIPRoutingActivationConfirmationResLength *Parent Container* DoIPRoutingActivationConfirmationCallback

128 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

*SWS Item* **ECUC\_DoIP\_00043 :** 

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_DoIP\_00062 :**  *Name* DoIPRoutingActivationRef

message.

*Type* Reference to [ DoIPRoutingActivation ]

*Description* Source Address of the Tester sent via routing activation or diagnostic

*Description* Reference to a DoIPRoutingActivation describing the possible routing

activations of the DoIPTester

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

min = 0 max = 4294967295

min = 0 max = 65535

+parameter

+parameter

DoIPRoutingActivationRef: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = 255

+reference +destination

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

DoIPNumByteDiagAckNack: EcucIntegerParamDef

DoIPTesterSA: EcucIntegerParamDef

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Name* DoIPTesterSA *Parent Container* DoIPTester

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*Parent Container* DoIPTester

*Scope / Dependency* scope: local

*No Included Containers* 

DoIPTester: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 255

*Multiplicity* 1..255

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

AUTOSAR CP R19-11

DoIPRoutingActivation: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 255

129 of 129 Document ID 418: AUTOSAR\_SWS\_DiagnosticOverIP - AUTOSAR confidential -

<span id="page-128-0"></span>**10.3Published Information**

[\[14\].](#page-8-8)

For details refer to the chapter 10.3 "Published Information" in *SWS\_BSWGeneral*