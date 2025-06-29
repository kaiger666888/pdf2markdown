• Editorial changes and bug fixes

handling for AP compatibility

• Editorial changes

• Editorial changes

servers was added

both documents

• Editorial changes

5

1 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

• Adaptions in IPv4/6 SD endpoint options

• Contradicting requirements improved

• Removal of *Explicit Initial Data Control Flag* and *Initial Data Requested Flag*

• Consideration of the connection status of a security associations for clients and

• Moved specification item from *CP SWS*

• Contradicting requirements improved

*ServiceDiscovery* to *FO PRS SOMEIPServiceDiscoveryProtocol* based on harmonization activities of

• Introduced optional functionality to subscribe to a multicast address pre-defined by a ClientService

Protocol Specification

**Document Title** SOME/IP Service Discovery

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published **Part of AUTOSAR Standard** Foundation **Part of Standard Release** R24-11

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 802

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

**–** Startup Behavior (random value)

**–** Load Balancing option behavior

• Contradicting requirements improved

• Changed Document Status from Final to

• Clarify load balancing option usage

• Contradicting requirements improved

• Configuration Parameters SD\_PORT and SD\_MULTICAST\_IP are added and

• Rules relating to Options are reordered

• Redundant requirements removed

**–** Service Versioning in VLAN

• Introduce retry max counter for subscription of Eventgroup

**–** Re-boot Detection

• Editorial changes

• Editorial changes

• No content changes

• minor changes

• Editorial changes

defined

2 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

• Initial Release

published

4

• Clarify:

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2019-11-28 R19-11

2019-03-29 1.5.1

2018-10-31 1.5.0

2018-03-29 1.4.0

2017-12-08 1.3.0

2017-10-27 1.2.0

2017-03-31 1.1.0

