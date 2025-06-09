Onboard Communication

• No content changes

• No content changes

• No content changes

• No content changes

• No content changes

Layer.

5

1 of 22 Document ID 653: AUTOSAR\_CP\_RS\_SecureOnboardCommunication

published

• Added requirement regarding the description of the complete TP TX communication flow towards the Upper

• Changed Document Status from Final to

**Document Title** Requirements on Secure

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 653

• Added requirement to send wrong Authentication Information

• Minor corrections / clarifications / editorial changes; For details please refer to the Change Documentation.

• Minor corrections / clarifications / editorial changes; For details please refer to the Change Documentation.

• Minor corrections / clarifications / editorial changes; For details please refer to the ChangeDocumentation

• Minor corrections / clarifications / editorial changes; For details please refer to the ChangeDocumentation

length PDUs

• No content changes

• Initial Release

2 of 22 Document ID 653: AUTOSAR\_CP\_RS\_SecureOnboardCommunication

• Added requirement to handle Dynamic

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2018-10-31 4.4.0

2017-12-08 4.3.1

2023-11-23 R23-11

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 22 Document ID 653: AUTOSAR\_CP\_RS\_SecureOnboardCommunication

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Scope of Document](#page-4-0) 5

[2 Conventions to be used](#page-5-0) 6

[3 Acronyms and abbreviations](#page-6-0) 7

[4 Requirements Specification](#page-7-0) 8

[5 Requirements Tracing](#page-19-0) 20

[6 References](#page-21-0) 22

4 of 22 Document ID 653: AUTOSAR\_CP\_RS\_SecureOnboardCommunication

[4.1 Functional Overview](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [4.2 Functional Requirements](#page-8-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [4.2.1 Configuration](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [4.2.2 Initialisation](#page-9-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.2.3 Normal operations](#page-10-0) . . . . . . . . . . . . . . . . . . . . . . . . . 11 [4.2.4 Support for end-to-end and point-to-point protection](#page-14-0) . . . . . . 15 [4.2.5 Shutdown Operation](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . 17 [4.2.6 Fault Operation](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [4.3 Non-Functional Requirements \(Qualities\)](#page-18-0) . . . . . . . . . . . . . . . . . . 19 [4.3.1 Timing Requirements](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . 19

**Contents**

This document lists the requirements applicable to the design of the SecOC module of

5 of 22 Document ID 653: AUTOSAR\_CP\_RS\_SecureOnboardCommunication

<span id="page-4-0"></span>**1 Scope of Document**

AUTOSAR.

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

An implementation, which does not include a particular option, SHALL be prepared to interoperate with another implementation, which does include the option, though perhaps with reduced functionality. In the same vein an implementation, which does include a particular option, SHALL be prepared to interoperate with another implementation, which does not include the option (except, of course, for the feature the option

6 of 22 Document ID 653: AUTOSAR\_CP\_RS\_SecureOnboardCommunication

<span id="page-5-0"></span>**2 Conventions to be used**

document are to be interpreted as follows.

([\[1\]](#page-21-1)).

Traceability ([\[1\]](#page-21-1)).

force of these words.

the specification.

different course.

this label.

provides.)

<span id="page-6-0"></span>**3 Acronyms and abbreviations**

MAC Message Authentication Code SecOC Secure Onboard Communication

**Abbreviation / Acronym: Description:**

NVM Non volatile memory

The glossary below includes acronyms and abbreviations relevant to SecureOnboard-

Authentic I-PDU An Authentic I-PDU is an arbitrary AUTOSAR I-PDU that is completely secured

Secured I-PDU A Secured I-PDU is an AUTOSAR I-PDU that contains Payload of an Authentic

**Table 3.1: Acronyms and abbreviations used in the scope of this Document**

7 of 22 Document ID 653: AUTOSAR\_CP\_RS\_SecureOnboardCommunication

during network transmission by means of the Secured I-PDU

I-PDU supplemented by additional Authentication Information.

Communication that are not included in the AUTOSAR Glossary [\[2\]](#page-21-2).

<span id="page-7-0"></span>**4 Requirements Specification**

changing information over an automotive embedded network.

Communication.

<span id="page-7-1"></span>**4.1 Functional Overview**

This chapter describes all requirements driving the work to define the SecureOnboard-

The purpose of the secure on-board Communication (SecOC) module is to provide an AUTOSAR BSW Module to transmit secured data between two or more peers ex-

**Figure 4.1: Message Authentication and Freshness Verification**

8 of 22 Document ID 653: AUTOSAR\_CP\_RS\_SecureOnboardCommunication

<span id="page-8-0"></span>**4.2 Functional Requirements**

*Dependencies:* [\[SRS\\_SecOC\\_00003\]](#page-9-1)

-

<span id="page-8-2"></span>**[SRS\_SecOC\_00001] Selection of Authentic I-PDU**

need to be secured.

of security is realized.

configurable.

*Dependencies:* [\[SRS\\_SecOC\\_00007\]](#page-12-0)

-

*Upstream requirements:* [RS\\_BRF\\_02035,](#page-19-1) [RS\\_BRF\\_02036,](#page-20-0) [RS\\_BRF\\_02037,](#page-20-1) [RS\\_BRF\\_02200](#page-20-2)

*Rationale:* It is necessary to be able to select and configure the Authentic I-PDUs that

*Upstream requirements:* [RS\\_BRF\\_02035,](#page-19-1) [RS\\_BRF\\_02036,](#page-20-0) [RS\\_BRF\\_02037,](#page-20-1) [RS\\_BRF\\_02200](#page-20-2)

*Description:* The range of verification retry with self-updated freshness information shall be

*Use Case:* The security expert and the system designer configure the number of

The SecOC configurator selects the PDU IDs that refer to I-PDUs that shall be secured. He/she adds security related configuration data so that a specific level

When the receiver is allowed to perform verification retry over a given message with self-updated freshness information, it is necessary to be able to configure

the number of retries which are acceptable to match with the desired

verification retries that are acceptable from a security perspective.

9 of 22 Document ID 653: AUTOSAR\_CP\_RS\_SecureOnboardCommunication

*Description:* It shall be configurable, which Authentic I-PDU is to be secured.

<span id="page-8-3"></span>**[SRS\_SecOC\_00002] Range of verification retry by the receiver**

robustness of the SecOC module.

<span id="page-8-1"></span>**4.2.1 Configuration**

d

c

d

c

*Use Case:*

*Supporting Material:*

*Rationale:*

*Supporting Material:*

<span id="page-9-1"></span>**[SRS\_SecOC\_00003] Configuration of different security properties / require-**

The assessment may vary in several parameters and its security needs. Thus the level of protection shall be configurable to adapt to these needs by means

with security protection needs, the appropriate properties may be selected.

*Upstream requirements:* [RS\\_BRF\\_02035,](#page-19-1) [RS\\_BRF\\_02036,](#page-20-0) [RS\\_BRF\\_02037,](#page-20-1) [RS\\_BRF\\_02200](#page-20-2)

*Use Case:* Security experts define the different security properties. For every message

*Upstream requirements:* [RS\\_BRF\\_02035,](#page-19-1) [RS\\_BRF\\_02036,](#page-20-0) [RS\\_BRF\\_02037,](#page-20-1) [RS\\_BRF\\_02200](#page-20-2)

*Description:* The SecOC module's security configuration shall get initialised at module

communications from upper and lower layers. *Dependencies:* [\[SRS\\_SecOC\\_00001\]](#page-8-2), [\[SRS\\_SecOC\\_00002\]](#page-8-3), [\[SRS\\_SecOC\\_00003\]](#page-9-1)

10 of 22 Document ID 653: AUTOSAR\_CP\_RS\_SecureOnboardCommunication

The SecOC module needs security configuration information (Key-IDs, Freshness Values) to perform its operations. Therefore, this information shall get recovered and configured before it starts its processing operation.

The SecOC loads the ID of the PDUs, the authorized authentication retry counter and the properties that are used for the processing of its incoming

*Description:* Different security properties shall be configurable.

of a set of adequate parameters.

<span id="page-9-2"></span>**[SRS\_SecOC\_00005] Initialisation of security information**

**ments**

*Rationale:*

*Supporting Material:*

*Dependencies:* -

<span id="page-9-0"></span>**4.2.2 Initialisation**

-

start-up.

-

d

c

d

c

*Rationale:*

*Use Case:*

*Supporting Material:*

<span id="page-10-1"></span>**[SRS\_SecOC\_00026] Capability to transmit data and authentication information**

*Description:* SecOC shall support transmitting the Authentic I-PDU and its Authenticator in

*Rationale:* It may not be possible to secure a message by appending additional data for several reasons, requiring it so be sent separately.

updated to support the modified message's content

<span id="page-10-2"></span>**[SRS\_SecOC\_00028] Properly match up data and authentication information**

Authenticator when transmitting them in separate messages.

11 of 22 Document ID 653: AUTOSAR\_CP\_RS\_SecureOnboardCommunication

When an Authentic I-PDU and its authenticator are transmitted in separate messages then either message may be lost during transmission. In this case SecOC may match up two non-corresponsing messages and try to verify an Authentic I-PDU with an Authenticator that does not match. This verification will necessarily fail and SecOC may send a verification error to the upper layers. The application layer may categorize this as an attack, even though messages

If an upper layer is responsible for detecting security attacks based on the information from SecOC then SecOC needs to provide information which is accurate. Message loss should be reported as such independent of the cause

*Description:* SecOC shall ensure that an Authentic I-PDU is verified using the correct

*Upstream requirements:* [RS\\_BRF\\_02035,](#page-19-1) [RS\\_BRF\\_02036,](#page-20-0) [RS\\_BRF\\_02037](#page-20-1)

just have been genuinely lost.

(e.g. hardware failure or denial of service).

messages to add an authenticator of acceptable length

• The data to be authenticated takes up too much space inside the transmitted

• A preexisting message needs to be secured for some receivers but for others

• A preexisting message needs to be secured but not all receivers can be

*Upstream requirements:* [RS\\_BRF\\_02035,](#page-19-1) [RS\\_BRF\\_02036,](#page-20-0) [RS\\_BRF\\_02037](#page-20-1)

separate messages.

<span id="page-10-0"></span>**4.2.3 Normal operations**

**separately**

*Use Case:*

*Supporting Material:*

**when verifying**

*Rationale:*

*Use Case:*

*Supporting Material:*

c

c

d

*Dependencies:* -

-

*Dependencies:* [\[SRS\\_SecOC\\_00026\]](#page-10-1)

-

d

<span id="page-11-0"></span>**[SRS\_SecOC\_00032] Interaction decoupling between upper and lower layer mod-**

*Description:* The SecOC module shall decouple its interaction between upper layer modules

*Use Case:* Configure the interface between an upper layer module and SecOC

<span id="page-11-1"></span>**[SRS\_SecOC\_00006] Creation of a Secured I-PDU from an Authentic I-PDU** *Upstream requirements:* [RS\\_BRF\\_02035,](#page-19-1) [RS\\_BRF\\_02036,](#page-20-0) [RS\\_BRF\\_02037,](#page-20-1) [RS\\_BRF\\_02200](#page-20-2)

information which it has to be secured.

to other software layers.

*Dependencies:* [\[SRS\\_SecOC\\_00001\]](#page-8-2)

-

added to create a secured I-PDU.

To simplify the SecOC, an upper module will complete providing the Authentic I-PDU and only then will the SecOC start and complete the generation and provisioning of the Secured I-PDU to a lower layer module. This means that on-the-fly operation is not supported for Transport Protocol used at both upper

independently from the interface between the lower layer module and SecOC.

The security information (MAC and Freshness Counter) shall be communicated together with the authentic I-PDU and result in a secured I-PDU that can be transmitted in an L-PDU or an N-PDU depending on the protocol capabilities.

In order for a receiver to verify a message came from a trusted sender and has not been intentionally modified, it is necessary that the SecOC module of a sender is capable of communicating verification information together with the

The sender and the receiver SecOC module shall be able to process the message together with its additional security information (MAC and freshness counter) to perform the verification process before providing the secured PDU

An authentic I-PDU is configured as secured by the SecOC configuration developer. When it is processed by the SecOC module, security information is

12 of 22 Document ID 653: AUTOSAR\_CP\_RS\_SecureOnboardCommunication

*Upstream requirements:* [RS\\_BRF\\_01720,](#page-19-2) [RS\\_BRF\\_01728,](#page-19-3) [RS\\_BRF\\_01760](#page-19-4)

and lower layer modules.

*Dependencies:* [\[SRS\\_SecOC\\_00010\]](#page-12-1), [\[SRS\\_SecOC\\_00012\]](#page-13-0)

and lower layers.

-

**ules**

*Rationale:*

*Supporting Material:*

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

c

c

d

d

Upon verification failure on the received side, the SecOC module shall provide a way to retry verification processing with self-calculated freshness information

Loss of synchronization between the sender and the receiver shall not lead to a

acceptable range. It is therefore necessary to allow the receiver of a secured message to reattempt verification with self-updated freshness information until

When the verification of a received Secured I-PDU fails, the same data can be

Example for 1:1: The body control ECU should send a message to the parking

In both examples, the sink ECU(s) shall be able to verify that the signals were sent by a sufficiently privileged source ECU and are transmitted unmodified. Data verification shall be performed, independently from other possible

receivers, by every ECU. Receivers without security requirements shall be able to receive and use the signal data without the need to perform any additional

Example for 1:n: The speed value is required for different functions in the vehicle which may be allocated to different ECUs, such as speedometer, cruise

verification failure when verification attempts remain in a configurable

reprocessed by the receiver using different self-calculated freshness

<span id="page-12-0"></span>**[SRS\_SecOC\_00007] Verification retry by the receiver**

information.

*Dependencies:* [\[SRS\\_SecOC\\_00002\]](#page-8-3)

-

**paradigms of AUTOSAR**

d

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

c

d

*Use Case:*

*Supporting Material:*

c

*Dependencies:* -

*Upstream requirements:* [RS\\_BRF\\_02035,](#page-19-1) [RS\\_BRF\\_02036,](#page-20-0) [RS\\_BRF\\_02037](#page-20-1)

until verification succeeds with a configurable range.

the maximum number of configured reattempts is reached.

<span id="page-12-1"></span>**[SRS\_SecOC\_00010] Communication security is available for all communication**

*Upstream requirements:* [RS\\_BRF\\_02035,](#page-19-1) [RS\\_BRF\\_01720,](#page-19-2) [RS\\_BRF\\_01728,](#page-19-3) [RS\\_BRF\\_01736,](#page-19-5)

*Description:* The concept shall provide mechanisms for secure communication from one

*Rationale:* Some signals may be intended to be used by only one ECU, while others contain values required for different allocated functions.

brake unit indicating a request to release the break;

13 of 22 Document ID 653: AUTOSAR\_CP\_RS\_SecureOnboardCommunication

[RS\\_BRF\\_01744,](#page-19-6) [RS\\_BRF\\_01784](#page-19-7)

source ECU to one or more ECUs.

control or navigation system.

computation.

-

The generation of freshness for an Authentic-PDU shall be generated and maintained by an external component. This can be done either by a software

There are different approaches from OEMs to generate freshness. This cannot be described in an AUTOSAR specification nor can be implemented and maintained in an AUTOSAR module. To provide higher flexibility to the

freshness, the construction of freshness shall be located in a separate software

component (SW-C) or a complex device driver (CD)

*Use Case:* Provide a flexible way to generated freshness for a secured PDU. *Dependencies:* [\[SRS\\_SecOC\\_00002\]](#page-8-3), [\[SRS\\_SecOC\\_00003\]](#page-9-1), [\[SRS\\_SecOC\\_00005\]](#page-9-2)

[RS\\_BRF\\_01768,](#page-19-11) [RS\\_BRF\\_01776](#page-19-12)

*Upstream requirements:* [RS\\_BRF\\_01704,](#page-19-8) [RS\\_BRF\\_01712,](#page-19-9) [RS\\_BRF\\_01752,](#page-19-10) [RS\\_BRF\\_01760,](#page-19-4)

*Description:* The SecOC module shall be applicable for the different kind of bus systems that

*Rationale:* All bus protocols supported by Autosar shall benefit from the SecOC design

*Use Case:* Low bandwidth busses like CAN shall be supported as well as technologies for

14 of 22 Document ID 653: AUTOSAR\_CP\_RS\_SecureOnboardCommunication

are supported by AUTOSAR and that are typical for automotive environments

<span id="page-13-0"></span>**[SRS\_SecOC\_00012] Support of Automotive BUS Systems**

large data link, like Ethernet.

<span id="page-13-1"></span>**[SRS\_SecOC\_00029] Flexible freshness construction**

*Upstream requirements:* [RS\\_BRF\\_02036](#page-20-0)

module.

-

-

d

*Description:*

*Rationale:*

*Supporting Material:*

*Dependencies:* -

*Supporting Material:*

c

d

c

<span id="page-14-2"></span>**[SRS\_SecOC\_00030] Support of capability to extract Authentic I-PDU without**

*Description:* The SecOC module shall be capable to extract Authentic I-PDU from Secured

<span id="page-14-1"></span>**[SRS\_SecOC\_00031] Support of padding at lower layer modules and dynamic**

*Upstream requirements:* [RS\\_BRF\\_01568,](#page-19-13) [RS\\_BRF\\_01649,](#page-19-14) [RS\\_BRF\\_01712,](#page-19-9) [RS\\_BRF\\_01716,](#page-19-15)

*Description:* The SecOC module shall be applicable for the use cases with padding at lower layer modules and with dynamic length Authentic I-PDUs.

If data is not directly transmitted over a direct connection or bus system but rather over several hops or via a gateway, there are two modes of protection which both shall be supported by the SecOC module: end-to-end and point-to-point protection. End point

15 of 22 Document ID 653: AUTOSAR\_CP\_RS\_SecureOnboardCommunication

clusters doesn't require authentication of PDUs.

SecOC can be used as an extractor of Authentic I-PDU from Secured I-PDU, to enable low latency GW behaviour when a part of downstream communication

[RS\\_BRF\\_01752,](#page-19-10) [RS\\_BRF\\_02035,](#page-19-1) [RS\\_BRF\\_02036,](#page-20-0) [RS\\_BRF\\_02037](#page-20-1)

At receiver side, received Secured I-PDU containing dynamic length Authentic I-PDU may also conatin padding bytes (added by lower layer modules of sender side, to fit to bus-specific L-PDU length constraints, e.g. CAN FD and FlexRay). In such case, receivers cannot identify number of bytes / byte

*Upstream requirements:* [RS\\_BRF\\_02035,](#page-19-1) [RS\\_BRF\\_02036,](#page-20-0) [RS\\_BRF\\_02037](#page-20-1)

I-PDU, without Authentication.

position of the received payload.

<span id="page-14-0"></span>**4.2.4 Support for end-to-end and point-to-point protection**

of communication is defined by an ECU and not by a SWC.

*Use Case:* Dynamic length PDU on CAN FD and FlexRay

**Authentication**

*Rationale:*

*Supporting Material:*

*Use Case:* Gateway

**length Authentic I-PDUs**

*Dependencies:* [\[SRS\\_SecOC\\_00025\]](#page-18-2)

-

*Dependencies:* [\[SRS\\_SecOC\\_00012\]](#page-13-0)

-

d

c

d

c

*Rationale:*

*Supporting Material:*

• Definition of point to point secured communication: In a point-to-point scheme the communications are secured between each single peer of the network transmitting the data, so that in case of multiple hops, an authentication is performed several times (i.e. on each sender of the transmission) path and a verification is

• Definition of end to end secured communication: In an end-to-end scheme the communications are secured between the sender and the receiver(s) regardless of the intermediate hops. Authentication is performed once at the sender side

> While some signals are simply forwarded and no further requirements are given for the channel or relaying entities in between, other may pass through relaying entities that can do changes on the packet content and thus need to be trusted

An ECU communicates data that is transmitted over several logical networks with different security properties. A re-authentication gateway bridges the data

verification failure and thus make the SecOC module reject the message.

When an attack has been detected or the system cannot be trusted, the verification result shall be overridden to fail to force their rejection regardless of the received security information as long as the communication channel is not

When a receiver detects an attack or assumes it is not correctly synchronized, it can decide to reject messages as long as it does not trust the communication

from a logical network to the other and processes verification and

performed several times (i.e. on each receiver of the transmission path).

<span id="page-15-0"></span>**[SRS\_SecOC\_00013] Support for end-to-end and point-to-point protection**

and verification is performed once at the receiver(s) side.

*Upstream requirements:* [RS\\_BRF\\_02035,](#page-19-1) [RS\\_BRF\\_02036,](#page-20-0) [RS\\_BRF\\_02037](#page-20-1)

*Description:* Support for end-to-end and point-to-point protection.

by the receiving entity.

<span id="page-15-1"></span>**[SRS\_SecOC\_00017] PDU security information override**

*Upstream requirements:* [RS\\_BRF\\_02035,](#page-19-1) [RS\\_BRF\\_02036,](#page-20-0) [RS\\_BRF\\_02037](#page-20-1)

*Description:* It shall be possible to override the verification result for PDUs to force

5

16 of 22 Document ID 653: AUTOSAR\_CP\_RS\_SecureOnboardCommunication

re-authentication.

-

secured.

channel.

d

*Rationale:*

*Use Case:*

*Supporting Material:*

*Rationale:*

*Use Case:*

*Dependencies:* -

c

d

*Dependencies:* -

4

The SecOC module shall provide a secured persistency mechanism in NVM of security information that is used for its normal operation before the shutdown

Security information like freshness counter can be reused when the SecOC module is shutdown to avoid resynchronization of SecOC modules at each

<span id="page-16-3"></span>**[SRS\_SecOC\_00020] Security operational information persistency** *Upstream requirements:* [RS\\_BRF\\_02035,](#page-19-1) [RS\\_BRF\\_02036,](#page-20-0) [RS\\_BRF\\_02037](#page-20-1)

*Use Case:* Security information before the shutdown is reused after the restart of the

<span id="page-16-2"></span>**[SRS\_SecOC\_00021] Transmitted PDU authentication failure handling**

send an unsecure PDU.

*Upstream requirements:* [RS\\_BRF\\_02035,](#page-19-1) [RS\\_BRF\\_02036,](#page-20-0) [RS\\_BRF\\_02037,](#page-20-1) [RS\\_BRF\\_01600](#page-19-16)

*Description:* Upon authentication failure of an authentic I-PDU, the unsecured PDU shall not

5

17 of 22 Document ID 653: AUTOSAR\_CP\_RS\_SecureOnboardCommunication

get sent or it shall be sent with a default authentication information.

It shall be in the responsibility of the system designer if the same functional reactivity that is associated to the transmission failure of a given PDU shall remain applicable to its transmission failure when it is secured. When building an Authenticator fails,It shall be possible to decide not to send the PDU or to

operation is finished.

restart.

module.

-

*Supporting Material:*

c

d

c

d

*Rationale:*

*Description:*

*Rationale:*

*Supporting Material:*

*Dependencies:* -

<span id="page-16-1"></span>**4.2.6 Fault Operation**

-

<span id="page-16-0"></span>**4.2.5 Shutdown Operation**

4 *Use Case:* It shall be possible to decide if authentication failure leads to a communication

*Description:* Upon verification failure of a received secured PDU, the authentic PDU shall

*Use Case:* A SWC triggers some failsafe mode when it is notified that the information it is

18 of 22 Document ID 653: AUTOSAR\_CP\_RS\_SecureOnboardCommunication

supposed to receive cannot be considered.

not get propagated to any other module and a notification shall be provided.

Signal data contained in a secured PDU which resulted in failed verification shall not be used for further processing since the signal data is considered to

<span id="page-17-0"></span>**[SRS\_SecOC\_00022] Received PDU verification failure handling** *Upstream requirements:* [RS\\_BRF\\_02035,](#page-19-1) [RS\\_BRF\\_02036,](#page-20-0) [RS\\_BRF\\_02037](#page-20-1)

error or not.

be manipulated.

-

-

*Dependencies:* -

*Supporting Material:*

*Rationale:*

*Supporting Material:*

*Dependencies:* -

c

d

c

<span id="page-18-0"></span>**4.3 Non-Functional Requirements (Qualities)**

signals are finally rejected.

errors.

-

constraints of the concerned signals.

<span id="page-18-2"></span>**[SRS\_SecOC\_00025] Authentication and verification processing time**

*Description:* Authentication and verification processing shall be performed in a timely

fashion so that the real time critical signals do not get affected.

19 of 22 Document ID 653: AUTOSAR\_CP\_RS\_SecureOnboardCommunication

Transmission and reception of time critical signals between the running applications of two or more peers shall not get penalised by the additional processing of their underlying communication software layers such that the

It is necessary that when time critical signals transmitted and received through a Secured I-PDU, the additional processing required by the SecOC module remains under a value that is predictable and compatible with the time

A legitimate authenticated message is verified and passed to the receiving SWC within the expected timeframe without experiencing signal monitoring

*Upstream requirements:* [RS\\_BRF\\_02035,](#page-19-1) [RS\\_BRF\\_02036,](#page-20-0) [RS\\_BRF\\_02037](#page-20-1)

<span id="page-18-1"></span>**4.3.1 Timing Requirements**

d

*Rationale:*

*Use Case:*

c

*Dependencies: Supporting Material:*

[\[SRS\\_SecOC\\_00031\]](#page-14-1)

[\[SRS\\_SecOC\\_00021\]](#page-16-2)

[\[SRS\\_SecOC\\_00031\]](#page-14-1)

[\[SRS\\_SecOC\\_00012\]](#page-13-0)

[\[SRS\\_SecOC\\_00031\]](#page-14-1)

[\[SRS\\_SecOC\\_00010\]](#page-12-1)

[\[SRS\\_SecOC\\_00010\]](#page-12-1)

[\[SRS\\_SecOC\\_00012\]](#page-13-0)

[\[SRS\\_SecOC\\_00012\]](#page-13-0)

[\[SRS\\_SecOC\\_00010\]](#page-12-1)

[\[SRS\\_SecOC\\_00031\]](#page-14-1)

5

20 of 22 Document ID 653: AUTOSAR\_CP\_RS\_SecureOnboardCommunication

[\[SRS\\_SecOC\\_00012\]](#page-13-0) [\[SRS\\_SecOC\\_00031\]](#page-14-1)

[\[SRS\\_SecOC\\_00010\]](#page-12-1) [\[SRS\\_SecOC\\_00032\]](#page-11-0)

[\[SRS\\_SecOC\\_00010\]](#page-12-1) [\[SRS\\_SecOC\\_00032\]](#page-11-0)

[\[SRS\\_SecOC\\_00012\]](#page-13-0) [\[SRS\\_SecOC\\_00031\]](#page-14-1)

[\[SRS\\_SecOC\\_00012\]](#page-13-0) [\[SRS\\_SecOC\\_00032\]](#page-11-0)

[\[SRS\\_SecOC\\_00001\]](#page-8-2) [\[SRS\\_SecOC\\_00002\]](#page-8-3) [\[SRS\\_SecOC\\_00003\]](#page-9-1) [\[SRS\\_SecOC\\_00005\]](#page-9-2) [\[SRS\\_SecOC\\_00006\]](#page-11-1) [\[SRS\\_SecOC\\_00007\]](#page-12-0) [\[SRS\\_SecOC\\_00010\]](#page-12-1) [\[SRS\\_SecOC\\_00013\]](#page-15-0) [\[SRS\\_SecOC\\_00017\]](#page-15-1) [\[SRS\\_SecOC\\_00020\]](#page-16-3) [\[SRS\\_SecOC\\_00021\]](#page-16-2) [\[SRS\\_SecOC\\_00022\]](#page-17-0) [\[SRS\\_SecOC\\_00025\]](#page-18-2) [\[SRS\\_SecOC\\_00026\]](#page-10-1) [\[SRS\\_SecOC\\_00028\]](#page-10-2) [\[SRS\\_SecOC\\_00030\]](#page-14-2)

The following table references the features specified in [\[3\]](#page-21-3) and links to the fulfillments

<span id="page-19-0"></span>**5 Requirements Tracing**

**Requirement Description Satisfied by**

support time-out handling

optimized module

support fixed size and dynamic size

support communication of large and dynamic data in a dedicated

support the CAN communication bus

support the adaptable speed offered

support to aggregate multiple PDUs

support the standardized transport protocol for Diagnostics over CAN

support J1939 transport protocol

support the standardized transport protocol for Diagnostics on FlexRay

support dynamic allocation of addresses as requested by J1939

network management

support TTCAN

support FlexRay

support Ethernet

Data Authentication

support the IP protocol stack

to one PDU dynamically

<span id="page-19-13"></span>**[RS\_BRF\_01568]** AUTOSAR communication stack shall

signals

<span id="page-19-16"></span>**[RS\_BRF\_01600]** AUTOSAR communication shall

<span id="page-19-14"></span>**[RS\_BRF\_01649]** AUTOSAR communication shall

<span id="page-19-8"></span>**[RS\_BRF\_01704]** AUTOSAR communication shall

<span id="page-19-9"></span>**[RS\_BRF\_01712]** AUTOSAR communication shall

<span id="page-19-15"></span>**[RS\_BRF\_01716]** AUTOSAR communication shall

<span id="page-19-2"></span>**[RS\_BRF\_01720]** AUTOSAR communication shall

<span id="page-19-3"></span>**[RS\_BRF\_01728]** AUTOSAR communication shall

<span id="page-19-5"></span>**[RS\_BRF\_01736]** AUTOSAR communication shall

<span id="page-19-6"></span>**[RS\_BRF\_01744]** AUTOSAR communication shall

<span id="page-19-10"></span>**[RS\_BRF\_01752]** AUTOSAR communication shall

<span id="page-19-4"></span>**[RS\_BRF\_01760]** AUTOSAR communication shall

<span id="page-19-11"></span>**[RS\_BRF\_01768]** AUTOSAR communication shall support LIN

<span id="page-19-12"></span>**[RS\_BRF\_01776]** AUTOSAR communication shall

<span id="page-19-7"></span>**[RS\_BRF\_01784]** AUTOSAR communication shall

<span id="page-19-1"></span>**[RS\_BRF\_02035]** AUTOSAR shall support Message

by CAN FD

of these.

[\[SRS\\_SecOC\\_00001\]](#page-8-2) [\[SRS\\_SecOC\\_00002\]](#page-8-3) [\[SRS\\_SecOC\\_00003\]](#page-9-1) [\[SRS\\_SecOC\\_00005\]](#page-9-2) [\[SRS\\_SecOC\\_00006\]](#page-11-1) [\[SRS\\_SecOC\\_00007\]](#page-12-0) [\[SRS\\_SecOC\\_00013\]](#page-15-0) [\[SRS\\_SecOC\\_00017\]](#page-15-1) [\[SRS\\_SecOC\\_00020\]](#page-16-3) [\[SRS\\_SecOC\\_00021\]](#page-16-2) [\[SRS\\_SecOC\\_00022\]](#page-17-0) [\[SRS\\_SecOC\\_00025\]](#page-18-2) [\[SRS\\_SecOC\\_00026\]](#page-10-1) [\[SRS\\_SecOC\\_00028\]](#page-10-2) [\[SRS\\_SecOC\\_00029\]](#page-13-1) [\[SRS\\_SecOC\\_00030\]](#page-14-2)

[\[SRS\\_SecOC\\_00001\]](#page-8-2) [\[SRS\\_SecOC\\_00002\]](#page-8-3) [\[SRS\\_SecOC\\_00003\]](#page-9-1) [\[SRS\\_SecOC\\_00005\]](#page-9-2) [\[SRS\\_SecOC\\_00006\]](#page-11-1) [\[SRS\\_SecOC\\_00007\]](#page-12-0) [\[SRS\\_SecOC\\_00013\]](#page-15-0) [\[SRS\\_SecOC\\_00017\]](#page-15-1) [\[SRS\\_SecOC\\_00020\]](#page-16-3) [\[SRS\\_SecOC\\_00021\]](#page-16-2) [\[SRS\\_SecOC\\_00022\]](#page-17-0) [\[SRS\\_SecOC\\_00025\]](#page-18-2) [\[SRS\\_SecOC\\_00026\]](#page-10-1) [\[SRS\\_SecOC\\_00028\]](#page-10-2) [\[SRS\\_SecOC\\_00030\]](#page-14-2) [\[SRS\\_SecOC\\_00031\]](#page-14-1)

[\[SRS\\_SecOC\\_00001\]](#page-8-2) [\[SRS\\_SecOC\\_00002\]](#page-8-3) [\[SRS\\_SecOC\\_00003\]](#page-9-1) [\[SRS\\_SecOC\\_00005\]](#page-9-2)

[\[SRS\\_SecOC\\_00031\]](#page-14-1)

[\[SRS\\_SecOC\\_00006\]](#page-11-1)

4

**Table 5.1: Requirements Tracing**

21 of 22 Document ID 653: AUTOSAR\_CP\_RS\_SecureOnboardCommunication

**Requirement Description Satisfied by**

Data Freshness Verification

Data Integrity Verification

external access to internal configuration and calibration data

<span id="page-20-0"></span>**[RS\_BRF\_02036]** AUTOSAR shall support Message

<span id="page-20-1"></span>**[RS\_BRF\_02037]** AUTOSAR shall support Message

<span id="page-20-2"></span>**[RS\_BRF\_02200]** AUTOSAR diagnostic shall provide

<span id="page-21-0"></span>**6 References**

<span id="page-21-2"></span>[2] Glossary

<span id="page-21-1"></span>[1] Standardization Template

AUTOSAR\_FO\_TR\_Glossary

<span id="page-21-3"></span>[3] Requirements on AUTOSAR Features AUTOSAR\_CP\_RS\_Features

AUTOSAR\_FO\_TPS\_StandardizationTemplate

22 of 22 Document ID 653: AUTOSAR\_CP\_RS\_SecureOnboardCommunication