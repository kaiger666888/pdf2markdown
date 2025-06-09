Onboard Communication

No content changes

No content changes

No content changes

No content changes

Upper Layer.

Final to published

 Added requirement regarding the description of the complete TP TX communication flow towards the

Changed Document Status from

Added requirement to send wrong

Minor corrections / clarifications /

Minor corrections / clarifications /

editorial changes; For details please refer to the Change Documentation.

editorial changes; For details please refer to the Change Documentation.

Authentication Information Added requirement to handle Dynamic length PDUs

**Document Title** Requirements on Secure

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R23-11

2023-11-23 R23-11 AUTOSAR

2022-11-24 R22-11 AUTOSAR

2021-11-25 R21-11 AUTOSAR

2020-11-30 R20-11 AUTOSAR

2019-11-28 R19-11 AUTOSAR

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

**Document Identification No** 653

1 of 20 Document ID 653: AUTOSAR\_CP\_SRS\_SecureOnboardCommunication

No content changes

Initial Release

Minor corrections / clarifications /

Minor corrections / clarifications /

editorial changes; For details please refer to the ChangeDocumentation

editorial changes; For details please refer to the ChangeDocumentation

**Document Change History**

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release

Management

2023-11-23 R23-11 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2 of 20 Document ID 653: AUTOSAR\_CP\_SRS\_SecureOnboardCommunication

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the companies that have contributed to it shall not be liable for any use of the work. The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission

The work has been developed for automotive applications only. It has neither been

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

this work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

in writing from the publisher.

3 of 20 Document ID 653: AUTOSAR\_CP\_SRS\_SecureOnboardCommunication

This document lists the requirements applicable to the design of the SecOC module

<span id="page-4-0"></span>**1 Scope of Document**

of AUTOSAR.

5 of 20 Document ID 653: AUTOSAR\_CP\_SRS\_SecureOnboardCommunication

The representation of requirements in AUTOSAR documents follows the table

In requirements, the following specific semantics shall be used (based on the

The key words "MUST", "MUST NOT", "REQUIRED", "SHALL", "SHALL NOT", "SHOULD", "SHOULD NOT", "RECOMMENDED", "MAY", and

SHALL: This word means that the definition is an absolute requirement

MUST: This word means that the definition is an absolute requirement

 SHOULD: This word, or the adjective "RECOMMENDED", mean that there may exist valid reasons in particular circumstances to ignore a particular item, but the full implications must be understood and

 SHOULD NOT: This phrase, or the phrase "NOT RECOMMENDED" mean that there may exist valid reasons in particular circumstances when the particular behavior is acceptable or even useful, but the full implications should be understood and the case carefully weighed

 MAY: This word, or the adjective "OPTIONAL", means that an item is truly optional. One vendor may choose to include the item because a particular marketplace requires it or because the vendor feels that it enhances the product while another vendor may omit the same item. An implementation, which does not include a particular option, MUST be prepared to interoperate with another implementation, which does include the option, though perhaps with reduced functionality. In the same vein an implementation, which does include a particular option, MUST be prepared to interoperate with another implementation, which does not include the option (except, of course, for the feature the option

before implementing any behavior described with this label.

SHALL NOT: This phrase means that the definition is an absolute

MUST NOT: This phrase means that the definition is an absolute

prohibition of the specification due to legal constraints.

carefully weighed before choosing a different course.

<span id="page-5-0"></span>**2 Conventions to be used**

specified in [TPS\_STDT\_00078].

of the specification.

provides.)

prohibition of the specification.

Internet Engineering Task Force IETF).

"OPTIONAL" in this document are to be interpreted as:

of the specification due to legal issues.

6 of 20 Document ID 653: AUTOSAR\_CP\_SRS\_SecureOnboardCommunication

<span id="page-6-0"></span>**3 Acronyms and abbreviations**

MAC Message Authentication Code SecOC Secure Onboard Communication

AUTOSAR glossary.

*Acronym: Description:*

*Abbreviation Description:* NVM Non volatile memory

Acronyms and abbreviations that have a local scope are not contained in the

Authentic I-PDU An Authentic I-PDU is an arbitrary AUTOSAR I-PDU that is completely secured during network transmission by means of the Secured I-PDU Secured I-PDU A Secured I-PDU is an AUTOSAR I-PDU that contains Payload of an Authentic I-PDU supplemented by additional Authentication Information.

