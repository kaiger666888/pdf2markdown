• Contradicting requirements improved

**–** Startup Behavior (random

**–** Service Versioning in VLAN **–** Load Balancing option behavior

• Contradicting requirements improved

• Changed Document Status from

• Clarify load balancing option usage • Contradicting requirements improved • Redundant requirements removed

**–** Re-boot Detection • Introduce retry max counter for subscription of Eventgroup

• Editorial changes

value)

• Editorial changes

• Editorial changes

• No content changes

• minor changes

1 of 92 Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

Final to published

• Clarify:

Protocol Specification

**Document Title** SOME/IP Service Discovery

**Document Change History**

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of AUTOSAR Standard** Foundation

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Part of Standard Release** R20-11

2020-11-30 R20-11

2019-11-28 R19-11

2019-03-29 1.5.1

2018-10-31 1.5.0

2018-03-29 1.4.0

2017-12-08 1.3.0

**Document Identification No** 802

• Configuration Parameters SD\_PORT and SD\_MULTICAST\_IP are added

• Rules relating to Options are

• Editorial changes

and defined

reordered

Initial Release

2 of 92 Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

2017-10-27 1.2.0

2017-03-31 1.1.0

2016-11-30 1.0.0

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 92 Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and overview](#page-5-0) 6

[2 Protocol Requirements](#page-7-0) 8

[3 Acronyms and Abbreviations](#page-15-0) 16

[4 Protocol specification](#page-17-0) 18

[4.1 SOME/IP Service Discovery \(SOME/IP-SD\)](#page-17-1) . . . . . . . . . . . . . . . 18 [4.1.1 General](#page-17-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [4.1.1.1 Terms and Definitions](#page-17-3) . . . . . . . . . . . . . . . . . 18 [4.1.2 SOME/IP-SD Message Format](#page-17-4) . . . . . . . . . . . . . . . . . 18 [4.1.2.1 General Requirements](#page-17-5) . . . . . . . . . . . . . . . . . 18 [4.1.2.2 SOME/IP-SD Header](#page-20-0) . . . . . . . . . . . . . . . . . . 21 [4.1.2.3 Entry Format](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . 24 [4.1.2.4 Options Format](#page-27-0) . . . . . . . . . . . . . . . . . . . . . 28 [4.1.2.5 Service Entries](#page-38-0) . . . . . . . . . . . . . . . . . . . . . 39 [4.1.2.6 Endpoint Handling for Services and Events](#page-41-0) . . . . . 42 [4.1.3 Service Discovery Messages](#page-43-0) . . . . . . . . . . . . . . . . . . 44 [4.1.3.1 Eventgroup Entry](#page-44-0) . . . . . . . . . . . . . . . . . . . . 45 [4.1.4 Service Discovery Communication Behavior](#page-47-0) . . . . . . . . . 48 [4.1.4.1 Startup Behavior](#page-47-1) . . . . . . . . . . . . . . . . . . . . 48 [4.1.4.2 Server Answer Behavior](#page-49-0) . . . . . . . . . . . . . . . . 50 [4.1.4.3 Shutdown Behavior](#page-50-0) . . . . . . . . . . . . . . . . . . . 51 [4.1.4.4 State Machines](#page-51-0) . . . . . . . . . . . . . . . . . . . . . 52 [4.1.4.5 SOME/IP-SD Mechanisms and Errors](#page-59-0) . . . . . . . . 60 [4.1.4.6 Error Handling](#page-61-0) . . . . . . . . . . . . . . . . . . . . . 62 [4.1.5 Announcing non-SOME/IP protocols with SOME/IP-SD](#page-63-0) . . . 64 [4.1.6 Publish/Subscribe with SOME/IP and SOME/IP-SD](#page-66-0) . . . . . 67

[4.1.7 Reserved and special identifiers for SOME/IP and SOME/IP-](#page-82-0)

[5 Configuration Parameters](#page-85-0) 86

[6 Protocol Usage](#page-86-0) 87

4 of 92 Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

[6.1 Security Considerations for SOME/IP-SD Options](#page-86-1) . . . . . . . . . . . . 87 [6.2 Mandatory Feature Set and Basic Behavior](#page-86-2) . . . . . . . . . . . . . . . 87 [6.3 Migration and Compatibility](#page-89-0) . . . . . . . . . . . . . . . . . . . . . . . . 90 [6.3.1 Supporting multiple versions of the same service.](#page-89-1) . . . . . . 90

[SD.](#page-82-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 83

[2.1 Requirements Traceability](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . 8

[1.1 Protocol purpose and objectives](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . 6 [1.2 Applicability of the protocol](#page-5-2) . . . . . . . . . . . . . . . . . . . . . . . . . 6 [1.2.1 Constraints and assumptions](#page-5-3) . . . . . . . . . . . . . . . . . . 6 [1.3 Dependencies](#page-5-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6 [1.3.1 Dependencies to other protocol layers](#page-5-5) . . . . . . . . . . . . . 6

**Table of Contents**

[7 References](#page-91-0) 92

5 of 92 Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

This protocol specification specifies the format, message sequences and semantics of

The main tasks of the Service Discovery Protocol are communicating the availability of functional entities called services in the in-vehicle communication as well as controlling the send behavior of event messages. This allows sending only event messages to receivers requiring them (Publish/Subscribe). The solution described here is also known as SOME/IP-SD (Scalable service-Oriented MiddlewarE over IP - Service Discovery).

SOME/IP SD can be used for service discovery in automotive vehicle networks.

SOME/IP-SD depends on SOME/IP. SOME/IP itself supports both TCP and UDP communications but SOME/IP SD is constraint to use SOME/IP only over UDP (See

6 of 92 Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

Currently SOME/IP-SD supports only IP based communication.

<span id="page-5-0"></span>**1 Introduction and overview**

<span id="page-5-1"></span>**1.1 Protocol purpose and objectives**

• Detect if service instances are running.

<span id="page-5-2"></span>**1.2 Applicability of the protocol**

<span id="page-5-3"></span>**1.2.1 Constraints and assumptions**

<span id="page-5-5"></span>**1.3.1 Dependencies to other protocol layers**

<span id="page-5-4"></span>**1.3 Dependencies**

[\[PRS\\_SOMEIPSD\\_00220\]](#page-17-6)).

• Implement the Publish/Subscribe handling.

SOME/IP-SD is used to

• Locate service instances.

the Protocol SOME/IP Service Discovery (SOME/IP-SD).

**Figure 1.1: SOME/IP-SD Dependencies to other protocol layers**

7 of 92 Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

<span id="page-7-0"></span>**2 Protocol Requirements**

<span id="page-7-1"></span>**2.1 Requirements Traceability**

**Feature Description Satisfied by**

shall be used on top of SOME/IP

shall support unicast messages

shall support multicast messages

shall support SOME/IP and non-SOME/

8 of 92 Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

<span id="page-7-3"></span>**[RS\_SOMEIPSD\_00001]** SOME/IP Service Discovery Protocol

Protocol

<span id="page-7-4"></span>**[RS\_SOMEIPSD\_00002]** SOME/IP Service Discovery Protocol

<span id="page-7-2"></span>**[RS\_SOMEIPSD\_00003]** SOME/IP Service Discovery Protocol

<span id="page-7-5"></span>**[RS\_SOMEIPSD\_00004]** SOME/IP Service Discovery Protocol

IP services

AUTOSAR FO R20-11

[\[PRS\\_SOMEIPSD\\_00151\]](#page-18-0) [\[PRS\\_SOMEIPSD\\_00152\]](#page-18-1) [\[PRS\\_SOMEIPSD\\_00153\]](#page-19-0) [\[PRS\\_SOMEIPSD\\_00154\]](#page-19-1) [\[PRS\\_SOMEIPSD\\_00155\]](#page-19-2) [\[PRS\\_SOMEIPSD\\_00156\]](#page-19-3) [\[PRS\\_SOMEIPSD\\_00157\]](#page-19-4) [\[PRS\\_SOMEIPSD\\_00158\]](#page-19-5) [\[PRS\\_SOMEIPSD\\_00159\]](#page-19-6) [\[PRS\\_SOMEIPSD\\_00160\]](#page-19-7) [\[PRS\\_SOMEIPSD\\_00161\]](#page-19-8) [\[PRS\\_SOMEIPSD\\_00162\]](#page-19-9) [\[PRS\\_SOMEIPSD\\_00163\]](#page-19-10) [\[PRS\\_SOMEIPSD\\_00164\]](#page-19-11) [\[PRS\\_SOMEIPSD\\_00250\]](#page-18-2) [\[PRS\\_SOMEIPSD\\_00251\]](#page-17-7) [\[PRS\\_SOMEIPSD\\_00252\]](#page-20-1) [\[PRS\\_SOMEIPSD\\_00600\]](#page-43-1)

[\[PRS\\_SOMEIPSD\\_00256\]](#page-21-0) [\[PRS\\_SOMEIPSD\\_00259\]](#page-22-0) [\[PRS\\_SOMEIPSD\\_00540\]](#page-22-1) [\[PRS\\_SOMEIPSD\\_00601\]](#page-43-2) [\[PRS\\_SOMEIPSD\\_00602\]](#page-43-3) [\[PRS\\_SOMEIPSD\\_00631\]](#page-21-1) [\[PRS\\_SOMEIPSD\\_00700\]](#page-22-2) [\[PRS\\_SOMEIPSD\\_00701\]](#page-22-3) [\[PRS\\_SOMEIPSD\\_00702\]](#page-23-1)

[\[PRS\\_SOMEIPSD\\_00238\]](#page-17-8) [\[PRS\\_SOMEIPSD\\_00239\]](#page-17-9) [\[PRS\\_SOMEIPSD\\_00256\]](#page-21-0) [\[PRS\\_SOMEIPSD\\_00323\]](#page-33-0) [\[PRS\\_SOMEIPSD\\_00324\]](#page-33-1) [\[PRS\\_SOMEIPSD\\_00325\]](#page-33-2) [\[PRS\\_SOMEIPSD\\_00326\]](#page-33-3) [\[PRS\\_SOMEIPSD\\_00329\]](#page-34-0) [\[PRS\\_SOMEIPSD\\_00331\]](#page-34-1) [\[PRS\\_SOMEIPSD\\_00332\]](#page-34-2) [\[PRS\\_SOMEIPSD\\_00333\]](#page-34-3) [\[PRS\\_SOMEIPSD\\_00336\]](#page-35-0) [\[PRS\\_SOMEIPSD\\_00545\]](#page-35-1) [\[PRS\\_SOMEIPSD\\_00601\]](#page-43-2) [\[PRS\\_SOMEIPSD\\_00603\]](#page-43-4) [\[PRS\\_SOMEIPSD\\_00631\]](#page-21-1)

[\[PRS\\_SOMEIPSD\\_00437\]](#page-64-0) [\[PRS\\_SOMEIPSD\\_00438\]](#page-64-1) [\[PRS\\_SOMEIPSD\\_00439\]](#page-64-2) [\[PRS\\_SOMEIPSD\\_00440\]](#page-64-3)

<span id="page-8-1"></span>**[RS\_SOMEIPSD\_00005]** SOME/IP Service Discovery Protocol

<span id="page-8-0"></span>**[RS\_SOMEIPSD\_00006]** SOME/IP Service Discovery Protocol

same service

Discovery message

shall support different versions of the

shall define the format of the Service

9 of 92 Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

AUTOSAR FO R20-11

[\[PRS\\_SOMEIPSD\\_00512\]](#page-89-2) [\[PRS\\_SOMEIPSD\\_00806\]](#page-90-0)

[\[PRS\\_SOMEIPSD\\_00253\]](#page-21-2) [\[PRS\\_SOMEIPSD\\_00254\]](#page-21-3) [\[PRS\\_SOMEIPSD\\_00255\]](#page-21-4) [\[PRS\\_SOMEIPSD\\_00258\]](#page-22-4) [\[PRS\\_SOMEIPSD\\_00261\]](#page-23-2) [\[PRS\\_SOMEIPSD\\_00262\]](#page-23-3) [\[PRS\\_SOMEIPSD\\_00263\]](#page-23-4) [\[PRS\\_SOMEIPSD\\_00264\]](#page-23-5) [\[PRS\\_SOMEIPSD\\_00265\]](#page-23-6) [\[PRS\\_SOMEIPSD\\_00266\]](#page-23-7) [\[PRS\\_SOMEIPSD\\_00267\]](#page-23-8) [\[PRS\\_SOMEIPSD\\_00268\]](#page-23-9) [\[PRS\\_SOMEIPSD\\_00269\]](#page-24-0) [\[PRS\\_SOMEIPSD\\_00270\]](#page-25-0) [\[PRS\\_SOMEIPSD\\_00273\]](#page-27-1) [\[PRS\\_SOMEIPSD\\_00274\]](#page-27-2) [\[PRS\\_SOMEIPSD\\_00275\]](#page-27-3) [\[PRS\\_SOMEIPSD\\_00276\]](#page-27-4) [\[PRS\\_SOMEIPSD\\_00277\]](#page-27-5) [\[PRS\\_SOMEIPSD\\_00278\]](#page-28-0) [\[PRS\\_SOMEIPSD\\_00279\]](#page-28-1) [\[PRS\\_SOMEIPSD\\_00280\]](#page-28-2) [\[PRS\\_SOMEIPSD\\_00281\]](#page-28-3) [\[PRS\\_SOMEIPSD\\_00282\]](#page-28-4) [\[PRS\\_SOMEIPSD\\_00283\]](#page-28-5) [\[PRS\\_SOMEIPSD\\_00284\]](#page-28-6) [\[PRS\\_SOMEIPSD\\_00285\]](#page-28-7) [\[PRS\\_SOMEIPSD\\_00286\]](#page-28-8) [\[PRS\\_SOMEIPSD\\_00287\]](#page-28-9) [\[PRS\\_SOMEIPSD\\_00289\]](#page-28-10) [\[PRS\\_SOMEIPSD\\_00305\]](#page-30-0) [\[PRS\\_SOMEIPSD\\_00306\]](#page-31-0) [\[PRS\\_SOMEIPSD\\_00307\]](#page-31-1) [\[PRS\\_SOMEIPSD\\_00310\]](#page-31-2) [\[PRS\\_SOMEIPSD\\_00314\]](#page-32-0) [\[PRS\\_SOMEIPSD\\_00315\]](#page-32-1) [\[PRS\\_SOMEIPSD\\_00319\]](#page-32-2) [\[PRS\\_SOMEIPSD\\_00320\]](#page-33-4) [\[PRS\\_SOMEIPSD\\_00321\]](#page-33-5) [\[PRS\\_SOMEIPSD\\_00380\]](#page-31-3) [\[PRS\\_SOMEIPSD\\_00547\]](#page-35-2) [\[PRS\\_SOMEIPSD\\_00548\]](#page-36-0) [\[PRS\\_SOMEIPSD\\_00549\]](#page-36-1) [\[PRS\\_SOMEIPSD\\_00550\]](#page-36-2) [\[PRS\\_SOMEIPSD\\_00551\]](#page-36-3) [\[PRS\\_SOMEIPSD\\_00552\]](#page-36-4) [\[PRS\\_SOMEIPSD\\_00554\]](#page-37-0) [\[PRS\\_SOMEIPSD\\_00555\]](#page-37-1)

<span id="page-9-3"></span>**[RS\_SOMEIPSD\_00007]** SOME/IP Service Discovery Protocol

<span id="page-9-2"></span>**[RS\_SOMEIPSD\_00008]** SOME/IP Service Discovery Protocol

<span id="page-9-1"></span>**[RS\_SOMEIPSD\_00009]** SOME/IP Service Discovery Protocol

<span id="page-9-0"></span>**[RS\_SOMEIPSD\_00010]** SOME/IP Service Discovery Protocol

optional data

service instances

names of services

shall define ordered feature sets for compliance of implementations

shall support to find the location of

shall support to transport text-based

shall provide support to transport

10 of 92 Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

AUTOSAR FO R20-11

[\[PRS\\_SOMEIPSD\\_00556\]](#page-37-2) [\[PRS\\_SOMEIPSD\\_00557\]](#page-37-3) [\[PRS\\_SOMEIPSD\\_00558\]](#page-37-4) [\[PRS\\_SOMEIPSD\\_00559\]](#page-37-5) [\[PRS\\_SOMEIPSD\\_00650\]](#page-35-3) [\[PRS\\_SOMEIPSD\\_00651\]](#page-36-5) [\[PRS\\_SOMEIPSD\\_00654\]](#page-37-6) [\[PRS\\_SOMEIPSD\\_00807\]](#page-31-4)

[\[PRS\\_SOMEIPSD\\_00496\]](#page-86-3) [\[PRS\\_SOMEIPSD\\_00497\]](#page-86-4) [\[PRS\\_SOMEIPSD\\_00498\]](#page-87-0) [\[PRS\\_SOMEIPSD\\_00500\]](#page-87-1) [\[PRS\\_SOMEIPSD\\_00501\]](#page-87-2) [\[PRS\\_SOMEIPSD\\_00502\]](#page-88-0) [\[PRS\\_SOMEIPSD\\_00503\]](#page-88-1) [\[PRS\\_SOMEIPSD\\_00504\]](#page-88-2) [\[PRS\\_SOMEIPSD\\_00821\]](#page-89-3)

[\[PRS\\_SOMEIPSD\\_00350\]](#page-38-1) [\[PRS\\_SOMEIPSD\\_00351\]](#page-38-2) [\[PRS\\_SOMEIPSD\\_00496\]](#page-86-3) [\[PRS\\_SOMEIPSD\\_00500\]](#page-87-1) [\[PRS\\_SOMEIPSD\\_00501\]](#page-87-2) [\[PRS\\_SOMEIPSD\\_00512\]](#page-89-2) [\[PRS\\_SOMEIPSD\\_00528\]](#page-38-3) [\[PRS\\_SOMEIPSD\\_00583\]](#page-40-0) [\[PRS\\_SOMEIPSD\\_00806\]](#page-90-0)

[\[PRS\\_SOMEIPSD\\_00277\]](#page-27-5)

[\[PRS\\_SOMEIPSD\\_00220\]](#page-17-6) [\[PRS\\_SOMEIPSD\\_00305\]](#page-30-0) [\[PRS\\_SOMEIPSD\\_00306\]](#page-31-0) [\[PRS\\_SOMEIPSD\\_00307\]](#page-31-1) [\[PRS\\_SOMEIPSD\\_00310\]](#page-31-2) [\[PRS\\_SOMEIPSD\\_00314\]](#page-32-0) [\[PRS\\_SOMEIPSD\\_00315\]](#page-32-1) [\[PRS\\_SOMEIPSD\\_00319\]](#page-32-2) [\[PRS\\_SOMEIPSD\\_00320\]](#page-33-4) [\[PRS\\_SOMEIPSD\\_00321\]](#page-33-5) [\[PRS\\_SOMEIPSD\\_00380\]](#page-31-3) [\[PRS\\_SOMEIPSD\\_00547\]](#page-35-2) [\[PRS\\_SOMEIPSD\\_00548\]](#page-36-0) [\[PRS\\_SOMEIPSD\\_00549\]](#page-36-1) [\[PRS\\_SOMEIPSD\\_00550\]](#page-36-2) [\[PRS\\_SOMEIPSD\\_00551\]](#page-36-3) [\[PRS\\_SOMEIPSD\\_00552\]](#page-36-4) [\[PRS\\_SOMEIPSD\\_00554\]](#page-37-0) [\[PRS\\_SOMEIPSD\\_00555\]](#page-37-1) [\[PRS\\_SOMEIPSD\\_00556\]](#page-37-2) [\[PRS\\_SOMEIPSD\\_00557\]](#page-37-3) [\[PRS\\_SOMEIPSD\\_00558\]](#page-37-4) [\[PRS\\_SOMEIPSD\\_00559\]](#page-37-5) [\[PRS\\_SOMEIPSD\\_00650\]](#page-35-3)

<span id="page-10-0"></span>**[RS\_SOMEIPSD\_00011]** SOME/IP Service Discovery Protocol

<span id="page-10-3"></span>**[RS\_SOMEIPSD\_00012]** SOME/IP Service Discovery Protocol

<span id="page-10-1"></span>**[RS\_SOMEIPSD\_00013]** SOME/IP Service Discovery Protocol

<span id="page-10-2"></span>**[RS\_SOMEIPSD\_00014]** SOME/IP Service Discovery Protocol

instances are active

shall provide support for load balancing

shall support to detect whether service

shall support to offer published services

shall support to stop offering services

11 of 92 Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

AUTOSAR FO R20-11

[\[PRS\\_SOMEIPSD\\_00651\]](#page-36-5) [\[PRS\\_SOMEIPSD\\_00654\]](#page-37-6) [\[PRS\\_SOMEIPSD\\_00807\]](#page-31-4)

[\[PRS\\_SOMEIPSD\\_00542\]](#page-29-0) [\[PRS\\_SOMEIPSD\\_00544\]](#page-30-1) [\[PRS\\_SOMEIPSD\\_00711\]](#page-29-1) [\[PRS\\_SOMEIPSD\\_00712\]](#page-29-2) [\[PRS\\_SOMEIPSD\\_00713\]](#page-30-2) [\[PRS\\_SOMEIPSD\\_00714\]](#page-30-3)

[\[PRS\\_SOMEIPSD\\_00133\]](#page-47-2) [\[PRS\\_SOMEIPSD\\_00397\]](#page-47-3) [\[PRS\\_SOMEIPSD\\_00427\]](#page-50-1)

[\[PRS\\_SOMEIPSD\\_00355\]](#page-39-0) [\[PRS\\_SOMEIPSD\\_00356\]](#page-39-1) [\[PRS\\_SOMEIPSD\\_00357\]](#page-39-2) [\[PRS\\_SOMEIPSD\\_00358\]](#page-39-3) [\[PRS\\_SOMEIPSD\\_00359\]](#page-40-1) [\[PRS\\_SOMEIPSD\\_00360\]](#page-41-1) [\[PRS\\_SOMEIPSD\\_00361\]](#page-41-2) [\[PRS\\_SOMEIPSD\\_00362\]](#page-41-3) [\[PRS\\_SOMEIPSD\\_00443\]](#page-66-1) [\[PRS\\_SOMEIPSD\\_00446\]](#page-66-2) [\[PRS\\_SOMEIPSD\\_00457\]](#page-70-0) [\[PRS\\_SOMEIPSD\\_00480\]](#page-41-4) [\[PRS\\_SOMEIPSD\\_00481\]](#page-41-5) [\[PRS\\_SOMEIPSD\\_00496\]](#page-86-3) [\[PRS\\_SOMEIPSD\\_00500\]](#page-87-1) [\[PRS\\_SOMEIPSD\\_00504\]](#page-88-2) [\[PRS\\_SOMEIPSD\\_00512\]](#page-89-2) [\[PRS\\_SOMEIPSD\\_00529\]](#page-39-4) [\[PRS\\_SOMEIPSD\\_00530\]](#page-39-5) [\[PRS\\_SOMEIPSD\\_00583\]](#page-40-0) [\[PRS\\_SOMEIPSD\\_00801\]](#page-41-6) [\[PRS\\_SOMEIPSD\\_00802\]](#page-41-7) [\[PRS\\_SOMEIPSD\\_00806\]](#page-90-0) [\[PRS\\_SOMEIPSD\\_00821\]](#page-89-3)

[\[PRS\\_SOMEIPSD\\_00363\]](#page-40-2) [\[PRS\\_SOMEIPSD\\_00364\]](#page-40-3) [\[PRS\\_SOMEIPSD\\_00443\]](#page-66-1) [\[PRS\\_SOMEIPSD\\_00446\]](#page-66-2) [\[PRS\\_SOMEIPSD\\_00496\]](#page-86-3) [\[PRS\\_SOMEIPSD\\_00500\]](#page-87-1) [\[PRS\\_SOMEIPSD\\_00583\]](#page-40-0)

<span id="page-11-0"></span>**[RS\_SOMEIPSD\_00015]** SOME/IP Service Discovery Protocol

shall support to subscribe to events

12 of 92 Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

AUTOSAR FO R20-11

[\[PRS\\_SOMEIPSD\\_00120\]](#page-72-0) [\[PRS\\_SOMEIPSD\\_00121\]](#page-72-1) [\[PRS\\_SOMEIPSD\\_00122\]](#page-73-0) [\[PRS\\_SOMEIPSD\\_00123\]](#page-73-1) [\[PRS\\_SOMEIPSD\\_00385\]](#page-44-1) [\[PRS\\_SOMEIPSD\\_00386\]](#page-44-2) [\[PRS\\_SOMEIPSD\\_00387\]](#page-44-3) [\[PRS\\_SOMEIPSD\\_00390\]](#page-45-0) [\[PRS\\_SOMEIPSD\\_00391\]](#page-45-1) [\[PRS\\_SOMEIPSD\\_00392\]](#page-45-2) [\[PRS\\_SOMEIPSD\\_00393\]](#page-46-0) [\[PRS\\_SOMEIPSD\\_00394\]](#page-46-1) [\[PRS\\_SOMEIPSD\\_00443\]](#page-66-1) [\[PRS\\_SOMEIPSD\\_00446\]](#page-66-2) [\[PRS\\_SOMEIPSD\\_00449\]](#page-66-3) [\[PRS\\_SOMEIPSD\\_00450\]](#page-67-0) [\[PRS\\_SOMEIPSD\\_00453\]](#page-68-0) [\[PRS\\_SOMEIPSD\\_00457\]](#page-70-0) [\[PRS\\_SOMEIPSD\\_00461\]](#page-71-0) [\[PRS\\_SOMEIPSD\\_00462\]](#page-71-1) [\[PRS\\_SOMEIPSD\\_00463\]](#page-71-2) [\[PRS\\_SOMEIPSD\\_00464\]](#page-72-2) [\[PRS\\_SOMEIPSD\\_00465\]](#page-72-3) [\[PRS\\_SOMEIPSD\\_00466\]](#page-73-2) [\[PRS\\_SOMEIPSD\\_00467\]](#page-75-0) [\[PRS\\_SOMEIPSD\\_00468\]](#page-77-0) [\[PRS\\_SOMEIPSD\\_00470\]](#page-81-0) [\[PRS\\_SOMEIPSD\\_00472\]](#page-82-1) [\[PRS\\_SOMEIPSD\\_00484\]](#page-42-0) [\[PRS\\_SOMEIPSD\\_00486\]](#page-42-1) [\[PRS\\_SOMEIPSD\\_00487\]](#page-42-2) [\[PRS\\_SOMEIPSD\\_00488\]](#page-42-3) [\[PRS\\_SOMEIPSD\\_00489\]](#page-42-4) [\[PRS\\_SOMEIPSD\\_00490\]](#page-42-5) [\[PRS\\_SOMEIPSD\\_00496\]](#page-86-3) [\[PRS\\_SOMEIPSD\\_00500\]](#page-87-1) [\[PRS\\_SOMEIPSD\\_00501\]](#page-87-2) [\[PRS\\_SOMEIPSD\\_00504\]](#page-88-2) [\[PRS\\_SOMEIPSD\\_00512\]](#page-89-2) [\[PRS\\_SOMEIPSD\\_00527\]](#page-46-2) [\[PRS\\_SOMEIPSD\\_00566\]](#page-46-3) [\[PRS\\_SOMEIPSD\\_00570\]](#page-67-1) [\[PRS\\_SOMEIPSD\\_00571\]](#page-74-0) [\[PRS\\_SOMEIPSD\\_00572\]](#page-75-1) [\[PRS\\_SOMEIPSD\\_00577\]](#page-72-4) [\[PRS\\_SOMEIPSD\\_00583\]](#page-40-0) [\[PRS\\_SOMEIPSD\\_00703\]](#page-66-4) [\[PRS\\_SOMEIPSD\\_00704\]](#page-67-2)

<span id="page-12-1"></span>**[RS\_SOMEIPSD\_00016]** SOME/IP Service Discovery Protocol

<span id="page-12-2"></span>**[RS\_SOMEIPSD\_00017]** SOME/IP Service Discovery Protocol

events

<span id="page-12-5"></span>**[RS\_SOMEIPSD\_00018]** SOME/IP Service Discovery Protocol

<span id="page-12-3"></span>**[RS\_SOMEIPSD\_00019]** SOME/IP Service Discovery Protocol

<span id="page-12-4"></span>**[RS\_SOMEIPSD\_00020]** SOME/IP Service Discovery Protocol

<span id="page-12-0"></span>**[RS\_SOMEIPSD\_00021]** SOME/IP Service Discovery protocol

services

shall support TTL

shall provide functionality to discover

13 of 92 Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

service providers

shall support to deny subscriptions

shall support to stop subscriptions to

shall support reboot detection of

shall standardize error handling

AUTOSAR FO R20-11

[\[PRS\\_SOMEIPSD\\_00806\]](#page-90-0) [\[PRS\\_SOMEIPSD\\_00808\]](#page-82-2) [\[PRS\\_SOMEIPSD\\_00809\]](#page-82-3) [\[PRS\\_SOMEIPSD\\_00810\]](#page-45-3) [\[PRS\\_SOMEIPSD\\_00821\]](#page-89-3) [\[PRS\\_SOMEIPSD\\_00822\]](#page-72-5) [\[PRS\\_SOMEIPSD\\_00824\]](#page-72-6) [\[PRS\\_SOMEIPSD\\_00828\]](#page-45-4)

[\[PRS\\_SOMEIPSD\\_00134\]](#page-81-1) [\[PRS\\_SOMEIPSD\\_00443\]](#page-66-1) [\[PRS\\_SOMEIPSD\\_00446\]](#page-66-2) [\[PRS\\_SOMEIPSD\\_00466\]](#page-73-2) [\[PRS\\_SOMEIPSD\\_00467\]](#page-75-0) [\[PRS\\_SOMEIPSD\\_00468\]](#page-77-0) [\[PRS\\_SOMEIPSD\\_00583\]](#page-40-0)

[\[PRS\\_SOMEIPSD\\_00388\]](#page-45-5) [\[PRS\\_SOMEIPSD\\_00389\]](#page-45-6) [\[PRS\\_SOMEIPSD\\_00427\]](#page-50-1) [\[PRS\\_SOMEIPSD\\_00428\]](#page-50-2) [\[PRS\\_SOMEIPSD\\_00429\]](#page-50-3) [\[PRS\\_SOMEIPSD\\_00430\]](#page-50-4) [\[PRS\\_SOMEIPSD\\_00431\]](#page-51-1) [\[PRS\\_SOMEIPSD\\_00432\]](#page-51-2) [\[PRS\\_SOMEIPSD\\_00452\]](#page-68-1) [\[PRS\\_SOMEIPSD\\_00453\]](#page-68-0) [\[PRS\\_SOMEIPSD\\_00454\]](#page-70-1) [\[PRS\\_SOMEIPSD\\_00496\]](#page-86-3) [\[PRS\\_SOMEIPSD\\_00500\]](#page-87-1) [\[PRS\\_SOMEIPSD\\_00574\]](#page-45-7) [\[PRS\\_SOMEIPSD\\_00751\]](#page-50-5) [\[PRS\\_SOMEIPSD\\_00752\]](#page-50-6)

[\[PRS\\_SOMEIPSD\\_00503\]](#page-88-1)

[\[PRS\\_SOMEIPSD\\_00125\]](#page-62-0) [\[PRS\\_SOMEIPSD\\_00126\]](#page-62-1) [\[PRS\\_SOMEIPSD\\_00127\]](#page-62-2) [\[PRS\\_SOMEIPSD\\_00128\]](#page-62-3) [\[PRS\\_SOMEIPSD\\_00129\]](#page-62-4) [\[PRS\\_SOMEIPSD\\_00130\]](#page-62-5) [\[PRS\\_SOMEIPSD\\_00131\]](#page-63-1) [\[PRS\\_SOMEIPSD\\_00132\]](#page-63-2) [\[PRS\\_SOMEIPSD\\_00231\]](#page-63-3) [\[PRS\\_SOMEIPSD\\_00232\]](#page-63-4) [\[PRS\\_SOMEIPSD\\_00233\]](#page-63-5) [\[PRS\\_SOMEIPSD\\_00234\]](#page-63-6) [\[PRS\\_SOMEIPSD\\_00235\]](#page-63-7) [\[PRS\\_SOMEIPSD\\_00454\]](#page-70-1) [\[PRS\\_SOMEIPSD\\_00803\]](#page-62-6)

[\[PRS\\_SOMEIPSD\\_00452\]](#page-68-1) [\[PRS\\_SOMEIPSD\\_00502\]](#page-88-0) [\[PRS\\_SOMEIPSD\\_00704\]](#page-67-2)

[\[PRS\\_SOMEIPSD\\_00350\]](#page-38-1) [\[PRS\\_SOMEIPSD\\_00351\]](#page-38-2)

<span id="page-13-1"></span>**[RS\_SOMEIPSD\_00022]** SOME/IP Service Discovery shall

<span id="page-13-2"></span>**[RS\_SOMEIPSD\_00024]** SOME/IP Service Discovery shall

<span id="page-13-0"></span>**[RS\_SOMEIPSD\_00025]** SOME/IP Service Discovery messages

operate in a distributed manner

shall contain information how to contact

14 of 92 Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

support configurable timings

the communication partner

AUTOSAR FO R20-11

[\[PRS\\_SOMEIPSD\\_00603\]](#page-43-4)

[\[PRS\\_SOMEIPSD\\_00502\]](#page-88-0)

[\[PRS\\_SOMEIPSD\\_00133\]](#page-47-2) [\[PRS\\_SOMEIPSD\\_00134\]](#page-81-1) [\[PRS\\_SOMEIPSD\\_00341\]](#page-26-0) [\[PRS\\_SOMEIPSD\\_00342\]](#page-26-1) [\[PRS\\_SOMEIPSD\\_00343\]](#page-26-2) [\[PRS\\_SOMEIPSD\\_00356\]](#page-39-1) [\[PRS\\_SOMEIPSD\\_00357\]](#page-39-2) [\[PRS\\_SOMEIPSD\\_00358\]](#page-39-3) [\[PRS\\_SOMEIPSD\\_00359\]](#page-40-1) [\[PRS\\_SOMEIPSD\\_00360\]](#page-41-1) [\[PRS\\_SOMEIPSD\\_00361\]](#page-41-2) [\[PRS\\_SOMEIPSD\\_00362\]](#page-41-3) [\[PRS\\_SOMEIPSD\\_00387\]](#page-44-3) [\[PRS\\_SOMEIPSD\\_00395\]](#page-47-4) [\[PRS\\_SOMEIPSD\\_00397\]](#page-47-3) [\[PRS\\_SOMEIPSD\\_00399\]](#page-48-0) [\[PRS\\_SOMEIPSD\\_00400\]](#page-48-1) [\[PRS\\_SOMEIPSD\\_00401\]](#page-48-2) [\[PRS\\_SOMEIPSD\\_00404\]](#page-48-3) [\[PRS\\_SOMEIPSD\\_00405\]](#page-48-4) [\[PRS\\_SOMEIPSD\\_00406\]](#page-48-5) [\[PRS\\_SOMEIPSD\\_00407\]](#page-48-6) [\[PRS\\_SOMEIPSD\\_00408\]](#page-48-7) [\[PRS\\_SOMEIPSD\\_00409\]](#page-48-8) [\[PRS\\_SOMEIPSD\\_00410\]](#page-48-9) [\[PRS\\_SOMEIPSD\\_00411\]](#page-48-10) [\[PRS\\_SOMEIPSD\\_00412\]](#page-48-11) [\[PRS\\_SOMEIPSD\\_00413\]](#page-49-1) [\[PRS\\_SOMEIPSD\\_00415\]](#page-49-2) [\[PRS\\_SOMEIPSD\\_00416\]](#page-49-3) [\[PRS\\_SOMEIPSD\\_00417\]](#page-49-4) [\[PRS\\_SOMEIPSD\\_00419\]](#page-49-5) [\[PRS\\_SOMEIPSD\\_00420\]](#page-49-6) [\[PRS\\_SOMEIPSD\\_00421\]](#page-50-7) [\[PRS\\_SOMEIPSD\\_00422\]](#page-50-8) [\[PRS\\_SOMEIPSD\\_00423\]](#page-50-9) [\[PRS\\_SOMEIPSD\\_00433\]](#page-51-3) [\[PRS\\_SOMEIPSD\\_00434\]](#page-51-4) [\[PRS\\_SOMEIPSD\\_00435\]](#page-55-0) [\[PRS\\_SOMEIPSD\\_00470\]](#page-81-0) [\[PRS\\_SOMEIPSD\\_00476\]](#page-41-8) [\[PRS\\_SOMEIPSD\\_00480\]](#page-41-4) [\[PRS\\_SOMEIPSD\\_00481\]](#page-41-5) [\[PRS\\_SOMEIPSD\\_00484\]](#page-42-0) [\[PRS\\_SOMEIPSD\\_00486\]](#page-42-1) [\[PRS\\_SOMEIPSD\\_00487\]](#page-42-2) [\[PRS\\_SOMEIPSD\\_00488\]](#page-42-3) [\[PRS\\_SOMEIPSD\\_00489\]](#page-42-4)

15 of 92 Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

AUTOSAR FO R20-11

[\[PRS\\_SOMEIPSD\\_00490\]](#page-42-5) [\[PRS\\_SOMEIPSD\\_00497\]](#page-86-4) [\[PRS\\_SOMEIPSD\\_00498\]](#page-87-0) [\[PRS\\_SOMEIPSD\\_00500\]](#page-87-1) [\[PRS\\_SOMEIPSD\\_00501\]](#page-87-2) [\[PRS\\_SOMEIPSD\\_00502\]](#page-88-0) [\[PRS\\_SOMEIPSD\\_00504\]](#page-88-2) [\[PRS\\_SOMEIPSD\\_00512\]](#page-89-2) [\[PRS\\_SOMEIPSD\\_00515\]](#page-82-4) [\[PRS\\_SOMEIPSD\\_00516\]](#page-83-0) [\[PRS\\_SOMEIPSD\\_00517\]](#page-83-1) [\[PRS\\_SOMEIPSD\\_00519\]](#page-83-2) [\[PRS\\_SOMEIPSD\\_00520\]](#page-83-3) [\[PRS\\_SOMEIPSD\\_00528\]](#page-38-3) [\[PRS\\_SOMEIPSD\\_00529\]](#page-39-4) [\[PRS\\_SOMEIPSD\\_00530\]](#page-39-5) [\[PRS\\_SOMEIPSD\\_00531\]](#page-83-4) [\[PRS\\_SOMEIPSD\\_00582\]](#page-49-7) [\[PRS\\_SOMEIPSD\\_00583\]](#page-40-0) [\[PRS\\_SOMEIPSD\\_00656\]](#page-86-5) [\[PRS\\_SOMEIPSD\\_00800\]](#page-47-5) [\[PRS\\_SOMEIPSD\\_00801\]](#page-41-6) [\[PRS\\_SOMEIPSD\\_00802\]](#page-41-7) [\[PRS\\_SOMEIPSD\\_00804\]](#page-48-12) [\[PRS\\_SOMEIPSD\\_00805\]](#page-48-13) [\[PRS\\_SOMEIPSD\\_00806\]](#page-90-0) [\[PRS\\_SOMEIPSD\\_00810\]](#page-45-3) [\[PRS\\_SOMEIPSD\\_00821\]](#page-89-3) [\[PRS\\_SOMEIPSD\\_00828\]](#page-45-4)

A uni-directional data transmission that is only invoked on changes or cyclically and is sent from the producer of data to the consumers. One event could even be both sent cyclically and spontaneously on change. This is completely in the responsibility of the sending application because the receiver has no means at

an event message the notifier of a field sends. The message of such a notifier cannot be distinguished from the event message; therefore, when refering to the message of an event, this shall

a logical combination of zero or more methods, zero or more events, and zero or more fields (empty service is allowed, e.g.

more than once in the vehicle and more than once on an ECU

for announcing non-SOME/IP services in SOME/IP-SD)

<span id="page-15-0"></span>**3 Acronyms and Abbreviations**

**Abbreviation / Acronym: Description:**

Request/Response communica-

Event

Service

Notification Event

specification that are not included in the [\[1,](#page-91-1) AUTOSAR glossary].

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

16 of 92 Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

a service in order to allow subscription

client in the context of this service instance.

ECUs using SOME/IP-SD that they may use it.

value of the field.

events, and fields

vice instance.

to send a SOME/IP-SD message to the ECU implementing the required service instance with the meaning that this service instance is needed by the other ECU. This may be also sent if the

to sent a SOME/IP-SD message to the ECU hosting this service instances with the meaning that the service instance is no longer

The configuration and required data of a service instance the local ECU offers, is called Server-Service-Instance-Entry at the

The configuration and required data of a service instance another ECU offers, is called Client-Service-Instance-Entry at the ECU

to require an eventgroup of a service instance using a SOME/IP-

service instance is not running; thus, was not offered yet.

ECU offering this service (Server).

using this service (Client) Publishing an eventgroup to offer an eventgroup of a service instance to other ECUs using a SOME/IP-SD message

**Table 3.1: Acronyms and Abbreviations**

17 of 92 Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

**Abbreviation / Acronym: Description:**

needed.

SD message

Requiring a service instance

Releasing a service instance

Server-Service-Instance-Entry

Client-Service-Instance-Entry

Subscribing an eventgroup

<span id="page-17-0"></span>**4 Protocol specification**

<span id="page-17-2"></span>**4.1.1 General**

SOME/IP-SD is used to

• Locate service instances.

<span id="page-17-3"></span>**4.1.1.1 Terms and Definitions**

interfaces.c*[\(RS\\_SOMEIPSD\\_00003\)](#page-7-2)*

<span id="page-17-4"></span>**4.1.2 SOME/IP-SD Message Format**

<span id="page-17-5"></span>**4.1.2.1 General Requirements**

*[SOMEIPSD\\_00003\)](#page-7-2)*

*[SOMEIPSD\\_00010\)](#page-9-0)*

• Length [32 bit]

• Detect if service instances are running.

• Implement the Publish/Subscribe handling.

Inside the vehicular network service instance locations are commonly known; therefore, the state of the service instance is of primary concern. The location of the service

<span id="page-17-8"></span>**[PRS\_SOMEIPSD\_00238]** dA separate server service instance shall be used per interface if a service instance needs to be offered on multiple interfaces.c*[\(RS\\_-](#page-7-2)*

<span id="page-17-9"></span>**[PRS\_SOMEIPSD\_00239]** dA separate client service instance shall be used per interface if a service instance needs to be configured to be accessed using multiple different

<span id="page-17-6"></span>**[PRS\_SOMEIPSD\_00220]** dSOME/IP-SD messages shall be sent over UDP.c*[\(RS\\_-](#page-9-0)*

18 of 92 Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

<span id="page-17-7"></span>**[PRS\_SOMEIPSD\_00251]** dThe SOME/IP-SD Header Format shall follow:

• Message ID (Service ID/Method ID) [32 bit]: 0xFFFF 8100

• Request ID (Client ID/Session ID) [32 bit]

• Protocol Version [8 bit]: 0x01

• Interface Version [8 bit]: 0x01

• Message Type [8 bit]: 0x02

(i.e. IP-Address, transport protocol, and port number) are of secondary concern.

<span id="page-17-1"></span>**4.1 SOME/IP Service Discovery (SOME/IP-SD)**

• Return Code [8 bit]: 0x00

• Length of Entries Array [32 bit]

• Length of Options Array [32 bit]

The SOME/IP-SD Header Format is shown in Figure [4.1.](#page-18-3)

Interface Version [8 bit] =0x01

Flags [8 bit] Reserved [24 bit]

Request ID (Client ID / Session ID) [32 bit]

Length of Entries Array [32 bit]

Entries Array

Length of Options Array [32 bit]

<span id="page-18-3"></span>Options Array

**Figure 4.1: SOME/IP-SD Header Format**

<span id="page-18-2"></span>**[PRS\_SOMEIPSD\_00250]** dService Discovery Messages shall start with a SOME/IP

<span id="page-18-0"></span>**[PRS\_SOMEIPSD\_00151]** dService Discovery messages shall use the Service-ID (16

<span id="page-18-1"></span>**[PRS\_SOMEIPSD\_00152]** dService Discovery messages shall use the Method-ID (16

19 of 92 Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

Length [32 bit]

Message ID (Service ID / Method ID) [32 bit] (= 0xFFFF 8100 )

0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31 bit offset

Message Type [8 bit] =0x02

Return Code [8 bit] =0x00

Covered by Length

Covered by Length

Covered by Length

• Entries Array [variable size]

• Options Array [variable size]

• Flags [8 bit]

• Reserved [24 bit]

c*[\(RS\\_SOMEIPSD\\_00001\)](#page-7-3)*

Protocol Version [8 bit] =0x01

header.c*[\(RS\\_SOMEIPSD\\_00001\)](#page-7-3)*

Bits) of 0xFFFF.c*[\(RS\\_SOMEIPSD\\_00001\)](#page-7-3)*

Bits) of 0x8100.c*[\(RS\\_SOMEIPSD\\_00001\)](#page-7-3)*

[\[PRS\\_SOMEIPSD\\_00250\]](#page-18-2) can be seen in Figure [4.1.](#page-18-3)

SOME/IP

SOME/IP SD

<span id="page-19-0"></span>**[PRS\_SOMEIPSD\_00153]** dService Discovery messages shall use a uint32 length field as specified by SOME/IP. That means that the length is measured in bytes and starts with the first byte after the length field and ends with the last byte of the SOME/IP-

<span id="page-19-1"></span>**[PRS\_SOMEIPSD\_00154]** dService Discovery messages shall have a Client-ID (16 Bits) set to 0x0000, since there exists only a single SOME/IP-SD instance.c*[\(RS\\_-](#page-7-3)*

<span id="page-19-2"></span>**[PRS\_SOMEIPSD\_00155]** dIf a Client ID Prefix is configured, it shall also apply to

<span id="page-19-3"></span>**[PRS\_SOMEIPSD\_00156]** dService Discovery messages shall have a Session-ID (16

<span id="page-19-4"></span>**[PRS\_SOMEIPSD\_00157]** dThe Session-ID (SOME/IP header) shall be incremented

<span id="page-19-5"></span>**[PRS\_SOMEIPSD\_00158]** dThe Session-ID (SOME/IP header) shall start with 1 and

<span id="page-19-6"></span>**[PRS\_SOMEIPSD\_00159]** dThe Session-ID (SOME/IP header) shall not be set to 0.c

<span id="page-19-7"></span>**[PRS\_SOMEIPSD\_00160]** dSOME/IP-SD Session ID handling is done per "communication relation", i.e. broadcast as well as unicast per peer (see

<span id="page-19-8"></span>**[PRS\_SOMEIPSD\_00161]** dService Discovery messages shall have a Protocol-

<span id="page-19-9"></span>**[PRS\_SOMEIPSD\_00162]** dService Discovery messages shall have a Interface-

<span id="page-19-10"></span>**[PRS\_SOMEIPSD\_00163]** dService Discovery messages shall have a Message Type

<span id="page-19-11"></span>**[PRS\_SOMEIPSD\_00164]** dService Discovery messages shall have a Return Code (8

20 of 92 Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

SOME/IP-SD (See [PRS\_SOMEIP\_00532] in [\[2\]](#page-91-2)).c*[\(RS\\_SOMEIPSD\\_00001\)](#page-7-3)*

Bits) and handle it based on SOME/IP requirements.c*[\(RS\\_SOMEIPSD\\_00001\)](#page-7-3)*

for every SOME/IP-SD message sent.c*[\(RS\\_SOMEIPSD\\_00001\)](#page-7-3)*

be 1 even after wrapping.c*[\(RS\\_SOMEIPSD\\_00001\)](#page-7-3)*

[\[PRS\\_SOMEIPSD\\_00255\]](#page-21-4)).c*[\(RS\\_SOMEIPSD\\_00001\)](#page-7-3)*

Version (8 Bits) of 0x01.c*[\(RS\\_SOMEIPSD\\_00001\)](#page-7-3)*

Version (8 Bits) of 0x01.c*[\(RS\\_SOMEIPSD\\_00001\)](#page-7-3)*

bits) of 0x00 (E\_OK).c*[\(RS\\_SOMEIPSD\\_00001\)](#page-7-3)*

(8 bits) of 0x02 (Notification).c*[\(RS\\_SOMEIPSD\\_00001\)](#page-7-3)*

SD message.c*[\(RS\\_SOMEIPSD\\_00001\)](#page-7-3)*

*[SOMEIPSD\\_00001\)](#page-7-3)*

*[\(RS\\_SOMEIPSD\\_00001\)](#page-7-3)*

An example of SOME/IP-SD is as shown below

<span id="page-20-2"></span>**Figure 4.2: SOME/IP-SD Example PDU**

<span id="page-20-1"></span>**[PRS\_SOMEIPSD\_00252]** dSOME/IP-SD shall be transported using SOME/IP.c*[\(RS\\_-](#page-7-3)*

21 of 92 Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

<span id="page-20-0"></span>**4.1.2.2 SOME/IP-SD Header**

[\[PRS\\_SOMEIPSD\\_00252\]](#page-20-1) can be seen in Figure [4.2.](#page-20-2)

*[SOMEIPSD\\_00001\)](#page-7-3)*

<span id="page-21-2"></span>**[PRS\_SOMEIPSD\_00253]** dThe SOME/IP-SD Header shall start with an 8 Bit field

<span id="page-21-5"></span>**Figure 4.3: Flags in SOME/IP-SD**

<span id="page-21-3"></span>**[PRS\_SOMEIPSD\_00254]** dThe first flag of the SOME/IP-SD Flags field (highest order

<span id="page-21-4"></span>**[PRS\_SOMEIPSD\_00255]** dThe Reboot Flag of the SOME/IP-SD Header shall be set to one for all messages after reboot until the Session-ID in the SOME/IP-Header wraps around and thus starts with 1 again. After this wrap around the Reboot Flag is set to

<span id="page-21-0"></span>**[PRS\_SOMEIPSD\_00256]** dThe information for the reboot flag and the Session ID shall be kept for multicast and unicast separately.c*[\(RS\\_SOMEIPSD\\_00002,](#page-7-4) [RS\\_-](#page-7-2)*

<span id="page-21-1"></span>**[PRS\_SOMEIPSD\_00631]** dThe information for the reboot flag and the Session ID shall be kept for every sender-receiver relation (i.e. source address and destination

22 of 92 Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

address) separately.c*[\(RS\\_SOMEIPSD\\_00002,](#page-7-4) [RS\\_SOMEIPSD\\_00003\)](#page-7-2)*

This means there shall be separate counters for sending and receiving.

bit) shall be called Reboot Flag.c*[\(RS\\_SOMEIPSD\\_00006\)](#page-8-0)*

For flags see Figure [4.3.](#page-21-5)

0.c*[\(RS\\_SOMEIPSD\\_00006\)](#page-8-0)*

*[SOMEIPSD\\_00003\)](#page-7-2)*

**Note:**

Sending

called flags.c*[\(RS\\_SOMEIPSD\\_00006\)](#page-8-0)*

See a representation of Flags in Figure [4.3.](#page-21-5)

• There shall be a counter for multicast.

Receiving

OR

detected

**Note:**

**Note:**

**Note:**

Note:

value received before):

c*[\(RS\\_SOMEIPSD\\_00006\)](#page-8-0)*

For flags see Figure [4.3.](#page-21-5)

For flags see Figure [4.3.](#page-21-5)

inside of Eventgroup Entries.

• There shall be a separate counter for each peer for unicast.

<span id="page-22-4"></span>**[PRS\_SOMEIPSD\_00258]** dThe detection of a reboot shall be done as follows (with the new values of the current packet from the communication partner and old the last

if old.reboot==1 and new.reboot==1 and old.session\_id>=new.session\_id then Reboot

<span id="page-22-0"></span>**[PRS\_SOMEIPSD\_00259]** dThe second flag of the SOME/IP-SD Flags (second high-

<span id="page-22-1"></span>**[PRS\_SOMEIPSD\_00540]** dThe Unicast Flag of the SOME/IP-SD Header shall be set to Unicast (that means 1) for all SD Messages since this means that receiving using

The Unicast Flag is left over from historical SOME/IP versions and is only kept for

<span id="page-22-2"></span>**[PRS\_SOMEIPSD\_00700]** dThe third flag of the SOME/IP-SD Flags (third highest order bit) shall be called Explicit Initial Data Control Flag and shall mean that the ECU

This means that the ECU understands and honors the Initial Data Requested Flag

<span id="page-22-3"></span>**[PRS\_SOMEIPSD\_00701]** dThe Explicit Initial Data Control Flag shall always be set to

This flag allows compatibility to older SOME/IP-SD implementations (e.g. AUTOSAR

23 of 92 Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

The following is not enough since we do not have reliable communication: if new.reboot==1 and old.session\_id>=new.session\_id then Reboot detected

est order bit) shall be called Unicast Flag.c*[\(RS\\_SOMEIPSD\\_00002\)](#page-7-4)*

unicast is supported.c*[\(RS\\_SOMEIPSD\\_00002\)](#page-7-4)*

compatibility reasons. Its use besides this is very limited.

supports explicit initial data control.c*[\(RS\\_SOMEIPSD\\_00002\)](#page-7-4)*

1, meaning the ECU supports this feature.c*[\(RS\\_SOMEIPSD\\_00002\)](#page-7-4)*

• There shall be a counter for each peer for multicast.

• There shall be a counter for each peer for unicast.

if old.reboot==0 and new.reboot==1 then Reboot detected

4.2), which do not support this feature and have set this flag to 0. New versions shall

<span id="page-23-1"></span>**[PRS\_SOMEIPSD\_00702]** dUndefined bits within the Flag field shall be set to '0' when

<span id="page-23-2"></span>**[PRS\_SOMEIPSD\_00261]** dAfter the Flags the SOME/IP-SD Header shall have a field

<span id="page-23-3"></span>**[PRS\_SOMEIPSD\_00262]** dAfter the SOME/IP-SD Header the Entries Array shall fol-

<span id="page-23-4"></span>**[PRS\_SOMEIPSD\_00263]** dThe entries shall be processed exactly in the order they

<span id="page-23-5"></span>**[PRS\_SOMEIPSD\_00264]** dAfter the Entries Array in the SOME/IP-SD Header an Op-

<span id="page-23-6"></span>**[PRS\_SOMEIPSD\_00265]** dThe Entries Array and the Options Array of the SOME/IP-SD message shall start with a length field as uint32 that counts the number of bytes

<span id="page-23-7"></span>**[PRS\_SOMEIPSD\_00266]** dThe service discovery shall support multiple entries that

The entries are used to synchronize the state of services instances and the Publish/-

<span id="page-23-8"></span>**[PRS\_SOMEIPSD\_00267]** dTwo types of entries exist: A Service Entry Type for Ser-

<span id="page-23-9"></span>**[PRS\_SOMEIPSD\_00268]** dA Service Entry Type shall be 16 Bytes of size and include

• Type Field [uint8]: encodes FindService (0x00), OfferService (0x01) and StopOf-

• Index First Option Run [uint8]: Index of this runs first option in the option array.

• Index Second Option Run [uint8]: Index of this runs second option in the option

• Number of Options 1 [uint4]: Describes the number of options the first option run

• Number of Options 2 [uint4]: Describes the number of options the second option

24 of 92 Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

vices and an Eventgroup Entry Type for Eventgroups.c*[\(RS\\_SOMEIPSD\\_00006\)](#page-8-0)*

of the following data; i.e. the entries or the options.c*[\(RS\\_SOMEIPSD\\_00006\)](#page-8-0)*

are combined in one service discovery message.c*[\(RS\\_SOMEIPSD\\_00006\)](#page-8-0)*

all support the feature, so they have to set this flag always to 1.

sending and ignored on receiving.c*[\(RS\\_SOMEIPSD\\_00002\)](#page-7-4)*

of 24 bits called Reserved.c*[\(RS\\_SOMEIPSD\\_00006\)](#page-8-0)*

tion Array shall follow.c*[\(RS\\_SOMEIPSD\\_00006\)](#page-8-0)*

low.c*[\(RS\\_SOMEIPSD\\_00006\)](#page-8-0)*

arrive.c*[\(RS\\_SOMEIPSD\\_00006\)](#page-8-0)*

<span id="page-23-0"></span>**4.1.2.3 Entry Format**

Subscribe handling.

array.

uses.

run uses.

the following fields in this order:

ferService (0x01)

**Note:**

• Service-ID [uint16]: Describes the Service ID of the Service or Service-Instance

• Instance ID [uint16]: Describes the Service Instance ID of the Service Instance this entry is concerned with or is set to 0xFFFF if all service instances of a service

• Major Version [uint8]: Encodes the major version of the service (instance).

<span id="page-24-0"></span>**[PRS\_SOMEIPSD\_00269]** dSOME/IP-SD Service Entry Type shall follow this format:

• Type Field [uint8]: Encodes type of event, see [\[PRS\\_SOMEIPSD\\_00268\]](#page-23-9) for nu-

• Service-ID [uint16]: Describes the Service ID of the Service or Service-Instance this entry is concerned with or set to 0xFFFF if all Services or Service-Instances

• Instance ID [uint16]: Describes the Service Instance ID of the Service Instance this entry is concerned with or is set to 0xFFFF if all service instances of a service

• Major Version [uint8]: Encodes the major version of the service instance or is set

• Minor Version [uint32]: Encodes the minor version of the service instance or is

25 of 92 Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

• TTL [uint24]: Describes the lifetime of the entry in seconds.

• Minor Version [uint32]: Encodes the minor version of the service.

• Index 1st Options [uint8]: Index of first option in the option array.

• Index 2nd Options [uint8]: Index of second option in the option array.

• Number of Options 2 [uint4]: Describes the number of second options.

• Number of Options 1 [uint4]: Describes the number of first options.

this entry is concerned with.

[\[PRS\\_SOMEIPSD\\_00268\]](#page-23-9) is shown in Figure [4.1.](#page-18-3)

to 0xFF if any Major Version is meant.

• TTL [uint24]: Descibes the lifetime of the entry in seconds.

set to 0xFFFFFFFF if any Minor Version is meant.

The format of [\[PRS\\_SOMEIPSD\\_00269\]](#page-24-0) is shown in Figure [4.4.](#page-25-1)

are meant.

c*[\(RS\\_SOMEIPSD\\_00006\)](#page-8-0)*

meric values.

are meant.

are meant.

c*[\(RS\\_SOMEIPSD\\_00006\)](#page-8-0)*

0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31 bit offset

**Figure 4.4: SOME/IP-SD Service Entry Type**

<span id="page-25-0"></span>**[PRS\_SOMEIPSD\_00270]** dAn Eventgroup Entry shall be 16 Bytes of size and include

• Type Field [uint8]: encodes Subscribe (0x06), StopSubscribeEventgroup (0x06),

• Index First Option Run [uint8]: Index of this runs first option in the option array.

• Index Second Option Run [uint8]: Index of this runs second option in the option

• Number of Options 1 [uint4]: Describes the number of options the first option run

• Number of Options 2 [uint4]: Describes the number of options the second option

• Service-ID [uint16]: Describes the Service ID of the Service or Service Instance

• Instance ID [uint16]: Describes the Service Instance ID of the Service Instance this entry is concerned with or is set to 0xFFFF if all service instances of a service

• Major Version [uint8]: Encodes the major version of the service instance this

• Initial Data Requested Flag [1 bit] (I Flag): Shall be set to 1, if initial data shall be

• Reserved2 [uint3]: Shall be set to 0x0, if not specified otherwise (see

• Counter [uint4]: Is used to differentiate identical Subscribe Eventgroups of the

26 of 92 Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

• TTL [uint24]: Descibes the lifetime of the entry in seconds.

[\[PRS\\_SOMEIPSD\\_00391\]](#page-45-1) and [\[PRS\\_SOMEIPSD\\_00394\]](#page-46-1)).

• Eventgroup ID [uint16]: Transports the ID of an Eventgroup.

sent by Server (see [\[PRS\\_SOMEIPSD\\_00703\]](#page-66-4)).

Service ID Instance ID

<span id="page-25-1"></span>Minor Version

SubscribeAck (0x07) and SubscribeEventgroupNack (0x07).

Major Version TTL

Index 1st options Index 2nd options # of opt 1 # of opt 2

Type

the following fields in this order:

array.

uses.

run uses.

are meant.

eventgroup is part of.

c*[\(RS\\_SOMEIPSD\\_00006\)](#page-8-0)*

this entry is concerned with.

• Reserved [uint8]: Shall be set to 0x00.

same subscriber. Set to 0x0 if not used.

SOME/IP-SD Eventgroup Entry Type is shown in Figure [4.5.](#page-26-3)

**Referencing Options from Entries**

option run.

option run.

means first of SOME/IP-SD packet.

0 means first of SOME/IP-SD packet.

number of options for this run.c*[\(RS\\_SOMEIPSD\\_00025\)](#page-13-0)*

considered empty.c*[\(RS\\_SOMEIPSD\\_00025\)](#page-13-0)*

<span id="page-26-3"></span>**Figure 4.5: SOME/IP-SD Eventgroup Entry Type**

• Index First Option Run: Index into array of options for first option run. Index 0

• Index Second Option Run: Index into array of options for second option run. Index

• Number of Options 1: Length of first option run. Length 0 means no option in

• Number of Options 2: Length of second option run. Length 0 means no option in

Rationale for the support of two option runs: Two different types of options are expected: options common between multiple SOME/IP-SD entries and options different for each SOME/IP-SD entry. Supporting two different options runs is the most efficient way to support these two types of options, while keeping the wire format highly efficient.

<span id="page-26-0"></span>**[PRS\_SOMEIPSD\_00341]** dEach option run shall reference the first option and the

<span id="page-26-1"></span>**[PRS\_SOMEIPSD\_00342]** dIf the number of options is set to zero, the option run is

<span id="page-26-2"></span>**[PRS\_SOMEIPSD\_00343]** dFor empty runs the Index (i.e. Index First Option Run

27 of 92 Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

and/or Index Second Option Run) shall be set to zero.c*[\(RS\\_SOMEIPSD\\_00025\)](#page-13-0)*

Using the following fields of the entries, options are referenced by the entries:

Two different option runs exist: First Option Run and Second Option Run.

Options are used to transport additional information to the entries. This includes for instance the information how a service instance is reachable (IP-Address, Transport

<span id="page-27-1"></span>**[PRS\_SOMEIPSD\_00273]** dIn order to identify the option type every option shall start

<span id="page-27-2"></span>**[PRS\_SOMEIPSD\_00274]** dThe length field shall cover all bytes of the option except

If another option follows an option with variable length, the 2nd option may be mis-

<span id="page-27-3"></span>**[PRS\_SOMEIPSD\_00275]** dThe discardable flag shall be set to 1 if the option can be discarded by a receiving ECU that does not support this option.c*[\(RS\\_SOMEIPSD\\_-](#page-8-0)*

<span id="page-27-4"></span>The configuration option is used to transport arbitrary configuration strings. This allows to encode additional information like the name of a service or its configuration. **[PRS\_SOMEIPSD\_00276]** dThe format of the Configuration Option shall be as follows:

• Length [uint16]: Shall be set to the total number of bytes occupied by the config-

• Discardable Flag [1 bit]: Shall be set to 1 if the Option can be discarded by the

<span id="page-27-5"></span>**[PRS\_SOMEIPSD\_00277]** dThe Configuration Option shall specify a set of namevalue-pairs based on the DNS TXT and DNS-SD format.c*[\(RS\\_SOMEIPSD\\_00006,](#page-8-0)*

28 of 92 Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

uration option, excluding the 16 bit length field and the 8 bit type flag.

• ConfigurationString [dyn length]: Shall carry the configuration string.

• Length [uint16]: Specifies the length of the option in Bytes.

• Discardable Flag [1 bit]: Specifies if the option can be discarded.

• Type [uint8]: Specifying the type of the option.

the length field and type field.c*[\(RS\\_SOMEIPSD\\_00006\)](#page-8-0)*

• Bit 1 to bit 7 are reserved and shall be 0.

aligned depending on the length of the 1st option.

• Type [uint8]: Shall be set to 0x01.

• Bit 1 to bit 7 are reserved and shall be 0.

<span id="page-27-0"></span>**4.1.2.4 Options Format**

Protocol, Port Number).

c*[\(RS\\_SOMEIPSD\\_00006\)](#page-8-0)*

**Configuration Option**

receiver.

c*[\(RS\\_SOMEIPSD\\_00006\)](#page-8-0)*

*[RS\\_SOMEIPSD\\_00009\)](#page-9-1)*

with:

*[00006\)](#page-8-0)*

<span id="page-28-0"></span>**[PRS\_SOMEIPSD\_00278]** dThe format of the configuration string shall start with a single byte length field that describes the number of bytes following this length field. After the length field a character sequence with the specified length shall follow.c*[\(RS\\_-](#page-8-0)*

<span id="page-28-1"></span>**[PRS\_SOMEIPSD\_00279]** dAfter each character sequence another length field and a following character sequence are expected until a length field shall be set to 0x00.c

<span id="page-28-2"></span>**[PRS\_SOMEIPSD\_00280]** dAfter a length field is set to 0x00 no characters shall fol-

<span id="page-28-3"></span>**[PRS\_SOMEIPSD\_00281]** dA character sequence shall encode a key and optionally a

<span id="page-28-4"></span>**[PRS\_SOMEIPSD\_00282]** dThe character sequences shall contain an equal character

<span id="page-28-5"></span>**[PRS\_SOMEIPSD\_00283]** dThe key shall not include an equal character and shall be at least one non-whitespace character. The characters of "Key" shall be printable US-

<span id="page-28-6"></span>**[PRS\_SOMEIPSD\_00284]** dThe "=" shall not be the first character of the sequence.c

<span id="page-28-7"></span>**[PRS\_SOMEIPSD\_00285]** dFor a character sequence without an '=' that key shall be

<span id="page-28-8"></span>**[PRS\_SOMEIPSD\_00286]** dFor a character sequence ending on an '=' that key shall

<span id="page-28-9"></span>**[PRS\_SOMEIPSD\_00287]** dMultiple entries with the same key in a single Configuration

29 of 92 Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

ASCII values (0x20-0x7E), excluding '=' (0x3D).c*[\(RS\\_SOMEIPSD\\_00006\)](#page-8-0)*

be interpreted as present with empty value.c*[\(RS\\_SOMEIPSD\\_00006\)](#page-8-0)*

<span id="page-28-10"></span>**[PRS\_SOMEIPSD\_00289]** dFormat of the Configuration Option shall be:

("=", 0x3D) to divide key and value.c*[\(RS\\_SOMEIPSD\\_00006\)](#page-8-0)*

interpreted as present.c*[\(RS\\_SOMEIPSD\\_00006\)](#page-8-0)*

Option shall be supported.c*[\(RS\\_SOMEIPSD\\_00006\)](#page-8-0)*

• Zero-terminated Configuration String [variable size]

The format of the Configuration Option is shown in Figure [4.6.](#page-29-3)

*[SOMEIPSD\\_00006\)](#page-8-0)*

*[\(RS\\_SOMEIPSD\\_00006\)](#page-8-0)*

*[\(RS\\_SOMEIPSD\\_00006\)](#page-8-0)*

• Length [uint16]

• Type [uint8]: 0x01

c*[\(RS\\_SOMEIPSD\\_00006\)](#page-8-0)*

• Reserved [uint8]: 0x00

low.c*[\(RS\\_SOMEIPSD\\_00006\)](#page-8-0)*

value.c*[\(RS\\_SOMEIPSD\\_00006\)](#page-8-0)*

Type (=0x01)

Type (=0x01)

Length Reserved (=0x00)

0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31 bit offset

**Figure 4.6: SOME/IP-SD Configuration Option**

0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31 bit offset Length (=0x0010 ) Reserved (=0x00)

**Figure 4.7: SOME/IP-SD Configuration Option Example**

The Load Balancing option is used to prioritize different instances of a service, so that a client chooses the service instance based on these settings. This option will be

<span id="page-29-0"></span>**[PRS\_SOMEIPSD\_00542]** dThe Load Balancing Option shall carry a Priority and Weight like the DNS-SRV records, which shall be used for load balancing different

<span id="page-29-1"></span>**[PRS\_SOMEIPSD\_00711]** dWhen looking for all service instances of a service (Service Instance set to 0xFFFF), the client shall choose the service instance with highest

**Note:** Client specific criteria may be applied by the client application when choosing one of the offered service instances. They are not defined in this specification, and

<span id="page-29-2"></span>**[PRS\_SOMEIPSD\_00712]** dWhen having more than one service instance with highest priority (lowest value in Priority field) the service instance shall be chosen randomly based on the weights of the service instances. The probability of choosing a service instance shall be the weight of a service instance divided by the sum of the weights of

30 of 92 Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

priority that also matches client specific criteria.c*[\(RS\\_SOMEIPSD\\_00011\)](#page-10-0)*

[5] a b c = x [7] d e f = 1

<span id="page-29-3"></span>Zero-terminated Configuration String ([len]id=value[len]id=value[0])

Example for SOME/IP-SD Configuration Option

**Load Balancing Option**

attached to Offer Service entries.

service instances.c*[\(RS\\_SOMEIPSD\\_00011\)](#page-10-0)*

could e.g. restrict the range of appropriate instance IDs.

all considered service instances.c*[\(RS\\_SOMEIPSD\\_00011\)](#page-10-0)*

2 3 [0]

AUTOSAR FO R20-11

Covered by Length

Covered by Length

(incl. Reserved)

(incl. Reserved)

<span id="page-30-2"></span>**[PRS\_SOMEIPSD\_00713]** dIf an Offer Service entry references no Load Balancing option and several service instances are offered, the client shall handle the service instances without Load Balancing option as though they had the lowest priority.c*[\(RS\\_-](#page-10-0)*

<span id="page-30-3"></span>**[PRS\_SOMEIPSD\_00714]** dWhen looking for a specific service instances of a service (Service Instance set to any value other than 0xFFFF), the evaluation of the Load

<span id="page-30-1"></span>**[PRS\_SOMEIPSD\_00544]** dThe Format of the Load Balancing Option shall be as fol-

• Discardable Flag [1 bit]: Shall be set to 1 if the Option can be discarded by the

• Priority [uint16]: Carries the Priority of this instance. Lower value means higher

• Weight [uint16]: Carries the Weight of this instance. Large value means higher

<span id="page-30-4"></span>**Figure 4.8: SOME/IP-SD Load Balancing Option**

The IPv4 Endpoint Option is used by a SOME/IP-SD instance to signal the relevant endpoint(s). Endpoints include the local IP address, the transport layer protocol (e.g. UDP or TCP), and the port number of the sender. These ports are used for the events

<span id="page-30-0"></span>**[PRS\_SOMEIPSD\_00305]** dThe IPv4 Endpoint Option shall use the Type 0x04.c*[\(RS\\_-](#page-8-0)*

31 of 92 Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

Balancing Option does not apply.c*[\(RS\\_SOMEIPSD\\_00011\)](#page-10-0)*

• Length [uint16]: Shall be set to 0x0005.

• Bit 1 to bit 7 are reserved and shall be 0.

The format of the Load Balancing Option is shown in Figure [4.8.](#page-30-4)

• Type [uint8]: Shall be set to 0x02.

probability to be chosen.

c*[\(RS\\_SOMEIPSD\\_00011\)](#page-10-0)*

**IPv4 Endpoint Option**

and notification events as well.

*[SOMEIPSD\\_00006,](#page-8-0) [RS\\_SOMEIPSD\\_00010\)](#page-9-0)*

*[SOMEIPSD\\_00011\)](#page-10-0)*

receiver.

priority.

lows:

<span id="page-31-0"></span>**[PRS\_SOMEIPSD\_00306]** dThe IPv4 Endpoint Option shall specify the IPv4-Address, the transport layer protocol (ISO/OSI layer 4) used, and its Port Number.c*[\(RS\\_-](#page-8-0)*

<span id="page-31-1"></span>**[PRS\_SOMEIPSD\_00307]** dThe Format of the IPv4 Endpoint Option shall be as fol-

• IPv4-Address [uint32]: Shall transport the unicast IP-Address as four Bytes.

• Transport Protocol (L4-Proto) [uint8]: Shall be set to the transport layer protocol (ISO/OSI layer 4) based on the IANA/IETF types (0x06: TCP, 0x11: UDP).

• Transport Protocol Port Number (L4-Port) [uint16]: Shall be set to the port of the

0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31 bit offset Length (=0x0009 ) Reserved (=0x00)

**Figure 4.9: SOME/IP-SD IPv4 Endpoint Option**

<span id="page-31-2"></span>**[PRS\_SOMEIPSD\_00310]** dThe server shall use the IPv4 Endpoint Option with Offer Service entries to signal the endpoints it serves the service on. That is upto one UDP endpoint and upto one TCP endpoint.c*[\(RS\\_SOMEIPSD\\_00006,](#page-8-0) [RS\\_SOMEIPSD\\_-](#page-9-0)*

<span id="page-31-3"></span>**[PRS\_SOMEIPSD\_00380]** dThe endpoints the server referenced with an Offer Service entry shall also be used as source of events. That is source IP address and source port numbers for the transport protocols in the endpoint option.c*[\(RS\\_SOMEIPSD\\_00006,](#page-8-0)*

<span id="page-31-4"></span>**[PRS\_SOMEIPSD\_00807]** dThe client shall use the IPv4 Endpoint Option with Subscribe Eventgroup entries to signal the IP address and the UDP and/or TCP port numbers, on which it is ready to receive the events.c*[\(RS\\_SOMEIPSD\\_00006,](#page-8-0) [RS\\_-](#page-9-0)*

32 of 92 Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

<span id="page-31-5"></span>IPv4-Address [32bit]

Reserved (=0x00) L4-Proto (TCP/UDP/) Port Number

Type (=0x04)

*[SOMEIPSD\\_00006,](#page-8-0) [RS\\_SOMEIPSD\\_00010\)](#page-9-0)*

• Length [uint16]: Shall be set to 0x0009.

• Discardable Flag [1 bit]: Shall be set to 0.

• Bit 1 to bit 7 are reserved and shall be 0.

• Reserved [uint8]: Shall be set to 0x00.

c*[\(RS\\_SOMEIPSD\\_00006,](#page-8-0) [RS\\_SOMEIPSD\\_00010\)](#page-9-0)*

SOME/IP-SD IPv4 Endpoint Option is shown in Figure [4.9.](#page-31-5)

layer 4 protocol.

• Type [uint8]: Shall be set to 0x04.

lows:

*[00010\)](#page-9-0)*

*[RS\\_SOMEIPSD\\_00010\)](#page-9-0)*

*[SOMEIPSD\\_00010\)](#page-9-0)*

AUTOSAR FO R20-11

Covered by Length

(incl. Reserved)

The IPv6 Endpoint Option is used by a SOME/IP-SD instance to signal the relevant endpoint(s). Endpoints include the local IP address, the transport layer protocol (e.g. UDP or TCP), and the port number of the sender. These ports are used for the events

<span id="page-32-0"></span>**[PRS\_SOMEIPSD\_00314]** dThe IPv6 Endpoint Option shall use the Type 0x06.c*[\(RS\\_-](#page-8-0)*

<span id="page-32-1"></span>**[PRS\_SOMEIPSD\_00315]** dThe Format of the IPv6 Endpoint Option shall be as fol-

• IPv6-Address [uint128]: Shall transport the unicast IP-Address as 16 Bytes.

• Transport Protocol (L4-Proto) [uint8]: Shall be set to the transport layer protocol (ISO/OSI layer 4) based on the IANA/IETF types (0x06: TCP, 0x11: UDP).

• Transport Protocol Port Number (L4-Port) [uint16]: Shall be set to the transport

0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31 bit offset Length (=0x0015 ) Reserved (=0x00)

<span id="page-32-3"></span>**Figure 4.10: SOME/IP-SD IPv6 Endpoint Option**

<span id="page-32-2"></span>**[PRS\_SOMEIPSD\_00319]** dThe server shall use the IPv6 Endpoint Option with Offer Service entries to signal the endpoints the services is available on. That is upto one UDP endpoint and upto one TCP endpoint.c*[\(RS\\_SOMEIPSD\\_00006,](#page-8-0) [RS\\_-](#page-9-0)*

33 of 92 Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

IPv6-Address [128bit]

Type (=0x06)

**IPv6 Endpoint Option**

lows:

and notification events as well.

*[SOMEIPSD\\_00006,](#page-8-0) [RS\\_SOMEIPSD\\_00010\)](#page-9-0)*

• Length [uint16]: Shall be set to 0x0015.

• Discardable Flag [1 bit]: Shall be set to 0.

• Bit 1 to bit 7 are reserved and shall be 0.

• Reserved [uint8]: Shall be set to 0x00.

c*[\(RS\\_SOMEIPSD\\_00006,](#page-8-0) [RS\\_SOMEIPSD\\_00010\)](#page-9-0)*

SOME/IP-SD IPv6 Endpoint Option shall be as shown in Figure [4.10](#page-32-3)

Reserved (=0x00) L4-Proto (TCP/UDP+) Port Number

layer port(e.g. 30490).

*[SOMEIPSD\\_00010\)](#page-9-0)*

• Type [uint8]: Shall be set to 0x06.

AUTOSAR FO R20-11

Covered by Length

(incl. Reserved)

<span id="page-33-4"></span>**[PRS\_SOMEIPSD\_00320]** dThe endpoints the server referenced with an Offer Service entry shall also be used as source of events. That is source IP address and source port numbers for the transport protocols in the endpoint option.c*[\(RS\\_SOMEIPSD\\_00006,](#page-8-0)*

<span id="page-33-5"></span>**[PRS\_SOMEIPSD\_00321]** dThe client shall use the IPv6 Endpoint Option with Subscribe Eventgroup entries to signal the IP address and the UDP and/or TCP port numbers, on which it is ready to receive the events.c*[\(RS\\_SOMEIPSD\\_00006,](#page-8-0) [RS\\_-](#page-9-0)*

The IPv4 Multicast Option is used by the server to announce the IPv4 multicast address, the transport layer protocol (ISO/OSI layer 4), and the port number the multicast events and multicast notification events are sent to. As transport layer protocol currently

<span id="page-33-0"></span>**[PRS\_SOMEIPSD\_00323]** dThe IPv4 Multicast Option shall be referenced by Sub-

<span id="page-33-1"></span>**[PRS\_SOMEIPSD\_00324]** dThe IPv4 Multicast Option shall use the Type 0x14.c*[\(RS\\_-](#page-7-2)*

<span id="page-33-2"></span>**[PRS\_SOMEIPSD\_00325]** dThe IPv4 Multicast Option shall specify the IPv4-Address, the transport layer protocol (ISO/OSI layer 4) used, and its Port Number.c*[\(RS\\_-](#page-7-2)*

<span id="page-33-3"></span>**[PRS\_SOMEIPSD\_00326]** dThe Format of the IPv4 Endpoint Option shall be as fol-

• IPv4-Address [uint32]: Shall transport the multicast IP-Address as four Bytes.

• Transport Protocol (L4-Proto) [uint8]: Shall be set to the transport layer protocol

• Transport Protocol Port Number (L4-Port) [uint16]: Shall be set to the port of the

34 of 92 Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

(ISO/OSI layer 4) based on the IANA/IETF types (0x11: UDP).

SOME/IP-SD IPv4 Multicast Option shall be as shown in Figure [4.11](#page-34-4)

scribe Eventgroup Ack entries.c*[\(RS\\_SOMEIPSD\\_00003\)](#page-7-2)*

• Length [uint16]: Shall be set to 0x0009.

• Discardable Flag [1 bit]: Shall be set to 0.

• Bit 1 to bit 7 are reserved and shall be 0.

• Reserved [uint8]: Shall be set to 0x00.

• Type [uint8]: Shall be set to 0x14.

*[RS\\_SOMEIPSD\\_00010\)](#page-9-0)*

*[SOMEIPSD\\_00010\)](#page-9-0)*

**IPv4 Multicast Option**

only UDP is supported.

*[SOMEIPSD\\_00003\)](#page-7-2)*

*[SOMEIPSD\\_00003\)](#page-7-2)*

layer 4 protocol.

c*[\(RS\\_SOMEIPSD\\_00003\)](#page-7-2)*

lows:

Type (=0x14)

0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31 bit offset Length (=0x0009) Reserved (=0x00)

**Figure 4.11: SOME/IP-SD IPv4 Multicast Option**

<span id="page-34-0"></span>**[PRS\_SOMEIPSD\_00329]** dThe server shall reference the IPv4 Multicast Option, which encodes the IPv4 Multicast Address and Port Number the server will send mul-

The IPv6 Multicast Option is used by the server to announce the IPv6 multicast address, the layer 4 protocol, and the port number the multicast events and multicast notifications events are sent to. For the transport layer protocol (ISO/OSI layer 4) cur-

<span id="page-34-1"></span>**[PRS\_SOMEIPSD\_00331]** dThe IPv6 Multicast Option shall use the Type 0x16.c*[\(RS\\_-](#page-7-2)*

<span id="page-34-2"></span>**[PRS\_SOMEIPSD\_00332]** dThe IPv6 Multicast Option shall specify the IPv6-Address, the transport layer protocol (ISO/OSI layer 4) used, and its Port Number.c*[\(RS\\_-](#page-7-2)*

<span id="page-34-3"></span>**[PRS\_SOMEIPSD\_00333]** dThe Format of the IPv6 Multicast Option shall be as fol-

• IPv6-Address [uint128]: Shall transport the multicast IP-Address as 16 Bytes.

• Transport Protocol (L4-Proto) [uint8]: Shall be set to the transport layer protocol

• Transport Protocol Port Number (L4-Port) [uint16]: Shall be set to the port of the

35 of 92 Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

(ISO/OSI layer 4) based on the IANA/IETF types (0x11: UDP).

SOME/IP-SD IPv6 Multicast Option shall be as shown in Figure [4.12.](#page-35-4)

<span id="page-34-4"></span>IPv4-Address [32bit]

Reserved (=0x00) L4-Proto (UDP//) Port Number

ticast events and notification events to.c*[\(RS\\_SOMEIPSD\\_00003\)](#page-7-2)*

**IPv6 Multicast Option**

*[SOMEIPSD\\_00003\)](#page-7-2)*

*[SOMEIPSD\\_00003\)](#page-7-2)*

layer 4 protocol.

c*[\(RS\\_SOMEIPSD\\_00003\)](#page-7-2)*

lows:

rently only UDP is supported.

• Length [uint16]: Shall be set to 0x0015.

• Discardable Flag [1 bit]: Shall be set to 0.

• Bit 1 to bit 7 are reserved and shall be 0.

• Reserved [uint8]: Shall be set to 0x00.

• Type [uint8]: Shall be set to 0x16.

AUTOSAR FO R20-11

Covered by Length

(incl. Reserved)

Type (=0x16)

0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31 bit offset Length (=0x0015) Reserved (=0x00)

**Figure 4.12: SOME/IP-SD IPv6 Multicast Option**

<span id="page-35-1"></span>**[PRS\_SOMEIPSD\_00545]** dThe IPv6 Multicast Option and not the IPv6 Endpoint Option shall be referenced by Subscribe Eventgroup Ack messages.c*[\(RS\\_SOMEIPSD\\_-](#page-7-2)*

<span id="page-35-0"></span>**[PRS\_SOMEIPSD\_00336]** dThe server shall reference the IPv6 Multicast Option, which encodes the IPv6 Multicast Address and Port Number the server will send mul-

The IPv4 SD Endpoint Option is used to transport the endpoint (i.e. IP-Address and Port) of the senders SD implementation. This is used to identify the SOME/IP-SD Instance even in cases in which the IP-Address and/or Port Number cannot be used.

This is used to identify the SOME/IP-SD Instance even in cases in which the IP-Address and/or Port Number cannot be used. A use case would be a proxy service

SOME/IP-SD IPv4 SD Endpoint Option is shown in Figure [4.13](#page-35-5)

<span id="page-35-5"></span>**Figure 4.13: SOME/IP-SD IPv4 SD Endpoint Option**

<span id="page-35-2"></span>**[PRS\_SOMEIPSD\_00547]** dThe IPv4 SD Endpoint Option shall be included in any SD

<span id="page-35-3"></span>**[PRS\_SOMEIPSD\_00650]** dThe IPv4 SD Endpoint Option shall only be included if the SOME/IP-SD message is transported over IPv4.c*[\(RS\\_SOMEIPSD\\_00006,](#page-8-0) [RS\\_-](#page-9-0)*

36 of 92 Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

discovery on one ECU which handles the multicast traffic for another ECU.

message up to 1 time.c*[\(RS\\_SOMEIPSD\\_00006,](#page-8-0) [RS\\_SOMEIPSD\\_00010\)](#page-9-0)*

<span id="page-35-4"></span>IPv6-Address [128bit]

Reserved (=0x00) L4-Proto (UDP/+) Port Number

ticast events and notification events to.c*[\(RS\\_SOMEIPSD\\_00003\)](#page-7-2)*

*[00003\)](#page-7-2)*

**Note:**

**IPv4 SD Endpoint Option**

*[SOMEIPSD\\_00010\)](#page-9-0)*

AUTOSAR FO R20-11

Covered by Length

(incl. Reserved)

<span id="page-36-5"></span>**[PRS\_SOMEIPSD\_00651]** dThe IPv4 SD Endpoint Option shall be the first option in

<span id="page-36-0"></span>**[PRS\_SOMEIPSD\_00548]** dThe IPv4 SD Endpoint Option shall not be referenced by

<span id="page-36-1"></span>**[PRS\_SOMEIPSD\_00549]** dIf the IPv4 SD Endpoint Option is included in the SD message, the receiving SD implementation shall use the content of this option instead of the Source IP Address and Source Port.c*[\(RS\\_SOMEIPSD\\_00006,](#page-8-0) [RS\\_SOMEIPSD\\_-](#page-9-0)*

This is important for answering the received SD message (e.g. Offer after Find or Subscribe after Offer or Subscribe Ack after Subscribe) as well as the reboot detection

<span id="page-36-2"></span>**[PRS\_SOMEIPSD\_00550]** dThe IPv4 SD Endpoint Option shall use the Type 0x24.c

<span id="page-36-3"></span>**[PRS\_SOMEIPSD\_00551]** dThe IPv4 SD Endpoint Option shall specify the IPv4- Address, the transport layer protocol (ISO/OSI layer 4) and Port Number of the sender

<span id="page-36-4"></span>**[PRS\_SOMEIPSD\_00552]** dThe Format of the IPv4 SD Endpoint Option shall be as

• IPv4-Address [uint32]: Shall transport the unicast IP-Address of SOME/IP-SD as

• Transport Protocol (L4-Proto) [uint8]: Shall be set to the transport layer protocol

• Transport Protocol Port Number (L4-Port) [uint16]: Shall be set to the transport

The Ipv6 SD Endpoint Option is used to transport the endpoint (i.e. IP-Address and Port) of the senders SD implementation. This is used to identify the SOME/IP-SD

37 of 92 Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

used for Service Discovery.c*[\(RS\\_SOMEIPSD\\_00006,](#page-8-0) [RS\\_SOMEIPSD\\_00010\)](#page-9-0)*

the options array, if existing.c*[\(RS\\_SOMEIPSD\\_00006,](#page-8-0) [RS\\_SOMEIPSD\\_00010\)](#page-9-0)*

any SD Entry.c*[\(RS\\_SOMEIPSD\\_00006,](#page-8-0) [RS\\_SOMEIPSD\\_00010\)](#page-9-0)*

(channel based on SD Endpoint Option and not out addresses).

*[\(RS\\_SOMEIPSD\\_00006,](#page-8-0) [RS\\_SOMEIPSD\\_00010\)](#page-9-0)*

• Length [uint16]: Shall be set to 0x0015.

• Discardable Flag [1 bit]: Shall be set to 0.

• Bit 1 to bit 7 are reserved and shall be 0.

• Reserved [uint8]: Shall be set to 0x00.

of SOME/IP-SD (currently: 0x11 UDP).

c*[\(RS\\_SOMEIPSD\\_00006,](#page-8-0) [RS\\_SOMEIPSD\\_00010\)](#page-9-0)*

layer port of SOME/IP-SD (currently: 30490).

• Type [uint8]: Shall be set to 0x24.

*[00010\)](#page-9-0)*

**Note:**

follows:

four Bytes.

**IPv6 SD Endpoint Option**

Instance even in cases in which the IP-Address and/or Port Number cannot be used.

A use case would be a proxy service discovery on one ECU which handles the multi-

<span id="page-37-7"></span>**Figure 4.14: SOME/IP-SD IPv6 SD Endpoint Option**

<span id="page-37-0"></span>**[PRS\_SOMEIPSD\_00554]** dThe IPv6 SD Endpoint Option may be included in any SD

<span id="page-37-6"></span>**[PRS\_SOMEIPSD\_00654]** dThe IPv6 SD Endpoint Option shall be the first option in

<span id="page-37-1"></span>**[PRS\_SOMEIPSD\_00555]** dThe IPv6 SD Endpoint Option shall not be referenced by

<span id="page-37-2"></span>**[PRS\_SOMEIPSD\_00556]** dIf the IPv6 SD Endpoint Option is included in the SD message, the receiving SD implementation shall use the content of this option instead of the Source IP Address and Source Port for answering this SD messages.c*[\(RS\\_-](#page-8-0)*

<span id="page-37-3"></span>**[PRS\_SOMEIPSD\_00557]** dThe IPv6 SD Endpoint Option shall use the Type 0x26.c

<span id="page-37-4"></span>**[PRS\_SOMEIPSD\_00558]** dThe IPv6 SD Endpoint Option shall specify the IPv6- Address, the transport layer protocol (ISO/OSI layer 4) and Port Number of the sender

<span id="page-37-5"></span>**[PRS\_SOMEIPSD\_00559]** dThe Format of the IPv6 SD Endpoint Option shall be as

• IPv6-Address [uint128]: Shall transport the unicast IP-Address of SOME/IP-SD

38 of 92 Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

used for Service Discovery.c*[\(RS\\_SOMEIPSD\\_00006,](#page-8-0) [RS\\_SOMEIPSD\\_00010\)](#page-9-0)*

the options array, if existing.c*[\(RS\\_SOMEIPSD\\_00006,](#page-8-0) [RS\\_SOMEIPSD\\_00010\)](#page-9-0)*

message up to 1 time.c*[\(RS\\_SOMEIPSD\\_00006,](#page-8-0) [RS\\_SOMEIPSD\\_00010\)](#page-9-0)*

any SD Entry.c*[\(RS\\_SOMEIPSD\\_00006,](#page-8-0) [RS\\_SOMEIPSD\\_00010\)](#page-9-0)*

*[SOMEIPSD\\_00006,](#page-8-0) [RS\\_SOMEIPSD\\_00010\)](#page-9-0)*

*[\(RS\\_SOMEIPSD\\_00006,](#page-8-0) [RS\\_SOMEIPSD\\_00010\)](#page-9-0)*

• Length [uint16]: Shall be set to 0x0015.

• Discardable Flag [1 bit]: Shall be set to 0.

• Bit 1 to bit 7 are reserved and shall be 0.

• Type [uint8]: Shall be set to 0x26.

as 16 Bytes.

SOME/IP-SD IPv6 SD Endpoint Option is shown in Figure [4.14](#page-37-7)

**Note:**

follows:

cast traffic for another ECU.

• Transport Protocol (L4-Proto) [uint8]: Shall be set to the transport layer protocol

• Transport Protocol Port Number (L4-Port) [uint16]: Shall be set to the transport

<span id="page-38-1"></span>**[PRS\_SOMEIPSD\_00350]** dThe Find Service entry type shall be used for finding service instances and shall only be sent if the current state of a service is unknown (no current Service Offer was received and is still valid).c*[\(RS\\_SOMEIPSD\\_00008,](#page-9-2) [RS\\_-](#page-12-0)*

<span id="page-38-2"></span>**[PRS\_SOMEIPSD\_00351]** dFind Service entries shall set the entry fields in the follow-

• Service ID shall be set to the Service ID of the service that shall be found.

• Instance ID shall be set to 0xFFFF, if all service instances shall be returned. It shall be set to the Instance ID of a specific service instance, if just a single service

• Major Version shall be set to 0xFF, that means that services with any version shall be returned. If set to value different than 0xFF, services with this specific major

• Minor Version shall be set to 0xFFFF FFFF, that means that services with any version shall be returned. If set to a value different to 0xFFFF FFFF, services

• TTL shall be set to the lifetime of the Find Service entry. After this lifetime the

• If TTL is set to 0xFFFFFF, the Find Service entry shall be considered valid until

<span id="page-38-3"></span>**[PRS\_SOMEIPSD\_00528]** dA sender shall not reference Endpoint Options nor Multicast Options in a Find Service Entry.c*[\(RS\\_SOMEIPSD\\_00008,](#page-9-2) [RS\\_SOMEIPSD\\_-](#page-13-0)*

39 of 92 Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

with this specific minor version shall be returned only.

Find Service entry shall be considered not existing.

• Reserved [uint8]: Shall be set to 0x00.

of SOME/IP-SD (currently: 0x11 UDP).

c*[\(RS\\_SOMEIPSD\\_00006,](#page-8-0) [RS\\_SOMEIPSD\\_00010\)](#page-9-0)*

• Type shall be set to 0x00 (FindService).

instance shall be returned.

version shall be returned only.

• TTL shall not be set to 0x000000

c*[\(RS\\_SOMEIPSD\\_00008,](#page-9-2) [RS\\_SOMEIPSD\\_00021\)](#page-12-0)*

the next reboot.

*[00025\)](#page-13-0)*

<span id="page-38-0"></span>**4.1.2.5 Service Entries**

**Find Service Entry**

*[SOMEIPSD\\_00021\)](#page-12-0)*

ing way:

layer port of SOME/IP-SD (currently: 30490).

<span id="page-39-4"></span>**[PRS\_SOMEIPSD\_00529]** dA receiver shall ignore Endpoint Options and Multicast Options in a Find Service Entry.c*[\(RS\\_SOMEIPSD\\_00013,](#page-10-1) [RS\\_SOMEIPSD\\_00025\)](#page-13-0)*

<span id="page-39-5"></span>**[PRS\_SOMEIPSD\_00530]** dOther Options (neither Endpoint nor Multicast Options), shall still be allowed to be used in a Find Service Entry.c*[\(RS\\_SOMEIPSD\\_00013,](#page-10-1)*

**[PRS\_SOMEIPSD\_00825]** dWhen receiving a FindService Entry the Service ID, Instance ID, Major Version, and Minor Version shall match exactly to the configured values to identify a Service Instance, except if "any values" are in the Entry (i.e. 0xFFFF for Service ID, 0xFFFF for Instance ID, 0xFF for Major Version, and 0xFFFFFFFF for

<span id="page-39-0"></span>**[PRS\_SOMEIPSD\_00355]** dThe Offer Service entry type shall be used to offer a ser-

<span id="page-39-1"></span>**[PRS\_SOMEIPSD\_00356]** dOffer Service entries shall set the entry fields in the fol-

• Instance ID shall be set to the Instance ID of the service instance that is offered.

• Major Version shall be set to the Major Version of the service instance that is

• Minor Version shall be set to the Minor Version of the service instance that is

• TTL shall be set to the lifetime of the service instance. After this lifetime the

• If TTL is set to 0xFFFFFF, the Offer Service entry shall be considered valid until

• TTL shall not be set to 0x000000 since this is considered to be the Stop Offer

<span id="page-39-2"></span>**[PRS\_SOMEIPSD\_00357]** dOffer Service entries shall always reference at least an IPv4 or IPv6 Endpoint Option to signal how the service is reachable.c*[\(RS\\_-](#page-10-1)*

<span id="page-39-3"></span>**[PRS\_SOMEIPSD\_00358]** dFor each Transport Layer Protocol needed for the service (i.e. UDP and/or TCP) an IPv4 Endpoint option shall be added if IPv4 is supported.c

40 of 92 Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

• Service ID shall be set to the Service ID of the service instance offered.

vice to other communication partners.c*[\(RS\\_SOMEIPSD\\_00013\)](#page-10-1)*

service instance shall considered not been offered.

c*[\(RS\\_SOMEIPSD\\_00013,](#page-10-1) [RS\\_SOMEIPSD\\_00025\)](#page-13-0)*

*[\(RS\\_SOMEIPSD\\_00013,](#page-10-1) [RS\\_SOMEIPSD\\_00025\)](#page-13-0)*

*[SOMEIPSD\\_00013,](#page-10-1) [RS\\_SOMEIPSD\\_00025\)](#page-13-0)*

• Type shall be set to 0x01 (OfferService).

*[RS\\_SOMEIPSD\\_00025\)](#page-13-0)*

Minor Version.)c*()*

**Offer Service Entry**

lowing way:

offered.

offered.

the next reboot.

Service Entry.

<span id="page-40-1"></span>**[PRS\_SOMEIPSD\_00359]** dFor each Transport Layer Protocol needed for the service (i.e. UDP and/or TCP) an IPv6 Endpoint option shall be added if IPv6 is supported.c

**[PRS\_SOMEIPSD\_00826]** dWhen receiving the initial OfferService Entry the Service ID, Instance ID, Major Version and Minor Version shall match exactly to the configured values to identify a Service Instance, except if "any values" are in the service configu-

**[PRS\_SOMEIPSD\_00827]** dWhen receiving a subsequent OfferService Entry or a StopOfferService Entry the Service ID, Instance ID, Major Version shall match exactly

<span id="page-40-2"></span>**[PRS\_SOMEIPSD\_00363]** dThe Stop Offer Service entry type shall be used to stop

<span id="page-40-3"></span>**[PRS\_SOMEIPSD\_00364]** dStop Offer Service entries shall set the entry fields exactly

Table [4.1](#page-40-4) shall show the SOME/IP-SD Option types in relation to Entry types which are

c*[\(RS\\_SOMEIPSD\\_00025,](#page-13-0) [RS\\_SOMEIPSD\\_00008,](#page-9-2) [RS\\_SOMEIPSD\\_00013,](#page-10-1) [RS\\_-](#page-10-2)*

**Endpoint Multicast Configuration Load Balanc-**

0-2 0 0-1 0-1

0-2 0 0-1 0-1

0 0-1 0-1 0-1

0 0 0-1 0-1

**Table 4.1: Allowed Option Types for Entry Types**

41 of 92 Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

**ing**

<span id="page-40-4"></span>*[SOMEIPSD\\_00014,](#page-10-2) [RS\\_SOMEIPSD\\_00015,](#page-11-0) [RS\\_SOMEIPSD\\_00016\)](#page-12-1)*

**FindService** 0 0 0-1 0-1 **OfferService** 1-2 0 0-1 0-1 **StopOffer Service** 1-2 0 0-1 0-1

ration (i.e. 0xFFFF for Instance ID and 0xFFFFFFFF for Minor Version.)c*()*

to the values in the initial OfferService entry to identify a Service Instance.c*()*

*[\(RS\\_SOMEIPSD\\_00013,](#page-10-1) [RS\\_SOMEIPSD\\_00025\)](#page-13-0)*

offering service instances.c*[\(RS\\_SOMEIPSD\\_00014\)](#page-10-2)*

like the Offer Service entry they are stopping, except:

• TTL shall be set to 0x000000.

**Stop Offer Service Entry**

c*[\(RS\\_SOMEIPSD\\_00014\)](#page-10-2)*

**Usage of Options in Entries**

<span id="page-40-0"></span>**[PRS\_SOMEIPSD\_00583]** d

**Subscribe Event-**

**Subscribe Event-**

**Subscribe Event-**

**StopSubscribe Eventgroup**

**group**

**groupAck**

**groupNack**

allowed:

<span id="page-41-0"></span>**4.1.2.6 Endpoint Handling for Services and Events**

using TCP.c*[\(RS\\_SOMEIPSD\\_00013,](#page-10-1) [RS\\_SOMEIPSD\\_00025\)](#page-13-0)*

same time.c*[\(RS\\_SOMEIPSD\\_00013,](#page-10-1) [RS\\_SOMEIPSD\\_00025\)](#page-13-0)*

or UDP is used.c*[\(RS\\_SOMEIPSD\\_00013,](#page-10-1) [RS\\_SOMEIPSD\\_00025\)](#page-13-0)*

The referenced Endpoint Options of the Offer Service entries denotes the

*[\(RS\\_SOMEIPSD\\_00013,](#page-10-1) [RS\\_SOMEIPSD\\_00025\)](#page-13-0)*

*[SOMEIPSD\\_00013,](#page-10-1) [RS\\_SOMEIPSD\\_00025\)](#page-13-0)*

*[SOMEIPSD\\_00013,](#page-10-1) [RS\\_SOMEIPSD\\_00025\)](#page-13-0)*

*[SOMEIPSD\\_00025\)](#page-13-0)*

over TCP and UDP.

**Service Endpoints**

<span id="page-41-8"></span>**[PRS\_SOMEIPSD\_00476]** dThe Service Discovery shall overwrite IP Addresses and Port Numbers with those transported in Endpoint and Multicast Options if the statically configured values are different from those in these options.c*[\(RS\\_SOMEIPSD\\_00025\)](#page-13-0)*

<span id="page-41-1"></span>**[PRS\_SOMEIPSD\_00360]** dThe IP addresses and port numbers of the Endpoint Options shall also be used for transporting events and notification events.c*[\(RS\\_-](#page-10-1)*

<span id="page-41-2"></span>**[PRS\_SOMEIPSD\_00361]** dIn case of UDP the endpoint option shall be used for the source address and the source port of the events and notification events, it is also the address the client can send method requests to.c*[\(RS\\_SOMEIPSD\\_00013,](#page-10-1) [RS\\_-](#page-13-0)*

<span id="page-41-3"></span>**[PRS\_SOMEIPSD\_00362]** dIn case of TCP the endpoint option shall be used for the IP address and port the client needs to open a TCP connection in order to receive events

<span id="page-41-6"></span>**[PRS\_SOMEIPSD\_00801]** dSOME/IP shall allow services to use UDP and TCP at the

<span id="page-41-7"></span>**[PRS\_SOMEIPSD\_00802]** dWhich message is sent by which underlying transport protocol shall be determined by configuration: A Service can use UDP and TCP endpoints at the same time. But per element of the service it shall to be configured whether TCP

Note: It needs to be restricted in the configuration which methods and which events are provided over TCP/UDP. This also means that the same event can not be provided

• IP Address and Port Numbers the service instance is reachable at the server.

<span id="page-41-4"></span>**[PRS\_SOMEIPSD\_00480]** dEvents of this service instance shall not be sent from any other Endpoints than those given in the Endpoint Options of the Offer Service entries.c

<span id="page-41-5"></span>**[PRS\_SOMEIPSD\_00481]** dIf an ECU offers multiple service instances, SOME/IP messages of these service instances shall be differentiated by the information transported in the Endpoint Options referenced by the Offer Service entries.c*[\(RS\\_-](#page-10-1)*

42 of 92 Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

• IP Address and Port Numbers the service instance sends the events from.

<span id="page-42-0"></span>**[PRS\_SOMEIPSD\_00484]** dThe Endpoint Options referenced in the Subscribe Eventgroup entries shall also be used to send unicast UDP or TCP SOME/IP events for this

Thus the Endpoint Options referenced in the Subscribe Eventgroup entries are the IP

<span id="page-42-1"></span>**[PRS\_SOMEIPSD\_00486]** dTCP events are transported using the TCP connection the client has opened to the server before sending the Subscribe Eventgroup entry. See

<span id="page-42-2"></span>**[PRS\_SOMEIPSD\_00487]** dThe initial events shall be transported using unicast from

<span id="page-42-3"></span>**[PRS\_SOMEIPSD\_00488]** dSubscribe Eventgroup Ack entries shall reference up to 1 Multicast Option for the Internet Protocol used (IPv4 or IPv6).c*[\(RS\\_SOMEIPSD\\_-](#page-11-0)*

<span id="page-42-4"></span>**[PRS\_SOMEIPSD\_00489]** dThe Multicast Option shall be set to UDP as transport pro-

<span id="page-42-5"></span>**[PRS\_SOMEIPSD\_00490]** dThe client shall open the Endpoint specified in the Multicast Option referenced by the Subscribe Eventgroup Ack entry as fast as possible to

Example: Figure [4.15](#page-43-5) shows an example with the different Endpoint and a Multicast

• The Server offers the Service Instance on Server UDP-Endpoint SU and Server

• The Client sends a Subscribe Eventgroup entry with Client UDP-Endpoint CU

• The Server answers with a Subscribe Eventgroup Ack entry with Multicast MU

• For TCP this would be: Request dyn to ST and RESPONSE from ST to CT

43 of 92 Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

• Request is sent from CU to SU and Response from SU to CU

• The Server sends a Unicast UDP Event: SU to CU

• The Server sends a Unicast TCP Event: ST to CT

• The Server sends a Multicast UDP Event: SU to MU

not miss multicast events.c*[\(RS\\_SOMEIPSD\\_00015,](#page-11-0) [RS\\_SOMEIPSD\\_00025\)](#page-13-0)*

Service Instance.c*[\(RS\\_SOMEIPSD\\_00015,](#page-11-0) [RS\\_SOMEIPSD\\_00025\)](#page-13-0)*

Chapter [4.1.2.4.](#page-30-4)c*[\(RS\\_SOMEIPSD\\_00015,](#page-11-0) [RS\\_SOMEIPSD\\_00025\)](#page-13-0)*

Server to Client.c*[\(RS\\_SOMEIPSD\\_00015,](#page-11-0) [RS\\_SOMEIPSD\\_00025\)](#page-13-0)*

tocol.c*[\(RS\\_SOMEIPSD\\_00015,](#page-11-0) [RS\\_SOMEIPSD\\_00025\)](#page-13-0)*

Address and the Port Numbers on the client side.

**Eventgroup Endpoints**

*[00015,](#page-11-0) [RS\\_SOMEIPSD\\_00025\)](#page-13-0)*

TCP-Endpoint ST

• The Client opens a TCP connection

Then the following operations happen:

(unicast) and a Client TCP-Endpoint CT.

• The Client calls a method on the Server

Option:

Keep in mind that Multicast Endpoints use a Multicast IP Address on the receiver side,

<span id="page-43-5"></span>**Figure 4.15: Publish/Subscribe Example for Endpoint Options and the usage of ports**

<span id="page-43-1"></span>**[PRS\_SOMEIPSD\_00600]** dAll SD Messages shall be sent to SD\_PORT.c*[\(RS\\_-](#page-7-3)*

<span id="page-43-2"></span>**[PRS\_SOMEIPSD\_00601]** dSD\_PORT shall be used as the source port for SD Uni-

<span id="page-43-3"></span>**[PRS\_SOMEIPSD\_00602]** dAll unicast SD messages should have SD\_PORT as destination port unless the SD Endpoint Option defines a different port.c*[\(RS\\_SOMEIPSD\\_-](#page-7-4)*

<span id="page-43-4"></span>**[PRS\_SOMEIPSD\_00603]** dAll SD multicast messages shall be sent using the

Using the previously specified header format, different entries and messages consisting of one or more entries can be built. The specific entries and their header layouts

44 of 92 Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

cast/Multicast Messages.c*[\(RS\\_SOMEIPSD\\_00002,](#page-7-4) [RS\\_SOMEIPSD\\_00003\)](#page-7-2)*

SD\_MULTICAST\_IP.c*[\(RS\\_SOMEIPSD\\_00003,](#page-7-2) [RS\\_SOMEIPSD\\_00022\)](#page-13-1)*

<span id="page-43-0"></span>**4.1.3 Service Discovery Messages**

are explained in the following sections.

*[SOMEIPSD\\_00001\)](#page-7-3)*

*[00002\)](#page-7-4)*

i.e. the client, and TCP cannot be used for Multicast communication.

<span id="page-44-1"></span>**[PRS\_SOMEIPSD\_00385]** dThe Subscribe Eventgroup entry type shall be used to

<span id="page-44-2"></span>**[PRS\_SOMEIPSD\_00386]** dSubscribe Eventgroup entries shall set the entry fields in

• Service ID shall be set to the Service ID of the service instance that includes the

• Instance ID shall be set to the Instance ID of the service instance that includes

• Major Version shall be set to the Major Version of the service instance of the

• Eventgroup ID shall be set to the Eventgroup ID of the eventgroup subscribed to.

**–** If set to 0xFFFFFF, the Subscribe Eventgroup entry shall be considered valid

**–** TTL shall not be set to 0x000000 since this is considered to be the Stop

• Initial Data Requested Flag shall be set to 1, if the client sends the first subscribe

• Counter shall be used to differentiate between parallel subscribes to the same eventgroup of the same service (only difference in endpoint). If not used, set to

<span id="page-44-3"></span>**[PRS\_SOMEIPSD\_00387]** dSubscribe Eventgroup entries shall reference either up to two IPv4 or up to two IPv6 Endpoint Options (one for UDP, one for TCP).c*[\(RS\\_-](#page-11-0)*

If the server uses only IP multicast for event transmission over UDP the Subscribe

If the server transmits initial events for an Eventgroup the Subscribe Eventgroup entry shall reference an according Endpoint Option because of [\[PRS\\_SOMEIPSD\\_00487\]](#page-42-2).

45 of 92 Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

Eventgroup entry does not need to reference a UDP Endpoint Option.

in sequence to trigger the sending of initial events. Set to 0 otherwise.

<span id="page-44-0"></span>**4.1.3.1 Eventgroup Entry**

the following way:

0x0.

c*[\(RS\\_SOMEIPSD\\_00015\)](#page-11-0)*

**Subscribe Eventgroup Entry**

eventgroup subscribed to.

eventgroup subscribed to.

the eventgroup subscribed to.

until the next reboot.

Offer Service Entry.

• Reserved2 shall be set to three 0 bits.

*[SOMEIPSD\\_00015,](#page-11-0) [RS\\_SOMEIPSD\\_00025\)](#page-13-0)* **Note:**

subscribe to an eventgroup.c*[\(RS\\_SOMEIPSD\\_00015\)](#page-11-0)*

• Type shall be set to 0x06 (SubscribeEventgroup).

• TTL shall be set to the lifetime of the subscription.

• Reserved shall be set to 0x00 until further notice.

<span id="page-45-4"></span>**[PRS\_SOMEIPSD\_00828]** dWhen receiving a SubscribeEventgroup or StopSubscribeEventgroup the Service ID, Instance ID, Eventgroup ID, and Major Version shall match exactly to the configured values to identify an Eventgroup of a Service Instance.c

<span id="page-45-3"></span>**[PRS\_SOMEIPSD\_00810]** dIf the server receives a Subscribe Eventgroup entry without a UDP Endpoint Option (see [\[PRS\\_SOMEIPSD\\_00387\]](#page-44-3)) and the MulticastThreshold for the EventGroup is not configured with value 1 then SubscribeEventGroupNack shall be sent back to the client.c*[\(RS\\_SOMEIPSD\\_00015,](#page-11-0) [RS\\_SOMEIPSD\\_00025\)](#page-13-0)*

<span id="page-45-5"></span>**[PRS\_SOMEIPSD\_00388]** dThe Stop Subscribe Eventgroup entry type shall be used

<span id="page-45-6"></span>**[PRS\_SOMEIPSD\_00389]** dStop Subscribe Eventgroup entries shall set the entry

<span id="page-45-7"></span>**[PRS\_SOMEIPSD\_00574]** dA Stop Subscribe Eventgroup Entry shall reference the same options the Subscribe Eventgroup Entry referenced. This includes but is not

**Subscribe Eventgroup Acknowledgement (Subscribe Eventgroup Ack) Entry**

<span id="page-45-0"></span>**[PRS\_SOMEIPSD\_00390]** dThe Subscribe Eventgroup Acknowledgment entry type shall be used to indicate that Subscribe Eventgroup entry was accepted.c*[\(RS\\_-](#page-11-0)*

<span id="page-45-1"></span>**[PRS\_SOMEIPSD\_00391]** dSubscribe Eventgroup Acknowledgment entries shall set

• Service ID, Instance ID, Major Version, Eventgroup ID, TTL, Reserved, Initial Data Requested Flag, Reserved2, and Counter shall be the same value as in the Sub-

<span id="page-45-2"></span>**[PRS\_SOMEIPSD\_00392]** dSubscribe Eventgroup Ack entries referencing events and notification events that are transported via multicast shall reference an IPv4 Multicast

**[PRS\_SOMEIPSD\_00829]** dWhen receiving a SubscribeEventgroupAck or SubscribeEventgroupNack the Service ID, Instance ID, Eventgroup ID, and Major Ver-

46 of 92 Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

fields exactly like the Subscribe Eventgroup entry they are stopping, except:

limited to Endpoint and Configuration options.c*[\(RS\\_SOMEIPSD\\_00017\)](#page-12-2)*

• Type shall be set to 0x07 (SubscribeEventgroupAck).

Option and/or and IPv6 Multicast Option.c*[\(RS\\_SOMEIPSD\\_00015\)](#page-11-0)*

scribe Eventgroup that is being answered.

*[\(RS\\_SOMEIPSD\\_00015,](#page-11-0) [RS\\_SOMEIPSD\\_00025\)](#page-13-0)*

to stop subscribing to eventgroups.c*[\(RS\\_SOMEIPSD\\_00017\)](#page-12-2)*

**Stop Subscribe Eventgroup Entry**

• TTL shall be set to 0x000000.

c*[\(RS\\_SOMEIPSD\\_00017\)](#page-12-2)*

*[SOMEIPSD\\_00015\)](#page-11-0)*

c*[\(RS\\_SOMEIPSD\\_00015\)](#page-11-0)*

the entry fields in the following way:

sion shall match exactly to the corresponding SubscribeEventgroup Entry to identify

**Subscribe Eventgroup Negative Acknowledgement (Subscribe Eventgroup**

<span id="page-46-0"></span>**[PRS\_SOMEIPSD\_00393]** dThe Subscribe Eventgroup Negative Acknowledgment entry type shall be used to indicate that Subscribe Eventgroup entry was NOT accepted.c

<span id="page-46-1"></span>**[PRS\_SOMEIPSD\_00394]** dSubscribe Eventgroup Negative Acknowledgment entries

• Service ID, Instance ID, Major Version, Eventgroup ID, Counter, and Reserved

<span id="page-46-3"></span>**[PRS\_SOMEIPSD\_00566]** dReasons to not accept a Subscribe Eventgroup include

<span id="page-46-2"></span>**[PRS\_SOMEIPSD\_00527]** dWhen the client receives a SubscribeEventgroupNack as answer on a SubscribeEventgroup for which a TCP connection is required, the client shall check the TCP connection and shall restart the TCP connection if needed.c*[\(RS\\_-](#page-11-0)*

The server might have lost the TCP connection and the client has not.

• Checking whether data is received for e.g. other Eventgroups.

• Sending out a Magic Cookie message and waiting for the TCP ACK.

47 of 92 Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

Checking the TCP connection might include the following:

• Reestablishing the TCP connection.

• Combination of Service ID, Instance ID, Eventgroup ID, and Major Version is un-

shall be the same value as in the Subscribe that is being answered.

an Eventgroup of a Service Instance.c*()*

shall set the entry fields in the following way:

• The TTL shall be set to 0x000000.

• Resource problems at the Server

• Type shall be set to 0x07 (SubscribeEventgroupAck).

• Required TCP-connection was not opened by client

• Problems with the references options occurred

**Nack) Entry**

*[\(RS\\_SOMEIPSD\\_00015\)](#page-11-0)*

c*[\(RS\\_SOMEIPSD\\_00015\)](#page-11-0)*

c*[\(RS\\_SOMEIPSD\\_00015\)](#page-11-0)*

*[SOMEIPSD\\_00015\)](#page-11-0)*

Rational:

(but are not limited to):

known

<span id="page-47-0"></span>**4.1.4 Service Discovery Communication Behavior**

• Multiple entries of different service instances

have at least these three phases in regard to sending entries:

EventGroup entries ... a.s.o.)

c*[\(RS\\_SOMEIPSD\\_00025\)](#page-13-0)*

<span id="page-47-1"></span>**4.1.4.1 Startup Behavior**

• Initial Wait Phase

• Repetition Phase

c*[\(RS\\_SOMEIPSD\\_00025\)](#page-13-0)*

*[RS\\_SOMEIPSD\\_00012\)](#page-10-3)*

known (no finds needed anymore).

• Main Phase

**Note:**

*[00012\)](#page-10-3)*

**Note:**

cation requires it.

same time. E.g.:

<span id="page-47-5"></span>**[PRS\_SOMEIPSD\_00800]** dSOME/IP Service Discovery shall reduce the number of Service Discovery messages by packing entries together, if they can be sent at the

• Mulitple entries of different types (e.g. Offer entries, answers of Subscribed

<span id="page-47-4"></span>**[PRS\_SOMEIPSD\_00395]** dFor each Service Instance the Service Discovery shall

An actual implemented state machine will need more than just states for these three phases. E.g. local services can be still down and remote services can be already

<span id="page-47-3"></span>**[PRS\_SOMEIPSD\_00397]** dThe service discovery shall enter the Initial Wait Phase for a client service instance when the link on the interface needed for this service instance is up and the client service is requested by the application.c*[\(RS\\_SOMEIPSD\\_00025,](#page-13-0)*

<span id="page-47-2"></span>**[PRS\_SOMEIPSD\_00133]** dThe service discovery shall enter the Initial Wait Phase for a server service instance when the link on the interface needed for this service instance is up and the server service is available.c*[\(RS\\_SOMEIPSD\\_00025,](#page-13-0) [RS\\_SOMEIPSD\\_-](#page-10-3)*

Systems has started means here the needed applications and possible external sensors and actuators as well. Basically the functionality needed by this service instance has to be ready to offer a service and finding a service is applicable after some appli-

48 of 92 Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

It is possible that the link is up but the service is not yet available on server side

<span id="page-48-0"></span>**[PRS\_SOMEIPSD\_00399]** dThe Service Discovery shall wait based on the INI-TIAL\_DELAY after entering the Initial Wait Phase and before sending the first mes-

<span id="page-48-1"></span>**[PRS\_SOMEIPSD\_00400]** dINITIAL\_DELAY shall be defined as a minimum and a

<span id="page-48-2"></span>**[PRS\_SOMEIPSD\_00401]** dThe wait time shall be determined by choosing a random value between the minimum and maximum of INITIAL\_DELAY.c*[\(RS\\_SOMEIPSD\\_-](#page-13-0)*

<span id="page-48-12"></span>**[PRS\_SOMEIPSD\_00804]** dThe Service Discovery shall use the same random value, if ClientService and ServerService reference the same ClientServiceTimer and ServerServiceTimer, respectively, and if it its ensured that the referencing ClientServiceS and ServerServiceS, respectively, are requested and released in the same point in

<span id="page-48-13"></span>**[PRS\_SOMEIPSD\_00805]** dThe Service Discovery shall use different random values per ClientService and ServerService, if the ClientServices and ServerService referencing their own ClientServiceTimer and ServerServiceTimer, respectively. Thus, if a ClientService or ServerSerivce enters the Initial Wait Phase, they shall use an individual calculated random value within the Initial Wait Phase.c*[\(RS\\_SOMEIPSD\\_00025\)](#page-13-0)*

<span id="page-48-3"></span>**[PRS\_SOMEIPSD\_00404]** dAfter sending the first message the Repetition Phase of this Service Instance/these Service Instances is entered.c*[\(RS\\_SOMEIPSD\\_00025\)](#page-13-0)*

<span id="page-48-4"></span>**[PRS\_SOMEIPSD\_00405]** dThe Service Discovery shall wait in the Repetitions Phase

<span id="page-48-5"></span>**[PRS\_SOMEIPSD\_00406]** dAfter each message sent in the Repetition Phase the de-

<span id="page-48-6"></span>**[PRS\_SOMEIPSD\_00407]** dThe Service Discovery shall send out only up to REPETI-

<span id="page-48-7"></span>**[PRS\_SOMEIPSD\_00408]** dSending Find entries shall be stopped after receiving the corresponding Offer entries by jumping to the Main Phase in which no Find entries are

<span id="page-48-8"></span>**[PRS\_SOMEIPSD\_00409]** dIf REPETITIONS\_MAX is set to 0, the Repetition Phase shall be skipped and the Main Phase is entered for the Service Instance after the Initial

<span id="page-48-9"></span>**[PRS\_SOMEIPSD\_00410]** dAfter the Repetition Phase the Main Phase is being en-

<span id="page-48-10"></span>**[PRS\_SOMEIPSD\_00411]** dAfter entering the Main Phase, the provider shall wait 1\*CYCLIC\_OFFER\_DELAY before sending the first offer entry message.c*[\(RS\\_-](#page-13-0)*

<span id="page-48-11"></span>**[PRS\_SOMEIPSD\_00412]** dIn the Main Phase Offer Messages shall be sent cyclically

49 of 92 Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

if a CYCLIC\_OFFER\_DELAY is configured.c*[\(RS\\_SOMEIPSD\\_00025\)](#page-13-0)*

TIONS\_MAX entries during the Repetition Phase.c*[\(RS\\_SOMEIPSD\\_00025\)](#page-13-0)*

based on REPETITIONS\_BASE\_DELAY.c*[\(RS\\_SOMEIPSD\\_00025\)](#page-13-0)*

sages for the Service Instance.c*[\(RS\\_SOMEIPSD\\_00025\)](#page-13-0)*

maximum delay.c*[\(RS\\_SOMEIPSD\\_00025\)](#page-13-0)*

time.c*[\(RS\\_SOMEIPSD\\_00025\)](#page-13-0)*

lay is doubled.c*[\(RS\\_SOMEIPSD\\_00025\)](#page-13-0)*

sent.c*[\(RS\\_SOMEIPSD\\_00025\)](#page-13-0)*

*[SOMEIPSD\\_00025\)](#page-13-0)*

Wait Phase.c*[\(RS\\_SOMEIPSD\\_00025\)](#page-13-0)*

tered for a Service Instance.c*[\(RS\\_SOMEIPSD\\_00025\)](#page-13-0)*

*[00025\)](#page-13-0)*

<span id="page-49-1"></span>**[PRS\_SOMEIPSD\_00413]** dAfter a message for a specific Service Instance the Service Discovery waits for 1\*CYCLIC\_OFFER\_DELAY before sending the next message

<span id="page-49-2"></span>**[PRS\_SOMEIPSD\_00415]** dFor Find entries (Find Service and Find Eventgroup) no

<span id="page-49-7"></span>**[PRS\_SOMEIPSD\_00582]** dSubscribe EventGroup Entries shall be triggered by Offer

Repetition Phase (REPETITIONS\_BASE\_DELAY=100ms, REPETITIONS\_MAX=2):

Main Phase (as long message is active and CYCLIC\_OFFER\_DELAY is defined):

<span id="page-49-4"></span>**[PRS\_SOMEIPSD\_00417]** dThe Service Discovery shall delay answers to entries that were received in multicast SOME/IP-SD messages using the configuration item RE-

<span id="page-49-5"></span>**[PRS\_SOMEIPSD\_00419]** dThe REQUEST\_RESPONSE\_DELAY shall not apply if unicast messages are answered with unicast messages.c*[\(RS\\_SOMEIPSD\\_00025\)](#page-13-0)*

<span id="page-49-6"></span>**[PRS\_SOMEIPSD\_00420]** dREQUEST\_RESPONSE\_DELAY shall be specified by a

50 of 92 Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

QUEST\_RESPONSE\_DELAY. This is valid for the following two cases:

• Subscribe entry (unicast) after received offer entry (multicast)

minimum and a maximum.c*[\(RS\\_SOMEIPSD\\_00025\)](#page-13-0)*

• Offer entry (unicast or multicast) after received find entry (multicast)

cyclic messages are allowed in Main Phase.c*[\(RS\\_SOMEIPSD\\_00025\)](#page-13-0)*

• Wait for random\_delay in Range(INITIAL\_DELAY\_MIN, \_MAX)

• Send message (Find Service and Offer Service entries)

• Send message (Find Service and Offer Service entries)

• Send message (Find Service and Offer Service entries)

for this Service Instance.c*[\(RS\\_SOMEIPSD\\_00025\)](#page-13-0)*

<span id="page-49-3"></span>**[PRS\_SOMEIPSD\_00416]** dExample:

<sup>0</sup> ∗ 100ms

<sup>1</sup> ∗ 100ms

c*[\(RS\\_SOMEIPSD\\_00025\)](#page-13-0)*

c*[\(RS\\_SOMEIPSD\\_00025\)](#page-13-0)*

• Wait CYCLIC\_OFFER\_DELAY

<span id="page-49-0"></span>**4.1.4.2 Server Answer Behavior**

• Send message (Offer Service entries)

Initial Wait Phase:

• Wait 2

• Wait 2

entries, which are sent cyclically.c*[\(RS\\_SOMEIPSD\\_00025\)](#page-13-0)*

<span id="page-50-7"></span>**[PRS\_SOMEIPSD\_00421]** dThe actual delay shall be randomly chosen between minimum and maximum of REQUEST\_RESPONSE\_DELAY.c*[\(RS\\_SOMEIPSD\\_00025\)](#page-13-0)*

<span id="page-50-8"></span>**[PRS\_SOMEIPSD\_00422]** dFor basic implementations all Find Service entries shall be answered with Offer Service entries transported using unicast.c*[\(RS\\_SOMEIPSD\\_-](#page-13-0)*

<span id="page-50-9"></span>**[PRS\_SOMEIPSD\_00423]** dFor optimization purpose the following behaviors shall be

• Find messages received with the Unicast Flag set to 1 in main phase, shall be answered with a unicast response if the last offer was sent less than 1/2

• Find messages received with the Unicast Flag set to 1 in main phase, shall be answered with a multicast RESPONSE if the last offer was sent 1/2

• Find messages received with Unicast Flag set to 0 (multicast), shall be ignored.

<span id="page-50-1"></span>**[PRS\_SOMEIPSD\_00427]** dWhen a server service instance of an ECU is in the Repetition and Main Phase and is being stopped, a Stop Offer Service entry shall be sent

<span id="page-50-5"></span>**[PRS\_SOMEIPSD\_00751]** dWhen the link goes down for a server service instance in the Initial Wait Phase, Repetition Phase or Main Phase, the service discovery shall enter the Initial Wait Phase when the link is up again and the service is still available.c

<span id="page-50-6"></span>**[PRS\_SOMEIPSD\_00752]** dWhen the link goes down for a client service instance in the Initial Wait Phase, Repetition Phase or Main Phase, the service discovery shall enter the Initial Wait Phase when the link is up again and the service is still requested.c

<span id="page-50-2"></span>**[PRS\_SOMEIPSD\_00428]** dWhen a server sends out a Stop Offer Service entry all subscriptions for this service instance shall be deleted on the server side.c*[\(RS\\_-](#page-12-2)*

<span id="page-50-3"></span>**[PRS\_SOMEIPSD\_00429]** dWhen a client receives a Stop Offer Service entry all subscriptions for this service instance shall be deleted on the client side.c*[\(RS\\_-](#page-12-2)*

<span id="page-50-4"></span>**[PRS\_SOMEIPSD\_00430]** dWhen a client receives a Stop Offer Service entry, the client shall not send out Find Service entries but wait for Offer Service entry or change of status (application, network management, Ethernet link, or similar).c*[\(RS\\_-](#page-12-2)*

51 of 92 Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

*[00025\)](#page-13-0)*

supported as option:

c*[\(RS\\_SOMEIPSD\\_00025\)](#page-13-0)*

*[\(RS\\_SOMEIPSD\\_00017\)](#page-12-2)*

*[\(RS\\_SOMEIPSD\\_00017\)](#page-12-2)*

*[SOMEIPSD\\_00017\)](#page-12-2)*

*[SOMEIPSD\\_00017\)](#page-12-2)*

*[SOMEIPSD\\_00017\)](#page-12-2)*

<span id="page-50-0"></span>**4.1.4.3 Shutdown Behavior**

CYCLIC\_OFFER\_DELAY ago.

CYCLIC\_OFFER\_DELAY or longer ago.

out.c*[\(RS\\_SOMEIPSD\\_00017,](#page-12-2) [RS\\_SOMEIPSD\\_00012\)](#page-10-3)*

<span id="page-51-1"></span>**[PRS\_SOMEIPSD\_00431]** dWhen a client service instance of an ECU is in the Main Phase and is being stopped (i.e. the service instance is released), the SD shall send out Stop Subscribe Eventgroup entries for all subscribed Eventgroups.c*[\(RS\\_-](#page-12-2)*

<span id="page-51-2"></span>**[PRS\_SOMEIPSD\_00432]** dWhen the whole ECUs is being shut down Stop Offer Service entries shall be sent out for all service entries and Stop Subscribe Eventgroup

<span id="page-51-3"></span>**[PRS\_SOMEIPSD\_00433]** dIn this section the state machines of the client and server

<span id="page-51-4"></span>**[PRS\_SOMEIPSD\_00434]** dSOME/IP Service State Machine Server is described as

Initial entry points of SD Server State Machine(Service) are inside the follow-

Transitions inside SD Server State Machine(Service) are defined as follows:

52 of 92 Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

States inside SD Server State Machine(Service) are defined as follows:

*[SOMEIPSD\\_00017\)](#page-12-2)*

<span id="page-51-0"></span>**4.1.4.4 State Machines**

follows:

ing states:

are shown.c*[\(RS\\_SOMEIPSD\\_00025\)](#page-13-0)*

**–** Not Ready

**–** Ready

**–** Ready

entries for Eventgroups.c*[\(RS\\_SOMEIPSD\\_00017\)](#page-12-2)*

• SD Server State Machine(Service)

∗ Initial Wait Phase

· Timer Set

∗ Repetition Phase

· Timer Set

· Timer Set

• SD Server State Machine(Service)

∗ Initial Wait Phase

∗ Repetition Phase

∗ Main Phase

∗ Main Phase

FROM entry point SD Server State Machine(Service)

FROM entry point SD Server State Machine(Service)

tus==up\_and\_configured and service-status==up]

WITH [ifstatus!=up\_and\_configured or service-status==down]

WITH [ifstatus==up\_and\_configured or service-status==up]

WITH if-status-changed() or service-status-changed() [ifsta-

WITH if-status-changed [ifstatus!=up\_and\_configured] /clearAll-

WITH service-status==down /clearAllTimers() send(StopOfferSer-

WITH receive(FindService) /waitAndSend(OfferService) ResetTimer

WITH Timer expired [run<REPETITIONS\_MAX] /send(OfferService)

53 of 92 Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

TO Not Ready

TO Not Ready

FROM Not Ready

TO Ready

FROM Ready TO Not Ready

Timers()

vice)

FROM Ready TO Not Ready

FROM TimerSet

FROM TimerSet

FROM TimerSet

FROM TimerSet

TO Main Phase

TO TimerSet

TO TimerSet

()

OF Repetition Phase

OF Repetition Phase

OF Repetition Phase

OF Repetition Phase

OF Repetition Phase

OF Initial Wait Phase TO Repetition Phase

WITH Timer expired /send(OfferService)

run++ setTimer((2ˆrun)\*REPETITIONS\_BASE\_DELAY

WITH Timer expired [run==REPETITIONS\_MAX]

WITH SetTimerInRange(INITIAL\_DELAY\_MIN,INITIAL\_DELAY\_MAX)

WITH /setTimer(CYCLIC\_ANNOUNCE\_DELAY) send(OfferService)

WITH Timer expired /setTimer(CYCLIC\_ANNOUNCE\_DELAY) send(Of-

WITH receive(FindService) /waitAndSend(OfferService) resetTimer

54 of 92 Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

WITH [REPETITIONS\_MAX>0] /run=0 setTimer((2ˆrun)\*REPETI-

FROM entry point Initial Wait Phase

FROM entry point Repetition Phase

FROM entry point Repetition Phase

WITH [REPETITIONS\_MAX==0]

FROM entry point Main Phase

FROM entry point Ready TO Initial Wait Phase

OF Initial Wait Phase

OF Repetition Phase

TIONS\_BASE\_DELAY)

TO Timer Set

TO Timer Set

TO Main Phase

TO Timer Set OF Main Phase

FROM Timer Set OF Main Phase TO Timer Set OF Main Phase

ferService)

()

FROM Timer Set OF Main Phase TO Timer Set OF Main Phase

c*[\(RS\\_SOMEIPSD\\_00025\)](#page-13-0)*

**Not Ready**

if-status-changed [ifstatus!=up\_and\_configured]

service-status==down /clearAllTimers() send(StopOfferService)

**Timer set**

**Timer set**

ResetTimer()

receive(FindService) /waitAndSend(OfferService)

/clearAllTimers()

receive(FindService) /waitAndSend(OfferService)

resetTimer()

Note: Graphical information of the SOME/IP Service State Machine Server is shown in

**SD Serv er State Machine (Serv ices)**

**Ready**

Timer expired /send(OfferService)

**Initial Wait Phase**

**Repetition Phase**

SetTimerInRange(INITIAL\_DELAY\_MIN,

INITIAL\_DELAY\_MAX)

**Main Phase**

[run==REPETITIONS\_MAX]

<span id="page-54-0"></span>**Figure 4.16: SOME/IP Service State Machine Server**

55 of 92 Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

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

Figure [4.16](#page-54-0)

Initial

Initial

Initial

/run=0

 **stm SD Serv er State Machine (Serv ices)**

Initial

[REPETITIONS\_MAX>0]

service-status==up]

[ifstatus==up\_and\_configured and service-status==up]

if-status-changed() or service-status-changed()

[ifstatus==up\_and\_configured and

[ifstatus!=up\_and\_configured or service-status==down]

<span id="page-55-0"></span>**[PRS\_SOMEIPSD\_00435]** dSOME/IP Service State Machine Client is described as

Initial entry points of SD Client State Machine(Service) are inside the follow-

Transitions inside SD Client State Machine(Service) are defined as follows:

WITH Service Not Requested and ifstatus!=up\_and\_configured

56 of 92 Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

States inside SD Client State Machine(Service) are defined as follows:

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

**–** Not Requested

**–** Main

ing states:

follows:

FROM entry point SD Client State Machine(Service)

FROM entry point Not Requested TO Service Not Seen

FROM Not Requested TO Requested\_but\_not\_ready

WITH receive(OfferService) /setTimer(TTL)

WITH Service Requested and ifstatus==up\_and\_configured

WITH InternalServiceRequest [ifstatus!=up\_and\_configured]

WITH if-status-changed() [ifstatus!=up\_and\_configured]

57 of 92 Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

TO Searching for Service

FROM Service Not Seen

FROM Repetition Phase

WITH Repetition Expired

FROM Repetition Phase

TO Service Not Seen

FROM Service Seen TO Service Not Seen

FROM Service Seen TO Service Not Seen

FROM Service Seen TO Service Not Seen

TO Stopped

WITH Timer expired (TTL)

FROM Repetition Phase

WITH Repetition Expired

WITH receive(StopServiceOffer)

WITH [ServiceNotRequired]

WITH receive(StopOfferService)

TO Service Seen

TO Stopped

TO Stopped

FROM Stopped

WITH InternalServiceRequest [ifstatus==up\_and\_configured]

WITH receive(OfferService) /resetTimer(TTL)

WITH receive(OfferService) /chancelTimer(TTL)

WITH receive(OfferService) /resetTimer(TTL)

WITH receive(OfferService) /setTimer(TTL)

WITH if-status-changed() [ifstatus!=up\_and\_configured] /cancel-

58 of 92 Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

WITH if-status-changed() [ifstatus!=up\_and\_configured]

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

FROM Requested\_but\_not\_ready

TO Searching for Service

TO Stopped

FROM Stopped TO Service Ready

WITH [ServiceNotRequest]

FROM entry point Searching for Service

FROM entry point Initial Wait Phase

WITH TimerExpired /send(FindService)

FROM entry point Repetition Phase

WITH /setTimerInRange(INITIAL\_DELAY\_MIN, INITIAL\_DELAY\_MAX)

WITH [REPETITONS\_MAX>0] /run=0 setTimer((2ˆrun)\*REPETI-

WITH InternalServiceRequest [ifstatus!=up\_and\_configured]

Note: Graphical information of the SOME/IP Service State Machine Client is shown in

59 of 92 Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

TO Initial Wait Phase

OF Initial Wait Phase

OF Initial Wait Phase TO Repetition Phase

OF Repetition Phase

OF Repetition Phase

OF Repetition Phase

FROM Not Requested

c*[\(RS\\_SOMEIPSD\\_00025\)](#page-13-0)*

TO Requested\_but\_not\_ready

TIONS\_BASE\_DELAY)

FROM Timer Set

TO Timer Set

Figure [4.17](#page-59-1)

TO Timer Set

FROM Timer Set

TO Timer Set

<span id="page-59-1"></span>**Figure 4.17: SOME/IP Service State Machine Client**

In this section SOME/IP-SD in cases of errors (e.g. lost or corrupted packets) is discussed. This is also be understood as rationale for the mechanisms used and the

Soft State Protocol: SOME/IP-SD was designed as soft state protocol, that means that entries come with a lifetime and need to be refreshed to stay valid (setting the TTL to

60 of 92 Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

<span id="page-59-0"></span>**4.1.4.5 SOME/IP-SD Mechanisms and Errors**

the maximum value shall turn this off).

configuration possible.

The Initial Wait Phase was introduced for two reasons: deskewing events of starting ECUs to avoid traffic bursts and allowing ECUs to collect multiple entries in SD mes-

The Repetition Phase was introduced to allow for fast synchronization of clients and servers. If the clients startup later, it will find the server very fast. And if the server starts up later, the client can be found very fast. The Repetition Phase increases the time between two messages exponentially to avoid that overload situtaions keep the

In the Main Phase the SD tries to stabilize the state and thus decreases the rate of packets by sending no Find Services anymore and only offers in the cyclic interval

SOME/IP-SD shall be configured to delay the answer to entries in multicast messages by the Request-Response-Delay. This is useful in large systems with many ECUs. When sending a SD message with many entries in it, a lot of answers from different ECUs arrive at the same time and put large stress on the ECU receiving all these

61 of 92 Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

Initial Wait Phase:

Repetition Phase:

Main Phase:

(e.g. every 1s).

answers.

system from synchronization.

Request-Response-Delay:

sages.

<span id="page-61-1"></span>**Figure 4.18: SOME/IP-SD Error Handling**

62 of 92 Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

<span id="page-61-0"></span>**4.1.4.6 Error Handling**

Figure [4.18](#page-61-1) shows a simplified process for the error handling of incoming SOME/IP-SD

<span id="page-62-0"></span>**[PRS\_SOMEIPSD\_00125]** dCheck that at least enough bytes for an empty SOME/IP-SD message are present, i.e the message is at least 12 Bytes long. If the check fails, the message shall be discarded without further actions.c*[\(RS\\_SOMEIPSD\\_00019\)](#page-12-3)*

<span id="page-62-1"></span>**[PRS\_SOMEIPSD\_00126]** dIf the Service ID of a received entry is not known, the entry

<span id="page-62-2"></span>**[PRS\_SOMEIPSD\_00127]** dIf the Instance ID of a received entry is not known, the

<span id="page-62-3"></span>**[PRS\_SOMEIPSD\_00128]** dIf the Major Version of a received entry is not known, the

<span id="page-62-4"></span>**[PRS\_SOMEIPSD\_00129]** dIf the Eventgroup ID of a received entry is not known, the entry shall be ignored. This is only applicable to eventgroup entries.c*[\(RS\\_-](#page-12-3)*

<span id="page-62-6"></span>**[PRS\_SOMEIPSD\_00803]** dIf the length of the Entries Array has an invalid size (i.e. the entries array would exceed the message size), the message shall be discarded

<span id="page-62-5"></span>**[PRS\_SOMEIPSD\_00130]** dCheck the referenced Options of each received entry:

• The entry references all required options (e.g. a provided eventgroup that uses unicast requires a unicast endpoint option in a received Subscribe Eventgroup

• The entry only references supported options (e.g. a required eventgroup that does not support multicast data reception does not support multicast endpoint

• There are no conflicts between the options referenced by an entry (i.e. two op-

• The Type of the referenced Option is allowed for the entry

• The Option is valid (e.g. a multicast endpoint option shall use a multicast IP

63 of 92 Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

• The Type of the referenced Option is known or the discardable flag is set to 1.

• The Length of the referenced Option is consistent to the Type of the Option.

messages.

*[SOMEIPSD\\_00019\)](#page-12-3)*

entry).

address).

c*[\(RS\\_SOMEIPSD\\_00019\)](#page-12-3)*

shall be ignored.c*[\(RS\\_SOMEIPSD\\_00019\)](#page-12-3)*

entry shall be ignored.c*[\(RS\\_SOMEIPSD\\_00019\)](#page-12-3)*

entry shall be ignored.c*[\(RS\\_SOMEIPSD\\_00019\)](#page-12-3)*

without further actions.c*[\(RS\\_SOMEIPSD\\_00019\)](#page-12-3)*

options in a Subscribe Eventgroup ACK entry).

tions of same type with contradicting content).

• An Endpoint Option has a valid L4-Protocol field.

[\[PRS\\_SOMEIPSD\\_00583\]](#page-40-0) or discardable flag is set to 1.

• The referenced options exist.

If an entry references an option that is known by the Service Discovery implementation but not required by the service (e.g. an Offer references a TCP and UDP option and the client uses only UDP, or a Subscribe Eventgroup entry references a UDP endpoint option but the server uses only multicast event transmission), the entry shall be

<span id="page-63-1"></span>**[PRS\_SOMEIPSD\_00131]** dCheck if the TCP connection is already present (only applicable, if TCP is configured for Eventgroup and Subscribe Eventgroup entry was re-

<span id="page-63-2"></span>**[PRS\_SOMEIPSD\_00132]** dCheck if enough resources are left (e.g. Socket Connec-

<span id="page-63-4"></span>**[PRS\_SOMEIPSD\_00232]** dIf the checks in [\[PRS\\_SOMEIPSD\\_00130\]](#page-62-5) fail for a re-

<span id="page-63-5"></span>**[PRS\_SOMEIPSD\_00233]** dIf the checks in [\[PRS\\_SOMEIPSD\\_00130\]](#page-62-5) fail for a re-

<span id="page-63-6"></span>**[PRS\_SOMEIPSD\_00234]** dIf the checks in [\[PRS\\_SOMEIPSD\\_00130\]](#page-62-5), [\[PRS\\_SOMEIPSD\\_00131\]](#page-63-1), or [\[PRS\\_SOMEIPSD\\_00132\]](#page-63-2) fail for a received Subscribe Eventgroup entry, a Subscribe Eventgroup NACK entry shall be sent.c

<span id="page-63-7"></span>**[PRS\_SOMEIPSD\_00235]** dIf the checks in [\[PRS\\_SOMEIPSD\\_00130\]](#page-62-5) or [\[PRS\\_SOMEIPSD\\_00132\]](#page-63-2) fail for a received Subscribe Eventgroup ACK entry, the entry shall be processed, but the subscription shall not be considered as

<span id="page-63-3"></span>**[PRS\_SOMEIPSD\_00231]** dOptions that are referenced by an entry shall be ignored

• The Option Type is not known (i.e. not yet specified, or not supported by the

• The option is redundant (i.e. another option of the same type and same content

• The option is not required (e.g. a provided eventgroup that uses only multicast does not require a unicast endpoint option in a received Subscribe Eventgroup

Besides SOME/IP other communication protocols are used within the vehicle; e.g. for Network Management, Diagnosis, or Flash Updates. Such communication protocols

64 of 92 Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

might need to communicate a service instance or have eventgroups as well.

ceived Find entry, the entry shall be ignored.c*[\(RS\\_SOMEIPSD\\_00019\)](#page-12-3)*

ceived Offer entry, the entry shall be ignored.c*[\(RS\\_SOMEIPSD\\_00019\)](#page-12-3)*

**Note:**

processed.

ceived)c*[\(RS\\_SOMEIPSD\\_00019\)](#page-12-3)*

tions)c*[\(RS\\_SOMEIPSD\\_00019\)](#page-12-3)*

*[\(RS\\_SOMEIPSD\\_00019\)](#page-12-3)*

if:

successful.c*[\(RS\\_SOMEIPSD\\_00019\)](#page-12-3)*

is referenced by this entry).

entry, though it is still allowed).

c*[\(RS\\_SOMEIPSD\\_00019\)](#page-12-3)*

receiver) and the discardable flag is set to 1.

<span id="page-63-0"></span>**4.1.5 Announcing non-SOME/IP protocols with SOME/IP-SD**

<span id="page-64-0"></span>**[PRS\_SOMEIPSD\_00437]** dFor Non-SOME/IP protocols (the application protocol itself doesn't use SOME/IP but it is published over SOME/IP SD) a special Service-ID shall

• Instance-ID shall be used as described for SOME/IP services and eventgroups.

• The Configuration Option shall be added and shall contain exactly one entry with key "otherserv" and a configurable non-empty value that is determined by the

<span id="page-64-1"></span>**[PRS\_SOMEIPSD\_00438]** dSOME/IP services shall not use the otherserv-string in the

<span id="page-64-2"></span>**[PRS\_SOMEIPSD\_00439]** dFor Find Service/Offer Service/Request Service entries the otherserv-String shall be used when announcing non-SOME/IP service instances.c

Example for an invalid otherserv-string: "otherserv=".c*[\(RS\\_SOMEIPSD\\_00004\)](#page-7-5)*

65 of 92 Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

be used and further information shall be added using the configuration option:

• Service-ID shall be set to 0xFFFE (reserved)

Configuration Option.c*[\(RS\\_SOMEIPSD\\_00004\)](#page-7-5)*

Example for valid otherserv-string: "otherserv=internaldiag".

Example for an invalid otherserv-string: "otherserv".

system department.

c*[\(RS\\_SOMEIPSD\\_00004\)](#page-7-5)*

*[\(RS\\_SOMEIPSD\\_00004\)](#page-7-5)*

<span id="page-64-3"></span>**[PRS\_SOMEIPSD\_00440]** d

Message Type [8 bit] =0x02

Index 2nd options =0

TTL =3600 (search is valid for 1h)

> Index 2nd options =0

TTL =3 (offer is valid for 3 seconds)

> Type =0x04 (IPv4 Endpoint)

> > Type =0x01 (Config)

Example:

Protocol Version [8 bit] =0x01

> Type =0x00 (Find)

Major Version =0xff (any)

Type =0x01 (Offer)

Major Version =0x01

> Reserved =0x00

Service ID =0x1001

Service ID =0xFFFE

Length =0x0009

Length =0x0025

Interface Version [8 bit] =0x01

Flags [8 bit] = 0x80 Reserved [8 bit =0x00]

Index 1st options =0

Index 1st options =0

> L4-Proto =0x06 (TCP)

66 of 92 Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

Request ID (Client ID / Session ID) [32 bit]

Length of Entries Array in Bytes [32 bit] =0x0000 0020 (32)

> Minor Version =0xFFFF FFFF (any)

Length of Options Array in Bytes = 0x0000 0028 (40)

IPv4-Address = 192.168.0.1

[0x16]otherserv=internaldiag [0]

**Figure 4.19: SOME/IP-SD Example PDU for Non-SOME/IP-SD**

Minor Version =0x00000032

Length [32 bit] = 0x0000 005 C (92)

Message ID (Service ID / Method ID) [32 bit] (= 0xFFFF 8100 )

0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31 bit offset

AUTOSAR FO R20-11

Return Code [8 bit] =0x00

> # of opt 2 = 0 (none)

SOME/IP

SOME/IP SD

# of opt 2 =0 (none )

# of opt 1 =0 (none)

# of opt 1 =2

> Reserved =0x00

> Reserved =0x00

Instance ID =0xFFFF (all)

Instance ID =0x0001

Port Number =0x1A91 (Port 6801 )

<span id="page-66-0"></span>**4.1.6 Publish/Subscribe with SOME/IP and SOME/IP-SD**

events and fields.

*[RS\\_SOMEIPSD\\_00016\)](#page-12-1)*

are lost.c*[\(RS\\_SOMEIPSD\\_00015\)](#page-11-0)*

*[\(RS\\_SOMEIPSD\\_00015\)](#page-11-0)*

Note: In contrast to the SOME/IP request/response mechanism there may be cases in which a client requires a set of parameters from a server, but does not want to request that information each time it is required. These are called notifications and concern

<span id="page-66-1"></span>**[PRS\_SOMEIPSD\_00443]** dAll clients needing events and/or notification events shall register using the SOME/IP-SD at run-time with a server.c*[\(RS\\_SOMEIPSD\\_00013,](#page-10-1)*

The Notification Interaction sequence is as shown below.

Client Server

SOME/IP-SD: SubscribeEventgroup ()

SOME/IP-SD: SubscribeEventgroupAck ()

SOME/IP: Event() SOME/IP: Event()

SOME/IP: Event() SOME/IP: Event()

**Figure 4.20: Notification interaction**

<span id="page-66-2"></span>**[PRS\_SOMEIPSD\_00446]** dWith the SOME/IP-SD entry Offer Service the server offers to push notifications to clients; thus, it shall be used as trigger for Subscriptions.c*[\(RS\\_SOMEIPSD\\_00013,](#page-10-1) [RS\\_SOMEIPSD\\_00014,](#page-10-2) [RS\\_SOMEIPSD\\_00015,](#page-11-0)*

<span id="page-66-3"></span>**[PRS\_SOMEIPSD\_00449]** dEach client shall respond to a SOME/IP-SD Offer Service entry from the server with a SOME/IP-SD Subscribe Eventgroup entry as long as the

If the client is able to reliably detect the reboot of the server using the SOME/IP-SD messages reboot flag, the client may choose to only answer Offer Service messages after the server reboots if configured to do so (TTL set to maximum value). The client make sure that this works reliable even when the SOME/IP-SD messages of the server

<span id="page-66-4"></span>**[PRS\_SOMEIPSD\_00703]** dThe client shall explicitly request Initial Events by setting the Initial Data Requested Flag, if it has no active subscription to the Eventgroup.c

67 of 92 Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

client is still interested in receiving the notifications/events of this eventgroup.

This feature is comparable but NOT identical to the MOST notification mechanism.

*[RS\\_SOMEIPSD\\_00014,](#page-10-2) [RS\\_SOMEIPSD\\_00015,](#page-11-0) [RS\\_SOMEIPSD\\_00016\)](#page-12-1)*

<span id="page-67-2"></span>**[PRS\_SOMEIPSD\_00704]** dIf the client sends out additional Subscribe Eventgroup entries and the TTL of the previous Subscribe has not expired, then the client shall not

Reasons for the client to explicitly request Initial Events include but are not limited to:

• The client has seen a link-down/link-up after the last Subscribe Eventgroup entry.

• The client has not received a Subscribe Eventgroup Ack after the last regular

<span id="page-67-1"></span>**[PRS\_SOMEIPSD\_00570]** dIf the client subscribes to two or more eventgroups including one or more identical events or fields, the server shall not send duplicated events or notification events for the field. This does mean regular events and not initial events.c

<span id="page-67-0"></span>**[PRS\_SOMEIPSD\_00450]** dPublish/Subscribe with link loss at client side is described

request Initial Events.c*[\(RS\\_SOMEIPSD\\_00015,](#page-11-0) [RS\\_SOMEIPSD\\_00020\)](#page-12-4)*

• The client has detected a Reboot of the Server of this Services

(b) Client: SubscribeEventgroup**[Session ID=x, Reboot=0]**

(b) Client: SubscribeEventgroup**[Session ID=1, Reboot=1]**

68 of 92 Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

(d) Server: SubscribeEventgroupAck + Events()

3. **Client subscribes again, Client Reboot detected**

(d) Server SubscribeEventgroupAck + Events()

• The client is currently not subscribed to the Eventgroup.

1. **No prior registrations + Client subscribes**

(a) Server: OfferService()

2. **Link loss at client side**

(c) Client: linkUp()

c*[\(RS\\_SOMEIPSD\\_00015\)](#page-11-0)*

(a) Client: linkDown()

(b) Client: deleteEntries()

(a) Server: OfferService()

(c) Server: updateRegistration()

Note: Description is also shown in Figure [4.21.](#page-68-2)

(c) Server: updateRegistration()

Subscribe Eventgroup

*[\(RS\\_SOMEIPSD\\_00015\)](#page-11-0)*

as follows:

<span id="page-68-2"></span>**Figure 4.21: Publish/Subscribe with link loss at client (figure ignoring timings)**

Note: The server sending Offer Service entries as implicit Publishes has to keep state of Subscribe Eventgroup messages for this eventgroup instance in order to know if

<span id="page-68-1"></span>**[PRS\_SOMEIPSD\_00452]** dA client shall deregister from a server by sending a SOME/IP-SD Subscribe Eventgroup message with TTL=0 (Stop Subscribe Eventgroup see [\[PRS\\_SOMEIPSD\\_00389\]](#page-45-6)).c*[\(RS\\_SOMEIPSD\\_00017,](#page-12-2) [RS\\_SOMEIPSD\\_00020\)](#page-12-4)*

Publish/Subscribe Registration/Deregistration behavior is described as follows:

(a) Server: OfferService() to Client 1 and Client 2

(d) Server: SubscribeEventgroupAck + Events() to Client 1

69 of 92 Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

(b) Client 1: SubscribeEventgroup()

(c) Server: updateRegistration()

notifications/events have to be sent.

<span id="page-68-0"></span>**[PRS\_SOMEIPSD\_00453]** d

1. **Client 1 subscribes**

2. **Client 2 subscribes**

SubscribeEventgroup()

SubscribeEventgroupAck + Events()

Event()

updateRegistration()

updateRegistration()

updateRegistration()

Event()

(a) Client 2: SubscribeEventgroup()

(a) Client 2: StopSubscribeEventgroup()

c*[\(RS\\_SOMEIPSD\\_00015,](#page-11-0) [RS\\_SOMEIPSD\\_00017\)](#page-12-2)*

SubscribeEventgroup()

StopSubscribeEventgroup()

SubscribeEventgroupAck + Events()

Note: Description is also shown in Figure [4.22.](#page-69-0)

(c) Server: SubscribeEventgroupAck + Events() to Client 2

Client 1 Server Client 2

OfferService() OfferService()

Event() Event() Event() Event()

<span id="page-69-0"></span>**Figure 4.22: Publish/Subscribe Registration/Deregistration behavior (figure ignoring**

70 of 92 Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

(b) Server: updateRegistration()

(b) Server: updateRegistration()

3. **Client 2 stops subscription**

4. **Client 1 remains registered**

 **sd SEQ-Registration-Deregistration**

**timings)**

<span id="page-70-1"></span>**[PRS\_SOMEIPSD\_00454]** dThe SOME/IP-SD on the server shall delete the subscription, if a relevant SOME/IP error occurs after sending an event or notification event.c

The error includes but is not limited to not being able to reach the communication

*[\(RS\\_SOMEIPSD\\_00017,](#page-12-2) [RS\\_SOMEIPSD\\_00019\)](#page-12-3)*

1. **No prior registrations + Client subscribes**

(b) Client: SubscribeEventgroup()

(c) Server: updateRegistration()

(b) Client: deleteRegistrations()

(b) Client: SubscribeEventgroup()

(c) Server: updateRegistration()

Note: Description is also shown in Figure [4.23](#page-71-3)

c*[\(RS\\_SOMEIPSD\\_00013,](#page-10-1) [RS\\_SOMEIPSD\\_00015\)](#page-11-0)*

Publish/Subscribe with link loss at server isis described as follows:

(d) Server: SubscribeEventgroupAck + Events()

3. **Server offers again, Server Reboot detected by client**

(a) Server: OfferService()**[Session ID=1, Reboot=1]**

71 of 92 Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

(d) Server SubscribeEventgroupAck + Events()

partner and errors of the TCP connection.

(a) Server: OfferService()

2. **Link loss at server side**

(a) Client: linkDown()

(c) Client: linkUp()

<span id="page-70-0"></span>**[PRS\_SOMEIPSD\_00457]** d

Server Client

OfferService()

SubscribeEventgroup()

SubscribeEventgroupAck + Events()

OfferService() [Session ID=1, Reboot=1] SubscribeEventgroup()

SubscribeEventgroupAck + Events()

<span id="page-71-3"></span>**Figure 4.23: Publish/Subscribe with link loss at server (figure ignoring timings)**

<span id="page-71-0"></span>**[PRS\_SOMEIPSD\_00461]** dThe client shall open a TCP connection to the server before sending the Subscribe Eventgroup entry if the Service is offered over TCP and the client requests an Eventgroup over TCP according to the configuration.c*[\(RS\\_-](#page-11-0)*

<span id="page-71-1"></span>**[PRS\_SOMEIPSD\_00462]** dAfter a client has sent a Subscribe Eventgroup entry the

<span id="page-71-2"></span>**[PRS\_SOMEIPSD\_00463]** dThe client shall wait for the Subscribe Eventgroup Ack entry acknowledging a Subscribe Eventgroup entry. If this Subscribe Eventgroup Ack entry does not arrive before the next Subscribe Eventgroup entry is sent, the client

• If the "Explicit Initial Data Control Flag of the Server is set to 0, send a Stop Subscribe Eventgroup entry and a Subscribe Eventgroup entry in the same SOME/IP-

SD message the Subscribe Eventgroup entry would have been sent with.

72 of 92 Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

server shall send a Subscribe Eventgroup Ack entry.c*[\(RS\\_SOMEIPSD\\_00015\)](#page-11-0)*

updateRegistration()

deleteRegistrations()

updateRegistration()

linkDown()

linkUp()

 **sd SEQ-LinkLossServ er**

No registration.

*[SOMEIPSD\\_00015\)](#page-11-0)*

shall do the following:

AUTOSAR FO R20-11

Reboot detected!

• If the "Explicit Initial Data Control Flag of the Server is set to 1, set the Initial Data

This behavior exists to cope with short durations of communication loss, so new Initial

<span id="page-72-4"></span>**[PRS\_SOMEIPSD\_00577]** dThe requirement [\[PRS\\_SOMEIPSD\\_00463\]](#page-71-2) shall not be applied to Offer Service entries that are a reaction to Find Service entries. This means that the Subscribe Eventgroup Ack entry of a Subscribe Eventgroup entry that was triggered by a unicast Offer Service entry is not monitored as well as upon a unicast Offer Service entry the Stop Subscribe Eventgroup entry/Subscribe Eventgroup entry

If a client sends a Subscribe Eventgroup entry as a reaction to a unicast offer, and a multicast offer arrives immediately after that but before the the Subscribe Eventgroup Ack entry could be sent by the server and received, the client shall not complain (i.e.

This behavior exists to cope with short durations of communication loss. The receiver of a Stop Subscribe Eventgroup and Subscribe Eventgroup combination would sent

<span id="page-72-2"></span>**[PRS\_SOMEIPSD\_00464]** dIf the initial value is of concern - i.e. for fields - and the client has the Explicit Initial Data Control Flag (in the SOME/IP-SD header) set to 0, the server shall send the first notifications/events (i.e. initial events) immediately after

<span id="page-72-5"></span>**[PRS\_SOMEIPSD\_00822]** dIf the server receives a Subscribe Eventgroup entry with the Initial Data Requested Flag set to 0 and the Explicit Initial Data Control Flag (in the SOME/IP-SD header) set to 1, the server shall send no notifications/events (i.e. initial

<span id="page-72-6"></span>**[PRS\_SOMEIPSD\_00824]** dIf the server receives a Subscribe Eventgroup entry with the Initial Data Requested Flag set to 1 and the Explicit Initial Data Control Flag (in the SOME/IP-SD header) set to 1, the server shall send notifications/events (i.e. initial events) immediately after sending the Subscribe Eventgroup Ack.c*[\(RS\\_SOMEIPSD\\_-](#page-11-0)*

<span id="page-72-3"></span>**[PRS\_SOMEIPSD\_00465]** dIt is not allowed to send initial values of events upon sub-

<span id="page-72-0"></span>**[PRS\_SOMEIPSD\_00120]** dThe event messages of field notifiers shall be sent on sub-

<span id="page-72-1"></span>**[PRS\_SOMEIPSD\_00121]** dIf a subscription was already valid and is updated by a Subscribe Eventgroup entry, no initial events shall be sent.c*[\(RS\\_SOMEIPSD\\_00015\)](#page-11-0)*

73 of 92 Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

Stop Subscribe/Subscribe) about a not yet received acknowledgement.

out Initial Events to lower the effects of the loss of messages.

sending the Subscribe Eventgroup Ack.c*[\(RS\\_SOMEIPSD\\_00015\)](#page-11-0)*

scriptions (pure event and not field).c*[\(RS\\_SOMEIPSD\\_00015\)](#page-11-0)*

scriptions (field and not pure event).c*[\(RS\\_SOMEIPSD\\_00015\)](#page-11-0)*

Requested Flag of the next Subscribe Eventgroup Entry to 1.

Events are triggered to lower the effects of the loss of messages.

c*[\(RS\\_SOMEIPSD\\_00015\)](#page-11-0)* **Note:**

is not sent.c*[\(RS\\_SOMEIPSD\\_00015\)](#page-11-0)*

events).c*[\(RS\\_SOMEIPSD\\_00015\)](#page-11-0)*

**Rationale:**

**Note:**

*[00015\)](#page-11-0)*

<span id="page-73-0"></span>**[PRS\_SOMEIPSD\_00122]** dReceiving Stop Subscribe / Subscribe combinations trig-

<span id="page-73-1"></span>**[PRS\_SOMEIPSD\_00123]** dThe initial events shall be sent after the Subscribe Event-

<span id="page-73-2"></span>**[PRS\_SOMEIPSD\_00466]** dPublish/Subscribe States (server behavior for unicast

Initial entry points of Eventgroup\_PubSub (Unicast Eventgroup) are inside the

Transitions inside Eventgroup\_PubSub (Unicast Eventgroup) are defined as

ger initial events of field notifiers.c*[\(RS\\_SOMEIPSD\\_00015\)](#page-11-0)*

• Eventgroup\_PubSub (Unicast Eventgroup)

• Eventgroup\_PubSub (Unicast Eventgroup)

FROM entry point Eventgroup\_PubSub (Unicast Eventgroup)

FROM entry point Eventgroup\_PubSub (Unicast Eventgroup)

74 of 92 Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

group Ack.c*[\(RS\\_SOMEIPSD\\_00015\)](#page-11-0)*

eventgroups) are defined as follows:

**–** Service Down

∗ Not Subscribed

∗ Subscribed

**–** Service Up

**–** Service Up

following states:

TO Service Down

WITH [Service==Down]

FROM Service Down

TO Service Up WITH ServiceUp

FROM Service Up TO Service Down WITH ServiceDown

TO Service UP

WITH [Service==Up]

TO Not Subscribed

FROM entry point Service Up

follows:

WITH receive(SubscribeEventgroup) /enableEvents() send(Sub-

WITH receive(SubscribeEventgroup) /send(SubscribeEventgroupAck)

WITH receive(StopSubscribeEventgroup) /disableEvents()

WITH TTL\_expired [SubscriptionCounter==1] /disableEvents()

c*[\(RS\\_SOMEIPSD\\_00015,](#page-11-0) [RS\\_SOMEIPSD\\_00016\)](#page-12-1)* Note: Graphical information of the Publish/Subscribe States (server behavior for unicast eventgroups) is shown in Figure [4.24](#page-74-1)

**Eventgroup\_PubSub (Unicast Eventgroup)**

ServiceDown ServiceUp

receive(SubscribeEventgroup) /send(SubscribeEventgroupAck)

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

<span id="page-74-1"></span>**Figure 4.24: Publish/Subscribe State Diagram (server behavior for unicast eventgroups)**

<span id="page-74-0"></span>**[PRS\_SOMEIPSD\_00571]** dIf a client subscribes with different SOME/IP-SD messages to different eventgroups of the same Service Instance and all eventgroups in-

75 of 92 Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

AUTOSAR:

FROM Not Subscribed

scribeEventgroupAck)

TO Subscribed

FROM Subscribed TO Subscribed

FROM Subscribed TO Not Subscribed

FROM Subscribed TO Not Subscribed

Initial

**stm Service Discovery Eventgroup Pub/Sub (Unicast)**

[Service==Down]

[Service==Up]

AUTOSAR FO R20-11

OfferService is implicit PublishEventgroup

clude the same field, the Server shall send out the initial events for this field for every

<span id="page-75-1"></span>**[PRS\_SOMEIPSD\_00572]** dIf a client subscribes with one SOME/IP-SD message to different eventgroups of the same Service Instance and all eventgroups include the same field, the Server may choose to not send out the initial event for this field more

This means the Server can optimize by sending the initial events only once, if supported

<span id="page-75-0"></span>**[PRS\_SOMEIPSD\_00467]** dPublish/Subscribe States (server behavior for multicast

Initial entry points of Eventgroup\_PubSub (Multicast Eventgroup) are inside

Transitions inside Eventgroup\_PubSub (Multicast Eventgroup) are defined

FROM entry point Eventgroup\_PubSub (Multicast Eventgroup)

FROM entry point Eventgroup\_PubSub (Multicast Eventgroup)

76 of 92 Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

• Eventgroup\_PubSub (Multicast Eventgroup)

• Eventgroup\_PubSub (Multicast Eventgroup)

subscription separately.c*[\(RS\\_SOMEIPSD\\_00015\)](#page-11-0)*

than once.c*[\(RS\\_SOMEIPSD\\_00015\)](#page-11-0)*

eventgroups) are defined as follows:

**–** Service Down

∗ Not Subscribed

∗ Subscribed

**–** Service Up

**–** Service Up

**Note:**

by its architecture.

the following states:

TO Service Down

WITH [Service==Down]

FROM Service Down

TO Service Up WITH ServiceUp

FROM Service Up TO Service Down WITH ServiceDown

TO Service UP

as follows:

WITH receive(SubscribeEventgroup) /enableEvents() Subscription-

WITH receive(SubscribeEventgroup) /SubscriptionCounter++ /send

WITH receive(StopSubscribeEventgroup) [SubscriptionCounter==1]

WITH receive(StopSubscribeEventgroup) [SubscriptionCounter>1]

WITH TTL\_expired [SubscriptionCounter==1] /SubscriptionCounter-

WITH TTL\_expired [SubscriptionCounter>1] /SubscriptionCounter-

c*[\(RS\\_SOMEIPSD\\_00015,](#page-11-0) [RS\\_SOMEIPSD\\_00016\)](#page-12-1)* Note: Graphical information of the Publish/Subscribe States (server be-

77 of 92 Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

WITH [Service==Up]

TO Not Subscribed

TO Subscribed

FROM Subscribed TO Subscribed

FROM Subscribed TO Not Subscribed

FROM Subscribed TO Subscribed

FROM Subscribed TO Not Subscribed

disableEvents()

FROM Subscribed TO Subscribed

/SubscriptionCounter-

FROM Not Subscribed

FROM entry point Service Up

(SubscribeEventgroupAck)

Counter++ send(SubscribeEventgroupAck)

/SubscriptionCounter- /disableEvents()

ServiceDown

ServiceUp

havior for multicast eventgroups) is shown in Figure [4.25](#page-77-1)

**Ev entgroup\_PubSub (Multicast Ev entgroup)**

**Service Down**

**Service Up**

/enableEvents() SubscriptionCounter++ send(SubscribeEventgroupAck)

• enableEvents = enableTxRoutingGroup • disableEvents = disableTxRoutingGroup

<span id="page-77-1"></span>**Figure 4.25: Publish/Subscribe State Diagram (server behavior for multicast event-**

<span id="page-77-0"></span>**[PRS\_SOMEIPSD\_00468]** dPublish/Subscribe States (server behavior for adaptive

78 of 92 Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

• Eventgroup\_PubSub (Unicast-to-Multicast Eventgroup)

AUTOSAR:

unicast/multicast eventgroups) are defined as follows:

∗ Subscribed (Unicast)

∗ Subscribed (Multicast)

∗ Not Subscribed

**–** Service Down

**–** Service Up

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

AUTOSAR FO R20-11

OfferService is implicit PublishEventgroup

Initial entry points of Eventgroup\_PubSub (Unicast-to-Multicast Event-

Transitions inside Eventgroup\_PubSub (Unicast-to-Multicast Event-

FROM entry point Eventgroup\_PubSub (Unicast-to-Multicast Event-

FROM entry point Eventgroup\_PubSub (Unicast-to-Multicast Event-

WITH receive(SubscribeEventgroup) [UnicastLimit>0] /enableEvents() SubscriptionCounter++ send(SubscrieEventgroupAck)

WITH receive(SubscribeEventgroup) [UnicastLimit>Subscription-Counter] /SubscriptionCounter++ send(SubscribeEventgroupAck)

WITH receive(StopSubscribeEventgroup) [SubscriptionCounter==1]

79 of 92 Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

• Eventgroup\_PubSub (Unicast-to-Multicast Eventgroup)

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

/SubscriptionCounter- disableEvents()

TO Not Subscribed

TO Service Down

WITH [Service==Down]

FROM Service Down

TO Service Up WITH ServiceUp

FROM Service Up TO Service Down WITH ServiceDown

WITH TTL\_expired [SubscriptionCounter==1] /SubscriptionCounter-

WITH receive(SubscribeEventgroup) [UnicasLimit==0] /enable-MulticastEvents() SubscriptionCounter++ send(SubscribeEvent-

WITH receive(StopSubscribeEventgroup) [SubscriptionCounter==1 && UnicasLimit==0] /SubscriptionCounter- disableMulticastEvents

WITH TTL\_expired [SubscriptionCounter==1 && UnicasLimit==0] /-

WITH receive(StopSubscribeEventgroup) [SubscriptionCounter>Uni-

WITH TTL\_expired [SubscriptionCounter>UnicastLimit+1] /-

WITH receive(StopSubscribeEventgroup) [SubscriptionCounter>1]

80 of 92 Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

WITH receive(SubscribeEventgroup) /SubscriptionCounter++

SubscriptionCounter- disableMulticastEvents()

FROM Subscribed (Unicast)

TO Subscribed (Multicast)

FROM Subscribed (Multicast)

FROM Subscribed (Multicast)

FROM Subscribed (Multicast) TO Subscribed (Multicast)

FROM Subscribed (Multicast) TO Subscribed (Multicast)

FROM Subscribed (Multicast) TO Subscribed (Multicast)

FROM Subscribed (Unicast) TO Subscribed (Unicast)

SubscriptionCounter-

/SubscriptionCounter-

castLimit+1] /SubscriptionCounter-

TO Not Subscribed

FROM Not Subscribed

TO Not Subscribed

TO Not Subscribed

disableEvents()

groupAck)

()

WITH TTL\_expired [SubscriptionCounter>1] /SubscriptionCounter-

WITH receive(SubscribeEventgroup) [SubscriptionCounter>=UnicastLimit] /SubscriptionCounter++ send(SubscribeEventgroupAck)

WITH receive(StopSubscribeEventgroup) [Subscrip-

WITH TTL\_expired [SubscriptionCounter==UnicasLimit+1] /switch-

c*[\(RS\\_SOMEIPSD\\_00015,](#page-11-0) [RS\\_SOMEIPSD\\_00016\)](#page-12-1)* Note: Graphical information of the Publish/Subscribe States (server behavior

81 of 92 Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

tionCounter==UnicasLimit+1] /switchToUnicastEvents()

FROM Subscribed (Unicast) TO Subscribed (Unicast)

FROM Subscribed (Unicast) TO Subscribed (Multicast)

switchToMulticastEvents()

TO Subscribed (Unicast)

TO Subscribed (Unicast)

SubscriptionCounter-

FROM Subscribed (Multicast)

FROM Subscribed (Multicast)

ToUnicastEvents() SubscriptionCounter-

receive(SubscribeEventgroup) [UnicastLimit>SubscriptionCounter] /SubscriptionCounter++ send(SubscribeEventgroupAck)

> TTL\_expired [SubscriptionCounter>1] /SubscriptionCounter--

receive(SubscribeEventgroup) [SubscriptionCounter>=UnicastLimit] /SubscriptionCounter++ send(SubscribeEventgroupAck) switchToMulticastEvents()

receive(StopSubscribeEventgroup) [SubscriptionCounter>1] /SubscriptionCounter--

for adaptive unicast/multicast eventgroups) is shown in Figure [4.26](#page-81-2)

**Ev entgroup\_PubSub (Unicast-to-Multicast Ev entgroup)**

ServiceDown

ServiceUp

TTL\_expired [SubscriptionCounter==1] /SubscriptionCounter- disableEvents()

receive(SubscribeEventgroup) [UnicastLimit==0] /enableMulticastEvents() SubscriptionCounter++ send(SubscribeEventgroupAck)

TTL\_expired

/SubscriptionCounter--

/SubscriptionCounter--

[SubscriptionCounter>UnicastLimit+1]

**Figure 4.26: Publish/Subscribe State Diagram (server behavior for adaptive unicast/mul-**

<span id="page-81-1"></span>**[PRS\_SOMEIPSD\_00134]** dSOME/IP-SD shall support automated switching from unicast to multicast if a configured threshold of the numbers of subscribers was reached.c

<span id="page-81-0"></span>**[PRS\_SOMEIPSD\_00470]** dSOME/IP SD Protocol shall support implicit configuration of communication endpoints and registrations of subscribers. These shall be

82 of 92 Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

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

<span id="page-81-2"></span>Receiving SubscribeEventgroup triggers sendInitialEvents

*[\(RS\\_SOMEIPSD\\_00025,](#page-13-0) [RS\\_SOMEIPSD\\_00016\)](#page-12-1)*

Initial

TTL\_expired

**ticast eventgroups)**

[SubscriptionCounter==1 && UnicastLimit==0] /SubscriptionCounter- disableMulticastEvents()

Initial **Serv ice Down**

[Service==Down]

AUTOSAR FO R20-11

**Subscribed (Unicast)**

based on static configurations and not use any SD messages on the network.c*[\(RS\\_-](#page-13-0)*

Depending on the project the use case can exist to use services based on a static configuration where no Service Discovery takes place on the network at all. In such cases of implicit registrations, there are no find or subscribe messages exchanged but the services can be used out of the box. Such preconfigurations are not part of SOME/IP or SOME/IP SD. Hence, their configuration and implementation is project

<span id="page-82-1"></span>**[PRS\_SOMEIPSD\_00472]** dThe following entries shall be transported by unicast only:

<span id="page-82-2"></span>**[PRS\_SOMEIPSD\_00808]** dThe client shall retry to subscribe to a Eventgroup of a ServerService, if the SUBSCRIBE\_RETRY\_MAX is configured greater than 0. The subscription to the Eventgroup shall be send, if a SubscribeEventgroupAck/NAck entry of the requested Eventgroup was not received within a configurable timeout (SUBSCRIBE\_RETRY\_DELAY). The retry shall be done as long as the Eventgroup is requested and the configured retry count (SUBSCRIBE\_RETRY\_MAX) was not exceeded.c

<span id="page-82-3"></span>**[PRS\_SOMEIPSD\_00809]** dServerService where the TTL of the received OfferService is set to 0xFFFFFF, could set SUBSCRIBE\_RETRY\_MAX to INF. In this case, the retry shall be done as long as the Eventgroup is requested and no SubscribeEventgroupAck/NAck entry of the requested Eventgroup was received.c

<span id="page-82-4"></span>**[PRS\_SOMEIPSD\_00515]** dReserved and special Service-IDs: Table [4.2](#page-82-5)c*[\(RS\\_-](#page-13-0)*

0xFF40 - 0xFF5F 0xFF5F Reserved for ECU Internal Communication (Tier-1 proprietary)

83 of 92 Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

<span id="page-82-0"></span>**4.1.7 Reserved and special identifiers for SOME/IP and SOME/IP-SD.**

In this chapter an overview of reserved and special identifiers are shown.

0xFFFE Reserved for announcing non-SOME/IP service instances.

*[SOMEIPSD\\_00025,](#page-13-0) [RS\\_SOMEIPSD\\_00015\)](#page-11-0)*

• Subscribe Eventgroup

c*[\(RS\\_SOMEIPSD\\_00015\)](#page-11-0)*

*[\(RS\\_SOMEIPSD\\_00015\)](#page-11-0)*

*[\(RS\\_SOMEIPSD\\_00015\)](#page-11-0)*

*[SOMEIPSD\\_00025\)](#page-13-0)*

<span id="page-82-5"></span>**Service-ID Description** 0x0000 Reserved

0xFF00 - 0xFF1F Reserved for Testing at OEM 0xFF20 - 0xFF3F Reserved for Testing at Tier-1

• Stop Subscribe Eventgroup

• Subscribe Eventgroup Ack

• Subscribe Eventgroup Nack

**Note:**

specific.

0xFFFF SOME/IP and SOME/IP-SD special service (Magic Cookie, SOME/IP-

**Table 4.2: Reserved and Special Service-IDs**

<span id="page-83-0"></span>**[PRS\_SOMEIPSD\_00516]** dReserved and special Instance-IDs: Table [4.3](#page-83-5)c*[\(RS\\_-](#page-13-0)*

**Table 4.3: Reserved and Special Instance-IDs**

<span id="page-83-1"></span>**[PRS\_SOMEIPSD\_00517]** dReserved and special Method-IDs/Event-IDs: Table [4.4](#page-83-6)c

**Table 4.4: Reserved and Special Method/Event-IDs**

<span id="page-83-4"></span>**[PRS\_SOMEIPSD\_00531]** dReserved eventgroup-IDs: Table [4.5](#page-83-7)c*[\(RS\\_SOMEIPSD\\_-](#page-13-0)*

**Table 4.5: Reserved Eventgroup-IDs**

<span id="page-83-2"></span>**[PRS\_SOMEIPSD\_00519]** dMethod-IDs and Event-IDs of Service 0xFFFF: Table [4.6](#page-83-8)c

**Table 4.6: Method-IDs and Event-IDs of Service 0xFFFF**

<span id="page-83-3"></span>**[PRS\_SOMEIPSD\_00520]** dBesides "otherserv" other names are supported by th[e](#page-83-9) configuration option. The following list gives an overview of the reserved names: Table

84 of 92 Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

SD, ...).

*[SOMEIPSD\\_00025\)](#page-13-0)*

*[\(RS\\_SOMEIPSD\\_00025\)](#page-13-0)*

*[00025\)](#page-13-0)*

**ID**

<span id="page-83-5"></span>**Instance-ID Description** 0x0000 Reserved 0xFFFF All Instances

<span id="page-83-6"></span>**Method-ID Description** 0x0000 Reserved 0x7FFF Reserved 0x8000 Reserved 0xFFFF Reserved

<span id="page-83-7"></span>Eventgroup-ID Description 0x0000 Reserved 0xFFFF All Eventgroups

**Description**

0x0000 SOME/IP Magic Cookie Messages 0x8000 SOME/IP Magic Cookie Messages 0x8100 SOME/IP-SD messages (events)

*[\(RS\\_SOMEIPSD\\_00025\)](#page-13-0)*

[4.7](#page-83-9)c*[\(RS\\_SOMEIPSD\\_00025\)](#page-13-0)*

<span id="page-83-9"></span>**Name Description**

<span id="page-83-8"></span>**Method-ID/Event-**

hostname Used to name a host or ECU.

otherserv Used for non-SOME/IP Services.

servicename Used to name a service.

instancename Used to name an instance of a service.

**Table 4.7: Reserved Names**

85 of 92 Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

group is requested (0=no retry, INF= retry forever (as long as the Eventgroup is requested and no no Sub-

entries, if a Eventgroup is requested and no Sub-

scribeEventgroupAck/Nack entry was received)).

scribeEventgroupAck/Nack entry was received.

<span id="page-85-0"></span>**5 Configuration Parameters**

**Name Description**

REPETITIONS\_BASE\_DELAY Duration of delay for repetitions.

The Following chapter summarizes all the configuration parameters that are used.

INITIAL\_DELAY\_MIN Minimum duration to delay randomly the transmission of a message. INITIAL\_DELAY\_MAX Maximum duration to delay randomly the transmission of a message.

REPETITIONS\_MAX Configuration for the maximum number of repetitions. REQUEST\_RESPONSE\_DELAY The Service Discovery shall delay answers using this configuration item.

SUBSCRIBE\_RETRY\_MAX Max count of retries for subscribe, as long as the Event-

SUBSCRIBE\_RETRY\_DELAY Duration of delay to send a consecutive subscribe

**Table 5.1: Configuration Parameters**

86 of 92 Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

CYCLIC\_OFFER\_DELAY Interval between cyclic offers in the main phase. SD\_PORT is a UDP Port for SD Messages (30490 as default). SD\_MULTICAST\_IP address which shall be used by the SD multicast mes-

sages.

<span id="page-86-0"></span>**6 Protocol Usage**

**Note:**

cases.

feature set.

• Find Service

• Offer Service

IPv4 is required:

• Stop Offer Service

• Subscribe Eventgroup

• IPv4 Endpoint Option

• IPv4 Multicast Option

• Configuration Option

• Stop Subscribe Eventgroup

• Subscribe Eventgroup Ack

• Subscribe Eventgroup Nack

<span id="page-86-1"></span>**6.1 Security Considerations for SOME/IP-SD Options**

This means that only Clients and Servers in the same subset are accesible.

referencing those options.c*[\(RS\\_SOMEIPSD\\_00025\)](#page-13-0)*

<span id="page-86-2"></span>**6.2 Mandatory Feature Set and Basic Behavior**

<span id="page-86-5"></span>**[PRS\_SOMEIPSD\_00656]** dReceived SOME/IP-SD messages shall be checked that the IP Addresses received in Endpoint options and SD Endpoint options are topological correct (reference IP Addresses in the IP subnet for which SOME/IP-SD is used) and shall ignore IP Addresses that are not topological correct as well as the entries

In this section the mandatory feature set of the Service Discovery and the relevant configuration constraints are discussed. This allow for bare minimum implementations without optional or informational features that might not be required for current use

The following information is defined as compliance check list(s). If a feature is not implemented, the implementation is considered not to comply to SOME/IP-SDs basic

c*[\(RS\\_SOMEIPSD\\_00008,](#page-9-2) [RS\\_SOMEIPSD\\_00013,](#page-10-1) [RS\\_SOMEIPSD\\_00014,](#page-10-2) [RS\\_-](#page-11-0)*

<span id="page-86-4"></span>**[PRS\_SOMEIPSD\_00497]** dThe following option types shall be implemented, when

87 of 92 Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

*[SOMEIPSD\\_00015,](#page-11-0) [RS\\_SOMEIPSD\\_00017,](#page-12-2) [RS\\_SOMEIPSD\\_00007\)](#page-9-3)*

<span id="page-86-3"></span>**[PRS\_SOMEIPSD\_00496]** dThe following entry types shall be implemented:

• IPv4 SD Endpoint Option (receiving at least)

c*[\(RS\\_SOMEIPSD\\_00025,](#page-13-0) [RS\\_SOMEIPSD\\_00007\)](#page-9-3)*

• IPv6 SD Endpoint Option (receiving at least)

c*[\(RS\\_SOMEIPSD\\_00025,](#page-13-0) [RS\\_SOMEIPSD\\_00007\)](#page-9-3)*

required:

• IPv6 Endpoint Option

• IPv6 Multicast Option

• Configuration Option

Nack using unicast.

*[SOMEIPSD\\_00007\)](#page-9-3)*

on the Client side:

ing events based on Multicast.

on the Server side:

<span id="page-87-0"></span>**[PRS\_SOMEIPSD\_00498]** dThe following option types shall be implemented, if IPv6 is

<span id="page-87-1"></span>**[PRS\_SOMEIPSD\_00500]** dThe following behaviors/reactions shall be implemented

Phase, and the Main Phase depending on the configuration.

using Unicast (no optimization based on unicast flag).

Eventgroup and react according to this specification.

Phase) on the multicast address defined by SD\_MULTICAST\_IP.

• The Server shall send a Stop Offer Service when shutting down.

• The Server shall offer services including the Initial Wait Phase, the Repetition

• The Server shall offer services using Multicast (Repetition Phase and Main

• The Server shall answer a Find Service in the Main Phase with an Offer Service

• The Server shall receive a Subscribe Eventgroup as well as a Stop Subscribe

• The Server shall send a Subscribe Eventgroup Ack and Subscribe Eventgroup

• The Server shall support controlling the sending (i.e. fan out) of SOME/IP event messages based on the subscriptions of SOME/IP-SD. This might include send-

• The Server shall support the triggering of initial SOME/IP event messages.

c*[\(RS\\_SOMEIPSD\\_00013,](#page-10-1) [RS\\_SOMEIPSD\\_00008,](#page-9-2) [RS\\_SOMEIPSD\\_00014,](#page-10-2) [RS\\_SOMEIPSD\\_00015,](#page-11-0) [RS\\_SOMEIPSD\\_00017,](#page-12-2) [RS\\_SOMEIPSD\\_00025,](#page-13-0) [RS\\_-](#page-9-3)*

<span id="page-87-2"></span>**[PRS\_SOMEIPSD\_00501]** dThe following behaviors/reactions shall be implemented

• The Client shall stop finding a service if the regular Offer Service arrives.

88 of 92 Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

• The Client shall find services using a Find Service entry and Multicast (on the multicast address defined by SD\_MULTICAST\_IP) only in the repetition phase.

• The Server does not need to answer a Find Service in the Repetition Phase.

• The Client shall react to the Servers Offer Service with a unicast SD message that includes all Subscribe Eventgroups of the services offered in the message of

• The Client shall interpret and react to the Subscribe Eventgroup Ack and Sub-

c*[\(RS\\_SOMEIPSD\\_00008,](#page-9-2) [RS\\_SOMEIPSD\\_00015,](#page-11-0) [RS\\_SOMEIPSD\\_00025,](#page-13-0) [RS\\_-](#page-9-3)*

<span id="page-88-0"></span>**[PRS\_SOMEIPSD\_00502]** dThe following behavior and configuration constraints shall

• The Client shall be able handle Eventgroups if only the TTL of the SD Timings is specified. This means that of all the timings for the Initial Wait Phase, the Repetition Phase, and the Main Phase only TTL is configured. This means the

• The Client shall answer to an Offer Service with a Subscribe Eventgroup even without configuration of the Request-Response-Delay, meaning it should not wait

c*[\(RS\\_SOMEIPSD\\_00025,](#page-13-0) [RS\\_SOMEIPSD\\_00020,](#page-12-4) [RS\\_SOMEIPSD\\_00024,](#page-13-2) [RS\\_-](#page-9-3)*

<span id="page-88-1"></span>**[PRS\_SOMEIPSD\_00503]** dThe Client and Server shall implement the Reboot Detection as specified in this document and react accordingly. This includes but is not limited

• Keeping a Session ID counter only used for sending Multicast SD messages.

• Understanding Session ID and Reboot Flag according to this specification.

• Detecting reboot based on this specification and reaction accordingly.

• Keeping Session ID counters for every Unicast relation for sending Unicast SD

• Keeping a Multicast Session ID counter per ECU that exchanges Multicast SD

• Keeping a Unicast Session ID counter per ECU that exchanges Unicast SD mes-

• Correctly interpreting the IPv4 and IPv6 SD Endpoint Options in regard to Reboot

<span id="page-88-2"></span>**[PRS\_SOMEIPSD\_00504]** dThe Client and Server shall implement the "Endpoint Han-

89 of 92 Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

• Setting Session ID and Reboot Flag according to this specification.

the Server that the client currently wants to subscribe to.

scribe Eventgroup Nack as specified in this document.

client shall only react on the Offer Service by the Server.

*[SOMEIPSD\\_00007\)](#page-9-3)*

*[SOMEIPSD\\_00007\)](#page-9-3)*

messages.

Detection.

messages with this ECU.

c*[\(RS\\_SOMEIPSD\\_00018,](#page-12-5) [RS\\_SOMEIPSD\\_00007\)](#page-9-3)*

dling for Service and Events". This includes but is not limited to:

sages with this ECU.

to:

be supported by the Client:

but answer instantaneously.

• Adding 1 Endpoint Option UDP to an Offer Service if UDP is needed.

• Adding 1 Endpoint Option TCP to an Offer Service if TCP is needed.

required.

required.

*[SOMEIPSD\\_00007\)](#page-9-3)*

the following is required:

different Major Versions.

are required.

ported as described above.

*[SOMEIPSD\\_00015,](#page-11-0) [RS\\_SOMEIPSD\\_00007\)](#page-9-3)*

<span id="page-89-0"></span>**6.3 Migration and Compatibility**

tion of these Endpoint and Multicast Options.

of the Address and Port number in the outer layers.

<span id="page-89-1"></span>**6.3.1 Supporting multiple versions of the same service.**

shall use the Major Version as 0xFF (all versions).

• The client shall subscribe to events of the service version it needs.

different incompatible versions of the same service.

• Adding 1 Endpoint Option UDP to Subscribe Eventgroup if events over UDP are

• Adding 1 Endpoint Option TCP to Subscribe Eventgroup if events over TCP are

• Adding 1 Multicast Option UDP to Subscribe Eventgroup Ack if multicast events

• Understanding and acting according to the Endpoint and Multicast Options trans-

• Overwriting preconfigured values (e.g. IP Addresses and Ports) with the informa-

• Interpreting incoming IPv4 and IPv6 Endpoint Options as SD endpoints instead

c*[\(RS\\_SOMEIPSD\\_00025,](#page-13-0) [RS\\_SOMEIPSD\\_00013,](#page-10-1) [RS\\_SOMEIPSD\\_00015,](#page-11-0) [RS\\_-](#page-9-3)*

<span id="page-89-3"></span>**[PRS\_SOMEIPSD\_00821]** dThe Client and Server shall implement the explicit requesting of Initial Events.c*[\(RS\\_SOMEIPSD\\_00025,](#page-13-0) [RS\\_SOMEIPSD\\_00013,](#page-10-1) [RS\\_-](#page-11-0)*

In order to support migrations scenarios ECUs shall support serving as well as using

<span id="page-89-2"></span>**[PRS\_SOMEIPSD\_00512]** dIn order to support a Service with more than one version

• The server shall offer the service instance of this service once per major version.

• The client shall find the service instances once per supported major version or

• All SOME/IP-SD entries shall use the same Service-IDs and Instance-IDs but

90 of 92 Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

• The server has to demultiplex messages based on the socket they arrive, Message-ID, Major Versions and relay it based on these conditions internally to

c*[\(RS\\_SOMEIPSD\\_00025,](#page-13-0) [RS\\_SOMEIPSD\\_00008,](#page-9-2) [RS\\_SOMEIPSD\\_00013,](#page-10-1) [RS\\_-](#page-11-0)*

<span id="page-90-0"></span>**[PRS\_SOMEIPSD\_00806]** dIn one VLAN there shall be at most one service instance with the same Service ID, Major Version and Instance ID. This applies to the server and to the client Network Nodes.c*[\(RS\\_SOMEIPSD\\_00025,](#page-13-0) [RS\\_SOMEIPSD\\_00008,](#page-9-2)*

Note: Configuring more than one service instance on one Network Node that differs only in the Minor Version is not allowed since they can not be distinguished in Event-

91 of 92 Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

*[RS\\_SOMEIPSD\\_00013,](#page-10-1) [RS\\_SOMEIPSD\\_00015,](#page-11-0) [RS\\_SOMEIPSD\\_00005\)](#page-8-1)*

the correct receiver.

group entries.

*[SOMEIPSD\\_00015,](#page-11-0) [RS\\_SOMEIPSD\\_00005\)](#page-8-1)*

<span id="page-91-0"></span>**7 References**

AUTOSAR\_TR\_Glossary

<span id="page-91-2"></span>[2] SOME/IP Protocol Specification

AUTOSAR\_PRS\_SOMEIPProtocol

92 of 92 Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

**References**

<span id="page-91-1"></span>[1] Glossary