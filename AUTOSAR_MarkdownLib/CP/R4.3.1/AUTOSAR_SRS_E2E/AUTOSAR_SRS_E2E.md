minor corrections / clarifications /

Update requirements considering

new profiles 7, 11, 22 Update requirements tracing

Initial release

editorial changes; For details please refer to the ChangeDocumentation

Communication Protection

**Document Title** Requirements on E2E

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

**Document Identification No** 651

**Document Status** Final

**Part of Standard Release** 4.3.1

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

1 of 14 Document ID 651: AUTOSAR\_SRS\_E2E - AUTOSAR confidential -

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the companies that have contributed to it shall not be liable for any use of the work.

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission

The work has been developed for automotive applications only. It has neither been

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

this work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

in writing from the publisher.

2 of 14 Document ID 651: AUTOSAR\_SRS\_E2E - AUTOSAR confidential -

This document defines requirements on E2E Communication Protection according to ISO26262. These requirements shall be used as a basis for specification of detailed E2E mechanisms and their usage in AUTOSAR implementations up to ASIL D

<span id="page-3-0"></span>**1 Scope of Document**

systems.

4 of 14 Document ID 651: AUTOSAR\_SRS\_E2E - AUTOSAR confidential -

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

"OPTIONAL" in this document are to be interpreted as:

of the specification due to legal issues.

<span id="page-4-0"></span>**2 Conventions to be used**

specified in [TPS\_STDT\_00078].

of the specification.

provides.)

prohibition of the specification.

Internet Engineering Task Force IETF).

5 of 14 Document ID 651: AUTOSAR\_SRS\_E2E - AUTOSAR confidential -

<span id="page-5-0"></span>**3 Acronyms and abbreviations**

can be found in the official AUTOSAR glossary.

*Description:*

*Abbreviation / Acronym:*

E2E End-to-End

All technical terms used in this document, except the ones listed in the table below,

6 of 14 Document ID 651: AUTOSAR\_SRS\_E2E - AUTOSAR confidential -

SRS\_E2E\_08527, SRS\_E2E\_08528, SRS\_E2E\_08529, SRS\_E2E\_08530, SRS\_E2E\_08533, SRS\_E2E\_08536, SRS\_E2E\_08537, SRS\_E2E\_08539

SRS\_E2E\_08528, SRS\_E2E\_08529

SRS\_E2E\_08527, SRS\_E2E\_08538

SRS\_E2E\_08527, SRS\_E2E\_08528, SRS\_E2E\_08529, SRS\_E2E\_08530, SRS\_E2E\_08531, SRS\_E2E\_08534, SRS\_E2E\_08536, SRS\_E2E\_08537,

SRS\_E2E\_08538

SRS\_E2E\_08533

SRS\_E2E\_08539

<span id="page-6-0"></span>**4 Requirements tracing**

outs

RS\_BRF\_00110 AUTOSAR shall offer methods to

RS\_BRF\_00113 AUTOSAR shall detect signal time-

RS\_BRF\_01056 AUTOSAR BSW modules shall

RS\_BRF\_01280 AUTOSAR RTE shall offer the

RS\_BRF\_02096 AUTOSAR shall provide checksum

RS\_BRF\_02104 AUTOSAR shall provide end-to-end

check sums as a library

protect safety related data communication against corruption

provide standardized interfaces

Software Components and between Software Components and BSW

computation of cyclic redundancy

protection support as a library

external interfaces between

**Requirement Description Satisfied by**

7 of 14 Document ID 651: AUTOSAR\_SRS\_E2E - AUTOSAR confidential -

<span id="page-7-0"></span>**5 Requirements Specification**

non-standard code (like wrappers above RTE).

<span id="page-7-1"></span>transformer are specified.

demand).

E2E Library

types

The E2E library provides

functions.

following AUTOSAR modules:

E2E Transformer

The E2E transformer provides

Interface to E2E library

independent of the used profile.

**5.1 Functional Overview**

In this chapter the requirements of both AUTOSAR modules E2E library and E2E