7 of 20 Document ID 653: AUTOSAR\_CP\_SRS\_SecureOnboardCommunication

<span id="page-7-0"></span>**4 Requirements Tracing**

communication shall support time-out handling

communication shall support the CAN communication bus

communication shall support the adaptable speed offered by CAN FD

communication shall support the standardized transport protocol for Diagnostics over CAN

communication shall support J1939 transport

communication shall support dynamic

communication shall support TTCAN

communication shall support FlexRay

communication shall support the standardized transport protocol for Diagnostics on FlexRay

communication shall

communication shall support Ethernet

communication shall support the IP protocol

support LIN

allocation of addresses as requested by J1939 network management

protocol

RS\_BRF\_01600 AUTOSAR

RS\_BRF\_01704 AUTOSAR

RS\_BRF\_01712 AUTOSAR

RS\_BRF\_01720 AUTOSAR

RS\_BRF\_01728 AUTOSAR

RS\_BRF\_01736 AUTOSAR

RS\_BRF\_01744 AUTOSAR

RS\_BRF\_01752 AUTOSAR

RS\_BRF\_01760 AUTOSAR

RS\_BRF\_01768 AUTOSAR

RS\_BRF\_01776 AUTOSAR

RS\_BRF\_01784 AUTOSAR

stack

RS\_BRF\_02035 AUTOSAR shall support

Message Data Authentication

**Requirement Description Satisfied by**

SRS\_SecOC\_00021

SRS\_SecOC\_00012

SRS\_SecOC\_00012

SRS\_SecOC\_00010

SRS\_SecOC\_00010

SRS\_SecOC\_00012

SRS\_SecOC\_00012

SRS\_SecOC\_00012

SRS\_SecOC\_00010

SRS\_SecOC\_00010, SRS\_SecOC\_00032

SRS\_SecOC\_00010, SRS\_SecOC\_00032

SRS\_SecOC\_00012, SRS\_SecOC\_00032

SRS\_SecOC\_00001, SRS\_SecOC\_00002, SRS\_SecOC\_00003, SRS\_SecOC\_00005, SRS\_SecOC\_00006, SRS\_SecOC\_00007,

8 of 20 Document ID 653: AUTOSAR\_CP\_SRS\_SecureOnboardCommunication

SRS\_SecOC\_00010, SRS\_SecOC\_00013, SRS\_SecOC\_00017, SRS\_SecOC\_00020, SRS\_SecOC\_00021, SRS\_SecOC\_00022, SRS\_SecOC\_00025, SRS\_SecOC\_00026, SRS\_SecOC\_00028, SRS\_SecOC\_00030

SRS\_SecOC\_00001, SRS\_SecOC\_00002, SRS\_SecOC\_00003, SRS\_SecOC\_00005, SRS\_SecOC\_00006, SRS\_SecOC\_00007, SRS\_SecOC\_00013, SRS\_SecOC\_00017, SRS\_SecOC\_00020, SRS\_SecOC\_00021, SRS\_SecOC\_00022, SRS\_SecOC\_00025, SRS\_SecOC\_00026, SRS\_SecOC\_00028, SRS\_SecOC\_00029, SRS\_SecOC\_00030

SRS\_SecOC\_00001, SRS\_SecOC\_00002, SRS\_SecOC\_00003, SRS\_SecOC\_00005, SRS\_SecOC\_00006, SRS\_SecOC\_00007, SRS\_SecOC\_00013, SRS\_SecOC\_00017, SRS\_SecOC\_00020, SRS\_SecOC\_00021, SRS\_SecOC\_00022, SRS\_SecOC\_00025, SRS\_SecOC\_00026, SRS\_SecOC\_00028,

SRS\_SecOC\_00001, SRS\_SecOC\_00002, SRS\_SecOC\_00003, SRS\_SecOC\_00005,

SRS\_SecOC\_00030

SRS\_SecOC\_00006

RS\_BRF\_02036 AUTOSAR shall support

RS\_BRF\_02037 AUTOSAR shall support

RS\_BRF\_02200 AUTOSAR diagnostic

Verification

Verification

Message Data Freshness

Message Data Integrity

shall provide external access to internal configuration and calibration data

9 of 20 Document ID 653: AUTOSAR\_CP\_SRS\_SecureOnboardCommunication

<span id="page-9-0"></span>**5 Template for Requirements Specific**