2016-11-30 1.0.0

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and overview](#page-5-0) 6

[2 Use Cases](#page-7-0) 8

[3 Protocol Requirements](#page-8-0) 9

[4 Acronyms and Abbreviations](#page-16-0) 17

[5 Protocol specification](#page-18-0) 19

[5.1 SOME/IP Service Discovery \(SOME/IP-SD\)](#page-18-1) . . . . . . . . . . . . . . . 19 [5.1.1 General](#page-18-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [5.1.1.1 Terms and Definitions](#page-18-3) . . . . . . . . . . . . . . . . . 19 [5.1.2 SOME/IP-SD Message Format](#page-18-4) . . . . . . . . . . . . . . . . . 19 [5.1.2.1 General Requirements](#page-18-5) . . . . . . . . . . . . . . . . . 19 [5.1.2.2 SOME/IP-SD Header](#page-23-0) . . . . . . . . . . . . . . . . . . 24 [5.1.2.3 Entry Format](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . 27 [5.1.2.4 Options Format](#page-29-0) . . . . . . . . . . . . . . . . . . . . . 30 [5.1.2.5 Service Entries](#page-47-0) . . . . . . . . . . . . . . . . . . . . . 48 [5.1.2.6 Endpoint Handling for Services and Events](#page-51-0) . . . . . 52 [5.1.3 Service Discovery Messages](#page-55-0) . . . . . . . . . . . . . . . . . . 56 [5.1.3.1 Eventgroup Entry](#page-56-0) . . . . . . . . . . . . . . . . . . . . 57 [5.1.4 Service Discovery Communication Behavior](#page-61-0) . . . . . . . . . 62 [5.1.4.1 Startup Behavior](#page-62-0) . . . . . . . . . . . . . . . . . . . . 63 [5.1.4.2 Server Answer Behavior](#page-66-0) . . . . . . . . . . . . . . . . 67 [5.1.4.3 Shutdown Behavior](#page-67-0) . . . . . . . . . . . . . . . . . . . 68 [5.1.4.4 State Machines](#page-68-0) . . . . . . . . . . . . . . . . . . . . . 69 [5.1.4.5 SOME/IP-SD Mechanisms and Errors](#page-78-0) . . . . . . . . 79 [5.1.4.6 Error Handling](#page-79-0) . . . . . . . . . . . . . . . . . . . . . 80 [5.1.5 Non-SOME/IP protocols with SOME/IP-SD](#page-83-0) . . . . . . . . . . 84 [5.1.6 Publish/Subscribe with SOME/IP and SOME/IP-SD](#page-86-0) . . . . . 87

[5.1.7 Reserved and special identifiers for SOME/IP and SOME/IP-](#page-107-0)

[6 Configuration Parameters](#page-109-0) 110

[7 Protocol Usage](#page-110-0) 111

4 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

[7.1 Mandatory Feature Set and Basic Behavior](#page-110-1) . . . . . . . . . . . . . . . 111 [7.2 Migration and Compatibility](#page-113-0) . . . . . . . . . . . . . . . . . . . . . . . . 114 [7.2.1 Supporting multiple versions of the same service.](#page-113-1) . . . . . . 114

[SD.](#page-107-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 108

[3.1 Requirements Traceability](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . 9

[1.1 Protocol purpose and objectives](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . 6 [1.2 Applicability of the protocol](#page-5-2) . . . . . . . . . . . . . . . . . . . . . . . . . 6 [1.2.1 Constraints and assumptions](#page-5-3) . . . . . . . . . . . . . . . . . . 6 [1.3 Dependencies](#page-5-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [1.3.1 Dependencies to other protocol layers](#page-5-5) . . . . . . . . . . . . . 6

**Contents**

[8 References](#page-115-0) 116

[A Change history of AUTOSAR traceable items](#page-116-0) 117

[R24-11](#page-116-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 117 [A.1.1 Added Specification Items in R24-11](#page-116-2) . . . . . . . . . . . . . . 117 [A.1.2 Changed Specification Items in R24-11](#page-116-3) . . . . . . . . . . . . 117 [A.1.3 Deleted Specification Items in R24-11](#page-117-0) . . . . . . . . . . . . . 118

[lease R23-11](#page-117-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 118 [A.2.1 Added Specification Items in R23-11](#page-117-2) . . . . . . . . . . . . . . 118 [A.2.2 Changed Specification Items in R23-11](#page-118-0) . . . . . . . . . . . . 119 [A.2.3 Deleted Specification Items in R23-11](#page-118-1) . . . . . . . . . . . . . 119

[A.1 Specification Item Changes between AUTOSAR Release R23-11 and](#page-116-1)

[A.2 Traceable item history of this document according to AUTOSAR Re-](#page-117-1)

5 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

This protocol specification specifies the format, message sequences, and semantics

The main tasks of the Service Discovery Protocol are communicating the availability of functional entities called service instances in the in-vehicle communication as well as controlling the send behavior of event messages. This allows sending only event messages to receivers requiring them (Publish/Subscribe). The solution described here is also known as SOME/IP-SD (Scalable service-Oriented MiddlewarE over IP -

<span id="page-5-0"></span>**1 Introduction and overview**

<span id="page-5-1"></span>**1.1 Protocol purpose and objectives**

• Detect when service instances are available.

• Implement the Publish/Subscribe handling.

SOME/IP-SD can be used for service discovery in vehicle networks.

• SOME/IP-SD supports only IP-based communication.

subscription is handled via multicast communication:

**–** Initial events should be transported via unicast.

• The network communication design has to consider the following limitations, if a

SOME/IP-SD depends on SOME/IP. SOME/IP itself supports both TCP and UDP com-

6 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

munications but SOME/IP-SD uses only UDP (See [\[PRS\\_SOMEIPSD\\_00220\]](#page-18-6)).

<span id="page-5-2"></span>**1.2 Applicability of the protocol**

<span id="page-5-3"></span>**1.2.1 Constraints and assumptions**

<span id="page-5-4"></span>**1.3 Dependencies**

The SOME/IP-SD has the following constraints:

<span id="page-5-5"></span>**1.3.1 Dependencies to other protocol layers**

Service Discovery).

SOME/IP-SD is used to

• Locate service instances.

of the Protocol SOME/IP Service Discovery (SOME/IP-SD).

**Figure 1.1: SOME/IP-SD Dependencies to other protocol layers**

7 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

A server is offering a service instance to the network without the need to statically configure the endpoint of the service instance on the client side. This also includes

A Client finds a desired service instance and subscribes

Instances at runtime; thus, avoiding static configuration.

to its eventgroups without knowing the server's

Clients can be dynamically connected to Service

the availability of the service instance.

endpoint(s).

8 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

<span id="page-7-0"></span>**2 Use Cases**

**UC\_001** Service

**UC\_002** Service

**UC\_003** Flexible com-

*ID Name Description*

Subscription

munication paths

Offering

[\[PRS\\_SOMEIPSD\\_00151\]](#page-20-0) [\[PRS\\_SOMEIPSD\\_00152\]](#page-20-1) [\[PRS\\_SOMEIPSD\\_00153\]](#page-20-2) [\[PRS\\_SOMEIPSD\\_00154\]](#page-21-0) [\[PRS\\_SOMEIPSD\\_00157\]](#page-21-1) [\[PRS\\_SOMEIPSD\\_00158\]](#page-21-2) [\[PRS\\_SOMEIPSD\\_00159\]](#page-21-3) [\[PRS\\_SOMEIPSD\\_00160\]](#page-21-4) [\[PRS\\_SOMEIPSD\\_00161\]](#page-21-5) [\[PRS\\_SOMEIPSD\\_00162\]](#page-21-6) [\[PRS\\_SOMEIPSD\\_00163\]](#page-21-7) [\[PRS\\_SOMEIPSD\\_00164\]](#page-22-0) [\[PRS\\_SOMEIPSD\\_00250\]](#page-20-3) [\[PRS\\_SOMEIPSD\\_00251\]](#page-19-0) [\[PRS\\_SOMEIPSD\\_00252\]](#page-23-1) [\[PRS\\_SOMEIPSD\\_00600\]](#page-55-1) [\[PRS\\_SOMEIPSD\\_00853\]](#page-22-1)

[\[PRS\\_SOMEIPSD\\_00256\]](#page-24-0) [\[PRS\\_SOMEIPSD\\_00259\]](#page-24-1) [\[PRS\\_SOMEIPSD\\_00540\]](#page-25-0) [\[PRS\\_SOMEIPSD\\_00601\]](#page-55-2) [\[PRS\\_SOMEIPSD\\_00602\]](#page-55-3) [\[PRS\\_SOMEIPSD\\_00631\]](#page-24-2) [\[PRS\\_SOMEIPSD\\_00702\]](#page-25-1)

[\[PRS\\_SOMEIPSD\\_00238\]](#page-18-7) [\[PRS\\_SOMEIPSD\\_00239\]](#page-18-8) [\[PRS\\_SOMEIPSD\\_00256\]](#page-24-0) [\[PRS\\_SOMEIPSD\\_00323\]](#page-38-0) [\[PRS\\_SOMEIPSD\\_00324\]](#page-38-1) [\[PRS\\_SOMEIPSD\\_00325\]](#page-39-0) [\[PRS\\_SOMEIPSD\\_00326\]](#page-39-1) [\[PRS\\_SOMEIPSD\\_00331\]](#page-40-0) [\[PRS\\_SOMEIPSD\\_00332\]](#page-40-1) [\[PRS\\_SOMEIPSD\\_00333\]](#page-41-0) [\[PRS\\_SOMEIPSD\\_00545\]](#page-42-0) [\[PRS\\_SOMEIPSD\\_00601\]](#page-55-2) [\[PRS\\_SOMEIPSD\\_00603\]](#page-56-1) [\[PRS\\_SOMEIPSD\\_00631\]](#page-24-2) [\[PRS\\_SOMEIPSD\\_00847\]](#page-39-2) [\[PRS\\_SOMEIPSD\\_00848\]](#page-40-2) [\[PRS\\_SOMEIPSD\\_00849\]](#page-41-1) [\[PRS\\_SOMEIPSD\\_00850\]](#page-42-1)

[\[PRS\\_SOMEIPSD\\_00437\]](#page-83-1) [\[PRS\\_SOMEIPSD\\_00438\]](#page-83-2) [\[PRS\\_SOMEIPSD\\_00439\]](#page-84-0) [\[PRS\\_SOMEIPSD\\_00440\]](#page-84-1)

[\[PRS\\_SOMEIPSD\\_00512\]](#page-114-0) [\[PRS\\_SOMEIPSD\\_00806\]](#page-114-1)

<span id="page-8-0"></span>**3 Protocol Requirements**

<span id="page-8-1"></span>**3.1 Requirements Traceability**

Protocol

<span id="page-8-3"></span>**[RS\_SOMEIPSD\_-**

<span id="page-8-4"></span>**[RS\_SOMEIPSD\_-**

<span id="page-8-2"></span>**[RS\_SOMEIPSD\_-**

<span id="page-8-5"></span>**[RS\_SOMEIPSD\_-**

<span id="page-8-6"></span>**[RS\_SOMEIPSD\_-**

**00004]**

**00005]**

**00002]**

**00003]**

**00001]**

**Requirement Description Satisfied by**

SOME/IP Service Discovery Protocol shall be used on top of SOME/IP

SOME/IP Service Discovery Protocol shall support unicast messages

SOME/IP Service Discovery Protocol shall support multicast messages

SOME/IP Service Discovery Protocol shall support SOME/IP and non-SOME/IP services

SOME/IP Service Discovery Protocol shall support different versions of the

5

9 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

same service

[\[PRS\\_SOMEIPSD\\_00253\]](#page-23-2) [\[PRS\\_SOMEIPSD\\_00254\]](#page-23-3) [\[PRS\\_SOMEIPSD\\_00255\]](#page-23-4) [\[PRS\\_SOMEIPSD\\_00258\]](#page-24-3) [\[PRS\\_SOMEIPSD\\_00261\]](#page-25-2) [\[PRS\\_SOMEIPSD\\_00262\]](#page-25-3) [\[PRS\\_SOMEIPSD\\_00263\]](#page-25-4) [\[PRS\\_SOMEIPSD\\_00264\]](#page-25-5) [\[PRS\\_SOMEIPSD\\_00265\]](#page-25-6) [\[PRS\\_SOMEIPSD\\_00266\]](#page-26-1) [\[PRS\\_SOMEIPSD\\_00267\]](#page-26-2) [\[PRS\\_SOMEIPSD\\_00268\]](#page-26-3) [\[PRS\\_SOMEIPSD\\_00270\]](#page-27-0) [\[PRS\\_SOMEIPSD\\_00273\]](#page-29-1) [\[PRS\\_SOMEIPSD\\_00275\]](#page-30-0) [\[PRS\\_SOMEIPSD\\_00276\]](#page-30-1) [\[PRS\\_SOMEIPSD\\_00277\]](#page-30-2) [\[PRS\\_SOMEIPSD\\_00278\]](#page-30-3) [\[PRS\\_SOMEIPSD\\_00279\]](#page-31-0) [\[PRS\\_SOMEIPSD\\_00280\]](#page-31-1) [\[PRS\\_SOMEIPSD\\_00281\]](#page-31-2) [\[PRS\\_SOMEIPSD\\_00282\]](#page-31-3) [\[PRS\\_SOMEIPSD\\_00283\]](#page-31-4) [\[PRS\\_SOMEIPSD\\_00284\]](#page-31-5) [\[PRS\\_SOMEIPSD\\_00285\]](#page-31-6) [\[PRS\\_SOMEIPSD\\_00286\]](#page-31-7) [\[PRS\\_SOMEIPSD\\_00287\]](#page-32-0) [\[PRS\\_SOMEIPSD\\_00305\]](#page-34-0) [\[PRS\\_SOMEIPSD\\_00306\]](#page-34-1) [\[PRS\\_SOMEIPSD\\_00307\]](#page-34-2) [\[PRS\\_SOMEIPSD\\_00310\]](#page-35-0) [\[PRS\\_SOMEIPSD\\_00314\]](#page-36-0) [\[PRS\\_SOMEIPSD\\_00315\]](#page-36-1) [\[PRS\\_SOMEIPSD\\_00319\]](#page-37-0) [\[PRS\\_SOMEIPSD\\_00320\]](#page-37-1) [\[PRS\\_SOMEIPSD\\_00321\]](#page-37-2) [\[PRS\\_SOMEIPSD\\_00380\]](#page-35-1) [\[PRS\\_SOMEIPSD\\_00547\]](#page-43-0) [\[PRS\\_SOMEIPSD\\_00548\]](#page-43-1) [\[PRS\\_SOMEIPSD\\_00549\]](#page-44-0) [\[PRS\\_SOMEIPSD\\_00550\]](#page-44-1) [\[PRS\\_SOMEIPSD\\_00551\]](#page-44-2) [\[PRS\\_SOMEIPSD\\_00552\]](#page-44-3) [\[PRS\\_SOMEIPSD\\_00554\]](#page-45-0) [\[PRS\\_SOMEIPSD\\_00555\]](#page-46-0) [\[PRS\\_SOMEIPSD\\_00556\]](#page-46-1) [\[PRS\\_SOMEIPSD\\_00557\]](#page-46-2) [\[PRS\\_SOMEIPSD\\_00558\]](#page-46-3) [\[PRS\\_SOMEIPSD\\_00559\]](#page-46-4) [\[PRS\\_SOMEIPSD\\_00650\]](#page-43-2) [\[PRS\\_SOMEIPSD\\_00651\]](#page-43-3) [\[PRS\\_SOMEIPSD\\_00654\]](#page-45-1) [\[PRS\\_SOMEIPSD\\_00807\]](#page-35-2) [\[PRS\\_SOMEIPSD\\_00835\]](#page-36-2) [\[PRS\\_SOMEIPSD\\_00836\]](#page-38-2) [\[PRS\\_SOMEIPSD\\_00837\]](#page-47-1) [\[PRS\\_SOMEIPSD\\_00845\]](#page-28-0) [\[PRS\\_SOMEIPSD\\_00854\]](#page-43-4) [\[PRS\\_SOMEIPSD\\_00855\]](#page-45-2) [\[PRS\\_SOMEIPSD\\_00856\]](#page-43-5) [\[PRS\\_SOMEIPSD\\_00857\]](#page-44-4) [\[PRS\\_SOMEIPSD\\_00859\]](#page-46-5) [\[PRS\\_SOMEIPSD\\_00860\]](#page-47-2)

4

5

10 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

**Requirement Description Satisfied by**

Discovery message

SOME/IP Service Discovery Protocol shall define the format of the Service

<span id="page-9-0"></span>**[RS\_SOMEIPSD\_-**

**00006]**

[\[PRS\\_SOMEIPSD\\_00496\]](#page-110-2) [\[PRS\\_SOMEIPSD\\_00497\]](#page-110-3) [\[PRS\\_SOMEIPSD\\_00498\]](#page-111-0) [\[PRS\\_SOMEIPSD\\_00500\]](#page-111-1) [\[PRS\\_SOMEIPSD\\_00501\]](#page-111-2) [\[PRS\\_SOMEIPSD\\_00502\]](#page-112-0) [\[PRS\\_SOMEIPSD\\_00503\]](#page-112-1) [\[PRS\\_SOMEIPSD\\_00504\]](#page-113-2) [\[PRS\\_SOMEIPSD\\_00821\]](#page-113-3)

[\[PRS\\_SOMEIPSD\\_00350\]](#page-47-3) [\[PRS\\_SOMEIPSD\\_00351\]](#page-47-4) [\[PRS\\_SOMEIPSD\\_00496\]](#page-110-2) [\[PRS\\_SOMEIPSD\\_00500\]](#page-111-1) [\[PRS\\_SOMEIPSD\\_00501\]](#page-111-2) [\[PRS\\_SOMEIPSD\\_00512\]](#page-114-0) [\[PRS\\_SOMEIPSD\\_00528\]](#page-48-0) [\[PRS\\_SOMEIPSD\\_00583\]](#page-51-1) [\[PRS\\_SOMEIPSD\\_00806\]](#page-114-1) [\[PRS\\_SOMEIPSD\\_00825\]](#page-48-1) [\[PRS\\_SOMEIPSD\\_00839\]](#page-48-2)

[\[PRS\\_SOMEIPSD\\_00277\]](#page-30-2)

[\[PRS\\_SOMEIPSD\\_00220\]](#page-18-6) [\[PRS\\_SOMEIPSD\\_00305\]](#page-34-0) [\[PRS\\_SOMEIPSD\\_00306\]](#page-34-1) [\[PRS\\_SOMEIPSD\\_00307\]](#page-34-2) [\[PRS\\_SOMEIPSD\\_00310\]](#page-35-0) [\[PRS\\_SOMEIPSD\\_00314\]](#page-36-0) [\[PRS\\_SOMEIPSD\\_00315\]](#page-36-1) [\[PRS\\_SOMEIPSD\\_00319\]](#page-37-0) [\[PRS\\_SOMEIPSD\\_00320\]](#page-37-1) [\[PRS\\_SOMEIPSD\\_00321\]](#page-37-2) [\[PRS\\_SOMEIPSD\\_00380\]](#page-35-1) [\[PRS\\_SOMEIPSD\\_00547\]](#page-43-0) [\[PRS\\_SOMEIPSD\\_00548\]](#page-43-1) [\[PRS\\_SOMEIPSD\\_00549\]](#page-44-0) [\[PRS\\_SOMEIPSD\\_00550\]](#page-44-1) [\[PRS\\_SOMEIPSD\\_00551\]](#page-44-2) [\[PRS\\_SOMEIPSD\\_00552\]](#page-44-3) [\[PRS\\_SOMEIPSD\\_00554\]](#page-45-0) [\[PRS\\_SOMEIPSD\\_00555\]](#page-46-0) [\[PRS\\_SOMEIPSD\\_00556\]](#page-46-1) [\[PRS\\_SOMEIPSD\\_00557\]](#page-46-2) [\[PRS\\_SOMEIPSD\\_00558\]](#page-46-3) [\[PRS\\_SOMEIPSD\\_00559\]](#page-46-4) [\[PRS\\_SOMEIPSD\\_00650\]](#page-43-2) [\[PRS\\_SOMEIPSD\\_00651\]](#page-43-3) [\[PRS\\_SOMEIPSD\\_00654\]](#page-45-1) [\[PRS\\_SOMEIPSD\\_00807\]](#page-35-2) [\[PRS\\_SOMEIPSD\\_00835\]](#page-36-2) [\[PRS\\_SOMEIPSD\\_00836\]](#page-38-2) [\[PRS\\_SOMEIPSD\\_00837\]](#page-47-1) [\[PRS\\_SOMEIPSD\\_00854\]](#page-43-4) [\[PRS\\_SOMEIPSD\\_00855\]](#page-45-2) [\[PRS\\_SOMEIPSD\\_00856\]](#page-43-5) [\[PRS\\_SOMEIPSD\\_00857\]](#page-44-4) [\[PRS\\_SOMEIPSD\\_00859\]](#page-46-5) [\[PRS\\_SOMEIPSD\\_00860\]](#page-47-2)

4

5

11 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

**Requirement Description Satisfied by**

SOME/IP Service Discovery Protocol shall define ordered feature sets for compliance of implementations

SOME/IP Service Discovery Protocol shall support to find the location of

SOME/IP Service Discovery Protocol shall support to transport text-based

SOME/IP Service Discovery Protocol shall provide support to transport

service instances

names of services

optional data

<span id="page-10-3"></span>**[RS\_SOMEIPSD\_-**

<span id="page-10-2"></span>**[RS\_SOMEIPSD\_-**

<span id="page-10-1"></span>**[RS\_SOMEIPSD\_-**

<span id="page-10-0"></span>**[RS\_SOMEIPSD\_-**

**00007]**

**00008]**

**00009]**

**00010]**

[\[PRS\\_SOMEIPSD\\_00542\]](#page-32-1) [\[PRS\\_SOMEIPSD\\_00544\]](#page-33-0) [\[PRS\\_SOMEIPSD\\_00711\]](#page-33-1) [\[PRS\\_SOMEIPSD\\_00712\]](#page-33-2) [\[PRS\\_SOMEIPSD\\_00713\]](#page-33-3) [\[PRS\\_SOMEIPSD\\_00714\]](#page-33-4)

[\[PRS\\_SOMEIPSD\\_00133\]](#page-62-1) [\[PRS\\_SOMEIPSD\\_00397\]](#page-62-2) [\[PRS\\_SOMEIPSD\\_00427\]](#page-67-1) [\[PRS\\_SOMEIPSD\\_00826\]](#page-50-0) [\[PRS\\_SOMEIPSD\\_00827\]](#page-50-1)

[\[PRS\\_SOMEIPSD\\_00355\]](#page-49-0) [\[PRS\\_SOMEIPSD\\_00356\]](#page-49-1) [\[PRS\\_SOMEIPSD\\_00357\]](#page-49-2) [\[PRS\\_SOMEIPSD\\_00358\]](#page-49-3) [\[PRS\\_SOMEIPSD\\_00359\]](#page-50-2) [\[PRS\\_SOMEIPSD\\_00360\]](#page-51-2) [\[PRS\\_SOMEIPSD\\_00361\]](#page-52-0) [\[PRS\\_SOMEIPSD\\_00362\]](#page-52-1) [\[PRS\\_SOMEIPSD\\_00443\]](#page-86-1) [\[PRS\\_SOMEIPSD\\_00446\]](#page-86-2) [\[PRS\\_SOMEIPSD\\_00457\]](#page-91-0) [\[PRS\\_SOMEIPSD\\_00480\]](#page-52-2) [\[PRS\\_SOMEIPSD\\_00481\]](#page-53-0) [\[PRS\\_SOMEIPSD\\_00496\]](#page-110-2) [\[PRS\\_SOMEIPSD\\_00500\]](#page-111-1) [\[PRS\\_SOMEIPSD\\_00504\]](#page-113-2) [\[PRS\\_SOMEIPSD\\_00512\]](#page-114-0) [\[PRS\\_SOMEIPSD\\_00529\]](#page-48-3) [\[PRS\\_SOMEIPSD\\_00530\]](#page-48-4) [\[PRS\\_SOMEIPSD\\_00583\]](#page-51-1) [\[PRS\\_SOMEIPSD\\_00801\]](#page-52-3) [\[PRS\\_SOMEIPSD\\_00802\]](#page-52-4) [\[PRS\\_SOMEIPSD\\_00806\]](#page-114-1) [\[PRS\\_SOMEIPSD\\_00821\]](#page-113-3) [\[PRS\\_SOMEIPSD\\_00825\]](#page-48-1) [\[PRS\\_SOMEIPSD\\_00826\]](#page-50-0) [\[PRS\\_SOMEIPSD\\_00827\]](#page-50-1) [\[PRS\\_SOMEIPSD\\_00839\]](#page-48-2) [\[PRS\\_SOMEIPSD\\_00841\]](#page-56-2)

[\[PRS\\_SOMEIPSD\\_00363\]](#page-50-3) [\[PRS\\_SOMEIPSD\\_00364\]](#page-50-4) [\[PRS\\_SOMEIPSD\\_00443\]](#page-86-1) [\[PRS\\_SOMEIPSD\\_00446\]](#page-86-2) [\[PRS\\_SOMEIPSD\\_00496\]](#page-110-2) [\[PRS\\_SOMEIPSD\\_00500\]](#page-111-1) [\[PRS\\_SOMEIPSD\\_00583\]](#page-51-1) [\[PRS\\_SOMEIPSD\\_00840\]](#page-50-5)

4

**Requirement Description Satisfied by**

balancing

services

SOME/IP Service Discovery Protocol shall provide support for load

SOME/IP Service Discovery Protocol shall support to detect whether service instances are active

SOME/IP Service Discovery Protocol shall support to offer published

SOME/IP Service Discovery Protocol shall support to stop offering services

5

12 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

<span id="page-11-0"></span>**[RS\_SOMEIPSD\_-**

<span id="page-11-2"></span>**[RS\_SOMEIPSD\_-**

<span id="page-11-1"></span>**[RS\_SOMEIPSD\_-**

<span id="page-11-3"></span>**[RS\_SOMEIPSD\_-**

**00014]**

**00011]**

**00012]**

**00013]**

[\[PRS\\_SOMEIPSD\\_00120\]](#page-94-0) [\[PRS\\_SOMEIPSD\\_00121\]](#page-94-1) [\[PRS\\_SOMEIPSD\\_00122\]](#page-95-0) [\[PRS\\_SOMEIPSD\\_00385\]](#page-56-3) [\[PRS\\_SOMEIPSD\\_00386\]](#page-56-4) [\[PRS\\_SOMEIPSD\\_00387\]](#page-57-0) [\[PRS\\_SOMEIPSD\\_00390\]](#page-59-0) [\[PRS\\_SOMEIPSD\\_00391\]](#page-59-1) [\[PRS\\_SOMEIPSD\\_00392\]](#page-59-2) [\[PRS\\_SOMEIPSD\\_00393\]](#page-60-0) [\[PRS\\_SOMEIPSD\\_00394\]](#page-60-1) [\[PRS\\_SOMEIPSD\\_00443\]](#page-86-1) [\[PRS\\_SOMEIPSD\\_00446\]](#page-86-2) [\[PRS\\_SOMEIPSD\\_00449\]](#page-86-3) [\[PRS\\_SOMEIPSD\\_00450\]](#page-87-0) [\[PRS\\_SOMEIPSD\\_00453\]](#page-89-0) [\[PRS\\_SOMEIPSD\\_00457\]](#page-91-0) [\[PRS\\_SOMEIPSD\\_00461\]](#page-92-0) [\[PRS\\_SOMEIPSD\\_00462\]](#page-93-0) [\[PRS\\_SOMEIPSD\\_00463\]](#page-93-1) [\[PRS\\_SOMEIPSD\\_00464\]](#page-94-2) [\[PRS\\_SOMEIPSD\\_00465\]](#page-94-3) [\[PRS\\_SOMEIPSD\\_00466\]](#page-95-1) [\[PRS\\_SOMEIPSD\\_00467\]](#page-98-0) [\[PRS\\_SOMEIPSD\\_00468\]](#page-100-0) [\[PRS\\_SOMEIPSD\\_00470\]](#page-105-0) [\[PRS\\_SOMEIPSD\\_00472\]](#page-105-1) [\[PRS\\_SOMEIPSD\\_00484\]](#page-53-1) [\[PRS\\_SOMEIPSD\\_00486\]](#page-53-2) [\[PRS\\_SOMEIPSD\\_00487\]](#page-53-3) [\[PRS\\_SOMEIPSD\\_00488\]](#page-53-4) [\[PRS\\_SOMEIPSD\\_00489\]](#page-53-5) [\[PRS\\_SOMEIPSD\\_00490\]](#page-54-0) [\[PRS\\_SOMEIPSD\\_00496\]](#page-110-2) [\[PRS\\_SOMEIPSD\\_00500\]](#page-111-1) [\[PRS\\_SOMEIPSD\\_00501\]](#page-111-2) [\[PRS\\_SOMEIPSD\\_00504\]](#page-113-2) [\[PRS\\_SOMEIPSD\\_00512\]](#page-114-0) [\[PRS\\_SOMEIPSD\\_00527\]](#page-60-2) [\[PRS\\_SOMEIPSD\\_00566\]](#page-60-3) [\[PRS\\_SOMEIPSD\\_00570\]](#page-87-1) [\[PRS\\_SOMEIPSD\\_00571\]](#page-97-0) [\[PRS\\_SOMEIPSD\\_00572\]](#page-97-1) [\[PRS\\_SOMEIPSD\\_00577\]](#page-93-2) [\[PRS\\_SOMEIPSD\\_00583\]](#page-51-1) [\[PRS\\_SOMEIPSD\\_00806\]](#page-114-1) [\[PRS\\_SOMEIPSD\\_00808\]](#page-106-0) [\[PRS\\_SOMEIPSD\\_00809\]](#page-106-1) [\[PRS\\_SOMEIPSD\\_00810\]](#page-58-0) [\[PRS\\_SOMEIPSD\\_00821\]](#page-113-3) [\[PRS\\_SOMEIPSD\\_00828\]](#page-58-1) [\[PRS\\_SOMEIPSD\\_00829\]](#page-59-3) [\[PRS\\_SOMEIPSD\\_00830\]](#page-92-1) [\[PRS\\_SOMEIPSD\\_00842\]](#page-61-1) [\[PRS\\_SOMEIPSD\\_00846\]](#page-57-1) [\[PRS\\_SOMEIPSD\\_00851\]](#page-106-2) [\[PRS\\_SOMEIPSD\\_00861\]](#page-94-4) [\[PRS\\_SOMEIPSD\\_00862\]](#page-87-2)

4

5

13 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

**Requirement Description Satisfied by**

SOME/IP Service Discovery Protocol shall support to subscribe to events

<span id="page-12-0"></span>**[RS\_SOMEIPSD\_-**

**00015]**

[\[PRS\\_SOMEIPSD\\_00134\]](#page-105-2) [\[PRS\\_SOMEIPSD\\_00443\]](#page-86-1) [\[PRS\\_SOMEIPSD\\_00446\]](#page-86-2) [\[PRS\\_SOMEIPSD\\_00466\]](#page-95-1) [\[PRS\\_SOMEIPSD\\_00467\]](#page-98-0) [\[PRS\\_SOMEIPSD\\_00468\]](#page-100-0) [\[PRS\\_SOMEIPSD\\_00583\]](#page-51-1)

[\[PRS\\_SOMEIPSD\\_00388\]](#page-58-2) [\[PRS\\_SOMEIPSD\\_00389\]](#page-58-3) [\[PRS\\_SOMEIPSD\\_00427\]](#page-67-1) [\[PRS\\_SOMEIPSD\\_00428\]](#page-67-2) [\[PRS\\_SOMEIPSD\\_00429\]](#page-68-1) [\[PRS\\_SOMEIPSD\\_00430\]](#page-68-2) [\[PRS\\_SOMEIPSD\\_00431\]](#page-68-3) [\[PRS\\_SOMEIPSD\\_00432\]](#page-68-4) [\[PRS\\_SOMEIPSD\\_00452\]](#page-89-1) [\[PRS\\_SOMEIPSD\\_00453\]](#page-89-0) [\[PRS\\_SOMEIPSD\\_00454\]](#page-90-0) [\[PRS\\_SOMEIPSD\\_00496\]](#page-110-2) [\[PRS\\_SOMEIPSD\\_00500\]](#page-111-1) [\[PRS\\_SOMEIPSD\\_00574\]](#page-58-4) [\[PRS\\_SOMEIPSD\\_00751\]](#page-67-3) [\[PRS\\_SOMEIPSD\\_00752\]](#page-67-4)

[\[PRS\\_SOMEIPSD\\_00503\]](#page-112-1)

[\[PRS\\_SOMEIPSD\\_00125\]](#page-80-0) [\[PRS\\_SOMEIPSD\\_00126\]](#page-80-1) [\[PRS\\_SOMEIPSD\\_00127\]](#page-80-2) [\[PRS\\_SOMEIPSD\\_00128\]](#page-80-3) [\[PRS\\_SOMEIPSD\\_00129\]](#page-80-4) [\[PRS\\_SOMEIPSD\\_00130\]](#page-81-0) [\[PRS\\_SOMEIPSD\\_00131\]](#page-81-1) [\[PRS\\_SOMEIPSD\\_00132\]](#page-82-0) [\[PRS\\_SOMEIPSD\\_00231\]](#page-82-1) [\[PRS\\_SOMEIPSD\\_00232\]](#page-82-2) [\[PRS\\_SOMEIPSD\\_00233\]](#page-82-3) [\[PRS\\_SOMEIPSD\\_00234\]](#page-82-4) [\[PRS\\_SOMEIPSD\\_00235\]](#page-82-5) [\[PRS\\_SOMEIPSD\\_00454\]](#page-90-0) [\[PRS\\_SOMEIPSD\\_00803\]](#page-80-5) [\[PRS\\_SOMEIPSD\\_00832\]](#page-83-3) [\[PRS\\_SOMEIPSD\\_00844\]](#page-83-4) [\[PRS\\_SOMEIPSD\\_00852\]](#page-81-2)

[\[PRS\\_SOMEIPSD\\_00452\]](#page-89-1) [\[PRS\\_SOMEIPSD\\_00502\]](#page-112-0)

[\[PRS\\_SOMEIPSD\\_00350\]](#page-47-3) [\[PRS\\_SOMEIPSD\\_00351\]](#page-47-4)

[\[PRS\\_SOMEIPSD\\_00603\]](#page-56-1)

[\[PRS\\_SOMEIPSD\\_00502\]](#page-112-0)

4

**Requirement Description Satisfied by**

events

SOME/IP Service Discovery Protocol shall support to deny subscriptions

SOME/IP Service Discovery Protocol shall support to stop subscriptions to

SOME/IP Service Discovery Protocol shall support reboot detection of

SOME/IP Service Discovery Protocol shall standardize error handling

SOME/IP Service Discovery Protocol

SOME/IP Service Discovery protocol shall provide functionality to discover

SOME/IP Service Discovery shall operate in a distributed manner

SOME/IP Service Discovery shall support configurable timings

5

14 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

shall support TTL

services

service providers

<span id="page-13-1"></span>**[RS\_SOMEIPSD\_-**

<span id="page-13-3"></span>**[RS\_SOMEIPSD\_-**

<span id="page-13-7"></span>**[RS\_SOMEIPSD\_-**

<span id="page-13-4"></span>**[RS\_SOMEIPSD\_-**

<span id="page-13-5"></span>**[RS\_SOMEIPSD\_-**

<span id="page-13-0"></span>**[RS\_SOMEIPSD\_-**

<span id="page-13-2"></span>**[RS\_SOMEIPSD\_-**

<span id="page-13-6"></span>**[RS\_SOMEIPSD\_-**

**00020]**

**00021]**

**00022]**

**00024]**

**00018]**

**00019]**

**00016]**

**00017]**

5

5

15 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

[\[PRS\\_SOMEIPSD\\_00133\]](#page-62-1) [\[PRS\\_SOMEIPSD\\_00134\]](#page-105-2) [\[PRS\\_SOMEIPSD\\_00341\]](#page-29-2) [\[PRS\\_SOMEIPSD\\_00342\]](#page-29-3) [\[PRS\\_SOMEIPSD\\_00343\]](#page-29-4) [\[PRS\\_SOMEIPSD\\_00356\]](#page-49-1) [\[PRS\\_SOMEIPSD\\_00357\]](#page-49-2) [\[PRS\\_SOMEIPSD\\_00358\]](#page-49-3) [\[PRS\\_SOMEIPSD\\_00359\]](#page-50-2) [\[PRS\\_SOMEIPSD\\_00360\]](#page-51-2) [\[PRS\\_SOMEIPSD\\_00361\]](#page-52-0) [\[PRS\\_SOMEIPSD\\_00362\]](#page-52-1) [\[PRS\\_SOMEIPSD\\_00387\]](#page-57-0) [\[PRS\\_SOMEIPSD\\_00395\]](#page-62-3) [\[PRS\\_SOMEIPSD\\_00397\]](#page-62-2) [\[PRS\\_SOMEIPSD\\_00399\]](#page-63-0) [\[PRS\\_SOMEIPSD\\_00400\]](#page-63-1) [\[PRS\\_SOMEIPSD\\_00401\]](#page-63-2) [\[PRS\\_SOMEIPSD\\_00404\]](#page-63-3) [\[PRS\\_SOMEIPSD\\_00405\]](#page-63-4) [\[PRS\\_SOMEIPSD\\_00406\]](#page-64-0) [\[PRS\\_SOMEIPSD\\_00407\]](#page-64-1) [\[PRS\\_SOMEIPSD\\_00408\]](#page-64-2) [\[PRS\\_SOMEIPSD\\_00409\]](#page-64-3) [\[PRS\\_SOMEIPSD\\_00410\]](#page-64-4) [\[PRS\\_SOMEIPSD\\_00411\]](#page-64-5) [\[PRS\\_SOMEIPSD\\_00412\]](#page-64-6) [\[PRS\\_SOMEIPSD\\_00413\]](#page-64-7) [\[PRS\\_SOMEIPSD\\_00415\]](#page-65-0) [\[PRS\\_SOMEIPSD\\_00416\]](#page-65-1) [\[PRS\\_SOMEIPSD\\_00417\]](#page-66-1) [\[PRS\\_SOMEIPSD\\_00419\]](#page-66-2) [\[PRS\\_SOMEIPSD\\_00420\]](#page-66-3) [\[PRS\\_SOMEIPSD\\_00421\]](#page-66-4) [\[PRS\\_SOMEIPSD\\_00422\]](#page-66-5) [\[PRS\\_SOMEIPSD\\_00423\]](#page-66-6) [\[PRS\\_SOMEIPSD\\_00433\]](#page-68-5) [\[PRS\\_SOMEIPSD\\_00434\]](#page-68-6) [\[PRS\\_SOMEIPSD\\_00435\]](#page-73-0) [\[PRS\\_SOMEIPSD\\_00470\]](#page-105-0) [\[PRS\\_SOMEIPSD\\_00476\]](#page-51-3) [\[PRS\\_SOMEIPSD\\_00480\]](#page-52-2) [\[PRS\\_SOMEIPSD\\_00481\]](#page-53-0) [\[PRS\\_SOMEIPSD\\_00484\]](#page-53-1) [\[PRS\\_SOMEIPSD\\_00486\]](#page-53-2) [\[PRS\\_SOMEIPSD\\_00487\]](#page-53-3) [\[PRS\\_SOMEIPSD\\_00488\]](#page-53-4) [\[PRS\\_SOMEIPSD\\_00489\]](#page-53-5) [\[PRS\\_SOMEIPSD\\_00490\]](#page-54-0) [\[PRS\\_SOMEIPSD\\_00497\]](#page-110-3) [\[PRS\\_SOMEIPSD\\_00498\]](#page-111-0) [\[PRS\\_SOMEIPSD\\_00500\]](#page-111-1) [\[PRS\\_SOMEIPSD\\_00501\]](#page-111-2) [\[PRS\\_SOMEIPSD\\_00502\]](#page-112-0) [\[PRS\\_SOMEIPSD\\_00504\]](#page-113-2) [\[PRS\\_SOMEIPSD\\_00512\]](#page-114-0) [\[PRS\\_SOMEIPSD\\_00515\]](#page-107-1) [\[PRS\\_SOMEIPSD\\_00516\]](#page-107-2) [\[PRS\\_SOMEIPSD\\_00517\]](#page-107-3) [\[PRS\\_SOMEIPSD\\_00519\]](#page-108-0) [\[PRS\\_SOMEIPSD\\_00520\]](#page-108-1) [\[PRS\\_SOMEIPSD\\_00528\]](#page-48-0) [\[PRS\\_SOMEIPSD\\_00529\]](#page-48-3)

4

**Requirement Description Satisfied by**

partner

SOME/IP Service Discovery messages shall contain information how to contact the communication

<span id="page-14-0"></span>**[RS\_SOMEIPSD\_-**

**00025]**

[\[PRS\\_SOMEIPSD\\_00530\]](#page-48-4) [\[PRS\\_SOMEIPSD\\_00531\]](#page-108-2) [\[PRS\\_SOMEIPSD\\_00582\]](#page-65-2) [\[PRS\\_SOMEIPSD\\_00583\]](#page-51-1) [\[PRS\\_SOMEIPSD\\_00800\]](#page-61-2) [\[PRS\\_SOMEIPSD\\_00801\]](#page-52-3) [\[PRS\\_SOMEIPSD\\_00802\]](#page-52-4) [\[PRS\\_SOMEIPSD\\_00804\]](#page-63-5) [\[PRS\\_SOMEIPSD\\_00805\]](#page-63-6) [\[PRS\\_SOMEIPSD\\_00806\]](#page-114-1) [\[PRS\\_SOMEIPSD\\_00810\]](#page-58-0) [\[PRS\\_SOMEIPSD\\_00821\]](#page-113-3) [\[PRS\\_SOMEIPSD\\_00826\]](#page-50-0) [\[PRS\\_SOMEIPSD\\_00827\]](#page-50-1) [\[PRS\\_SOMEIPSD\\_00828\]](#page-58-1) [\[PRS\\_SOMEIPSD\\_00833\]](#page-28-1) [\[PRS\\_SOMEIPSD\\_00834\]](#page-29-5) [\[PRS\\_SOMEIPSD\\_00841\]](#page-56-2) [\[PRS\\_SOMEIPSD\\_00843\]](#page-67-5) [\[PRS\\_SOMEIPSD\\_00846\]](#page-57-1)

4

4

**Table 3.1: Requirements Tracing**

16 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

**Requirement Description Satisfied by**

A uni-directional data transmission that is only invoked on changes or cyclically and is sent from the producer of data to the consumers. One event could even be both sent cyclically and spontaneously on change. This is completely in the responsibility of the sending application because the receiver has no means at

an event message the notifier of a field sends. The message of such a notifier cannot be distinguished from the event message; therefore, when referring to the message of an event, this shall

a logical combination of zero or more methods, zero or more events, and zero or more fields (empty service is allowed, e.g.

more than once in the vehicle and more than once on an ECU

eventgroups are implicitly published by offering a service (instance) they are part of. Based on this, a client can subscribe

for announcing non-SOME/IP services in SOME/IP-SD)

<span id="page-16-0"></span>**4 Acronyms and Abbreviations**

**Abbreviation / Acronym: Description:**

Request/Response communica-

Event

Service

Notification Event

Publishing an eventgroup

specification that are not included in the [\[1,](#page-115-1) AUTOSAR glossary].

voked.

messages

tion a RPC that consists of request and response

Request a message of the client to the server invoking a method

method invocation

Fire&Forget communication a RPC call that consists only of a request message

The glossary below includes acronyms and abbreviations relevant to the SOME/IP

Method a method, procedure, function, or subroutine that is called/in-

Parameters input, output, or input/output arguments of a method or an event Remote Procedure Call (RPC) a method call from one ECU to another that is transmitted using

Response a message of the server to the client transporting results of a

all to distinguish between those two.

times on which getter, setter and notfier act upon.

also be true for the messages of notifiers of fields.

Field a field does represent a status and thus has a valid value at all

Getter a Request/Response call that allows read access to a field. Setter a Request/Response call that allows write access to a field. Notifier sends out event message with a new value on change of the

Eventgroup a logical grouping of events and notification events of fields inside

Service Interface the formal specification of the service including its methods,

Service Instance software implementation of the service interface, which can exist

Server The ECU offering a service instance shall be called server in the context of this service instance. Client The ECU using the service instance of a server shall be called

Union or Variant a data structure that dynamically assumes different data types. Offering a service instance that one ECU implements an instance of a service and tells other

Finding a service instance to send a SOME/IP-SD message in order to find a needed ser-

17 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

vice instance.

to an eventgroup.

a service in order to allow subscription

client in the context of this service instance.

ECUs using SOME/IP-SD that they may use it.

value of the field.

events, and fields

Events and Field notifiers, which are transmitted via unicast. The IP and Port Numbers of the sender are defined by the endpoint options of the offered service instance. The IP and Port Numbers are defined by the endpoint options of the subscribe eventgroup

Events and field notifiers which are transmitted via multicast. The IP and Port Number of the sender are defined by the endpoint option of the offered service instance. The IP and Port Numbers

Multicast endpoint (including IP multicast address, port, and protocol) provided by the server to announce where the server service transmits multicast events to. This is SOME/IP feature since the beginning and is supported by all SOME/IP implementations..

Unicast endpoint (including IP multicast address, port, and protocol) provided by the client service to announce where the client service expects to receive unicast events from the corresponding

Multicast endpoint (including IP multicast address, port, and protocol) provided by the client service to announce where the client service expects to receive events from the corresponding server service. This could be used alternatively to a client unicast endpoint. Note: This is currently an AUTOSAR proprietary extension to SOME/IP. Other SOME/IP standards may only allow Servers

The protected connection or association based on a security protocol, like IPsec or MACsec. This also includes the state of the security protocol. Note: While this only somewhat also applies to TLS and DTLS, in the following TLS and DTLS are included,

A TCP or UDP Port that is protected by a security protocol based

Subscribing to an eventgroup a client requests a server to send the content of an eventgroup of

by the client.

server service.

to sent Multicast Endpoints.

when the term is used.

on a Security Association.

**Table 4.1: Acronyms and Abbreviations**

18 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

a service instance using a SOME/IP-SD message.

are defined by the multicast endpoint option.

**Abbreviation / Acronym: Description:**

unicast event

multicast event

server multicast endpoint

client unicast endpoint

client multicast endpoint

Security Association

Secured Port

<span id="page-18-0"></span>**5 Protocol specification**

<span id="page-18-2"></span>**5.1.1 General**

SOME/IP-SD is used to

• Locate service instances.

<span id="page-18-3"></span>**5.1.1.1 Terms and Definitions**

*Upstream requirements:* [RS\\_SOMEIPSD\\_00003](#page-8-2)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00003](#page-8-2)

<span id="page-18-4"></span>**5.1.2 SOME/IP-SD Message Format**

*Upstream requirements:* [RS\\_SOMEIPSD\\_00010](#page-10-0)

dSOME/IP-SD messages shall be sent over UDP.c

<span id="page-18-5"></span>**5.1.2.1 General Requirements**

<span id="page-18-6"></span>**[PRS\_SOMEIPSD\_00220]**

needs to be offered on multiple network interfaces.c

<span id="page-18-7"></span>**[PRS\_SOMEIPSD\_00238]**

<span id="page-18-8"></span>**[PRS\_SOMEIPSD\_00239]**

• Detect if service instances are running.

• Implement the Publish/Subscribe handling.

Inside the vehicular network service instance locations are commonly known; therefore, the state of the service instance is of primary concern. The location of the service

dA separate server service instance shall be used per network interface if a service

dA separate client service instance shall be used per network interface if a service needs to be configured to be accessed using multiple different network interfaces.c

19 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

(i.e. IP-Address, transport protocol, and port number) are of secondary concern.

<span id="page-18-1"></span>**5.1 SOME/IP Service Discovery (SOME/IP-SD)**

<span id="page-19-0"></span>**[PRS\_SOMEIPSD\_00251]**

• Length [32 bit]

• Flags [8 bit]

c

• Reserved [24 bit]

*Upstream requirements:* [RS\\_SOMEIPSD\\_00001](#page-8-3)

dThe SOME/IP-SD Message shall be as follows:

• Request ID (Client ID/Session ID) [32 bit]

• Protocol Version [8 bit]: 0x01

• Interface Version [8 bit]: 0x01

• Length of Entries Array [32 bit]

• Length of Options Array [32 bit]

The SOME/IP-SD Header Format is shown in Figure [5.1.](#page-20-4)

20 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

• Entries Array [variable size]

• Options Array [variable size]

• Message Type [8 bit]: 0x02

• Return Code [8 bit]: 0x00

• Message ID (Service ID/Method ID) [32 bit]: 0xFFFF 8100

Return Code [8 bit] =0x00

Message Type [8 bit] =0x02

Protocol Version [8 bit] =0x01

<span id="page-20-3"></span>**[PRS\_SOMEIPSD\_00250]**

<span id="page-20-0"></span>**[PRS\_SOMEIPSD\_00151]**

<span id="page-20-1"></span>**[PRS\_SOMEIPSD\_00152]**

<span id="page-20-2"></span>**[PRS\_SOMEIPSD\_00153]**

*Upstream requirements:* [RS\\_SOMEIPSD\\_00001](#page-8-3)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00001](#page-8-3)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00001](#page-8-3)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00001](#page-8-3)

[\[PRS\\_SOMEIPSD\\_00250\]](#page-20-3) can be seen in Figure [5.1.](#page-20-4)

SOME/IP

SOME/IP SD

Interface Version [8 bit] =0x01

Flags [8 bit] Reserved [24 bit]

dService Discovery Messages shall start with a SOME/IP header.c

dService Discovery messages shall use the Service-ID (16 Bits) of 0xFFFF.c

dService Discovery messages shall use the Method-ID (16 Bits) of 0x8100.c

length field and ends with the last byte of the SOME/IP-SD message.c

dService Discovery messages shall use a uint32 length field as specified by SOME/IP. That means that the length is measured in bytes and starts with the first byte after the

21 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

Request ID (Client ID / Session ID) [32 bit]

Length of Entries Array [32 bit]

Entries Array

Length of Options Array [32 bit]

<span id="page-20-4"></span>Options Array

**Figure 5.1: SOME/IP-SD Header Format**

Length [32 bit]

Message ID (Service ID / Method ID) [32 bit] (= 0xFFFF 8100 )

0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31 bit offset

AUTOSAR FO R24-11

Covered by Length

Covered by Length

Covered by Length

dService Discovery messages shall have a Client-ID (16 Bits) set to 0x0000, since

dThe Session-ID (SOME/IP header) shall be incremented for every SOME/IP-SD mes-

dThe Session-ID (SOME/IP header) shall start with 1 and be 1 even after wrapping.c

dSOME/IP-SD Session ID handling is done per "communication relation", i.e. multicast

dService Discovery messages shall have a Protocol-Version (8 Bits) of 0x01.c

dService Discovery messages shall have a Interface-Version (8 Bits) of 0x01.c

dService Discovery messages shall have a Message Type (8 bits) of 0x02 (Notifica-

22 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

<span id="page-21-0"></span>**[PRS\_SOMEIPSD\_00154]**

<span id="page-21-1"></span>**[PRS\_SOMEIPSD\_00157]**

<span id="page-21-2"></span>**[PRS\_SOMEIPSD\_00158]**

<span id="page-21-3"></span>**[PRS\_SOMEIPSD\_00159]**

<span id="page-21-4"></span>**[PRS\_SOMEIPSD\_00160]**

<span id="page-21-5"></span>**[PRS\_SOMEIPSD\_00161]**

<span id="page-21-6"></span>**[PRS\_SOMEIPSD\_00162]**

<span id="page-21-7"></span>**[PRS\_SOMEIPSD\_00163]**

tion).c

sage sent.c

*Upstream requirements:* [RS\\_SOMEIPSD\\_00001](#page-8-3)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00001](#page-8-3)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00001](#page-8-3)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00001](#page-8-3)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00001](#page-8-3)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00001](#page-8-3)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00001](#page-8-3)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00001](#page-8-3)

dThe Session-ID (SOME/IP header) shall not be set to 0.c

as well as unicast per peer (see [\[PRS\\_SOMEIPSD\\_00255\]](#page-23-4)).c

there exists only a single SOME/IP-SD instance.c

<span id="page-22-0"></span>**[PRS\_SOMEIPSD\_00164]**

<span id="page-22-1"></span>**[PRS\_SOMEIPSD\_00853]**

Endian Byte Order).c

*Upstream requirements:* [RS\\_SOMEIPSD\\_00001](#page-8-3)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00001](#page-8-3)

dService Discovery messages shall have a Return Code (8 bits) of 0x00 (E\_OK).c

dAll fields in the Service Discovery messages shall be in Network Byte Order (i.e. Big

An example of a SOME/IP-SD message is as shown below

<span id="page-22-2"></span>**Figure 5.2: SOME/IP-SD Example Message**

23 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

<span id="page-23-0"></span>**5.1.2.2 SOME/IP-SD Header**

*Upstream requirements:* [RS\\_SOMEIPSD\\_00001](#page-8-3)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00006](#page-9-0)

See a representation of Flags in Figure [5.3.](#page-23-5)

dSOME/IP-SD shall be transported using SOME/IP.c

[\[PRS\\_SOMEIPSD\\_00252\]](#page-23-1) can be seen in Figure [5.2.](#page-22-2)

dThe SOME/IP-SD Header shall start with an 8 Bit field called flags.c

<span id="page-23-5"></span>**Figure 5.3: Flags in SOME/IP-SD**

dThe first flag of the SOME/IP-SD Flags field (highest order bit) shall be called Reboot

dThe Reboot Flag of the SOME/IP-SD Header shall be set to one for all messages after reboot until the Session-ID in the SOME/IP-Header wraps around and thus starts

24 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

<span id="page-23-1"></span>**[PRS\_SOMEIPSD\_00252]**

<span id="page-23-2"></span>**[PRS\_SOMEIPSD\_00253]**

<span id="page-23-3"></span>**[PRS\_SOMEIPSD\_00254]**

For flags see Figure [5.3.](#page-23-5)

<span id="page-23-4"></span>**[PRS\_SOMEIPSD\_00255]**

Flag.c

*Upstream requirements:* [RS\\_SOMEIPSD\\_00006](#page-9-0)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00006](#page-9-0)

with 1 again. After this wrap around the Reboot Flag is set to 0.c

<span id="page-24-0"></span>**[PRS\_SOMEIPSD\_00256]**

<span id="page-24-2"></span>**[PRS\_SOMEIPSD\_00631]**

<span id="page-24-3"></span>**[PRS\_SOMEIPSD\_00258]**

<span id="page-24-1"></span>**[PRS\_SOMEIPSD\_00259]**

For flags see Figure [5.3.](#page-23-5)

unicast separately.c

**Note:**

Sending

Receiving

OR

c

detected

Unicast Flag.c

*Upstream requirements:* [RS\\_SOMEIPSD\\_00002,](#page-8-4) [RS\\_SOMEIPSD\\_00003](#page-8-2)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00002,](#page-8-4) [RS\\_SOMEIPSD\\_00003](#page-8-2)

receiver relation (i.e. source address and destination address) separately.c

This means there shall be separate counters for sending and receiving.

• There shall be a separate counter for each peer for unicast.

• There shall be a counter for each peer for multicast.

• There shall be a counter for each peer for unicast.

if old.reboot==0 and new.reboot==1 then Reboot detected

• There shall be a counter for multicast.

*Upstream requirements:* [RS\\_SOMEIPSD\\_00006](#page-9-0)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00002](#page-8-4)

dThe information for the reboot flag and the Session ID shall be kept for multicast and

dThe information for the reboot flag and the Session ID shall be kept for every sender-

dThe detection of a reboot shall be done as follows (with the new values of the current

if old.reboot==1 and new.reboot==1 and old.session\_id>=new.session\_id then Reboot

dThe second flag of the SOME/IP-SD Flags (second highest order bit) shall be called

25 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

packet from the communication partner and old the last value received before):

dThe Unicast Flag of the SOME/IP-SD Header shall be set to Unicast (that means 1)

The Unicast Flag is left over from historical SOME/IP versions and is only kept for

dUndefined bits within the Flag field shall be set to '0' when sending and ignored on

dAfter the Flags the SOME/IP-SD Header shall have a field of 24 bits called Reserved.c

dAfter the Entries Array in the SOME/IP-SD Header an Option Array shall follow.c

dThe Entries Array and the Options Array of the SOME/IP-SD message shall start with a length field as uint32 that counts the number of bytes of the following data; i.e. the

26 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

for all SD Messages since this means that receiving using unicast is supported.c

<span id="page-25-0"></span>**[PRS\_SOMEIPSD\_00540]**

For flags see Figure [5.3.](#page-23-5)

<span id="page-25-1"></span>**[PRS\_SOMEIPSD\_00702]**

<span id="page-25-2"></span>**[PRS\_SOMEIPSD\_00261]**

<span id="page-25-3"></span>**[PRS\_SOMEIPSD\_00262]**

<span id="page-25-4"></span>**[PRS\_SOMEIPSD\_00263]**

<span id="page-25-5"></span>**[PRS\_SOMEIPSD\_00264]**

<span id="page-25-6"></span>**[PRS\_SOMEIPSD\_00265]**

entries or the options.c

**Note:**

receiving.c

*Upstream requirements:* [RS\\_SOMEIPSD\\_00002](#page-8-4)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00002](#page-8-4)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00006](#page-9-0)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00006](#page-9-0)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00006](#page-9-0)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00006](#page-9-0)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00006](#page-9-0)

dAfter the SOME/IP-SD Header the Entries Array shall follow.c

dThe entries shall be processed exactly in the order they arrive.c

compatibility reasons. Its use besides this is very limited.

<span id="page-26-0"></span>**5.1.2.3 Entry Format**

discovery message.c

Subscribe handling.

<span id="page-26-2"></span>**[PRS\_SOMEIPSD\_00267]**

<span id="page-26-3"></span>**[PRS\_SOMEIPSD\_00268]**

ferService (0x01)

array.

uses.

run uses.

are meant.

this entry is concerned with.

Type for Eventgroups.c

**Note:**

order:

<span id="page-26-1"></span>**[PRS\_SOMEIPSD\_00266]**

*Upstream requirements:* [RS\\_SOMEIPSD\\_00006](#page-9-0)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00006](#page-9-0)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00006](#page-9-0)

dThe service discovery shall support multiple entries that are combined in one service

The entries are used to synchronize the state of services instances and the Publish/-

dTwo types of entries exist: A Service Entry Type for Services and an Eventgroup Entry

dA Service Entry Type shall be 16 Bytes of size and include the following fields in this

• Type Field [uint8]: encodes FindService (0x00), OfferService (0x01) and StopOf-

• Index First Option Run [uint8]: Index of this runs first option in the option array.

• Index Second Option Run [uint8]: Index of this runs second option in the option

• Number of Options 1 [uint4]: Describes the number of options the first option run

• Number of Options 2 [uint4]: Describes the number of options the second option

• Service ID [uint16]: Describes the Service ID of the Service or Service Instance

• Instance ID [uint16]: Describes the Service Instance ID of the Service Instance this entry is concerned with or is set to 0xFFFF if all service instances of a service

• Major Version [uint8]: Encodes the major version of the service (instance).

27 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

• TTL [uint24]: Describes the lifetime of the entry in seconds.

• Minor Version [uint32]: Encodes the minor version of the service.

c

Type

<span id="page-27-0"></span>**[PRS\_SOMEIPSD\_00270]**

in this order:

array.

uses.

run uses.

for any Instance.

eventgroup is part of.

this entry is concerned with.

*Upstream requirements:* [RS\\_SOMEIPSD\\_00006](#page-9-0)

[\[PRS\\_SOMEIPSD\\_00268\]](#page-26-3) is shown in Figure [5.4.](#page-27-1)

Major Version TTL

0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31 bit offset

**Figure 5.4: SOME/IP-SD Service Entry Type**

dAn Eventgroup Entry (Type 2) shall be 16 Bytes of size and include the following fields

SubscribeAck (0x07) and SubscribeEventgroupNack (0x07).

• Type Field [uint8]: encodes Subscribe (0x06), StopSubscribeEventgroup (0x06),

• Index of first option run [uint8]: Index of this runs first option in the option array.

• Index of second option run [uint8]: Index of this runs second option in the option

• Number of Options 1 [uint4]: Describes the number of options the first option run

• Number of Options 2 [uint4]: Describes the number of options the second option

• Service-ID [uint16]: Describes the Service ID of the Service or Service Instance

• Instance ID [uint16]: Describes the Service Instance ID of the Service Instance this entry is concerned with. The Service Instance ID shall not be set to 0xFFFF

• Major Version [uint8]: Encodes the major version of the service instance this

• Counter [uint4]: Is used to differentiate identical Subscribe Eventgroups of the

28 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

• TTL [uint24]: Descibes the lifetime of the entry in seconds.

• Eventgroup ID [uint16]: Transports the ID of an Eventgroup.

• Reserved [uint12]: Shall be set to 0x000.

same subscriber. Set to 0x0 if not used.

Service ID Instance ID

<span id="page-27-1"></span>Minor Version

Index 1st options Index 2nd options # of opt 1 # of opt 2

c

<span id="page-28-0"></span>**[PRS\_SOMEIPSD\_00845]**

field of the SOME/IP header.

<span id="page-28-1"></span>**[PRS\_SOMEIPSD\_00833]**

option run.

option run.

c

terfacec

*Upstream requirements:* [RS\\_SOMEIPSD\\_00006](#page-9-0)

**5.1.2.3.1 Referencing Options from Entries**

*Upstream requirements:* [RS\\_SOMEIPSD\\_00025](#page-14-0)

means first option of this SOME/IP-SD message.

0 means first option of this SOME/IP-SD message.

SOME/IP-SD Eventgroup Entry Type is shown in Figure [5.5.](#page-28-2)

<span id="page-28-2"></span>**Figure 5.5: SOME/IP-SD Eventgroup Entry Type**

dThe Major Version of an entry (according to [\[PRS\\_SOMEIPSD\\_00268\]](#page-26-3) and [\[PRS\\_SOMEIPSD\\_00270\]](#page-27-0)) shall match the version of the corresponding Service In-

**Note:** While SOME/IP-SD defines the Major and Minor version of a service interface, SOME/IP messages themselves only use the major version in the interface version

dUsing the following fields of the entries, options are referenced by the entries:

Two different option runs exist: First Option Run and Second Option Run.

• Index First Option Run: Index into array of options for first option run. Index 0

• Index Second Option Run: Index into array of options for second option run. Index

• Number of Options 1: Length of first option run. Length 0 means no option in

• Number of Options 2: Length of second option run. Length 0 means no option in

29 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

Rationale for the support of two option runs: Two different types of options are expected: options common between multiple SOME/IP-SD entries and options different for each SOME/IP-SD entry. Supporting two different options runs is the most efficient way to support these two types of options, while keeping the wire format highly efficient.

dEach option run shall reference the first option and the number of options for this run.c

dFor empty runs the Index (i.e. Index First Option Run and/or Index Second Option

dImplementations shall accept and process incoming SD messages with option run

Options are used to transport additional information to the entries. This includes for instance the information how a service instance is reachable (IP-Address, Transport

length set to zero and option index not set to zero by ignoring this option run.c

dIf the number of options is set to zero, the option run is considered empty.c

<span id="page-29-2"></span>**[PRS\_SOMEIPSD\_00341]**

<span id="page-29-3"></span>**[PRS\_SOMEIPSD\_00342]**

<span id="page-29-4"></span>**[PRS\_SOMEIPSD\_00343]**

Run) shall be set to zero.c

<span id="page-29-5"></span>**[PRS\_SOMEIPSD\_00834]**

<span id="page-29-0"></span>**5.1.2.4 Options Format**

Protocol, Port Number).

c

<span id="page-29-1"></span>**[PRS\_SOMEIPSD\_00273]**

*Upstream requirements:* [RS\\_SOMEIPSD\\_00025](#page-14-0)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00025](#page-14-0)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00025](#page-14-0)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00025](#page-14-0)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00006](#page-9-0)

dIn order to identify the option type every option shall start with:

• Type [uint8]: Specifying the type of the option.

• Bit 1 to bit 7 are reserved and shall be 0.

• Length [uint16]: Specifies the length of the option in Bytes.

• Discardable Flag [1 bit]: Specifies, if this option can be discarded.

30 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

dThe discardable flag shall be set to 1 if the option can be discarded by a receiving

The configuration option is used to transport arbitrary configuration strings. This allows to encode additional information like the name of a service or its configuration. In additional, the configuration option allows to offer non-SOME/IP services with SOME/IP-

• Length [uint16]: Shall be set to the total number of bytes occupied by the config-

• Discardable Flag [1 bit]: Shall be set to 1 if the Option can be discarded by the

uration option, excluding the 16 bit length field and the 8 bit type flag.

• ConfigurationString [dynamic length]: Shall carry the configuration string.

dThe Configuration Option shall specify a set of name-value-pairs based on the DNS

dThe format of the configuration string shall start with a single byte length field that describes the number of bytes following this length field. After the length field a character

31 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

*Upstream requirements:* [RS\\_SOMEIPSD\\_00006,](#page-9-0) [RS\\_SOMEIPSD\\_00009](#page-10-1)

<span id="page-30-0"></span>**[PRS\_SOMEIPSD\_00275]**

*Upstream requirements:* [RS\\_SOMEIPSD\\_00006](#page-9-0)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00006](#page-9-0)

• Type [uint8]: Shall be set to 0x01.

• Bit 1 to bit 7 are reserved and shall be 0.

dThe format of the Configuration Option shall be as follows:

ECU that does not support this option.c

**5.1.2.4.1 Configuration Option**

<span id="page-30-1"></span>**[PRS\_SOMEIPSD\_00276]**

receiver.

<span id="page-30-2"></span>**[PRS\_SOMEIPSD\_00277]**

<span id="page-30-3"></span>**[PRS\_SOMEIPSD\_00278]**

TXT and DNS-SD format. [\[2\]](#page-115-2) [\[3\]](#page-115-3)c

*Upstream requirements:* [RS\\_SOMEIPSD\\_00006](#page-9-0)

sequence with the specified length shall follow.c

SD.

c

dAfter each character sequence another length field and a following character se-

dThe character sequences shall contain an equal character ("=", 0x3D) to divide key

dThe key shall not include an equal character and shall be at least one non-whitespace character. The characters of "Key" shall be printable US-ASCII values (0x20-0x7E),

dFor a character sequence without an '=' that key shall be interpreted as present.c

dFor a character sequence ending on an '=' that key shall be interpreted as present

32 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

<span id="page-31-0"></span>**[PRS\_SOMEIPSD\_00279]**

<span id="page-31-1"></span>**[PRS\_SOMEIPSD\_00280]**

<span id="page-31-2"></span>**[PRS\_SOMEIPSD\_00281]**

<span id="page-31-3"></span>**[PRS\_SOMEIPSD\_00282]**

<span id="page-31-4"></span>**[PRS\_SOMEIPSD\_00283]**

<span id="page-31-5"></span>**[PRS\_SOMEIPSD\_00284]**

<span id="page-31-6"></span>**[PRS\_SOMEIPSD\_00285]**

<span id="page-31-7"></span>**[PRS\_SOMEIPSD\_00286]**

with empty value.c

excluding '=' (0x3D).c

and value.c

*Upstream requirements:* [RS\\_SOMEIPSD\\_00006](#page-9-0)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00006](#page-9-0)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00006](#page-9-0)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00006](#page-9-0)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00006](#page-9-0)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00006](#page-9-0)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00006](#page-9-0)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00006](#page-9-0)

dThe "=" shall not be the first character of the sequence.c

quence are expected until a length field shall be set to 0x00.c

dAfter a length field is set to 0x00 no characters shall follow.c

dA character sequence shall encode a key and optionally a value.c

dMultiple entries with the same key in a single Configuration Option shall be sup-

<span id="page-32-2"></span>**Figure 5.6: SOME/IP-SD Configuration Option**

**Figure 5.7: SOME/IP-SD Configuration Option Example**

The Load Balancing option is used to prioritize different instances of the same service, so that a client can choose the service instance dynamically. This option will be

dThe Load Balancing Option shall carry a Priority and Weight like the DNS-SRV

33 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

records, which shall be used for load balancing different service instances. [\[4\]](#page-115-4)c

<span id="page-32-0"></span>**[PRS\_SOMEIPSD\_00287]**

ported.c

*Upstream requirements:* [RS\\_SOMEIPSD\\_00006](#page-9-0)

Example for SOME/IP-SD Configuration Option

**5.1.2.4.2 Load Balancing Option**

referenced by Offer Service entries.

*Upstream requirements:* [RS\\_SOMEIPSD\\_00011](#page-11-0)

<span id="page-32-1"></span>**[PRS\_SOMEIPSD\_00542]**

The format of the Configuration Option is shown in Figure [5.6.](#page-32-2)

dWhen looking for all service instances of a service (Service Instance set to 0xFFFF), the client shall choose the service instance with highest priority that also matches client

**Note:** Client specific criteria may be applied by the client application when choosing one of the offered service instances. They are not defined in this specification, and

dWhen having more than one service instance with highest priority (lowest value in Priority field) the service instance shall be chosen randomly based on the weights of the service instances. The probability of choosing a service instance shall be the weight of a service instance divided by the sum of the weights of all considered service

dIf an Offer Service entry references no Load Balancing option and several service instances are offered, the client shall handle the service instances without Load Bal-

dWhen looking for a specific service instances of a service (Service Instance set to any value other than 0xFFFF), the evaluation of the Load Balancing Option does not

• Discardable Flag [1 bit]: Shall be set to 1 if the Option can be discarded by the

34 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

<span id="page-33-1"></span>**[PRS\_SOMEIPSD\_00711]**

<span id="page-33-2"></span>**[PRS\_SOMEIPSD\_00712]**

<span id="page-33-3"></span>**[PRS\_SOMEIPSD\_00713]**

<span id="page-33-4"></span>**[PRS\_SOMEIPSD\_00714]**

<span id="page-33-0"></span>**[PRS\_SOMEIPSD\_00544]**

receiver.

specific criteria.c

instances.c

apply.c

*Upstream requirements:* [RS\\_SOMEIPSD\\_00011](#page-11-0)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00011](#page-11-0)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00011](#page-11-0)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00011](#page-11-0)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00011](#page-11-0)

• Type [uint8]: Shall be set to 0x02.

• Length [uint16]: Shall be set to 0x0005.

• Bit 1 to bit 7 are reserved and shall be 0.

dThe Format of the Load Balancing Option shall be as follows:

ancing option as though they had the lowest priority.c

could e.g. restrict the range of appropriate instance IDs.

• Priority [uint16]: Carries the Priority of this instance. Lower value means higher

• Weight [uint16]: Carries the Weight of this instance. Large value means higher

<span id="page-34-3"></span>**Figure 5.8: SOME/IP-SD Load Balancing Option**

The IPv4 Endpoint Option is used by a SOME/IP-SD instance to signal the relevant endpoint(s). Endpoints include the local IP address, the transport layer protocol (e.g. UDP or TCP), and the port number of the sender. These ports are used for the events

dThe IPv4 Endpoint Option shall specify the IPv4-Address, the transport layer protocol

35 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

The format of the Load Balancing Option is shown in Figure [5.8.](#page-34-3)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00006,](#page-9-0) [RS\\_SOMEIPSD\\_00010](#page-10-0)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00006,](#page-9-0) [RS\\_SOMEIPSD\\_00010](#page-10-0)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00006,](#page-9-0) [RS\\_SOMEIPSD\\_00010](#page-10-0)

dThe Format of the IPv4 Endpoint Option shall be as follows:

dThe IPv4 Endpoint Option shall use the Type 0x04.c

(ISO/OSI layer 4) used, and its Port Number.c

• Length [uint16]: Shall be set to 0x0009.

• Discardable Flag [1 bit]: Shall be set to 0.

• Bit 1 to bit 7 are reserved and shall be 0.

• Type [uint8]: Shall be set to 0x04.

priority.

c

probability to be chosen.

**5.1.2.4.3 IPv4 Endpoint Option**

and notification events as well.

<span id="page-34-0"></span>**[PRS\_SOMEIPSD\_00305]**

<span id="page-34-1"></span>**[PRS\_SOMEIPSD\_00306]**

<span id="page-34-2"></span>**[PRS\_SOMEIPSD\_00307]**

• IPv4-Address [uint32]: Shall transport the unicast IP-Address as four Bytes.

• Transport Protocol (L4-Proto) [uint8]: Shall be set to the transport layer protocol (ISO/OSI layer 4) based on the IANA/IETF types (0x06: TCP, 0x11: UDP).

• Transport Protocol Port Number (L4-Port) [uint16]: Shall be set to the port of the

<span id="page-35-3"></span>**Figure 5.9: SOME/IP-SD IPv4 Endpoint Option**

dThe server shall use the IPv4 Endpoint Option with Offer Service entries to signal the endpoints it serves the service instance on. That is up to one UDP endpoint and up to

dThe endpoints the server referenced with an Offer Service entry shall also be used as source of events. That is source IP address and source port numbers for the transport

dThe client shall use the IPv4 Endpoint Option with Subscribe Eventgroup entries to signal the IP address and the UDP and/or TCP port numbers, on which it is ready to

**Note:** The client is ready to receive the events, if sockets are already opened, and any security associations required by the network security protocols (IPsec, MACsec, or

36 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

• Reserved [uint8]: Shall be set to 0x00.

SOME/IP-SD IPv4 Endpoint Option is shown in Figure [5.9.](#page-35-3)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00006,](#page-9-0) [RS\\_SOMEIPSD\\_00010](#page-10-0)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00006,](#page-9-0) [RS\\_SOMEIPSD\\_00010](#page-10-0)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00006,](#page-9-0) [RS\\_SOMEIPSD\\_00010](#page-10-0)

other security protocols) are already established and fully operational.

layer 4 protocol.

<span id="page-35-0"></span>**[PRS\_SOMEIPSD\_00310]**

<span id="page-35-1"></span>**[PRS\_SOMEIPSD\_00380]**

<span id="page-35-2"></span>**[PRS\_SOMEIPSD\_00807]**

receive the events.c

protocols in the endpoint option.c

one TCP endpoint.c

c

<span id="page-36-2"></span>**[PRS\_SOMEIPSD\_00835]**

vices may share the same endpoints.c

**5.1.2.4.4 IPv6 Endpoint Option**

and notification events as well.

<span id="page-36-0"></span>**[PRS\_SOMEIPSD\_00314]**

<span id="page-36-1"></span>**[PRS\_SOMEIPSD\_00315]**

*Upstream requirements:* [RS\\_SOMEIPSD\\_00006,](#page-9-0) [RS\\_SOMEIPSD\\_00010](#page-10-0)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00006,](#page-9-0) [RS\\_SOMEIPSD\\_00010](#page-10-0)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00006,](#page-9-0) [RS\\_SOMEIPSD\\_00010](#page-10-0)

SOME/IP-SD IPv6 Endpoint Option shall be as shown in Figure [5.10](#page-37-3)

dThe Format of the IPv6 Endpoint Option shall be as follows:

dThe IPv6 Endpoint Option shall use the Type 0x06.c

• Length [uint16]: Shall be set to 0x0015.

• Discardable Flag [1 bit]: Shall be set to 0.

• Bit 1 to bit 7 are reserved and shall be 0.

• Reserved [uint8]: Shall be set to 0x00.

layer port(e.g. 30490).

c

• Type [uint8]: Shall be set to 0x06.

dDifferent provided service instances of the same service on the same ECU shall use different endpoints, so that they can be differentiated by the endpoints. Different ser-

The IPv6 Endpoint Option is used by a SOME/IP-SD instance to signal the relevant endpoint(s). Endpoints include the local IP address, the transport layer protocol (e.g. UDP or TCP), and the port number of the sender. These ports are used for the events

• IPv6-Address [uint128]: Shall transport the unicast IP-Address as 16 Bytes.

• Transport Protocol (L4-Proto) [uint8]: Shall be set to the transport layer protocol (ISO/OSI layer 4) based on the IANA/IETF types (0x06: TCP, 0x11: UDP).

• Transport Protocol Port Number (L4-Port) [uint16]: Shall be set to the transport

37 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

<span id="page-37-3"></span>**Figure 5.10: SOME/IP-SD IPv6 Endpoint Option**

dThe server shall use the IPv6 Endpoint Option with Offer Service entries to signal the endpoints the services is available on. That is upto one UDP endpoint and upto one

dThe endpoints the server referenced with an Offer Service entry shall also be used as source of events. That is source IP address and source port numbers for the transport

dThe client shall use the IPv6 Endpoint Option with Subscribe Eventgroup entries to signal the IP address and the UDP and/or TCP port numbers, on which it is ready to

• The client is ready to receive the events, if sockets are already opened, and any security associations required by the network security protocols (IPsec, MACsec

• Security association status monitoring and its implications towards Service dis-

38 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

or other security protocols) are already established and fully operational

covery shall apply for all Service Instances using secured ports.

*Upstream requirements:* [RS\\_SOMEIPSD\\_00006,](#page-9-0) [RS\\_SOMEIPSD\\_00010](#page-10-0)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00006,](#page-9-0) [RS\\_SOMEIPSD\\_00010](#page-10-0)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00006,](#page-9-0) [RS\\_SOMEIPSD\\_00010](#page-10-0)

<span id="page-37-0"></span>**[PRS\_SOMEIPSD\_00319]**

<span id="page-37-1"></span>**[PRS\_SOMEIPSD\_00320]**

<span id="page-37-2"></span>**[PRS\_SOMEIPSD\_00321]**

receive the events.c

**Note:**

protocols in the endpoint option.c

TCP endpoint.c

<span id="page-38-2"></span>**[PRS\_SOMEIPSD\_00836]**

share the same endpoints.c

**5.1.2.4.5 IPv4 Multicast Option**

or by the client (client multicast endpoint):

*Upstream requirements:* [RS\\_SOMEIPSD\\_00003](#page-8-2)

scribeEventgroup or by SubscribeEventgroupAck entries:

multicast events shall be received by the client.

server shall transmit the multicast events to.

dThe IPv4 Multicast Option shall use the Type 0x14.c

*Upstream requirements:* [RS\\_SOMEIPSD\\_00003](#page-8-2)

events are transmitted to.

ceive multicast events.

<span id="page-38-0"></span>**[PRS\_SOMEIPSD\_00323]**

event group.

<span id="page-38-1"></span>**[PRS\_SOMEIPSD\_00324]**

d

c

*Upstream requirements:* [RS\\_SOMEIPSD\\_00006,](#page-9-0) [RS\\_SOMEIPSD\\_00010](#page-10-0)

dDifferent service instances of the same service on the same ECU shall use different endpoints, so that they can be distinguished by the endpoints. Different services may

The IPv4 Multicast Option is either transmitted by the server (server multicast endpoint)

• If it is transmitted by the server, then a server announces the IPv4 multicast address, the transport layer protocol, and the port number, to where the multicast

• If it is transmitted by the client, then a client indicates the IPv4 multicast address, the transport layer protocol, and the port number, where a client expects to re-

IPv4 Multicast Options shall be referenced by SubscribeEventgroup or by StopSub-

• If it is referenced by a SubscribeEventgroup entry, it describes the client service multicast endpoint (i.e. destination IP address and destination port), where the

• If it is referenced by a StopSubscribeEventgroup entry, it reflects the intent to stop the subscription of a client which has subscribed before via a client service multicast endpoint (i.e. destination IP address and destination port) to the given

• If it is referenced by a SubscribeEventgroupAck entry, it describes the server multicast endpoint (i.e. destination IP address and destination port), where a

39 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

dThe IPv4 Multicast Option shall specify the IPv4-Address, the transport layer protocol

• IPv4-Address [uint32]: Shall transport the multicast IP-Address as four Bytes.

• Transport Protocol (L4-Proto) [uint8]: Shall be set to the transport layer protocol

• Transport Protocol Port Number (L4-Port) [uint16]: Shall be set to the port of the

<span id="page-39-3"></span>**Figure 5.11: SOME/IP-SD IPv4 Multicast Option**

The IPv4-Address field [32 bits] of the IPv4 Multicast Option shall be set according the

40 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

• If a server service transmits a SubscribeEventgroupAck then the field shall be set to the configured multicast IP address of the corresponding provided Eventgroup

(ISO/OSI layer 4) based on the IANA/IETF types (0x11: UDP).

SOME/IP-SD IPv4 Multicast Option shall be as shown in Figure [5.11](#page-39-3)

<span id="page-39-0"></span>**[PRS\_SOMEIPSD\_00325]**

<span id="page-39-1"></span>**[PRS\_SOMEIPSD\_00326]**

layer 4 protocol.

<span id="page-39-2"></span>**[PRS\_SOMEIPSD\_00847]**

*Upstream requirements:* [RS\\_SOMEIPSD\\_00003](#page-8-2)

(server multicast endpoint).

c

d

following rules:

*Upstream requirements:* [RS\\_SOMEIPSD\\_00003](#page-8-2)

(ISO/OSI layer 4) used, and its Port Number.c

*Upstream requirements:* [RS\\_SOMEIPSD\\_00003](#page-8-2)

• Type [uint8]: Shall be set to 0x14.

• Length [uint16]: Shall be set to 0x0009.

• Discardable Flag [1 bit]: Shall be set to 0.

• Bit 1 to bit 7 are reserved and shall be 0.

• Reserved [uint8]: Shall be set to 0x00.

dThe Format of the IPv4 Endpoint Option shall be as follows:

• If a client service transmit a SubscribeEventgroup or StopSubscribeEventgroup, then the field shall be set to the configured multicast IP address of the corre-

The Port Number field [16 bits] of the IPv4 Multicast Option shall be set according the

• If a server service transmits a SubscribeEventgroupAck then the field shall be set to the configured port of the corresponding provided Eventgroup (server multicast

• If a client service transmits a SubscribeEventgroup or StopSubscribeEventgroup, then the field shall be set to the configured port of the corresponding consumed

The IPv6 Multicast Option is either transmitted by the server service (server multicast

• If it is transmitted by the server service, then a server announces the IPv6 multicast address, the transport layer protocol (ISO/OSI layer 4), and the port number, to where the multicast events and multicast-notification-events are transmitted to.

• If it is transmitted by the client service, then a client indicates the IPv6 multicast address, the transport layer protocol (ISO/OSI layer 4), and the port number, where a client expects to receive multicast events and multicast-notification-

dThe IPv6 Multicast Option shall specify the IPv6-Address, the transport layer protocol

41 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

sponding consumed Eventgroup (client service multicast endpoint).

c

d

c

following rules:

endpoint).

events.

<span id="page-40-0"></span>**[PRS\_SOMEIPSD\_00331]**

<span id="page-40-1"></span>**[PRS\_SOMEIPSD\_00332]**

*Upstream requirements:* [RS\\_SOMEIPSD\\_00003](#page-8-2)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00003](#page-8-2)

(ISO/OSI layer 4) used, and its Port Number.c

dThe IPv6 Multicast Option shall use the Type 0x16.c

**5.1.2.4.6 IPv6 Multicast Option**

<span id="page-40-2"></span>**[PRS\_SOMEIPSD\_00848]**

*Upstream requirements:* [RS\\_SOMEIPSD\\_00003](#page-8-2)

Eventgroup (client service multicast endpoint).

endpoint) or by the client service (client service multicast endpoint):

<span id="page-41-0"></span>**[PRS\_SOMEIPSD\_00333]**

layer 4 protocol.

<span id="page-41-1"></span>**[PRS\_SOMEIPSD\_00849]**

the following rules:

*Upstream requirements:* [RS\\_SOMEIPSD\\_00003](#page-8-2)

(server multicast endpoint).

c

*Upstream requirements:* [RS\\_SOMEIPSD\\_00003](#page-8-2)

• Type [uint8]: Shall be set to 0x16.

• Length [uint16]: Shall be set to 0x0015.

• Discardable Flag [1 bit]: Shall be set to 0.

• Bit 1 to bit 7 are reserved and shall be 0.

• Reserved [uint8]: Shall be set to 0x00.

dThe Format of the IPv6 Multicast Option shall be as follows:

• IPv6-Address [uint128]: Shall transport the multicast IP-Address as 16 Bytes.

• Transport Protocol (L4-Proto) [uint8]: Shall be set to the transport layer protocol

• Transport Protocol Port Number (L4-Port) [uint16]: Shall be set to the port of the

<span id="page-41-2"></span>**Figure 5.12: SOME/IP-SD IPv6 Multicast Option**

dThe IPv6-Address field [128 bits] of the IPv6 Multicast option shall be set according

• If a server service transmits a SubscribeEventgroupAck then the field shall be set to the configured multicast IP address of the corresponding provided Eventgroup

• If a client service transmits a SubscribeEventgroup or StopSubscribeEventgroup, then the field shall be set to the configured IP multicast address of the corre-

42 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

sponding consumed Eventgroup (client service multicast endpoint).

(ISO/OSI layer 4) based on the IANA/IETF types (0x11: UDP).

SOME/IP-SD IPv6 Multicast Option shall be as shown in Figure [5.12.](#page-41-2)

c

c

c

**Note:**

<span id="page-42-1"></span>**[PRS\_SOMEIPSD\_00850]**

following rules:

endpoint).

<span id="page-42-0"></span>**[PRS\_SOMEIPSD\_00545]**

the given event group.

**5.1.2.4.7 IPv4 SD Endpoint Option**

*Upstream requirements:* [RS\\_SOMEIPSD\\_00003](#page-8-2)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00003](#page-8-2)

scribeEventgroup or by SubscribeEventgroupAck entries:

multicast events shall be received by the client.

server shall transmit the multicast events to.

dThe Port Number field [16 bits] of the IPv6 Multicast Option shall be set according the

• If a server service transmits a SubscribeEventgroupAck then the field shall be set to the configured port of the corresponding provided Eventgroup (server multicast

• If a client service transmits a SubscribeEventGroup or StopSubscribeEvent-Group, then the field shall be set to the configured port of the corresponding

dIPv6 Multicast Options shall be referenced by SubscribeEventgroup or by StopSub-

• If it is referenced by a SubscribeEventgroup entry, it describes the client service multicast endpoint (i.e. destination IP address and destination port), where the

• If it is referenced by a StopSubscribeEventgroup entry, it reflects the intent to stop the subscription of a client which has subscribed before via a client service multicast multicast endpoint (i.e. destination IP address and destination port) to

• If it is referenced by a SubscribeEventgroupAck entry, it describes the server multicast endpoint (i.e. destination IP address and destination port), where a

The IPv4 SD Endpoint Option is used to transport the endpoint (i.e. IP-Address and Port) of the senders SD implementation. This is used to identify the SOME/IP-SD Instance even in cases in which the IP-Address and/or Port Number cannot be used.

This is used to identify the SOME/IP-SD Instance even in cases in which the IP-

43 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

consumed Eventgroup (client service multicast endpoint).

Address and/or Port Number cannot be used. A use case would be a proxy service

SOME/IP-SD IPv4 SD Endpoint Option is shown in Figure [5.13](#page-43-6)

<span id="page-43-6"></span>**Figure 5.13: SOME/IP-SD IPv4 SD Endpoint Option**

dThe IPv4 SD Endpoint Option may be included in any SD message up to 1 time.c

dThe IPv4 SD Endpoint Option shall only be included if the SOME/IP-SD message is

dThe IPv4 SD Endpoint Option shall be the first option in the options array, if existing.c

dA receiver shall ignore all IPv4 SD Endpoint Options that are located after the first

44 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

discovery on one ECU which handles the multicast traffic for another ECU.

*Upstream requirements:* [RS\\_SOMEIPSD\\_00006,](#page-9-0) [RS\\_SOMEIPSD\\_00010](#page-10-0)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00006,](#page-9-0) [RS\\_SOMEIPSD\\_00010](#page-10-0)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00006,](#page-9-0) [RS\\_SOMEIPSD\\_00010](#page-10-0)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00006,](#page-9-0) [RS\\_SOMEIPSD\\_00010](#page-10-0)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00006,](#page-9-0) [RS\\_SOMEIPSD\\_00010](#page-10-0)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00006,](#page-9-0) [RS\\_SOMEIPSD\\_00010](#page-10-0)

dThe IPv4 SD Endpoint Option shall not be referenced by any SD Entry.c

do A receiver shall ignore all IPv4 SD Endpoint Options received over IPv6.c

<span id="page-43-0"></span>**[PRS\_SOMEIPSD\_00547]**

<span id="page-43-2"></span>**[PRS\_SOMEIPSD\_00650]**

transported over IPv4.c

<span id="page-43-5"></span>**[PRS\_SOMEIPSD\_00856]**

<span id="page-43-3"></span>**[PRS\_SOMEIPSD\_00651]**

<span id="page-43-4"></span>**[PRS\_SOMEIPSD\_00854]**

position of the options array.c

<span id="page-43-1"></span>**[PRS\_SOMEIPSD\_00548]**

<span id="page-44-4"></span>**[PRS\_SOMEIPSD\_00857]**

<span id="page-44-0"></span>**[PRS\_SOMEIPSD\_00549]**

<span id="page-44-1"></span>**[PRS\_SOMEIPSD\_00550]**

<span id="page-44-2"></span>**[PRS\_SOMEIPSD\_00551]**

<span id="page-44-3"></span>**[PRS\_SOMEIPSD\_00552]**

four Bytes.

**Note:**

*Upstream requirements:* [RS\\_SOMEIPSD\\_00006,](#page-9-0) [RS\\_SOMEIPSD\\_00010](#page-10-0)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00006,](#page-9-0) [RS\\_SOMEIPSD\\_00010](#page-10-0)

relation for reboot detection according to [\[PRS\\_SOMEIPSD\\_00631\]](#page-24-2).c

(channel based on SD Endpoint Option and not out addresses).

*Upstream requirements:* [RS\\_SOMEIPSD\\_00006,](#page-9-0) [RS\\_SOMEIPSD\\_00010](#page-10-0)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00006,](#page-9-0) [RS\\_SOMEIPSD\\_00010](#page-10-0)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00006,](#page-9-0) [RS\\_SOMEIPSD\\_00010](#page-10-0)

dThe Format of the IPv4 SD Endpoint Option shall be as follows:

• Length [uint16]: Shall be set to 0x0009.

• Discardable Flag [1 bit]: Shall be set to 0.

• Bit 1 to bit 7 are reserved and shall be 0.

• Reserved [uint8]: Shall be set to 0x00.

of SOME/IP-SD (currently: 0x11 UDP).

• Type [uint8]: Shall be set to 0x24.

dThe IPv4 SD Endpoint Option shall use the Type 0x24.c

dA receiver shall ignore all references to the IPv4 SD Endpoint Option by Entries.c

dIf the IPv4 SD Endpoint Option is included in the SD message, the receiving SD Service Instance shall use the content of this option instead of the Source IP Address and Source Port for answering this SD message and for identifying the sender-receiver

This is important for answering the received SD message (e.g. Offer after Find or Subscribe after Offer or Subscribe Ack after Subscribe) as well as the reboot detection

dThe IPv4 SD Endpoint Option shall specify the IPv4-Address, the transport layer protocol (ISO/OSI layer 4) and Port Number of the sender used for Service Discovery.c

• IPv4-Address [uint32]: Shall transport the unicast IP-Address of SOME/IP-SD as

• Transport Protocol (L4-Proto) [uint8]: Shall be set to the transport layer protocol

45 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

• Transport Protocol Port Number (L4-Port) [uint16]: Shall be set to the transport

The Ipv6 SD Endpoint Option is used to transport the endpoint (i.e. IP-Address and Port) of the senders SD implementation. This is used to identify the SOME/IP-SD Instance even in cases in which the IP-Address and/or Port Number cannot be used.

A use case would be a proxy service discovery on one ECU which handles the multi-

<span id="page-45-3"></span>**Figure 5.14: SOME/IP-SD IPv6 SD Endpoint Option**

dThe IPv6 SD Endpoint Option may be included in any SD message up to 1 time.c

dThe IPv6 SD Endpoint Option shall be the first option in the options array, if existing.c

dA receiver shall ignore all IPv6 SD Endpoint Options that are located after the first

46 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

layer port of SOME/IP-SD (currently: 30490).

SOME/IP-SD IPv6 SD Endpoint Option is shown in Figure [5.14](#page-45-3)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00006,](#page-9-0) [RS\\_SOMEIPSD\\_00010](#page-10-0)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00006,](#page-9-0) [RS\\_SOMEIPSD\\_00010](#page-10-0)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00006,](#page-9-0) [RS\\_SOMEIPSD\\_00010](#page-10-0)

**5.1.2.4.8 IPv6 SD Endpoint Option**

cast traffic for another ECU.

<span id="page-45-0"></span>**[PRS\_SOMEIPSD\_00554]**

<span id="page-45-1"></span>**[PRS\_SOMEIPSD\_00654]**

<span id="page-45-2"></span>**[PRS\_SOMEIPSD\_00855]**

position of the options array.c

c

**Note:**

<span id="page-46-0"></span>**[PRS\_SOMEIPSD\_00555]**

<span id="page-46-5"></span>**[PRS\_SOMEIPSD\_00859]**

<span id="page-46-1"></span>**[PRS\_SOMEIPSD\_00556]**

<span id="page-46-2"></span>**[PRS\_SOMEIPSD\_00557]**

<span id="page-46-3"></span>**[PRS\_SOMEIPSD\_00558]**

<span id="page-46-4"></span>**[PRS\_SOMEIPSD\_00559]**

as 16 Bytes.

c

*Upstream requirements:* [RS\\_SOMEIPSD\\_00006,](#page-9-0) [RS\\_SOMEIPSD\\_00010](#page-10-0)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00006,](#page-9-0) [RS\\_SOMEIPSD\\_00010](#page-10-0)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00006,](#page-9-0) [RS\\_SOMEIPSD\\_00010](#page-10-0)

relation for reboot detection according to [\[PRS\\_SOMEIPSD\\_00631\]](#page-24-2).

*Upstream requirements:* [RS\\_SOMEIPSD\\_00006,](#page-9-0) [RS\\_SOMEIPSD\\_00010](#page-10-0)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00006,](#page-9-0) [RS\\_SOMEIPSD\\_00010](#page-10-0)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00006,](#page-9-0) [RS\\_SOMEIPSD\\_00010](#page-10-0)

dThe Format of the IPv6 SD Endpoint Option shall be as follows:

• Length [uint16]: Shall be set to 0x0015.

• Discardable Flag [1 bit]: Shall be set to 0.

• Bit 1 to bit 7 are reserved and shall be 0.

• Reserved [uint8]: Shall be set to 0x00.

of SOME/IP-SD (currently: 0x11 UDP).

• Type [uint8]: Shall be set to 0x26.

dThe IPv6 SD Endpoint Option shall use the Type 0x26.c

dThe IPv6 SD Endpoint Option shall not be referenced by any SD Entry.c

dA receiver shall ignore all references to the IPv6 SD Endpoint Option by Entries.c

dIf the IPv6 SD Endpoint Option is included in the SD message, the receiving SD Service Instance shall use the content of this option instead of the Source IP Address and Source Port for answering this SD messages and for identifying the sender-receiver

dThe IPv6 SD Endpoint Option shall specify the IPv6-Address, the transport layer protocol (ISO/OSI layer 4) and Port Number of the sender used for Service Discovery.c

• IPv6-Address [uint128]: Shall transport the unicast IP-Address of SOME/IP-SD

• Transport Protocol (L4-Proto) [uint8]: Shall be set to the transport layer protocol

47 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

• Transport Protocol Port Number (L4-Port) [uint16]: Shall be set to the transport

dThe IPv6 SD Endpoint Option shall only be included if the SOME/IP-SD message is

dThe Find Service entry type shall be used for finding service instances and shall only be sent if the current state of a service is unknown (no current Service Offer was

• Service ID shall be set to the Service ID of the service that shall be found.

• Instance ID shall be set to 0xFFFF, if all service instances shall be returned. It shall be set to the Instance ID of a specific service instance, if just a single service

• Major Version shall be set to 0xFF, that means that services with any version shall be returned. If set to value different than 0xFF, services with this specific major

• Minor Version shall be set to 0xFFFF FFFF, that means that services with any version shall be returned. If set to a value different to 0xFFFF FFFF, services

48 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

layer port of SOME/IP-SD (currently: 30490).

*Upstream requirements:* [RS\\_SOMEIPSD\\_00006,](#page-9-0) [RS\\_SOMEIPSD\\_00010](#page-10-0)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00006,](#page-9-0) [RS\\_SOMEIPSD\\_00010](#page-10-0)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00008,](#page-10-2) [RS\\_SOMEIPSD\\_00021](#page-13-0)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00008,](#page-10-2) [RS\\_SOMEIPSD\\_00021](#page-13-0) dFind Service entries shall set the entry fields in the following way:

with this specific minor version shall be returned only.

• Type shall be set to 0x00 (FindService).

instance shall be returned.

version shall be returned only.

dA receiver shall ignore all IPv6 SD Endpoint Options received over IPv4.c

c

<span id="page-47-1"></span>**[PRS\_SOMEIPSD\_00837]**

transported over IPv6.c

<span id="page-47-2"></span>**[PRS\_SOMEIPSD\_00860]**

<span id="page-47-0"></span>**5.1.2.5 Service Entries**

<span id="page-47-3"></span>**[PRS\_SOMEIPSD\_00350]**

received and is still valid).c

<span id="page-47-4"></span>**[PRS\_SOMEIPSD\_00351]**

**5.1.2.5.1 Find Service Entry**

• TTL is not used for FindService entries and can be set to an arbitrary value.The field is only defined for backward compatibility, and the value shall be ignored by

Note: It is expected that the Major Version on client side is configured to a specific value in normal operation since the client should look for an specific interface version.

dA sender shall not reference Endpoint Options nor Multicast Options in a Find Service

dA receiver shall ignore Endpoint Options and Multicast Options in a Find Service

dOther Options (neither Endpoint nor Multicast Options), shall still be allowed to be

dWhen receiving a FindService Entry the Service ID, Instance ID, Major Version, and Minor Version shall match exactly to the configured values to identify a Service Instance, except if "any values" are in the Entry (i.e. 0xFFFF for Service ID, 0xFFFF for

dIf a FindService Entry is received within the Initial Wait Phase for this Server Service

49 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

the receiver of the message.

<span id="page-48-0"></span>**[PRS\_SOMEIPSD\_00528]**

<span id="page-48-3"></span>**[PRS\_SOMEIPSD\_00529]**

<span id="page-48-4"></span>**[PRS\_SOMEIPSD\_00530]**

used in a Find Service Entry.c

<span id="page-48-1"></span>**[PRS\_SOMEIPSD\_00825]**

<span id="page-48-2"></span>**[PRS\_SOMEIPSD\_00839]**

Instance, it shall be ignored.c

Different Major Versions are not compatible to each other.

*Upstream requirements:* [RS\\_SOMEIPSD\\_00008,](#page-10-2) [RS\\_SOMEIPSD\\_00025](#page-14-0)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00013,](#page-11-1) [RS\\_SOMEIPSD\\_00025](#page-14-0)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00013,](#page-11-1) [RS\\_SOMEIPSD\\_00025](#page-14-0)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00008,](#page-10-2) [RS\\_SOMEIPSD\\_00013](#page-11-1)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00008,](#page-10-2) [RS\\_SOMEIPSD\\_00013](#page-11-1)

Instance ID, 0xFF for Major Version, and 0xFFFFFFFF for Minor Version.)c

c

Entry.c

Entry.c

**5.1.2.5.2 Offer Service Entry**

*Upstream requirements:* [RS\\_SOMEIPSD\\_00013](#page-11-1)

• Type shall be set to 0x01 (OfferService).

dThe Offer Service entry type shall be used to offer a service to other communication

• Service ID shall be set to the Service ID of the service instance offered.

• Instance ID shall be set to the Instance ID of the service instance that is offered.

• Major Version shall be set to the Major Version of the service instance that is

• Minor Version shall be set to the Minor Version of the service instance that is

• TTL shall be set to the lifetime of the service instance. After this lifetime the

• If TTL is set to 0xFFFFFF, the Offer Service entry shall be considered valid until

• If CYCLIC\_OFFER\_DELAY is defined, TTL shall be greater or equal to the value

• TTL shall not be set to 0x000000 since this is considered to be the Stop Offer

dOffer Service entries shall always reference either an IPv4 or IPv6 Endpoint Option to

dFor each Transport Layer Protocol needed for the service (i.e. UDP and/or TCP) an

50 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

*Upstream requirements:* [RS\\_SOMEIPSD\\_00013,](#page-11-1) [RS\\_SOMEIPSD\\_00025](#page-14-0)

dOffer Service entries shall set the entry fields in the following way:

service instance shall considered not been offered.

*Upstream requirements:* [RS\\_SOMEIPSD\\_00013,](#page-11-1) [RS\\_SOMEIPSD\\_00025](#page-14-0)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00013,](#page-11-1) [RS\\_SOMEIPSD\\_00025](#page-14-0)

IPv4 Endpoint option shall be added if IPv4 is supported.c

<span id="page-49-0"></span>**[PRS\_SOMEIPSD\_00355]**

<span id="page-49-1"></span>**[PRS\_SOMEIPSD\_00356]**

offered.

offered.

the next reboot.

Service Entry.

<span id="page-49-2"></span>**[PRS\_SOMEIPSD\_00357]**

<span id="page-49-3"></span>**[PRS\_SOMEIPSD\_00358]**

signal how the service is reachable.c

c

for CYCLIC\_OFFER\_DELAY.

partners.c

<span id="page-50-2"></span>**[PRS\_SOMEIPSD\_00359]**

<span id="page-50-0"></span>**[PRS\_SOMEIPSD\_00826]**

<span id="page-50-1"></span>**[PRS\_SOMEIPSD\_00827]**

<span id="page-50-3"></span>**[PRS\_SOMEIPSD\_00363]**

<span id="page-50-4"></span>**[PRS\_SOMEIPSD\_00364]**

they are stopping, except:

<span id="page-50-5"></span>**[PRS\_SOMEIPSD\_00840]**

entries trying to stop.c

c

*Upstream requirements:* [RS\\_SOMEIPSD\\_00013,](#page-11-1) [RS\\_SOMEIPSD\\_00025](#page-14-0)

IPv6 Endpoint option shall be added if IPv6 is supported.c

[00025](#page-14-0)

Instance ID and 0xFFFFFFFF for Minor Version.)c

[00025](#page-14-0)

OfferService entry to identify a Service Instance.c

**5.1.2.5.3 Stop Offer Service Entry**

*Upstream requirements:* [RS\\_SOMEIPSD\\_00014](#page-11-3)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00014](#page-11-3)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00014](#page-11-3)

• TTL shall be set to 0x000000.

dFor each Transport Layer Protocol needed for the service (i.e. UDP and/or TCP) an

*Upstream requirements:* [RS\\_SOMEIPSD\\_00012,](#page-11-2) [RS\\_SOMEIPSD\\_00013,](#page-11-1) [RS\\_SOMEIPSD\\_-](#page-14-0)

dWhen receiving the initial OfferService Entry the Service ID, Instance ID, Major Version and Minor Version shall match exactly to the configured values to identify a Service Instance, except if "any values" are in the service configuration (i.e. 0xFFFF for

*Upstream requirements:* [RS\\_SOMEIPSD\\_00012,](#page-11-2) [RS\\_SOMEIPSD\\_00013,](#page-11-1) [RS\\_SOMEIPSD\\_-](#page-14-0)

dWhen receiving a subsequent OfferService Entry or a StopOfferService Entry the Service ID, Instance ID, Major Version shall match exactly to the values in the initial

dThe Stop Offer Service entry type shall be used to stop offering service instances.c

dStop Offer Service entries shall set the entry fields exactly like the Offer Service entry

dA StopOfferService (type 0x01), shall carry, i.e. reference, the same options as the

51 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

**ing**

**5.1.2.5.4 Usage of Options in Entries**

**Subscribe Event-**

**Subscribe Event-**

**Subscribe Event-**

**StopSubscribe Eventgroup**

**group**

**groupAck**

**groupNack**

<span id="page-51-3"></span>**[PRS\_SOMEIPSD\_00476]**

<span id="page-51-2"></span>**[PRS\_SOMEIPSD\_00360]**

d

c

options.

<span id="page-51-1"></span>**[PRS\_SOMEIPSD\_00583] Allowed Option Types for Entry Types**

**FindService** 0 0 0-1 0 **OfferService** 1-2 0 0-1 0-1 **StopOffer Service** 1-2 0 0-1 0-1

[SOMEIPSD\\_00016](#page-13-1)

<span id="page-51-0"></span>**5.1.2.6 Endpoint Handling for Services and Events**

*Upstream requirements:* [RS\\_SOMEIPSD\\_00025](#page-14-0)

transporting events and notification events.c

different from those in these options.c

*Upstream requirements:* [RS\\_SOMEIPSD\\_00025,](#page-14-0) [RS\\_SOMEIPSD\\_00008,](#page-10-2) [RS\\_SOMEIPSD\\_-](#page-11-1)

[00013,](#page-11-1) [RS\\_SOMEIPSD\\_00014,](#page-11-3) [RS\\_SOMEIPSD\\_00015,](#page-12-0) [RS\\_-](#page-13-1)

**Endpoint Multicast Configuration Load Balanc-**

0-2 0-1 0-1 0

0-2 0-1 0-1 0

0 0-1 0-1 0

0 0 0-1 0

dThe Service Discovery shall overwrite IP Addresses and Port Numbers with those transported in Endpoint and Multicast Options if the statically configured values are

**Note:** In other words if a mix of a static and dynamic configuration exists (static configuration that defines the communication endpoints exists and at the same time endpoint options are exchanged via SD messages at runtime) and the endpoint options in the static configuration are different from the endpoint options received via SD then the endpoints options received over SD take precedence over the preconfigured endpoint

dThe IP addresses and port numbers of the Endpoint Options shall also be used for

52 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

*Upstream requirements:* [RS\\_SOMEIPSD\\_00013,](#page-11-1) [RS\\_SOMEIPSD\\_00025](#page-14-0)

<span id="page-52-0"></span>**[PRS\_SOMEIPSD\_00361]**

send method requests to.c

<span id="page-52-1"></span>**[PRS\_SOMEIPSD\_00362]**

<span id="page-52-3"></span>**[PRS\_SOMEIPSD\_00801]**

<span id="page-52-4"></span>**[PRS\_SOMEIPSD\_00802]**

over TCP and UDP.

**5.1.2.6.1 Service Endpoints**

<span id="page-52-2"></span>**[PRS\_SOMEIPSD\_00480]**

*Upstream requirements:* [RS\\_SOMEIPSD\\_00013,](#page-11-1) [RS\\_SOMEIPSD\\_00025](#page-14-0)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00013,](#page-11-1) [RS\\_SOMEIPSD\\_00025](#page-14-0)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00013,](#page-11-1) [RS\\_SOMEIPSD\\_00025](#page-14-0)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00013,](#page-11-1) [RS\\_SOMEIPSD\\_00025](#page-14-0)

needs to open a TCP connection in order to receive events using TCP.c

dSOME/IP shall allow services to use UDP and TCP at the same time.c

dIn case of UDP the endpoint option shall be used for the source address and the source port of the events and notification events, it is also the address the client can

dIn case of TCP the endpoint option shall be used for the IP address and port the client

dWhich message is sent by which underlying transport protocol shall be determined by configuration: A Service can use UDP and TCP endpoints at the same time. But per

Note: It needs to be restricted in the configuration which methods and which events are provided over TCP/UDP. This also means that the same event can not be provided

• IP Address and Port Numbers the service instance is reachable at the server.

dEvents of this service instance shall not be sent from any other Endpoints than those

53 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

• IP Address and Port Numbers the service instance sends the events from.

element of the service it shall to be configured whether TCP or UDP is used.c

The referenced Endpoint Options of the Offer Service entries denotes the

*Upstream requirements:* [RS\\_SOMEIPSD\\_00013,](#page-11-1) [RS\\_SOMEIPSD\\_00025](#page-14-0)

given in the Endpoint Options of the Offer Service entries.c

<span id="page-53-0"></span>**[PRS\_SOMEIPSD\_00481]**

referenced by the Offer Service entries.c

**5.1.2.6.2 Eventgroup Endpoints**

<span id="page-53-1"></span>**[PRS\_SOMEIPSD\_00484]**

<span id="page-53-2"></span>**[PRS\_SOMEIPSD\_00486]**

<span id="page-53-3"></span>**[PRS\_SOMEIPSD\_00487]**

<span id="page-53-4"></span>**[PRS\_SOMEIPSD\_00488]**

<span id="page-53-5"></span>**[PRS\_SOMEIPSD\_00489]**

using unicast from Server to Client.c

Internet Protocol used (IPv4 or IPv6).c

*Upstream requirements:* [RS\\_SOMEIPSD\\_00013,](#page-11-1) [RS\\_SOMEIPSD\\_00025](#page-14-0)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00015,](#page-12-0) [RS\\_SOMEIPSD\\_00025](#page-14-0)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00015,](#page-12-0) [RS\\_SOMEIPSD\\_00025](#page-14-0)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00015,](#page-12-0) [RS\\_SOMEIPSD\\_00025](#page-14-0)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00015,](#page-12-0) [RS\\_SOMEIPSD\\_00025](#page-14-0)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00015,](#page-12-0) [RS\\_SOMEIPSD\\_00025](#page-14-0) dThe Multicast Option shall be set to UDP as transport protocol.c

server before sending the Subscribe Eventgroup entry.c

Address and the Port Numbers on the client side.

dIf an ECU offers multiple service instances, SOME/IP messages of these service instances shall be differentiated by the information transported in the Endpoint Options

dThe Endpoint Options referenced in the Subscribe Eventgroup entries shall also be

Thus the Endpoint Options referenced in the Subscribe Eventgroup entries are the IP

dTCP events are transported using the TCP connection the client has opened to the

dThe initial value of field notifiers (i.e., fields and not pure events) shall be transported

dSubscribe Eventgroup Ack entries shall reference up to 1 Multicast Option for the

54 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

used to send unicast UDP or TCP SOME/IP events for this Service Instance.c

<span id="page-54-0"></span>**[PRS\_SOMEIPSD\_00490]**

TCP-Endpoint ST

• The Client opens a TCP connection

Then the following operations happen:

(unicast) and a Client TCP-Endpoint CT.

• The Client calls a method on the Server

Option:

*Upstream requirements:* [RS\\_SOMEIPSD\\_00015,](#page-12-0) [RS\\_SOMEIPSD\\_00025](#page-14-0)

dThe client shall open the Endpoint specified in the Multicast Option referenced by the Subscribe Eventgroup Ack entry as fast as possible to not miss multicast events.c

Example: Figure [5.15](#page-55-4) shows an example with the different Endpoint and a Multicast

• The Server offers the Service Instance on Server UDP-Endpoint SU and Server

• The Client sends a Subscribe Eventgroup entry with Client UDP-Endpoint CU

• The Server answers with a Subscribe Eventgroup Ack entry with Multicast MU

• For TCP this would be: Request dyn to ST and RESPONSE from ST to CT

Keep in mind that Multicast Endpoints use a Multicast IP Address on the receiver side,

55 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

• Request is sent from CU to SU and Response from SU to CU

• The Server sends a Unicast UDP Event: SU to CU

• The Server sends a Unicast TCP Event: ST to CT

• The Server sends a Multicast UDP Event: SU to MU

i.e. the client, and TCP cannot be used for Multicast communication.

<span id="page-55-4"></span>**Figure 5.15: Publish/Subscribe Example for Endpoint Options and the usage of ports**

<span id="page-55-0"></span>**5.1.3 Service Discovery Messages**

*Upstream requirements:* [RS\\_SOMEIPSD\\_00001](#page-8-3)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00002](#page-8-4)

Endpoint Option defines a different port.c

dAll SD Messages shall be sent to SD\_PORT.c

*Upstream requirements:* [RS\\_SOMEIPSD\\_00002,](#page-8-4) [RS\\_SOMEIPSD\\_00003](#page-8-2)

dSD\_PORT shall be used as the source port for SD Unicast/Multicast Messages.c

dAll unicast SD messages should have SD\_PORT as destination port unless the SD

56 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

<span id="page-55-1"></span>**[PRS\_SOMEIPSD\_00600]**

<span id="page-55-2"></span>**[PRS\_SOMEIPSD\_00601]**

<span id="page-55-3"></span>**[PRS\_SOMEIPSD\_00602]**

<span id="page-56-1"></span>**[PRS\_SOMEIPSD\_00603]**

<span id="page-56-2"></span>**[PRS\_SOMEIPSD\_00841]**

<span id="page-56-0"></span>**5.1.3.1 Eventgroup Entry**

<span id="page-56-3"></span>**[PRS\_SOMEIPSD\_00385]**

<span id="page-56-4"></span>**[PRS\_SOMEIPSD\_00386]**

are explained in the following sections.

**5.1.3.1.1 Subscribe Eventgroup Entry**

*Upstream requirements:* [RS\\_SOMEIPSD\\_00015](#page-12-0)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00015](#page-12-0)

eventgroup subscribed to.

eventgroup subscribed to.

the eventgroup subscribed to.

until the next reboot.

• Type shall be set to 0x06 (SubscribeEventgroup).

• TTL shall be set to the lifetime of the subscription.

known type.c

*Upstream requirements:* [RS\\_SOMEIPSD\\_00003,](#page-8-2) [RS\\_SOMEIPSD\\_00022](#page-13-2)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00013,](#page-11-1) [RS\\_SOMEIPSD\\_00025](#page-14-0)

dAll SD multicast messages shall be sent using the SD\_MULTICAST\_IP.c

dWhen receiving Service Discovery messages, the receiver shall ignore Entries of un-

Using the previously specified header format, different entries and messages consisting of one or more entries can be built. The specific entries and their header layouts

dThe Subscribe Eventgroup entry type shall be used to subscribe to an eventgroup.c

• Service ID shall be set to the Service ID of the service instance that includes the

• Instance ID shall be set to the Instance ID of the service instance that includes

• Major Version shall be set to the Major Version of the service instance of the

• Eventgroup ID shall be set to the Eventgroup ID of the eventgroup subscribed to.

57 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

**–** If set to 0xFFFFFF, the Subscribe Eventgroup entry shall be considered valid

dSubscribe Eventgroup entries shall set the entry fields in the following way:

**–** TTL shall not be set to 0x000000 since this is considered to be the Stop

• Counter shall be used to differentiate between parallel subscribes to the same eventgroup of the same service (only difference in endpoint). If not used, set to

dA SubscribeEventgroup entry reference the endpoints (IP address, port, and protocol) where the client wishes to receive the events. A client service could subscribe to the same Eventgroup either with a client unicast endpoint or with a client multicast

• If a client subscribes with a client unicast endpoint via an Endpoint Option, the client announces its desire to receive the events as unicast events transmitted to

• If a client subscribes with a client multicast endpoint via an Endpoint Option, the client announces its desire to receive the events as multicast events transmitted

dSubscribeEventgroup entries shall reference options according to the following rules:

• either up to two IPv4 or up to two IPv6 Endpoint Options (one for UDP, one for

• either up to one IPv4 Multicast Option or up to one IPv6 Multicast Option (only

This explicitly rules out that a single service instance is offered via IPv4 and IPv6 at the

58 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

Offer Service Entry.

0x0.

endpoint:

c

c

**Note:**

same time.

<span id="page-57-1"></span>**[PRS\_SOMEIPSD\_00846]**

<span id="page-57-0"></span>**[PRS\_SOMEIPSD\_00387]**

UDP supported)

TCP)

the given unicast endpoint.

to the given multicast endpoint.

c

• Reserved shall be set to 0x000 until further notice.

*Upstream requirements:* [RS\\_SOMEIPSD\\_00015,](#page-12-0) [RS\\_SOMEIPSD\\_00025](#page-14-0)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00015,](#page-12-0) [RS\\_SOMEIPSD\\_00025](#page-14-0)

<span id="page-58-1"></span>**[PRS\_SOMEIPSD\_00828]**

<span id="page-58-0"></span>**[PRS\_SOMEIPSD\_00810]**

<span id="page-58-2"></span>**[PRS\_SOMEIPSD\_00388]**

<span id="page-58-3"></span>**[PRS\_SOMEIPSD\_00389]**

<span id="page-58-4"></span>**[PRS\_SOMEIPSD\_00574]**

ration options.c

back to the client.c

groups.c

c

*Upstream requirements:* [RS\\_SOMEIPSD\\_00015,](#page-12-0) [RS\\_SOMEIPSD\\_00025](#page-14-0)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00015,](#page-12-0) [RS\\_SOMEIPSD\\_00025](#page-14-0)

values to identify an Eventgroup of a Service Instance.c

**5.1.3.1.2 Stop Subscribe Eventgroup Entry**

*Upstream requirements:* [RS\\_SOMEIPSD\\_00017](#page-13-3)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00017](#page-13-3)

Eventgroup entry they are stopping, except:

*Upstream requirements:* [RS\\_SOMEIPSD\\_00017](#page-13-3)

• TTL shall be set to 0x000000.

dWhen receiving a SubscribeEventgroup or StopSubscribeEventgroup the Service ID, Instance ID, Eventgroup ID, and Major Version shall match exactly to the configured

dIf the server receives a Subscribe Eventgroup entry without a UDP Endpoint Option (see [\[PRS\\_SOMEIPSD\\_00387\]](#page-57-0)) and the MULTICAST\_THRESHOLD for the Eventgroup is not configured with value 1 then SubscribeEventGroupNack shall be sent

dThe Stop Subscribe Eventgroup entry type shall be used to stop subscribing to event-

dStop Subscribe Eventgroup entries shall set the entry fields exactly like the Subscribe

dA Stop Subscribe Eventgroup Entry shall reference the same options the Subscribe Eventgroup Entry referenced. This includes but is not limited to Endpoint and Configu-

59 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

**5.1.3.1.3 Subscribe Eventgroup Acknowledgement (Subscribe Eventgroup**

dThe Subscribe Eventgroup Acknowledgment entry type shall be used to indicate that

dSubscribe Eventgroup Acknowledgment entries shall set the entry fields in the follow-

• Service ID, Instance ID, Major Version, Eventgroup ID, TTL, Reserved and Counter shall be the same value as in the Subscribe Eventgroup that is being

dSubscribe Eventgroup Ack entries referencing events and notification events that are transported via multicast shall reference an IPv4 Multicast Option and/or and IPv6 Multicast Option. The Multicast Options state to which Multicast address and port the

dWhen receiving a SubscribeEventgroupAck or SubscribeEventgroupNack the Service ID, Instance ID, Eventgroup ID, and Major Version shall match exactly to the corresponding SubscribeEventgroup Entry to identify an Eventgroup of a Service Instance.c

60 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

**Ack) Entry**

*Upstream requirements:* [RS\\_SOMEIPSD\\_00015](#page-12-0)

Subscribe Eventgroup entry was accepted.c

*Upstream requirements:* [RS\\_SOMEIPSD\\_00015](#page-12-0)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00015](#page-12-0)

events and notification events will be sent to.c

*Upstream requirements:* [RS\\_SOMEIPSD\\_00015](#page-12-0)

• Type shall be set to 0x07 (SubscribeEventgroupAck).

<span id="page-59-0"></span>**[PRS\_SOMEIPSD\_00390]**

<span id="page-59-1"></span>**[PRS\_SOMEIPSD\_00391]**

answered.

<span id="page-59-2"></span>**[PRS\_SOMEIPSD\_00392]**

<span id="page-59-3"></span>**[PRS\_SOMEIPSD\_00829]**

ing way:

c

**5.1.3.1.4 Subscribe Eventgroup Negative Acknowledgement (Subscribe Event-**

dThe Subscribe Eventgroup Negative Acknowledgment entry type shall be used to

dSubscribe Eventgroup Negative Acknowledgment entries shall set the entry fields in

• Service ID, Instance ID, Major Version, Eventgroup ID, Counter, and Reserved

shall be the same value as in the Subscribe that is being answered.

dReasons to not accept a Subscribe Eventgroup include (but are not limited to):

• Combination of Service ID, Instance ID, Eventgroup ID, and Major Version is un-

dWhen the client receives a SubscribeEventgroupNack as answer on a SubscribeEventgroup for which a TCP connection is required, the client shall check the

61 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

**group Nack) Entry**

*Upstream requirements:* [RS\\_SOMEIPSD\\_00015](#page-12-0)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00015](#page-12-0)

• The TTL shall be set to 0x000000.

*Upstream requirements:* [RS\\_SOMEIPSD\\_00015](#page-12-0)

• Resource problems at the Server

• Security association not yet established

*Upstream requirements:* [RS\\_SOMEIPSD\\_00015](#page-12-0)

indicate that Subscribe Eventgroup entry was NOT accepted.c

• Type shall be set to 0x07 (SubscribeEventgroupAck).

• Required TCP-connection was not opened by client

TCP connection and shall restart the TCP connection if needed.c

• Problems with the references options occurred

<span id="page-60-0"></span>**[PRS\_SOMEIPSD\_00393]**

<span id="page-60-1"></span>**[PRS\_SOMEIPSD\_00394]**

<span id="page-60-3"></span>**[PRS\_SOMEIPSD\_00566]**

<span id="page-60-2"></span>**[PRS\_SOMEIPSD\_00527]**

known

the following way:

c

c

**Note:** [\[PRS\\_SOMEIPSD\\_00527\]](#page-60-2) involves checking the state of the network security

The server might have lost the TCP connection and the client has not.

• Checking whether data is received for e.g. other Eventgroups.

• Sending out a Magic Cookie message and waiting for the TCP ACK.

<span id="page-61-1"></span>**[PRS\_SOMEIPSD\_00842] Overview of currently supported Entry Types**

**Type 0x00 0x04 0x00 0x04**

0x02 SubscribeEventgroup StopSubscribeEventgroup 0x03 SubscribeEventgroupAck SubscribeEventgroupNack

dSOME/IP Service Discovery shall reduce the number of Service Discovery messages

• Multiple entries of different service instances (e.g., all Offer Service entries)

62 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

**–** Subscribe Eventgroup Ack Entries and Subscribe Eventgroup Nack entries

**TTL > 0 TTL = 0**

0x01 OfferService StopOfferService

<span id="page-61-0"></span>**5.1.4 Service Discovery Communication Behavior**

by packing entries together, if they can be sent at the same time:

**–** Offer Service entries and Find Service entries

*Upstream requirements:* [RS\\_SOMEIPSD\\_00025](#page-14-0)

• Multiple entries of different types. E.g.:

Checking the TCP connection might include the following:

• Reestablishing the TCP connection.

*Upstream requirements:* [RS\\_SOMEIPSD\\_00015](#page-12-0)

protocol

Rational:

d

c

c

0x00 FindService

<span id="page-61-2"></span>**[PRS\_SOMEIPSD\_00800]**

<span id="page-62-0"></span>**5.1.4.1 Startup Behavior**

<span id="page-62-3"></span>**[PRS\_SOMEIPSD\_00395]**

• Initial Wait Phase

• Repetition Phase

• Main Phase

c

**Note:**

*Upstream requirements:* [RS\\_SOMEIPSD\\_00025](#page-14-0)

phases in regard to sending entries:

known (no finds needed anymore).

service is requested by the application.c

<span id="page-62-2"></span>**[PRS\_SOMEIPSD\_00397]**

<span id="page-62-1"></span>**[PRS\_SOMEIPSD\_00133]**

some application requires it.

service is available.c

**Note:**

side.

dFor each Service Instance the Service Discovery shall have at least these three

An actual implemented state machine will need more than just states for these three phases. E.g. local services can be still down and remote services can be already

dThe service discovery shall enter the Initial Wait Phase for a client service instance when the link on the interface needed for this service instance is up and the client

dThe service discovery shall enter the Initial Wait Phase for a server service instance when the link on the interface needed for this service instance is up and the server

It is possible that the link is up but the service instance is not yet available on server

Service instances require the availability of the needed applications and possible external sensors and actuators as well. Basically the functionality needed by this service instance has to be ready to offer a service and finding a service is applicable after

63 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

*Upstream requirements:* [RS\\_SOMEIPSD\\_00025,](#page-14-0) [RS\\_SOMEIPSD\\_00012](#page-11-2)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00025,](#page-14-0) [RS\\_SOMEIPSD\\_00012](#page-11-2)

dThe Service Discovery shall wait based on the INITIAL\_DELAY after entering the Initial Wait Phase and before sending the first messages for the Service Instance.c

dThe wait time shall be determined by choosing a random value between the minimum

dThe Service Discovery shall use the same random value, if ClientService and ServerService reference the same ClientServiceTimer and ServerServiceTimer, respectively, and if it its ensured that the referencing ClientService and ServerService, re-

dThe Service Discovery shall use different random values per ClientService and ServerService, if the ClientServices and ServerService referencing their own ClientServiceTimer and ServerServiceTimer, respectively. Thus, if a ClientService or ServerService enters the Initial Wait Phase, they shall use an individual calculated random value

dAfter sending the first message the Repetition Phase of this Service Instance/these

dThe Service Discovery shall wait in the Repetitions Phase based on REPETI-

64 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

dINITIAL\_DELAY shall be defined as a minimum and a maximum delay.c

spectively, are requested and released in the same point in time.c

<span id="page-63-0"></span>**[PRS\_SOMEIPSD\_00399]**

<span id="page-63-1"></span>**[PRS\_SOMEIPSD\_00400]**

<span id="page-63-2"></span>**[PRS\_SOMEIPSD\_00401]**

<span id="page-63-5"></span>**[PRS\_SOMEIPSD\_00804]**

<span id="page-63-6"></span>**[PRS\_SOMEIPSD\_00805]**

within the Initial Wait Phase.c

<span id="page-63-3"></span>**[PRS\_SOMEIPSD\_00404]**

Service Instances is entered.c

<span id="page-63-4"></span>**[PRS\_SOMEIPSD\_00405]**

TIONS\_BASE\_DELAY.c

and maximum of INITIAL\_DELAY.c

*Upstream requirements:* [RS\\_SOMEIPSD\\_00025](#page-14-0)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00025](#page-14-0)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00025](#page-14-0)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00025](#page-14-0)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00025](#page-14-0)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00025](#page-14-0)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00025](#page-14-0)

<span id="page-64-0"></span>**[PRS\_SOMEIPSD\_00406]**

<span id="page-64-1"></span>**[PRS\_SOMEIPSD\_00407]**

<span id="page-64-2"></span>**[PRS\_SOMEIPSD\_00408]**

<span id="page-64-3"></span>**[PRS\_SOMEIPSD\_00409]**

<span id="page-64-4"></span>**[PRS\_SOMEIPSD\_00410]**

<span id="page-64-5"></span>**[PRS\_SOMEIPSD\_00411]**

<span id="page-64-6"></span>**[PRS\_SOMEIPSD\_00412]**

<span id="page-64-7"></span>**[PRS\_SOMEIPSD\_00413]**

stance.c

the Repetition Phase.c

*Upstream requirements:* [RS\\_SOMEIPSD\\_00025](#page-14-0)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00025](#page-14-0)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00025](#page-14-0)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00025](#page-14-0)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00025](#page-14-0)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00025](#page-14-0)

before sending the first offer entry message.c

*Upstream requirements:* [RS\\_SOMEIPSD\\_00025](#page-14-0)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00025](#page-14-0)

CYCLIC\_OFFER\_DELAY is configured.c

dAfter each message sent in the Repetition Phase the delay is doubled.c

by jumping to the Main Phase in which no Find entries are sent.c

Phase is entered for the Service Instance after the Initial Wait Phase.c

dThe Service Discovery shall send out only up to REPETITIONS\_MAX entries during

dSending Find entries shall be stopped after receiving the corresponding Offer entries

dIf REPETITIONS\_MAX is set to 0, the Repetition Phase shall be skipped and the Main

dAfter the Repetition Phase the Main Phase is being entered for a Service Instance.c

dAfter entering the Main Phase, the provider shall wait 1\*CYCLIC\_OFFER\_DELAY

dIn the Main Phase Offer Messages shall be sent cyclically if a

dAfter a message for a specific Service Instance the Service Discovery waits for 1\*CYCLIC\_OFFER\_DELAY before sending the next message for this Service In-

65 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

dFor Find entries (Find Service and Find Eventgroup) no cyclic messages are allowed

dSubscribe EventGroup Entries shall be triggered by Offer entries, which are sent cycli-

Repetition Phase (REPETITIONS\_BASE\_DELAY=100ms, REPETITIONS\_MAX=2):

**–** as long message is active and CYCLIC\_OFFER\_DELAY is defined

66 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

**–** as long as offer service messages are received, Subscribe Eventgroup mes-

• Wait for random\_delay in Range(INITIAL\_DELAY\_MIN, \_MAX)

• Send message (Find Service and Offer Service entries)

• Send message (Find Service and Offer Service entries)

• Send message (Find Service and Offer Service entries)

∗ Send message (Offer Service entries)

∗ Wait CYCLIC\_OFFER\_DELAY

<span id="page-65-0"></span>**[PRS\_SOMEIPSD\_00415]**

<span id="page-65-2"></span>**[PRS\_SOMEIPSD\_00582]**

<span id="page-65-1"></span>**[PRS\_SOMEIPSD\_00416]**

<sup>0</sup> ∗ 100ms

<sup>1</sup> ∗ 100ms

sage is sent

in Main Phase.c

cally.c

dExample:

Initial Wait Phase:

• Wait 2

• Wait 2

Main Phase:

• Server:

• Client:

c

*Upstream requirements:* [RS\\_SOMEIPSD\\_00025](#page-14-0)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00025](#page-14-0)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00025](#page-14-0)

<span id="page-66-0"></span>**5.1.4.2 Server Answer Behavior**

*Upstream requirements:* [RS\\_SOMEIPSD\\_00025](#page-14-0)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00025](#page-14-0)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00025](#page-14-0)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00025](#page-14-0)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00025](#page-14-0)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00025](#page-14-0)

CYCLIC\_OFFER\_DELAY ago.

vice entries transported using unicast.c

This is valid for the following two cases:

dThe Service Discovery shall delay answers to entries that were received in multicast SOME/IP-SD messages using the configuration item REQUEST\_RESPONSE\_DELAY.

dThe REQUEST\_RESPONSE\_DELAY shall not apply if unicast messages are an-

dREQUEST\_RESPONSE\_DELAY shall be specified by a minimum and a maximum.c

dThe actual delay shall be randomly chosen between minimum and maximum of RE-

dFor basic implementations all Find Service entries shall be answered with Offer Ser-

• Find messages received with the Unicast Flag set to 1 in main phase, shall be answered with a unicast response if the latest offer was sent less than 1/2

67 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

dFor optimization purpose the following behaviors shall be supported as option:

• Offer entry (unicast or multicast) after received find entry (multicast)

• Subscribe entry (unicast) after received offer entry (multicast)

<span id="page-66-1"></span>**[PRS\_SOMEIPSD\_00417]**

<span id="page-66-2"></span>**[PRS\_SOMEIPSD\_00419]**

<span id="page-66-3"></span>**[PRS\_SOMEIPSD\_00420]**

<span id="page-66-4"></span>**[PRS\_SOMEIPSD\_00421]**

<span id="page-66-5"></span>**[PRS\_SOMEIPSD\_00422]**

<span id="page-66-6"></span>**[PRS\_SOMEIPSD\_00423]**

QUEST\_RESPONSE\_DELAY.c

swered with unicast messages.c

c

• Find messages received with the Unicast Flag set to 1 in main phase, shall be answered with a multicast RESPONSE if the latest offer was sent 1/2

dEntries received with the unicast flag set to 0, shall not be answered with unicast but

dWhen a server service instance of an ECU is in the Repetition and Main Phase and

dWhen the link goes down for a server service instance in the Initial Wait Phase, Repetition Phase or Main Phase, the service discovery shall enter the Down Phase and reenter into Initial Wait Phase when the link is up again and the service is still avail-

dWhen the link goes down for a client service instance in the Initial Wait Phase, Repetition Phase or Main Phase, the service discovery shall enter the Down Phase and reenter into Initial Wait Phase when the link is up again and the service is still avail-

dWhen a server sends out a Stop Offer Service entry all subscriptions for this service

68 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

*Upstream requirements:* [RS\\_SOMEIPSD\\_00017,](#page-13-3) [RS\\_SOMEIPSD\\_00012](#page-11-2)

is being stopped, a Stop Offer Service entry shall be sent out.c

CYCLIC\_OFFER\_DELAY or longer ago.

*Upstream requirements:* [RS\\_SOMEIPSD\\_00025](#page-14-0)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00017](#page-13-3)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00017](#page-13-3)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00017](#page-13-3)

instance shall be deleted on the server side.c

<span id="page-67-5"></span>**[PRS\_SOMEIPSD\_00843]**

<span id="page-67-0"></span>**5.1.4.3 Shutdown Behavior**

<span id="page-67-1"></span>**[PRS\_SOMEIPSD\_00427]**

<span id="page-67-3"></span>**[PRS\_SOMEIPSD\_00751]**

<span id="page-67-4"></span>**[PRS\_SOMEIPSD\_00752]**

<span id="page-67-2"></span>**[PRS\_SOMEIPSD\_00428]**

c

ignored.c

able.c

able..c

dWhen a client receives a Stop Offer Service entry all subscriptions for this service

dWhen a client receives a Stop Offer Service entry, the client shall not send out Find Service entries but wait for Offer Service entry or change of status (application, network

dWhen a client service instance of an ECU is in the Main Phase and is being stopped (i.e. the service instance is released), the SD shall send out Stop Subscribe Event-

dWhen the whole ECUs is being shut down Stop Offer Service entries shall be sent out for all service entries and Stop Subscribe Eventgroup entries for Eventgroups.c

dIn this section the state machines of the client and server are shown.c

States inside SD Server State Machine(Service) are defined as follows:

69 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

dSOME/IP Service State Machine Server is described as follows:

<span id="page-68-1"></span>**[PRS\_SOMEIPSD\_00429]**

<span id="page-68-2"></span>**[PRS\_SOMEIPSD\_00430]**

<span id="page-68-3"></span>**[PRS\_SOMEIPSD\_00431]**

<span id="page-68-4"></span>**[PRS\_SOMEIPSD\_00432]**

<span id="page-68-0"></span>**5.1.4.4 State Machines**

<span id="page-68-5"></span>**[PRS\_SOMEIPSD\_00433]**

<span id="page-68-6"></span>**[PRS\_SOMEIPSD\_00434]**

**–** Not Ready

**–** Ready

*Upstream requirements:* [RS\\_SOMEIPSD\\_00017](#page-13-3)

instance shall be deleted on the client side.c

*Upstream requirements:* [RS\\_SOMEIPSD\\_00017](#page-13-3)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00017](#page-13-3)

group entries for all subscribed Eventgroups.c

*Upstream requirements:* [RS\\_SOMEIPSD\\_00017](#page-13-3)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00025](#page-14-0)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00025](#page-14-0)

• SD Server State Machine(Service)

∗ Initial Wait Phase

management, Ethernet link, or similar).c

· Timer Set

∗ Repetition Phase

· Timer Set

· Timer Set

• SD Server State Machine(Service)

∗ Initial Wait Phase

FROM entry point SD Server State Machine(Service)

FROM entry point SD Server State Machine(Service)

tus==up\_and\_configured and service-status==up]

∗ Repetition Phase

∗ Main Phase

Initial entry points of SD Server State Machine(Service) are inside the follow-

Transitions inside SD Server State Machine(Service) are defined as follows:

WITH [ifstatus!=up\_and\_configured or service-status==down]

WITH [ifstatus==up\_and\_configured or service-status==up]

WITH if-status-changed() or service-status-changed() [ifsta-

WITH if-status-changed [ifstatus!=up\_and\_configured] /clearAll-

WITH service-status==down /clearAllTimers()

70 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

∗ Main Phase

ing states:

TO Not Ready

TO Not Ready

FROM Not Ready

TO Ready

FROM Ready TO Not Ready

Timers()

FROM Ready TO Not Ready

FROM TimerSet

send(StopOfferService)

OF Initial Wait Phase

**–** Ready

TO Repetition Phase

OF Repetition Phase

OF Repetition Phase

OF Repetition Phase

OF Repetition Phase

OF Repetition Phase

FROM entry point Ready TO Initial Wait Phase

OF Initial Wait Phase

OF Repetition Phase

FROM TimerSet

FROM TimerSet

FROM TimerSet

TO Main Phase

TO Timer Set

TO Timer Set

TO Main Phase

TO Timer Set OF Main Phase

TO TimerSet

TO TimerSet

Timer()

WITH Timer expired /send(OfferService)

run++ setTimer((2ˆrun)\*REPETITIONS\_BASE\_DELAY

WITH Timer expired [run==REPETITIONS\_MAX]

FROM entry point Initial Wait Phase

FROM entry point Repetition Phase

FROM entry point Repetition Phase

WITH [REPETITIONS\_MAX==0]

FROM entry point Main Phase

WITH receive(FindService) /waitAndSend(OfferService) Reset-

WITH Timer expired [run<REPETITIONS\_MAX] /send(OfferService)

WITH SetTimerInRange(INITIAL\_DELAY\_MIN,INITIAL\_DELAY\_MAX)

WITH [REPETITIONS\_MAX>0] /run=0 setTimer((2ˆrun)\*REPETITIONS\_BASE\_DELAY)

71 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

WITH /setTimer(CYCLIC\_ANNOUNCE\_DELAY) send(OfferService)

WITH Timer expired /setTimer(CYCLIC\_ANNOUNCE\_DELAY)

WITH receive(FindService) /waitAndSend(OfferService) reset-

Note: Graphical information of the SOME/IP Service State Machine Server is shown in

72 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

FROM Timer Set OF Main Phase TO Timer Set OF Main Phase

send(OfferService)

FROM Timer Set OF Main Phase TO Timer Set OF Main Phase

Timer()

Figure [5.16](#page-72-0)

c

service-status==down /clearAllTimers() send(StopOfferService)

**Not Ready**

if-status-changed [ifstatus!=up\_and\_configured]

**Timer set**

**Timer set**

ResetTimer()

receive(FindService) /waitAndSend(OfferService)

/clearAllTimers()

receive(FindService) /waitAndSend(OfferService)

resetTimer()

**SD Serv er State Machine (Serv ices)**

**Ready**

Timer expired /send(OfferService)

**Initial Wait Phase**

**Repetition Phase**

SetTimerInRange(INITIAL\_DELAY\_MIN,

INITIAL\_DELAY\_MAX)

**Main Phase**

[run==REPETITIONS\_MAX]

<span id="page-72-0"></span>**Figure 5.16: SOME/IP Service State Machine Server**

73 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

Timer expired

Initial **Timer set**

/setTimer(CYCLIC\_ANNOUNCE\_DELAY)

/setTimer(CYCLIC\_ANNOUNCE\_DELAY)

send(OfferService)

Timer expired

Timer expired [run<REPETITIONS\_MAX]

setTimer((2^run)\*REPETITIONS\_BASE\_DELAY)

/send(OfferService)

setTimer((2^run)\*REPETITIONS\_BASE\_DELAY)

run++

[REPETITIONS\_MAX==0]

send(OfferService)

 **stm SD Serv er State Machine (Serv ices)**

Initial

[REPETITIONS\_MAX>0]

service-status==up]

[ifstatus==up\_and\_configured and service-status==up]

if-status-changed() or service-status-changed()

[ifstatus==up\_and\_configured and

[ifstatus!=up\_and\_configured or service-status==down]

Initial

Initial

Initial

/run=0

<span id="page-73-0"></span>**[PRS\_SOMEIPSD\_00435]**

**–** Main

ing states:

*Upstream requirements:* [RS\\_SOMEIPSD\\_00025](#page-14-0)

**–** Not Requested

• SD Client State Machine(Service)

∗ Service Not Seen

**–** Requested\_but\_not\_ready

∗ Service Seen

∗ Service Ready

**–** Searching for Service

· Timer Set

∗ Repetition Phase

· Timer Set

• SD Client State Machine(Service)

FROM entry point SD Client State Machine(Service)

FROM entry point SD Client State Machine(Service)

∗ Initial Wait Phase

∗ Stopped

**–** Not Requested

• Searching for Service

**–** Initial Wait Phase

**–** Repetition Phase

WITH [Service Not Requested]

TO Requested\_but\_not\_ready

TO Not Requested

dSOME/IP Service State Machine Client is described as follows:

States inside SD Client State Machine(Service) are defined as follows:

Initial entry points of SD Client State Machine(Service) are inside the follow-

Transitions inside SD Client State Machine(Service) are defined as follows:

74 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

WITH Service Not Requested and ifstatus!=up\_and\_configured

WITH Service Requested and ifstatus==up\_and\_configured

WITH InternalServiceRequest [ifstatus!=up\_and\_configured]

WITH if-status-changed() [ifstatus!=up\_and\_configured]

75 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

FROM entry point SD Client State Machine(Service)

FROM entry point Not Requested TO Service Not Seen

FROM Not Requested TO Requested\_but\_not\_ready

WITH receive(OfferService) /setTimer(TTL)

TO Searching for Service

FROM Service Not Seen

FROM Repetition Phase

WITH Repetition Expired

FROM Repetition Phase

TO Service Not Seen

FROM Service Seen TO Service Not Seen

FROM Service Seen TO Service Not Seen

TO Stopped

WITH Timer expired (TTL)

FROM Repetition Phase

WITH Repetition Expired

WITH [ServiceNotRequired]

WITH receive(StopOfferService)

TO Service Seen

TO Stopped

TO Stopped

FROM Stopped

FROM Service Seen TO Service Not Seen

FROM Service Seen TO Service Seen

FROM Service Seen TO Service Ready

FROM Service Ready TO Service Seen

FROM Service Ready TO Service Ready

FROM Service Ready

FROM Service Ready

TO Service Ready

Timer(TTL)

TO Searching for Service WITH Timer expired (TTL)

FROM Searching for Service

FROM Searching for Service TO Requested\_but\_not\_ready

TO Stopped

FROM Stopped TO Service Ready

WITH [ServiceNotRequest]

WITH receive(StopServiceOffer)

WITH InternalServiceRequest [ifstatus==up\_and\_configured]

WITH receive(OfferService) /resetTimer(TTL)

WITH receive(OfferService) /resetTimer(TTL)

WITH receive(OfferService) /setTimer(TTL)

WITH if-status-changed() [ifstatus!=up\_and\_configured] /cancel-

76 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

WITH receive(StopOfferService) / cancelTimer(TTL)

FROM Requested\_but\_not\_ready

FROM entry point Searching for Service

FROM entry point Initial Wait Phase

WITH TimerExpired /send(FindService)

FROM entry point Repetition Phase

WITH if-status-changed() [ifstatus!=up\_and\_configured]

WITH /setTimerInRange(INITIAL\_DELAY\_MIN, INITIAL\_DELAY\_MAX)

WITH InternalServiceRequest [ifstatus!=up\_and\_configured]

Note: Graphical information of the SOME/IP Service State Machine Client is shown in

77 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

WITH [REPETITONS\_MAX>0] /run=0 setTimer((2ˆrun)\*REPETITIONS\_BASE\_DELAY)

TO Searching for Service

TO Initial Wait Phase

OF Initial Wait Phase

OF Initial Wait Phase TO Repetition Phase

OF Repetition Phase

OF Repetition Phase

OF Repetition Phase

FROM Not Requested

TO Requested\_but\_not\_ready

TO Timer Set

FROM Timer Set

TO Timer Set

FROM Timer Set

TO Timer Set

c

Figure [5.17](#page-77-0)

<span id="page-77-0"></span>**Figure 5.17: SOME/IP Service State Machine Client**

Note: The most likely assumed cause for a TTL expiry while the client's state machine resides in state "Service Ready" is the temporary (duration in the order of the CYCLIC\_OFFER\_DELAY or smaller) failure of an intermediate link (i.e., a link along the path from client to server which, however, is not directly connected to the client ECU and thus this link failure is not perceivable via a change in the ifstatus). Thus, the specified reaction - namely transition into "Searching for Service" state (and thus into the initial wait phase) - in case of a TTL expiry is deliberately different from the specified reactions in case of received StopOfferService entries and detected server reboots, where a transition into the "Stopped" state takes place. Transiting back into the "Searching for Service" state in case of TTL expiries caused by temporary inter-

78 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

mediate link failures speeds up recovery by approx. a factor of 10 (depending on the configuration of the INITIAL\_DELAY, the REQUEST\_RESPONSE\_DELAY, and the CYCLIC\_OFFER\_DELAY) through the explicit sending of FindService entries by the client which are answered by OfferService entries of the server (even if the server itself

In this section SOME/IP-SD in cases of errors (e.g. lost or corrupted packets) is discussed. This is also be understood as rationale for the mechanisms used and the

Soft State Protocol: SOME/IP-SD was designed as soft state protocol, that means that entries come with a lifetime and need to be refreshed to stay valid (setting the TTL to

The Initial Wait Phase was introduced for two reasons: deskewing events of starting ECUs to avoid traffic bursts and allowing ECUs to collect multiple entries in SD mes-

The Repetition Phase was introduced to allow for fast synchronization of clients and servers. If the clients startup later, it will find the server very fast. And if the server starts up later, the client can be found very fast. The Repetition Phase increases the time between two messages exponentially to avoid that overload situations keep the

In the Main Phase the SD tries to stabilize the state and thus decreases the rate of packets by sending no Find Services anymore and only offers in the cyclic interval

SOME/IP-SD shall be configured to delay the answer to entries in multicast messages by the Request-Response-Delay. This is useful in large systems with many ECUs. When sending a SD message with many entries in it, a lot of answers from different ECUs arrive at the same time and put large stress on the ECU receiving all these

79 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

resides in the main phase).

configuration possible.

Initial Wait Phase:

Repetition Phase:

Main Phase:

(e.g. every 1s).

answers.

system from synchronization.

Request-Response-Delay:

sages.

<span id="page-78-0"></span>**5.1.4.5 SOME/IP-SD Mechanisms and Errors**

the maximum value shall turn this off).

<span id="page-79-1"></span>**Figure 5.18: - SOME/IP-SD Error Handling**

80 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

<span id="page-79-0"></span>**5.1.4.6 Error Handling**

Figure [5.18](#page-79-1) shows a simplified process for the error handling of incoming SOME/IP-SD

dCheck that at least enough bytes for an empty SOME/IP-SD message are present, i.e the message is at least 12 Bytes long. If the check fails, the message shall be

dIf the Service ID of a received entry is not known and not a Subscribe Eventgroup entry, the entry shall be ignored. Otherwise a Negative Acknowledgement shall be

dIf the Instance ID of a received entry is not known and not a Subscribe Eventgroup entry, the entry shall be ignored. Otherwise a Negative Acknowledgement shall be

dIf the Major Version of a received entry is not known and not a Subscribe Eventgroup entry, the entry shall be ignored. Otherwise a Negative Acknowledgement shall be

dIf the Eventgroup ID of a received entry is not known and not a Subscribe Eventgroup entry, the entry shall be ignored. Otherwise a Negative Acknowledgement shall be returned according to [\[PRS\\_SOMEIPSD\\_00393\]](#page-60-0). This is only applicable to eventgroup

dIf the length of the Entries Array has an invalid size (i.e. the entries array would exceed

81 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

the message size), the message shall be discarded without further actions.c

messages.

<span id="page-80-0"></span>**[PRS\_SOMEIPSD\_00125]**

<span id="page-80-1"></span>**[PRS\_SOMEIPSD\_00126]**

<span id="page-80-2"></span>**[PRS\_SOMEIPSD\_00127]**

<span id="page-80-3"></span>**[PRS\_SOMEIPSD\_00128]**

<span id="page-80-4"></span>**[PRS\_SOMEIPSD\_00129]**

<span id="page-80-5"></span>**[PRS\_SOMEIPSD\_00803]**

entries.c

discarded without further actions.c

*Upstream requirements:* [RS\\_SOMEIPSD\\_00019](#page-13-4)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00019](#page-13-4)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00019](#page-13-4)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00019](#page-13-4)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00019](#page-13-4)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00019](#page-13-4)

returned according to [\[PRS\\_SOMEIPSD\\_00393\]](#page-60-0).c

returned according to [\[PRS\\_SOMEIPSD\\_00393\]](#page-60-0).c

returned according to [\[PRS\\_SOMEIPSD\\_00393\]](#page-60-0).c

<span id="page-81-0"></span>**[PRS\_SOMEIPSD\_00130]**

entry).

address).

c

**Note:**

processed.

<span id="page-81-1"></span>**[PRS\_SOMEIPSD\_00131]**

<span id="page-81-2"></span>**[PRS\_SOMEIPSD\_00852]**

*Upstream requirements:* [RS\\_SOMEIPSD\\_00019](#page-13-4)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00019](#page-13-4)

dCheck if a security association is already established.c

for Eventgroup and Subscribe Eventgroup entry was received)c

*Upstream requirements:* [RS\\_SOMEIPSD\\_00019](#page-13-4)

• The referenced options exist.

dCheck the referenced Options of each received entry:

options in a Subscribe Eventgroup ACK entry).

tions of same type with contradicting content).

• An Endpoint Option has a valid L4-Protocol field.

[\[PRS\\_SOMEIPSD\\_00583\]](#page-51-1) or discardable flag is set to 1.

• The entry references all required options (e.g. a provided eventgroup that uses unicast requires a unicast endpoint option in a received Subscribe Eventgroup

• The entry only references supported options (e.g. a required eventgroup that does not support multicast data reception does not support multicast endpoint

• There are no conflicts between the options referenced by an entry (i.e. two op-

• The Type of the referenced Option is allowed for the entry

• The Option is valid (e.g. a multicast endpoint option shall use a multicast IP

If an entry references an option that is known by the Service Discovery implementation but not required by the service (e.g. an Offer references a TCP and UDP option and the client uses only UDP, or a Subscribe Eventgroup entry references a UDP endpoint option but the server uses only multicast event transmission), the entry shall be

dCheck if the TCP connection is already present (only applicable, if TCP is configured

82 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

• The Type of the referenced Option is known or the discardable flag is set to 1.

• The Length of the referenced Option is consistent to the Type of the Option.

<span id="page-82-0"></span>**[PRS\_SOMEIPSD\_00132]**

<span id="page-82-2"></span>**[PRS\_SOMEIPSD\_00232]**

<span id="page-82-3"></span>**[PRS\_SOMEIPSD\_00233]**

<span id="page-82-4"></span>**[PRS\_SOMEIPSD\_00234]**

<span id="page-82-5"></span>**[PRS\_SOMEIPSD\_00235]**

<span id="page-82-1"></span>**[PRS\_SOMEIPSD\_00231]**

shall be ignored.c

shall be sent.

c

d

c

*Upstream requirements:* [RS\\_SOMEIPSD\\_00019](#page-13-4)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00019](#page-13-4)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00019](#page-13-4)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00019](#page-13-4)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00019](#page-13-4)

scription shall not be considered as successful.c

*Upstream requirements:* [RS\\_SOMEIPSD\\_00019](#page-13-4)

is referenced by this entry).

dOptions that are referenced by an entry shall be ignored if:

receiver) and the discardable flag is set to 1.

dCheck if enough resources are left (e.g. Socket Connections)c

If the checks in [\[PRS\\_SOMEIPSD\\_00130\]](#page-81-0) fail for a received Find entry, the entry shall be ignored, except when Endpoint or Multicast Options are referenced, in which case

dIf the checks in [\[PRS\\_SOMEIPSD\\_00130\]](#page-81-0) fail for a received Offer entry, the entry

dIf the checks in [\[PRS\\_SOMEIPSD\\_00130\]](#page-81-0), [\[PRS\\_SOMEIPSD\\_00131\]](#page-81-1), [\[PRS\\_SOMEIPSD\\_00832\]](#page-83-3), [\[PRS\\_SOMEIPSD\\_00852\]](#page-81-2) or [\[PRS\\_SOMEIPSD\\_00132\]](#page-82-0) fail for a received Subscribe Eventgroup entry, a Subscribe Eventgroup NACK entry

dIf the checks in [\[PRS\\_SOMEIPSD\\_00130\]](#page-81-0) or [\[PRS\\_SOMEIPSD\\_00132\]](#page-82-0) fail for a received Subscribe Eventgroup ACK entry, the entry shall be processed, but the sub-

• The Option Type is not known (i.e. not yet specified, or not supported by the

• The option is redundant (i.e. another option of the same type and same content

83 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

only the Options shall be ignored according to [\[PRS\\_SOMEIPSD\\_00529\]](#page-48-3).

• The option is not required (e.g. a provided eventgroup that uses only multicast does not require a unicast endpoint option in a received Subscribe Eventgroup

dIf the two Configuration Options have conflicting items (same name), all items shall

dCheck for a provided service instance which requires a secure connection if on reception of a subscribe the security association for the corresponding connection is already

Besides SOME/IP other communication protocols are used within the vehicle; e.g., for Network Management, Diagnostics, or Flash Updates. Such communication protocols

dFor Non-SOME/IP protocols (the application protocol itself doesn't use SOME/IP but it is published over SOME/IP SD) a special Service-ID shall be used and further infor-

• Instance-ID shall be used as described for SOME/IP services and eventgroups.

• The Configuration Option shall be added and shall contain exactly one entry with key "otherserv" and a configurable non-empty value that is determined by the

dSOME/IP services shall not use the otherserv-string in the Configuration Option.c

84 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

might need to communicate a service instance or have eventgroups as well.

be handled. There shall be no attempt been made to merge duplicate items.c

entry, though it is still allowed).

*Upstream requirements:* [RS\\_SOMEIPSD\\_00019](#page-13-4)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00019](#page-13-4)

<span id="page-83-0"></span>**5.1.5 Non-SOME/IP protocols with SOME/IP-SD**

*Upstream requirements:* [RS\\_SOMEIPSD\\_00004](#page-8-5)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00004](#page-8-5)

mation shall be added using the configuration option:

• Service-ID shall be set to 0xFFFE (reserved)

<span id="page-83-4"></span>**[PRS\_SOMEIPSD\_00844]**

<span id="page-83-3"></span>**[PRS\_SOMEIPSD\_00832]**

<span id="page-83-1"></span>**[PRS\_SOMEIPSD\_00437]**

system department.

<span id="page-83-2"></span>**[PRS\_SOMEIPSD\_00438]**

c

established.c

c

dFor Find Service/Offer Service/Request Service entries the otherserv-String shall be

85 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

<span id="page-84-0"></span>**[PRS\_SOMEIPSD\_00439]**

<span id="page-84-1"></span>**[PRS\_SOMEIPSD\_00440]**

d

*Upstream requirements:* [RS\\_SOMEIPSD\\_00004](#page-8-5)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00004](#page-8-5)

used when announcing non-SOME/IP service instances.c

Example for valid otherserv-string: "otherserv=internaldiag".

Example for an invalid otherserv-string: "otherserv". Example for an invalid otherserv-string: "otherserv=".c

**Figure 5.19: SOME/IP-SD Example PDU for Non-SOME/IP-SD**

86 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

Example:

<span id="page-86-0"></span>**5.1.6 Publish/Subscribe with SOME/IP and SOME/IP-SD**

events and fields.

<span id="page-86-1"></span>**[PRS\_SOMEIPSD\_00443]**

SD at run-time with a server.c

<span id="page-86-2"></span>**[PRS\_SOMEIPSD\_00446]**

<span id="page-86-3"></span>**[PRS\_SOMEIPSD\_00449]**

Note: In contrast to the SOME/IP request/response mechanism there may be cases in which a client requires a set of parameters from a server, but does not want to request that information each time it is required. These are called notifications and concern

*Upstream requirements:* [RS\\_SOMEIPSD\\_00013,](#page-11-1) [RS\\_SOMEIPSD\\_00014,](#page-11-3) [RS\\_SOMEIPSD\\_-](#page-12-0)

dAll clients needing events and/or notification events shall register using the SOME/IP-

The Notification Interaction sequence is as shown below.

Client Server

SOME/IP-SD: SubscribeEventgroup ()

SOME/IP-SD: SubscribeEventgroupAck ()

SOME/IP: Event() SOME/IP: Event()

SOME/IP: Event() SOME/IP: Event()

**Figure 5.20: Notification interaction**

*Upstream requirements:* [RS\\_SOMEIPSD\\_00013,](#page-11-1) [RS\\_SOMEIPSD\\_00014,](#page-11-3) [RS\\_SOMEIPSD\\_-](#page-12-0)

dWith the SOME/IP-SD entry Offer Service the server offers to push notifications to

dEach client shall respond to a SOME/IP-SD Offer Service entry from the server with a SOME/IP-SD Subscribe Eventgroup entry as long as the client is still interested in receiving the notifications/events of this eventgroup. If the client is able to reliably detect the reboot of the server using the SOME/IP-SD messages reboot flag, the client shall

87 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

[00015,](#page-12-0) [RS\\_SOMEIPSD\\_00016](#page-13-1)

clients; thus, it shall be used as trigger for Subscriptions.c

*Upstream requirements:* [RS\\_SOMEIPSD\\_00015](#page-12-0)

This feature is comparable but NOT identical to the MOST notification mechanism.

[00015,](#page-12-0) [RS\\_SOMEIPSD\\_00016](#page-13-1)

handle the reboot as if a StopOffer entry was received and proceed with the received

<span id="page-87-2"></span>**[PRS\_SOMEIPSD\_00862] Client based distinction between field notifiers and**

dThe distinction between field notifiers and pure events shall be taken based on the

Reasons for the client to explicitly request initial values for field notifiers (see

• The client has seen a link-down/link-up after the last Subscribe Eventgroup entry.

• The client has not received a Subscribe Eventgroup Ack after the last regular

dIf the client subscribes to two or more eventgroups including one or more identical events or field notifiers, the server shall not send duplicated events or field notifiers. This applies to the sending of regular events and regular field notifiers. This does not apply to the sending of initial values for field notifiers (see [\[PRS\\_SOMEIPSD\\_00571\]](#page-97-0)).c

entries after all actions upon a StopOffer have been finalized.c

[\[PRS\\_SOMEIPSD\\_00463\]](#page-93-1)) include but are not limited to:

• The client is currently not subscribed to the Eventgroup.

• The client has detected a Reboot of the Server of this Services

dPublish/Subscribe with link loss at client side is described as follows:

(b) Client: SubscribeEventgroup**[Session ID=x, Reboot=0]**

88 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

(d) Server: SubscribeEventgroupAck + Events()

*Upstream requirements:* [RS\\_SOMEIPSD\\_00015](#page-12-0)

**pure events**

configuration of the client.c

Subscribe Eventgroup

*Upstream requirements:* [RS\\_SOMEIPSD\\_00015](#page-12-0)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00015](#page-12-0)

(c) Server: updateRegistration()

(a) Server: OfferService()

2. **Link loss at client side**

(c) Client: linkUp()

(a) Client: linkDown()

(b) Client: deleteEntries()

1. **No prior registrations + Client subscribes**

<span id="page-87-1"></span>**[PRS\_SOMEIPSD\_00570]**

<span id="page-87-0"></span>**[PRS\_SOMEIPSD\_00450]**

3. **Client subscribes again, Client Reboot detected**

(d) Server SubscribeEventgroupAck + Events()

(b) Client: SubscribeEventgroup**[Session ID=1, Reboot=1]**

<span id="page-88-0"></span>**Figure 5.21: Publish/Subscribe with link loss at client (figure ignoring timings)**

89 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

(a) Server: OfferService()

c

(c) Server: updateRegistration()

Note: Description is also shown in Figure [5.21.](#page-88-0)

Note: The server sending Offer Service entries as implicit Publishes has to keep state of Subscribe Eventgroup messages for this eventgroup instance in order to know if

dA client shall deregister from a server by sending a SOME/IP-SD Subscribe Eventgroup message with TTL=0 (Stop Subscribe Eventgroup see

*Upstream requirements:* [RS\\_SOMEIPSD\\_00017,](#page-13-3) [RS\\_SOMEIPSD\\_00020](#page-13-5)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00015,](#page-12-0) [RS\\_SOMEIPSD\\_00017](#page-13-3)

(a) Server: OfferService() to Client 1 and Client 2

(d) Server: SubscribeEventgroupAck + Events() to Client 1

(c) Server: SubscribeEventgroupAck + Events() to Client 2

90 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

(b) Client 1: SubscribeEventgroup()

(a) Client 2: SubscribeEventgroup()

(a) Client 2: StopSubscribeEventgroup()

(b) Server: updateRegistration()

(b) Server: updateRegistration()

Note: Description is also shown in Figure [5.22.](#page-90-1)

3. **Client 2 stops subscription**

4. **Client 1 remains registered**

(c) Server: updateRegistration()

Publish/Subscribe Registration/Deregistration behavior is described as follows:

notifications/events have to be sent.

<span id="page-89-1"></span>**[PRS\_SOMEIPSD\_00452]**

[\[PRS\\_SOMEIPSD\\_00389\]](#page-58-3)).c

<span id="page-89-0"></span>**[PRS\_SOMEIPSD\_00453]**

1. **Client 1 subscribes**

2. **Client 2 subscribes**

d

c

SubscribeEventgroup()

SubscribeEventgroupAck + Events()

Event()

updateRegistration()

updateRegistration()

updateRegistration()

Event()

Client 1 Server Client 2

OfferService() OfferService()

Event() Event() Event() Event()

<span id="page-90-1"></span>**Figure 5.22: Publish/Subscribe Registration/Deregistration behavior (figure ignoring**

dThe SOME/IP-SD on the server shall delete the subscription, if a relevant SOME/IP

The error includes but is not limited to not being able to reach the communication

91 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

*Upstream requirements:* [RS\\_SOMEIPSD\\_00017,](#page-13-3) [RS\\_SOMEIPSD\\_00019](#page-13-4)

error occurs after sending an event or notification event.c

partner and errors of the TCP connection.

SubscribeEventgroup()

StopSubscribeEventgroup()

SubscribeEventgroupAck + Events()

 **sd SEQ-Registration-Deregistration**

**timings)**

<span id="page-90-0"></span>**[PRS\_SOMEIPSD\_00454]**

<span id="page-91-0"></span>**[PRS\_SOMEIPSD\_00457]**

d

c

*Upstream requirements:* [RS\\_SOMEIPSD\\_00013,](#page-11-1) [RS\\_SOMEIPSD\\_00015](#page-12-0)

Publish/Subscribe with link loss at server is described as follows:

(d) Server: SubscribeEventgroupAck + Events()

3. **Server offers again, Server Reboot detected by client**

(a) Server: OfferService()**[Session ID=1, Reboot=1]**

92 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

(d) Server SubscribeEventgroupAck + Events()

1. **No prior registrations + Client subscribes**

(b) Client: SubscribeEventgroup()

(c) Server: updateRegistration()

(b) Server: deleteRegistrations()

(b) Client: SubscribeEventgroup()

(c) Server: updateRegistration()

Note: Description is also shown in Figure [5.23](#page-92-2)

(a) Server: OfferService()

2. **Link loss at server side**

(c) Server: linkUp()

(a) Server: linkDown()

Server Client

OfferService()

SubscribeEventgroup()

SubscribeEventgroupAck + Events()

OfferService() [Session ID=1, Reboot=1] SubscribeEventgroup()

SubscribeEventgroupAck + Events()

<span id="page-92-2"></span>**Figure 5.23: Publish/Subscribe with link loss at server (figure ignoring timings)**

dThe client shall open a TCP connection to the server before sending the Subscribe Eventgroup entry if the Service is offered over TCP and the client requests an Event-

dA client which wants to subscribe to an eventgroup of a service which demands a security association shall start (if not already started) to establish the security and wait until the security association is established. The client shall send a SubscribeEventgroup entry for an eventgroup of this service after the security association is established.c

93 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

updateRegistration()

deleteRegistrations()

updateRegistration()

linkDown()

linkUp()

 **sd SEQ-LinkLossServ er**

No registration.

<span id="page-92-0"></span>**[PRS\_SOMEIPSD\_00461]**

<span id="page-92-1"></span>**[PRS\_SOMEIPSD\_00830]**

*Upstream requirements:* [RS\\_SOMEIPSD\\_00015](#page-12-0)

group over TCP according to the configuration.c

*Upstream requirements:* [RS\\_SOMEIPSD\\_00015](#page-12-0)

AUTOSAR FO R24-11

Reboot detected!

**Note:** For security associations which demand that only one participant is allowed to start establishing the security association (like TLS/DTLS), each ECU shall use different endpoints for server services and client service to ensure that the ECU is acting for each secured connection either as a client (which shall start establishing the security

dAfter a client has sent a Subscribe Eventgroup entry the server shall send a Subscribe

dThe client shall wait for the Subscribe Eventgroup Ack entry acknowledging a Subscribe Eventgroup entry. If this Subscribe Eventgroup Ack entry does not arrive before

• Send a Stop Subscribe Eventgroup entry and a Subscribe Eventgroup entry in the same SOME/IP-SD message the Subscribe Eventgroup entry would have

This behavior exists to cope with short durations of communication loss, so new Initial

dThe requirement [\[PRS\\_SOMEIPSD\\_00463\]](#page-93-1) shall not be applied to Offer Service entries that are a reaction to Find Service entries. This means that the Subscribe Eventgroup Ack entry of a Subscribe Eventgroup entry that was triggered by a unicast Offer Service entry is not monitored as well as upon a unicast Offer Service entry the Stop

If a client sends a Subscribe Eventgroup entry as a reaction to a unicast offer, and a multicast offer arrives immediately after that but before the the Subscribe Eventgroup Ack entry could be sent by the server and received, the client shall not complain (i.e.

This behavior exists to cope with short durations of communication loss. The receiver of a Stop Subscribe Eventgroup and Subscribe Eventgroup combination would send

94 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

the next Subscribe Eventgroup entry is sent, the client shall do the following:

Events are triggered to lower the effects of the loss of messages.

Subscribe Eventgroup entry/Subscribe Eventgroup entry is not sent.c

Stop Subscribe/Subscribe) about a not yet received acknowledgement.

association) or as a server.

<span id="page-93-0"></span>**[PRS\_SOMEIPSD\_00462]**

Eventgroup Ack entry.c

<span id="page-93-1"></span>**[PRS\_SOMEIPSD\_00463]**

been sent with

<span id="page-93-2"></span>**[PRS\_SOMEIPSD\_00577]**

c

**Note:**

**Rationale:**

**Note:**

*Upstream requirements:* [RS\\_SOMEIPSD\\_00015](#page-12-0)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00015](#page-12-0)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00015](#page-12-0)

out initial values for field notifiers to lower the effects of the loss of messages (see

dThe server shall send the first notifications/events (i.e. initial values) according to [\[PRS\\_SOMEIPSD\\_00120\]](#page-94-0) immediately after sending the Subscribe Eventgroup Ack.c

dThe server shall not send initial values of events (i.e., pure events and not fields) upon

dThe server shall send initial values of field notifiers (i.e., fields and not pure events)

<span id="page-94-4"></span>**[PRS\_SOMEIPSD\_00861] Server based distinction between field notifiers and**

dThe distinction between field notifiers and pure events shall be taken based on the

dIf a subscription was already valid and is updated by a Subscribe Eventgroup entry,

Note: [\[PRS\\_SOMEIPSD\\_00465\]](#page-94-3), [\[PRS\\_SOMEIPSD\\_00120\]](#page-94-0), and [\[PRS\\_SOMEIPSD\\_00861\]](#page-94-4) imply that even if a client explicitly requests the sending of initial values and thus the trigger on the server side according to [\[PRS\\_SOMEIPSD\\_00122\]](#page-95-0) is fullfilled, no initial values shall be sent by the server for members of the Eventgroup which (according to the server's own configuration) are

95 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

[\[PRS\\_SOMEIPSD\\_00122\]](#page-95-0)).

<span id="page-94-2"></span>**[PRS\_SOMEIPSD\_00464]**

<span id="page-94-3"></span>**[PRS\_SOMEIPSD\_00465]**

<span id="page-94-0"></span>**[PRS\_SOMEIPSD\_00120]**

configuration of the server.c

<span id="page-94-1"></span>**[PRS\_SOMEIPSD\_00121]**

no initial values shall be sent.c

pure events (and not fields).

upon subscriptions.c

**pure events**

subscriptions.c

*Upstream requirements:* [RS\\_SOMEIPSD\\_00015](#page-12-0)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00015](#page-12-0)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00015](#page-12-0)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00015](#page-12-0)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00015](#page-12-0)

dThe reception of a Stop Subscribe Eventgroup entry and a Subscribe Eventgroup entry in the same SOME/IP-SD message shall trigger the server to send initial values

dPublish/Subscribe States (server behavior for unicast eventgroups) are defined as

Initial entry points of Eventgroup\_PubSub (Unicast Eventgroup) are inside the

Transitions inside Eventgroup\_PubSub (Unicast Eventgroup) are defined as

*Upstream requirements:* [RS\\_SOMEIPSD\\_00015,](#page-12-0) [RS\\_SOMEIPSD\\_00016](#page-13-1)

• Eventgroup\_PubSub (Unicast Eventgroup)

• Eventgroup\_PubSub (Unicast Eventgroup)

FROM entry point Eventgroup\_PubSub (Unicast Eventgroup)

FROM entry point Eventgroup\_PubSub (Unicast Eventgroup)

96 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

<span id="page-95-0"></span>**[PRS\_SOMEIPSD\_00122]**

<span id="page-95-1"></span>**[PRS\_SOMEIPSD\_00466]**

**–** Service Down

∗ Not Subscribed

∗ Subscribed

**–** Service Up

**–** Service Up

of field notifiers.c

following states:

TO Service Down

WITH [Service==Down]

FROM Service Down

TO Service Up WITH ServiceUp

FROM Service Up TO Service Down WITH ServiceDown

TO Service UP

WITH [Service==Up]

follows:

follows:

*Upstream requirements:* [RS\\_SOMEIPSD\\_00015](#page-12-0)

WITH receive(SubscribeEventgroup) /enableEvents()

WITH receive(SubscribeEventgroup) /send(SubscribeEventgroupAck)

WITH receive(StopSubscribeEventgroup) /disableEvents()

WITH TTL\_expired [SubscriptionCounter==1] /disableEvents()

97 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

FROM entry point Service Up

send(SubscribeEventgroupAck)

TO Not Subscribed

TO Subscribed

FROM Subscribed TO Subscribed

FROM Subscribed TO Not Subscribed

FROM Subscribed TO Not Subscribed

c

FROM Not Subscribed

ServiceDown ServiceUp

receive(SubscribeEventgroup) /send(SubscribeEventgroupAck)

Note: Graphical information of the Publish/Subscribe States (server behavior for unicast eventgroups) is shown in Figure [5.24](#page-97-2)

**Eventgroup\_PubSub (Unicast Eventgroup)**

**Service Down**

**Serv ice Up** Initial **Not Subscribed Subscribed**

/enableEvents()

/disableEvents()

/disableEvents()

receive(SubscribeEventgroup)

send(SubscribeEventgroupAck)

receive(StopSubscribeEventgroup)

TTL\_expired [SubscriptionCounter==1]

• enableEvents = enableTxRoutingGroup • disableEvents = disableTxRoutingGroup

<span id="page-97-2"></span>**Figure 5.24: Publish/Subscribe State Diagram (server behavior for unicast eventgroups)**

dIf a client subscribes with different SOME/IP-SD messages to different eventgroups of the same Service Instance and all eventgroups include the same field, the server shall send out the initial values for this field notifier for every subscription separately.c

dIf a client subscribes with one SOME/IP-SD message to different eventgroups of the same Service Instance and all eventgroups include the same field, the Server may

This means the server can optimize by sending the initial values for the field notifier

98 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

choose to not send out the initial value for this field notifier more than once.c

AUTOSAR:

**stm Service Discovery Eventgroup Pub/Sub (Unicast)**

[Service==Down]

[Service==Up]

<span id="page-97-0"></span>**[PRS\_SOMEIPSD\_00571]**

<span id="page-97-1"></span>**[PRS\_SOMEIPSD\_00572]**

**Note:**

*Upstream requirements:* [RS\\_SOMEIPSD\\_00015](#page-12-0)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00015](#page-12-0)

only once, if supported by its architecture.

Initial

AUTOSAR FO R24-11

OfferService is implicit PublishEventgroup

<span id="page-98-0"></span>**[PRS\_SOMEIPSD\_00467]**

**–** Service Down

∗ Not Subscribed

∗ Subscribed

**–** Service Up

**–** Service Up

the following states:

TO Service Down

WITH [Service==Down]

FROM Service Down

TO Service Up WITH ServiceUp

FROM Service Up TO Service Down WITH ServiceDown

TO Service UP

TO Subscribed

WITH [Service==Up]

TO Not Subscribed

FROM Not Subscribed

FROM entry point Service Up

as follows:

follows:

*Upstream requirements:* [RS\\_SOMEIPSD\\_00015,](#page-12-0) [RS\\_SOMEIPSD\\_00016](#page-13-1)

• Eventgroup\_PubSub (Multicast Eventgroup)

• Eventgroup\_PubSub (Multicast Eventgroup)

dPublish/Subscribe States (server behavior for multicast eventgroups) are defined as

Initial entry points of Eventgroup\_PubSub (Multicast Eventgroup) are inside

Transitions inside Eventgroup\_PubSub (Multicast Eventgroup) are defined

FROM entry point Eventgroup\_PubSub (Multicast Eventgroup)

FROM entry point Eventgroup\_PubSub (Multicast Eventgroup)

99 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

WITH receive(SubscribeEventgroup) /enableEvents() Subscription-

WITH receive(SubscribeEventgroup) /SubscriptionCounter++

WITH receive(StopSubscribeEventgroup) [SubscriptionCounter==1]

WITH receive(StopSubscribeEventgroup) [SubscriptionCounter>1]

WITH TTL\_expired [SubscriptionCounter==1] /SubscriptionCounter-

WITH TTL\_expired [SubscriptionCounter>1] /SubscriptionCounter-

100 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

Counter++ send(SubscribeEventgroupAck)

/SubscriptionCounter- /disableEvents()

/send(SubscribeEventgroupAck)

FROM Subscribed TO Subscribed

FROM Subscribed TO Not Subscribed

FROM Subscribed TO Subscribed

FROM Subscribed TO Not Subscribed

disableEvents()

FROM Subscribed TO Subscribed

c

/SubscriptionCounter-

ServiceDown

ServiceUp

Note: Graphical information of the Publish/Subscribe States (server behavior for multicast eventgroups) is shown in Figure [5.25](#page-100-1)

**Ev entgroup\_PubSub (Multicast Ev entgroup)**

**Service Down**

**Service Up**

/enableEvents() SubscriptionCounter++ send(SubscribeEventgroupAck)

• enableEvents = enableTxRoutingGroup • disableEvents = disableTxRoutingGroup

<span id="page-100-1"></span>**Figure 5.25: Publish/Subscribe State Diagram (server behavior for multicast event-**

dPublish/Subscribe States (server behavior for adaptive unicast/multicast eventgroups)

101 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

• Eventgroup\_PubSub (Unicast-to-Multicast Eventgroup)

AUTOSAR:

*Upstream requirements:* [RS\\_SOMEIPSD\\_00015,](#page-12-0) [RS\\_SOMEIPSD\\_00016](#page-13-1)

/SubscriptionCounter--

/SubscriptionCounter- disableEvents()

**Not Subscribed Subscribed**

receive(SubscribeEventgroup) /SubscriptionCounter++ send(SubscribeEventgroupAck)

receive(SubscribeEventgroup)

receive(StopSubscribeEventgroup) [SubscriptionCounter>1]

receive(StopSubscribeEventgroup) [SubscriptionCounter==1]

/SubscriptionCounter--

/SubscriptionCounter- disableEvents()

TTL\_expired [SubscriptionCounter>1]

TTL\_expired [SubscriptionCounter==1]

**stm Service Discovery Eventgroup Pub/Sub (Multicast)**

[Service==Down]

[Service==Up]

Initial

Initial

**groups)**

<span id="page-100-0"></span>**[PRS\_SOMEIPSD\_00468]**

**–** Service Down

∗ Not Subscribed

**–** Service Up

are defined as follows:

AUTOSAR FO R24-11

OfferService is implicit PublishEventgroup

∗ Subscribed (Unicast)

group) are inside the following states:

**–** Service Up

group) are defined as follows:

group)

group)

TO Service UP

WITH [Service==Up]

TO Not Subscribed

FROM Not Subscribed TO Subscribed (Unicast)

FROM entry point Service Up

FROM Subscribed (Unicast) TO Subscribed (Unicast)

FROM Subscribed (Unicast)

TO Not Subscribed

TO Service Down

WITH [Service==Down]

FROM Service Down

TO Service Up WITH ServiceUp

FROM Service Up TO Service Down WITH ServiceDown

∗ Subscribed (Multicast)

Initial entry points of Eventgroup\_PubSub (Unicast-to-Multicast Event-

Transitions inside Eventgroup\_PubSub (Unicast-to-Multicast Event-

FROM entry point Eventgroup\_PubSub (Unicast-to-Multicast Event-

FROM entry point Eventgroup\_PubSub (Unicast-to-Multicast Event-

WITH receive(SubscribeEventgroup) [UnicastLimit>0] /enableEvents() SubscriptionCounter++ send(SubscrieEventgroupAck)

WITH receive(SubscribeEventgroup) [UnicastLimit>Subscription-Counter] /SubscriptionCounter++ send(SubscribeEventgroupAck)

WITH receive(StopSubscribeEventgroup) [SubscriptionCounter==1]

102 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

• Eventgroup\_PubSub (Unicast-to-Multicast Eventgroup)

/SubscriptionCounter- disableEvents()

/enableMulticastEvents() SubscriptionCounter++

/SubscriptionCounter- disableMulticastEvents()

WITH TTL\_expired [SubscriptionCounter==1] /SubscriptionCounter-

WITH receive(SubscribeEventgroup) [UnicasLimit==0]

WITH receive(StopSubscribeEventgroup) [SubscriptionCounter==1

WITH TTL\_expired [SubscriptionCounter==1 && UnicasLimit==0]

WITH receive(StopSubscribeEventgroup) [SubscriptionCounter>Uni-

WITH TTL\_expired [SubscriptionCounter>UnicastLimit+1]

WITH receive(StopSubscribeEventgroup) [SubscriptionCounter>1]

103 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

&& UnicasLimit==0] /SubscriptionCounter- disableMulticas-

WITH receive(SubscribeEventgroup) /SubscriptionCounter++

FROM Subscribed (Unicast)

TO Subscribed (Multicast)

send(SubscribeEventgroupAck)

FROM Subscribed (Multicast)

FROM Subscribed (Multicast)

FROM Subscribed (Multicast) TO Subscribed (Multicast)

FROM Subscribed (Multicast) TO Subscribed (Multicast)

FROM Subscribed (Multicast) TO Subscribed (Multicast)

/SubscriptionCounter-

FROM Subscribed (Unicast) TO Subscribed (Unicast)

castLimit+1] /SubscriptionCounter-

TO Not Subscribed

FROM Not Subscribed

TO Not Subscribed

TO Not Subscribed

tEvents()

disableEvents()

WITH TTL\_expired [SubscriptionCounter>1] /SubscriptionCounter-

WITH receive(SubscribeEventgroup) [SubscriptionCounter>=UnicastLimit] /SubscriptionCounter++ send(SubscribeEventgroupAck)

WITH receive(StopSubscribeEventgroup) [Subscrip-

WITH TTL\_expired [SubscriptionCounter==UnicasLimit+1] /switch-

104 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

tionCounter==UnicasLimit+1] /switchToUnicastEvents()

/SubscriptionCounter-

FROM Subscribed (Unicast) TO Subscribed (Unicast)

FROM Subscribed (Unicast) TO Subscribed (Multicast)

switchToMulticastEvents()

TO Subscribed (Unicast)

TO Subscribed (Unicast)

c

SubscriptionCounter-

FROM Subscribed (Multicast)

FROM Subscribed (Multicast)

ToUnicastEvents() SubscriptionCounter-

receive(SubscribeEventgroup) [UnicastLimit>SubscriptionCounter] /SubscriptionCounter++ send(SubscribeEventgroupAck)

> TTL\_expired [SubscriptionCounter>1] /SubscriptionCounter--

receive(SubscribeEventgroup) [SubscriptionCounter>=UnicastLimit] /SubscriptionCounter++ send(SubscribeEventgroupAck) switchToMulticastEvents()

receive(StopSubscribeEventgroup) [SubscriptionCounter>1] /SubscriptionCounter--

Note: Graphical information of the Publish/Subscribe States (server behavior for adaptive unicast/multicast eventgroups) is shown in Figure [5.26](#page-104-0)

**Ev entgroup\_PubSub (Unicast-to-Multicast Ev entgroup)**

ServiceDown

ServiceUp

TTL\_expired [SubscriptionCounter==1] /SubscriptionCounter- disableEvents()

receive(SubscribeEventgroup) [UnicastLimit==0] /enableMulticastEvents() SubscriptionCounter++ send(SubscribeEventgroupAck)

TTL\_expired

/SubscriptionCounter--

/SubscriptionCounter--

[SubscriptionCounter>UnicastLimit+1]

**Figure 5.26: Publish/Subscribe State Diagram (server behavior for adaptive unicast/mul-**

105 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

receive(SubscribeEventgroup) /SubscriptionCounter++

receive(StopSubscribeEventgroup) [SubscriptionCounter>UnicastLimit+1]

receive(StopSubscribeEventgroup) [SubscriptionCounter==1] /SubscriptionCounter- disableEvents()

receive(SubscribeEventgroup) [UnicastLimit>0] /enableEvents() SubscriptionCounter++ send(SubscribeEventgroupAck)

AUTOSAR:

TTL\_expired

• enableEvents = enableTxRoutingGroup • disableEvents = disableTxRoutingGroup

[SubscriptionCounter==UnicastLimit+1] /switchToUnicastEvents() SubscriptionCounter--

receive(StopSubscribeEventgroup) [SubscriptionCounter==UnicastLimit+1] /switchToUnicastEvents() SubscriptionCounter--

 **stm Serv ice Discov ery Ev entgroup Pub/Sub (Unicast to Multicast)**

**Not Subscribed**

[Service==Up]

**Subscribed (Multicast)**

receive(StopSubscribeEventgroup) [SubscriptionCounter==1 && UnicastLimit==0] /SubscriptionCounter- disableMulticastEvents()

<span id="page-104-0"></span>Receiving SubscribeEventgroup triggers sendInitialEvents

Initial

TTL\_expired

**ticast eventgroups)**

[SubscriptionCounter==1 && UnicastLimit==0] /SubscriptionCounter- disableMulticastEvents()

Initial **Serv ice Down**

[Service==Down]

AUTOSAR FO R24-11

**Subscribed (Unicast)**

<span id="page-105-2"></span>**[PRS\_SOMEIPSD\_00134] Unicast/Multicast switching for event and notification**

dFor events and notification events which are configured to be transmitted via UDP (see [\[PRS\\_SOMEIPSD\\_00802\]](#page-52-4)) SOME/IP-SD shall support automated switching from unicast to multicast communication if a configured threshold of the numbers of sub-

Limiting the switching between unicast and multicast to UDP is motivated by the follow-

• dynamically switching between TCP and UDP does not make sense from a semantic perspective since the choice for either TCP or UDP is motivated by re-

**–** transmission of data which is larger than the MTU (when neither SOME/IP-

dSOME/IP SD Protocol shall support implicit configuration of communication endpoints and registrations of subscribers. These shall be based on static configurations and not

Depending on the project the use case can exist to use services based on a static configuration where no Service Discovery takes place on the network at all. In such cases of implicit registrations, there are no find or subscribe messages exchanged but the services can be used out of the box. Such preconfigurations are not part of SOME/IP or SOME/IP SD. Hence, their configuration and implementation is project

106 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

*Upstream requirements:* [RS\\_SOMEIPSD\\_00025,](#page-14-0) [RS\\_SOMEIPSD\\_00016](#page-13-1)

• the use of TCP is limited to unicast communication

TP or IP fragmentation is used)

**–** reliability (no message loss, no out-of-order delivery)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00025,](#page-14-0) [RS\\_SOMEIPSD\\_00015](#page-12-0)

**event transmission via UDP**

scribers was reached.c

quirements for

<span id="page-105-0"></span>**[PRS\_SOMEIPSD\_00470]**

<span id="page-105-1"></span>**[PRS\_SOMEIPSD\_00472]**

• Subscribe Eventgroup

• Stop Subscribe Eventgroup

• Subscribe Eventgroup Ack

use any SD messages on the network.c

*Upstream requirements:* [RS\\_SOMEIPSD\\_00015](#page-12-0)

dThe following entries shall be transported by unicast only:

**Note:**

**Note:**

specific.

ing rationale:

If an entry of any of these types is received in a multicast SD message, this entry shall

dThe client shall retry to subscribe to a Eventgroup of a ServerService, if the SUB-SCRIBE\_RETRY\_MAX is configured greater than 0. The subscription to the Eventgroup shall be sent, if a SubscribeEventgroupAck/Nack entry of the requested Eventgroup was not received within a configurable timeout (SUBSCRIBE\_RETRY\_DELAY). The retry shall be done as long as the Eventgroup is requested and the configured

dServerService where the TTL of the received OfferService is set to 0xFFFFFF, could set SUBSCRIBE\_RETRY\_MAX to INF. In this case, the retry shall be done as long as the Eventgroup is requested and no SubscribeEventgroupAck/NAck entry of the

dThe automated switching from client service unicast/multicast endpoint to server mul-

• if MULTICAST\_THRESHOLD is configured to a value n with n=0, then automated switching between client service unicast/multicast endpoints and the server multicast endpoint is disabled. Only unicast/multicast communication to client service

• if MULTICAST\_THRESHOLD is configured to a value n with n=1, then automated switching between client service unicast/multicast endpoints and the server multicast endpoint is disabled. Only multicast communication to the server multicast

• if MULTICAST\_THRESHOLD is configured to a value n with n > 1 and the number of subscribed clients with different endpoint information is larger than the threshold or equal to the threshold, then server service shall use the server multicast

• if MULTICAST\_THRESHOLD is configured to a value n with n > 1 and the number of subscribed clients with different endpoint information is smaller than the threshold, then the server service shall transmit the events to the endpoints which

107 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

ticast endpoint has to consider configuration of MULTICAST\_THRESHOLD:

• Subscribe Eventgroup Nack

*Upstream requirements:* [RS\\_SOMEIPSD\\_00015](#page-12-0)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00015](#page-12-0)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00015](#page-12-0)

unicast/multicast endpoints is supported.

requested Eventgroup was received.c

retry count (SUBSCRIBE\_RETRY\_MAX) was not exceeded.c

<span id="page-106-0"></span>**[PRS\_SOMEIPSD\_00808]**

<span id="page-106-1"></span>**[PRS\_SOMEIPSD\_00809]**

<span id="page-106-2"></span>**[PRS\_SOMEIPSD\_00851]**

endpoint is supported.

endpoint to transmit the events.

be ignored.

c

were provided by the client services either as client unicast endpoint or as client

<span id="page-107-0"></span>**5.1.7 Reserved and special identifiers for SOME/IP and SOME/IP-SD.**

In this chapter an overview of reserved and special identifiers are shown.

0xFF40 - 0xFF5F Reserved for ECU Internal Communication (Tier-1 proprietary)

0xFFFF SOME/IP and SOME/IP-SD special service (Magic Cookie, SOME/IP-

108 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

<span id="page-107-1"></span>**[PRS\_SOMEIPSD\_00515] Reserved and Special Service-IDs**

0xFFFE Reserved for non-SOME/IP service instances.

<span id="page-107-2"></span>**[PRS\_SOMEIPSD\_00516] Reserved and Special Instance-IDs**

<span id="page-107-3"></span>**[PRS\_SOMEIPSD\_00517] Reserved and Special Method-IDs**

service multicast endpoint.

*Upstream requirements:* [RS\\_SOMEIPSD\\_00025](#page-14-0)

0xFF00 - 0xFF1F Reserved for Testing at OEM 0xFF20 - 0xFF3F Reserved for Testing at Tier-1

SD, ...).

*Upstream requirements:* [RS\\_SOMEIPSD\\_00025](#page-14-0)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00025](#page-14-0)

**Instance-ID Description** 0x0000 Reserved 0xFFFF All Instances

**Method-ID Description** 0x0000 Reserved 0x7FFF Reserved 0x8000 Reserved 0xFFFF Reserved

**Service-ID Description** 0x0000 Reserved

c

d

c

d

c

d

c

d

c

d

c

d

c

**ID**

**Method-ID/Event-**

<span id="page-108-2"></span>**[PRS\_SOMEIPSD\_00531] Reserved Eventgroup-IDs**

<span id="page-108-0"></span>**[PRS\_SOMEIPSD\_00519] Method-IDs of Service 0xFFFF**

**Description**

0x0000 SOME/IP Magic Cookie Messages 0x8000 SOME/IP Magic Cookie Messages 0x8100 SOME/IP-SD messages (events)

hostname Used to name a host or ECU.

otherserv Used for non-SOME/IP Services.

servicename Used to name a service.

instancename Used to name an instance of a service.

109 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

*Upstream requirements:* [RS\\_SOMEIPSD\\_00025](#page-14-0)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00025](#page-14-0)

<span id="page-108-1"></span>**[PRS\_SOMEIPSD\_00520] Reserved Names** *Upstream requirements:* [RS\\_SOMEIPSD\\_00025](#page-14-0)

**Name Description**

Eventgroup-ID Description 0x0000 Reserved 0xFFFF All Eventgroups

group is requested (0=no retry, INF= retry forever (as long as the Eventgroup is requested and no no Sub-

entries, if a Eventgroup is requested and no Sub-

ent endpoint information per Eventgroup that triggers the server to change the transmission of events to the server multicast endpoint. This multicast endpoint is configured by the server service and provided with the Sub-

• If configured to 0 only the client service unicast/-

• If configured to 1 the first client and all further subscribed clients will be served via the server multi-

• If configured to n up to n-1 clients with different endpoint information will be served via a client service unicast/multicast endpoint provided by the client within the SubscribeEventgroup. As soon as the number of subscribed clients with different endpoint information reaches n, then all subscribed clients are served via the server multicast

scribeEventgroupAck/Nack entry was received)).

scribeEventgroupAck/Nack entry was received.

multicast endpoint will be used.

<span id="page-109-0"></span>**6 Configuration Parameters**

**Name Description**

REPETITIONS\_BASE\_DELAY Duration of delay for repetitions.

The Following chapter summarizes all the configuration parameters that are used.

INITIAL\_DELAY\_MIN Minimum duration to delay randomly the transmission of a message. INITIAL\_DELAY\_MAX Maximum duration to delay randomly the transmission of a message.

REPETITIONS\_MAX Configuration for the maximum number of repetitions. REQUEST\_RESPONSE\_DELAY The Service Discovery shall delay answers using this configuration item.

SUBSCRIBE\_RETRY\_MAX Max count of retries for subscribe, as long as the Event-

SUBSCRIBE\_RETRY\_DELAY Duration of delay to send a consecutive subscribe

MULTICAST\_THRESHOLD Specifies the number of subscribed clients with differ-

scribeEventgroupAck:

cast endpoint.

endpoint.

**Table 6.1: Configuration Parameters**

110 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

CYCLIC\_OFFER\_DELAY Interval between cyclic offers in the main phase. SD\_PORT is a UDP Port for SD Messages (30490 as default). SD\_MULTICAST\_IP address which shall be used by the SD multicast mes-

sages.

<span id="page-110-0"></span>**7 Protocol Usage**

<span id="page-110-2"></span>**[PRS\_SOMEIPSD\_00496]**

• Find Service

• Offer Service

• Stop Offer Service

<span id="page-110-3"></span>**[PRS\_SOMEIPSD\_00497]**

• IPv4 Endpoint Option

• IPv4 Multicast Option

• Configuration Option

• Subscribe Eventgroup

• Stop Subscribe Eventgroup

• Subscribe Eventgroup Ack

• Subscribe Eventgroup Nack

cases.

c

c

feature set.

<span id="page-110-1"></span>**7.1 Mandatory Feature Set and Basic Behavior**

[SOMEIPSD\\_00007](#page-10-3)

*Upstream requirements:* [RS\\_SOMEIPSD\\_00025,](#page-14-0) [RS\\_SOMEIPSD\\_00007](#page-10-3)

• IPv4 SD Endpoint Option (receiving at least)

dThe following option types shall be implemented, when IPv4 is required:

111 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

dThe following entry types shall be implemented:

In this section the mandatory feature set of the Service Discovery and the relevant configuration constraints are discussed. This allow for bare minimum implementations without optional or informational features that might not be required for current use

The following information is defined as compliance check list(s). If a feature is not implemented, the implementation is considered not to comply to SOME/IP-SDs basic

*Upstream requirements:* [RS\\_SOMEIPSD\\_00008,](#page-10-2) [RS\\_SOMEIPSD\\_00013,](#page-11-1) [RS\\_SOMEIPSD\\_-](#page-11-3)

[00014,](#page-11-3) [RS\\_SOMEIPSD\\_00015,](#page-12-0) [RS\\_SOMEIPSD\\_00017,](#page-13-3) [RS\\_-](#page-10-3)

<span id="page-111-0"></span>**[PRS\_SOMEIPSD\_00498]**

• IPv6 Endpoint Option

• IPv6 Multicast Option

• Configuration Option

<span id="page-111-1"></span>**[PRS\_SOMEIPSD\_00500]**

using Unicast.

Nack using unicast.

<span id="page-111-2"></span>**[PRS\_SOMEIPSD\_00501]**

ing events based on Multicast.

c

c

*Upstream requirements:* [RS\\_SOMEIPSD\\_00025,](#page-14-0) [RS\\_SOMEIPSD\\_00007](#page-10-3)

• IPv6 SD Endpoint Option (receiving at least)

dThe following option types shall be implemented, if IPv6 is required:

*Upstream requirements:* [RS\\_SOMEIPSD\\_00013,](#page-11-1) [RS\\_SOMEIPSD\\_00008,](#page-10-2) [RS\\_SOMEIPSD\\_-](#page-11-3)

• The Server shall offer services including the Initial Wait Phase, the Repetition

• The Server shall offer services using Multicast (Repetition Phase and Main

• The Server shall answer a Find Service in the Main Phase with an Offer Service

• The Server shall receive a Subscribe Eventgroup as well as a Stop Subscribe

• The Server shall send a Subscribe Eventgroup Ack and Subscribe Eventgroup

• The Server shall support controlling the sending (i.e. fan out) of SOME/IP event messages based on the subscriptions of SOME/IP-SD. This might include send-

*Upstream requirements:* [RS\\_SOMEIPSD\\_00008,](#page-10-2) [RS\\_SOMEIPSD\\_00015,](#page-12-0) [RS\\_SOMEIPSD\\_-](#page-14-0)

112 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

[SOMEIPSD\\_00025,](#page-14-0) [RS\\_SOMEIPSD\\_00007](#page-10-3)

dThe following behaviors/reactions shall be implemented on the Server side:

Phase) on the multicast address defined by SD\_MULTICAST\_IP.

• The Server shall send a Stop Offer Service when shutting down.

• The Server shall support the triggering of SOME/IP Initial Events.

[00025,](#page-14-0) [RS\\_SOMEIPSD\\_00007](#page-10-3)

dThe following behaviors/reactions shall be implemented on the Client side:

Eventgroup and react according to this specification.

Phase, and the Main Phase depending on the configuration.

[00014,](#page-11-3) [RS\\_SOMEIPSD\\_00015,](#page-12-0) [RS\\_SOMEIPSD\\_00017,](#page-13-3) [RS\\_-](#page-14-0)

• The Client shall find services using a Find Service entry and Multicast (on the multicast address defined by SD\_MULTICAST\_IP) only in the repetition phase.

• The Client shall react to the Servers Offer Service with a unicast SD message that includes all Subscribe Eventgroups of the offered Service Instances that the

• The Client shall interpret and react to the Subscribe Eventgroup Ack and Sub-

*Upstream requirements:* [RS\\_SOMEIPSD\\_00025,](#page-14-0) [RS\\_SOMEIPSD\\_00020,](#page-13-5) [RS\\_SOMEIPSD\\_-](#page-13-6)

dThe following behavior and configuration constraints shall be supported by the Client:

• The Client shall be able handle Eventgroups if only the TTL of the SD Timings is specified. This means that of all the timings for the Initial Wait Phase, the Repetition Phase, and the Main Phase only TTL is configured. This means the

• The Client shall answer to an Offer Service with a Subscribe Eventgroup even without configuration of the Request-Response-Delay, meaning it should not wait

dThe Client and Server shall implement the Reboot Detection as specified in this doc-

• Keeping a Session ID counter only used for sending Multicast SD messages.

• Understanding Session ID and Reboot Flag according to this specification.

• Detecting reboot based on this specification and reaction accordingly.

• Keeping Session ID counters for every Unicast relation for sending Unicast SD

• Keeping a Multicast Session ID counter per ECU that exchanges Multicast SD

• Keeping a Unicast Session ID counter per ECU that exchanges Unicast SD mes-

113 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

• Setting Session ID and Reboot Flag according to this specification.

• The Client shall stop finding a service if the regular Offer Service arrives.

scribe Eventgroup Nack as specified in this document.

[00024,](#page-13-6) [RS\\_SOMEIPSD\\_00007](#page-10-3)

client shall only react on the Offer Service by the Server.

*Upstream requirements:* [RS\\_SOMEIPSD\\_00018,](#page-13-7) [RS\\_SOMEIPSD\\_00007](#page-10-3)

ument and react accordingly. This includes but is not limited to:

clients currently requires.

but answer instantaneously.

<span id="page-112-1"></span>**[PRS\_SOMEIPSD\_00503]**

messages.

messages with this ECU.

sages with this ECU.

<span id="page-112-0"></span>**[PRS\_SOMEIPSD\_00502]**

c

c

• Correctly interpreting the IPv4 and IPv6 SD Endpoint Options in regard to Reboot

*Upstream requirements:* [RS\\_SOMEIPSD\\_00025,](#page-14-0) [RS\\_SOMEIPSD\\_00013,](#page-11-1) [RS\\_SOMEIPSD\\_-](#page-12-0)

dThe Client and Server shall implement the "Endpoint Handling for Service and

• Adding 1 Endpoint Option UDP to Subscribe Eventgroup if events over UDP are

• Adding 1 Endpoint Option TCP to Subscribe Eventgroup if events over TCP are

• Adding 1 Multicast Option UDP to Subscribe Eventgroup Ack if multicast events

• Understanding and acting according to the Endpoint and Multicast Options trans-

• Overwriting preconfigured values (e.g. IP Addresses and Ports) with the informa-

• Interpreting incoming IPv4 and IPv6 Endpoint Options as SD endpoints instead

*Upstream requirements:* [RS\\_SOMEIPSD\\_00025,](#page-14-0) [RS\\_SOMEIPSD\\_00013,](#page-11-1) [RS\\_SOMEIPSD\\_-](#page-12-0)

dThe Client and Server shall implement the explicit requesting of initial values for field

In order to support migrations scenarios ECUs shall support serving as well as using

114 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

[00015,](#page-12-0) [RS\\_SOMEIPSD\\_00007](#page-10-3)

[00015,](#page-12-0) [RS\\_SOMEIPSD\\_00007](#page-10-3)

• Adding 1 Endpoint Option UDP to an Offer Service if UDP is needed.

• Adding 1 Endpoint Option TCP to an Offer Service if TCP is needed.

Detection.

required.

required.

are required.

<span id="page-113-3"></span>**[PRS\_SOMEIPSD\_00821]**

ported as described above.

<span id="page-113-0"></span>**7.2 Migration and Compatibility**

tion of these Endpoint and Multicast Options.

of the Address and Port number in the outer layers.

<span id="page-113-1"></span>**7.2.1 Supporting multiple versions of the same service.**

different incompatible versions of the same service.

<span id="page-113-2"></span>**[PRS\_SOMEIPSD\_00504]**

Events". This includes but is not limited to:

c

c

notifiers.c

*Upstream requirements:* [RS\\_SOMEIPSD\\_00025,](#page-14-0) [RS\\_SOMEIPSD\\_00008,](#page-10-2) [RS\\_SOMEIPSD\\_-](#page-11-1)

dIn order to support a Service with more than one version the following is required:

• The client shall subscribe to events of the service version it needs.

shall use the Major Version as 0xFF (all versions).

[00013,](#page-11-1) [RS\\_SOMEIPSD\\_00015,](#page-12-0) [RS\\_SOMEIPSD\\_00005](#page-8-6)

• The server shall offer the service instance of this service once per major version.

• The client shall find the service instances once per supported major version or

• All SOME/IP-SD entries shall use the same Service-IDs and Instance-IDs but

• The server has to demultiplex messages based on the socket they arrive, Message-ID, Major Versions and relay it based on these conditions internally to

*Upstream requirements:* [RS\\_SOMEIPSD\\_00025,](#page-14-0) [RS\\_SOMEIPSD\\_00008,](#page-10-2) [RS\\_SOMEIPSD\\_-](#page-11-1)

dIn one VLAN there shall be at most one service instance with the same Service ID,

Note: Offering more than one Service Instance with the same Major Version but differ-

115 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

Major Version, and Instance ID. This applies to the servers and to the clients.c

[00013,](#page-11-1) [RS\\_SOMEIPSD\\_00015,](#page-12-0) [RS\\_SOMEIPSD\\_00005](#page-8-6)

<span id="page-114-0"></span>**[PRS\_SOMEIPSD\_00512]**

different Major Versions.

ent Minor Versions is not supported.

the correct receiver.

<span id="page-114-1"></span>**[PRS\_SOMEIPSD\_00806]**

c

<span id="page-115-0"></span>**8 References**

AUTOSAR\_FO\_TR\_Glossary

<span id="page-115-3"></span>[3] DNS-Based Service Discovery

<https://www.rfc-editor.org/rfc/rfc1035>

<https://www.rfc-editor.org/rfc/rfc6763>

<https://www.rfc-editor.org/rfc/rfc2782>

<span id="page-115-2"></span>[2] DOMAIN NAMES - IMPLEMENTATION AND SPECIFICATION

<span id="page-115-4"></span>[4] A DNS RR for specifying the location of services (DNS SRV)

116 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

<span id="page-115-1"></span>[1] Glossary

<span id="page-116-0"></span>**A Change history of AUTOSAR traceable items**

links in the document.

**11 and R24-11**

**Number Heading**

**Number Heading**

[\[PRS\\_SOMEIPSD\\_-](#page-94-4)

[\[PRS\\_SOMEIPSD\\_-](#page-87-2)

[\[PRS\\_SOMEIPSD\\_-](#page-94-0)

[\[PRS\\_SOMEIPSD\\_-](#page-95-0)

[\[PRS\\_SOMEIPSD\\_-](#page-73-0)

[\[PRS\\_SOMEIPSD\\_-](#page-94-2)

[\[PRS\\_SOMEIPSD\\_-](#page-94-3)

[\[PRS\\_SOMEIPSD\\_-](#page-105-1)

[\[PRS\\_SOMEIPSD\\_-](#page-53-3)

[\[PRS\\_SOMEIPSD\\_-](#page-111-1)

[\[PRS\\_SOMEIPSD\\_-](#page-87-1)

[00861\]](#page-94-4)

[00862\]](#page-87-2)

[00120\]](#page-94-0)

[00122\]](#page-95-0)

[00435\]](#page-73-0)

[00464\]](#page-94-2)

[00465\]](#page-94-3)

[00472\]](#page-105-1)

[00487\]](#page-53-3)

[00500\]](#page-111-1)

[00570\]](#page-87-1)

<span id="page-116-2"></span>**A.1.1 Added Specification Items in R24-11**

<span id="page-116-3"></span>**A.1.2 Changed Specification Items in R24-11**

Please note that the lists in this chapter also include traceable items that have been removed from the specification in a later version. These items do not appear as hyper-

<span id="page-116-1"></span>**A.1 Specification Item Changes between AUTOSAR Release R23-**

Server based distinction between field notifiers and pure events

Client based distinction between field notifiers and pure events

**Table A.1: Added Specification Items in R24-11**

5

117 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

4

**Table A.2: Changed Specification Items in R24-11**

**Table A.3: Deleted Specification Items in R24-11**

<span id="page-117-1"></span>**A.2 Traceable item history of this document according to**

[\[PRS\\_SOMEIPSD\\_00853\]](#page-22-1) [\[PRS\\_SOMEIPSD\\_00854\]](#page-43-4) [\[PRS\\_SOMEIPSD\\_00855\]](#page-45-2) [\[PRS\\_SOMEIPSD\\_00856\]](#page-43-5) [\[PRS\\_SOMEIPSD\\_00857\]](#page-44-4) [\[PRS\\_SOMEIPSD\\_00859\]](#page-46-5)

118 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol

Allowed Option Types for Entry Types

**Number Heading**

[\[PRS\\_SOMEIPSD\\_-](#page-51-1)

[\[PRS\\_SOMEIPSD\\_-](#page-61-2)

[\[PRS\\_SOMEIPSD\\_-](#page-114-1)

[\[PRS\\_SOMEIPSD\\_-](#page-92-1)

[\[PRS\\_SOMEIPSD\\_-](#page-28-1)

[\[PRS\\_SOMEIPSD\\_-](#page-29-5)

[PRS\_SOMEIPSD\_-

[PRS\_SOMEIPSD\_-

[PRS\_SOMEIPSD\_-

[PRS\_SOMEIPSD\_-

[PRS\_SOMEIPSD\_-

[PRS\_SOMEIPSD\_-

[\[PRS\\_SOMEIPSD\\_00860\]](#page-47-2)

<span id="page-117-0"></span>**A.1.3 Deleted Specification Items in R24-11**

**AUTOSAR Release R23-11**

<span id="page-117-2"></span>**A.2.1 Added Specification Items in R23-11**

**Number Heading**

[00583\]](#page-51-1)

[00800\]](#page-61-2)

[00806\]](#page-114-1)

[00830\]](#page-92-1)

[00833\]](#page-28-1)

[00834\]](#page-29-5)

00123]

00156]

00703]

00704]

00811]

00831]

<span id="page-118-0"></span>**A.2.2 Changed Specification Items in R23-11**

<span id="page-118-1"></span>**A.2.3 Deleted Specification Items in R23-11**

[PRS\_SOMEIPSD\_00838]

[\[PRS\\_SOMEIPSD\\_00126\]](#page-80-1) [\[PRS\\_SOMEIPSD\\_00127\]](#page-80-2) [\[PRS\\_SOMEIPSD\\_00128\]](#page-80-3) [\[PRS\\_SOMEIPSD\\_00129\]](#page-80-4) [\[PRS\\_SOMEIPSD\\_00356\]](#page-49-1) [\[PRS\\_SOMEIPSD\\_00449\]](#page-86-3) [\[PRS\\_SOMEIPSD\\_00457\]](#page-91-0) [\[PRS\\_SOMEIPSD\\_00547\]](#page-43-0) [\[PRS\\_SOMEIPSD\\_00549\]](#page-44-0) [\[PRS\\_SOMEIPSD\\_00556\]](#page-46-1) [\[PRS\\_SOMEIPSD\\_00583\]](#page-51-1) [\[PRS\\_SOMEIPSD\\_00842\]](#page-61-1)

119 of 119 Document ID 802: AUTOSAR\_FO\_PRS\_SOMEIPServiceDiscoveryProtocol