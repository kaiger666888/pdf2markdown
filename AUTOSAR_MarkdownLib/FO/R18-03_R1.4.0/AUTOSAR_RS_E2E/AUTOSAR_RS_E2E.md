AUTOSAR FO Release 1.4.0

<span id="page-0-0"></span>**Document Title** Requirements on E2E

**Document Change History**

— AUTOSAR CONFIDENTIAL —

• No content changes

• No content changes

"Foundation"– • editorial changes

• Initial release

–Migration of document to standard

Document ID 847: AUTOSAR\_RS\_E2E

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Foundation

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 847

**Document Status** Final

**Part of Standard Release** 1.4.0

2018-03-29 1.4.0

2017-12-08 1.3.0

2017-10-27 1.2.0

2017-03-31 17-03

1 of 15

AUTOSAR FO Release 1.4.0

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

2 of 15

writing from the publisher.

AUTOSAR FO Release 1.4.0

**Table of Contents**

3 of 15

[1 Scope of this document](#page-3-0) 4

[2 How to read this document](#page-4-0) 5

[3 Acronyms and Abbreviations](#page-5-0) 6

[4 Functional Overview](#page-6-0) 7

[5 Requirements tracing](#page-7-0) 8

[6 Requirements Specification](#page-8-0) 9

[7 References](#page-14-0) 15

— AUTOSAR CONFIDENTIAL —

Document ID 847: AUTOSAR\_RS\_E2E

[6.1 Functional Requirements](#page-8-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [6.1.1 Supported communication models and features](#page-8-2) . . . . . . . 9 [6.1.2 E2E Algorithms and Profiles](#page-9-0) . . . . . . . . . . . . . . . . . . 10 [6.2 Safety applicability and overall safety assumptions](#page-12-0) . . . . . . . . . . . 13

[2.1 Conventions to be used](#page-4-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 5

AUTOSAR FO Release 1.4.0

<span id="page-3-0"></span>**1 Scope of this document**

End-to-End path just partly.

state.

4 of 15

This document specifies requirements on the E2E Protocol. The E2E protocol defines abstract mechanisms to provide End-to-End communication protection according to requirements of ISO26262:2011 [\[1\]](#page-14-1). These mechanisms shall allow safe data transmission of safety related data for all integrity levels defined by [\[1\]](#page-14-1) over a non-safety-related communication path. This document covers the protocol part only and therefore the

These requirements shall be used as a basis for the specification of detailed E2E

Note: The document contains well known requirements from classic platform documents and brings in new requirements for the adaptive platform as far as foreseen. Use Cases for E2E protection in adaptive platform are under elaboration. More details

This is a draft specification to indicate the intended scope and direction of discussion to the AUTOSAR development community. This specification has seen less quality measures, less discussions among partners and may, generally, be in a less mature

— AUTOSAR CONFIDENTIAL —

Document ID 847: AUTOSAR\_RS\_E2E

on the relevant use cases will be added within next version of this document.

mechanisms and their usage in AUTOSAR implementations.

AUTOSAR FO Release 1.4.0

<span id="page-4-0"></span>**2 How to read this document**

The representation of requirements in AUTOSAR documents follows the table specified in [\[TPS\\_STDT\\_00078\]](#page-0-0), see Standardization Template, chapter Support for Traceability

The verbal forms for the expression of obligation specified in [\[TPS\\_STDT\\_00053\]](#page-0-0) shall be used to indicate requirements, see Standardization Template, chapter Support for

— AUTOSAR CONFIDENTIAL —

Document ID 847: AUTOSAR\_RS\_E2E

<span id="page-4-1"></span>**2.1 Conventions to be used**

([\[2\]](#page-14-2)).

5 of 15

Traceability ([\[2\]](#page-14-2)).

AUTOSAR FO Release 1.4.0

<span id="page-5-0"></span>**3 Acronyms and Abbreviations**

**Acronym / Abbreviation: Description:**

E2E End-to-End.

[\[3\]](#page-14-3).

6 of 15

The glossary below includes acronyms and abbreviations relevant to AUTOSAR\_RS\_AdaptiveE2E that are not included in the AUTOSAR glossary

E2E Profile A set of combined E2E measures as efficient solution for a particular communication stack.

BER Bit Error Rate - a rate of corrupted bits in a byte stream, e.g. 1e-5.

**Table 3.1: Acronyms and Abbreviations**

— AUTOSAR CONFIDENTIAL —

AUTOSAR FO Release 1.4.0

<span id="page-6-0"></span>**4 Functional Overview**

standard code like wrappers.

The E2E protocol provides

the E2E protocol implementation.

functions.

E2E Protocol.

7 of 15

architecture and by means of verification)

handling independent of the used profile.

per hour or probability of dangerous failure on demand).

that:

Safety-related automotive systems often use a safe data transmission to protect communication between components (as required by ISO 26262:2011 [\[1\]](#page-14-1)), which means

1. Communication errors shall be prevented (e.g. by means of appropriate software

2. If error prevention alone is insufficient (e.g. for inter-ECU communication), then the errors shall be detected at runtime to a sufficient degree (cf. diagnostic coverage, safe failure fraction) and that the rate of undetected dangerous errors is below some allowed limit (cf. residual error rate, probability of dangerous failure

To provide a safe End-to-End communication, a solution shall be integrated within the AUTOSAR methodology which does require no or a minimal amount of additional non-

The functionality of End-to-End communication protection is to be supported by the

• The definition of profiles 1, 2, 4, 5, 6, 7, 11 and 22 including check and protect

• A state machine describing the logical algorithm of E2E monitoring and state

Note: Additional architectural measures may be necessary to ensure safe operation of

— AUTOSAR CONFIDENTIAL —

AUTOSAR FO Release 1.4.0

[\[RS\\_E2E\\_08527\]](#page-12-1) [\[RS\\_E2E\\_08528\]](#page-9-1) [\[RS\\_E2E\\_08529\]](#page-11-0) [\[RS\\_E2E\\_08530\]](#page-10-0) [\[RS\\_E2E\\_08533\]](#page-11-1) [\[RS\\_E2E\\_08534\]](#page-11-2) [\[RS\\_E2E\\_08539\]](#page-12-2) [\[RS\\_E2E\\_08540\]](#page-8-3) [\[RS\\_E2E\\_08541\]](#page-8-4) [\[RS\\_E2E\\_08542\]](#page-9-2) [\[RS\\_E2E\\_08543\]](#page-9-3)

[\[RS\\_E2E\\_08541\]](#page-8-4)

[\[RS\\_E2E\\_08540\]](#page-8-3) [\[RS\\_E2E\\_08541\]](#page-8-4)

Document ID 847: AUTOSAR\_RS\_E2E

<span id="page-7-0"></span>**5 Requirements tracing**

The following table references the features and links to the fulfillments of these.

**Table 5.1: Requirements traceability**

— AUTOSAR CONFIDENTIAL —

**Feature Description Satisfied by**

<span id="page-7-1"></span>**[RS\_Main\_00010]** AUTOSAR shall support the development of safety

related systems.

<span id="page-7-3"></span>**[RS\_Main\_01002]** AUTOSAR shall support service-oriented communication

<span id="page-7-2"></span>**[RS\_Main\_01003]** AUTOSAR shall support data-oriented communication

8 of 15

AUTOSAR FO Release 1.4.0

<span id="page-8-0"></span>**6 Requirements Specification**

<span id="page-8-2"></span>**6.1.1 Supported communication models and features**

• periodic

• mixed-periodic

interfaces.

The following shall be supported:

Note: This is currently not supported. *Rationale:* E2E mechanism for service oriented communication

This includes the following periodicity:

*Rationale:* E2E mechanism for message oriented communication

independently.)

<span id="page-8-3"></span>**[RS\_E2E\_08540] E2E protocol shall support protected periodic/mixed periodic**

This E2E mechanism shall support protected periodic communication.

• Sender-receiver communication in CP (e.g. the following use cases **–** Receiver being invoked independently from Sender

**–** Mixed: Receiver being invoked when data arrives and

• Events implement message-oriented communication in AP service

This E2E mechanism shall support protected non-periodic communication.

• Synchronous call (client gets activated when the return is available)

Service oriented/client-server communication as used in AP architectures (to

Document ID 847: AUTOSAR\_RS\_E2E

Methods implement client-server communication in AP service interfaces.

— AUTOSAR CONFIDENTIAL —

**–** Receiver being invoked on arrival of data

<span id="page-8-4"></span>**[RS\_E2E\_08541] E2E protocol shall support protected non-periodic communica-**

<span id="page-8-1"></span>**6.1 Functional Requirements**

**communication** d

*Description:*

*Use Case:*

*Supporting*

*Description:*

*Use Case:*

*Supporting*

9 of 15

**tion** d

*Material:* –

*Type:* draft

*Dependencies:* – *Applies to:* AP

*Material:* –

c*[\(RS\\_Main\\_00010,](#page-7-1) [RS\\_Main\\_01003\)](#page-7-2)*

be detailed).

*Type:* draft

*Dependencies:* – *Applies to:* AP, CP

AUTOSAR FO Release 1.4.0

c*[\(RS\\_Main\\_00010,](#page-7-1) [RS\\_Main\\_01002,](#page-7-3) [RS\\_Main\\_01003\)](#page-7-2)*

E2E Protocol shall support:

(over/undersampling)

**peers** d

*Description:*

*Rationale:*

*Supporting*

**mitted data** d

*Supporting*

*Dependencies:* – *Applies to:* AP

*Material:* –

c*[\(RS\\_Main\\_00010\)](#page-7-1)*

*Type:* draft

*Dependencies:* – *Applies to:* AP

*Material:* –

c*[\(RS\\_Main\\_00010\)](#page-7-1)*

*Type:* draft

10 of 15

<span id="page-9-0"></span>**6.1.2 E2E Algorithms and Profiles**

*Use Case:* (to be detailed)

*Type:* draft

<span id="page-9-2"></span>**[RS\_E2E\_08542] E2E protocol shall support dynamic restart of communication**

• multiple receivers with different message cycles.

<span id="page-9-3"></span>**[RS\_E2E\_08543] E2E protocol shall support static and dynamic length of trans-**

*Description:* E2E Protocol shall support both static and dynamic length of transmitted data. *Rationale:* Depending on the used protocol static or dynamic length of transmitted data needs to be handled by the protection mechanism.

*Use Case:* E2E protected transmission of a variable length array over SOME/IP.

<span id="page-9-1"></span>**[RS\_E2E\_08528] E2E protocol shall provide different E2E profiles** d

— AUTOSAR CONFIDENTIAL —

Document ID 847: AUTOSAR\_RS\_E2E

• dynamic restart of communication peers and their late start • different message frequencies/cycles at receiver and sender

AUTOSAR FO Release 1.4.0

E2E Protocol shall provide E2E profiles, where each E2E profile completely defines a particular safety protocol (including header structure, behavior as state machine, error handling etc). Each E2E profile shall be an efficient solution for a particular communication stack used underneath (which are either FlexRay, CAN, CAN FD, LIN or Ethernet), used data length and data frequency, and the required integrity level (see [\[1\]](#page-14-1)) of the exchanged data. Note: Each communication stack (e.g. FlexRay) has different BER, which

The profiles are supposed to cover typical combinations of above factors.

*Description:*

*Dependencies:* – *Applies to:* AP

*Material:* –

c*[\(RS\\_Main\\_00010\)](#page-7-1)*

*Type:* draft

*Supporting*

*Description:*

*Rationale:*

*Use Case:*

*Supporting*

11 of 15

*Dependencies:* – *Applies to:* AP

*Material:* –

depend on for example:

• FIT values of HW • number of ECUs

commmunication system.

32/64-bit CRC for Ethernet.

**of mechanisms and its behavior in a semi-formal way** d

• Have a unique ID.

polynomial).

handling etc).

• Bit error rate on channel

• topology (e.g. CAN->Gateway->FR) • open/closed transmission system

*Rationale:* Interoperability of safety-related communication partners, usage of QM

*Use Case:* Profile with 8-bit CRC for CAN, and 16-bit CRC for long FlexRay signals,

<span id="page-10-0"></span>**[RS\_E2E\_08530] Each E2E profile shall have a unique ID, define precisely a set**

• Define precisely a set of mechanisms (e.g. CRC of a particular

• Define its behavior in a semi-formal way (including state machines, error

A profile is not just a list of mechanisms (e.g CRC8 + sequence number) , but the whole logic managing the process. Standardization of header is by far not sufficient. Standardized behaviour is needed to achieve interoperability.

Usually one state machine per profile per communicating partner (sender, receiver, client server) is sufficient. ECU1 and ECU2 communicating. ECU1

Document ID 847: AUTOSAR\_RS\_E2E

has different implementation of E2E Profile than ECU2.

— AUTOSAR CONFIDENTIAL —

Each E2Eprofile defined within the library shall:

AUTOSAR FO Release 1.4.0

<span id="page-11-0"></span>**[RS\_E2E\_08529] Each of the defined E2E profiles shall use an appropriate subset**

Each of the defined E2E profiles shall use an appropriate subset of the

• Sequence number (different sizes possible; in the state-of-art it is alternatively called alive counter or consecutive number)

In other words, mechanisms not listed shall not be used. In each E2E profile, the sequence number and IDs, if used, should be all part of the transmitted data element. However, it is allowed that in a given profile, the sequence number and/or IDs are "hidden" (not transmitted), but included in the checksum.

c*[\(RS\\_Main\\_00010\)](#page-7-1)*

*Type:* draft

*Description:*

*Dependencies:* – *Applies to:* AP

*Material:* –

c*[\(RS\\_Main\\_00010\)](#page-7-1)*

*Type:* draft

*Dependencies:* – *Applies to:* AP

*Material:* –

<span id="page-11-2"></span>c*[\(RS\\_Main\\_00010\)](#page-7-1)*

*Supporting*

*Description:*

*Rationale:*

*Supporting*

12 of 15

**of specific protection mechanisms** d

following mechanisms:

• Timeout • Length

realized by AUTOSAR.

**by the underlying physical communication protocol** d

ID, timeout.

polynomials.

• CRC with different Bit length

• IDs: Source ID, Destination ID, Data ID

*Rationale:* These are typical mechanisms used by safety protocols, and they can be

*Use Case:* Mechanisms used in an exemplary profile: 4-bit sequence counter, CRC8, Data

<span id="page-11-1"></span>**[RS\_E2E\_08533] CRC used in a E2E profile shall be different than the CRC used**

for which the given profile is supposed to be used with.

*Use Case:* If profile X is supposed to be used only for FlexRay, then its CRC shall be

— AUTOSAR CONFIDENTIAL —

Document ID 847: AUTOSAR\_RS\_E2E

different than the one of FlexRay.

CRC used in each E2E profile shall be different than the CRC used by the underlying communication protocols (FlexRay, CAN, CAN FD, LIN, Ethernet),

Using the same polynomials twice (once in com stack and again in E2E) provides significantly lower joint detection rate than using two different

AUTOSAR FO Release 1.4.0

**[RS\_E2E\_08534] E2E Protocol shall provide error information for the detected**

*Description:* E2E Protocol shall provide to the application layer the error information about

*Rationale:* Error handling strategies are "application dependent", and cannot be "a priori

<span id="page-12-2"></span>**[RS\_E2E\_08539] An E2E protection mechanism for inter-ECU communication of**

*Use Case:* Communication between applications of main chassis ECU and power steering

This E2E mechanism shall support protection of short (8 bytes) up to large

(4kB), composite data with dynamic-length over TCP/IP and over

*Use Case:* Enable error-dependent reaction of the application using E2E Protocol.

the detected communication failure.

LIN/CAN/CANTP/FlexRay/Ethernet. *Rationale:* Large, composite data need specific protection mechanisms.

<span id="page-12-0"></span>**6.2 Safety applicability and overall safety assumptions**

data according to ISO 26262 [\[1\]](#page-14-1).

series products.

ECU.

<span id="page-12-1"></span>**[RS\_E2E\_08527] E2E protocols shall be designed to fulfill ISO 26262** d

*Description:* The protocols shall provide error detection for communicating safety related

*Use Case:* Communication between applications of main chassis ECU and power steering

— AUTOSAR CONFIDENTIAL —

Document ID 847: AUTOSAR\_RS\_E2E

*Rationale:* E2E communication protection is state-of-art in automotive safety-related

ECU. (to be detailed)

**communication failure** d

defined".

**short to large data shall be provided** d

*Type:* draft

*Dependencies:* – *Applies to:* AP

*Material:* –

c*[\(RS\\_Main\\_00010\)](#page-7-1)*

*Type:* draft

*Dependencies:* – *Applies to:* AP

*Material:* –

c*[\(RS\\_Main\\_00010\)](#page-7-1)*

*Type:* draft

*Dependencies:* – *Applies to:* AP

*Material:* –

*Supporting*

13 of 15

*Supporting*

*Description:*

*Supporting*

AUTOSAR FO Release 1.4.0

c*[\(RS\\_Main\\_00010\)](#page-7-1)*

14 of 15

— AUTOSAR CONFIDENTIAL —

AUTOSAR FO Release 1.4.0

<span id="page-14-0"></span>**7 References**

<http://www.iso.org>

AUTOSAR\_TPS\_SystemTemplate

AUTOSAR\_TR\_Glossary

<span id="page-14-2"></span>[2] System Template

<span id="page-14-3"></span>[3] Glossary

15 of 15

<span id="page-14-1"></span>[1] ISO 26262 (Part 1-10) – Road vehicles – Functional Safety, First edition

— AUTOSAR CONFIDENTIAL —