<span id="page-9-1"></span>**5.1 Template for Requirements Specification**

exchanging information over an automotive embedded network.

The purpose of the secure on-board Communication (SecOC) module is to provide an AUTOSAR BSW Module to transmit secured data between two or more peers

<span id="page-9-2"></span>The requirement structure is defined in TPS\_StdT\_00077.

**5.2 Functional Overview**

10 of 20 Document ID 653: AUTOSAR\_CP\_SRS\_SecureOnboardCommunication

**Figure 1: Message Authentication and Freshness Verification**

<span id="page-10-0"></span>**6 Requirement Specification**

*Dependencies:* [SRS\_SecOC\_00003]

*Dependencies:* [SRS\_SecOC\_00007]

**/ requirements** ⌈

**6.1.1.1 [SRS\_SecOC\_00001] Selection of Authentic I-PDU** ⌈

need to be secured.

*Description:* It shall be configurable, which Authentic I-PDU is to be secured.

specific level of security is realized.

⌋(*RS\_BRF\_02035,RS\_BRF\_02036,RS\_BRF\_02037,RS\_BRF\_02200*)

⌋(*RS\_BRF\_02035,RS\_BRF\_02036,RS\_BRF\_02037,RS\_BRF\_02200*)

*Description:* Different security properties shall be configurable.

⌋(*RS\_BRF\_02035,RS\_BRF\_02036,RS\_BRF\_02037,RS\_BRF\_02200*)

be configurable.

*Rationale:* It is necessary to be able to select and configure the Authentic I-PDUs that

*Use Case:* The SecOC configurator selects the PDU IDs that refer to I-PDUs that shall

**6.1.1.2 [SRS\_SecOC\_00002] Range of verification retry by the receiver** ⌈

*Description:* The range of verification retry with self-updated freshness information shall

*Rationale:* When the receiver is allowed to perform verification retry over a given

desired robustness of the SecOC module. *Use Case:* The security expert and the system designer configure the number of

**6.1.1.3 [SRS\_SecOC\_00003] Configuration of different security properties**

*Rationale:* The assessment may vary in several parameters and its security needs.

*Use Case:* Security experts define the different security properties. For every message

means of a set of adequate parameters.

be secured. He/she adds security related configuration data so that a

message with self-updated freshness information, it is necessary to be able to configure the number of retries which are acceptable to match with the

Thus the level of protection shall be configurable to adapt to these needs by

with security protection needs, the appropriate properties may be selected.

verification retries that are acceptable from a security perspective.

<span id="page-10-1"></span>**6.1 Functional Requirements**

<span id="page-10-2"></span>**6.1.1 Configuration**

*Supporting Material:*

*Supporting Material:*

*Dependencies: Supporting Material:*

*Type:* Valid

*Type:* Valid

*Type:* Valid

11 of 20 Document ID 653: AUTOSAR\_CP\_SRS\_SecureOnboardCommunication

Freshness Values) to perform its operations. Therefore, this information shall

counter and the properties that are used for the processing of its incoming

get recovered and configured before it starts its processing operation.

**6.1.2.1 [SRS\_SecOC\_00005] Initialisation of security information** ⌈

*Description:* The SecOC module's security configuration shall get initialised at module

