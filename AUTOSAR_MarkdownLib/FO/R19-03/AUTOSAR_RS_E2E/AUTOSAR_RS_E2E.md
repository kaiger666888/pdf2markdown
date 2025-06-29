AUTOSAR FO Release 1.5.1

• Functional overview: information

• New requirements added

RS\_E2E\_08548)

• Editorial changes

• No content changes

• No content changes

"Foundation"– • Editorial changes

• Initial release

— AUTOSAR CONFIDENTIAL —

–Migration of document to standard

Document ID 847: AUTOSAR\_RS\_E2E

• Functional requirements: information

(RS\_E2E\_08544, RS\_E2E\_08545, RS\_E2E\_08546, RS\_E2E\_08547,

<span id="page-0-0"></span>**Document Title** Requirements on E2E

**Document Change History**

added

added

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Foundation

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 847

**Document Status** Final

**Part of Standard Release** 1.5.1

2019-03-29 1.5.1

2018-10-31 1.5.0

2018-03-29 1.4.0

2017-12-08 1.3.0

2017-10-27 1.2.0

2017-03-31 17-03

1 of 21

AUTOSAR FO Release 1.5.1

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 847: AUTOSAR\_RS\_E2E

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

2 of 21

writing from the publisher.

AUTOSAR FO Release 1.5.1

**Table of Contents**

3 of 21

[1 Scope of this document](#page-3-0) 4

[2 How to read this document](#page-4-0) 5

[3 Acronyms and Abbreviations](#page-5-0) 6

[4 Functional Overview](#page-6-0) 7

[4.1 Functional safety and communication](#page-6-1) . . . . . . . . . . . . . . . . . . . 7 [4.1.1 Repetition of information](#page-6-2) . . . . . . . . . . . . . . . . . . . . 7 [4.1.2 Loss of information](#page-6-3) . . . . . . . . . . . . . . . . . . . . . . . 7 [4.1.3 Delay of information](#page-6-4) . . . . . . . . . . . . . . . . . . . . . . . 7 [4.1.4 Insertion of information](#page-6-5) . . . . . . . . . . . . . . . . . . . . . 7 [4.1.5 Masquerading](#page-7-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [4.1.6 Incorrect addressing](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . 8 [4.1.7 Incorrect sequence of information](#page-7-2) . . . . . . . . . . . . . . . 8 [4.1.8 Corruption of information](#page-7-3) . . . . . . . . . . . . . . . . . . . . 8

[4.1.9 Asymmetric information sent from a sender to multiple re-](#page-7-4)

[4.1.10 Information from a sender received by only a subset of the](#page-7-5)

[5 Requirements tracing](#page-10-0) 11

[6 Requirements Specification](#page-11-0) 12

[7 References](#page-20-0) 21

— AUTOSAR CONFIDENTIAL —

Document ID 847: AUTOSAR\_RS\_E2E

[6.1 Functional Requirements](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [6.1.1 Supported communication models and features](#page-11-2) . . . . . . . 12 [6.1.2 E2E detected faults](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . 14 [6.1.3 E2E Algorithms and Profiles](#page-15-0) . . . . . . . . . . . . . . . . . . 16 [6.2 Safety applicability and overall safety assumptions](#page-19-0) . . . . . . . . . . . 20

[4.1.11 Blocking access to a communication channel](#page-7-6) . . . . . . . . . 8 [4.2 Sources of faults in E2E communication](#page-7-7) . . . . . . . . . . . . . . . . . 8 [4.2.1 Software faults](#page-8-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [4.2.2 Random hardware faults](#page-8-1) . . . . . . . . . . . . . . . . . . . . 9 [4.2.3 External influences, environmental stress](#page-8-2) . . . . . . . . . . . 9 [4.3 Safe End-to-End communication in AUTOSAR](#page-8-3) . . . . . . . . . . . . . . 9

[ceivers](#page-7-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8

[receivers](#page-7-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8

[2.1 Conventions to be used](#page-4-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 5

AUTOSAR FO Release 1.5.1

<span id="page-3-0"></span>**1 Scope of this document**

End-to-End path just partly.

state.

4 of 21

This document specifies requirements on the E2E Protocol. The E2E protocol defines abstract mechanisms to provide End-to-End communication protection according to requirements of ISO26262:2011 [\[1\]](#page-20-1). These mechanisms shall allow safe data transmission of safety related data for all integrity levels defined by [\[1\]](#page-20-1) over a non-safety-related communication path. This document covers the protocol part only and therefore the

These requirements shall be used as a basis for the specification of detailed E2E

Note: The document contains well known requirements from classic platform documents and brings in new requirements for the adaptive platform as far as foreseen. Use Cases for E2E protection in adaptive platform are under elaboration. More details

This is a draft specification to indicate the intended scope and direction of discussion to the AUTOSAR development community. This specification has seen less quality measures, less discussions among partners and may, generally, be in a less mature

— AUTOSAR CONFIDENTIAL —

Document ID 847: AUTOSAR\_RS\_E2E

on the relevant use cases will be added within next version of this document.

mechanisms and their usage in AUTOSAR implementations.

AUTOSAR FO Release 1.5.1

<span id="page-4-0"></span>**2 How to read this document**

The representation of requirements in AUTOSAR documents follows the table specified in [\[TPS\\_STDT\\_00078\]](#page-0-0), see Standardization Template, chapter Support for Traceability

The verbal forms for the expression of obligation specified in [\[TPS\\_STDT\\_00053\]](#page-0-0) shall be used to indicate requirements, see Standardization Template, chapter Support for

— AUTOSAR CONFIDENTIAL —

Document ID 847: AUTOSAR\_RS\_E2E

<span id="page-4-1"></span>**2.1 Conventions to be used**

([\[2\]](#page-20-2)).

5 of 21

Traceability ([\[2\]](#page-20-2)).

AUTOSAR FO Release 1.5.1

<span id="page-5-0"></span>**3 Acronyms and Abbreviations**

**Acronym / Abbreviation: Description:**

E2E End-to-End.

6 of 21

The glossary below includes acronyms and abbreviations relevant to

E2E Profile A set of combined E2E measures as efficient solution for a particular communication stack.

BER Bit Error Rate - a rate of corrupted bits in a byte stream, e.g. 1e-5.

**Table 3.1: Acronyms and Abbreviations**

— AUTOSAR CONFIDENTIAL —

Document ID 847: AUTOSAR\_RS\_E2E

AUTOSAR\_RS\_E2E that are not included in the AUTOSAR glossary [\[3\]](#page-20-3).

AUTOSAR FO Release 1.5.1

<span id="page-6-0"></span>**4 Functional Overview**

26262-6:2011, annex D.2.4).

<span id="page-6-3"></span>**4.1.2 Loss of information**

<span id="page-6-4"></span>**4.1.3 Delay of information**

<span id="page-6-5"></span>**4.1.4 Insertion of information**

transmitted information.

7 of 21

<span id="page-6-2"></span>**4.1.1 Repetition of information**

from a stream of transmitted information.

architecture and by means of verification).

<span id="page-6-1"></span>**4.1 Functional safety and communication**

per hour or probability of dangerous failure on demand).

that:

Safety-related automotive systems often use a safe data transmission to protect communication between components (as required by ISO 26262:2011 [\[1\]](#page-20-1)), which means

1. Communication errors shall be prevented (e.g. by means of appropriate software

2. If error prevention alone is insufficient (e.g. for inter-ECU communication), then the errors shall be detected at runtime to a sufficient degree (cf. diagnostic coverage, safe failure fraction) and that the rate of undetected dangerous errors is below some allowed limit (cf. residual error rate, probability of dangerous failure

With respect to the exchange of information in safety-related systems, the mechanisms for the in-time detection of causes for faults, or effects of faults as listed below, can be used to design suitable safety concepts, e.g. to achieve freedom from interference between system elements sharing a common communication infrastructure (see ISO

A type of communication fault, where information is received more than once.

A type of communication fault, where information or parts of information are removed

A type of communication fault, where information is received later than expected.

A type of communication fault, where additional information is inserted into a stream of

— AUTOSAR CONFIDENTIAL —

Document ID 847: AUTOSAR\_RS\_E2E

AUTOSAR FO Release 1.5.1

A type of communication fault, where non-authentic information is accepted as authen-

A type of communication fault, where information is accepted from an incorrect sender

A type of communication fault, which modifies the sequence of the information in a

<span id="page-7-4"></span>**4.1.9 Asymmetric information sent from a sender to multiple receivers**

A type of communication fault, where receivers do receive different information from

<span id="page-7-5"></span>**4.1.10 Information from a sender received by only a subset of the receivers**

A type of communication fault, where some receivers do not receive the information.

A type of communication fault, where the access to a communication channel is

E2E communication protection aims to detect and mitigate the causes for or effects of

— AUTOSAR CONFIDENTIAL —

Document ID 847: AUTOSAR\_RS\_E2E

<span id="page-7-0"></span>**4.1.5 Masquerading**

tic information by a receiver.

<span id="page-7-1"></span>**4.1.6 Incorrect addressing**

or by an incorrect receiver.

<span id="page-7-2"></span>**4.1.7 Incorrect sequence of information**

A type of communication fault, which changes information.

<span id="page-7-6"></span>**4.1.11 Blocking access to a communication channel**

<span id="page-7-7"></span>**4.2 Sources of faults in E2E communication**

communication faults arising from:

stream of transmitted information.

<span id="page-7-3"></span>**4.1.8 Corruption of information**

the same sender.

blocked.

8 of 21

AUTOSAR FO Release 1.5.1

1. (systematic) software faults,

3. transient faults due to external influences.

These three sources are described in the sections below.

Software like, communication stack modules and RTE, may contain faults, which are of a systematic nature. Systematic faults may occur in any stage of the system's life cycle including specification, design, manufacturing, operation, and maintenance, and they will always appear when the circumstances (e.g. trigger conditions for the rootcause) are the same. The consequences of software faults can be failures of the communication, like interruption of sending of data, overrun of the receiver (e.g. buffer overflow), or underrun of the sender (e.g. buffer empty). To prevent (or to handle) resulting failures the appropriate technical measures to detect and handle such faults

A random hardware fault is typically the result of electrical overload, degradation, aging or exposure to external influences (e.g. environmental stress) of hardware parts. A random hardware fault cannot be avoided completely, but its probability can be evaluated

This includes influences like EMI, ESD, humidity, corrosion, temperature or mechanical

To provide a safe End-to-End communication, a solution shall be integrated within the AUTOSAR methodology which does require no or a minimal amount of additional non-

The functionality of End-to-End communication protection is to be supported by the

— AUTOSAR CONFIDENTIAL —

Document ID 847: AUTOSAR\_RS\_E2E

(e.g. program flow monitoring or E2E supervision) have to be considered.

and appropriate technical measures can be implemented (e.g. diagnostics).

<span id="page-8-2"></span>**4.2.3 External influences, environmental stress**

<span id="page-8-3"></span>**4.3 Safe End-to-End communication in AUTOSAR**

2. (random) hardware faults,

<span id="page-8-1"></span>**4.2.2 Random hardware faults**

stress (e.g. vibration).

standard code like wrappers.

The E2E protocol provides

E2E Protocol.

9 of 21

<span id="page-8-0"></span>**4.2.1 Software faults**

AUTOSAR FO Release 1.5.1

• mechanisms to detect a subset of communication faults listed in 4.1. The relevant communication faults depend on the type of communication (e.g. periodic, non-

• the definition of profiles 1, 2, 4, 5, 6, 7, 11 and 22 including check and protect functions for one single data transfer. The appropriate profile is to be selected according to the used physical bus layer and the size of the transferred data.

• an optional state machine describing the logical algorithm of E2E monitoring and state handling for a number of data transfers between two dedicated

Note: Additional architectural measures may be necessary to ensure safe operation of

— AUTOSAR CONFIDENTIAL —

Document ID 847: AUTOSAR\_RS\_E2E

communication partners independent of the used profile.

periodic, sender/receiver, etc.).

the E2E protocol implementation.

10 of 21

AUTOSAR FO Release 1.5.1

[\[RS\\_E2E\\_08527\]](#page-19-1) [\[RS\\_E2E\\_08528\]](#page-15-1) [\[RS\\_E2E\\_08529\]](#page-16-0) [\[RS\\_E2E\\_08530\]](#page-16-1) [\[RS\\_E2E\\_08533\]](#page-17-0) [\[RS\\_E2E\\_08534\]](#page-17-1) [\[RS\\_E2E\\_08539\]](#page-18-0) [\[RS\\_E2E\\_08540\]](#page-11-3) [\[RS\\_E2E\\_08541\]](#page-11-4) [\[RS\\_E2E\\_08542\]](#page-12-0) [\[RS\\_E2E\\_08543\]](#page-12-1) [\[RS\\_E2E\\_08544\]](#page-13-1) [\[RS\\_E2E\\_08545\]](#page-13-2) [\[RS\\_E2E\\_08546\]](#page-14-0) [\[RS\\_E2E\\_08547\]](#page-14-1) [\[RS\\_E2E\\_08548\]](#page-18-1)

[\[RS\\_E2E\\_08540\]](#page-11-3) [\[RS\\_E2E\\_08541\]](#page-11-4)

[\[RS\\_E2E\\_08540\]](#page-11-3) [\[RS\\_E2E\\_08541\]](#page-11-4)

Document ID 847: AUTOSAR\_RS\_E2E

<span id="page-10-0"></span>**5 Requirements tracing**

The following table references the features and links to the fulfillments of these.

**Table 5.1: Requirements traceability**

— AUTOSAR CONFIDENTIAL —

**Feature Description Satisfied by**

<span id="page-10-1"></span>**[RS\_Main\_00010]** AUTOSAR shall support the development of safety

related systems

<span id="page-10-2"></span>**[RS\_Main\_01002]** AUTOSAR shall support service-oriented communication

<span id="page-10-3"></span>**[RS\_Main\_01003]** AUTOSAR shall support data-oriented communication

11 of 21

AUTOSAR FO Release 1.5.1

<span id="page-11-0"></span>**6 Requirements Specification**

<span id="page-11-2"></span>**6.1.1 Supported communication models and features**

• periodic/ mixed periodic sender receiver communication

This includes the following periodicity:

*Rationale:* E2E mechanism for message-oriented communication

independently.)

• periodic

• mixed-periodic

interfaces.

c*[\(RS\\_Main\\_00010,](#page-10-1) [RS\\_Main\\_01002,](#page-10-2) [RS\\_Main\\_01003\)](#page-10-3)*

–

• periodic/mixed periodic event-based communication

E2E protocol is defined to support different types of message-based communication.

• non-periodic method-based communication ( client/server communication)

<span id="page-11-3"></span>**[RS\_E2E\_08540] E2E protocol shall support protected periodic/mixed periodic**

The E2E Protocol shall support protected periodic communication.

**–** Receiver being invoked on arrival of data

<span id="page-11-4"></span>**[RS\_E2E\_08541] E2E protocol shall support protected non-periodic communica-**

— AUTOSAR CONFIDENTIAL —

• Sender-receiver communication in CP (e.g. the following use cases **–** Receiver being invoked independently from Sender

**–** Mixed: Receiver being invoked when data arrives and

• Events implement message-oriented communication in AP service

Document ID 847: AUTOSAR\_RS\_E2E

<span id="page-11-1"></span>**6.1 Functional Requirements**

Signal-based communication:

Service-oriented communication:

**communication** d

*Description:*

*Use Case:*

*Supporting Material:*

**tion** d

12 of 21

*Type:* draft

*Dependencies:* –

*AppliesTo:* AP, CP

AUTOSAR FO Release 1.5.1

This E2E Protocol shall support protected non-periodic communication.

• Synchronous call (client gets activated when the return is available)

The following shall be supported:

*Rationale:* E2E mechanism for service-oriented communication

c*[\(RS\\_Main\\_00010,](#page-10-1) [RS\\_Main\\_01002,](#page-10-2) [RS\\_Main\\_01003\)](#page-10-3)*

E2E Protocol shall support:

transmitted data.

–

(over/undersampling)

*Use Case:* Service-oriented client-server communication via SOME/IP methods.

<span id="page-12-0"></span>**[RS\_E2E\_08542] E2E protocol shall support dynamic restart of communication**

• multiple receivers with different message cycles.

<span id="page-12-1"></span>**[RS\_E2E\_08543] E2E protocol shall support static and dynamic length of trans-**

— AUTOSAR CONFIDENTIAL —

Document ID 847: AUTOSAR\_RS\_E2E

needs to be handled by the protection mechansim.

• dynamic restart of communication peers and their late start • different message frequencies/cycles at receiver and sender

Depending on the variance in startup behavior and expected message frequency of the communication partners a later start or over/undersampling

Communication between applications of main chassis ECU and power steering ECU to prevent an erroneous steering intervention due to a corruption of the

*Type:* draft

*Dependencies:* –

*AppliesTo:* AP, CP

*Type:* draft

–

*Description:*

*Supporting Material:*

**peers** d

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

**mitted data** d

13 of 21

c*[\(RS\\_Main\\_00010\)](#page-10-1)*

*Dependencies:* –

*AppliesTo:* AP, CP

AUTOSAR FO Release 1.5.1

*Description:* E2E Protocol shall support both static and dynamic length of transmitted data. *Rationale:* Depending on the used protocol static or dynamic length of transmitted data needs to be handled by the protection mechanism.

E2E protocol is defined to cover a number of faults described in 4.1. However, it depends on the type of communication which kind of faults can be detected, e.g. for non-periodic event-based communication loss of communication data cannot be

<span id="page-13-1"></span>**[RS\_E2E\_08544] E2E protocol shall provide a timeout detection mechanism** d

*Description:* E2E Protocol shall provide a configurable mechanism to detect timeouts and

*Rationale:* This mechanism can be used to detect loss and delay of communication data,

<span id="page-13-2"></span>**[RS\_E2E\_08545] E2E protocol shall provide a detection mechanism for cor-**

— AUTOSAR CONFIDENTIAL —

• Detection of lost or delayed messages in periodic sender/receiver

• Detection of lost or delayed method responses in non-periodic method

Document ID 847: AUTOSAR\_RS\_E2E

• Detection of lost or delayed events in periodic service-oriented

*Use Case:* E2E protected transmission of a variable length array over SOME/IP.

*Type:* draft

*Dependencies:* –

c*[\(RS\\_Main\\_00010\)](#page-10-1)*

*Supporting Material:*

*AppliesTo:* AP, CP

<span id="page-13-0"></span>**6.1.2 E2E detected faults**

*Type:* draft

*Dependencies:* –

*Use Case:*

*Supporting Material:*

**rupted data** d

14 of 21

c*[\(RS\\_Main\\_00010\)](#page-10-1)*

*AppliesTo:* AP, CP

–

–

detected by E2E protocol mechanisms.

delayed data.

as requested by ISO 26262.

communication

communication

communication

AUTOSAR FO Release 1.5.1

*Type:* draft

*Dependencies:* –

*Use Case:*

*Supporting Material:*

c*[\(RS\\_Main\\_00010\)](#page-10-1)*

*AppliesTo:* AP, CP

–

**ade or incorrect addressing** d

*Type:* draft

*Dependencies:* –

*Use Case:*

*Supporting Material:*

15 of 21

c*[\(RS\\_Main\\_00010\)](#page-10-1)*

*AppliesTo:* AP, CP

–

**tion, insertion or incorrect sequence of data** d

*Description:* E2E protocol shall provide a detection mechanism for corrupted data

requested by ISO 26262.

method requests

incorrect addressing

*Rationale:* This mechanism can be used to detect corrupted communication data, as

<span id="page-14-0"></span>**[RS\_E2E\_08546] E2E protocol shall provide a detection mechanism for masquer-**

*Rationale:* This mechanism can be used to detect masquerade or incorrect addressing of communication data, as requested by ISO 26262.

<span id="page-14-1"></span>**[RS\_E2E\_08547] E2E protocol shall provide a detection mechanism for repeti-**

— AUTOSAR CONFIDENTIAL —

• Detection of masquerading or incorrect addressed data in

• Detection of masquerading or incorrect addressed data in periodic

• Detection of masquerading or incorrect addressed data in non- periodic

Document ID 847: AUTOSAR\_RS\_E2E

*Description:* E2E protocol shall provide a detection mechanism for masquerading or

sender/receiver communication

event-based communication

method request/responses

• Detection of corrupted messages in sender/receiver communication

• Detection of corrupted method requests/responses in non- periodic

• Detection of corrupted messages in periodic event-based communication

AUTOSAR FO Release 1.5.1

*Type:* draft

*Dependencies:* –

*Use Case:*

*Supporting Material:*

c*[\(RS\\_Main\\_00010\)](#page-10-1)*

*Type:* draft

*Description:*

16 of 21

*AppliesTo:* AP, CP

*Description:* E2E protocol shall provide a detection mechanism for repetition, insertion or

*Rationale:* This mechanism can be used to detect repeated, inserted communication data or data with incorrect sequence, as requested by ISO 26262.

messages in sender/receiver communication

E2E protocol is defined to cover various sizes of exchanged data and different types of physical bus medium. Therefore, a number of E2E profiles are created. Each E2E

messages in periodic event-based communication

• Detection of repeated, inserted messages or incorrect sequence of

• Detection of repeated, inserted messages or incorrect sequence of

• Detection of repeated method responses in non-periodic method

E2E Protocol shall provide E2E profiles, where each E2E profile completely defines a particular safety protocol (including header structure, behavior as state machine, error handling etc). Each E2E profile shall be an efficient solution for a particular communication stack used underneath (which are either FlexRay, CAN, CAN FD, LIN or Ethernet), used data length and data frequency, and the required integrity level (see [\[1\]](#page-20-1)) of the exchanged data. Note: Each communication stack (e.g. FlexRay) has different BER, which

5

Document ID 847: AUTOSAR\_RS\_E2E

incorrect sequence of data

requests

profile provides a set of E2E measures as required in 6.1.2.

depend on for example:

• FIT values of HW • number of ECUs

• Bit error rate on channel

• topology (e.g. CAN->Gateway->FR)

5

— AUTOSAR CONFIDENTIAL —

<span id="page-15-1"></span>**[RS\_E2E\_08528] E2E protocol shall provide different E2E profiles** d

–

<span id="page-15-0"></span>**6.1.3 E2E Algorithms and Profiles**

AUTOSAR FO Release 1.5.1

4

• open/closed transmission system

communication system.

*Dependencies:* –

*Use Case:*

*Supporting Material:*

c*[\(RS\\_Main\\_00010\)](#page-10-1)*

*Type:* draft

*Description:*

*Rationale:*

*Use Case:*

*Supporting Material:*

17 of 21

c*[\(RS\\_Main\\_00010\)](#page-10-1)*

**protection mechanisms** d

*Dependencies:* –

*AppliesTo:* AP, CP

–

*AppliesTo:* AP, CP

–

*Rationale:* Interoperability of safety-related communication partners, usage of QM

• E2E profile with 8-bit CRC for CAN/CAN FD

• E2E profile with 32/64-bit CRC for Ethernet.

<span id="page-16-1"></span>**[RS\_E2E\_08530] Each E2E profile shall have a unique Profile ID, define precisely**

• Define precisely a set of mechanisms (e.g. CRC of a particular

A profile is not just a list of mechanisms (e.g CRC8 + sequence number), but the whole logic managing the process. Standardization of header is by far not sufficient. Standardized behaviour is needed to achieve interoperability.

Usually one state machine per profile per communicating partner (sender, receiver, client server) is sufficient. ECU1 and ECU2 communicating. ECU1

has different implementation of E2E Profile than ECU2.

<span id="page-16-0"></span>**[RS\_E2E\_08529] Each E2E profile shall use an appropriate subset of specific**

— AUTOSAR CONFIDENTIAL —

Document ID 847: AUTOSAR\_RS\_E2E

• Define its behavior in a semi-formal way (including state machines, error

Each E2Eprofile defined within the library shall:

**a set of mechanisms and its behavior in a semi-formal way** d

• Have a unique Profile ID.

polynomial).

handling etc).

• E2E profile with 16-bit CRC for long FlexRay signals,

4

The profiles are supposed to cover typical combinations of above factors.

AUTOSAR FO Release 1.5.1

Each of the defined E2E profiles shall use an appropriate subset of the

• Sequence number (different sizes possible; in the state-of-art it is alternatively called alive counter or consecutive number)

In other words, mechanisms not listed shall not be used. In each E2E profile, the sequence number and IDs, if used, should be all part of the transmitted data element. However, it is allowed that in a given profile, the sequence number and/or IDs are "hidden" (not transmitted), but included in the checksum.

*Type:* draft

following mechanisms:

• Timeout • Length

realized by AUTOSAR.

**by the underlying physical communication protocol** d

ID, timeout.

polynomials.

–

–

• CRC with different Bit length

• IDs: Source ID, Destination ID, Data ID

*Rationale:* These are typical mechanisms used by safety protocols, and they can be

*Use Case:* Mechanisms used in an exemplary profile: 4-bit sequence counter, CRC8, Data

<span id="page-17-0"></span>**[RS\_E2E\_08533] CRC used in a E2E profile shall be different than the CRC used**

for which the given profile is supposed to be used with.

*Use Case:* If profile X is supposed to be used only for FlexRay, then its CRC shall be

— AUTOSAR CONFIDENTIAL —

Document ID 847: AUTOSAR\_RS\_E2E

different than the one of FlexRay.

CRC used in each E2E profile shall be different than the CRC used by the underlying communication protocols (FlexRay, CAN, CAN FD, LIN, Ethernet),

Using the same polynomials twice (once in com stack and again in E2E) provides significantly lower joint detection rate than using two different

*Description:*

*Dependencies:* –

c*[\(RS\\_Main\\_00010\)](#page-10-1)*

*Type:* draft

*Dependencies:* –

<span id="page-17-1"></span>c*[\(RS\\_Main\\_00010\)](#page-10-1)*

*AppliesTo:* AP, CP

*Description:*

*Rationale:*

*Supporting Material:*

18 of 21

*Supporting Material:*

*AppliesTo:* AP, CP

AUTOSAR FO Release 1.5.1

**[RS\_E2E\_08534] E2E Protocol shall provide E2E Check status to the application**

*Rationale:* Error handling strategies are "application dependent", and cannot be "a priori

<span id="page-18-1"></span>**[RS\_E2E\_08548] E2E Protocol shall provide E2E overall state to the application**

*Description:* E2E Protocol shall optionally provide E2E overall state of the so far checked

*Rationale:* Error handling strategies are "application dependent", and cannot be "a priori

<span id="page-18-0"></span>**[RS\_E2E\_08539] An E2E protection mechanism for inter-ECU communication of**

5

— AUTOSAR CONFIDENTIAL —

The E2E protocol shall support protection of short (ex. 8 bytes) and large (ex. 4KB, up to 4MB, as application requires), composite data with dynamic-length

Note: The max length of protected data depends on the architecture and needs

Document ID 847: AUTOSAR\_RS\_E2E

over TCP/IP and over LIN/CAN/CAN TP/CAN FD/FlexRay/Ethernet.

to be evaluated by quantitative analysis within the project using the E2E

*Use Case:* Enable error-dependent reaction of the application using E2E Protocol.

data to the application layer.

defined".

–

**short to large data shall be provided** d

protocol profile.

*Description:* E2E Protocol shall provide E2E status of a single checked data to the

*Use Case:* Enable error-dependent reaction of the application using E2E Protocol.

application layer.

defined".

–

d

d

*Type:* draft

*Dependencies:* –

c*[\(RS\\_Main\\_00010\)](#page-10-1)*

*Type:* draft

*Dependencies:* –

c*[\(RS\\_Main\\_00010\)](#page-10-1)*

*Type:* draft

*Description:*

19 of 21

*Supporting Material:*

*AppliesTo:* AP, CP

*Supporting Material:*

*AppliesTo:* AP, CP

AUTOSAR FO Release 1.5.1

4

*Use Case:* Communication between applications of main chassis ECU and power steering

*Rationale:* Large, composite data need specific protection mechanisms.

<span id="page-19-0"></span>**6.2 Safety applicability and overall safety assumptions**

<span id="page-19-1"></span>**[RS\_E2E\_08527] E2E protocol shall be designed to fulfill ISO 26262** d

data according to ISO 26262 [\[1\]](#page-20-1).

series products.

ECU.

–

*Description:* The E2E protocol shall provide error detection for communicating safety related

*Use Case:* Communication between applications of main chassis ECU and power steering

— AUTOSAR CONFIDENTIAL —

Document ID 847: AUTOSAR\_RS\_E2E

*Rationale:* E2E communication protection is state-of-art in automotive safety-related

ECU. (to be detailed)

*Dependencies:* –

c*[\(RS\\_Main\\_00010\)](#page-10-1)*

*Type:* draft

*Dependencies:* –

c*[\(RS\\_Main\\_00010\)](#page-10-1)*

*Supporting Material:*

20 of 21

*AppliesTo:* AP, CP

*Supporting Material:*

*AppliesTo:* AP, CP

–

AUTOSAR FO Release 1.5.1

<span id="page-20-0"></span>**7 References**

<http://www.iso.org>

AUTOSAR\_TPS\_SystemTemplate

AUTOSAR\_TR\_Glossary

<span id="page-20-2"></span>[2] System Template

<span id="page-20-3"></span>[3] Glossary

21 of 21

<span id="page-20-1"></span>[1] ISO 26262 (Part 1-10) – Road vehicles – Functional Safety, First edition

— AUTOSAR CONFIDENTIAL —

Document ID 847: AUTOSAR\_RS\_E2E