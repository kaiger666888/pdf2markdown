**Document Title** Requirements on E2E

**Document Change History**

• Editorial changes

• Editorial changes

• No content changes

• No content changes

added

published

added

5

1 of 28 Document ID 847: AUTOSAR\_FO\_RS\_E2E

• Functional requirements: information

• Requirements moved from CP SRS E2E

• Changed Document Status from Final to

• Functional overview: information added

• Functional requirements: information

(RS\_E2E\_08544, RS\_E2E\_08545, RS\_E2E\_08546, RS\_E2E\_08547,

• New requirements added

RS\_E2E\_08548)

• Editorial changes

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published **Part of AUTOSAR Standard** Foundation **Part of Standard Release** R23-11

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 847

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2019-03-29 1.5.1

2018-10-31 1.5.0

4

2 of 28 Document ID 847: AUTOSAR\_FO\_RS\_E2E

• No content changes

• No content changes

• Editorial changes

"Foundation"–

• Initial release

–Migration of document to standard

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2018-03-29 1.4.0

2017-12-08 1.3.0

2017-10-27 1.2.0

2017-03-31 17-03

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 28 Document ID 847: AUTOSAR\_FO\_RS\_E2E

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Scope of this document](#page-4-0) 5

[2 How to read this document](#page-5-0) 6

[3 Acronyms and Abbreviations](#page-6-0) 7

[4 Functional Overview](#page-7-0) 8

[5 Requirements tracing](#page-13-0) 14

[6 Requirements Specification](#page-14-0) 15

[7 Moved Requirements](#page-25-0) 26

[8 References](#page-26-0) 27

[A Change History](#page-27-0) 28

4 of 28 Document ID 847: AUTOSAR\_FO\_RS\_E2E

[A.1 Change History R23-11](#page-27-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 [A.1.1 Added Requirements in R23-11](#page-27-2) . . . . . . . . . . . . . . . . . 28 [A.1.2 Changed Requirements in R23-11](#page-27-3) . . . . . . . . . . . . . . . . 28 [A.1.3 Deleted Requirements in R23-11](#page-27-4) . . . . . . . . . . . . . . . . . 28

[6.1 Functional Requirements](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [6.1.1 Supported communication models and features](#page-14-2) . . . . . . . . 15 [6.1.2 E2E detected faults](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . 17 [6.1.3 E2E Algorithms and Profiles](#page-18-0) . . . . . . . . . . . . . . . . . . . 19 [6.2 Safety applicability and overall safety assumptions](#page-22-0) . . . . . . . . . . . . 23 [6.3 E2E Transformer](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [6.4 E2E Library](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24

[4.1 Functional safety and communication](#page-7-1) . . . . . . . . . . . . . . . . . . . . 8 [4.2 Sources of faults in E2E communication](#page-8-0) . . . . . . . . . . . . . . . . . . 9 [4.2.1 Software faults](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [4.2.2 Random hardware faults](#page-8-2) . . . . . . . . . . . . . . . . . . . . . 9 [4.2.3 Transient faults](#page-8-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [4.3 Safe End-to-End communication in AUTOSAR](#page-8-4) . . . . . . . . . . . . . . . 9

[4.3.1 E2E protection concepts](#page-9-0) . . . . . . . . . . . . . . . . . . . . . 10 [4.3.2 Integrity of a communication channel](#page-11-0) . . . . . . . . . . . . . . 12

[2.1 Document Conventions](#page-5-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 6

**Contents**

<span id="page-4-0"></span>**1 Scope of this document**

therefore the End-to-End path just partly.

state.

mechanisms and their usage in AUTOSAR implementations.

This document specifies requirements on the E2E protocol. The E2E protocol defines abstract mechanisms to provide End-to-End communication protection according to requirements of ISO 26262:2018 (all parts) [\[1\]](#page-26-1). These mechanisms shall allow safe data transmission of safety-related data for all integrity levels defined by [\[1\]](#page-26-1) over a nonsafety-related communication path. This document covers the protocol part only and

These requirements shall be used as a basis for the specification of detailed E2E

Note: The document contains well known requirements from classic platform documents and brings in new requirements for the adaptive platform as far as foreseen. Use cases for E2E protection in adaptive platform are under elaboration. More details

This is a draft specification to indicate the intended scope and direction of discussion to the AUTOSAR development community. This specification has seen less quality measures, less discussions among partners and may, generally, be in a less mature

5 of 28 Document ID 847: AUTOSAR\_FO\_RS\_E2E

on the relevant use cases will be added within next version of this document.

<span id="page-5-0"></span>**2 How to read this document**

The representation of requirements in AUTOSAR documents follows the table specified in [TPS\_STDT\_00078], see Standardization Template, chapter Support for Traceability

The verbal forms for the expression of obligation specified in [TPS\_STDT\_00053] shall be used to indicate requirements, see Standardization Template, chapter Support for

6 of 28 Document ID 847: AUTOSAR\_FO\_RS\_E2E

<span id="page-5-1"></span>**2.1 Document Conventions**

([\[2\]](#page-26-2)).

Traceability ([\[2\]](#page-26-2)).

<span id="page-6-0"></span>**3 Acronyms and Abbreviations**

**Acronym / Abbreviation: Description:**

E2E End-to-End.

The glossary below includes acronyms and abbreviations relevant to

E2E Profile A set of combined E2E measures as efficient solution for a particular communication stack.

BER Bit Error Rate - a rate of corrupted bits in a byte stream, e.g. 1e-5.

**Table 3.1: Acronyms and Abbreviations**

7 of 28 Document ID 847: AUTOSAR\_FO\_RS\_E2E

AUTOSAR\_RS\_E2E that are not included in the AUTOSAR glossary [\[3\]](#page-26-3).

<span id="page-7-0"></span>**4 Functional Overview**

architecture and by means of verification).

coverage, safe failure fraction) and

of dangerous failure on demand).

<span id="page-7-1"></span>**4.1 Functional safety and communication**

26262-6:2018, annex D.2.4).

Incorrect sequence of informa-

Asymmetric information sent from a sender to multiple

Information from a sender received by only a subset of the

Blocking access to a communi-

tion

receivers

receivers

cation channel

**Type of communication fault Description**

means that:

Safety-related automotive systems often use a safe data transmission to protect communication between components (as required by ISO 26262:2018 (all parts) [\[1\]](#page-26-1)), which

1. Communication errors shall be prevented (e.g. by means of appropriate software

2. If error prevention alone is insufficient (e.g. for inter-ECU communication), then

With respect to the exchange of information in safety-related systems, the mechanisms for the in-time detection of causes for faults, or effects of faults as listed below, can be used to design suitable safety concepts, e.g. to achieve freedom from interference between system elements sharing a common communication infrastructure (see ISO

Repetition of information A type of communication fault, where information is received

Loss of information A type of communication fault, where information or parts of in-

Delay of information A type of communication fault, where information is received later

Insertion of information A type of communication fault, where additional information is

Masquerading A type of communication fault, where non-authentic information

Incorrect addressing A type of communication fault, where information is accepted

ent information from the same sender.

Corruption of information A type of communication fault, which changes information.

ceive the information.

cation channel is blocked.

8 of 28 Document ID 847: AUTOSAR\_FO\_RS\_E2E

formation are removed from a stream of transmitted information.

A type of communication fault, which modifies the sequence of

A type of communication fault, where receivers do receive differ-

A type of communication fault, where some receivers do not re-

A type of communication fault, where the access to a communi-

inserted into a stream of transmitted information.

is accepted as authentic information by a receiver.

from an incorrect sender or by an incorrect receiver.

the information in a stream of transmitted information.

more than once.

than expected.

• the errors shall be detected at runtime to a sufficient degree (cf. diagnostic

• the rate of undetected dangerous errors shall be below some allowed limit (cf. residual error rate, probability of dangerous failure per hour or probability

<span id="page-8-0"></span>**4.2 Sources of faults in E2E communication**

These three sources are described in the sections below.

communication faults arising from:

2. Random hardware faults,

<span id="page-8-2"></span>**4.2.2 Random hardware faults**

<span id="page-8-3"></span>**4.2.3 Transient faults**

standard code like wrappers.

(e.g. vibration).

1. Software faults,

3. Transient faults

<span id="page-8-1"></span>**4.2.1 Software faults**

E2E communication protection aims to detect and mitigate the causes for or effects of

Software like, communication stack modules and RTE, may contain faults, which are of a systematic nature. Systematic faults may occur in any stage of the system's life cycle including specification, design, manufacturing, operation, and maintenance, and they will always appear when the circumstances (e.g. trigger conditions for the rootcause) are the same. The consequences of software faults can be failures of the communication, like interruption of sending of data, overrun of the receiver (e.g. buffer overflow), or underrun of the sender (e.g. buffer empty). To prevent (or to handle) resulting failures the appropriate technical measures to detect and handle such faults

A random hardware fault is typically the result of electrical overload, degradation, aging or exposure to external influences (e.g. environmental stress) of hardware parts. A random hardware fault cannot be avoided completely, but its probability can be evaluated

Transient faults typically result from external influences or environmental stress, this includes influences like EMI, ESD, humidity, corrosion, temperature or mechanical stress

To provide a safe End-to-End communication, a solution shall be integrated within the AUTOSAR methodology which does require no or a minimal amount of additional non-

9 of 28 Document ID 847: AUTOSAR\_FO\_RS\_E2E

(e.g. program flow monitoring or E2E supervision) have to be considered.

and appropriate technical measures can be implemented (e.g. diagnostics).

<span id="page-8-4"></span>**4.3 Safe End-to-End communication in AUTOSAR**

The functionality of End-to-End communication protection is to be supported by the

• Mechanisms to detect a subset of communication faults listed in 4.1. The relevant communication faults depend on the type of communication (e.g. periodic, non-

• The definition of profiles 1, 2, 4, 5, 6, 7, 11 and 22 including check and protect functions for one single data transfer. The appropriate profile is to be selected according to the used physical bus layer and the size of the transferred data.

• An optional state machine describing the logical algorithm of E2E monitoring and state handling for a number of data transfers between two dedicated

Note: Additional architectural measures may be necessary to ensure safe operation of

An E2E protection concept is more than just adding adequate safety mechanisms to data elements (e.g. using E2E Profile 1 or 2). To ensure the integrity of a communication channel with the required safety integrity level acc. to ISO 26262 the E2E protection concept needs to consider the safety-related properties of the data transmitted via a bus network that requires protection. Basic principles to implement an E2E protection concept that focuses on correctness, consistency, completeness, timeliness and the detection of non-availability of data are provided in this chapter.

Note: For an E2E protection concept that focuses on ensuring the availability of data, an implementation of the communication channel with a sufficient fault tolerance is

Note: The usage of redundant communication channels may create a need for additional safety mechanisms (e.g. to ensure the consistency of the data streams

1. The infrastructure used for data transmission (e.g. Buses, Gateways, etc.) is designed and implemented in such way that it cannot systematically interfere with the used E2E protection (e.g. by unpacking and changing protected data).

<span id="page-9-1"></span><sup>1</sup>These aspects are described based for a sender/receiver type of communication but apply more or

10 of 28 Document ID 847: AUTOSAR\_FO\_RS\_E2E

:

communication partners independent of the used profile.

E2E protocol.

The E2E protocol provides

periodic, sender/receiver, etc.).

the E2E protocol implementation.

<span id="page-9-0"></span>**4.3.1 E2E protection concepts**

when transmitted independently).

less in same sense to other types of communication.

needed (e.g. using independent redundant channels).

Typical basic principles for effective E2E protection concepts are[1](#page-9-1)

2. In case of an internal fault during provision of data,

• the provider (e.g. sender or client) of the data

nisms prior to their transmission.

In this context valid data means:

**–** ensures that it sends out valid data, only.

out valid data on a regular basis (e.g. cyclic).

• the consumer (e.g. receiver, client or server) of the data

3. In normal operation mode,

ifier)

value)

cation stack).

out monitoring.

behavior of receiver).

4. In case a communication fault is detected

fail-silent behavior of sender in case of a severe fault).

• the provider (e.g. sender or client) ensures that it sends out either data explicitly labeled as invalid (i.e. only the specific data elements that are possibly affected by this internal fault) or else no data (i.e. fail-safe respectively

**–** groups the data as pre- determined (e.g. to ensure consistency for a set of data) and protects the grouped data with suitable protection mecha-

∗ Data fully complying with their required safety-related properties

∗ Data complying with their required safety-related properties to the extent signaled by an additionally provided qualifier (i.e. signal qual-

∗ Data explicitly labeled as invalid data (e.g. using a signal invalid

**–** ensures in case of periodic/ mixed periodic communication that it sends

**–** monitors whether new data has arrived on a regular basis (e.g. cyclic) independently from an external trigger condition coming from elements to which it wants to achieve freedom from interference (e.g. communi-

**–** is able to detect relevant communication faults within its determined time interval by evaluating the protection mechanisms of the received data and in case of periodic/ mixed periodic communication its internal time-

• the consumer of the protected data (e.g. receiver, client or server) autonomously initiates the necessary reactions to mitigate the detected communication fault within its determined time interval in compliance with the functional safety concept of the system (i.e. fail-safe respectively fail-silent

5. Based on the ISO26262 the fault tolerance time interval (FTTI) of the respective safety-related system is the allowed time interval for fault detection and mitigation

11 of 28 Document ID 847: AUTOSAR\_FO\_RS\_E2E

including the relevant data exchange part and the corresponding communication

• The fault tolerance time interval concerning the whole system (absolute FTTI), the allowed time interval includes the allowed time interval for the detection and mitigation of faults at the provider of the date (e.g. sender), the time interval required for robustness of data transmission during normal operation (e.g. to compensate gateways) and the allowed time interval for the detection and mitigation of faults at the consumer of the data (e.g.

• The fault tolerance time interval concerning the data exchange part and the corresponding communication path only (relative FTTI), corresponds to the maximum tolerated duration of erroneous data, and is thus the allowed time interval for the detection and mitigation of faults at the consumer of the data

To determine the integrity of communication and to distinguish if the received data are

• monitor all evaluation results of a number of protected data received within a determined time interval for error detection and qualification tEDQ up to the data

To implement the monitoring function the consumer of the protected data (e.g. receiver) creates a history of the received data. Valid received data are stored with a history as

To do so, each recently received valid message is stored as Generation 0 having a reference value indicating its age set to 0. Every time the consumer of the protected data (e.g. receiver) checks for reception of new data it increments the age of its already received data by 1. Stored data can be used as basis for a safety related functionality provided by the consumer of the protected data (e.g. receiver) as long as its age reference value is less a determined boundary value N. The parameter N can be derived by dividing the determined time interval for error detection and qualification tEDQ with the cycle time used for its regular transmission (e.g. for a receiver having a tEDQ = 160ms

12 of 28 Document ID 847: AUTOSAR\_FO\_RS\_E2E

path.

receiver).

(e.g. receiver).

received at last.

follows:

• etc.

<span id="page-11-0"></span>**4.3.2 Integrity of a communication channel**

valid the consumer of the data (e.g. receiver) can:

• evaluate each received protected message separately and

• Generation 0 is the latest (up to date) received valid data

and a regular cycle time of 20ms the value N = 160ms/20ms = 8).

• Generation 1 is the second-latest received valid data

• Generation 2 is the third-latest received valid data

In case that sufficiently up to date data is no longer available, the consumer's (e.g. receiver's) application applies a safe reaction determined in the safety concept. Such

13 of 28 Document ID 847: AUTOSAR\_FO\_RS\_E2E

reaction can be a degraded mode.

<span id="page-13-0"></span>**5 Requirements tracing**

<span id="page-13-9"></span>**[RS\_BRF\_00110]** AUTOSAR shall offer safety

<span id="page-13-6"></span>**[RS\_BRF\_01056]** AUTOSAR BSW modules shall

<span id="page-13-7"></span>**[RS\_BRF\_01280]** AUTOSAR RTE shall offer the

<span id="page-13-2"></span>**[RS\_Main\_01002]** AUTOSAR shall support

<span id="page-13-3"></span>**[RS\_Main\_01003]** AUTOSAR shall support

<span id="page-13-5"></span>**[RS\_SAF\_31301]** E2E Protection with E2E Transformer and E2E Library

<span id="page-13-4"></span>**[RS\_SAF\_31302]** Allow integrators to configure safety

faults

<span id="page-13-8"></span>**[RS\_BRF\_02104]** AUTOSAR shall provide end-to-end

**Requirement Description Satisfied by**

mechanisms to protect safety-related data communication against communication errors

external interfaces between Software Components and between Software

provide standardized interfaces

protection algorithms as a library

service-oriented communication

mechanisms to detect communication

data-oriented communication

Components and BSW

The following table references the features and links to the fulfillments of these.

<span id="page-13-1"></span>**[RS\_Main\_00010]** Safety Mechanisms [\[RS\\_E2E\\_08527\]](#page-22-2) [\[RS\\_E2E\\_08528\]](#page-18-1) [\[RS\\_E2E\\_08529\]](#page-20-0)

**Table 5.1: RequirementsTracing**

14 of 28 Document ID 847: AUTOSAR\_FO\_RS\_E2E

[\[RS\\_E2E\\_08537\]](#page-24-0)

[\[RS\\_E2E\\_08538\]](#page-23-1)

[\[RS\\_E2E\\_08538\]](#page-23-1)

[\[RS\\_E2E\\_08531\]](#page-24-1) [\[RS\\_E2E\\_08537\]](#page-24-0)

[\[RS\\_E2E\\_08540\]](#page-14-3) [\[RS\\_E2E\\_08541\]](#page-15-0)

[\[RS\\_E2E\\_08540\]](#page-14-3) [\[RS\\_E2E\\_08541\]](#page-15-0)

[\[RS\\_E2E\\_08546\]](#page-17-1) [\[RS\\_E2E\\_08547\]](#page-17-2)

[\[RS\\_E2E\\_08530\]](#page-19-0) [\[RS\\_E2E\\_08533\]](#page-20-1) [\[RS\\_E2E\\_08534\]](#page-21-0) [\[RS\\_E2E\\_08539\]](#page-21-1) [\[RS\\_E2E\\_08540\]](#page-14-3) [\[RS\\_E2E\\_08541\]](#page-15-0) [\[RS\\_E2E\\_08542\]](#page-15-1) [\[RS\\_E2E\\_08543\]](#page-15-2) [\[RS\\_E2E\\_08544\]](#page-16-1) [\[RS\\_E2E\\_08545\]](#page-17-0) [\[RS\\_E2E\\_08546\]](#page-17-1) [\[RS\\_E2E\\_08547\]](#page-17-2) [\[RS\\_E2E\\_08548\]](#page-21-2) [\[RS\\_E2E\\_08549\]](#page-19-1) [\[RS\\_E2E\\_08550\]](#page-22-3)

[\[RS\\_E2E\\_08538\]](#page-23-1) [\[RS\\_E2E\\_08544\]](#page-16-1) [\[RS\\_E2E\\_08545\]](#page-17-0)

[\[RS\\_E2E\\_08528\]](#page-18-1) [\[RS\\_E2E\\_08539\]](#page-21-1) [\[RS\\_E2E\\_08543\]](#page-15-2)

<span id="page-14-0"></span>**6 Requirements Specification**

<span id="page-14-2"></span>**6.1.1 Supported communication models and features**

• periodic/mixed periodic sender/receiver communication

• periodic/mixed periodic event-based communication

This includes the following periodicity:

*Rationale:* E2E mechanism for message-oriented communication

• periodic

• mixed periodic

interfaces.

c*[\(RS\\_Main\\_00010,](#page-13-1) [RS\\_Main\\_01002,](#page-13-2) [RS\\_Main\\_01003\)](#page-13-3)*

–

E2E protocol is defined to support different types of message-based communication.

• non-periodic method-based communication (client-server communication)

<span id="page-14-3"></span>**[RS\_E2E\_08540] E2E protocol shall support protected periodic/mixed periodic**

The E2E protocol shall support protected periodic communication.

• Sender/receiver communication in CP, e.g. the following use cases

• Events implement message-oriented communication in AP service

**–** Mixed: Receiver being invoked when data arrives and independently.)

**–** Receiver being invoked independently from sender

15 of 28 Document ID 847: AUTOSAR\_FO\_RS\_E2E

**–** Receiver being invoked on arrival of data

<span id="page-14-1"></span>**6.1 Functional Requirements**

Signal-based communication:

Service-oriented communication:

**communication** d

*Dependencies:* –

*AppliesTo:* AP, CP

*Description:*

*Use Case:*

*Supporting Material:*

<span id="page-15-0"></span>**[RS\_E2E\_08541]**{DRAFT} **E2E protocol shall support protected non-periodic**

The following shall be supported:

*Rationale:* E2E mechanism for service-oriented communication

c*[\(RS\\_Main\\_00010,](#page-13-1) [RS\\_Main\\_01002,](#page-13-2) [RS\\_Main\\_01003\)](#page-13-3)*

E2E protocol shall support:

(over-/undersampling)

transmitted data.

–

*Use Case:* Service-oriented client-server communication via SOME/IP methods.

<span id="page-15-1"></span>**[RS\_E2E\_08542]**{DRAFT} **E2E protocol shall support dynamic restart of commu-**

• dynamic restart of communication peers and their late start • different message frequencies/cycles at receiver and sender

Depending on the variance in startup behavior and expected message frequency of the communication partners a later start or over-/undersampling

Communication between applications of main chassis ECU and power steering ECU to prevent an erroneous steering intervention due to a corruption of the

• multiple receivers with different message cycles.

needs to be handled by the protection mechanism.

<span id="page-15-2"></span>**[RS\_E2E\_08543]**{DRAFT} **E2E protocol shall support variable length of transmit-**

*Rationale:* Depending on the used protocol static or dynamic length of transmitted data needs to be handled by the protection mechanism.

5

16 of 28 Document ID 847: AUTOSAR\_FO\_RS\_E2E

*Description:* E2E protocol shall support variable length of transmitted data.

results

–

This E2E protocol shall support protected non-periodic communication.

• Synchronous call (client gets activated when the return is available)

• decision making for applying the method call on server side based on E2E

**communication** d

*Dependencies:* –

*AppliesTo:* AP, CP

*Description:*

*Supporting Material:*

**nication peers** d

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

**ted data** d

*Dependencies:* –

c*[\(RS\\_Main\\_00010\)](#page-13-1)*

*AppliesTo:* AP, CP

4

E2E protocol is defined to cover a number of faults described in 4.1. However, it depends on the type of communication which kind of faults can be detected, e.g. for non-periodic event-based communication loss of communication data cannot be

<span id="page-16-1"></span>**[RS\_E2E\_08544]**{DRAFT} **E2E protocol shall provide a timeout detection mecha-**

*Description:* E2E protocol shall provide a configurable mechanism to detect timeouts and

*Rationale:* This mechanism can be used to detect loss and delay of communication data,

• Detection of lost or delayed messages in periodic sender/receiver

• Detection of lost or delayed events in periodic service-oriented

Note: A timeout detection mechanism to identify lost or delayed method responses in non-periodic method communication cannot be provided by an E2E protocol specification. This kind of mechanism has to be specified and implemented either by the

17 of 28 Document ID 847: AUTOSAR\_FO\_RS\_E2E

application itself or as part of communication management functionality.

as requested by ISO 26262-6:2018.

*Use Case:* E2E protected transmission of a variable length array over SOME/IP.

*Dependencies:* –

*Supporting Material:*

**nism** d

*Dependencies:* –

*Use Case:*

*Supporting Material:*

*AppliesTo:* AP, CP

*AppliesTo:* AP, CP

<span id="page-16-0"></span>**6.1.2 E2E detected faults**

–

c*[\(RS\\_Main\\_00010,](#page-13-1) [RS\\_SAF\\_31302\)](#page-13-4)*

detected by E2E protocol mechanisms.

delayed data.

communication

communication

–

c*[\(RS\\_Main\\_00010,](#page-13-1) [RS\\_SAF\\_31301\)](#page-13-5)*

<span id="page-17-0"></span>**[RS\_E2E\_08545]**{DRAFT} **E2E protocol shall provide a detection mechanism for**

<span id="page-17-1"></span>**[RS\_E2E\_08546]**{DRAFT} **E2E protocol shall provide a detection mechanism for**

*Rationale:* This mechanism can be used to detect masquerade or incorrect addressing of communication data, as requested by ISO 26262-6:2018.

<span id="page-17-2"></span>**[RS\_E2E\_08547]**{DRAFT} **E2E protocol shall provide a detection mechanism for**

*Description:* E2E protocol shall provide a detection mechanism for repetition, insertion or

*Rationale:* This mechanism can be used to detect repeated, inserted communication data

5

18 of 28 Document ID 847: AUTOSAR\_FO\_RS\_E2E

or data with incorrect sequence, as requested by ISO 26262-6:2018.

*Description:* E2E protocol shall provide a detection mechanism for masquerading or

• Detection of corrupted messages in sender/receiver communication

• Detection of corrupted messages in periodic event-based communication • Detection of corrupted method requests/responses in non- periodic method

• Detection of masquerading or incorrect addressed data in sender/receiver

• Detection of masquerading or incorrect addressed data in non- periodic

• Detection of masquerading or incorrect addressed data in periodic

*Description:* E2E protocol shall provide a detection mechanism for corrupted data

requested by ISO 26262-6:2018.

requests

–

c*[\(RS\\_Main\\_00010,](#page-13-1) [RS\\_SAF\\_31301\)](#page-13-5)*

**masquerade or incorrect addressing** d

–

c*[\(RS\\_Main\\_00010,](#page-13-1) [RS\\_SAF\\_31301\)](#page-13-5)*

incorrect addressing

communication

**repetition, insertion or incorrect sequence of data** d

incorrect sequence of data

event-based communication

method request/responses

*Rationale:* This mechanism can be used to detect corrupted communication data, as

**corrupted data** d

*Dependencies:* –

*Dependencies:* –

*Use Case:*

*Supporting Material:*

*AppliesTo:* AP, CP

*Use Case:*

*Supporting Material:*

*AppliesTo:* AP, CP

4

messages in sender/receiver communication

messages in periodic event-based communication

E2E protocol is defined to cover various sizes of exchanged data and different types of physical bus medium. Therefore, a number of E2E profiles are created. Each E2E

• Detection of repeated, inserted messages or incorrect sequence of

• Detection of repeated, inserted messages or incorrect sequence of

• Detection of repeated method responses in non-periodic method requests

E2E protocol shall provide E2E profiles, where each E2E profile completely defines a particular safety protocol (including header structure, behavior as state machine, error handling etc). Each E2E profile shall be an efficient solution for a particular communication stack used underneath (which are either FlexRay, CAN, CAN FD, LIN or Ethernet), used data length and data frequency, and the required integrity level (see [\[1\]](#page-26-1)) of the exchanged data. Note: Each communication stack (e.g. FlexRay) has different BER, which

The profiles are supposed to cover typical combinations of above factors.

*Dependencies:* –

*Use Case:*

*Supporting Material:*

*Description:*

*Dependencies:* –

*AppliesTo:* AP, CP

*AppliesTo:* AP, CP

–

c*[\(RS\\_Main\\_00010,](#page-13-1) [RS\\_SAF\\_31301\)](#page-13-5)*

<span id="page-18-0"></span>**6.1.3 E2E Algorithms and Profiles**

profile provides a set of E2E measures as required in 6.1.2.

depends on, for example: • Bit error rate on channel

• FIT values of HW • Number of ECUs

communication system.

<span id="page-18-1"></span>**[RS\_E2E\_08528] E2E protocol shall provide different E2E profiles** d

• Topology (e.g. CAN->Gateway->FR) • Open/closed transmission system

*Rationale:* Interoperability of safety-related communication partners, usage of QM

5

19 of 28 Document ID 847: AUTOSAR\_FO\_RS\_E2E

4

• E2E profile with 16-bit CRC for long FlexRay signals,

<span id="page-19-0"></span>**[RS\_E2E\_08530] Each E2E profile shall define a set of protection mechanisms**

Note: For CP the E2E profiles are provided within the E2E library.

sufficient. Standardized behavior is needed to achieve interoperability.

• Define precisely a set of mechanisms (e.g. CRC of a particular polynomial). • Define its behavior in a semi-formal way (including state machines, error

A profile is not just a list of mechanisms (e.g. CRC8 + sequence number), but the whole logic managing the process. Standardization of header is by far not

Mechanisms are to be defined to detect the communication faults described in

Usually one state machine per profile per communicating partner (sender, receiver, client or server) is sufficient. ECU1 and ECU2 communicating. ECU1

has different implementation of E2E profile than ECU2.

<span id="page-19-1"></span>**[RS\_E2E\_08549]**{DRAFT} **Each E2E profile shall have a unique Profile ID** d

*Rationale:* It needs to be ensured that provider and consumer use the same E2E profile.

20 of 28 Document ID 847: AUTOSAR\_FO\_RS\_E2E

• E2E profile with 8-bit CRC for CAN/CAN FD

• E2E profile with 32/64-bit CRC for Ethernet.

Each E2E profile defined shall:

ISO 26262-6:2018 [\[1\]](#page-26-1), annex D.2.4.

*Description:* Each E2E profile shall have a unique Profile ID.

handling etc.).

*Use Case:*

*Supporting Material:*

**and its behavior** d

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_Main\\_00010\)](#page-13-1)*

*Dependencies:* –

*Use Case:* –

c*[\(RS\\_Main\\_00010\)](#page-13-1)*

*Supporting Material:*

*AppliesTo:* AP, CP

*AppliesTo:* AP, CP

–

–

–

c*[\(RS\\_Main\\_00010,](#page-13-1) [RS\\_SAF\\_31302\)](#page-13-4)*

<span id="page-20-0"></span>**[RS\_E2E\_08529] Each E2E profile shall use an appropriate subset of specific**

Each of the defined E2E profiles shall use an appropriate subset of the

• Sequence counter with different sizes (alternatively used as alive counter)

In other words, mechanisms not listed shall not be used. In each E2E profile, the sequence counter and IDs, if used, should be all part of the transmitted data element. However, it is allowed that in a given profile, the sequence counter and/or IDs are "hidden" (not transmitted), but included in the checksum.

**protection mechanisms** d

following mechanisms:

• Timeout • Length

ID, timeout.

polynomials.

–

–

• CRC with different Bit length

can be realized by AUTOSAR.

**by the underlying physical communication protocol** d

• IDs: Source ID, Destination ID, Data ID

*Rationale:* These are typical mechanisms used for communication protection, and they

*Use Case:* Mechanisms used in an exemplary profile: 4-bit sequence counter, CRC8, Data

<span id="page-20-1"></span>**[RS\_E2E\_08533] CRC used in a E2E profile shall be different than the CRC used**

for which the given profile is supposed to be used with.

*Use Case:* If profile X is supposed to be used only for FlexRay, then its CRC shall be

21 of 28 Document ID 847: AUTOSAR\_FO\_RS\_E2E

different than the one of FlexRay.

CRC used in each E2E profile shall be different than the CRC used by the underlying communication protocols (FlexRay, CAN, CAN FD, LIN, Ethernet),

Using the same polynomials twice (once in com stack and again in E2E) provides significantly lower joint detection rate than using two different

*Description:*

*Dependencies:* –

c*[\(RS\\_Main\\_00010\)](#page-13-1)*

*Supporting Material:*

*Description:*

*Rationale:*

*Supporting Material:*

*Dependencies:* –

c*[\(RS\\_Main\\_00010\)](#page-13-1)*

*AppliesTo:* AP, CP

*AppliesTo:* AP, CP

<span id="page-21-0"></span>**[RS\_E2E\_08534] E2E protocol shall provide E2E Check status to the application**

*Rationale:* Error handling strategies are "application dependent", and cannot be "a priori

<span id="page-21-2"></span>**[RS\_E2E\_08548]**{DRAFT} **E2E protocol shall provide E2E overall state to the ap-**

*Description:* E2E protocol shall optionally provide E2E overall state of the so far checked

*Rationale:* Error handling strategies are "application dependent", and cannot be "a priori

<span id="page-21-1"></span>**[RS\_E2E\_08539] An E2E protection mechanism for inter-ECU communication of**

*Use Case:* Communication between applications of main chassis ECU and power steering

5

22 of 28 Document ID 847: AUTOSAR\_FO\_RS\_E2E

The E2E protocol shall support protection of short (ex. 8 bytes) and large (ex. 4KB, up to 4MB, as application requires), composite data with dynamic-length

Note: The max length of protected data depends on the architecture and needs

over TCP/IP and over LIN/CAN/CAN TP/CAN FD/FlexRay/Ethernet.

to be evaluated by quantitative analysis within the project using the E2E

*Use Case:* Enable error-dependent reaction of the application using E2E protocol.

data to the application layer.

*Description:* E2E protocol shall provide E2E status of a single checked data to the

*Use Case:* Enable error-dependent reaction of the application using E2E protocol.

application layer.

defined".

defined".

–

**short to large data shall be provided** d

ECU.

protocol profile.

*Rationale:* Large, composite data need specific protection mechanisms.

–

*Dependencies:* –

c*[\(RS\\_Main\\_00010\)](#page-13-1)*

*Dependencies:* –

c*[\(RS\\_Main\\_00010\)](#page-13-1)*

*AppliesTo:* AP, CP

*Supporting Material:*

**plication** d

*Supporting Material:*

*Description:*

*Dependencies:* –

*AppliesTo:* AP, CP

*AppliesTo:* AP, CP

d

4

<span id="page-22-3"></span>**[RS\_E2E\_08550] The implementation of the E2E Supervision shall provide at**

*Description:* The implementation of the E2E Supervision shall provide at least one of the

*Use Case:* E2E requires at least one profile to supervise a communication.

<span id="page-22-0"></span>**6.2 Safety applicability and overall safety assumptions**

<span id="page-22-2"></span>**[RS\_E2E\_08527] Implementation of E2E protocol shall fulfill ISO 26262** d

*Description:* The E2E protocol shall be implemented according to ISO 26262 [\[1\]](#page-26-1).

*Rationale:* E2E communication protection is state-of-art in automotive safety-related

*Use Case:* Communication between applications of main chassis ECU and power steering

The E2E Transformer is invoked via RTE and it is placed between the RTE and E2E Library. It is responsible for the configuration and state management of the E2E pro-

23 of 28 Document ID 847: AUTOSAR\_FO\_RS\_E2E

*Rationale:* Implementation of the Protocol requires at least one profile, otherwise the state

*Supporting Material:*

–

c*[\(RS\\_Main\\_00010,](#page-13-1) [RS\\_SAF\\_31302\)](#page-13-4)*

–

E2E Profiles.

series products.

ECU.

–

machine would not work.

**least one of the E2E Profiles** d

*Dependencies:* –

c*[\(RS\\_Main\\_00010\)](#page-13-1)*

*Dependencies:* –

c*[\(RS\\_Main\\_00010\)](#page-13-1)*

<span id="page-22-1"></span>**6.3 E2E Transformer**

*Supporting Material:*

tection.

*AppliesTo:* AP, CP

*Supporting Material:*

*AppliesTo:* AP, CP

<span id="page-23-1"></span>**[RS\_E2E\_08538] An E2E Transformer shall be provided** d

realized without additional integrator code.

transformer.

–

1. E2E profiles 1, 2, 4, 5, 6, 7, 11, 22.

• Topology (e.g. CAN->Gateway->FR)

• Frequency of safety related messages

• Open/closed transmission system

c*[\(RS\\_BRF\\_01056,](#page-13-6) [RS\\_BRF\\_01280,](#page-13-7) [RS\\_SAF\\_31301\)](#page-13-5)*

An E2E Transformer shall be provided which can be invoked via RTE and is placed between the caller (RTE) and E2E Library. It shall be responsible for the configuration and state management of the E2E protection and it shall provide a protection for messages serialized by at least Some/IP and COM-based

The whole complexity of the configuration and management of E2E Library stays within the E2E Transformer. Thanks to this, E2E protection can be

Communication between main chassis ECU SW-C and power steering ECU

SW-C. Some/IP is a serialization protocol for Ethernet. COM-based

transformers are typically used in CAN, FlexRay, CanFD

The E2E Library provides a set of safety protocols, in a form of library functions invoked

Each communication stack (e.g. FlexRay) has different error rates which depend on

The profiles, based on proven-in-use solutions, are supposed to cover typical combi-

24 of 28 Document ID 847: AUTOSAR\_FO\_RS\_E2E

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Dependencies:* – *AppliesTo:* CP

<span id="page-23-0"></span>**6.4 E2E Library**

by SW-Cs. It provides:

Note:

for example:

2. E2E state machine

• FIT values of HW

• Number of ECUs

nations of above factors.

• Bit error rate on channel

<span id="page-24-1"></span>**[RS\_E2E\_08531] E2E Library shall call the CRC routines of CRC library** d

*Rationale:* Reuse of existing AUTOSAR functionality

communication.

used E2E protocol.

01, 11 and 02, 22.

CRC as the original signal.

–

*Dependencies:* – *AppliesTo:* CP

c*[\(RS\\_BRF\\_02104\)](#page-13-8)*

**data elements** d

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

*Dependencies:* –

*AppliesTo:* AP, CP

–

c*[\(RS\\_BRF\\_02104,](#page-13-8) [RS\\_BRF\\_00110\)](#page-13-9)*

*Supporting Material:*

*Description:* E2E Library shall not provide CRC routine implementations. Instead, it shall call the CRC routines of CRC library (document UID 016).

*Use Case:* CRC8 of CRC library to be used in one of the profiles for protecting CAN

<span id="page-24-0"></span>**[RS\_E2E\_08537] SW-Cs shall tolerate a number of invalid/corrupted received**

SW-Cs shall tolerate a number of data elements that are invalid/corrupted but not detected by E2E as defined in architecture specific safety analysis for the

Requiring that 100% errors are detected by E2E protocol has high impact on implementation of E2E library (e.g. requiring SW or/and HW redundancy) and suitability of applied E2E profile. Allowing at least one invalid signal (in a sequence of received signals) that is not detected by E2E mechanisms enables for instance the usage of profiles that contain shorter CRCs like E2E profiles

Example 1: multiple bit errors (e.g. 5 corrupted bits) that generate the same

Example 2: random HW faults or SW faults in E2E Library causing that CRC

Sequence Counter computation does not detect an error.

25 of 28 Document ID 847: AUTOSAR\_FO\_RS\_E2E

<span id="page-25-0"></span>**7 Moved Requirements**

IDs in the table below.

The following requirements were moved from the document Requirements on E2E Communication Protection (UID 651, SRS) with release R19-11 of AUTOSAR Classic Platform and Foundation. Please find a mapping between old and new requirement

**Table 7.1: Mapping of moved requirements**

26 of 28 Document ID 847: AUTOSAR\_FO\_RS\_E2E

**Old requirement ID New requirement ID** SRS\_E2E\_08540 [\[RS\\_E2E\\_08540\]](#page-14-3) SRS\_E2E\_08538 [\[RS\\_E2E\\_08538\]](#page-23-1) SRS\_E2E\_08528 [\[RS\\_E2E\\_08528\]](#page-18-1) SRS\_E2E\_08527 [\[RS\\_E2E\\_08527\]](#page-22-2) SRS\_E2E\_08529 [\[RS\\_E2E\\_08529\]](#page-20-0) SRS\_E2E\_08530 [\[RS\\_E2E\\_08530\]](#page-19-0) SRS\_E2E\_08531 [\[RS\\_E2E\\_08531\]](#page-24-1) SRS\_E2E\_08533 [\[RS\\_E2E\\_08533\]](#page-20-1) SRS\_E2E\_08534 [\[RS\\_E2E\\_08534\]](#page-21-0) SRS\_E2E\_08536 RS\_E2E\_08536 SRS\_E2E\_08537 [\[RS\\_E2E\\_08537\]](#page-24-0) SRS\_E2E\_08539 [\[RS\\_E2E\\_08539\]](#page-21-1)

<span id="page-26-0"></span>**8 References**

<span id="page-26-3"></span>[3] Glossary

<https://www.iso.org>

<span id="page-26-2"></span>[2] Standardization Template

AUTOSAR\_FO\_TR\_Glossary

<span id="page-26-1"></span>[1] ISO 26262:2018 (all parts) – Road vehicles – Functional Safety

27 of 28 Document ID 847: AUTOSAR\_FO\_RS\_E2E

AUTOSAR\_FO\_TPS\_StandardizationTemplate

<span id="page-27-0"></span>**A Change History**

none

none

none

<span id="page-27-1"></span>**A.1 Change History R23-11**

<span id="page-27-2"></span>**A.1.1 Added Requirements in R23-11**

<span id="page-27-3"></span>**A.1.2 Changed Requirements in R23-11**

<span id="page-27-4"></span>**A.1.3 Deleted Requirements in R23-11**

28 of 28 Document ID 847: AUTOSAR\_FO\_RS\_E2E