*Rationale:* The SecOC module needs security configuration information (Key-IDs,

*Use Case:* The SecOC loads the ID of the PDUs, the authorized authentication retry

communications from upper and lower layers. *Dependencies:* [SRS\_SecOC\_00001], [SRS\_SecOC\_00002], [SRS\_SecOC\_00003]

<span id="page-11-1"></span>⌋(*RS\_BRF\_02035,RS\_BRF\_02036,RS\_BRF\_02037,RS\_BRF\_02200*)

reasons, requiring it so be sent separately.

**[SRS\_SecOC\_00026] Capability to transmit data and authentication** 

*Description:* SecOC shall support transmitting the Authentic I-PDU and its Authenticator in

*Rationale:* It may not be possible to secure a message by appending additional data for several

*Use Case:* The data to be authenticated takes up too much space inside the transmitted messages to add an authenticator of acceptable length

updated to support the modified message's content

**[SRS\_SecOC\_00028] Properly match up data and authentication information** 

when transmitting them in separate messages.

*Description:* SecOC shall ensure that an Authentic I-PDU is verified using the correct Authenticator

*Rationale:* When an Authentic I-PDU and its authenticator are transmitted in separate messages

this as an attack, even though messages just have been genuinely lost. *Use Case:* If an upper layer is responsible for detecting security attacks based on the information

then either message may be lost during transmission. In this case SecOC may match up two non-corresponsing messages and try to verify an Authentic I-PDU with an Authenticator that does not match. This verification will necessarily fail and SecOC may send a verification error to the upper layers. The application layer may categorize

from SecOC then SecOC needs to provide information which is accurate. Message loss should be reported as such independent of the cause (e.g. hardware failure or

 A preexisting message needs to be secured for some receivers but for others A preexisting message needs to be secured but not all receivers can be

<span id="page-11-0"></span>**6.1.2 Initialisation**

*Supporting Material:*

**6.1.3 Normal operations**

**information separately**

*Type:* Valid

*Dependencies:* - *Supporting Material:*

**when verifying**

*Type:* Valid

⌈

-

⌈

*Type:* Valid

start-up.

separate messages.

⌋(*RS\_BRF\_02035,RS\_BRF\_02036,RS\_BRF\_02037)*

denial of service).

*Dependencies:* **SRS\_SecOC\_00026**

12 of 20 Document ID 653: AUTOSAR\_CP\_SRS\_SecureOnboardCommunication

*Supporting Material:*

**modules**

*Supporting Material:*

*Type:* Valid

⌈

⌈

⌈

-

-

*Type:* Valid

⌋(*RS\_BRF\_02035,RS\_BRF\_02036,RS\_BRF\_02037*)

lower layer modules.

*Dependencies:* **SRS\_SecOC\_00010, SRS\_SecOC\_00012**

⌋(*RS\_BRF\_01720, RS\_BRF\_01728, RS\_BRF\_01760*)

**Authentic I-PDU**

*Dependencies:* [SRS\_SecOC\_00001]

*Supporting Material:*

*Type:* Valid

**[SRS\_SecOC\_00032] Interaction decoupling between upper and lower layer** 

*Description:* The SecOC module shall decouple its interaction between upper layer modules and

*Rationale:* To simplify the SecOC, an upper module will complete providing the Authentic I-PDU

supported for Transport Protocol used at both upper and lower layers. *Use Case:* Configure the interface between an upper layer module and SecOC independently from the interface between the lower layer module and SecOC.

**6.1.3.1 [SRS\_SecOC\_00006] Creation of a Secured I-PDU from an** 

*Description:* The security information (MAC and Freshness Counter) shall be

*Rationale:* In order for a receiver to verify a message came from a trusted sender and

with the information which it has to be secured.

*Use Case:* An authentic I-PDU is configured as secured by the SecOC configuration

secured PDU to other software layers.

is added to create a secured I-PDU.

**6.1.3.2 [SRS\_SecOC\_00007] Verification retry by the receiver**

⌋(*RS\_BRF\_02035,RS\_BRF\_02036,RS\_BRF\_02037,RS\_BRF\_02200*)

protocol capabilities.

and only then will the SecOC start and complete the generation and provisioning of the Secured I-PDU to a lower layer module. This means that on-the-fly operation is not

> communicated together with the authentic I-PDU and result in a secured I-PDU that can be transmitted in an L-PDU or an N-PDU depending on the

has not been intentionally modified, it is necessary that the SecOC module of a sender is capable of communicating verification information together

The sender and the receiver SecOC module shall be able to process the message together with its additional security information (MAC and freshness counter) to perform the verification process before providing the

developer. When it is processed by the SecOC module, security information

provide a way to retry verification processing with self-calculated freshness

information until verification succeeds with a configurable range.

13 of 20 Document ID 653: AUTOSAR\_CP\_SRS\_SecureOnboardCommunication

*Description:* Upon verification failure on the received side, the SecOC module shall

to a verification failure when verification attempts remain in a configurable acceptable range. It is therefore necessary to allow the receiver of a secured message to reattempt verification with self-updated freshness information until the maximum number of configured reattempts is reached.

be reprocessed by the receiver using different self-calculated freshness

*Rationale:* Loss of synchronization between the sender and the receiver shall not lead

*Use Case:* When the verification of a received Secured I-PDU fails, the same data can

**6.1.3.3 [SRS\_SecOC\_00010] Communication security is available for all** 

*Description:* The concept shall provide mechanisms for secure communication from one

contain values required for different allocated functions.

parking brake unit indicating a request to release the break;

Example for 1:n: The speed value is required for different functions in the vehicle which may be allocated to different ECUs, such as speedometer,

In both examples, the sink ECU(s) shall be able to verify that the signals were sent by a sufficiently privileged source ECU and are transmitted unmodified. Data verification shall be performed, independently from other possible receivers, by every ECU. Receivers without security requirements shall be able to receive and use the signal data without the need to perform

generated and maintained by an external component. This can be done either by a software component (SW-C) or a complex device

This cannot be described in an AUTOSAR specification nor can be implemented and maintained in an AUTOSAR module. To provide higher flexibility to the freshness, the construction of freshness shall

*Rationale:* Some signals may be intended to be used by only one ECU, while others

*Use Case:* Example for 1:1: The body control ECU should send a message to the

**communication paradigms of AUTOSAR** 

source ECU to one or more ECUs.

cruise control or navigation system.

any additional computation.

⌋(*RS\_BRF\_02035,RS\_BRF\_01720,RS\_BRF\_01728,RS\_BRF\_01736,* 

**6.1.3.4 [SRS\_SecOC\_00029] Flexible freshness construction** 

*Description:* The generation of freshness for an Authentic-PDU shall be

*Rationale:* There are different approaches from OEMs to generate freshness.

be located in a separate software module. *Use Case:* Provide a flexible way to generated freshness for a secured PDU.

[SRS\_SECOC\_00005], [SRS\_SECOC\_00005]

driver (CD)

*Dependencies:* [SRS\_SECOC\_00002], [SRS\_SECOC\_00003],

information.

⌋(*RS\_BRF\_02035,RS\_BRF\_02036,RS\_BRF\_02037*)

*Dependencies:* [SRS\_SecOC\_00002]

*Supporting Material:*

*Dependencies: Supporting Material:*

⌈

*Type:* Valid

*RS\_BRF\_01744,RS\_BRF\_01784*)

*Type* Valid

*Supporting Material:* ⌋(*RS\_BRF\_02036*)

⌈

14 of 20 Document ID 653: AUTOSAR\_CP\_SRS\_SecureOnboardCommunication

**6.1.3.5 [SRS\_SecOC\_00012] Support of Automotive BUS Systems**

environments

**PDU without Authentication**

of PDUs.

**and dynamic length Authentic I-PDUs**

PDUs.

payload. *Use Case:* Dynamic length PDU on CAN FD and FlexRay

*Dependencies:* [SRS\_SecOC\_00012]

*Description:* The SecOC module shall be applicable for the different kind of bus systems

*Rationale:* All bus protocols supported by Autosar shall benefit from the SecOC design *Use Case:* Low bandwidth busses like CAN shall be supported as well as technologies

**6.1.3.6 [SRS\_SecOC\_00030] Support of capability to extract Authentic I-**

*Description:* The SecOC module shall be capable to extract Authentic I-PDU from Secured I-PDU, without Authentication.

**6.1.3.7 [SRS\_SecOC\_00031] Support of padding at lower layer modules** 

*Description:* The SecOC module shall be applicable for the use cases with

*Rationale:* At receiver side, received Secured I-PDU containing dynamic length

*Rationale:* SecOC can be used as an extractor of Authentic I-PDU from

for large data link, like Ethernet.

⌋(*RS\_BRF\_01704,RS\_BRF\_01712,RS\_BRF\_01752,RS\_BRF\_01760,* 

that are supported by AUTOSAR and that are typical for automotive

Secured I-PDU, to enable low latency GW behaviour when a part of downstream communication clusters doesn't require authentication

padding at lower layer modules and with dynamic length Authentic I-

Authentic I-PDU may also conatin padding bytes (added by lower layer modules of sender side, to fit to bus-specific L-PDU length constraints, e.g. CAN FD and FlexRay). In such case, receivers cannot identify number of bytes / byte position of the received

⌈

⌈

⌈

*Type:* Valid

*RS\_BRF\_01768,RS\_BRF\_01776* )

*Type* Valid

*Use Case:* Gateway

*Type* Valid

*Supporting Material:*

*Supporting Material:*

*Dependencies:* [SRS\_SecOC\_00025]

⌋(RS\_BRF\_02035,RS\_BRF\_02036, RS\_BRF\_02037)

*Dependencies: Supporting Material:*

15 of 20 Document ID 653: AUTOSAR\_CP\_SRS\_SecureOnboardCommunication

⌋([RS\_BRF\_01568] [RS\_BRF\_01649] [RS\_BRF\_01712] [RS\_BRF\_01716] [RS\_BRF\_01752] [RS\_BRF\_02035] [RS\_BRF\_02036] [RS\_BRF\_02037])

<span id="page-15-0"></span>**6.1.4 Support for end-to-end and point-to-point protection** 

transmission path).

