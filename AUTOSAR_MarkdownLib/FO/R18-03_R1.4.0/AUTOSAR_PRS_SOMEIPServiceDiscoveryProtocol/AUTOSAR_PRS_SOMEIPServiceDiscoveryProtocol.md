Protocol Specification

• No content changes

• minor changes

• Editorial changes

and defined

reordered

Initial Release

Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

— AUTOSAR CONFIDENTIAL —

• Configuration Parameters SD\_PORT and SD\_MULTICAST\_IP are added

• Rules relating to Options are

**Document Title** SOME/IP Service Discovery

**Document Change History**

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Foundation

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 802

**Document Status** Final

**Part of Standard Release** 1.4.0

2018-03-29 1.4.0

2017-12-08 1.3.0

2017-10-27 1.2.0

2017-03-31 1.1.0

2016-11-30 1.0.0

1 of 74

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

2 of 74

writing from the publisher.

[1 Introduction and overview](#page-4-0) 5

[2 Protocol Requirements](#page-6-0) 7

[3 Acronyms and Abbreviations](#page-14-0) 15

[4 Protocol specification](#page-16-0) 17

[4.1 SOME/IP Service Discovery \(SOME/IP-SD\)](#page-16-1) . . . . . . . . . . . . . . . 17 [4.1.1 General](#page-16-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [4.1.1.1 Terms and Definitions](#page-16-3) . . . . . . . . . . . . . . . . . 17 [4.1.2 SOME/IP-SD Message Format](#page-16-4) . . . . . . . . . . . . . . . . . 17 [4.1.2.1 General Requirements](#page-16-5) . . . . . . . . . . . . . . . . . 17 [4.1.2.2 SOME/IP-SD Header](#page-19-0) . . . . . . . . . . . . . . . . . . 20 [4.1.2.3 Entry Format](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . 23 [4.1.2.4 Options Format](#page-25-0) . . . . . . . . . . . . . . . . . . . . . 26 [4.1.2.5 Service Entries](#page-35-0) . . . . . . . . . . . . . . . . . . . . . 36 [4.1.2.6 Endpoint Handling for Services and Events](#page-38-0) . . . . . 39 [4.1.3 Service Discovery Messages](#page-41-0) . . . . . . . . . . . . . . . . . . 42 [4.1.3.1 Eventgroup Entry](#page-41-1) . . . . . . . . . . . . . . . . . . . . 42 [4.1.4 Service Discovery Communication Behavior](#page-44-0) . . . . . . . . . 45 [4.1.4.1 Startup Behavior](#page-44-1) . . . . . . . . . . . . . . . . . . . . 45 [4.1.4.2 Server Answer Behavior](#page-46-0) . . . . . . . . . . . . . . . . 47 [4.1.4.3 Shutdown Behavior](#page-47-0) . . . . . . . . . . . . . . . . . . . 48 [4.1.4.4 State Machines](#page-48-0) . . . . . . . . . . . . . . . . . . . . . 49 [4.1.4.5 SOME/IP-SD Mechanisms and Errors](#page-50-0) . . . . . . . . 51 [4.1.4.6 Error Handling](#page-52-0) . . . . . . . . . . . . . . . . . . . . . 53 [4.1.5 Announcing non-SOME/IP protocols with SOME/IP-SD](#page-54-0) . . . 55 [4.1.6 Publish/Subscribe with SOME/IP and SOME/IP-SD](#page-56-0) . . . . . 57

[4.1.7 Reserved and special identifiers for SOME/IP and SOME/IP-](#page-65-0)

[5 Configuration Parameters](#page-67-0) 68

[6 Protocol Usage](#page-68-0) 69

— AUTOSAR CONFIDENTIAL —

[6.1 Security Considerations for SOME/IP-SD Options](#page-68-1) . . . . . . . . . . . . 69 [6.2 Mandatory Feature Set and Basic Behavior](#page-68-2) . . . . . . . . . . . . . . . 69 [6.3 Migration and Compatibility](#page-71-0) . . . . . . . . . . . . . . . . . . . . . . . . 72 [6.3.1 Supporting multiple versions of the same service.](#page-71-1) . . . . . . 72

[SD.](#page-65-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 66

Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

[2.1 Requirements Traceability](#page-6-1) . . . . . . . . . . . . . . . . . . . . . . . . . 7

[1.1 Protocol purpose and objectives](#page-4-1) . . . . . . . . . . . . . . . . . . . . . . 5 [1.2 Applicability of the protocol](#page-4-2) . . . . . . . . . . . . . . . . . . . . . . . . . 5 [1.2.1 Constraints and assumptions](#page-4-3) . . . . . . . . . . . . . . . . . . 5 [1.3 Dependencies](#page-4-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 5 [1.3.1 Dependencies to other protocol layers](#page-4-5) . . . . . . . . . . . . . 5

**Table of Contents**

3 of 74

[7 References](#page-73-0) 74

— AUTOSAR CONFIDENTIAL —

Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

4 of 74

This protocol specification specifies the format, message sequences and semantics of

The main tasks of the Service Discovery Protocol are communicating the availability functional entities called services in the in-vehicle communication as well as controlling the send behavior of event messages. This allows sending only event messages to receivers requiring them (Publish/Subscribe). The solution described here is also known as SOME/IP-SD (Scalable service-Oriented MiddlewarE over IP - Service Discovery).

SOME/IP SD can be used for service discovery in automotive vehicle networks.

SOME/IP-SD depends on SOME/IP. SOME/IP itself supports both TCP and UDP communications but SOME/IP SD is constraint to use SOME/IP only over UDP (See

— AUTOSAR CONFIDENTIAL —

Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

Currently SOME/IP-SD supports only IP based communication.

<span id="page-4-0"></span>**1 Introduction and overview**

<span id="page-4-1"></span>**1.1 Protocol purpose and objectives**

• Detect if service instances are running.

<span id="page-4-2"></span>**1.2 Applicability of the protocol**

<span id="page-4-3"></span>**1.2.1 Constraints and assumptions**

<span id="page-4-5"></span>**1.3.1 Dependencies to other protocol layers**

<span id="page-4-4"></span>**1.3 Dependencies**

[\[PRS\\_SOMEIPSD\\_00220\]](#page-16-6)).

5 of 74

• Implement the Publish/Subscribe handling.

SOME/IP-SD is used to

• Locate service instances.

the Protocol SOME/IP Service Discovery (SOME/IP-SD).

**Figure 1.1: SOME/IP-SD Dependencies to other protocol layers**

— AUTOSAR CONFIDENTIAL —

Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

6 of 74

<span id="page-6-0"></span>**2 Protocol Requirements**

<span id="page-6-1"></span>**2.1 Requirements Traceability**

**Feature Description Satisfied by**

shall be used on top of SOME/IP

shall support unicast messages

shall support multicast messages

— AUTOSAR CONFIDENTIAL —

Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

<span id="page-6-3"></span>**[RS\_SOMEIPSD\_00001]** SOME/IP Service Discovery Protocol

Protocol

<span id="page-6-4"></span>**[RS\_SOMEIPSD\_00002]** SOME/IP Service Discovery Protocol

<span id="page-6-2"></span>**[RS\_SOMEIPSD\_00003]** SOME/IP Service Discovery Protocol

7 of 74

AUTOSAR FO Release 1.4.0

[\[PRS\\_SOMEIPSD\\_00151\]](#page-17-0) [\[PRS\\_SOMEIPSD\\_00152\]](#page-17-1) [\[PRS\\_SOMEIPSD\\_00153\]](#page-17-2) [\[PRS\\_SOMEIPSD\\_00154\]](#page-17-3) [\[PRS\\_SOMEIPSD\\_00155\]](#page-17-4) [\[PRS\\_SOMEIPSD\\_00156\]](#page-17-5) [\[PRS\\_SOMEIPSD\\_00157\]](#page-17-6) [\[PRS\\_SOMEIPSD\\_00158\]](#page-17-7) [\[PRS\\_SOMEIPSD\\_00159\]](#page-18-0) [\[PRS\\_SOMEIPSD\\_00160\]](#page-18-1) [\[PRS\\_SOMEIPSD\\_00161\]](#page-18-2) [\[PRS\\_SOMEIPSD\\_00162\]](#page-18-3) [\[PRS\\_SOMEIPSD\\_00163\]](#page-18-4) [\[PRS\\_SOMEIPSD\\_00164\]](#page-18-5) [\[PRS\\_SOMEIPSD\\_00250\]](#page-17-8) [\[PRS\\_SOMEIPSD\\_00251\]](#page-16-7) [\[PRS\\_SOMEIPSD\\_00252\]](#page-19-1) [\[PRS\\_SOMEIPSD\\_00600\]](#page-41-2)

[\[PRS\\_SOMEIPSD\\_00256\]](#page-20-0) [\[PRS\\_SOMEIPSD\\_00259\]](#page-21-0) [\[PRS\\_SOMEIPSD\\_00540\]](#page-21-1) [\[PRS\\_SOMEIPSD\\_00601\]](#page-41-3) [\[PRS\\_SOMEIPSD\\_00602\]](#page-41-4) [\[PRS\\_SOMEIPSD\\_00631\]](#page-20-1) [\[PRS\\_SOMEIPSD\\_00700\]](#page-21-2) [\[PRS\\_SOMEIPSD\\_00701\]](#page-21-3) [\[PRS\\_SOMEIPSD\\_00702\]](#page-21-4)

[\[PRS\\_SOMEIPSD\\_00238\]](#page-16-8) [\[PRS\\_SOMEIPSD\\_00239\]](#page-16-9) [\[PRS\\_SOMEIPSD\\_00256\]](#page-20-0) [\[PRS\\_SOMEIPSD\\_00323\]](#page-30-0) [\[PRS\\_SOMEIPSD\\_00324\]](#page-30-1) [\[PRS\\_SOMEIPSD\\_00325\]](#page-30-2) [\[PRS\\_SOMEIPSD\\_00326\]](#page-30-3) [\[PRS\\_SOMEIPSD\\_00327\]](#page-31-0) [\[PRS\\_SOMEIPSD\\_00329\]](#page-31-1) [\[PRS\\_SOMEIPSD\\_00331\]](#page-31-2) [\[PRS\\_SOMEIPSD\\_00332\]](#page-31-3) [\[PRS\\_SOMEIPSD\\_00333\]](#page-31-4) [\[PRS\\_SOMEIPSD\\_00334\]](#page-32-0) [\[PRS\\_SOMEIPSD\\_00336\]](#page-32-1) [\[PRS\\_SOMEIPSD\\_00545\]](#page-32-2) [\[PRS\\_SOMEIPSD\\_00601\]](#page-41-3) [\[PRS\\_SOMEIPSD\\_00603\]](#page-41-5) [\[PRS\\_SOMEIPSD\\_00631\]](#page-20-1)

<span id="page-7-1"></span>**[RS\_SOMEIPSD\_00004]** SOME/IP Service Discovery Protocol

<span id="page-7-2"></span>**[RS\_SOMEIPSD\_00005]** SOME/IP Service Discovery Protocol

<span id="page-7-0"></span>**[RS\_SOMEIPSD\_00006]** SOME/IP Service Discovery Protocol

8 of 74

same service

Discovery message

shall support SOME/IP and non-SOME/IP services

shall support different versions of the

shall define the format of the Service

— AUTOSAR CONFIDENTIAL —

Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

AUTOSAR FO Release 1.4.0

[\[PRS\\_SOMEIPSD\\_00437\]](#page-54-1) [\[PRS\\_SOMEIPSD\\_00438\]](#page-54-2) [\[PRS\\_SOMEIPSD\\_00439\]](#page-54-3) [\[PRS\\_SOMEIPSD\\_00440\]](#page-54-4)

[\[PRS\\_SOMEIPSD\\_00512\]](#page-71-2)

[\[PRS\\_SOMEIPSD\\_00253\]](#page-19-2) [\[PRS\\_SOMEIPSD\\_00254\]](#page-20-2) [\[PRS\\_SOMEIPSD\\_00255\]](#page-20-3) [\[PRS\\_SOMEIPSD\\_00258\]](#page-21-5) [\[PRS\\_SOMEIPSD\\_00261\]](#page-21-6) [\[PRS\\_SOMEIPSD\\_00262\]](#page-21-7) [\[PRS\\_SOMEIPSD\\_00263\]](#page-21-8) [\[PRS\\_SOMEIPSD\\_00264\]](#page-21-9) [\[PRS\\_SOMEIPSD\\_00265\]](#page-22-1) [\[PRS\\_SOMEIPSD\\_00266\]](#page-22-2) [\[PRS\\_SOMEIPSD\\_00267\]](#page-22-3) [\[PRS\\_SOMEIPSD\\_00268\]](#page-22-4) [\[PRS\\_SOMEIPSD\\_00269\]](#page-22-5) [\[PRS\\_SOMEIPSD\\_00270\]](#page-23-0) [\[PRS\\_SOMEIPSD\\_00271\]](#page-23-1) [\[PRS\\_SOMEIPSD\\_00273\]](#page-25-1) [\[PRS\\_SOMEIPSD\\_00274\]](#page-25-2) [\[PRS\\_SOMEIPSD\\_00276\]](#page-25-3) [\[PRS\\_SOMEIPSD\\_00277\]](#page-25-4) [\[PRS\\_SOMEIPSD\\_00278\]](#page-25-5) [\[PRS\\_SOMEIPSD\\_00279\]](#page-25-6) [\[PRS\\_SOMEIPSD\\_00280\]](#page-25-7) [\[PRS\\_SOMEIPSD\\_00281\]](#page-26-0) [\[PRS\\_SOMEIPSD\\_00282\]](#page-26-1) [\[PRS\\_SOMEIPSD\\_00283\]](#page-26-2) [\[PRS\\_SOMEIPSD\\_00284\]](#page-26-3) [\[PRS\\_SOMEIPSD\\_00285\]](#page-26-4) [\[PRS\\_SOMEIPSD\\_00286\]](#page-26-5) [\[PRS\\_SOMEIPSD\\_00287\]](#page-26-6) [\[PRS\\_SOMEIPSD\\_00289\]](#page-26-7) [\[PRS\\_SOMEIPSD\\_00305\]](#page-28-0) [\[PRS\\_SOMEIPSD\\_00306\]](#page-28-1) [\[PRS\\_SOMEIPSD\\_00307\]](#page-28-2) [\[PRS\\_SOMEIPSD\\_00308\]](#page-28-3) [\[PRS\\_SOMEIPSD\\_00310\]](#page-28-4) [\[PRS\\_SOMEIPSD\\_00314\]](#page-29-0) [\[PRS\\_SOMEIPSD\\_00315\]](#page-29-1) [\[PRS\\_SOMEIPSD\\_00317\]](#page-29-2) [\[PRS\\_SOMEIPSD\\_00319\]](#page-30-4) [\[PRS\\_SOMEIPSD\\_00320\]](#page-30-5) [\[PRS\\_SOMEIPSD\\_00321\]](#page-30-6) [\[PRS\\_SOMEIPSD\\_00380\]](#page-28-5) [\[PRS\\_SOMEIPSD\\_00547\]](#page-33-0) [\[PRS\\_SOMEIPSD\\_00548\]](#page-33-1) [\[PRS\\_SOMEIPSD\\_00549\]](#page-33-2) [\[PRS\\_SOMEIPSD\\_00550\]](#page-33-3) [\[PRS\\_SOMEIPSD\\_00551\]](#page-33-4) [\[PRS\\_SOMEIPSD\\_00552\]](#page-33-5)

<span id="page-8-2"></span>**[RS\_SOMEIPSD\_00007]** SOME/IP Service Discovery Protocol

<span id="page-8-1"></span>**[RS\_SOMEIPSD\_00008]** SOME/IP Service Discovery Protocol

<span id="page-8-0"></span>**[RS\_SOMEIPSD\_00009]** SOME/IP Service Discovery Protocol

9 of 74

service instances

names of services

shall define ordered feature sets for compliance of implementations

shall support to find the location of

shall support to transport text-based

— AUTOSAR CONFIDENTIAL —

Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

AUTOSAR FO Release 1.4.0

[\[PRS\\_SOMEIPSD\\_00554\]](#page-34-0) [\[PRS\\_SOMEIPSD\\_00555\]](#page-34-1) [\[PRS\\_SOMEIPSD\\_00556\]](#page-34-2) [\[PRS\\_SOMEIPSD\\_00557\]](#page-35-1) [\[PRS\\_SOMEIPSD\\_00558\]](#page-35-2) [\[PRS\\_SOMEIPSD\\_00559\]](#page-35-3) [\[PRS\\_SOMEIPSD\\_00650\]](#page-33-6) [\[PRS\\_SOMEIPSD\\_00651\]](#page-33-7) [\[PRS\\_SOMEIPSD\\_00653\]](#page-34-3) [\[PRS\\_SOMEIPSD\\_00654\]](#page-34-4) [\[PRS\\_SOMEIPSD\\_00710\]](#page-34-5) [\[PRS\\_SOMEIPSD\\_00807\]](#page-29-3)

[\[PRS\\_SOMEIPSD\\_00496\]](#page-68-3) [\[PRS\\_SOMEIPSD\\_00497\]](#page-68-4) [\[PRS\\_SOMEIPSD\\_00498\]](#page-69-0) [\[PRS\\_SOMEIPSD\\_00500\]](#page-69-1) [\[PRS\\_SOMEIPSD\\_00501\]](#page-69-2) [\[PRS\\_SOMEIPSD\\_00502\]](#page-70-0) [\[PRS\\_SOMEIPSD\\_00503\]](#page-70-1) [\[PRS\\_SOMEIPSD\\_00504\]](#page-70-2) [\[PRS\\_SOMEIPSD\\_00821\]](#page-71-3)

[\[PRS\\_SOMEIPSD\\_00350\]](#page-35-4) [\[PRS\\_SOMEIPSD\\_00351\]](#page-35-5) [\[PRS\\_SOMEIPSD\\_00496\]](#page-68-3) [\[PRS\\_SOMEIPSD\\_00500\]](#page-69-1) [\[PRS\\_SOMEIPSD\\_00501\]](#page-69-2) [\[PRS\\_SOMEIPSD\\_00512\]](#page-71-2) [\[PRS\\_SOMEIPSD\\_00528\]](#page-36-0) [\[PRS\\_SOMEIPSD\\_00583\]](#page-37-0)

[\[PRS\\_SOMEIPSD\\_00277\]](#page-25-4)

<span id="page-9-0"></span>**[RS\_SOMEIPSD\_00010]** SOME/IP Service Discovery Protocol

<span id="page-9-1"></span>**[RS\_SOMEIPSD\_00011]** SOME/IP Service Discovery Protocol

<span id="page-9-2"></span>**[RS\_SOMEIPSD\_00012]** SOME/IP Service Discovery Protocol

10 of 74

instances are active

shall provide support for load balancing

shall support to detect whether service

— AUTOSAR CONFIDENTIAL —

Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

optional data

shall provide support to transport

AUTOSAR FO Release 1.4.0

[\[PRS\\_SOMEIPSD\\_00220\]](#page-16-6) [\[PRS\\_SOMEIPSD\\_00305\]](#page-28-0) [\[PRS\\_SOMEIPSD\\_00306\]](#page-28-1) [\[PRS\\_SOMEIPSD\\_00307\]](#page-28-2) [\[PRS\\_SOMEIPSD\\_00308\]](#page-28-3) [\[PRS\\_SOMEIPSD\\_00310\]](#page-28-4) [\[PRS\\_SOMEIPSD\\_00314\]](#page-29-0) [\[PRS\\_SOMEIPSD\\_00315\]](#page-29-1) [\[PRS\\_SOMEIPSD\\_00317\]](#page-29-2) [\[PRS\\_SOMEIPSD\\_00319\]](#page-30-4) [\[PRS\\_SOMEIPSD\\_00320\]](#page-30-5) [\[PRS\\_SOMEIPSD\\_00321\]](#page-30-6) [\[PRS\\_SOMEIPSD\\_00380\]](#page-28-5) [\[PRS\\_SOMEIPSD\\_00547\]](#page-33-0) [\[PRS\\_SOMEIPSD\\_00548\]](#page-33-1) [\[PRS\\_SOMEIPSD\\_00549\]](#page-33-2) [\[PRS\\_SOMEIPSD\\_00550\]](#page-33-3) [\[PRS\\_SOMEIPSD\\_00551\]](#page-33-4) [\[PRS\\_SOMEIPSD\\_00552\]](#page-33-5) [\[PRS\\_SOMEIPSD\\_00554\]](#page-34-0) [\[PRS\\_SOMEIPSD\\_00555\]](#page-34-1) [\[PRS\\_SOMEIPSD\\_00556\]](#page-34-2) [\[PRS\\_SOMEIPSD\\_00557\]](#page-35-1) [\[PRS\\_SOMEIPSD\\_00558\]](#page-35-2) [\[PRS\\_SOMEIPSD\\_00559\]](#page-35-3) [\[PRS\\_SOMEIPSD\\_00650\]](#page-33-6) [\[PRS\\_SOMEIPSD\\_00651\]](#page-33-7) [\[PRS\\_SOMEIPSD\\_00653\]](#page-34-3) [\[PRS\\_SOMEIPSD\\_00654\]](#page-34-4) [\[PRS\\_SOMEIPSD\\_00710\]](#page-34-5) [\[PRS\\_SOMEIPSD\\_00807\]](#page-29-3)

[\[PRS\\_SOMEIPSD\\_00542\]](#page-27-0) [\[PRS\\_SOMEIPSD\\_00544\]](#page-27-1) [\[PRS\\_SOMEIPSD\\_00584\]](#page-27-2) [\[PRS\\_SOMEIPSD\\_00711\]](#page-27-3) [\[PRS\\_SOMEIPSD\\_00712\]](#page-27-4) [\[PRS\\_SOMEIPSD\\_00713\]](#page-27-5)

[\[PRS\\_SOMEIPSD\\_00133\]](#page-44-2) [\[PRS\\_SOMEIPSD\\_00397\]](#page-44-3) [\[PRS\\_SOMEIPSD\\_00427\]](#page-47-1)

<span id="page-10-0"></span>**[RS\_SOMEIPSD\_00013]** SOME/IP Service Discovery Protocol

<span id="page-10-1"></span>**[RS\_SOMEIPSD\_00014]** SOME/IP Service Discovery Protocol

<span id="page-10-2"></span>**[RS\_SOMEIPSD\_00015]** SOME/IP Service Discovery Protocol

11 of 74

shall support to offer published services

shall support to stop offering services

shall support to subscribe to events

— AUTOSAR CONFIDENTIAL —

Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

AUTOSAR FO Release 1.4.0

[\[PRS\\_SOMEIPSD\\_00355\]](#page-36-1) [\[PRS\\_SOMEIPSD\\_00356\]](#page-36-2) [\[PRS\\_SOMEIPSD\\_00357\]](#page-37-1) [\[PRS\\_SOMEIPSD\\_00358\]](#page-37-2) [\[PRS\\_SOMEIPSD\\_00359\]](#page-37-3) [\[PRS\\_SOMEIPSD\\_00360\]](#page-38-1) [\[PRS\\_SOMEIPSD\\_00361\]](#page-38-2) [\[PRS\\_SOMEIPSD\\_00362\]](#page-38-3) [\[PRS\\_SOMEIPSD\\_00443\]](#page-56-1) [\[PRS\\_SOMEIPSD\\_00446\]](#page-56-2) [\[PRS\\_SOMEIPSD\\_00457\]](#page-59-0) [\[PRS\\_SOMEIPSD\\_00480\]](#page-39-0) [\[PRS\\_SOMEIPSD\\_00481\]](#page-39-1) [\[PRS\\_SOMEIPSD\\_00496\]](#page-68-3) [\[PRS\\_SOMEIPSD\\_00500\]](#page-69-1) [\[PRS\\_SOMEIPSD\\_00504\]](#page-70-2) [\[PRS\\_SOMEIPSD\\_00512\]](#page-71-2) [\[PRS\\_SOMEIPSD\\_00529\]](#page-36-3) [\[PRS\\_SOMEIPSD\\_00530\]](#page-36-4) [\[PRS\\_SOMEIPSD\\_00583\]](#page-37-0) [\[PRS\\_SOMEIPSD\\_00801\]](#page-38-4) [\[PRS\\_SOMEIPSD\\_00802\]](#page-38-5) [\[PRS\\_SOMEIPSD\\_00821\]](#page-71-3)

[\[PRS\\_SOMEIPSD\\_00363\]](#page-37-4) [\[PRS\\_SOMEIPSD\\_00364\]](#page-37-5) [\[PRS\\_SOMEIPSD\\_00443\]](#page-56-1) [\[PRS\\_SOMEIPSD\\_00446\]](#page-56-2) [\[PRS\\_SOMEIPSD\\_00496\]](#page-68-3) [\[PRS\\_SOMEIPSD\\_00500\]](#page-69-1) [\[PRS\\_SOMEIPSD\\_00583\]](#page-37-0)

[\[PRS\\_SOMEIPSD\\_00120\]](#page-61-0) [\[PRS\\_SOMEIPSD\\_00121\]](#page-61-1) [\[PRS\\_SOMEIPSD\\_00122\]](#page-61-2) [\[PRS\\_SOMEIPSD\\_00123\]](#page-61-3) [\[PRS\\_SOMEIPSD\\_00385\]](#page-41-6) [\[PRS\\_SOMEIPSD\\_00386\]](#page-41-7) [\[PRS\\_SOMEIPSD\\_00387\]](#page-42-0) [\[PRS\\_SOMEIPSD\\_00390\]](#page-42-1) [\[PRS\\_SOMEIPSD\\_00391\]](#page-42-2) [\[PRS\\_SOMEIPSD\\_00392\]](#page-43-0) [\[PRS\\_SOMEIPSD\\_00393\]](#page-43-1) [\[PRS\\_SOMEIPSD\\_00394\]](#page-43-2) [\[PRS\\_SOMEIPSD\\_00443\]](#page-56-1) [\[PRS\\_SOMEIPSD\\_00446\]](#page-56-2) [\[PRS\\_SOMEIPSD\\_00449\]](#page-56-3) [\[PRS\\_SOMEIPSD\\_00450\]](#page-57-0) [\[PRS\\_SOMEIPSD\\_00453\]](#page-58-0) [\[PRS\\_SOMEIPSD\\_00457\]](#page-59-0) [\[PRS\\_SOMEIPSD\\_00461\]](#page-60-0) [\[PRS\\_SOMEIPSD\\_00462\]](#page-60-1) [\[PRS\\_SOMEIPSD\\_00463\]](#page-60-2) [\[PRS\\_SOMEIPSD\\_00464\]](#page-61-4) [\[PRS\\_SOMEIPSD\\_00465\]](#page-61-5) [\[PRS\\_SOMEIPSD\\_00466\]](#page-62-0)

<span id="page-11-0"></span>**[RS\_SOMEIPSD\_00016]** SOME/IP Service Discovery Protocol

<span id="page-11-1"></span>**[RS\_SOMEIPSD\_00017]** SOME/IP Service Discovery Protocol

events

<span id="page-11-2"></span>**[RS\_SOMEIPSD\_00018]** SOME/IP Service Discovery Protocol

12 of 74

service providers

shall support to deny subscriptions

shall support to stop subscriptions to

shall support reboot detection of

— AUTOSAR CONFIDENTIAL —

Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

AUTOSAR FO Release 1.4.0

[\[PRS\\_SOMEIPSD\\_00467\]](#page-62-1) [\[PRS\\_SOMEIPSD\\_00468\]](#page-63-0) [\[PRS\\_SOMEIPSD\\_00470\]](#page-64-0) [\[PRS\\_SOMEIPSD\\_00472\]](#page-65-1) [\[PRS\\_SOMEIPSD\\_00484\]](#page-39-2) [\[PRS\\_SOMEIPSD\\_00486\]](#page-39-3) [\[PRS\\_SOMEIPSD\\_00487\]](#page-39-4) [\[PRS\\_SOMEIPSD\\_00488\]](#page-39-5) [\[PRS\\_SOMEIPSD\\_00489\]](#page-39-6) [\[PRS\\_SOMEIPSD\\_00490\]](#page-39-7) [\[PRS\\_SOMEIPSD\\_00496\]](#page-68-3) [\[PRS\\_SOMEIPSD\\_00500\]](#page-69-1) [\[PRS\\_SOMEIPSD\\_00501\]](#page-69-2) [\[PRS\\_SOMEIPSD\\_00504\]](#page-70-2) [\[PRS\\_SOMEIPSD\\_00512\]](#page-71-2) [\[PRS\\_SOMEIPSD\\_00527\]](#page-43-3) [\[PRS\\_SOMEIPSD\\_00566\]](#page-43-4) [\[PRS\\_SOMEIPSD\\_00570\]](#page-57-1) [\[PRS\\_SOMEIPSD\\_00571\]](#page-62-2) [\[PRS\\_SOMEIPSD\\_00572\]](#page-62-3) [\[PRS\\_SOMEIPSD\\_00577\]](#page-61-6) [\[PRS\\_SOMEIPSD\\_00583\]](#page-37-0) [\[PRS\\_SOMEIPSD\\_00703\]](#page-56-4) [\[PRS\\_SOMEIPSD\\_00704\]](#page-56-5) [\[PRS\\_SOMEIPSD\\_00821\]](#page-71-3) [\[PRS\\_SOMEIPSD\\_00822\]](#page-61-7) [\[PRS\\_SOMEIPSD\\_00823\]](#page-61-8)

[\[PRS\\_SOMEIPSD\\_00134\]](#page-64-1) [\[PRS\\_SOMEIPSD\\_00443\]](#page-56-1) [\[PRS\\_SOMEIPSD\\_00446\]](#page-56-2) [\[PRS\\_SOMEIPSD\\_00466\]](#page-62-0) [\[PRS\\_SOMEIPSD\\_00467\]](#page-62-1) [\[PRS\\_SOMEIPSD\\_00468\]](#page-63-0) [\[PRS\\_SOMEIPSD\\_00583\]](#page-37-0)

[\[PRS\\_SOMEIPSD\\_00388\]](#page-42-3) [\[PRS\\_SOMEIPSD\\_00389\]](#page-42-4) [\[PRS\\_SOMEIPSD\\_00427\]](#page-47-1) [\[PRS\\_SOMEIPSD\\_00428\]](#page-47-2) [\[PRS\\_SOMEIPSD\\_00429\]](#page-47-3) [\[PRS\\_SOMEIPSD\\_00430\]](#page-48-1) [\[PRS\\_SOMEIPSD\\_00431\]](#page-48-2) [\[PRS\\_SOMEIPSD\\_00432\]](#page-48-3) [\[PRS\\_SOMEIPSD\\_00452\]](#page-58-1) [\[PRS\\_SOMEIPSD\\_00453\]](#page-58-0) [\[PRS\\_SOMEIPSD\\_00454\]](#page-59-1) [\[PRS\\_SOMEIPSD\\_00496\]](#page-68-3) [\[PRS\\_SOMEIPSD\\_00500\]](#page-69-1) [\[PRS\\_SOMEIPSD\\_00574\]](#page-42-5) [\[PRS\\_SOMEIPSD\\_00751\]](#page-47-4) [\[PRS\\_SOMEIPSD\\_00752\]](#page-47-5)

[\[PRS\\_SOMEIPSD\\_00503\]](#page-70-1)

<span id="page-12-3"></span>**[RS\_SOMEIPSD\_00019]** SOME/IP Service Discovery Protocol

<span id="page-12-4"></span>**[RS\_SOMEIPSD\_00020]** SOME/IP Service Discovery Protocol

<span id="page-12-1"></span>**[RS\_SOMEIPSD\_00021]** SOME/IP Service Discovery protocol

services

<span id="page-12-0"></span>**[RS\_SOMEIPSD\_00025]** SOME/IP Service Discovery messages

<span id="page-12-2"></span>**[RS\_SOMEIPSD\_00022]** SOME/IP Service Discovery shall

<span id="page-12-5"></span>**[RS\_SOMEIPSD\_00024]** SOME/IP Service Discovery shall

13 of 74

shall support TTL

shall standardize error handling

shall provide functionality to discover

shall contain information how to contact

— AUTOSAR CONFIDENTIAL —

Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

operate in a distributed manner

support configurable timings

the communication partner

AUTOSAR FO Release 1.4.0

[\[PRS\\_SOMEIPSD\\_00124\]](#page-53-0) [\[PRS\\_SOMEIPSD\\_00125\]](#page-53-1) [\[PRS\\_SOMEIPSD\\_00126\]](#page-53-2) [\[PRS\\_SOMEIPSD\\_00127\]](#page-53-3) [\[PRS\\_SOMEIPSD\\_00128\]](#page-53-4) [\[PRS\\_SOMEIPSD\\_00129\]](#page-53-5) [\[PRS\\_SOMEIPSD\\_00130\]](#page-53-6) [\[PRS\\_SOMEIPSD\\_00131\]](#page-53-7) [\[PRS\\_SOMEIPSD\\_00132\]](#page-54-5) [\[PRS\\_SOMEIPSD\\_00454\]](#page-59-1) [\[PRS\\_SOMEIPSD\\_00803\]](#page-53-8)

[\[PRS\\_SOMEIPSD\\_00452\]](#page-58-1) [\[PRS\\_SOMEIPSD\\_00502\]](#page-70-0) [\[PRS\\_SOMEIPSD\\_00704\]](#page-56-5)

[\[PRS\\_SOMEIPSD\\_00350\]](#page-35-4) [\[PRS\\_SOMEIPSD\\_00351\]](#page-35-5)

[\[PRS\\_SOMEIPSD\\_00603\]](#page-41-5)

[\[PRS\\_SOMEIPSD\\_00502\]](#page-70-0)

[\[PRS\\_SOMEIPSD\\_00133\]](#page-44-2) [\[PRS\\_SOMEIPSD\\_00134\]](#page-64-1) [\[PRS\\_SOMEIPSD\\_00341\]](#page-24-0) [\[PRS\\_SOMEIPSD\\_00342\]](#page-24-1) [\[PRS\\_SOMEIPSD\\_00343\]](#page-24-2) [\[PRS\\_SOMEIPSD\\_00356\]](#page-36-2) [\[PRS\\_SOMEIPSD\\_00357\]](#page-37-1) [\[PRS\\_SOMEIPSD\\_00358\]](#page-37-2) [\[PRS\\_SOMEIPSD\\_00359\]](#page-37-3) [\[PRS\\_SOMEIPSD\\_00360\]](#page-38-1) [\[PRS\\_SOMEIPSD\\_00361\]](#page-38-2) [\[PRS\\_SOMEIPSD\\_00362\]](#page-38-3) [\[PRS\\_SOMEIPSD\\_00387\]](#page-42-0) [\[PRS\\_SOMEIPSD\\_00395\]](#page-44-4) [\[PRS\\_SOMEIPSD\\_00397\]](#page-44-3) [\[PRS\\_SOMEIPSD\\_00399\]](#page-44-5) [\[PRS\\_SOMEIPSD\\_00400\]](#page-45-0) [\[PRS\\_SOMEIPSD\\_00401\]](#page-45-1) [\[PRS\\_SOMEIPSD\\_00402\]](#page-45-2) [\[PRS\\_SOMEIPSD\\_00403\]](#page-45-3) [\[PRS\\_SOMEIPSD\\_00404\]](#page-45-4) [\[PRS\\_SOMEIPSD\\_00405\]](#page-45-5) [\[PRS\\_SOMEIPSD\\_00406\]](#page-45-6) [\[PRS\\_SOMEIPSD\\_00407\]](#page-45-7)

14 of 74

— AUTOSAR CONFIDENTIAL —

Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

AUTOSAR FO Release 1.4.0

[\[PRS\\_SOMEIPSD\\_00408\]](#page-45-8) [\[PRS\\_SOMEIPSD\\_00409\]](#page-45-9) [\[PRS\\_SOMEIPSD\\_00410\]](#page-45-10) [\[PRS\\_SOMEIPSD\\_00411\]](#page-45-11) [\[PRS\\_SOMEIPSD\\_00412\]](#page-46-1) [\[PRS\\_SOMEIPSD\\_00413\]](#page-46-2) [\[PRS\\_SOMEIPSD\\_00415\]](#page-46-3) [\[PRS\\_SOMEIPSD\\_00416\]](#page-46-4) [\[PRS\\_SOMEIPSD\\_00417\]](#page-46-5) [\[PRS\\_SOMEIPSD\\_00419\]](#page-46-6) [\[PRS\\_SOMEIPSD\\_00420\]](#page-47-6) [\[PRS\\_SOMEIPSD\\_00421\]](#page-47-7) [\[PRS\\_SOMEIPSD\\_00422\]](#page-47-8) [\[PRS\\_SOMEIPSD\\_00423\]](#page-47-9) [\[PRS\\_SOMEIPSD\\_00433\]](#page-48-4) [\[PRS\\_SOMEIPSD\\_00434\]](#page-48-5) [\[PRS\\_SOMEIPSD\\_00435\]](#page-49-0) [\[PRS\\_SOMEIPSD\\_00470\]](#page-64-0) [\[PRS\\_SOMEIPSD\\_00476\]](#page-38-6) [\[PRS\\_SOMEIPSD\\_00480\]](#page-39-0) [\[PRS\\_SOMEIPSD\\_00481\]](#page-39-1) [\[PRS\\_SOMEIPSD\\_00484\]](#page-39-2) [\[PRS\\_SOMEIPSD\\_00486\]](#page-39-3) [\[PRS\\_SOMEIPSD\\_00487\]](#page-39-4) [\[PRS\\_SOMEIPSD\\_00488\]](#page-39-5) [\[PRS\\_SOMEIPSD\\_00489\]](#page-39-6) [\[PRS\\_SOMEIPSD\\_00490\]](#page-39-7) [\[PRS\\_SOMEIPSD\\_00497\]](#page-68-4) [\[PRS\\_SOMEIPSD\\_00498\]](#page-69-0) [\[PRS\\_SOMEIPSD\\_00500\]](#page-69-1) [\[PRS\\_SOMEIPSD\\_00501\]](#page-69-2) [\[PRS\\_SOMEIPSD\\_00502\]](#page-70-0) [\[PRS\\_SOMEIPSD\\_00504\]](#page-70-2) [\[PRS\\_SOMEIPSD\\_00512\]](#page-71-2) [\[PRS\\_SOMEIPSD\\_00515\]](#page-65-2) [\[PRS\\_SOMEIPSD\\_00516\]](#page-65-3) [\[PRS\\_SOMEIPSD\\_00517\]](#page-65-4) [\[PRS\\_SOMEIPSD\\_00519\]](#page-66-0) [\[PRS\\_SOMEIPSD\\_00520\]](#page-66-1) [\[PRS\\_SOMEIPSD\\_00528\]](#page-36-0) [\[PRS\\_SOMEIPSD\\_00529\]](#page-36-3) [\[PRS\\_SOMEIPSD\\_00530\]](#page-36-4) [\[PRS\\_SOMEIPSD\\_00531\]](#page-66-2) [\[PRS\\_SOMEIPSD\\_00582\]](#page-46-7) [\[PRS\\_SOMEIPSD\\_00583\]](#page-37-0) [\[PRS\\_SOMEIPSD\\_00656\]](#page-68-5) [\[PRS\\_SOMEIPSD\\_00800\]](#page-44-6) [\[PRS\\_SOMEIPSD\\_00801\]](#page-38-4) [\[PRS\\_SOMEIPSD\\_00802\]](#page-38-5) [\[PRS\\_SOMEIPSD\\_00821\]](#page-71-3)

A uni-directional data transmission that is only invoked on changes or cyclically and is sent from the producer of data to the consumers. One event could even be both sent cyclically and spontaneously on change. This is completely in the responsibility of the sending application because the receiver has no means at

an event message the notifier of an field sends. The message of such a notifier cannot be distinguished from the event message; therefore, when refering to the message of an event, this shall

a logical combination of zero or more methods, zero or more events, and zero or more fields (empty service is allowed, e.g.

more than once in the vehicle and more than once on an ECU

Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

for announcing non-SOME/IP services in SOME/IP-SD)

<span id="page-14-0"></span>**3 Acronyms and Abbreviations**

**Abbreviation / Acronym: Description:**

Request/Response communica-

Event

Service

15 of 74

Notification Event

specification that are not included in the [\[1,](#page-73-1) AUTOSAR glossary].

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

Field a field does represent a status and thus has an valid value at all

Getter a Request/Response call that allows read access to a field. Setter a Request/Response call that allows write access to a field. Notifier sends out event message with a new value on change of the

Eventgroup a logical grouping of events and notification events of fields inside

Service Interface the formal specification of the service including its methods,

Service Instance software implementation of the service interface, which can exist

Server The ECU offering a service instance shall be called server in the context of this service instance. Client The ECU using the service instance of a server shall be called

Union or Variant a data structure that dynamically assumes different data types. Offering a service instance that one ECU implements an instance of a service and tells other

Finding a service instance to send a SOME/IP-SD message in order to find a needed ser-

— AUTOSAR CONFIDENTIAL —

a service in order to allow subscription

client in the context of this service instance.

ECUs using SOME/IP-SD that they may use it.

value of the field.

events, and fields

vice instance.

to send a SOME/IP-SD message to the ECU implementing the required service instance with the meaning that this service instance is needed by the other ECU. This may be also sent if the

to sent a SOME/IP-SD message to the ECU hosting this service instances with the meaning that the service instance is not longer

The configuration and required data of a service instance the local ECU offers, is called Server-Service-Instance-Entry at the

The configuration and required data of a service instance another ECU offers, is called Client-Service-Instance-Entry at the ECU

to require an eventgroup of a service instance using a SOME/IP-

service instance is not running; thus, was not offered yet.

ECU offering this service (Server).

using this service (Client) Publishing an eventgroup to offer an eventgroup of a service instance to other ECUs using a SOME/IP-SD message

**Table 3.1: Acronyms and Abbreviations**

— AUTOSAR CONFIDENTIAL —

Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

**Abbreviation / Acronym: Description:**

needed.

SD message

Requiring a service instance

Releasing a service instance

Server-Service-Instance-Entry

Client-Service-Instance-Entry

Subscribing an eventgroup

16 of 74

<span id="page-16-0"></span>**4 Protocol specification**

<span id="page-16-2"></span>**4.1.1 General**

SOME/IP-SD is used to

• Locate service instances.

<span id="page-16-3"></span>**4.1.1.1 Terms and Definitions**

interfaces. c*[\(RS\\_SOMEIPSD\\_00003\)](#page-6-2)*

<span id="page-16-4"></span>**4.1.2 SOME/IP-SD Message Format**

<span id="page-16-5"></span>**4.1.2.1 General Requirements**

<span id="page-16-7"></span>*[\(RS\\_SOMEIPSD\\_00010\)](#page-9-0)*

17 of 74

**[PRS\_SOMEIPSD\_00251]** d

<span id="page-16-9"></span>*[\(RS\\_SOMEIPSD\\_00003\)](#page-6-2)*

• Detect if service instances are running.

• Implement the Publish/Subscribe handling.

Inside the vehicular network service instance locations are commonly known; therefore, the state of the service instance is of primary concern. The location of the service

<span id="page-16-8"></span>**[PRS\_SOMEIPSD\_00238]** d A separate server service instance shall be used per interface if a service instance needs to be offered on multiple interfaces. c

**[PRS\_SOMEIPSD\_00239]** d A separate client service instance shall be used per interface if a service instance needs to be configured to be accessed using multiple different

<span id="page-16-6"></span>**[PRS\_SOMEIPSD\_00220]** d SOME/IP-SD messages shall be sent over UDP. c

— AUTOSAR CONFIDENTIAL —

Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

(i.e. IP-Address, transport protocol, and port number) are of secondary concern.

<span id="page-16-1"></span>**4.1 SOME/IP Service Discovery (SOME/IP-SD)**

SOME/IP-SD Header Format is shown in Figure [4.1](#page-17-9) c*[\(RS\\_SOMEIPSD\\_00001\)](#page-6-3)*

0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31 bit offset

Request ID (Client ID / Session ID) [32 bit]

Length of Entries Array [32 bit]

Entries Array

Length of Options Array [32 bit]

<span id="page-17-9"></span>Options Array

**Figure 4.1: SOME/IP-SD Header Format**

<span id="page-17-8"></span>**[PRS\_SOMEIPSD\_00250]** d Service Discovery Messages shall start with a SOME/IP

<span id="page-17-0"></span>**[PRS\_SOMEIPSD\_00151]** d Service Discovery messages shall use the Service-ID (16

<span id="page-17-1"></span>**[PRS\_SOMEIPSD\_00152]** d Service Discovery messages shall use the Method-ID (16

<span id="page-17-2"></span>**[PRS\_SOMEIPSD\_00153]** d Service Discovery messages shall use a uint32 length field as specified by SOME/IP. That means that the length is measured in bytes and starts with the first byte after the length field and ends with the last byte of the SOME/IP-

<span id="page-17-3"></span>**[PRS\_SOMEIPSD\_00154]** d Service Discovery messages shall have a Client-ID (16 Bits) set to 0x0000, since there exists only a single SOME/IP-SD instance. c

**[PRS\_SOMEIPSD\_00155]** d If a Client ID Prefix is configured, it shall also apply to

<span id="page-17-5"></span>**[PRS\_SOMEIPSD\_00156]** d Service Discovery messages shall have a Session-ID (16

<span id="page-17-6"></span>**[PRS\_SOMEIPSD\_00157]** d The Session-ID (SOME/IP header) shall be incremented

— AUTOSAR CONFIDENTIAL —

Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

SOME/IP-SD (See [PRS\_SOMEIP\_00532] in [\[2\]](#page-73-2)). c*[\(RS\\_SOMEIPSD\\_00001\)](#page-6-3)*

Bits) and handle it based on SOME/IP requirements. c*[\(RS\\_SOMEIPSD\\_00001\)](#page-6-3)*

<span id="page-17-7"></span>for every SOME/IP-SD message sent. c*[\(RS\\_SOMEIPSD\\_00001\)](#page-6-3)*

Length [32 bit]

Message ID (Service ID / Method ID) [32 bit] (= 0xFFFF 8100 )

> Message Type [8 bit] =0x02

Interface Version [8 bit] =0x01

Flags [8 bit] Reserved [24 bit]

header as depicted Figure [4.1:](#page-17-9) c*[\(RS\\_SOMEIPSD\\_00001\)](#page-6-3)*

Bits) of 0xFFFF. c*[\(RS\\_SOMEIPSD\\_00001\)](#page-6-3)*

Bits) of 0x8100. c*[\(RS\\_SOMEIPSD\\_00001\)](#page-6-3)*

SD message. c*[\(RS\\_SOMEIPSD\\_00001\)](#page-6-3)*

<span id="page-17-4"></span>*[\(RS\\_SOMEIPSD\\_00001\)](#page-6-3)*

18 of 74

Protocol Version [8 bit] =0x01

SOME/IP

SOME/IP SD

AUTOSAR FO Release 1.4.0

Return Code [8 bit] =0x00

Covered by Length

Covered by Length

Covered by Length

**[PRS\_SOMEIPSD\_00158]** d The Session-ID (SOME/IP header) shall start with 1 and

<span id="page-18-0"></span>**[PRS\_SOMEIPSD\_00159]** d The Session-ID (SOME/IP header) shall not be set to 0.

<span id="page-18-1"></span>**[PRS\_SOMEIPSD\_00160]** d SOME/IP-SD Session ID handling is done per "communication relation", i.e. broadcast as well as unicast per peer (see

**[PRS\_SOMEIPSD\_00161]** d Service Discovery messages shall have a Protocol-

<span id="page-18-3"></span>**[PRS\_SOMEIPSD\_00162]** d Service Discovery messages shall have a Interface-

<span id="page-18-4"></span>**[PRS\_SOMEIPSD\_00163]** d Service Discovery messages shall have a Message Type

<span id="page-18-5"></span>**[PRS\_SOMEIPSD\_00164]** d Service Discovery messages shall have a Return Code

— AUTOSAR CONFIDENTIAL —

Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

be 1 even after wrapping. c*[\(RS\\_SOMEIPSD\\_00001\)](#page-6-3)*

<span id="page-18-2"></span>[\[PRS\\_SOMEIPSD\\_00255\]](#page-20-3)). c*[\(RS\\_SOMEIPSD\\_00001\)](#page-6-3)*

Version (8 Bits) of 0x01. c*[\(RS\\_SOMEIPSD\\_00001\)](#page-6-3)*

Version (8 Bits) of 0x01. c*[\(RS\\_SOMEIPSD\\_00001\)](#page-6-3)*

(8 bits) of 0x00 (E\_OK). c*[\(RS\\_SOMEIPSD\\_00001\)](#page-6-3)*

(8 bits) of 0x02 (Notification). c*[\(RS\\_SOMEIPSD\\_00001\)](#page-6-3)*

c*[\(RS\\_SOMEIPSD\\_00001\)](#page-6-3)*

19 of 74

An example of SOME/IP-SD is as shown below

<span id="page-19-3"></span>**Figure 4.2: SOME/IP-SD Example PDU**

<span id="page-19-1"></span>**[PRS\_SOMEIPSD\_00252]** d SOME/IP-SD shall be transported using SOME/IP as de-

<span id="page-19-2"></span>**[PRS\_SOMEIPSD\_00253]** d The SOME/IP-SD Header shall start with an 8 Bit field called Flags. see a representation of Flags in Figure [4.3](#page-20-4) c*[\(RS\\_SOMEIPSD\\_00006\)](#page-7-0)*

— AUTOSAR CONFIDENTIAL —

Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

<span id="page-19-0"></span>**4.1.2.2 SOME/IP-SD Header**

20 of 74

picted in Figure [4.2.](#page-19-3) c*[\(RS\\_SOMEIPSD\\_00001\)](#page-6-3)*

<span id="page-20-4"></span>**Figure 4.3: Flags in SOME/IP-SD**

<span id="page-20-2"></span>**[PRS\_SOMEIPSD\_00254]** d The first flag of the SOME/IP-SD Flags field (highest order

<span id="page-20-3"></span>**[PRS\_SOMEIPSD\_00255]** d The Reboot Flag of the SOME/IP-SD Header shall be set to one for all messages after reboot until the Session-ID in the SOME/IP-Header wraps around and thus starts with 1 again. After this wrap around the Reboot Flag is set to 0.

**[PRS\_SOMEIPSD\_00256]** d The information for the reboot flag and the Session ID shall be kept for multicast and unicast separately. c*[\(RS\\_SOMEIPSD\\_00002,](#page-6-4)*

**[PRS\_SOMEIPSD\_00631]** d The information for the reboot flag and the Session ID shall be kept for every sender-receiver relation (i.e. source address and destination

— AUTOSAR CONFIDENTIAL —

Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

bit) shall be called Reboot Flag. See Figure [4.3](#page-20-4) c*[\(RS\\_SOMEIPSD\\_00006\)](#page-7-0)*

address) separately. c*[\(RS\\_SOMEIPSD\\_00002,](#page-6-4) [RS\\_SOMEIPSD\\_00003\)](#page-6-2)*

This means there shall be separate counters for sending and receiving.

• There shall be a separate counter for each peer for unicast.

• There shall be a counter for each peer for multicast.

• There shall be a counter for multicast.

<span id="page-20-0"></span>c*[\(RS\\_SOMEIPSD\\_00006\)](#page-7-0)*

<span id="page-20-1"></span>*[RS\\_SOMEIPSD\\_00003\)](#page-6-2)*

**Note:**

Sending

Receiving

21 of 74

• There shall be a counter for each peer for unicast.

if old.reboot==0 and new.reboot==1 then Reboot detected

unicast is supported. c*[\(RS\\_SOMEIPSD\\_00002\)](#page-6-4)*

compatibility reasons. Its use besides this is very limited.

value received before):

c*[\(RS\\_SOMEIPSD\\_00006\)](#page-7-0)*

<span id="page-21-3"></span>inside of Eventgroup Entries.

low. c*[\(RS\\_SOMEIPSD\\_00006\)](#page-7-0)*

<span id="page-21-9"></span>arrive. c*[\(RS\\_SOMEIPSD\\_00006\)](#page-7-0)*

detected

**Note:**

**Note:**

Note:

22 of 74

<span id="page-21-5"></span>**[PRS\_SOMEIPSD\_00258]** d The detection of a reboot shall be done as follows (with new the values of the current packet from the communication partner and old the last

if old.reboot==1 and new.reboot==1 and old.session\_id>=new.session\_id then Reboot

<span id="page-21-0"></span>**[PRS\_SOMEIPSD\_00259]** d The second flag of the SOME/IP-SD Flags (second highest order bit) shall be called Unicast Flag. See Figure [4.3](#page-20-4) c*[\(RS\\_SOMEIPSD\\_00002\)](#page-6-4)*

<span id="page-21-1"></span>**[PRS\_SOMEIPSD\_00540]** d The Unicast Flag of the SOME/IP-SD Header shall be set to Unicast (that means 1) for all SD Messages since this means that receiving using

The Unicast Flag is left over from historical SOME/IP versions and is only kept for

<span id="page-21-2"></span>**[PRS\_SOMEIPSD\_00700]** d The third flag of the SOME/IP-SD Flags (third highest order bit) shall be called Explicit Initial Data Control Flag and shall mean that the ECU

This means that the ECU understands and honors the Initial Data Requested Flag

**[PRS\_SOMEIPSD\_00701]** d The Explicit Initial Data Control Flag shall always be set

This flag allows compatibility to older SOME/IP-SD implementations (e.g. AUTOSAR 4.2), which do not support this feature and have set this flag to 0. New versions shall

**[PRS\_SOMEIPSD\_00702]** d Undefined bits within the Flag field shall be set to '0' when

<span id="page-21-6"></span>**[PRS\_SOMEIPSD\_00261]** d After the Flags the SOME/IP-SD Header shall have a field

<span id="page-21-7"></span>**[PRS\_SOMEIPSD\_00262]** d After the SOME/IP-SD Header the Entries Array shall fol-

<span id="page-21-8"></span>**[PRS\_SOMEIPSD\_00263]** d The entries shall be processed exactly in the order they

— AUTOSAR CONFIDENTIAL —

Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

supports explicit initial data control. See Figure [4.3](#page-20-4) c*[\(RS\\_SOMEIPSD\\_00002\)](#page-6-4)*

to 1, meaning the ECU supports this feature. c*[\(RS\\_SOMEIPSD\\_00002\)](#page-6-4)*

<span id="page-21-4"></span>all support the feature, so they have to set this flag always to 1.

sending and ignored on receiving. c*[\(RS\\_SOMEIPSD\\_00002\)](#page-6-4)*

of 24 bits called Reserved. c*[\(RS\\_SOMEIPSD\\_00006\)](#page-7-0)*

The following is not enough since we do not have reliable communication: if new.reboot==1 and old.session\_id>=new.session\_id then Reboot detected

**[PRS\_SOMEIPSD\_00264]** d After the Entries Array in the SOME/IP-SD Header an

<span id="page-22-1"></span>**[PRS\_SOMEIPSD\_00265]** d The Entries Array and the Options Array of the SOME/IP-SD message shall start with a length field as uint32 that counts the number of bytes of

<span id="page-22-2"></span>**[PRS\_SOMEIPSD\_00266]** d The service discovery shall support multiple entries that

The entries are used to synchronize the state of services instances and the Publish/-

<span id="page-22-3"></span>**[PRS\_SOMEIPSD\_00267]** d Two types of entries exist: A Service Entry Type for Ser-

<span id="page-22-4"></span>**[PRS\_SOMEIPSD\_00268]** d A Service Entry Type shall be 16 Bytes of size and include

• Index First Option Run [uint8]: Index of this runs first option in the option array.

• Index Second Option Run [uint8]: Index of this runs second option in the option

• Number of Options 1 [uint4]: Describes the number of options the first option run

• Number of Options 2 [uint4]: Describes the number of options the second option

• Service-ID [uint16]: Describes the Service ID of the Service or Service-Instance

• Instance ID [uint16]: Describes the Service Instance ID of the Service Instance this entry is concerned with or is set to 0xFFFF if all service instances of a service

• Major Version [uint8]: Encodes the major version of the service (instance).

— AUTOSAR CONFIDENTIAL —

Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

• TTL [uint24]: Describes the lifetime of the entry in seconds.

• Minor Version [uint32]: Encodes the minor version of the service.

vices and an Eventgroup Entry Type for Eventgroups. c*[\(RS\\_SOMEIPSD\\_00006\)](#page-7-0)*

• Type Field [uint8]: encodes FindService (0x00) and OfferService (0x01).

the following data; i.e. the entries or the options. c*[\(RS\\_SOMEIPSD\\_00006\)](#page-7-0)*

are combined in one service discovery message. c*[\(RS\\_SOMEIPSD\\_00006\)](#page-7-0)*

Option Array shall follow. c*[\(RS\\_SOMEIPSD\\_00006\)](#page-7-0)*

the following fields in this order as shown in Figure [4.1:](#page-17-9)

<span id="page-22-0"></span>**4.1.2.3 Entry Format**

Subscribe handling.

array.

uses.

run uses.

are meant.

c*[\(RS\\_SOMEIPSD\\_00006\)](#page-7-0)*

23 of 74

<span id="page-22-5"></span>**[PRS\_SOMEIPSD\_00269]** d

this entry is concerned with.

**Note:**

SOME/IP-SD Service Entry Type is shown in Figure [4.4](#page-23-2) c*[\(RS\\_SOMEIPSD\\_00006\)](#page-7-0)*

0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31 bit offset

**Figure 4.4: SOME/IP-SD Service Entry Type**

<span id="page-23-0"></span>**[PRS\_SOMEIPSD\_00270]** d An Eventgroup Entry shall be 16 Bytes of size and include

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

— AUTOSAR CONFIDENTIAL —

Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

• TTL [uint24]: Descibes the lifetime of the entry in seconds.

[\[PRS\\_SOMEIPSD\\_00391\]](#page-42-2) and [\[PRS\\_SOMEIPSD\\_00394\]](#page-43-2)).

• Eventgroup ID [uint16]: Transports the ID of an Eventgroup.

sent by Server (see [\[PRS\\_SOMEIPSD\\_00703\]](#page-56-4)).

• Type Field [uint8]: encodes Subscribe (0x06), and SubscribeAck (0x07).

Service ID Instance ID

<span id="page-23-2"></span>Minor Version

Major Version TTL

the following fields in this order as shown in Figure [4.5:](#page-24-3)

Index 1st options Index 2nd options # of opt 1 # of opt 2

Type

array.

uses.

run uses.

are meant.

eventgroup is part of.

<span id="page-23-1"></span>c*[\(RS\\_SOMEIPSD\\_00006\)](#page-7-0)*

24 of 74

this entry is concerned with.

• Reserved [uint8]: Shall be set to 0x00.

same subscriber. Set to 0x0 if not used.

SOME/IP-SD Eventgroup Entry Type is shown in Figure [4.5](#page-24-3) c*[\(RS\\_SOMEIPSD\\_00006\)](#page-7-0)*

<span id="page-24-3"></span>**Figure 4.5: SOME/IP-SD Eventgroup Entry Type**

• Index First Option Run: Index into array of options for first option run. Index 0

• Index Second Option Run: Index into array of options for second option run. Index

• Number of Options 1: Length of first option run. Length 0 means no option in

• Number of Options 2: Length of second option run. Length 0 means no option in

Rationale for the support of two option runs: Two different types of options are expected: options common between multiple SOME/IP-SD entries and options different for each SOME/IP-SD entry. Supporting to different options runs is the most efficient way to support these two types of options, while keeping the wire format highly efficient.

<span id="page-24-0"></span>**[PRS\_SOMEIPSD\_00341]** d Each option run shall reference the first option and the

<span id="page-24-1"></span>**[PRS\_SOMEIPSD\_00342]** d If the number of options is set to zero, the option run is

**[PRS\_SOMEIPSD\_00343]** d For empty runs the Index (i.e. Index First Option Run and/or Index Second Option Run) shall be set to zero. c*[\(RS\\_SOMEIPSD\\_00025\)](#page-12-0)*

— AUTOSAR CONFIDENTIAL —

Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

Using the following fields of the entries, options are referenced by the entries:

Two different option runs exist: First Option Run and Second Option Run.

number of options for this run. c*[\(RS\\_SOMEIPSD\\_00025\)](#page-12-0)*

<span id="page-24-2"></span>considered empty. c*[\(RS\\_SOMEIPSD\\_00025\)](#page-12-0)*

**[PRS\_SOMEIPSD\_00271]** d

**4.1.2.3.1 Referencing Options from Entries**

means first of SOME/IP-SD packet.

0 means first of SOME/IP-SD packet.

option run.

option run.

25 of 74

Options are used to transport additional information to the entries. This includes for instance the information how a service instance is reachable (IP-Address, Transport

<span id="page-25-1"></span>**[PRS\_SOMEIPSD\_00273]** d In order to identify the option type every option shall start

<span id="page-25-2"></span>**[PRS\_SOMEIPSD\_00274]** d The length field shall cover all bytes of the option except

If another option follows an option with variable length, the 2nd option may be mis-

The configuration option is used to transport arbitrary configuration strings. This allows

<span id="page-25-3"></span>**[PRS\_SOMEIPSD\_00276]** d The format of the Configuration Option shall be as follows:

<span id="page-25-4"></span>**[PRS\_SOMEIPSD\_00277]** d The Configuration Option shall specify a set of namevalue-pairs based on the DNS TXT and DNS-SD format. c*[\(RS\\_SOMEIPSD\\_00006,](#page-7-0)*

**[PRS\_SOMEIPSD\_00278]** d The format of the configuration string shall start with a single byte length field that describes the number of bytes following this length field. After the length field a character sequence with the specified length shall follow. c

<span id="page-25-6"></span>**[PRS\_SOMEIPSD\_00279]** d After each character sequence another length field and a following character sequence are expected until a length field shall be set to 0x00. c

— AUTOSAR CONFIDENTIAL —

Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

• Length [uint16]: Shall be set to the total number of bytes occupied by the config-

to encode additional information like the name of a service or its configuration.

uration option, excluding the 16 bit length field and the 8 bit type flag.

• ConfigurationString [dyn length]: Shall carry the configuration string.

• Length [uint16]: Specifies the length of the option in Bytes.

• Type [uint8]: Specifying the type of the option.

the length field and type field. c*[\(RS\\_SOMEIPSD\\_00006\)](#page-7-0)*

aligned depending on the length of the 1st option.

<span id="page-25-0"></span>**4.1.2.4 Options Format**

Protocol, Port Number).

c*[\(RS\\_SOMEIPSD\\_00006\)](#page-7-0)*

**4.1.2.4.1 Configuration Option**

• Type [uint8]: Shall be set to 0x01.

c*[\(RS\\_SOMEIPSD\\_00006\)](#page-7-0)*

<span id="page-25-5"></span>*[RS\\_SOMEIPSD\\_00009\)](#page-8-0)*

*[\(RS\\_SOMEIPSD\\_00006\)](#page-7-0)*

<span id="page-25-7"></span>*[\(RS\\_SOMEIPSD\\_00006\)](#page-7-0)*

26 of 74

• Reserved [uint8]: Shall be set to 0x00.

with:

**[PRS\_SOMEIPSD\_00280]** d After a length field is set to 0x00 no characters shall fol-

<span id="page-26-0"></span>**[PRS\_SOMEIPSD\_00281]** d A character sequence shall encode a key and an option-

<span id="page-26-1"></span>**[PRS\_SOMEIPSD\_00282]** d The character sequences shall contain an equal charac-

<span id="page-26-2"></span>**[PRS\_SOMEIPSD\_00283]** d The key shall not include an equal character and shall be at least one non-whitespace character. The characters of "Key" shall be printable

<span id="page-26-3"></span>**[PRS\_SOMEIPSD\_00284]** d The "=" shall not be the first character of the sequence. c

<span id="page-26-4"></span>**[PRS\_SOMEIPSD\_00285]** d For a character sequence without an '=' that key shall be

<span id="page-26-5"></span>**[PRS\_SOMEIPSD\_00286]** d For a character sequence ending on an '=' that key shall

<span id="page-26-6"></span>**[PRS\_SOMEIPSD\_00287]** d Multiple entries with the same key in a single Configura-

<span id="page-26-7"></span>**[PRS\_SOMEIPSD\_00289]** d Format of the Configuration Option shall be as shown in

0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31 bit offset

**Figure 4.6: SOME/IP-SD Configuration Option**

0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31 bit offset Length (=0x0010 ) Reserved (=0x00)

**Figure 4.7: SOME/IP-SD Configuration Option Example**

— AUTOSAR CONFIDENTIAL —

[5] a b c = x [7] d e f = 1

<span id="page-26-8"></span>Zero-terminated Configuration String ([len]id=value[len]id=value[0])

Type (=0x01)

Type (=0x01)

Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

Length Reserved (=0x00)

US-ASCII values (0x20-0x7E), excluding '=' (0x3D). c*[\(RS\\_SOMEIPSD\\_00006\)](#page-7-0)*

ter ("=", 0x3D) to devide key and value. c*[\(RS\\_SOMEIPSD\\_00006\)](#page-7-0)*

be interpreted as present with empty value. c*[\(RS\\_SOMEIPSD\\_00006\)](#page-7-0)*

low. c*[\(RS\\_SOMEIPSD\\_00006\)](#page-7-0)*

*[\(RS\\_SOMEIPSD\\_00006\)](#page-7-0)*

ally a value. c*[\(RS\\_SOMEIPSD\\_00006\)](#page-7-0)*

interpreted as present. c*[\(RS\\_SOMEIPSD\\_00006\)](#page-7-0)*

Figure [4.6](#page-26-8) c*[\(RS\\_SOMEIPSD\\_00006\)](#page-7-0)*

Example for SOME/IP-SD Configuration Option

27 of 74

2 3 [0]

tion Option shall be supported. c*[\(RS\\_SOMEIPSD\\_00006\)](#page-7-0)*

AUTOSAR FO Release 1.4.0

Covered by Length

Covered by Length

(incl. Reserved)

The Load Balancing option is used to prioritize different instances of a service, so that a client chooses the service instance based on these settings. This option will be

**[PRS\_SOMEIPSD\_00542]** d The Load Balancing Option shall carry a Priority and Weight like the DNS-SRV records, which shall be used for load balancing different

**[PRS\_SOMEIPSD\_00711]** d When looking for all service instances of a service (Service Instance set to 0xFFFF), the client shall choose the service instance with highest

<span id="page-27-4"></span>**[PRS\_SOMEIPSD\_00712]** d When having more than one service instance with highest priority (lowest value in Priority field) the service instance shall be chosen randomly

<span id="page-27-5"></span>**[PRS\_SOMEIPSD\_00713]** d In case if there is no Load Balancing Option avilable and several Service instance are offered, then the application logic shall perform the selection of the Service instance based on use-case specific criteria. c

**[PRS\_SOMEIPSD\_00544]** d The Format of the Load Balancing Option shall be as

• Priority [uint16]: Carries the Priority of this instance. Lower value means higher

• Weight [uint16]: Carries the Weight of this instance. Large value means higher

<span id="page-27-2"></span>**[PRS\_SOMEIPSD\_00584]** d The format of the Load Balancing Option shall follow this figure: Figure [4.8](#page-27-6) c*[\(RS\\_SOMEIPSD\\_00011\)](#page-9-1)*

<span id="page-27-6"></span>**Figure 4.8: SOME/IP-SD Load Balancing Option**

— AUTOSAR CONFIDENTIAL —

Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

based on the weights of the service instances. c*[\(RS\\_SOMEIPSD\\_00011\)](#page-9-1)*

**4.1.2.4.2 Load Balancing Option**

<span id="page-27-0"></span>attached to Offer Service entries.

priority. c*[\(RS\\_SOMEIPSD\\_00011\)](#page-9-1)*

<span id="page-27-1"></span>*[\(RS\\_SOMEIPSD\\_00011\)](#page-9-1)*

priority.

follows:

28 of 74

<span id="page-27-3"></span>service instances. c*[\(RS\\_SOMEIPSD\\_00011\)](#page-9-1)*

• Length [uint16]: Shall be set to 0x0005.

• Reserved [uint8]: Shall be set to 0x00.

• Type [uint8]: Shall be set to 0x02.

probability to be chosen.

c*[\(RS\\_SOMEIPSD\\_00011\)](#page-9-1)*

The IPv4 Endpoint Option is used by a SOME/IP-SD instance to signal the relevant endpoint(s). Endpoints include the local IP address, the transport layer protocol (e.g. UDP or TCP), and the port number of the sender. These ports are used for the events

**[PRS\_SOMEIPSD\_00305]** d The IPv4 Endpoint Option shall use the Type 0x04. c

**[PRS\_SOMEIPSD\_00306]** d The IPv4 Endpoint Option shall specify the IPv4-Address, the transport layer protocol (ISO/OSI layer 4) used, and its Port Number. c

**[PRS\_SOMEIPSD\_00307]** d The Format of the IPv4 Endpoint Option shall be as fol-

• IPv4-Address [uint32]: Shall transport the unicast IP-Address as four Bytes.

• Transport Protocol (L4-Proto) [uint8]: Shall be set to the transport layer protocol (ISO/OSI layer 4) based on the IANA/IETF types (0x06: TCP, 0x11: UDP).

• Transport Protocol Port Number (L4-Port) [uint16]: Shall be set to the port of the

SOME/IP-SD IPv4 Endpoint Option shall be as shown in Figure [4.9](#page-28-6) c

0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31 bit offset Length (=0x0009 ) Reserved (=0x00)

**Figure 4.9: SOME/IP-SD IPv4 Endpoint Option**

<span id="page-28-4"></span>**[PRS\_SOMEIPSD\_00310]** d The server shall use the IPv4 Endpoint Option with Offer Service entries to signal the endpoints it serves the service on. That is upto one UDP endpoint and upto one TCP endpoint. c*[\(RS\\_SOMEIPSD\\_00006,](#page-7-0)*

— AUTOSAR CONFIDENTIAL —

Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

<span id="page-28-6"></span>IPv4-Address [32bit]

Reserved (=0x00) L4-Proto (TCP/UDP/) Port Number

Type (=0x04)

<span id="page-28-7"></span>**4.1.2.4.3 IPv4 Endpoint Option**

<span id="page-28-0"></span>and notification events as well.

lows:

<span id="page-28-1"></span>*[\(RS\\_SOMEIPSD\\_00006,](#page-7-0) [RS\\_SOMEIPSD\\_00010\)](#page-9-0)*

<span id="page-28-2"></span>*[\(RS\\_SOMEIPSD\\_00006,](#page-7-0) [RS\\_SOMEIPSD\\_00010\)](#page-9-0)*

• Length [uint16]: Shall be set to 0x0009.

• Reserved [uint8]: Shall be set to 0x00.

• Reserved [uint8]: Shall be set to 0x00.

c*[\(RS\\_SOMEIPSD\\_00006,](#page-7-0) [RS\\_SOMEIPSD\\_00010\)](#page-9-0)*

*[\(RS\\_SOMEIPSD\\_00006,](#page-7-0) [RS\\_SOMEIPSD\\_00010\)](#page-9-0)*

layer 4 protocol.

<span id="page-28-3"></span>**[PRS\_SOMEIPSD\_00308]** d

<span id="page-28-5"></span>*[RS\\_SOMEIPSD\\_00010\)](#page-9-0)*

29 of 74

• Type [uint8]: Shall be set to 0x04.

AUTOSAR FO Release 1.4.0

Covered by Length

**[PRS\_SOMEIPSD\_00380]** d The endpoints the server referenced with an Offer Service entry shall also be used as source of events. That is source IP address and source port numbers for the transport protocols in the endpoint option. The client shall use the IPv4 Endpoint Options with Subscribe Eventgroup entries to signal its IP address and its UDP and/or TCP port numbers, on which it is ready to receive the events.

<span id="page-29-3"></span>**[PRS\_SOMEIPSD\_00807]** d The client shall use the IPv4 Endpoint Option with Subscribe Eventgroup entries to signal the IP address and the UDP and/or TCP port numbers, on which it is ready to receive the events. c*[\(RS\\_SOMEIPSD\\_00006,](#page-7-0)*

The IPv6 Endpoint Option is used by a SOME/IP-SD instance to signal the relevant endpoint(s). Endpoints include the local IP address, the transport layer protocol (e.g. UDP or TCP), and the port number of the sender. These ports are used for the events

**[PRS\_SOMEIPSD\_00314]** d The IPv6 Endpoint Option shall use the Type 0x06. c

**[PRS\_SOMEIPSD\_00315]** d The Format of the IPv6 Endpoint Option shall be as fol-

• IPv6-Address [uint128]: Shall transport the unicast IP-Address as 16 Bytes.

• Transport Protocol (L4-Proto) [uint8]: Shall be set to the transport layer protocol (ISO/OSI layer 4) based on the IANA/IETF types (0x06: TCP, 0x11: UDP).

• Transport Protocol Port Number (L4-Port) [uint16]: Shall be set to the transport

SOME/IP-SD IPv6 Endpoint Option shall be as shown in Figure [4.10](#page-30-7) c

— AUTOSAR CONFIDENTIAL —

Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

c*[\(RS\\_SOMEIPSD\\_00006,](#page-7-0) [RS\\_SOMEIPSD\\_00010\)](#page-9-0)*

<span id="page-29-1"></span>*[\(RS\\_SOMEIPSD\\_00006,](#page-7-0) [RS\\_SOMEIPSD\\_00010\)](#page-9-0)*

• Length [uint16]: Shall be set to 0x0015.

• Reserved [uint8]: Shall be set to 0x00.

• Reserved [uint8]: Shall be set to 0x00.

c*[\(RS\\_SOMEIPSD\\_00006,](#page-7-0) [RS\\_SOMEIPSD\\_00010\)](#page-9-0)*

*[\(RS\\_SOMEIPSD\\_00006,](#page-7-0) [RS\\_SOMEIPSD\\_00010\)](#page-9-0)*

layer port(e.g. 30490).

<span id="page-29-2"></span>**[PRS\_SOMEIPSD\_00317]** d

• Type [uint8]: Shall be set to 0x06.

*[RS\\_SOMEIPSD\\_00010\)](#page-9-0)*

**4.1.2.4.4 IPv6 Endpoint Option**

<span id="page-29-0"></span>and notification events as well.

lows:

30 of 74

Type (=0x06)

0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31 bit offset Length (=0x0015 ) Reserved (=0x00)

<span id="page-30-7"></span>**Figure 4.10: SOME/IP-SD IPv6 Endpoint Option**

<span id="page-30-4"></span>**[PRS\_SOMEIPSD\_00319]** d The server shall use the IPv6 Endpoint Option with Offer Service entries to signal the endpoints the services is available on. That is upto one UDP endpoint and upto one TCP endpoint. c*[\(RS\\_SOMEIPSD\\_00006,](#page-7-0)*

**[PRS\_SOMEIPSD\_00320]** d The endpoints the server referenced with an Offer Service entry shall also be used as source of events. That is source IP address and source port numbers for the transport protocols in the endpoint option. c

**[PRS\_SOMEIPSD\_00321]** d The client shall use the IPv6 Endpoint Option with Subscribe Eventgroup entries to signal the IP address and the UDP and/or TCP port numbers, on which it is ready to receive the events. c*[\(RS\\_SOMEIPSD\\_00006,](#page-7-0)*

The IPv4 Multicast Option is used by the server to announce the IPv4 multicast address, the transport layer protocol (ISO/OSI layer 4), and the port number the multicast events and multicast notification events are sent to. As transport layer protocol currently

<span id="page-30-0"></span>**[PRS\_SOMEIPSD\_00323]** d The IPv4 Multicast Option shall be referenced by Sub-

<span id="page-30-1"></span>**[PRS\_SOMEIPSD\_00324]** d The IPv4 Multicast Option shall use the Type 0x14. c

**[PRS\_SOMEIPSD\_00325]** d The IPv4 Multicast Option shall specify the IPv4-Address, the transport layer protocol (ISO/OSI layer 4) used, and its Port Number. c

**[PRS\_SOMEIPSD\_00326]** d The Format of the IPv4 Endpoint Option shall be as fol-

— AUTOSAR CONFIDENTIAL —

Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

IPv6-Address [128bit]

Reserved (=0x00) L4-Proto (TCP/UDP+) Port Number

<span id="page-30-6"></span>*[\(RS\\_SOMEIPSD\\_00006,](#page-7-0) [RS\\_SOMEIPSD\\_00010\)](#page-9-0)*

scribe Eventgroup Ack entries. c*[\(RS\\_SOMEIPSD\\_00003\)](#page-6-2)*

• Length [uint16]: Shall be set to 0x0009.

<span id="page-30-5"></span>*[RS\\_SOMEIPSD\\_00010\)](#page-9-0)*

*[RS\\_SOMEIPSD\\_00010\)](#page-9-0)*

only UDP is supported.

<span id="page-30-2"></span>*[\(RS\\_SOMEIPSD\\_00003\)](#page-6-2)*

<span id="page-30-3"></span>*[\(RS\\_SOMEIPSD\\_00003\)](#page-6-2)*

lows:

31 of 74

**4.1.2.4.5 IPv4 Multicast Option**

AUTOSAR FO Release 1.4.0

Covered by Length

• Type [uint8]: Shall be set to 0x14.

• Reserved [uint8]: Shall be set to 0x00.

• Reserved [uint8]: Shall be set to 0x00.

layer 4 protocol.

c*[\(RS\\_SOMEIPSD\\_00003\)](#page-6-2)*

*[\(RS\\_SOMEIPSD\\_00003\)](#page-6-2)*

<span id="page-31-0"></span>**[PRS\_SOMEIPSD\_00327]** d

**4.1.2.4.6 IPv6 Multicast Option**

<span id="page-31-2"></span>rently only UDP is supported.

<span id="page-31-3"></span>*[\(RS\\_SOMEIPSD\\_00003\)](#page-6-2)*

<span id="page-31-4"></span>*[\(RS\\_SOMEIPSD\\_00003\)](#page-6-2)*

• Length [uint16]: Shall be set to 0x0015.

lows:

32 of 74

• IPv4-Address [uint32]: Shall transport the multicast IP-Address as four Bytes.

• Transport Protocol (L4-Proto) [uint8]: Shall be set to the transport layer protocol

• Transport Protocol Port Number (L4-Port) [uint16]: Shall be set to the port of the

SOME/IP-SD IPv4 Multicast Option shall be as shown in Figure [4.11](#page-31-5) c

0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31 bit offset Length (=0x0009) Reserved (=0x00)

**Figure 4.11: SOME/IP-SD IPv4 Multicast Option**

<span id="page-31-1"></span>**[PRS\_SOMEIPSD\_00329]** d The server shall reference the IPv4 Multicast Option, which encodes the IPv4 Multicast Address and Port Number the server will send mul-

The IPv6 Multicast Option is used by the server to announce the IPv6 multicast address, the layer 4 protocol, and the port number the multicast events and multicast notifications events are sent to. For the transport layer protocol (ISO/OSI layer 4) cur-

**[PRS\_SOMEIPSD\_00331]** d The IPv6 Multicast Option shall use the Type 0x16. c

**[PRS\_SOMEIPSD\_00332]** d The IPv6 Multicast Option shall specify the IPv6-Address, the transport layer protocol (ISO/OSI layer 4) used, and its Port Number. c

**[PRS\_SOMEIPSD\_00333]** d The Format of the IPv6 Multicast Option shall be as fol-

— AUTOSAR CONFIDENTIAL —

Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

<span id="page-31-5"></span>IPv4-Address [32bit]

Reserved (=0x00) L4-Proto (UDP//) Port Number

ticast events and notification events to. c*[\(RS\\_SOMEIPSD\\_00003\)](#page-6-2)*

Type (=0x14)

(ISO/OSI layer 4) based on the IANA/IETF types (0x11: UDP).

AUTOSAR FO Release 1.4.0

Covered by Length

• Type [uint8]: Shall be set to 0x16.

• Reserved [uint8]: Shall be set to 0x00.

• Reserved [uint8]: Shall be set to 0x00.

layer 4 protocol.

c*[\(RS\\_SOMEIPSD\\_00003\)](#page-6-2)*

<span id="page-32-0"></span>*[\(RS\\_SOMEIPSD\\_00003\)](#page-6-2)*

*[\(RS\\_SOMEIPSD\\_00003\)](#page-6-2)*

**[PRS\_SOMEIPSD\_00334]** d

• IPv6-Address [uint128]: Shall transport the multicast IP-Address as 16 Bytes.

• Transport Protocol (L4-Proto) [uint8]: Shall be set to the transport layer protocol

• Transport Protocol Port Number (L4-Port) [uint16]: Shall be set to the port of the

<span id="page-32-2"></span>**[PRS\_SOMEIPSD\_00545]** d The IPv6 Multicast Option and not the IPv6 Endpoint Option shall be referenced by Subscribe Eventgroup Ack messages. c

SOME/IP-SD IPv6 Multicast Option shall be as shown in Figure [4.12](#page-32-3) c

0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31 bit offset Length (=0x0015) Reserved (=0x00)

**Figure 4.12: SOME/IP-SD IPv6 Multicast Option**

<span id="page-32-1"></span>**[PRS\_SOMEIPSD\_00336]** d The server shall reference the IPv6 Multicast Option, which encodes the IPv6 Multicast Address and Port Number the server will send mul-

The IPv4 SD Endpoint Option is used to transport the endpoint (i.e. IP-Address and Port) of the senders SD implementation. This is used to identify the SOME/IP-SD Instance even in cases in which the IP-Address and/or Port Number cannot be used.

This is used to identify the SOME/IP-SD Instance even in cases in which the IP-

— AUTOSAR CONFIDENTIAL —

Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

<span id="page-32-3"></span>IPv6-Address [128bit]

Reserved (=0x00) L4-Proto (UDP/+) Port Number

ticast events and notification events to. c*[\(RS\\_SOMEIPSD\\_00003\)](#page-6-2)*

**4.1.2.4.7 IPv4 SD Endpoint Option**

**Note:**

33 of 74

Type (=0x16)

(ISO/OSI layer 4) based on the IANA/IETF types (0x11: UDP).

AUTOSAR FO Release 1.4.0

Covered by Length

Address and/or Port Number cannot be used. A use case would be a proxy service

SOME/IP-SD IPv4 SD Endpoint Option is shown in Figure [4.13](#page-33-8)

<span id="page-33-8"></span>**Figure 4.13: SOME/IP-SD IPv4 SD Endpoint Option**

<span id="page-33-0"></span>**[PRS\_SOMEIPSD\_00547]** d The IPv4 SD Endpoint Option shall be included in any SD

**[PRS\_SOMEIPSD\_00650]** d The IPv4 SD Endpoint Option shall only be included if the SOME/IP-SD message is transported over IPv4. c*[\(RS\\_SOMEIPSD\\_00006,](#page-7-0)*

**[PRS\_SOMEIPSD\_00651]** d The IPv4 SD Endpoint Option shall be the first option in

<span id="page-33-1"></span>**[PRS\_SOMEIPSD\_00548]** d The IPv4 SD Endpoint Option shall be not referenced by

**[PRS\_SOMEIPSD\_00549]** d If the IPv4 SD Endpoint Option is included in the SD message, the receiving SD implementation shall use the content of this option instead of the Source IP Address and Source Port. c*[\(RS\\_SOMEIPSD\\_00006,](#page-7-0)*

This is important for answering the received SD message (e.g. Offer after Find or Subscribe after Offer or Subscribe Ack after Subscribe) as well as the reboot detection

<span id="page-33-3"></span>**[PRS\_SOMEIPSD\_00550]** d The IPv4 SD Endpoint Option shall use the Type 0x24. c

**[PRS\_SOMEIPSD\_00551]** d The IPv4 SD Endpoint Option shall specify the IPv4- Address, the transport layer protocol (ISO/OSI layer 4) used, and a Port Number. c

**[PRS\_SOMEIPSD\_00552]** d The Format of the IPv4 SD Endpoint Option shall be as

• IPv4-Address [uint32]: Shall transport the unicast IP-Address of SOME/IP-SD as

Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

— AUTOSAR CONFIDENTIAL —

the options array, if existing. c*[\(RS\\_SOMEIPSD\\_00006,](#page-7-0) [RS\\_SOMEIPSD\\_00010\)](#page-9-0)*

<span id="page-33-2"></span>any SD Entry. c*[\(RS\\_SOMEIPSD\\_00006,](#page-7-0) [RS\\_SOMEIPSD\\_00010\)](#page-9-0)*

(channel based on SD Endpoint Option and not out addresses).

<span id="page-33-4"></span>*[\(RS\\_SOMEIPSD\\_00006,](#page-7-0) [RS\\_SOMEIPSD\\_00010\)](#page-9-0)*

<span id="page-33-5"></span>*[\(RS\\_SOMEIPSD\\_00006,](#page-7-0) [RS\\_SOMEIPSD\\_00010\)](#page-9-0)*

• Length [uint16]: Shall be set to 0x0015.

• Reserved [uint8]: Shall be set to 0x00.

• Type [uint8]: Shall be set to 0x24.

discovery on one ECU which handles the multicast traffic for another ECU.

<span id="page-33-6"></span>message up to 1 time. c*[\(RS\\_SOMEIPSD\\_00006,](#page-7-0) [RS\\_SOMEIPSD\\_00010\)](#page-9-0)*

<span id="page-33-7"></span>*[RS\\_SOMEIPSD\\_00010\)](#page-9-0)*

*[RS\\_SOMEIPSD\\_00010\)](#page-9-0)*

**Note:**

follows:

34 of 74

four Bytes.

• Transport Protocol (L4-Proto) [uint8]: Shall be set to the transport layer protocol

• Transport Protocol Port Number (L4-Port) [uint16]: Shall be set to the transport

The Ipv6 SD Endpoint Option is used to transport the endpoint (i.e. IP-Address and Port) of the senders SD implementation. This is used to identify the SOME/IP-SD Instance even in cases in which the IP-Address and/or Port Number cannot be used.

A use case would be a proxy service discovery on one ECU which handles the multi-

<span id="page-34-6"></span>**Figure 4.14: SOME/IP-SD IPv6 SD Endpoint Option**

<span id="page-34-5"></span>**[PRS\_SOMEIPSD\_00710]** d The IPv6 SD Endpoint Option shall only be included if the SOME/IP-SD message is transported over IPv6. c*[\(RS\\_SOMEIPSD\\_00006,](#page-7-0)*

<span id="page-34-0"></span>**[PRS\_SOMEIPSD\_00554]** d The IPv6 SD Endpoint Option may be included in any SD

<span id="page-34-3"></span>**[PRS\_SOMEIPSD\_00653]** d The IPv6 SD Endpoint Option shall only be included if the SOME/IP-SD message is transported over IPv6. c*[\(RS\\_SOMEIPSD\\_00006,](#page-7-0)*

**[PRS\_SOMEIPSD\_00654]** d The IPv6 SD Endpoint Option shall be the first option in

<span id="page-34-1"></span>**[PRS\_SOMEIPSD\_00555]** d The IPv6 SD Endpoint Option shall be not referenced by

— AUTOSAR CONFIDENTIAL —

Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

the options array, if existing. c*[\(RS\\_SOMEIPSD\\_00006,](#page-7-0) [RS\\_SOMEIPSD\\_00010\)](#page-9-0)*

<span id="page-34-2"></span>any SD Entry. c*[\(RS\\_SOMEIPSD\\_00006,](#page-7-0) [RS\\_SOMEIPSD\\_00010\)](#page-9-0)*

message up to 1 time. c*[\(RS\\_SOMEIPSD\\_00006,](#page-7-0) [RS\\_SOMEIPSD\\_00010\)](#page-9-0)*

• Reserved [uint8]: Shall be set to 0x00.

of SOME/IP-SD (currently: 0x11 UDP).

c*[\(RS\\_SOMEIPSD\\_00006,](#page-7-0) [RS\\_SOMEIPSD\\_00010\)](#page-9-0)*

**4.1.2.4.8 IPv6 SD Endpoint Option**

cast traffic for another ECU.

*[RS\\_SOMEIPSD\\_00010\)](#page-9-0)*

<span id="page-34-4"></span>*[RS\\_SOMEIPSD\\_00010\)](#page-9-0)*

35 of 74

**Note:**

layer port of SOME/IP-SD (currently: 30490).

SOME/IP-SD IPv6 SD Endpoint Option is shown in Figure [4.14](#page-34-6)

**[PRS\_SOMEIPSD\_00556]** d If the IPv6 SD Endpoint Option is included in the SD message, the receiving SD implementation shall use the content of this option instead of the Source IP Address and Source Port for answering this SD messages.

<span id="page-35-1"></span>**[PRS\_SOMEIPSD\_00557]** d The IPv6 SD Endpoint Option shall use the Type 0x26. c

<span id="page-35-2"></span>**[PRS\_SOMEIPSD\_00558]** d The IPv6 SD Endpoint Option shall specify the IPv6- Address, the transport layer protocol (ISO/OSI layer 4) used, and its Port Number.

**[PRS\_SOMEIPSD\_00559]** d The Format of the IPv6 SD Endpoint Option shall be as

• IPv6-Address [uint128]: Shall transport the unicast IP-Address of SOME/IP-SD

• Transport Protocol (L4-Proto) [uint8]: Shall be set to the transport layer protocol

• Transport Protocol Port Number (L4-Port) [uint16]: Shall be set to the transport

<span id="page-35-4"></span>**[PRS\_SOMEIPSD\_00350]** d The Find Service entry type shall be used for finding service instances and shall only be sent if the current state of a service is unknown (no current Service Offer was received and is still valid). c*[\(RS\\_SOMEIPSD\\_00008,](#page-8-1)*

**[PRS\_SOMEIPSD\_00351]** d Find Service entries shall set the entry fields in the fol-

• Service ID shall be set to the Service ID of the service that shall be found.

— AUTOSAR CONFIDENTIAL —

Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

c*[\(RS\\_SOMEIPSD\\_00006,](#page-7-0) [RS\\_SOMEIPSD\\_00010\)](#page-9-0)*

*[\(RS\\_SOMEIPSD\\_00006,](#page-7-0) [RS\\_SOMEIPSD\\_00010\)](#page-9-0)*

<span id="page-35-3"></span>c*[\(RS\\_SOMEIPSD\\_00006,](#page-7-0) [RS\\_SOMEIPSD\\_00010\)](#page-9-0)*

• Length [uint16]: Shall be set to 0x0015.

• Reserved [uint8]: Shall be set to 0x00.

• Reserved [uint8]: Shall be set to 0x00.

of SOME/IP-SD (currently: 0x11 UDP).

c*[\(RS\\_SOMEIPSD\\_00006,](#page-7-0) [RS\\_SOMEIPSD\\_00010\)](#page-9-0)*

• Type shall be set to 0x00 (FindService).

layer port of SOME/IP-SD (currently: 30490).

• Type [uint8]: Shall be set to 0x26.

as 16 Bytes.

<span id="page-35-0"></span>**4.1.2.5 Service Entries**

<span id="page-35-5"></span>*[RS\\_SOMEIPSD\\_00021\)](#page-12-1)*

lowing way:

36 of 74

**4.1.2.5.1 Find Service Entry**

follows:

• Instance ID shall be set to 0xFFFF, if all service instances shall be returned. It shall be set to the Instance ID of a specific service instance, if just a single service

• Major Version shall be set to 0xFF, that means that services with any version shall be returned. If set to value different than 0xFF, services with this specific major

• Minor Version shall be set to 0xFFFF FFFF, that means that services with any version shall be returned. If set to a value different to 0xFFFF FFFF, services

• TTL shall be set to the lifetime of the Find Service entry. After this lifetime the

• If TTL is set to 0xFFFFFF, the Find Service entry shall be considered valid until

• TTL shall not be set to 0x000000 since this is considered to be the Stop Offer

**[PRS\_SOMEIPSD\_00528]** d A sender shall not reference Endpoint Options nor Multicast Options in a Find Service Entry. c*[\(RS\\_SOMEIPSD\\_00008,](#page-8-1)*

**[PRS\_SOMEIPSD\_00529]** d A receiver shall ignore Endpoint Options and Multicast Options in a Find Service Entry. c*[\(RS\\_SOMEIPSD\\_00013,](#page-10-0) [RS\\_SOMEIPSD\\_00025\)](#page-12-0)*

<span id="page-36-4"></span>**[PRS\_SOMEIPSD\_00530]** d Other Options (neither Endpoint nor Multicast Options), shall still be allowed to be used in a Find Service Entry. c*[\(RS\\_SOMEIPSD\\_00013,](#page-10-0)*

<span id="page-36-1"></span>**[PRS\_SOMEIPSD\_00355]** d The Offer Service entry type shall be used to offer a ser-

<span id="page-36-2"></span>**[PRS\_SOMEIPSD\_00356]** d Offer Service entries shall set the entry fields in the fol-

• Instance ID shall be set to the Instance ID of the service instance that is offered.

• Major Version shall be set to the Major Version of the service instance that is

— AUTOSAR CONFIDENTIAL —

Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

• Service ID shall be set to the Service ID of the service instance offered.

vice to other communication partners. c*[\(RS\\_SOMEIPSD\\_00013\)](#page-10-0)*

• Type shall be set to 0x01 (OfferService).

with this specific minor version shall be returned only.

Find Service entry shall be considered not existing.

<span id="page-36-0"></span>c*[\(RS\\_SOMEIPSD\\_00008,](#page-8-1) [RS\\_SOMEIPSD\\_00021\)](#page-12-1)*

instance shall be returned.

version shall be returned only.

the next reboot.

Service Entry.

<span id="page-36-3"></span>*[RS\\_SOMEIPSD\\_00025\)](#page-12-0)*

*[RS\\_SOMEIPSD\\_00025\)](#page-12-0)*

lowing way:

offered.

37 of 74

**4.1.2.5.2 Offer Service Entry**

• Minor Version shall be set to the Minor Version of the service instance that is

• TTL shall be set to the lifetime of the service instance. After this lifetime the

• If TTL is set to 0xFFFFFF, the Offer Service entry shall be considered valid until

• TTL shall not be set to 0x000000 since this is considered to be the Stop Offer

<span id="page-37-1"></span>**[PRS\_SOMEIPSD\_00357]** d Offer Service entries shall always reference at least an IPv4 or IPv6 Endpoint Option to signal how the service is reachable. c

**[PRS\_SOMEIPSD\_00358]** d For each Transport Layer Protocol needed for the service (i.e. UDP and/or TCP) an IPv4 Endpoint option shall be added if IPv4 is supported. c

**[PRS\_SOMEIPSD\_00359]** d For each Transport Layer Protocol needed for the service (i.e. UDP and/or TCP) an IPv6 Endpoint option shall be added if IPv6 is supported. c

<span id="page-37-4"></span>**[PRS\_SOMEIPSD\_00363]** d The Stop Offer Service entry type shall be used to stop

**[PRS\_SOMEIPSD\_00364]** d Stop Offer Service entries shall set the entry fields exactly

Table [4.1](#page-37-6) shall show the SOME/IP-SD Option types in relation to Entry types which are

c*[\(RS\\_SOMEIPSD\\_00025,](#page-12-0) [RS\\_SOMEIPSD\\_00008,](#page-8-1) [RS\\_SOMEIPSD\\_00013,](#page-10-0)*

— AUTOSAR CONFIDENTIAL —

**Endpoint Multicast Configuration Load Balanc-**

Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

**ing**

<span id="page-37-6"></span>*[RS\\_SOMEIPSD\\_00014,](#page-10-1) [RS\\_SOMEIPSD\\_00015,](#page-10-2) [RS\\_SOMEIPSD\\_00016\)](#page-11-0)*

service instance shall considered not been offered.

c*[\(RS\\_SOMEIPSD\\_00013,](#page-10-0) [RS\\_SOMEIPSD\\_00025\)](#page-12-0)*

<span id="page-37-2"></span>*[\(RS\\_SOMEIPSD\\_00013,](#page-10-0) [RS\\_SOMEIPSD\\_00025\)](#page-12-0)*

<span id="page-37-3"></span>*[\(RS\\_SOMEIPSD\\_00013,](#page-10-0) [RS\\_SOMEIPSD\\_00025\)](#page-12-0)*

*[\(RS\\_SOMEIPSD\\_00013,](#page-10-0) [RS\\_SOMEIPSD\\_00025\)](#page-12-0)*

<span id="page-37-5"></span>offering service instances. c*[\(RS\\_SOMEIPSD\\_00014\)](#page-10-1)*

like the Offer Service entry they are stopping, except:

**4.1.2.5.3 Stop Offer Service Entry**

• TTL shall be set to 0x000000.

**4.1.2.5.4 Usage of Options in Entries**

c*[\(RS\\_SOMEIPSD\\_00014\)](#page-10-1)*

<span id="page-37-0"></span>**[PRS\_SOMEIPSD\_00583]** d

allowed:

38 of 74

offered.

the next reboot.

Service Entry.

**FindService** 0 0 0-1 0-1 **OfferService** 1-2 0 0-1 0-1 **StopOffer Service** 1-2 0 0-1 0-1

1-2 0 0-1 0-1

1-2 0 0-1 0-1

0 0-1 0-1 0-1

0 0 0-1 0-1

**Table 4.1: Allowed Option Types for Entry Types**

<span id="page-38-6"></span>**[PRS\_SOMEIPSD\_00476]** d The Service Discovery shall overwrite IP Addresses and Port Numbers with those transported in Endpoint and Multicast Options if the statically configured values are different from those in these options. c*[\(RS\\_SOMEIPSD\\_00025\)](#page-12-0)*

<span id="page-38-1"></span>**[PRS\_SOMEIPSD\_00360]** d The IP addresses and port numbers of the Endpoint Options shall also be used for transporting events and notification events. c

**[PRS\_SOMEIPSD\_00361]** d In case of UDP the endpoint option shall be used for the source address and the source port of the events and notification events, it is also the address the client can send method requests to. c*[\(RS\\_SOMEIPSD\\_00013,](#page-10-0)*

**[PRS\_SOMEIPSD\_00362]** d In case of TCP the endpoint option shall be used for the IP address and port the client needs to open a TCP connection in order to receive

<span id="page-38-4"></span>**[PRS\_SOMEIPSD\_00801]** d SOME/IP shall allow services to use UDP and TCP at the

<span id="page-38-5"></span>**[PRS\_SOMEIPSD\_00802]** d Which message is sent by which underlying transport protocol shall be determined by configuration: A Service can use UDP and TCP endpoints at the same time. But per element of the service it shall to be configured whether TCP

Note: It needs to be restricted in the configuration which methods and which events are provided over TCP/UDP. This also means that the same event can not be provided

— AUTOSAR CONFIDENTIAL —

Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

events using TCP. c*[\(RS\\_SOMEIPSD\\_00013,](#page-10-0) [RS\\_SOMEIPSD\\_00025\)](#page-12-0)*

or UDP is used. c*[\(RS\\_SOMEIPSD\\_00013,](#page-10-0) [RS\\_SOMEIPSD\\_00025\)](#page-12-0)*

same time. c*[\(RS\\_SOMEIPSD\\_00013,](#page-10-0) [RS\\_SOMEIPSD\\_00025\)](#page-12-0)*

**Subscribe Event-**

**Subscribe Event-**

**Subscribe Event-**

<span id="page-38-0"></span>**4.1.2.6 Endpoint Handling for Services and Events**

<span id="page-38-2"></span>*[\(RS\\_SOMEIPSD\\_00013,](#page-10-0) [RS\\_SOMEIPSD\\_00025\)](#page-12-0)*

**StopSubscribe Eventgroup**

**group**

**groupAck**

**groupNack**

<span id="page-38-3"></span>*[RS\\_SOMEIPSD\\_00025\)](#page-12-0)*

over TCP and UDP.

39 of 74

**4.1.2.6.1 Service Endpoints**

The referenced Endpoint Options of the Offer Service entries denotes the

<span id="page-39-1"></span>c*[\(RS\\_SOMEIPSD\\_00013,](#page-10-0) [RS\\_SOMEIPSD\\_00025\)](#page-12-0)*

*[\(RS\\_SOMEIPSD\\_00013,](#page-10-0) [RS\\_SOMEIPSD\\_00025\)](#page-12-0)*

<span id="page-39-3"></span>Address and the Port Numbers on the client side.

*[\(RS\\_SOMEIPSD\\_00015,](#page-10-2) [RS\\_SOMEIPSD\\_00025\)](#page-12-0)*

Option:

40 of 74

TCP-Endpoint ST

• The Client opens a TCP connection

protocol. c*[\(RS\\_SOMEIPSD\\_00015,](#page-10-2) [RS\\_SOMEIPSD\\_00025\)](#page-12-0)*

**4.1.2.6.2 Eventgroup Endpoints**

• IP Address and Port Numbers the service instance is reachable at the server.

<span id="page-39-0"></span>**[PRS\_SOMEIPSD\_00480]** d Events of this service instance shall not be sent from any other Endpoints than those given in the Endpoint Options of the Offer Service entries.

**[PRS\_SOMEIPSD\_00481]** d If an ECU offers multiple service instances, SOME/IP messages of these service instances shall be differentiated by the information transported in the Endpoint Options referenced by the Offer Service entries. c

<span id="page-39-2"></span>**[PRS\_SOMEIPSD\_00484]** d The Endpoint Options referenced in the Subscribe Eventgroup entries shall also be used to send unicast UDP or TCP SOME/IP events for this

Thus the Endpoint Options referenced in the Subscribe Eventgroup entries are the IP

**[PRS\_SOMEIPSD\_00486]** d TCP events are transported using the TCP connection the client has opened to the server before sending the Subscribe Eventgroup entry.

<span id="page-39-4"></span>**[PRS\_SOMEIPSD\_00487]** d The initial events shall be transported using unicast from

<span id="page-39-5"></span>**[PRS\_SOMEIPSD\_00488]** d Subscribe Eventgroup Ack entries shall reference up to 1 Multicast Option for the Internet Protocol used (IPv4 or IPv6). c

<span id="page-39-6"></span>**[PRS\_SOMEIPSD\_00489]** d The Multicast Option shall be set to UDP as transport

<span id="page-39-7"></span>**[PRS\_SOMEIPSD\_00490]** d The client shall open the Endpoint specified in the Multicast Option referenced by the Subscribe Eventgroup Ack entry as fast as possible to

Example: Figure [4.15](#page-40-0) shows an example with the different Endpoint and a Multicast

— AUTOSAR CONFIDENTIAL —

Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

• The Server offers the Service Instance on Server UDP-Endpoint SU and Server

not miss multicast events. c*[\(RS\\_SOMEIPSD\\_00015,](#page-10-2) [RS\\_SOMEIPSD\\_00025\)](#page-12-0)*

Service Instance. c*[\(RS\\_SOMEIPSD\\_00015,](#page-10-2) [RS\\_SOMEIPSD\\_00025\)](#page-12-0)*

See Chapter [4.1.2.4.3.](#page-28-7) c*[\(RS\\_SOMEIPSD\\_00015,](#page-10-2) [RS\\_SOMEIPSD\\_00025\)](#page-12-0)*

Server to Client. c*[\(RS\\_SOMEIPSD\\_00015,](#page-10-2) [RS\\_SOMEIPSD\\_00025\)](#page-12-0)*

• IP Address and Port Numbers the service instance sends the events from.

• The Client sends a Subscribe Eventgroup entry with Client UDP-Endpoint CU

• The Server answers with a Subscribe Eventgroup Ack entry with Multicast MU

• For TCP this would be: Request dyn to ST and RESPONSE from ST to CT

Keep in mind that Multicast Endpoints use a Multicast IP Address on the receiver side,

<span id="page-40-0"></span>**Figure 4.15: Publish/Subscribe Example for Endpoint Options and the usage of ports**

— AUTOSAR CONFIDENTIAL —

Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

• Request is sent from CU to SU and Response from SU to CU

• The Server sends a Unicast UDP Event: SU to CU

• The Server sends a Unicast TCP Event: ST to CT

• The Server sends a Multicast UDP Event: SU to MU

i.e. the client, and TCP cannot be used for Multicast communication.

(unicast) and a Client TCP-Endpoint CT.

• The Client calls a method on the Server

Then the following operations happen:

41 of 74

<span id="page-41-2"></span>**[PRS\_SOMEIPSD\_00600]** d All SD Messages shall be sent to SD\_PORT. c*[\(](#page-6-3)*

**[PRS\_SOMEIPSD\_00601]** d SD\_PORT shall be used as the source port for SD Uni-

**[PRS\_SOMEIPSD\_00602]** d All unicast SD messages should have SD\_PORT as destination port unless the SD Endpoint Option defines a different port. c

**[PRS\_SOMEIPSD\_00603]** d All SD multicast messages shall be sent using the

Using the previously specified header format, different entries and messages consisting of one or more entries can be built. The specific entries and their header layouts

<span id="page-41-6"></span>**[PRS\_SOMEIPSD\_00385]** d The Subscribe Eventgroup entry type shall be used to

<span id="page-41-7"></span>**[PRS\_SOMEIPSD\_00386]** d Subscribe Eventgroup entries shall set the entry fields in

• Service ID shall be set to the Service ID of the service instance that includes the

• Instance ID shall be set to the Instance ID of the service instance that includes

• Major Version shall be set to the Major Version of the service instance of the

• Eventgroup ID shall be set to the Eventgroup ID of the eventgroup subscribed to.

• Minor Version shall be set to the Minor Version of the service instance of the

— AUTOSAR CONFIDENTIAL —

**–** If set to 0xFFFFFF, the Subscribe Eventgroup entry shall be considered valid

Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

<span id="page-41-4"></span>cast/Multicast Messages. c*[\(RS\\_SOMEIPSD\\_00002,](#page-6-4) [RS\\_SOMEIPSD\\_00003\)](#page-6-2)*

SD\_MULTICAST\_IP. c*[\(RS\\_SOMEIPSD\\_00003,](#page-6-2) [RS\\_SOMEIPSD\\_00022\)](#page-12-2)*

<span id="page-41-0"></span>**4.1.3 Service Discovery Messages**

are explained in the following sections.

**4.1.3.1.1 Subscribe Eventgroup Entry**

eventgroup subscribed to.

eventgroup subscribed to.

eventgroup subscribed to.

until the next reboot.

the eventgroup subscribed to.

subscribe to an eventgroup. c*[\(RS\\_SOMEIPSD\\_00015\)](#page-10-2)*

• Type shall be set to 0x06 (SubscribeEventgroup).

• TTL shall be set to the lifetime of the subscription.

<span id="page-41-3"></span>*[RS\\_SOMEIPSD\\_00001\)](#page-6-3)*

<span id="page-41-5"></span>*[\(RS\\_SOMEIPSD\\_00002\)](#page-6-4)*

<span id="page-41-1"></span>**4.1.3.1 Eventgroup Entry**

the following way:

42 of 74

**–** TTL shall not be set to 0x000000 since this is considered to be the Stop

• Initial Data Requested Flag shall be set to 1, if the client sends the first subscribe

• Counter shall be used to differentiate between parallel subscribes to the same eventgroup of the same service (only difference in endpoint). If not used, set to

<span id="page-42-0"></span>**[PRS\_SOMEIPSD\_00387]** d Subscribe Eventgroup entries shall reference one or two IPv4 and/or one or two IPv6 Endpoint Options (one for UDP, one for TCP). c

<span id="page-42-3"></span>**[PRS\_SOMEIPSD\_00388]** d The Stop Subscribe Eventgroup entry type shall be used

<span id="page-42-4"></span>**[PRS\_SOMEIPSD\_00389]** d Stop Subscribe Eventgroup entries shall set the entry

<span id="page-42-5"></span>**[PRS\_SOMEIPSD\_00574]** d A Stop Subscribe Eventgroup Entry shall reference the same options the Subscribe Eventgroup Entry referenced. This includes but is not

**4.1.3.1.3 Subscribe Eventgroup Acknowledgement (Subscribe Eventgroup**

<span id="page-42-1"></span>**[PRS\_SOMEIPSD\_00390]** d The Subscribe Eventgroup Acknowledgment entry type shall be used to indicate that Subscribe Eventgroup entry was accepted. c

**[PRS\_SOMEIPSD\_00391]** d Subscribe Eventgroup Acknowledgment entries shall set

— AUTOSAR CONFIDENTIAL —

Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

fields exactly like the Subscribe Eventgroup entry they are stopping, except:

limited to Endpoint and Configuration options. c*[\(RS\\_SOMEIPSD\\_00017\)](#page-11-1)*

in sequence to trigger the sending of initial events. Set to 0 otherwise.

Offer Service Entry.

0x0.

c*[\(RS\\_SOMEIPSD\\_00015\)](#page-10-2)*

• Reserved2 shall be set to three 0 bits.

*[\(RS\\_SOMEIPSD\\_00015,](#page-10-2) [RS\\_SOMEIPSD\\_00025\)](#page-12-0)*

**4.1.3.1.2 Stop Subscribe Eventgroup Entry**

• TTL shall be set to 0x000000.

**Ack) Entry**

the entry fields in the following way:

<span id="page-42-2"></span>*[\(RS\\_SOMEIPSD\\_00015\)](#page-10-2)*

43 of 74

c*[\(RS\\_SOMEIPSD\\_00017\)](#page-11-1)*

to stop subscribing to eventgroups. c*[\(RS\\_SOMEIPSD\\_00017\)](#page-11-1)*

• Type shall be set to 0x07 (SubscribeEventgroupAck).

• Reserved shall be set to 0x00 until further notice.

• Service ID, Instance ID, Major Version, Eventgroup ID, TTL, Reserved, Initial Data Requested Flag, Reserved2, and Counter shall be the same value as in the Sub-

<span id="page-43-0"></span>**[PRS\_SOMEIPSD\_00392]** d Subscribe Eventgroup Ack entries referencing events and notification events that are transported via multicast shall reference an IPv4 Multicast

**4.1.3.1.4 Subscribe Eventgroup Negative Acknowledgement (Subscribe Event-**

<span id="page-43-1"></span>**[PRS\_SOMEIPSD\_00393]** d The Subscribe Eventgroup Negative Acknowledgment entry type shall be used to indicate that Subscribe Eventgroup entry was NOT ac-

**[PRS\_SOMEIPSD\_00394]** d Subscribe Eventgroup Negative Acknowledgment entries

• Service ID, Instance ID, Major Version, Eventgroup ID, Counter, and Reserved

**[PRS\_SOMEIPSD\_00566]** d Reasons to not accept a Subscribe Eventgroup include

<span id="page-43-3"></span>**[PRS\_SOMEIPSD\_00527]** d When the client receives a SubscribeEventgroupNack as answer on a SubscribeEventgroup for which a TCP connection is required, the client shall check the TCP connection and shall restart the TCP connection if needed. c

— AUTOSAR CONFIDENTIAL —

Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

The server might have lost the TCP connection and the client has not.

Checking the TCP connection might include the following:

• Combination of Service ID, Instance ID, Eventgroup ID, and Major Version is un-

shall be the same value as in the Subscribe that is being answered.

Option and/or and IPv6 Multicast Option. c*[\(RS\\_SOMEIPSD\\_00015\)](#page-10-2)*

scribe Eventgroup that is being answered.

**group Nack) Entry**

shall set the entry fields in the following way:

• The TTL shall be set to 0x000000.

• Resource problems at the Server

<span id="page-43-4"></span>c*[\(RS\\_SOMEIPSD\\_00015\)](#page-10-2)*

c*[\(RS\\_SOMEIPSD\\_00015\)](#page-10-2)*

*[\(RS\\_SOMEIPSD\\_00015\)](#page-10-2)*

Rational:

44 of 74

(but are not limited to):

known

• Type shall be set to 0x07 (SubscribeEventgroupAck).

• Required TCP-connection was not opened by client

• Problems with the references options occurred

<span id="page-43-2"></span>cepted. c*[\(RS\\_SOMEIPSD\\_00015\)](#page-10-2)*

c*[\(RS\\_SOMEIPSD\\_00015\)](#page-10-2)*

• Checking whether data is received for e.g. other Eventgroups.

• Reestablishing the TCP connection.

*[\(RS\\_SOMEIPSD\\_00025\)](#page-12-0)*

<span id="page-44-1"></span>**4.1.4.1 Startup Behavior**

• Initial Wait Phase

• Repetition Phase

c*[\(RS\\_SOMEIPSD\\_00025\)](#page-12-0)*

<span id="page-44-2"></span>*[RS\\_SOMEIPSD\\_00012\)](#page-9-2)*

*[RS\\_SOMEIPSD\\_00012\)](#page-9-2)*

<span id="page-44-5"></span>cation requires it.

<span id="page-44-3"></span>known (no finds needed anymore).

• Main Phase

**Note:**

**Note:**

45 of 74

<span id="page-44-0"></span>**4.1.4 Service Discovery Communication Behavior**

• Sending out a Magic Cookie message and waiting for the TCP ACK.

<span id="page-44-6"></span>**[PRS\_SOMEIPSD\_00800]** d SOME/IP Service Discovery shall reduce the number of Service Discovery messages by packing entries together whenever possible. c

<span id="page-44-4"></span>**[PRS\_SOMEIPSD\_00395]** d For each Service Instance or Eventgroup the Service Dis-

An actual implemented state machine will need more than just states for these three phases. E.g. local services can be still down and remote services can be already

**[PRS\_SOMEIPSD\_00397]** d The service discovery shall enter the Initial Wait Phase for a client service instance when the link on the interface needed for this service instance is up and the client service is requested by the application. c*[\(RS\\_SOMEIPSD\\_00025,](#page-12-0)*

**[PRS\_SOMEIPSD\_00133]** d The service discovery shall enter the Initial Wait Phase for a server service instance when the link on the interface needed for this service instance is up and the server service is available. c*[\(RS\\_SOMEIPSD\\_00025,](#page-12-0)*

Systems has started means here the needed applications and possible external sensors and actuators as well. Basically the functionality needed by this service instance has to be ready to offer a service and finding a service is applicable after some appli-

— AUTOSAR CONFIDENTIAL —

Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

It is possible that the link is up but the service is not yet available on server side

covery shall have at least these three phases in regard to sending entries:

**[PRS\_SOMEIPSD\_00399]** d The Service Discovery shall wait based on the INI-TIAL\_DELAY after entering the Initial Wait Phase and before sending the first mes-

<span id="page-45-0"></span>**[PRS\_SOMEIPSD\_00400]** d INITIAL\_DELAY shall be defined as a minimum and a

<span id="page-45-1"></span>**[PRS\_SOMEIPSD\_00401]** d The wait time shall be determined by choosing a random value between the minimum and maximum of INITIAL\_DELAY. c

**[PRS\_SOMEIPSD\_00402]** d The Service Discovery shall use the same random value

**[PRS\_SOMEIPSD\_00403]** d SOME/IPService Discovery shall pack entries together, when no random delay is involved but the messages can be sent at the same time. c

For example shall all Subscribe Eventgroup entries of a message be answered together

**[PRS\_SOMEIPSD\_00404]** d After sending the first message the Repetition Phase of this Service Instance/these Service Instances is entered. c*[\(RS\\_SOMEIPSD\\_00025\)](#page-12-0)*

<span id="page-45-5"></span>**[PRS\_SOMEIPSD\_00405]** d The Service Discovery shall wait in the Repetitions Phase

**[PRS\_SOMEIPSD\_00406]** d After each message sent in the Repetition Phase the de-

<span id="page-45-7"></span>**[PRS\_SOMEIPSD\_00407]** d The Service Discovery shall send out only up to REPE-

<span id="page-45-8"></span>**[PRS\_SOMEIPSD\_00408]** d Sending Find entries shall be stopped after receiving the corresponding Offer entries by jumping to the Main Phase in which no Find entries are

**[PRS\_SOMEIPSD\_00409]** d If REPETITIONS\_MAX is set to 0, the Repetition Phase shall be skipped and the Main Phase is entered for the Service Instance after the Initial

<span id="page-45-10"></span>**[PRS\_SOMEIPSD\_00410]** d After the Repetition Phase the Main Phase is being en-

— AUTOSAR CONFIDENTIAL —

Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

TITIONS\_MAX entries during the Repetition Phase. c*[\(RS\\_SOMEIPSD\\_00025\)](#page-12-0)*

<span id="page-45-6"></span>based on REPETITIONS\_BASE\_DELAY. c*[\(RS\\_SOMEIPSD\\_00025\)](#page-12-0)*

• Different service instances so that it can pack multiple offers together.

• Multiple entries of different types in order to pack them together for a reduced

sages for the Service Instance. c*[\(RS\\_SOMEIPSD\\_00025\)](#page-12-0)*

maximum delay. c*[\(RS\\_SOMEIPSD\\_00025\)](#page-12-0)*

<span id="page-45-2"></span>*[\(RS\\_SOMEIPSD\\_00025\)](#page-12-0)*

number of messages.

lay is doubled. c*[\(RS\\_SOMEIPSD\\_00025\)](#page-12-0)*

<span id="page-45-9"></span>sent. c*[\(RS\\_SOMEIPSD\\_00025\)](#page-12-0)*

Wait Phase. c*[\(RS\\_SOMEIPSD\\_00025\)](#page-12-0)*

<span id="page-45-11"></span>tered for a Service Instance. c*[\(RS\\_SOMEIPSD\\_00025\)](#page-12-0)*

<span id="page-45-3"></span>c*[\(RS\\_SOMEIPSD\\_00025\)](#page-12-0)*

*[\(RS\\_SOMEIPSD\\_00025\)](#page-12-0)*

<span id="page-45-4"></span>in one message.

46 of 74

for

**[PRS\_SOMEIPSD\_00411]** d After entering the Main Phase, the provider shall wait 1\*CYCLIC\_OFFER\_DELAY before sending the first offer entry message. c

**[PRS\_SOMEIPSD\_00412]** d In the Main Phase Offer Messages shall be sent cyclically

<span id="page-46-2"></span>**[PRS\_SOMEIPSD\_00413]** d After a message for a specific Service Instance the Service Discovery waits for 1\*CYCLIC\_OFFER\_DELAY before sending the next message

<span id="page-46-3"></span>**[PRS\_SOMEIPSD\_00415]** d For Find entries (Find Service and Find Eventgroup) no

<span id="page-46-7"></span>**[PRS\_SOMEIPSD\_00582]** d Subscribe EventGroup Entries shall be triggered by Offer

Repetition Phase (REPETITIONS\_BASE\_DELAY=100ms, REPETITIONS\_MAX=2):

Main Phase (as long message is active and CYCLIC\_OFFER\_DELAY is defined):

<span id="page-46-5"></span>**[PRS\_SOMEIPSD\_00417]** d The Service Discovery shall delay answers to entries that were received in multicast SOME/IP-SD messages using the configuration item RE-

— AUTOSAR CONFIDENTIAL —

Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

QUEST\_RESPONSE\_DELAY. This is valid for the following two cases:

• Subscribe entry (unicast) after received offer entry (multicast)

• Offer entry (unicast or multicast) after received find entry (multicast)

if a CYCLIC\_OFFER\_DELAY is configured. c*[\(RS\\_SOMEIPSD\\_00025\)](#page-12-0)*

cyclic messages are allowed in Main Phase. c*[\(RS\\_SOMEIPSD\\_00025\)](#page-12-0)*

• Wait for random\_delay in Range(INITIAL\_DELAY\_MIN, \_MAX)

• Send message (Find Service and Offer Service entries)

• Send message (Find Service and Offer Service entries)

• Send message (Find Service and Offer Service entries)

for this Service Instance. c*[\(RS\\_SOMEIPSD\\_00025\)](#page-12-0)*

<span id="page-46-4"></span>**[PRS\_SOMEIPSD\_00416]** d Example:

<sup>0</sup> ∗ 100ms

<sup>1</sup> ∗ 100ms

c*[\(RS\\_SOMEIPSD\\_00025\)](#page-12-0)*

<span id="page-46-6"></span>c*[\(RS\\_SOMEIPSD\\_00025\)](#page-12-0)*

47 of 74

• Wait CYCLIC\_OFFER\_DELAY

<span id="page-46-0"></span>**4.1.4.2 Server Answer Behavior**

• Send message (Offer Service entries)

Initial Wait Phase:

• Wait 2

• Wait 2

entries, which are sent cyclically. c*[\(RS\\_SOMEIPSD\\_00025\)](#page-12-0)*

<span id="page-46-1"></span>*[\(RS\\_SOMEIPSD\\_00025\)](#page-12-0)*

**[PRS\_SOMEIPSD\_00419]** d The REQUEST\_RESPONSE\_DELAY shall not apply if unicast messages are answered with unicast messages. c*[\(RS\\_SOMEIPSD\\_00025\)](#page-12-0)*

<span id="page-47-6"></span>**[PRS\_SOMEIPSD\_00420]** d REQUEST\_RESPONSE\_DELAY shall be specified by a

<span id="page-47-7"></span>**[PRS\_SOMEIPSD\_00421]** d The actual delay shall be randomly chosen between minimum and maximum of REQUEST\_RESPONSE\_DELAY. c*[\(RS\\_SOMEIPSD\\_00025\)](#page-12-0)*

<span id="page-47-8"></span>**[PRS\_SOMEIPSD\_00422]** d For basic implementations all Find Service entries (no matter of the state of the Unicast Flag) shall be answered with Offer Service entries

<span id="page-47-9"></span>**[PRS\_SOMEIPSD\_00423]** d For optimization purpose the following behaviors shall be

• Find messages received with the Unicast Flag set to 1 in main phase, shall be answered with a unicast response if the last offer was sent less than

• Find messages received with the Unicast Flag set to 1 in main phase, shall be answered with a multicast RESPONSE if the last offer was sent

• Find messages received with Unicast Flag set to 0 (multicast), shall be answered with a multicast response. (Note: this was only needed in earlier migration sce-

<span id="page-47-1"></span>**[PRS\_SOMEIPSD\_00427]** d When a server service instance of an ECU is in the Repetition and Main Phase and is being stopped, a Stop Offer Service entry shall be sent

<span id="page-47-4"></span>**[PRS\_SOMEIPSD\_00751]** d When the link goes down for a server service instance in the Initial Wait Phase, Repetition Phase or Main Phase, the service discovery shall enter the Initial Wait Phase when the link is up again and the service is still available. c

**[PRS\_SOMEIPSD\_00752]** d When the link goes down for a client service instance in the Initial Wait Phase, Repetition Phase or Main Phase, the service discovery shall enter the Initial Wait Phase when the link is up again and the service is still requested.

<span id="page-47-2"></span>**[PRS\_SOMEIPSD\_00428]** d When a server sends out a Stop Offer Service entry all subscriptions for this service instance shall be deleted on the server side. c

— AUTOSAR CONFIDENTIAL —

Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

minimum and a maximum. c*[\(RS\\_SOMEIPSD\\_00025\)](#page-12-0)*

transported using unicast. c*[\(RS\\_SOMEIPSD\\_00025\)](#page-12-0)*

1/2 CYCLIC\_OFFER\_DELAY or longer ago.

out. c*[\(RS\\_SOMEIPSD\\_00017,](#page-11-1) [RS\\_SOMEIPSD\\_00012\)](#page-9-2)*

1/2 CYCLIC\_OFFER\_DELAY ago.

narios and will go away in the future)

supported as option:

c*[\(RS\\_SOMEIPSD\\_00025\)](#page-12-0)*

<span id="page-47-5"></span>*[\(RS\\_SOMEIPSD\\_00017\)](#page-11-1)*

c*[\(RS\\_SOMEIPSD\\_00017\)](#page-11-1)*

<span id="page-47-3"></span>*[\(RS\\_SOMEIPSD\\_00017\)](#page-11-1)*

48 of 74

<span id="page-47-0"></span>**4.1.4.3 Shutdown Behavior**

**[PRS\_SOMEIPSD\_00429]** d When a client receives a Stop Offer Service entry all subscriptions for this service instance shall be deleted on the client side. c

**[PRS\_SOMEIPSD\_00430]** d When a client receives a Stop Offer Service entry, the client shall not send out Find Service entries but wait for Offer Service entry or change of status (application, network management, Ethernet link, or similar). c

**[PRS\_SOMEIPSD\_00431]** d When a client service instance of an ECU is in the Main Phase and is being stopped (i.e. the service instance is released), the SD shall send out Stop Subscribe Eventgroup entries for all subscribed Eventgroups. c

**[PRS\_SOMEIPSD\_00432]** d When the whole ECUs is being shut down Stop Offer Service entries shall be sent out for all service entries and Stop Subscribe Eventgroup

<span id="page-48-4"></span>**[PRS\_SOMEIPSD\_00433]** d In this section the state machines of the client and server

SOME/IP Service State Machine Server is shown in Figure [4.16](#page-49-1) c

— AUTOSAR CONFIDENTIAL —

Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

<span id="page-48-1"></span>*[\(RS\\_SOMEIPSD\\_00017\)](#page-11-1)*

<span id="page-48-2"></span>*[\(RS\\_SOMEIPSD\\_00017\)](#page-11-1)*

<span id="page-48-3"></span>*[\(RS\\_SOMEIPSD\\_00017\)](#page-11-1)*

<span id="page-48-0"></span>**4.1.4.4 State Machines**

<span id="page-48-5"></span>**[PRS\_SOMEIPSD\_00434]** d

*[\(RS\\_SOMEIPSD\\_00025\)](#page-12-0)*

49 of 74

are shown. c*[\(RS\\_SOMEIPSD\\_00025\)](#page-12-0)*

entries for Eventgroups. c*[\(RS\\_SOMEIPSD\\_00017\)](#page-11-1)*

service-status==down /clearAllTimers() send(StopOfferService)

**Not Ready**

if-status-changed [ifstatus!=up\_and\_configured]

**Timer set**

**Timer set**

ResetTimer()

receive(FindService) /waitAndSend(OfferService)

/clearAllTimers()

receive(FindService) /waitAndSend(OfferService)

Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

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

<span id="page-49-1"></span>**Figure 4.16: SOME/IP Service State Machine Server**

— AUTOSAR CONFIDENTIAL —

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

<span id="page-49-0"></span>**[PRS\_SOMEIPSD\_00435]** d

50 of 74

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

SOME/IP Service State Machine Client is shown in Figure [4.17](#page-50-1) c

<span id="page-50-1"></span>**Figure 4.17: SOME/IP Service State Machine Client**

In this section SOME/IP-SD in cases of errors (e.g. lost or corrupted packets) is discussed. This is also be understood as rationale for the mechanisms used and the

— AUTOSAR CONFIDENTIAL —

Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

<span id="page-50-0"></span>**4.1.4.5 SOME/IP-SD Mechanisms and Errors**

configuration possible.

51 of 74

*[\(RS\\_SOMEIPSD\\_00025\)](#page-12-0)*

Soft State Protocol: SOME/IP-SD was designed as soft state protocol, that means that entries come with a lifetime and need to be refreshed to stay valid (setting the TTL to

The Initial Wait Phase was introduced for two reasons: deskewing events of starting ECUs to avoid traffic bursts and allowing ECUs to collect multiple entries in SD mes-

The Repetition Phase was introduced to allow for fast synchronization of clients and servers. If the clients startup later, it will find the server very fast. And if the server starts up later, the client can be found very fast. The Repetition Phase increases the time between two messages exponentially to avoid that overload situtaions keep the

In the Main Phase the SD tries to stabilize the state and thus decreases the rate of packets by sending no Find Services anymore and only offers in the cyclic interval

SOME/IP-SD shall be configured to delay the answer to entries in multicast messages by the Request-Response-Delay. This is useful in large systems with many ECUs. When sending a SD message with many entries in it, a lot of answers from different ECUs arrive at the same time and put large stress on the ECU receiving all these

— AUTOSAR CONFIDENTIAL —

Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

the maximum value shall turn this off).

Initial Wait Phase:

Repetition Phase:

Main Phase:

(e.g. every 1s).

answers.

52 of 74

system from synchronization.

Request-Response-Delay:

sages.

<span id="page-52-1"></span>**Figure 4.18: SOME/IP-SD Error Handling**

— AUTOSAR CONFIDENTIAL —

Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

<span id="page-52-0"></span>**4.1.4.6 Error Handling**

53 of 74

Figure [4.18](#page-52-1) shows a simplified process for the error handling of incoming SOME/IP-SD

**[PRS\_SOMEIPSD\_00124]** d For error handling of incoming SOME/IP-SD messages, Execute the checks described in ([\[PRS\\_SOMEIPSD\\_00125\]](#page-53-1), [\[PRS\\_SOMEIPSD\\_00126\]](#page-53-2), [\[PRS\\_SOMEIPSD\\_00127\]](#page-53-3), [\[PRS\\_SOMEIPSD\\_00128\]](#page-53-4), [\[PRS\\_SOMEIPSD\\_00129\]](#page-53-5), [\[PRS\\_SOMEIPSD\\_00803\]](#page-53-8), [\[PRS\\_SOMEIPSD\\_00130\]](#page-53-6), [\[PRS\\_SOMEIPSD\\_00131\]](#page-53-7), [\[PRS\\_SOMEIPSD\\_00132\]](#page-54-5)). If at least one of these

• Answer with a Subscribe Eventgroup NACK, if the original entry was a Subscribe

<span id="page-53-1"></span>**[PRS\_SOMEIPSD\_00125]** d Check that at least enough bytes for an empty SOME/IP-SD message are present, i.e the message is at least 12 Bytes long. c

**[PRS\_SOMEIPSD\_00126]** d Check if the Service ID is known c

**[PRS\_SOMEIPSD\_00127]** d Check if the Instance ID of this Service ID is known c

**[PRS\_SOMEIPSD\_00128]** d Check if the Major Version of this Service Instance is

**[PRS\_SOMEIPSD\_00129]** d Check if the Eventgroup ID of the Service Instance with Major Version is known (only applicable for eventgroup entries) c

**[PRS\_SOMEIPSD\_00803]** d Check that the length of the Entries Array has a valid size.

<span id="page-53-6"></span>**[PRS\_SOMEIPSD\_00130]** d Check if the referenced Options exist in the options array

— AUTOSAR CONFIDENTIAL —

Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

• if number of opt1 equals 0, the Index 1st options also equals 0

• if number of opt2 equals 0, the Index 2nd options also equals 0

• Ignore, if the original entry was not a Subscribe Eventgroup entry

<span id="page-53-0"></span>messages.

checks fails, you need to:

Eventgroup entry

c*[\(RS\\_SOMEIPSD\\_00019\)](#page-12-3)*

<span id="page-53-2"></span>*[\(RS\\_SOMEIPSD\\_00019\)](#page-12-3)*

<span id="page-53-3"></span>*[\(RS\\_SOMEIPSD\\_00019\)](#page-12-3)*

<span id="page-53-4"></span>*[\(RS\\_SOMEIPSD\\_00019\)](#page-12-3)*

<span id="page-53-8"></span>*[\(RS\\_SOMEIPSD\\_00019\)](#page-12-3)*

c*[\(RS\\_SOMEIPSD\\_00019\)](#page-12-3)*

and are syntactically ok:

• Option Type is known

• Option is valid for entry

<span id="page-53-7"></span>c*[\(RS\\_SOMEIPSD\\_00019\)](#page-12-3)*

54 of 74

• Option Length is consistent

• Length of Options Array is consistent

• Endpoint Options with valid L4-Protocol field

<span id="page-53-5"></span>known c*[\(RS\\_SOMEIPSD\\_00019\)](#page-12-3)*

**[PRS\_SOMEIPSD\_00131]** d Check if the TCP connection is already present (only applicable, if TCP is configured for Eventgroup and Subscribe Eventgroup entry was re-

<span id="page-54-5"></span>**[PRS\_SOMEIPSD\_00132]** d Check if enough resources are left (e.g. Socket Connec-

Besides SOME/IP other communication protocols are used within the vehicle; e.g. for Network Management, Diagnosis, or Flash Updates. Such communication protocols

**[PRS\_SOMEIPSD\_00437]** d For Non-SOME/IP protocols (the application protocol itself doesn't use SOME/IP but it is published over SOME/IP SD) a special Service-ID shall be used and further information shall be added using the configuration option:

• Instance-ID shall be used as described for SOME/IP services and eventgroups.

• The Configuration Option shall be added and shall contain exactly one entry with key "otherserv" and a configurable non-empty value that is determined by the

<span id="page-54-2"></span>**[PRS\_SOMEIPSD\_00438]** d SOME/IP services shall not use the otherserv-string in

<span id="page-54-3"></span>**[PRS\_SOMEIPSD\_00439]** d For Find Service/Offer Service/Request Service entries the otherserv-String shall be used when announcing non-SOME/IP service instances.

Example for an invalid otherserv-string: "otherserv=". c*[\(RS\\_SOMEIPSD\\_00004\)](#page-7-1)*

— AUTOSAR CONFIDENTIAL —

Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

<span id="page-54-1"></span>might need to communicate a service instance or have eventgroups as well.

<span id="page-54-0"></span>**4.1.5 Announcing non-SOME/IP protocols with SOME/IP-SD**

• Service-ID shall be set to 0xFFFE (reserved)

the Configuration Option. c*[\(RS\\_SOMEIPSD\\_00004\)](#page-7-1)*

Example for an invalid otherserv-string: "otherserv".

Example for valid otherserv-string: "otherserv=internaldiag".

ceived) c*[\(RS\\_SOMEIPSD\\_00019\)](#page-12-3)*

tions) c*[\(RS\\_SOMEIPSD\\_00019\)](#page-12-3)*

system department.

c*[\(RS\\_SOMEIPSD\\_00004\)](#page-7-1)*

c*[\(RS\\_SOMEIPSD\\_00004\)](#page-7-1)*

55 of 74

<span id="page-54-4"></span>**[PRS\_SOMEIPSD\_00440]** d

Message Type [8 bit] =0x02

Index 2nd options =0

TTL =3600 (search is valid for 1h)

> Index 2nd options =0

TTL =3 (offer is valid for 3 seconds)

> Type =0x04 (IPv4 Endpoint)

> > Type =0x01 (Config)

Example:

56 of 74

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

— AUTOSAR CONFIDENTIAL —

Request ID (Client ID / Session ID) [32 bit]

Length of Entries Array in Bytes [32 bit] =0x0000 0020 (32)

> Minor Version =0xFFFF FFFF (any)

Length of Options Array in Bytes = 0x0000 0028 (40)

IPv4-Address = 192.168.0.1

[0x16]otherserv=internaldiag [0]

**Figure 4.19: SOME/IP-SD Example PDU for Non-SOME/IP-SD**

Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

Minor Version =0x00000032

Length [32 bit] = 0x0000 005 C (92)

Message ID (Service ID / Method ID) [32 bit] (= 0xFFFF 8100 )

0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30 31 bit offset

AUTOSAR FO Release 1.4.0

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

<span id="page-56-0"></span>**4.1.6 Publish/Subscribe with SOME/IP and SOME/IP-SD**

<span id="page-56-1"></span>events and fields.

<span id="page-56-3"></span>*[RS\\_SOMEIPSD\\_00016\)](#page-11-0)*

are lost. c*[\(RS\\_SOMEIPSD\\_00015\)](#page-10-2)*

<span id="page-56-5"></span>*[\(RS\\_SOMEIPSD\\_00015\)](#page-10-2)*

57 of 74

Note: In contrast to the SOME/IP request/response mechanism there may be cases in which a client requires a set of parameters from a server, but does not want to request that information each time it is required. These are called notifications and concern

**[PRS\_SOMEIPSD\_00443]** d All clients needing events and/or notification events shall register using the SOME/IP-SD at run-time with a server. c*[\(RS\\_SOMEIPSD\\_00013,](#page-10-0)*

The Notification Interaction sequence is as shown below.

Client Server

SOME/IP-SD: SubscribeEventgroup ()

SOME/IP-SD: SubscribeEventgroupAck ()

SOME/IP: Event() SOME/IP: Event()

SOME/IP: Event() SOME/IP: Event()

**Figure 4.20: Notification interaction**

**[PRS\_SOMEIPSD\_00446]** d With the SOME/IP-SD entry Offer Service the server offers to push notifications to clients; thus, it shall be used as trigger for Subscriptions. c*[\(RS\\_SOMEIPSD\\_00013,](#page-10-0) [RS\\_SOMEIPSD\\_00014,](#page-10-1) [RS\\_SOMEIPSD\\_00015,](#page-10-2)*

**[PRS\_SOMEIPSD\_00449]** d Each client shall respond to a SOME/IP-SD Offer Service entry from the server with a SOME/IP-SD Subscribe Eventgroup entry as long as the

If the client is able to reliably detect the reboot of the server using the SOME/IP-SD messages reboot flag, the client may choose to only answer Offer Service messages after the server reboots if configured to do so (TTL set to maximum value). The client make sure that this works reliable even when the SOME/IP-SD messages of the server

<span id="page-56-4"></span>**[PRS\_SOMEIPSD\_00703]** d The client shall explicitly request Initial Events by setting the Initial Data Requested Flag, if it has no active subscription to the Eventgroup. c

— AUTOSAR CONFIDENTIAL —

Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

client is still interested in receiving the notifications/events of this eventgroup.

<span id="page-56-2"></span>This feature is comparable but NOT identical to the MOST notification mechanism.

*[RS\\_SOMEIPSD\\_00014,](#page-10-1) [RS\\_SOMEIPSD\\_00015,](#page-10-2) [RS\\_SOMEIPSD\\_00016\)](#page-11-0)*

**[PRS\_SOMEIPSD\_00704]** d If the client sends out additional Subscribe Eventgroup entries and the TTL of the previous Subscribe has not expired, then the client shall not

Reasons for the client to explicitly request Initial Events include but are not limited to:

• The client has seen a link-down/link-up after the last Subscribe Eventgroup entry.

• The client has not received a Subscribe Eventgroup Ack after the last regular

<span id="page-57-1"></span>**[PRS\_SOMEIPSD\_00570]** d If the client subscribes to two or more eventgroups including one or more identical events or fields, the server shall not send duplicated events or notification events for the field. This does mean regular events and not initial events.

Publish/Subscribe with link loss at client is as shown in Figure [4.21](#page-58-2) c

— AUTOSAR CONFIDENTIAL —

Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

request Initial Events. c*[\(RS\\_SOMEIPSD\\_00015,](#page-10-2) [RS\\_SOMEIPSD\\_00020\)](#page-12-4)*

• The client has detected a Reboot of the Server of this Services

• The client is currently not subscribed to the Eventgroup.

Subscribe Eventgroup

c*[\(RS\\_SOMEIPSD\\_00015\)](#page-10-2)*

*[\(RS\\_SOMEIPSD\\_00015\)](#page-10-2)*

58 of 74

<span id="page-57-0"></span>**[PRS\_SOMEIPSD\_00450]** d

<span id="page-58-2"></span>**Figure 4.21: Publish/Subscribe with link loss at client (figure ignoring timings)**

Note: The server sending Offer Service entries as implicit Publishes has to keep state of Subscribe Eventgroup messages for this eventgroup instance in order to know if

**[PRS\_SOMEIPSD\_00452]** d A client shall deregister from a server by sending a SOME/IP-SD Subscribe Eventgroup message with TTL=0 (Stop Subscribe Eventgroup see [\[PRS\\_SOMEIPSD\\_00389\]](#page-42-4)). c*[\(RS\\_SOMEIPSD\\_00017,](#page-11-1) [RS\\_SOMEIPSD\\_00020\)](#page-12-4)*

Publish/Subscribe Registration/Deregistration behavior is as shown in Figure [4.22](#page-59-2) c

— AUTOSAR CONFIDENTIAL —

Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

<span id="page-58-1"></span>notifications/events have to be sent.

*[\(RS\\_SOMEIPSD\\_00015,](#page-10-2) [RS\\_SOMEIPSD\\_00017\)](#page-11-1)*

<span id="page-58-0"></span>**[PRS\_SOMEIPSD\_00453]** d

59 of 74

SubscribeEventgroup()

SubscribeEventgroupAck + Events()

Event()

updateRegistration()

updateRegistration()

updateRegistration()

Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

Event()

Client 1 Server Client 2

OfferService() OfferService()

Event() Event() Event() Event()

<span id="page-59-2"></span>**Figure 4.22: Publish/Subscribe Registration/Deregistration behavior (figure ignoring**

<span id="page-59-1"></span>**[PRS\_SOMEIPSD\_00454]** d The SOME/IP-SD on the server shall delete the subscription, if a relevant SOME/IP error occurs after sending an event or notification event. c

The error includes but is not limited to not being able to reach the communication

Publish/Subscribe with link loss at server is as shown in Figure [4.23](#page-60-3) c

— AUTOSAR CONFIDENTIAL —

SubscribeEventgroup()

StopSubscribeEventgroup()

*[\(RS\\_SOMEIPSD\\_00017,](#page-11-1) [RS\\_SOMEIPSD\\_00019\)](#page-12-3)*

*[\(RS\\_SOMEIPSD\\_00013,](#page-10-0) [RS\\_SOMEIPSD\\_00015\)](#page-10-2)*

<span id="page-59-0"></span>partner and errors of the TCP connection.

**[PRS\_SOMEIPSD\_00457]** d

SubscribeEventgroupAck + Events()

 **sd SEQ-Registration-Deregistration**

**timings)**

60 of 74

Server Client

OfferService()

SubscribeEventgroup()

SubscribeEventgroupAck + Events()

OfferService() [Session ID=1, Reboot=1] SubscribeEventgroup()

SubscribeEventgroupAck + Events()

<span id="page-60-3"></span>**Figure 4.23: Publish/Subscribe with link loss at server (figure ignoring timings)**

<span id="page-60-0"></span>**[PRS\_SOMEIPSD\_00461]** d The client shall open a TCP connection to the server before sending the Subscribe Eventgroup entry if the Service is offered over TCP and the client requests an Eventgroup over TCP according to the configuration. c

**[PRS\_SOMEIPSD\_00462]** d After a client has sent a Subscribe Eventgroup entry the

<span id="page-60-2"></span>**[PRS\_SOMEIPSD\_00463]** d The client shall wait for the Subscribe Eventgroup Ack entry acknowledging a Subscribe Eventgroup entry. If this Subscribe Eventgroup Ack entry does not arrive before the next Subscribe Eventgroup entry is sent, the client

• If the "Explicit Initial Data Control Flag of the Server is set to 0, send a Stop Subscribe Eventgroup entry and a Subscribe Eventgroup entry in the same SOME/IP-

SD message the Subscribe Eventgroup entry would have been sent with.

— AUTOSAR CONFIDENTIAL —

Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

server shall send a Subscribe Eventgroup Ack entry. c*[\(RS\\_SOMEIPSD\\_00015\)](#page-10-2)*

updateRegistration()

deleteRegistrations()

updateRegistration()

linkDown()

linkUp()

 **sd SEQ-LinkLossServ er**

No registration.

<span id="page-60-1"></span>*[\(RS\\_SOMEIPSD\\_00015\)](#page-10-2)*

shall do the following:

61 of 74

AUTOSAR FO Release 1.4.0

Reboot detected!

• If the "Explicit Initial Data Control Flag of the Server is set to 1, set the Initial Data

This behavior exists to cope with short durations of communication loss, so new Initial

**[PRS\_SOMEIPSD\_00577]** d The requirement [\[PRS\\_SOMEIPSD\\_00463\]](#page-60-2) shall not be applied to Offer Service entries that are a reaction to Find Service entries. This means that the Subscribe Eventgroup Ack entry of a Subscribe Eventgroup entry that was triggered by a unicast Offer Service entry is not monitored as well as upon a unicast Offer Service entry the Stop Subscribe Eventgroup entry/Subscribe Eventgroup entry

If a client sends a Subscribe Eventgroup entry as a reaction to a unicast offer, and a multicast offer arrives immediately after that but before the the Subscribe Eventgroup Ack entry could be sent by the server and received, the client shall not complain (i.e.

This behavior exists to cope with short durations of communication loss. The receiver of a Stop Subscribe Eventgroup and Subscribe Eventgroup combination would sent

<span id="page-61-4"></span>**[PRS\_SOMEIPSD\_00464]** d If the initial value is of concern - i.e. for fields - and the client has the Explicit Initial Data Control Flag (in the SOME/IP-SD header) set to 0, the server shall send the first notifications/events (i.e. initial events) immediately after

<span id="page-61-7"></span>**[PRS\_SOMEIPSD\_00822]** d If the server receives a Subscribe Eventgroup entry with the Explicit Initial Data Control Flag (in the SOME/IP-SD header) set to 1, the server shall send notifications/events (i.e. initial events) immediately after sending the Sub-

<span id="page-61-8"></span>**[PRS\_SOMEIPSD\_00823]** d The client shall repeat the Subscribe Eventgroup entry, if it did not receive the notifications/events in a configurable timeout independent of the

<span id="page-61-5"></span>**[PRS\_SOMEIPSD\_00465]** d It is not allowed to send initial values of events upon sub-

<span id="page-61-0"></span>**[PRS\_SOMEIPSD\_00120]** d The event messages of field notifiers shall be sent on

<span id="page-61-1"></span>**[PRS\_SOMEIPSD\_00121]** d If a subscription was already valid and is updated by a Subscribe Eventgroup entry, no initial events shall be sent. c*[\(RS\\_SOMEIPSD\\_00015\)](#page-10-2)*

<span id="page-61-2"></span>**[PRS\_SOMEIPSD\_00122]** d Receiving Stop Subscribe / Subscribe combinations trig-

— AUTOSAR CONFIDENTIAL —

Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

Stop Subscribe/Subscribe) about a not yet received acknowledgement.

out Initial Events to lower the effects of the loss of messages.

scribe Eventgroup Ack. c*[\(RS\\_SOMEIPSD\\_00015\)](#page-10-2)*

sending the Subscribe Eventgroup Ack. c*[\(RS\\_SOMEIPSD\\_00015\)](#page-10-2)*

setting of the Explicit Initial Data Control Flag. c*[\(RS\\_SOMEIPSD\\_00015\)](#page-10-2)*

scriptions (pure event and not field). c*[\(RS\\_SOMEIPSD\\_00015\)](#page-10-2)*

<span id="page-61-3"></span>ger initial events of field notifiers. c*[\(RS\\_SOMEIPSD\\_00015\)](#page-10-2)*

subscriptions (field and not pure event). c*[\(RS\\_SOMEIPSD\\_00015\)](#page-10-2)*

Requested Flag of the next Subscribe Eventgroup Entry to 1.

<span id="page-61-6"></span>Events are triggered to lower the effects of the loss of messages.

c*[\(RS\\_SOMEIPSD\\_00015\)](#page-10-2)* **Note:**

is not sent. c*[\(RS\\_SOMEIPSD\\_00015\)](#page-10-2)*

**Rationale:**

**Note:**

62 of 74

ServiceDown ServiceUp

receive(SubscribeEventgroup) /send(SubscribeEventgroupAck)

**[PRS\_SOMEIPSD\_00123]** d The initial events shall be sent after the Subscribe Event-

Publish/Subscribe State Diagram (server behavior for unicast eventgroups) is as shown in Figure [4.24](#page-62-4) c*[\(RS\\_SOMEIPSD\\_00015,](#page-10-2) [RS\\_SOMEIPSD\\_00016\)](#page-11-0)*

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

<span id="page-62-4"></span>**Figure 4.24: Publish/Subscribe State Diagram (server behavior for unicast eventgroups)**

<span id="page-62-2"></span>**[PRS\_SOMEIPSD\_00571]** d If a client subscribes to different eventgroups of the same Service Instance that all include the same field in different SOME/IP-SD messages, the Server shall send out the initial events for this field for every subscription separately. c

**[PRS\_SOMEIPSD\_00572]** d If a client subscribes to different eventgroups of the same Service Instance that all include the same field in the same SOME/IP-SD message, the Server may choose to not send out the initial event for this field more than once. c

This means the Server can optimize by sending the initial events only once, if supported

— AUTOSAR CONFIDENTIAL —

Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

AUTOSAR:

group Ack. c*[\(RS\\_SOMEIPSD\\_00015\)](#page-10-2)*

**stm Service Discovery Eventgroup Pub/Sub (Unicast)**

[Service==Down]

[Service==Up]

<span id="page-62-0"></span>**[PRS\_SOMEIPSD\_00466]** d

Initial

<span id="page-62-3"></span>*[\(RS\\_SOMEIPSD\\_00015\)](#page-10-2)*

*[\(RS\\_SOMEIPSD\\_00015\)](#page-10-2)*

**[PRS\_SOMEIPSD\_00467]** d

<span id="page-62-1"></span>by its architecture.

**Note:**

63 of 74

AUTOSAR FO Release 1.4.0

OfferService is implicit PublishEventgroup

ServiceDown

ServiceUp

Publish/Subscribe State Diagram (server behavior for multicast eventgroups) is as shown in Figure [4.25](#page-63-1) c*[\(RS\\_SOMEIPSD\\_00015,](#page-10-2) [RS\\_SOMEIPSD\\_00016\)](#page-11-0)*

**Ev entgroup\_PubSub (Multicast Ev entgroup)**

**Service Down**

**Service Up**

/enableEvents() SubscriptionCounter++ send(SubscribeEventgroupAck)

• enableEvents = enableTxRoutingGroup • disableEvents = disableTxRoutingGroup

<span id="page-63-1"></span>**Figure 4.25: Publish/Subscribe State Diagram (server behavior for multicast event-**

— AUTOSAR CONFIDENTIAL —

Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

AUTOSAR:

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

64 of 74

<span id="page-63-0"></span>**[PRS\_SOMEIPSD\_00468]** d

AUTOSAR FO Release 1.4.0

OfferService is implicit PublishEventgroup

receive(SubscribeEventgroup) [UnicastLimit>SubscriptionCounter] /SubscriptionCounter++ send(SubscribeEventgroupAck)

> TTL\_expired [SubscriptionCounter>1] /SubscriptionCounter--

receive(SubscribeEventgroup) [SubscriptionCounter>=UnicastLimit] /SubscriptionCounter++ send(SubscribeEventgroupAck) switchToMulticastEvents()

receive(StopSubscribeEventgroup) [SubscriptionCounter>1] /SubscriptionCounter--

Publish/Subscribe State Diagram (server behavior for adaptive unicast/multicast eventgroups) is as shown in Figure [4.26](#page-64-2) c*[\(RS\\_SOMEIPSD\\_00015,](#page-10-2) [RS\\_SOMEIPSD\\_00016\)](#page-11-0)*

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

<span id="page-64-1"></span>**[PRS\_SOMEIPSD\_00134]** d SOME/IP-SD shall support automated switching from unicast to multicast if a configured threshold of the numbers of subscribers was reached.

<span id="page-64-0"></span>**[PRS\_SOMEIPSD\_00470]** d SOME/IP SD Protocol shall support implicit configuration of communication endpoints and registrations of subscribers. These shall be

— AUTOSAR CONFIDENTIAL —

receive(SubscribeEventgroup) /SubscriptionCounter++

receive(StopSubscribeEventgroup) [SubscriptionCounter>UnicastLimit+1]

receive(StopSubscribeEventgroup) [SubscriptionCounter==1] /SubscriptionCounter- disableEvents()

receive(SubscribeEventgroup) [UnicastLimit>0] /enableEvents() SubscriptionCounter++ send(SubscribeEventgroupAck)

AUTOSAR:

Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

TTL\_expired

• enableEvents = enableTxRoutingGroup • disableEvents = disableTxRoutingGroup

[SubscriptionCounter==UnicastLimit+1] /switchToUnicastEvents() SubscriptionCounter--

receive(StopSubscribeEventgroup) [SubscriptionCounter==UnicastLimit+1] /switchToUnicastEvents() SubscriptionCounter--

 **stm Serv ice Discov ery Ev entgroup Pub/Sub (Unicast to Multicast)**

**Not Subscribed**

[Service==Up]

**Subscribed (Multicast)**

receive(StopSubscribeEventgroup) [SubscriptionCounter==1 && UnicastLimit==0] /SubscriptionCounter- disableMulticastEvents()

<span id="page-64-2"></span>Receiving SubscribeEventgroup triggers sendInitialEvents

c*[\(RS\\_SOMEIPSD\\_00025,](#page-12-0) [RS\\_SOMEIPSD\\_00016\)](#page-11-0)*

Initial

TTL\_expired

**ticast eventgroups)**

65 of 74

[SubscriptionCounter==1 && UnicastLimit==0] /SubscriptionCounter- disableMulticastEvents()

Initial **Serv ice Down**

[Service==Down]

AUTOSAR FO Release 1.4.0

**Subscribed (Unicast)**

based on static configurations and not use any SD messages on the network. c

Depending on the project the use case can exist to use services based on a static configuration where no Service Discovery takes place on the network at all. In such cases of implicit registrations, there are no find or subscribe messages exchanged but the services can be used out of the box. Such preconfigurations are not part of SOME/IP or SOME/IP SD. Hence, their configuration and implementation is project

**[PRS\_SOMEIPSD\_00472]** d The following entries shall be transported by unicast only:

<span id="page-65-0"></span>**4.1.7 Reserved and special identifiers for SOME/IP and SOME/IP-SD.**

In this chapter an overview of reserved and special identifiers are shown.

0xFFFE Reserved for announcing non-SOME/IP service instances.

<span id="page-65-2"></span>**[PRS\_SOMEIPSD\_00515]** d Reserved and special Service-IDs: Table [4.2](#page-65-5) c

0xFF40 - 0xFF5F 0xFF5F Reserved for ECU Internal Communication (Tier-1 proprietary)

0xFFFF SOME/IP and SOME/IP-SD special service (Magic Cookie, SOME/IP-

**Table 4.2: Reserved and Special Service-IDs**

<span id="page-65-3"></span>**[PRS\_SOMEIPSD\_00516]** d Reserved and special Instance-IDs: Table [4.3](#page-65-6) c

**Table 4.3: Reserved and Special Instance-IDs**

— AUTOSAR CONFIDENTIAL —

Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

*[\(RS\\_SOMEIPSD\\_00025,](#page-12-0) [RS\\_SOMEIPSD\\_00015\)](#page-10-2)*

**Note:**

<span id="page-65-1"></span>specific.

• Subscribe Eventgroup

c*[\(RS\\_SOMEIPSD\\_00015\)](#page-10-2)*

*[\(RS\\_SOMEIPSD\\_00025\)](#page-12-0)*

*[\(RS\\_SOMEIPSD\\_00025\)](#page-12-0)*

<span id="page-65-4"></span>66 of 74

<span id="page-65-6"></span>**Instance-ID Description** 0x0000 Reserved 0xFFFF All Instances

• Stop Subscribe Eventgroup

• Subscribe Eventgroup Ack

• Subscribe Eventgroup Nack

<span id="page-65-5"></span>**Service-ID Description** 0x0000 Reserved

0xFF00 - 0xFF1F Reserved for Testing at OEM 0xFF20 - 0xFF3F Reserved for Testing at Tier-1

SD, ...).

**[PRS\_SOMEIPSD\_00517]** d Reserved and special Method-IDs/Event-IDs: Table [4.4](#page-66-3) c

**Table 4.4: Reserved and Special Method/Event-IDs**

<span id="page-66-2"></span>**[PRS\_SOMEIPSD\_00531]** d Reserved eventgroup-IDs: Table [4.5](#page-66-4) c

**Table 4.5: Reserved Eventgroup-IDs**

<span id="page-66-0"></span>**[PRS\_SOMEIPSD\_00519]** d Method-IDs and Event-IDs of Service 0xFFFF: Table [4.6](#page-66-5)

**Table 4.6: Method-IDs and Event-IDs of Service 0xFFFF**

<span id="page-66-1"></span>**[PRS\_SOMEIPSD\_00520]** d Besides "otherserv" other names are supported by the configuration option. The following list gives an overview of the reserved names: Ta-

**Table 4.7: Reserved Names**

— AUTOSAR CONFIDENTIAL —

Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

*[\(RS\\_SOMEIPSD\\_00025\)](#page-12-0)*

*[\(RS\\_SOMEIPSD\\_00025\)](#page-12-0)*

c*[\(RS\\_SOMEIPSD\\_00025\)](#page-12-0)*

ble [4.7](#page-66-6) c*[\(RS\\_SOMEIPSD\\_00025\)](#page-12-0)*

<span id="page-66-6"></span>**Name Description**

<span id="page-66-5"></span>**Method-ID/Event-**

**ID**

67 of 74

<span id="page-66-4"></span>Eventgroup-ID Description 0x0000 Reserved 0xFFFF All Eventgroups

**Description**

0x0000 SOME/IP Magic Cookie Messages 0x8000 SOME/IP Magic Cookie Messages 0x8100 SOME/IP-SD messages (events)

hostname Used to name a host or ECU.

otherserv Used for non-SOME/IP Services.

servicename Used to name a service.

instancename Used to name an instance of a service.

<span id="page-66-3"></span>**Method-ID Description** 0x0000 Reserved 0x7FFF Reserved 0x8000 Reserved 0xFFFF Reserved

<span id="page-67-0"></span>**5 Configuration Parameters**

**Name Description**

68 of 74

REPETITIONS\_BASE\_DELAY Duration of delay for repetitions.

The Following chapter summarizes all the configuration parameters that are used.

INITIAL\_DELAY\_MIN Minimum duration to delay randomly the transmission of a message. INITIAL\_DELAY\_MAX Maximum duration to delay randomly the transmission of a message.

REPETITIONS\_MAX Configuration for the maximum number of repetitions. REQUEST\_RESPONSE\_DELAY The Service Discovery shall delay answers using this configuration item.

**Table 5.1: Configuration Parameters**

— AUTOSAR CONFIDENTIAL —

Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

CYCLIC\_OFFER\_DELAY Interval between cyclic offers in the main phase. SD\_PORT is a UDP Port for SD Messages (30490 as default). SD\_MULTICAST\_IP address which shall be used by the SD multicast mes-

sages.

<span id="page-68-0"></span>**6 Protocol Usage**

**Note:**

cases.

<span id="page-68-3"></span>feature set.

• Find Service

• Offer Service

IPv4 is required:

69 of 74

• Stop Offer Service

• Subscribe Eventgroup

• IPv4 Endpoint Option

• IPv4 Multicast Option

• Configuration Option

• Stop Subscribe Eventgroup

• Subscribe Eventgroup Ack

• Subscribe Eventgroup Nack

<span id="page-68-1"></span>**6.1 Security Considerations for SOME/IP-SD Options**

This means that only Clients and Servers in the same subset are accesible.

referencing those options. c*[\(RS\\_SOMEIPSD\\_00025\)](#page-12-0)*

<span id="page-68-2"></span>**6.2 Mandatory Feature Set and Basic Behavior**

<span id="page-68-5"></span>**[PRS\_SOMEIPSD\_00656]** d Received SOME/IP-SD messages shall be checked that the IP Addresses received in Endpoint options and SD Endpoint options are topological correct (reference IP Addresses in the IP subnet for which SOME/IP-SD is used) and shall ignore IP Addresses that are not topological correct as well as the entries

In this section the mandatory feature set of the Service Discovery and the relevant configuration constraints are discussed. This allow for bare minimum implementations without optional or informational features that might not be required for current use

The following information is defined as compliance check list(s). If a feature is not implemented, the implementation is considered not to comply to SOME/IP-SDs basic

c*[\(RS\\_SOMEIPSD\\_00008,](#page-8-1) [RS\\_SOMEIPSD\\_00013,](#page-10-0) [RS\\_SOMEIPSD\\_00014,](#page-10-1)*

**[PRS\_SOMEIPSD\_00497]** d The following option types shall be implemented, when

— AUTOSAR CONFIDENTIAL —

Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

<span id="page-68-4"></span>*[RS\\_SOMEIPSD\\_00015,](#page-10-2) [RS\\_SOMEIPSD\\_00017,](#page-11-1) [RS\\_SOMEIPSD\\_00007\)](#page-8-2)*

**[PRS\_SOMEIPSD\_00496]** d The following entry types shall be implemented:

• IPv4 SD Endpoint Option (receiving at least)

c*[\(RS\\_SOMEIPSD\\_00025,](#page-12-0) [RS\\_SOMEIPSD\\_00007\)](#page-8-2)*

• IPv6 SD Endpoint Option (receiving at least)

c*[\(RS\\_SOMEIPSD\\_00025,](#page-12-0) [RS\\_SOMEIPSD\\_00007\)](#page-8-2)*

is required:

• IPv6 Endpoint Option

• IPv6 Multicast Option

• Configuration Option

Nack using unicast.

<span id="page-69-2"></span>*[RS\\_SOMEIPSD\\_00007\)](#page-8-2)*

on the Client side:

70 of 74

ing events based on Multicast.

on the Server side:

<span id="page-69-0"></span>**[PRS\_SOMEIPSD\_00498]** d The following option types shall be implemented, if IPv6

<span id="page-69-1"></span>**[PRS\_SOMEIPSD\_00500]** d The following behaviors/reactions shall be implemented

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

c*[\(RS\\_SOMEIPSD\\_00013,](#page-10-0) [RS\\_SOMEIPSD\\_00008,](#page-8-1) [RS\\_SOMEIPSD\\_00014,](#page-10-1) [RS\\_SOMEIPSD\\_00015,](#page-10-2) [RS\\_SOMEIPSD\\_00017,](#page-11-1) [RS\\_SOMEIPSD\\_00025,](#page-12-0)*

**[PRS\_SOMEIPSD\_00501]** d The following behaviors/reactions shall be implemented

• The Client shall stop finding a service if the regular Offer Service arrives.

— AUTOSAR CONFIDENTIAL —

Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

• The Client shall find services using a Find Service entry and Multicast (on the multicast address defined by SD\_MULTICAST\_IP) only in the repetition phase.

• The Server does not need to answer a Find Service in the Repetition Phase.

• The Client shall react to the Servers Offer Service with a unicast SD message that includes all Subscribe Eventgroups of the services offered in the message of

• The Client shall interpret and react to the Subscribe Eventgroup Ack and Sub-

c*[\(RS\\_SOMEIPSD\\_00008,](#page-8-1) [RS\\_SOMEIPSD\\_00015,](#page-10-2) [RS\\_SOMEIPSD\\_00025,](#page-12-0)*

**[PRS\_SOMEIPSD\_00502]** d The following behavior and configuration constraints shall

• The Client shall be able handle Eventgroups if only the TTL of the SD Timings is specified. This means that of all the timings for the Initial Wait Phase, the Repetition Phase, and the Main Phase only TTL is configured. This means the

• The Client shall answer to an Offer Service with a Subscribe Eventgroup even without configuration of the Request-Response-Delay, meaning it should not wait

c*[\(RS\\_SOMEIPSD\\_00025,](#page-12-0) [RS\\_SOMEIPSD\\_00020,](#page-12-4) [RS\\_SOMEIPSD\\_00024,](#page-12-5)*

**[PRS\_SOMEIPSD\_00503]** d The Client and Server shall implement the Reboot Detection as specified in this document and react accordingly. This includes but is not limited

• Keeping a Session ID counter only used for sending Multicast SD messages.

• Understanding Session ID and Reboot Flag according to this specification.

• Detecting reboot based on this specification and reaction accordingly.

• Keeping Session ID counters for every Unicast relation for sending Unicast SD

• Keeping a Multicast Session ID counter per ECU that exchanges Multicast SD

• Keeping a Unicast Session ID counter per ECU that exchanges Unicast SD mes-

• Correctly interpreting the IPv4 and IPv6 SD Endpoint Options in regard to Reboot

<span id="page-70-2"></span>**[PRS\_SOMEIPSD\_00504]** d The Client and Server shall implement the "Endpoint Han-

— AUTOSAR CONFIDENTIAL —

Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

• Setting Session ID and Reboot Flag according to this specification.

the Server that the client currently wants to subscribe to.

scribe Eventgroup Nack as specified in this document.

client shall only react on the Offer Service by the Server.

<span id="page-70-0"></span>*[RS\\_SOMEIPSD\\_00007\)](#page-8-2)*

be supported by the Client:

<span id="page-70-1"></span>*[RS\\_SOMEIPSD\\_00007\)](#page-8-2)*

messages.

Detection.

71 of 74

messages with this ECU.

c*[\(RS\\_SOMEIPSD\\_00018,](#page-11-2) [RS\\_SOMEIPSD\\_00007\)](#page-8-2)*

dling for Service and Events". This includes but is not limited to:

sages with this ECU.

to:

but answer instantaneously.

• Adding 1 Endpoint Option UDP to an Offer Services if UDP is needed.

• Adding 1 Endpoint Option TCP to an Offer Service if TCP is needed.

required.

required.

are required.

<span id="page-71-3"></span>*[RS\\_SOMEIPSD\\_00007\)](#page-8-2)*

the following is required:

72 of 74

different Major Versions.

ported as described above.

tion of these Endpoint and Multicast Options.

*[RS\\_SOMEIPSD\\_00015,](#page-10-2) [RS\\_SOMEIPSD\\_00007\)](#page-8-2)*

<span id="page-71-2"></span>different incompatible versions of the same service.

<span id="page-71-0"></span>**6.3 Migration and Compatibility**

of the Address and Port number in the outer layers.

<span id="page-71-1"></span>**6.3.1 Supporting multiple versions of the same service.**

shall use the Major Version as 0xFF (all versions).

• The client shall subscribe to events of the service version it needs.

• Adding 1 Endpoint Option UDP to Subscribe Eventgroup if events over UDP are

• Adding 1 Endpoint Option TCP to Subscribe Eventgroup if events over TCP are

• Adding 1 Multicast Option UDP to Subscribe Eventgroup Ack if multicast events

• Understanding and acting according to the Endpoint and Multicast Options trans-

• Overwriting preconfigured values (e.g. IP Addresses and Ports) with the informa-

• Interpreting incoming IPv4 and IPv6 Endpoint Options as SD endpoints instead

c*[\(RS\\_SOMEIPSD\\_00025,](#page-12-0) [RS\\_SOMEIPSD\\_00013,](#page-10-0) [RS\\_SOMEIPSD\\_00015,](#page-10-2)*

**[PRS\_SOMEIPSD\_00821]** d The Client and Server shall implement the explicit requesting of Initial Events. c*[\(RS\\_SOMEIPSD\\_00025,](#page-12-0) [RS\\_SOMEIPSD\\_00013,](#page-10-0)*

In order to support migrations scenarios ECUs shall support serving as well as using

**[PRS\_SOMEIPSD\_00512]** d In order to support a Service with more than one version

• The server shall offer the service instance of this service once per major version.

• The client shall find the service instances once per supported major version or

• All SOME/IP-SD entries shall use the same Service-IDs and Instance-IDs but

— AUTOSAR CONFIDENTIAL —

Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

• The server has to demultiplex messages based on the socket they arrive, Message-ID, Major Versions and relay it based on these conditions internally to

c*[\(RS\\_SOMEIPSD\\_00025,](#page-12-0) [RS\\_SOMEIPSD\\_00008,](#page-8-1) [RS\\_SOMEIPSD\\_00013,](#page-10-0)*

— AUTOSAR CONFIDENTIAL —

Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol

the correct receiver.

73 of 74

*[RS\\_SOMEIPSD\\_00015,](#page-10-2) [RS\\_SOMEIPSD\\_00005\)](#page-7-2)*

<span id="page-73-0"></span>**7 References**

**Bibliography**

AUTOSAR\_TR\_Glossary

<span id="page-73-2"></span>[2] SOME/IP Protocol Specification

AUTOSAR\_PRS\_SOMEIPProtocol

<span id="page-73-1"></span>[1] Glossary

74 of 74

— AUTOSAR CONFIDENTIAL —

Document ID 802: AUTOSAR\_PRS\_SOMEIPServiceDiscoveryProtocol