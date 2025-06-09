**Document Title** Requirements on Charging

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

2023-11-23 R23-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 1096

Manager

**Document Change History**

1 of 17 Document ID 1096: AUTOSAR\_CP\_RS\_ChargingManager

• Editorial changes to CP\_RS\_ChrgM\_00001, CP\_RS\_ChrgM\_00002, CP\_RS\_ChrgM\_00003

• Initial release

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

2 of 17 Document ID 1096: AUTOSAR\_CP\_RS\_ChargingManager

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Scope of Document](#page-3-0) 4

[2 Conventions to be used](#page-4-0) 5

[3 Acronyms and abbreviations](#page-6-0) 7

[4 Requirements Specification](#page-7-0) 8

[5 Requirements Tracing](#page-12-0) 13

[6 References](#page-13-0) 14

[A Appendix](#page-14-0) 15

[B Change history of AUTOSAR traceable items](#page-15-0) 16

[lease R24-11](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [B.1.1 Added Requirements in R24-11](#page-15-2) . . . . . . . . . . . . . . . . . 16 [B.1.2 Changed Requirements in R24-11](#page-15-3) . . . . . . . . . . . . . . . . 16 [B.1.3 Deleted Requirements in R24-11](#page-15-4) . . . . . . . . . . . . . . . . . 16

[lease R23-11](#page-15-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [B.2.1 Added Requirements in R23-11](#page-15-6) . . . . . . . . . . . . . . . . . 16 [B.2.2 Changed Requirements in R23-11](#page-16-0) . . . . . . . . . . . . . . . . 17 [B.2.3 Deleted Requirements in R23-11](#page-16-1) . . . . . . . . . . . . . . . . . 17

[B.1 Traceable item history of this document according to AUTOSAR Re-](#page-15-1)

[B.2 Traceable item history of this document according to AUTOSAR Re-](#page-15-5)

3 of 17 Document ID 1096: AUTOSAR\_CP\_RS\_ChargingManager

[4.1 Functional Overview](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [4.2 Functional Requirements](#page-7-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 8

[2.1 Document Conventions](#page-4-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 5

**Contents**

<span id="page-3-0"></span>**1 Scope of Document**

This document specifies requirements on the Charging Manager module.

4 of 17 Document ID 1096: AUTOSAR\_CP\_RS\_ChargingManager

<span id="page-4-0"></span>**2 Conventions to be used**

document are to be interpreted as follows.

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

The key words "MUST", "MUST NOT", "REQUIRED", "SHALL", "SHALL NOT", "SHOULD", "SHOULD NOT", "RECOMMENDED", "MAY", and "OPTIONAL" in this

Note that the requirement level of the document in which they are used modifies the

nition is an absolute requirement of the specification due to legal issues.

is an absolute prohibition of the specification due to legal issues.

an absolute requirement of the specification.

another vendor may omit the same item.

• MUST: This word, or the adjective "LEGALLY REQUIRED", means that the defi-

• MUST NOT: This phrase, or the phrase "MUST NOT", means that the definition

• SHALL: This phrase, or the adjective "REQUIRED", means that the definition is

• SHALL NOT: This phrase means that the definition is an absolute prohibition of

• SHOULD: This word, or the adjective "RECOMMENDED", means that there may exist valid reasons in particular circumstances to ignore a particular item, but the full implications must be understood and carefully weighed before choosing a

• SHOULD NOT: This phrase, or the phrase "NOT RECOMMENDED", means that there may exist valid reasons in particular circumstances when the particular behavior is acceptable or even useful, but the full implications should be understood and the case carefully weighed before implementing any behavior described with

• MAY: This word, or the adjective "OPTIONAL", means that an item is truly optional. One vendor may choose to include the item because a particular marketplace requires it or because the vendor feels that it enhances the product while

An implementation, which does not include a particular option, SHALL be prepared to interoperate with another implementation, which does include the option, though perhaps with reduced functionality. In the same vein an implementation, which does include a particular option, SHALL be prepared to interoperate with another implemen-

5 of 17 Document ID 1096: AUTOSAR\_CP\_RS\_ChargingManager

<span id="page-4-1"></span>**2.1 Document Conventions**

([\[1\]](#page-13-1)).

Traceability ([\[1\]](#page-13-1)).

force of these words.

the specification.

different course.

this label.

tation, which does not include the option (except, of course, for the feature the option

6 of 17 Document ID 1096: AUTOSAR\_CP\_RS\_ChargingManager

provides.)

<span id="page-6-0"></span>**3 Acronyms and abbreviations**

V2GTp Vehicle to Grid Transport Protocol EXI Efficient XML Interchange

EVSE Electric Vehicle Supply Equipment EVCC Electric Vehicle Communication Controller SECC Supply Equipment Communication Controller

**Abbreviation / Acronym: Description:** ChrgM Charging Manager

EV Electric Vehicle

The glossary below includes acronyms and abbreviations relevant to the ChrgM mod-

**Table 3.1: Acronyms and abbreviations used in the scope of this Document**

7 of 17 Document ID 1096: AUTOSAR\_CP\_RS\_ChargingManager

ule that are not included in the AUTOSAR Glossary [\[2,](#page-13-2) AUTOSAR glossary].

<span id="page-7-0"></span>**4 Requirements Specification**

<span id="page-7-1"></span>**4.1 Functional Overview**

<span id="page-7-2"></span>**4.2 Functional Requirements**

*Upstream requirements:* [RS\\_Main\\_00280,](#page-12-1) [RS\\_BRF\\_01784](#page-12-2)

Adaptor.

*Dependencies:* [\[3,](#page-13-3) Socket Adaptor] and [\[4,](#page-13-4) TCPIP]

[\[5,](#page-13-5) ISO15118-2]

*Upstream requirements:* [RS\\_Main\\_00280,](#page-12-1) [RS\\_BRF\\_01784](#page-12-2)

*Dependencies:* [\[3,](#page-13-3) Socket Adaptor] and [\[4,](#page-13-4) TCPIP]

**dress assignment.**

*Description:*

*Rationale:*

*Use Case: Supporting Material:*

d

c

d

*Rationale:*

*Use Case:*

*Status:* DRAFT

**Discovery Process (SDP).** *Status:* DRAFT

This chapter describes all requirements of the Charging Manager.

The Charing Manager (ChrgM) is responsible for controlling the electric charging between the electric vehicle (EV) and the electric vehicle supply equipment (EVSE).

<span id="page-7-3"></span>**[CP\_RS\_ChrgM\_00001] The ChrgM module shall initiate the process of IP ad-**

<span id="page-7-4"></span>**[CP\_RS\_ChrgM\_00002] The ChrgM module shall initiate the process of SECC**

*Description:* The ChrgM shall establish a UDP connection with the Socket Adaptor over

5

8 of 17 Document ID 1096: AUTOSAR\_CP\_RS\_ChargingManager

which the SDP messages can be exchanged.

The ChrgM shall provide an API to be used by the EthSM to inform the ChrgM about the state of the data link. Once the data link has been established the ChrgM shall initiate the process of IP address assignment using the Socket

4

<span id="page-8-0"></span>**[CP\_RS\_ChrgM\_00003] The ChrgM shall establish a TCP-TLS session.**

<span id="page-8-1"></span>**[CP\_RS\_ChrgM\_00004] The ChrgM shall establish a V2G session.**

*Rationale:* V2G session is required to exchange charge control information.

messages shall be exchanged.

*Description:* The ChrgM shall establish a TCP-TLS connection using the Socket Adaptor.

*Description:* The ChrgM shall establish a V2G session during which the charging control

9 of 17 Document ID 1096: AUTOSAR\_CP\_RS\_ChargingManager

*Supporting Material:*

*Rationale:*

*Use Case: Supporting Material:*

*Dependencies: Use Case: Supporting Material:*

c

d

c

d

c

[\[5,](#page-13-5) ISO15118-2]

*Upstream requirements:* [RS\\_Main\\_00280,](#page-12-1) [RS\\_BRF\\_01784](#page-12-2)

*Dependencies:* [\[3,](#page-13-3) Socket Adaptor] and [\[4,](#page-13-4) TCPIP]

[\[5,](#page-13-5) ISO15118-2]

[\[5,](#page-13-5) ISO15118-2]

*Status:* DRAFT

*Status:* DRAFT

*Upstream requirements:* [RS\\_Main\\_00280](#page-12-1)

<span id="page-9-2"></span>**[CP\_RS\_ChrgM\_00005] The ChrgM shall implement the EXI (efficient XML inter-**

*Description:* The ChrgM shall implement EXI encoding and decoding as per the W3C

*Rationale:* EXI encoding is performed to make the processing and transmission of V2G

<span id="page-9-0"></span>**[CP\_RS\_ChrgM\_00006] The ChrgM shall provide security and authentication for**

*Description:* The ChrgM shall communicate with the Csm to encrypt and decrypt V2G messages, as well as generate and verify digital signatures.

<span id="page-9-1"></span>**[CP\_RS\_ChrgM\_00007] The ChrgM shall store, verify and update certificates.**

*Description:* The ChrgM shall communicate with the KeyManager to store, update and verify certificate(s) chain, which is needed to authenticate the EVSE.

5

10 of 17 Document ID 1096: AUTOSAR\_CP\_RS\_ChargingManager

**change).**

*Dependencies: Use Case: Supporting Material:*

**V2G messages.**

*Rationale:*

*Use Case: Supporting Material:*

*Rationale:*

*Use Case:*

*Status:* DRAFT

*Status:* DRAFT

*Dependencies:* [\[7,](#page-13-7) Key Manager]

d

c

d

c

d

*Status:* DRAFT

*Upstream requirements:* [RS\\_Main\\_00280](#page-12-1)

recommendation.

messages faster.

[\[5,](#page-13-5) ISO15118-2]

*Upstream requirements:* [RS\\_Main\\_00280,](#page-12-1) [RS\\_BRF\\_02031](#page-12-3)

*Dependencies:* [\[6,](#page-13-6) Crypto Service Manager]

[\[5,](#page-13-5) ISO15118-2]

*Upstream requirements:* [RS\\_Main\\_00280,](#page-12-1) [RS\\_BRF\\_02031](#page-12-3)

4

<span id="page-10-1"></span>**[CP\_RS\_ChrgM\_00008] The ChrgM shall implement the V2GTp (vehicle to grid**

*Description:* The ChrgM shall implement the V2GTp as mentioned in the ISO15118-2.

*Rationale:* V2GTp is the standard communication protocol between the EVCC and SECC, the messages must be formatted as per the V2GTp standard.

<span id="page-10-0"></span>**[CP\_RS\_ChrgM\_00009] The ChrgM shall communicate with the RTE and CDDs.**

exchange of messages with complex device drivers (CDDs).

11 of 17 Document ID 1096: AUTOSAR\_CP\_RS\_ChargingManager

The ChrgM shall provide service interfaces and ports to the RTE for exchange of messages with the application software. The ChrgM shall provide APIs for

*Supporting Material:*

**transport protocol).**

*Dependencies: Use Case: Supporting Material:*

*Status:* DRAFT

*Status:* DRAFT

*Dependencies:* [\[8,](#page-13-8) RTE]

*Upstream requirements:* [RS\\_Main\\_00060](#page-12-5)

*Upstream requirements:* [RS\\_Main\\_00430](#page-12-4)

c

d

c

d

c

*Description:*

*Rationale:*

*Use Case: Supporting Material:*

[\[5,](#page-13-5) ISO15118-2]

[\[5,](#page-13-5) ISO15118-2]

<span id="page-11-2"></span>**[CP\_RS\_ChrgM\_00010] The ChrgM shall provide timers for managing communi-**

*Description:* The ChrgM shall provide timers for managing communication between the EV

<span id="page-11-0"></span>**[CP\_RS\_ChrgM\_00011] The ChrgM shall provide an error handling mechanism**

*Description:* The ChrgM shall provide an error handling mechanism to manage timeouts,

<span id="page-11-1"></span>**[CP\_RS\_ChrgM\_00012] The ChrgM shall provide callback functions.**

*Description:* The ChrgM shall provide callback functions to the lower layer.

12 of 17 Document ID 1096: AUTOSAR\_CP\_RS\_ChargingManager

*Rationale:* Timers are there to monitor the exchange of V2G messages.

**cation.**

*Dependencies: Use Case: Supporting Material:*

**for V2G messages.**

*Dependencies: Use Case: Supporting Material:*

*Status:* DRAFT

*Status:* DRAFT

*Upstream requirements:* [RS\\_Main\\_00060](#page-12-5)

*Upstream requirements:* [RS\\_Main\\_00060](#page-12-5)

d

c

d

c

d

c

*Rationale: Dependencies: Use Case: Supporting Material:*

*Status:* DRAFT

*Upstream requirements:* [RS\\_Main\\_00340](#page-12-6)

and the EVSE.

[\[5,](#page-13-5) ISO15118-2]

errors or STOP command.

*Rationale:* ChrgM must be able to handle errors .

[\[5,](#page-13-5) ISO15118-2]

[\[CP\\_RS\\_ChrgM\\_00001\]](#page-7-3) [\[CP\\_RS\\_ChrgM\\_00002\]](#page-7-4)

[\[CP\\_RS\\_ChrgM\\_00006\]](#page-9-0) [\[CP\\_RS\\_ChrgM\\_00007\]](#page-9-1)

[\[CP\\_RS\\_ChrgM\\_00009\]](#page-10-0) [\[CP\\_RS\\_ChrgM\\_00011\]](#page-11-0)

[\[CP\\_RS\\_ChrgM\\_00001\]](#page-7-3) [\[CP\\_RS\\_ChrgM\\_00002\]](#page-7-4) [\[CP\\_RS\\_ChrgM\\_00003\]](#page-8-0) [\[CP\\_RS\\_ChrgM\\_00004\]](#page-8-1) [\[CP\\_RS\\_ChrgM\\_00005\]](#page-9-2) [\[CP\\_RS\\_ChrgM\\_00006\]](#page-9-0)

[\[CP\\_RS\\_ChrgM\\_00003\]](#page-8-0)

[\[CP\\_RS\\_ChrgM\\_00012\]](#page-11-1)

[\[CP\\_RS\\_ChrgM\\_00007\]](#page-9-1)

[\[CP\\_RS\\_ChrgM\\_00010\]](#page-11-2)

[\[CP\\_RS\\_ChrgM\\_00008\]](#page-10-1)

<span id="page-12-0"></span>**5 Requirements Tracing**

<span id="page-12-2"></span>**[RS\_BRF\_01784]** AUTOSAR communication shall

<span id="page-12-3"></span>**[RS\_BRF\_02031]** AUTOSAR shall provide uniform

<span id="page-12-5"></span>**[RS\_Main\_00060]** Standardized Application

<span id="page-12-1"></span>**[RS\_Main\_00280]** Standardized Automotive

<span id="page-12-6"></span>**[RS\_Main\_00340]** AUTOSAR shall support the

analysis

<span id="page-12-4"></span>**[RS\_Main\_00430]** AUTOSAR shall support established

hardware

**Requirement Description Satisfied by**

Communication Interface

Communication Protocols

continuous timing requirement

automotive communication standards

**Table 5.1: Requirements Tracing**

13 of 17 Document ID 1096: AUTOSAR\_CP\_RS\_ChargingManager

support the IP protocol stack

access to cryptographic solutions implemented either by software or

<span id="page-13-0"></span>**6 References**

<span id="page-13-2"></span>[2] Glossary

<span id="page-13-1"></span>[1] Standardization Template

AUTOSAR\_FO\_TR\_Glossary

AUTOSAR\_CP\_SWS\_SocketAdaptor

Application Protocol Requirements

<span id="page-13-6"></span>[6] Specification of Crypto Service Manager

AUTOSAR\_CP\_SWS\_KeyManager

AUTOSAR\_CP\_SWS\_CryptoServiceManager

<span id="page-13-3"></span>[3] Specification of Socket Adaptor

<span id="page-13-4"></span>[4] Specification of TCP/IP Stack AUTOSAR\_CP\_SWS\_TcpIp

<span id="page-13-7"></span>[7] Specification of Key Manager

<span id="page-13-8"></span>[8] Specification of RTE Software AUTOSAR\_CP\_SWS\_RTE

AUTOSAR\_FO\_TPS\_StandardizationTemplate

<span id="page-13-5"></span>[5] ISO 15118-2: Road Vehicles – Vehicle to Grid Interface – Part 2: Network and

14 of 17 Document ID 1096: AUTOSAR\_CP\_RS\_ChargingManager

15 of 17 Document ID 1096: AUTOSAR\_CP\_RS\_ChargingManager

<span id="page-14-0"></span>**A Appendix**

No content.

<span id="page-15-0"></span>**B Change history of AUTOSAR traceable items**

**TOSAR Release R24-11**

<span id="page-15-3"></span>**B.1.2 Changed Requirements in R24-11**

(SDP).

<span id="page-15-4"></span>**B.1.3 Deleted Requirements in R24-11**

**TOSAR Release R23-11**

(SDP).

<span id="page-15-6"></span>**B.2.1 Added Requirements in R23-11**

**Number Heading**

[\[CP\\_RS\\_ChrgM\\_-](#page-7-3)

[\[CP\\_RS\\_ChrgM\\_-](#page-7-4)

[\[CP\\_RS\\_ChrgM\\_-](#page-8-0)

[00001\]](#page-7-3)

[00002\]](#page-7-4)

[00003\]](#page-8-0)

**Number Heading**

[\[CP\\_RS\\_ChrgM\\_-](#page-7-3)

[\[CP\\_RS\\_ChrgM\\_-](#page-7-4)

[\[CP\\_RS\\_ChrgM\\_-](#page-8-0)

[00001\]](#page-7-3)

[00002\]](#page-7-4)

[00003\]](#page-8-0)

none

<span id="page-15-2"></span>**B.1.1 Added Requirements in R24-11**

none

<span id="page-15-1"></span>**B.1 Traceable item history of this document according to AU-**

The ChrgM shall establish a TCP-TLS session.

**Table B.1: Changed Requirements in R24-11**

<span id="page-15-5"></span>**B.2 Traceable item history of this document according to AU-**

The ChrgM shall establish a TCP-TLS session.

5

16 of 17 Document ID 1096: AUTOSAR\_CP\_RS\_ChargingManager

The ChrgM module shall initiate the process of IP address assignment.

The ChrgM module shall initiate the process of SECC Discovery Process

The ChrgM module shall initiate the process of IP address assignment.

The ChrgM module shall initiate the process of SECC Discovery Process

4

The ChrgM shall store, verify and update certificates.

The ChrgM shall communicate with the RTE and CDDs.

The ChrgM shall provide callback functions.

**Table B.2: Added Requirements in R23-11**

17 of 17 Document ID 1096: AUTOSAR\_CP\_RS\_ChargingManager

The ChrgM shall provide timers for managing communication.

The ChrgM shall implement the EXI (efficient XML interchange).

The ChrgM shall provide security and authentication for V2G messages.

The ChrgM shall implement the V2GTp (vehicle to grid transport protocol).

The ChrgM shall provide an error handling mechanism for V2G messages.

The ChrgM shall establish a V2G session.

**Number Heading**

[\[CP\\_RS\\_ChrgM\\_-](#page-8-1)

[\[CP\\_RS\\_ChrgM\\_-](#page-9-2)

[\[CP\\_RS\\_ChrgM\\_-](#page-9-0)

[\[CP\\_RS\\_ChrgM\\_-](#page-9-1)

[\[CP\\_RS\\_ChrgM\\_-](#page-10-1)

[\[CP\\_RS\\_ChrgM\\_-](#page-10-0)

[\[CP\\_RS\\_ChrgM\\_-](#page-11-2)

[\[CP\\_RS\\_ChrgM\\_-](#page-11-0)

[\[CP\\_RS\\_ChrgM\\_-](#page-11-1)

<span id="page-16-0"></span>**B.2.2 Changed Requirements in R23-11**

<span id="page-16-1"></span>**B.2.3 Deleted Requirements in R23-11**

[00004\]](#page-8-1)

[00005\]](#page-9-2)

[00006\]](#page-9-0)

[00007\]](#page-9-1)

[00008\]](#page-10-1)

[00009\]](#page-10-0)

[00010\]](#page-11-2)

[00011\]](#page-11-0)

[00012\]](#page-11-1)

none

none