Safety-related automotive systems often use a safe data transmission to protect communication between components (as required by ISO 26262), which means that:

To provide a safe End-to-End communication between SW-Cs, a solution shall be integrated within the AUTOSAR methodology which does require no or low additional

The functionality of End-to-End communication protection is to be supported by the

 Protection of the serialized exchange of information that is exchanged by COM stack via RTE independent of RTE implementation and RTE internal data

The definition of profiles 1, 2, 4,5, 6, 7, 11 and 22 including check and protect

A state machine describing the logical algorithm of E2E monitoring

the E2E buffer so that freedom from interference can be ensured.

If these modules are used for communication protection RTE, Transformer, E2E Transformer, E2E Library, CRC Library, OS context switch and scheduling are assumed to be safety-related modules. Therefore, in a mixed ASIL environment, it has to be shown by a safety analysis, that QM or low ASIL software has no access to

Abstraction of communication in conformance to RTE API

software architecture and by means of verification)

1. Communication errors shall be prevented (e.g. by means of appropriate

2. If error prevention alone is insufficient (e.g. for inter-ECU communication), then the errors shall be detected at runtime to a sufficient degree (c.f. diagnostic coverage, safe failure fraction) and that the rate of undetected dangerous errors is below some allowed limit (c.f. residual error rate, probability of dangerous failure per hour or probability of dangerous failure on

8 of 14 Document ID 651: AUTOSAR\_SRS\_E2E - AUTOSAR confidential -

placed between the caller (RTE) and E2E Library. It shall be responsible for the configuration and state management of the E2E protection and it shall provide a protection for messages serialized by at least Some/IP and COM-

stays within the E2E Transformer. Thanks to this, E2E protection can be

Some/IP is a serialization protocol for Ethernet. COM-based transformers

defines a particular safety protocol (including header structure, behavior as state machines, error handling etc). Each E2E profile shall be an efficient solution for a particular AUTOSAR communication stack used underneath (which are Ethernet, FlexRay, CAN, CAN FD or LIN), and the ASIL rating of

Each communication stack (e.g. FlexRay) has different error rates which

<span id="page-8-0"></span>**5.2 Functional Requirements**

E2E transformer is invoked via RTE and it is placed between the RTE and E2E Library. It is responsible for the configuration and state management of the E2E

*Description:* E2E transformer shall be provided which can be invoked via RTE and is

*Rationale:* The whole complexity of the configuration and management of E2E Library

realized without additional integrator code. *Use Case:* Communication between main chassis ECU SW-C and power steering ECU

are typically used in CAN, FlexRay, CanFD

E2E library provides a set of safety protocols, in a form of library functions invoked by

transmitting safety-related data up to ASIL D, through a QM communication stack.

**5.2.2.1 [SRS\_E2E\_08528] E2E library shall provide E2E profiles, where each E2E profile completely defines a particular safety protocol**⌈

*Description:* E2E library shall provide E2E profiles, where each E2E profile completely

the exchanged signals.

depend on for example: - Bit error rate on channel - FIT values of HW - number of ECUs

Note:

SW-Cs. The protocols shall provide the error detection that is sufficient for

**5.2.1.1 [SRS\_E2E\_08538] An E2E transformer shall be provided**⌈

based transformer.

SW-C.

<span id="page-8-1"></span>**5.2.1 E2E transformer**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

**5.2.2 E2E Library**

It provides:

<span id="page-8-2"></span>⌋( RS\_BRF\_01056, RS\_BRF\_01280)

1. E2E profiles 1, 2, 4, 5, 6, 7, 11, 22.

2. E2E state machine

*Type:* Valid

protection.

9 of 14 Document ID 651: AUTOSAR\_SRS\_E2E - AUTOSAR confidential -

The profiles, based on proven-in-use solutions, are supposed to cover

Moreover, it introduces too much specification and development efforts.

functions. The protocols shall provide the error detection that is sufficient for transmitting safety-related data up to ASIL D, through a communication

1. Sequence number (different sizes possible; in the state-of art it is alternatively called alive counter or consecutive number

In each E2E profile, the sequence number and IDs, if used, should be all part of the transmitted data element. However, it is allowed that in a given profile, the sequence number and/or IDs are "hidden" (not transmitted), but

- topology (e.g. CAN->Gateway->FR) - open/closed transmission system - frequency of safety related messages

typical combinations of above factors.

*Use Case:* Protocol with 8-bit CRC for CAN, and 16-bit for long FlexRay signals.

**5.2.2.2 [SRS\_E2E\_08527] E2E library shall provide E2E profiles, in a form of** 

*Description:* E2E library shall provide a set of safety protocols, in a form of library

*Rationale:* E2E communication protection is state-of-art in automotive safety-related

*Use Case:* Communication between main chassis ECU SW-C and power steering ECU

stack implemented as QM software.

**5.2.2.3 [SRS\_E2E\_08529] Each of the defined E2E profiles shall use an appropriate subset of specific protection mechanisms** ⌈

following mechanisms:

included in the CRC.

realized by AUTOSAR.

Data ID, timeout

⌋( RS\_BRF\_02104, RS\_BRF\_00110, RS\_BRF\_00113)

*Description:* Each of the defined E2E profiles shall use an appropriate subset of the

2. CRCs of length: 8, 16, 32, 64 bits 3. IDs: Source ID, Destination ID, Data ID

In other words, mechanisms not listed shall not be used.

4. Timeouts: reception timeout

*Rationale:* These are typical measures used by safety protocols, and they can be

*Use Case:* Mechanisms used in an exemplary profile: 4-bit sequence counter, CRC8,

⌋( RS\_BRF\_02104, RS\_BRF\_00113, RS\_BRF\_00110)

series products.

SW-C

⌋(RS\_BRF\_01056, RS\_BRF\_02104, RS\_BRF\_00110)

*Dependencies:* -- *Supporting Material:* --

**library functions**⌈

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Rationale:* Too many standardized profiles reduce interoperability between applications.

10 of 14 Document ID 651: AUTOSAR\_SRS\_E2E - AUTOSAR confidential -

1. Have a unique ID (IDs from E2E\_01 to E2E\_16 are reserved for

2. Define precisely a set of mechanisms (e.g. CRC of a particular

but the whole logic managing the process. Standardization of header is by

ECU1 and ECU2 communicating. ECU1 has different implementation of E2E

Standardized behaviour is needed to achieve interoperability.

3. Define its behavior in a semi-formal way (including state machines,

**5.2.2.4 [SRS\_E2E\_08530] Each E2E profile shall have a unique ID, define** 

*Description:* Each E2Eprofile defined within the library shall:

far not sufficient.

library than ECU2.

*Rationale:* Reuse of existing AUTOSAR functionality

used with.

polynomials.

anyway.

communication.

polynomial)

error handling etc).

receiver, client server) is sufficient.

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

⌋( RS\_BRF\_02104)

⌈

⌋( RS\_BRF\_02104, RS\_BRF\_00110)

**precisely a set of mechanisms and its behavior in a semi-formal way** ⌈

standard AUTOSAR profiles).

*Rationale:* A protocol is not just a list of mechanisms (e.g CRC8 + sequence number) ,

*Use Case:* Usually one state machine per profile per communicating partner (sender,

**5.2.2.5 [SRS\_E2E\_08531] E2E library shall call the CRC routines of CRC library**

*Description:* E2E library shall not provide CRC routine implementations. Instead, it shall

*Use Case:* CRC8 of CRC library to be used in one of profiles for protecting CAN

**5.2.2.6 [SRS\_E2E\_08533] CRC used in a E2E profile shall be different than the CRC used by the underlying physical communication protocol**⌈

*Description:* CRC used in each E2E profile shall be different than the CRC used by the

*Rationale:* Using the same polynomials twice (once in com stack and again in E2E)

underlying communication protocols (Wi-Fi, Ethernet, IP, UDP, TCP, FlexRay, CAN, CAN FD, LIN), for which the given profile is supposed to be

provides significantly lower joint detection rate than using two different

The polynomials available in AUTOSAR R3.1 are not optimal for E2E

call the CRC routines of CRC library (document UID 016).

11 of 14 Document ID 651: AUTOSAR\_SRS\_E2E - AUTOSAR confidential -

*Use Case:* If profile X is supposed to be used only for FlexRay, then its CRC shall be

**5.2.2.7 [SRS\_E2E\_08534] E2E library shall provide separate error flags and error counters for each type of detected communication failure** ⌈

*Description:* E2E library shall provide to the application layer separate errors flag and

*Rationale:* Error handling strategies are "application dependent", and cannot be "a

*Use Case:* Enable error-dependent reaction of the SW-C using E2E library.

**5.2.2.8 [SRS\_E2E\_08536] Either SW-C or E2E Library shall compute the** 

*Description:* Either SW-C or E2E Library shall compute the intermediate CRC over

*Rationale:* In case of complex data elements, the E2E library cannot compute the CRC

**intermediate CRC over application data element** ⌈

it is used) and IDs (if used).

E2E profile.

 Data corruption Wrong sequence Repetition Data loss

priory defined"

error counters for each type of detected communication failure.

In other words if E2E profile X is supposed to use the sequence counter and CRC, then the following error flag shall be available to the application layer:

application data element. E2E library shall use as initial CRC value the intermediate CRC and shall compute the CRC over the sequence counter (if

over the data element (because the library does not know the layout of the data element – a data type may be e.g. an array of pointers to data

structures, which does not occupy a consecutive address space). In such a case, the application needs to compute the CRC over the data element, and pass the computed CRC to the library. However, regardless who invokes the CRC computation (SW-C or library), the CRC used is the one of the used

different than the one of FlexRay.

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Use Case:* -- *Dependencies:* -- *Supporting Material:* --

⌋(RS\_BRF\_02104, RS\_BRF\_00110)

⌋( RS\_BRF\_02104)

⌋( RS\_BRF\_02096, RS\_BRF\_00110)

12 of 14 Document ID 651: AUTOSAR\_SRS\_E2E - AUTOSAR confidential -

**5.2.2.9 [SRS\_E2E\_08537] When using E2E Profiles 1/2, SW-Cs shall tolerate at least one received data element that is invalid/corrupted but not** 

*Description:* When using E2E Profiles 1/2, SW-Cs shall tolerate at least one received

that is not detected by E2E

CRC as the original signal.

**communication of large data shall be provided** 

*Rationale:* Large, composite data need specific protection mechanisms.

of flash software updates.

*Rationale:* Requiring that 100% errors are detected by E2E protocol has high impact on

*Use Case:* Example 1: multiple bit errors (e.g. 5 corrupted bits) that generate the same

**5.2.2.10 [SRS\_E2E\_08539] An E2E protection mechanism for inter-ECU** 

*Description:* This E2E mechanism shall support protection of large, composite data with dynamic-length, of the length up to 4MB.

*Use Case:* Communication between main chassis ECU SW-C and power steering ECU

Sequence Counter computation does not detect an error.

data element that is invalid/corrupted but not detected by E2E.

implementation of E2E library (e.g. requiring SW or/and HW redundancy). Allowing to have a signal (in a sequence of received signals) with an error

Example 2: random HW fault or SW fault in E2E library causing that CRC

SW-C, communication of vision data, delivery of configuration data, delivery

**detected by E2E**

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

*Type:* Valid

*Dependencies:* -- *Supporting Material:* --

⌋(RS\_BRF\_02104, RS\_BRF\_00110)

⌋(RS\_BRF\_02104, RS\_BRF\_00110)

⌈

⌈

13 of 14 Document ID 651: AUTOSAR\_SRS\_E2E - AUTOSAR confidential -

<span id="page-13-0"></span>**6 References**

none

14 of 14 Document ID 651: AUTOSAR\_SRS\_E2E - AUTOSAR confidential -