**protection**⌈

*Type:* Valid

*Type:* Valid

*Dependencies: Supporting Material:*

*Dependencies: Supporting Material:*

End point of communication is defined by an ECU and not by a SWC.

*Description:* Support for end-to-end and point-to-point protection.

authentication.

not secured.

⌋(*RS\_BRF\_02035,RS\_BRF\_02036,RS\_BRF\_02037*)

⌋(*RS\_BRF\_02035,RS\_BRF\_02036,RS\_BRF\_02037*)

be trusted by the receiving entity.

**6.1.4.2 [SRS\_SecOC\_00017] PDU security information override** ⌈

*Use Case:* When a receiver detects an attack or assumes it is not correctly

the communication channel.

*Description:* It shall be possible to override the verification result for PDUs to force

*Rationale:* When an attack has been detected or the system cannot be trusted, the

If data is not directly transmitted over a direct connection or bus system but rather over several hops or via a gateway, there are two modes of protection which both shall be supported by the SecOC module: end-to-end and point-to-point protection.

verification is performed several times (i.e. on each receiver of the

communications are secured between the sender and the receiver(s)

sender side and verification is performed once at the receiver(s) side.

 Definition of point to point secured communication: In a point-to-point scheme the communications are secured between each single peer of the network transmitting the data, so that in case of multiple hops, an authentication is performed several times (i.e. on each sender of the transmission) path and a

Definition of end to end secured communication: In an end-to-end scheme the

regardless of the intermediate hops. Authentication is performed once at the

**6.1.4.1 [SRS\_SecOC\_00013] Support for end-to-end and point-to-point** 

*Rationale:* While some signals are simply forwarded and no further requirements are

*Use Case:* An ECU communicates data that is transmitted over several logical networks

given for the channel or relaying entities in between, other may pass through relaying entities that can do changes on the packet content and thus need to

with different security properties. A re-authentication gateway bridges the data from a logical network to the other and processes verification and re-

verification failure and thus make the SecOC module reject the message.

verification result shall be overridden to fail to force their rejection regardless of the received security information as long as the communication channel is

synchronized, it can decide to reject messages as long as it does not trust

16 of 20 Document ID 653: AUTOSAR\_CP\_SRS\_SecureOnboardCommunication

**6.1.5.1 [SRS\_SecOC\_00020] Security operational information persistency**⌈

*Description:* The SecOC module shall provide a secured persistency mechanism in NVM

*Rationale:* Security information like freshness counter can be reused when the SecOC

*Use Case:* Security information before the shutdown is reused after the restart of the

**6.1.6.1 [SRS\_SecOC\_00021] Transmitted PDU authentication failure** 

*Description:* Upon authentication failure of an authentic I-PDU, the unsecured PDU shall

*Rationale:* It shall be in the responsibility of the system designer if the same functional

**6.1.6.2 [SRS\_SecOC\_00022] Received PDU verification failure handling**⌈

*Description:* Upon verification failure of a received secured PDU, the authentic PDU shall

*Rationale:* Signal data contained in a secured PDU which resulted in failed verification

*Use Case:* A SWC triggers some failsafe mode when it is notified that the information it is supposed to receive cannot be considered.

PDU or to send an unsecure PDU. *Use Case:* It shall be possible to decide if authentication failure leads to a communication error or not.

⌋(*RS\_BRF\_02035,RS\_BRF\_02036,RS\_BRF\_02037,RS\_BRF\_01600*)

be manipulated.

⌋(*RS\_BRF\_02035,RS\_BRF\_02036,RS\_BRF\_02037*)

shutdown operation is finished.

restart.

module.

<span id="page-16-1"></span>⌋(*RS\_BRF\_02035,RS\_BRF\_02036,RS\_BRF\_02037*)

of security information that is used for its normal operation before the

not get sent or it shall be sent with a default authentication information.

reactivity that is associated to the transmission failure of a given PDU shall remain applicable to its transmission failure when it is secured. When building an Authenticator fails,It shall be possible to decide not to send the

not get propagated to any other module and a notification shall be provided.

shall not be used for further processing since the signal data is considered to

module is shutdown to avoid resynchronization of SecOC modules at each

<span id="page-16-0"></span>**6.1.5 Shutdown Operation**

*Type:* Valid

*Dependencies: Supporting Material:*

*Dependencies: Supporting Material:*

*Dependencies: Supporting Material:*

**6.1.6 Fault Operation**

**handling** ⌈

*Type:* Valid

*Type:* Valid

17 of 20 Document ID 653: AUTOSAR\_CP\_SRS\_SecureOnboardCommunication

<span id="page-17-0"></span>**6.2 Non-Functional Requirements (Qualities)**

**6.2.1.1 [SRS\_SecOC\_00025] Authentication and verification processing** 

*Description:* Authentication and verification processing shall be performed in a timely

*Rationale:* Transmission and reception of time critical signals between the running

time constraints of the concerned signals. *Use Case:* A legitimate authenticated message is verified and passed to the receiving

signals are finally rejected.

errors.

⌋(*RS\_BRF\_02035,RS\_BRF\_02036,RS\_BRF\_02037*)

*Dependencies:* [SRS\_SecOC\_00014]

*Supporting Material:*

fashion so that the real time critical signals do not get affected.

applications of two or more peers shall not get penalised by the additional processing of their underlying communication software layers such that the

SWC within the expected timeframe without experiencing signal monitoring

It is necessary that when time critical signals transmitted and received through a Secured I-PDU, the additional processing required by the SecOC module remains under a value that is predictable and compatible with the

<span id="page-17-1"></span>**6.2.1 Timing Requirements**

**time** ⌈ *Type:* Valid

18 of 20 Document ID 653: AUTOSAR\_CP\_SRS\_SecureOnboardCommunication

<span id="page-18-0"></span>**7 References**

[DOC\_COM\_TYPES]

[DOC\_VFB]

[DOC\_ECUC]

[DOC\_SWS\_COM]

[DOC\_SWS\_LDCOM]

[DOC\_TR\_Glossary] Glossary

[DOC\_RS\_Features]

[DOC\_TPS\_STDT]

<span id="page-18-1"></span>**7.1 Deliverables of AUTOSAR**

[DOC\_LayeredSoftwareArchitecture] Layered Sofware Architecture

AUTOSAR\_CP\_EXP\_LayeredSoftwareArchitecture.pdf

AUTOSAR\_CP\_SWS\_CommunicationStackTypes.pdf

Specification of Communication Stack Types

Specification of the Virtual Functional Bus

AUTOSAR\_CP\_TPS\_ECUConfiguration.pdf

AUTOSAR\_CP\_SWS\_LargeDataCOM.pdf

AUTOSAR\_CP\_EXP\_VFB.pdf

Specification of ECU Configuration

Specification of Communication AUTOSAR\_CP\_SWS\_COM.pdf

Specification of Large Data COM

AUTOSAR\_FO\_TR\_Glossary.pdf

[DOC\_SWS\_CryptoServiceManager]

Standardization Template

<span id="page-18-2"></span>**7.2 Related standards and norms**

Requirements on AUTOSAR Features AUTOSAR\_CP\_RS\_Features.pdf

Specification of Crypto Service Manager

AUTOSAR\_CP\_SWS\_CryptoServiceManager

AUTOSAR\_FO\_TPS\_StandardizationTemplate.pdf

19 of 20 Document ID 653: AUTOSAR\_CP\_SRS\_SecureOnboardCommunication

**[DOC\_IEC7498-1]** The Basic Model, IEC Norm, 1994

<http://csrc.nist.gov/publications/fips/fips197/fips-197.pdf>

180-4, Secure Hash Standard (SHS), March 2012 <http://csrc.nist.gov/publications/fips/fips180-4>

Standards Publication, 2001

**[DOC\_FIPS-180-4]** National Institute of Standards and Technology (NIST): FIPS-

Commerce, Information Technology Laboratory (ITL), National Institute of Standards and Technology (NIST), Gaithersburg, MD, USA, Federal Information Processing

**[DOC\_FIPS-197]** Advanced Encryption Standard (AES), U.S. Department of

20 of 20 Document ID 653: AUTOSAR\_CP\_SRS\_SecureOnboardCommunication